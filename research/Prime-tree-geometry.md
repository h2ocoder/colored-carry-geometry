# An integer as a shape, a prime index as a move

16 December 2026 · [Interactive explorer](../experiments/prime_shape_explorer.html)
· [Integer checks](../experiments/prime_tree_geometry.py)
· [What the projection loses](Prime-tree-fibers.md)
· [Geometry of an actual drop](Prime-tree-edges.md)

Start with $345=3\cdot5\cdot23$. Its prime factors are the
second, third and ninth primes. Draw a root and attach one
branch for each index $2,3,9$. Now recursively do the same to
those indices. The 9 splits into identical children because
$9=3^2$ and both copies of 3 have index 2. Continue to 1.

Replacing $23$ by $83=P(23)$ inserts one edge above that entire
branch. No part of the other two branches changes. The
[explorer](../experiments/prime_shape_explorer.html) shows the
two trees side by side. Download the HTML and open it locally.
It uses no external scripts. Try the 23 branch, then visit
299 and 305 in the table below the tree.

![A prime-index substitution changes one branch](../media/prime-index-branches.svg)

## 1. A dictionary for the literature

Write $P(j)$ for prime number $j$ and $\pi(p)$ for its index.
There are several useful choices of space.

| Picture | What lives at 345 | Reference |
|---|---|---|
| A weighted configuration of prime points | The effective principal divisor $[3]+[5]+[23]$ on $\operatorname{Spec}\mathbb Z$ | [Eisenbud and Harris, *The Geometry of Schemes*, II.4.1](https://www.maths.ed.ac.uk/~v1ranick/papers/eisenbudharris.pdf#page=90) |
| One independent coordinate per prime | The Bohr monomial $z_2 z_3 z_9$ | [Brevig, §3](https://arxiv.org/pdf/1306.0403#page=4), [Bohr's transform](https://www.cambridge.org/core/books/abs/dirichlet-series-and-holomorphic-functions-in-high-dimensions/bohrs-vision/76DC18B34041C35884E8096819C4D8B2) |
| A Young diagram | Rows $(9,3,2)$ with size 14, norm 54 and supernorm 345 | [Lagarias and Sun, *Asymptotics of Reciprocal Supernorm Partition Statistics*](https://arxiv.org/abs/2308.15303) |
| A recursive shape | The unordered rooted tree $T(345)$ | [D. W. Matula, original abstract](https://s2.smu.edu/~matula/Abstract-68.htm), [Burgos, pp. 2–3](https://arxiv.org/pdf/1305.5518#page=3) |
| A complete polynomial invariant | A polynomial in two variables, computed below | [Pengyu Liu, Definition 2.1, Lemma 2.6 and Theorem 2.8](https://arxiv.org/pdf/1904.03332) |

The number line can be the discrete base $B=\mathbb N_{>0}$.
Choosing a tree at each integer is a **section** $n\mapsto(n,T(n))$
of the product $B\times\mathcal T\to B$, where $\mathcal T$ is
the set of rooted tree shapes. This is the sense in which one
can place information over each point. The interesting data
come from the maps between shapes. A varying family of inverse
images, as in §3, gives actual fibers without requiring local
triviality. See [fiber bundles and sections, §2.1](https://www.math.uni-potsdam.de/fileadmin/user_upload/Prof-Geometrie/Dokumente/Lehre/Lehrmaterialien/skript-Eichtheo.pdf#page=39).

In the arithmetic picture the primes themselves are the closed
points. Moving $[p]$ to $[P(p)]$ acts on the free monoid of
effective divisors. It does not arise from a scheme endomorphism
of $\operatorname{Spec}\mathbb Z$, since the only unital
endomorphism of $\mathbb Z$ is the identity. Similarly, a
[mixed-characteristic shtuka](https://academic.oup.com/princeton-scholarship-online/book/43674/chapter-abstract/366415509)
has additional vector bundle and Frobenius structure. No such
structure is being asserted for the prime-index map.

## 2. Encoding an index move by polynomial addition

In Matula's correspondence the one-vertex tree represents 1.
Multiplication identifies roots, preserving multiplicities.
Applying $P$ adds a new parent. Conversely the value of any
vertex is the product of $P$ applied to its children's values,
with empty product 1. This decodes an unlabeled tree uniquely.

Liu's polynomial $L$ assigns $X$ to a leaf and
$Y+\prod_i L(T_i)$ to an internal vertex with child trees $T_i$.
Removing the root leaves a forest whose polynomial is
$$
 M(1)=1,\qquad M(n)=L(T(n))-Y\quad(n>1).
$$
The special case at 1 is important. The corresponding rules are
$$
 M(ab)=M(a)M(b),\qquad M(2)=X,\qquad
 M(P(j))=M(j)+Y\quad (j\ge2).
$$
Liu's theorem makes $M$ injective, since for $n>1$ we recover
$L$ by adding $Y$, and only $M(1)$ has nonzero constant term.
Each prime gives a different monic irreducible $L(T(\pi(p)))$,
so the polynomial also preserves gcds when taken monic in $X$.
Extending coefficients to $\mathbb Z[\omega]$ still works.
For any nonleaf, reduction at $Y=0$ is a pure power of $X$.
The coefficient independent of $X$ is divisible by $Y$ exactly
once, since its linear term counts successive unary roots plus
the first branching vertex, or just the unary roots for a path.
Eisenstein's irreducibility criterion at $(Y)$ applies over this
coefficient ring as well. The criterion is separate from our
choice of the Eisenstein lattice.

For a single prime factor we have the exact identity
$$
            M(aP(p))-M(ap)=Y M(a).
$$
For $p=23$ it gives
$$
\begin{aligned}
 M(345)&=(X+Y)(X+2Y)((X+Y)^2+Y),\\
 M(1245)&=(X+Y)(X+2Y)((X+Y)^2+2Y).
\end{aligned}
$$
The [earlier carry](Prime-index-carries.md) $p^2\to P(p)$
instead replaces two identical branches by one with an extra
parent. Its polynomial difference is
$M(a)(M(p)+Y-M(p)^2)$. And a halving divides by $X$.
In particular the exact binary and ternary valuations are
the multiplicities of $X$ and $X+Y$ in $M(n)$, respectively.

**Reading the index from the polynomial.** For any $n\ge2$,
peel prime indices while the current number is prime and
greater than 2. Write $n=P^j(b)$ with terminal $b=2$ or composite.
Then
$$
        j=[X^0Y^1]M(n),\qquad M(b)=M(n)-jY .
$$
Indeed $M(2)=X$, and the product representing a composite has
no term of total degree one. Thus the coefficient counts steps
from the start of this chain.

## 3. A fiber you can traverse

Let $R(n)=\prod_{p^a\parallel n}\pi(p)^a$ be the ordinary norm
of the prime-index partition, also [OEIS A003963](https://oeis.org/A003963).
Geometrically, remove the root and merge all the resulting
child roots into one. At 1 use $R(1)=1$. Then $R(P(j))=j$.
Every odd member of $R^{-1}(m)$ comes from one unordered
multiplicative partition of $m$ into parts $j_i\ge2$, by forming
$\prod_i P(j_i)$. Powers of 2 account for all other lifts.
For $m=1$ the odd lift is the empty product.

Within the odd fiber the move $P(uv)\leftrightarrow P(u)P(v)$
for $u,v\ge2$ connects every member to the single-part lift
when $m>1$. This is a different traversal from $p\to P(p)$.
For example, at 345, replacing $23=P(9)$ by $P(3)^2=25$
gives 375 without leaving the fiber.

The entire odd fiber at 54 is below. The first strict drop
$F$ counts ordinary operations, including every halving.

| Integer | Indices | $F$ | Operations |
|---:|---|---:|---:|
| 251 | 54 | 244 | 44 |
| 299 | 6, 9 | 253 | 8 |
| 305 | 3, 18 | 229 | 3 |
| 309 | 2, 27 | 232 | 3 |
| 325 | 3, 3, 6 | 244 | 3 |
| 345 | 2, 3, 9 | 259 | 3 |
| 375 | 2, 3, 3, 3 | 317 | 8 |

We get a first-landing coincidence at 244. We also get a pair
that agrees after a whole family of projections but drops
differently. For $u,v\ge2$ the swap
$P(2u)P(v)\leftrightarrow P(u)P(2v)$ preserves $R$ and
$M(1,Y)$ since $M(2u)=X M(u)$. With $u=3,v=9$ this is exactly
$299\leftrightarrow305$. Their full polynomials differ.

## 4. Walking on the Eisenstein lattice

Choose $\omega=(-1+i\sqrt3)/2$ and set $E(n)=M(n)(1,\omega)$.
This particular evaluation is our choice. It has a geometric
reason. Halving removes $X$, hence leaves the point unchanged.
Multiplying by 3 rotates it by $60^\circ$, since $E(3)=1+\omega$.
A prime-index step adds $\omega$ starting at any $n\ge2$.
For $j\ge0$, since $(1+\omega)^2=\omega$,
$$
 E(P^j(9))=(j+1)\omega,\qquad
 E(15P^j(9))=-(j+1)(1+2\omega).
$$
Thus $9,23,83,431,3001$ and their multiples by 15 trace two
straight lines of equally spaced lattice sites. In particular
$345,1245,6465,45015$ are consecutive sites on the second line.
Their first drop lengths are $3,3,3,8$.

This evaluation differs from factoring $n$ itself in
$\mathbb Z[\omega]$. The rational primes $23,83,431$ remain
prime there since they are 2 modulo 3. The next prime 3001
splits, with $3001=N(61+16\omega)$. Yet the projected prime
shapes are $2\omega,3\omega,4\omega,5\omega$. For a construction
that uses the actual first-drop endpoints as lattice coordinates
see [lines, rays and conjugate prime factors](Prime-tree-edges.md).
Neither construction changes the definition of the colored map
in the [research manuscript](../README.md).

## 5. Why the additive step is different

There is a stronger limitation even before projection.
Let $K=\mathbb Q(X,Y)$. **No nonzero polynomial**
$H\in K[A,B]$ vanishes on all pairs
$$
               (M(5^m),M(F(5^m)))\qquad (m=1,2,\ldots).
$$
These inputs all have the same first-drop word 10 with
$F(5^m)=(3\cdot5^m+1)/4$. The same statement holds for the
shortened odd step $(3\cdot5^m+1)/2$.

**Proof.** Write $D=X+2Y=M(5)$, so the input polynomial is
$D^m$. Reduction modulo $D$ means substituting $Y=-X/2$.
The output polynomial $B_m$ has nonzero reduction because the
output integer is coprime to 5 and $D$ is irreducible and
distinct from the other prime polynomials. Its reduction in
$\mathbb Q[X]$ is divisible by $X^{v_2(F(5^m))}$, since every
factor 2 contributes an $X$. These exponents are unbounded
on arbitrarily late tails. Indeed powers of 5 fill the classes
1 modulo 4 among units modulo $2^k$ by
$v_2(5^{2^i}-1)=i+2$, so they can equal $-1/3\bmod2^k$.
For the shortened odd step there is one more factor of two.
Consequently the nonzero reduced outputs take infinitely many
different values on every tail.

If $H$ existed, clear its coefficient denominators and remove
any common power of $A$. Write the result as $h_0(B)+A G(A,B)$
with nonzero $h_0$ and coefficients in $\mathbb Q[X,Y]$. Divide
$h_0$ by the largest common power $D^t$ of its coefficients.
For $m>t$, substituting the pair, dividing by $D^t$ and reducing
modulo $D$ shows that every reduced $B_m$ is a root of the
same nonzero polynomial over $\mathbb Q(X)$. This is impossible.

So even a single fixed short drop does not follow a fixed
algebraic relation between the two encoded shapes over $K$.
One can always decode, apply Collatz and encode again. The
proof rules out a fixed polynomial relation between the full shapes.
The [fiber theorem](Prime-tree-fibers.md) gives an independent
obstruction to predicting binary and ternary behavior from
several simpler shape measurements.
