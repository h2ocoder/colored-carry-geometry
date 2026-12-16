# How often must a Collatz cycle rise above its minimum?

15 December 2026. A paper proof with [an exact arithmetic certificate](../experiments/cycle_spread.py). The argument is for positive integer cycles of the shortened map
$$
T(x)=\begin{cases} x/2 & x\text{ even},\\ (3x+1)/2 & x\text{ odd}.\end{cases}
$$
Take one primitive period, with $n$ distinct inputs $x_i$, $s$ odd inputs and minimum $m$. Put
$$
u(W)=\frac1n\#\{i:x_i>Wm\}.
$$

## Result

Assume the verified range below $2^{71}$ and the explicit logarithm bound in §1. Every nontrivial cycle would satisfy **all** the following strict lower bounds. Only the all-period row uses the published logarithm bound.

| Shortened period | Required proportions |
|---|---|
| All | $u(3)>1/125$, $u(3.1)>1/250$, $u(3.2)>1/1100$, $u(3.23)>1/6000$, $u(3.238)>1/200000$ |
| $n\le 2^{4096}$ | $u(3)>3/50$, $u(3.2)>1/20$, $u(4)>1/80$, $u(4.3)>3/1000$, $u(4.4)>1/1500$ |
| $2^{125}\le n\le 2^{4096}$ | $u(3)>17/200$, $u(4)>1/35$, $u(4.5)>1/100$, $u(5)>1/400$, $u(5.25)>1/10000$ |
| Specified pair below | $u(3)>9/100$, $u(4)>4/125$, $u(5)>1/230$, $u(5.35)>1/3000$ |

The last row uses
$$
n=58747876685935641174643852319853461199,\qquad
s=37065783360303743706198517700062797662.
$$

In particular, an entire family of parity words is impossible if its proposed positive integer cycles would violate even one applicable bound. The proportion counts positions in a cycle, not independently sampled starts. A single high excursion can contribute several positions. There is no assertion that any of the pairs or distributions can be realized.

The proof combines [packing](Shell-excursion-packing.md), [phase discrepancy](Phase-reciprocal-budget.md) and the adjacent-level observation from [band capacity](Band-capacity.md). The main change is to normalize a weighted count separately in every starting interval, then average the number of ambiguous decisions over the actual cycle. This saves the cost of a worst-case rotation estimate for every short window.

## 1. How many bits can the minimum have?

Write $p=\log_3 2$, $\alpha=1-p$, $L=\log_2 n$ and $\lambda=n\ln 2-s\ln 3$. Multiplying the step ratios gives
$$
0<\lambda=\sum_{i:x_i\text{ odd}}\ln(1+1/(3x_i))<\frac{s}{3m}.
$$
Thus $s/n<p$. A positive cycle has an odd input. Use $m\ge2^{71}$ from [Bařina's project](https://pcbarina.fit.vut.cz/) and [2025 paper](https://doi.org/10.1007/s11227-025-07337-0). The accelerated and ordinary positive iterations have the same convergence property.

Two rational neighbours of $p$ are
$$
a/b=6586818670/10439860591 <p<
65470613321/103768467013=c/d,\qquad bc-ad=1.
$$
If $s/n\le a/b$, then $m<p/(3\ln 3\,(p-a/b))<2^{71}$. Otherwise $n=b(cn-ds)+d(bs-an)\ge b+d>2^{36}$. The fractions and inequalities here and below are checked in the script.

The bounds used for $\log_2 m$ have the form $AL+C$.

| Range | $A$ | $C$ |
|---|---:|---:|
| $36<L\le256$ | 2 | 6 |
| $256<L\le4096$ | 2 | 12 |
| $L>4096$ | 14.3 | 9 |
| Specified pair, $L>125$ | 2 | $-1$ |

For each of the first two ranges the certificate generates fractions $a'/q$ with nondecreasing denominators starting at one, ending past twice the largest period in that range. Each fraction is reduced by a determinant check and satisfies $|qp-a'|<1/q$. The successive denominator ratios are at most $B=56$ and $3309$ respectively. Take the first $q>2n$. Then $q\le 2Bn$, and $na'-qs\ne0$ by coprimality. Hence
$$
|np-s|\ge 1/q-n/q^2>1/(2q)\ge1/(4Bn),
\qquad m<\frac{4Bp}{3\ln3}n^2.
$$
This checks every intermediate denominator, including unreduced choices of $s/n$, without assuming that $s/n$ is a convergent.

For $L>4096$ use Lagarias, [Ternary expansions of powers of 2, Lemma 2.2(i)](https://arxiv.org/pdf/math/0512006), giving $|p-s/n|\ge n^{-14.3}/1200$. It follows that $m<(400/\ln3)n^{14.3}$. For the specified pair the script directly verifies $s/(3\lambda)<n^2/2$.

All logarithm checks use the positive series $2\sum_{j\ge0}v^{2j+1}/(2j+1)$ for $\ln((1+v)/(1-v))$ and a geometric tail. For the long list the script rounds down termwise at scale $2^{8292}$ and includes a unit per term and four units for the tail in the upper bound.

## 2. Encode the start by a short parity word

Fix $3\le W\le6$ and an integer $7\le k\le16$. Write
$$
u=u(W),\quad w=\log_3 W=1+\beta,\quad
J=\lceil\log_2 m\rceil+3-k,\quad
\eta=2^{-50},\quad e=2^{-k}+\eta.
$$
We have $J\ge55$. Require $\beta+e<p$ when choosing $W,k$, as checked for every row.

There are $n(1-u)$ low starts, with $x_i\in[m,Wm]$. Split $\log_3(x_i/m)\in[0,w]$ into intervals of length $2^{-k}$ on a fixed grid, using the full grid interval even at the top. There are at most $2^{k+1}$ occupied cells since $w<2$. Within a cell the diameter of **actual low starts** is at most $Wm\ln3\,2^{-k}<2^J$ by the derivative bound. Two starts with identical $J$ parities differ by a multiple of $2^J$, since after $J$ steps their difference is multiplied by $3^{S_J}/2^J$, where $S_j$ counts odd inputs in the first $j$ steps. Thus every word occurs at most once per cell.

For a cell let $\xi$ be its right endpoint plus $\eta$. For each prefix length $1\le j\le J$ put
$$
y_j=\xi+S_j-jp,\qquad \phi_j=\{y_j\}=\{\xi-jp\}.
$$
The actual log height equals $\log_3(x_i/m)+S_j-jp$ plus a correction between zero and $J/(3m\ln3)\le\eta$. The last inequality follows at $m=2^{71}$ from $(\log_2 m+1)/(3m\ln3)\le\eta$ and this majorant decreases thereafter. Consequently
$$
0\le y_j-\log_3(x_{i+j}/m)\le e.
$$
In particular every actual low endpoint gives $y_j\in[0,w+e]$. The phases $\phi_j$ depend only on the cell.

## 3. The cost of a choice

Choose an integer $r\ge1$ and put $z=2^{-r}$. In the full binary tree of words multiply the weight by one at a step with $y_j\in[0,w+e]$ and by $z$ elsewhere. For an actual start, the product is at least $z^{H_i}$ where $H_i$ counts its actual high endpoints in positions $1,\ldots,J$.

For a given prefix the two next values of $y_j$ differ by one. Unless $\phi_j\in[0,\beta+e]$, at most one can be inside the interval, so the two weights sum to at most $1+z$. At the remaining **double positions** the bound is 2. Write $D_i$ for their number.

If $j<J$ and $\phi_j\in[0,\beta+e-\alpha]$, then $\phi_{j+1}=\phi_j+\alpha$, and both positions are double. These selected pairs are disjoint since $\beta+e<p<2\alpha$. The two permitted levels at each position are $\phi$ and $1+\phi$. The lower level cannot go to the next upper level because the largest increase is $\alpha$. At most three of the four two-step branches can stay inside at both steps. Their total weight, including the remaining branch, is at most $3+z$. Write $P_i$ for the number of selected pairs and treat an interval with negative upper endpoint as empty.

Set $c=\log_2(1+z)$ and $g=\log_2(4/(3+z))$. Multiplying the bounds from the root gives a total weight at most
$$
B_i=2^{Jc+(1-c)D_i-gP_i}
$$
for **all** words in the cell. This bound is constant within a cell. By the injection in §2,
$$
\sum_{i\text{ low}} z^{H_i}/B_i\le 2^{k+1}. \tag{1}
$$

## 4. Average over the cycle

Let $\theta_i=\{\log_3(x_i/m)\}$. For any circular arc of length $\ell$, its actual proportion is within $\Delta=10^{-6}$ of $\ell$. Indeed, take $a=10590737$, $q=16785921$ with $|p-a/q|<1/q^2$ and $\gcd(a,q)=1$. In each cyclic $q$-block the phases are within $1/q+q/(3m\ln3)$ of a translated uniform grid, by the same correction estimate. Enlarging a circular arc on both sides and allowing two grid endpoints bounds the excess by $4/q+2q/(3m\ln3)<\Delta$. Use the complement for the deficit, and average over all starting indices so every state is counted equally. This works with open or closed endpoints.

A double position requires $\theta_{i+j}$ in the circular arc $[-e,\beta+e]$. A position with $\theta_{i+j}\in[0,\beta-\alpha]$ guarantees a selected pair for a low start when $j<J$, since its shift to the ideal phase is between zero and $e$ with no wrap. At any offset we can lose at most $nu$ such positions by omitting high starts. Thus
$$
\begin{aligned}
\sum_{i\text{ low}}D_i &\le Jn(\beta+2e+\Delta),\\
\sum_{i\text{ low}}P_i &\ge (J-1)n(\beta-\alpha-\Delta-u)_+,\\
\sum_{i\text{ low}}H_i &\le Jnu.
\end{aligned}
$$
Here $v_+=\max(0,v)$. The last bound counts each high input in at most $J$ windows.

Apply the arithmetic-geometric mean inequality in (1) to the $n(1-u)>0$ terms. Take base-two logarithms and use $(1-u)\log_2(1-u)\ge-3u/2$ and $(J-1)/J\ge54/55$. The necessary inequality is
$$
(1-u)(L-k-1)-\tfrac32u\ \le\ J R(u), \tag{2}
$$
$$
R(u)=(1-u)c+(1-c)(\beta+2e+\Delta)+ru
-\tfrac{54}{55}g(\beta-\alpha-\Delta-u)_+.
$$

## 5. What the certificate verifies

The left side of (2) decreases in $u$ and $R(u)$ increases. To prove $u>u_0$, use $J\le AL+C+4-k$ and an upper enclosure $R_0\ge R(u_0)$ with $R_0>0$. It suffices to check
$$
(1-u_0)(T-k-1)-\tfrac32 u_0>(AT+C+4-k)R_0,
\qquad 1-u_0>A R_0,
$$
where $T$ is the lower endpoint of the applicable range of $L$. These two rational checks establish a strict contradiction for every $L\ge T$ in that range if $u\le u_0$. For the ternary phase term the certificate uses that $(1-u_0)c+(1-c)d$ increases in both $c$ and $d$ when $d=\beta+2e+\Delta<1-u_0$ and $c<1$.

Run `python3 experiments/cycle_spread.py` for the exact parameter choices and downward-rounded margins. Each finite Python claim is separate from the mathematical proof. No claim of novelty or Lean verification is made.

## What remains

These bounds still allow many possible height distributions. One way to tighten the count is to intersect each allowed pair of heights with the congruence inherited from the preceding part of the same path. A useful test is whether the surviving assignments still achieve the branching rate in (2). The [odd density bound](Odd-density.md) uses the same phase estimate to exclude specific periods. The separate [prefix test](Shift-floor.md) and [reciprocal estimate](Exact-phase-transfer.md) restrict the available heights at the specified counts. None of these steps rules out all cycles or handles unbounded trajectories.
