# Each pair works, but the three prime factors cannot agree

16 December 2026 · [Integer certificate](../experiments/drop_factor_triangle.py)
· [Starting at 345](Drop-factor-swaps.md) · [Two-factor construction](Drop-factor-ladder.md)

Consider the first three members of the prime-index chain
$$
                23\longrightarrow 83\longrightarrow431,
                \qquad P(23)=83,\quad P(83)=431.
$$
Let $F$ give the first strictly smaller value on an ordinary
Collatz path. Say two factors $p,q$ **match** for an odd
positive cofactor $a$ if some integer $b$ gives
$$
                         F(pa)=pb,\qquad F(qa)=qb.              \tag{1}
$$
Thus both the starting values and the first landings differ
by the same factor $q/p$. Even $a$ would always work by halving.

**Every pair matches for arbitrarily many successive first drops.**
Yet there is **no single odd cofactor** for which all three
factors even divide their own respective first landings.
The obstruction occurs by ordinary operation eight.

## 1. Exact minima for the three pairs

Here $s$ counts odd operations, $k$ counts shortened bits and
$h=s+k$ counts ordinary operations. The two paths need not
have equal counts in the minimization. The minima of the larger
$s$ and of the larger $h$ are attained by the following pairs
with equal counts. The last column is the normalized offset.

| Factors | $s$ | $k$ | $h$ | $c$ |
|---|---:|---:|---:|---:|
| 23 and 83 | 21 | 34 | 55 | 548014405 |
| 83 and 431 | 32 | 51 | 83 | 27814506633739 |
| 23 and 431 | 99 | 157 | 256 | 9059221373020332038751622513569455976858950893 |

For each row set $U=2^k,V=3^s$. An explicit example is given
by $a$ the least positive residue $-c V^{-1}\bmod U$ and
$b=(Va+c)/U$. The checker traces both first drops and verifies
$\gcd(ab,pq)=\gcd(a,b)=1$. For example
$$
\begin{aligned}
 a&=2165466678383989,\qquad b=1781976110373881,\\
 F(83a)&=83b,\qquad F(431a)=431b .
\end{aligned}
$$
Both take exactly **83** operations. This equality to the
smaller prime is a numerical feature here. Other prime links
also debut at length 83 (§4).

For each row $U-V$ and $c$ are units modulo $pq$. Hence
$a=c/(U-V)\bmod pq$ gives a fixed unit class for the normalized
map $a\mapsto(Va+c)/U$. For any finite number of repetitions,
impose this class along with the single binary congruence from
[the composition rule](Drop-factor-pairs.md). The two factors
stay separate from the cofactor throughout. We can also take
the initial cofactor prime with its prime index in any prescribed
residue class by [joint occurrence](Drop-prime-boxes.md).

The composition rule even allows switching pairs on successive
steps, for example the three rows in order. The first step
ends on one side at $83b$, where $b$ is its output cofactor.
This becomes an actual start in the second step. Switching which factor is
tracked between steps is an extra operation. This does not
produce three concurrent paths satisfying (1).

## 2. A five-bit obstruction

For each odd $a$ one of the following forced words has offset
not divisible by the indicated prime $r$. The [offset equation](Drop-prime-indices.md)
$2^kF(ra)=3^sra+C$ then rules out $r\mid F(ra)$.

| Class of $a$ | $r$ | Class of $ra$ | Word | $C$ |
|---|---:|---|---|---:|
| $3\bmod4$ | 23 | $1\bmod4$ | 10 | 1 |
| $1\bmod16$ | 83 | $3\bmod16$ | 1100 | 5 |
| $5\bmod16$ | 23 | $3\bmod16$ | 1100 | 5 |
| $13\bmod16$ | 431 | $3\bmod16$ | 1100 | 5 |
| $9\bmod32$ | 83 | $11\bmod32$ | 11010 | 23 |
| $25\bmod32$ | 431 | $23\bmod32$ | 11100 | 19 |

This covers all odd inputs and does not require equal counts
or even the existence of the other two drops. It works unchanged
for any primes in the corresponding three classes $23,19,15$
modulo 32. The [prefix theorem](Drop-factor-prefix.md) guarantees
arbitrarily long simultaneous survival for each pair of those
classes separately. For the actual three primes we have the
stronger endpoint matches of §1.

This gives a limit on transferring the [stride graph theorem](Drop-stride-chains.md)
to actual inputs. Pairwise compatibility suffices for primitive
stride hits. Pairwise compatibility of proportional first drops
does **not** imply a simultaneous cofactor. The obstruction
arises one link earlier than the primitive-stride obstruction
involving 3001. It does not force an arbitrary cycle to contain
these three starts with the same cofactor.

## 3. Verifying minimality by integer arithmetic

**Separate clocks.** For each row use the displayed odd count as
budget $S$ and respectively $L=75,75,480$. For every
$1\le i\le S$ the checker compares $3^i$ with both adjacent powers
of two. It finds $L|3^i-2^j|>\max(3^i,2^j)$, so any nonzero log
difference with odd-count difference at most $S$ exceeds $1/L$
in absolute value. By the [log correction proof](Drop-factor-bound.md),
if $pa>SL/3$ then counts must match and no proper prefix
can have slope below one. For the remaining odd $a$ through
$22,9,688$ respectively we test directly until the first drop
or odd input $S+1$. None work within budget. Since a drop with
$s$ odd steps requires $k>s\log_2 3$, the least $s$ found this
way also certifies the claimed minimum of the larger $h$.

**Matching both offsets a bit at a time.** With $s$ fixed,
the $i$th one, numbered from zero, must be placed at some
$e_i\le d_i=\lfloor i\log_2 3\rfloor$. It contributes
$2^{e_i}3^{s-1-i}$ to its offset. The two offsets must be
$pc,qc$. Suppose the first $j$ bits contributed partial offsets
$x,y$ and used $i,l$ ones. Require
$$
                qx-py\equiv0\bmod 2^j.
$$
If the next bits are $u,v$, then
$v\equiv u+(qx-py)/2^j\bmod2$ since all weights without their
powers of two are odd. Try both $u$. Reject exhausted one counts
or any zero skipping the last legal position of the next one.

For the first word every completion has offset in
$$
 \left[x+2^j(3^{s-i}-2^{s-i}),\
       x+\sum_{t=i}^{s-1} 3^{s-1-t}2^{d_t}\right].
$$
The lower end packs the remaining ones immediately, the upper
end delays them as far as possible. Use the analogous interval
for the other word. Prune only when the first interval scaled
by $q$ and the second scaled by $p$ are disjoint. Once both
words use all their ones, intersecting intervals imply exact
equality. Pad with zeros to length $k$. This search has no node
or time cutoff. It exhausts every smaller count and stops at a
witness at the first successful count.

## 4. Is 23 isolated?

For all primes $5\le p\le113$ the test finds a match with
$P(p)$ **exactly when** $p=P(p)\bmod4$. Necessity holds for all
such primes because otherwise one start is $1\bmod4$ and loses
its factor in three operations. The sufficiency test here is finite.
The table gives the minimum larger ordinary length. The checker
uses $L=480$ throughout this additional table.

| $p$ | $P(p)$ | $h$ | $p$ | $P(p)$ | $h$ |
|---:|---:|---:|---:|---:|---:|
| 11 | 31 | 60 | 53 | 241 | 78 |
| 13 | 41 | 65 | 67 | 331 | 70 |
| 19 | 67 | 57 | 83 | 431 | 83 |
| 23 | 83 | 55 | 89 | 461 | 91 |
| 29 | 109 | 52 | 97 | 509 | 138 |
| 31 | 127 | 73 | 103 | 563 | 83 |
| 37 | 157 | 65 | 107 | 587 | 83 |
| 43 | 191 | 88 | 113 | 617 | 86 |
| 47 | 211 | 109 | | | |

**Open target.** For arbitrary distinct primes above three
congruent modulo four, can the equal-count checkpoints of
[the prefix construction](Drop-factor-prefix.md) be steered
back to zero scaled offset difference at the first crossing?
In the search above, a checkpoint after $j$ bits with common
odd count $t$ has integer discrepancy
$(q C_1-p C_2)/2^j$ using the two **prefix** offsets.
A following block with $v$ ones, $u$ bits and offsets $B_1,B_2$
takes that discrepancy $E$ to
$(3^v E+qB_1-pB_2)/2^u$. Equality of the counts alone leaves
this integer free to be nonzero. A general return argument
must control it simultaneously with both slope inequalities.
