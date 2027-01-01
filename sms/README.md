# Executable SMS cross-repository receipt

This check compiles the current Idric-Net `Network.SMS` command-line parser and
passes that executable to the current `az` command-line/filesystem service. It
does not substitute a shell parser, contact a provider, use a real telephone
number, or invoke a model.

The normal probe emits one tab-separated `PASS` or `FAIL` line per observable
claim. The self-test then places four deliberately broken service wrappers in
the same path and requires the probe to reject missing authorization, early
delivery, delivery after cancellation, and collapsed same-time events at their
specific checks.

Run it with the three dependency working trees; the runner builds the declared
Idriç checkout itself:

```text
bash sms/run-cross-repository.sh ../Idric-Net ../az ../Idric
```

The workflow resolves the [SMS lane manifest](../idric/current-heads-v1.tsv)
once and checks out those exact commits. The acceptance lane follows the `ai-ci` branch
for scheduled runs. A push uses its event commit and a pull request uses its
exact head. The runner verifies each checkout's GitHub origin, commit and
tracked source before starting the build.

`sms/build/current-head-receipt.tsv` version 2 records the receipt owner, each
verified requested ref and resolved SHA, tracked-source status, stage results
and the first failure. Later stages remain `SKIP` after a failed prerequisite.
The hosted artifact also retains the branch selections and checkout snapshots.

Idric-Net owns SMS meanings and the deterministic request parser. `az` owns the
command-line/filesystem service state and fake transport used by this receipt.
Grease is not an SMS-service dependency.

On the repository default branch, the workflow is scheduled once per day at
00:17 UTC (`17 0 * * *`). Pull-request and push runs provide additional evidence
when this gate itself changes. A cron declaration on a non-default branch does
not by itself provide scheduled surveillance.
