# Which decisions can a prime distinguish?

15 December 2026. [Manuscript §18](../paper/colored_carry_geometry.tex) gives the proofs. [Download the offline experiment](../experiments/prime_cuts.html) and use the prime buttons to compare observations. The new asymptotic results are paper proofs for independent review. No priority claim. Both scalar questions remain open.

## 1. A precise version of sharpness and weight

Write $a_i=x_i\bmod 2$, $2x_{i+1}=3^{a_i}x_i+Qa_i$, with $Q$ positive odd. The ordinary problem has $Q=1$. The difference between the two doubled candidate outputs is $z_i=2x_i+Q$. For odd $M$, knowing $x_i,x_{i+1}\bmod M$ distinguishes the branches unless $M\mid z_i$. Call those exceptions blind positions, with set $B_M$ and count $b_M$ among $n$ steps.

* **Sharpness on this trace** is $1-b_M/n$. The observed fraction can differ from its average.
* **Weight** is $\log_2 M$ bits of residue alphabet. For coprime moduli the weights add. Prime power $q^a$ contributes $a\log_2 q$.
* **Additional bits resolved by another prime** are $b_M-b_{Mq}$ for $q\nmid M$. The intersection $B_{Mq}=B_M\cap B_q$ charges each time once. Adding a prime later can only reduce its marginal gain. Primes with different weights can make identical cuts on a particular finite trace.

A complete residue trace has exactly $2^{b_M}$ compatible parity words over unrestricted positive starts. Each choice of the blind bits gives one dyadic cylinder, and the initial residue is combined with it by CRT. For the seed 192751 and the first 108 shortened steps this gives the following exact counts.

| Full trace modulo | Blind positions | Compatible words | Additional resolved bits |
|---:|---:|---:|---:|
| 1 | 108 | $2^{108}$ | 0 |
| 5 | 20 | 1,048,576 | 88 |
| 35 | 4 | 16 | 16 |
| 385 | 0 | 1 | 4 |

The four positions unresolved by 5 and 7 together are 36, 42, 54 and 58, indexed from zero. The initial residue alone leaves all words possible over the lifts. For each fixed initial residue the sum of $2^{b_M}$ over all possible traces is exactly $2^n$. Specifying the observations has to be paid for in any exclusion argument.

This changes the observable from the [earlier residue work](Residue-operators-and-visits.md) and the [related moving-prime note](https://github.com/h2ocoder/collatz/blob/dec60ad393f9a7de343993cf7399822baae5f1f3/research/orbits-on-spec-z/Prime%20Orbit%20Generic%20Boundary.md). Here the relevant congruence is $q\mid 2x_i+Q$ because the two branch outputs coincide there. A prime start, a prime value visited by a trajectory, and a prime used to observe a trajectory are separate questions.

## 2. The prime distribution calculation

**Theorem 18.2, averaged.** Take a uniform initial residue modulo $M$, independent bits with fixed one-probability $0<p<1$, and $\gcd(M,6Q)=1$. Let $M$ grow. If $n/M\to\tau<\infty$ then the number of unresolved decisions tends in law to Poisson with mean $\tau$. If $n/M\to\infty$ its ratio to $n/M$ tends to one in probability. The chance of full recovery tends to $e^{-\tau}$ in the first case and zero in the second.

For the product of all primes from 5 through $y$ excluding divisors of $Q$, the prime number theorem gives $\log M\sim y$ in natural logs. For fixed $0<\epsilon<1$ the recovery probability tends to zero at $(1-\epsilon)\log n$ and to one at $(1+\epsilon)\log n$. Within this transition one must use $n/M$, since the product jumps at each prime.

### Checks on the proof

1. Both branches are permutations. The blind residue is a single point. Uniform stationarity gives the mean, but does not make the observations independent.
2. The composition $(O\circ E)(E\circ O)^{-1}$ translates by $Q/4$. Conjugation by multiplication by four gives a translation by $Q$. Doubling a translation costs two more generators. All translations therefore cost $O(\log M)$ uses of the branches or their inverses. On mean-zero functions this bounds the inverse of $I-P$ by $O_p((\log M)^2)$ using the energy identity. The operator can be non-self-adjoint. The argument only bounds partial sums.
3. A return to the blind residue before or at $d=\lfloor\log_3 M\rfloor$ is impossible by the positive carry. From that residue any specified endpoint at step $d$ determines the carry, since $Q$ is a unit and the carry lies strictly between 0 and $M$. For each total odd count it determines the original dyadic word. The largest atom is at most $(d+1)\max(p,1-p)^d$. This spread is what makes the partial-sum error tend to zero.
4. For return probabilities $u_j$ the resulting discrepancy $\sup_r|\sum_{j=1}^r(u_j-1/M)|$ tends to zero. Summation by parts yields the variance estimate. The factorial moments use successive gaps between specified visits and the Markov property. No assumption about independent returns enters the proof.
5. For **prime starting integers**, take the bound on those primes to infinity first at fixed $n,M$. The prime number theorem in fixed progressions gives a uniform unit residue, an odd first bit and independent fair subsequent bits. The first observation can be blind with probability at most $1/\varphi(M)$. The distribution after the first step is diffuse enough for the same partial-sum estimate. The order of limits is essential. This argument also makes clear why the example of the periodic orbit of 1, perfectly resolved by every modulus $7^k$, is compatible with the averaged theorem.

## 3. Deterministic information on one trajectory

**The positive carry.** We have $2z_{i+1}=3^{a_i}z_i+Q$. Between positions $i<j$ the gap carry $C_{ij}$ is positive and at most $3^{j-i}-2^{j-i}$. Thus $\gcd(z_i,z_j)\mid Q C_{ij}$. In particular, if the same prime power is blind twice then it is at most $Q(3^{j-i}-2^{j-i})$. A large prime can miss only widely spaced decisions.

**Connection to [overlap](Overlapping-mismatches.md).** If $m$ parity bits differ between two stretches and $D$ residues differ in the corresponding traces including endpoints, then $m\le2D+b_M$ using the first trace. A hidden mismatch with equal residues at both ends is blind. Every other mismatched transition touches a discrepancy and each discrepancy can touch at most two transitions. This transfers the linear mismatch count of Corollary 16.3 to sufficiently large moduli under its polynomial visit hypothesis.

**Sparse lists of primes.** For a finite list $S$ count each prime's first occurrence freely. Further occurrences cost at most the sum over pairs sharing it. Their joint product at each pair divides that pair's carry times $Q$. Applied on short disjoint blocks this gives Theorem 18.3. For any $s=o((\log n)^{3/2}/\log\log n)$ primes, their exponent tuples take only $n^{o(1)}$ possible values outside $o(n)$ exceptions on a segment of $n$ distinct positive states. Equivalently for the counting argument one may use an arbitrarily small fixed power in place of $n^{o(1)}$. In particular almost all $z_i$ have a prime factor above any $B=o((\log n)^{3/2})$. If a basis of the prime rows were too small, its tuples could not distinguish all the distinct values. Thus the multiplicative rank is $\gg_Q(\log n)^{3/2}/\log\log n$, also on any fixed positive fraction of the positions.

**Exclusive primes.** In almost all consecutive length-$L$ windows with $L=\lfloor c_Q(\log n\log\log n)^{1/3}\rfloor$ for a sufficiently small constant, every position has a prime above $L^2$ dividing its own gap and none of the others. At positions of height at most $n^A$ the window can be as long as $L=\lfloor(\log n)^\beta\rfloor$ for $A\ge1,\ 0<\beta<(1+1/A)/2$. The new observation is that at a fixed position all potentially shared primes come from one product of **word-dependent carries**. This product is at most $Q^{L-1}3^{L(L-1)/2}$. Its list of distinct prime factors is short even for very high trajectories. A separate spacing bound discards large prime powers. No upper bound on the seed enters the first result.

**Higher powers.** If every $z_i$ in a window exceeds $\prod_{j\ne i}\gcd(z_i,z_j)$, each position has a prime whose exponent exceeds all the other exponents of that prime combined. Strict diagonal dominance gives multiplicative independence. This holds in all but $o(n)$ windows up to length $\lfloor c\sqrt{\log n}\rfloor$ for $c<\sqrt{2/\log 3}$. In the example $62,31,47$ the gaps are $125,63,95$. Prime 5 is shared, but its square appears at only the first position.

## 4. Counterexamples and limits

* For $Q=1$ a three-position window fails to have an exclusive prime at its first position precisely when $2x_0+1$ is a power of 3 or an odd power of 5. At exponent one for 5 the path $2,1,2$ repeats. This was an exception to the first version of the finite distinctness assertion. All odd exponents from 3 through 399 gave distinct triples.
* **Every finite parity word can have exclusive primes everywhere.** Theorem 18.7 gives a realizing positive seed of bit length at most $n+O_Q((\log n)^2)$ for every sufficiently long word of length $n$. For a chosen word, the gap at each time is an affine function of the free lift index. Divide its coefficients by their gcd before bounding divisibility probabilities. This prevents a fixed power of 3 from invalidating the uniform bound. Failure requires all prime factors of the reduced value to lie in a short predetermined list. A large listed factor or an intermediate divisor supported on that list is rare over the lifts. The union bound handles every position together.
* Thus even full rank and separate prime witnesses at every position permit arbitrary finite growth. To use these observations for descent one needs a constraint particular to a long continuation of a small fixed seed, or a way to obtain some residues without paying for their whole trace.

## 5. Reproducibility

Run from the repository root with Python assertions enabled.

~~~sh
for test in prime_cuts prime_windows prime_rank prime_threshold prime_lifts
do
    python3 -B "experiments/$test.py" > "/tmp/$test.json" || exit 1
    diff -u "experiments/$test"_results.json "/tmp/$test.json" || exit 1
done
cd lean
lake build
lake env lean Audit.lean
lake env leanchecker -v ColoredCarry
~~~

| Exact experiment | Observed result |
|---|---|
| [Traces](../experiments/prime_cuts.py) · [JSON](../experiments/prime_cuts_results.json) | 409,600 lifted classes in 345,487 trace groups, with $Q=1,5$. Checked all hidden choices and their weighted mass. Modulus 3 fails the uniform mean prediction. |
| [Window search](../experiments/prime_windows.py) · [JSON](../experiments/prime_windows_results.json) | 479,232 direct pair checks and 79,872 product bounds. Among 65,536 starts, 14 lacked an exclusive prime at the first position of a triple. On the trajectory of 27, 58 of 60 windows of length 12 lacked an exclusive prime at some position. The asymptotic theorem needs the length restriction. |
| [Valuation rank](../experiments/prime_rank.py) · [JSON](../experiments/prime_rank_results.json) | Integer elimination gave ranks 47, 108 and 286 on the first 70, 108 and 329 gaps from 27, 192751 and 837799 respectively. Directly tested the sufficient conditions at four lengths. |
| [Returns and starting primes](../experiments/prime_threshold.py) · [JSON](../experiments/prime_threshold_results.json) | Direct avoidance and renewal calculations agree exactly. At $n=M=1001$, recovery was 0.363937 for fair weights and 0.363543 for weight $5/8$, truncated to six decimals. At $M=385$ the 17,984 primes up to 200,000 had recovery 0.975645 at 8 steps and 0.564835 at 108 steps. The fixed-depth prime limits were 0.975846 and 0.748090. Parts per million are rounded down. |
| [Prescribed lifts](../experiments/prime_lifts.py) · [JSON](../experiments/prime_lifts_results.json) | All 10,880 combinations of $Q=1,3$ and words at lengths 6, 8, 10, 12 passed at the first candidate. Three 108-step words, including pure growth and pure halving, passed with 269-bit starts. Repeated gcd removal certifies existence of an exclusive prime above the threshold without factoring a large residual. |

[PrimeCuts.lean](../lean/ColoredCarry/PrimeCuts.lean) checks the branch test, hidden mismatch implication, positive affine carry and upper bound, the common divisor bound, and the integer product form of (28) for pairwise coprime moduli. Local kernel replay completed on 29 modules. [GitHub Actions at 1ed2ccb](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49470304763/job/152288679462) completed 1,060 build jobs and audited 938 declarations within the standard allowlist. The full trace count, probability theory, asymptotics and rank consequences remain outside Lean.
