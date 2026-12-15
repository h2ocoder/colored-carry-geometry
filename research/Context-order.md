# Three-bit contexts lose at most one factor of five

Use a primitive cyclic binary word of length $n$ with $s>0$ ones, $D=2^n-3^s>0$, rotation carries $X_i$, and rational denominator $Q=D/\gcd(D,X_0)$. Assume **some three-bit factor repeats**. This holds automatically for $n>8$. The calculation uses the full carries at starts with the same next three bits. It does not try to reconstruct an orbit from eight pattern counts.

For each such pair $i,j$, let $a,b$ be the length and odd count from $i$ up to $j$ in cyclic order. Define
$$
 H=\gcd(D,\{2^a-3^b\}),\qquad
 L=\operatorname{lcm}_{i,j}\frac{D}{\gcd(D,X_i-X_j)}
$$
over these pairs. The [rotation identity](Rotation-gap.md) gives $L=Q/\gcd(Q,H)$.

**Theorem.** Either $H=1$ or $H=5$. In the second case the word is a cyclic concatenation using both 001 and 00111, and $Q$ does not divide 5. Consequently:

* $L=Q$ except possibly for the loss of one factor of 5.
* $L=1$ if and only if the word gives a positive integer return.
* When $s/n\ge3/5$ recovery is exact, since any mixture of the two exceptional blocks has smaller odd density.

For example, 00100111 has $D=175$, $Q=175$ and $L=35$, so the loss can occur. Its repeated three-bit factors are 001 and 100. This distinction between recovering the exact denominator and deciding whether it equals one is needed.

## From equal contexts to a small directed graph

Write $S_i$ for the number of ones before position $i$. If $H>1$, label the vertex $w_i w_{i+1} w_{i+2}$ by the unit $3^{S_i}2^{-i}$ modulo $H$. This is well defined. Two equal contexts give ratio $3^b/2^a=1$ modulo $H$ by definition, and $3^s/2^n=1$ there as well.

There are eight possible vertices. Follow the observed edges $abc\to bcd$. An edge leaving $abc$ multiplies the label by $3^a/2$ regardless of $d$. The support of this closed walk is strongly connected. If it were a single simple directed circuit, repetition of a vertex would make the whole word a proper power. Thus at least two different simple circuits occur in its support. Every edge is on a simple circuit, by taking a shortest return path. The circuits are connected to one another by chains of vertex intersections, since their union is connected.

Two intersecting simple circuits give a finite arithmetic test. Their individual clocks $2^a-3^b$ must be divisible by $H$. Also, start at one common vertex and take the two directed routes to each other common vertex. If the respective multipliers are $A/B$ and $a/b$, then $H$ divides $Ab-aB$. This uses the same label at both ends and invertibility modulo $H$.

The elementary enumeration in [context_order.py](../experiments/context_order.py) starts at each possible least vertex and branches over the two possible next bits. It closes a path on returning to its root and otherwise visits only larger, previously unused vertices. It finds 19 simple circuits up to cyclic shift. Of 142 intersecting unordered pairs, 13 have a common clock divisor above one. Taking the gcd with all cross-products leaves just one pair.

| First circuit | Second circuit | Surviving gcd |
|---|---|---:|
| 001 | 00111 | 5 |

These strings give the first bits of the vertices in traversal order. By connectedness no additional circuit can occur. The first uses vertices 001, 010, 100 and the second uses 001, 011, 111, 110, 100. They share the edge 100 to 001. Cutting on entry to 001 gives the claimed concatenation. Both blocks occur, since a repetition of just one contradicts the hypotheses. The only possible nonunit $H$ is 5.

## Resolving the exceptional case

Suppose $Q\mid5$. At a block boundary write the rational state as $z/5$ with $z$ a positive integer. The two block maps on the rational states $x$ are
$$
 x\longmapsto (3x+4)/8,\qquad x\longmapsto (27x+76)/32.
$$
These increasing contractions have fixed points $4/5$ and $76/5$. Every cyclic composition containing both maps sends this closed interval strictly inside itself and has a unique fixed point. Thus every boundary satisfies $4<z<76$. Since both blocks start with two zeros, the numerator $z$ is a multiple of four. Write $z=4l$, so $2\le l\le18$.

A block 00111 would have to take $l$ to the integer $(27l+95)/32$. The congruence requires $l=19\bmod32$, outside the interval. This rules out $Q\mid5$ in the exceptional case and finishes the theorem.

The graph check is finite and the period in the theorem is unrestricted subject to the stated hypotheses. The result is a test for a proposed word. It does not show that some difference is nonzero modulo $D$ for every nontrivial word. The algebraic step is [verified in Lean](../lean/ColoredCarry/RotationGap.lean). The graph enumeration and exceptional-case argument here are separate paper and Python checks.

## Reproduction

Place [rotation_gap.py](../experiments/rotation_gap.py) and [context_order.py](../experiments/context_order.py) together and run the latter with Python 3.9 or newer and assertions enabled.
