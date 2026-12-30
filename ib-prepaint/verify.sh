#!/bin/sh
# Independent acceptance of a generated ib-prepaint complete V1 witness.
# Receipts are matched to the *separately supplied* retained source bytes.
# Does not parse HTML or call the IB producer. No network.
set -eu
test "$#" -eq 6 || { echo 'usage: verify.sh PREPAINT GOLDEN SOURCE_RECEIPT BODY KEY GENERATION' >&2; exit 2; }
candidate=$1
golden=$2
receipt=$3
body=$4
key=$5
generation=$6
fail() { printf 'aici ib-prepaint: REFUSED (%s)\n' "$1" >&2; exit 1; }
for file in "$candidate" "$golden" "$receipt" "$body"; do
  test -f "$file" && test ! -L "$file" || fail missing_or_symlinked_input
done
test "$(wc -c < "$candidate" | tr -d '[:space:]')" -le 4194304 || fail oversized_projection
test "$(wc -c < "$receipt" | tr -d '[:space:]')" -le 4096 || fail oversized_receipt
LC_ALL=C awk -F '\t' '
  function refuse() { bad=1; exit 1 }
  function ok_escape(s, i, c, d, slash) {
    slash=sprintf("%c",92)
    for (i=1; i<=length(s); i++) {
      c=substr(s,i,1)
      if (c==slash) {
        ++i
        d=substr(s,i,1)
        if (d!="n" && d!="r" && d!="t" && d!=slash) return 0
      }
    }
    return 1
  }
  function valid_address(s) {
    return s ~ /^https?:\/\/[^[:space:]]+/ && s !~ /[[:space:]]/
  }
  { if (index($0,sprintf("%c",13))) refuse()
    for (i=1;i<=NF;i++) if (!ok_escape($i)) refuse()
    if (state == 0) {
      if (NF!=2 || $1!="ib-prepaint" || $2!="1") refuse()
      state=1; next
    }
    if (state == 1) {
      if (NF!=3 || $1!="revision" || $2 !~ /^[0-9]+$/ ||
        $3!="complete" || ++revision_count>1) refuse()
      state=2; next
    }
    if (state == 2) {
      if (NF!=2 || $1!="requested-url" || !valid_address($2)) refuse()
      state=3; next
    }
    if (state == 3) {
      if (NF!=2 || $1!="resolved-url" || !valid_address($2)) refuse()
      state=4; next
    }
    if (state == 4) {
      if (NF!=2 || $1!="title") refuse()
      state=5; next
    }
    if (state != 5) refuse()
    if ($1=="end") {
      if (NF!=1) refuse()
      state=6; next
    }
    ++block_count
    if (block_count>4096) refuse()
    if ($1=="heading") {
      if (NF!=3 || $2 !~ /^[1-6]$/) refuse()
    } else if ($1=="text") {
      if (NF!=2) refuse()
    } else if ($1=="link") {
      if (NF!=3 || !valid_address($3)) refuse()
    } else if ($1=="row") {
      if (NF<2) refuse()
    } else if ($1=="image") {
      if (NF<4 || NF>5 ||
        $2 !~ /^(content:|file:|asset:|resource:)/) refuse()
      if (NF==5 && !valid_address($5)) refuse()
    } else if ($1=="form") {
      # Forms require separate interaction qualification.
      refuse()
    } else refuse()
  }
  END { if (bad || state!=6 || revision_count!=1) exit 1 }
' "$candidate" || fail invalid_version1
awk -F '\t' '
  NF!=2 || $1 !~ /^[a-z_][a-z_0-9]*$/ || $2=="" || /\r/ {bad=1}
  {if (seen[$1]++) bad=1}
  END {if (bad || NR!=4) exit 1}
' "$receipt" || fail invalid_source_receipt
field() { awk -F '\t' -v wanted="$1" '$1==wanted {print $2}' "$receipt"; }
test "$(field source_key)" = "$key" || fail changed_source_identity
test "$(field source_generation)" = "$generation" || fail stale_generation
observed=$(sha256sum < "$body")
observed=${observed%% *}
test "$(field source_sha256)" = "$observed" || fail corrupted_source
count=$(wc -c < "$body" | tr -d '[:space:]')
test "$(field source_bytes)" = "$count" || fail truncated_source

# Only the verifier can register a source and its corresponding V1 projection.
# Pin exact bytes, including the LF after every record (even "end"), as in
# isomorphisms/ib@b43c1b890c2b03743cfdb8d6d3171a28324faf92 tests/fixtures/ib-html.
# The host Arena replay reopens those same Example bytes at generation 17.
case "$key/$generation" in
  fixture:aici-html/generation-1)
    source_digest=9a131082160185eda338b56d163abed813b53a5a7dca91f13a836839d926337e
    projection_digest=3b9d6b20d9af77ceb42b1615acb0dc3929250b48f6a014f14e37cb6ac1be8af7
    ;;
  fixture:example/generation-1|arena:host-example/17)
    source_digest=f5b7b5e664288924f71435c943f575b2aad185bbac42a27bb3ec079d2c4ea4d3
    projection_digest=df70ad30c6436e1a92407dd67d4904d9e190c29dec77ddc30ef57ddfc47cabef
    ;;
  fixture:arxiv/generation-1)
    source_digest=7ced9e2e57cb4c832fc9159cd32217475c12bc93cd29d0778ab9fadf26943c26
    projection_digest=a4a766cb6e5eb880af6beeb8a47da1505f58aa72c53d72de182738f49438fab3
    ;;
  *) fail unknown_fixture ;;
esac
test "$observed" = "$source_digest" || fail wrong_fixture_source
expected=$(sha256sum < "$golden")
test "${expected%% *}" = "$projection_digest" || fail wrong_fixture_golden
cmp -s "$candidate" "$golden" || fail wrong_semantic_output
printf 'aici-ib-prepaint\tSTATIC_SOURCE_BOUND_PASS\n'
