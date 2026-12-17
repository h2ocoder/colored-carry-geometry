# The index-derivative tower: $R$, the successor as a translation, and the derivative of the Collatz map

17 December 2026 · read at commit `a8e0eac`
· [Checker](../experiments/index_derivative_tower.py)
· [Census helper](../experiments/index_derivative_tower.cpp)
· [Recorded output](../experiments/index_derivative_tower_results.json)
· [Index ladders](Index-ladders.md) · [Sign mirror](Sign-mirror.md)
· [Index-translation null](Index-translation-null.md)
· [Successor steps](Successor-steps.md) · [Prime-tree geometry](Prime-tree-geometry.md)

Write $P(n)$ for the $n$th prime, $P(1)=2$, and $\pi(p)$ for the index
of a prime $p$. For $c=\pm1$ let $T_c(x)=x/2$ for even $x$ and
$T_c(x)=(3x+c)/2$ for odd $x$. Put
$$
 R(n)=\prod_{p^e\,\|\,n}\pi(p)^e ,
$$
the product of the prime indices of $n$. It is completely
multiplicative, with $R(P(n))=n$ and $R(2)=1$. For a map $f$ of the
positive integers put
$$
 Df=R\circ f\circ P,\qquad D^2f=R^2\circ f\circ P^2 .
$$
Here $Df$ is called the **derivative** of $f$: look up the prime, apply
$f$, read off the indices.

$M$, $g$ and $E$ are as in [prime-tree geometry](Prime-tree-geometry.md):
$M(1)=1$, $M(2)=X$, $M(ab)=M(a)M(b)$, $M(P(j))=M(j)+Y$ for $j\ge2$;
$g(ab)=g(a)+g(b)$, $g(P(j))=g(j)+1$; $E(n)=M(n)(1,\omega)$. The
**height** is $h(1)=0$ and $h(n)=1+\max_{p\mid n}h(\pi(p))$.

The note has four parts. Sections 2 to 4 state the algebra of $R$, of
the successor and of additive budgets, with proofs. Sections 5 and 6
count where $D(T_c^{\,j})$ agrees with $T_c^{\,j}$; the squares of
[Index ladders](Index-ladders.md) are one class of these agreements.
Section 7 iterates $DT_c$ and $D^2T_c$ as maps of their own. Sections 8
and 9 report one predeclared dependence test and one comparison of
lattice displacements.

Each statement is marked **proved**, **census** (true in a stated range
only) or **heuristic**. Nothing here is claimed to be new; I did not
search the literature. No statement concerns whether Collatz orbits
terminate.

## 1. Results

| # | Statement | Status |
|---|---|---|
| 1 | $R^k$ is completely multiplicative, $R^k(n)=1$ exactly when $h(n)\le k$, and the primes killed by $R^2$ are exactly the $P(2^i)$. For odd $x$, $R^2(3x)=R^2(x)$ and $R^2(T_c(x))=R^2(3x+c)$. | Proved |
| 2 | $n+1=R(\text{next prime after }P(n))$. For odd $x$, $T_c(x)=\tfrac12R(q_c)$ with $q_c$ the prime next to $P(3x)$ on the side $c$; for $k\ge2$, $R^k(x)=R^{k+1}(P(3x))$ and $R^k(T_c(x))=R^{k+1}(q_c)$. $R^2$ does not descend to a map of $R^2$-values. | Proved |
| 3 | Displacement budget for additive $f$. On a cycle every instance is the image of the classical cycle equation: **the budget adds no constraint**. | Proved |
| 4 | Soft squares $R(T_c^{\,j}(P(n)))=T_c^{\,j}(n)$ with $n\le10^7$, $j\le40$: 14 338 for $c=+1$ and 15 017 for $c=-1$; 7 963 and 5 860 are nonterminal. The class "value prime" equals the list of squares of Index ladders. No pair is unresolved. | Census; the external bounds (D) reject 50 pairs |
| 5 | Translated control, $-12\le d\le12$. Among translations of its own residue class modulo 3 the count for $d=0$ is inside the range of the others in every class. With $\lvert d\rvert\le6$ and no regard to residues, one class for $c=+1$ puts $d=0$ just below the others. | Census |
| 6 | Every start $n\le10^7$ of $DT_c$ and of $D^2T_c$ reaches a cycle. $DT_+$ has 5 cycles, $DT_-$ has 8, $D^2T_+$ has 2, $D^2T_-$ has 3. | Census |
| 7 | $DT_c(n)>n$ whenever $(3P(n)+c)/2$ is prime. Up to $10^7$ no other increase occurs beyond $n=43\,451$ ($c=+1$), $43\,424$ ($c=-1$). Boundedness of the orbits of $DT_c$ is not proved; §7.3 says why. | Proved; census; open |
| 8 | Predeclared dependence test: **null** by the predeclared rule, both signs. Not expected: the observed value is *below* all 200 permuted values. | Census with permutation control; the deficit is explained only heuristically |
| 9 | The lattice displacements for $c=+1$ and $c=-1$ have the same distribution within sampling noise, with no rotation or reflection between them. No exact symmetry is known. | Census with control |

## 2. The tower

**Proposition 1 (proved).** Let $k\ge1$.

1. $R^k$ is completely multiplicative and $R^k(2n)=R^k(n)$.
2. $h(R(n))=h(n)-1$ for $n\ge2$.
3. $R^k(n)=1$ if and only if $h(n)\le k$.
4. A prime $p$ has $R^2(p)=1$ if and only if $p=P(2^i)$ for some
   $i\ge0$. So $R^2(n)=1$ exactly when every prime factor of $n$ is one
   of $2,3,7,19,53,131,311,719,\dots$
5. For odd $x$: $R(3x)=2R(x)$, $R^2(3x)=R^2(x)$, $R(T_c(x))=R(3x+c)$
   and $R^2(T_c(x))=R^2(3x+c)$. For even $x$: $R^k(x/2)=R^k(x)$.

*Proof.* (1) $R$ is completely multiplicative by definition, a
composition of completely multiplicative maps is completely
multiplicative, and $R(2)=\pi(2)=1$.
(2) $h(ab)=\max(h(a),h(b))$ and $h(P(j))=1+h(j)$, so
$h(R(n))=\max_{p\mid n}h(\pi(p))=h(n)-1$.
(3) By (2), $h(R^k(n))=\max(h(n)-k,0)$, and $h(m)=0$ only for $m=1$.
(4) $R^2(p)=R(\pi(p))$, which is 1 exactly when $\pi(p)$ is a power
of 2. The second sentence follows from (1).
(5) $R(3)=2$, $R^2(3)=R(2)=1$ and $3x+c=2T_c(x)$. ∎

So the tower $R,R^2,R^3,\dots$ removes one level of the prime-index
tree at a time, and at level $k$ the integers of height at most $k$
act as constants. Level 1 forgets the powers of 2. Level 2 also
forgets 3. At level 2 neither the multiplication by 3 nor the division
by 2 of a Collatz step is visible, and part 5 leaves only the
comparison of $3x$ with $3x+c$.

Among $n\le3\cdot10^6$ the heights $0,1,\dots,10$ occur
1, 21, 2 947, 163 811, 979 853, 1 187 120, 529 957, 120 499, 14 903,
873 and 15 times (census). The checker verifies every part of
Proposition 1 on that range, part 5 for odd $x\le999\,999$.

## 3. The successor is a translation of the index

Let $\nu(p)$ be the least prime above $p$. Then $\nu(P(n))=P(n+1)$, so
$$
 n+1=R\bigl(\nu(P(n))\bigr)\qquad(n\ge1).
$$
**The successor is $D\nu$**, the derivative of "next prime". Likewise
$n-1=R(\nu^{-1}(P(n)))$ for $n\ge2$.

**Level invariance (proved).** For $n\ge2$ and $k\ge0$,
$$
 M(P^k(n+1))-M(P^k(n))=M(n+1)-M(n),
$$
because $M(P(j))=M(j)+Y$ for $j\ge2$. This is the scale law of
[Successor steps](Successor-steps.md) §5 and is not new here. It fails
at $n=1$: $M(3)-M(2)=Y$ and $M(2)-M(1)=X-1$. Put
$G_k(n)=P^k(n+1)-P^k(n)$, the **iterated gap**. A step of $+1$ at level
0 and a step of $G_k(n)$ between neighbouring values of $P^k$ are the
same displacement of the forest polynomial. For $n=22$: $G_1=83-79=4$
and $G_2=431-401=30$. The checker confirms the identity for
$2\le n\le400$ at $k=1$ and for $2\le n\le120$ at $k=2$.

**Proposition 2 (proved).** Let $x$ be odd, $c=\pm1$, $q=P(3x)$ and
$q_c=P(3x+c)$. So $q_+$ is the prime after $q$ and $q_-$ the prime
before it. Then

1. $3x+c=R(q_c)$ and $T_c(x)=\tfrac12R(q_c)$;
2. $R^k(T_c(x))=R^{k+1}(q_c)$ for every $k\ge1$;
3. $R(x)=\tfrac12R^2(q)$, and $R^k(x)=R^{k+1}(q)$ for every $k\ge2$.

*Proof.* (1) $q_c$ has index $3x+c$. (2) $R^k(T_c(x))=R^k(2T_c(x))
=R^k(R(q_c))$ by Proposition 1.1. (3) $R(q)=3x$, so
$R^{k+1}(q)=R^k(3)R^k(x)$, with $R(3)=2$ and $R^k(3)=1$ for $k\ge2$. ∎

This is the exact sense of "$T_+$ translates the index of $P(3x)$ up by
one and discards constants, and $T_-$ translates it down by one". Lift
$x$ to the prime $q$ of index $3x$, move to the neighbouring prime,
take its index, divide by 2. At a level $k\ge2$ the lift and the
division are both invisible and the odd step reads
$$
 R^{k}(x)=R^{k+1}(q)\ \longmapsto\ R^{k}(T_c(x))=R^{k+1}(q_c).
$$
The two signs use the two neighbours of the same prime. An even step
changes no $R^k$ with $k\ge1$.

Three limits of this statement.

- It describes one step. The next step needs $T_c(x)$ itself, its
  parity and the prime $P(3T_c(x))$. The value $R^2(T_c(x))$ is not
  enough.
- **$R^2$ does not descend.** $R^2(1)=R^2(3)=1$, but
  $R^2(T_+(1))=R^2(2)=1$ and $R^2(T_+(3))=R^2(5)=2$. For $c=-1$ take
  1 and 7: $R^2(7)=1$, $R^2(T_-(1))=1$ and $R^2(T_-(7))=R^2(10)=2$.
- The reflection $q_+\leftrightarrow q_-$ relates two steps from the
  same $x$. It is not the mirror $T_-(-x)=-T_+(x)$ of
  [the sign mirror](Sign-mirror.md), which relates two orbits through
  residues.

Proposition 2 is checked for every odd $x\le72\,271$ with $k=1,2$.

## 4. The displacement budget

Call $f$ **additive** when $f(ab)=f(a)+f(b)$ for all positive integers
$a,b$, with values in any abelian group. Let
$x_0\to x_1\to\dots\to x_s$ be a segment of the odd-to-odd map,
$x_{i+1}=(3x_i+c)/2^{v_i}$, and $N=\sum_iv_i$.

**Proposition 3 (proved).**
$$
 \sum_{i=0}^{s-1}\bigl[f(3x_i+c)-f(3x_i)\bigr]
 =f(x_s)-f(x_0)+N\,f(2)-s\,f(3).
$$

*Proof.* $f(3x_i+c)=f(x_{i+1})+v_if(2)$ and $f(3x_i)=f(3)+f(x_i)$.
Subtract and sum over $i$. ∎

| $f$ | $f(2)$ | $f(3)$ | The budget on a cycle, $x_s=x_0$ |
|---|---|---|---|
| $\log$ | $\log2$ | $\log3$ | $\prod_i(3x_i+c)/(3x_i)=2^N/3^s$ |
| $g$ | 1 | 2 | $\sum_i[g(3x_i+c)-g(3x_i)]=N-2s$ |
| $\log R$ | 0 | $\log2$ | $\prod_iR(3x_i+c)/R(3x_i)=2^{-s}$ |
| $\log R^2$ | 0 | 0 | $\prod_iR^2(3x_i+c)/R^2(3x_i)=1$ |

| Cycle, odd members | $c$ | $s$ | $N$ | $g$ budget $N-2s$ | $R$ product | $R^2$ product |
|---|---:|---:|---:|---:|---:|---:|
| 1 | $+1$ | 1 | 2 | 0 | $1/2$ | 1 |
| 1 | $-1$ | 1 | 1 | $-1$ | $1/2$ | 1 |
| 5, 7 | $-1$ | 2 | 3 | $-1$ | $1/4$ | 1 |
| 17, 25, 37, 55, 41, 61, 91 | $-1$ | 7 | 11 | $-3$ | $1/128$ | 1 |

The checker evaluates both sides of all four rows on all four cycles in
exact rational arithmetic, and on the 1 000 open segments of ten odd
steps from the odd starts below 1 000, both signs.

**The budget adds no constraint (proved).** An additive $f$ is the same
thing as a homomorphism from the multiplicative group
$\mathbb Q_{>0}$, which is free abelian on the primes. On a cycle every
instance of Proposition 3 is the image under $f$ of one identity,
$$
 \prod_i\frac{3x_i+c}{3x_i}=\frac{2^N}{3^s}\quad\text{in }\mathbb Q_{>0},
$$
and $\log$ is injective on $\mathbb Q_{>0}$, so the first row is
equivalent to that identity. It is the classical cycle equation
$\prod_i(3+c/x_i)=2^N$. The rows for $g$, $R$ and $R^2$, and the budget
of any other additive tree statistic, therefore follow from the
classical equation and say nothing beyond it. The proof of
Proposition 3 shows the reason: each term telescopes by itself. The
budget is bookkeeping. It is not a new obstruction to cycles.

One bounded remark on the classical equation (census). Among multisets
of at most three odd numbers up to 301, $\prod(3x_i+c)=2^N\prod x_i$
holds only for unions of the known cycles: copies of $\{1\}$ for
$c=+1$, and $\{1\}$, $\{5,7\}$ and their unions for $c=-1$.

## 5. Soft squares

A **square** at $(n,j)$ is $T_c^{\,j}(P(n))=P(T_c^{\,j}(n))$, as in
[Index ladders](Index-ladders.md). Applying $R$ gives
$D(T_c^{\,j})(n)=T_c^{\,j}(n)$. Call a pair $n\ge2$, $j\ge1$ with
$$
 R\bigl(T_c^{\,j}(P(n))\bigr)=T_c^{\,j}(n)
$$
a **soft square**. Write $m=T_c^{\,j}(n)$ and $y=T_c^{\,j}(P(n))$. A
soft square says that $y$ lies in the fibre $R^{-1}(m)$. That fibre
contains exactly one prime, $P(m)$. So **a soft square is a square
exactly when $y$ is prime** (proved). The other members of the fibre
are $2^aP(m)$ with $a\ge1$ and the numbers with composite odd part.
As in Index ladders a pair is **terminal** when $m$ lies on a cycle of
$T_c$.

### 5.1 Counts

Census of all $2\le n\le10^7$ and $1\le j\le40$, which is 399 999 960
pairs for each sign.

| Value $y$ | $c=+1$ nonterminal | $c=+1$ terminal | $c=-1$ nonterminal | $c=-1$ terminal |
|---|---:|---:|---:|---:|
| prime: the squares | 1 857 | 2 259 | 1 112 | 1 268 |
| $2^a\cdot$prime, $a\ge1$ | 3 461 | 2 074 | 2 132 | 4 580 |
| odd part composite | 2 645 | 0 | 2 616 | 316 |
| $y=1$ | 0 | 2 042 | 0 | 2 993 |
| all | 7 963 | 6 375 | 5 860 | 9 157 |

The second row includes $y=2^a$ with $a\ge2$, where $m=1$. The
nonterminal soft squares come from 7 623 distinct $n$ for $c=+1$ and
5 779 for $c=-1$.

**Regression.** The row "prime" equals, pair for pair, the set of
squares with $n\le10^7$ recorded by Index ladders, nonterminal and
terminal, for both signs. The checker asserts the equality of the two
sets. In particular $(3,5)$, $(23,5)$, $(97,5)$ for $c=+1$ and $(3,1)$
for $c=-1$ are present.

**No pair is skipped.** $R(y)$ is read from a table when the odd part
of $y$ is below $9\cdot10^8$ and is computed by trial division
otherwise. Prime indices are exact up to $1.5\cdot10^{10}$. When $y$
has a prime factor $q$ above that, $R(y)=r\,\pi(q)$ with $r$ known, and
the pair is decided in this order.

1. If $r\nmid m$ it is not a soft square.
2. If $m/r\le\pi(1.5\cdot10^{10})=670\,180\,516$ then $P(m/r)<q$ and it
   is not a soft square.
3. Otherwise the external bounds (D) of
   [Index ladders](Index-ladders.md) §3.2 are applied to $P(m/r)$.

For $d=0$ the three steps reject 741, 18 914 and 20 pairs for $c=+1$,
and 708, 19 103 and 30 for $c=-1$. Nothing is left over. Every listed
soft square is an exact table fact. The completeness of the list rests
on (D) for those 50 pairs.

### 5.2 Structure (census)

Let $a$ and $b$ count the odd inputs among the first $j$ along the
orbits of $n$ and $P(n)$, and $\Delta=a-b$.

| Class, nonterminal | $c$ | $\Delta\le-3$ | $-2$ | $-1$ | $0$ | $1$ | $2$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| prime | $+1$ | 0 | 0 | 0 | 10 | 1 805 | 42 |
| $2^a\cdot$prime | $+1$ | 274 | 424 | 712 | 1 616 | 435 | 0 |
| odd part composite | $+1$ | 115 | 239 | 774 | 1 200 | 317 | 0 |
| prime | $-1$ | 0 | 0 | 0 | 6 | 1 036 | 70 |
| $2^a\cdot$prime | $-1$ | 208 | 260 | 546 | 981 | 137 | 0 |
| odd part composite | $-1$ | 139 | 287 | 756 | 1 105 | 329 | 0 |

The least value is $\Delta=-7$ in all four non-prime rows. The shift
towards $\Delta\le0$ is the size relation of Index ladders §3.3 read
for a soft landing: $3^{-\Delta}=(y/m)\big/(P(n)/n)$ up to the factor
$\Lambda$ of that section, which is near 1 when $n$ is large against
$2^j$. The non-prime members of the fibre are larger than $P(m)$:
always for $2^aP(m)$, and usually for a composite odd part, though not
always, since $5\cdot7<P(12)=37$. The second half of this explanation
is heuristic.

**One step.** $R(T_c(P(n)))=T_c(n)$ holds for $n\le10^7$ exactly at
$n=6,10,18,3234,13140,95064$ for $c=+1$, and at
$n=2,3,8,32,100116$ for $c=-1$. For example $P(6)=13$,
$T_+(13)=20=2^2\cdot5$ and $R(20)=3=T_+(6)$; and $P(3234)=29\,863$,
$T_+(29\,863)=44\,795=5\cdot17^2\cdot31$, $R=3\cdot7^2\cdot11=1617$.
For $c=-1$, $n=3$ is the square of Index ladders and $n=2$ is terminal.

**Five steps.** For $c=+1$ the nonterminal soft squares with $j=5$ and
$n\le10^7$ are the squares at 23 and 97, the two values $n=24,44$ of
the class $2^a\cdot$prime, and $n=3456$, 7537, 11648, 39470, 101420,
220752, 5502933 with composite odd part. For instance
$T^5(24)=8$ and $T^5(89)=76=2^2\cdot19$.

**Landing values.** The values $m$ with the most nonterminal soft
squares are 4, 5, 20, 8, 17 (362, 353, 348, 236, 207) for $c=+1$ and
4, 16, 8, 64, 28 (269, 241, 191, 147, 132) for $c=-1$. The value 20 is
where the square at 23 lands.

### 5.3 The chain rule

**Proved.** $D(f\circ g)(n)=Df(Dg(n))$ whenever $g(P(n))$ is prime,
because then $P(R(g(P(n))))=g(P(n))$. In general the two sides differ:
$D(T_c^{\,2})(n)\ne(DT_c)^2(n)$ first at $n=6$ for $c=+1$ and at $n=4$
for $c=-1$. So $D(T_c^{\,j})$ is not the $j$th iterate of $DT_c$.
Sections 5 and 7 study different objects.

## 6. Translated control

The same census with a translated lookup counts
$$
 R\bigl(T_c^{\,j}(P(n+d))\bigr)=T_c^{\,j}(n)+d,\qquad -12\le d\le12 .
$$
"Terminal" still refers to $T_c^{\,j}(n)$. Pairs with
$T_c^{\,j}(n)+d<1$ are undefined and are counted in the recorded
output. Nonterminal counts by the class of $y=T_c^{\,j}(P(n+d))$:

| $d$ | $c=+1$ prime | $2^a\cdot$prime | odd part composite | $c=-1$ prime | $2^a\cdot$prime | odd part composite |
|---:|---:|---:|---:|---:|---:|---:|
| $-12$ | 1374 | 3419 | 2592 | 1111 | 2449 | 2318 |
| $-11$ | 1334 | 3143 | 8198 | 844 | 2304 | 4930 |
| $-10$ | 1688 | 3640 | 6474 | 1210 | 2434 | 7559 |
| $-9$ | 1696 | 3512 | 2449 | 969 | 2352 | 2258 |
| $-8$ | 1495 | 3398 | 8372 | 1004 | 2364 | 5588 |
| $-7$ | 1746 | 3843 | 5566 | 1240 | 2629 | 7255 |
| $-6$ | 1395 | 3212 | 2823 | 1100 | 2174 | 2271 |
| $-5$ | 1634 | 3521 | 7235 | 1047 | 2558 | 5775 |
| $-4$ | 1821 | 3753 | 6530 | 1182 | 2168 | 6242 |
| $-3$ | 2137 | 3805 | 2728 | 1154 | 2452 | 2544 |
| $-2$ | 1767 | 3857 | 8806 | 979 | 2181 | 4819 |
| $-1$ | 1656 | 3376 | 6839 | 1284 | 2659 | 7283 |
| **0** | **1857** | **3461** | **2645** | **1112** | **2132** | **2616** |
| $+1$ | 1861 | 3547 | 9325 | 1134 | 2202 | 5644 |
| $+2$ | 2154 | 2964 | 6067 | 1372 | 2193 | 7379 |
| $+3$ | 2446 | 2759 | 2720 | 1391 | 2271 | 2248 |
| $+4$ | 2288 | 2867 | 7705 | 1582 | 2233 | 5950 |
| $+5$ | 1858 | 2709 | 6942 | 1406 | 2171 | 6468 |
| $+6$ | 1844 | 2732 | 2991 | 1355 | 1775 | 2261 |
| $+7$ | 1683 | 3027 | 8984 | 1131 | 1969 | 4727 |
| $+8$ | 1370 | 2963 | 6387 | 1204 | 1940 | 7348 |
| $+9$ | 1089 | 2870 | 2654 | 923 | 2002 | 2204 |
| $+10$ | 950 | 2943 | 8633 | 778 | 2182 | 5863 |
| $+11$ | 688 | 2967 | 5802 | 575 | 2244 | 6948 |
| $+12$ | 390 | 2820 | 2894 | 392 | 2138 | 2789 |

For $\lvert d\rvert\le6$ the two "prime" columns reproduce the control
table of Index ladders §8 entry for entry, together with its totals and
its undefined counts (asserted). No pair of any translation is unresolved;
over the 50 runs (D) rejects 1 201 pairs.

These are counts only. I make no conversion into a probability.

- **$\lvert d\rvert\le6$, the range of Index ladders.** The entry for
  $d=0$ lies between the least and greatest of the other twelve in
  five of the six columns. In the column "odd part composite" for
  $c=+1$ it does not: 2 645 against 2 720 to 9 325. It is **below**
  the others.
- **Why.** That column holds two populations. Over both signs the
  translations with $3\mid d$ give 2 204 to 2 991 and the others give
  4 727 to 9 325. Once an orbit has taken one odd step its values are
  prime to 3, so for most pairs $m=T_c^{\,j}(n)$ is prime to 3. Then
  the target $m+d$ is prime to 3 when $3\mid d$, and is divisible by 3
  about half the time otherwise. $R(y)$ is divisible by 3 as soon as
  $y$ has a prime factor of index divisible by 3, such as 5, 13 or 23,
  which is common for composite $y$ prime to 6. So the translations
  with $3\nmid d$ offer targets that composite fibre members reach more
  easily. The mechanism is elementary, but its size was not computed,
  so this explanation is heuristic.
- **Like against like.** The range was widened to $\lvert d\rvert\le12$
  after this was seen, to give $d=0$ eight comparators of its own
  residue class instead of four. This is a change made after looking at
  data. Against $d=\pm3,\pm6,\pm9,\pm12$ the entry for $d=0$ is inside
  the range in every column: for the composite class 2 645 lies in
  $[2449,2991]$ and 2 616 lies in $[2204,2789]$. Against all 24
  translations it is inside in every column as well.
- The "prime" columns fall steadily for $d\ge7$. A hit with prime $y$
  has $y=P(m+d)\ge P(d+1)$, so the small primes, which orbits visit
  most, drop out one by one (heuristic). Far translations are therefore
  not a like-for-like control for this class either.

No class separates the true lookup from the translated lookups of its
own kind. This agrees with [Index ladders](Index-ladders.md) §8 and
with [the index-translation null](Index-translation-null.md), which
reach the same reading for squares and for returns.

## 7. The maps $DT_c$ and $D^2T_c$

$$
 DT_c(n)=R\bigl(T_c(P(n))\bigr),\qquad
 D^2T_c(n)=R^2\bigl(T_c(P(P(n)))\bigr).
$$
For $n\ge2$ the prime is odd, so $DT_c(n)=R(3P(n)+c)$, and
$DT_c(1)=R(T_c(2))=1$. For all $n\ge1$,
$D^2T_c(n)=R^2(3P(P(n))+c)$. The first twelve values are

- $DT_+$: 1, 3, 1, 5, 7, 3, 6, 10, 12, 5, 15, 4;
- $DT_-$: 1, 1, 4, 3, 1, 8, 9, 4, 7, 14, 9, 15;
- $D^2T_+$: 2, 1, 4, 2, 6, 5, 2, 6, 8, 6, 14, 7;
- $D^2T_-$: 1, 1, 1, 4, 4, 4, 3, 4, 5, 8, 2, 12.

### 7.1 Census

Every start $n\le10^7$ was followed until it reached a cycle. **None
failed**: no value left the tables and no orbit was cut off. The
transient of a start is its number of steps to the cycle.

| Map | Cycle | Starts $\le10^7$ in the basin | Longest transient | Least start attaining it |
|---|---|---:|---:|---:|
| $DT_+$ | 1 | 7 086 213 | 52 | 9 805 380 |
| | 15, 20, 28, 36, 49, 55, 44, 30, 21 | 2 443 819 | 39 | 7 007 287 |
| | 27, 33 | 162 465 | 28 | 3 484 138 |
| | 210 | 307 382 | 31 | 6 557 225 |
| | 4592, 6607 | 121 | 7 | 5 595 531 |
| $DT_-$ | 1 | 6 047 496 | 47 | 8 728 144 |
| | 3, 4 | 1 017 643 | 32 | 7 080 046 |
| | 7, 9 | 584 775 | 33 | 4 267 413 |
| | 12, 15 | 286 375 | 25 | 8 607 049 |
| | 30, 36 | 166 264 | 24 | 4 678 213 |
| | 57, 66, 72 | 1 821 320 | 38 | 5 827 122 |
| | 270 | 75 746 | 21 | 6 042 518 |
| | 41643 | 381 | 8 | 8 088 233 |
| $D^2T_+$ | 1, 2 | 5 649 143 | 13 | 4 849 662 |
| | 5, 6 | 4 350 857 | 13 | 3 267 002 |
| $D^2T_-$ | 1 | 2 808 981 | 14 | 3 751 396 |
| | 4 | 6 347 347 | 17 | 9 615 607 |
| | 12 | 843 672 | 11 | 6 738 722 |

| | $DT_+$ | $DT_-$ | $D^2T_+$ | $D^2T_-$ |
|---|---:|---:|---:|---:|
| $n\le10^7$ with image above $n$ | 724 626 | 724 572 | 46 265 | 46 386 |
| Largest value visited | 62 054 841 | 96 321 075 | 20 754 863 | 20 751 261 |
| Mean of $\ln(\text{image}/n)$, $2\le n\le10^7$ | $-1.4229$ | $-1.4233$ | $-4.5792$ | $-4.5797$ |

Some of the cycles in plain arithmetic.

- $P(15)=47$, $P(20)=71$, $P(28)=107$, and $47\to71\to107$ are two
  steps of $T_+$ on primes. Then $3\cdot107+1=2\cdot7\cdot23$ and
  $R=4\cdot9=36$.
- $DT_+(23)=R(250)=27$, and $27\leftrightarrow33$ is a cycle:
  $3\cdot103+1=2\cdot5\cdot31$ and $3\cdot137+1=2^2\cdot103$.
- The fixed points are $210=R(2\cdot13\cdot149)$ for $c=+1$, and
  $270=R(2\cdot23\cdot113)$ and $41\,643=R(2\cdot5\cdot150\,377)$ for
  $c=-1$.
- $DT_c(n)=1$ exactly when $n=1$ or $3P(n)+c$ is a power of 2
  (proved, since $R(m)=1$ only for powers of 2). For $c=+1$ that is
  only $n=3$, because $(4^k-1)/3=(2^k-1)(2^k+1)/3$ is composite for
  $k\ge3$. For $c=-1$ it is $P(n)=(2^a+1)/3$, which gives
  $n=2,5,14,124,399,4552,15898$ below $78\,498$.

### 7.2 What is proved

**Proposition 4 (proved).** Let $n\ge2$, $p=P(n)$ and $m=3p+c$.

- **(A)** If $m/2$ is prime then $DT_c(n)=\pi(m/2)>n$.
- **(B)** If $m=2^aq$ with $q$ prime and $a\ge2$ then
  $DT_c(n)=\pi(q)<n$.
- **(C)** On $U_c=\{n\ge2:\ (3P(n)+c)/2\text{ is prime}\}$ the
  derivative is the map itself seen through the lookup:
  $DT_c(n)=\pi(T_c(P(n)))$. A run of $k$ consecutive steps inside
  $U_c$ from $n$ is the same thing as a chain of primes
  $p,T_c(p),\dots,T_c^{\,k}(p)$ starting at $p=P(n)$.

*Proof.* (A) $m/2>p$. (B) $q\le(3p+1)/4<p$. (C) $R(q)=\pi(q)$ for a
prime $q$; iterate. ∎

**Census.** $U_+$ has 722 895 members up to $10^7$ and $U_-$ has
722 835. There are 1 731 further $n$ with $DT_+(n)>n$ and 1 737 with
$DT_-(n)>n$. The largest are $n=43\,451$ and $n=43\,424$. In all of
them $3P(n)+c=2u$ with $u$ composite. The commonest shapes are
$u=5q$ (1 388 and 1 393 cases) and $u=7q$ (313 and 319) with $q$ prime.
The last case for $c=+1$ is $3\cdot525\,143+1=2\cdot5\cdot157\,543$,
with $DT_+(43\,451)=3\pi(157\,543)=43\,458$.

**Heuristic.** For $u=5q$ one has $DT_c(n)=3\pi(q)$ with
$q\approx0.3\,P(n)$, so $DT_c(n)/n\to0.9$. For $u=7q$ the limit is
$6/7$. The ratios approach these limits from above at the rate
$1/\ln n$, which is why such increases occur for small $n$ and then
stop. I have not turned this into a proof with explicit prime-counting
bounds, so "no other increase beyond 43 451" is a census statement.

For $D^2T_c$ one sufficient condition for an increase is proved the
same way: if $q=(3P(P(n))+c)/2$ is prime and $\pi(q)$ is prime, then
$D^2T_c(n)=\pi(\pi(q))>n$.

### 7.3 Why the obvious argument fails

The obvious argument is: $DT_c(n)<n$ outside a thin set, and the mean
of $\ln(DT_c(n)/n)$ is $-1.42$, so every orbit falls to a cycle. It
fails at Proposition 4(A), for three separate reasons.

1. **The thin set is not under control.** Whether $U_c$ is infinite is
   a prime-pair question for $p$ and $(3p+c)/2$, and it is open. So
   there is no description of where the map increases.
2. **Nothing bounds how often one orbit meets $U_c$.** By (C),
   consecutive visits are prime chains under $T_c$. Among $n\le60\,000$
   the longest chain has six steps for $c=+1$,
   $$89\,599\to134\,399\to201\,599\to302\,399\to453\,599\to680\,399\to1\,020\,599,$$
   starting at $n=8677$, and five for $c=-1$, from $13\,441=P(1593)$
   to $102\,061$. A chain of $k$ steps through odd primes forces
   $p=2^{k+1}t-c$, and its members are then $3^i2^{k+1-i}t-c$ for
   $0\le i\le k$. Their product
   is $\pm1$ at $t=0$, so no prime divides it for every $t$. Dickson's
   conjecture, an external and unproved statement, then predicts
   infinitely many chains of every length. Granting it, $DT_c$ has
   arbitrarily long runs of increases, each by a factor near $3/2$.
3. **The mean is over $n$, not along an orbit.** Turning it into a
   statement about orbits needs some independence between the size of
   $DT_c(n)$ and the factorisation of $3P(DT_c(n))+c$. No such
   statement is available. This is the same kind of gap as for $T_c$
   itself, with the primes added.

What the census supports, and no more: up to $10^7$ every orbit enters
one of the listed cycles within 52 steps and never exceeds $10^8$.
Whether other cycles exist is open. The cycles $\{4592,6607\}$ and
$\{41643\}$ attract only 121 and 381 of the starts up to $10^7$, so a
cycle can be both far out and nearly invisible in a census.

## 8. A predeclared dependence test

**Question.** Does the tree change at the $\pm1$ step carry information
about the following parity word, beyond what residues explain?

**Specification.** It is the block `PREDECLARED` at the top of the
checker, written before the statistic was computed on any range. In
short, for odd $x$ with $3\nmid x$ put $m=3x+c$, $v=v_2(m)$ and
$x'=m/2^v$.

- Strata: $\min(v,6)$.
- $A=(a_1,A_2,A_3)$, 27 cells. $a_1$ is $g(3x+c)-g(3x)-v=g(x')-g(x)-2$
  cut at its terciles inside the stratum. $A_2$ is the sign of
  $h(3x+c)-h(3x)$. $A_3$ is the sign of $R^2(3x+c)-R^2(3x)$.
- $B$: the parities of $T_c^{\,i}(x')$ for $i=1,2,3,4$, 16 cells.
- Statistic: $I=\sum_s(N_s/N)I_s$, with $I_s$ the plug-in mutual
  information in bits of $(A,B)$ inside stratum $s$.
- Control: 200 permutations of $B$ inside each stratum, fixed seeds.
- Ranges: primary $10^6\le x<13\cdot10^6$, replication
  $13\cdot10^6\le x<25\cdot10^6$; 4 000 000 points each, per sign.
- Reading: a null result when at least 10 of the 200 permuted values
  are at least the observed one, for both signs on the primary range.

Nothing in that block was changed afterwards.

**Result.** All values are in units of $10^{-4}$ bits.

| Sign, range | Observed $I$ | Permuted mean | sd | min | max | Permuted $\ge$ observed |
|---|---:|---:|---:|---:|---:|---:|
| $c=+1$, primary | 2.851 | 3.271 | 0.104 | 2.962 | 3.660 | 200 of 200 |
| $c=-1$, primary | 2.786 | 3.270 | 0.108 | 2.936 | 3.527 | 200 of 200 |
| $c=+1$, replication | 2.897 | 3.272 | 0.100 | 3.034 | 3.533 | 200 of 200 |
| $c=-1$, replication | 2.988 | 3.272 | 0.105 | 2.922 | 3.501 | 199 of 200 |

**By the predeclared rule this is a null result for both signs.** The
tree change carries no detectable information about the next four
parities once $v$ is fixed. The three coordinates taken alone give the
same reading: at least 199 of 200 permuted values are at least the
observed one in each of the twelve cases.

**Not expected.** The observed value is not inside the permutation
distribution. It is below every permuted value on the primary range,
by 4.0 and 4.5 permutation standard deviations, and by 3.7 and 2.7 on
the replication range. For $a_1$ alone and $c=+1$ the observed value is
$0.201\cdot10^{-4}$ against a permuted mean of $0.324\cdot10^{-4}$.
That mean is the known positive bias of the plug-in estimate for
independent variables, $(3-1)(16-1)/(2N_s\ln2)$ per stratum, here
$0.325\cdot10^{-4}$ in total. So the table of counts fluctuates
**less** than a random assignment of $B$ would make it. A dependence
would raise the statistic. This deficit is not evidence for one. It
shows that the permutation control overstates the noise.

**Explanation (heuristic).** $B$ is a relabelling of the 16 odd classes
of $x'$ modulo 32, so inside a stratum the statistic measures how
unevenly $A$ is spread over 16 arithmetic progressions of $x$. $A$ is
built from additive functions of $x$ and $x'$. The part of $A$ that
depends on divisibility by a prime much smaller than the length of the
progressions is spread over them exactly evenly, by the Chinese
remainder theorem. A random assignment spreads it only up to sampling
noise.

**Diagnostic, added after the first run.** To measure how much of the
deficit the smallest primes explain, the same statistic was recomputed
against a second control: $B$ permuted only among points of the same
stratum **and** the same residue of $x$ modulo $Q$, for $Q=385$ and
$Q=5005$, both fixed before this control was run. It is listed under
`changes_after_first_run` in the checker and the output. It is a check
on the control, not a second test of dependence, and no other statistic
was tried.

| $c=+1$, primary, units $10^{-4}$ bits | Observed | Permuted mean, strata only | Cells $x$ mod 385 | Cells $x$ mod 5005 |
|---|---:|---:|---:|---:|
| $A=(a_1,A_2,A_3)$ | 2.851 | 3.271 | 3.224 | 3.231 |
| $a_1$ alone | 0.201 | 0.324 | 0.294 | 0.287 |
| $A_2$ alone | 0.238 | 0.325 | 0.324 | 0.323 |
| $A_3$ alone | 0.237 | 0.327 | 0.314 | 0.312 |

Holding 5, 7, 11 and 13 fixed removes about three tenths of the
deficit for $a_1$ alone (between 0.21 and 0.36 over the four runs) and
about one tenth for the full statistic (0.07 to 0.12). The observed value stays below
at least 197 of the 200 permuted values in every case, for both signs
and both ranges. **The diagnostic does not close the gap.** The
explanation is of the right kind for $a_1$ and is not confirmed as the
whole story.

## 9. Lattice displacements

For odd $x$ with $3\nmid x$ put
$D_c(x)=E(3x+c)-E(3x)=E(x')-(1+\omega)E(x)$ in $\mathbb Z[\omega]$.
The comparison was specified in the same predeclared block. On the
primary range there are 4 000 000 displacements for each sign.

| | $c=+1$ | $c=-1$ |
|---|---:|---:|
| Distinct values | 43 246 | 43 284 |
| Zero displacements | 5 274 | 5 364 |
| Most frequent value $a+b\omega$ | $-4-5\omega$, 5 338 times | $0$, 5 364 times |
| Sum of the $a$ coordinates | 4 850 373 | 4 867 184 |
| Sum of the $b$ coordinates | $-13\,890\,704$ | $-13\,912\,702$ |

The two samples take 54 070 distinct values together. The statistic
is the $L^1$ distance between the two vectors of counts. It is 245 914.

- **Paired swaps.** Exchanging $D_+(x)$ and $D_-(x)$ independently with
  probability $\tfrac12$, 200 times, gives distances with mean 245 532,
  sd 1 683, least 241 488 and greatest 250 750. Of the 200, 84 are at
  least the observed one. **The two distributions are not
  distinguishable at this sample size.**
- **Split halves.** Odd against even positions of one sign give 169 704
  and 170 792. These compare samples half as large and are recorded
  only as a scale.
- **Lattice symmetries.** Applying to the $c=-1$ sample each of the
  twelve maps $z\mapsto uz$, $z\mapsto u\bar z$ with $u$ a unit gives
  245 914 for the identity and between 1 204 070 and 2 509 160 for the
  other eleven. No rotation or reflection of the lattice carries one
  distribution to the other.

So the distributions do not differ detectably, and the map that
relates them is the identity, not a reflection. This is a statistical
statement. I know of no exact symmetry. $3x+1$ and $3x-1$ are
different integers, no identity between their trees is used here, and
Proposition 2 only says that they are the indices of the two primes
next to $P(3x)$.

## 10. Limits

- **Ranges.** Sections 5 to 7 cover $n\le10^7$, $j\le40$ and
  $\lvert d\rvert\le12$. Sections 8 and 9 cover $10^6\le x<25\cdot10^6$.
  Nothing is claimed outside.
- **External input.** The bounds (D) of Index ladders §3.2 are used
  beyond index 670 180 516 and are not re-derived. They reject 50 pairs
  for $d=0$ and 1 201 over all translations. A violation of (D) beyond
  the table would reopen exactly those pairs.
- **Independent checking.** The Python checker shares no code with the
  helper. It recomputes the helper's output in full on a small run:
  soft squares and all 25 translations for $n\le1500$, the graphs of
  $DT_c$ for $n\le20\,000$ and of $D^2T_c$ for $n\le2000$, and both
  tests for $x<25\,000$ with 20 permutations. At full size it checks
  the regression against Index ladders, recomputes every listed cycle,
  the soft squares with $n\le3000$, and the set of increases of §7.2
  for $n\le78\,498$. The remaining full-size counts rest on the helper.
- **Smallest unresolved cases.** In the censuses nothing is unresolved
  inside the range; the first pairs not examined are $n=10^7+1$ and
  $j=41$. The smallest open statement is in §7.2: is there
  $n>43\,451$ with $DT_+(n)>n$ and $(3P(n)+1)/2$ composite? The census
  says none up to $10^7$ and the heuristic says none at all.
- **Unexplained.** The deficit of §8 is explained only in part.
- **Not done.** No proof that the orbits of $DT_c$ or $D^2T_c$ are
  bounded, and no claim that the lists of cycles are complete. The
  size of the residue effect of §6 was not computed.

**Results that would change the conclusions.**

- A start $n>10^7$ whose $DT_c$ orbit enters none of the listed cycles
  would change row 6 of §1. A new cycle is the likelier form.
- A longer census in which $d=0$ falls outside the range of the
  translations with $3\mid d$, in any class, would change §6.
- A replication of §8 with fewer than 10 of 200 permuted values at
  least the observed one would end the null reading. A control that
  holds all primes up to the length of the progressions fixed and
  still sits above the observed value would refute the explanation
  given there.
- A lattice symmetry or a paired-swap count near 0 of 200 on a longer
  range would change §9.

## 11. Reproduce

~~~
python3 experiments/index_derivative_tower.py > /tmp/index_derivative_tower_results.json
cmp /tmp/index_derivative_tower_results.json experiments/index_derivative_tower_results.json
~~~

The checker needs Python 3.8 or later with the standard library only,
and g++ with C++17. It compiles the helper into a temporary directory
and removes it at the end. One run takes about three minutes on one
core (2 min 56 s and 3 min 3 s measured). The helper peaks at 3.2 GB
and the Python process at 0.24 GB. Two runs gave byte-identical output
on the same machine. The mutual-information values are floating point,
so identity on another machine or compiler is not guaranteed. All
counts are integers.

`python3 experiments/index_derivative_tower.py --quick` runs the same
code on reduced ranges in about twenty seconds. Its output is a smoke
test and is not comparable with the recorded file.
