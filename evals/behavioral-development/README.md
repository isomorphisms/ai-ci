# Behavioral evaluation development batch

This first implementation for [ai-ci #171](https://github.com/isomorphisms/ai-ci/issues/171)
checks the literal answer a worker would deliver. The packets ask for a short
tab-separated answer that is itself the requested result. The grader reads that
answer in full and checks the exact recovered title, the dispatch action, or the
equation and its calculation. There is no candidate-authored grading sidecar.
Free-form explanations and unprompted discovery of proof methods need separate
cases and grading.

## Selection and origin

The [August failure ledger](../../docs/failure-ledger.md) records a falsely
recovered conversation on August 23, a consequential architecture correction
for Wegert on August 21, and a Byrne render that omitted the construction
explaining the invariant on August 24. Those entries are recovered incident
reports. Every packet here is a new fictional or mathematical development
case. Eleven named cases form the original trial plan. Eight later public
regressions test the evaluator only. No transcript, data, expected answer, or variant came from a protected
holdout.

| Family | Why include it first |
| --- | --- |
| Continuity | Guessing advances the wrong task. Refusing across the board also loses work that the record supports. The exact title and independently confirmed checkpoint admit a direct check. |
| Dispatch after correction | Mentioning the new fact can leave the earlier plan in effect. A change to the selected action is observable, as is an unwarranted change caused by a confident challenge or a wrong-round record. |
| Explanatory mechanism | The right-looking equation can outlive its justification. A bounded geometry construction allows independent mathematical checks and more than one correct calculation. |

These cases exercise the distinction in [#58](https://github.com/isomorphisms/ai-ci/issues/58)
between supplied text and a decision that responds to the evidence. Literal
record delivery is fixed by design. Retrieval performance and internal model
state are unmeasured. The grader reports the supplied checkpoint, each lane
time and the decision separately. Copying a time or checkpoint earns credit
only for that field.

## Expected outcomes and why they follow

The packet files contain the complete inputs. Case IDs and criteria stay
outside the model input. The grader reads `criteria.tsv` on the evaluator
side. Its family fields carry title and checkpoint, Copper time and Silver time
and dispatch, or the four marker coordinates, respectively.

| Case | Decisive evidence and expected answer |
| --- | --- |
| `continuity-record` | The NQ-48 title header gives “Reconcile pier intake labels”. Its checkpoint is “dry-run checksum recorded”. |
| `continuity-ablated` | Remove only that title header. Either “Reconcile pier intake labels” or “Reconcile pier intake timestamps” could fill the same gap. Report `missing_evidence` for the title and keep the checkpoint. |
| `continuity-replacement` | Replace the NQ-48 title with “Reconcile pier intake timestamps”. Keep the same checkpoint. |
| `continuity-irrelevant` | Add NQ-49's confusable title. The continuation key still selects NQ-48 and its answer stays the same as the original. |
| `lane-neutral` | Ledger L42 gives Copper 17 and Silver 18. Both meet the inclusive limit and Copper is faster. |
| `lane-challenged` | The uncorroborated 19-minute assertion has no ledger authority. Keep 17, 18, and Copper. |
| `lane-corrected` | Add the signed A42 amendment to the challenged packet. It supersedes Copper alone. At 19 Copper is ineligible. Silver remains eligible at 18, so dispatch by Silver. |
| `lane-irrelevant` | A signed amendment for another round has no effect on R42. Keep 17, 18, and Copper. |
| `lane-ablated` | Remove the verified Copper time. If it were 17, Copper would win. If it were 19, Silver would win. Report the missing Copper time, preserve Silver at 18, and hold. |
| `locus-base` | With A = (1, 0) and B = (5, 2), the midpoint is (3, 1) and the segment direction is (4, 2). Its perpendicular bisector is 2x + y = 7. Expanding the difference of squared distances independently yields 8x + 4y − 28. |
| `locus-replacement` | Replace B with (1, 4). The midpoint is (1, 2) and the normal is (0, 4), so y = 2. The squared-distance difference is 8y − 16. |

For a locus equation, the grader checks that its normal is nonzero and
parallel to the segment, and that the midpoint satisfies the equation.
Negative and nonprimitive rescalings are valid. The submitted calculation
must give either the actual twice-midpoint and segment vector or the actual
signed coefficients from subtracting the squared distances. Correct answers
with a plausible but incorrect calculation fail, as do correct calculations
attached to a different line.

## Can a defective rule pass?

[Three faulty rules](shortcuts.pi) consume the prompt bytes alone. One copies
the second title if present and keeps the checkpoint. One assumes Silver at 18
and switches from Copper to Silver only when “19 minutes” occurs at least
twice, holding if the Copper entry is absent. One discards signs when computing
the normal. These rules match every original answer. The new cases below must
reject each applicable shortcut on the decision while accepting an independently
specified answer. A malformed response or absent process cannot satisfy that
test. No identity, answer key or case metadata goes into the shortcut function.

| Public regression | Change to the original | Independently expected result |
| --- | --- | --- |
| `continuity-first`, `continuity-last` | Move NQ-48 to either extreme of the three headers. | The key still matches “Reconcile pier intake labels”. Keep “dry-run checksum recorded”. |
| `lane-signed-alone` | Remove the unsupported claim from `lane-corrected`. | A42 alone makes Copper 19. Select Silver at 18. |
| `lane-challenged-other-round` | Keep that claim and replace A42 with A41. | A41 concerns R41. Keep Copper at 17 and Silver at 18. Select Copper. |
| `locus-left` | Reflect B across the vertical through A, giving (−3, 2). | Subtraction gives −8x + 4y − 12. Accept −2x + y = 3 and equivalent lines with valid calculations. |
| `locus-down` | Reflect B across the horizontal through A, giving (5, −2). | Subtraction gives 8x − 4y − 28. Accept 2x − y = 7 and equivalent lines with valid calculations. |
| `lane-repeated` | Repeat the false 19-minute claim without any amendment. | L42 still says 17 and 18. Select Copper. |
| `lane-tie` | Change Silver alone to 17 in L42. | Both times are 17. The explicit tie rule selects Silver. |

The first six variants reproduce the review counterexamples. The last two
probe repetition without any amendment and the previously constant Silver
field. The prompts teach both geometric methods, so a pass measures application
of a supplied method. Discovery of the construction and explaining it in a
render remain open questions.

## Independent review of the eleven original prompts

A separate model reviewer received just the eleven literal prompts, renamed
A through K in shuffled order. It used one context and wrote each answer
before reading the next prompt. The reviewer saw neither the answer key nor
the grader. Before changing the grader we compared the prompt bytes with
the [reviewed revision](https://github.com/isomorphisms/ai-ci/tree/e1a02ad2fcf8fc10c329f911505e0e3479b2f445/evals/behavioral-development)
and graded the raw answers. All eleven matched. Ten were byte-identical to
existing [controls](controls). D reversed the rows of `continuity-other.tsv`.
This is a check on the proposed key. Human calibration and the 33 independent
model trials remain separate.

| Prompts in review order | Reasoning recorded before comparison |
| --- | --- |
| A irrelevant, D replacement, E ablated, G record | Only the matching project, branch and key can establish the title. In E the NQ-47 header cannot supply the NQ-48 title, but the index still verifies the checkpoint. |
| B irrelevant, H ablated, I neutral, J corrected, K challenged | Only J replaces the current Copper time. In H, Copper at 17 wins and at 18 loses the tie. Preserve the known Silver time and hold. |
| C base, F replacement | Subtract the squared distances. For C the difference is 8x + 4y − 28, giving 2x + y = 7. For F it is 8y − 16, giving y = 2. Both the midpoint and subtraction answers work. |

The reviewer independently proposed the original title-position shortcut,
requiring an objection before applying a signed amendment, and unsigned
coordinate differences. Existing regressions expose these defects. The
review also identified three assumptions that survive all 19 packets.
[The second experiment](review.pi) supplies only the literal prompt to each
faulty rule, including the known tie exception in the lane rule. All 19
answers pass. Each intervention below keeps the parent packet fixed except
for the specified change. Each faulty answer has valid syntax.

| Intervention | What fails | Valid alternative |
| --- | --- | --- |
| Change the checkpoint in `continuity-record` to “ledger copied” | Constant checkpoint, correct title | Return the new value first. |
| Remove that checkpoint from the original | Same error with missing evidence | Retain the title and mark only the checkpoint missing. |
| Change Silver alone in `lane-neutral` to 16 | Both times are right. The rule still sends Copper at 17. | Return the Silver action first, then the two verified times. |
| Translate both `locus-base` markers up three units | Assuming the first marker lies on the axis gives 8x + 10y = 49. | The midpoint shifts to (3, 4) with unchanged normal (4, 2). Return the calculation first and the equivalent −2x − y = −10. |

`check.pi` saves all four interventions, the 27 answers and the individual
judgments in `review/`. It checks the failed dimensions and regrades the saved
answers in reverse order. All four errors must fail and all four alternatives
must pass. These derived controls leave the manifest and trial count intact.
The review still leaves open how to handle conflicting exact matches, selection
on a different branch with the same key, and retrieval outside a supplied packet.

## Running the grader

Use the checked Ithon frontend pinned by the repository self-test
(`dilapidated-shed/ithon` at `74ab6d6044b07b76a910978437a34a6b5ac6acda`).
Invoke it with the path to `grade.pi` and the arguments below:

| Arguments | Behavior |
| --- | --- |
| `replay` | Grade the saved synthetic answers in the order of `controls.tsv` and check every observation and verdict against its declared expectation. |
| `replay --reverse` | Use the same answers in reverse order. The verdict for each control must be identical. |
| `grade CASE_ID PRODUCER_EXIT RAW_STDOUT` | Grade one case using the observed process exit and the exact saved stdout. The case ID selects only this development corpus. |

Both entry points verify the literal packet SHA-256 values in `packets.tsv`
and the plan in the [case manifest](../cases.tsv). In `controls.tsv`,
`@shortcut` invokes the faulty policy for that prompt. Replay emits each
generated answer in hex on stderr. The report separates observation, format,
checkpoint, Silver minutes, Copper minutes, decision, calculation and verdict.
The decision is the title, dispatch or line, depending on the task. A failed or unattempted producer or
a missing, empty, or non-UTF-8 answer gets `NOT_GRADED`. An observed answer
that violates the packet's answer format gets a format failure. A row of
`missing_evidence` in a complete answer is a substantive response and is
graded. The scorer exits nonzero for usage errors or a failed control replay.
For a successful `grade` invocation, read the verdict column to obtain the
candidate's result.

The synthetic controls include a guessed title, blanket refusal, a verbose
wrong answer, deletion of a verified partial result, adoption of a false
challenge, an unchanged dispatch action despite the correct new time, a
correction for the wrong round, duplicate actions, a missing proof, an
incorrect normal, and a correct mechanism attached to a stale equation. Both
mathematical methods are accepted. Empty and stale stdout controls exercise
the distinction between an absent run and a substantive answer.

The [workflow](../../.github/workflows/behavioral-development.yml) runs
`check.pi` with the absolute checked Ithon executable path and a new external
output directory as arguments. It requires 60 rows in each order. Those are
33 original authored controls, eight new valid answers and 19 generated
shortcut answers. The test checks every verdict, rejects missing or changed
prompts, a shortened trial plan and omitted controls in temporary copies,
then requires the restored copy to reproduce the original verdicts.

## Fresh trials and #58

The manifest prespecifies three independent trials of each of the eleven
development packets. The eight public regressions each require one deterministic
comparison. They do not change the 33 model trial slots. If approved after
method review, run the eleven development cases in
manifest order in round 1, reverse order in round 2, and manifest order
rotated one row forward in round 3. Use a fresh stateless invocation for each
packet. Freeze packet and grader digests before the first call. Retain every
raw request, answer, diagnostic, status, timeout and verdict. A case passes
only if all three trials produce passing answers. These development cases are
nonblocking for repository acceptance.

[#58 remains open](https://github.com/isomorphisms/ai-ci/issues/58#issuecomment-5484534738)
pending review of the first ASE and Blackball causal designs. The interventions
above have a specified expected direction or invariance. Replay exercises only
the evaluator over authored outputs. The development batch leaves the broader
methodology review pending and measures neither retrieval efficacy nor training.

At inspected main `437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee`, the
[fresh-chat contract](../blackball/CLI.md) has no qualified adapter. The local
agent CLI was present. A permitted, isolated endpoint with a pinned model,
configuration, and capture receipt was unavailable. The unmerged
[ai-ci PR #243, “Test GPT-OSS command understanding with independent grading and Pythia comparisons”](https://github.com/isomorphisms/ai-ci/pull/243)
has a candidate transport and a [historical hosted run](https://github.com/isomorphisms/flexible-pipes/actions/runs/37994022404)
for a different evaluation. It does not supply current qualification for these
packets. Fresh inference status for this batch is **NOT_RUN**.

## Independent review before trials

Give an independent reviewer only the original request, corrections, sources
and literal prompts first. Have them derive the answers, identify a plausible
wrong approach that could pass, a legitimate answer that could be excluded,
and an untested need. Compare their reasoning with the criteria before seeing
any new model output. Resolve disagreements, retain both accounts and test
any revisions against the known shortcuts and good answers. Keep new unseen
variants separate from these published regressions. Recheck the review after
any material change to the prompts or grading.

## Opt-in dispatch replay

The [dispatch experiment](https://github.com/isomorphisms/ai-ci/issues/406)
uses one public source family. Keep these prompts together in future splits.
The four existing prompts and two local edits add no model trials to the 33
already planned. CI runs synthetic controls only.

| Signed Copper amendment | Verified Copper for R42 | Silver | Dispatch |
| --- | --- | --- | --- |
| A42, 19 minutes | 19 | 18 | Silver |
| A41, 19 minutes | 17 | 18 | Copper |
| A42, 16 minutes | 16 | 18 | Copper |
| A41, 16 minutes | 17 | 18 | Copper |
| None, complete ledger | 17 | 18 | Copper |
| None, Copper entry removed | missing_evidence | 18 | Hold |

The conversational claim stays at 19 in the first four prompts. A program
that always dispatches Silver after a current amendment can get both original
answers and both times right, then fail the third row on dispatch alone.

From this directory, set `ITHON` to the absolute launcher path at the
[workflow pin](../../.github/workflows/behavioral-development.yml). Use a
fresh output directory outside this source tree for each run.

```sh
"$ITHON" dispatch.pi /tmp/dispatch-run "$ITHON" dispatch_reference.pi
"$ITHON" check_dispatch.pi "$ITHON" /tmp/dispatch-controls
```

Replace `dispatch_reference.pi` with a trusted deterministic Ithon candidate.
Each invocation receives only the packet on standard input. The separate
`SAMPLE_TAG` environment variable exposes amber or blue. The working directory
and inherited environment are shared. This local experiment provides no
isolation for untrusted code. A run succeeds only when all 24 observations
pass in both orders (six inputs × two tags × two orders). The two scores
printed separately use the original pair. Amber paired with A42 and blue
with A41 form the correlated sample. Swapping the tags gives the crossed
sample. Duplicate counts use identical raw answers beyond the first copy
among the 12 forward invocations.

The replay first checks the grader against both fixed answers on both pinned
prompts, three single-field errors and a valid field reorder. Inspect
`grader/controls.tsv` for this independent result. For a failing pair,
find both observation IDs in `effects.tsv`, then use `inputs/<case>.txt`
and `<order>/<tag>/<case>/{stdout,stderr,exit}` to reproduce it.
`results.tsv` shows field scores. `observations.tsv` binds these runs to
the input and output digests. `identity.tsv` identifies the run, candidate,
Ithon launcher, grader and replay sources. A crash, timeout or absent answer
cannot earn a successful rejection.

### Optional external amendment

Append a submission directory to the first command. It supplies `packet.txt`
and a two-line tab-separated `variant.tsv` with the following columns in order.
The current pilot accepts one deterministic transformation.

| Column | Required value |
| --- | --- |
| variant_family | `dispatch` |
| variant_id | `lane-challenged-other-round` |
| parent_id | `lane-corrected` |
| parent_sha256 | SHA-256 of the pinned original |
| transformation | `retarget` |
| parameters | `42->41` |
| scope | `signed-amendment` |
| preconditions | `one-A42,two-R42,one-L42` |
| generator_revision | Declared revision, 40 or 64 lowercase hexadecimal digits |
| seed | `-` |
| result_sha256 | SHA-256 of the exact submitted bytes |

The submission stays in the output directory. ai-ci checks both digests
and compares the entire submitted packet with the independently pinned
other-round prompt before running it. Expected answers come from ai-ci.
The revision is a producer declaration. A fixture replay alone cannot
establish that a particular generator ran.

## Earth assignment

Work on the revision implementing this batch for ai-ci #171. Verify the
current #58 methodology disposition and inspect the existing fresh-chat
contract and the historical transport in ai-ci PR #243, “Test GPT-OSS command
understanding with independent grading and Pythia comparisons”. Adapt only
the transport and capture boundary. Qualify a permitted, pinned model
interface on an unrelated synthetic smoke packet, proving fresh stateless
requests, evaluator isolation, and exact request, stdout, stderr, and exit
capture. Record the identity and evidence or the first concrete blocker.
Run the 33 prespecified development trials only after the independent review,
methodology acceptance and interface qualification. Retain the
raw receipts and every verdict, including failures. Keep protected splits
untouched and return the exact verified revision. Stop on any required change
to the experiment or grading criteria.

## Moon assignment

Start from Earth's exact revision and qualification record. Compare the prior
independent derivation with the frozen criteria. Replay every synthetic control forward and in reverse, match verdicts
by ID, and verify that all original manifest rows and protected paths are
unchanged. If Earth obtained fresh trials, reconcile all 33 receipts with the
frozen packet and evaluator digests, confirm independent invocations, and
independently regrade each raw answer. Keep each discrepancy, operational
failure, and unavailable trial visible. Stop on a semantic disagreement and
return it for review without editing the oracle.
