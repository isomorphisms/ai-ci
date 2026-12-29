# [isomorphismes/flower PR #1, “Establish Flower Net → Skin → Mesh and topology-driven hold growth”](https://github.com/isomorphismes/flower/pull/1)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Recommendations after review

**Recognize a second hold even if no frame sees the gap.**

The model separated Net, Skin and Mesh, then let the frame loop decide when a new stroke is possible. Final release blocks growth until a frame sees zero contacts. A second press can arrive sooner. The picker also tests display triangles before their material parent.

**Recommended change**

Process the final native UP and the next DOWN in order. Retire stale contact IDs on final release. Preserve the rule that a finger already down cannot take over. Use the existing `flower_pick` on the Skin for the camera ray, leaving the display mesh disposable.

**Test**

Run both frame schedules below and require the second hold to grow equally. Repeat with a finger already down, cancellation and focus loss. Only a fresh press may restart growth. Compare node IDs and growth fields for oblique rays at the seam, hole and folds at both densities.

**Sources and recorded checks**

[Native events](https://github.com/isomorphismes/flower/blob/8d9e15f4219cb6ebc510989d5c3da02c5287e466/src/main.c#L37-L47) · [Frame sampling](https://github.com/isomorphismes/flower/blob/8d9e15f4219cb6ebc510989d5c3da02c5287e466/src/main.c#L148-L189) · [Release gate](https://github.com/isomorphismes/flower/blob/8d9e15f4219cb6ebc510989d5c3da02c5287e466/src/flower.c#L90-L99) · [App picker](https://github.com/isomorphismes/flower/blob/8d9e15f4219cb6ebc510989d5c3da02c5287e466/src/main.c#L74-L82) · [Both pickers](https://github.com/isomorphismes/flower/blob/8d9e15f4219cb6ebc510989d5c3da02c5287e466/src/flower_mesh.c#L109-L127) · [prototype/raylib-hold-growth · 8d9e15f4219c](https://github.com/isomorphismes/flower/commit/8d9e15f4219cb6ebc510989d5c3da02c5287e466) · [flower · 8174dbf19c0d](https://github.com/isomorphismes/flower/commit/8174dbf19c0d00547c0ca0178c50a7bccd6b40c5) · [Compare pinned revisions](https://github.com/isomorphismes/flower/compare/8174dbf19c0d00547c0ca0178c50a7bccd6b40c5...8d9e15f4219cb6ebc510989d5c3da02c5287e466) · [Flower pinned subpixel construction (host diagnostic)](https://github.com/isomorphismes/flower/actions/runs/39272462016) · [Flower MIRO C67 native ARM64 subpixel APK candidate](https://github.com/isomorphismes/flower/actions/runs/39272461406) · [Flower source qualification](https://github.com/isomorphismes/flower/actions/runs/39272461563) · [Crochet material and independent geometry acceptance](https://github.com/isomorphismes/flower/actions/runs/39272461502)

## 29 December · Review before restoration

**Display density still changes which part of the flower grows.**

**Why the earlier checks missed it**

Vertical test rays avoided the disagreement introduced by subdivision. Frame sampling also loses real contact transitions between redraws.

**Restoration on this branch**

- Keep the material model. Pick against its canonical surface and check hit, node and growth at both densities.

- Queue native transitions and test rapid re-press, a surviving finger and cancellation. Show the selected region and its changing geometry in the inset.

- Restore the failed dependency, then verify release, camera and display changes on the identified C67 build. Test A1 separately.

[flower_mesh.c](https://github.com/isomorphismes/flower/blob/8d9e15f4219cb6ebc510989d5c3da02c5287e466/src/flower_mesh.c) · [main.c](https://github.com/isomorphismes/flower/blob/8d9e15f4219cb6ebc510989d5c3da02c5287e466/src/main.c)

**Sources and recorded checks**

[#485](https://github.com/isomorphisms/ai-ci/issues/485) · [#470 · evidence](https://github.com/isomorphisms/ai-ci/issues/470#issuecomment-8196929176) · [8d9e15f4219cb6ebc510989d5c3da02c5287e466](https://github.com/isomorphismes/flower/commit/8d9e15f4219cb6ebc510989d5c3da02c5287e466) · [8174dbf19c0d00547c0ca0178c50a7bccd6b40c5](https://github.com/isomorphismes/flower/commit/8174dbf19c0d00547c0ca0178c50a7bccd6b40c5) · [e237192a4450963b298d65851cf03ae7dd3b3f7b](https://github.com/isomorphismes/flower/commit/e237192a4450963b298d65851cf03ae7dd3b3f7b) · [39 draft-only commits · 17 destination-only commits](https://github.com/isomorphismes/flower/compare/8174dbf19c0d00547c0ca0178c50a7bccd6b40c5...8d9e15f4219cb6ebc510989d5c3da02c5287e466) · [40 files in the PR](https://github.com/isomorphismes/flower/pull/1/files) · [commit history](https://github.com/isomorphismes/flower/pull/1/commits) · [Flower pinned subpixel construction (host diagnostic)](https://github.com/isomorphismes/flower/actions/runs/39272462016) · [Flower MIRO C67 native ARM64 subpixel APK candidate](https://github.com/isomorphismes/flower/actions/runs/39272461406) · [Flower source qualification](https://github.com/isomorphismes/flower/actions/runs/39272461563) · [Crochet material and independent geometry acceptance](https://github.com/isomorphismes/flower/actions/runs/39272461502)

## 29 December · Restoration and unresolved work

**Flower now grows the same material node at both mesh densities.**

**What changed**

The rendered inset follows the skin, and the input queue preserves transitions between frames. I brought in 17 missing destination commits, preserving the same 40-file application change.

Both densities selected node 278 and produced 0.000583333 growth. The synchronized branch passed 801 local checks across mechanics, material geometry and stitching. Its [ARMv7](https://github.com/isomorphismes/flower/actions/runs/52610623566/artifacts/18181174652) and [ARM64](https://github.com/isomorphismes/flower/actions/runs/52610623636/artifacts/18183850169) packages matched the test signer. An independent [follow-up job](https://github.com/isomorphismes/flower/actions/runs/52606961786) received HTTP 404 for Grease.

**What remains**

[Cat Food](https://github.com/isomorphisms/catfood/blob/da0b785385a13683b06737a9521fe1e5c88314d5/profiles/rhs-evaluation/provision.pi) requires artifact 12192502970. The [owner run](https://github.com/isomorphisms/grease/actions/runs/38206821183) retains no archive. Then check freeze, camera and display changes on identified phones.

**Sources and recorded checks**

[#485](https://github.com/isomorphisms/ai-ci/issues/485) · [#470](https://github.com/isomorphisms/ai-ci/issues/470#issuecomment-8196929176) · [#542](https://github.com/isomorphisms/ai-ci/issues/542) · [8d9e15f421](https://github.com/isomorphismes/flower/commit/8d9e15f4219cb6ebc510989d5c3da02c5287e466) · [ad35bfe51f](https://github.com/isomorphismes/flower/commit/ad35bfe51f0d0666b4b681c125219422ed7dc32e) · [Compare revisions](https://github.com/isomorphismes/flower/compare/8d9e15f4219cb6ebc510989d5c3da02c5287e466...ad35bfe51f0d0666b4b681c125219422ed7dc32e) · [8174dbf19c](https://github.com/isomorphismes/flower/commit/8174dbf19c0d00547c0ca0178c50a7bccd6b40c5) · [Regina checks the actual retained Flower Net · 52610623569](https://github.com/isomorphismes/flower/actions/runs/52610623569) · [Crochet material and independent geometry acceptance · 52610623838](https://github.com/isomorphismes/flower/actions/runs/52610623838) · [Flower pinned subpixel construction (host diagnostic) · 52610623552](https://github.com/isomorphismes/flower/actions/runs/52610623552) · [Finite annular mechanics with pinned ICK · 52610623760](https://github.com/isomorphismes/flower/actions/runs/52610623760)
