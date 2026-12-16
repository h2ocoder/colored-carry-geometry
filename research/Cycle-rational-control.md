# What a rational cycle can imitate

[Exact checks](../experiments/cycle_rational_control.py) ·
[Prime growth](Cycle-prime-growth.md) · [Excursions](Cycle-fourth-moment.md)

An odd rational is a reduced fraction with odd numerator and odd
denominator. Apply $x\mapsto (3x+1)/2^e$ to such a fraction, with
$e$ chosen to make the result odd again. We construct positive
cycles for this rational map. They isolate the role of integrality.

In the table $s$ counts odd visits in a least period, $N$ is the sum
of their exponents, $m$ is the minimum rational value and $D$ is the
common reduced denominator. The last two rows count distinct prime
divisors across the reduced numerators and give a length at which
all cyclic windows of exponents are distinct.

| Quantity | Expanded example | Example specified by a formula |
|---|---:|---:|
| $s$ | 55,080 | 4,652,001,375,051,940 |
| $N$ | 87,300 | 7,373,247,732,760,580 |
| $m$ | $23,733<m<23,734$ | $2^{75}<m<2^{85}$ |
| $D$ | $(2^{87300}-3^{55080})/11$ | $D>2^{1024}$ |
| Visits above $5.1m$ | 31,277 | At least $s/20$ |
| Distinct numerator primes | 1,007 below 8,192 | At least 33 |
| Exponent window length | 172 | 1,740 |

Both examples satisfy the exact product law
$$
 0<\frac Ns-\log_2 3
  =\frac1s\sum_i\log_2\left(1+\frac1{3x_i}\right).
$$
Both fail the integer condition at the single prime **5**. The
cleared numerators $X_i=Dx_i$ obey $2^{e_i}X_{i+1}=3X_i+D$.
Thus any inference about integer $3x+1$ cycles that uses more than
the properties displayed here still needs its own justification.
In particular these examples do not refute an integer-cycle theorem.

## 1. Closing a word and testing divisibility

For positive exponents $e_0,\ldots,e_{s-1}$ put
$E_j=\sum_{i<j}e_i$, $N=E_s$ and
$$
 C=\sum_{j=0}^{s-1}3^{s-1-j}2^{E_j},\qquad R=2^N-3^s .
$$
When $R>0$, take $x_0=C/R$ and use the same formula with each
cyclic shift for $x_i$. If $C_i$ is the shifted numerator, then
$2^{e_i}C_{i+1}=3C_i+R$ by cancellation. Every $C_i$ is odd.
As $R$ is coprime to six, $\gcd(C_i,R)$ is constant. Consequently
$$
 D=\frac{R}{\gcd(C,R)},\qquad
 \text{integer cycle}\ \Longleftrightarrow\ R\mid C .
$$
The exponents are the exact binary valuations at every step.
Multiplying the step ratios proves the product law.

## 2. A word with one controlled failure of divisibility

Let $\beta=\log_2(3/2)$ and choose $p,q$ with
$0<p/q-\beta<1/q^2$ and $11<20p/q<12$.
Use $(p,q)=(179,306)$ or $(3164239950824,5409303924479)$ for
the two examples. Arbitrarily large choices are supplied by the
upper continued-fraction convergents of $\beta$.

Write $k=\lceil\log_2 q\rceil$. List the integers $0$ through
$q-1$ in binary, with exactly $k$ bits apiece, most significant bit
first. Replace bit number $b$, starting at zero in the whole list,
by a tile of 20 exponents with
$$
 t_b=\lfloor 20(b+1)p/q\rfloor-\lfloor20bp/q\rfloor
$$
entries equal to 2. All other entries are 1. The first five slots
are always 1. The table lists the **additional** slots equal to 1,
numbering from zero. Select a column by the bit and whether it
begins an index. At $b=0$ use the special column instead.

| $t_b$ | Initial 0 | Initial 1 | Later 0 | Later 1 | Special |
|---:|---|---|---|---|---|
| 11 | 6,8,11,14 | 6,8,11,18 | 6,8,12,16 | 6,8,13,15 | 6,8,10,14 |
| 12 | 6,8,10 | 6,8,14 | 6,8,18 | 6,10,13 | — |

The totals telescope to $s=20kq$, $N=20k(q+p)$, so $R>0$ and
$5\mid R$. For a tile $v$ let $C_v$ be its own numerator and $L_v$
its exponent sum. The nine local checks give
$$
 C_v-(2^{L_v}-3^{20})\equiv
 \begin{cases}
  1&\text{special tile},\\
  0&\text{other tiles}
 \end{cases}\pmod5.
$$
Indeed the special tile exchanges two adjacent entries of the
initial-zero tile. On concatenation, both $C$ and $R$ combine by
the same rule $C_{uv}=3^{s_v}C_u+2^{N_u}C_v$.
Thus $C-R\equiv 3^{s-20}\equiv1\pmod5$, forcing $5\mid D$.

The run of five 1s occurs exactly at tile starts, including across
the cyclic seam. From a tile one recovers its column and hence
the bit and its status as an initial bit. Every $20(2k+1)$ consecutive
exponents include at least $2k$ complete tiles and therefore a
complete index. Equal windows would identify the same index at the
same offset and so have the same start. The least odd period is
$s$, since returning to an earlier rational state repeats all future
exponents. Moreover the five initial 1s in each tile raise its
starting value by a factor greater than $(3/2)^5=243/32$.
At least $s/20$ odd visits exceed $(243/32)m$.

## 3. Size and prime factors for large parameters

Assume $q\ge2^{40}$ and put $\Delta=N-s\log_2 3$.
Then $0<\Delta<20k/q<1/2$. The sum of all log corrections
$\delta_i=\log_2(1+1/(3x_i))$ is $\Delta$.
At the start of tile $b$ the log height relative to $x_0$ is
$$
 \{20bp/q\}-20b(p/q-\beta)+\sum_{i<20b}\delta_i .
$$
Within each tile, for its first $j$ exponents and their number
$t$ of twos, the local table gives $-1<j\beta-t<4$.
The partial correction sum, including this prefix, stays between
zero and $\Delta$. Thus the total spread of log heights is at most
$6+2\Delta<7$, giving $\max x_i<128m$.
If $m\le1$, the product law would give
$\delta_i\ge\log_2(4/3)>20k/q$ at the minimum.
For $x_i>1$ we have $1/(4x_i)<\delta_i<1/(2x_i)$, whence
$$
 \frac{q^2}{512}<\frac{s}{512\Delta}<m<
 \frac{1}{2(p/q-\beta)} .
$$
For the displayed large example the checker bounds $p/q-\beta$
below by $2^{-86}$, giving the asserted upper bound on $m$.

A repeated **shorter** prefix forces the reduced numerators to be
large. Put $f=1+\lceil\log_2 k\rceil$, $h=k-f$. The indices
$1,\ldots,2^f-1$ start with $h$ zero bits. Their first $h$ tile
types depend on an initial fractional part through
$\lfloor u+20jp/q\rfloor$, $1\le j\le h$, $0\le u<1$.
There are at most $h+1$ patterns. Since $2^f-1>h+1$, two indices
start with the same $h$ tiles. The corresponding distinct integer
numerators differ by a multiple of $2^{31h}$ because every tile
has exponent sum at least 31. The height ratio then gives
$$
 \min X_i>2^{31h-7}.
$$
At $k=43$, $h=36$ this exceeds $2^{1109}$, so $D>2^{1024}$.

For $r\ge2$ successive numerators with $r(r-1)<31h-7$, each has
a prime at which its exponent strictly exceeds all the other
$r-1$ exponents. To prove this, two distinct positions $d$ steps
apart have gcd dividing the intervening $C_{i,d}$, since both
numerators are coprime to $D$. As every $e_i\le2$,
$$
 C_{i,d}\le\sum_{j<d}3^{d-1-j}4^j=4^d-3^d<4^d.
$$
At any one position the product of its gcds with all the others
is below $2^{r(r-1)}$, smaller than its numerator. If every prime
power of that numerator were matched somewhere else, it would
divide the product. The strict maxima therefore exist and require
$r$ different primes. This gives $r=33$ in the large example and
unboundedly many primes along the family.

## 4. Verification

~~~bash
python3 experiments/cycle_rational_control.py
~~~

The checker uses rational log enclosures, tests the tile identities
and checks the large parameters without expanding that word.
For the smaller example it constructs $C,R$, reduces by their gcd
11, traverses all 55,080 steps and checks exact return. It tests
every odd prime between 5 and 8,192 by reducing the recurrence
modulo that prime. The numerators are coprime to three by the
recurrence and $3\nmid D$. It compares exact cyclic binary strings,
obtaining minimum distinguishing lengths 172 for the exponent
sequence and 272 for the parity sequence with each $e$ represented
by a 1 followed by $e-1$ zeros.
