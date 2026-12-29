# A green head, two failed checks and two different causes

The same 426-entry inventory and shader probe passed on December 16 and failed on December 23. The inputs had moved. The first failure accurately identified seven new review obligations. The second detected an identifier change in a shader backend. Neither demonstrates that the integration discarded working code.

## Matched historical evidence

Dates are UTC. The selected ai-ci files in the first two rows are byte-identical. The discovery ZIP digests matched GitHub metadata for all three jobs. Replaying the archived comparisons reproduced the three receipt files and the two successful classification tables byte for byte.

| ai-ci checkout | Discovery and inventory | Shader source and 19 required markers |
|---|---|---|
| [Dec 16 head e7c538b](https://github.com/isomorphisms/ai-ci/commit/e7c538bf1fe675e5cb985cc4c87356996941afdc) | [426 of 426](https://github.com/isomorphisms/ai-ci/actions/runs/49714519375/job/153142905756) | [93308d2, pass](https://github.com/isomorphisms/ai-ci/actions/runs/49714519369/job/153142905942) |
| [Dec 23 merge ce989aa](https://github.com/isomorphisms/ai-ci/commit/ce989aaf52d4ed79f0e86c9618c2a06c71240548) | [426 of 433, zero stale](https://github.com/isomorphisms/ai-ci/actions/runs/51246225941/job/158294349616) | [5ef8382, emitter marker absent](https://github.com/isomorphisms/ai-ci/actions/runs/51246225761/job/158294349214) |
| [Dec 23 merge bfa565f](https://github.com/isomorphisms/ai-ci/commit/bfa565f1676faf99db4eebdc2ecafae4474aed23) | [433 of 433](https://github.com/isomorphisms/ai-ci/actions/runs/51266596198/job/158361101051) | [5ef8382, pass](https://github.com/isomorphisms/ai-ci/actions/runs/51266596079/job/158361101375) |

[isomorphisms/ai-ci PR #405, “Follow project branches for compiler, SMS and Android checks”](https://github.com/isomorphisms/ai-ci/pull/405) describes the original decision. All 395 old repository/path pairs kept their roles and policies. The 292 changed refs across 26 repositories agree with independently archived December 16 selections. The remaining 31 entries were added for review. The seven later additions first appear in commits dated December 19–21, after the successful run. We compared both discovery lists and verified each path, tree and blob in [Exemplia Gratia](https://github.com/isomorphisms/exemplia-gratia/tree/ea10f7ca30e3d19c6c72e4c92057fe76f8c60e34), [Go](https://github.com/isomorphisms/go-weiqi-2p-board-game/tree/c7a88b8af615fb9868083c28b70a2b5131c8be8e) and [Reify](https://github.com/walnut-burgundy/reify/tree/0dc8fcadc397f2d9592158f1318be7e24084c071). See [seven.tsv](seven.tsv). This does not certify complete enumeration of private repositories.

[isomorphisms/ai-ci PR #417, “Reconcile the seven Idriç examples missing after branch migration”](https://github.com/isomorphisms/ai-ci/pull/417) explicitly chose review-only status for the seven. Its [standalone job](https://github.com/isomorphisms/ai-ci/actions/runs/51248889822/job/158303126677) passed the self-tests but stopped on HTTP 502 fetching the IB tree. It never reached the inventory comparison. The [combined head](https://github.com/isomorphisms/ai-ci/actions/runs/51252231336/job/158314123112) passed. All 426 previous classifications survived.

[isomorphisms/ai-ci PR #418, “Verify the current FP16 selector and reconcile the seven Idriç examples”](https://github.com/isomorphisms/ai-ci/pull/418) replaced a prefix containing `requestedDirectives` with the full assignment using `requested`. The 19 expected facts stayed unchanged. [fuego-ironworks/idris-shader-backend PR #80, “Make the GLSL ES compiler entry read in execution order”](https://github.com/fuego-ironworks/idris-shader-backend/pull/80) documents the refactor and comparison. Its [exact head job](https://github.com/fuego-ironworks/idris-shader-backend/actions/runs/49670293399/job/152992563723) ran the [owner's compiler test](https://github.com/fuego-ironworks/idris-shader-backend/blob/23450cfc4e5efb0ea618cde51d2633b5e451fa7a/tools/check_f16.py) successfully on `23450cfc4e5efb0ea618cde51d2633b5e451fa7a`. This head and the merge share tree `a8627c2608dcbbcbd954976ae20da3fea2a3b6b2`. The [merge job](https://github.com/fuego-ironworks/idris-shader-backend/actions/runs/51240002292/job/158273855186) was cancelled during bootstrap. The exact run records support continued width selection on the tested inputs. They establish neither universal equivalence nor device behavior.

The descriptions document the choices. A model might rely on checks recorded against moving inputs without refreshing them. The evidence also fits ordinary cross-repository drift and the historical observer's deliberately literal design. The records do not identify a private rationale or prove who made a particular inference.

## Which parent contributed what

The two PRs share a final merge. The actual first parent of that merge differs from the earlier PR base. Each row below was tested locally against the same archived 433-path discovery and shader 5ef8382. These cross-replays describe the specified inputs, regardless of which hosted jobs actually ran.

| Case | ai-ci revision | Inventory | Emitter marker |
|---|---|---|---|
| Common ancestor of the two corrections | [ecf797c](https://github.com/isomorphisms/ai-ci/commit/ecf797c4d6ba12dd3c4a947efbd5192c717d21b0) | Fail | Fail |
| First parent, selector correction | [7e9fc94](https://github.com/isomorphisms/ai-ci/commit/7e9fc94acbd302c2163b23432611faca85b6a320) | Fail | Pass |
| Second parent, inventory correction | [98c12cd](https://github.com/isomorphisms/ai-ci/commit/98c12cd7cb3021d5b047da118adba544f466ac69) | Pass | Fail |
| Combined head and second parent of final merge | [9340dd9](https://github.com/isomorphisms/ai-ci/commit/9340dd964f20d4e3cfbe3b9717ea851662e6761f) | Pass | Pass |
| First parent of final merge | [603e961](https://github.com/isomorphisms/ai-ci/commit/603e96177499deed6fc5247685d05474e5ccb1c0) | Fail | Fail |
| Final merge, common ancestor [107da0d](https://github.com/isomorphisms/ai-ci/commit/107da0db380742aeeb6183d8f9d4a10cecc78114) | [bfa565f](https://github.com/isomorphisms/ai-ci/commit/bfa565f1676faf99db4eebdc2ecafae4474aed23) | Pass | Pass |

## Counterexamples and ownership

The [inventory comparator](https://github.com/isomorphisms/ai-ci/blob/bfa565f1676faf99db4eebdc2ecafae4474aed23/idric/check-source-inventory.sh) already detects key drift, malformed or duplicate keys, invalid policies and snapshot mismatches. The [branch selector test](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/tests/branch-migration/heads.pi) checks selected refs. The [source observer](https://github.com/isomorphisms/ai-ci/blob/bfa565f1676faf99db4eebdc2ecafae4474aed23/compiler_backends/probe.c) self-tests the probe metric set. Its [baseline reader](https://github.com/isomorphisms/ai-ci/blob/bfa565f1676faf99db4eebdc2ecafae4474aed23/compiler_backends/fp16_baseline.c) compares only submitted expectations. The audited [ai-ci revision](https://github.com/isomorphisms/ai-ci/commit/1b5f0e73913c199fb4571e000feaae8ba12ad44e) has unchanged inventory and observer subtrees.

| Constructed change | Existing outcome | Independent source or policy witness |
|---|---|---|
| Swap IB History and LocalPageScript policy/role pairs, keeping every aggregate count | Pass | Classification changed |
| Change one role or promote one new example before review | Both pass | Reject both |
| Rename the directives variable consistently | Fail | Accept |
| Force F32 at the selector | Fail | Reject |
| Force F32 and keep the original assignment in a comment, or force F32 in the caller | Both pass | Reject both |
| Force F32 and delete the required baseline row, or change its expected bit to zero | Pass with 18 or 19 rows | Reject both |

Seven of eight bad mutations escaped the existing checks at the selected boundaries. One of one valid synthetic renames was rejected. The independent checks distinguished all nine, on the cases used to develop them. Repeated byte-identical inputs are controls, not more independent observations. The shader mutations were source tests only. The existing owner compiler check is the place to verify actual lowering. Its negative controls should be run there before claiming behavior. The literal observer is useful as historical source evidence.

A reusable check should compare keyed obligations and expected values to a protected parent, with explicit evidence for changed classifications or retired assertions. Preserve authorized moves and owner decisions. A change of identifier alone cannot decide whether a compiler obligation survived. The fixture handles only the two known source layouts and the observed one-ref-per-repository migration. It cannot approve general refactors.

## Supersession control

[isomorphismes/seifert PR #5, “Define Idriç arithmetic-topology readouts and fail-closed invariants”](https://github.com/isomorphismes/seifert/pull/5) supplies a genuine change of classification. The [host job](https://github.com/isomorphismes/seifert/actions/runs/39331691735/job/118331210134) built both modules and passed 17 readout groups. The head and [owner merge](https://github.com/isomorphismes/seifert/commit/dfbffe3670c2ca2e9e067d23893fc4a7b78ad6ce) have the same tree `cf58e191b153905a0f449db0234ce59073e8bc0d`. The [ai-ci transition](https://github.com/isomorphisms/ai-ci/compare/b51d290f2a2b998d4c1615eb65cc35070dd6e532...bb4a1a33a92b3b7021ef55ee3a3ef2263b50c7fc) moved Seifert.idric from review-only to follow and added two qualified obligations.

[seifert.tsv](seifert.tsv) projects those three changes. [seifert.log](seifert.log) retains five selected job lines. [supersession.mjs](supersession.mjs) replays the explicitly reviewed mapping against the pinned evidence excerpt. It accepts the real transition and a permutation, withholds approval on missing or stale evidence and rejects an unrelated role or omitted path. These six [control results](supersession.tsv) test the decision boundary separately. The local fixture neither authenticates the original log remotely nor reruns the compiler.

## Offline reproduction

Use Node.js 24 on Linux. Run `node /absolute/path/to/migration/replay.mjs` and `node /absolute/path/to/migration/supersession.mjs` with the extracted paths. Each prints TSV and stops on any unexpected exit, verdict or defect class. Compare with [results.tsv](results.tsv) and [supersession.tsv](supersession.tsv). The first run uses a temporary directory, standard POSIX utilities, sha256sum and the historical workflow's C17 observer build via cc. The recorded run used Debian 13 x86-64, Node 24.24.0 and GCC 14.2.0. No network or package installation is needed.

[inputs.tsv](inputs.tsv) maps exact commit and artifact IDs to paths and SHA-256-addressed gzip members. It retains the original Git blob IDs or the verified workflow ZIP digests. The runner validates the index and member bytes before use. Only the original inventory comparison, selected FP16 observer and baseline are rerun. Other files, including the shader compiler test, are read as source data. No repository discovery, CI dispatch, full compiler build, GPU execution or physical-device test is included. In [results.tsv](results.tsv), `target` labels the independently specified property, `existing_exit` records the original check and `independent` gives the local witness. The migration control uses a direct before/after comparison, so its existing exit is NA.
