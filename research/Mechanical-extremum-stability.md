# Stability of the mechanical carry extremum via anchored agreements

15 December 2026. Elementary paper proof and exact finite tests, with a standard external two-logarithm estimate for asymptotic consequences. Continues Near-mechanical-denominators.md. The new displacement statistic is NOT Hamming distance. Both scalar problems remain open.

## 1. Align the indexed odd positions

Let w be a primitive binary word of length n, 0<s<n ones, D=2^n-3^s>0. Write H_i for the carry of the rotation starting at i, G=gcd(H_i,D), Q=D/G and delta=D/2^n. By the rotation identity in Near-mechanical-denominators.md, G is invariant and all H_i are distinct. The positive rational periodic point in that rotation is H_i/D.

Rotate w at a minimum of the centered prefix sum S_j-sj/n, so S_j>=sj/n for all 0<=j<=n (and hence S_j>=ceil(sj/n)). This is a minimum of the *centered prefix sum*, not necessarily the minimum integer state. Compare to the upper mechanical reference v_j=ceil((j+1)s/n)-ceil(js/n). Number the odd positions in each word in order, from k=0 to s-1. Write j_k for those in w and t_k=floor(kn/s) for those in v. Then j_k<=t_k: at j=t_k+1 the mechanical count has reached k+1, so w has reached it too.

Define the indexed displacement count

    m = #{k: j_k<t_k}.

Let F=H(v), and H_0=H(w). Each mechanical term W_k=2^t_k 3^(s-1-k) exceeds or equals half of 3^(s-1), since t_k>=kn/s-1 and 2^(n/s)>3. The actual term is 2^(j_k-t_k) W_k, at most W_k/2 if displaced. Therefore

    F-H_0 = sum_k W_k (1-2^(j_k-t_k))
          >= (m/4) 3^(s-1).
    min_i H_i/D <= F/D - m*3^(s-1)/(4D).              (1)

The termwise mechanical extremum is classical; see Halbeisen--Hungerbuhler 1997, Fernandez and Ibanez, Christoffel words as extremal structures in Collatz dynamics, arXiv:2607.24844 (July 24, 2026, abstract reviewed), and the rearrangement paper at https://rstation.ai/problems/collatz/papers/4 . No novelty claim for the extremum. The purpose is to quantify its deficit using the arithmetic of anchors, without assuming a bounded global prefix-discrepancy width.

The Hamming distance r between w and v satisfies r<=2m, since every matched indexed odd contributes a shared one. The converse is false even up to a fixed small factor: w=111010101000, v=101010101010 (n=12,s=6) has r=2,m=5, with w already centered-minimum aligned. More generally w obtained from the alternating reference of length 2s by moving its last one (at 2s-2) to index 1 has r=2 and m=s-1 for s>=2; every prefix still dominates the mechanical count. This also illustrates why a bound on m alone cannot be called a stronger Hamming-distance theorem.

## 2. The anchor carry cap

Let U be the set of the s-m *unmoved indexed* odd positions, i.e. j_k=t_k. At such a position i=t_k the centered prefix deviation is k-si/n in [0,s/n), hence strictly below one. All centered deviations of w are nonnegative, including on its cyclic extension (the deviation repeats with period n). Therefore a prefix of any length j in the rotation at i has odd count S'_j with S'_j-sj/n> -1. For an odd position j its carry monomial obeys

    2^j 3^(s-1-S'_j) <= 2^j (3^s)^(1-j/n) <= 2^n.

Thus at every anchor

    0 < H_i <= s 2^n.                                 (2)

This is a *local* cap, independent of the largest centered prefix deviation elsewhere. It is not asserted at all positions. At the centered-minimum origin the stronger cap F<=s 2^n/3 follows from S_j>=sj/n (or directly for v).

## 3. Compare anchors at one mechanical lag

Choose d in (0,n) with sd=1 mod n for coprime clocks, or d=n/gcd(n,s) otherwise. As in Near-mechanical-denominators.md, the reference v and its d-rotation differ in R=2 positions in the coprime case and R=0 otherwise. Let M>0 count parity mismatches between w and its d-rotation. Triangle inequality gives M<=2r+R<=4m+2. The two reference odd sets intersect in s-R/2 positions; deleting at most m from each to retain anchors leaves

    B = #{i: i and i+d are both in U} >= s-2m-R/2.

For any ell>=0, at most ell*M cyclic start indices have a parity mismatch within their first ell comparisons: each mismatch is charged by at most ell start positions. No assumption of independence, and no multiplication of overlapping probabilities. If s-2m>=2, choose

    ell = floor((s-2m-2)/M).

Then ell*M<=s-2m-2<B. There is a start i with both anchors and an equal parity run of length at least ell. Subtract the two affine recurrences for that run as in Near-mechanical-denominators.md. Coprimality of powers of 2 and 3 and the distinct rotated carries show

    G 2^ell <= |H_i-H_(i+d)| < s 2^n,
    Q > (delta/s) 2^ell.                              (3)

This is a new denominator certificate with no global discrepancy penalty. It may be weaker than the previous global certificate if the longest agreement starts are not anchors, and it gives no certificate when too few anchors remain. One can use the actual maximum agreement over anchor pairs in place of ell; the finite tests below compare that exact variant to the earlier global certificate.

Set L0=1+log_2(s Q/delta). Then (3) implies ell+1<L0, hence

    s-2m-2 < M L0 <= (4m+2)L0.
    m > (s-2-2 L0)/(2+4 L0).                         (4)

If s-2m<2, the last inequality holds trivially as its right side is smaller than (s-2)/2. In the eligible case the stronger necessary inequality s-2m-2<(2r+2)L0 retains the distinction between the two defect measures.

## 4. Consequences for putative primitive integer cycles

For Q=1 the standard two-logarithm lower bound used in Near-mechanical-denominators.md gives delta>=c n^(-C), so L0=O(log n). Also s>=n/2: each odd step of a positive integer trajectory has ratio at most 2, each even step ratio 1/2; on a cycle their product is one. Consequently, for every hypothetical unbounded family of primitive positive integer cycles,

    m=Omega(n/log n).                                 (5)

This is an unconditional asymptotic bound on indexed displacements from the centered-minimum mechanical extremum, not on Hamming distance. If m<=s/4 along a family, the stronger inequality with r instead gives r=Omega(n/log n) even without a global discrepancy bound. Otherwise the cycle is already far in indexed displacement. More directly, for all such cycles combine (1) and (4) to obtain an effective, though coarse, stability inequality on the maximum possible minimum of a cycle.

For near-resonant clocks 3^s>=2^(n-1) (equivalently delta<=1/2), using F<=s 2^n/3 in (1),

    min_i H_i/D <= (F/D) [1-m/(8s)].

Together with (5), the minimum of any hypothetical near-resonant integral cycle must lie below the classical mechanical extremum by a relative gap Omega(1/log n). This is a new necessary exclusion region near the extremal minimum, not a contradiction with the known lower bounds on all cycle minima. Without the near-resonance assumption the proved relative gap has factor 3^s/2^n, which may be very small; do not remove it. No result forces a general cycle to attain the forbidden region.

For arbitrary positive rational primitive words (4) also bounds the denominator if indexed displacements are sparse. A fixed m and s proportional to n forces Q exponentially large, via (3); unlike previous Hamming-defect estimates this certificate uses local caps rather than a global discrepancy. It does not identify the denominator of an observed state on an open path.

## 5. Reproducible finite checks and limitations

    node experiments/mechanical_stability.js > reproduced.json
    diff -u experiments/mechanical_stability_results.json reproduced.json

Executed all nonconstant words through length 13, with primitive positive-clock filter, and seeded perturbed upper mechanical words through length 2048. Results: 13,723 retained words (106 nonprimitive skipped); 154,473 ordered-position tests, 13,723 loss tests, 304,752 carry rotations, 58,139 anchored caps, 17,046 exact anchored agreement divisibilities, 2,084 eligible words/certificates, 41 excluded from integrality by the simple ell formula. In 1,468 eligible words the actual longest anchor agreement gave a strictly stronger rational-denominator lower certificate than the earlier longest global run with global discrepancy cap; this is a comparison of lower certificates, not a count of additional integer-cycle exclusions. 2,498 words had near-resonant clocks. All assertions passed. The finite enumeration found the r=2,m=5 counterexample in section 1. No assertion that the asymptotic bound has been checked for all words, no cycle witness, no external theorem verification by these tests.

Prior art additionally includes Knight's 2026 balanced/high-cycle exclusion, and William C. Houze, Sharp Exit Bounds for the Critical Sturmian Parity Word of the 3x+1 Map (SSRN abstract dated October 26, 2026); related open-path approximation bounds are at https://rstation.ai/problems/collatz/papers/84 . These are reasons not to claim novelty for mechanical comparisons or the classical parity-cylinder arguments. Novelty of the indexed stability certificate remains unestablished.

Starting head 69df613 had no push-triggered run; comparison against 4943c31 has no Lean/workflow changes. Actual CI run 49475010441/job 152304345954 re-read, 1062 build jobs and 986 declarations audited within the standard allowlist, lint skipped. Local lean/lake unavailable. No new Lean verification. Next try to extract a weighted displacement upper bound from the actual coherent valley/minimum product, or adapt the anchored comparison to a small-seed open path without identifying its rational closure with its observed states. Neither scalar problem is solved.
