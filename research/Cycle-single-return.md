# What a single returning Collatz orbit would have to do

Let $x_i$ run through one least period of distinct positive odd
integers, $2^{e_i}x_{i+1}=3x_i+1$. Write $s$ for the number
of visits, $N=\sum e_i$ for the number of halvings and $m$ for
the minimum. The question is whether $s>1$ is possible.

## The distinction that matters

For any candidate exponent word, let $t_i$ be the sum of its
first $i$ exponents. One full turn forces
$$
 D x_0=C,\qquad
 D=2^N-3^s,\qquad C=\sum_{i=0}^{s-1}3^{s-1-i}2^{t_i}.
$$
If $D>0$ the word always closes on positive odd rationals.
It closes on integers exactly when $D\mid C$. For instance, a
prime dividing $x_0$ and missing $D$ is allowed. To contradict
return **one needs a missing factor of $D$ in $C$**, or another
condition implied by this divisibility that the word violates.

The following results restrict one and the same orbit. They do
not yet rule out all nontrivial positive integer cycles.

## 1. Matching blocks can force an outright contradiction

A block lists the numbers of halvings at several consecutive odd
steps. Take the example $(1,1,3)$, which occurs twice in a row
along $823\to695\to587$ when each arrow groups three odd steps.
Two starts of this block must be separated by a multiple of 64.
But a path composed solely of blocks with at most three odd steps
and at least five halvings can never recover 16 units of height
between boundaries with distinct starts. Those two visits cannot
belong to a return made entirely of such blocks.

The [general proof](Cycle-block-rigidity.md) works for every
$2^E>3^L$. At most $L$ odd steps and at least $E$ halvings per
block imply that no block can repeat in a partition of one least
period. The [variable-length version](Cycle-variable-blocks.md)
allows each block to have its own threshold, and still limits
the total range between boundaries. [Overlapping copies](Cycle-self-overlap.md)
are constrained even when no such partition exists.

## 2. Many pairs on the same orbit must satisfy two prime tests

For one [earlier period pair](../experiments/cycle_phase_pair.csv),
$s=144114863982$, $N=228416655208$ and $m\ge2^{71}$, the
[forced cuts theorem](Cycle-forced-cuts.md) requires at least
**211,300,000 unordered pairs** of opposite visits below $2m$
whose two half words have identical counts. Write $h=s/2$,
$n=N/2$, $U=2^n$, $V=3^h$, and let $A,B$ denote the affine
constants of the two halves at such a cut. Then
$$
 \frac{A+B}{U-V}=x_i+x_{i+h},\qquad
 \frac{A-B}{U+V}=x_{i+h}-x_i .
$$
The latter quotient must be an even, nonzero integer of absolute
value below 33 billion. At least one of the preceding 22 exponents
must differ. The [rank comparison](Cycle-rank-obstruction.md)
also forces more than 2% of starting positions to have **unequal**
half totals. These tests allow arbitrarily high intervening visits.

The coprime pair with half these period counts admits no division
into two strictly contracting words. The forced cuts theorem
uses a different shift there. Long-term [height counts](Cycle-excursion-cost.md)
also tighten the bound on the minimum for both pairs to
$m<2.964\cdot10^{21}$.

## 3. Where prime factors help, and where they stop

[Quadratic characters](Cycle-actual-primes.md) read off signs
from as few as three neighboring binary exponents. The
[prime power estimate](Cycle-return-divisors.md) combines these
signs with the spacing of powers of a prime on a run. For the
coprime pair and $m\ge2^{71}$, at least 9,223,351,295 visits
would contain a prime of odd multiplicity missing $D$. The same
prime can recur, and this is consistent with $D\mid C$.

There is a precise limitation on trying a fixed list of primes.
The [finite-prime construction](Cycle-finite-primes.md) produces
positive rational cycles passing any prescribed finite list of
local integrality tests at primes at least five, including
prescribed starting residues and minimum valuations of $D$.
A chosen additional prime survives in the reduced denominator.
[Two other examples](Cycle-rational-control.md) show how large
heights, many prime factors and distinct short windows can
coexist with rational return.

The open step is to force a failed divisibility **with primes
depending on the word** or a contradiction among its integer
visits. At the matched cuts, one can test whether the small
quotients are compatible with all neighboring steps. A count
of such cuts alone is insufficient because rotating the word
transports its divisibility conditions.

## Reproducing the checks

Each note links its Python checker. Run them from the project
root with Python 3.10 or later and assertions enabled. They check
finite inequalities, identities, enumerations and examples.
The analytic proofs are written arguments, without proof-assistant
verification.

~~~bash
python3 experiments/cycle_block_rigidity.py
python3 experiments/cycle_variable_blocks.py
python3 experiments/cycle_forced_cuts.py
python3 experiments/cycle_rank_obstruction.py
python3 experiments/cycle_excursion_cost.py
python3 experiments/cycle_self_overlap.py
python3 experiments/cycle_actual_primes.py
python3 experiments/cycle_return_divisors.py
python3 experiments/cycle_finite_primes.py
python3 experiments/cycle_rational_control.py
~~~
