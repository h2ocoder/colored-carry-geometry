# Global height-weighted peak novelty (16 December 2026)

Paper proof, not Lean verified. Extends Peak-clock-amortization.md and Reciprocal-prime-mass.md. All logarithms below are base 2 unless explicitly written ln. Work on the shortened positive integer Collatz map. Let X_i=x_i+1 be shifted successive even peaks, h_i>=1 intervening even steps, d_i>=1 intervening odd steps, L_i=h_i+d_i, and H_i=log_2 X_i. For K complete arcs put n=sum L_i, E=sum h_i, A=sum_{i=0}^{K-1} H_i and T=A/n. Cyclic indexing is allowed with multiplicity. For open paths X_K is observed but is not included in A.

## 1. Height per elapsed step

Import ONLY equation (4) of Peak-rough-separation.md, derived there from Evertse 1984 Theorem 2: for fixed R>=1 and eta>0, a constant C_{R,eta}>0 gives
  sum_{j=i}^{i+R-1} L_j <= (1+eta) H_i + log_2 C_{R,eta}.
For every fixed R, at sufficiently high starting peaks the RHS is <=2 H_i. On a cycle sum over all K starts: R n <=2 A, since each arc has multiplicity R even when R>K. On a fixed hypothetical divergent positive orbit discard the finite prefix before the threshold, then sum over the first K starts of the tail, using the actual future R-1 arcs if needed. Every arc from index R-1 through K-1 is counted R times, so R(n-sum_{j<R-1} L_j)<=2 A. First let K tend to infinity, then R tend to infinity. Thus T tends to infinity on a fixed divergent orbit and uniformly for cycles as their minimum tends to infinity. Restoring a finite discarded prefix does not change this conclusion. No rate uniform in R is asserted and no positive lower bound on the normalized cycle closure correction is used.

## 2. Height-weighted prime spacing

Write ell=log_2 3, alpha=ell-1. On a complete peak gap of N shortened steps with s odd inputs,
  2^N Y-3^s X=C, 0<C<3^N.
Indeed at least one even input contributes to the shifted carry and each possible term is <=2^t 3^(N-1-t), so the sum is <=3^N-2^N. Also Y<=X(3/2)^N.

Fix ANY prime p and 0<delta<=1. Mark i if log_2(p^v_p(X_i))>=delta H_i. For consecutive marked peaks at distance N,
  3^N>C>=gcd(X,Y)>=min(X,Y)^delta>=Y^delta/(3/2)^(delta N),
hence H_later < (ell/delta+alpha) N. Charge each marked height to its preceding marked gap, disjoint on a circle even when only one peak is marked (use one full period). On an open path charge the first mark to H_0+alpha times elapsed time to that mark, and all subsequent marks to their preceding gaps. Thus
  sum_marked H_i <= min(A, b+(ell/delta+alpha)n),
where b=0 cyclically and b=H_0 on an open path. All primes are permitted, and the same proof works even when p is chosen after seeing the path.

Integrate in delta from 0 to 1, using the trivial A bound for delta<1/T (when T>=1). By the layer cake identity,
  sum_i log_2 p^v_p(X_i) <= b + ell*n*(1+ln T).
This follows since A/T=n, 1+alpha=ell, and integral_{1/T}^1 d delta/delta=ln T. Sum over ANY finite prime set S of size k (fixed across the given path but allowed to depend on it). Writing q_i=R_S(X_i) for the factor coprime to every p in S, obtain
  A-sum_i log_2 q_i <= k[b+ell*n*(1+ln T)].                 (G)
Consequently if k=o(T/(1+ln T)), sum log_2 q_i/A tends to 1 in either high-cycle or fixed divergent setting (H_0 is fixed for the latter). This is weighted by actual log heights and not a peak density statement. No prime-size-dependent constants in (G).

## 3. Global common factor and novelty identity

Require S to include 2 and 3. The complete peak arc satisfies
  2^(h_i+d_i) X_{i+1}=3^d_i(X_i+2^h_i-1).
Taking valuations outside S proves the exact identity
  g_i=gcd(q_i,q_{i+1})=R_S(gcd(X_i,2^h_i-1)).
Thus product_i g_i<2^E, independently of any odd-run lengths. Let
  V=sum_i log_2(q_i*q_{i+1}/g_i^2)
be cumulative symmetric prime-exponent difference. Then exactly
  V=2 sum_{i=0}^{K-1} log_2 q_i -2 sum_i log_2 g_i
     +log_2 q_K-log_2 q_0.
The cyclic boundary vanishes. The open boundary is bounded in absolute value by H_0+H_K<=2H_0+alpha*n, negligible compared with A when T tends to infinity. Combining with (G), V/A tends to 2 and V/n tends to infinity on every hypothetical fixed divergent orbit and uniformly on high cycles, for the adaptive alphabets above. The common factor cost is paid once, and the lower bound makes no claim that unbounded renewal is dynamically impossible. In particular, do not interpret V/n as a drift of the scalar orbit.

## 4. Counterfamily to a universal renewal upper bound

For K>=1 choose u=27*2^b, b>=1 and X_i=9^i*8^(K-i)*u-9 for 0<=i<=K. These are genuine shifted successive even peaks: X_i=7 mod 8 for i<K, X_i+1 has dyadic valuation exactly 3 since u is even, and X_i is divisible by 3. The arc is h=1,d=2 and X_{i+1}=9(X_i+1)/8>X_i. Every X_i has ternary valuation exactly 2. With S={2,3}, q_i=X_i/9 and g_i=1 since h=1. Even for fixed b, as K grows A/n grows without bound and so does V/n. These are varying positive starting seeds, not one infinite orbit and not a cycle. They reproduce the previously known expanding clock family in an explicit affine form and defeat the tempting universal upper bound on renewal per step. An independent fixed-seed or integer-closure upper bound is required.

## 5. Verification and limits

Executed experiments/global_peak_novelty.js in V8, with recorded global_peak_novelty_results.json: 1512 paths, 18758 complete arcs, 72430 steps, 14039 prime layers and layer inequalities, 19522 marked-gap checks, 93083 dyadic mass checks, 18758 exact Mersenne gcd identities, 1512 pooled novelty checks, 15 expanding witnesses (largest 273 bits), one trivial cyclic check. Prime set chosen adaptively from the tested primes, retaining 2 and 3. The checker uses integer bit-length upper bounds and dyadic layers, not real logarithms or the ineffective S-unit constants. The first run failed at a witness assertion: residue -9 mod 27 is 18, not 9. Corrected and reran all assertions before committing. It checks the elementary arithmetic, not the asymptotic theorem or the imported S-unit estimate. No counterexample to the corrected finite tests.

Actual prior CI logs for job 152902375217 fetched: 1219 build jobs completed, 1517 declarations audited within allowlist. Comparison of starting head 5586920485baa844089e9e6a258665969ebf3398 with bc13ec4d showed no Lean/workflow/manuscript changes; no push run for starting head. Local lean/lake absent and direct GitHub DNS failed. No new kernel verification, no changes to Lean or manuscript. Preserve critical dimension and complementary product. Both scalar problems open. Related literature: Evertse 1984 (import as above); Hercher, JIS 26 (2023), 23.3.5, https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html (the linked corrigendum is dated June 14 2026; no numerical cycle bound from this paper used here). No priority claim. Next seek a fixed-seed or integer-cycle upper bound on the cumulative novelty, or exploit the factorization of the Mersenne overlap budget to find a genuinely coherent arithmetic obstruction. Avoid inferring that large novelty by itself is impossible.
