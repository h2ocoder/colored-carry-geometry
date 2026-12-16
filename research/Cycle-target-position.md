# Hitting the cycle minimum and its immediate predecessor

[Exact checker](../experiments/cycle_target_position.py) · [Product transfer](Cycle-product-transfer.md) · [Window counts](Cycle-product-band.md) · [Sparse outliers](Cycle-height-exclusion.md)

Write $F(x_i)=x_{i+1}$ for consecutive odd states of one positive
integer cycle of least odd period $s$, with
$2^{e_i}x_{i+1}=3x_i+1$. Let $m,M$ be the odd extremes. The
shortened map $T$ uses one division by two at each step. A
survivor here is an actual odd cycle state that stays above
its own starting value through four shortened steps.

## 1. Where the four-step drop can land

This part has **no period cutoff**. Let $m>1$. On the class
$z\equiv19\bmod32$ the exponents are $(1,3)$ and
$$
 F^2(z)=T^4(z)=(9z+5)/16\equiv2\pmod9.
$$
The exact threshold $z=(16m-5)/9$ is therefore possible only
when $m\equiv2\bmod9$. Here is a converse, including a
quantitative alternative.

For **every** odd cycle state $m\le y<3m/2$ with
$y\equiv2\bmod9$, either
$$
 \boxed{\ z=(16y-5)/9\ \text{is on the cycle},\quad
 z\equiv19\pmod{32},\quad F^2(z)=y\ }
$$
or one of the two preceding odd states is at least
$(64y-11)/9$.

Indeed the incoming exponent is odd since $y\equiv-1\bmod3$.
It cannot be one, as the predecessor would be below $m$.
An exponent at least five gives the large-state alternative.
For exponent three the immediate predecessor
$x=(8y-1)/3$ is $-1\bmod3$, by the hypothesis modulo nine.
Its own incoming exponent is odd. If at least three, the
preceding state is at least $(8x-1)/3=(64y-11)/9$. Otherwise
that state is $z$ as claimed. Its exact odd exponents give
the asserted binary class.

Thus when $M<(64m-11)/9$, every four-step target below the
indicated upper bound is described by the bijection
$$
 \left\{z\equiv19\bmod32:\ z<(24m-5)/9\right\}
 \longleftrightarrow
 \left\{y\equiv2\bmod9:\ y<3m/2\right\}
$$
on the cycle. The map from left to right is $F^2$. Under this
height condition the threshold is attained exactly when
$m\equiv2\bmod9$. Equivalently, among these targets the excess
above threshold is exactly $16(y-m)/9$ for the corresponding
landing state $y$. This identifies a specific ternary condition
for a drop all the way to the minimum.

## 2. Products with prescribed targets

**Computer-assisted theorem.** Assume $m\ge2^{71}$,
$s\le2^{16384}$ and at most $s/100000$ odd visits above
$9m/2$. The following products use **distinct survivors**
at most $9m/2$, and may omit any two specified states.
Every match in this table is modulo **96**.

| Target on the cycle | Number of factors sufficient |
|---|---:|
| Every $z\equiv19\bmod32$ | 3 |
| Immediate odd predecessor $h$ of $m$, incoming exponent at $m$ equal to 2 or 3 | 2 |
| The same predecessor for an incoming exponent at least 4 | 4 |
| $m\equiv15,27,31\bmod32$ | 3 |
| $m\equiv7\bmod32$ | 5 |

In particular, if $M\le9m/2$ and $m\equiv2\bmod9$, a triple
of actual survivors matches the target that first drops
**exactly to $m$ at step four**. If $M\le9m/2$ the two-factor
row always applies to $h$. It has $F(h)=m$ and first falls
below $h$ at step two.

Each three-factor match for $z$ constructed here reverses
sign modulo three after two odd-to-odd steps. Each two-factor
match for $h$ reverses sign after two such steps if the
exponent into $m$ is two, or after **one** if it is three.

There are also uniform lift statements.

* Every unit modulo 192 is matched by six survivors if it is
  $1\bmod4$ and seven if it is $3\bmod4$.
* For $J\ge3$, $K\ge1$, **every unit** modulo $2^J3^K$ is a
  product of survivors, allowing repetitions. Distinct factors
  suffice whenever $\varphi(2^J3^K)\le s/10^6-2$, still omitting
  any two specified states. For example this includes
  $2^{11}3^4=165888$ throughout the stated range.

These are congruences. In particular for a triple product $P_0$
matching a four-step target $z$, the exact difference is
$$
 T^4(P_0)-T^4(z)=9(P_0-z)/16 .
$$
Even at the exact threshold, the product can land far above
$m$. The reversal of a multiplicative relation under $F$ is
compatible with the cycle equations.

## 3. A supply of pair products

Put $\eta=s/10^6$. Count low visits, meaning those at most
$9m/2$. Encode a survivor by its residue $r\bmod32$ and bit
$t$ such that it is $(-1)^t\bmod3$. A code is abundant when
it occurs at least $\eta$ times at low states. We use the
following table for words wholly contained in low windows.

| $r$ | Forward exponents |
|---:|---|
| 7 | $(1,1,2)$ |
| 11 | $(1,2,2)$ or $(1,2,3)$ |
| 15 | $(1,1,1,2)$ or $(1,1,1,3)$ |
| 23 | $(1,1,3)$ |
| 27 | $(1,2,1)$ |

The preceding exponent determines $t$ by its parity. Each
word forces the indicated residue by reversing its odd steps
from an odd endpoint, and its proper and complete prefixes
through four shortened steps have positive margin.
All exponents between low states are at most three. We use
the full fourth exponent on the row for 15 so that a possible
31 near an outlier is never counted there.

The counting claim is that the low states include at least
$\eta$ visits at 7 modulo 32 and at least $\eta$ survivors
outside $\{\pm1\}\bmod9$. Further, every residue in
$$
 D=\{9,13,25,29\}\pmod{32}
$$
with **either** sign modulo three is realized by multiplying
two abundant codes. A repeated code is allowed, with different
actual states.

To test a pair target $(d,t)$, the complement of code $(x,a)$
is $(d/x\bmod32,t\mathbin{\mathrm{xor}}a)$. Retain unordered
edges whose two codes are in the table, including loops.
Failure forces at least one nonabundant endpoint on every
edge. For each choice of one such endpoint per edge, forbid
all its table words prefixed by a digit of the required parity.
There are at most six edges for each target and 116 choices
in total. We also test the forbidden word $(1,1,2)$ and the
family of words $(a,b,1,j)$ where $j=1,2$ and
$$
 (3(-1)^a+1)2^{-b}\not\equiv\pm1\pmod9.
$$
Indeed the state after $a,b$ has that residue, and $1,j$
ensures survival. Thus each of the 118 failures gives fewer
than $6\eta$ low starts of the corresponding forbidden types.

## 4. Verifying the word counts

Use the arithmetic and minimum-anchored word recurrence of
[the band proof](Cycle-product-band.md), §§1–4. Its lower
height and continued fraction estimates depend only on the
minimum and period. In particular $s\ge2^{36}$ and
$2m<8230s^2$. We use $Q=2^{40}$, $P=643173071355$ and width
$Q+2(P+1)+2^{20}$ in units of $1/Q$. This covers ideal log
height paths of all-low windows since
$\log_2(9/2)=1+2\log_2(3/2)$. The error bounds from that proof
apply throughout each such window. The checker uses the
[forbidden-word automaton](Cycle-product-transfer.md) at this
width, computing counts $A_j$ of avoiding words by splitting
at their unique ideal minimum.

For $s\ge2^{130}$ let $k$ be least with $3^k\ge2m$.
All-low windows of this length have distinct words since odd
endpoints with the same word differ by a multiple of $2\cdot3^k$,
but lie in an interval of length $7m/2$. Put
$B_i=A_{256}^{\lfloor i/256\rfloor}A_{i\bmod256}$. This upper
bounds the avoiding count by splitting into pieces. Each test
checks $A_{256}^2<3^{256}$ and for $1\le i\le512$ either
$$
 i\le256\ \text{and}\ 2B_i<2^{130}
 \qquad\text{or}\qquad 4\cdot8230B_i^2<3^{i-1}.
$$
The second test persists on adding 256 above the first block.
Thus at most $s/2$ windows can be all low and avoiding.
But at most
$21001(1/100000+6/10^6)s<s/2$ windows can contain either
an outlier or an indicated forbidden start. This uses
$k\le21000$ and counts only matches wholly inside the window.

For $s\le2^{130}$ use the 162 remaining intervals of
[the height proof](Cycle-height-exclusion.md), §3.
For each interval let $b\le s$ be the lower endpoint and
$m_0>m$ the upper bound from the twelve-phase estimate.
Take $j$ least with $4\cdot3^j>7m_0$. Then $j\le256$ and
the same endpoint uniqueness applies. Over all tests
$$
 \max A_j/b=49441909465/68764022656<0.72.
$$
Here $257(1/100000+6/10^6)<0.28$, again a contradiction.
This proves the counting claim.

## 5. Hitting the specified visits

All pair targets from $D$ have independent choice of sign.
At least one abundant code has residue 11 or 27, since a
pair giving 13 requires one factor equal to $3\bmod8$.
At least $\eta/2$ low survivors of residue 7 have a common
sign. This suffices to use a 7 as an additional factor.
The large code counts let us select distinct visits while
omitting the two prescribed states.

* A target of residue 19 is $11\cdot25$ or $27\cdot9$
  modulo 32. Use whichever initial factor is available and
  realize the remaining pair with the required sign.
* The minimum must be $3\bmod4$ since any odd state above 1 that is
  $1\bmod4$ drops within two steps. The residues 3 and 19
  drop by step four, and 23 by step five, so only
  $7,15,27,31\bmod32$ remain. The residues $15,27,31$
  are $7$ times $25,13,9$ respectively, and $7$ itself is
  $7\cdot9\cdot25$ modulo 32.
* Write $h=(2^e m-1)/3$. Necessarily $e\ge2$. For $e=2$,
  $h$ is 9 or 25 modulo 32. For $e=3$ it is 29.
  For $e\ge4$ it is 5 or 21, realized by $9\cdot29$
  or $9\cdot13$ modulo 32, respectively.

For the sign assertions, $F(x)\equiv(-1)^{e(x)}\bmod3$.
At the second odd step the table factors of class $3\bmod8$
reach sign $+1$, and those of class $7\bmod8$ reach sign $-1$.
Each pair giving 9 or 25 has equal types, hence positive
product sign at that time. A 19 target has negative sign then,
and so does $F^2(h)=F(m)$. When $e=3$, already $F(h)=m$ is
negative modulo three while both factors have negative sign
after one step and hence positive product.

## 6. Lifting the congruences

For each abundant code choose its majority lift modulo 192.
This retains at least $\eta/2$ available positions in each code.
Fix a realization by those lifted codes for each of the eight
pair products modulo 96. Each of these has just two possible
lifts modulo 192. For each of the $2^8$ assignments the
certificate checks that products of three lifted pairs cover
all 32 units $1\bmod4$ modulo 192. An extra survivor changes
the target coset to $3\bmod4$. All seven visits can be distinct.

For the general modulus let $G$ be its unit group. Removing
fewer than $\eta$ states leaves every abundant code represented
and a survivor outside $\{\pm1\}\bmod9$. The remaining low
survivors still generate $G$. Indeed their pair products include
both $1$ and $5\bmod8$, each with either sign modulo three.
A survivor $3\bmod4$ provides the other coset. This covers all
units modulo 24. For $J\ge3$, the kernel of reduction from
the units modulo $2^J$ to those modulo eight consists of squares.
For example $5^{2^i}-1$ has valuation $i+2$ for $i\ge1$ by
successive squaring, so $25$ generates this kernel. The
sign modulo three contributes one more order-two coordinate.
A subgroup surjecting modulo the squares of a finite abelian
two-group is the entire group, since repeated squaring kills
any residual quotient.

The three-primary part has order $3^{K-1}$. For $K\ge2$
the square of a survivor outside $\{\pm1\}\bmod9$ generates
this part after projection, because its difference from 1
has valuation one at three, and cubing raises it by one each
time. Surjectivity on both primary parts gives the whole group
by coprimality. In a finite group inverses are positive powers,
so arbitrary products suffice when repetitions are allowed.

For distinct factors begin with product set $\{1\}$ and reserve
two states to omit. While the set is proper, some remaining
survivor translates it to a different set, provided fewer than
$\eta$ visits have been removed. Adjoin that translate and
remove the chosen visit. This strictly increases the size, and
each element is still a product of distinct chosen visits.
To include a nonempty representation of 1, if needed multiply
a representation of the inverse of one more unused factor by
that factor. At most $|G|$ choices beyond the reserved states
are needed, proving the stated bound.

Run `python3 experiments/cycle_target_position.py` with
assertions enabled from the repository root. The checker
imports the exact word count and rational helpers from the two
product certificates.

