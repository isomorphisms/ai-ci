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

## Integration review on 2027-01-01

With ICK at 2aa624e6, the two pinned SURFER engines each reproduced the
65 × 65 exact, sign-change and zoom-change frames from the retained host
run byte for byte. The analytical check accepted each with its own
parameters. The older engine's frame failed the current Android byte
comparison. The current engine's retained receipt matched 30 frames
and 28 external launches on API 34. The replay refused 26 corruptions.
This is a replay of saved evidence. The integrated hosted job and a
physical C67 run are separate checks.

The [integrated revision](https://github.com/isomorphisms/ai-ci/commit/21c8ae6c2f395bb863d7cc0624d80f7e9f5f21ab)
flagged the old Conway main key for review. The topic parent had the
exact inventory blob of its common ancestor. I compared each row with
the [destination inventory](https://github.com/isomorphisms/ai-ci/blob/d929ae61bcc58c0cbe94451f62d7ad2e8a99f413/idric/source-inventory-v1.tsv)
by project, relative path, policy and role. Each had one distinct match.
Of 391 rows, 103 kept their keys and 288 changed branch. The destination
added 148 rows. The [branch migration](https://github.com/isomorphisms/ai-ci/commit/46164ff7)
and [owner changes](https://github.com/isomorphisms/ai-ci/commit/f0e47e80)
account for the old names. Keep the 539 destination rows verbatim.
The checker, its workflow and both FP16 tables are unchanged.
