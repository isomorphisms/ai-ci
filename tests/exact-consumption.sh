# Sourced by the directory and live-collector fixtures. Expectations are
# authored here, independently of the verifier and its success message.
record_consumption_result() {
    ec_diagnostic=$(awk -F '\t' 'NR==1 {print $1}' "$5")
    if test "$2" = PASS; then
        ec_positive=$((ec_positive+1))
        if test "$4" != 0; then ec_refused=$((ec_refused+1)); fi
    else
        ec_negative=$((ec_negative+1))
        if test "$4" = 0; then ec_escaped=$((ec_escaped+1))
        elif test "$4" != 1 || test "$ec_diagnostic" != "$2"; then ec_wrong=$((ec_wrong+1))
        fi
    fi
    printf 'CASE\t%s\texpect=%s\texit=%s\tfirst=%s\n' "$1" "$2" "$4" "${ec_diagnostic:--}"
    (cd "$3" && sha256sum receipts.tsv consumer.tsv)
    awk -F '\t' '$1=="CONSUMPTION"' "$6"
    cat "$5"
    case $1 in
        incomplete-*) grep -Fx 'RUNTIME-EXACT-ARTIFACT-NOT-EXECUTED	other' "$5" >/dev/null || ec_wrong=$((ec_wrong+1)) ;;
        bound-*)
            grep -Fx 'CONSUMPTION	runtime	run-a	2	execute' "$6" >/dev/null || ec_wrong=$((ec_wrong+1))
            grep -Fx 'CONSUMPTION	other	run-b	2	execute' "$6" >/dev/null || ec_wrong=$((ec_wrong+1)) ;;
    esac
    if test -n "${AICI_CONSUMPTION_REPORT:-}"; then
        ec_saved=$AICI_CONSUMPTION_REPORT/$1
        mkdir -p "$ec_saved"
        cp "$3/"*.tsv "$ec_saved/"
        cp "$5" "$ec_saved/diagnostics"
        cp "$6" "$ec_saved/verdict"
        printf '%s\t%s\n' "$2" "$4" > "$ec_saved/expected-and-exit.tsv"
        (cd "$ec_saved" && sha256sum receipts.tsv consumer.tsv > inputs.sha256)
    fi
}

ec_receipt() {
    # claim, ABI, source, bytes, execution, hardware, class
    printf '%s\n' "$1	PASS	$ec_head	$3	$4	android-bionic	$2	$5	$6	none	exact-prebuilt	$7	compiler-generated	$3	semantic-pass	$3	$4	android-bionic	$2	$5	$6	none	exact-prebuilt	$7	compiler-generated	$3	semantic-pass"
}
ec_legacy() {
    printf '%s\n' "$1	$2	verify	pass" "$1	$2	execute	pass"
}
ec_rule() {
    # claim, run, count, retry rule, optional reuse and justification
    printf '%s\n' "$1	observer	$ec_producer	$2	verify-first	$3	$4	${5:--}	${6:--}"
}
ec_event() {
    # claim, ABI, run, ordinal, action, optional status, attempt and bytes
    ec_status=${6:-PASS}
    ec_exit=0
    if test "$ec_status" = FAIL; then ec_exit=7; fi
    printf '%s\n' "${7:-1}	$3.$4	observer	$ec_status	VALID	$ec_exit	-	$5	$ec_source	$ec_producer	$ec_log	-	fixture	$1	${8:-$ec_bytes}	$ec_source	android-bionic	$2	android-emulator	virtual	none	android-emulator	compiler-generated	semantic-pass	$3	$4"
}
ec_one() { ec_event runtime aarch64 run-a "$@"; }
ec_other() { ec_event other x86_64 run-b "$@"; }
ec_tables() {
    printf '%s\n' "$ec_receipt_header" "$1" > "$ec_input/receipts.tsv"
    if test "$#" = 2; then printf '%s\n' "$2" >> "$ec_input/receipts.tsv"; fi
}
ec_trace() {
    printf '%s\n' "$ec_stage_header" "$@" > "$ec_input/consumer.tsv"
}
ec_rules() {
    printf '%s\n' 'claim	actor	producer_digest	run_id	order	executions	retry	reuse_of	reason' "$@" > "$ec_input/consumption-policy.tsv"
}
ec_legacy_trace() {
    printf '%s\n' 'artifact_sha256	source_sha	action	outcome' "$@" > "$ec_input/consumer.tsv"
}
ec_test() { check_consumption_case "$1" "$2" "$ec_input"; }
ec_change() {
    awk -F '\t' -v OFS='\t' -v col="$1" -v value="$2" 'NR==3 {$col=value} {print}' "$ec_input/good" > "$ec_input/consumer.tsv"
    ec_test "$3" "$4"
}

run_consumption_cases() {
    ec_input=$1
    ec_head=$2
    mkdir -p "$ec_input"
    export AICI_CONSUMPTION_AUDIT=1
    ec_positive=0 ec_negative=0 ec_refused=0 ec_escaped=0 ec_wrong=0
    ec_source=3333333333333333333333333333333333333333
    ec_second=4444444444444444444444444444444444444444
    ec_bytes=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
    ec_distinct=bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
    ec_producer=cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
    ec_log=dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
    ec_receipt_header='id	result	head_sha	source_sha	artifact_sha256	platform	abi	execution	hardware	network	artifact_mode	evidence_class	provenance	build_sha	execution_result	required_source_sha	required_artifact_sha256	required_platform	required_abi	required_execution	required_hardware	required_network	required_artifact_mode	required_evidence_class	required_provenance	required_build_sha	required_execution_result'
    ec_prefix=$(head -1 "${root:-.}/stage-verdict/tests/observations/correct.tsv")
    ec_stage_header="$ec_prefix	claim	artifact_sha256	build_sha	platform	abi	execution	hardware	network	evidence_class	provenance	execution_result	run_id	ordinal"
    ec_main=$(ec_receipt runtime aarch64 "$ec_source" "$ec_bytes" android-emulator virtual android-emulator)
    ec_new=$(ec_receipt other aarch64 "$ec_second" "$ec_bytes" android-emulator virtual android-emulator)
    ec_x86=$(ec_receipt other x86_64 "$ec_source" "$ec_bytes" android-emulator virtual android-emulator)
    ec_pair=$(ec_legacy "$ec_bytes" "$ec_source")
    ec_tables "$ec_main"
    ec_legacy_trace "$ec_pair"
    ec_test legacy-single PASS
    ec_tables "$(printf '%s\n' "$ec_main" | awk -F '\t' -v OFS='\t' '{$17="-";print}')"
    ec_test resolved-hash PASS
    ec_tables "$ec_main" "$ec_main"
    ec_test duplicate-id RECEIPT-DUPLICATE-ID
    ec_tables "$(printf '%s\n' "$ec_main" | awk -F '\t' -v OFS='\t' '{$16="3333333333333333333333333333333333333334";print}')"
    ec_test numeric-source RECEIPT-WRONG-SOURCE
    ec_tables "$ec_main"
    ec_legacy_trace "$(ec_legacy "$ec_bytes" "$ec_second")"
    ec_test wrong-source RUNTIME-SOURCE-MISMATCH
    ec_legacy_trace "$(ec_legacy "$ec_distinct" "$ec_source")"
    ec_test substitution RUNTIME-ARTIFACT-SUBSTITUTION
    ec_legacy_trace "$ec_pair" "$ec_bytes	$ec_source	execute	fail"
    ec_test legacy-failure RUNTIME-OBSERVED-FAILURE
    ec_tables "$ec_main" "$(ec_receipt other aarch64 "$ec_source" "$ec_distinct" android-emulator virtual android-emulator)"
    ec_legacy_trace "$ec_pair" "$(ec_legacy "$ec_distinct" "$ec_source")"
    ec_test distinct-bytes PASS
    for ec_order in first last; do
        if test "$ec_order" = first; then ec_tables "$ec_new" "$ec_main"; else ec_tables "$ec_main" "$ec_new"; fi
        ec_legacy_trace "$ec_pair"
        ec_test "incomplete-$ec_order" RUNTIME-EXACT-ARTIFACT-NOT-EXECUTED
        ec_legacy_trace "$ec_pair" "$(ec_legacy "$ec_bytes" "$ec_second")"
        ec_test "complete-$ec_order" PASS
        if test "$ec_order" = first; then ec_tables "$ec_x86" "$ec_main"; else ec_tables "$ec_main" "$ec_x86"; fi
        ec_legacy_trace "$ec_pair"
        ec_test "ambiguous-$ec_order" RUNTIME-AMBIGUOUS-CLAIM
        ec_legacy_trace "$ec_pair" "$ec_pair"
        ec_test "copied-$ec_order" RUNTIME-AMBIGUOUS-CLAIM
    done

    ec_verify=$(ec_one 1 verify)
    ec_execute=$(ec_one 2 execute)
    ec_strict=$(ec_rule runtime run-a 1 none)
    ec_b=$(ec_rule other run-b 1 none)
    ec_tables "$ec_main"
    ec_trace "$ec_verify" "$ec_execute"
    ec_test missing-policy RUNTIME-POLICY-MISSING
    ec_rules
    ec_test header-only-policy RUNTIME-POLICY-MALFORMED
    ec_rules "$ec_strict"
    ec_test strict PASS
    cp "$ec_input/consumer.tsv" "$ec_input/good"
    ec_change 3 stranger wrong-executor RUNTIME-EXECUTOR-MISMATCH
    ec_change 4 FAIL false-failure RUNTIME-EXIT-CONTRADICTION
    ec_change 5 STALE stale RUNTIME-INCOMPLETE-EVIDENCE
    ec_change 6 7 false-success RUNTIME-EXIT-CONTRADICTION
    ec_change 7 9 signalled RUNTIME-INCOMPLETE-EVIDENCE
    ec_change 8 rebuild rebuild RUNTIME-REBUILD-FALLBACK
    ec_change 8 substitute explicit-substitute RUNTIME-ARTIFACT-SUBSTITUTION
    ec_change 9 "$ec_second" source RUNTIME-SOURCE-MISMATCH
    ec_change 10 "$ec_log" producer RUNTIME-EXECUTOR-MISMATCH
    ec_change 11 - missing-log RUNTIME-INCOMPLETE-EVIDENCE
    ec_change 14 unknown unbound RUNTIME-UNKNOWN-CLAIM
    ec_change 15 "$ec_distinct" bytes RUNTIME-ARTIFACT-SUBSTITUTION
    ec_change 16 "$ec_second" build RUNTIME-BUILD-MISMATCH
    ec_change 18 x86_64 abi RUNTIME-TARGET-MISMATCH
    ec_change 26 - no-order RUNTIME-ORDER-EVIDENCE
    ec_legacy_trace "$ec_pair"
    ec_test legacy-under-policy RUNTIME-ORDER-EVIDENCE
    ec_trace "$ec_execute" "$ec_verify"
    ec_test shuffled-history PASS
    ec_trace "$(ec_one 1 execute)" "$(ec_one 2 verify)"
    ec_test execute-first RUNTIME-EXECUTE-BEFORE-VERIFY
    ec_trace "$ec_verify" "$(ec_one 2 verify FAIL)" "$(ec_one 3 execute)"
    ec_test failed-verification RUNTIME-OBSERVED-FAILURE
    ec_trace "$ec_verify" "$ec_execute" "$(ec_one 3 execute FAIL)"
    ec_test late-failure RUNTIME-OBSERVED-FAILURE
    ec_trace "$ec_verify"
    ec_test missing-execution RUNTIME-EXACT-ARTIFACT-NOT-EXECUTED
    ec_trace "$ec_verify" "$ec_execute" "$ec_execute"
    ec_test duplicate-order RUNTIME-DUPLICATE-ORDINAL
    ec_trace "$ec_verify" "$(ec_one 3 execute)"
    ec_test ordinal-gap RUNTIME-ORDER-EVIDENCE
    ec_trace "$ec_verify" "$(ec_one 2 verify)" "$(ec_one 3 execute)"
    ec_test double-verify RUNTIME-DUPLICATE-VERIFY
    ec_trace "$ec_verify" "$(ec_one 2 execute PASS 2)"
    ec_test attempt-jump RUNTIME-ATTEMPT-MISMATCH
    ec_trace "$ec_verify" "$ec_execute" "$(ec_one 3 execute)"
    ec_test duplicate-execution RUNTIME-EXECUTION-COUNT
    ec_rules "$(ec_rule runtime run-a 2 none)"
    ec_test intentional-repeat PASS
    ec_trace "$ec_verify" "$ec_execute"
    ec_test short-repeat RUNTIME-EXECUTION-COUNT
    ec_rules "$ec_strict"
    ec_trace "$ec_verify" "$(ec_one 2 execute FAIL)" "$(ec_one 3 verify PASS 2)" "$(ec_one 4 execute PASS 2)"
    ec_test undeclared-retry RUNTIME-OBSERVED-FAILURE
    ec_rules "$(ec_rule runtime run-a 1 retry-once)"
    ec_test recovered PASS
    ec_trace "$ec_verify" "$(ec_one 2 execute FAIL)" "$(ec_one 3 execute PASS 2)"
    ec_test retry-no-verify RUNTIME-OBSERVED-FAILURE
    ec_trace "$ec_verify" "$ec_execute"
    ec_rules "$ec_strict" "$ec_strict"
    ec_test duplicate-rule RUNTIME-POLICY-MALFORMED
    ec_rules "$(ec_rule runtime run-b 1 none)"
    ec_test wrong-run RUNTIME-RUN-MISMATCH
    ec_rules "$ec_strict"
    ec_tables "$(ec_receipt runtime aarch64 "$ec_source" "$ec_bytes" physical physical physical-phone)"
    ec_test emulator-for-phone RUNTIME-TARGET-MISMATCH

    ec_rules "$ec_strict" "$ec_b"
    ec_trace "$ec_verify" "$(ec_other 1 verify)" "$ec_execute" "$(ec_other 2 execute)"
    ec_tables "$ec_main" "$ec_x86"
    ec_test bound-last PASS
    ec_rules "$ec_strict"
    ec_test missing-rule RUNTIME-POLICY-MISSING
    ec_rules "$ec_strict" "$ec_b"
    ec_tables "$ec_x86" "$ec_main"
    ec_test bound-first PASS
    ec_trace "$ec_verify" "$ec_execute"
    ec_test missing-second-run RUNTIME-EXACT-ARTIFACT-NOT-EXECUTED
    ec_trace "$ec_verify" "$(ec_event runtime aarch64 run-c 2 execute)"
    ec_test split-run RUNTIME-RUN-MISMATCH
    ec_trace "$ec_verify" "$ec_execute" "$(ec_event other x86_64 run-a 3 verify)" "$(ec_event other x86_64 run-a 4 execute)"
    ec_test reused-run RUNTIME-RUN-REUSED
    ec_trace "$(ec_event runtime x86_64 run-b 1 verify)" "$(ec_event other aarch64 run-a 1 verify)" "$ec_execute" "$(ec_other 2 execute)"
    ec_test swapped RUNTIME-TARGET-MISMATCH
    ec_tables "$ec_main" "$(ec_receipt other x86_64 "$ec_source" "$ec_distinct" android-emulator virtual android-emulator)"
    ec_trace "$ec_verify" "$(ec_other 1 verify PASS 1 "$ec_distinct")" "$ec_execute" "$(ec_other 2 execute PASS 1 "$ec_distinct")"
    ec_test interleaved PASS
    ec_trace "$ec_verify" "$ec_execute"
    ec_rules "$ec_strict" "$(ec_rule other run-a 1 none runtime same-observation)"
    ec_test cross-target-reuse RUNTIME-REUSE-MISMATCH
    ec_tables "$ec_main" "$ec_x86"
    ec_test cross-abi-reuse RUNTIME-REUSE-MISMATCH
    ec_tables "$ec_main" "$(ec_receipt other aarch64 "$ec_source" "$ec_bytes" android-emulator virtual android-emulator)"
    ec_test justified-reuse PASS
    ec_rules "$ec_strict" "$(ec_rule other run-a 1 none)"
    ec_test unapproved-reuse RUNTIME-RUN-REUSED
    printf 'CONSUMPTION-CASES\tpositive=%s\tnegative=%s\tescaped=%s\tfalse-refusals=%s\twrong-diagnostics=%s\n' \
        "$ec_positive" "$ec_negative" "$ec_escaped" "$ec_refused" "$ec_wrong"
    test "$ec_escaped" = 0 && test "$ec_refused" = 0 && test "$ec_wrong" = 0
}
