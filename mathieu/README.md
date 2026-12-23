# Independent Mathieu oracle

`reference.g` uses GAP's permutation-group and finite-field implementations, reading the original ATLAS cycle expressions from the consumer. It independently computes orders, successive point stabilizers and five-transitivity, all design blocks, unique five-subset coverage, the 4096 codewords and their weight distribution, and actual generator preservation. It never enumerates M24.

`check.grease SOURCE HEAD ENGINE GAP GAP_ROOT EVIDENCE` compares 5,009 exact
reference lines against the ICK-built native engine. Every checked word
image, all 132 hexads and 759 octads, and all 4,096 Golay words must agree.
Each of the word, design and code corruptions must yield an actual difference.
The native engine's tests exercise the exact permutations and reject invalid
maps and blocks.

The hosted workflow builds the pinned Mathieu engine in Debug and Release,
checks both profiles against GAP, and retains their outputs and exact source
receipts. [materials.tsv](materials.tsv) records the producer, compiler and
GAP source packages. Grease runs through the scoped host fixture action.
Whole-runtime admission, application execution, APK signing and delivery
have their own requirements under the [Mathieu build assignment](https://github.com/isomorphisms/flexible-pipes/issues/244).
