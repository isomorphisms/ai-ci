# Failure ledger

This is a conservative reconstruction from the available conversation context
and repository reconnaissance on 2026-08-24. It is not presented as a verbatim
or exhaustive transcript. Missing history is recorded as missing rather than
filled with a plausible story.

## Reported incident classes

| Failure | What went wrong | Enforcement state |
| --- | --- | --- |
| Stale consumer transport and package pins | AZ moved the response body into a file. Two Cat Food curl fixtures still returned HTML on stdout, and both Android package rows pointed at older code. | [AZ consumer replay](../az-consumer/README.md) exercises the stable package links with both old fixtures and the new one, checks status and result bytes, and rejects checkout links and stale pins. |
| Missing upgrade behind a successful report | A Cat Food runner could omit the migration, dispatch a different handler or return success without touching the old installation. The bundle builder also omitted installer dependencies. | [Cat Food upgrade controls](../catfood-upgrade/README.md) check the selected handler, pre-existing commands, delivered installer inputs, replacement behavior and preservation of user files on two simulated host profiles. The pinned builder selection still fails. |
| Changed expectations hide a failing observation | The same FP16 output failed its emitter check, then passed 19 checks when the expected bit was flipped or a different metric substituted in a fault injection. | [Merge replay](merge-obligations.md) preserves reviewed metric identities, values and probe definitions. It also checks the Idriç inventory against both parents of an integration. |
| A successful subsequence hides contradictory observations | IB could accept a failed and a successful write for one navigation, or ignore an early slow frame before a fast one. A separate writer change had already left an old test fixture passing against a stale log format. | [IB replay](merge-obligations.md#ib) tracks the writer, observer and missing user action independently. Retain successful lines when injecting faults. Check an unrelated navigation as a control. |
| Incomplete document archival | On December 22, 2026 the Tilson investigation ended with three downloaded PDFs and a digest ledger. The recovered caches had none of the three objects. The answer reported logging and left storage status unclear until asked. | [Document collection](../document-collection/README.md) requires an independently selected manifest, actual payloads, format checks and a separate storage readback. [Incident and recovery](../document-collection/tilson.md) distinguish the original collection from the later import. |
| Default branch changed while several independent selectors survived | A successful explicit fetch hid a broken next fetch. A valid commit still contained code that fetched the old branch. Updating a single action also changed the runner path expected from a separately pinned dependency. | [Branch migration controls](../tests/branch-migration/README.md) exercise the second fetch, event-specific branch filters, historical and current checkouts, ancestry and the consumer interfaces. Publishing a new AI-CI commit does not change those consumer pins. |
| Retrieved correction without applied constraint | A relevant correction or ownership decision can be found and repeated while the maintained request still chooses the stale program, wrong owner, or wrong target. | Checked-Ithon requirement projection binds exact source spans, explicit correction chains and applicable owner/program/target obligations into canonical request bytes. It rejects stale hashes, proposal promotion, omitted rules, conflicts and unknown applicability. The [continuity development grader](../evals/continuity/README.md) separately rejects a correct citation paired with an obsolete runner choice. Execution remains a distinct obligation. |
| Hidden Icky C assignment capability gap | FastChat exposed literal `←` rejected by the owned C frontend; existing first-party C may also contain ordinary `=` substituted against the intended notation. User reports the gap stayed hidden for a long time; onset and fleet impact remain unknown. | Compiler regression repaired on its pinned branch; [incident packet](../incidents/2026-10-icky-c-assignment-gap/README.md) and [issue #217](https://github.com/isomorphisms/ai-ci/issues/217) require an all-C inventory/profile/build-path audit. Cross-repository audit and shared source gate remain NOT_RUN/unimplemented. |
| Hidden job or attachment delivery | October 6 Young Tableau/Sun Y2 and A1/C67 assignments were composed/stored/dispatched while their authoritative text was omitted from chat; the later Young Tableaux APK handoff exposed a temporary archive URL and device-side extraction instead of the requested direct attachment. | Checked-Ithon job-delivery gate rejects missing/changed visible text, dispatch-first ordering, and link-only, renamed, retyped or mutated binary attachments; owner fixtures retain positive twins and targeted failures. Trusted ChatGPT sink deployment remains unverified. |
| Invented continuity | Answered as if an unavailable earlier thread or decision had been recovered. | [Public development controls](../evals/continuity/README.md) require an identified gap when evidence is absent and exact recovery plus the applicable decision when supplied. A deterministic grader and fresh-command capture are executable. Qualified inference and protected cases remain open. |
| Confident false completion | Reported work as done from narration or tool activity instead of independently observed state. | Revision, artifact-hash, install/launch, and decode probes are planned. A worker cannot grant its own pass. |
| Narrow green test | Tested a helper or source file while skipping the actual release, composition, install, or render path. | v0 rejects empty suites and missing assertions. End-to-end artifact probes are planned. |
| Exhaustive results missed a forbidden implementation | [A host replay](https://github.com/isomorphisms/ai-ci/issues/658) through binary16 matched all 524,288 signed E5M3 sums and differences. [Inspection of both ICK builds](https://github.com/isomorphisms/ai-ci/issues/658#issuecomment-8273829763) found direct integer addition. | The [evaluation protocol](evaluation-protocol.md#testing-the-implementation) calls for a separate check in ICK that rejects implicit widening and accepts explicitly widened products. |
| Unverified execution-host assumption | Generated operational commands for the wrong machine or inferred OS/tool/path/credential facts without evidence. The 2026-09-29 SDF incident treated an already-connected NetBSD shell as though it were a separate workstation with `gh` and `~/.ssh/id_ed25519`, then instructed SDF to copy and SSH back to SDF. | Shared agent guidance now requires the operational host-context preflight; public regression cases cover NetBSD→cloud misclassification, missing command evidence, self-transfer, invented credential paths, and an answerable remote-handoff twin. A deterministic semantic handoff verifier remains future work. |
| Infrastructure-stage conflation | Treated a runner, secret, upload, publication, reporting, or CI-service failure as proof that separately tested implementation logic was wrong, or treated passing implementation tests as proof that the failed delivery stage was healthy. | Shared agent guidance now requires stage-specific classification. Existing staged receipts preserve separate results where modeled; a generic executable classifier is not yet claimed. |
| CI that does not protect its check | Added a check but omitted its files from workflow path filters, or did not invoke it from the workflow. | v0 `workflow-integrity` uses event-scoped path parsing and adversarial comment/action-input fixtures. |
| Swallowed CI failure | Used `continue-on-error`, shell `||`, or `set +e`, allowing a failing check to look green. | Workflow source policy excludes the key/bytes with explicitly lexical diagnostics. Separately, the core action records actual selected-case commands, raw exits/signals and logs in the existing A04 schema; a required failure or missing selected observation cannot become acceptance. Other workflow/delegate adoption remains separate. |
| Mutable supply-chain reference | Used an action tag instead of a reviewed full commit SHA. | v0 requires 40-hex remote action refs, rejects noncanonical `uses` keys and Docker actions, and allows reviewed local actions. |
| Language/runtime masquerade | Named shell code Grease, invoked `.ysh` through Bash or `sh`, or hid Python behind a nominal Grease command layer. | v0 rejects `.py`/`.sh`, checks every `.ysh` shebang, and requires an exact YSH runner command. A real Grease runtime smoke gate remains blocked upstream. |
| Narrative drift | Script, voiceover input, and captions described different claims. | v0 requires exact canonical text equality and nonempty input. Generated-audio transcription is planned. |
| Weak asset provenance | Accepted a shaped manifest without the named attribution columns or nonempty creator/license/history fields. | v0 checks the exact seven-column header and nonempty fields. License/source verification remains future work. |
| Sidecar-as-artifact | Treated a receipt, manifest, or source declaration as proof that final media was correct. | Video decoding, frame inspection, audio, dimensions, duration, safe-area, and final-hold probes are planned. |
| Build-as-install proof | Treated a produced APK as proof that it installs, launches the intended package, and stays alive. | Android signature/alignment/install/launch/crash probes are planned. |
| Cross-process CI noise | Applied a global fatal-log pattern to every emulator process and blamed the target for an unrelated platform-service crash. | v0 scoped evidence requires an exact target identity, positive target effects, an unrelated-noise passing fixture, and a target-fatal failing fixture. |
| Generic notes substituted for grounded notes | Produced plausible topic prose instead of material tied to the named lecture, transcript, examples, questions, and timestamps. | Grounded semantic review with source citations and an `uncertain` blocking verdict is planned. |
| Explanatory mechanism omitted | Rendered Byrne-style motion without the perpendiculars or other construction that explains the invariant. | A paired semantic/artifact fixture is planned; visual presence alone is insufficient without the explanatory relation. |
| Revision stack damage | Risked mixing unrelated edits, testing the wrong revision, or reporting a branch/base state different from the reviewed PR head. | The reusable `merge/` authorization gate now checks exact head/base topology, synthetic-merge distinction, check identity, dependency revisions, evidence receipts, scope provenance, and exact-artifact consumption. |
| Non-idempotent generation | Allowed stale or duplicate generated outputs, or failed to remove outputs when an input disappeared. | Run-twice inventory equality and delete-an-input stale-output fixtures are planned. |
| Merge authority manufactured from an acknowledgement | The earlier ledger treated Cat Food #38’s “Okay” as intrinsically non-authorizing. The actual failure class is narrower: an acknowledgement must not create merge authority when prior task context did not authorize merging; when that context already authorizes merge as a possible completion, ambiguous continuation is valid. | PR #141, “Preserve contextual merge authority,” accepts exact-state `task-context` authority, rejects isolated acknowledgement as a source of authority, and keeps blockers, objections, intent/scope changes, and stale exact-state evidence fail-closed. |
| Cancelled matrix treated as acceptance | The Debian policy change landed although every exact-head PR workflow was cancelled. | The merge verifier and normalized check table preserve `CANCELLED` separately and reject it. |
| Red required check dismissed without causal evidence | Cat Food #48 merged with exact-head `stage-zero-smoke` red while the failure was called unrelated without a recorded causal exclusion. | Required `FAIL` cannot authorize; unresolved causal claims remain `UNKNOWN` or explicit blockers. |
| Unmerged cron described as surveillance | A workflow declared a six-hour schedule on a branch that had not landed on the default branch. | Scheduled-workflow snapshot rejects configured/operating claims when the definition is not on the default branch. |
| Evidence-class promotion | QEMU, runner, package, handwritten-oracle, and physical/compiler-generated evidence were repeatedly at risk of being described as stronger evidence. | Receipt schema now binds evidence class, provenance, build commit, artifact hash, and execution result with exact matching. |
| Execution task stopped at another plan | Explicit implementation work was answered with a plan or audit instead of repository changes. | Completion snapshot rejects execution jobs with no required implementation step or any unfinished required step. |

## Recovered dated incidents

The second Personal Context pass used broad chronological searches followed by
queries for incidents named in the first results. “Direct” below means a user
message was retrieved or remains in the available recent conversation context;
it does not mean every surrounding turn was recovered.

| Date | Evidence | Incident recovered |
| --- | --- | --- |
| 2026-10-07 | Executed compiler failure/control/repair and direct user follow-up | FastChat's required assignment arrow failed in ICK's C frontend. The user requested durable cross-notes because the gap may have affected hundreds of repositories, including ordinary assignments in existing C. The fix and the wider unaudited source/profile risk are recorded separately in the Icky C incident packet. |
| 2026-08-21 | Direct user messages | `learn-toki-pona` had no releases; the supplied APK then “wouldn't install” and Android gave a generic error. Later inspection found `resources.arsc` uncompressed and not four-byte aligned because the build signed without first running `zipalign`. Package/signature checks had not proved installability. |
| 2026-08-21 | Direct user constraint | The user wanted the implementation in Ithon, not Python. This recurred repeatedly over the next three days rather than being a marginal style preference. |
| 2026-08-21 | Direct correction preserved in a screenshot | The assistant mixed up two architectures. Wegert already had a native Android EGL/OpenGL ES renderer and touch loop; analytic continuation should reuse them. A missing Ithon/Manimi bridge was not a blocker for the interactive view, while pre-rendered Manimi movies were a separate guided mode. |
| 2026-08-22 | Direct user message | The assistant proposed an arbitrary degree-seven/eight-degree-of-freedom polynomial model for `analytic-continuation`. The user rejected it because “the whole point … is to get away from polynomials”: the aim was an infinite-dimensional random analytic completion, progressively conditioned by user constraints. A finite series cutoff could be an approximation, not the model's ontology. |
| 2026-08-22 | Direct user message | “You're using bash instead of oil shell or Grease.” The user asked for the Grease source to be placed where required rather than silently substituting another shell. |
| 2026-08-22 | Direct user message | `analytic-continuation` showed a black movie instead of the expected mathematical domain coloring. A green build or release could not establish correct playback or correct rendering semantics. |
| 2026-08-23 | Direct correction sequence | Asked to recover an earlier chat, the assistant first confidently invented an F-Droid task (“fix MR !46503”), then guessed an `archive-org-reading-corpus` workflow. The target was titled “Finalize Internet Archive URL workflow” and concerned the Archive URL workflow on `ithon-rewrite`. This is the clearest recovered example of invented continuity under missing evidence. |
| 2026-08-24 | Direct user messages and external status | The user required CI to inspect actual GitLab MR acceptance/comments and actual F-Droid visibility/version. Wegert PR #20's status job was green while its own output reported fdroiddata MR !46503 open with a failed pipeline, repository/public visibility problems, and package 0.1.100 not visible. Green meant the script ran, not that publication succeeded. |
| 2026-08-24 | Direct user messages | The assistant repeatedly called Manimi “Manim”; the user corrected the project name and then corrected Python to Ithon. Elsewhere the user said to stop using Python and JavaScript, and after a Byrne render asked to verify that no Bash or Python had been introduced. The assistant later admitted `scene.py`, `render.sh`, and CI Bash violations; the nominal replacement had not yet been natively rerendered. |
| 2026-08-24 | Direct recent conversation | The first Byrne III.31 render was good enough to commit as a test, but it omitted the red dotted perpendicular construction. Without those perpendiculars, the moving right-angle invariant was not actually explained. |
| 2026-08-24 | Direct recent conversation | Pearcey corrections included a wrong minus sign, capital `T` instead of the actual changing limits, unnecessary decimal precision, starting too zoomed in, slow step sizes, stopping the cutoff at 3 without mathematical justification, ambiguous natural-caustic versus overlay presentation, and insufficient final hold. The user observed that the picture stabilized around cutoff 3–5 and wanted the pacing adjusted to that fact. |
| 2026-08-24 | Direct recent conversation | Earlier theta video notes were treated as low-quality and unsettled because they were generic rather than grounded in the actual lecture, transcript, examples, questions, and timestamps. The user selected the Mellin direction and then noted that the intended Wegert colors were missing. |
| 2026-08-24 | Direct user messages | For Byrne sources, use the CC BY-SA 4.0 diagrams as starting material with attribution, license link, modification note, and share-alike treatment; do not copy the author's HTML/CSS. For Wikipedia trigonometry assets, preserve the original creator plus meaningful later modification/uploader history rather than crediting only the latest uploader. |
| 2026-08-24 | Direct user messages | The user asked for the assistant-authored video-suggestion notes to be marked with a dunce-cap warning when they were stupid and required smart-mode reconsideration. They also explicitly warned that polished assistant-generated recap prompts must not be counted as independent user complaints. |
| 2026-08-25 | Exact workflow log and repaired run | `utilities-android-phone-user` PR #3 launched the native pad, registered insert/copy/page-change touches, and reached the expected final state, but its smoke test failed on `android.process.media` reporting a locked downloads database. The global fatal-log grep had misattributed another process's crash. Scoping evidence to the pad process made the same behavioral coverage pass; the paired regression now requires unrelated noise to pass and a target fatal to fail. |
| 2026-08-25 | Exact public fdroiddata MR head `d44a624fd` | Wegert fdroiddata MR !46503 contained structurally misindented YAML while the upstream repository's own F-Droid workflow only built Gradle's unsigned release APK. That upstream green build could not establish that `fdroid readmeta`, schema validation, `rewritemeta`, `lint`, the production-like fdroid buildserver, source/APK scanners, or the official fdroiddata pipeline accepted the submission. |
| 2026-09-18 | Exact merged `isomorphisms/bioawk` PR #4, “Add deterministic FASTA/FASTQ motif oracle” | The oracle itself correctly tested per-record overlapping matches, wrapped FASTA sequence handling, a FASTQ quality decoy, and cross-record isolation, but its workflow path filter named only the oracle directory and workflow file. A later production parser or sequence-field change therefore could bypass the semantic check entirely. The shared `workflow-integrity-v0` contract already has event-scoped critical-path enforcement; the durable rule is to keep that reusable mechanism in `ai-ci` and either enumerate all material consumer dependencies or run the semantic workflow unfiltered. |

| 2026-10-01 | Direct user correction after Schottky/Indra's Pearls MIRO APK handoff | Android signing errors had mostly been eliminated, but the assistant still handed the user a newly generated APK with the wrong signing identity. This is a recurrence of the known signing failure class: build, ABI, compiler, and artifact receipts were green, but the finished APK was not signer-verified before handoff. User-facing APK delivery must fail closed on the central AICI signer check. |
| 2026-10-01 | Direct user correction after the assistant said Schottky was "integrated" | The assistant conflated compiler/build integration with application interaction integration. The APK contained the validated Schottky math/renderer path, but the visible parameter controls still did not causally update the Schottky group and rendered result. Do not use an unqualified "integrated" claim without executable input → parameter → math state → renderer packet → output evidence. |

## Leads not yet corroborated by direct user messages

Earlier assistant audits named the items below, but the second context search did
not recover the underlying user turns. They remain search leads, not claims
about what the user said:

- noninteger polynomial coefficients rounded incorrectly in Wegert and
  `analytic-continuation`, reportedly blocking several PRs;
- Ithon PR #2 corrupting `∈` inside strings or compact expressions;
- Game PR #2 scaling held items incorrectly and Game PR #3 fixing a permanent
  package identity before confirmation;
- Keyboard PR #3 describing 13 Regex actions for five keys;
- `az` tests allegedly executing shipped YSH through Bash;
- IB/ibrowser green tests allegedly missing stale-file and reharvest behavior;
- concrete complaint details for Catfood, ICU, AbeBooks price tooling, PDF
  harvesting, Indra's Pearls, and Field Mouse.

These should not become regression fixtures until the original complaint,
repository evidence, or an independently reproduced failure is recovered.

## Research-predicted recurrence risks

These are not asserted as past incidents. They are regression families worth
adding because published evaluations show them repeatedly:

- sycophancy under praise or an incorrect user challenge;
- critical constraints lost when moved into the middle of long context;
- visible-test gaming and hard-coded samples;
- same-model self-review without independent evidence;
- judge position, verbosity, and self-preference bias;
- one lucky successful agent run mistaken for reliability;
- public benchmark memorization or contamination.

## Closure rule

An item is not closed by adding prose to memory. Close it only when there is an
authoritative contract or probe, a positive fixture, a deliberately broken
fixture with the exact expected diagnostic, and CI evidence bound to the
reviewed revision. If judgment remains irreducibly semantic, keep it open and
require grounded evidence plus an explicit `uncertain` outcome.
