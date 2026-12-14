# Research log and backlog — 14 December 2026

Base commit `8f52c41` on research/su3-weight-lattice. Work isolated on
research/complement-audit-20261214. Earlier notes describe the state
when written. The symbolic question in §6 of the entropy note is now
settled for global letter permutations. No literature priority claimed.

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

### Checks and failed strengthenings

Run from the repository root, with Python assertions enabled.

~~~sh
python3 experiments/complement_prefix.py > /tmp/prefix.json
diff -u experiments/complement_prefix_results.json /tmp/prefix.json
cd lean
lake build
lake env leanchecker -v ColoredCarry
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

## Next investigations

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
- [ ] **Weyl sectors.** Revisit the (19,12) excess using the joint
  torsion character sum. Separate the diagonal Weyl action from the
  product of local actions before treating the factor near three as
  structural. Require a prediction in another coprime-factor cell.

## Logical limits

A rational scalar point has rational parity complement exactly when
its orbit is eventually periodic. Universal preservation on positive
integers therefore repackages the periodicity problem. Global failure
on the expanding line does not refute preservation on that axis.
Neither this failure nor the finite estimates exclude positive cycles
or prove that every positive scalar orbit is subcritical.
