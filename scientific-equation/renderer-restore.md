# Replaying the installed exact-equation test

The independent workflow first builds two native SURFER revisions from the
reviewed IB fixture. Only the checked renderer's `current-native/exact.json`
can serve as the reference for Android. The earlier host-only verdicts
describe those stages. The installed result is `installed-api34.json`.

The Explorer job supplies two complementary observations from the same
test-signed Android 14 emulator installation.

* The 28 external launches record the typed command, Activity manager result,
  visible editor and status, and screenshot digest. They cover cold process
  starts and delivery to an existing Activity.
* The instrumentation transcript records 31 ordered samples. A fresh Activity
  displays the quartic. A separate ordinary launch supplies a sphere baseline
  before warm delivery. Recreation replaces the Activity. Each of 12 refused
  inputs retains the prior Bitmap, then a valid input produces a fresh Bitmap.
  The last three observations identify the same delayed callback before
  refusal, at refusal, and after delivery. The observer compares live objects.
  The exported identities let the verifier check continuity across samples.

The sphere has a separate digest. All 30 quartic observations must carry
their own ImageView pixels. Each must match its raw instrumentation field,
both exported byte orders and all 4,225 reference pixels. The analytic
silhouette check separately excludes 48 uncertain boundary samples.
The settings come from the dispatched payload and the independent native
invocation. No private camera state is inferred from a screenshot.

`renderer-installed.json` identifies one reviewed Explorer run. To refresh
it, inspect the successful API 34 job and its source, verify the downloaded
archive digest, and review the signed packages, DEX files, certificate and
raw transcript together. Update all identities in one change. The workflow
rejects expired archives and never takes the newest available build.

For an offline replay, provide the verified extracted archive, the ai-ci host
receipt with its adjacent frame and sign and zoom controls, the pulled
`installed-base.apk` and the test observer APK, in that order, to
`renderer-restore.sh`. It uses the pinned Grease runtime selected by
`GREASE`. Offline comparison alone cannot establish GitHub job provenance.

This test covers the bound IB fixture on an x86_64 emulator. It leaves
physical C67 operation, production update signing and finished media open.
