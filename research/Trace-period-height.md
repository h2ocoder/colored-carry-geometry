# Shifted ratio and a square-root bound on proper trace periods

15 December 2026. This strengthens [Trace-period-lattice](Trace-period-lattice.md) by linking its conflict-gap estimate to the minimum of the *same* orbit. No independence, averaging or tensor approximation is needed. It does not settle either scalar problem.

## 1. Finite directed mismatch charge

For positive numerator orbits with the same positive odd denominator parameter q, use
\[
 z_i=2x_i+q,\qquad w_i=2y_i+q,\qquad
 2z_{i+1}=3^{a_i}z_i+q,\quad 2w_{i+1}=3^{b_i}w_i+q,
\]
where a and b are the parity bits. The common positive additive term gives
\[
 \max(1,w_{i+1}/z_{i+1})
 \le 3^{[a_i=0,b_i=1]}\max(1,w_i/z_i).
\]
For a direct proof, if w_i/z_i <= K with K >= 1, then
3^{b_i}w_i+q <= 3^{[a_i=0,b_i=1]} K(3^{a_i}z_i+q).
Consequently, if u counts directed 0-to-1 mismatches through N steps,
\[
 w_N/z_N\le 3^u\max(1,w_0/z_0). \tag{1}
\]
The reverse inequality for z_N/w_N uses the opposite mismatch count. No intermediate height cap is needed. Unlike the unshifted ratio estimate, (1) contains no accumulated correction factor. The finite affine propagation and anchor inequality have a candidate Lean module [TraceRatio](../lean/ColoredCarry/TraceRatio.lean); consult actual CI for verification status.

## 2. Primitive cycles

Let a primitive positive numerator cycle of length n>1 be reduced, with denominator q coprime to six, minimum L, and parity word a. Use the previous note's definitions
\[
 G(d)=\gcd_i(x_{i+d}-x_i)_{(6')},\qquad
 r_d=\#\{i:a_i\ne a_{i+d}\}
\]
for a nonidentity cyclic shift d. All indices are cyclic. The states are distinct, so G(d)>0. The shift has r_d>0 conflicts and exactly r_d/2 of each orientation.

At the minimum phase j, x_{j+d} >= L+G(d). The product of shifted ratios over a period is one, so some phase has ratio at most one. Start there and apply (1) forward to j, paying at most the r_d/2 directed conflicts of one turn. This proves
\[
 2G(d)\le (2L+q)(3^{r_d/2}-1). \tag{2}
\]
The shortest cyclic gap between conflicts has length at most floor(n/r_d); the positive shifted carry between its two blind states is a nonzero multiple of G(d). This is the earlier note's exact bound
\[
 G(d)\le 3^{\lfloor n/r_d\rfloor}-2^{\lfloor n/r_d\rfloor}. \tag{3}
\]
Its cancellation of q is justified: at any conflict G(d) divides 2x_i+q, and gcd(x_i,q)=1, so gcd(G(d),q)=1.

Write A=log_3(L+q/2), t=log_3 G(d). For t>0, (2) gives t<A+r_d/2 and (3) gives t<n/r_d. For t>A, multiplication yields t(t-A)<n/2; for t<=A the following is immediate:
\[
 \boxed{t<\frac{A+\sqrt{A^2+2n}}{2}.} \tag{4}
\]
It holds also at t=0. A simpler exact integer version is 2G(d)<(2L+q)3^h for h=ceil(sqrt(n/2)): split according to r_d/2<=h or n/r_d<h. The square-root estimate improves the earlier general n/log n exponent by using the modulus in the very same shift's ratio lower bound. There is no separate probabilistic cost.

For hypothetical positive integer cycles q=1, the published Lagarias two-log bound gives L<=400 n^{14.3}, as proved in [Trace-period-lattice](Trace-period-lattice.md). Thus uniformly in every proper shift,
\[
 \log_3 G(d)<\sqrt{n/2}+O(\log n).
\]
In particular every modulus coprime to six with a proper residue-trace period has this bound, even if composite. Let
\[
 B=\operatorname{lcm}_{p\mid n,\ p\text{ prime}}G(n/p).
\]
Using the period lattice and the elementary factorial bound on the number of distinct prime divisors of n,
\[
 \log_2 B\le\omega(n)\log_2(3)\left(\sqrt{n/2}+O(\log n)\right)
 =O\left(\frac{\sqrt n\log n}{\log\log n}\right). \tag{5}
\]
For D=2^n-3^s>0 let F be the product of its full prime-power components having full residue-trace period. As before F>=D/B, and the two-log bound gives log_2 D>=n-O(log n). Therefore
\[
 \boxed{\log_2 F\ge n-O\left(\frac{\sqrt n\log n}{\log\log n}\right).} \tag{6}
\]
This improves the previous error O(n/log log n). It concerns full prime powers, not the radical, and full traces, not injectivity of each instantaneous residue. All full-period components still might coexist with integer closure. No contradiction to a hypothetical integer cycle follows.

## 3. Open comparisons on one path

Take ordinary integer trajectories x_i,y_i (in particular y_i=x_{i+d}) with a common residue trace modulo m coprime to six through N steps, including both endpoints. Suppose y_0<=x_0 but y_N>x_N. Let u count directed 0-to-1 conflicts and r count all conflicts before N. By (1),
\[
 2m\le (2x_N+1)(3^u-1).
\]
In particular u>=1. If r>=2, the shortest gap between two conflicts has length at most floor((N-1)/(r-1)). Both are blind, so the same positive carry bound yields m<3^{N/(r-1)}. Put A=log_3(x_N+1/2), t=log_3 m. If t>A+1 then u>=2 and
t(t-A-1)<N, using r>=u. Otherwise the bound below is immediate:
\[
 \log_3 m<\frac{A+1+\sqrt{(A+1)^2+4N}}2. \tag{7}
\]
Thus a modular trace cannot agree across an order reversal at a low endpoint with a modulus exponentially large in N. Neither an intermediate height cap nor distinctness across the whole pair of paths is used; the strict endpoint inequality rules out merger by determinism. The condition on initial order and terminal reversal is essential for this argument. A divergent path can have no such reversal at a selected lag, and no forced reversal with a polynomially low endpoint is known here.

## 4. Rational controls and exact experiment

For every odd d>=3, take the primitive word consisting of one odd bit at index d and 2d-1 zeros. The reduced denominator is q=2^{2d}-3 and the numerator states are exactly the powers of two from 1 to 2^{2d-1}, cyclically descending except for the odd step. At lag d the prime-to-six common content is 2^d-1: every difference is a multiple of it, and at the minimum the difference equals it. There are only two conflicts. Hence no uniform subexponential bound follows from small numerator minimum without controlling q. Even imposing bounded closing logarithmic gap does not salvage that shortcut in the finite test: at n=1026, s=647, word 0U1U with U=1^{323}0^{189}, q has 1025 bits, minimum has 1027 bits, G(513) has 513 bits, and r=2, with 1<2^n/3^s<9. The actual height/denominator term in (4) is indispensable.

Run [trace_period_height.py](../experiments/trace_period_height.py) under Python 3.9+ with assertions enabled; compare [recorded JSON](../experiments/trace_period_height_results.json). Executed locally using exact integers: 2,247 primitive positive rational-cycle instances (one integral, the trivial cycle), 37,120 lag checks, 236 nontrivial contents, 36,568 strict improvements over the old unshifted ratio upper bound; zero instances where the uniform integer version with h improves the actual conflict-gap carry bound, as expected for these small or large-denominator controls. On ordinary paths from 500 small seeds and 40 deterministic 100-bit lifts, 1,749,694 directional ratio checks, 116,883 reversal checks, including 997 with nontrivial common modulus. These overlap; they are algebra tests, not asymptotic evidence or a divergence search. All assertions passed. The exact large-denominator examples specifically test the failure of the height-independent strengthening.

Prior work: Böhm–Sontacchi and Lagarias, [The set of rational cycles for the 3x+1 problem (1990)](https://doi.org/10.4064/aa-56-1-33-53), for the rational word correspondence; Lagarias, [Ternary expansions of powers of 2 (2009)](https://doi.org/10.1112/jlms/jdn080), Lemma 2.2(i), for the two-log input already used in the predecessor note. The shifted-coordinate identity and conflict-gap bound are already on the branch. Novelty of the new combination is not established. The analytic square-root and pooled estimates are paper proofs, not kernel-verified. Next look for a closing-carry restriction involving the now almost entirely full-period factors, or a forced order reversal near future minima for open paths. Do not assume that small trace-period content implies a small tensor cost.
