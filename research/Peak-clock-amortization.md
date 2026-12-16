# Amortized peak clocks and maximal local prime novelty

16 December 2026. Paper proof using the fixed-window estimate in
[Peak rough separation](Peak-rough-separation.md), which uses Evertse
(1984), Theorem 2 (printed pp. 226, 228 re-inspected):
https://www.numdam.org/item/CM_1984__53_2_225_0.pdf .
The new step is deterministic amortization across a single orbit, not a
statistical independence assumption. No priority or Lean verification claim.

## 1. Statement and imported input

For successive positive even peaks x_i of the shortened Collatz map,
write X_i=x_i+1, H_i=ceil(log_2 X_i) (the integer bit length, since
X_i>=3 is odd), L_i=h_i+d_i, with h_i=v2(x_i)>=1 even steps and
d_i=v2(x_i/2^h_i+1)>=1 odd steps in the next complete peak arc.
For every hypothetical divergent positive integer orbit,

    lim_(K->infty) (1/K) sum_(i=0)^(K-1) L_i/H_i = 0.         (A)

In particular, for every fixed r, N_(i,r)=sum_(j=i)^(i+r-1)L_j
satisfies N_(i,r)/H_i -> 0 in peak-index density. All r+1 endpoint
logarithmic heights are asymptotically equal in that same sense.

For every fixed finite set S of primes, R_S denotes the factor
supported outside S. Then

    log R_S(X_i)/log X_i -> 1 in peak-index density.           (B)

For each fixed r>=1,

    log gcd(X_i,X_(i+r))/log X_i -> 0,                        (C)
    log P_(i,r)/log X_i -> 2,                                (D)

where P_(i,r)=R_S(X_i)R_S(X_(i+r))/[gcd(R_S(X_i),R_S(X_(i+r)))]^2
is the symmetric prime-exponent difference.
All these normalized conclusions also hold in mean (boundedness for
fixed r). For every fixed r the log of the lcm of r+1 consecutive
shifted peaks, divided by log X_i, tends to r+1 in peak-index density,
also when each peak is replaced by its rough part.

Cyclic versions: for every epsilon>0 and every fixed r,S, all
corresponding bad fractions and mean errors are <epsilon on EVERY
positive cycle of sufficiently large minimum. The threshold is
ineffective. This is a uniform implication for hypothetical cycles,
not a claim such cycles exist.

The sole deep input needed is the earlier bound (4) of Peak rough
separation: for every FIXED k>=1 and eta>0, a constant C_(k,eta)>0
satisfies 2^N <= C_(k,eta) X^eta R_{2,3}(X) <= C_(k,eta) X^(1+eta)
for every complete k-peak window starting at shifted peak X.
For completeness, its normalized trace is
3^s X + sum_i 3^s_i 2^(t_i+h_i) - sum_(i>=2)3^s_i 2^t_i -
2^N Y = 3^s, with all signed terms of distinct v2 and minimum
v3 exactly d_last. Apply Evertse at {infinity,3}: the product of
rough parts of the terms is R(X)R(Y), the selected absolute
values of the sum multiply to one, and the selected maxima
multiply to H_trace/3^d_last. The max norm H_trace is polynomial
in X for fixed k, by the one-arc height bound X_next<=X^log_2(3)
and L<=log_2(2X). Thus 2^N Y/3^d_last <= C X^eta R(X)R(Y).
Use R(Y)<=Y/3^d_last. All assumptions are as in the earlier proof;
there is no uniform-in-k bound invoked here.

Take eta=1/2 and absorb the constant at high starts. For each fixed
R there is a common height cutoff for k=1,...,R beyond which

    sum_(j=i)^(i+k-1) L_j <= 2 H_i.                          (1)

The same cutoff works regardless of the orbit, or whether an arc
wraps round a cycle several times.

## 2. The amortization lemma

The shifted step is either 3Z/2 or (Z+1)/2, hence lies between
Z/2 and 2Z. Along any peak window, |H_j-H_i| is at most the
elapsed step count. In a block of R arcs ending at peak b, put
A_j=sum_(k=j)^(b-1)L_k, for a<=j<=b. If each suffix satisfies
(1), then

    H_b <= H_j+A_j,
    A_j+H_b <= H_j+2 A_j <= 5 H_j.

Consequently, using -ln(1-u)>=u for 0<=u<1,

    L_j/H_j <= 5 L_j/(A_j+H_b)
             <= 5 ln[(A_j+H_b)/(A_(j+1)+H_b)].

This is an amortized charge to the remaining clock and terminal
height, so the logarithms telescope EXACTLY within the block:

    sum_(j=a)^(b-1) L_j/H_j
      <= 5 ln(1+A_a/H_b)
      <= 5 ln 5 + 5 ln(H_a/H_b).                            (2)

No lower comparability of intermediate heights is assumed;
a large downward excursion increases the potential term and must
be paid for by upward motion elsewhere.

On a divergent fixed orbit, X_i->infty (distinct positive states
leave every finite set), so discard a finite prefix until (1)
holds at every peak. Partition the tail into disjoint R-arc blocks.
The second logarithms in (2) telescope again. Their total is
5 ln(H_start/H_end), bounded above by 5 ln H_start, regardless of
intermediate heights. The fewer than R leftover arcs contribute at
most 2R by (1) for k=1. Thus limsup of the mean is <=5 ln 5/R.
Now let R tend to infinity AFTER the tail limit; no growing R is
substituted into an ineffective S-unit estimate. This proves (A).

For cycles, use (2) for every cyclic R-window, counting every arc
exactly R times on the left (with multiplicity if R exceeds the
peak period). The potential terms cancel by cyclic translation.
Writing K for the number of peaks, obtain

    (1/K) sum_i L_i/H_i <= 5 ln 5/R.                         (3)

This is uniform in K, even K<R. It is a nontrivial global bound
from one fixed-window estimate without double-counting.

## 3. From sublogarithmic clocks to prime escape

By (A) and the elementary counting bound for nonnegative numbers,
L_i/H_i tends to zero in density. For fixed r and delta>0, the
indices for which any one of L_(i+j)/H_(i+j)>delta, 0<=j<r,
have density zero (finite union of translations). On all other
indices H_(i+j)<=H_i(1+delta)^j and

    N_(i,r)/H_i <= delta sum_(j=0)^(r-1)(1+delta)^j.

This tends to zero as delta->0. Also
|H_(i+j)-H_i|<=N_(i,r), so H_(i+j)/H_i ->1 in density.
By (3) the identical argument with cyclic translations holds
uniformly as the minimum of the cycle grows.

The elementary shifted affine carry gives
2^N Y-3^s X=C>0 on every complete peak window. It is the sum
over the EVEN inputs of 2^t 3^(remaining odd steps), so

    gcd(X,Y) | C,     0<C<=3^s(2^N-1)<6^N.                 (4)

Even if X=Y, C is strictly positive since at least one even input
occurs. Hence log_2 gcd(X,Y) <= N log_2 6. This proves (C).
In particular (4) accounts for shared prime factors jointly,
without summing independent valuation estimates.

Fix one prime p and delta>0. Mark peaks for which
v_p(X_i) log_2 p >= delta H_i. If both ends of a distance-k
window are marked, their gcd has logarithm >=delta min(H_i,H_(i+k)).
For each fixed k the preceding density-one results contradict
this on all but a zero-density set of window starts. For every
fixed R, the marked peaks whose next marked peak occurs within
R arcs therefore have density zero. The remaining marked peaks
are spaced by at least R+1 (allow one endpoint loss for a finite
prefix), so their upper density is <=1/(R+1). Let R grow after
the density limit. The cyclic argument is the same, including
the gap from a sole marked peak back to itself. This proves
v_p(X_i) log_2 p / H_i ->0 in density, uniformly for high cycles.
A finite union over p in S gives (B), for every theta<1:
the fraction with R_S(X_i)<=X_i^theta tends to zero.

This improves the previous 0.44268... threshold for DENSITY,
not the sharp pairwise repulsion threshold. The previous CRT
examples with long clocks are not contradicted.

To obtain (D), use
log P = log R_S(X_i)+log R_S(X_(i+r))-2 log gcd(R_S(X_i),R_S(X_(i+r))).
By (B),(C) and comparable logarithmic heights this is
(2+o(1)) log X_i in density. This is the maximal possible
normalized symmetric novelty in the limit. For fixed r,
all normalized quantities here are bounded: L_i<=log_2(2X_i)
and each arc increases log height by at most a factor bounded
independently of i. Hence convergence in density implies convergence
of the mean absolute error by splitting good and bad indices.
The same bounds give uniform mean convergence for high cycles.

For any positive integer tuple z_0,...,z_r,

    product_j z_j / product_(j<k) gcd(z_j,z_k)
      <= lcm(z_0,...,z_r) <= product_j z_j.

Prime by prime, subtracting the sum of pair minima from the
sum of exponents is at most their maximum (pair the maximum
with every other exponent). Apply this to the actual window,
using (C) for every pair and height comparability. The normalized
log lcm tends to r+1, likewise for the rough parts. This charges
each shared prime only once in the lcm.

## 4. Limit of the strategy: expanding finite witnesses

These near-maximal novelty constraints do not imply descent
by themselves. For arbitrary FIXED r choose a peak arc with
h=1,d=2 repeated r times, giving X_next=9(X+1)/8>X.
The unique input residue modulo 2^(3r+1) realizing these
arcs and an odd shifted terminal follows by solving
9^r X+B=8^r mod 2^(3r+1), where B is the affine carry.
Reduction modulo 8 followed by division verifies the whole
word inductively (terminal odd forces the previous X+1 to
have exact valuation 3). Impose X=3 mod9; all successors
then have v3 exactly 2. For each extra fixed p>=5 choose
p^a>r+1. Each of the r+1 shifted affine outputs vanishes
in exactly one input residue modulo p^a, since its slope
is a p-adic unit. Avoid this union of <=r+1 classes, and
combine all choices by CRT. Taking the resulting lift
arbitrarily large gives genuine expanding finite arcs,
bounded valuations at each p in S, negligible log gcd by
(4), full rough mass and maximal normalized novelty.
This holds for arbitrarily many arcs by choosing new starts.
It is NOT a single divergent seed or a cycle.

Thus merely forcing prime escape is not enough: generic
large integers already exhibit nearly disjoint prime mass.
The new global restriction is (A)/(3), which could interact
with constraints on the number of ordinary steps, or with a
fixed-seed complementary-product argument. No independent
upper bound contradicting maximal novelty is known.
No claim is made about ordinary-time density (rare long
arcs can dominate that weighting), adaptive prime sets,
or growing window size.

## 5. Exact checks and verification

[Checker](../experiments/peak_clock_amortization.js) and
[results](../experiments/peak_clock_amortization_results.json).
Executed before commit in V8 with BigInt; script is the same
function serialized as runnable Node source. 174,412 windows
(16,000 from potential peaks, remainder from actual prefixes
and constructed lifts), 174,412 exact gcd and lcm checks each,
168,549 windows satisfying every suffix premise, 423,200
local amortization inequalities plus telescoping products,
236,476 shortened steps replayed, 3,999 actual seed prefixes
with 49,269 peaks. 28 CRT witnesses for r=1,2,4,8,16,32,64
and four lift scales; largest state 4,341 bits. All assertions
passed. The finite check deliberately skips the amortization
lemma for 5,863 windows that fail its suffix premise; it does
not assert that the ineffective high-start cutoff was computed.
The proof of the logarithmic inequality is analytic; the checker
tests its exact rational premises and telescoping factors.
The 64-arc expanding witness has 192 steps, start 4,331 bits,
end 4,341 bits, largest pair gcd 16 bits.

CI job 152902375217 dated 15 December 2026 was reread:
1219 build jobs succeeded and 1517 declarations passed the
axiom allowlist. Starting head 3ccc9a316f23807011db443dabad452bd374e26d
had no push runs, and comparison to bc13ec4d showed no Lean,
workflow or manuscript changes. Local lean/lake absent;
git ls-remote failed DNS. This result is a paper proof with
finite exact checks; no new kernel theorem, no manuscript
or main change. Both general scalar questions remain open.
