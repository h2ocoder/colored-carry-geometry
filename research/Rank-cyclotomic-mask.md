# Primitive words cancelling every intermediate cyclotomic factor

16 December 2026 · [Exact checks](../experiments/rank_cyclotomic_mask.py)

Given $k\ge2$, put $X=2^p$, $Y=3^q$ and $D=X^k-Y^k$.
The basic odd step is $T_a(x)=(3x+1)/2^a$. We construct a
**primitive** cyclic word of $k$ blocks, each with $q$ odd steps
and $p$ halvings. The blocks have equal slopes and different
constant terms. The result is a positive rational cycle of exact
period $s=kq$ with all exponents at most three.

For any $k$ we may take $q$ arbitrarily large. Choose
$1/(2k^2)<\epsilon=p\log2-q\log3<1/k^2$, or take $\epsilon$
arbitrarily close to zero from above for fixed $k$. Then

* Every state is between fixed positive multiples of
  $q/\epsilon$, uniformly even as $k$ varies.
* The common reduced denominator is exactly
  $$
             D_* = \Phi_k(X,Y)\frac{X-Y}{\gcd(X-Y,B)},              \tag{1}
  $$
  with $B$ a single block constant specified below and
  $\Phi_d$ the homogeneous cyclotomic polynomial.
* Every factor $\Phi_d(X,Y)$ with $1<d<k$ and $d\mid k$ cancels **simultaneously**. Every prime
  of order exactly $k$ for $X/Y$ survives at full multiplicity.
  Such primes exist at each level $d>1$, with the corresponding
  order $d$, provided $Y>k$. Smaller-order primes can occur
  also in $\Phi_k$. Formula (1) counts overlaps exactly.

Thus primitivity does not force even one uncancelled factor
from the intermediate levels. This construction deliberately
leaves the top level, so it is no counterexample to integer
cycle exclusion.

## 1. Encoding the cancellations

For a word $w$ with $q$ entries and sum $p$, composition in
chronological order gives
$$
            T_w(x)=(Yx+C(w))/X,\qquad
 C(w)=\sum_{j=0}^{q-1}3^{q-1-j}2^{A_j},
$$
with $A_j$ the sum of the first $j$ entries. Three short
words have the same counts and equally spaced constants.

| Word | $C$ |
|---|---:|
| 2113 | 103 |
| 1321 | 157 |
| 3121 | 211 |

Append 1331 and then a common tail of $q-8$ ones and twos
summing to $p-15$. For large $q$ this is possible because
$1<\log_2 3<2$. Use prefix sums
$\lfloor i(p-15)/(q-8)\rfloor$ on the tail.
The three constants are now $B+\delta b$ for
$b=-1,0,1$ respectively, with $\delta=54\cdot3^{q-4}$.
The adjacent 33 occurs exactly once per block at a fixed position.

Use the polynomial
$$
      f(z)=\prod_{\ell\mid k,\ \ell\text{ prime}}
               (1-z^{k/\ell})
      \equiv\sum_{i=0}^{k-1} b_i z^i\pmod{z^k-1}.
$$
All its subset sums of the exponents are distinct modulo $k$.
Indeed modulo the exact prime power $\ell^v\parallel k$ only
the term $k/\ell$ can contribute, and it is nonzero there.
Thus each $b_i$ equals $-1,0$ or 1, giving valid block choices.

At any primitive complex $k$th root $\zeta$, $f(\zeta)\ne0$.
Consequently the cyclic coefficient sequence has no period
smaller than $k$, since a shift by $t$ preserving it would
give $(1-\zeta^t)f(\zeta)=0$. The marker forces any period
of the full exponent word to be a multiple of $q$. The word
is therefore primitive, with no need for $p,q$ to be coprime.

For the full return let $C$ denote the numerator of its fixed
point before reduction. Writing $R=X/Y$ temporarily, we have
$$
 C= B\frac{D}{X-Y}+\delta Y^{k-1}\sum_{i=0}^{k-1}b_i R^i
    \equiv B\frac{D}{X-Y}+\delta Y^{k-1} f(R)\pmod D.             \tag{2}
$$
Here $D/(X-Y)$ denotes the integer geometric sum. Only powers
of $Y$ are inverted modulo $D$. The fixed point
is $C/D$. At each rotation the numerator is odd and prime to
three by its first and last terms. This proves exact halving
counts for the rational orbit. A repeated state would repeat
the entire future exponent word, proving exact period $kq$.
The relation $2^{a_i} C_{i+1}=3C_i+D$ and $\gcd(D,6)=1$
show $\gcd(C_i,D)$ is constant.

## 2. From polynomial factors to actual primes

Choose $p,q\equiv1\bmod H$, with $H$ the least common multiple
of $P-1$ over primes $P>3$ dividing $k$ (empty value 1).
Then $X-Y\equiv-1\bmod P$ for all these $P$, so
$\gcd(k,X-Y)=1$. The desired drift and arbitrary large counts
in these classes follow by irrational rotation, varying $q$
in its progression and choosing $p$ in its own progression.
The irrationality is immediate from unique factorization.

Take any prime $P\mid D$, put $r=\operatorname{ord}_P R$,
$e=v_P(D)$. We have $P\ge5$, $r\mid k$ and $P\nmid r$.
For multiples $j$ of $r$,
$$
       v_P(R^j-1)=v_P(R^r-1)+v_P(j/r).
$$
This follows by the binomial expansion, first for powers
prime to $P$ and then for the $P$th power. Otherwise the
valuation is zero. Since $X^j-Y^j=\prod_{d\mid j}\Phi_d(X,Y)$,
the prime occurs at level $r$ with valuation $v_P(R^r-1)$
and at each level $rP^i$ for $i\ge1$ with valuation one.
These assignments have the required divisor sums and hence
are unique.

* If $r=1$, then $P\nmid k$, $v_P(X-Y)=e$, the sum
  $D/(X-Y)$ is a unit, and $f(R)=0\bmod P^e$. The remaining
  denominator exponent is $\max(0,e-v_P(B))$.
* If $r=k$, the first term of (2) vanishes modulo $P^e$,
  and every factor of the second term is a unit modulo $P$.
  The entire power survives.
* If $1<r<k$ and some prime $\ell\ne P$ divides $k/r$,
  the $k/\ell$ factor in $f(R)$ vanishes modulo $P^e$.
  The first term in (2) does too. No denominator power remains.
* Otherwise $1<r<k$ and $k/r$ is a positive power of $P$.
  Exactly one factor, the one for $k/P$, has positive
  valuation and it equals $e-1$. Thus precisely one copy
  of $P$ survives, exactly its multiplicity at level $k$.

This proves (1). For any $d>1$ dividing $k$, the part of
$\Phi_d(X,Y)$ supported on primes of order below $d$ divides
the product of primes dividing $d$, hence is at most $d$.
Meanwhile, using the primitive complex roots of order $d$,
$$
 \Phi_d(X,Y)=Y^{\varphi(d)}\prod_\zeta |R-\zeta|
       \ge Y^{\varphi(d)}\prod_\zeta|1-\zeta|
       \ge Y^{\varphi(d)}.
$$
The last product is a positive integer. Thus $Y>k$ guarantees
a genuine prime of order $d$ at every such level. In particular
the surviving top level makes these examples nonintegral.

## 3. Size, minimum and the extent of cancellation

The log slope of any prefix inside a block differs from zero
by a bounded amount because the first eight steps are fixed
up to three choices and the tail follows the floor rule.
The contribution from full blocks has magnitude at most
$k\epsilon\le1$. By subtraction and cyclic wrapping, every
cyclic subword through one turn has slope between two absolute
positive constants. At every rotation the affine constant term
is the sum of $kq$ step offsets, each between $1/8$ and $1/2$,
multiplied by the corresponding suffix slopes. This is comparable
to $kq$. Divide by $1-\exp(-k\epsilon)$ to get the stated
uniform bounds on the actual states and their minimum.

In particular let $k$ be the product of the first $j$ primes,
$q\ge k$, and $1/(2k^2)<\epsilon<1/k^2$. The total drift
tends to zero, the minimum is comparable to $ks$, and
$$
  \log D=kq\log3+O(\log k),\qquad
  \log D_*=\varphi(k)q\log3+O(q).
$$
For the second estimate use §2 for the lower bound and $(X+Y)^{\varphi(k)}$
above for $\Phi_k$, and bound the other factor in (1) by $X$.
Thus $\log D_*/\log D=(\varphi(k)+O(1))/k\to0$.
Indeed $k/\varphi(k)=\prod_{P\mid k}(1-1/P)^{-1}$
dominates the harmonic sum up to the largest prime in $k$.
The reduced denominator is subexponential in the true period,
even though its logarithm still grows at least as
$\varphi(k)q\log3$.

## 4. An extension using only ones and twos

Three distinct equal-count words under this cap cannot give an
arithmetic progression of constants. For fixed $p,q$ the last
summand is $2^{p-a_{q-1}}$ modulo three. It takes two opposite
nonzero values depending on that last symbol. An arithmetic
progression with all three terms nonzero modulo three must
have a common residue. Strip the common last symbol and
divide by three, then repeat. This forces identical words.

But a different construction realizes (1) under this cap for
every $k$ with at least two distinct prime factors, each either
2 or at least 29. This includes sequences giving the same
subexponential denominator conclusion as §3. Use four
length-seven words of halving sum ten.

| Word | $C$ |
|---|---:|
| 2111212 | $4173-58\cdot8$ |
| 2112211 | $4173+58\cdot8$ |
| 1122112 | $4173-58\cdot17$ |
| 1222111 | $4173+58\cdot17$ |

Append a common suffix $W$ consisting of a one, eight twos,
a one, and floor padding to the required counts. For sufficiently
large $q$ the padding has average below $5/3$, so it contains
no run of three twos. The isolated run of eight twos is a
unique marker per block. The constants become
$B+58\cdot3^{q-7}b_i$, where
$B=4173\cdot3^{q-7}+2^{10}C(W)$.

We need a list of length $k$ with entries from
$\{-17,-8,8,17\}$, such that for every prime $\ell\mid k$
the entries indexed by each one of the classes modulo
$k/\ell$ sum to zero. Construct it using the fixed length-25
list $h$ of seventeen copies of 8 followed by eight copies of
$-17$, whose entries sum to zero.

For each $\ell^v\parallel k$, take the high digit
$\lfloor(i\bmod\ell^v)/\ell^{v-1}\rfloor$. Each digit
supplies a sign and an element of $\mathbb Z/25$.

* For $\ell=2$ use opposite signs for the two digits and
  element zero for both.
* For odd $\ell$ the first 25 digits give the elements
  $0,1,\ldots,24$ in order, all with positive sign.
  Pair the remaining digits. The two members of each pair
  give zero with opposite signs.

Set $b_i$ equal to the product of all signs times the entry
of $h$ indexed from zero by the sum of all elements modulo
25. Along a class modulo $k/\ell$ just the corresponding
high digit varies, running through its whole range. Thus
the terms from digits below 25 in the odd case give a permutation
of a signed copy of $h$, and the paired terms cancel.
This proves the required zero sums.

Put $F(z)=\sum_{i<k}b_i z^i$. At a root of proper order
$d\mid k$ take a prime $\ell\mid k/d$. Grouping by classes
modulo $k/\ell$ gives $F(z)=0$. Hence $F$ is divisible in
$\mathbb Z[z]$ by $(z^k-1)/\Phi_k(z,1)$, by monic division.
The degree is below $k$ and $F$ is nonzero, so at least one
primitive root gives a nonzero value. This also proves that
the word is primitive using the marker.

In fact $F$ and $\Phi_k(z,1)$ are coprime over $\mathbb Q$
by cyclotomic irreducibility. To recall the argument, if a
primitive root $\zeta$ and $\zeta^P$ have distinct monic
minimal polynomials $g,h_0$ for any prime $P\nmid k$, then
$g(z)$ divides $h_0(z^P)$. Reducing modulo $P$ shows $g,h_0$
share a nonconstant factor there, since
$h_0(z^P)\equiv h_0(z)^P$. This contradicts squarefreeness
of $z^k-1$ modulo $P$, as $gh_0$ divides it over the integers.
Iteration reaches every primitive root.

By clearing denominators in the Euclidean algorithm obtain
integer polynomials $U,V$ and a nonzero integer $m$ with
$UF+V\Phi_k(z,1)=m$. Take $p,q$ both divisible by $P-1$
for all primes $P>3$ dividing $58km$. This again permits
arbitrarily small positive drift by irrational rotation.
These primes now have $X/Y$ of order one modulo $P$.

Use (2) with $F$ and coefficient $58\cdot3^{q-7}$.
For $P\mid D$ of proper order $r<k$, the prime cannot
divide $\Phi_k(X,Y)$. Indeed §2 would require $P\mid k$
and $k/r$ a power of $P$, but then $r=1$ by our choice of
counts and $k$ is not a prime power. The displayed divisibility
of $F$ therefore gives $F(R)=0\bmod P^{v_P(D)}$.
At order $k$, the identity with $m$ implies $F(R)$ is a
unit, as is the coefficient. Thus (1) holds again, with
the base factor read directly from the first term of (2),
even when $P$ divides both $k$ and $X-Y$.

The same drift, minimum and period estimates from §3 apply.
For the subexponential limit take the products of the first
$j$ allowed primes. Omitting finitely many primes changes
the divergent product for $k/\varphi(k)$ by a fixed factor.

## 5. Finite checks

Run python3 experiments/rank_cyclotomic_mask.py from the repository
root. The examples check exact periods, minima, every valuation
at two, the shared-factor case at $k=10$ and the denominator
identity directly. Some examples use shorter counts than the
asymptotic congruence construction requires. For $k=30,q=253,p=401$
there are 7590 odd steps, the floor of the minimum is 6588,
and the denominator falls from 12027 to 3601 bits. At $k=58$
the two-symbol example gives 2378 odd steps, minimum floor 413
and a 1879-bit reduced denominator.
