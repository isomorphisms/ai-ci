# [isomorphismes/mock-theta PR #3, “Qualify whole-panel interaction and prepare maintained-build handoff”](https://github.com/isomorphismes/mock-theta/pull/3)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · October 7 draft experiments

The sum is correct. The display loses the reason for the sum. The October 7 request required whole panels with exact partial sums. The October 17 requirements emphasized following the blog illustration. I checked all six source images against the [visual requirements](https://github.com/isomorphisms/flexible-pipes/issues/164) and compared the composite to the rendering. It shows two transitions, first stacking intact panels, then bringing like degrees together.

A₅ before the first drag, reconstructed from cell positions. Columns give powers of q. The two diagrams have the same column sums. The missing diagonals show which terms came from the same row.

The [preview](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tetris_core.c#L447-L494) receives each cell’s origin and draws by the next free slot in each degree instead. In the host comparison all eight singleton signs occupy row zero. Each gesture merges immediately. A₂ renders red and A₁ purple, where the source uses purple and black. The [archived ICK frame](https://github.com/isomorphismes/mock-theta/actions/runs/37885982829/artifacts/11597286038) has the right 50 signs and coefficients, including −3 at q⁵ despite the handwritten −4.

15 − 5q − 5q² − 4q³ − 4q⁴ − 3q⁵ + 2q⁶ + 2q⁷ + q⁸ + q⁹

At 576 × 1152, dragging from (121,129) to (121,282) hides all 40,520 green target pixels, 51 pixels before reaching the band. The [opaque panel covers the cue](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tetris_core.c#L821-L834). Releasing at (121,333) still adds one panel.

A renderer that returned immediately passed all six viewports. All 663,552 output pixels retained their sentinel value. The [test checks bounds and stride](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tests/tetris_core_test.c#L187-L219) but never asserts that a visible mark was drawn. This was an intentional mutation of a disposable predecessor copy.

The extra frames and blank-renderer test used the [previous host code](https://github.com/isomorphismes/mock-theta/tree/3298eba5101a1b81057ede38235e2ce0deae6e46/icky). The core differs by 43 division glyphs. Its unmodified renderer matched both archived ICK frames byte for byte. I verified the [current ARMv7 package](https://github.com/isomorphismes/mock-theta/actions/runs/37885982829/artifacts/11598190222) at 20,927 bytes. No phone was run. The description still names an older head.

Before merging · Test the exact signed cells and source rows at rest, in the intact stack and after consolidation. Keep the release instruction visible throughout a drag. Require the blank renderer to fail and rerun the new checks through ICK before device acceptance.

**Sources and recorded checks**

[Head 50b8ee6f8](https://github.com/isomorphismes/mock-theta/commit/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f) · [mock-theta fa30b9a24](https://github.com/isomorphismes/mock-theta/commit/fa30b9a240838dfee3255f5003417901d5f94513) · [18 files](https://github.com/isomorphismes/mock-theta/pull/3/files)

## 28 December · Recommendations after review

**Keep the rows visible long enough to explain the sum.**

The model got whole-panel arithmetic, cancellation and the final polynomial right. The cell generator supplies an origin and a branch. Both drawing paths discard the row information and take the next free position in each degree. That makes the result visible too early. The drop cue can also disappear under the panel.

**Recommended change**

Place the preview and intact stack by origin, then show consolidation within each degree. Keep addition atomic. Make the two presentations inspectable without a second arithmetic action. Draw the drop cue where the moving panel cannot obscure it. Keep the computed coefficient −3 at q⁵.

**Test**

At each release, verify signed cells by panel, origin, branch and degree before and after consolidation. A second UP does nothing. A renderer that draws nothing must fail even with perfect bounds. At 576 × 1152 drag from (121,129) to (121,282) and require a visible target before reaching y = 333.

**Sources and recorded checks**

[Cell origins](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tetris_core.c#L150-L169) · [Drawing paths](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tetris_core.c#L457-L546) · [Cue and opaque panel](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tetris_core.c#L821-L834) · [Viewport checks](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tests/tetris_core_test.c#L187-L241) · [Exact coefficients](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/docs/mt-t1-acceptance.md#L1-L10) · [sun/mt-t1-panel-acceptance · 50b8ee6f8c9f](https://github.com/isomorphismes/mock-theta/commit/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f) · [mock-theta · fa30b9a24083](https://github.com/isomorphismes/mock-theta/commit/fa30b9a240838dfee3255f5003417901d5f94513) · [Compare pinned revisions](https://github.com/isomorphismes/mock-theta/compare/fa30b9a240838dfee3255f5003417901d5f94513...50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f) · [ICK Android APK](https://github.com/isomorphismes/mock-theta/actions/runs/37885982829) · [Idris type model](https://github.com/isomorphismes/mock-theta/actions/runs/37885982837)

## 29 December · Review before restoration

**The arithmetic holds. The display loses panel identity and clips coefficients.**

**Why the earlier checks missed it**

The tests protect memory outside the drawing area. Clipping a digit is perfectly compatible with that promise.

**Restoration on this branch**

- Preserve the prefix proofs and arithmetic. Show intact rows with their signs and origins, then consolidate without a second addition. Check the q⁵ sequence −5, −4, −3, −3, −3.

- Check complete glyphs, source colors, an eligible-release cue and both sides of every edge.

- Run the paired build, then five drags, an extra release and Reset on each phone.

[tetris_core.c](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tetris_core.c) · [tetris_core_test.c](https://github.com/isomorphismes/mock-theta/blob/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f/icky/tests/tetris_core_test.c) · [Portable predecessor](https://github.com/isomorphismes/mock-theta/blob/3298eba5101a1b81057ede38235e2ce0deae6e46/icky/tetris_core.c) · [Illustration requirements](https://github.com/isomorphisms/flexible-pipes/issues/164)

**Sources and recorded checks**

[#472 · evidence](https://github.com/isomorphisms/ai-ci/issues/472#issuecomment-8196808506) · [#207](https://github.com/isomorphisms/ai-ci/issues/207) · [50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f](https://github.com/isomorphismes/mock-theta/commit/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f) · [fa30b9a240838dfee3255f5003417901d5f94513](https://github.com/isomorphismes/mock-theta/commit/fa30b9a240838dfee3255f5003417901d5f94513) · [3 draft-only commits · 0 destination-only commits](https://github.com/isomorphismes/mock-theta/compare/fa30b9a240838dfee3255f5003417901d5f94513...50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f) · [18 files in the PR](https://github.com/isomorphismes/mock-theta/pull/3/files) · [commit history](https://github.com/isomorphismes/mock-theta/pull/3/commits) · [ICK Android APK](https://github.com/isomorphismes/mock-theta/actions/runs/37885982829) · [Idris type model](https://github.com/isomorphismes/mock-theta/actions/runs/37885982837)

## 29 December · Restoration and unresolved work

**Mock Theta preserves the signed factors before showing sums.**

**What changed**

The first view keeps intact factor panels. The second shows coefficients by degree. Added clipping and signed-glyph tests.

Both views passed 50 cell checks at each of six sizes, followed by 28 more viewport combinations. Four displaced edges, swapped color and disabled consolidation all failed. The [pinned host job](https://github.com/isomorphismes/mock-theta/actions/runs/52606602828/job/162785812526) passed. A later preflight tried to fetch the nonexistent branch main. I changed the workflow to use the merged project-branch check. The same signer and six contract assertions passed locally.

**What remains**

The [new package run](https://github.com/isomorphismes/mock-theta/actions/runs/52613616342) needs a separate hosted result. On each phone, verify five drags, an extra release, the final coefficients and Reset.

**Sources and recorded checks**

[#472](https://github.com/isomorphisms/ai-ci/issues/472#issuecomment-8196808506) · [#207](https://github.com/isomorphisms/ai-ci/issues/207) · [50b8ee6f8c](https://github.com/isomorphismes/mock-theta/commit/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f) · [7ca1571429](https://github.com/isomorphismes/mock-theta/commit/7ca1571429f457c3a32d5d6436906a0c6ba16a7c) · [Compare revisions](https://github.com/isomorphismes/mock-theta/compare/50b8ee6f8c9fa24e7b20eb777372ad1079fcde2f...7ca1571429f457c3a32d5d6436906a0c6ba16a7c) · [fa30b9a240](https://github.com/isomorphismes/mock-theta/commit/fa30b9a240838dfee3255f5003417901d5f94513) · [Idris type model · 52613616471](https://github.com/isomorphismes/mock-theta/actions/runs/52613616471)
