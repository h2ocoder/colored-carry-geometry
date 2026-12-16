# Can the product target land exactly on the minimum?

[Product transfer](Cycle-product-transfer.md) · [Global height restriction](Cycle-height-exclusion.md) · [Exact examples](../experiments/cycle_minimum_return.py)

Let $F$ be the odd-to-odd Collatz map, so that
$2^{e_i}x_{i+1}=3x_i+1$ on successive positive odd states.
Let $T$ be the shortened map with one halving per step.
For an integer cycle of minimum $m>1$ and odd maximum $M$, the
target $z=19\bmod32$ first falls at shortened step four. It gives
$T^4(z)=(9z+5)/16$. Hence a cycle requires $z\ge(16m-5)/9$.

**The minimum can force equality in this test.** If
$m\equiv2\pmod9$, then either
$$
 M\ge (64m-11)/9
 \quad\text{or}\quad
 z=(16m-5)/9
$$
is an actual odd state on the cycle with $F^2(z)=m$.
This holds at every period. In the second case, if also
$m\equiv20\pmod{27}$ and $m\equiv3\pmod8$, then for
**any** $L\ge4$ and $K\ge1$ there is a positive odd $a$ with
$$
 m^a\equiv z\pmod{2^L3^K}.
$$
The power drops at step four, while the minimum never falls.

The distinction between attaining the lower bound and crossing
it is essential. There are arbitrarily long **integer segments**
with the following properties. Use $x_0=m$, $z=x_{-2}$,
$w=x_4$, $u=x_{12}$, and an arbitrarily large integer $s$.

* The unique minimum on $-s<i<s$ is $m$, and the maximum
  is $(8m-1)/3$. The first smaller odd state after $m$ occurs at
  $i=s$, with $x_s/m$ arbitrarily close to one.
* The numbers $m,w,u$ all survive four shortened steps, and
  $T^4(z)=m$ exactly.
* The minimum itself is a factor in the match
  $$
   mwu\equiv m^7\equiv z\pmod{192},\qquad
   F^2(m)F^2(w)F^2(u)\equiv-F^2(z)\pmod3 .
  $$
  The power-match assertion above holds to arbitrary precision.

These segments are obtained from a family of positive rational
cycles with the same features except that $x_s=m$. Their
denominators are coprime to six. Parity and the stated modular
tests therefore make sense on those cycles too. The integer
segments do not close. This illustrates how the exact local
product obstruction is compatible with a minimum, while
[global counting](Cycle-height-exclusion.md) can rule out
a closed integer cycle of the same height in its stated range.

## 1. A valuation restriction before the minimum

Every odd state on a cycle is a unit modulo three. The inverse
step $P_e(y)=(2^e y-1)/3$ requires $y\equiv(-1)^e\pmod3$.
Successive choices of the same parity satisfy
$P_{e+2}(y)=4P_e(y)+1$. In particular, in the interval
$[m,4m]$ there is at most one eligible predecessor at any state.

Set $c=1$ if $m\equiv1\pmod3$, and $c=2$ otherwise.
Write $cm-1=3^r v$ with $3\nmid v$. Then $r\ge1$.
Either
$$
 M\ge(16cm-1)/3,
$$
or the preceding $r$ states are forced to be
$$
 x_{-j}=1+(4/3)^j(cm-1)\quad (1\le j\le r),
 \qquad v\equiv1\pmod3 .
$$
Indeed the incoming exponent at $m$ is at least two, since
$P_1(m)<m$. Its smallest possible value is two for $c=1$
or three for $c=2$. The resulting predecessor is $P_2(cm)$.
Using an exponent at least two higher already gives
$(16cm-1)/3$ or more. As long as $j<r$, the displayed
predecessor is $1\bmod3$ and the smallest possible next
inverse choice is again $P_2$. Any larger choice clears the
same height threshold because $P_2(x)=1+4(x-1)/3$ increases
values above one. At the last step $1+4^r v$ must be a unit,
so $v\equiv1\pmod3$. For example, under $M\le4m$, the
possible $r$ satisfy $r\le4$ for $c=1$ and $r\le2$ for $c=2$.
For $c=1,r\ge5$ this uses $m\ge1+3^5$.

If $m\equiv2\pmod9$, the predecessor $P_3(m)$ is forced
unless $M\ge(32m-1)/3$. This predecessor is $2\bmod3$.
The next inverse step is therefore either $P_1$, yielding
$z=(16m-5)/9$, or has exponent at least three, yielding at
least $(64m-11)/9$. The digits $(1,3)$ out of $z$ give
$z\equiv19\pmod{32}$. When $m\equiv2\pmod{27}$ this $z$
would be divisible by three, so the large excursion is mandatory.

There is a related test if $m\equiv4\pmod9$.
Either $M\ge(128m-53)/27$ or
$$
 z=(64m-31)/27\equiv19\pmod{32},
 \qquad F^2(z)=(4m-1)/3 .
$$
Indeed $P_2(m)\equiv2\pmod3$ and
$P_1(P_2(m))=(8m-5)/9<m$, forcing at least exponent three
there. The smallest sequence $P_2,P_3,P_1$ going backwards
gives the displayed $z$. Any larger choice in the first two
steps exceeds the threshold, and $P_2$ in place of the last
$P_1$ gives exactly that threshold.

## 2. Simultaneous binary and ternary powers

When $m\equiv20\pmod{27}$, the endpoint target
$z=(16m-5)/9$ is $2\bmod3$. Since $m\equiv2\pmod9$,
$v_3(m^2-1)=1$. Successive cubing increases this valuation
by one each time. Thus $m$ has order $2\cdot3^{K-1}$
modulo $3^K$, the number of units. An odd exponent class
represents $z$ there. If $m\equiv3\pmod8$, then
$v_2(m^2-1)=3$, and successive squaring increases this
valuation by one. The odd powers have depth two and run
through the $2^{L-3}$ residues equal to three modulo eight.
Hence a unique odd exponent class modulo $2^{L-2}$ gives
$z$ modulo $2^L$. The two exponent classes agree modulo
two, the greatest common divisor of their periods. This
gives the simultaneous assertion by the Chinese remainder
theorem. All its positive solutions give a power $3\bmod16$
and hence a true drop at step four, for $m>1$.

### Which odd primes can the target share with the minimum?

The two forced branches above have exact common factors
$$
 \gcd(m,z)=
 \begin{cases}
  \gcd(m,5), & 9z=16m-5,\\
  \gcd(m,31), & 27z=64m-31.
 \end{cases}
$$
This follows by reducing the equations modulo $m$, since
$3\nmid m$. The constants 5 and 31 also occur in the
[prime-index chain](Prime-index-carries.md). The equations
explain their role here without assuming any law for that chain.

In the first branch every nontrivial cycle minimum has a prime
$p\equiv3\pmod4$ dividing $m$, necessarily $p\ge7$. Indeed
$m\equiv1\pmod4$ would give $(3m+1)/4<m$ in two shortened
steps. Thus $p\nmid z$. No product containing $m$ can agree
with $z$ modulo $p$, even when simultaneous binary and ternary
agreement holds to arbitrary precision. If such a product $P$
shares the first four decisions of $z$, then
$16 T^4(P)\equiv5\pmod p$, whereas $T^4(z)=m\equiv0\pmod p$.
This additional mismatch does not require preservation of a
product along the orbit.

## 3. A family meeting the boundary

Write $\rho=\log_2(3/2)$ and take arbitrarily large $s\ge24$
with $n=\lceil s\rho\rceil$ and $0<d=n-s\rho<1/32$.
We may take $d\to0$ by irrational rotation. Begin with
the digits
$$
 e_i=1+\lfloor(i+1)\rho\rfloor-\lfloor i\rho\rfloor
 \quad(0\le i<s-3)
$$
and exchange the adjacent digits $(2,1)$ at indices $15,16$
for $(1,2)$. Append the final three digits $(1,1,3)$.
The total is $N=s+n$ because
$\lfloor(s-3)\rho\rfloor=n-2$.

Put $E_i=\sum_{j<i}e_j$ and $H_i=i\log_2 3-E_i$.
For $1\le i\le s-3$ the height $H_i$ equals $\{i\rho\}$
except at $i=16$, where $H_{16}=16\rho-8$.
The final heights are
$$
 H_{s-2}=2-2\rho-d,\qquad H_{s-1}=2-\rho-d,\qquad H_s=-d.
$$
All proper nonempty prefixes have positive height, and
$H_i<H_{s-1}$ for $1\le i<s-1$. The only exceptional
comparison uses $17\rho+1/32<10$, which follows by
raising $3/2$ to the 544th power.

Starting at $y$, composition of the prescribed rational maps
gives $(3^s y+C)/2^N$ with
$C=\sum_{i=0}^{s-1}3^{s-1-i}2^{E_i}$. The unique positive
fixed point is $y=C/(2^N-3^s)$. The same formula for every
rotation gives each cyclic value $y_i$ odd numerator and
denominator coprime to six. The numerator is a unit modulo
three by its final summand. The prescribed digits are exact.
Since there is just one digit three, the least odd period
is $s$. Moreover $y\ge1/[3(2^d-1)]\to\infty$.

For $0<i<s$, the ratio $y_i/y$ is $2^{H_i}$ times the product
of corrections $1+1/(3y_j)$ over $0\le j<i$. The latter
strictly increases with $i$. The positive proper heights
and the comparison to $H_{s-1}$ show that the minimum is $y$
and the maximum is $y_{s-1}=(8y-1)/3$.

### The matching factors

For the rational cycle or for the integer paths below, the
following digits give the indicated residues. The incoming
digit gives the sign modulo three. The outgoing digits fix
the indicated residue modulo 64 by direct substitution in
$2^{e_i}x_{i+1}=3x_i+1$ with odd outputs.

| Index | Incoming | Outgoing | Residue modulo 64 | Residue modulo 192 |
|---:|---:|---|---:|---:|
| $-2$ | 1 | $1,3,1$ | 19 | 83 |
| 0 | 3 | $1,2,1,2$ | 59 | 59 |
| 4 | 2 | $1,2,2$ | 43 | 43 |
| 12 | 2 | $1,2,1,1$ | 27 | 91 |

Since $59\cdot43\cdot91\equiv59^7\equiv83\pmod{192}$
the match follows. The three factors have digits $(1,2)$
while the target has $(1,3)$, giving opposite signs after two
odd steps. The target returns to the minimum in exactly
those two steps. The last three digits $(1,1,3)$ also give
$x_{-3}=(32x_0-19)/27$, forcing $x_0\equiv20\pmod{27}$.

## 4. Copying the two sides into integers

Use the rational cycle indexed periodically and choose an
arbitrarily large positive integer $m>y$ with
$$
 m\equiv y\pmod{2^{N+6}3^{s+1}}.
$$
This is possible because the denominator is a unit modulo
six. Iterate from $x_0=m$ forward with the prescribed digits
through $i=s$, and backwards through $i=1-s$. For negative
indices put $E_i=-\sum_{i\le j<0}e_j$. Subtraction gives
$$
 x_i=y_i+2^{H_i}(m-y),\qquad 2^{H_i}=3^i2^{-E_i}.
$$
All these values are integers. In fact, starting at $m$,
the only possible denominators are powers of two in the
forward direction and powers of three in the reverse direction.
The displayed difference has both valuations nonnegative,
with $v_2\ge6$ and $v_3\ge1$, by the choice of $m$.
This also copies every residue modulo 192. Thus all the
successive odd-to-odd steps are genuine.

For $-s<i<0$ we have $H_i=H_{s+i}+d$.
Consequently the slopes at all nonzero indices between
$-s$ and $s$ are strictly greater than one and at most
$2^{2-\rho}=8/3$, attained at $i=-1$.
The rational bounds therefore carry over to $x_i$,
giving $m<x_i\le(8m-1)/3$ for every such index.
Finally
$$
 x_s=y+2^{-d}(m-y)<m,\qquad
 0<\frac{m-x_s}{m}<1-2^{-d}.
$$
The relative undershoot can be arbitrarily small. There is no
repeat before $x_s$, since a repeat would make $x_s$ equal to
a preceding value at least $m$.

The [checker](../experiments/cycle_minimum_return.py) uses
exact integers and fractions. It verifies the two-sided
construction for $s=41,94,306$, including simultaneous power
lifts modulo $2^{96}3^{48}$. These examples keep every local
test in the table and lose exact closure. A global argument
would still have to exclude that closure on the full range
of permitted heights.
