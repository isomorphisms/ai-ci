# [isomorphisms/sd-card-append-fat PR #26, “Extract reusable userspace arena and compile its division with ICK”](https://github.com/isomorphisms/sd-card-append-fat/pull/26)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · October 7 draft experiments

The extraction fits the request for a reusable app-private store. The owner exposes a library and a lower-level reservation operation for clients that keep their own journal. The historical sandbox evidence has a narrower scope than the current build. No device, root, mount or card operation was performed in this review.

A failed commit has two materially different outcomes. A failure before publication leaves the old length visible. A successful [rename followed by a failing directory sync](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/lib/appendfat_arena.c#L283-L290) can leave the new length visible while the [open handle](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/lib/appendfat_arena.c#L498-L539) remembers the old one.

- Commit A, so the visible length is one byte.

- Append B and let the length of two be renamed into place. Fail only the parent-directory sync.

- Discard uncommitted data. The handle rewinds to one. Append C there, skip commit and close.

- Reopening can read AC through the already published length. C never received a commit.

This is a source-level failure path. I prepared `owner_commit.c` with early and late failure controls. The qualified ICK compiler was unavailable here, so this test remains unexecuted. The risk concerns the owner’s sidecar. FastChat publishes through a different journal.

Before merging · Require reconciliation or reopening before another write after an ambiguous publication. Confirm by fault injection. Resolve the [matrix](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/.github/workflows/qemu-fat-matrix.yml#L40-L44) and [keep-size](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/.github/workflows/qemu-keep-size.yml#L50-L54) conflicts while keeping the pinned checkout, explicit head and compiler setup. Six runs were green, with eight jobs on the head and two on an older synthetic merge, including [workflow routing](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237468/job/113704979384). No current-base integration result follows from them.

**Sources and recorded checks**

[Head 05a0cb724](https://github.com/isomorphisms/sd-card-append-fat/commit/05a0cb7246c5a9f46abfbe92925812e7b607f454) · [sd-card-append-fat cc94b088f](https://github.com/isomorphisms/sd-card-append-fat/commit/cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19) · [29 files](https://github.com/isomorphisms/sd-card-append-fat/pull/26/files)

## 28 December · Recommendations after review

**Prevent writes after an ambiguous commit.**

The extraction correctly distinguishes the owner’s `.used` file from clients with their own journals. After a successful rename, a failed directory sync leaves the new length visible. The handle still has the old length. Discard rewinds it, letting a later uncommitted byte replace a published byte.

**Recommended change**

Return a distinct uncertain result once rename succeeded but directory sync failed. Block append and discard on that handle until it is reopened and reconciled. Preserve the simpler behavior for failures before publication. Keep the reservation primitive available to journal-owning clients.

**Test**

Commit A, append B, inject a sync failure, discard, append C without committing, close and reopen. The data-sync control should expose A. The late failure must never expose AC. Add this case to the full current ICK test job. The historical host reproduction below exercises the same commit functions.

**Sources and recorded checks**

[Rename and sync](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/lib/appendfat_arena.c#L275-L290) · [Commit and discard](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/lib/appendfat_arena.c#L518-L539) · [Prior source](https://github.com/isomorphisms/sd-card-append-fat/blob/70481a5aa8cde3f15023aaa915f071cd90eb0596/lib/appendfat_arena.c#L518-L539) · [Existing test](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/tests/appendfat-arena-library.c#L14-L46) · [Current host job](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/.github/workflows/appendfat-arena.yml#L31-L46) · [sun/reusable-userspace-arena · 05a0cb7246c5](https://github.com/isomorphisms/sd-card-append-fat/commit/05a0cb7246c5a9f46abfbe92925812e7b607f454) · [sd-card-append-fat · cc94b088ff8f](https://github.com/isomorphisms/sd-card-append-fat/commit/cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19) · [Compare pinned revisions](https://github.com/isomorphisms/sd-card-append-fat/compare/cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19...05a0cb7246c5a9f46abfbe92925812e7b607f454) · [appendfat userspace arena host test](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237503) · [userspace arena Android qualification](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237537) · [QEMU appendfat keep-size reservation](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237407) · [QEMU appendfat FAT matrix](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237426) · [appendfat_mv safety tests](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237461) · [Workflow routing contract](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237468)

## 29 December · Review before restoration

**A successful retry can leave two readers disagreeing.**

**Why the earlier checks missed it**

The no-op shortcut trusts an in-memory length after a rename has already changed what a new reader sees. FastChat uses a separate publication path.

**Restoration on this branch**

- Reconcile both QEMU checkout conflicts, preserving the pinned checkout and ICK step. Review 13 new divisions in the merged helper.

- Keep reserve_fd independent. After rename uncertainty, require reconciliation before discard, overwrite or successful retry.

- Repeat all barriers on qualified ICK and check both readers, then exercise the C67 sandbox without kernel changes.

[appendfat_arena.c](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/lib/appendfat_arena.c) · [qemu-fat-matrix.yml](https://github.com/isomorphisms/sd-card-append-fat/blob/05a0cb7246c5a9f46abfbe92925812e7b607f454/.github/workflows/qemu-fat-matrix.yml)

**Sources and recorded checks**

[#469](https://github.com/isomorphisms/ai-ci/issues/469) · [#471](https://github.com/isomorphisms/ai-ci/issues/471) · [05a0cb7246c5a9f46abfbe92925812e7b607f454](https://github.com/isomorphisms/sd-card-append-fat/commit/05a0cb7246c5a9f46abfbe92925812e7b607f454) · [cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19](https://github.com/isomorphisms/sd-card-append-fat/commit/cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19) · [5f2efc852c1730215582509b1d9aaaeb7d8045a1](https://github.com/isomorphisms/sd-card-append-fat/commit/5f2efc852c1730215582509b1d9aaaeb7d8045a1) · [19 draft-only commits · 45 destination-only commits](https://github.com/isomorphisms/sd-card-append-fat/compare/cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19...05a0cb7246c5a9f46abfbe92925812e7b607f454) · [29 files in the PR](https://github.com/isomorphisms/sd-card-append-fat/pull/26/files) · [commit history](https://github.com/isomorphisms/sd-card-append-fat/pull/26/commits) · [appendfat userspace arena host test](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237503) · [userspace arena Android qualification](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237537) · [QEMU appendfat keep-size reservation](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237407) · [QEMU appendfat FAT matrix](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237426) · [appendfat_mv safety tests](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237461) · [Workflow routing contract](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/37895237468)

## 29 December · Restoration and unresolved work

**A failed directory sync can no longer hide an overwrite.**

**What changed**

The userspace arena now keeps the uncertain cursor and prevents further reads or appends until retry republishes it. Preserved 45 destination commits and left kernel sources unchanged.

Injected faults at three sync points. Early faults left both readers at A. After a late fault, retry repeated all three syncs and both readers saw AB, even after discard. Six static-helper checks passed with host ICK 0473385f and the GCC 14 unwind archive. The [pinned host run](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52607814885) also passed. The [Ubuntu 26.04 VM](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52607814852/job/162789995208) stopped after the firmware banner. The four QEMU workflows now use [the earlier Ubuntu 24.04 runner series](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/41296093759), with tests and kernel unchanged. The runner change is a hypothesis until boot is verified.

**What remains**

The pinned compiler and filesystem runs are listed separately. The remaining physical test is confined to the C67 sandbox.

**Sources and recorded checks**

[#469](https://github.com/isomorphisms/ai-ci/issues/469) · [#471](https://github.com/isomorphisms/ai-ci/issues/471) · [05a0cb7246](https://github.com/isomorphisms/sd-card-append-fat/commit/05a0cb7246c5a9f46abfbe92925812e7b607f454) · [9b1ffe9af5](https://github.com/isomorphisms/sd-card-append-fat/commit/9b1ffe9af5f9c38521e6a37c936e70db02c3a337) · [Compare revisions](https://github.com/isomorphisms/sd-card-append-fat/compare/05a0cb7246c5a9f46abfbe92925812e7b607f454...9b1ffe9af5f9c38521e6a37c936e70db02c3a337) · [cc94b088ff](https://github.com/isomorphisms/sd-card-append-fat/commit/cc94b088ff8f961cccbc8076ad49f5d1c9ae8d19) · [QEMU appendfat FAT matrix · 52613257895](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52613257895) · [QEMU appendfat keep-size reservation · 52613255397](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52613255397) · [userspace arena Android qualification · 52613255301](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52613255301) · [appendfat userspace arena host test · 52613255314](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52613255314) · [QEMU appendfat automatic reserve-ahead · 52613255586](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52613255586) · [appendfat_mv safety tests · 52613255598](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52613255598) · [QEMU appendfat reserve-ahead measurement · 52613255413](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52613255413) · [Workflow routing contract · 52613255329](https://github.com/isomorphisms/sd-card-append-fat/actions/runs/52613255329)
