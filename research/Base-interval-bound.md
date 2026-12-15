# Descent for many exponents at the same base

[Prime classes](Prime-classes.md) · [First-drop results](Exceptional-power-descent.md) · [Path counts and Fourier estimates](Power-descent-fourier.md)

Let $T(x)=x/2$ for even inputs and $T(x)=(3x+1)/2$ for odd
inputs. Let $\tau(x)$ be the first positive time at which the
value is below $x$, or infinity if there is no such time.
All logarithms are to base 2 except $\ln$. Use

$$
t=1/\log 3,\qquad H(u)=-u\log u-(1-u)\log(1-u),\qquad h=H(t),
$$

$$
\gamma=\tfrac14+\tfrac h2,\quad D=1-h+\gamma,\quad
\beta=\gamma/D,\quad \delta=1-\beta=0.0645716606\ldots .
$$

Here the base $p$ varies. Outside a set of
$O(X/(\log X)^{\beta+1/2})$ primes through $X$, **every** exponent
$1\le m\le p^\delta$ gives a drop from $p^m$ by
$\lfloor(K-\log K)/D\rfloor$ steps, where $K=\lfloor\log p\rfloor$.
There is also a simultaneous result with **no bound on the size
of the exponent** if it has sufficiently few signed binary digits
or runs of ones. These statements can be imposed together on a
set of primes of relative density one.

## 1. The elementary bound for low bits

Let $K\ge 2$, $X=2^K$, and let $R$ be any set of odd residue
classes modulo $2^K$. Count odd integers $p\in[X,2X)$ for which
there exists a positive exponent $m$ with

$$
m\bmod 2^K\in R,\qquad \tau(p^m)>K.
$$

The number is at most

$$
\boxed{\quad E_K(R)\ \ll\ |R|\,2^{hK} K^{-3/2}.\quad}                 \tag{1}
$$

The constant is absolute. This includes the exponent 1.
Even positive exponents always give a drop by step two since
$p^m\equiv1\pmod4$ in that case.

For a binary word of length $L$ write $S_i$ for the number of
ones among its first $i$ bits. Denote by $W_L$ the words with
$S_i-ti>0$ at each $1\le i\le L$. Equivalently we regard these
as odd start residues modulo $2^L$, by the bijection between
parity words and input residues. We use the elementary path
bound $|W_L|\ll 2^{hL}L^{-3/2}$ proved in
[the counting note, §§1–2](Power-descent-fourier.md).

Put $x=p^m$. If $\tau(x)>K$, then all $T^i(x)$ through time
$K$ are at least $x$. Multiplying the step ratios and taking
logarithms gives, for each $j\le K$,

$$
S_j-tj=\frac{\ln(T^j(x)/x)}{\ln 3}
 -\sum_{\substack{0\le i<j\\ T^i(x)\ {\rm odd}}}
 \frac{\ln(1+1/(3T^i(x)))}{\ln 3}
\ \ge\ -\frac{j}{3x\ln 3}>-1 .
$$

Here $x\ge X$. Prepending three ones to the word raises all
these heights by $3(1-t)>1$. Thus at most $|W_{K+3}|$ different
length-$K$ words can occur among the failures. This argument
handles the additive correction even when $m=1$.

The residue $p^m\bmod 2^K$ depends only on $m\bmod 2^K$ and
$p\bmod 2^K$. For fixed odd $m$ the map $p\mapsto p^m$ permutes
the odd residues, since $m$ is coprime to the order $2^{K-1}$
of their multiplicative group. Each base residue occurs once in
the block. Summing the bound over $R$ proves (1), even if each
class is used for infinitely many different exponents.

## 2. Exponents with arbitrarily high occupied bits

The binary expansion of a positive integer consists of runs of
ones separated by zeros. Its signed weight is the least number
of terms $\pm 2^b$, $b\ge0$, adding to it. Choose fixed
$0<u,v<1/2$ such that

$$
h+H(u)+u\le1,\qquad h+H(v)\le1 .
$$

Outside $O(2^K K^{-3/2})$ odd bases in the block, **all**
positive exponents satisfying either of the following conditions
give a drop by time $K$.

* The signed weight is at most $\lfloor uK\rfloor$.
* The number of runs of ones is at most $\lfloor vK/2\rfloor$.

For example, $u=1/210$ and $v=1/180$ give strict inequalities.
No upper bound is placed on the positions of the bits. In fact
the conditions need hold only for a representative of the same
residue class modulo $2^K$.

To count the first family, cancel opposite terms at a repeated
position and combine equal signs upwards. Once all positions are
distinct, discard positions $b\ge K$. This gives at most

$$
\sum_{j\le uK}\binom Kj 2^j\le 2^{K(H(u)+u)}
$$

residues. For the second family, read the low $K$ bits from right
to left starting with an extra 0. The positions where the bit
changes determine the word. There are at most $vK$ changes, so
at most $\sum_{j\le vK}\binom Kj\le 2^{K H(v)}$ residues. Both
binomial bounds follow by assigning independent bits a probability
$u$ or $v$ of being one. Each counted word then has probability
at least $2^{-K H(u)}$ or $2^{-K H(v)}$, respectively. Apply (1)
to the odd classes in the union. With strict inequalities the
bound improves to $O(2^{(1-\eta)K}K^{-3/2})$ for some $\eta>0$.

## 3. A longer deadline by additive Fourier analysis

Take $K$ sufficiently large, $X=2^K$ and
$L=\lfloor(K-\log K)/D\rfloor$. Fix an odd exponent $m\ge3$
and put $b=v_2(m-1)$. We will show that

$$
\#\{X\le p<2X:\ p\ {\rm odd},\ \tau(p^m)>L\}
\ll 2^{b/2}\frac{X^\beta}{K^{\beta+1/2}}.                         \tag{2}
$$

The constant is absolute. Here the power map acts on the **input of an additive character**.
The loss $2^{b/2}$ accounts for repeated frequencies in this map.

We have $p^m\ge 2^{3K}>3^L$ since $1/D<3/\log 3$.
The additive constant in $2^j T^j(x)=3^{S_j}x+C_j$ satisfies
$0\le C_j\le 3^j-2^j$. Thus failure through $L$ is equivalent
to $p^m\bmod 2^L\in W_L$. Let $r$ be a positive inverse of $m$
modulo $2^L$. The eligible base residues are $x^r$ for
$x\in W_L$.

### A character sum

Use $e(z)=\exp(2\pi i z)$. For odd $c$ and $1\le l\le L$ put

$$
F_l(c)=\sum_{x\in W_L}e(c x^r/2^l).
$$

For $l\ge2$ let $j=\lceil l/2\rceil$ and $Q=2^{l-j}$. Split
each word into a prefix $u$ of length $j$ and suffix $v$ of
length $L-j$. At any given count $s$ of ones in $u$, the allowed
prefixes and suffixes form a Cartesian product, of sizes $A_s$
and $B_s$. This follows since the suffix tests use only the
height $s-tj$ at the split. By the affine formula,

$$
x\equiv a_u+2^j3^{-s}b_v\pmod{2^l},\qquad
a_u=-3^{-s} C_j(u)\pmod{2^l}.
$$

Here $b_v$ is the input residue modulo $Q$ for the first $l-j$
bits of $v$. The $a_u$ are odd and distinct modulo $2^j$.
The binomial expansion, with $2j\ge l$, gives the summand

$$
e(ca_u^r/2^l)\ e\!\left(c r\,3^{-s} a_u^{r-1} b_v /Q\right).
$$

On odd units modulo $Q=2^k$, the kernel of $z\mapsto z^{r-1}$
has size at most $2^{b+1}$. Raising to $m$ is bijective and
changes the kernel equation to $z^{m-1}=1$. If $k\le b+1$ the
bound is immediate. Otherwise successive squaring gives

$$
v_2(z^{m-1}-1)=v_2(z-1)+v_2(z+1)+b-1
$$

for odd representatives $z>1$. One of the first two valuations
is 1, so every solution is $\pm1\bmod 2^{k-b}$, including $z=1$.
This proves the kernel bound.

The row frequency $c r\,3^{-s} a_u^{r-1}$ therefore has
multiplicity at most $2^{2j-l}2^{b+1}$ modulo $Q$, and each
column $b_v$ has multiplicity at most $2^{L-l}$. Grouping the
coefficients with identical indices, the squared norms are at
most the respective multiplicities times $A_s,B_s$. The matrix
$(e(ij/Q))_{0\le i,j<Q}$ has Euclidean operator norm $\sqrt Q$
by orthogonality. It follows that

$$
|F_l(c)|\le 2^{(b+1+j+L-l)/2}\sum_s\sqrt{A_sB_s}.                 \tag{3}
$$

For $l\ge L/2$, the weighted path count in
[the Fourier proof, §§2–3](Power-descent-fourier.md) gives
$\sum_s\sqrt{A_s B_s}\ll 2^{hL/2}L^{-1/2}$. For $l<L/2$ use
$\sum_s\sqrt{A_sB_s}\le\sqrt{(L+1)|W_L|}$. For $l=1$ use
$|F_1(c)|\le |W_L|$ directly.

### Restriction to the interval of bases

Majorize the indicator of $[X,2X)$ by the multiset
$X+u-v$, $0\le u<2X$, $0\le v<X$, each pair of weight $1/X$.
Each integer of the interval has weight one. Expand the indicator
of the eligible residue set modulo $2^L$ in additive characters.
The zero frequency contributes $2X|W_L|/2^L$.

For frequencies of exact denominator $2^l$, reduce the lengths
$2X,X$ of the geometric sums modulo $2^l$ to $U,V$. This leaves
each sum unchanged at nonzero frequency. The total absolute
weight multiplying the sums $F_l(c)$ at this denominator is at most

$$
\frac{1}{2^L X}
\sum_{\substack{0\le c<2^l\\c\ {\rm odd}}}
\left|\sum_{u<U} e(cu/2^l)\right|
\left|\sum_{v<V} e(-cv/2^l)\right|
\le \frac{2^l\sqrt{UV}}{2^L X}
\le \sqrt2\,2^{l-L}.
$$

The first inequality follows by Cauchy–Schwarz and orthogonality
over all residues $c$ after reducing the lengths. Multiplying by
(3) gives a factor $O(2^{b/2} 2^{L/4}2^{-3(L-l)/4})$ outside
the sum over $s$. Summing the geometric bound over $l$ gives

$$
O\!\left(X2^{-(1-h)L} L^{-3/2}
          +2^{b/2}2^{\gamma L} L^{-1/2}\right).
$$

Here all $l<L/2$ contribute exponentially less, including the
separate $l=1$ term. Substitution of $L$ proves (2).

## 4. Simultaneous descent

The average loss in (2) is bounded. For any $M\ge1$,

$$
\sum_{\substack{3\le m\le M\\m\ {\rm odd}}} 2^{v_2(m-1)/2}
\le \sum_{b\ge1}2^{b/2}\left\lfloor\frac{M-1}{2^b}\right\rfloor
\ll M.
$$

Handle $m=1$ by (1), since $L\ge K$
for large $K$. The number of odd bases in $[X,2X)$ failing to drop
by $L$ for **at least one** $m\le M$ is therefore

$$
\boxed{\quad O\!\left(\frac{X^h}{K^{3/2}}+
       \frac{M X^\beta}{K^{\beta+1/2}}\right).\quad}                \tag{4}
$$

Choose $M=(2X)^\delta$. Summing over dyadic blocks up to an
arbitrary endpoint $Y$ gives $O(Y/(\log Y)^{\beta+1/2})$
exceptional bases. A partial last block is bounded by its whole
block. This proves the claim at the start for sufficiently large
bases. The finite small cases may be included in the exceptional
set. The same proof allows $m\le p^\delta(\log p)^a$ for any fixed
$0\le a<\beta-1/2$, with the denominator exponent reduced by $a$.

Finally the number of primes through $Y$ is $\gg Y/\log Y$ by
the elementary central binomial estimate. Indeed
$\binom{2n}{n}\ge4^n/(2n+1)$, and each prime contributes a power
at most $2n$ to that coefficient because each level of its
factorial valuation contributes at most one. Dividing our
exceptional counts by this lower bound gives relative density
zero among the primes. The sparse-exponent claim in §2 has the
same conclusion. The prime 2 drops on its first step.

This proves descent to a smaller value. It does not assert that
the subsequent trajectory reaches 1, and it allows exceptional
bases and exponents outside the proved ranges.
