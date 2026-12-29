# Remind Me to Read independent backup checks

The AI-CI integrity oracle checks a supplied complete-library ZIP. It verifies
its manifest, SHA-256 and length for each payload, filename allowlist, reading
schema, and row relationships. The independent migration comparator also
checks the original rescue TAR and reads the enclosed SQLite v1–v3 library.
It compares private EPUB and TXT bytes, reading positions, paper books,
bookmarks, sessions, and ReadEra records with the portable ZIP.

Run both entry points and the 40 controls through checked Ithon. The hosted
workflow pins the frontend to `d6e83969f82512e920fb17b44326cb54f31d015c`.

```sh
ithon reading-backup/verify.pi /path/to/verified-export.zip
ithon reading-backup/compare_legacy.pi /path/to/rescue.tar /path/to/verified-export.zip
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

## Scope

This verifies supplied archive bytes. Physical export and restore require
independent observations of the installed app and its private data. APK update
qualification belongs to the [Android signing gate](../android-signing/) and
its corresponding device receipts.

Track [AI-CI #306](https://github.com/isomorphisms/ai-ci/issues/306),
[Flexible Pipes #238](https://github.com/isomorphisms/flexible-pipes/issues/238)
and [Remind Me to Read PR #4](https://github.com/isomorphisms/remind-me-to-read/pull/4).
