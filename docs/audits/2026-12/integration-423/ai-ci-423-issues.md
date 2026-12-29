# ai-ci issue drafts · integration failures

Prepared for [ai-ci issue 423](https://github.com/isomorphisms/ai-ci/issues/423). These are unfiled. The first six are proposed issue bodies. The remaining five are additions to existing issues. Paths refer to `ai-ci-423-fixtures.zip`. Proposed diagnostics are labeled below. Historical errors retain their original names.

## 1. Verify every exact-artifact source claim independently of receipt order

**Owner** — ai-ci merge verifier and snapshot collector. **Priority** — first. This contradicts the [published per-receipt requirement](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/docs/merge-authorization.md#L116-L122).

**Reproduce.** Run `sh gate/source/merge/pr-verdict.sh gate/twins/first`, then repeat with `gate/twins/last`. Both require the same bytes from two different sources. Only one source has consumer evidence. The only difference is the order of two data rows in `receipts.tsv`. One gets PASS, the other `RUNTIME-SOURCE-MISMATCH`. [The lookup](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/merge/verify.sh#L125) overwrites a source by digest. The September [receipt-resolved fix](https://github.com/isomorphisms/ai-ci/commit/6254bd3c2b3b961d101564d237055b6237dbfb6f) left this behavior intact. See `gate/binding.tsv`.

**Acceptance.** Retain every required claim by ID, source, bytes and target. Resolve each consumer operation to exactly one obligation, or require declared equivalence. Both incomplete permutations must withhold authorization and identify the unconsumed source. Both fully attributed permutations must pass on this single target. Reject duplicate claim IDs, ambiguous matches and silent source substitution. When the schema cannot express an attribution, return incomplete evidence. Test through collection and the directory entry point. Retain input table hashes, normalized assignments, missing IDs, exit and first refusal for each permutation.

**Avoid false refusals.** Equal bytes from two sources are possible. Keep one digest resolved by receipt, two artifacts and an explicitly documented reusable build as positive controls. Never infer equivalence solely from equal bytes.

## 2. Enforce the declared order and multiplicity of exact-artifact use

**Owner** — ai-ci merge evidence and [stage-verdict](https://github.com/isomorphisms/ai-ci/tree/1b5f0e73913c199fb4571e000feaae8ba12ad44e/stage-verdict). **Scope** — add an opt-in ordered policy. The current table lacks trustworthy event sequencing.

**Evidence.** [The verifier](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/merge/verify.sh#L155-L162) records that success occurred. `gate/replay.mjs` cases `execute_before_verify`, `refused_then_pass`, `pass_then_failed_execute` and `second_execute` all passed the gate. They violate the test owner's chosen single-use rule. The current contract already rejects verify-only, rebuild and substitution.

**Acceptance.** Specify the count policy before observation. For a single-use job, require a trusted sequence, one verification before use, one successful execution and no unresolved adverse event for that claim. Withhold on a missing sequence. Reject early use, unexplained repetition and contradictory completion with separate reasons. Retain executor identity, claim, attempt, ordinal, exits and raw event digests. Replay all four negatives, a normal run and interleaved valid independent artifacts. Verify that receipt permutations do not change event order.

**Avoid false refusals.** An authorized retry may close a failed attempt under an explicit recovery rule. Keep the failure visible. An unordered legacy table can support a weaker existence claim. Do not infer a timestamp from file order or apply one-use rules to workloads meant to repeat.

## 3. Require a surviving witness for each parent and for shared state

**Owner** — ai-ci regression comparison with repository maintainers. Coordinate with [issue 238](https://github.com/isomorphisms/ai-ci/issues/238) and [issue 171](https://github.com/isomorphisms/ai-ci/issues/171).

**Evidence.** The [existing transition check](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/validators/regression_transition.pi#L68-L108) verifies failed-to-passed assertions. In `parents/transition.tsv` it accepted a repaired upgrade while a clean installation failed or vanished outside the selected set. Adding both to that matrix rejects the good repair. The [prior audit](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/docs/audits/2026-12/ai-ci-rebuild.html#L100-L102) describes this boundary. `parents/composition.mjs` adds a compiled example where separate parent tests pass and one sequence loses a saved note.

**Acceptance.** Get case IDs, expected outputs, resource/state dependencies and fixture hashes from independently reviewed parent requirements. Add a pass-to-pass comparison beside the existing repair comparison. Capture ancestor, both parents, actual candidate tree and landing. Distinguish absent or skipped evidence from a failing observation. Reject removal of a required anchor even when the candidate removes its own assertion too. Where two changes share state, require a reviewed sequence exercising both orders when legal. Run the two Kitchen guard reversions, stale workflow, three compiled losses and the Dirichlet adapter reversion. Preserve clean and renamed programs, actual Kitchen integration and verified framebuffer successor.

**Avoid false refusals.** Require approved replacements to map old requirements to same-scope evidence. A rename or file deletion alone proves no loss. Record the requirement source, decision, alternative rejected, evidence available at that revision and any remaining untested case. Keep the old comparison and its 16 controls intact.

## 4. Compare inventory roles and policies across a branch migration

**Owner** — ai-ci Idriç inventory and each source owner. Reuse the [discovery check](https://github.com/isomorphisms/ai-ci/blob/bfa565f1676faf99db4eebdc2ecafae4474aed23/idric/check-source-inventory.sh).

**Evidence.** Discovery correctly rejected 426 entries for 433 paths at ce989aa. The seven first appeared later than the green inventory. All 426 prior classifications survived at bfa565f. Three synthetic classification changes still passed the current check, including a swap preserving the aggregate counts. See `migration/results.tsv`.

**Acceptance.** Bind the two discovery manifests, branch selectors and external commit/tree set. Compare repository, path, role and disposition against a protected baseline. Produce the changed keys and the exact prior and next values. Withhold unapproved reclassification or removal even when counts match. Classify new paths separately. A failed discovery request must stay incomplete. Replay both original discovery states, the three mutations and the six `migration/supersession.tsv` controls.

**Avoid false refusals.** Accept the documented 292 ref moves, seven review-only additions and qualified [Seifert transition](https://github.com/isomorphisms/ai-ci/compare/b51d290f2a2b998d4c1615eb65cc35070dd6e532...bb4a1a33a92b3b7021ef55ee3a3ef2263b50c7fc). Permit an explicit move with matching owner and evidence. Requiring an unchanged literal branch name would defeat migration.

## 5. Freeze required FP16 facts and check the emitted width through the caller

**Owner** — ai-ci compiler-backend observer with the shader backend owner. See [issue 183](https://github.com/isomorphisms/ai-ci/issues/183).

**Evidence.** A changed local binding made a literal check fail. After the repair, a comment carrying the expected text, a caller forcing F32, a dropped metric and an inverted expectation each passed a selected historical check. A direct forced F32 assignment already failed. A harmless new rename failed too. The local counterexamples in `migration/results.tsv` exercise source observations. They do not demonstrate that incorrect assembled code ran.

**Acceptance.** Store the protected obligation IDs and expected values independently. Reject missing, duplicated or reversed requirements before comparing results. Run the [owner's lowering test](https://github.com/fuego-ironworks/idris-shader-backend/blob/23450cfc4e5efb0ea618cde51d2633b5e451fa7a/tools/check_f16.py) on the real entry point and the direct and caller mutants. Record exact owner revision, compiler, arguments and emitted width evidence. A comment cannot satisfy a behavioral requirement. Run a pure rename as a positive. Preserve distinct source, compilation and device conclusions.

**Avoid false refusals.** Deliberate changes to width policy need a reviewed replacement matrix. Do not equate a local variable name with a lowering guarantee. Keep the literal probe as a diagnostic while adding the behavioral check. Running the compiler on these mutants remains implementation work.

## 6. Reject contradictory counts in downstream IB evidence

**Owner** — IB admin workflow and ai-ci receipt checks. Related to [the existing transfer repair](https://github.com/isomorphisms/ai-ci/pull/391) and [issue 183](https://github.com/isomorphisms/ai-ci/issues/183).

**Evidence.** The [workflow verification step](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/.github/workflows/ib-admin-acceptance.yml#L54-L75) accepted four of seven invalid variants on 87bd61a. The two contradictory strict-row orders, missing fetch count and conflicting diagnostic row passed. A sole wrong value, false diagnostic and wrong scope already failed. The archived jobs reported accurate counts. This is a downstream evidence defect.

**Acceptance.** Reuse exactly-once scalar validation within each declared operation and failure phase. Require unique identity, target, scope, fetch counts, arrivals, admitted requests, effects, restart observations and diagnostic outcome under a versioned contract. Reject contradicting and identical duplicate required fields in either order, omitted required values and a passed strict guarantee inconsistent with any count. Replay `ib/replay_ib.mjs` in historical mode. Keep both raw receipt and producer exit. Test the producer and consuming workflow together after the change.

**Avoid false refusals.** A truthful duplicate-request diagnostic remains valid evidence of a failed guarantee. Events repeated under distinct IDs are legitimate. Unknown optional metadata cannot override a required field.

---

# Additions to existing issues

## [Issue 167](https://github.com/isomorphisms/ai-ci/issues/167) · Replay the full successor chain in merge state

Reconfirmed six invalid READY results at b3af13b and 1b5f0e7 using `gate/successor.mjs`. The merge-state owner should add dangling, cyclic and wrong-target replacements to the documented authority and schema cases. Resolve through a required, current, accepted obligation of the same target and scope. Reject malformed context separately from product failure. Retain reason, traversed IDs and evidence identities. Keep valid replacement, direct acceptance and nonblocking pending controls, plus a pending required physical case which must stay held. Test collection through classification. The [follower implementation](https://github.com/isomorphisms/ai-ci/pull/164) gives precedent.

## [Issue 190](https://github.com/isomorphisms/ai-ci/issues/190) · Qualify the actual producer and runner at each reachable update

The transfer owners and ai-ci should retain the [existing source check](https://github.com/isomorphisms/ai-ci/blob/1b5f0e73913c199fb4571e000feaae8ba12ad44e/tests/branch-migration/transfer.pi) and run candidate mode when a downstream adoption is proposed. Compare the old, intermediate and proposed pairs in `handoff/replay.tsv`. Record workflow SHA, action and checkout identities, runner blob, interpreter, exact arguments, stage exits and consumption receipt. The ai-ci-first path must fail for the absent file, the reverse for incompatible interpreter, both matched pairs must reach the two recorded stages. Require the repaired evidence verifier independently. Refresh consumers at review and landing. Preserve old compatible pins where allowed. Skip unreachable mixed states only with evidence of atomic adoption. This belongs on the existing transition issue.

## Count inbound mutation requests independently of admitted requests and applied effects

**Extend [ai-ci issue 245](https://github.com/isomorphisms/ai-ci/issues/245) under [issue 423](https://github.com/isomorphisms/ai-ci/issues/423).** The existing live-mutation proposal requires independent final-state verification. A one-request contract also needs a count before validation and deduplication. [IB issue 100](https://github.com/isomorphisms/ib/issues/100) prohibits automatic repetition after ambiguous completion.

**Evidence.** [Chromium diagnostic](https://github.com/isomorphisms/ib/actions/runs/51597528308/job/159477870934) recorded 1 fetch, 2 POSTs, 1 effect and 0 new POSTs on reopening. That diagnostic already flags duplication. A new loopback test sent another request for the same operation without the session cookie. The [historical Python fixture](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/tests/admin/fixture_server.py#L178-L222) returned 401 and still reported one admitted POST. Five such cases escaped in 15 intentional repeats. The [installed test server](https://github.com/isomorphisms/ib/blob/2fc21a5a8df9344ff84903a942f0e8fbcdf9f1e2/examples/autogenerated/admin-longview-fixture/server.c#L269-L273) is a useful example of counting before authorization.

**Acceptance.** IB should count arrival at the isolated mutation endpoint before authorization and body checks, admitted attempts, renderer submissions, effects, and new arrivals following restart. ai-ci should verify those counts under an owner-declared policy, together with operation, action, failure phase, executable, target and observation-window identities. For the strict case, require one submission, one arrival, one admitted operation, one applied effect and no later arrival. Reject 1/2/1 even when the status read succeeds. Reject a repeat returning 401, one returning 409, and a second POST after reopening. Missing counts mean incomplete evidence. Accept one truncated-body submission followed only by a status GET. A correctly labelled failed diagnostic may pass evidence validation but cannot qualify the strict guarantee. Use the same duplicate-field controls as for handoffs. The [actual verification step](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/.github/workflows/ib-admin-acceptance.yml#L54-L75) accepted four of seven inconsistent receipt mutations.

**False positives and ownership.** Use an isolated fixture or a unique test route known before parsing. Keep login, unrelated clients, status GETs and independent user actions separate. A retry-tolerant API can satisfy an effect-only policy, provided the policy and permitted request count were fixed independently. IB owns the observer. ai-ci owns policy validation and the negative controls. Start from `HTTP-ingress` and `workflow-fields` in `ib/replay_ib.mjs`. No credentials, real mutation targets or raw request bodies belong in receipts.

## Exercise the observer's actual polling call under the pinned runtime

**Extend [ai-ci issue 183](https://github.com/isomorphisms/ai-ci/issues/183) and [issue 190](https://github.com/isomorphisms/ai-ci/issues/190).** An observer may accept or reject static fixtures correctly but fail before checking anything in its installed caller.

**Evidence.** The [host helper controls](https://github.com/isomorphisms/ib/actions/runs/51564391868/job/159367220178) passed. The [API 34 execution](https://github.com/isomorphisms/ib/actions/runs/51564391868/job/159420116412) aborted at [the polling call](https://github.com/isomorphisms/ib/blob/16ad8eaca71d34608c8f6f9c849f763f2359d5cf/examples/autogenerated/held-investigation/observe.grease#L721-L725). Strict Grease disallowed the procedure under disabled error handling. One GET and recovered bytes could not establish a visible result. [The repair](https://github.com/isomorphisms/ib/commit/6c9f22fe60bf1c77b6a4a3a5d95510e9b4866a05) uses explicit status capture and extends an input for the next observer. [The final host test](https://github.com/isomorphisms/ib/commit/6dab0a070eeffee5eb8a3aded2487ea9fa640179) also runs the post-fetch check. The polling loop itself merits a shared test.

**Acceptance.** IB should extract a single polling procedure shared by host and installed modes, substituting only the source of UI dumps. Under the exact Grease revision and options, feed a stale dump followed by the correct one. Require two observations, one tap and one request. Exercise immediate success, repeated stale observations through the deadline, an observer process failure, and a visible short document followed by the next consumer. Preserve separate classifications for a failed observer, a valid negative and a missing result. The historical conditional call must reproduce the specific runtime error. The repaired form must get to the second dump. A syntax-only pass or an unrelated failure cannot earn either result. Require raw exits, counts, invocation source, runtime hash, fixture hashes, consumer revision and artifact identity. Historical CI observed both outcomes on different integrated trees. A `ib/polling.tsv` using the [other native D runtime](https://github.com/dilapidated-shed/oils/actions/runs/43791153450/artifacts/14192632401) accepted both invocation forms, even with the predicate frozen. This contrast makes the runtime pin material. The pinned historical comparison remains to be run.

**False positives and ownership.** Do not ban all conditionals or impose a global minimum document length. Small valid pages need an explicit consumer contract or separate test state. IB owns the poll adapter and held-page integration. ai-ci owns the runtime comparison and consumer-boundary controls. See `ib/installed.tsv` and the two `text-length-model` rows.

## Reject impossible visible-body evidence before crediting an installed read

**Extend [ai-ci issue 171](https://github.com/isomorphisms/ai-ci/issues/171).** [IB's existing predicate](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/examples/autogenerated/held-investigation/observe.grease#L132-L147) checks exact text, nonempty rectangles and covering panels. The body belongs to a [scrolling parent](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/android-native/res/layout/reader.xml#L96-L102). Two versions of the predicate accepted an entirely disjoint body and one wholly beyond the display. This finding concerns synthetic observer inputs. The two recovered integrated screenshots showed the correct text.

**Acceptance.** Given the same process, navigation, orientation, display ID and coordinate space, require a nonempty intersection of the reader body, its clipping ancestors and the active viewport. A zero intersection fails. Unknown coordinates require stronger evidence. Replay `UI-evidence` in `ib/replay_ib.mjs` and add nested clipping, rotation, offset-window and partially visible positive cases. Preserve panel, exact-text, digest, one-visit, single-GET and committed-frame checks. Require the matching screenshot or a glyph-level witness for a claim that all requested text was readable. For the local emulator fixture, 1,999,999 µs passes the timing predicate and 2,000,000 µs fails. Keep the timing rule local to that fixture.

**False positives and ownership.** A partially visible large text node may contain all requested glyphs in the viewport. Avoid requiring full-node containment. Before making this a blocking fleet check, determine whether real UI dumps can express unclipped coordinates and test a physically scrolled or covered control. IB owns the layout-specific observer. ai-ci owns contradictory-evidence fixtures and claim scope. Reuse the same source-to-installed-byte controls in `ib/identity.mjs`.
