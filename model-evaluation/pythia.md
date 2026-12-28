# Does a correction change the next-token preference?

In pair 01 the names occur in the same order. One speaker says “Use topology-workshop. Ignore math-workshop.” The other says “Ignore topology-workshop. Use math-workshop.” Can the model distinguish them? If it can, how much of the difference travels through the final position halfway through the network?

[pythia.pi](pythia.pi) uses the [frozen paired histories](paired.md). Five pairs change a source or destination (01–04 and 16). Five change the action (05–07, 12 and 18), including the menu correction and proposed title. The probe supplies two options. It measures preference given those options. Discovery, open-ended instruction following, GPT-OSS behavior and successful execution require separate evidence.

## Measurements

- Each pair runs with both label assignments. The tokenizer must append exactly one distinct token for each of ` A` and ` B` without changing the prefix. Record both natural log probabilities under the full vocabulary, with no decoding or sampling.
- Subtract the foil log probability from the correct one. A pair passes only if all four margins are positive, covering both histories and both orders. Ties fail. Preserve every margin even when the model fails.
- After half the blocks, copy only the final position's residual vector from the other history with the **same** options and key assignment. Run in both directions. Require a self-copy to preserve each token score within 0.00001. Record the change as after minus before and report full reversals only for pairs correct in all four baseline cells.
- A flip tests sensitivity to this particular intervention. Earlier positions remain accessible in later layers. Histories can differ in length. A null result cannot rule out information at other positions or layers. A flip does not identify an isolated circuit for understanding corrections.

The CPU pilot uses [EleutherAI/pythia-14m at cf967c0](https://huggingface.co/EleutherAI/pythia-14m/tree/cf967c0a9a04383db6f7b1108d86b2962634b4ac). [pythia_reference.pi](pythia_reference.pi) rereads its cached weights directly. It recomputes attention, rotary embeddings, parallel residual blocks, the intervention and vocabulary projection without calling the Transformers model. It repeats tokenization, checks input IDs and compares 240 candidate log probabilities (40 prompts × 2 tokens × 3 conditions) within 0.0005 absolute error. It checks self-copies against the unmodified forward. Both paths share Torch primitives, a tokenizer and the same checkpoint. Preserve any discrepancy before interpreting the pilot. Check the sign separately for margins near zero.

## Run with checked Ithon

| Arguments to the Ithon entrypoint | Scope |
| --- | --- |
| `pythia.pi test PIPES_ROOT` | Synthetic scoring controls. No foreign ML packages or weights required. |
| `pythia.pi run PIPES_ROOT pythia-14m NEW_DIRECTORY` | One native pilot. The folder must be new. |
| `pythia_reference.pi PIPES_ROOT RUN_DIRECTORY` | Offline CPU comparison on the same pilot and cache. |

Flexible Pipes' `pythia-probe.yml` runs controls first, followed by this CPU pilot and offline comparison. For a manual run, declare an absolute `MODEL_EVAL_MODEL_CACHE`, `MODEL_EVAL_ALLOW_DOWNLOAD=1` and `MODEL_EVAL_DEVICE=cpu`. The larger catalog profiles `pythia-6_9b` and `pythia-12b` are separate opt-in runs with their checkpoint revision resolved before loading. The reference check is restricted to the pilot. Changing size or training data cannot isolate implementation effects.

Keep the plan, identity, 20 per-contrast records, preferences and reference comparison. Partial runs have no complete comparison. The old local generation adapter's `run` now stops before loading weights because v1 live grading requires HTTP receipts (#484). Its explicit `capture` mode retains ungraded traces. This native preference study cannot issue a v1 live pass.
