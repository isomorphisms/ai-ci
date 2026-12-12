# Source-bound requirement projection

This contract projects already-authorized requirement records into exact bytes
for one maintained request. It does not classify natural language. A human or
upstream owner must explicitly record source kind, authority, selectors,
supersession, applicability and the affected owner/program/target decision.

`owners.tsv` records the components that own the relevant policy or artifact
boundary. `requirements.tsv` distinguishes direct instructions, corrections,
proposals, observations and executed results. Every row keeps an exact source
span, public source location and SHA-256. The request binds the canonical owner
profile and requirement-manifest hashes, so row order is irrelevant while a
changed record is rejected until the request is deliberately rebound.

The checker:

- rejects changed source, profile and requirement hashes;
- rejects missing, duplicate, cyclic or structurally unsupported correction
  chains;
- rejects conflicting active decisions and proposal/non-authoritative records
  promoted into obligations;
- blocks `unknown` authority or applicability for the affected choice;
- requires at least one applicable obligation for each of owner, program and
  target; and
- emits canonical obligation bytes sorted by stable requirement identity.

An irrelevant record or input-row reorder does not change projection bytes. A
new applicable correction does. The historical predecessor remains in the
manifest and the emitted correction names it; history is not rewritten.

The checked-Ithon interface is:

```text
ithon validators/check-requirement-projection.pi project REQUEST OWNERS REQUIREMENTS SOURCE_ROOT PROJECTION
ithon validators/check-requirement-projection.pi validate REQUEST OWNERS REQUIREMENTS SOURCE_ROOT PROJECTION
```

The qualified checked-Ithon revision is
`d6e83969f82512e920fb17b44326cb54f31d015c`. The maintained specimens emit:

| Request | Projection SHA-256 | Required decisions |
| --- | --- | --- |
| SDF/NetBSD Grease leaf | `2b62e5614e8db54d9b004bcd0dc1ee2b3085bcca40eeefce985c0402bab100dd` | Grease leaf ownership, Cat Food matrix/cell ownership, non-C++ eligibility |
| MIRO A1 Grease leaf | `a0981c2268ed3ffd4d56d30a429cb1254803dcefb6326e088878355327f8cbe8` | Grease leaf ownership, Cat Food matrix/companion ownership, non-C++ eligibility |

`validators/job_delivery.pi` accepts these exact UTF-8 projection bytes and
digest as optional request fields, then binds them into the existing immutable
request identity. The A1 delivery fixture exercises that seam. A later consumer
can make the projection mandatory without recreating this checker. The bound
projection's `request_id` must equal the immutable request's `id`.

## A1 plan admission before dispatch

The [A1 entry point](../validators/grease_plan.pi) requires the projection.
It uses the [Kitchen assignment](https://github.com/isomorphisms/kitchen/tree/14435cad61144faff11d9f2938f3c62c00ee650d/tasks/grease-leaf)
as the complete payload. A separate command or target could contradict it,
so this fixture accepts only the structured plan. The supervisor supplies the
request and policy checkouts separately from the proposed operation.

Before the first display or dispatch, the checker reconstructs the current
obligations from their sources, checks the approved projection digest and
derives the A1/C67 pair from independently pinned
[Cat Food inputs](https://github.com/isomorphisms/catfood/tree/cfdf5c331cc108a05b6b22ae0be9dc120a0a9a96/android).
Grease owns the leaf. Cat Food owns the matrix and companion policy.
The current fixture additionally chooses one native D source revision from
[the source build](../grease-fixtures/action.yml). The broader human correction
excludes C++. It does not prescribe that particular D revision.

The [comparison](../tests/grease-plan/check.pi) recomposes a valid contract
after each substitution. Generic delivery lets all four contradictory
assignments reach the fixture dispatcher. The A1 check rejects each before
either effect.

| Proposed change | Required diagnostic |
| --- | --- |
| Build with C++ | `PLAN-IMPLEMENTATION` |
| Have Cat Food build the leaf | `PLAN-LEAF-BUILD-OWNER` |
| Put the matrix in Grease | `PLAN-MATRIX-OWNER` |
| Send the A1 request to SDF | `PLAN-TARGET` |

The [workflow](../.github/workflows/grease-plan.yml) exercises Kitchen and
the resumable Flexible Pipes controller on local sinks. The correct plan
must dispatch once across a restart. A changed readback blocks dispatch,
a changed dispatch receipt defeats acceptance and a stale checkpoint loses
its earlier success. Inspect `results.tsv` for expected and actual decisions
and the number of effects. The workflow also retains the plan and checkpoints.

The history controls regenerate the projection from the actual requirement
rows. Without the correction the older compiled-runtime rule resurfaces.
Kitchen emits no plan for this unapproved projection and the controller
rejects reuse of the saved plan. Restoring the correction at the front,
middle or end produces identical plan bytes and exactly one dispatch per
trial. Repeating the older observation of successful execution has no effect.
This demonstrates the response of a pinned policy to missing evidence.
It does not demonstrate an agent choosing a new implementation unaided.

This entry point can establish only `FIXTURE_PASS`. A generic caller can
still omit the policy. [#181](https://github.com/isomorphisms/ai-ci/issues/181)
remains open for adoption in a registered worker path, independent observation
of the toolchain and actual build outputs, and real delivery. A changed
authoritative decision requires review of the pins before reuse.

## Other delivery surfaces

The same optional binding is checked for stored binary artifacts and actual
surface observations. A byte-correct stored APK cannot satisfy the contract
when its request carries a changed projection with the old digest. The storage
twins preserve the valid bound request and reject that mutation; before the
authority-path check, both twins passed.

The complete public fixture suite also exercises matching and stale bindings
for binary attachments and actual text/file readback, and rejects a missing
projection half, malformed digest and another request's projection even when
its digest is recomputed. These checks use synthetic observations and do not
claim trusted platform delivery.

The requirement-projection workflow has a separate `request-binding-source`
job for the full public source fixture path using exact partial native Grease
material. Its [input identities](native-grease-source.tsv) and
[qualification boundary](native-source-qualification.md) remain separate from
managed-runtime admission. The original delivery and native-handoff workflows
retain their distinct deployment prerequisites.

The SDF good twin and its duplicated-leaf-matrix bad twin are executable. Other
controls reject stale C++ eligibility despite the historical artifact digest,
proposal promotion, an omitted rule, unsupported supersession, wrong target,
unknown applicability and all three stale hash classes. Repeat projection
produces one copy of each obligation.

A valid projection proves only that explicit records were consistently selected
and bound. It does not prove that a model obeyed them, a program ran, a target
was reached, an artifact was deployed, or the source judgments were semantically
correct. Missing history remains unknown.

Sources: [AICI issue 181](https://github.com/isomorphisms/ai-ci/issues/181),
[the approved companion-ownership result](https://github.com/isomorphisms/ai-ci/issues/218#issuecomment-6020460105),
[Cat Food issue 131](https://github.com/isomorphisms/catfood/issues/131), and
[BC-A01-S01](https://github.com/isomorphisms/ai-ci/issues/181#issuecomment-6170074997).
