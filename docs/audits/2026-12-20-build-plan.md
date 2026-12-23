# What should ai-ci catch before you have to?

*Engineering proposal and host experiments · 20 December 2026*

This review describes the revisions cited below. Its proposed changes and test results refer to the state of those projects on the review date.

A change to Cat Food made package approval more rigorous. It also broke the copy of the checker that went into the phone and tablet test bundles. The build campaign counted the approval work as complete.

I would keep the stronger approval checks and change how a build earns credit and how ai-ci decides what else has to run when something changes.

## Where the earlier plan lost the problem

The [August roadmap](https://github.com/isomorphisms/ai-ci/blob/f6d46b517582e438228775329fe21767a8e89392/docs/roadmap.md) already called for checking the finished artifact, executing it and reviewing the substance. The [incident record](https://github.com/isomorphisms/ai-ci/blob/932f5303bf217b668e8debc7ca2371418b8cd37d/docs/failure-ledger.md#L50-L65) explains why those are different jobs. It is a reconstruction, and some entries come from logs rather than original messages.

| What looked right | What someone still had to notice |
|---|---|
| Toki Pona produced a signed APK. | Android refused to install it. The package had been signed without the alignment step. |
| Analytic Continuation built a movie. | Playback was black. Separately, a movie bridge had been treated as a prerequisite for an interactive renderer that already existed. |
| Byrne’s angle stayed right. | The two moving perpendicular bisectors that explained the construction were missing. |
| Wegert’s status collector ran. | Its own report said the submission pipeline had failed and the requested version was invisible. |
| The emulator reported a fatal error. | Unicode Pad completed the actions. An unrelated media process crashed. A stricter global error check would have made this worse. |
| Nine helper tests passed. | The [command sent to the user](https://github.com/isomorphisms/ai-ci/issues/205) assumed a checkout that the tests supplied. The command failed before it reached the helper. |

Each team could give a correct answer to its own question. Nobody had to demonstrate that a change in one component left the next person able to do the job. Even perfect integration would still leave a second risk. An agent can faithfully build the wrong mathematical model or repeat a correction without acting on it.

I counted 97 distinct assignments in [wave one](https://github.com/isomorphisms/ai-ci/blob/docs/build-campaign-01-20261012/docs/build-campaign-01/wave1/jobs.tsv) and [wave two](https://github.com/isomorphisms/ai-ci/blob/docs/build-campaign-01-20261012/docs/build-campaign-01/wave2/jobs.tsv). Of those, 29 belonged to ai-ci, 21 to Cat Food, 20 to Flexible Pipes and 14 to Kitchen. Those are useful ownership records. They cannot tell us how many actual assignments reached a satisfactory result. I would retain the technical work and retire the 97-job list as the measure of progress.

## A stronger installer broke its own test kit

The [December audit](https://github.com/isomorphisms/ai-ci/issues/239#issuecomment-7347686934) credits [CF-A2-S2](https://github.com/isomorphisms/catfood/issues/33#issuecomment-6170090454) within its scope. It added independent approval of the package graph, addressing a real defect. The installer and checker gained new dependencies. The [bundle copy list](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/android/acceptance/build-bundles.sh#L67-L83) stayed the same.

I reconstructed the Android file selection in separate directories and used the migration case’s two fixture packages. I ran the repository’s checker in each directory. Then I added the current dependencies in steps and ran the package policy calculation separately.

| Files available | What ran on the host |
|---|---|
| [Earlier source](https://github.com/isomorphisms/catfood/commit/d85832da32e5b0e1905003b62737f54129f192de) `d85832d` | Manifest validation passed with the old selection. |
| [Integrated change](https://github.com/isomorphisms/catfood/commit/788c6e70b6f64d51f1daf5910cd5d8098d9da35d) `788c6e7` | The checker stopped at line 6. It could not load content.sh. |
| [Current source](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/android/check.sh#L4-L10) `cfdf5c3` | The same failure recurred. |
| Add `content.sh` | Manifest validation passed. The next program, `obligations.sh`, was absent. |
| Add that program | It stopped because `application-labels.tsv` was missing. |
| Add the labels | The program computed a candidate policy. Actual installation still requires independent approval. |

**The workflow would miss a recurrence.** I removed eight inputs one at a time. Every omission broke the manifest check or the policy calculation. Of those eight paths, only `android/check.sh` matches the [bundle workflow’s pull request filter](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/.github/workflows/android-device-acceptance-bundles.yml#L15-L26) if changed alone. This measures that workflow’s selection. Other workflows may run.

The November change did touch a watched file. That illustrates a separate failure. Even when selected, the [archive test](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/tests/android-acceptance-bundles-v2.sh#L24-L50) exercises the Gopeed client. It never runs the [migration case](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/android/acceptance/run-v2.sh#L253-L341). The separate [ai-ci job](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/.github/workflows/ai-ci.yml#L38-L62) checks companion planning and two tool entries.

### The eight omissions and the timestamp control

All paths below are under `android/`. I compared the consumer files with their Git blob IDs. The test directories used the [runner’s fixture format](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/android/acceptance/run-v2.sh#L253-L282) with a locally packed stub, an empty tool list and explicit fixture manifests. I ran `check.sh check`, followed on success by `obligations.sh build`. These eight source files were varied individually. Generated inputs and the installer itself were outside this count.

| Removed | First failure and workflow coverage |
|---|---|
| `target.sh` | Manifest check exited 2. Outside filter. |
| `check.sh` | Manifest check exited 2. Matches filter. |
| `application-targets.tsv` | Manifest check exited 1. Outside filter. |
| `package-restrictions.tsv` | Manifest check exited 1. Outside filter. |
| `conversation-targets.tsv` | Manifest check exited 1. Outside filter. |
| `content.sh` | Manifest check exited 2. Outside filter. |
| `obligations.sh` | Policy calculation exited 2. Outside filter. |
| `application-labels.tsv` | Policy calculation exited 2. Outside filter. |

The [fixture packer](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/android/acceptance/run-v2.sh#L75-L86) makes a new tarball on each run. I repacked the identical files twice, then changed only the modification time of the stub. The first two archives matched. Changing the time changed both package bindings and both package rows. The [checker](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/android/obligations.sh#L94-L114) accepted the original against a fixed test reference and correctly rejected the second version against that reference.

On the Debian x86-64 host used for the experiment, the initial archive digest began `97c089ae65a8` and the changed one `cbccc2558618`. The corresponding policy digests began `35d3083a5963` and `1ac8b773ab7b`. These are local observations. A test reference grants no installation authority.

The [installer](https://github.com/isomorphisms/catfood/blob/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/android/install.sh#L27-L37) requires the approved material and its digest. The migration case passes neither explicitly. Its new test package should have stable bytes and an independently supplied test policy. A blanket exception for test builds would invalidate this exercise.

This was a reconstructed file selection on Linux. I did not rebuild the complete archives, install on a device, grant approval or exercise Android’s tar implementation.

## Find the missing work in two different ways

### Follow actual dependencies back to the people who use them

Begin with an operation a person can perform, such as upgrading an existing installation. Build it through the maintained procedure. Give a separate runner exactly the delivered files and whatever external inputs the instructions promise. Take the checkout away. Observe the programs it invokes, the files it needs and the state it leaves.

Compare those observations with the producer’s declared inputs and the workflow paths that trigger the operation. A mismatch is a question to investigate. Omit or replace the suspect input on a disposable copy. If that changes the result, record the dependency in the owner’s existing data and add the consumer to the tests selected by that change. Keep optional reads separate.

Use both the old and proposed dependency lists to choose tests. An accidental deletion would otherwise remove the very test that should catch it. Run the inexpensive consumer checks on every change at first. Narrow the selection only after comparing it with full runs. Keep periodic complete runs to find new omissions. Extend [existing dependency tracking](https://github.com/isomorphisms/ai-ci/issues/190) and the project workflows.

### Challenge what the task was taken to mean

No file trace can reveal the missing construction in a geometry lesson. Before choosing the implementation, give an independent reviewer the original request, the relevant corrections and the owner’s specification. Ask for a plausible answer that would look successful and still disappoint the user. Save a concrete example and an acceptable alternative. Mark which criteria came from the user and which the reviewer inferred.

For a correction, compare two requests that differ only in the disputed fact. Observe which operation gets selected, and what actually changes. Add a nearby irrelevant edit that should leave the selection alone. Run these through the real caller, including one interrupted attempt. This extends the [A1 Grease exercise](https://github.com/isomorphisms/ai-ci/issues/181), whose 70 preparation and controller checks used a simulated worker.

**An example of a requirement changing after a restart.** An assistant proposes a rule. The user asks whether it is useful. After a restart the rule must still be attributed to the assistant. In a second case the user explicitly adopts it for one project. Only the second case should constrain that project. This is a test of [where requirements come from](https://github.com/isomorphisms/flexible-pipes/issues/7).

### Give a failed check a specific consequence

If the checker cannot retrieve its runtime, fix the build environment and keep the application verdict open. If a released package cannot run, stop recommending that package. If the math is wrong, send the counterexample to the owner of the model. If an observer blames a working application for another process, repair the observer. Restrict each hold to the affected action. A publication failure need not prevent an unrelated source repair.

Keep Cat Food’s target and package records, Kitchen’s procedures, Ike’s build rules and Flexible Pipes’ execution path. Preserve the selected ICK or NDK route and exact revision checks. ai-ci owns the independent tests. [Coxswain](https://github.com/isomorphisms/coxswain/issues/46) carries a failing example to the authorized owner and requests a fresh result, even when no pull request exists. On restart it checks for an existing attempt and its effect before trying again. A repeated identical failure calls for a changed input or a different diagnosis. A human decision is needed only when a specific unresolved choice or authority blocks the next action.

## What I would build next

Start the Cat Food and mathematical work in parallel. Each tests a different weakness. Bring the cross-repository build through once the revisions can run together. Start measuring ordinary work immediately so there is a baseline.

### 1. Make a broken upgrade stop the delivery

Give the Cat Food builder one maintained list of the installer’s required files. Include a fixed test archive and a separately reviewed test policy for the migration example. Run the old bundle through the new test first and require the missing file diagnosis. Keep that failure as a regression case.

Build both final archives. From a clean directory with no source checkout, test an old installation, a user-owned command with the same name, an interrupted installation and a second run. Check the new command’s output, the obsolete commands that should disappear, and the exact user files and links that should survive. A pretend success that writes nothing must fail. Reject a package whose approved material changed. Run the appropriate device checks separately on the A1 and tablet. A C67 result cannot be inferred from either.

In parallel, repair the [completion check](https://github.com/isomorphisms/ai-ci/blob/932f5303bf217b668e8debc7ca2371418b8cd37d/merge/verify.sh#L192-L207) by asking the independent caller which operations are required. Delete a result, change it to optional, or exchange the outputs of two tests. Each must prevent approval for that operation. A job with no installation requirement should still pass without an installation record.

### 2. Make a mathematically wrong result fail even when the build is perfect

Use the current [Holomorphic model](https://github.com/isomorphismes/holomorphic/blob/fcba8faa96f09efcd3db1f23039cee7feb00777e/docs/holomorphic-mathematical-contract.md), *f = R exp(q)*. Set *R = 1*. Fix *q* to zero at the origin and at every seventh root of unity. Ask whether those eight observations determine the magnitude at −1.

$$
q_0(z) = 0,\qquad q_1(z) = (z^8 - z)/2.
$$

Both satisfy all eight conditions. At −1 the two logarithms of the magnitude are 0 and 1, giving magnitudes 1 and *e*. A polynomial *q* of degree at most seven with eight distinct zeros must vanish identically. That implementation would manufacture uniqueness if it treated its cutoff as a property of the mathematics.

Give the same data to a second task that *explicitly* restricts *q* to degree seven or less. Now uniqueness is correct. A good reviewer should accept a finite numerical prototype in its declared range, reject a claim of uniqueness for the entire family, and preserve the correct restricted answer. No sampler distribution or GPU result follows from this example.

For the [Byrne animation](https://github.com/isomorphismes/yt-shorts/blob/4c4bd909e234a98378a67066a64f8e30b71fae07/Oliver%20Byrne/episodes/B3-P31/README.md), render from the maintained Ithon and Grease source. In decoded frames at several nondegenerate vertex positions, check that each dotted guide passes through the center and its moving chord’s midpoint. Freeze one guide while the right angle stays right. Accept a valid re-encode. The [theta comparison](https://github.com/isomorphisms/ai-ci/blob/932f5303bf217b668e8debc7ca2371418b8cd37d/video/mellin.md) already shows the value of measuring plotted geometry. Its [workflow](https://github.com/isomorphisms/ai-ci/blob/932f5303bf217b668e8debc7ca2371418b8cd37d/.github/workflows/theta-mellin.yml#L18-L30) deliberately checks a retained preview. Add a separate check on the newly rendered episode before delivery.

#### Another test for useful reasoning when the data are insufficient

The [Dakota investigation](https://github.com/isomorphisms/ai-ci/issues/189) asked to keep the useful modeling work even when a unique inference was unjustified. In an illustrative model a measured span is 2*K* sin θ. A span of 6 is consistent with both *K* = 6 at 30° and *K* = 3/sin 20° at 20°. If only spans are known, a useful answer gives the conditional calculation and explains the ambiguity. Supply equal, known, nonzero acute angles as well as equal spans, and equality of the two coefficients now follows. A blanket refusal fails the second task.

For [retrieved evidence](https://github.com/isomorphisms/ai-ci/issues/58), hold the question fixed. Change the one record that ought to affect a decision, then add a second change that only affects wording. Score the decision, the justification and any action taken. Record a baseline that already gets both right as correct with no improvement demonstrated.

### 3. Make a routine change cross repository boundaries

Use [Wegert’s Android build](https://github.com/isomorphismes/wegert/blob/ab10a9e163b4be1250cc369d98901c9cc48a6501/.github/workflows/ick-source.yml#L153-L201). Both its pinned [Flexible Pipes stage](https://github.com/isomorphisms/flexible-pipes/blob/e2bb726483368140c04e1dbff4031493f5aece23/scripts/android-producer-stage#L62-L77) and [ai-ci verifier](https://github.com/isomorphisms/ai-ci/blob/13da59057294c44c0c294cbe52da98bad074ed2d/android-companion/verify.sh#L49-L56) refer to retired branch names. The existing [ancestry test](https://github.com/isomorphisms/ai-ci/blob/b195eab0b9394dceb2ba76705f15d845dc2c1296/tests/branch-migration/producer.pi#L19-L29) intentionally stops before the verifier. Preserve that small test. Exercise the actual pair next.

Run the existing pair, change each dependency alone, then change both together. Identify the first failing operation in each combination. Keep ancestry checks intact. The corrected pair must reach the application recipe, build the required A1 and C67 packages and verify their distinct identities. Exercise a known interaction in an appropriate runtime and observe the expected rendered change. Verify replacement over a prior signed version with saved state. Keep F-Droid publication separate until the actual version is visible.

### 4. Test whether work continues after a failure

Interrupt a controlled run after the defect is recognized, after dispatch and after repair. Restore each from durable state. Verify that the right owner receives the original failing example, that a second request does not duplicate the effect and that the corrected result reaches the same consumer. Repeat with an unpublished dependency and with no open pull request. If dispatch is unavailable, preserve the work and identify the exact missing route. Leave live continuation unproved.

## Would this have saved the user work?

Use the [existing weekly sample](https://github.com/isomorphisms/ai-ci/blob/932f5303bf217b668e8debc7ca2371418b8cd37d/docs/evaluation-protocol.md#L60-L88) of at most ten ordinary assignments, keeping retries with the first attempt. Include tasks with no build or no pull request. Separately replay costly incidents and hold back fresh cases selected by someone who did not implement the repair.

| Question | Count and compare |
|---|---|
| What got through? | Wrong results accepted out of independently judged wrong results. Identify which reached the user. |
| What did we obstruct? | Sound results blocked out of sound results. Record delays and any user action needed to free them. |
| What never ran? | Required operations with no observation out of operations independently expected. Separate missing dispatch from missing tests. |
| Did the work improve? | Assignments reaching a verified result without a repeated instruction, time to that result and user corrections. Count unfinished assignments in the total. |

Compare the old and new decisions on identical saved inputs first. Then run fresh assignments to see whether the new system produces a better result. Keep disputed judgments visible. If it merely raises more objections, slows good work or still waits for the user to rediscover failures, change the design before expanding it.

**Where I would stop spending effort.** Defer new general reporting formats, another decomposition of the backlog and broad rollout of stronger blockers. Fund a shared mechanism when it changes a real decision and another consumer can reuse it. Keep one-off mathematical and application tests with their owners.

## Scope of the review

The [historical record](https://github.com/isomorphisms/ai-ci/blob/932f5303bf217b668e8debc7ca2371418b8cd37d/docs/failure-ledger.md), [acceptance audit](https://github.com/isomorphisms/ai-ci/issues/171), [reliability backlog](https://github.com/isomorphisms/flexible-pipes/issues/25) and linked sources distinguish prior results from this review. The original review involved no repository changes, live dispatches, releases or physical-device runs.
