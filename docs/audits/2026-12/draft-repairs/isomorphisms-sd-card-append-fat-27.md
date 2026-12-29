# [isomorphisms/sd-card-append-fat PR #27, “Draft FSKit AppendFAT on macOS internal APFS storage”](https://github.com/isomorphisms/sd-card-append-fat/pull/27)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**Keep the FSKit design. Resolve the ambiguous append before mounting**

**What the evidence shows**

There is a real Swift extension. The Mac build defines a flag that makes all bridge I/O return ENOTSUP. Linux exercised the storage bridge separately. I linked that exact bridge with the portable predecessor arena, which differs by one division glyph. The stock test passed. After A, an injected data-sync error on B left A visible and a retry succeeded. The same error at directory sync after rename left AB visible. Retrying at offset 1 returned ESPIPE. Swift reports zero bytes written on either error. The bridge closes the handle, so the earlier stale-handle example does not apply directly.

**Assessment**

The draft disclosed that mounting and recovery were pending. Its overflow test checks refusal before publication. That leaves an untested interval after the new length becomes visible and before directory sync succeeds. This host observation cannot establish APFS crash durability.

**Restoration order**

- Keep the FSKit extension and the shared arena. Give the arena a way to distinguish refusal before publication from uncertain completion afterward. Make the bridge reconcile that state before admitting a retry.

- Run both injected failures through the ICK build. Verify the result reported to the caller and exactly one B after recovery, plus concurrent appends, stale offsets and a full arena.

- Link the real ICK Darwin objects for arm64 and x86-64. With the owner’s participation, sign, enable and mount on disposable APFS storage. Check append, sync, reopen, path confinement and caching. No physical write has been attempted.

Hosted checks Both listed workflows passed. The SDK job tested a synthetic merge. It compiled an unsigned diagnostic bridge. The separate Linux job ran the ICK bridge tests.

**Sources and recorded checks**

[Evidence on ai-ci #469](https://github.com/isomorphisms/ai-ci/issues/469#issuecomment-8171408679) · [Extension writer](https://github.com/isomorphisms/sd-card-append-fat/blob/845b6e02edde11101a6d99927dd6475b21b83655/macos/fskit/AppendFATFSKitExtension/AppendFATVolume.swift#L237-L252) · [Bridge](https://github.com/isomorphisms/sd-card-append-fat/blob/845b6e02edde11101a6d99927dd6475b21b83655/macos/fskit/AppendFATFSKitExtension/AppendFATBridge.c#L71-L101) · [Publication order](https://github.com/isomorphisms/sd-card-append-fat/blob/845b6e02edde11101a6d99927dd6475b21b83655/lib/appendfat_arena.c#L275-L290) · [SDK build](https://github.com/isomorphisms/sd-card-append-fat/blob/845b6e02edde11101a6d99927dd6475b21b83655/.github/workflows/fskit-macos.yml) · [Acceptance notes](https://github.com/isomorphisms/sd-card-append-fat/blob/845b6e02edde11101a6d99927dd6475b21b83655/macos/fskit/README.md) · [Portable core](https://github.com/isomorphisms/sd-card-append-fat/blob/70481a5aa8cde3f15023aaa915f071cd90eb0596/lib/appendfat_arena.c) · [Related retry test](https://github.com/isomorphisms/ai-ci/issues/471) · [845b6e02edde11101a6d99927dd6475b21b83655](https://github.com/isomorphisms/sd-card-append-fat/commit/845b6e02edde11101a6d99927dd6475b21b83655) · [05a0cb7246c5a9f46abfbe92925812e7b607f454](https://github.com/isomorphisms/sd-card-append-fat/commit/05a0cb7246c5a9f46abfbe92925812e7b607f454) · [cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19](https://github.com/isomorphisms/sd-card-append-fat/commit/cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19) · [25 paths in the PR diff](https://github.com/isomorphisms/sd-card-append-fat/pull/27/files) · [Workflow routing contract](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/38663191826) · [FSKit macOS SDK compilation (diagnostic only)](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/38663191802)
