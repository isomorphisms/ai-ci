# Replay the archived Android system-mode checks

The original [priority](https://github.com/isomorphisms/ai-ci/actions/runs/42014570840)
and [frontend](https://github.com/isomorphisms/ai-ci/actions/runs/42018946230)
jobs saved the return text of the night-mode command. The [first audit](https://github.com/isomorphisms/ai-ci/actions/runs/42042326349)
found that all eight Android 10 apps stayed in light mode.

The original `read.grease` still rejects those API 29 archives. The historical
test requires exit 1, all eight mismatches and the exact getter value for
each named app and request. The API 34 control requires exit 0 and eight
complete light/dark pairs. Missing or unexpected records fail the replay.
Neither archive retained Android resource qualifiers. The old API 29 dark
claims remain withdrawn.

Only the [live priority tests](../../../.github/workflows/charcoal-lifecycle.yml)
and [live frontend tests](../../../.github/workflows/charcoal-frontends.yml)
can qualify new runs. Both require the service mode and active Android
resource qualifier to agree for each request on both API levels.
