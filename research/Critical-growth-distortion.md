# Real growth distortion and scarcity of near-critical scalar prefixes

December 14, 2026. Paper proofs and executed finite arithmetic checks. This strengthens the critical-fiber result from a lower-dimension obstruction to a quantitative necessary condition on the real growth of distinct rational lattice trajectories, and a stronger logarithmic restriction on positive integer scalar trajectories. Neither open scalar problem is solved.

## 1. Sublinear distortion of actual real growth in a distinct rational lattice orbit

Write the fixed-denominator Eisenstein trajectory as z_i=(a_i+b_i*omega)/q, with positive odd q and integer coordinates. Put R_i=max(|a_i|,|b_i|), and let s_N be the number of nonzero colors among the first N branches. Assume the N input states z_0,...,z_(N-1) are distinct and all N+1 states are nonzero. Put M_N=3^s_N/2^N.

At an even branch 2R_(i+1)=R_i exactly. At a nonzero branch, because the correction has coordinate max norm 1, the triangle and reverse triangle inequalities give

    3R_i-q <= 2R_(i+1) <= 3R_i+q.

For R_i>=q, set e=q/(3R_i)<=1/3. The absolute logarithmic discrepancy from the homogeneous multiplier is at most

    max(log(1+e),-log(1-e)) <= e/(1-e) <= q/(2R_i).

For 1<=R_i<q, the output radius is an integer at least 1, so the odd-step multiplicative correction 2R_(i+1)/(3R_i) lies between 2/(3q) and 1+q/3. Its absolute log is at most log(3q). There are at most (2q-1)^2-1 distinct nonzero integer pairs with radius <q. Write B for the actual number of such inputs.

To bound the remaining reciprocal radii, sort all input radii r_1<=...<=r_N. The number of nonzero integer pairs of radius <=r is (2r+1)^2-1=4r^2+4r<=8r^2 for integer r>=1. Thus r_j>=sqrt(j/8). Since sum_(j=1)^N j^(-1/2)<=2 sqrt(N),

    sum_i 1/R_i <= 4 sqrt(2N).

Telescoping the local logarithmic discrepancies gives the finite theorem (natural logarithms)

    | log(R_N/R_0) - log M_N | <= 2 sqrt(2) q sqrt(N) + B log(3q).   (1)

In particular B can be replaced by the fixed bound (2q-1)^2-1. An exact integer-testable, slightly weaker form is obtained using log 2>=1/2:

    H=6q ceil(sqrt(N)) + B ceil(log_2(3q)),
    2^(-H) <= 2^N R_N/(3^s_N R_0) <= 2^H.                          (2)

The bound is for a fixed denominator; it does not apply uniformly when q grows arbitrarily with N. The no-zero and distinct-input hypotheses are essential.

Corollary. If a rational-coordinate lattice orbit is not eventually periodic, every state is distinct, no state is zero (zero is fixed), and R_N tends to infinity by local finiteness. Dividing (1) by N proves the *actual* lower and upper real logarithmic growth rates equal the respective homogeneous rates:

    liminf_N log(||z_N||_infty)/N = (dim_H X_w-1) log 2,
    limsup_N log(||z_N||_infty)/N = (limsup_N (s_N/N) log_2 3 - 1) log 2.

In particular, every supercritical nonperiodic rational trajectory has a positive lower exponential growth rate. A critical nonperiodic trajectory has a subexponential subsequence, but still escapes every fixed real ball. This also supplies a separate proof of the previous subcritical theorem. The result cannot be extended to all periodic orbits: the scalar fixed point -1 has multiplier (3/2)^N while its actual radius is constant. The positive cycle {1,2} has negative homogeneous exponent and zero actual growth exponent.

There is also a simpler qualitative proof for nonperiodic rational orbits: R_i tends to infinity, so the local log discrepancies tend to zero and their Cesaro averages tend to zero. The packing argument adds the explicit finite bound O_q(sqrt(N)). No stochastic assumption is used. The constant is not optimized.

## 2. Positive scalar rank correction: exponent 1/9

Let x_0>0 be an integer, x_i=T^i(x_0) for the shortened scalar map, and assume the first N input states are distinct. Set M_N=3^s_N/2^N. The exact product identity is

    x_N = x_0 M_N product_(odd x_i, i<N) (1+1/(3x_i)).              (3)

After the first odd step every subsequent scalar state is a three-unit: the odd image (3x+1)/2 is nonzero mod 3, and division by two preserves this property. Remove the first odd input, if any, from the product. Sort the remaining distinct odd three-units u_1<...<u_t. They satisfy u_j>=3j-2, since the possible residues mod 6 are 1 and 5. For j>=3,

    (1+1/(3u_j))^9 <= (3u_j+1)/(3u_j-8) <= (j-1)/(j-2).

For the first inequality apply Bernoulli's inequality to (1-1/(3u_j+1))^9>=1-9/(3u_j+1)>0 and invert. For the second, 3u_j-8>=9j-14>=9(j-2). The last rational factors telescope. Bound the removed first odd factor and the first two remaining factors by 4/3 each, even when there are fewer than three factors. Thus, with C=(4/3)^3=64/27,

    x_0 M_N <= x_N <= C x_0 M_N (s_N+1)^(1/9)
                         <= C x_0 M_N (N+1)^(1/9).                 (4)

This is a sharper polynomial bound on the full affine correction than the previously used square-root estimate, not an assumption about parity statistics.

## 3. Critical surplus and scarcity, using distinct *positive integer* states

Assume now x_0,...,x_N are all distinct. The maximum of N+1 distinct positive integers is at least N+1. Applying (4) to each prefix gives

    max_(0<=i<=N) M_i >= (N+1)^(8/9)/(C x_0),                     (5)
    max_(0<=i<=N) (s_i log_2 3 - i)
       >= (8/9) log_2(N+1) - log_2(C x_0).

More generally, for any real threshold A>0, every index i<=N with M_i<=A has x_i<=C x_0 A (N+1)^(1/9). All these x_i are distinct positive integers. Hence

    #{0<=i<=N: M_i<=A} <= floor(C x_0 A (N+1)^(1/9)).              (6)

For any real beta>=0, taking A=(N+1)^beta gives

    #{0<=i<=N: M_i <= (i+1)^beta}
          <= C x_0 (N+1)^(beta+1/9).                              (7)

In particular, on a hypothetical nonperiodic positive integer orbit, for every 0<=beta<8/9, the set of times at which s_i log_2 3-i <= beta log_2(i+1) has asymptotic density zero. The number of indices through N with M_i<=1 is O_x0(N^(1/9)), not merely o(N). Thus a critical-dimension nonperiodic scalar itinerary cannot have globally bounded above discrepancy from critical odd frequency, and must exceed the critical count by a logarithmic amount at density-one times (with any coefficient strictly below 8/(9 log_2 3) when logarithms are base 2).

This is a restriction on the finer discrepancy of a critical itinerary. It does not imply a positive lower exponential growth rate or rule out a critical or supercritical divergent orbit. It uses positivity, integrality and no repeats of the original scalar states; it cannot be inferred for arbitrary 2-adic words or general rational numerators with unbounded denominators.

As a corollary, boundedness above of M_N for all N forces eventual periodicity for a positive integer seed. Conversely a positive periodic tail gives a homogeneous product strictly less than 1 per cycle by (3), hence globally bounded M_N. The qualitative equivalence is not itself a solution: the hard issue is to establish boundedness, or a suitable bound on critical surplus, independently.

## 4. Exact checks and counterexamples

Two standalone Node.js scripts were executed in the JavaScript tool runtime using BigInt for the arithmetic comparisons. Their outputs were recorded without editing.

    node experiments/critical_growth_distortion.js
    node experiments/critical_prefix_scarcity.js

First experiment: 10,000 ninth-power rank-factor checks; 754 positive scalar seeds; 30,062 distinct-prefix comparisons for both (4) and (5); 30,070 checks of the three-unit tail. On 1,740 nonzero signed lattice seeds with fixed denominators 1,3,5,7,11,25, checked 112,748 local norm transitions, 219,029 rank packing inequalities and 9,270 exact dyadic distortion envelopes (2), through up to 512 distinct steps. Twelve trajectories hit zero, 946 hit a repeat, and 782 reached the cap; zero and repeated outputs were excluded from envelope tests. The explicitly divergent all-odd invariant lines a+b=-q were tested with positive a. The 81924 negative-coordinate steps and 3908 small-radius inputs cover the signed and small-radius cases. The examples' field odd_steps_if_no_terminating_repeat includes the attempted final branch if a repeat stopped the scalar scan; it is not used as a verified count for the distinct prefix. The repeated positive trivial cycle violates (5) if distinctness is dropped, and the repeated negative fixed point -1 violates (2) at N=1024. All assertions passed.

Second experiment: 1,204 seeds, 51,382 distinct prefixes, 411,056 exact polynomial-threshold comparisons (beta=b/9 for b=0,...,7), and 359,674 exact fixed-threshold comparisons. The polynomial upper bounds were vacuous on every sampled finite prefix (the seed-dependent constants are large); 3,290 fixed-threshold bounds were nonvacuous. The longest such example was seed 327, N=91, A=1/16, with seven low-multiplier prefixes. The periodic counterexample to (7) passed. This is not a simulation of an unknown divergent positive integer orbit; the asymptotic statement follows from the proof, not from these tests.

## 5. Prior art, formalization and next step

The scalar product identity and the odd-frequency obstruction are classical (Terras, Lagarias, Monks-Yazinski). Related geometric setting: Kionke, *A geometric approach to divergent points of higher dimensional Collatz mappings*, Monatshefte fuer Mathematik 182 (2017), 851-863, https://arxiv.org/abs/1511.05893. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum Math. Pi 10 (2022), e12, https://doi.org/10.1017/fmp.2022.8, treats almost-all behavior rather than the all-distinct deterministic hypothesis here. The literature search was preliminary; neither novelty nor priority of these elementary bounds is established.

CI repair was prioritized. Actual failed run 49290909835, job 151657803276, reported an unknown scalar_parity_prefix_dvd in FiniteHeight.lean. Commit 5affd6e added the direct ParityCoding import. Actual successful run 49292564989, job 151663512452, was inspected: 8970 build jobs and 329 declarations audited under propext, Classical.choice, Quot.sound. The four FiniteHeight theorems pass, including small-difference parity injectivity, finite repeat transfer, abstract height budget and squared rank factor. This new analytic note has NO new Lean declarations and is not kernel-verified. Local lean/lake unavailable; git ls-remote again failed DNS resolution. Manuscript was edited, not compiled.

Next: formalize the ninth-power rank factor and telescoping product and seek a separate original-integrality constraint forcing a positive-density set of low-surplus times, or otherwise contradicting (7). This would require new arithmetic information; typicality of parity or Haar-null arguments cannot supply it. The separate primitive positive cycle problem remains open. No changes to main.
