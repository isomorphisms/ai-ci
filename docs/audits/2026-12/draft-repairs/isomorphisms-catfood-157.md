# [isomorphisms/catfood PR #157, “FastChat: plan TAB_P10 independently of the phone pair”](https://github.com/isomorphisms/catfood/pull/157)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**Tablet policy already landed. The draft broke the public command**

**What the evidence shows**

The draft’s entire head is already in the current Cat Food branch, 130 commits behind it. Both planners produced an independent arm64-v8a tablet row with acceptance not_run using the FastChat contract. The original diff also changed catfood from 100755 to 100644. In a local Git fixture the planner suite passed, yet direct ./catfood exited 126. Running through sh worked. Restoring only execute permission gave byte-identical output. Later integrated code shows mode 100755.

**Assessment**

The tests invoked the inner planner through sh. That skips the permission check required by the command printed in the documentation. Flexible Pipes also uses sh, so this did not block its own call.

**Restoration order**

- Keep the integrated planner. Preserve the history and treat this draft as a retirement candidate after confirming the discovery branch needs no separate changes.

- Run the documented entry point from a fresh checkout using FastChat’s actual contract. Remove execute permission as a failing control. Assert the independent tablet row and unchanged phone pair.

- Require fresh tablet ABI, storage, Shizuku and signing observations before recording any install or launch.

Hosted checks Eight runs passed. Follower reconciliation failed because it could not establish a leader or an equivalent source trigger. This is separate from the command mode problem.

**Sources and recorded checks**

[Evidence on ai-ci #149](https://github.com/isomorphisms/ai-ci/issues/149#issuecomment-8171433624) · [File modes](https://github.com/isomorphisms/catfood/pull/157/files) · [Planner test](https://github.com/isomorphisms/catfood/blob/f2d9d1ecd9674a83058fd49b4ed69abc3cc8f17f/tests/android-companion-plan.sh#L53-L72) · [Current planner](https://github.com/isomorphisms/catfood/blob/7a3b022bd53147fb53ccbfa17e73340dd9b2a592/android/plan-build.sh#L112-L135) · [Later integration](https://github.com/isomorphisms/catfood/commit/389e9db82eac523845fd8a96db37c5f64c7eea09) · [f2d9d1ecd9674a83058fd49b4ed69abc3cc8f17f](https://github.com/isomorphisms/catfood/commit/f2d9d1ecd9674a83058fd49b4ed69abc3cc8f17f) · [0e73eada1193b9b7de55defacfdf425b35101de7](https://github.com/isomorphisms/catfood/commit/0e73eada1193b9b7de55defacfdf425b35101de7) · [7a3b022bd53147fb53ccbfa17e73340dd9b2a592](https://github.com/isomorphisms/catfood/commit/7a3b022bd53147fb53ccbfa17e73340dd9b2a592) · [ai-ci](https://github.com/isomorphisms/catfood/actions/runs/41229584381) · [RHS owner acquisition](https://github.com/isomorphisms/catfood/actions/runs/41229584427) · [IB checkout handoff regression](https://github.com/isomorphisms/catfood/actions/runs/41229584411) · [Android device acceptance bundles](https://github.com/isomorphisms/catfood/actions/runs/41229584382) · [stage-zero-smoke](https://github.com/isomorphisms/catfood/actions/runs/41229584497) · [SDF host and target boundary](https://github.com/isomorphisms/catfood/actions/runs/41229584442) · [follower-reconciliation](https://github.com/isomorphisms/catfood/actions/runs/41229584361) · [bootstrap](https://github.com/isomorphisms/catfood/actions/runs/41229584354) · [Native Grease handoff checks](https://github.com/isomorphisms/catfood/actions/runs/41229584398)
