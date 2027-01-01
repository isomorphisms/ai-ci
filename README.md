# ai-ci

`ai-ci` is a shared contract test suite for AI-authored project work.

[Dependency preflight](dependency-preflight/README.md) retrieves the exact
archive and verifies its contents before a dependent build. The separate
Grease source route checks the current job's fixture build and smoke output.

[Document collection](document-collection/README.md) checks each requested
Flexible Pipes source against the actual cache bytes and a separately restored
archive. It rejects missing objects even when the retrieval receipt says
`verified`.

[Source-bound requirement projection](requirements/README.md) canonically
binds applicable owner/program/target obligations and explicit corrections to
maintained request bytes without treating retrieval or copied prose as proof of
compliance.

[Independent source-checkout admission](source-closure/README.md) compares
Cat Food's acquired source and canonical record against caller-owned immutable
expectations, using the actual Idriç verifier and independently built Git cases.

[Complete delivered material](package-closure/README.md) verifies canonical
file hashes, modes, required payloads and a bounded no-symlink package profile
without repairing the producer's archive. Consumer-owned runtime controls
remain mandatory.

[Job delivery](docs/job-delivery.md) checks complete visible assignment bytes
and first-class binary attachment identity, plus separately bound dispatch,
using Flexible Pipes' existing stage artifact.

Its rule is stricter than ordinary green CI:

> A check must demonstrate the promised result, and it must prove that it
> rejects a deliberately broken example of the same result.

[Work limits](work-limits/README.md) test correct answers that cost too much.
For example, transpose one song in a library of 560. The observer checks the
display and saved file, then catches a version that sends every unrelated
chart through the transition even though it makes the same number of calls.

The `sms/` receipt applies that rule across the moving Idric-Net and AZ SMS
branches. It compiles the real `Network.SMS` parser, drives the filesystem
service through that executable, and proves four hostile service mutations are
rejected. See [`sms/README.md`](sms/README.md).

The optional [`reproducibility/`](reproducibility/) gate independently compares
two complete consumer builds made in disjoint roots. It consumes the exact
NativeActivity receipt v2 contract, rehashes retained outputs and evidence, and
rejects material drift, reused execution witnesses, omitted stages and unequal
promised bytes without equating ARMv7 output with AArch64 output.

The initial kernel is a small native C verifier. It has no package-manager
bootstrap and does not treat file existence alone as acceptance. A consumer pins
this repository by full commit SHA, supplies a tab-separated contract, and
runs the verifier against the finished repository or artifact tree.

## What the deterministic kernel checks

- narrative synchronization: canonical script text, voiceover input text, and
  caption text remain byte-identical;
- asset provenance manifest schema and nonempty required attribution fields;
- workflow source policy: rejection of the `continue-on-error` key and lexical
  `||` / `set +e` bytes in run scalars; full-SHA action pins; explicit PR-head checkout for primary source
  when exact-head evidence is required; and event-scoped coverage of critical paths;
- language boundaries, including detecting shell files mislabeled as Grease.
- evaluation-case manifests with explicit objectives, oracles, evidence,
  provenance, variants, holdout splits, trial counts, and blocking status.
- runtime evidence scoped to the exact process, job, service, or actor under
  test, with positive effects and fatal markers judged in that same scope.

Every required assertion has a good contract fixture and a targeted known-bad
fixture in `tests/cases.tsv`. The self-test audits that coverage mechanically;
adding an assertion without a unique diagnostic and matching bad fixture makes
CI fail.

## ICK-or-NDK build policy

The reusable `build-toolchain-v0` contract makes each compile/link choice
explicit. Each maintained compile/link stage records a row in
`ci/build-toolchain.tsv` with these fields:

`build_id<TAB>target<TAB>toolchain<TAB>ick_revision<TAB>ick_status<TAB>ick_evidence`

`toolchain` is exactly `ick` or `ndk`. Every row pins the exact 40-hex ICK
revision against which the choice was made. An ICK row must say
`ick_status=qualified` and cite qualification evidence. An NDK row must say
`ick_status=gap:<specific capability gap>` and cite durable evidence for that
gap. A valid NDK row emits an `ick-gap` record during verification so a green
build cannot hide why ICK was not used. A multi-stage build may therefore have
both ICK and NDK rows when different stages genuinely use them.

The contract deliberately has no generic compiler fallback. If ICK is not
qualified and NDK cannot target the build, the build is blocked until the ICK
capability exists; the policy does not relabel another compiler as compliance.

## Pull-request merge verdicts

The `merge/` contract produces a fail-closed verdict from ten plain TSV files:
exact PR/topology state, checks, dependencies, evidence receipts, scope,
exact-artifact consumption, merge authority, blockers, scheduled-workflow
reality, and job completion. The authority receipt is bound to the repository,
PR number/title, exact head and base, prospective patch, changed paths, intent
record, and the human text or task context that established authority. The
receipt separately records the human actor, authority-source kind, stable source
identifier, and source role, so an acknowledgement cannot be relabeled as an
explicit merge instruction merely by changing `authorization_kind`. An
ambiguous acknowledgement may continue a task that already authorizes merging;
it cannot create merge authority when the surrounding task did not provide it.
Unresolved objections still fail closed.

The verdict prints exact-head checks as
`PASS|FAIL|CANCELLED|SKIPPED|ABSENT|STALE|UNKNOWN`. Receipts bind source and
build commits, artifact hashes, target/evidence class, provenance, and execution
result, so QEMU cannot satisfy a physical-phone requirement, a handwritten
oracle cannot satisfy compiler generation, and packaging cannot satisfy
execution. Receipt claims themselves use `PASS|FAIL|NOT_VERIFIED`; absence of
evidence is not a product failure.

Run `merge/pr-verdict.sh SNAPSHOT_DIRECTORY`; see
[`docs/merge-authorization.md`](docs/merge-authorization.md) for the schemas and
collection rules.

`merge/collect-verdict.sh OWNER/REPOSITORY PR POLICY_DIRECTORY OUTPUT_DIRECTORY`
is the repository-owned live path. It resolves the PR head, live base, merge
tree, prospective first-parent patch, changed paths, active ruleset contexts,
Actions runs/jobs, checkout witnesses, dependencies, scheduled runs, and
contextual-authority provenance before invoking the same deterministic
verifier. Repository policy supplies semantic scope, evidence requirements,
durable blockers, completion state, and Cockswain's authority receipt; the
collector does not infer them from GitHub or conversation text.

For the ordinary operational question before final authorization, run
`merge/state.sh SNAPSHOT_DIRECTORY`. Its six-file observation contract emits
either one `READY` row or a small table of typed blockers with concrete objects
and next actions. It preserves `NOT_VERIFIED`, classifies conflicts separately
from CI, distinguishes target-branch/upstream/transient failures, and keeps
informational followers from becoming merge gates. See
[`merge/state/README.md`](merge/state/README.md).

`merge/collect-github.sh` builds that smaller operational snapshot with four
bounded API reads.
`merge/collect-set.sh` evaluates a TSV population in one command and shares
live-base/baseline responses across PRs in the same sweep.

`merge/collect-account.sh OWNER REGISTRY.tsv OUTPUT_DIRECTORY` discovers every open
PR authored by that account across repositories visible to the credential, maps registered repositories
to their merge policies, and feeds the managed set through the same exact-state
collector. Unregistered PRs remain visible as `UNMANAGED`; age is not treated as a
blocker or a reason to close work.

The collector writes `collection.tsv` as `COMPLETE` only after every search page
and managed result has been collected. It rejects incomplete API results,
more than 1,000 reported results, missing or malformed fields, changing totals,
short pages, duplicate PRs, and failed managed collection. The record binds the
reported/discovered counts and SHA-256 hashes of `managed/results.tsv` and
`unmanaged.tsv`. Starting a refresh invalidates the previous completion record.
Run `sh tests/merge-account.sh` for the adversarial discovery checks.

The version 2 scope follows the author across repository owners, including
organization transfers and upstream contributions. It does not infer ownership
or permission to merge from authorship. Repositories without a matching policy
remain `UNMANAGED`; transferred repositories must use their current name in the
policy registry. PRs by other authors and resources hidden from the API credential
remain outside this scope. GitHub search is
not an atomic snapshot; matching counts cannot prove that no work changed
during collection. The record establishes a validated collection in that scope,
not current merge authority. Cockswain requires this record before reporting
that the collected scope has no open PRs. Version 1 owner-only output must be
recollected: its narrower scope can omit outstanding work after a transfer.

`merge/retire-ready.sh OUTPUT_DIRECTORY` lists the PRs whose collected state is
`READY`. With `--apply`, it re-runs the exact-state classifier immediately before
each merge and merges only heads that are still `READY`. Because `READY` already
requires valid merge authority as well as current checks, evidence, dependencies,
followers, and draft state, this is the mechanical retirement path rather than a
second heuristic merge decision.

## Workflow trigger integrity

The [branch migration tests](tests/branch-migration/README.md) exercise
Cat Food with fresh and previously narrow clones, compare default-branch
filters and checkouts, and run consumer fixtures against exact policy pins.
The separate qualification checks expose incompatible updates and policies
outside the default history.

A semantic check is only protective when changes to the implementation it
asserts can actually trigger the workflow. The shared
`workflow-integrity-v0` contract already provides event-scoped
`yaml_paths` checking: consumers keep a repository-specific list of critical
paths and the contract rejects omitted, negative, commented, or misplaced path
entries. `yaml_primary_checkout_ref` also rejects the default synthetic
pull-request merge checkout when the contract requires the primary repository to
use the explicit PR-head expression. If the material dependency set is broad or difficult to maintain,
prefer an unfiltered `pull_request`/push trigger over a narrow filter that can
leave production changes untested.

The reusable parsing and diagnostics belong here in `ai-ci`; consumer
repositories should keep only their own critical-path lists, fixtures, expected
results, and workflow wiring.

See [supported workflow source](docs/workflow-source.md) for the shared reader,
exact-checkout compatibility entrypoint, diagnostics and source-only limits.
The core action separately captures selected-case process observations and
passes them to the existing stage-verdict checker. Source-policy acceptance
alone never establishes arbitrary command execution or failure propagation.

## Finished-video acceptance

The optional `video/` action tests the encoded artifact, not a renderer's source
or a metadata sidecar. It uses FFmpeg to prove that the whole file decodes and
FFprobe to check declared dimensions, duration, frame rate, audio policy, codec,
and pixel format. A contract can also compare two decoded frames inside an
explicit rectangle using mean absolute RGB error. That supports narrow claims
such as “this plot changes during the build” and “this region holds at the end”
without making either behavior a universal style rule.

Its self-test generates real MP4 files at runtime. There is one targeted bad
video for every diagnostic, and CI requires each bad video to fail first at the
intended assertion. See [`video/README.md`](video/README.md) for the contract
format and [`docs/shorts-render-observations.md`](docs/shorts-render-observations.md)
for the incident analysis that determined this boundary.

## F-Droid release acceptance

The optional `fdroid/` action verifies commit-bound receipts from the actual
F-Droid release path. It pins source, fdroiddata, fdroidserver, and the
buildserver image; requires the current metadata, scanner, build, policy, APK,
and install witnesses; opens the finished APKs to check their ZIP and native ABI
contents; and compares two clean F-Droid rebuilds byte-for-byte. Upstream-signed
contracts additionally require F-Droid's signature-copy reproducibility result
and the expected signing key.

Candidate, submitted, and published profiles remain separate so a successful
local build, an open fdroiddata merge request, or a successful status query
cannot be mislabeled as store acceptance. See [`fdroid/README.md`](fdroid/README.md)
for the receipt schema, ABI-split rules, current official-check mapping, and the
manual-review boundary.

## Current Android release shelves

The optional `release-shelf/` action keeps a consumer-owned current-artifact shelf synchronized with GitHub releases. It scans a declared repository population, verifies APK ZIP structure, classifies APKs from their actual native-library ABIs, validates DEX magic, and can inspect explicitly named DEX-producing release archives. The resulting manifests preserve repository, release, asset/member, SHA-256, byte count, ABI, and source URL.

The action changes only the consumer working tree; the consumer decides when to commit it. Collection is artifact/provenance evidence only and is not installation, launch, runtime, emulator, or physical-device acceptance. See [`release-shelf/README.md`](release-shelf/README.md).

## Hostile-web ingestion acceptance

The optional `ingestion/` action owns a ten-case hostile-input corpus and a
machine-readable seven-stage receipt. It keeps input acquisition, network,
decompression, decoding, HTML recovery, document construction, and downstream
extraction separate; rejects a later success after the first real failure; and
requires `SKIP` to say why the stage did not run.

An implementation-under-test receipt must name its executable and exact source
revision, state `fallback=none`, and match a frozen observer-owned invocation
bundle for the approved selection and current attempt. The old `execve` text
serves as a historical naming audit. See [`ingestion/README.md`](ingestion/README.md)
for the host fixture profile and current `document_log_subset_v0` boundary.

The optional [`stage-verdict/`](stage-verdict/) action maps owner receipts into
lossless stage and attempt verdicts. It preserves raw process fields and invalid
evidence classes, keeps diagnosis `UNKNOWN` unless an owner supplies separate
causal evidence, and computes the first required failure without erasing
independent successful scope or dependent `NOT_RUN` stages. The ingestion action
exercises the first native mapping; Kitchen and Flexible Pipes mappings remain
pending their owner schemas.

The [Cat Food upgrade action](catfood-upgrade/README.md) tests a required
operation independently of the submitted report. It observes migration on an
existing installation, runs the replacement command and checks that user files
survive. The phone and tablet profiles run as Linux host fixtures.

## Idriç bounded orthogonal-core acceptance

The optional [`idric-orthogonal/`](idric-orthogonal/) gate pins one exact Idriç
revision and reruns the compiler-owned unified higher-mathematics receipt plus
its independent exact R128 oracle.  Its machine-readable output is explicitly
`BOUNDED_GREEN`: backend handoff, target execution, certified sphere action,
arbitrary transforms, and numerical algorithm choice do not silently inherit
`PASS` from the closed R128 sample.

## Merge authorization

The optional `merge/` action is the fail-closed authorization layer for routine
PR merges. It consumes snapshots of the live base/stack graph, observed checks,
dependency revisions, receipts, scope provenance, and exact-artifact consumer
trace. It rejects stale or synthetic-head evidence, skipped or missing checks,
check-name collisions, moving refs used as exact dependencies, evidence-class
promotion, inherited scope, and rebuild fallback. See
[`docs/merge-authorization.md`](docs/merge-authorization.md).

## Run locally

The video and F-Droid sources use `÷`. Their commands below require `ICK` to
name the qualified native ICK compiler at
`c61e448251744a2f40ad743ebef1a027bdcd2f9d`; the maintained `ick-host` action
exports that executable and its native scalar runtime flag. Keep that declared
runtime boundary when reproducing the commands locally.

```text
"$ICK" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 -o /tmp/aici src/aici.c
/tmp/aici self-test tests/cases.tsv
/tmp/aici suite tests/good-suite.tsv .

AICI_BIN=/tmp/aici sh tests/merge-workflow-head.sh merge/check-workflow-head.sh

"$ICK" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 -o /tmp/aici-video src/aici_video.c -lm
"$ICK" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 -o /tmp/aici-video-fixtures video/tests/make_video_fixtures.c
/tmp/aici-video-fixtures /tmp/aici-video-test-data
/tmp/aici-video self-test video/tests/cases.tsv /tmp/aici-video-test-data

"$ICK" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 -o /tmp/aici-fdroid src/aici_fdroid.c
"$ICK" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 -o /tmp/aici-fdroid-fixtures fdroid/tests/make_receipt_fixtures.c
/tmp/aici-fdroid-fixtures fdroid/contracts/native-upstream-v1.example.tsv /tmp/aici-fdroid-test-data
/tmp/aici-fdroid self-test /tmp/aici-fdroid-test-data/cases.tsv
```

Those are direct compiler and verifier invocations, not a Bash- or
Python-authored command layer.

## Use from another repository

After checking out the consumer repository, use the action at a full commit
SHA:

```yaml
- uses: isomorphisms/ai-ci@0123456789abcdef0123456789abcdef01234567
  with:
    suite: config/ai-ci.suite.tsv
    root: .
```

Do not copy the placeholder SHA. Pin the exact reviewed commit.

For a finished video:

```yaml
- uses: isomorphisms/ai-ci/video@0123456789abcdef0123456789abcdef01234567
  with:
    contract: ci/short.contract.tsv
    root: media
```

The runner must provide `ffmpeg`, `ffprobe`, and a C17 compiler. The example
contract is intentionally fixture-sized; consumers should copy its operations
and set project-specific dimensions, timing, audio, and frame regions.

For an F-Droid release receipt:

```yaml
- uses: isomorphisms/ai-ci/fdroid@0123456789abcdef0123456789abcdef01234567
  with:
    contract: ci/fdroid-release.contract.tsv
    receipt: out/fdroid/receipt.tsv
    root: out/fdroid
```

The runner must provide `sha256sum`, `unzip`, and a C17 compiler. The action
verifies evidence and finished APK bytes; the receipt-producing job must run the
pinned F-Droid tools, reject mutable build inputs, inspect Fastlane's
code-quality report, and preserve the independent logs. Its trusted caller must
also anchor the contract's source revision to the release ref or CI event.

## Limits

The deterministic checks cannot decide whether an explanation is
mathematically insightful or whether an obscure remembered source is the
intended one. The video probe cannot infer whether a changed region changed for
the right semantic reason, and the Grease contract proves declared invocation
rather than a working Grease runtime. The roadmap adds source packets,
artifact freshness, executable renderer probes, and grounded semantic review
without allowing those softer checks to override a deterministic failure.
The F-Droid verifier cannot infer copyright ownership, license compatibility,
privacy behavior, anti-features, or game functionality. It requires explicit,
source-bound witnesses for those reviews and never lets them override a failed
deterministic check; F-Droid maintainers retain the final inclusion decision.

## Trust boundary

Contracts and suites are executable policy, not a sandbox. Keep required policy
in a trusted, reviewed location. Do not run PR-controlled contracts in a
`pull_request_target` or other secret-bearing job. Path checks reject literal
`..` segments and matching final-component symlinks, but do not claim complete
filesystem confinement through a symlinked root.

The v0 Action requires a POSIX runner with a C17 `cc`; CI currently exercises
Ubuntu 24.04. Native Windows runners are not yet supported.

See `docs/evaluation-protocol.md` for the normative evaluation method,
`research/llm-failure-modes.md` for the empirical basis,
`research/repository-context-methodology.md` for the boundary among retrieval,
in-context learning, training, and constrained decision state, and
`docs/failure-ledger.md` for the reconstructed incident classes. The next
contracts are in `docs/roadmap.md`.
