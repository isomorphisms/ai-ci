# When a merge changes what counts as passing

[Issue 423](https://github.com/isomorphisms/ai-ci/issues/423) asks which
decisions allowed defective work through. Here the evidence consists of
commits, recorded decisions and replayed checks. The tests below do not
identify a model's motive.

## A passing count with a different meaning

The old [emitter probe](https://github.com/isomorphisms/ai-ci/blob/ecf797c4d6ba12dd3c4a947efbd5192c717d21b0/compiler_backends/fp16_probes.tsv)
still looked for `requestedDirectives` after the
[shader source](https://github.com/fuego-ironworks/idris-shader-backend/blob/5ef8382f2cc8f8ac0c0c63c9c06c0c7d2e1d94d1/src/Backend/GLSLES/Codegen.idr#L175)
used `requested`. The [repair](https://github.com/isomorphisms/ai-ci/commit/7e9fc94acbd302c2163b23432611faca85b6a320)
matched the full assignment and kept the requirement. The following
host replays used [the same baseline checker](../compiler_backends/fp16_baseline.c).

| Change | Observation file | Original result | New contract check |
| --- | --- | --- | --- |
| Old probe against the renamed argument | Original | Failed the emitter metric | Stale probe |
| Drop that expected row | Same bytes | 18 passed | Missing metric |
| Substitute `fp16.default_remains_f32` | Same bytes | 19 passed | Missing metric |
| Expect zero instead of one | Same bytes | 19 passed | Changed expectation |
| Match the corrected assignment | Regenerated | 19 passed | Accepted |

The middle three rows are deliberate mutations. The historical integration
did preserve both changes. A source marker can still match a comment or
an unused result. The shader compiler and its consumers own execution tests.

## What runs

The [merge workflow](../.github/workflows/merge-authorization.yml) checks the
event head and reads a PR preview separately as data. The preview must have
the event base and head as its ordered parents. The [checker](../merge/obligations.pi)
reads Git objects with replacement disabled. Missing history, a malformed
table or multiple merge bases stop the comparison.

The merge base or one parent may predate the Idriç inventory. Its absent
path contributes zero inherited rows only when a full checkout shows no
change to that path anywhere in the revision's ancestry. This distinguishes
a branch that never had the inventory from one that deleted it. At least
one parent must supply a valid inventory, and every inherited row still
counts. Both FP16 tables are mandatory at every revision, and the result
must contain all three tables. The merges for
[the inventory introduction](https://github.com/isomorphisms/ai-ci/commit/213b347c44f6055a446e442a76e51328a8b365a6) and
[the Billiard registration](https://github.com/isomorphisms/ai-ci/commit/75436467bb74f1a291b535ed06271a1df2ca58c3) each kept 121
inventory rows from opposite sides. The latter shares its merge base with
the [Prepaint integration](https://github.com/isomorphisms/ai-ci/commit/0e50568043167220190aefadd0a63ede9b6f904a).

Every event revision must retain the 19 reviewed FP16 metric names, expected
bits, source paths and search strings from the
[reviewed integration](https://github.com/isomorphisms/ai-ci/commit/9340dd964f20d4e3cfbe3b9717ea851662e6761f).
New named expectations must map to a probe. A legitimate change to a required
probe needs a reviewed update of the reference, with the old failing case
retained. Review changes to this checker and workflow independently. A branch
that can change both can also disable the check.

For a two-parent commit, compare the unique common ancestor, both parents
and the result. Keys are the metric, the backend and metric together, or the
repository, ref and source path together. Keep matching rows and take a
one-sided edit where the other parent still has the original. Require every
addition from either parent. Permit reordering and extra rows. A one-sided
deletion, competing edits or a new resolution of an inherited value require
review. This tests the preservation of named rows. It cannot decide whether
a parent chose a sound new policy. For inventory rows, policy and role
matter. The optional note does not. A source already removed on both
branches falls outside the surviving set. A single-parent tip checks the
FP16 baseline and inventory format and reports withdrawn keys. The existing
[source discovery](../idric/README.md) owns stale and missing paths.
Squashes and earlier unobserved intermediate merges need separate history.

[Replay](../merge/test-obligations.pi) with the workflow's pinned Ithon
frontend and a full ai-ci checkout. The arguments are the ai-ci repository
and optionally a Cat Food repository with the historical objects available.

| Revision | Independent check |
| --- | --- |
| [Integration](https://github.com/isomorphisms/ai-ci/commit/9340dd964f20d4e3cfbe3b9717ea851662e6761f) | Taking the emitter parent alone loses seven review rows. Taking the [inventory parent](https://github.com/isomorphisms/ai-ci/commit/98c12cd7cb3021d5b047da118adba544f466ac69) alone restores the stale probe. The result retains 433 inventory rows and 28 probes. |
| [Landing](https://github.com/isomorphisms/ai-ci/commit/bfa565f1676faf99db4eebdc2ecafae4474aed23) | This has a different first parent and merge base. Reject a claim that its parents were the two feature tips. |
| [Cat Food](https://github.com/isomorphisms/catfood/commit/a34370c4b9eb8b9e980b330a124467c46e0bd3d5) | A separate shell policy table retains 57 inherited rows and adds four. Replacing a path from either branch fails even at 61 rows. Requiring exact union would reject the real merge. |

## IB

The [typed action](https://github.com/isomorphisms/ib/blob/b360e700d46812747a7c5aa4021527830a151291/examples/autogenerated/native-reader/NativeReader.idric#L1078-L1081)
already omitted the return to Reader present on a History selection.
[The earlier navigation code](https://github.com/isomorphisms/ib/commit/be1126c2f0c61570e981f22b31c39df23e43655c)
and [later reservation](https://github.com/isomorphisms/ib/commit/d956f5450ce6bf04bda2ba56d75db65ed9d551a5)
predate integration. The [installed test](https://github.com/isomorphisms/ai-ci/blob/d059e45b56de1f9b17e71852c886111940701f27/ib-source/shizuku/observe-installed.grease#L206-L215)
started the server before entering an address. Killing it after a GET
exercises a different transition. The [repair](https://github.com/isomorphisms/ib/commit/16ad8eaca71d34608c8f6f9c849f763f2359d5cf)
tests typing from History with permission unavailable, two refused taps,
then authorization and one visible read. No physical failure has been
attributed to the merge by this replay.

The [writer added four layout measurements](https://github.com/isomorphisms/ib/commit/5cbccaf9ed4026501c7e7842c1ff38787e089690).
The observer still accepted its old fixture and rejected records shaped like
the new writer output. The [fixture repair](https://github.com/isomorphisms/ib/commit/33eb5b779f60f563be544dc21bb123211f56d844)
reversed those two decisions. It still accepted both `durable=0` and
`durable=1` for the same navigation. The
[ordinary read check](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/examples/autogenerated/held-investigation/observe.grease#L151-L164)
likewise reported 250,000 microseconds when a 2,200,000 microsecond frame
for that navigation preceded acquisition.

The [first repair](https://github.com/isomorphisms/ib/commit/bda3f41c6f34d96c776cce77ad84ba353a1a8dea)
kept successful lines while injecting contrary ones. Follow-up review found
that [the renderer logs timing even on an exception](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/native/android/ib_reader_activity.c#L1629-L1642).
The [second repair](https://github.com/isomorphisms/ib/commit/ddb759c1e62a7c738e9ca1a884139e65b75e5851)
pairs the ordinary callback with its return and checks elapsed times.
The filtered reflow log tests layout, timing and storage only.

Host replay on the same 42 synthetic bad traces gave 27 false acceptances
before either change, ten after the first and zero after the second. All
six valid controls passed. Only one of the 720 orders of the six fresh
events passed. Both valid orders of the three reflow events passed, since
storage may complete on either side of the callback. This exercises the
embedded AWK. IB owns the Android trial and the user-visible assertions.
