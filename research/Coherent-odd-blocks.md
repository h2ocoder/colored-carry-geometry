# Coherent odd-block dyadic budget and sharp multi-block residue cost

15 December 2026. Paper proof with exact finite checks; no priority or
Lean verification claim. Extends [Valley residue cost](Valley-residue-cost.md)
by keeping the whole common integer trace and the terminal valuation,
rather than multiplying adjacent cofactor bounds. This is the expanding
odd-run analogue of the fixed-dimensional [valley window](Valley-windows.md)
method; the two results apply to different run types.

## 1. A fixed-window theorem

Let x_0,...,x_r be consecutive complete odd-block endpoints as in
Valley-residue-cost, with r>=1 fixed. Write X_i=x_i+1=2^d_i u_i
(u_i positive odd), and a_i=v2(3^d_i u_i-1)>=1 for i<r. Then

    2^(a_i+d_(i+1)) u_(i+1) = 3^d_i u_i + 2^a_i-1.

Set M=gcd(u_0,...,u_r), the maximal common odd divisor of the
shifted endpoints. Exactly M=gcd(u_0,2^a_0-1,...,2^a_(r-1)-1).
This follows successively from the displayed equation, since the
denominator is a power of two. Any positive divisor of M also works
in the following bound.

For every delta>0 there is an ineffective C_(r,delta)>0 such that

    M^(r+1) 2^(d_0+...+d_r) <= C_(r,delta) X_0^(1+delta).    (1)

No height band, monotonicity, nonrepetition, or distribution
assumption is needed. In particular with M=1 the sum of the dyadic
orders of r+1 consecutive shifted endpoints is at most
(1+delta) log_2 X_0 + O_(r,delta)(1). With r=1 this improves the
earlier single-block bound by retaining d_1.

Proof: put t_i=u_i/M, k_i=(2^a_i-1)/M, p_i=3^d_i,
q_i=2^(a_i+d_(i+1)). Expand the one integer equation

    Q t_r = A_0 + sum_(j=0)^(r-1) A_(j+1),
    Q = product_i q_i,
    A_0 = t_0 product_i p_i,
    A_(j+1) = k_j (product_(i<j) q_i)(product_(i>j) p_i).

All r+1 terms are strictly positive; every nonempty subsum is
nonzero. A_0 is odd, so their maximum 2-adic absolute value is 1.
Also t_r is odd, so the sum has exact valuation log_2 Q.

Apply [Evertse (1984), Theorem 2, (13)-(14), p. 228](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf)
with K=Q (the rational field), S={infinity,2,3}, T={2},
dimension r+1 and the above vector. The original scanned pages
226 and 228 were inspected again. Its height H=max A_j is the
ordinary maximum (not projective height), and rough(n) is the
part of n coprime to 6. For each eta>0 the theorem gives

    c_(r,eta) H^(-eta)
       <= product_j rough(A_j) / Q
       <= (u_0/M) product_(i<r)(2^a_i/M) / Q
        = u_0 / (M^(r+1) 2^(d_1+...+d_r)).

There is only one S-unit application to the complete window. The
powers of 2 and 3 from propagation are units at the selected
places, and the a_i all cancel. Each endpoint's d_i is charged once;
the common prime factor is removed once from each actual summand,
not treated as r independent probabilistic observations.

It remains to bound the height uniformly. Write L=log_2 3.
From the actual map, X_(i+1) <= 3^d_i u_i <= X_i^L, and
2^a_i <= 3^d_i u_i. Hence q_i<=X_0^(2 L^(i+1)).
All terms are positive, so H<=Q t_r<=X_0^B, where
B=2 sum_(i=1)^r L^i + L^r. Choose eta=delta/B and multiply the
inequality by 2^d_0. This proves (1). r must be fixed before
choosing the constant. No uniform bound as r grows is supplied.

## 2. Sharp seed cost across several complete blocks

For h>=2 put M_h=2^h-1. Define F_r(h) to be the smallest positive
odd seed for which every state through r complete blocks is -1
mod M_h and the final endpoint is no lower than the seed. Intermediate
endpoints need not be nondecreasing. The definition includes the
proper expanding steps within each block; these preserve the
shifted residue automatically because 2 is a unit modulo M_h.

With alpha=log_2(3/2), for each fixed r>=1,

    lim_(h->infinity) log_2(F_r(h)+1)/h
        = r+1+r/alpha.                              (2)

Lower bound: M_h divides all u_i, and its multiplicative order
of 2 is h, so h divides each a_i. The exact shifted ratios give

    2^(alpha sum_(i<r)d_i - sum_(i<r)a_i)
       = (X_r/X_0) product_(i<r)
           (1-(1-2^(-a_i))/X_(i+1)).

Since X_r>=X_0 and every X_i>=2M_h, the right side is at
least (1-1/(2M_h))^r. Consequently alpha sum_(i<r)d_i
>= rh + r log_2(1-1/(2M_h)). Apply (1) with M_h
and d_r>=1. Divide logs by h, take liminf at fixed delta,
then let delta decrease to zero. This gives the asserted lower
exponent without demanding monotonicity between endpoints.

Upper bound and existence: prescribe a_i=h and d_i=b(h) for
i<r, where b(h)=min{d:3^d>2^(h+d)}, and prescribe d_r=1.
The quotient recurrence has k_i=1. More generally any positive
d_0,...,d_r,a_0,...,a_(r-1), with M dividing all 2^a_i-1,
has an exact positive integer lift. Let P=product p_i and
B=sum_j k_j product_(i<j)q_i product_(i>j)p_i.
Choose the unique t_0 in [0,2Q) with

    P t_0 + B = Q (mod 2Q).

P is odd, B is odd, Q is even, hence t_0 is positive odd.
The full congruence implies the first step is integral modulo
q_0 (the remaining terms have q_0 as a factor and the remaining
p_i are odd). Divide the full relation by q_0 after this first
step and repeat. This yields positive integral t_i throughout;
each t_i with i<r is odd from the next equation modulo 2,
and t_r is odd by the final congruence. Thus every prescribed
d_i and a_i is exact: 3^d_i u_i-1 =
2^a_i(2^d_(i+1)u_(i+1)-1) with an odd positive factor.
The initial seed satisfies

    x_0+1 = 2^d_0 M t_0 < M 2^(sum a_i + sum d_i +1).

For the Mersenne prescription each homogeneous slope exceeds
one and the shifted additive correction is positive, so every
block endpoint increases. The seed bound gives the upper
exponent in (2), since b(h)=h/alpha+O(1).

For r=1 the limit agrees with the earlier 3.709511... .
For r=2 it is 6.419022...; generally each extra complete
block adds 1+1/alpha to the exponent. This is an asymptotic
minimum, not a finite exhaustive minimization for r>1.
The lifts depend on r and h; they do not give a fixed infinite
positive orbit.

## 3. Deterministic cycle and divergence restrictions

For a positive cycle with B complete blocks, take the global
common divisor M (possibly 1) and apply (1) at each cyclic
start. Windows may wrap, since the theorem holds for repeated
states too. Write mean for the average over B block positions.
Summing these deterministic inequalities and explicitly counting
each d_i exactly r+1 times yields

    (r+1)(log_2 M + mean d_i)
        <= (1+delta) mean log_2 X_i + log_2 C_(r,delta).

There is no multiplication of independent probabilities. In any
family of hypothetical cycles whose minima tend to infinity,
divide by mean log_2 X_i and take the limit at fixed r,delta.
Since r is arbitrary, the ratio
(log_2 M + mean d_i)/mean log_2 X_i must tend to zero.
In particular the geometric mean shifted height must be larger
than any fixed power of the common modulus in such a family.
This is not a contradiction when M=1 or run lengths are modest.

For a nonrepeating positive trajectory X_i tends to infinity
(local finiteness and determinism), so at all sufficiently
late starts, any fixed window satisfies
sum d_j <= (1+2delta) log_2 X_i. For example it cannot have
arbitrarily late windows of fixed length r+1 whose every
dyadic order is >= theta log_2 X_i if (r+1)theta>1.
The same obstruction can use a window-specific common gcd.
No mechanism presently forces such windows on every escaping
trajectory. Do not send r to infinity at a fixed seed:
the constants depend on r and are ineffective. Also do not
add overlapping windows as disjoint costs; the cyclic average
above accounts for multiplicity exactly.

## 4. Reproduction and audit

Run python3 experiments/coherent_odd_blocks.py. Executed locally;
all assertions passed. 50,000 starts for each length r=1,...,6
(300,000 windows), 7,536 arbitrary exact prescribed lifts, and
1,530 Mersenne lifts (h=2,...,256; r=1,...,6). In particular:

    window 1 checks 50000 minimum ratio 1/192 seed 6143
    window 2 checks 50000 minimum ratio 809/589824 seed 77663
    window 3 checks 50000 minimum ratio 71/442368 seed 13631
    window 4 checks 50000 minimum ratio 151/1048576 seed 9663
    window 5 checks 50000 minimum ratio 71/4194304 seed 4543
    window 6 checks 50000 minimum ratio 71/33554432 seed 4543
    arbitrary prescribed lifts 7536
    Mersenne 16 blocks 1 seed bits 61
    Mersenne 16 blocks 2 seed bits 106
    Mersenne 16 blocks 4 seed bits 194
    Mersenne 16 blocks 6 seed bits 282
    Mersenne 64 blocks 1 seed bits 238
    Mersenne 64 blocks 2 seed bits 414
    Mersenne 64 blocks 4 seed bits 761
    Mersenne 64 blocks 6 seed bits 1109
    Mersenne 256 blocks 1 seed bits 952
    Mersenne 256 blocks 2 seed bits 1642
    Mersenne 256 blocks 4 seed bits 3034
    Mersenne 256 blocks 6 seed bits 4422
    Mersenne lifts 1530

The ratio is X_0/(M^(r+1) 2^sum d_i); it disproves taking
delta=0 and C=1, not (1). The experiments check the exact
identities and constructive upper bound, not the analytic
constant or the limiting lower bound. The reported bit lengths
are for a constructed lift, not necessarily the minimum.

Starting branch head 1fbb95f had no returned push workflow.
Actual earlier CI job 152902375217 was reread: 1219 jobs,
1517 declarations within [propext, Classical.choice, Quot.sound].
Local Lean/lake unavailable and direct git DNS failed, so no
new Lean theorem was added. Manuscript reviewed, critical
dimension and complementary product results unchanged.
Both scalar problems remain open.

Next: look for a coherent-window obstruction involving local
rather than globally shared gcds, combining this forward
dyadic budget with the backward ternary contraction-window
budget at genuine upper exits. Seek a forced sum of valuations
at one height scale, rather than assuming high valuations occur.
