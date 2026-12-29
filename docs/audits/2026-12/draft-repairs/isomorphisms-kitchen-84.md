# [isomorphisms/kitchen PR #84, “Enforce stage results for the pinned IB source handoff”](https://github.com/isomorphisms/kitchen/pull/84)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**The observer can lose a real child exit**

**What the evidence shows**

All five checked-in controls passed locally. I added two children that printed the valid marker to stdout and wrote “progress” to stderr without a final newline. With exit 17 the replay joined “progress” to “BLOCKED”. With exit 0 it joined “progress” to “acceptance=PASS”. Both execution rows became NOT_RUN with missing_child_status, losing a real failure and a real success. The merged native transfer work covers a different caller. The current base retains the replay engine. The IB observation writer is on this draft.

**Assessment**

The observer relies on whole lines in a combined log. The original forged-output and missing-marker fixtures all left the next decision on a clean line.

**Restoration order**

- Keep the conditional and immutable attempts. Give the next engine version a separate machine-readable channel for the child status and marker decision. Preserve raw stdout and stderr.

- Vary final newlines independently on both streams. Require FAIL with exit 17, PASS with exit 0 and the marker, and a separate missing-marker failure on exit 0. Retain the forged-output and stale-plan cases.

- Repeat the pinned hosted IB baseline and verify the archive with ai-ci. Exercise timeout and a late upload failure separately. This test covers ordinary files only.

Hosted checks The IB job passed at the head. Two separate transfer jobs failed to obtain Grease with HTTP 404. Later transfer repairs do not test this observer.

**Sources and recorded checks**

[New issue ai-ci #512](https://github.com/isomorphisms/ai-ci/issues/512) · [Stage assignment](https://github.com/isomorphisms/kitchen/issues/9#issuecomment-6170116825) · [Engine replay](https://github.com/isomorphisms/kitchen/blob/abb68020eb0b686096d6588291f899aea86044ad/tasks/source-handoff/2.sh#L157-L171) · [Observer](https://github.com/isomorphisms/kitchen/blob/abb68020eb0b686096d6588291f899aea86044ad/tasks/ib-durable-store/3-host-stage-observations.sh#L78-L102) · [Original tests](https://github.com/isomorphisms/kitchen/blob/abb68020eb0b686096d6588291f899aea86044ad/tests/ib-handoff-stage-results.sh) · [Current transfer observer](https://github.com/isomorphisms/kitchen/blob/4299abfe07e5033c96eda826a091337c9bf8b7e8/tasks/github-repository-transfer/9-host-stage-observations.sh) · [abb68020eb0b686096d6588291f899aea86044ad](https://github.com/isomorphisms/kitchen/commit/abb68020eb0b686096d6588291f899aea86044ad) · [4299abfe07e5033c96eda826a091337c9bf8b7e8](https://github.com/isomorphisms/kitchen/commit/4299abfe07e5033c96eda826a091337c9bf8b7e8) · [ba2f3cb00b2c15facfa7ca535363c390002fdb2d](https://github.com/isomorphisms/kitchen/commit/ba2f3cb00b2c15facfa7ca535363c390002fdb2d) · [5 paths in the PR diff](https://github.com/isomorphisms/kitchen/pull/84/files) · [AbeBooks ISBN helper acceptance](https://github.com/isomorphisms/kitchen/actions/runs/46278598224) · [Native Grease handoff checks](https://github.com/isomorphisms/kitchen/actions/runs/46278598284) · [GitHub repository transfer regression](https://github.com/isomorphisms/kitchen/actions/runs/46278598245) · [Exact source control qualification](https://github.com/isomorphisms/kitchen/actions/runs/46278598295) · [Exact mailbox handoff](https://github.com/isomorphisms/kitchen/actions/runs/46278598299) · [IB source handoff regression](https://github.com/isomorphisms/kitchen/actions/runs/46278598278)
