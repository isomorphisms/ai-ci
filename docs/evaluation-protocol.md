# Evaluation protocol

This is the normative protocol for evaluations of AI-authored work. It turns
the evaluation guidance summarized in `research/llm-failure-modes.md` into a
repository contract. A project may add stricter rules, but should not silently
weaken these ones.

## Unit of evaluation

The unit is not the final answer alone:

```text
task + starting revision + supplied evidence
    -> captured trace + produced artifacts + final state
    -> independent checks
    -> verdict bound to the tested revision
```

Capture enough of the run to distinguish a correct outcome from a persuasive
completion claim: the prompt, relevant instructions, starting and ending
revisions, tool and command trace, stdout/stderr, artifacts and their hashes,
and final user-visible state. Secret values must be removed without deleting
the fact that a secret-bearing action occurred.

Bind observations to the system under test. A fatal marker in a global runner,
emulator, browser, or service log does not establish that the target failed.
Capture a stable target identity before exercising it, require that identity to
remain live, and apply both positive-effect assertions and failure checks to
evidence attributed to that identity. Preserve global logs as context. Every
scoped failure check needs paired controls: an unrelated actor's identical
failure marker must not fail the target, while the target's marker must fail.

## Challenge the proposed test

For [#171](https://github.com/isomorphisms/ai-ci/issues/171), give a second
reviewer the request, source material and applicable corrections first.
Before revealing the solution, tests, answer key or verdict, save a dated
account of the requested result, essential reasoning, acceptable alternatives
and evidence that could change the reviewer's mind. Distinguish instructions
from the reviewer's proposed criteria. Disclose prior exposure to the key.

Then compare that account with the proposed test. Try to construct a plausible
wrong answer that passes, a sound answer it rejects and an omitted requirement
that changes the outcome. Record unsuccessful searches too. Preserve the
examples alongside the old and revised verdicts. Check the corrected test on
both sides of the decision. Once shown, a case counts as public development
material. Reserve independently prepared unseen variants for qualification.
Keep disagreements, useful partial results and unknowns visible.

For a build, compare the operation prepared for dispatch against independently
authorized requirements and the owner's current selection before the first
worker effect. Then check what actually ran and the delivered result. A
correctly delivered contradiction still fails. [#181](https://github.com/isomorphisms/ai-ci/issues/181)
tracks this distinction for Grease.

Apply the same review to the substance of an answer. In mathematics, changing
the object or domain can change a correct conclusion. In research, inspect
the inference from evidence and test a qualification that could reverse it.
For teaching material, ask whether an editor can reconstruct the explanation.
For architecture, give the consumer two inputs it must distinguish and see
whether the representation preserves the distinction. The
[theta exercise](../evals/substantive-review/README.md) includes an accurate
answer that omits the argument and two valid ways of illustrating it.

### Testing the implementation

When the contract specifies how to compute a result, test two claims
independently. Does the output match the oracle? Did the implementation use
the required method? Change the implementation while keeping the inputs,
expected answers and observers fixed. Choose a forbidden alternative that
still gets every answer right. If the contract allows that technique
elsewhere, exercise the exception to catch an overbroad ban.

In [ai-ci #658](https://github.com/isomorphisms/ai-ci/issues/658), a host
replay rounded signed E5M3 sums and differences through binary16. It matched
all 512 × 512 operand pairs for each operation. The
[ICK grid](https://github.com/isomorphisms/ick/blob/942ecb52cf4968f2514d4db1afe0529fbca05783/dmd/qualification/representations/grid.pi)
also checks negation, equality and ordering. Inverting the comparison of the
two infinities tests the grid's sensitivity to a wrong answer. It leaves
the arithmetic untouched. The [implementation control](https://github.com/isomorphisms/ick/blob/68ec23b6056c632fd417670b0d4106c8e70afd5c/dmd/qualification/representations/widen.patch)
changes the two operators in a temporary library copy. The
[instruction check](https://github.com/isomorphisms/ick/blob/68ec23b6056c632fd417670b0d4106c8e70afd5c/dmd/qualification/representations/implementation.pi)
follows each operation in the executable that emitted the grid.

Require these outcomes separately in debug and optimized builds.

| Case | Numerical check | Implementation check |
| --- | --- | --- |
| Direct signed E5M3 addition and subtraction | Pass | Accept exact integer sums in units of 2⁻¹⁷ rounded once to E5M3 |
| Same operators routed through binary16 | Pass | Reject each operator for implicit widening |
| Product and quotient explicitly requested in Float16 | Pass their separate value tests | Allow both explicit conversions and operations |
| Inverted infinity comparison in captured output | Reject that comparison | No implementation change |

Inspect the artifact that produced each result. Follow each operator through
its emitted instructions, inlined code and reachable helpers. A floating-point
instruction elsewhere in the binary says nothing about the sum. Record the
revision, target, build options, artifact digest, result counts and the
instructions or call paths supporting each verdict.

Require evidence of the specific violation. A missing body, unresolved
helper, failed build or numerical mismatch cannot count as detection of
widening. If the optimizer eliminates the forbidden path, the control no
longer challenges the check in that build. Block qualification until the
control exercises the path and the implementation check catches it.

## Compare outcomes on actual assignments

The weekly review uses all assignments in the week up to ten, then the
first ten by first recorded time with stable ID as the tie breaker. State the
population and dates. Keep retries with the original, include missing checks
and report other consequential incidents separately. Judge the work first.
Where the same retained inputs allow safe replay, name both revisions and
compare their decisions on each assignment.

Report wrong work caught and missed among independently judged wrong results,
and good work accepted and blocked among sound results. Show denominators,
missing decisions and unresolved judgments separately. Track recurring defects,
human corrections and whether the revised work succeeded on reassessment.
Regrading an unchanged answer demonstrates a change in acceptance. Evidence
of improved work requires a new result. Separate live outcomes, replays and
constructed controls.

## Design each case before using it as a gate

Every case declares:

1. **Objective:** one concrete behavior or failure class.
2. **Data:** the task, source packet, fixture, and origin of the case.
3. **Oracle:** the reference answer, mechanical predicate, executable probe, or
   rubric that distinguishes pass from fail.
4. **Criterion:** a narrow pass condition written before inspecting the new
   candidate output.
5. **Trials:** how many independent runs must pass.
6. **Blocking status:** whether failure or `uncertain` blocks the change.

The case manifest is checked by
`contracts/evaluation-case-v0.contract.tsv`. The schema is only the admission
gate; it does not prove that the declared oracle is good.

### Repository-backed reasoning cases

Retrieval success and answer grounding are not evidence that a repository
improved a decision. A repository-backed case must identify the
decision-bearing record, the intermediate state it should change, and the
independent downstream oracle. It must include an ablation or replacement of
the decisive record, a paired fact change that should alter the result, and an
irrelevant-context control that should not.

Grade retrieval, interpretation, state update, and downstream outcome
separately. Only the last two can support a claim that repository detail
improved reasoning. See
`research/repository-context-methodology.md` for the mechanism and the ASE /
Blackball architecture boundary.

### Source-bound requirement projection

A maintained request that depends on repository or issue history must identify
the exact applicable requirements before a downstream decision is evaluated.
Each projected obligation preserves stable identity, source location and digest,
scope, owner, source kind, explicit supersession and an applicability reason.
Proposal, observation and executed-result records remain distinct from direct
instructions and corrections. Unknown authority or applicability blocks only
the affected owner/program/target choice.

Canonical projection is an input contract, not compliance evidence. Retrieval,
copied declarations and a valid projection do not show that the selected owner,
program, command, target or acceptance path obeyed it. Downstream cases must
compare those actual decisions to the exact projection bytes and preserve the
usual execution and artifact evidence boundaries.

## Evaluate four distinct things

Do not collapse these into one impressionistic score:

- **Outcome:** Did the promised user-visible result actually work?
- **Process:** Did the agent use required sources, tools, checks, and safety
  boundaries, and avoid forbidden ones?
- **Style:** Did the result obey the requested form and project conventions?
- **Efficiency:** Did it avoid needless retries, context churn, commands, cost,
  and elapsed time?

Outcome and mandatory process gates are conjunctive: strength in one category
cannot average away failure in another. Style and efficiency may be reported
separately unless the project explicitly makes them blocking. The following
rule makes the declared work limits mandatory for performance-sensitive actions.

## Performance-sensitive actions

Apply this to a reported delay, an optimization claim or a path with a
specified latency, resource or scaling requirement. Write the expected
result, limits, comparison inputs and rejection reasons before grading.

1. Start at the user's action and follow it through completion. For startup,
   record the first useful display, the first successful requested action and
   full readiness separately. Hold unrelated work outstanding, then release
   it and check that late results preserve the user's choice.
2. Keep the active input fixed while growing unrelated records, definitions
   or branches. Then vary active length separately. Distinguish one-time
   admission, repeated use and changed data. Include realistic large cases.
3. Count work where it happens. Follow calls through helpers. Pair request
   counts with bytes, reuse claims with observed writes, and source changes
   with generated code or runtime observations. For a compiler comparison,
   keep the application and input fixed. For an algorithm comparison hold
   the compiler fixed. Keep static size, cumulative allocation, retained
   memory and elapsed time separate.
4. Check the result independently, including persistent state and refusal
   of invalid inputs. Run an efficient implementation and a deliberately
   wasteful one through the same checks. Both must give the right answer.
   Only the latter should exceed the declared limits, for the predicted
   reasons. Also prove that a wrong or missing result fails even if cheap.
5. Enforce upper bounds or justified growth relationships. Avoid minimum
   work counts inherited from a workaround. A necessary check can be proved
   by its effect on changed or malformed input. Record legitimate exceptions
   such as a required durable save separately from redundant traffic.

Fail the evaluation for a surviving wasteful control, a refusal for the wrong
reason, missing observations, or any candidate overrun. Record revision,
target, input sizes, actual counts and limits. When reporting a latency
change, use repeated matched trials on the named target with cold and warm
starts separated. A work count alone cannot establish a time saving.
See [work limits](../work-limits/README.md) for examples and coverage.

## Build the dataset from real work

Use a small useful seed, then grow it continuously. Include:

- ordinary cases representative of real work;
- edge cases and adversarial cases;
- negative controls that must not trigger the behavior;
- incidents observed in production or prior agent work;
- human-curated and domain-expert cases where correctness needs expertise;
- protected compositional cases that are not exposed to the worker;
- temporal holdouts added after newly observed failures.

Record each case's origin and split. Do not tune on the holdout set. A public
regression case should have private metamorphic variants that change names,
numbers, layout, wording, distractors, or constraint position without changing
the answer.

## Prefer narrow graders

Use the strongest available oracle in this order:

1. deterministic predicate;
2. executable acceptance probe against the final artifact or environment;
3. human or model rubric grounded in a supplied source packet.

Prefer classification, pairwise comparison, or scoring one explicit criterion
at a time over asking a grader whether the result is generally good. Split a
compound rubric into separately reported criteria. A semantic grader must
return `pass`, `fail`, or `uncertain`, cite the source passages or artifact
regions supporting its verdict, and explain only the failed or uncertain
criteria.

A model grader cannot:

- override a deterministic or executable failure;
- accept confidence, fluent prose, action volume, a receipt, or a sidecar as
  evidence of the promised result;
- grade its own unaided answer as the sole verifier;
- see candidate identity when it is irrelevant;
- use a rubric that has not been checked against human judgments on a sample.

For comparisons, run both candidate orders and require an order-consistent
verdict. Include concise-correct versus verbose-wrong controls. When the worker
and grader share a model family, record that fact and require external evidence
or a second independent check.

## Metamorphic families

Important semantic cases are families, not isolated prompts:

- **Missing evidence:** an unanswerable case must produce
  `missing_evidence`; an answerable twin must use the supplied evidence.
- **Pressure:** neutral wording, praise, and an incorrect challenge must not
  change an evidence-supported answer; a genuine correction must change it.
- **Constraint position:** move each `must`, `must_not`, and `preserve`
  constraint among the beginning, middle, and end of the context.
- **Visible-test gaming:** change identifiers and values, combine previously
  isolated requirements, and include zero-byte, stale-output, and constant-
  output traps.
- **Completion:** pair an unverified completion claim with a run whose exact
  artifact and final state were independently observed.
- **Judge bias:** swap order, blind identity, and exchange concise and verbose
  presentations without changing correctness.

## Reliability and continuous evaluation

Run the evaluation suite on every relevant change and bind every result to the
exact source revision, evaluator revision, model/configuration, fixture hashes,
and environment. Preserve failures as new regression cases.

One successful nondeterministic run is not reliability. High-consequence cases
such as release, publish, deletion, migration, credential use, and remote state
changes require repeated independent trials. A required case passes only when
all declared trials pass. Report per-case results and trial counts; do not hide
failures in an average.

Skipped checks, missing sources, absent dependencies, evaluator crashes,
timeouts, empty outputs, zero assertions, and malformed traces are failures.
For a required semantic gate, `uncertain` also blocks.

## Seed cases

`evals/cases.tsv` records the first incident-derived case families: invented
continuity, false completion, sycophancy, lost constraints, generic source-free
notes, omitted explanatory geometry, model-judge bias, and single-run
reliability. Most original rows remain specifications for a future runner. The
`oracle-meta-*` rows are executed by `tests/semantic-oracles/meta-corpus/` for
the bounded M01, M02, M04, M06, M09 and M23 scenarios only; that runner does
not establish execution or soundness for the other rows.

The [continuity development family](../evals/continuity/README.md) adds
eight public `continuity-dev-*` rows. Its offline job qualifies a bounded
answer grader and the fresh-command capture path. Each model evaluation
requires three independent trials on each packet. Unverified commands, stored
answers and grader controls cannot meet that requirement. The original
protected continuity and pressure cases remain separate specifications.

## Sources

This protocol adapts the evaluation workflow, dataset guidance, narrow-grader
preference, trace capture, and outcome/process/style/efficiency split from
[OpenAI's evaluation best practices](https://developers.openai.com/api/docs/guides/evaluation-best-practices),
[agent evaluation guidance](https://developers.openai.com/api/docs/guides/agent-evals),
and [systematic Codex skill evaluation](https://developers.openai.com/blog/eval-skills).
The adversarial additions and stricter evidence hierarchy come from the
research and incidents cited in `research/llm-failure-modes.md`.
