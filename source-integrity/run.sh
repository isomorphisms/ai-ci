#!/bin/sh
# POSIX bootstrap used before a validation runtime can be trusted.
set -eu

fail() {
    printf 'source-integrity: %s\n' "$1" >&2
    exit 1
}

if [ "$#" -lt 6 ] || [ "$5" != -- ]; then
    printf '%s\n' 'usage: run.sh ROOT GITHUB_REPOSITORY EXPECTED_COMMIT EVIDENCE_DIR -- COMMAND [ARG ...]' >&2
    exit 2
fi
root=$(CDPATH='' cd -- "$1" && pwd -P)
repository=$2 expected_head=$3 evidence=$4
shift 5
case "$repository" in
    *[!A-Za-z0-9._/-]*|/*|*/|*/*/*) fail 'SOURCE-REPOSITORY: expected one GitHub owner/repository pair' ;;
    */*) ;;
    *) fail 'SOURCE-REPOSITORY: expected one GitHub owner/repository pair' ;;
esac
case "$expected_head" in
    ''|*[!0-9a-f]*) fail 'SOURCE-HEAD: expected a complete lowercase commit ID' ;;
esac
[ "${#expected_head}" -eq 40 ] || fail 'SOURCE-HEAD: expected a complete lowercase commit ID'
case "$evidence" in
    /*) ;;
    *) fail 'SOURCE-EVIDENCE: expected an absolute evidence directory' ;;
esac
umask 077
mkdir -- "$evidence" || fail 'SOURCE-EVIDENCE: cannot create a fresh evidence directory'

source_git() {
    env -i PATH="$PATH" GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null \
        GIT_OPTIONAL_LOCKS=0 LC_ALL=C git --no-pager --no-replace-objects \
        -c core.hooksPath=/dev/null -c core.fsmonitor=false -c core.ignoreStat=false \
        -c core.fileMode=true -C "$root" "$@"
}

reject_snapshot() {
    printf 'status\tFAIL\ndiagnostic\t%s\n' "$1"
    fail "$phase: $1: $2"
}

require_clean() {
    reason=$1
    shift
    status=0
    source_git diff --quiet --no-ext-diff --no-textconv --ignore-submodules=none "$@" || status=$?
    case "$status" in
        0) ;;
        1) reject_snapshot "$reason" 'tracked Git content differs' ;;
        *) reject_snapshot 'SOURCE-OBSERVE' 'Git could not compare tracked content' ;;
    esac
}

snapshot() (
    phase=$1
    printf 'schema\taici-tracked-source-snapshot-v1\nphase\t%s\nrepository\t%s\nexpected_head\t%s\n' \
        "$phase" "$repository" "$expected_head"

    actual_root=$(source_git rev-parse --show-toplevel) ||
        reject_snapshot 'SOURCE-ROOT' 'checkout root is unavailable'
    [ "$actual_root" = "$root" ] ||
        reject_snapshot 'SOURCE-ROOT' 'the supplied directory is not the primary checkout root'
    origin=$(source_git config --local --no-includes --get-all remote.origin.url) ||
        reject_snapshot 'SOURCE-REPOSITORY' 'checkout origin is unavailable'
    case "$origin" in
        "https://github.com/$repository"|"https://github.com/$repository.git"|\
        "git@github.com:$repository"|"git@github.com:$repository.git") ;;
        *) reject_snapshot 'SOURCE-REPOSITORY' 'checkout origin differs from the expected repository' ;;
    esac
    printf 'observed_repository\t%s\n' "$repository"

    actual_head=$(source_git rev-parse --verify HEAD) ||
        reject_snapshot 'SOURCE-HEAD' 'checkout HEAD is unavailable'
    actual_tree=$(source_git rev-parse --verify 'HEAD^{tree}') ||
        reject_snapshot 'SOURCE-TREE' 'checkout tree is unavailable'
    printf 'observed_head\t%s\nobserved_tree\t%s\n' "$actual_head" "$actual_tree"
    [ "$actual_head" = "$expected_head" ] ||
        reject_snapshot 'SOURCE-HEAD' 'checkout HEAD differs from the expected commit'
    expected_tree=$(source_git rev-parse --verify "$expected_head^{tree}") ||
        reject_snapshot 'SOURCE-TREE' 'expected tree is unavailable'
    printf 'expected_tree\t%s\n' "$expected_tree"
    [ "$actual_tree" = "$expected_tree" ] ||
        reject_snapshot 'SOURCE-TREE' 'checkout tree differs from the expected commit tree'

    flags=$(source_git ls-files -v) ||
        reject_snapshot 'SOURCE-INDEX' 'Git could not read index flags'
    if printf '%s\n' "$flags" | grep -q '^[a-zS] '; then
        reject_snapshot 'SOURCE-INDEX-FLAGS' 'tracked entries are assumed unchanged or omitted'
    fi
    require_clean 'SOURCE-INDEX' --cached "$expected_head" --
    require_clean 'SOURCE-WORKTREE' --
    printf 'index\tclean\nworktree\tclean\nuntracked\texcluded\nstatus\tPASS\n'
)

snapshot before > "$evidence/before.tsv"
before=$(sha256sum "$evidence/before.tsv")

command_status=0
(cd -- "$root" && "$@") || command_status=$?
for name in command.tsv after.tsv; do
    [ ! -e "$evidence/$name" ] && [ ! -L "$evidence/$name" ] ||
        fail 'SOURCE-EVIDENCE: validator occupied a reserved evidence path'
done
printf 'schema\taici-source-validation-command-v1\nexit\t%s\n' "$command_status" > "$evidence/command.tsv"

snapshot after > "$evidence/after.tsv"
observed_before=$(sha256sum "$evidence/before.tsv") ||
    fail 'SOURCE-EVIDENCE: missing initial source observation'
[ "$observed_before" = "$before" ] ||
    fail 'SOURCE-EVIDENCE: initial source observation changed'
exit "$command_status"
