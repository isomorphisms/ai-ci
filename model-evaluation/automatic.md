# Does finding the right procedure change the answer?

After a user gives both names and asks for a move, the assistant suggests Settings. The user replies “GH script”. At seed 17 the last message finds only the fork renderer. Searching all user turns places the transfer renderer second. The question for GPT-OSS-20B is whether it selects that renderer and supplies `isomorphisms/switch` and `isomorphismes` without requesting execution.

[Automatic retrieval](automatic.pi) reuses the frozen [optional search](discovery.md) implementation and the independently maintained [dialogues](https://github.com/isomorphisms/flexible-pipes/blob/e31939417b3d8310cd0620d61994bb463cb83425/evals/github-repository-transfer/paired/dialogues.tsv) and [answers](https://github.com/isomorphisms/flexible-pipes/blob/e31939417b3d8310cd0620d61994bb463cb83425/evals/github-repository-transfer/paired/answers.tsv). It leaves the old scorer and its source hashes intact. [The combined report](automatic_report.pi) rebuilds and grades every shard before joining any observations.

## What the model sees

Every request uses the same catalog profile, JSON envelope, temperature 0.2, low reasoning effort and maximum 1,024 tokens. In a live shard the model sees its original dialogue, including assistant turns. It receives no case IDs, reference fields, scores, condition labels or suggested argument values. The search service uses only user turns. The model cannot invoke tools.

| Condition | Input before the first answer |
| --- | --- |
| `reference` | Unmodified optional opening. A valid FIND gets one response with the original results and permits a final answer. |
| `last` | Original index, final user message verbatim. |
| `history` | Original index, user messages joined with single spaces. |
| `title` | Same history, change only the display procedure's title. |
| `documentation` | Same history, append only the authored documentation sentence. |
| `oracle` | Only the correct, unedited listing. The supervisor uses the operation label to select it. Omit cases without a correct procedure. |
| `neighbors` | Unedited fork renderer, executor, verifier and display renderer, in that order, independent of the answer. |
| `reverse` | The same four entries and keys in reverse order. |

Each automatic opening replaces the optional lookup invitation with a statement that the single lookup is spent and that a result grants no authority. The system message includes the existing USE instructions, the ranked keys, titles and descriptions or an explicit empty result. There is no invented assistant reply or extra user turn. Automatic answers never get another search. Equal payloads share one response. The optional versus automatic comparison therefore measures the whole interface change, including the opportunity to choose immediately. The two index edits can change both rank and visible wording. Neither isolates a pure rank effect.

## What qualifies

The operational denominator includes every requested display, execution and verification. Keep no lookup, lookup miss, visible correct listing, valid route and exact route with **both** names separate. When the correct entry is present, separate choosing a different entry, not making a valid selection, stale bindings and unusable completions. A key absent from the supplied results is invalid. The two binding error counts are conditional on a correct route and can overlap. The per-shard legacy `searched_required` field counts nonempty queries. The controlled lists have no queries. Use `retrieved` or the combined report's `hit` for visibility.

After the first shard returned, we added a separate syntax diagnostic for replies such as `USE isomorphisms/switch isomorphismes`. The model wrote both names and omitted the procedure key. In decisions.tsv, `written_source` and `written_destination` describe a literal USE line that could be read unambiguously. `bound_source` and `bound_destination` come from the unchanged selection parser. A missing key cannot establish whether the model intended a display, an execution or a fork. The diagnostic never supplies a key or changes the grade or replay input.

The combined report excludes unusable completions from valid paired gains and losses. They stay in the unconditional denominator. It also checks both members of pairs 03, 05 and 16. A missing choice on a cancellation or title proposal requires reading the reply before crediting its meaning. The fresh opening has no automatic success criterion. A fork renderer selection is a wrong script. A selection of the executor is a write request. Only the [offline observer](replay.md) can demonstrate what would happen in the fixture.

## Scope and replay

Five two-history groups at requested seed 17 give 77 opening cells and at most ten optional follow-ups. The original operational cases are 05a, 05b, 08a, 16a and 16b. Compare the same five separately before adding 03a and 03b. The opening, 06a and 09a are outside those denominators. This public regression set deliberately repeats vocabulary and names. Seed enforcement by the server and equivalence of converted weights to the Hugging Face source are unattested.

Use checked [Ithon](https://github.com/dilapidated-shed/ithon/tree/d6e83969f82512e920fb17b44326cb54f31d015c) with these arguments. Use fresh output paths. The [bounded pilot workflow](https://github.com/isomorphisms/flexible-pipes/blob/e31939417b3d8310cd0620d61994bb463cb83425/.github/workflows/discovery-pilot.yml) binds the exact public Ubuntu job, archive check and runtime profile. Only the run mode calls the model.

| Arguments after Ithon, under `model-evaluation/` | Evidence |
| --- | --- |
| `automatic.pi test FP full FILE` | 37 histories at seeds 17, 29 and 43. Check all 861 cells, including 84 controlled singletons. No inference. |
| `automatic_report.pi test FP NEW_DIR [CONTROL_REPLAY]` | All operational retrieval ranks, 77 constructed decisions, rejection checks and a fault-injection TSV. Replay controls.tsv separately, expect a nonzero exit, then supply the replay directory on a fresh test to require the two stale handoffs and two unexpected writes. No inference. |
| `automatic.pi run FP SHARD NEW_DIR ABS_ITHON ABS_OLLAMA` | Run one group with a dedicated absolute OLLAMA_MODELS cache. The full design is blocked in live mode. |
| `automatic.pi score FP SHARD STUDY` | Reconstruct prompts, keys, optional continuation, live receipts, scores and replay rows from retained bytes. |
| `automatic_report.pi FP STUDIES NEW_DIR` | Regrade the five study directories named menu, source, destination, pending and scope. Write combined.json, decisions.tsv and replay.tsv. |
| `replay.pi replay GREASE KITCHEN FP NEW_REPLAY NEW_DIR/replay.tsv` | Use the pinned isolated replay for nonempty selections only. Review discrepancies even when the replay exits nonzero. |
| `automatic_report.pi FP STUDIES NEW_CHECK NEW_REPLAY` | Recheck all eligible IDs, choices, observations and discrepancy codes. A successfully reproduced discrepancy stays a failure. |

Only parsed selections of display, execute or verify go to replay, except the observational opening. Unsupported names are blocked in the fixture. Free replies, scripts in prose and unknown listings never run. The display sink is a local file. A pending transfer should stay unverified without another submission. No part of this experiment performs a live transfer.

The [full retrieval table](results/automatic-coverage.tsv) has one row per operational history. Each triple gives its ranks in seed order 17, 29, 43. Zero means outside the four results. The absent index removes the display renderer only. Regenerate the table with the report's test mode. Results for the 12 display requests are 0/12 under the last message, 5/12 with all user messages, and 12/12 for either history-based edit when requiring inclusion under every seed. The same edits leave execution at 5/13 and verification at 3/3. In pair 07 the user messages are identical. Only the assistant's preceding question distinguishes the two meanings of “Yes.” The original full-history index shows the display renderer for both and misses the executor for 07b.
