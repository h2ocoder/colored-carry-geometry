# Near-mechanical parity words and uncancelled denominators

15 December 2026. Elementary paper proof plus a standard external two-logarithm lower bound for asymptotic consequences. Extends Phase-reciprocal-budget.md and the exact copy divisibility in Arithmetic-copy-budgets.md. No assumption on even-run lengths. Does not exclude general cycles or divergence.

## 1. An arithmetic agreement bound for rational cycles

Let w be a primitive binary word of length n with 0<s<n ones and positive D=2^n-3^s. Write H_i for the ordinary affine carry of the rotation starting at i, G=gcd(H_0,D), Q=D/G, and delta=D/2^n. The rotation identity is

    2 H_(i+1)=3^w_i H_i+w_i D.

Since D is prime to 6, gcd(H_i,D)=G for every i. All H_i are positive, and distinct: the parity of H_i is exactly w_i (the first carry monomial if w_i=1 is odd and all later ones even). Equality of two carries therefore propagates forward by the rotation identity, making the word periodic at a nonzero lag, contrary to primitivity. This does not require any integer periodic point.

Let S_j count ones before j and define the cyclic discrepancy width

    B = (max_(0<=j<=n)(n S_j-sj)-min_(0<=j<=n)(n S_j-sj))/n,
    b=ceil(B)>=1.

Every length-j cyclic factor has count at least sj/n-B, since its deviation is a difference of two prefix deviations (including factors crossing the origin). Each carry is a sum over odd positions j of 2^j 3^(s-1-S_j), where S_j now counts ones in that rotation. As 3^s<2^n,

    2^j 3^(s-1-S_j) <= 3^(B-1) 2^j (3^s)^(1-j/n)
                       <= 3^(B-1) 2^n.
    0 < H_i <= A := s 2^n 3^(b-1).

The sharper real bound with B in place of b is also valid. Use integer b below for exact certificates.

For any nonzero cyclic lag d<n, a run of ell equal parity comparisons at starts i,i+d has k common ones. Subtraction of the two affine recurrences over that run yields

    2^ell (H_(i+d+ell)-H_(i+ell)) = 3^k (H_(i+d)-H_i).

Divide by G. Since the two pairs of carries are distinct, coprimality gives

    G 2^ell <= |H_(i+d)-H_i| < A,
    G 3^k <= |H_(i+d+ell)-H_(i+ell)| < A.

No overlap independence is invoked. These are two bounds on the same comparison, not factors to multiply. In particular

    Q > (delta/s) 2^ell 3^(1-b).                         (1)

This is a reduced-denominator lower bound on the rational periodic point for any primitive positive-clock word, even when partial cancellation occurs. For a true integer cycle Q=1, so long agreements are impossible unless the discrepancy or the closing gap permits them.

## 2. Mechanical reference and sparse defects

Fix ANY mechanical reference v_j=floor(((j+1)s+h)/n)-floor((js+h)/n) with integer intercept 0<=h<n, and define r=Hamming(w,v) (even since the words have the same count). The prefix deviation width of v is strictly less than one. For the difference between w and v the cumulative sum changes by +1 at r/2 positions and -1 at r/2 positions, so its range is at most r/2. Thus B<1+r/2 and b<=1+r/2.

Choose a nonzero lag d as follows. If gcd(s,n)=1, choose sd=1 mod n. Rotating v by d increases its intercept numerator by one mod n. Two successive intercepts differ at exactly two adjacent cyclic positions (for the wrap from n-1 to 0, these are the last and first bits). If g=gcd(s,n)>1, take d=n/g; v has this period and the reference mismatch count is zero. Hence, by the triangle inequality, the mismatch count M between w and its rotation by d satisfies

    1 <= M <= 2r+2  (coprime clocks),
    1 <= M <= 2r    (noncoprime clocks).

The lower bound is primitivity. Let ell be the longest consecutive cyclic run of equal comparisons. The M mismatches and their following runs partition the n positions exactly once. Thus M(ell+1)>=n. Applying (1) to that run gives

    log_2 Q > n/(2r+2)-1 -log_2(s/delta) -(b-1)log_2 3.  (2)

The noncoprime case permits replacing 2r+2 by 2r. If r=0 and gcd(s,n)>1 the word is not primitive, so that denominator is never zero in its applicable case.

In particular every hypothetical primitive positive integer cycle must satisfy the explicit necessary condition

    n < (2r+2) [1+log_2(s/delta)+(b-1)log_2 3].           (3)

The exact certificate G*2^ell<A from section 1 is stronger when the actual lag agreement is long. At r=0 the classical full coprimality result from Phase-reciprocal-budget.md remains stronger than (2). The new estimate covers genuinely unbalanced words, without needing rotations that differ by a single swap or any coprime clock premise.

## 3. Consequences and limits

The fixed-two-logarithm theorem (Baker and Wustholz, Logarithmic forms and group varieties, J. Reine Angew. Math. 442 (1993), 19--62; existing manuscript reference) gives n log 2-s log 3 >= c n^(-C) for absolute positive effective constants c,C, since this form is positive and nonzero. For 0<Lambda<=1, 1-exp(-Lambda)>=Lambda/2; for Lambda>=1 it is at least 1-exp(-1). Therefore delta>=c' n^(-C) (adjust constants for small n), and log_2(s/delta)=O(log n). This is an external standard theorem, not a Lean proof or a numerical cutoff calculated here.

Consequences for unbounded lengths n of primitive positive-clock words:

* Fixed r: Q grows exponentially in n. More generally log Q is bounded below by a constant times n/(r+1) minus O(log n+b).
* In a family of putative integral cycles with bounded discrepancy b, every mechanical reference must be at Hamming distance r=Omega(n/log n).
* Without assuming bounded discrepancy, b<=1+r/2 gives n=O((r+1)(log n+r)), hence r=Omega(sqrt(n)) in every hypothetical unbounded family of primitive integral cycles.
* A sparse-error family with (r+1)(log n+b)=o(n) eventually has Q>1. The result thus excludes that entire asymptotic regime, not every finite word in it without explicit constants and a residual check.

The bounds do not show that a hypothetical integer cycle is near a mechanical word or has bounded discrepancy, nor do they force a small-seed open trajectory to resemble a cycle. The phase theorem alone does not imply any such hypothesis. No progress claimed on general divergence from these periodic estimates.

A tempting extension of balanced coprimality to all two-bit defects is false: w=011000 (n=6,s=2), reference 001001, differs at two positions, is primitive, D=55, G=5, Q=11. This is a nonintegral rational periodic point with partial cancellation; one cannot assert G=1 for all near-mechanical words. The bound above retains G explicitly and tolerates partial cancellation.

Related prior work: Halbeisen--Hungerbuhler (1997), Knight, Collatz high cycles do not exist, Discrete Math. 349 (2026) 114812, https://doi.org/10.1016/j.disc.2025.114812 ; and the November 2026 manuscript https://rstation.ai/problems/collatz/papers/4/v1 on rearrangement and single-transposition exclusions. The latter's stated single-transposition results are not claimed new here. The proof uses already familiar parity-cylinder divisibility and a mechanical rotation comparison; novelty of the quantitative tradeoff is unestablished. A reported December 2026 preprint on conditional Lean exclusion of m<=100 was surfaced in search; its full proofs and dependencies were not audited, so it is not used as a premise.

## 4. Executed exact experiment

    node experiments/near_mechanical_denominator.js > reproduced.json
    diff -u experiments/near_mechanical_denominator_results.json reproduced.json

The BigInt script executed all nonconstant binary words through length 13, retaining primitive positive-clock words, plus 240 seeded near-mechanical presentations through length 2048 before filters. In total 13641 primitive positive-clock words (2606 noncoprime clocks), 108 nonprimitive positive-clock words skipped; 132 retained words at lengths >=128. It checked 264361 rotation/gcd/cap identities, 86194 dyadic agreement divisibilities, 86194 ternary endpoint identities and 13641 denominator bounds. The exact inequality excluded integrality in 2635 tested words (not distinct necklaces); 1044 tested words had reference distance at most two. The partial cancellation witness above was found by the actual enumeration. All executed assertions passed. These tests use integer caps, not floating logarithms or the asymptotic external bound. They do not verify Baker--Wustholz or show that a general hypothetical cycle satisfies the hypotheses of any sparse-error exclusion.

CI at 4943c31, actual run 49475010441 job 152304345954, re-read: 1062 build jobs and 986 audited declarations in standard allowlist, lint skipped. Starting head 7484712 has no push run and no Lean/workflow difference from that checkpoint. Local lean/lake absent. No new Lean verification. Next: use multiple lag mismatch partitions with an explicit single charge, or find an arithmetic constraint on the defect width and count directly from the minimum-cycle product. For open fixed-seed paths, investigate exact short-start congruences rather than treating periodic-point denominators as observed state denominators.
