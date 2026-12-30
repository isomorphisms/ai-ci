#!/bin/sh
set -eu
root=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT HUP INT TERM
body="$root/testcases/fixture.html"
golden="$root/testcases/fixture.prepaint"
cp "$golden" "$work/candidate"
key=fixture:aici-html
generation=generation-1
write_receipt() {
  {
    printf 'source_key\t%s\n' "$key"
    printf 'source_generation\t%s\n' "$generation"
    printf 'source_sha256\t%s\n' "$(sha256sum < "$body" | cut -d ' ' -f 1)"
    printf 'source_bytes\t%s\n' "$(wc -c < "$body" | tr -d '[:space:]')"
  } > "$work/receipt.tsv"
}
run_good() {
  sh "$root/verify.sh" "$work/candidate" "$golden" "$work/receipt.tsv" "$body" "$key" "$generation"
}
reject() {
  if run_good > "$work/out" 2> "$work/err"; then
    printf 'aici ib-prepaint: accepted mutant %s\n' "$1" >&2
    exit 1
  fi
  if test "$(cat "$work/err")" != "aici ib-prepaint: REFUSED ($2)"; then
    printf 'aici ib-prepaint: expected %s for %s\n' "$2" "$1" >&2
    cat "$work/err" >&2
    exit 1
  fi
  printf 'aici-refusal\t%s\tPASS\n' "$1"
}
write_receipt
run_good
sed 's@^heading\t1\t@heading\t2\t@' "$golden" > "$work/candidate"
reject changed_heading wrong_semantic_output
sed 's@https://example.com/next@https://example.com/other@' "$golden" > "$work/candidate"
reject changed_link wrong_semantic_output
sed '/^text\tOne/d' "$golden" > "$work/candidate"
reject dropped_text wrong_semantic_output
sed 's@^heading\t1\t@heading\t7\t@' "$golden" > "$work/candidate"
reject invalid_heading invalid_version1
sed 's@^title\tExample@title\tbad\\q@' "$golden" > "$work/candidate"
reject malformed_escape invalid_version1
cp "$golden" "$work/candidate"
key=fixture:changed-identity
reject changed_source_identity changed_source_identity
key=fixture:aici-html
generation=generation-2
reject stale_generation stale_generation
generation=generation-1
printf '\377' > "$work/bad.html"
body="$work/bad.html"
reject corrupted_source corrupted_source
body="$root/testcases/fixture.html"
sed 's@^source_bytes.*@source_bytes\t999999@' "$work/receipt.tsv" > "$work/altered"
mv "$work/altered" "$work/receipt.tsv"
reject changed_count truncated_source

# Each new receipt agrees with its source, key and generation.
body="$work/substitute.html"
: > "$body"
write_receipt
reject empty_with_fresh_receipt wrong_fixture_source
printf '<h1>Unrelated heading</h1>\n' > "$body"
write_receipt
reject unrelated_with_fresh_receipt wrong_fixture_source
body="$root/testcases/fixture.html"
generation=generation-2
write_receipt
reject unregistered_generation unknown_fixture
generation=generation-1
key=fixture:unregistered
write_receipt
reject unregistered_key unknown_fixture
key=fixture:aici-html
write_receipt
run_good

# Keep candidate and golden identical to isolate grammar and fixture checks.
original=$golden
golden="$work/changed.prepaint"
reject_pair() {
  cp "$golden" "$work/candidate"
  reject "$1" "$2"
}
sed 's/^title\tExample/title\tUnrelated/' "$original" > "$golden"
reject_pair substituted_golden wrong_fixture_golden
sed '$d' "$original" > "$golden"
reject_pair missing_end invalid_version1
printf 'end' >> "$golden"
reject_pair missing_final_lf wrong_fixture_golden
printf '\nend\n' >> "$golden"
reject_pair duplicate_end invalid_version1
cp "$original" "$golden"
printf 'text\tAfter end\n' >> "$golden"
reject_pair after_end invalid_version1
cp "$original" "$golden"
cp "$original" "$work/candidate"
run_good
printf 'aici-ib-prepaint-self-test\tPASS\n'
