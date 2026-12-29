# [isomorphisms/mbox PR #7, “Idriç: begin typed plaintext-index audit and SDF refile migration”](https://github.com/isomorphisms/mbox/pull/7)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**The audit fails to compile. The refiler is missing**

**What the evidence shows**

The hosted merge build failed on Neg Nat in decode_row and observed_messages, then reported undefined main. The workflow’s reference branch main has since disappeared. Its historical Python verifier accepted the 14-message fixture and rejected two separately rehashed changes. I moved the cut between unselected messages 8 and 9 by one byte, then in a fresh copy changed the first match from From to Subject in both indexes. The Idriç source independently compares only selected ordinals and ranges. It cannot distinguish those changes by those checks. That conclusion is from inspection. No Idriç or SDF execution succeeded here.

**Assessment**

The model treated agreement on selected ranges and hashes over supplied cuts as sufficient progress toward an independent scan. Its own description correctly ruled out live moves.

**Restoration order**

- Pin the historical reference at 64918c33 and fix natural-number subtraction. Build each Idriç entry point and run the unmodified fixture.

- Compare every source boundary and actual matching header as the scan runs. Require both altered fixtures to fail for the right reason, with duplicates preserved.

- Finish the Idriç builder, publication and archive staging. On disposable NetBSD mailboxes prove bounded use, delivery locking, crash recovery and preservation of appended mail before any live operation.

Hosted checks The hosted synthetic merge failed to compile. Its historical reference commit is now the tip of the mbox default branch. The workflow still requests main.

**Sources and recorded checks**

[New issue ai-ci #513](https://github.com/isomorphisms/ai-ci/issues/513) · [Failed build](https://github.com/isomorphisms/mbox/actions/runs/40024295705/job/120656455199) · [Reference checkout](https://github.com/isomorphisms/mbox/blob/c304bdef5ee50f106354df9203199e413f4bbb61/.github/workflows/idric-index-audit.yml#L37-L42) · [Selection comparison](https://github.com/isomorphisms/mbox/blob/c304bdef5ee50f106354df9203199e413f4bbb61/src/IndexAudit.idric#L161-L177) · [Row check](https://github.com/isomorphisms/mbox/blob/c304bdef5ee50f106354df9203199e413f4bbb61/src/Mail/Index/Plaintext.idric#L154-L169) · [Historical verifier](https://github.com/isomorphisms/mbox/blob/64918c33f103134a29bb6c44d8aa9e5b075f8afe/bin/plaintext-index.py#L403-L487) · [c304bdef5ee50f106354df9203199e413f4bbb61](https://github.com/isomorphisms/mbox/commit/c304bdef5ee50f106354df9203199e413f4bbb61) · [0bd666cde6b7f78fdaa9c4c765b927fa2a01d899](https://github.com/isomorphisms/mbox/commit/0bd666cde6b7f78fdaa9c4c765b927fa2a01d899) · [64918c33f103134a29bb6c44d8aa9e5b075f8afe](https://github.com/isomorphisms/mbox/commit/64918c33f103134a29bb6c44d8aa9e5b075f8afe) · [12 paths in the PR diff](https://github.com/isomorphisms/mbox/pull/7/files)
