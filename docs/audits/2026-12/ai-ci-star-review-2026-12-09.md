# AI-CI and STAR jobs: original failures and current completion gaps

Initial source review: December 9, 2026, at approximately 5:54 a.m. America/Detroit. Coverage and priority assessment revised later the same morning against AI-CI main `437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee`.

## Revised judgment: importance, balance, and effective coverage

The user's correction is controlling: an increase in checks is not an adequate assessment of AI-CI. The review must judge whether the chosen checks cover the most important failures, whether their strength matches the claim, and how much real work receives that protection.

**Assessment: the design recognizes broad needs, but demonstrated coverage remains uneven. Source, artifact, and evidence integrity are comparatively well developed. Selecting the correct task, applying controlling corrections, and establishing substantive correctness have insufficient executed coverage for broad confidence.** This is a qualitative assessment of the inspected sources. No representative failure-frequency, expenditure, or user-effort data were established that would justify a numerical weighted coverage score or a claim that particular areas are quantitatively overfunded.

The strongest direct evidence is the current [evaluation protocol](https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/docs/evaluation-protocol.md): most original incident-derived behavioral rows remain specifications for a future runner. The protocol already calls for outcome, process, style, efficiency, representative ordinary work, benign controls, and independent judgments. The missing result is executed coverage of those requirements; another statement of doctrine would contribute little.

| Importance for further investment | Failure dimension | Current assessment and reason |
| --- | --- | --- |
| Highest | Correct task and controlling corrections | Partial. [Requirement projection](https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/requirements/README.md) preserves explicit records and bindings, but does not establish correct interpretation or compliance in the resulting plan and implementation. Wrong-task work can otherwise pass legitimate downstream checks. |
| Highest | Substantive and mathematical correctness | Useful bounded work, insufficient general coverage. The [semantic meta-corpus](https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/tests/semantic-oracles/meta-corpus/README.md) addresses real oracle defects, while original lecture-grounding and explanatory-geometry cases remain among the [planned semantic work](https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/docs/roadmap.md). |
| High | Promised user-visible behavior | Concrete checks exist, but adequacy is consumer-specific. Installation, interaction, rendering, and publication must reach the endpoint requested in the task. Package identity alone cannot supply that evidence. |
| High | Test quality and meaningful execution | Stronger mechanical attention, plus bounded semantic controls. Coverage must include both accepting incorrect work and rejecting correct work. A stricter test is not automatically a better discriminator. |
| High | Consumer reach and correction propagation | Uneven. A well-tested central control protects only the paths that select and execute it. Existing downstream handoff selections provide a concrete adoption gap. |
| Essential supporting conditions | Source, artifact, target, authority, and evidence identity | Comparatively mature in the inspected system. Continue repairing demonstrated defects, while assessing whether additional checks here have more value than uncovered task and semantic failures. |

This is an allocation ranking, not permission to ignore a required lower-row condition. An unauthorized mutation, wrong target, or unusable artifact still blocks its specific operation.

### The missing denominator

The core can check that every declared assertion has a good fixture and a targeted bad fixture. That is useful internal completeness. It says nothing about an essential assertion that was never selected. The [evaluation manifest](https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/evals/cases.tsv) is incident-derived and records blocking status, evidence and trial requirements; it does not supply an observed frequency/consequence/exposure model for the user's ordinary work.

Assess coverage against important requested outcomes and failure families. For each, judge: selection completeness; discriminating power against realistic incorrect work and valid variation; actual execution and consumer reach; and residual user effort. Preserve an explicit unknown when those observations are absent.

### A concrete example of the priority

An agent could faithfully compile, package, hash, and test a finite-polynomial model after the user asked for an analytic-function model with a different meaning. Every downstream identity check could be correct while the overall task was wrong. The important acceptance decision is whether the model and behavior satisfy the original mathematical request. That requires an independent semantic expectation and examination of the actual result.

### Correction to the earlier recommendation

The earlier designation of the handoff repair as the most useful next work did not justify that priority against the original high-consequence failures. It remains a bounded implementation opportunity. General dispatch and delivery should become the top investment when they are the demonstrated obstacle stranding otherwise sound work. Coxswain's dispatcher is also a separate implementation responsibility; its absence alone does not rank AI-CI's coverage gaps.

The initial source snapshots and historical job reconciliation below remain dated observations. The priority section has been revised to reflect this assessment.

## Finding

The original problem remains partly solved. AI-CI has useful executable checks, and several important repairs have merged. The larger system still has gaps between recording a requirement, testing a control, making the maintained consumer use it, and actually advancing the user's work.

The strongest present examples are concrete:

- Coxswain preserves continuation and correction requirements, but its general worker dispatcher is absent from the inspected source.
- Flexible Pipes has substantial registered-operation machinery, but its committed production client remains inactive.
- Cat Food, Kitchen, and Flexible Pipes select older shared handoff verifiers. The newer repair has not reached those consumer selections.
- AI-CI's requirement projection can bind explicit corrections to a request, but the integration is optional and does not prove the worker obeyed the correction.
- Some earlier STAR work has since merged, so the old “only Job 5 finished” account must distinguish a completed bounded job from later merged slices of larger unfinished jobs.

These conclusions come from source inspection and refreshed repository/PR/check metadata. No new live supervisor, production submission, transfer, or physical-device acceptance was executed in this review.

## 1. Scope and source quality

The recovered request was to revisit the STAR jobs and the August–September problems that led to AI-CI and associated projects such as Coxswain. The latest correction requires the AI-CI acceptance ledger to concern AI-CI-owned jobs and their evidence.

Two historical sources carry different weight:

1. [AI-CI's failure ledger](https://github.com/isomorphisms/ai-ci/blob/da7be7a46b808c98503185d29e83cbcdc6838a95/docs/failure-ledger.md) is an explicitly qualified reconstruction. It labels dated direct-message incidents separately from source observations and uncorroborated leads.
2. [Coxswain's preserved August–September messages](https://github.com/isomorphisms/coxswain/blob/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb/corpus/chat-history/2026-08-29--09-19-verbatim-more.txt) contain selected literal messages and thread labels. They are not a complete conversation export.

The original six-job packet was not fully recovered. The mappings for Jobs 1–3 remain uncertain. This review does not assign nearby October work to those numbers by inference.

### Source snapshots

The following main-branch identities were independently refreshed during this review:

| Repository | Inspected main commit |
| --- | --- |
| [isomorphisms/ai-ci](https://github.com/isomorphisms/ai-ci/tree/da7be7a46b808c98503185d29e83cbcdc6838a95) | `da7be7a46b808c98503185d29e83cbcdc6838a95` |
| [isomorphisms/coxswain](https://github.com/isomorphisms/coxswain/tree/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb) | `f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb` |
| [isomorphisms/catfood](https://github.com/isomorphisms/catfood/tree/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96) | `cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96` |
| [isomorphisms/kitchen](https://github.com/isomorphisms/kitchen/tree/ba2f3cb00b2c15facfa7ca535363c390002fdb2d) | `ba2f3cb00b2c15facfa7ca535363c390002fdb2d` |
| [isomorphisms/flexible-pipes](https://github.com/isomorphisms/flexible-pipes/tree/543b18ae60d7da1c4cef5538e50b1f44a6842691) | `543b18ae60d7da1c4cef5538e50b1f44a6842691` |

The older repository spelling `isomorphisms/cockswain` redirects to `isomorphisms/coxswain`; many retained executable names still use the older spelling.

## 2. What was going wrong in August and September

The dated incidents below are supported by the [failure ledger](https://github.com/isomorphisms/ai-ci/blob/da7be7a46b808c98503185d29e83cbcdc6838a95/docs/failure-ledger.md) and the [preserved Coxswain messages](https://github.com/isomorphisms/coxswain/blob/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb/corpus/chat-history/2026-08-29--09-19-verbatim-more.txt).

| Period | Concrete problem | Requirement it established |
| --- | --- | --- |
| August 21–25 | An APK existed but would not install; a mathematical movie was black; a publication-status workflow was green while its own output said publication had not succeeded. | Acceptance must reach the promised endpoint and exact delivered artifact. Build, package, install, launch, behavior, and publication require their own evidence. |
| August 21–24 | Ithon became Python, Grease became Bash, and the existing native renderer was confused with a separate movie-generation path. | Retain the named language, program, architecture, and component ownership through implementation and verification. |
| August 22–24 | A finite polynomial model replaced the intended analytic-function model; a Byrne animation omitted the perpendicular construction explaining its invariant. | The oracle must address mathematical and explanatory meaning. Execution and changing pixels alone cannot establish that meaning. |
| August 23 | Missing history prompted confident guesses about the wrong earlier task. | Recover the actual request and latest correction; preserve missing history as unknown. |
| August 24 onward | CI modified source during validation, so different checks could validate different trees. | Test the submitted source and bind results to the actual reviewed revision. |
| August 25 | An unrelated emulator process crash was blamed on the application even though the intended interaction succeeded. | Judge both failure and positive effects within the exact process or actor under test. |
| August 29 | Generated work suggestions disregarded the user's human-guided ARM/Thumb boundary. | Suggestions and inherited plans cannot override the user's corrected scope. |
| September 14–19 | The user repeatedly had to perform or organize outstanding delivery and acceptance steps. | Batch unavoidable human actions; continue machine-executable work autonomously and preserve unfinished obligations. |
| September 19 | A queue/cron proposal did not actually ask the worker to continue. | A supervisor must deliver the next instruction to the existing worker and observe subsequent progress. |
| September 28–30 | Targeted counterexamples defeated otherwise-green suites; copied identity assertions were treated as independent provenance; local fixes did not establish the cause or full spread of a test defect. | Independently define expected behavior, retain counterexamples and benign controls, investigate semantic siblings, and follow consumer adoption to completion. |

The most explicit continuation correction is preserved on September 19:

> No I want you to ask ChatGPT to work, not create more prs

That sentence makes dispatch an essential part of Coxswain's original purpose. A classifier, case corpus, or queue alone cannot satisfy it. [Original selected message, record 006](https://github.com/isomorphisms/coxswain/blob/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb/corpus/chat-history/2026-08-29--09-19-verbatim-more.txt).

### An earlier audit mistake must stay corrected

The failure ledger retracts its earlier overbroad treatment of an acknowledgement during a Cat Food merge. Context can already authorize a conditional merge; a later acknowledgement can continue that task. The acknowledgement cannot manufacture authority absent from the task. Current evidence still has to satisfy the existing conditions. Repeated ceremonial permission requests would reproduce a different part of the user's original problem. [Current authority rule](https://github.com/isomorphisms/ai-ci/blob/da7be7a46b808c98503185d29e83cbcdc6838a95/AGENTS.md).

## 3. What the projects own

This is the responsibility split supported by the inspected sources. It is not a claim that every connection is deployed.

| Component | Responsibility | Acceptance question |
| --- | --- | --- |
| Context service | Preserve messages, context, corrections, receiver data, and retries. | Did the worker receive the right history and immutable request? |
| Coxswain | Decide whether to continue, wait, ask the human, or submit a completion claim for independent verification. | Did that decision preserve the task, and did it cause the appropriate next action? |
| Flexible Pipes | Route and execute declared stages, preserving receipts and delivery identity. | Did the intended maintained route execute, and what did it actually deliver? |
| Kitchen | Prepare reproducible commands from the requested operation and verified target facts. | Did the executed command match the caller's plan and chosen implementation? |
| Cat Food | Resolve and acquire source, tools, runtime, and artifacts for the exact target. | Were the correct bytes acquired and observed on the named target? |
| AI-CI | Independently verify reusable claims and known failure classes. | Does the evidence establish this exact claim and reject representative violations? |

Sources: [AI-CI README](https://github.com/isomorphisms/ai-ci/blob/da7be7a46b808c98503185d29e83cbcdc6838a95/README.md), [Coxswain README](https://github.com/isomorphisms/coxswain/blob/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb/README.md), [Flexible Pipes deployment contract](https://github.com/isomorphisms/flexible-pipes/blob/543b18ae60d7da1c4cef5538e50b1f44a6842691/deployment/README.md), [Kitchen instructions](https://github.com/isomorphisms/kitchen/blob/ba2f3cb00b2c15facfa7ca535363c390002fdb2d/AGENTS.md), [Cat Food README](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/README.md).

## 4. Current gaps with inspectable evidence

### 4.1 Coxswain can represent continuation, but the general dispatch path is missing

The current Git tree contains no `bin/cockswain-dispatch`. Its [dispatch test](https://github.com/isomorphisms/coxswain/blob/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb/tests/test-dispatch.sh) exits unsuccessfully when that executable is absent. The [normal harness workflow](https://github.com/isomorphisms/coxswain/blob/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb/.github/workflows/harness.yml) exercises corpus, authority, and retirement behavior without running that dispatch test.

The [test documentation](https://github.com/isomorphisms/coxswain/blob/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb/tests/README.md) explicitly distinguishes deterministic evaluator plumbing from live model quality, and requires both accepted dispatch and an accepted live supervisor before enabling the recurring controller.

There is genuine executable work here: authority collection, blocker routing, account retirement checks, and a retirement loop. Its narrower scope should receive credit. The absent general dispatcher still prevents claiming that the original unattended continuation goal is fulfilled.

### 4.2 Flexible Pipes has merged machinery and an inactive production boundary

The current [client configuration](https://github.com/isomorphisms/flexible-pipes/blob/543b18ae60d7da1c4cef5538e50b1f44a6842691/deployment/client.json) is inactive and has empty endpoint, certificate, and accepted-release fields.

The [deployment contract](https://github.com/isomorphisms/flexible-pipes/blob/543b18ae60d7da1c4cef5538e50b1f44a6842691/deployment/README.md) states that readiness stops with BLOCKED, qualification does not activate the service, and installed-context promotion plus a real routed request remain necessary. Integration with the ordinary ChatGPT caller and captured response is a separate requirement.

This is consistent with two later merged improvements:

- [isomorphisms/flexible-pipes PR #263, “Reconcile retained controller and both data-only intake routes”](https://github.com/isomorphisms/flexible-pipes/pull/263), merged November 15 in Detroit time.
- [isomorphisms/flexible-pipes PR #264, “BC-FP01-S02: pin installed client and supervisor closure before signed dispatch”](https://github.com/isomorphisms/flexible-pipes/pull/264), also merged November 15 in Detroit time.

Those merges materially improve the candidate. They do not activate the production route.

### 4.3 The transfer-envelope repair has not reached three consumer selections

[isomorphisms/ai-ci PR #391, “Reject ambiguous transfer handoff envelope fields”](https://github.com/isomorphisms/ai-ci/pull/391) was open at `d4c6e30fe651972f02507e205d49788917f42d1c`. Its repair requires unambiguous receipt fields and records targeted rejection controls.

The current consumer workflows still select these older revisions:

| Consumer | Selected AI-CI revision | Source |
| --- | --- | --- |
| Flexible Pipes | `9b608a1c6b6db5e9f293dbb562dd261f4bd6cd64` | [Pinned workflow](https://github.com/isomorphisms/flexible-pipes/blob/543b18ae60d7da1c4cef5538e50b1f44a6842691/.github/workflows/native-transfer-handoff.yml) |
| Kitchen | `786937a9cd5499a21bef87f9358226b5e7a62ef8` | [Pinned workflow](https://github.com/isomorphisms/kitchen/blob/ba2f3cb00b2c15facfa7ca535363c390002fdb2d/.github/workflows/native-transfer-handoff.yml) |
| Cat Food | `76983db8e89eba874189baccad90c4aaca5cf6fd` | [Pinned workflow](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/.github/workflows/native-transfer-handoff.yml) |

Inspection of the verifier at all three selected revisions confirms that the uniqueness repair is absent. This establishes a current source-selection gap; this review did not execute a new malformed-receipt reproduction.

The integration must also preserve [isomorphisms/ai-ci PR #388, “Verify fresh Ike receipts against caller-owned plans”](https://github.com/isomorphisms/ai-ci/pull/388), which merged December 8 at 7:54 p.m. Detroit time. A repaired central implementation and fresh downstream selection are separate evidence obligations.

This is a current instance of the problem described in [AI-CI issue #190, “Verify dependency-change obligations across producer and consumer repositories”](https://github.com/isomorphisms/ai-ci/issues/190). Its December 2 [status](https://github.com/isomorphisms/ai-ci/issues/190#issuecomment-7347584544) still marks the full producer-change-to-downstream-proof path unverified.

### 4.4 Preserved corrections are not yet proof of changed behavior

AI-CI's [requirement projection](https://github.com/isomorphisms/ai-ci/blob/da7be7a46b808c98503185d29e83cbcdc6838a95/requirements/README.md) is meaningful progress. It rejects inconsistent source identities, unsupported correction chains, omitted obligations, conflicts, and promotion of proposals into binding requirements.

The same document is explicit about its limit: projection proves consistent selection and binding of explicit records. It does not prove natural-language classification was correct or that the model followed the resulting obligations. The job-delivery binding is optional.

The remaining acceptance question is behavioral: after a material correction, does the maintained worker choose the corrected owner, program, and target, perform the corrected work, and retain that choice on continuation and retry?

This is already within [Coxswain issue #37, “Supervise budgeted investigations of recorded reasoning failures without requiring the user to rediscover them”](https://github.com/isomorphisms/coxswain/issues/37). That issue expressly rejects counting retrieved instructions as behavioral progress.

### 4.5 Semantic-oracle work has made real but bounded progress

[isomorphisms/ai-ci PR #247, “BC-A02-S01: execute bounded semantic oracle meta-corpus”](https://github.com/isomorphisms/ai-ci/pull/247) merged October 19. The current [meta-corpus](https://github.com/isomorphisms/ai-ci/blob/da7be7a46b808c98503185d29e83cbcdc6838a95/tests/semantic-oracles/meta-corpus/README.md) executes 13 scenarios and distinguishes candidate semantics, test behavior, evidence validity, and disposition. It includes benign reordered sets, missing elements, circular expected outputs, missing execution, and conflicting independent expectations.

The complete generator-investigation goal remains broader. The latest [AI-CI issue #183 status](https://github.com/isomorphisms/ai-ci/issues/183#issuecomment-7347583814) credits the defect/sibling register as complete, marks the CPU investigation and integration portions partial, and records that the original generator trace is unavailable. The [Flexible Pipes witness](https://github.com/isomorphisms/flexible-pipes/issues/69#issuecomment-7347658233) reports an actual CPU good-control/mutant run while registered intake remains inactive.

A missing original generator trace limits claims about the historical cause. It does not prevent testing the observable defect class and its repair. Those two conclusions should remain separate.

### 4.6 Compiler declarations and actual execution still need binding

[AI-CI issue #175, “Bind ICK-or-NDK declarations to actual compiler execution”](https://github.com/isomorphisms/ai-ci/issues/175) remains open. Its own requirement distinguishes a valid declaration from proof of which compiler actually ran.

The current [Cat Food linkage workflow](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/.github/workflows/ai-ci.yml) selects an older AI-CI revision, invokes a bare `cc` command without recording its qualified compiler identity, and runs two linkage contracts. That workflow does not establish the requested compiler-execution binding. Source inspection alone does not identify the actual compiler behind that executable name.

This belongs in the AI-CI ledger because it is a shared contract and adoption obligation.

## 5. Reconciliation of the recovered October work

| Recovered strand | Present conclusion | Evidence |
| --- | --- | --- |
| Jobs 1–3 | Original number-to-description mapping not recovered. No completion verdict assigned. | Historical retrieval was incomplete. |
| Job 4 / Earth 4A, exact Idriç bundle | Open draft. Historical fresh-host success exists, but the current head has a follower-reconciliation failure and no new bundle acceptance among its four current checks. The historical producer currently lists no available artifacts. | [isomorphisms/catfood PR #134, “Earth 4A: package exact Idriç 94dfd99b and verify fresh-host Intervals”](https://github.com/isomorphisms/catfood/pull/134); [current failed check](https://github.com/isomorphisms/catfood/actions/runs/47890168458/job/146877960100); [historical run](https://github.com/isomorphisms/catfood/actions/runs/38090627721). |
| Job 4 / Earth 4B, owned IDK bundle | Open draft. Historical packaging/clean-host qualification does not establish completed integration or downstream delivery. | [isomorphisms/ick PR #90, “Earth 4B: package pinned owned IDK and verify on a fresh Linux x86_64 host”](https://github.com/isomorphisms/ick/pull/90). |
| Job 5, IDK workflow repair | Completed bounded repair, merged into `idk` October 10. | [isomorphisms/ick PR #88, “CI: repair IDK DMD baseline workflow YAML without weakening BetterC checks”](https://github.com/isomorphisms/ick/pull/88); merge `dc61d6a606be969824549f085ffbeda7842dbd68`. |
| Job 6, hands-free submission | Substantial implementation has since merged. Live production activation and ordinary caller integration remain unfinished. | The two Flexible Pipes merges and current inactive configuration described above. |
| SUN T1, semantic-oracle investigation; original six-job number unverified | Bounded AI-CI meta-corpus merged. Broader cause investigation, consumer integration, and accepted registered execution remain partial. | The semantic-oracle section above. |

### Counts belong to different scopes

The later [campaign readiness archive](https://github.com/isomorphisms/ai-ci/blob/da7be7a46b808c98503185d29e83cbcdc6838a95/docs/build-campaign-01/READINESS.md) records 33 domain STARs and 97 distinct SUN assignments. Its [wave-two delivery register](https://github.com/isomorphisms/ai-ci/blob/da7be7a46b808c98503185d29e83cbcdc6838a95/docs/build-campaign-01/wave2/DELIVERY.tsv) contains 71 rows, all marked emitted, with zero marked dispatched.

Those are historical assignment-delivery records. Subsequent merged implementations prove that some work later executed. The register cannot establish that nothing ever ran, and neither 33 nor 97 is a replacement count for the originally selected six jobs.

No present account-wide completion percentage is justified by these different denominators.

## 6. What the AI-CI acceptance ledger should contain

The literal [September 14 request](https://github.com/isomorphisms/coxswain/blob/f6ad9f2ff1a15676bfcc7a139e240bfedaf195fb/corpus/chat-history/2026-09-14--18-verbatim-recovered.txt), record 018, requires AI-CI source state, present-branch runs, fixtures, cross-repository receipts, ISA/opcode checks, regressions and stale assumptions, and one independently executable next item.

Each primary row should therefore identify:

- the original AI-CI obligation and its canonical owner;
- the active source branch/revision;
- the claim and independently expected behavior;
- the valid control and representative invalid control;
- evidence that the intended cases actually executed;
- the maintained consumers and exact control revisions they select;
- the latest evidence at the required acceptance layer;
- the concrete remaining obligation and independently checkable finish condition.

A downstream application belongs in a row when it exercises or falsifies an AI-CI-owned contract. Its unrelated features should not become the ledger's work queue.

Useful current primary rows are requirement projection and correction compliance, semantic-oracle validity, executed-case provenance, dependency transitions, toolchain execution identity, handoff/delivery integrity, and exact-state merge evidence. Charcoal or FastChat would appear only when one supplies a relevant witness for one of those obligations.

This review did not requalify every active AI-CI branch or modify the scheduled task configuration. The report is a source-backed retrospective and targeted current-state reconciliation.

## 7. Revised priorities and completion conditions

### First: assess and execute coverage of the most consequential decisions

Begin with the original important outcomes, not the existing list of implemented assertions. Use the existing incident-derived cases and semantic-oracle work to evaluate whether a controlling correction changes the maintained decision, whether the requested mathematical or functional result is correct, and whether the promised endpoint works.

A useful completed slice must reject a plausible wrong-task or wrong-semantic result, accept a valid alternative, exercise the actual candidate, and change a real acceptance decision. The selected case family must represent an important failure in the user's work. A manifest row, a source-presence assertion, and a judge's unsupported confidence do not meet that condition.

### Second: follow demonstrated control quality into consumer use

For the important control under assessment, verify that maintained consumers select it and that their ordinary acceptance path executes it. Include continued work after a correction and a changed producer dependency where those are material to the failure family. Record the actual remaining user intervention rather than counting another green suite as a reduction in supervision.

The existing handoff repair is a concrete bounded adoption opportunity. Its finish condition remains a reconciled shared verifier, three consumers selecting that verifier, and fresh caller evidence for valid and invalid handoffs. That opportunity must be ranked against other uncovered consequential failures; its convenience and proximity to completion do not automatically make it the highest priority.

### Third: evaluate the cost and balance of the checks themselves

For each important gate, distinguish false acceptance, false rejection, omitted coverage, and unavailable evidence. Preserve correct but unfamiliar solutions and benign variation. Narrow or retire a check when independent evidence shows that it diagnoses the wrong property; do not maximize refusal.

Use bounded semantic-sibling investigation under the existing AI-CI issues 171 and 183 when a human-found test defect indicates a shared mistake. Preserve the original specimen and independent expected behavior, and keep unavailable generator history unknown. Close the obligation only at the scope actually demonstrated.

### Separate supervisor integration obligation

Coxswain and Flexible Pipes still require a real continuation reaching the intended worker, preserving corrected context, producing inspectable work, and receiving independent completion verification. Their dispatch and deployment work remains necessary for the larger unattended system. AI-CI's coverage assessment should identify and evaluate that boundary without treating implementation of the dispatcher as a substitute for task and semantic correctness.

## 8. Assessment

AI-CI's core idea remains justified by the original incidents: important claims need external, claim-specific evidence, and a check must demonstrate sensitivity to the failure it is meant to catch.

The most consequential uncertainty concerns whether the correct task and substantive result are accepted, including the effect of the user's corrections. Component transitions also remain important: a recorded correction may not affect the worker, a repaired verifier may not be selected by a consumer, and a supervisor may classify CONTINUE without dispatching it. These are distinct obligations whose importance must be assessed in relation to the requested result.

The next useful STAR work should evaluate coverage against important outcomes, exercise the highest-consequence gaps, and follow the resulting acceptance decision into actual consumer use. The measure of success is correct work with fewer repeated corrections, false alarms, and avoidable user interventions. This review has not established a measured end-to-end reliability rate or reduction in those interventions.
