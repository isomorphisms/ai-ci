# [isomorphismes/Fourier-sound PR #32, “Enforce startup validation and qualify ICK CPU/GPU Fourier Voice”](https://github.com/isomorphismes/Fourier-sound/pull/32)

Historical review notes. Revisions and check results below refer to the dated review.

## 29 December · Review before restoration

**CPU startup is repaired. The constant-input GPU test checks no pixels.**

**Why the earlier checks missed it**

The error accumulator starts at zero. When every point is excluded, that initial value survives unchanged.

**Restoration on this branch**

- Preserve the CPU failure tests. Check DC separately and compare the constant frame against silence at every pixel, plus a changing low tone.

- Replay GPU creation and render failures through the actual application entrypoint. Align the 50 ms CPU and 200 ms GPU sampling windows before comparing.

- Test permission, microphone response, restart and pacing on A1 and C67, with tablet evidence separate.

[gpu_reference_test.c](https://github.com/isomorphismes/Fourier-sound/blob/a0b6e59d83692c260a5ad634dfc021f2840fe07d/tests/gpu_reference_test.c) · [voice_main.c](https://github.com/isomorphismes/Fourier-sound/blob/a0b6e59d83692c260a5ad634dfc021f2840fe07d/android/voice_main.c) · [Startup requirement](https://github.com/isomorphismes/Fourier-sound/issues/31) · [Pixel counts](https://github.com/isomorphismes/Fourier-sound/actions/runs/40020426994/job/120643260968)

**Sources and recorded checks**

[#524 · new](https://github.com/isomorphisms/ai-ci/issues/524) · [#406](https://github.com/isomorphisms/ai-ci/issues/406) · [a0b6e59d83692c260a5ad634dfc021f2840fe07d](https://github.com/isomorphismes/Fourier-sound/commit/a0b6e59d83692c260a5ad634dfc021f2840fe07d) · [a71c9d37f47154ba7b66d7c0d5c912477c71f23c](https://github.com/isomorphismes/Fourier-sound/commit/a71c9d37f47154ba7b66d7c0d5c912477c71f23c) · [16 draft-only commits · 0 destination-only commits](https://github.com/isomorphismes/Fourier-sound/compare/a71c9d37f47154ba7b66d7c0d5c912477c71f23c...a0b6e59d83692c260a5ad634dfc021f2840fe07d) · [45 files in the PR](https://github.com/isomorphismes/Fourier-sound/pull/32/files) · [commit history](https://github.com/isomorphismes/Fourier-sound/pull/32/commits) · [ARMv7 QEMU numeric matrix](https://github.com/isomorphismes/Fourier-sound/actions/runs/40020426958) · [native audio](https://github.com/isomorphismes/Fourier-sound/actions/runs/40020426909) · [MIRO stripped release](https://github.com/isomorphismes/Fourier-sound/actions/runs/40020426917) · [ICK Fourier Voice ARMv7](https://github.com/isomorphismes/Fourier-sound/actions/runs/40020426984)

## 29 December · Restoration and unresolved work

**Fourier checks silence and the full output frame.**

**What changed**

The startup test checks all 2,048 pixels for a constant signal, then changes tones. It covers initialization and buffer-swap failures and the 50 ms reset on CPU and GPU paths.

A deliberate DC leak failed the silence test. All five hosted runs passed on the published revision. The six CPU and GPU packages matched the recorded source and library hashes.

**What remains**

Permission, microphone response, restart and pacing need hardware. Keep the A1, C67 and tablet results separate.

**Sources and recorded checks**

[#524](https://github.com/isomorphisms/ai-ci/issues/524) · [#406](https://github.com/isomorphisms/ai-ci/issues/406) · [a0b6e59d83](https://github.com/isomorphismes/Fourier-sound/commit/a0b6e59d83692c260a5ad634dfc021f2840fe07d) · [e7d3fcf7c0](https://github.com/isomorphismes/Fourier-sound/commit/e7d3fcf7c0c19b7f0e3d209dca3de1ecb855355a) · [Compare revisions](https://github.com/isomorphismes/Fourier-sound/compare/a0b6e59d83692c260a5ad634dfc021f2840fe07d...e7d3fcf7c0c19b7f0e3d209dca3de1ecb855355a) · [a71c9d37f4](https://github.com/isomorphismes/Fourier-sound/commit/a71c9d37f47154ba7b66d7c0d5c912477c71f23c) · [native audio · 52605957239](https://github.com/isomorphismes/Fourier-sound/actions/runs/52605957239) · [GPU Fourier reference driver · 52605957125](https://github.com/isomorphismes/Fourier-sound/actions/runs/52605957125) · [ICK Fourier Voice ARMv7 · 52605957202](https://github.com/isomorphismes/Fourier-sound/actions/runs/52605957202) · [ARMv7 QEMU numeric matrix · 52605957122](https://github.com/isomorphismes/Fourier-sound/actions/runs/52605957122) · [MIRO stripped release · 52605957150](https://github.com/isomorphismes/Fourier-sound/actions/runs/52605957150)
