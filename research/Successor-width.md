# How wide can neighboring trees be at the same time?

16 December 2026 · [Finite checks](../experiments/successor_width.py)
· [Prime-index losses](Successor-rank-loss.md) · [Polynomial steps](Successor-steps.md)

The width here is the number $\Omega(n)$ of root children with
multiplicity. Use natural logs, $p_j$ the $j$th prime and a fixed
number $h\ge1$ of transitions. A down arrow sorts in decreasing order.

**Neighbors.** The simultaneous limits of $\Omega(x+i)/\log x$
as $x\to\infty$, $0\le i\le h$, are exactly the nonnegative vectors
$\beta$ with
$$
               \sum_{i=0}^h \beta_i^\downarrow\log p_{i+1}\le1.        \tag{1}
$$
In particular the limsup of the smaller of the two widths at $x,x+1$
divided by $\log x$ is $1/\log 6$.

**Odd Collatz.** Let $x_0=x$ be coprime to 6 and
$2^{a_i}x_{i+1}=3x_i+1$ with $x_{i+1}$ odd. All states are
coprime to 6. The simultaneous limits
$\beta_i=\lim\Omega(x_i)/\log x$ and
$\alpha_j=\lim a_j/\log x$ are exactly the nonnegative profiles
$$
    \sum_{j<h}\alpha_j\log2+
    \sum_{i=0}^h\beta_i^\downarrow\log p_{i+3}\le1.                    \tag{2}
$$
Thus for two states the analogous constant is $1/\log35$.
The counts may vary without an upper bound. Any zero $\alpha_j$
may instead be realized by fixing a prescribed positive $a_j$.

**First appearances.** Require widths at least integers $m_i\ge0$
and, in the odd case, exact positive counts $a_j$. Form $T$ from
the left side of (1) or (2) replacing the limits by the corresponding
integer requirements. The least positive start $N$ satisfies
$$
   N\le e^T\ \text{for neighbors},\qquad
   N\le6 e^T\ \text{for odd steps},\qquad
   \log N=T+o(T)
$$
as $T\to\infty$ with $h$ fixed. The constants in the little-oh
statement do not give an effective cutoff.

## 1. The valuation estimate

Write $A_i=\sum_{j<i}a_j$, $B_i=2^{A_i}$ and
$$
 Z_i=B_i x_i=3^i x+\sum_{j<i}3^{i-1-j}B_j\le4^i x,
$$
using $3x_j+1\le4x_j$. For ordinary neighbors take
$x_i=Z_i=x+i$, $B_i=1$. For any fixed finite set $S$ of allowed
primes (all for neighbors, at least five for odd steps) let
$[m]_S=\prod_{p\in S}p^{v_p(m)}$. We claim uniformly
$$
 B_h\prod_{i=0}^h[x_i]_S\le x^{1+o(1)},\qquad
 \min(v_p(x_i),v_p(x_j))=o(\log x)\quad(i\ne j,\ p\in S).              \tag{3}
$$

We use the [p-adic Subspace Theorem, Schlickewei, as given by
Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
with as many forms as variables. For primitive integer vectors
of dimension at least two, take independent rational linear
forms at each of finitely many places including infinity. If the
product of the local absolute values of the forms is below
$H^{-\epsilon}$ for fixed $\epsilon>0$, with $H$ the maximum
coordinate magnitude, the vectors lie in finitely many proper
rational subspaces. Use $|p|_p=1/p$. Compare also
[Bugeaud, Evertse and Győry on S-parts](https://arxiv.org/abs/1708.08290).

For neighbors the overlap is bounded by $v_p(i-j)$. Use $(x,1)$,
coordinate forms at infinity and $x+i,1$ at each $p$, choosing
an $i$ of greatest valuation there. The product is
$x/\prod_{p\in S}\max_i p^{v_p(x_i)}$. There are finitely many
choices of forms and no proper subspace contains infinitely many
such vectors. The overlap bound proves (3).

For the odd case argue on any putative sequence of violations.
Pass to a subsequence on which every difference $A_j-A_i$ for
$0\le i<j<h$ is fixed or tends to infinity. Group powers with
fixed differences, keeping the smallest in each group, including
$B_0=1$. Call the resulting vector $b$. Every $B_j$ for $j<h$
is now a constant multiple of a retained coordinate. No fixed
nonzero rational relation among the retained powers recurs
infinitely, by domination of the largest participating power.

For any fixed nonzero rational linear form $L$ in $b$ and $p\ge5$,
$$
                         v_p(L(b))=o(\log x).
$$
The lower bound is immediate by clearing denominators. In dimension
one the assertion is trivial. Otherwise take coordinate forms at
infinity and 2, whose products cancel. At $p$ replace one coordinate
having nonzero coefficient in $L$ by $L$, keeping the rest, all
$p$-units. A positive-fraction violation gives a product at most
$x^{-\epsilon}$ with $H\le4^h x$, contradicting the theorem and
the absence of a recurring relation. Applying this to
$Z_j-3^{j-i}Z_i=\sum_{k=i}^{j-1}3^{j-1-k}B_k$ proves the overlap
bound. It is a nonzero form with positive coefficients on its support.

It now suffices to bound $B_h\prod_{p\in S}\max_i p^{v_p(x_i)}$.
Use the vector $(x,b)$ with coordinates at infinity. At 2 replace
$x$ by $Z_h$ and keep $b$. At each $p\in S$ replace $x$ by $Z_i$
for an index attaining the maximum, again keeping $b$. These forms
are independent at each place because the replacement has nonzero
$x$ coefficient. The product is exactly
$$
               \frac{x}{B_h\prod_{p\in S}\max_i p^{v_p(x_i)}}
$$
since $x_h$ is odd. Every power used in a form has index below
$h$, so after the subsequence choices there are only finitely
many systems of forms. An excess by $x^\epsilon$ forces a
recurring relation, necessarily expressing $x$ as a fixed linear
combination of $b$. Each $Z_i$ is then itself such a form, nonzero
by positivity on this sequence. All the odd valuations are negligible
by the previous argument, and $B_h\le4^h x$. This contradicts
the excess and proves (3).

## 2. Projection and realization

Restrict first to primes through a fixed $Y$ and take subsequential
limits of valuations divided by $\log x$. Each contributing prime
is assigned to just one position by (3). Charge each position
at the log of its cheapest contributing prime. These primes
are distinct, and rearrangement gives a lower bound by assigning
the cheapest allowed primes to the largest restricted widths.
The omitted width at each position is at most $\log(4^h x)/\log Y$.
Let $Y$ tend to infinity. This proves necessity in (1) and (2).
It also gives the lower asymptotic for first appearances, since
the profiles normalized by $\log x$ are bounded and every
subsequential limit obeys the inequality. Bounded starts cannot
have unbounded requirements for fixed $h$.

For the upper bound on first appearances assign the cheapest
distinct allowed primes to the largest requirements. Impose
$p^{m_i}\mid Z_i$ for each assigned prime. The slope is a unit
there. For odd steps also set $x=1\bmod3$ and
$Z_h\equiv B_h\bmod 2B_h$. The latter selects one class by
the odd slope. Working backwards via $Z_{i+1}=3Z_i+B_i$ gives
$v_2(Z_i)=A_i$ at every preceding position, realizing exactly
the prescribed word. CRT gives the asserted modulus and bound.

To realize a limiting profile, at scale $L$ take
$m_i=\lfloor L\beta_i\rfloor$ for positive targets and
$a_j=\max(1,\lfloor L\alpha_j\rfloor)$ or the stated fixed
choices for zeros. Require exact valuations at assigned primes,
costing at most one extra power per prime. At each unassigned
allowed prime through $Y$ choose $p^b>h+1$ and avoid the at most
$h+1$ classes making a row zero modulo $p^b$. The combined
modulus has log at most $L+O_{Y,h}(1)$ with the fixed choices
understood. Choose a representative between $e^L$ and $e^L$
plus the modulus. Then $\log x=L+O_{Y,h}(1)$. Unintended
valuations at assigned primes are negligible by (3). Other
primes through $Y$ have bounded valuations. The same tail
bound and a diagonal choice as $Y\to\infty$ prove sufficiency.

## 3. Two consequences

**Polynomial obstruction.** The least total degree of $M(n)$ is
$\Omega(n)$. No nonzero polynomial over $\mathbb Q(X,Y)$ vanishes
on all tuples $(M(x_0),\ldots,M(x_h))$ in either model, even within
one fixed positive halving word for the odd model. Clear denominators
and choose a positive feasible width vector in the interior with
distinct dot products against the finitely many distinct exponent
vectors of the polynomial's terms. Along a realizing sequence
the least total degrees divided by $\log x$ tend to those distinct
numbers. The unique lowest term cannot cancel. In the fixed-word
case this argument needs only the CRT construction and the bounded
overlap from fixed nonzero differences of the affine forms.

**Hypothetical cycles.** In any sequence of nontrivial positive
odd cycles with minima tending to infinity, both the mean of
$\Omega(x_i)/\log x_i$ and $\sum_i\Omega(x_i)/\sum_i\log x_i$
tend to zero. Indeed (2) bounds
$(\log5)\sum_{j=0}^h\Omega(x_{i+j})$ by $(1+o(1))\log x_i$
uniformly for fixed $h$. Sum cyclically for the ratio of sums.
For the mean of ratios, write $m$ for the minimum and $s$ for
the period. The product identity gives $\sum a_i\le2s$.
All but $O_h(s/\log m)$ starting positions have total halving
log through $h$ steps at most $(\log m)/2$. In such a window
every log is at least half the initial log. Average the window
bound, using $1/\log5$ for individual ratios in the other
windows. In both arguments first let $m$ grow and then $h$ grow.
No uniform estimate in a growing window or cycle exclusion follows.
