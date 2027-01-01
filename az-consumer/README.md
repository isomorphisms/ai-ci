# Check an AZ change against Cat Food

Run [AZ and Cat Food offline search](../.github/workflows/az-consumer.yml)
with the full AZ and Cat Food commit IDs. The default pair is
[AZ #29](https://github.com/Ashtray-Archer/az/pull/29) at
`fa231dab2d0a654530d191067f531cc515bac807` and
[Cat Food at 5e1b146](https://github.com/isomorphisms/catfood/commit/5e1b1464299dffc440da5b9ea017bf17be773764).
The [archive check](../catfood-upgrade/README.md#packaged-migration) also
installs the previous AZ and upgrades it on three simulated device profiles.
Changes in another repository require a new dispatch or a pin update here.
A passing check only covers its recorded pair. The workflow saves the input
hashes, observations, Ithon receipt and Grease build records together.

## What failed

AZ asked curl to put the search response in a file and write the HTTP code
to stdout. Both [old follower fixtures](https://github.com/isomorphisms/catfood/blob/9599dd1ba25227d34fe682f9e8a5e710590b24b5/.github/workflows/followers.yml)
wrote HTML to stdout. The installed command reported transport failure with
HTTP status `000`. The phone and tablet package rows also selected earlier
revisions. Testing a checkout by itself can hide either stale package.

For a changed producer, run its new executable with the previous consumer
fixture and the proposed replacement. Keep the old failure as a control.
Check response files, stdout, exit status and the consumer's interpretation
together. Resolve the installed path and compare the bytes with the producer
commit independently of the manifest. This covers one dependency in
[#190](https://github.com/isomorphisms/ai-ci/issues/190) and the failure
pattern in [#426](https://github.com/isomorphisms/ai-ci/issues/426).

## Local replay

Use Linux, jq, a source-built Grease executable and the
[checked Ithon launcher](https://github.com/dilapidated-shed/ithon/tree/d6e83969f82512e920fb17b44326cb54f31d015c).
Set `AZ`, `CATFOOD` and `PREVIOUS` to checkouts of the two candidates and
the historical Cat Food revision `9599dd1ba25227d34fe682f9e8a5e710590b24b5`.
Supply the two expected full commits independently.

```sh
"$ITHON" az-consumer/replay.pi "$AZ" "$AZ_SHA" "$CATFOOD" "$CATFOOD_SHA" "$PREVIOUS" "$GREASE"
```

[The replay](replay.pi) verifies the exact inputs and checks that both
follower steps copy the shared fixture before their search. It checks the
production contract in `ci/az-consumers.tsv`. For each ABI
it checks a unique package row, runtime dependency, repository, revision,
URL, entry point and SHA-256. It runs Cat Food's `cf_extract` on the file in an
empty directory, creates the stable package link, and invokes that link
with a fresh home and the actual consumer transport. The transport records
the request arguments. No real Amazon request or account is needed.

| Case | Required observation |
| --- | --- |
| Duplicate ASIN in an HTTP 200 body | One unverified row, unknown price and availability |
| Same body with HTTP 503 | Exit 22, HTTP error, zero rows |
| Each original stdout-only fixture | Exit 1, transport error, code 000, no rows |
| Old manifest, duplicate row, bad pin, digest or entry point | Reject the affected package |
| Link back to checkout or changed installed bytes | Reject before execution |

This is a host replay of package extraction and search. The workflow
wiring check inspects source. The full provisioner, follower jobs, Android
hardware and live catalog remain separate checks.
