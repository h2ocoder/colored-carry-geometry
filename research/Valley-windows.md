# Fixed windows of contractions and a superlogarithmic restriction

14 December 2026. Paper argument using Evertse's theorem with fixed dimension. The constants are ineffective. This is independent of the numerical iteration for the [165-node bound](Ranked-valleys.md).

## Why use a whole window?

An isolated run $A^u$ forces its output $y$ to exceed $3^u$. A reverse recurrence retains a factor $\log_3 4$ per node even if one insists on a fixed positive minimum expansion between nodes. It loses the correlation between different powers of 3 forced at different places. Instead preserve the **single integer affine equation** of a whole arc, keeping just one signed term for each expanding stretch and each extra halving chunk. The raw displacement $n-1$ makes the entire $A^u$ contribution homogeneous. The large odd powers in the other terms can be paid for using the actual expansion.

Compare the two-branch marked-run method of [rStation 190 v1, Theorem 1](https://rstation.ai/problems/collatz/papers/190/v1), the positive trace of [rStation 300 v3, §5](https://rstation.ai/problems/collatz/papers/300/v3) and the dictionary results cited there. These preprints motivate the construction. No priority claim. The proof here handles unbounded heterogeneous expanding stretches without charging their individual labels in the dimension. It also handles extra halvings with a bounded number per chunk. It never assumes a rate in the dimension of the Subspace Theorem.

## Window lemma

Use the nodes of [Ranked valleys](Ranked-valleys.md). Take any $d\ge1$ fixed and any $\epsilon>0$. An arc starts at a node input and ends at a node output $y$, with at most $d$ nodes and all intervening expansions. Suppose every raw state on the arc exceeds $1+4d\,2^{18}$. Write $u$ for the total length of pair stretches, $h\le18d$ for the extra halvings and $U$ for the total weight (including 44 per chunk). Then
$$
 U\le (1+\epsilon)\log_3 y+O_{d,\epsilon}(1). \tag{W}
$$
The conclusion holds uniformly in the number, labels and lengths of complete expanding runs. The large minimum is sufficient, and for single even runs unnecessary as explained below.

**Trace.** Write $x$ for the raw input. In coordinate $n-1$, the three types of blocks have the following triples $(P,Q,c)$ for the equation $Q(n'-1)=P(n-1)+c$.

| block | $P$ | $Q$ | $c$ |
|---|---:|---:|---:|
| $A^v$ | $3^v$ | $4^v$ | $0$ |
| $E^j$ | $1$ | $2^j$ | $1-2^j$ |
| nonempty $W$ | $3^{S_W}$ | $2^{K_W}$ | $2(P-Q)\le c\le6(P-Q)$ |

Here $S_W,K_W$ count odds and total steps. The last line follows from the raw affine shift $1\le p\le5$. For a single $C_a$ the displaced carry is $2\cdot3^a-3\cdot2^a\equiv2\pmod4$ for $a\ge2$. Composition replaces $c$ by $P'c+Qc'$, so every such $W$ has $v_2(c)=1$.

Let $S=\sum S_W$, $K=\sum K_W$, $D=4^u2^{K+h}$, $R=3^S/2^K$. Clearing denominators gives
$$
 D(y-1)=X_0+\sum_i X_i,\qquad X_0=3^{u+S}(x-1),\qquad
 X_i=\Big(\prod_{j<i} Q_j\Big)c_i\Big(\prod_{j>i} P_j\Big).
$$
Keep nonzero $c_i$ only. There are at most $d$ of each nonzero type.

**No vanishing subsum.** The $X_i$ for $i>0$ have strictly increasing dyadic orders. Each $v_2(c_i)$ is strictly smaller than $v_2(Q_i)$, and every $P_j$ is odd. Thus no nonempty subset of these terms sums to zero. Let $m$ be the minimum raw state. The ratio $|X_i|/X_0$ is $|c_i|/(P_i(n_i-1))$ times the ratio of actual displaced growth to homogeneous growth on the preceding prefix, where $n_i$ is the input of block $i$. The latter ratio is at most $(1+6/(m-1))^d<2$, since only $W$ can raise it. Consequently
$$
 \sum_{i>0}|X_i|/X_0 \le 2d(6+2^{18}-1)/(m-1)<1.
$$
This proves the assertion for subsets containing $X_0$ and gives height $H=\max|X_i|=X_0$. If $h=0$ every term is positive, so no height cutoff is required for nonvanishing. In that case use $H\le D(y-1)\le7^d X_0$ for states $>1$, by the same prefix product.

**External input.** I checked [Evertse, *On sums of S-units and linear recurrences*, Compositio Math. 53 (1984), p. 228, Theorem 2, (13)–(14)](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf). Specialize to the rational field, places $\{\infty,2,3\}$ and distinguished subset $\{2\}$. The height in (2) on p. 226 is the maximum ordinary absolute value for this field. With $\operatorname{rough}(a)=|a|/(2^{v_2(a)}3^{v_3(a)})$ the conclusion for each $\eta>0$ is
$$
 c_{d,\eta}H^{-\eta}\le
 \left(\prod_i\operatorname{rough}(X_i)\right)
 \frac{|D(y-1)|_2}{\max_i|X_i|_2}.
$$
Take the minimum of the finitely many constants for at most $2d+1$ coordinates. The vector need not be primitive.

**Cancellation of expansion cost.** The denominator on the right is at least $|X_0|_2=|x-1|_2$. This factor cancels the dyadic part of $\operatorname{rough}(X_0)$. Dropping smooth factors, the remaining rough parts are at most $6^d3^S2^h$. Thus the right side is at most
$$
 \frac{(x-1)6^d3^S2^h}{D}
 \le 6^d 2^h y\,3^{-u},
$$
since raw dynamics with nonnegative carries gives $y\ge x (3/4)^u R 2^{-h}$. In particular the $S$ dependence disappears here. Keeping only the trivial bound $3^{u+S}x$ on the first rough part would lose this gain.

Put $L=y(4/3)^u2^h$. Then $xR\le L$. Each expanding $C_a$ has slope at least $(9/8)^{a/2}$ (at most one compulsory zero per two odds). Thus $3^S\le R^{19}$ by $(9/8)^{19}>9$. We get
$$
 H\le 7^d 3^u L^{20}\le 7^d 2^{360d} y^{20}3^{7u},
$$
using $(4/3)^{20}<3^6$. Combining,
$$
 (1-7\eta)u\le(1+20\eta)\log_3 y+O_{d,\eta}(1).
$$
Choose $\eta$ sufficiently small, then add at most $44d$ for extra chunks. This proves (W).

## Consequence for cycles

For every $\lambda>1$ there exists an ineffective $B_\lambda$ such that
$$
 U\le B_\lambda\lambda^N(1+\log y_{\min})
$$
for nontrivial primitive positive cycles, with $y_{\min}$ the least node output. Indeed choose $d$ fixed and apply (W) with $\epsilon=1$ to successive disjoint reverse groups of at most $d$ nodes ending initially at the minimum. If $P$ weight has already been counted, the next target is at most $y_{\min}(4/3)^P$ by forward propagation. Therefore the new sum is at most
$$
 (1+2\log_3(4/3))P+2\log_3 y_{\min}+O_d(1).
$$
Iterate $\lceil N/d\rceil$ times, then choose $d$ so $(1+2\log_3(4/3))^{1/d}\le\lambda$. For each fixed $d$ only finitely many primitive cycles can hit the excluded finite box, by determinism. Absorb those into the constant. This argument does not take the dimension to grow with the period.

By the log gap bound and Lemma 12 as in the numerical proof, $y_{\min}<1+6N(2s)^{14}$. Also $N\le k<2s$ by multiplying the odd factors $3+1/n<4$. Since $U>s/6$ it follows that
$$
 \log s\le N\log\lambda+O(\log\log s)+O_\lambda(1).
$$
Thus along any sequence of such cycles with $s\to\infty$, **$N/\log s\to\infty$**. This addresses the fixed exponential base in the earlier bound. It supplies neither an explicit rate for this divergence nor a contradiction for arbitrary $N$. The dimer subclass has related stronger dictionary estimates in the cited preprint literature.

## A deterministic test on the divergent side

### Open-prefix consequence

On a nonrepeating positive orbit, denote the state at time $k$ by $n_k$. Count nodes $N_k$ in its first $k$ bits using ordinary, noncyclic splitting. Ignore initial even bits before the first odd and any final unfinished run of ones. Count partial final chunks and pair stretches as they stand. For every $\lambda>1$,
$$
 2k-3s_k\le O_{n_0,\lambda}(1)+O_\lambda\big(\lambda^{N_k}(1+\log n_k)\big).
$$
Indeed fix $d$ as in the cycle proof and discard a fixed prefix through the start of an odd run beyond the required finite box. There are infinitely many odd runs, since runs of only zeros halve a positive integer and a tail of ones would force $2^j\mid n+1$ for all $j$. Cutting at such a boundary can only shorten or remove a node. Unfinished final ones contribute negatively to $2k-3s_k$. After the last node any remaining complete expansions and unfinished ones increase raw height. Start the reverse grouping there with target at most $n_k$. If there are no nodes, the remaining contribution to $2k-3s_k$ is nonpositive.

In particular along any subsequence with $\log n_k=o(k)$,
$$
 \frac{N_k}{\log(k/(1+\log n_k))}\longrightarrow\infty .
$$
In fact $n_k\ge n_0 M_k$ gives $s_k/k\le\log_3 2+o(1)<2/3$, so $2k-3s_k$ is at least a positive multiple of $k$. Take logs and use each fixed $\lambda>1$ in turn. Such subsequences exist at critical lower frequency by uniform distortion. This is a necessary combinatorial condition on real low-growth prefixes. It has no force when $\log n_k$ grows linearly, and even linear node counts are consistent with it.

### A critical family

For a nonrepeating positive integer orbit, every sufficiently late state exceeds any fixed cutoff. Thus (W) holds on every sufficiently late arc of bounded node count. It rules out the following family of itineraries even though their homogeneous heights pass individual floors asymptotically and every positive inverse-power summability test.

Write $M=3^s/2^k$ for cumulative prefix slope. In stage $m=1,2,\ldots$, append fillers $C_2$ or $C_3$ until appending $A^m C_2 A^m$ would give $M\ge3^{3m/2}$ at stage end. Stop at the first such opportunity and append that tail. Either filler choice is allowed independently. At least one is needed at every stage, since the tail has slope $(9/8)(3/4)^{2m}<1$. Overshoot is less than a factor 2. The number of fillers is $\Theta(m)$ since the log slope needed to restore the tail loss is linear in $m$ and filler log slopes are bounded between two positive constants.

The stage lengths are $\Theta(m)$, and throughout stage $m$ we have $\log M=\Theta(m)$ for large $m$. Indeed the filler endpoints increase, both pair stretches decrease between complete pairs, and the last endpoint is below the first valley since $(9/8)(3/4)^m<1$. Intermediate digits have bounded effects. Consequently $s/k\to\log_3 2$ and $\sum_k M_k^{-a}<\infty$ for every $a>0$. Both individual valleys have slope at least $3^{3m/2}$, much more than the one-run $3^m$ scale.

If the word came from a positive integer, its irrational limiting frequency would preclude repetition. Also $n_k/M_k=n_0+\sum_{i<k,\,\mathrm{odd}}1/(2M_{i+1})$ is bounded by summability. At the second valley, $\log_3 n_k\le 3m/2+O(1)$. Applying (W) with $d=2$, $\epsilon=1/4$ gives $2m\le15m/8+O(1)$, impossible. This test requires no statistical hypothesis. It does not show that an arbitrary escaping positive orbit must contain such arcs, nor is a fixed bound on all companion denominators implied.

## Reproduction and boundaries

[Code](../experiments/valley_windows.py) and [record](../experiments/valley_windows_results.json). Run `python3 experiments/valley_windows.py`. Bit lifting gives legal high starts for all 6,800 tested five-token windows. Forward iteration checked 246,835 bits, the exact grouped trace, valuation separation, size bounds and 45,168 propagated envelopes. Consecutive E chunks and cuts are allowed. A second test realized all 16,384 words of length 14 at high integer starts. It checked 61,440 odd-run cuts for weight accounting, nonincreasing node count under cutting and final height domination. The finite critical example uses the parity of the binary digit sum as a filler selector over 80 stages. It checks exact slope comparisons, not irrationality or a numerical constant for Evertse. The two Lean modules cover selected algebraic ingredients. The analytic inequalities, source theorem and asymptotic deductions are paper mathematics.
