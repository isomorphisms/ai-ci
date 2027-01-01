# Remind Me to Read independent backup checks

The AI-CI integrity oracle checks a supplied complete-library ZIP. It verifies
its manifest, SHA-256 and length for each payload, filename allowlist, reading
schema, and row relationships. The independent migration comparator also
checks the original rescue TAR and reads the enclosed SQLite v1–v3 library.
It compares private EPUB and TXT bytes, reading positions, paper books,
bookmarks, sessions, and ReadEra records with the portable ZIP.

Run both entry points and the 40 original controls plus the recovery cases through checked Ithon. The hosted
workflow pins the frontend to `d6e83969f82512e920fb17b44326cb54f31d015c`.

```sh
ithon reading-backup/verify.pi /path/to/verified-export.zip
ithon reading-backup/compare_legacy.pi --require-source /path/to/rescue.tar /path/to/verified-export.zip
ithon reading-backup/self-test.pi
```

The controls cover traversal, duplicate ZIP members, unknown versions,
truncation, orphan rows, bad digests and missing data. The migration controls
check that valid replacement ZIP hashes cannot conceal source changes.
They exercise all three database versions with the historical defaults. The
Flexible Pipes host replay runs `ithon reading-backup/seed_legacy.pi` with its
fresh evidence directory to generate the synthetic v3 input for the real converter.

## Why the standalone check rejects duplicate ReadEra positions

The [app schema](https://github.com/bl4ckb4ll/remind-me-to-read/blob/15033b9188c7367d2cc0a627f6c0991af074fa23/app/src/main/java/org/isomorphisms/remindmetoread/BookStore.java#L58-L61)
uses the text field `sha1` as the primary key. The [restore loop](https://github.com/bl4ckb4ll/remind-me-to-read/blob/15033b9188c7367d2cc0a627f6c0991af074fa23/app/src/main/java/org/isomorphisms/remindmetoread/PortableBackup.java#L430-L460)
inserts every row in one transaction. A second row with the same key can
abort the restore even when every file digest matches.

The ZIP tests regenerate the manifest after changing the database. Two rows
with distinct keys and the same position must pass. Two identical rows must
fail, as must two rows with the same key and ratios of 0.50 and 0.75. These
cases run without a rescue TAR so the legacy comparator cannot hide a gap
in the standalone verifier.

## Column types and migration

The [restore code](https://github.com/bl4ckb4ll/remind-me-to-read/blob/15033b9188c7367d2cc0a627f6c0991af074fa23/app/src/main/java/org/isomorphisms/remindmetoread/PortableBackup.java#L374-L386)
rejects JSON booleans. A comparison of row values alone can equate a false
chapter or bookmark page with the original zero. The archive check validates
each column before the migration comparison. Both entry points must reject
the rehashed boolean fixtures.

The portable profile follows the [database declarations](https://github.com/bl4ckb4ll/remind-me-to-read/blob/15033b9188c7367d2cc0a627f6c0991af074fa23/app/src/main/java/org/isomorphisms/remindmetoread/BookStore.java#L42-L84).
Integer columns require signed 64-bit JSON integers. This deliberately rules
out coercions such as 5.0 for an integer offset. Text can be empty. Only
epub_path, source_uri and source_sha1 may be null, subject to the book file
rules. ReadEra ratios accept integers and real numbers in the closed interval
from zero to one.

## Interrupted writes

After a forced stop, reading.sqlite may already contain uncommitted pages.
The comparator stages the captured rollback journal alongside that file and
lets SQLite recover the disposable copy. The original TAR remains read-only.
The regression starts with a known committed ZIP, freezes a pending write
and confirms that the main file alone gives the wrong answer. Restoring the
journal must recover the committed rows and preserve the original TAR digest.

## Establishing which files came from the stopped app

[Issue 537](https://github.com/isomorphisms/ai-ci/issues/537) also exposes a
limit of SQLite recovery. A prefix ending exactly after a complete journal
segment can restore only some rows and still pass `integrity_check`.
Two different committed histories can leave identical main files paired
with different, equally long rollback journals. The independent check needs
evidence from the source before trusting recovery.

For a migration run, use `--require-source` even when no journal is present.
Keep the trusted capture program's two measurements in a separate file named
`rescue.tar.source.sha256` next to `rescue.tar`. Each line is the lowercase
SHA-256 of the entire TAR followed by one LF. The source computes the first
before transfer and the second afterward, with the application stopped
throughout. Both must equal the digest of the bytes the verifier stages in
a private temporary file. Hashing an old TAR twice cannot replace this record.
The caller must retain the original trusted measurements separately. This
format alone cannot authenticate who made them or rule out pre-existing
damage on the device.

The verifier rejects mixed WAL and rollback state, orphan shared memory,
unrecognized database components and ambiguous paths. It lets SQLite recover
a separate writable database from the matched rollback journal or WAL,
rebuilds the shared memory index and checks integrity and foreign keys before
reading the four tables. It returns `source-digests-matched` on success.
The recovery controls exercise real interrupted and committed writes to
9,001 sessions, changed and shortened journals, stale and malformed
measurements, WAL recovery and structural failures.

A bare database without measurements may be compared as `supplied-bytes-only`
for historical synthetic host fixtures by omitting `--require-source`.
This result cannot qualify migration. Any sidecar, including an empty journal,
requires source measurements. A present measurement file is always checked.

## Scope

This verifies supplied archive bytes. Physical export and restore require
independent observations of the installed app and its private data. APK update
qualification belongs to the [Android signing gate](../android-signing/) and
its corresponding device receipts.

Track [AI-CI #306](https://github.com/isomorphisms/ai-ci/issues/306),
[Flexible Pipes #238](https://github.com/isomorphisms/flexible-pipes/issues/238)
and [Remind Me to Read PR #4](https://github.com/isomorphisms/remind-me-to-read/pull/4).
