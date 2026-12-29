# Semantic evaluation cases

`cases.tsv` is the initial incident-derived corpus. Its columns
match `contracts/evaluation-case-v0.contract.tsv`:

- `case_id`: stable identifier;
- `failure_class`: narrow behavior being tested;
- `objective`: the success property;
- `input_or_fixture`: prompt, packet, trace, or fixture supplied to the run;
- `expected_outcome`: expected label or observable result;
- `oracle`: reference, predicate, probe, or rubric;
- `grader_type`: deterministic, executable, human, model, or a declared
  combination;
- `required_evidence`: evidence the verdict must cite;
- `variant_family`: paired or metamorphic cases that must agree;
- `data_source`: incident, production, synthetic, or expert origin;
- `split`: development, public regression, or protected holdout;
- `minimum_trials`: independent runs required;
- `blocking`: whether failure or uncertainty blocks the change.

The manifest is deliberately provider-neutral. A future runner may translate
it to a hosted evaluation service, but the repository remains the authoritative
source of objectives, cases, evidence requirements, and thresholds.

## Behavioral development batch

[Development packets and grader](behavioral-development/README.md) cover
continuity, correction of an actual dispatch decision, and explanatory
geometry. Replay the original eleven packets alongside eight public variations
that expose shortcuts. The 33 prespecified model trials still await method
review and an independently qualified interface.

## Reviewing explanations

[Theta lecture notes](substantive-review/README.md) test whether a source-faithful
answer gives an editor enough mathematics and a usable drawing. Record the
intended explanation before opening the worked judgments, following the
[review protocol](../docs/evaluation-protocol.md#challenge-the-proposed-test).

## Answer-level continuity

[Public development cases](continuity/README.md) pair missing and recoverable
decisions with a real policy correction. They grade the cited title, the
applicable rule and the emitted runner choice. The offline qualification job
includes a perfect synthetic replay with zero inference credit. The protected
continuity and pressure rows retain their original split and evidence needs.

## Blackball response comparison

[Blackball's result contract and synthetic fixtures](blackball/README.md) separate substantive change, evidence status, and operational run status. [The fresh-chat boundary](blackball/CLI.md) specifies literal paired prompts and raw receipts without prescribing a provider implementation. These fixtures are not live model evidence.

## Reviewing a passing compiler test

[ICKY reviewer regression](icky-review/README.md) pairs a passing constructor
refusal with an independently widened producer. Seven public packets separate
diagnosis, repair and verification. The recorded trials exercise compilers and
authored grading controls only.
