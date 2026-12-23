#!/bin/sh
# Run after the independent oracle passes on actual source-bound runner output.
set -eu
[ "$#" -eq 2 ] || { echo "usage: mutation-test.sh RECEIPT_DIR FP_CHECKOUT" >&2; exit 2; }
root=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
receipt_root=$1
fp_root=$2
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
checker=$root/check-receipts.sh
sh "$checker" "$receipt_root" "$fp_root" >/dev/null

copy_source() {
    rm -rf "$tmp/receipts"
    cp -R "$receipt_root" "$tmp/receipts"
    dir=
    for r in "$tmp/receipts/${1:-link-good}"/amazon-product-lookup-*; do
        [ -d "$r" ] || { echo "missing ${1:-link-good} fixture" >&2; exit 1; }
        dir=$r
    done
    out=$dir/01-product-lookup/stdout.bin
    json=$dir/receipt.json
}
must_reject() {
    label=$1
    if sh "$checker" "$tmp/receipts" "$fp_root" >"$tmp/check.out" 2>"$tmp/check.err"; then
        echo "ai-ci Amazon oracle accepted mutant: $label" >&2
        exit 1
    fi
    grep -F "ai-ci Amazon receipt FAIL:" "$tmp/check.err" >/dev/null || {
        echo "mutation $label failed without an oracle diagnostic" >&2
        cat "$tmp/check.err" >&2
        exit 1
    }
}
patch_value() {
    key=$1
    value=$2
    awk -F '\t' -v key="$key" -v value="$value" \
        'BEGIN { OFS="\t" } $1==key {$2=value} {print}' "$out" >"$tmp/altered"
    mv "$tmp/altered" "$out"
    rehash_stdout
}
rehash_stdout() {
    sha=$(sha256sum "$out" | awk '{print $1}')
    jq --arg sha "$sha" '.stages[0].stdout_sha256 = $sha' "$json" >"$tmp/rewrite.json"
    mv "$tmp/rewrite.json" "$json"
}
copy_source
printf 'tampered\n' >>"$out"
must_reject 'raw output hash mismatch'
copy_source
patch_value status QUALIFIED
must_reject 'fabricated QUALIFIED with recomputed hashes'
copy_source
patch_value availability AVAILABLE
must_reject 'fabricated in-stock status with recomputed hashes'
copy_source
patch_value price 19.99
must_reject 'invented price with recomputed hashes'
copy_source
patch_value product_role interior-moisture-barrier
must_reject 'wrong use despite recalculated hash'
copy_source
patch_value affiliate_link 'https://www.amazon.com/dp/B000PEZ1L4?tag=macguyver03-20'
must_reject 'mismatched ASIN despite recalculated hash'
copy_source
jq '.repository_commit = "0000000000000000000000000000000000000000"' "$json" >"$tmp/rewrite.json"
mv "$tmp/rewrite.json" "$json"
must_reject 'claimed source identity swap'
copy_source
jq '.status = "FAIL" | .stages[0].exit_code = 2' "$json" >"$tmp/rewrite.json"
mv "$tmp/rewrite.json" "$json"
must_reject 'claimed success/failure inversion'
copy_source wrong-fit
jq 'del(.stages[0].exit_code)' "$json" >"$tmp/rewrite.json"
mv "$tmp/rewrite.json" "$json"
must_reject 'missing exit code on blocked stage'
grep -Fx 'ai-ci Amazon receipt FAIL: expected BLOCKED stage exit 2: wrong-fit' "$tmp/check.err" >/dev/null
copy_source wrong-fit
jq '.stages[0].exit_code = 127' "$json" >"$tmp/rewrite.json"
mv "$tmp/rewrite.json" "$json"
must_reject 'setup failure offered as intended rejection'
grep -Fx 'ai-ci Amazon receipt FAIL: expected BLOCKED stage exit 2: wrong-fit' "$tmp/check.err" >/dev/null
copy_source
jq '.stages[0].argv[3] = "B000PEZ1L4"' "$json" >"$tmp/rewrite.json"
mv "$tmp/rewrite.json" "$json"
must_reject 'wrong ASIN in actual command'
copy_source
jq '.parameters.role = "interior-moisture-barrier"' "$json" >"$tmp/rewrite.json"
mv "$tmp/rewrite.json" "$json"
must_reject 'changed role in reported parameters'
copy_source
printf 'price\t19.99\n' >>"$out"
rehash_stdout
must_reject 'duplicate contradictory price with fresh hash'
grep -Fx 'ai-ci Amazon receipt FAIL: duplicate field or wrong provider sequence: link-good' "$tmp/check.err" >/dev/null
copy_source no-evidence
printf 'affiliate_link\thttps://www.amazon.com/dp/B000CCFXYY?tag=macguyver03-20\n' >>"$out"
rehash_stdout
must_reject 'blocked unknown product with a tagged link and fresh hash'
grep -Fx 'ai-ci Amazon receipt FAIL: blocked lane emitted a purchase link: no-evidence' "$tmp/check.err" >/dev/null
copy_source
mv "$tmp/receipts/no-az" "$tmp/hold"
mv "$tmp/receipts/no-grease" "$tmp/receipts/no-az"
mv "$tmp/hold" "$tmp/receipts/no-grease"
must_reject 'exchanged missing dependencies'
grep -Fx 'ai-ci Amazon receipt FAIL: wrong refusal diagnostic: no-az' "$tmp/check.err" >/dev/null
copy_source no-price
patch_value affiliate_link 'https://www.amazon.com/dp/B000PEZ1L4?tag=macguyver03-20'
must_reject 'wrong ASIN in no-price link with fresh hash'
copy_source no-price
patch_value provider_exit_code 0
must_reject 'concealed provider failure in the second invocation'
grep -Fx 'ai-ci Amazon receipt FAIL: duplicate field or wrong provider sequence: no-price' "$tmp/check.err" >/dev/null
printf 'ai-ci Amazon independent mutation rejection: PASS (17 adversarial controls)\n'
