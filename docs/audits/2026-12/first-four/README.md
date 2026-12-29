# ai-ci • First four branches

22 December 2026 · [isomorphisms/ai-ci](https://github.com/isomorphisms/ai-ci) · [Default branch at 787130b0](https://github.com/isomorphisms/ai-ci/commit/787130b098b503451f9fb87416b42f734efd843d)

## Decision and evidence

**Start with Grease.** It caught a real distinction the older test missed. All four branches can proceed to separate pull-request review. Keep the historical audit evidence byte-for-byte intact and flag the two chat-history links for review. No remote changes were made.

| Branch and comparison | Finding | Recommendation |
| --- | --- | --- |
| [`multi-sed-grease-role-exchange`](https://github.com/isomorphisms/ai-ci/compare/787130b098b503451f9fb87416b42f734efd843d...088fa90d414fc6f8ecbad4274785c55ab86401b9) | 24 Kitchen cases and 52 controller cases passed, including the full exchange. A deliberately faulty controller escaped the old suite and failed the new suite. | Review first. Confirm the A1 Grease plan admission job runs on the submitted revision. |
| [`acceptance/document-collection-20261222`](https://github.com/isomorphisms/ai-ci/compare/787130b098b503451f9fb87416b42f734efd843d...8f9fac3a59d2a3d0eef072b87475a1eb8bbe590f) | All 41 checks passed. An independent offline read also verified the three original Tilson PDFs. | Review independently. Keep private documents outside Git. |
| [`review/2026-12-20-build-plan`](https://github.com/isomorphisms/ai-ci/compare/787130b098b503451f9fb87416b42f734efd843d...de81121a9edca7487f7e263909b6b6ee4db7fb70) | 38 links checked. The single report describes dated host experiments and proposals. | Review independently as a report. It grants no change in build policy. |
| [`review/december-2026-acceptance`](https://github.com/isomorphisms/ai-ci/compare/787130b098b503451f9fb87416b42f734efd843d...89fac549ed5745a164e39afdca9d9fcbf2c0963f) | All 68 hashes matched. The 76 files include eight review or evidence pages, one of which is itself checksummed. All 308 links checked. | Preserve the evidence. Review references to two existing chat archives before broader circulation. |

The default and all four tips still matched the plan at the final source check. None of the four branches had a pull request or commit comments. The [active repository rule](https://github.com/isomorphisms/ai-ci/rules/23719249) requires a pull request. No permission to merge, publish or delete was inferred.

## What the role swap establishes

The old test labeled a one-field change as a swap. Its recorded payload digest exactly matches the new `partial.tsv`. Both devices were then listed as C67, while the primary ABI still described the A1. The new `exchange.tsv` swaps both models and their respective ABIs. All other plan bytes were held constant.

| Input to the real controller | Actual result | Fixture sends / dispatches |
| --- | --- | --- |
| Change the primary model only | PLAN-TARGET | 0 / 0 |
| Exchange both models and ABIs | PLAN-TARGET | 0 / 0 |
| Restore only the primary model after the full exchange | PLAN-TARGET-ABI | 0 / 0 |
| Also restore its ABI | PLAN-COMPANION | 0 / 0 |
| Also restore the companion model | PLAN-COMPANION-ABI | 0 / 0 |
| Restore the original plan through either route | FIXTURE_PASS | 1 / 1 per run |

In disposable copies I made the validator treat the two model/ABI pairs as interchangeable. The original 46 cases still passed. Both the candidate and the combined suite stopped at case 26, the real exchange. The defective validator had allowed a simulated send and dispatch. This demonstrates new fault detection. The unmodified validator rejected both wrong plans before either effect. No worker ran and no device was touched.

The standalone and combined candidate results and all three plans were byte-identical. The [workflow](https://github.com/isomorphisms/ai-ci/blob/088fa90d414fc6f8ecbad4274785c55ab86401b9/.github/workflows/grease-plan.yml#L1-L6) permits pull requests but its push filter still names `main`. The [proposed filter](https://github.com/isomorphisms/ai-ci/blob/e7c538bf1fe675e5cb985cc4c87356996941afdc/.github/workflows/grease-plan.yml#L1-L6) in [isomorphisms/ai-ci PR #405, “Follow project branches for compiler, SMS and Android checks”](https://github.com/isomorphisms/ai-ci/pull/405) targets `ai-ci`. Keep that broader change separate. There is no need to wait for it to test a PR.

## Document storage and audit scope

The [document workflow](https://github.com/isomorphisms/ai-ci/blob/8f9fac3a59d2a3d0eef072b87475a1eb8bbe590f/.github/workflows/document-collection.yml) was exercised with its pinned dependencies, using the checked Ithon host entrypoint. The branch and combined tree each passed three positive and 38 negative checks, including loss of an object and alteration of the stored archive. A separate process verified the three synthetic documents after the original inputs were removed.

I also retrieved version 0 of the saved Tilson ZIP. Its 369,077 bytes matched the [recorded digest](https://github.com/isomorphisms/ai-ci/blob/8f9fac3a59d2a3d0eef072b87475a1eb8bbe590f/document-collection/tilson.md). With network access disabled for the reader, I ran the paired check on a fresh expansion and the saved ZIP against the independently pinned Flexible Pipes ledger. Both trees verified three PDFs totaling **366,364 bytes**. This confirms recovery from the saved ZIP today. It cannot establish when the initial cache was written. Wayne State coverage here was limited to the test fixtures.

I checked the nine audit pages across both branches, including 346 explicit links. Of these, eight were relative paths, 15 were page anchors and 323 were external references. The external review covered 286 distinct GitHub targets, checking artifact metadata where applicable. The 14 archived logs showed no exposed credentials or personal log paths in this review. They describe host simulations, including logs whose headings mention physical devices. The [December 9 review](https://github.com/isomorphisms/ai-ci/blob/89fac549ed5745a164e39afdca9d9fcbf2c0963f/docs/audits/2026-12/ai-ci-star-review-2026-12-09.md) links to two existing Coxswain verbatim chat files. Their contents are excluded from the evidence package.

**Whitespace warning.** Only the December acceptance audit and the combined tree failed `git diff --check`. The [effects table](https://github.com/isomorphisms/ai-ci/blob/89fac549ed5745a164e39afdca9d9fcbf2c0963f/docs/audits/2026-12/ai-ci-rebuild-evidence/archive/effects.tsv) has an empty ninth field on lines 6, 7, 13 and 14. Removing the final tab would shorten those rows. The evidence README has an extra blank line at EOF. Both files are covered by the recorded checksums. I found no workflow requiring a clean whitespace check and preserved the files as recorded.

## Integrated result

I reconstructed the five Git source trees, verified all file identities and modes, and tested the exact union of the changes in a disposable sixth tree. The union has 1,649 files. The 88 changed paths are disjoint, with 85 additions and three modifications. Its local tree ID is `68f1ad910d917acb927d02f422b244f0e688eedb`. No combined commit was published.

The combined merge-gate and merge-state regression suites passed 69 and 18 checks respectively. The 57 successful hosted push runs belong to the separate tips. The combined tree has local evidence only. The full hosted suite on the combined source, PR review and post-merge checks remain outstanding.

## Recommended allocation

- **Sun** has completed this comparison. Return for judgment if a head moves, a test result changes or publication of the chat references is disputed.
- **Earth** has no source defect to repair in the four branches. Handle the separate workflow trigger change on its existing branch.
- **Moon** can collect the four pull-request results when they exist. Keep one source decision per branch.

### Earth follow-up job

No source edit in this batch. Keep the trigger review in the project-branch work already planned.

### Moon follow-up job

After pull requests exist for the four heads in `source/heads.tsv`, resolve their live heads and the actual default branch again. If any moved, isolate that comparison for a new review. For each matching head, collect the PR URL, actual checkout, test results, unresolved reviews and any new failure. Confirm the Grease job ran the full role exchange and the document job ran its independent consumer. Compare audit hashes and keep the dated reports intact. Follow the [repository merge rules](https://github.com/isomorphisms/ai-ci/blob/787130b098b503451f9fb87416b42f734efd843d/docs/merge-authorization.md). Report the first remaining blocker per branch. Do not merge, close, release or delete anything.

## Reading the evidence package

`summary.tsv` lists outcomes. `source/` identifies revisions, dependency pins, paths, the combined manifest and individual push runs. `candidate/grease/` and `combined/grease/` contain the original `plan.tsv`, `partial.tsv`, `exchange.tsv` and `results.tsv`. The deliberately faulty experiment is confined to `negative-control/`. The saved ZIP, PDFs, private receipts and chat contents are excluded.
