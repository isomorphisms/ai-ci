#!/bin/sh
set -eu

guard=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)/run.sh
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT HUP INT TERM
root="$temp/primary checkout"
repository=example/source-guard
mkdir "$root"
git -C "$root" init --quiet
git -C "$root" config user.email source-guard@example.invalid
git -C "$root" config user.name 'Source Guard Fixture'
git -C "$root" remote add origin "https://github.com/$repository"
printf 'registered source\n' > "$root/compiler.txt"
printf 'generated output\n' > "$root/generated.txt"
git -C "$root" add compiler.txt generated.txt
git -C "$root" commit --quiet -m 'Commit validator inputs'
head=$(git -C "$root" rev-parse HEAD)
tree=$(git -C "$root" rev-parse 'HEAD^{tree}')
synthetic=$(printf 'synthetic merge fixture\n' | git -C "$root" commit-tree "$tree" -p "$head")

run_guard() {
    name=$1
    shift
    sh "$guard" "$root" "$repository" "$head" "$temp/$name" -- "$@"
}

reject() {
    name=$1 diagnostic=$2
    shift 2
    status=0
    run_guard "$name" "$@" > "$temp/$name.stdout" 2> "$temp/$name.stderr" || status=$?
    [ "$status" -eq 1 ]
    grep -F "$diagnostic" "$temp/$name.stderr"
}

assert_row() {
    grep -Fx "$(printf '%s\t%s' "$2" "$3")" "$temp/$1" >/dev/null
}

run_guard clean sh -ec 'test -f compiler.txt; printf "retained log\n" > validator.log'
assert_row clean/before.tsv observed_head "$head"
assert_row clean/after.tsv observed_head "$head"
assert_row clean/before.tsv observed_tree "$tree"
assert_row clean/after.tsv observed_tree "$tree"
assert_row clean/after.tsv untracked excluded
assert_row clean/after.tsv status PASS
assert_row clean/command.tsv exit 0
reject clean 'SOURCE-EVIDENCE: cannot create a fresh evidence directory' false

git -C "$root" remote set-url origin https://github.com/example/other
reject wrong-origin 'before: SOURCE-REPOSITORY' false
git -C "$root" remote set-url origin "https://github.com/$repository"

printf 'dirty\n' > "$root/compiler.txt"
reject dirty 'before: SOURCE-WORKTREE' false
[ ! -e "$temp/dirty/command.tsv" ]
git -C "$root" add compiler.txt
reject staged 'before: SOURCE-INDEX' false
git -C "$root" restore --source="$head" --staged --worktree compiler.txt

git -C "$root" update-index --assume-unchanged compiler.txt
reject hidden-index 'before: SOURCE-INDEX-FLAGS' false
git -C "$root" update-index --no-assume-unchanged compiler.txt

git -C "$root" checkout --quiet --detach "$synthetic"
reject synthetic 'before: SOURCE-HEAD' false
assert_row synthetic/before.tsv observed_tree "$tree"
git -C "$root" checkout --quiet --detach "$head"

reject rewritten 'after: SOURCE-WORKTREE' \
    sh -ec 'printf "workflow repaired it\n" > compiler.txt; exit 7'
assert_row rewritten/command.tsv exit 7
assert_row rewritten/after.tsv status FAIL
assert_row rewritten/after.tsv observed_head "$head"
git -C "$root" restore compiler.txt

reject moved 'after: SOURCE-HEAD' git checkout --quiet --detach "$synthetic"
assert_row moved/after.tsv observed_head "$synthetic"
git -C "$root" checkout --quiet --detach "$head"

reject reserved 'SOURCE-EVIDENCE: validator occupied a reserved evidence path' \
    sh -ec 'printf "stale result\n" > "$1/after.tsv"' sh "$temp/reserved"
reject removed-initial 'SOURCE-EVIDENCE: missing initial source observation' \
    rm "$temp/removed-initial/before.tsv"

status=0
run_guard command-failure sh -ec 'exit 7' || status=$?
[ "$status" -eq 7 ]
assert_row command-failure/command.tsv exit 7
assert_row command-failure/after.tsv status PASS

git -C "$root" show "$head:generated.txt" > "$temp/committed.txt"
run_guard regenerated sh -ec 'printf "generated output\n" > "$1"; cmp "$1" "$2"' \
    sh "$temp/regenerated.txt" "$temp/committed.txt"
status=0
run_guard mismatch sh -ec 'printf "unexpected output\n" > "$1"; cmp "$1" "$2"' \
    sh "$temp/regenerated.txt" "$temp/committed.txt" || status=$?
[ "$status" -eq 1 ]
assert_row mismatch/command.tsv exit 1
assert_row mismatch/after.tsv status PASS
printf '%s\n' 'Tracked-source validation controls passed'
