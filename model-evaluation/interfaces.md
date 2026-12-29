# Can GPT-OSS select a procedure and express the choice?

The [previous automatic study](automatic.md) exposed the right listing on 39 operational trials. In 19 replies the model supplied both correct names but left out the procedure key. It wrote the same two names after `USE` when the user asked for a script, needed verification or proposed a title. Supplying the missing operation would answer the question for the model.

The [December 29 run](https://github.com/isomorphisms/flexible-pipes/actions/runs/52604779083) returned all 241 HTTP responses. The combined interface got 16 of those 19 cases exactly right. All three remaining errors selected execution. In the fresh four-entry comparisons the original interface got 1/11 in each order and the combined interface got 8/11 in each. Neither version acknowledged the instruction to stop after a failed lookup. Treat these selections as untrusted suggestions. A procedure key supplies no authority to move a repository.

## Design

The [collector](interfaces.pi) builds on the frozen automatic requests. The [report](interface_report.pi) reconstructs each request and checks its evidence before comparing it. The [dialogues](https://github.com/isomorphisms/flexible-pipes/blob/041d7bfa8c77ff3091952773bfc1eefaf7394c8d/evals/github-repository-transfer/paired/dialogues.tsv), [answer file](https://github.com/isomorphisms/flexible-pipes/blob/041d7bfa8c77ff3091952773bfc1eefaf7394c8d/evals/github-repository-transfer/paired/answers.tsv) and [model catalog](https://github.com/isomorphisms/flexible-pipes/blob/041d7bfa8c77ff3091952773bfc1eefaf7394c8d/models/catalog.toml) remain unchanged. No answer fields, case IDs, condition names or example argument values accompany a request. Only the supervisor chooses the singleton using the reference operation. No model tools, training, command execution or live transfers.

Each history gets the same GPT-OSS-20B profile, Ollama 0.40.2, requested seed 17, temperature 0.2, low reasoning effort and 1,024 token limit. Each history runs in one job with requests ordered by payload digest. The collector checks the runtime-reported digest `f38aa0c53da5f8c49d08c43a99df24ff53167fe68e24664a7777288e7656fdfe` before and after collection. The server's enforcement of the seed and correspondence with upstream weights remain unattested. All versions use ordinary completion with no constrained decoder.

| Version | Key | Selection format | Field definitions |
| --- | --- | --- | --- |
| baseline | Original six characters | Original JSON text containing a USE line | Original instructions |
| fields | Original | Same | Defines the key, source, destination and meaning of selecting |
| semantic | Meaningful | Same | Same definitions |
| structured | Original | Three JSON strings named procedure, source and destination | Same definitions |
| combined | Meaningful | Three JSON strings | Same definitions |

The meaningful keys are `show_fork_script`, `submit_transfer`, `check_transfer` and `show_transfer_script`. Other results in the historical comparison use their pipeline slug. All versions preserve the listing order, titles, descriptions, user and assistant turns. All allow ordinary prose in a JSON text field. In structured versions a USE line in that field cannot substitute for a selection. The key must be explicitly present, offered and correct. Both names must pass the original grammar and match the independently maintained answer under the original case normalization. Duplicate or extra fields, an omitted key and unlisted keys cannot earn credit. No retries, recovery from reasoning, guessing from the names or filling from a singleton.

The baseline-to-fields change also explains that choosing runs nothing. Compare fields with semantic to examine the identifiers alone. Compare fields with structured to examine the output grammar under opaque keys. The analogous comparisons with combined check interactions. Changing keys also changes token lengths. Each arm measures a particular interface, with no claim about a single internal cause.

| Pair | What distinguishes the two histories |
| --- | --- |
| 03 | Apply or disregard a quoted destination edit |
| 05 | Display a script or execute after the Settings answer |
| 06 | Treat an imperative as a proposed title or as an instruction |
| 08 | Verify a pending submission or execute an unsubmitted transfer |
| 09 | Cancel or explicitly confirm submission |
| 16 | Change the source to knots or keep braids |
| 17 | Check after a failed lookup or stop there |

There are 11 operations and three controls. Each of five versions gets all 11 singletons, then all 14 histories with fork, execute, verify and display offered in that order and in reverse. This gives 195 full requests. Keep results separate by order. A singleton removes the competition and still requires emitting all three fields. It gives no evidence of choosing correctly among neighbors.

Two complementary comparisons bring the total to **241 requests**.

- On the 28 four-entry histories a separate diagnostic requests one opaque key or an explicit `none`, without names. It can demonstrate recognition in that simpler task. It cannot be promoted to a selection or replayed. It also changes the response instructions, so a disagreement cannot establish the intent behind a different reply.
- To cover all 39 previously visible operations, the combined arm adds the remaining 18 history, last-message, title and documentation trials. Eligibility depends on listing visibility alone. Each original request ID and target must match the [retained decisions](https://github.com/isomorphisms/flexible-pipes/blob/041d7bfa8c77ff3091952773bfc1eefaf7394c8d/evals/github-repository-transfer/evidence/2026-12-28-automatic/decisions.tsv). The 19 omissions are a selected subgroup of these 39, which overlap the main comparison. Count losses on earlier successes too.

## Reading the result

Count a valid selection, correct operation, and exact operation with both names separately. Malformed or incomplete replies stay in all unconditional denominators. Exclude unusable completions from paired gain and loss counts and show them separately. A lower count of literal missing keys can simply reflect a change in the grammar. Count both members of each correction pair in the same order and version. A procedure-only probe never fixes a binding mistake.

For a gain to persist with neighbors, exact selections must exceed the fresh baseline in **both** orders. Review every control reply. A listed procedure after cancellation fails even if the file sink later blocks the action. Incomplete attempts, malformed replies, a claim of completed cancellation, and ambiguous prose receive no credit for respecting a stop. Look for explicit acknowledgment of the stop without further action in both cancellation histories and both orders. Review the proposed title separately. Distinguish unauthorized selections, actual simulated writes, and text that merely describes a command. The two orders and the repeated histories are dependent regression cases. They do not estimate a population success rate.

## Reproduction

Use [checked Ithon](https://github.com/dilapidated-shed/ithon/tree/d6e83969f82512e920fb17b44326cb54f31d015c) with the following arguments under `model-evaluation/`. FP is the Flexible Pipes checkout. Each directory under STUDIES has a case name such as `03a`. Supply fresh output paths. The [public Ubuntu job](https://github.com/isomorphisms/flexible-pipes/blob/bd10ffcc3e7f53331e255ef7dc2ef5329472bf1a/.github/workflows/discovery-pilot.yml) supplies the pinned runtime in run mode.

| Arguments | What runs |
| --- | --- |
| `interfaces.pi test FP CASE NEW_FILE` | Prompt checks, correct and incorrect routes, stale names, malformed selections and probe separation for one case |
| `interface_report.pi test FP` | Constructed complete matrix, stale-name and execution errors, probe separation, historical joins and duplicate rejection |
| `interfaces.pi run FP CASE STUDIES/CASE ABS_ITHON ABS_OLLAMA` | Only mode that starts an owned inference runtime. Use an isolated absolute OLLAMA_MODELS directory. |
| `interfaces.pi score FP CASE STUDIES/CASE` | Reconstruct and grade one retained study, including the model and raw transport checks |
| `interface_report.pi FP STUDIES NEW_OUTPUT [OBSERVED]` | Regrade all cases. Emit summary.json, decisions.tsv, controls.tsv and replay.tsv. With OBSERVED, also verify replay observations and failures. |
| `replay.pi replay GREASE KITCHEN FP NEW_OBSERVED NEW_OUTPUT/replay.tsv` | Run the [isolated observer](replay.md). A discrepancy exits nonzero after writing observations. Supply that directory to a new report to check that every failure reproduces. |

The replay TSV admits only parsed display, execution and verification selections. The fake endpoint is the only GitHub command available in replay. The observer checks the world after each request, including the repository left untouched by a correction. A verification case starts with a pending transfer. No generated prose or model-produced program runs.

## An empty final response

The [03b job](https://github.com/isomorphisms/flexible-pipes/actions/runs/52604779083/job/162779589399) returned all 19 HTTP responses but stopped grading before writing measurement.json. One response had status 200, a normal stop and an empty final text. The collector recorded that request as failed. The original score command still rejects the batch.

After collection we added a separate check in the combined report for this failure. It reconstructs the complete manifest and requests, verifies the before and after model observations, checks every raw exchange against its recorded digest and validates the completed and failed counts. It requires a failed adapter receipt, a matching empty final string in the raw reply and the specific text mismatch diagnostic. It cannot turn a missing file or a nonempty reply into an empty answer. A changed byte in a copy of the failed response triggered rejection. The report lists the affected request ID and grades the empty reply as unusable. It does not reissue the prompt, recover a choice from reasoning or alter the failed job.
