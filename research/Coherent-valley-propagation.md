# Coherent valley propagation: a bound on the number of contraction clusters

December 14, 2026. Elementary paper proofs, exact executed finite checks, and consequences using explicitly imported published bounds. Not kernel-verified. Follow-up to Coherent-single-even-clusters.md. The two-cluster exclusion uses Rhin via Simons and de Weger. Their derivation of Lemma 12 invokes a verified minimum in Lemma 8. See the [source audit and sharper bound](Ranked-valleys.md). The bound of at least 72 clusters uses both Rhin and the Hercher/Bařina cycle-size input.

## Setting and sharpened exact valley condition

Use the prior normalization n=6x+1 of odd local minima in a positive scalar cycle with every cyclic maximal even run of length one. Write A=C_1=10 and C_a=1^a0. In normalized coordinates,

    F_a(x)=(3^a*x+3^(a-1)-2^(a-1))/2^(a+1).

For a>=2 the map is expanding, has effective shift p_a in (0,1], and every integral output is 2 modulo 3, because c_a=-2^(a-1) mod 3. An input to C_a with a>=2 must be odd in normalized coordinates: the first shortened odd step on n=6x+1 yields 9x+2, which must be odd. For a mixed cycle, enumerate its b maximal contracting A stretches, with positive lengths u_i, and let y_i be the normalized valley immediately following stretch i and preceding a nonempty expanding stretch W_i.

The normalized peak z_i immediately preceding A^u_i has z_i=2 mod 3 because the preceding run expands. Since 4^u_i*y_i=3^u_i*z_i with integral endpoints, write z_i=4^u_i*q_i and y_i=3^u_i*q_i. The next expanding stretch forces y_i odd, hence q_i odd; z_i=2 mod 3 and 4=1 mod 3 force q_i=2 mod 3. Thus

    q_i=5 mod 6, v_3(y_i)=u_i, y_i>=5*3^u_i.

This bound is valid at actual maximal contracting stretches flanked by expanding runs, not at arbitrary A prefixes/suffixes. It is stronger by a factor of five than the previous independent floor.

## Propagation and a closed-form global bound

Let r=3/4, U=sum_i u_i, and define R_i>1 as the homogeneous slope of W_i. By the previous effective-shift argument,

    y_(i+1)=r^u_(i+1)*(R_i*y_i+(R_i-1)*p_i), 0<p_i<=1.

In particular y_(i+1)>r^u_(i+1)*y_i. For a forward cyclic segment from i to j of fewer than b edges,

    y_j >= y_i*r^(sum of contraction lengths encountered after i through j)
        >= 5*3^u_i*r^(same sum).

The inequalities are strict for nonempty segments; the empty one gives the independent floor. Keeping the R_i factors gives a stronger word-dependent envelope, but they are not needed here.

Fix ANY target j and set t=log_3(y_j/5), c=log_3(4/3), alpha=1+c=log_3 4. Enumerate the contraction lengths in reverse cyclic order u_j,u_(j-1),...,u_(j-b+1). If P is the sum of the previously encountered lengths, the last displayed bound gives the next length u<=t+c*P. Hence the new partial sum is at most alpha*P+t. Starting from P=0, induction gives

    U <= C_b*t,  C_b=sum_(h=0)^(b-1) alpha^h=(alpha^b-1)/(alpha-1).

As j was arbitrary, the normalized global minimum obeys

    y_min >= 5*3^(U/C_b).

The minimum over all normalized run endpoints occurs at a valley, since each complete expanding run strictly increases and each A strictly decreases on positive x. Within individual shortened runs the actual minimum occurs at an ordinary local minimum. This bound therefore concerns the actual original minimum 6*y_min+1 as well.

The previous exact product identity yields, for s odd steps, k total shortened steps, Lambda=k*log 2-s*log 3,

    0<Lambda < sum_i 1/y_i <= b/(5*3^(U/C_b)).
    U>=2k-3s>s/6.

The latter uses the number v of expanding complete runs, s>=U+2v, k=s+U+v, and 3^12>2^19 together with Lambda>0. Invoking Rhin as stated in Simons--de Weger (2005), Lemma 12, Lambda>(2s)^(-14), gives the necessary inequality

    s*log(3)/(6*C_b) < 14*log(2s)+log(b/5).

Consequences: for each FIXED b, s is effectively bounded; for unbounded s, b must grow at least on a logarithmic scale (the inequality gives alpha^b > 1+(alpha-1)*s*log(3)/(6*(14 log(2s)+log(b/5)))). To see the asymptotic claim without assuming a bound on b, use b<=s to bound the logarithmic denominator by O(log s); thus b >= (log s-log log s-O(1))/log alpha. This is a bound on maximal contraction stretches of the normalized complete-run map, not the classical count of ordinary local minima. No result for general even-run lengths is asserted.

## Complete two-cluster exclusion using a small exact residual check

For b=2 let u_L=max(u_1,u_2), u_S=min(u_1,u_2), U=u_L+u_S. Both valleys are at least

    5*3^u_L*(3/4)^u_S = 5*3^U/4^u_S >= 5*(3/2)^U.

For the long valley this follows from its own floor; for the short valley it follows from the nonempty forward segment from the long valley. The last inequality uses 2*u_S<=U. Hence

    Lambda < (2/5)*(2/3)^U < (2/5)*(2/3)^(s/6).

Combining with Rhin, s<1800: at s=1800, exact 5*3^300>2*2^300*3600^14, and the logarithmic ratio (s/6)log(3/2)-14log(2s)+log(5/2) strictly increases for s>=1800, since log(3/2)>=1/3. Also s>=6 and s+4<=k<=2s-2: there are at least two A and two expanding runs, and k=s+U+v with U+2v<=s and v>=2.

Let N=3^s, D=2^k, E=D-N>0, U0=max(2,2k-3s), L=ceil(5*3^U0/2^U0). Necessarily y_min>=L. The exact two-factor multiplier satisfies

    D/N < (1+1/y_min)^2,

so E*y_min^2<N*(2*y_min+1). In particular discard any pair with N*(L+1)^2<=D*L^2. The executed exhaustive exact pair check leaves:

|s|k|U0|L|upper y_min|
|---:|---:|---:|---:|---:|
|10|16|2|12|18|
|17|27|3|17|51|
|29|46|5|38|79|
|41|65|7|86|173|

For the upper endpoint use exact bisection on E*y^2<N*(2y+1) for integer y>=0; for y>=1, any solution has y<3N/E. The polynomial's unique positive root gives the interval property. Every possible original minimum is 6y+1 in one of these intervals; this deliberately ignores additional parity and divisibility restrictions. All 156 distinct seeds reach 1 by direct shortened iteration. Therefore no nontrivial positive cycle with all even runs of length one has exactly two maximal contracting stretches. Together with the earlier one-cluster theorem and the elementary all-A/all-expanding exclusions this gives b>=3 without a separate Hercher odd-count input.

## At least 72 contraction clusters using published cycle-size input

The stronger consequence of the general bound uses Hercher (J. Integer Sequences 26 (2023), Article 23.3.5, Corollary 29) and Bařina (J. Supercomputing 81 (2025), 810): s>=s0=137500000000 for a nontrivial positive cycle. Hercher's required verified range through 3*2^69 is contained in Bařina's range below 2^71. These are external results, not computations rerun in this project. The journal page links a 2026 corrigendum; the s-bound here is the separate odd-member bound stated in the journal abstract.

If 1<=b<=71, use alpha<101/80 (exact 4^80<3^101). Then

    C_b <= sum_(h=0)^70 (101/80)^h < 59000000 = C.

The final rational inequality is checked exactly by the script. The necessary inequality implies

    s/(6*C) < 14*log(2s)+log(71/5),

using log 3>1. But at s0 the left side exceeds 385.2, while the right side is strictly less than 385.2: 2s0<2^39, log 2<0.7, log(71/5)<3. Their difference strictly increases for s>=s0 by s0>84*C. Contradiction. Thus, using the published premises,

    b>=72.

We do not claim this is an optimal threshold. It bounds contraction clusters rather than ordinary local minima, and only for the single-even-run class. The number 72 was obtained with a conservative rational certificate, not floating-point evaluation of the real logarithmic inequality.

## Executed checks and counterexample to dropping integrality

Run node experiments/coherent_valley_propagation.js. The actual JavaScript BigInt execution checked 1,610,115 (s,k) pairs, including 669,288 positive deficits, with the four surviving intervals above. The 156 distinct candidate minima reached 1 in 7378 shortened steps (maximum 113). A separate Python exact enumeration using the first positive-deficit k and monotonic failure stopping rule found the same four intervals.

Also checked 100056 actual normalized complete runs starting with x=1..100000 (each trace capped at 128 accepted runs and stopped if the next even run was not single), 4166 maximal contraction endpoints with expanding runs on both sides, 483 actual propagated floor comparisons, and 19607 short compositions of contraction lengths 1..7 with b=1..5. These are finite validation of identities/inequalities, not cycle census or asymptotic proof. All assertions passed. The rational constants and two-cluster cutoff are exact checks. For the short compositions, the code checks a deliberately weaker integer-power version of the geometric bound using alpha<4/3; the full real bound is proved above.

Integrality is essential. The positive rational cycle with itinerary B A (B=110) has ordinary minimum 23/5, normalized y=3/5, and u=1, violating even the unsharpened floor. Direct scalar numerator steps with denominator five are 23,37,58,29,46,23. The normalized divisibility argument also does not transfer to cycles allowing longer even runs.

## Prior art, limitations and status

Classical chain/product and transcendence arguments: Simons--de Weger, Acta Arith. 117 (2005), DOI https://doi.org/10.4064/aa117-1-3; version 1.44 at https://math.deweger.net/papers/%5B35a%5DSidW-3n%2B1-v1.44%5B2010%5D.pdf (Lemma 12). The a=1,2 restriction is the known Yolcu--Aaronson--Heule H map (2021, DOI https://doi.org/10.1007/978-3-030-79876-5_27). Closely related forward valley-floor propagation for long B runs in that two-branch restriction is reported in the non-refereed https://rstation.ai/problems/collatz/papers/300/v3, which must be compared before claiming novelty. Our proof uses the sum of lengths of maximal A stretches in the generalized single-even-run map, allowing arbitrary odd-run lengths in each expansion. Novelty is unestablished.

External cycle-size sources: https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html and https://doi.org/10.1007/s11227-025-07337-0. No independent re-execution of those large computations is claimed.

Actual latest branch CI 49292564989 job 151663512452 reread, 8970 jobs and 329 declarations audited under standard axioms; comparison with built 5affd6e confirms no Lean or workflow changes. No new kernel verification. The manuscript preserves critical dimension and complementary product results, but is not compiled: local git DNS resolution failed and Lean/lake unavailable. Neither general scalar problem resolved; no new scalar divergence or companion-denominator bound. Next consider whether effective-shift propagation and modular endpoint restrictions can improve the exponential-in-b bound or allow arbitrary even-run lengths. The lower bound grows only logarithmically in period and does not rule out increasing cluster complexity.
