# Entropy-height duality and two-sided arithmetic clocks

Research extension, December 2026. Elementary proofs and exact finite checks; not peer reviewed or kernel checked. Companion to [Period locking and Weyl twists](Period-locking-and-Weyl-twists.md). No claim of novelty in the general Collatz literature and no proof of the scalar conjecture.

## 1. Full colored coding and binary fibers

Let E=Z[omega], omega^2+omega+1=0, and E_2=Z_2[omega] identified with Z_2^2 in integer-pair coordinates. Use the same four branches of the manuscript: c=0 is halving, c=1,2,3 are multiplication by 3/2 followed by the correction u_c/2, where u_1=1, u_2=omega, u_3=omega^2. Write u_0=0 and m_0=1, m_1=m_2=m_3=3.

Every inverse branch g_c(y)=(2y-u_c)/m_c is defined on all E_2, maps onto exactly one residue class modulo 2, and contracts the 2-adic metric by 1/2. This follows since the multiplier m_c is odd and g_c(y)=u_c modulo 2. Composing inverse branches proves that each colored prefix of length k is a unique residue class modulo 2^k E_2. The full color itinerary map Q is an isometric homeomorphism to the four-symbol one-sided shift with the prefix metric. This is the natural higher-rank analogue of the familiar scalar parity conjugacy; related background: Bernstein-Lagarias, *The 3x+1 conjugacy map* (1996); Kionke, *A geometric approach to divergent points of higher dimensional Collatz mappings*, https://arxiv.org/abs/1511.05893. We have not established novelty relative to all such extensions.

For a fixed infinite binary itinerary w (zero = even, one = any nonzero color), write s_k for the number of ones in its first k positions. Its fiber X_w in E_2 has exactly 3^s_k allowed residue classes at depth k; a 1 digit permits three children and a 0 digit one. Give E_2 the ultrametric d(z,z')=2^(-min(v2(a-a'),v2(b-b'))). Then

    dim_H X_w = liminf_k (s_k/k) log_2(3).

Proof: the depth-k cover has 3^s_k balls of diameter 2^-k, giving the upper bound by a subsequence approaching the lower limit. For the lower bound put the uniform independent measure on allowed color choices. Every allowed depth-k cylinder has mass 3^-s_k. For every exponent d smaller than the displayed lower limit, this is at most a constant times 2^(-k*d) at every depth. Balls in this ultrametric are cylinders (up to scale), so the mass distribution principle gives the lower bound. The dimension formula also covers eventual all-zero words.

Define the finite-depth fiber exponent d_k=(s_k/k)log_2(3). The forward real multiplier satisfies exactly

    log_2(3^s_k/2^k)/k = d_k-1.

Thus the lower real logarithmic growth rate of the homogeneous part is (dim_H X_w-1)*log(2). The critical dimension 1 is specific to the equality between the odd multiplier 3 and the number of available nonzero colors 3. For arbitrary orbits this is not a statement that full real orbits grow at precisely the homogeneous rate. The later [growth distortion theorem](Critical-growth-distortion.md) proves equality of lower and upper actual and homogeneous logarithmic rates for nonperiodic rational-coordinate orbits, with an explicit finite packing bound.

## 2. Critical-dimension theorem for rational states

**Theorem.** If dim_H X_w<1, every point of X_w whose two coordinates are rational (and 2-adically integral) has an eventually periodic F-orbit. In particular an aperiodic binary itinerary of dimension <1 has no rational points of E_2, and any non-eventually-periodic integer orbit has binary-fiber dimension >=1.

Proof: write S_k=s_k log(3)-k log(2), S_0=0. The dimension assumption means liminf S_k/k<0. Choose eta>0 with S_k+eta*k unbounded below. There are infinitely many increasing strict record minima t of this tilted sum. For every j<=t, S_t-S_j<=-eta*(t-j). The exact affine expansion is

    z_t = exp(S_t) z_0 + (1/2) sum_(i=0)^(t-1) u_i exp(S_t-S_(i+1)),

where u_i=0 on an even branch, a root of unity on an odd branch. In the coordinate max norm ||u_i||<=1, hence at every record minimum

    ||z_t|| <= exp(-eta*t)||z_0|| + 1/(2*(1-exp(-eta))).

If the initial point has rational coordinates with common odd denominator q, all subsequent points lie in q^(-1)E: each selected numerator is divisible by 2 in E after putting the expression over q, by the parity rule. Thus the uniformly bounded set of block states contains only finitely many points. Infinitely many visits to it force a repeated state and determinism gives eventual periodicity. This proves the theorem. It uses the same finite-return principle that underlies elementary odd-frequency restrictions in scalar Collatz; the contribution here is its precise connection to the dimension of the full colored fiber.

**Uniform cardinality bound.** For any 0<eta<(1-dim_H X_w)*log(2) and C=1/(2*(1-exp(-eta))), the number of integer points in X_w is at most (2 floor(C)+1)^2. For a finite set of distinct such initial points, use a common sufficiently late tilted record time to make their max norms less than floor(C)+1. The common binary-prefix order-separation lemma proves the map at that time is injective on this finite set: a strict difference in some coordinate persists. The image lies in the integer box of radius floor(C). Since the bound is independent of the finite set, it bounds the full fiber. The same injectivity argument is not asserted for rational coordinates with fixed odd denominator: small rational differences can be reversed by the corrections.

More specifically, if w is eventually periodic with a contractive periodic tail, every integer point in X_w is periodic from the start of that tail by period locking and the bounded-tail corollary. Injectivity on a common finite binary prefix bounds the cardinality by the number of integral periodic candidates of the tail word. None of these bounds prove that a specific integer's binary fiber is subcritical.

**Haar vs arithmetic:** Haar-typical E_2 points have odd frequency 3/4, since the full colored code is uniform Bernoulli on four symbols. Their binary fibers have dimension (3/4)log_2(3)≈1.18872. On a scalar axis the induced one-dimensional Haar measure has odd frequency 1/2, giving ambient colored-fiber dimension (1/2)log_2(3)≈0.79248 for those itineraries. These are measure statements, not statements about a generic positive integer orbit. The rational and integral points are countable Haar-null sets.

## 3. Two-sided valuation clocks

For the three scalar axes, define signed transverse integer coordinates x_1=b, x_2=a, x_3=a-b. These vanish on the corresponding color axis (1, omega, omega^2). Off axis they are all nonzero throughout the orbit. At an even step, x_j becomes x_j/2. At an odd step of color j, x_j becomes 3*x_j/2. At any other odd step, x_j becomes (3*x_j+epsilon)/2 with epsilon in {-1,1}. This is immediate from the four-branch coordinate table.

At any off-axis integer state, x_j is odd precisely when the current step is a nonzero color different from j. While it is even, its valuation at 2 decreases by exactly one each step, because the numerator's multiplier is 1 or 3 with no additive term. Therefore:

    v2(x_j at i) = L_j(i),

where L_j(i) is the number of future steps preceding the first nonzero color different from j. This first such step necessarily exists, since x_j is a nonzero integer. This is an exact forward-clock theorem for all off-axis integer orbits.

For a periodic off-axis orbit, each j has a different nonzero color somewhere in its period (if every nonzero step had color j, the affine carry would be on axis j, forcing the entire periodic point onto the axis). After an odd step of a color different from j, v3(x_j)=0, since 2*x'_j=3*x_j+epsilon. At color j it increments by one and at an even step it stays constant. Consequently

    v3(x_j at i) = R_j(i),

where R_j(i) counts color-j odd steps strictly before phase i, back to but not including the most recent nonzero step of another color, reading the period cyclically. The same backward formula holds on an arbitrary integer orbit after that most recent transverse step has occurred, but no past-history assertion is made for initial states without such a step.

Thus for off-axis periodic points

    x_j(i) = ±2^L_j(i) * 3^R_j(i) * u_j(i), gcd(u_j(i),6)=1, u_j(i)>0.

The exact valuations determine the 2,3-primary part of every distance to a Weyl wall. Long forward and backward stretches in the same color force a large nonzero transverse gap. Zero gap (a scalar point) is the singular exception: no transverse correction ever occurs.

## 4. A cycle sieve without evaluating the colored carry

For a colored cyclic itinerary of length k and s odd steps, set D=2^k-3^s and M=|D|. For each phase i let H_i be the scalar carry of its rotated binary itinerary. At an integral periodic point, every gap magnitude satisfies |x_j(i)|<=H_i/M, because the corresponding linear functional on each unit correction has absolute value <=1, and the carry triangle is the weighted sum of these corrections divided by D.

Put l_j=2^L_j*3^R_j, and sort these three lower bounds l_(1)<=l_(2)<=l_(3). The magnitudes of b,a,a-b have one largest equal to the sum of the two others, so every integral off-axis periodic point obeys

    M * max(l_(3), l_(1)+l_(2)) <= H_i

at EVERY phase i. The choice of largest actual gap need not agree with the largest lower bound: the inequality still follows since the sum of any two lower bounds is at least the sum of the two smallest. A stronger finite local feasibility test checks for three positive magnitudes <=floor(H_i/M) with exactly their respective v2,v3 values and one equal to the sum of the other two. It can be implemented by checking the finite sets {l_j*u: gcd(u,6)=1, 1<=u<=floor(H_i/(M*l_j))}.

These are necessary conditions, not sufficient conditions. They require only the binary carry and color schedule, rather than the actual colored carry. It is an independent prefilter for multicolor cycles; no claim of improved runtime over direct modular carry counting is made. The lower bounds apply to both D signs. Monochromatic (scalar) candidates are not tested by this sieve because one gap is zero.

## 5. Exact finite checks

Standard-library Python experiment executed in the available container, no external packages. Full colored coding was verified by direct iteration of every residue pair modulo 2^k for k=1,...,7 (21,844 starting residues total); the 4^k colored prefixes are distinct and every binary fiber has size 3^s. For each of the four cells below all multicolor words were tested first using the clock filter, then by the independent exact colored carry divisibility test. Every integral periodic point was iterated and both valuations checked at all three transverse coordinates and every phase.

| k,s | multicolor words | pass minimum-H phase | pass all clock inequalities | pass exact local gap test | integral |
|---|---:|---:|---:|---:|---:|
| 3,2 | 18 | 18 | 18 | 18 | 18 |
| 5,3 | 240 | 60 | 60 | 60 | 0 |
| 8,5 | 13,440 | 10,848 | 10,752 | 10,752 | 96 |
| 11,7 | 720,720 | 580,074 | 550,110 | 550,110 | 0 |

The exact local test did not eliminate any additional candidates in these four cells; it is potentially more restrictive but no benefit was observed. Total direct valuation checks: 4,932. All passed. There were 114 integral multicolor points. These are marked points, not primitive cycles. In the 8,5 cell 20% of the multicolor candidates are rejected by the clock bound; in the 11,7 cell 23.67%. Reproduce:
    python experiments/entropy_clocks.py > reproduced_entropy_clocks.json

## 6. A future rationality obstruction

**Follow-up, 14 December 2026.** The global letter-permutation question below is resolved in manuscript §8. The scalar restriction is still open. See the [research log](Backlog.md) for current Lean coverage and the distinction between these questions.

The full four-symbol shift admits a relabeling automorphism for each permutation sigma in S4. Pulling it back through Q gives a 2-adic homeomorphism commuting with F. The geometric S3 fixing zero is the familiar Weyl symmetry; permutations moving zero need not be geometric, and their rationality preservation is not known. If a full color itinerary is not eventually periodic and some symbol has upper frequency >1-log(2)/log(3), relabeling that symbol as zero makes the new binary-fiber dimension <1. By section 2 the relabeled point cannot have two rational coordinates. This applies regardless of whether the relabeled binary itinerary itself becomes eventually periodic, since its full colored code remains nonperiodic and any rational state of subcritical dimension is eventually periodic.

On a scalar axis only two symbols occur; for any nonperiodic scalar code at least one has upper frequency >=1/2. A rationality-preserving relabeling that sends that symbol to zero would contradict nonperiodicity. This recovers the flavor of the classical autoconjugacy approach rather than solving it (Monks and Yazinski, *The autoconjugacy of the 3x+1 function*, Discrete Mathematics 275 (2004), 219–236, https://doi.org/10.1016/S0012-365X(03)00125-0). The advantage of the four-color language is that it precisely locates the distinction between geometric Weyl symmetry and symbolic symmetry. It gives no new rationality preservation theorem.

## 7. Status and next target

The dimension theorem excludes aperiodic rational trajectories in subcritical fibers; the valuation clocks isolate the scalar boundary and yield a finite necessary condition for multicolor cycles. Neither settles the existence of aperiodic positive scalar orbits with critical or supercritical odd frequency, nor excludes primitive nontrivial scalar cycles. For the next pass, investigate whether arithmetic of full-code relabelings can certify rationality on selected scalar classes, and whether clock lengths can be linked to the sign-sensitive scalar carry. Both are open. No Lean compilation or independent review was performed. Original manuscript on main is unchanged.
