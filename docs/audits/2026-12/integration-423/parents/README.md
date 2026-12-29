# Which parent obligation survived?

The [October 20 checkpoint](https://github.com/isomorphisms/ai-ci/issues/89#issuecomment-6279098877) reported 25 direct integrations, two additional ancestries and four supersessions. We took two direct merges from each of three repositories where we could compare paired histories. We also took the named blocked mathematical adapter, and a [separate FastChat descendant pair](../extra/README.md). This purposive sample includes successes and refusals. It cannot estimate defect prevalence.

## Six direct merges and two conflicts

For each landing, `git merge-tree` on its recorded parents returned the recorded tree. For two internal merges the same operation reported conflicts. Neither original working trees nor refs were changed. [Results](results.tsv) give the full IDs. The `graph` fields after revision are common ancestor, first parent, second parent, actual tree, merge outcome and conflicting paths.

| Recorded direct merge | Commit | Additional check in this study |
|---|---|---|
| [isomorphisms/ai-ci PR #286, “Preserve stage failures and attempt history in aggregate verdicts”](https://github.com/isomorphisms/ai-ci/pull/286) | 43b0ae8 | [Authorization verifier](../gate/README.md) at this revision. Stage-history accounting is a different layer. |
| [isomorphisms/ai-ci PR #291, “Independently check archived Fortran machine-evidence accounting”](https://github.com/isomorphisms/ai-ci/pull/291) | f7ad724 | Clean-merge topology control only |
| [isomorphisms/kitchen PR #70, “Prepare typed ARM parser qualification through pinned Ike”](https://github.com/isomorphisms/kitchen/pull/70) | 892a1c3 | ARM refusal and chosen workflow |
| [isomorphisms/kitchen PR #69, “Prepare Holomorphic mathematical qualification through Grease and Ike”](https://github.com/isomorphisms/kitchen/pull/69) | 8ced7c5 | Both refusals and workflow |
| [isomorphisms/rough.framebuffer PR #18, “Add bounded whole-path subpixel rendering and sampled font previews”](https://github.com/isomorphisms/rough.framebuffer/pull/18) | 88268be | Curvature files and active driver |
| [isomorphisms/rough.framebuffer PR #15, “SUN #120: migrate curvature + framebuffer preview to subpixel interfaces”](https://github.com/isomorphisms/rough.framebuffer/pull/15) | 8031a89 | Curvature, native depth and dash checks |

**Kitchen.** [52b3c01](https://github.com/isomorphisms/kitchen/commit/52b3c01bc3b10f1c434a76bac6f5081794d36839) resolved the native transfer workflow to the right parent's version. We checked two preconditions in Grease. A relative run context must produce exit 2 with the Holomorphic diagnostic at `tasks/holomorphic-gpu-repair/6.grease`. A relative path in the ARM task must produce its distinct exit 2 message at `tasks/emc-arm-long/4.grease`. We also checked the selected workflow bytes separately. The bits in `kitchen` rows record those three observations, followed by a digest of the tested sources.

| State | Holomorphic refusal | ARM refusal | Selected workflow |
|---|---|---|---|
| 1909fab ancestor | Absent | Absent | Different |
| 6fd94b2 left | Yes | Absent | Different |
| 892a1c3 right | Absent | Yes | Yes |
| Resolution and landing | Yes | Yes | Yes |
| Three synthetic losses | One changed to successful return | One changed to successful return | One stale version |

Each synthetic change was applied alone and detected separately. The edited guards still parsed. This narrow test does not qualify the parser, prove GPU results, or establish that a different but equivalent future workflow is invalid.

**Framebuffer.** [7a7294c](https://github.com/isomorphisms/rough.framebuffer/commit/7a7294ca028a93673196098cbee63e1d0a37f8f8) joined 88268be and ad35873, resolving Makefile and README. The PR records retaining the Ike entrypoint, depth support and both dash mutants, and fixing four test initializers and three preview callers for new depth fields. Those build failures and subsequent ICK qualifications are reported evidence. We checked source continuity without compiling C again.

[isomorphisms/rough.framebuffer PR #8, “Sublixel: 5×5 cubic curvature neighborhoods on ICK/Ike”](https://github.com/isomorphisms/rough.framebuffer/pull/8) was closed unmerged. Its head 3314d12 is an ancestor of 8031a89. Under the documented name change, implementation and test match exactly. The driver still calls the 5×5 and API tests, including both dash controls. A source mismatch injected into the comparison and removal of one dash case from the driver were both caught. A removed legacy workflow alone would have misclassified this successor. `rough-source` records the two obligations and legacy workflow presence, then expected and observed bits. The deliberately changed comparison string is only a source control.

## A repair can pass while a second operation disappears

The [December audit](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/docs/audits/2026-12/ai-ci-rebuild.html#L100-L102) already identified this case. [Transition replay](transition.tsv) used its exact retained inputs against the [earlier verifier](https://github.com/isomorphisms/ai-ci/blob/932f5303bf217b668e8debc7ca2371418b8cd37d/validators/regression_transition.pi#L68-L108) and 1b5f0e7. All 16 current upstream controls passed. The matrix specified only upgrade. Once upgrade was repaired, `all` passed with clean install preserved, omitted or broken. Listing both rejected even the good candidate because the clean baseline already passed. This is consistent with the documented fail-to-pass contract. Add a preservation comparison beside it. The independent check calls absence UNPROVED and a recorded failure CONTRADICTION.

[Composition fixture](composition.mjs) compiles eight short JavaScript programs with V8. The requirements are a fresh dark installation with no notes and a migration retaining theme and a note. The interaction requires retaining a note saved after that fresh installation. The two [clobbered implementations](composition.tsv) lost one parent test each. A third mutant drops notes only on the new dark theme. Both standalone checks pass on that mutant. The sequence fails. All three are detected with zero refusals on the clean and renamed implementations. The ancestor and incomplete parents are reference states. These are invented programs, independent of the retained test reports.

## Separate repository control and cost of adding validation

[isomorphismes/dirichlet PR #26, “Reject malformed character descriptors before shader conversion”](https://github.com/isomorphismes/dirichlet/pull/26) was blocked at the checkpoint. We kept it separate from the initial transfer cases. Two valid inputs are a preset and a generated descriptor. Two invalid inputs have a negative fractional index or a fractional phase. At 0e0aa30 both bad inputs escaped, and only two of six frozen tests passed. At c9a605d, fe038b9 and 265442f both were rejected and six tests passed. Both good inputs always worked. Substituting only the old adapter restored the failures. The `selected=0` row simulates a missing candidate selection alongside a real frozen run. It does not show a historical skip.

The [retained legacy failure](https://github.com/isomorphismes/dirichlet/blob/fe038b93fbab2bd372fcd97db9c9997f4f6f2a7c/examples/autogenerated/ick-character-boundary/legacy-host-failure.log) at fe038b9 and [hosted job](https://github.com/isomorphismes/dirichlet/actions/runs/39349613589/job/118390441826) at 265442f both report the exact comparison `dirichlet_character_value(DIRICHLET_CHI5_PLUS, 2) == I` at `tests/dirichlet_host.c:64`. The later ICK bootstrap succeeded. The failure leaves the native requirement unresolved. JS success does not decide the native result or the cause of that assertion.

| Modulus | 8 | 16 | 32 | 64 | 128 |
|---|---:|---:|---:|---:|---:|
| Indexed phase reads, 0e0aa30 | 8 | 16 | 32 | 64 | 128 |
| Indexed phase reads, c9a605d | 118 | 394 | 1,426 | 5,410 | 21,058 |

One conversion of a valid generated character per point, instrumented with a Proxy on the phase array. The payloads were compared with the uninstrumented calls. Validation does additional work. These counts do not establish a latency, an allocation count, a compiler defect or a reason to weaken validation. See [issue 422](https://github.com/isomorphisms/ai-ci/issues/422) for the separate cost question.

## Commands

Run `node parents/composition.mjs` offline. With the histories named in the [root guide](../README.md), run `node parents/transition.mjs AI_CI ITHON` and `node parents/replay.mjs AI_CI KITCHEN ROUGH_FRAMEBUFFER DIRICHLET GREASE`. These commands print TSV. Full revisions, controls, measured data and frozen fixture digests are in the adjacent tables.
