# [isomorphisms/fastchat PR #5, “FC-D1: disk-first functorial Icky C → Icky Lua comparison”](https://github.com/isomorphisms/fastchat/pull/5)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Recommendations after review

**Measure the same work in every version.**

The model preserved the experiments and their separate histories. Both native benchmark files are identical, yet the CPU interval includes streaming reads and checksums and stops before the disk-first and RAM drain. The clock starts after submission. A successful read is earlier than a posted frame.

**Recommended change**

Keep the storage timings. Add a common interval from Send to the last posted frame, reporting CPU, first readable window, first posted text, final drain, memory and writes separately. Reuse the same input and chunk times across all three. Include short ordinary exchanges as well as 8 MiB.

**Test**

Delay a draw without delaying a read. Only the display latency should move. Disk-first must show no answer before durable completion. All versions must agree on final bytes and the two persistent versions on replay. A1 performance remains open.

**Sources and recorded checks**

[Benchmark interval](https://github.com/isomorphisms/fastchat/blob/5b6ad7069d0b9c5de2c477e25892ed098bf87e96/tests/conversation.c#L409-L458) · [Admission rule](https://github.com/isomorphisms/fastchat/blob/5b6ad7069d0b9c5de2c477e25892ed098bf87e96/src/conversation.c#L123-L149) · [Response contract](https://github.com/isomorphisms/fastchat/blob/5b6ad7069d0b9c5de2c477e25892ed098bf87e96/notes/disk-store-contract.md#L49-L56) · [sun/disk-first-icky-c-lua · 5b6ad7069d0b](https://github.com/isomorphisms/fastchat/commit/5b6ad7069d0b9c5de2c477e25892ed098bf87e96) · [fastchat · 442e8135c018](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [Compare pinned revisions](https://github.com/isomorphisms/fastchat/compare/442e8135c018ee003021f1c3f681686c80be9fd0...5b6ad7069d0b9c5de2c477e25892ed098bf87e96) · [FastChat A1 APK producer](https://github.com/isomorphisms/fastchat/actions/runs/37893178523) · [FastChat Icky core](https://github.com/isomorphisms/fastchat/actions/runs/37893178518)

## 29 December · Review before restoration

**Keep the disk-first control. Replay accepts impossible submissions.**

**Why the earlier checks missed it**

Checksums establish internal consistency. The reader still needs to enforce what a valid send could actually have written.

**Restoration on this branch**

- Preserve the C checkpoint, Lua policy and RAM control.

- Share prompt and event validation with replay, retain the original bytes on refusal and test interruption before sync.

- Compare Send through final drain and first text posted on the same A1, with matched chunks and separate idle measurements.

[conversation.c](https://github.com/isomorphisms/fastchat/blob/5b6ad7069d0b9c5de2c477e25892ed098bf87e96/src/conversation.c) · [conversation.c](https://github.com/isomorphisms/fastchat/blob/5b6ad7069d0b9c5de2c477e25892ed098bf87e96/tests/conversation.c)

**Sources and recorded checks**

[#519 · new](https://github.com/isomorphisms/ai-ci/issues/519) · [#460](https://github.com/isomorphisms/ai-ci/issues/460) · [#461](https://github.com/isomorphisms/ai-ci/issues/461) · [#490 · evidence](https://github.com/isomorphisms/ai-ci/issues/490#issuecomment-8196790299) · [#517](https://github.com/isomorphisms/ai-ci/issues/517) · [5b6ad7069d0b9c5de2c477e25892ed098bf87e96](https://github.com/isomorphisms/fastchat/commit/5b6ad7069d0b9c5de2c477e25892ed098bf87e96) · [442e8135c018ee003021f1c3f681686c80be9fd0](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [b49f0f7083d2d034ba76b910a43592d6d07bd18b](https://github.com/isomorphisms/fastchat/commit/b49f0f7083d2d034ba76b910a43592d6d07bd18b) · [23 draft-only commits · 61 destination-only commits](https://github.com/isomorphisms/fastchat/compare/442e8135c018ee003021f1c3f681686c80be9fd0...5b6ad7069d0b9c5de2c477e25892ed098bf87e96) · [100 files in the PR](https://github.com/isomorphisms/fastchat/pull/5/files) · [commit history](https://github.com/isomorphisms/fastchat/pull/5/commits) · [FastChat A1 APK producer](https://github.com/isomorphisms/fastchat/actions/runs/37893178523) · [FastChat Icky core](https://github.com/isomorphisms/fastchat/actions/runs/37893178518)

## 29 December · Restoration and unresolved work

**Disk-first replay clears tentative text after a refusal.**

**What changed**

The renderer admits an answer after completion. Reopening a refused history leaves no tentative answer or journal changes. A lost first response and the next typed message stay distinct.

The original Icky C and modified Lua comparison ran with 15 corpus cases and a fresh 8 MiB replay. Three valid controls and 24 refusals across the three storage experiments passed. In six balanced runs, the median first stored read came at 5.39 seconds and the final drain at 5.59 seconds.

**What remains**

The historical baseline conflicts with the newer application. Preserve the independent control and measure final drain and first posted text on the A1.

The newer integrated reader still accepted three histories refused by the experiments. I recorded [the three cases](https://github.com/isomorphisms/ai-ci/issues/519#issuecomment-8199294863) and left the separate application unchanged.

**Sources and recorded checks**

[#460](https://github.com/isomorphisms/ai-ci/issues/460) · [#461](https://github.com/isomorphisms/ai-ci/issues/461) · [#490](https://github.com/isomorphisms/ai-ci/issues/490#issuecomment-8196790299) · [#517](https://github.com/isomorphisms/ai-ci/issues/517) · [5b6ad7069d](https://github.com/isomorphisms/fastchat/commit/5b6ad7069d0b9c5de2c477e25892ed098bf87e96) · [2def717f02](https://github.com/isomorphisms/fastchat/commit/2def717f02bb1f8a9a50dfd8974425a4a5badef4) · [Compare revisions](https://github.com/isomorphisms/fastchat/compare/5b6ad7069d0b9c5de2c477e25892ed098bf87e96...2def717f02bb1f8a9a50dfd8974425a4a5badef4) · [442e8135c0](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [FastChat A1 APK producer · 52608136621](https://github.com/isomorphisms/fastchat/actions/runs/52608136621) · [FastChat Icky core · 52608136655](https://github.com/isomorphisms/fastchat/actions/runs/52608136655)
