# A single drift budget for all positive integer cycles

[Arithmetic certificate](../experiments/cycle_visit_count.py) · [Parity words](Power-descent-fourier.md) · [Cycle products](Cycle-window-products.md)

Use one division by two per step, with $T(x)=(3x+1)/2$ for odd
inputs and $T(x)=x/2$ for even ones. Count each cycle once and use
its least period. For a cycle $C$ let $s_C$ count its odd states,
$N_C$ all its states, and $m_C$ its minimum. Multiplying the exact
step ratios shows that the drift is

$$
\Delta_C=N_C\ln2-s_C\ln3
=\sum_{x\in C,\ x\text{ odd}}\ln(1+1/(3x))>0.
$$

**Computer-assisted theorem.** Over the entire collection of
distinct positive integer cycles above the indicated cutoff,

$$
\boxed{\displaystyle\sum_{C:\ m_C\ge2^{71}}\Delta_C
<0.049835<\frac1{20}<\ln(256/243).}                                  \tag{1}
$$

The proof uses only arithmetic checks of inequalities and counts
of short binary strings. It does not assume any computational
verification of the Collatz conjecture up to the cutoff. The last
inequality follows from $\ln(256/243)>13/256$.

For **any** finite nonempty subcollection, write $s=\sum s_C$
and $N=\sum N_C$. In particular for an individual cycle,

$$
N=\lceil s\log_2 3\rceil,\qquad
0<N-s\log_2 3<0.072.
$$

Indeed $0.072\ln 2>0.049835$, even using just $\ln 2>0.693$ from the first four terms of its series.
As one consequence, if there are arbitrarily many such cycles,
their positive rounding errors must be summable. A small positive
rounding error is arithmetically possible. This result does not
exclude all cycles.

**Elementary asymptotic estimate.** Put $t=1/\log_2 3$ and
$h=-t\log_2 t-(1-t)\log_2(1-t)=0.9499555\ldots$.
For any set $E$ of positive integers with $T(E)\subseteq E$
on which $T$ is injective,

$$
\#\{x\in E:x\le Y\}\ll\frac{Y^h}{(\ln Y)^{3/2}}
\quad(Y\ge3).                                                       \tag{2}
$$

This includes all periodic points taken together or a single
infinite nonrepeating trajectory. Summing over dyadic intervals,

$$
\sum_{C:\ m_C\ge m}\Delta_C\ll
\frac{m^{h-1}}{(\ln m)^{3/2}}\quad(m\ge3).
$$

For context compare [earlier shift counts](Shift-counts-and-periods.md)
and [paired windows](Paired-windows.md). The latter gives a
stronger asymptotic power saving for periodic points. The point
of (2) is its elementary proof in a general injective setting,
while (1) supplies a fully effective constant at a finite cutoff.

These statements use the same idea. Many overlapping windows
of a cycle cannot all end far below their starts, because each
endpoint has at most one antecedent at a specified distance.
The first proof exploits this with powers of 2 and 3 at once.
The last section gives the elementary asymptotic bound.

## 1. Assigning one unit of weight across binary precisions

It suffices to prove (1) uniformly for any finite union $E$
of the cycles under consideration, with a strict uniform upper
bound below the displayed constant. The map $T$ permutes $E$.
Write $W_o,W_e$ for the sums of $1/x$ over its odd and even states.
No state is divisible by 3. An odd step gives an output prime
to 3 and further divisions by two preserve this. As a cycle
contains an odd step, this covers every state.

Stationarity of the reciprocal sum gives
$$
W_e=\sum_{x\in E,\ x\text{ odd}}\left(\frac1x-\frac2{3x+1}\right),
\qquad W_o+W_e\le\frac{4+10^{-12}}3 W_o.                              \tag{3}
$$
Indeed the summand equals $(1+2/(3x+1))/(3x)$.
The total drift is at most $W_o/3$.

For $u>0$ define
$$
f(u)=\max\{0,\min(\log_3(u/3),t,\log_3(18/u))\}.
$$
This is the length of the part of $0\le v<1$ on which
$3\cdot3^v\le u<6\cdot3^v$. Consequently
$$
\sum_{L\in\mathbb Z} f(x/2^L)=1,\qquad
\sum_{s\in\mathbb Z} f(z/3^s)=t.                                      \tag{4}
$$
For the first sum exactly one $L$ works for each $v$.
For the second, combining all intervals of $s+v$ gives length
$\log_3 2$. A nonzero weight at $x\in E$ requires $L\ge67$.

Let $S_i$ count odd inputs in the first $i$ decisions from $x$.
For a weighted pair $(x,L)$ and $i\le L$ write
$$
T^i(x)=x\frac{3^{S_i}}{2^i}R_i,\qquad
1\le R_i=\prod_{0\le a<i,\ T^a(x)\text{ odd}}
(1+1/(3T^a(x)))\le1+\epsilon,\qquad \epsilon=10^{-15}.                 \tag{5}
$$
To check the last bound use $T^a(x)\ge\max(2^{71},3\cdot2^{L-a})$.
The sum bounding $\ln R_i$ is at most $72/(3\cdot2^{71})<\epsilon/2$,
by summing the first 71 terms in reverse time with the minimum
bound and using a geometric tail. This estimate is uniform even
when $L$ is arbitrarily large.

## 2. A charge at a variable time has small total cost

Fix $0\le j\le44$ and put $y=T^{L-j}(x)$. For odd $x$ the map
$(x,L)\mapsto(y,S_{L-j})$ is injective. For equal $L$ this is
the permutation property. For unequal lengths one of the two
paths to $y$ extends the other backwards and has an additional
odd input at its start. This remains true through any number of
turns of a cycle.

For fixed $y$, set $s=S_{L-j}$ and $z=y/2^j$. Then
$x/2^L=z/(3^sR_{L-j})$. Because $3<x/2^L<18$, the contributing
$z/3^s$ lie between 3 and $18(1+\epsilon)$. There are at most
two choices of $s$ since $6(1+\epsilon)<9$. The function $f$ is
1-Lipschitz in $\log_3 u$. Replacing its argument by $z/3^s$
costs at most $\epsilon$ per contribution. Thus for fixed $y$
these weights sum to at most $t+2\epsilon$, by (4). Combining
with (5) gives
$$
\sum_{x\in E,\ x\text{ odd}}\sum_L
\frac{f(x/2^L)}{x}\frac{2^{L-j}}{3^{S_{L-j}}}
\le (1+\epsilon)(t+2\epsilon)(W_o+W_e)
< 0.631(W_o+W_e)                                                      \tag{6}
$$
when $E$ is nonempty.

Choose the following nonnegative weights, with unlisted entries
zero. Their sum is 0.473.

| $j$ | 0 | 1 | 3 | 5 | 8 | 12 | 16 | 20 | 24 | 28 | 32 | 36 | 40 | 44 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $1000\lambda_j$ |210|10|17|20|15|16|16|14|11|13|11|22|28|70|

For each binary word of length $L$ let
$$
B=\left(1-\sum_j\lambda_j\frac{2^{L-j}}{3^{S_{L-j}}}\right)_+,
\qquad (v)_+=\max(0,v).
$$
Use the word of $x$ in the sum
$A=\sum_{x\in E,\ x\text{ odd}}\sum_L f(x/2^L)B/x$.
By (3), (4) and (6),
$$
\left(3-0.473\cdot0.631\cdot(4+10^{-12})\right)W_o/3\le A.             \tag{7}
$$
The individual weights are just a choice of test inequality.
Their usefulness is certified by the upper bound on $A$ below.

## 3. An integer certificate for the remaining words

The [Python checker](../experiments/cycle_visit_count.py) uses
only integer arithmetic and rational fractions. Run it from the
repository root with assertions enabled.

```bash
python3 experiments/cycle_visit_count.py
```

A length-$L$ word determines a unique input residue modulo $2^L$,
since each shared step removes one factor of two from a difference.
Thus $x/2^L=q+u$ for one fixed $0\le u<1$ for that word and an
integer $3\le q<18$. Exclude one residue class of $q$ modulo 3
by the nondivisibility in §1. Also require
$q\ge2^{71-L}$ when $L<71$. The total $f(x/2^L)/x$ on a word
is bounded by $2^{-L}H_L$ where the certified upper constants are

| $L$ | 67 | 68 | 69 | $\ge70$ |
|---|---:|---:|---:|---:|
| $10^6 H_L$ | 9767 | 251083 | 471228 | 472756 |

The last column includes $q=3$, which is unavailable at $L=69$. To bound the
sum split $u$ into intervals of length $1/256$. On an interval
where $q+u$ lies in $[a,b]$ the bound per term is
$\log_3(\min(2,b/3,18/a))/a$. For a logarithm at $v\in[1,2]$
use $z=(v-1)/(v+1)$ and
$$
\ln v\le2(z+z^3/3+z^5/5+z^7/(7(1-z^2))).
$$
This bounds the geometric tail in the standard series, which
also gives $\ln3>1.098$. The checker takes the maximum over
possible excluded residue classes.

For $67\le L\le640$ split off the last 44 bits. The remaining
$n=L-44$ bits begin with one. Count these prefixes by their
number of ones, ignoring any that fail
$$
19\cdot3^{S_i}\ge 2^{71+i-L},\qquad 1\le i\le n.
$$
Also require this inequality at $i=L$. It follows from
$2^{71}\le T^i(x)$, (5), and $x/2^L<18$. For the other 43
positions it is harmless to omit the test.

For a suffix, let $r_j$ count ones in its last $j$ positions.
Writing $s=S_L$, the expression subtracted in $B$ is
$$
\frac{2^L}{3^s}\sum_j\lambda_j\frac{3^{r_j}}{2^j}.
$$
Accumulate the sum from right to left by appending either bit
and tracking $r_j$. Round each term down to units of $1/4096$
and cap the total at 12. Both changes only increase $B$.
Store the suffix counts by $r_{44}$ and the rounded index $v$.
Set $D=4096\cdot3^s$. The resulting upper bound on $B$ is
$(D-2^L v)_+/D$. Its sum uses cumulative counts and first moments
through $v\le\lfloor(D-1)/2^L\rfloor$, multiplied by the number
of prefixes with $s-r_{44}$ ones. Multiply by $H_L/2^L$ and
round each subtotal upwards to units of $10^{-15}$.

Finally, $B>0$ implies $3^{S_L}>0.21\cdot2^L$ from the $j=0$
term. Among all words its fraction is therefore at most
$$
(0.21)^{-1/2}\left(\frac{1+\sqrt3}{2\sqrt2}\right)^L
<3\,(0.967)^L,
$$
by averaging $(3^{S_L}/2^L)^{1/2}$. Use $H_L<1$ and sum this tail
for $L>640$. The portion through $L=640$ is bounded by $0.090008228364971$.
Combining this with the geometric tail and (7) gives (1).

## 4. Elementary count on arbitrary injective trajectories

Here we prove (2) without numerical certificates. Use the
[fixed-barrier estimate in §2](Power-descent-fourier.md)
for a centered walk $Z_j$ with increments Bernoulli$(t)-t$,
or their negatives. For $a,b\ge0$,
$$
\Pr(Z_j\ge-a-b\ln(1+j)\text{ for }1\le j\le n)
\ll_b (1+a)/\sqrt{1+n}.                                             \tag{8}
$$
To prove it let $\tau$ be the first violation. The fixed-barrier
estimate gives the crude bound
$\Pr(\tau>j)\ll(1+a+b\ln(1+j))/\sqrt{1+j}$ by enlarging the
starting height by one to allow equality. Consequently
$\mathbb E\ln(1+\tau)\ll_b 1+a$ by summing the tails with weights
$1/(j+1)$. For $m=\lfloor n/2\rfloor$ we have
$\mathbb E Z_{m\wedge\tau}=0$ by conditioning on the next
increment. On $\tau\le m$ the stopped height is at least
$-a-b\ln(1+\tau)-1$. Therefore
$\mathbb E[Z_m;\tau>m]\ll_b 1+a$. Conditional on the first $m$
steps and survival, use the fixed barrier $-a-b\ln(1+n)$ on the
remaining steps. The result is bounded by a constant times

$$
\frac{\mathbb E[Z_m;\tau>m]+(1+a+b\ln(1+n))\Pr(\tau>m)}
{\sqrt{1+n}}.
$$
This is (8) by the crude bound for the term multiplied by the
logarithm, and $\Pr(\tau>m)\le1$ for the other terms.

Give each $x\in E$ with $x\le Y$ weight $x^{-1/2}$ and put
$L=\lfloor\log_2 x\rfloor$. Charge $x$ to a single $y=T^j(x)$
if for some $1\le j\le L$ it has
$$
y<\frac{x}{B_0(1+\min(j,L-j))^6}
$$
where $B_0$ is a large absolute constant. For each $y,L,j$
there is at most one such $x$. Its weight is at most
$2^{-L/4}(B_0 y)^{-1/4}(1+\min(j,L-j))^{-3/2}$. Summing first
over $j$ and then over $2^{L+1}>B_0 y$ bounds the charge at
$y$ by $O(B_0^{-1/2})y^{-1/2}$. Every $y$ is in $E$ and below
$Y$. Choose $B_0$ so at most half the total weight is charged.

For an uncharged $x$, since $T^a(x)\ge x/2^a$, the correction
factor in (5) through step $L$ is at most $e^{1/3}<2$ even
without the large minimum. Thus all its prefixes satisfy
$$
Z_j=S_j-tj\ge-a-b\ln(1+\min(j,L-j)),\qquad
a=\log_3(2B_0),\quad b=6/\ln3.
$$
Under the centered walk law, at a given endpoint height $z\ge-a$
the probability of this event and endpoint together is
$O((1+a+z)(1+L)^{-3/2})$. Indeed apply (8) to the first third,
and in reverse with negated increments from height $z$ to the
last third. The independent middle third must then have one
specified sum, costing $O((1+L)^{-1/2})$ by the largest binomial
point mass. Each word ending at $z$ has probability
$2^{-hL}(t/(1-t))^z$. The possible endpoint heights are one unit
apart, so summing the geometric bound gives at most
$O(2^{hL}(1+L)^{-3/2})$ such words. Each has one representative
in $[2^L,2^{L+1})$. Weight by $2^{-L/2}$ and sum up to
$L\le\log_2 Y$. Since $h>1/2$ the final scales dominate, giving
total weight $O(Y^{h-1/2}(\ln Y)^{-3/2})$, including the charged
part. Every weight is at least $Y^{-1/2}$, which proves (2).

The estimate concerns the set of states already known to belong
to an injective trajectory or union of cycles. It does not count
all integers flowing into such a set.
