# Where the power transfer meets the cycle minimum

Consider a hypothetical nontrivial positive integer Collatz
cycle. Count one halving per step of the shortened map $T$.
Let $m$ be the minimum, $M$ the largest odd state, $s$ the
number of odd states and $N$ the number of halvings in one
least period. We use $m\ge2^{71}$ as an explicit hypothesis,
consistent with [Barina's verification](https://doi.org/10.1007/s11227-025-07337-0).

## An example with two small numbers

The following is a single integer trajectory. Take
$155=5\cdot31$ and $275=5^2\cdot11$. The first row leads
directly into the second.

| Start | Step 1 | Step 2 | Step 3 | Step 4 |
|---:|---:|---:|---:|---:|
| 275 | 413 | 620 | 310 | **155** |
| 155 | 233 | 350 | 175 | **263** |

Both start with two trailing binary ones. The first falls
at step four, while the second stays above its start. Now
$155^{15}\equiv275\equiv83\bmod192$. Thus the power copies
the first row's four decisions. Its differences from the
first row modulo 31 are $4,6,9,20,10$ at steps zero through
four. None vanish. At step four $275$ reaches the multiple
of 31 given by $(9\cdot275+5)/16=155$, while the power reaches
a value congruent to 10 modulo 31.

Since $155\equiv20\bmod27$ and $155\equiv3\bmod8$, the
[lifting argument](Cycle-minimum-return.md) lets the exponent
vary to copy the first row to any binary and ternary precision.
This example illustrates the arithmetic independently of the
cycle hypotheses. The path starting at $155$ first goes below
it at shortened step 40, where it reaches $122$.

## A split on one cycle

The [arbitrary-depth argument](Cycle-depth-growth.md) applies if
$s\le2^{16384}$ or $m<2^{16500}$. Two odd states $x,y$ on the
same cycle have the same number $d\ge2$ of trailing binary ones.
One can be chosen on the initial ascent from $m$. For some
$t<N$, $x$ survives through step $t$, $y$ first drops at $t$,
and an odd power $x^u$ copies the first $t$ decisions and the
first drop time of $y$. The base can also be taken to be $m$
if we compare the two starts after an initial run of odd steps.

If the falling state lies at a height from which it can return
exactly to the minimum, there need be no contradiction.
The [return calculation](Cycle-minimum-return.md) gives an
example at the level of integer segments. Its four-step drop
returns to $m$ exactly, the binary and ternary power tests
hold to every prescribed precision, and the segment can be
made arbitrarily long. It eventually falls below $m$.
The [position theorem](Cycle-target-position.md) describes
which small endpoints force this kind of incoming segment on
a cycle of bounded height.

## A prime-power disagreement that persists for arbitrarily many steps

**Corollary.** Suppose $M\le4m$ and either $s\le2^{16384}$
or $m\le2^{32781}$. There are fixed odd states $u,z$ on the
cycle, and a fixed prime power $p^e\mid u$ with $p\ge5$, with
the following property. Given any $L\ge5$, $K\ge2$, there is
a positive odd $j$ such that
$$
 u^j\equiv z\pmod{2^L3^K},
 \qquad
 T^i(u^j)\not\equiv T^i(z)\pmod{p^e}
 \quad(0\le i\le L).
$$
Here $u$ survives through step four, while $u^j$ and $z$ first
drop at step four. The exponent $j$ can change with $L,K$.
In particular the binary and ternary agreement can extend
through any prescribed number of turns starting at $z$.

**Proof.** By [the two-sided count](Cycle-four-band.md), the
hypotheses give $s<2^{128}$. Apply the first row of the
[binary and ternary extension](Cycle-ternary-extension.md).
It supplies the power match for $u\equiv11\bmod16$,
$z\equiv19\bmod32$ with $u\equiv z\bmod3$.
The two four-step words are $1101$ and $1100$ respectively.

Let $g=\gcd(u,z)$. Both inputs are coprime to six. Their
difference is a nonzero multiple of $24g$ because it is
divisible by eight, three and $g$. Consequently
$$
 24g\le |u-z|\le 3m,\qquad
 \min(u/g,z/g)\ge8.
$$
The two quotients are units modulo six. Neither can equal
9 or 10, so each is at least 11. In particular some prime
$p$ has $e=v_p(u)>v_p(z)$. It is fixed before choosing $j$.
For every positive $j$, $v_p(u^j-z)=v_p(z)<e$.

Equal inputs modulo $2^L$ follow the same $L$ decisions. If
$k_i$ of the first $i$ decisions are odd, subtraction gives
$$
 2^i\big(T^i(u^j)-T^i(z)\big)=3^{k_i}(u^j-z).
$$
The valuation at $p$ is unchanged, proving the corollary.
In fact $v_p$ of the difference is constant for *every*
$p\ge5$ throughout those shared decisions. The mismatch
need only occur at a prime power. A prime itself could
divide both $u$ and $z$.

The same argument works for any row of the extension theorem
with its own hypotheses, using $24g\le(R-1)m$ and $R\le4.8$
to get $u/g>6$. For the initial ascent in the arbitrary-depth
theorem there is a related bound. Let $a=T^h(m)$ be its
chosen endpoint and $b$ the other state. Since both have
depth $d$, their difference is a multiple of $2^{d+1}$.
For every positive odd $v$,
$$
 T^h(m^v)\equiv a\pmod m,\qquad
 2^{d+1}\gcd(m,b-a)\le |b-a|\le M-m .
$$
Indeed the first $h$ decisions are odd in both readings,
and $m$ is odd. Thus when $M<(1+2^{d+1})m$ a fixed prime
power dividing the minimum separates $T^h(m^v)$ from $b$
even if their next $t$ decisions agree. As before the
disagreement persists through those decisions.

**Why closure remains open.** At $L=N$ we have $T^N(z)=z$.
The difference identity then reads
$$
 T^N(u^j)-z=\frac{3^s}{2^N}(u^j-z).
$$
The scaling factor is a unit at $p$. The prime-power mismatch
is therefore compatible with exact closure of $z$.
No premise requires the powered integer to be a cycle member.
A contradiction would need an additional reason for the
difference to vanish modulo $p^e$, or a genuine drop below $m$.

## The remaining range for bounded heights

Under $m\ge2^{71}$ and either $s\le2^{16384}$ or
$m\le2^{32781}$, a cycle with $M\le4m$ must meet all of these
requirements.

* The [phase count](Cycle-phase-pair.md) together with the
  [long-period estimate](Cycle-four-band.md) leaves only
  [31 candidate pairs](../experiments/cycle_phase_pair.csv)
  $(s,N)$, all with $s<2^{76}$. Each has a strict upper bound
  on $m$ in the third column.
* [Packing at both ends](Cycle-height-packing.md) requires
  more than $s/4000$ odd visits above $3.65m$.
* The power and prime-power conditions above hold on the
  same cycle.

The count of surviving pairs is specific to these tests.
There is no existence assertion for any pair. For larger
heights the [frequency bounds](Cycle-four-band.md) quantify
how often visits above $4m$ are needed at long periods.
Section 7 there also gives an asymptotic restriction, without
an explicit starting point.

## Reproduction

Use Python 3.10 or later from the project root with assertions
enabled. The first command checks the earlier drift estimate.
The other seven check the new arithmetic or examples. The
proofs connecting the inequalities are given in the notes.
These are research arguments with computational checks and
have not been formalized in Lean.

~~~bash
set -e -o pipefail
python3 experiments/cycle_visit_count.py
python3 experiments/cycle_depth_growth.py
python3 experiments/cycle_four_band.py
python3 experiments/cycle_phase_pair.py | cmp - experiments/cycle_phase_pair.csv
python3 experiments/cycle_height_packing.py
python3 experiments/cycle_minimum_return.py
python3 experiments/cycle_target_position.py
python3 experiments/cycle_ternary_extension.py
~~~
