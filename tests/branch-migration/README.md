# Branch migration acceptance

The [read-only workflow](../../.github/workflows/branch-migration.yml) records
the exact source combinations. It runs on pushes and pull requests without a
branch or path filter, so a rename cannot silence this check. Ordinary runs
exercise positive cases and reproduce known failures. Manual qualification
also requires the selected policies to work together. A successful fixture run
alone gives no permission to integrate or publish.

## What to test before a change

| Question | Evidence and owner |
| --- | --- |
| Can a new checkout and yesterday's workspace both advance? | Feed real disposable Git clones through Cat Food, advance the upstream, fetch normally, then feed again. Check tracking, tips, work preservation and fetch configuration. Cat Food owns any migration or refusal. |
| Does the work still select the right source? | Read all Cat Food selectors, Idriç inventory repository/ref pairs and current lanes. Compare default followers with both symbolic HEAD and the advertised object. Seven explicit work branches are scoped to the exact source, repository and selector. A headless or inaccessible remote fails. |
| Can the event reach the workflow? | Check push and PR **base** branch eligibility for the workflows in `default-push.txt` and the named consumer workflows. A tag-only event, a missing event, exclusion rules or an unrecognized branch filter cannot pass. The profile accepts unfiltered events or literal inclusion. It does not evaluate activities, path coverage, job expressions or dispatch a workflow. The broader [workflow contract](../../docs/workflow-source.md) covers other predicates. |
| Did a historical reference really become stale? | Require the two specific historical compiler specimens at their original hashes, even if their branches disappeared. Fetch the four moving backend and keyboard branches independently and compare their tips. Parsing uses LibYAML via PyYAML for both flow and block syntax. |
| Does the selected policy behave correctly? | Compare Wegert's F-Droid test and production policy pins. Run the real gates against controlled push records and run Wegert's offline collector fixtures. A historical main push can remain valid evidence while a current main push must fail. Qualification checks the pin against the advertised AI-CI default and full history. |
| Can a consumer call the selected implementation? | Exercise the Cat Food planner, Kitchen movie assembly with FFmpeg and Idriç device-action matrix with both the pinned and candidate source guard. Resolve the handoff action, its self-pin, checkout wiring, FP script and pipeline arguments from Git objects. The latter is a source-level check. Run the registered Android producer against local project branches, stopping at a deliberately absent verifier before any recipe. |

## Reproduce

Use clean, reviewed HTTPS GitHub checkouts. The tests execute the owners'
fixture scripts. Supply absolute paths for the variables below using the
workflow's checkout step revisions. AICI needs full history, including the
selected POLICY commit and a current `origin/ai-ci`. FP needs the two reviewed
producer commits and the consumer runner pin. ITHON names the pinned
`ithon` executable. Use a Linux host with Git, the Ithon host prerequisites,
PyYAML with LibYAML, jq, zip, unzip, FFmpeg and ffprobe. GREASE names an
absolute source interpreter built by Cat Food. The workflow shows the exact
bootstrap. The first-feed interpreter and Grease are separate tests.

Run each command as an independent check. Retain all exits and diagnostics.

```text
"$ITHON" "$AICI/tests/branch-migration/check_catfood_clones.pi" "$CATFOOD"
"$ITHON" "$AICI/tests/branch-migration/check_catfood_clones.pi" "$CATFOOD" "$GREASE"
"$ITHON" "$AICI/tests/branch-migration/check.pi" --fixtures "$AICI" "$CATFOOD" "$KITCHEN" "$IDRIC" "$WEGERT" "$POLICY"
"$ITHON" "$AICI/tests/branch-migration/transfer.pi" --self-test
"$ITHON" "$AICI/tests/branch-migration/transfer.pi" "$AICI" "$CATFOOD" "$KITCHEN" "$FP"
"$ITHON" "$AICI/tests/branch-migration/producer.pi" --fixtures "$WEGERT" "$FP"
"$ITHON" "$AICI/tests/branch-migration/heads.pi" --self-test
"$ITHON" "$AICI/tests/branch-migration/heads.pi" "$AICI" "$CATFOOD"
```

The last command needs GitHub access and writes a TSV to stdout. It makes
six fresh, shallow Git checkouts in temporary directories. A moving tip
between advertisement and fetch fails the comparison. Repeat against a fresh
snapshot if the upstream advanced. For source discovery, also use the existing
[Idriç inventory](../../idric/README.md) comparison. A credential can omit
entire repositories. Reconcile the observed owner list with the snapshot
before claiming coverage. Keep any private extension and its evidence private.

### Qualification

Run all three checks even if the first fails. The second simulates updating
only AI-CI while retaining the consumer's FP pin. It reads committed HEAD.
The third executes only reviewed FP specimens. A new producer revision needs
review before adding it to those tests.

```text
"$ITHON" "$AICI/tests/branch-migration/check.pi" --qualify "$AICI" "$CATFOOD" "$KITCHEN" "$IDRIC" "$WEGERT" "$POLICY"
"$ITHON" "$AICI/tests/branch-migration/transfer.pi" "$AICI" "$CATFOOD" "$KITCHEN" "$FP" --candidate
"$ITHON" "$AICI/tests/branch-migration/producer.pi" --qualify "$WEGERT" "$FP"
```

At the initial revisions the release pin is outside the default history,
the candidate action needs a script absent from the pinned FP, and the
registered producer still fetches main. The separate AI-CI release repair
owns its own push filter. The consumers own their policy selections.
A clone retaining both main and ai-ci fetch rules is another counterexample.
Cat Food's explicit fetch succeeds, then ordinary Git requests the missing
branch. The fixture preserves custom rules and reports that outcome.

When testing a future change, update the reviewed revisions, intended default
names, explicit lane choices and workflow list together. Retain previous
commits as negative or historical controls. These tests do not build or
publish APKs, operate on a device, exercise the complete transfer pipeline
or establish that a particular GitHub job ran.
