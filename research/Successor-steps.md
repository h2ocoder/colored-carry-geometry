# What changes when we add one?

16 December 2026 · [Tree conventions](Prime-tree-geometry.md)
· [Polynomial checks](../experiments/successor_steps.py)
· [Finite certificate](../experiments/successor_prime_steps.cpp)

## 1. The same displacement at three different places

Let $P(j)$ be the $j$th prime, $\pi(p)$ its one-based index.
Use the injective Matula–Liu forest polynomial from the linked note,
$$
 M(1)=1,\quad M(2)=X,\quad M(ab)=M(a)M(b),\quad
 M(P(j))=M(j)+Y\quad(j\ge2).
$$
Write $\Delta(n)=M(n+1)-M(n)$. Consecutive integers cannot
keep a single identical child subtree at the root, since they are
coprime. For instance $345=3\cdot5\cdot23$ has children
$2,3,9$, whereas $346=2\cdot173$ has children $1,40$.
Different pairs can still make exactly the same
change, coefficient by coefficient.

| Start $n$ | $n/2$ | Index of $n/2$ | $n+1$ | Index of $n+1$ |
|---:|---:|---:|---:|---:|
| 22 | 11 | 5 | 23 | $9=3\cdot3$ |
| 166 | 83 | 23 | 167 | $39=3\cdot13$ |
| 15766 | 7883 | 997 | 15767 | $1839=3\cdot613$ |

All three displacements are
$$
                        D=Y+Y^2-XY .
$$
Here is where the old $23\mapsto83$ enters. The first successor
lands at 23. Indexing it gives $P(23)=83$, and doubling that
gives the start of the second copy. The third comes from a more
general identity. Doubling the prime indexed by 167 does not give it.

**Classification.** Among all $n=2P(P(j))$ with $j\ge1$,
the table is complete for $\Delta(n)=D$. The table is also complete
if instead we ask for $n+1$ prime of index divisible by three
and $\Delta(n)=D$. The unrestricted classification remains open.
The [first drops](Successor-phase.md) distinguish the three copies
and lead to an exact parity test for proportional landing.

## 2. Recovering the candidate pairs from the polynomial

Every nonunit input has zero constant term. Every odd prime has
a positive coefficient of the monomial $Y$, by the recursion.
Consequently the least total degree of $M(m)$ is the prime count
$\Omega(m)$ with multiplicity. Also $M(m)(0,Y)$ vanishes exactly
for even $m$. In particular $\Delta(n)(0,1)$ is positive for even
$n$ and negative for odd $n$.

Suppose $\Delta(n)=D$. Then $n$ is even, and $n+1$ has coefficient
one at $Y$, so $n+1=P(k)$ is an odd prime. Subtract $Y$ to get
$$
             M(k)=X(M(n/2)-Y)+Y^2.                       \tag{1}
$$
At $X=0$ we get $M(k)(0,Y)=Y^2$. Each odd prime factor contributes
least degree one here, and all coefficients are nonnegative.
Thus $k$ is a product of exactly two odd primes, allowing equality.
Both must give exactly $Y$ at $X=0$, which means both indices are
even. Write
$$
 k=P(2u)P(2v),\qquad U=M(u),\qquad V=M(v).
$$
Multiplying $(XU+Y)(XV+Y)$ in (1) gives
$$
 M(n/2)=Y+XUV+Y(U+V).                                     \tag{2}
$$
This forces $n/2$ to be an odd prime $P(r)$, with
$$
     M(r)=XUV+Y(U+V),\qquad P(P(2u)P(2v))=2P(r)+1 .        \tag{3}
$$
Conversely these two tests with $r\ge2$ suffice.

The coefficient of $Y$ in (2) is $1+[u=1]+[v=1]$.
If $r$ is prime then $r=2$ is impossible by (3) since the
right side of the polynomial identity contains $Y$. For every
other prime $r$, (2) has coefficient at least two at $Y$.
Thus $u=1$ up to exchange. This is exactly the other condition
$3\mid k$. Conversely if $u=1$, (3) gives
$$
       M(r)=(X+Y)V+Y=M(P(3v)),
$$
so $r=P(3v)$ by injectivity. The entire question in either
restricted family becomes an integer distance test
$$
 A(v)=2P(P(3v)),\qquad B(v)=P(3P(2v)),\qquad B(v)-A(v)=1.
$$
For **every** $v\ge1$ the two endpoints already satisfy
$M(B(v))-M(A(v))=D$. The arithmetic distance is the remaining
constraint.

## 3. Proving the list ends

Use natural logarithms. Put
$$
 F(t)=t+\log t-1+(\log t-2)/t.
$$
[Dusart's bounds as recorded by Axler, (1.10)–(1.11)](https://cs.uwaterloo.ca/journals/JIS/VOL22/Axler/axler17.pdf#page=3)
give, for $m\ge688383$,
$$
 F(\log m)-0.1/\log m\le P(m)/m\le F(\log m).
$$
Suppose $v\ge350000$. Take $t=\log(2v)>13$,
$a=P(2v)/(2v)$ and $b=P(3v)/(3v)$. For $z\ge13$,
$$
 1<F'(z)=1+1/z+(3-\log z)/z^2<1.084,\qquad
 F(z)\le z+\log z-0.9 .
$$
The correction $(\log z-2)/z$ peaks at $e^{-3}$.
Hence $a\ge t$, and $b-a<1.084(0.406)+0.1/13<0.45$.
Also $b\le1.25t$, since $\log(3/2)<0.406$,
$\log(1.25)<0.224$ and $\log t\le0.2t$.

The outer indices have logs $s=\log(6va)$ and $w=\log(3vb)$.
Then
$$
 s-w=\log 2-\log(b/a)>0.69-0.45/t>0.655,
 \qquad w\le t+0.406+\log(1.25t)\le1.25t .
$$
We have $F(w)\le t+0.406+2\log(1.25)+2\log t-0.9<1.4t$.
All indices satisfy the quoted cutoff. Consequently
$$
 \frac{B(v)-A(v)}{6v}
 \ge a(F(s)-0.1/s-F(w))-(b-a)F(w)
 > (0.64-0.45\cdot1.4)t=0.01t.
$$
This excludes distance one throughout the tail.

For $1\le v<350000$ the [segmented sieve](../experiments/successor_prime_steps.cpp)
enumerates odd integers in order, crossing out multiples of odd primes
through the square root, starting at each prime's square. Counting 2
first gives exact indices. The two target lists are strictly increasing
and their inner primes are known before each requested outer index.
The program throws if either list is incomplete.

~~~sh
python3 experiments/successor_steps.py
g++ -std=c++17 -O3 experiments/successor_prime_steps.cpp -o /tmp/prime_steps
/tmp/prime_steps
~~~

~~~text
1 22 23
3 166 167
56 15766 15767
checked 349999, last negative 316, final endpoints 602386402 607835281
~~~

## 4. What remains outside the family?

For $u,v>1$ equation (3) requires a composite $r$. There are
plenty of solutions to its polynomial half. For instance if
$v=ud$ take $r=uP(P(2u)d)$ and expand the recursion. Even
divisibility of one parameter by the other is unnecessary.
The checker verifies $(u,v,r)=(6,39,11079)$, with outer
endpoints $2P(r)=234778$ and $P(37\cdot397)=160049$.
The polynomial displacement is correct but the numerical order
is reversed. A proof for all $n$ would have to settle both parts
of (3) together. In particular, no assumption about independence
of primality events is justified here.

**Finite unrestricted check.** The [second sieve](../experiments/successor_unrestricted.cpp)
checks every possible $n+1\le2\,000\,000\,000$. Store the prime
list (about 400 MB) and enumerate all $u\le v$ with
$k=P(2u)P(2v)\le98222287$, the number of primes through the
cutoff. Of 3,889,244 pairs, 131,393 have $p=(P(k)-1)/2$ prime.
The preliminary test $P(k)\equiv11\bmod12$ is necessary since
$p\ge11$ is odd and cannot be 1 modulo 3. At $r=\pi(p)$ check
(3) at $(X,Y)=(31,37)$ modulo $1000000007$. A mismatch
rigorously excludes equality. Only the three rows above survive,
each verified symbolically in §2. No probabilistic inference
from a modular match is used.

~~~sh
g++ -std=c++17 -O3 experiments/successor_unrestricted.cpp -o /tmp/check_D
/tmp/check_D
~~~

## 5. A scale law and its limit

For every $n\ge2$ and $j\ge0$,
$$
      \sum_{k=P^j(n)}^{P^j(n+1)-1}\Delta(k)=\Delta(n)
$$
by telescoping and $M(P^j(n))=M(n)+jY$, using iteration.
For example $[79,83]$ carries the net change of $22\to23$.
After the first indexing the endpoints are odd primes at
least three. Each further indexing at least doubles the
interval length by the minimum odd prime gap. At $(0,1)$
the elementary steps alternate in sign with magnitude at least
one. Thus total variation grows without bound while the net
change stays fixed.

A fixed list of successive full polynomials has no nonzero
polynomial relation over $\mathbb Q(X,Y)$, even for a fixed
finite word of accelerated odd Collatz steps, as shown in
[the width proof](Successor-width.md). This still allows
nonlinear tests like (3) involving integer prime indexing.

## Other ways to measure the step

* [Leaf edits](Successor-edits.md) give an isometry for factor
  substitutions and nearly maximal changes in one addition.
* [Root contraction](Successor-ranks.md) first gives full agreement
  beyond 1 at 1881 and 1882. [Exact ties have density zero](Successor-equality.md).
* [Rank loss](Successor-rank-loss.md) bounds how much both ends can
  shrink, with a restriction on clusters along odd Collatz paths.
* [Eisenstein projection](Successor-lattice.md) gives an exact
  criterion for any finite zero and nonzero pattern.

The density and large-input results do not settle individual
exceptional orbits or rule out a nontrivial positive cycle.
