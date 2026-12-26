# Sean Tilson archival investigation, 22 December 2026

The surname in the source records has one l. The original assistant
reported logging the three documents and subsequently acknowledged that
the PDFs were still temporary. The evidence supports logging and downloading.
The earlier progress wording about updating the entry with archived documents
was ambiguous. I found no explicit final claim that Flexible Pipes had cached
all three. The omission was leaving the separate caching requirement unresolved
and failing to report that gap until asked.

## Recovered evidence

Times are UTC. The response times come from preserved HTTP headers. The
download bodies, metadata, earlier replies and commits survive. A complete
process trace is unavailable, so exact command lines, any unobserved storage
attempt and the state of other private stores remain unknown.

1. At 15:43:41 an attempted retrieval saved an 11,832-byte HTML response
   with HTTP 503 under a PDF filename. The other two initial responses
   redirected to archived PDF bodies. At 15:44:02–04 the three direct
   Wayback responses returned HTTP 200 and application/pdf. Their original
   links, Memento times, archive paths and content lengths match the
   [capture ledger](https://github.com/isomorphisms/flexible-pipes/blob/af01bf37b089c2976561a0ec2b773e1271aa3c08/scripts/teaching/captures.tsv).
   The three surviving bodies parse as PDFs and reproduce all three SHA-256
   values. This is evidence of retrieval beyond URL discovery. The time of
   the independent format check is later than the download.
2. At 15:45:36 [the teaching branch commit](https://github.com/isomorphisms/flexible-pipes/commit/af01bf37b089c2976561a0ec2b773e1271aa3c08)
   changed only README.md, captures.tsv, classroom.tsv and sources.tsv.
   Its five push jobs covered [handoff](https://github.com/isomorphisms/flexible-pipes/actions/runs/51099986196),
   [delivery](https://github.com/isomorphisms/flexible-pipes/actions/runs/51099986257),
   [pinning](https://github.com/isomorphisms/flexible-pipes/actions/runs/51099986275),
   [transfer](https://github.com/isomorphisms/flexible-pipes/actions/runs/51099986280)
   and [forking](https://github.com/isomorphisms/flexible-pipes/actions/runs/51099986375).
   None exercised this collection. A default-branch search misses the
   teaching branch. Document bodies belong outside Git.
3. The [paired collection](https://github.com/isomorphisms/flexible-pipes/blob/bc8c3dec0dd6f9410b9dedc3001288db8dc47e6f/scripts/teaching/paired/README.md)
   carried forward the three checksums. Its repository-only cache run
   excluded the Wayback records. Neither recovered cache directory had
   any of the three objects. None of the five retained receipts listed
   their IDs. Running the gate against each returned three missing objects.
   The separate Wayne State catalog has no matching URL or digest.
4. A privately saved source tar at 16:14 was reopened during this audit.
   Its SHA-256 is `44b483b656ef61c1ca77ef1409cfb66971028a283bf2dfc46c5db47cdd6b7740`.
   The embedded PDF bytes match the earlier downloads. The three individually
   saved reading copies differ and were excluded from the import.

| ID | Source | Original bytes | Pages | Separate reading copy bytes |
| --- | --- | ---: | ---: | ---: |
| T423 | [Teaching statement](https://web.archive.org/web/20211206083151id_/https://seantilson.com/wp-content/uploads/2013/01/SeanTilson-TeachingStatement.pdf) | 62,602 | 3 | 87,550 |
| T424 | [Research statement](https://web.archive.org/web/20211206090204id_/https://seantilson.com/wp-content/uploads/2018/01/Sean-Tilson-Research-Statement.pdf) | 234,736 | 6 | 277,983 |
| T425 | [CV](https://web.archive.org/web/20211206074335id_/https://seantilson.com/wp-content/uploads/2018/01/Sean-Tilson-CV.pdf) | 69,026 | 6 | 99,914 |

## Why the omission escaped

The [generic stage verdict](https://github.com/isomorphisms/ai-ci/blob/787130b098b503451f9fb87416b42f734efd843d/stage-verdict/src/aici_stage_verdict.c#L430-L458)
evaluates selected obligations. It cannot infer a storage obligation from
a discovery ledger. There is no evidence that it evaluated this task.
The [owner's cache](https://github.com/isomorphisms/flexible-pipes/blob/bc8c3dec0dd6f9410b9dedc3001288db8dc47e6f/scripts/teaching/paired/cache.py)
can accept a hit, import or download. It checks a pinned length, PDF prefix
and digest, compares existing objects or atomically replaces a new one, then
writes a receipt. A new object need not be reopened before that receipt says
`verified`. The [independent check](README.md) instead takes its obligations
from an outside selection and requires an actual storage readback.

## Separate recovery

The new import ran with `--person tilson --import-dir` on the recovered
originals. The earlier ledger and the one used by the importer are identical
(SHA-256 `1fbc3d239eee3603b783fb5e749ca186d522c7c9094a2063532632a3f50cb4cd`).
The importer wrote three digest-named objects and a new receipt in an empty
private cache. The local objects alone returned `storage_unverified`. The
saved ZIP was independently retrieved by file identity and version. Its
369,077 bytes have SHA-256
`b5c8cf96cdef56fa970ca5f8430373bfd133f7ad361acc8d0a45f6bad9798421`.
The gate accepted all 366,364 document bytes against both the working cache
and a fresh expansion of the restored copy. This establishes the new archive
only. It provides no receipt for a write during the initial collection.

For Wayne State, the recovered encrypted parts matched all 34 Git blob IDs at
[the sealed snapshot](https://github.com/isomorphisms/flexible-pipes/commit/61bb4d41b32d46d19bc9ff041994819eaa337f58).
The owner restore authenticated the joined ciphertext and verified 1,993
rows and 1,815 distinct originals. The independently pinned
[catalog](https://github.com/isomorphisms/flexible-pipes/blob/1d9da7fde3a5a60d8a2190d2b919877a86c7b8b1/scripts/teaching/wayne/catalog/documents.tsv)
has SHA-256 `70649b1a386a0baaef536d9862ebd5287a9ab932566df077e23062df75c0c108`.
The gate checked 279 selected rows against both the authenticated ZIP and a
freshly retrieved private reading ZIP. The same 277 distinct originals
passed in both. There were 27 teaching-related rows for 26 people, including
one combined document, two further research rows and 250 CV rows. The checks
do not establish complete departmental coverage or the quality of instruction.
