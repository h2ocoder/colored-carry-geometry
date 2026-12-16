# Mixed-center precision and fixed-prime valuation budget

15 December 2026. Paper proof and exact checks. Extends
[Coherent odd blocks](Coherent-odd-blocks.md) and [Valley windows](Valley-windows.md)
to different affine fixed points in the same trace. Related prior marked-run
Evertse arguments: [rStation 300 v3, section 5](https://rstation.ai/problems/collatz/papers/300/v3).
No priority, effective onset, or Lean verification claim.

## 1. The theorem

Use the shortened Collatz map T(n)=n/2 for even n and (3n+1)/2 for odd n.
Fix a finite dictionary of nonempty binary words. Each word w has affine
map (P_w n+B_w)/Q_w, P_w=3^(# ones), Q_w=2^(length).
Its rational fixed point is c_w=B_w/(Q_w-P_w). (Always defined since
Q_w>1.) Let L be a positive common denominator and b_w=L c_w.
Fix any finite prime set S containing 2,3 and all prime factors of the
nonzero differences b_w-b_v; further primes may be included arbitrarily.

Consider a genuine positive integer arc consisting of at most r chunks,
each a positive power of a dictionary word. Let total shortened length k,
odd count s, input x, output y, first center c and last center c'.
Put X=Lx-Lc, Y=Ly-Lc'. For fixed r and dictionary, require all chunk
boundary states to exceed a fixed threshold, so X,Y>0. Then for every
delta>0 a constant C depending only on r, dictionary, S and delta gives

    2^(k+v2(Y)) 3^v3(X)
      product_(p in S minus {2,3}) p^max(vp(X),vp(Y))
       <= C X^(1+delta).                         (1)

This is a **single joint budget**, not a product of independent
observations. It charges the larger endpoint valuation at each fixed
extra prime, not their sum. Without the extra factors it already gives
k+v2(Y)+log2(3)*v3(X)<= (1+delta)log2 X+O(1).
The coefficient 1 on base-two height is sharp for dictionaries containing
the word 1: take x=2^k-1 and y=3^k-1, L=1, no extra primes.

Equivalently replace 2^k by 3^s and X^(1+delta) by Y X^delta,
adjusting the constant. If the dictionary contains no all-zero words,
one may instead use Y^(1+delta) by a separate reverse height bound.
With all-zero words allowed we do not assert that reverse bound.

## 2. Exact change-of-center trace

For chunk j let P_j=3^(odd count), Q_j=2^(length),
b_j=L c_j; its input n_j and output n_(j+1) satisfy
Q_j(L n_(j+1)-b_j)=P_j(L n_j-b_j).
Set P=product P_j, Q=product Q_j. Composition gives

    QY = A + sum_(j=0)^(t-2) C_j,
    A=PX,
    C_j=(b_j-b_(j+1)) product_(i<=j) Q_i product_(i>j+1) P_i.

Every nonzero C_j is a signed S-unit. Adjacent chunks with identical
center may be merged, even when the words differ; only the number
of center changes matters in this trace. This permits arbitrarily many
homogeneous subchunks with the same center.

We need a nondegenerate sum. Let B=max |b_i-b_j| and choose the boundary
floor so all shifted boundary states (in any dictionary center) exceed
R=16r(B+1). Ratios incurred at each change of center lie in
[1-B/R,1+B/R]. Before any change, actual shifted height equals
the pure homogeneous propagation of X times at most r such factors.
Consequently |C_j|/A <= (B/R)(1+B/R)^r, and the total absolute
correction is less than A/4. Thus no subset containing A can sum
to zero. Remove nonempty zero-summing subsets of the correction terms
until none remains, preserving QY and keeping A. This is necessary
in general: the exact checker encounters actual zero subsums.
There are at most r surviving terms, each other than A an S-unit.
Also 3A/4 < QY < 5A/4.

Height bound: Q_j divides L n_j-b_j since P_j is odd. Hence the length
of one chunk is at most log2(L n_j-b_j). Each actual shortened step
sends a positive n to at most 2n. For t<=r chunks, inductively their
boundary heights and total powers P,Q are bounded by a fixed power
of X, times a fixed constant. The maximum ordinary absolute value H
of the retained terms is A, hence H<=C_0 X^C_1 with fixed C_0,C_1.
If all dictionary words contain an odd step, reversing the argument
uses P_j | (L n_(j+1)-b_j) and the fixed maximum ratio length/odd count
to bound H by a fixed power of Y. Pure zero chunks prevent that
reverse-height argument in general.

## 3. Select primes jointly in Evertse's theorem

Use [Evertse, On sums of S-units and linear recurrences (1984),
Theorem 2, pp. 226, 228](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf).
In the rational-field case, for nonzero integer coordinates a_i
with no vanishing subsum and height H=max |a_i|, and any nonempty
subset U of the fixed finite places S plus infinity, it gives

    c_eta H^(-eta) <=
      product_i rough_S(a_i) *
      product_(p in U) |sum a_i|_p / max_i |a_i|_p,

where rough_S removes the full powers of the finite primes in S.
We only use finite p in U. Constants are uniform over the finitely
many dimensions <=r and choices of U.

Take the retained trace vector from Section 2, so its sum is QY.
All but A=PX have rough_S=1, and rough_S(A)=rough_S(X).
Include 2 in U: the denominator is at least |A|_2=2^-v2(X),
so this cancels the charged dyadic part of X and replaces it with
2^-(k+v2(Y)). Do not include 3: the rough factor retains 3^-v3(X).
For each fixed p in S minus {2,3}, independently choose whether to
include p. If included, the denominator is at least p^-vp(X)
and the numerator is p^-vp(Y), so the rough factor p^-vp(X)
is replaced (in the upper bound) by p^-vp(Y). If not included, it
remains p^-vp(X). Choose inclusion precisely when vp(Y)>vp(X).
The resulting upper bound is X divided by the entire left side
of (1). Use the height bound and eta=delta/C_1. The prime set and
dimension must be fixed before taking delta or a height limit.
This proves (1) with no assumptions on growth direction, global
residue constancy, or independence. The reverse form with Y X^delta
follows from QY/PX bounded away from zero and infinity.
For the reverse-height claim apply the same inequality with the
height bound in Y and rearrange.

In particular for 1^a, 0^b, (10)^c, the centers are -1,0,1.
One can retain any mixture of these regimes within the fixed chunk
count. This charges expanding and contracting repetitions to the
same precision budget while tracking arbitrary fixed extra primes.

## 4. Cycle and escape implications

For a primitive positive cycle of period n, let N be the minimum
number of dictionary chunks needed to represent a rotation starting
at its minimum m. If the dictionary contains 0 and 1 such a
decomposition always exists. For each lambda>1 there is C_lambda
such that, whenever the minimum exceeds the fixed boundary threshold,

    n <= C_lambda lambda^N (1+log_2 m).             (2)

Indeed take delta=1, drop the endpoint valuation factors in (1),
and group successive chunks into sets of at most r. Each group length
k_j<=2 log2 x_j+O_r(1), and log2 x_(j+1)<=log2 x_j+k_j.
Iteration bounds total length by O_r(3^ceil(N/r)(1+log2 m)).
Choose r so 3^(1/r)<=lambda. The finitely many primitive cycles hitting
a fixed finite box may be absorbed by changing the constant, using
determinism, although this gives no effective exclusion of them.

The usual cycle product gives
0<Lambda=n log 2-s log 3=sum_(odd inputs z) log(1+1/(3z))<s/(3m).
The published linear-form bound (e.g. [Simons–de Weger 2005,
Lemma 12 and Corollary 13](https://deweger.net/papers/%5B35%5DSidW-3n%2B1-ActaArith%5B2005%5D.pdf))
bounds m by a fixed power of n; its numerical hypotheses hold
for all sufficiently high minima. In an unbounded family of primitive
cycles the minimum tends to infinity because each bounded state lies
on at most one primitive cycle. Hence (2), with lambda arbitrarily
close to one, implies N/log n -> infinity along such a family.
Thus no unbounded family of positive primitive cycles can have
O(log n) chunks over any fixed finite dictionary. This does not rule
out one nontrivial cycle, primitive words of high dictionary complexity,
or arbitrary varying dictionaries.

A stronger localized restriction is available where height is bounded.
For high arcs of length n with boundary states at most H and N chunks,
grouping r at a time gives

    n <= ceil(N/r) ((1+delta)log2 H + O_(r,delta)(1)).

For any family with H->infinity and n/log H->infinity, this implies
N log H/n -> infinity, since r is arbitrary. This applies to actual
high bands, including contiguous portions of hypothetical cycles,
even if their maxima elsewhere are uncontrolled. It also forces
the same chunk-count lower bound on nonrepeating open trajectories
in such bands. No result forces low dictionary complexity in every
cycle or escaping path; binary digits themselves can always be
used as individual chunks. Prime valuations at endpoints need not
be large. In particular (1) is not a forced prime incompatibility
or general scalar descent theorem.

## 5. Exact execution

Run python3 experiments/mixed_dictionary_budget.py.
Nine dictionary words: 1,0,10,110,01,100,101,001,11100;
L=5. Extra prime set 5,7,11,13,19,29 (includes shift factors).
20,000 legal lifted windows, 1,626,442 parity steps, 34 deleted
zero subsums, 120,000 extra-prime choices, 1,000 sharp elementary
single-block examples. All assertions passed. The local-product
upper bound was checked as a rational inequality, not the ineffective
analytic constant. The largest unweighted exact budget-to-height
ratio was 5559060566555523/2824903747895341 (>1).
These tests check the identities and signs, not Evertse's theorem
or an asymptotic onset. No new Lean or manuscript change.

Next: see whether one can force an interval of low dictionary
complexity with large endpoint valuation on a genuine minimum-to-upper
exit segment, or generalize the selectable prime factors to intermediate
partial sums via suitable local linear forms. The latter needs an
independent nondegeneracy argument; it does not follow by multiplying
overlapping window bounds. Both scalar problems remain open.
