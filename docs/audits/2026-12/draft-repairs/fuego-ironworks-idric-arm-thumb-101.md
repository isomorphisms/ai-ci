# [fuego-ironworks/idric-arm-thumb PR #101, “Keep signed FP8 distinct from Ootomo storage on native ARM/Thumb”](https://github.com/fuego-ironworks/idric-arm-thumb/pull/101)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Recommendations after review

**Close the gap between an Idriç value and an ARM byte.**

The old tests could pass when ordinary addition became subtraction. The repair exercises those operators and deserves to stay. Its inputs are bytes. The pinned Prelude still exposes `MkE4M3` over an unrestricted Float, so the source can construct values no byte can represent. The maintained Prelude package omits this module.

**Recommended change**

Put checked construction and rounded arithmetic in maintained Idriç. Keep a byte payload or hide the unrestricted constructor. Have the backend consume that definition, then run the same ordinary source expression through the source evaluator and ARM. Retain the old compiler pin as a comparison.

**Test**

Check the midpoint below and its negative. A raw public constructor must be unavailable or enforce rounding. Repeat for E5M2 with 9/8 and 1/8. Keep the operator mutation and the separate unsigned refusal tests.

**Sources and recorded checks**

[Compiler pin](https://github.com/fuego-ironworks/idric-arm-thumb/blob/1b32f38c7239cf95ce87148e6e5a42768ec93ae6/.github/workflows/verify.yml#L22-L27) · [Pinned constructor](https://github.com/isomorphisms/Idric/blob/ad674be3e2f0eade5cd007c419a0f0c048548d6a/libs/prelude/Prelude/LowPrecision.idr#L241-L268) · [Rounding rule](https://github.com/isomorphisms/Idric/blob/ad674be3e2f0eade5cd007c419a0f0c048548d6a/libs/prelude/Prelude/LowPrecision.idr#L56-L67) · [Maintained Prelude](https://github.com/isomorphisms/Idric/blob/e9262d6d39fe7ffe3171781d8c34afd52e9a7817/_/libs/prelude/prelude.ipkg#L6-L19) · [ABI classifier](https://github.com/fuego-ironworks/idric-arm-thumb/blob/1b32f38c7239cf95ce87148e6e5a42768ec93ae6/src/Backend/ARMThumb/Codegen.idr#L54-L78) · [Arithmetic regression](https://github.com/fuego-ironworks/idric-arm-thumb/blob/1b32f38c7239cf95ce87148e6e5a42768ec93ae6/Makefile#L240-L254) · [integration/canonical-low-precision-types · 1b32f38c7239](https://github.com/fuego-ironworks/idric-arm-thumb/commit/1b32f38c7239cf95ce87148e6e5a42768ec93ae6) · [feature/fp8-e4m3-e5m2 · b906d9a1e06f](https://github.com/fuego-ironworks/idric-arm-thumb/commit/b906d9a1e06f0155d9f273acf70ba9eaeb3d9fa3) · [Compare pinned revisions](https://github.com/fuego-ironworks/idric-arm-thumb/compare/b906d9a1e06f0155d9f273acf70ba9eaeb3d9fa3...1b32f38c7239cf95ce87148e6e5a42768ec93ae6) · [ARMv7 speaker tone oracle](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282690934) · [ARMv7 GPIO device-action oracles](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282691097) · [Full-system ARMv7 red screen](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282691041) · [verify](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282690938) · [Full-system ARMv7 speaker tone](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282690970)

## 29 December · Review before restoration

**The ARM byte arithmetic is credible. Source construction remains unchecked.**

**Why the earlier checks missed it**

Starting from bytes rules out the very off-grid input a source client can still supply.

**Restoration on this branch**

- Keep ordinary-operator mutations, conversion tables and Ootomo refusal tests.

- Restore the maintained Float32 and FP8 definitions with a checked constructor or byte payload.

- Compare construction, arithmetic and export for both signs in source and ARM, including 9/8 plus −1 in E5M2. Require the intended refusal for raw construction. Retain QEMU and physical evidence separately.

[Lower.idr](https://github.com/fuego-ironworks/idric-arm-thumb/blob/1b32f38c7239cf95ce87148e6e5a42768ec93ae6/src/Backend/ARMThumb/Lower.idr) · [verify.yml](https://github.com/fuego-ironworks/idric-arm-thumb/blob/1b32f38c7239cf95ce87148e6e5a42768ec93ae6/.github/workflows/verify.yml)

**Sources and recorded checks**

[#473 · evidence](https://github.com/isomorphisms/ai-ci/issues/473#issuecomment-8196789073) · [#450](https://github.com/isomorphisms/ai-ci/issues/450) · [1b32f38c7239cf95ce87148e6e5a42768ec93ae6](https://github.com/fuego-ironworks/idric-arm-thumb/commit/1b32f38c7239cf95ce87148e6e5a42768ec93ae6) · [b906d9a1e06f0155d9f273acf70ba9eaeb3d9fa3](https://github.com/fuego-ironworks/idric-arm-thumb/commit/b906d9a1e06f0155d9f273acf70ba9eaeb3d9fa3) · [20 draft-only commits · 5 destination-only commits](https://github.com/fuego-ironworks/idric-arm-thumb/compare/b906d9a1e06f0155d9f273acf70ba9eaeb3d9fa3...1b32f38c7239cf95ce87148e6e5a42768ec93ae6) · [27 files in the PR](https://github.com/fuego-ironworks/idric-arm-thumb/pull/101/files) · [commit history](https://github.com/fuego-ironworks/idric-arm-thumb/pull/101/commits) · [ARMv7 speaker tone oracle](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282690934) · [ARMv7 GPIO device-action oracles](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282691097) · [Full-system ARMv7 red screen](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282691041) · [verify](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282690938) · [Full-system ARMv7 speaker tone](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52282690970)

## 29 December · Restoration and unresolved work

**ARM and Thumb now distinguish signed FP8 from raw storage.**

**What changed**

Corrected the default conversion to Float16 and the observer that erased type information. Added source expressions for signed E4M3 and E5M2, including off-grid inputs on both sides of zero.

The [QEMU check](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607269447/job/162788150292) exercised eight expected refusals and detected six deliberate faults. A diagnostic with exit status zero can no longer pass.

**What remains**

The [maintained Idriç and independent acceptance work](https://github.com/isomorphisms/flexible-pipes/issues/83) remains open. The target is another development branch. No physical result.

**Sources and recorded checks**

[#473](https://github.com/isomorphisms/ai-ci/issues/473#issuecomment-8196789073) · [#450](https://github.com/isomorphisms/ai-ci/issues/450) · [1b32f38c72](https://github.com/fuego-ironworks/idric-arm-thumb/commit/1b32f38c7239cf95ce87148e6e5a42768ec93ae6) · [576cec2fa5](https://github.com/fuego-ironworks/idric-arm-thumb/commit/576cec2fa5de22309a17bb0a5d01da870220a358) · [Compare revisions](https://github.com/fuego-ironworks/idric-arm-thumb/compare/1b32f38c7239cf95ce87148e6e5a42768ec93ae6...576cec2fa5de22309a17bb0a5d01da870220a358) · [b906d9a1e0](https://github.com/fuego-ironworks/idric-arm-thumb/commit/b906d9a1e06f0155d9f273acf70ba9eaeb3d9fa3) · [ARMv7 speaker tone oracle · 52607260767](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607260767) · [Full-system ARMv7 speaker tone · 52607260870](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607260870) · [Full-system ARMv7 red screen · 52607260742](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607260742) · [ARMv7 GPIO device-action oracles · 52607260815](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607260815) · [ARMv7 speaker tone oracle · 52607269446](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607269446) · [Full-system ARMv7 speaker tone · 52607269427](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607269427) · [ARMv7 GPIO device-action oracles · 52607269473](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607269473) · [Full-system ARMv7 red screen · 52607269527](https://github.com/fuego-ironworks/idric-arm-thumb/actions/runs/52607269527)
