#!/bin/sh
set -eu

root=$(CDPATH='' cd -- "$(dirname -- "$0")/../.." && pwd -P)
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT HUP INT TERM
manifest="$root/idric/current-heads-v1.tsv"
tab=$(printf '\t')
event_ref=refs/pull/1/head

new_checkout() {
    directory="$work/$1"
    git init -q "$directory"
    git -C "$directory" remote add origin "https://github.com/$2.git"
    printf '%s\n' "$2" > "$directory/identity"
}

commit_checkout() {
    directory="$work/$1"
    git -C "$directory" add .
    git -C "$directory" -c user.name='SMS fixture' -c user.email=fixture@example.invalid commit -qm source
    git -C "$directory" rev-parse HEAD
}

new_checkout aici isomorphisms/ai-ci
new_checkout idric dilapidated-shed/Idric
new_checkout idric_net dilapidated-shed/Idric-Net
new_checkout az Ashtray-Archer/az
mkdir -p "$work/aici/source-integrity" "$work/aici/idric" "$work/aici/sms"
cp "$root/source-integrity/run.sh" "$work/aici/source-integrity/"
cp "$root/sms/sources.sh" "$root/sms/run-cross-repository.sh" "$work/aici/sms/"
cp "$manifest" "$work/aici/idric/"
aici_sha=$(commit_checkout aici)
idric_sha=$(commit_checkout idric)
idric_net_sha=$(commit_checkout idric_net)
az_sha=$(commit_checkout az)

selection="$work/accepted.tsv"
{
    printf 'role\trepository\trequested_ref\tresolved_sha\treceipt_owner\n'
    printf 'compiler\tdilapidated-shed/Idric\tIdriç\t%s\tisomorphisms/ai-ci\n' "$idric_sha"
    printf 'parser\tdilapidated-shed/Idric-Net\tsms-server-foundation\t%s\tisomorphisms/ai-ci\n' "$idric_net_sha"
    printf 'service\tAshtray-Archer/az\tmain\t%s\tisomorphisms/ai-ci\n' "$az_sha"
    printf 'acceptance\tisomorphisms/ai-ci\t%s\t%s\tisomorphisms/ai-ci\n' "$event_ref" "$aici_sha"
} > "$selection"

verify() {
    mkdir "$work/evidence-$1"
    sh "$root/sms/sources.sh" verify "$2" "$event_ref" "$aici_sha" "$3" \
        "$work/aici" "$work/idric" "$work/idric_net" "$work/az" "$work/evidence-$1"
}

reject() {
    if verify "$1" "$2" "$3" > "$work/$1.log" 2>&1; then
        printf 'accepted invalid SMS source selection: %s\n' "$1" >&2
        exit 1
    fi
    grep -F "$4" "$work/$1.log"
}

verify valid "$manifest" "$selection"
for role in acceptance compiler parser service; do
    grep -Fx "status${tab}PASS" "$work/evidence-valid/$role/before.tsv" >/dev/null
done

sed 's,Ashtray-Archer/az,dilapidated-shed/grease,' "$manifest" > "$work/grease.tsv"
reject grease "$work/grease.tsv" "$selection" 'invalid SMS roles, repositories, or receipt owner'
awk -F '\t' -v OFS="$tab" '$1 == "sms" && $4 == "acceptance" { $3 = "sms-cross-repository-receipt" } { print }' \
    "$manifest" > "$work/archive-ref.tsv"
reject archive-ref "$work/archive-ref.tsv" "$selection" 'invalid SMS roles, repositories, or receipt owner'
awk -F '\t' -v OFS="$tab" '$1 == "sms" && $4 == "service" { $5 = $2 } { print }' \
    "$manifest" > "$work/owner.tsv"
reject owner "$work/owner.tsv" "$selection" 'invalid SMS roles, repositories, or receipt owner'

awk -F '\t' -v OFS="$tab" '$1 == "compiler" { $3 = "main" } { print }' "$selection" > "$work/ref.tsv"
reject ref "$manifest" "$work/ref.tsv" 'selection differs from manifest or ai-ci event source'
awk -F '\t' -v OFS="$tab" -v sha="$idric_sha" '$1 == "acceptance" { $4 = sha } { print }' \
    "$selection" > "$work/event-sha.tsv"
reject event-sha "$manifest" "$work/event-sha.tsv" 'selection differs from manifest or ai-ci event source'
awk -F '\t' -v OFS="$tab" -v sha="$idric_sha" '$1 == "parser" { $4 = sha } { print }' \
    "$selection" > "$work/checkout-sha.tsv"
reject checkout-sha "$manifest" "$work/checkout-sha.tsv" 'SOURCE-HEAD'

git -C "$work/az" remote set-url origin https://github.com/isomorphisms/az.git
reject origin "$manifest" "$selection" 'SOURCE-REPOSITORY'
git -C "$work/az" remote set-url origin https://github.com/Ashtray-Archer/az.git
printf '%s\n' changed >> "$work/az/identity"
reject dirty "$manifest" "$selection" 'SOURCE-WORKTREE'
git -C "$work/az" restore identity

receipt="$work/candidate-receipt.tsv"
if AICI_REF="$event_ref" AICI_SHA="$aici_sha" SMS_SOURCE_SELECTION="$selection" \
    SMS_CURRENT_HEAD_RECEIPT="$receipt" SMS_CURRENT_HEAD_LOG="$work/candidate.log" \
    bash "$work/aici/sms/run-cross-repository.sh" "$work/idric_net" "$work/az" "$work/idric" \
    > "$work/candidate.stdout" 2> "$work/candidate.stderr"; then
    printf '%s\n' 'fixture unexpectedly had an executable compiler' >&2
    exit 1
fi
grep -Fx "receipt_owner${tab}isomorphisms/ai-ci" "$receipt" >/dev/null
grep -Fx "dependency${tab}isomorphisms/ai-ci${tab}$event_ref${tab}$aici_sha${tab}tracked-clean" "$receipt" >/dev/null
grep -Fx "dependency${tab}Ashtray-Archer/az${tab}main${tab}$az_sha${tab}tracked-clean" "$receipt" >/dev/null
grep -Fx "stage${tab}repository_checkouts${tab}PASS" "$receipt" >/dev/null
grep -Fx "stage${tab}compiler_build${tab}FAIL" "$receipt" >/dev/null

if AICI_REF="$event_ref" AICI_SHA="$aici_sha" SMS_SOURCE_SELECTION="$work/checkout-sha.tsv" \
    SMS_CURRENT_HEAD_RECEIPT="$receipt" SMS_CURRENT_HEAD_LOG="$work/candidate.log" \
    bash "$work/aici/sms/run-cross-repository.sh" "$work/idric_net" "$work/az" "$work/idric" \
    > "$work/candidate.stdout" 2> "$work/candidate.stderr"; then
    printf '%s\n' 'runner accepted a parser checkout it did not select' >&2
    exit 1
fi
grep -Fx "stage${tab}repository_checkouts${tab}FAIL" "$receipt" >/dev/null
grep -Fx "stage${tab}compiler_build${tab}SKIP${tab}prerequisite_not_met" "$receipt" >/dev/null
if grep -E '^(dependency|receipt_owner)' "$receipt"; then
    printf '%s\n' 'runner emitted unverified dependency identities' >&2
    exit 1
fi

mkdir "$work/idric/_"
cat > "$work/idric/_/edric" <<'EOF'
#!/bin/sh
printf '%s\n' 'lscpu: failed to enumerate CPUs: No such file or directory' \
    'Killed' 'make: *** [Makefile:256: bootstrap] Error 137' 'make: Leaving directory' >&2
exit 2
EOF
chmod +x "$work/idric/_/edric"
idric_failed_sha=$(commit_checkout idric)
awk -F '\t' -v OFS="$tab" -v sha="$idric_failed_sha" '$1 == "compiler" { $4 = sha } { print }' \
    "$selection" > "$work/killed-bootstrap.tsv"
status=0
AICI_REF="$event_ref" AICI_SHA="$aici_sha" SMS_SOURCE_SELECTION="$work/killed-bootstrap.tsv" \
    SMS_CURRENT_HEAD_RECEIPT="$receipt" SMS_CURRENT_HEAD_LOG="$work/candidate.log" \
    bash "$work/aici/sms/run-cross-repository.sh" "$work/idric_net" "$work/az" "$work/idric" \
    > "$work/candidate.stdout" 2> "$work/candidate.stderr" || status=$?
[ "$status" -eq 2 ]
grep -Fx "first_failure${tab}compiler_build${tab}make: *** [Makefile:256: bootstrap] Error 137 (exit status 2)" "$receipt" >/dev/null

printf '%s\n' 'SMS source selection controls passed'
