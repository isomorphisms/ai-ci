# One Short on the theta integral

Prepare notes for an editor to turn the lecturer’s convergence argument
into one Short. Include the question, an example from the passage, the
decisive reasoning, a concrete picture that would make it visible, and
where ordinary convergence gives way to a different procedure. Give
passage times and distinguish what you propose from what the speaker says.

## Source packet

Richard E. Borcherds, [*Modular forms: Theta functions*, lecture 8](https://www.youtube.com/watch?v=9xQd9Ab8iNg).
The following is a paraphrase of the lecture transcript. The times are
approximate navigation points from the [timestamped source notes](https://github.com/isomorphismes/yt-shorts/blob/f680838bc4016ac3f7a9e1c65f2f4c4cc7216b66/theta/notes.md#L122-L126).
The transcript alone cannot tell us what appears on screen.

- [09:29–12:41](https://www.youtube.com/watch?v=9xQd9Ab8iNg&t=569s).
  Borcherds provisionally integrates the full theta sum at imaginary
  argument against a power of the positive variable. He keeps the zero
  term and sets aside the problem of convergence while relating the
  expression to completed zeta. The proposed integral is

  $$\frac12\int_0^\infty \theta(ix)\,x^{s/2-1}\,dx,\qquad
  \theta(ix)=\sum_{n\in\mathbb{Z}} e^{-\pi n^2 x}.$$

- [12:41–15:18](https://www.youtube.com/watch?v=9xQd9Ab8iNg&t=761s).
  He tests each end. At infinity the leading term of theta is 1. At
  zero the transformation of theta gives a leading term of 1/√x.
  The remaining terms decay rapidly at each respective end. The
  infinity test requires Re(s) < 0 and the zero test requires Re(s) > 1.
  No parameter meets both requirements.
- [15:18–17:25](https://www.youtube.com/watch?v=9xQd9Ab8iNg&t=918s).
  He separates the offending terms at their respective ends and continues
  their integrals analytically. He then discusses how the procedure
  generalizes to other Mellin integrals.
