# Android producer gate

This action composes the fail-closed checks required before a maintained direct
NativeActivity APK can be treated as a producer-approved artifact.

For user delivery, run [Android release delivery](../android-release-delivery/)
on the finished APK. The producer receipt carries the lane of its invocation,
including internal qualification runs.

It verifies that:

- the action is pinned by a full AICI commit already reachable from protected
  `isomorphisms/ai-ci@ai-ci`;
- the consumer's `ci/build-toolchain.tsv` satisfies
  `build-toolchain-v0`;
- the packager checkout is at a full commit reachable from protected
  `isomorphisms/android-NDK@android-NDK`;
- package ID and signer match the central Android signing registry;
- versionCode, ABI, APK SHA-256, signer, and NativeActivity launcher match the
  finished APK and the packager receipt;
- direct NativeActivity APKs contain no DEX by default;
- when a prior accepted receipt is supplied, package/signer identity remains
  stable and versionCode does not decrease.

## Matching the receipt to the packager

Pass the signed APK, its adjacent `.receipt.tsv` and the checkout that produced
them. The action qualifies host ICK for the two C checks. For current android-NDK
builds, pass the same absolute Grease executable used to package the APK through
the `grease` input or export `ANDROID_GREASE` for the action step. Direct callers
of `check.sh` also export the absolute qualified compiler as `ICK`.

The merged packager revision determines the receipt protocol. A v2 checkout
requires `android-ndk-nativeactivity-apk-v2`. The gate compares the schema,
builder and verifier with their committed bytes before invoking the canonical
verifier. It checks ordered fields, material and APK digests, then independently
compares the builder, verifier and extracted native library against the receipt.
V2 always requires a DEX-free package. V3 and v4 have separate DEX contracts.
Historic v1 builders continue to use v1 receipts. Relabeling v2 as v1 fails.
The gate's own output remains `aici-android-producer-v1`.

The [signed receipt tests](tests/receipts.grease) run both real packagers with
a temporary ARMv7 fixture under the public Wegert test identity. They check
cross-version continuity and reject swapped packages, mismatched schemas,
malformed rows and altered hashes even when the material digest was recomputed.
The fixture APKs and candidate verdicts stay in temporary storage.

## Authority and evidence

A candidate policy or packager PR may be tested as candidate work, but this
normal producer gate deliberately refuses to let an unmerged policy or
packager commit authorize delivery. A full SHA proves byte identity; ancestry
from the protected project branch supplies the additional approval boundary.

The resulting receipt distinguishes producer approval from update-continuity
evidence. If no prior accepted receipt is supplied,
`update_identity_result=NOT_VERIFIED`; producer success must not be relabeled
as replacement-install acceptance.

This gate does not prove physical-device launch, visual correctness, touch
behavior, or other runtime semantics.

The authority self-test distinguishes event roles: a pull-request run rejects
its exact unmerged head, while an ai-ci push run accepts its exact merged SHA
through the authority stage. Both events reject the branch name `ai-ci` and
exercise a fixed known merged SHA. Accepted authority is witnessed only by the
deliberate later failure `unsupported packager receipt schema: bogus`; every
fixture must still fail the producer gate and produce no approval receipt.
The workflow logs each reference and its expected diagnostic. It proves no
APK build, install, launch, ABI, physical-device, or runtime acceptance.
