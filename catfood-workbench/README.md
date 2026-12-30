# Cat Food workbench Grease fixture

`verify-grease.grease` exercises one pre-admitted Grease command for
[BC-CF05-S02](https://github.com/isomorphisms/ai-ci/issues/149#issuecomment-6170091123).
Run it with a trusted Grease interpreter. Pass the absolute candidate command
path, its independently approved SHA-256, and the absolute path of a new
evidence directory. Resolve the command and approved digest from the
workbench's admitted material record before calling it.

The fixture checks the executable digest before and after the run. Each case
launches the command by its absolute path from a separate working directory
with a clean environment. The two arithmetic programs produce different
literal stdout. The third writes distinct stdout and stderr and returns 7.
The evidence directory retains each program, both observed streams, the raw
exit status, and the independent expected streams. All three must match.

`self-test.grease` takes absolute paths to the trusted interpreter, the
verifier script and a known-good command. It replays the fixture with an
executable relocated to a path containing spaces and a backslash. It tests
refusals for a fixed-output echoer, exact stdout followed by a nonzero exit,
unexpected stderr, a wrong digest and a reused evidence directory.

The GitHub workbench fixture job builds the pinned partial native D fixture
runtime through `grease-fixtures` and runs both scripts at the submitted commit.
Its archive retains the runtime build receipt, tracked-source observations,
literal positive case bytes and refusal transcript. This job qualifies the
fixture and its controls using the scoped runtime.

A pass covers the three recorded behaviors on the observed executable.
Complete source and runtime admission, the bare-host first command, and the
remaining workbench tool fixtures belong to the surrounding S02 gate.
