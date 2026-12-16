# The same lattice point can have every finite Collatz word

16 December 2026 · [Definitions and literature](Prime-tree-geometry.md)
· [Exact checks](../experiments/prime_tree_geometry.py)
· [The two exterior congruences](Drop-spine-crt.md)

Use $M(1)=1$, $M(2)=X$, $M(P(j))=M(j)+Y$ for $j\ge2$,
and extend multiplicatively. The lattice evaluation
$E(n)=M(n)(1,\omega)$ has $\omega^2+\omega+1=0$.
All paths here use scalar Collatz on positive integers.

## 1. Every lattice point, every binary and ternary class

**Theorem.** For any $z\in\mathbb Z[\omega]$, $k,l\ge0$ and
any residue $b\bmod 2^k3^l$, infinitely many positive integers
$n$ satisfy
$$
                  E(n)=z,\qquad n\equiv b\bmod 2^k3^l .
$$
Even the prime $P(n)$ can thus be given any desired lattice value
while prescribing the residue of **its index**. This last statement
does not prescribe the prime's own residue.

**Reaching the lattice.** The image contains 1 and is closed
under multiplication by all six units, by using powers of
$E(3)=1+\omega$. It is closed under adding $\omega$ by applying
$P$ to a representative greater than one. We can always double a
representative since $E(2)=1$. Rotating, adding and rotating
back permits addition of any unit, reaching the whole lattice.
Every point has a representative coprime to 6 by removing
all twos and replacing every 3 by 7, since $E(7)=E(3)$.

**Preserving the point.** Put
$$
       A=7^5\cdot19,\qquad B=7^5\cdot53,\qquad C=7^5\cdot131 .
$$
All three map to 1. Indeed $P(2^i)$ has polynomial $X^i+Y$
for $i\ge1$. Work with $k\ge3,l\ge2$ by extending smaller
moduli. The multiplier $A$ is 5 modulo 8 and 4 modulo 9.
Its powers have orders $2^{k-2}$ modulo $2^k$ and $3^{l-1}$
modulo $3^l$ by successive squaring and cubing. The orders
are coprime, so these powers fill precisely the simultaneous
classes 1 modulo 4 and 1 modulo 3. The signs of $B,C$ in the
two quotients modulo 4 and 3 are $(-,-),(+,-)$. Together they
give every unit. For a nonunit target first include powers of
2 and of $3\cdot7^5$, both mapping to 1, to match its truncated
valuations. Then choose the unit part at the remaining precision.
Further full periods give infinitely many representatives.

For a prime with value $z$ apply the theorem to $z-\omega$ and
take $P(n)$ with $n>1$. In particular each lattice point has
arbitrarily large prime representatives. Also the image of
the multiples of $m$ is the principal ideal $E(m)\mathbb Z[\omega]$.
The modulus matters. For example $5\mid n$ forces $E(n)$ to
be a multiple of $1+2\omega$, whose norm is 3.

## 2. Even a sequence of projected points can be silent

Any finite shortened parity word fixes one starting residue
modulo a power of two. At each prefix write the current state
as $(3^{s_i}n+C_i)/2^i$. Choose **distinct** primes $r_i>3$
with $E(r_i)=0$ by §1, including one for the initial state and
one for the final state. Impose
$$
                 3^{s_i}n+C_i\equiv0\bmod r_i
$$
at every prefix. These are independent congruences by CRT,
compatible also with any initial ternary residue. Every visited
state is a multiple of its designated prime, hence projects to
zero. This realizes every finite parity word, even with the
whole projected path constant. To prescribe a first strict drop
as well, the word must actually allow arbitrarily large starts,
as for the [expanding-prefix families](Drop-prime-indices.md).

## 3. Holding much more of the shape fixed

**Theorem.** For any fixed $k,l$ there is a finite family of
positive integers coprime to 6 representing every unit modulo
$2^k3^l$, simultaneously sharing all the following data.

* The set of prime divisors, the total number of prime factors
  counted with multiplicity, and the sum and product of the
  prime indices with repetitions.
* The number of vertices at each tree level and the **entire
  histogram of distances** between unordered pairs of vertices.
* The polynomial $M(X,Y)$ modulo $(X^3-1)^3$. In particular its
  value and first two $X$ derivatives at $1,\omega,\omega^2$
  agree as polynomials in $Y$.

The full trees and polynomials are distinct. The common data can
depend on the requested precision. This is not a single fixed
finite tree with unboundedly many lifts.

**Proof.** On the fourteen primes
$$
                q_i=P(2^i),\qquad i=2,\ldots,15,
$$
write $n=\prod q_i^{e_i}$, all $e_i>0$. The distinction between
an index $2^i$ and the size $i$ of its star is essential. Indeed
$$
       M(n)=\prod (X^i+Y)^{e_i},\qquad
       R(n)=2^{\sum i e_i},\qquad
       \text{sum of indices}=\sum 2^i e_i.
$$

Use the following signed changes to the exponent vector. A change
at position $a$ adds the coefficients of $t^a W(t)$, where
$$
 W(t)=(2-t)(1-t^3)^3
   =2-t-6t^3+3t^4+6t^6-3t^7-2t^9+t^{10}.
$$
Only $a=2,4,5$ will be needed. Since $W(2)=0$ the sum of indices
is unchanged. The third differences give zero change in the
three moments $\sum e_i i^j$ for $j=0,1,2$ **separately in each
class of $i$ modulo 3**. This preserves the other index statistics.

For $i=r+3d$, $0\le r<3$, put $Z=X^3-1$. Then
$$
 X^i+Y\equiv X^r+Y+X^r\left(dZ+\binom d2 Z^2\right)\bmod Z^3 .
$$
In the product for each $r$ the coefficients through order two
depend only on the number of terms, the sum of $d$ and the sum
of $d^2$, with multiplicities. For cross terms use
$2\sum_{u<v}d_u d_v=(\sum d_u)^2-\sum d_u^2$.

For the rooted tree let $H=\sum e_i$, $S=\sum i e_i$ and
$J=\sum i^2e_i$. There are $H$ centers below the root and
$S$ leaves below the centers. Counting pairs by distance gives

| Distance | Number of unordered vertex pairs |
|---:|---:|
| 1 | $H+S$ |
| 2 | $S+\binom H2+(J-S)/2$ |
| 3 | $(H-1)S$ |
| 4 | $\binom S2-(J-S)/2$ |

**Residue coverage.** Write $r_a=\prod_{j=0}^{10}q_{a+j}^{[t^j]W}$
for the rational multiplier of a move. All denominators are
units modulo 6. Direct computation gives
$$
 (r_2,r_4,r_5)\equiv(11,41,37)\bmod72,\qquad
 D=r_2^2 r_5\equiv13\bmod72 .
$$
Exactly as in §1, the powers of $D$ have order
$L=2^{k-2}3^{l-1}$ and cover the principal subgroup with
both signs positive. The signs of $r_2,r_4$ are $(-,-),(+,-)$.
Start with every exponent $24(L+2)$ and multiply by
$$
                 D^j r_2^b r_4^c,\qquad
             0\le j<L,\quad b,c\in\{0,1\}.
$$
The changes in each exponent have magnitude at most
$6(3j+b+c)$, so all exponents remain positive. The $4L$
integers cover the units exactly once. They all have $E=1$
since the total exponent is a multiple of six. The checker
verifies the move identities and covers 24, 288 and 6912 units
at moduli 72, 864 and 20736.

One may multiply all members by a common integer coprime to 6
with any prescribed projection $z$. This permutes the residues
and preserves all equalities between members. The distance
histograms still agree because joining a fixed tree at the root
adds cross distances determined by the two level counts.

## 4. A real interval and the remaining obstruction

For any fixed $\epsilon>0$ and fixed precision in §3 the family
can also be placed in $[X,(1+\epsilon)X]$ for every sufficiently
large $X$. First adjust each member separately by products of
$r_2^{4L}$ and $r_4^{4L}$ with signed integer exponents.
These ratios are 1 modulo the modulus. Their logs have irrational
ratio because the two exponent vectors are linearly independent
over the rationals, by their different initial positions.
Thus the additive group of their logs is dense in the reals.
Make all adjusted values differ by a factor below
$\sqrt{1+\epsilon}$. Clear all negative and zero exponents by
one common product of the same fourteen primes, keeping the
equalities and permuting the unit classes. If desired make the
common change in total exponent a multiple of six.

To place this cluster, scale all members together by powers of
$7^6$ and $19^6$. For every fixed log interval width $w>0$,
all sufficiently far positive intervals of that width contain
a nonnegative combination of $6\log7,6\log19$. Indeed take a
finite $w$-dense set of multiples of the former modulo the latter
with circular gaps below $w$, then add enough multiples of the
latter. Use width $\tfrac12\log(1+\epsilon)$.

This gives **no uniform threshold** in the modulus and interval
width. In particular the enormous lifts here need not fit the
return bound of a candidate cycle. The result concerns the
failure of these shape summaries to impose finite local
incompatibility with free size. It does not eliminate a single
candidate cycle or establish a simultaneous lift in the
shrinking interval of a prescribed return equation.
