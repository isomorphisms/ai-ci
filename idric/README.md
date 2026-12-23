# Current Idriç dependency heads

This directory declares moving branch selectors for active Idriç ecosystem
lanes. It does not treat an old passing SHA as the present dependency merely
because that SHA remains useful evidence.

`current-heads-v1.tsv` names the branch each active lane selects now.
`resolve-current-heads.sh` resolves those branch names to exact SHAs for the
current run and records the result. Ref resolution is selection evidence only;
it is not a compatibility, build, backend-execution, or device-execution pass.
The repository named in `receipt_owner` owns that stronger evidence.

Exact revisions in historical receipts, old PRs, reproductions, or independent
toolchain pins remain exact for the claim they originally supported. They must
not silently become checkout selectors for current work.

The 2026-10-19 source-inventory reconciliation follows Coxeter's canonical
repository identity into `walnut-burgundy` and adds that owner to discovery.
Existing source policies are preserved. Newly discovered sources are explicitly
`review-only` until their owners review their role and intended language
following; inventory presence does not claim compilation or semantic acceptance.
The starting hosted discovery is run 39329219095, artifact 12223932047, ZIP
SHA-256 `325f5fe4f82ef8ec28f27af2cac771bef961bbc65f2ed27032993c7b79dae7dc`.
Canonical moved-owner tree discovery adds the retained Coxeter source and four
other Idriç files. Both the normal comparison and drift-rejection self-test
remain required; this is a data reconciliation, not a relaxed comparator.

The DEX lane intentionally selects
`isomorphisms/idric-arm-thumb@dex/sibling-backend-boundary`. That is the current
DEX sibling-backend boundary, not the old ARM/Thumb implementation lane. The
manifest chooses what current DEX work should test; it does not claim that DEX
backend execution or physical-phone acceptance has already occurred.

The superseded August fleet/backend survey remains in Git history. It is not
part of the active tree and no scheduled job compares that frozen survey with
current repository heads.

## Source migration inventory

`source-inventory-v1.tsv` is the canonical list of Idriç source files that must
be considered when the language surface or semantics changes.
`source-index.md` is the same inventory in human-readable form with direct
GitHub links.

Entries marked `follow` are migration/revalidation obligations. Entries marked
`review-only` are historical specimens that must be inspected but should not
be mechanically rewritten.

`source-owners-v1.tsv` defines the GitHub owner namespaces included in
mechanical discovery. `discover-source-files.sh` enumerates every non-empty
repository in those namespaces, resolves its default branch to a commit and
root tree, and emits every `*.idric` blob from that exact tree. It rejects
an unresolved commit, a mismatched tree, a truncated tree, and duplicate
observations.

`check-source-inventory.sh` compares that discovered repository/ref/path set
with the canonical inventory. A new source file, a deleted or moved source file,
or a default-branch/ref change makes the check fail until the inventory is
deliberately reconciled.

The `Idriç source inventory` workflow runs this check for relevant ai-ci
changes and once per day. The workflow retains the discovered paths, the
comparison result and two pinning receipts.

- `idric-source-snapshot.tsv` records each repository and default ref, its
  exact commit and tree, and the UTC observation time. It binds the count and
  SHA-256 of the sorted, newline-terminated path list for each repository.
- `idric-classified-sources.tsv` binds each discovered source path to its
  inventory policy and role, exact commit and tree, and observation time. The
  comparison requires every path to agree with the recorded tree's path digest.

Replay the retained snapshot with a GitHub credential that can read its
repositories. Use the `source-inventory-v1.tsv` from the workflow checkout
when reproducing its classification result.

```sh
sh idric/discover-source-files.sh --replay idric-source-snapshot.tsv replayed-sources.tsv
cmp idric-discovered-sources.tsv replayed-sources.tsv
sh idric/check-source-inventory.sh idric/source-inventory-v1.tsv replayed-sources.tsv \
  replayed-inventory.tsv idric-source-snapshot.tsv replayed-classifications.tsv
cmp idric-source-inventory.receipt.tsv replayed-inventory.tsv
cmp idric-classified-sources.tsv replayed-classifications.tsv
```

Replay fetches the archived commit and tree IDs, verifies their relationship
and the exact path digest, and preserves the original observation times.
`tests/source-inventory-check.sh` and `tests/source-snapshot-check.sh` exercise
the checks, including replay after a default branch moves.

The source inventory is intentionally distinct from `current-heads-v1.tsv`:
dependency-head selection and source migration are different questions.
