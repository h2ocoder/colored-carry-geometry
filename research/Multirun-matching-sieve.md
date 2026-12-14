# Multirun CRT windows and transversal-rank multiplier bounds

December 14, 2026. Paper proof and exact finite checks, extending Run-signature-integrality.md. No new Lean verification or scalar conjecture resolution.

## 1. Arbitrary bounded-depth windows

Use the shortened numerator map T_q for positive q coprime to six, with q=1 the original integer problem. A positive primitive cycle has distinct local minima m_i at odd/even run pairs (a_i,b_i), both lengths positive. Every minimum is a three-unit. For a window W of consecutive complete run pairs, write K=sum(a+b), S=sum(a) and define its carry H by concatenation, starting at zero:

    H_new=3^a H_old+2^K_old(3^a-2^a).

The affine endpoint equation is 2^K m_end=3^S m_start+q H. For h>=1 not exceeding the number of run pairs, take a past window of h complete pairs ending at m_i, with parameters K_-, S_-, H_-, and a future window of h complete pairs starting there, with K_+, S_+, H_+.

The future endpoint is odd, so

    m_i = f mod F,
    F=2^(K_++1),
    f=(2^K_+-q H_+) 3^(-S_+) mod F.

The past start is a three-unit, so

    m_i = g_j mod P,
    P=3^(S_-+1),
    g_j=(q H_-+j*3^S_-)2^(-K_-) mod P, j=1,2.

CRT yields exactly two distinct classes modulo J=FP. Let A_i(h) be the positive integers >=ell in their union. These are necessary local conditions, not sufficient global compatibility.

These sets are nested in h. For the future condition, the affine endpoint congruence uniquely fixes the prescribed branch word followed by an odd bit: a valid parity word has a unique class modulo 2^(K_++1), by finite parity coding or successive reduction of the affine equation modulo two. Extending the word refines the class. For the past condition, reconstruct the earlier start in the localization Z_(3) from the affine equation; the longer congruence makes that start a three-unit. Following the extra initial run pairs via their affine maps uses denominators powers of two, and after each complete pair the result is a three-unit, because its carry 3^a-2^a is nonzero mod 3 and q is a unit. Thus the start of the shorter past window is a three-unit too, giving precisely the shorter congruence. No positivity or actual two-adic branch legality of those reconstructed past values is needed for this nesting argument. At h=1 this is exactly the earlier refined two-sided signature.

## 2. Exact optimum for a distinct-minimum relaxation

The cycle multiplier is

    2^k/3^s=product_i(1+q*(1-(2/3)^a_i)/m_i).

Group all indices with the SAME current odd-run length a (rather than the same full signature). Within each group I of size p, the factors use an identical positive decreasing function f_a(x)=1+q*(1-(2/3)^a)/x. Require distinct choices v_i in A_i(h) for i in I, but relax distinctness between groups and all affine successor equalities.

For each i take just its first p admissible integers >=ell, B_i. This truncation is exact for maximizing the relaxed product: any chosen value outside B_i has p smaller choices in B_i, at most p-1 of which can be occupied by the other assignments. Replace it by a free smaller choice and repeat for all out-of-list choices. This also proves full matchability of the finite lists (or use Hall's criterion since each list has size p). For every threshold, the same replacement argument preserves cardinality and does not increase values, so prefix matching rank on the truncated sets equals that on the infinite admissible sets.

Form the bipartite graph with values in union B_i on the left and indices i on the right, joining v to i if v belongs to B_i. A subset of left vertices is independent if it can be matched injectively to the indices. This is the classical transversal matroid (Edmonds-Fulkerson). Scan values in increasing order, accepting a value exactly when a matching covering all accepted values plus it exists, implemented by an augmenting path. Stop after p acceptances. For every threshold the accepted values below it form a maximal independent subset of that prefix and thus have cardinality equal to its matching rank. Consequently the sorted accepted values v_1<...<v_p are componentwise no greater than any sorted admissible full assignment. Because f_a is decreasing, their product is the EXACT maximum for this relaxed same-a distinct-minimum optimization. No logarithm approximations or numerical assignment costs are necessary.

Multiplying the relaxed optima over a gives the necessary inequality

    2^k * product_(groups,j)(3^a v_j)
       <= 3^s * product_(groups,j)(3^a v_j+q*(3^a-2^a)).

At depth one this dominates the earlier identical-signature rank product: its feasible assignments form a subset of those allowing collisions across different signatures with the same a. At larger depths it is monotone stronger by the nesting of A_i(h). Distinctness across different a remains relaxed; matching across those groups would require assignment with differing costs, so the simple sorted greedy argument would not apply unchanged. The local window choices also do not force one actual orbit. This is a necessary condition only.

For fixed h much smaller than the number of minima, this uses short local carries rather than the full periodic carry. For words with at most h minima we cap h at their count, so those checks DO use full-period windows. We make no claim that this more expensive prefilter outperforms full carry divisibility on a fixed word; its purpose is to identify stronger local constraints that might later be aggregated uniformly.

## 3. Executed exact experiment

    node experiments/multirun_matching_sieve.js

The deterministic JavaScript function was executed with BigInt modular inverses, powers and exact product comparisons. Saved source and output Git blobs 50f52ec45a35c5e83d1353fc2a061e89f02482bb and 77e14ec5259b4fcc56f45a424ab0678fa3a6c658.

- Exhaustively checked all 4,368 bipartite graphs with one through three indices and four values: the greedy sorted selection agrees with exhaustive lexicographically smallest maximum-cardinality matching value sets. This is a finite check of the classical combinatorial argument.
- 1,136 eligible seeds with q<=150 coprime to six, 99 encountered primitive generalized cycles, no capped seeds. At ell=1 and at actual minimum, for depths 1,2,3 (capped at number of minima) all 3,936 CRT checks, 3,936 sorted-rank domination checks and 594 multiplier comparisons passed. Not an exhaustive cycle census.
- Exhaustive marked binary words of lengths 2..12 starting odd, ending even, with positive denominator: 1,626 primitive, 28 repeated discarded, one integral (trivial). At ell=1 the earlier identical-signature sieve left 4, same-a matching at depth one left 4, depths two and three each left only the trivial word. This is a finite marked-word scan, not a new verified range for Collatz.
- Targeted sample: 70 deterministic packed, balanced and random run compositions per cell (k,s)=(27,17),(65,41),(149,94),(317,200),(485,306),(1539,971), 420 primitive words total, all nonintegral by independent full carry divisibility. These are a NEW sample, not the previous 840-word sample. Results:

| ell | prior signature-rank | matching depth 1 | depth 2 | depth 3 |
|---:|---:|---:|---:|---:|
| 1 | 163 | 163 | 73 | 36 |
| 101 | 147 | 147 | 60 | 22 |
| 1001 | 109 | 109 | 44 | 19 |

At ell=1001, depth three excludes 90 of the 109 previous-sieve survivors (82.57%) in this selected sample. Depth-one matching improved the exact upper product in many cases but did not newly exclude a sampled word at the three floors. Depth-three leaves 19 nonintegral survivors at ell=1001, an explicit limitation. For a small strict example, the cyclic run word [(3,1),(1,1),(1,1)], k=8,s=5, passes the previous sieve and depth one at ell=1, but fails depth two. Exact nested comparisons all passed; the JSON records per-cell strict product changes and witnesses.

The experiment establishes no asymptotic rejection fraction and no upper bound on period or the companion denominator. In particular the remaining nonintegral survivors show these fixed-depth necessary conditions are insufficient. The divergent-orbit problem is not advanced in this iteration.

## 4. Prior art, CI, and next step

The cycle-by-local-minima approach is classical: Simons and de Weger (2005), and Christian Hercher, There are no Collatz m-Cycles with m <=91, J. Integer Sequences 26 (2023), article 23.3.5, https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html (article abstract read, including notice of a corrigendum; no external numerical theorem imported). The matching step is the standard transversal matroid of Edmonds and Fulkerson, Transversals and matroid partition, J. Res. NBS 69B (1965), 147-153, https://nvlpubs.nist.gov/nistpubs/jres/69B/jresv69Bn3p147_A1b.pdf (indexed first-page excerpt read; direct PDF open failed). Novelty of this specific application is unestablished. The finite parity and CRT ingredients are classical.

Actual CI run 49292564989, job 151663512452, was reread: 8,970 build jobs and 329 audited declarations, standard axiom allowlist. Latest run is successful. Compared built 5affd6e to b70c0993: no Lean source changes. The critical dimension and complementary-product sections already exist in the manuscript and are preserved. Re-read relevant entropy, period-locking and FiniteHeight files. No new Lean source this pass. The new proof is not kernel-verified; revised manuscript uncompiled.

Next consider a uniform prefix-rank envelope via bounded-depth residue unions and signature frequencies, rather than increasing depth until the full-period word is encoded. Analyze which residue overlaps force enough large minima to contradict the multiplier, or whether rational counterfamilies evade every fixed-depth filter. Avoid merely restating full carry divisibility as progress. No new constraint on companion group size. Neither scalar conjecture is resolved. Main untouched.
