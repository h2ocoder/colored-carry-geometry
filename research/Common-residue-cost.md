# Common prime residues on a fixed odd trajectory

15 December 2026. Elementary paper proof and exact checks. Follow-up to
[Finite-prime-avoidance](Finite-prime-avoidance.md). All statements here
are about the accelerated odd map, with 2^e_i x_(i+1)=3x_i+1,
positive odd states and e_i>=1. They concern constant residues, not
arbitrary avoidance of multiples of primes.

## 1. Exact overlap-aware common divisor

Write odd(n)=n/2^v2(n) for n>0. For any nonempty window of s steps,
let g=gcd(e_0-1,...,e_(s-1)-1), allowing g=0, and

    G = gcd(odd(x_0+1),...,odd(x_s+1)).

Then exactly

    G = gcd(odd(x_0+1), 2^g-1).

Proof: shift the odd equation by one:
2^e_i (x_(i+1)+1)=3(x_i+1)+2^e_i-2.
For an odd M dividing x_i+1, it divides x_(i+1)+1 iff
M divides 2^(e_i-1)-1. Induct from x_0. Finally
gcd(2^a-1,2^b-1)=2^gcd(a,b)-1 by the Euclidean algorithm, also
with a or b zero. Equality follows by comparing every odd divisor.
The same argument applies to each window at its actual start.

Thus all powers of all odd primes in this joint observation are
accounted for by one gcd, not by multiplying individual marginal
probabilities. As a window is extended, each prime power can be
lost only once at each valuation level. Adjacent overlapping windows
join by taking the gcd of their G values. In particular g=1 eliminates
every nontrivial common odd divisor. This is an identity, not a bound
forcing g=1 on an actual divergent orbit.

A nontrivial positive cycle whose odd states are all congruent to a
single r modulo an odd M>1 must have r=-1 modulo M. Indeed a step
preserving r satisfies (2^e-3)r=1 mod M, so r is a unit; if e=1 it
forces r=-1. If no step has e=1, every state strictly decreases for
x>1, impossible in such a cycle.

## 2. Fixed-seed cost at the first non-unit halving

Set M=2^h-1, h>=2. Its two-order is exactly h since no positive
2^j-1 for j<h reaches M. Suppose x_0=-1 mod M and write

    x_0+1=M 2^d u,  d>=1, u odd positive.

Exactly d-1 successive odd steps use e=1. This follows because
x+1 is multiplied by 3/2 during each such step, and the final
input has valuation one in its successor x+1. At the next step
(the d-th odd step) the exponent e is at least 2, and the output is

    y = (3^d M u-1)/2^(e-1).

Indeed its numerator before division is 2(3^d M u-1).
All d-1 preceding outputs are above x_0 and -1 mod M.
The d-th output remains -1 mod M iff h divides e-1, in which
case e>=h+1. If additionally y>=x_0, then

    M u (2^(h+d)-3^d) <= 2^h-1=M.

If 2^(h+d)-3^d were positive, it would have to be 1 (u>=1).
But h+d>=3 and 3^d is 1 or 3 modulo 8, not 7.
Equality 2^(h+d)=3^d is impossible. Hence necessarily

    3^d > 2^(h+d),
    d >= b(h) = min{j>=1 : 3^j>2^(h+j)},
    x_0 >= (2^h-1) 2^b(h)-1.

Equivalently b(h)=floor(h/log_2(3/2))+1. The integer comparisons
define b without any numerical logarithm. As h grows the lower bound
has exponent 1+1/log_2(3/2) approximately 2.7095 in M.

Contrapositive: a fixed seed below this explicit threshold cannot
both remain in the same residue and remain above the seed for d odd
steps. It must descend or break the residue on the d-th step (the
preceding d-1 are forced). This is a deterministic fixed-seed cost,
not an averaged frequency assertion. For a general odd modulus of
order h the same argument gives M u (2^(h+d)-3^d)<=2^h-1, without
the final Mersenne cancellation.

Sharpness in d: choose d=b(h) and the unique positive odd u below
2^(h+1) satisfying 3^d u=-1 mod 2^(h+1). Multiplying by
M=2^h-1 gives 3^d M u=1+2^h mod 2^(h+1), so the last step
has e=h+1 exactly. The homogeneous multiplier of the whole block
exceeds one and every proper prefix grows. The resulting positive
integer path has all d outputs above its seed and all states -1 mod M.
It need not minimize the seed itself; no upper bound on later behavior.

## 3. Conditional primitive-cycle application

For a positive cycle with s odd steps and total E let D=2^E-3^s.
There must be some e_i>1, hence g>0. If g>=2 and
gcd(D,2^g-1)=1, the entire cycle is -1 mod M=2^g-1.
To see this, iterate the shifted equation above: all translated
additive terms are multiples of M, yielding D(x+1)=0 mod M
at each rotation. Invert D. Applying Section 2 at the minimum gives

    min x >= (2^g-1) 2^b(g)-1.

Even without coprimality, M/gcd(M,D) divides every x+1.
This separates the full cycle denominator from the common residue
constraint. It does not exclude g=1 or force a large common modulus;
nor does a lower bound on minimum alone exclude a cycle.

## Checks and scope

Run python3 experiments/constant_residue.py from the root.
Observed output on 15 December 2026:

    h b(h) u seed_bits
    2 4 7 9
    3 6 7 12
    4 7 29 16
    5 9 53 20
    6 11 77 24
    7 12 239 27
    8 14 311 31
    9 16 831 35
    10 18 1799 39
    11 19 4013 42
    12 21 4997 46
    cases, preserved residue, preserved and non-dropping: 22000 1205 893
    general residue cases: 24451
    exact common-divisor window checks: 144000

All checks use exact integers. A literature check found the adjacent
swap exclusion for balanced halving words already in
[Sparse block-sum and ordered-state complexity in positive Collatz cycles,
Theorem 9](https://rstation.ai/problems/collatz/papers/22/v2);
we therefore did not repackage the balanced mechanical examples as a
new cycle exclusion. No priority claim for the elementary identities
here. No new Lean verification; no change to manuscript or existing
critical-dimension and complementary-product statements. Latest
available actual CI log (job 152902375217) still reports 1219 build
jobs and 1517 audited declarations; no push run returned for 0c7b645.

Next: use the gcd loss with variable residues or a modulus selected
from actual adjacent valley endpoints, rather than requiring the whole
trajectory to have one residue. The finite prime avoidance barrier
and the upper-exit gap still apply. Neither scalar question is solved.
