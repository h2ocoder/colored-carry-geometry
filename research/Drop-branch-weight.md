# A power bound on the weight of a branching middle

[Exact checks](../experiments/drop_branch_weight.py) ·
[The middle interval](Drop-middle-interval.md) ·
[The ordered tree](Drop-overlap-avoidance.md)

Use the [tree hypotheses](Drop-middle-interval.md#2-uniform-bounds-for-the-unknown-part)
on a positive integer Collatz cycle of least odd period $s$
and minimum $m\ge64$. No two odd first drops to one occurrence
have both distances even or both distances divisible by three.
Every odd-to-odd step uses at most four halvings. Put
$z=3^s/2^N<1$, where $N$ counts all halvings.

**Theorem.** Take any whole complex block ending at $v$ and
assign depth zero to that block. With no bound on the number
of children of any node,
$$
 \boxed{\quad W=\sum_{\text{complex descendants including the block}}
               (4/9)^{\rm depth}<170\,v^{0.433}.\quad}          \tag{1}
$$
For the whole cycle $v=m$. In this case
$$
 \boxed{\quad
 m^{0.567}<\frac{264}{1-z},\qquad
 W<170\left(\frac{264}{1-z}\right)^{433/567}.
 \quad}                                                        \tag{2}
$$
The second bound applies to the whole tree, with depths measured
from its own root. It does not bound every subtree with its
depths reset at zero.

The key integer fact is that two different starts below $Y$
cannot agree in their first $\lceil\log_2 Y\rceil$ shortened
bits. We will show that there are fewer than $25Y^{0.433}$
possible **complex starts** at or below $Y$ in one period,
even when the rest of the orbit is arbitrarily high.

## 1. Whole words and prefixes

Use 1 for $(3x+1)/2$ at odd inputs and 0 for $x/2$ at even
inputs. A simple block is $110$. A complex block opens with
$11$, has a list of ordinary children with one extra single
1, and closes with $H=1000$. Here ordinary means simple or
complex. By the [boundary argument](Drop-overlap-avoidance.md#4-adding-the-condition-at-three),
the single 1 is last or next to last among the children.
There are at least four ordinary children by the
[child ratio bound](Drop-escape-packing.md#3-further-compression-when-avoiding-three-as-well).
Allow all lists obeying just these restrictions.

For a set of words use a series whose coefficient of $X^n$
counts its words of length $n$. Write $\preceq$ for coefficientwise
inequality. Concatenation allows multiplication as an upper bound,
since different decompositions could spell the same word. Let
$F$ count whole ordinary words. Then
$$
 F\preceq X^3+\frac{2X^7 F^4}{1-F},\qquad
 t=0.741,\quad f_*=0.4201,\qquad F(t)\le f_* .
$$
Indeed the right side at $X=t,F=f_*$ is below $f_*$. Begin
with no words and induct on the allowed tree depth before
taking the increasing limit.

Let $P$ count all proper prefixes of ordinary words, including
the empty word. Set $J=1+X+X^2+X^3$, for proper prefixes of $H$.
We claim
$$
 P\preceq 1+X+
  \underbrace{\frac{X^2(1+XF^3)}{1-F}}_{D(X)}P
   +\underbrace{\frac{2X^3 F^4}{1-F}J}_{V(X)} .                 \tag{3}
$$

* After the opening $11$, a cut inside an ordinary child has
  any number of complete ordinary children before it. If the
  single 1 has already occurred, at least three whole ordinary
  children preceded it. These are the two terms in $D$.
* A cut just before the single 1 is covered as a cut before
  another hypothetical ordinary child, using the empty prefix.
  This also covers the prefix $11$ of a simple block.
* A cut in $H$ gives the last term. The two placements of the
  single 1 have the same length.

The numerical checks give $D(t)<1$ and $V(t)<0.118$.
It is useful to bound the coefficients separately. Write
$p_n=t^n[X^n]P$ and $v_n=t^n[X^n]V$. We have $p_0=1$, $p_1=t$.
For $n\ge2$, the coefficients of $D$ involve at least two bits,
so (3) gives
$$
 p_n\le D(t)\max_{i<n}p_i+v_n,\qquad
 \sup_n p_n\le1+\sum_{n\ge2}v_n<1.118 .                         \tag{4}
$$
Thus the cost of cutting deeper into a word is controlled
uniformly even when $D(t)$ is close to one.

## 2. Reading past the last bit of a node

After a complex block finishes, what remains of its parent
is one of the following, where $j\ge0$ and each $F$ denotes
an arbitrary ordinary word,
$$
                       H,\qquad F^j\,1H,\qquad F^j\,1FH .
$$
The first case occurs if the single 1 came just before the
completed child. Let $R$ count these remainders, and $Q$
their proper prefixes. Directly,
$$
 \begin{aligned}
 R&\preceq X^4+X^5(1+F)/(1-F),\\
 Q&\preceq (1+X)P/(1-F)
             +\big(1+X(1+F)/(1-F)\big)J .
 \end{aligned}                                                 \tag{5}
$$
Indeed a cut before the closing $H$ either lies in the list of
ordinary children, lies in the final child after the single 1,
or begins the single 1. The last possibility uses an empty
child prefix. The second term handles cuts in $H$.

Write $\|A\|_t=\sup_n t^n[X^n]A$ for a nonnegative series.
Then $\|A B\|_t\le A(t)\|B\|_t$ by convolution and
$\|J\|_t=1$. From (4)–(5),
$$
 R(t)\le r_*=t^4+t^5\frac{1+f_*}{1-f_*}<1,\qquad
 \|Q\|_t\le q_*=\frac{(1+t)1.118}{1-f_*}+1+t\frac{1+f_*}{1-f_*}.
$$

Let $U$ count all distinct finite prefixes read forward from complex
starts over all such cycles, continuing around each cycle as needed. We have
$$
 U\preceq P+\frac{FQ}{1-R},\qquad
 \|U\|_t\le1.118+\frac{f_*q_*}{1-r_*}<25t .                    \tag{6}
$$
In fact the cut either stays inside the starting node, or
finishes that node and any number of its ancestor remainders.
Even after reaching the end of the root, any finite continuation
consists of whole root copies and possibly part of another copy.
This is a proper prefix of an allowed $F^j\,1H$ by choosing
$j$ sufficiently large. Hence $Q$ covers that case as well.

For $Y\ge1$ choose $n=\lceil\log_2 Y\rceil$. Subtracting the
affine equations on any common $n$ bits shows that the starting
difference is divisible by $2^n$, since the numerator slope is
odd. Different occurrences in a least period have different
values. Consequently the number of complex starts at or below
$Y$ is at most
$$
        [X^n]U<25t^{1-n}\le25Y^{0.433},
$$
using $t^{-1}<2^{0.433}$. No independence of the bits or
uniformity of their distribution is required.

## 3. Weight and the known counts

If a complex node ends at $y$, its final odd input is
$(16y-1)/3$. Since all child boundaries increase, every
complex child ends below $(16/3)y$. Its start is no larger
than its end. Thus all complex starts at depths at most $j$
inside the specified block are at most $(16/3)^jv$.
Writing $C_j$ for this cumulative count and $q=4/9$ gives
$$
 W=(1-q)\sum_{j\ge0}q^j C_j
 <\frac{25(1-q)v^{0.433}}{1-q(16/3)^{0.433}}
 <170v^{0.433}.
$$

At the root the normalized offset $B$ of the whole period
satisfies $zB=m(1-z)$. The
[middle estimate](Drop-middle-interval.md#2-uniform-bounds-for-the-unknown-part)
gives $zB<K_0W$ with $K_0<1.55$. Combining these facts with
(1) proves (2). For example if
$\delta=N-s\log_2 3\le1$ and $\delta\ge c/s$ for a known
$c>0$, then $1-z\ge\delta/2$ and
$$
                   W<170(528s/c)^{433/567}.
$$
This gives a sublinear power of $s$ wherever that discrepancy
bound holds. No such uniform $c$ is assumed for arbitrary $s$.

### Using the actual starts

The per-node proof of the
[middle estimate](Drop-middle-interval.md#2-uniform-bounds-for-the-unknown-part)
gives a further improvement for the normalized offset. Each
complex node with start $w$ contributes at most $K_0/w$ to the
natural log of the correction product. For a middle beginning
at $u$, all its node starts are at least $u$. Thus
$$
 zB\le K_0 u\sum_w\frac1w
 \le K_0 u\int_u^\infty\frac{25t^{0.433}}{t^2}\,dt
 <69u^{0.433}.
$$
The integral sums $1/w=\int_w^\infty t^{-2}\,dt$ and uses
the count in §2. In particular the constant 264 in (2)
may be reduced to **69**.

**Number of cycles at fixed counts.** Different cycles have
disjoint sets of starts because forward iteration is deterministic.
Consider their union at these counts, counting each cycle up
to cyclic rotation. Put $X=K_0/(1-z)$. The whole-period log
correction on each cycle is $\ln(1/z)>1-z$. Therefore each
cycle contributes at least one to
$\sum_w\min(1,X/w)$ over all complex starts. Indeed the sum
without capping is greater than one on each cycle and capping
preserves a lower bound of one. By the uniform count of §2
the number of such cycles is at most
$$
 \sum_w\min(1,X/w)
 \le X\int_X^\infty\frac{25t^{0.433}}{t^2}\,dt
 =\frac{25X^{0.433}}{0.567}
 <54(1-z)^{-0.433}.
$$

For an unread middle, the suffix $R(x)=b x+f$ of the interval
problem is known. Its input $v$ satisfies $m=bv+f$, so (2)
gives the count-and-suffix bound
$$
 W<170\,b^{-0.433}
            \left(\frac{264}{1-z}\right)^{433/567}.
$$
One can take the smaller of this estimate and the number of
complex nodes in the middle, which is fixed by its counts.
The resulting interval restricts possible integer minima.
It does not eliminate every lattice point or establish that a
return exists.

Run the certificate with Python 3.10 or later.

~~~bash
python3 experiments/drop_branch_weight.py
~~~
