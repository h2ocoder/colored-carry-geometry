# Finite complementary height budgets and full-modulus subgroup capacity

December 14, 2026. Elementary paper proofs and executed exact finite checks. This iteration targets finite obstructions to rational parity complements and a new independent necessary group-order condition on primitive positive cycles. It does not prove existence or nonexistence of a rational complement in general, and does not solve either scalar problem.

## 1. Finite distinctness transfer

Write T_q(a)=a/2 for even a and (3a+q)/2 for odd a, with positive odd q. Thus the numerator of a fixed-denominator rational trajectory is a_i=T_q^i(a_0), representing a_i/q even if reduction of the denominator occurs. Let x_i=T_1^i(x_0) with x_0 a positive integer. Assume the first N states x_0,...,x_(N-1) are distinct, and put

    W_N = max_(i<N) x_i - min_(i<N) x_i,
    b_N = least positive integer b with 2^b > W_N.

Assume complementary parity for i=0,...,L-1, with L>=N-1+b_N. This includes L>=N. Then the first N fixed-denominator companion numerators a_i are also distinct.

Indeed if a_i=a_j for i<j<N, their entire forward parity sequences agree. By the observed complementary prefix, the parity sequences of x_i and x_j agree for at least L-j>=b_N digits. Finite parity coding (already verified in scalar_parity_prefix_dvd) gives 2^b_N | x_i-x_j. But 0<|x_i-x_j|<=W_N<2^b_N, contradiction.

An alternative sufficient suffix bound, not requiring the actual observed width, is L>=2N+b, where b=ceil(log_2 x_0). For positive integers T_1(x)<=2x, so x_i<=2^i*x_0, which bounds W_N by 2^(N-1+b). The observed-width version is usually much better. No distinctness assumption on states after the first N is needed.

The extra suffix matters: for x_0=2^m-1 the first m original states are odd and distinct, since x_i+1=3^i*2^(m-i). The companion a_0=0,q=1 has constant even parity and repeats throughout those m matching digits. So agreement of only N digits does NOT transfer distinctness. Likewise dropping original distinctness is invalid, as the trivial cycle and its companion show.

## 2. A finite integer height budget

For fixed odd q>0 define

    H_q(a) = min{h in N: |a|<=2^h*q}.

This is a nonnegative integer, including H_q(0)=0. At an even step, H_q(a/2)=max(0,H_q(a)-1) exactly. At an odd step,

    |(3a+q)/2| <= (3|a|+q)/2 <= 2 max(q,|a|),

so H_q(T_q(a))<=H_q(a)+1. These facts hold for signed numerators.

Let s count the odd original states among the first N. Complementarity gives s even companion steps and N-s odd companion steps. Write E_small for the number of even companion states in [-q,q] during these N steps, and E_large=s-E_small. Summing the local height increments and using H_q(a_N)>=0 gives

    E_large <= N-s + H_q(a_0),
    2s-N <= H_q(a_0)+E_small.                           (1)

Under the sufficient suffix condition in section 1, the first N companion states are distinct. There are exactly q even integers in [-q,q], since q is odd. Thus E_small<=q.

More sharply, suppose gcd(a_0,q)=1, choose d|q with gcd(d,6)=1, and let G_d=<2,3> in the units modulo d, g=|G_d|. For d=1 use the single residue class and g=1. All a_i remain in the coset a_0 G_d: mod d, numerator updates multiply by 2^(-1) or 3*2^(-1). The q even integers in [-q,q] form a complete residue system modulo q (two is invertible), and each residue modulo d occurs exactly q/d times. Consequently

    C = (q/d)g,
    2s-N <= H_q(a_0)+C.                                 (2)

One may always use C=q without a reduced-denominator or subgroup hypothesis. This is an exact necessary finite prefix inequality, uniform in all candidates meeting the stated height and denominator bounds. It does not require simulating each candidate.

If q=3^e*r is reduced, gcd(r,6)=1, take d=r to get C=3^e*|G_r|. Alternatively, suppose tau is the index just after the e-th original even step (tau=0 if e=0). By the previously proved denominator clock the reduced denominator of any matching companion at tau is r; its normalized height is at most H_q(a_0)+e, since exactly e odd companion steps have occurred and even steps do not increase height. Apply (2) to any distinct original segment of N states starting at tau, with s_tau odd and a sufficient complementary suffix:

    |G_r| >= 2s_tau-N-H_q(a_0)-e.                        (3)

Thus a bound on the initial three-primary exponent and height makes the invariant denominator component susceptible to finite exclusion. Without a bound on those initial quantities, no unconditional finite exclusion of all prime-to-three parts follows.

## 3. Uniform exclusion using only the original seed and length

Distinctness of the positive integer original states provides a second ingredient. Sort the s distinct odd original states as u_1<...<u_s; u_i>=2i-1. Telescoping the original trajectory ratios gives

    2^N <= x_0 product_(i=1)^s (3+1/u_i),

because x_N>=1. For i>=1,

    ((3(2i-1)+1)/(3(2i-1)))^2 <= (i+1)/i.

Indeed writing i=j+1, the cross-multiplied right side minus left side is 24j^2+17j+2>=0. Therefore the squared factors telescope after removing 3^2, giving the exact bound

    2^(2N) <= x_0^2 * 3^(2s) * (s+1).                    (4)

This uses distinct integer odd states; it is not asserted for distinct arbitrary rationals with arbitrarily small gaps.

If H_q(a_0)<=H and C<=Q, then (2) implies

    s <= S = min(N, floor((N+Q+H)/2)).

Since the right side of (4) increases with s, a single exact integer comparison

    2^(2N) > x_0^2 * 3^(2S) * (S+1)                     (5)

excludes every such rational candidate, provided the original distinct prefix and sufficient suffix conditions hold. In particular this is uniform for all odd reduced q<=Q and |a_0/q|<=2^H. If actual parity counts are available, (2) is sharper; (5) needs only the seed, distinctness length and height bounds.

An explicit growth form follows from the exact inequality 3^17<2^27. Let b=ceil(log_2 x_0), c=ceil(log_2(N+1)). Raise (4) to the 17th power, bound x_0<=2^b and s+1<=2^c, and use 2s<=N+H_q(a_0)+C. Then

    34N <= 34b + 54s + 17c,
    7N <= 34b + 17c + 27(H_q(a_0)+C).                   (6)

Thus, with C fixed, a matching candidate must have a dyadic real height growing at least linearly in N up to logarithmic and seed-dependent terms. Equivalently its real magnitude must become exponentially large once the right-hand lower bound on H_q(a_0) is positive. This is a quantitative finite consequence of the classical divergence/autoconjugacy obstruction, not proof of irrationality from a finite prefix. In particular the full denominator and real height are already known to be unbounded even in the trivial basin, and actual rational companions of long transients need not have small q or small h.

Example: for x_0=837799, the first 320 states are distinct, with min=23, max=1487492288 and 193 odd states. Thus b_N=31, and 350 observed parity digits suffice. Inequality (2) requires H_q(a_0)+C>=66. All odd q<=65 with |a_0/q|<=1 are excluded. We independently checked the least-absolute numerator residue for each of the 33 denominators using the affine parity formula. This does NOT prove the orbit divergent (in fact no divergence claim is made for this seed). It excludes a bounded candidate class.

For the seed 27, comparison (5) with Q=1,H=0 holds at N=34, and L=73 is sufficient by the general suffix bound; the actual width can reduce this. For Q=101,H=10 it first holds at N=464, conditional on such a distinct prefix. The latter is NOT a claim that the orbit has 464 distinct states.

## 4. A full-modulus multiplicative-group order obstruction for cycles

Let a positive primitive-period rational T cycle have k shortened steps, t odd states, and common reduced denominator r coprime to six. Let G_r=<2,3> in the units modulo r, g=|G_r|. The numerators lie in a single coset C_0. Sum the same height increments around the cycle. Since the initial and final heights agree, at most t even steps can occur with numerator a>r. Hence at least k-2t distinct even numerator states lie in (0,r]. Each such numerator represents a distinct unit residue in C_0, so, writing C_+=#{a in 1..r: a even and a mod r in C_0},

    k-2t <= C_+ <= g.                                    (7)

For r>1, if -1 is in G_r, the involution a -> r-a pairs the coset's representatives in 1..r-1 into opposite-parity pairs. It has no fixed points (r odd, representatives units). Therefore C_+=g/2 and

    g >= 2(k-2t).                                       (8)

For r=1 a positive even numerator <=1 cannot occur, and k>2t is impossible.

These bounds are independent of the earlier asymptotic rank certificates: they apply at EVERY period and take d=r itself, even when r grows with k. They may be useful when the full modulus has small multiplicative group despite a large denominator. They do not force any particular prime divisor or upper bound on r.

For a hypothetical nontrivial positive integer scalar cycle, the earlier established frequency bound gives 10000t<3693k for its companion. Thus g>2614k/10000, or twice this when -1 belongs to G_r. Importing the same external premise 53k>11550000000000 used in Companion-period-bound.md, we obtain the conditional necessary order bounds

    |G_r| > 56965471698,
    |G_r| > 113930943396 if -1 belongs to G_r.

These are lower bounds on the FULL multiplicative subgroup order, not a new general denominator lower bound improving the 272.4-billion result. The external cycle-length and convergence computations were not independently reproduced.

## 5. Reproducibility and verification status

Run from repository root:

    node experiments/finite_companion_height.js
    node experiments/full_modulus_capacity.js

Both functions were actually executed in the JavaScript tool runtime, using exact BigInt for the integer calculations. The first attempt at the first experiment stopped at a Number/BigInt multiplication error; corrected before the successful rerun. The committed scripts are the executed functions' source, and the results JSON is the exact returned output.

First experiment: 12816 local height checks, 10000 rank-factor comparisons, 8283 coset-box counts; 807 positive seeds with capped distinct-prefix length 320. For each observed sufficient prefix, 16 odd denominators up to 31 and three signed residue representatives were reconstructed (reducing when needed), giving 38736 exact rational candidate checks, 2013264 finite denominator-clock steps, and 26407 instances where the coset box is smaller than q. There were 849 seed/denominator cases excluded by (5) for real magnitude <=1; direct residues confirmed each. 19 reconstructed candidates reached the aligned trivial companion cycle within the observed prefix. Explicit short-padding counterexamples at m=2,8,32,128 and the repeated trivial pair passed. All assertions in the corrected run passed.

Second experiment: the 837799 example independently verified 320 distinct states and 33 bounded-denominator exclusions. A separate scan of 12723 eligible seeds a<=r for positive r<=500 coprime to six encountered 481 distinct primitive cycles; no scan seed capped at 3000 steps. Of these, 225 had k>2t and 150 of those satisfied -1 in G_r; all subgroup and parity-box checks passed, including 18736 cycle state checks. Longest encountered low-density period 200. This is NOT a complete enumeration of every generalized cycle for r<=500. The smallest observed g/(k-2t) was 4 (r=5, k=3, t=1). The numerical inequalities (7)-(8) are proved, not inferred from sampling.

Actual CI run 49285052932 at 95120f0, job 151637427249, was reread: 8969 successful jobs, 303 audited declarations, standard axiom allowlist. This iteration adds a candidate Lean module FiniteHeight.lean formalizing the small-difference parity implication, the finite-window repeat transfer, the abstract height-budget summation and the elementary rank-factor inequality. It does NOT formalize the actual height definition/local inequalities, the distinct odd-rank product, or the subgroup count. Check new CI before claiming kernel verification. Local lean/lake absent; pdflatex is installed but git ls-remote failed to resolve github.com, so manuscript not compiled.

Prior art: Monks and Yazinski, The autoconjugacy of the 3x+1 function (Discrete Math. 275 (2004), 219-236, DOI 10.1016/S0012-365X(03)00125-0), establishes the rationality/divergence equivalence and self-conjugate cycle restrictions; Bernstein-Lagarias, The 3x+1 conjugacy map (1996), establishes parity conjugacy; Lagarias 1990 discusses primitive rational cycles. The finite-prefix height budget and full-modulus group-order application have not been independently reviewed for novelty. No claim of novelty or priority.

Next: seek an independent upper bound on the invariant prime-to-three part or on |G_r| imposed by full original integrality, and formalize the Collatz-specific local height and rank-product bridge. Neither scalar divergence nor primitive positive cycles is resolved. Main remains unchanged.
