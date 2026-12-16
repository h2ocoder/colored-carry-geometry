# A common schedule for changing block lengths

[Arc checker](../experiments/cycle_expanded_difference.py) ·
[Difference checker](../experiments/cycle_expanded_difference.cpp) ·
[Earlier difference argument](Cycle-height-improve.md) ·
[Shifted decision argument](Cycle-phase-refine.md)

For a positive integer Collatz cycle write $s$ for the number of odd
inputs in its least period, $m$ for their minimum, and $H_R$ for the
number of them strictly above $Rm$.

**Computer-assisted theorem.** For $m\ge2^{71}$ and $s\le2^{111}$,
$$
                         H_{4.42}>s/100000.
$$

The idea is to match the two sides of a cut in different ways. A
short interval of heights contains enough visits that two must have
the same recent past. The difference of their heights then contains
a known power of three. Even the *combined* choices for two different
futures fail to keep any such difference integral.

The useful observation is that two kinds of uncertainty fit the same
eight-word list. Nearby visits can see the block lengths $2,3$ in
opposite orders. A slightly higher odd input can also move one
decision earlier. Allowing both orders already includes that move.

## 1. Nominal boundaries

Use the [nominal blocks](Cycle-four-band.md), §§1–2, for the shortened
map $T(x)=(3x+1)/2$ at odd inputs and $T(x)=x/2$ at even ones.
Let $\beta=\log_2(3/2)$ and let $N$ be the shortened period. There
are $N-s>\beta s$ block boundaries. Each nominal block has either one
odd input in two steps or two in three steps. Its first nominal odd
input $x$ gives the boundary phase
$$
                    \theta=\{\log_2(x/m)\}/\beta\in[0,1).
$$
A cut with $x\le4m$ is usable. The actual value at such a cut is
$y=2m(3/2)^\theta$. Usable cuts in one least period have distinct
values. The nominal odd inputs between two usable cuts are exactly
the actual odd inputs there, by their time ordering. This is true
even with unusable cuts inside.

Set
$$
 P=643173071355,\quad Q=2^{40},\quad U=10^7,\quad f=680,\quad
 E=\lceil1441Q/10000\rceil .
$$
By the [phase estimates](Cycle-phase-pair.md), $P/Q<\beta<(P+1)/Q$.
In the window $-n\le i\le f+1$, $1\le n\le f$, let $S_i$ count
the nominal odd steps from the reference cut 0 to cut $i$, signed
for negative $i$. Then
$$
 \theta_i=\theta_0+S_i-iQ/P+\epsilon_i,\qquad |\epsilon_i|<U/P,
$$
since $(f+1)(Q/(P(P+1))+2/2^{71})<U/P$.

Call an odd input above $4.42m$ an outlier. For now exclude outliers
in the nominal blocks indexed $-n$ through $f+1$. An input in
$(4m,4.42m]$ has fractional log height at most $\log_2(221/200)$,
which is below $1441/10000$ by integer exponentiation. It must
be the first odd input of its block, since the second has fractional
log height at least $\beta$. The phase at this block is below $E/P$.

## 2. A schedule shared by a whole interval

Use $\theta_0\in[l/P,h/P)$, $w=h-l$, with
$$
 E+U\le l<h\le P-U,\qquad w+E+2U\le0.29P.
$$
Mark cut $i$ when
$$
                 l-E-U<iQ\bmod P<h+U.
$$
At every unmarked cut the phase lies above $E/P$, and
$S_i=-\lfloor(l-iQ)/P\rfloor$. Indeed the shifted interval
$(l-U,h+U)-(iQ\bmod P)$ stays within $(E,P)$ after possibly
adding $P$. Thus these cuts are usable. Adjacent marks are
impossible since $\min(Q\bmod P,P-(Q\bmod P))>0.29P$.

This separation also explains the range of the method. For a
general threshold $R$ near four we can replace $E/P$ by any
sufficiently accurate upper bound on $\log_{3/2}(R/4)$. As the
arc width and error allowances go to zero, this test for separation
requires $\log_{3/2}(R/4)<2-1/\beta$, or $R<4.5$. Counting enough
visits and eliminating their differences still require separate
checks at the chosen $R$.

Choose $-n$ and 0 unmarked. Starting at each, consume a single
block if its right cut is unmarked, otherwise two blocks, ending
at the next unmarked cut. End the past at zero, and the future
at $f$ or $f+1$. Call each such piece a unit. The program checks
the difference of the endpoint counts $S_i$ for each unit.
For a double unit this is always three. It therefore has length
five and nominal block lengths $2,3$ in some order.

The allowable decision words use 1 for odd and 0 for even.
For a unit of length $L$ with $t$ odd steps write
$T^L(y)=(3^t y+C)/2^L$. The following lists suffice.

| $L$ | $t$ | Words | Corresponding $C$ |
|---:|---:|---|---|
| 2 | 1 | 10, 01 | 1, 2 |
| 3 | 2 | 110, 101, 011 | 5, 7, 10 |
| 5 | 3 | 10110, 10101, 10011, 01110, 01101, 01011, 11010, 11001 | 29, 37, 49, 38, 46, 58, 23, 31 |

For an interior usable cut, concatenate the two single lists in
both orders. For an unusable interior cut the phase is below
$E/P<0.25$. The phase equation, with $1.70<1/\beta<1.71$,
forces one nominal odd input in the preceding block and two in the
current block.
As in the [shifted decision table](Cycle-phase-refine.md), §1,
the high input is one step before its cut. Its predecessor must
be the first decision of the length-two block. The second odd
input in the length-three block can occur at its second or third
step. This gives 11010 or 11001, both already included.

## 3. A forced difference

Let $V$ be the product of the list sizes in the past, and $o$
the sum of its odd counts. Put $K=100000$ and assume
$H_{4.42}\le s/K$. For a fixed outlier, the references it can spoil are
at shifts $-n,\ldots,f+1$ from its nominal block, with sign
reversed. By the phase equation they can occur in the chosen
arc for at most $B$ of these shifts, where $B$ is the largest
number of points
$$
                 iQ\bmod P,\qquad 0\le i<n+f+2
$$
in a closed circular interval of length $w+2U$. Translating or
reflecting the shifts does not affect this maximum. The checker
sorts the points and uses the shortest span for each cardinality.

By the [arc population bound](Cycle-phase-pair.md), §2, applied
to nominal phases, the surviving population exceeds
$$
              s\left(\frac{50000w-P}{50000Q}-\frac BK\right).
$$
The checker requires $w>P/50000$ and verifies that this expression
is at least $V$ using the lower bound for $s$ in each range. Two
surviving references must then share the same actual past word.
Subtract their affine formulas over that word. Since two is
invertible modulo $3^o$, their positive difference is $d=3^o k$.
For $m<C_0$, the diameter estimate in the same phase proof gives
$$
         1\le k\le
         \left\lfloor\frac{812 C_0 w(2P+h)}{2000P^2\,3^o}\right\rfloor.
$$

We use the [determinant ranges](Cycle-height-improve.md), §4.
For neighboring fractions $u/v<\beta<a/b$ with $av-bu=1$,
$b\le s<b+v$ forces $(N-s)/s\ge a/b$. The reciprocal bound
$m<0.348/((N-s)/s-\beta)$ supplies $C_0$ from a rational upper
bound on $\beta$. The successive ranges cover all required
periods. Ranges with $C_0\le2^{71}$ are impossible. For each
remaining range the checker chooses an arc with a small upper
bound on $k$, then independently checks its properties.

## 4. Testing all possible futures

At a future unit with data $(L,t)$ replace each candidate by all
integral values
$$
                    d'=(3^t d+C-C')/2^L
$$
from the table. The two visits need not choose the same word or
the same internal order of block lengths. Their actual difference
survives every update, since both endpoints are unmarked. Even
allowing zero and both signs, the final sets are empty.

The C++ implementation uses three ways to group this calculation.

1. **Packets of units.** Group consecutive units up to total
   length $a\le13$ and write $A$ for the product of their factors
   $3^t$. For each $0\le r<2^a$, iterate the update above on the
   packet from $r$. Starting at $r+2^a j$ preserves every
   integrality test and adds $Aj$ to the outputs. Thus the
   offsets from $\lfloor Ad/2^a\rfloor$ depend only on
   $d\bmod 2^a$. The program checks that all offsets lie in $[-16,15]$
   and records them as a 32-bit mask.

2. **Progressions of candidates.** Initially $k$ runs from 1 to
   the stated upper bound, and the starting differences have
   stride $3^o$. Whenever the current progression has more than
   $2^a$ terms, split its indices by residue modulo $2^a$. In
   each class the packet need only be evaluated on the first
   term. Its other outputs are translations by multiples of the
   old stride times $A$. An empty set eliminates the whole class.
   Recurse on the surviving progressions. At smaller sizes test
   each remaining $k$ individually. The checker accounts for the
   number of original candidates in each eliminated class.

3. **Exact small offsets.** After $b$ future steps containing
   $c$ odd decisions let $q=3^{o+c}/2^b$. For the representative
   $k$ at this point use the integer center
   $z=\lfloor k\lfloor2^{64}q\rfloor/2^{64}\rfloor$. The error
   from $kq$ is less than two since $k<2^{63}$. Translating this
   center along a progression preserves the error, since each
   step in $k$ is $2^b$ and the stride in the differences is
   $3^{o+c}$. The current offsets $d-z$ are stored in a 128-bit
   mask with bias 64. From a packet mask of bias 16 the required
   shift is $\lfloor Ad/2^a\rfloor-z_{\rm next}+48$. The program
   adds 32 to this shift before testing its range, then undoes the
   bias and verifies that no bit was lost.

Only the low 64 bits of the centers and strides are needed.
The low 128 bits of $\lfloor2^{64}q\rfloor$ suffice to obtain
the center modulo $2^{64}$ by unsigned multiplication. In the
shift calculation, dividing a product by $2^a$ after reducing
modulo $2^{64}$ preserves at least the low 51 quotient bits.
Thus the biased shift is correct modulo $2^{32}$. Its actual
absolute value is below $2^{31}$ by the center error bound,
$|d-z|\le64$, and $A\le3^8$ for a packet. This validates the
range test on the low bits. In particular a negative biased
shift would fail the test. The local packet tables use signed
integers with checked input bounds.

## 5. Certificate

When several ranges have the same $o$ and the same forward
units, testing the largest upper bound on $k$ covers all of them.

| Check | Result |
|---|---:|
| Period ranges | 141 |
| Distinct pairs of stride and schedule | 113 |
| Initial differences covered | 2,724,511,872 |
| Largest list | 558,951,779 |
| Last block of any packet tested | 385 |

Run from the repository root with Python 3.10 or later,
assertions enabled, and a C++17 compiler supporting unsigned
128-bit integers and the count-trailing-zeros builtin.

~~~bash
python3 experiments/cycle_expanded_difference.py
~~~
