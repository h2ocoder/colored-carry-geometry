# Parity mismatches through unrestricted height changes

14 December 2026. [Manuscript §14](../paper/colored_carry_geometry.tex) contains the proofs. These are research results for independent review. Neither scalar Collatz problem is resolved. No priority claim.

## 1. Which residence restriction was removed?

Take the shortened positive integer map $T_Q$ with fixed positive odd $Q$. The ordinary problem has $Q=1$. Compare $x_t=T_Q^t x$ and $y_t=T_Q^t y$ with $x_N\ne y_N$. This includes two stretches of one nonrepeating trajectory at an arbitrary lag. Write
$$
 m_N=\#\{t<N:x_t\not\equiv y_t\pmod2\},\quad
 s_N=\#\{t<N:x_t\equiv y_t\equiv1\pmod2\}.
$$

The [earlier theorem](Three-windows.md#5-comparing-successive-times-on-a-single-orbit) gave two consequences in a fixed-ratio height band. They have different answers when that band is removed.

* **Mismatch count, no floor.** With any upper bound $2^J$ on the input heights, $J\to\infty$ and $N/J\to\infty$, we have $m_N J/N\to\infty$. The comparison can include arbitrarily deep falls and recoveries. The underlying local theorem only charges the two initial integers and does not need a subsequent cap.
* **Mean number of common initial bits.** For distinct, nonrepeating positive stretches under the same cap, $\sum_{t<N}v_2(x_t-y_t)=o(NJ)$ if, for every $\delta>0$, only $o(N)$ positions start a $J$-step interval where either log height oscillates by more than $\delta J$ bits. This permits unbounded drift in the ratio. The mean estimate with no control on frequent large oscillations remains open.

These statements have deterministic quantifiers. The first does not imply the second just by counting mismatches. A binary comparison string can have many mismatches concentrated on half of the time interval while the other half consists of long agreement runs separated by single mismatches. Neither result implies positive mismatch density.

## 2. One common carry and two independent outputs

**Theorem 14.1.** Put $r=\log_2(3/2)$. For every fixed $M$ and $\epsilon>0$, if $m_N\le M$ then
$$
 N-rs_N\le\log_2(xy)+\epsilon N+O_{Q,M,\epsilon}(1).
$$
The constants are ineffective. Consequently, for each fixed $M$ every sufficiently long nonmerged comparison of length at least $5\log_2(\max(x,y)+Q)$ has more than $M$ mismatches, taking the threshold large enough. The latter, weaker statement follows since $1-r>2/5$ by $3^5<2^8$.

### Proof audit

The detailed argument is in the manuscript. Here are the checks that matter most.

1. **Fix dimension first.** A hypothetical violating sequence has $N\to\infty$ and $xy\le2^N$. Cut at the at most $M$ single mismatch steps. For each common run, on a subsequence its odd count is fixed or tends to infinity. Split fixed-count runs into their individual odd steps and all-zero strings. The list of block types is now fixed on a subsequence. The dimension need not be bounded by a single small number across all subsequences. It is fixed before every application of the external theorem.
2. **Account for the shared input.** In a common block starting at $t_j$, of length $l_j$ and odd count $k_j$, both carries equal $C_j$. We have $C_j+2^{l_j}\le 2^{l_j}(3/2)^{k_j}$. For a mismatch put $C_j=1,k_j=0$. Set $u_j=\sum_{i\ge j}k_i$. The source vector consists of $3^{s_N}x,3^{s_N}y$ and one $Z_j=2^{t_j}3^{u_{j+1}}QC_j$ per block. The boundary forms $2^{t_j}3^{u_j}x_{t_j}$ and its partner evolve by adding $Z_j$ on a common block. On a mismatch only the odd side changes, by tripling and adding $Z_j$. Their coefficients do not depend on any block lengths.
3. **Allow all exceptional linear relations.** Work on a rational subspace $V$ of minimal dimension containing infinitely many vectors. At infinity and 3 take the earliest independent source forms. At 2 take the latest independent forms among sources and boundaries, giving each form its known dyadic time. The selected early components are integer coordinates on $V$, and the late basis is expressed by fixed rational linear forms. A zero coordinate on an individual sample already makes the local product zero.
4. **Check a cut.** For $t_j<t\le t_j+l_j$ let $W$ be the span of the source forms through block $j$ on $V$. The early basis has $\dim V-\dim W$ elements at time at least $t$. All candidates at time at least $t$ span the quotient by $W$ and their span meets $W$ in at least the two output forms' joint rank $b_j$. The greedy late basis therefore gains $b_j$ counts over the early one at this cut. Summing gives a gain of at least $\sum b_jl_j$ bits. The ordering within ties is immaterial.
5. **When is the rank two?** A common run forces $3^{k_j}$ to divide the difference of the outputs. If $k_j>v_3(Q)$ each output has valuation $v_3(Q)$, since the carry modulo 3 is contributed by the last odd bit alone. A fixed relation $aX+bY=0$ on those outputs forces $3^{k_j-v_3(Q)}\mid a+b$. For $k_j\to\infty$ this is impossible unless $a+b=0$, which would force merging. Thus $b_j=2$ on these runs. On the remaining blocks positivity gives $b_j\ge1$, sufficient because the carries are zero or one. This argument is about a fixed relation on the entire subsequence. Any one integer pair lies on a rational line.
6. **External input.** At infinity and 3 the powers of three in the selected coordinates cancel. The powers of two cost the early time sum. At 2 the late time sum is saved. The product of local absolute values is at most a constant times $xy\,2^{-N+rs_N}$. We checked [Schlickewei's theorem as stated by Evertse, Theorem 4, p. 231, (17)](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf#page=8) with field $\mathbb Q$, places $\infty,2,3$, and independent lists of fixed rational forms. The norm is $\le2^{O_Q(N)}$. An exponential violation gives finitely many proper subspaces of $V$, contradicting minimality. No primitivity condition on the input vector is needed.

**Failed shortcut.** The starts $2^k,3\cdot2^k$ have common word $0^k1$ and end at $2,5$ for $Q=1$. The carry $2^k$ grows, the output line is fixed, and the odd count is one. Treating every long block as rank two fails. Also $3,10$ merge to 5 immediately, so omitting the terminal distinction admits just one mismatch forever. The additive error cannot simply be dropped. For $Q=1$, starts $1,9$ have $m_8=1$, $s_8=4$ and distinct outputs $1,10$, but $2^8>9(3/2)^4$.

## 3. Individual trajectories and primitive cycles

Put $h_t=\log_2(\max(x_t,y_t)+Q)$. Its one-step changes are at most one in magnitude. For every fixed $M$, each sufficiently long subinterval $[a,b)$ with at most $M$ mismatches satisfies $b-a\le5h_a$. The simple cap result uses consecutive $6J$-step tests and then lets $M$ grow.

**No global cap.** For fixed nonmerging paths with $h_t\to\infty$, Theorem 14.1 also gives
$$
 m_N\bigg/\sum_{t<N}\frac1{h_t}\longrightarrow\infty .
$$
After a fixed transient, partition at every $M$-th mismatch. For each piece $[a,b)$ and every suffix, $b-t\le5h_t$ including short suffixes. This implies $h_b+b-t\le11h_t$ and bounds its reciprocal sum by $11(\log11+\log h_a-\log h_b)$. The endpoint terms telescope. The proof needs the order of limits $N$ first, then $M$.

**Lags varying with $N$.** If $N/h_0\to\infty$, the mismatch count divided by $\log(N/h_0)$ tends to infinity. Use disjoint intervals $[a,12a)$ from $a$ of order $h_0$ or the fixed threshold, whichever is larger. Since $11a>5h_a$, each costs more than any fixed $M$ for sufficiently large $a$. On a single nonrepeating orbit at lag $\ell=o(N)$ this gives $m_N/\log(N/\ell)\to\infty$. In particular, a period at most $N^{1-\delta}$ cannot fit the first $N+\ell$ bits with $O(\log N)$ edits. With polynomially bounded height, the stronger $m_N=\omega(N/\log N)$ holds uniformly for $1\le\ell\le N$.

**Cycle consequence, no even-run restriction.** For any family of primitive positive cycles of fixed $Q$ with periods $n\to\infty$, let $w$ be the parity word and $\rho$ cyclic rotation. Corollary 14.4 gives
$$
 \min_{1\le j<n}d_{\rm Ham}(w,\rho^j w)/\log n\longrightarrow\infty.
$$
A polynomial bound on the minimum $u$ follows from $0<n\log2-s\log3\le Qn/(3u)$ and the classical Baker--Wüstholz lower bound for a nonzero linear form in logarithms with fixed algebraic bases $2,3$ and integer coefficients at most $n$ in magnitude. The linear form cannot vanish by unique factorization. No numerical constant or finite verification limit is used. Compare the more specific Rhin estimate used in the previous cycle work. If one shift had $m=O(\log n)$ errors, start at the minimum and bound the shifted value by $u\,3^{m/2}\exp(Q(1+\log n)/3)$. Indeed the ratio of shifted and unshifted heights is at most one somewhere, the discrepancy of odd counts on any arc is at most $m/2$, and the correction sum uses distinct integers. Thus both starts have $O_Q(\log n)$ bits. They never merge, and the preceding varying-start result is incompatible with $m=O(\log n)$. This is a structural condition on hypothetical large cycles, with no effective cutoff.

## 4. A test against the elementary first-disagreement argument

This is a **symbolic counterfamily to the sufficiency of weaker tests**, not an integer counterexample to Collatz.

Let $k$ grow, $L=16k$, $B=2^k$. Make two consecutive halves of $B$ blocks, each of length $L$. In both halves prescribe the odd count of block $i$ as
$$
 w_i=\lfloor p(i+1)L\rfloor-\lfloor piL\rfloor,\quad p=\log_3 2.
$$
Each block starts with the marker 000001, then the $k$ binary digits of $i$ encoded by 01 or 10, then one encoded bit distinguishing the two halves, then a 1. Finish with $(10)^d1^{e-d}$ where $d=L-w_i-5-(k+1)$ and $e=w_i-2-(k+1)$. For large $k$, $d>0$ and $e-d\ge L/5$. Five zeros occur only at a marker. Every $2L$-factor contains a complete marked block, whose label determines its absolute position. Hence all such factors are distinct. In particular different positions cannot agree for $2L$ steps if that many are available. Each individual $2L$-word can be realized from a positive integer in $[2^{5L},2^{5L+1})$ by parity coding.

For any real start in this interval, formally following the prescribed affine branches gives heights between $2^{3L}$ and $2^{7L}$ for large $L$. Indeed $|s_t-pt|\le L+2$ at every prefix by telescoping full blocks. The carry divided by $3^{s_t}$ is at most $2BL\,3^{L+2}$ by the carry formula, negligible relative to the start. The final run of ones in each block forces an upward log excursion of at least $(L/5)\log_2(3/2)$ bits. Thus the local oscillation restriction in §5 below can fail often.

Suppose a positive integer start of this size actually followed the entire word. At lag $BL$ compare $N=(B-1)L$ inputs, reserving the last block so that the terminal states must differ since their following words differ. We have exactly $2(B-1)$ mismatches. With $J=7L$, $m_NJ/N=14$ despite $N/J\to\infty$. This violates Corollary 14.2 for sufficiently large $k$. Bounded peak and first-disagreement tests alone do not give this exclusion. No claim is made that all other arithmetic tests pass.

## 5. Mean agreement with unbounded drift

[Theorem 14.5](../paper/colored_carry_geometry.tex) proves the second statement in §1. The difficulty is that equal-length gaps can have different odd counts, so simply subtracting the two coordinates scaled by their actual powers of three can lose dyadic agreement.

Take $K$ fixed rows $2J$ apart, with a further $J$ steps available, and log oscillation $o(J)$ separately on both paths over the segment. The key claim is a total agreement budget $(2+o(1))J$ for these rows, compared with the earlier separate allowance per count difference. Passing to a subsequence, retain only rows whose dyadic agreements divided by $J$ have positive limits. From each retained row to the last, let $e_i$ be the difference in odd counts. Then $e_i=o(J)$ by the log product and the harmonic bound on each distinct stretch. Normalized carries are $2^{o(J)}$. Initial halvings at any retained row give $v_2(x_i)=o(J)$.

To keep the linear forms fixed, take bounded nonnegative integer combinations of the $e_i$ as additional exponents of three. On a subsequence, identify combinations differing by a fixed constant. At adjacent coefficient bounds $j,j+1$, the numbers of classes can have ratio arbitrarily close to one, since growth in the bound is polynomial at fixed dimension. Use representatives $A,B$ from such a pair. At row $i$, adding $e_i$ injects $A$ into $B$ modulo fixed constants. This aligns all the first path's columns at 2 with columns of the second, using only fixed rational coefficients. At infinity use the first entry and successive differences in each column. At 3 use the coordinates.

A violation makes the product small enough for (17). For an exceptional relation use its **first** occupied row. All later rows vanish modulo $2^{2J}$ after removing the common dyadic factor. The powers of three within the row differ by $o(J)$ in the exponent, so after removing a common unit the combined coefficients have magnitude $2^{o(J)}$. At least one is nonzero by dominance among representatives whose differences escape to infinity. The congruence is an equality by size. Long dyadic agreement and $v_2(x_i)=o(J)$ then force the coefficients to sum to zero and the states to coincide. This rules out the exceptional relations.

The manuscript partitions all time classes modulo $2J$ into lists of fixed length $K$. The local oscillation hypothesis discards only $o(N)$ starts per fixed $K$ and yields the normalized limit superior at most $2/K$. Only after that limit is $K$ increased. This does not give the same conclusion when deep drops and recoveries occur on a positive fraction of all local windows.

## 6. Reproduction and scope

Run from the repository root with assertions enabled.

~~~sh
python3 experiments/agreement_budget.py > /tmp/agreement.json
diff -u experiments/agreement_budget_results.json /tmp/agreement.json
python3 experiments/drifting_rows.py > /tmp/drifting.json
diff -u experiments/drifting_rows_results.json /tmp/drifting.json
cd lean
lake build
lake env lean Audit.lean
lake env leanchecker -v ColoredCarry
~~~

* [Agreement tests](../experiments/agreement_budget.py) and [output](../experiments/agreement_budget_results.json). Direct iteration and jumps to the first disagreement matched for 523,770 pairs, all $1\le x<y\le1024$ with $y>4$, up to eight mismatches or merging. At $J=10$ the largest exact-one-error horizon was 18 at $(297,937)$ and the exact-eight-error maximum was 38. These are finite maxima. The script also checks the symbolic construction at $k=4,\ldots,9$.
* The same script groups histories by ordered block types and computes exact rational ranks across the examples. Among 7,110 groups containing 32,338 histories, 6,937 had a proper span and 3,596 common blocks had dependent outputs. The two-basis cut comparison held throughout. In 11,528 samples an early coordinate vanished, making the local product zero. The remaining products were checked by integer arithmetic. These sample ranks do not determine the exceptional subspaces of an asymptotic countersequence.
* [Drift and rotation tests](../experiments/drifting_rows.py) and [output](../experiments/drifting_rows_results.json). Across 2,269 lag comparisons on trajectories of 27, 871, 6171, 77031 and 837799, 4,909 rows had unequal counts and naive subtraction lost bits on 766. All 63,532 aligned dyadic checks and 111,552 real difference identities passed. This finite test uses exact exponent alignment with an enlarged finite interval. The bounded-class argument is on paper. Enumerating positive primitive rational cycles through period 15, up to rotation, gave 3,899 cycles and 50,119 nonidentity shift checks. The denominator varies here. The experiment checks the finite ratio inequality and does not test a limit at fixed $Q$.
* [AgreementBudget.lean](../lean/ColoredCarry/AgreementBudget.lean) verifies common carries, the scaled carry estimate, the ordinary-map endpoint obstruction to small fixed rational relations, and summation conditional on individual cut gains. The dimension count, Subspace Theorem, logarithm bound and asymptotic deductions are outside Lean. The [actual CI job at 4c30632](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49421998752/job/152124551502) completed 1,057 build jobs and audited 842 declarations against the standard allowlist. Local kernel replay passed on 26 modules including the root.

The main outstanding issue for a proof of divergence exclusion is the size of the loss. Even $\omega(N/\log N)$ mismatches can have zero density. Multiplying the paired mass by a separate mismatch saving at each window also risks charging the same observations repeatedly. A proof needs an independent accounting across overlapping windows or another arithmetic obstruction.
