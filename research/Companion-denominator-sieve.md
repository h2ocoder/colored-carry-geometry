# A minimum-numerator sieve for complementary cycles

December 2026. Paper proof plus exact finite computation, not a kernel-verified theorem or a solution of the Collatz conjecture. This strengthens the companion-denominator restriction in draft 0.2.

## The finite reduction

Let T be the shortened Collatz map. Suppose a nontrivial positive integer cycle has primitive period k, s odd entries, and minimum m. Direct iteration of 1 through 31 reaches 1 (the script checks this; maximum 70 steps), so m>=32. Multiplication of the ratios of successive positive entries gives

    3^s < 2^k = product_{odd x_i}(3+1/x_i) <= (3+1/m)^s.

The integer inequality 97^5 < 256*32^5 shows that s/k>5/8. Put t=k-s; hence 0<t<3k/8 and 3^(k-t)<2^k. Both inequalities are necessary.

The complemented binary word is a unique periodic rational orbit y_i in Q intersect Z_2. This follows either by parity conjugacy or by the affine periodic-point formula: each word has a unique 2-adically integral periodic point. The numerator carry is positive and the denominator 2^k-3^t is positive, since 3^3<2^8 and t<3k/8. Thus all y_i are positive. Its primitive period is also k: a smaller period of one word would be a smaller period of the other, and parity coding is injective.

Write the companion as a_i/r in lowest terms, with r>0. The reduced denominator divides 2^k-3^t, so gcd(r,6)=1. It is constant throughout the cycle: odd updates (3a_i+r)/2 preserve coprimality with r, since 3 and 2 are units modulo r, and even updates a_i/2 do likewise. The positive minimum numerator a is odd, since an even minimum would halve. It is not divisible by 3, since at least one odd step occurs in every period, odd updates give nonzero residue modulo 3, and even steps preserve that property. Consequently gcd(a,6r)=1.

Multiplying the companion cycle ratios at its odd steps gives

    2^k <= (3+r/a)^t.

Since t<3k/8, necessarily

    (3a+r)^3 > 256*a^3.

This inequality forces a<r (indeed a/r<1/(2^(8/3)-3)). Thus for every proposed denominator r there is an explicit FINITE list of candidate minimal numerators, independent of period length.

## Exhaustive exclusion algorithm

For a specified R, enumerate positive odd r<=R with 3 not dividing r; for each, enumerate odd 1<=a<r satisfying gcd(a,3r)=1 and the strict cubic inequality. The cubic test is monotone in a after division by a^3, so the first failure allows a break in the increasing enumeration. Iterate the integer map T_r(n)=(3n+r)/2 for odd n, n/2 otherwise, starting at a.

- If an iterate falls below a, a cannot be the minimum of a cycle.
- If a state repeats other than a, determinism implies the orbit cannot return to a.
- If a first return to a occurs, record its exact period k and odd count t. Reject if either necessary frequency inequality fails.
- Otherwise let w be the complement of the observed parity word. Compute H by starting at zero and replacing H by 3H+2^j at each odd position j of w, leaving H unchanged at each even position. Then D=2^k-3^(k-t)>0 and the matching scalar periodic point is H/D. Reject if D does not divide H.
- An orbit exceeding the step budget, or a returning cycle whose complement is integral, is NOT excluded. The script records such cases as failures and exits nonzero.

If all candidate minima have been rejected, the companion denominator of any hypothetical nontrivial positive scalar cycle is greater than R. There is no assumption that arbitrary T_r trajectories terminate. A finite iteration cap is legitimate only when no candidates remain unresolved. No restriction on the length of the hypothesized scalar cycle is made.

## Executed check

Run from the repository root:

    python experiments/companion_denominator_sieve.py --limit 10000 --budget 3000 > reproduced_companion_sieve.json

An exploratory R=1000 check excluded all 15,092 seeds. At R=10000 with 2000 steps per seed, 40 seeds remained unresolved. Re-running these separately with a larger cap resolved all by step 2544; a subsequent full 3000-step run returned exit code zero:

| Outcome | Count |
|---|---:|
| Admissible denominators | 3,333 |
| Candidate minima | 1,512,049 |
| Below proposed minimum | 1,401,702 |
| Repeated a different state | 96,267 |
| First return, frequency rejected | 14,048 |
| First return, complement nonintegral | 32 |
| Integral complement | 0 |
| Unresolved | 0 |

Largest numerator bit length observed: 35. Longest iteration: 2544 steps. The exact full output includes all 32 (r,a,k,t,H,D) records that passed the frequency check; the compact committed summary includes their (r,a,k,t) and the SHA-256 of the full regenerated JSON. The exact arithmetic uses Python integers, no floating point.

**Computational corollary:** subject to the paper reduction and the executed finite check, every hypothetical nontrivial positive integer Collatz cycle has a complementary rational cycle of reduced denominator r>10,000. This is an exclusion of a bounded companion-denominator class, NOT an exclusion of all positive cycles. The theorem is independent of original period length but not of the companion denominator. No new Lean check has been executed in this iteration; no local Lean executable was available.

## Prior art and limitations

The scalar parity autoconjugacy is classical: Monks and Yazinski, *The autoconjugacy of the 3x+1 function*, Discrete Math. 275 (2004), 219–236, https://doi.org/10.1016/S0012-365X(03)00125-0. Rational periodic points and their representation by 3n+r cycles are classical: Lagarias, *The set of rational cycles for the 3x+1 problem*, Acta Arith. 56 (1990), 33–53, https://doi.org/10.4064/aa-56-1-33-53. Belaga and Mignotte have extensively tabulated primitive generalized cycles; comparison with their full tables and bounds remains necessary. No novelty or priority claim is made. The present use of a frequency-constrained complement and direct exhaustive rejection is the focused extension of our earlier denominator bound, not a general 3n+r cycle census.

The negative result of this pass is that frequency filtering alone leaves 32 cycles even in this small denominator range. It is not sufficient to prove integrality failure in general. A larger finite search can strengthen the bound but does not establish unbounded exclusion. Scalar divergence is not addressed by this computation.

## Next steps

Formalize the minimum-numerator reduction using integer inequalities (no logarithms needed), and the finite complementary-pair classification in Lean. Then ask whether the complement denominator has provable growth tied to primitive period or the scalar cycle height; such a bound needs genuinely new arithmetic rather than simply extending this enumeration.
