# Eight equally spaced samples on a single orbit

21 December 2026 · [Test an integer orbit](../experiments/e8_explorer.html#integer) · [Overlapping windows in Lean](../lean/ColoredCarry/WalshWindow.lean) · [Large strides in Lean](../lean/ColoredCarry/LatticeRuns.lean) · [Checks](../experiments/check_walsh_windows.py) · [Output](../experiments/walsh_window_results.json)

**An E8 criterion for the known cycle.** Fix a positive integer $x_0$ and follow the shortened Collatz map. At stride $d\ge 1$, place the eight samples

$$
                X(t)=(x_t,x_{t+d},\ldots,x_{t+7d})
$$

at the binary corners $000,\ldots,111$ in that order. Call a row a lattice row when $X(t)/\sqrt{2}\in E_8$, using [Construction A](E8-parity-cubes.md). This is the elementary check that the eight parities are the values of an affine function on the binary cube. Sixteen patterns qualify.

**A stride passes** if $2d$ consecutive lattice rows begin at some time $0\le a\le4d$. The start may depend on the stride. This takes just the first $13d$ parities.

| What happens on the orbit | Equivalent condition |
|---|---|
| It repeats | Arbitrarily large strides pass. |
| It visits $1$ or $2$ | Arbitrarily large pairs of consecutive strides pass. |

A single passing stride suffices for the first conclusion if

$$
                 3^{8d}(x_0+1)\le 2^{13d}.                     \tag{1}
$$

Two consecutive passes meeting (1) suffice for the second. For $27$, the size test holds from stride $16$. Stride $17$ only searches through time $68$. Both $18$ and $19$ find the run at time $69$. The [explorer](../experiments/e8_explorer.html#integer) displays that example and checks both conditions separately with integer arithmetic.

**Proof obligation.** Showing that such pairs occur for every positive integer is still open. A lattice run imposes a long repetition of parities. The unrestricted distribution of finite words gives no reason to expect those repetitions on a particular nonrepeating path. Sections 1 and 2 quantify this limitation. Sections 3 and 4 extract a return precision and a slice lower bound from a single Walsh coordinate. The [defect tensor](Window-defects.md) allows failed rows and gives a criterion for reaching the known cycle under simultaneous real and divisibility errors.

## 1. What the overlap costs

Allow the more general integer numerator orbit $2x_{t+1}=3^{a_t}x_t+qa_t$, $q$ odd, $a_t=x_t\bmod 2$. Set

$$
     y_t=x_t-x_{t+4d},\qquad F_t=\sum_{j=0}^3 x_{t+jd}.
$$

For **any** integer stream and $T\ge 2d-1$, the following are equivalent.

* $X(t)/\sqrt2\in E_8$ for $0\le t\le T$.
* $F_t$ is even for $0\le t<d$ and $y_t$ is even for $0\le t\le T+3d$.

Indeed, a row is affine precisely when the first four bits have even weight and the last four equal them or their complement. Equivalently, $F_t$ is even and $y_t,y_{t+d},y_{t+2d},y_{t+3d}$ have equal parity. Comparing rows $t$ and $t+d$ gives $y_t=F_t-F_{t+d}$ even. This works through $t=T-d$, including one full set of residues modulo $d$. Their rows propagate evenness to every remaining sampled difference. Conversely the same identity propagates the first $d$ face conditions, proving the claim. See `row_code` and `overlap`.

At $T=2d-1$ we have a parity match of length $5d$ between the orbit and its shift by $4d$. On two copies following equal branches, the difference is multiplied by $1/2$ or $3/2$. Thus for all $N$,

$$
       2^N\mid y_0\quad\Longleftrightarrow\quad
       y_i\equiv0\pmod2\quad(0\le i<N).                         \tag{2}
$$

This is `gap_prefix`. It uses the oddness of $q$ and requires no periodicity.

**Counting the constraint.** A length $L$ parity word specifies one residue of the initial state modulo $2^L$. Indeed (2) for two arbitrary starts gives injectivity, hence bijectivity by counting. For $T=2d-1$, the $9d$ bits of the observed interval are $4d$ bits repeated, with a final prefix. Each of the $d$ disjoint first faces has one independent parity condition. The admissible words therefore have dimension $3d$ over $\mathbb F_2$. This gives probability $2^{-6d}$ at a fixed offset, and at most $(4d+1)2^{-6d}$ for a passing stride in a complete residue system modulo $2^{13d}$. Once a particular seed has reached the known cycle, **every** sufficiently large stride passes. The limits in seed range and in stride have different effects.

The overlap length is sharp. Among bits indexed $0$ through $9d-1$ take ones just at $d-1+jd$ for $4\le j\le7$. The rows through $2d-2$ are affine. At $2d-1$ the first four bits have odd weight. Already $y_{d-1}$ is odd. The prefix bijection realizes this example with a positive integer seed.

## 2. From a match to a period

Assume now $x_0,q>0$. In (1) replace $1$ by $q$. Every shortened step satisfies

$$
            x_{t+1}+q\le \tfrac32(x_t+q).
$$

If a run starts at time $a\le4d$, (2) applied there makes $x_a-x_{a+4d}$ a multiple of $2^{5d}$. Under (1), for every $i\le8d$,

$$
      0<x_i<x_i+q\le(3/2)^{8d}(x_0+q)\le2^{5d}.
$$

The two states coincide. This proves `LatticeRuns.period`. Equivalently, having a run **without** this return forces $x_0+q>(8192/6561)^d$. Since $8192>6561$, (1) holds eventually for any fixed starting data. A crude explicit sufficient condition is $d\ge5(x_0+q-1)$ by the binomial inequality.

For the converse to periodicity, after a return choose any sufficiently large multiple $d$ of the period. The sampled rows on the tail are constant. In fact a period dividing $2d$ also suffices, since alternating rows are affine. If two consecutive strides pass above the threshold, from time $4(d+1)$ on we have periods $4d$ and $4(d+1)$. Comparing their endpoints gives a return after four steps. For $q=1$, the only positive solutions are $1$ and $2$. For example, among the sixteen four-bit itineraries, only the two alternating words give positive integral solutions of the closing equation. The Lean lemma `four_steps` checks this directly by splitting the four branches. Conversely, once the known cycle is reached, every row thereafter is constant or alternating, for every stride.

**Which strides can pass on another cycle?** Let $P$ be the least period of the eventual cycle. Apart from finitely many strides the passing set consists of exactly the multiples of one integer $m$.

| Eventual cycle | $m$ |
|---|---:|
| $P$ odd | $P$ |
| $P\equiv2\bmod4$ | $P/2$ |
| $4\mid P$, every sum of four parities spaced by $P/4$ is even | $P/4$ |
| $4\mid P$, at least one such sum is odd | $P/2$ |

Necessity starts with $P\mid4d$, and $P\mid2d$ suffices as above. In the remaining case $P=4m'$ and $d$ is an odd multiple of $m'$. Then the four samples on the cycle visit all rotations by $m'$, possibly in reverse order. Their bits are repeated in the next four samples. The face condition depends just on the time modulo $m'$. The first $d$ starting times in the run cover every residue. Conversely if all faces pass, begin at the entry time for sufficiently large $d$. This proves the table on paper.

The size or length condition matters. On the period-nine rational orbit starting at $1000/431$, the parity word is `000110011`. Rows at steps one and two are `00110011` and `01100110`, both affine. There is no return after four steps. The [checks](../experiments/walsh_window_results.json) recorded 61 such early matches in 28,676 tests on positive marked cycles through period ten, with $1\le d\le2P$. Every exception had $5d<P$ and failed (1).

## 3. One Walsh coordinate gives the exact precision

Use $v_2(0)=\infty$. Write $\chi_h(j)=(-1)^{h\cdot j}$ using binary labels. Use any $h$ with high bit one, from $100$ through $111$. With $\sigma=\chi_h(1)$ and $\tau=\chi_h(2)$, the **unscaled** signed sum is

$$
 R_t=\sum_{j=0}^7\chi_h(j)x_{t+jd}
    =y_t+\sigma y_{t+d}+\tau y_{t+2d}+\sigma\tau y_{t+3d}.
$$

These offsets $0,d,\ldots,7d$ differ from the [three-axis grids](Walsh-switches.md) on the period-120 examples. We assume no missing three-way interaction and allow repeated states.

Set $w=v_2(y_0)$. For any $t$ such that $w\ge t+3d$ one has

$$
                   v_2(R_t)=w-t-3d.                              \tag{3}
$$

For finite $w$, (2) implies $v_2(y_i)=w-i$ through $i=w$. The last summand has strictly smallest valuation. For infinite $w$ the two trajectories coincide and every summand is zero. This is `readout`, formalized via divisibility at every precision.

Under the lattice hypothesis of §1, (3) holds simultaneously at every observed time and all four upper labels. Hence **one exact zero** in any of these positions is equivalent to $x_0=x_{4d}$. With $d=1$, two consecutive lattice rows and one such zero force a positive Collatz start into $\{1,2\}$ at once (`known_cycle`). A single lattice row can mislead. From $60$ the eight states $60,30,15,23,35,53,80,40$ have affine parity and coefficient $101$ zero, but $x_4=35$ and the next row leaves the lattice.

### No lattice assumption

Even without affine parity, for $T\ge4d$ and $b\ge2$,

$$
  2^b\mid R_t\quad(0\le t\le T)
      \quad\Longleftrightarrow\quad
  2^{T+3d+b}\mid x_0-x_{4d}.                                    \tag{4}
$$

In particular all $4d+1$ sums from time zero through $4d$ are zero exactly when the orbit returns at $4d$.

To prove (4), suppose first that the sums are divisible by four. Write $E_t=x_t-x_{t+8d}=y_t+y_{t+4d}$. Expansion gives

$$
 R_t-\sigma R_{t+d}=
 \begin{cases}
   2y_t-E_t,&\tau=1,\\
   E_t-2y_{t+2d},&\tau=-1 .
 \end{cases}
$$

Thus $E_t$ is even through $3d$. By (2) at lag $8d$, $4\mid E_t$ for $0\le t<3d$. The identity gives $3d$ consecutive even $y$'s, beginning at $0$ or $2d$. Evenness of $R_t$ extends them backward to $0$ and forward through $T+3d$, since any three of the four parities determine the fourth. Now apply (3) at $T$. For the converse the right side of (4) gives (3) through $T$ immediately. See `four_prefix`, `precision` and `exact_return`.

**Why the last row matters.** At $d=1$, $h=111$, start $715$ gives $-1616,-512,-64,-800,823$. The first four sums are divisible by four while $715-x_4=-493$ is odd. For all four labels the following parity templates give analogous examples.

| Label | Positive seed for $d=1$ | First eleven parities |
|---|---:|---|
| $100$ | 167 | `11101101111` |
| $101$ | 192 | `00000011000` |
| $110$ | 598 | `01101010011` |
| $111$ | 715 | `11010001110` |

For any $d$, place the eleven bits at $d-1+jd$ for $0\le j\le10$, with all other bits below $11d$ zero. Choose the bit at $11d$ to make the row at $4d$ odd in total. Write $A_t$ for the corresponding Walsh sum of the parity bits. From the table, $A_t$ vanishes modulo four through $4d-2$ and is two modulo four at $4d-1$. For $q=1$, $x_i\equiv a_i+2a_{i+1}\pmod4$ on both branches. Thus $R_t\equiv A_t+2A_{t+1}\pmod4$ vanishes through $4d-1$ while $R_{4d}$ is odd. The gap $y_0$ has valuation below $7d+1$ since the bits in the template differ at some lag-four pair among the first seven comparisons. Consequently $T=4d$ is sharp uniformly at $b=2$. This example concerns congruences. It does not establish optimality of the exact-zero cutoff.

## 4. A tensor on the observed time sums

For finite $w\ge3d$, choose any $0\le c\le w-3d$ and put $e=w-3d-c$. By (3) the $e+1$ values $R_t/2^c$ through $e$ are integral, all even until the last one is odd. Prescribe

$$
  Z_{ijk}=R_{i+j+k}/2^c\bmod2,\qquad i+j+k\le e,
  \qquad 0\le i,j,k\le e.
$$

By the [simplex lemma](../lean/ColoredCarry/DelaySums.lean), **every completion** has slice rank $e+1$. The lower bound is `WalshWindow.tensor`. Slicing along one index gives the upper bound. The corresponding minimum equilateral aggregate wire cost, allowing integral lifts of this prescribed simplex, is $\tfrac32\log_2(e+1)$ by the [same argument as at a switch](Walsh-switches.md#3-an-exact-cost-at-two-different-primes). If $c>0$ division is part of the observation and takes place **before** reduction. There is no assertion that dividing an arbitrary lift preserves its rank.

**Odd factors.** At every odd modulus $M>1$ dividing $y_0$, the zero tensor matches the same normalized integers throughout the observed simplex. Indeed $2^iy_i$ is $y_0$ times a power of three through $i=w$, so each $y_i$ retains every odd divisor of $y_0$. So do the sums and their quotients by powers of two. One can restart at any later $j\le e$ with $y_j$ in place of $y_0$, shrinking the last observed sum to $e-j$. Every common odd step before $j$ supplies another factor of three. This yields a comparison at two primes directly on the orbit. The proof of `odd_divisor` checks retention of all odd divisors.

For $x_0=1171$, $q=d=1$, $h=111$, the gap is $1171-659=512$, so $w=9$.

| $t$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $R_t$ | $-832$ | $-672$ | $720$ | $504$ | $-468$ | $-378$ | $405$ |
| $v_2(R_t)$ | 6 | 5 | 4 | 3 | 2 | 1 | 0 |

The first six rows lie in the lattice. At $c=0$ the first odd sum is at step six and the simplex forces seven slices. At $c=1$ we only use steps zero through five and force six slices. Now take $c=0$ and restart at $j=2$. The gap is $2636-1484=1152=2^7\cdot9$. The five remaining sums $720,504,-468,-378,405$ all vanish modulo nine. Only the last is odd. The minimum aggregate costs for this simplex are therefore zero modulo nine and $\tfrac32\log_2 5$ modulo two. No hypothesis about a cycle or a parity mask switch enters the comparison.

## 5. Scope and reproduction

The [Lean code](../lean/ColoredCarry/LatticeRuns.lean) proves the size implication and the two unbounded-stride equivalences (`period`, `repeat_iff`, `consecutive`, `known_iff`). [WalshWindow](../lean/ColoredCarry/WalshWindow.lean) verifies the overlap criterion, the precision statements, the odd divisibility and the slice lower bound. The counting argument, the stride table, sharpness constructions and wire-cost translation are paper arguments.

Run `python3 experiments/check_walsh_windows.py` from the repository root. The program checks all upper labels on the first 8,192 positive starts at stride one, 1,965 marked primitive rational words through length ten at strides one through four, 224 prescribed match lengths and both short-cutoff constructions through stride 32. It checks the large-stride criterion on 514 integer starts. At stride one, 128 of the 8,192 starts have two initial lattice rows. Only 16 pass all five modulus-four tests for each fixed label. This agrees with §§1 and 3.

The target complements the [carry-window approach](Carry-window-tensors.md). Here the evidence needed for a return is explicit and very sparse. There is no argument forcing its occurrence. A bound on the cost of the full ordered carry tensor could detect a more general dependence without specifying in advance which rows have to lie in the lattice.
