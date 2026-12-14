# Research log and backlog — 14 December 2026

Base commit `8f52c41` on research/su3-weight-lattice. Hourly snapshot a478bee was integrated locally in 8d4347a. The earlier isolated work is now integrated on the research branch, together with concurrent checkpoint b239ac7. Earlier notes describe the state
when written. The symbolic question in §6 of the entropy note is now
settled for global letter permutations. No literature priority claimed.

## Current priorities

See [STATUS](STATUS.md) for the current queue, verification scope and CI logs. The next question is whether the fixed-window loss in the signed trace can be made effective on legal trajectories. Keep the dimension fixed when using Evertse. The elementary height comparison gives no such uniform loss. The scalar question needs a reason forcing the excluded configurations, particularly when the surplus is large.

**Operator follow-up.** Quantify reachable target sets for a fixed congruence with a bounded interval of lifts. The unrestricted support theorem fails to distinguish individual seeds. Test whether sublinear height windows or a sequence of compatible refinements give a genuinely new restriction beyond the existing shift bound. For formalization, connect the centered contrast to the CRT counting bijection and verify the ordered-color version.

## Results by iteration

1. **Build repair.** Two uses of simplification at successor indices left
   mismatched addition expressions. Definitional equality suffices. The
   old erroneous build printed a dependency on sorryAx, which is why
   inspecting an individual theorem printout without a successful build
   is unsafe. The revised package imports only the needed Mathlib modules.
2. **Complementation.** Finite parity agreement forces divisibility by a
   power of two. This upgrades one repeating scalar orbit to two. The
   expanding line gives a pair of test inputs for every zero-moving
   permutation. This rules out global rationality preservation, including
   for permutations whose restriction to a particular axis is unknown.
   Permutations fixing zero are the Weyl action on the three defining
   weights. Continuous SU(3) equivariance is neither needed nor assumed.
3. **Finite approximation.** Section 8 of the manuscript derives a lower
   bound for the product of the two numerator heights at fixed odd
   denominators and a linear lower bound for their joint height when the
   denominators vary. This quantifies the qualitative obstruction, even
   when the proposed rational starts change with precision.
4. **Rational return proof.** The Lean height argument now admits bounded
   error B, with large-height threshold K times B. Exact numerator
   equations take B equal to the absolute odd denominator. The formal
   conclusion is a repeated numerator state, sufficient by determinism.

5. **Sparse visits and uniform distortion.** The finite shift and parity
   estimates, reciprocal tail bound, uniform complementary contraction,
   multiplier divergence and expanding-line application passed local
   kernel replay. On a nonrepeating scalar orbit, the multiplier tends
   to infinity even at critical lower frequency.
6. **Combined checkpoint.** Integrated the hourly snapshot into this
   local branch only. Reused its complementary periodicity and parity
   coding lemmas. Both branches had obtained the same global label
   classification. All 17 modules including the import root passed
   kernel replay. A module-based audit checked 477 declarations.
7. **Rational period locking.** The verified coordinate congruence
   predicts the full block period for a reduced common denominator.
   The local divisor law on paper accounts exactly for the (16,10)
   repeated-word cell. It cannot explain the primitive (19,12) excess.
8. **Threshold and counterexample.** On paper, an intermediate height
   restriction strengthens the inverse series to convergence at the
   entropy exponent. A critical word with sparse insertions passes
   this test, yet parity collisions force irrationality. See the
   [proof and evidence guide](Shift-counts-and-periods.md) for scope,
   experiments and commands. No independent priority check is claimed.

9. **Ranked endpoints.** [Source audit and proof](Ranked-valleys.md). Rechecked the 72 bound, the one- and two-node certificates and the concurrent dimer result. Exact determinant brackets and reciprocal sums give 165 for single even runs, 165 for a combined statistic with extra halvings, and 706 for dimers. The shifted raw coordinate avoids assuming that every minimum is 1 modulo 6.
10. **Grouped carries.** [Proof and limitations](Valley-windows.md). The signed trace, fixed-dimensional Diophantine bound and backwards grouping give a superlogarithmic necessary condition. This step is ineffective. The finite experiments check the trace and height bookkeeping. An early small-input halving test violated the required height condition.
11. **Open prefixes.** The window bound constrains subexponential subsequences and disproves integer realization of a family of critical codes. Exhaustive 14-bit tests checked cutting and final partial runs. They do not test the asymptotic conclusion. The combined manuscript and verification details are in STATUS.

12. **Residue operators.** [Proofs and scope](Residue-operators-and-visits.md). Distinguish contraction on uniform lifts from deterministic image rank. Exact contraction survives some linear color projections. The single-coordinate counterexample, full support on unit targets and the incompatible orbits of 27 and 423 block a direct inference from averaging. The sharp finite occupancy test includes excursions and returns.

### Checks and failed strengthenings

Run from the repository root, with Python assertions enabled.

~~~sh
python3 experiments/residue_operator.py > /tmp/operator.json
diff -u experiments/residue_operator_results.json /tmp/operator.json
python3 experiments/visit_exclusions.py > /tmp/visits.json
diff -u experiments/visit_exclusions_results.json /tmp/visits.json
g++ -O2 -std=c++17 experiments/check_visit_box.cpp -o /tmp/verify-visits
/tmp/verify-visits
python3 experiments/valley_audit.py > /tmp/rank.json
diff -u experiments/valley_audit_results.json /tmp/rank.json
python3 experiments/valley_windows.py > /tmp/window.json
diff -u experiments/valley_windows_results.json /tmp/window.json
node experiments/single_even_cluster.js
node experiments/coherent_valley_propagation.js
node experiments/dimer_bidirectional_bound.js
pdflatex -halt-on-error -output-directory=/tmp paper/colored_carry_geometry.tex
pdflatex -halt-on-error -output-directory=/tmp paper/colored_carry_geometry.tex
python3 experiments/complement_prefix.py > /tmp/prefix.json
diff -u experiments/complement_prefix_results.json /tmp/prefix.json
cd lean
lake build
lake env leanchecker -v ColoredCarry
lake env lean Audit.lean
~~~

The four pre-existing experiments were rerun in full. Parsed JSON
matched the recorded results in every case, including the (19,12) cell.
The SU(3) file differed only in the key order of one polarity count.

The pinned Lean 4.35.0-rc3 kernel replays the project declarations
relative to their imports. The printed audits for the principal results
use only propext, Classical.choice and Quot.sound. This does not verify
the analytic dimension argument, the identification of the symbolic
action, or the full finite height estimate. The finite divisibility and
no-repeat steps are formalized in Parity.lean.

The Python checks cover 18 excluded permutations, both choices of the
second color and 16 positive starts over 64 steps. For a = 1 through 16
and lengths 1 through 64, 982 instances admit a positive m in the
theorem. For each, test all 25 ordered denominator pairs from
{1,3,5,7,9}. Inverse branches give the least absolute numerator in each
residue class, then forward iteration checks every bit. The 24,550
tests include unreduced fractions. These are finite tests of the
bounds, not evidence of irrationality on either specified side.

* Dropping the size threshold in strict descent fails. At numerators
  (1,2) the product stays 2 for denominators (1,1) and rises to 3 for
  (3,1).
* The line starting at 1 has prefix 101. The scalar cycle through 1
  realizes it and repeats before the prefix ends. Distinctness is
  guaranteed only in the shorter interval used in the proof.
* At 64 digits with a = q = r = 1 the bound only forces product at
  least 2,669. The exact least absolute numerators are both larger than
  10^18. Sharpness is open.

## Further investigations from the earlier iterations

- [ ] **Entropy proof.** Formalize the finite recurrence for counts
  below $q2^j$, including the last $j$ missing endpoints. Audit the
  first-exit estimate, the conditional endpoint count and the Stirling
  constants independently. They remain outside Lean.
- [ ] **One-sided code tests.** Look for repeated blocks whose lengths
  exceed the log of the predicted scalar numerator heights in a
  specific expanding-line stream. The sparse insertion example works
  by construction and provides no such guarantee on U.
- [ ] **Cycles.** Test how small the log gaps of candidate cycles can
  be in disjoint period ranges before interpreting summability as a
  route to finiteness. A convergent positive series can have infinitely
  many terms.
- [x] **Weyl comparison.** Tested free-orbit alignment, multiplicities
  and first-subset conditioning. Predicted and checked the local count
  in a second factorization by rational period locking.
- [ ] **Primitive correlations.** Measure how joint acceptance changes
  after fixing one color and the cyclic spacings of the others. Check
  another primitive coprime-factor cell with appreciable expected counts.
  The observed 19-step excess is still unexplained.

- [ ] **One-sided irrationality.** Try to bound the upper frequency of
  ones in the U stream starting at 1 strictly below log base 3 of 2.
  That would exclude rationality of that side by subcriticality and
  nonrepetition. A finite histogram or a conjectural equidistribution
  assumption cannot establish this.
- [ ] **Quantitative sharpness.** Track thresholds for the *minimum*
  joint height over odd denominators as precision grows. Use continued
  fractions or two-dimensional lattice reduction, with exhaustive
  small-depth checks. Search for unusually cheap simultaneous matches
  before conjecturing any exponential bound with varying denominators.
- [ ] **Formalization.** Prove the sorted signed-odd correction bound
  and the binomial estimate in Lean. Separately formalize the cylinder
  measure argument and the logarithmic equivalence with Subcritical.

## Logical limits

A rational scalar point has rational parity complement exactly when
its orbit is eventually periodic. Universal preservation on positive
integers therefore repackages the periodicity problem. Global failure
on the expanding line does not refute preservation on that axis.
Neither this failure nor the finite estimates exclude positive cycles
or prove that every positive scalar orbit is subcritical.
