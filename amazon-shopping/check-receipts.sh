#!/bin/sh
# Independent oracle for source-pinned Flexible Pipes Amazon shopping receipts.
# It checks the command that actually ran, never executes a substitute AZ.
set -eu
fail() { printf 'ai-ci Amazon receipt FAIL: %s\n' "$*" >&2; exit 1; }
[ "$#" -eq 2 ] || fail "usage: check-receipts.sh ACCEPTANCE_DIR FLEXIBLE_PIPES_CHECKOUT"
receipts_root=$1
fp_root=$2
[ -d "$receipts_root" ] || fail "no retained acceptance receipts"
[ -f "$fp_root/pipelines/amazon-product-lookup.json" ] ||
    fail "missing checked-in Amazon pipeline specification"
command -v jq >/dev/null 2>&1 || fail "missing jq"
command -v sha256sum >/dev/null 2>&1 || fail "missing sha256sum"
commit=$(git -C "$fp_root" rev-parse HEAD) || fail "missing repository revision"
spec_sha=$(sha256sum "$fp_root/pipelines/amazon-product-lookup.json" | awk '{print $1}')

require_line() {
    file=$1
    key=$2
    value=$3
    grep -Fx "$(printf '%s\t%s' "$key" "$value")" "$file" >/dev/null ||
        fail "missing or contradicted $key=$value in $file"
}

check_lane() {
    lane=$1
    expected_exec=$2
    expected_status=$3
    action=$4
    target=$5
    role=$6
    providers=$7
    found=0
    for receipt in "$receipts_root/$lane"/amazon-product-lookup-*/receipt.json; do
        [ -f "$receipt" ] || fail "missing receipt for lane $lane"
        found=$((found + 1))
        [ "$found" -eq 1 ] || fail "ambiguous duplicate receipts for $lane"
        dir=${receipt%/*}
        out=$dir/01-product-lookup/stdout.bin
        err=$dir/01-product-lookup/stderr.bin
        [ -f "$out" ] && [ -f "$err" ] || fail "missing retained raw stage stream in $lane"
        observed_out=$(sha256sum "$out" | awk '{print $1}')
        observed_err=$(sha256sum "$err" | awk '{print $1}')
        jq -e --arg c "$commit" --arg p "$spec_sha" --arg so "$observed_out" --arg se "$observed_err" \
            --arg action "$action" --arg target "$target" --arg role "$role" \
            --arg status "$expected_exec" '
          .schema_version == 1 and
          .pipeline == "amazon-product-lookup" and
          .repository_commit == $c and
          .pipeline_sha256 == $p and
          .status == $status and
          (.stages | length) == 1 and
          .stages[0].kind == "command" and
          .stages[0].name == "product-lookup" and
          .stages[0].argv == ["/bin/sh", "scripts/amazon-product-lookup",
                             $action, $target, $role, "macguyver03-20"] and
          .stages[0].stdout_sha256 == $so and
          .stages[0].stderr_sha256 == $se and
          .parameters == {action:$action, target:$target, role:$role, tag:"macguyver03-20"}
        ' "$receipt" >/dev/null || fail "source/command/status/hash mismatch: $lane"
        if [ "$expected_exec" = PASS ]; then
            jq -e '.stages[0].exit_code == 0' "$receipt" >/dev/null ||
                fail "successful runner hides failed stage: $lane"
        else
            # The pinned product-lookup script exits 2 when it emits BLOCKED.
            # Missing fields, signals and setup failures cannot prove that refusal.
            jq -e '.stages[0].exit_code == 2' "$receipt" >/dev/null ||
                fail "expected BLOCKED stage exit 2: $lane"
        fi
        # Ordinary receipt fields are singletons. The price fixture alone
        # records two provider invocations. Check both in their actual order.
        LC_ALL=C awk -F '\t' -v events="$providers" '
          BEGIN { count = (events == "-" ? 0 : split(events, expected, ",")) }
          $1 == "provider_command" {
              if (step != 0 || NF != 2) exit 1
              command = $2; step = 1; next
          }
          step == 1 && $1 == "provider_exit_code" {
              if (NF != 2 || command ":" $2 != expected[++n]) exit 1
              step = 2; next
          }
          (step == 2 && $1 == "provider_stdout_sha256") ||
          (step == 3 && $1 == "provider_stderr_sha256") {
              if (NF != 2 || length($2) != 64 || $2 ~ /[^0-9a-f]/) exit 1
              step = (step == 2 ? 3 : 0); next
          }
          step || $1 ~ /^provider_(exit_code|stdout_sha256|stderr_sha256)$/ || seen[$1]++ {exit 1}
          END { if (step || n != count) exit 1 }
        ' "$out" || fail "duplicate field or wrong provider sequence: $lane"
        require_line "$out" action "$action"
        require_line "$out" repair_role "$role"
        require_line "$out" associates_tag macguyver03-20
        require_line "$out" status "$expected_status"
        if [ "$expected_status" = BLOCKED ] && grep -Eq '^affiliate_link|amazon[.]com/dp/' "$out"; then
            fail "blocked lane emitted a purchase link: $lane"
        fi
        # Three different negative cases share the same argv and status.
        case $lane in
            no-az) diagnostic="kitchen amazon-az: AZ backend not readable:" ;;
            no-grease) diagnostic="kitchen amazon-az: Grease executable not found or not executable" ;;
            swapped) diagnostic="Kitchen AZ helper bytes differ from the pinned blob" ;;
            no-price) diagnostic="az: Creators API credentials are not configured." ;;
            search-challenge) diagnostic="az: search_status=CHALLENGE asin_count=0" ;;
            *) diagnostic= ;;
        esac
        if [ -n "$diagnostic" ]; then
            grep -Fq "$diagnostic" "$err" || fail "wrong refusal diagnostic: $lane"
        fi
        require_line "$out" availability UNKNOWN
        require_line "$out" price UNKNOWN
        require_line "$out" identity_evidence NOT_LIVE_VERIFIED
        require_line "$out" affiliate_disclosure "The operator may earn from qualifying purchases"
        if grep -Eq "$(printf '(^status\tQUALIFIED$|^availability\tAVAILABLE$)')" "$out"; then
            fail "unverified offer promoted to qualified: $lane"
        fi
    done
    [ "$found" -eq 1 ] || fail "no exactly one retained receipt for $lane"
}

# Fixture identity belongs to the independent verifier, not to the submitted receipt.
check_lane link-good PASS PARTIAL link B000CCFXYY exterior-weatherstrip link:0
check_lane moisture PASS PARTIAL link B000PEZ1L4 interior-moisture-barrier link:0
check_lane wrong-fit FAIL BLOCKED link B000PEZ1L4 exterior-weatherstrip -
check_lane malformed FAIL BLOCKED link NO exterior-weatherstrip -
check_lane no-evidence FAIL BLOCKED link B012345678 exterior-weatherstrip -
check_lane no-price PASS PARTIAL price B000CCFXYY exterior-weatherstrip link:0,price:2
check_lane no-az FAIL BLOCKED link B000CCFXYY exterior-weatherstrip link:2
check_lane no-grease FAIL BLOCKED link B000CCFXYY exterior-weatherstrip link:2
check_lane search-fixture PASS PARTIAL search fixture unknown search:0
check_lane search-challenge FAIL BLOCKED search fixture unknown search:5
check_lane swapped FAIL BLOCKED link B000CCFXYY exterior-weatherstrip link:2

find_stdout() {
    lane=$1
    for f in "$receipts_root/$lane"/amazon-product-lookup-*/01-product-lookup/stdout.bin; do
        [ -f "$f" ] || fail "missing $lane stdout"
        printf '%s\n' "$f"
    done
}
good=$(find_stdout link-good)
moisture=$(find_stdout moisture)
wrong=$(find_stdout wrong-fit)
unknown=$(find_stdout no-price)
search=$(find_stdout search-fixture)

require_line "$good" product_role exterior-weatherstrip
require_line "$good" product_name "3M Black Super Weatherstrip Adhesive 03602"
require_line "$good" affiliate_link "https://www.amazon.com/dp/B000CCFXYY?tag=macguyver03-20"
require_line "$good" provider_command link
require_line "$good" provider_exit_code 0
require_line "$moisture" product_role interior-moisture-barrier
require_line "$moisture" affiliate_link "https://www.amazon.com/dp/B000PEZ1L4?tag=macguyver03-20"
grep -Fq "a different repair role" "$wrong" ||
    fail "wrong-role case did not reject the historical mismatch"
require_line "$(find_stdout malformed)" reason "ASIN must be exactly ten characters"
require_line "$(find_stdout no-evidence)" reason "no recorded identity/use evidence for this ASIN and repair role"
require_line "$unknown" product_role exterior-weatherstrip
require_line "$unknown" product_name "3M Black Super Weatherstrip Adhesive 03602"
require_line "$unknown" affiliate_link "https://www.amazon.com/dp/B000CCFXYY?tag=macguyver03-20"
require_line "$unknown" price_status UNKNOWN_OR_UNAVAILABLE_CREDENTIALS
require_line "$search" search_status EXTRACTED_UNVERIFIED
printf 'ai-ci Amazon independent receipt oracle PASS: %s (fixtures, no live Amazon seller/stock)\n' "$commit"
