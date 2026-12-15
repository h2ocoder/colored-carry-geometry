# Seven distinct states and the range of a positive cycle

**Result.** Let a nontrivial primitive positive integer cycle of the shortened Collatz map have period $n$, minimum $m$ and maximum $M$. Let $S_i$ count its odd inputs strictly before step $i$ and $Q_i=3^{S_i}/2^i$. Then, subject to the finite verification premise in [Finite-band](Finite-band.md),
$$
\boxed{M>4.19\,m.}
$$
For $n>2^{4096}$ we also obtain $\max_{0\le i<n}Q_i/\min_{0\le i<n}Q_i>4.19$ at **any cut**, with no Collatz verification premise. The secondary result with an additional preprint hypothesis appears below.

**Construction consequence.** Let a word have $s>0$ ones and $D=2^n-3^s>0$. Suppose $1<Q_i\le4.19$ on all proper nonempty prefixes. Its [forward carry](Dual-sum.md) $B$ then satisfies $D\nmid B$ apart from the trivial word 10. Indeed an integral closing point $B/D$ would realize these bits. Every interior state strictly exceeds it, so the cycle would be primitive and start at its minimum. For short periods use the separate word conclusion of [Finite-band, §3](Finite-band.md). For longer ones use the homogeneous range bound here.

The proof uses **sums of distinct states**. In a narrow enough range, different seven-element subsets of a large cluster must have different sums. Yet very few bits of choice per step are available to distinguish those sums. Both ingredients are necessary. This differs from a total over one full period, which can [hide denominator factors](Dual-sum.md).

[Exact checks](../experiments/ordered_sums.py) · [Output](../experiments/ordered_sums_results.txt) · [Local Lean lemmas](../lean/ColoredCarry/OrderedSums.lean). This is a paper proof with exact constant checks. There is no claim of a complete Lean proof, priority, or exclusion of cycles of unrestricted range.

## 1. Inputs and the two cases

The map is $T(x)=(3^b x+b)/2$ where $b=x\bmod 2$. Put
$$
p=\log_3 2,\qquad \beta=1-p,\qquad L=\log_2 n,\qquad
\lambda=n\ln 2-s\ln 3>0.
$$
The [finite proof](Finite-band.md) gives $M>5.251m$ for $n\le2^{4096}$, using the verified floor $2^{71}$ reported by [Bařina's project](https://pcbarina.fit.vut.cz/). In fact more than one state per 10,000 lies above that threshold. No enumeration through that period cutoff is assumed.

Take $L>4096$ from now on. We will derive a contradiction from **either** $M/m\le H$ **or** $\max Q_i/\min Q_i\le H$ for each row, using $m<3n^A$.

| Case | $h$ summands | $A$ | Proposed upper bound $H$ | $\epsilon$ |
|---|---:|---:|---:|---:|
| Main | 7 | 9.35 | $4.19$ | $1/2500$ |
| Conditional | 4 | 5.235 | $9/2-n^{-1/100}$ | $n^{-1/100}/16$ |

The main input $m<3n^{9.35}$ follows from the two-integral estimate [here, §1](Pade-height-cap.md) and $0<\lambda<n/(3m)$ from the product over odd steps. That estimate uses [Broadbent et al., Corollary 15.1](https://arxiv.org/pdf/2002.11068). The second row assumes the explicit logarithmic bound in [Sadeghi, Ma and Pasumarthi, Theorem 1.2](https://hexagonmath.org/pdf/2612.01142v1). Its exponent $4.235$ gives $m<3n^{5.235}$ by substituting $K=s$, $L_{\rm paper}=n-s$, since $\exp(4.235\cdot0.46057)<9$. For $s\le1$ the elementary gap suffices. The preprint's proof has not been independently verified here. It is unnecessary for the main result.

## 2. First make the correction small

In either case $M<21m+2n$. For the homogeneous hypothesis this follows from $Q_0=1$, $Q_i\in[1/H,H]$, $x_0\le Hm$ and
$$
x_j=Q_j x_0+\frac13\sum_{i<j:\ b_i=1}Q_j/Q_i .
$$

We claim $m>n^{1.2}$. To see this, put $\ell_0=\lceil L\rceil$, and consider the first $n-\ell_0$ starts. Use the log heights $v_i=\log_3(x_i/m)$ in the actual range case or $v_i=\log_3(Q_i/\min Q)$ in the homogeneous one. Both stay in $[0,1+\beta]$. For $0\le t\le\ell_0$,
$$
v_{i+t}=v_i+S_{i+t}-S_i-tp+\rho_{i,t},\qquad 0\le \rho_{i,t}<0.001.
$$
For homogeneous heights the error is zero. In the actual case $n$ distinct integers in $[m,4.5m]$ give $m\ge n/4$ and $\rho_{i,t}\le \ell_0/(3m\ln 3)$.

Partition starting heights into at most 2,000 intervals of width 0.001. In a fixed interval with lower endpoint $a$, the integer $S_{i+t}-S_i$ must put $a-tp+S_{i+t}-S_i$ in $[-0.002,1+\beta]$. There are at most two choices. Two require $\{a-tp\}$ in an arc of length $\beta+0.002$. No three consecutive phases can fit that arc because their circular gaps are $\beta,\beta,1-2\beta$. Thus at most $2\ell_0/3+2$ positions among $1,\ldots,\ell_0$ admit a choice. Consecutive counts recover the bits.

If $m\le n^{1.2}$ then $M<23n^{1.2}$. Each length-$\ell_0$ word fixes one residue class modulo $2^{\ell_0}$ by subtracting the two affine endpoint formulas, so occurs at most $1+M/2^{\ell_0}\le 32n^{0.2}$ times. This yields
$$
n/2<n-\ell_0\le2000\cdot2^{2\ell_0/3+2}\cdot32n^{0.2}<n/2,
$$
using $L>4096$. This proves the claim.

Now $M/m\le H\exp(n/(3m))$ in either case, since the multiplicative correction over a period is $\exp(\lambda)$. In particular $M<5m$. Write $Y_i=2x_i+1$, $Y_*=\min Y_i$ and $w=\log_3(\max Y_i/Y_*)$. Then
$$
2Y_{i+1}=3^{b_i}Y_i+1,\qquad w\le\log_3 H+n^{-0.2}.
$$
Define $W=w-1+\epsilon$. In the seven-term case $W<0.304501$. In the four-term case $W<\beta$, since $\ln(1-u)\le-u$ and $1/(4.5\ln 3)>1/16+0.001$.

## 3. Align a large cluster and preserve its order

Partition the log heights $\log_3(Y_i/Y_*)$ into bins of width $\epsilon/2$. Since $w<1.4$, at most $3/\epsilon$ bins suffice. Some bin $[a,a+\epsilon/2)$ contains $N\ge n\epsilon/3$ distinct starts. Follow all of them simultaneously, cyclically, for $0\le t\le n+15$. Use
$$
z_t=\{a+\epsilon-tp\},\qquad r_t=z_t-\epsilon,\qquad
c_t=r_{t+1}-r_t+p\in\{0,1\}.
$$
For each selected start $j$,
$$
\log_3(Y_{j+t}/Y_*)=r_t+u_{j,t}+e_{j,t}.
$$
Here $u_{j,t}$ is its initial displacement in the bin plus the accumulated corrections $\log_3(1+1/(3^{b_i}Y_i))$. We have $0\le u_{j,t}<\epsilon$ since $(n+15)/(2m\ln3)<\epsilon/2$. The leftover $e_{j,t}$ is integral, with the same value at time zero for all starts. Since $-\epsilon\le r_t+u_{j,t}<1$ and $w<1.4$, it belongs to $\{0,1\}$. A 1 is possible only at a **variable time**, meaning $z_t\in[0,W]$. For $W<0$ this interval is empty.

Normalize each trajectory by $Z_{j,t}=3^{1-e_{j,t}}Y_{j+t}$. These are odd integers. Subtraction of consecutive log equations gives $b_{j+t}=c_t+e_{j,t+1}-e_{j,t}$. Thus
$$
\boxed{2Z_{j,t+1}=3^{c_t}Z_{j,t}+3-2e_{j,t+1}.} \tag{1}
$$
All starts share the same multiplier. Their strict order in $Z$ is preserved through time $n+14$. Indeed two odd inputs differ by at least two, so the corrections can at most produce a tie. A tie at any time would force equal digits at the next step by reducing (1) modulo four, since both next $Z$ values are odd. That gives equal next $Z$ and equal actual next states, impossible at distinct positions of a primitive cycle.

## 4. Why equal sums cannot occur

Assume two different $h$-element subsets of the selected starts have equal sums of $x_j$. Delete their common elements. Both remaining lists have equal positive length at most $h$. Their $Z$ sums agree initially by the common normalization. Let $D_t$ be the difference of those sums, an even integer. From (1),
$$
D_{t+1}=3^{c_t}D_t/2+\delta_{t+1},\qquad |\delta_{t+1}|\le h,
$$
where $\delta_t$ vanishes outside variable times. If after variable time $t$ there are at least $d-1$ consecutive forced times, then $2^d\mid D_t$ by oddness of the multipliers and evenness of $D_{t+d-1}$. This includes $d=1$.

Let $\tau$ be the time in $[0,n-1]$ when the **least normalized start** among the two lists reaches the maximum actual state of the cycle. It still has the least $Z$. Its digit must be 1, since digit 0 would give $3\max Y_i$, leaving no larger normalized value. Every other term has digit 0, since its normalized value exceeds $\max Y_i$. Thus $|\delta_\tau|=1$ and $W-\epsilon<z_\tau\le W$. The common initial digit rules out $\tau=0$.

To see that this is impossible, the following return-time calculation keeps track of differences that could have arrived from earlier variable positions. Write $a_2=1-2\beta\approx0.26186$ and $a_3=3\beta-1\approx0.10721$. A two-step return within $[0,W]$ subtracts $a_2$ from $z$, and a three-step one adds $a_3$. The respective multipliers on differences are $3/4$ and $9/8$. There are no one-step returns because $W<\beta$.

**Four terms.** Scan variable times starting from zero difference. At any such time reached from zero, the difference has magnitude at most 4. A nonzero one requires a gap of two and must be $\pm4$. At the next variable time the difference has magnitude at most $3+4=7$. Two consecutive gaps of two are impossible since $2a_2>\beta$, so divisibility by 8 forces zero. That second time has $z\le W-a_2<W-\epsilon$, so cannot be $\tau$. The first time cannot be $\tau$ either, since a fresh difference of $\pm1$ is odd.

**Seven terms.** Again a nonzero difference reached from zero can only be $\pm4$ before a gap of two. If there is such a return, its landing lies in $[0,W-a_2]$. The following gaps are necessarily 3, 3 and then at least 5. In detail,
$$
W\ge a_2,\qquad W-a_2+2a_3<a_2,\qquad 3a_3>W.
$$
Thus the first two increments by $a_3$ fit and no further two-step return fits there. A third increment by $a_3$ overshoots. A four-step return is impossible since $\|4\beta\|_{\mathbb R/\mathbb Z}>\beta$. At times $t,t+2,t+5,t+8$ the bounds and divisibilities are
$$
\begin{array}{c|cccc}
& t & t+2 & t+5 & t+8\\ \hline
\text{raw magnitude at most}& 7 & 10 & 16 & 25\\
\text{divisor}&4&8&8&32\\
\text{remaining magnitude at most}&4&8&16&0 .
\end{array}
$$
The last three positions cannot be $\tau$ since $z\le W-a_2+2a_3<W-\epsilon$. At the first position a fresh difference of magnitude one is impossible. This again exhausts the scan, with the extra 15 steps supplying all required lookahead.

We have proved that the $\binom Nh$ sums are distinct. The argument uses a single exposed maximum and applies to subsets, without a claim for multisets.

## 5. Counting how much the digits can distinguish

Take $\ell=\lceil AL\rceil+12<n$. Sample $h$ starts independently and uniformly from the cluster, with replacement. Let $U$ be their initial normalized sum and $C_t$ the count of their 1 digits at time $t$. Adding (1) and iterating shows that $C_1,\ldots,C_\ell$ determine $U\bmod 2^\ell$ because the coefficient of $U$ is odd. Since $0<U\le 3h(2M+1)<2^\ell$, they determine $U$ itself. Here we use $M<5m$ and $m<3n^A$.

Write $\mathcal H$ for Shannon entropy in bits. With probability at least $1-\binom h2/N$ all sampled starts are distinct. Conditional on that event their unordered subset is uniform, and §4 gives as many distinct sums. Conditioning can only decrease entropy on average, so
$$
h\log_2 N-\log_2(h!)-2
\le (1-\tbinom h2/N)\log_2 \tbinom Nh
\le \mathcal H(U)\le\sum_{t=1}^\ell\mathcal H(C_t).
$$
For the first inequality, $N>2^{L/2}$, so $\prod_{i<h}(1-i/N)>1/2$ and the further loss from collisions is at most $21hL/N<1$.

At a variable time $C_t$ is binomial with $h$ trials and some success probability $v_t$. At all other times it vanishes. Independence in time is unnecessary. The binomial entropy is maximized at $v_t=1/2$. For a direct proof using natural logs, differentiate the finite sum to get derivative $h(g(v)-g(1-v))$, with
$$
g(v)=\mathbb E\ln((X+1)/v),\qquad X\sim\mathrm{Bin}(h-1,v).
$$
For $Y\sim\mathrm{Bin}(h-2,v)$,
$$
g'(v)=(h-1)\mathbb E\ln(1+1/(Y+1))-1/v
\le (h-1)\mathbb E(1/(Y+1))-1/v=-(1-v)^{h-1}/v<0.
$$
The derivative has the required sign on either side of $1/2$. The endpoint cases follow by continuity. At the maximum the entropy is $h-2^{-h}\sum_{j=0}^h\binom hj\log_2\binom hj$. This is below 2.44664 for seven terms and 2.03064 for four.

**How many variable times?** For any positive integer $q$ with $W<\gamma=\{q\beta\}$ the variable times are a subset of $z_t\in[0,\gamma)$. The number of the latter is at most $\ell\gamma+\operatorname{osc} F_q$, since
$$
1_{[0,\gamma)}(z)=\gamma+\{z-q\beta\}-z,\qquad
F_q(z)=\sum_{i=1}^q\{z-i\beta\}.
$$
Summing leaves $\ell\gamma+F_q(z_1)-F_q(z_{\ell+1})$. At $q=1$ the oscillation is 1. For seven terms use $q=307$, giving
$$
0.304501<307\beta-113<0.304566,\qquad \operatorname{osc} F_{307}<4.
$$
To reproduce the second bound translate the breakpoints by $-\beta$ and sort $b_i=\{j\beta\}$ for $0\le j<307$ in increasing order starting at $i=0$. Between them the slope is 307 and each downward jump is one. Thus the oscillation is $1+\max_i(307b_i-i)-\min_i(307b_i-i)$. The checker certifies the ordering and both extrema by rational intervals.

**Contradiction.** For seven terms, $N\ge n/2^{13}$, and for four, $N\ge n^{0.99}/2^6$. The resulting lower and upper bounds are

| Terms | Lower bound on $\mathcal H(U)$ | Upper bound on $\mathcal H(U)$ |
|---:|---|---|
| 7 | $7(L-13)-15$ | $2.44664(0.304566(9.35L+13)+4)$ |
| 4 | $4(0.99L-6)-7$ | $2.03064(0.369071(5.235L+13)+1)$ |

At $L=4096$ the lower bounds exceed the upper bounds by more than 8.558 and 107.252 bits respectively. The differences are increasing linear functions. This proves the two rows in §1 with the stated dependencies.

## 6. Scope and a published asymptotic input

Even without the recent preprint, [Bondareva, Luchin and Salikhov, Theorem 1](https://www.mathnet.ru/eng/cheb619) give $\lambda>n^{-4.116201}$ at all sufficiently large heights. This implies $m<n^{5.116201}$ eventually. Thus the four-term argument gives, along any family of hypothetical cycles of unbounded period,
$$
\liminf_{n\to\infty}\frac{M}{m}\ge\frac92
$$
and the same lower limit for the homogeneous range at any cut. The four-term argument needs a positive margin below $9/2$. It does not exclude approach from below or equality at the threshold. The all-period 4.19 conclusion uses neither the preprint nor the ineffective asymptotic bound.

[Lean build and audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49631986039/job/152855297012) at 187545ef verify backward propagation of a power of two in a forced step, prevention of a splitting tie, preservation of strict order given no tie, and the two finite arithmetic bounds on the differences. The geometric argument, subset count, entropy inequalities, logarithm estimates and combination across period ranges are not formalized. The [arithmetic results](../experiments/ordered_sums_results.txt) can be reproduced by running the four scripts below in the experiments directory with Python 3 and assertions enabled. The [separate determinant test](Clock-resultants.md) can identify surviving factors of $D$ for individual words and bound their size for narrower families.


## Reproduction

Run the commands from the repository root. The scripts depend only on the Python standard library and sibling modules in the same checkout.

```sh
python3 experiments/finite_band.py
python3 experiments/pade_height_cap.py
python3 experiments/ordered_sums.py
python3 experiments/clock_resultants.py
```

[Finite ranges](../experiments/finite_band_results.txt) · [Integral and logarithm bounds](../experiments/pade_height_cap_results.txt) · [Sum constraints](../experiments/ordered_sums_results.txt) · [Determinants](../experiments/clock_resultants_results.txt).
