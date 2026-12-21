# The Fourier layer one step below the full power of two

21 December 2026 · [Cube balance](E8-parity-cubes.md) · [Lean](../lean/ColoredCarry/QuarterSpectrum.lean) · [Rank bound](Cycle-rank-certificate.md) · [Exact controls](../experiments/cycle_rank_certificate.py)

Let $x$ be a **least-period** positive numerator cycle with
$2x_{i+1}=3^{a_i}x_i+qa_i$, $q>0$ odd, $a_i=x_i\bmod 2$.
Suppose $n=4T$ and define

$$
 L_t=x_t-x_{t+T}+x_{t+2T}-x_{t+3T},\qquad
 c_t=\sum_{j=0}^3 a_{t+jT}.
$$

**Theorem.** If the number $s=\sum_{t<n}a_t$ is odd, then $L$ has
least period $2T$. In fact it suffices for even one $c_t$ to be odd.

The Fourier multiplier on a frequency $\zeta$ is
$1-u+u^2-u^3$, $u=\zeta^T$. Since $u^4=1$, it keeps precisely
$u=-1$. Equivalently the surviving active orders have two-part
$2^{v_2(n)-1}$. Every odd prime power $p^{v_p(n)}$ must be contained
in one of them. Otherwise $n/p<2T$ would be a period of $L$.
This is a restriction **within a particular layer** of the spectrum.
For example when $32$ divides the period exactly, there must be
a witness for every full odd prime power at two-part $16$.

## 1. Eight corners again

We have $L_{t+T}=-L_t$ and $L_t\equiv c_t\bmod2$. Also
$s=\sum_{t<T}c_t$, so there is an odd $L_t$.
If two starts $i<j<i+2T$ give the same $L$ and the same next $L$,
then

$$
                            4\mid c_i+c_j.                    \tag{1}
$$

Move negative terms to the other side. This gives an equality
between sums of four states, and also between the corresponding
successors. The two lists are disjoint by the least period.
Even when $j=i+T$, repetitions are within the lists only.
The [eight-corner balance](../lean/ColoredCarry/CubeParity.lean)
gives (1). Explicitly, in each parity class the sums of $2x+q$ agree
by subtracting the first equality from twice the next one. Within a
class every summand has the same odd residue modulo four. The two
counts therefore agree modulo four and agree exactly by positivity.
Neither class can have just one term per side because of disjointness.
Thus each class occurs an even number of times on each side.

A period $0<d<T$ would give (1) for all three pairs among
$t,t+d,t+2d$. The three pair sums being multiples of four forces
$c_t$ even, a contradiction. A period $T$ contradicts the sign
change of a nonzero value. A larger proper period of size less than
$2T$ would give the complementary period $2T-d<T$ by subtraction.
This proves the theorem.

Another view explains why a single odd count helps. When $c_t$ is
odd, one parity occurs just once. Its signed contribution $2x+q$
or $-(2x+q)$ is either $2L_{t+1}-L_t$ for the odd class or
$3L_t-2L_{t+1}$ for the even class. It identifies the state and
the side on which it occurs. Three disjoint quartets with the same
two values would have to use the same minority class twice.

## 2. Why the hypothesis matters

Here is a rational counterexample to the unconditional version.
For $j=0,\ldots,11$ concatenate blocks $(a,1-a,b,1-b)$, where
$a=[j\bmod4<2]$ and $b=[3\mid j]$. The word has least period $48$,
$s=24$ and reduced denominator $q=1\,134\,679$. Its active orders are

$$
                  1,\ 2,\ 3,\ 4,\ 6,\ 8,\ 12,\ 16,\ 48 .
$$

The alternating sum has only order eight and repeats

$$
                 0,\ 161616,\ 0,\ 0,\ 0,\ -161616,\ 0,\ 0 .
$$

The order 24 is absent. This example still has full order 48 on the
original trace. Run `python3 experiments/cycle_rank_certificate.py`
to reproduce the example and the positive tests. The program computes
all active orders from integer energies and checks the period again
by shifting the list.

The Lean proofs `exists_odd`, `balanced`, `half_period` and `least`
use the stated orbit conditions, including distinctness at distances
less than the period. The theorem `frequency` proves the surviving
frequency statement given an exponential expansion by $4T$-th roots
over a characteristic-zero field. The identification of full prime
powers from their orders and the subsequent rank counts are paper steps.
