# Adding opposite points of an even cycle

21 December 2026 · [Examples and tensor cost](Split-pairs.md) · [Opposite differences](Three-axis-divisibility.md) · [Parity lattice](E8-parity-cubes.md) · [Explorer](../experiments/e8_explorer.html)

Write $n=2bcg$ with $b,c>1$ odd and coprime. Consider a least-period
positive numerator cycle of period $n$, with $q>0$ odd,

$$
                  2x_{t+1}=3^{a_t}x_t+qa_t,\quad
                  a_t=x_t\bmod2,\quad s=\sum_{0\le t<n}a_t .
$$

Look at the opposite sums and differences
$P_t=x_t+x_{t+n/2}$ and $D_t=x_t-x_{t+n/2}$. At time $t$ arrange
each of them on the $b\times c$ grid of offsets
$i n/b+j n/c$. Call an array additive when it is a sum of a
row function and a column function. Equivalently all its mixed
second differences vanish.

**Claim.** If $P$ is additive on these grids at every time, then

$$
                      2bc\mid s,\qquad g\ge4 .                 \tag{1}
$$

At a suitable boundary the $2bc$ consecutive length-$g$ blocks
all have the same odd count. After possibly interchanging the
two axes, the times with equal parity within each pair use only
the $b$ axis. At the remaining times the two parities are opposite
and each is independent of the $b$ axis. Both kinds of times occur.

For a [difference](Three-axis-divisibility.md) the missing coordinate
on an eight-point cube is `111`. Here it is `011`, using the half-turn
as the first axis. The two zero tests give different classes of
rational examples, with different modular tensor costs. See the
[period-120 calculation](Split-pairs.md).

Section 1 alone gives $bc\mid s$. It is [formalized below](#verified-scope).
The extra factor of two and the classification use the paper
arguments in Sections 2–4.
No part of the [4,816,416 estimate](Cycle-rank-certificate.md)
requires this extension.

## 1. Following two members of a pair

Fix one time. All entries among the $2bc$ states are distinct by
least period and the coprime grid sizes. Call the grid axes $B,C$.
Write $h_{ij}$ for the number of odd states in the pair at $(i,j)$.
For a rectangle with different rows and columns, the four states on
its main diagonal have the same sum as the four on the other
diagonal, and so do their successors. The [eight-state
balance](../lean/ColoredCarry/CubeParity.lean) gives

$$
          h_{ij}+h_{kl}=h_{il}+h_{kj}\equiv0\pmod2
                \qquad (i\ne k,\ j\ne l).
$$

In fact the two sums are equal as integers. To recall the reason,
subtracting the input equality from twice the next one balances
$2x+q$ separately in each parity class. The counts on the two
sides agree modulo four in that class and hence agree, using
positivity. A class cannot occur just once per side by distinctness.

Any two cells share a third cell in a different row and column from
both. So all $h_{ij}$ have the same parity. A **split** time has
every $h_{ij}=1$. A **common** time has every $h_{ij}$ even. At a
common time the branch bit $a=h_{ij}/2$ is additive and therefore
constant or dependent on only one axis. Indeed a nonzero difference
of a Boolean array along one axis fixes both rows or columns involved
completely. Split times must occur. Otherwise two opposite states
would have the same parity sequence forever and their difference
would be divisible by arbitrarily high powers of two.

At a split time denote the odd and even members by $O,E$. Then
$2P'=P+2O+q$. Thus $O$ and $E$ are additive and each takes distinct
values on distinct cells.

### From one split to the next

Consider the $L$ steps starting at a split and ending just before
the next split. The intervening $L-1$ common steps have the **same
total odd count at every cell**. Here is a proof even when their bits
vary across the grid.

If there is any such variation, suppose the first one is along $B$.
At that step

$$
                 2P'=3^aP+2qa .
$$

Taking differences in $C$ on both sides shows that $P$ is independent
of $C$, since the multiplier varies with $B$ and both tables are
additive. This holds back to just after the initial split by the
constant steps. It also holds forward until the next split. Indeed at
each common time
$P'\equiv P/2+a\bmod2$. Whether the next time is split or common
is the same everywhere. Thus $P$ determines $a$ at that step.
All the intervening common words depend only on $B$.

Follow the member initially called $O$, regardless of its later
parity. Let its value at the next split be $Z$. For two column levels,
subtract in the same order in every row. With $d_i$ the number of
odd common steps in row $i$,

$$
                     2^L\Delta_C Z_i=3^{1+d_i}\Delta_C O.      \tag{2}
$$

Choose different levels at which $Z$ has the same parity in one
row, possible since $c\ge3$. This holds in every row by (2),
since the ratio between the differences is a power of three.
At the new split the sum is independent of $C$. The absolute
difference of the new odd members is therefore $|\Delta_C Z_i|$,
whether the two followed members are odd or even. That difference is
independent of $i$ by additivity. It is nonzero by distinctness,
so (2) makes all $d_i$ equal.

Advancing $g$ steps translates the grid by a generator on each
axis and exchanges the two opposite points. This follows because
$g$ generates the subgroup of offsets of size $2bc$. In particular
the split times repeat with period $g$. On a $g$-step interval
starting at a split each cell contributes the same number of odd
steps summed over its two members, by the preceding argument.
Summing over the cells gives $bc\mid s$.

### Verified scope

[OppositePoints.lean](../lean/ColoredCarry/OppositePoints.lean) proves
synchronization (`Grid.sync`), existence of a split, and equality of
counts on intervals between splits (`Grid.gap_counts` and
`Grid.split_counts`). [OppositeFrequency.lean](../lean/ColoredCarry/OppositeFrequency.lean)
applies these to a positive cycle with least period $2bcg$.
Here `count_divisible` and `sum_frequency` allow **any coprime
$b,c\ge3$**, including one even size. In this formulation use
strides $cg,bg$ on $P$, which has period $bcg$. For odd sizes
doubling those strides, as above, just permutes each axis.

Concretely, given an expansion of $x$ in $n$th roots of unity
over a field of characteristic zero, if $bc\nmid s$, some term of
nonzero coefficient has root $\zeta$ with

$$
    \zeta^{bcg}=1,\qquad \zeta^{cg}\ne1,\qquad \zeta^{bg}\ne1.
$$

Thus the sum of opposite points retains a frequency seeing both
directions. The argument with ordered members that follows assumes
both sizes odd.

## 2. Two additive arrays at the split times

We now keep track of the order of the two members. Write $P=X+Y$,
$D=X-Y$, in an order chosen locally. At a split put $X=O,Y=E$.
Follow that order through the initial step and the common steps.
Then reorder at the next split, putting its odd member first. This
temporary use of $D$ may change the sign of the original difference
in individual cells. The sum is unchanged.

At a split and immediately after its step, both $P,D$ are additive.
The split step itself acts by

$$
         2\binom{P'}{D'}=
             \begin{pmatrix}2&1\\1&2\end{pmatrix}\binom P D+
             \binom q q.
$$

Treat each intervening common word as a **single** operation.
Section 1 shows that its net multiplier $m$ is constant. It sends
$(P,D)$ to $(mP+f,mD)$, where $f$ is constant or depends on one
axis. Hence both arrays are still additive immediately before
reordering. Joint values $(P,D)$ distinguish levels on either axis
at every boundary, since they recover the two actual states.

There are two operations to mark in this description.

* **Translation.** If the common word varies along $B$, mark its
  net operation. Before and after it $P$ has zero $C$ difference.
  It preserves all $D$ differences up to a common scale.
* **Reordering.** If reordering at the next split exchanges the
  members at some cells and leaves others unchanged, mark it too.
  It preserves $P$ and multiplies $D$ by a nonconstant sign. The
  sign factors as $\sigma(i)\tau(j)$, since the member being tested
  for parity was additive before reordering.

If only $\sigma$ varies, additivity of $D$ before and after forces
its $C$ difference to vanish on both sides. If both signs vary,
necessarily

$$
     D=u\sigma+v\tau,\qquad D^{\rm new}=v\sigma+u\tau.          \tag{3}
$$

Indeed the difference of $D$ between equal signs on $B$ must be
zero, since multiplying by $\tau$ would otherwise give a nonconstant
difference in $C$. Likewise on $C$. Thus $D$ is a constant plus the
two sign terms, and additivity after multiplication kills the constant.
At least one coefficient is nonzero by distinctness.

Between consecutive marked operations all steps are spatially uniform.
Their product acts on differences along either axis by a matrix which
in $X,Y$ coordinates just scales by $3^{k_1}/2^l,3^{k_2}/2^l$ and
possibly exchanges the members. Here $k_1,k_2$ count the actual odd
steps on each track. In $P,D$ coordinates the matrix is invertible
and is either diagonal ($k_1=k_2$) or has all four entries nonzero.
In particular it carries a nonzero vector with one vanishing coordinate
to such a vector only in the diagonal case, preserving the position
of the zero.

## 3. Why every intervening product is diagonal

Represent differences on an axis by subtracting the value at its
base level. Thus $P_B,D_B$ are two vectors indexed by $B$ levels,
independent of $C$. Similarly define $P_C,D_C$. Their joint values
distinguish the levels. A uniform product preserves their span on
each axis. We use a simple fact about translation.

> If a vector has distinct values on at least three levels, its
> line modulo addition of constants cannot be fixed by translation
> by a generator. Otherwise a real affine map would permute the
> distinct values in a single cycle. Its square is increasing and
> fixes each value, which is impossible for this permutation.

The operations and all their types repeat up to translation after
$g$ steps, since their order is initialized at a split using the
actual odd member. With no marked operation the two original
members undergo a uniform affine map and possibly a uniform exchange
in one such turn. After $2g$ the exchange is gone. The differences
of the initial odd members along $B$ then give a fixed line for
twice the generator, still a generator since $b$ is odd. This is
impossible.

### Ruling out two nonzero coefficients in (3)

If both coefficients are nonzero, the span on **each** axis has
dimension two on both sides. The $D$ differences take just two
values and cannot by themselves distinguish three levels.
The next marked operation must again be (3) with both coefficients
nonzero. Every other marked operation has a zero difference vector
on some axis. Consequently all marked operations are of this type.

At least one of $b,c$ is at least five. On that axis the $D$
vectors at both ends of any intervening uniform product take just
two values each. If the product were nondiagonal these two vectors
would recover both starting vectors, distinguishing at most four
levels. So every product is diagonal. Now (3) and each product
preserve the partition of that axis by the two signs. This would
make the generator preserve a nonconstant partition into two
classes up to exchange. An odd-order permutation cannot exchange
the classes, and a transitive one cannot fix both. This excludes
the case.

### The remaining operations

On each side of a marked operation specify an axis $I$ and one
of the arrays $L=P,D$ such that $L_I=0$. Let $J$ be the other
axis and $K$ the other array. The choices are as follows.

| Operation | Zero before | Zero after | Preserved array $K$ up to scale |
|---|---|---|---|
| Common word varying with $B$ | $P_C$ | $P_C$ | $D$ |
| Reorder by a sign on $B$ | $D_C$ | $D_C$ | $P$ |
| (3) with $u\ne0,v=0$ | $D_C$ | $D_B$ | $P$ |

Interchange $B,C$ for the other cases. In the third row both
$P_B,P_C$ are nonzero on both sides, since a two-valued $D$ on
an axis cannot distinguish its levels. Thus on **all three rows**
the truth of $K_J=0$ agrees across the operation.

The same truth value propagates between marked operations.

* If the specified axis is the same, the intervening product must
  be diagonal and the specified zero is in the same array, since
  $K_I$ distinguishes the levels.
* If the specified axis changes, one axis has a pure coordinate
  vector at the start and the other has one at the end. Under a
  nondiagonal product both coordinates are nonzero at the opposite
  ends. Under a diagonal product the additional zero $K_J=0$
  occurs on both sides exactly when the specified arrays differ.

Suppose $K_J$ is nonzero throughout. Then both $K_B$ and $K_C$
are nonzero, and each of their lines persists across every marked
operation by the table. These lines also persist across every
uniform product. For unchanged specified axis this follows by
diagonality. For a change, the two vectors on each axis have
one-dimensional span since one vanishes at one end, so either
nonzero choice gives the same line. At the starting operation
the vector $K_I$ distinguishes all levels because $L_I=0$.
After $g$ steps we would have an invariant line for the generator,
again impossible.

Hence $K_J=0$ everywhere. The last row of the table cannot occur,
all intervening products are diagonal, and the **two complementary
zero positions are fixed** at all these boundaries. Write them as
$P_C=D_B=0$, interchanging the axes if needed. Consequently $P_B,D_C$
each distinguish the levels of their own axis.

## 4. Counting, physical order and the E8 section

Every intervening product uses the same number of odd steps on
each member. Each marked common word has this property by Section 1,
and reordering uses no steps. Starting at one of these boundaries,
every length-$g$ word on the grid thus has the same weight.
This proves $2bc\mid s$.

There must be a marked common word varying with $B$. Otherwise
$P_B$ is only scaled over a turn, contradicting translation.
Likewise a marked reordering on $C$ must occur by considering $D_C$.
The varying common word has at least two steps because its count
is constant. There are at least two splits in the turn since each
split contributes one odd member per pair and the total per pair
is even. Hence $g\ge4$.

It remains to compare the order tracked in this proof with the
fixed order of the two opposite states in the original grid.
At a fixed split let $\epsilon(i,j)$ indicate by a sign which
member is odd. During one turn of length $g$, all reorderings
are constant or depend only on $C$. The translation exchanges
the physical members, so for generators $d,e$ on $B,C$ we have

$$
           \epsilon(i+d,j+e)=\eta(j)\epsilon(i,j)
$$

for some sign $\eta$. Iterating $c$ times gives the same sign
factor at every cell. It must be $+1$ since the translation
$i\mapsto i+cd$ has odd order $b$. Thus $\epsilon$ depends only
on $C$. The same argument applies at every split. Along the
common words every parity is independent of $C$ by Section 1
and the fixed zero positions.

On a cube ordered as half-turn, $B,C$, the parity sign therefore
uses masks in $\{000,010,100,101\}$. The face sums are even.
The [E8 calculation](E8-parity-cubes.md) and
[Walsh update](../lean/ColoredCarry/WalshStep.lean) apply now with
$h=011$ rather than $111$. In particular the only odd shifted
Walsh coordinate is the mask $S$, and $h\oplus S$ remains zero.
For a constant mask the two prescribed zeros coincide.

## 5. Two different parts of the cyclic tensor

For an active order $d\mid n$ the multiplier for $P$ is two if
$d\mid n/2$, zero otherwise. The difference selects the complementary
orders. Let $p,r$ be distinct odd primes dividing an even period.
If $2pr\nmid s$, take $b=p,c=r$. By (1) some active order dividing
$n/2$ must contain both full odd prime powers
$P_1=p^{v_p(n)}$ and $P_2=r^{v_r(n)}$, by Fourier inversion.
The [opposite-difference result](Three-axis-divisibility.md)
forces another such order **not** dividing $n/2$. Thus with
$z=2^{v_2(n)}$ the rational shift rank satisfies

$$
           R\ \ge\ 1+(1+z/2)\varphi(P_1)\varphi(P_2).        \tag{4}
$$

The constant follows from positivity. Both witnesses are also
necessary when $g=n/(2pr)<4$, since either missing interaction
requires $g\ge4$. For $g=4$ the same holds on an **integer** cycle
by the two [explicit](Primitive-frequency.md) [families](Split-pairs.md).
The combined rank bound concerns disjoint sets of frequencies. One
cannot simply add it to the odd triple count, which may already
charge some of the same orders.
