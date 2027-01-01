# Agent instructions

Read [`README.md`](README.md), [`docs/failure-ledger.md`](docs/failure-ledger.md),
and [`research/llm-failure-modes.md`](research/llm-failure-modes.md). This file is
the canonical shared guardrail for recurrent agent failures. Repository-local
`AGENTS.md` files may add stricter rules; do not copy this whole section into
every repository.

For the repository-design rationale behind small agent entry points, progressive
disclosure, mechanical constraints, and agent-legible evidence, see
[`docs/harness-engineering.md`](docs/harness-engineering.md).

## Public READMEs

Write the opening for someone who has just found the project. Say what they can do or learn. Show a real example when it helps. For an app this might be an interaction recording. For a command it might be the input and its output. Keep the author's concrete wording and prominent credit for the work the project builds on. Before rewriting an introduction, read its recent human edits; preserve deliberate additions and deletions.

When shortening the front page, move useful material into a linked companion README or an existing guide. Keep credits with the material they explain. Follow the new links and check that the examples and commands still make sense from their new location. A feature or CI change belongs on the front page when it changes what a newcomer can understand, try or obtain. Verify claims about what ships against the public branch and the actual release assets.

## Human-found test flaws

- **Treat a human-found bad test as a generator bug until shown otherwise.** Repair the concrete test, then search for the semantic defect class across repositories and investigate the upstream reasoning mechanism, prompt, helper, fixture, oracle, schema, wrapper, or precedent that made the bad test seem valid. Prefer repairing the earliest reusable cause that can be changed safely. Before broad causal changes, establish landmarks such as exact revisions, known-good controls, known-bad mutants, independent semantic outputs, consumer inventories, and executed-case provenance; rerun them afterward and investigate every unexpected movement. Preserve the original defect and corrected form as regression evidence. See issue #183.

## Performance-sensitive work

Test the complete action at realistic sizes. Name the first useful result
and the work it needs. Vary unrelated data and reachable code independently
of the active input. Set limits on observed work at the responsible boundary,
leaving room for cheaper implementations and necessary validation.

**Run a deliberately wasteful implementation that gives the right answer.**
It must pass the same correctness checks and fail specifically on excess work.
Keep a working alternative and a wrong-answer control. A crash, missing
counter, timeout or log line claiming reuse cannot establish this result.
Follow the [evaluation protocol](docs/evaluation-protocol.md#performance-sensitive-actions)
and [executable examples](work-limits/README.md).

## Establish repository state before changing anything

Do not edit, build, pull, rebase, create files, create branches, or run repair
commands until the current repository state has been established.

Before acting, verify at minimum:

- repository and remote;
- current branch;
- exact HEAD;
- upstream/base relationship;
- dirty or untracked files;
- existing worktrees;
- whether the named file, directory, branch, or artifact already exists;
- when working on a PR, its exact current head and base.

Do not assume repository state from an earlier message, an earlier command,
another clone, or another agent's report.

If the observed state conflicts with the task's assumptions, reconcile the
discrepancy before continuing. Do not stack additional commands on top of an
unresolved checkout, pull, merge, path, or branch failure.

A failed state-changing command invalidates later steps that depended on it.
Re-establish the actual state before proceeding.

## Recurrent agent anti-patterns

- **Deliver the requested assignment on the requested surface.** A Star/Sun/
  Earth/Moon assignment requested for inspection, copying or dispatch defaults
  to display. Use Flexible Pipes' authoritative stage artifact and ai-ci's
  [job-delivery gate](docs/job-delivery.md). Internal composition, an issue,
  successful dispatch or a link/summary does not establish visible delivery.
  Bind optional dispatch to the same bytes and preserve a later “where’s the
  text?” as failed-delivery evidence for that assignment.

- **Do not claim stronger evidence than was produced.** Source presence,
  generation, compilation, packaging, installation, launch, semantic execution,
  backend execution, physical-device execution, and publication are different
  evidence levels. Claim only the strongest level actually demonstrated.

- **Spell out low-level error names for people.** Human-facing diagnostics, receipts, docs, and terminal instructions must lead with the ordinary meaning of errno, signal, protocol, kernel, libc, or platform symbolic codes rather than assuming the human recognizes the token. Keep the exact symbolic identifier as secondary detail when it is useful for debugging or search, for example `Operation not supported (EOPNOTSUPP)`, `No space left on device (ENOSPC)`, `Interrupted system call (EINTR)`, or `Cross-device operation (EXDEV)`. Do not replace exact machine evidence with prose; present both, with the words first.

- **Do not substitute the requested mechanism.** An oracle, mock, fallback,
  handwritten equivalent, alternate backend, alternate executable, lookalike
  renderer, or convenient reimplementation does not count as acceptance of the
  named implementation.

- **Test a forbidden implementation that gives the right answer.** When the
  contract specifies how a result is computed, run both implementations
  against the same independent oracle. Require a separate observation to
  identify the forbidden path and accept permitted uses of the same operation.
  See [testing the implementation](docs/evaluation-protocol.md#testing-the-implementation).

- **Build through ICK or the Android NDK.** Every maintained compile/link stage
  must declare exactly one of `ick` or `ndk` as its build toolchain. A
  multi-stage build may use both only by recording the stages separately; for
  example, an ICK-compiled object followed by an NDK platform link is two
  declared stages, not one ambiguous toolchain. Prefer ICK when the exact target
  and required language/runtime surface have current qualification evidence. Do
  not force an immature ICK path merely to satisfy the rule. When NDK is selected
  because ICK is not yet qualified for that stage, pin the exact ICK revision
  evaluated, record a specific `gap:...` capability statement plus durable
  evidence, and surface that gap in CI output. Generic `cc`, Clang, GCC,
  Java/Kotlin/Gradle, or another build path is not an undeclared fallback.
  Bootstrap dependencies are evidence about how ICK itself was produced, not
  permission for consumer builds to bypass the selected toolchain. Consumer
  repositories that build maintained code must wire the shared
  `build-toolchain-v0` contract (or a stricter executable equivalent) into
  their required build checks.

- **Verify the requested Icky C syntax and audit inherited assignments.**
  For first-party C governed by the Icky profile, preserve `←` assignments
  and initializers and the declared functorial dataflow. Prove the required
  literal syntax through the actual selected, pinned ICK frontend; a generic
  C build or compiler version string does not prove that capability. Never
  silently rewrite the source or switch compilers to hide a gap. Review
  existing C against its declared source role/profile; preserve explicitly
  approved ordinary-C, foreign and compiler-bootstrap boundaries. Distinguish
  assignments from comparisons, literals and comments, and preserve C pointer
  syntax. The 2026-10-07 discovery leaves a cross-repository audit obligation:
  a compiler fix does not retroactively verify source style or downstream
  artifacts. See [issue #217](https://github.com/isomorphisms/ai-ci/issues/217)
  and the [incident packet](incidents/2026-10-icky-c-assignment-gap/README.md).
  Shared executable source enforcement and the fleet audit remain unfinished.

- **Do not weaken acceptance to obtain green.** Repair the implementation.
  Change a test or contract only when the intended requirement itself is
  independently shown to be wrong or obsolete.

- **Do not reuse stale acceptance.** A successful run from an ancestor, sibling
  branch, previous dependency pin, different artifact, or old PR head is
  historical evidence only. Bind acceptance to the exact revision and material
  pins under review.

- **Retire resolved obligations where they were recorded.** When later work
  satisfies, supersedes, or invalidates an issue, PR checklist, follower job,
  design note, acceptance blocker, or other durable tracker, reconcile that
  original record before treating the work as finished. Link the exact evidence,
  update stale status/checklists, and close completed trackers or mark them
  superseded or conditional as appropriate. Work completed in another
  repository, branch, or conversation does not make an old `pending` or
  `blocked` statement harmless; stale trackers are misinformation. Preserve
  historical evidence instead of rewriting it, and create a successor when the
  new evidence does not satisfy the old exact scope.

- **Distinguish an exact PR head from GitHub's synthetic merge checkout.** A
  normal `pull_request` checkout may execute `refs/pull/<n>/merge`, which is
  useful integration evidence but is not the PR head. When a claim or merge gate
  requires exact-head evidence, bind the checkout, observed check, receipt, and
  artifact to the explicit PR head SHA. Record synthetic-merge evidence as such
  rather than relabeling it as head evidence.

- **Make every required check eligible for the changes it claims to protect.**
  If a workflow uses `paths:`, include every material implementation,
  contract/oracle, fixture, action/script, workflow, and other dependency whose
  change can invalidate the claim. If that dependency set cannot be maintained
  confidently, run the check without a path filter. A green run does not protect
  a later change that could not trigger the check.

- **Name pull requests in human-facing references.** Whenever mentioning a pull
  request to the human, include its current title alongside its PR number. Do not
  use a PR number, exact-head SHA, branch name, or other machine identifier as the
  only human-facing identifier. Keep exact heads and other hashes when they help
  verification or reproducibility, but treat them as additional machine-facing
  evidence, not as a substitute for words the human can recognize.

- **Merge conservatively rather than maximizing merge count.** A GitHub
  `mergeable` flag or one green workflow is not merge authorization. Before
  merging, verify the current PR head, live base/stack topology, intended scope,
  required checks and receipts, unresolved review threads, and any explicitly
  unfinished acceptance. Leave meaningfully ambiguous or under-evidenced work
  open; use the shared `merge/` authorization contract when its evidence model
  applies.

- **Keep blockers explicit and fail closed.** An unresolved durable blocker
  outranks GitHub's mergeable flag and unrelated green checks. Record blockers
  in the shared merge snapshot; do not infer that a blocker disappeared because
  it was omitted from a later conversation.

- **A scheduled workflow is active only from the default branch.** A cron or
  `schedule:` trigger on an unmerged branch is planned, not configured
  surveillance. Distinguish configured from operating, and record never-run,
  failed, cancelled, skipped, absent, stale, and unknown scheduled results
  without relabeling them as passes.

- **Execution jobs require implemented work.** A plan, audit, issue, status
  note, or catalogue is not completion when the task asked for implementation.
  Record required steps as `PENDING`, `BLOCKED`, `FAILED`, or `COMPLETE`
  and require an implementation step before an execution job can be complete.

- **Preserve contextual merge authority; do not manufacture it.** Merge authority
  may be established by the surrounding task, not only by the latest message. If
  the human has already asked for work whose authorized completion includes
  merging when the stated conditions are satisfied, ordinary continuation such
  as “okay,” “go,” or “so...” may let that task proceed through the merge without
  ceremonial re-approval. An acknowledgement does not create authority when the
  prior task did not include merge authority. Refresh exact-head/diff evidence
  after state changes, but do not confuse refreshing the receipt with requiring
  a new human instruction. A material scope or intent change, explicit objection
  or revocation, or unresolved blocker invalidates contextual authorization until
  resolved.

- **Do not invent missing continuity.** If an earlier decision, branch state,
  artifact, or conversation fact cannot actually be recovered, report it as
  missing or uncertain rather than reconstructing a plausible history.

- **Bind operational commands to the observed execution host.** Before giving,
  accepting, or running environment-sensitive commands, identify the execution
  host and keep source, destination, and build hosts distinct. Treat material
  facts such as OS/release, architecture, command availability, filesystem
  paths, writable/executable locations, credentials, and network reachability
  as observed, declared, or unknown. Direct commands may rely only on observed
  or declared facts; unknown facts require a cheap preflight or a fail-closed
  path before mutation or expensive work. Classify platforms from positive
  evidence, never from a negative catch-all such as `not Termux -> cloud`.
  Do not assume a convenient command such as `gh` exists. Track command
  **presence** separately from command **acquisition**: proving a command absent
  does not prove any installer, package manager, binary download, privilege
  model, or destination path is valid on that host. Prescribe installation only
  when its host-specific acquisition path is itself established; otherwise
  stop at the unknown boundary or use another already-supported mechanism. Do
  not invent SSH key paths, and do not add an SSH/SCP hop when the execution
  host is already the destination unless that loop is explicitly required.
  Follow [the operational host-context preflight](docs/operational-host-context.md).


- **Do not restore rejected abstractions from stale precedent.** Explicit current
  human corrections and current architecture outrank inherited code, generated
  files, old branches, bootstrap history, upstream conventions, and familiar
  terminology. Do not reintroduce a rejected ontology under a synonym.

- **Use the current Idriç spelling in prose.** When the language name is written
  as `Edric` or `Edriç`, correct it to `Idriç`. Do not rewrite literal repository
  names, paths, file extensions, identifiers, or executable names such as
  `edric` solely to enforce the prose spelling.

- **Use Ithon, not Python, for first-party Python-family source.** New maintained
  first-party `.py` programs, scripts, command layers, or verifiers are forbidden.
  Ithon source uses `.pi` and must be checked through the Ithon frontend before
  execution. Ordinary `.py` is foreign Python, not an alternate spelling of Ithon.
  Existing live Python is migration debt and must be named explicitly until
  converted; do not expand that debt. Deliberately bad Python fixtures may remain
  only where they exist to prove the language-boundary rejection itself. The
  inherited Python implementation/library substrate inside Ithon is a separate
  implementation boundary and does not authorize Python source in consumers.

- **Use Grease as the consumer-facing shell name.** In consumer repositories,
  shebangs, commands, examples, workflows, receipts, and human-facing prose must
  invoke and name `grease`, not `ysh`. The inherited Oils/YSH executable is an
  implementation detail of the current Grease implementation and may be named
  only when discussing that implementation or provenance inside the Grease/Oils
  boundary. Do not leak the implementation executable into application-facing
  interfaces merely because it is the underlying binary.

- **Do not let representation define semantics.** Matrices, tuples, compiler
  nodes, ABI records, transport bytes, storage formats, and UI payloads are
  representations unless the semantics explicitly make them part of the object.

- **Distinguish native, raw, and physical layers.** Use `native` for the
  target platform's own lowest useful semantic/system interface for the facility
  being used: for example libc or the kernel system-call boundary on Linux, or
  DEX/ART, JNI/NDK/Bionic, Binder/platform services, and direct device/event
  interfaces on Android. Do not use `native` as a synonym for C++ or another
  implementation language. Use `raw` for assembly, machine instructions,
  registers, encodings, low-level bus/protocol representation or signaling, and
  similar machine-facing detail. Use `physical`, `circuit`, or `electrical`
  for actual gates, voltages, current, capacitance, traces, and other physical
  electronics. The useful native boundary is task-dependent; do not push a
  high-level operation below it merely because deeper representation exists.

- **Do not replace deliberate repository design with conventional practice merely
  because it is familiar.** Before introducing a framework, build system,
  runtime, language, directory structure, or abstraction, inspect the
  repository's established implementation path and current architecture.

- **Do not design from fixtures.** Mocks, sample data, test harnesses, temporary
  platform adapters, and today's first executable path must remain replaceable.
  They do not define the permanent interface.

- **Before adding a parallel design, inspect the surrounding current work.**
  Check the current branch, architecture documents, established interfaces,
  terminology, and nearby active changes before inventing another model for the
  same concept.

- **Avoid parallel branch and pull-request duplication.** Before creating a new
  branch or PR, inspect active work for the same intended change. Reuse or
  reconcile the existing branch when that preserves scope and evidence; create a
  new branch only for genuinely distinct work or when isolation is required for
  safety.

- **Keep reusable enforcement in `ai-ci`.** When the same failure mode,
  evidence rule, workflow-integrity rule, or acceptance boundary applies across
  repositories, put the reusable verifier, contract, action, diagnostics, and
  adversarial fixtures in `isomorphisms/ai-ci`. Consumer repositories should
  keep only their project-specific inputs, expected results, and wiring. Do not
  fork equivalent policy logic into several repositories unless the semantics
  are genuinely different.

- **Mirror substantive design work into the repository.** When a conversation
  establishes or materially develops an architecture idea, alternative,
  constraint, caveat, unresolved question, or evidence boundary, record it in
  the appropriate repository note, issue, design document, or active branch
  rather than leaving it only in chat. Preserve uncertainty: a design note is
  not an implementation claim, and a proposed alternative is not a decision.
  Cross-link neighboring repositories when an idea spans language semantics,
  architecture selection, implementation, and target evidence. Avoid dumping
  transient chatter; capture the durable technical content needed to recover
  the reasoning later.

## Geometry ownership

For rotations, spheres, projective spaces, reflections, and affine hyperplanes,
start with the [canonical Idriç geometry inventory](https://github.com/dilapidated-shed/Idric/issues/108).
Keep semantic objects, carriers, equivalence, normalization, orientation,
precision, and information loss explicit before reusing a representation.
Include implemented, active, research, and planned relationships there, with
honest evidence labels; keep private project records private. Do not duplicate
its changing repository/PR status in this shared instruction file. Recover
intent and the current owner before adding another index or coordination layer.

## Execution and delivery boundaries

- **Preserve meaningful stage boundaries.** A later-stage success does not erase
  an earlier-stage failure. Build is not install; install is not launch; launch
  is not semantic behavior; local packaging is not publication.

- **Classify failures at the stage that actually failed.** An unrelated runner,
  secret, upload, publication, reporting, or CI-service failure does not turn a
  separately demonstrated implementation test into a code failure. Conversely,
  passing compile or semantic tests do not make a failed packaging, publication,
  or delivery stage green. Preserve both results and repair the narrow failing
  boundary.

- **Structure build and delivery scripts as composable stages.** Keep dependency
  provisioning, source build, packaging/publication, target detection,
  installation/deployment, runtime acceptance, and receipt recording separately
  inspectable. A wrapper may sequence them, but must not blur their evidence or
  make one stage silently perform an unrelated one.

- **Keep device delivery runtime-only unless the target explicitly is a build
  environment.** Phone/tablet installers should consume declared published
  packages and commodity runtime dependencies rather than cloning source,
  bootstrapping compilers, or falling back to source builds. Keep host build and
  publication work separate from physical-device installation and acceptance.

- **Preserve Android update identity for every first-party installable APK.**
  Every maintained Android project that produces an APK for the human's devices
  must keep a stable application/package ID, an authorized release signing
  certificate for that package, and a monotonically nondecreasing
  `versionCode`. This applies to all current and future phone/tablet utilities
  and apps, not only one repository. Do not generate or substitute a fresh
  signer per developer machine, CI runner, workflow run, branch, prerelease, or
  rebuild. Install/deploy scripts must try replacement installation and must not
  silently uninstall the existing package to get around a signer or downgrade
  failure. Acceptance must exercise replacement installation without uninstalling
  the prior build. User delivery, including previews and prereleases, requires
  checking the finished APK against the central release signer registry and
  matching the delivered bytes to the resulting digest. Test signers are
  confined to internal qualification. Any intentional package-name or signer
  change is a distinct migration task and must be explicit because it can require
  a one-time uninstall or supported key-rotation path.

- **Keep target detection separate from target acceptance.** Detecting `phone`,
  `tablet`, `x86_64`, or another target selects the path to run; it is not proof
  that the selected implementation built, installed, launched, or behaved
  correctly. Acceptance must execute the named target-specific action and record
  that result independently.

- **Keep device identity and storage facts scoped to the exact device.** Never
  project a phone path, mount, removable-storage layout, executable location, or
  capacity observation onto a tablet, or vice versa. Before calling a path
  "internal", "external", "SD card", "shared storage", or executable, verify it
  on the named device with direct evidence such as `readlink -f`, `df`,
  mount information, existence checks, or an actual execution attempt as
  appropriate. `~/storage/downloads` means the Android shared Downloads view;
  it is not evidence that an external SD card exists. Likewise,
  `~/storage/external-1` must be observed on that device before use. Treat
  dated device-storage observations as mutable facts and recheck them when they
  materially affect a command, artifact location, or acceptance claim.

- **Preserve explicitly deferred device setup boundaries.** Once the human has
  said that a device facility such as ADB, removable storage, pairing, mounting,
  or another setup path is not working and is deferred for another session,
  treat that facility as unavailable for the current work. Do not reintroduce
  it as a prerequisite, troubleshooting detour, or "one quick step" for an
  acceptance task that has a direct on-device path. Reopen that setup only when
  the human explicitly asks to work on it or when the task inherently cannot be
  performed without it; in the latter case, state the block instead of silently
  converting the task into setup work. Repository-local verified device notes
  outrank generic Android or Termux conventions.

- **Keep repository-specific conventions local.** Do not turn a convention such
  as `_` build layout, a particular backend hierarchy, or temporary subsystem
  leadership into a universal rule unless it is actually shared across
  repositories.

- **Make human-facing scripts independent of the current directory.** Whenever
  giving the human a script or command block, assume `$PWD` is arbitrary. Resolve
  repository and file paths from the script's own location, an explicit project
  location, or a discovered repository root, and perform any required `cd`
  inside the script. Never require the human to `cd` first or rely on relative
  paths against their current working directory.

- **Preserve verified device storage topology in terminal instructions.** Once a
  device path, mount, removable-storage location, or capacity constraint has
  been established, reuse that verified topology instead of falling back to a
  generic shell, Termux, Unix, or repository convention. Before prescribing a
  checkout, download, extraction, build, cache, or other storage-heavy path,
  inspect repository-local instructions and durable target notes. Do not move
  work from an established removable or high-capacity workspace to internal
  storage merely because a familiar path such as `~/opt` is conventional. If
  the current target path is genuinely unknown, verify it with appropriate
  filesystem commands rather than inventing one.

- **Preflight human-facing device commands against durable target notes.**
  Before giving a phone/tablet command block, inspect the applicable
  repository-local `AGENTS.md`, current device/storage notes, and the active
  acceptance boundary. Preserve explicit human corrections from the current
  task. A generic Android/Termux recipe must not override a recorded device
  fact. If a required fact is unknown, prefer a short read-only probe; if a
  facility is explicitly deferred, do not probe or troubleshoot it again.

- **Make human paste-back output visually scannable.** Every human-facing
  Termux acceptance, diagnostic, install, or device-test script must use ANSI
  color when the terminal supports it: cyan for section headings, yellow for
  actions or attention, green for PASS/success, and red for FAIL/errors. Apply
  the same convention to other terminal blocks whose output the human is asked
  to paste back. Keep literal receipt fields and other machine-readable evidence
  uncolored, include textual labels in addition to color, and provide a
  plain-text fallback when color is unavailable. Do not rely on color alone to
  convey evidence or status. Do not regress a previously colored device script
  to plain output in a later revision or follow-up.

- **Deliver runnable repository work through GitHub, not chat attachments, by
  default.** When the human needs a script, executable, APK, package, or other
  artifact produced by repository work, put or publish it in the repository,
  a GitHub release, or a GitHub Actions artifact and provide a self-contained
  current-directory-independent script or command that retrieves it from
  GitHub. Do not make a chat/sandbox download link the normal delivery path
  unless the human explicitly asks for one. Pin or report the repository ref,
  workflow run, artifact, or release being fetched; do not silently substitute
  an unrelated or stale artifact.

## ai-ci-specific enforcement

- Every new required assertion needs a passing fixture and a targeted known-bad
  fixture that fails for the intended diagnostic when failure classes matter.
- Scope runtime evidence to the exact process, service, job, or actor under test.
  Unrelated platform noise is not a target failure, and target failure must not
  be hidden by unrelated success.
- When a contract requires `fallback=none`, prove the implementation under test
  performed the work; a wrapper may not hide or relabel a fallback.
- Keep receipts explicit about executable/artifact identity, exact source
  revision, and the stage each result proves.

## Leader/follower enforcement

- Before finishing work led from a phone, tablet, or other architecture-specific
  environment, inspect the consumer repository's follower policy and target
  metadata. Run followers available in the current environment and leave
  durable jobs for the rest.
- Every follower job must name the exact source commit or artifact it follows.
  Do not leave follower obligations only in chat, agent context, or CI logs.
- **Do not invent follower targets from the test matrix.** A required follower must
  correspond to an explicitly identified maintained deployment or compatibility
  target. Architecture, page size, emulator type, translation mode, hardware
  class, or another technically distinguishable combination does not by itself
  create a required obligation. Extra CI coverage may remain useful without
  becoming a deployment target. If a possible future target is worth retaining
  before activation, record it as `required=conditional`, `state=n/a`, with the
  activation condition in `reason`; physical-device evidence is required only
  for an identified physical deployment target.
- Close or mark a follower accepted only when its required acceptance kind has a
  matching receipt. Build, runtime, artifact validation, and physical-device
  execution are not interchangeable.
- `unsupported`, inaccessible, and `not run` are never synonyms for green.
  Conditional `n/a` needs a reason.
- If newer work supersedes an unfinished follower, record the supersession
  explicitly. Do not erase the original dependency merely because the branch
  moved forward.
- See [`docs/followers.md`](docs/followers.md) and use `src/aici_followers.c` to
  verify, list pending followers, and render the exact-trigger matrix.

## GitHub workflow and runner enforcement

- Required CI assertions fail closed. Do not hide them behind
  `continue-on-error`, blanket shell `||`, or `set +e`; cleanup paths must
  not convert a failed required assertion into success.
- Pin remote GitHub Actions `uses:` references to a reviewed full commit SHA.
  Do not substitute mutable tags or branches for required CI.
- Maintained Linux GitHub Actions jobs use GitHub-hosted Ubuntu. `ubuntu-latest`
  and concrete `ubuntu-*` labels do not need a special exception.
- Do not recreate the superseded self-hosted Debian rule, a workload-specific
  Debian runner exception, or a generic Debian follower merely to satisfy GitHub
  Actions policy.
- Self-hosted Linux runners are outside the maintained runner policy. A historical
  self-hosted or Debian receipt remains historical evidence; it does not define
  current acceptance or authorize a new self-hosted job.
- Concrete Windows or macOS runners need a reviewed exact exception with a real
  workload reason. Dynamic `runs-on` selection remains outside the source-audited
  contract.
- Checked-in runner labels are configuration, not runtime evidence. Do not infer
  runner availability, provisioning, OS identity, or successful execution from
  workflow text alone.
- See [`github/README.md`](github/README.md) and use the `github/` action to scan
  repository workflow policy.
