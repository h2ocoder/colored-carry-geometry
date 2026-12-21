# Two ways to lose frequencies at period 8pr

21 December 2026 · [Opposite points](Opposite-points.md) · [Primitive frequency](Primitive-frequency.md) · [Exact tensor cost](Sums-of-delays.md) · [Program](../experiments/opposite_points.py) · [Results](../experiments/opposite_point_results.json) · [Explorer](../experiments/e8_explorer.html) · [Dyadic orders](Dyadic-cycles.md) · [Squaring the denominator](Squared-denominators.md)

Let $p,r$ be distinct odd primes, $n=8pr$. For a rational cycle of
least period $n$, put $R=\operatorname{rank}_{\mathbb Q}(x_{i+j})$
for the shift rank of its numerator sequence. Consider the two
tables formed by pairing opposite numerators, then shifting along
the $p$ and $r$ axes. Each table is required to be additive **at
all times** when we speak of a missing interaction.

| Missing interaction | Inactive orders | Rank $R$ | Number of cycles at $n=120$ |
|---|---|---|---:|
| Opposite differences | $8pr$ | $n-\varphi(n)$ | 6 |
| Opposite sums | $pr,2pr,4pr$ | $n-\varphi(n)$ | 12 |

Here is a consequence where both tables matter. For $17\le p<r$,
the **minimum** possible shift rank of a positive rational cycle
of least period $8pr$ is

$$
                     n-\varphi(n)=4(pr+p+r-1).               \tag{1}
$$

Only the two families in the table attain it. Every hypothetical
positive integer cycle of such period has strictly larger rank.
In fact **for any distinct odd primes** an integer cycle at this
period would have

$$
                     R\ \ge\ 1+5(p-1)(r-1).                 \tag{2}
$$

To see the implication, a trace outside both families must have
order $8pr$ and at least one of $pr,2pr,4pr$, giving (2) by
rationality and positivity. For $17\le p<r$ this exceeds (1)
because $(p-9)(r-9)>72$. The [cyclic tensor](Adelic-cycles.md)
has minimum geometric value $\tfrac32\log_2(n-\varphi(n))$
in that range, using the stated comparison theorem. The same
minimum for **exact aggregate wire cost** follows by Fourier
expansion and the characteristic-zero slice bound for [sums of delays](Sums-of-delays.md).
We make no minimum-rank claim here for period 120.

The first row of the table is proved in [Primitive frequency](Primitive-frequency.md).
The second is proved below. The necessity arguments depend on the
two paper proofs for grids and need independent review. The explicit
constructions, their ranks and the computations of costs do not
depend on the necessity arguments.

## 1. Four steps per block

Use $p$ for the size of the axis governing the common bits and $r$
for the other axis, allowing either order. Choose nonconstant binary
strings $b,c$ of lengths $p,r$. For $0\le u<2pr$ take in succession

$$
   (\alpha_u,1-\alpha_u,\beta_u,1-\beta_u),\qquad
   \alpha_u=b_{u\bmod p},\qquad
   \beta_u=(u\bmod2)\oplus c_{u\bmod r}.                    \tag{3}
$$

In the [opposite-sum argument](Opposite-points.md#4-counting-physical-order-and-the-e8-section)
we have $g=4$. A varying common word has at least two steps and a
constant total count. There must also be at least two split steps.
These use up the turn. Start with the common word. The two common
steps are complementary. The two split steps are complementary too,
since both tracks have equal counts for this turn. The common bits
use just the $p$ axis. Each split bit depends only on the half-turn
axis and the $r$ axis and switches on exchanging opposite points.
Advancing four steps translates by a generator on each axis.
This gives exactly (3). Neither string can be constant since then
a nontrivial shift would preserve every bit.

Conversely (3) has least period $8pr$. Advancing $n/2$ flips just
the split bits. Advancing $n/p$ or $n/r$ changes a nonconstant
prime-length string by a generator. These tests rule out every
proper period. The weight is $n/2$, so there is a positive rational
cycle $y_t=x_t/q$ with the given parity word. The two-step formula
$4y_{t+2}=3y_t+2-a_t$ at pair boundaries shows as before that

$$
                1<y_{2t}<2,\qquad q>n/2.                   \tag{4}
$$

In particular these cycles cannot be integral.

## 2. A spectrum from two short strings

Write $f(u)=(-1)^{b_{u\bmod p}}$, $g(u)=(-1)^{c_{u\bmod r}}$,
$\delta=(-1)^u$. Now $g$ denotes a sign function. Use $+$ for
advance by one block. Take periodic solutions

$$
                  16F^+-9F=f,\qquad 16G^++9G=-g
$$

of periods $p,r$ respectively. For example
$F(0)=\sum_{i=0}^{p-1}16^i9^{p-1-i}f(i)/(16^p-9^p)$.
Put $Z_t=2y_t-3$. By the two-step formula at even positions and
$Z_{t+1}=Z_t+1/2-(-1)^{a_t}(2+Z_t/2)$ there, we have the following
decomposition. Add the entries on the right with the second
multiplied by $\delta$.

| Position | $pr$-periodic part | Coefficient of $\delta$ |
|---|---|---|
| $4u$ | $3F$ | $4G$ |
| $4u+1$ | $3F+1/2-2f-3fF/2$ | $4G-2fG$ |
| $4u+2$ | $4F^+$ | $3G$ |
| $4u+3$ | $4F^++1/2-3gG/2$ | $3G-2g-2gF^+$ |

The formula at $4u$ can also be verified directly by substitution
and uniqueness of the periodic solution. Shifting by $n/2$
takes $\delta$ to $-\delta$ and preserves the other factors.
Every entry of the first column is a sum of one-axis functions,
so the opposite sum has the required vanishing mixed difference.
Thus all of $pr,2pr,4pr$ are absent.

Here are checks that **every other divisor** occurs. Use a root
$z^n=1$ in the Fourier sum and write $\lambda=z^4$. For nonconstant
frequencies we can work with $Z$. The constant of $x$ is positive.

* The coefficient of $\delta$ at the first position has nonzero
  mean and varies with $r$. The second position also has nonzero
  $p$ and $pr$ components by the product $fG$, since $f$ is
  nonconstant and $G$ is nonconstant with nonzero mean.
  These components use that the strings have odd prime lengths.
  For example, a nonconstant rational sequence of prime length
  has every primitive frequency. By decimation, orders $2,2r,2p,2pr$
  in $u$ force orders $8,8r,8p,8pr$ in the trace.
* If $\lambda$ has order $r$, the only contribution is from
  $gG$ in the last row. It is nonconstant, since otherwise $G$
  would be proportional to $g$ and $g^+$ proportional to $g$,
  impossible on an odd cycle for a nonconstant sign. This gives
  all orders $r,2r,4r$.
* For $\lambda$ of order $p$ and $z$ of order $4p$, the even
  and odd rows must cancel separately for a zero, since $z^2$
  belongs to $\mathbb Q(\lambda)$ and $z$ does not. The even
  part has factor $3+4z^2/\lambda$, which is nonzero by absolute
  values. For the other two orders $p,2p$, write
  $z=\epsilon\lambda^k$ with $\epsilon=\pm1$, $4k\equiv1\bmod p$.
  If this frequency vanished, the sum of the four $p$ profiles
  in the first column, shifted by $0,-k,-2k,-3k$ and multiplied
  by $1,\epsilon,1,\epsilon$, would be constant on $p$. This follows
  by averaging over $r$ and rationality. Choose $u,v$ with
  $f(u)\ne f(v)$ and $f(u-k)=f(v-k)$. Such a pair exists since
  otherwise translation by $k$ would preserve a nonconstant
  partition into two classes. In the rationals of odd denominator
  $F\equiv-f/9\bmod16$. Thus the difference in the first profile
  has valuation one at 2. The shifted second profile has difference
  divisible by eight, as do the last two profiles. This is a
  contradiction.
* At $\lambda=1$ the two even means differ since $\bar F\ne0$,
  giving order four. For order two the even means minus the odd
  means sum to $-1+2\bar f+3(\overline{fF}+\overline{gG})/2$.
  It has valuation one at 2, since $fF,gG\equiv-1/9\bmod16$
  and $\bar f$ has odd numerator and denominator.

This proves the second spectrum. The missing orders account for
$4(p-1)(r-1)$ roots. The same four-step block alignment count as
[before](Primitive-frequency.md#3-why-the-first-exception-is-at-120)
gives $(2^p-2)(2^r-2)/(2pr)$ cycles for each choice of common axis.
The common versus split designation determines the starting phase
modulo four. The two choices of common axis are disjoint.

## 3. What the wire cost distinguishes

Modulo $q$, let $B$ be an integer lift of $3/4$ and put $A=B^2$.
The formula for [the three-time tensor](Sums-of-delays.md#3-a-genuine-saving-and-its-disappearance)
still applies, but the first sign now **repeats** after $p$ blocks.
For forward shift $S$ we obtain the annihilator

$$
                      (S^{4p}-A^p)(S^{4r}+A^r).
$$

Indeed these factors kill the two corrections, and $S^2-B$ already
divides the first. This gives order at most $4(p+r)$ instead of
$4(p+r)-2$ in the two-flip construction. Both are much smaller
than the common rational order for large primes.

For period 120 the following values are exact. The optimal aggregate
cost is $1.5\log_2$ of the corresponding order by the modular
[theorem](Sums-of-delays.md#the-cyclic-case), even for general
integral outputs congruent to the target.

| First pair | Second pair | $q$ | Order mod $q$ | Order mod $q^2$ |
|---|---|---:|---:|---:|
| split on 3 | split on 5 | 213771625 | 30 | 88 |
| common on 3 | split on 5 | 3729373375 | 32 | 88 |
| common on 5 | split on 3 | 4774467775 | 32 | 88 |

The individual prime powers give more information. For the common
string `10100` and split string `100`, the orders modulo $5,25,125,625$
are $32,32,82,88$. For `11000` with the same split string,
the third order is 83. Even the two orders at primes 5 and 11 can
differ at depth one. The [results file](../experiments/opposite_point_results.json)
contains every layer through two powers beyond the denominator
on the twelve examples. In the [explorer](../experiments/e8_explorer.html)
choose **Sum · 011 · common C**, cycle 3 and prime 5 to inspect the
82 case. The explorer always labels the three-level axis B and
the five-level axis C.

For strings `100` and `10000` in the second row the first four
masks at offsets $60i+40j+24k$ are `010,010,101,101`.
The initial shifted Walsh vector is

$$
 (15395987500,0,581503125,0,374302656,-794275300,0,0).
$$

Now `010` to `101` is allowed. The forbidden successor of `010`
is `011` XOR `010`, namely `001`. The choice of missing interaction
matters in using the same eight-dimensional lattice.

## 4. Reproduction

```bash
python3 experiments/opposite_points.py --common 10100 --split 100
python3 experiments/opposite_points.py | diff -u experiments/opposite_point_results.json -
```

The second command covers 360 aligned words and all four starting
phases for each, or 1,440 marked words. It uses exact rational states,
checks the short formula, computes the active orders from integer
energies, verifies the order-32 recurrence, constructs the integral
models at both moduli and checks all 11,520 time and level choices on
these twelve cycles. This is exhaustive **within the construction**.
The classification on arbitrary words rests on the paper proof.
