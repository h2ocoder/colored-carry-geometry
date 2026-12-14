# Scalar visit counts and rational block returns

Local research branch `research/complement-audit-20261214`, including the
hourly snapshot `a478bee`. See §§7–8 of the [manuscript](../paper/colored_carry_geometry.tex)
for proofs. No publication priority is claimed.

## What changes on the scalar axis

The previous [rank estimate](Critical-growth-distortion.md) bounded the
affine correction for a distinct positive integer segment by a constant
times $(N+1)^{1/9}$. The new argument uses the fact that shifting a
nonrepeating trajectory preserves distinctness. On a finite segment the
last $k$ inputs can be removed before shifting by $k$. No independence
assumption on the observed digits is involved.

For $q$ a fixed positive odd denominator, let $x_i$ be the integer numerator,
$s_n$ the number of odd inputs before time $n$, and $M_n=3^{s_n}/2^n$.
The integer estimate in Sparsity.lean gives, for any $Q\ge q$, at most
$4Q27^h+2Q29^h$ starts of magnitude below $Q32^h$ with distinct
$5h$-step endpoints. Each of the light parity words forces a small
endpoint. Heavy words are few by a weighted count on the full tree.
Both bases are below 32, giving a bounded sum of reciprocal magnitudes
outside $[-Q,Q]$ even with the discarded terminal inputs restored.

With $W_q(x)=\max(q,|x|)$ this entails
$W_q(x_n)\le 2^{3652q+1}W_q(x_0)M_n$ whenever the first $n$ inputs are distinct.
The large constant is a cost of the elementary estimates. The old rank
bound remains much smaller over practical positive integer test ranges.
Two complementary distinct segments have homogeneous product $(3/4)^n$,
so the correction is now bounded independently of the matching length
at fixed denominators. This does not replace the sharper linear bound
for varying denominators in the simultaneous height theorem.

For a nonrepeating signed orbit the implications go further.

* Lean proves $M_n\to\infty$ through the exact integer inequality
  $C2^n<3^{s_n}$ eventually for each natural $C$.
* Absolute convergence of the log corrections gives a positive finite
  limit for $|x_n|/M_n$ on paper. Large records alone would not suffice.
* Write $\rho=\log_3 2$ and $\alpha=H_2(\rho)\simeq0.949956$.
  Counting words with a terminal threshold and an additional lower
  barrier at intermediate times gives
  $\sum_n M_n^{-\alpha}<\infty$. The same counting argument over the
  union of positive cycles gives a convergent sum of their log gaps
  raised to $\alpha$. These analytic claims are paper proofs.

The last step needs the *two different* height cutoffs. First remove
inputs with a small endpoint by the $N_{j-1}$ term in the recurrence.
Then charge any earlier deep dip to one of $j$ shifts into the much
smaller box $N_{j-D}$. Using the deeper cutoff at the endpoint as well
would lose the constant lower bound on the terminal discrepancy and
invalidate the geometric tail estimate. The word of 30 zeros followed
by 98 ones has a high endpoint and fails the barrier at time 30.

On positive integers a periodic tail has a strictly contracting
homogeneous multiplier per period. Hence proving convergence of the
inverse series for an individual seed is equivalent to proving that it
does not repeat. The conditional direction and the uniform estimates
above do not exhibit such a seed or show that all positive seeds repeat.
The union-of-cycles estimate allows infinitely many arbitrarily small
log gaps. Extending this proof to the entire colored lattice would
require new input. The count of nonzero branches per digit is three
there, and the scalar light-versus-heavy split no longer gives a saving.

## An arithmetic obstruction at critical density

For $\rho=\log_3 2$, insert two ones before each power-of-two index
of the word $\lfloor(i+1)\rho\rfloor-\lfloor i\rho\rfloor$. Its scalar
multiplier is comparable to $(n+1)^{\log_2(9/4)}$. It therefore passes
the inverse series test at $\alpha$. However it has long unmodified
blocks with only $L+1$ possible length-$L$ factors. An early collision
forces a difference divisible by $2^L$ between two numerators of at most
polynomial size. Infinite repetition of the states would contradict the
irrational limiting frequency. This yields an irrational scalar point,
without excluding rational points of other colors in the same binary
fiber. See manuscript §7, “A critical code that passes the growth tests.”

The finite certificates wait for an actual mismatch after the common
block. Without that extra digit a repeating rational candidate might
still be possible. At length 16,413 positions 11,262 and 12,316 match
for 4,096 digits before differing. Any matching fraction has
$\max(|x|,q)\ge 2^{4073}$. The code independently pulls back the full
residue, checks its least absolute integer representative and verifies
the exact difference valuation by forward iteration. The uniform lower
bound over all denominators comes from the proof.

## Rational order and the two local tests

For a periodic rational point with a repeating binary block $w$, the
least number of blocks needed for return is the order of $3^s/2^k$
modulo its least common denominator $q$. Order one is used for $q=1$.
For a possibly unreduced denominator Lean proves precisely the two
coordinate divisibilities against $q$ in `rational_period_lock`.
The passage to least denominators and the counting statements use
the paper proof. Periodicity is needed. The integer point $(1,-2)$
on the expanding line would otherwise be a counterexample.

For $M_d=|2^{kd}-3^{sd}|$, $m\mid M_d$, take $Q=M_d/m$ and let
$e$ be the order modulo $Q$. The allowed colored words at precision $m$
on $w^d$ are exactly repetitions of the allowed words at precision
$M_e/Q$ on $w^e$. In particular the sum factor $M_d/M_1$ selects
precisely the $3^s$ repeated colorings, even when it shares primes
with $M_1$. Example with overlap: $2^5-3^3=5$ and $d=5$.
On this subspace the Weyl representation is a three-point orbit
plus $(3^s-3)/6$ free orbits for $s>0$.

For $(16,10)$ the 56 squares of type $(8,5)$ therefore give 13,608
hits at 499 and 96 at $13\cdot499$. All other binary words give zero
joint hits by computation. Prime length 19 rules out this repetition
mechanism in the $(19,12)$ excess.

### Conditional comparisons for (19,12)

The count uses the equivalence $3A=3B=3G=H$ modulo each factor,
where $A,B,G$ are the three subset sums. For each binary necklace
the program constructs the qualifying subsets for each modulus and
counts ordered disjoint pairs. The unused positions give the third
color. Each joint solution is checked by forward iteration. Rotation
multiplicity restores marked words. This algorithm is independent of
the earlier meet-in-the-middle count in [SU3-weight-lattice.md](SU3-weight-lattice.md).

| Alignment model | Predicted marked hits |
|---|---:|
| Conditional on the binary word | 510.982201 |
| Align mixed Weyl orbits and keep monochromatic hits exact | 510.098292 |
| Conditional on the sorted three color counts | 510.892590 |
| Fix the entire first named color subset | 613.417969 |
| Observed joint count | 1482 |

Within a stratum of size $n$ with local counts $l,r$, uniform independent
alignment gives $lr/n$. For mixed Weyl orbits the expected marked
contribution is $6(l/6)(r/6)/(n/6)=lr/n$ when counts are in marked units.
The monochromatic orbit is either accepted or rejected as a whole.
For the last model, each fixed subset $A$ has $2^{s-|A|}$ completions,
where $|A|$ denotes the number of positions. Conditioning this way
captures part of the excess. The exact observations are 13 collections
of 114 marked solutions under rotations and permutations. None of the
alignment models is a proved distribution law or a significance test.

## Evidence and reproducibility

Use Python 3.10 or later with assertions enabled from the repository root.
Each command emits the adjacent file with suffix `_results.json`.

~~~sh
python3 experiments/scalar_sparsity.py
python3 experiments/entropy_barrier.py
python3 experiments/critical_word.py
python3 experiments/local_period.py
python3 experiments/weyl_correlation.py
cd lean
lake build
lake env leanchecker -v ColoredCarry
lake env lean Audit.lean
~~~

* The scalar tests cover 608,850 signed box starts, 100 binomial scales
  and 43,463 distinct input prefixes from 2,313 seeds including unreduced
  fractions. All those finite sample trajectories eventually repeated.
  Repeating the cycle through 1 defeats uniform distortion if the
  distinct-input condition is dropped.
* The barrier program checks 98,298 word and cutoff combinations by
  exhaustive enumeration. For lengths through 2,048 it compares exact
  path counts to the outer-block bound at three selected endpoints per
  length. It tests the decomposition on 645 signed segments with a
  shallower cutoff to exercise more cases. About 96.8% of high-endpoint
  words still survive the theoretical barrier at length 2,048. The
  asymptotic saving comes from the proof, not an observed fitted slope.
* The period tests cover 510,417 colored words and 1,632 divisor
  identities, including 495 reductions to shorter blocks. Three
  sum-factor tests had noncoprime factors. The separate subset program
  checks its counting method directly on 66,339 small colorings.
* The combined Lean build replays 17 modules including the import root.
  The separate audit inspects 477 project declarations, including
  private ones, against propext, Classical.choice and Quot.sound.
  Kernel replay is relative to the imported dependencies. This does
  not constitute independent peer review of the mathematical statements.
