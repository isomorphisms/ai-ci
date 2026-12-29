# [isomorphisms/kitchen PR #32, “Add retained-source intake procedure through explicit Grease and IB”](https://github.com/isomorphisms/kitchen/pull/32)

Historical review notes. Revisions and check results below refer to the dated review.

## 28 December · Recommendations after review

**Make success mean the source can be read back.**

The division of work is good. The wrapper prints the revision and trusts a zero exit. It never establishes which store received the source. Earlier host tests got PASS from an empty launcher and found that a relative `IB_HOME` split one source ID across two stores.

**Recommended change**

Require the expected IB revision and an absolute destination. Verify the actual launcher and selected runtime. Capture exactly one source ID, ask IB to verify that ID in the chosen store, and compare the retained bytes and supplied provenance to the selected inputs. Keep machine output separate from diagnostics.

**Test**

Run twice from unrelated directories. Require the same ID in one store. The same bytes with different provenance must produce different IDs. A no-op launcher, wrong revision, missing store or valid ID belonging to another input must fail.

**Sources and recorded checks**

[Kitchen intake](https://github.com/isomorphisms/kitchen/blob/b4dd808c3c8bd2d3ed323eb9f3a695dfbb14f874/tasks/retained-source/1.grease#L10-L20) · [IB public launcher](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/bin/ib#L26-L32) · [ID and publication](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/bin/retain-source.grease#L44-L68) · [Existing IB verification](https://github.com/isomorphisms/ib/blob/87bd61ab23b390b7228424e53f98cccea553d7af/bin/ib-source.grease#L25-L35) · [retained-source-procedure · b4dd808c3c8b](https://github.com/isomorphisms/kitchen/commit/b4dd808c3c8bd2d3ed323eb9f3a695dfbb14f874) · [kitchen · fb00be81e470](https://github.com/isomorphisms/kitchen/commit/fb00be81e47093076c0015c77910be82ed9bbcad) · [Compare pinned revisions](https://github.com/isomorphisms/kitchen/compare/fb00be81e47093076c0015c77910be82ed9bbcad...b4dd808c3c8bd2d3ed323eb9f3a695dfbb14f874) · [IB source handoff regression](https://github.com/isomorphisms/kitchen/actions/runs/37502518869) · [GitHub repository transfer regression](https://github.com/isomorphisms/kitchen/actions/runs/37502518846)
