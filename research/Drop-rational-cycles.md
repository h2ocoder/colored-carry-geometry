# Common destinations can avoid a shared prime in rational Collatz cycles

[Exact checker](../experiments/drop_rational_cycles.py) ·
[Integer cycle counts](Drop-cycle-dichotomy.md)

An overlapping pair consists of two different odd starts whose first
strict drops end at the same position. We ask whether both distances
must sometimes be divisible by three. There is a distinction between
what the parity sequence allows and what an integer orbit allows.

**Theorem.** There are positive rational $3x+1$ cycles with arbitrarily
large minimum in which many odd starts share destinations, yet **no**
destination receives two distances divisible by three. Their denominators
are coprime to six. The construction uses the ordinary parity decisions,
the exact additive constant 1 and actual inequalities between states.
**None** of the cycles in the family is integral.

Thus parity, real order and residues modulo three, used in a way that
also applies to such rationals, cannot suffice to force the pair. The
integer question remains open. In particular these cycles are compatible
with the alternatives in the [integer counting result](Drop-cycle-dichotomy.md),
which allow large excursions.

## 1. Five starts and only one matching residue

For $x=a/d$ with $\gcd(d,6)=1$, parity is that of $a$ and the residue
modulo three is $ad^{-1}\bmod3$. A distance is divisible by three if
its residue vanishes. As usual, a shortened step sends an odd input
to $(3x+1)/2$ and an even one to $x/2$.

In the shortest example below every entry of the following table
has the same denominator $2{,}978{,}678{,}759$. The destination is
the minimum, with numerator $148{,}402{,}657{,}405$ and residue 2.
Positions count shortened steps from this minimum.

| Position | Odd starting numerator | Start modulo 3 | Distance divisible by 3 |
|---:|---:|---:|:---:|
| 19 | 158,077,245,565 | 2 | Yes |
| 22 | 179,698,575,485 | 1 | No |
| 25 | 204,022,571,645 | 1 | No |
| 28 | 231,387,067,325 | 1 | No |
| 31 | 262,172,124,965 | 1 | No |

All five first land below their own start at position 35, the return
to the minimum. The pattern will repeat in a precise sense across
a whole family.

## 2. Two pairs of odd steps

At successive odd states let $e$ be the number of halvings following
$3x+1$. We use just two exponent pairs.

| Exponents | Shortened bits | Map between pair boundaries |
|:---:|:---:|---|
| $(1,2)$ | $110$ | $A(x)=(9x+5)/8$ |
| $(1,3)$ | $1100$ | $B(x)=(9x+5)/16$ |

Call a boundary a valley and the intermediate odd state
$P(x)=(3x+1)/2$ a peak. After the peak the first two halvings
give $(9x+5)/4$ and $A(x)$. Only the second is below the peak
when $x>1$. Both are above the starting valley $x$. In a $B$
pair the extra halving takes the orbit down to $B(x)<x$.

Let $D$ apply four $A$ pairs and then one $B$ pair. Direct calculation
using $A(x)+5=(9/8)(x+5)$ gives
$$
 D(x)=\frac{59049x+131405}{65536}
      =z+u(x-z),\qquad
 z=\frac{131405}{6487},\quad u=\frac{9^5}{2^{16}}<1 .
$$
The crucial feature is that $D$ decreases every $x>z$ while all
its intermediate states exceed $x$.

Choose positive integers $b,p$, put $n=5b+p$ and require
$$
 \rho=\log_2(9/8),\qquad b>n\rho .
$$
Starting from $m$ apply $A$ an extra $p$ times and then apply $D$
exactly $b$ times. In shortened bits this is
$$
              (110)^p\big((110)^4 1100\big)^b .
$$
There are $s=2n$ odd states and $N=3n+b$ shortened steps. Set
$$
 U=9^{5b},\qquad V=2^{16b},\qquad
 \Delta=V8^p-U9^p=2^{3n+b}-9^n>0.
$$
The return map $D^b\circ A^p$ has slope $2^{n\rho-b}<1$. Its
unique fixed value satisfies
$$
 m+5=(z+5)\frac{(V-U)8^p}{\Delta},
 \qquad
 m-z=(z+5)\frac{U(9^p-8^p)}{\Delta}>0.                 \tag{1}
$$
Thus all $D$ boundaries descend strictly from $A^p(m)$ back to $m$.
Every other state is above $m$.

These equations also give the prescribed parity decisions. At any
odd position, rotate the formal sequence of exponents to start there
and compose the odd steps $(3x+1)/2^e$. Its fixed equation is
$\Delta x=C$, with $C$ odd. The initial contribution is an odd
power of three or 1, and all later contributions include a power
of two. Since $\gcd(\Delta,6)=1$, each designated odd state is an
odd rational with denominator coprime to six. The identity
$3x_i+1=2^{e_i}x_{i+1}$ now gives exactly the required number
of halvings. The minimum occurs just once, so this is the least
period.

## 3. Where every first drop goes

Every peak has residue 2 modulo three, because the previous odd
step has exponent 1. Its first drop ends at $A(x)$, of residue 1,
even in a $B$ pair where that value is even. Consequently none of
the peak distances is divisible by three.

Every valley except $m$ eventually falls. The first lower state must
be the end of a $B$ pair. Indeed, as long as the current valley is
at least the original start, every intermediate state in the pair
is above that start. The $A$ pairs only raise the next valley.
All $B$ endpoints have residue 2, while the valleys reached by $A$
have residue 1. The only matching starts are therefore themselves
$B$ endpoints.

There are $b-1$ such starts other than $m$. Each is followed by
exactly one $D$ before the next $B$ endpoint. Since $D$ first falls
at its end, these $b-1$ matching distances land at distinct positions.
This proves the avoidance claim.

All $n$ peak destinations are used, and each of the $b$ final $B$
destinations is used by at least the valley beginning that $B$ pair.
Hence the $2n-1$ odd drops have exactly $n+b$ different destinations.
After counting one drop per destination there are $n-b-1$ additional
starts. This agrees with the [exact count](Drop-landing-tree.md)
$2s-N-1$ despite the absence of a shared factor three at any destination.

## 4. Unbounded minima

The number $\rho$ is irrational by uniqueness of factorization.
There are positive integers $n,b$ with $0<b-n\rho$ arbitrarily
small. For example, two of the first $K+1$ fractional multiples of
$\rho$ are within $1/K$ of one another. Their difference gives
$q\rho=a\pm\varepsilon$ for $0<\varepsilon<1/K$. The minus case
already works. In the plus case take $h=\lfloor1/\varepsilon\rfloor$,
$n=hq$ and $b=ha+1$. Then $0<b-n\rho<\varepsilon$.

Along this sequence $n$ tends to infinity and $p=n-5b>0$ eventually
because $\rho<1/5$. By (1),
$$
 m+5=\frac{(z+5)(1-u^b)}{1-2^{-(b-n\rho)}}\longrightarrow\infty .
$$
The checker also verifies a compressed example with
$$
 n=102816109436699298128,\qquad b=17471027544324073981.
$$
Here $0<b-n\rho<2^{-72}$ and $\gcd(2n,3n+b)=1$. The numerator
above is at least $(z+5)(1-u)=5/2$ and the denominator is smaller
than $2^{-72}$, so $m>2^{72}$. This example uses the formula without
enumerating the orbit.

## 5. The integer obstruction

The [elementary period estimate](Drop-elementary-period.md) gives
another proof of the exclusion below and a bound for general cycles.

Suppose $m$ were integral. Since $6487(z+5)=5\cdot8^5$, the second
identity in (1) gives
$$
      (6487m-131405)\Delta=5\cdot8^5\,U(9^p-8^p).
$$
As $\Delta$ is coprime to six, we must have
$$
                    \boxed{\Delta\mid 5(9^p-8^p).}          \tag{2}
$$
The extra $p$ rises alone now bound the size of the defect of the
entire period. In fact $\rho>4/25$ gives $p<n/5$.

**Short proof for an unbounded subfamily.** If $p$ is even, then
$3n+b=16b+3p$ is even. Factoring the difference of squares shows
$\Delta>3^n$, whereas $5(9^p-8^p)<5\cdot3^{2n/5}<3^n$ for
$n\ge6$. Doubling both $n,b$ in §4 gives such a subfamily with
unbounded minima.

**All parameters.** For arbitrary $p$ we prove the following weak
but sufficient separation in the appendix.
$$
 n\ge10^6\quad\Longrightarrow\quad
 0<\Lambda=(3n+b)\ln2-2n\ln3,\qquad
                   \Lambda>2^{-1-19n/16}.                  \tag{3}
$$
By (2) the opposite bound would be
$$
   \Lambda=\ln(1+\Delta/9^n)
     <5\cdot9^{p-n}<2^{3-12n/5}.
$$
These inequalities are incompatible.

For $n<10^6$ use the adjacent fractions
$$
 \frac{883627}{5200100}<\rho<
     \frac{32377}{190537}-10^{-13}.
$$
The integer cross determinant of the two fractions is one and the
sum of the denominators exceeds $10^6$. Every fraction strictly
between them has denominator at least this sum, by writing that
denominator as a positive integer combination of the two endpoints'
denominators. Therefore $b/n\ge32377/190537$ and
$\Lambda=(b-n\rho)\ln2>10^{-13}/2$. This contradicts (2) for
$n\ge20$ since $5\cdot9^{-16}<10^{-13}/2$. Below 20 the only
admissible pairs $(n,b)$ are $(11,2),(16,3),(17,3)$. Direct
integer evaluation gives $\Delta>5(9^p-8^p)$ for each.

## Appendix. An elementary separation estimate

The goal is only to beat the small upper bound coming from (2).
We give the details to make the exclusion independent of a general
irrationality measure for logarithms.

### A. An upper bound for a least common multiple

For $y\ge1$ put $\psi(y)=\ln\operatorname{lcm}(1,\ldots,\lfloor
y\rfloor)$ and $F(y)=\ln(\lfloor y\rfloor!)$. Set both functions to zero on $0\le y<1$. We will use
$$
                     \psi(y)<y\ln(3.1)\qquad(y\ge10^5).     \tag{4}
$$
Define $G(y)=F(y)-F(y/2)-F(y/3)-F(y/5)+F(y/30)$. In the prime
power expansion of $G(y)$ each $q=\ell^j$ with $\ell$ prime
contributes $\ln\ell$ times
$$
 f(y/q),\qquad f(t)=\lfloor t\rfloor-\lfloor t/2\rfloor
     -\lfloor t/3\rfloor-\lfloor t/5\rfloor+\lfloor t/30\rfloor .
$$
The function $f$ has period 30, takes only values 0 and 1 and
equals 1 on $[1,6)$. These statements follow by checking its 30
integer arguments in one period. Thus
$\psi(y)-\psi(y/6)\le G(y)$.

Put $H(u)=u\ln u-u$. Integrating $\ln t$ between consecutive
integers gives
$$
 H(u)-\ln(u+1)\le F(u)\le H(u)+1+\ln(u+1)\qquad (u>0).
$$
For $u\ge1$, compare the sum with the integrals from 1 to
$\lfloor u\rfloor$ and $\lfloor u\rfloor+1$. For $u<1$ the
bounds follow from $-1\le H(u)<0$. In $G(y)$ the $y\ln y$ and
linear terms cancel, giving
$$
 G(y)\le cy+2+5\ln(y+1),\qquad
 c=\frac{\ln2}{2}+\frac{\ln3}{3}+\frac{\ln5}{5}
                       -\frac{\ln30}{30}<0.922 .
$$
Sum at $y,y/6,y/36,\ldots$ down to 1. For $y\ge10^5$ there are
at most $\ln y$ terms and $2+5\ln(y+1)<6\ln y$. The function
$(\ln y)^2/y$ decreases there, so
$$
 \frac{\psi(y)}y
   \le \frac65c+\frac{6(\ln y)^2}{y}
   <\frac65(0.922)+\frac{6\cdot12^2}{10^5}<1.13<\ln(3.1).
$$

### B. Two integrals with the same logarithmic coefficient

For $n\ge10^6$ choose the even integer $k=2\lfloor n/32\rfloor$.
Then $k\ge62500$ and $k\le n/16$. Put
$$
 P(x)=((x-2)(x-3)(x-4))^{2k}=\sum_{j=0}^{6k}c_j x^j,\quad
 I_a=\int_a^{a+1}\frac{P(x)}{x^{3k+1}}\,dx,\quad a=2,3 .
$$
Both integrals are positive. Their logarithmic terms have the same
coefficient $c_{3k}>0$ since $k$ is even. The other terms become
integers after multiplication by
$$
             L=3^k\operatorname{lcm}(1,\ldots,3k).
$$
Indeed the exponent denominators $|j-3k|$ divide the least common
multiple. For $j<3k$ the remaining endpoint denominators are
$2^{3k-j},3^{3k-j},4^{3k-j}$. In any contribution to $c_j$,
taking $j$ variables in place of constants removes at most $2j$
factors of two and $j$ factors of three from $24^{2k}$. Hence
$3^k c_j$ is divisible by all three endpoint denominators.

For $g(x)=((x-2)(x-3)(x-4))^2/x^3$, the checker bounds $g$ by
$0.011$ on $[2,3]$ and $0.004$ on $[3,4]$. It partitions each
interval into 1024 equal parts, takes each absolute numerator factor
at its larger endpoint and uses the smaller endpoint for $x^3$.
On $[2.3,2.4]$ the reverse bound gives $g\ge0.006$. As the
integrand is $g(x)^k/x$, we obtain
$$
    (0.006)^k/24\le I_2<(0.011)^k,\qquad
    0<I_3<(0.004)^k,\qquad I_2>2I_3 .
$$

### C. A nonzero integer

Set $S=(b-n)I_2+(b+n)I_3$. Since $b<n/5$, we have
$-n(0.011)^k<S<0$. The logarithmic part of $S$ is $c_{3k}\Lambda$
because
$$
   (b-n)\ln(3/2)+(b+n)\ln(4/3)=(3n+b)\ln2-2n\ln3 .
$$
Consequently $L(S-c_{3k}\Lambda)$ is a strictly negative integer.
Using (4),
$$
 |LS|<n\big(3(3.1)^3(0.011)\big)^k
            <16(k+2)(0.99)^k<1/2 .
$$
Here $n<16(k+2)$ and the last expression decreases from $k=62500$.
It follows that $Lc_{3k}\Lambda>1/2$. The sum of the absolute
coefficients of $P$ is $60^{2k}$, so
$$
 Lc_{3k}<(3(3.1)^3\cdot3600)^k<2^{19k}.
$$
This proves (3).

## Reproduction

Run from the project root with Python 3.10 or later. Only the
standard library is used.

~~~bash
python3 experiments/drop_rational_cycles.py
~~~

The checker follows the actual parity map and recomputes all odd
first drops for six small examples. It verifies the compressed
example and the inequalities in the proof by integer or rational
arithmetic. Bounds for $\ln x$ use the first 160 terms of
$2\sum_{j\ge0}v^{2j+1}/(2j+1)$, $v=(x-1)/(x+1)$, with remaining
tail at most $2v^{321}/(321(1-v^2))$.
