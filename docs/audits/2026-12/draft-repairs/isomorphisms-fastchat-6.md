# [isomorphisms/fastchat PR #6, “FC-S1: disk-backed streaming functorial Icky C → Icky Lua comparison”](https://github.com/isomorphisms/fastchat/pull/6)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Recommendations after review

**Separate Retry from sending a new message.**

The Lua policy correctly retries the old request. In this draft, the warning explaining that choice is drawn only when the reader returns no text. With a partial reply visible the button can say Send while invoking Retry. The integrated version already labels this action Retry.

**Recommended change**

Carry the explicit label into the comparison. Keep a new draft intact while the user decides about the prior request. Track whether a response has started separately from whether a cancellation is pending. Apply the same rules during replay and live delivery.

**Test**

Show a prefix, lose the connection, type a new message, then restart or retry. Require exactly one explicit retry of the old prompt with a fresh attempt ID. Preserve the new text. Reject late events from the old attempt. The cancellation cases below must agree before and after restart.

**Sources and recorded checks**

[Draft label](https://github.com/isomorphisms/fastchat/blob/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8/android/native_activity.c#L198-L217) · [Dispatch](https://github.com/isomorphisms/fastchat/blob/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8/android/native_activity.c#L310-L333) · [Lua policy](https://github.com/isomorphisms/fastchat/blob/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8/policy/composition.lua#L12-L27) · [Integrated label](https://github.com/isomorphisms/fastchat/blob/442e8135c018ee003021f1c3f681686c80be9fd0/android/native_activity.c#L236-L242) · [sun/disk-streaming-icky-c-lua · fbcd533b6470](https://github.com/isomorphisms/fastchat/commit/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8) · [fastchat · 442e8135c018](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [Compare pinned revisions](https://github.com/isomorphisms/fastchat/compare/442e8135c018ee003021f1c3f681686c80be9fd0...fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8) · [FastChat Icky core](https://github.com/isomorphisms/fastchat/actions/runs/37894657975) · [FastChat A1 APK producer](https://github.com/isomorphisms/fastchat/actions/runs/37894657865)

## 29 December · Review before restoration

**The live prefix works. Send can silently retry an earlier prompt.**

**Why the earlier checks missed it**

The storage and retry tests treated delivery uncertainty separately from what the user sees on the button.

**Restoration on this branch**

- Separate Retry from Send and preserve B while retrying A.

- Check the outbound prompt before and after restart, stale data, both Stop orders and replayed prefix ownership.

- Match disk-first inputs and measure the first readable prefix, first posted text and input lag on the A1.

[native_activity.c](https://github.com/isomorphisms/fastchat/blob/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8/android/native_activity.c) · [composition.lua](https://github.com/isomorphisms/fastchat/blob/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8/policy/composition.lua)

**Sources and recorded checks**

[#487](https://github.com/isomorphisms/ai-ci/issues/487) · [#519 · new](https://github.com/isomorphisms/ai-ci/issues/519) · [#461](https://github.com/isomorphisms/ai-ci/issues/461) · [#490 · evidence](https://github.com/isomorphisms/ai-ci/issues/490#issuecomment-8196790299) · [fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8](https://github.com/isomorphisms/fastchat/commit/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8) · [442e8135c018ee003021f1c3f681686c80be9fd0](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [b49f0f7083d2d034ba76b910a43592d6d07bd18b](https://github.com/isomorphisms/fastchat/commit/b49f0f7083d2d034ba76b910a43592d6d07bd18b) · [4 draft-only commits · 43 destination-only commits](https://github.com/isomorphisms/fastchat/compare/442e8135c018ee003021f1c3f681686c80be9fd0...fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8) · [102 files in the PR](https://github.com/isomorphisms/fastchat/pull/6/files) · [commit history](https://github.com/isomorphisms/fastchat/pull/6/commits) · [FastChat Icky core](https://github.com/isomorphisms/fastchat/actions/runs/37894657975) · [FastChat A1 APK producer](https://github.com/isomorphisms/fastchat/actions/runs/37894657865)

## 29 December · Restoration and unresolved work

**Streaming replay preserves the next message while Retry is pending.**

**What changed**

A recovered, interrupted reply has its own Retry decision. Typing the next message no longer spends that decision or replaces the pending text. Failed replay clears partial output.

The C and modified Lua paths passed 15 corpus cases and an 8 MiB replay. The streaming branch passed its valid control and all eight refusal cases without changing the journal. In six balanced runs, the median first stored read came at 28.9 ms and the final drain at 5.86 seconds.

**What remains**

The branch conflicts with the newer app. Measure first readable prefix, first displayed text and input delay on the same A1 as the disk-first control.

The newer integrated reader still accepted three histories refused by the experiments. I recorded [the three cases](https://github.com/isomorphisms/ai-ci/issues/519#issuecomment-8199294863) and left the separate application unchanged.

**Sources and recorded checks**

[#487](https://github.com/isomorphisms/ai-ci/issues/487) · [#461](https://github.com/isomorphisms/ai-ci/issues/461) · [#490](https://github.com/isomorphisms/ai-ci/issues/490#issuecomment-8196790299) · [fbcd533b64](https://github.com/isomorphisms/fastchat/commit/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8) · [280103c8af](https://github.com/isomorphisms/fastchat/commit/280103c8aff5dc11b711c60fdab67d47ea5737f7) · [Compare revisions](https://github.com/isomorphisms/fastchat/compare/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8...280103c8aff5dc11b711c60fdab67d47ea5737f7) · [442e8135c0](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [FastChat Icky core · 52608095305](https://github.com/isomorphisms/fastchat/actions/runs/52608095305) · [FastChat A1 APK producer · 52608095347](https://github.com/isomorphisms/fastchat/actions/runs/52608095347)
