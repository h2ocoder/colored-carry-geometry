# Decoding a missing middle from its affine offset

[Exact checker](../experiments/drop_offset_support.py) ·
[The lattice of possible offsets](Drop-middle-interval.md) ·
[The nested blocks](Drop-spine-spacing.md)

For a fixed exterior, a proposed integer minimum determines one
real number, the normalized offset $B$ of the missing middle.
In the two-choice family that number determines **every placement
of every inner block**, or rejects the proposed value. The test
uses only one path through the choices. There is a gap between
the two allowed ranges at every step.

This depends on the allowed placements. With all standard
placements the extreme offsets are still easy to find, but in
the infinite limit the whole interval between them is filled.
The distinction concerns the real offsets before testing further
conditions for integer closure.

## 1. A coordinate in which a placement only rescales the tail

Use shortened bits $O=11$, $A=110$, $Z=11000$. At each nonterminal
level the block is
$$
                   O\,A^p\,I\,A^{b-p}\,Z.
$$
Here $I$ is the next block and $b$ is the number of simple
children. At the last level use $O A^b Z$. These are the orders
with the one-step child last. Fix the list of counts $b$, from
outside to inside. The slope $\lambda$ at every level is then
known, since adjoining the level multiplies the inner slope by
$$
             G_b=\frac{81}{128}(9/8)^b .
$$
Write the map at any level as $v\mapsto\lambda(v+B)$.
In coordinates $v+5$ the map is $w\mapsto\lambda(w+C)$, where
$$
                     C=B-5+5/\lambda .
$$
In these coordinates $O,A,Z$ respectively act by
$(9/4)w-5$, $(9/8)w$, $(9/32)w+15/4$. Thus the exact recursion is
$$
 \boxed{C=a+t_p C_{\rm inner},\qquad
  a=\frac{15}{4\lambda}-\frac{20}{9},\qquad
  t_p=\frac49(8/9)^p.}                                      \tag{1}
$$
The terminal value is $a$.

Use the bounds $10/9\le a\le2$ throughout. They follow whenever
$9/10\le\lambda\le9/8$. In the
[single-line tree](Drop-spine-crt.md#2-why-the-outer-counts-are-forced)
these bounds hold if the full return slope $z=3^s/2^N$ is at
least $9/10$. Indeed the actual gain on a complete block is at
least one, and its correction factor is at most $1/z$. In the
other direction its actual gain is less than
$(9/8)(1+5/(9v))$ at input $v$. The opening alone supplies the
factor $1+5/(9v)$, giving the upper bound on its slope.

## 2. Two choices give separated intervals

At each nonterminal level allow $p=1,2$. Put
$r=t_1=32/81$ and $t=t_2=256/729$. The exact lower and upper
limits of $C$ for the remaining levels are obtained by taking
all twos and all ones respectively, since every translation is
positive. If the translations in a suffix are $a_0,a_1,\ldots$
starting at its outermost node, these endpoints are
$$
       C_-=\sum_j t^j a_j,\qquad C_+=\sum_j r^j a_j.
$$
Their difference is bounded by
$2(r/(1-r)-t/(1-t))<0.224$. Consequently the lattice for $zB$
in [the middle-interval test](Drop-middle-interval.md#1-a-placement-independent-spacing-formula)
has at most one candidate in the allowed interval as soon as
its spacing $3^E(1-z)$ is at least $0.224z$.

**Gap.** If this suffix is the child, its parent's two intervals
are $a+t[C_-,C_+]$ and $a+r[C_-,C_+]$. Their separation is
$$
 \begin{aligned}
   r C_- - t C_+
    &=\sum_{j\ge0}(r t^j-t r^j)a_j\\
    &\ge (r-t)-2\left((r-t)-\frac{r}{1-t}+\frac{t}{1-r}\right)
        >\frac1{80}.                                         \tag{2}
 \end{aligned}
$$
The first coefficient is positive, the second is zero and every
later coefficient is negative. The bound uses $a_0\ge1$, then
$a_j\le2$ and extends the negative terms to infinity. It holds
even when only one level remains in the suffix.

**Exact test.** Compute the hull endpoints from the inside out
using (1). Convert a proposed $B$ to $C$. If it belongs to
neither interval, reject it. Otherwise there is just one possible
$p$. Replace $C$ by $(C-a)/t_p$ and continue. At the terminal
node require exact equality with $a$. This takes a linear number
of rational operations in the number of levels. The bit sizes
of those rationals can grow with the word length. For a rounded
target use an interval enclosing it. An interval of width less
than $t^{k-1}/80$ can meet at most one allowed prefix of $k$
choices, since every earlier common choice multiplies (2) by
at least $t$.

**Infinite support.** For any fixed infinite sequence of
translations in the indicated bounds, (1) defines a compact
set by the convergent series of translated terms. The first $k$
choices cover it by intervals of total length at most
$0.224(r+t)^k$. Its Hausdorff dimension is exactly the solution
$$
                   r^D+t^D=1,\qquad D\simeq0.702714 .
$$
For the upper bound sum the $D$th powers of the lengths in
the same cover. For the lower bound give the two choices
probabilities $r^D,t^D$. Stop each path the first time its
product of ratios is at most $\epsilon$. Each stopped cylinder
has mass at most $\epsilon^D$. Any two are separated by more
than $\epsilon/80$ by (2) at their last common prefix. Thus
an interval of length $\epsilon$ has mass at most
$81\epsilon^D$. Summing this bound over any cover gives the
lower bound. The infinite support is a Cantor set and has
zero length. This claim fixes the translation sequence, with
no union over different count lists.

## 3. Two other choices of alphabet

**Allowing $p=2,3,4$ whenever $p\le b$.** These intervals
still separate if $b\in\{3,4\}$ and the slopes obey the
recursion of §1. Put $c=G_4$. The child translations satisfy
$$
           a_j+20/9\le(a_0+20/9)c^j ,
$$
since $1/\lambda_{j+1}=G_{b_j}/\lambda_j$. To bound the gap
between adjacent $p,p+1$, replace all child lower multipliers by
$t_4$ and upper ones by $t_2$. The resulting coefficients
$t_p t_4^j-t_{p+1}t_2^j$ are negative from $j=1$ onwards.
Set $F(x)=t_p/(1-t_4 x)-t_{p+1}/(1-t_2 x)$. Summing as in (2)
gives the lower bound
$$
       (a_0+20/9)F(c)-(20/9)F(1)
        \ge (10/3)F(c)-(20/9)F(1)>1/600
$$
for $p=2,3$, with $F(c)>0$. The same decoder applies.

**Allowing all $0\le p\le b$, with $b\ge3$.** The infinite
support is now an interval. Let $u=8/9$. In any suffix of
at least five levels the upper endpoint uses $t_0$ and the
lower endpoint uses multipliers at most $t_3$. Hence
$$
 uC_+-C_-\ge 2(u-1)+
      \sum_{j=1}^{4}(u t_0^j-t_3^j)>0.011 .
$$
All omitted coefficients are positive. Since $t_{p+1}=u t_p$,
every pair of adjacent intervals overlaps. Starting anywhere
in the infinite hull, repeatedly choose an interval containing
the target and invert (1). The residual stays bounded and its
multiplier tends to zero, proving attainment. For a finite word
of $l\ge5$ levels the same procedure works through $l-5$ choices.
The remaining hull has width below $2/(1-t_0)=18/5$. Thus every
point of the finite hull is within $(18/5)t_0^{l-5}$ of an actual
offset. The finite set itself need not be an interval.

## 4. Five candidate minima ruled out by real offsets alone

At $(s,N)=(14936,23673)$ take the five one-level candidates in
the [earlier example](Drop-middle-interval.md#3-what-this-forces).
Allow all eight orders on that exposed level, including the
one-step child next to last. Require the standard order of §1
in the hidden middle, allowing every simple-child placement there.
The middle slope is $\lambda=z/G_3$. Convert the lattice target
for each proposed minimum to $C$ using §1. The checker proves
that every one is below $1.531$.

Yet the next two levels have four simple children apiece by
[the forced counts](Drop-spine-crt.md#2-why-the-outer-counts-are-forced).
The remaining nonempty tail has $C\ge10/9$, so (1) gives
$$
 C\ge
 \left(\frac{15}{4\lambda}-\frac{20}{9}\right)
 +t_4\left(\frac{15G_4}{4\lambda}-\frac{20}{9}
                       +t_4\frac{10}{9}\right)>1.576 .
$$
All five therefore fail without taking a further congruence.
This is a test on an already studied period pair, with the stated
restriction on the hidden order. It does not exclude all cycles.

The [checker](../experiments/drop_offset_support.py) also performs
exact decoding of all 128 binary and 1,458 restricted three-choice
words at eight levels. Run it with Python 3.10 or later and
assertions enabled.
