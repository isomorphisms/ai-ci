# [isomorphisms/kitchen PR #87, “Prepare exact Kitchen Ike invocations against caller plans”](https://github.com/isomorphisms/kitchen/pull/87)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**The generator works. Joint caller acceptance remains open**

**What the evidence shows**

The linked Grease and Ike builds ran the emitted program. Two runs yielded identical Ike receipts. Editing the pinned plan or Ikefile returned 2 before attempt creation. Reusing an attempt was refused. With a newly hashed but empty event list, or a different planned recipe, the actual recipe still wrote its output. Only the header is compared before the build. The independent verifier’s source checks the events afterward. Its archived binary was unavailable, so I injected a verifier that always fails to isolate execution order. The other available archive contained the core tests and Ike but omitted the verifier.

**Assessment**

The model made a defensible separation between caller admission and checking the completed build. The outstanding question is whether an actual caller supplies and checks the full plan and output. The ordering probe established no false acceptance.

**Restoration order**

- Retain the generator and refusal cases. Rebuild the pinned verifier with ICK and execute the dedicated fixture in CI, including recipe order, cycles, missing prerequisites and a genuine zero-recipe build.

- Have the first maintained caller supply the Cat Food materials, approved plan and expected output bytes. Reject empty plans before work and test a changed event with a fresh digest separately from stale material.

- Pass the emitted program through the registered Flexible Pipes route twice. Require the independent receipt verdict and expected output bytes. Keep deployment pending until that caller succeeds.

No new ai-ci issue. I found no false acceptance in the shared preparation step.

Hosted checks Six runs passed, including the source-built transfer path. These runs alone do not establish adoption by a real caller.

**Sources and recorded checks**

[Ike assignment](https://github.com/isomorphisms/flexible-pipes/issues/79#issuecomment-6137551231) · [Caller responsibilities](https://github.com/isomorphisms/kitchen/blob/b9bbd8e308f0ab77382982d07c3e0e76525dccb2/tasks/ike-build/requirements.md) · [Execution order](https://github.com/isomorphisms/kitchen/blob/b9bbd8e308f0ab77382982d07c3e0e76525dccb2/tasks/ike-build/1.grease#L90-L127) · [Fixture](https://github.com/isomorphisms/kitchen/blob/b9bbd8e308f0ab77382982d07c3e0e76525dccb2/tests/ike-build.grease) · [Independent verifier](https://github.com/isomorphisms/ai-ci/blob/830136013270d136f2c01a91f15e1add30a7df1b/ike/verify_receipt.c#L222-L258) · [Alternative archive](https://github.com/isomorphisms/ai-ci/actions/runs/47660513615/artifacts/15992373243) · [b9bbd8e308f0ab77382982d07c3e0e76525dccb2](https://github.com/isomorphisms/kitchen/commit/b9bbd8e308f0ab77382982d07c3e0e76525dccb2) · [4299abfe07e5033c96eda826a091337c9bf8b7e8](https://github.com/isomorphisms/kitchen/commit/4299abfe07e5033c96eda826a091337c9bf8b7e8) · [093010ceba5e3969b5c9117b1d9627c164cd8afd](https://github.com/isomorphisms/kitchen/commit/093010ceba5e3969b5c9117b1d9627c164cd8afd) · [044d54aa0d13e8dc0b95842f4700f25cd3b5ca70](https://github.com/isomorphisms/kitchen/commit/044d54aa0d13e8dc0b95842f4700f25cd3b5ca70) · [4 paths in the PR diff](https://github.com/isomorphisms/kitchen/pull/87/files) · [Exact source control qualification](https://github.com/isomorphisms/kitchen/actions/runs/47661614953) · [IB source handoff regression](https://github.com/isomorphisms/kitchen/actions/runs/47661614931) · [AbeBooks ISBN helper acceptance](https://github.com/isomorphisms/kitchen/actions/runs/47661614950) · [Exact mailbox handoff](https://github.com/isomorphisms/kitchen/actions/runs/47661614935) · [GitHub repository transfer regression](https://github.com/isomorphisms/kitchen/actions/runs/47661614937) · [Native Grease handoff checks](https://github.com/isomorphisms/kitchen/actions/runs/47661614939)
