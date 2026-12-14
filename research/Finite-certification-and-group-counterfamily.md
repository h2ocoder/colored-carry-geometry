# Uniform finite rational-complement certification and a group-order counterfamily

December 14, 2026. Paper proofs with executed exact finite checks. No new kernel verification. Neither scalar problem is resolved. This note uses the preceding finite companion height result, and preserves the concurrent critical-growth distortion and scarcity results in 982dc22.

## 1. Uniform finite certification

Let T be the shortened Collatz map, T_q the integer numerator map with fixed positive odd denominator q, x>=1 a positive integer, and a/q a reduced candidate. Write

    b=ceil(log2 x), h=min{j>=0: |a|<=2^j q}, c_q=ceil(log2 q).
    C=(q/d)|<2,3> mod d|, for d|q with gcd(d,6)=1.

For d=1 use the trivial subgroup of size one, so C=q is always available. Define

    N=8b+6(h+C)+64,
    L=2N+max(b,h+c_q)+1.                                      (1)

**Theorem.** If the first L parity digits of x and a/q are complementary, then a/q=Omega(x) (the exact 2-adic parity complement); both trajectories repeat at the same indices i<j<N.

Proof. If the first N original states were distinct, the sufficient suffix L>=2N+b would give distinct companion states as in Finite-companion-height.md. The earlier distinct odd-rank bound and finite height budget then imply

    7N <= 34b+17ceil(log2(N+1))+27(h+C).

For N>=64, ceil(log2(N+1))<=floor(N/8): if m=floor(N/8)>=8 then N+1<=8m+8<=2^m, with the last inequality true at m=8 and preserved by induction. Therefore (39/8)N<=34b+27(h+C), impossible by (1).

There must be an original repeat x_i=x_j at i<j<N. Determinism makes the original tails equal, so the candidate companion parity tails agree for L-j digits. The local bound |T_q(v)|<=2 max(q,|v|) gives |a_l|<=2^(l+h)q for all l, and thus |a_i-a_j|<=2^(N+h)q<=2^(N+h+c_q). At j at least N+h+c_q+1 matching digits remain, so the verified small-difference finite parity injectivity (scalar_parity_prefix_eq_of_small_diff) gives a_i=a_j. The paired trajectory repeats and the observed complementary parity persists forever. Parity coding is injective on Z_2, so a/q=Omega(x).

Thus every FALSE rational candidate has its first mismatch at an index strictly less than L, equivalently v2(a/q-Omega(x))<L by the scalar parity isometry. This is an explicit separation estimate even if Omega(x) is irrational. With upper bounds on q and h, choose C=q and use a common L for the entire height box. No assumption that the candidate itself is eventually periodic, or that x is already known to converge, is required. This is a theoretical stopping rule, not necessarily faster than direct iteration: q can be enormous even in the ordinary basin. Without an independent height or denominator bound it cannot prove rationality or irrationality from a finite prefix.

## 2. Counterfamily to a relaxed linear group-order upper bound

**Theorem.** For every integer M>=1 there are complementary positive rational cycles of arbitrarily large primitive shortened period k, with an original real minimum in (M,4M), a nonintegral original, and complement odd count t satisfying 10000t<3693k, such that the companion's reduced denominator r has

    |G_r| >= (floor(k/8)+1)(floor(k/16)+1) >= k^2/128,
    G_r=<2,3> in the units modulo r.

Thus no uniform linear upper bound |G_r|=O(k) follows merely from positivity, a large original minimum, primitive period and the necessary odd-frequency restriction. Full original integrality would have to enter any such argument.

Proof. Put alpha=log2(3), irrational by unique factorization. For arbitrarily large s let k=ceil(alpha*s) such that

    1/(4M) < 2^k/3^s-1 < 1/(2M).                            (2)

The fractional parts of s*alpha, and every tail of that sequence, are dense in [0,1]; (2) selects a nonempty open interval of k-alpha*s in (0,1). Set t=k-s. As s increases, t/k tends to 1-log_3(2)<3693/10000 (also follows from 3^6307<2^10000). In particular both raw cycle denominators below are positive for sufficiently large s.

The binary word 1^s 0^t has the rational periodic point, at the start of its odd block,

    m=(3^s-2^s)/(2^k-3^s).

The classical affine periodic-point formula and parity coding give its prescribed word. Its odd block increases positive states, its even block decreases them, so m is its minimum. Equation (2) and (2/3)^s<1/2 imply M<m<4M. If m were an integer, its s consecutive odd steps would force 2^s | (m+1) by T^j(m)+1=(3/2)^j(m+1); hence m>=2^s-1>4M for sufficiently large s, a contradiction. The binary word has a single cyclic odd run and a single even run and is therefore primitive. Its rational orbit has minimal period k. The complementary word, rotated to the start of its own odd block, is 1^t 0^s and has the equally primitive rational point H/D with H=3^t-2^t, D=2^k-3^t.

Its reduced denominator satisfies

    r=D/gcd(D,H) >= D/H > 2^k/3^t-1 > 2^(k-2t)-1,

hence r>=2^(k-2t)>2^(k/4). (The last inequality follows from the frequency condition.) As r is coprime to six, all distinct positive integers 2^i3^j with 0<=i<=floor(k/8) and 0<=j<=floor(k/16) belong to G_r modulo r. These integers are <=2^(k/4)<r and distinct by unique factorization, so their residues are distinct. Counting them proves the theorem.

This is a counterfamily to a **relaxed** upper-bound strategy. It is not a counterexample to an upper bound which genuinely uses full original integrality, and does not disprove a superlinear bound. The earlier lower bounds for hypothetical integral originals remain unchanged.

## 3. Executed exact checks

Reproduce: node experiments/finite_certification_and_group_counterfamily.js

The function was executed in the JavaScript tool runtime with BigInt arithmetic, and its source and returned JSON saved as Git blobs 7563408916d7ca1eabc5d4729e404ac70444dd9b and 192414f739803bc3749a77adcf4d0f536d2b7df5.

For 70 seeds observed to reach the trivial cycle, reconstructed exact rational companions backwards and checked aligned returns. Tested 60,130 rational candidates (79 true, 60,051 false), checking every false candidate's cross-difference 2-adic valuation against L and independently iterating through its first mismatch (153,832 parity comparisons). Included 350 constructed false candidates matching exactly 8,32,64,128 or 256 digits; all failed before L. Coset capacity was smaller than the full denominator in 52,080 checks. True candidates were confirmed by actual aligned repeat, not by simulating a potentially enormous L. The logarithm and power inequalities were also checked. All assertions passed.

Counterfamily search through s=9616 using integer powers found 12 explicit pairs, three for each M=1,10,100,1000. The finite search allowed endpoints in (2) but directly checked strict minimum bounds in every sample. Verified the rational return words, nonintegrality, exact frequency and distinct-product bound, with 97,766 direct cycle phases. Largest sample: M=1000, k=15241, s=9616, t=5625, original denominator 15230 bits, companion denominator 15241 bits, |G_r|>=1816418. This is an exact lower bound on the group size, NOT computation of the entire group. All checks passed; the infinite assertion follows from the paper proof.

## 4. CI, prior art, and next step

Actual failed run 49290909835 (job 151657803276) showed an unknown identifier scalar_parity_prefix_dvd. Commit 5affd6e fixed the missing import; actual run 49292564989 (job 151663512452) succeeded with 8,970 jobs and 329 audited declarations, including all four printed FiniteHeight theorems, standard axiom allowlist only. The concurrently committed 982dc22 contains no Lean source changes. No new Lean source in this iteration; the new finite certificate and counterfamily are not kernel-verified. Local Lean/lake are unavailable; manuscript revised but not compiled.

Classical prior art: Monks and Yazinski, The autoconjugacy of the 3x+1 function, Discrete Math. 275 (2004), 219–236, DOI 10.1016/S0012-365X(03)00125-0; Lagarias, The set of rational cycles for the 3x+1 problem, Acta Arith. 56 (1990), 33–53. The explicit certification bound and group-order counterfamily are elementary applications; novelty has not been independently established.

No independent upper bound under full integrality was obtained. Next formalize the uniform finite certification bridge from the verified arithmetic and seek a genuinely integrality-sensitive condition, such as constraints on odd-run lengths or the original carry quotient. Preserve the concurrent critical-growth work and avoid duplicating it. Neither scalar divergence nor nontrivial positive cycles has been resolved. Main remains untouched.
