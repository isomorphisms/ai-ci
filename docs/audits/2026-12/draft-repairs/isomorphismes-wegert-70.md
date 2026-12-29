# [isomorphismes/wegert PR #70, “Qualify the complete ICK ARMv7 NativeActivity library and APK”](https://github.com/isomorphismes/wegert/pull/70)

Historical review notes. Revisions and check results below refer to the dated review.

## 29 December · Review before restoration

**Keep the ARMv7 comparison. The current workflows do not prove it.**

**Why the earlier checks missed it**

A matching export list cannot identify the selected source. Checking only a few coefficients leaves both nonfinite results and errors at full capacity invisible.

**Restoration on this branch**

- Reconcile the nine differing shared files while retaining current packaging and the separate comparison. Record the actual ICK inputs, objects and extracted APK library.

- Compare finite vectors, multiplicity, capacity and rendered behavior on ARMv7.

- Verify the app label, signer and update on the intended devices. Keep F-Droid release approval separate.

[qualify-armv7.grease](https://github.com/isomorphismes/wegert/blob/2237256df397926f27c5124f8d6f85db019e46b1/_/build/ick/qualify-armv7.grease) · [receipt.tsv](https://github.com/isomorphismes/wegert/blob/2237256df397926f27c5124f8d6f85db019e46b1/_/build/ick/evidence/receipt.tsv) · [Destination producer](https://github.com/isomorphismes/wegert/blob/22652b5aae1341f84a5a2c1b1da7b1b12e21b896/_/build/nativeactivity/build-paired.sh)

**Sources and recorded checks**

[#509 · evidence](https://github.com/isomorphisms/ai-ci/issues/509#issuecomment-8196890465) · [#510](https://github.com/isomorphisms/ai-ci/issues/510) · [2237256df397926f27c5124f8d6f85db019e46b1](https://github.com/isomorphismes/wegert/commit/2237256df397926f27c5124f8d6f85db019e46b1) · [22652b5aae1341f84a5a2c1b1da7b1b12e21b896](https://github.com/isomorphismes/wegert/commit/22652b5aae1341f84a5a2c1b1da7b1b12e21b896) · [dfa3751f0282cdf6a2083c97063b0e8e996d0d92](https://github.com/isomorphismes/wegert/commit/dfa3751f0282cdf6a2083c97063b0e8e996d0d92) · [11 draft-only commits · 49 destination-only commits](https://github.com/isomorphismes/wegert/compare/22652b5aae1341f84a5a2c1b1da7b1b12e21b896...2237256df397926f27c5124f8d6f85db019e46b1) · [42 files in the PR](https://github.com/isomorphismes/wegert/pull/70/files) · [commit history](https://github.com/isomorphismes/wegert/pull/70/commits) · [ICK source-built Wegert boundary](https://github.com/isomorphismes/wegert/actions/runs/37925147573) · [Android native build and device emulation](https://github.com/isomorphismes/wegert/actions/runs/37925147868) · [Direct DEX and JNI Android build](https://github.com/isomorphismes/wegert/actions/runs/37925147805) · [F-Droid release build](https://github.com/isomorphismes/wegert/actions/runs/37925147621) · [F-Droid publication status](https://github.com/isomorphismes/wegert/actions/runs/37925147145) · [Headless Wegert frame renderer](https://github.com/isomorphismes/wegert/actions/runs/37925147193)

## 29 December · Restoration and unresolved work

**Wegert now runs the same numerical checks on ARMv7.**

**What changed**

Integrated 49 destination commits. Added an ARMv7 comparison for the two implementations, retaining the host checks.

Both implementations passed 4,290 checks each on the host and in [ARMv7 QEMU](https://github.com/isomorphismes/wegert/actions/runs/52610028180/job/162798469875). The all-NaN and 63-root-limit controls failed. The assembly hashes matched local output. The [x86-64 emulators](https://github.com/isomorphismes/wegert/actions/runs/52610028101) rendered the function and completed a zero drag. The phone emulator reinstalled the same APK. The [APK job](https://github.com/isomorphismes/wegert/actions/runs/52610028180/job/162798469899) separately hit the same unavailable Grease archive as Flower.

**What remains**

The app label, signer and in-place update still need device checks. Store publication remains separate.

**Sources and recorded checks**

[#509](https://github.com/isomorphisms/ai-ci/issues/509#issuecomment-8196890465) · [#510](https://github.com/isomorphisms/ai-ci/issues/510) · [#542](https://github.com/isomorphisms/ai-ci/issues/542) · [2237256df3](https://github.com/isomorphismes/wegert/commit/2237256df397926f27c5124f8d6f85db019e46b1) · [66b4ba198a](https://github.com/isomorphismes/wegert/commit/66b4ba198a2a61e84e306c1fe98168985d885dec) · [Compare revisions](https://github.com/isomorphismes/wegert/compare/2237256df397926f27c5124f8d6f85db019e46b1...66b4ba198a2a61e84e306c1fe98168985d885dec) · [22652b5aae](https://github.com/isomorphismes/wegert/commit/22652b5aae1341f84a5a2c1b1da7b1b12e21b896) · [F-Droid release build · 52610028275](https://github.com/isomorphismes/wegert/actions/runs/52610028275) · [Headless Wegert frame renderer · 52610020345](https://github.com/isomorphismes/wegert/actions/runs/52610020345) · [Android native build and device emulation · 52610020361](https://github.com/isomorphismes/wegert/actions/runs/52610020361) · [Headless Wegert frame renderer · 52610028421](https://github.com/isomorphismes/wegert/actions/runs/52610028421) · [Release promotion safety · 52610028111](https://github.com/isomorphismes/wegert/actions/runs/52610028111) · [Direct DEX and JNI Android build · 52610028173](https://github.com/isomorphismes/wegert/actions/runs/52610028173)
