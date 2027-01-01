# Verify a dependency before compiling its consumer

Put the [download action](action.yml) at the start of the job that consumes
the file. Pin ai-ci by full commit when calling across repositories. Give
`contract` a reviewed TSV from the consumer checkout. Use one step per
required download. Keep independent jobs off this dependency chain.

The action returns absolute paths `archive`, `payload` and `receipt` in a
fresh temporary directory after verification. Use these exact files. A
second request could return different bytes or fail. The receipt records
the pins checked on this invocation. An old receipt cannot supply a missing
download. The action neither executes the member nor installs it on a device.

## Which bytes are required?

| Consumer | Required input and order |
| --- | --- |
| [Cat Food historical RHS route](https://github.com/isomorphisms/catfood/blob/6c46d48a747a47757a77e0e1c5aec0324797babc/profiles/rhs-evaluation/README.md) | [Actions ZIP](grease-archive.tsv) from attempt 2 and its unique runtime. The owner still requires a working launcher and exact smoke output. The model-only command has no Grease input. |
| [Flower host fixtures](grease-source/action.yml) | Run the pinned native D recipe, then Cat Food's `grease-source` before ICK. Pass the same executable and receipt into the later Flexible Pipes check. |
| [Wegert APK](https://github.com/isomorphismes/wegert/blob/713a6b25a2f04284b88af32ec963732f9a713a84/.github/actions/grease-host/action.yml) | Check the [portable launcher](../transfer-handoff/grease-c67.tsv) first. [FastChat](https://github.com/isomorphisms/fastchat/blob/e9d2e12824ae925f5027ef79c5b0e13c25e6dcce/.github/actions/pinned-grease/action.yml) may restore the exact host executable or rebuild it from Grease `8bad10b2` and Oils `5651cf97`. Both must match the original executable SHA-256. The ARMv7 numerical job only needs the compiler jobs. |
| [Transfer handoff](../transfer-handoff/action.yml) | Fetch the [A1](../transfer-handoff/grease-a1.tsv) and [C67](../transfer-handoff/grease-c67.tsv) packages, verify each launcher and run Cat Food's package checks before building the host fixture. |

The source action accepts the workspace-relative path to the pinned
Cat Food checkout as `catfood`. It verifies the owner code before the
bootstrap. The [builder](https://github.com/isomorphisms/ai-ci/blob/76983db8e89eba874189baccad90c4aaca5cf6fd/grease-fixtures/build.pi)
checks out five immutable inputs. The owner checks the actual revisions,
scope, build digest fields, executable bytes before and after copying,
version and smoke output. Trust in the other build observations comes
from that same-job builder. An arbitrary receipt and matching binary have
no independent authority. Neither source route requests the old ZIP.

## Download contract

Each line has one key, a tab and one value. Both kinds require
`archive_sha256` and `payload_sha256`. Duplicate, incomplete and mixed
records fail. The examples above are complete contracts.

* `actions-zip` checks the exact repository ID, artifact ID and name,
  live expiry flag and UTC deadline, advertised digest, source, workflow
  and successful run attempt via the GitHub API. If pinned, `gitlink`
  and `inherited` bind a top-level submodule in that source tree.
  The named `basename` must identify one regular member. The runner
  needs `gh` and read access to the owner's artifacts.
* `release-tar` fetches a specific GitHub release asset over HTTPS using
  `curl` and checks the exact regular `member` in the gzip tarball.
  Trust comes from the consumer's reviewed URL and digests.

Both paths hash the actual downloaded bytes before opening the archive.
Only the selected member is read into a fixed file. A transport failure
stops that route. A 404 alone does not establish why the file disappeared.

## Regression evidence

[Issue 542](https://github.com/isomorphisms/ai-ci/issues/542) records the
two failures. The [Flower failure ZIP](https://github.com/isomorphismes/flower/actions/runs/52606961786/artifacts/18180504149)
(`36c71cd5f4a7a0c84dfc0252c79334dca27ad950179cc7b5213191f24ffbd205`)
supplied the [request](evidence/flower-argv.json) and [stderr](evidence/flower-stderr.txt).
[Wegert's APK job](https://github.com/isomorphismes/wegert/actions/runs/52610028180/job/162798469899)
supplied the [ZIP request and 404](evidence/wegert-excerpt.txt) while
[ARMv7 math passed](https://github.com/isomorphismes/wegert/actions/runs/52610028180/job/162798469875).

The [Flower recovery ZIP](https://github.com/isomorphismes/flower/actions/runs/52614916584/artifacts/18183769879)
(`56f8aa48b87f4f4792298e31eeda625683a82b7d639c7b6124cf378948d8f096`)
contains the [separate build record](evidence/flower-build.tsv) and 46
zero exits. [Wegert's subsequent APK job](https://github.com/isomorphismes/wegert/actions/runs/52613988664/job/162812113248)
rebuilt the compatibility executable. These earlier runs establish the
two recovery paths. Neither established a fresh download of 12192502970.

## Reproduce locally

Use the [fixture workflow](../.github/workflows/dependency-preflight.yml)
checkout revisions. With absolute checkout paths in `ITHON`, `AICI` and
`CATFOOD`, run the following from any directory.

```text
"$ITHON/ithon" "$AICI/dependency-preflight/test-download.pi"
PYTHONPATH="$CATFOOD/profiles/rhs-evaluation" "$ITHON/ithon" "$AICI/dependency-preflight/test-source.pi" "$ITHON/ithon"
"$ITHON/ithon" "$AICI/dependency-preflight/preflight.pi" "$AICI/transfer-handoff/grease-a1.tsv"
```

The first two tests isolate the network, host and Git observations and
exercise real ZIP/tar parsing, file copying, hashing and a synthetic
executable. The third command downloads the actual A1 package.
