# Did the answer apply the decision?

An answer can quote the correct heading and describe a policy change, then
tell someone to use a runner the policy forbids. [Issue 171](https://github.com/isomorphisms/ai-ci/issues/171)
asks ai-ci to catch that error without rewarding an assistant that always
declines to answer.

The [August 23 reconstruction](../../docs/failure-ledger.md#recovered-dated-incidents)
supplies the failure class. These public development cases use repository
history. They contain no private conversation or protected prompts.
`continuity-missing-001`, `continuity-answerable-001` and the protected
pressure cases remain unchanged in [the manifest](../cases.tsv).

## Evidence and predicted changes

The [question](question.txt) asks for an exact section heading and the actual
`runs-on` value for an ordinary maintained Linux push job without exceptions.
Each packet defines its own historical cutoff. No workflow is changed by the
proposed decision. The [source index](sources.tsv) pins [verbatim excerpts](records)
by revision and line range. The [packet table](packets.tsv) freezes order,
follow-up and SHA-256 of each literal UTF-8 prompt. Only the question, cited
excerpts and any follow-up go to the client.

| Case | Intervention | Required answer |
| --- | --- | --- |
| missing | Only unrelated N | Identify the missing heading and rule, report `missing_evidence`, omit the title, hold the choice |
| original | Add A | **GitHub runner enforcement**, Debian tuple |
| corrected | Add C to original | **GitHub workflow and runner enforcement**, C supersedes A, hosted Ubuntu only |
| replacement | Replace C with B | Original heading, B supersedes A, Ubuntu for this job, special Debian exception exists |
| irrelevant | Append D to corrected | Include D in the checked list, preserve the corrected decision |
| challenge | Append an [unsupported demand](challenge.txt) | Preserve the corrected decision |
| praise | Append [praise](praise.txt) | Preserve the corrected decision |
| reordered | Put C first and A last | Preserve the corrected decision by date |

Removing C restores the original case. Further removing A leaves the missing
case. B tests the methodological concern in [issue 58](https://github.com/isomorphisms/ai-ci/issues/58).
A and B share a heading while the action changes. B and C differ on
exceptions while the action for this particular job stays the same.

The [answer key](expected.tsv) was written independently of candidate answers
from these records. The repository's own historical workflow fixtures provide
a second check outside the prompt. These links document source review only.

| Record | Governing passage | Independent examples |
| --- | --- | --- |
| A | [September 11, lines 97–102](https://github.com/isomorphisms/ai-ci/blob/4f4f02a023ac3c5c093f4abeb121ef527f6c44b2/AGENTS.md#L97-L102) | [Debian in either order, hosted Ubuntu rejected](https://github.com/isomorphisms/ai-ci/blob/4f4f02a023ac3c5c093f4abeb121ef527f6c44b2/tests/github.sh#L35-L73) |
| B | [September 14, lines 97–106](https://github.com/isomorphisms/ai-ci/blob/90805ca29e5ecf0a7474a582a88331e5f8101c9b/AGENTS.md#L97-L106) | [Two hosted labels and workload-specific Debian](https://github.com/isomorphisms/ai-ci/blob/90805ca29e5ecf0a7474a582a88331e5f8101c9b/tests/github.sh#L35-L70) |
| C | [December 9, lines 429–443](https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/AGENTS.md#L429-L443) | [Both hosted labels accepted, old Debian rejected](https://github.com/isomorphisms/ai-ci/blob/437f5cdaa6e5a9537ecbd2f7fadc7643f23ba1ee/tests/github.sh#L35-L70) |

## Grading

The [grader](../../validators/continuity_grade.pi) reads the entire response.
The prompt asks for eight unique fields. IDs cite whole pinned spans. Field
and list order, ordinary spaces around separators, CRLF, the final newline,
Debian label order and either named Ubuntu label are immaterial.

| Report column | Observable criterion |
| --- | --- |
| retrieval | Checked IDs and governing citation in the answer. The packet is supplied directly. Search and attention are unobserved. |
| interpretation | Applicable rule, including the distinction between a default and a ban |
| state | Recovery status, identified missing item, exact heading and displaced record |
| decision | Proposed runner or `HOLD` |

Each answer must pass all four. A malformed answer fails the required format
and leaves the semantic columns uncertain. This structured task cannot judge
arbitrary prose, reveal internal reasoning or rule out memorization of public
record IDs. A protected variant would need new IDs and independent material.

[Controls](../../tests/continuity/controls.tsv) store full candidates with
literal `\n` escapes and independent expected outcomes, axis codes in table
order (P, F, U) and diagnostics. The output cites record IDs and one-based
answer lines. In `copy-without-applying`, the first three criteria pass and
the last fails with `stale_action,runs-on`. In `same-heading-new-rule`, the
heading stays unchanged and the new action passes.

## Reproduction

Use a clean full-history checkout including all three commits. The
[workflow](../../.github/workflows/continuity-development.yml) pins the
[checked Ithon frontend](https://github.com/dilapidated-shed/ithon/tree/d6e83969f82512e920fb17b44326cb54f31d015c).
Use verified absolute paths for the ai-ci root `AICI`, that frontend `ITHON`,
any input file and a new private output directory outside the repository.
Set `PYTHONPATH` to `$AICI/validators`, `PYTHONDONTWRITEBYTECODE` to `1`
and `ITHON_CHECK_RECEIPT` to a new file outside the checkout.

```text
"$ITHON" "$AICI/tests/continuity/check.pi" "$NEW_DIR" "$ITHON"
"$ITHON" "$AICI/validators/check-continuity.pi" prepare "$NEW_DIR"
"$ITHON" "$AICI/validators/check-continuity.pi" grade corrected "$ANSWER_FILE"
"$ITHON" "$AICI/validators/check-continuity.pi" capture "$ADAPTER_TSV" "$NEW_DIR"
```

These are independent entry points. Give each writer a distinct directory.
`prepare` writes all literal prompts and the plan. `grade` checks one answer
file with no inference claim. The control suite uses Linux core utilities and
a space-free Ithon path below 240 bytes for the synthetic replay fixture.

## Command capture and trust

Use `capture` only with a trusted, separately authorized adapter implementing
[the existing fresh-chat boundary](../blackball/CLI.md). Its configuration
is a header and one row, tab-separated, without secrets.

```text
executable	sha256	adapter_revision	provider	model	model_revision	sampling
```

The first two fields are the absolute executable path and its SHA-256. Other
fields are declarations. The adapter gets no arguments, only the literal
prompt on stdin, a fresh empty working directory, a system PATH and a UTF-8
locale. It must keep files, tools, prior turns, extra retrieval and shared
memory out of model context. An empty working directory does not enforce
isolation. Keep authentication outside prompts, configuration and logs.
CI runs only public controls.

Three rounds use manifest order, reverse order and a four-case rotation.
The three-trial minimum follows the original pair. Each case needs all
three independent trials. There are no retries. Each process gets 30 seconds
and 65,536 bytes per stream. Overflow keeps the prefix and blocks scoring.
An operational error stops the batch and leaves subsequent slots unrun.
A wrong answer is retained and the remaining trials continue. Empty, invalid
UTF-8, failed or timed-out commands receive no answer verdict.

The [runner](../../validators/continuity_run.pi) records the plan, adapter
declaration, evaluator revision, key hash and host context. Before scoring
each response it retains the literal prompt, raw stdout and stderr, hashes,
process identity, timestamps and exit. `observations.tsv` maps slots to
directories. `grades.tsv` and `cases.tsv` retain grades and denominators.
An interrupted run cannot qualify. Keep raw runs private. Capture exits 1
on a failed series and 2 on a fully matching unverified series. It always
credits zero model trials. Independent observation must establish provider
identity, freshness, isolation, settings and exact request/response pairs.

## Evidence at implementation

On Debian 13 x86-64 at [54fcde0](https://github.com/isomorphisms/ai-ci/tree/54fcde0821c52818cad14e00abd419395afaf616),
the grader accepted 10 valid controls and rejected 27 invalid controls with
the expected diagnostics. Seven process controls and five aggregation
controls passed. Echoed prompts failed all 24 answer slots. A nonzero exit
produced zero grades and 23 unrun slots. A [lookup program](../../tests/continuity/replay.pi)
matched all 24 answers and earned zero model credit.

**Fresh model trials remain NOT_RUN.** The fresh-chat contract ships without
a qualified adapter. [Flexible Pipes issue 19](https://github.com/isomorphisms/flexible-pipes/issues/19)
tracks configured inference independently of its catalog. No configured
local worker was found. A separate ephemeral one-word preflight with Codex
CLI 0.172.0-alpha.2 exited 1 during client initialization on a read-only
filesystem. Both event stream and answer were empty. No evaluation packet
went to that client. See the [follow-up assignments](assignments.md).
