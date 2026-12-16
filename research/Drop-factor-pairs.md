# Replacing one prime factor through successive first drops

16 December 2026 · [Exact checker](../experiments/drop_factor_pairs.py)
· [Prime-index carries](Prime-index-carries.md) · [First-drop words](Drop-prime-indices.md)

Let $P(j)$ be prime number $j$. Write $F(x)$ for the first value
strictly below $x$ along its Collatz orbit when that drop exists.
We found a simultaneous replacement of **one prime factor** at the
two ends of a drop, using different parity words of the same length
and odd count. For example
$$
 F(23\cdot2208772057)=23\cdot1344860989,\qquad
 F(83\cdot2208772057)=83\cdot1344860989.
$$
Here $83=P(23)$. Both drops take 55 ordinary operations. The same
replacement can persist across arbitrarily many successive first
drops even with changing words.

## 1. First occurrences in operation count

For coprime odd factors $p,q$ seek $F(pt)=pu$, $F(qt)=qu$ on
**odd** starts, with equal shortened length $k$ and equal number
$s$ of odd decisions. The table gives the least ordinary length
$h=s+k$ in the specified categories.

| Replacement | $h$ | $s$ | $k$ | $t$ | $u$ | $c$ |
|---|---:|---:|---:|---:|---:|---:|
| First $r^2\to P(r)$ for prime $r$, namely $49\to17$ | 42 | 16 | 26 | 42979087 | 27568769 | 2544689 |
| First $r\to P(r)$ for prime $r$, namely $29\to109$ | 52 | 20 | 32 | 3073883595 | 2495471707 | 122492677 |
| First $23\to83$ | 55 | 21 | 34 | 2208772057 | 1344860989 | 548014405 |

All three have $\gcd(tu,pq)=1$. The search allows extra powers
in $t,u$, so the minima hold also when these are forbidden.
The general minimum here ranges over prime labels $r$, with
equal counts imposed. The [independent-length argument](Drop-factor-bound.md) proves the
same minima even without that restriction.

Write $C(w)$ for the integer offset in
$(3^s x+C(w))/2^k$. The required two offsets are exactly
$pc,qc$, where
$$
                         2^k u=3^s t+c .
$$
Necessity is immediate. Conversely suppose two words are of the
indicated counts with these offsets, all nonempty proper prefix
slopes above one and final slope below one. Take
$t\equiv-c\,3^{-s}\bmod2^k$. Parity lifting gives the two words
on the stated inputs. Every sufficiently large such $t$ gives
first drops by the slope comparisons. The checker traces the
particular smaller witnesses as well.

## 2. A binary restriction stronger than agreement modulo four

Write $p<q$ by exchanging the paths if needed. With the one bits
at positions $e_i$ numbered from zero, the slope conditions require
$$
 k=\lceil s\log_2 3\rceil,\qquad
 i\le e_i\le d_i=\lfloor i\log_2 3\rfloor,\qquad
 C=\sum_{i=0}^{s-1} 3^{s-1-i}2^{e_i}.
$$
Positions are strictly increasing. These bounds suffice too,
by checking just before each one and through the last zeros.
In particular both words start with 11 for $s\ge2$.
The first unequal bit occurs **exactly** at
$j=v_2(q-p)$, since that position is the valuation of the
offset difference and $c$ is odd. Thus $p=q\bmod4$ is necessary.

There is also a sharp upper bound on $q/p$ from the position $j$
alone. Suppose there are $a$ common ones before $j$, with
$1\le a\le\min(j,s-1)$ and $d_a>j$ since one word delays its
next one. Minimize their common contribution to both offsets at
$B=(3^a-2^a)3^{s-a}$ by putting those ones first. This increases
any ratio above one. For $b=0,1$ the smaller offset puts its
next one at $j+b$, the larger at $j+1-b$ or later if $b=0$,
and exactly at $j$ if $b=1$. Place the remaining smaller ones
as early and the larger ones as late as possible. Thus $q/p$
is at most the maximum over $a,b$ of
$$
 \frac{B+2^z3^{s-1-a}+\sum_{i>a}2^{d_i}3^{s-1-i}}
      {B+2^{j+b}(3^{s-a}-2^{s-a})},
 \qquad z=\begin{cases}d_a& b=0,\\ j& b=1.\end{cases}
$$
All these extremal positions are legal. This test alone requires
$s\ge14$ for $49\to17$, $s\ge17$ for $29\to109$ and $s\ge15$
for $23\to83$. It does not use the higher binary digits in the
offset equation.

## 3. Why the minimum search is exhaustive

**Small exceptions.** Through $h=55$ a drop needs $s\le21$
since $2^k>3^s$. The first crossing of the slope below one
must occur by the actual first drop. At that crossing the above
position bounds apply with the odd count there. For $1\le s\le21$
the checker verifies
$$
 \left\lfloor\frac{C_{\max}}{2^k-3^s}\right\rfloor\le108,\qquad
 \frac{C_{\max}}{C_{\min}}<26/5,
$$
with $C_{\max}$ from $e_i=d_i$ and $C_{\min}=3^s-2^s$.
Thus for larger starts the slope crossing is already a strict
drop. For odd $3\le x\le108$ it verifies the same directly.

**Large primes.** The bound $26/5$ excludes all $r\ge3000$
for $r\to P(r)$. Indeed the number of primes up to $26r/5$
is at most
$$
 7+128+(26r/5)\prod_{\ell=2,3,5,7,11,13,17}(1-1/\ell)<r
$$
by inclusion-exclusion, allowing one rounding error per term.
For $r^2\to P(r)$ all $r\ge256$ are excluded too. Set
$n=(r^2-1)/12$ for these primes. The central binomial coefficient
is at least $2^n$ and at most $(2n)^{\pi(2n)}$, since each prime
contributes at most one factor per power up to $2n$ by the
factorial valuation formula. Thus $\pi(2n)\ge n/\log_2(2n)>r$
using $n>r^2/16$ and $2\log_2 r\le r/16$. So $r^2/P(r)>6$.
The cases 2 and 3 fail by oddness or by $3\nmid C$.

**Matching 18 bits.** Enumerate the possible initial positions
below $m=\min(k,18)$, storing the partial offset modulo $2^m$.
These keys are unique by the first-unequal-bit argument. For
each smaller key the larger one is forced by multiplication
by $q/p\bmod2^m$. Reject absent keys. In the smaller word
complete positions recursively, pruning whenever even the least
completion times $q/p$ exceeds the largest completion of the
other key. Test divisibility by $p$ and recover the target word
from its proposed offset by repeatedly removing the term at
the lowest occupied bit. These checks are integer operations.

For prime replacement through $s=21$, the entire list of
normalized offsets is

| $s$ | Replacement | All $c$ |
|---:|---|---|
| 20 | $29\to109$ | 122492677 |
| 21 | $23\to83$ | 501439237, 548014405, 598346053 |
| 21 | $29\to109$ | 377963791, 401769743 |

For the square carry the checker stops at $s=16$ and finds
only the first row of §1 there or earlier.

## 4. Carrying the replacement across changing drops

For any finite sequence of templates with the same $p,q$,
compose the normalized affine maps $t\mapsto(3^s t+c)/2^k$.
The initial $t$ making every transition integral lies in one
class modulo $2^{\sum k}$. Indeed the final numerator has odd
coefficient, and the final congruence reduced modulo the first
$2^k$ forces integrality at the first step since the later
multiplier is odd. Divide out and repeat. For sufficiently
large $t$ in this class all drops are strict first drops since
the finitely many inputs tend to infinity. The common cofactor
can be even at the final landing.

To keep the replacement exact with no extra powers at **any**
boundary, one may prescribe the initial $t$ also modulo the odd
prime factors by CRT. For each row in §1 repeated alone the
checker gives a fixed unit residue of its normalized map.
For $23,83$ take either $A=501439237$ or $C=598346053$.
Both maps fix $71\bmod83$. Modulo 23 they send $t$ to $4t+11$
and $4t+9$, respectively. The only nonzero residues with a
forbidden choice are 3 and 15. Their allowed successors are
21 and 2, neither of which has a forbidden choice. Thus from
any nonzero residue at 23 there are at least $2^{\lfloor n/2\rfloor}$
schedules of $n$ drops avoiding zero throughout at both primes,
each realized by infinitely many initial cofactors. This supplies
finite synchronized segments of unbounded length. It makes no
claim of an infinite descending integer orbit or a closed cycle.

Run `python3 experiments/drop_factor_pairs.py` from the repository root.
