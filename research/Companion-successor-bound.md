# Successor-flow rank bounds for positive companion cycles

December 2026. Paper proof with an exact finite arithmetic certificate and executed experiments. No new Lean theorem in this pass. Neither scalar divergence nor positive nontrivial cycles is resolved. This improves the unconditional-in-divisors companion period bound, not the conditional subgroup refinements.

## 1. A restriction using cycle transitions, not just residue density

Let r>0 be coprime to 6 and let a positive cycle of T_r (even a -> a/2, odd a -> (3a+r)/2) have minimal period k and t odd entries. Every cycle entry is a unit modulo 3: there is at least one odd step, its result is nonzero modulo 3, and all subsequent steps preserve nonzero residue. The t odd states are distinct. Write them as A_1<...<A_t, and let S be this set. The accelerated odd successor U_r(a)=(3a+r)/2^v2(3a+r) is a permutation of S, advancing to the next odd state in temporal order.

For a positive integer threshold L define N(L) to be the number of positive odd three-units at most L. Define B(L) to count those same candidates a with

    3a+r = 2 mod 4, and 3a+r > 2L.

These candidates have v2(3a+r)=1, so if they belong to S their odd successor is larger than L. If m=|S intersect [1,L]|, at least m-(N(L)-B(L)) selected low states are among the forced exits. Their distinct successors must lie among the t-m high states. This proves, even if the lower bound on forced exits is negative,

    2m <= t+N(L)-B(L).                                  (1)

In particular the count of possible small states cannot be treated as independent of the available large states.

There are two positive odd three-unit residues per six, so N(L)<=L/3+1. If 2L>=r, B(L) counts candidates in ((2L-r)/3,L] lying in two residue classes modulo 12. Indeed 3a+r=2 mod 4 selects exactly one odd class mod 4, and excluding multiples of three leaves two CRT classes. Each of those classes occurs at least interval_length/12-1 times in a half-open real interval. The length here is (L+r)/3, and the lower endpoint is nonnegative. Therefore

    B(L) >= (L+r)/18-2,
    N(L)-B(L) <= (5L-r)/18+3.

Set L=A_i, so m=i. We obtain the successor-flow rank inequality

    5 A_i >= 36i-18t+r-54    whenever 2 A_i>=r.          (2)

The old bound A_i>=3i-2 remains valid everywhere; (2) is an independent necessary condition and can be stronger. It uses only the forced one-step exits; longer odd-successor paths are not yet used. No equidistribution or random-cycle assumption enters.

## 2. An all-period finite certificate

**Theorem.** For every positive primitive-period T_r cycle with gcd(r,6)=1, 100t<=37k and k>=6,000,000, one has 5r>6k.

Here primitive-period means minimal return time, not an additional coprimality requirement on all numerators. The proof uses a fixed rational product comparison, not a search over k or r.

Suppose 5r<=6k. Put M=3000, R=3600, T=1110, U=400, n=ceil(k/M). Then n>=2000, r<=Rn, t<=Tn, and k>=Mn-M+1. The multiplier identity is

    2^k = product_(i=1)^t (3+r/A_i).

Partition the sorted ranks into T blocks of n ranks, extending the bound with extra factors >=1 if the last occupied block is partial (or later blocks are empty).

For the first block (ranks 1 through n), use A_1>=1 and A_i>=3(i-1) for i>=2, with r<=9Un. Its product is at most

    (r+3) 3^(n-1) binom(n-1+Un,n-1)
    <= (r+3) 3^n binom((U+1)n,n)
    <= (r+3) [3 (U+1)^(U+1)/U^U]^n.                  (3)

The first inequality follows from monotonicity of binomial coefficients along this diagonal. For the second, the nth term of (1+1/U)^((U+1)n) gives binom((U+1)n,n) U^(-n) <= (1+1/U)^((U+1)n).

For block j, 1<=j<T, ranks i>=jn+1 satisfy A_i>=3jn+1, so r/A_i<=R/(3j). If j>=M/4, then 2A_i>=r (since 6j>=4500>R), and (2) further gives

    5 A_i >= (36j-18T)n + r -18
           >= (36j-18T-1)n + r.

Here n>=18 and d_j=36j-18T-1>0. Since r<=Rn and x/(d_j n+x) increases with x>0, r/A_i<=5R/(d_j+R). Define the exact rational z_j by

    z_j = R/(3j)                         if 4j<M,
    z_j = min(R/(3j), 5R/(d_j+R))        otherwise.

Every factor in that block is at most 3+z_j. Together with (3) this gives 2^k <= (r+3) Q^n, where the FIXED rational constant is

    Q = [3 (U+1)^(U+1)/U^U] product_(j=1)^(T-1) (3+z_j).

The accompanying exact Python Fraction certificate verifies Q<2^2998 (numerator 8664 bits, denominator 5667 bits). This is a single fixed finite arithmetic inequality; there are no floating-point logarithms. It also verifies R*2000+3<=2^(2*2000-M+1). For n>=2000 the linear function Rn+3 grows by less than a factor of two upon incrementing n, while 2^(2n-M+1) grows by four; induction gives r+3<=2^(2n-M+1). Consequently

    2^k <= (r+3) Q^n
         < 2^(2n-M+1) * 2^((M-2)n)
         = 2^(Mn-M+1)
         <= 2^k,

a contradiction. This proves the stated inequality conditional only on the displayed fixed arithmetic comparison, executed exactly and reproducible. No hypothesis about the existence or convergence of arbitrary T_r orbits is used.

## 3. Application to a hypothetical positive integer Collatz cycle

The earlier 5/8 bound on original odd frequency can be tightened with a very small finite computation. Directly iterating each integer 1..1000 to 1 succeeded (maximum 113 shortened steps). Thus a nontrivial positive integer cycle has minimum m>1000. The script checks the integer inequality 3001^63 < 2^100*1000^63. If its original odd count s satisfied 100s<=63k, then its telescoping multiplier identity would give

    2^(100k) <= (3+1/m)^(100s)
             <= (3001/1000)^(63k) < 2^(100k),

a contradiction. Hence the complement has 100t<37k. (With this tightened frequency but WITHOUT the successor-flow inequality, the previous binomial estimate alone gives only an asymptotic r/k>=1.17.)

Import the same external period premise as Companion-period-bound.md, 53k>11550000000000, based on Hercher's Corollary 29 and Barina's 2025 verification. It implies k>=6000000. The theorem now gives r>6k/5>261500000000; the last comparison is explicitly verified as 5*53*261500000000<6*11550000000000. Thus any hypothetical nontrivial positive integer cycle has a reduced companion denominator exceeding 261.5 billion, conditional on the previously imported external results. The earlier 245-billion general bound is strengthened without prescribing a prime divisor. No external convergence or cycle-length computation was repeated.

## 4. Executed checks

Reproduce from the repository root:

    python experiments/companion_successor_bound.py

Executed with standard-library Python exact integers/Fraction arithmetic. The fixed rational product comparison passed. The script also checked the residue-count inequalities in 7802 (r,L) cases, and all 1000 small positive scalar seeds reached 1. Exhaustively enumerating marked binary words of lengths 3..16 with 0<100t<=37k produced 18034 primitive-period rational returns and 112 repeated words (not counted as primitive). Directly verified all return words and accelerated successors: 77611 successor checks, 25442 conditional flow rank checks, 25424 strict improvements over the elementary rank lower bound. A separate scan of 12723 coprime odd seeds a<=r for r<=500 found 481 distinct encountered cycles, including 50 low-density ones, with 9371 successor checks, 8049 flow rank checks, 4892 strict improvements, zero capped seeds. This last scan is NOT a completeness proof for all cycles with these denominators. All assertions passed. These finite samples support the rank lemma; they do not empirically test the long-period theorem, which follows from the proof and fixed product certificate.

The committed script and output are checked against the executed local Git blob hashes 7894eb7c23ede9d907b9fe35db33f4fe7c73e7f2 and 8fe017e346bb3b79caec09f41212df88bebd67b2 respectively.

## 5. Scope, prior art, CI, and next step

Belaga, Effective polynomial upper bounds to perigees and numbers of (3x+d)-cycles of a given oddlength, Acta Arith. 106 (2003), 197--206 (https://www.impan.pl/shop/en/publication/transaction/download/product/82606), discusses the ordered-in-time odd frame, valuation gaps and standard multiplier/perigee bounds. Belaga--Mignotte, Cyclic structure of dynamical systems associated with 3x+d extensions of Collatz problem, studies primitive generalized cycles. These provide the classical context; no novelty claim for the specific threshold-flow argument or numerical constant is established. The rank lemma could be combined with the earlier coset restriction by counting forced exits within a coset, but that refinement has not been proved or tested.

The prior successful CI run 49272521997, actual job 151594180120, was re-read: 8968 build jobs and 282 declarations audited, standard axiom allowlist only. Git comparison from the built commit a34f9bcd to de72fb6 showed no Lean source changes. This iteration changes no Lean source and introduces no new kernel-verified results. The local runtime has no Lean/lake; a local Git clone/ls-remote could not resolve github.com, so the updated manuscript has not been built or inspected. Source files were edited through the GitHub connector only.

We did not establish the proposed restriction on the subgroup of r from full original integrality; the route pursued here bypasses that unknown by using actual successor injectivity instead. The next tractable question is to count two-step forced exits or construct a coset-sensitive flow bound, and to formalize (1)/(2) with finite sets in Lean. A stronger lower bound is still not an upper bound or contradiction: no exclusion of all positive primitive cycles, and no progress on scalar divergence in this pass.
