#!/usr/bin/env bash

set -Eeuo pipefail

idric_net_input=${1:?usage: run-cross-repository.sh IDRIC_NET AZ IDRIC_REPO}
az_input=${2:?usage: run-cross-repository.sh IDRIC_NET AZ IDRIC_REPO}
idric_input=${3:?usage: run-cross-repository.sh IDRIC_NET AZ IDRIC_REPO}
here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
aici=$(CDPATH='' cd -- "$here/.." && pwd)
idric_net=$(CDPATH='' cd -- "$idric_net_input" && pwd)
az=$(CDPATH='' cd -- "$az_input" && pwd)
idric=$(CDPATH='' cd -- "$idric_input" && pwd)
compiler="$idric/_/build/exec/idris2"
idris_prefix=${IDRIS2_PREFIX:-"$idric/_/bootstrap-build"}
LD_LIBRARY_PATH="$idris_prefix/idris2-0.8.0/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export IDRIS2_PREFIX="$idris_prefix" LD_LIBRARY_PATH
receipt=${SMS_CURRENT_HEAD_RECEIPT:-"$aici/sms/build/current-head-receipt.tsv"}
log=${SMS_CURRENT_HEAD_LOG:-"$aici/sms/build/current-head.log"}
current_stage=repository_checkouts
stage_log_start=1
passed=
dependencies=

repo_sha() { git -C "$1" rev-parse HEAD; }
repo_ref() {
  git -C "$1" symbolic-ref --quiet --short HEAD || printf detached
}
aici_ref=${AICI_REF:-$(repo_ref "$aici")}
aici_sha=${AICI_SHA:-$(repo_sha "$aici")}
manifest="$aici/idric/current-heads-v1.tsv"
source_work=$(mktemp -d)
trap 'rm -rf -- "$source_work"' EXIT
selection=${SMS_SOURCE_SELECTION:-"$source_work/selection.tsv"}
source_evidence=${SMS_SOURCE_EVIDENCE:-"$source_work/evidence"}

mkdir -p "$(dirname -- "$receipt")"
: > "$log"

write_receipt() {
  outcome=$1
  diagnostic=${2:-none}
  {
    printf 'CURRENT_HEAD_COMPATIBILITY\t2\n'
    if [[ -n $dependencies ]]; then
      printf '%s\n' "$dependencies"
    fi
    for stage in repository_checkouts compiler_build parser_build command_line_service_tests cross_repository_probe hostile_self_tests; do
      if [[ " $passed " == *" $stage "* ]]; then
        printf 'stage\t%s\tPASS\n' "$stage"
      elif [[ $stage == "$current_stage" ]]; then
        printf 'stage\t%s\t%s\n' "$stage" "$outcome"
      else
        printf 'stage\t%s\tSKIP\tprerequisite_not_met\n' "$stage"
      fi
    done
    if [[ $outcome == FAIL ]]; then
      printf 'first_failure\t%s\t%s\n' "$current_stage" "$diagnostic"
    else
      printf 'first_failure\tnone\n'
    fi
  } > "$receipt"
}

fail_receipt() {
  status=$?
  trap - ERR
  diagnostic=$(tail -c "+$stage_log_start" "$log" | awk '
    /^FAIL([[:space:]]|$)|^Error:|^usage:|^sms-source:|^make(\[[0-9]+\])?: \*\*\*/ { fatal = $0 }
    /unsupported|rejected|not found|No such file/ { detail = $0 }
    NF { last = $0 }
    END { if (fatal != "") print fatal; else if (detail != "") print detail; else if (last != "") print last }
  ' | tr '\t\r' '  ' || true)
  write_receipt FAIL "${diagnostic:+$diagnostic }(exit status $status)"
  cat "$receipt" >&2
  exit "$status"
}
trap fail_receipt ERR

run_logged() {
  "$@" 2>&1 | tee -a "$log"
}

start_stage() {
  current_stage=$1
  stage_log_start=$(($(wc -c < "$log") + 1))
}

if [[ -z ${SMS_SOURCE_SELECTION:-} ]]; then
  sh "$here/sources.sh" select "$manifest" "$aici_ref" "$aici_sha" > "$selection" 2> "$log"
fi
mkdir -- "$source_evidence"
run_logged sh "$here/sources.sh" verify "$manifest" "$aici_ref" "$aici_sha" "$selection" \
  "$aici" "$idric" "$idric_net" "$az" "$source_evidence"
dependencies=$(awk -F '\t' 'BEGIN { OFS = "\t" }
  NR > 1 { if ($1 == "acceptance") print "receipt_owner", $5
           print "dependency", $2, $3, $4, "tracked-clean" }
' "$selection")
passed=repository_checkouts

start_stage compiler_build
if [[ ! -x "$compiler" ]]; then
  run_logged "$idric/_/edric" bootstrap
fi
PATH="$idric/_/.tools/bin:$PATH"
export PATH
run_logged "$compiler" --version
passed="$passed compiler_build"

start_stage parser_build
run_logged make -C "$idric_net" clean sms-request IDRIC="$compiler"
parser="$idric_net/build/exec/idric-sms-request"
service="$az/bin/idric_sms_service"
[ -x "$parser" ] || { printf 'compiled parser is missing: %s\n' "$parser" | tee -a "$log" >&2; false; }
passed="$passed parser_build"

start_stage command_line_service_tests
run_logged env IDRIC_SMS_REQUEST="$parser" make -C "$az" test-sms
passed="$passed command_line_service_tests"

start_stage cross_repository_probe
run_logged env SMS_SERVICE="$service" IDRIC_SMS_REQUEST="$parser" bash "$here/probe.sh"
passed="$passed cross_repository_probe"

start_stage hostile_self_tests
hostile_service="$here/fixtures/hostile-service.sh"
for fixture in \
  missing_authorization:authorization_provenance \
  early_send:not_early \
  cancelled_delivery:cancelled_stays_cancelled \
  collapsed_same_time:same_time_distinct
do
  case_name=${fixture%%:*}
  expected=${fixture#*:}
  hostile_log=$(mktemp)
  if REAL_SMS_SERVICE="$service" SMS_HOSTILE_CASE="$case_name" \
      SMS_SERVICE="$hostile_service" IDRIC_SMS_REQUEST="$parser" \
      bash "$here/probe.sh" >"$hostile_log" 2>&1; then
    printf 'broken hostile service passed: %s\n' "$case_name" | tee -a "$log" >&2
    rm -f -- "$hostile_log"
    false
  fi
  expected_line=$(printf 'FAIL\t%s\t' "$expected")
  if ! grep -F "$expected_line" "$hostile_log" >/dev/null; then
    sed -n '1,120p' "$hostile_log" | tee -a "$log" >&2
    printf 'hostile %s did not fail at %s\n' "$case_name" "$expected" | tee -a "$log" >&2
    rm -f -- "$hostile_log"
    false
  fi
  rm -f -- "$hostile_log"
  printf 'PASS\thostile_%s\ttargeted broken service was rejected\n' "$case_name" | tee -a "$log"
done
passed="$passed hostile_self_tests"
current_stage=complete
write_receipt PASS none
trap - ERR
cat "$receipt"
