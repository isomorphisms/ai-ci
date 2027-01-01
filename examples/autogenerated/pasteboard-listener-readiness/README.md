# Actual clipboard-listener readiness

The original caller-identity predicate is corrected in
[identity-correction.md](identity-correction.md). Its retained three-API failure
does not establish that listener registration failed: the old predicate rejects
the actual shell identity after the worker clears Binder calling identity.

Fresh run43786811357 at 4a127a0251bdbd69283d7116cb7deed446560402 passes
the complete API29 and API34 workflows. API35 also passes listener readiness,
server restart and exact durable delivery, then preserves history across a
verified new Android boot. It fails at the subsequent UI stage's initial ADB
identity check with `device offline`. The next repair is bounded same-kernel
transport recovery between these stages; see
[reboot-transport.md](reboot-transport.md). No clipboard assertion is relaxed.

The unchanged current Pasteboard candidate fails its API35 server-restart control when fixture copies precede observer startup. The retained native failure also shows an official worker handshake failure; this lane does not assume that waiting fixes it. The 32-second connect deadline is distinct from the five-second heartbeat threshold. Product and compiled Idriç history oracle are unchanged.

The control clears old native logs before restarting the official server, then waits at most90 bounded polls for an actual current worker: one live shell worker, one live application process, one installed owner UID, that exact app PID's accepted current-epoch UID2000 connection, the worker's successful initialization for that installed owner, and that exact worker PID's actual SDK-listener registration or retained-configuration success under shell UID2000. A second fresh ps snapshot must give the identical identities. These are native registration evidence, not injected heartbeat calls, private capabilities or fixed sleeps. Integer readiness latency is recorded separately; a slow or initially failed handshake is not presented as unchanged startup performance.

The existing three real SDK copies, exact delivery/history checks, UID/capability/revocation controls, server-disconnect/manual fallback, expiry, reboot UUID and remaining UI assertions all remain required. If the real listener never becomes ready, this lane fails with its complete diagnostics. Twelve parser negatives reject stale worker/app/epoch, wrong owner, refused registration, missing app connection, multiple workers, wrong listener caller/worker UID, missing or refused initialization and a disconnect callback; registered and retained configurations have distinct positives. Those file fixtures qualify parsing only and are not Android/physical evidence.

Type/architecture sketch: the existing Grease process-control owner reads bounded native process/UID/log snapshots and passes actual clipboard events to the unchanged compiled Idriç oracle. Typed state is current app/worker/owner identities plus admitted native connection/listener signals. Adding a second event model or a new foreign scripting runtime would bypass the existing acceptance owner. Both controller commit and compiled observer-input commit are retained separately. No application code, signing identity, installed user data or official Shizuku package is modified.

Inputs are exact existing producer artifacts from run42005277456, including APK SHAa22e6e27 and its provenance/compiled-oracle receipts. The new workflow executes the unchanged complete workflow suite on API29/34/35; migration cases have not changed and are not redundantly rerun. Current results are pending. No delivery count is weakened and no missing data is synthesized.

Run42025634920 stops in the parser positive preflight on all three hosts before starting Android. Removing the uid: prefix leaves an awk string, so its upper-bound comparison can be lexical; the real UID10209 is rejected. The failed parser is preserved. The repair explicitly converts the already numeric-validated UID to an integer before the unchanged range and caller checks. The positive fixture now prints its synthetic input snapshots on failure. All seven refusal controls remain required, and no Android readiness/product success is inferred from this parser repair.

Run42026300459 passes the two parser positives and all seven negatives on every host. It then stops before Android because the preserved executable oracle cannot resolve its producer runtime path. The unchanged product workflow restores an additional exact artifact13404144364 containing .tools/Idric/_/.tools; the first replay omitted that runtime. The new restoration diagnoses the executable's format/header, requires the exact producer-owned prefix actually present in it, extracts only that original Idriç runtime subtree, and creates a new CI-only prefix alias only if absent. The oracle bytes and launcher remain unchanged. If the recorded prefix differs, this step fails rather than guessing another runtime or patching/recompiling the oracle. Actual Android results remain pending.

## Ordered readiness

[Issue 535](https://github.com/isomorphisms/ai-ci/issues/535) showed that
a successful connection could mask a later disconnect in the same process.
The observer now consumes initialization once for each connection and
requires a successful listener event after both. A current disconnect,
a superseding connection or a failed registration cancels earlier evidence.
An unrelated process cannot cancel the current connection.

In the [retained snapshots](https://github.com/isomorphisms/ai-ci/actions/runs/42027659494)
for API 29, 34 and 35 the worker initialized **before** the application
logged its connection callback. Both that order and the original fixture
order pass. The three archived logs pass with their original process and
owner identities. The new cases keep the earlier successful events in the
log and append a disconnect, a refusal, an incomplete reconnect or a
complete reconnect. The final case must restore readiness. These are
host replays. The installed copy and history checks remain required.

## Integration review on 2027-01-01

The listener check passed five positive examples and refused 18 faulty
traces. Replaying retained API 29, 34 and 35 logs accepted worker setup
before the callback. A later disconnect must still invalidate readiness.
A new installation and a live reboot on the integrated build remain open.

The [integrated revision](https://github.com/isomorphisms/ai-ci/commit/619d9861239ba75c75ad260509307f0401ade583)
flagged the old Conway main key for review. The topic parent had the
exact inventory blob of its common ancestor. I compared each row with
the [destination inventory](https://github.com/isomorphisms/ai-ci/blob/d929ae61bcc58c0cbe94451f62d7ad2e8a99f413/idric/source-inventory-v1.tsv)
by project, relative path, policy and role. Each had one distinct match.
Of 160 rows, 62 kept their keys and 87 changed only branch. Four dirichlet
and seven subriemannian rows also changed owner. The destination added
379 rows. The [branch migration](https://github.com/isomorphisms/ai-ci/commit/46164ff7)
and [owner changes](https://github.com/isomorphisms/ai-ci/commit/f0e47e80)
account for the old names. Keep the 539 destination rows verbatim.
The checker, its workflow and both FP16 tables are unchanged.
