# An eight-state cube in the E8 lattice

21 December 2026 · [Three shifts](Three-shifts.md) · [Four shifts](Four-shifts.md) · [Three synchronized colorings](E8-carries.md) · [Checks](../experiments/check_e8_carries.py)

The eight states here lie on a $2\times2\times2$ grid of shifts of a
positive scalar cycle. Their being on this grid, together with a missing
Fourier interaction, imposes the parity code of $E_8$. The lattice then
gives a rule about **time transitions**. In particular a singleton and
its complementary pair cannot be consecutive varying masks.
See the [period-120 calculation](Primitive-frequency.md#4-an-actual-visit-to-the-parity-lattice)
for an actual trajectory, or open the [interactive explorer](../experiments/e8_explorer.html)
locally to check each step. A [switch of masks](Walsh-switches.md)
cuts the section down to $D_5$. One of the remaining coordinates
predicts the exact wait until the next direction outside the pair.

The itinerary `11101010` in the manuscript has eight *times* and five
active steps. Weight five is impossible in this code in any order.
There is a separate [color construction](E8-carries.md) for that example.

## 1. The hypotheses that produce the code

Use numerator states with $q>0$ odd and
$2x'=3^a x+qa$, $a=x\bmod2$. Assume that, at every time on a grid
of three axes with at least two levels each and at most one axis
with only two levels,

* all states are distinct and positive,
* every third mixed difference of $x$ is zero.

The [four-direction proof, Section 1](Four-shifts.md#1-a-grid-of-actual-states)
gives the cube count on these three axes.
Specifically, with $Y=2x+q$, both $Y$ and $aY=2x'-x$ have zero
third mixed difference. On a cube, each parity class separately balances
its positive and negative terms of $Y$. A class of size two cannot
balance by distinctness and positivity. Its size must be even, and at
size four the split is two against two by reduction modulo four.
Thus the odd count is $0,4$ or $8$, and $a$ has zero alternating sum
over the integers. The counts on any two parallel faces sum to a
multiple of four. Using a third level shows the face counts are even
whenever that third level exists.

If one axis has just two levels, the already proved face conditions
make the parity change along that axis constant modulo two, since
every face containing that axis is even. Thus its two parallel
slices are either identical or complementary in parity. In the
first case the two face counts are equal, hence even. In the
second case their integer alternating sums agree by the cube
identity and are negatives of one another by complementation.
Each sum is therefore zero, again giving even counts.

Label the eight vertices by $G=\mathbb F_2^3$, in order `000` through
`111`. A Boolean function with even sum on every coordinate face is
affine over $\mathbb F_2$. Indeed every second mixed difference vanishes,
so each first difference is constant. The possible parity vectors
before imposing the integer alternating sum are

$$
 C=\operatorname{RM}(1,3)
   =\left\{\left(\frac{1-\sigma(-1)^{S\cdot u}}2\right)_{u\in G}
       : S\in G,\ \sigma\in\{1,-1\}\right\}.
$$

This is the extended Hamming code $[8,4,4]$. Its 16 words have weights
$0,4,8$ with multiplicities $1,14,1$. It is self-dual since its dimension
is four and the weights of two words and their sum are multiples of
four, making every overlap even. Write $h=111$. The integer alternating
sum excludes exactly the two choices $S=h$ among these masks.
The zero mask $S=0$ allows both constant signs. On a larger grid the
sign $(-1)^a$ factors into one-variable signs, of which at most two
vary, by the same argument on all faces and cubes.

## 2. An isometry and two sections

With integer $x=(x_u)_{u\in G}$, Construction A gives

$$
 \Lambda=\{x/\sqrt2:x\bmod2\in C\}.
$$

This is $E_8$. Here is an explicit change of coordinates. Let
$W_{j,u}=(-1)^{j\cdot u}$. Since $WW^{\mathsf T}=8I$, the isometry
$W/\sqrt8$ sends $x/\sqrt2$ to $w=Wx/4$. Each half-space
$\{u:j\cdot u=1\}$ has indicator in $C$, so its $x$-sum is even.
Thus all entries of $Wx$ agree modulo four. Also $\sum x_u$ is even
and $\sum w_j=2x_0$. Consequently $w$ belongs to

$$
 D_8^+=D_8\ \cup\ (\tfrac12{\bf1}+D_8),
 \qquad D_d=\{z\in\mathbb Z^d:\ \sum_j z_j\in2\mathbb Z\}.
$$

Both lattices have covolume one, by the code size on the left and the
index two on the right. Hence the inclusion is equality. The
[checker](../experiments/check_e8_carries.py) also supplies a basis
with the $E_8$ Cartan matrix in this model and in the color model.

The integer third difference is $4w_h$. Its vanishing removes the
half-integral coset, leaving the $D_7$ section with $2\cdot7\cdot6=84$
roots. The primitive lattice normal is $2e_h$ of squared norm four.
A hyperplane perpendicular to a root would give a different section.

## 3. What survives one step

Use $\oplus$ for addition in $G$ and set

$$
 v=w+qe_0=WY/8,\qquad (P_S v)_j=v_{j\oplus S}.
$$

From $2Y'=(2-(-1)^a)Y+q$, multiplication by a character becoming
translation under $W$, we get the exact integer rule

$$
                2v'=2v-\sigma P_Sv+qe_0.                   \tag{1}
$$

Both $v$ and $v'$ are integral by Section 2. Reducing (1) modulo two
therefore gives the **single odd coordinate rule**

$$
                       v\equiv e_S\pmod2.                  \tag{2}
$$

Since $v_h=v'_h=0$, (1) at $h$ gives $v_{h\oplus S}=0$. As $S\ne h$,
(1) at $h\oplus S$ now gives $v'_{h\oplus S}=0$. For $S\ne0$ the two
distinct vanishing coordinates also vanish in $w,w'$. The section is
$D_6$ with 60 roots. Constant steps preserve every zero away from
coordinate zero.

**Excluded transition.** After a nonconstant mask $S$ the next
nonconstant mask cannot be $h\oplus S$, even across any intervening
constant steps. Its coordinate is zero and (2) would require it to be
odd. We use integrality **also at the successor of that next step**,
available under the all-time hypotheses. The map itself need not
preserve a lattice of arbitrary initial vectors.

On the three-axis grid, ignore constant times when comparing successive
sets of varying directions. A pair cannot neighbor the complementary
singleton in either order. Choose two levels toggling each of the three
relevant signs. The masks on the cube would be complements. Moreover
at a transition $AB\to AC$, the partitions of the common axis $A$ by
its signs must agree up to exchanging the signs. Otherwise two levels
of $A$ toggle exactly one of them. Taking levels of $B,C$ that toggle
their respective signs again gives complementary masks.

These conclusions also apply to a three-axis slice of the four-axis
grid once the face condition there has been established. They are used
in the [three-shift argument](Three-shifts.md). They are conditional on
a missing interaction and impose no such code on a general eight-term
Collatz segment.

### Adding opposite points

The update uses a nonzero missing index $h$. For the preceding
third difference it is $111$. For the [sum of opposite points](Opposite-points.md)
it is $011$ in half-turn, row, column order. The same argument
forces the coordinate $h\oplus S$ to vanish at the current and
next step. In particular $010\to101$ is forbidden for $111$,
but occurs on the [second rational family](Split-pairs.md#3-what-the-wire-cost-distinguishes)
with $h=011$. The mask $001$ is then the forbidden successor to
$010$. The two sections of the lattice are isometric by relabeling
coordinates. The actions of the original shifts distinguish them.

## 4. Verification

The [Lean module](../lean/ColoredCarry/WalshStep.lean) allows either nonzero missing index. It takes a parity
mask and balanced state and parity sums (`of_balance`) and proves
integrality of the Walsh coordinates (`integral`), the actual update
(`update`), the unique odd coordinate (`odd_coordinate`), the extra
zero (`second_zero`) and the exclusion across any number of constant
masks (`across_constants`). [CubeParity.lean](../lean/ColoredCarry/CubeParity.lean)
proves the local counts under balanced inputs and successors. On
a positive $2\times B\times C$ grid with at least three levels
on each of $B,C$, pairwise distinct entries and vanishing mixed
differences at every time, [ParityGrid.lean](../lean/ColoredCarry/ParityGrid.lean)
derives all face constraints and extracts the mask. [E8Section.lean](../lean/ColoredCarry/E8Section.lean)
gives the bijection and norm identity using doubled coordinates
$y=2w$. The [timing theorem](../lean/ColoredCarry/WalshSwitch.lean)
and [slice lower bound at a switch](../lean/ColoredCarry/SwitchTensor.lean)
take profiles for any nonzero $h$. The root counts and the full
[three-prime argument](Three-shifts.md) are on paper.

Run `python3 experiments/check_e8_carries.py` from the repository root.
The [output](../experiments/e8_carry_results.json) includes 3,584
cube inputs and 352 steps passing the successive profile tests.
The calculation visits the 14 masks, all lifts modulo four consistent
with a zero top coordinate, and $q=1,3$. It adjusts the first corner
by a multiple of four to make the input alternating sum exactly zero.
It tests (1) and checks the conclusions whenever the output is in the
required section. The exact output test is for those representatives.
Changing a lift can change that test. The argument for arbitrary lifts
is the identity (1), independent of the enumeration.
