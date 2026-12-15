# Prime factors near a record height

[Rank from the length of a path](Multiplicative-rank.md) · [Joint cost of repeated factors](Global-return-cost.md) · [An example with 341](Mixed-341.md)

Let $x_i$ be positive odd integers along a Collatz path, with
$2^{e_i}x_{i+1}=3x_i+1$ and $e_i\ge1$. Count time by odd steps.
The **multiplicative rank** of a list of integers is the rank over
$\mathbb Q$ of the matrix whose rows are their prime exponents.
Use natural logs unless a base is shown.

## Result

Suppose $x_t=M$ is a record, meaning $x_j\le M$ for all $j\le t$ on
the path considered. For $M$ sufficiently large put

$$
L=\log M,\qquad
k=\left\lfloor\frac{L}{20\sqrt{\log L}}\right\rfloor.
$$

Assume $t\ge k$. For **every** selection of $l$ positions among the
$k$ odd states immediately preceding the record, their rank $r$ satisfies

$$
\boxed{\quad r\ge l/2-3.\quad} \tag{1}
$$

The same conclusion holds before a maximum of a positive integer
cycle. Read the cycle repeatedly if needed. The proof requires no
assumption that the states are distinct.

* At most $2q+6$ of the $k$ states can have all their factors in any
  chosen pool of $q$ primes. The pool can be chosen after seeing the path.
* At least $k/2-3-q$ of the positions can be assigned **distinct**
  prime divisors outside that pool. Indeed removing its $q$ columns
  reduces rank by at most $q$. In a nonsingular minor of the remaining
  matrix at least one term of the determinant is nonzero. Its entries
  assign a different prime to each of its rows.
* In particular, if $y=o(L\sqrt{\log L})$, all but $o(k)$ states in
  this window have a prime factor exceeding $y$. Use the elementary
  estimate $\pi(y)=O(y/\log y)$ for $y\ge3$, splitting at $y=\sqrt L$.
  For completeness, the product of primes in $(n,2n]$ divides
  $\binom{2n}n\le4^n$. Summing its log over dyadic intervals gives
  $\sum_{p\le y}\log p=O(y)$, enough for the estimate by counting
  primes above and below $\sqrt y$ separately.

For a fixed starting value $x_0$, every sufficiently high record has
$t\ge k$ since $M\le2^t x_0$. Thus any escaping orbit must exhibit
these windows at arbitrarily large heights. If
$\limsup_{t\to\infty}(\log x_t)/t>0$, there are infinitely many record
times $t$ with $\log M\gg t$. Indeed take the first maximum through
each time exhibiting the stated growth. The rank of the prefix then
satisfies $r_{\rm prefix}\gg t/\sqrt{\log t}$ on this subsequence.
In a cycle the rank is at most its least odd period, so (1) also
bounds that period from below in terms of its maximum.

The conclusion concerns the need for many prime factors across a
short interval. It does not force any particular prime to recur.

## 1. A finite criterion

Use local indices beginning at $X=x_0$ for any segment
$x_0,\ldots,x_{k-1}$. Set
$E_i=\sum_{j<i}e_j$ and
$B_i=\sum_{j<i}2^{E_j}/3^{j+1}$. Iteration gives

$$
x_i=3^i2^{-E_i}X(1+B_i/X).
$$

The $B_i$ increase strictly from zero. For $i\ge1$, $3^iB_i$ is an
integer congruent to $2^{E_{i-1}}$ modulo 3, so $v_3(B_i)=-i$.
Here $v_3$ on nonzero rationals counts powers in the numerator minus
powers in the denominator, with $v_3(0)=+\infty$.

Choose $T\ge\max(1,B_{k-1})$ and an integer $W$ bounding
$1,k,E_{k-1}$ and $\log_2(\max_i x_i)$. Let $d,H\ge1$ be integers
with

$$
H<3^{d(d+1)/2},\qquad
X>kHT(3^k T)^d. \tag{2}
$$

For any $l$ chosen positions with rank $r$ we claim

$$
(H+1)^l\le (1+kHW)^{r+3}. \tag{3}
$$

### From low rank to a short multiplicative relation

If (3) fails, choose $r$ columns spanning the valuation columns on
the selected rows and append the three columns $1,i,E_i$.
All entries are integers between 0 and $W$. The $(H+1)^l$ vectors
with entries in $\{0,\ldots,H\}$ give at most $(1+kHW)^{r+3}$
vectors of scalar products with these columns. Subtract a colliding
pair and extend by zero at unselected positions. The result is a
nonzero integer vector $c$ with $|c_i|\le H$ and

$$
\prod_i x_i^{c_i}=1,\qquad
\sum_i c_i=\sum_i i c_i=\sum_i E_i c_i=0.
$$

The product follows by unique factorization because the scalar
products vanish for every valuation column. Taking logs cancels
the contributions from $X$, 3 and 2. Thus

$$
\sum_i c_i\log(1+B_i/X)=0. \tag{4}
$$

### Real size forces exact moments

Write $S_j=\sum_i c_i B_i^j$ with $S_0=\sum_i c_i=0$.
Inductively suppose the lower moments vanish. Expand each logarithm
in (4) through degree $j\ge1$. For $z\ge0$ the remainder is bounded
in absolute value by $z^{j+1}/(j+1)$, by integrating the finite
geometric expansion of $1/(1+z)$. Consequently

$$
|S_j|\le\frac{j}{j+1}\frac{kHT^{j+1}}{X}<3^{-kj}
\qquad (1\le j\le d)
$$

by (2). Since $3^{kj}S_j$ is an integer, $S_j=0$. This proves
the vanishing through degree $d$.

### The last coefficient must be too large

Let $h$ be the last index with $c_h\ne0$. If $h<d$, the moments
through degree $h$ already give a nonsingular Vandermonde system on
the distinct $B_0,\ldots,B_h$, which is impossible. Otherwise use

$$
P(Z)=Z\prod_{j=1}^{d-1}(Z-B_{h-j}).
$$

The moments give $\sum_i c_i P(B_i)=0$. The terms immediately
preceding $h$ at $h-1,\ldots,h-d+1$ vanish. The remaining evaluations
satisfy

$$
v_3(P(B_h))=-dh,\qquad
v_3(P(B_i))\ge -dh+d(d+1)/2\quad(0\le i\le h-d).
$$

Indeed each difference at $h$ has valuation $-h$ because the two
valuations are distinct. At an earlier $i\le h-d$, the leading
factor has valuation at least $-(h-d)$ and each difference has
valuation $-(h-j)$. Multiplying the relation by $3^{dh}$ now gives
$3^{d(d+1)/2}\mid c_h$, contradicting (2). This proves (3).

## 2. Applying the criterion at a record

Relabel the record window $x_0=X,\ldots,x_k=M$. Each odd step
increases by a factor of at most two. Also
$2^{E_k}M\le 4^k X$. As $X\le M$ this gives

$$
X\ge M/2^k,\quad E_k\le 2k,\quad
B_{k-1}\le 4^k\sum_{j\ge0}3^{-j-1}\le 4^k .
$$

Take
$T=4^k$, $W=\lceil2k+\log_2 M\rceil$,
$H=\lceil L^2\rceil$ and $d=\lceil3\sqrt{\log L}\rceil$.
The first condition of (2) follows from
$\tfrac92\log 3>2$. For the second,

$$
\log(kHT(3^kT)^d)\le
\left(\frac{3\log 12}{20}+o(1)\right)L,
\qquad \log X\ge (1-o(1))L .
$$

The coefficient $3\log 12/20$ is less than 1. Finally
$1+kHW=O(L^4/\sqrt{\log L})<(H+1)^2$ for large $L$.
Equation (3) gives (1).

## 3. A check without factoring the states

Take $X=2^{4096}-1$. For $0\le i<128$ the odd states are
$3^i2^{4096-i}-1$, with $E_i=i$ and $B_i=1-(2/3)^i$.
They have rank at least **117**. Here is the full numerical part
of the argument, using Python integer arithmetic.

```python
k, W, T = 128, 4224, 1
X, d, H = 2**4096 - 1, 18, 3**170
assert H < 3**(d*(d+1)//2)
assert X > k*H*T*(3**k*T)**d
assert (H+1)**k > (1+k*H*W)**(116+3)
```

The logarithm bound in $W$ follows already from $x_i\le2^i X$.
This example illustrates the finite criterion. It supplies no evidence
for or against eventual descent of this start.

## Scope

The high-rank conclusion combines a binary division budget with
integer prime exponents and the exact powers of 3 in the additive
terms. It complements the [rank bound in terms of path length](Multiplicative-rank.md).
It cannot supply the repeated visits needed to violate a cost bound
for a fixed divisor. A pool of many different primes is compatible
with few repeated factors. No priority claim or formal verification
is intended.
