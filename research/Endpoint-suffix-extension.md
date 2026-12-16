# Fixed endpoints: a 16,212-bit false match and an exact stopping threshold

15 December 2026. This extends [Endpoint-defect](Endpoint-defect.md) at the same counts
\(n=10439860591,\ s=6586818670\), same pair \(x=2^{66}-1,\ y=x+1\), and same
\(M=(79\cdot1153\cdot5821007)^3\). It is not a counterexample to Collatz.

## A much longer genuine suffix

Keep the actual first 245 steps from x, the deliberately incorrect next odd
branch, and the 180-step burst chunks of the earlier construction. From y
run the same greedy unit inverse rule, taking the odd predecessor if legal,
a unit and strictly greater than y; otherwise double. Stop after 10,000 odd
inversions. The exact [checker](../experiments/endpoint_suffix_extension.py)
replays every inverse edge using the forward map. It gives length 23,263,
an ancestor of 7,480 bits, and every reverse intermediate strictly above y
and prime to three. For reverse prefixes of length t with b odd inversions,
\(2^t>3^b\); moreover \(2^t>6\cdot3^b\) at 23,259 of the 23,263 positive reverse
positions, with gaps at most five (including the initial gap), and at the final reverse position. The total
homogeneous multiplier exceeds 5/6 by the rational log certificate, so
these last positions have forward prefix multipliers above five.

Let \(a_j=\lceil js/n\rceil\), which equals the ceiling at slope log_3 2
for all proper positive indices as in Endpoint-defect. Use 57,998,836
chunks after the first 245 steps, ending at index i=10,439,790,725.
The bridge now has length 46,603 with 34,080 ones followed by 12,523
zeros, arriving at count s-10,000. Both bridge endpoints lie strictly
above the line js/n, and the piecewise-linear cumulative count is
concave, so every proper bridge prefix expands. Its multiplier
increases for the initial ones then decreases for the zeros; after
the fifth step it stays above five since the terminal multiplier is
above five. The reverse-prefix inequalities imply that all proper
forward prefixes in the suffix expand: \(b_t<t s/n\), by equality
of the floors and coprimality. The chunks and initial piece have
the same excursion spacing as before; the final high suffix reaches
within five steps of the end. Thus the every-246 excursion requirement
survives.

Use the first 20,000 chunks for the same independent symbolic 01-to-10
swaps. Their contribution to the carry is additive and invertible
modulo M, with the same ratios 4/3 or 8/9 between consecutive eligible
increments, regardless of the new later bits. The exact inequality
\(2M\,287^{20000}<289^{20000}\) and the Fourier argument in
Endpoint-defect give every residue modulo M. Choose the residue for the
same pair (x,y). The genuine prefix implies the carry equation modulo
\(2^{245}\); the genuine suffix implies it modulo \(3^{10000}\).
These moduli are coprime, so the full equation holds modulo
\(M2^{245}3^{10000}\), of **16,212 bits**. Yet the first disagreement
remains step 246 and the true start drops there. This is an existence
proof for a symbolic word, not an enumeration or construction of a
specific full billion-step word. The Fourier proof was reused, not rerun
as a large convolution.

## When boundary congruences really do suffice

For any symbolic first-contraction word at these same counts, let C
be its carry, D=2^n-3^s, and suppose the candidate x,e obey
\(0<x<120.23\,2^{60}\), \(0\le e<1120000000\). With S_i the count
before position i, every proper nonempty prefix expands; hence each
marked term \(2^i3^{s-S_i-1}\le3^{s-1}\), including i=0. Thus
\(0\le C\le s3^{s-1}<2^{n+32}\). Put \(\lambda=n\ln2-s\ln3>0\).
The checked rational log enclosure gives
\(\lambda(120.23\,2^{60})+1120000000<2^{32}\). As
\(D/2^n=1-e^{-\lambda}<\lambda\), the target
\(Dx+2^ne\) also lies in \([0,2^{n+32})\).
Consequently a nonzero defect has absolute value strictly below
\(2^{n+32}\). If the carry equation holds modulo \(M2^k3^b\) and
\(2^k3^b\ge2^{n-84}\), it must hold exactly because \(M>2^{116}\).
Exact equality realizes the word from x by the parity coding
identity (or the existing realize_endpoint lemma). This is only a
sufficient verification threshold; no argument forces such a long
joint boundary match for a hypothetical failing path. The 16,212-bit
example is far below the threshold.

## Verification and limits

Run python3 experiments/endpoint_suffix_extension.py with assertions.
[Observed output](../experiments/endpoint_suffix_extension_results.txt).
The checker uses rational Taylor bounds and exact integer arithmetic,
not a simulation of the whole symbolic word. The preceding
[CI and audit at a50893b](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49634660963/job/152864901613)
passed 1,087 jobs and audited 1,460 declarations within the usual
allowlist, including the unique ternary lift and odd predecessor
progression. Lint skipped; the inverse rewrite generated a deprecation
warning. Concurrent commit 38822aa adds a generic bounded-displacement
realization lemma; its audit is separate. The numeric threshold and
suffix construction are paper results with exact checks, not Lean
verified. Neither general cycle exclusion nor escape follows.

Next seek an upper bound on the unmatched middle that is independently
forced by the same endpoints, not by selecting new endpoint lifts or
assuming independence of the modular windows. The inverse tree context
is classical (Applegate and Lagarias, The Distribution of 3x+1 Trees,
1995); no literature priority claimed.
