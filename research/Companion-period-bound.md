# Ranked odd numerators and a linear companion-period obstruction

December 2026. Paper proof, exact finite experiments, and candidate Lean arithmetic lemmas. Not a proof of the scalar Collatz conjecture. Novelty relative to the generalized-cycle literature has not been established.

## 1. An analytic bound, independent of the enumeration radius

Let r be a positive integer coprime to 6 and let a primitive positive cycle of the numerator map T_r(n) = (3n+r)/2 on odd n and n/2 on even n have length k and t odd entries. Assume 8t < 3k. Put u = ceil(r/9). Then

    2^k <= (r+3) * 3^(t-1) * binom(t-1+u,t-1)
        <= (r+3) * 4^(t-1+u).                       (1)

In particular,

    2^k < (r+3)^4 * 2^(8(u-1)),                     (2)
    k < 8u + 4 log_2(r+3) - 8.                     (3)

Equivalently, for any integer L with r+3 < 2^L, the entirely integer-valued consequence is

    k < 8(u-1)+4L.                                 (4)

Proof. A positive cycle has at least one odd entry (pure halving cannot return). After an odd update the result is a unit modulo 3; all following even steps preserve this property, as do odd steps. Hence every cycle entry is coprime to 3. The t odd entries of a primitive cycle are distinct. Write them in increasing numerical order a_1 < ... < a_t, not time order. The positive integers coprime to 6 are 1,5,7,11,13,17,...; hence a_i >= 3i-2. In particular a_1 >= 1 and a_i >= 3(i-1) for i>=2.

Multiplying the ratios of successive cycle entries telescopes, giving

    2^k = product_(i=1)^t (3+r/a_i).

The first factor is at most r+3. For i>=2, use r <= 9u and a_i >= 3(i-1) to obtain

    3+r/a_i <= 3(1+u/(i-1)).

The product over i>=2 is at most 3^(t-1) times binom(t-1+u,t-1) by the elementary rising-factorial formula. The binomial expansion of (1+3)^(t-1+u) contains the latter weighted coefficient, proving (1). Raise (1) to the fourth power and use 4k > k+8t, then cancel the common 2^(8t), obtaining (2). Taking logarithms proves (3), or comparison with 2^L proves (4) without logs. The proof works when t=1 (empty product). Primitivity is essential to the distinctness argument; the assertion is not for an arbitrary repeated return word.

Since u <= (r+8)/9, (3) implies

    k < (8/9)r + 4 log_2(r+3) - 8/9.

Thus for unbounded primitive periods the ratio r/k has lower limit at least 9/8 (if r/k is unbounded this is interpreted as a lower bound on the liminf). Unlike the previous finite sieve, this gives an analytic relationship between companion denominator and period at all scales. It does not give an upper bound on r, and it does not contradict the known divisibility r | 2^k-3^t.

## 2. Application to hypothetical positive scalar cycles

For a hypothetical nontrivial positive integer cycle with primitive shortened period k and s odd states, the proof in Companion-denominator-sieve.md gives s>5k/8, so the positive rational parity complement has primitive period k, odd count t=k-s, and reduced denominator r coprime to 6. Clearing that denominator gives a primitive T_r cycle, to which (1)--(4) apply.

A much stronger numerical consequence than the independent r>10000 sieve follows by importing published computations (not reproducing them):

- Hercher, *There are no Collatz m-Cycles with m <= 91*, J. Integer Seq. 26 (2023), article 23.3.5, Corollary 29, pp. 20--21, proves s>137,500,000,000 if convergence through 3*2^69 is established. The June 14, 2026 corrigendum repairs a derivation in Theorem 21; Corollary 29 uses Lemma 26 and its separate C++ check. Sources: https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html and https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf (original Corollary 29 and both corrigendum pages inspected).
- Barina, *Improved verification limit for the convergence of the Collatz conjecture*, J. Supercomput. 81, 810 (2025), section 6, reports verification up to 2^71. Since 3*2^69 < 2^71, this meets Hercher's premise. DOI https://doi.org/10.1007/s11227-025-07337-0.

Here s denotes the number of odd states, not the number of local minima, and k is the number of shortened-map steps. In particular 2^k>3^s and 3^53>2^84 imply 53k>84s>11,550,000,000,000.

Suppose r <= R=245,000,000,000. Then u<=27,222,222,223 and r+3<2^38. Formula (4) gives

    k < 8*(27,222,222,223-1)+4*38 = 217,777,777,928.

Multiplying this upper bound by 53 gives 11,542,222,230,184, contradicting the preceding lower bound.

**Corollary (conditional on the cited external verification and cycle-length result):** the reduced denominator of the parity complement of any nontrivial positive integer Collatz cycle exceeds 245,000,000,000. The proof does not require searching all smaller denominators. Our code checks the small exact inequalities and the bound, not the external computations. This is a restriction on a hypothetical companion, NOT an exclusion of the original cycle or proof of divergence.

## 3. Reproducibility and a counterexample to overgeneralization

Run

    python experiments/companion_period_bound.py --max-length 19 --sieve-summary experiments/companion_denominator_sieve_summary.json

The exact Python run enumerated 165,026 marked primitive periodic words of lengths 3 through 19 with 0<t<3k/8, iterated their rational numerator cycles directly, and checked (1), (2), positivity, all distinctness/coprimality hypotheses, and the multiplier product identity. These are marked words, not rotation classes. A second part independently iterated all 32 frequency-surviving cycles recorded by the previous denominator sieve, checking the same bounds. The executed run used the previous full JSON output; the script also accepts the compact summary checked into the repository. All checks passed. See experiments/companion_period_bound_results.json.

The general claim r>=2k is false: T_5 has the positive primitive cycle 1 -> 4 -> 2 -> 1, with k=3,t=1,r=5 and 8t<3k. Its ratio 5/3 was the smallest in the finite word enumeration. Its complementary word is not a positive scalar integer cycle, so it is a counterexample only to that stronger generic low-density-cycle bound, not to a hypothetical stronger statement about companions of positive integer cycles.

## 4. Prior art and next tasks

Belaga, *Effective polynomial upper bounds to perigees and numbers of (3x+d)-cycles of a given oddlength*, Acta Arith. 106 (2003), 197--206, https://www.impan.pl/shop/en/publication/transaction/download/product/82606, equation (1.3) gives the familiar bound a_min <= r/(2^(k/t)-3). Equation (1.4) bounds the period/odd-count ratio, and the paper explicitly notes that odd cycle entries are coprime to 6. Thus the previous minimum-numerator reduction is a specialization of classical work. Here the extra input is distinctness of all primitive odd entries and their ordered rank bounds, followed by the binomial expansion. A wider comparison with Belaga--Mignotte and Lagarias remains necessary; no novelty or priority is asserted.

Candidate Lean module ColoredCarry.CompanionBound formalizes individual rank-factor inequalities and (2)/(4), plus the numerical corollary assuming the ranked product and external large-period premise. The finite product and ranking bridge and actual external cycle-length theorem are not formalized in that module. Check actual CI logs for its status.

The remaining obstacle is an upper bound or independent divisibility obstruction on the companion denominator for primitive *integral* original words. The lower bound alone is compatible with the exponential natural denominator 2^k-3^t; no contradiction has been obtained. Avoid simply increasing the finite sieve radius. Next, examine prime factors common to the original and complement carry denominators, or a congruence that forces the companion denominator to be small for an integral original vertex. Separately, complete the scalar parity-coding bridge and the complementary integer-pair classification in Lean. Scalar divergence is untouched by the present argument.
