# Predicting a change of masks from one Walsh coordinate

21 December 2026 · [Parity lattice](E8-parity-cubes.md) · [Grid hypotheses in Lean](../lean/ColoredCarry/ParityGrid.lean) · [Switch theorem](../lean/ColoredCarry/WalshSwitch.lean) · [Explorer](../experiments/e8_explorer.html) · [Tests](../experiments/check_walsh_switches.py) · [Output](../experiments/walsh_switch_results.json)

At a switch of parity masks on an eight-state cube, **one nonzero
Walsh coordinate gives the exact time to the first new direction**.
This strengthens the exclusion of a single next mask. It works both
for the sum and for the difference of opposite points.

### A worked switch

Open the [explorer](../experiments/e8_explorer.html) with its initial
settings. Use the [period-120 example](Primitive-frequency.md#4-an-actual-visit-to-the-parity-lattice)
with missing coordinate $h=111$. At time zero the mask changes from
$S=101$ to $T=110$, reading cyclically. The shifted Walsh vector is

$$
   v=(855086500,0,0,0,40595184,-45528700,-23260125,0).
$$

The zeros at $111,010,001$ are forced. The coordinate at
$C=h\oplus S\oplus T=100$ is
$40\,595\,184=2^4\cdot2\,537\,199$.
Thus for four steps the only possibilities are $000,101,110$.
At time four the mask must leave that list. The observed masks are

$$
            110,\quad110,\quad101,\quad101,\quad\boxed{100}.
$$

The rank test for the three-time tensor and the computation above
use the same numerator trace. Changing the modulus in the cost
test leaves this calculation on the actual integers unchanged.

## 1. Timing theorem

Use eight scalar numerator trajectories with the same positive odd
$q$, and the [profile hypotheses](E8-parity-cubes.md#3-what-survives-one-step)
at every step. For each time write the parity sign as
$\epsilon\chi_M$ with $\chi_M(u)=(-1)^{M\cdot u}$ and
$M\ne h$, and put

$$
 v=W(2x+q)/8,\qquad v_h=0,\qquad
 2v'_j=2v_j-\epsilon v_{j\oplus M}+q[j=0].
$$

Here $h$ is a fixed nonzero index. For a missing third mixed
difference the hypotheses follow on a cube in the larger grid of
the parity note. We also allow $h=011$ when these profile conditions
are available separately. All indices are in $\mathbb F_2^3$.

Ignore zero masks to find a switch $S\to T$ with $S\ne T$.
Now start time at the occurrence of $T$ and **count every step**,
including constant masks. Suppose the eight states are distinct there.
Write

$$
 U=\{0,S,T,S\oplus T\},\qquad
 C=h\oplus S\oplus T,\qquad d=v_C(0).
$$

Then $h\notin U$, $d$ is nonzero and even, and for every $m\ge0$

$$
 \begin{aligned}
 2^m\mid d
 &\quad\Longleftrightarrow\quad M_i\in U
                              \quad(0\le i<m)\\
 &\quad\Longleftrightarrow\quad M_i\in\{0,S,T\}
                              \quad(0\le i<m).
 \end{aligned}                                                   \tag{1}
$$

Thus the first index outside $U$ is $e=v_2(|d|)$. In particular,
even allowing intermediate repetitions and constant steps, the
first different nonzero mask after $T$ cannot be $S\oplus T$.

### Three zeros and four distances

At time zero the previous mask forced the zero at $h\oplus S$.
It persists across constant steps. The present mask forces a
zero at $h\oplus T$. Neither index is $h$ or zero. Since only
$v_T$ is odd, $T\ne h\oplus S$, proving $h\notin U$.
The three zeros on $w=Wx/4$ cut the integer $D_5$ section of
$E_8$, with $2\cdot5\cdot4=40$ roots. There may be further zeros.
The shift $v=w+qe_0$ leaves these three coordinates unchanged.

There is a unique nonzero $\nu$ perpendicular to $S,T$. On the
coset $h+U$ the characters take value $-1$ at $\nu$.
Only coordinate $C$ in this coset can be nonzero.
By Walsh inversion, for all corners $u$,

$$
             x_u(0)-x_{u\oplus\nu}(0)=d\,\chi_C(u).           \tag{2}
$$

So $d$ is nonzero by distinctness. At time zero each such pair
has equal parity since $T\in U$, so $d$ is even.

### Why the timing is exact

At any time the members of each pair have equal parities if and
only if $M_i\in U$. While their parities agree, the difference
is multiplied by $1/2$ or $3/2$. Thus all four differences lose
one factor of two per step and retain their signs. Their first
odd values occur simultaneously at time $e$. Moreover

$$
 v_C(i)=\tfrac18\sum_u\chi_C(u)
             (x_u(i)-x_{u\oplus\nu}(i))
$$

keeps the original sign up to and including time $e$.
A mask $S\oplus T$ would force this very coordinate to vanish
because $h\oplus(S\oplus T)=C$. This proves (1).

The formal theorem [`WalshSwitch.after_switch`](../lean/ColoredCarry/WalshSwitch.lean)
includes arbitrarily many intervening constant steps and proves
both equivalences. [`ParityGrid.Table.trajectory`](../lean/ColoredCarry/ParityGrid.lean)
derives the masks and the three-value test from the positive grid
with $h=111$. These proofs use no assumption of periodicity.
For a finite segment one needs the profiles far enough to apply
the update, including the step beyond the last mask tested.

## 2. The mask at exit

Here is a further consequence on paper. Among times $0,\ldots,e-1$
let $n_J^+,n_J^-$ count uses of a mask $J$ with polarity $+1,-1$.
Set $N_J=n_J^++n_J^-$ and

$$
 A_J=(3^{n_J^-}+3^{n_J^+})/2,\qquad
 B_J=(3^{n_J^-}-3^{n_J^+})/2\qquad (J=S,T).
$$

The value $3^{\text{odd steps at }u}$ over the interval equals
$3^{n_0^-}(A_S+B_S\chi_S(u))(A_T+B_T\chi_T(u))$.
Indeed when the character is positive, it is the negative polarity
that gives an odd input, and vice versa. Multiply (2) by this
factor and divide by $2^e$. Orthogonality now gives the following
four coordinates at exit, with $D=3^{n_0^-}d/2^e$ odd.

| Coordinate | Value at time $e$ |
|---|---|
| $C$ | $D A_S A_T$ |
| $C\oplus S$ | $D B_S A_T$ |
| $C\oplus T$ | $D A_S B_T$ |
| $h$ | $D B_S B_T$ |

Thus **at least one of the two masks has equal counts of the two
polarities**. Indeed $v_h=0$ forces one $B_J=0$. Reducing powers
of three modulo four, $A_J$ is odd exactly when $N_J$ is even
and $B_J$ is odd exactly when $N_J$ is odd. By the unique odd
coordinate rule,

$$
         M_e=C\oplus (N_S\bmod2)S\oplus(N_T\bmod2)T.         \tag{3}
$$

This identity uses a profile also at time $e+1$. The counts in
(3) concern the intervening masks. The time $e$ in (1) is already
known at the switch.

### A rule for three successive runs

Delete constant masks, then group repetitions into runs.
Let $S,T,R$ be three consecutive run labels. If $R=S$, the second
switch again forces the four distances in (2) to have one magnitude.
During the $T$ run, constant steps act uniformly. Comparing levels
of the two $T$ signs gives $n_T^+=n_T^-$ for that run.
Otherwise the first $R$ is precisely the exit by (1). Applying
(3) with no intervening $S$ gives

$$
 \begin{array}{ll}
 \text{odd run length of }T &\Longrightarrow R=h\oplus S,\\
 \text{even run length of }T &\Longrightarrow R=S
                              \ \text{or}\ R=h\oplus S\oplus T .
 \end{array}                                                  \tag{4}
$$

Thus once two masks and the parity of the next run length are
specified, there are at most two possible continuations. This is
a restriction on the signs of a **particular cube**. It does not
give a bound on how many different cubes an orbit can visit.

## 3. An exact cost at two different primes

This gives a small experiment in **arithmetic tensor geometry on
the same eight trajectories**. Fix a corner $u$ and write

$$
            z_i=x_u(i)-x_{u\oplus\nu}(i),\qquad 0\le i\le e .
$$

Set $R=e+1$. At three sites of a unit equilateral triangle put
time indices $0\le i,j,k<R$ and require an integral model $Z$ to
satisfy only

$$
             Z_{ijk}\equiv z_{i+j+k}\pmod M
                       \qquad(i+j+k\le e).                   \tag{5}
$$

Even the entries above this simplex with the same sum may be chosen
independently. In the [aggregate wire cost](Sums-of-delays.md#1-model-and-lower-bound)
with zero bits for a zero model we have

$$
 \begin{aligned}
 \min \mathcal C(Z)&=\tfrac32\log_2 R&&\text{if }2\mid M,\\
 \min \mathcal C(Z)&=0&&\text{if }M>1\text{ is odd and }M\mid d .
 \end{aligned}                                               \tag{6}
$$

The second case **always includes three**. For the step of mask $S$
preceding the switch, take a pair both of whose entries are odd.
It exists since $S$ is nonconstant and $\chi_S(\nu)=1$. After the
step their difference is divisible by three. During intervening
constant masks this divisibility persists. By (2), $3\mid d$.
Now each $2^i z_i$ is a signed multiple of $d$ through $i=e$, by
the successive common branches. Hence every allowed odd divisor
kills all observed entries.

At two, (1) makes **every** $z_i$ even up to but excluding $e$,
with $z_e$ odd. Thus a model for even $M$ has zeros below the
last observed sum and ones on it, after reduction modulo two.
Any such three-way array has slice rank $R$ over that field.
Moreover any integral output with this reduction needs at least
$R$ slices in characteristic zero, even when the local maps have
denominators.

To prove both assertions, suppose $a<R$ slices separate site $k$.
Contract their separate vectors against a nonzero vector supported
on $0,\ldots,a$ that kills them. For algebraic maps, take a common
number field and rescale the vector at a place above two so its
entries are integral there, with at least one unit. Reduce the
**contracted matrix**, which is integral at this place since the
output and the contracting vector are. Let $l$ be the largest
surviving index of the vector. Terms of larger index all disappear.
The square on rows and columns $0,\ldots,e-l$ has zeros for
$i+j<e-l$ and nonzero entries on $i+j=e-l$. Its determinant is
nonzero. Thus the other slices number at least $R-l\ge R-a$.
The same contraction directly over the field handles the first
assertion. The [slicing bound on wire products](Sums-of-delays.md#1-model-and-lower-bound)
gives the lower cost in (6). Extend $z$ by period $R$ and apply
Fourier inversion to $z_{(i+j+k)\bmod R}$. This integral output
uses $R$ simple terms, giving equality. The same equality holds
for exact agreement on the simplex, and if all four pairs are
retained with the pair label grouped into one site.

**Example.** In the opening example $\nu=111$, so the pair from
corner zero has time offsets 0 and $60+40+24\equiv4\bmod120$.
The five observed differences are

$$
 (40\,595\,184,\ 60\,892\,776,\ 30\,446\,388,\ 45\,669\,582,\ 22\,834\,791).
$$

All vanish modulo nine. At two they cost $\tfrac32\log_2 5$ bits.
The [formal result](../lean/ColoredCarry/SwitchTensor.lean)
`tensor_at_switch` proves the nonzero separation, divisibility by
three and, for **every corner**, the full slice lower bound over
$\mathbb F_2$ for all completions. The characteristic-zero transfer
and upper constructions are on paper. The simplex lemma in
[DelaySums.lean](../lean/ColoredCarry/DelaySums.lean) works over any field.

If the cube consists of shifts of one cyclic sequence, (5) is
obtained by an **integer restriction** of its three-time tensor.
Group the two selected phase shifts into a difference of rows at
one site. Thus the minimum cost at every even modulus for the
original cyclic tensor is at least $\tfrac32\log_2(e+1)$ as well.
Equivalently the trace's recurrence order modulo two is at least
$e+1$. Its difference between the two phases has a nonsingular anti-triangular
minor of that size. The vanishing modulo three holds on the
restriction and does not assert vanishing of the original tensor.
This distinction prevents a spurious global saving.

## 4. Exact checks and a finite odd run

```bash
python3 experiments/check_walsh_switches.py | diff -u experiments/walsh_switch_results.json -
```

For each of the 18 rational cycles at period 120 the program chooses
either nonzero level on the three-point axis and each of four on
the five-point axis, with base levels zero. It examines all 120
times with cyclic wrap. The [outputs](../experiments/walsh_switch_results.json)
include the counts of $e$ and the actual masks at exit.
The test checks all four coordinates in the table, (4) and the two
prime reductions at every switch. It also checks 114 contractions
on two explicit completions of the opening example.

| Construction | Steps | Switches | Range of $e$ |
|---|---:|---:|---:|
| Both pairs split | 5,760 | 2,432 | 2–12 |
| Common on three levels | 5,760 | 2,176 | 2–16 |
| Common on five levels | 5,760 | 1,984 | 2–10 |

All 6,592 switches in this set give even waits. For an odd case, take
eight separate positive integer starts

$$
                     (64,52,38,26,13,9,15,11).
$$

With $q=1$ and $h=111$ the first four masks are
$100,010,011,100$. At time one $C=001$ and $d=6$, so the exit
takes one step and the mask is $111\oplus100=011$. At time four
the balance fails. In particular the complementary masks at times
two and three are possible because the profile **after** the latter
one is missing. These eight inputs demonstrate the local rule only.
They are neither a single period-eight cycle nor a counterexample
to the all-time exclusion.
