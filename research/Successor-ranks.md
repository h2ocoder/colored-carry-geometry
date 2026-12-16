# Successors have disjoint branches and large common forests

16 December 2026 · [Trees and indices](Prime-tree-geometry.md)
· [Exact checker](../experiments/successor_ranks.py)

Let $P(j)$ be the $j$th prime. Define $R$ by $R(P(j))=j$,
$R(1)=1$, extending completely multiplicatively. It is the
product of prime indices with repetitions, [OEIS A003963](https://oeis.org/A003963).
On the Matula tree, remove the root and identify all its
children to make one new root, using the one-vertex tree in
the empty case. The result represents $R(n)$. Its branches
are precisely the pooled branches at depth two of the original
tree, with their full subtrees attached.

## 1. What survives addition of one?

Coprime integers have no common root branch. Yet after the
contraction, even the **entire trees** can agree.
The first consecutive example beyond 1 and 2 is
$$
  1881=3^2\cdot11\cdot19,\qquad 1882=2\cdot941.
$$
The prime indices are $(2,2,5,8)$ and $(1,160)$.
Both products are 160. Their pooled branches consist of five
copies of the tree for 1 and one copy of the tree for 3.

For the motivating input, $R(345)=54$, $R(346)=40$ and
$R(3\cdot345+1)=R(259)=48$. The last equality holds because
halving leaves $R$ unchanged. The common forest after contraction
has Matula number $\gcd(54,48)=6$.
Taking the gcd retains the minimum multiplicity of every branch
at the new root. It ignores which original parent carried it.

The checker also finds the following complete list of odd
$1<x<2000$ for which $R(x)=R(3x+1)$. The output $y$ removes
all powers of two from $3x+1$.

| $x$ | $y$ | $R(x)=R(y)$ |
|---:|---:|---:|
| 9 | 7 | 4 |
| 225 | 169 | 36 |
| 817 | 613 | 112 |
| 1291 | 1937 | 210 |
| 1305 | 979 | 120 |
| 1641 | 1231 | 202 |
| 1865 | 1399 | 222 |

For instance $(2,2,3,3)$ and $(6,6)$ encode 225 and 169.
These finite coincidences prove neither infinitude nor any
frequency assertion about exact equality.

## 2. Any prescribed finite forest occurs in common almost always

Fix a positive integer $D$ and any finite list of positive-slope
integer affine forms $a_i n+b_i$. For a set of positive integers
$n$ of natural density one, **all** $R(a_i n+b_i)$ are divisible
by $D$. Ignore finitely many nonpositive inputs.

Indeed the primes $P(Dj)$ have divergent reciprocal sum by
$P(j)\sim j\log j$ from the prime number theorem. For one form,
omit the primes dividing its slope. Avoiding divisibility of the
form by every prime in a finite subset has exact density
$\prod_p(1-1/p)$ by CRT. This can be made arbitrarily small.
A single such divisor suffices for $D\mid R(a_i n+b_i)$.
Take a finite union of exceptional sets.

This works simultaneously along the number line and along
any fixed finite prefix of the shortened Collatz path. Indeed,
write $C(n)=n/2$ on even inputs and $(3n+1)/2$ on odd ones.
Fixing $n\bmod2^m$ fixes the first $m$ decisions, and every
$C^i(n)$ for $i\le m$ then has an integer affine expression
in the progression parameter. One can fix a parity cylinder
in advance. In particular the tree of $D$ appears as a rooted
selection of branches in every contracted tree of the list.
The selected branches need not come from the same parents
on different paths.

## 3. A growing common divisor over a growing horizon

All logs are natural. Let $L=\log\log X$. Fix $0\le\delta<1$
and choose any integer $0\le m\le\exp(L^\delta)$.
Let $G(n)$ be the gcd of **all** entries in
$$
  \{R(n+i), R(C^i(n)) : 0\le i\le m\}.
$$
Then outside $o(X)$ inputs $1\le n\le X$,
$$
                \log G(n)\ge(1-\delta-o(1))L\log L.
$$
Thus even this common divisor exceeds every fixed power of
$\log X$ almost always. For any fixed $m$ the coefficient
can be taken to be $1-o(1)$ by the same proof below, taking
$r=\lceil 1+\log L\rceil$. The lower bound concerns the
**index product**. Counting shared vertices is a separate question.

**Prime counts.** Put
$$
 r=\lceil L^\delta+\log L\rceil,\quad z=X^{1/(8r)},\quad
 Y=L/(r(\log L)^2).
$$
For each prime $\ell\le Y$ count distinct primes in
$\mathcal P_\ell=\{p=P(\ell j)\le z:p>3\}$ that divide a
given input. Every one contributes at least one to the
$\ell$-valuation of its rank product. Uniformly in $\ell$,
$$
        \mu_\ell=\sum_{p\in\mathcal P_\ell}1/p
                   =(1+o(1))L/\ell.
$$
For details, the count through $u\le z$ is $\pi(u)/\ell+O(1)$.
Partial summation gives $\ell^{-1}\sum_{p\le z}1/p+O(1)$.
Use $\log\log z=L-O(\log L)$ and $L/\ell\to\infty$.
The prime estimates used here and at the end are
[Mertens' estimates, Theorem 8.10](https://personal.science.psu.edu/rcv4/CENT.pdf#page=119).

**One affine form.** Condition on any residue of $n\bmod 2^m$,
so the parameter runs over $N\ge X^{1/2}$ consecutive integers
for sufficiently large $X$, since $m=o(\log X)$. Every input
$n+i$ or $C^i(n)$ before applying $R$ has slope respectively
$2^m$ or $2^{m-i}3^{s_i}$, where $s_i$ counts the odd decisions.
All primes in $\mathcal P_\ell$ are units on these slopes.

Write $Z$ for the count of divisors from $\mathcal P_\ell$
in one form, $\mu=\mu_\ell$. Compare with a sum $W$ of
independent Bernoulli variables of means $1/p$.
By CRT, the probability of simultaneous divisibility by any
subset of distinct primes in this set differs from the
independent probability by at most $1/N$. Expanding the
centered moment of order $2r$ therefore gives
$$
 \left|\mathbb E(Z-\mu)^{2r}-\mathbb E(W-\mu)^{2r}\right|
       \le (2z)^{2r}/N=o(1).
$$
There are at most $z^{2r}$ ordered tuples, each with at most
$2^{2r}$ terms of absolute coefficient at most one. Repeated
divisibility indicators collapse to one copy.

For $0<t\le1$, independence and $e^{\pm t}-1\mp t\le t^2$
give $\mathbb E\exp(\pm t(W-\mu))\le \exp(\mu t^2)$.
Add both signs and retain the $2r$ term. With $t=\sqrt{r/\mu}$
we get $\mathbb E(W-\mu)^{2r}\le 2(4e r\mu)^r$.
Take $\epsilon=1/\sqrt{\log L}$. Since
$\mu\ge(1-o(1))r(\log L)^2$, Markov's inequality gives
$$
    \Pr[Z<(1-\epsilon)\mu]\le
              3\left(\frac{4e r}{\epsilon^2\mu}\right)^r
              \le 3\left(\frac{40}{\log L}\right)^r
$$
for sufficiently large $X$.

**Simultaneous conclusion.** There are at most $2(m+1)Y$
tests, with logarithm $O(r)$. The sum of their failure bounds
tends to zero uniformly on every starting residue class.
Averaging the classes gives the same unconditional estimate.
Therefore almost always
$$
 \log G(n)\ge(1-o(1))L\sum_{\ell\le Y,\ \ell\ {\rm prime}}
      \frac{\log\ell}{\ell}
  =(1-o(1))L(\log Y+O(1)).
$$
Since $\log Y=(1-\delta+o(1))\log L$, this proves the claim.

Summing the same multiplicity bounds without the log weights
gives a geometric count. With $\Omega$ counting prime factors
with repetitions,
$$
    \Omega(G(n))\ge(1-o(1))L\sum_{\ell\le Y,\ \ell\ {\rm prime}}
           1/\ell=(1-o(1))L\log\log L .
$$
This counts complete shared branches at the contracted root,
including repeated copies. Thus every tree in the list has that
many matching subtrees at depth two before the contraction.

The merger of child roots discarded information essential to
the additive step. This theorem predicts common subtrees
after that operation. It gives no equality of full trees, no
upper bound for the maximum possible overlap and no exclusion
of exceptional integer cycles.
