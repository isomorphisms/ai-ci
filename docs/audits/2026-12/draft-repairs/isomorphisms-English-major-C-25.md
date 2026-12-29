# [isomorphisms/English-major-C PR #25, “Compile and trace Task 12 identity creation on ARM Thumb”](https://github.com/isomorphisms/English-major-C/pull/25)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**Creation works in emulation. The trace misses a wrong pointer that gets overwritten**

**What the evidence shows**

The English frontend reproduced the 8,245-byte Thumb assembly exactly and all 11 Thumb frontend tests passed locally. Hosted logs confirm 18 emulated creation calls across the English and C versions, plus seven independent calls and five rejected variants. The independent check landed Dec 2 in Detroit. The original code stores the correct link. I added an earlier store of the object address. The real frontend emitted both. The isolated write callback accepted 0x804180 then 0x80419c at the sentinel and rejected an out-of-range control. I did not run this mutant on ARM.

**Assessment**

Checking permitted addresses and the ring at notification and return misses a transient store of the object’s name address where the embedded link belongs. The recorded PCs omit memory values.

**Restoration order**

- Retain the lookup and deletion dependencies, English compiler, dirty allocations and independent caller.

- Trace the address, width and value of each link write. Require one head.next store of object + 28 after initialization, and none on failure. Run the two-store mutant in the emulator.

- Recheck all three operations together with the independent caller. Distinguish these freestanding adapters from a pinned Linux kernel example.

Hosted checks All 18 associated runs succeeded. The Thumb and emulation jobs used the head. The proposed two-store case still needs a full run.

**Sources and recorded checks**

[New issue ai-ci #514](https://github.com/isomorphisms/ai-ci/issues/514) · [Task 12 scope](https://github.com/isomorphisms/English-major-C/issues/14) · [English insertion](https://github.com/isomorphisms/English-major-C/blob/4ea41e726a77650f7355a7f73081d33cd812460c/arm/thumb/identity-create/identity-create.english#L52-L61) · [Observer](https://github.com/isomorphisms/English-major-C/blob/4ea41e726a77650f7355a7f73081d33cd812460c/_/tests/identity-find/check_create.py#L107-L158) · [Hosted emulation](https://github.com/isomorphisms/English-major-C/actions/runs/45456018730/job/138665527750) · [Independent run](https://github.com/isomorphisms/ai-ci/actions/runs/45456411267/job/138666934261) · [Merged verifier](https://github.com/isomorphisms/ai-ci/commit/28b6d0919fea56b2590f9e2f93e443fdd1c2fcc6) · [4ea41e726a77650f7355a7f73081d33cd812460c](https://github.com/isomorphisms/English-major-C/commit/4ea41e726a77650f7355a7f73081d33cd812460c) · [5548fed6fa936b1f80d7a16bb9299acda6b05523](https://github.com/isomorphisms/English-major-C/commit/5548fed6fa936b1f80d7a16bb9299acda6b05523) · [425e6706e1b6150b5be344b4658551bfd3b9a823](https://github.com/isomorphisms/English-major-C/commit/425e6706e1b6150b5be344b4658551bfd3b9a823) · [11 paths in the PR diff](https://github.com/isomorphisms/English-major-C/pull/25/files) · [DEX catalogue source inventory](https://github.com/isomorphisms/English-major-C/actions/runs/45456018428) · [Verify R lm x86-64 English instruction ledgers](https://github.com/isomorphisms/English-major-C/actions/runs/45456018363) · [Check English Major C x86-64 source compiler](https://github.com/isomorphisms/English-major-C/actions/runs/45456018594) · [Verify extracted R lm native QR disassembly](https://github.com/isomorphisms/English-major-C/actions/runs/45456018776) · [Capture R QR actual ARMv7-A A32 instruction bytes](https://github.com/isomorphisms/English-major-C/actions/runs/45456019104) · [Verify linked ARMv7 hardfp QR evidence and numeric result](https://github.com/isomorphisms/English-major-C/actions/runs/45456018795) · [One-off Fortran archived-corpus accounting](https://github.com/isomorphisms/English-major-C/actions/runs/45456019099) · [Audit recorded x86 QR semantic defects independently](https://github.com/isomorphisms/English-major-C/actions/runs/45456018884) · [Check English-to-Thumb source translation](https://github.com/isomorphisms/English-major-C/actions/runs/45456018476) · [Verify ARM A32 QR instruction English source coverage](https://github.com/isomorphisms/English-major-C/actions/runs/45456018821) · [Verify archived R QR ARMv7-A A32 object bytes and assembly](https://github.com/isomorphisms/English-major-C/actions/runs/45456018754) · [Execute exact archived ARM QR softfp objects](https://github.com/isomorphisms/English-major-C/actions/runs/45456018422) · [Execute English QR callee initialization against original machine bytes](https://github.com/isomorphisms/English-major-C/actions/runs/45456018544) · [Execute English QR entry semantics against original machine bytes](https://github.com/isomorphisms/English-major-C/actions/runs/45456018918) · [Capture linked ARMv7 hardfp R QR harness and emulated numerical execution](https://github.com/isomorphisms/English-major-C/actions/runs/45456018289) · [English interpretation contrast tests and independent Idric](https://github.com/isomorphisms/English-major-C/actions/runs/45456018945) · [Idric typed ARM A32 source parser](https://github.com/isomorphisms/English-major-C/actions/runs/45456018500)
