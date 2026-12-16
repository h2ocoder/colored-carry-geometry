# Universal synchronization before the first drop

16 December 2026 · [Finite certificate](../experiments/drop_factor_prefix.py)

For any two odd positive factors $p,q$, including $p,P(p)$ or
$p^2,P(p)$, the following are equivalent.

* $p\equiv q\bmod4$.
* For arbitrarily large $N$, some odd multiplier $a$ makes both
  $pa$ and $qa$ stay strictly above their respective starting values
  throughout steps 1 through $N$ of shortened Collatz.

Moreover one can keep the two **cumulative odd counts equal** at
checkpoints, the first within 17 bits and subsequent ones at most
12 bits apart. Each finite construction works for an entire odd
residue class of $a$ modulo a power of two, so even a prime multiplier
with any prescribed prime index residue is available by the
[index congruence theorem](Prime-index-meetings.md). The starts
can follow different words. Neither simultaneous first landings nor
a single positive integer surviving forever is asserted.

**Necessity.** Otherwise one start is $1\bmod4$ and drops at
step two unless equal to 1, in which case step two already
returns to 1.

**Sufficiency.** Put $r=q/p$ modulo powers of two. At the start,
the input residues are $x,rx$, where any odd $x$ can be chosen by
varying $a$. At any checkpoint after $k$ bits with common odd count
$s$, the multiplier is fixed modulo $2^k$. Increasing it by $2^k t$
adds $3^s p t$ and $3^s q t$ at the two endpoints. Thus modulo
$2^L$ we may freely choose the first input $x$ to the next block,
and the second is $rx+c$ for a fixed residue $c$. Each choice
fixes the multiplier modulo $2^{k+L}$.

For a length $L$ let $A_L$ be the residues with every nonempty
prefix slope above one and final odd count the least $j$ with
$3^j>4\cdot2^L$. Let $B_L$ instead require every prefix slope
at least $1/4$ and the least $j$ with $3^j>2^L$. The slope
after $i$ bits containing $t$ ones is $3^t/2^i$. Two finite facts
suffice.

1. For every $r\equiv1\bmod4$ there is an $L$ in the first row
   below and $x,rx\in A_L$.
2. For every odd $r$ and arbitrary $c$ there is an $L$ in the
   second row and $x,rx+c\in B_L$.

| Stage | Lengths tested | Sizes of the allowed sets | Uncovered residues or pairs after each test |
|---|---|---|---|
| Initial | 7, 9, 12, 15, 17 | 5, 18, 88, 485, 1691 | 17, 8, 14, 12, 0 |
| Continuation | 9, 11, 12 | 80, 279, 440 | 19, 3, 0 |

The checker traces every residue to build each set. It lifts
every still uncovered case to the new modulus and tries every
allowed $x$ there. Earlier successes persist on all lifts.

The first block gives both cumulative slopes above four.
Each subsequent block keeps every cumulative prefix slope above
one and both final slopes above four again. Positive offsets then
give the strict inequalities on actual integer paths. Repeating
to the requested horizon proves the result.
