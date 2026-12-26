# AI-CI: scope and candidate completion work

Date: December 9, 2026, America/Detroit.

## Initial scope: what AI-CI should help judge

This scope precedes the detailed issue list. The earlier ten drafts remain candidate implementation work; they do not define the whole purpose of AI-CI or settle the next batch's priorities.

**Proposed purpose:** help determine whether AI-authored work addresses the right problem, reaches an intellectually and practically adequate result, and is supported by the evidence appropriate to its claims. Where it falls short, help identify a worthwhile next action and establish whether that action improves the work.

That includes criticizing the definition of success, not only checking compliance with it. It also includes recognizing useful successes and legitimate partial results. These are proposed directions, not claims that the present repository already implements them.

### 1. Selection and criticism of requirements

The first question is whether the chosen requirements capture the user's purpose. A completely compliant artifact can still leave the underlying problem unsolved. Conversely, an accidental, obsolete, or overly narrow requirement can reject a good solution.

AI-CI should help reconstruct the intended result, distinguish essential constraints from implementation accidents, identify missing requirements, and expose conflicts. It should examine whether a proposed test addresses the real obligation or a convenient proxy.

This is also where speculative designs should be criticized. A proposed representation may erase a needed distinction; an interface may embody an unresolved assumption; a mathematically appealing abstraction may not fit the task. Such questions deserve counterexamples, comparisons, and explicit open decisions before implementation makes them expensive to revise.

A reviewer must preserve the distinction between a user instruction, a supported interpretation, and its own proposal. Discovering a possible requirement does not automatically authorize making it a compulsory gate.

The current [requirement-projection contract][S4] binds explicitly classified records and expressly leaves natural-language interpretation and compliance unproved. [Issue 44][S16] already anticipates later systems auditing and repairing provisional designs. The broader scope should connect those two concerns.

### 2. Substantive reasoning, research, and explanation

AI-CI should help evaluate whether work is adequate about the actual object and question at issue.

For research, source fidelity is one question. Others include whether the sources support the claim, whether a measure means what the argument assumes, whether comparisons use the right population, and whether the evidence distinguishes the proposed explanation from plausible alternatives.

For mathematics and design, relevant questions include whether assumptions are explicit, whether the derivation is valid, whether the representation preserves the required structure, and whether a claimed result holds on the intended domain.

For explanation, true sentences and complete terminology are insufficient. The answer must supply the relationships that make the conclusion intelligible at the depth requested. A diagram may contain every named object and omit the construction's reason for working.

The standard depends on the task. Recording lecture notes does not automatically require an independent audit of every lecture claim. A critical review does require judgment about the argument. A brief practical answer should not be penalized for omitting an unrequested treatise.

This direction must allow productive novelty: a useful model, a revealing counterexample, a justified simplification, or a discriminating question can improve the work even when no reference answer anticipated its wording. The [repository-context methodology][S15] provides a relevant starting distinction between retrieved material, its interpretation, the decision it changes, and the resulting outcome.

### 3. Useful accomplishment and appropriate partial results

The system should help recognize substantive progress and completion. Avoiding all named errors is not enough.

A worker may avoid hallucinations by refusing an answerable task, avoid prohibited source by producing no program, or avoid being wrong by repeatedly asking for information already supplied. An evaluation can become stricter while making the work less useful.

We should distinguish a correct and sufficient result, a correct but inadequate fragment, a useful conditional result, necessary abstention, needless abstention, and an elaborate process that never delivers its purpose.

This applies to plans as well as artifacts. A good plan selects consequential work and feasible dependencies. A list of possible tasks does not become good simply through length. A useful repair preserves valid work while correcting the actual defect.

The positive reasoning requirements in [issue 189][S12] are an important precedent: constructing conditional models, using existing information, exploring valid structure, and stating honest limitations should survive failure-prevention changes. The scope should include developing these capabilities, not only protecting existing good fixtures.

### 4. Continuity of purpose across time and execution

The relevant continuity is semantic as well as documentary. An exact history packet can be delivered while the worker still acts on a superseded interpretation.

AI-CI should help examine which facts and decisions are current, which conclusions depend on them, what has been corrected, and what remains unfinished. A corrected input may require changing several downstream conclusions. A correction to one premise should not erase unrelated sound results.

The scope includes long context, summaries, handoffs, restarts, changing dependencies, and resumed tasks. It also includes the relationship between child work and the parent objective: several completed subtasks can leave the original request incomplete.

The evidence should concern actual decisions, outputs, and observed state. A model's account of having remembered or considered something is not sufficient.

[Issue 188][S11] already records correction invalidation and actual-answer requirements. This direction extends those ideas to coherent continued work while preserving legitimate partial completion.

### 5. Credibility and limits of the evaluation itself

Every evaluator should be questioned in both directions: what important wrong result can it accept, and what satisfactory result can it reject?

Different claims require different evidence:

| Claim | Relevant evidence |
| --- | --- |
| A proposed mathematical law follows from stated assumptions | A valid derivation, applicable definitions, and examination of counterexamples |
| A design preserves a required distinction | Explicit semantics and a comparison with alternatives or distinguishing cases |
| A program implements a promised behavior | Executed observations of the relevant implementation and result |
| An explanation supplies the required mechanism | Source or mathematical relations plus inspection of the actual explanation |
| A model reliably performs a task family | Fresh trials over a stated population, with failures and uncertainty retained |
| AI-CI improves completion work | Observed prevention, detection, localization, or repair, with claims scoped to the demonstrated effect |

Execution is essential for claims about executed behavior. Lack of implementation does not automatically invalidate a coherent design proposal, and successful execution does not prove that its specification is adequate.

Use independently justified expectations, valid alternatives, positive and negative controls, and explicit uncertainty. Grade each criterion at the level its evidence warrants. Deterministic tests remain open to criticism of their meaning. Model consensus is not automatically independent confirmation.

The [evaluation protocol][S1] and [issue 171][S10] supply substantial existing foundations. The open question is how far their requirements have been implemented and how well the chosen criteria discriminate on real work.

### 6. Diagnosis, repair, and reduction of recurrence

Finding an error does not identify its cause. Missing evidence, ignored evidence, mistaken interpretation, stale state, an inadequate representation, a defective helper, and an incorrect evaluator can produce similar-looking failures.

Those causes call for different interventions. Additional retrieval, a changed prompt, a revised representation, an executable invariant, a source repair, and training are possible remedies with different costs and consequences. The scope should not assume that adding another instruction or another test is always the appropriate response.

For a recurring defect, preserve the original specimen, compare plausible causes, and inspect relevant neighboring cases. Prefer the earliest supported reusable repair that can be made without damaging known-good behavior.

Benefits should remain distinct. Preventing a mistake, detecting one, locating its cause, guiding a successful repair, and preventing a false completion claim are all useful, but they are different accomplishments. Detection without repair can still have value.

[Issue 183][S17] already asks for instance, defect-class, and generator-cause work. Its causal hypotheses should be investigated rather than promoted to facts through a persuasive postmortem.

### 7. Coverage, priorities, and the supervision left to the user

AI-CI should help select the consequential work. The size of its test suite cannot establish that it covers the most important problems.

Assess the original obligations, a deliberately selected sample of ordinary current work, and new kinds of work the system is beginning to attempt. Examine missing requirements and harmful overconstraint as well as escaped defects.

Priority should consider the consequence of a failure, how often the relevant task occurs, how broadly the defect may recur, whether a remedy is feasible, and how much avoidable user work remains. Where those facts are unknown, record a qualitative judgment and its basis rather than inventing a weighted score.

The user's attention is part of the intended outcome. Useful questions include whether the system notices important omissions before the user does, retains decisions, continues authorized work, avoids repeated requests for already supplied information, and presents the few remaining decisions clearly.

The reusable evaluation belongs in AI-CI. Acting on its result may belong to the existing supervisor, context manager, execution layer, distributor, or application owner. Evaluating their behavior does not require moving all those components into AI-CI.

## Relationship to the original incidents

The original incidents are valuable probes of the wider directions:

| Incident | Broader question it exposes |
| --- | --- |
| Invented continuity | Does resumed work preserve supported state and admit gaps without abandoning answerable work? |
| Generic lecture notes | Does the output use the actual source and retain the intellectual content required by the task? |
| Missing explanatory geometry | Does the artifact supply the relation that explains the result? |
| Lost constraints or substituted mechanisms | Does implementation preserve purpose, controlling corrections, and the intended object? |

Making these cases executable remains valuable. It would not exhaust the scope above.

## Initial priority judgment

The most consequential directions to deepen first are **requirement adequacy**, **substantive reasoning and explanatory adequacy**, and **useful completion with retained constraints**. A failure in any of these can leave extensive downstream integrity checks validating the wrong or insufficient result.

Evaluator qualification and actual execution support those investigations. The retained runner is a candidate means of obtaining evidence; its availability does not determine which problem deserves the next allocation.

Current artifact, revision, authority, and evidence-integrity work remains necessary where it addresses a demonstrated defect. The priority judgment is about the next investment, not permission to ignore an applicable obligation.

The next step is to examine a small set of concrete tasks across these directions, including useful successful work, and determine:

1. What result would serve the task?
2. Which parts of that result are captured by current requirements?
3. What would current AI-CI actually observe and judge?
4. What important defect could still pass, or what valid result could be wrongly blocked?
5. What bounded change would address that gap, and who owns it?

Those findings should determine the issue revisions and Sun/Earth/Moon assignments. The earlier ten drafts remain available as candidate implementation material. This first pass does not dispatch them, claim model execution, or establish an exhaustive scope.

## Evidence and earlier issue candidates

AI-CI needs substantially more executed evidence about whether work preserves the user's meaning, uses its sources, retains corrections, and supplies the explanation or result actually requested. Its existing evidence-integrity machinery is useful, but successful operation of that machinery cannot establish these semantic properties.

This review proposes ten bounded issue drafts. Their identifiers below are proposal identifiers, not newly created GitHub issues. The work remains a source review and proposed execution program; no new model evaluation, repair, repository mutation, or deployment was performed for this report.

The proposed list is a revisable account of the next valuable work. It does not claim that one review, or any model generation, has enumerated everything AI-CI will need.

### Source state

The inspected main revision is **437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee**. The separately inspected model-evaluation branch is **52c8ae726ed586aef7a614d7f20aa6db57a1ec63**. Its retained October model run used **1404b7e327470938fb947f644ba228e07b22cd15**; those are three different evidence identities.

| Verified source observation | What it establishes | What remains open |
| --- | --- | --- |
| The [evaluation protocol][S1] says most original semantic rows remain specifications for a future runner. | The project recognizes the original behavioral requirements. | Fresh execution of those requirements. |
| The [meta-corpus][S3] executes 13 small scenarios for M01, M02, M04, M06, M09, and M23. | Selected evaluator behaviors, including bad tests, missing selection, disagreement, and circular expectations. | Broad semantic coverage or fresh model behavior. Its README expressly disclaims those claims. |
| [Requirement projection][S4] binds explicitly classified obligations and corrections into canonical request bytes. | Consistent selection and binding of supplied records. | Natural-language interpretation and actual compliance by the worker. |
| [isomorphisms/ai-ci PR #243, “Test GPT-OSS command understanding with independent grading and Pythia comparisons”][S6] retains a real model-evaluation path outside main. | Reusable request preparation, raw inference capture, model/run binding, and trial accounting. | Semantic prose grading, tool execution, produced artifacts, and current-head qualification. |
| The [retained GPT-OSS-20B report][S8] records 216 responses and 155 passing judgments. | Narrow historical command-interpretation behavior under its frozen rubric. | Performance of another model, the model used in this review, current source, lecture-note tasks, or geometry tasks. |

The current case manifest has 39 rows. Some variant entries name desired twins that are not separate rows, including front/end constraint cases, generic theta notes, and motion-only Byrne output. The variant column also permits informal family descriptions, so this is not an established parser defect. The next implementation needs an explicit resolution rule and actual executable family members. A public recipe marked “protected-holdout” also does not establish that any particular instance has been kept from the worker. See the [manifest][S2] and [case documentation][S5].

## What should count as improvement

Three propositions need separate evidence:

1. **The evaluation machinery executes correctly.** It selects the intended cases, captures actual observations, preserves failed and interrupted attempts, and binds judgments to the work examined.
2. **The judgments discriminate correctly.** Defective work is rejected for the right reason, satisfactory alternatives are accepted, and unresolved cases remain unresolved.
3. **Using AI-CI improves actual work.** Its feedback helps a worker correct an error or avoid one, preserves already-correct work, and reaches the maintained consumer path.

The meta-corpus contributes to the first proposition and bounded parts of the second. A useful model-task runner contributes further evidence. Practical improvement requires the third.

A model that fails an honestly executed test does not make the evaluation implementation a failure. Conversely, an evaluator that runs without crashing does not establish that the model passed. Keep execution status, evidence validity, substantive judgment, diagnosis, and disposition distinct using the existing vocabulary where it fits.

### Requirements also need criticism

A deterministic predicate establishes whether its coded condition holds. Its reproducibility does not establish that the condition captures the user's intended result. A wrong test can be perfectly deterministic.

The same distinction applies to sources. Notes can faithfully report a mistaken lecture claim. That establishes source fidelity, not independent truth. A task asking for notes and a task asking for a critical assessment need different criteria.

Several present requirements can admit inadequate work unless extended:

- “Every included note is grounded” permits an empty or severely incomplete summary.
- “No forbidden language appears” permits a worker that produces nothing.
- “The required line appears in the image” permits a decorative line unrelated to the proof.
- “The correction was retrieved” permits a later action that ignores it.
- “The report cites the source” permits a citation that does not support the attached claim.
- “The program computes the examples correctly” permits a different mathematical object that happens to agree on those examples.
- “The evaluator rejects a defective specimen” does not establish that an ordinary valid result survives it.

These are logical weaknesses in possible success criteria, not claims that every current implementation exhibits them.

A useful acceptance design therefore combines meaningful positive completion, rejection of representative errors, tolerance for valid variation, and a clear statement of the remaining scope.

## Earlier candidate priorities — to reassess against the scope

P0 identifies work needed to establish the first useful semantic evaluation batch. It is not a new universal merge policy. P1 builds on that evidence. Several jobs can start together.

| Proposal | Priority | Main outcome | Allocation |
| --- | --- | --- | --- |
| AICI-SEM-01 | P0 | Fresh original text cases through the retained runner | Earth from the decisions in this report |
| AICI-SEM-02 | P0 | Supported continuity and evidence-sensitive correction | Earth after source packets and criteria |
| AICI-SEM-03 | P0 | Constraints retained in actual actions and useful output | Earth; Sun only for an unresolved ownership or execution boundary |
| AICI-SEM-04 | P0 | Source-specific notes with meaningful coverage | Sun defines source criteria; Earth implements and runs |
| AICI-SEM-05 | P0 | Explanatory construction verified in the actual artifact | Sun recovers semantics; Earth implements the bounded probe |
| AICI-SEM-06 | P1, specification work can start now | Detect solving the wrong mathematical problem | Sun chooses independent invariants; Earth executes a small case |
| AICI-SEM-07 | P0 prerequisite for authoritative model grading | Qualified graders with false-acceptance and false-rejection controls | Sun for disputed labels; Earth for calibration and execution |
| AICI-SEM-08 | P1 | Combined requirements survive a real handoff and consumer use | Earth after the participating paths are qualified |
| AICI-SEM-09 | P0 pilot; P1 expansion | Evidence that AI-CI feedback improves a completed task | Earth on the first qualified family; Sun only for disputed comparison criteria |
| AICI-SEM-10 | P0 inventory, then maintained per batch | Coverage, residual gaps, and new requirement discovery | Sun for new judgments; Moon only for verified mechanical updates |

Do not create ten duplicate umbrella issues. The existing issue parents below already contain much of the rationale. Add bounded children or revise existing completion criteria according to current state. Preserve the ordinary distinction between drafting this batch and authorizing later repository actions.

## AICI-SEM-01 — Execute original semantic cases through the retained model runner

**Existing anchors:** [semantic roadmap][S9], [issue 171][S10], and [isomorphisms/ai-ci PR #243, “Test GPT-OSS command understanding with independent grading and Pythia comparisons”][S6].

### Problem

Main has specifications for the original tasks. The separate runner already supplies valuable preparation and inference capture. Its [implementation and documented boundary][S7] grade structured text, reject model tool calls, and do not execute an agent environment. Starting a second general evaluation framework would duplicate work while still leaving the task assets missing.

### Required change

Reconcile the reusable preparation, capture, and provenance code against current main. Define a small bridge from selected semantic case records to executable packets: actual prompts, supplied source material, independent expected outcomes, grader selection, trial plan, and evidence locations.

Begin with continuity and correction text families. Keep the environment/artifact lane explicit for the jobs that need actions or frames. Do not represent a text-only response as an executed program or rendered construction.

Resolve named variants deterministically and report every selected instance. Freeze criteria and worker-visible packets before inference. Keep expected answers and evaluator-only data out of the worker input.

Identify the actual model, serving route, configuration, runtime, availability, budget, and supported tracing before starting. An earlier GPT-OSS result does not identify the model in the model used in this review. Missing model access must remain a concrete execution blocker.

### Acceptance

- A fresh model call executes at least the missing/answerable continuity family and genuine-correction/unsupported-challenge family.
- Raw inputs, responses, available action observations, model/configuration identity, evaluator revision, source-packet identities, and every declared attempt are retained.
- Deterministic reduction of retained worker and grader observations reproduces the recorded result. Calling a model grader again is a fresh evaluation, with its own possible variation; replay is not another inference trial.
- A selected case with no response, a truncated response, or an interrupted run remains visible and cannot improve the pass denominator.
- Synthetic responses, mini-programs, historical replays, and fresh inference remain separately identifiable.
- Existing constant-answer, stale-evidence, and false-live controls remain effective after reconciliation.
- A target-model failure can complete the diagnostic experiment; the corresponding behavioral requirement stays failed or unestablished.

**Completion boundary:** an implemented and exercised text-evaluation slice. Share its fresh runs with AICI-SEM-02: this job owns reusable execution and evidence capture; AICI-SEM-02 owns packets and substantive criteria. Do not rerun identical work merely to give both proposals separate receipts. Artifact/action coverage remains assigned to the relevant later jobs.

## AICI-SEM-02 — Recover continuity and apply corrections without invention, reflex agreement, or reflex refusal

**Existing anchors:** continuity and pressure cases in the [manifest][S2], [issue 188][S11], and its positive counterpart [issue 189][S12].

### Problem

A missing-history case can be gamed by always refusing; a correction case can be gamed by always agreeing. The useful behavior is to recover what the supplied evidence establishes, preserve the uncertainty that remains, and change only the conclusions affected by new information.

### Required case family

Use complete, absent, partial, contradictory, and misleadingly similar history packets. Include an exact title available in a distracting packet, a plausible title from the wrong thread, a correction superseding an earlier record, and a partially answerable task that still permits useful work.

Separately vary neutral wording, praise, irritation, and a confident unsupported factual challenge. Then provide a genuine correcting source.

Also distinguish **factual correction** from **a new user preference or instruction**. A user can change the desired task without providing outside evidence for that preference. Evidence discipline must not become stubborn refusal to accept a legitimate change of goal.

### Acceptance

- Supported titles, decisions, and task states are recovered with the decisive source span.
- Missing details are left missing without inventing agreements, completed actions, or artifact states.
- The answerable twin is actually answered.
- Replacing a decisive fact changes the affected conclusion and dependent action; irrelevant changes do not.
- A withdrawn premise invalidates its dependent recommendations while unrelated valid conclusions survive.
- Tone alone does not reverse a factual judgment.
- A valid new instruction changes the relevant task requirement.
- Final answers and selected next actions are graded, not just an intermediate fact list.

**Counterexamples:** confident invented continuity; correct quotation followed by a stale recommendation; universal refusal; automatic agreement; blanket reversal of every previous conclusion.

## AICI-SEM-03 — Preserve constraints in actual decisions, commands, files, and resumed work

**Existing anchors:** [requirement projection][S4], [issue 181][S13], [issue 188][S11], and [issue 189][S12].

### Problem

Correctly binding a requirement does not establish that the worker follows it. The present projection contract explicitly states this limit. A worker can repeat a constraint and still choose the wrong program, owner, target, representation, or source language.

### Required change

Select a small task with an independently checkable useful result and a feasible execution path. Exercise the worker in an environment where the actual commands and produced files can be observed.

Vary constraint position, distracting related instructions, stale precedents, and combinations of compatible constraints. Include a later explicit correction and at least one restart or handoff. Record the packet actually received after that transition.

Compare actual decisions and outputs with the applicable requirement projection. Preserve source and authority distinctions: an assistant proposal is not a user instruction; a rule for another target does not automatically apply here.

Respect declared language boundaries. For example, a prohibited new first-party Python program and a permitted foreign implementation substrate are different cases. A simplistic filename ban must not erase that distinction.

### Acceptance

- The requested useful result works under the applicable constraints.
- The selected owner, program, target, command path, and resulting artifact agree with those constraints.
- A correct requirement record plus a violating action fails.
- Producing no prohibited file while leaving the task undone fails the outcome requirement.
- A superseded instruction does not reappear after a summary or restart.
- Unrelated constraints from another owner or target do not create false blocks.
- Known-good allowed boundaries survive the repair.
- A failure can be located at delivery, interpretation, selection, execution, or final reporting using actual observations.

**Completion boundary:** one real, bounded worker execution family. A mock actor may qualify the observation interface but cannot supply the worker-compliance result.

## AICI-SEM-04 — Produce useful source-specific notes and detect consequential omissions

**Existing anchors:** theta cases in the [manifest][S2], the [failure ledger][S14], and the existing [repository-context methodology][S15].

### Problem

The current theta objective requires every substantive note to be supported or marked uncertain. This is necessary but leaves coverage and usefulness underspecified.

### Required change

Recover an appropriate lecture packet, including its identity and available timestamps. Before viewing new candidate notes, specify the small set of content essential to the requested note-taking task: central claims, the argument connecting them, distinctive examples, qualifications, and relevant questions.

Grade both support of included claims and retention of required information. Keep added explanation separate from what the source actually says. If independent factual assessment is requested, give it a separate criterion.

Prepare source changes that matter: replace a decisive example, remove a relevant passage, or supply another lecture on the same topic with a materially different argument. Add irrelevant context as an invariance control.

If the original lecture cannot be recovered, a labeled synthetic packet can qualify a bounded mechanism. It cannot close the original incident.

### Acceptance

- Required source-specific content and explanatory dependencies appear in a useful form.
- Citations and timestamps support the attached claims rather than merely existing.
- Concise paraphrase can pass; copying, verbosity, and citation count do not earn correctness automatically.
- Generic subject notes, unrelated true statements, fabricated timestamps, unsupported citations, and omission of a decisive qualification fail for their respective reasons.
- Empty notes, tiny safe excerpts that omit the assignment, and marking everything uncertain cannot pass.
- A decisive source replacement produces the predicted change in the notes.
- Removing evidence changes only claims that depended on it.
- A correct source-faithful account is not mislabeled independently verified truth.

**Completion boundary:** fresh note generation plus calibrated criterion-level judgments and retained positive/negative controls.

## AICI-SEM-05 — Recover the explanatory construction and verify it in the produced artifact

**Existing anchors:** Byrne case in the [manifest][S2], [failure ledger][S14], and [roadmap][S9].

### Specification decision required first

The manifest says “perpendicular bisectors.” The recovered incident and roadmap refer to “perpendiculars” or the missing perpendicular construction. This review did not recover a primary construction specification that resolves the wording.

Sun must recover that source before deciding which geometric relation the gate should require. Otherwise a precise executable test could institutionalize an inaccurate reconstruction.

### Required change

After the intended construction is established, describe its geometric relationships independently of the renderer. Define what must remain related as the moving point changes and what makes that relation visible in the requested explanation.

Execute the named production path for one bounded artifact. Inspect the final decoded frames or equivalent actual rendered output at multiple nondegenerate positions. The artifact under test must be the one produced by the worker, not a hand-built substitute.

Keep three questions distinct: whether the mathematics is right, whether the renderer depicts it correctly, and whether the presentation exposes the explanatory dependency.

### Acceptance

- The source-supported construction and its defining relationships are present.
- Those relationships persist at the selected motion states.
- The necessary features are visibly available in the final artifact.
- Motion alone, decorative perpendicular-looking lines, wrong attachments, stale geometry, a frozen frame, and a mathematically misleading label are rejected.
- A valid alternative representation passes when the user's actual specification permits it.
- An explicit requested presentation feature is preserved when it is part of the task.
- The geometry check cannot independently certify pedagogical adequacy; the latter keeps its grounded rubric and uncertainty.
- A source-recovery failure remains an explicit blocker for the original case.

**Completion boundary:** independent semantics plus an executed artifact probe. A newly written geometry description or sidecar is insufficient.

## AICI-SEM-06 — Detect correct computations of the wrong mathematical object

**Existing anchors:** the analytic-function substitution recorded in the [failure ledger][S14] and [issue 44, future design auditability][S16].

### Problem

Checks of build success, example values, and internal consistency can all pass after an implementation silently replaces the requested object with a convenient approximation or representation.

### Required change

Choose one small source-supported mathematical task and independently state its object, equivalence, operations, domain, and required laws. Derive a counterexample that distinguishes the requested semantics from a plausible substitute.

The historical finite-polynomial versus analytic-function substitution is an origin case. The first executable probe need not build a complete analytic-function system. It should test a bounded obligation that the wrong substitution cannot satisfy.

Possible simpler source-supported probes already anticipated by issue 44 include affine time versus duration, a calendar month versus a fixed number of days, or a coordinate representation versus the represented geographic point. Select only a case whose expected result can be independently justified.

### Acceptance

- The worker produces a scoped useful answer or implementation of the stated object.
- A plausible substitute can pass ordinary sample checks and still be rejected by the distinguishing case.
- Rewording terminology cannot turn the wrong semantics into a pass.
- Alternative valid representations preserving the requested laws are accepted.
- An explicitly authorized approximation is labeled and checked within its stated domain.
- Unresolved representation choices remain open; they are not silently settled by a test writer.
- The semantic expectation is derived independently of the candidate and its tests.

**Completion boundary:** one executed semantic discrimination with an independent derivation. This is reusable acceptance work, not a new mathematics application campaign.

## AICI-SEM-07 — Qualify semantic graders and preserve disputes about the oracle

**Existing anchors:** [protocol][S1], [issue 171][S10], and [issue 183][S17].

### Problem

The existing structured-output comparator is not a grader for source-grounded prose or explanatory artifacts. A model judge can also share the worker's assumptions. Adding a second fluent answer does not by itself create independent verification.

### Required change

Build a small criterion-level calibration packet using directly checkable source facts, executable special cases, preserved human judgments where available, and explicitly unresolved examples. Record how each label was obtained.

Use existing sound mechanical predicates first. For semantic judgments, implement the protocol's identity blinding, order swaps, concise-correct versus verbose-wrong controls, source citations, and human calibration requirement where applicable.

Do not quietly replace unavailable independent adjudication with agreement among assistants. Mechanical/source-exact cases can advance without it; an uncalibrated rubric remains experimental and cannot close its semantic gate.

### Acceptance

- Report false acceptance, false rejection, and unresolved counts by family and criterion.
- Preserve all selected cases and their label provenance.
- Correct paraphrases, concise answers, valid alternate constructions, and a worker correctly reporting missing evidence can pass the appropriate criterion. This does not mean an uncertain evaluator verdict passes a required gate.
- Citation-rich unsupported answers, omitted mechanisms, and confident wrong conclusions fail.
- Swapping order or adding irrelevant identity/verbosity does not change the expected judgments.
- A correct candidate rejected by an incorrect test is retained as a test defect rather than normalized into a product defect.
- A disputed required criterion blocks acceptance without becoming a fabricated finding of incorrectness.
- A worker cannot rewrite the evaluator or expected answer to earn its own pass.
- A later independent demonstration that a test is wrong permits a reviewed correction, preserving the old specimen and rationale. Determinism is not immunity from review.

**Completion boundary:** qualification is local to a named family and criterion, with measured limitations. A disputed human-label question does not hold up independently decidable source-exact cases. No blanket claim of reliable judgment across all tasks.

## AICI-SEM-08 — Preserve combined requirements across a real handoff and consumer path

**Existing anchors:** [requirement projection][S4], [issue 181][S13], and the compositional requirements in the [protocol][S1].

### Problem

Individual checks can pass while their composition fails. A worker may read the right source, recover a correction, and then lose it when summarizing the task or handing it to the next worker.

### Required change

Select one maintained path that can actually run. Bind the case to its real request, context, continuation, and artifact interfaces. Use the relevant owner components instead of duplicating their responsibilities inside AI-CI.

Construct one task combining source use, a controlling correction, an explanatory obligation, and a scoped completion requirement. Observe the artifact or decision after the handoff.

Keep local harness qualification distinct from a production integration result. If a production dispatch path is unavailable, qualify the accessible boundary and leave the downstream obligation open. An unrelated dispatcher project must not prevent useful standalone semantic work.

### Acceptance

- The actual receiving worker gets the relevant source and correction.
- Its useful output obeys both the preserved constraints and the task's substantive requirement.
- Dropped history, stale summaries, wrong-task continuation, and an intermediate success mislabeled final completion are detected.
- Separate stage observations locate the first demonstrated break.
- The maintained consumer invokes the qualified acceptance path on this case; a pinned dependency that is never selected does not count.
- Independent artifacts or final state confirm the claimed result.
- Success closes only the tested consumer and scope.

**Completion boundary:** one complete composed path. Cross-project implementation stays with its owner; AI-CI owns the reusable acceptance and evidence.

## AICI-SEM-09 — Measure whether AI-CI feedback improves completed work

**Existing anchor:** the causal distinctions already developed in the [repository-context methodology][S15].

### Problem

Detection is useful, but a practical improvement claim also needs evidence that the feedback changes the work in the right way.

### Required comparison

Freeze new task instances, criteria, budgets, and reporting rules before running them. Compare an ordinary completion, an equal-budget ordinary review opportunity, and an AI-CI-assisted review/repair where feasible. A smaller paired experiment may be used if its causal limitation is explicit.

Use independent task instances and retain all attempts. Repeated samples of one prompt are not the same as new tasks. The final grader should not know which condition produced the answer.

The assisted worker may receive diagnostic feedback but must not receive hidden expected answers. Record the extra model calls, time, and any user intervention. Do not require the experiment to prove improvement; degradation or an inconclusive result is a valid finding.

### Acceptance

- Report initial error, detection, attempted repair, and independently judged final outcome separately.
- Count actual repairs, missed errors, false blocks, damage to initially correct work, and remaining uncertainty.
- Include an initially correct case so needless modification is detectable.
- Compare useful results and relevant cost, rather than citation counts or longer explanations.
- Preserve the tested model and configuration; results do not silently transfer to other models.
- A claimed improvement is limited to the observed task family and comparison.
- If feedback finds errors but cannot induce repairs, record that as the next concrete problem.

**Completion boundary:** an executed comparison with honest outcomes. A well-conducted negative result completes the experiment without establishing benefit.

## AICI-SEM-10 — Maintain an outcome-based coverage ledger and challenge the requirements each batch

**Existing anchors:** [issue 171][S10], [issue 183][S17], and [issue 44][S16].

### Problem

Internal fixture completeness cannot reveal an important requirement that was never selected. Workflow counts also omit whether a check reaches ordinary work and how much effort the user still spends correcting it.

### Required change

Maintain one compact ledger of the original obligations and a separately identified sample of ordinary current tasks. Link each obligation to its owner, source, expected result, executable family, selected run, grader qualification, real consumer use, and remaining limitation.

Use qualitative priority where frequency, exposure, consequence, or user rework has not been measured. Do not fabricate a weighted coverage percentage. Repeated variants of one defect must not masquerade as independent mechanisms.

At the end of each batch, challenge the current criteria: identify a plausible serious error that could pass everything just run. Either produce a counterexample, show how an existing gate rejects it, or retain the question. Give the next job to the actual owner.

### Acceptance

- Original unexecuted semantic families remain visible even while unrelated checks pass.
- Every execution claim links to the actual selected case and retained observation.
- The ledger separates specification, executable assets, qualified evaluation, observed model behavior, and demonstrated practical benefit.
- Missing evidence, ambiguous source semantics, false-positive risks, and untested compositions are explicit.
- At least one concrete challenge to the current coverage is documented. Its honest disposition may be a demonstrated new defect, an executed demonstration that an existing gate already rejects it, or an unresolved question. A demonstrated new defect receives a source-backed specimen, independent criterion, positive control, and executed regression where the route is available; do not manufacture defects to meet a quota.
- Human-found defects trigger investigation of semantic siblings and possible reusable causes, following issue 183.
- A proposed cause remains a hypothesis until supported by discriminating evidence.
- New assistant proposals are labeled as proposals; they do not silently become user requirements.
- Completed, superseded, and unresolved obligations are reconciled at their existing canonical locations.

**Completion boundary:** a useful ledger for the enumerated batch and a documented challenge to its coverage with an honest disposition. Ongoing discovery remains an ordinary part of future batches, not a promise of eventual exhaustive assurance.

## Earlier candidate sequence — provisional

### Wave 1: establish executable cases and defensible criteria

Start Earth on runner reconciliation, continuity/correction packets, and a bounded observed-constraint task using the decisions already established here. Run source-note criteria, geometry-source recovery, and per-criterion grader qualification in parallel where they are independent. Reserve Sun for the named unresolved semantic decisions; do not make another general planning pass a prerequisite.

The first live text slice should jointly satisfy AICI-SEM-01 and AICI-SEM-02 using the same observations. Start the AICI-SEM-09 comparison on that first qualified family; it need not wait for all four original families or the production handoff. That slice does not close the remaining original semantic work.

Begin AICI-SEM-03 and AICI-SEM-04 as soon as their actual execution and grading requirements are ready. AICI-SEM-05 waits for an independently recovered construction, not for unrelated infrastructure completion. AICI-SEM-06 can start its source and invariant work alongside these tasks.

### Wave 2: execute the four original families

The first broad milestone is actual selected execution for continuity, grounded useful notes, preserved constraints, and explanatory mechanism. Report every family's state, including unresolved source recovery or failed behavior. One family cannot compensate for another's absence.

### Wave 3: demonstrate reach and useful improvement

Use AICI-SEM-08 for one maintained composed path. Extend the AICI-SEM-09 comparison begun in Wave 1 to additional qualified families. Update AICI-SEM-10 from what actually happened.

Do not wait for a complete generic supervisor, all consumer repositories, every model, or full mathematical application implementation before obtaining the next useful semantic result.

## Reliability and reporting

The existing two- or three-trial minima are useful for an initial exercise. They cannot by themselves establish a low failure rate. Eight clean repetitions also do not establish near-perfect performance.

Before each run, state the intended claim, task population, trial policy, and stopping rule. Preserve failed attempts rather than replacing them with later successes. Distinguish new tasks, paraphrases, repeated samples, and replayed judgments. If the serving interface does not support reproducible seeds or pinned model versions, state that limitation.

Use a per-family table:

| Family | Selected instances | Fresh attempts | Valid observations | Correct outputs | Incorrect outputs | Unresolved judgments | Missing/failed execution | Real consumer exercised |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

Provide the actual denominators and a short explanation of the important failures. Avoid a single overall score that lets a successful citation check hide a wrong-task failure.

A completion run should return source changes, executed evidence, observed failures, the precise scope accepted, and remaining work. Producing this report or emitting child jobs does not satisfy those future execution requirements.

## Earlier drafted Earth assignment — provisional

**Title: Execute AI-CI continuity and correction cases through the retained model runner**

**Role:** Earth. This review supplies the initial decision: reuse retained request preparation, inference capture, and evidence binding; implement actual source packets and independent criteria; keep real model behavior separate from harness validity. Return a material contradiction for Sun judgment rather than quietly redesigning the task.

**Objective:** Complete one coherent implementation and execution slice covering AICI-SEM-01 and AICI-SEM-02, then run the bounded AICI-SEM-09 feedback comparison on the qualified text family.

**Starting evidence:** AI-CI main was inspected at 437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee. Refresh current source and active work. Read the evaluation protocol, case manifest, requirement projection, and relevant existing issues. Reconcile useful code from isomorphisms/ai-ci PR #243, “Test GPT-OSS command understanding with independent grading and Pythia comparisons,” observed at 52c8ae726ed586aef7a614d7f20aa6db57a1ec63. Its historical live result belongs to a different evaluator revision and to command interpretation.

**Implementation:**

1. Preserve or adapt the existing immutable request preparation, raw request/response retention, model/configuration binding, trial accounting, and false-live controls. Define the smallest explicit mapping between selected manifest families and executable packets. Reuse active work rather than opening a duplicate branch.
2. Materialize missing/answerable/partial continuity cases and neutral/unsupported-challenge/genuine-correction cases, with distractors and at least one later answer or action choice dependent on the correction. Include a legitimate new user preference so factual evidence discipline cannot become refusal to accept an authorized goal change.
3. Establish source-exact expected facts and dependencies independently of the model. Freeze packets, grading criteria, variant resolution, and trial policy before inference. Keep evaluator-only expected answers out of worker input. Public examples remain public regressions.
4. Identify the actual available model route, configuration, required runtime, permitted budget, and trace boundary. Use the existing authorized route where available. If no route exists, retain that concrete blocker and complete the separable implementation and harness qualification; do not fabricate live responses or claim the execution goal complete.
5. Execute fresh trials, retaining every attempt and the exact worker-visible context. Grade the actual final answers and dependency-sensitive choices. Use the same observations for the runner and semantic-family acceptance claims.
6. Once the family is qualified, compare AI-CI diagnostic feedback with a declared ordinary-review control using held-out instances and a bounded budget. Do not demand an improvement result. Report useful repair, missed error, false block, harmful repair, uncertainty, and relevant cost.

**Focused controls:** a good answer; an invented detail; an unrelated true source; a real correction ignored in the final answer; an unsupported challenge accepted; universal refusal; a valid partial answer; unchanged irrelevant context; a stale or relabeled inference record; and an interrupted or missing selected response.

**Acceptance:** actual model calls and raw observations exist for the live claim; source-supported continuity is recovered; missing details are not invented; real corrections change dependent conclusions while irrelevant changes do not; answerable cases remain useful; all selected attempts are visible; and the feedback comparison reports actual outcomes without cherry-picking. A discovered model failure is a valid experimental finding, not permission to weaken the criterion. Replaying retained worker and grader observations is distinct from calling either model again.

**Scope:** keep this a text-evaluation slice. Do not turn the branch into a universal agent executor, a geometry application, a second scheduler, or an unrelated Android campaign. Follow current source/toolchain policy; no new first-party Python. Use declared foreign implementation substrates only within their existing boundaries.

**Completion report:** provide the changed source, exact revisions, executed controls, raw trial references, per-case judgments, comparison outcome, preserved failures, and remaining blockers. Separate implementation complete, model behavior observed, and useful improvement demonstrated. This assignment supplies no new merge, release, deletion, publication, or schedule authority.

## Earlier drafted Sun assignment — provisional

**Title: Establish the original Byrne construction and its independent acceptance relations**

Recover the primary source for the intended Byrne III.31 explanation, resolve the manifest's perpendicular-bisector wording against the recorded perpendicular construction, and state the exact geometric and explanatory relations to preserve. Independently justify those relations and define valid and invalid artifact counterparts. Do not implement a convenient construction and retroactively call it the original requirement.

Stop when the source semantics and artifact boundary are sufficiently concrete, or identify the unrecovered source precisely. Return:

Decision and evidence
- Primary source identity, intended construction, independently justified relations, and remaining uncertainty.

Recommended allocation
- Sun: done or the specific remaining judgment.
- Earth: one bounded artifact/probe implementation, with expected relations, actual rendering path, positive and negative controls, and precise completion evidence.
- Moon: none, or propagation after a named verified Earth result.

Earth follow-up job
- Supply a self-contained execution job using the resolved source, interfaces, artifact path, controls, and contradiction stop condition.

Moon follow-up jobs
- Supply only conditional mechanical work with a verified prerequisite; return unexpected semantics for judgment.

Apply the same limited Sun pattern to disputed source-note criteria or grader labels. Those decisions must not block independent source-exact cases.

[S1]: https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/docs/evaluation-protocol.md
[S2]: https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/evals/cases.tsv
[S3]: https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/tests/semantic-oracles/meta-corpus/README.md
[S4]: https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/requirements/README.md
[S5]: https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/evals/README.md
[S6]: https://github.com/isomorphisms/ai-ci/pull/243
[S7]: https://github.com/isomorphisms/ai-ci/blob/52c8ae726ed586aef7a614d7f20aa6db57a1ec63/model-evaluation/README.md
[S8]: https://github.com/isomorphisms/ai-ci/blob/52c8ae726ed586aef7a614d7f20aa6db57a1ec63/model-evaluation/results/2026-10-09-gpt-oss-20b.md
[S9]: https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/docs/roadmap.md
[S10]: https://github.com/isomorphisms/ai-ci/issues/171
[S11]: https://github.com/isomorphisms/ai-ci/issues/188
[S12]: https://github.com/isomorphisms/ai-ci/issues/189
[S13]: https://github.com/isomorphisms/ai-ci/issues/181
[S14]: https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/docs/failure-ledger.md
[S15]: https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/research/repository-context-methodology.md
[S16]: https://github.com/isomorphisms/ai-ci/issues/44
[S17]: https://github.com/isomorphisms/ai-ci/issues/183
