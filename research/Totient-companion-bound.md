# Divisor-sensitive companion-period bound

December 2026. Paper proof, exact finite checks, and a candidate Lean arithmetic core. No assertion of novelty or solution of the positive Collatz conjecture.

## 1. Statement

Keep the notation of [Companion-period-bound.md](Companion-period-bound.md). Let a primitive positive rational cycle have period k, t odd steps with 0<t<3k/8, and reduced denominator r coprime to six. Its numerator dynamics is T_r. Assume r>=5 and choose any positive divisor d of r. Write

    h = phi(6d) = 2 phi(d),    u = ceil(r phi(d)/(9d)).

Here phi is Euler's totient. Then

    2^(k+8h) < (r+3)^(4h) * 2^(8u),

equivalently k < 8u + 4h log_2(r+3) - 8h.

Every hypothetical nontrivial positive integer cycle has a complementary positive rational cycle to which this applies. This is because the original cycle's minimum exceeds 31, so its odd count exceeds 5k/8 by the previous proof. The companion's primitive period is the same and its reduced denominator is coprime to six. No primality assumption on r.

## 2. Proof

Let a_1<...<a_t be the distinct odd numerators of the companion cycle. Each is coprime to r (the denominator is reduced and constant), and is a unit modulo three (a preceding odd step gives a unit, and subsequent halvings preserve it). Hence gcd(a_i,6d)=1.

Every complete block of 6d consecutive integers contains exactly h numbers coprime to 6d. Therefore

    a_i >= 6d floor((i-1)/h)+1.

For i=h+j, j>=1, this implies h*a_i >= 6d*j: indeed floor((i-1)/h)>= (i-h)/h. Since r*h <= 18d*u, multiplication gives r*j <= 3*a_i*u and consequently

    3+r/a_(h+j) <= 3(1+u/j).

The telescoping multiplier identity is 2^k = product_(i=1)^t (3+r/a_i). If t>=h, bound the first h factors by r+3 and apply the rank inequality to the remaining factors:

    2^k <= (r+3)^h * 3^(t-h) * binom(t-h+u,t-h)
        <= (r+3)^h * 4^(t-h+u).

The last inequality is the single nonnegative term of the binomial expansion of (1+3)^(t-h+u). Raise to the fourth power, use 8t<3k, and rearrange to obtain the claimed strict power inequality. If t<h, the crude product estimate 2^k <= (r+3)^t suffices, since r+3>=8 and 4h-t>3h imply (r+3)^(4h-t)>2^(8h). This covers every t without subtraction of a negative exponent.

## 3. Consequences and scope

For fixed d, along any sequence of such cycles with k tending to infinity and d|r,

    liminf r/k >= 9d/(8 phi(d)).

To justify the limit, either r/k is unbounded along a subsequence, which cannot reduce the lower limit, or take a subsequence with bounded r/k, so that log(r+3)/k tends to zero and the ceiling error divided by k also tends to zero. This is stronger than the earlier 9/8 bound for every fixed d>1. For example 5|r gives 45/32; 35|r gives 105/64. The d=1 case is not an improvement of the earlier finite bound (it uses two initial factors rather than one). The improvement is conditional on divisibility, not a proof that r has any prescribed divisor. In particular prime r can evade all fixed small-divisor improvements.

Using exactly the earlier external premise 53k>11550000000000 (derived in Companion-period-bound.md from Hercher's cycle-length bound and Barina's computation), we get the following additional conditional exclusions. For the listed R, if r<=R and d|r then u<=ceil(floor(R/d)*phi(d)/9), and r+3<2^39. Insert these into the inequality; the resulting upper bound on k contradicts the external premise.

| d divides r | Excluded r<=R | upper bound on k |
|---|---:|---:|
| 5 | 306,000,000,000 | 217,600,001,184 |
| 7 | 286,000,000,000 | 217,904,763,680 |
| 35 | 357,000,000,000 | 217,600,007,104 |

These do not raise the unconditional-on-divisibility 245-billion bound, and the external computations were not independently repeated.

## 4. Executed experiment

Run python experiments/totient_period_bound.py. Exact Python integer/Fraction checks with fixed seed 20261214: 12,000 sampled low-odd-density marked binary words of lengths 25..120, 11,996 primitive; 6,806 divisor cases in total. 3,035 cases use the t>=h ranking branch; 4,768 additional synthetic rank/factor checks exercise larger moduli, including those with t>=h not encountered in the cycle sample. The test constructs each rational cycle from the affine formula, checks the itinerary by direct iteration, distinct odd numerators, coprimality, rank inequality, each tail factor, exact multiplier identity and strict final power inequality; it also checks the numerical comparisons above. All assertions passed. The sample is not exhaustive, and the synthetic numerator lists need not be cycles. See the JSON results for per-divisor counts.

## 5. Formalization and prior art

The candidate Lean TotientBound module isolates the rank-factor inequality for arbitrary block size and the long-list exact power implication. It does not formalize the full totient counting theorem, the short-list case, or the cycle multiplier identity. Verify CI before claiming kernel checking. The actual previous GlobalClock run 49251581633 at c1dc301 succeeded (job 151522723779): 8,967 build jobs, 277 audited declarations, all within the standard allowlist. The power-of-three basin implication, global clock in fixed numerator form, and arbitrarily late even steps printed only standard axioms.

Belaga's 2003 work on generalized (3x+d) cycles, Kaneda's 2015 remarks on these cycles, and the earlier rational-cycle literature supply the cycle/perigee framework; the residue-rank refinement here is elementary. See Belaga, Acta Arith. 106.2 (2003), 197–206, and Kaneda, Fibonacci Quarterly 53.2 (2015), 168 ff., https://www.fq.math.ca/Papers1/53-2/KanedaM2172015.pdf. No full novelty review has been conducted.

The next obstruction remains to force a restriction on the factorization or magnitude of r independent of the assumed original scalar cycle, not merely to improve conditional lower bounds. No progress on excluding scalar divergence is claimed in this iteration. The exact global reduced denominator clock and the reverse basin implication still warrant Lean formalization.
