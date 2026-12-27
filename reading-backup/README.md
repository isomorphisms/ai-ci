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
truncation, orphan rows, bad digests and missing data. Two ReadEra positions
may have identical contents under different text keys. A repeated `sha1`
key fails even if the ratios agree and the archive digests are valid.
The migration controls check that valid replacement ZIP hashes cannot
conceal source changes.
They exercise all three database versions with the historical defaults. The
Flexible Pipes host replay runs `ithon reading-backup/seed_legacy.pi` with its
fresh evidence directory to generate the synthetic v3 input for the real converter.

This verifies supplied archive bytes. Physical export and restore require
independent observations of the installed app and its private data. APK update
qualification belongs to the [Android signing gate](../android-signing/) and
its corresponding device receipts.

Track [AI-CI #306](https://github.com/isomorphisms/ai-ci/issues/306),
[Flexible Pipes #238](https://github.com/isomorphisms/flexible-pipes/issues/238)
and [Remind Me to Read PR #4](https://github.com/isomorphisms/remind-me-to-read/pull/4).
