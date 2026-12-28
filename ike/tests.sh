#!/bin/sh
set -eu

if [ "$#" -ne 1 ] && [ "$#" -ne 2 ]; then
    echo "usage: $0 ABSOLUTE_VERIFIER [ABSOLUTE_IKE]" >&2
    exit 2
fi

verifier=$1
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
fixtures="$root/tests/fixtures"
identity='fixture:ikfile-v1'
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM

"$verifier" verify "$fixtures/good.tsv" "$identity"

check_bad()
{
    name=$1
    diagnostic=$2
    if "$verifier" verify "$fixtures/$name" "$identity" \
        >"$tmp/$name.out" 2>"$tmp/$name.err"; then
        echo "expected $name to fail" >&2
        exit 1
    fi
    grep -Fqx "aici-ike-receipt: $diagnostic" "$tmp/$name.err"
}

check_bad bad-target.tsv 'selected target mismatch'
check_bad bad-identity.tsv 'Ikefile identity mismatch'
check_bad bad-runner.tsv 'recipe runner identity mismatch'
check_bad bad-recipe.tsv 'compile recipe mismatch'
check_bad bad-recipe-status.tsv 'compile recipe mismatch'
check_bad bad-final.tsv 'final result mismatch'
check_bad bad-truncated.tsv 'compile rule mismatch'

"$verifier" verify-plan "$fixtures/good.tsv" "$identity" "$root/core-plan.tsv"
"$verifier" verify-plan "$fixtures/leaf-receipt.tsv" "$identity" "$fixtures/leaf-plan.tsv"

check_plan_bad()
{
    receipt=$1
    plan=$2
    diagnostic=$3
    if "$verifier" verify-plan "$receipt" "$identity" "$plan" \
        >"$tmp/plan.out" 2>"$tmp/plan.err"; then
        echo "expected caller-plan verification to fail: $diagnostic" >&2
        exit 1
    fi
    grep -Fqx "aici-ike-receipt: $diagnostic" "$tmp/plan.err"
}

core_plan="$root/core-plan.tsv"
leaf_plan="$fixtures/leaf-plan.tsv"
leaf_receipt="$fixtures/leaf-receipt.tsv"

check_plan_bad "$fixtures/bad-target.tsv" "$core_plan" 'selected target mismatch'
check_plan_bad "$fixtures/bad-identity.tsv" "$core_plan" 'Ikefile identity mismatch'
check_plan_bad "$fixtures/bad-runner.tsv" "$core_plan" 'recipe runner identity mismatch'
check_plan_bad "$fixtures/bad-recipe.tsv" "$core_plan" 'planned event mismatch'
check_plan_bad "$fixtures/bad-recipe-status.tsv" "$core_plan" 'planned event mismatch'
check_plan_bad "$fixtures/bad-final.tsv" "$core_plan" 'final result mismatch'

{ head -n 5 "$leaf_receipt"; tail -n 1 "$leaf_receipt"; } >"$tmp/no-op.tsv"
check_plan_bad "$tmp/no-op.tsv" "$leaf_plan" 'missing required recipe in fresh build'

head -n 4 "$leaf_plan" >"$tmp/empty-plan.tsv"
check_plan_bad "$tmp/no-op.tsv" "$tmp/empty-plan.tsv" 'plan requires at least one recipe'

sed '6s/^recipe.1/recipe\t2/' "$leaf_plan" >"$tmp/wrong-index.tsv"
check_plan_bad "$leaf_receipt" "$tmp/wrong-index.tsv" 'invalid plan event index or kind'

{ head -n 4 "$leaf_receipt"; printf 'recipe_runner_identity_hex\t%s\000extra\n' '2f6f70742f61646d69747465642f6c6561662d72756e6e6572'; tail -n 3 "$leaf_receipt"; } >"$tmp/nul.tsv"
check_plan_bad "$tmp/nul.tsv" "$leaf_plan" 'recipe runner identity mismatch'

{ cat "$leaf_receipt"; tail -n 1 "$leaf_receipt"; } >"$tmp/trailing.tsv"
check_plan_bad "$tmp/trailing.tsv" "$leaf_plan" 'unexpected trailing data'

check_impossible_runner()
{
    plan=$1
    receipt=$2
    runner_hex=$3
    reason=$4
    row="recipe_runner_identity_hex$(printf '\t')$runner_hex"
    sed "s/^recipe_runner_identity_hex.*/$row/" "$plan" > "$tmp/impossible.plan"
    sed "s/^recipe_runner_identity_hex.*/$row/" "$receipt" > "$tmp/impossible.tsv"
    check_plan_bad "$tmp/impossible.tsv" "$tmp/impossible.plan" "$reason"
}

check_impossible_runner "$core_plan" "$fixtures/good.tsv" 2f62696e2f7368 \
    'invalid planned POSIX-system runner identity'
check_impossible_runner "$leaf_plan" "$leaf_receipt" 62696e2f7368 \
    'planned external runner path must be absolute'
check_impossible_runner "$leaf_plan" "$leaf_receipt" 2f62696e2f73680078 \
    'planned external runner contains a NUL byte'

# Change both inputs so a simple equality check cannot reject the mutation.
with_encoded_nul()
{
    awk -F '\t' -v OFS='\t' -v event="$1" -v column="$2" '
        $1 == event || (event == "rule" && $1 == "recipe") { $column = $column "00" }
        { print }
    ' "$3"
}

check_impossible_string()
{
    with_encoded_nul "$1" "$2" "$leaf_plan" >"$tmp/impossible-string.plan"
    with_encoded_nul "$1" "$2" "$leaf_receipt" >"$tmp/impossible-string.tsv"
    check_plan_bad "$tmp/impossible-string.tsv" "$tmp/impossible-string.plan" "$3"
}

check_impossible_string selected_target_hex 2 'invalid plan target'
check_impossible_string rule 3 'invalid plan rule target'
check_impossible_string recipe 4 'invalid plan recipe'

if [ "$#" -eq 1 ]; then
    exit 0
fi
ike=$2

# Independently require a non-default target, two rules and three recipes.
cat > "$tmp/Ikefile" <<'EOF'
decoy depends on
    exit 97

report depends on prepared
    printf 'finished\n' >> report

prepared depends on
    printf 'first\n' > prepared
    printf 'second\n' >> prepared
EOF

hex()
{
    printf '%s' "$1" | od -An -tx1 -v | tr -d ' \n'
}

actual_graph_digest=$(sha256sum < "$tmp/Ikefile")
actual_graph="sha256:${actual_graph_digest%% *}"
for mode in posix-system external-source-file; do
    case "$mode" in
        posix-system) runner=; runner_identity='POSIX-system()' ;;
        external-source-file) runner=/bin/sh; runner_identity=$runner ;;
    esac
    {
        printf 'schema\tike-fresh-plan-v1\nselected_target_hex\t%s\n' "$(hex report)"
        printf 'recipe_runner_mode\t%s\nrecipe_runner_identity_hex\t%s\n' "$mode" "$(hex "$runner_identity")"
        printf 'rule\t0\t%s\n' "$(hex prepared)"
        printf 'recipe\t1\t%s\t%s\t0\n' "$(hex prepared)" "$(hex "printf 'first\n' > prepared")"
        printf 'recipe\t2\t%s\t%s\t0\n' "$(hex prepared)" "$(hex "printf 'second\n' >> prepared")"
        printf 'rule\t3\t%s\n' "$(hex report)"
        printf 'recipe\t4\t%s\t%s\t0\n' "$(hex report)" "$(hex "printf 'finished\n' >> report")"
    } > "$tmp/$mode.plan"
    (
        cd "$tmp"
        IKE_RECIPE_RUNNER="$runner" IKE_RECEIPT="$mode.tsv" IKE_IKEFILE_IDENTITY="$actual_graph" "$ike" report
    )
    "$verifier" verify-plan "$tmp/$mode.tsv" "$actual_graph" "$tmp/$mode.plan"
    printf 'first\nsecond\n' | cmp - "$tmp/prepared"
    printf 'finished\n' | cmp - "$tmp/report"
    rm -- "$tmp/prepared" "$tmp/report"
    printf 'Verified two rules and three real recipes through %s\n' "$mode"
done
