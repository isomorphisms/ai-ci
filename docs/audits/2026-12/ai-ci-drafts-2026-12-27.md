# ai-ci draft review

27 December 2026 · 13 open drafts · [Trunk at review](https://github.com/isomorphisms/ai-ci/commit/a28a53085dee959ebe0dade3657f0dac76270726)

Start with the Flower checks. They already run independently of the missing knot-complement dependency. Fix the backup verifier before relying on its green results. Keep the SURFER pixel test separate from Android restoration.

The links below identify the reviewed branches and evidence. A host run covers the tested files and inputs. Where a new pull request would divide the work, rerun those checks against the new revision before merging. No draft was changed.

## Work that can be reviewed separately

### [isomorphisms/ai-ci PR #272, “Independently check m004 travel and crochet material evidence”](https://github.com/isomorphisms/ai-ci/pull/272)

**Separate the Flower checks first.** The [Flower job](https://github.com/isomorphismes/flower/actions/runs/39084876171/job/117549223741) checked out this revision. All 46 stages of the main host run exited successfully, including stitch construction, geometry, topology, realization, Kitchen and Ike checks. The nine files under `geometry/flower-*` and `geometry/common/kitchen_controls.pi` can travel together with their evidence. The [m004 run](https://github.com/isomorphismes/knot-complement/actions/runs/38607556868) used an older checker and stopped during dependency setup. It gives no verdict on the current m004 calculations.

[6f20703e](https://github.com/isomorphisms/ai-ci/commit/6f20703ef8f065d3c99dd5398a09ee67c3b19a98) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/272/files)

### [isomorphisms/ai-ci PR #390, “Independent SURFER quartic pixel oracle and exact-restore acceptance contract”](https://github.com/isomorphisms/ai-ci/pull/390)

**Keep the host pixel test and defer the Android receiver.** The [native run](https://github.com/isomorphisms/ai-ci/actions/runs/48284297102/job/148234729088) tested both renderer versions, with 2,843 definite hits, 1,334 definite misses and 48 boundary samples excluded. Keep the driver, pixel checker, host runner, fixture and workflow together. The host runner copies its initial receipt to make the expected receipt, so its tampering tests cannot catch an error in the original metadata. The [Activity failed to compile at line 70](https://github.com/isomorphismes/algebraic-variety-explorer-mobile/actions/runs/47657254817/job/146106441556). Keep the [explicit hold](https://github.com/isomorphisms/ai-ci/pull/390#issuecomment-7548506046) on the combined draft.

[21fca765](https://github.com/isomorphisms/ai-ci/commit/21fca7654c7e4dade9f7861acf3f9032ffb0c4f0) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/390/files)

### [isomorphisms/ai-ci PR #313, “Independently compare legacy reading data and complete ZIP backups”](https://github.com/isomorphisms/ai-ci/pull/313)

**Repair the archive check.** The [converter replay](https://github.com/isomorphisms/flexible-pipes/actions/runs/46908647359/job/143557687325) passed. The [standalone verifier](https://github.com/isomorphisms/ai-ci/blob/0bbaa05a783fc49d3e51f5ff275178063251be6a/reading-backup/verify.pi#L130-L166) misses duplicate ReadEra keys. See the four cases below. Add tests for both duplicate cases and correct the workflow’s push filter from `main` to `ai-ci`. Keep [signing and data-preserving upgrades on the C67 and A1](https://github.com/isomorphisms/ai-ci/issues/306) open even if the host checker is accepted separately.

[0bbaa05a](https://github.com/isomorphisms/ai-ci/commit/0bbaa05a783fc49d3e51f5ff275178063251be6a) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/313/files)

## Android behavior that still needs a test or a repair

### [isomorphisms/ai-ci PR #331, “Qualify native IB and independently test Google result acquisition”](https://github.com/isomorphisms/ai-ci/pull/331)

**Keep the working Android 10 case.** The [browser transaction](https://github.com/isomorphisms/ai-ci/actions/runs/52026233809/job/160861775763) reached a real result, opened a readable destination and restored it offline. [Android 14 crashed](https://github.com/isomorphisms/ai-ci/actions/runs/52026233809/job/160861775344) during navigation before reaching Google. Isolate that crash. The [separate native search run](https://github.com/isomorphisms/ai-ci/actions/runs/52026233644) also failed on both versions.

[292c97dc](https://github.com/isomorphisms/ai-ci/commit/292c97dc2b96dc254cc97b2cc8192e91e7b67c64) into `acceptance/ib-tabp10-reader` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/331/files)

### [isomorphisms/ai-ci PR #395, “Verify the repaired Tablature web search on Android 10 and 14”](https://github.com/isomorphisms/ai-ci/pull/395)

**Retest the changed inputs separately.** This branch tightens the APK checks and changes both the signed inputs and the search query. [Neither emulator verified a destination](https://github.com/isomorphisms/ai-ci/actions/runs/48864984978). Keep the working Android 10 case on its parent and change one input at a time. These results do not identify which change caused the difference.

[c44b1933](https://github.com/isomorphisms/ai-ci/commit/c44b1933f5c9ea2e3748ed55c0ad23b901b15a30) into `acceptance/ib-chordreader-handoff` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/395/files)

### [isomorphisms/ai-ci PR #274, “[DRAFT] Independently reject faulty IB HTML Prepaint V1 projections”](https://github.com/isomorphisms/ai-ci/pull/274)

**Retain the source-metadata requirement.** The [independent self-test](https://github.com/isomorphisms/ai-ci/actions/runs/38652107238) and the [compiled converter fixtures](https://github.com/isomorphisms/ib/actions/runs/38653082213) passed. Fixture metadata cannot show which URL, status, MIME type and encoding the real reader observed. The draft explicitly requires that evidence.

[0fb20839](https://github.com/isomorphisms/ai-ci/commit/0fb20839a2da68be0aafc10511e13c634bfa02b9) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/274/files)

### [isomorphisms/ai-ci PR #265, “Add independent IB shared-core and Linux ABI acceptance”](https://github.com/isomorphisms/ai-ci/pull/265)

**Repeat the Linux checks on the current revision.** The [recorded Linux results](https://github.com/isomorphisms/flexible-pipes/blob/0a71b84eefebb14254117b04dedbd4073762dc23/receipts/ib-desktop/20261014/README.md) belong to earlier source. The [source inventory job](https://github.com/isomorphisms/ai-ci/actions/runs/46894953771/job/143508702505) found drift. Reconcile that inventory and keep A1 and TAB_P10 acceptance separate.

[d23054c6](https://github.com/isomorphisms/ai-ci/commit/d23054c6077f915c52b86dcb9a430d35be20227b) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/265/files)

### [isomorphisms/ai-ci PR #355, “Independently exercise IB admin controls and protected-task recovery”](https://github.com/isomorphisms/ai-ci/pull/355)

**Recover the test inputs before diagnosing the server.** The [handoff](https://github.com/isomorphisms/ai-ci/actions/runs/47560328941/job/145799871437) and [delivery](https://github.com/isomorphisms/ai-ci/actions/runs/47560328932/job/145799871513) jobs both encountered HTTP 404. A prior installed run failed the HTTP check and discarded the raw input. Preserve the next response and verify that the termination test actually stops its target.

[a077fdc7](https://github.com/isomorphisms/ai-ci/commit/a077fdc723713842d6b549eb706c260465efd37a) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/355/files)

## Overlapping Android branches

### [isomorphisms/ai-ci PR #333, “Qualify checked file opening and independent Fixed Pasteboard acceptance”](https://github.com/isomorphisms/ai-ci/pull/333)

**The old delivery failure is stale.** [Delivery](https://github.com/isomorphisms/ai-ci/actions/runs/51915045833/job/160508864728) and [handoff](https://github.com/isomorphisms/ai-ci/actions/runs/51915045810/job/160508864711) now pass. The branch still conflicts with trunk. Its three changed files relative to the consolidation branch touch shared runtime setup. Preserve trunk’s newer setup and recheck capture, persistence and device behavior.

[881805c3](https://github.com/isomorphisms/ai-ci/commit/881805c3d056952683505d7ca14983fd41b6040f) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/333/files)

### [isomorphisms/ai-ci PR #336, “Add independent native presentation and archive acceptance”](https://github.com/isomorphisms/ai-ci/pull/336)

**Separate the app-specific checks.** This branch targets the ChordReader handoff and conflicts there. The [earlier integration record](https://github.com/isomorphisms/ai-ci/blob/640fddf9b5d2621749d62997a8580076eb055014/docs/m3-native-workbench-integration.md) identifies the signed inputs. It cannot establish performance, lifecycle or physical behavior for the latest combined revision. Requalify each application independently.

[c5b8c602](https://github.com/isomorphisms/ai-ci/commit/c5b8c60278ea08ce0de40ad3b8d616d0e499c8de) into `acceptance/ib-chordreader-handoff` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/336/files)

### [isomorphisms/ai-ci PR #393, “Consolidate Android charcoal, Pasteboard and FastChat independent acceptance”](https://github.com/isomorphisms/ai-ci/pull/393)

**Compare the remaining behavior against trunk before resolving conflicts.** Trunk already documents [day and night checks for six instruments, Pasteboard and Chord Changes](https://github.com/isomorphisms/ai-ci/blob/a28a53085dee959ebe0dade3657f0dac76270726/charcoal/launch-observers.md). Preserve those checks. Isolate missing FastChat lifecycle and Pasteboard history or reboot behavior, then replay against the exact signed inputs. The original combined branch still conflicts.

[3e31e2f6](https://github.com/isomorphisms/ai-ci/commit/3e31e2f6842aa68d6903f7dc0754fef2c2724b53) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/393/files)

## Other outstanding work

### [isomorphisms/ai-ci PR #243, “Test GPT-OSS command understanding with independent grading and Pythia comparisons”](https://github.com/isomorphisms/ai-ci/pull/243)

**Decide whether the completed 20B study is a separate deliverable.** The earlier study scored 155 of 216. The [current workflow](https://github.com/isomorphisms/ai-ci/actions/runs/37998314075/job/114049895185) exercised the grader and checked the interfaces without calling a model. It does not establish the 120B or Pythia comparisons. Keep those experiments open.

[52c8ae72](https://github.com/isomorphisms/ai-ci/commit/52c8ae726ed586aef7a614d7f20aa6db57a1ec63) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/243/files)

### [isomorphisms/ai-ci PR #289, “BC-P01-S01 — Witness the compiler and its actual descendants before admitting producer output”](https://github.com/isomorphisms/ai-ci/pull/289)

**The runtime is missing.** [Candidate qualification](https://github.com/isomorphisms/ai-ci/actions/runs/45097551466/job/137440637731) found no independent runtime and materials. [Deployment preflight](https://github.com/isomorphisms/ai-ci/actions/runs/45097551466/job/137440637555) found no deployed producer release. A package replay cannot establish which compiler and descendants actually ran. Resolve those prerequisites and the branch conflicts before promotion.

[bbe03c95](https://github.com/isomorphisms/ai-ci/commit/bbe03c95db700bedba7b26b2fe8dfe473d830c7d) into `ai-ci` · [Review changes](https://github.com/isomorphisms/ai-ci/pull/289/files)

## Backup test details

I ran the checked Ithon code from the [pinned frontend](https://github.com/dilapidated-shed/ithon/tree/d6e83969f82512e920fb17b44326cb54f31d015c) and the [reading-backup sources](https://github.com/isomorphisms/ai-ci/tree/0bbaa05a783fc49d3e51f5ff275178063251be6a/reading-backup). The 11 original archive cases and nine legacy cases passed. For each additional case I used the existing ZIP writer to regenerate the manifest and file digests. I passed the result through the unchanged standalone verifier and inserted the decoded position records into a fresh in-memory database using the [app’s table definition](https://github.com/bl4ckb4ll/remind-me-to-read/blob/15033b9188c7367d2cc0a627f6c0991af074fa23/app/src/main/java/org/isomorphisms/remindmetoread/BookStore.java#L58-L61).

| ReadEra records | Verifier | Host database |
| --- | --- | --- |
| One original row | Accepted | Inserted |
| Two different keys | Accepted | Inserted |
| One key, ratios 0.50 and 0.75 | Accepted | Duplicate key rejected |
| Two identical rows | Accepted | Duplicate key rejected |

Adding a duplicate **book** ID made the verifier reject the archive. The missed check concerns the ReadEra key. The [app’s restore loop](https://github.com/bl4ckb4ll/remind-me-to-read/blob/15033b9188c7367d2cc0a627f6c0991af074fa23/app/src/main/java/org/isomorphisms/remindmetoread/PortableBackup.java#L430-L460) inserts each row and throws on error. No phone restore was attempted.
