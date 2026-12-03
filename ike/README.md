# Ike shadow build

This directory is AICI's first consumer slice for Ike.

AICI still compiles and self-tests its core verifier directly. In parallel, the
self-test workflow bootstraps one exact Ike revision directly from `ike.c`,
uses this literal `Ikefile` to build and self-test the same AICI core through
Ike, compares the resulting binary with the direct build, and independently
checks Ike's `ike-build-v1` receipt. The push and pull-request self-test also
matches the observed result of each case to `tests/cases.tsv`, including the
expected diagnostic. Before either self-test runs, the job snapshots the case
manifest and reads every registered `contracts/**/*.contract.tsv` (including
files directly under `contracts/`). Each contract requires one positive
observation and one targeted observation per declared diagnostic. Both direct
and Ike output must match that inventory, including the contract and fixture
role, and each obligation must have a matching executed case. Coverage order
may vary. Case order still follows the manifest.

The job damages copies of the fresh output, checks each rejection diagnostic,
and compares the names actually rejected with the controls defined by the
mutator. The artifact includes the inputs, transcripts, and rejection details.

The receipt verifier does not trust Ike's PASS result. It requires the selected
target, caller-anchored Ikefile identity, POSIX recipe-runner identity, exact
rule/recipe order, zero recipe statuses, and final PASS result. Targeted
known-bad fixtures mutate each of those fields.

The job repeats the invocation with an up-to-date binary and a future-dated
self-test target. Ike legitimately skips both recipes and exits successfully.
The fresh-build verifier must reject that receipt for missing recipe execution.

## Caller-supplied receipt expectations

Use `aici-ike-receipt verify-plan RECEIPT IKEFILE_IDENTITY PLAN` when the caller
owns the approved target, runner and recipe order. The plan is a UTF-8 or ASCII
TSV with LF line endings. Its first row is `schema<TAB>ike-fresh-plan-v1`, followed
by selected target hex, runner mode and runner identity hex in the v1 receipt
format. Then list every required rule and recipe event using the same format as
the receipt. Use contiguous indices starting at zero. Recipes belong to the
most recent rule and require exit zero. A fresh plan needs at least one recipe.
See [the core plan](core-plan.tsv) and [the alternate leaf plan](tests/fixtures/leaf-plan.tsv).

The caller supplies the approved Ikefile identity separately. The verifier
matches each expected record, requires final PASS after the planned events,
and refuses trailing receipt data. Core CI exercises both verifier commands on
its actual build and on a real zero-recipe run. An independent alternate-target
fixture verifies both real runner modes and one rule that runs two recipes.
The plan must identify the built-in runner as `POSIX-system()` or supply the
absolute path for an external runner. Neither mode permits a NUL byte in the
identity.

Establish the plan independently of the build receipt. The runner identity in
Ike v1 is a label or path. Source, attempt and executable bytes need separate
evidence, and the caller still checks the actual build outputs. Core CI retains
its source guard, direct binary comparison and case coverage checks.
