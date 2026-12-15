# Uniform first drops for products of powers of 3 and 5

[Main checker](../experiments/sparse_products.cpp) · [Exact results](../experiments/sparse_products_results.txt) · [Python audit](../experiments/check_sparse_products.py) · [Single-base method](Exceptional-power-descent.md)

Let $T(n)=(3n+1)/2$ for odd inputs and $T(n)=n/2$ for even ones.
Let $\tau(n)$ be the first positive time when the iterate is smaller
than $n$, or infinity if there is no such time. Write $w(r)$ for the
fewest signed powers of two $\pm 2^h$, $h\ge 0$, summing to $r$.
Set $w(0)=0$.

**Computer-assisted theorem.** For independent positive integers
$a,b$, the sharp upper bound on $\tau(3^a 5^b)$ under
$w(a)+w(b)\le W$ is $J$ in the following table. The bit positions
of the terms are unrestricted.

| Combined signed weight $W$ | Sharp maximum $J$ | Low bits $L=J-2$ |
|---:|---:|---:|
| 2 | 7 | 5 |
| 3 | 96 | 94 |
| 4 | 233 | 231 |
| 5 | 379 | 377 |
| 6 | 601 | 599 |
| 7 | 788 | 786 |

For example, the last maximum occurs at

$$
a=-1+2^2-2^{58}+2^{172}+2^{344},\qquad b=-2^{51}+2^{167}.
$$

For every row the same bound holds if each exponent is replaced
**in the weight test only** by its least positive representative
modulo $2^L$. In the last two rows even the ordinary nonnegative
residues suffice. In particular,

$$
\boxed{w(a\bmod 2^{786})+w(b\bmod 2^{786})\le 7
\quad\Longrightarrow\quad \tau(3^a5^b)\le788.}
$$

All higher bits of both exponents may vary freely. For example,
three runs of ones in total across the two low binary words cost
at most six terms, since each run from $i$ through $j$ equals
$2^{j+1}-2^i$. The theorem concerns first drops, and gives no
convergence claim for the smaller integer.

## Why the finite check covers unbounded exponents

The [signed-digit normalization](Exceptional-power-descent.md#2-eliminating-infinite-families-by-the-bits-of-the-exponent)
applies separately to $a,b$. Hence we may take nonadjacent signed
digits in each coordinate without increasing weight. Combine the
two lists in increasing order of bit position, breaking ties by
putting a digit of $a$ before one of $b$. A tie is allowed across
coordinates. If $a$ is even then $3^a5^b\equiv1\pmod4$ and the
first drop is at step 2. Thus the search starts with $a$ odd,
using its digit $+1$ or $-1$ at position zero.

For any signed partial sums $r,s$ read the parity word from
$3^r 5^s$ modulo $2^N$ using modular inverses for negative
exponents. These residues determine the first $N$ decisions
because each common decision removes exactly one factor of 2
from a difference. Write $S_i$ for the number of odd inputs
in the first $i$ decisions. Find the first $t$ with $3^{S_t}<2^t$.
Here $N=1280$. The program aborts on any unresolved prefix.

For an actual positive start $x$,

$$
2^iT^i(x)=3^{S_i}x+C_i,\qquad 0\le C_i\le3^i-2^i.
$$

Indeed an even step leaves $C_i$ unchanged and an odd one replaces
it with $3C_i+2^i$. No first drop can precede the slope crossing.
It occurs exactly at $t$ whenever $x\ge3^t$, in particular for
$x=3^a5^b$ if $a+b\ge t$. At every visited prefix with both
exponents positive and $a+b<t$, the program checks the actual
trajectory directly. Any nonadjacent positive signed expansion
with highest digit at $h\ge1$ has value at least $2^{h-1}$,
so this direct check is needed only for top positions below 12.

At a prefix with $k$ occupied digits in total, each of $r,s$
that is zero or negative needs at least one further digit to give
a positive final exponent. The sign is the sign of the highest
occupied digit in that coordinate. Discard a branch if this
minimum total cost exceeds $W$.

For the next bit position $h$, successive squaring gives

$$
v_2(3^{\pm2^h}-1)=h+2\quad(h\ge1),\qquad
v_2(5^{\pm2^h}-1)=h+2\quad(h\ge0).
$$

Only the initial digit of $a$ is outside these formulas. All later
digits have position at least $h$. Each therefore multiplies the
start by a unit congruent to 1 modulo $2^{h+2}$. Even when two
digits cancel in the leading changed bit, at least $h+2$
decisions remain fixed. Thus if

$$
h>\max\{t-3,\lceil\log_2 t\rceil\},
$$

the final start agrees through $t$ and one final exponent is at
least $2^{h-1}\ge t$. Every such completion has first drop exactly
$t$. Only the finitely many possible next digits below or at this
cutoff need recursion. Any nonpositive partial coordinate can
indeed be made positive by appending one positive digit above
the cutoff and at least two positions beyond the current top.
This realizes the recorded crossing with the stated minimum
coordinate budgets. Taking maxima over all smaller budgets then
gives the sharp bounds in the table. Each record includes an
attaining positive pair.

### Implementation checks

When a digit multiplying the start by $u$ is added at position
$h$, the first $i=h+2$ decisions agree. At time $i$ the state
changes by $f(u-1)/2^i$, where $f=3^{S_i}3^r5^s$. The new value
of $f$ is $fu$. These identical-prefix updates work for tied
positions as well. The implementation tracks the number of valid
low bits and replays with GMP when more precision is needed.
It tests eight decisions at a time, checking all intermediate
crossings. Each attaining pair is also replayed one decision at
a time from its completed exponents.

The run examined 2,326,673,926 prefixes, including 29,087,011
digits at the same position as the preceding digit of the other
coordinate. There were 47 direct small-start checks. The Python
audit independently replays all 21 coordinate-budget witnesses.
Through combined weight four it recomputes all six upper bounds
with a separate recursion that processes the two coordinates
at a given position together.

## Low bits and arbitrary extra factors

Let $L=J-2$. If two positive exponents in either coordinate
agree modulo $2^L$, the corresponding powers agree modulo
$2^{L+2}=2^J$. Replacing the exponents by their least positive
representatives can only reduce the starting integer. At a
witnessed drop of the smaller start the slope is below 1, so the
same decision word forces the larger start to drop by then too.

The least positive representative has no larger signed weight
than **any** positive representative. Normalize the digits of a
positive representative, discard positions $\ge L$ and call the
retained sum $c$. Then $|c|<2^L$. If $c>0$, it is already the
least positive representative. If $c\le0$, use $c+2^L$. The
extra digit is paid for by at least one discarded term, since the
original value was positive. Thus the low-bit criterion also
covers the existence of any positive representatives within the
weight budgets. If using arbitrary signed partial sums directly,
allow one extra term for each nonpositive coordinate.

For the last two rows we can also use zero at no cost in the
low-bit test. A zero residue of $a$ gives an immediate step-two
drop. For $b\equiv0\pmod{2^L}$ and $a$ odd, compare against
$3^{a\bmod2^L}$. The [single-base checker](../experiments/sparse_primes.cpp)
bounds its first drop by 528 at weight six and 726 at weight
seven. Both are within the corresponding $J$. This second
computation at weight seven examined 82,450,132 prefixes.

Finally, the same first-drop bounds hold after multiplying the
actual product by any positive cofactor congruent to 1 modulo
$2^J$. The first $J$ decisions agree and the resulting start is
at least as large. More generally, any start $n\ge3^J$ congruent
modulo $2^J$ to one of the covered products drops by $J$, by
the affine bound above.

### Reproduction

Use 64-bit Linux, GCC with OpenMP, GMP and Python 3.9 or later.
From the repository root run

```bash
set -e -o pipefail
g++ -O3 -std=c++17 -fopenmp experiments/sparse_products.cpp -lgmpxx -lgmp -o /tmp/sparse-products
OMP_NUM_THREADS=7 /tmp/sparse-products 7 | cmp - experiments/sparse_products_results.txt
python3 experiments/check_sparse_products.py
g++ -O3 -std=c++17 -fopenmp experiments/sparse_primes.cpp -lgmpxx -lgmp -o /tmp/sparse-primes
OMP_NUM_THREADS=1 /tmp/sparse-primes 4 7
```

The last command should report maxima by level
$5,59,108,251,419,528,726$ and overall maximum 726.
