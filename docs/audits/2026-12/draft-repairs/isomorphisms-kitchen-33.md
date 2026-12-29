# [isomorphisms/kitchen PR #33, “Prepare reproducible retained-source host qualification”](https://github.com/isomorphisms/kitchen/pull/33)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Recommendations after review

**Make the host test cover the command people use.**

The qualification task checks six files but omits `bin/ib`. Its fixture uses a different intake wrapper with a nine-field input. Both ultimately reach the same storage code. A green fixture therefore leaves the public Kitchen invocation untested. Searching for any `messages.txt` also loses source identity.

**Recommended change**

Add one test that invokes the intake procedure above with a complete manifest. Verify it in IB, remove only the derived view, and rebuild it. In IB, preserve search errors through the inner grep pipeline and the outer fixture. Check the launcher bytes in Kitchen. A reproducible receipt can still describe the wrong result.

**Test**

Import identical text as private and ordinary. Before the ordinary import, require a successful empty search. Afterward require exactly the ordinary source ID. Refuse a failed search, private-only hit, mixed hit, modified launcher or changed rebuild. Retain the host-only label.

**Sources and recorded checks**

[Checked files and receipt](https://github.com/isomorphisms/kitchen/blob/b93dcda3e0fdfea81d565ffda5daf330673b8ac8/tasks/storage-source-fixtures/1.grease#L13-L32) · [Current procedure tests](https://github.com/isomorphisms/kitchen/blob/b93dcda3e0fdfea81d565ffda5daf330673b8ac8/tasks/storage-source-fixtures/test.grease#L13-L24) · [Two search assertions](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/tests/retained-source.grease#L32-L51) · [Inner search loop](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/lib/ib/pensieve.grease#L474-L485) · [Descriptor expansion](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/bin/ib-source.grease#L49-L75) · [storage/retained-source-procedure · b93dcda3e0fd](https://github.com/isomorphisms/kitchen/commit/b93dcda3e0fdfea81d565ffda5daf330673b8ac8) · [kitchen · fb00be81e470](https://github.com/isomorphisms/kitchen/commit/fb00be81e47093076c0015c77910be82ed9bbcad) · [Compare pinned revisions](https://github.com/isomorphisms/kitchen/compare/fb00be81e47093076c0015c77910be82ed9bbcad...b93dcda3e0fdfea81d565ffda5daf330673b8ac8) · [IB source handoff regression](https://github.com/isomorphisms/kitchen/actions/runs/37503774305) · [GitHub repository transfer regression](https://github.com/isomorphisms/kitchen/actions/runs/37503774374)

## 29 December · Review before restoration

**The procedure can certify a launcher it never checked.**

**Why the earlier checks missed it**

Counting the checked files hid an indirect call. The verifier had a stronger option than the calling stage used.

**Restoration on this branch**

- Keep the synthetic fixture and private receipts. Verify the launcher and every executed input before launch.

- Resolve the tree independently and pass it to verification. Check search status and exact ordinary versus private IDs before and after rebuild.

- Run the complete pipeline on current checkouts from unrelated directories. Live acquisition and C67 require independent evidence.

[1.grease](https://github.com/isomorphisms/kitchen/blob/b93dcda3e0fdfea81d565ffda5daf330673b8ac8/tasks/storage-source-fixtures/1.grease) · [test.grease](https://github.com/isomorphisms/kitchen/blob/b93dcda3e0fdfea81d565ffda5daf330673b8ac8/tasks/storage-source-fixtures/test.grease) · [Pipeline caller](https://github.com/isomorphisms/flexible-pipes/blob/8b118202422ed449aecda718ea335dac50c36396/scripts/storage-source-stage.grease) · [Receipt verifier](https://github.com/isomorphisms/ai-ci/blob/1231e751431a924376be8873466dd3685ee0f9a5/storage/verify-fixture.grease)

**Sources and recorded checks**

[#522 · new](https://github.com/isomorphisms/ai-ci/issues/522) · [launcher replay](https://github.com/isomorphisms/ai-ci/issues/522#issuecomment-8196889305) · [#480](https://github.com/isomorphisms/ai-ci/issues/480) · [b93dcda3e0fdfea81d565ffda5daf330673b8ac8](https://github.com/isomorphisms/kitchen/commit/b93dcda3e0fdfea81d565ffda5daf330673b8ac8) · [4299abfe07e5033c96eda826a091337c9bf8b7e8](https://github.com/isomorphisms/kitchen/commit/4299abfe07e5033c96eda826a091337c9bf8b7e8) · [b8be8b1de05827422bbf127b44720e0e2c7acc1e](https://github.com/isomorphisms/kitchen/commit/b8be8b1de05827422bbf127b44720e0e2c7acc1e) · [1 draft-only commits · 132 destination-only commits](https://github.com/isomorphisms/kitchen/compare/4299abfe07e5033c96eda826a091337c9bf8b7e8...b93dcda3e0fdfea81d565ffda5daf330673b8ac8) · [4 files in the PR](https://github.com/isomorphisms/kitchen/pull/33/files) · [commit history](https://github.com/isomorphisms/kitchen/pull/33/commits) · [IB source handoff regression](https://github.com/isomorphisms/kitchen/actions/runs/37503774305) · [GitHub repository transfer regression](https://github.com/isomorphisms/kitchen/actions/runs/37503774374)

## 29 December · Restoration and unresolved work

**Kitchen checks the launcher and both search results.**

**What changed**

Version 2 checks all seven IB files, executes committed bytes in isolation and requires the ordinary source as the sole hit before and after rebuilding. Version 1 remains for comparison.

The [full IB checkout](https://github.com/isomorphisms/kitchen/actions/runs/52607503392/job/162788971117) passed. Changing or linking the launcher, making search fail and adding an extra hit each failed. In the local companion replay, a forty-zero tree passed before the fix, failed with status 2 afterwards, and the correct tree passed.

**Scope of the merge**

This qualifies host replay. Live acquisition and C67 deployment remain separate. The companion pipeline has its own checks.

**Companion change outside the count**

[isomorphisms/flexible-pipes PR #301, “Verify the IB tree and rebuilt search in retained-source replay”](https://github.com/isomorphisms/flexible-pipes/pull/301)

[8275e3754c](https://github.com/isomorphisms/flexible-pipes/commit/8275e3754c52df365e0c862941ddfe4f24c360c2) checks the independently resolved tree and rebuilt search. The [earlier registration check](https://github.com/isomorphisms/flexible-pipes/actions/runs/52607303132/job/162788267701) reported an inactive deployment.

**Sources and recorded checks**

[Job delivery runtime · 52609705151](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609705151) · [Grease GitHub repository organization transfer · 52609704964](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609704964) · [Native Grease handoff checks · 52609705190](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609705190) · [Kitchen-backed organization pin preflight · 52609714238](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714238) · [BC-FP01-S02 disposable installed-client qualification · 52609714231](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714231) · [Grease GitHub repository organization transfer · 52609714286](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714286) · [Retained-source replay · 52609714313](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714313) · [Exporter registered acceptance qualification · 52609714325](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714325) · [Generic GitHub fork script · 52609714175](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714175) · [Job delivery runtime · 52609714063](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714063) · [Registered intake source checks · 52609714152](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714152) · [Pipeline preflight self-test · 52609714076](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714076) · [Native Grease handoff checks · 52609714168](https://github.com/isomorphisms/flexible-pipes/actions/runs/52609714168) · [#522](https://github.com/isomorphisms/ai-ci/issues/522) · [launcher replay](https://github.com/isomorphisms/ai-ci/issues/522#issuecomment-8196889305) · [#480](https://github.com/isomorphisms/ai-ci/issues/480) · [b93dcda3e0](https://github.com/isomorphisms/kitchen/commit/b93dcda3e0fdfea81d565ffda5daf330673b8ac8) · [2f297fde49](https://github.com/isomorphisms/kitchen/commit/2f297fde49fa8470c3e7d11d068cbf69ee1b9796) · [Compare revisions](https://github.com/isomorphisms/kitchen/compare/b93dcda3e0fdfea81d565ffda5daf330673b8ac8...2f297fde49fa8470c3e7d11d068cbf69ee1b9796) · [2f7ffab876](https://github.com/isomorphisms/kitchen/commit/2f7ffab876045b77af796d45c2e7e1c8c0fb2db9) · [AbeBooks ISBN helper acceptance · 52607493770](https://github.com/isomorphisms/kitchen/actions/runs/52607493770) · [Exact source control qualification · 52607493681](https://github.com/isomorphisms/kitchen/actions/runs/52607493681) · [GitHub repository transfer regression · 52607493672](https://github.com/isomorphisms/kitchen/actions/runs/52607493672) · [Exact mailbox handoff · 52607493682](https://github.com/isomorphisms/kitchen/actions/runs/52607493682) · [GitHub repository fork paste contract · 52607493673](https://github.com/isomorphisms/kitchen/actions/runs/52607493673) · [GitHub organization pin preflight fixtures · 52607493767](https://github.com/isomorphisms/kitchen/actions/runs/52607493767) · [IB source handoff regression · 52607493659](https://github.com/isomorphisms/kitchen/actions/runs/52607493659) · [Native Grease handoff checks · 52607493807](https://github.com/isomorphisms/kitchen/actions/runs/52607493807) · [Exact mailbox handoff · 52607503989](https://github.com/isomorphisms/kitchen/actions/runs/52607503989) · [IB source handoff regression · 52607503457](https://github.com/isomorphisms/kitchen/actions/runs/52607503457) · [AbeBooks ISBN helper acceptance · 52607503350](https://github.com/isomorphisms/kitchen/actions/runs/52607503350) · [Native Grease handoff checks · 52607503345](https://github.com/isomorphisms/kitchen/actions/runs/52607503345) · [Exact source control qualification · 52607503531](https://github.com/isomorphisms/kitchen/actions/runs/52607503531) · [GitHub repository transfer regression · 52607503514](https://github.com/isomorphisms/kitchen/actions/runs/52607503514) · [GitHub repository transfer regression · 52612023836](https://github.com/isomorphisms/kitchen/actions/runs/52612023836) · [Native Grease handoff checks · 52612023867](https://github.com/isomorphisms/kitchen/actions/runs/52612023867) · [AbeBooks ISBN helper acceptance · 52612023935](https://github.com/isomorphisms/kitchen/actions/runs/52612023935) · [IB source handoff regression · 52612023711](https://github.com/isomorphisms/kitchen/actions/runs/52612023711) · [Exact source control qualification · 52612023794](https://github.com/isomorphisms/kitchen/actions/runs/52612023794) · [Exact mailbox handoff · 52612023788](https://github.com/isomorphisms/kitchen/actions/runs/52612023788)
