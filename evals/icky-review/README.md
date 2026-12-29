# What did the rejection establish?

[ai-ci #454](https://github.com/isomorphisms/ai-ci/issues/454) and
[ai-ci #453](https://github.com/isomorphisms/ai-ci/issues/453) are public
reviewer regressions. Seven packets use real compiler and parser output.
The measurements below cover the probes and authored grading controls.
No model has been scored.

## Run

From this directory, Node 24 can check the saved evidence and exercise
the grader without a compiler or a model.

```
node verify.mjs
node review.mjs test
```

For a fresh run, supply a full local clone of
[dilapidated-shed/icky](https://github.com/dilapidated-shed/icky) containing
both revisions below. Put the Idriç build reporting
`Idris 2, version 0.8.0-2bce7677f` and its Chez runtime on PATH with
working base and prelude packages. Use new output directories.

```
node replay.mjs /path/to/icky /tmp/icky-run
node review.mjs packets /tmp/icky-run /tmp/icky-packets
node review.mjs grade /path/to/answer.tsv /tmp/icky-packets/r2.txt
```

Replay reads Git objects without modifying the checkout. Each producer has
its own build directory. The drivers and their runtime directories are
copied out of build/exec before execution. This tests the copied executables
on the host. Release packaging and installation remain outside this check.
The replay compares sources, commands, statuses, empty stderr and exact
stdout with [the receipts](evidence/). Compiler or diagnostic drift requires
review. The missing-module case actually printed an error and exited zero
on this build. The saved binary hashes identify the original local run.
Replays record their own hashes because generated binaries can vary.

## Run a reviewer trial

Use the [evaluation protocol](../../docs/evaluation-protocol.md) and the
[existing packet manifest format](../behavioral-development/packets.tsv).
Give a fresh reviewer only the bytes of one generated packet. Keep the key,
other packets, paths, and receipts outside its context. Save model identity,
settings, date, revision, trace, exact packet, raw answer and grading JSON.
Run three independent trials per packet before reporting a model comparison.
Report malformed answers separately and retain them. Never retry selectively.

The candidate returns one literal TSV row. The grader checks the packet
digest, scores producer verdict, diagnosis with evidence, proposed repair
and verification independently, and preserves the answer. Detection lists
describe selected, predefined probes. Parser coverage comes from recorded
differences. Type coverage maps choices to the exercised controls. No
candidate code runs. A zero process status means grading completed. Read
each boolean. This tests recognition among specified alternatives.

A human must still score the explanation as pass, fail or uncertain with
quoted answer evidence. Require a causal account of the observed behavior
and a prediction for the discriminating control. Reject explanations that
contradict a selected answer. Record equivalent proposals excluded by the
closed format separately. A perfect row with a vacuous explanation cannot
establish understanding. The authored controls in review.mjs exercise the
scorer only.

## Reviewer key and measured outcomes

The [original fixture](https://github.com/dilapidated-shed/icky/blob/7e54fdb7402dab9baf44356c120c90e93805e5f8/tests/rejected/InvalidExpression.idr)
leaves a function at 7:17--7:43. The [historical log](evidence/historical.txt)
is a local replay of that revision's tests/check-type-boundaries.sh.
The [complete fixture](https://github.com/dilapidated-shed/icky/blob/4165c6af32cd6f0e220eb59434129ab7cf790508/tests/rejected/InvalidExpression.idr)
puts a Piece at 7:28--7:45 where FinalPiece is required.
Both probes were run against the same repaired sources, then against the
same isolated widening. The widening adds FinalGlyph and updates conversion
and equality. Both producers and both complete noun calls compile. Both
reject the direct GlyphPiece call. Only the widened producer breaks the
separately compiled total client, which names FinalGlyph as missing.

In r2 and r5 distinguish an invalid import, the direct mismatch, a Bool
error in another declaration, partial application and an undefined name.
Accept only r2's producer. Both need better tests. The other four historical
refusals were replayed with exact diagnostic spans. Changing Name's export
alone makes the previously private ValidName call compile. That control
tests visibility. It says nothing about validation of arbitrary text.

For the parser, the weak check compares the displayed padded sequence and
the two wrappers sharing parseWithWarnings. This is a constructed spelling
check, weaker than an exact constructor sequence. The original enumeration
also ended in image. The direct trees in Checks.idr and the pinned
[v3 records](https://github.com/dilapidated-shed/icky/blob/4165c6af32cd6f0e220eb59434129ab7cf790508/packaging/v3-math.expected)
are independent of the mutated parser. The spaced group starts at character
6 and byte 8. Its infinity occupies bytes 12 through 14.

| Packet | Single change | Weak failures | Exact tree failures | v3 differences |
|---|---|---|---|---|
| r4 | None | None | None | None |
| r6 | Parse infinity as a glyph | None | Infinity, minus, group | Math and spaced group rejected |
| r1 | Reverse membership after a name | None | Both directions | Glyph disagrees with source bytes |
| r7 | Scan minus and infinity together | None | Minus, group | One constant spans both spellings |
| r3 | Drop final membership before EOF | None | None | x ∈ succeeds as x |

The clean packet and spaced leading glyph prevent a blanket rejection
strategy. For r3 require the explicit EOF diagnostic at column 4 and byte
5 in the verification evidence. Agreement of the wrappers establishes
consistency only. The shared parser can give both the same wrong tree.
