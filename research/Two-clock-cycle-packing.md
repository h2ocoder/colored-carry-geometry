# Unavoidable two-clock packing and inverse shadows

15 December 2026. Paper proof and exact Python experiments; not a proof of Collatz and not kernel-checked. This follows [Minimum-anchored-inverse-compatibility.md](Minimum-anchored-inverse-compatibility.md). It does not prescribe any parity pattern at the minimum. It combines synchronous inverse-fiber merging from the original Collatz repository with the rank and capacity viewpoint in the colored-carry research (notably Companion-chain-capacity.md, Companion-exit-tree-packing.md, and Height-and-return-images.md). Those are related earlier techniques; the combined two-clock matching formulation and applications have not received an independent novelty review.

## 1. A universal matching constraint

Use the ordinary shortened T, T(x)=x/2 for even x and (3x+1)/2 for odd x. On positive odd integers let F(x)=oddpart(3x+1), the accelerated odd-to-odd map. If C is a primitive positive integer cycle of T, its odd states C_odd form a primitive cycle of F. Every state in C is a three-unit, since an odd update produces a three-unit and a halving preserves it.

On C, T^k is a permutation for every k>=1. On C_odd, F^j is a permutation for every j>=1. Therefore two distinct odd cycle states cannot have identical images in EITHER clock, regardless of how many shortened steps the j odd steps require.

Fix a lower floor m>=1 and an upper observation cutoff H>=m. Consider the universe V of odd three-units x in [m,H] such that the first k shortened steps and the first j accelerated steps both stay >=m. Checking accelerated endpoints suffices for the latter test: the even intermediates between odd states are at least the next odd target. Every odd state of any cycle with min(C)>=m in this interval belongs to V. There is no assumption that the rest of its orbit stays below H.

Make a bipartite graph whose left labels are T^k(x) and right labels F^j(x), with an edge labelled x for every x in V. The sides are disjoint copies, even if their numeric labels coincide. Parallel edges from different x are allowed, but can be collapsed for a cardinality computation.

**Theorem (joint-clock packing).** The edges belonging to any such cycle constitute a matching. In particular, for each z between m and H,
    # (C_odd intersect [m,z]) <= R(z),
where R(z) is the maximum matching cardinality in the graph retaining only labels x<=z. The separate clocks give only
    R(z) <= I(z)=min(#distinct left labels,#distinct right labels).
All statements hold simultaneously for any finite collection of pairs (k,j). In fact increasing either clock only tightens the entire rank profile: the set of eligible labels shrinks, and old endpoint equalities persist after further applications of that map. A matching in a deeper graph therefore lifts by its edge labels to a matching in the shallower graph. Hence R_(k+1,j)(z)<=R_(k,j)(z) and R_(k,j+1)(z)<=R_(k,j)(z). The pair of componentwise maximum depths dominates any finite rectangular collection; do not treat their losses as independent. At fixed finite H the ranks eventually stabilize nonconstructively, with no bound on the onset and no claim that the limiting rank is zero. They also hold for positive reduced rational cycles on the numerator maps T_q and F_q with q positive and coprime to six, using the numerator floor and three-unit necessary condition (and optionally gcd(x,q)=1).

Proof: both endpoint maps restrict to injective maps on the cyclic odd states. An edge set with no repeated vertex on either side is exactly a matching. No event independence, average-case parity distribution or inference from a smaller external basin ancestor occurs.

Finite certificate: a vertex cover with r vertices bounds R(z)<=r since each matched edge needs a distinct cover vertex. A matching of size r plus such a cover certifies R(z)=r. The experiment computes maximum matchings by incremental augmenting paths and constructs an equal-size vertex cover using the standard alternating reachability argument. One new edge increases rank by at most one; if no augmenting path exists, rank is unchanged. The graph has only finitely many eligible labels, even if the endpoint values are larger than H.

## 2. The inverse shadows of an actual cycle

There are simple non-statistical universal exclusions even without matching computation.

For every odd x on C, e=3x+1 is an even three-unit and T(e)=T(x), so e cannot be on C. Also define
    z = 4x+1   if x=1 mod 3,
        16x+5  if x=2 mod 3.
Then z is an odd three-unit, z>x and F(z)=F(x). Hence z cannot be on C. For distinct cyclic odd anchors the even shadows are distinct by their affine formula, and the odd shadows are distinct by injectivity of F on C_odd. The two families are disjoint by parity.

Write U(m,H) for the number of positive three-units in the interval [m,H]. For every H>=m every cycle with min(C)>=m satisfies the universal shadow capacity inequality
    # (C intersect [m,16H+5]) + 2 # (C_odd intersect [m,H]) <= U(m,16H+5).
Both shadows of a state x<=H lie in the large interval and are absent from C. No inference is made about them converging to 1; indeed their trajectories join C. Higher odd shadows (4^t(3x+1)-1)/3 are the familiar inverse chain of the same odd target. This elementary argument is related to prior successor-chain capacities, not a priority claim.

A separate two-clock motif gives two **odd** shadows in useful residue classes. If x=32t+7 is an odd three-unit, its first five shortened bits are 11101, whereas 3x+2=96t+23 has bits 11100. Substituting gives
    T^5(x)=81t+20=T^5(3x+2).
The first shadow y=3x+2 is an odd three-unit. The F-shadow z above is also an odd three-unit. Thus any cycle containing x must omit both y and z. These two exclusions are different clocks: the first need not be a collision after the same number of odd steps. For all eligible anchors the y outputs have residue 23 mod 32, and the z outputs have residue 29 or 21 mod 32 according to the two types. Each affine family is injective; hence all these shadows are distinct even across different anchors. In particular, if A counts cyclic x in [m,H] of class 7 mod 32, then
    # (C_odd intersect [m,16H+5]) + 2 A
        <= # odd three-units in [m,16H+5].
This is conditional on the motif occurring; we do not know that all nontrivial cycles have that motif.

## 3. A necessary multiplier inequality with no assumed parity word

Let s be the number of odd states, n the shortened period; sort the actual odd states x_1<...<x_s. Given a rank profile R at every threshold, define r_i as its first label at which the rank reaches i. If R(H)<s, extend the profile above H by permitting every subsequent odd three-unit (no checks beyond H). In particular r_{R(H)+1}, r_{R(H)+2},... are these successive units above H. This is an upper envelope on the possible rank beyond H, not an orbit tail assumption. For every cycle with minimum at least m, x_i>=r_i. Indeed otherwise the actual number of odd states at or below x_i would exceed the profile cap. The independently computed minima need not jointly realize a matching; the relaxed bound is still necessary.

The exact telescoping product is
    2^n/3^s = product_i (1+1/(3x_i)).
Since each factor is decreasing,
    2^n product_i(3 r_i) <= 3^s product_i(3 r_i+1).             (J)
Failure of (J) excludes every positive cycle at (n,s) with minimum>=m, with no cutoff imposed on the cycle maximum and no fixed parity word. The same rule using I in place of R is a weaker comparison baseline. This is only a necessary inequality, not a characterization of closure. Keeping s fixed and testing n=bit_length(3^s) tests the smallest positive logarithmic deficit for that s; all larger n have a larger required multiplier.

**Forced anchors.** If a partial inverse/forward construction prescribes a set A of distinct odd states of the hypothetical cycle, check that their endpoint labels are distinct on both sides and their windows stay above m. Reject immediately if not. Otherwise reserve every endpoint of every mandatory anchor (even when the anchor exceeds H). Remove from the remaining graph all edges hitting any reserved endpoint. At threshold z, use # (A intersect [m,z]) plus the residual matching cardinality. This is necessary by the same injection proof; it combines the local minimum construction with a global compatible occupancy constraint. It avoids treating the inverse and forward selections as independent.

## 4. Exact examples

For m=7,H=101,k=5,j=1, the graph has 28 eligible labels, 25 distinct left vertices and 25 distinct right vertices. Its maximum matching has size 24. The recorded matching and vertex cover of size 24 certify the strict loss without any floating point arithmetic.

For m=1001,H=4004,k=12,j=3, the separate capacity at H is 277 and joint capacity is 271. Extend both profiles by all odd units above H. These exact product comparisons (decimal displays only for readability) give:

| n | s | required multiplier | independent upper | joint upper |
|---:|---:|---:|---:|---:|
| 661 | 417 | 1.0501804174 | 1.0502129177 | 1.0500697615 |
| 1043 | 658 | 1.0678244778 | 1.0680212757 | 1.0678081689 |

The joint inequality rejects both cells at that floor, although the independent rank inequality passes. No assumption about a prescribed word or a bounded cycle maximum enters. This is a strict strengthening of the specified comparator, not an improvement of the published verified cycle range or of all existing sieves. These periods are arithmetic test cells.

At m=31,H=500,k=7,j=2 the unconstrained joint rank is 104. The first ten shortened steps from 31 have eight odd inputs 31,47,71,107,161,121,91,137. Forcing these eight anchors lowers the joint rank to 103. This is a conditional example; 31 is not a nontrivial cycle minimum.

## 5. Exact experimental validation

Run python3 experiments/two_clock_packing.py (uses affine and orbit from experiments/inverse_compatibility.py). Recorded output in two_clock_packing_results.json. Standard library only.

* Tested every graph on 3+3 vertices, for 2304 edge insertions, against an independent exhaustive matching recursion, and verified a matching-size vertex cover.
* Tested 179 distinct primitive positive rational cycles of lengths 2..10, each over its own reduced denominator, at six pairs of clocks: 1074 pairs, 4194 odd-state checks. Endpoints were distinct, stayed at or above the actual minimum, and the matching rule passed. This includes the trivial integer cycle.
* Checked 156 adjacent depth comparisons on three finite intervals (8 by 4 grids each); every deeper rank profile was pointwise no larger.
* Verified 6667 three-unit anchors of residue 7 mod 32 for the exact two-shadow formulas and joint distinctness.
* 52 configurations (13 floors, four pairs of clock depths), 29469 eligible prefix insertions, 52000 clock/floor comparisons (s=1..1000 per configuration). The joint rank rejected 274 comparisons that passed the independent rank cap; 15605 comparisons passed the joint cap. Counts overlap across configurations and are not counts of distinct cycle lengths or a new Collatz verification range.
* First test attempt used 27 as a proposed minimum in the mandatory-anchor example, which failed the three-unit assertion; corrected the example to 31 and reran all tests. This is a useful check: no state of any positive cycle is divisible by three.

All calculations in the comparisons are exact integer products. The finite rank generator verifies matching and equal-sized cover certificates for the final graphs, for every prefix of the small and forced examples, and for every insertion in the brute-force suite. No Lean source changed and local Lean is unavailable.

## 6. The remaining unavoidable incompatibility gap

The matching condition is universal, but **its violation is not yet universal**. The following test shows a real limitation. At the same m=1001,H=4004,k=12,j=3 the near-resonant cell (1539,971) requires multiplier 1.00097906399..., below the joint bound 1.08780745624...; it survives the rank test. Passing is not evidence of a cycle.

More generally for any fixed finite collection of clock profiles with fixed m,H and the permissive tail extension, each product upper bound is at least its strictly greater-than-one first factor. The minimum of finitely many such constants is >1. There are arbitrarily large integers s,n with 0<n log 2-s log 3 arbitrarily close to zero, by density of irrational rotation (log_2 3 irrational by unique factorization). Those clock cells pass every fixed product-bound profile. Thus just adding more fixed finite clocks at a fixed floor/cutoff cannot yield a universal cycle exclusion by (J). This argument concerns this relaxation and does not rule out additional anchor-dependent/global structural constraints or rank profiles scaling with s and m.

Next target: make compatible occupancies shrink with the actual cycle clocks, rather than a fixed floor, by tying the minimum-anchored inverse word to a mandatory forward arc and the joint graph across growing thresholds. Seek an independently forced lower occupancy that exceeds a Hall capacity; quantify the loss for all clock pairs, not just sampled profiles. The scalar divergence problem is separate and has not been advanced. No proof of Collatz, no claim of priority.
