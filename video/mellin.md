# Is the plotted Gaussian really nine times narrower?

The [episode brief](https://github.com/isomorphismes/yt-shorts/blob/f680838bc4016ac3f7a9e1c65f2f4c4cc7216b66/theta/mellin-scaling/README.md#point-of-the-short)
asks the viewer to see the compression at fixed height **before** the
substitution. The [finished-video contract](https://github.com/isomorphismes/yt-shorts/blob/f680838bc4016ac3f7a9e1c65f2f4c4cc7216b66/theta/mellin-scaling/video.contract.tsv)
tests an early change, a hold at two instants and a later change. Its
pixel differences have no direction or scale. A horizontal compression by
four can satisfy those conditions as easily as a compression by nine.

## A direct measurement

For a fixed height h between zero and one, the curve exp(−π n² x) crosses
at x = log(1/h)/(π n²). Hence all crossings move left by the same factor
as the width bracket. The peak stays at (0,1). At s = 2 this substitution
also divides the **full** area by n². Counting colored pixels in a cropped
graph would give a different ratio because part of the tail lies off screen.

[The probe](mellin.pi) decodes the Git-tracked 540 × 960, 15 fps preview.
It reads no scene code or grading metadata. Pixel 59 marks the origin and
443 marks one on the observed x-axis. Six horizontal cuts at heights from
3/4 down to 1/8 give predicted reference offsets of 35, 57, 85, 120, 169
and 254 pixels. At n = 3 the half-height crossing should be about 9 pixels
from the origin and the bracket about 43 pixels wide.

Measure the bracket independently from the cyan stroke. Allow four pixels
for line thickness, centering and decoding and three on the final bracket.
Check the region under the curve where it is wide enough to distinguish
the fill. At least three reference crossings must retain pink marks.
This permits dash gaps. Require progressive compression on four samples
and check all 30 frames of the stated hold, numbered 68 through 97 from
zero. These are properties of this shot. A different palette, layout or
timing requires a new measurement profile.

## Paired test

[The comparison](test-mellin.pi) creates temporary controls from decoded
frames of the [original MP4](https://github.com/isomorphismes/yt-shorts/blob/f680838bc4016ac3f7a9e1c65f2f4c4cc7216b66/theta/mellin-scaling/theta-mellin-scaling-preview.mp4).
The original SHA-256 is
`fb9b6d40a9b2d0d7729845d4a9b794fa23edb4da5fe3613c4ae6737df033b7fd`.
The comparison uses the same input file for each pair of verdicts.

| Case | Existing video contract | Scale check |
| --- | --- | --- |
| Retained preview | Pass | Pass |
| Lossless re-encode of the decoded preview | Pass | Pass |
| Replace the held curve with the earlier n ≈ 2 plot, leaving the 1/9 bracket and label | Pass | Reject scale |
| Make that substitution only in frame 88, between the old hold samples | Pass | Reject scale |

The remaining controls remove the bracket, reference, shaded area, peak or
part of the stroke, delay movement, or change the profile. Require the
intended diagnostic in each case. [The workflow](../.github/workflows/theta-mellin.yml)
uses the ICK-built baseline verifier with the original consumer contract.
Without the optional baseline executable the local test records
`NOT_RUN` in that column. Keep the two results separate.

The probe cannot establish the accuracy of later text, every intervening
frame, source attribution or whether viewers learned the substitution.
Those are separate review questions under [#171](https://github.com/isomorphisms/ai-ci/issues/171).
