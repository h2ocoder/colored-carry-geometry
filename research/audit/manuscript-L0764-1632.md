# Audit inventory — `paper/colored_carry_geometry.tex`, lines 764–1632

## Summary

1. **Scope:** Sections "Complementary trajectories and limits of symbolic symmetry", "Counting low valleys and controlling long contraction windows", "Averaging residues and excluding individual visits", "Common sets of possible targets at bounded height", "A power saving from paired parity windows". Every line of the range was read; 72 claims are inventoried.
2. **Status counts:** Verified 3 · Partial 16 · Paper-only 31 · Conditional 22 · Gap 0 · False 0.
3. **Verified (statement matches Lean source exactly):** thm:pairinteger (`integral_complementary_iff`, `integral_complement_finite_prefix`); the abstract multi-step capacity inequality (`successor_region_capacity`); the deterministic exclusion (`Residue.incompatible`). Lean was not run by this audit (forbidden); "Verified" means the source statement matches and relies on the coordinator's build and axiom audit.
4. **thm:product:** the pre-existing Lean theorems `complementary_one_periodic` / `complementary_both_periodic` are about integer *numerator* orbits with an external odd denominator, not about ℚ∩ℤ₂ — Partial. A new file `RationalTransport.lean` (appeared during the audit, in progress elsewhere) states `complementary_rational_both_periodic` for `x y : ℚ` with odd reduced denominators; as read it is exactly the manuscript theorem. Not compiled by me; promote to Verified once built and axiom-audited.
5. **thm:s4:** Lean has only the line dynamics, `line_pair_obstruction` (fixed-denominator numerators) and the geometric S₃ (`Weyl.lean`, new). No E₂, no code Q, no S₄ action on points, no "rational-coordinate point", no converse — Partial.
6. **thm:precision:** Lean has only the distinctness step `line_prefix_no_repeat`; the bound with B_q(n) and the constant 60 are not formalized (`Contraction.line_uniform` is a different inequality with constant 2^{3652(|q|+|r|)+2}) — Partial. The paper proof is correct (re-derived; 17,344 brute-force instances, 0 violations).
7. **Companion-denominator bounds:** every Lean theorem (`companion_period_power_bound`, `companion_denominator_gt_245b`, `divisor_period_power_bound`) takes the cycle product estimate `hprod` and the external period bound as *hypotheses*; the cycle multiplier identity, the ranking of numerators and the binomial product are not in Lean. r > 245·10^9 and all later numerical thresholds are Conditional on Hercher Cor. 29 + Barina; the ρ/k > 243/200, 1223/1000, 5/4 improvements additionally rest on block-product certificates in four supplements that this audit did **not** check.
8. **thm:ranked (N ≥ 165, dimer b ≥ 706)** is Conditional on Barina (2^71) and Simons–de Weger Lemma 12/Rhin; the paper proof was followed in full and the five-row certificate was recomputed independently (all digits agree). Lean has arithmetic lemmas only; `Valley.bracket` is abstract and never instantiated.
9. **Evertse-dependent results** (lem:window, the N/log s theorem and corollary, the divergent-side obstruction, lem:pairedsep, thm:paired and its consequences, the fixed-dictionary clock via the p-adic Subspace Theorem) are Conditional and ineffective; the exact form of the cited external inequalities was not checked against the sources.
10. **Other Lean scope limits:** `PairedWindows` is Q=1 only; `ResidueOperator.exact_contrast` is the scalar identity only; `HeightOperator` is a finite analogue at p=3/2 only; `VisitPacking` has structural lemmas only (no eq:packrec, no thm:common). The manuscript's own Lean-status sentences in this range (lines 907, 927, 940, 974, 1373, 1446, 1499, 1631) are accurate; no overstatement of formalization was found in the manuscript text.
11. **Gap/False findings: none mathematical.** Textual issues: (a) line 940 says the 266.52-billion bound "remains the strongest one in this manuscript" although line 931 states 272.4 billion (stale sentence); (b) line 873: the sieve rejects all candidates only if "necessary cycle frequency inequalities" includes positivity 2^k > 3^{k−t} — two candidates, (r,a) = (5,1) and (1967,185), have integral complements, namely the known negative cycles through −10 and −136; (c) line 972: for the 837799 example the displayed "exact comparison" 2^{2N} > x_0²3^{2S}(S+1) does not hold; the example follows from the direct budget 2s−N = 66 > 65; (d) line 863: the m ≥ 32 argument for r ≥ 5 is redundant (gcd(r,6)=1 already); (e) line 1038 silently drops a factor log 3 (harmless); (f) the unlabeled theorem at 1149 depends on Rhin's bound through eq:nodegap without saying so.
12. **Independently reproduced numerics (own Python, exact arithmetic):** all companion thresholds (245, 261.5, 264.78, 266.52, 272.4 billion and divisor variants); sieve (1,512,049 candidates, 0 unresolved, 32 frequency survivors); thm:ranked certificate; all four tables of Section 9 (sparse, repeated-block, K_pos, mean-label) and the q ≤ 10000 shift census (18/11/3); one- and two-cluster enumerations (6 and 156 seeds); b ≥ 72, b ≥ 371; exit-tree example (99 vs 58); Ω window (42 integers ≤ 50000); visit-box numbers (rank 19, max 224 at 869889, |D(100)| = 1414, |D(128)| = 433, 679, 37037/123); mod-9 law; Q=7, J=12 counterexample.
13. **Top 5 unformalized elementary lemmas by leverage:**
    1. *Cycle multiplier identity* for a periodic `scalarOrbit q` word (2^k·∏a_i = ∏(3a_i+q) over odd states) + *ranking lemma* (the i-th smallest of t distinct positive integers in h prescribed residue classes mod 6d is ≥ 6d⌊(i−1)/h⌋+1; d=1 gives 3i−2) + binomial product bound. Discharges `hprod` everywhere: eq:complementdenom, eq:companionrank/period, the 245·10^9 corollary, divisor and coset refinements, sieve reduction, run-signature product, |G_r| ≥ k−2t.
    2. *Two-sided parity coding for general odd q* (first n digits of `scalarOrbit q x`, `scalarOrbit q y` agree ⇔ 2^n ∣ x−y; currently one direction for general q, converse only for q=1 as `lift_bits`). Unlocks the finite-certification variant, general-Q `PairedWindows` (lem:pairedmass, carry formula, `incoming`, `suffix_gap`), the height-budget transfer and uniqueness of Ω.
    3. *Signed ranking product*: n distinct nonzero odd integers o give ∏(1+q/(3|o|)) ≤ B_q(n) ≤ C(n+q,q) ≤ (17/16)^n17^q. With `line_prefix_no_repeat` this completes thm:precision including the constant 60.
    4. *Cyclic node decomposition* of a periodic `scalarOrbit 1` word (weights with U ≥ 2k−3s > s/6) + *instantiation of `Valley.bracket`* at the five certificate rows by integer power inequalities. Reduces thm:ranked and the Section 9 tables to their two explicit external hypotheses.
    5. *ℚ-transport* (`ratT` ↔ `scalarOrbit q`, in progress in `RationalTransport.lean`) + a *code-level statement of thm:s4* from `line_pair_obstruction` and `Weyl.lean`, and a definition of Ω on ℤ_[2]. Promotes thm:product to Verified and opens thm:s4, the denominator clock and the real-window classification.
    Runners-up: Finset wrapper |𝒪∩S| ≤ k+|T^k(S)| from `segment_shift`; eq:packrec from `shift_packing` + `prefix_unique`; colored version of `exact_contrast` and of `no_three_after_odd`; coset invariance of `scalarOrbit q` modulo d ∣ q.

## Conventions and coverage

- **Status rule used.** Verified = a Lean declaration whose statement (read in source) is the manuscript claim. Partial = some Lean components exist but with stronger hypotheses, weaker conclusion, a restricted case (e.g. Q=1, scalar, fixed denominator) or missing steps. Paper-only = written argument and/or in-repo computation, no Lean (the Proof check says whether I re-derived or reproduced it). Conditional = the claim depends on an external theorem or external computation (Barina; Hercher Cor. 29; Simons–de Weger Lemma 12/Rhin; Evertse 1984 Thm 2; Evertse's p-adic Subspace Theorem notes), whatever its Lean coverage.
- **Lean paths** are relative to `lean/ColoredCarry/`. Line numbers are those of the files as read on 2026-12-18; `RationalTransport.lean` and `Weyl.lean` appeared while the audit was running and may still change.
- **Not audited in depth (stated honestly):** the block-product certificates Q < 2^2998, 2^9996, 2^99990, 2^19990 and their supplements (`research/Companion-successor-bound.md`, `Companion-coset-collision.md`, `Companion-chain-capacity.md`, `Companion-multistep-capacity.md`); the multi-step interval/CRT bound for |P_n|; the weighted exit-tree dynamic program; the matroid-greedy optimality argument and the class-1-mod-6·12^h claim; shell constants in the projective packing; the lower bound in the total-variation rate and the converse support construction (sanity-tested numerically only); the shortest-witness step of the finer estimate at 1623–1629; bookkeeping of the corollary at 1160–1168; the F_{1,0}(∞) enclosure; the Q=1 separation checks for 2 ≤ J ≤ 1024; the j<40 CRT shell enumeration; all reported experiment sample counts; the two carry-cancellation examples. External statements (Hercher Cor. 29, Simons–de Weger Lemma 12, Evertse Thm 2 (13)–(14), Evertse notes Thm 11.1.2, Belaga, the rStation attributions) were not compared with their sources. Results imported from outside the range (eq:bridge constant-boundary estimate, uniform distortion, cor:uniform, lem:cert, bijectivity of the code Q) were taken as given.
- Numerical evidence quoted here is never a proof. Nothing in this range, verified or not, settles the Collatz conjecture; the manuscript does not claim otherwise in this range.

---

## A. Complementary trajectories and limits of symbolic symmetry (lines 764–1057)

### thm:product — Complementary rational product descent (lines 768–777)
- **Statement:** If x, y ∈ ℚ∩ℤ₂ have complementary infinite scalar parity itineraries under the shortened map T, then both orbits are eventually periodic.
- **Hypotheses that matter:** both points rational with odd denominator; complementarity at *every* time n ≥ 0 (infinitely many digits); parity = 2-adic parity (parity of the numerator over an odd denominator).
- **Dependencies:** scalar parity bijection/injectivity (classical; used for "periodic word ⇒ periodic state" and to transfer a repeat to the complement); finiteness of a fixed-denominator lattice in a bounded interval. No external theorem.
- **Paper proof strategy:** fix odd denominators; if neither orbit repeats both leave every bounded interval, then at each step exactly one coordinate is odd and |x_{i+1}y_{i+1}| = |3x_i+1||y_i|/4 < |x_i y_i| once |x_i|>1, giving an infinite strictly decreasing sequence of positive integers |p_i r_i|.
- **Proof check:** followed completely; correct. The strict drop needs |x_i|>1 (|3x+1|<4|x|), which the proof secures by escape from bounded intervals; the "one periodic ⇒ other periodic" step needs parity injectivity for *different* odd denominators (Lean: `complement_repeat_of_repeat`). No gap.
- **Lean:** (a) original modules: `complementary_one_periodic` (`lean/ColoredCarry/Symbolic.lean:154`) — for integers q, r with q%2=1, r%2=1 and integer numerators x, y with `∀ n, scalarOrbit q x n % 2 ≠ scalarOrbit r y n % 2`, concludes `ScalarEventuallyPeriodic q x ∨ ScalarEventuallyPeriodic r y`; `complementary_both_periodic` (`lean/ColoredCarry/ParityCoding.lean:139`) — same hypotheses, conclusion ∧. These are statements about *numerator* orbits with an external fixed odd denominator parameter, not about elements of ℚ. (b) A new module `lean/ColoredCarry/RationalTransport.lean` (mtime after this audit began; the item flagged "in progress elsewhere") defines `OddDen x := x.den % 2 = 1`, `ratParity x := x.num % 2`, `ratT : ℚ → ℚ`, proves `ratT_div`/`ratT_iterate_div` (:105/:125, representation by `scalarStep q`/`scalarOrbit q` for every odd q) and states `complementary_rational_both_periodic` (:227): for `x y : ℚ` with `OddDen x`, `OddDen y` and `∀ n, ratParity (ratT^[n] x) ≠ ratParity (ratT^[n] y)`, both `∃ i j, i < j ∧ ratT^[i] x = ratT^[j] x` and the same for y. Read as source, that statement is exactly the manuscript theorem (plus `oddDen_iff_padic_norm_le_one` :490 and `padicT_ratToPadicInt` :606 identifying OddDen/ratT with ℤ_[2]). I did not compile it and it contains no `sorry` by text search.
- **Status:** Partial — as audited in the pre-existing modules (fixed-denominator numerators only). Promote to Verified once `RationalTransport.complementary_rational_both_periodic` passes the coordinator's build and axiom audit (in progress elsewhere).
- **Unlocks / leverage:** the ℚ-transport (`ratT_div`, `ratParity_div`) is the single lemma family that also upgrades the finite-certification variant, the Ω statements (denominator clock, real window) and the rational clause of thm:s4.

### unlabeled claim near line 778 — Finite certification variant (first-disagreement index) (line 778)
- **Statement:** For rational starts x/q, y/r (integer numerators, positive odd denominators, rx−qy ≠ 0) the parity digits first disagree at index v₂(rx−qy) (counting from 0). Consequently, if a proposed complementary numerator orbit repeats at indices a<b while the original numerator orbit has d = X_b−X_a ≠ 0, complementarity fails within the first b+v₂(d)+1 digits; if d=0 the first b comparisons certify infinite complementarity. Also asserted: thm:product is "a discrete proof of a consequence of" Monks–Yazinski.
- **Hypotheses that matter:** odd denominators; rx ≠ qy; the test applies only to an already periodic candidate (the text says so).
- **Dependencies:** classical parity coding; determinism. Citation `monks` (attribution only, nothing is used from it).
- **Paper proof strategy:** clear denominators; while the difference is even both states take the same branch and the difference is halved (possibly times 3), so the first disagreement occurs exactly when the valuation reaches 0.
- **Proof check:** re-derived: with common denominator qr the numerators rx, qy differ by rx−qy; same parity ⇒ same branch ⇒ new difference = (1 or 3)·(old)/2; correct in both directions. The b+v₂(d)+1 count is correct (shifted trajectories disagree at relative index v₂(d); the candidate's shifts are identical).
- **Lean:** only pieces. `scalar_parity_prefix_dvd` (`ParityCoding.lean:46`): agreement of the first n digits of two numerators with the *same* odd q ⇒ 2^n ∣ x−y (one direction, common denominator). `scalar_parity_injective` (`ParityCoding.lean:93`). `complement_repeat_of_repeat` (`ParityCoding.lean:119`). Size-form transfers: `scalar_parity_prefix_eq_of_small_diff` (`FiniteHeight.lean:22`), `complementary_repeat_transfers_in_window` (`FiniteHeight.lean:55`). Converse (2^n ∣ x−y ⇒ digits agree) only for q=1: `lift_bits` (`PairedWindows.lean:21`). No statement "first disagreement index = v₂(rx−qy)" and none for distinct denominators.
- **Status:** Partial.
- **Unlocks / leverage:** a two-sided parity-coding lemma for general odd q (digits agree for n steps ⇔ 2^n ∣ x−y), then `scalarOrbit_scale` (`GlobalClock.lean:57`) to reduce distinct denominators to a common one. Also unlocks general-Q versions of the PairedWindows lemmas.

### unlabeled claim near line 778 — Rational complement ⇔ no divergence (line 778)
- **Statement:** Rationality of the scalar parity complement Ω(n) of every positive integer n is equivalent to the absence of divergent positive integer trajectories (not to the full Collatz conjecture; a separate no-cycle argument is needed).
- **Hypotheses that matter:** "divergent" = not eventually periodic; Ω(n) is the 2-adic integer with the complementary parity word.
- **Dependencies:** thm:product (⇒); classical "eventually periodic parity word ⇒ rational 2-adic integer" (⇐).
- **Paper proof strategy:** one sentence; immediate from thm:product and the classical correspondence.
- **Proof check:** correct in both directions (checked). Correctly does not claim anything about cycles.
- **Lean:** none found (no Ω, no ℤ₂ parity-word object; `RationalTransport.lean` has `padicT` on ℤ_[2] but no complement map).
- **Status:** Paper-only.
- **Unlocks / leverage:** needs an Ω definition on ℤ_[2] (existence/uniqueness of a point with prescribed parity word) — a moderately sized but elementary development that would also serve the denominator-clock and window entries.

### thm:s4 — Global rationality-preserving label permutations (lines 780–786)
- **Statement:** Among the 24 permutations of the four labels (acting as autoconjugacies through the code Q), a permutation preserves the rational-coordinate points of E₂ iff it fixes the label 0; each of the other 18 sends at least one actual Eisenstein integer to a point with a nonrational coordinate.
- **Hypotheses that matter:** uses the full four-symbol coding Q: E₂ → {0,1,ω,ω²}^ℕ being a bijection (existence *and* uniqueness of a point with a given code), Weyl S₃ equivariance, and thm:product over ℚ∩ℤ₂ "on the scalar axis".
- **Dependencies:** injectivity/surjectivity of Q (earlier sections, outside this range); Weyl symmetry; thm:product; invariance of the line b=−1−a.
- **Paper proof strategy:** the integer line b=−1−a carries only colors 1, ω and a strictly increasing orbit; move it by a Weyl element to colors c=σ⁻¹(0), e; the point and its c↔e exchange map under σ to two scalar-axis points with complementary, non-eventually-periodic parities; thm:product forbids both being rational.
- **Proof check:** argument is sound given the cited structure. Two points deserve explicit proof in the text: (i) "exchanging c, e gives a second integer point" (true: it is the Weyl reflection of the line point); (ii) "they belong to the same scalar axis over ℤ₂ by uniqueness of full coding" (needs: a code using only {0, σ(e)} is the code of a point on the corresponding axis). The theorem only shows that *one of two* integer points has an irrational image, which is what is claimed.
- **Lean:** fragments only. `expanding_line_step` (`Symbolic.lean:20`), `U_increases` (:30), `UOrbit_strictMono` (:44), `line_orbit` (:49), `expanding_line_not_periodic` (:55); `line_pair_obstruction` (`Parity.lean:43`): for a>0 and odd q, r there are no integer numerators x, y with `scalarOrbit q x n % 2 = UOrbit a n % 2` for all n and `scalarOrbit r y n % 2 ≠ UOrbit a n % 2` for all n — this is the arithmetic core (fixed-denominator form). ω-rotation equivariance `carryRotate_*` (`Symbolic.lean:353–423`); a new `Weyl.lean` (appeared during the audit: `step_mulOmega` :113, `step_conjPoint` :119, `orbit_axis_one` :257 etc.) gives the geometric S₃ and axis restriction for the integer map. Not in Lean: E₂ itself, the code Q on E₂ and its bijectivity, the action of S₄ on points, "rational-coordinate point", the converse (zero-fixing ⇒ rationality preserving), the count 18.
- **Status:** Partial.
- **Unlocks / leverage:** (1) ℚ-transport (above); (2) a statement of label permutation on *codes* avoiding E₂: "for every σ with σ(0)≠0 there are integer points P, P′ whose σ-relabelled codes are the codes of no pair of rational axis points" — provable from `line_pair_obstruction` + `Weyl.lean` without constructing ℤ₂[ω].

### thm:precision — Simultaneous height bound (lines 788–832)
- **Statement:** Let a ≥ 1, a_i = U^i(a) with U(a) = (3a+(a mod 2))/2; let x/q, y/r (integer numerators, positive odd denominators) realize the first L parities of (a_i) and of their complements. If 1 ≤ m ≤ L and 2^{L−m} > a_m − a, then with n = m−1 and B_q(n) = ∏_{j=1}^{n}(1 + q/(3(2⌈j/2⌉−1))): |xy| ≥ (4/3)^n/(B_q(n)B_r(n)) and n < 60·max(|x|,|y|,q,r).
- **Hypotheses that matter:** only the first L digits are matched; the gap condition 2^{L−m} > a_m−a is what gives distinctness through time m; x, y ≠ 0 through time n.
- **Dependencies:** parity coding (difference multiplied by 3/2 along agreeing steps); no external input.
- **Paper proof strategy:** a repeat x_i=x_j would force 2^{L−j} ∣ a_j−a_i; so numerators are distinct and nonzero; each odd step multiplies |x_i y_i| by (3/4)(1+q/(3|x_i|)); sort distinct signed odd magnitudes (each magnitude at most twice); then binomial bound and explicit constants.
- **Proof check:** every step re-derived and correct: 2⌈j/2⌉−1 ≥ j/2; ∏(1+q/j) = C(n+q,q) ≤ (17/16)^n 17^q; (4/3)(16/17)² = 1.1811 ≥ 7/6; (7/6)^5 > 2; 2^12 > 4·17²; hence n ≥ 60H_* impossible. Python: B_q(n) ≤ C(n+q,q) ≤ (17/16)^n 17^q for all odd q<60, n<80; brute force of the theorem for a ≤ 12, L ∈ {6,10,14,18}, q,r ∈ {1,3,5,7}, both sign choices of the lifts: 17,344 instances, 0 violations (tightest ratio |xy|/bound = 4.0). One presentational point: "Neither list contains zero through time n, as zero is fixed" relies on distinctness through time m = n+1 (a zero at time ≤ n would repeat at the next step) — fine.
- **Lean:** `line_prefix_no_repeat` (`Parity.lean:67`) = Step 1 (no repeat of the numerator within the first m steps under the gap hypothesis `(UOrbit a m − a).natAbs < 2^(L−m)`), stated with an abstract "equal bits ⇒ equal line bits" hypothesis. `line_uniform` (`Contraction.lean:182`) is a *different* quantitative statement (4^m|q||r| ≤ 3^m·W·W·2^{3652(|q|+|r|)+2} in the W-height normalisation), not the B_q(n) bound and not the constant 60. Nothing in `Precision.lean` concerns this theorem (`reciprocal_bound` ≤ 1824 is thm:sparse, outside this range).
- **Status:** Partial.
- **Unlocks / leverage:** (1) "finite set of n distinct nonzero odd integers ⇒ ∏(1+q/(3|o|)) ≤ B_q(n)" (signed ranking lemma); (2) B_q(n) ≤ C(n+q,q) ≤ (17/16)^n 17^q; (3) the final numeric step. All elementary; with `line_prefix_no_repeat` they give the full theorem with the constant 60.

### unlabeled remarks near line 834 — sufficiency of 3^m(a+1) ≤ 2^L, a=1 example, (1,2) swap (lines 834–842)
- **Statement:** a_m+1 ≤ (3/2)^m(a+1), so any m ≤ L with 3^m(a+1) ≤ 2^L satisfies the gap hypothesis; for fixed a,q,r the required |xy| grows at least exponentially in L; for a=1 the first three bits 101 are also realized by the scalar cycle 1,2,1,2 (so distinctness over the full prefix cannot be assumed); the pair (1,2) swaps, so strict contraction can fail at small height.
- **Hypotheses that matter:** none beyond thm:precision.
- **Dependencies:** thm:precision.
- **Paper proof strategy:** direct.
- **Proof check:** U(a)+1 ≤ (3/2)(a+1) ✓; U-orbit of 1 is 1,2,3,5 (parities 1,0,1) and T-orbit of 1 is 1,2,1 ✓; (1,2)→(2,1) ✓. Exponential growth: B_q(n) is polynomial in n for fixed q ✓.
- **Lean:** none found for these remarks (`U_increases` only).
- **Status:** Paper-only.
- **Unlocks / leverage:** trivial once thm:precision is formal; low priority.

### thm:pairinteger — Integral complementary pairs and finite-prefix obstruction (lines 844–857)
- **Statement:** The only integer pairs with opposite scalar parity at every time are (0,−1), (−1,0), (1,2), (2,1). For a non-special pair of nonzero integers with opposite parity for its first L steps, 6^j ≤ |xy|·5^j with j = ⌊L/2⌋.
- **Hypotheses that matter:** integers (denominator 1); second clause needs x,y ≠ 0 and the pair not special.
- **Dependencies:** none external.
- **Paper proof strategy:** the four pairs are closed forward and under opposite-parity integer predecessors; otherwise the product |x_i y_i| is non-increasing with factor ≤ 5/6 unless the odd coordinate is 1, and two consecutive equalities force a special pair.
- **Proof check:** followed; correct (the factor |3o+1|/(4|o|) is 1 at o=1, ≤ 5/6 for odd o ≥ 3, and < 3/4 for negative odd o; equality at two consecutive steps forces the pair (1,2)).
- **Lean:** `integral_complementary_iff` (`lean/ColoredCarry/IntegralComplement.lean:241`): `(∀ i, scalarOrbit 1 x i % 2 ≠ scalarOrbit 1 y i % 2) ↔ SpecialPair x y` with `SpecialPair` (:16) exactly the four pairs. `integral_complement_finite_prefix` (:302): for x ≠ 0, y ≠ 0, ¬SpecialPair x y and opposite parity for all i < L, `6^(L/2) ≤ pairProduct x y * 5^(L/2)` (`pairProduct` = |x||y|, natural division). Both clauses match the manuscript exactly. Supporting: `special_predecessor` (:38), `integral_complement_two_step` (:142).
- **Status:** Verified (statement match by reading source; kernel/axiom status per coordinator's build).
- **Unlocks / leverage:** already used for "r ≠ 1" and for the basin criterion (`power_three_companion_reaches_trivial`).

### eq:complementdenom — Companion cycle, product condition, r ≥ 3 and r ≥ 5 (lines 859–867)
- **Statement:** For a hypothetical nontrivial positive integer cycle with period k, odd count s, minimum m>1: s > k/2; the complementary word has a positive rational cycle with reduced odd denominator r; 4^k ≤ (3+1/m)^s (3+r)^{k−s}; r ≥ 3; and since m ≥ 32, r ≥ 5.
- **Hypotheses that matter:** nontrivial positive integer cycle; m ≥ 32 comes from direct iteration of 1..31.
- **Dependencies:** cycle multiplier identity 2^k = ∏_{odd}(3+1/x_i); rational periodic point of a word (denominator 2^k−3^{k−s}); thm:pairinteger for r ≠ 1.
- **Paper proof strategy:** multiply the two cycle identities; exclude r=1 by the integral-pair classification; exclude r=3 by s>5k/8 (from (3+1/32)^5 < 2^8) and 6^3 < 2^8.
- **Proof check:** arithmetic verified exactly: 97^5 < 2^8·32^5 (ratio 255.92/256), 6^3=216<256; 1..31 reach 1 (Python). Remark: r=3 is already impossible because r ∣ 2^k−3^t with t ≥ 1 forces gcd(r,6)=1 (the text itself says this at line 869), so the m ≥ 32 argument is redundant but correct.
- **Lean:** none found for the cycle identity or the companion construction. Only the r=1 exclusion rests on Verified thm:pairinteger.
- **Status:** Paper-only.
- **Unlocks / leverage:** *cycle multiplier identity for T_q-cycles* (2^k·∏odd a_i = ∏odd(3a_i+q)) — one lemma that feeds this entry, eq:companionrank, all divisor/coset refinements, the run-signature product and the |G_r| bound.

### unlabeled claim near line 869 — Finite companion-denominator sieve, r > 10000 (lines 869–873)
- **Statement:** With t = k−s < 3k/8 and companion minimum a/r in lowest terms: gcd(a,6r)=1, 2^k ≤ (3+r/a)^t, hence (3a+r)^3 > 256a^3 and a<r. For every r ≤ 10000 coprime to 6 an exhaustive enumeration of these minima (1,512,049 candidates, 3000-step budget, zero unresolved) rejects every candidate; hence any hypothetical nontrivial positive integer cycle has companion denominator r > 10000.
- **Hypotheses that matter:** nontrivial positive integer cycle (so 8t<3k and 2^k>3^s); computational.
- **Dependencies:** eq:complementdenom context; script `experiments/companion_denominator_sieve.py`.
- **Paper proof strategy:** finite reduction to minimal numerators, then machine enumeration.
- **Proof check:** reduction re-derived (2^k ≤ (3+r/a)^t and 8t<3k give (3+r/a)^3 > 2^8). **Independently re-implemented** (my own Python, not the repo script): 1,512,049 candidates ✓, 0 unresolved ✓; rejections: 1,401,702 fall below the minimum, 96,267 enter another cycle, 13,280 return with 8t ≥ 3k, 798 return with non-integral complement. Exactly two candidates have an *integral* complement — (r,a)=(5,1) and (1967,185) — and these are the companions of the known negative cycles through −10 and −136 (2^k < 3^s), so they are rejected only by the positivity inequality 2^k > 3^{k−t}. With that inequality the count of "frequency-surviving cycles" is 32, matching line 888. So the claim holds provided "necessary cycle frequency inequalities" includes 2^k > 3^s (the text should say this explicitly).
- **Lean:** none found.
- **Status:** Paper-only (finite reduction by hand + computation, reproduced independently; not kernel-verified, as the manuscript states).
- **Unlocks / leverage:** low (superseded by the analytic bounds below); the reduction lemma (3a+r)^3 > 256a^3 is a one-line corollary of the cycle identity.

### eq:companionrank / eq:companionperiod — Analytic companion-period bound (lines 875–886)
- **Statement:** For a primitive positive T_r-cycle with odd numerators a_1<…<a_t (distinct, coprime to 6, so a_i ≥ 3i−2) and u = ⌈r/9⌉: 2^k = ∏(3+r/a_i) ≤ (r+3)·3^{t−1}·C(t−1+u, t−1) ≤ (r+3)·4^{t−1+u}. If moreover 8t<3k (true for the companion of a positive integer cycle): 2^k < (r+3)^4·2^{8(u−1)}, i.e. k < 8u + 4log₂(r+3) − 8; hence liminf r/k ≥ 9/8 along unbounded periods. Attribution: the minimum-numerator bound is a specialization of Belaga's perigee inequality.
- **Hypotheses that matter:** primitivity (distinct odd numerators), positivity, gcd(a_i,6)=1, 8t<3k.
- **Dependencies:** cycle multiplier identity; ranking of distinct positive integers coprime to 6; `belaga` (attribution only).
- **Paper proof strategy:** rank bound a_i ≥ 3(i−1) for i ≥ 2 gives 3+r/a_i ≤ 3(1+u/(i−1)); telescoping product is a binomial; raise to the 4th power and cancel 2^{8t}.
- **Proof check:** re-derived: r ≤ 9u ⇒ r/a_i ≤ 3u/(i−1); ∏_{j=1}^{t−1}(1+u/j) = C(t−1+u,t−1); 3^{t−1}C(·) ≤ 4^{t−1+u} (term of (1+3)^{t−1+u}); 2^{4k} ≤ (r+3)^4 2^{8(t−1+u)} < (r+3)^4 2^{3k+8(u−1)} ✓. liminf ✓. Belaga attribution not checked against the source.
- **Lean:** `rank_factor_bound` (`CompanionBound.lean:18`) and `first_rank_factor_bound` (:29) — the single-factor inequalities; `companion_period_power_bound` (:39): from `8*t < 3*k` and the **hypothesis** `hprod : 2^k ≤ (r+3)*2^(2*t+2*(u−1))` derives `2^k < (r+3)^4*2^(8*(u−1))`; `companion_period_bit_bound` (:62). The cycle identity, the distinctness/ranking of the numerators, and the product/binomial estimate (i.e. `hprod` itself) are not formalized.
- **Status:** Partial.
- **Unlocks / leverage:** discharging `hprod`: (i) cycle multiplier identity, (ii) "the i-th smallest of t distinct positive integers coprime to 6 is ≥ 3i−2", (iii) ∏_{j<t}(1+u/j) = C(t−1+u,t−1) ≤ 4^{t−1+u}/3^{t−1}. This also discharges the hypotheses of `companion_denominator_gt_245b` and `divisor_period_power_bound`.

### unlabeled claim near line 888 — r > 245,000,000,000 (line 888)
- **Statement:** Conditional on Hercher's Corollary 29 (s > 137,500,000,000 odd states for a nontrivial cycle when convergence is verified through 3·2^69) with Barina's verification through 2^71 as premise: 53k > 84s > 11,550,000,000,000, and r ≤ 245·10^9 would give u ≤ 27,222,222,223, r+3 < 2^38 and k < 217,777,777,928, a contradiction; so r > 245·10^9.
- **Hypotheses that matter:** the two external computational/theoretical results; 2^k > 3^s.
- **Dependencies:** **External:** Hercher, JIS 26 (2023) Art. 23.3.5, Cor. 29 (`hercher`) — used exactly as "any nontrivial positive cycle has more than 1.375·10^11 odd terms, given verification of all n < 3·2^69"; Barina, J. Supercomput. (`barina`) — used as "all n < 2^71 converge". Internal: eq:companionperiod.
- **Paper proof strategy:** plug the external lower bound on s into eq:companionperiod.
- **Proof check:** arithmetic verified exactly (Python): 3^53 > 2^84; 84·137.5e9 = 11.55e12; k ≥ 217,924,528,302; for r = 245e9: u = 27,222,222,223, bound k < 217,777,777,928 ✓ (monotone in r). The external statements were not checked against the sources (no web access used); the numbers are consistent with the published k ≥ 217,976,794,617 bound as I recall it.
- **Lean:** `companion_denominator_gt_245b` (`CompanionBound.lean:83`): hypotheses `hfreq : 8*t < 3*k`, `hprod : 2^k ≤ (r+3)*2^(2*t+2*((r+8)/9−1))`, `hperiod : 84*137500000000 < 53*k` ⇒ `245000000000 < r`. The external premise and the product estimate are explicit hypotheses (its docstring says so) — so it is an arithmetic implication, not the manuscript claim.
- **Status:** Conditional (Hercher Cor. 29 + Barina).
- **Unlocks / leverage:** same as eq:companionrank (discharge `hprod`, `hfreq`); `hperiod` must stay an explicit external hypothesis.

### unlabeled claims near lines 888–907 — Reported finite experiments of the companion section (lines 888, 890, 896, 907)
- **Statement:** `companion_period_bound.py` checks the ranking/inequalities on 165,026 marked primitive rational periodic words (length ≤ 19, 0<t<3k/8) plus the 32 frequency-surviving cycles of the sieve; `complementary_products.py` tests 33,024 opposite-parity integer pairs in [−128,128]², 32,814 two-step inequalities, 11,200 rational-step product drops and all 8,190 marked periodic binary words of length ≤ 12; `totient_period_bound.py` 12,000 sampled words; `companion_subgroup_bound.js` 6,000 words / 5,572 cycles / 6,972 synthetic ranks; local carry cancellation fails to transfer to the complement for explicit primitive examples with (k,s,p) = (70,44,7) and (297,187,23).
- **Hypotheses that matter:** these are sanity experiments; the text asserts no theorem from them except the two counterexamples to a *local* implication.
- **Dependencies:** repo scripts.
- **Paper proof strategy:** n/a (reported computations).
- **Proof check:** not re-run (I may not execute repo scripts that write result files). Independently confirmed only: 8,190 = Σ_{n≤12} 2^n ✓ and the "32 frequency-surviving cycles" ✓ (my own sieve). The two carry-cancellation examples were not reproduced (words are stored only in the script).
- **Lean:** none (not applicable).
- **Status:** Paper-only (unreproduced computational reports, except as noted).
- **Unlocks / leverage:** none.

### unlabeled claim near line 892 — Divisor-sensitive refinement (lines 892–896)
- **Statement:** For a divisor d of the companion denominator r ≥ 5, h = φ(6d) = 2φ(d), u = ⌈rφ(d)/(9d)⌉: the i-th smallest odd numerator satisfies a_i ≥ 6d⌊(i−1)/h⌋+1; if t ≥ h the multiplier product is ≤ (r+3)^h 3^{t−h} C(t−h+u, t−h) ≤ (r+3)^h 4^{t−h+u}; with 8t<3k: 2^{k+8h} < (r+3)^{4h} 2^{8u} (also for t<h); liminf r/k ≥ 9d/(8φ(d)) along periods with d ∣ r.
- **Hypotheses that matter:** d ∣ r is *assumed*, never proved; primitive positive cycle; 8t<3k.
- **Dependencies:** cycle identity; counting of residues coprime to 6d.
- **Paper proof strategy:** same ranking argument in blocks of 6d containing h admissible residues.
- **Proof check:** re-derived including the t<h case: (r+3)^{4h}2^{8u} ≥ (r+3)^{4t}·8^{4(h−t)}·2^{8u} ≥ 2^{4k+12(h−t)+8u} > 2^{k+8h}, because 3k+4h−12t+8u > 4(h−t) > 0 by 3k > 8t ✓.
- **Lean:** `divisor_rank_factor` (`TotientBound.lean:13`): from `r*h ≤ 3*B*u` and `B*j ≤ h*a` gives `(3a+r)·j ≤ 3a·(j+u)` (single factor, generic B,h,u); `divisor_period_power_bound` (:31): from `8*(h+v) < 3*k` and **hypothesis** `hprod : 2^k ≤ (r+3)^h*2^(2*v+2*u)` gives `2^(k+8h) < (r+3)^(4h)*2^(8u)` (case t = h+v ≥ h only). Counting of admissible residues, product estimate and the t<h case are not formalized.
- **Status:** Partial.
- **Unlocks / leverage:** same three lemmas as eq:companionrank, with "integers coprime to 6d" (or lying in a prescribed set of h residues mod 6d) in the ranking lemma.

### unlabeled claim near line 898 — Multiplicative-coset refinement (lines 898–905)
- **Statement:** For d>1 dividing r, G_d = ⟨2,3⟩ ≤ (ℤ/d)^×, g = |G_d|: all numerators lie in one coset of G_d; with oddness and 3-unit conditions CRT gives exactly 2g admissible residues per block of 6d; so the rank proof applies with h = 2g, u = ⌈rg/(9d)⌉: 2^{k+8h} < (r+3)^{4h}2^{8u} and liminf r/k ≥ 9d/(8g). Examples: g=11 (d=23), g=23 (d=47), g=253 (d=1081).
- **Hypotheses that matter:** d ∣ r assumed; fixed reduced denominator.
- **Dependencies:** divisor-sensitive refinement; group theory of ⟨2,3⟩ mod d.
- **Paper proof strategy:** numerator steps mod d multiply by 2⁻¹ or 3·2⁻¹, so the coset is invariant.
- **Proof check:** correct; g values verified by Python (ord computations): 11, 23, 253 ✓.
- **Lean:** only the generic arithmetic `divisor_rank_factor` / `divisor_period_power_bound` (`TotientBound.lean:13,31`), which are parametric in h,u and so also cover this instance; coset invariance and CRT count not formalized (the manuscript says so, line 907).
- **Status:** Partial.
- **Unlocks / leverage:** coset invariance of `scalarOrbit q` modulo d ∣ q (two-line induction) + ranking lemma in residue classes.

### unlabeled claim near line 909 — Successor-flow refinement, r > 6k/5 (lines 909–913)
- **Statement:** For the set S of t distinct odd numerators of a primitive positive T_r-cycle and threshold L: with N = #{positive odd 3-units ≤ L}, B = #{such a with 3a+r ≡ 2 mod 4 and 3a+r > 2L}, m = |S∩[1,L]|: m−(N−B) ≤ t−m; for 2L ≥ r, B ≥ (L+r)/18−2 and N ≤ L/3+1, hence 5a_i ≥ 36i−18t+r−54 whenever 2a_i ≥ r. Via a block-product certificate (supplement `research/Companion-successor-bound.md`, Q < 2^2998): r > 6k/5 whenever 100t ≤ 37k and k ≥ 6,000,000. Every companion of a nontrivial positive integer cycle has 100t < 37k (1..1000 reach 1; 3001^63 < 2^100·1000^63).
- **Hypotheses that matter:** primitive positive T_r cycle; 100t ≤ 37k; k ≥ 6·10^6.
- **Dependencies:** cycle identity, rank bounds; the supplement's fixed rational certificate; small-seed computation.
- **Paper proof strategy:** forced exits above L have distinct successors above L (injectivity of the odd successor on the cycle); feed the improved rank bound into a block product.
- **Proof check:** counting lemma and the rank inequality re-derived by hand ✓ (m ≥ i at L = a_i gives 2i ≤ t + N − B ≤ t + L/3+1 − (L+r)/18 + 2). Verified exactly: 1..1000 reach 1; 3001^63 < 2^100·1000^63; hence the minimum is ≥ 1001, 2^k < (3001/1000)^s, so s > 63k/100 and 100t < 37k ✓. **Not audited:** the block-product certificate Q < 2^2998 and the 1,109 block factors (only the outer logic "2^k ≤ (r+3)Q^n, r+3 ≤ 2^{2n−2999}" was checked).
- **Lean:** none for the flow count or certificate. (`successor_distinct_capacity`, `SuccessorCapacity.lean:56`, is the abstract fact |S∩A| ≤ |f(A)| for f injective on S; not this inequality.)
- **Status:** Paper-only (with an unaudited finite certificate).
- **Unlocks / leverage:** the abstract one-step flow inequality is the n=1 case of `successor_region_capacity`; what is missing is the arithmetic count of N, B in residue classes.

### unlabeled claim near line 915 — Coset flow and disjoint successor collisions, ρ/k > 243/200 (lines 915–921)
- **Statement:** With d ∣ r, g = |⟨2,3⟩_d|, c = g/d, ρ = cr, b_i = ca_i: N ≤ cL/3+2g, B ≥ c(L+r)/18−2g (2L ≥ r); U(4a+r) = U(a); J ≥ c(L−r)/24−g disjoint collision pairs for L ≥ r; 2m ≤ t+N−B−J; hence b_i ≥ 3i−6g, 5b_i ≥ 36i−18t+ρ−72g (2a_i ≥ r), 17b_i ≥ 144i−72t+ρ−360g (a_i ≥ r). Certificate (`Companion-coset-collision.md`, Q < 2^9996): ρ/k > 243/200 for sufficiently large primitive periods with 10000t ≤ 3693k; companions of positive integer cycles satisfy the frequency restriction (3001^6307 < 2^10000·1000^6307).
- **Hypotheses that matter:** as above; "sufficiently large" threshold is divisor-dependent.
- **Dependencies:** previous entry; supplement certificate.
- **Paper proof strategy:** add disjoint pairs {a, 4a+r} with a common successor (at most one of each pair in the cycle) to the flow count.
- **Proof check:** U(4a+r)=U(a) ✓ (3(4a+r)+r = 4(3a+r)); disjointness by residues mod 3 ✓; the three rank inequalities follow from the stated counts (spot-derived the second and third: 2i ≤ t + cL(1/3−1/18−1/24)+… gives 17/72 slope ✓). 3001^6307 < 2^10000·1000^6307 verified exactly. **Not audited:** certificate Q < 2^9996 and its threshold.
- **Lean:** none found.
- **Status:** Paper-only (unaudited finite certificate).
- **Unlocks / leverage:** as above.

### unlabeled claim near line 923 — Full successor-chain capacity, ρ/k > 1223/1000 (lines 923–925)
- **Statement:** For the candidate set A_L (positive odd 3-units ≤ L in the coset): U(a)=U(b), a<b ⇔ b = f^j(a), f(a)=4a+r; adjacent admissible members are a→4a+r (a ≡ r mod 3) and a→16a+5r (a ≡ 2r mod 3); |U(A_L)| = N−E_1−E_2; every multi-member class has its successor below L; |U(A_L)∩[1,L]| = N−E_1−E_2−B; so m ≤ N−E_1−E_2 and 2m ≤ t+N−E_1−E_2−B. Certificate (`Companion-chain-capacity.md`, M=100000, Q < 2^99990): ρ/k > 1223/1000 when 10000t ≤ 3693k and k is beyond a divisor-dependent threshold (d=1: k ≥ 1,099,900,001).
- **Hypotheses that matter:** counts candidate images, not realizable cycles (text says so).
- **Dependencies:** previous entries; supplement.
- **Paper proof strategy:** exact description of the fibres of U on the candidate set.
- **Proof check:** fibre description re-derived (equal odd parts of 3a+r, 3b+r ⇒ ratio 2^e with e even since both are ≡ r mod 3 … hence b = f^j(a)) and **tested by brute force** for (r,L) ∈ {(1,500),(5,700),(7,900),(11,2000),(13,3000),(25,550),(35,4000)}: every fibre is an f-chain and |U(A_L)| = N−E_1−E_2 in all cases ✓ (with A_L = odd 3-units coprime to r). **Not audited:** the piecewise-linear majorants and certificate Q < 2^99990.
- **Lean:** none found.
- **Status:** Paper-only (unaudited finite certificate).
- **Unlocks / leverage:** as above.

### unlabeled claim near line 927 — Abstract multi-step capacity inequality (lines 927, 940)
- **Statement:** For P_0 = A, P_{n+1} = A ∩ U(P_n) and a finite cycle set S of size t on which U is an injective self-map, with m = |S∩A|: (n+1)m ≤ nt + |P_n|.
- **Hypotheses that matter:** U injective on S and S closed under U; finite sets.
- **Dependencies:** none.
- **Paper proof strategy:** repeated inclusion–exclusion on the closed injective cycle.
- **Proof check:** correct (induction on n).
- **Lean:** `successorRegion` (`lean/ColoredCarry/SuccessorCapacity.lean:13`) and `successor_region_capacity` (:81): for `S A : Finset α`, `f` injective on S, `∀ a ∈ S, f a ∈ S`, any n: `(n+1)*(S ∩ A).card ≤ n*S.card + (successorRegion f A n).card`. Matches the manuscript's abstract inequality exactly (the manuscript's own claim at lines 927/940 that this, and only this, is kernel-verified is accurate).
- **Status:** Verified (statement match by reading source).
- **Unlocks / leverage:** n=1 gives the one-step flow inequalities used in the three preceding entries once N, B, E_i counts are formalized.

### unlabeled claim near line 927 — Scale-uniform multi-step endpoint bound, ρ/k > 5/4 (lines 927–931)
- **Statement:** With inverse valuations truncated to 1..V and inverse words (A_j x − B_j)/3^j: |P_n| ≤ ρ(D_{n,V}(X) + n(3X+1)/(3·2^{V+1})) + g(M_{n,V}(X)+2n); via exact envelopes at depths 2, 3, cutoff 8 on a 300-point grid (`Companion-multistep-capacity.md`, M=20000, Q < 2^19990): ρ/k > 5/4 for sufficiently large primitive periods with 10000t ≤ 3693k (d=1: k ≥ 87,980,001).
- **Hypotheses that matter:** as above.
- **Dependencies:** abstract capacity inequality (Verified); supplement certificate.
- **Paper proof strategy:** count endpoints of length-n inverse words by merged intervals and CRT classes, with a tail bound for large valuations.
- **Proof check:** the recursion A_j = 2^{v_j}A_{j−1}, B_j = 2^{v_j}B_{j−1}+3^{j−1} and the tail bound were read and are plausible; **not independently re-derived in detail and the certificate was not audited.**
- **Lean:** only the abstract inequality above. The manuscript states "The arithmetic interval and product proofs remain unformalized" — accurate.
- **Status:** Paper-only (unaudited finite certificate).
- **Unlocks / leverage:** low until the simpler one-step counts are formal.

### unlabeled claim near line 934 — Exit-tree packing and weighted capacity (lines 934–940)
- **Statement:** In the directed graph a→U(a) on A=A(L), exit-reaching components are disjoint in-trees with longest path lengths h_1 ≥ … ≥ h_b; if m = |S∩A| < t and q = t−m then m ≤ Σ_{j ≤ min(q,b)} h_j; this is exact for the relaxed local problem; weighted form 2^k ≤ β^t P(m,q) with β = 3+r/L. Example: r=25, d=5, L=550, t=100: old capacity m ≤ 99, tree packing m ≤ 58.
- **Hypotheses that matter:** m < t is essential (stated).
- **Dependencies:** injectivity of U on the cycle.
- **Paper proof strategy:** each selected low state eventually exits; at most one forward-closed path per exit tree; exit successors are distinct high states.
- **Proof check:** argument followed; correct. **Example reproduced independently:** N=146, |U(A)|=125, B=26, old bound ⌊(100+125−26)/2⌋ = 99; 26 exit roots with heights 12,6,5,4,3,3,2,…; largest m with m ≤ Σ_{j ≤ 100−m} h_j is 58 ✓. Experiments (685 graphs etc.) not re-run. The weighted dynamic program was not checked.
- **Lean:** none for trees/weights (only the abstract multi-step inequality; the text says exactly this).
- **Status:** Paper-only.
- **Unlocks / leverage:** low.

### unlabeled claims — Conditional numerical corollaries of the companion refinements (lines 896, 905, 913, 921, 925, 931, 974)
- **Statement:** Under the external period premise (k ≥ 217,924,528,302 from 53k > 84·137.5·10^9): r ≤ 306·10^9 excluded if 5∣r, ≤ 286·10^9 if 7∣r, ≤ 357·10^9 if 35∣r; r > 512·10^9 if 23∣r, > 500·10^9 if 47∣r, > 1.04·10^12 if 1081∣r; r > 261,500,000,000 (from 6k/5); r > 264,778,301,886 (243/200), 553,627,358,490 / 541,068,703,855 / 1,131,325,471,698 with divisors 23 / 47 / 1081; r > 266,521,698,113 (1223/1000) and 557,272,641,509 / 544,631,296,144 / 1,138,774,528,301; r > 272,405,660,377 (5/4) and 569,575,471,698 / 1,163,915,094,339; |G_r| > 56,965,471,698 (or > 113,930,943,396 if −1 ∈ G_r).
- **Hypotheses that matter:** all are conditional on Hercher Cor. 29 + Barina; divisor cases additionally assume the divisor; the ρ/k bounds additionally rest on the unaudited certificates.
- **Dependencies:** **External:** `hercher` Cor. 29, `barina`. Internal: the refinements above.
- **Paper proof strategy:** substitute the external lower bound on k.
- **Proof check:** every displayed number recomputed exactly (Python integers/fractions): thresholds 306/307, 286/287, 357/358 (excluded/not), 512/513, 500/501, 1040–1041/1050; 6k/5 ⇒ 261,509,433,962 ≥ 261.5e9 ✓; 243/200 ⇒ 264,778,301,886.79 ✓; 1223/1000 ⇒ 266,521,698,113.2 ✓; 5/4 ⇒ 272,405,660,377.4 ✓; all divisor versions ✓; |G_r| ≥ k−2t > 0.2614k ⇒ 56,965,471,698.14 ✓. (Line 940's "266.52-billion lower bound remains the strongest one in this manuscript" predates the 272.4-billion bound of line 931 — a stale sentence, not an error of mathematics.)
- **Lean:** only `companion_denominator_gt_245b` (see above); none of these numbers.
- **Status:** Conditional (Hercher Cor. 29 + Barina; plus unaudited paper certificates for the ρ/k-based lines).
- **Unlocks / leverage:** none beyond the parent entries.

### unlabeled claim near line 945 — Exact denominator clock (line 945)
- **Statement:** If n>0 has rational complement Ω(n) = a/(3^e r) (lowest terms, gcd(r,6)=1) then after i steps the reduced companion denominator is 3^{max(0,e−E_i)}·r, E_i = number of even original steps before i; there are infinitely many even original steps; n reaches {1,2} iff its companion is rational with r=1; in the trivial basin the initial reduced denominator is exactly 3^E (E = even steps before first entry into {1,2}); Ω(2^m) = 2^m/3^{m−1} − 1; for n in the basin outside {1,2,4}, Ω(n) ≤ −1/9 with equality only at 8.
- **Hypotheses that matter:** basin-conditional statements; Ω(n) rational is a hypothesis in the first part.
- **Dependencies:** thm:pairinteger; parity injectivity.
- **Paper proof strategy:** track the 3-adic valuation of the denominator through odd/even companion steps; inverse branches from the terminal states.
- **Proof check:** all parts re-derived by hand ✓ and **checked by brute force** (exact rationals): Ω computed by backward recursion is complementary for 60 digits for all n<300; denominator = 3^E for all n ≤ 20000; Ω(2^m) formula for m<30; Ω(n) < −1/9 for all 3 ≤ n ≤ 50000, n ∉ {4,8}, Ω(8) = −1/9 ✓.
- **Lean:** `global_three_clock` (`GlobalClock.lean:85`): for odd r and a with (e>0 → 3∤a), the numerator orbit with denominator 3^e·r equals 3^c·b with c = min(e, odd count) and 3∤b when c<e (the forward clock, in numerator form). `companion_odd_count_unbounded` (:211); `power_three_companion_reaches_trivial` (:230): x>0 and a complementary numerator orbit with denominator 3^e ⇒ x reaches 1 or 2 (forward direction of "iff r=1" only). `DenominatorClock.lean`: `inverse_odd_numerator` (:17), `inverse_even_numerator` (:22), `inverse_*_preserves_three_unit` (:27,:30), `forward_odd_clock` (:33) — single-step algebra. Not in Lean: Ω, reduced denominators, the converse direction, exactness 3^E, the family, the bound −1/9.
- **Status:** Partial.
- **Unlocks / leverage:** ℚ-transport + an Ω definition; the converse (trivial basin ⇒ companion with 3-power denominator) is a finite backward induction using the two inverse lemmas already present.

### unlabeled claim near line 947 — Real companion window in the trivial basin; unbounded family n_j (lines 947–963)
- **Statement:** With 𝓑 the positive integers reaching {1,2}: {n ∈ 𝓑 : −1 < Ω(n) < 0} = {2^m : m ≥ 3} ∪ {3·2^m : m ≥ 0} ∪ {5·2^m : m ≥ 0}. For j ≥ 1, m = 3^{j−1}, n_j = 2^j(2^m+1)/3^j − 1 is an integer with T^j(n_j) = 2^m and Ω(n_j) = 2^j(2^m/3^{m−1} − 1) < −2^{j−1} for j ≥ 3; so neither |Ω| nor the full denominator is bounded on 𝓑.
- **Hypotheses that matter:** restricted to the trivial basin.
- **Dependencies:** denominator clock entry.
- **Paper proof strategy:** backward tree from 8 in the variable z = −Ω: even predecessor z ↦ (2z+1)/3, odd predecessor z ↦ 2z; only three even rays stay in (0,1).
- **Proof check:** tree analysis re-derived ✓. **Brute force:** for n ≤ 50000 the window contains exactly 42 integers and equals the stated set ✓ (the manuscript also reports 42); n_j integrality, T^j(n_j) = 2^m and the Ω formula verified for j ≤ 7; the inequality < −2^{j−1} is false for j=1,2 and true for j ≥ 3, exactly as qualified.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** same as the denominator clock.

### unlabeled claim near line 965 — Finite complementary height budgets and full-modulus group capacity (lines 965–974)
- **Statement:** If the first N states x_i of a positive integer trajectory are distinct with s odd states and width W, and a_i is a fixed-odd-denominator (q) numerator trajectory with complementary parity for L ≥ N−1+b digits, 2^b > W, then the first N numerators are distinct and 2s−N ≤ H_q(a_0) + E_small ≤ H_q(a_0) + q, where H_q(a) = min{h : |a| ≤ 2^h q}; for a reduced fraction and d ∣ q coprime to 6: 2s−N ≤ H_q(a_0) + (q/d)|G_d|. Rank estimate 2^{2N} ≤ x_0² 3^{2s}(s+1). Example: the 320-state prefix of 837799 (193 odd states, width < 2^31) with 350 digits excludes every odd denominator ≤ 65 with real magnitude ≤ 1. For a positive primitive companion cycle: |G_r| ≥ k−2t (≥ 2(k−2t) if r>1 and −1 ∈ G_r).
- **Hypotheses that matter:** short-suffix assumption 2^b > W (necessary: 2^m−1 example); distinctness of the original prefix.
- **Dependencies:** parity coding; coset invariance; cycle height return.
- **Paper proof strategy:** height potential H_q changes by −1 on even steps above the box and by ≤ +1 on odd steps; distinct even numerators in [−q,q] are distinct residues mod q.
- **Proof check:** all steps re-derived ✓ ((1+1/(3(2i−1)))² ≤ (i+1)/i ⇔ 24i²−31i+9 ≥ 0, true for i ≥ 1; even box is a complete residue system mod q ✓; cycle version: at least k−2t even numerators in (0,r] ✓). 837799 data verified (Python): first 320 states distinct, 193 odd, width 1,487,492,265 < 2^31, 2s−N = 66 > 65 ✓. Clarification: for this example the stated "exact comparison 2^{2N} > x_0²3^{2S}(S+1)" does **not** hold (2^640 vs ≈2^655.5 with S=192); the example follows from the direct budget 2s−N = 66 > H+q with the observed s. The wording could mislead but the conclusion is right.
- **Lean:** `scalar_parity_prefix_eq_of_small_diff` (`FiniteHeight.lean:22`), `complementary_repeat_transfers_in_window` (:55) (repeat transfer under a size bound), `finite_height_budget` (:83; abstract summation inequality for a potential with the stated step behaviour), `distinct_odd_rank_square` (:95; the squared rank factor inequality). Not in Lean: the instantiation to H_q, E_small ≤ q, coset counting, the rank product, |G_r| ≥ k−2t. The manuscript's "candidate Lean formalizations; full argument not yet kernel-verified" is accurate.
- **Status:** Partial.
- **Unlocks / leverage:** instantiate `finite_height_budget` with H_q on `scalarOrbit q` (needs |scalarStep q a| ≤ 2·max(q,|a|) and exact halving); coset invariance lemma (shared with the coset refinement).

### unlabeled claim near line 976 — Uniform finite certification (line 977)
- **Statement:** For a reduced odd-denominator candidate a/q and positive integer x, with b = ⌈log₂x⌉, h = H_q(a), c_q = ⌈log₂q⌉, C = (q/d)|G_d|, N = 8b+6(h+C)+64, L = 2N+max(b,h+c_q)+1: complementary parity for the first L digits certifies a/q = Ω(x) and an aligned repeat at indices i<j<N; equivalently every false rational candidate has first mismatch index < L.
- **Hypotheses that matter:** reduced candidate; d ∣ q coprime to 6.
- **Dependencies:** height budget + rank estimate (previous entry); parity injectivity.
- **Paper proof strategy:** if the first N original states were distinct the two estimates give 7N ≤ 34b+17⌈log₂(N+1)⌉+27(h+C), contradicting the choice of N; then the original repeats and the size bound 2^{N+h}q transfers the repeat.
- **Proof check:** fully re-derived ✓: 17(2−log₂3) = 7.056 ≥ 7, 17·log₂3 = 26.94 ≤ 27; with ⌈log₂(N+1)⌉ ≤ N/8 one needs 4.875N > 34b+27(h+C), true for the chosen N; width of the first N original states < 2^{N+b−1}, covered by L; companion differences ≤ 2^{N+h}q < 2^{L−N}. Minor: the justification "8m+8 ≤ 2^m for m ≥ 8" is stated for a restricted range, but ⌈log₂(N+1)⌉ ≤ ⌊N/8⌋ does hold for all N ≥ 64.
- **Lean:** none for this statement (ingredients as in the previous entry).
- **Status:** Paper-only.
- **Unlocks / leverage:** follows from the previous entry once instantiated.

### unlabeled claim near line 979 — Group-order counterfamily (line 979)
- **Statement:** For every M ≥ 1 there are infinitely many s with k = ⌈s·log₂3⌉, 1/(4M) < 2^k/3^s − 1 < 1/(2M), t = k−s, 10000t < 3693k, such that the word 1^s0^t has a positive nonintegral rational cycle with minimum in (M,4M), whose complementary cycle has reduced denominator r ≥ 2^{k−2t} > 2^{k/4} and |G_r| ≥ (⌊k/8⌋+1)(⌊k/16⌋+1) ≥ k²/128. Hence no universal linear upper bound on |G_r| follows from positivity, primitivity, the frequency restriction and a high minimum alone.
- **Hypotheses that matter:** the originals are nonintegral (the text stresses this).
- **Dependencies:** density of {s·log₂3}.
- **Paper proof strategy:** explicit periodic points of 1^s0^t and of its complement.
- **Proof check:** fully re-derived ✓ (minimum (3^s−2^s)/(2^k−3^s) ∈ (M,4M) for large s; nonintegral since s consecutive odd steps need x ≡ −1 mod 2^s; r ≥ (2^k−3^t)/(3^t−2^t) > 2^{k−2t}−1; the integers 2^i3^j ≤ 2^{0.224k} < r are distinct elements of G_r).
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none needed (a limitation statement).

### unlabeled claim near line 981 — Two-sided run signatures and integrality (lines 981–987)
- **Statement:** For a positive primitive numerator cycle with odd parameter q coprime to 6, local minima m_i followed by odd/even runs of lengths a_i, b_i: m_i = 2^a u_i − q, 3^a u_i − q = 2^b m_{i+1}; the forward run fixes m_i mod F = 2^{a+b+1}; with the preceding run (A,B) CRT fixes one class mod F·3^A and exactly two classes mod J = F·3^{A+1}; 2^k/3^s = ∏_i(1 + q(1−(2/3)^{a_i})/m_i); grouping by signature (A,B,a,b) and taking the smallest admissible distinct values v_j ≥ ℓ gives 2^k∏3^a v_j ≤ 3^s∏(3^a v_j + q(3^a−2^a)). Reported: a prefilter only (840 words: 436 survive the minimum-based product, 223 the signature-rank product; all nonintegral).
- **Hypotheses that matter:** primitive positive integer-numerator cycle; lower bound ℓ on minima.
- **Dependencies:** classical chain equations (Simons–de Weger 2005 — attribution).
- **Paper proof strategy:** CRT on run identities, then rank the minima inside each signature group.
- **Proof check:** chain equations, the single class mod F (exactness of the even run: u_i ≡ (2^b+q)3^{−a} mod 2^{b+1}), the two refined classes (u_{i−1} ≢ q2^{−A} mod 3) and the multiplier product (3^a u − q)/(2^a u − q)·… all re-derived ✓. Experiment counts not re-run.
- **Lean:** none found (`ValleyTrace.odd_chain`/`complete_run` are the q=1 run identities in a different normalisation).
- **Status:** Paper-only.
- **Unlocks / leverage:** low (a prefilter; the text claims no exclusion).

### unlabeled claim near line 989 — Multirun windows and matching refinement (lines 989–997)
- **Statement:** With h complete past and future run pairs around m_i, (K_±,S_±,H_±): m_i ≡ (2^{K_+}−qH_+)3^{−S_+} mod 2^{K_++1} and m_i ≡ (qH_−+j3^{S_−})2^{−K_−} mod 3^{S_−+1}, j=1,2; the classes refine with depth; within a group of p indices with the same current odd-run length only the first p admissible values per index matter, and the transversal-matroid greedy matching gives componentwise-minimal sorted values that maximize the relaxed group product; the bound dominates the identical-signature bound and is monotone in depth.
- **Hypotheses that matter:** relaxation drops successor consistency and cross-group distinctness.
- **Dependencies:** run-signature entry; standard matroid greedy optimality.
- **Paper proof strategy:** window congruences + bipartite matching.
- **Proof check:** the two congruences re-derived ✓ (m_end odd; m_start a 3-unit because every cycle state follows an odd step somewhere and q is prime to 3). The matching/greedy optimality argument was read and is standard but **not independently verified**; experiments (4368 graphs, 420-word sample 109/44/19) not re-run.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** low.

### unlabeled claim near line 999 — A limitation of bounded-depth matching (lines 999–1004)
- **Statement:** For fixed floor ℓ and depth h, the words B^vA^u (A=10, B=110) with u = ⌈v·log(9/8)/log(4/3)⌉ and 1/(2M) < 1−λ < 1/M, λ = (3/4)^u(9/8)^v, have nonintegral primitive rational cycles with minimum y = 1+6(λ−(3/4)^u)/(1−λ) ∈ (M,12M+1) that nevertheless pass the depth-h relaxed test, since n = u−2h+1 interior minima share the class 1 mod J = 6·12^h and log∏(1+1/(3m_j)) ≥ (1/(4J))·log((j_0+n+1)/(j_0+1)) → ∞; uniformly for h ≤ (1−ε)log₁₂log k.
- **Hypotheses that matter:** counterfamily to the *relaxation* only.
- **Dependencies:** previous entry.
- **Paper proof strategy:** explicit fixed point in normalized coordinates and a harmonic-sum lower bound.
- **Proof check:** fixed-point formula re-derived (A: x↦3x/4, B: x↦(9x+1)/8 on x=(n−1)/6) ✓; product lower bound ✓ (log(1+x) ≥ 3x/4 for x ≤ 1/2, m_j ≤ J(j_0+j+1)); non-integrality (3^u ∣ y−1 impossible for large u) ✓. The claim that the interior minima share the class 1 mod 6·12^h was accepted, not re-derived.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none needed.

### unlabeled claim near line 1006 — Single-even-run cycles: cluster product and exclusion of one contracting stretch (lines 1006–1018)
- **Statement:** If every even run of a nontrivial positive integer cycle has length one, minima are n=6x+1, C_a acts by F_a(x) = (3^a x+3^{a−1}−2^{a−1})/2^{a+1}; F_a(x) = r_a x+(r_a−1)p_a with 0<p_a ≤ 1 for a ≥ 2; any expanding stretch is Rx+(R−1)p, R>1, 0<p ≤ 1; valley after an actual A^u satisfies 3^u ∣ y; 2^k/3^s = ∏_{i=1}^b(1+p_i(1−R_i^{−1})/y_i) and 0 < Λ < Σ3^{−u_i}; hence some u_i < log₃(b(2s)^14). For b=1: E·3^u < 3^s, u ≥ 2k−3s > s/6, so 3^{s/6} < (2s)^14 and s<600; the enumeration leaves (s,k) ∈ {(3,5),(5,8),(10,16)} and six minima 19,37,55,73,91,109, all reaching 1. So every such nontrivial cycle has at least two separated contracting stretches.
- **Hypotheses that matter:** single even runs throughout the cycle; Rhin's bound.
- **Dependencies:** **External:** Rhin's bound as stated in Simons–de Weger, Acta Arith. 117 (2005) Lemma 12 (`sdw`): Λ = k·log2 − s·log3 > exp(−13.3(0.46057+log s)) for a nontrivial cycle — used as Λ > (2s)^{−14}. Computation: finite enumeration.
- **Paper proof strategy:** normalized affine maps with shifts in (0,1]; telescoped product; integrality of the valley; transcendence lower bound vs exponential upper bound.
- **Proof check:** F_a and p_a ∈ (1/3,1] re-derived; cluster product ✓; u ≥ 2k−3s (token count) and 2k−3s > s/6 from 3^12 > 2^19 ✓ (verified); exp(−13.3·0.46057) = 0.002186 > 2^{−14} so the bound exceeds (2s)^{−14}·s^{0.7} ✓; 3^100 > 1200^14 ✓. **Enumeration re-run independently:** survivors exactly (3,5),(5,8),(10,16); minima exactly {19,37,55,73,91,109}; all reach 1 ✓. Note: Lemma 12 of SdW itself presupposes a verified minimum (the manuscript says so at line 1036); the precise numbering/wording was not checked against the paper.
- **Lean:** `Valley.pair_step` (`Valley.lean:11`), `pair_chain` (:18), `endpoints` (:31), `raw_floor` (:40), `valley_residue` (:47) — integer identities for A^u (3^u ∣ valley, residues); `ValleyTrace.odd_chain` (`ValleyTrace.lean:16`), `complete_run` (:28), `expansion_bounds` (:38). Not in Lean: cyclic decomposition, cluster product, the transcendence step (external), the enumeration.
- **Status:** Conditional (Rhin/Simons–de Weger Lemma 12).
- **Unlocks / leverage:** a cyclic run-decomposition lemma for periodic `scalarOrbit 1` words (shared with thm:ranked).

### unlabeled claim near line 1020 — Coherent propagation of valley floors (lines 1020–1034)
- **Statement:** In the single-even-run class, with b maximal contracting stretches of lengths u_i (U = Σu_i), valleys y_i = 3^{u_i}q_i, q_i ≡ 5 mod 6: y_min ≥ 5·3^{U/C_b}, C_b = Σ_{h<b}α^h, α = log₃4; 0 < Λ < b/(5·3^{U/C_b}); with U > s/6 and Rhin: s·log3/(6C_b) < 14·log(2s)+log(b/5); hence an effective period bound for each fixed b and b ≥ (log s − log log s − O(1))/log α.
- **Hypotheses that matter:** single even runs; Rhin's bound.
- **Dependencies:** **External:** SdW Lemma 12 (Rhin) as above.
- **Paper proof strategy:** backward propagation y_j ≥ 5·3^u(3/4)^P, giving P_new ≤ αP+t.
- **Proof check:** re-derived ✓ (q_i ≡ 5 mod 6 from output ≡ 2 mod 3 and odd input; recursion; Λ < Σ1/y_i).
- **Lean:** `Valley.propagate` (`Valley.lean:60`), `propagate_next` (:66), `geo` (:82), `arc_bound` (:86), `geo_mono` (:99) — the recursion P_new ≤ αP+t in an abstract ordered field; not the cycle statement.
- **Status:** Conditional (Rhin/SdW Lemma 12).
- **Unlocks / leverage:** as previous entry.

### unlabeled claim near line 1036 — Two clusters excluded (line 1036)
- **Statement:** With two contracting stretches both valleys are ≥ 5(3/2)^U, so Λ < (2/5)(2/3)^{s/6}; Rhin gives s<1800 (5·3^300 > 2·2^300·3600^14); enumeration over 6 ≤ s < 1800, s+4 ≤ k ≤ 2s−2 with L = ⌈5(3/2)^{max(2,2k−3s)}⌉, y_min ≥ L, E·y_min² < N(2y_min+1) leaves (10,16),(17,27),(29,46),(41,65) with intervals [12,18],[17,51],[38,79],[86,173]; all 156 candidate minima 6y+1 reach 1.
- **Hypotheses that matter:** single even runs, exactly two clusters; Rhin's bound.
- **Dependencies:** **External:** SdW Lemma 12 (Rhin). Computation.
- **Paper proof strategy:** as stated.
- **Proof check:** inequality 5·3^300 > 2·2^300·3600^14 verified exactly; **enumeration re-run independently**: the four (s,k) and the four intervals reproduced exactly, 156 distinct seeds, all reach 1 ✓.
- **Lean:** none beyond the Valley identities.
- **Status:** Conditional (Rhin/SdW Lemma 12).
- **Unlocks / leverage:** as above.

### unlabeled claim near line 1038 — At least 72 contracting stretches (single even runs) (line 1038)
- **Statement:** Using s ≥ s_0 = 137,500,000,000 (Hercher Cor. 29 + Barina): if b ≤ 71 then α < 101/80, C_b < 59,000,000, and s/(6C) < 14·log(2s)+log(71/5) fails for s ≥ s_0; hence b ≥ 72 for nontrivial positive cycles with single even runs.
- **Hypotheses that matter:** single even runs; three external inputs.
- **Dependencies:** **External:** `hercher` Cor. 29, `barina`, SdW Lemma 12/Rhin.
- **Paper proof strategy:** numeric comparison at s_0 plus monotonicity.
- **Proof check:** verified (120-digit decimals/exact integers): 4^80 < 3^101; geo(71,101/80) = 58,654,201 < 59·10^6; s_0/(6C) = 388.4 > 385.2 ≥ RHS; first b not excluded is 72 ✓. Minor: the text drops the factor log 3 on the left (s·log3/(6C_b) became s/(6C)), which only weakens the inequality used — harmless.
- **Lean:** none beyond `Valley.geo`, `arc_bound`.
- **Status:** Conditional (Hercher + Barina + Rhin/SdW).
- **Unlocks / leverage:** as above.

### unlabeled claim near line 1040 — Bidirectional bound in the dimer restriction, b ≥ 371 (lines 1040–1057)
- **Statement:** For cycles made of A=10 and B=110 with circuits B^{v_i}A^{u_{i+1}}, b circuits: y_i ≥ 15; Λ = U·log(4/3) − V·log(9/8) = Σlog(1+(1−(8/9)^{v_i})/y_i) < min(b/y_min, V·log(9/8)/15); U/V < 18/41, V > 41s/100; 8^{v_i} ∣ y_i+1, 3^{u_{i+1}} ∣ y_{i+1}; with W_b = Σmin(μ^{i−1},ν^{b+1−i}), μ=log₈9, ν=log₃4: V·log8 ≤ W_b·log(y_min+1); with Rhin: 41s·log8/(100W_b) < 13.3(0.46057+log s)+log(16b/15); for b ≤ 370, W_b < 325,200,000 and the inequality fails at s_0; so b ≥ 371 in the dimer class.
- **Hypotheses that matter:** dimer class; external inputs.
- **Dependencies:** **External:** `hercher` Cor. 29, `barina`, SdW Lemma 12/Rhin. Attribution of the bidirectional height inequalities to an rStation preprint (not checked).
- **Paper proof strategy:** two-sided height envelope from a minimum valley.
- **Proof check:** all re-derived ✓; numerics verified: 9^300 < 8^317, 4^500 < 3^631, W_370 = 325,099,228.6 < 325.2·10^6 (W_371 = 340,068,966.6); at s_0 LHS 360.59 > RHS 353.21 with the true values (manuscript's safe bounds 357.9313 > RHS); first non-excluded b = 371 ✓; U/V < 18/41 via exact power inequality ✓.
- **Lean:** `Valley.endpoints`, `valley_residue`, `geo` (abstract); nothing specific to the dimer theorem.
- **Status:** Conditional (Hercher + Barina + Rhin/SdW).
- **Unlocks / leverage:** as above.

---

## B. Counting low valleys and controlling long contraction windows (lines 1059–1323)

### thm:ranked — N ≥ 165 nodes; dimer b ≥ 706 (lines 1061–1115)
- **Statement:** Split each cyclic block 1^a0^e into C_a = 1^a0 and e−1 extra halvings; a node is a maximal nonempty stretch A^u (A=C_1) or a chunk of ≤ 18 extra halvings; N = b + Σ⌈(e−1)/18⌉. Using verification below X = 2^71 (Barina) and the logarithmic lower bound of Simons–de Weger Lemma 12, every nontrivial positive integer cycle has N ≥ 165; in particular b ≥ 165 for single even runs; in the dimer restriction b ≥ 706.
- **Hypotheses that matter:** two external inputs; "nontrivial positive integer cycle"; raw (unnormalized) states; this bounds the number of nodes, not the usual number of local minima.
- **Dependencies:** **External:** (i) Barina (`barina`): every positive integer below 2^71 converges — used as "every state of a nontrivial cycle is ≥ X = 2^71"; (ii) Simons–de Weger Lemma 12 (`sdw`, Rhin's linear-form bound): Λ = k·log2 − s·log3 > exp(−13.3(0.46057+log s)) — used as Λ > (2s)^{−14}. Internal: the bidirectional dimer chain (line 1040ff.). Computation: the five-row determinant certificate in `experiments/valley_audit.py` with rigorous enclosures of log 2, log 3.
- **Paper proof strategy:** weights (u for a pair node, 44 for a chunk) satisfy y>3^w and y ≥ (3/4)^w z; total weight U > s/6; Λ < 6Σ(y_i−1)^{−1}; reverse propagation bounds an arc of d nodes by T·C*_d; a continued-fraction-type bracket (pt−rq=1) forces s ≥ q+t whenever Λ is below a gap; five bootstrapping rows push s past 10^21, where Rhin's bound contradicts the one-target estimate.
- **Proof check:** every step followed and found sound: node inequalities (4^u(y−1)=3^u(z−1); 3^44 < 2^71; 3^44·2^18 < 4^44); U ≥ #A+2Σ(e−1) ≥ 2k−3s > s/6 (3^12 > 2^19); shift p ∈ [1,5] for raw expanding runs and convexity; eq:nodegap; arc bound with 4^500 < 3^631; superadditivity C*_{m+1}+C*_{n+1} ≤ 1+C*_{m+n+1}; bracket logic (a = kt−rs > 0, c ≤ 0 ⇒ Λ > L). **Certificate independently recomputed** (my own 120-digit decimal logs, exact integers): all five rows have determinant 1, r·log2−t·log3 < 0, upper gap > current cap; "required s" values 0; 349728858803098342; 4522560390080751261; 23056843888695009243; 60073398812483088749 and new bounds 397560349370386783; 4640282259296926456; 27444133206411171953; 77692117359936589403; 7941964418702608664581 reproduced digit for digit; final step 10^21/(6C*_164) = 1165.2 > 708 > 694.25 ≥ 14·log(2·10^21)+log 1968 ✓. Dimer part: 6·705/(X−1) is below the first gap while 6·706/(X−1) is not (706 is exactly the threshold); W_705 = 9.90·10^14 < 2·10^15; c·s = 163.0 > 71·log3 = 78.0; (16·705/15)·3^{−71} < 6·164/(3^70−1) ✓. I did not check Lemma 12's wording against the SdW paper (it presupposes a verified minimum via their Lemma 8).
- **Lean:** arithmetic lemmas only, in namespace `ColoredCarry.Valley` (`lean/ColoredCarry/Valley.lean`): `pair_step` (:11), `pair_chain` (:18), `endpoints` (:31), `raw_floor` (:40), `valley_residue` (:47), `propagate` (:60), `propagate_next` (:66), `extra_halvings` (:75), `geo` (:82), `arc_bound` (:86), `geo_mono` (:99), `merge_arcs` (:110), `many_arcs` (:121), `bracket` (:137). `bracket` is the determinant-gap lemma over an abstract ordered field with abstract "log" values; it is never instantiated with actual enclosures of log 2, log 3 or with the five rows. Not in Lean: cyclic parsing into nodes, U > s/6, eq:nodegap, the certificate rows, the final contradiction, and (necessarily) the two external hypotheses.
- **Status:** Conditional (Barina 2^71; Simons–de Weger Lemma 12/Rhin).
- **Unlocks / leverage:** (1) cyclic token/node decomposition of a periodic `scalarOrbit 1` word with the count U ≥ 2k−3s > s/6; (2) instantiating `Valley.bracket` at the five rows using rational enclosures of log 2, log 3 (pure `norm_num`-style arithmetic once phrased with integer power inequalities 2^p vs 3^q). Together they would reduce thm:ranked to exactly its two external hypotheses.

### lem:window — Window lemma (Evertse) (lines 1117–1147)
- **Statement:** Fix d ≥ 1, ε > 0. On an arc from a node input x to a node output y comprising at most d nodes and the intervening expansions, if every state exceeds 1+4d·2^18, then the sum of node weights is at most (1+ε)·log₃y + O_{d,ε}(1).
- **Hypotheses that matter:** d fixed; all states large; the constant is **ineffective**.
- **Dependencies:** **External:** Evertse, "On sums of S-units and linear recurrences" (1984) Theorem 2, (13)–(14) (`evertse`), over ℚ with S = {∞,2,3}, distinguished set {2}, dimension ≤ 2d+1: a lower bound c_{d,η}H^{−η} for (∏rough(X_i))·|ΣX_i|₂/max|X_i|₂ when no subsum vanishes.
- **Paper proof strategy:** write the arc as D(y−1) = X_0+ΣX_i with X_0 = 3^{u+S}(x−1) and carry terms of strictly increasing dyadic order; no vanishing subsums; Evertse bounds the 2-adic cancellation; convert to (1−7η)u ≤ (1+20η)log₃y + O(1).
- **Proof check:** all elementary estimates re-derived ✓: carry of an expanding run 2·3^a−3·2^a ≡ 2 mod 4 and composition P′c+Qc′ keep dyadic order one; v₂(c_i) < v₂(Q_i) gives strictly increasing orders; Σ|X_i|/X_0 ≤ 2d(6+2^18−1)/(m−1) < 1 under the size hypothesis; rough-part product ≤ (x−1)6^d3^S2^h/D after cancelling |x−1|₂; (9/8)^19 > 9 ⇒ 3^S ≤ R^19; H ≤ 2^{360d}y^{20}3^{7u}. The exact form of Evertse's (13)–(14) (in particular that it applies to non-S-unit integer summands through their rough parts, and the role of the distinguished subset) was **not** checked against the source.
- **Lean:** none for the lemma. Related integer identities: `ValleyTrace.carry_compose` (`ValleyTrace.lean:57`), `trace_eq` (:82), `separated_sum` (:99), `expansion_bounds` (:38).
- **Status:** Conditional (Evertse 1984 Thm 2; ineffective).
- **Unlocks / leverage:** the "no vanishing subsum / strictly increasing dyadic order" bookkeeping is elementary and formalizable; the Evertse input must remain an explicit hypothesis.

### unlabeled theorem near line 1149 — N/log s → ∞ (lines 1149–1158)
- **Statement:** Along any sequence of nontrivial primitive positive cycles with s → ∞, N/log s → ∞.
- **Hypotheses that matter:** asymptotic and ineffective; vacuous if there are finitely many (or no) nontrivial cycles.
- **Dependencies:** lem:window (Evertse); eq:nodegap, which uses Λ > (2s)^{−14} (**External:** SdW Lemma 12/Rhin); N ≤ k < 2s.
- **Paper proof strategy:** group nodes backwards from the least output in blocks of d; lem:window with ε=1 gives weight recursion with coefficient ≤ λ^d; so U ≪ λ^N(1+log y_min), y_min < 1+6N(2s)^14, U > s/6.
- **Proof check:** followed ✓ ((1+2log₃(4/3)) ≤ λ^d for large d; finitely many cycles meet the excluded finite box, by determinism). Note the dependence on Rhin's bound through eq:nodegap, which the theorem statement does not mention.
- **Lean:** none found.
- **Status:** Conditional (Evertse; Rhin/SdW).
- **Unlocks / leverage:** none elementary.

### unlabeled corollary near line 1160 — Node count on nonrepeating trajectories (lines 1160–1168)
- **Statement:** On a nonrepeating positive trajectory with state n_k after k steps and N_k nodes in the prefix (ignoring leading even steps and final unfinished ones, counting partial final chunks and pair stretches): along any subsequence with log n_k = o(k), N_k/log(k/(1+log n_k)) → ∞. Such subsequences exist "at critical lower frequency by uniform distortion".
- **Hypotheses that matter:** nonrepeating; subsequence with subexponential height; ineffective.
- **Dependencies:** lem:window (Evertse); "uniform distortion" (earlier section, outside this range) for existence of subsequences.
- **Paper proof strategy:** same reverse grouping from the last node, giving 2k−3s_k ≪ λ^{N_k}(1+log n_k), and s_k/k ≤ log₃2+o(1) < 2/3.
- **Proof check:** followed; plausible and consistent, but the bookkeeping for "trailing/unfinished expansions contribute nonpositively to 2k−3s_k" and for the discarded initial segment (constants depending on n_0) was only checked at the level of the sketch.
- **Lean:** none found.
- **Status:** Conditional (Evertse).
- **Unlocks / leverage:** none elementary.

### unlabeled claim near line 1170 — An obstruction on the divergent side (lines 1170–1173)
- **Statement:** For the infinite word built in stages m = 1,2,… (fillers C_2/C_3 until appending A^mC_2A^m first gives cumulative slope M_k ≥ 3^{3m/2} at stage end), no positive integer realizes the word; this excludes a family of critical codes (frequency → log₃2, all positive inverse powers of M_k summable).
- **Hypotheses that matter:** the specific constructed words only; "There is no proof that all escaping orbits must contain such windows."
- **Dependencies:** lem:window with ε=1/4 on the two final nodes (Evertse); the identity n_k/M_k = n_0+Σ_{odd i<k}1/(2M_{i+1}).
- **Paper proof strategy:** bounded n_k/M_k gives log₃n_k ≤ 3m/2+O(1) at stage end while the two nodes have weight 2m ≤ (5/4)(3m/2)+O(1) = 15m/8+O(1), impossible.
- **Proof check:** followed ✓ (terminal slope in [3^{3m/2}, 2·3^{3m/2}) because one filler multiplies by ≤ 27/16 < 2; identity for n_k/M_k ✓; 2m > 15m/8).
- **Lean:** none found.
- **Status:** Conditional (Evertse).
- **Unlocks / leverage:** none elementary.

### unlabeled claim near line 1175 — Joint bound with sparse higher odd runs (lines 1175–1192)
- **Statement:** For single even runs with b maximal A-stretches, V tokens B=C_2, and d individual tokens C_a (a ≥ 3) of total odd length Q: with H(x) = log(6(x+1)), μ=log₈9, ν=log₃4, η=log₂3, w_i = min(μ^{i−1},ν^{b+1−i}), W_b = Σw_i, M_b = max w_i, G_d = μ(μη)^d: s < K(b,d)·H_*, K(b,d) = G_d(5W_b/4 + 23dM_b/4). If b ≤ 705 and K(b,d) < 4·10^15 the determinant brackets and Rhin's bound give a contradiction. Table: for at most d = 0,1,2,5,10,20,40 higher tokens, b ≥ 706, 706, 699, 656, 588, 459, 210.
- **Hypotheses that matter:** single even runs; at most d higher tokens; external inputs of thm:ranked.
- **Dependencies:** thm:ranked's certificate rows (first and last); **External:** Barina, SdW Lemma 12/Rhin.
- **Paper proof strategy:** local height clocks (8^v ∣ x+1; 2^a ∣ 6x+2; 3^u ∣ y) propagated forward/backward from a minimum valley; cluster product gives U < V/2+2Q.
- **Proof check:** local clocks, the bound s < 5V/2+3Q, and the formula for K re-derived ✓ (V·log8 ≤ G_d(W_b+dM_b)H_*, Q·log2 ≤ G_d·d·M_b·H_*, log8 > 2, log2 > 2/3 ⇒ (5/2)/2 = 5/4 and 5/4+3·3/2 = 23/4). **Table reproduced exactly** with my own script using the stated rational bases 317/300, 631/500, 8/5: 706, 706, 699, 656, 588, 459, 210 ✓. The chain "H_* > s/C > 80·log3 ⇒ Λ < 12b·e^{−H_*} < 6·164/(3^70−1)" checked numerically.
- **Lean:** none specific (Valley arithmetic lemmas as in thm:ranked). The manuscript claims no Lean verification here.
- **Status:** Conditional (Barina; Rhin/SdW).
- **Unlocks / leverage:** as thm:ranked.

### unlabeled claim near line 1194 — Charging repeated higher-label blocks (lines 1194–1214)
- **Statement:** For a ≥ 3, N=3^a, D=2^{a+1}, L=N−D, c=3^{a−1}−2^{a−1}: a legal normalized segment C_a^t from x to z satisfies D^t(Lz+c) = N^t(Lx+c), D^t ∣ Lx+c, (t−η)a·log2 ≤ H(x); local constants (q,h) = (15/7,16/7) for arbitrary multiplicity, (5/4,7/4) when every multiplicity ≥ 8, (1,8/5) for singletons; with d = number of maximal same-label higher blocks: s < K·H_*, K = G(5W_b/4+(5/4+9q/2)dM_b), G = μ(μh)^d. Table (d = 1,2,5,10,15,20): arbitrary multiplicity 704, 678, 608, 498, 391, 286; t ≥ 8: 706, 694, 644, 566, 489, 415. Counterexamples: the naive singleton clock fails for a legal C_6² at x=245, and the singleton height factor 8/5 fails for C_14² at x=849237.
- **Hypotheses that matter:** single even runs; bounded number of blocks; external inputs.
- **Dependencies:** previous entry; thm:ranked certificate; **External:** Barina, Rhin/SdW. Prior-art attribution to an rStation paper (not checked).
- **Paper proof strategy:** affine fixed-point form of C_a gives the divisibility D^t ∣ Lx+c.
- **Proof check:** identity and Lx+c ≤ 3^a(x+1) ✓; t/(t−η) ≤ 15/7 for t ≥ 3 and ≤ 5/4 for t ≥ 8 with η < 8/5 ✓; h values ✓. **Both tables reproduced exactly** (my script). **Both counterexamples verified**: C_6² at x=245 is legal and Q_0·log2 = 8.318 > H(x) = 7.297; C_14² at x=849237 is legal with H(z)/H(x) = 1.645 > 8/5 ✓.
- **Lean:** none found.
- **Status:** Conditional (Barina; Rhin/SdW).
- **Unlocks / leverage:** as thm:ranked.

### unlabeled claim near line 1216 — Repeated heterogeneous motifs and position-sensitive bounds (lines 1216–1245)
- **Statement:** For a motif M of expanding complete runs with map (Nx+c)/D, N=3^S, D=2^k, L=N−D>0, 0<c ≤ L: a legal integral M^t gives D^t(Lz+c) = N^t(Lx+c), D^t ∣ Lx+c, 2^{tk} ≤ 3^S(x+1); (q,h) = (5,4) for t ≥ 2, (15/7,16/7) for t ≥ 3, (5/4,7/4) for t ≥ 8. Position-sensitive weights f(i,p) = min(μ^{i−1+p}h^p, ν^{b+1−i}), g(i,p) = min(μ^{i+p}h^p, ν^{b+1−i}); s < K_pos·H_* where K_pos is the maximum weight of a monotone lattice path with node weights 5f/4 and horizontal-edge weights 9qg/2. Table (d = 1,2,5,10,15,20): t ≥ 2: 706, 680, 601, 470, 340, 209; t ≥ 3: 706, 700, 652, 572, 492, 412; t ≥ 8: 706, 706, 676, 620, 565, 509.
- **Hypotheses that matter:** single even runs; at most d exceptional blocks each repeated ≥ t times; external inputs.
- **Dependencies:** previous two entries; thm:ranked certificate; **External:** Barina, Rhin/SdW.
- **Paper proof strategy:** same local clock for motifs; a dynamic program over (stretch index, number of earlier exceptional blocks).
- **Proof check:** local constants re-derived ✓ (2^{tk} ≤ 3^S(x+1) and k>S give (t−η)S·log2 ≤ H(x); t/(t−η) ≤ 5 at t=2 using η<8/5; h = 1+(η−1)q with η−1 < 3/5). **All three table rows reproduced exactly** with my own exact DP (60-digit decimals; margins ≥ 0.1% from the 4·10^15 threshold). The comparison of the DP with exhaustive allocation (120 small grids) was not re-run.
- **Lean:** none found.
- **Status:** Conditional (Barina; Rhin/SdW).
- **Unlocks / leverage:** as thm:ranked.

### unlabeled claim near line 1247 — Reduced-shift endpoint clocks and mean-label bounds (lines 1247–1275)
- **Statement:** For an expanding motif with reduced effective shift m/q (1/3 < m/q ≤ 1, q<N, gcd(q,6)=1) and t ≥ 1 repetitions between positive integers x, z: qx+m = D^t w, qz+m = N^t w, w ∈ ℤ_{>0}; so H(x) ≥ tk·log2 − log q + log 6 and H(z) ≥ Q·log3 − log q + log 6. For M = B^vC_3: N−D−c = 6·8^v and gcd(c,N−D)=1. Marked minima of the associated negative rational cycle are −m_i/q with m_i = q−6j_i, 0 ≤ j_i < q/9, gcd(j_i,q)=1, labels a_i = 2+v₂(q−9j_i); r ≤ J = ⌈q/9⌉. Census through q=10000: 18 cycles, 11 heterogeneous, 3 heterogeneous with q<D. Terminal clocks q_b = 24/19 (t ≥ 2), 18/19 (t ≥ 3), 96/133 (t ≥ 8). With mean label S/r ≤ M and t ≥ 2: q_f = 2/(2/5+2/M), h = 1+(3/5−1/M)q_f. Table (d = 5,10,20,30,40): M=3: 690, 648, 565, 481, 398; M=4: 675, 617, 503, 389, 274; M=6: 656, 580, 429, 277, 165.
- **Hypotheses that matter:** single even runs; bounded number of exceptional motifs; external inputs for the table.
- **Dependencies:** previous entries; Lagarias 1990 (rational cycles correspondence, attribution); thm:ranked certificate; **External:** Barina, Rhin/SdW.
- **Paper proof strategy:** shifted coordinates qx+m make the motif homogeneous (×N/D), so coprimality forces D^t ∣ qx+m and N^t ∣ qz+m.
- **Proof check:** shifted equations and both height bounds re-derived ✓; q_b values from 3^12 > 2^19 ✓; q_f, h ✓. **Census reproduced independently**: 18 cycles (homogeneous at q = 1, 11, 49, 179, 601, 1931, 6049; heterogeneous at 115, 473, 1163, 1675×2, 4513×2, 5537×2, 8497, 8533), 11 heterogeneous, 3 with q<D ✓. **Mean-label table reproduced exactly**, including that the raw value at (d=40, M=6) is 142 and is displayed as 165 after applying the general bound, as the text explains. The B^vC_3 identity was not re-derived.
- **Lean:** none found.
- **Status:** Conditional (Barina; Rhin/SdW) for the table; the local identities are elementary paper arguments.
- **Unlocks / leverage:** as thm:ranked.

### unlabeled claim near line 1277 — Simultaneous clock at a fixed-dictionary interface (lines 1277–1289)
- **Statement:** For a fixed finite dictionary of expanding motifs and A, at an integral interface y>0 between t copies of I and u copies of J, with U = N_I^t ∣ q_Iy+m_I and V = D_J^u ∣ q_Jy+m_J: for every ε>0, log U + log V ≤ (1+ε)·log y + C(dictionary, ε). The exponent 1 is optimal for local integral segments.
- **Hypotheses that matter:** finite dictionary essential; **ineffective** constant.
- **Dependencies:** **External:** two-dimensional p-adic Subspace Theorem as stated in Evertse, *Notes on Diophantine Approximation* (6 Dec 2007), Theorem 11.1.2 — applied to (y,1) with forms (Y,Z)/(q_IY+m_IZ, Z)/(q_JY+m_JZ, Z) at ∞/3/2: solutions of ∏ < H^{−ε} lie on finitely many lines.
- **Paper proof strategy:** product of the forms is ≤ y/(UV); if UV ≥ y^{1+ε} only finitely many y occur.
- **Proof check:** followed ✓ (independence of each pair of forms; each exceptional line meets Z=1 once; finitely many exceptional y give a finite maximum for C). Optimality via CRT: one class mod UV ✓. The exact hypotheses/normalisation of Theorem 11.1.2 were not checked against the notes. Reported experiment (20,736 segments, 56 exceptions to (UV)^4 ≤ y^5) not re-run.
- **Lean:** none found.
- **Status:** Conditional (p-adic Subspace Theorem; ineffective).
- **Unlocks / leverage:** none elementary.

### unlabeled claim near line 1291 — Effective pooled anchor packing (lines 1291–1306)
- **Statement:** For two fixed anchor forms and distinct endpoints in a half-open interval of length L: min(U_y,U_z)·min(V_y,V_z) ∣ |y−z|; points with P_y = U_yV_y > L form a strict antichain and ∏_{i≤h}U_iV_i ≤ U_*V_*L^{h−1}; hence ∏_y max(1,P_y/L) ≤ max(1,U_*V_*/L) and ∏_yP_y ≤ L^{r−1}U_*V_*. For maximal dimer valleys or peaks in H ≤ y < 2H at most three endpoints per orientation violate P_y^4 ≤ y^5; with reflection, at most four typed violations per dyadic shell (five impossible for H ≥ 2^40; H = 2^j, j<40 by an exact CRT enumeration finding ≤ 1 per shell). For a primitive dimer cycle: s·log3+k·log2 ≤ (b−1)·log(L_yL_z)+log(M_y(M_y+1)M_z(M_z+1)/25).
- **Hypotheses that matter:** fixed pair of anchor forms (dimer dictionary for the explicit counts).
- **Dependencies:** none external; a finite CRT enumeration for small shells.
- **Paper proof strategy:** pigeonhole on the common modulus of consecutive antichain members.
- **Proof check:** re-derived ✓: divisibility (q_I, q_J prime to 3, 2 resp.); antichain; telescoped product U_hV_1∏U_iV_{i+1}; the r-endpoint product (also when no point exceeds L); "at most three": each violation contributes > (1/4)log H to an excess bounded by log(4H/5); five reflected violations ⇒ H^{25/4} < 4^5H^6 ⇒ H < 2^40 ✓; cycle sum of anchor charges = s·log3+k·log2 ✓. The j<40 enumeration and the reported experiments were not re-run.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** fully elementary; a self-contained Finset lemma ("pairwise common-modulus divisibility ⇒ product bound") would formalize the core.

### unlabeled claim near line 1309 — Projective packing for varying motif shifts (lines 1309–1323)
- **Statement:** For single-even expanding motifs the reduced shift m/q has 1/3 < m/q ≤ 1 and gcd(mq,6)=1; with r = qy/m at valleys and r = −qy/m−1 at peaks, r = a/b in lowest terms, the anchors become U ∣ a, V ∣ a+b; for distinct coordinates in an interval of length < R with b_i ≤ B and P_i > RB²: ∏_{i≤h}P_i/b_i² ≤ R^{h−1}(U_h/b_h)(V_1/b_1); in a shell H ≤ y < 2H with q ≤ Q and H^ε > 14Q²: h·log(H^ε/(14Q²)) < log(7H/2); for Q ≤ H^δ, δ<ε/2, limsup of the count ≤ 1/(ε−2δ); number of distinct typed endpoints per class ≤ ⌊Q/b⌋τ(|a|) (or τ(|a+b|)), giving O(H^{δ+η}) exceptional typed endpoints per shell. Example: valleys 495 (for B) and 225 (for C_3) share r = 495.
- **Hypotheses that matter:** small reduced shift denominators (q ≤ Q ≤ H^δ) — conditional on that, as the text says.
- **Dependencies:** previous entry; divisor bound τ(n) = O_η(n^η) (classical).
- **Paper proof strategy:** replace differences by 2×2 determinants a_ib_j−a_jb_i.
- **Proof check:** determinant divisibility and size bound ✓; chain product ✓; example verified (shift of B is 1/1, of C_3 is 5/11; 11·225/5 = 495; both valleys divisible by 9) ✓. The shell constants (R = 14H, 7H) and the endpoint-multiplicity count were read but not re-derived line by line.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** low.

---

## C. Averaging residues and excluding individual visits (lines 1325–1373)

### unlabeled claim near line 1328 — Deterministic exclusion (line 1328)
- **Statement:** If T^k(u) = T^k(v) = z for u ≠ v and z never returns to itself, then no single orbit visits both u and v. Examples: visiting 5 excludes 16 and its whole inverse tree (T(5)=T(16)=8, 8 never returns); the orbit of 4 visits both 4 and 1 (common image 2 is periodic); starts 1 and 2 never meet at equal times.
- **Hypotheses that matter:** z non-periodic; any map T.
- **Dependencies:** none.
- **Paper proof strategy:** shifting both visit times by k would repeat z.
- **Proof check:** correct; examples trivially verified.
- **Lean:** `ColoredCarry.Residue.incompatible` (`lean/ColoredCarry/ResidueOperator.lean:274`): for any `T : α → α`, `T^[k] u = z`, `T^[k] v = z`, `u ≠ v`, `∀ n > 0, T^[n] z ≠ z`, and `T^[i] x = u`, `T^[j] x = v` ⇒ `False`. Exactly the general statement. (The numerical instances 5/16/8 are not Lean theorems.)
- **Status:** Verified (statement match by reading source).
- **Unlocks / leverage:** none needed.

### unlabeled claim near line 1330 — |𝒪∩S| ≤ k + |T^k(S)|; numerics 19 / 293 / 224 (lines 1330–1335)
- **Statement:** For any finite S and any single orbit 𝒪: |𝒪∩S| ≤ k + rank(L^k|span S) = k + |T^k(S)|. For S = [1,10^6]∩ℤ and k=274: rank 19, bound 293; direct computation gives the sharp maximum 224 distinct visits, attained from 869889; a finite verification on S suffices for arbitrarily large starts.
- **Hypotheses that matter:** counts distinct visits of one orbit, with re-entry after excursions counted.
- **Dependencies:** none; computation (`visit_exclusions.py`, `check_visit_box.cpp`).
- **Paper proof strategy:** take the segment before the first repeat, drop its last k states, shift by k; images are distinct elements of T^k(S).
- **Proof check:** argument correct. **Numerics reproduced independently:** |T^274([1,10^6])| = 19 ✓ (so bound 293); maximum number of distinct box visits over all starts in the box is 224, attained uniquely at 869889 ✓ (my own first-return computation; every start ≤ 10^6 reaches 1 so the count is finite).
- **Lean:** `segment_shift` (`Precision.lean:28`): for an injective segment of `scalarOrbit q x` of length n, a `ShiftBound` statement (:13) providing for each k the sub-segment of length n−k whose k-shift stays in the orbit segment — the combinatorial core; the inequality |𝒪∩S| ≤ k+|T^k(S)| for an arbitrary finite S is not stated, and the numbers are not Lean results.
- **Status:** Partial.
- **Unlocks / leverage:** a 10-line Finset wrapper: injective segment ∩ S, minus last k, injects into image of S under T^k.

### unlabeled theorem near line 1344 — Exact averaged identity (lines 1337–1359)
- **Statement:** For M = 3^m, D_m = 2·3^{m−1}, h = 2^{−1} mod M, P f(x) = ½(f(hx)+f(h(3x+1))) (scalar) or the four-branch colored average for x = ua+vb with corrections c ∈ {u, v, −u−v}, and A = BP (B = 2 or 4): if all corrections are units mod 3 then (A^{D_m}f)(x) − (A^{D_m}f)(y) = f(x) − f(y) for f on ℤ/M; moreover, fixing any nonempty ordered list of nonzero branch labels and summing over their placements among the D_m positions gives an endpoint distribution independent of the initial residue.
- **Hypotheses that matter:** all corrections units mod 3; f a function of the residue mod 3^m; block length exactly D_m.
- **Dependencies:** Lemma `lem:cert` + CRT for the interpretation as an average over lifts (outside this range); order of 2 mod 3^m.
- **Paper proof strategy:** induction on m: R = A^d − U^d maps to the lower level, three blocks average over the lifts of x mod 3^{m−1}; noncommuting formal variables record the ordered list.
- **Proof check:** induction followed ✓ (ord(h) = D_m; every term of R has a factor 3 hence lowers the level; h^d = 1+Nq, 3∤q). **Numerically confirmed** (exact integer path counts): scalar identity for m = 1,2,3 and all pairs x,y; colored identity at m=2 holds exactly for u ≡ v ≢ 0 mod 3 among primitive (u,v) mod 3, and at m=3 holds for (1,4), fails for (1,2). The ordered-list refinement was checked only through the proof text, not numerically.
- **Lean:** `ColoredCarry.Residue.exact_contrast` (`ResidueOperator.lean:249`): for `m : ℕ`, integer weight `t`, `f` of `Level (modulus m)` (modulus m = 3^(m+1)), all integers x, y: `total (half m) t (block m) f x − total (half m) t (block m) f y = f x − f y`, with `block m = 2·3^m` (:21) and `total` (:222) the t-weighted endpoint sum over all 0/1 words (weight t per odd step). This is the **scalar** identity (indices shifted by one), with a commuting integer weight; `block_return` (:192) is the inductive core. Not in Lean: the colored four-branch operator, the ordered-list (noncommutative) refinement, the CRT/averaging interpretation.
- **Status:** Partial.
- **Unlocks / leverage:** generalize `steps`/`total` to a finite list of unit corrections (the proof of `block_return` only uses that each nonzero branch has multiplier 3 and unit correction); coefficient extraction in t gives the fixed-count statement.

### unlabeled claim near line 1361 — Stationary law; modulus-9 law (line 1361)
- **Statement:** P^{D_m}(x,·) = B^{−D_m}δ_x + (1−B^{−D_m})π_m for a common stationary law π_m (exact contraction of differences by B^{−D_m}); at modulus 9 the scalar law is (0,8,16,0,11,4,0,2,22)/63, as in Tao's Syracuse offset computation; 27 and 423 agree mod 9 but reach the incompatible sites 5 and 16.
- **Hypotheses that matter:** as in the theorem.
- **Dependencies:** the averaged identity; `tao` Section 1.4 (comparison only).
- **Paper proof strategy:** rewrite the identity as a statement about rows of P^{D_m}.
- **Proof check:** derivation ✓. **Verified numerically:** the mod-9 stationary law equals (0,8,16,0,11,4,0,2,22)/63 exactly; 27 visits 5 and not 16, 423 visits 16 and not 5 ✓ (27 ≡ 423 ≡ 0 mod 9).
- **Lean:** none found for π_m or the mod-9 law (only `exact_contrast`).
- **Status:** Paper-only.
- **Unlocks / leverage:** corollary of the previous entry once phrased with row measures.

### unlabeled claim near line 1363 — Which projections work (lines 1363–1364)
- **Statement:** For m ≥ 2 and (u,v) primitive mod 3 the identity holds exactly when u ≡ v ≢ 0 mod 3; otherwise one correction is divisible by 3 and the test function f_2 (f_j = 3·1_{3^j∣x} − 1_{3^{j−1}∣x}) refutes the identity, a single exceptional correction contributing D_m f_1(x) (9 ∣ c) or −D_m f_1(x)/2 (otherwise).
- **Hypotheses that matter:** m ≥ 2.
- **Dependencies:** the averaged identity.
- **Paper proof strategy:** explicit test function.
- **Proof check:** the dichotomy is correct arithmetic (u, v, −u−v all units mod 3 ⇔ u ≡ v ≢ 0). **Numerically confirmed** at m=2 (all primitive classes) and spot-checked at m=3; at m=1 the identity also holds for (1,2) and (1,0), consistent with the "m ≥ 2" qualifier. The exact contributions D_m f_1 and −D_m f_1/2 were not recomputed.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** low.

### unlabeled claim near line 1366 — Total-variation rate of the full colored operator (line 1366)
- **Statement:** For the full colored operator on residues mod 3^m, the maximum total-variation distance between rows after k steps is Θ_m((1+k)^{m−1}4^{−k}); upper bound 4^{−k}Σ_{s<m}C(k,s)3^s by coupling with identical labels; matching lower bound via J = A^D − I and the functions f_j.
- **Hypotheses that matter:** fixed m; constants depend on m.
- **Dependencies:** previous entries.
- **Paper proof strategy:** coupling for the upper bound; leading-term computation of (I+J)^r f_m for the lower bound; monotonicity of maximal row distance.
- **Proof check:** upper bound argument is clear (rows agree unless fewer than m nonzero labels occurred). Lower-bound sketch read, not re-derived. **Sanity numerics** (exact counts on (ℤ/3^m)²): m=2, k ≤ 24: max TV/((1+k)4^{−k}) rises from 2.0 to 2.92 and stays ≤ the coupling bound; m=3, k ≤ 10: ratio to (1+k)²4^{−k} between 1.0 and 2.9, ≤ coupling bound. Consistent with Θ; not a proof.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** low.

### unlabeled claim near line 1368 — A limitation of fixed congruences (lines 1368–1371)
- **Statement:** After one nonzero step a+b is a unit mod 3 and remains so (on the scalar axis: no multiple of 3 after the initial halvings). Conversely, for any fixed starting congruence mod 2^a3^mq (gcd(q,6)=1), every target class that is a 3-unit (when m>0) is attained at every sufficiently late prescribed time by some lift of the starting class.
- **Hypotheses that matter:** the lift may depend on target and time; "sufficiently late".
- **Dependencies:** parity coding + CRT; semigroup generated by x/2 and (3x+c)/2 mod q.
- **Paper proof strategy:** build a suffix backwards mod 3^m (m nonzero steps), realize any class mod q by translations (EO_c)(O_cE)^{−1} and waiting at the self-loop −c, prescribe dyadic prefixes.
- **Proof check:** forward exclusion correct. Converse: construction read and plausible; details (uniform "sufficiently late" threshold, compatibility of the three CRT components) not re-derived. **Sanity test (scalar case):** for moduli 30, 42, 60, 90 and every start class, all 3-unit target classes are attained by some lift at every tested time from t = 6–12 up to 12. Consistent; not a proof.
- **Lean:** `ColoredCarry.Residue.no_three_after_odd` (`ResidueOperator.lean:261`): for odd x and every k, ¬ 3 ∣ `scalarOrbit 1 x (k+1)` — the scalar forward exclusion exactly. The colored statement and the converse support claim are not in Lean (the manuscript's line 1373 says exactly this).
- **Status:** Partial.
- **Unlocks / leverage:** colored version of `no_three_after_odd` is a two-line induction on `step`.

---

## D. Common sets of possible targets at bounded height (lines 1375–1499)

### unlabeled claim near line 1377 — Characterization of D_H(k) (lines 1377–1381)
- **Statement:** With S_H = {1..H}, P_H the first-return (partial) map, R_H(k) = T^k(S_H), D_H(k) = P_H^k(S_H): the D_H(k) are nested and D_H(k) is exactly the set of targets in the box reached with at least k earlier box visits by some positive orbit (even one starting above H).
- **Hypotheses that matter:** partial map (no return ⇒ undefined).
- **Dependencies:** none.
- **Paper proof strategy:** the last k earlier visits provide a witness.
- **Proof check:** correct.
- **Lean:** `History` (`VisitPacking.lean:14`) packages a visit history (strictly increasing ordinary times of consecutive box visits); `History.next_eq` (:70), `History.endpoint_eq` (:79) are the return-synchronization facts. The set-level characterization of D_H(k) is not stated.
- **Status:** Paper-only (trivial; supporting structure exists).
- **Unlocks / leverage:** low.

### thm:common — Common target sets (lines 1383–1429)
- **Statement:** With J = ⌈log₂H⌉ ≥ 2, L = ⌈log_{5/4}(J+1)⌉, ρ = log₃2, α = H₂(ρ), B_J = 2^{αJ}J^{−3/2}: uniformly, |R_H(k)| ≪ B_J for k ≥ JL and |D_H(k)| ≪ B_J for k ≥ 2JL.
- **Hypotheses that matter:** absolute implied constants (unspecified); positive box; the two clocks (ordinary steps vs visits).
- **Dependencies:** parity coding (one representative per word in [1,2^i]); the constant-boundary ballot estimate "in the proof of eq:bridge" (earlier section, outside this range); optional stopping / Wald identities for Bernoulli(ρ) walks.
- **Paper proof strategy:** witness histories with distinct states per row; packing recursion eq:packrec charging drops below 2^{i−b_t} to lower levels; word count A(i,d) ≪ B_J2^{−d/2} via the curved-barrier estimate eq:curve on the first and last thirds; coefficients sum to < 1; unfold in at most L descents.
- **Proof check:** followed completely; no flaw found. Verified: 2^tx_t ≤ 3^{s_t}(x_0+2^t) ⇒ Z_t > −ρ(b_t+1); the stopping-time proof of eq:curve (E log(1+τ) ≪ 1+b, E|Y_τ| ≪ 1+b, EY_τ² = ρ(1−ρ)Eτ); 1 < ρ/(1−ρ) = 1.709 < 2; α = 0.94996 > 3/4; deficit growth d′+1 ≥ (5/4)(d+1) from b_t ≥ 1+⌈d/4⌉; coefficient sum 2^{−1/2}+¼Σ_{u≥1}(1+u)^{−2} = 0.707+0.161 < 1; visit-clock leaf count (each label contributes ≥ (K+1)/2 occurrences at row K−JL). The estimate is only as rigorous as the imported constant-boundary bound from eq:bridge, which I did not audit (outside range). Constants are not made explicit.
- **Lean:** structural lemmas only (`lean/ColoredCarry/VisitPacking.lean`): `History.shift` (:39), `History.first` (:52), `row_injective` (:87: distinct endpoints ⇒ distinct states in every row), `shift_packing` (:94: the shifted counting injection for the visit clock, #src ≤ #dst), `prefix_unique` (:120: two integers in (0,2^k] with the same first k parities are equal), `high_prefix` (:134), `scalar_lower` (:153), `capped_prefix` (:170) (integer barrier inequalities). Not in Lean: eq:packrec as a recursion, eq:curve, A(i,d), the unfolding, the theorem. The manuscript's line 1446 ("checks the return synchronization, shifted counting injection, dyadic uniqueness and integer barrier inequalities. The asymptotic deductions are paper proofs") is accurate.
- **Status:** Partial.
- **Unlocks / leverage:** (1) state eq:packrec as a Lean inequality from `shift_packing` + `prefix_unique` + `capped_prefix` (purely combinatorial, no probability); (2) the ballot/curved-barrier count A(i,d) is the hard analytic part and would need a separate finite-combinatorics formulation.

### cor:peak — Peak of a segment of distinct states (lines 1431–1441)
- **Statement:** For an absolute c>0, every sufficiently long segment of n distinct positive states has maximum H ≫ n^{1/α}·exp(c(log n)^{1/3}).
- **Hypotheses that matter:** positive integer states of one orbit, distinct; asymptotic.
- **Dependencies:** the proof machinery of thm:common (ordinary-clock estimate on U_{J−D}); random-walk exit estimate.
- **Paper proof strategy:** endpoints with histories inside the box either dip below 2^{J−D} (cost O(J·B_J2^{−D/2})) or keep −D−1 < Z_t < D for J steps (probability ≤ 2^{−⌊J/ℓ⌋}), with D = ⌊J^{1/3}/16⌋.
- **Proof check:** followed ✓: mean stopped time ≤ (2D+3)²/(ρ(1−ρ)) = 4.29(2D+3)² ≤ 20(D+2)² = ℓ/2; both contributions are 2^{αJ−c_0J^{1/3}}; inversion gives the claim. Relies on thm:common's proof.
- **Lean:** none for the corollary (`capped_prefix`, `VisitPacking.lean:170`, is the integer inequality behind "the upper bound follows from 3^{s_t}x_0 ≤ 2^tx_t").
- **Status:** Paper-only.
- **Unlocks / leverage:** as thm:common.

### unlabeled remark near line 1443 — Envelope criterion (line 1443)
- **Statement:** By uniform distortion, a positive trajectory with M_t = 3^{s_t}/2^t = O(t^{1/α}(log t)^A) for some fixed A must repeat; the note `Height-and-return-images.md` constructs 2^{αJ−O(J^{1/3})} starts confined for one J-step window with a prescribed odd congruence of O(J^{1/3}) bits.
- **Hypotheses that matter:** an assumed growth envelope ("It supplies no reason for arbitrary positive seeds to obey such an envelope").
- **Dependencies:** cor:peak; "uniform distortion" (outside this range); a supplement for the construction.
- **Paper proof strategy:** compare n_t ≍ M_t with the peak lower bound.
- **Proof check:** implication from cor:peak is immediate given n_t ≍_{n_0} M_t; the construction in the note was not audited.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none.

### unlabeled claim near line 1445 — Finite exclusions for H = 10^6 (lines 1445–1446)
- **Statement:** |D_H(100)| = 1414; deleting excursions gives only 679 targets; 869889 visits 32735 at step 103 with 100 earlier box visits, though without excursions that target admits at most 95 earlier visits; the first step 27→41 meets a history from 854034 at step 157 with 127 earlier visits, so every later visit of 27's orbit lies in D_H(128), of size 433; all 37037 targets ≡ 25 mod 27 in the box have depth ≤ 123, and the first two values (27, 41) miss them.
- **Hypotheses that matter:** H = 10^6; finite computation.
- **Dependencies:** the depth function d_H(y) = sup{k : y ∈ D_H(k)}; "every return edge increases depth by at least one".
- **Paper proof strategy:** iterate the first-return image.
- **Proof check:** **every number reproduced independently** (my own Python): |D(100)| = 1414, |D(128)| = 433, 679 without excursions, 32735 reached at step 103 with 100 earlier visits, no-excursion depth of 32735 = 95, 854034 reaches 41 at step 157 with 127 earlier visits (and d_H(41) = 127 exactly), 37037 targets ≡ 25 mod 27 with maximum depth 123; D_H(k) stabilizes at {1,2} from k = 223. The deduction "27's orbit never visits a target ≡ 25 mod 27 in the box" follows (later visits have depth ≥ 128 > 123).
- **Lean:** none for the numbers (not claimed).
- **Status:** Paper-only (finite computation, reproduced; not kernel-verified).
- **Unlocks / leverage:** could be made a kernel-checked certificate only with heavy `decide`/native computation; low priority.

### lem:heightcontract — Contraction of the height operator (lines 1448–1467)
- **Statement:** On nonnegative L^p functions on ℤ₃ (Haar μ), with (𝓑_g f)(y) = max{g(y), f(2y)/2, (3/2)f((2y−1)/3) if y ≡ 2 mod 3}: for 1 ≤ p ≤ 2, d_p(u,v) = ∫|u^p−v^p|dμ satisfies d_p(𝓑_gu, 𝓑_gv) ≤ γ_p·d_p(u,v), γ_p = 2^{−p}(1+3^{p−1}); the constant is sharp, and < 1 exactly for 1 < p < 2.
- **Hypotheses that matter:** nonnegative functions; same baseline g on both sides.
- **Dependencies:** Haar measure change of variables on ℤ₃.
- **Paper proof strategy:** |max−max| ≤ sum of branch differences; doubling preserves μ; the odd branch samples the whole space on measure 1/3.
- **Proof check:** re-derived ✓ (2^{−p}+(3/2)^p/3 = 2^{−p}(1+3^{p−1})); sharpness example (u=6, v=4 on 0 mod 3, both 1 elsewhere) verified by hand: equality holds, the affected even/odd branches dominate on the disjoint classes 0 mod 3 and 5 mod 9; γ_1 = γ_2 = 1 and strict convexity ✓.
- **Lean:** `ColoredCarry.HeightOperator` (`lean/ColoredCarry/HeightOperator.lean`): `max_diff` (:16), `step` (:27), `step_diff` (:31), `finite_bound` (:45): for a finite index type ι, a permutation e of ι×Fin 3 and a,b ≥ 0, Σ_z|step f z − step h z| ≤ (3a+b)·Σ_i|f i − h i| (differences already in "power coordinates"); `strict_factor` (:55): 8a²=1, 8b²=27 ⇒ 30(3a+b) < 87; `contract` (:61). This is a finite-level analogue for one fixed pair of weights (p = 3/2, normalized factor 29/30); no ℤ₃, no measure, no general p, no sharpness, and the identification of the ternary indexing with (2y, (2y−1)/3) is not made. The manuscript's line 1499 describes this accurately.
- **Status:** Partial.
- **Unlocks / leverage:** an inverse-limit/finite-level statement "for functions of y mod 3^n" with the explicit index bijection y ↦ 2y on ℤ/3^n and the lookup (2y−1)/3 would connect `contract` to the lemma without measure theory.

### unlabeled claim near line 1469 — L^{3/2} bound and fixed point (lines 1469–1473)
- **Statement:** With p = 3/2, γ = (1+√3)/(2√2), δ = γ^{2/3} < 2^{−1/32}: ∫v_t dμ ≤ (∫v_t^{3/2}dμ)^{2/3} ≤ q^{−2/3}δ^t; hence f_∞ = sup_l f_l ∈ L^{3/2} is the unique fixed point of 𝓑_g up to null sets.
- **Hypotheses that matter:** q = 3^h, g the indicator of a class mod q.
- **Dependencies:** lem:heightcontract; Jensen.
- **Paper proof strategy:** apply the lemma with zero baseline; monotone limit + contraction.
- **Proof check:** γ² = (2+√3)/4 = 0.93301 < 14/15; (14/15)^32 = 0.1099 < 1/8 ⇒ γ^64 < 1/8 ⇒ δ < 2^{−1/32} ✓; ∫g^{3/2} = 1/q ✓. Uniqueness sketch accepted.
- **Lean:** only `strict_factor`/`contract` (bound 29/30 ≥ γ = 0.9659).
- **Status:** Paper-only.
- **Unlocks / leverage:** as lem:heightcontract.

### thm:alltargets — Union over all times (lines 1475–1495)
- **Statement:** Uniformly in 1 ≤ X ≤ H, q = 3^h and c, with A = Xq^{−2/3}: U_{q,c}(X,H) = X·F_{q,c}(H/X) + O(B_J + (1+A)^{32/33}log²(2X)) and U_{q,c}(X,H) ≪ X(1+log q)/q + B_J, where U counts distinct positive targets ≤ H reached at any time from any 1 ≤ n ≤ X, n ≡ c mod q. In particular the union of all orbits starting at most X = o(H) meets a vanishing fraction of [1,H].
- **Hypotheses that matter:** uniform implied constants; notation of thm:common.
- **Dependencies:** thm:common (for late visits); lem:heightcontract at p=3/2 and p=1; parity coding.
- **Paper proof strategy:** exact endpoint condition per word (a ternary cylinder and an interval), disjoint layer counting, truncation at l = ⌊(32/33)log₂max(1,A)⌋, then thm:common for all later visits.
- **Proof check:** exponent bookkeeping verified: A·δ^l ≤ A^{1−1/33}; K = 2JL ≪ log²(2X) when X > √H; X^{−1/33}q^{35/99}log²(2X) bounded for q ≤ X^{1/16} (35/(99·16) < 1/33); 92/99 < α via ρ < 7/11 and 11^99 > 2^92·7^63·4^36 (checked). The layer-counting argument ("one rounding error per cylinder") was followed at sketch level. Inherits thm:common's status.
- **Lean:** none for the theorem (ingredients: `contract`; VisitPacking lemmas).
- **Status:** Paper-only.
- **Unlocks / leverage:** as thm:common and lem:heightcontract.

### unlabeled claim near line 1497 — Necessity of the logarithm (line 1497)
- **Statement:** With m = ⌊h/4⌋, outside at most 2·24^m = o(q) exceptional starting classes the endpoint residues mod q of all words of length ≤ m are distinct; on those classes F_{q,c}(r) ≥ (m+1)/(2q); taking H = X = q^40 disproves a uniform bound O(X/q + B_J).
- **Hypotheses that matter:** q = 3^h large.
- **Dependencies:** thm:alltargets (first formula).
- **Paper proof strategy:** count coincidences 2^{m−t}(3^sc+C) ≡ 2^{m−t′}(3^{s′}c+C′) mod q.
- **Proof check:** fully re-derived ✓ (fewer than 2·4^m pairs, each with at most 6^m solutions c; 24^{1/4} = 2.21 < 3; equal slopes ⇒ distinct carries < 6^m ≤ q; at least half the words at each length have slope ≤ 1 and contribute 1/(q2^t) on disjoint cylinders; with H = X = q^40 the error terms are o(X/q)).
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none.

### unlabeled claim near line 1499 — Enclosure of F_{1,0}(∞) (line 1499)
- **Statement:** For q=1, integrating to depth 24 and bounding the omitted mass by prefix counts gives 1.554528 ≤ F_{1,0}(∞) ≤ 1.627803 (a computational enclosure).
- **Hypotheses that matter:** computational; supplement `Ternary-height-operator.md`.
- **Dependencies:** lem:heightcontract / geometric tail.
- **Paper proof strategy:** finite-depth evaluation plus tail bound.
- **Proof check:** **not reproduced** (not attempted).
- **Lean:** none (not claimed).
- **Status:** Paper-only (unreproduced computation).
- **Unlocks / leverage:** none.

---

## E. A power saving from paired parity windows (lines 1501–1631)

### thm:paired — Power saving for common images (statement lines 1505–1512; proof lines 1575–1612)
- **Statement:** For the numerator map T_Q with fixed positive odd Q, S_H = [−H,H]∩ℤ, p = log₃2, α = H₂(p), β = α−10^{−8}: for J = ⌈log₂H⌉ ≥ 2 and k ≥ 8,000,000·J, |R_H(k)| ≪_Q H^{α−11·10^{−9}} and |D_H(k)| ≪_Q H^β. Excursions of arbitrary length are allowed in the second bound. The constants are ineffective.
- **Hypotheses that matter:** fixed Q; ineffective constants (through lem:pairedsep/Evertse); the result is a bound on a *common set* of late visits and "permits an exceptional infinite trajectory" (line 1631).
- **Dependencies:** lem:pairedsep (**External:** Evertse 1984 Thm 2), lem:pairedmass, Hoeffding's inequality, entropy bound for Hamming balls, parity coding; numerical inequalities .630<p<.631, α>.94, .75<λ<.8, −log₂γ>.05, ¾H₂(4/75)<.23 (script `paired_windows.py`).
- **Paper proof strategy:** two consecutive J-step words split as (a | b) with a = ⌊J/4⌋; discard atypical rows; Cauchy–Schwarz over groups (w,s); near pairs are controlled by lem:pairedsep, far pairs by the paired mass identity with Hamming distance ≥ J/25; recursion on smaller boxes over 4,000,000 levels.
- **Proof check:** all exponent arithmetic re-verified ✓: λpd > .45d = 11.25·10^{−9} > η; 2τ²−3d = 125·10^{−9}−75·10^{−9} = 50·10^{−9} > η; G = (a+1)2^{αb+τJ}; P_near ≪ N·2^{.23J}; far-pair exponent (4+λ)τ+(2+2λ)d ≤ 5τ+4d and γ^{J/25} < 2^{−.002J}; savings α/4−.23−τ ≥ .0047 and (.002−6τ−4d)/2 ≈ .00025, both > η; recursion |R_{2^J}(k)| ≤ C_Q2^{(α−η)J}+|R_{2^{j′}}(k−J)|+|R_{2^{j′}}(k−2J)| (each endpoint is determined by z, or y or z lies in the smaller box); 4,000,000 levels use ≤ 8,000,000J steps, (1−d)^{4·10^6} ≈ e^{−0.1} = .905 < α−η, number of terms ≤ 2^{4·10^6} ("an absolute constant", astronomically large); |D_H(t)| ≤ (t+1)|R_H(t)| and the spare 10^{−9} absorbs the factor O(J). The five numerical inequalities hold (direct evaluation: p = .63093, α = .94996, λ = .7737, −log₂γ = .0507, ¾H₂(4/75) = .2253). No flaw found. The implied constants are not only ineffective but, as written, of size at least 2^{4·10^6}·2^{1/d}; this is consistent with the statement.
- **Lean:** `lean/ColoredCarry/PairedWindows.lean` (everything for Q=1, `O = scalarOrbit 1`): `lift_bits` (:21), `factor` (:53), `weight` (:62), `stride_mass` (:77), `translate_mass` (:93), `cylinder` (:98), `pooled_mass` (:134), `incoming` (:165), `carry` (:198), `carry_bound` (:210), `suffix_gap` (:220). These cover the paired identity, a pooled bound at fixed translation, the incoming divisibility 3^ℓ ∣ y′−y, and the reduction to a small gap. Not in Lean: general Q, Hoeffding/entropy counting, the Cauchy–Schwarz grouping, the recursion, the theorem; the Evertse step is external. The manuscript's line 1631 is accurate.
- **Status:** Conditional (Evertse 1984 Thm 2, via lem:pairedsep; ineffective).
- **Unlocks / leverage:** general-Q versions of `lift_bits`/`stride_mass`/`incoming`/`suffix_gap` (mechanical, via a two-sided parity-coding lemma for `scalarOrbit q`).

### unlabeled claim near line 1514 — Carry formula and class uniqueness (lines 1514–1519)
- **Statement:** For a parity word v of length t with s_j odd inputs before index j: 2^tT_Q^t(x) = 3^{s_t}x + Q·C(v), C(v) = Σ_{j:v_j=1}2^j3^{s_t−s_j−1}; 0 ≤ C(v) ≤ 3^t−2^t; C(v) ≤ 3^{s_t}(2^t−1); each parity word occurs in exactly one class mod 2^t.
- **Hypotheses that matter:** x realizes the word v.
- **Dependencies:** none.
- **Paper proof strategy:** induction (append one bit).
- **Proof check:** correct (standard).
- **Lean:** for Q=1: `carry` (`PairedWindows.lean:198`) with the affine identity, `carry_bound` (:210): `0 ≤ carry ∧ carry + 2^t ≤ 3^t`; `lift_bits` (:21) and `cylinder` (:98) give the class-mod-2^t statement for Q=1; `scalar_parity_prefix_dvd` (`ParityCoding.lean:46`) gives injectivity for general odd q. The second bound C ≤ 3^{s_t}(2^t−1) and general Q are not stated.
- **Status:** Partial.
- **Unlocks / leverage:** general-Q carry identity (replace 1 by q in the induction).

### lem:onerank — One window cannot give a power saving (lines 1521–1526)
- **Statement:** For Q=1, H = 2^J, there are ≫ 2^{αJ}J^{−5/2} distinct endpoints in [H/4,5H] at time J from starts in (H/2,H].
- **Hypotheses that matter:** Q=1; large J.
- **Dependencies:** cycle lemma; Stirling.
- **Paper proof strategy:** words of length n=J−1 with s=⌈pn⌉ ones and all prefix sums ≥ pi (≥ C(n,s)/n of them by rotation) have C(v)/3^s ≤ n/3, so each endpoint has O(n) starts.
- **Proof check:** re-derived ✓ (3^{s_j} ≥ 2^j gives each carry term ≤ 1/3; ≤ n/3+1 starts per time-n endpoint; last step ≤ 2 preimages; 1 ≤ 3^s/2^n < 3 gives the range; count C(n,s)/(n·O(n)) ≍ 2^{αJ}J^{−5/2}).
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none (an obstruction remark).

### lem:pairedmass — Paired mass identity (lines 1528–1543)
- **Statement:** With π(v) = p^s(1−p)^{b−s}, u_i, v_i the length-b parity words of x+ri and y+si for 0 ≤ i < 2^b and odd strides r, s, m_i their Hamming distance, γ = 2√(p(1−p)): Σ_i√(π(u_i)π(v_i))·γ^{−m_i} = 1. Hence if both odd counts are ≥ pb−L and the distance ≥ h, at most 2^{αb+λL}γ^h indices qualify. Remark: with equal strides and displacement 2^{b−1} every pair differs only at the last bit.
- **Hypotheses that matter:** odd strides; full period of 2^b indices; (for T_Q) any odd Q.
- **Dependencies:** parity coding (adding 2^j·odd keeps j bits and flips the next).
- **Paper proof strategy:** binary splitting of the index class; children have bit pairs {00,11} or {01,10}, with factor sums (1−p)+p = 1 or ½+½ = 1.
- **Proof check:** correct ✓ (√(p(1−p))/γ = ½; the counting corollary: each qualifying summand ≥ 2^{−αb−λL}γ^{−h}).
- **Lean:** `factor` (`PairedWindows.lean:53`): per-step factor 2u if both parities are even, 2v if both odd, u+v if they differ; `weight` (:62) is the product over the first k steps of the two Q=1 orbits; `stride_mass` (:77): for odd r, s, any commutative ring R and u, v ∈ R: Σ_{i<2^k} weight u v (x+i·r) (y+i·s) k = (2(u+v))^k. With u = (1−p)/2, v = p/2 this is exactly the displayed identity (factors 1−p, p, ½), for Q=1. Also `translate_mass` (:93), `cylinder` (:98), `pooled_mass` (:134: the sum over any set of labels with distinct lifts in one block is ≤ (2(u+v))^b for u, v ≥ 0). Not in Lean: general odd Q; the counting corollary ("at most 2^{αb+λL}γ^h indices qualify").
- **Status:** Partial.
- **Unlocks / leverage:** general-Q `lift_bits`; the counting corollary is a one-step Markov-type inequality on a Finset sum.

### lem:pairedsep — Separation at the join (lines 1545–1571)
- **Statement:** With a = ⌊J/4⌋, b = J−a and paths x –(u·w)→ y –(v·r)→ z (|u|=|v|=a, |w|=|r|=b), ℓ = #1(w), s = #1(v): for sufficiently large J at fixed Q, the data (w,s,r) determine z on realized paths with |x| ≤ 2^J.
- **Hypotheses that matter:** "sufficiently large J" is **ineffective**; |x| ≤ 2^J (size qualification is necessary: Q=7, J=12 counterexample).
- **Dependencies:** **External:** Evertse 1984 Theorem 2, (13)–(14) (`evertse`) over ℚ, n=1 (two-term sums A+B), S = {∞,2,3}, distinguished set {∞}, ε = 1/20: c·M^{−1/20} ≤ rough(A)·rough(B)·|A+B|/M. Internal: carry formula; incoming divisibility.
- **Paper proof strategy:** two paths with the same (w,s,r) and different z give A+B = Q(C(v)−C(v′)) with A = 3^{ℓ+s}D, B = −2^JK, small |A+B| < Q3^a and small rough parts |D|, |K|; Evertse then contradicts 3^a ≤ 2^{8a/5}.
- **Proof check:** re-derived ✓: y′−y = 3^ℓD with D = (t′−t)/2^b integer, 0 < |D| ≤ 2(1+Q2^{−J})3^a; states after v, v′ agree mod 2^b and differ; A+B ≠ 0 since otherwise 2^J ∣ D; M ≤ 2^{3J}; RHS ≤ |D|Q3^a/2^J = O_Q(9^a/2^J) = O_Q(2^{(3.2/4−1)J}) = O_Q(2^{−0.2J}) vs LHS ≥ c·2^{−0.15J} ✓. The exact form of Evertse's inequality was not checked against the source. Note the lemma (hence thm:paired) gives no threshold for J.
- **Lean:** for Q=1: `incoming` (`PairedWindows.lean:165`) — a shared incoming word forces 3^ℓ ∣ y′−y; `suffix_gap` (:220) — the reduction to the two-term equation with a small gap; `carry_bound` (:210). The Evertse step is not (and cannot reasonably be) in Lean.
- **Status:** Conditional (Evertse 1984 Thm 2; ineffective).
- **Unlocks / leverage:** general-Q `incoming`/`suffix_gap`; a Lean statement of the lemma with the S-unit inequality as an explicit hypothesis.

### unlabeled claim near line 1573 — Q=7, J=12 counterexample; finite checks for Q=1 (line 1573)
- **Statement:** At Q=7, J=12 the starts 1678 and 2761 share (w,s,r) but end at 32 and 275; for Q=1 finite checks verify separation for all 2 ≤ J ≤ 1024; the proof for large J certifies no threshold joining the ranges.
- **Hypotheses that matter:** computational.
- **Dependencies:** scripts (see `Paired-windows.md`).
- **Paper proof strategy:** n/a.
- **Proof check:** **counterexample reproduced** (a=3, b=9: both paths have w = 101001000, s = 2, r = 101100101, endpoints 32 and 275) ✓. The Q=1 checks for 2 ≤ J ≤ 1024 were **not re-run**.
- **Lean:** none.
- **Status:** Paper-only (computation; example reproduced, range check not).
- **Unlocks / leverage:** none.

### unlabeled corollary near line 1614 — Orbit visits and periodic points (lines 1614–1619)
- **Statement:** Any orbit of T_Q visits O_Q(H^β) distinct numerators of magnitude ≤ H; the union of all periodic points there has the same bound; for β < σ < 1 the inverse multiplier and positive cycle gap sums of Section 7 converge with exponent σ in place of α.
- **Hypotheses that matter:** fixed Q; ineffective constants.
- **Dependencies:** thm:paired; Corollary `cor:uniform` and the Section 7 sums (outside this range).
- **Paper proof strategy:** discard the first 8,000,000J visits; later ones lie in the common return image; periodic points have arbitrarily many earlier visits.
- **Proof check:** first two assertions follow directly from thm:paired ✓ (8·10^6·J = O(log H) ≪ H^β). The Section 7 consequence depends on material outside this range and was not checked.
- **Lean:** none found.
- **Status:** Conditional (via thm:paired).
- **Unlocks / leverage:** none elementary.

### unlabeled remarks near line 1621 — Consequences (line 1621)
- **Statement:** A segment of n distinct states has peak ≫_Q n^{1/β}; at most O_{x,Q}(N^{β/α}) times t<N on a nonrepeating orbit can have M_t ≤ N^{1/α}; the error B_J in thm:alltargets can be replaced by H^β with one power of log(2X) in the other error term (uses 92/99 < β).
- **Hypotheses that matter:** as thm:paired.
- **Dependencies:** thm:paired; thm:alltargets; uniform distortion (outside range).
- **Paper proof strategy:** direct.
- **Proof check:** first claim immediate; 92/99 = .92929 < β = .94995 ✓; the second and third were accepted at sketch level.
- **Lean:** none found.
- **Status:** Conditional (via thm:paired).
- **Unlocks / leverage:** none.

### unlabeled claim near line 1623 — Finer estimate for all starts through X (lines 1623–1629)
- **Statement:** U_{1,0}(X,H) = X·F_{1,0}(H/X) + O(H^β + X^α/√log(2X)).
- **Hypotheses that matter:** q=1; ineffective constant via thm:paired.
- **Dependencies:** thm:paired; thm:alltargets layer argument; the three-block count of strictly expanding words (thm:common's proof) with boundary zero.
- **Paper proof strategy:** only words whose every nonempty prefix is strictly expanding can raise the height profile; there are O(2^{αt}(1+t)^{−3/2}) of them; shortest-witness argument for targets missed by early strict words.
- **Proof check:** read; the counting of strict words is the same ballot estimate as in thm:common; the shortest-witness step ("must land in (X, X+(3/2)^l]") was **not** re-derived in detail.
- **Lean:** none found.
- **Status:** Conditional (via thm:paired).
- **Unlocks / leverage:** none elementary.
