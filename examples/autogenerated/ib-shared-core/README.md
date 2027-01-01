# Independent IB core acceptance

SharedCoreOracle imports actual IB.LongViewTask, LongViewLifecycle and
FragmentStore. Its 38 expected outcomes are independent corpus/goldens; IB's
producer assertion list is not treated as an oracle. The actual source modules
are snapshotted by Kitchen, checked, and evaluated in distinct build directories
for clean, three production mutants and recovery.

The renderer cases call both transition functions. A valid observation
must commit the page and detach a lost renderer in separate trials.
Change each of the seven callback fields alone against a still-attached
renderer and require both transitions to refuse it. Keeping the same
38 named results preserves the native recipe's 46-line contract.
On IB `2425d21d984de21e5b65ae0d2e09c586120239ee` and Idriç
`94dfd99bd3e376507fedc8611053b7173b2519f0`, the source evaluator
accepted the clean implementation and rejected eleven changes. These
removed each comparison in turn, bypassed both guards, refused every
commit or loss, or returned the unchanged task after a commit. Earlier
Linux native receipts cover the earlier oracle only.

NativeFoundationOracle adds eight golden native ABI/UTF-8 boundary cases and is
generated explicitly with maintained Idriç/Chez. The library is compiled/linked
through qualified native ICK. Compiled C mutation and missing-library refusal
exercise the same generated program before restoring the clean library.

parity.grease calls the existing src/aici_followers.c verifier. It requires
Linux runtime, MIRO A1 ARM32 physical and TAB_P10 ARM64 physical exact-trigger
records. A missing/stale/blocked record or receipt cannot pass. Test fixtures
for this gate are parser/admission tests, never physical-device acceptance.

Recipes: isomorphisms/kitchen tasks/ib-desktop/7.grease (source checking),
8.grease (native checking) and pipeline.grease (FP entrypoint). Registration
and exact source/dependency/executable receipts belong to isomorphisms/flexible-pipes.

The first accepted Linux source run is historical checker/evaluator evidence;
the current source heads require their own replay. The 46-case generated Linux
program and native failure/recovery controls also passed, with Unicode-path
relocation. Compiler Unicode build paths and byte reproducibility remain separate
upstream qualification gaps. GUI, network, ordinary disk
restoration, renderer termination and Android execution are separate lanes.
The bounded parity wrapper is not yet installed as a required default-branch
CI check. The draft IB integration cannot be accepted until its actual Android
followers catch up.
