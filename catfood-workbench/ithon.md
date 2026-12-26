# Cat Food workbench native Ithon fixture

`verify-ithon.grease` takes the absolute path and independently approved
SHA-256 of an admitted native Ithon command and an absolute path for new
evidence. It uses the installed Ithon frontend to check each UTF-8 input,
then invokes the native CLI on that input from a fresh unrelated directory.
The verifier does not acquire material or repair a missing tool.

The first case uses the archived workbench fixture's multiplication with
left assignment. The second changes both the operator spelling and the
assignment direction, with a different literal expected result. The third
emits separate stdout and stderr and returns 7. The verifier retains the
exact source, source-check output and status, observed process streams and
status, and independently chosen expectation bytes. It checks that the
input bytes survive each stage and compares outcomes to literals before
writing the expectation files.

`self-test-ithon.grease` takes absolute paths to a trusted Grease interpreter,
the verifier, and a known-good native Ithon command. It exercises the Cat
Food-style symlink from a path with spaces and a literal backslash under
a poisoned ambient PATH. It tests refusal of constant stdout, correct
stdout followed by exit 7, wrong stderr, a replaced expectation, input
rewrites during either stage, a failed source check, a wrong digest, and
reused evidence.

The [hosted native Ithon fixture](../.github/workflows/catfood-native-ithon-fixtures.yml)
builds Ithon `74ab6d6044b07b76a910978437a34a6b5ac6acda` out of tree with the
Cat Food debug configuration and syntax suite, using the pinned ICK compiler
from the Ithon producer's qualification. That producer run used the same Git
source tree. The workflow uses the same partial Grease fixture action as the
Grease lane. It checks both repositories before and after build and fixture
execution and retains the native executable and compiler digests, two matching
fixture observations, and the refusal transcript.

Producer receipt and recipe witnesses are the
[Cat Food workbench artifact](https://github.com/isomorphisms/catfood/actions/runs/46306242980/artifacts/15328569746),
[Cat Food build recipe](https://github.com/isomorphisms/catfood/blob/5b0e47e1498fe779fc9a65581a9f2edd44b9933c/build-tools.sh#L238),
and [focused Ithon ICK run](https://github.com/dilapidated-shed/ithon/actions/runs/39347359822/job/118389130225).

The evidence covers the admitted command's recorded process behavior. The
public first command, complete workbench material and managed runtime remain
part of [BC-CF05-S02](https://github.com/isomorphisms/ai-ci/issues/149#issuecomment-6170091123).
