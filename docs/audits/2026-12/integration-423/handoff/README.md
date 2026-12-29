# Transfer evidence and runner compatibility

**Question 1. Does every required field have exactly one correct value?** Four required fields bind the program bytes, repository identity, destination and upstream. We fixed the input bytes and expected identity independently. For each field, we removed it, replaced it, repeated it unchanged, or put a conflicting value before or after the right one. Further negatives changed the program, removed the envelope and tried to promote a local observation. The positives were canonical, permuted with harmless metadata and a nonfork upstream. See [full rows](replay.tsv).

| Verifier in ai-ci | Invalid accepted of 23 | Valid refused of 3 |
|---|---:|---:|
| [0b74ede introduction](https://github.com/isomorphisms/ai-ci/blob/0b74edef1a188c7837fee546f8a94ff68ee7ebf0/transfer-handoff/verify.grease#L16-L19) | 12 | 0 |
| [76983db old downstream pin](https://github.com/isomorphisms/ai-ci/commit/76983db8e89eba874189baccad90c4aaca5cf6fd) | 12 | 0 |
| [43e295b repair parent](https://github.com/isomorphisms/ai-ci/commit/43e295b869ce0e004ff7ad245712de228cddf5a9) | 12 | 0 |
| [6c292f1 repair](https://github.com/isomorphisms/ai-ci/commit/6c292f1ef6d58cdec53b5071b326ed33bdb4fcf7) | 0 | 0 |
| [87efb73 merge](https://github.com/isomorphisms/ai-ci/commit/87efb730cbd6970b111b486715f0c7b069a50f56) | 0 | 0 |
| [1b5f0e7 snapshot](https://github.com/isomorphisms/ai-ci/commit/1b5f0e73913c199fb4571e000feaae8ba12ad44e) | 0 | 0 |

[isomorphisms/ai-ci PR #264, “Independently check native transfer effects and block forged promotion”](https://github.com/isomorphisms/ai-ci/pull/264) explicitly aimed to bind delivered bytes and prevent fabricated publication. Four exact-line presence checks implemented part of that requirement. The historical native suite passed on 76983db. [isomorphisms/ai-ci PR #391, “Reject ambiguous transfer handoff envelope fields”](https://github.com/isomorphisms/ai-ci/pull/391) records the stricter cardinality and [hosted run](https://github.com/isomorphisms/ai-ci/actions/runs/49382009859). The repaired local suite passed with eight duplicate refusals. Its tests held fixed against the old verifier failed on the first identical hash duplicate. Each native suite run observed one simulated controller POST. No live transfer, publication, device or trusted admission follows.

**Question 2. Can the pinned action actually invoke the runner?** [isomorphisms/ai-ci PR #368, “Use the maintained Flexible Pipes runner for independent host fixtures”](https://github.com/isomorphisms/ai-ci/pull/368) cites the [failed handoff](https://github.com/isomorphisms/flexible-pipes/actions/runs/45097449774) and [delivery](https://github.com/isomorphisms/flexible-pipes/actions/runs/45097449772). [fb9ee30](https://github.com/isomorphisms/ai-ci/commit/fb9ee30c9b5499e3ed2773d5691f0e75608437b5) addressed both calls and three internal workflow pins. Later consumers still supplied their own older Flexible Pipes pin. The action movement spans more commits than the duplicate-field repair.

| ai-ci | Flexible Pipes | What actually ran |
|---|---|---|
| 76983db | [146408a](https://github.com/isomorphisms/flexible-pipes/commit/146408ab64fe52c62edaa414126cae5ec952b3ca) | Python `scripts/run-pipeline`, two stages, exact seven arguments |
| 87efb73 | 146408a | Exit 2, `scripts/run-pipeline-legacy.py` absent |
| 76983db | [7152333](https://github.com/isomorphisms/flexible-pipes/commit/7152333fbae58da8f17eb9768babf23616257aae) | Exit 1, path present, Python SyntaxError on the new client |
| 87efb73 | 7152333 | Python `scripts/run-pipeline-legacy.py`, two stages, exact seven arguments |

These are controlled tuples. A shared tuple cannot be updated sequentially in either order without an incompatible intermediate state. The two mixed rows need not have been deployed. An old pair passing this test says nothing about evidence uniqueness.

| Owner decision | Parent → head → landing |
|---|---|
| [isomorphisms/kitchen PR #90, “Reject duplicate transfer fields through the verified ai-ci handoff”](https://github.com/isomorphisms/kitchen/pull/90) | aa6556f → fccd5e0 → fbb36ea |
| [isomorphisms/catfood PR #182, “Reject duplicate transfer fields through the verified ai-ci handoff”](https://github.com/isomorphisms/catfood/pull/182) | 4aff20c → e50518a → 2a5c5c2 |
| [isomorphisms/flexible-pipes PR #298, “Reject duplicate transfer fields through the verified ai-ci handoff”](https://github.com/isomorphisms/flexible-pipes/pull/298) | 43257f8 → 50cc179 → dc42c20 |

The first two explicitly document the incompatible ai-ci-only attempt and the choice to pair both pins. The third already used the legacy runner at its parent with ai-ci 9b608a1. All three self-runner snapshots executed both stages. Full object names are in `source-*` and `runner` rows. The two owners with the same pair constitute one interface example.

[The existing source checker](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/tests/branch-migration/transfer.pi) already checks pinned actions, checkout identity, script, parameters and pipeline. [Actual modes](interface.tsv) on CI-selected old commits and immediate pre-repair parents pass as pinned. Both fail with the current candidate action against unchanged old runner pins. Both pass in both modes at the owner merges. The [candidate invocation](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/.github/workflows/branch-migration.yml#L99-L104) is manual and uses selected commits. Reuse this check under [issue 190](https://github.com/isomorphisms/ai-ci/issues/190). Track actual current consumers and execute the reachable tuple before adoption. A deliberately pinned legacy consumer need not follow every upstream commit.

## Reproduce with external histories

Use `node handoff/replay.mjs AI_CI OWNERS GREASE` and `node handoff/interface.mjs AI_CI OWNERS` as defined in the root guide. The runner test extracts the frozen command and checks the parameters against an independent list. It substitutes [a recorder](observe.grease) at the last stage and checks the argument file, returned commit, stages and exit codes. It does not run a full Action. This is separate from the native suite. The six revisions and seven tuples execute locally without live services. The historical candidate is compared to the later stricter check for diagnosis. No implication that the stricter check was available at introduction.
