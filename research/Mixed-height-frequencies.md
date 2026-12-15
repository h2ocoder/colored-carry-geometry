# What a small starting interval costs

15 December 2026. [Manuscript §21](../paper/colored_carry_geometry.tex) contains the proofs. This is a paper result for independent review. The finite integer parts have separate Lean verification. Both scalar questions remain open.

## 1. Which counts improved?

Write $p=\log_3 2$, $\alpha=H_2(p)=0.949955527\ldots$, and $\beta=\alpha-0.000055=0.949900527\ldots$. Work with the shortened map on integer numerators for a fixed odd positive $Q$, including $Q=1$. Let $J=\lceil\log_2 H\rceil$, $d=\lceil J/800\rceil$, $n=J+d$.

* **One trajectory.** The total number of distinct states of absolute value at most $H$ over all time is $O_Q(H^\beta)$. This is uniform in the initial state. In particular a segment of $N$ distinct states has peak $\gg_Q N^{1/\beta}$. The [earlier three-window argument](Three-windows.md) gave exponent $\alpha-0.000001$. The gain is in the exponent. No feasible crossover height is known.
* **A common set.** Even taking the union over all starting states, the possible targets of visits with at least $81J$ earlier visits to the box have this same bound. Thus so does the union of all periodic points in the box. With only $18J$ earlier visits the proof gives $\alpha-0.000033$. Visits may be separated by arbitrarily long excursions. The common-set bound also improves the dyadic summability argument of manuscript §12. For example, on a nonrepeating positive orbit $\sum_i(2^i/3^{S_i})^\sigma<\infty$ for $\beta<\sigma<1$, by bounded distortion and summing $O_Q(2^{\beta j})$ visits per shell with weight $O_{x,Q}(2^{-\sigma j})$.
* **A prescribed prime test on one path.** Take $M\le2^{d/64}$ coprime to $6Q$. For a fixed allowed set $\mathcal B$ of ordered pairs of residues modulo $M$, the number of distinct states $|x|\le H$ on a single path with $(x,T_Q^nx)\bmod M\in\mathcal B$ is at most $O_Q(H^\beta (|\mathcal B|/M^2)^{0.65})$. The same holds for the union of periodic states. If there are only $b$ allowed outputs for each input, the factor is at most $(b/M)^{0.65}$. Endpoint agreement costs $M^{-0.65}$. The estimate uses the joint modulus once. A catalogue of rules must pay for its union.
* **Starting seeds.** Among all integers in $[1,H]$ with no value below the start through time $n$, at most $O_Q(H^{\alpha-0.000054}/M^2)$ realize any one prescribed pair. The full proof first bounds a tilted measure of words in the desired height interval, then uses a lower bound on the actual count of odd steps. It does not assume independence of parities of small integers.
* **Limiting comparison.** At $s=\lfloor pn\rfloor$ or $\lceil pn\rceil$ and the minimum-cycle prefix test of [§19](Window-prime-cancellation.md), the pair of residues of the least positive dyadic representative and its endpoint tends to the uniform pair law, jointly with the scaled starting height in a fixed interval. At the ceiling count one can use actual no descent instead. This uses fixed $M$ and a fixed interval, and supplies no relative law for an exponentially shrinking fraction of the box.

A small upper bound on a number of states does not force visits or constrain the proportion in an arbitrarily sparse subfamily. In particular the prime-pair result does not imply that a deterministic orbit is random modulo a prime. Its lag is tied to the height scale. An initial proof bounded each pair separately by $O_Q(H^{\alpha-0.000034}/M^2)$. Summing over the diagonal then required $\log_H M>0.000021$ just to beat the unrestricted bound, outside the asymptotic range allowed. The repair is to charge all low visits once for the union of allowed pairs, and choose the intermediate floor depending on the union's density $\theta$. Set $\eta=10^{-6}+0.7\log_2(1/\theta)/J$. This gives $\theta^{1-0.7/2}$ on the high paths and $\theta^{0.7\beta}$ on the low visits. The smaller exponent is $0.65$.

## 2. Proof audit

The dyadic code and carry identity are classical (Terras, Bernstein and Lagarias). See [the paired-window audit](Paired-windows.md) for the two-term inequality, and [§19](Window-prime-cancellation.md) for the related pair-conditioning method of Tao. No priority claim.

**Starting position.** For a word with carry $C$ and $s$ ones there is one residue $r=-QC/3^s\bmod 2^n$. At prescribed start residue $a\bmod M$, the test on $z=(r-a)/M\bmod 2^n$ detects a short interval of width $O(2^J/M)$ for the quotient. A nonnegative Fejér majorant has coefficients $O(2^{-d}/M)$. Fixing the endpoint also fixes $C\bmod M$ at a prescribed count and costs another factor $1/M$ before summing the frequencies. The real problem is bounding this sum.

**Separation.** Changing a mixed pair from 10 to 01 with earlier count $S_j$ changes the carry by $2^j3^{s-S_j-1}$. The joint phase $h_j$ is predictable when reading forward, with the desired $s$ held fixed as a parameter. At a pair of count $b_j$ the digit $4h_j-3^{b_j}h_{j+2}$ is an integer from $-6$ to 6. Equal digits throughout a block force $3^B$ to divide the difference $t$ of the initial centered numerators at common denominator $M2^{n-j}$, where $B$ counts odd steps on the transitions. This excludes different odd-modulus frequencies at the same dyadic frequency once $3^B>M$.

For differing dyadic frequencies write $U=M3^{S_j+1}t$ and $V=-QM\Delta k-U$. Use only $n-j\ge 2d$ and $B\ge .68d$. Then $2^{n-j}\mid V$, $U,V,U+V$ are all nonzero, and $W=\max(|U|,|V|)\le2^{4n}$ for large $J$. Rechecked [Evertse 1984, Theorem 2, (13)–(14), printed p. 228](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf), taking $K=\mathbb Q$, two integer coordinates, places $\infty,2,3$, distinguished subset $\{\infty\}$. No coprimality of $U,V$ is required. With $R$ removing factors 2 and 3,

$$c W^{-10^{-6}}\le R(U)R(V)|U+V|/W\le2QM^4 2^d 3^{-B}.$$

The right side decays faster than the lower bound. The external constant is ineffective. A purely finite injectivity assertion would fail. Already at length six and $Q=M=1$ a two-pair path of counts 1,1 has the same zero digit at frequencies $-1,0$, with $U=63,V=-64$. The experiment intentionally allows short blocks.

**Probability cost.** Work with independent Bernoulli-$p$ bits as a counting weight. The mixed-pair orders are fair after fixing their counts. Their squared cosine loss has a conditional exponential bound against clipped phase energy. The local charge for a nonzero digit is at most $52\rho_j^2+117\rho_{j+2}^2$ with $\rho=\min(1/4,|h|)$. Thus the total charge is at most 169 per unit of energy, including overlaps. Split at the position of the middle one, sum over cut times and leave that last prescribed bit unpaired. This ensures enough ones in each part. After the squared-norm bound, freeze the count path and partition it into 350 disjoint blocks per part by odd count. Hölder and injectivity sum the digit costs. Cauchy–Schwarz then combines the two parts. Choosing the blocks before the conditional expectation or pairing through the prescribed last bit would require additional justification.

**From seed counts to all visits.** On paths staying above a high floor, the product of affine corrections gives the count threshold needed for converting weighted mass to cardinality. Every other path passes through a smaller box at a time indexed by one of $n+1$ choices. Reapply the estimate there, allowing an initially low start and charging this time choice each time. After 64 iterations the earlier elementary auxiliary bound has enough slack. The factor $O(J^{64})$ and the cost of switching to the visit clock are absorbed asymptotically. Distinct states on an eventually periodic orbit can be compared at a fixed positive lag by splitting the transient and periodic parts and paying for the final $n$ transient positions.

**The interval limit.** Relax the prefix test in a central interval of length $\delta n$. Outer survival bounds and two binomial atom bounds give relative error $O(\sqrt\delta+n^{-1/2})$. Given the exterior the remaining count is fixed. Apply the digit separation against frequency zero in any fixed number of subintervals, then let that number grow and finally let $\delta$ decrease. This order of limits is essential.

## 3. Exact checks and counterexamples

For the [seed census](../experiments/seed_endpoint.py) with its [C++ enumerator](../experiments/seed_endpoint.cpp) and [output](../experiments/seed_endpoint_results.json), choose $(n,s)=(22k,14k)$ for $2\le k\le7$. Then $s=\lceil pn\rceil$ and $385=5\cdot7\cdot11$ divides $3^s-2^n$ because it already divides $3^{14}-2^{22}$. Thus $x_n=x_0\bmod385$ is exactly zero carry, fixed before enumeration. The test also requires every prefix multiplier at least one. These are all candidate starts in the interval, not samples from a single orbit. The finite-size experiment is outside the tiny modulus range of the asymptotic bound.

| Steps | Odd steps | Qualifying starts below $2^{32}$ | Endpoint agreements | Agreements divided by count/385 |
|---:|---:|---:|---:|---:|
|44|28|3,127,307|8,018|0.9871|
|66|42|801,253|2,109|1.0134|
|88|56|377,858|1,001|1.0199|
|110|70|130,659|355|1.0460|
|132|84|46,784|128|1.0534|
|154|98|19,341|46|0.9157|

There are both excesses and deficits. All 385 differences occur at each of these horizons. Agreement alone cannot exclude these growing clocks. The table does not measure convergence to an integer cycle, and the six rows are dependent.

The first 20 steps leave 27,328 residue classes. The program uses $T^{20}(r+2^{20}t)=T^{20}(r)+3^{S_{20}}t$ to continue all 111,935,488 candidate lifts. Even starts fail at the first step. The initial stage fits unsigned 64 bits including the lifts since $(x_i+1)\le (3/2)^i(x_0+1)$, and the remaining stage stops once the count exceeds 98. Even with the last odd update, $(x+1)\le 2^{32}(3/2)^{99}$ thereafter, well inside 128 bits. The direct Python loop over all starts below $2^{20}$ agreed for every bin. A second full run built with undefined-behavior sanitization matched the original output.

[Mixed digit checks](../experiments/mixed_digits.py) · [output](../experiments/mixed_digits_results.json). Checked 12,291 swap identities and 615,888 transitions across 42,336 frequency paths in 1,134 blocks. There were 178 collisions against the first frequency in a digit class. Checked the divisibility and two-term upper bound in every collision. The lower bound is external. Exponent comparisons use integers, fractions and positive series truncations, including the repeated splitting and the $13/20$ density exponent. The numerical experiment does not establish any threshold for asymptotic injection.

[Joint law census](../experiments/joint_seed_law.py) · [output](../experiments/joint_seed_law_results.json). Enumerated 2,609,146 surviving word instances at both neighboring critical counts and additional $Q=3,5$ tests, with 2,972 direct orbit replays. At length 28, modulus 5 and eight height bins, all 200 joint bins occurred at each count. Exact total variation from the uniform joint law was below 0.00461 at count 17 and 0.00845 at count 18. An initial assertion that the endpoint is always a unit at 3 failed for $Q=3$. After the last odd step its divisibility by 3 is exactly that of $Q$, unchanged by subsequent halvings. Corrected and reran. At the ceiling count the initial bit is forced odd, another reason the coprimality condition matters.

### Reproduction

Run from the repository root. Assertions must be enabled.

~~~sh
g++ -O3 -std=c++17 -Wall -Wextra experiments/seed_endpoint.cpp -o /tmp/seed_endpoint
python3 -B experiments/seed_endpoint.py /tmp/seed_endpoint 32 > /tmp/seed_endpoint.json
diff -u experiments/seed_endpoint_results.json /tmp/seed_endpoint.json
for t in mixed_digits joint_seed_law
do
    python3 -B "experiments/$t.py" > "/tmp/$t.json" || exit 1
    diff -u "experiments/$t"_results.json "/tmp/$t.json" || exit 1
done
cd lean
lake build
lake env lean Audit.lean
lake env leanchecker -v ColoredCarry
~~~

[MixedDigits.lean](../lean/ColoredCarry/MixedDigits.lean) proves the scaled forward telescope, recovery of a power of three, clipped energy bound and its sum over adjacent transitions. Local build, audit and kernel replay on 32 modules passed. The [GitHub log at 84246a7](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49538638654/job/152521575772) reports 1,063 build jobs and 1,005 declarations within the standard allowlist. Neither the exponential sum argument nor the asymptotic bounds are Lean-verified.

## 4. What is missing?

The modulus budget is very small and the lag is specific. A possible next test is to force several endpoint relations at that lag through a single independent constraint, for instance a restriction on allowable endpoint differences coming from a prescribed return. Take the union of the permitted residue pairs before using the bound. The diagonal represents a real restriction only when the path is known to have congruent endpoints. Multiplying marginal costs at overlapping lags is unjustified. Also investigate whether the digit argument can cover a substantially larger fraction beyond the coding length, or provide an effective separation replacement for Evertse. These results leave open both divergence and nontrivial primitive positive cycles.
