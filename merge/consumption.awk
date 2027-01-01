# Loaded by verify.sh. Keep obligations by receipt, never by checksum.
# Prefix comparisons so awk cannot round all-digit SHAs or numeric run IDs.
function same_value(a,b) { return ":" a == ":" b }
function identified(s) { return token(s) && s!="-" && s !~ /[[:cntrl:]]/ }
function audit(id,run,ordinal,action) {
    if (ENVIRON["AICI_CONSUMPTION_AUDIT"]=="1")
        print "CONSUMPTION",id,run,ordinal,action
}
function register_claim(    id,key) {
    id=$1
    if (!identified(id)) { bad("RECEIPTS-MALFORMED",id); return }
    needed[id]=1
    source[id]=$4
    artifact[id]=$5
    build[id]=$14
    target[id]=$6 FS $7 FS $8 FS $9 FS $10 FS $12 FS $13 FS $15
    known_digest[$5]=1
    key=$5 FS $4
    candidates[key]++
    candidate[key]=id
}
function consumer_header(    stages,bindings) {
    stages="attempt\tstage_id\tactor\tobservation\tevidence_validity\texit\tsignal\tcommand\tsource_identity\tproducer_digest\tlog_digest\tnative_code\tdetail"
    bindings="claim\tartifact_sha256\tbuild_sha\tplatform\tabi\texecution\thardware\tnetwork\tevidence_class\tprovenance\texecution_result\trun_id\tordinal"
    history=($0==stages FS bindings)
    if (!history && $0!="artifact_sha256\tsource_sha\taction\toutcome")
        bad("RUNTIME-CONSUMER-MALFORMED","wrong header")
}
function forbidden(action,id) {
    if (action=="rebuild") bad("RUNTIME-REBUILD-FALLBACK",id)
    else if (action=="substitute") bad("RUNTIME-ARTIFACT-SUBSTITUTION",id)
    else return 0
    return 1
}
function legacy_event(    key,id) {
    if (NF!=4 || !sha256($1) || !gitsha($2) || !member($3,"verify|execute|rebuild|substitute") || !member($4,"pass|fail|attempted")) {
        bad("RUNTIME-CONSUMER-MALFORMED",$1); return
    }
    if (forbidden($3,$1)) return
    key=$1 FS $2
    if (!($1 in known_digest)) { bad("RUNTIME-ARTIFACT-SUBSTITUTION",$1); return }
    if (!(key in candidates)) { bad("RUNTIME-SOURCE-MISMATCH",$2); return }
    if (candidates[key]!=1) { bad("RUNTIME-AMBIGUOUS-CLAIM",$1); return }
    id=candidate[key]
    audit(id,"-","-",$3)
    if ($4=="fail") bad("RUNTIME-OBSERVED-FAILURE",id)
    else if ($4=="pass") {
        if ($3=="verify") verified[id]=1
        else executed[id]=1
    }
}

# First 13 fields are the stage-verdict observation. Preserve the raw
# rows. Only complete process exits can establish this execution contract.
function observe_event(    id,run,ord,observed) {
    id=$14
    run=$25
    ord=$26
    if (forbidden($8,id)) return
    if (!(id in needed)) { bad("RUNTIME-UNKNOWN-CLAIM",id); return }
    if (NF!=26 || !posint(ord) || ord>2147483647 || !same_value($2,run "." ord)) {
        bad("RUNTIME-ORDER-EVIDENCE",id); return
    }
    if (!identified(run) || !identified($3) || !posint($1) || $1>2147483647 ||
        !member($8,"verify|execute") || !sha256($10) || !sha256($11) || $12=="" || $13=="" ||
        $5!="VALID" || !member($4,"PASS|FAIL") || !nonnegative($6) || $6>255 || $7!="-") {
        bad("RUNTIME-INCOMPLETE-EVIDENCE",id); return
    }
    if (($4=="PASS")!=($6==0)) { bad("RUNTIME-EXIT-CONTRADICTION",id); return }
    if (!same_value($15,artifact[id])) { bad("RUNTIME-ARTIFACT-SUBSTITUTION",id); return }
    if (!same_value($9,source[id])) { bad("RUNTIME-SOURCE-MISMATCH",id); return }
    if (!gitsha($16) || !same_value($16,build[id])) { bad("RUNTIME-BUILD-MISMATCH",id); return }
    observed=$17 FS $18 FS $19 FS $20 FS $21 FS $22 FS $23 FS $24
    if (observed!=target[id] || $17=="-" || $18=="-") { bad("RUNTIME-TARGET-MISMATCH",id); return }
    if ((run,ord) in event_action) { bad("RUNTIME-DUPLICATE-ORDINAL",id); return }
    if ((run in run_claim) && !same_value(run_claim[run],id)) { bad("RUNTIME-RUN-REUSED",id); return }
    run_claim[run]=id
    if ((id in claim_run) && !same_value(claim_run[id],run)) { bad("RUNTIME-RUN-MISMATCH",id); return }
    claim_run[id]=run
    event_count[run]++
    event_action[run,ord]=$8
    event_attempt[run,ord]=$1
    event_status[run,ord]=$4
    event_executor[run,ord]=$3 FS $10
    audit(id,run,ord,$8)
}
function read_policy(    id) {
    if (!header_seen) {
        header_seen=1
        if ($0!="claim\tactor\tproducer_digest\trun_id\torder\texecutions\tretry\treuse_of\treason")
            bad("RUNTIME-POLICY-MALFORMED","wrong header")
        return
    }
    id=$1
    if (NF!=9 || !(id in needed) || (id in rule) || !identified($2) || !sha256($3) ||
        !identified($4) || $5!="verify-first" || !posint($6) || $6>2147483647 ||
        !member($7,"none|retry-once") || ($8=="-" ? $9!="-" : (!identified($8) || $9=="-" || $9!~/[^[:space:]]/))) {
        bad("RUNTIME-POLICY-MALFORMED",id); return
    }
    rule_count++
    rule[id]=$2 FS $3 FS $4 FS $5 FS $6 FS $7
    executor[id]=$2 FS $3
    required_run[id]=$4
    executions[id]=$6
    retry[id]=$7
    reuse[id]=$8
    if ($8=="-") {
        if ($4 in run_owner) bad("RUNTIME-RUN-REUSED",id)
        run_owner[$4]=id
    }
}
# Ordinals are measured within the run, across all attempts. Traverse
# only as many slots as observed, even if an input advertises a huge gap.
function check_run(id,    run,i,attempt,count,checked,failed,action) {
    run=required_run[id]
    if (!(id in claim_run)) { bad("RUNTIME-EXACT-ARTIFACT-NOT-EXECUTED",id); return }
    if (!same_value(run,claim_run[id])) { bad("RUNTIME-RUN-MISMATCH",id); return }
    attempt=1
    count=0
    for (i=1; i<=event_count[run]; i++) {
        if (!((run,i) in event_action)) { bad("RUNTIME-ORDER-EVIDENCE",id); return }
        if (event_executor[run,i]!=executor[id]) { bad("RUNTIME-EXECUTOR-MISMATCH",id); return }
        action=event_action[run,i]
        if (failed) {
            if (retry[id]!="retry-once" || attempt!=1 || count || event_attempt[run,i]!=2 || action!="verify") {
                bad("RUNTIME-OBSERVED-FAILURE",id); return
            }
            attempt=2
            failed=checked=0
        }
        if (event_attempt[run,i]!=attempt) { bad("RUNTIME-ATTEMPT-MISMATCH",id); return }
        if (action=="execute" && !checked) { bad("RUNTIME-EXECUTE-BEFORE-VERIFY",id); return }
        if (event_status[run,i]=="FAIL") { failed=1; continue }
        if (action=="verify") {
            if (checked) { bad("RUNTIME-DUPLICATE-VERIFY",id); return }
            checked=1
        } else count++
    }
    if (failed) bad("RUNTIME-OBSERVED-FAILURE",id)
    else if (!count) bad("RUNTIME-EXACT-ARTIFACT-NOT-EXECUTED",id)
    else if (count!=executions[id]) bad("RUNTIME-EXECUTION-COUNT",id)
}
function check_consumption(    id,parent) {
    if (policy_hash=="" && !("consumption_policy_sha256" in st) && !("consumption_history_sha256" in st)) {
        if (history) bad("RUNTIME-POLICY-MISSING","history requires owner policy")
        for (id in needed)
            if (!verified[id] || !executed[id]) bad("RUNTIME-EXACT-ARTIFACT-NOT-EXECUTED",id)
        return
    }
    if (!sha256(policy_hash) || !same_value(policy_hash,st["consumption_policy_sha256"])) {
        bad("RUNTIME-POLICY-DIGEST",policy_file); return
    }
    if (!sha256(history_hash) || !same_value(history_hash,st["consumption_history_sha256"]))
        bad("RUNTIME-HISTORY-DIGEST",consumer_file)
    if (!history) bad("RUNTIME-ORDER-EVIDENCE","stage history required")
    if (!rule_count) { bad("RUNTIME-POLICY-MALFORMED","no rules"); return }
    for (id in needed) {
        if (!(id in rule)) { bad("RUNTIME-POLICY-MISSING",id); continue }
        parent=reuse[id]
        if (parent=="-") check_run(id)
        else if (!(parent in rule) || reuse[parent]!="-" || (id in claim_run) ||
                 rule[id]!=rule[parent] || target[id]!=target[parent] ||
                 !same_value(source[id],source[parent]) || !same_value(artifact[id],artifact[parent]) ||
                 !same_value(build[id],build[parent])) bad("RUNTIME-REUSE-MISMATCH",id)
        else audit(id,required_run[id],"-","reuse:" parent)
    }
}
