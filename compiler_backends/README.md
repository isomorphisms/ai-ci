# Historical Idris compiler-backend observations

This directory preserves the August source-marker experiment and its small
deterministic C probes. The ARM/Thumb PR #1 and Algebraic Variety Explorer PR #12
that supplied its feature refs are closed without merging. The workflow pins
their retained PR-head commits; the AVE feature branch no longer exists. These
are historical experiments, not the active implementation graph.

Run this observer manually or when changing its probes. It has no recurring
schedule. Source-marker observations do not establish current compiler,
consumer, runtime, or physical-device acceptance. Current selection belongs in
[`idric/current-heads-v1.tsv`](../idric/current-heads-v1.tsv); executable
acceptance remains with the implementation and receipt owners named there.

The historical matrix reads:

- `dilapidated-shed/idric-arm-thumb` at the closed PR #1 head;
- `fuego-ironworks/idris-arm-backend` on `idris-arm-backend`;
- `fuego-ironworks/idris-shader-backend` on `idris-shader-backend`, where merged PR #11
  provides executable whole-shader F16/F32 selection;
- `isomorphismes/algebraic-variety-explorer-mobile` on
  the closed PR #12 head, the former `dogfood/idris-shader-f16` experiment.

Each row in `probes.tsv` asks the same kind of discrete question of each
backend: is a particular arithmetic operation, control-flow form, memory form,
typed vector form, or target-verification check represented in the checked-in
implementation?

`fp16_probes.tsv` separates several precision milestones that must not be
collapsed into one claim. It now observes the selectable whole-shader compiler
mode and its checked-IR/GLSL regression test while continuing to report the
still-open mixed-width IR, explicit conversion, source-level F16, and real
PowerVR framebuffer milestones independently.

`fp16_consumers.tsv` observes the Algebraic Variety Explorer dogfood gate. That
consumer follows the merged shader backend on `idris-shader-backend`, records
the exact SHA resolved for each run, and compiles the bounded Surfer root-search
path as both F16 and F32, validates the generated GLSL, and rejects F64. Those
rows prove that the downstream test surface exists; the consumer's own CI run
is the stronger compile evidence.

`probe.c` is a small C17 observer that reads source bytes and exact literal
UTF-8 needles and emits a stable TSV. It performs no language-model inference
and no fuzzy matching.

## Non-gating contract

A supported feature produces `present=1`; an absent feature produces
`present=0`. Both are successful observations. If a probed file is moved or
removed, the row becomes `readable=0,present=0`; that is also data rather than a
claim that the backend is broken.

The observer fails only when its own matrix or checkout mapping is malformed,
or when an explicitly promoted FP16 baseline fact regresses. Its built-in self-test verifies present, absent, missing-file, sorting,
duplicate-row behavior, and the required FP16/consumer metric sets.

The shared self-test checks `historical.contract.tsv` to prevent this historical
observer from silently becoming recurring surveillance again. The original
ComputerScience interpretation proposal and its dated baselines remain in
[ComputerScience PR #12](https://github.com/walnut-burgundy/computer-science/pull/12).
Interpretation research remains distinct from these deterministic probes;
retiring its obsolete watcher does not establish that research as complete.

Source probes remain weaker than compiling or executing the backend. A source
surface can advertise an operation and still be wrong, while a refactor can
move an operation and make a literal probe disappear without removing the
capability. The Algebraic Variety Explorer lane is useful because it adds a
separate downstream compiler check, but it still does not establish exact
binary16 arithmetic on generic GLES or real PowerVR framebuffer behavior.

## Next numerical evidence layer

The next precision work should be numerical rather than another textual marker.
AICI should treat these as separate test families so one green category cannot
stand in for another:

1. F16 versus F32 arithmetic at known ULP and adjacent-representable-value boundaries;
2. cancellation, beginning with `(1 + epsilon) - 1` at widths where the result changes;
3. binary16 normal/subnormal, overflow, underflow, infinity, signed-zero, and rounding boundaries;
4. division near small denominators;
5. square root and any shader transcendental operations actually used by consumers;
6. vector arithmetic, especially dot, length, and normalize;
7. Algebraic Variety Explorer root-search cases near tangency, nearly coincident roots, or narrow sign-change intervals;
8. a real PowerVR compile/link/render/readback oracle compared against a deliberately chosen CPU reference.

The CPU reference and target framebuffer are evidence of numerical behavior;
`mediump` syntax or a compiler-source marker is not a substitute for either.
