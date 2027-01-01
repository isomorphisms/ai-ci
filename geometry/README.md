# Independent geometry follow-up acceptance

These are three deliberately different contracts. They import no candidate
implementation. The existing H3 ray checker remains on its own accepted branch;
this directory does not copy or supersede that check.

## Executable commands

All first-party executable source here is Ithon (`.pi`) and must enter through
the pinned Ithon frontend, currently d6e83969f82512e920fb17b44326cb54f31d015c.
Set `ITHON_CHECK_RECEIPT` to retain checked-source and lowered-source digests.
The inherited Python interpreter/library inside Ithon and the foreign SnapPy
module are explicit runtime boundaries, not first-party `.py` programs.

Each `accept.pi --self-test` checks its positive fixture and bounded independent
mathematics. Actual candidate acceptance uses these arguments:

| Checker | Arguments after accept.pi |
| --- | --- |
| m004-atlas | CANDIDATE.tsv PRESERVED.tri SNAPpy.tsv WRONG_PERMUTATION_BINARY FROZEN_TANGENT_BINARY |
| flower-stitch | ARTIFACT_DIRECTORY increasing-or-control TEST_STITCH_BINARY |
| m004-view | VIEW.tsv beside the renderer's m004.ppm |

Flower artifacts are `increasing-1.tsv`, `increasing-1.txt`, `increasing-1.svg`
and corresponding scale 2 files; control uses the `control` prefix.
The Kitchen wrapper controls run `common/kitchen_controls.pi GREASE RECIPE
ITHON CHECKER` with observed absolute paths. They execute a real passing
self-test, reject four relative/missing paths, and propagate a failing checker.
These are execution-routing controls, not mathematical or promotion acceptance.

## m004 atlas

The candidate must supply all 512 scalar observations. The checker independently
solves four basis-image equations for each face transition, rather than using
the candidate's reflection/permutation construction. Three ideal face vertices
map to their ordered partners and the oriented normal maps to the negative
normal in the destination cell. It reconstructs two degree-six edge classes,
one ideal cusp, and its link counts V=4, E=12, F=8. Eight Lorentz and paired-inverse
checks run in the independent self-test.

Each reported crossing is compared with the first positive plane event. The
four-event sample is developed back to a single analytic geodesic, retaining
the full parallel camera frame. For the separate 12-unit test the direction
is proportional to (37, 51, 77). In the ideal vertex basis the position
coefficients have the form (a cosh s + c √(3/9899) sinh s) / 4. The checker
updates a and c as integers across each face and orders the roots by cross
multiplication. Rationalizing the growing exponential coefficient prevents
loss of precision near the last crossing. Two perpendicular camera axes
travel with the same integer face changes. The reference frame must stay
orthonormal and the observed endpoint must stay on the hyperboloid.

The self-test checks 37 crossings and the high-precision endpoint at distance
12. The odometer includes the initial offset 2. The candidate comparison also
rejects eight semantic changes, including an off-surface position, missing
crossing and changed forward axis, and two malformed streams. Both separately
compiled candidate mutants must exit 1 with their specific edge-cycle or
incoming-seam diagnostic.

The same execution imports **SnapPy 3.3.2**, loads the preserved triangulation,
compares it to census `m004`, checks actual gluing data, regular ideal shapes,
one cusp and volume 2.029883212819307, and saves its equations/cusp observations.
Use binary wheels only for this foreign dependency and retain acquisition
digests. This is established mathematical-software execution, not a Sage
interval proof or independently deployed acceptance service.

Primary sources: the pinned [SnapPy triangulation fixture](https://github.com/3-manifolds/SnapPy/blob/c3da53c2b3105489b4d71531c4f781c92b237753/src/snappy/tests/files/example_m004.tri)
and [SnapPy Manifold reference](https://snappy.computop.org/manifold.html).
The numerical tolerance is 2e-8 times (1 + magnitude of expected value).

## Crochet material

The checker reconstructs the 8,12,18,27 counted rounds from the rule “one child
per parent, and one additional child in each odd zero-based parent in later
rounds.” It checks 65 actual single crochets, 19 inserted children, every stable
identity, parent/child ordinal, cyclic adjacency, seam and noncounting chain.
The no-increase control has four rounds of eight, 32 counted stitches and no
insertions. These are finite joined-round annular constructions.

The version 1 instructions use a fixed legend, setup and closing text. The
checker reconstructs all per-parent work and rejects unknown extra steps,
early fastening, altered stitch definitions and unsupported claims. Two
drawing scales must preserve ledger and instructions byte for byte and the SVG's exact material/foundation/incidence/seam identifiers. It also
checks parent-line endpoints, material and foundation positions, increase marks
and cyclic seam paths. A duplicated identity and a rewired parent line whose ID
is unchanged both fail. This diagram format uses one coordinate system.
Transforms and styling overrides that could change the shown connections
are refused. The native tester must first run a positive case, then reject
ten real mutated ledgers with the matching case names. Nine independent
in-memory ledger mutations exercise the checker's own refusal. The diagram
checks cover material semantics and leave optical quality unmeasured.

This contract establishes discrete construction/instruction agreement only.
It does not measure yarn, crochet gauge, stretching, Gaussian curvature,
mechanical realization, handmade completion, mobile execution or GPU behavior.

## First view sample

The exact axial sample enters the adjacent tetrahedron and hits a sphere of
radius log(2)/8 around that cell's center. The center-to-center distance is
log(2), so the hit is at 7 log(2)/8. The independent checker verifies that
distance, one crossing, object identity and aligned headlight cosine; four
scalar counterexamples fail. This ray misses every half-pixel sample in
the even-sized sensor grid.

The same invocation requires the sibling `m004.ppm`. It checks the exact
P6 layout and all 55,296 RGB triples in the nine 96 by 64 frames. The
renderer uses radius 0.22. Its camera advances by 0.09 per frame and
crosses the first face between frames 3 and 4.

`m004-view/sensor.pi` develops the ray in four signed face coordinates.
Each has the form a cosh(t) + b sinh(t), scaled to one at the cell center.
The next face is the first future zero in tanh(t). Reflecting across it
negates that coordinate and adds its old value to each other coordinate
because the face normals have pairwise inner product −1/2. The m004 maps
always change tetrahedron. Permuting face names preserves the center,
so parity alone selects the marked cells. The mean coordinate gives the
hyperbolic cosine of distance to the center. Its sphere intersections and
derivative determine the visible color. Near-ties and near-tangencies
raise distinct errors. This is a floating-point check.

The checker swaps adjacent hit and miss samples (62,31) and (63,31) in
frame zero, preserving every color count. The swap, a blank sheet, a short
sheet and trailing data must each fail while the axial TSV stays intact.
`--self-test` exercises analytic controls only. A production check needs
the renderer files and the exact compiler qualification separately.

## Evidence state

Initial local checks used the pinned Ithon frontend: atlas mathematical
self-test, crochet ledger self-test and axial-view self-test passed. Candidate
native programs, foreign SnapPy, Kitchen/Grease controls and complete hosted
pipelines require their exact-head run receipts. A self-test does not promote
those pending stages. No merge, release, device or handmade claim follows.
