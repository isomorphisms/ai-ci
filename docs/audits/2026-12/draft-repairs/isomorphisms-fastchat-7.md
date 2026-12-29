# [isomorphisms/fastchat PR #7, “Add Compose Material 3 disk-first comparison baseline”](https://github.com/isomorphisms/fastchat/pull/7)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Recommendations after review

**Keep the requested baseline and give it the same failures.**

The baseline has real storage and controller tests. Its deterministic app returns uncertainty for every `/uncertain` retry because the prompt stays unchanged. Native `:lost` fails just the first attempt. The Compose fixture also waits 80 ms per event and native uses 120 ms ticks. Those differences would affect any measurement of renderer cost.

**Recommended change**

Feed an identical recorded sequence and schedule to each release app for the renderer comparison. Keep each version’s normal behavior as a separate whole-app comparison. Handle failed queue submissions explicitly. Stop and Retry currently discard the result of `trySend`.

**Test**

Stall storage, fill the 64-command queue and press Stop. Accept the action exactly once or show refusal. Exercise loss followed by a successful manual retry. On A1 measure composer readiness, first frame, memory and idle activity with one and two active instances.

**Sources and recorded checks**

[Fixture](https://github.com/isomorphisms/fastchat/blob/c5fc80ea3350186b4af4960de1fb236acdc6b854/android-material3/core/src/main/kotlin/org/isomorphisms/fastchat/core/Fixtures.kt#L6-L21) · [Retry identity](https://github.com/isomorphisms/fastchat/blob/c5fc80ea3350186b4af4960de1fb236acdc6b854/android-material3/core/src/main/kotlin/org/isomorphisms/fastchat/core/Engine.kt#L36-L55) · [Event pacing](https://github.com/isomorphisms/fastchat/blob/c5fc80ea3350186b4af4960de1fb236acdc6b854/android-material3/app/src/main/kotlin/org/isomorphisms/fastchat/material3/Transport.kt#L13-L16) · [Controller](https://github.com/isomorphisms/fastchat/blob/c5fc80ea3350186b4af4960de1fb236acdc6b854/android-material3/app/src/main/kotlin/org/isomorphisms/fastchat/material3/ChatController.kt#L99-L106) · [Native timer](https://github.com/isomorphisms/fastchat/blob/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8/android/native_activity.c#L495-L501) · [sun/android-material3 · c5fc80ea3350](https://github.com/isomorphisms/fastchat/commit/c5fc80ea3350186b4af4960de1fb236acdc6b854) · [fastchat · 442e8135c018](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [Compare pinned revisions](https://github.com/isomorphisms/fastchat/compare/442e8135c018ee003021f1c3f681686c80be9fd0...c5fc80ea3350186b4af4960de1fb236acdc6b854) · [FastChat Material 3 comparison](https://github.com/isomorphisms/fastchat/actions/runs/37566526531)

## 29 December · Review before restoration

**Keep the Compose comparison. The two-chat test cannot detect a swapped reply.**

**Why the earlier checks missed it**

The fixed reply is useful for timing two renderers. Reusing it for routing makes the recipient impossible to identify by content.

**Restoration on this branch**

- Keep the fixed 144-byte rendering control.

- Add distinct responses for two simultaneously active chats with overlapping IDs. Verify exact text per pane, independent Stop, scrolling and restart.

- Check the latest native rebuild independently, then compare one chat, Mirror and Two chats on one A1 for input, memory, frames and heat.

Head changed during review. The original [bfdf286002](https://github.com/isomorphisms/fastchat/commit/bfdf2860029bebb152bb1be2a7aa0f5b2e785e8b) had a [successful Compose run](https://github.com/isomorphisms/fastchat/actions/runs/52591297264) and a [failed native digest check](https://github.com/isomorphisms/fastchat/actions/runs/52591297297/job/162733233914). The next commit [e9d2e12824](https://github.com/isomorphisms/fastchat/commit/e9d2e12824ae925f5027ef79c5b0e13c25e6dcce) changed only the Grease action. The workflow links below are for the later revision. The Material 3 and Idriç jobs passed. The A1, Icky and HTTP/2 jobs were still building their C producers at the last check.

[ApplicationTest.kt](https://github.com/isomorphisms/fastchat/blob/bfdf2860029bebb152bb1be2a7aa0f5b2e785e8b/android-material3/app/src/androidTest/kotlin/org/isomorphisms/fastchat/material3/ApplicationTest.kt) · [Fixtures.kt](https://github.com/isomorphisms/fastchat/blob/bfdf2860029bebb152bb1be2a7aa0f5b2e785e8b/android-material3/core/src/main/kotlin/org/isomorphisms/fastchat/core/Fixtures.kt)

**Sources and recorded checks**

[#462 · evidence](https://github.com/isomorphisms/ai-ci/issues/462#issuecomment-8196789823) · [#490 · evidence](https://github.com/isomorphisms/ai-ci/issues/490#issuecomment-8196790299) · [#515](https://github.com/isomorphisms/ai-ci/issues/515) · [#516](https://github.com/isomorphisms/ai-ci/issues/516) · [#517](https://github.com/isomorphisms/ai-ci/issues/517) · [442e8135c018ee003021f1c3f681686c80be9fd0](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [10 draft-only commits · 0 destination-only commits](https://github.com/isomorphisms/fastchat/compare/442e8135c018ee003021f1c3f681686c80be9fd0...bfdf2860029bebb152bb1be2a7aa0f5b2e785e8b) · [60 files in the PR](https://github.com/isomorphisms/fastchat/pull/7/files) · [commit history](https://github.com/isomorphisms/fastchat/pull/7/commits) · [FastChat HTTP2 candidate qualification](https://github.com/isomorphisms/fastchat/actions/runs/52592713204) · [FastChat Icky core](https://github.com/isomorphisms/fastchat/actions/runs/52592712761) · [FastChat A1 convergence candidate](https://github.com/isomorphisms/fastchat/actions/runs/52592712622) · [Idriç conversation core](https://github.com/isomorphisms/fastchat/actions/runs/52592712605) · [FastChat Material 3 comparison](https://github.com/isomorphisms/fastchat/actions/runs/52592712575)

## 29 December · Restoration and unresolved work

**Material 3 now repeats the refused-message test three times.**

**What changed**

Two chats now receive distinct simultaneous replies. Stop must affect only the selected chat, including after restart. I also moved UI collection and send acknowledgment onto the main thread. Storage and transport remain on the IO worker.

Two emulator jobs on 674901ff disagreed. [One passed 12 tests and two restart checks](https://github.com/isomorphisms/fastchat/actions/runs/52609391741/job/162795402098). The [other failed during layout](https://github.com/isomorphisms/fastchat/actions/runs/52609385120/job/162795377484) as an IO worker published state. That stack trace suggested a scheduling problem. The new revision must pass three successive refusal, edit and send cycles without changing the controller.

**What remains**

Verify the revised emulator test. Then compare one chat, Mirror and Two chats on an A1. Measure input latency, frames, memory and heat.

**Sources and recorded checks**

[#462](https://github.com/isomorphisms/ai-ci/issues/462#issuecomment-8196789823) · [#490](https://github.com/isomorphisms/ai-ci/issues/490#issuecomment-8196790299) · [#515](https://github.com/isomorphisms/ai-ci/issues/515) · [#516](https://github.com/isomorphisms/ai-ci/issues/516) · [#517](https://github.com/isomorphisms/ai-ci/issues/517) · [bfdf286002](https://github.com/isomorphisms/fastchat/commit/bfdf2860029bebb152bb1be2a7aa0f5b2e785e8b) · [416775d6a7](https://github.com/isomorphisms/fastchat/commit/416775d6a717211c091c566ceae32426e086127a) · [Compare revisions](https://github.com/isomorphisms/fastchat/compare/bfdf2860029bebb152bb1be2a7aa0f5b2e785e8b...416775d6a717211c091c566ceae32426e086127a) · [442e8135c0](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [Idriç conversation core · 52613561627](https://github.com/isomorphisms/fastchat/actions/runs/52613561627) · [FastChat Material 3 comparison · 52613561748](https://github.com/isomorphisms/fastchat/actions/runs/52613561748) · [FastChat HTTP2 candidate qualification · 52613571571](https://github.com/isomorphisms/fastchat/actions/runs/52613571571) · [FastChat Material 3 comparison · 52613572004](https://github.com/isomorphisms/fastchat/actions/runs/52613572004) · [Idriç conversation core · 52613571154](https://github.com/isomorphisms/fastchat/actions/runs/52613571154) · [FastChat Icky core · 52613571344](https://github.com/isomorphisms/fastchat/actions/runs/52613571344) · [FastChat A1 convergence candidate · 52613571213](https://github.com/isomorphisms/fastchat/actions/runs/52613571213)
