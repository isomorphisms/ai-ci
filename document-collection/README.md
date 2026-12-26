# Document collection acceptance

A collection passes when a fresh reader can open **every requested original**
from the producer's cache and from a separately retained copy. The
[December 22 Tilson investigation](tilson.md) shows why both checks matter.

## Who supplies the evidence

The consumer freezes the full source ledger and SHA-256 independently of
the producer. A reviewed revision or a protected earlier acquisition is a
suitable source. Never build the selection by listing successful downloads.
The reader checks every row selected by the profile, including rows without
a successful receipt. A missing object blocks the collection.

The archive owner records the ZIP digest before transfer. A trusted consumer
reopens the object from its intended persistent store after the writer exits,
without network access to the original sources. Supply that restore, its
expected digest and the storage identity from outside the candidate's write
authority. Keep caches, archives, keys, private receipts and extracted text
outside Git. Only the source references, digests and aggregate findings belong
in a public review.

## Inputs

Use the [composite action](action.yml) pinned to a reviewed ai-ci commit,
or run [verify.pi](verify.pi) with the same seven positional inputs in order.
All paths should be absolute.

| Action input | Meaning |
| --- | --- |
| `profile` | `paired` or `wayne` |
| `ledger` | Independently reviewed captures.tsv or catalog/documents.tsv |
| `ledger_sha256` | Digest of the exact ledger, including header and order |
| `evidence` | Path to the paired receipt inside its cache, or the Wayne capture directory |
| `readback` | ZIP reopened from the specified store, separate from the cache |
| `archive_sha256` | Expected digest of that whole ZIP |
| `store` | Consumer-owned canonical absolute storage directory or exact Library file ID followed by `@` and its version |

For a filesystem store the reader opens `STORE/ARCHIVE_SHA256.zip`. The
consumer must control this location and establish its persistence. For a
Library restore the reader checks the file ID and version extended attributes.
A local file name or user-set attribute alone cannot attest to a remote write.
Trust the consumer's actual storage retrieval and independently pinned inputs.
A test directory exercises offline mechanics only. The gate makes no claim
about retention after the read or about who originally issued a network request.

The first four inputs alone are useful for diagnosing prior captures.
The command always exits nonzero in this mode, including when every local
object passes. Only an exit of zero with the final `PASS` row accepts the
collection. That row binds the count, whole ledger, archive digest, backend
and hash of the storage identity. Earlier rows identify the individual
payloads. Keep those rows private. Inaccessible evidence remains unverified.

### Paired PDFs

Use [Flexible Pipes' paired importer](https://github.com/isomorphisms/flexible-pipes/blob/bc8c3dec0dd6f9410b9dedc3001288db8dc47e6f/scripts/teaching/paired/cache.py)
with the selected people and the corresponding capture ledger. For a
no-network recovery, give `--import-dir` a directory of the original files
named by source ID without an extension. The producer verifies length and
SHA-256, stores bodies under their digests and emits a run-specific TSV.
A hit can reuse earlier bytes. Do not infer a fresh fetch from `verified`.

Package the selected digest-named objects at ZIP root with the unmodified
run receipt named `receipt.tsv` and the reviewed ledger named `captures.tsv`.
One example invocation for recovery is
`python3 "$FP/scripts/teaching/paired/cache.py" "$CACHE" --person tilson --import-dir "$INPUT"`.
To repeat acceptance after losing the working directory, unpack the trusted
restored ZIP in a fresh private directory. Use its `receipt.tsv` as evidence
and the separately pinned Git ledger as the expectation. Retain the original
ZIP as the readback input.

Each receipt must bind exactly one selected ID, the exact archived URL, the
digest and status `verified`. The URL must encode the reviewed timestamp and
original URL. The source ledger also retains the WARC identity. The reader
requires a PDF header, a final EOF marker, strict parsing and an accessible
page tree and page content. A renamed HTML response fails even if its length
and SHA-256 agree with a bad pin.

### Wayne State

Use the [catalog](https://github.com/isomorphisms/flexible-pipes/blob/1d9da7fde3a5a60d8a2190d2b919877a86c7b8b1/scripts/teaching/wayne/catalog/documents.tsv)
and [original capture directory](https://github.com/isomorphisms/flexible-pipes/blob/1d9da7fde3a5a60d8a2190d2b919877a86c7b8b1/scripts/teaching/wayne/capture.py).
The profile selects teaching, portfolio, embedded, combined, research and cv.
Each person, role and source remains a separate obligation even when several
rows share bytes. Preserve the URL-keyed cache and its six-field TSVs. The
reader binds the requested and resolved URLs, type, digest, size and time.
A retained ZIP alone cannot recreate evidence of an earlier cache operation.

Read the private ZIP or the authenticated ZIP returned by
[restore.py](https://github.com/isomorphisms/flexible-pipes/blob/61bb4d41b32d46d19bc9ff041994819eaa337f58/scripts/teaching/wayne/restore.py).
It must contain the identical documents.tsv and each original under its
catalog stem. The HTML original ends in `.html.txt`. The derivative ending
in `.txt` cannot substitute for it. The reader checks HTML body structure,
loads DOCX packages and runs the Wayne converter's isolated LibreOffice
reader for legacy Word files. Run document readers in an isolated environment
without credentials or network access. The checks establish format and
identity against the reviewed ledger. Authors, professional roles, teaching
content, and missing public documents still require review.

## Reproduction

Use the [checked Ithon runner](https://github.com/dilapidated-shed/ithon/tree/d6e83969f82512e920fb17b44326cb54f31d015c)
and [Flexible Pipes](https://github.com/isomorphisms/flexible-pipes/tree/bc8c3dec0dd6f9410b9dedc3001288db8dc47e6f)
pinned in the action. Provision [readers.txt](readers.txt) in the runner's
host environment and provide `soffice` for legacy DOC. Set `PYTHONPATH` to
the pinned Flexible Pipes `scripts/history` directory. This reuses the
[History SHA-256 function](https://github.com/isomorphisms/flexible-pipes/blob/bc8c3dec0dd6f9410b9dedc3001288db8dc47e6f/scripts/history/history_index.py).
The verifier never invokes a downloader, repairs a cache, or executes code
from an evidence archive. The current profile limits individual objects to
32 MB, ledgers to 16 MB and ZIPs to 512 MB.

Run `"$ITHON" "$AICI/document-collection/test.pi" "$ITHON" "$FP"` with absolute
paths to the Ithon executable and both checkouts. The
[workflow](../.github/workflows/document-collection.yml) tests the real
importer with freshly generated documents under temporary test pins, removes
the inputs and starts a separate reader. It exercises missing work, partial
bodies, bad formats, changed sources, substituted bytes, false receipts and
lost or damaged archives. Its synthetic control does not certify a live archive.
