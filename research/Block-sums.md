# Short sums give an upper bound on shift rank

21 December 2026 · [Equal blocks](Block-clock.md) · [Lean](../lean/ColoredCarry/BlockSums.lean) · [Denominators and tensor cost](Squared-denominators.md) · [Checks](../experiments/check_block_sums.py) · [Data](../experiments/block_sum_results.json)

If two short sums of boundary values agree, the agreement propagates
through every following block. Thus on independent phases, distinct
lists of multiplicities must give distinct integers in a short
interval. Counting the lists bounds the number of independent phases
**from above**. This is complementary to the lower bounds from
[missing frequencies](Cycle-rank-certificate.md).

One consequence improves the [carry span bound](Block-clock.md#3-a-uniform-bound-on-the-span-of-carries)
on an integer cycle with at least three equal-length blocks of
equal odd count. In the notation of that note, for $B=2^k$,
$\delta=1-3^s/B$, $\rho=\log_3 2$, the span satisfies

$$
             S>\tfrac34\delta B^\rho.
$$

In fact $S>3B^\rho/20$ regardless of how small $\delta$ is.
For **at least seven blocks** one also has

$$
             S>\max\{\sqrt{5\delta/12}\ B^{(1+\rho)/2},\
                             B^{(2+\rho)/3}/11\}.
$$

More generally, if the number of blocks and the length of each
both grow without bound then $S\ge B^{1-o(1)}$. This concerns the
carry range measured in steps of its gcd spacing. It puts no upper
bound on the number of blocks in a general cycle. A
[rescaling](#3-a-bound-independent-of-the-gap-between-powers) lets
one place the cuts anywhere when the number of pieces divides both
the period and the odd count.

## 1. The integer packing lemma

Let $i$ range over a finite collection of phases. For every
$t\ge0$ suppose integer streams satisfy

$$
 B v_i(t+1) = A v_i(t) + g w_i(t) + d_t,\qquad
 B\ge2,\qquad \gcd(B,g)=1.                                   \tag{1}
$$

At each time the digits $w_i(t)$ lie in some interval of length $S$,
and the initial values $v_i(0)$ lie in an interval of length $L$.
The coefficients $A,g$ and the digits may have either sign. The term
$d_t$ is the same for every phase. Put

$$
                W_i=(1,w_i(0),w_i(1),\ldots).
$$

Take $m+1$ phases whose columns $W_i$ are independent over
$\mathbb Q$. Let $K$ be a nonnegative integer with $KS<B$.
Then any collection $\mathcal D$ of distinct integer coefficient
vectors on these phases with fixed sum and $\ell^1$ norm at most
$K$ satisfies

$$
 \boxed{\quad |\mathcal D|\le KL+1 .\quad}                  \tag{2}
$$

In particular all nonnegative coefficient lists of sum $K$ give

$$
               \binom{K+m}{m}\le KL+1.                     \tag{3}
$$

**Proof.** Subtract any two lists, obtaining $c$ of sum zero
and $\sum |c_i|\le 2K$. Write $z_t=\sum c_i v_i(t)$ and
$h_t=\sum c_i w_i(t)$. Subtracting the midpoint of the digit
interval in the second sum gives $|h_t|\le KS$. If $z_t=0$ then
$Bz_{t+1}=gh_t$. Coprimality gives $B\mid h_t$, and hence
$h_t=z_{t+1}=0$. Thus $z_0=0$ would give $\sum c_i W_i=0$,
forcing equality of the two lists. Subtracting the midpoint of
the initial interval gives $|z_0|\le KL$ for every pair of lists.
The resulting integers have diameter at most $KL$, proving (2).
Counting multisets proves (3).

The Lean results [`propagate`, `unique`, `packing` and `binomial`](../lean/ColoredCarry/BlockSums.lean)
prove these statements including the multiset count. The remaining
specializations and the estimates below are paper arguments.

### Signed coefficients

Put $d=m+1$, $u=K\bmod2$ and take **all** signed lists of norm
at most $K$ and sum $u$. Their number $H_d(K)$ is

$$
 \sum_{a=0}^{\lfloor K/2\rfloor}
 \ \sum_{i+j\le d}
 \binom di\binom{d-i}j C(a+u,i) C(a,j),                    \tag{4}
$$

where $C(t,j)=\binom{t-1}{j-1}$ for $t,j>0$, $C(0,0)=1$
and the other boundary values are zero. Choose the positive
and negative supports, then compose the respective masses
$a+u$ and $a$ into positive parts. In particular

| Number of phases | $K=2l$ | $K=2l+1$, $t=l+1$ |
|---|---:|---:|
| 3 | $1+3l(l+1)$ | $3t^2$ |
| 4 | $(10l^3+15l^2+11l+3)/3$ | $(10t^3+2t)/3$ |

These formulas follow from (4), or by differencing a column at
successive $l$ to count lists of exact norm. Thus for $K\ge1$,
three phases force $L\ge3(K+1)/4$, and four force
$L\ge5(K+1)^2/12$. For arbitrary $d$ and $K=2$, the lists of
mass zero give $2L\ge d(d-1)$ by counting the ordered differences.

## 2. Application to the original block clock

Let an orbit in lowest terms have positive numerator $x$, fixed
odd denominator $Q$ and least period $kr$. Cut into $r\ge2$
blocks of length $k$, each containing $s\ge1$ odd steps. With
$y_i=x_{ki}$ and the [ordinary carry](Block-clock.md#setup) $c_i$
of that block we have

$$
  B y_{i+1}=A y_i + Qc_i,\qquad A=3^s,\qquad B=2^k>A .
$$

Let $G=\gcd_i(c_i-c_0)$, positive since the boundary values are
distinct, and put

$$
 w_i=(c_i-\min c)/G,\quad S=\max w_i,\quad
 R=(B^r-A^r)/(B-A),\quad g=\gcd(QG,R),\quad \Gamma=QG/g .
$$

The [width lemma](Block-clock.md#1-width-and-local-divisibility)
shows that $U_i=(y_i-y_0)/\Gamma$ is integral. Indeed after
iterating the recurrence around the cycle, subtract two resulting
numerators. The differences of the carries divided by $G$ sum
to zero. Their weights $B^j A^{r-1-j}$ all agree modulo $B-A$,
so $QG\mid R(y_i-y_0)$. Substitution gives

$$
            B U_{i+1}=A U_i+g w_i+d
$$

with $d$ a constant integer, and $\gcd(g,B)=1$ since $R$ is odd.
Thus (1) holds on the shifts $v_i(t)=U_{i+t}$.
Use $L=\max U-\min U$. The same width lemma gives
$(B-A)L+2A\le gS$.

Let $\nu$ be the number of active nonconstant frequencies in
the block carry stream, counting every root. By Fourier inversion
there are exactly $\nu+1$ independent augmented digit columns.
The original boundary stream $y$ has the same nonconstant
frequencies because $BS_{\rm time}-A$ is invertible on periodic
sequences, and its mean is positive. Therefore

$$
 \operatorname{rank}_{\mathbb Q}(y_{i+j})=\nu+1,\qquad
 \binom{K+\nu}{\nu},\ H_{\nu+1}(K)\ \le\
  1+K\left\lfloor\frac{gS-2A}{B-A}\right\rfloor ,
 \quad K=\left\lfloor\frac{B-1}{S}\right\rfloor.             \tag{5}
$$

For the cyclic tensor $y_{i+j+l}$ this is an **upper bound**
on the exact wire cost $\tfrac32\log_2(\nu+1)$ by the
[Fourier and slice calculation](Sums-of-delays.md#the-cyclic-case).
It concerns the samples taken at block boundaries. An estimate on
these samples alone does not give the same upper bound for the
$kr$ individual phases. The full rank is at least $\nu+1$,
by selecting the boundary submatrix.

### The improved bounds for integer cycles

Set $Q=1$. The largest possible carry puts all odd steps last, so

$$
       (B-A)L\le gS-2A < GS
            \le B((3/2)^s-1) < B^{2-\rho},\qquad
       L< B^{1-\rho}/\delta.                               \tag{6}
$$

The final inequality uses $s<\rho k$. The block stream has least
period $r$, since a smaller period for $c$ would give one for $y$
by (1) and then a repeat in the original orbit. The shift on the
nonconstant span has finite order exactly $r$. For $\nu=1$ the
only possibility is $r=2$. For $\nu=2$ a primitive frequency must
have order $3,4$ or $6$ for that frequency's rational conjugates
to have size two. More explicitly, order two alone supplies only
one frequency, and every order above two supplies all its
$\varphi(d)$ conjugates. Thus $r\ge7$ implies $\nu\ge3$.

Apply the signed bounds after (4) with $K+1\ge B/S$. For $K>0$
we obtain

$$
 S\ \ge\frac{3B}{4L}\quad(\nu\ge 2),\qquad
 S\ \ge B\sqrt{\frac{5}{12L}}\quad(\nu\ge 3).
$$

For $K=0$ both bounds follow from $S\ge B$ and $L\ge1$.
Combining with (6) proves the two displayed bounds at the start.
For the first, the earlier uniform constant was $1/18$. Here
$3/4$ is obtained without a resultant estimate.

For each fixed $2\le m\le\nu$ apply (3) only to $m+1$ phases.
As $\binom{K+m}m-1\ge K(K+1)^{m-1}/m!$, one gets

$$
 S\ \ge\frac{B}{(m! L)^{1/(m-1)}}
 \ >\left(\frac{\delta}{m!}\right)^{1/(m-1)}
     B^{\,1-(1-\rho)/(m-1)} .                             \tag{7}
$$

This also holds if $K=0$. As $r$ tends to infinity so must $\nu$,
since the active orders have lcm $r$ and only finitely many orders
have bounded totient. Even with just $\delta\ge 1/B$, first fixing
$m$ and then taking it arbitrarily large proves the stated
$B^{1-o(1)}$ lower bound. The explicit form (5) can be used
without taking any limits.

### When one can bound the full shift rank

For a rational orbit, let $b$ be the number of different layouts
used. Write $E$ for the $\nu+1$ active characters of $y$, including
the constant. The following optional extension uses no assumption
about the size of $K$.

For a fixed position $j$ within a block,
$2^j x_{ki+j}=3^{s_i(j)} y_i+Q c_i(j)$ with the prefix count
and prefix carry of its layout. The full carry determines the whole
layout, since it specifies the input modulo $2^k$ by the block
equation, and parity recovery determines the word. Both coefficients
are therefore functions of $w_i$, hence polynomials on its $b$
values of degree at most $b-1$. Each such subsequence is a sum of
characters in the $b$-fold product set $E^b$, since $w$ is supported
on $E$. By Fourier inversion in the $k$ positions, all surviving
frequencies of $x$ must have $k$th powers in that set. Thus

$$
  \operatorname{rank}_{\mathbb Q}(x_{i+j})_{i,j<kr}
   \ \le\ k |E^b|\ \le\ k\min\left(r,\binom{\nu+b}{b}\right).  \tag{8}
$$

This estimate uses the number of layouts. In the integral case
the [distinct-factor result](Block-clock.md#4-heights-and-repeated-factors)
already forces $b=r$, so (8) then gives only the elementary full
period bound. The upper bound in (5) on the boundary tensor has
a different source.

## 3. A bound independent of the gap between powers

The $\delta$ in (6) can become very small. The following estimates
avoid it. They also allow **any placement of the cuts** into $r$
nonempty pieces, including pieces which expand and pieces with
no odd step. We require the period to be $kr$ and the total
odd count $sr$ with $k,s$ integers and $r\ge2$.

### Equalizing unequal blocks

Number the cuts $0=t_0<t_1<\cdots<t_r=kr$. Let $m_i$ count
the odd steps strictly before $t_i$. Set
$\ell_i=t_{i+1}-t_i$, $h_i=m_{i+1}-m_i$. Use nonnegative
offsets

$$
 a_i=(t_i-ik)-\min_j(t_j-jk),\qquad
 b_i=\max_j(m_j-js)-(m_i-is).
$$

Then $a_r=a_0$, $b_r=b_0$ and

$$
     k+a_{i+1}=a_i+\ell_i,\qquad b_{i+1}+h_i=b_i+s .
$$

For the actual carry $c_i$ of piece $i$ put

$$
 Y_i=2^{a_i}3^{b_i}x_{t_i},\qquad
 C_i=2^{a_i}3^{b_{i+1}}c_i,\qquad
 F=Q\,2^{\max a_i}3^{\max b_i}.
$$

Multiplying the actual block equation by $2^{a_i}3^{b_{i+1}}$ gives
$B Y_{i+1}=A Y_i+Q C_i$ with the same $A=3^s,\ B=2^k$ throughout.
The equality $B>A$ follows from the full positive cycle equation.

**The $Y_i$ are distinct.** The reduced denominator is prime to
three since it divides $B^r-A^r$. No numerator is a multiple of
three. Otherwise going backwards from it would force every input
even. Equality $Y_i=Y_j$ with $i<j<r$ would therefore require
$b_i=b_j$. The odd count between these two cuts is exactly
$(j-i)s$, so both arcs contain odd steps. But the two original
numerators differ by a factor which is a power of two. From the
larger one, repeated halving reaches the smaller with no odd
step, contradicting the distinctness of phases in a least period.
The Lean results [`normalize` and `Cycle.separate`](../lean/ColoredCarry/BlockClock.lean)
prove the block identity and the separation under the displayed
offset balances.

Recompute $G,S,g,\Gamma,U,L,\nu$ using $Y,C$ in place of $y,c$.
In particular **$S$ now uses the rescaled carries**. Equation (5)
applies to this new boundary tensor, since both the recurrence
and distinctness hold. If all blocks have the original common
length and count then $F=Q$, $Y=y$, $C=c$.

### Two estimates for the width

The carry of any word of length $\ell$ and weight $h$ is at most
$2^\ell((3/2)^h-1)$, including when $h=0$. Hence

$$
 QC_i < Q B(3/2)^s\,2^{a_{i+1}}(3/2)^{b_i}2^{b_{i+1}}
                \le F B(3/2)^s < F B^{2-\rho}.
$$

A maximum boundary value is at most $Q\max C/(B-A)$. Each step
on the rescaled boundaries is at least $A/B$ times the previous
value. The minimum occurs within the next $r-1$ steps from
the maximum. Since $\Gamma\ge1$,

$$
 \begin{aligned}
 L &\le (1-(A/B)^{r-1})\frac{Q\max C}{B-A}\\
   &< F B^{1-\rho}\min(r-1,\delta^{-1})
     \ \le\ F B^{1-\rho}\min(r-1,B).
 \end{aligned}                                                \tag{9}
$$

The first choice is useful when the number of independent shifts
is small, since it bounds $r$. The second works even if $r$ is large.

### Consequences at all block counts

For $r\ge3$ we obtain

$$
                 S>\frac{3B^\rho}{20 F}.                     \tag{10}
$$

For $r\ge7$ we obtain in addition

$$
                 S>\frac{B^{(2+\rho)/3}}{11 F^{1/3}}.          \tag{11}
$$

Here is the short finite calculation used in the proof. If the
sum of $\varphi(d)$ over the active nonconstant orders is at most
$\nu$, their lcm is bounded by the corresponding table entry.

| $\nu$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Largest lcm | 6 | 6 | 12 | 12 | 30 | 30 | 60 | 60 | 120 | 120 | 210 |

Only $d\le288$ need be tried since $\varphi(d)^2\ge d/2$,
by multiplying the prime power estimates. Initialize the cost of
1 to zero. For $d=2,\ldots,288$ retain every old lcm with its
cost and add the lcm with $d$ at cost increased by $\varphi(d)$.
Keep the least cost per lcm and discard costs above 12.
This is [`small_ranks`](../experiments/check_block_sums.py).

For (10), $\nu=2,3$ give $r\le6$, so $S\ge3B/(4L)$ and
(9) suffice. For $\nu=4$ take $m=4$ in (7) and $r\le12$.
The required comparison uses $264^{1/3}<20/3$. For $\nu\ge5$
take $m=5$ and $L<F B^{2-\rho}$. Since $3\rho<2$ and
$120^{1/4}<20/3$, the conclusion follows. In these applications
we use the first inequality of (7), valid for every $L$.

For (11) we have $\nu\ge4$. If $4\le\nu\le12$ choose $m=\nu$
in (7) and $L<(r-1)F B^{1-\rho}$. Each table entry satisfies
$\nu!(r-1)<11^{\nu-1}$. For $\nu\ge13$ choose $m=13$ and
$L<F B^{2-\rho}$. We use $13!<11^{12}$ and
$1-(2-\rho)/12>(2+\rho)/3$, again by $3\rho<2$.

More generally for any fixed $m\ge2$ a lower bound of order
$B^{1-(1-\rho)/(m-1)}F^{-1/(m-1)}$ holds for every $\nu\ge m$.
Use (7) with $m$ if $\nu<1+4(m-1)$, when the lcm is bounded in
terms of $m$. Otherwise use (7) with $1+4(m-1)$ and the bound
$L<F B^{2-\rho}$.

## 4. Checks and limitations

```bash
python3 experiments/check_block_sums.py | diff -u experiments/block_sum_results.json -
```

The program checks the normalizations, both counts and both ranks
for **3,894 marked primitive words** with $(k,r)=(2,6),(3,5),(4,4)$
or $(5,3)$. It runs through all $K$ satisfying $KS<B$.
A second test checks **42,552 partitions**. These are all cuts
from time zero on the eligible marked words of lengths four
through ten and a seven-block test on the word of seven ones
followed by seven zeros. Of these, 36,332 contain at least one
piece with no odd step. The program tests the rescaled equation,
the distinctness, both bounds underlying (9), and the rank and
packing inequalities. The [application to two families](Squared-denominators.md) uses
the same lemma at radix 16.

An arbitrary cycle need not have a nontrivial common divisor
of its length and odd count. For uneven cuts the discrepancy
factor $F$ can also be very large. They limit candidate equal-block cycles
and give a lower bound on the denominator in a tensor construction.
They leave the general integer-cycle and boundedness questions open.
