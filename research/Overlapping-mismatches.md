# Counting a parity mismatch once

15 December 2026. See [manuscript §16](../paper/colored_carry_geometry.tex) for the proofs and [§5 below](#5-reproduction-and-verification) for verification scope. Both scalar problems remain open. The new asymptotic arguments are paper proofs for independent review.

## 1. What a single trajectory forces

For the shortened map $T_Q$ with fixed positive odd $Q$, let $a_i$ be the parity of $x_i$. A mismatch at lag $d$ means $a_j\ne a_{j+d}$. A window containing both indices can see that comparison. A hundred windows can see exactly the same comparison.

**Corollary 16.3.** Suppose $n$ consecutive positive states are distinct and at least $cn$ are at most $n^A$, for fixed $A,c>0$. For every fixed $C>0$, uniformly for every integer lag $1\le d\le C\log_2 n$, the segment has both $\Omega(n)$ mismatches and $\Omega(n)$ agreements for large $n$. This applies to a period of a primitive cycle under the same visit hypothesis. There is no constraint on heights between the low visits. The constants and threshold depend on the fixed parameters, including $Q$.

The [earlier argument](Agreement-budget.md) gives $\omega(n/\log n)$ mismatches under a polynomial cap, even for much longer lags when both compared stretches obey the cap. It remains useful for those lags and for unrestricted growth. Neither result assumes that an integer orbit has random parity.

**Local form, Theorem 16.2.** Fix $C$ and $0<\eta<1$. Except at most $2^{\eta J}$ times with $x_t\le2^J$ and the full two-sided window available, every lag through $CJ$ produces more than $\delta J$ mismatches within $[t-wJ,t+wJ)$ for suitable fixed $w,\delta>0$ and large $J$. The threshold is ineffective. Even choosing a different lag in each window, a *later index* of a comparison can be used at most $2wJ$ times. The union therefore has size at least
$$
 \frac{\delta}{2w}\big(V-2wJ-2^{\eta J}\big)
$$
for $V$ low visits. This is a statement about a set of times. It does not license choosing a forecasting law after seeing the future.

### Proof checks

* A short lag costs its first $d$ bits. Given these bits, the errors recover the whole word sequentially. For $d$ comparable to $J$, paying that header could consume the whole budget.
* For these larger lags choose $L=\lceil 2J/d\rceil d$. A mismatch at distance $L$ requires at least one bad link of length $d$. A link enters at most $L/d$ such chains across the entire window. This multiplier is bounded because the short lags were handled separately.
* Few errors imply that the log height changes over one block are nearly constant across phases and adjacent blocks. The log correction on any length-$L$ interval is $O_Q(\log L)$ by distinctness and positivity. Large positive drift would violate positivity far enough **before** the low visit. Large negative drift does so **after** it. Choosing a minimum in the central block now gives a local floor relative to the observed endpoints even if the path oscillates greatly inside each block.
* Extend [three-row recovery](Three-windows.md) to a fixed $K$ rows. For two histories compare endpoint differences after multiplying by powers of two and three that align consecutive rows. The norm is at most $2^{O_{C,K}(J)}$. At infinity use the first coordinate and consecutive differences, and at 2 and 3 use coordinate forms. The product is $\le 2^{-J}$. Checked [Evertse, Theorem 4, p. 231, (17)](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf#page=8) for the field of rationals. All three lists are fixed and independent. The integral vector is nonzero, and separate primitivity is unnecessary. The last nonzero coefficient in any fixed relation would force $2^B\le 2|b_i|(1+Q)$ despite $B\to\infty$. Here $L\ge2J$ is useful. The dimension and constants are fixed before the height limit.
* Pay for the first short prefix, the offset of the minimum, the lag, the odd counts and a **single** error array on disjoint prefix intervals. These determine the final observed state. Its offset is known, so distinctness within one trajectory gives at most one time per record. This last argument would fail if the same endpoint were freely counted on different trajectories.

## 2. A genuine contraction, and its limitation

The [paired law](Paired-windows.md) compares two different starts varying with odd strides in one lift parameter. For a true lag, once the first $d$ bits are fixed, lifting the start by $2^d i$ changes the later state by $3^s i$ where $s$ counts those initial ones. The first stride is even. The older bit is known before the newer bit splits. Transferring the paired normalization unchanged to this setting fails.

There is a reversible comparison on the actual word instead. At bit $i>d$ let $f_i=a_{i-1-d}\mathbin{\mathrm{xor}}a_{i-1}$, and set earlier flags to zero. Flip the current bit if the flag is one. This triangular map decodes in chronological order. For $p=\log_3 2$, give a word $a$ its Bernoulli counting weight $P(a)$ and let $Q_f(a)$ be the weight of the flipped word. At each split use the following unnormalized operator on functions of the prefix $v$.

$$
 (\mathcal K g)(v)=
 \begin{cases}
 (1-p)g(v0)+p\,g(v1),&f=0,\\
 \sqrt{p(1-p)}[g(v0)+g(v1)],&f=1 .
 \end{cases}
$$

Dividing the second row by $\gamma=2\sqrt{p(1-p)}<1$ gives a probability law $R$ with fair selected bits. With $M=\sum f_i$, the exact path contribution is $\sqrt{P Q_f}=R\,\gamma^M$. Overlapping views of the same old comparison do not create more splits. The final mismatch may have no following bit. At a fixed lag, Corollary 16.3 gives exponential decay **relative to $R$ on each qualifying word**. Without the polynomial visit condition, the earlier paper bound gives decay faster than any power of $n$ on each fixed nonrepeating positive path at fixed lag.

Even without arithmetic, the sum of the geometric means on all words is at most $(1-(1-p)(1-\gamma))^{n-d-1}$. Under $R$ the next comparison differs with conditional probability at least $1-p$. Thus the new arithmetic assertion concerns exceptional trajectories that an average alone cannot control.

**The sign of the counting gain depends on placement.** If $U=\sum f_i a_i$, then
$$
 R/P=2^{-M}p^{-U}(1-p)^{U-M}.
$$
In particular substituting $P\gamma^{-M}$ for a probability law fails even on the whole tree. Equation (25) fits one common one-probability to selected bits across $V$ distinct words of length $J$. With $M_*,U_*$ summed over windows, the gain in the bound for $\log_2 V$ is $(M_*/V)D_2(U_*/M_*\Vert p)$. Each fresh bit is eligible in at most $J-d-1$ windows. This averaging factor is essential. Fitting separately per word would require another cost.

For all sufficiently large $n$, Theorem 16.4 produces $\gg 2^{H_2(p)n}n^{-3/2}$ distinct words with $\lceil pn\rceil$ ones, staying above or at the initial height, ending higher, and avoiding repeats. All lags through $n/2$ have $M\ge n/16$ and $M D_2(U/M\Vert p)\le 5\log_2 n$. The gain from fitting is sublinear even though the affinity contracts exponentially. The same list argument works for any prescribed polynomial number of probability laws by increasing the coefficient of $\log n$. The realizing seeds have $n+O(\log n)$ bits. This leaves a genuine gap for much longer histories from a fixed seed.

## 3. Attempts at falsification

* **Duplicated observations.** In the distinct prefix from 837799, $J=31,d=1$, the 300 complete windows saw 4,488 mismatch occurrences, coming from 162 absolute mismatches. Maximum multiplicity was 30. Reusing a factor for each occurrence overstates the exponent.
* **Premature recovery.** At $J=15,L=30,K=4,B=4$, starts 19177 and 28793 share row residues $(9,10,15,15)$ modulo 16 and counts $(18,14,21)$, yet end at 319 and 479. This refutes a finite rule using only row caps and $KB>J$. It does not test the asymptotic threshold with controlled carries. The factor-four subsample of the search was empty at $J=12,15$ and had just 51 samples at $J=17$. No inference about eventual recovery is drawn from zero collisions there.
* **Fair substitution.** For the rational test weight $p=16/25$, the same 300 windows from 837799 gave $(U_*,M_*)=(2394,4336)$ at lag one and $(2458,3928)$ at lag two. Fair substitution helps the first count and hurts the second.
* **Long critical words.** Generate deterministic fixed-count words, rotate at a minimum, invert the parity cylinder, then replay directly. At $n=8192$ the minimum selected odd fraction across the lags was $1338/2242$ at $d=3324$, below an initially tested $3/5$. Both examples exceed $7/12$, sufficient for $R/P<1$ at the actual critical weight. The numerical $3/5$ test was changed after the failed assertion. The large-$n$ result is independent of that choice.

## 4. Executed exact experiments

| Script and output | Scope |
| --- | --- |
| [overlap.py](../experiments/overlap.py) · [JSON](../experiments/overlap_results.json) | 434,432 word/lag checks at lengths 6, 10, 15 including the full lift permutation, squared affinity and failure of the naive mass. 35,338 packing tests covering 1,352,735 windows. |
| [overlap_rows.py](../experiments/overlap_rows.py) · [JSON](../experiments/overlap_rows_results.json) | 27,406 locally chosen lag windows, 10,493 phase bounds and 116 groups of four rows. The separate search found 1 and 30 differing-terminal collisions against the first representative at $J=15,17$ with row caps alone. |
| [overlap_selection.py](../experiments/overlap_selection.py) · [JSON](../experiments/overlap_selection_results.json) | 2,696 tests of the conditional counting bound over 89,680 windows. At $16/25$ fair replacement helped 1,919 times, lost 748 times and tied 29 times. Fitting one shared probability strictly improved 2,665 bounds. A strict improvement can be arbitrarily small. |

The first script also checks all lags through half the word on two true positive integer stretches. For 8,192 steps the least $M$ was 1,837 and the fitted gain on the whole word was at most 19 bits at every tested lag. For 16,384 steps the corresponding bounds were 3,744 and 22 bits. These are integer upper certificates using $6309/10000<p<6310/10000$ by powering and $D_2(q\Vert p)\le(q-p)^2/(p(1-p)\ln 2)\le7(q-p)^2$ by $\ln z\le z-1$. The short rational-weight experiments use $16/25$ so that $\gamma=24/25$ exactly.

**A smaller seed.** The selection script also exhausts all 14-bit and 18-bit starts for horizons $6J,10J,12J$. Among 131,072 starts with 18 bits, five stayed strictly above the start through 108 steps. Three also had exactly 69 odd inputs, distinct states and $M\ge108/16$ at every lag through 54. Seed **192751** ends at 495598 at step 108. Every tested lag has at least 23 flags, yet fitting the selected probability gains at most **two bits** on that word. The script proves the bound with integer powers at both endpoints of the interval enclosing $p$, using log concavity of the Bernoulli likelihood. It independently replays the witness and compares earlier bits directly. The first descent below the seed comes at step 116, to 156811. Neither height range provided a strict survivor at $10J$ or $12J$. This finite check does not settle what happens when duration divided by starting bit length tends to infinity.

## 5. Reproduction and verification

Run from the repository root with Python assertions enabled.

~~~sh
for test in overlap overlap_rows overlap_selection
do
    python3 -B "experiments/$test.py" > "/tmp/$test.json" || exit 1
    diff -u "experiments/$test"_results.json "/tmp/$test.json" || exit 1
done
cd lean
lake build
lake env lean Audit.lean
lake env leanchecker -v ColoredCarry
~~~

[Overlap.lean](../lean/ColoredCarry/Overlap.lean) checks integer AM–GM, the causal tree, distinct box words, the lag code, overlap multiplicity and the integer product bound for odd $Q$. [Shear.lean](../lean/ColoredCarry/Shear.lean) checks causality of the flag, both mass normalizations over ordinary-map lifts and the squared identity for integer square weights. The product identity itself is pointwise. Real logarithms, the exact irrational tilt, the external theorem, asymptotic recovery and the counterfamily argument are outside Lean.

The [first CI log](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49451261938/job/152225044066) at 1b4b5e4 shows 1,058 build jobs and 871 declarations. The [second log](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49451903350/job/152227164367) at 574747d shows 1,059 jobs and 907 declarations, all within the standard allowlist. Local audit and kernel replay passed on 28 modules including the root.

**Next question.** Find a reason a long continuation from a small integer must have atypical *placement* of the disagreements, or identify a different arithmetic observable. A growing mismatch count alone is insufficient. The height-dependent cost of the starting cylinder must enter any argument that distinguishes these continuations from Theorem 16.4.
