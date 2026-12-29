# Replaying ai-ci issue 423

Start with the [investigation](ai-ci-423.md) and [draft issue bodies](ai-ci-423-issues.md). The [decision ledger](decisions.tsv) separates observations, competing explanations and distinguishing tests. The quickest counterexample has two complete verdict snapshots in [first](gate/twins/first/) and [last](gate/twins/last/). Only the order of two receipts differs. All identifying values in these two snapshots are synthetic.

Run from the unzipped folder on Linux. This command should finish with **PASS**.

`sh gate/source/merge/pr-verdict.sh gate/twins/first`

The same evidence in the other order should finish with **RUNTIME-SOURCE-MISMATCH**.

`sh gate/source/merge/pr-verdict.sh gate/twins/last`

These are historical outcomes. The proposed per-source rule withholds both. To see the positive case where both sources have matching evidence, run `node gate/binding.mjs`. All example verdicts are local. Nothing in this package authorizes a live action.

## Reproduce without repository checkouts

Run `node check.mjs`. The driver verifies [SHA256SUMS](SHA256SUMS) and compares stdout byte for byte with **12** saved outputs. A match includes the expected refusals and known defects. Unexpected outcomes cause a nonzero exit. The manifest detects changes to the distributed files. It does not authenticate upstream artifacts.

Use Node.js 24, a normal writable and executable temporary directory, Python 3 with local loopback enabled, sh, Bash, POSIX utilities including awk, grep and diff, GNU coreutils and a C17 host compiler for the archived source probe. The tested platform was Debian x86-64. No remote calls or package installation are needed. The package executes frozen historical code and local test programs. Run it as an ordinary user in an isolated workspace. The historical C probe is compiled by the original host workflow's `cc` command. It does not qualify a production compiler.

| Folder | Offline work | Additional work with external histories |
|---|---|---|
| [gate](gate/README.md) | Original authorization and state suites, source binding, strict policy and successor mutations | Cross-check selected Git blobs at two revisions |
| [handoff](handoff/README.md) | Check [26 portable inputs](handoff/cases.json) against all 156 saved envelope observations | Run Grease verifiers and suites, actual runner tuples and source modes |
| [parents](parents/README.md) | Compile and run the eight JavaScript variants | Recreate merge trees, test conflicts, measure phase accesses and compare upgrade reports |
| [migration](migration/README.md) | Historical inventory and FP16 source comparisons, mutants, Seifert transition | No new discovery, compiler lowering or GPU jobs |
| [ib](ib/README.md) | Compare archives, run original HTTP fixtures on loopback and replay the workflow and UI predicates, check installed identities | Read IB Git objects and isolate Grease polling on a different runtime |
| [extra](extra/README.md) | Compare selected FastChat instrumentation and activity records | No Android execution |

The [per-case tables](ib/replay.tsv) label historical, modeled and mutated evidence. The four Chromium observations, APK measurements and FastChat records came from retained jobs. The HTTP exercise sends requests to isolated listeners on 127.0.0.1. It does not simulate a browser process or contact an external provider. Full APKs, CI ZIPs, private screenshots, tokens and runtime executables are omitted.

## Reproduce against external histories

Run `node check.mjs AI_CI OWNERS ROUGH_FRAMEBUFFER DIRICHLET IB GREASE`, replacing each capitalized argument with a local path. The extended run compares **17** outputs. It requires Git supporting `merge-tree --write-tree`, full histories containing the recorded heads and parents, Python at `/usr/bin/python3`, and the exact host executable. It creates temporary clones, script copies and object directories. No checkout, branch or index in an input repository is moved.

| Argument | Required local input |
|---|---|
| AI_CI | [isomorphisms/ai-ci](https://github.com/isomorphisms/ai-ci) including 1b5f0e7 and 932f530 |
| OWNERS | Parent directory containing directories named [kitchen](https://github.com/isomorphisms/kitchen), [catfood](https://github.com/isomorphisms/catfood), [flexible-pipes](https://github.com/isomorphisms/flexible-pipes) and [ithon](https://github.com/dilapidated-shed/ithon). Use a clean Ithon worktree on `d6e83969f82512e920fb17b44326cb54f31d015c`. |
| ROUGH_FRAMEBUFFER | [isomorphisms/rough.framebuffer](https://github.com/isomorphisms/rough.framebuffer) |
| DIRICHLET | [isomorphismes/dirichlet](https://github.com/isomorphismes/dirichlet) with [head 265442f](https://github.com/isomorphismes/dirichlet/commit/265442f78f52b2ac4c66aae8611d826b657aa454) and the earlier fe038b9 |
| IB | [isomorphisms/ib](https://github.com/isomorphisms/ib) including 87bd61a and 86dd1c3 |
| GREASE | Absolute path to the executable named `grease` from [the native host artifact](https://github.com/dilapidated-shed/oils/actions/runs/43791153450/artifacts/14192632401). The member is `ysh-d`. |

Grease ZIP SHA-256 is `45e35a99e285e221732e1a6370db1b937d1f582d53bfee5f2e35a2e69fe6a01d`. The executable SHA-256 is `f1fd464659172d302f9efc8ce9b86b1a25cc6d1597998f477aec16424fef0f27`. This is the host D translation used in the transfer work. It differs from the Grease runtime in the archived IB emulator job. If a required revision or expired artifact is unavailable, report that part as unverified. The offline tests remain usable.

## Adapting the fixtures

Keep the protected expectation separate from any candidate. Capture candidate output before consulting the historical diagnostic. The included regression drivers assert what happened on pinned originals, including bad outcomes. A corrected implementation should satisfy the independent expectation. A difference from the historical defect is useful when deliberately testing a repair. Preserve both results and the original fixture hash.

The adjacent READMEs link to source, original issue records and exact run IDs. Git object IDs identify original files. SHA-256 identifies retained bytes. The independent comparisons implement narrow fixture contracts. They do not parse arbitrary workflows, prove arbitrary program equivalence, run remote workflows or make publication decisions.
