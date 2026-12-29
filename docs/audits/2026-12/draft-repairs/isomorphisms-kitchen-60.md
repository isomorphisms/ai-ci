# [isomorphisms/kitchen PR #60, “Prepare bounded native capture through source-pinned Ike”](https://github.com/isomorphisms/kitchen/pull/60)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**Keep the capture recipe. Repair its source checks**

**What the evidence shows**

Version 3 corrected the earlier Grease environment syntax. The registered Linux run reported five completed conversations and 182 passing assertions. Its Kitchen pin was 0634419f. The v3 driver, Ikefile, requirements and environment fixture match the present head byte for byte, which also carries a separate filing task. The driver compares HEAD and runs git diff --quiet in four checkouts. In a disposable checkout an edit made the two Kitchen predicates fail, then staging the same edit made them pass while the index differed from HEAD. I tested the predicates in isolation. No evidence suggests the historical run used changed files.

**Assessment**

The model appears to have treated an empty working-tree diff against the index as proof of equality to the requested commit.

**Restoration order**

- Retain the historical pin and v3 evidence. Keep the separate filing procedure accounted for when reconciling this head.

- Make a numbered successor check both the index and working tree against the selected commit in each checkout before any recipe starts. Require staged-only and unstaged changes to fail and a clean checkout with permitted outputs to pass.

- Update the registered pipeline pin and replay the bounded synthetic capture, interruption, resume and mutation cases with independently checked receipts. Keep Android and live account access outside this test.

Hosted checks Five associated workflows passed. The listed IB handoff exercised a different task. The relevant capture record is the earlier cross-repository run linked above.

**Sources and recorded checks**

[Evidence on ai-ci #2](https://github.com/isomorphisms/ai-ci/issues/2#issuecomment-8171433202) · [Oct 17 assignment](https://github.com/isomorphisms/flexible-pipes/issues/153) · [Source checks](https://github.com/isomorphisms/kitchen/blob/f9ac5be5baeacacce4b4478b6d735731f3e006bb/tasks/cgw-fc-01/3.grease#L26-L39) · [Recipe graph](https://github.com/isomorphisms/kitchen/blob/f9ac5be5baeacacce4b4478b6d735731f3e006bb/tasks/cgw-fc-01/3/Ikefile) · [Registered pin](https://github.com/isomorphisms/flexible-pipes/blob/618db7ff0a389cf558258953b653353885c3afc6/pipelines/cgw-fc-01-native-capture-preflight.json) · [Historical run](https://github.com/isomorphisms/flexible-pipes/actions/runs/39085194916) · [f9ac5be5baeacacce4b4478b6d735731f3e006bb](https://github.com/isomorphisms/kitchen/commit/f9ac5be5baeacacce4b4478b6d735731f3e006bb) · [4299abfe07e5033c96eda826a091337c9bf8b7e8](https://github.com/isomorphisms/kitchen/commit/4299abfe07e5033c96eda826a091337c9bf8b7e8) · [32c3bf2d7c6268b50f1e48395dc972cfbafec7a9](https://github.com/isomorphisms/kitchen/commit/32c3bf2d7c6268b50f1e48395dc972cfbafec7a9) · [13 paths in the PR diff](https://github.com/isomorphisms/kitchen/pull/60/files) · [AbeBooks ISBN helper acceptance](https://github.com/isomorphisms/kitchen/actions/runs/39090721220) · [IB source handoff regression](https://github.com/isomorphisms/kitchen/actions/runs/39090721195) · [GitHub repository transfer regression](https://github.com/isomorphisms/kitchen/actions/runs/39090721278) · [Exact mailbox handoff](https://github.com/isomorphisms/kitchen/actions/runs/39090721200) · [Native Grease handoff checks](https://github.com/isomorphisms/kitchen/actions/runs/39090721207)
