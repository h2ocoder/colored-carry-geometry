# A three-prime obstruction from the parity cube

21 December 2026 · [The E8 step](E8-parity-cubes.md) · [Four shifts](Four-shifts.md) · [Cycle rank](Cycle-rank-certificate.md)

Consider a positive integer numerator cycle of **least** period $n$,
with $q>0$ odd,
$2x_{t+1}=3^{a_t}x_t+qa_t$ and $a_t=x_t\bmod2$. Put
$s=\sum_{0\le t<n}a_t$ and $B=n/\gcd(n,s)$. Call an order $d\mid n$
active when $\sum_{t=0}^{n-1}x_t\zeta^t\ne0$ for a primitive $d$th
root of unity. All primitive roots of the same order then work.

**Theorem.** For **each triple** of different primes $p_i$
dividing $B$, some active order is a multiple of
$\prod_{i=1}^3 p_i^{v_{p_i}(B)}$.

This is a paper argument. It uses the transition rule on an eight-state
cube, including steps immediately after each boundary. It does not need
a bound on the height of the cycle. The [four-prime argument](Four-shifts.md)
gives a weaker conclusion with a shorter proof. The restriction to the
*reduced* denominator matters in both arguments. A [further analysis](Three-axis-divisibility.md)
needs only one prime from that denominator and lets the other two
come from the period itself. It leads to the [first missing primitive
frequency](Primitive-frequency.md).

The local [Walsh update and complement exclusion](../lean/ColoredCarry/WalshStep.lean), the [extraction of local profiles on a grid](../lean/ColoredCarry/ParityGrid.lean)
and the [signed-power lemma](../lean/ColoredCarry/SignedPowers.lean)
are checked in Lean. In particular `scaled_rigid` permits a different
constant multiplier on each set of powers. The selection of levels,
transitions between blocks and Fourier conclusion below are on paper.

## 1. Three axes and a rigidity lemma

Take pairwise coprime divisors $h_A,h_B,h_C$ of $n$, all at least
two, with at least one odd divisor of size at least five. At most
one has only two levels. Within the proof capital letters $A,B,C$ denote axes.
Write $M=h_A h_B h_C$ and $g=n/M$. At time $t$ work on the grid

$$
 x(i,j,k)=x_{t+i n/h_A+j n/h_B+k n/h_C}
 \qquad ((i,j,k)\in\mathbb Z/h_A\times\mathbb Z/h_B\times\mathbb Z/h_C).
$$

All entries are distinct by the least period and determinism. The offsets
are exactly the multiples of $g$ modulo $n$. After $g$ steps the grid
is translated by a fixed tuple. Assume that for all times and levels

$$
                  \Delta_A\Delta_B\Delta_C x=0,             \tag{1}
$$

where $\Delta$ subtracts the value at one level from the value at
another. We will prove that at least one $h_I$ divides $s$. For a
contradiction suppose

$$
                    h_I\nmid s\quad (I=A,B,C).              \tag{2}
$$

Here is why we will use at least five levels on one of the axes. A *signed power*
means $\pm3^r$, $r\in\mathbb Z$.

**Lemma.** Suppose $y=ax+b$ with $a,b\in\mathbb Q$, $a\ne0$. If
there are five distinct signed powers $x$ with $y$ also a signed
power, then $b=0$. The assertion still holds if the two sets of
powers are multiplied by fixed nonzero rational constants.

Indeed if $b\ne0$, put $d=v_3(b)$. For $v_3(ax)>d$ there is at most
one possible $y$, since the valuation and the leading residue modulo
three are fixed. For $v_3(ax)=d$ there are at most two $x$. For
$v_3(ax)<d$, $y/x$ is a signed power of valuation $v_3(a)$ with
the same leading residue as $a$. This fixes $y/x$ and hence $x$.
There are at most four possibilities. Rescaling proves the last assertion.

## 2. The steps that vary in two axes

Set $Y=2x+q$ and $\chi=(-1)^a$, so $2Y'=(2-\chi)Y+q$. By the
[cube argument](E8-parity-cubes.md), $\chi$ is a product of signs on at
most two axes. Label a time by the set of **varying** axes, e.g. $A$
or $AB$. Times with no varying axes act by a common affine change
with positive slope. Suppress them in the sequence of labels, assigning
them to the preceding step for all products and counts. If there are
no varying times then $M\mid s$, since $g$ consecutive grids count
the full turn. This contradicts (2).

A block is a maximal run of one label in this circular sequence.
There are at least two labels, since a single one would omit an axis,
and an omitted axis $I$ gives $h_I\mid s$ by counting on $g$ grids.
The label sequence repeats after $g$ time steps.

Consider a block $AB$. At one of its varying steps write
$\chi=\sigma(A)\tau(B)$, both signs nonconstant. For two distinct
levels of $C$ put $D=\Delta_C Y$. Then

$$
       D,\ D'\in\operatorname{span}\{\sigma(A),\tau(B)\},
       \qquad 2D'=(2-\sigma\tau)D.                          \tag{3}
$$

Indeed $D$ and $\sigma\tau D$ are sums of functions of $A$ and $B$
by (1). Changing $A$ between equal signs leaves $D$ unchanged,
since otherwise the corresponding difference of $\sigma\tau D$
would vary with $B$. Likewise for $B$. Thus $D=c+u\sigma+v\tau$,
and the term $c$ must vanish because of the product condition.
This also proves (3) for $D'$. At a singleton $A$, $\Delta_B\Delta_C Y$
is zero at both ends of the step. It is constant in $A$ by (1) and
multiplication by $2-\chi(A)$ must preserve that property.

By the [excluded transition](E8-parity-cubes.md#3-what-survives-one-step),
neither neighbor of $AB$ is $C$. Each neighbor is one of $A,B,AC,BC$.
For neighbor $A$, (3) at that boundary gives
$D=u\sigma(A)$, using $\Delta_B\Delta_C Y=0$. The same holds for
neighbor $AC$ if the two selected $C$ levels have the same sign in
its boundary step. Indeed the neighbor's version of (3) for $\Delta_B Y$
then gives $\Delta_C\Delta_B Y=0$. The cases $B,BC$ give $D=v\tau(B)$.

### When the inactive axis has at least three levels

Assume first that $h_C\ge3$. If either neighbor is a singleton, choose one pair of $C$ levels that
works at both boundaries. There is at most one sign test on $C$ and
at least three levels. For this pair, $D$ is a nonzero multiple of a
single sign at both ends of the block. It preserves its sign pointwise
throughout, so the two neighbors use the **same** axis $A$ or $B$
in the boundary test. Its ending to starting magnitude ratio is
$3^{c(A,B)}/2^b$ for the block's odd count $c$ and length $b$.
Hence $c$ is constant.

For two neighboring pairs, the sign tests on $C$ can differ. Consider
the vector space spanned by all the $\Delta_C Y$ as functions of $A,B$.
Its dimension is one or two by (3), and is preserved throughout the
block by multiplication by common nowhere zero functions. In dimension
one all $C$ differences are multiples of a single sign at each end,
by applying the boundary test to **some** pair of levels there.
Thus any one difference works at both ends and the same proof applies.

In dimension two both partitions are fixed throughout the block.
Indeed at any common boundary of steps the space in (3) is the
whole span of the two signs for both steps. Intersect it with functions
of $A$ alone or $B$ alone to recover each sign up to scale.
Relabel the two axes if needed so $h_A\ge3$. Choose two levels of
$A$ with the same sign. At a boundary with $AC$,
their $\Delta_A Y$ is independent of $B,C$. Its $C$ difference vanishes
by (3) for $AB$ and its $B$ difference vanishes by (3) for $AC$,
using the [agreement of the shared partition](E8-parity-cubes.md#3-what-survives-one-step).
At a boundary with $BC$ it is a multiple of the sign on $B$ by (3)
for $BC$ and independence of $C$. Since the chosen levels use
identical parities throughout the block, their difference preserves
sign. Thus both neighbors must use the same axis of $AB$. At both
ends the difference has constant absolute value. Its ratio gives the same multiplier for all levels
of $B$. With both partitions fixed, these levels test both products
of the two signs, which determine the entire branch word. This proves
constancy of $c$.

Call the common axis the center of the block, say $A$. For the pair
of $C$ levels giving the pure sign on $A$ at entry, $D$ still has
that sign pointwise throughout, and is again a pure sign at exit by
the constant multiplier. At every varying step the sign of
$u\sigma+v\tau$ depends on $A$ alone. Since all four sign combinations
occur and there are no zeros, $|u|>|v|$. Thus the partition by
$\sigma$ is fixed throughout. Absorb a global sign into $\tau$ as needed.

We will need the **translation** as well as the multiplier. Split
the block at changes in the partition by $\tau$. At such a change
the selected $D$ belongs to both spans in (3), so is a multiple of
$\sigma$ alone. This follows because two nonconstant signs with
different partitions are independent modulo constants. Thus each
piece has constant total multiplier by the same ratio argument.
Its entire parity sequence is a function of the one sign
$\sigma(A)\tau(B)$. Its affine translation is therefore a constant
plus a multiple of that sign. Composing the pieces, the block acts by

$$
          Y_{\rm out}=m Y_{\rm in}+d+\sigma(A)G(B),          \tag{4}
$$

with $m>0$ constant. All scalars and functions here can be taken rational.

### When the inactive axis has only two levels

Now let $h_C=2$. We have proved the assertions about blocks $AC,BC$,
since each has at least three inactive levels. In particular both
have constant odd count. By (2) there must be a singleton $C$,
or $2\mid s$ by counting on $g$ grids. Any string of pair blocks
immediately after this singleton can use only $AC,BC$ with center
$C$, since each must have its center in both neighboring labels.
Thus there is a direct switch of singleton labels from $C$ to a
different singleton somewhere. Otherwise an $AB$ block can never
be reached, and the only counts that can vary are those of singleton
$C$, again contradicting (2).

Start at such a switch. We prove the block statements in time order
until we have gone around the sequence. A string with center $C$
has already been handled. Upon a change of singleton label let the
new center be $A$ (interchange the two large axes if needed).
The preceding singleton is $B$ or $C$. We can pass through singleton
$A$ blocks and $AC$ blocks centered at $A$ until a direct switch
of singletons or an $AB$ block. In this part of the sequence
$\Delta_B\Delta_C Y=0$ at all block boundaries. Indeed it holds
on entry, and it passes through a singleton $A$ and through (4)
for a block $AC$. We will keep this property at the end of every
$AB$ block as well, proving that the next neighbor is $A$ or $AC$.

Consider the first $AB$ block still to be justified. At its start
(3) gives $D=\Delta_C Y=u\sigma(A)$, $u\ne0$. Thus the partition
by $\sigma$ is fixed throughout by sign preservation, as above.
Split at changes of the $B$ partition. Every piece except possibly
the last has constant multiplier and formula (4), since $D$ is a
pure sign at both ends of each such piece.

Here is the information needed from the preceding blocks. At the
start of the **last piece**, differences in $B$ from a fixed base
level form a vector independent of $C$, of the form

$$
               V_B(A)=f(A)U+\sigma(A)V                      \tag{4a}
$$

with $U$ having distinct entries. To see this, go back to the most
recent $AC$ block of this center, or to the preceding switch of
singletons if there is no such block.

* After $AC$, (3) for $\Delta_B Y$ and vanishing of its $C$ difference
  give a sign on $A$ times a fixed vector with distinct entries.
  At a switch from $C$ to $A$ the vector is constant in $A$ with
  distinct entries, by the two singleton conditions.
* Entering from $B$ with no intervening $AC$ is impossible. At that
  switch $D$ is constant in $A,B$ and until $AC$ its sign is
  preserved at every grid point. It cannot become $u\sigma(A)$.
* From the indicated starting boundary to the last piece, only
  singleton $A$ and $AB$ occur. The initial singleton portion simply
  scales the initial vector by a function of $A$. All the $AB$
  blocks have the same $A$ partition by the sign of $D$. The
  earlier, already justified blocks and the completed pieces act
  by (4), preserving (4a). A singleton $A$ gap between two $AB$
  blocks has constant multiplier, since it scales $D$ from a
  pure sign to a pure sign. This proves (4a) also for repeated visits.

Write $\tau(B)$ for the sign in the last piece. Its entire branch
word depends only on $\sigma\tau$. Its multiplier and translation
are functions of that product. The next label cannot be $B$, since
it would require $D$ to be a pure sign on $B$. If it is $A$, the
constant multiplier of the piece follows at once from the pure
sign at both ends. It remains to treat a following $AC$ or $BC$.

Choose two levels of $B$ with equal $\tau$, possible since $h_B\ge3$.
Their difference at the end of the piece is independent of $C$ by
(3) for $AB$. For neighbor $AC$ it is a multiple of $\sigma(A)$
by (3) and agreement of the shared partition. For neighbor $BC$ it
is **constant** in $A$ as well, by (3) for $\Delta_A Y$ in that
neighbor and agreement of the $B$ partition. The two levels have
identical words throughout the piece. Their input difference is
therefore a function of $\sigma(A)$ alone. In (4a) their difference
in $U$ is nonzero, so $f$ itself is a function of $\sigma(A)$ alone.

Choose two levels of $A$ with the same $\sigma$, possible since
$h_A\ge3$. At the start of the last piece their difference is
independent of $B$ by (4a) and independent of $C$ by the pure sign
of $D$. Its sign stays constant over $B,C$ because the two words
agree. A following $BC$ would make this difference a nonzero multiple
of the varying sign on $B$, by (3) and its independence of $C$.
This is impossible. For a following $AC$ it is constant at exit by
(3) on both sides and the shared partition. Therefore the multiplier
of the piece is independent of $B$ for this sign of $A$. As $\tau$
varies this tests both possible products $\sigma\tau$, so the
multiplier is constant throughout.

In all cases the last piece also has (4). The whole block has constant
odd count and form (4), retains the condition
$\Delta_B\Delta_C Y=0$ at exit, and has both neighbors sharing axis
$A$ with it. This completes the time-order induction. In particular
the statements in the next sections apply also to a two-level axis.

## 3. Passing through the singleton times

By (2), for each $I$ there must be a singleton block $I$ with
nonconstant total odd count. Indeed every two-axis block contributes
a constant count by Section 2, and blocks of the other singletons
count independently of $I$. Count on $g$ grids starting at a block
boundary.

Consecutive two-axis blocks have the same center, the common axis
of their labels. Any adjoining singleton must be that center as well.
So a switch of center can happen only between two different singletons.
Group consecutive blocks of the same center into an interval. A
singleton serves as its own center. The intervals are cyclic, each
starts and ends with a singleton, and every axis occurs as a center.

Study one interval of center $A$, entered from $B$. Denote the third
axis by $C$. At entry the only possible nonzero mixed second
difference is $AB$, by the two singleton conditions. Throughout the
interval $\Delta_B\Delta_C Y=0$ by (4) and the singleton rule.
For $I=B,C$ let $V_I(A)$ be the vector of differences from a fixed
base level of $I$, at each $A$. It is independent of the third
coordinate. Every such vector has distinct entries, including its
zero at the base level. At entry $V_C$ is constant in $A$.
At exit $V_J$ is constant in $A$ for the axis $J$ other than $A$
and the next center.

The $A$-only portions multiply both vectors by a factor
$\lambda(A)=2^{-b}3^{c(A)}$. A two-axis block $AI$, with other
axis $J$, acts by

$$
   V_I\longmapsto m V_I+\sigma(A)G,\qquad V_J\longmapsto m V_J,
   \qquad V_J\text{ at entry }=\sigma(A)U_J.                 \tag{5}
$$

Here $G$ is a vector of differences and $U_J$ is fixed with distinct
entries. The last condition follows from (3) and
$\Delta_B\Delta_C Y=0$. It holds throughout the block at its two
endpoints, with a changed scale.

If two successive two-axis blocks have the same label $AI$ with
only singleton $A$ times between, their intervening multiplier is
constant. In fact it takes one sign times a fixed $U_J$ to another,
so both the magnitude and the partition are fixed. Combine all such
blocks and intervening times into a single transformation (5).
For this combined transformation **$G\ne0$**. Its total multiplier
is constant. If $G=0$, at a fixed $A$ the translation would be
independent of $I$. Pick two levels of $I$ that change the sign in
the very first step. In $x$ coordinates their differences would obey
$2^b\Delta_I x_{\rm out}=3^c\Delta_I x_{\rm in}$ with $b>0$ and
constant $c$, whereas the input difference is odd. This is impossible.

### How the partitions pass through an interval

Suppose first there are $t\ge1$ combined transformations (5).
The first must be $AC$, since $V_C$ starts constant in $A$ and
positive scaling cannot introduce a sign change. Their labels then
alternate $AC,AB,\ldots$. The last must use as its second axis the
one whose difference vector ends constant, for the same sign reason.
Let $\sigma_1,\ldots,\sigma_t$ be their nonconstant signs on $A$ and
put $\sigma_0=\sigma_{t+1}=1$. Let $\lambda_0,\ldots,\lambda_t$ be the
multipliers of the singleton portions before, between and after them,
using 1 for an empty portion. Put

$$
                 f_i=\frac{\sigma_{i-1}\sigma_i}{\lambda_{i-1}}
                     \quad(1\le i\le t+1).
$$

At entry $V_B=f_1 U_B$ for a fixed vector with distinct entries,
by (5) for the first transformation. At exit the vector belonging to
the next center is $U/f_{t+1}$ for another such vector, since the
last transformation scales its inactive vector. Both scalar functions
are nonconstant. For each transformation $i$, apply (5) to the vector
it changes additively. This vector was just scaled by the previous
transformation, or was constant at entry. Its next value after the
following singleton portion must have sign $\sigma_{i+1}$ times a
fixed vector, or be constant at exit. Dividing by $\sigma_i$ gives

$$
                f_{i+1}\,U'=\frac{m_i}{f_i}U+G_i.            \tag{6}
$$

Any preceding constant scale has been absorbed into $U$. Use the
same base level for this axis throughout. Away from that level
both $U,U'$ have no zero entries. Choosing a coordinate with
$(G_i)_j\ne0$ gives

$$
                   f_{i+1}=a_i/f_i+b_i,\qquad a_i b_i\ne0.  \tag{7}
$$

In particular the two functions have identical level sets. And $f_1$
**cannot be injective** on an axis of size at least five.
Otherwise $1/f_1$ has at least five distinct values, and (7) for $i=1$
contradicts the signed-power lemma. This is
where both the sign information and the nonzero translation are needed.

Now consider an interval with no two-axis blocks, multiplier
$\lambda(A)$. If the next center is also the preceding one, $B$,
then $V_C$ is constant at both ends, so $\lambda$ is constant.
An interval with constant multiplier scales all mixed differences by
that constant. If the next center is $C$, write $V_B^{\rm out}=U_B$
and $V_C^{\rm in}=U_C$. Then
$V_B^{\rm in}=U_B/\lambda$ and $V_C^{\rm out}=\lambda U_C$.

Thus there are two types of intervals.

* A singleton interval with constant multiplier preserves all mixed
  differences up to one scale. Call it a uniform interval.
* Every other interval has a single nonzero mixed interaction at each
  boundary. For example, on entry from $B$ the $AB$ difference,
  taken from fixed base levels on both axes, has the form
  $(f(A)-f(A_0))U_B(B)$. Its matrix has rank one, with $U_B$
  injective. At exit the center's factor gives the **same partition
  of $A$** as at entry, by (6) or by the reciprocal formulas above.
  The other factor is again injective on its own axis.

Use the second type in cyclic order, skipping uniform intervals.
There is at least one interval of this type for each center by (2)
and the constant counts of two-axis blocks. At consecutive intervals
of this type the departing and arriving interactions must have the
same pair of axes and agree up to nonzero scale. A rank-one matrix
determines its two factors up to scale, so both level partitions agree
on the corresponding axes. In particular on a change of center, the
old center's partition must be injective, since that axis is now
the other factor. Through consecutive intervals of the same center
its partition is unchanged. There is eventually a change of center.
Hence every center's partition is injective throughout. On any axis
with at least five levels this contradicts (7) for a center interval
containing a two-axis block.

There is one more consequence of (6) needed on smaller axes. In an
interval of center $A$ containing two-axis blocks, the starting
and ending vectors $V_I$, $I=B,C$, are each a function of $A$ times
a fixed vector on $I$. **The fixed vectors on $I$ at the two ends
are proportional.** At a transformation which changes $V_I$
additively, subtract (6) at two different $f_i$ values. This gives
$U'\parallel U$ because $f_{i+1}$ changes as well. All other
operations on $V_I$ are scalings. Thus the line on $I$ passes
unchanged through the whole interval. For an interval with no
two-axis blocks and nonconstant multiplier this follows directly
from the reciprocal formulas.

## 4. Pairing the counts on a large axis

Fix an odd axis $A$ of size at least five. Its nonuniform intervals
are singleton intervals of the form $B\to A\to C$ with distinct
axes, up to renaming $B,C$. Each changes the mixed pair $AB$ to
$AC$, and its $\lambda(A)$ is injective. We show that the **sum**
of the odd counts of two consecutive nonuniform intervals of center
$A$ is constant on $A$, even when other centers occur in between.

Let $\lambda$ be the multiplier of the first one. Just after it, the
$A$ factor of the mixed matrix is proportional to
$L(A)=\lambda(A)-\lambda(A_0)$. The following statement persists until
the next nonuniform interval of center $A$.

1. When the mixed pair contains $A$, its $A$ factor is proportional to $L$.
2. When the mixed pair omits $A$, the vector of $A$ differences from
   its base level is independent of the other axes and proportional to $L$.

For a uniform interval the first assertion persists by scaling. In
the second case a uniform singleton $A$ cannot occur, since it would
force the nonzero mixed difference of the other axes to vanish.
Thus the $A$ differences are merely scaled in this case as well.
For a nonuniform interval of another center, apply the last
observation of Section 3 with $A$ as an outside axis. When the
mixed pair contains $A$, its $A$ factor is the line of the $A$
difference vector. When it omits $A$, that vector itself is
constant in the other axes and on the same line. The line passes
through the entire interval even if the entering and exiting
pairs coincide. This proves the two assertions by induction.

If $\tilde\lambda$ is the multiplier at the next nonuniform interval
of center $A$, its entering mixed factor is the base difference of
$1/\tilde\lambda$. Thus $1/\tilde\lambda=a\lambda+b$, $a\ne0$.
The signed-power lemma gives $b=0$. Therefore
$\lambda\tilde\lambda$ is constant, proving the claim about odd counts.

Take $2g$ consecutive steps starting at an interval boundary.
Translation after $g$ preserves all labels, block boundaries and
uniformity tests. Thus there are an even number of nonuniform
intervals of center $A$. Pair them successively. Each pair gives
a constant count. All remaining blocks contribute independently
of the starting level on $A$, since two-axis blocks have constant
counts. The grids count two full turns, so $h_A\mid2s$. Since
$h_A$ is odd this contradicts (2).

## 5. Back to the spectrum

Given the three primes in the theorem choose $h_i=p_i^{v_{p_i}(s)+1}$.
These divide $n$, and at least one is odd of size at least five.
They satisfy (2). By Fourier inversion (1) would hold
if no active character varied on all three axes. A character of order
$d$ varies along the $i$th axis precisely when $d\nmid n/h_i$,
or $v_{p_i}(d)\ge v_{p_i}(n)-v_{p_i}(s)$. This is exactly the full
exponent in the reduced denominator. This proves the theorem.

For example, if the reduced denominator has just three prime factors,
the rational shift rank is at least
$1+\varphi(B)$, using the constant frequency as well. More generally
one can charge **all** triples on the selected primes in the
[rank calculation](Cycle-rank-certificate.md). The argument does not
assert that a single active order covers more than three of them.
