# The scalar companion denominator clock

December 2026. Paper proof and executed exact finite checks. New Lean modules target the local arithmetic and integral pair classification; the global rational-denominator theorem is not yet kernel-verified. No claim of solving Collatz or establishing novelty.

Let T be the shortened Collatz map, and Omega the classical parity-complement autoconjugacy on Z_2 (Monks–Yazinski, Discrete Mathematics 275 (2004), 219–236, doi:10.1016/S0012-365X(03)00125-0; Edgington, arXiv:1206.0553). For a positive integer n, write x_i=T^i(n), y_i=Omega(x_i)=T^i(Omega(n)). The two trajectories have opposite parity. Rationality of the companion is equivalent to eventual periodicity of the original integer orbit, as established in the classical literature and recovered by our complementary product argument plus scalar parity injectivity.

## 1. Exact prime-factor clock

Suppose y_i=a/q is reduced with q=3^e*r>0, gcd(r,6)=1. If y_i is even, its next reduced denominator remains q, since a is even and q odd. If y_i is odd, its new numerator before reduction is N=(3a+q)/2. For each prime p dividing r, 2N=3a+q is nonzero modulo p, since p is neither 2 nor 3 and a is a unit modulo p. Thus no factor of r cancels. If e>=2, N=3(a+q/3)/2 has exactly one factor of 3 because a+q/3 is a unit modulo 3. If e=1, at least one factor cancels, and the denominator has only one. If e=0, no factor of 3 can be introduced into the denominator.

Consequently the reduced denominator of y_i is 3^max(0,e_0-E_i)*r_0, where E_i counts even steps of the ORIGINAL x orbit at indices 0 through i-1. The prime-to-three part r_0 is constant. This is an exact arithmetic clock dual to the transverse valuation clocks in the colored system.

For a positive integer with rational companion, infinitely many original steps are even: otherwise its tail would have all-odd parity and hence equal the unique all-odd 2-adic state -1, impossible for a positive orbit. Therefore the clock eventually exhausts all powers of 3. If r_0=1, the companion is then integral and the integral-pair classification forces the original to be 1 or 2 (the other special pairs are nonpositive). Conversely, if n reaches 1 or 2, its companion reaches 2 or 1, so r_0=1.

Thus the following are equivalent for positive n:
- n reaches the trivial cycle {1,2};
- Omega(n) is rational with reduced denominator a power of 3 (including 1).

For rational companions with r_0>1, product descent and parity injectivity imply eventual periodicity, but the original must reach a nontrivial positive cycle. Conditional on the external bounds already recorded in Companion-period-bound.md, its invariant r_0 must exceed 245 billion. If Omega(n) is irrational, the original cannot be eventually periodic (the inverse branches of an eventually periodic rational parity word are rational). These conditions separate divergence and nontrivial cycles; they do not establish absence of either.

## 2. Exact clock at first entry, sign gap and lower bound

If n is in the trivial basin, let tau be the first index with x_tau in {1,2}, and E the number of even x_i for i<tau. If tau=0 then the reduced companion denominator is 1. Otherwise n>2, x_tau=2, and x_(tau-1)=4: 1 is the only odd predecessor of 2 and is already in the cycle, and 1 has no positive odd predecessor. The final companion y_tau=1 pulls back by the odd inverse to (2*1-1)/3=1/3 at x_(tau-1)=4. In the backwards recursion from a/q with q a positive power of 3 and a coprime to 3, an even inverse 2a/q keeps q, and an odd inverse (2a-q)/(3q) multiplies q by 3 because its numerator is a unit modulo 3. All earlier inverse steps thus give exactly

    denominator(Omega(n)) = 3^E.

No cancellation is possible before first entry. It follows that for n>=2 in the trivial basin, n<=2^(E+1): odd original steps increase positive values and even steps divide by two, so x_tau>=n/2^E, while x_tau<=2. In particular the companion denominator is at least (n/2)^(log_2 3).

For n outside {1,2,4} in this basin, the last three original states before/at first entry are 8,4,2. The only possible predecessor of 4 is 8 (the formal odd predecessor 7/3 is not integral). The companion at 8 is -1/9, and both rational inverse branches 2y and (2y-1)/3 preserve the interval (-infinity,-1/9]; each actually sends its endpoint strictly below -1/9. Hence Omega(n)<=-1/9, with equality only at n=8; the only positive companion values in the trivial basin are Omega(1)=2, Omega(2)=1 and Omega(4)=1/3.

An exact family shows why a uniform denominator bound cannot hold even on the verified basin:

    Omega(2^m) = 2^m/3^(m-1) - 1, m>=1.

It follows by the inverse odd branch starting from Omega(2)=1. The denominator is exactly 3^(m-1), so it is unbounded and grows like n^(log_2 3). In particular a bound denominator <= C*n^alpha with fixed alpha < log_2 3 cannot hold for all convergent positive integers. This refutes a possible naive height strategy; it does not exclude a bound on the invariant prime-to-three part, which is identically 1 on the known basin.

## 3. Executed checks

Run:

    python experiments/companion_denominator_clock.py --limit 10000 --budget 2000

Actual local execution with exact Python Fraction and integer arithmetic checked 10,000 positive seeds reaching {1,2}, 557,645 backwards transitions, 16,445 general reduced rational one-step clock cases (odd q<=201, |a|<=100), and 500 power-of-two examples. Zero unresolved seeds and zero failed assertions. Only 1,2,4 had positive companions. The largest E in this finite sample was 68 (seed 6171). A capped orbit would be recorded as unresolved rather than silently accepted. This is a finite check of the identities, not a proof of global convergence.

## 4. Scope and next question

The prime-to-three part, not the full denominator, is the natural height variable for separating a possible nontrivial positive basin from the ordinary basin. The criterion r_0=1 is a reformulation of convergence and cannot itself prove it. A genuine next step would need to establish an upper bound on r_0 conditional on rationality, or rationality plus r_0=1 for a new infinite class of integer seeds not already known to converge. The literature search found the classical parity-autoconjugacy and generalized rational cycle results; novelty of the specific clock and sign gap has not been established.

Lean candidate files IntegralComplement.lean and DenominatorClock.lean isolate the already-proved integral-pair result and local inverse arithmetic. See current STATUS.md and actual CI logs for their verification status; no global rational-denominator theorem has been formalized.
