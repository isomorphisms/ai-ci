# When the same bytes stand for two source claims

The [exact-artifact rule](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/docs/merge-authorization.md#L116-L122) requires verification and execution for the receipt's checksum **and source**. Consider two valid local receipts. The first claims bytes H built from V. The second claims H built from S. Only S has a matching verification and execution trace.

| Receipt order | Source sequence in trace, one verify and one execution each | ai-ci result | Required under per-source attribution |
|---|---|---|---|
| V, S | S | PASS | Withhold V |
| S, V | S | RUNTIME-SOURCE-MISMATCH | Withhold V |
| V, S | S, V | RUNTIME-SOURCE-MISMATCH | Accept both |
| S, V | S, V | RUNTIME-SOURCE-MISMATCH | Accept both |

[The verifier](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/merge/verify.sh#L125) stores the last receipt identifier and source for each checksum. [Each trace row](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/merge/verify.sh#L155-L162) compares against that one source. [The final check](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/merge/verify.sh#L286) asks whether the digest ever had both passing actions. The two statements about source provenance can legitimately be true for identical bytes. Neither can discharge the other's obligation without an independent rule granting equivalence.

## Reproduction and historical decision

Run `node gate/binding.mjs` from the extracted directory. [All 21 rows](binding.tsv) exercise the actual verifier against its own wire format at each revision. The two early scripts in `early` are unmodified `merge/verify.sh` files named for their commits. `fixed-tests.sh` is the repaired revision's `tests/merge-gate.sh`. Its good fixture was identical across the two early revisions. `source` holds the later format. S and V are synthetic Git identifiers, H is one synthetic checksum. No native build is asserted.

[8b9202c](https://github.com/isomorphisms/ai-ci/commit/8b9202c66815cdfcc16d93a7a2bb2e759695c245) keyed the obligation by a separately required hash. When the receipt supplied the checksum and the requirement left it unspecified, a real trace was called a substitution and an empty trace passed. [6254bd3](https://github.com/isomorphisms/ai-ci/commit/6254bd3c2b3b961d101564d237055b6237dbfb6f) changed the lookup to the observed checksum and added the two corresponding controls. Both now work. All four rows above reproduced **before the fix, after it and at [1b5f0e7](https://github.com/isomorphisms/ai-ci/commit/1b5f0e73913c199fb4571e000feaae8ba12ad44e)**. The fix addressed a real, narrower problem. No record establishes an assumption that a checksum uniquely determines a source.

The `binding.mjs` comparison uses a pair key for this single-target fixture. The independent positive rule allows each source its own trace. A general implementation also needs verified claim and target identities and a protected list of required obligations. The independent code is a small distinguishing test, unsuitable as a replacement parser.

## Wider verdict survey

Run `node gate/replay.mjs`. Supplying the ai-ci checkout as one argument reads the Git blobs directly. [Sources](sources.tsv) show identical hashes at [the October merge](https://github.com/isomorphisms/ai-ci/commit/43b0ae8a012e1ca7acc7b2f0b14e797d60fa056a) and the audited snapshot. The [69 existing checks](upstream.tsv) passed. Independent mutations use the original ten-table good fixture and run `merge/pr-verdict.sh` on a temporary snapshot. [Expected classifications](probes.tsv) distinguish the desired decision from the historical diagnostic. [Results](results.tsv) repeat the 24 cases for source identity, giving one effective sample.

**9 of 21 negatives passed, zero of three positives failed** under this stricter local policy. The bounded probe admitted all three positives and detected all 21 negatives. The source-order example overlaps the previous experiment. Do not add these totals together.

| Additional rule fixed for this survey | What escaped | Scope limitation |
|---|---|---|
| One dependency per named role, unique receipt IDs | Identical role, split pins, repeated receipt ID | Parallel versions with different roles must remain valid. Treat these as proposed cardinalities. |
| One required source per artifact in this fixture | V followed by S with only S consumed | For the separate multi-source contract use the more permissive pair test above. |
| One successful verification before one execution without unresolved failures | Early execute, failure interleaved before success, later failed execution, duplicate execution | Order, retry and multiplicity require a declared policy and ordered event evidence. A bag of observations cannot prove chronology. |
| `src/example.c` required by the reviewer | Deleting the anchor row | The schema explicitly makes anchors optional. An anchor reported missing was rejected. |

The remaining controls include good separate roles and artifacts, explicit receipt failure, unobserved receipt, mismatched source or pin, wrong target, stale head, duplicate state or CI entry, missing execution and attempted substitution. The existing gate handles these. The [collector](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/merge/collect-verdict.sh#L302-L325) and the producer of a live snapshot are distinct trust boundaries. This experiment exercised verifier inputs. It establishes no actual grant of authority.

## Supersession already has an issue

Run `node gate/successor.mjs` with the same optional clone argument. [Issue 167](https://github.com/isomorphisms/ai-ci/issues/167) names the classifier. [The older follower repair](https://github.com/isomorphisms/ai-ci/pull/164) concerns a different implementation. [All 18 existing controls](state-upstream.tsv) passed. At b3af13b and 1b5f0e7, [six of eight cases requiring a hold](successor.tsv) returned READY. They involved a nonexistent named successor, self, cycle, host replacement for a physical obligation, acknowledgement with changed scope and an unknown failing field. A pending physical action and a dash for a missing successor were held. Direct acceptance, a valid same-requirement replacement and an optional pending action all passed. The independent test walks the single chain and checks the fixed authority context. It handles only the fixture schema. The authorized migration of a real obligation is exercised [separately](../migration/README.md).
