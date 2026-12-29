# Geometry acceptance review

**Keep the draft open.** [isomorphisms/ai-ci PR #272, “Independently check m004 travel and crochet material evidence”](https://github.com/isomorphisms/ai-ci/pull/272) was third by opening date on 27 December 2026. The two most important findings run in opposite directions. The atlas comparison rejects a geometrically valid endpoint. The crochet check approves changes that alter what a person would make.

## What the model understood

The October specifications distinguish movement through a mathematical space from construction of a physical object. Flower requires independent verification of the printable instructions, ledger and diagram.

The model kept these projects conceptually separate. It used an independent basis solve for the face maps, checked inverse pairs and edge cycles, and treated the yarn gauge as synthetic. It also isolated an unnecessary SnapPy dependency from Flower, which allowed that project to run. It correctly left physical construction and device use unverified.

The error was in deciding what would count as independent evidence. The model checked many properties of selected numbers and labels while leaving the mathematical validity of the reference result and the meaning of the human instructions partly unchecked.

## 1. The m004 reference drifts off the hyperboloid

The [declared test ray](https://github.com/isomorphismes/knot-complement/blob/41c510892f31661691b6f3a11514af1300fe855e/refactor/c/test_m004_atlas.c#L277-L299) starts at the center of tetrahedron 0, along the unit vector proportional to (37, 51, 77). It travels 12 units from an initial odometer reading of 2. Two independent computations found the same 37 crossings. The [draft’s long-path calculation](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/m004-atlas/accept.pi#L153-L181) also found 37 crossings.

| Endpoint check | Independent calculation | Draft’s expected value |
|---|---:|---:|
| x | 0.4475472700052655 | 0.4475520593621181 |
| y | 0.7167370237704516 | 0.7167439230453596 |
| z | 0.4663751092723136 | 0.4663790210063659 |
| t | 1.389790006684914 | 1.389799271651004 |
| x² + y² + z² − t² | −1.0000000000000000 | −1.0000079271850792 |

The x discrepancy is 165.4 times the [allowed error](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/m004-atlas/math_oracle.pi#L14-L23). More decisively, every admissible endpoint must satisfy the [hyperboloid constraint](https://github.com/isomorphismes/knot-complement/blob/41c510892f31661691b6f3a11514af1300fe855e/refactor/c/h3_ray.c#L6-L45). Let q be the draft’s expected point and let eᵢ = 2 × 10⁻⁸ (1 + |qᵢ|). Even moving all four coordinates within tolerance can change the quadratic form by at most Σ (2|qᵢ|eᵢ + eᵢ²) = 2.354 × 10⁻⁷ rounded up. The residual is 7.927 × 10⁻⁶. For this start and local arithmetic, the entire acceptance region misses the surface.

### Paired test

Both supplied TSV files are synthetic 512-field inputs to the unchanged [atlas checker](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/m004-atlas/accept.pi#L245-L264) under [Ithon d6e83969](https://github.com/dilapidated-shed/ithon/tree/d6e83969f82512e920fb17b44326cb54f31d015c). I measured its expected point in a diagnostic copy and replayed both files with the unmodified checker. Use each as the first file argument, followed by the preserved triangulation, SnapPy output path, wrong-permutation executable and frozen-tangent executable. The comparison precedes access to those four arguments.

| Input | Observed local result |
|---|---|
| m004-reference.tsv | Fails at line 180 with `ValueError: geodesic point`. |
| m004-drifted.tsv | Changes only the final position, tangent and forward frame vector to the checker’s values. Passes all field comparisons, five mutation checks and two malformed-input checks. Stops at the unavailable SnapPy import. |

The built-in self-test passes because it checks face maps, inverses, topology and holonomy without exercising this trajectory. Neither synthetic input is a native execution receipt.

### Independent calculation

For each ideal vertex use its spatial sign triple σᵢ from [the tetrahedron](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/m004-atlas/math_oracle.pi#L25-L34). Express the ray in the four ideal-vertex vectors (σᵢ/√3, 1). Its coefficients at distance s are

    bᵢ(s) = (Aᵢ cosh s + Cᵢ √(3/9899) sinh s) / 4.

Initially A = (1, 1, 1, 1) and Cᵢ = σᵢ · (37, 51, 77). The next face is the first coefficient to reach zero. Across face f, negate entry f and add its old value to each other entry, then apply the [vertex permutation](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/m004-atlas/math_oracle.pi#L134-L136). This rule follows by reflecting each ideal vertex in the face. It updates A and C using integers throughout.

The zero-based source faces, grouped in fives for reading, are `13220 23203 13113 13131 02223 22203 13220 23`. At s = 12 the final arrays are

    A = (744986, −23911, 126146, −86338)
    C = (−42794026, 1373513, −7246170, 4959490).

Evaluating with 55 and 90 decimal places gave identical exported values. A second calculation used successive Lorentz reflections at 50 and 80 decimal places and agreed to the displayed precision apart from final rounding. Both calculations take the same face table as given. Neither certifies its identity with the SnapPy census.

## 2. The view check misses the rendered rays

[The independent check](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/m004-view/accept.pi#L7-L22) compares four scalars from [one center ray](https://github.com/isomorphismes/knot-complement/blob/41c510892f31661691b6f3a11514af1300fe855e/refactor/c/test_m004_view.c#L145-L155) against a sphere of radius log(2)/8. [The renderer](https://github.com/isomorphismes/knot-complement/blob/41c510892f31661691b6f3a11514af1300fe855e/refactor/c/render_m004.c#L14-L41) uses radius 0.22 and pixel centers on a 96 × 64 grid. Neither dimension has a central pixel. Across nine frames, none of 55,296 rays samples (0,0). The [pipeline](https://github.com/isomorphisms/flexible-pipes/blob/daa04b396304b83430e2c55869b5c507b4aabdb2/pipelines/m004-followup-acceptance.json#L463-L495) hashes the image and frame records. Neither enters that comparison.

Reversing the horizontal sensor coordinate would leave the axial result unchanged. This is a source-level counterexample. The [candidate’s own tests](https://github.com/isomorphismes/knot-complement/blob/41c510892f31661691b6f3a11514af1300fe855e/refactor/c/test_m004_view.c#L50-L117) check more cases, but its corner assertion only requires a valid ray. The [32 interior returns](https://github.com/isomorphismes/knot-complement/blob/41c510892f31661691b6f3a11514af1300fe855e/refactor/c/test_m004_atlas.c#L259-L299) likewise stay inside candidate tests. Independent checks for [atlas paths](https://github.com/isomorphisms/flexible-pipes/issues/133) and [view ordering and budgets](https://github.com/isomorphisms/flexible-pipes/issues/134) remain incomplete.

## 3. Flower passes invalid instructions

I verified [the archived Flower run](https://github.com/isomorphismes/flower/actions/runs/39084876171/job/117549223741) against [its artifact](https://github.com/isomorphismes/flower/actions/runs/39084876171/artifacts/12121225383). All 46 stages exited successfully and all 92 recorded output and error digests matched. The source records identify Flower `e99fee4d` and ai-ci `6f20703e`. The increasing pattern has 65 stitches and 19 increases. The control has 32 stitches and no increases. The independent checks of 122 metric fields, 65 markers and 122 material edges are useful evidence for these synthetic examples.

I replayed the [stitch checker](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/flower-stitch/accept.pi#L75-L144) on separate copies, leaving the ledger intact. Text changes were made in both printed scales.

| Single change or control | Result |
|---|---|
| Original increasing pattern and original control | Both pass |
| Change the first parent from F0 to F1 | Rejected |
| Move the first link’s raw x coordinate from 85 to 86 | Rejected |
| Define sc as double crochet | Pass |
| Insert “Repeat round 3 once more before fastening off.” | Pass |
| Move the fastening-off instruction between rounds 0 and 1 | Pass |
| Claim a verified handmade object and proven constant negative curvature | Pass |
| Translate the first SVG link by 142 units so it lies on the second link | Pass |
| Supply /usr/bin/cat as the native rejection tester | Pass, ten option errors counted as ten rejections |

The parser ignores unrecognized instructions. [The diagram check](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/flower-stitch/accept.pi#L188-L202) reads raw coordinates without applying transformations. [The native rejection check](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/flower-stitch/accept.pi#L281-L289) accepts exit code 1 with any diagnostic. The archived job used the real tester and produced case-specific messages. The substitution demonstrates what the checker would accept. [The atlas has the same diagnostic weakness](https://github.com/isomorphisms/ai-ci/blob/6f20703ef8f065d3c99dd5398a09ee67c3b19a98/geometry/m004-atlas/accept.pi#L237-L243).

[The measurement assignment](https://github.com/isomorphisms/flexible-pipes/issues/136) requires independent correspondence among the pattern, ledger and measurement fields. [The pipeline](https://github.com/isomorphisms/flexible-pipes/blob/43e0c154204dc529e11db8b8f9461105bd09099a/pipelines/flower-followup-acceptance.json#L694-L705) only hashes the protocol and blank sheet. The [sheet](https://github.com/isomorphismes/flower/blob/e99fee4dec1b84fecbe8bf79d86107a412758ab9/crochet/handmade-measurements-empty.tsv#L1-L5) gives increasing paths through S64 and omits the corresponding [control paths ending at S31](https://github.com/isomorphismes/flower/blob/e99fee4dec1b84fecbe8bf79d86107a412758ab9/crochet/HANDMADE-PROTOCOL.txt#L39-L45). This is work the software can check before a person makes either sample.

## Merge decision

[Head 6f20703e](https://github.com/isomorphisms/ai-ci/commit/6f20703ef8f065d3c99dd5398a09ee67c3b19a98) is seven commits ahead and fifteen behind [base 7b334ec5](https://github.com/isomorphisms/ai-ci/commit/7b334ec561c561c60533c4197ec039423949a3f5). GitHub reported no merge conflict, no reviews and 13 successful pull-request workflows. The draft remains unmerged. The [17-file change](https://github.com/isomorphisms/ai-ci/pull/272/files) adds no geometry workflow. Both m004 attempts, [push](https://github.com/isomorphismes/knot-complement/actions/runs/38607549555/job/116002207928) and [pull request](https://github.com/isomorphismes/knot-complement/actions/runs/38607556868/job/116002234335), stopped at stage 11 of 31. The binary-only installation could not resolve PyX for SnapPy. They [pinned an earlier checker](https://github.com/isomorphismes/knot-complement/blob/41c510892f31661691b6f3a11514af1300fe855e/.github/workflows/m004.yml#L33-L39). No full m004 result exists from those runs.

Splitting off Flower would isolate the dependency problem, but the false passes would travel with it. First make the accurate trajectory pass and the drifted one fail at the stated tolerances. Compare off-axis rays from the actual scene and test returns and limits independently. For Flower, parse the whole recipe, validate the displayed connections and both measurement paths, and require the specific rejection reason for each deliberately broken case. Rerun each consumer with its revised checker pinned. Physical construction remains a separate question.
