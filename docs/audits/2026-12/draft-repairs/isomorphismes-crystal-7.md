# [isomorphismes/crystal PR #7, “Implement shared crystal growth and C67 native application candidate”](https://github.com/isomorphismes/crystal/pull/7)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Recommendations after review

**Keep a pinch from reseeding the crystal.**

The shared growth engine addresses the expanded request. The input code clears its previous-down flag during a pinch. When one finger lifts, the other can fire the button under it. Separately, the growth law uses equality as an empty-slot marker, so it can lose a genuine tie between planes.

**Recommended change**

Only dispatch buttons on a new press. Keep surviving pointers in the gesture until they lift. Track whether a second intersection exists separately from its distance. Resolve tied active planes by material identity. Check wireframe and Fit with redistribution at the app default.

**Test**

Repeat the pinch over each button in both release orders. A deliberate new SEED press should still reset. With identical growth inputs, permute planes and compare early radii, normals and terrace credit. Capture projected edges and zoom on each identified APK. The host results below do not identify the cause of the original phone complaint.

Start Halite at step 200 in a 576 × 1152 viewport. Put finger 5 at (280,740) and finger 6 at (230,810). Move finger 5 to (360,1010) over SEED. Lift only finger 6.

**Sources and recorded checks**

[Pinch and SEED](https://github.com/isomorphismes/crystal/blob/bb03180350138bde39c6cd9bfd8a8d9707644946/app/src/main/cpp/crystal.c#L283-L355) · [Growth law](https://github.com/isomorphismes/crystal/blob/bb03180350138bde39c6cd9bfd8a8d9707644946/app/src/main/cpp/crystal_growth.c#L92-L139) · [Zoom report](https://github.com/isomorphismes/crystal/issues/9) · [Earlier package receipts](https://github.com/isomorphismes/crystal/tree/bb03180350138bde39c6cd9bfd8a8d9707644946/evidence/growth-c67/package-20261021) · [test/miro-apk-prototypes · bb0318035013](https://github.com/isomorphismes/crystal/commit/bb03180350138bde39c6cd9bfd8a8d9707644946) · [crystal · 25b63837091c](https://github.com/isomorphismes/crystal/commit/25b63837091c92e07738b1b51865603cc4b5e63d) · [Compare pinned revisions](https://github.com/isomorphismes/crystal/compare/25b63837091c92e07738b1b51865603cc4b5e63d...bb03180350138bde39c6cd9bfd8a8d9707644946) · [Qualified MIRO Crystal producer prerequisite](https://github.com/isomorphismes/crystal/actions/runs/39648423602)

## 29 December · Review before restoration

**Growth works. The restored clock can contradict the crystal on screen.**

**Why the earlier checks missed it**

A successful save and reload always starts with a consistent clock. The negative test broke the file version, so it never exercised a plausible but inconsistent record.

**Restoration on this branch**

- Preserve the new material laws, edge checks and viewer controls. Require the clock and geometry to describe one history. Test clean, paused, variable-step and inconsistent saves.

- Reproduce the pinned verifier and deploy the missing producer before packaging.

- Check each signed C67 update for visible growth, zoom, pinch release, spin, pause and relaunch.

[crystal_growth.c](https://github.com/isomorphismes/crystal/blob/ce1587f051ea64a02849c9bdd6b4bbd4abcdc8c3/app/src/main/cpp/crystal_growth.c) · [crystal_viewer.h](https://github.com/isomorphismes/crystal/blob/ce1587f051ea64a02849c9bdd6b4bbd4abcdc8c3/app/src/main/cpp/crystal_viewer.h) · [Verifier failure](https://github.com/isomorphismes/crystal/actions/runs/52404291793/job/162100286498) · [Producer failure](https://github.com/isomorphismes/crystal/actions/runs/52404291793/job/162100287112)

**Sources and recorded checks**

[#523 · new](https://github.com/isomorphisms/ai-ci/issues/523) · [#507](https://github.com/isomorphisms/ai-ci/issues/507) · [#470 · evidence](https://github.com/isomorphisms/ai-ci/issues/470#issuecomment-8196929176) · [#500](https://github.com/isomorphisms/ai-ci/issues/500) · [#486](https://github.com/isomorphisms/ai-ci/issues/486) · [#489](https://github.com/isomorphisms/ai-ci/issues/489) · [#494](https://github.com/isomorphisms/ai-ci/issues/494) · [#496](https://github.com/isomorphisms/ai-ci/issues/496) · [ce1587f051ea64a02849c9bdd6b4bbd4abcdc8c3](https://github.com/isomorphismes/crystal/commit/ce1587f051ea64a02849c9bdd6b4bbd4abcdc8c3) · [25b63837091c92e07738b1b51865603cc4b5e63d](https://github.com/isomorphismes/crystal/commit/25b63837091c92e07738b1b51865603cc4b5e63d) · [73 draft-only commits · 2 destination-only commits](https://github.com/isomorphismes/crystal/compare/25b63837091c92e07738b1b51865603cc4b5e63d...ce1587f051ea64a02849c9bdd6b4bbd4abcdc8c3) · [97 files in the PR](https://github.com/isomorphismes/crystal/pull/7/files) · [commit history](https://github.com/isomorphismes/crystal/pull/7/commits)

## 29 December · Restoration and unresolved work

**Crystal refuses invalid saved clocks before growth changes.**

**What changed**

A persisted clock could shrink Halite volume by 99.9%. Restoring that state now fails. The build recovers the original verifier using a dated Ubuntu snapshot and checks the package digests.

Tested four materials for 10,000 steps each, pause, variable steps and four altered clocks per material. The [native job](https://github.com/isomorphismes/crystal/actions/runs/52609303433/job/162795105954) reproduced the verifier’s SHA-256 and linked all four ARM64 libraries before the final snapshot pin. The [second runner](https://github.com/isomorphismes/crystal/actions/runs/52610414819/job/162798884483) reproduced the same verifier and rejected an altered copy before native output.

**What remains**

The [registered build](https://github.com/isomorphismes/crystal/actions/runs/52610414819/job/162798884910) failed because its deployment currently admits only Wegert. Visible growth, gestures, pause and relaunch still need a signed C67 installation.

**Sources and recorded checks**

[#523](https://github.com/isomorphisms/ai-ci/issues/523) · [#507](https://github.com/isomorphisms/ai-ci/issues/507) · [#470](https://github.com/isomorphisms/ai-ci/issues/470#issuecomment-8196929176) · [#500](https://github.com/isomorphisms/ai-ci/issues/500) · [#486](https://github.com/isomorphisms/ai-ci/issues/486) · [#489](https://github.com/isomorphisms/ai-ci/issues/489) · [#494](https://github.com/isomorphisms/ai-ci/issues/494) · [#496](https://github.com/isomorphisms/ai-ci/issues/496) · [ce1587f051](https://github.com/isomorphismes/crystal/commit/ce1587f051ea64a02849c9bdd6b4bbd4abcdc8c3) · [23fdc2db0c](https://github.com/isomorphismes/crystal/commit/23fdc2db0ccf115dfdd7c54855baccb4954a03e6) · [Compare revisions](https://github.com/isomorphismes/crystal/compare/ce1587f051ea64a02849c9bdd6b4bbd4abcdc8c3...23fdc2db0ccf115dfdd7c54855baccb4954a03e6) · [25b6383709](https://github.com/isomorphismes/crystal/commit/25b63837091c92e07738b1b51865603cc4b5e63d)
