# Remind Me to Read independent backup checks

The AI-CI integrity oracle checks a supplied complete-library ZIP. It verifies
its manifest, SHA-256 and length for each payload, filename allowlist, reading
schema, and row relationships. The independent migration comparator also
checks the original rescue TAR and reads the enclosed SQLite v1–v3 library.
It compares private EPUB and TXT bytes, reading positions, paper books,
bookmarks, sessions, and ReadEra records with the portable ZIP.

Run both entry points and the 24 controls through checked Ithon. The hosted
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

## Scope

This verifies supplied archive bytes. Physical export and restore require
independent observations of the installed app and its private data. APK update
qualification belongs to the [Android signing gate](../android-signing/) and
its corresponding device receipts.

Track [AI-CI #306](https://github.com/isomorphisms/ai-ci/issues/306),
[Flexible Pipes #238](https://github.com/isomorphisms/flexible-pipes/issues/238)
and [Remind Me to Read PR #4](https://github.com/isomorphisms/remind-me-to-read/pull/4).
