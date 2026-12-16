# Reading the minimum from both ends of a large excursion

[Exact checker](../experiments/drop_spine_crt.py) ·
[The first-drop tree](Drop-overlap-avoidance.md) ·
[Rational cycles passing the spacing tests](Drop-spine-spacing.md)

A high excursion can evade a search for matching binary strings.
An integer cycle has an extra requirement. The path out of the
minimum gives a residue of that minimum modulo a power of two.
The path returning to it gives a residue modulo a power of three.
Nesting links the two paths. A small number of choices therefore
specifies many digits of **the same integer**.

## 1. Three finite exclusions

Suppose a nontrivial positive integer Collatz cycle avoids both
of the following at every shared first-drop landing of odd starts.

* Two incoming distances divisible by two.
* Two incoming distances divisible by three.

Suppose also that each odd-to-odd count of halvings is at most
four. Write $m$ for the minimum and $s$ for the least odd period.
The [tree theorem, §§1, 2 and 4](Drop-overlap-avoidance.md)
then gives an ordered tree of complex blocks. In shortened parity
bits put
$$
         O=11,\qquad A=110,\qquad S=1,\qquad H=1000.
$$
A complex block starts with $O$, ends with $H$, and in between
has simple children $A$, complex children, and one $S$ in last
or next-to-last place. Each $S$ denotes an entire one-step child.
Only complex children continue the tree.

Say the first $J$ levels have one complex child each, starting
at the root and proceeding down that unique line. At level $j$
let $b_j$ count the simple children and $p_j$ those before
the complex child. The conditions in the table apply only to
the levels specified. All lower branches are allowed in the
first two numerical columns.

| First $J$ levels | Minimum $m$ exceeds | Odd period $s$ exceeds | $s$ exceeds if the whole tree is a line |
|---|---:|---:|---:|
| $J=7$, any allowed order | $2^{96}$ | $2^{49}$ | $2^{94}$ |
| $J=10$, $S$ always last | $2^{149}$ | $2^{74}$ | $2^{145}$ |
| $J=21$, $S$ last and $p_j\in\{1,2\}$ | $2^{340}$ | $2^{171}$ | $2^{335}$ |

Here a whole line ends in a complex block with no complex child.
The last column also applies to any such line with the indicated
ordering rules at every nonterminal level. A line too short to
contain the required levels is impossible by §2.

For example, below the first period threshold a cycle satisfying
the two avoidance conditions and the exponent cap must **branch**
in its first seven levels. In particular an integer realization
of the [binary-choice construction](Drop-spine-spacing.md#2-an-infinite-family-with-a-single-line-of-nested-blocks)
would require more than $2^{335}$ odd visits. None of these
bounds excludes unbounded periods.

## 2. Why the outer counts are forced

All logarithms in the estimates are binary unless denoted by
$\ln$. Write $\alpha=\log_2 3$, $g=2\alpha-3=\log_2(9/8)$
and $q=s/2$. With $n$ complex nodes and $l$ simple children in
the whole tree,
$$
 q=2n+l,\quad N=3q+n,\quad
 \delta=N-s\alpha=n-qg
       =\sum_{x\text{ odd}}\log_2(1+1/(3x))>0 .
$$
The minimum exceeds 4096 by directly verifying a strict drop
from each odd integer from 3 to 4095. A nontrivial cycle cannot
contain 1 and its minimum cannot be even.

A complex block beginning at $u$ and ending at $y$ satisfies
$$
 u\le y<\frac{9u+5}{8},\qquad
 \log_2(y/u)<g+\log_2(1+5/(9u)).
$$
This uses $2y<T^2(u)$ from the tree theorem. The last logarithm
is exactly the correction from the opening $O$ and is less than
$1/u$. Every child increases. The log slope of $O,S,H$ together
is $2g-1$ and each $A$ contributes $g$. Cancel the opening
correction from the two sides of the upper bound, discard the
other positive corrections and the positive gains of complex
children, and obtain
$$
                 2g-1+b_jg<g,\qquad b_j\le4 .
$$
This bound holds even at a branching node.

Peel off the first $j$ levels, leaving one inner complex block.
The starts grow by at least $9/4$ per depth. Each removed
level owns at most $4+2b_i\le12$ odd inputs outside its
remaining complex child, all at least its start. The total
correction $\epsilon$ of the peeled part satisfies
$$
 0<\epsilon<\frac{12}{3m\ln 2}
                  \sum_{i\ge0}(4/9)^i<11/m .
$$
If the entire tree is a line the same estimate gives
$\delta<11/m$, including the last level.
Write $Q_j=2j+\sum_{i=1}^j b_i$. The return equation gives
$$
 j-Q_jg=\epsilon+\log_2(y_{\rm inner}/u_{\rm inner}),
 \qquad 0<j-Q_jg<g+12/m .
$$
For $1\le j\le21$ the checker certifies
$j-\lfloor j/g\rfloor g>12/4096$. Consequently
$$
            Q_j=\lfloor j/g\rfloor,\qquad
            b_j=\lfloor j/g\rfloor-\lfloor (j-1)/g\rfloor-2.    \tag{1}
$$
If the entire line stops at $j\le21$ levels, the inner gain is
zero and $j-Q_jg=\delta<11/m$, contradicting the same certificate.
The first 21 simple counts in order from the outside are all four
except at levels 1, 9 and 18, where they are three.

## 3. The two residue constraints

Use the affine data $(a,b,c)$ for a bit string whose action is
$x\mapsto (bx+c)/a$, where $a$ is two to the bit length and $b$
is three to the number of ones. Start with the empty prefix and
suffix and the possible minima $m=r+Mj$ with $r=0,M=1$.
After reading part of each end let $u,y$ be the resulting left
and right boundaries for $m=r$. If the minimum changes by $Mj$,
the boundaries change to
$$
                      u+Bj,\qquad y+Aj ,
$$
where $B$ is three to the number of ones already read on both
sides and $A$ is two to the total bits read. Indeed $M$ is the
product of two to the prefix length and three to the suffix
odd count. Apply the prefix forward and the suffix backward
to obtain the two changes.

Read an additional left piece with data $(L,F,C)$ and an
additional right piece with data $(H',T,D)$, both written in
forward order. The next two boundaries must be integers, so
$$
          F(u+Bj)+C\equiv0\pmod L,\qquad
          H'(y+Aj)-D\equiv0\pmod T .                             \tag{2}
$$
Each coefficient of $j$ is invertible for its own congruence.
The powers $L$ of two and $T$ of three are coprime, so there is
a unique $0\le j_0<LT$. Replace $(r,M)$ by
$(r+Mj_0,MLT)$ and divide the two expressions by $L,T$
respectively to update the boundaries. This gives a necessary
residue class. No sufficiency for cycle closure is assumed.

First read $O$ on the left and $H$ on the right. This already
ensures $r\equiv3\bmod4$, so the least nonnegative representative
is positive. For each next layer write $b=b_j$, $p=p_j$. The
two added pieces end at the next opening and begin at the next
closing, respectively.

| Order at this level | Additional left | Additional right | Choices |
|---|---|---|---:|
| $S$ last | $A^pO$ | $H A^{b-p} S$ | $0\le p\le b$ |
| $S$ before a final simple child | $A^pO$ | $H A^{b-p-1} S A$ | $0\le p<b$ |
| $S$ before the complex child, which is last | $A^b S O$ | $H$ | one |

The table is exhaustive. Restrict to the first row for the last
two cases of §1. In that row the factor $LT$ at a level is
$2^{3p+2}3^{2(b-p)+2}$. The same number of simple children
controls both prime powers, even when their placement varies.

The checker takes the least representative over every path,
with 8,000,000, 6,250,000 and 2,097,152 paths respectively.
For the first row of §1 this lower bound on $m$ is exactly
$140145249761626379620599279727$. It is a minimum of necessary
residue classes, with no claim that it starts a cycle.
The checker asserts each rounded lower bound and prints the
unrounded integers for all three cases.

## 4. From a minimum to a period

The estimates on the full correction are
$$
       0<n-qg<\frac{2q}{3m\ln2},
       \qquad n-qg<11/m \quad\text{for a whole line}.
$$
For a proven lower bound $m\ge R$ choose neighbors
$a/b<g<c/d$ with $bc-ad=1$. For $q<b+d$ any fraction $n/q>g$
must be at least $c/d$. In fact the integer vector $(n,q)$
has a nonpositive coefficient on $(a,b)$ and a positive integer
coefficient on $(c,d)$ in this lattice basis. Positive coefficients
on both would force $q\ge b+d$. Thus $n-qg\ge c-dg$.
Choose neighbors with
$$
 c-dg>\frac{2(b+d)}{3R\ln2},
 \quad\text{or for a whole line}\quad c-dg>11/R .
$$
Then $s=2q\ge2(b+d)$. The checker finds suitable neighbors by
mediants, verifies these inequalities and the determinant, and
rounds the resulting bounds down to powers of two. All logarithm
intervals use the positive series for
$2\operatorname{arctanh}((x-1)/(x+1))$ with a geometric tail.

Run the exact enumeration from the project root with

~~~bash
python3 experiments/drop_spine_crt.py
~~~
