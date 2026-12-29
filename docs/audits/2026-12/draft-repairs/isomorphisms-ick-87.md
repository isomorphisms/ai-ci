# [isomorphisms/ick PR #87, “IDK: complete signed E5M3 negation/comparisons and independent exact arithmetic oracle”](https://github.com/isomorphisms/ick/pull/87)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Sampled drafts

**Keep the nine-bit experiment separate from FP8**

**What the evidence shows**

The branch adds negation and numeric comparisons to an existing signed type. A host build of its C oracle matched an independent binary64 calculation on all 262,144 pairs for addition, subtraction, equality and ordering. That checks 1,048,576 C results. The same 0x78 means 1 here, 256 in E4M3, 32,768 in E5M2 and 1.0625 in Ootomo storage. The separate C correction landed Oct 19. I found no independent ai-ci acceptance for this IDK head and did not rerun D or ARM.

**Assessment**

The pre-existing nine-bit type made the initial reading plausible. The model later respected the correction. I found no arithmetic defect or evidence of substituting this result for standard FP8.

**Restoration order**

- Keep the signed D operations and independent oracle on idk. Leave the C migration separate.

- Test the four interpretations of 0x78 and require a deliberately swapped format to fail. Recheck all unary codes and pairs in owned IDK debug and optimized builds.

- Obtain independent ai-ci verification of those exact results before accepting the experiment. No device claim is needed.

No new ai-ci issue. The signed experiment respects the later format correction.

Hosted checks Six workflows succeeded. The compact representations run checked out this head. Independent ai-ci acceptance of that revision remains open.

**Sources and recorded checks**

[Original scope](https://github.com/isomorphisms/flexible-pipes/issues/65) · [Correction](https://github.com/isomorphisms/flexible-pipes/issues/83) · [D operations](https://github.com/isomorphisms/ick/blob/554091f33894f664ed27e6150a66f02bf47ab7c0/dmd/library/icky/imprecise.d#L328-L360) · [C oracle](https://github.com/isomorphisms/ick/blob/554091f33894f664ed27e6150a66f02bf47ab7c0/dmd/qualification/representations/oracle.c#L123-L240) · [C migration](https://github.com/isomorphisms/ick/commit/50916b6d4f2fcaaa9b1472b7bcdc8bba59e0d5ff) · [554091f33894f664ed27e6150a66f02bf47ab7c0](https://github.com/isomorphisms/ick/commit/554091f33894f664ed27e6150a66f02bf47ab7c0) · [dc61d6a606be969824549f085ffbeda7842dbd68](https://github.com/isomorphisms/ick/commit/dc61d6a606be969824549f085ffbeda7842dbd68) · [45a65d8b8c8928843b1bdaa1e737ce8b5ae814e0](https://github.com/isomorphisms/ick/commit/45a65d8b8c8928843b1bdaa1e737ce8b5ae814e0) · [2d8ee3e093d2d447f4a7452bba7e549b78a734b3](https://github.com/isomorphisms/ick/commit/2d8ee3e093d2d447f4a7452bba7e549b78a734b3) · [13 paths in the PR diff](https://github.com/isomorphisms/ick/pull/87/files) · [DMD compact representations](https://github.com/isomorphisms/ick/actions/runs/38205657716) · [DMD baseline](https://github.com/isomorphisms/ick/actions/runs/38205657745) · [DMD Icky D Unicode](https://github.com/isomorphisms/ick/actions/runs/38205657728) · [IDK runtime and Phobos](https://github.com/isomorphisms/ick/actions/runs/38205657712) · [ICK pruned language gate](https://github.com/isomorphisms/ick/actions/runs/38205657707) · [Android ABI foundation](https://github.com/isomorphisms/ick/actions/runs/38205657720)
