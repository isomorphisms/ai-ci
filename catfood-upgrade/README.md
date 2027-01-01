# Cat Food legacy upgrade

[The December replay](../docs/audits/2026-12/ai-ci-rebuild-evidence/README.md)
found that a runner could skip its handler and still report success.
The [v2 runner](https://github.com/isomorphisms/catfood/blob/4aff20c093bad5a6094ac48a9c8052f36e05a0c1/android/acceptance/run-v2.sh#L253-L341)
promises a working replacement for legacy commands while respecting user files.
This check covers that operation on a Linux host with simulated phone and tablet properties.

## Decision

The caller selects the target. [The verifier](verify.pi) defines the required
operation and handler, the old command inventory, the installer inputs and the
digest of the [fixed fixture approval](fixture-policy.tsv). It ignores submitted summaries
and queues. It copies only regular inputs from the extracted bundle into
a new directory. Dependencies cannot come from an adjacent checkout.

| Evidence | Decision |
| --- | --- |
| Missing or repeated migration, or the migration name dispatched to another handler | Reject |
| Successful early return, skipped invocation or fresh install in place of an upgrade | Reject |
| Missing installer input, including `content.sh` | Reject before execution |
| No execution witness or timed-out observation | Withhold |
| One selected migration, correct old state, successful install, verified replacement and protected files | Accept this host exercise |

[Instrumentation](observe.inc) records actual dispatch arguments. It skips
unrelated cases, delegates to the original case runner and snapshots each
command directory before the delivered installer runs. It retains the work
tree until the independent reader finishes. The positive prefix starts with
14 legacy links and three marked wrappers. The reader checks for surviving
entries including dangling links, checks the replacement's destination,
executable mode and bytes, and runs it again for exact output and exit status.
The installer must refuse a separate user-owned `grease` with status 4.
Checks cover file contents and modes, an unmarked `az`, a foreign `ick`
symlink and its referent.

## Packaged migration

The [archive workflow](../.github/workflows/catfood-archives.yml) builds
[the repaired Cat Food revision](https://github.com/isomorphisms/catfood/commit/5e1b1464299dffc440da5b9ea017bf17be773764)
on changes to the upgrade checks and on manual dispatch.
[The replay](archives.pi) requires both independently pinned archive digests.
It extracts each replacement into a clean directory and records the owner,
source, profile, archive SHA-256 and observed migration decision. Refresh
the workflow checkout and both archive pins together after reviewing a new
build. A producer's checksum file cannot update those pins.

The bundle commit identifies the installer. The test package inside it keeps
the historical `4aff20c` identity. A packaged run must carry the original test
archive and approval and set its own approval variables. Supplying those from
the host hid a missing setup step in a deliberately altered runner. Controls
also cover a swapped or missing archive, altered or missing fixture files,
a stale source and a skipped migration.

The same workflow runs [Cat Food's AZ upgrades](https://github.com/isomorphisms/catfood/blob/5e1b1464299dffc440da5b9ea017bf17be773764/tests/android-az-upgrade.sh)
from the old package pins in full and targeted mode on simulated A1, C67 and
TAB_P10 profiles. No archive or device release follows from these tests.

## Scope and replay

Use [the action](action.yml) on a disposable Linux runner with trusted
executable inputs. Supply `target` as `phone` or `tablet` and `bundle` as
the absolute extracted directory. For packaged runs pass the independently
selected 40-character Cat Food commit as `bundle_source`. Omitting it selects
only the historical control. Run separately for each required target.
It executes candidate code with the runner's permissions. The caller owns
archive provenance and safe extraction. A declared source revision alone
cannot authenticate a delivered file.

The host adapter supplies simulated properties, disables the runner's cleanup
trap inside the disposable copy and invokes the Android fixture launcher with
`/bin/sh`. The launcher bytes, runner's migration handler logic and installer
approval checks remain intact. For historical controls GNU tar uses sorted members, epoch timestamps,
numeric owner and group zero, GNU format and umask 022. The two fixture
package rows share the resulting archive digest. The approved policy and
its hash are held in ai-ci. Refresh both from reviewed inputs when changing
the pin. Never generate approval from a candidate during its check.

## Historical controls

[The checker workflow](../.github/workflows/catfood-upgrade.yml) runs on pushes and
pull requests without path filters. [The controls](test.pi) exercise the
producer's `stage_common` copy function and v2 runner selection without fetching
unrelated clients. That selection lacks `content.sh`, `obligations.sh` and
`application-labels.tsv`. A separate complete fixture exercises the real
installer. Each altered copy has the same old success report. The workflow
also exercises both complete fixtures through the public action.

The logs include the selected input digest before instrumentation, runner
exit when observed, and each decision. An exit of 0 from `verify.pi` means
`ACCEPT_SCOPE`, 1 means `REJECT_SCOPE` and 2 means `HOLD_FOR_EVIDENCE`.
Require the explicit verdict and corresponding status. The suite passes
when the decisions match the expected controls, including rejection of the
pinned builder selection. The summary retains both historical rejections
under `isomorphisms/catfood` and gives checker qualification its own row.
Only a separate replay of the replacement can establish its result.
