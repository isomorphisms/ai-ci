#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname "$0")/../.." && pwd)
discover="$root/idric/discover-source-files.sh"
check="$root/idric/check-source-inventory.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM

expect_failure() {
  name=$1
  diagnostic=$2
  shift 2
  if "$@" > "$tmp/$name.stdout" 2> "$tmp/$name.stderr"; then
    printf '%s unexpectedly passed\n' "$name" >&2
    exit 1
  fi
  if ! grep -F "$diagnostic" "$tmp/$name.stderr" >/dev/null; then
    printf '%s did not reach the expected rejection: %s\n' "$name" "$diagnostic" >&2
    cat "$tmp/$name.stderr" >&2
    exit 1
  fi
}

mkdir -p "$tmp/bin" "$tmp/git/src"
repo="$tmp/git"
git -C "$repo" init -q
printf 'fixture\n' > "$repo/README.md"
git -C "$repo" add .
git -C "$repo" -c user.name=Fixture -c user.email=fixture@example.invalid commit -qm 'Repository without Idriç sources'
no_sources=$(git -C "$repo" rev-parse HEAD)
printf 'module Main\n' > "$repo/src/Main.idric"
git -C "$repo" add .
git -C "$repo" -c user.name=Fixture -c user.email=fixture@example.invalid commit -qm 'Snapshot source'
first=$(git -C "$repo" rev-parse HEAD)
first_tree=$(git -C "$repo" rev-parse 'HEAD^{tree}')
printf 'module Other\n' > "$repo/src/Other.idric"
git -C "$repo" add .
git -C "$repo" -c user.name=Fixture -c user.email=fixture@example.invalid commit -qm 'Move default branch'
next=$(git -C "$repo" rev-parse HEAD)

cat > "$tmp/bin/curl" <<'FAKE_CURL'
#!/bin/sh
set -eu
for request do :; done
mode=${SNAPSHOT_TEST_MODE:-normal}
case "$request" in
  'https://fixture.invalid/users/fixture/repos?type=owner&sort=full_name&per_page=100&page=1')
    printf '%s\n' '[{"size":1,"full_name":"fixture/alpha","default_branch":"feature/source"},{"size":1,"full_name":"fixture/zero","default_branch":"main"}]'
    ;;
  'https://fixture.invalid/repos/fixture/alpha/branches/feature%2Fsource'|'https://fixture.invalid/repos/fixture/zero/branches/main')
    if [ "${request##*/}" = main ]; then
      sha=$SNAPSHOT_TEST_ZERO_HEAD
      ref=main
    else
      sha=$SNAPSHOT_TEST_HEAD
      ref=feature/source
    fi
    tree=$(git -C "$SNAPSHOT_TEST_GIT" rev-parse "$sha^{tree}")
    case "$mode" in
      missing-commit) sha='' ;;
      malformed-commit) sha=bad-sha ;;
      wrong-ref) ref=feature/wrong ;;
    esac
    jq -n --arg ref "$ref" --arg sha "$sha" --arg tree "$tree" \
      '{name:$ref,commit:{sha:$sha,commit:{tree:{sha:$tree}}}}'
    ;;
  'https://fixture.invalid/repos/fixture/alpha/git/commits/'*|'https://fixture.invalid/repos/fixture/zero/git/commits/'*)
    sha=${request##*/}
    git -C "$SNAPSHOT_TEST_GIT" cat-file -e "$sha^{commit}" 2>/dev/null || exit 22
    tree=$(git -C "$SNAPSHOT_TEST_GIT" rev-parse "$sha^{tree}")
    jq -n --arg sha "$sha" --arg tree "$tree" '{sha:$sha,tree:{sha:$tree}}'
    ;;
  'https://fixture.invalid/repos/fixture/alpha/git/trees/'*'?recursive=1'|'https://fixture.invalid/repos/fixture/zero/git/trees/'*'?recursive=1')
    query=${request##*/}
    sha=${query%%\?*}
    git -C "$SNAPSHOT_TEST_GIT" cat-file -e "$sha^{tree}" 2>/dev/null || exit 22
    reported_sha=$sha
    if [ "$mode" = wrong-tree ]; then reported_sha=$SNAPSHOT_TEST_HEAD; fi
    git -C "$SNAPSHOT_TEST_GIT" ls-tree -r --name-only "$sha" |
      jq -Rs --arg sha "$reported_sha" --arg mode "$mode" '
        split("\n") | map(select(length>0) | {path:.,type:"blob"})
        | if $mode == "duplicate-tree-path" then . + [last] else . end
        | {sha:$sha,truncated:($mode=="truncated"),tree:.}'
    ;;
  *) printf 'unexpected fixture request: %s\n' "$request" >&2; exit 22 ;;
esac
FAKE_CURL
chmod +x "$tmp/bin/curl"
PATH="$tmp/bin:$PATH"
GITHUB_API_URL=https://fixture.invalid
SNAPSHOT_TEST_GIT=$repo
SNAPSHOT_TEST_HEAD=$first
SNAPSHOT_TEST_ZERO_HEAD=$no_sources
export PATH GITHUB_API_URL SNAPSHOT_TEST_GIT SNAPSHOT_TEST_HEAD SNAPSHOT_TEST_ZERO_HEAD
unset GITHUB_TOKEN

owners="$tmp/owners.tsv"
inventory="$tmp/inventory.tsv"
discovered="$tmp/discovered.tsv"
snapshot="$tmp/snapshot.tsv"
receipt="$tmp/receipt.tsv"
classified="$tmp/classified.tsv"
printf 'kind\towner\nuser\tfixture\n' > "$owners"
printf 'repository\tref\tpath\tpolicy\trole\tnote\nfixture/alpha\tfeature/source\tsrc/Main.idric\treview-only\tsource-awaiting-owner-review\tfixture\n' > "$inventory"

sh "$discover" "$owners" "$discovered" "$snapshot" >/dev/null
sh "$check" "$inventory" "$discovered" "$receipt" "$snapshot" "$classified" >/dev/null
printf 'status\tinventory_count\tdiscovered_count\tuntracked_count\tstale_count\nPASS\t1\t1\t0\t0\n' > "$tmp/expected-receipt.tsv"
cmp "$receipt" "$tmp/expected-receipt.tsv"
awk -F '\t' 'NR == 3 && $1 == "fixture/zero" && $6 == "0" {found=1} END {exit !found}' "$snapshot"
observed_at=$(awk -F '\t' 'NR == 2 {print $5}' "$snapshot")
{
  printf 'repository\tref\tpath\tpolicy\trole\tcommit\ttree\tobserved_at\n'
  printf 'fixture/alpha\tfeature/source\tsrc/Main.idric\treview-only\tsource-awaiting-owner-review\t%s\t%s\t%s\n' \
    "$first" "$first_tree" "$observed_at"
} > "$tmp/expected-classified.tsv"
cmp "$classified" "$tmp/expected-classified.tsv"

# The default branch moves before replay. Only the original commit and tree
# are eligible, so replay yields exactly the old bytes.
SNAPSHOT_TEST_HEAD=$next
sh "$discover" --replay "$snapshot" "$tmp/replayed.tsv" >/dev/null
cmp "$discovered" "$tmp/replayed.tsv"
sh "$discover" "$owners" "$tmp/moving-discovery.tsv" >/dev/null
grep -F 'src/Other.idric' "$tmp/moving-discovery.tsv" >/dev/null

for mode in missing-commit malformed-commit wrong-ref; do
  expect_failure "$mode" 'invalid default branch commit or tree' \
    env SNAPSHOT_TEST_MODE="$mode" sh "$discover" "$owners" "$tmp/mutant.tsv" "$tmp/mutant-snapshot.tsv"
done
for mode in wrong-tree truncated; do
  expect_failure "$mode" 'invalid, mismatched or truncated pinned tree' \
    env SNAPSHOT_TEST_MODE="$mode" sh "$discover" "$owners" "$tmp/mutant.tsv" "$tmp/mutant-snapshot.tsv"
done
expect_failure duplicate-tree-path 'duplicate Idriç paths in pinned tree' \
  env SNAPSHOT_TEST_MODE=duplicate-tree-path sh "$discover" "$owners" "$tmp/mutant.tsv" "$tmp/mutant-snapshot.tsv"

sed 's/fixture\/alpha/fixture\/beta/' "$snapshot" > "$tmp/wrong-repo.tsv"
sed 's/feature\/source/feature\/wrong/' "$snapshot" > "$tmp/wrong-ref.tsv"
for mode in wrong-repo wrong-ref; do
  expect_failure "check-$mode" 'discovery differs from pinned snapshot' \
    sh "$check" "$inventory" "$discovered" "$tmp/mutant-receipt.tsv" "$tmp/$mode.tsv" "$tmp/mutant-classified.tsv"
done
sed '2d' "$snapshot" > "$tmp/missing-observation.tsv"
expect_failure missing-observation 'missing snapshot repository/ref' \
  sh "$check" "$inventory" "$discovered" "$tmp/mutant-receipt.tsv" "$tmp/missing-observation.tsv" "$tmp/mutant-classified.tsv"

sed "s/$first/$next/" "$snapshot" > "$tmp/commit-tree-mismatch.tsv"
expect_failure commit-tree-mismatch 'snapshot commit/tree mismatch' \
  sh "$discover" --replay "$tmp/commit-tree-mismatch.tsv" "$tmp/mutant.tsv"
missing=ffffffffffffffffffffffffffffffffffffffff
sed "s/$first/$missing/" "$snapshot" > "$tmp/unknown-commit.tsv"
expect_failure unknown-commit 'cannot resolve pinned commit' \
  sh "$discover" --replay "$tmp/unknown-commit.tsv" "$tmp/mutant.tsv"
sed "s/$first//" "$snapshot" > "$tmp/empty-commit.tsv"
expect_failure empty-commit 'missing or malformed commit or tree' \
  sh "$discover" --replay "$tmp/empty-commit.tsv" "$tmp/mutant.tsv"

sed -n '1p' "$discovered" > "$tmp/omitted.tsv"
expect_failure omitted 'inventory entries no longer discovered' \
  sh "$check" "$inventory" "$tmp/omitted.tsv" "$tmp/mutant-receipt.tsv" "$snapshot" "$tmp/mutant-classified.tsv"
cp "$discovered" "$tmp/duplicate-source.tsv"
sed -n '2p' "$discovered" >> "$tmp/duplicate-source.tsv"
expect_failure duplicate-source 'duplicate repository/ref/path entries in discovered' \
  sh "$check" "$inventory" "$tmp/duplicate-source.tsv" "$tmp/mutant-receipt.tsv" "$snapshot" "$tmp/mutant-classified.tsv"
cp "$snapshot" "$tmp/duplicate-repo.tsv"
sed -n '2p' "$snapshot" >> "$tmp/duplicate-repo.tsv"
expect_failure duplicate-repo 'duplicate repository' \
  sh "$check" "$inventory" "$discovered" "$tmp/mutant-receipt.tsv" "$tmp/duplicate-repo.tsv" "$tmp/mutant-classified.tsv"
sed 's/review-only/automatic/' "$inventory" > "$tmp/invalid-classification.tsv"
expect_failure invalid-classification 'unknown policy' \
  sh "$check" "$tmp/invalid-classification.tsv" "$discovered" "$tmp/mutant-receipt.tsv" "$snapshot" "$tmp/mutant-classified.tsv"

# A matching inventory and discovery can still contradict the pinned tree.
sed 's/Main\.idric/Other.idric/' "$inventory" > "$tmp/other-inventory.tsv"
sed 's/Main\.idric/Other.idric/' "$discovered" > "$tmp/other-discovery.tsv"
expect_failure changed-path 'discovery differs from pinned snapshot' \
  sh "$check" "$tmp/other-inventory.tsv" "$tmp/other-discovery.tsv" "$tmp/mutant-receipt.tsv" "$snapshot" "$tmp/mutant-classified.tsv"

printf 'Idriç pinned source snapshot self-test PASS\n'
