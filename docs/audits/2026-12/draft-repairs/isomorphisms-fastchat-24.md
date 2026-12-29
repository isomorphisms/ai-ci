# [isomorphisms/fastchat PR #24, “Prepare FastChat C67 packaging for a dedicated release signer”](https://github.com/isomorphisms/fastchat/pull/24)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**Historical release worked. The current development APK disagrees with its plan**

**What the evidence shows**

The saved release candidate matches the published digest at 64e7a558. Its manifest identifies org.isomorphisms.fastchat. The reported C67 paging smoke belongs to that build. The saved 2a7b6e8 APK matches the hosted ARM64 artifact byte for byte and uses ArchiveActivity in the separate .diskstreaming.arena package. Both are versionCode 7. The newer manifest and receipt say FastChat, while its contract, installation guide and Cat Food plan say FastChat live disk. The shared verifier checks this difference. I did not rerun signing or full verification.

**Assessment**

This mismatch predates the draft. The build checks its own expected label, while the owner plan checks the declared label independently. Green results on each side can conceal the disagreement.

**Restoration order**

- Preserve the separate production identity and the existing installation. Reconcile the development label across policy, contract, APK and instructions. Test a deliberate label mismatch through the shared verifier.

- Build and verify a release from the archive-capable head. Compare its native and DEX payloads with that revision’s producer output and verify the registered release certificate.

- On C67 test an update from the earlier release with existing history and a draft. Reopen after restart, import an archive, page a long response and complete a live exchange.

Hosted checks Four runs passed. The current C67 job built from this head. The earlier release-candidate evidence belongs to a different revision.

**Sources and recorded checks**

[Evidence on ai-ci #207](https://github.com/isomorphisms/ai-ci/issues/207#issuecomment-8171456029) · [C67 artifact](https://github.com/isomorphisms/fastchat/actions/runs/46969176626/artifacts/15654018820) · [Application contract](https://github.com/isomorphisms/fastchat/blob/2a7b6e8118fbcda8da45272b06417d8e4b3453af/ci/android-application.tsv#L1-L8) · [Packaging label](https://github.com/isomorphisms/fastchat/blob/2a7b6e8118fbcda8da45272b06417d8e4b3453af/scripts/package-native.grease#L27-L32) · [Owner label](https://github.com/isomorphisms/catfood/blob/7a3b022bd53147fb53ccbfa17e73340dd9b2a592/android/application-labels.tsv#L3) · [Existing verifier](https://github.com/isomorphisms/ai-ci/blob/1231e751431a924376be8873466dd3685ee0f9a5/android-companion/verify.sh#L95-L104) · [Earlier producer](https://github.com/isomorphisms/fastchat/actions/runs/46173884057/artifacts/15274819432) · [Release registry](https://github.com/isomorphisms/ai-ci/commit/ffdbb41aa4ccb4a736dd79e83902cfa1051f3dd4) · [2a7b6e8118fbcda8da45272b06417d8e4b3453af](https://github.com/isomorphisms/fastchat/commit/2a7b6e8118fbcda8da45272b06417d8e4b3453af) · [07b609e3c30c54d361149f739785a57a51514efb](https://github.com/isomorphisms/fastchat/commit/07b609e3c30c54d361149f739785a57a51514efb) · [442e8135c018ee003021f1c3f681686c80be9fd0](https://github.com/isomorphisms/fastchat/commit/442e8135c018ee003021f1c3f681686c80be9fd0) · [66 paths in the PR diff](https://github.com/isomorphisms/fastchat/pull/24/files) · [FastChat Icky core](https://github.com/isomorphisms/fastchat/actions/runs/46969176622) · [Idriç conversation core](https://github.com/isomorphisms/fastchat/actions/runs/46969176708) · [FastChat HTTP2 candidate qualification](https://github.com/isomorphisms/fastchat/actions/runs/46969176806)
