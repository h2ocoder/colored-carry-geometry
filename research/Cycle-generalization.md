# From a single binary decision to a full Collatz cycle

Take a positive integer cycle under the shortened map, which
halves once per step. Write $s$ for the number of odd inputs
in its least period, $N$ for its number of steps, $m$ for its
minimum and $M$ for its largest odd input. Let $H_R$ count the
odd inputs strictly above $Rm$. These are research proofs of
necessary conditions. They leave the existence of a nontrivial
cycle open.

## The effective result

Assume $m\ge2^{71}$ and either $s\le2^{16384}$ or $m\le2^{32781}$.
Then
$$
                       \boxed{H_{4.42}>s/100000.}
$$
For longer periods within the same range the required fraction
still holds at higher thresholds.

| Height | Additional lower bound on $s$ |
|---|---:|
| $4.42m$ | None |
| $4.50m$ | $2^{250}$ |
| $4.60m$ | $2^{350}$ |
| $4.70m$ | $2^{600}$ |
| $4.80m$ | $2^{1400}$ |
| $5m$ | $2^{3000}$ |
| $5.05m$ | $2^{8192}$ |

Two computer-assisted proofs overlap. A cycle with too few high
visits would send too many distinct inputs through a short interval.

* For $s\le2^{111}$, the [forward calculation](Cycle-expanded-difference.md)
  finds two visits with identical recent histories. Their positive
  difference must contain a large power of three. The calculation
  eliminates all 2,724,511,872 candidate differences across
  141 ranges by following the possible futures of both visits.
* For $s\ge2^{110}$, the [fourth-moment calculation](Cycle-arc-extension.md)
  splits the recent history into four pieces. It bounds the number
  of words whose residues can land in the interval. Integer
  fourth moments and finite continued fractions suffice for all
  seven rows. The short-period proof supplies the bottom of the
  first row.

The count is over one full turn. It gives no fixed spacing between
high visits.

## What actually generalizes

The [width calculation](Cycle-width-structure.md) assigns one
integer height label to each odd input $x$. The label is
$\lfloor\log_2(x/m)\rfloor$, the number of halvings needed
to bring $x$ into $[m,2m)$ when scaling by powers of two.
These labels constrain when the odd decisions can occur.
One extra decision moving into the preceding block allows eight
local words. At widths above $4.5$ two such moves can interact,
giving a list of 30 words. The formula works at every fixed width.
The [reverse inequality](Cycle-general-pairs.md) gives another
way to count pairs of visits even when two different words have
the same residue.

There is also a [reconstruction theorem](Cycle-order-extension.md).
Sort the odd states after scaling by powers of two into $[2m,4m)$.
Given $s,N$ and only the ranks and layers of the visits above
$4m$, one can recover the successor permutation. At most one
additional integer gap is needed to reconstruct the states.
Among the [31 earlier pairs](../experiments/cycle_phase_pair.csv),
28 now satisfy the exact order criterion even without a height
ceiling when $m\ge 2^{71}$. The other three permit only disjoint
swaps of neighboring ranks. The original list was exhaustive only
under additional restrictions.

## Results with no fixed ceiling on the period

The [four-piece argument](Cycle-fourth-moment.md) replaces finite
continued fractions by the $p$-adic Subspace Theorem. Its
[phase average](Cycle-energy-average.md) gives, for sufficiently large $m$,
$$
 H_{5.1}>s/10^6\quad\text{or}\quad
 m>s^{2.001}\ \text{ and }\ 0<N/s-\log_2 3<1/(2s^{2.001}).
$$
At $5m$ the same alternative holds with exponent $2.02$.
Using the irrationality bound in Chudnovsky's
[recent preprint, Theorem 11.1](https://arxiv.org/abs/2610.28079)
also gives $\liminf M/m\ge3.116822978\ldots$ as $m\to\infty$.
There is no explicit starting point for these conclusions.

The [prime support estimate](Cycle-prime-growth.md) and its
[multiscale improvement](Cycle-prime-multiscale.md) use the actual
states on the same cycle. For $3x\pm1$, each state misses at
least $30.817\ldots\%-o(1)$ of the distinct primes used anywhere
on the cycle as $M\to\infty$. The missing primes can vary with
the state. For any odd multiplier at least three and either sign,
$r$ exact repetitions of a binary pattern, aligned at odd visits
with distinct first two boundary values, force at least
$r/4-3-(\ln r)/2$ distinct primes at the boundaries.

## What remains

The finite proof leaves open paths with enough large excursions.
The asymptotic alternative at $5.1m$ still permits exceptional
approximations by $N/s$. Even abundant missing primes do not
give a contradiction until one proves that a required divisibility
condition fails on the actual returning path. A copied path with
a different initial integer can fail to close while the original
closes.

Each linked proof identifies its hypotheses and checks. The
checkers verify finite counts, inequalities or illustrative
identities as specified there. They do not formally verify the
analytic proofs.

## Reproducing the finite checks

Run from the repository root with Python 3.10 or later, assertions
enabled, and a C++17 compiler supporting 128-bit integers. The
first two programs verify the two overlapping height arguments.
The next two check constants for the asymptotic bounds. The
remaining commands check the supporting results as described
in their respective notes.

~~~bash
python3 experiments/cycle_expanded_difference.py
python3 experiments/cycle_arc_extension.py
python3 experiments/cycle_fourth_moment.py
python3 experiments/cycle_energy_average.py
python3 experiments/cycle_width_structure.py
python3 experiments/cycle_order_extension.py
python3 experiments/cycle_prime_growth.py
c++ -O3 -std=c++17 experiments/cycle_pair_matrix.cpp -o /tmp/cycle_pair_matrix
/tmp/cycle_pair_matrix
python3 experiments/cycle_general_pairs.py
~~~
