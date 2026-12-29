# [isomorphisms/ick PR #78, “IDK: Test left-aligned E5M3 storage as an isolated experiment”](https://github.com/isomorphisms/ick/pull/78)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · October 7 draft experiments

I matched three source digests to the [original receipt](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/qualification/e5m3-left/results/receipt.md) and independently recomputed 282 of 282 checksums and 23 of 23 median ratios. This checks the published data. I did not rerun the owned D compiler. The [left addition](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/library/icky/experimental/e5m3_left.d#L56-L64) calls the right-hand implementation used by the [pair tests](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/qualification/e5m3-left/acceptance.d#L52-L68). Those tests verify preservation. An error shared by the operator and its reference could survive.

The [input distribution](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/qualification/e5m3-left/benchmark.d#L39-L91) weakens the interpretation. Adding the smallest subnormal 32 times leaves 221 of 240 starting codes unchanged. An interior period of the product loop yields 28 zeros and 39 infinities. Arithmetic can still take time when the value stays put. The experiment needs a second distribution drawn from actual activations and weights.

**Sources and recorded checks**

[Head 7db582f53](https://github.com/isomorphisms/ick/commit/7db582f539d4be496e716616ac8ea6a6f6ed514a) · [idk dc61d6a60](https://github.com/isomorphisms/ick/commit/dc61d6a606be969824549f085ffbeda7842dbd68) · [11 files](https://github.com/isomorphisms/ick/pull/78/files) · [FP8 correction](https://github.com/isomorphisms/flexible-pipes/issues/83) · [separate nine-bit trial](https://github.com/isomorphisms/flexible-pipes/issues/65) · [green representations job](https://github.com/isomorphisms/ick/actions/runs/37570989875/job/112629333267) · [pending qualification request](https://github.com/isomorphisms/ick/pull/78#issuecomment-6548410404)

## 28 December · Recommendations after review

**Retain the nine-bit experiment and change the workload.**

The earlier model correctly kept this experiment isolated. It checked storage and rounding thoroughly. The addition path goes back through the right-aligned implementation. Timings include that conversion. Its synthetic cycle uses only positive codes 1 through 240, with one tiny increment repeated 32 times.

**Recommended change**

Keep both controls. Add signed operand traces from actual projection workloads. Time a whole dot product including load, widening, accumulation, requantization and store. Report terms lost to rounding and overflows. Use an independent arithmetic reference to distinguish shared numerical errors from layout changes.

**Test**

All 512 payloads must round-trip and malformed low bits must fail. Compare generated ARM and Thumb instructions, code sizes and paired timings at the same precision. Retain the default until the target comparison exists. Handwritten sequences and x86 medians cannot decide it.

**Sources and recorded checks**

[Arithmetic delegation](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/library/icky/experimental/e5m3_left.d#L55-L64) · [Pair tests](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/qualification/e5m3-left/acceptance.d#L52-L67) · [Kernel and inputs](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/qualification/e5m3-left/benchmark.d#L37-L89) · [ARM status](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/docs/e5m3-left-layout.md#L59-L94) · [sun/f03-e5m3-left-layout · 7db582f539d4](https://github.com/isomorphisms/ick/commit/7db582f539d4be496e716616ac8ea6a6f6ed514a) · [idk · dc61d6a606be](https://github.com/isomorphisms/ick/commit/dc61d6a606be969824549f085ffbeda7842dbd68) · [Compare pinned revisions](https://github.com/isomorphisms/ick/compare/dc61d6a606be969824549f085ffbeda7842dbd68...7db582f539d4be496e716616ac8ea6a6f6ed514a) · [DMD Icky D Unicode](https://github.com/isomorphisms/ick/actions/runs/37570989919) · [DMD compact representations](https://github.com/isomorphisms/ick/actions/runs/37570989875) · [IDK runtime and Phobos](https://github.com/isomorphisms/ick/actions/runs/37570989896) · [ICK pruned language gate](https://github.com/isomorphisms/ick/actions/runs/37570989898) · [Android ABI foundation](https://github.com/isomorphisms/ick/actions/runs/37570989939)

## 29 December · Review before restoration

**Keep the alternate layout. The ARM cost question remains open.**

**Why the earlier checks missed it**

The benchmark starts with a value that was already rounded. It measures one real shortcut while leaving the general conversion cost open.

**Restoration on this branch**

- Retain the matched host controls and ordinary layout.

- Add both signs and genuinely unaligned halves around ties, plus a complete dot product from observed operands. Check results independently.

- Qualify signed nine-bit lowering, inspect generated ARM and Thumb instructions and spills, then time both layouts on the intended target before considering a switch.

[benchmark.d](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/qualification/e5m3-left/benchmark.d) · [receipt.md](https://github.com/isomorphisms/ick/blob/7db582f539d4be496e716616ac8ea6a6f6ed514a/dmd/qualification/e5m3-left/results/receipt.md)

**Sources and recorded checks**

[#468 · evidence](https://github.com/isomorphisms/ai-ci/issues/468#issuecomment-8196767431) · [7db582f539d4be496e716616ac8ea6a6f6ed514a](https://github.com/isomorphisms/ick/commit/7db582f539d4be496e716616ac8ea6a6f6ed514a) · [dc61d6a606be969824549f085ffbeda7842dbd68](https://github.com/isomorphisms/ick/commit/dc61d6a606be969824549f085ffbeda7842dbd68) · [45a65d8b8c8928843b1bdaa1e737ce8b5ae814e0](https://github.com/isomorphisms/ick/commit/45a65d8b8c8928843b1bdaa1e737ce8b5ae814e0) · [1 draft-only commits · 2 destination-only commits](https://github.com/isomorphisms/ick/compare/dc61d6a606be969824549f085ffbeda7842dbd68...7db582f539d4be496e716616ac8ea6a6f6ed514a) · [11 files in the PR](https://github.com/isomorphisms/ick/pull/78/files) · [commit history](https://github.com/isomorphisms/ick/pull/78/commits) · [DMD Icky D Unicode](https://github.com/isomorphisms/ick/actions/runs/37570989919) · [DMD compact representations](https://github.com/isomorphisms/ick/actions/runs/37570989875) · [IDK runtime and Phobos](https://github.com/isomorphisms/ick/actions/runs/37570989896) · [ICK pruned language gate](https://github.com/isomorphisms/ick/actions/runs/37570989898) · [Android ABI foundation](https://github.com/isomorphisms/ick/actions/runs/37570989939)

## 29 December · Restoration and unresolved work

**The nine-bit experiment now checks complete dot products.**

**What changed**

Added signed, off-grid inputs and an independent 32-term product check using observed operands. The existing representation remains the default.

IDK 45a65d8 completed exhaustive checks and 155 matched benchmark pairs, with 1,488 signed off-grid cases per cycle. Omitting a term or truncating failed. These are host measurements. Deleting the odd-tie term failed with the expected assertion in all four head and integration checks, in both debug and optimized builds. The [new hosted test](https://github.com/isomorphisms/ick/actions/runs/52611810568) includes this case.

**What remains**

[Independent review and commit-linked results](https://github.com/isomorphisms/flexible-pipes/issues/65) are required. IDK rejects ARM and Thumb targets for this experiment. Instruction, spill and timing comparisons on those targets remain open.

**Sources and recorded checks**

[#468](https://github.com/isomorphisms/ai-ci/issues/468#issuecomment-8196767431) · [7db582f539](https://github.com/isomorphisms/ick/commit/7db582f539d4be496e716616ac8ea6a6f6ed514a) · [c41191dd8f](https://github.com/isomorphisms/ick/commit/c41191dd8f33670a0d33297266ec02aef889f3cf) · [Compare revisions](https://github.com/isomorphisms/ick/compare/7db582f539d4be496e716616ac8ea6a6f6ed514a...c41191dd8f33670a0d33297266ec02aef889f3cf) · [dc61d6a606](https://github.com/isomorphisms/ick/commit/dc61d6a606be969824549f085ffbeda7842dbd68) · [Android ABI foundation · 52611811423](https://github.com/isomorphisms/ick/actions/runs/52611811423) · [DMD baseline · 52611810815](https://github.com/isomorphisms/ick/actions/runs/52611810815) · [DMD Icky D Unicode · 52611810642](https://github.com/isomorphisms/ick/actions/runs/52611810642) · [ICK pruned language gate · 52611810846](https://github.com/isomorphisms/ick/actions/runs/52611810846) · [IDK runtime and Phobos · 52611810402](https://github.com/isomorphisms/ick/actions/runs/52611810402)
