# Counting delayed first drops when two exponents vary

[Single-exponent Fourier estimate](Power-descent-fourier.md) · [Prime classes](Prime-classes.md)

Let $p,q$ be distinct odd primes, $A$ a positive odd integer, and
$X=2^K$ with $K$ a positive integer. Take any two intervals $I,J$
of $X$ consecutive positive integers. Count pairs by

$$
N_L=\#\{(a,b)\in I\times J:\ \tau(Ap^a q^b)>L\}.
$$

Here $T(x)=x/2$ on even inputs, $T(x)=(3x+1)/2$ on odd inputs,
and $\tau(x)$ is the first positive time with $T^j(x)<x$,
possibly infinity. All logarithms in this note are to base 2.
All estimates are uniform in $A,I,J$. Constants may depend on
the two fixed primes.

Write $W_L$ for all words of $L$ input parities for which every
prefix has positive slope margin, meaning $3^{S_j}>2^j$ with
$S_j$ the number of ones in the first $j$ positions. The words
correspond to odd input residues modulo $2^L$. Put

$$
t=1/\log 3,\quad h=-t\log t-(1-t)\log(1-t),\quad
\alpha=1-h,\quad \gamma=\tfrac14+\tfrac h2,\quad
D=\alpha+\gamma,\quad \beta=\gamma/D .
$$

Numerically $\alpha\approx0.05004447$, $D\approx0.77502224$,
and $\beta\approx0.93542834$.

## Results

**For $3^a5^b$ the two coordinates can contribute their full
combined precision.** There are infinitely many integers $s$
for which every integer $K$ in the range $0.41s\le K\le0.50s$
has the following property. Uniformly for $K\le L\le 2.5K$,

$$
\boxed{\quad
N_L=(1+o(1))X^2\frac{|W_L|}{2^{L-1}}
\asymp \frac{X^2\,2^{-\alpha L}}{L^{3/2}}.\quad}                 \tag{1}
$$

Thus the fraction of exponent pairs still waiting agrees
asymptotically with the fraction of odd residue classes passing
the slope test. This holds for every odd cofactor $A$. The
$o(1)$ tends to zero as $s$ tends to infinity along these scales.
The constant 2.5 can be replaced by any fixed number below $2/D$
and above 1. By the same classical result used for (4), the
union of the displayed ranges of $K$ has positive lower density
among the positive integers. This density is over dyadic scales.

**For any two distinct odd primes**, on ranges of the same
form depending on $p,q$, take $L=\lfloor(2K-\log K)/D\rfloor$.
Then

$$
\boxed{\quad N_L\ll_{p,q}\frac{(X^2)^\beta}{K^{\beta+1/2}}.\quad}
                                                                    \tag{2}
$$

Counting the slices one exponent at a time would have given
$X^{1+\beta}$ in the numerator, with a shorter deadline.
For $A=1$ and at least one prime congruent to 3 modulo 4,
a matching lower bound holds on decreasing $L$ by a sufficiently
large constant depending only on $p,q$.

**At every sufficiently large $K$**, with no restriction to those
ranges, an elementary bound at $L=\lfloor K/D\rfloor$ is

$$
N_L\ll_{p,q} X^{1+\beta} K^{-3/2}.                               \tag{3}
$$

Using a classical theorem on linear forms in $2$-adic logarithms,
there is also a constant $0<\theta\le1/4$ depending on $p,q$.
At $L=\lfloor(K-\log K)/(D-\theta)\rfloor$ we obtain

$$
\boxed{\quad N_L\ll_{p,q} X^{1+\beta-\eta}
 K^{-1/2-\beta+\eta},\qquad
\eta=\frac{\alpha}{D-\theta}-\frac{\alpha}{D}>0.\quad}           \tag{4}
$$

This power saving at every scale may be very small. All three
upper bounds include every exponent pair that fails to drop
forever. None forces the set of such pairs to be empty.

## 1. The lattice of collisions

Define the subgroup and its relation lattice at precision $l$ by

$$
G_l=(\mathbb Z/2^l\mathbb Z)^\times,\qquad
H_l=\langle p,q\rangle\subseteq G_l,\qquad
\Lambda_l=\{(u,v)\in\mathbb Z^2:p^u q^v\equiv1\pmod{2^l}\}.
$$

Negative powers use odd inverses. Write $\lambda_l$ for the
least sup norm of a nonzero vector in $\Lambda_l$. Its index
$\Delta_l=[\mathbb Z^2:\Lambda_l]=|H_l|$ satisfies
$\Delta_l\asymp_p 2^l$, since $p^2$ has order $2^{l-d}$ for
$l\ge d=v_2(p^2-1)$ by successive squaring. The pigeonhole
principle in a square of side $\lceil\sqrt{\Delta_l}\rceil$
gives $\lambda_l\ll 2^{l/2}$. On the other hand

$$
\lambda_l\ge l/\log(pq),\qquad
\lambda_l\le\lambda_{l+1}\le2\lambda_l .                          \tag{5}
$$

Indeed a nonzero relation of norm $R$ clears denominators to a
nonzero integer difference of absolute value at most $(pq)^R$
divisible by $2^l$. Squaring a relation lifts it one level.

For $Y\ge1$ we have

$$
\#(\Lambda_l\cap[-Y,Y]^2)
\ll_{p}1+Y/\lambda_l+Y^2/2^l .                                   \tag{6}
$$

If $Y<\lambda_l$ only zero occurs. Otherwise fix a shortest
vector $w$. For each counted vector $v$, $\det(w,v)$ is a
multiple of $\Delta_l$ of size at most $2Y\lambda_l$.
There are at most $1+4Y\lambda_l/\Delta_l$ such levels.
At any one level the points lie on a line parallel to $w$ and
are separated by at least $\lambda_l$ in sup norm. There are
at most $1+2Y/\lambda_l$ points on this line. Multiply and
use $\lambda_l\le Y$.

**Infinitely many balanced precisions.** Choose one shortest vector
at each level. Its direction must change infinitely often.
Otherwise all large shortest vectors would be multiples of a
single primitive integer vector $(u,v)$. For the positive odd
rational $R=p^u q^v\ne1$, the order of $R$ modulo $2^l$ grows
as $\asymp_R 2^l$, by squaring from $R^2$. The multiples would
then have norm $\gg_R 2^l$, contradicting the pigeonhole bound.
At each direction change between $s$ and $s+1$, both vectors
belong to $\Lambda_s$. Their nonzero determinant gives

$$
\Delta_s\le 2\lambda_s\lambda_{s+1}\le4\lambda_s^2.
$$

Thus $\lambda_s\asymp_{p} 2^{s/2}$ at infinitely many $s$.
By (5) this implies

$$
\lambda_l\gg_p
\begin{cases}
\max(1,2^{l-s/2}),& l\le s,\\
2^{s/2},& l\ge s .
\end{cases}                                                       \tag{7}
$$

The proof gives no uniform bound on the gaps between such $s$.

## 2. Counting residue tests

Write $\mu_L=|W_L\cap A H_L|/|H_L|$. The
[single-exponent proof, §§1–3](Power-descent-fourier.md) gives

$$
|W_L|\asymp2^{hL}L^{-3/2},\qquad
\mu_L\ll_p 2^{-\alpha L}L^{-3/2}.
$$

For $p=3,q=5$, the powers of 5 fill the class $1\pmod4$
modulo $2^L$, and multiplying by 3 fills the other odd class.
Then $H_L=G_L$ and $\mu_L=|W_L|/2^{L-1}$.
In general, when $A=1$ and one prime is $3\pmod4$, say $p$,
the odd powers of $p$ fill the residue class of $p$ modulo
$2^{v_2(p+1)+1}$. The corresponding fixed prefix of $v_2(p+1)$
ones followed by a zero has positive slope margins. Appending
any word in $W_{L-v_2(p+1)-1}$ therefore gives
$\mu_L\gg_p2^{-\alpha L}L^{-3/2}$ for large $L$.

The count with $Ap^aq^b\bmod2^L\in W_L$ differs from $N_L$
by at most $O(L^2)$. Indeed $2^j T^j(x)=3^{S_j}x+C_j$ with
$0\le C_j\le3^j-2^j$. Thus the tests agree if $a+b\ge L$,
since $Ap^a q^b\ge3^{a+b}$. A word in $W_L$ always gives
$\tau(x)>L$, even for the remaining small starts.

Fix an integer $c\ge1$ and put $V=2^{K-c}$ for $K>c$.
For either coordinate, say $I=[a_0,a_0+X-1]$, use the following
weighted lists. Give each pair $(u,v)$ weight $1/V$.

* The upper list uses $a_0+u-v$ with $0\le u<U=X+V$ and $0\le v<V$.
* The lower list uses $a_0+V+u-v$ with $0\le u<U=X-V$ and $0\le v<V$.

The upper list has weight one throughout $I$ and nonnegative
weights elsewhere. The lower list has weight at most one and
is supported in $I$. For list entries outside the positive range
only the residue test is used. The Cartesian products of the
upper and lower lists bound the residue count on either side.

Expand the indicator of $W_L$ in multiplicative characters of
$G_L$. Those trivial on both $p,q$ contribute $U^2\mu_L$
by orthogonality on the subgroup. All others whose least
modulus is $2^l$ with $l\le K-c$ contribute zero, since one
of $\chi(p),\chi(q)$ is a nontrivial root of unity of order
dividing $V$.

Let $D_M(z)=\sum_{0\le i<M}z^i$. At the remaining conductors
the sum of the absolute smoothing coefficients, including the
normalization $1/|G_L|$, is at most

$$
\frac{|G_l|}{|G_L|V^2}
\prod_{M=U,V}
\left(\mathbb E_{\chi\bmod 2^l}
  |D_M(\chi(p)) D_M(\chi(q))|^2\right)^{1/2}.
$$

Here the product has two factors even when $U=V$. This follows by
Cauchy–Schwarz and enlarging the character sum to all characters
modulo $2^l$. By orthogonality each expectation counts ordered
pairs in $[0,M)^2$ whose difference belongs to $\Lambda_l$.
For each difference there are at most $M^2$ possibilities, so
(6) gives the bound

$$
\ll_{p,c} 2^{l-L}\left(1+X/\lambda_l+X^2/2^l\right).              \tag{8}
$$

## 3. The Fourier error

For any nonprincipal character of least modulus $2^l$, the
[splitting estimate in §3](Power-descent-fourier.md) gives

$$
\left|\sum_{x\in W_L}\chi(x)\right|
\ll w_l L^{-1/2}2^{\gamma L+(L-l)/4},\qquad
w_l=\begin{cases}1,&l\ge L/2,\\ L^{1/4},&l<L/2.\end{cases}
$$

Indeed the factor from splitting at $j=\lceil l/2\rceil$ is
$2^{(j+L-l)/2}$. The remaining sum over possible prefix counts
is $O(2^{hL/2}L^{-1/2})$ when $l\ge L/2$ and
$O(\sqrt{(L+1)|W_L|})$ otherwise.

Put $B=X^2 2^{-\alpha L}L^{-3/2}$. In the range $K\le L\le3K$,
multiply (8) by the character bound and sum over $K-c<l\le L$.
The first term of (8) costs $O_{p,c}(2^{\gamma L}/\sqrt L)$,
since $\sum_l w_l 2^{-3(L-l)/4}$ is bounded.
The last term of (8) costs at most a constant times

$$
\frac{2^{\gamma L}}{\sqrt L} X^2 2^{-L} L^{1/4}2^{(L-K)/4}
=o(B),
$$

because $D<5/6$ and $K\ge L/3$. The middle term retains the
lengths of the shortest relations. With

$$
R=\sum_{K-c<l\le L}\frac{w_l 2^{-3(L-l)/4}}{\lambda_l}
$$

the resulting estimate is

$$
(X-V)^2\mu_L-E\ \le N_L\le\ (X+V)^2\mu_L+E,
\qquad
E\ll_{p,q,c} \frac{2^{\gamma L}}{\sqrt L}(1+XR)+o(B).              \tag{9}
$$

The $O(L^2)$ small-start term is absorbed into $o(B)$.
Equivalently the error relative to $B$ is bounded by a constant
times $L2^{DL-2K}(1+XR)+o(1)$.

## 4. Consequences on the distinguished scales

Let $s$ satisfy (7), assume $0.41s\le K\le 0.50s$, and take
$K\le L\le2K/D$. Splitting the sum at $s/2$ and $s$ gives

$$
R\ll_p L^{1/4}2^{-3(L-s/2)/4}+2^{-s/2}.
$$

Below $s/2$ this follows by a geometric sum. Between $s/2$ and
$s$ the exponent decreases by $1/4$ per level after applying
(7). Above $s$ use the bounded weighted geometric sum. Empty
ranges cause no problem. The second term multiplied by $X$
is at most one. The first term's contribution to $E/B$ is

$$
\ll L^{5/4}2^{(D-3/4)L-K+3s/8}
\le L^{5/4}2^{(1-3/(2D))K+3s/8}=o(1)
$$

since $D>3/4$ and $(1-3/(2D))\cdot0.41+3/8<0$.
Consequently $E/B\ll_{p,q,c}L2^{DL-2K}+o(1)$.

For $L\le 2.5K$ the right side tends to zero for each fixed $c$,
and the same holds with any fixed multiplier less than $2/D$.
First let $K$ tend to infinity, then let $c$ tend to infinity
in (9). This proves (1) and also gives the additive asymptotic
$N_L=X^2\mu_L+o(B)$ for every fixed pair of distinct odd primes.

For $L=\lfloor(2K-\log K)/D\rfloor$, fix $c=1$. The error
is $O_{p,q}(B)$, giving (2) on substituting $L$. Subtracting a
large enough fixed number of steps makes $E/B$ arbitrarily small
for all sufficiently large $K$. When $\mu_L\gg_p B/X^2$ this
gives the stated matching lower bound at the shorter deadline.

## 5. Consequences at all large scales

By (5) each term has $\lambda_l\gg_{p,q} K$ in (9) for fixed
$c=1$. Hence $R\ll_{p,q}1/K$. At $L=\lfloor K/D\rfloor$,
$E/B=O_{p,q}(1)$, proving (3).

For the power saving, use the classical $p$-adic linear forms
estimate of Kunrui Yu, as quoted in
[Theorem 4 in Linear forms in logarithms](https://pub.math.leidenuniv.nl/~evertsejh/linearforms.pdf).
At the place 2 and with the two fixed rational numbers $p,q$,
it gives

$$
v_2(p^u q^v-1)\le C_{p,q}\log\max(3,|u|,|v|)
$$

for $(u,v)\ne(0,0)$. The product cannot be 1 by distinctness
of the primes. A zero exponent can also be handled directly by
squaring. Thus $\lambda_l\gg_{p,q}2^{\theta l}$ for some
$0<\theta\le1/4$, reducing $\theta$ if necessary.
This implies $R\ll_{p,q}2^{-\theta L}$ by a geometric sum with
ratio $2^{-(3/4-\theta)}$. The extra factor $L^{1/4}$ for
$l<L/2$ is absorbed by exponential decay.

Take $L=\lfloor(K-\log K)/(D-\theta)\rfloor$. Since $2\theta<D$
we have $L<2K$ for large $K$ and $2^{K-\theta L}\ge1$.
Then $E/B\ll_{p,q}L2^{(D-\theta)L-K}+o(1)=O_{p,q}(1)$.
Substituting $L$ in $B$ proves (4).

## 6. How often the improved ranges occur

The same theorem of Yu bounds the *ratio* of successive
precisions in the construction of §1. Let $s<s'$ be consecutive
levels at which the chosen shortest direction changes between
that level and the next one. From $s+1$ through $s'$ all chosen
vectors are multiples of one primitive vector $w=(u,v)$.
By the pigeonhole bound at $s+1$ we have
$\|w\|_\infty\ll 2^{s/2}$. Put $R_0=p^u q^v$. Then

$$
r=v_2(R_0^2-1)\ll_{p,q} s
$$

by Yu applied to $(2u,2v)$. If $k w$ is the chosen shortest
vector at level $s'$, then $R_0^k\equiv1\pmod{2^{s'}}$.
Since $R_0^2\equiv1\pmod8$, successive squaring and the odd
geometric sum give
$s'\le v_2(R_0^{2k}-1)=r+v_2(k)$. Consequently

$$
2^{s'-r}\le |k|\le \lambda_{s'}\ll 2^{s'/2}.
$$

Thus $s'\le2r+O(1)\ll_{p,q}s$. For any large integer $M$, take
the last such $s\le2M$. Its successor is greater than $2M$, so
$s\gg_{p,q}M$. The interval $[0.41s,0.50s]$ already supplies
$\gg_{p,q}M$ distinct good integers $K\le M$. This proves
positive lower density, allowing the constant to depend on the
primes.

## 7. More factors

For additional prime factors one can hold all the other
exponents fixed and include their product in $A$. The uniformity
in $A$ then allows summation over arbitrary choices for those
exponents. The two-dimensional gain here uses the two selected
coordinates. It does not establish a separate additional power
saving for every further factor.
