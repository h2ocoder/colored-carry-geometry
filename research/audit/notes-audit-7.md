# Proof audit 7: `Two-consecutive-copies.md`

STATUS: complete

Independent review of the exploratory note [`../Two-consecutive-copies.md`](../Two-consecutive-copies.md)
on 18 December 2026, by a reader who did not write the note, the scripts or the Lean file. The
reviewer's report is reproduced below in condensed form; under each finding the coordinator
records what was changed. The reviewer read the version of the note that preceded these
changes. The reviewer's own scripts are in [`scripts/notes-audit-7/`](scripts/notes-audit-7/).

This is a report by an independent reader, not a kernel-checked statement. The note does not
settle its question, and nothing here says that it does.

## Summary

**Coverage.** The whole note (all sections); the statements of
`lean/ColoredCarry/TwoCopies.lean` compared with the note's wording (Lean was not built by the
reviewer; the build and the axiom audit are recorded in `INVENTORY.md` §1); both scripts
`experiments/two_copies_one_circuit.py` and `experiments/two_copies_windows.py`, read and
re-run in their default mode (both reproduce the saved JSON files byte for byte); every number
of the note traced to an output or recomputed.

**Verdict.** No error in any theorem, proposition, table entry or correspondence with Lean. One
false descriptive sentence (finding 1), one overstated summary sentence (finding 2), several
correct numbers that appeared in no saved output (finding 3), and wording points. No Gap beyond
four omitted one-line facts in the proof of Proposition 2 (finding 5). All were repaired in the
note; none changes a result.

## Findings

Severity classes: ERROR (false or unsupported statement), GAP (proof step missing), MISMATCH
(a number or a Lean statement differs from, or is not found in, its source), NIT (wording).

1. **§5.4, "some windows satisfy `|Δ| ≤ G` (first for `S ≤ 16`: …)". ERROR (minor,
   descriptive).** Such windows occur earlier: `mixed 15 3` has three (closest: types
   `(8,10,5)`, `(15,18,12215)`, `(15,18,12215)`, ratio `451/415`, `v = (32,1,1)`, 0.577),
   `mixed 14 3` has none; `mixed 11 4` has one (types `(6,8,1)`, `(11,14,307)` three times,
   `233/203`, `v = (25,1,1,1)`, 0.973). The quoted window is the closest one for `b = 3`,
   `S ≤ 16`, not the first.
   *Resolution:* confirmed by running `mixed 14 3`, `15 3`, `10 4`, `11 4`; sentence rewritten;
   the four outputs are in `experiments/two_copies_scan_results.txt`.
2. **§5.4 first bullet, "The obstruction is archimedean (Theorem 3)". NIT (overstated).** For
   `a ≤ 28`, six of the 17 triples that pass the size test have some `t₀` in range (eight
   values) and are rejected only by the carry decoder; three of these values belong to the
   class `(S, r) = (22, 11)`, outside the all-pairs check `S ≤ 20` (that class has a single
   word, so nothing is at risk).
   *Resolution:* the sentence is restricted to `S + v ≥ 29`, and §3.4 now says that six triples
   are excluded only by the decoding.
3. **Numbers found in no saved output. MISMATCH (traceability).** §3.4: 486 convergents with
   `29 ≤ a ≤ 75`, 42 admissible, the last at `a = 55`, none from `a = 76`, margins 9 and 85
   bits. §5.4: the description of the 42 windows; the relative gap `2.7·10⁻⁵`. All confirmed by
   the reviewer's recomputation.
   *Resolution:* the sub-range scans and `mixed 14 4 list` (which prints the 42 windows) were
   added to `experiments/two_copies_scan_results.txt`; the relative gap is now a field of
   `long_windows` in the default output.
4. **Status labels "as in INVENTORY.md §2". MISMATCH (labelling).** That section has no class
   Computed or Heuristic.
   *Resolution:* the note now says that these two labels are its own, and that Computed is
   Conditional on a computation in the inventory's classes.
5. **§2, proof of Proposition 2. GAP (trivial).** Correct and complete for the fields of
   `Circuit` except four unstated one-line facts: `y_i ≠ 0`; `h` odd; `Δ ≠ 0`; `y_b ≠ y_0`. The
   model requires nothing of the points inside a word or a contraction.
   *Resolution:* the four facts were added to the proof.
6. **§0 item 2 and §2, "Verified for `b = 1`". NIT.** The Lean hypothesis is `c = kΔt₀`,
   `c' = hΔt₀`, not `Δ ∣ G`; they agree because `G = 3^v c/k` and `Δ` is prime to three.
   *Resolution:* stated in §2.
7. **§5.3, "three necessary conditions, each stronger than the one before". NIT.** (b) alone
   does not imply (a); the script counts (b) among the windows passing (a); (c) implies both.
   The range of total contraction of §5.1 is proved necessary for a configuration only, so the
   counts (a) and (b) refer to the tested range. Widening the range by two on each side for
   `mixed 13 4`, `14 4`, `18 3` did not change the counts.
   *Resolution:* the paragraph was rewritten accordingly.
8. **§3.4 conclusion and §5.3: incomplete dependencies. NIT.** `S ≤ 8300` also uses the
   Paper-only bound `v < 1.4095·S + 1.63`; the window searches rely on the Paper-only range of
   §5.1.
   *Resolution:* both dependencies are now named in the table of §0 and in §3.4.
9. **§0 item 8 and §5.3: coverage. NIT.** There was no `same` search for `b = 4`, and `mixed`
   skips windows that use one pair in every circuit.
   *Resolution:* `same 12 4` was run (no window passes even `|Δ| ≤ G`) and added to the table;
   the coverage is now stated in §5.3.
10. **§3.4 table, "pass remainder test". NIT.** The counts include degenerate Euclid steps (the
    terminal step with `Δ = 0` and the steps `n < 2`).
    *Resolution:* stated under the table.
11. **§4, "The smallest shared ratio is `67/61`". NIT.** Smallest in height, not in value.
    *Resolution:* "of least height".
12. **§5.1, "With `|y_0| ≥ 75` and `|y_i| ≥ 5`". NIT.** Valid but unexplained and not sharp:
    the size conditions give `|y_i| ≥ 15` and `|y_0| ≥ 375` for positive valleys, and then the
    admissible sets shrink to `{V*}` (positive, `b ≤ 5`) and `{V* − 1}` (negative, `b ≤ 4`).
    *Resolution:* the origin of the crude bounds and the sharper sets are now stated; the
    script keeps the larger range.
13. **§5.4 Heuristic, "It predicts that there is no configuration". NIT.** The number
    `2^{−340}` concerns three fixed families of one pair of words; a prediction for all windows
    would need a lower bound for `|λ/θ − 1|` and a sum over pairs of words. Otherwise the
    paragraph is labelled and worded honestly.
    *Resolution:* the sentence is restricted to the three families.
14. **§0, relation to `Consecutive-pair-determinant.md`. NIT.** That note contains neither the
    convergent criterion nor the merge identity.
    *Resolution:* the sentence was corrected.
15. **§3.5, reference. NIT.** The theorem on rationals with restricted numerators and
    denominators is usually cited as Ridout, Mathematika 4 (1957), 125–131; the 1958 paper is
    the p-adic generalization. Neither could be opened by the reviewer.
    *Resolution:* both references are listed as "to be checked"; the statement remains
    unverified against a source.

## Checked and found correct

- **Reproduction.** Both default scripts reproduce the saved JSON files.
- **Lean against the note.** `winP`, `winQ`, `winC` are the note's `P`, `Q`, `C`;
  `window_affine`; `two_copies_determinant` (all four parts); `two_copies_valley_dvd`,
  `two_copies_size`; `one_circuit_two_copies`, `one_circuit_approx`, `one_circuit_convergent`,
  `one_circuit_two_copies_exist`; `runMap_merge`, `carry_merge`, `ratio_append`, `ratio_merge`.
- **§1.2, §1.3.** `gcd(Δ, 6hk) = 1`; the sign of `Δ`; `t₀ ≡ 5 (mod 6)`; the reduced form and
  the size conditions. Tested exactly on 400 synthetic windows with `Δ ∣ G` forced, together
  with the descent of §2, the distortion product and the formula for `τ`.
- **§3.2, §3.3.** Both one-`v` arguments; an independent brute force over all `v` for `S ≤ 14`
  gives the minima 3,809 and 10,165. Theorem 3 and the sharper form (on the 17 candidates). The
  constants 0.2047, 3.85, 1.4095, 1.63. At most four `β`; `v ≥ max(1, 2β − 3a)`.
- **§3.4.** Every table entry. The remainder filter (the Euclid identities; the bit-length
  test errs on the safe side), `clock_range`, the stepping of `t₀`, the decoder. An independent
  enumeration of all convergents without the filter for `a ≤ 400` gives the same 17 triples.
  The margins also hold for the steps the script's minimum skips. `S ≤ 8300` implies
  `a ≤ 20000`.
- **§3.5.** The quoted inequality follows from the standard form as far as the reviewer knows
  (not checked against a source). The deduction: coprimality, the left side below
  `3^{−v} q^{−2}`, the constants, the threshold `S ≥ 41`, the final finiteness step.
- **§4.** The merge identity, `c(U⋄U) = (N/3 + D/4) c_U`, the class ratio and `34147/31555`;
  the census numbers and the seven pairs of ratio `67/61`.
- **§5.1, §5.2.** The distortion formula, both displayed bounds, the admissible sets of `V`,
  the criterion `|t| > 2τ`, Proposition 5.
- **§5.3.** All rows of the table reproduced by an independent vectorised implementation.
- **§5.4.** The three long windows recomputed from the affine maps: margins 2.8797, 1.5619,
  1.5045; 427, 835, 1,017 bits; signs; `Δ ∤ G`.

## Not checked

- The three large continued-fraction scans (`a > 3000`) and `crosscheck 18` were not re-run
  (eleven single values of `a` were spot-checked).
- The larger window searches were not re-run with the repository script (they were reproduced
  with the reviewer's own implementation).
- Lean was not built by the reviewer.
- Ridout's theorem was not compared with a source.
- The claim that Proposition 4 "removes the bounded-budget hypothesis" of
  `Repeat-compressed-projective-windows.md` §3 was only skimmed.
- Changes made after the review (the resolutions above, the row `same 12 4`, the sharper sets
  of §5.1) were not read by the reviewer.
