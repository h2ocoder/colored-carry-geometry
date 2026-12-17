# Overnight research log · December 16, 2026

## Starting result · Indianapolis, before the first scheduled pass

The aim is to find an integer obstruction to a nontrivial positive
Collatz cycle through overlapping strict first drops. The rational
[spacing construction](Drop-spine-spacing.md) and the
[five-prime extension](Drop-spine-primes.md) show why height, common
binary strings, ternary histories and small-prime avoidance alone
cannot settle it.

[The missing-middle interval](Drop-middle-interval.md) gives an exact
way to combine the return equation with the
[two-sided residue class](Drop-spine-crt.md). At fixed counts write
$z=3^s/2^N$. If the exposed prefix and suffix contain $E$ odd inputs
altogether, every compatible minimum gives a point on a lattice of
spacing $3^E(1-z)$ in the scaled offset of the remaining word.
The lattice translation depends on the placement of the exposed
blocks. For an interior with a single line of complex nodes the
allowed interval is contained in $(5z/9,5-4(8/9)^5)$.
This gives a uniqueness test per exterior and a counting bound,
with the hypotheses given in the note. The script
[drop_middle_interval.py](../experiments/drop_middle_interval.py)
passed all checks. The 80 two-level possibilities at the illustrative
counts all fail. Those counts were already excluded for this class.

## Open questions

* Once the spacing exceeds the interval width, what can exclude
  the unique surviving point? For a fixed minimum, deeper lifts must
  preserve it. Try to force failure without assuming independence of
  the translates, or produce long surviving examples to test the limit.
* For a middle with several branches the bound involves the sum of
  $(4/9)^{\rm depth}$ over its complex nodes. Can the first-drop
  inequalities control that sum more sharply? How much survives
  when counts of halvings can exceed four?
* A finite exclusion should be labeled with its exact scope. A
  sparsity estimate alone cannot exclude a single exceptional cycle.

## Parallel search before the first scheduled pass

All of the following use the precise assumptions in the linked notes.
The general positive-integer cycle problem remains open.

* [Pruned lifts](Drop-pruned-lifts.md) eliminate 640 million possible
  orders at nine levels for minimum at most $2^{120}$. The last 88
  surviving eight-level orders all fail. Under the two shared-prime
  avoidance assumptions and the halving cap of four, a cycle with
  $s\le2^{66}$ must branch in the first nine levels. The restricted
  binary whole-line case now requires $s>2^{378}$.
* [Branching interiors](Drop-branch-weight.md) give a uniform bound on
  the missing contribution even with arbitrarily many children. The
  prefix count uses the integer spacing of distinct starts.
* [Offset support](Drop-offset-support.md) separates the two placements
  in the binary family by a gap greater than $1/80$ after rescaling.
  All standard placements together instead have interval support in
  the infinite limit. This concerns a fixed sequence of translations.
* [Surviving the local tests](Drop-local-survival.md) shows why uniqueness
  alone cannot finish the proof. With counts allowed to vary, the sole
  candidate can survive arbitrarily many further interval tests. This
  construction does not force arbitrarily many consecutive zero digits.
  An explicit 152-bit minimum does give two consecutive zero digits.
  Its next interior begins with 110 where 111 is required.
* [Zero lifts and repeated windows](Drop-zero-lifts.md) rule out any
  fixed-width placement rule based on nearby simple counts on a
  sufficiently long line. Equal count windows must sometimes lead to
  different placements.

The next target is to compare two ways to reconstruct a placement.
A fixed integer determines the actual bits from the left and constrains
the end from the right. The real offset in the two-choice family also
determines one placement at a time, with separated ranges. Can these
two reconstructions agree at every depth once the counts have been
fixed? Investigate the dependence on the far end of the count sequence
before trying to invoke the local-rule obstruction. A test that only
establishes a unique candidate or a small surviving fraction leaves
the critical exception unresolved.

## 16 December · Uncapped exteriors and branching

* [Uncapped lifts](Drop-uncapped-lifts.md) give arbitrarily many
  consecutive **canonical** zero lifts after uniqueness, with one
  fixed pair of counts per example. This relaxes the three test
  and exponent cap at the root and tests an interval, not exact
  realization. The checker verifies the compressed modular and
  slope certificates at 1, 4 and 12 layers.
* [Drift budget](Drop-branch-budget.md) bounds the total correction
  above any height even without a cap or a three test, assuming
  avoidance at two. For the capped pruned cases, integrating actual
  starts in the remaining block improves the three arbitrary-interior
  period exponents to 67, 105 and 227. Both new scripts and the
  previous pruned and middle checks passed.

Next isolate the freedom supplied by the long initial run. Under
the three test, count how many non-single children must interrupt
it in alternating dyadic bands. For the capped case the outstanding
question is still canonical zero lifts, not just interval survival.

## 16 December · Capped zero lifts and nearby rational cycles

* [Switch proof](Drop-switch-lifts.md) answers the local question.
  Even with the cap, $S$ last and $p=1,2$, there are arbitrarily
  long runs of canonical zero lifts. Paired placement swaps keep
  both moduli fixed. Their binary and ternary shifts have different
  multipliers, giving a Fourier bound on their sum. The
  [checker](../experiments/drop_switch_lifts.py) verifies four zero
  lifts from cuts 666 to 670 and a strict interval of slopes.
* [Close completions](Drop-close-completions.md) give genuine
  nonintegral rational cycles obeying both avoidance rules and
  within $2^{-\lfloor m^{1/41}\rfloor}$ of the surviving integer.
  Counts are selected after the exterior. The decoder agrees through
  the exposed layers and a subsequent binary mismatch is deliberate.

Next seek a bound relative to $\log m$ or the total depth, not a
constant. In particular, can the least representative be smaller
than $M_D^{1-\epsilon}$ infinitely often for fixed $\epsilon>0$?
The Fourier estimate only supplies a polynomial saving in $D$
against an exponential modulus. Exact integer closure remains open.

## 16 December · Longer runs and weighted cancellation

* [Power-length lifts](Drop-power-lifts.md) strengthen the switch
  construction to $\gg D^\sigma$ consecutive zero lifts and a
  saving $\exp(-\Theta(D^\sigma))$ in the normalized representative.
  The exponent is positive but extremely small. A single short
  window separates every frequency up to $2^{\lfloor D^\sigma\rfloor}$
  within each of many disjoint ranges. Hölder then controls their
  total Fourier contribution. The prior rational completion applies.
* [Weighted windows](Drop-weighted-windows.md) force distinct
  subset sums on at least half the windows on one side under the
  stated depth and size bounds. Paired binary schedules require
  rank $\gg L/\log L$. The [checker](../experiments/drop_weighted_windows.py)
  excludes a changing 2048-level schedule up to $m=2^{900}$ with
  no repeated 64-level placement window. Both checkers passed.

A fixed fractional saving in the CRT modulus is still open. Try to
find many more disjoint separating windows or classify the stretches
of rational approximation preventing them. In the other direction,
ask if the two weighted tests constrain high-rank schedules jointly.
No integer closure or universal incompatibility follows.

## 16 December · Five-prime tests and zero lifts together

* [Prime-preserving switches](Drop-prime-switches.md) retain
  power-length canonical zero runs with standard placements,
  $m\equiv1\bmod385$ and the two shared-distance tests extended
  to 5, 7 and 11. The [checker](../experiments/drop_prime_switches.py)
  verifies two zero lifts at cuts 999–1001, all 1001 exposed
  landing tests, and a strict real interval. Both the checkpoint
  certificate and the new checker passed.
* [Completion proof](Drop-prime-completions.md) preserves those
  five tests, real proximity, denominator size and pairwise
  spacing at least a constant times the minimum times the full
  2- and 3-parts. Reserving sparse switches protects the spacing
  estimates before selecting the CRT representative. These are
  rational cycles with counts chosen after the exterior.

Next test the role of the count budget. Can one force the drift
interval hit with $q$ only a small power of $m$ or when $n/q$
must be a convergent? The new construction uses much larger counts
and does not decide exact integer compatibility.

## 16 December · Prescribed counts and near-full rank

* [One branching root](Drop-convergent-branch.md) permits unbounded
  canonical zero runs **for every sufficiently large upper convergent**
  with $q\ll m\ll q^{40}$. At the next step the modular and real
  choices can be forced apart. The [exact checker](../experiments/drop_convergent_branch.py)
  verifies two 4,751-bit candidates, including a CRT-only placement 1
  versus a hull-only placement 4. Rational completions can be
  exponentially close. This result retains the two and three tests,
  without the earlier simultaneous five-prime and pairwise guarantees.
* [Weighted rank](Drop-weighted-rank.md) forces rank greater than
  $L-\log_2 L$ on the difference matrix for $6L$ paired choices
  with starting value at most $2^{59L}$, $L>1$. Longer runs force
  full column rank. The [checker](../experiments/drop_weighted_rank.py)
  verifies a rank-57 exclusion without repeated 64-level windows.

Next try the prescribed-convergent question on a **single line**.
The whole side child supplied many digits at bounded gain. Without it,
a deep switch changes the real target on the scale of the remaining
width. Seek a joint constraint on the high-rank schedules using
the backward recurrence. No integer closure or general exclusion follows.

## 16 December · Polynomial counts on a whole line

* [Whole-line polynomial counts](Drop-polynomial-line.md) answer the
  polynomial-budget question without branching. There are unbounded
  examples with $m<q<m^{13/12}$ and power-length canonical zero runs
  passing the finite real hull, with nonintegral completions within
  $2^{-\Omega(q)}$. At the next layer the real extreme placement
  conflicts with the integer's bits. The
  [checker](../experiments/drop_polynomial_line.py) verifies actual
  counts of 12,439 bits for $q$ against an 11,471-bit $m$ and four
  zero lifts at cuts 666–670. The actual count ratio need not be a
  convergent. The finite example satisfies $q<m^{12/11}$.
* [Five-prime polynomial counts](Drop-polynomial-primes.md) preserve
  the earlier uniform pairwise spacing and all five landing tests
  with $m<q<m^{201}$ and $0<|m'-m|<1/m$. Both count congruences
  and the exposed tests hold in the
  [finite checker](../experiments/drop_polynomial_primes.py) for
  $m,q$ of 17,158 and 18,651 bits respectively. This finite example
  has $q<m^{11/10}$ and two zero lifts. Its full tail is not expanded.
  Arbitrary inverse powers of proximity are possible with a larger
  polynomial exponent in the theorem.

## Morning synthesis

**What has been established.** The lattice spacing in
[the real/CRT equation](Drop-middle-interval.md) makes the minimum
unique once the exterior is long enough. Several finite families
are excluded by [pruned CRT enumeration](Drop-pruned-lifts.md).
The [branching drift budget](Drop-branch-budget.md) controls the
correction even without the exponent cap under avoidance at two.
The [weighted rank theorem](Drop-weighted-rank.md) requires almost
full column rank even in changing paired placements. This and the
[local-rule obstruction](Drop-zero-lifts.md) rule out substantial
classes of simple continuations, but not arbitrary schedules.

**What cannot be sufficient by itself.** Absolute bounds on the
number of consecutive zero lifts are refuted at the level of
the necessary tests. [Power-length lifts](Drop-power-lifts.md)
give arbitrarily long runs with a genuine near return. A single
branch allows this at [prescribed upper convergent counts](Drop-convergent-branch.md).
Even without branching, a polynomial count budget very close to
linear in $m$ is compatible with the two-ended residue and real
interval tests. The five-prime construction with polynomial counts
also passes the entire pairwise spacing inequality. The retained
rational denominators are almost as large as the raw return
denominator. These examples therefore do not supply integer cycles.

**The unresolved gap.** The real hull can contain the sole CRT
candidate for a very long time. It remains to prove that in an
actual positive integer cycle the remaining discrete offset cannot
equal the target exactly. The backward affine coefficients change
with the counts, so they cannot simply share the shift polynomial
used for the constant-slope forward rank proof. Whether the
single-line construction can have counts *themselves* upper
convergents remains open. Nor is there a general exclusion of
arbitrarily branching integer trees or the shared-prime avoidance
condition at every prime.

**Next mathematical target.** Develop an integer obstruction to
the simultaneous weighted offset equations for changing forward
and backward slopes, ideally using the full return equation to
control the rank or height of the relevant integer relations.
A proof must distinguish the exact discrete affine offset from
its convex hull, and cannot infer impossibility merely from a
small surviving fraction. A complementary precise test is to
seek a fixed fractional saving in the normalized CRT modulus
or a long single-line example with prescribed convergent counts.

## 16 December · Locking the forward and backward phases

* [Exact endpoint and phase law](Drop-phase-lock.md) gives
  $y=2\lfloor\lambda u/2\rfloor+3$ on whole integer lines with
  the cap and the two landing hypotheses, in all three orders.
  With standard order, nonterminal $F=\lfloor\lambda u\rfloor+3$
  must pass $2v_2(9u+25)+3v_3(4F+5)=6b+17$ with the indicated
  placements. On paired stretches the two residue readings change
  sides together. One reset occurs every four or five pairs, with
  one pair of possible uncertainty in the reverse change.
* [Lookahead](Drop-phase-lookahead.md) proves exponential decay in
  the total length of the undecided intervals, yet no fixed prefix
  suffices on all open integer paths. The limiting threshold set has
  dimension $\log_{59049/8192}2$. The
  [checker](../experiments/drop_phase_lock.py) includes 3,141-node
  words with three common pairs and opposite signs.
* [Full joint rank](Drop-joint-rank.md) and
  [simultaneous congruences](Drop-phase-moduli.md) explain why
  matching slopes alone does not force a short relation. The
  polynomial-count rational near returns can even agree with the
  candidate modulo every integer up to $N^{1/3}$ and retain
  $N-o(N)$ denominator bits. This does not provide further landing
  tests or an integer return. [Rank](../experiments/drop_joint_rank.py)
  and [residue](../experiments/drop_phase_moduli.py) checks pass.
* **Next target.** In the standard case use the same forward integer
  across successive cuts. Track the ternary valuation of
  $4\lfloor\lambda u\rfloor+17$ through a full four- or five-pair
  interval with the placements forced by the binary valuations.
  A contradiction must also cover the undecided timing intervals.
  General branching and the unrestricted cycle problem remain open.

## 16 December · Across complete phase resets

* [One integer controls both valuations](Drop-reset-transfer.md).
  Between low cuts the open survivor fractions are $2^{-145}$
  and $2^{-182}$ up to explicit rounding, for four and five pairs.
  [Exact reset test](../experiments/drop_reset_transfer.py).
* [Fixed counts on a single line](Drop-reset-root.md). Even at every
  sufficiently large upper convergent, arbitrarily many consecutive
  resets can pass after uniqueness. The same fractions hold
  asymptotically over the root candidates in the proved depth range.
  The [181,439-bit witness](../experiments/drop_reset_witness.py)
  crosses cuts 9726–9734. At the next layer the binary and real
  predictions give 1, the inverse prediction 2. This candidate
  exceeds its CRT modulus. [Canonical resets](Drop-reset-canonical.md)
  can also precede a purely ternary mismatch when counts are chosen
  later, with $m<q<m^{13/12}$ on an unbounded sequence.
* [Possible periods](Drop-reset-height.md#6-stop-each-prefix-at-its-own-modulus).
  Among $q=s/2\le Q$ at most $O(Q^{0.4})$ values survive the
  all-order whole-line tests and $O(Q^{0.105})$ the paired tests
  with the cited logarithmic form bound. The elementary alternatives
  are $0.64$ and $0.24$. [Checker](../experiments/drop_reset_height.py).
  All bounds retain the cap and landing hypotheses for integer cycles.
* **Next target.** For prescribed counts, bridge the gap from unique
  representatives to the least positive ones. In §2 of the fixed-count
  proof this requires hitting or excluding a moving arc of width
  exponential in the depth. The present proof controls much larger
  arcs. Sparsity alone cannot eliminate a last survivor. Arbitrary
  branching and unrestricted positive cycles remain open.

## 16 December · Prime indices and reversals

* [Reset invariance and prime samples](Drop-prime-phase.md).
  Away from 2, 3 and 5 only 23, 311, 131 and 8059 can divide
  every placement difference on a reset. At 113 nodes both
  timings occur with one residue modulo 23 and eleven modulo 83.
  A prime reset label excludes a joint slope hit. Prime node
  counts allow it. [Checker](../experiments/drop_prime_phase.py).
* [Index and prime](Drop-prime-boxes.md). Every open phase pair
  occurs at $j,P(j)$ with compatible fixed congruences, including
  all 16 slope patterns at 23 and 83. This proves occurrence only.
  [Repeated first-drop ranks](Drop-rank-sieve.md) give a separate
  22-copy local bound and a [certified triple](../experiments/drop_rank_sieve.py).
* [Return times and sharp 14-pair control](Drop-prime-returns.md)
  give arbitrary simultaneous residues at all low hits with this
  margin. [Finite certificate](../experiments/drop_prime_returns.py).
  [Least representatives](Drop-prime-candidates.md) can pass
  unboundedly many resets with **all** these differences zero
  modulo their hit primes, then fail on the next inverse placement.
  This works even with prime unread size and $q<m^{65/12}$.
* **Next target.** Fix a convergent first. Test whether the
  required numerator can stay in the exact shrinking set of
  realizable offsets at successive cuts once the minimum is the
  least CRT representative. The new construction selects drift
  afterward. The paired-line hypotheses remain essential here.
  No conclusion on integer closure or on the phase distribution
  of $P(P(j))$ follows.

## 16 December · Prime-index graph and first appearances

* Start with [the five-step square](Drop-index-square.md).
  $T^5(83)=T^5(27)=71=P(T^5(23))$. The only returns from
  $P(n)$ to index $n$ as a strict record with counts $(59,36)$
  are $n=20,23$. The [census](Drop-index-returns.md) through
  50 million finds only 3, 7 and 27 going uphill to $P(n)$
  before their first drop. The uphill cutoff is finite.
* [Prime graph](Drop-stride-chains.md). A finite set divides
  a stride with coprime counts iff every pair does. For
  $23,83,431,3001$ only the skipped pair $83,3001$ obstructs.
  Only $23,83$ debut together in 5,131 sampled index links.
  Matched controls give no strong evidence of a general excess.
* [First appearances](Drop-first-appearances.md) covers least
  members and recursive prime positions. The first prime starts
  at lengths 114, 109, 104 and 99 first drop to 20098.
  [Earliest odd starts for prime distances](Drop-first-gap.md)
  have a limiting length-19 frequency between 1.596% and 1.600%.
* [All-landing theorem](Drop-prime-tree.md) and
  [prime selection](Drop-prime-common-landing.md). On open
  integer paths, arbitrarily many primes can first drop to one
  value with any fixed finite chain above three dividing their
  strides and gaps, the optimum exponent gcd, **cap four and
  both avoidance conditions throughout**. Uses Maynard's
  theorem. The [checker](../experiments/drop_prime_tree.py)
  traces 5388-bit examples for the geometry. These examples
  have no asserted primality.
* **Next target.** For a candidate cycle, require the branching
  segment to meet its own return equation at the same minimum.
  The open construction can choose an arbitrarily large lift.
  It leaves that coupling unresolved. Separately, test whether
  the multiplicity for the first prime of each length is unbounded.

## 16 December · Swapping one prime factor

* [Start at 345](Drop-factor-swaps.md). Swapping $23\to37$
  changes the word and preserves distance 86, on the exact
  line $(p,q)=(3+20n,5+32n)$ for starts $15p,15q$.
  [Prime-index successors](Drop-factor-mergers.md) always
  raise the first landing when both exist.
* [The triangle](Drop-factor-triangle.md) is the strongest
  obstruction. Seek $F(pa)=pb,F(qa)=qb$ for odd $a$, with $F$
  the first strict drop. Every pair of $23,83,431$ works for
  arbitrarily many drops, with minimum larger ordinary lengths
  55, 83 and 256 for the two adjacent links and the skipped link.
  Yet five bits force one of the three to lose its factor at a
  common $a$. The [checker](../experiments/drop_factor_triangle.py)
  allows unequal clocks. It also verifies all 17 eligible links
  $p\to P(p)$ for $5\le p\le113$.
* [All counts for 23 and 83](Drop-factor-ladder.md). Any finite
  list of odd counts at least 21 occurs, even starting with a
  variable prime power cofactor of fixed positive exponent $e$
  iff $4\nmid e$ (corrected 17 December 2026 from $8\nmid e$).
  [Minima](Drop-factor-pairs.md) and
  [bounds](Drop-factor-bound.md) include the earlier $29\to109$
  at 52 operations and $49\to17$ at 42. Run all six Python
  checkers matching `experiments/drop_factor_*.py`.
* **Next target.** [Matching pre-drop odd counts](Drop-factor-prefix.md)
  works for any two odd factors equal modulo four. Can the
  weighted offset discrepancy in the last section of the triangle
  note always return to zero for primes above three in that case?
  The triple obstruction concerns simultaneous multiples of one
  cofactor. No proof forces a cycle to contain them.

## 16 December · Integers as prime-index trees

* [Literature and construction](Prime-tree-geometry.md) and
  [offline explorer](../experiments/prime_shape_explorer.html).
  Combine Matula's tree with Liu's polynomial. In the forest
  convention $M(ab)=M(a)M(b)$ and $M(P(j))=M(j)+Y$ for $j\ge2$.
  The coefficient of $Y$ alone counts index steps from 2 or a
  composite. The seven odd lifts of rank product 54 include
  $251,325$ with the same first landing 244.
* [Projection obstruction](Prime-tree-fibers.md). Every Eisenstein
  site $M(n)(1,\omega)$ permits all finite binary and ternary
  residue pairs. Even fixing the tree distance histogram and
  $M\bmod (X^3-1)^3$ can leave every unit class at a chosen depth.
  A separate argument in §5 of the first note excludes a fixed
  polynomial relation between full input and output shapes
  even on $5^m$ with first-drop word 10.
* [Actual drop geometry](Prime-tree-edges.md). Plot
  $x+F(x)\omega$ to distinguish proportional directions from
  conjugate prime components. Common norm divisors for two fixed
  words are bounded unless the normalized affine maps agree.
* **Next target.** Test which projections of several successive
  nonzero edge directions constrain the scaled offset discrepancy.
  The free-size arguments do not address the shrinking cycle
  return interval. No cycle exclusion is claimed.

## December 16 · Successor steps after the main merge

* [Full polynomial](Successor-steps.md). The displacements at
  22, 166 and 15766 coincide. This is a complete list for
  twice a prime with prime index, using an explicit prime bound
  and an exact sieve. Unrestricted completeness is verified
  only through successor 2,000,000,000.
* [First drops](Successor-phase.md). For the edge from $2x$
  to $2x+1$, alignment before a drop makes the two paths from
  $x$ and $2x+1$ identical one step apart. An exact parity
  test gives $12.522\%<d<12.534\%$ for proportional landings
  among odd $x$. Late alignments matter. No prime conditioning.
* [Widths](Successor-width.md) and [rank loss](Successor-rank-loss.md).
  The fixed-window valuation estimate allows unbounded halving
  counts. At most three states in any fixed sufficiently large-valued
  odd window coprime to six can have $R(z)\le z^{0.9}$, sharply.
  There is no effective threshold or uniformity in window length.
* [Contractions](Successor-ranks.md), [ties](Successor-equality.md),
  [leaf edits](Successor-edits.md) and [Eisenstein patterns](Successor-lattice.md)
  distinguish different kinds of agreement.
* **Next target.** In (3) of the polynomial note, classify composite
  indices $r$ compatible with both the tree identity and the numerical
  gap. For the cycle problem, test whether a return forces a fourth
  large rank loss at bounded separation. No such forcing is known.

## December 16 · Testing the fourth rank loss

* [Arbitrary gaps](Rank-loss-spacing.md). The fixed-window proof
  checks out. A new valuation bound at any fixed number of widely
  separated positions charges only the initial log size plus
  $d\log(3/2)$ and a lower-order error for $d$ odd steps.
  From a sufficiently large minimum the fourth $R(z)\le z^{0.9}$
  takes more than $0.767\log m$ forward odd steps even uncapped.
  Four consecutive marks occur at 141 digits in a finite open path.
* [Exteriors](Rank-loss-exteriors.md). The five-prime polynomial
  construction can retain high ranks at every exposed odd integer.
  A third CRT modulus tests a slot before choosing the representative.
  [Bounded rational excursions](Rank-rational-balanced.md) can avoid
  the required prime powers at any fixed set of primes.
  [Linear-period rational returns](Successor-balanced.md) can be
  exponentially close with full denominator and high ranks in every
  numerator. None is an integer cycle.
* **Gap and next target.** No lower bound on marks follows here.
  For a return word with raw offset $C$ and denominator
  $2^N-3^s$, study simultaneous cancellation at primes dividing
  that specific denominator, particularly when their orders vary
  with the counts. Any fixed set of local tests leaves this free.

## December 16 · Cancellation at the actual return denominator

* [Two-sided phase bound](Denominator-phase.md). A primitive integer
  return needs at least $1.52\sqrt s-O(\log s)$ mismatched windows
  on average over the inverse shifts, or $1.78\sqrt s-O_A(\log s)$
  at fixed exponent cap. [Changing blocks](Successor-cancellation.md)
  gives a separate range test even with unequal counts.
  [Block boundaries](Rank-cyclotomic-converse.md#5-each-block-determines-both-integer-boundaries)
  are uniquely decoded in an equal-count tiling. Section 6 allows
  overlapping incoming arcs of positive drift.
* [23 and 83](Denominator-83.md). Exactly 83 rational cycles at
  mean $12/7$ have denominator dividing 1909, counting all least
  periods. Every one retains 83. The equality is unique even for
  arbitrary divisors through $D^{2/3}$. This post hoc statistic
  gives no prime-index mechanism.
* [One swap](Denominator-switch.md) changes 2,596,328 denominator
  bits to 47,203,839 with the same integer exterior and real error
  below $2^{-116}$. [Intermediate levels](Rank-cyclotomic-mask.md)
  can all cancel. [Prescribed divisors](Rank-packet.md) can coexist
  with high ranks and marked residues. All are rational examples.
* **Gap and next target.** Dense mismatches remain uncontrolled.
  At a high phase level, combine the two actual odd residues from
  the neighboring mismatch gaps, keeping their signs and offsets.
  Test whether simultaneous agreement forces a repeated integer
  boundary even when neither gap alone determines its endpoints.

## December 16 · Joining the signed gaps

* [Many-gap theorem](Gaps-many.md). For any sequence of primitive
  integer cycles with $s\to\infty$, the mean inverse-shift mismatch
  count satisfies $\bar k/\sqrt s\to\infty$, without an exponent
  cap. At $\bar k=O(\sqrt s)$ a rational return instead needs
  $\liminf\bar k\log_2 h/N\ge1/2$ for its reduced denominator $h$.
  The Subspace Theorem proof is ineffective. The nonzero binary
  cuts in §2 are essential.
* [Dense mismatches](Gaps-dense.md). For coprime counts each
  rescaled difference retains the exact denominator. Unit
  discrepancies and odd exponents give a deterministic signed
  map. The counting proof tolerates a small positive fraction
  of errors at controlled drift and peak ratio. On the 15,601-step
  rational example, [joining residues](Gaps-signed.md) five steps
  each way excludes 975 positions where separate tests pass.
* [Pairwise obstruction](Gaps-combinatorial.md). Even all ordinary
  spacing tests with integer-compatible exteriors permit the
  square-root scale on rational cycles. [Dense examples](Gaps-obstruction.md)
  pass both signed and ordinary spacing over polynomially many
  neighboring phases. The examples are nonintegral.
* **Next target.** At mixed discrepancies, estimate how many
  exceptional transitions can be inferred from the signed state
  and its residues at three. The decoder currently pays for both
  exponents at each exception. Dense unpredictable changes, large
  excursions and very small drift still prevent a universal exclusion.

## December 16 · Decoding mixed discrepancies and the size of excursions

* **Start with the [finite excursion theorem](Decode-excursions.md).**
  For any shift and target sum let $p$ be the fraction of windows
  missing that sum. In any primitive positive integer cycle,
  $p\le1/8192$ forces more than $s/8$ odd states above
  $2^{1/(64p)}m$. No drift, peak or exponent assumption is needed.
  The [checker](../experiments/decode_excursions.py) reuses both
  separation certificates and tests 53,474 signed reconstructions.
  [Global variation](Decode-density.md) gives a complementary limit.
  At bounded $s\delta$ and the first inverse shift, $p\to0$
  forces almost all numerators above every fixed power of $s$.
* [Ternary observations, §5](Decode-ternary.md) resolves the sign
  ambiguity by the true shift. At $\delta\le1/(\ell+2s)$ the
  truncated observations recover the full word without exception.
  An exact initial signed state alone still admits exponentially
  many open continuations, and separately closed rational rows
  can have integral signed differences everywhere. A
  [third row](Decode-neighbors.md) can kill every pairwise option.
* [Entropy, §§3–6](Decode-entropy.md) and [collisions](Decode-collisions.md)
  charge ambiguity by the multiplicities of ternary histories.
  For $0<\delta\le1$ and $h(1+1/(s\delta))=s^{o(1)}$, a positive
  fraction of heights exceed $3.83m$ for general words and $233m$
  for the alphabet $\{1,3\}$, asymptotically. The 40-step paired
  count also forces matches or excursions above $6m$ under its
  stated hypotheses. All six linked checkers passed.
* **Gap and next target.** The [many-gap theorem](Gaps-many.md)
  and the new excursion inequality still permit a long high
  region. In such a region use three actual shifted rows and
  the signed identities across both adjacent comparisons.
  Count simultaneous ternary histories subject to their common
  exponent word. A contradiction still needs to exclude dense
  mismatches or show that the required excursions cannot close.

## December 16 · Research inventory and handoff

[Theorem inventory](Research-inventory-2026-12-16.md) · [Verification record](Verification-2026-12-16.md) · [Nine research questions](Research-questions-2026-12-16.md)

The replay at 55292a6f passed 79 Python programs and four C++ programs. The prime-index tree move and the matched drops at 23 and 83 have exact formulas. A general excess of prime-index matches remains unproved. Start with Q1 and Q2 for that question, Q4 for the three-term polynomial or Q8 and Q9 for integer cycles.
