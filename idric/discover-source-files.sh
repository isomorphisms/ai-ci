#!/bin/sh
set -eu

api=${GITHUB_API_URL:-https://api.github.com}
script_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
replay=false
if [ "${1:-}" = --replay ]; then
  [ "$#" -eq 3 ] || { printf '%s\n' 'usage: discover-source-files.sh --replay SNAPSHOT OUTPUT' >&2; exit 2; }
  replay=true
  snapshot=$2
  output=$3
else
  [ "$#" -le 3 ] || { printf '%s\n' 'usage: discover-source-files.sh [OWNERS [OUTPUT [SNAPSHOT]]]' >&2; exit 2; }
  owners_file=${1:-idric/source-owners-v1.tsv}
  output=${2:-idric/discovered-sources.tsv}
  snapshot=${3:-}
fi

die() {
  printf '%s\n' "$*" >&2
  exit 1
}

[ "$output" != "$snapshot" ] || die 'discovery and snapshot paths must differ'

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT HUP INT TERM

api_get() {
  url=$1
  if [ -n "${GITHUB_TOKEN:-}" ]; then
    curl --fail --silent --show-error --location \
      -H "Accept: application/vnd.github+json" \
      -H "Authorization: Bearer ${GITHUB_TOKEN}" \
      -H "X-GitHub-Api-Version: 2022-11-28" \
      "$url"
  else
    curl --fail --silent --show-error --location \
      -H "Accept: application/vnd.github+json" \
      -H "X-GitHub-Api-Version: 2022-11-28" \
      "$url"
  fi
}

tab=$(printf '\t')
repos="$tmp_dir/repos.tsv"
snapshot_result="$tmp_dir/snapshot.tsv"
discovered_rows="$tmp_dir/discovered.tsv"
snapshot_header=$(printf 'repository\tref\tcommit\ttree\tobserved_at\tsource_count\tpaths_sha256')

list_repositories() {
  [ -f "$owners_file" ] || die "source owner list not found: $owners_file"
  [ "$(sed -n '1p' "$owners_file")" = "$(printf 'kind\towner')" ] ||
    die 'invalid source owner list header'
  sed '1d' "$owners_file" > "$tmp_dir/owners.tsv"
  while IFS="$tab" read -r kind owner; do
    case "$owner" in ''|*[!A-Za-z0-9-]*) die "invalid source owner: $owner" ;; esac
    case "$kind" in
      user) base="$api/users/$owner/repos?type=owner&sort=full_name&per_page=100" ;;
      org)  base="$api/orgs/$owner/repos?type=all&sort=full_name&per_page=100" ;;
      *) die "unknown source owner kind: $kind" ;;
    esac

    page=1
    while :; do
      body="$tmp_dir/repositories.json"
      api_get "$base&page=$page" > "$body"
      jq -e 'type == "array" and all(.[]; (.size | type == "number") and
        (.full_name | type == "string" and test("^[A-Za-z0-9._-]+/[A-Za-z0-9._-]+$")) and
        (.size == 0 or (.default_branch | type == "string" and length > 0 and (test("[[:cntrl:]]") | not))))' \
        "$body" >/dev/null || die "malformed repository listing for $owner page $page"
      jq -r '.[] | select(.size > 0) | [.full_name, .default_branch] | @tsv' "$body"
      count=$(jq 'length' "$body")
      [ "$count" -eq 100 ] || break
      page=$((page + 1))
    done
  done < "$tmp_dir/owners.tsv"
}

if "$replay"; then
  LC_ALL=C awk -f "$script_dir/source-snapshot.awk" "$snapshot" > "$repos"
else
  list_repositories > "$tmp_dir/listed.tsv"
  LC_ALL=C sort "$tmp_dir/listed.tsv" > "$repos"
  awk -F '\t' 'seen[tolower($1)]++ {print "duplicate discovered repository: " $1 > "/dev/stderr"; bad=1} END {exit bad}' "$repos"
  [ -s "$repos" ] || die 'source owner listing contains no repositories'
fi

: > "$discovered_rows"
printf '%s\n' "$snapshot_header" > "$snapshot_result"
while IFS="$tab" read -r repository ref pinned_commit pinned_tree observed_at expected_count expected_digest; do
  [ -n "$ref" ] || die "repository has no default branch: $repository"
  if "$replay"; then
    api_get "$api/repos/$repository/git/commits/$pinned_commit" > "$tmp_dir/commit.json" ||
      die "cannot resolve pinned commit $pinned_commit for $repository@$ref"
    jq -e --arg commit "$pinned_commit" --arg tree "$pinned_tree" \
      '.sha == $commit and .tree.sha == $tree' "$tmp_dir/commit.json" >/dev/null ||
      die "snapshot commit/tree mismatch for $repository@$ref"
  else
    encoded_ref=$(printf '%s' "$ref" | jq -sRr @uri)
    api_get "$api/repos/$repository/branches/$encoded_ref" > "$tmp_dir/branch.json" ||
      die "cannot resolve default branch commit for $repository@$ref"
    pins=$(jq -er --arg ref "$ref" '
      def oid: type == "string" and test("^[0-9a-f]{40}$") and test("[1-9a-f]");
      select(.name == $ref and (.commit.sha | oid) and (.commit.commit.tree.sha | oid))
      | [.commit.sha, .commit.commit.tree.sha] | @tsv
    ' "$tmp_dir/branch.json") || die "invalid default branch commit or tree for $repository@$ref"
    pinned_commit=${pins%%"$tab"*}
    pinned_tree=${pins#*"$tab"}
  fi

  api_get "$api/repos/$repository/git/trees/$pinned_tree?recursive=1" > "$tmp_dir/tree.json" ||
    die "cannot obtain pinned tree $pinned_tree for $repository@$ref"
  jq -e --arg tree "$pinned_tree" '
    .sha == $tree and .truncated == false and (.tree | type == "array" and
      all(.[]; (.type == "blob" or .type == "tree" or .type == "commit") and
        (.path | type == "string" and length > 0 and (test("[[:cntrl:]]") | not))))
  ' "$tmp_dir/tree.json" >/dev/null || die "invalid, mismatched or truncated pinned tree for $repository@$ref"
  jq -r '.tree[] | select(.type == "blob" and (.path | endswith(".idric"))) | .path' \
    "$tmp_dir/tree.json" > "$tmp_dir/listed-paths"
  LC_ALL=C sort "$tmp_dir/listed-paths" > "$tmp_dir/paths"
  [ -z "$(uniq -d "$tmp_dir/paths")" ] || die "duplicate Idriç paths in pinned tree for $repository@$ref"

  count=$(wc -l < "$tmp_dir/paths" | tr -d ' ')
  digest=$(sha256sum "$tmp_dir/paths")
  digest=${digest%% *}
  if "$replay"; then
    [ "$count" = "$expected_count" ] && [ "$digest" = "$expected_digest" ] ||
      die "snapshot path count or digest mismatch for $repository@$ref"
  else
    observed_at=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
  fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
    "$repository" "$ref" "$pinned_commit" "$pinned_tree" "$observed_at" "$count" "$digest" >> "$snapshot_result"
  awk -v repository="$repository" -v ref="$ref" \
    '{print repository "\t" ref "\t" $0}' "$tmp_dir/paths" >> "$discovered_rows"
done < "$repos"

LC_ALL=C awk -f "$script_dir/source-snapshot.awk" "$snapshot_result" >/dev/null
if "$replay"; then
  cmp -s "$snapshot" "$snapshot_result" || die 'replayed snapshot does not match the retained snapshot'
elif [ -n "$snapshot" ]; then
  cat "$snapshot_result" > "$snapshot"
fi

{
  printf 'repository\tref\tpath\n'
  LC_ALL=C sort "$discovered_rows"
} > "$output"

printf 'discovered %s Idriç source files across %s repositories\n' \
  "$(( $(wc -l < "$output") - 1 ))" \
  "$(wc -l < "$repos")"
