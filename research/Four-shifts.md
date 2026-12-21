# Four prime directions force a three-way interaction

21 December 2026 · [Cyclic tensor](Adelic-cycles.md) · [Rank certificate](Cycle-rank-certificate.md) · [Lean two-shift lemma](../lean/ColoredCarry/MixedShifts.lean)

Let $q>0$ be odd and let $x_t$ be a positive integer sequence of **least**
period $n$ following the actual branches

$$
 2x_{t+1}=3^{a_t}x_t+qa_t,\qquad a_t=x_t\bmod 2 .
$$

The $n$ states are distinct by determinism. For an $n$th root of unity
$\zeta$ call its order active if $X(\zeta)=\sum_{t=0}^{n-1}x_t\zeta^t\ne0$.
This is independent of the choice of primitive root of that order.

Count the odd steps $s=\sum_t a_t$ over one turn. Put
$B=n/\gcd(n,s)$, the denominator of the **reduced** fraction $s/n$.

The [three-shift argument](Three-shifts.md) proves the stronger coverage of every triple using a longer analysis of parity transitions. This page keeps the shorter four-axis proof and a control with missing interactions.

**Theorem.** Choose any four different primes dividing $B$. Some active
order is divisible by the full powers **in $B$** of at least three of
the four primes. Section 5 shows why reduction matters.

This is a paper proof. The [Lean cube lemmas](../lean/ColoredCarry/CubeParity.lean)
check the local parity balance, the arithmetic on three parallel faces,
the two rectangle identities for differences, and the equal-count
argument from given boundary magnitudes. Choosing the directions at
boundaries, the Fourier step and the full grid argument remain on paper.
The [mixed-shift lemma](Adelic-cycles.md#4-a-lower-bound-on-r-forced-by-the-actual-branches)
is formalized in Lean and supplies a complementary pair bound. No
tensor comparison theorem or numerical Collatz verification is needed here.

## 1. A grid of actual states

In fact take any four different prime divisors $p_i$ of $n$ and
$h_i=p_i^{e_i}\mid n$, $e_i\ge1$. Put $d_i=n/h_i$. Use a grid
$H=\prod_{i=1}^4\mathbb Z/h_i\mathbb Z$. At time $t$ put
$x(h)=x_{t+\sum_i h_i d_i}$ and likewise for $a$. A prime on a
function denotes the next time. The indices are distinct modulo $n$
by the orders of the four shifts. All states on the grid are distinct.

A difference in direction $i$ subtracts the function at one fixed level
of $h_i$ from its value at another, keeping the other levels free.
Suppose each active character varies on at most two of these directions.
Here $\zeta^{d_i}\ne1$ exactly when the order of $\zeta$ is divisible
by $p_i^{v_{p_i}(n)-e_i+1}$. Fourier inversion gives

$$
 \Delta_i\Delta_j\Delta_k x=0                              \tag{1}
$$

for every choice of three distinct directions and levels, at every time.
The same holds for $Y=2x+q$. Write $\chi=(-1)^a$. Then

$$
  2Y'=(2-\chi)Y+q,\qquad 2x'-x=aY.                         \tag{2}
$$

**Parity on a cube.** On any two-by-two-by-two subgrid, the four
positive and four negative terms in the alternating sum of $Y$ balance.
By (1) and (2), the terms on the odd states balance separately, as do
those on the even states. Every $Y$ is odd. Two terms of either parity
class alone cannot balance because they are positive and distinct.
Consequently there are zero, four or eight odd corners. With four,
there are two on each side. Indeed all odd-state values of $Y$ are
$q+2\bmod 4$, so three against one is impossible. In particular,

$$
 \Delta_i\Delta_j\Delta_k a=0\ \text{over the integers}.    \tag{3}
$$

**Parity on a face.** Fix a two-by-two face in two directions. Among
the other two directions choose one with at least three levels. (At
most one axis has just two levels.) Write $b_z$ for the number of odd corners of
the face at level $z$ in that direction. Any two distinct levels give
$b_z+b_w\equiv0\bmod4$. Taking three levels shows that every $b_z$
is even. Hence every second mixed difference of $a$ vanishes modulo two.

It follows that $\chi$ is a constant sign times a product of one-variable
signs. To see this, change the coordinates from a fixed base point in
turn. Each multiplicative sign change in one coordinate is independent
of all the others by the face identity. At most two of the factors can
vary, since choosing two levels with opposite signs in each of three
varying factors would contradict (3). Denote the set of varying
directions at time $t$ by $S_t$. We have $|S_t|\le2$.

## 2. Differences across an inactive direction

Take a nonempty $S=S_t$ and a direction $j\notin S$. Fix two distinct
levels of $j$ and write $D=\Delta_j Y$, $D'=\Delta_j Y'$. Both are
nowhere zero. By (1) each is a sum of one-variable functions of the
remaining coordinates and a constant. This follows by adding successive
coordinate changes, since all their mixed second differences vanish.
Moreover

$$
                 2D'=(2-\chi)D .                           \tag{4}
$$

Thus $\chi D$ is also such a sum. For $k\notin S\cup\{j\}$, a difference
in $k$ of $\chi D$ is $\chi\Delta_k D$. It must be constant in every
other coordinate. Since $\chi$ varies and $\Delta_k D$ is constant in
those coordinates, $\Delta_k D=0$. Therefore **both $D$ and $D'$ depend
only on $S$**.

There is a stronger restriction for $S=\{i,l\}$. Absorb the constant sign
to write $\chi=\sigma_i\sigma_l$ with both signs nonconstant. Then

$$
 D,\ D'\ \in\operatorname{span}_{\mathbb R}\{\sigma_i,\sigma_l\}.
                                                               \tag{5}
$$

Indeed if two levels of $i$ have the same sign, the difference of $D$
between them must be zero by the preceding argument with $\sigma_l$
varying. The same holds in $l$. Hence $D=c+u\sigma_i+v\sigma_l$.
Multiplication by $\chi$ can leave the mixed second difference zero only
when $c=0$. Now apply (4). In elementary rectangle terms, on two
levels of each direction with both signs changing, values $a,b,c,d$
of $D$ obey $a+d=b+c$ and $m(a+d)=n(b+c)$ for $m\ne n$. Hence
$a=-d$ and $b=-c$ as in `opposite`. With just one sign changing
the second identity is $ma+nd=mb+nc$ and gives $a=b$, $c=d$, as in
`unchanged`.

## 3. Equal odd counts within each block

Ignore times with $S_t=\varnothing$ when forming runs of equal nonempty
sets. Such times scale all differences by a common positive factor and
can be attached to the preceding run. There must be more than one
nonempty set type. Otherwise an unused direction would give two states
with identical infinite parity words, contrary to parity injectivity.
Equivalently their difference would be divisible by every power of two.
The sequence of runs can be read cyclically.

Call one maximal run with any attached constant times a **block**. Write
$P,S,T$ for the nonempty sets of the preceding, current and next blocks.
At a boundary the restrictions of Section 2 on outgoing and incoming
differences hold simultaneously, up to a common positive factor. We use
three elementary facts.

1. For distinct neighboring sets $A,B$ and $j$ outside both,
   $\Delta_j Y$ depends only on $A\cap B$ at the boundary. Its absolute
   value is constant on all remaining levels. This is immediate for an
   empty intersection. For a singleton intersection one of the sets is
   a pair and (5) leaves only the sign in that singleton.
2. A pair cannot neighbor a disjoint singleton. A fourth direction $j$
   outside both would give a nonzero constant in (5).
   Nor can two disjoint pairs be neighbors. In one pair choose a direction
   $i$ with at least three levels and two levels with the same sign in
   its boundary step. For each $j$ in the opposite pair, (5) for the
   first pair gives $\Delta_i\Delta_j Y=0$ for this choice and all pairs
   of $j$-levels. Thus $\Delta_iY$ is independent of both opposite
   directions. Applying (5) for the opposite pair would make it zero.
3. If some $j$ lies outside $P\cup S\cup T$, choose any two of its
   levels. By fact 1, $|\Delta_j Y|$ is constant at **each** end of
   the current block. The two constants need not be equal.

There is just one configuration left if the union has size four.
By fact 2, $S$ has size two and each neighbor is a pair that introduces
a different outside direction. Choose one of these outside directions
$j$ with at least three levels. At the boundary where $j$ is in the
neighboring pair, take two levels of $j$ with the same sign in that
neighbor's boundary step. For the direction $i\in S$ absent from the
neighbor, (5) for the neighbor makes $\Delta_iY$ equal at these two
levels. Hence $\Delta_jY$ is independent of $i$. By (5) for $S$, only
one sign can remain, so $|\Delta_jY|$ is constant. At the other boundary
fact 1 applies to the same choice of $j$-levels.

In all cases $j$ is inactive throughout the current block. With $b$ its
length and $c(h)$ the number of odd steps in it, (4) gives

$$
 \frac{|\Delta_jY_{\rm end}|}{|\Delta_jY_{\rm start}|}
    =\frac{3^{c(h)}}{2^b}.
$$

Both absolute values are nonzero constants. Also $c(h)$ is independent
of the inactive coordinate $j$. Thus **every level tuple has the same
number of odd steps in the block**. This conclusion concerns the total.
The positions of the odd steps can differ.

## 4. Divisibility and the reduced denominator

Write $M=\prod_i h_i$ and $g=n/M$. The offsets on $H$ constitute the
subgroup of all multiples of $g$ modulo $n$. Advancing time by $g$
simply translates the grid. Hence $S_{t+g}=S_t$ and a length-$g$
interval starting at a block boundary consists of whole blocks.
By Section 3, the number of odd steps in this interval is the same for
each starting tuple. These $M$ intervals partition a full turn, giving

$$
 \boxed{\quad M\mid s.\quad}                                \tag{6}
$$

Now take four primes dividing $B$ and choose $e_i=v_{p_i}(s)+1$.
These exponents are at most $v_{p_i}(n)$. The product $M$ cannot divide
$s$, so some active character varies on at least three directions.
The corresponding divisibility exponents for the order are
$v_{p_i}(n)-e_i+1=v_{p_i}(B)$. This proves the theorem.

## 5. A test that fails without reduction

Use primes $(p_0,p_1,p_2,p_3)=(3,5,7,11)$. On the length
$n=8\prod_j p_j=9240$ circular word put

$$
 a_{8u+2j}=[p_j\mid u],\qquad a_{8u+2j+1}=1-a_{8u+2j}.
$$

Its least period is $n$. A shift $n/p_j$ changes a test for $p_j$, and
a shift $n/2$ exchanges tests with different primes. These shifts suffice
to test primitivity. The word has $s=n/2$ and hence $B=2$.
As $2^n>3^s$, the usual positive rational cycle exists. In numerator
coordinates one may take $q=2^n-3^s$ and $x_0$ the closing carry.

Use the four odd prime directions $h_j=p_j$. During any aligned pair
with first bit $a$, we have

$$
                     4x_{t+2}=3x_t+q(2-a).
$$

The correction varies on just one grid direction. Composing around the
cycle and solving at an even time shows that $x_t$ is then a sum of
one-variable functions and a constant. An intermediate odd-time state
can include products of two such functions, but never three. Thus every
third mixed difference vanishes and no active order contains three of
these odd primes. The rational control satisfies (6) exactly as required.

This also illustrates why a mixed second difference can vanish at all
block boundaries and survive inside a block. A step multiplies by a
factor that depends on one direction and can create a two-direction
interaction in the middle. Applying the two-shift obstruction only at
the boundaries would be invalid.

The [checker](../experiments/cycle_rank_certificate.py) constructs
the reduced numerator orbit and verifies that its rank is 1,496. For
each divisor $d$ of $n$, the Fourier energy over all $d$th roots is
$d$ times the sum of squares of the sums in each index class modulo
$d$. Subtracting the energies at proper divisor orders detects active
orders with integer arithmetic. The [recorded output](../experiments/cycle_rank_results.json)
lists all of them. Every pair of the chosen odd primes occurs and
no triple does.
