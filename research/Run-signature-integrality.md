# Two-sided run signatures and a ranked integrality sieve

December 14, 2026. Paper proof and executed exact finite checks. Not a proof of the scalar Collatz conjecture, and no new kernel-verified result. This addresses the original-cycle integrality condition left open by the companion-denominator and multiplicative-group investigations.

## 1. Run signature and exact CRT conditions

Consider a positive primitive-period cycle of the numerator map T_q(n)=n/2 if even and (3n+q)/2 if odd, for q a positive integer coprime to six. The original scalar problem is q=1. Index the cyclic local minima m_i, each at the beginning of a nonempty maximal odd run of length a_i followed by a nonempty maximal even run of length b_i. Write k=sum_i(a_i+b_i), s=sum_i a_i. Every cycle state is coprime to three: an odd update is a three-unit and all subsequent updates preserve that condition. The minima are distinct by primitivity.

The classical run equations (Simons and de Weger, Acta Arith. 117 (2005), p. 56) generalize to

    m_i = 2^a u_i - q,   y_i = 3^a u_i - q = 2^b m_(i+1),

where a=a_i, b=b_i, u_i is a positive odd integer, and y_i is the first even state (the local maximum). The exact odd run length follows from T_q^j(m_i)+q=(3/2)^j(m_i+q) within the odd run. Exact even run length says v2(y_i)=b. Hence

    u_i = (2^b+q)*3^(-a) mod 2^(b+1),
    m_i = f mod F,
    F=2^(a+b+1),
    f=2^a*((2^b+q)*3^(-a) mod 2^(b+1))-q mod F.

This is one forward residue class, specifying the exact pair of following runs, not just an inequality on a.

Now write A=a_(i-1), B=b_(i-1). The preceding run gives

    2^B m_i+q = 3^A u_(i-1),
    m_i = -q*2^(-B) mod 3^A.

Together with the forward class, CRT gives one class modulo F*3^A. This is the two-sided signature (A,B,a,b).

We can sharpen the preceding condition. The preceding minimum is a three-unit, so

    2^A u_(i-1)-q != 0 mod 3,
    u_(i-1) != q*2^(-A) mod 3.

There are exactly two allowed residues j for u_(i-1) modulo three. For each of these j solve

    m_i = (3^A*j-q)*2^(-B) mod 3^(A+1),
    m_i = f mod F.

The resulting two classes are distinct modulo J=F*3^(A+1), both refine the same two-sided class modulo F*3^A, and the actual minimum belongs to their union. This is necessary, not sufficient: it enforces the immediately preceding run equation's local integrality and three-unit condition, but does not require the actual preceding minimum to equal the candidate in its own run-signature class or to be positive. Thus the relaxed classes may contain spurious minima.

All modular inverses exist by coprimality. A lower bound on the true minimum can be imposed independently by discarding class representatives below any integer ell>=1. For q=1 this directly uses full integrality, unlike simply requiring a large real minimum of a positive rational cycle.

## 2. Distinct-minimum rank product

The exact run multiplier follows from the same run equations:

    2^k/3^s = product_i [1+q*(1-(2/3)^a_i)/m_i].           (1)

Each factor is strictly decreasing in its positive minimum m_i. Partition the cyclic runs into groups of identical signatures (A,B,a,b). For a group of size p, enumerate the p smallest distinct integers v_1<...<v_p at least ell in its two refined residue classes modulo J. This is just a merge of two increasing arithmetic progressions. The actual p minima in that group, in ascending order, are componentwise at least the v_j, because they are distinct and all lie in the admissible classes. Every factor in the group uses the same a. Multiplying (1) gives the necessary test

    2^k * product_over_groups,j (3^a v_j)
        <= 3^s * product_over_groups,j [3^a v_j+q*(3^a-2^a)].       (2)

All calculations use integer powers, modular inverses, sorting of small sets, and exact integer products. The grouping is valid even when different signatures have intersecting admissible classes: we do not require distinctness across groups in the relaxed bound, so ignoring additional collisions can only weaken the exclusion. No probability assumption on run signatures is used.

For comparison we define five nested tests, all using the exact multiplier (1):
0. Use ell alone for every minimum.
1. Use the least integer >=ell in its forward class modulo F.
2. Use the least integer >=ell in its two-sided class modulo F*3^A.
3. Use the least integer >=ell in the union of two refined classes modulo J.
4. Use distinct-minimum ranks within each signature as in (2).

At every stage the resulting upper product cannot increase; in stage 4 minima can be assigned the rank lower bounds arbitrarily within a signature since the factor is the same function. Thus every excluded word fails a necessary integrality condition. No full-period affine carry is needed for the test. In the experiments we calculate the full carry separately as a reference, not as part of the sieve. We make no claim that this prefilter is faster than direct carry divisibility.

## 3. Explicit strict improvements and limitations

For q=1 and ell=1 consider runs [(2,1),(1,1)], k=5,s=3. The forward minima lower bounds are 11 and 1. Their product bound is 416/297, above 2^5/3^3=32/27. The two-sided bounds become 43 and 49, with upper product 1184/1161, below 32/27. Hence the word is excluded by the preceding run information but not the forward-only test.

Distinctness alone can improve the already refined classes. For runs [(3,1),(1,1),(1,1),(1,1)], k=10,s=6, the two consecutive occurrences of signature (1,1,1,1) both have refined classes 1 and 49 modulo 72. The refined individual lower bounds are [103,121,1,1], while ranked minima are [103,121,1,49]. The respective upper products are 16307200/9085527 and 12313600/9085527. Only the latter is smaller than 1024/729, so stage 4 excludes this word that passes stages 0--3. These exact fractions were independently calculated with Python Fraction arithmetic.

The sieve is not sufficient. Among the sampled words at large periods (section 4), 223 nonintegral words pass all five tests even when we impose ell=1001. Consequently (2) does not solve the scalar cycle problem, exclude every primitive word, or give a bound on the companion's subgroup order. Nor is a high real minimum by itself equivalent to integrality. The prior large-minimum rational counterfamily remains a genuine obstruction to using only positivity and frequency.

At the companion level the cyclic signature is related exactly: the start of original even run b_i is the start of the companion odd run b_i, followed by its even run a_(i+1). Its signature is (b_(i-1),a_i,b_i,a_(i+1)). If a reduced companion denominator r is specified, the same sieve can be applied with q=r. This is a proposed joint-sieve use of the clock; it does not give an independent upper bound on r and is not claimed to have been tested as a combined exclusion rule in this iteration.

## 4. Reproducible exact checks

Run from the repository root:

    node experiments/run_signature_sieve.js

The deterministic JavaScript function was executed directly in the tool runtime, with exact BigInt integer powers, modular inverses and cross-multiplied products. Its output was saved as Git blobs (script 5294ef6a3ae2611143585478a9d241ad5c98e058; JSON 0c6432a3a9573df529d97879be239633a3ac99ce).

Actual generalized integer cycles: scanned 1136 eligible positive odd seeds a<=q for q<=150 coprime to six, with a 2000-step cap and memoized resolved paths. No seed hit the cap; 99 distinct encountered primitive cycles (not a complete census). For each, q is reduced since coprimality with q is preserved. At ell=1 and ell=the observed minimum, all 1312 CRT checks, 1312 signature-rank checks and 198 exact multiplier identities passed, as did all five necessary product tests.

Small-word enumeration: exhaustively enumerated marked binary words of lengths 2..14 starting odd and ending even, with 3^s<2^k. Of 6772 words, 55 repeated and were excluded, leaving 6717 primitive words. Exact carry divisibility found one integral point (the trivial cycle) and 6716 nonintegral originals. At ell=1 the five tests left respectively 1887,383,94,91,76 candidates, including the trivial cycle. At ell=101 or 1001 the baseline already excludes all these small words. These are marked starts, not distinct necklaces.

Targeted sample: 140 words in each of six cells (k,s)=(27,17),(65,41),(149,94),(317,200),(485,306),(1539,971). Cyclic run compositions were generated deterministically with the same seed, including packed, balanced, and randomly composed runs. All 840 words had primitive period and positive rational candidates; exact full carry divisibility found zero integral originals. The number passing each stage:

| Minimum floor ell | Stage 0 | Stage 1 | Stage 2 | Stage 3 | Stage 4 |
|---:|---:|---:|---:|---:|---:|
| 1 | 840 | 474 | 362 | 356 | 342 |
| 101 | 712 | 416 | 312 | 309 | 297 |
| 1001 | 436 | 310 | 244 | 232 | 223 |

In particular at ell=1001 the full test excludes 213 of the 436 baseline survivors (48.85%). This describes only the selected sample, not an asymptotic estimate or a uniform fraction of possible cycles. All assertions passed. The JSON records the per-cell counts and examples, including examples with actual rational minima above the imposed floor that are excluded by the integer-only sieve.

## 5. Context, verification and next step

Actual prior CI run 49292564989, job 151663512452, was reread: 8970 successful build jobs and 329 audited declarations with the standard axiom allowlist. Comparison between built commit 5affd6e and branch head 69541c9 showed no Lean source changes. No new Lean source is added here; the run-signature and rank-product proofs are not kernel-verified. The manuscript is revised but not compiled in this pass.

The chain equation and the study of cycles by their number of local minima are classical; see Simons and de Weger, Theoretical and computational bounds for m-cycles of the 3n+1-problem, Acta Arithmetica 117.1 (2005), 51-70, especially section 2.1, p. 56 (https://math.deweger.net/papers/%5B35%5DSidW-3n%2B1-ActaArith%5B2005%5D.pdf, actual page inspected). The exact run congruences are elementary consequences of that equation. No novelty claim is made for these elementary ingredients, and the particular grouping/rank-product prefilter has not received an independent novelty review. Do not confuse it with known m-cycle exclusion theorems, which employ additional transcendence or computational bounds.

Next investigate several preceding run blocks (three-primary carry residues) and several following runs (two-primary parity residues), combine these with propagation of lower bounds along adjacent minima, and test whether there is a constraint connecting the original's integral carry to the complement's reduced denominator. For a fixed word, exact carry divisibility is already decisive, so the goal is a uniform mathematical exclusion, not simply a more expensive finite reformulation. No independent upper bound on r or its group order was obtained; prior companion lower bounds remain unchanged. Scalar divergence was not advanced this pass. Main remains untouched.
