# Growing-window exclusive prime powers and a nonlocal reuse obstruction

16 December 2026. Paper proof and executed exact checker. Follow-up to
[Global peak novelty](Global-peak-novelty.md) and [Peak clock amortization](Peak-clock-amortization.md).
The new finite inequalities are elementary; the sole asymptotic import is the
previous fixed-R Evertse clock estimate, not a growing-dimensional S-unit theorem.
No novelty or kernel-verification claim.

## 1. Normalized carry between arbitrary peaks

Write X_i=x_i+1 at successive even peaks, h_i>=1 even steps and d_i>=1
odd steps between peaks i and i+1. Fix any finite set S containing 2,3
and put q_i=R_S(X_i), the part with no prime factors in S.
For i<j write E=sum_(i<=a<j) h_a, O=sum_(i<=a<j) d_a, N=E+O.
The shifted step is 2X'=3^w X+(1-w), where w is the odd indicator.
Thus C=2^N X_j-3^O X_i is the sum of one positive term
2^t 3^(O-o) for each even step at position t, with o preceding odds.
Every term contains 3^d_(j-1). For the even step with e preceding evens,
t=e+o, so its term after removal of 3^d_(j-1) is
2^e 2^o 3^(O-o-d_(j-1)) <= 2^e 3^(O-d_(j-1)).
Summing e=0,...,E-1 proves the exact bound

    B_ij=C/3^d_(j-1) <= (2^E-1) 3^(O-d_(j-1)) < 2^E 3^(O-d_(j-1)).

Because q_i,q_j are prime to six, gcd(q_i,q_j) divides B_ij.
For adjacent peaks B_i,i+1=2^h_i-1, recovering the earlier exact gcd.
For nonadjacent peaks this is a single correlated carry, not a product
of independent adjacency tests. The last odd run is free in this bound.

## 2. Exact block overlap and exclusive top valuation layers

Consider m consecutive peaks in a block, relabeled 0,...,m-1.
Let P=product q_i, L=lcm(q_i), M=P/L, and
L2=lcm_(i<j) gcd(q_i,q_j), with empty lcm 1.
For each prime, sort its valuations decreasingly a_1>=a_2>=...>=0
(with second largest zero for a singleton). The valuations in M and L2
are sum_(j>=2) a_j and a_2 respectively. Consequently

    L2 | M | product_(i<j) gcd(q_i,q_j) | product_(i<j) B_ij.

Define u_i=q_i/gcd(q_i,lcm_(j!=i) q_j). These integers are pairwise
coprime: their prime exponents are exactly the top layers at i not
present at any other peak in the block. They are NOT necessarily made
of primes entirely absent from other peaks (e.g. 25 and 5).
Their product U=L/L2, and P/U=M L2 divides M^2.

With ell=log_2 3, the preceding carry bound gives

    log_2 M <= sum_(a=0)^(m-2) (a+1)[(m-a-1)h_a
                                +ell (m-a-2)d_a] = C_block,
    log_2(P/U) <= 2 C_block.

The cut coefficient for h_a counts all pairs crossing the cut
(a,a+1), namely (a+1)(m-a-1); for d_a omit pairs ending
at a+1, since the terminal odd run has already been cancelled.
Thus the maximum coefficients are floor(m^2/4) and
floor((m-1)^2/4) respectively. All multiplicities are explicit.
In particular the sum of the exclusive logarithmic masses differs
from the sum of all logarithmic rough masses by at most twice the
overlap loss bound.

## 3. Growing windows, without a common height band

For K complete arcs of total shortened length n let
A=sum_(i=0)^(K-1) log_2 X_i and T=A/n as in Global-peak-novelty.
Partition these K starting peaks into ANY consecutive blocks of at
most r peaks, with r allowed to depend on the path. Omit interblock
arcs from the accounting (they can only increase the available n).
Summing the finite bound gives

    sum_blocks log_2 M <= floor(r^2/4) E_total
                       +ell floor((r-1)^2/4) O_total,
    sum_blocks log_2(P/U) <= 2 [same bound].             (1)

This applies equally to a partition of a cycle and to an open path.
For every cyclic sliding window of r peaks (allow repetition if
r>K), each arc contributes at all r-1 offsets with total coefficient
r(r^2-1)/6 for evens and r(r-1)(r-2)/6 for odds. For r>=2 this yields

    sum_windows log_2 M <= r(r^2-1) E_total/6
                          +ell r(r-1)(r-2) O_total/6,    (2)

and twice this for the exclusive loss. Here every peak occurs exactly
r times, so normalize (2) by rA. These are deterministic counts,
not independence assumptions.

The previous theorem gives T->infinity for a hypothetical fixed
divergent positive orbit and uniformly for hypothetical cycles as
minimum->infinity. It also gives smooth logarithmic mass o(A) for
any common adaptive S with |S|=o(T/(1+ln T)).
Choose any integer r>=1 with r=o(sqrt(T)). From (1), the sum of block
log lcm / A tends to 1, and more strongly

    sum_(all peaks) log_2 u_i / A -> 1.

Equivalently, for each fixed epsilon>0 the fraction of total log-height
mass at peaks where log_2 u_i < (1-epsilon) log_2 X_i tends to zero.
The same height-weighted statement for peak occurrences in cyclic
sliding windows follows from (2). In particular almost all such
height mass has a prime power not dividing ANY other peak in its
own window. The window can grow without bound; no fixed-band,
positive-B, comparable-height or uniform-in-R S-unit premise is used.
A distinct prime can witness at most one peak per block, because the
u_i are pairwise coprime. This is not necessarily a count-density
statement when a few heights dominate; nor does it force all
prime factors to be new to the complete trajectory.

## 4. Why the full nonlocal overlap cannot have a constant clock budget

The adjacent overlap budget log product gcd <= E is not extensible
with a universal constant per step to the entire block lcm deficit.
Construct genuine expanding arcs with h=1,d=2 throughout.
For any K>=4, let D be the set of primes d<=K/2, and M_d=9^d-8^d.
These M_d are coprime to 6 and pairwise coprime by the elementary
strong divisibility identity gcd(9^d-8^d,9^e-8^e)=9^gcd(d,e)-8^gcd(d,e),
which follows by Euclidean reduction using invertibility of 8 and 9.
Choose positive u divisible by 54 satisfying 8^K u=9 mod product M_d
by CRT. Put X_i=9^i 8^(K-i) u-9 for 0<=i<=K.
For i<K, X_i=7 mod 8 and v2(X_i+1)=3, so X_i-1 follows
one even step and two odds to X_(i+1)-1. The states increase
at peak times; all have ternary valuation exactly 2.
For S={2,3}, q_i=X_i/9 and adjacent gcds equal one.

But for each d in D and every i multiple of d,

    8^i X_i = 9^i X_0 +9(9^i-8^i)=0 mod M_d.

So M_d divides q_i at least floor(K/d)+1 times in the block of K+1 peaks.
The pairwise coprime moduli pay the lcm deficit without duplication:

    product_(d in D) M_d^floor(K/d) | (product_(i=0)^K q_i)/lcm_(i=0)^K q_i.

As M_d>=8^(d-1) and floor(K/d)>=K/(2d), its log contribution
is at least 3K/4 for each d>=2. With n=3K shortened steps,

    log_2(P/L)/n >= |D|/4 -> infinity.

This elementary CRT construction disproves a universal O(n) bound
on total retained prime-power mass in arbitrary length blocks,
even when every adjacent overlap is zero. The seed varies with K,
and the constructed paths are not closed. It does not disprove
the growing-window theorem, nor show quadratic window dependence
in (1) is optimal. The gap between the lower witness scale
|D| and the upper r^2 scale remains open.

## 5. Reproduction, literature and verification scope

Run node experiments/growing_peak_overlap.js. Executed the exact BigInt
function in V8 before committing the same function source and output.
1190 sampled paths, 13101 complete arcs, 312580 pair checks, 39920
block/cut checks, 142988 exclusive-factor checks, 11900 partition
checks; 12 artificial repetitions of the genuine trivial cycle
included in block counts. Six CRT families K=8,16,32,64,96,128:
1032 direct shortened steps. Largest seed 1972 shifted bits, 18
prime lag moduli, exact deficit at least 6832 bits over 384 steps
with all adjacent gcds one. All assertions passed. The cyclic
sliding-window formula is a paper counting argument; the experiment
checks disjoint partitions and block identities, not a nontrivial
integer cycle. No test of ineffective asymptotic constants.

Evertse, On sums of S-units and linear recurrences, Compositio Math.
53 (1984), 225-244, Theorem 2 p.228, https://www.numdam.org/item/CM_1984__53_2_225_0/
(actual page image re-inspected). This theorem is used only through
the earlier fixed-R result, taking limits in the prescribed order.
For broader LCM literature see Maynard and Rudnick (2021),
https://www.rivmat.unipr.it/vols/2021-12-1/08-maynard.html ;
their polynomial-sequence result is not used here. No priority claim.

Starting head de65cf83b0c557b124112e84589565d74311dfe9.
Actual prior CI job 152902375217 fetched: 1219 jobs completed and
1517 declarations audited within [propext, Classical.choice, Quot.sound].
No push run returned at starting head, no Lean/workflow/manuscript
changes in comparison to bc13ec4d. Local lean/lake absent; direct
GitHub git DNS failed. No new Lean verification. New note and checker
only; critical dimension and complementary product untouched.

Both scalar problems remain open. Next seek a bound on the overlap
loss depending on actual clock/height profiles, preferably linear in
r rather than quadratic; or exploit the pairwise coprime exclusive
powers together with the single fixed-seed carry representation or
the exact closing denominator. Neither large renewal nor a small
adjacent gcd alone yields descent.
