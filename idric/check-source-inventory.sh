#!/bin/sh
set -eu

inventory=${1:-idric/source-inventory-v1.tsv}
discovered=${2:-idric/discovered-sources.tsv}
receipt=${3:-idric/source-inventory.receipt.tsv}
snapshot=${4:-}
classified=${5:-}
script_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd)

die() {
  printf '%s\n' "$*" >&2
  exit 1
}

[ -f "$inventory" ] || die "Idriç source inventory not found: $inventory"
[ -f "$discovered" ] || die "discovered Idriç source list not found: $discovered"
[ "$#" -le 5 ] || die 'usage: check-source-inventory.sh [INVENTORY [DISCOVERED [RECEIPT [SNAPSHOT CLASSIFIED_SOURCES]]]]'
if [ -n "$snapshot" ] || [ -n "$classified" ]; then
  [ -f "$snapshot" ] && [ -n "$classified" ] || die 'source snapshot and classified output must both be provided'
  case "$classified" in "$inventory"|"$discovered"|"$receipt"|"$snapshot") die 'classified output must be distinct' ;; esac
fi

inventory_header=$(sed -n '1p' "$inventory")
expected_inventory_header=$(printf 'repository\tref\tpath\tpolicy\trole\tnote')
[ "$inventory_header" = "$expected_inventory_header" ] ||
  die "invalid Idriç source inventory header"

discovered_header=$(sed -n '1p' "$discovered")
expected_discovered_header=$(printf 'repository\tref\tpath')
[ "$discovered_header" = "$expected_discovered_header" ] ||
  die "invalid discovered Idriç source header"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT HUP INT TERM

inventory_raw="$tmp_dir/inventory.raw"
inventory_keys="$tmp_dir/inventory.keys"
discovered_raw="$tmp_dir/discovered.raw"
discovered_keys="$tmp_dir/discovered.keys"
untracked="$tmp_dir/untracked.keys"
stale="$tmp_dir/stale.keys"

if ! awk -F '\t' '
  NR == 1 { next }
  NF != 6 {
    printf "inventory row %d has %d fields, expected 6\n", NR, NF > "/dev/stderr"
    bad = 1
    next
  }
  $1 == "" || $2 == "" || $3 == "" || $4 == "" || $5 == "" {
    printf "inventory row %d has an empty required field\n", NR > "/dev/stderr"
    bad = 1
  }
  $4 != "follow" && $4 != "review-only" {
    printf "inventory row %d has unknown policy: %s\n", NR, $4 > "/dev/stderr"
    bad = 1
  }
  {
    print $1 "\t" $2 "\t" $3
  }
  END { exit bad ? 1 : 0 }
' "$inventory" > "$inventory_raw"; then
  exit 1
fi

LC_ALL=C sort "$inventory_raw" > "$inventory_keys"

duplicates=$(uniq -d "$inventory_keys" || true)
if [ -n "$duplicates" ]; then
  printf 'duplicate repository/ref/path entries in Idriç source inventory:\n' >&2
  printf '%s\n' "$duplicates" | sed 's/^/  /' >&2
  exit 1
fi

if ! awk -F '\t' '
  NR == 1 { next }
  NF != 3 {
    printf "discovered row %d has %d fields, expected 3\n", NR, NF > "/dev/stderr"
    bad = 1
    next
  }
  $1 == "" || $2 == "" || $3 == "" {
    printf "discovered row %d has an empty required field\n", NR > "/dev/stderr"
    bad = 1
  }
  {
    print $1 "\t" $2 "\t" $3
  }
  END { exit bad ? 1 : 0 }
' "$discovered" > "$discovered_raw"; then
  exit 1
fi

LC_ALL=C sort "$discovered_raw" > "$discovered_keys"
duplicates=$(uniq -d "$discovered_keys")
[ -z "$duplicates" ] || die "duplicate repository/ref/path entries in discovered Idriç sources:
$duplicates"

comm -23 "$discovered_keys" "$inventory_keys" > "$untracked"
comm -13 "$discovered_keys" "$inventory_keys" > "$stale"

inventory_count=$(wc -l < "$inventory_keys" | tr -d ' ')
discovered_count=$(wc -l < "$discovered_keys" | tr -d ' ')
untracked_count=$(wc -l < "$untracked" | tr -d ' ')
stale_count=$(wc -l < "$stale" | tr -d ' ')

status=PASS
if [ "$untracked_count" -ne 0 ] || [ "$stale_count" -ne 0 ]; then
  status=FAIL
fi

if [ "$status" = PASS ] && [ -n "$snapshot" ]; then
  LC_ALL=C awk -f "$script_dir/source-snapshot.awk" "$snapshot" > "$tmp_dir/snapshot-rows"
  tab=$(printf '\t')
  while IFS="$tab" read -r repository ref commit tree observed_at expected_count expected_digest; do
    awk -F '\t' -v repository="$repository" -v ref="$ref" \
      '$1 == repository && $2 == ref {print $3}' "$discovered_keys" > "$tmp_dir/snapshot-paths"
    count=$(wc -l < "$tmp_dir/snapshot-paths" | tr -d ' ')
    digest=$(sha256sum "$tmp_dir/snapshot-paths")
    digest=${digest%% *}
    [ "$count" = "$expected_count" ] && [ "$digest" = "$expected_digest" ] ||
      die "discovery differs from pinned snapshot for $repository@$ref"
  done < "$tmp_dir/snapshot-rows"

  LC_ALL=C awk -F '\t' '
    BEGIN {OFS="\t"; print "repository", "ref", "path", "policy", "role", "commit", "tree", "observed_at"}
    FILENAME == ARGV[1] {pins[$1, $2] = $3 OFS $4 OFS $5; next}
    FNR == 1 {next}
    !(($1, $2) in pins) {
      print "missing snapshot repository/ref for " $1 "@" $2 > "/dev/stderr"; bad=1; next
    }
    {print $1, $2, $3, $4, $5, pins[$1, $2]}
    END {exit bad}
  ' "$tmp_dir/snapshot-rows" "$inventory" > "$tmp_dir/classified-unsorted"
  {
    sed -n '1p' "$tmp_dir/classified-unsorted"
    sed '1d' "$tmp_dir/classified-unsorted" | LC_ALL=C sort
  } > "$classified"
fi

{
  printf 'status\tinventory_count\tdiscovered_count\tuntracked_count\tstale_count\n'
  printf '%s\t%s\t%s\t%s\t%s\n' \
    "$status" "$inventory_count" "$discovered_count" "$untracked_count" "$stale_count"
} > "$receipt"

if [ "$untracked_count" -ne 0 ]; then
  printf 'untracked Idriç source files:\n' >&2
  sed 's/^/  /' "$untracked" >&2
fi

if [ "$stale_count" -ne 0 ]; then
  printf 'inventory entries no longer discovered:\n' >&2
  sed 's/^/  /' "$stale" >&2
fi

if [ "$status" = FAIL ]; then
  printf 'Idriç source inventory drift detected; update source-inventory-v1.tsv deliberately.\n' >&2
  exit 1
fi

printf 'Idriç source inventory matches %s discovered files.\n' "$discovered_count"
