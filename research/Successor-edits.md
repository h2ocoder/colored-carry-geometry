# How far does adding one move a prime-index tree?

16 December 2026 · [Exact checks](../experiments/successor_edits.py)
· [Swaps at 345](Drop-factor-swaps.md) · [Proportional first drops](Drop-factor-ladder.md)

[Matula's tree](https://s2.smu.edu/~matula/Abstract-68.htm) $T(1)$
is a single vertex. Each copy of a prime factor $P(i)$ of $n$
gives a child subtree $T(i)$ at the root of $T(n)$, where $P(i)$
is the $i$th prime. Sibling order carries no information.
Write $g(n)$ for the number of edges and $\Omega(n)$ for the
number of children at the root, the prime count with multiplicity.

We measure distance by **adding or removing one nonroot leaf**
per edit. This choice preserves ancestry among surviving vertices.
Inserting an internal vertex above a whole subtree is a different
operation. Write $d(n,m)$ for the minimum number of leaf edits
between the two trees up to rooted isomorphism.

## 1. Two exact isometries

For positive integers $a,b,c,r$ one has
$$
\begin{aligned}
 d(ca,cb)&=d(a,b), & d(P(a),P(b))&=d(a,b),\\
 d(a^r,b^r)&=r\,d(a,b).
\end{aligned}
$$
Thus the distance extends to positive rationals by clearing any
common denominator, and a factor substitution has the same cost
in **every** multiplicative context.

**Proof.** Let $H$ be the largest number of edges in a tree
obtained from both trees by pruning leaves. Then
$$
                    d(a,b)=g(a)+g(b)-2H.
$$
The original vertices surviving any edit script form such a tree,
so the script must pay for all other original and final vertices.
Conversely prune to a largest common subtree and reverse a pruning
of the target.

Equivalently, match the two multisets of child trees at the root.
A pair costs its own leaf distance. An unmatched child costs its
number of vertices. This counts the edge joining it to the root
as well as its internal edges. This follows by decomposing a common
subtree into its branches. We may pad the multisets with empty
entries, at distance zero from each other and at distance $|S|$
from any $|S|$-vertex child $S$. These costs satisfy the triangle
inequality by the leaf metric and the bound by the size difference
from below.

Multiplication glues the same additional branches at both roots.
Identical branches may always be paired at zero cost. If two copies
are paired elsewhere, match them to each other and their former
partners together at no greater cost by the triangle inequality.
Cancellation proves the first identity. Taking $P$ adds a unary
root to both trees. Matching its children costs less than removing
both, proving the second identity.

For the third identity pad each side with as many empty entries
as the original number of children on the other side. Taking
powers replicates these padded lists $r$ times. An optimal
matching of the replicas projects onto an $r$-regular bipartite
multigraph on the two original lists. It splits into $r$ perfect
matchings by Hall's theorem, since counting incident edges gives
the neighbor inequality at each stage. Their sum costs at least
$r\,d(a,b)$, attained by replicating the original optimum.

## 2. A single prime-index move can cost five leaf edits

A prime-index step $a\mapsto P(a)$ adds a parent to the root.
If $T(a)$ is a path rooted at an end, this costs a single leaf
edit. These are the only cases. Strip common unary roots from
the two trees by the isometry. If the remaining smaller tree
has a branching root, it cannot be obtained by pruning the larger
tree, whose root has just one child. A single insertion is
therefore impossible.

The tree $T(9)$ consists of two paths of length two meeting at
the root. With $j>i\ge0$ strip $i$ common unary roots from
$T(P^i(9))$ and $T(P^j(9))$, where powers of $P$ mean iteration.
A largest common subtree of the remainder is one length-two path.
Consequently
$$
                    d(P^i(9),P^j(9))=4+j-i .
$$
In particular $d(23,83)=d(83,431)=5$ and $d(23,431)=6$.

| Change at 345 | New start | Leaf edits | Ordinary operations to first drop |
|---|---:|---:|---:|
| $3\to5$ | 575 | 1 | 16 |
| $5\to11$ | 759 | 1 | 8 |
| $23\to83$ | 1245 | 5 | 3 |
| $23\to37$ | 555 | 2 | 8 |

When $F(pa)=pb$ and $F(qa)=qb$ the two actual first drops
have equal edit length $d(a,b)$, and the separation between
the paths stays exactly $d(p,q)$ at the two boundaries.
These are metric consequences of a proportional drop. Equality
of distances alone does not assert proportionality.

## 3. The successor and the three-operation drop

If $\gcd(a,b)=1$, the two roots have no equal child trees,
by the bijection with integers. Every matched pair or unmatched
child costs at least one, so
$$
                     d(a,b)\ge\max(\Omega(a),\Omega(b)).
$$
In particular $d(n,n+1)\ge2$ for $n\ge3$ since the even member
is at least four. More strongly the successor distance can
approach the full cost of erasing one tree and building the other.

Take $j\ge2$ and
$$
                   x=(4^j-1)/3,\qquad y=4^{j-1}.
$$
The ordinary Collatz path $x\to3x+1\to(3x+1)/2\to y$ first
falls below $x$ at $y$. Both the addition $3x\to3x+1$ and
the drop $x\to y$ go from an odd tree to a star. In either
case write the pair as $a,2^t$. A largest common subtree
is the star with $\min(\Omega(a),t)$ edges. Here
$\Omega(a)\le t$ since $3^{\Omega(a)}\le a<3^t$.
Every branch of an odd tree costs at least two edges. Therefore
$$
                  d(a,2^t)=g(a)+t-2\Omega(a)\ge t.
$$
In fact, for both pairs
$$
            \frac{d(a,2^t)}{g(a)+t}=1-O(1/\log j).
$$
It suffices to show $\Omega(4^j-1)=O(j/\log j)$. Prime factors
above $\sqrt j$ satisfy this by size alone. For odd $p\le\sqrt j$
dividing $4^j-1$, let $u$ be the order of 4 modulo $p$. Then
$u\mid j$, $u\le p-1$, and
$$
 v_p(4^j-1)=v_p(4^u-1)+v_p(j)\le (p\log4+\log j)/\log p
$$
by the lifting-the-exponent identity. Summing this upper bound
even over all integers from 3 to $\sqrt j$ gives $O(j/\log j)$
by splitting at $j^{1/4}$.

**Prescribe the lost branches.** Any odd $m$ divides $x$ whenever
$j$ is a positive multiple of the order of 4 modulo $3m$.
Thus any finite list of nontrivial rooted trees $T(n_i)$ with
prescribed minimum multiplicities $e_i$ can occur as child
trees immediately before such a drop to a star. Take
$m=\prod_i P(n_i)^{e_i}$, odd because $n_i>1$. For example
$m=3\cdot5^2\cdot23$ works at $j=330$, with a 659-bit start.
Arbitrarily deep specified branches can disappear in just three
ordinary operations.

## 4. Every infinite odd first-drop family can end at stars

Fix a [shortened word](Drop-prime-indices.md) on odd starts with
$s$ ones, $k$ bits, all proper nonempty prefix slopes above
one and $3^s<2^k$. Write $2^k y=3^s x+C$ for its endpoint.
The offset $C$ is odd and coprime to 3. To land at $y=2^t$ take
$$
                   2^{k+t}\equiv C\pmod{3^s}.
$$
This selects one progression of $t$ modulo $2\cdot3^{s-1}$,
since 2 generates the unit group by $v_3(4^j-1)=1+v_3(j)$.
For every sufficiently large such $t$ the resulting
$x=(2^{k+t}-C)/3^s$ realizes the word by parity lifting and the
slope inequalities. The same exact star formula and lower bound
$d(x,2^t)\ge t$ hold since $x<3^t$ eventually.

There are even subsequences for which the normalized distance
tends to one. Fix a working $t_0,x_0$. For a cutoff $L$ take
$t-t_0$ a sufficiently large positive multiple of the order of
2 modulo
$$
                  3^s\prod_{3\le p\le L}p^{v_p(x_0)+1},
$$
over odd primes. Subtracting the endpoint equations fixes every
valuation at those primes. Larger prime factors account for at
most $\log x/\log L$ factors with multiplicity. Let $L$ and
$t$ grow to obtain $\Omega(x)=o(t)$. These examples go on
to 1. The metric alone gives no uniform descent rule or
conclusion on nontrivial cycles.
