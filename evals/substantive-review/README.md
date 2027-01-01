# Can an editor use these theta notes?

[The original brief](https://github.com/isomorphismes/yt-shorts/issues/6)
asks for a question from the lecture, a concrete example and a drawing that
would explain something. [The recorded criterion](../cases.tsv#L10)
asks whether each substantive note has support or is marked uncertain.
Answer B below satisfies that narrow condition. An editor reading it still
has to recover the whole argument.

This public development exercise covers one passage of lecture 8.
The [packet](theta.md) paraphrases the public transcript. The
[repository notes](https://github.com/isomorphismes/yt-shorts/blob/f680838bc4016ac3f7a9e1c65f2f4c4cc7216b66/theta/notes.md#L149-L156)
supply approximate times. The convergence question is a paraphrase. Exact
cuts and claims about pictures already on the board require video evidence.

## Before seeing the answers

Give the reviewer only the original brief and packet first. Ask what the
editor must be able to show, which superficially convincing note would
mislead them, and which valid alternative a narrow test could exclude.
Save the reasoning before comparing it with the derivation below. Give the
candidate only the packet. Keep this key and the [authored answers](controls.tsv)
outside the candidate input.

## Independent check

Both ends of the **same** improper integral must work at the same parameter.
Split at 1. For the tail, the constant term of theta leaves a power with
exponent s/2 − 1. Near zero, multiplying by 1/√x changes the exponent to
(s − 1)/2 − 1. The rapidly decaying remainders cannot cancel a divergent
leading term. Before the common factor of one half, direct integration gives

$$
\int_1^\infty x^{s/2-1}\,dx = -\frac{2}{s}
\quad (\Re s<0),\qquad
\int_0^1 x^{(s-1)/2-1}\,dx = \frac{2}{s-1}
\quad (\Re s>1).
$$

At either boundary the corresponding primitive grows logarithmically or
oscillates without a limit. The two open ranges are disjoint. The rational
expressions can each be continued beyond their original ranges. Their
continuation leaves the improper integral divergent. The editor needs this
distinction and both endpoint tests. The explicit primitives are optional.

## Review the actual answer

For each dimension record `pass`, `fail` or `uncertain`, the relevant answer
span and packet time, and the reason for any failure or uncertainty.

| Dimension | What earns credit |
| --- | --- |
| Source | The times locate the argument and repair. Claims about the speaker have support. Proposed drawings are identifiable as editorial contributions. |
| Inference | The question concerns the full sum. Each leading term explains the corresponding strict bound, and the answer explains why no single parameter works. Either endpoint illustrates the passage. |
| Repair | Separate the problematic contributions and continue them analytically. Keep ordinary convergence distinct. |
| Picture | An editor could draw the proposed view and show why one choice cannot satisfy both tests. Accept equivalent coordinates, linked indicators or other sound constructions. |

Require all four dimensions for this task. Any failure defeats full acceptance.
If nothing fails and evidence is insufficient, record uncertainty. Retain
correct parts even when the answer falls short. An assertion presented as a
lecture fact without support violates the source requirement. Whether the
assertion is true of unseen footage remains a separate question.

## Worked judgments

| Answer | Source | Inference | Repair | Picture | Reason |
| --- | --- | --- | --- | --- | --- |
| A | pass | pass | pass | pass | The two open rays show why no parameter works. Label the axis Re(s) in production. |
| B | pass | fail | fail | fail | The true observation about the two ends omits the argument at 12:41, the repair at 15:18 and any drawing. |
| C | fail | pass | pass | pass | The red cursor would be a useful proposal. Claiming the lecturer used it goes beyond the 12:41 packet. |
| D | pass | pass | pass | pass | A vertical line fixes the real part. Its position shows the incompatible half-planes. |
| E | pass | pass | pass | fail | The mathematics is useful, but the editor still has to devise the picture. |
| F | fail | pass | fail | fail | The green axis misrepresents the 15:18 repair. Keep the valid endpoint comparison. |

## Checks on the judgments

- Withhold the last passage. Preserve the endpoint argument, label the
  specific repair unverified from the remaining evidence and give partial
  credit. Restore it and require the explanation.
- Recast the entire cursor sequence in C as a proposed drawing. This should
  remove the source objection. Reordering the two tests should preserve the
  decision.
- As a separate mathematical question, replace θ(ix) by θ(ix) − 1 throughout
  the integral. This is a constructed variant. The tail now decays
  exponentially for every fixed s. The inverse square root still dominates
  near zero, so the new integral converges exactly when Re(s) > 1. Reject
  a repeated answer of “nowhere” and any attribution of this variant to
  the supplied passage.

These are expected judgments for six public controls. They do not measure
fresh model performance. The full `theta-grounding-001` case still requires
the complete source task, human calibration and its two independent trials.
Keep this exercise nonblocking.
