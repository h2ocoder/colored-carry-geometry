# Quantitative peak rough-part repulsion and core separation

16 December 2026. Follow-up to [Peak core clocks](Peak-core-clocks.md),
[Coherent odd blocks](Coherent-odd-blocks.md), and
[Saturated prime escape](Saturated-prime-escape.md). New paper arguments,
using Evertse's published theorem explicitly; exact finite checker and
sharpness construction. No priority or kernel-verification claim.

## 1. One trace, two simultaneous rough-part budgets

Use the shortened map T. Fix a finite set S of rational primes
containing 2 and 3, and a positive integer r. Put R_S(z) equal to the
positive part of z coprime to all primes in S. A peak is the first even
state following an odd input. Write X_i=x_i+1 for successive shifted
peaks, and let h_i=v2(x_i)>=1, v_i=x_i/2^h_i, d_i=v2(v_i+1)>=1.
With r complete peak arcs indexed i=1,...,r, use X=X_1, Y=X_(r+1),
N=sum(h_i+d_i), s=sum d_i, t_i=sum_(j<i)(h_j+d_j),
s_i=sum_(j>=i)d_j, and q=R_S(X), w=R_S(Y).
The exact equation at each arc is

    2^(h_i+d_i) X_(i+1) = 3^d_i (X_i+2^h_i-1).
    X_(i+1)=3^d_i (v_i+1)/2^d_i.

Retain the normalized integer trace from Peak-core-clocks:

    3^s X + sum_i 3^s_i 2^(t_i+h_i)
          - sum_(i>=2) 3^s_i 2^t_i - 2^N Y = 3^s.       (1)

The 2r+1 nonzero signed terms on the left have pairwise distinct
dyadic valuations (0; the positive-run ends and interior starts;
N). Hence every nonempty subsum is nonzero, including the whole
sum. The minimum ternary valuation is EXACTLY d_r: all terms
are divisible by 3^d_r and the final positive correction has
that valuation. This is where the peak endpoint condition matters.
Only the first and last terms contribute rough parts; their
product is q w.

Let H be the maximum absolute term on the left. Then
H>=max(3^s X,2^N Y), and H<=X^C_r for a constant depending only
on r. For this latter bound, write ell=log_2 3. Each arc satisfies
X_(i+1)<=(v_i+1)^ell<=X_i^ell, and
2^(h_i+d_i)<=X_i+2^h_i-1<2X_i. Thus
N<=sum_i (1+log_2 X_i)=O_r(log X), s<=N, and the stated polynomial
bound on every term follows. No band or lower bound on intermediate
valleys has been assumed.

External theorem: Evertse, *On sums of S-units and linear
recurrences*, Compositio Math. 53 (1984), pp. 225-244,
Theorem 2, equations (13)-(14), p. 228,
https://www.numdam.org/item/CM_1984__53_2_225_0.pdf .
The scanned pages 226 and 228 were inspected in this run. For an
integer vector with every nonempty subsum nonzero, and finite
places S together with infinity, it bounds the product of the
rough parts times the selected local absolute values of the sum,
from below by the product of the selected local maximum absolute
values times c H^(-eta). Here H is the ordinary max norm, not
a projective height, and eta>0 is arbitrary.

Apply this to (1) with selected places {infinity,3}. The product
of selected absolute values of the sum 3^s is 1; the corresponding
product of termwise maxima is H/3^d_r. Hence

    q w >= c H^(1-eta)/3^d_r.

Absorb H^(-eta) using the fixed-r polynomial bound. For every
epsilon>0 there is an ineffective positive c=c_(r,S,epsilon) with

    q w >= c X^(-epsilon) max(3^(s-d_r) X, 2^N Y/3^d_r).   (2)

In particular, w<=Y/3^d_r, so simultaneously

    q w >= c X^(1-epsilon) 3^(s-d_r),                    (3)
    2^N (Y/(3^d_r w)) <= c^(-1) q X^epsilon.             (4)

The terminal factor in (4) is an integer supported on S.
All N steps, not merely odd steps or one chosen local residue,
are paid for by the STARTING rough part and an arbitrarily small
height power. This is one application to the full window,
not the product of independent peak estimates.

## 2. Sharp rough-part repulsion threshold

Set alpha=log_2(3/2)=ell-1, and

    theta_* = 1/(1+sqrt(ell)) = 0.442682971862...

On the actual path every shifted odd step multiplies its state
by 3/2, and every shifted even step is (Z+1)/2<=Z.
Thus Y<=X (3/2)^N. By (4),

    Y <= C X^(1+alpha epsilon) q^alpha.                 (5)

Suppose both q<=X^theta and w<=Y^theta, with
0<=theta<theta_*. By (5),
q w <= C' X^(2 theta+alpha theta^2+alpha theta epsilon).
But (3) requires q w>=c X^(1-epsilon).
Since 2 theta+alpha theta^2<1, choose epsilon small enough
that these exponents strictly conflict for all sufficiently
large X. Therefore for any fixed r,S,theta below theta_*,
only finitely many positive starting peaks can have both
endpoint rough parts below that power of their own heights.

This gives a new necessary condition on a single hypothetical
divergent positive integer orbit. Call a peak poor if
R_S(X)<=X^theta. For any fixed R, take the maximum of the finitely
many thresholds for r=1,...,R. All sufficiently late poor peaks
must be separated by more than R peak arcs: the trajectory's
distinct states eventually leave every finite height set. Count
the actual disjoint gaps between successive poor peaks. Their
upper asymptotic density in peak index is <=1/(R+1); letting
R increase after taking the limit proves density zero.
This strengthens the earlier fixed-S smooth-peak density theorem
(theta=0) to every theta<theta_*. Unlike the ESS uniform count,
these thresholds are ineffective and depend on the actual S.
No conclusion about ordinary-time density or an adaptive S is made.

Cyclic version: for a primitive positive cycle whose peaks all
exceed that threshold, cyclic poor-to-poor gaps are >R, and the
poor fraction is <=1/(R+1). Include the full cyclic gap if there
is only one poor peak. No assertion that a poor peak must occur.

Sharpness for PAIRWISE repulsion (not for the density conclusion):
fix any finite S as above, and let d->infinity and
a=floor(d/sqrt(ell))>=1. Pick q positive satisfying

    3^a q + 1 = 2^(d+1) mod 2^(d+2),

with q coprime to S, and with 3^a q+1 nonzero mod every odd
prime in S. This is possible: the dyadic class is odd; at
3 require q nonzero; at any p>=5 in S exclude only 0 and
-3^(-a). CRT allows q between 2^(d+2) and C_S 2^(d+2).
Put X=3^a q, u=(X+1)/2^(d+1). Then x=X-1 is a genuine
positive even peak (x=2 mod 6), h=1, v=(X-1)/2, and the
next peak has shifted Y=3^d u. Both q and u are prime to S.
We have log_2 q=d+O_S(1), log_2 u=a ell+O_S(1), so

    log R_S(X)/log X -> theta_*,
    log R_S(Y)/log Y -> theta_*.

Thus any theta>theta_* fails to give universal sufficiently
high adjacent-peak repulsion, even for a preassigned S.
The starting seeds vary; this is not a divergent orbit or
cycle. Nothing is claimed at equality.

## 3. Forced novelty of the prime-exponent vector

The lower bound on q w alone might still be explained by a
large common rough divisor. We now exclude that possibility
when the two cofactors are too small. Put g=gcd(q,w),
a=q/g, b=w/g, P=ab. In prime coordinates,

    P = product_(p not in S) p^|v_p(X)-v_p(Y)|.

This is the symmetric multiplicative difference, cancelling
the shared factors exactly. Let v=min_i v_i, attained at i=j,
and put B=sum_(i<j)d_i, D=sum_(j<=i<r)d_i.
Then s=B+D+d_r.

Write U=2^N Y and V=3^s X. They satisfy U>V>0, and both
are divisible by g. Apply Evertse Theorem 2 again, now to
the two signed integers (U/g,-V/g) with selected place
infinity. Both terms and their positive difference are
nonzero. Their product of rough parts is precisely P.
Since U/g<=H<=X^C_r, for every epsilon>0 this gives

    (U-V)/U >= c' X^(-epsilon)/P.

This is a deterministic estimate of the actual additive
relative correction, not an independent prime experiment.
Indeed U/V=product_i F_i where
F_i=1+(2^h_i-1)/X_i, with 1<F_i<1+1/v_i.
Consequently
1-V/U=1-product_i(1/F_i)<=sum_i(1-1/F_i)<r/v.
We obtain the valley bound

    v+1 <= C' P X^epsilon.                             (6)

From valley j up to the final valley, only the D odd steps
can increase the shifted state; the even steps decrease it.
Since w<=Y/3^d_r=(v_r+1)/2^d_r,

    w <= (v+1)(3/2)^D/2^d_r.                           (7)

Substitute q w=(a/b) w^2 into (3), then use (7):

    (a/b)(v+1)^2 >= c X^(1-epsilon)
                         4^d_r 3^B (4/3)^D.

Finally substitute (6). Choosing the arbitrary small powers
in the two applications so their sum is at most delta proves
for every delta>0

    a^3 b >= c_(r,S,delta) X^(1-delta)
                         4^d_r 3^B (4/3)^D.            (8)

In particular for every delta>0 (renaming the small power)

    P >= c_(r,S,delta) X^(1/3-delta).                   (9)

The exponent 1/3 is independent of r, though the constants
are NOT uniform in r. We have not shown this exponent sharp.
There is no division by zero: U>V, all peaks are positive.
The 3^(s-d_r) factor retained in (3) cancels the possible
intermediate odd growth in (7); simply bounding the endpoint
height by X^(ell^r) would lose an exponentially worsening
exponent. This is an inequality for actual correlated
endpoints, including any common prime powers, not a
probabilistic product of overlapping windows.

For any fixed S and R, on a divergent orbit all sufficiently
late pairs of shifted peaks at distances 1..R have
weighted prime-exponent distance at least
(1/3-delta) log X+O_(R,S,delta)(1). In particular their
rough parts cannot be equal, even if the labels vary with
height. This is stronger than bounding returns to a fixed
label or fixed finite prime alphabet. If q divides w, (8)
forces the new quotient b alone to be >=c X^(1-delta)
times the displayed run factor. There is no independent
upper bound on such novelty from integrality or closure yet.

## 4. Exact computation, limitations, and verification

[Checker](../experiments/peak_rough_separation.js) and
[recorded output](../experiments/peak_rough_separation_results.json).
Executed the exact BigInt checker in V8 before committing.
It enumerated 10,000 potential positive peaks and all r=1..6
arcs from each: 60,000 windows, 480,000 trace terms, 67,600
explicit nonempty subsums, and 120,000 prime/cofactor checks
for S={2,3} and S={2,3,5,7,11,13}. It independently replayed
256,256 shortened steps including construction witnesses.
The actual nonrepeating prefixes of 4,999 seeds contributed
63,881 peak visits and 282,121 bounded-gap comparisons.
The finite repeated-core counts by gaps 1..6 were
2356,2867,0,48,188,128; the absence at gap 3 is only an
observation. Potential peak scans include the trivial cycle,
and are not samples of distinct primitive cycles.

The checker constructed 256 actual adjacent-peak witnesses
for the sharp threshold (d through 1024, largest state
2915 bits). At d=1024 and S={2,3}, the rough exponents were
approximately 0.44343334 and 0.44288435; at the larger S,
0.44380441 and 0.44317958. Floating point is used only to
select a near the theoretical ratio and display exponents;
the CRT, parity steps, valuation, trace, and inequalities
checked are exact. All assertions passed. The asymptotic
Evertse constants are not computed or verified by this scan;
the theorem is the external paper input, and the sharpness
limit is the explicit construction, not extrapolation.

Actual prior CI job 152902375217 logs dated 15 December
2026 were fetched: 1219 build jobs succeeded and 1517
declarations audited within the allowlist. The starting
head 2211897df06b9be72763492943da848a9f45e6a8 had no
push runs and comparison to bc13ec4d showed no Lean or
workflow changes. Local lean/lake absent; git ls-remote
failed DNS. No new kernel verification. Existing manuscript
and Lean files are deliberately unchanged. Next seek an
upper bound on the symmetric prime-exponent novelty along
a whole coherent valley segment or a cycle, or exploit the
new rough-part clock budget in the complementary product
approach. Fixed-dimensional estimates alone do not permit
taking r proportional to the period or the height. Both
general scalar questions remain open.
