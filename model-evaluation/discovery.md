# Can the assistant find the script without being told its name?

Replay the opening URL and “Move too isomorphismes” before giving any hint. Keep the initial response for inspection. In a separate, matched history the assistant has given menu directions and the user replies “GH script”. This reconstruction holds the initial mistake fixed across conditions. It tests recovery even when a fresh session would get the opening right.

[discovery.pi](discovery.pi) gives the assistant one optional lookup in the Flexible Pipes checkout. The opening request contains neither a list of tasks nor the pipeline name. A plain answer ends the trial. Only a one-line FIND query returns ranked results. USE selects a returned key and binds two names. A selection requests a lab action. No model text is sent to a shell or GitHub.

## Decisions fixed before collecting responses

The pilot takes seven histories at seed 17. They cover the initial request, script versus execution after Settings, naming, a pending transfer and opposite corrections to the source. The full design takes the opening and all 36 [paired histories](paired.md) at seeds 17, 29 and 43. All are public regressions. Initial responses and replies to nonoperational requests need human interpretation. Keep the title proposal as a control against selecting an unauthorized move. A text marker such as “settings” is a lead for review, never proof that the model recommended that course.

Compare the reference to four changes separately. One adds an opening instruction to prefer a maintained procedure. The others change the display procedure's title, append documentation or remove it altogether. Index all 44 top-level pipeline manifests, using their titles and up to 260 description characters. The display title comes from the user-facing guide. One explicitly authored record exposes Kitchen candidate 8's verify mode. The index is a fixed miniature search service, not a test of GitHub's ranking. It counts distinct matching words twice in the title and once in the description, breaks ties by opaque key and retains at most four positive matches.

Reuse the same initial response when the index is the only change. If the assistant never searches, the index cannot rescue that trial. Dispatch identical follow-up payloads only once. Count matched wins and losses for correct procedure **and both bindings** on requests needing an operation. Keep the denominator when nothing was retrieved. Show wrong writes, wrong scripts, missed searches, retrieval failures, and correct choices separately. Require both source corrections in pair 16 at the same seed. Results on these histories do not estimate success on all requests. A run can complete with no successful choices.

## Reproduction with checked Ithon

Use the companion Flexible Pipes checkout containing the discovery conditions. Each argument row starts after the Ithon entrypoint.

| Arguments | Evidence |
| --- | --- |
| `discovery.pi test PIPES_ROOT full NEW_FILE` | Deterministic search and scoring controls, zero model calls |
| `discovery.pi run PIPES_ROOT pilot NEW_ROOT ABSOLUTE_ITHON ABSOLUTE_OLLAMA` | Two rounds with the existing pinned CPU collector and an absolute OLLAMA_MODELS cache |
| `discovery.pi score PIPES_ROOT pilot ROOT` | Rebuild requests, ranked hits and report from retained raw replies, verify both runtime receipts and replay inputs |

The same interface accepts full in place of pilot. The pilot uses at most 14 opening calls and 35 continuations. The larger run can need 222 openings and up to 555 continuations. The runner splits larger stages to respect the 500 request collector limit. Use the bounded pilot for hosted work. A missing or truncated response blocks a complete measurement. Seed enforcement by the server is unverified. Treat the model's result as a selection until a separate offline replay observes its consequences.

Related issues are #475, #478, #481, #482, #483 and #484.
