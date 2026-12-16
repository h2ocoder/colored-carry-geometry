# What an integer cycle must do to close

Let $m$ be the minimum, $M$ the largest **odd** state,
$s$ the number of odd states and $N$ the number of halvings
in one least period. Use the shortened Collatz map, which
includes one halving per step. Write $H_R$ for the number
of odd states greater than $Rm$.

## Main conclusion

Assume $m\ge2^{71}$ together with at least one of
$s\le2^{16384}$ and $m\le2^{32781}$. The lower bound on $m$
may be supplied by [Barina's verification](https://doi.org/10.1007/s11227-025-07337-0).
The following are computer-assisted necessary conditions for
a positive integer cycle.

| Height | Required fraction of odd visits above it | Additional condition |
|---|---:|---|
| $4m$ | $>1/1000$ | None |
| $4.1m$ | $>1/100000$ | None |
| $4.2m$ | $>1/100000$ | $s\ge 2^{800}$ |
| $4.25m$ | $>1/100000$ | $s\ge 2^{2100}$ |

In particular $M>4.1m$. The estimates are for a full
period. They impose no fixed spacing between high visits.
They leave open cycles with larger excursions and those
outside the displayed size range.

## How all 31 candidates were excluded

The earlier [list of 31 pairs](../experiments/cycle_phase_pair.csv)
applied to cycles confined to $[m,4m]$ at odd times. Each pair
would force many visits to a short interval of heights. For
each visit the preceding binary decisions prescribe a residue
modulo a power of three. The [residue count](Cycle-residue-arc.md)
gives a direct arithmetic contradiction for each row.

For instance, at $s=72\,057\,431\,991$ the chosen interval
would have to contain at least 2,599,396,982 distinct visits.
Only 2,448,880,128 can fit by the residue test. The same
period counts at larger heights are a separate question.

There are two further routes through the argument.

* [Comparing forward differences](Cycle-height-improve.md)
  handles $s\le2^{120}$ and [counting undamaged windows](Cycle-rare-band.md)
  handles $s\ge2^{105}$. Together they prove the first row
  without using the 31-pair list. The former checked
  4,143,086 possible initial differences across 155 period
  ranges.
* [A Fourier bound on incoming words](Cycle-minimum-extension.md)
  handles $s\le2^{88}$ and [counting adjacent blocks together](Cycle-phase-refine.md)
  handles $s\ge2^{81}$. These prove the second row and the
  latter gives both longer-period refinements. The longer
  period arguments use the [inequality for pairs with a shared
  future](Cycle-reverse-norm.md).

These approaches share the [block decomposition](Cycle-four-band.md)
and the [phase estimates](Cycle-phase-pair.md). The proofs
use the integrality of both earlier and later states on one
cycle.

## What prime powers tell us about exact return

The [prime-frequency argument](Cycle-unrestricted-primes.md)
has no upper cutoff on the period or height. For $m\ge2^{71}$
and $s\ge256$, every prime $p\ge5$ and every $k\ge1$ satisfy
$$
 \frac{\#\{i:p^k\mid x_i\}}s
 \le \min\left(\frac12,\frac{2.35}{k\log_2 p}\right).
$$
For all but at most four odd states $z$, products of the
other states can match $z$ at any prescribed binary and
ternary precision. The factors may be repeated. When the
precision copies five turns, at each turn at least eight
distinct prime powers with different underlying primes
detect failure of the product to return to itself.

Here is why that observation alone cannot rule out a cycle.
If $X$ copies the decisions from $z$ for one full turn, then
$$
 T^N(X)-z=\frac{3^s}{2^N}(X-z).
$$
At primes other than two and three this multiplier preserves
the valuation of the difference. The exact return of $z$
is fully consistent with a discrepancy for $X$. See also
[the finer conditional bounds](Cycle-prime-closure.md).
The factor-four hypothesis with $H_4\le s/6000$ in that
note is now excluded in the effective range. The wider
conditional cases are separate.

A further [order theorem](Cycle-period-divisors.md) gives
$\gcd(s,N)=1$ whenever $M<9m+2$, with no size cutoff and
$m>1$. For $G=\gcd(s,N)$ it proves at arbitrary heights
$$
 G-1\le H_8+H_{32}+H_{128}+\cdots .
$$

## Reproducing the computations

Run from the project root with Python 3.10 or later and
assertions enabled. The Fourier checker uses a C++17
compiler. Only the direct check of all 31 rows needs NumPy.
The separate notes specify which earlier estimates are used.

~~~bash
set -e -o pipefail
python3 experiments/cycle_four_band.py
python3 experiments/cycle_phase_pair.py | cmp - experiments/cycle_phase_pair.csv
python3 experiments/cycle_residue_arc.py
python3 experiments/cycle_height_improve.py
python3 experiments/cycle_rare_band.py
python3 experiments/cycle_minimum_extension.py
python3 experiments/cycle_phase_refine.py
python3 experiments/cycle_period_divisors.py
python3 experiments/cycle_prime_closure.py
~~~

These are research proofs with finite arithmetic certificates.
The code checks the stated numerical inequalities and finite
enumerations. The arguments connecting those checks have
not been formally verified in Lean or peer-reviewed.
