# When the last small candidate disappears

[Exact enumeration](../experiments/drop_pruned_lifts.py) ·
[Two-sided congruences](Drop-spine-crt.md) ·
[Bounds on the missing part](Drop-middle-interval.md)

Consider a nontrivial positive integer cycle of the shortened
Collatz map. Let $m$ be its minimum and $s$ its least number
of odd visits. Make two assumptions.

1. At a common strict first-drop landing of odd starts, no two
   incoming distances share the factor two or share the factor three.
2. No odd-to-odd halving count exceeds four.

Use the [ordered tree of complex blocks](Drop-spine-crt.md#1-three-finite-exclusions)
with $O=11$, $A=110$, $S=1$, $H=1000$. A complex block has
outer bits $O,H$ and one $S$ in last or next-to-last position
among its children. Its remaining children are simple $A$ or
complex blocks. Start at the minimum. Suppose each of the first
$J$ complex nodes down from the root has exactly one complex
child. Write $p$ for the number of simple children before that
child. In each row the restriction on order applies to these
first $J$ nodes only.

| Order | $J$ | $m$ exceeds | $s$ exceeds | $s$ exceeds if the entire tree is a line |
|---|---:|---:|---:|---:|
| Any permitted | 9 | $2^{120}$ | $2^{66}$ | $2^{120}$ |
| $S$ last | 12 | $2^{178}$ | $2^{99}$ | $2^{176}$ |
| $S$ last and $p\in\{1,2\}$ | 24 | $2^{380}$ | $2^{225}$ | $2^{378}$ |

In the first two numerical bounds on $m,s$ the interior may
branch arbitrarily. In the final column the interior may still
use any allowed order. A line ending before the indicated
depth is impossible even if it has unrestricted order, by the
forced-count argument below. In particular, **at $s\le2^{66}$
the two assumptions force a branch among the first nine levels**.

## 1. Pruning whole sets of outer orders

The [forced-count proof](Drop-spine-crt.md#2-why-the-outer-counts-are-forced)
extends to 24 levels. The function named parameters in the
[earlier checker](../experiments/drop_spine_crt.py) certifies
$j-\lfloor j/g\rfloor g>12/4096$ through $j=24$, where
$g=\log_2(9/8)$. This is the only place its previous depth
cutoff entered. Thus the numbers of simple children are
$$
           b_j=\lfloor j/g\rfloor-\lfloor (j-1)/g\rfloor-2.
$$

For each exposed order let $m\equiv r\bmod M$, $0\le r<M$,
be the simultaneous residue from the two ends. The first
$O,H$ alone give $r\equiv3\bmod4$, so $r>0$.
Every next layer, including the opening and closing markers
of its child, updates this residue by the [two simultaneous
congruences](Drop-spine-crt.md#3-the-two-residue-constraints)
$$
            r'=r+Mj_0,\qquad M'=MD,\qquad 0\le j_0<D .
$$
Here $D$ is the product of two to the added left length and
three to the added right odd count. For cap $R$ we discard
the entire subtree as soon as $j_0>\lfloor(R-r)/M\rfloor$.
All its extensions have least representatives at least $r'$.
In particular pruning never assumes the original class had
only one possible integer. The one residue representing a
whole class suffices.

The checker counts surviving **orders** with multiplicity.
It computes every allowed lift of every surviving predecessor.
Different orders can give the same prospective minimum.

| Cap $R$ | Orders before any tests at depth $J$ | Survive $J-2$ | Survive $J-1$ | Survive $J$ |
|---|---:|---:|---:|---:|
| $2^{120}$ | 640,000,000 | 1,595,655 | 88 | 0 |
| $2^{178}$ | 156,250,000 | 6,250,000 | 8,644 | 0 |
| $2^{380}$ | 16,777,216 | 1,950,380 | 8 | 0 |

These are exhaustive exclusions of minima up to the three
caps within their stated classes. They do not give a bound on
the time for a class to disappear above the tested caps.

## 2. Converting each cap to a period bound

Put $K=5-4(8/9)^5$, $s=2q$, $N=3q+n$, with $N$ the total bit
length and $n$ the number of complex nodes. Set $\rho=9/4$
in the first two rows and $\rho=81/32$ in the last, since
at least one $A$ then follows the opening before descent.
The inner complex block begins at or above $\rho^Jm$.

The log correction on the exposed levels is less than $K/m$
in natural logarithms. Indeed the [bare-block estimate](Drop-middle-interval.md#2-uniform-bounds-for-the-unknown-part)
gives a contribution at most $(5K/9)/v$ per node of start $v$,
also when its inner child branches, and the inverse starts
decrease at least geometrically with ratio $4/9$. Every odd
input inside the remaining block is at least $\rho^Jm$. Thus
$$
 0<(n-qg)\ln2=\sum_{x\text{ odd}}\ln(1+1/(3x))
       <\frac{K+2q\eta/3}{R},
 \qquad
 \eta=\begin{cases}
     \rho^{-J} &\text{arbitrary interior},\\
     0 &\text{entire line}.
 \end{cases}
$$
For the second case sum the geometric estimate through the
last level instead.

For arbitrary branching we can also apply the
[branching-weight bound](Drop-branch-weight.md) to the remaining
block from $u$ to $v$. We have $v<(9u+5)/8<(8/7)u$
because $u\ge m>4096$. The same bare-block estimate gives
an upper bound on its natural log correction of
$$
 (5K/9)W/u < (5K/9)170(8/7)^{0.433}u^{-0.567}
                 <281 u^{-0.567}.
$$
Writing $w=\lfloor\log_2(R\rho^J)\rfloor$, another valid
upper bound on $(n-qg)\ln2$ is therefore
$$
             T=K/R+281\cdot 2^{-\lfloor567w/1000\rfloor}.
$$
This bound uses no information about the number of remaining
nodes or the branching degree. It improves the second and third
rows of the arbitrary-interior period column.

Find enclosing neighbors $a/b<g<c/d$ with $bc-ad=1$ and
$$
        (c-dg)R\ln2>K+2(b+d)\eta/3 .
$$
Every $0<q<b+d$ and integer $n>qg$ gives
$n-qg\ge c-dg$ by the [determinant argument](Drop-spine-crt.md#4-from-a-minimum-to-a-period).
This contradicts the preceding bound. The checker searches by
mediants, verifies the inequalities using rational intervals,
and prints $2(b+d)$ for each case. For arbitrary interiors it
also checks neighbors with $(c-dg)\ln2>T$ by using $K/T$ in
place of $R$ and setting $\eta=0$, retaining the stronger result. Rounding down yields the
bounds in the table. The whole argument is conditional on
the indicated initial chain and the two assumptions.

Run from the project root with

~~~bash
python3 experiments/drop_pruned_lifts.py
~~~
