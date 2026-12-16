# How much can the prime indices shrink at both ends of a step?

16 December 2026 · [Exact certificates](../experiments/successor_rank_loss.py)
· [Valuation bounds](Successor-width.md) · [The tree projection](Prime-tree-geometry.md)

For $n>1$ let
$$
 R(n)=\prod_{p^e\parallel n}\pi(p)^e,\qquad
 r(n)=\frac{\log R(n)}{\log n},
$$
where $\pi(p)$ is the index of the prime $p$. Thus $r(n)$ measures
the fraction of logarithmic size retained after removing the tree
root and identifying the exposed child roots. Logs are natural.

**Consecutive integers.** The exact threshold is
$$
 \liminf_{n\to\infty}\max\{r(n),r(n+1)\}
      =\frac{\log3}{\log(9/2)}=0.730422710309185\ldots .
$$

**Consecutive odd Collatz states.** Let $x$ be coprime to 6,
$y=(3x+1)/2^{v_2(3x+1)}>1$. Put
$\kappa_p=\log p/\log(p/\pi(p))$. Then
$$
 \liminf_{x\to\infty}\max\{r(x),r(y)\}
    =1-\frac{1}{\kappa_{11}+\kappa_5}
    =0.838498924969554\ldots .
$$
This remains sharp under the restriction $v_2(3x+1)=2$, so $y$
is the first strict drop in three ordinary operations. The prime
11 precedes 5 in this calculation because its index 5 is smaller
relative to its size on a logarithmic scale.

Each result guarantees a large rank product at **one or both**
ends for sufficiently large inputs, with any fixed positive
tolerance subtracted from the exponent. The proofs use the
Subspace Theorem through the valuation bounds. They give no
numerical onset threshold.

## 1. The exact region for a fixed number of steps

Consider either of the following systems with fixed $h\ge1$.

* $z_i=n+i$ for $0\le i\le h$, with all primes allowed.
* $z_i=x_i$, where $x_0=n$ is coprime to 6 and
  $2^{a_i}x_{i+1}=3x_i+1$ with $x_{i+1}$ odd. Only primes
  at least five occur in these odd states.

Write $w_1,w_2,\ldots$ for the allowed costs $\kappa_p$ in
increasing order, retaining ties. The costs tend to infinity
as shown in §3. Use a **common** denominator for the losses
$$
 d_i=\frac{\log(z_i/R(z_i))}{\log n}.
$$
For odd states also record $\alpha_i=a_i\log 2/\log n$ for
$0\le i<h$, and put $\tau=\sum\alpha_i$. For ordinary neighbors
put $\tau=0$. With $R(1)=1$ these losses are defined even at 1.

**Theorem.** The set of simultaneous limits as $n\to\infty$ is
exactly the nonnegative profiles satisfying
$$
      \tau+\sum_{j=1}^{h+1} w_j d_{(j)}\le1,                    \tag{1}
$$
where $d_{(j)}$ are the losses sorted in decreasing order.

**Necessity.** For a finite set $S$ of allowed primes let
$b_{ip}=v_p(z_i)\log p/\log n$. The [valuation bounds](Successor-width.md)
give
$$
 \tau+\sum_{i=0}^{h}\sum_{p\in S} b_{ip}\le1+o(1),\qquad
 \min(b_{ip},b_{jp})=o(1)\quad(i\ne j).
$$
In the first sum $i$ runs over all states. Each $p$ contributes
$b_{ip}/\kappa_p$ to $d_i$. Pass to limits for the finite set.
Each prime contributes to at most one row. For each row with
positive restricted loss take the least cost among its contributing
primes. Those choices are distinct, so the budget for the rows
is at least their weighted sum with the smallest costs assigned
to the largest restricted losses, by rearrangement.

The omitted loss in any row is at most
$\log z_i/(\log n\cdot\inf_{p\notin S}\kappa_p)$, taking the infimum
over allowed primes. Since $z_i=O_h(n)$, this tends uniformly to
zero as $S$ exhausts the primes by cost. This proves (1).

**Sufficiency.** Assign distinct primes of costs $w_j$ to the
rows in decreasing order of target loss. At scale $N$ request
at the assigned prime $p$ the exact valuation
$$
     \left\lfloor d_i N/\log(p/\pi(p))\right\rfloor
$$
for each positive target. In the odd system prescribe
$a_i=\max(1,\lfloor\alpha_i N/\log2\rfloor)$, or keep any fixed
positive $a_i$ where $\alpha_i=0$. As in the
[CRT construction](Successor-width.md), the binary condition
uses $2^{1+\sum a_i}$ and one may also set $n=1\bmod3$.

For precision, at each unassigned allowed prime $p\le B$ fix
$p^b>h+1$ and avoid the at most $h+1$ residue classes making
one row divisible by $p^b$. Every row has unit slope at $p$
because its slope is 1 or $3^i/2^{\sum_{j<i}a_j}$.
For fixed $B$ the combined modulus has log at most $N+O_B(1)$
by (1), so take a lift with $\log n=N+O_B(1)$.
At assigned primes unintended contributions to other rows
are negligible by the pairwise bound. All unassigned primes
up to $B$ have bounded valuations. The same omitted-loss
estimate controls the rest. Letting $B$ increase by a diagonal
choice proves attainment, including at equality.

## 2. Restoring the local denominators

For odd states fix any limiting halving profile with $\tau<1$.
Write $\rho_i=1-\sum_{j<i}\alpha_j$. Telescoping the exact
step ratios gives $\log z_i/\log n\to\rho_i$, with bounded
error in the numerator for fixed $h$. Hence the smallest possible
limiting maximum of the relative exponents $r(z_i)$ is
$$
           1-\frac{1-\tau}{\sum_{i=0}^{h} w_{i+1}\rho_i}.       \tag{2}
$$
Indeed if each relative loss $1-r(z_i)$ is at least $\gamma$
in the limit, then $d_i\ge\gamma\rho_i$. The $\rho_i$ are already
in decreasing order. Formula (1) gives the bound, with equality
by prescribing $d_i=\gamma\rho_i$ at that bound.

Since every $\rho_i\ge1-\tau$, the minimum over all profiles
occurs at $\tau=0$. When $\tau=1$, (1) forces $r(n)\to1$,
so that case cannot lower it. Thus for any fixed $h$ the
liminf of the largest $r$ among the $h+1$ states, restricted
to states above 1, is $1-1/\sum_{j=1}^{h+1}w_j$. The same
formula holds for ordinary neighbors with their own cost list,
by taking all $\rho_i=1$. For $h=1$ this gives the two displayed
thresholds above. In the odd case a single halving mass $\tau<1$
gives the sharper threshold
$1-(1-\tau)/(\kappa_{11}+(1-\tau)\kappa_5)$.

## 3. Why the first four primes by cost are 2, 3, 11 and 5

For integer $t\ge3$ and $m=\lfloor t/2\rfloor$,
$2^m\le\binom{2m}{m}\le(2m)^{\pi(2m)}$, since each prime power
up to $2m$ contributes at most one to the factorial valuation
difference for its prime. Hence $\pi(t)\ge t/(3\log_2 t)$,
giving $\kappa_p\to\infty$. At $t\ge2^{19}$ we have
$t^{19/60}>3\log_2 t$ by the value at $2^{19}$ and monotonicity
of the ratio. Thus $\pi(t)>t^{41/60}$ there.

Below $2^{19}$ the exact sieve finds $\pi(p)^{60}\le p^{41}$
only for $2,3,5,11$. The cost increases with
$\log\pi(p)/\log p$. For the latter three primes in cost order
the integer comparisons in the checker give
$$
 \frac{\log2}{\log3}<\frac23<
 \frac{\log5}{\log11}<\frac{21}{31}<\frac{\log3}{\log5}.
$$
This proves the claimed ordering. The checker also verifies
the decimal constants by rational series bounds and supplies
finite CRT examples with both exponents below 0.731 and 0.839
respectively. These examples use lower bounds on the losses
from the assigned powers alone and need no factorization of
the remaining cofactors.

## 4. At most three large rank losses in a window of any fixed length

Fix any finite window length $H$. There is a threshold depending
on $H$ above which a window of $H$ consecutive odd states coprime
to 6 contains **at most three** states $z$ satisfying
$R(z)\le z^{9/10}$. These need not be consecutive. The threshold
here is on the minimum state in the window.

Indeed, otherwise take windows with minima tending to infinity
and pass to a subsequence with the same four marked positions.
Start at the first and end at the last, taking limits in (1).
The initial loss is at least $1/10$, forcing $\tau<1$. Thus
each marked position has loss at least $(1-\tau)/10$ in the
common normalization. Formula (1) gives
$w_1+w_2+w_3+w_4\le10$, impossible since each allowed cost
is greater than 3.

Three are attainable even consecutively and with all halving
counts fixed at 2. Indeed $5^{10}<11^7$, $3^{10}<5^7$ and
$10^{10}<29^7$ show $\kappa_{11},\kappa_5,\kappa_{29}<10/3$.
Thus a common loss slightly above $1/10$ is possible at three
positions by (1). The remaining positions, if any, may have
zero limiting loss.

More generally the same proof at exponent $1-\delta$ allows
at most $b$ marked positions whenever
$\delta\sum_{j=1}^{b+1}w_j>1$. In any hypothetical family of
positive odd cycles with minima tending to infinity, the fraction
of states at or below this relative rank exponent tends to zero.
For every fixed $H$ the limiting upper fraction is at most $b/H$
by averaging windows cyclically. Then let $H$ tend to infinity.
This leaves even the existence of a low-rank state on each such
cycle open.
