# [isomorphisms/fastchat PR #10, “Stack reusable response arena under disk-streaming FastChat”](https://github.com/isomorphisms/fastchat/pull/10)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · October 7 draft experiments

The model preserved the streaming architecture and reused reserved space. The October 7 comparison required durable prefixes, a bounded sink, truthful write counts and equivalent recovery after restart. This change inherited its journal logic. Preserving it also preserved two errors. A separate integration, [isomorphisms/fastchat PR #11, “FC-U1: converge the native arena, typed lifecycle and HTTP/2 candidate”](https://github.com/isomorphisms/fastchat/pull/11), already brought the arena into the [current destination line](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0).

I used the original [draft executable](https://github.com/isomorphisms/fastchat/actions/runs/37894699124/artifacts/11604257027) and [integrated executable](https://github.com/isomorphisms/fastchat/actions/runs/37906411866/artifacts/11605892935) with independent copies of their own 8 MiB benchmark stores. The integrated journal source matches the current branch byte for byte. Both executables behaved identically on these cases.

Both the [draft](https://github.com/isomorphisms/fastchat/blob/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e/src/conversation.c#L247-L282) and [integrated reader](https://github.com/isomorphisms/fastchat/blob/442e8135c018ee003021f1c3f681686c80be9fd0/src/conversation.c#L309-L345) stop when remaining bytes fall short of the claimed length. They then truncate before checking whether this complete header could be valid. The second test kept response bytes intact. With the old checksum the invalid START was rejected. Recomputing it exposed a missing [event-order constraint](https://github.com/isomorphisms/fastchat/blob/442e8135c018ee003021f1c3f681686c80be9fd0/src/conversation.c#L264-L307).

The draft reported 2,563 writes. Linux process counters implied about 2,691 after one estimated stdout write, with exactly 8 MiB of extra write traffic. The integrated build reported 2,564 writes and 128 allocations, matching that host check. Process accounting tells us nothing about physical flash wear.

Before integration · Fix the shared reader on the current line. A contradictory full header should survive unchanged for diagnosis. Only eligible events may advance response length. Retain the genuine torn-tail test. Compare remaining branch differences before considering another merge into the old streaming stack.

**Sources and recorded checks**

[Head 1b8d9836b](https://github.com/isomorphisms/fastchat/commit/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e) · [sun/disk-streaming-icky-c-lua fbcd533b6](https://github.com/isomorphisms/fastchat/commit/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8) · [12 files](https://github.com/isomorphisms/fastchat/pull/10/files)

## 28 December · Recommendations after review

**Protect existing history before another integration.**

Tail reuse works and an arena already sits in the integrated app. This draft and the integrated application declare the same package and signer with version codes 3 and 4. Both say FC02, but they encode the initial attempt differently. The newer reader explicitly rejects the older format. It also treats certain contradictory full headers as torn tails and rewrites history.

**Recommended change**

Fix the integrated reader first. Validate the complete fixed header before truncating anything. Restrict which events may advance the stored extent. Use a distinct format identifier for incompatible layouts. For an upgrade, preserve the old history during conversion. Give independent experiments separate install identities.

**Test**

Open a copy of a v3 history under v4 without clearing data. Preserve or recover the previous text and terminal state. A valid torn final record can become uncertain. A full 64-byte completion claiming 65 bytes with zero payload must fail unchanged. Reject a START that already carries response bytes.

**Sources and recorded checks**

[Draft writer](https://github.com/isomorphisms/fastchat/blob/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e/src/conversation.c#L341-L355) · [Draft package](https://github.com/isomorphisms/fastchat/blob/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e/.github/workflows/a1-native.yml#L14-L23) · [Integrated package](https://github.com/isomorphisms/fastchat/blob/442e8135c018ee003021f1c3f681686c80be9fd0/.github/workflows/a1-native.yml#L14-L23) · [Integrated reader](https://github.com/isomorphisms/fastchat/blob/442e8135c018ee003021f1c3f681686c80be9fd0/src/conversation.c#L264-L345) · [Known incompatibility](https://github.com/isomorphisms/fastchat/blob/442e8135c018ee003021f1c3f681686c80be9fd0/notes/native-candidate.md#L55-L65) · [sun/disk-streaming-arena · 1b8d9836b695](https://github.com/isomorphisms/fastchat/commit/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e) · [sun/disk-streaming-icky-c-lua · fbcd533b6470](https://github.com/isomorphisms/fastchat/commit/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8) · [Compare pinned revisions](https://github.com/isomorphisms/fastchat/compare/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8...1b8d9836b695c2bc5404581f588e3ac1ce8fce7e) · [FastChat A1 arena APK producer](https://github.com/isomorphisms/fastchat/actions/runs/37894698908) · [FastChat Icky core](https://github.com/isomorphisms/fastchat/actions/runs/37894699124)

## 29 December · Review before restoration

**The arena reuses space. Its benchmark omits reservation traffic.**

**Why the earlier checks missed it**

The host measurement omits work below the payload counter. The later integrated build accounts for allocation and fallback separately.

**Restoration on this branch**

- Keep tail reuse and the FC02 format boundary. Require monotonic, explicit prefix commits and reject contradictory histories without rewriting them.

- Reconcile reservation, payload and journal writes with process totals across reopen and failures.

- Run short, interrupted and long responses in the C67 sandbox and the separate A1 app. Separate app writes from physical flash wear.

[conversation.c](https://github.com/isomorphisms/fastchat/blob/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e/src/conversation.c) · [conversation.c](https://github.com/isomorphisms/fastchat/blob/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e/tests/conversation.c)

**Sources and recorded checks**

[#519 · new](https://github.com/isomorphisms/ai-ci/issues/519) · [#463 · evidence](https://github.com/isomorphisms/ai-ci/issues/463#issuecomment-8196929734) · [#460](https://github.com/isomorphisms/ai-ci/issues/460) · [#461](https://github.com/isomorphisms/ai-ci/issues/461) · [1b8d9836b695c2bc5404581f588e3ac1ce8fce7e](https://github.com/isomorphisms/fastchat/commit/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e) · [fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8](https://github.com/isomorphisms/fastchat/commit/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8) · [18 draft-only commits · 0 destination-only commits](https://github.com/isomorphisms/fastchat/compare/fbcd533b64704c8d1c846a63cb4488bf4fd2b3f8...1b8d9836b695c2bc5404581f588e3ac1ce8fce7e) · [12 files in the PR](https://github.com/isomorphisms/fastchat/pull/10/files) · [commit history](https://github.com/isomorphisms/fastchat/pull/10/commits) · [FastChat A1 arena APK producer](https://github.com/isomorphisms/fastchat/actions/runs/37894698908) · [FastChat Icky core](https://github.com/isomorphisms/fastchat/actions/runs/37894699124)

## 29 December · Restoration and unresolved work

**The response arena doubled the bytes written in this test.**

**What changed**

Kept the streaming replay fix in the stacked experimental branch. Measured reservation writes separately from response appends.

For the same 8 MiB response, the baseline made 2,563 writes totaling 8,421,577 bytes. The arena made 2,691 totaling 16,810,185 bytes. That is 128 extra writes and exactly 8,388,608 extra bytes. All eight replay refusals passed.

**What remains**

These are process writes. Physical flash wear remains unknown. Repeat short, interrupted and long responses in the C67 sandbox and test the A1 app separately.

The newer integrated reader still accepted three histories refused by the experiments. I recorded [the three cases](https://github.com/isomorphisms/ai-ci/issues/519#issuecomment-8199294863) and left the separate application unchanged.

**Sources and recorded checks**

[#463](https://github.com/isomorphisms/ai-ci/issues/463#issuecomment-8196929734) · [#460](https://github.com/isomorphisms/ai-ci/issues/460) · [#461](https://github.com/isomorphisms/ai-ci/issues/461) · [1b8d9836b6](https://github.com/isomorphisms/fastchat/commit/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e) · [c7c20c9a20](https://github.com/isomorphisms/fastchat/commit/c7c20c9a20157d4e064879e923f4158aa0b8bed8) · [Compare revisions](https://github.com/isomorphisms/fastchat/compare/1b8d9836b695c2bc5404581f588e3ac1ce8fce7e...c7c20c9a20157d4e064879e923f4158aa0b8bed8) · [280103c8af](https://github.com/isomorphisms/fastchat/commit/280103c8aff5dc11b711c60fdab67d47ea5737f7) · [FastChat Icky core · 52608123223](https://github.com/isomorphisms/fastchat/actions/runs/52608123223) · [FastChat A1 arena APK producer · 52608123199](https://github.com/isomorphisms/fastchat/actions/runs/52608123199)
