# Formalization and proof-audit sprint

### 21 December UTC / 20 December local — even-ball repair verified; odd-ball residue and branches candidate

Actual [job 156506751283](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50719031974/job/156506751283) raw logs confirm exact checkout `bc61c02047b16215cd1d9c10c6834192ccc4327b`, **2468 main build jobs**, six auxiliary audit jobs and **2463 declarations audited** (+2, generated-inclusive, not theorem count). Full audit succeeded at 2026-12-21 03:10:31 UTC, allowlist [propext, Classical.choice, Quot.sound]. Both padic_even_div_two_unitBall and padic_even_three_div_two_unitBall individually print only those axioms and are **V at that exact SHA**, superseding failed/C entries below. Starting head b9f44d41f84ffcdbe177d35ed54d3631e70b6165 differed from the audited commit only in STATUS and FORMALIZATION (comparison confirmed). Independent nanoda replay skipped and lake check-lint failed, so lint skipped.

New [candidate ea4c9f2](https://github.com/h2ocoder/colored-carry-geometry/commit/ea4c9f20bcf3ef15088b55eb507fe80362b85832), +39/-0 lines in Rational.lean only (comparison confirmed), adds import Mathlib.NumberTheory.Padics.RingHoms and these declarations **C, not V** (not locally elaborated):
```lean
theorem padic_odd_sub_one_even (x : ℚ_[2]) (hx : ‖x‖ ≤ 1)
    (ho : ¬ ‖x‖ < 1) : ‖x - 1‖ < 1
theorem padic_odd_three_sub_one_div_two_unitBall (x : ℚ_[2])
    (hx : ‖x‖ ≤ 1) (ho : ¬ ‖x‖ < 1) : ‖(3*x-1)/2‖ ≤ 1
theorem padic_odd_three_add_one_div_two_unitBall (x : ℚ_[2])
    (hx : ‖x‖ ≤ 1) (ho : ¬ ‖x‖ < 1) : ‖(3*x+1)/2‖ ≤ 1
```
Proof source: manuscript eq:pair and its extension to E_2. Pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e [RingHoms.lean](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/NumberTheory/Padics/RingHoms.lean) confirms zmodRepr_eq_zero_iff_dvd, zmodRepr_lt_p and norm_sub_zmodRepr_lt_one. First lemma lifts x to PadicInt; non-evenness rules out residue zero, residue <2 gives one. Second uses norm_mul, verified odd_denominator_padic_norm at 3, the residue lemma, and verified even division. Third uses the second on -x and norm_neg. Both hypotheses essential: x=0 has norm below one and ±1/2 has norm 2; x=1/2 satisfies the non-even condition but lies outside the unit ball and (3x±1)/2 has norm 4. No new axioms, admissions or weakened hypotheses. Full pair/scalar closure and infinite coding not yet established.

Candidate [run 50725960242](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50725960242) status in_progress, conclusion none. [Job 156528737126](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50725960242/job/156528737126). Raw log retrieval failed: NOT_FOUND: Error code: NOT_FOUND; Error: GitHub API error 404: ﻿<?xml version="1.0" encoding="utf-8"?><Error><Code>BlobNotFound</Code><Message>The specified blob does not exist.
RequestId:5c99f6fe-601e-007b-7a01-910f71000000
Time:2026-12-21T04:09:27.0551108Z</Message></Error> Recheck actual logs for exact candidate SHA before further Lean edits. Last verified count 2463.

Focused review retrieved STATUS, Backlog, FORMALIZATION, root imports, Rational, Entropy, Symbolic, CompanionBound, Parity, ParityCoding, and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (eq:pair, thm:fiberdim, thm:subcritical, thm:product). Not a complete semantic audit. Hausdorff dimension still needs coding/cylinder geometry and measure; independent replay and lint outstanding. Main and manuscript unchanged by this run; discovery paused.


### 21 December UTC / 20 December local — second even-ball coercion repair

Actual [job 156485855076](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50712471498/job/156485855076) checked out `33fa0560c0a09b7e51d344aac3e4e93a75c764c3` and failed at Rational.lean:596:4 at 02:12:53 UTC. The previous simp addition did not eliminate the cast mismatch (RHS ↑2 * ↑v versus 2 * ↑v). Both even-ball declarations printed sorryAx due to failed elaboration; full audit skipped. No mathematical counterexample was found. They remain C/failed build, not V.

[Second repair bc61c02](https://github.com/h2ocoder/colored-carry-geometry/commit/bc61c02047b16215cd1d9c10c6834192ccc4327b) uses a calc step with an explicit natural cast and a separate norm_num equality to the field numeral. Pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e source confirms PadicInt.coe_mul and PadicInt.coe_natCast. Only proof implementation changed (+4/-1); exact statements, hypotheses, dependencies, manuscript source and counterexamples remain as recorded below. No local elaboration. [Candidate job 156506751283](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50719031974/job/156506751283) in progress; raw-log lookup returned 404 BlobNotFound at 03:09:01 UTC. Recheck exact commit before further Lean edits.

Re-read actual successful [job 156443420532](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50699042810/job/156443420532): exact SHA c26abd6b524ccd56c0fb775ecc9e417434f90123, 2468 main build jobs, 6 auxiliary jobs, 2461 declarations (generated-inclusive), full audit success at 00:12:57 UTC, allowlist propext, Classical.choice, Quot.sound. Last verified count unchanged. Main merge SHA d299461f123a706047f280af254ebf027f98750b push-run query still returned no runs; no changes to main.

Reviewed STATUS, Backlog, FORMALIZATION, root imports, Rational and related Entropy, Symbolic, CompanionBound, Parity, ParityCoding modules, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 with eq:pair, thm:fiberdim, thm:subcritical and thm:product. Full semantic review, odd-branch and general orbit closure, infinite coding/cylinder geometry and Hausdorff dimension, independent replay and lint still outstanding. Discovery paused, manuscript preserved.


### 21 December UTC / 20 December local — even-ball coercion repair (CI pending)

Actual [failed job 156464663341](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50705724665/job/156464663341) confirms exact checkout `bc0e536e3139f39e243c41d8b465df6055629005`. Lake build failed at Rational.lean:596:4 (01:12:38 UTC): after simplification `he` has RHS a natural cast of 2 times the embedded witness, rather than the field numeral 2 times the witness. Both `padic_even_div_two_unitBall` and dependent `padic_even_three_div_two_unitBall` printed `sorryAx` owing to failed elaboration; the full namespace axiom audit was skipped. Neither is verified; this is a proof implementation failure, not a counterexample to their statements.

Repair [33fa056](https://github.com/h2ocoder/colored-carry-geometry/commit/33fa0560c0a09b7e51d344aac3e4e93a75c764c3) replaces only `simpa [u] using he` with `simpa [u, Nat.cast_ofNat] using he` to normalize the natural numeral cast. The exact theorem statements, dependencies, proof source and counterexample in the preceding entry are unchanged. No hypothesis changes, new axioms or admissions. No local elaboration. Both declarations remain C (repair candidate). [Repair job 156485855076](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50712471498/job/156485855076) in progress; check actual logs for this SHA before further theorem work.

Re-read actual successful [job 156443420532](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50699042810/job/156443420532): 2468 main build jobs, 6 auxiliary jobs, 2461 audited declarations (generated-inclusive), allowlist propext, Classical.choice, Quot.sound, full audit success at 00:12:57 UTC, exact checkpoint `c26abd6b524ccd56c0fb775ecc9e417434f90123`. This is still the last verified count. Independent replay and lint outstanding. User-authorized separate merge of this checkpoint to main was [PR #4](https://github.com/h2ocoder/colored-carry-geometry/pull/4), merge SHA `d299461f123a706047f280af254ebf027f98750b`; exact main push-workflow lookup returned no runs at this check. This audit run made no changes to main.

Focused reread of STATUS, Backlog, FORMALIZATION, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (eq:pair, thm:fiberdim, thm:subcritical, thm:product), root imports and Rational, Entropy, Symbolic, CompanionBound, Parity, ParityCoding. Remaining: repair CI, odd-branch closure, infinite coding, cylinder geometry and Hausdorff dimension bridge, independent replay, lint, complete claim-by-claim semantic audit. Discovery remains paused; manuscript unchanged.


### 21 December UTC / 20 December local — complementary scalar product verified; general even-coordinate closure candidate

Actual [job 156443420532](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50699042810/job/156443420532) raw logs confirm exact checkout `c26abd6b524ccd56c0fb775ecc9e417434f90123`, **2468 main build jobs**, six auxiliary audit jobs, and **2461 declarations audited** (+15 generated-inclusive, not theorem count), audit completed 2026-12-21 00:12:57 UTC. Full audit succeeded with allowlist [propext, Classical.choice, Quot.sound]. All six individually printed declarations padicScalarStep, padicScalarStep_numerator, padicScalarOrbit, padicScalarOrbit_numerator, padicScalarOrbit_numerator_even_iff and padicRational_complementary_both_periodic are **V at that exact SHA**; statements, dependencies and limitations in the preceding C entry unchanged. Comparison to starting head 3ea0b1cbcc5fca063876470d1e130d307c306e41 showed only audit-document modifications. Independent nanoda replay disabled/skipped; lake check-lint failed and lint skipped.

Semantic cross-check of manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9: thm:product requires two rational 2-adic integral scalar points and complementary parity at every time, not merely a finite prefix. The Lean theorem has exactly these premises and returns repeat witnesses for both orbits; deterministic iteration gives eventual periodicity. Neither existence of a rational complement nor absence of nontrivial cycles follows. The separate thm:fiberdim still requires an actual coding isometry/cylinder count and probability measure; the verified lower growth periodicity theorem is not itself a Hausdorff dimension theorem. The thm:subcritical geometric conclusion remains paper-only until the dimension bridge is established.

New [candidate bc0e536](https://github.com/h2ocoder/colored-carry-geometry/commit/bc0e536e3139f39e243c41d8b465df6055629005), +29/-0 lines in lean/ColoredCarry/Rational.lean only (comparison confirmed). Two declarations **C, not V**, no local elaboration:
```lean
theorem padic_even_div_two_unitBall (x : ℚ_[2]) (hx : ‖x‖ < 1) :
    ‖x / 2‖ ≤ 1
theorem padic_even_three_div_two_unitBall (x : ℚ_[2]) (hx : ‖x‖ < 1) :
    ‖3*x / 2‖ ≤ 1
```
Proof source: manuscript eq:pair and the premise that the residue-selected map is well-defined on the entire 2-adic integral plane, not just rational points. First lemma lifts x into PadicInt and uses Mathlib PadicInt.norm_lt_one_iff_dvd to obtain a witness for divisibility by 2, then casts back into the field and uses the witness's norm bound. Second uses norm_mul and the already verified odd_denominator_padic_norm at 3. Public Mathlib PadicIntegers API documentation consulted; pinned revision c55e6e786f49471c72fbddbec5415808896aec1e must actually elaborate these proofs. Both lemmas require strict evenness; x=1 yields 1/2 or 3/2 of norm 2, disproving closure for an arbitrary odd coordinate without a correction. No rationality premise, no new axioms/admissions, no alteration of prior statements. Still need odd-coordinate corrected numerator parity (via residue mod 2), full branch and orbit closure, infinite coding/cylinder geometry and dimension.

[Candidate job 156464663341](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50705724665/job/156464663341) in progress; actual log request returned 404 BlobNotFound at 2026-12-21 01:10:59 UTC. Recheck this exact SHA before further Lean changes. Last verified count 2461.

Focused review fetched STATUS, Backlog, FORMALIZATION, root imports, Rational, Entropy, Symbolic, CompanionBound, Parity, ParityCoding, manuscript blob (eq:pair, thm:fiberdim, thm:subcritical, thm:product). Full semantic audit of every imported module and all manuscript claims is outstanding; no local replay, no lint. Main and manuscript unchanged; no discovery or conjecture attacks.


### 20 December UTC / 20 December local — arbitrary rational growth transport verified; complementary scalar product transport candidate

Actual [job 156423983508](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50692885996/job/156423983508) raw logs confirm exact checkout `bc01695d411e1756668299705f67dacd6ab14557`, **2468 main build jobs** and six auxiliary audit jobs; **2446 declarations audited** (+2 generated-inclusive, not theorem count) at 23:12:07 UTC. Full axiom audit succeeded, all within [propext, Classical.choice, Quot.sound]. Both exists_padic_common_odd_denominator and padicRational_negative_liminf_eventuallyPeriodic are **V at that exact SHA**, superseding C below. Initial head de68ee2a41fc8f4ed7900f911137c993fbea6d5c differed only in the two audit documents (compare confirmed). Independent nanoda replay disabled/skipped; lake check-lint failed and lint skipped.

New [candidate c26abd6](https://github.com/h2ocoder/colored-carry-geometry/commit/c26abd6b524ccd56c0fb775ecc9e417434f90123), +79/-0 in lean/ColoredCarry/Rational.lean only (compare confirmed), imports existing ParityCoding, adds six declarations **C, not V** (no local elaboration):
```lean
noncomputable def padicScalarStep (x : ℚ_[2]) : ℚ_[2] :=
  if ‖x‖ < 1 then x/2 else (3*x+1)/2

/-- Fixed odd-denominator scalar transport. -/
theorem padicScalarStep_numerator {q : ℤ} (hq : q % 2 = 1) (a : ℤ) :
    padicScalarStep ((a : ℚ_[2]) / (q : ℚ_[2])) =
      (scalarStep q a : ℚ_[2]) / (q : ℚ_[2])
noncomputable def padicScalarOrbit (x : ℚ_[2]) : ℕ → ℚ_[2]
  | 0 => x
  | n+1 => padicScalarStep (padicScalarOrbit x n)

theorem padicScalarOrbit_numerator {q : ℤ} (hq : q % 2 = 1)
    (a : ℤ) (n : ℕ) :
    padicScalarOrbit ((a : ℚ_[2]) / (q : ℚ_[2])) n =
      (scalarOrbit q a n : ℚ_[2]) / (q : ℚ_[2])
theorem padicScalarOrbit_numerator_even_iff {q : ℤ} (hq : q % 2 = 1)
    (a : ℤ) (n : ℕ) :
    ‖padicScalarOrbit ((a : ℚ_[2]) / (q : ℚ_[2])) n‖ < 1 ↔
      scalarOrbit q a n % 2 = 0
/-- Transport of the discrete complementary-product theorem to the
actual 2-adic scalar map on rational unit-ball points. -/
theorem padicRational_complementary_both_periodic (x y : ℚ)
    (hx : ‖(x : ℚ_[2])‖ ≤ 1) (hy : ‖(y : ℚ_[2])‖ ≤ 1)
    (h : ∀ n : ℕ, (‖padicScalarOrbit (x : ℚ_[2]) n‖ < 1) ↔
      ¬ (‖padicScalarOrbit (y : ℚ_[2]) n‖ < 1)) :
    (∃ i j : ℕ, i < j ∧ padicScalarOrbit (x : ℚ_[2]) i =
      padicScalarOrbit (x : ℚ_[2]) j) ∧
    (∃ i j : ℕ, i < j ∧ padicScalarOrbit (y : ℚ_[2]) i =
      padicScalarOrbit (y : ℚ_[2]) j)
```
Proof source: manuscript thm:product, complementary rational product descent. Dependency order: scalarStep and parity arithmetic, odd_denominator_padic_even_iff, padic_cleared_coordinate, induction on scalarOrbit, exists_padic_common_odd_denominator, complementary_both_periodic (discrete product descent and parity injectivity on fixed odd-denominator lattices). Rational unit-ball premises and infinite complementarity are retained. Odd denominators are essential to numerator transport (q=2,a=2 represents 1 but scalarStep 2 2 / 2 = 1/2 instead of T(1)=2); 1/2 is outside the unit ball. A finite complementary prefix alone does not suffice. The repeat criterion implies eventual periodicity by deterministic iteration; no claim that every rational or every integer point is periodic, nor that complements exist rationally. No new axioms/admissions, no weakened hypotheses.

Exact candidate push-workflow queries initially returned no runs at two checks; subsequent lookup found [run 50699042810, job 156443420532](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50699042810/job/156443420532) in progress. Actual raw log retrieval returned 404 BlobNotFound at 2026-12-21 00:11:06 UTC. Recheck exact commit before further Lean changes. Do not mark candidate verified. Last successful audit count remains 2446.

Focused review retrieved STATUS, Backlog, FORMALIZATION, root imports, Rational, Entropy, Symbolic, CompanionBound, Parity, ParityCoding, manuscript eq:pair, thm:fiberdim, thm:subcritical, thm:product. Full manuscript and imported-module semantic audit not complete. Remaining: candidate CI, general unit-ball closure, infinite coding and cylinder geometry, Hausdorff dimension/measure, independent replay, lint and comprehensive audit. Main and manuscript unchanged; discovery paused.


### 20 December UTC / 20 December local — rational itinerary repair verified; arbitrary rational-pair growth transport candidate

Actual [repair job 156404748246](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50686837394/job/156404748246) raw logs confirm checkout of exact SHA `4e8db245fa5ef8a0692635843fba95abe50c3002`, **2468 main build jobs** and six auxiliary audit jobs; **2444 declarations audited** (+11 generated-inclusive, not theorem count) at 22:13:40 UTC. Full audit succeeded with allowlist [propext, Classical.choice, Quot.sound]. All six declarations padicCoordinateOrbit, padicCoordinateOrbit_numerator, padicCoordinateOrbit_numerator_unitBall, padicCoordinateCode, padicCoordinateCode_numerator, padicNumerator_negative_liminf_eventuallyPeriodic are **V at that exact SHA**, superseding the failed/C entry below (exact statements and dependencies unchanged). Initial head 78ca10c1cedd55f728c84f8bd6db60491dfe816b differs only in the two audit documents, confirmed by comparison. Independent nanoda replay disabled/skipped; lake check-lint failed and lint skipped.

New [candidate bc01695](https://github.com/h2ocoder/colored-carry-geometry/commit/bc01695d411e1756668299705f67dacd6ab14557), +36/-0 in lean/ColoredCarry/Rational.lean only (comparison confirmed). Both declarations **C, not V**:
```lean
theorem exists_padic_common_odd_denominator (x y : ℚ)
    (hx : ‖(x : ℚ_[2])‖ ≤ 1) (hy : ‖(y : ℚ_[2])‖ ≤ 1) :
    ∃ (q : ℤ) (z : Point), 0 < q ∧ q % 2 = 1 ∧
      padicNumeratorCoordinates q z = ((x : ℚ_[2]), (y : ℚ_[2]))

theorem padicRational_negative_liminf_eventuallyPeriodic (x y : ℚ)
    (hx : ‖(x : ℚ_[2])‖ ≤ 1) (hy : ‖(y : ℚ_[2])‖ ≤ 1)
    (h : Filter.liminf
      (normalizedLogRate (padicCoordinateCode ((x : ℚ_[2]), (y : ℚ_[2]))))
      Filter.atTop < 0) :
    ∃ i j : ℕ, i < j ∧ ∀ t : ℕ,
      padicCoordinateOrbit ((x : ℚ_[2]), (y : ℚ_[2])) (i+t) =
      padicCoordinateOrbit ((x : ℚ_[2]), (y : ℚ_[2])) (j+t)
```
Proof source: manuscript thm:subcritical, specifically its common odd denominator premise and growth-rate periodicity implication. Dependencies: exists_common_odd_denominator, componentwise rational-to-p-adic casts preserving division, padicNumeratorCoordinates, padicNumerator_negative_liminf_eventuallyPeriodic. No dimension claim; both norm bounds retained, as 1/2 is not in the unit ball and cannot have an odd denominator. Strict negative lower growth is required by the proof; no assertion at zero. Both declarations have individual axiom prints. No local elaboration or new axioms/admissions.

[Candidate job 156423983508](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50692885996/job/156423983508) queued at first check. Log retrieval: NOT_FOUND: Error code: NOT_FOUND; Error: GitHub API error 404: ﻿<?xml version="1.0" encoding="utf-8"?><Error><Code>BlobNotFound</Code><Message>The specified blob does not exist.
RequestId:bb423717-901e-0084-71d7-90953c000000
Time:2026-12-20T23:10:18.3635208Z</Message></Error>. Recheck actual full build and audit before further Lean changes; candidate status only.

Focused review fetched STATUS, FORMALIZATION, Backlog, root imports, Rational, Entropy, Symbolic, Parity, ParityCoding and manuscript (eq:pair, thm:fiberdim, thm:subcritical, thm:product inspected). Not an exhaustive semantic audit of all imported modules. Remaining: general unit-ball closure, scalar transport, infinite coding and cylinder geometry, Hausdorff dimension/measure, independent replay, lint and comprehensive claim audit. No discovery or conjecture attacks; main and manuscript unchanged.


### 20 December UTC / 20 December local — failed rational itinerary build; proof-order repair candidate

Actual [job 156383316552](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50680052040/job/156383316552) raw logs confirm checkout of exact SHA `c050f2cab25ccb2a20a5653f8a3df3a127d4a4d0`. Build FAILED at 21:08:44 UTC: ColoredCarry/Rational.lean:439:42, unsolved goals in padicCoordinateCode_numerator. The original unrestricted simp unfolded padicNumeratorCoordinates before the orbit transport lemma matched (Lean reports padicCoordinateOrbit_numerator hq as unused). Individual #print axioms reports the standard allowlist for padicCoordinateOrbit, padicCoordinateOrbit_numerator, padicCoordinateOrbit_numerator_unitBall and padicCoordinateCode, but reports sorryAx for padicCoordinateCode_numerator and its dependent padicNumerator_negative_liminf_eventuallyPeriodic due to failed elaboration, not an explicit source admission. Full axiom audit, lint and independent replay were skipped. All six remain C (failed build, not V); no new successful audited count. Last successful full audit remains 2433 declarations, 2468 main build jobs, exact SHA 1fed4e9cd3cf5a0b5ead34fc0a6ce18650b337c5.

Repair [4e8db24](https://github.com/h2ocoder/colored-carry-geometry/commit/4e8db245fa5ef8a0692635843fba95abe50c3002) changes only the proof script (+4/-2 lines; comparison confirmed). Unfold padicCoordinateCode, explicitly rewrite padicCoordinateOrbit_numerator hq BEFORE unfolding the numerator coordinates, then simp only with the two projection reductions, binaryOdd and odd_denominator_padic_even_iff hq. All six exact statements, dependencies and limitations in the immediately preceding entry are unchanged. No sorry/admit/new axioms added; no hypothesis changes. [Repair job 156404748246](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50686837394/job/156404748246) in progress at first check. C only until actual successful build and full audit logs are retrieved. Prioritize this CI before any further Lean edits.

Fetched status, inventory, backlog, root imports, Rational, Entropy, Symbolic, Parity, ParityCoding, and manuscript (thm:fiberdim, thm:subcritical and thm:product inspected). No exhaustive semantic audit of all modules or manuscript claims this pass. General unit-ball closure, representation of all rational pairs, scalar transport, infinite coding, Hausdorff measure/dimension, independent replay and lint remain open. No discovery or conjecture attacks; no edits to main or manuscript.



### 20 December UTC / 20 December local — ambient branch transport verified; rational orbit and binary itinerary candidates

Actual [job 156364315363](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50674011911/job/156364315363) raw logs confirm checkout of exact SHA `1fed4e9cd3cf5a0b5ead34fc0a6ce18650b337c5`, **2468 main build jobs**, six auxiliary audit jobs, **2433 declarations audited** (+16 generated-inclusive, not theorem count). Audit succeeded at 20:12:18 UTC on 20 December; all dependencies within [propext, Classical.choice, Quot.sound]. The two definitions padicNumeratorCoordinates and padicCoordinateStep, private lemma padic_cleared_coordinate and theorem padicCoordinateStep_numerator are **V at that exact SHA** (full namespace audit; individual print for the public transport theorem), superseding the C entry below. Initial head bf34c8788be47d2fba1d842c76f0e814e38fc634 differed only in the two audit documents (compare confirmed). Independent nanoda replay disabled/skipped, lake check-lint failed and lint skipped; no local replay.

New [candidate c050f2c](https://github.com/h2ocoder/colored-carry-geometry/commit/c050f2cab25ccb2a20a5653f8a3df3a127d4a4d0), +66/-0 in lean/ColoredCarry/Rational.lean only (compare confirmed). Six declarations **C, not V**:
```lean
noncomputable def padicCoordinateOrbit (z : ℚ_[2] × ℚ_[2]) :
    ℕ → ℚ_[2] × ℚ_[2]
  | 0 => z
  | n+1 => padicCoordinateStep (padicCoordinateOrbit z n)

theorem padicCoordinateOrbit_numerator {q : ℤ} (hq : q % 2 = 1)
    (z : Point) (n : ℕ) :
    padicCoordinateOrbit (padicNumeratorCoordinates q z) n =
      padicNumeratorCoordinates q (numeratorOrbit q z n)

theorem padicCoordinateOrbit_numerator_unitBall {q : ℤ} (hq : q % 2 = 1)
    (z : Point) (n : ℕ) :
    ‖(padicCoordinateOrbit (padicNumeratorCoordinates q z) n).1‖ ≤ 1 ∧
    ‖(padicCoordinateOrbit (padicNumeratorCoordinates q z) n).2‖ ≤ 1

noncomputable def padicCoordinateCode (z : ℚ_[2] × ℚ_[2]) (n : ℕ) : Bool :=
  decide (¬ (‖(padicCoordinateOrbit z n).1‖ < 1 ∧
    ‖(padicCoordinateOrbit z n).2‖ < 1))

theorem padicCoordinateCode_numerator {q : ℤ} (hq : q % 2 = 1)
    (z : Point) (n : ℕ) :
    padicCoordinateCode (padicNumeratorCoordinates q z) n =
      binaryOdd (numeratorOrbit q z n)

theorem padicNumerator_negative_liminf_eventuallyPeriodic {q : ℤ}
    (hq : q % 2 = 1) (z : Point)
    (h : Filter.liminf
      (normalizedLogRate (padicCoordinateCode (padicNumeratorCoordinates q z)))
      Filter.atTop < 0) :
    ∃ i j : ℕ, i < j ∧ ∀ t : ℕ,
      padicCoordinateOrbit (padicNumeratorCoordinates q z) (i+t) =
      padicCoordinateOrbit (padicNumeratorCoordinates q z) (j+t)
```
Proof source: manuscript eq:pair, thm:subcritical (fixed odd denominator and periodicity from negative lower growth). Dependencies: padicCoordinateStep_numerator by induction on time, odd_denominator_padic_norm_le_one for rational-orbit closure, odd_denominator_padic_even_iff and binaryOdd for itinerary equality, rational_negative_liminf_eventuallyPeriodic and function extensionality for the final implication. No dimension identification is asserted. Oddness is essential (q=2, z=(2,0) already breaks one-step transport; q=2, z=(1,0) is outside the unit ball); arbitrary ambient field points are not assumed to have a residue itinerary. The unit-ball result is only for fixed odd-denominator representations; no general unit-ball closure or infinite coding theorem follows from it alone. The lower growth premise remains strict; rate zero is not covered. All six declarations are individually printed for audit. No new axioms or weakened premises; not locally elaborated.

[Candidate job 156383316552](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50680052040/job/156383316552) queued; raw log retrieval returned 404 BlobNotFound at 21:07:27 UTC. Recheck exact candidate CI before further Lean edits.

Focused review: retrieved STATUS, FORMALIZATION, Backlog, Lean root imports, Rational, Entropy, Symbolic, ParityCoding and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (eq:pair, thm:fiberdim, thm:subcritical, thm:product). Full manuscript/backlog and every imported module have not been exhaustively audited. Remaining: arbitrary unit-ball closure, representation of all rational 2-adic pairs in the actual orbit API, scalar transport, infinite coding and cylinder geometry, Hausdorff dimension and measure lower bound, comprehensive semantic audit, independent replay and lint. No discovery or conjecture attacks; main and manuscript unchanged.



### 20 December UTC / 20 December local — 2-adic parity verified; ambient branch transport candidate

Actual [job 156344520829](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50667721873/job/156344520829) raw logs confirm checkout of exact SHA `37f6784ded6acd59b449cc54db95537156493f17`, **2468 main build jobs**, six auxiliary audit jobs, **2417 declarations audited** (+5 generated-inclusive, not theorem count). Full audit succeeded 19:12:32 UTC, 20 December, allowlist [propext, Classical.choice, Quot.sound]. All three individually printed declarations odd_denominator_padic_norm, odd_denominator_padic_norm_le_one, odd_denominator_padic_even_iff are **V at that exact SHA**, superseding C below. Starting head e64d3511c7fbae6e04a6144ef1e06f61de641c49 differs only in the two audit documents (compare confirmed). Independent nanoda replay skipped; lake check-lint failed and lint skipped; no local replay.

New [candidate 1fed4e9](https://github.com/h2ocoder/colored-carry-geometry/commit/1fed4e9cd3cf5a0b5ead34fc0a6ce18650b337c5), +62/-0 in lean/ColoredCarry/Rational.lean only (compare confirmed). All new declarations **C, not V**:
```lean
noncomputable def padicNumeratorCoordinates (q : ℤ) (z : Point) : ℚ_[2] × ℚ_[2] :=
  ((z.1 : ℚ_[2]) / (q : ℚ_[2]), (z.2 : ℚ_[2]) / (q : ℚ_[2]))
noncomputable def padicCoordinateStep (z : ℚ_[2] × ℚ_[2]) : ℚ_[2] × ℚ_[2] :=
  if ‖z.1‖ < 1 then
    if ‖z.2‖ < 1 then (z.1 / 2, z.2 / 2)
    else (3*z.1 / 2, (3*z.2+1) / 2)
  else
    if ‖z.2‖ < 1 then ((3*z.1+1) / 2, 3*z.2 / 2)
    else ((3*z.1-1) / 2, (3*z.2-1) / 2)
private theorem padic_cleared_coordinate {q a b m c : ℤ}
    (hq : q ≠ 0) (h : 2*b = m*a+q*c) :
    ((m : ℚ_[2]) * ((a : ℚ_[2]) / (q : ℚ_[2])) + (c : ℚ_[2])) / 2 =
      (b : ℚ_[2]) / (q : ℚ_[2])
theorem padicCoordinateStep_numerator {q : ℤ} (hq : q % 2 = 1)
    (z : Point) :
    padicCoordinateStep (padicNumeratorCoordinates q z) =
      padicNumeratorCoordinates q (numeratorStep q z)
```
Proof source: manuscript eq:pair, thm:subcritical, prerequisite to thm:product. Dependency order: ambient field arithmetic and casts, cleared coordinate identity by field_simp, prior numerator_equations and odd_denominator_padic_even_iff, four parity cases. The definition on the whole field is only an ambient extension; do not identify it with a self-map of all of the 2-adic unit ball until closure is proved. Outside the unit ball the norm test is not a residue parity test (e.g. 1/2 has norm 2). Oddness is essential for transport: q=2, z=(2,0) represents (1,0), whose ambient step is (2,0), while the numerator step represents (1/2,0). Zero denominators cannot be cancelled. No new axioms or weakened premises. Not locally elaborated.

[Candidate job 156364315363](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50674011911/job/156364315363) in progress, raw logs returned 404 BlobNotFound at 20:10:17 UTC. Recheck exact candidate CI before further Lean changes.

Focused review of STATUS, FORMALIZATION, Backlog, Lean root imports, Rational, Entropy, Symbolic, ParityCoding and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (eq:pair, thm:fiberdim, thm:subcritical, thm:product). Remaining: arbitrary unit-ball closure, orbit/coding transport, scalar transport, infinite coding and cylinder geometry, Hausdorff dimension and measure lower bound, comprehensive semantic audit, independent replay and lint. Full manuscript/backlog and all imported modules have not been exhaustively audited in this pass. No discovery, no conjecture attacks, no main or manuscript changes.



### 20 December UTC / 20 December local — common odd denominator verified; 2-adic parity candidates

Actual [job 156323795548](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50661088424/job/156323795548) raw logs confirm checkout of exact SHA `988edc9b5c81a5f442d90183d9c88181aa5452c0`, **2468 main build jobs**, six auxiliary audit jobs, **2412 declarations audited** (12 more than the previous raw-log count of 2400, generated-inclusive, not theorem count). Full audit succeeded at 18:10:31 UTC on 20 December, all within [propext, Classical.choice, Quot.sound]. Both rational_padic_norm_le_one_iff and exists_common_odd_denominator are **V at that exact SHA**, superseding the candidate entry below; individual prints confirm the same allowlist. Initial head ac2e956333a8d70e679aeed4ef43f1ff05c6bdf4 differed only in the two audit documents (compare confirmed). Independent nanoda replay was skipped; lake check-lint failed and lint skipped. No local replay.

New [candidate 37f6784](https://github.com/h2ocoder/colored-carry-geometry/commit/37f6784ded6acd59b449cc54db95537156493f17), +32/-0 in lean/ColoredCarry/Rational.lean only (compare confirmed). All following are **C, not V**:
```lean
theorem odd_denominator_padic_norm {q : ℤ} (hq : q % 2 = 1) :
    ‖(q : ℚ_[2])‖ = 1
theorem odd_denominator_padic_norm_le_one {q : ℤ} (hq : q % 2 = 1)
    (a : ℤ) : ‖(a : ℚ_[2]) / (q : ℚ_[2])‖ ≤ 1
theorem odd_denominator_padic_even_iff {q : ℤ} (hq : q % 2 = 1)
    (a : ℤ) : ‖(a : ℚ_[2]) / (q : ℚ_[2])‖ < 1 ↔ a % 2 = 0
```
Proof source: manuscript thm:subcritical common odd-denominator and parity-selected numerator argument; also prerequisite to thm:product scalar transport. Dependency order: pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e PadicInt.norm_intCast_eq_padic_norm, PadicInt.norm_le_one, Padic.norm_intCast_lt_one_iff (source inspected), integer divisibility/parity via omega, le_antisymm; then norm_div and div_one. The norm-one denominator makes the fraction's norm identical to its numerator norm. Oddness implies nonzero denominator and is essential: q=2 has norm 1/2; a=1, q=2 gives norm 2, violating the unit-ball conclusion; a=q=2 gives norm 1 despite even numerator. Zero numerators are allowed. These tests do not yet construct the branch map on all 2-adic integer points or prove orbit/coding transport. No local elaboration.

[Candidate job 156344520829](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50667721873/job/156344520829) queued; raw log retrieval returned 404 BlobNotFound at 19:10:15 UTC. Recheck exact candidate CI before further Lean edits.

Focused review of STATUS, FORMALIZATION, Backlog, root imports, Rational, Entropy, Symbolic, ParityCoding and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (thm:fiberdim, thm:subcritical, thm:product). Remaining: actual 2-adic branch map and orbit/coding transport, full infinite coding and cylinder geometry, Hausdorff dimension and measure lower bound, scalar transport, comprehensive semantic audit, independent replay and lint. Critical dimension and complementary product manuscript unchanged; no discovery or conjecture attacks, no main change. The full manuscript and backlog have not been exhaustively audited.



### 20 December UTC / 20 December local — rational-coordinate transport verified; common 2-adic denominator candidates

Actual [job 156302365153](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50654225237/job/156302365153) raw logs confirm checkout of exact SHA `7b898f2f18af8e4f69a97282fea54a01bf48f2e7`, **2417 main build jobs**, six auxiliary audit jobs, **2400 declarations audited** (+9 generated-inclusive declarations, not theorem count). Full audit succeeded at 17:06:43 UTC, allowlist [propext, Classical.choice, Quot.sound]. Mark numeratorCoordinates, numeratorCoordinates_eq_iff, numeratorCoordinates_orbit_eq, numeratorCoordinates_parity_eq and numeratorCoordinates_code_eq **V at that exact SHA**, superseding C below; the four theorem-specific axiom prints are all within the same allowlist. Initial branch head bd8c0b409030b72618c51cc74e5aaa1d8de4a93e differs only in the two audit documents (compare confirmed). Nonfatal warnings; nanoda disabled/skipped; lake check-lint failed and lint skipped.

New [candidate 988edc9](https://github.com/h2ocoder/colored-carry-geometry/commit/988edc9b5c81a5f442d90183d9c88181aa5452c0), +61/-0 only in lean/ColoredCarry/Rational.lean (compare confirmed), adds PadicIntegers import and a local proof of primality of 2, not an axiom. Both declarations **C, not V**:
```lean
theorem rational_padic_norm_le_one_iff (x : ℚ) :
    ‖(x : ℚ_[2])‖ ≤ 1 ↔ ¬ (2 : ℕ) ∣ x.den
theorem exists_common_odd_denominator (x y : ℚ)
    (hx : ‖(x : ℚ_[2])‖ ≤ 1) (hy : ‖(y : ℚ_[2])‖ ≤ 1) :
    ∃ (q : ℤ) (z : Point), 0 < q ∧ q % 2 = 1 ∧
      numeratorCoordinates q z = (x,y)
```
Proof source: manuscript thm:subcritical common odd-denominator premise, also relevant to scalar thm:product. Pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e source inspected for PadicInt.isUnit_den, PadicInt.isUnit_iff, PadicInt.norm_natCast_lt_one_iff and Padic.norm_rat_le_one; the first equivalence follows from unit denominator vs norm strictly below one and the converse theorem. Common q is the product of reduced denominators, z consists of cross-multiplied numerators. Dependencies: preceding norm equivalence, Rat.pos, Rat.den_ne_zero, Rat.num_div_den, integer parity arithmetic, mul_pos, field_simp, ring. No minimality assumption on q; zero coordinates are allowed. Without the norm premise, x=1/2 is a counterexample to existence of an odd denominator, since 2a=q contradicts q odd. The denominator theorem refers to the reduced denominator, not arbitrary unreduced representations (1=2/2). It does not yet identify the branch map on PadicInt coordinates, prove coding onto the fiber, or establish the Hausdorff dimension. No local elaboration performed.

[Candidate job 156323795548](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50661088424/job/156323795548) queued for exact candidate SHA; raw log retrieval returned 404 BlobNotFound at 18:08:35 UTC. Recheck exact candidate CI before any further Lean edits.

Reviewed STATUS, FORMALIZATION, Backlog (focused sections), root imports, Rational and relevant declaration inventories of Entropy, Symbolic, ParityCoding, IntegralComplement, CompanionBound; manuscript thm:fiberdim, thm:subcritical and thm:product. Full manuscript semantic audit remains incomplete. Fiber dimension remains paper-only; full coding, cylinder sizes, measure lower bound and scalar/2-adic map transport remain gaps. Complementary product statement remains unchanged and its fixed odd-denominator scalar counterpart verified at prior checkpoints. No main changes or manuscript edits; discovery paused.



### 20 December UTC / 20 December local — odd-denominator compatibility verified; rational-coordinate transport candidates

Actual [job 156282532388](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50647891293/job/156282532388) raw logs confirm checkout of exact SHA `4f3594365ad2189663186239839833bcaa686161`, **2417 main build jobs**, six auxiliary audit jobs and **2391 declarations audited** (+10 including generated declarations, not theorem count), all within [propext, Classical.choice, Quot.sound]. Full audit succeeded at 16:07:20 UTC. Individual prints: odd_scale_emod_two (propext), numeratorStep_scale, numeratorOrbit_scale and numeratorOrbit_cross (standard allowlist). Mark all four **V at that exact SHA**, superseding C below; exact statements, dependencies and counterexample remain in preceding entry. Initial branch head a990254380090e184d5ab0a49f5717e141e95128 differs from built SHA only in the two audit documents (compare confirmed). Nonfatal warnings; nanoda skipped; lake check-lint failed, lint skipped.

New [candidate 7b898f2](https://github.com/h2ocoder/colored-carry-geometry/commit/7b898f2f18af8e4f69a97282fea54a01bf48f2e7), +87/-0 in lean/ColoredCarry/Rational.lean only (compare confirmed). All following are **C, not V**:
```lean
def numeratorCoordinates (q : ℤ) (z : Point) : ℚ × ℚ :=
  ((z.1 : ℚ) / (q : ℚ), (z.2 : ℚ) / (q : ℚ))
theorem numeratorCoordinates_eq_iff {q r : ℤ} (hq : q ≠ 0)
    (hr : r ≠ 0) (z w : Point) :
    numeratorCoordinates q z = numeratorCoordinates r w ↔
      (r*z.1,r*z.2) = (q*w.1,q*w.2)
theorem numeratorCoordinates_orbit_eq {q r : ℤ} (hq : q % 2 = 1)
    (hr : r % 2 = 1) (z w : Point)
    (h : numeratorCoordinates q z = numeratorCoordinates r w) (n : ℕ) :
    numeratorCoordinates q (numeratorOrbit q z n) =
      numeratorCoordinates r (numeratorOrbit r w n)
theorem numeratorCoordinates_parity_eq {q r : ℤ} (hq : q % 2 = 1)
    (hr : r % 2 = 1) (z w : Point)
    (h : numeratorCoordinates q z = numeratorCoordinates r w) :
    z.1 % 2 = w.1 % 2 ∧ z.2 % 2 = w.2 % 2
theorem numeratorCoordinates_code_eq {q r : ℤ} (hq : q % 2 = 1)
    (hr : r % 2 = 1) (z w : Point)
    (h : numeratorCoordinates q z = numeratorCoordinates r w) (n : ℕ) :
    binaryOdd (numeratorOrbit q z n) = binaryOdd (numeratorOrbit r w n)
```
Proof source: manuscript thm:subcritical common odd-denominator representation; relevant to thm:product but scalar transport separate. Dependencies: div_eq_div_iff, exact_mod_cast, Prod.ext, congrArg, mul_comm, omega, audited numeratorOrbit_cross, odd_scale_emod_two, binaryOdd. Nonzero denominators permit cross multiplication; odd denominators then permit coordinate parity comparison via the common denominator, and orbit transport follows by applying the audited cross theorem. Equality lemma genuinely needs nonzero denominators: q=0, r=1, z=(1,0), w=(0,0) has equal totalized rational coordinates (0,0), but unequal cross products. Oddness is required for branch transport; previous even-scaling counterexample applies. This proves representation independence only for explicitly given odd denominators, not yet an identification with the actual p-adic map F or that all rational 2-adic integers have such representations. No local elaboration performed.

[Candidate job 156302365153](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50654225237/job/156302365153) queued on exact candidate SHA; raw log request returned 404 BlobNotFound at 17:04:30 UTC. Recheck exact commit before further Lean edits.

Reviewed STATUS, FORMALIZATION, Backlog (focused sections), root imports, Rational and relevant portions of Entropy, Symbolic, ParityCoding, IntegralComplement, CompanionBound, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (thm:fiberdim, thm:subcritical, thm:product). Public Mathlib PadicIntegers and PadicNorm documentation consulted; no pinned proof of p-adic transport yet. Fiber dimension remains paper-only: full infinite coding, ultrametric cylinder diameters, uniform cylinder probability and measure bounds must be formalized. Complementary product remains verified on fixed odd-denominator scalar numerator lattices; no universal rational complement existence assertion. Remaining: candidate CI, actual rational/p-adic map transport, Hausdorff dimension, comprehensive semantic audit, independent replay and lint. Main and manuscript unchanged by this run; discovery paused.



### 20 December UTC / 20 December local — periodicity implication verified; odd-denominator representation candidates

Actual [job 156263318789](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50641765209/job/156263318789) raw logs verify checkout of exact SHA `2c57173ed20d6c1ef1c5e6e38226f841c2137604`: **2417 main build jobs**, six auxiliary audit jobs, **2381 declarations audited** (+3, declaration count rather than theorem count). Full audit succeeded at 15:10:34 UTC; allowlist [propext, Classical.choice, Quot.sound]. Individual prints confirm numerator_repeat_persists (propext only), rational_negative_liminf_eventuallyPeriodic and integer_nonperiodic_liminf_nonneg (standard allowlist). Mark all three **V at that exact SHA**, superseding C. Exact statements, proof sources, dependencies and limitations remain in the preceding entry. Compare confirms initial head c774b466d991a273d6fde071719e5f7edb75c2d2 differs from audited SHA only in STATUS and FORMALIZATION. No push CI run on the documentation-only head. Nonfatal warnings remain; independent nanoda replay disabled; lake check-lint failed and lint skipped.

New [candidate 4f35943](https://github.com/h2ocoder/colored-carry-geometry/commit/4f3594365ad2189663186239839833bcaa686161), +63/-0 only in lean/ColoredCarry/Rational.lean (compare confirmed). All four are **C, not V**. Exact statements:
```lean
theorem odd_scale_emod_two (k a : ℤ) (hk : k % 2 = 1) :
    (k*a) % 2 = a % 2
theorem numeratorStep_scale {q k : ℤ} (hq : q % 2 = 1)
    (hk : k % 2 = 1) (z : Point) :
    numeratorStep (k*q) (k*z.1,k*z.2) =
      (k*(numeratorStep q z).1,k*(numeratorStep q z).2)
theorem numeratorOrbit_scale {q k : ℤ} (hq : q % 2 = 1)
    (hk : k % 2 = 1) (z : Point) (n : ℕ) :
    numeratorOrbit (k*q) (k*z.1,k*z.2) n =
      (k*(numeratorOrbit q z n).1,k*(numeratorOrbit q z n).2)
theorem numeratorOrbit_cross {q r : ℤ} (hq : q % 2 = 1)
    (hr : r % 2 = 1) (z w : Point)
    (h : (r*z.1,r*z.2) = (q*w.1,q*w.2)) (n : ℕ) :
    (r*(numeratorOrbit q z n).1,r*(numeratorOrbit q z n).2) =
      (q*(numeratorOrbit r w n).1,q*(numeratorOrbit r w n).2)
```
Proof source: manuscript thm:subcritical rational-lattice representation (also relevant to thm:product, though scalar transport remains separate). Dependencies: Int.mul_emod, Int.emod_emod, numerator_equations, binaryOdd, multiplier, integer congrArg, Prod.ext, nlinarith, numeratorOrbit recursion, mul_comm. Odd multiplication preserves residues mod 2, so the same affine branch is selected; compare cleared equations after multiplying by k; induct on time; use common odd denominator qr for the cross-product statement. No new mathematical assumption; no local elaboration. Both original denominator and rescaling must be odd; e.g. q=1, k=2, z=(1,0) gives numeratorStep 2 (2,0)=(1,0) but twice numeratorStep 1 (1,0)=(4,0). Odd q and r are nonzero, so cross multiplication characterizes equality of rational coordinate representations, but this characterization as a map on rational or p-adic coordinates and the corresponding parity itinerary still need explicit formal transport. No claim about all of Q∩Z₂ yet, or actual Hausdorff dimension.

[Candidate job 156282532388](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50647891293/job/156282532388) in_progress; actual raw log fetch returned 404 BlobNotFound at 16:05:25 UTC. Recheck exact-commit build and full audit before additional source edits.

Focused review of STATUS, FORMALIZATION, Backlog, root imports, Rational, Entropy, Symbolic, ParityCoding, IntegralComplement, CompanionBound and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (thm:fiberdim, thm:subcritical, thm:product). The dimension identity is still paper-only, requiring full prefix coding onto the fiber, ambient cylinder diameters, exact counts and consistent probability measure lower bound. Public Mathlib PadicIntegers documentation confirms the norm-bounded subtype representation, but not a pinned API proof or the odd-denominator characterization. Complementary product theorem still has a verified fixed odd-denominator scalar numerator formulation; no new existence or no-cycle assertion. Remaining: candidate CI, rational/p-adic and scalar representation transport, Hausdorff dimension, independent replay, lint and comprehensive semantic audit. Main and manuscript unchanged by this run; discovery paused.




### 20 December UTC / 20 December local — normalized lower exponent verified; periodicity bridge candidates

Actual [job 156244746281](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50635838218/job/156244746281) raw logs verify checkout of exact SHA `7de2191bec2365bd78f67b458ca8cb18fab00cb7`: **2417 main build jobs**, six auxiliary audit jobs, **2378 declarations audited** (+9 including generated declarations, not a theorem count). Full audit succeeded at 14:15:50 UTC; allowlist [propext, Classical.choice, Quot.sound]. Individual prints for oddCount_le_index, normalizedLogRate_bounds and subcritical_iff_liminf_normalizedLogRate agree. Mark these and the normalizedLogRate definition **V at that exact SHA**, superseding C. Exact statements, dependencies and limitations remain in preceding entry. Starting head 675652eb1edc865a2dbe88b3e0008cc79793cc14 differs only in STATUS and FORMALIZATION (compare confirmed). Nonfatal warnings, nanoda skipped, lake check-lint failed and lint skipped.

New [candidate 2c57173](https://github.com/h2ocoder/colored-carry-geometry/commit/2c57173ed20d6c1ef1c5e6e38226f841c2137604), +37/-0 only in lean/ColoredCarry/Rational.lean. **C, not V**, exact statements:
```lean
theorem numerator_repeat_persists {q : ℤ} {z : Point} {i j : ℕ}
    (h : numeratorOrbit q z i = numeratorOrbit q z j) (t : ℕ) :
    numeratorOrbit q z (i+t) = numeratorOrbit q z (j+t)
theorem rational_negative_liminf_eventuallyPeriodic {q : ℤ}
    (hq : q % 2 = 1) (z : Point)
    (h : Filter.liminf
      (normalizedLogRate (fun i => binaryOdd (numeratorOrbit q z i)))
      Filter.atTop < 0) :
    ∃ i j : ℕ, i < j ∧
      ∀ t : ℕ, numeratorOrbit q z (i+t) = numeratorOrbit q z (j+t)
theorem integer_nonperiodic_liminf_nonneg (z : Point)
    (h : ¬ EventuallyPeriodic z) :
    0 ≤ Filter.liminf (normalizedLogRate (code z)) Filter.atTop
```
Proof source: manuscript thm:subcritical and thm:fiberdim growth identity. Deterministic repeat propagation by induction and congrArg numeratorStep; negative liminf implies existing Subcritical by the newly audited equivalence; apply rational_subcritical_repeat and propagate; integral conclusion is contrapositive of subcritical_eventuallyPeriodic. Dependencies: numeratorOrbit, numeratorStep, congrArg, rational_subcritical_repeat, subcritical_iff_liminf_normalizedLogRate, EventuallyPeriodic, code, subcritical_eventuallyPeriodic, linear real order. No new mathematical hypothesis, no local elaboration. Repeat propagation itself requires no parity premise, but the rational implication retains q odd (nonzero and exact branch division). Strict negative rate required; at zero, these results give no periodicity. The numerator representation is not yet a formal definition/transport for every point in Q∩Z_2. No assertion of actual Hausdorff dimension, no existence of rational complement, no divergence or cycle exclusion. The existing dimension theorem remains paper-only; no analytic hypothesis introduced as axiom.

[Candidate job 156263318789](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50641765209/job/156263318789) in_progress, actual raw log fetch returned 404 BlobNotFound at 15:08:49 UTC. Recheck exact-commit build and full axiom audit before further source edits.

Focused review of STATUS, Backlog, FORMALIZATION, root imports, Entropy, Rational, Symbolic, ParityCoding, IntegralComplement, CompanionBound, PolynomialResidue and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (thm:fiberdim, thm:subcritical, thm:product). The dimension proof still requires full prefix coding, ambient ultrametric cylinders, exact counts, cover upper bound and probability mass lower bound; current public Mathlib HausdorffDimension docs identify dimH and the Hausdorff-measure characterization, not a verified proof for these fibers or a pinned API check. Complementary product relies on fixed positive odd denominator lattices, strict descent of positive integer products and parity injectivity; manuscript preserved. Remaining: actual candidate CI, rational-coordinate transport, Hausdorff dimension theorem, independent kernel replay, lint and comprehensive semantic audit. No discovery, no manuscript edits, main unchanged by this run.



### 20 December UTC / 20 December local — quantified deficit verified; normalized lower exponent candidate

Actual [job 156225344632](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50629662568/job/156225344632) raw logs verified checkout of exact SHA `37347fdf8c98af5acb31648d6c902ec27e3f7b96`: **2417 main build jobs**, six auxiliary audit jobs, **2369 declarations audited** (+5 including generated declarations, not a theorem count). All within [propext, Classical.choice, Quot.sound]; full audit succeeded at 13:15:32 UTC. Individual axiom prints agree. Mark adjusted_tilt_pos, exists_adjusted_tilt_lt and subcritical_iff_linear_log_deficit **V at that exact SHA**, superseding earlier C status. Exact statements, dependencies and limitations remain in the preceding entry. Starting head 54ee3e2ce34acca3ce91c4f1aaacb4c3b16d4114 differs from that audited SHA only in the two audit documents (compare confirmed). Nonfatal linter/deprecation warnings; nanoda skipped; lake check-lint failed and lint was skipped.

New [candidate 7de2191](https://github.com/h2ocoder/colored-carry-geometry/commit/7de2191bec2365bd78f67b458ca8cb18fab00cb7), 83 added lines, no deletions, only lean/ColoredCarry/Entropy.lean. All following are **C, not V**, exact statements:
```lean
theorem oddCount_le_index (w : ℕ → Bool) (n : ℕ) : oddCount w n ≤ n
noncomputable def normalizedLogRate (w : ℕ → Bool) (n : ℕ) : ℝ :=
  ((oddCount w n : ℝ) * Real.log 3 - (n : ℝ) * Real.log 2) / (n : ℝ)
theorem normalizedLogRate_bounds (w : ℕ → Bool) (n : ℕ) :
    -Real.log 2 ≤ normalizedLogRate w n ∧ normalizedLogRate w n ≤ Real.log 3
theorem subcritical_iff_liminf_normalizedLogRate (w : ℕ → Bool) :
    Subcritical w ↔ Filter.liminf (normalizedLogRate w) Filter.atTop < 0
```
Proof source: sec:entropy, thm:fiberdim growth identity and the integer formulation after thm:subcritical. Prefix bound by Boolean induction. Uniform real bounds use nonnegative log(2), log(3), and 0≤s_n≤n; handle n=0 separately. These bounds explicitly justify real filter liminf boundedness/coboundedness. Forward implication from audited fixed linear deficit uses arbitrarily late witnesses n≥max(N,1) to divide by n, then frequently ≤ -ε implies liminf ≤ -ε. Reverse chooses ε=-liminf/2>0; frequently below -ε yields arbitrarily late linear deficits by positive multiplication. Dependencies: oddCount, Nat.cast, Real.log_nonneg, positive division inequalities, Filter.isBoundedUnder_of_eventually_ge, Filter.isCoboundedUnder_ge_of_eventually_le, Filter.frequently_atTop, Filter.liminf_le_of_frequently_le, Filter.frequently_lt_of_liminf_lt, subcritical_iff_linear_log_deficit, omega and linarith. Checked relevant source and dual attributes in Mathlib/Order/LiminfLimsup.lean, Mathlib/Order/Filter/IsBounded.lean and Mathlib/Order/Filter/AtTopBot/Basic.lean at pinned c55e6e786f49471c72fbddbec5415808896aec1e; local elaboration not performed. Zero term defined by totalized real division, excluded from all divisions in proof by n≥1; a finite initial term cannot affect atTop. Fixed strict gap is essential; e.g. S_n=-1 for n≥1 gives lower normalized exponent 0 despite unboundedly many negative values. No equivalence at critical equality and no divergence result. The exponent is not yet identified in Lean with actual Hausdorff dimension: coding onto the full fiber, its ultrametric cylinder diameters, counting, and measure lower bound still required.

[Candidate job 156244746281](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50635838218/job/156244746281) in_progress, actual raw log returned 404 BlobNotFound at 14:12:55 UTC. Recheck exact commit build and full axiom audit before further edits.

Focused review of STATUS, Backlog, FORMALIZATION, root imports, Entropy, Rational, Symbolic, IntegralComplement, CompanionBound, ParityCoding, PolynomialResidue and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9, including thm:fiberdim, thm:subcritical and thm:product. Manuscript dimension proof requires full coding and uniform cylinder probability, not merely a finite count. Complementary product proof relies on fixed positive odd denominators, discreteness and strict descent for both nonrepeating orbits, plus parity injectivity when one repeats; no new claim or premise change. No manuscript edits or discovery. Remaining: actual candidate CI, identification of growth exponent with fiber dimension and full Hausdorff dimension formalization, rational representation bridge, comprehensive semantic claim audit, independent replay and lint. Main unchanged by this run.


### 20 December UTC / 20 December local — finite log bridge verified; quantified negative growth candidates

Actual [job 156205603577](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50623309161/job/156205603577) raw logs verified checkout of exact SHA `a64345fbc999217d595ee8ce90fab59ee643c13a`, 2417 main build jobs, six auxiliary audit jobs, **2364 audited declarations** (+2, not a theorem count), all within [propext, Classical.choice, Quot.sound]. Audit succeeded at 12:13:25 UTC. Individual axiom prints confirm `adjusted_log` and `adjusted_power_lt_iff_log`; mark **V at that exact SHA**, superseding candidate status. Exact statements, proof sources, dependencies and zero-threshold limitations remain in preceding entry. Initial head 7a321d475e4ab07a2ff355ad28e4c7e81e36757f differs only in STATUS and FORMALIZATION (compare confirmed). Nonfatal existing linter/deprecation warnings; no independent kernel replay or lint pass.

New [candidate 37347fd](https://github.com/h2ocoder/colored-carry-geometry/commit/37347fdf8c98af5acb31648d6c902ec27e3f7b96), only Entropy.lean, adds the following declarations, **C pending actual full audit**:
```lean
theorem adjusted_tilt_pos (K : ℕ) (hK : 0 < K) :
    0 < Real.log ((K : ℝ) + 1) - Real.log (K : ℝ)
theorem exists_adjusted_tilt_lt (ε : ℝ) (hε : 0 < ε) :
    ∃ K : ℕ, 0 < K ∧
      Real.log ((K : ℝ) + 1) - Real.log (K : ℝ) < ε
theorem subcritical_iff_linear_log_deficit (w : ℕ → Bool) :
    Subcritical w ↔ ∃ ε : ℝ, 0 < ε ∧ ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧
      (oddCount w n : ℝ) * Real.log 3 - (n : ℝ) * Real.log 2 <
        -(n : ℝ) * ε
```
Proof source: manuscript sec:entropy, integer formulation immediately after thm:subcritical. Strict positivity by monotonicity of log; smallness via log(1+1/K) ≤ 1/K and Archimedean choice K>1/ε. Forward implication uses C=1 in the audited finite logarithm bridge. Reverse chooses tilt < ε/2 and L>log(C)/(ε/2), then a witness n≥max(N,L); C=0 handled separately by positivity of (2K)^N. Dependencies: Real.log_lt_log_iff, Real.log_div, Real.log_le_sub_one_of_pos, exists_nat_gt, div_lt_iff₀, adjusted_power_lt_iff_log, Subcritical, positivity, casts, field_simp, linarith; log and Archimedean signatures checked at pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e. K must be positive; at K=0 the formal log difference is 0, not positive. The fixed ε must be strictly positive and independent of N; a merely negative S_n at arbitrary late times is insufficient (the numerical sequence S_n=-1 has normalized lower rate zero). This is the quantified negative linear rate criterion, not yet a theorem about Filter.liminf, nor a Hausdorff dimension statement. The latter still requires a bounded normalized odd-count sequence, the exact 2-adic coding metric/cylinders and a measure lower bound. No equality-at-critical or divergence conclusion.

[Candidate job 156225344632](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50629662568/job/156225344632), C, not V; latest workflow in_progress; actual job log unavailable (404 BlobNotFound at 13:12:42 UTC). Recheck exact commit build and full axiom audit before further edits.

Focused review of STATUS, Backlog, FORMALIZATION, root imports, Entropy, Rational, Symbolic, IntegralComplement, CompanionBound, ParityCoding, PolynomialResidue, audit entry point/workflow and manuscript (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9: thm:fiberdim, thm:subcritical and thm:product). The complementary proof uses fixed odd denominator numerator lattices, local finiteness, strict descent for large states, and parity injectivity; no global rationality assumption. No new manuscript edits, no discovery, no source admissions. Full corpus semantic inventory remains incomplete; no local Lean elaboration. Remaining: actual candidate CI, normalized liminf equivalence, Hausdorff dimension formula, audit of rational representation bridge and other existing claims, independent kernel replay and lint. Main unchanged by this run.


### 20 December UTC / 20 December local — subset-product verified; finite logarithmic bridge candidates

Actual [job 156187152802](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50617392964/job/156187152802) raw logs checked out exact SHA `a3fb7c75602e26d9962eda89ee3a3ca759a19763` and passed: **2398 main build jobs**, six auxiliary audit jobs, **2362 audited declarations** (+13, including generated declarations; not a theorem count). All within [propext, Classical.choice, Quot.sound]; audit completed 11:11:34 UTC. Individual axiom prints agree. Mark edgePolynomialProduct, edgePolynomialEval_product, edgeMaskWeights_nonneg and edgePolynomialProduct_reduced_constant_ordinal **V at that exact SHA**; exact statements, dependencies, proof sources and limitations in preceding entry remain. Starting head 303d1929895c8e521e61fb7bc924caea9673ffd8 differed only in STATUS and FORMALIZATION (compare confirmed). The explicit polynomial counting correspondence is now audited; it counts indexed subsets, not primitive cycles.

New [candidate source a64345f](https://github.com/h2ocoder/colored-carry-geometry/commit/a64345fbc999217d595ee8ce90fab59ee643c13a), +42/-4 only in lean/ColoredCarry/Entropy.lean, including updated introductory comment and explicit Mathlib imports. **C, not V**, exact statements:
```lean
theorem adjusted_log (K : ℕ) (w : ℕ → Bool) (n : ℕ) :
    Real.log (adjusted K w n : ℝ) =
      (n : ℝ) * Real.log ((K : ℝ) + 1) +
        (oddCount w n : ℝ) * Real.log 3
theorem adjusted_power_lt_iff_log (K C n : ℕ) (w : ℕ → Bool)
    (hK : 0 < K) (hC : 0 < C) :
    C * adjusted K w n < (2*K)^n ↔
      Real.log (C : ℝ) +
        ((oddCount w n : ℝ) * Real.log 3 - (n : ℝ) * Real.log 2) +
        (n : ℝ) * (Real.log ((K : ℝ) + 1) - Real.log (K : ℝ)) < 0
```
Proof source: integer formulation paragraph after manuscript thm:subcritical in sec:entropy, with S_n = s_n log 3 - n log 2. Expand adjusted_eq, use real log multiplication/power identities, transfer positive natural inequalities by casts and strict monotonicity of log, then rearrange. Dependencies: adjusted_eq, adjusted_pos, Real.log_mul, Real.log_pow, Real.log_lt_log_iff, positivity, norm_cast, linarith; log signatures checked in pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e. The positive threshold C is required for the log inequality: C=0,K=1,n=1,w(0)=true makes the natural inequality true but the displayed log inequality false because Lean log 0 = 0. C=0 in Subcritical is trivial with K>0, to be discharged separately. K=0 is excluded by the existing Subcritical definition. These statements are finite identities, not yet an equivalence to a negative liminf or Hausdorff dimension; neither equality at critical dimension nor divergence is addressed. Next dependency: prove the positive tilt can be chosen arbitrarily small, then prove both directions of the strict negative lower growth exponent equivalence with explicit quantifiers and a separate dimension proof. No new assumptions or source admissions.

[Candidate job 156205603577](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50623309161/job/156205603577) in progress; actual raw logs returned 404 BlobNotFound at 12:10:50 UTC. Recheck actual exact-commit build and axiom audit before further proof edits.

Reread current STATUS, Backlog, FORMALIZATION, root imports, Entropy, PolynomialResidue, Rational, Symbolic, IntegralComplement, CompanionBound and ParityCoding, and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 focused on thm:fiberdim, thm:subcritical and thm:product. Five supporting modules had no line-leading proof-admission/axiom matches; this is not exhaustive semantic audit. Complementary product paper proof relies on fixed odd denominators, escape from local finiteness for nonrepeating rational orbits, and parity-code uniqueness (existing complementary_both_periodic in ParityCoding); unchanged. Dimension upper bound uses cylinders, lower bound requires a probability measure and mass distribution, not yet formalized. No local elaboration, independent kernel replay, lint or complete corpus audit. Main and manuscript unchanged; discovery paused.

### 20 December UTC / 20 December local — quotient equivalence verified; explicit subset-product bridge candidate

Actual [job 156170081501](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50611953846/job/156170081501) raw logs checked out exact SHA `0b5490f2a9287f626b2a597aa027fc1d2d21b77e` and passed: **2398 main build jobs**, six auxiliary audit jobs, **2349 declarations** (+5, not a theorem count), all within [propext, Classical.choice, Quot.sound]; audit success 10:14:52 UTC. The three individual axiom prints agree. Mark edgePolynomialEval_ker_le_period, edgePolynomialQuotientEval_injective and edgePolynomialQuotientEquiv **V at that exact SHA**, superseding failed/pending status. Exact statements and proof sources are in preceding entries; correct dependency is RingHom.lift_injective_of_ker_le_ideal. Positive modulus remains essential. Starting head 251d94e2844525c00bf80706e6ecd3c9df71c44a differs only in STATUS and FORMALIZATION (compare confirmed). Warnings: letI style, deprecated coeff_single_apply, Node 20 action runtime.

New [candidate source a3fb7c7](https://github.com/h2ocoder/colored-carry-geometry/commit/a3fb7c75602e26d9962eda89ee3a3ca759a19763), +55/-1 only in PolynomialResidue.lean (one stale comment updated). **C, not V** exact statements:
```lean
noncomputable def edgePolynomialProduct : List ℤ → Polynomial ℤ
  | [] => 1
  | x :: a => edgePolynomialProduct a * (1 + Polynomial.X ^ x.toNat)
theorem edgePolynomialEval_product (m : ℕ) (a : List ℤ)
    (ha : ∀ x ∈ a, 0 ≤ x) :
    edgePolynomialEval m (edgePolynomialProduct a) = edgeResidueProduct m a
theorem edgeMaskWeights_nonneg (b : List Bool) (j : ℕ) :
    ∀ x ∈ edgeMaskWeights j b, 0 ≤ x
theorem edgePolynomialProduct_reduced_constant_ordinal (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (Polynomial.modByMonic
      (edgePolynomialProduct (edgeMaskWeights 0 (colorBinaryMask v)))
      ((Polynomial.X : Polynomial ℤ) ^ (colorDenom v).natAbs - 1)).coeff 0 =
      ((edgeOrdinalZeroResidueSubsets v).card : ℤ)
```
Proof source: computational form immediately after manuscript cor:count. Induction on the list and ring homomorphism laws send each 1+X^h to one plus the corresponding residue basis vector. The nonnegative premise is discharged for the actual carry weights by induction and positivity. Monic reduction and the already audited ordinal-subset coefficient theorem identify the exact reduced constant with Z_w. Dependencies: edgePolynomialEval_X_pow, map_mul, map_add, map_one, Int.toNat_of_nonneg, Int.cast_natCast, edgeMaskWeights, List.mem_cons, edgePolynomialEval_reduced_constant, edgeResidueProduct_modulus_pos, edgeResidueProduct_zero_coeff_ordinal. For negative arbitrary weights toNat truncates: m=3, a=[-1] gives polynomial 2 but residue product 1+e_2; no assertion for negative weights. At m=0 monic reduction does not give a finite cyclic representative; the actual positive odd-count premise ensures modulus positive. Indexed subsets count multiplicities, not primitive cycles. No local elaboration; proof candidate only. [Candidate job 156187152802](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50617392964/job/156187152802) in progress; actual raw logs returned 404 BlobNotFound at 11:09:45 UTC. Recheck exact commit build and full audit before any new work.

Focused reread of STATUS, Backlog, FORMALIZATION, root imports, pinned manifest, PolynomialResidue, Entropy, Rational, Symbolic and manuscript cor:count (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Not exhaustive corpus semantic audit. Remaining: subset-product CI, analytic formalization with verified assumptions only, comprehensive semantic audit, independent kernel replay and lint. Main and manuscript untouched; critical dimension and complementary product preserved. Discovery paused.

### 20 December UTC / 20 December local — quotient equivalence CI namespace repair

Actual [failed job 156149822558](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50605512605/job/156149822558) checked out exact source SHA `065a512bfc8883280040da8a91ef1167567ee62f`. At 09:07:33 UTC, PolynomialResidue.lean:204:8 failed with unknown constant Ideal.Quotient.lift_injective_of_ker_le_ideal; lake build failed and the full audit did not execute. The individual print for edgePolynomialEval_ker_le_period reports only propext, Classical.choice, Quot.sound, but the prints for edgePolynomialQuotientEval_injective and edgePolynomialQuotientEquiv include sorryAx from failed elaboration and downstream dependency (not an explicit admission). All three remain C (failed build), not V. Last successful [job 156132456281](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50599977391/job/156132456281) raw logs rechecked: exact audited source cad6c1b010e8168f56cfbc15b076af18619bc77a, 2398 main build jobs, 2344 audited declarations (not a theorem count), all within [propext, Classical.choice, Quot.sound] at 08:09:15 UTC.

[Repair source 0b5490f](https://github.com/h2ocoder/colored-carry-geometry/commit/0b5490f2a9287f626b2a597aa027fc1d2d21b77e), +1/-1 only in lean/ColoredCarry/PolynomialResidue.lean (compare confirmed): replace the incorrect namespace with RingHom.lift_injective_of_ker_le_ideal. The exact signature in [pinned Mathlib Operations.lean](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/RingTheory/Ideal/Quotient/Operations.lean) was fetched and checked: explicit ideal I, implicit f, explicit annihilation proof H and kernel containment hI. No statements or hypotheses changed; exact statements, proof source, dependency lists (with corrected lemma namespace), and positive-modulus limitation are in the preceding entry. [Repair job 156170081501](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50611953846/job/156170081501) in progress; actual raw log fetch returned 404 BlobNotFound at 10:13:34 UTC. No promotion until exact-commit build and full audit succeed.

Focused reread of STATUS, Backlog, FORMALIZATION, root imports, pinned manifest, PolynomialResidue, Entropy, Rational, Symbolic and manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Starting head 206dc27e9dea3c416f8fb178c29758c60e01f44c differed from failed source only in STATUS and FORMALIZATION (compare confirmed). No line-leading source admissions found in the supporting modules checked; not an exhaustive semantic audit. No local elaboration or independent kernel replay. Main and manuscript untouched; critical dimension and complementary product preserved. Remaining: exact repair CI and audit, explicit polynomial subset-product bridge, analytic formalization, exhaustive semantic audit, independent replay and lint. Discovery paused.

### 20 December UTC / 20 December local — monic remainder verified; quotient ring equivalence candidates

Actual [job 156132456281](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50599977391/job/156132456281) checked out exact source SHA `cad6c1b010e8168f56cfbc15b076af18619bc77a` and passed: **2398 main build jobs**, six auxiliary audit jobs, **2344 declarations** (+4, not a theorem count), all within [propext, Classical.choice, Quot.sound]; full audit completed at 08:09:15 UTC. The three individual axiom prints agree. Mark edgePolynomialRemainder_support_lt, edgePolynomialEval_remainder, edgePolynomialEval_reduced_constant **V at that exact SHA**, superseding pending status; exact statements, dependencies and limitations in preceding entry remain. Nonfatal warnings include deprecated coeff_single_apply and tactic suggestions. Starting head c2b4a2f7f2b699dd2c705e5e3c8158544c2c40d8 differed from audited source only in STATUS and FORMALIZATION (compare confirmed).

New [candidate source 065a512](https://github.com/h2ocoder/colored-carry-geometry/commit/065a512bfc8883280040da8a91ef1167567ee62f) adds 45 lines without deletions, only PolynomialResidue.lean. **C, not V**, exact statements:
```lean
theorem edgePolynomialEval_ker_le_period (m : ℕ) (hm : 0 < m) :
    RingHom.ker (edgePolynomialEval m) ≤
      Ideal.span {((Polynomial.X : Polynomial ℤ) ^ m - (1 : Polynomial ℤ))}
theorem edgePolynomialQuotientEval_injective (m : ℕ) (hm : 0 < m) :
    Function.Injective (edgePolynomialQuotientEval m)
noncomputable def edgePolynomialQuotientEquiv (m : ℕ) (hm : 0 < m) :
    (Polynomial ℤ ⧸ Ideal.span {((Polynomial.X : Polynomial ℤ) ^ m - (1 : Polynomial ℤ))}) ≃+*
      AddMonoidAlgebra ℤ (ZMod m)
```
Proof source: manuscript computational form after cor:count and its polynomial/residue interpretation. If evaluation vanishes then the monic remainder evaluates to zero. For k<m, coefficient recovery forces its kth coefficient to vanish; for k≥m the verified support bound gives the same result. Polynomial extensionality gives remainder zero and monic division implies divisibility by the period polynomial. Kernel inclusion yields quotient injectivity; previously verified surjectivity gives a ring equivalence via RingEquiv.ofBijective on the actual evaluation map. Dependencies: edgePolynomialRemainder_support_lt, edgePolynomialEval_remainder, edgePolynomialEval_coeff_of_support_lt, RingHom.mem_ker, Polynomial.ext, Polynomial.mem_support_iff, Ideal.mem_span_singleton, Polynomial.modByMonic_eq_zero_iff_dvd, Polynomial.monic_X_pow_sub_one, Ideal.Quotient.lift_injective_of_ker_le_ideal, edgePolynomialQuotientEval_surjective, RingEquiv.ofBijective. The positive modulus is retained throughout; at m=0 evaluation cannot hit the negative-exponent basis elements, so the claimed natural evaluation equivalence is not valid there. No primitive-cycle claim. Explicit evaluation of the subset-product polynomial and identification of its reduced constant coefficient with Z_w remain separate obligations; the ring equivalence is not yet V.

Pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e Div, Ideal/Quotient/Defs, Basic, Operations, Polynomial/Quotient and Ring/Equiv sources checked; public API documentation also consulted. No local elaboration. [Candidate job 156149822558](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50605512605/job/156149822558) in progress; actual raw log retrieval returned 404 BlobNotFound at 09:06:42 UTC. Recheck exact commit build and full audit before further edits.

Focused reread of STATUS, Backlog, FORMALIZATION, root imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 around cor:count, PolynomialResidue, Entropy, Rational, Symbolic and pinned manifest. No explicit line-leading admissions in those Lean modules; this is not an exhaustive semantic audit. Main and manuscript untouched; critical dimension and complementary product preserved. Independent kernel replay, lint, analytic bridges and full corpus audit outstanding. Discovery paused.

### 20 December UTC / 20 December local — coefficient recovery verified; monic remainder candidates

Actual [job 156117353807](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50595124323/job/156117353807) for exact source SHA `4a9d4ea1d93406a65218db84265e788dad4ecfe1` succeeded: **2398 main build jobs**, six auxiliary audit jobs, **2340 declarations** (+3, not a theorem count), all within [propext, Classical.choice, Quot.sound]; full audit success at 07:14:36 UTC. The three individual axiom prints agree. Mark edgePolynomialEval_monomial, edgePolynomialEval_sum and edgePolynomialEval_coeff_of_support_lt **V at that exact SHA**, superseding earlier failure/pending entries; statements, limitations and corrected dependencies in preceding entries remain. Nonfatal warnings include deprecated coeff_single_apply and a tactic suggestion; lint not completed. Starting head c9fc2cc1bb505b744ef1b60368e0d79a0dc2db06 differed from audited source only by the two audit documents (compare confirmed).

New [candidate source cad6c1b](https://github.com/h2ocoder/colored-carry-geometry/commit/cad6c1b010e8168f56cfbc15b076af18619bc77a) adds three declarations in PolynomialResidue.lean and explicit Mathlib division/support imports. **C, not V** exact statements:
```lean
theorem edgePolynomialRemainder_support_lt (m : ℕ) (hm : 0 < m)
    (p : Polynomial ℤ) :
    ∀ n ∈ (Polynomial.modByMonic p ((Polynomial.X : Polynomial ℤ) ^ m - 1)).support,
      n < m
theorem edgePolynomialEval_remainder (m : ℕ) (p : Polynomial ℤ) :
    edgePolynomialEval m (Polynomial.modByMonic p ((Polynomial.X : Polynomial ℤ) ^ m - 1)) =
      edgePolynomialEval m p
theorem edgePolynomialEval_reduced_constant (m : ℕ) (hm : 0 < m)
    (p : Polynomial ℤ) :
    (edgePolynomialEval m p).coeff 0 =
      (Polynomial.modByMonic p ((Polynomial.X : Polynomial ℤ) ^ m - 1)).coeff 0
```
Proof source: computational form after manuscript cor:count. The period polynomial has degree m and is monic for m>0. Monic remainder has smaller degree, hence all support indices <m; the division identity and edgePolynomialEval_period give evaluation invariance (even at m=0, where the remainder is unchanged). Previously verified coefficient recovery then gives the reduced constant. Dependencies: Polynomial.natDegree_X_pow_sub_C, natDegree_one, monic_X_pow_sub_one, natDegree_modByMonic_lt, le_natDegree_of_mem_supp, modByMonic_add_div, map_add, map_mul, edgePolynomialEval_period, edgePolynomialEval_coeff_of_support_lt. Positive modulus is necessary for the support bound (m=0, p=1 gives support {0}); raw constant is not invariant under reduction (m=3, p=1+X^3). No claim of primitive cycles or scalar descent. Quotient injectivity, ring equivalence and explicit polynomial subset-product correspondence remain open as formalization tasks. Mathlib Div, Monic and Degree/Operations checked at pinned c55e6e786f49471c72fbddbec5415808896aec1e; support lemma also checked in public API docs, no local elaboration.

[Candidate job 156132456281](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50599977391/job/156132456281) queued; actual log retrieval returned 404 BlobNotFound at 08:07:23 UTC. Recheck exact commit build and full audit before new work. Focused reread of STATUS, Backlog, FORMALIZATION, root imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 around cor:count, PolynomialResidue, Entropy, Rational, Symbolic and pinned manifest. No explicit line-leading proof admissions in these modules; not exhaustive semantic audit. Main and manuscript untouched; critical dimension and complementary product preserved. Independent kernel replay, lint, analytic bridges and full corpus audit outstanding. Discovery paused.

### 20 December UTC / 20 December local — reduced coefficient CI repair

Actual [failed job 156101433282](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50589931343/job/156101433282) checked out exact source SHA `d43a9ce02cf3b01e1acd0bc81e78e099d8bd43ce`. At 06:15:02 UTC, PolynomialResidue.lean:86:44 failed to rewrite `Polynomial.C ↑?n` against `Polynomial.C c` (c : ℤ); lake build failed and full axiom audit did not run. The individual prints for edgePolynomialEval_monomial, edgePolynomialEval_sum and edgePolynomialEval_coeff_of_support_lt reported sorryAx from failed elaboration and downstream dependency, **not** an explicit source admission. All three remain C (failed build), not V. No new axioms allowed. Last successful [job 156083994790](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50584282743/job/156083994790) raw logs rechecked: exact audited source c200af1946713d1a81d28ab6195368ce79ea9334, 2398 main build jobs, six audit jobs, 2337 declarations within [propext, Classical.choice, Quot.sound] at 05:09:25 UTC.

Targeted [repair 4a9d4ea](https://github.com/h2ocoder/colored-carry-geometry/commit/4a9d4ea1d93406a65218db84265e788dad4ecfe1), +6/-3 only in lean/ColoredCarry/PolynomialResidue.lean, replaces the unsuccessful C_eq_intCast rewrite with an explicit local equality evaluating C c directly via edgePolynomialEval and simp (pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e Eval/Defs.lean checked: eval₂_C, coe_eval₂RingHom). Then map_mul and the existing power and singleton product lemmas complete the intended proof. No theorem statements, hypotheses, or downstream proofs changed; exact statements, proof sources and limitations in preceding entry apply. The dependency list for monomial evaluation now uses direct eval₂_C instead of C_eq_intCast and map_intCast. No new claims or source admissions. [Repair job 156117353807](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50595124323/job/156117353807) queued; actual raw log retrieval at 07:12:37 UTC returned 404 BlobNotFound. Do not promote any candidate until exact-commit build and full audit succeed; recheck before further edits.

Focused read of STATUS, Backlog, FORMALIZATION, root imports, PolynomialResidue, Entropy, Rational, Symbolic, pinned manifest, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 around cor:count. Starting head afc35047d607c95722869491c04710ed05c01617 differed from failed source only by two audit docs (compare confirmed). No explicit line-leading sorry/admit/axiom in the three supporting modules checked; not exhaustive semantic audit. Main and manuscript untouched; critical-dimension and complementary-product statements preserved. Remaining: repair build and axiom audit, monic remainder reduction, quotient injectivity and reduced coefficient correspondence, analytic bridges, exhaustive semantic audit, independent kernel replay and lint. Discovery paused.

### 20 December UTC / 20 December local — quotient surjectivity verified; reduced coefficient candidates

Actual [job 156083994790](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50584282743/job/156083994790) associated with exact source SHA `c200af1946713d1a81d28ab6195368ce79ea9334` passed: **2398 main build jobs**, six auxiliary audit jobs, **2337 declarations** (+2, not a theorem count), all within [propext, Classical.choice, Quot.sound]; full audit success at 05:09:25 UTC. Individual surjectivity axiom prints agree. Mark edgePolynomialEval_surjective and edgePolynomialQuotientEval_surjective **V at that exact SHA**; exact statements, dependencies and modulus-zero limitation in preceding entry unchanged. Starting head 80509c92a4b2f775dfe352ab260d043a30209c42 differed only in STATUS and FORMALIZATION (compare confirmed).

New [candidate source d43a9ce](https://github.com/h2ocoder/colored-carry-geometry/commit/d43a9ce02cf3b01e1acd0bc81e78e099d8bd43ce) adds 48 lines, no deletions, only PolynomialResidue.lean. **C, not V**:
```lean
theorem edgePolynomialEval_monomial (m n : ℕ) (c : ℤ) :
    edgePolynomialEval m (Polynomial.monomial n c) =
      AddMonoidAlgebra.single (n : ZMod m) c
theorem edgePolynomialEval_sum (m : ℕ) (p : Polynomial ℤ) :
    edgePolynomialEval m p =
      ∑ n ∈ p.support, AddMonoidAlgebra.single (n : ZMod m) (p.coeff n)
theorem edgePolynomialEval_coeff_of_support_lt (m : ℕ) (p : Polynomial ℤ)
    (hp : ∀ n ∈ p.support, n < m) (k : ℕ) (hk : k < m) :
    (edgePolynomialEval m p).coeff (k : ZMod m) = p.coeff k
```
Proof source: manuscript computational form following cor:count; unique representatives with exponents below M. First evaluate C(c)*X^n using the prior power theorem; then expand by the polynomial support; finally use finite sum isolation and the injectivity of residue casts below m (take ZMod.val). Dependencies: edgePolynomialEval_X_pow, Polynomial.C_mul_X_pow_eq_monomial, C_eq_intCast, map_mul, map_intCast, AddMonoidAlgebra.intCast_def, single_mul_single, Polynomial.sum_monomial_eq, map_sum, AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply, coeff_single_apply, Finset.sum_eq_single, ZMod.val_natCast_of_lt, Polynomial.mem_support_iff. Relevant pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e source checked, no local elaboration. Support bound is an intermediate lemma premise, not a restriction of the target quotient isomorphism: monic remainder reduction must still be proved to supply it. For m=3, p=1+X^3 maps to coefficient 2 at residue zero, not p.coeff 0=1; m=0 provides no k<m. No dynamical conclusion follows. Next dependency steps: show monic remainder support below m and same quotient image, prove kernel equality/injectivity, then ring equivalence and polynomial subset-product count. Analytic bridges, comprehensive semantic audit, independent replay and lint outstanding.

[Candidate job 156101433282](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50589931343/job/156101433282) in progress; actual log retrieval returned 404 BlobNotFound at 06:13:42 UTC. Recheck exact commit and full raw audit before new work. Focused reread of STATUS, Backlog, FORMALIZATION, root imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 around cor:count, Entropy, Rational, Symbolic, PolynomialResidue, pinned manifest. Not an exhaustive review of all research modules. Main and manuscript untouched by source diff; critical dimension and complementary product preserved. Discovery paused.

### 20 December UTC / 19 December local — polynomial quotient forward map verified; surjectivity candidates

Actual [job 156068471350](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50579244115/job/156068471350) for exact source SHA `d073d9a0707fc0c1f40e1a700aae2e34c93a4950` succeeded: main build **2398 jobs**, auxiliary audit build six jobs, **2335 declarations** (+7, not a theorem count), all within [propext, Classical.choice, Quot.sound]; audit success 04:11:26 UTC. Individual PolynomialResidue.lean prints at lines 46–48 agree. Mark edgePolynomialEval, edgePolynomialEval_X_pow, edgePolynomialEval_period and edgePolynomialQuotientEval **V at that exact SHA**, superseding the preceding failure/pending entries; statements and dependencies unchanged (see preceding entries). Starting head 788aa8f8258641f2afd6a6f7c9962442e61efe82 differed from that source only in STATUS and FORMALIZATION (compare confirmed; no push workflow for docs head).

New [candidate source c200af1](https://github.com/h2ocoder/colored-carry-geometry/commit/c200af1946713d1a81d28ab6195368ce79ea9334) adds 31 lines, no deletions, only PolynomialResidue.lean. **C, not V** exact statements:

```lean
theorem edgePolynomialEval_surjective (m : ℕ) (hm : 0 < m) :
    Function.Surjective (edgePolynomialEval m)
theorem edgePolynomialQuotientEval_surjective (m : ℕ) (hm : 0 < m) :
    Function.Surjective (edgePolynomialQuotientEval m)
```

Proof source: computational polynomial form after manuscript cor:count. Each single(a,c) is the image of c • X^(a.val); arbitrary group ring elements are finite sums of these. The quotient image then contains the image of the evaluation map using Ideal.Quotient.mk. Dependencies: edgePolynomialEval_X_pow, edgePolynomialQuotientEval, AddMonoidAlgebra.induction_linear, map_zero, map_add, map_zsmul, AddMonoidAlgebra.smul_single, ZMod.natCast_zmod_val, Ideal.Quotient.mk and definitional quotient lift reduction. Pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e source inspected for induction_linear, smul_single, natCast_zmod_val and quotient lift. Positive modulus needed: at m=0, ZMod 0 = ℤ, period polynomial is zero, and the basis vector at -1 is not in the image of polynomials with nonnegative powers. Surjectivity alone is not injectivity; kernel equality and reduced constant coefficient remain paper-only. Candidate [run 50584282743, job 156083994790](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50584282743/job/156083994790) subsequently appeared in progress; actual raw log retrieval at 05:08:17 UTC returned 404 BlobNotFound. No audit result yet. Recheck actual exact-commit CI and logs before new work. No local replay claimed.

Focused reread of STATUS, Backlog, FORMALIZATION, root imports, manuscript cor:count and supporting PolynomialResidue, Entropy, Rational, Symbolic modules. Not a complete semantic audit. Next: injectivity via unique reduced polynomial representatives (degree < m), then constant coefficient and product identification, then analytic bridges and comprehensive claim audit. Independent kernel replay and lint outstanding. Only research branch modified; manuscript, main, critical-dimension and complementary-product statements untouched; discovery paused.

### 20 December UTC / 19 December local — polynomial quotient CI repair

Re-read actual failed [job 156053440267](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50574410883/job/156053440267) for source SHA `96236af01a475c5745060892372d46fe55616032`. Build failed 03:14:36 UTC in PolynomialResidue.lean:30:32 (could not synthesize HSub (Polynomial ?m.9) ℕ ?m.4), line 32:48 (200000-heartbeat whnf timeout), line 45:14 (unknown edgePolynomialQuotientEval, downstream). Individual X_pow and period axiom prints report only propext, Classical.choice, Quot.sound; **full axiom audit skipped**. All four candidates remain C, not V. Last successful [job 156034382449](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50568394232/job/156034382449) raw logs rechecked: exact SHA `a8607ed33fc9708a77bbdbdaac6ab26b8bb38894`, 2397 main build jobs and six audit jobs, 2328 declarations, all within allowlist [propext, Classical.choice, Quot.sound]; audit success 02:07:26 UTC.

Repair [d073d9a](https://github.com/h2ocoder/colored-carry-geometry/commit/d073d9a0707fc0c1f40e1a700aae2e34c93a4950) explicitly types X and 1 as Polynomial ℤ in every period-generator expression in edgePolynomialQuotientEval and supplies the ideal explicitly to Ideal.Quotient.lift. This is an elaboration repair, not a change of mathematical statement or hypothesis; no change to the other three declarations. Diff against starting head 03778f583e3412e6201909c7162b3a319fd6a63c: PolynomialResidue.lean only, +7/-4. Pinned Mathlib Quotient/Defs.lean checked for lift signature. Exact statements, proof sources, dependencies and limitations in the immediately preceding entry still apply. Repair [run 50579244115, job 156068471350](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50579244115/job/156068471350) in progress; raw log retrieval returned 404 BlobNotFound. Do not promote; recheck before new edits.

Focused review: STATUS, Backlog, FORMALIZATION, root imports, manuscript cor:count (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9), PolynomialResidue, relevant Entropy, Rational and Symbolic declarations. Not a complete semantic audit. No new claims. Remaining: repair build and audit, quotient bijectivity and reduced coefficient bridge, analytic bridges, comprehensive claim audit, independent replay and lint. Main and manuscript untouched; discovery paused.

### 20 December UTC / 19 December local — intrinsic interior verified; polynomial forward-map candidates

Actual [job 156034382449](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50568394232/job/156034382449) for exact SHA `a8607ed33fc9708a77bbdbdaac6ab26b8bb38894` passed: **2397** main build jobs, six auxiliary audit jobs, **2328 declarations** (+3, not a theorem count), all within [propext, Classical.choice, Quot.sound]. Audit completed 02:07:26 UTC. The three Rational.lean prints at lines 953–955 agree with the allowlist. Mark carryTriangle_affineSpan_eq_top, carryTriangle_intrinsicInterior_eq_interior and coloredRationalCandidate_mem_intrinsicInterior_iff **V at that SHA**, with unchanged exact statements, dependencies and zero-scale counterexample in the preceding entry. Starting head `720a5ca06d98bb0a0e8cac2f7f72317fb69dd394` differs only in STATUS and FORMALIZATION (compare confirmed). Lint skipped after lake check-lint failed; Nanoda disabled. Manuscript blob unchanged: 6a5dda3983e111a7a380df35ef5b1765ce3db3e9.

Candidate exact SHA `96236af01a475c5745060892372d46fe55616032`; [run 50574410883, job 156053440267](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50574410883/job/156053440267) observed queued. Raw log retrieval failed at this checkpoint; no verification claimed. Recheck before new work.

New **C, not V** rank-one forward-map candidates in lean/ColoredCarry/PolynomialResidue.lean, imported by the root. Exact definitions and theorem statements:

```lean
noncomputable def edgePolynomialEval (m : ℕ) :
    Polynomial ℤ →+* AddMonoidAlgebra ℤ (ZMod m)
theorem edgePolynomialEval_X_pow (m n : ℕ) :
    edgePolynomialEval m (Polynomial.X ^ n) =
      AddMonoidAlgebra.single (n : ZMod m) 1
theorem edgePolynomialEval_period (m : ℕ) :
    edgePolynomialEval m (Polynomial.X ^ m - 1) = 0
noncomputable def edgePolynomialQuotientEval (m : ℕ) :
    (Polynomial ℤ ⧸ Ideal.span {Polynomial.X ^ m - 1}) →+*
      AddMonoidAlgebra ℤ (ZMod m)
```

Proof source: computational form after manuscript cor:count; evaluate X at residue-one basis vector. Dependencies: Polynomial.eval₂RingHom, map_pow, AddMonoidAlgebra.single_pow, nsmul_eq_mul, ZMod.natCast_self, Ideal.span_le and Ideal.Quotient.lift. Pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e source checked for evaluation, singleton powers and quotient APIs. Factorization alone does NOT prove the ring isomorphism, surjectivity, kernel equality or reduced constant coefficient identification. Target finite representation requires M>0 (existing edgeResidueProduct_modulus_pos); m=0 gives infinite residue group, so do not apply finite basis argument there. M=3, 1+X³ reduces to constant 2, not original constant 1. No dynamics claim, no new axioms or admissions. Pending exact-commit CI: do not promote until actual logs show build and full audit.

Read STATUS, Backlog, FORMALIZATION, manuscript (focused triangle/count), 48 root imports, Rational, Entropy, Symbolic, pinned manifest and toolchain. Not exhaustive semantic review. Independent replay, lint, quotient-map bijectivity and coefficient bridge, analytic bridges and comprehensive claim audit remain open. Main and manuscript unchanged, discovery paused.

### 20 December UTC / 19 December local — intrinsic-interior bridge candidates

Reconfirmed raw [job 156000261473](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50557536649/job/156000261473) for exact audited SHA `b5eef72d00dcce05ba433330a0f3ddade229549a`: 1784 main build jobs, 2325 declarations within [propext, Classical.choice, Quot.sound], at 00:10:33 UTC. No increase in verified declarations this pass. Starting head `42704d2ba1bd6081a479902f88c4d525569e5468` compared to audited source differs only in STATUS and FORMALIZATION. No later pending workflow before source edits.

Candidate [a8607ed](https://github.com/h2ocoder/colored-carry-geometry/commit/a8607ed33fc9708a77bbdbdaac6ab26b8bb38894) adds 66 lines in Rational.lean only, including the Intrinsic import, three existing-claim bridge theorems and their axiom prints. **C, not V**:

```lean
theorem carryTriangle_affineSpan_eq_top (r : ℝ) (hr : r ≠ 0) :
    affineSpan ℝ (convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))) = ⊤

theorem carryTriangle_intrinsicInterior_eq_interior (r : ℝ) (hr : r ≠ 0) :
    intrinsicInterior ℝ (convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))) =
    interior (convexHull ℝ ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)))

theorem coloredRationalCandidate_mem_intrinsicInterior_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      intrinsicInterior ℝ (convexHull ℝ
        ({((colorWeightSum w : ℝ) / (colorDenom w : ℝ), 0),
          (0, (colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
          (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
           -((colorWeightSum w : ℝ) / (colorDenom w : ℝ)))} : Set (ℝ × ℝ))) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w
```

Proof source: manuscript thm:triangle, normalized barycentric coordinates and nondegenerate real triangle. For affine span, arbitrary (x,y) is obtained from (-r,-r) by adding a times the first vertex difference and b times the second, where a=(1+2x/r-y/r)/3 and b=(1+2y/r-x/r)/3; affine-subspace closure under smul_vsub_vadd_mem and field arithmetic suffice. The full span is open, hence its subtype inclusion is open and interior of the preimage is contained in the preimage of the ambient interior. The reverse inclusion is Mathlib interior_subset_intrinsicInterior. The third declaration rewrites the intrinsic interior to ambient interior and applies the existing colorTriangle_real_scale_ne_zero and coloredRationalCandidate_mem_interior_iff. Pinned Mathlib c55e6e786f49471c72fbddbec5415808896aec1e source consulted for mem_intrinsicInterior, interior_subset_intrinsicInterior, IsOpen.isOpenMap_subtype_val, IsOpenMap.interior_preimage_subset_preimage_interior, and AffineSubspace.smul_vsub_vadd_mem. No hypotheses weakened, no proof admissions or new axioms. At r=0 the singleton has itself as intrinsic interior but empty ambient interior; positive odd count is essential to infer nonzero scale. Both signs of r allowed. This is a representation bridge, not a new dynamics claim.

[Candidate job 156034382449](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50568394232/job/156034382449) queued; actual raw logs returned 404 BlobNotFound at 02:05:35 UTC. Recheck exact SHA/build/axiom audit before new work. Read STATUS, Backlog, inventory, 48 root imports, Entropy, Rational, Symbolic, pinned toolchain and manifest, and manuscript (same blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; focused thm:triangle/cor:count). No line-leading sorry/admit/axiom in Rational or Symbolic; not a complete semantic audit. Local lean/lake absent, independent replay and lint remain unverified. Rank-one polynomial quotient isomorphism, analytic bridges and comprehensive claim audit remain open. Main and manuscript unchanged, critical dimension and complementary product preserved, discovery paused.

### 20 December UTC / 19 December local — repaired combined counting formula verified

Actual [job 156000261473](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50557536649/job/156000261473) checked out exact SHA `b5eef72d00dcce05ba433330a0f3ddade229549a`. Raw logs report successful main build (1784 jobs, 00:10:08 UTC), six auxiliary audit-build jobs, and **2325 declarations** (+2; not a theorem count) under ColoredCarry, all within [propext, Classical.choice, Quot.sound]; full axiom audit succeeded at 00:10:33 UTC on 20 December. The two individual prints at Entropy.lean:3997–3998 also list only the standard three. Mark integralMarkedPoints_card_explicit and threeColorResidueProduct_zero_coeff_partition V at this exact SHA, superseding the failed/pending entries below; exact statements are unchanged. Nanoda skipped and lake check-lint failed, so independent replay and lint remain unverified. Starting branch head `2eba1867a867b52d686ef34c9e9337607559dae4` differs from the built SHA only by two documentation commits (compare confirmed; no push workflow at docs head).

Focused semantic review of cor:count: the explicit formula counts marked integral points for a fixed binary mask with positive odd count, including repeated itineraries, not primitive cycles. Dependencies: integralMarkedPoints_card_partition, colorDenom_abs_dvd_iff, integralVertexPoints_card_of_dvd, integralVertexPoints_eq_empty_of_not_dvd, integralThreeEdgePoints_card_groupRing; the coefficient partition uses integralMarkedPoints_card_groupRing and integralMarkedPoints_card_partition. The `toNat - 2` is legitimate in the divisible case because the empty and full subsets are distinct zero-residue choices for positive odd count; no assertion of three vertices at H=0. The group-ring constant coefficient is an integer count (multiplicities preserved). The six-divisibility component already has the exact declaration `integralInteriorPoints_six_dvd (b : List Bool) : 6 ∣ (integralInteriorPoints b).card`, via integralInteriorPoints_card and integralInteriorWords_six_dvd.

Next outstanding rank-one representation (paper-level proof, not Lean-verified): for M>0, Z[X]/(X^M-1) is isomorphic to the integer additive group algebra of Z/MZ, mapping the class of X to the singleton basis vector at residue 1. Polynomial evaluation at this basis vector kills X^M-1. Every class has a unique representative of degree < M by monic division; uniqueness follows because a nonzero multiple of the monic polynomial has degree at least M. The M standard monomials map to the M distinct residue basis vectors, proving bijectivity. Under this map the coefficient at residue 0 equals the constant coefficient of the canonical reduced representative, NOT the original unreduced polynomial (example M=3, 1+X^3 has reduced constant coefficient 2, unreduced coefficient 1). This is the manuscript's computational form after cor:count, not an additional Collatz result. Proposed Lean dependencies: polynomial monic division, quotient evaluation, finite residue representatives, singleton multiplication and coefficient extensionality. No declaration for the isomorphism yet; retain P status. Existing edgeResidueProduct_modulus_pos supplies M>0; generic m=0 group algebra is infinite and the finite-basis argument cannot be used there.

The remaining intrinsic-interior bridge is distinct from ordinary interior: carryTriangle_mem_interior_iff already gives the strict inequalities for r≠0. Show the affine span of vertices (r,0),(0,r),(-r,-r) is all R² (difference determinant 3r²≠0), then intrinsicInterior equals ordinary interior. At r=0 the singleton has itself as relative interior but empty ambient interior; do not drop r≠0. Public Mathlib Intrinsic and affine-basis documentation checked; compatibility with the pinned Lean imports and an exact declaration for this bridge remain unverified. No new Lean candidate added in this pass; prioritize these representation bridges before analytic work.

Read STATUS, Backlog, FORMALIZATION, manuscript (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; focused review thm:triangle/cor:count), 48 root imports, Entropy, Symbolic, Parity, Rational, IntegralComplement and Period. Four supporting modules had no line-leading sorry/admit/axiom matches; not a complete semantic audit. No local replay or manuscript compilation performed. Remaining gaps: the two representation bridges above, verified analytic assumptions/bridges and exhaustive claim inventory. No Lean or manuscript change, no main edits, critical dimension and complementary product preserved, discovery paused.

### 20 December UTC / 19 December local — combined count CI failure; targeted repair

Actual [job 155983041957](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50552023341/job/155983041957) checked out `6b913cfbff4a18466880147d7d9c06507ecf5917` and failed at 23:11:29 UTC, Entropy.lean:3974:8: rewrite motive not type correct (Decidable instance for absolute-denominator divisibility depends on the proposition being rewritten). Build exit 1; full audit not reached. The local print for integralMarkedPoints_card_explicit includes sorryAx from elaborator recovery, not a source admission. The print for threeColorResidueProduct_zero_coeff_partition lists only the standard three, but both declarations remain C, not V, because the build/full audit failed. The last actual successful job remains [155965298962](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50546358496/job/155965298962), exact SHA `13fd2c953ce90e2a242ae3e3af51130051212b5e`, 1784 main jobs, six auxiliary jobs, 2323 audited declarations, all within [propext, Classical.choice, Quot.sound]; raw log reconfirmed. Nanoda skipped and lint did not run.

Repair [b5eef72](https://github.com/h2ocoder/colored-carry-geometry/commit/b5eef72d00dcce05ba433330a0f3ddade229549a) changes only the proof of integralMarkedPoints_card_explicit, nine lines added and two removed. It splits on signed divisibility, transfers the positive/negative propositions with colorDenom_abs_dvd_iff, reduces the conditional using if_pos/if_neg, then applies the previously audited integralVertexPoints_card_of_dvd or integralVertexPoints_eq_empty_of_not_dvd. Exact statements in the preceding entry, positive mask-count hypothesis, proof source cor:count and limitations are unchanged; no new assumptions or admissions. The coefficient partition proof is unchanged. [Repair job 156000261473](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50557536649/job/156000261473) in progress; raw log retrieval at 00:08:05 UTC returned 404 BlobNotFound. Recheck exact commit before further proof edits.

Fetched status, backlog, inventory, root imports (48), Entropy, Symbolic, Parity, Rational, IntegralComplement, and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; reviewed cor:count and adjacent proof. Compare of starting head with failed candidate shows only two audit-document changes. Four supporting modules had no line-leading sorry/admit/axiom matches; not a complete semantic audit. Local replay/lint, intrinsic interior identification, polynomial quotient isomorphism, analytic bridges and exhaustive claim inventory remain open. No new discovery, no main edits, manuscript unchanged.

### 19 December — exact vertex cardinality verified; combined counting candidates

Actual [job 155965298962](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50546358496/job/155965298962) checked out `13fd2c953ce90e2a242ae3e3af51130051212b5e`. Raw logs show 1,784 main build jobs, six auxiliary audit-build jobs and **2,323 declarations** (+3 since 13f32e1; declaration count, not theorem count), all within [propext, Classical.choice, Quot.sound]. Audit completed 22:15:29 UTC. Entropy.lean:3954–3956 prints the standard three for colorMonochrome_follows_of_dvd, integralVertexPoints_card_of_dvd and integralVertexPoints_card. All three exact statements in the previous entry are V at that SHA. Nanoda skipped; lake check-lint failed, so lint did not run. Starting head b1d80849da41852338530860856fe0907f648d47 differs only in STATUS and FORMALIZATION (compare confirmed; no push workflow at docs head).

New C (not V) statements in [6b913cf](https://github.com/h2ocoder/colored-carry-geometry/commit/6b913cfbff4a18466880147d7d9c06507ecf5917):

```lean
theorem integralMarkedPoints_card_explicit (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralMarkedPoints v).card =
      (if |colorDenom v| ∣ colorWeightSum v then 3 else 0) +
      ((integralInteriorPoints (colorBinaryMask v)).card +
        (if |colorDenom v| ∣ colorWeightSum v then
          3 * (((edgeResidueProduct (colorDenom v).natAbs
            (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0).toNat - 2)
        else 0))
theorem threeColorResidueProduct_zero_coeff_partition (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (threeColorResidueProduct (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0 =
      ((integralVertexPoints v).card : ℤ) +
        ((integralInteriorPoints (colorBinaryMask v)).card +
          (integralThreeEdgePoints v).card : ℤ)
```

Proof source: manuscript cor:count and the following coefficient formulas, combined with the triangle theorem. The first proof rewrites the exact cardinality partition using integralVertexPoints_card, colorDenom_abs_dvd_iff and integralThreeEdgePoints_card_groupRing. The second uses integralMarkedPoints_card_groupRing, integralMarkedPoints_card_partition and cast normalization. No new hypotheses beyond the manuscript's positive odd count, no new arithmetic assumption. Natural subtraction by two is valid in the divisible case because empty/full subsets are distinct zero-residue choices (prior audited finite count). Coefficient multiplicities remain intact even when residues coincide. For zero odd count three monochromatic words coincide; the empty itinerary returns at every lattice point. Marked points are not primitive cycles. Intrinsic geometric interior identification and polynomial quotient isomorphism are separate outstanding obligations.

Candidate [job 155983041957](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50552023341/job/155983041957) queued, raw logs 404 BlobNotFound at 23:09:56 UTC. Recheck actual build and full axiom audit before any further edits. Reread current status, backlog, inventory, recorded manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (cor:count), 48 root imports, Entropy, Symbolic, Parity, Rational, IntegralComplement; limited source admission screen of the four supporting modules returned no line-leading admission/axiom matches, not a semantic audit. Independent replay, lint, analytic bridges and exhaustive claim inventory remain open. Manuscript, critical dimension and complementary product statements unchanged; no main edits, discovery paused.

### 19 December — vertex image verified; exact vertex cardinality candidates

Actual [job 155944135366](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50539582649/job/155944135366) checked out `13f32e1866156aa8006b1b6cae297de0c0e74875`. Raw logs show 1,784 main build jobs, six auxiliary audit-build jobs and **2,320 declarations** (+3 since 50373a0; not a theorem count), all within [propext, Classical.choice, Quot.sound]. Audit completed at 21:08:06 UTC. Entropy.lean:3868 prints [propext] for `colorMonochrome_mem_of_pos`; line 3869 prints the standard three for `integralVertexPoints_eq_candidates_of_dvd`. Both exact statements and the accompanying definition in the preceding entry are V at that commit. No unauthorized axioms. Nanoda skipped; lake check-lint failed, so lint did not run. Starting branch head ddce586727c145a0fa810066f11951c503befaf7 differs from that audited SHA only in the two documentation files (compare confirmed; no push workflow at that head).

New C (not V) statements in [13fd2c95](https://github.com/h2ocoder/colored-carry-geometry/commit/13fd2c953ce90e2a242ae3e3af51130051212b5e), 88 additions, no deletions, solely Entropy.lean:

```lean
theorem colorMonochrome_follows_of_dvd (v : List CarryColor)
    (hd : colorDenom v ∣ colorWeightSum v) (c : CarryColor) (hc : c ≠ .zero) :
    coloredFollows (colorMonochrome c (colorBinaryMask v))
      (colorReturnPoint (colorMonochrome c (colorBinaryMask v)))
      (colorReturnPoint (colorMonochrome c (colorBinaryMask v)))
theorem integralVertexPoints_card_of_dvd (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : colorDenom v ∣ colorWeightSum v) :
    (integralVertexPoints v).card = 3
theorem integralVertexPoints_card (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralVertexPoints v).card = if colorDenom v ∣ colorWeightSum v then 3 else 0
```

Proof sources: manuscript thm:triangle and cor:count (monochromatic vertex congruence and distinctness). Dependencies for follows: colorMonochrome_mask, colorMonochrome_support, colorMass_zero_iff, colored_vertex_return_iff, colorDenom_eq_of_mask_eq, colorWeightSum_eq_of_mask_eq, colorReturnPoint_follows. The explicit follows lemma only establishes a return, not uniqueness, and retains the nonzero color premise; its empty-word case is valid (every point follows the empty word). Dependencies for three-cardinality: integralVertexPoints_eq_candidates_of_dvd, Finset.card_image_iff, colorMonochrome_follows_of_dvd, colorScale_eq_of_mask_eq, colored_return_word_unique, colorMonochrome_mem_of_pos and colorMonochrome_support. Equal return points force equal words of the same length and scale; positive mask count ensures the first label occurs, and the second monochromatic word has no other nonzero label, so the labels coincide. The last statement combines this with integralVertexPoints_eq_empty_of_not_dvd. D|H is equivalent to |D||H by absolute-value divisibility (not a new hypothesis). All-false mask gives identical monochromatic words for all three colors; no unconditional three-point count. Empty itinerary has infinitely many actual returns; marked finite sets are not a count of these. Marked starting points are not primitive cycles.

Candidate [job 155965298962](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50546358496/job/155965298962) queued; raw log request 404 BlobNotFound at 22:12:49 UTC. No verification claimed. Check this job before further edits; if green, combine exact vertex cardinality with the audited partition, then revisit the existing quotient-polynomial and intrinsic-interior obligations. The current pass reviewed the manuscript triangle and count arguments, backlog and inventory, root imports and relevant Entropy declarations, and screened Entropy, Parity, Symbolic, IntegralComplement, CompanionBound and ParityCoding for obvious source-level admissions (none found; not an exhaustive semantic audit). Local lean/lake unavailable. Independent kernel replay, lint, analytic bridges and claim-by-claim semantic audit remain open. No manuscript change, no discovery work, no main modification.

### 19 December — monochromatic reconstruction verified; finite vertex image candidates

Actual [job 155926665937](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50534002640/job/155926665937) checked out `50373a010c44f0a079cd7c2abb19dcce8b0a0d79`. Raw logs: 1,784 main build jobs and six auxiliary audit-build jobs, **2,317 declarations** (+14 since 53444a1, not a count of new theorems) under ColoredCarry, all within [propext, Classical.choice, Quot.sound]; audit completed at 20:12:08 UTC. All five exact statements in the earlier candidate entry are V at this exact SHA. Entropy.lean:3790–3792 print [propext] for colorMonochrome_mask, colorMonochrome_support and colorMonochrome_eq_of_support; lines 3793–3794 print the standard three for colorMonochrome_vertex and integralVertexPoints_eq_empty_of_not_dvd. No unauthorized axiom. Nanoda skipped; lake check-lint failed and lint skipped. Starting head 082d0b9e8ec35417c65323e9d4561d1b4ddbabb5 differs from the audited SHA only in STATUS and FORMALIZATION (compare confirmed; no push runs at that docs-only head).

New C (not V) declarations in [13f32e1](https://github.com/h2ocoder/colored-carry-geometry/commit/13f32e1866156aa8006b1b6cae297de0c0e74875), 75 added Lean lines, no deletions:

```lean
theorem colorMonochrome_mem_of_pos (c : CarryColor) (b : List Bool)
    (h : 0 < colorMaskCount b) : c ∈ colorMonochrome c b
noncomputable def colorVertexCandidates (v : List CarryColor) : Finset Point :=
  ({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} : Finset CarryColor).image
    (fun c => colorReturnPoint (colorMonochrome c (colorBinaryMask v)))
theorem integralVertexPoints_eq_candidates_of_dvd (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : colorDenom v ∣ colorWeightSum v) :
    integralVertexPoints v = colorVertexCandidates v
```

Proof source: manuscript thm:triangle, cor:count. The positive-mask membership lemma is a list induction. The image equality uses mem_integralVertexPoints_iff, colorMonochrome_eq_of_support, colored_return_unique for nonempty words, colorReturnPoint_follows, Finset.mem_image and colorMonochrome_vertex. Each of the three two-absent support cases reconstructs the corresponding monochrome word; the reverse inclusion uses the divisibility assumption. This identifies the finite vertex set but does NOT yet establish three distinct images: next prove injectivity on the three nonzero labels (positive-mask membership plus return-word uniqueness and existence), then count the image and combine with the verified empty case. For b=[] or an all-false mask the positive membership claim fails for nonzero c and the images need not be distinct. The image definition by itself is not an integral-return certificate in the absence of divisibility. Empty itinerary returns at every point; these counts are marked points, not primitive cycles.

Candidate [run 50539582649, job 155944135366](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50539582649/job/155944135366) queued at initial lookup. No verification claimed before exact logs. Reread current STATUS, Backlog, FORMALIZATION, 48 root imports, relevant Entropy and supporting Symbolic, Rational, Parity modules; fetched recorded manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 and reviewed cor:count. No local lean/lake; no complete manuscript review or independent replay. Remaining: exact three-vertex cardinality, combined count, quotient-polynomial isomorphism, intrinsic-interior equivalence, analytic bridges, independent replay, lint and exhaustive semantic audit. Main and manuscript unchanged, including critical dimension and complementary product. Discovery paused.

### 19 December — second monochromatic reconstruction repair

Actual [failed job 155906993134](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50527713845/job/155906993134) checked out `df01cc6e31390cbdb7f345a6300e53750d29f46f`. Raw logs at 19:08:39 UTC report Entropy.lean:3745:4 unsolved goal in the positive case: with hc : c = CarryColor.zero and ht : colorMonochrome c (colorBinaryMask w) = w, the remaining goal is colorMonochrome CarryColor.zero (colorBinaryMask w) = w. The simplifier rewrote c in the goal before using the induction hypothesis. Lake build exited 1; full axiom audit, lint and nanoda were skipped. The reconstruction declaration printed [propext, sorryAx] via failed elaboration; the other four printed allowed dependencies but none of the five candidates is promoted to V.

[Second repair 50373a0](https://github.com/h2ocoder/colored-carry-geometry/commit/50373a010c44f0a079cd7c2abb19dcce8b0a0d79) rewrites the tail using ht before splitting the head equality or zero-color cases. Only Entropy.lean changed (+3/-4), no statements, hypotheses or other proofs modified. [Repair job 155926665937](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50534002640/job/155926665937) observed in progress. Recheck exact checkout, build and full axiom audit before new formalization. All five exact candidate statements, dependencies and counterexamples in the prior entries remain applicable, including c=zero with [true] for mask preservation and the all-zero mask for distinct vertices.

Last successful checkpoint reconfirmed from actual raw [job 155867817495](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50515133174/job/155867817495): SHA 53444a1f39afffe28543877289d53061eff81712, 1784 build jobs, 2303 declarations under ColoredCarry within [propext, Classical.choice, Quot.sound], at 17:09:46 UTC. Verified count unchanged. Starting head a6ce04b71e0c7f3055b005c210b65843f50412c1 differs from failed df01cc6 only in audit documents. Reread current status, backlog, inventory, 48 root imports, relevant Entropy, Symbolic, Rational and Parity modules and recorded manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (thm:triangle, cor:count). This is a focused repair, not a full semantic audit. Exact vertex cardinality, quotient-polynomial isomorphism, intrinsic-interior equivalence, analytic bridges, independent replay and lint remain open. No main or manuscript changes; discovery paused.

### 19 December — repair monochromatic reconstruction compilation failure

Actual [failed job 155889531268](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50522099994/job/155889531268) checked out `36764f18253808c6588832a1c404e1475ae7c414`. Raw logs at 18:15:19 UTC: Entropy.lean:3744:20 unknown identifier c; 3744:24 invalid dotted identifier .zero; lake build exited 1, full axiom audit did not run. Error recovery printed [propext, sorryAx] for colorMonochrome_eq_of_support; no explicit admission was added. The other four candidates printed allowed dependencies but the failed build is not a verified checkpoint. All five statements in the preceding entry remain C (candidate). 

[Repair df01cc6](https://github.com/h2ocoder/colored-carry-geometry/commit/df01cc6e31390cbdb7f345a6300e53750d29f46f) preserves all statements and hypotheses, changing only the induction proof of colorMonochrome_eq_of_support: name both equality cases and rewrite the head d explicitly, rather than rcases with rfl substituting away c; use qualified CarryColor.zero in the case split. Compare shows only Entropy.lean changed (+5/-3), no manuscript or workflow changes. [Repair job 155906993134](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50527713845/job/155906993134) in progress; raw logs returned 404 BlobNotFound. Recheck actual checkout, build and complete axiom audit before upgrading any candidates or starting new work.

Last successful full checkpoint independently reconfirmed from raw [job 155867817495](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50515133174/job/155867817495): exact SHA 53444a1f39afffe28543877289d53061eff81712, 1784 build jobs, 6 audit-build jobs, 2303 declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound], at 17:09:46 UTC. Nanoda and lint skipped. No change to verified count. Starting branch head 5f1b4cc6f3c7ecf86bce81d538337880ac3a3bf4 differed from failed SHA only in the two audit documents.

Focused reread of status, backlog, inventory, root imports, relevant Entropy code, Rational, Symbolic, Parity and recorded manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (thm:triangle, cor:count). Positive odd count remains essential to distinct monochromatic vertices; D divisibility does not imply primitive period. No new theorem or research claim added. Remaining obligations: exact three-vertex cardinality, explicit combined count, quotient-polynomial isomorphism, analytic bridges with verified hypotheses, exhaustive semantic audit, independent replay and lint. Local lean/lake absent. Source screening is not semantic verification. Main and manuscript (including critical dimension and complementary product) unchanged. Discovery paused.



### 19 December — finite partition verified; monochromatic vertex construction candidates

Actual [job 155867817495](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50515133174/job/155867817495) checked out `53444a1f39afffe28543877289d53061eff81712`. Raw logs show main build 1,784 jobs, auxiliary audit build six jobs, and **2,303 declarations** (+3) under ColoredCarry within [propext, Classical.choice, Quot.sound]. Axiom audit succeeded at 17:09:46 UTC. Both exact statements in the preceding entry, `integralMarkedPoints_card_partition` and `integralVertexPoints_dvd_of_mem`, are V at that exact SHA (Entropy.lean:3702–3703, standard three axioms). Nanoda skipped; lake check-lint failed and lint skipped. Compare to the starting head `ead793dcae638eeddd0e9e1ca5ecec4b7ce3c788` showed only STATUS and FORMALIZATION changes, and no push workflow for that documentation commit. 

Five new C (not V) statements in [36764f1](https://github.com/h2ocoder/colored-carry-geometry/commit/36764f18253808c6588832a1c404e1475ae7c414):

```lean
theorem colorMonochrome_mask (c : CarryColor) (hc : c ≠ .zero) (b : List Bool) :
    colorBinaryMask (colorMonochrome c b) = b
theorem colorMonochrome_support (c d : CarryColor) (b : List Bool)
    (hd : d ∈ colorMonochrome c b) : d = .zero ∨ d = c
theorem colorMonochrome_eq_of_support (c : CarryColor) (w : List CarryColor)
    (h : ∀ d ∈ w, d = .zero ∨ d = c) :
    colorMonochrome c (colorBinaryMask w) = w
theorem colorMonochrome_vertex (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : colorDenom v ∣ colorWeightSum v) (c : CarryColor) (hc : c ≠ .zero) :
    colorReturnPoint (colorMonochrome c (colorBinaryMask v)) ∈ integralVertexPoints v
theorem integralVertexPoints_eq_empty_of_not_dvd (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : ¬ colorDenom v ∣ colorWeightSum v) :
    integralVertexPoints v = ∅
```

Proof source: manuscript thm:triangle and cor:count. Recursive colorMonochrome writes c at true mask positions, zero otherwise. Mask preservation, support and reconstruction are elementary list inductions. Vertex membership uses colorMonochrome_mask/support, colorMass_zero_iff, colored_vertex_return_iff, colorDenom_eq_of_mask_eq, colorWeightSum_eq_of_mask_eq, colorReturnPoint_follows, and mem_integralVertexPoints_iff. The empty-set case uses integralVertexPoints_dvd_of_mem and Finset extensionality. Limitations: c=zero and mask [true] refute unconditional mask preservation; a zero-only mask produces the same monochromatic word for all labels, so positive mask count is essential to the forthcoming three-distinct-points claim. Empty itinerary returns at every lattice point; the finite image does not enumerate these. Divisibility does not assert a primitive cycle. The exact three-vertex cardinality and conversion to the complete count formula remain open Lean obligations; no analytic claims upgraded.

[Candidate CI run 50522099994, job 155889531268](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50522099994/job/155889531268) was in progress when checked. Candidate has 90 added lines, no prior proofs removed. Local lean/lake absent; do not mark C declarations V before reading actual logs. Root imports and manuscript triangle/corollary reread. Supporting modules OrbitFingerprint, MergedEndpoint, RuleQueries, EvenCharge, DropSum, DualSum, QuarterShift, OrderedSums, EndpointDefect and InverseLift screened for obvious standalone proof-admission syntax; no matches, not a semantic audit. Discovery paused; main and manuscript not edited.



### 19 December — vertex support verified; finite partition candidates

Actual [job 155848290891](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50508821793/job/155848290891) checked out `0c1bf38fcb2d38cd5db017323769697af9552ced`. Raw logs: main build completed with 1,784 jobs; auxiliary audit build six jobs; **2,300 declarations** (+7) under ColoredCarry, all within [propext, Classical.choice, Quot.sound]; audit completed at 16:09:02 UTC. The three exact statements in the preceding entry are V at that exact SHA: colorFullSupport_iff no axioms, colorVertexSupport_iff [propext], mem_integralVertexPoints_iff the standard three (Entropy.lean:3667–3669). Nanoda skipped and lake check-lint failed, so lint skipped. The starting branch head e6b790329b83357382c7848991a8732ad73f9992 differed from the audited commit only in STATUS and FORMALIZATION (compare verified).

Two new C (not V) statements in [53444a1](https://github.com/h2ocoder/colored-carry-geometry/commit/53444a1f39afffe28543877289d53061eff81712):

```lean
theorem integralMarkedPoints_card_partition (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralVertexPoints v).card +
      ((integralInteriorPoints (colorBinaryMask v)).card +
        (integralThreeEdgePoints v).card) = (integralMarkedPoints v).card

theorem integralVertexPoints_dvd_of_mem (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) (x : Point)
    (hx : x ∈ integralVertexPoints v) :
    colorDenom v ∣ colorWeightSum v
```

Proof source: manuscript thm:triangle/cor:count and residual vertex definition. Partition uses integralInteriorPoints_subset_marked, integralThreeEdgePoints_subset_marked, integralInteriorPoints_disjoint_threeEdge, Finset.card_union_of_disjoint, Finset.card_sdiff_add_card_eq_card. Divisibility uses mem_integralVertexPoints_iff, colorMass_zero_iff, colored_vertex_return_iff, colorDenom_eq_of_mask_eq and colorWeightSum_eq_of_mask_eq. Signed D divisibility is equivalent to |D| divisibility by existing colorDenom_abs_dvd_iff. Retain positive mask count for geometric interpretation; empty itinerary returns every point and does not have a finite exhaustive marked-point set. The cardinality partition does not yet evaluate the vertex term; divisibility is necessary, not an existence/count theorem. Still need exactly three distinct monochromatic assignments/points when D divides H and none otherwise. These are marked starting points, not primitive cycles.

Candidate [run 50515133174, job 155867817495](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50515133174/job/155867817495) queued at lookup; raw logs returned 404 BlobNotFound. No verification claim until actual logs are available.

Re-fetched STATUS, Backlog, FORMALIZATION, root imports (48), Entropy and five supporting modules (SuccessorCapacity, FiniteHeight, Parity, Rational, Precision); source-level screening of these five found no line-leading proof admissions or axioms. Reviewed unchanged manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 at thm:triangle and cor:count. Not an exhaustive semantic audit. Local replay and manuscript compilation not performed. Remaining: exact vertex enumeration, rank-one quotient-polynomial isomorphism, intrinsic-interior equivalence, analytic bridges and full semantic inventory. No manuscript or main changes; critical dimension and complementary product statements preserved. Discovery paused.



### 19 December — face subfamilies verified; residual vertex support candidates

Actual [job 155831615618](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50503440926/job/155831615618) checked out `b89022bf6ef099decbe8cd6b61b53fb258d13521`. Raw logs confirm **2,293 declarations** (+4) under ColoredCarry within [propext, Classical.choice, Quot.sound], 1,784 main build jobs and six auxiliary build jobs. Axiom audit completed at 15:15:38 UTC. All four exact statements in the previous entry (integralInteriorPoints_subset_marked, integralThreeEdgePoints_subset_marked, integralInteriorPoints_disjoint_threeEdge, integralInterior_edge_card_le_marked) individually printed the allowlist (Entropy.lean:3589–3592). Mark all four V at that exact SHA. Nanoda skipped, lake check-lint failed and lint skipped. Compared starting head 3a0270748c9686792895ae418f8954514d815bdd against b89022bf; only STATUS and FORMALIZATION changed.

New candidate C (not V), [0c1bf38](https://github.com/h2ocoder/colored-carry-geometry/commit/0c1bf38fcb2d38cd5db017323769697af9552ced), residual finite vertex family and three support lemmas:

```lean
noncomputable def integralVertexPoints (v : List CarryColor) : Finset Point :=
  integralMarkedPoints v \ (integralInteriorPoints (colorBinaryMask v) ∪
    integralThreeEdgePoints v)

theorem colorFullSupport_iff (w : List CarryColor) :
    (∀ c : CarryColor, c ≠ .zero → c ∈ w) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w

theorem colorVertexSupport_iff (w : List CarryColor) :
    ((CarryColor.one ∉ w ∧ CarryColor.omega ∉ w) ∨
     (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∉ w) ∨
     (CarryColor.omega ∉ w ∧ CarryColor.omegaSq ∉ w)) ↔
    ¬ (∀ c : CarryColor, c ≠ .zero → c ∈ w) ∧
    ¬ ((CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w) ∨
       (CarryColor.omega ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omegaSq ∈ w) ∨
       (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.omega ∈ w))

theorem mem_integralVertexPoints_iff (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) (x : Point) :
    x ∈ integralVertexPoints v ↔
      ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        coloredFollows w x x ∧
        ((CarryColor.one ∉ w ∧ CarryColor.omega ∉ w) ∨
         (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∉ w) ∨
         (CarryColor.omega ∉ w ∧ CarryColor.omegaSq ∉ w))
```

Proof source: thm:triangle and cor:count, classify the three nonzero letters by presence/absence. Dependencies: the full-support equivalence enumerates CarryColor; vertex-support equivalence uses the eight possible presence combinations. Residual membership uses Finset.mem_sdiff/mem_union, mem_integralMarkedPoints_iff (positive count), mem_integralInteriorPoints_iff, mem_integralThreeEdgePoints_iff and colored_return_word_unique with same-mask length and colorScale_eq_of_mask_eq. The zero-support case satisfies the standalone two-absent predicate (e.g. []); it is excluded in the vertex point membership interpretation by positive mask count, which implies positive odd count (colorMaskCount_binary), hence positive H (colorWeightSum_pos), incompatible with all three masses zero (colorMass_total and colorMass_zero_iff). This is at-most-one support before that domain restriction. The candidate is a support characterization, not yet proof that the vertex family has cardinality 3 if M divides H and 0 otherwise, nor a formal cardinality partition equation. No new conjecture or primitive-cycle assertion.

Candidate [run 50508821793 job 155848290891](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50508821793/job/155848290891) in progress at lookup; raw logs not yet verified. Check exact build and audit before additional Lean edits.

Re-fetched STATUS, Backlog, FORMALIZATION, root imports (48), Entropy, Period, Rational, Symbolic, ParityCoding, IntegralComplement, DenominatorClock, GlobalClock, TotientBound and manuscript (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; focused review thm:triangle/cor:count). Six supporting modules screened for line-leading sorry/admit/axiom; none found. This is not an exhaustive semantic audit. Local kernel replay and manuscript compilation not performed; lint skipped. Remaining: candidate CI, exact vertex enumeration and partition cardinality, rank-one quotient-polynomial isomorphism, intrinsic-interior equivalence, analytic bridges and complete semantic inventory. Main and manuscript untouched. Critical dimension and complementary product statements preserved. Discovery remains paused.


### 19 December — total marked-point count verified; disjoint face subfamilies candidates

Actual [job 155812787178](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50497333372/job/155812787178) checked out `5dc2ade862c789a643cb7dfac1a5cadc9e6c0d48`. Raw logs show 1,784 main build jobs, six auxiliary audit build jobs, and **2,289 declarations** under ColoredCarry within [propext, Classical.choice, Quot.sound]; axiom audit completed successfully at 14:14:48 UTC. The four exact statements in the preceding candidate entry (mem_threeColorResidueWords_compress_iff, threeColorExpand_return_of_mem, mem_integralMarkedPoints_iff, integralMarkedPoints_card_groupRing) individually printed precisely that allowlist (Entropy.lean:3538–3541). Mark all four V at this exact SHA. The increment of six counts declarations, not theorems. Nanoda was skipped and lake check-lint failed, so lint skipped. Starting head e18f477f7a558025295ee49318692d144928ed8a differs only in STATUS and FORMALIZATION (compare confirmed). The paired membership and cardinality statements now prove the manuscript's rank-two group-ring total marked-point count for s>0, using the existing positive modulus lemma; this is not primitive-cycle enumeration or the separate rank-one quotient-polynomial isomorphism.

New candidates C (not V), [b89022bf](https://github.com/h2ocoder/colored-carry-geometry/commit/b89022bf6ef099decbe8cd6b61b53fb258d13521), +51/-0 lines in lean/ColoredCarry/Entropy.lean only, for the finite face partition implicit in cor:count:

```lean
theorem integralInteriorPoints_subset_marked (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    integralInteriorPoints (colorBinaryMask v) ⊆ integralMarkedPoints v

theorem integralThreeEdgePoints_subset_marked (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    integralThreeEdgePoints v ⊆ integralMarkedPoints v

theorem integralInteriorPoints_disjoint_threeEdge (v : List CarryColor) :
    Disjoint (integralInteriorPoints (colorBinaryMask v)) (integralThreeEdgePoints v)

theorem integralInterior_edge_card_le_marked (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralInteriorPoints (colorBinaryMask v)).card +
      (integralThreeEdgePoints v).card ≤ (integralMarkedPoints v).card
```

Proof sources: cor:count and thm:triangle's unique colored candidate for a fixed itinerary. The subset lemmas use mem_integralMarkedPoints_iff with its positive marked count and the existing mem_integralInteriorPoints_iff or mem_integralThreeEdgePoints_iff. Disjointness uses the equal mask to derive equal lengths and scale (colorScale_eq_of_mask_eq), then colored_return_word_unique to show the same point has the same word; the missing edge color contradicts full interior support. The cardinality inequality uses Finset.card_union_of_disjoint, Finset.card_le_card and the two subset lemmas. This only proves inclusion/disjointness and the resulting inequality, not the complete vertex-edge-interior partition or vertex count. The positive odd count matches the nondegenerate manuscript domain; without it the empty itinerary returns at every lattice point while integralMarkedPoints [] is a singleton. The disjointness statement itself is valid without that premise. No new discovery or primitive-cycle claim.

Candidate [run 50503440926 job 155831615618](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50503440926/job/155831615618) in progress, raw log fetch 404 BlobNotFound at 15:13:24 UTC; no candidate verification. Inspect exact build/audit before further proofs.

Re-fetched STATUS, Backlog, FORMALIZATION, 48 root imports, Entropy, Rational, Period, Symbolic, ParityCoding, IntegralComplement, DenominatorClock and manuscript (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; focused review of cor:count and projection). Five supporting modules screened for line-leading sorry/admit/axiom; none found; attempted lean/ColoredCarry/Audit.lean returned 404 (not among root imports). This is not a full semantic audit. Local lean/lake absent; no independent replay or manuscript compilation. Remaining: candidate CI; exact vertex family and complete disjoint partition; rank-one quotient-polynomial isomorphism; intrinsicInterior API equivalence; analytic bridges and exhaustive semantic audit. Main and manuscript untouched; critical dimension and complementary product preserved. Discovery remains paused.



### 19 December — modular carry bridge verified; total marked-point counting candidates

Actual [job 155794792710](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50491460092/job/155794792710) checked out `9d55670dd451e7d2185591327fbb001ffdf569ef`. Raw logs confirm 1,784 successful main build jobs, six auxiliary audit build jobs and **2,283 declarations** under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Axiom audit completed successfully at 13:13:51 UTC. The exact statements recorded below of threeColorWeightedResidue_selectedMass and threeColorWeightedResidue_carry printed [propext, Quot.sound], and threeColorWeightedResidue_zero_iff_return printed [propext, Classical.choice, Quot.sound] (Entropy.lean:3447–3449): V at that exact commit. Nanoda skipped and lake check-lint failed, so lint skipped. Starting head `3815f34c56e74606578b94ead07caba19599df59` differs from the verified repair only in STATUS and FORMALIZATION, as confirmed by compare.

New candidates C, not V, for manuscript thm:triangle and cor:count's total-count computational form:

```lean
theorem mem_threeColorResidueWords_compress_iff (v w : List CarryColor)
    (hm : colorBinaryMask w = colorBinaryMask v) :
    threeColorCompress w ∈ threeColorResidueWords (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v)) 0 ↔
      ∃ x : Point, coloredFollows w x x

theorem threeColorExpand_return_of_mem (v u : List CarryColor)
    (hu : u ∈ threeColorResidueWords (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v)) 0) :
    colorBinaryMask (threeColorExpand (colorBinaryMask v) u) = colorBinaryMask v ∧
      ∃ x : Point, coloredFollows (threeColorExpand (colorBinaryMask v) u) x x

noncomputable def integralMarkedPoints (v : List CarryColor) : Finset Point :=
  (threeColorResidueWords (colorDenom v).natAbs
    (edgeMaskWeights 0 (colorBinaryMask v)) 0).image
    (fun u => colorReturnPoint (threeColorExpand (colorBinaryMask v) u))

theorem mem_integralMarkedPoints_iff (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) (x : Point) :
    x ∈ integralMarkedPoints v ↔
      ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        coloredFollows w x x

theorem integralMarkedPoints_card_groupRing (v : List CarryColor) :
    ((integralMarkedPoints v).card : ℤ) =
      (threeColorResidueProduct (colorDenom v).natAbs
        (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0
```

Dependencies: the first bridge combines mem_threeColorResidueWords_iff, threeColorCompress_length/no_zero, edgeMaskWeights_length, colorMaskCount_binary, colorDenom_eq_of_mask_eq and verified threeColorWeightedResidue_zero_iff_return. The second uses threeColorExpand_mask and threeColorCompress_expand. Point membership uses both bridges, threeColorExpand_compress, colorReturnPoint_follows and colored_return_unique; the positive marked count implies nonempty word. Cardinality uses threeColorResidueProduct_coeff_words, Finset.card_image_iff, colored_return_word_unique and the fixed-mask scale and length identities, then compresses the equal expanded words. The cardinality identity concerns the defined finite image even for the empty word, not all possible returns there: every lattice point follows the empty word, whereas the selected finite image is a singleton. Only the paired membership theorem with its retained positive odd-count premise interprets this as the manuscript's total geometric count. No primitive-cycle count is asserted.

Re-fetched STATUS, Backlog, FORMALIZATION, all 48 root imports, Entropy, Period, Symbolic, ParityCoding, Rational, Audit and manuscript (focused cor:count proof). No line-leading sorry/admit/axiom in the four additionally screened modules; source screening is not a complete semantic audit. Local lean/lake absent; no independent replay or manuscript compilation. Remaining: candidate CI, quotient-polynomial isomorphism, intrinsicInterior equivalence, analytic bridges and exhaustive semantic audit. Main and manuscript untouched; critical dimension and complementary product preserved. Discovery remains paused.


Candidate checkpoint: `5dc2ade862c789a643cb7dfac1a5cadc9e6c0d48`, [run 50497333372 job 155812787178](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50497333372/job/155812787178), queued at lookup; raw log retrieval did not supply completed build/audit evidence. Compare confirms +92/-0 Lean lines and changes only in these two inventory documents otherwise. All four new statements remain C pending exact-commit build and axiom audit.

### 19 December — modular carry bridge failed CI; targeted repair

Actual [failed job 155775519542](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50485169472/job/155775519542) for `80c55c0e015fa898b2b6b35f55f30b96a09aa7e7`: Entropy.lean:3407:8 and 3410:10 unsolved base-case goals `0 = (0, 0)` in the product ZMod type; 3434:8 cast-divisibility equivalence has reversed equality orientation. Lake build failed; individual prints for all three modular candidates included sorryAx from elaboration failure, and separate axiom audit was skipped. Status failed C, not V, for threeColorWeightedResidue_selectedMass, threeColorWeightedResidue_carry (dependency), threeColorWeightedResidue_zero_iff_return. This is a proof-script failure, not a counterexample to the mathematical claims. Starting head c12a3a9d1d7a10ed579b16c2151811b2bbb73d6c differs from failed candidate only by STATUS and FORMALIZATION (compare confirmed).

Last verified [job 155759321203](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50479849909/job/155759321203) at `da509cc8289c1e10cd7164d2256592f4208335ad`: re-read actual checkout, 1,784-job successful lake build, six auxiliary audit jobs, **2,280 declarations** under ColoredCarry all within [propext, Classical.choice, Quot.sound]; axiom-audit success. No verified increment. Independent kernel replay and lint remain outstanding.

[Repair 9d55670](https://github.com/h2ocoder/colored-carry-geometry/commit/9d55670dd451e7d2185591327fbb001ffdf569ef) adds reflexivity after simplification in the two nil branches, and an explicitly typed eq_comm step before the existing ZMod.intCast_eq_intCast_iff_dvd_sub 0 r m equivalence. Compare confirms +4/-3 lines in lean/ColoredCarry/Entropy.lean only. Exact statements and dependencies remain as in the immediately following entry; no new theorem, weakened premise, explicit admission or new axiom. All three are C at repair SHA, awaiting [run 50491460092 job 155794792710](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50491460092/job/155794792710), queued; raw log fetch returned 404 BlobNotFound. Must inspect its actual build and separate axiom audit before any new proof edits.

Re-fetched STATUS, Backlog, FORMALIZATION, root imports, Entropy, Period and manuscript (focused thm:triangle and cor:count review). No line-leading admissions in Entropy or Period; not a full semantic audit. Local lean/lake absent and direct GitHub DNS unavailable. The truncated generic weighted sum is not a count without length matching; empty word returns at every point (D=0), and integral return is not necessarily primitive. Remaining: exact distinct geometric cardinality bridge with s>0, quotient-polynomial isomorphism, intrinsicInterior equivalence, analytic bridges and complete corpus audit. No discovery, no main or manuscript change; critical dimension and complementary product preserved.

### 19 December — positional mass audit passed; modular carry bridge candidates

Actual [job 155759321203](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50479849909/job/155759321203) checked out `da509cc8289c1e10cd7164d2256592f4208335ad`. Raw logs confirm 1,784 main build jobs, six auxiliary audit build jobs, **2,280** declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. The exact statement of threeColorSelectedMass_weights in the previous entry individually printed [propext, Quot.sound] (Entropy.lean:3395), V at that exact commit. Increase of eight is declarations, not theorems. Nanoda skipped and lake check-lint failed, so lint skipped. Starting head `2922e14210565bc109324a65131f7693caf17c10` differs only in these two documentation files (compare confirmed).

New candidates C, not V, in [80c55c0](https://github.com/h2ocoder/colored-carry-geometry/commit/80c55c0e015fa898b2b6b35f55f30b96a09aa7e7), +53/-0 Lean lines:

```lean
theorem threeColorWeightedResidue_selectedMass (m : ℕ)
    (a : List ℤ) (w : List CarryColor) :
    threeColorWeightedResidue m a w =
      (((threeColorSelectedMass .one a w - threeColorSelectedMass .omegaSq a w : ℤ) : ZMod m),
       ((threeColorSelectedMass .omega a w - threeColorSelectedMass .omegaSq a w : ℤ) : ZMod m))

theorem threeColorWeightedResidue_carry (m : ℕ) (w : List CarryColor) :
    threeColorWeightedResidue m (edgeMaskWeights 0 (colorBinaryMask w))
      (threeColorCompress w) =
        (((colorCarry w).1 : ZMod m), ((colorCarry w).2 : ZMod m))

theorem threeColorWeightedResidue_zero_iff_return (w : List CarryColor) :
    threeColorWeightedResidue (colorDenom w).natAbs
      (edgeMaskWeights 0 (colorBinaryMask w)) (threeColorCompress w) = 0 ↔
      ∃ x : Point, coloredFollows w x x
```

Proof sources: manuscript thm:triangle congruence and cor:count computational form. First use simultaneous list recursion and coordinate ring identities (zero letter contributes zero and mismatched lengths truncate both sides); second use threeColorSelectedMass_weights at j=0 and colorCarry_partition; third use ZMod.intCast_eq_intCast_iff_dvd_sub, Int.natCast_natAbs, colorDenom_abs_dvd_iff and colored_integral_return_iff. The generic equality is a statement about the defined recursive sums, not about enumeration of arbitrary mismatched lists. The specialized equality preserves the exact binary mask and the nonzero-color mass conditions. Empty word gives D=0 and a return at every point, so the zero-residue equivalence itself does not imply a finite or injective geometric count; the manuscript's s>0 premise is essential for the finite cyclic group and unique return point. The return need not have least period equal to the word length. No total cardinality result yet.

Candidate [run 50485169472 job 155775519542](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50485169472/job/155775519542) queued at lookup; actual logs returned 404 BlobNotFound. No candidate theorem verified until exact SHA build and axiom audit pass. 

Fetched STATUS, Backlog, FORMALIZATION, 48 root imports, Entropy, Period and manuscript (focused triangle and count review, 396869 characters). Local lean/lake unavailable and direct GitHub DNS failed; connector works. No independent replay, exhaustive semantic audit or manuscript compilation this pass. Outstanding: count of distinct integral points (bijection of fixed-mask words to zero residues, then injective return point image), quotient-polynomial isomorphism, intrinsicInterior equivalence, analytic bridges and complete semantic audit. Main and manuscript untouched; critical dimension and complementary product preserved. Discovery remains paused.


### 19 December — fixed-mask bijection verified; integer mass bridge candidate

Actual [job 155743866774](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50474857792/job/155743866774) checked out `326eeab6eabc625e44a726897687a1419cfad434`. Raw logs confirm 1,784 main build jobs, six auxiliary audit build jobs, **2,272** declarations under ColoredCarry within [propext, Classical.choice, Quot.sound]. The exact statements in the preceding entry, threeColorExpand_mask and threeColorCompress_eq_iff_of_mask_eq, individually printed [propext, Classical.choice, Quot.sound] and [propext], respectively: V at that exact commit. Nanoda skipped; lake check-lint failed and lint skipped. Starting head `972127fb983352a2c72b08d06c7ad7baffde8576` differs only in STATUS and FORMALIZATION (compare confirmed).

New candidate C (not V), integer positional mass bridge for manuscript thm:triangle and cor:count:

```lean
theorem threeColorSelectedMass_weights (c : CarryColor) (w : List CarryColor)
    (hc : c ≠ CarryColor.zero) (j : ℕ) :
    threeColorSelectedMass c (edgeMaskWeights j (colorBinaryMask w))
      (threeColorCompress w) = (2 : ℤ)^j * colorMass c w
```

Proof source: manuscript h_i weights and A,B,G partition sums; induction on the full word using colorMass, colorScale_eq, colorMaskCount_binary, edgeMaskWeights, threeColorCompress and integer ring identities. The new recursive sum truncates mismatched input lengths; the stated inputs match by prior verified length lemmas. Nonzero-color premise is essential: w=[zero], c=zero, j=0 gives left 0, right 1. This establishes only the integer mass correspondence if CI passes; no modular or total cardinality claim yet. No new discovery.

Re-read STATUS, Backlog, FORMALIZATION, root imports, Entropy, Period, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (focused triangle/count proof). No independent kernel replay or exhaustive semantic audit in this pass. Remaining: modular carry equivalence, distinct integral candidate count, quotient-polynomial isomorphism, intrinsicInterior equivalence, analytic bridges and complete semantic audit. Manuscript and main untouched, critical dimension and complementary product preserved. Candidate CI must pass before assigning V.


Candidate checkpoint: `da509cc8289c1e10cd7164d2256592f4208335ad`, [run 50479849909 job 155759321203](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50479849909/job/155759321203), queued at lookup; raw log request returned 404 BlobNotFound. Compare confirmed +31/-0 Lean lines and only these two inventory documents changed otherwise. No verified increment until exact candidate build and audit pass.

### 19 December — compression/reconstruction audit passed; fixed-mask bijection candidates

Actual [job 155725696295](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50469062061/job/155725696295) checked out `1a2b5eb692b61ff220e711c79365291d7a23d796`. Main build 1,784 jobs; auxiliary audit build 6 jobs; **2,270** declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. The four exact statements in the preceding entry (threeColorCompress_length, threeColorCompress_no_zero, threeColorExpand_compress, threeColorCompress_expand) printed only the allowed axioms (first three propext alone); status V at that exact commit. Increase of 29 is declarations, not theorems. Nanoda and lint skipped (lake check-lint failed). Starting head `53e2bb58afcc76820b9b747cec819f47ac33b6ad` differs only in STATUS and FORMALIZATION (compare confirmed); no push workflow run at that documentation-only SHA.

Two new candidates (C, not V) finish the elementary fixed-mask inverse argument from manuscript cor:count, but do not yet prove the weighted residue/carry or geometric cardinality correspondence.

```lean
theorem threeColorExpand_mask (b : List Bool) (w : List CarryColor)
    (hl : w.length = colorMaskCount b) (hn : CarryColor.zero ∉ w) :
    colorBinaryMask (threeColorExpand b w) = b

theorem threeColorCompress_eq_iff_of_mask_eq (u v : List CarryColor)
    (hm : colorBinaryMask u = colorBinaryMask v) :
    threeColorCompress u = threeColorCompress v ↔ u = v
```

Proof sources/dependencies: marked-word interpretation in cor:count; induction on mask with colorMaskCount, colorBinaryMask, threeColorExpand and List.mem_cons_of_mem for mask preservation; the verified threeColorExpand_compress and congrArg for fixed-mask injectivity. Retain exact-length and nonzero-color assumptions of the inverse domain (no claim of wider coverage). A true bit expanded with [zero] violates mask preservation even at matching length. Compression alone cannot be globally injective: [one,zero] and [zero,one] have the same compression but different masks. Together with the four prior verified lemmas these candidates give the bijection on the intended domains once CI passes. No primitive-cycle claim.

Fetched STATUS, Backlog, FORMALIZATION, 48 root imports, workflow, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (focused cor:count review), Entropy, Period, Parity, ParityCoding and Symbolic. No line-leading admissions found in the last three modules; not an exhaustive semantic audit. No independent local kernel replay. Outstanding: weighted-residue-to-carry congruence, distinct integral candidate cardinality, quotient-polynomial isomorphism, intrinsicInterior API equivalence, analytic bridges and full corpus audit. Main and manuscript untouched; critical dimension and complementary product preserved. Discovery paused. Candidate SHA/job to be recorded after push; check actual CI before further proof edits.

Candidate checkpoint: `326eeab6eabc625e44a726897687a1419cfad434`, [run 50474857792 job 155743866774](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50474857792/job/155743866774), queued at lookup; actual log request returned 404 BlobNotFound. Candidate diff confirmed +51/-0 Lean lines. No verified increment until the exact commit's build and audit pass.

### 19 December — weighted-residue repair verified; ordered mask compression candidates

Actual [job 155708447462](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50463571143/job/155708447462) checked out `9e5239ac84b0bdcc63e09a3e8f463cf3e4334e77`. Main build 1,784 jobs; auxiliary audit build 6 jobs; **2,241** declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. The explicit print for `ColoredCarry.mem_threeColorResidueWords_iff` at Entropy.lean:3241 confirms exactly that allowlist; V at that exact commit. Increase of 21 is declarations, not theorems. Nanoda skipped and check-lint failed, so lint skipped. Starting head `9d28a58f25d734593f75d7536708ae57971c66f0` is two commits ahead of the verified repair with only STATUS and FORMALIZATION changes (compare verified); no separate workflow run for that documentation head.

Next candidate (C, not V): ordered compression and reconstruction of the nonzero letters for the fixed-mask total-count bridge in manuscript cor:count. Exact statements:

```lean
theorem threeColorCompress_length (w : List CarryColor) :
    (threeColorCompress w).length = colorOddCount w

theorem threeColorCompress_no_zero (w : List CarryColor) :
    CarryColor.zero ∉ threeColorCompress w

theorem threeColorExpand_compress (w : List CarryColor) :
    threeColorExpand (colorBinaryMask w) (threeColorCompress w) = w

theorem threeColorCompress_expand (b : List Bool) (w : List CarryColor)
    (hl : w.length = colorMaskCount b) (hn : CarryColor.zero ∉ w) :
    threeColorCompress (threeColorExpand b w) = w
```

Proof source: manuscript cor:count, marked-word interpretation; induction on full word or mask, using the new recursive threeColorCompress/threeColorExpand, colorBinaryMask, colorOddCount, colorMaskCount, List.mem_cons_of_mem. Exact-length and nonzero hypotheses are required: with empty mask and word [one], compression after expansion is []; with mask [true] and word [zero], it is also [], despite equal lengths. Reconstruction defaults to one if a true mask position has no remaining letter; that default is outside the inverse theorem's domain. No claim yet that expansion preserves a valid mask (next lemma), or that its weighted residue agrees with the cleared carry. No primitive-cycle count, new discovery, or changed manuscript claim. Candidate code is in this commit; CI must be checked at its exact SHA before assigning V.

Candidate checkpoint: `1a2b5eb692b61ff220e711c79365291d7a23d796`, [run 50469062061 job 155725696295](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50469062061/job/155725696295), in progress at last lookup; actual log request returned 404 BlobNotFound. Candidate diff is 72 Lean additions, zero deletions. No verified count increment for this candidate until its own build and audit complete.

Fetched STATUS, Backlog, FORMALIZATION, 48 root imports, manuscript (focused cor:count), Entropy, Period and seven supporting modules EvenCharge, DropSum, DualSum, QuarterShift, OrderedSums, EndpointDefect, InverseLift; no line-leading admissions in those seven. This is not exhaustive semantic review. No local Lean replay. Outstanding: expansion mask preservation, weighted-residue-to-carry congruence, distinct integral candidate cardinality, quotient-polynomial isomorphism, intrinsicInterior API equivalence, analytic bridges and full corpus audit. Main and manuscript untouched; critical dimension and complementary product preserved. Discovery paused.



### 19 December — weighted-residue membership CI failure and cancellation repair

Actual [failed job 155691589910](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50458237277/job/155691589910) for candidate `561b2285d9fc25cf41b2e366f8b23d1cb223bdbc`: Entropy.lean:3224:7 unknown tactic (abel not imported); unsolved goals at 3222:4, 3220:32, 3207:47. The printed axiom set for mem_threeColorResidueWords_iff includes sorryAx from elaboration failure; lake build failed and the separate axiom-audit action was skipped. Status: failed candidate, not V; this is a proof-script failure, not a counterexample to the statement. No explicit admission added. Compare to starting head `220211daea4406241c34d71078c38d9ecf7e9171` showed only STATUS and FORMALIZATION changes. Re-read actual [last successful job 155674297137](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50452716243/job/155674297137) at `037a374ee25a67587035e7c659cc6777f21c54c2`: 1,784 main build jobs, 6 auxiliary audit jobs, 2,220 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. No increase in verified count this pass.

[Repair 9e5239a](https://github.com/h2ocoder/colored-carry-geometry/commit/9e5239ac84b0bdcc63e09a3e8f463cf3e4334e77) replaces the two abel invocations with explicit add_assoc, add_comm, add_neg_cancel and add_zero rewrites in the local shift equivalence. Diff: Entropy.lean only, +4/-3. No statement or hypothesis changes.

```lean
theorem mem_threeColorResidueWords_iff (m : ℕ) (a : List ℤ)
    (r : ZMod m × ZMod m) (w : List CarryColor) :
    w ∈ threeColorResidueWords m a r ↔
      w.length = a.length ∧ CarryColor.zero ∉ w ∧
        threeColorWeightedResidue m a w = r
```

Proof source: manuscript cor:count and thm:triangle congruence; dependencies: threeColorResidueWords, threeColorWeightedResidue, Finset.mem_image, List.cons.inj, Finset.mem_union, additive group laws, induction on weights. Status C at repair commit, awaiting [run 50463571143 job 155708447462](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50463571143/job/155708447462), in progress; raw logs returned 404 BlobNotFound. The rest of the proof may expose additional errors once cancellation elaborates. Length matching prevents truncation (nonempty zero-weight word vs empty weight list), zero colors must be excluded even if their residue coincides with an allowed color. No new theorem, discovery, or claims about primitive cycles.

Re-fetched STATUS, Backlog, FORMALIZATION, root 48 imports, Entropy, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (focused review of cor:count), and twelve supporting modules WindowDivisors, MixedDigits, ShellCrossing, TraceRecovery, Transition, ResonantClosure, PrefixGap, TraceRatio, RotationGap, OrbitFingerprint, MergedEndpoint, RuleQueries; no line-leading admissions found in these twelve, not exhaustive semantic review. Local lean/lake absent; git DNS resolution failed. No independent local replay. Mask compression/expansion bijection, weighted-residue-to-carry congruence, integral candidate cardinality, quotient-polynomial isomorphism, intrinsicInterior API equivalence, analytic bridges and full semantic audit remain outstanding. Main and manuscript untouched; critical dimension and complementary product preserved. Check exact repair CI before further edits; discovery paused.


### 19 December — rank-two word-count audit passed; weighted-residue membership candidate

Actual [job 155674297137](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50452716243/job/155674297137) logs confirm checkout `037a374ee25a67587035e7c659cc6777f21c54c2`, main build 1,784 jobs (also replayed), auxiliary audit build 6 jobs, and **2,220** declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both build and axiom-audit succeeded. The exact three statements in the preceding rank-two word-count entry (threeColorResidueWords_card_nil, threeColorResidueWords_card_cons, threeColorResidueProduct_coeff_words) individually printed only that allowlist: V at that exact commit. Increase of 13 is declarations, not 13 theorems. Nanoda skipped; lake check-lint failed and lint skipped; no independent local replay. Starting branch head `1217cfd1ede32b46c4f3c4ebff558c6bd5d1393c` differed only in STATUS and FORMALIZATION (verified via compare).

New [candidate 561b228](https://github.com/h2ocoder/colored-carry-geometry/commit/561b2285d9fc25cf41b2e366f8b23d1cb223bdbc) adds 56 Lean lines, no deletions, in Entropy.lean. Exact statement (C, not V):

```lean
theorem mem_threeColorResidueWords_iff (m : ℕ) (a : List ℤ)
    (r : ZMod m × ZMod m) (w : List CarryColor) :
    w ∈ threeColorResidueWords m a r ↔
      w.length = a.length ∧ CarryColor.zero ∉ w ∧
        threeColorWeightedResidue m a w = r
```

Proof source: manuscript cor:count computational paragraph and thm:triangle congruence. The weighted residue is the recursive sum of vectors (x,0), (0,x), (-x,-x) for one, omega, omegaSq; zero maps to zero but is excluded in the theorem. Mismatched list lengths truncate the sum, hence the explicit length premise on the membership side is essential: a nonempty zero-weight word cannot belong to the empty-weight enumeration, even with sum zero. Zero color is not an allowed fourth choice, even if its residue equals an allowed color. Dependencies: existing threeColorResidueWords definition, Finset.mem_image, List.cons.inj, Finset.mem_union, additive group cancellation (abel) and induction on weights. No weakened hypotheses or new axioms/admissions. Still need the mask compression/expansion bijection and weighted-residue-to-colorCarry congruence, followed by integral point cardinality via the existing uniqueness and return lemmas; no claim of that bridge, primitive cycle enumeration or analytic result.

Candidate [job 155691589910](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50458237277/job/155691589910), queued, no conclusion; raw log request returned 404 BlobNotFound. Check actual logs for this exact candidate before further proof edits.

Re-fetched STATUS, Backlog, FORMALIZATION, 48 root imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (focused cor:count and thm:triangle review), Entropy, and twelve additional supporting modules (ValleyTrace, ResidueOperator, VisitPacking, HeightOperator, PairedWindows, ThreeWindows, WindowCertificate, AgreementBudget, Overlap, Shear, PrimeCuts, CarryFrequency). No obvious line-leading proof admission in those twelve; not exhaustive semantic auditing. Local Lean/lake absent and direct GitHub DNS resolution failed; connector operational. Outstanding total count geometric bridge, quotient-polynomial isomorphism, intrinsicInterior API equivalence, analytic bridges and exhaustive semantic corpus audit. Main and manuscript untouched; critical dimension and complementary product preserved. Discovery remains paused.


### 19 December — rank-two coefficient recurrence verified; finite color-word counting candidates

Actual [job 155655846400](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50446878485/job/155655846400) raw logs confirm checkout `ff548104a1617ab8cf37d3cfd2c863d3857b988d`, 1,784 successful main build jobs, six auxiliary audit build jobs, and **2,207** declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Build and axiom audit succeeded; both threeColorResidueProduct_coeff_nil and threeColorResidueProduct_coeff_cons individually printed the allowlist and are V at that exact commit. Increase of eight is a declaration count, not a theorem count. Nanoda and lint skipped (lake check-lint failed); no independent local replay. Starting head 23bbf7ee2a018d2fa7e2b8c7796633e49fda9354 differed from the verified commit only in these two documents.

New [candidate 037a374](https://github.com/h2ocoder/colored-carry-geometry/commit/037a374ee25a67587035e7c659cc6777f21c54c2) adds 78 lines in Entropy.lean, no deletions. Exact candidate statements (C, not V):

```lean
theorem threeColorResidueWords_card_nil (m : ℕ) (r : ZMod m × ZMod m) :
    (threeColorResidueWords m [] r).card = if 0 = r then 1 else 0

theorem threeColorResidueWords_card_cons (m : ℕ) (x : ℤ) (a : List ℤ)
    (r : ZMod m × ZMod m) :
    (threeColorResidueWords m (x :: a) r).card =
      (threeColorResidueWords m a (r + -((x : ZMod m), 0))).card +
      (threeColorResidueWords m a (r + -(0, (x : ZMod m)))).card +
      (threeColorResidueWords m a
        (r + -(-(x : ZMod m), -(x : ZMod m)))).card

theorem threeColorResidueProduct_coeff_words (m : ℕ) (a : List ℤ)
    (r : ZMod m × ZMod m) :
    (threeColorResidueProduct m a).coeff r =
      ((threeColorResidueWords m a r).card : ℤ)
```

Proof source: manuscript cor:count computational paragraph (total count of marked words), with the new enumeration taking the empty word only at residue zero and prefixing one, omega, omegaSq at their corresponding shifted targets. Dependencies: Finset.mem_image, List.cons.inj, Finset.disjoint_left, Finset.card_image_iff, Finset.card_union_of_disjoint, Nat.cast_add, and the two verified rank-two coefficient recurrences. Distinct prefixes are disjoint even for identical shifts; modulus one with one weight contributes three distinct words, not one. The generic identity holds for m=0 but finite cyclic interpretation requires positive modulus. Still need independent membership characterization as a weighted vector sum and correspondence with mask-constrained full itineraries and distinct integral candidates; no claim of that bridge or primitive cycle enumeration. No theorem statement weakened, no admissions or new axioms introduced.

Candidate CI: [run 50452716243, job 155674297137](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50452716243/job/155674297137) in progress, no conclusion; raw logs returned 404 BlobNotFound. Check actual logs for exact candidate commit before further proof edits.

Re-fetched STATUS, Backlog, FORMALIZATION, all 48 root imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (focused review of cor:count), Entropy and 16 supporting modules (Symbolic, CompanionBound, ParityCoding, IntegralComplement, DenominatorClock, GlobalClock, TotientBound, SuccessorCapacity, FiniteHeight, Parity, Rational, Sparsity, Precision, Contraction, Period, Valley). No obvious line-leading admissions in the 16 supporting modules; screening is not a full semantic audit. Local lean unavailable and direct git network resolution failed; connector remains functional. Outstanding: total count geometric bridge, quotient-polynomial isomorphism, intrinsicInterior API equivalence, analytic bridges, exhaustive semantic corpus audit. Main and manuscript untouched, critical dimension and complementary product preserved. Discovery paused.


### 18 December — exact edge-count bridge verified; rank-two coefficient recurrence candidates

Actual [job 155637453372](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50441143148/job/155637453372) raw logs confirm checkout `778e4bdc5d27e37f3b6173ce89d15158d5f8186f`, successful main build (1,784 jobs), auxiliary audit build (6 jobs), and **2,199** declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both build and axiom audit succeeded. The three statements immediately below, edgeResidueProduct_modulus_pos, edgeResidueProduct_zero_coeff_ordinal and integralThreeEdgePoints_card_groupRing, are V at that exact commit; each explicitly printed only allowlisted axioms. The starting head c47cfecd85887e76e593c47482d086bc8b87ba8c differed only in STATUS and FORMALIZATION. Nanoda skipped, check-lint failed so lint skipped; independent local replay not performed.

New [candidate ff548104](https://github.com/h2ocoder/colored-carry-geometry/commit/ff548104a1617ab8cf37d3cfd2c863d3857b988d) introduces the actual Mathlib group algebra on two cyclic coordinates, and its empty-product and three-term coefficient recurrence. Exact new statements (C, not V):

```lean
theorem threeColorResidueProduct_coeff_nil (m : ℕ)
    (r : ZMod m × ZMod m) :
    (threeColorResidueProduct m []).coeff r =
      if 0 = r then 1 else 0

theorem threeColorResidueProduct_coeff_cons (m : ℕ) (x : ℤ)
    (a : List ℤ) (r : ZMod m × ZMod m) :
    (threeColorResidueProduct m (x :: a)).coeff r =
      (threeColorResidueProduct m a).coeff (r + -((x : ZMod m), 0)) +
      (threeColorResidueProduct m a).coeff (r + -(0, (x : ZMod m))) +
      (threeColorResidueProduct m a).coeff
        (r + -(-(x : ZMod m), -(x : ZMod m)))
```

Proof source: manuscript cor:count computational paragraph, total-count coefficient of the product of X^h + Y^h + X^(-h)Y^(-h). Definition uses integer coefficients and single monomials at (x,0),(0,x),(-x,-x), recursively multiplied. Dependencies: Mathlib AddMonoidAlgebra.one_def, coeff_single_apply, distributivity, coeff_mul_single_apply and mul_one; modeled on verified edgeResidueProduct_coeff. No color choices are deduplicated: for m=1 a one-weight factor has zero coefficient 3, not 1 (here zero coefficient means coefficient at the zero group element). Modulus zero is allowed generically but not finite; the manuscript's nonempty odd itinerary supplies m>0 via the newly verified edgeResidueProduct_modulus_pos. These are algebraic recurrences, not yet the counting theorem: still need a three-choice enumeration recurrence and its identification with the manuscript's color-word congruence filter and distinct integral candidates. No new assumptions in the existing theorems.

[Candidate run 50446878485 job 155655846400](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50446878485/job/155655846400) queued, no conclusion; raw logs returned 404 BlobNotFound. Check exact CI before further proof edits. Re-read STATUS, Backlog, FORMALIZATION, root 48 imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (especially cor:count), and twelve supporting modules Entropy, Symbolic, CompanionBound, ParityCoding, IntegralComplement, DenominatorClock, GlobalClock, TotientBound, SuccessorCapacity, FiniteHeight, Parity, Rational. No obvious line-leading admission in those modules; attempted broader module fetch hit tool-call limit, not an exhaustive audit. Main and manuscript untouched; critical dimension and complementary product preserved. Remaining gaps also include quotient-polynomial isomorphism, intrinsicInterior API equivalence, analytic bridges and complete semantic corpus audit. Discovery remains paused.


### 18 December — repaired group-ring coefficient verified; geometric count bridge candidates

Actual [job 155620344977](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50435899171/job/155620344977) raw logs confirm checkout `fd8d184408935d1a4b8dc645a00f982bd24fb3bf`: successful main build (1,784 jobs), auxiliary audit build (6 jobs), and 2,196 declarations under ColoredCarry all within [propext, Classical.choice, Quot.sound]. Build and axiom-audit actions both succeeded. All three prior candidates edgeResidueChoices_card_nil, edgeResidueProduct_coeff and edgeResidueProduct_zero_coeff explicitly printed only these axioms and are V at this exact commit, superseding the failed/pending records below. Increase of 13 counts declarations, not theorem statements. Nanoda skipped; lake check-lint failed, lint skipped; no independent local replay. Starting branch head c7bfdd2a20b9184de1c74f4455b29da517a987c8 was two commits ahead of fd8d184, only these two documentation files changed.

New [candidate 778e4bd](https://github.com/h2ocoder/colored-carry-geometry/commit/778e4bdc5d27e37f3b6173ce89d15158d5f8186f) adds 34 Lean lines without deletion in Entropy.lean, connecting the now verified group-ring identity to the manuscript cor:count. Exact statements (C, not V):

```lean
theorem edgeResidueProduct_modulus_pos (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    0 < (colorDenom v).natAbs

theorem edgeResidueProduct_zero_coeff_ordinal (v : List CarryColor) :
    (edgeResidueProduct (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0 =
      ((edgeOrdinalZeroResidueSubsets v).card : ℤ)

theorem integralThreeEdgePoints_card_groupRing (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralThreeEdgePoints v).card =
      if |colorDenom v| ∣ colorWeightSum v then
        3 * (((edgeResidueProduct (colorDenom v).natAbs
          (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0).toNat - 2)
      else 0
```

Proof sources/dependencies: cor:count and its computational paragraph, Entropy.lean; respectively colorDenom_ne_zero and Int.natAbs_pos (positive odd count forces nonempty word); edgeResidueProduct_zero_coeff and edgeOrdinalZeroResidueSubsets_card; edgeResidueProduct_zero_coeff, integer-to-natural simplification and integralThreeEdgePoints_card_abs. Empty word has D=0 (not finite cyclic modulus), hence positive odd count retained for the modulus and geometric cardinality; generic coefficient identity still valid for ZMod 0. Coefficient is nonnegative by equality to a cardinality; toNat is not an unjustified truncation. Empty and full subsets must be distinct for subtracting two; divisibility of H retained, and counts marked points not necessarily primitive cycles. Quotient polynomial isomorphism and two-dimensional group ring still not formalized. No prior theorem weakened; no new admissions or axioms.

[Candidate run 50441143148 job 155637453372](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50441143148/job/155637453372) queued, no conclusion; raw logs 404 BlobNotFound. Check exact candidate CI before more proof work. Re-fetched STATUS, Backlog, FORMALIZATION, 48 root imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (cor:count and computational paragraph), and twelve modules Entropy, Symbolic, CompanionBound, ParityCoding, IntegralComplement, DenominatorClock, GlobalClock, TotientBound, SuccessorCapacity, FiniteHeight, Parity, Rational. No obvious line-leading sorry/admit/axiom in these twelve, not exhaustive semantic review. Public Int.natAbs_pos API checked. Main and manuscript unchanged, critical dimension and complementary product preserved. Remaining gaps include actual two-dimensional generating-function correspondence, quotient-polynomial isomorphism, intrinsicInterior API equivalence, analytic bridges and exhaustive semantic corpus audit. Discovery paused.


### 18 December — repair failed integer group-ring build (no new claims)

Retrieved actual [failed job 155599014119](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50429465536/job/155599014119) for candidate `9968ff631161d409d36fe85d115427e562a28661`. The build fails at Entropy.lean:3003:10: "Function expected at eq_comm"; Lean's equality symmetry is an equivalence with implicit arguments. The base-cardinality lemma printed only the allowlist, but the failed coefficient proof and its zero specialization printed sorryAx (Lean error recovery, not an explicit source admission). The required build failed, axiom-audit and independent checks were skipped, so none of the three candidates are V at that commit. No successful audited-declaration count exists for that run.

Re-fetched actual [successful job 155579884423](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50423674800/job/155579884423): exact checkout `4cbb38a43468ac0506882611a54598b3e857f747`, 1,783 build jobs and 6 auxiliary audit build jobs, 2,183 declarations under ColoredCarry within [propext, Classical.choice, Quot.sound]. This remains the last confirmed V checkpoint.

Starting branch head `a3a10df0cda4641ccf082dfb56aefff742cb37b9` differed from the failed candidate only by the two inventory/status edits. Repair [fd8d184](https://github.com/h2ocoder/colored-carry-geometry/commit/fd8d184408935d1a4b8dc645a00f982bd24fb3bf) changes only Entropy.lean (+4/-2). Use a typed calc equivalence via eq_comm, followed by ZMod.intCast_eq_intCast_iff_dvd_sub r 0 m and explicit Int.cast_zero/zero_sub simplifications. The orientation matters: Mathlib's divisibility is b-a, so r then 0 gives -r. No theorem statement, hypothesis, definition or prior result changed. The three exact candidate statements, proof sources, dependencies and limitations in the next entry remain applicable. Public Mathlib ZMod Basic API documentation consulted. No new axiom or proof admission introduced.

[Repair job 155620344977](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50435899171/job/155620344977) is in progress; raw log request returned 404 BlobNotFound. All three candidate declarations remain C (failed at prior commit, repair pending). Check exact repair CI before any further proof edits. No new discovery.

Re-fetched STATUS, Backlog, FORMALIZATION, 48 root imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (cor:count and its computational form), Entropy, Parity, Rational, Symbolic, CompanionBound, ParityCoding, IntegralComplement, DenominatorClock, GlobalClock, TotientBound, SuccessorCapacity and FiniteHeight. Twelve modules screened for obvious line-leading admission tokens, none found; not an exhaustive semantic audit or local replay. Remaining gaps include the two-dimensional group-ring identity, quotient-polynomial isomorphism, intrinsicInterior API equivalence, analytic bridges and full semantic corpus audit. Main and manuscript unchanged, critical dimension and complementary product preserved.



### 18 December — finite residue recursion verified; integer group-ring coefficient candidates

Actual [job 155579884423](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50423674800/job/155579884423) raw logs confirm checkout `4cbb38a43468ac0506882611a54598b3e857f747`, successful build (1,783 jobs; audit executable 6 jobs), and 2,183 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. The four declarations mem_edgeResidueChoices_iff, edgeResidueChoices_cons, edgeResidueChoices_card_cons and edgeResidueChoices_zero_eq explicitly print only those axioms; V at that exact commit, superseding C below. The increase is eight audited declarations, not eight new theorems. Starting head b7721669179e5f63b2eaf4282255b3ec1d3bd4c3 differed only in STATUS and FORMALIZATION (two commits). Nanoda disabled/skipped; lake check-lint failed and lint skipped; no independent local replay.

New [candidate 9968ff6](https://github.com/h2ocoder/colored-carry-geometry/commit/9968ff631161d409d36fe85d115427e562a28661) adds 52 lines, no deletions, in lean/ColoredCarry/Entropy.lean, including the Mathlib AddMonoidAlgebra and ZMod imports. [Run 50429465536, job 155599014119](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50429465536/job/155599014119) was queued, without conclusion. The following statements are C, not V:

```lean
theorem edgeResidueChoices_card_nil (d r : ℤ) :
    (edgeResidueChoices [] d r).card = if d ∣ -r then 1 else 0

noncomputable def edgeResidueProduct (m : ℕ) :
    List ℤ → AddMonoidAlgebra ℤ (ZMod m)
  | [] => 1
  | x :: a => edgeResidueProduct m a * (1 + AddMonoidAlgebra.single (x : ZMod m) 1)

theorem edgeResidueProduct_coeff (m : ℕ) (a : List ℤ) (r : ℤ) :
    (edgeResidueProduct m a).coeff (r : ZMod m) =
      ((edgeResidueChoices a (m : ℤ) r).card : ℤ)

theorem edgeResidueProduct_zero_coeff (v : List CarryColor) :
    (edgeResidueProduct (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0 =
      ((edgeZeroResidueChoices v).card : ℤ)
```

Proof source: manuscript cor:count, computational form after the proof. Base case: the only length-zero Boolean word is empty, with selected sum zero. Coefficient induction uses multiplication by 1 + single x 1, distributivity, the Mathlib coefficient of a product by a singleton, ZMod integer cast/subtraction and divisibility equivalences, and verified edgeResidueChoices_card_cons. Specialization uses edgeResidueChoices_zero_eq and Int.natCast_natAbs. The reversed factor order is immaterial in this commutative cyclic group ring. Multiplicities are preserved (e.g. weights [1,1], modulus 3, residue 1 contribute twice). For the manuscript's finite cyclic group ring require M>0, justified by nonempty itinerary and colorDenom_ne_zero; the generic arithmetic statement also permits m=0, for which ZMod 0 represents integers rather than a finite group. Positive odd count remains necessary for the manuscript's nondegenerate triangle and open-edge count. This is the group-algebra formulation of the coefficient, not a separate formal isomorphism to the quotient polynomial ring. The two-dimensional three-color generating function, intrinsicInterior API correspondence, analytic bridges, and exhaustive semantic claim audit remain outstanding.

Fetched STATUS, Backlog, FORMALIZATION, root imports (48), Entropy, Rational, Parity, Symbolic, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; focused review of cor:count and related finite definitions, not an exhaustive audit or manuscript recompilation. Obvious line-leading admission scan of four modules found none. Public Mathlib API documentation consulted; compatibility with pinned v4.35.0-rc3 remains to be checked by CI. Main and manuscript unchanged; critical-dimension and complementary-product statements preserved. Discovery paused. Check actual candidate CI before any further edits to proofs; fix failures first.



### 18 December — vertex classification verified; finite subset coefficient recursion candidates

Actual [job 155555164645](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50416327122/job/155555164645) raw logs (19 December UTC) confirm checkout `24cc5d31ec533f029b26d9e99d2e0d462124706e`, successful build (1,783 jobs; audit executable 6 jobs), and 2,175 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. The six `carryTriangle_eq_vertex_{one,omega,omegaSq}_iff` and `coloredRationalCandidate_eq_vertex_{one,omega,omegaSq}_iff` declarations explicitly print only those axioms; V at that exact commit, superseding the C status and retaining exact statements/dependencies in the earlier entry. Starting head 62a96c25698f3afc80588499b50e1a55ebf429cc was four commits ahead, differing only in STATUS and FORMALIZATION. No push workflow for that docs-only head. Nanoda skipped and lake check-lint failed, so lint skipped; no independent replay.

New [candidate 4cbb38a](https://github.com/h2ocoder/colored-carry-geometry/commit/4cbb38a43468ac0506882611a54598b3e857f747) adds 93 lines, zero deletions, to lean/ColoredCarry/Entropy.lean. [Run 50423674800, job 155579884423](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50423674800/job/155579884423) is in_progress; raw logs returned 404 BlobNotFound while running. All four following declarations are C, not V; check actual exact build and audit before editing further.

```lean
theorem mem_edgeResidueChoices_iff (a : List ℤ) (d r : ℤ) (t : List Bool) :
    t ∈ edgeResidueChoices a d r ↔
      t.length = a.length ∧ d ∣ edgeSelectedSum a t - r

theorem edgeResidueChoices_cons (x : ℤ) (a : List ℤ) (d r : ℤ) :
    edgeResidueChoices (x :: a) d r =
      ((edgeResidueChoices a d r).image (List.cons false)) ∪
      ((edgeResidueChoices a d (r-x)).image (List.cons true))

theorem edgeResidueChoices_card_cons (x : ℤ) (a : List ℤ) (d r : ℤ) :
    (edgeResidueChoices (x :: a) d r).card =
      (edgeResidueChoices a d r).card +
      (edgeResidueChoices a d (r-x)).card

theorem edgeResidueChoices_zero_eq (v : List CarryColor) :
    edgeResidueChoices (edgeMaskWeights 0 (colorBinaryMask v)) |colorDenom v| 0 =
      edgeZeroResidueChoices v
```

Proof source: manuscript cor:count immediately following the corollary, coefficient of X^0 in the product of (1+X^h). New definition filters edgeBoolWordsOfLength a.length by d dividing selected sum minus r; membership uses mem_edgeBoolWordsOfLength_iff; cons decomposition uses Boolean cases, edgeSelectedSum, Finset.mem_image/mem_union and integer arithmetic; card recurrence uses disjoint images (different first bits), injective List.cons and Finset.card_union_of_disjoint/card_image_iff. Specialization uses mem_edgeZeroResidueChoices_iff_abs_weighted, edgeMaskWeights_length and sub_zero. This is a finite arithmetic recurrence, not yet an identity involving a Mathlib group ring or quotient polynomial coefficient. Need base case and coefficient transport, then the three-color two-dimensional analogue. Multiplicities matter: a=[1,1], d=3, r=1 has two choices with the same sum, not one. Recurrence is valid even at d=0 as an exact equality filter, but the manuscript finite cyclic group ring uses M>0, justified by nonempty itinerary and colorDenom_ne_zero; s>0 remains required in the original triangle/edge-count formula. No assumption D>0. Counts are marked words, not primitive cycles. IntrinsicInterior API equivalence, full p-adic/analytic bridges and complete semantic audit remain separate gaps.

Fetched STATUS, Backlog, FORMALIZATION, all 48 root import lines, Rational, Entropy, Parity, Symbolic and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; focused review of thm:triangle and cor:count. Obvious line-leading admission scan of the four modules returned none; not exhaustive or semantic. Local replay not performed. Main and manuscript untouched; critical dimension and complementary product statements preserved. Discovery paused.


### 18 December — open-edge color support verified; vertex specialization candidates

Actual [job 155525250510](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50407479653/job/155525250510) raw logs confirm checkout `8acf69ecb32141ac3cbc301132689e9edb9a7c38`, successful build (1,783 jobs; auxiliary audit executable 6 jobs), and 2,169 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. The four declarations `colorBarycentric_real_zero_iff`, `coloredRationalCandidate_mem_openSegment_one_omega_iff`, `coloredRationalCandidate_mem_openSegment_one_omegaSq_iff`, and `coloredRationalCandidate_mem_openSegment_omega_omegaSq_iff` are V at that exact commit, superseding C in the following entry (which records their statements and proof dependencies). Starting branch head `6770b1c76141dfbebda11e7d3178f3415186e12f` is two commits ahead with only additions to STATUS and FORMALIZATION. No push workflow returned for that docs-only head. Nanoda was disabled/skipped; lake check-lint failed so lint was skipped. No local replay.

New [candidate 24cc5d3](https://github.com/h2ocoder/colored-carry-geometry/commit/24cc5d31ec533f029b26d9e99d2e0d462124706e) adds 139 lines without deletions to lean/ColoredCarry/Rational.lean. [Run 50416327122](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50416327122) was in_progress (no conclusion) when queried; no successful raw build and axiom-audit evidence for this commit has been established. [Job 155555164645](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50416327122/job/155555164645) is in progress; raw log retrieval returned 404 BlobNotFound. Recheck before editing proofs. The six following declarations are C, not V.

```lean
theorem carryTriangle_eq_vertex_one_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) = ((r,0) : ℝ × ℝ) ↔ b = 0 ∧ g = 0

theorem carryTriangle_eq_vertex_omega_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) = ((0,r) : ℝ × ℝ) ↔ a = 0 ∧ g = 0

theorem carryTriangle_eq_vertex_omegaSq_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) = ((-r,-r) : ℝ × ℝ) ↔ a = 0 ∧ b = 0

theorem coloredRationalCandidate_eq_vertex_one_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) =
      ((((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),0) : ℝ × ℝ) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∉ w ∧ CarryColor.omegaSq ∉ w

theorem coloredRationalCandidate_eq_vertex_omega_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) =
      ((0,((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) : ℝ × ℝ) ↔
      CarryColor.omega ∈ w ∧ CarryColor.one ∉ w ∧ CarryColor.omegaSq ∉ w

theorem coloredRationalCandidate_eq_vertex_omegaSq_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) =
      ((-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),-((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) : ℝ × ℝ) ↔
      CarryColor.omegaSq ∈ w ∧ CarryColor.one ∉ w ∧ CarryColor.omega ∉ w
```

Proof source: manuscript thm:triangle (vertices use one color). Generic dependencies: carryTriangle_real_affine_iff, nonzero signed scale, normalized affine coordinates; evaluate the inverse affine formulas at each vertex and recover the two vanishing coefficients. Specialized dependencies: coloredRationalCandidate_real_barycentric, colorTriangle_real_scale_ne_zero, colorBarycentric_real_pos_iff, colorBarycentric_real_zero_iff, corresponding generic vertex criterion. Normalization forces the surviving coefficient to equal one when the other two vanish. Limitations: at r=0 all three vertices coincide; choosing (a,b,g)=(0,1,0) gives (x,y)=(0,0) but falsifies the one-vertex criterion without hr. All-even words likewise degenerate; hs retained. No restriction D>0. Even positions allowed; this is a geometric classification of rational candidates, not integrality or an existence assertion. The previously audited openSegment equivalences do not separately establish the intrinsicInterior API correspondence. Group-ring counting formula, analytic bridges, independent replay and complete semantic audit remain outstanding.

Fetched STATUS, Backlog, FORMALIZATION, all 48 root imports (import list), Rational, Parity, Entropy, Symbolic and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; focused review of thm:triangle and cor:count, not exhaustive review of every proof. Screened Parity, Entropy, Symbolic for line-leading admissions; none found, not a semantic audit. Main and manuscript untouched; critical-dimension and complementary-product statements preserved. Discovery paused. Check exact candidate CI before further proof edits; fix failures first.


### 18 December — generic open edges verified; color-support specializations

Actual [job 155495980739](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50398918479/job/155495980739) raw logs confirm checkout `4a50b7de1e95032ee1ac1526403ebf16928e69e2`, successful build (1,783 jobs; auxiliary audit executable build 6 jobs), and 2,165 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. The three carryTriangle_mem_openSegment_*_iff statements listed below are V at this exact commit, superseding their earlier C status. The starting head 65cdf63cc6bd9d768274f892970ccbb276d427ef was two commits ahead, differing only in STATUS and FORMALIZATION. Nanoda disabled/skipped; lake check-lint failed so lint was skipped. No independent local kernel replay.

New [candidate 8acf69e](https://github.com/h2ocoder/colored-carry-geometry/commit/8acf69ecb32141ac3cbc301132689e9edb9a7c38) adds 72 lines without deletions to lean/ColoredCarry/Rational.lean. [Job 155525250510](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50407479653/job/155525250510) was in progress when checked. All four following statements are C, not verified.

```lean
theorem colorBarycentric_real_zero_iff (c : CarryColor) (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (colorBarycentric c w : ℝ) = 0 ↔ c ∉ w

theorem coloredRationalCandidate_mem_openSegment_one_omega_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      openSegment ℝ ((((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),0) : ℝ × ℝ)
        (0,((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∉ w

theorem coloredRationalCandidate_mem_openSegment_one_omegaSq_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      openSegment ℝ ((((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),0) : ℝ × ℝ)
        (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),-((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) ↔
      CarryColor.one ∈ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.omega ∉ w

theorem coloredRationalCandidate_mem_openSegment_omega_omegaSq_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      openSegment ℝ ((0,((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) : ℝ × ℝ)
        (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),-((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) ↔
      CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.one ∉ w
```

Proof source: manuscript thm:triangle; each open edge is exactly the colorings using the endpoint colors and omitting the third. Dependencies: colorBarycentric_zero_iff and exact rational-to-real cast transport; coloredRationalCandidate_real_barycentric, colorTriangle_real_scale_ne_zero, the corresponding verified carryTriangle_mem_openSegment_*_iff, colorBarycentric_real_pos_iff and the new real-zero lemma. Proof strategy: rewrite actual open-segment membership by the generic affine criterion, then rewrite positivity and vanishing by occurrence and absence. Positive odd count is retained, which excludes an all-even itinerary (H=0, degenerate coincident vertices) and supplies nonzero signed scale. No positivity restriction on D. This is a classification of rational candidates, not a proof of their integrality; actual periodic points still require the congruence condition. Intrinsic-interior API equivalence is not separately established. Vertex specialization, group-ring coefficient formula, analytical bridges and complete semantic corpus audit remain outstanding.

Fetched STATUS, Backlog, FORMALIZATION, 48 root imports, Rational, Parity, Entropy, Audit.lean and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; focused review of thm:triangle and cor:count. Screened Parity, Entropy and Audit for obvious line-leading admissions, none detected; not exhaustive. Main and manuscript untouched; critical-dimension and complementary-product statements preserved. Discovery paused. Check exact candidate CI before further proof edits; fix failures first.


### 18 December — exact interior verified; three open-segment candidates

Actual [job 155460544273](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50388702066/job/155460544273) raw logs confirm checkout `41b79c336cd77d92f6e636161111635ae6bcd99f`, successful build (1,783 jobs; auxiliary build 6 jobs), and 2,162 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both carryTriangle_mem_interior_iff and coloredRationalCandidate_mem_interior_iff explicitly print only those axioms; V at that exact commit, superseding C below. Nanoda disabled and skipped; lake check-lint failed and lint was not run. The starting branch head 984562a8678073f7997a3c0985557622844d14bd differed only in STATUS and FORMALIZATION (two commits); no push workflow for that docs-only head.

New [candidate 4a50b7d](https://github.com/h2ocoder/colored-carry-geometry/commit/4a50b7de1e95032ee1ac1526403ebf16928e69e2) adds 85 lines to lean/ColoredCarry/Rational.lean, no deletions. [Job 155495980739](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50398918479/job/155495980739) queued when checked. C, not verified.

```lean
theorem carryTriangle_mem_openSegment_one_omega_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) ∈ openSegment ℝ ((r,0) : ℝ × ℝ) (0,r) ↔
      0 < a ∧ 0 < b ∧ g = 0

theorem carryTriangle_mem_openSegment_one_omegaSq_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) ∈ openSegment ℝ ((r,0) : ℝ × ℝ) (-r,-r) ↔
      0 < a ∧ 0 < g ∧ b = 0

theorem carryTriangle_mem_openSegment_omega_omegaSq_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) ∈ openSegment ℝ ((0,r) : ℝ × ℝ) (-r,-r) ↔
      0 < b ∧ 0 < g ∧ a = 0
```

Proof source: manuscript thm:triangle, exact face classification via normalized barycentric support. Dependencies: Mathlib openSegment (strict positive pair of coefficients summing to one), carryTriangle_real_affine_iff, product coordinate projections and elementary ring/linear arithmetic. Forward: extract the two segment coefficients, append a zero coefficient for the missing vertex, and identify them by uniqueness of normalized coordinates. Reverse: supply the two positive coefficients as the segment witnesses. Nonzero r is essential: at r=0 all vertices coincide and Mathlib openSegment of that point with itself contains the origin even for coefficients (1,0,0). No sign restriction on r. This does not yet specialize to color occurrence or prove a formal equivalence with Mathlib intrinsic interior; the open segment between distinct endpoints is the intended relative edge interior. Remaining: color support specialization, vertex geometric equivalence, group-ring coefficient counts, analytic consequences and semantic corpus audit.

Fetched STATUS, Backlog, FORMALIZATION, root imports (48), manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (focused on thm:triangle and cor:count), Rational, Entropy, Symbolic, ParityCoding and Audit.lean. Screened the latter four for obvious line-leading admissions; none found. Consulted Mathlib's public Segment documentation for openSegment; pinned version compatibility and local kernel replay not checked. No full semantic audit or manuscript recompilation. Main and manuscript untouched; critical dimension and complementary product preserved. Discovery paused. Check exact candidate CI before any further proof edits and repair failures first.


### 18 December — strict interior inclusion verified; exact interior candidates

Actual [job 155427531495](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50379406754/job/155427531495) raw logs confirm checkout `082355521c7d7623a06f3ebed9af95d2452fbbd8`, successful build (1,783 jobs), and 2,153 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both carryTriangle_mem_interior_of_strict and coloredRationalCandidate_mem_interior_of_colors print only these axioms; V at that exact commit, superseding C below. Nanoda disabled; lake check-lint failed and lint skipped. Comparison to starting head 9bb796c5422d7b518c74a250bc9e26bb37e66070 confirms only STATUS and FORMALIZATION changed in two commits.

New [candidate 41b79c3](https://github.com/h2ocoder/colored-carry-geometry/commit/41b79c336cd77d92f6e636161111635ae6bcd99f) adds 77 lines to lean/ColoredCarry/Rational.lean without removing prior statements. [Job 155460544273](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50388702066/job/155460544273) in progress when checked; C, not verified.

```lean
theorem carryTriangle_mem_interior_iff (r x y : ℝ) (hr : r ≠ 0) :
    (x,y) ∈ interior (convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))) ↔
      0 < 1 + 2*(x/r) - y/r ∧
      0 < 1 + 2*(y/r) - x/r ∧ 0 < 1 - x/r - y/r

theorem coloredRationalCandidate_mem_interior_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      interior (convexHull ℝ
        ({((colorWeightSum w : ℝ) / (colorDenom w : ℝ), 0),
          (0, (colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
          (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
           -((colorWeightSum w : ℝ) / (colorDenom w : ℝ)))} : Set (ℝ × ℝ))) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w
```

Proof source: manuscript thm:triangle, eq:triangle, positive barycentric coordinate characterization. First lemma uses openness of the preimage of the interior under two continuous paths (x±rt,y±rt), Metric.isOpen_iff to obtain positive nearby t, interior_subset and carryTriangle_mem_convexHull_halfplanes_iff to force the first two inequalities strictly positive for the minus path and the third strictly positive for the plus path. Converse reuses carryTriangle_mem_interior_of_strict. Second lemma uses coloredRationalCandidate_real_barycentric, colorTriangle_real_scale_ne_zero, carryTriangle_real_affine_iff, colorBarycentric_real_pos_iff and coloredRationalCandidate_mem_interior_of_colors. Both signs of r are supported; r=0 is excluded (strict normalized half-planes otherwise hold even at the origin of a singleton hull). The positive odd-count assumption excludes the all-even degenerate triangle. No assertion that rational candidates are integral or that their periods are primitive. Relative interiors of edges, group-ring counts, analytic bridge and full semantic audit remain.

Read STATUS, Backlog, FORMALIZATION, all 48 root imports, Rational and six supporting modules (Entropy, Symbolic, ParityCoding, Period, CompanionBound, FiniteHeight); screened those six for obvious line-leading proof admissions, none found. Fetched manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 and focused on thm:triangle and cor:count. Not an exhaustive semantic audit; no local Lean replay or manuscript recompilation performed. Main and manuscript untouched in this pass; critical dimension and complementary product preserved. Check actual exact candidate build and axiom audit before further proof work; fix any failures first. Discovery paused.



### 18 December — exact closed triangle verified; strict interior inclusion candidates

Actual [job 155387048586](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50367976894/job/155387048586) raw logs confirm checkout `25c73bfe86c5a5d399e36102c97523c68b90df69`, successful build (1,485 jobs), and 2,151 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both carryTriangle_mem_convexHull_iff and carryTriangle_mem_convexHull_halfplanes_iff explicitly print only these axioms; V at that exact commit, superseding C below. Nanoda disabled; lake check-lint failed and lint skipped. Starting head 16e7f3973d5b5bd9732b868d875d72cbf4384504 differs from verified source only in STATUS and FORMALIZATION (two commits).

New [candidate 0823555](https://github.com/h2ocoder/colored-carry-geometry/commit/082355521c7d7623a06f3ebed9af95d2452fbbd8) adds 56 lines in lean/ColoredCarry/Rational.lean, no deletions. Exact [job 155427531495](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50379406754/job/155427531495) in progress; C pending actual build and axiom audit.

```lean
theorem carryTriangle_mem_interior_of_strict (r x y : ℝ) (hr : r ≠ 0)
    (ha : 0 < 1 + 2*(x/r) - y/r) (hb : 0 < 1 + 2*(y/r) - x/r)
    (hg : 0 < 1 - x/r - y/r) :
    (x,y) ∈ interior (convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)))

theorem coloredRationalCandidate_mem_interior_of_colors (w : List CarryColor)
    (hs : 0 < colorOddCount w) (ha : CarryColor.one ∈ w)
    (hb : CarryColor.omega ∈ w) (hg : CarryColor.omegaSq ∈ w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      interior (convexHull ℝ
        ({((colorWeightSum w : ℝ) / (colorDenom w : ℝ), 0),
          (0, (colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
          (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
           -((colorWeightSum w : ℝ) / (colorDenom w : ℝ)))} : Set (ℝ × ℝ)))
```

Proof source: manuscript thm:triangle and eq:triangle, positive barycentric coordinates. First lemma constructs open intersection of strict continuous affine half-planes and uses carryTriangle_mem_convexHull_halfplanes_iff and interior_maximal. Second uses coloredRationalCandidate_real_barycentric, colorTriangle_real_scale_ne_zero, carryTriangle_real_pos_iff, and colorBarycentric_real_pos_iff. No restriction on sign of scale; r≠0 is necessary (r=0 makes all normalized inequalities strict even at the origin of the singleton hull, which has empty interior). This proves only the sufficient direction, not the reverse interior implication or relative interior of edges. Next check exact CI before extending; reverse direction, open-edge classification, group-ring counts, analytic claims and full semantic audit remain.

Read STATUS, Backlog, FORMALIZATION, all 48 root imports, manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (focused on triangle and count), Rational, Entropy, Symbolic, Parity, IntegralComplement, Precision and Contraction. Six supporting modules screened for obvious line-leading admissions, none found; not an exhaustive semantic audit. Public Mathlib Topology.Closure and Real.Lemmas documentation consulted; exact version still requires CI. No local replay or manuscript recompilation. Main and manuscript unchanged by this pass; critical dimension and complementary product preserved. Discovery paused.


### 18 December — convex hull inclusion verified; reverse convex hull candidates

Actual [job 155351773738](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50357837866/job/155351773738) raw logs confirm checkout `a9cb75e715d85db403253c8abda68fb7e3e70710`, successful build (1,485 jobs), and 2,147 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both carryTriangle_mem_convexHull and coloredRationalCandidate_mem_real_convexHull explicitly print only these axioms; V at that exact commit, superseding C below. Independent nanoda replay and lint skipped. Starting head 2ac82199a6886eee69ca510a954fa0c753599091 differs from the verified source only in STATUS and FORMALIZATION (two commits).

New [candidate 25c73bfe86c5a5d399e36102c97523c68b90df69](https://github.com/h2ocoder/colored-carry-geometry/commit/25c73bfe86c5a5d399e36102c97523c68b90df69) adds 58 Lean lines without deletions in lean/ColoredCarry/Rational.lean. Exact [job 155387048586](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50367976894/job/155387048586) in progress; raw logs returned 404 BlobNotFound. Both declarations C pending exact successful build and audit:

```lean
theorem carryTriangle_mem_convexHull_iff (r x y : ℝ) :
    (x,y) ∈ convexHull ℝ ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)) ↔
    ∃ a b g : ℝ, a+b+g = 1 ∧ x = (a-g)*r ∧ y = (b-g)*r ∧
      0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ g

theorem carryTriangle_mem_convexHull_halfplanes_iff (r x y : ℝ) (hr : r ≠ 0) :
    (x,y) ∈ convexHull ℝ ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)) ↔
    0 ≤ 1 + 2*(x/r) - y/r ∧
    0 ≤ 1 + 2*(y/r) - x/r ∧
    0 ≤ 1 - x/r - y/r
```

Proof source: manuscript thm:triangle, eq:triangle, normalized barycentric argument. The reverse inclusion constructs the convex set of nonnegative normalized affine combinations, proves all three vertices are in it and uses Mathlib convexHull_min; forward inclusion uses carryTriangle_mem_convexHull. Second theorem uses carryTriangle_real_nonneg_iff. The first equivalence remains valid at r=0, but the half-plane equivalence needs r≠0: at r=0 and (x,y)=(1,0), totalized division makes all three inequalities true while the convex hull is the singleton origin. Negative r allowed. These do not yet prove topological interior or relative interior of edges. Remaining: actual topological face classification, group-ring coefficient count, analytic formalization and semantic corpus audit.

Fetched STATUS, Backlog, FORMALIZATION, manuscript (396869 chars), all 48 root imports, Rational, Entropy and Symbolic. Focused review of manuscript triangle and exact edge count, relevant definitions and proofs; no full semantic audit. Public Mathlib Convex.Basic/Hull documentation checked; candidate pinned-version compilation pending. No local replay. Main and manuscript untouched by this pass; critical dimension and complementary product unchanged. Discovery paused.

### 18 December — real barycentric transport verified; actual convex hull membership candidates

Actual [job 155311786331](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50346335859/job/155311786331) logs confirm exact checkout `c3d087eb6a31ed5e9c684638e95187cfaa4fc5af`, 1,233 successful build jobs, and 2,145 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both coloredRationalCandidate_real_barycentric and colorTriangle_real_scale_ne_zero explicitly print only those axioms; V at that exact commit, superseding C below. Lint skipped after lake check-lint failed; nanoda disabled. Starting head 300221d79e2c79cfb8d76fd4ce62e54e9497d0b3 differs from the verified source only in STATUS and FORMALIZATION (two commits).

New [candidate a9cb75e715d85db403253c8abda68fb7e3e70710](https://github.com/h2ocoder/colored-carry-geometry/commit/a9cb75e715d85db403253c8abda68fb7e3e70710) adds 44 Lean lines without deletions in lean/ColoredCarry/Rational.lean. Exact [push job 155351773738](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50357837866/job/155351773738) in progress; raw logs returned 404 BlobNotFound at check. Both new declarations C until exact build and axiom audit:

```lean
theorem carryTriangle_mem_convexHull (r x y a b g : ℝ)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g) :
    (x,y) ∈ convexHull ℝ ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))

theorem coloredRationalCandidate_mem_real_convexHull (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      convexHull ℝ
        ({((colorWeightSum w : ℝ) / (colorDenom w : ℝ), 0),
          (0, (colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
          (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
           -((colorWeightSum w : ℝ) / (colorDenom w : ℝ)))} : Set (ℝ × ℝ))
```

Proof source manuscript thm:triangle (eq:triangle), actual convex hull inclusion. Generic lemma uses Mathlib.Analysis.Convex.Combination's mem_convexHull_of_exists_fintype on Fin 3, finite-sum expansion, and coordinate polynomial arithmetic. Specialization uses coloredRationalCandidate_real_barycentric and colorBarycentric_nonneg with exact_mod_cast. Generic inclusion works even at r=0 (no uniqueness or nondegeneracy asserted); specialization retains s>0. Negative scale permitted. This formalizes only inclusion, not the reverse half-plane characterization, interior, relative interior, or topological face theorem. At r=0 all vertices coincide, so a naive strict-positivity/interior equivalence is false. Group-ring counting, analytic claims and semantic corpus auditing remain outstanding.

Fetched STATUS, Backlog, FORMALIZATION, all 48 root import lines, Rational, Entropy and Symbolic, and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (reviewed triangle theorem and exact edge count). Initial wrong root-relative Lean/manuscript paths returned 404; recovered source via lean/ paths and manuscript via recorded blob SHA. Focused review, not exhaustive semantic audit. Mathlib public Combination and VecNotation documentation consulted for API; exact pinned version must still build in CI. No local replay or manuscript compilation performed. Main, manuscript, critical dimension and complementary product unchanged. Discovery paused.


### 18 December — strict real positivity verified; real barycentric transport candidates

Actual [job 155270790075](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50334549284/job/155270790075) logs confirm checkout `fe395b7f7b1f25cb0186c9607c12c3261bca5a00`, 1,233 successful build jobs and 2,143 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both `carryTriangle_real_pos_iff` and `colorBarycentric_real_pos_iff` explicitly print those axioms; V at that exact commit, superseding C below. Lint skipped after lake check-lint failed; nanoda disabled (no independent replay). Starting head `fdb04d18d2fce4a52b540f9a3f937666155fad10` differs from the verified source only in STATUS and FORMALIZATION.

New [candidate c3d087eb6a31ed5e9c684638e95187cfaa4fc5af](https://github.com/h2ocoder/colored-carry-geometry/commit/c3d087eb6a31ed5e9c684638e95187cfaa4fc5af) adds 36 Lean lines without deletions to Rational.lean. Exact [push job 155311786331](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50346335859/job/155311786331) was in progress. Raw job log unavailable: NOT_FOUND: Error code: NOT_FOUND; Error: GitHub API error 404: ﻿<?xml version="1.0" encoding="utf-8"?><Error><Code>BlobNotFound</Code><Message>The specified blob does not exist.
Re Both declarations C until exact build and audit evidence; check this commit before further Lean edits.

```lean
theorem coloredRationalCandidate_real_barycentric (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (colorBarycentric .one w : ℝ) + (colorBarycentric .omega w : ℝ) +
      (colorBarycentric .omegaSq w : ℝ) = 1 ∧
    ((coloredRationalCandidate w).1 : ℝ) =
      ((colorBarycentric .one w : ℝ) - (colorBarycentric .omegaSq w : ℝ)) *
        ((colorWeightSum w : ℝ) / (colorDenom w : ℝ)) ∧
    ((coloredRationalCandidate w).2 : ℝ) =
      ((colorBarycentric .omega w : ℝ) - (colorBarycentric .omegaSq w : ℝ)) *
        ((colorWeightSum w : ℝ) / (colorDenom w : ℝ))

theorem colorTriangle_real_scale_ne_zero (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (colorWeightSum w : ℝ) / (colorDenom w : ℝ) ≠ 0
```

Proof source manuscript thm:triangle, rational barycentric proof. First uses coloredRationalCandidate_barycentric, colorBarycentric_total, and exact_mod_cast; second uses colorWeightSum_pos and colorDenom_ne_zero, deriving w ≠ [] from positive odd count. Neither assumes D positive. The all-even nonempty word gives H=0 and degenerate scale; hence the second lemma cannot be extended to all nonempty words. These statements transport the actual candidate coordinates, not convexHull membership or topological interior. Remaining: real convex hull, relative-interior/open-edge classification, group-ring coefficient count, analytic claims and full semantic corpus audit. No new discovery.

Fetched STATUS, Backlog, FORMALIZATION, manuscript, root imports, Rational, Entropy, Symbolic and Parity; inspected triangle proof and relevant rational lemmas. No obvious line-leading sorry/admit/axiom in the three screened modules (not a semantic audit). Full documents are large; this checkpoint is focused, not an exhaustive reread. Core.lean lookup failed (404); no reliance on that path. Manuscript, main, critical dimension and complementary product unchanged. Local replay not performed.

### 18 December — real affine coordinates verified; strict positivity and cast support candidates

Actual [job 155233048518](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50323736422/job/155233048518) logs confirm exact checkout `f2edb567a46fc3e02d79778f04fb949be1866aa6`, 1,233 successful build jobs and 2,141 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Both carryTriangle_real_affine_iff and carryTriangle_real_nonneg_iff explicitly print those axioms; V at that exact commit, superseding C below. Lint skipped after lake check-lint failed; nanoda disabled, no independent replay. Starting branch head a01b47fa2916655871fed8da23d359d68e42fe67 differs from the verified source only in STATUS and FORMALIZATION (two commits).

New [candidate fe395b7f7b1f25cb0186c9607c12c3261bca5a00](https://github.com/h2ocoder/colored-carry-geometry/commit/fe395b7f7b1f25cb0186c9607c12c3261bca5a00) adds 36 Lean lines, zero deletions, to Rational.lean. Exact [push job 155270790075](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50334549284/job/155270790075) is in progress; raw logs returned 404 BlobNotFound. Both declarations C until actual build and audit; recheck exact job before further Lean changes.

```lean
theorem carryTriangle_real_pos_iff (r x y : ℝ) (hr : r ≠ 0) :
    (∃ a b g : ℝ, a + b + g = 1 ∧ x = (a-g)*r ∧ y = (b-g)*r ∧
      0 < a ∧ 0 < b ∧ 0 < g) ↔
      0 < 1 + 2*(x/r) - y/r ∧
      0 < 1 + 2*(y/r) - x/r ∧
      0 < 1 - x/r - y/r

theorem colorBarycentric_real_pos_iff (c : CarryColor) (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    0 < (colorBarycentric c w : ℝ) ↔ c ∈ w
```

Proof source manuscript thm:triangle and cor:count. First uses carryTriangle_real_affine_iff and linear arithmetic, preserving nonzero signed scale; without it the affine-coordinate inversion fails (at r=0, x=1, y=0 the normalized strict inequalities hold under totalized division but no affine solution exists). Second uses colorBarycentric_pos_iff and rational-to-real order preservation. Positive odd count retained as in the original nondegenerate triangle theorem; no claim for the all-even degenerate case. The cast positivity lemma alone does not transport the whole affine representation. Real convexHull membership, topological interior and relative-interior face classification and group-ring coefficients remain separate obligations. No new discovery.

Re-read STATUS, Backlog, FORMALIZATION, root imports, Rational and Entropy, and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (triangle and exact edge count excerpts). Full semantic corpus audit and analytic formalization incomplete. Main and manuscript not edited.

### 18 December — positional order verified; real affine triangle coordinates candidates

Actual [job 155194172486](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50312527723/job/155194172486) raw logs confirm exact checkout `510f9db2b153056dc57f0a35f5c45bf6d8635cae`, 1,226 successful build jobs, 2,139 declarations audited under ColoredCarry (including generated declarations), all within [propext, Classical.choice, Quot.sound]. Explicit prints for edgeMaskRank_strictMono and edgeMaskRank_injective list exactly those axioms. Both V at that exact commit, superseding C below. Lint skipped after lake check-lint failed; nanoda disabled, no independent replay. Starting branch head de96ed5081b31311b317b6c32cf323bd81333869 differs from verified source only in STATUS and FORMALIZATION (two commits, no push workflow run at that head).

New [candidate f2edb567a46fc3e02d79778f04fb949be1866aa6](https://github.com/h2ocoder/colored-carry-geometry/commit/f2edb567a46fc3e02d79778f04fb949be1866aa6) adds 47 Lean lines (no deletions) to Rational.lean, including the Real.Basic import. Exact [push job 155233048518](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50323736422/job/155233048518) in progress; raw logs returned 404 BlobNotFound. Both lemmas C pending actual build and audit, which must be checked before further Lean edits.

```lean
theorem carryTriangle_real_affine_iff (r x y a b g : ℝ) (hr : r ≠ 0) :
    (a + b + g = 1 ∧ x = (a-g)*r ∧ y = (b-g)*r) ↔
      a = (1 + 2*(x/r) - y/r)/3 ∧
      b = (1 + 2*(y/r) - x/r)/3 ∧
      g = (1 - x/r - y/r)/3

theorem carryTriangle_real_nonneg_iff (r x y : ℝ) (hr : r ≠ 0) :
    (∃ a b g : ℝ, a + b + g = 1 ∧ x = (a-g)*r ∧ y = (b-g)*r ∧
      0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ g) ↔
      0 ≤ 1 + 2*(x/r) - y/r ∧
      0 ≤ 1 + 2*(y/r) - x/r ∧
      0 ≤ 1 - x/r - y/r
```

Proof source: manuscript thm:triangle, eq:triangle, cor:count; invert normalized affine coordinates by div_eq_iff and linear arithmetic, then substitute the unique coefficients. Second theorem depends on first. In application r=H/D is nonzero by positive odd count (colorWeightSum_pos) and nonempty closing word (colorDenom_ne_zero). The condition r≠0 is indispensable: at r=0, x=y=0, every normalized triple solves the affine equations, not just (1/3,1/3,1/3). Negative r is permitted, so inequalities are expressed after normalization instead of multiplying by r. These are real affine coordinate statements, not a formal convexHull or topological interior/relative-interior theorem; connecting cast rational candidates to these criteria, proving convex hull membership and face classification, and the group-ring coefficient formula remain open formalization obligations. No new Collatz discovery.

Fetched STATUS, Backlog, FORMALIZATION, root imports, Entropy, Rational, and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (triangle, affine realization and count reviewed, not full semantic audit). Screened EndpointDefect, InverseLift and OrderedSums for obvious line-leading admissions (none detected; not an exhaustive scan or semantic verification). Full corpus and analytic audit remain incomplete. Main and manuscript unchanged.


### 18 December — positional existence verified; strict rank order and uniqueness candidates

Actual [job 155159682580](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50302466894/job/155159682580) raw logs confirm checkout `1a084f22ed0f415c9e658d0bb3d02091b0aa75f1`, 1,226 successful build jobs and 2,131 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Explicit prints for exists_edgeMask_true_at_rank and edgeMaskWeights_get_rank list those same axioms. Both are V at this exact commit, superseding C below. Lint skipped after lake check-lint failed; nanoda disabled, so no separate replay. Starting head 5f6c5baabcbf1eb4d93b4255496f142f4d6e253c differs only in STATUS and FORMALIZATION (four commits, no push workflow run at that head).

Candidate source [510f9db2b153056dc57f0a35f5c45bf6d8635cae](https://github.com/h2ocoder/colored-carry-geometry/commit/510f9db2b153056dc57f0a35f5c45bf6d8635cae) adds 44 Lean lines in Entropy.lean, no deletions. Exact push [run 50312527723, job 155194172486](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50312527723/job/155194172486) is in progress; raw logs returned 404 BlobNotFound. Both lemmas C until actual build and audit; check exact job before further Lean edits.

```lean
theorem edgeMaskRank_strictMono (b : List Bool) (i k : ℕ)
    (hi : b[i]? = some true) (hk : b[k]? = some true) (hik : i < k) :
    colorMaskCount (b.take i) < colorMaskCount (b.take k)
theorem edgeMaskRank_injective (b : List Bool) (i k : ℕ)
    (hi : b[i]? = some true) (hk : b[k]? = some true)
    (he : colorMaskCount (b.take i) = colorMaskCount (b.take k)) :
    i = k
```

Proof source: induction on b, case split on i and k, colorMaskCount recursion and natural arithmetic; injectivity follows by strict rank order in both directions. With the verified rank existence and forward weight formula, these candidates supply the unique ordered positions in manuscript eq:weights. This is a theorem on positions, not an assertion about numerical weight injectivity. True-position restrictions matter: e.g. b=[false,true] has equal prefix counts at positions 0 and 1, despite 0<1. No extra positive odd-count assumption is needed for the ordering identities; s>0 remains necessary in the manuscript edge count for distinct endpoint subtraction. Real convex face geometry and group-ring coefficient formula remain paper-only. No claim of a primitive-cycle count or exclusion of general Collatz cycles.

Fetched STATUS, Backlog, FORMALIZATION, root imports, Entropy, manuscript (triangle, cor:count and weights excerpts; not full semantic audit); screened Overlap, Shear, PrimeCuts, CarryFrequency, WindowDivisors, MixedDigits, ShellCrossing for obvious admission tokens outside comments (none detected; not kernel or semantic verification). Local lean/lake unavailable. Full corpus and analytic audit incomplete. Main and manuscript unchanged; discovery paused.


### 18 December — explicit positional weights verified; ordinal rank realization candidates

Actual [job 155125209912](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50292292972/job/155125209912) raw logs confirm checkout `b01bf64eb273ed838e5ebdf1e03a9e281a85540e`, 1,226 successful build jobs and 2,129 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Explicit prints for edgeMaskCount_at_true, edgeMaskWeights_get_at_true and edgeMaskWeights_get_ordinal_at_true list only those axioms. All three are V at this exact commit, superseding C below. +7 counts generated auxiliaries as well. Lint skipped after lake check-lint failed; nanoda disabled. Starting branch head a5567acd2a5a3abade912ce73d2708ee83e73723 differs only in FORMALIZATION and STATUS.

Candidate source [1a084f22ed0f415c9e658d0bb3d02091b0aa75f1](https://github.com/h2ocoder/colored-carry-geometry/commit/1a084f22ed0f415c9e658d0bb3d02091b0aa75f1) adds 42 Lean lines, no deletions, in Entropy.lean. First lookup returned no push run, then exact [run 50302466894, job 155159682580](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50302466894/job/155159682580) appeared in progress; actual logs returned 404 BlobNotFound. Both declarations remain C; recheck this exact job before further Lean edits.

```lean
theorem exists_edgeMask_true_at_rank (b : List Bool) (r : ℕ)
    (hr : r < colorMaskCount b) :
    ∃ i : ℕ, b[i]? = some true ∧ colorMaskCount (b.take i) = r
theorem edgeMaskWeights_get_rank (b : List Bool) (j r : ℕ)
    (hr : r < colorMaskCount b) :
    ∃ i : ℕ, b[i]? = some true ∧ colorMaskCount (b.take i) = r ∧
      (edgeMaskWeights j b)[r]? =
        some ((2 : ℤ)^(j+i) * (3 : ℤ)^(colorMaskCount b - 1 - r))
```

Proof source: direct induction on b and rank, splitting the first bit and using List.take/getElem?, colorMaskCount; second uses the first and edgeMaskWeights_get_ordinal_at_true. The bound r < colorMaskCount b is required (e.g. b=[false] has no true position at rank 0). Together with the forward lookup this gives existence for every in-range ordinal weight; no standalone uniqueness/strict ordering theorem is claimed here. Manuscript eq:weights, thm:triangle, cor:count. Arithmetic count is not yet a formal real open-face theorem, and group-ring coefficients remain paper-only. Read STATUS, Backlog, FORMALIZATION, root imports, Entropy and manuscript triangle/count excerpts; screened Period, Valley, ValleyTrace, ResidueOperator, VisitPacking, HeightOperator and WindowCertificate for obvious admission tokens outside comments (none detected; not a semantic audit). Full corpus and analytic audit remain incomplete. Main and manuscript unchanged; discovery paused.


### 18 December — filtered ordinal count verified; positional weight bridge candidates

Actual [job 155095471464](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50283510139/job/155095471464) raw logs confirm checkout `17786c74a4a05468ac8da0c589ca472833d82ccc`, 1,226 successful build jobs and 2,122 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Explicit prints for mem_edgeOrdinalZeroResidueSubsets_iff, edgeOrdinalZeroResidueSubsets_image, edgeOrdinalZeroResidueSubsets_card and integralThreeEdgePoints_card_ordinal all list exactly these three axioms. All four are V at this exact source; +8 includes generated auxiliaries. This supersedes the pending entry below. Lint skipped after lake check-lint failed; nanoda disabled, no independent replay. Starting branch head 70e91f73e2fd7021bde923d9f64276aac2bbfebc differs only in STATUS and FORMALIZATION, with no push run.

Candidate source [b01bf64eb273ed838e5ebdf1e03a9e281a85540e](https://github.com/h2ocoder/colored-carry-geometry/commit/b01bf64eb273ed838e5ebdf1e03a9e281a85540e), exact push [job 155125209912](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50292292972/job/155125209912): queued when checked; actual raw log retrieval returned 404 BlobNotFound. All three candidate lemmas remain C; recheck this exact job before further Lean edits. Compare confirms 58 added Lean lines, zero deletions, plus documentation only.

Next candidates in Entropy.lean (manuscript eq:weights, thm:triangle and cor:count; C until exact push CI):

```lean
theorem edgeMaskCount_at_true (b : List Bool) (i : ℕ)
    (hi : b[i]? = some true) :
    colorMaskCount b = colorMaskCount (b.take i) + 1 +
      colorMaskCount (b.drop (i+1))
theorem edgeMaskWeights_get_at_true (b : List Bool) (j i : ℕ)
    (hi : b[i]? = some true) :
    (edgeMaskWeights j b)[colorMaskCount (b.take i)]? =
      some ((2 : ℤ)^(j+i) * (3 : ℤ)^colorMaskCount (b.drop (i+1)))
theorem edgeMaskWeights_get_ordinal_at_true (b : List Bool) (j i : ℕ)
    (hi : b[i]? = some true) :
    (edgeMaskWeights j b)[colorMaskCount (b.take i)]? =
      some ((2 : ℤ)^(j+i) *
        (3 : ℤ)^(colorMaskCount b - 1 - colorMaskCount (b.take i)))
```

Proof source: direct induction on the mask and binary position, using colorMaskCount, edgeMaskWeights, List.take/drop/getElem? and natural arithmetic; last lemma uses the first two. At offset j=0, a true position i of rank r (prefix count) has weight 2^i 3^(s-1-r), precisely the manuscript's positional expression. The premise b[i]? = some true ensures the position exists and is nonzero; for b=[false,true], i=0 is not a weight position (rank zero has weight 2, not 1). No denominator assumptions are needed for these identities. This is a forward lookup at true positions; a standalone surjectivity theorem from each ordinal rank to a true binary position remains to be checked. Arithmetic edge count still requires positive odd count and is not a real open-face theorem or a primitive-cycle count. The manuscript's group-ring coefficient formula remains paper-only. Re-read root imports, Entropy, STATUS, Backlog, FORMALIZATION and manuscript triangle/count. Screened SuccessorCapacity, FiniteHeight, Parity, Rational, Sparsity, Precision and Contraction for obvious admission tokens outside comments (none detected; not semantic audit). Full semantic and analytic audit incomplete. No new research claims; manuscript and main unchanged.


### 18 December — indexed sums verified; filtered ordinal residue count candidates

Actual [job 155061903527](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50273618490/job/155061903527) raw logs confirm checkout `d69a09d424cb22367b5df3eeb87f0d9cb74867f8`, 1,226 successful build jobs and 2,114 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. The explicit prints for edgeSelectedSum_ofFn, edgeSelectedSum_ordinal_ofFn and edgeSelectedSum_ordinal all list only these axioms; V at that exact source, superseding the pending entry below. Lint skipped after lake check-lint failed; nanoda disabled (no independent replay). Starting head c8184b4bcdea412525a3ce5d1bb4f9c69b3dbb8f is a documentation-only child with no push workflow run; compare confirms no Lean or manuscript differences.

Candidate source [17786c74a4a05468ac8da0c589ca472833d82ccc](https://github.com/h2ocoder/colored-carry-geometry/commit/17786c74a4a05468ac8da0c589ca472833d82ccc), exact push [job 155095471464](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50283510139/job/155095471464): in progress when checked; raw log retrieval returned 404 BlobNotFound. All four new theorems remain C. Recheck exact job before any further Lean edits. Diff: 59 Lean lines added, no deletions.

Next candidates (Entropy.lean, manuscript cor:count; all C until exact push CI):

```lean
/-! Filter the ordinal subsets by the manuscript's zero-residue condition.
The index length is the actual weight-list length, already proved equal
to the odd count by edgeMaskWeights_length. -/

noncomputable def edgeOrdinalZeroResidueSubsets (v : List CarryColor) :
    Finset (Finset (Fin (edgeMaskWeights 0 (colorBinaryMask v)).length)) [proof omitted]

theorem mem_edgeOrdinalZeroResidueSubsets_iff (v : List CarryColor)
    (S : Finset (Fin (edgeMaskWeights 0 (colorBinaryMask v)).length)) :
    S ∈ edgeOrdinalZeroResidueSubsets v ↔
      edgeOrdinalChoices S ∈ edgeZeroResidueChoices v [proof omitted]

theorem edgeOrdinalZeroResidueSubsets_image (v : List CarryColor) :
    (edgeOrdinalZeroResidueSubsets v).image (fun S => edgeOrdinalChoices S) =
      edgeZeroResidueChoices v [proof omitted]

theorem edgeOrdinalZeroResidueSubsets_card (v : List CarryColor) :
    (edgeZeroResidueChoices v).card = (edgeOrdinalZeroResidueSubsets v).card [proof omitted]

theorem integralThreeEdgePoints_card_ordinal (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralThreeEdgePoints v).card =
      if |colorDenom v| ∣ colorWeightSum v then
        3 * ((edgeOrdinalZeroResidueSubsets v).card - 2) else 0 [proof omitted]
```

Dependencies: edgeMaskWeights_length, edgeSelectedSum_ordinal, mem_edgeZeroResidueChoices_iff_abs_weighted, exists_edgeOrdinalChoices_iff, edgeOrdinalChoices_injective, Finset.mem_image and Finset.card_image_iff; final count uses integralThreeEdgePoints_card_abs. The filter counts subsets of indices, not subsets of distinct weight values; the weight-list length equals the odd count. No positivity assumption for the filter or bijection; positive odd count retained for the endpoint subtraction/count theorem. Without it, the empty and full subsets coincide when s=0, so subtracting two distinct endpoints is not justified. Counts are arithmetic returning points of a fixed marked itinerary, not primitive cycles; real open-face correspondence, explicit manuscript weight indexing and group-ring coefficients remain separate obligations. Re-read STATUS, Backlog, FORMALIZATION, manuscript triangle/cor:count, root imports, Entropy and screened Symbolic, IntegralComplement, CompanionBound, ParityCoding, DenominatorClock, GlobalClock, TotientBound for obvious admissions outside comments (none detected; not semantic audit). Full corpus and analytic audit incomplete. Main and manuscript unchanged; discovery paused.


### 18 December — ordinal encoding verified; indexed weighted sum candidates

Candidate source [d69a09d424cb22367b5df3eeb87f0d9cb74867f8](https://github.com/h2ocoder/colored-carry-geometry/commit/d69a09d424cb22367b5df3eeb87f0d9cb74867f8), exact push [job 155061903527](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50273618490/job/155061903527): in progress when checked; raw logs returned 404 BlobNotFound. All three weighted sum declarations remain C. Check this exact job before further Lean edits; latest V source is 480e5d01fd384a82a838b98fc198cae3e2fb6d29 (2,111 audited declarations).


Actual [job 155025195701](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50262748447/job/155025195701) confirms checkout `480e5d01fd384a82a838b98fc198cae3e2fb6d29`, 1,222 successful build jobs and 2,111 audited declarations, all within [propext, Classical.choice, Quot.sound]. Explicit axiom prints for edgeOrdinalChoices_injective and exists_edgeOrdinalChoices_iff list all three allowed axioms; both V at that exact source. +6 declarations includes generated auxiliaries. Lint skipped after check-lint failed; nanoda disabled. Starting head ddc53134ef4f29d447e27203f1e70a81f2d6fffe is a documentation-only child with no push workflow run found.

Candidate statements (Entropy.lean; manuscript cor:count):

```lean
theorem edgeSelectedSum_ofFn (n : ℕ) (f : Fin n → ℤ) (q : Fin n → Bool) :
    edgeSelectedSum (List.ofFn f) (List.ofFn q) =
      Finset.univ.sum (fun i : Fin n => if q i then f i else 0)
theorem edgeSelectedSum_ordinal_ofFn (n : ℕ) (f : Fin n → ℤ)
    (S : Finset (Fin n)) :
    edgeSelectedSum (List.ofFn f) (edgeOrdinalChoices S) = S.sum f
theorem edgeSelectedSum_ordinal (a : List ℤ) (S : Finset (Fin a.length)) :
    edgeSelectedSum a (edgeOrdinalChoices S) = S.sum a.get
```

All C until exact push CI. Proof dependencies: List.ofFn_succ, edgeSelectedSum recursion, Fin.sum_univ_succ, Finset.sum_filter, edgeOrdinalChoices and List.ofFn_get; explicit BigOperators.Fin import. No distinct-weight or positivity premise is needed: with weights [1,1], selecting both indices must give 2, not 1 as a set of weight values would. The same index set is used for the weights and the choices, enforcing length alignment. Remaining: specialize to ordered carry weights, filtered zero-residue cardinality, real open-face geometry and group-ring coefficients. Existing edge count retains s>0. Re-read STATUS, Backlog, FORMALIZATION, root, manuscript triangle/cor:count and Entropy; screened IntegralComplement, AgreementBudget, PairedWindows, ThreeWindows, WindowCertificate, VisitPacking, HeightOperator for obvious admission tokens outside comments (none detected, not a semantic audit). Full corpus and analytic audit incomplete. No manuscript or main edits; discovery paused.


### 18 December — zero-residue complement verified; ordinal encoding candidates

Candidate source [480e5d01fd384a82a838b98fc198cae3e2fb6d29](https://github.com/h2ocoder/colored-carry-geometry/commit/480e5d01fd384a82a838b98fc198cae3e2fb6d29), exact push [job 155025195701](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50262748447/job/155025195701): queued when checked. Both ordinal encoding declarations remain C; check actual logs before further Lean edits. Diff: 38 added Lean lines, 18 added lines per audit document, no deletions. Latest V source remains 51952549320dbd82bed6e764c06b7251bda8f490 (2,105 declarations).


Actual [job 154996605596](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50254194085/job/154996605596) logs confirm checkout `51952549320dbd82bed6e764c06b7251bda8f490`, 1,222 successful build jobs, and 2,105 audited ColoredCarry declarations, all within [propext, Classical.choice, Quot.sound]. Explicit prints for edgeSelectedSum_complement_dvd_iff and mem_edgeZeroResidueChoices_complement_iff list these three axioms; both are V at this exact commit, superseding C below. +5 includes auxiliaries. Lint skipped after check-lint failed; nanoda disabled (no independent replay). Starting head b74437dc27d3a905e502cde6485ae6a1e0743b34 is a documentation-only child with no push workflow run found. The existing equal-length and total-divisibility hypotheses are unchanged; the counterexample below remains valid.

Candidate source in Entropy.lean, manuscript cor:count, ordinal encoding prerequisite:

```lean
def edgeOrdinalChoices {n : ℕ} (S : Finset (Fin n)) : List Bool :=
  List.ofFn (fun i : Fin n => decide (i ∈ S))
theorem edgeOrdinalChoices_injective (n : ℕ) :
    Function.Injective (@edgeOrdinalChoices n)
theorem exists_edgeOrdinalChoices_iff (n : ℕ) (t : List Bool) :
    (∃ S : Finset (Fin n), edgeOrdinalChoices S = t) ↔ t.length = n
```

Both C until exact source CI. Proof uses List.ofFn_injective, List.ofFn_get, Finset.ext/mem_filter and Boolean case analysis; added explicit Mathlib.Data.List.OfFn import. Surjectivity witness is the subset of indices where the bit is true, not the set of distinct weight values. Repeated weights must not collapse indices. No positivity or nonzero modulus is required for this encoding alone. Still need weighted Finset sum correspondence, filtered zero-residue cardinality, real open-face interpretation and group-ring count; no claim those are verified. Re-read STATUS, Backlog, FORMALIZATION, root imports, manuscript cor:count, Entropy and IntegralComplement. Screened EvenCharge, DropSum, DualSum, QuarterShift, OrderedSums, EndpointDefect, InverseLift for obvious admissions outside comments; none detected (limited scan, not a semantic audit). Local Lean/lake absent and direct GitHub DNS failed. Full corpus and analytic audit incomplete. Main and manuscript untouched; discovery paused.


### 18 December — complementary weight identities verified; zero-residue complement candidates

Candidate source [51952549320dbd82bed6e764c06b7251bda8f490](https://github.com/h2ocoder/colored-carry-geometry/commit/51952549320dbd82bed6e764c06b7251bda8f490), exact push [job 154996605596](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50254194085/job/154996605596): in progress when checked; both new declarations remain C. Recheck this exact source job before any further Lean edits. Latest verified source is a89bc749ffee7cce6e79eafa643b1a28cef7086a (2,100 audited declarations).

Actual [job 154969837607](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50246047287/job/154969837607) logs confirm checkout `a89bc749ffee7cce6e79eafa643b1a28cef7086a`, 1,222 successful build jobs, and 2,100 audited ColoredCarry declarations, all within [propext, Classical.choice, Quot.sound]. Explicit prints: edgeMaskWeights_sum [propext, Quot.sound]; edgeSelectedSum_complement [all three permitted axioms]. These two statements below are V at that exact commit, superseding their pending status. Nanoda replay skipped; this is not an independent replay or full semantic audit. Starting head `b436feba4290f0b0076f2dab318f14ad02cee0f9` is a documentation-only child with no push run found.

Candidate finite consequences of manuscript cor:count:

```lean
theorem edgeSelectedSum_complement_dvd_iff (a : List ℤ) (t : List Bool)
    (d : ℤ) (h : t.length = a.length) (hd : d ∣ a.sum) :
    d ∣ edgeSelectedSum a (t.map fun q => !q) ↔
      d ∣ edgeSelectedSum a t
theorem mem_edgeZeroResidueChoices_complement_iff (v : List CarryColor)
    (t : List Bool) (hd : |colorDenom v| ∣ colorWeightSum v) :
    (t.map fun q => !q) ∈ edgeZeroResidueChoices v ↔
      t ∈ edgeZeroResidueChoices v
```

Status C pending exact source CI. First proof uses edgeSelectedSum_complement, subtraction and dvd_sub; second uses edgeMaskWeights_sum at zero, edgeMaskWeights_length, mem_edgeZeroResidueChoices_iff_abs_weighted and List.length_map. The total-divisibility premise is essential (d=2, a=[1], t=[false]: selected sum 0, complement 1). Length premise retained in generic lemma and derived from membership in the specialization. No claim of indexed subset bijection, geometric face correspondence, or new discovery. Existing cardinality theorem and positive odd-count hypothesis unchanged.

Re-read STATUS, Backlog, FORMALIZATION, manuscript cor:count and root imports, Entropy. Screened Transition, ResonantClosure, PrefixGap, TraceRatio, RotationGap, OrbitFingerprint, MergedEndpoint, RuleQueries for obvious source admission tokens outside comments; none detected in this limited scan, not a semantic proof audit. Full manuscript/corpus audit, analytic formalization, ordinal-index bijection and real geometry remain incomplete. Main and manuscript unchanged; discovery paused.

### 18 December — signed modulus repair verified; complementary weight identities candidate

Candidate source [a89bc749ffee7cce6e79eafa643b1a28cef7086a](https://github.com/h2ocoder/colored-carry-geometry/commit/a89bc749ffee7cce6e79eafa643b1a28cef7086a), exact push [job 154969837607](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50246047287/job/154969837607): in progress, raw logs returned 404 BlobNotFound. Comparison against the verified repair shows 34 appended Lean lines, 20 additions in each audit document, zero deletions. Both new declarations remain C; recheck the exact source job before further Lean edits. Latest verified source remains 349278b22ee0657ef1ab126b51304f66498b3d8e (2,096 audited declarations).

Actual [job 154940720137](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50237138584/job/154940720137) logs confirm checkout `349278b22ee0657ef1ab126b51304f66498b3d8e`, 1,222 successful build jobs, 2,096 audited ColoredCarry declarations, all within [propext, Classical.choice, Quot.sound]. Explicit axiom prints: colorDenom_abs_dvd_iff [propext, Quot.sound]; mem_edgeZeroResidueChoices_iff_abs_weighted and integralThreeEdgePoints_card_abs [all three permitted axioms]. These three are V at that exact commit, superseding the failed/candidate entries below. The original conditional cardinality and positive odd-count hypothesis remain unchanged. The preceding failure is retained in the log. Lint and tests were skipped, nanoda disabled; no independent local kernel replay.

Candidate finite identities from manuscript cor:count (namespace ColoredCarry):

```lean
theorem edgeMaskWeights_sum (v : List CarryColor) (j : ℕ) :
    (edgeMaskWeights j (colorBinaryMask v)).sum =
      (2 : ℤ)^j * colorWeightSum v
theorem edgeSelectedSum_complement (a : List ℤ) (t : List Bool)
    (h : t.length = a.length) :
    edgeSelectedSum a t + edgeSelectedSum a (t.map fun q => !q) =
      a.sum
```

Status C pending exact source CI. First proof uses induction on the colored word, colorMaskCount_binary, colorScale_eq, and the definitions of edgeMaskWeights and colorWeightSum; second uses induction on the weight list and Boolean cases, edgeSelectedSum and integer addition. At j=0 the first identifies H with the sum of the manuscript's ordered weights. The second explicitly justifies complementary subset sums with the necessary length premise: for a=[1], t=[], both selected sums are zero, not 1. These are finite arithmetic identities, not the ordinal-index bijection, group-ring coefficient formula, or real face correspondence. No new discovery or analytic claim.

Re-read STATUS, Backlog, FORMALIZATION, manuscript triangle theorem and cor:count, root imports and Entropy. Screened Overlap, Shear, PrimeCuts, CarryFrequency, WindowDivisors, MixedDigits, ShellCrossing, TraceRecovery for obvious source admissions; none detected by this limited scan, not a semantic proof audit. Local lean/lake absent; direct GitHub DNS failed. The full manuscript and corpus audit remain incomplete. Main and manuscript unchanged; discovery paused.

### 18 December — signed-modulus CI failure and isolated repair candidate

Actual [job 154915584182](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50229401162/job/154915584182) checked out `83c5d5181079eb06e14616e982cf0cd9380818b9` and failed on Entropy.lean:2515:6: rewrite motive not type correct (the conditional's decidability depends on the proposition). Axiom print for colorDenom_abs_dvd_iff: [propext, Quot.sound]; mem_edgeZeroResidueChoices_iff_abs_weighted: [propext, Classical.choice, Quot.sound]; integralThreeEdgePoints_card_abs: [propext, sorryAx, Classical.choice, Quot.sound] due to failed elaboration, not an explicit source admission. No successful full build/audit at that commit. All three remain C under the exact-commit gate. Last V source remains `ce55663d5d68f0d7b8e527cfc359796f35328dae`: actual [job 154904339841](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50225940949/job/154904339841) re-read, 1,222 build jobs, 2,093 declarations, standard allowlist only. Starting head `501dbe63874e9ac0290d7644001f59d9a07b7703` is a docs-only child of the failed commit, no push run found.

Repair candidate: same exact statement of integralThreeEdgePoints_card_abs as below, including positive odd count. Replace dependent rewrite with cases on signed divisibility, transport each truth value via colorDenom_abs_dvd_iff, simplify the two conditionals using if_pos/if_neg, and reuse integralThreeEdgePoints_card. No other theorem changes, no new hypotheses or axioms. Await actual CI for this repair commit before other Lean edits. Re-read inventory, backlog, root imports, Entropy and manuscript cor:count. Screened ValleyTrace, ResidueOperator, VisitPacking, HeightOperator, PairedWindows, ThreeWindows, WindowCertificate, AgreementBudget for obvious admission tokens; none detected, not a semantic audit. Indexed subset bijection, real geometry, analytic arguments and corpus audit still outstanding; discovery paused. Main and manuscript untouched.

Candidate source [83c5d5181079eb06e14616e982cf0cd9380818b9](https://github.com/h2ocoder/colored-carry-geometry/commit/83c5d5181079eb06e14616e982cf0cd9380818b9), exact push [job 154915584182](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50229401162/job/154915584182): in progress, raw logs returned 404 BlobNotFound. All three signed-modulus bridge theorems remain C. Commit diff shows 36 appended Entropy lines and documentation additions only. Recheck this exact job before further Lean edits; latest V source remains ce55663d5d68f0d7b8e527cfc359796f35328dae (2,093 audited declarations).

### 17 December — exhaustive arithmetic support verified; signed modulus bridge candidate

Actual [job 154904339841](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50225940949/job/154904339841) logs confirm checkout `ce55663d5d68f0d7b8e527cfc359796f35328dae`, 1,222 successful build jobs, 2,093 audited ColoredCarry declarations, all within [propext, Classical.choice, Quot.sound]. Explicit axiom print for `mem_integralThreeEdgePoints_iff` lists precisely those three. Status V at that exact commit; supersedes the C entries below. Starting head `247ca9cc491f4325d0df7b13df3741d4b9c97e3c` is its direct child and changes only the two audit documents; no push run was found for that head. Lint skipped after check-lint failed; nanoda disabled; no local replay.

New candidate bridge to manuscript cor:count, M = |D|:
```lean
theorem colorDenom_abs_dvd_iff (v : List CarryColor) (a : ℤ) :
    |colorDenom v| ∣ a ↔ colorDenom v ∣ a
theorem mem_edgeZeroResidueChoices_iff_abs_weighted
    (v : List CarryColor) (t : List Bool) :
    t ∈ edgeZeroResidueChoices v ↔
      t.length = colorMaskCount (colorBinaryMask v) ∧
        |colorDenom v| ∣ edgeSelectedSum (edgeMaskWeights 0 (colorBinaryMask v)) t
theorem integralThreeEdgePoints_card_abs (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralThreeEdgePoints v).card =
      if |colorDenom v| ∣ colorWeightSum v then
        3 * ((edgeZeroResidueChoices v).card - 2) else 0
```
Status C until exact source CI. First proof splits on sign and negates the divisibility witness; latter two use previously verified weighted membership and three-edge cardinality. No positivity assumption on D, no new axioms. D=0 is allowed for the divisibility equivalence only; nonempty mask with positive odd count excludes the degenerate denominator in the counting interpretation by colorDenom_ne_zero. The original positive odd-count premise is unchanged. Divisibility by |D| is the zero residue condition for positive M, but this is not yet an ordinal-index subset bijection or a real open-face equivalence. Empty choice words cannot justify a subtraction-of-two formula without nondegeneracy.

Re-read status, backlog, inventory, root imports, Entropy, manuscript cor:count. Screened DenominatorClock, TotientBound, CompanionBound, Sparsity, Precision, Contraction, Period, Valley for obvious admissions; two comment-only mentions, no apparent source admissions in this limited scan. Full semantic corpus audit and analytic/real geometric claims remain incomplete. Local Lean/lake absent; git DNS failed. Main and manuscript untouched; discovery paused.

Candidate source [ce55663d5d68f0d7b8e527cfc359796f35328dae](https://github.com/h2ocoder/colored-carry-geometry/commit/ce55663d5d68f0d7b8e527cfc359796f35328dae), exact push [job 154904339841](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50225940949/job/154904339841): in progress, raw logs returned 404 BlobNotFound. Membership theorem remains C. Comparison to starting head confirms 45 appended Entropy lines and documentation additions only, zero deletions. Check this job before further Lean edits. Latest V source c27429c60897a25d67692f12df86642e57366abc (2,092 audited declarations).

### 17 December — concrete three-edge union verified; exhaustive support candidate

Actual [job 154870041266](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50215477999/job/154870041266) logs confirm checkout `c27429c60897a25d67692f12df86642e57366abc`, 1,222 successful build jobs and 2,092 audited ColoredCarry declarations, all within [propext, Classical.choice, Quot.sound]. Explicit axiom print for integralThreeEdgePoints_card lists all three. V at that exact source commit; supersedes C below. +4 includes auxiliaries. Starting head 9373b87deb46f4d9033a001f641e36673221dd50 differs only in the two audit documents; no push run for that head. Lint was skipped after check-lint failed; nanoda disabled. No independent local replay.

New candidate `mem_integralThreeEdgePoints_iff` identifies the union exactly with integral returning points admitting a word with the fixed binary mask and precisely two of the three nonzero colors. Uses the verified relabeled point membership theorem and evaluation of the three concrete permutations; no new assumptions, and no positive odd-count premise needed for membership (empty or one-color words cannot satisfy it). The cardinality theorem still requires positive odd count. This is not a real open-edge or indexed-subset/modulus equivalence; these are outstanding.

Exact statement (namespace ColoredCarry; proof source manuscript cor:count and preceding concrete union):
```lean
theorem mem_integralThreeEdgePoints_iff (v : List CarryColor) (x : Point) :
    x ∈ integralThreeEdgePoints v ↔
      ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        coloredFollows w x x ∧
        ((CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w) ∨
         (CarryColor.omega ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omegaSq ∈ w) ∨
         (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.omega ∈ w))
```
Status C pending exact source build and audit. Dependencies: integralThreeEdgePoints, mem_integralRelabeledEdgePoints_iff, Finset.mem_union, concrete equivalence evaluation. The zero color may appear anywhere consistent with the mask; no primitive-cycle interpretation is claimed. Re-read status, backlog, inventory, root imports, Entropy and manuscript cor:count. Screened Symbolic, ParityCoding, IntegralComplement, GlobalClock, FiniteHeight, SuccessorCapacity, Rational and Parity for obvious admissions; only a comment mentioning the prohibition was flagged. Full corpus semantic audit, real geometry, signed modulus/indexed subset correspondence and analytic formalization remain incomplete. Local Lean/lake absent and GitHub DNS failed. Main and manuscript untouched; discovery paused.

Candidate source [c27429c60897a25d67692f12df86642e57366abc](https://github.com/h2ocoder/colored-carry-geometry/commit/c27429c60897a25d67692f12df86642e57366abc), exact push [job 154870041266](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50215477999/job/154870041266): queued; raw log request returned 404 BlobNotFound. New union cardinality declaration remains C. Comparison to starting head reports 49 added Entropy lines and documentation additions only, zero deletions. Check this exact job before additional Lean edits. Last verified source remains 8f390c1f81b4437d2fc15059ae8ae49247dff7da (2,088 audited declarations).

### 17 December — relabeled point counts verified; concrete union candidate

Actual [job 154840670451](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50206656297/job/154840670451) raw logs confirm exact checkout `8f390c1f81b4437d2fc15059ae8ae49247dff7da`, 1,222 successful build jobs and 2,088 audited ColoredCarry declarations, all within [propext, Classical.choice, Quot.sound]. V at that source commit: mem_integralRelabeledEdgePoints_iff, integralRelabeledEdgePoints_card, integralRelabeledEdgePoints_card_zeroResidue, integralRelabeledEdgePoints_disjoint (each explicitly printed with all three allowed axioms). This supersedes the queued/C checkpoint below; +6 includes auxiliaries. The documentation-only head `cd29da88818dd803809449e82908005f0409e322` adds no Lean changes. Main was merged independently by explicit user request (PR #2, merge db7fecdd04d941baf1a4aeeff6754779a1d2ae84); no main edits in this run. No combined-main build is claimed here.

Candidate: concrete three-edge union uses identity, swap(omegaSq, omega), swap(omegaSq, one), with missing colors omegaSq, omega, one respectively. Each fixes zero. Pairwise disjointness follows from the verified incompatible-support lemma; the finite union cardinality is the sum of three equal counts. This is not yet an exhaustive characterization of all exactly-two-color returning points or the real open-edge correspondence. Positive odd count remains essential for subtracting distinct endpoints. The next proof must show that every word with exactly two nonzero colors is in one of these three supports, and conversely; indexed subset bijection and signed modulus bridge remain separate.

Re-read status, backlog, inventory, root imports, Entropy and manuscript cor:count. Screened Valley, ValleyTrace, ResidueOperator, VisitPacking, PairedWindows, ThreeWindows, WindowCertificate and AgreementBudget for obvious admission tokens; none found by this limited screening. Local lean/lake absent; direct GitHub DNS fails. Full corpus semantic audit, independent replay, real geometry and analytic formalization remain outstanding. Discovery paused. New source is C until exact CI logs pass.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `0 < colorMaskCount (colorBinaryMask v) → (integralThreeEdgePoints v).card = if colorDenom v ∣ colorWeightSum v then 3 * ((edgeZeroResidueChoices v).card - 2) else 0` | cor:count; three explicit zero-fixing permutations, integralRelabeledEdgePoints_disjoint, integralRelabeledEdgePoints_card_zeroResidue, finite union cardinality | C: integralThreeEdgePoints_card |

Candidate source [8f390c1f81b4437d2fc15059ae8ae49247dff7da](https://github.com/h2ocoder/colored-carry-geometry/commit/8f390c1f81b4437d2fc15059ae8ae49247dff7da), exact push [job 154840670451](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50206656297/job/154840670451): queued; actual raw log request returned 404 BlobNotFound. Four new theorems remain C. Comparison reports 89 added Entropy lines and audit additions only, no deletions. Check exact job before further source edits. Prior V baseline 2,082 audited declarations at e95a7738768a4bf1cde5d931b04b6877c066e5a0.

### 17 December — edge relabeling verified; distinct relabeled edge points candidate

Actual [job 154814406633](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50198747133/job/154814406633) raw logs confirm checkout `e95a7738768a4bf1cde5d931b04b6877c066e5a0`, 1,222 successful build jobs, 2,082 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. V at that exact source commit: colorMem_map_equiv_iff [propext, Quot.sound], colorMap_equiv_cancel [Quot.sound], mem_integralRelabeledEdgeWords_iff, integralRelabeledEdgeWords_card, integralRelabeledEdgeWords_card_zeroResidue [all three allowed]. Supersedes C rows below; +7 includes auxiliary declarations. Tests, lint and independent replay were not established. Starting head `45963409413be7a68b7b44a3b7dae40940ba12d8` differs only in the two audit documents; no push workflow for that documentation head.

This source candidate transfers relabeled marked words to distinct returning points and proves a sufficient pairwise disjointness condition (a forbidden color on one edge is required on the other). The zero-fixing premise is retained, and the exact count retains positive odd count. Disjointness uses uniqueness of a returning word at a point with a fixed binary mask, not just distinct word sets. No new claims of verification until exact source CI passes. Still need concrete representatives, three-edge disjoint union and exhaustive support classification, indexed subset bijection, signed modulus bridge, and real geometry. The manuscript cor:count proof was revisited (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9), together with root imports, backlog, status, inventory and Entropy. Screened Parity, Sparsity, Precision, Contraction, Period, HeightOperator, Overlap, Shear, PrimeCuts and CarryFrequency for obvious source admissions; none detected by this limited scan. Local Lean/lake absent; direct GitHub DNS failed. Full corpus semantic audit and analytic formalization remain incomplete. Discovery paused; manuscript and main untouched.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `e .zero = .zero → (x ∈ integralRelabeledEdgePoints v e ↔ ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧ e CarryColor.omegaSq ∉ w ∧ e CarryColor.one ∈ w ∧ e CarryColor.omega ∈ w ∧ coloredFollows w x x)` | cor:count; relabeled-word membership, colorReturnPoint_follows, colored_return_unique | C: mem_integralRelabeledEdgePoints_iff |
| `e .zero = .zero → (integralRelabeledEdgePoints v e).card = (integralRelabeledEdgeWords v e).card` | fixed-mask scale and length equality, colored_return_word_unique, Finset.card_image_iff | C: integralRelabeledEdgePoints_card |
| `e .zero = .zero → 0 < colorMaskCount (colorBinaryMask v) → (integralRelabeledEdgePoints v e).card = if colorDenom v ∣ colorWeightSum v then (edgeZeroResidueChoices v).card - 2 else 0` | preceding cardinality and integralRelabeledEdgeWords_card_zeroResidue | C: integralRelabeledEdgePoints_card_zeroResidue |
| `e .zero = .zero → f .zero = .zero → (e CarryColor.omegaSq = f CarryColor.one ∨ e CarryColor.omegaSq = f CarryColor.omega) → Disjoint (integralRelabeledEdgePoints v e) (integralRelabeledEdgePoints v f)` | both point-membership theorems, fixed-mask return word uniqueness, incompatible support | C: integralRelabeledEdgePoints_disjoint |

Limitations: zero-fixing required for mask/return transport (swap zero and one on [zero] changes mask). Empty mask has coincident endpoints, so positive odd-count remains necessary for endpoint subtraction. Disjointness does not follow for identical permutations: mask 110 has six integral edge points across the three edges, two on each. This is not a count of primitive cycles. The disjointness hypothesis is explicit; its instantiation for all distinct missing nonzero colors is a separate obligation.

Candidate source [e95a7738768a4bf1cde5d931b04b6877c066e5a0](https://github.com/h2ocoder/colored-carry-geometry/commit/e95a7738768a4bf1cde5d931b04b6877c066e5a0), exact push [job 154814406633](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50198747133/job/154814406633): in progress, raw logs returned 404 BlobNotFound. All five candidates remain C. Compare to starting head reports 92 added Entropy lines and documentation additions only, no deletions. Local Lean/lake absent and direct GitHub DNS failed on this run. Check exact job before further source edits.

### 17 December — ordered subset weights verified; edge relabeling candidate

Actual [job 154781891738](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50189219583/job/154781891738) raw logs confirm checkout `8c1c38b010b4b031b2e266a6df9127032792243d`, 1,222 successful build jobs, and 2,075 declarations under ColoredCarry audited within [propext, Classical.choice, Quot.sound]. V at that exact commit: edgeMaskWeights_length (propext), edgeSelectedSum_edgeMaskWeights and mem_edgeZeroResidueChoices_iff_weighted (all three allowed axioms). Supersedes C rows below; +29 includes auxiliary declarations. Independent nanoda replay skipped. Starting head 6b3abeb9f1455b101351bfaa20f8e7cae8ecfa36 differs from source only in two audit documents.

This source commit appends a candidate finite relabeling image family and five lemmas for cor:count. The membership theorem explicitly requires a zero-fixing permutation; cardinality of the image itself only requires bijectivity. The positive odd-count premise remains for endpoint subtraction. These are marked-word counts, not yet all three edges, point counts for the relabeled edges, real geometry or indexed subset cardinality. No candidates are V until exact-commit CI logs pass. See inventory for exact statements. Re-read status, backlog, inventory, root imports, Entropy, manuscript cor:count (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9); screened Symbolic, Rational, CompanionBound, ParityCoding, IntegralComplement, DenominatorClock, GlobalClock, TotientBound, SuccessorCapacity and FiniteHeight for obvious admission tokens, none detected by limited screening. Complete semantic audit, independent replay and analytic formalization remain open. Main and manuscript untouched; discovery paused.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `e c ∈ w.map e ↔ c ∈ w` | List.mem_map, equivalence injectivity | C: colorMem_map_equiv_iff |
| `(w.map e).map e.symm = w` | list induction, inverse law | C: colorMap_equiv_cancel |
| `e .zero = .zero → (w ∈ integralRelabeledEdgeWords v e ↔ colorBinaryMask w = colorBinaryMask v ∧ e CarryColor.omegaSq ∉ w ∧ e CarryColor.one ∈ w ∧ e CarryColor.omega ∈ w ∧ (∃ x : Point, coloredFollows w x x))` | cor:count; fixed-edge membership, relabeling invariance of mask and return existence, preceding two lemmas | C: mem_integralRelabeledEdgeWords_iff |
| `(integralRelabeledEdgeWords v e).card = (integralFixedEdgeWords v).card` | image cardinality, inverse law | C: integralRelabeledEdgeWords_card |
| `0 < colorMaskCount (colorBinaryMask v) → (integralRelabeledEdgeWords v e).card = if colorDenom v ∣ colorWeightSum v then (edgeZeroResidueChoices v).card - 2 else 0` | fixed-edge endpoint formula, preceding cardinality | C: integralRelabeledEdgeWords_card_zeroResidue |

Limitations: moving zero can change the binary mask, e.g. swap zero and one on [zero]. For a geometric edge the permutation must fix zero. Arbitrary bijections still preserve cardinality of the image, not its interpretation as an edge. At s=0 the two endpoints coincide. All new statements are candidate only; no local build in this run.


### 17 December — fixed-edge point correspondence verified; ordered subset weights candidate

Candidate source [8c1c38b010b4b031b2e266a6df9127032792243d](https://github.com/h2ocoder/colored-carry-geometry/commit/8c1c38b010b4b031b2e266a6df9127032792243d), exact push [job 154781891738](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50189219583/job/154781891738): in progress, raw log request returned 404 BlobNotFound. All three new declarations remain C. Source compare confirms 64 added Entropy lines and audit additions only, no deletions. Check this exact job before additional source edits.

Actual [job 154748338343](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50179498876/job/154748338343) raw logs on source commit [0c4e00ea96fc179b363a45ed5a8f77167aa5be98](https://github.com/h2ocoder/colored-carry-geometry/commit/0c4e00ea96fc179b363a45ed5a8f77167aa5be98) report 1,222 successful build jobs (including the repeat build before the audit), 2,046 declarations under ColoredCarry audited, all within [propext, Classical.choice, Quot.sound]. Explicit axiom prints at Entropy.lean:2143–2145 show the same allowlist for mem_integralFixedEdgePoints_iff, integralFixedEdgePoints_card and integralFixedEdgePoints_card_zeroResidue. **V at that exact source commit**; supersedes the C rows below. Increase of five includes auxiliaries, not five research theorems. Comparison to starting head 5da23a8fcfc906df9abc39608afa2bdd8f6651bf shows only two audit documents changed. No workflow runs for the documentation-only head.

Three new candidates implement the ordered positive-position weight list and Boolean selection sum, a prerequisite for the explicit indexed subset count in manuscript cor:count. No verification claimed for these additions until exact source CI. The weights are generated in increasing binary-position order, skipping zero positions, using the suffix odd count as the exponent of 3. The earlier colorIndexedTerms_get_ordinal lemma gives the corresponding per-position exponent; the formal ordinal-index bijection and full finite-subset cardinality remain separate. Signed D is retained; conversion to modulus |D| is another explicit bridge. The length condition is necessary for a correspondence to subsets of the prescribed ordinal set (extra choices would otherwise be ignored). Main and manuscript untouched, discovery paused.

Root imports, backlog, status, inventory, Entropy and manuscript cor:count revisited. Nine further imported modules (TraceRatio, MergedEndpoint, EvenCharge, DropSum, DualSum, QuarterShift, OrderedSums, EndpointDefect, InverseLift) fetched and screened for obvious source admissions; none detected by this limited scan. This is not a full semantic corpus audit. Local Lean/lake absent; direct GitHub DNS failed. No independent local kernel replay or manuscript recompilation. Other-edge transport, real convex geometry, analytic bridges and complete corpus audit remain open.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `(edgeMaskWeights j b).length = colorMaskCount b` | mask induction, length recursion | C: edgeMaskWeights_length |
| `t.length = colorMaskCount b → edgeSelectedSum (edgeMaskWeights j b) t = (2:ℤ)^j * colorMass .one (colorEdgeWord b t)` | mask/choice induction, colorScale_eq, colorMaskCount_binary, colorEdgeWord_mask, ring arithmetic | C: edgeSelectedSum_edgeMaskWeights |
| `t ∈ edgeZeroResidueChoices v ↔ t.length = colorMaskCount (colorBinaryMask v) ∧ colorDenom v ∣ edgeSelectedSum (edgeMaskWeights 0 (colorBinaryMask v)) t` | preceding mass equality, mem_edgeZeroResidueChoices_iff | C: mem_edgeZeroResidueChoices_iff_weighted |


### 17 December — endpoint subtraction verified; fixed-edge point correspondence candidate

Candidate source [`0c4e00ea96fc179b363a45ed5a8f77167aa5be98`](https://github.com/h2ocoder/colored-carry-geometry/commit/0c4e00ea96fc179b363a45ed5a8f77167aa5be98), exact push [CI job 154748338343](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50179498876/job/154748338343): queued at lookup; raw logs returned 404 BlobNotFound. All three remain C. Compare to prior head confirms 55 appended Entropy lines and audit-document additions only; no deletions. Check exact job before further Lean edits.

Actual [job 154717387908](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50170623317/job/154717387908) raw logs confirm checkout `a568de1fe428d880566cae00be7889b262a26205`, 1,222 successful build jobs and 2,041 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. **V at this exact commit**: mem_edgeZeroResidueChoices_iff, edgeZeroResidueChoices_endpoints, edgeZeroResidueChoices_eq_insert, edgeProperResidueChoices_card, integralFixedEdgeWords_card_zeroResidue (all three allowed axioms), and edgeBool_eq_replicate_of_absent (propext). The +11 includes auxiliaries. The subsequent head `032151491d640287215f5f8773522854e0ea32ed` differs only in the two audit documents and has no separate push workflow. No CI status inferred for new source.

New source in this commit appends three candidate theorems to Entropy.lean; C until exact push build and audit logs pass. Proof source is cor:count, using the established interior point correspondence pattern.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `x ∈ integralFixedEdgePoints v ↔ ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧ CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ coloredFollows w x x` | finite image, mem_integralFixedEdgeWords_iff, colorReturnPoint_follows, colored_return_unique | C: mem_integralFixedEdgePoints_iff |
| `(integralFixedEdgePoints v).card = (integralFixedEdgeWords v).card` | finite image injectivity, equal mask implies equal length/scale, colored_return_word_unique | C: integralFixedEdgePoints_card |
| `0 < colorMaskCount (colorBinaryMask v) → (integralFixedEdgePoints v).card = if colorDenom v ∣ colorWeightSum v then (edgeZeroResidueChoices v).card - 2 else 0` | preceding cardinality equality and verified integralFixedEdgeWords_card_zeroResidue | C: integralFixedEdgePoints_card_zeroResidue |

Full two-color support guarantees nonempty words, required for unique returning point (empty word returns at every point). Fixed mask is essential to the stated injectivity argument. The positive odd count ensures distinct endpoints; s=0 invalidates the two-endpoint additive identity. This remains a fixed-edge count in terms of Boolean residue choices, not yet the indexed subset sum, all three edges, real relative interior or primitive cycles. No changes to earlier premises or statements. Re-read root (48 imports), Entropy, status, backlog, inventory and manuscript cor:count/thm:triangle (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; thm:product and critical-dimension labels intact). Retrieved and screened 15 modules (HeightOperator, Overlap, Shear, PrimeCuts, CarryFrequency, WindowDivisors, MixedDigits, ShellCrossing, TraceRecovery, Transition, ResonantClosure, PrefixGap, RotationGap, OrbitFingerprint, RuleQueries); no obvious source admission tokens detected outside excluded comment/print lines, not a semantic audit or assertion of new coverage. Local Lean/lake absent and direct GitHub DNS failed in this run. No independent replay, full corpus audit or manuscript compilation performed. Discovery paused; main and manuscript untouched.

### 17 December — residue-family count verified; endpoint subtraction candidate

Candidate source commit [`a568de1fe428d880566cae00be7889b262a26205`](https://github.com/h2ocoder/colored-carry-geometry/commit/a568de1fe428d880566cae00be7889b262a26205), exact push [CI job 154717387908](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50170623317/job/154717387908): in progress at lookup; raw logs 404 BlobNotFound. All six candidates remain C. The source comparison shows 132 appended Entropy lines and audit-document additions only; no deletions.

Actual [job 154677174238](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50159187274/job/154677174238) raw logs confirm exact checkout `04402550d1ec3e63452d2c92ec399d7a9417b54f`, 1,222 successful build jobs, and 2,030 declarations under ColoredCarry audited against [propext, Classical.choice, Quot.sound] with no exceptions. All four lemmas in the preceding entry are **V at this exact commit**: mem_edgeBoolWordsOfLength_iff, mem_edgeProperResidueChoices_iff, mem_integralFixedEdgeWords_iff, integralFixedEdgeWords_card (all three allowed axioms). The +20 includes auxiliary declarations. Independent nanoda replay was skipped. Comparison to starting head `cc6505a62adb3103540a27602a0b123ff3ec3128` showed only STATUS and FORMALIZATION additions after that source commit.

New candidate proofs in Entropy.lean (this commit) for cor:count, no claims of verification until exact CI logs are retrieved:

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `t ∈ edgeZeroResidueChoices v ↔ t.length = colorMaskCount (colorBinaryMask v) ∧ colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t)` | length enumeration, filter | C: mem_edgeZeroResidueChoices_iff |
| `(!q) ∉ t → t = List.replicate t.length q` | Boolean list induction | C: edgeBool_eq_replicate_of_absent |
| `colorDenom v ∣ colorWeightSum v → List.replicate (colorMaskCount (colorBinaryMask v)) true ∈ edgeZeroResidueChoices v ∧ List.replicate (colorMaskCount (colorBinaryMask v)) false ∈ edgeZeroResidueChoices v` | inverse choice encoding, absent-color mass zero, total mass, fixed-mask invariance | C: edgeZeroResidueChoices_endpoints |
| `colorDenom v ∣ colorWeightSum v → edgeZeroResidueChoices v = insert (List.replicate (colorMaskCount (colorBinaryMask v)) true) (insert (List.replicate (colorMaskCount (colorBinaryMask v)) false) (edgeProperResidueChoices v))` | endpoint membership, constant Boolean lists, filter | C: edgeZeroResidueChoices_eq_insert |
| `0 < colorMaskCount (colorBinaryMask v) → colorDenom v ∣ colorWeightSum v → (edgeProperResidueChoices v).card + 2 = (edgeZeroResidueChoices v).card` | endpoint set equality, distinct endpoints, neither proper, insertion cardinalities | C: edgeProperResidueChoices_card |
| `0 < colorMaskCount (colorBinaryMask v) → (integralFixedEdgeWords v).card = if colorDenom v ∣ colorWeightSum v then (edgeZeroResidueChoices v).card - 2 else 0` | verified fixed-edge count, candidate endpoint subtraction, natural arithmetic | C: integralFixedEdgeWords_card_zeroResidue |

Limitations: when s=0 the endpoints are identical (one empty list), so the additive two-cardinality identity is false. The manuscript explicitly assumes s>0 before thm:triangle and cor:count. When D does not divide H, the all-true endpoint need not belong to the residue family (e.g. mask of [one,zero,zero]: D=5, H=1). The count remains for marked words, and is not yet identified with the manuscript's indexed subsets, all three edges or distinct points. No changes to hypotheses or prior theorem statements. Local Lean/lake absent and direct GitHub DNS failed. Re-read root imports, Entropy, manuscript thm:triangle/cor:count, status, backlog and inventory; retrieved and screened 24 further imported modules for obvious source admissions, not a full semantic audit. Remaining modules batch hit tool call limit. Independent proof review and whole corpus claim audit incomplete. Manuscript unchanged (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; thm:product and critical dimension preserved). Discovery paused. Check exact candidate CI before additional source edits.

### 17 December — support and return criteria verified; finite fixed-edge residue families candidate

Actual [job 154634805080](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50147167564/job/154634805080) raw logs confirm checkout `a18b073286b584a5f007077f3a0a56c1e74386f6`, 1,222 successful build jobs, root axiom audit 2,010 declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. **V at this exact commit**: colorEdgeChoices_true_mem and colorEdgeChoices_false_mem (propext), colorEdgeWord_proper_iff and colorEdgeWord_return_iff (all three allowed axioms). This supersedes C in the historical entry below. Independent nanoda replay, lint and standalone tests skipped. Comparison to starting branch showed only the two research audit documents changed since the built source.

New [candidate source 04402550d1ec3e63452d2c92ec399d7a9417b54f](https://github.com/h2ocoder/colored-carry-geometry/commit/04402550d1ec3e63452d2c92ec399d7a9417b54f) appends finite Boolean choice enumeration, zero-residue and proper-residue filters, and the fixed-reference-edge word family, with four candidate lemmas. Exact push [job 154677174238](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50159187274/job/154677174238) subsequently appeared; in_progress, raw logs returned 404 BlobNotFound. No candidate verification claimed. No changes to prior statements, admissions or new axioms.

The finite family counts marked words, not primitive cycles or arbitrary real triangle points. The mass divisibility predicate has not yet been connected to the explicit indexed subset sum in the manuscript; exclusion of exactly two distinct endpoints needs positive odd count and D dividing H. The other two edges and transfer to distinct points remain separate. Re-read status, backlog, inventory, 48 root imports, Entropy, Symbolic, Rational and manuscript thm:triangle and cor:count (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; critical dimension and complementary product labels present). Full module rescan and corpus proof audit, local Lean build, independent replay and manuscript compilation remain incomplete. Discovery paused; main and manuscript untouched. Check exact candidate CI before any further Lean edits.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `t ∈ edgeBoolWordsOfLength n ↔ t.length = n` | induction, explicit Boolean alphabet, finite image and union membership | C: mem_edgeBoolWordsOfLength_iff |
| `t ∈ edgeProperResidueChoices v ↔ t.length = colorMaskCount (colorBinaryMask v) ∧ colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t) ∧ true ∈ t ∧ false ∈ t` | two nested filters, membership in length enumeration | C: mem_edgeProperResidueChoices_iff |
| `w ∈ integralFixedEdgeWords v ↔ colorBinaryMask w = colorBinaryMask v ∧ CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ (∃ x : Point, coloredFollows w x x)` | exact mask, two inverse laws, verified proper/return equivalences; manuscript cor:count | C: mem_integralFixedEdgeWords_iff |
| `(integralFixedEdgeWords v).card = if colorDenom v ∣ colorWeightSum v then (edgeProperResidueChoices v).card else 0` | image injectivity on correct-length Boolean choices via roundtrip; empty case | C: integralFixedEdgeWords_card |


### 17 December — fixed-edge encoding verified; support and return criteria candidate

Actual [job 154587835997](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50133800200/job/154587835997) raw logs show checkout `dd86063abe352ec45bc99146899db8612813bbf1`, 1,222 successful build jobs and root axiom audit of 2,006 declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. **V at this exact commit** for colorMaskCount_binary, colorEdgeChoices_length, colorEdgeWord_no_omegaSq and colorEdgeWord_roundtrip (propext), colorEdgeWord_mask (no axioms), colorEdgeChoices_roundtrip (all three allowed axioms). This supersedes the pending labels in the preceding chronological entry; +49 includes generated definitions/auxiliaries, not 49 research claims. Independent nanoda replay, lint and standalone tests not performed. Comparison to starting head 6da0ab40cd779eaa9262c3354af7ee3b23c2e4cc showed only FORMALIZATION and STATUS changes.

New [source a18b073286b584a5f007077f3a0a56c1e74386f6](https://github.com/h2ocoder/colored-carry-geometry/commit/a18b073286b584a5f007077f3a0a56c1e74386f6) appends four candidates to Entropy.lean, preserving all prior statements. [Exact source job 154634805080](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50147167564/job/154634805080) queued at lookup; no build/audit verification yet. All four remain C. Comparison to starting head reports only 53 appended lines in Entropy.lean. Main and manuscript not modified; discovery remains paused.

| Exact statement (Lean names in ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `true ∈ colorEdgeChoices w ↔ CarryColor.one ∈ w` | encoder recursion and constructor induction | C: colorEdgeChoices_true_mem |
| `CarryColor.omegaSq ∉ w → (false ∈ colorEdgeChoices w ↔ CarryColor.omega ∈ w)` | encoder recursion and constructor induction; absent-color premise excludes loss of omegaSq | C: colorEdgeChoices_false_mem |
| `t.length = colorMaskCount b → ((CarryColor.one ∈ colorEdgeWord b t ∧ CarryColor.omega ∈ colorEdgeWord b t) ↔ true ∈ t ∧ false ∈ t)` | verified inverse, decoder absence, preceding membership lemmas; manuscript cor:count | C: colorEdgeWord_proper_iff |
| `(∃ x : Point, coloredFollows (colorEdgeWord (colorBinaryMask v) t) x x) ↔ (colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t) ∧ colorDenom v ∣ colorWeightSum v)` | colored_edge_return_iff, colorMass_zero_iff, decoder mask and absence, fixed-mask H/D invariance | C: colorEdgeWord_return_iff |

The return criterion holds even for a total decoder with malformed choice length; the proper-subset equivalence needs exact length (e.g. b=[] and t=[true,false] is a counterexample without it). False-choice membership needs absent omegaSq (w=[omegaSq] is a counterexample). Positive odd count is still necessary for excluding two distinct monochromatic endpoints in the finite count. Residue-filter cardinality, selected indexed weight sum, transport to other edges, geometric point correspondence and analytic bridges remain open. No claim that arbitrary affine triangle points return, or that marked words count primitive cycles.

Re-read STATUS, Backlog, FORMALIZATION, 48 root imports, Entropy source and relevant Rational and Symbolic declarations, manuscript cor:count from blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Attempted whole-root module retrieval exceeded the tool call limit; no completed source rescan or corpus claim audit, local Lean build, independent replay or manuscript compilation claimed. Critical dimension and complementary product untouched. Check exact candidate CI before any further Lean changes; repair failures first.


### 17 December — affine face criteria verified; fixed-edge subset encoding candidate

Actual [job 154548776879](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50122695072/job/154548776879) raw logs confirm checkout `9880030f62cdefbb297e7191beb44bb70af6d14b`, 1,222 successful build jobs, successful root axiom audit of 1,957 declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. **V at this exact commit** for colorDenom_eq_of_mask_eq and colorWeightSum_eq_of_mask_eq (propext, Quot.sound), colored_return_mass_coordinates, colored_return_full_support_iff_strict and mem_integralInteriorPoints_iff_strict (all three permitted axioms). This supersedes the pending labels in the preceding entry; +16 includes definitions/auxiliaries, not 16 independent claims. Independent nanoda replay, lint and standalone tests skipped. Comparison to starting head 82bfb28a7ef4f5c79570c76c893c93fe478c6033 showed only FORMALIZATION and STATUS changes.

New candidate [dd86063abe352ec45bc99146899db8612813bbf1](https://github.com/h2ocoder/colored-carry-geometry/commit/dd86063abe352ec45bc99146899db8612813bbf1) adds a Boolean choice encoding in Entropy.lean for the existing manuscript cor:count, restricting to the fixed edge with absent omegaSq. Exact push [job 154587835997](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50133800200/job/154587835997) in progress; raw logs returned 404 BlobNotFound at check. All six new declarations remain C until exact build and root audit pass. No changed previous statements, admissions or new axioms. Main and manuscript untouched; discovery paused.

| Exact statement (Lean names in ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `colorMaskCount (colorBinaryMask w) = colorOddCount w` | colorOddCount recursion, mask definition, induction on w | C: colorMaskCount_binary |
| `(colorEdgeChoices w).length = colorOddCount w` | recursive encoding, constructor cases | C: colorEdgeChoices_length |
| `colorBinaryMask (colorEdgeWord b t) = b` | decoder recursion on b; even entries do not consume choices, odd entries use one choice | C: colorEdgeWord_mask |
| `CarryColor.omegaSq ∉ colorEdgeWord b t` | decoder branches, induction | C: colorEdgeWord_no_omegaSq |
| `CarryColor.omegaSq ∉ w → colorEdgeWord (colorBinaryMask w) (colorEdgeChoices w) = w` | induction on w with the absent-color premise | C: colorEdgeWord_roundtrip |
| `t.length = colorMaskCount b → colorEdgeChoices (colorEdgeWord b t) = t` | induction on mask, length equality ensures enough choices at each odd entry and no unused tail | C: colorEdgeChoices_roundtrip |

The Boolean list chooses which of the s odd positions receive color one (true) versus omega (false); the decoder is total but arbitrary-length choice lists need not round-trip. E.g. b=[] and t=[true] lose the extra choice. Encoding omegaSq as false is deliberately lossy outside the absent-color premise (e.g. w=[omegaSq] decodes as [omega]). No support or integrality premise is dropped. The manuscript's cor:count is valid at the paper level for s>0: H>0 and D≠0; a proper nonempty subset is exactly two-color support; when D divides H the empty and full subsets are distinct and admissible. If D does not divide H the verified boundary criterion forbids returns. The exact residue-filter cardinality, Boolean choice mass = indexed subset sum, exclusion of monochromatic endpoints, and transport to the other two edges and distinct integral points are separate obligations. For s=0 there is only one subset and the three vertices coincide, so the 3(Z_w−2) expression must not be asserted. Fixed marked words are not primitive cycles. The verified strict affine criterion likewise still presupposes return existence and is not a real-topological interior theorem.

Re-read STATUS, Backlog, FORMALIZATION, 48 root imports, relevant Entropy, Rational and Symbolic sources, and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (thm:triangle, cor:count, critical-dimension discussion). Full imported-module rescan and corpus proof audit incomplete; no independent local Lean replay or manuscript compilation performed. No analytic conclusions promoted. Next check actual exact candidate CI before adding any more Lean code; repair failures first. Critical dimension and complementary product statements remain unchanged.


### 17 December — discrete interior point count verified; affine face criteria candidate

Actual [job 154504517903](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50110111861/job/154504517903) raw logs confirm checkout `f8cb87f07910fbccf47fc4a7fed38c688d12f1ec`, 1,222 successful build jobs, 1,941 declarations under ColoredCarry all within [propext, Classical.choice, Quot.sound]. All five point-correspondence declarations printed only permitted axioms: colorScale_eq_of_mask_eq (propext, Quot.sound), colorReturnPoint_follows, mem_integralInteriorPoints_iff, integralInteriorPoints_card, integralInteriorPoints_six_dvd (all three permitted axioms). **V at this exact commit**, superseding the candidate labels in the preceding chronological entry. Increase of nine declarations includes definitions/auxiliaries. Independent nanoda replay, lint and tests skipped. Comparison to starting head a9d0a2a87b835ee4a280468dc1d326090d5a030e shows only FORMALIZATION and STATUS changes. No primitive-cycle count or real-topological conclusion established.

New candidate [9880030](https://github.com/h2ocoder/colored-carry-geometry/commit/9880030f62cdefbb297e7191beb44bb70af6d14b) adds five fixed-mask affine criteria in Entropy.lean without altering existing statements. [Exact source job 154548776879](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50122695072/job/154548776879) in_progress; raw log retrieval returned 404 BlobNotFound; no build/audit verification yet. All five remain C until actual exact build and audit logs pass. Re-read status, backlog, inventory, 48 root imports, Entropy, Symbolic, Rational declarations, manuscript thm:triangle and cor:count from blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; dimension and product labels present. No complete module rescan or full corpus proof audit performed. Main and manuscript untouched, discovery paused.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For w,v with equal colorBinaryMask, D(w)=D(v) | thm:triangle fixed itinerary; mask length and colorScale_eq_of_mask_eq | C: ColoredCarry.colorDenom_eq_of_mask_eq |
| Same premise implies H(w)=H(v) | colorWeightSum recursion; mask-head cases, suffix scale equality and induction | C: ColoredCarry.colorWeightSum_eq_of_mask_eq |
| For any integral return x=(a,b) following w, write U=D(w)a, V=D(w)b. Then 3A=H+2U−V, 3B=H+2V−U, 3G=H−U−V | thm:triangle barycentric arithmetic; colored_return_iff, colorCarry_partition, colorMass_total, integer linear arithmetic | C: ColoredCarry.colored_return_mass_coordinates |
| Under same return premise, every nonzero color occurs iff H+2U−V>0, H+2V−U>0, H−U−V>0 | previous identity, colorMass_nonneg, colorMass_zero_iff; cases on colors | C: ColoredCarry.colored_return_full_support_iff_strict |
| For any reference v and x, x∈integralInteriorPoints(mask v) iff there exists a returning w with mask w=mask v and the three strict inequalities hold at x using H(v),D(v) | mem_integralInteriorPoints_iff, fixed-mask invariance and preceding strict criterion | C: ColoredCarry.mem_integralInteriorPoints_iff_strict |

The expressions are signed-denominator affine numerators, not inequalities obtained by multiplying by a presumed positive D. Both signs of D are covered. For geometric interpretation require positive odd count (H>0) and hence a nonempty word with D≠0. For all-even itineraries H=0 and all three strict inequalities cannot simultaneously hold, so the discrete empty-family result is not a claim of a nondegenerate triangle. The real convex hull/interior bridge (including affine independence over R), exact edge/vertex counting and analytic dependencies remain open. No assertion that arbitrary lattice points satisfying inequalities are periodic: the existential returning-word condition is retained.


### 17 December — fixed-mask word enumeration verified; integral point correspondence candidate

Actual [repair job 154456944418](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50096636676/job/154456944418) completed: raw logs show exact checkout `8a0ae709e133d6f3c98ffe148b246ffc40d58e83`, 1,222 successful build jobs, 1,932 declarations under ColoredCarry audited within propext, Classical.choice, Quot.sound. All four names mem_colorWordsOfLength_iff, mem_integralInteriorWords_iff, integralInteriorWords_closed, integralInteriorWords_six_dvd printed only those permitted axioms. **V at this exact commit**; prior failure/pending entries are historical. Count increase 14 includes generated and auxiliary declarations, not fourteen separate research claims. Comparison to starting research branch shows only the two audit/status documents changed since that source.

New source [f8cb87f07910fbccf47fc4a7fed38c688d12f1ec](https://github.com/h2ocoder/colored-carry-geometry/commit/f8cb87f07910fbccf47fc4a7fed38c688d12f1ec) adds five candidate lemmas transferring the marked-word count to distinct integral returning points. Exact push [job 154504517903](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50110111861/job/154504517903) subsequently appeared, in progress at check; raw log retrieval returned 404 BlobNotFound. No candidate verification claimed. No new axioms/admissions or altered hypotheses in existing statements. Full real triangle/relative interior and exact edge count remain separate obligations. Full corpus proof audit and module rescan incomplete; root imports (48), Entropy, Symbolic, backlog, status and inventory consulted; cor:count read from manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9, dimension/product labels present. No independent local kernel replay or manuscript compilation claimed. Main and manuscript untouched; discovery paused.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For any colored lists w,v with colorBinaryMask w = colorBinaryMask v, colorScale w = colorScale v | cor:count fixed itinerary; induction, head zero/nonzero cases | C: ColoredCarry.colorScale_eq_of_mask_eq |
| If ∃ x:Point, coloredFollows w x x, the chosen representative colorReturnPoint w follows w back to itself | Classical.choose_spec, dependent if; total fallback (0,0) unused for returning words | C: ColoredCarry.colorReturnPoint_follows |
| For any binary list b and x:Point, x∈integralInteriorPoints b iff ∃w, mask(w)=b, every nonzero color occurs in w, and coloredFollows w x x | cor:count; image membership, mem_integralInteriorWords_iff, colorReturnPoint_follows, colored_return_unique; full support implies nonempty | C: ColoredCarry.mem_integralInteriorPoints_iff |
| For all b, card(integralInteriorPoints b)=card(integralInteriorWords b) | Finset.card_image_iff, colored_return_word_unique, mask length and scale equality | C: ColoredCarry.integralInteriorPoints_card |
| For all b, 6 divides card(integralInteriorPoints b) | preceding exact equality and verified integralInteriorWords_six_dvd | C: ColoredCarry.integralInteriorPoints_six_dvd |

The point family is defined as the image of the complete finite marked-word family under the representative function; the exact membership theorem excludes reliance on a search bound. Distinctness is at fixed itinerary, not across arbitrary lengths or masks. Empty words return at every point, so colored_return_unique needs nonempty words; full support supplies this here. No claim yet that this discrete family equals the real open-interior points of the manuscript triangle, nor a count of primitive cycles. The noncomputable representative function is not an enumerator. Check exact CI before any further Lean edits.


### 17 December — fixed-mask enumeration CI failure; explicit alphabet repair

Actual [job 154412596772](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50084175245/job/154412596772) for d9b25054c17bf3feb837c6cbdf75bf64804402f3 failed at Entropy.lean:1411:12: failed to synthesize Fintype CarryColor. All four new printed theorems depend on sorryAx from compiler error recovery; the root axiom audit was skipped. They are failed-build candidates, not verified. Last verified exact source c7e9a1540b22d92dfc0fcea495af51a027ee7527: [actual job 154371973271](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50072655961/job/154371973271), re-read this run, 1,222 successful build jobs, 1,918 declarations within propext, Classical.choice, Quot.sound.

[Repair 8a0ae709e133d6f3c98ffe148b246ffc40d58e83](https://github.com/h2ocoder/colored-carry-geometry/commit/8a0ae709e133d6f3c98ffe148b246ffc40d58e83) replaces Finset.univ with the explicit four-constructor alphabet {zero, one, omega, omegaSq} and proves membership by constructor cases and decide. This preserves the exact enumeration and all four statements/hypotheses; no new axioms, admissions or instances. Exact push workflow lookup initially returned no runs; [branch Actions](https://github.com/h2ocoder/colored-carry-geometry/actions?query=branch%3Aresearch%2Fsu3-weight-lattice). Do not promote any of the four candidates until actual build and root audit pass for the repair. Exact repair [CI job 154456944418](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50096636676/job/154456944418) subsequently appeared and was in progress; raw logs returned 404 BlobNotFound at this check. See preceding fixed-mask table for exact statements/dependencies. The complete point-count correspondence still requires a nonempty itinerary (empty word returns at every point), whereas the fully supported marked-word family is empty for an empty mask. Edge counts, real geometry and analytic bridges remain open. Re-read status, backlog, inventory, root imports, Entropy, Symbolic, manuscript cor:count (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; dimension/product labels present). Full module rescan and corpus proof audit not completed. No discovery work; main and manuscript untouched.

Started 16 December 2026, at the user's explicit request. **Discovery mode is paused.**
The task is to audit and formalize the existing mathematical work before continuing
Collatz research. Do not introduce new conjecture attacks. Work on
`research/su3-weight-lattice` only; preserve main, the manuscript, and prior work.
The hourly automation now performs formalization and audit, not discovery.

## Acceptance gate

- Every mathematical claim must have a source, exact statement and hypotheses,
  dependency list, and specific Lean declaration(s), or an explicit gap/exception.
- A successful executable check or a paper proof is not a Lean proof. Do not
  silently replace the claim by a weaker theorem or use an external result as
  a new axiom. If an external result is not formalized, label its downstream
  conclusion conditional, even if its implication is checked by Lean.
- No sorry/admit, new axioms, or disabling the audit. Require the normal
  `lean-research.yml` build and root axiom audit on the exact source commit.
- Distinguish primitive cycles, arbitrary returns, rational closures, finite
  witnesses and asymptotic families. Open scalar Collatz goals remain OPEN.
- On CI failure stop adding math and repair/revert the candidate only.
- Do not resume research automatically after completion.

## Reproducible baseline and current candidate

Pre-sprint successful source checkpoint:
[bc13ec4d0c99f0d2a5a9aace9c8fc0a9f948948f](https://github.com/h2ocoder/colored-carry-geometry/commit/bc13ec4d0c99f0d2a5a9aace9c8fc0a9f948948f),
[actual CI job log](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49645137935/job/152902375217).
The logs were retrieved again in this sprint: 1219 build jobs succeeded;
1517 declarations under ColoredCarry passed the allowlist
(propext, Classical.choice, Quot.sound). This is a declaration count, NOT a count
of separately verified research claims. Lint is not a substitute for the axiom
audit. At the verified pre-sprint head `170929d76889713b5aa38062424c3356d73ebbd3`, the branch was 104 commits ahead of the checkpoint with no reported changes to lean/, paper/, or .github/. Local Lean/lake unavailable in the scratch environment; rely on actual GitHub Actions.

Verified pre-sprint HEAD: `170929d76889713b5aa38062424c3356d73ebbd3`.
New successful checkpoint [95642b62f471568c143860b75f7f628bb2d672ec](https://github.com/h2ocoder/colored-carry-geometry/commit/95642b62f471568c143860b75f7f628bb2d672ec):
five declarations in `lean/ColoredCarry/EvenCharge.lean` (see below).
[CI run 49814655607](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49814655607)
completed successfully. [Actual job log](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49814655607/job/153480595780) confirms 1219 build jobs, 1530 audited declarations, and all five named declarations below depend only on propext, Classical.choice, Quot.sound. **VERIFIED** at this exact commit. Subsequent documentation-only commits do not change Lean sources. Next patch may proceed in the next formalization run.


### Source coverage check

At candidate commit `95642b62f471568c143860b75f7f628bb2d672ec` the Lean directory inventory contains exactly 48 .lean files; all 48 are directly imported by ColoredCarry.lean, no missing/orphan modules. All 48 source files were fetched and scanned for explicit axiom/constant declarations and sorry/admit text. The only three hits were explanatory comments in CompanionBound, ParityCoding and TotientBound. This lexical scan is not a kernel check (macros/generated declarations can evade lexical checks). The baseline actual axiom audit is authoritative; candidate CI initially returned 404 for logs mid-run, then completed successfully and actual logs were retrieved.


### 16 December 2026 — closing-displacement audit

Re-read actual job 153480595780: 1,219 successful build jobs and 1,530
declarations audited under ColoredCarry, allowlist propext, Classical.choice,
Quot.sound. The five shifted-carry declarations print only allowed axioms.
Comparison from 95642b62f471568c143860b75f7f628bb2d672ec to starting head
d59f3d316f8647857b1096ad3433fc92cca643dd reports only the two research
status files changed. Lint and standalone kernel rechecker were skipped.

New candidate [e44fd66faca74ebe61e5147b37e9211495a69855](https://github.com/h2ocoder/colored-carry-geometry/commit/e44fd66faca74ebe61e5147b37e9211495a69855),
[CI run 49815988138, job 153485295674](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49815988138/job/153485295674).
**VERIFIED** at this exact commit. Actual logs checked 16 December 2026: checkout matches e44fd66faca74ebe61e5147b37e9211495a69855, 1,219 successful build jobs, 1,538 declarations audited within propext, Classical.choice, Quot.sound. All three new names print only allowed axioms (the first two require propext and Quot.sound; the gcd also uses Classical.choice). Lint and independent rechecker skipped; no local Lean/lake executable. Next batch may proceed after this checkpoint.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For every word w and length k>0, D(w,k) mod 2 = 1 | Affine-closing-clocks §1; D=2^k-3^s, elementary parity induction | V (e44fd66): `ColoredCarry.ResonantClosure.denominator_odd` |
| For a realized integer arc x to y=T^k(x), k>0, every integer m dividing D satisfies m divides C iff m divides y-x | Affine-closing-clocks §3; carry_displacement, oddness of m, private remove_twos | V (e44fd66): `ColoredCarry.ResonantClosure.carry_dvd_iff_displacement` |
| Under the same arc hypotheses, gcd(|D|,|C|)=gcd(|D|,|y-x|) | Affine-closing-clocks §3; previous lemma, gcd divisibility in both directions | V (e44fd66): `ColoredCarry.ResonantClosure.carry_displacement_gcd` |
| For D>0 the reduced denominator q=D/gcd(D,C)=D/gcd(D,y-x) and for y≠x, q≥D/|y-x| | Same §3; gcd equality plus elementary positive division; inequality still paper-only | V (e44fd66) for gcd; P for quotient inequality |

**Correction to source:** the assertion D coprime to six in §1 was missing
s>0. All-even words of even length give 3|D (n=2 gives D=3).
The affine order/spectrum proof works for every odd D>1 including p=3:
the binomial estimate uses v_p(j)≤j−2 for odd p and j≥2, not p≥5.
[Correction commit](https://github.com/h2ocoder/colored-carry-geometry/commit/eff38d7fcc062b8b1be14043a1a0842260104431)
retains the full theorem, rather than restricting its hypotheses. At k=0,
D=C=0 and the oddness argument is inapplicable. Neither actual positive
cycle exclusion nor fixed-seed descent follows from the gcd theorem.

### Manuscript theorem-level audit: period, dimension, complementary pairs

These entries refer to the unchanged manuscript blob
6a5dda3983e111a7a380df35ef5b1765ce3db3e9 and the successful Lean checkpoint
95642b62f471568c143860b75f7f628bb2d672ec. V refers to precisely the listed
Lean statement, not the entire manuscript theorem when only a bridge is proved.

| Manuscript label / statement | Verified declarations and exact scope | Remaining dependency / status |
|---|---|---|
| thm:periodlock: integer periodic F-point has least full period equal to least binary period | Period.rational_period_lock (namespace ColoredCarry): for q odd positive, return at d*k (d>0), binary k-periodic, return at k iff q divides D times each numerator coordinate; q=1 suffices | V for block criterion; P for explicit least-period wrapper and integer F representation |
| thm:order: periodic rational z with binary k-block, s ones, reduced denominator q; for e≥1, F^(ek)z=z iff q divides 2^(ek)-3^(es); least full period k ord_q(3^s/2^k) if k least binary period | `ColoredCarry.rational_period_lock` handles coordinate divisibility for one block under periodicity | P for least common reduced denominator, repeated counts and order/least-period bridge. Need coprimality from periodicity, not arbitrary rational state |
| thm:fiberdim: for every infinite binary w, dim_H X_w = liminf (s_k/k) log_2 3; lower homogeneous log growth=(dim−1)log 2 | Entropy.adjusted_eq establishes finite integer-power product, no Hausdorff theory | P for both analytic limits, p-adic full coding, covers and mass distribution; do not mark dimension theorem V |
| thm:subcritical: d_w<1 implies every rational point in fiber eventually periodic | `ColoredCarry.subcritical_eventuallyPeriodic` for integer pairs and `ColoredCarry.rational_subcritical_repeat` for fixed odd numerator denominator, under Subcritical(w): ∃K>0, ∀C N, ∃n≥N, C*(K+1)^n*3^s_n < (2K)^n | V for discrete implication; P for equivalence with d_w<1 and rational-coordinate representation |
| thm:growthdistortion: fixed positive odd q, N distinct input states, all N+1 nonzero, R_i=max numerator absolute coordinates, B=#input R_i<q: absolute log distortion ≤2√2 q√N+B log(3q), B≤(2q−1)^2−1; normalized lower/upper limit identity on nonperiodic paths | `ColoredCarry.numerator_equations`, `ColoredCarry.numerator_height` supply one-step cleared equations and upper bound | P for lower distortion, radius packing, logarithmic summation and limit; fixed point −1 invalidates dropping distinctness |
| thm:product: complementary infinite parity rational scalars x,y in Q∩Z_2 both eventually periodic | `ColoredCarry.complementary_product_drop` for odd denominators q,r and numerator magnitudes exceeding respective |q|,|r|; `ColoredCarry.complementary_one_periodic`, `ColoredCarry.complementary_both_periodic` with opposite numerator parity at every index | V for discrete theorem with odd fixed denominator; P for explicit Q∩Z_2 coordinate transport. Does not assert existence of rational complement |
| thm:s4: permutations preserving all rational-coordinate points exactly those fixing zero; each other permutation sends an actual Eisenstein integer to a nonrational coordinate | `ColoredCarry.expanding_line_not_periodic` for (a,−1−a), a>0; complementary_both_periodic | P for full four-symbol coding, Weyl actions and coordinate transport; global result is disjunctive, not positive scalar irrationality |
| thm:pairinteger: infinite opposite parity integer pairs exactly (0,−1),(−1,0),(1,2),(2,1) | `ColoredCarry.integral_complementary_iff` with all-index opposite parity iff SpecialPair | V at exact checkpoint (definition of SpecialPair gives list) |
| thm:pairinteger finite clause: nonspecial nonzero x,y with L opposite-parity steps, j=floor(L/2), 6^j ≤ |xy|5^j | `ColoredCarry.special_predecessor`, `ColoredCarry.integral_complement_two_step` prove two-step product contraction and prevent entry into special set | V (483af5e) for exact finite exponent inequality wrapper; infinite classification already V. Nonzero premise essential |

The latter table is a first mapping of exact manuscript claims, not an
independent certification of the p-adic/analytic proofs. No manuscript
content was removed or modified.



### 16 December 2026 — finite complementary-prefix obstruction and manuscript coverage

Re-read actual [job 153485295674](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49815988138/job/153485295674): 1,219 successful build jobs, 1,538 declarations under the root within propext, Classical.choice, Quot.sound; all three closing-displacement declarations printed permitted axioms. Comparison from e44fd66 to starting head 071d9513370a4baaa8d792d463655c428c5c590a shows only three research Markdown files changed; no Lean, workflow or manuscript changes. The local scratch container in this run does not retain the interactive Lean installation: lean/lake absent, git ls-remote failed DNS resolution. No local check claimed.

[Candidate 483af5ed88e00103be67fa3a1db6e878cb8a3723](https://github.com/h2ocoder/colored-carry-geometry/commit/483af5ed88e00103be67fa3a1db6e878cb8a3723), [CI run 49828621895](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49828621895), **VERIFIED**. Actual job 153530266219 retrieved 16 December 2026; checkout matches 483af5ed88e00103be67fa3a1db6e878cb8a3723, 1,219 successful build jobs, 1,549 audited declarations under ColoredCarry within propext, Classical.choice, Quot.sound. Both printed declarations depend only on these allowed axioms. Lint and standalone rechecker skipped.

| Exact statement / source | Dependencies and status |
|---|---|
| For integers x,y nonzero and not SpecialPair, opposite parity at indices i<2j implies 6^j ≤ (abs x abs y)5^j | V (483af5e): ColoredCarry.integral_complement_prefix_product; special_predecessor, integral_complement_two_step, orbit_ne_zero, induction and Nat inequalities |
| Same hypotheses with opposite parity at indices i<L imply 6^(L/2) ≤ (abs x abs y)5^(L/2), division in Nat | V (483af5e): ColoredCarry.integral_complement_finite_prefix; exact finite clause of manuscript thm:pairinteger, previous candidate; no parity at the last endpoint required |

Additional manuscript statement coverage (read the theorem and proof, matched finite declarations at e44fd66; no new certification of unformalized claims):

| Manuscript label / exact scope | Lean coverage and remaining dependencies |
|---|---|
| thm:triangle: fixed binary word with s>0, each coloring has distinct rational periodic candidate ((A-G)+(B-G)ω)/D, in convex hull of (H/D) times 1,ω,ω²; integral iff A≡B≡G mod abs D; vertex/edge/interior corresponds to 1/2/3 colors; boundary integrality implies D divides H; axis periodic point is vertex | P; Entropy.step_equations provides only bounded local coordinate errors, not exact labeled vector carry or its converse. Need F4 parity coding, first-differing valuation, convex geometry, integral certificate, axis transport. |
| thm:pol: signs of (2a-b)(a-2b)(a+b) preserved when nonzero; nonzero neutral point eventually negative; three axes a=0,b=0,a=b completely invariant | V (ae580bf) for strict polarity and complete axis invariance, via step_axes_iff, step_polarity_factors, step_polarity. V (cefc04b) for neutral-line halving termination (actual CI 49854325369). Origin exception essential. |
| thm:lifts: scalar prefix of k steps, s odd, no-third-color splits a exactly residues −3^(−s) sum of selected weights mod 2^k, 2^s distinct residues, positive splits 1≤a≤n−1 | P; scalar PrefixGap not a colored lift theorem. Need vector endpoint realization, exact scalar projection, subset-sum valuation injectivity, invertibility of 3 mod 2^k and positivity. |
| thm:sparse first clause: q positive odd, Q≥q, finite integer S in abs x<Q32^h with T_q^(5h) injective on S, card S≤4Q27^h+2Q29^h | V: ColoredCarry.scalar_sparse, exact finite set statement, actually stronger signed odd q with abs q≤Q. |
| thm:sparse second clause: sum of reciprocal abs x over abs x≥Q in any finite distinct-input segment or finite set of periodic points ≤1824 | V for ColoredCarry.reciprocal_bound with ShiftBound and all abs x≥Q, ShiftBound.subset and segment_shift for distinct segments. P for explicit periodic-set ShiftBound wrapper and full filtered-sum theorem as printed. The bound does not require an invariant finite set of all orbit points. |
| thm:precision: a>0, q,r positive odd, first L bits of two numerator orbits match line U^i(a) and its complement; 1≤m≤L and 2^(L−m)>U^m(a)−a; n=m−1; B_q(n)=product_{j=1}^n(1+q/(3(2ceil(j/2)−1))); abs(xy)≥(4/3)^n/(B_q(n)B_r(n)), n<60 max(abs x,abs y,q,r) | V for ColoredCarry.line_prefix_no_repeat (finite parity obstruction), and scalar numerator one-step bounds. P for distinct signed odd-magnitude ranking, corrected product, binomial estimate and final explicit 60 bound; no full theorem name. Positive a and strict precision inequality essential. |

Review note: the finite complementary inequality uses the product at time 2 floor(L/2), not a required parity at time L. The verified declarations preserve the exact manuscript hypotheses. Manuscript and main remain unchanged; no discovery research.


### 16 December 2026 — lattice polarity and complete axis invariance

Confirmed actual [job 153530266219](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49828621895/job/153530266219) for 483af5ed88e00103be67fa3a1db6e878cb8a3723: 1,219 build jobs, 1,549 audited declarations; both finite complementary-prefix theorems printed only propext, Classical.choice, Quot.sound. The source comparison to starting head c29c600f0b48df55c962d2fa3922b638bcecc113 shows only FORMALIZATION.md and STATUS.md changed. Local lean/lake absent, direct git ls-remote fails DNS; no local build asserted.

New [candidate ae580bf901dba126b835b1215afea4745e74b35c](https://github.com/h2ocoder/colored-carry-geometry/commit/ae580bf901dba126b835b1215afea4745e74b35c), [CI run 49843138064](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49843138064), **VERIFIED** at this exact commit. Actual [job 153581840382](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49843138064/job/153581840382) checked 16 December: checkout ae580bf901dba126b835b1215afea4745e74b35c, 1,219 successful build jobs, 1,561 audited declarations; all three named theorems print only propext, Classical.choice, Quot.sound. Lint and standalone rechecker skipped. Three theorem candidates and one definition appended to the existing root-imported Entropy.lean, preserving old declarations. Source: manuscript thm:pol, integer coordinates, unchanged manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9.

| Exact statement | Dependencies / status |
|---|---|
| For z=(a,b), F(z)=(a',b'), a'=0 iff a=0, b'=0 iff b=0, a'=b' iff a=b | V (ae580bf): ColoredCarry.step_axes_iff; four parity cases of ColoredCarry.step, integer division and mod two |
| For each L=2a-b, a-2b, a+b, L(z)>0 implies L(F(z))>0 and L(z)<0 implies L(F(z))<0 | V (ae580bf): ColoredCarry.step_polarity_factors; same parity cases, integer discreteness; not a reverse implication |
| P=(2a-b)(a-2b)(a+b), P(z)>0 implies P(F(z))>0 and P(z)<0 implies P(F(z))<0 | V (ae580bf): ColoredCarry.step_polarity, cubicPolarity; previous lemma and sign-of-product identities |
| Nonzero neutral point eventually enters negative polarity | V (cefc04b): neutral_eventually_negative, neutral_odd_step, neutral_even_step; see next checkpoint |

Scope check: (2,1) is neutral and maps to (3,2), whose cubic polarity is -20; the sign implications must not be made biconditionals. (0,0) stays neutral. Axis equivalences are genuinely two-sided, unlike the strict negative polarity implication. No discovery or manuscript changes. Check the actual CI before any further Lean edits.

### 16 December 2026 — neutral-line exit and further manuscript mapping

Verified prior checkpoint ae580bf901dba126b835b1215afea4745e74b35c from actual job 153581840382 (1,219 jobs, 1,561 declarations, no unauthorized axioms). Compare to starting head ae3fadb21673f6a89b303d02de30f6851523cb34: only FORMALIZATION and STATUS Markdown changes, no Lean/workflow/manuscript changes. Manuscript blob remains 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Local lean/lake absent, GitHub DNS resolution failed. Source-level audit, not local kernel verification.

New [candidate cefc04b486509890948f5331817f403d99a08ab4](https://github.com/h2ocoder/colored-carry-geometry/commit/cefc04b486509890948f5331817f403d99a08ab4), [CI run 49854325369](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49854325369), **VERIFIED** at this exact commit (16 December 2026): actual job [153621843844](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49854325369/job/153621843844) confirms exact checkout, 1,219 successful build jobs and 1,600 declarations audited within propext, Classical.choice, Quot.sound. All three printed neutral-line declarations use only those axioms. Lint and standalone rechecker skipped. Three public theorems and a private orbit-shift helper appended to Entropy.lean. No new imports or changes to previous definitions.

| Exact statement | Source / dependencies / status |
|---|---|
| For integer pair z, cubicPolarity z = 0 and not both coordinates even imply cubicPolarity (step z) < 0 | V (cefc04b): ColoredCarry.neutral_odd_step; thm:pol, product-zero cases, parity and sign arithmetic. The odd input cases force respectively a=2b, b=2a, a+b=0; direct proof avoids relying on unformalized rotation equivariance. |
| For z ≠ (0,0), cubicPolarity z = 0 and both coordinates even, the step stays neutral, is nonzero, and height(step z)<height(z) | V (cefc04b): ColoredCarry.neutral_even_step; step_axes_iff, step_height, height≥2 for nonzero even pair; halving. |
| For z ≠ (0,0), cubicPolarity z=0 implies ∃ n:ℕ, cubicPolarity (orbit z n)<0 | V (cefc04b): ColoredCarry.neutral_eventually_negative; previous two lemmas, induction on strict height bound, private polarity_orbit_from_step. This is the remaining clause of thm:pol. Origin exclusion essential; origin is fixed. |

Additional manuscript mappings at verified checkpoint ae580bf (source statements read; these are coverage assessments, not certifications of the complete paper proofs):

| Manuscript claim | Verified pieces and outstanding proof obligations |
|---|---|
| thm:ranked: conditional on published verification below X=2^71 and logarithmic lower bound Simons–de Weger Lemma 12, N=b+Σ_even_runs ceil((e−1)/18)≥165 for nontrivial positive integer cycles; b≥165 in single-even-run class and b≥706 in dimer restriction | V for Valley.pair_chain, endpoints, raw_floor, valley_residue, extra_halvings, propagate_next, arc_bound, many_arcs, bracket; ValleyTrace.complete_run, expansion_bounds, carry_compose. P/E for cyclic parsing, counting U>s/6, log correction budget, marked-output partition, exact five-row log brackets, dimer specialization and external hypotheses. Note raw_floor is ≥ on normalized y, strict on unshifted y only via y−1. |
| thm:common: J=ceil(log₂ H)≥2, L=ceil(log_(5/4)(J+1)), ρ=log₃2, α=H₂(ρ), B_J=2^(αJ)J^(−3/2): abs R_H(k) ≪ B_J for k≥JL, abs D_H(k) ≪ B_J for k≥2JL | V for VisitPacking.row_injective, shift_packing, prefix_unique, high_prefix, scalar_lower and capped_prefix (finite shifts and parity barriers). P for curved-boundary martingale stopping estimate, word counting, multiscale recurrence and uniform constants; no independence assumed along actual trajectories. |
| thm:alltargets: 1≤X≤H, q=3^h, class c, A=Xq^(−2/3): U_(q,c)(X,H)=X F_(q,c)(H/X)+O(B_J+(1+A)^(32/33)log²(2X)), and U≪X(1+log q)/q+B_J | V for HeightOperator.finite_bound, strict_factor, contract and ResonantClosure.realize_endpoint at Q=1. P for exact CRT cylinders, identification with operator, measure-theoretic convergence and tail, all-time counting using thm:common; no general all-time union theorem in Lean. |
| thm:paired: fixed positive odd Q, J=ceil(log₂H)≥2, k≥8,000,000 J, abs R_H(k)≪_Q H^(α−11·10^(−9)), abs D_H(k)≪_Q H^(α−10^(−8)) | V for PairedWindows.lift_bits, stride_mass, pooled_mass, incoming, carry_bound, suffix_gap at Q=1; P/E for extension to Q, large-height separation, Diophantine input, entropy and global recurrence. Exact statement is signed numerator-box version and allows arbitrary excursions in D. |

No manuscript edits; no new discovery. Next verify actual CI at cefc04b before any further Lean edit. A green build alone does not establish completeness of manuscript coverage.

### 16 December 2026 — complete integer polarity and colored affine realization

Confirmed actual [job 153621843844](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49854325369/job/153621843844) at cefc04b486509890948f5331817f403d99a08ab4: 1,219 build jobs; 1,600 audited declarations (increase of 39, not 39 new theorems); standard allowlist only. All three neutral theorems printed allowed axioms. The exact integer-coordinate polarity theorem now has all its main clauses represented in Lean; the optional iterated sign/axis wrappers are elementary induction, and the geometric sector interpretation is separate. Compared this source checkpoint to starting head a7ec69ed06761af988f2680640aa2ac34c0af1a4: only FORMALIZATION and STATUS Markdown changed. No local Lean/lake; GitHub DNS fails in the scratch container. No local verification asserted.

New candidate [80f39ead8646ff783601aa815f4ef1b82c3c7acd](https://github.com/h2ocoder/colored-carry-geometry/commit/80f39ead8646ff783601aa815f4ef1b82c3c7acd), [CI run 49867775275](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49867775275), **VERIFIED** at this exact commit. Actual [job 153669504397](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49867775275/job/153669504397) confirms checkout 80f39ead8646ff783601aa815f4ef1b82c3c7acd, 1,219 successful build jobs, 1,709 audited declarations within propext, Classical.choice, Quot.sound. Five public theorems, a private algebra helper and definitions appended to root-imported Entropy.lean, without changing old definitions/imports. All five printed declarations have only allowed axioms (endpoint lemma has none).

| Exact statement | Source / dependencies / status |
|---|---|
| For c in the four representative colors and x,y integer pairs, the two equations m_c x_j+d_c,j=2 y_j (j=1,2) hold iff colorOf x=c and step x=y | V (80f39ead): ColoredCarry.colored_branch_iff; manuscript eq:pair and lem:cert, four residue cases; colorCorrection maps to (0,0),(1,0),(0,1),(-1,-1); no axis assumption |
| For any finite list w of colors, colorScale(w)=3^colorOddCount(w) and colorScale(w) mod 2=1 | V (80f39ead): ColoredCarry.colorScale_eq, ColoredCarry.colorScale_odd; recursive multiplier and count, parity |
| For any finite list w (including empty), x,y integer pairs, scale(w)x+carry(w)=2^length(w)y in both coordinates iff coloredFollows(w,x,y) | V (80f39ead): ColoredCarry.colored_affine_iff; exact recursive carry C(c::w)=scale(w)d_c+2C(w), scale odd, colored_branch_iff, private colored_affine_strip proving existence of integral intermediate coordinate and division by 2, list induction |
| coloredFollows(w,x,y) implies orbit x length(w)=y | V (80f39ead): ColoredCarry.colored_follows_endpoint; list induction and existing polarity_orbit_from_step |
| lem:cert additional starting residue class uniquely determined modulo 2^k by -3^(-s)C, with every such residue realizing the word | P: need explicit coordinate divisibility/coprime inverse (and converse); candidate covers exact integer-coordinate affine realization but not this congruence corollary |
| lem:cert carry closed sum of 2^j 3^(number of later nonzero symbols) times selected representatives | P: recursive carry defined in candidate; need explicit index-sum equivalence before marking entire manuscript lemma verified |
| thm:triangle distinctness of all colorings of the same binary word | P: earliest differing nonzero color contributes an odd multiple of a nonzero mod-2 pair; later corrections divisible by higher powers of two. Requires explicit shared-binary-weight/carry argument; not implied by just unique endpoint for a fixed word |
| thm:triangle boundary, congruences, and scalar projection | P: need D nonzero for k>0,s>0 (oddness suffices), equality with A-G,B-G, boundary divisibility of H, disjoint-subset uniqueness and barycentric geometry, then exact scalar projection and positivity; no claims about nonexistence of all cycles |
| cor:count edge count 3(Z_w-2) when abs(D) divides H, otherwise 0; 3 integral vertices or none; interior multiple of six | P: distinctness and free label action on nonempty ordered partitions, finite subset enumeration; counts marked words, not primitive cycles |

No manuscript edit. No discovery work. Exact build and audit now confirmed. The subsequent candidate below supersedes the pending status, not the mathematical scope. The analytic/critical-dimension proof remains outstanding.


### 16 December 2026 — carry triangle arithmetic and distinctness

Actual previous CI job 153669504397 retrieved, exact checkout and full audit
confirmed as above. The increase from 1,600 to 1,709 is 109 declarations,
including definitions and generated declarations, not 109 new theorems.
Comparison of 80f39ead to starting head 9f069573952477e63dd9b7a2f9decf51a97be1ab
shows only the two research Markdown files changed. Manuscript blob unchanged.
Local Lean/lake not installed in this execution environment; direct git
ls-remote failed DNS resolution. No local build or standalone replay claimed.

New candidate [350d86c5c14c457dec9fbbada7ad208a864db0d3](https://github.com/h2ocoder/colored-carry-geometry/commit/350d86c5c14c457dec9fbbada7ad208a864db0d3),
[CI run 49880214038](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49880214038), **FAILED** (see repair entry below). Seven public theorem candidates,
one private helper and two definitions appended to root-imported Entropy.lean.
No changes to prior definitions/imports.

| Exact statement | Proof source, dependencies, status |
|---|---|
| For every color c and finite list w, colorMass c w≥0, where M_c([])=0 and M_c(d::w)=[d=c] scale(w)+2M_c(w) | V (6d156f5): ColoredCarry.colorMass_nonneg; positive scale from colorScale_eq and induction. Manuscript weights eq:weights; explicit indexed-sum bridge still P. |
| For any finite colored word, C₁=M_one−M_omegaSq and C₂=M_omega−M_omegaSq | V (6d156f5): ColoredCarry.colorCarry_partition; recursive carry and recursive masses, four-color cases. Eq:colored. |
| For any w,v of equal length and equal scale, equality of their two-coordinate carries implies w=v | V (6d156f5): ColoredCarry.colorCarry_inj; private color_head_unique distinguishes the four residue pairs using odd suffix scales; cancel common head multiplier and induct. Fixed binary word implies equal length and scale, but explicit binary projection bridge still P. |
| For nonempty w, D=2^length(w)−scale(w)≠0 | V (6d156f5): ColoredCarry.colorDenom_ne_zero; even first term, odd second. Empty word has D=0 and excluded from rational candidate uniqueness. |
| For every w and integer pair x, coloredFollows w x x iff D*x₁=C₁ and D*x₂=C₂ | V (6d156f5): ColoredCarry.colored_return_iff; verified colored_affine_iff, algebra. No least-period assertion. |
| For every w, existence of integer return iff D divides C₁ and D divides C₂ | V (6d156f5): ColoredCarry.colored_integral_return_iff; extract and construct coordinate divisibility witnesses. Includes empty word. |
| For every w, existence of integer return iff D divides M_one−M_omegaSq and M_omega−M_omegaSq | V (6d156f5): ColoredCarry.colored_partition_return_iff; previous lemma and partition equation. Signed divisibility equivalent to modulus abs D. |
| thm:triangle: unique rational candidate, convex hull and face classification, boundary D divides H, axis point implies vertex | P for rational quotient uniqueness and injectivity of candidate map from carry injection, indexed weights and positive mass iff color occurs, total mass H, boundary divisibility, disjoint-subset uniqueness and geometry. Candidate checks only arithmetic portions listed above. |
| thm:lifts: prescribed scalar prefix of k steps with s odds, allowable splits a modulo 2^k exactly the residues −3^(−s) Σ_{i∈S}h_i for 2^s distinct subsets S; positive splits precisely those with 1≤a≤n−1 | P; dependencies are scalar/colored itinerary projection, affine realization (V), dyadic unit inverse and subset residue injection, positive coordinates preserved. Carry injection candidate alone proves neither residue injection of the sums nor existence of a positive split. The manuscript n=27 example disproves survival of a positive split until first drop (paper/computation, not Lean). |
| cor:projection: two-color integral return projects to scalar H/D with same itinerary; D>0 implies nontrivial positive cycle | P; rotation of colors, scalar sum-step identity and strict positivity, exact return and mass identity. A marked return need not be primitive. No converse and no exclusion of arbitrary cycles. |

First-pass proof review: distinctness only uses the first distinct color
modulo two after recursively canceling equal head scales; it does not rely
on real triangle geometry or assumed scalar convergence. The three-color
congruence criterion is bidirectional via actual integer realization, not
merely a rational candidate test. The boundary implication and split
count need additional hypotheses and are not promoted to verified.
Check the actual CI result before further Lean changes. Discovery paused;
main and manuscript unchanged.

### 16 December 2026 — carry triangle CI repair

The actual [job 153713474588](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49880214038/job/153713474588) for source commit [350d86c5c14c457dec9fbbada7ad208a864db0d3](https://github.com/h2ocoder/colored-carry-geometry/commit/350d86c5c14c457dec9fbbada7ad208a864db0d3) **FAILED**. Entropy.lean:597:16 left the goal `True ∧ True` in the four cons cases of `colorCarry_partition` after arithmetic normalization. The failed elaboration caused `sorryAx` to appear in that theorem and its dependent `colored_partition_return_iff`; this was not an explicit admission. The root axiom audit was skipped. The other five new printed declarations reported only permitted axioms, but none of the seven is promoted to V at a failed source checkpoint.

Repair [6d156f5df6bf0cbe938a837ad1e06873aa01f8a7](https://github.com/h2ocoder/colored-carry-geometry/commit/6d156f5df6bf0cbe938a837ad1e06873aa01f8a7) splits the conjunction with `constructor` before simplifying and normalizing each coordinate equality. No statement, hypothesis, import, or axiom policy changes. All seven rows in the preceding table were C pending the [repair CI run 49892736776](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49892736776), queued at first check. Last confirmed successful source remains [80f39ead8646ff783601aa815f4ef1b82c3c7acd](https://github.com/h2ocoder/colored-carry-geometry/commit/80f39ead8646ff783601aa815f4ef1b82c3c7acd): actual [job 153669504397](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49867775275/job/153669504397) reread, 1219 build jobs and 1709 declarations audited within propext, Classical.choice, Quot.sound. The failed candidate has no completed root audit count.

Re-read the manuscript thm:triangle, cor:count and cor:projection at unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Exact count obligations remain paper-only: for s>0 and M=|D|, Z_w counts subsets with weight sum divisible by M. There are 3 integral vertices iff M divides H, otherwise 0; open-edge count is 3(Z_w−2) iff M divides H, otherwise 0. Interior count counts ordered partitions into three nonempty subsets with congruent sums modulo M and is divisible by 6. Dependencies: weight formula and total mass, distinctness, exact face classification, boundary divisibility, finite subset/complement bijections and free label-permutation action. Marked words/points, not primitive cycles. The current repair proves no additional count or geometric theorem.

Comparison from failed source to repair plus documentation shows only the two research Markdown files and the two-line proof replacement in Entropy.lean. Root imports unchanged. Local lean/lake absent and git ls-remote failed DNS resolution; no local build, lint, or standalone replay claimed. Do not add new mathematics until actual repair build and root audit logs are checked.

### 16 December 2026 — repaired partition verified; mass support and boundary batch

Actual [job 153757773299](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49892736776/job/153757773299) for [6d156f5df6bf0cbe938a837ad1e06873aa01f8a7](https://github.com/h2ocoder/colored-carry-geometry/commit/6d156f5df6bf0cbe938a837ad1e06873aa01f8a7) **PASSED**. Retrieved raw log: git log -1 matches that exact SHA; 1219 build jobs succeeded, 1739 declarations under ColoredCarry passed the root audit (propext, Classical.choice, Quot.sound). All seven printed theorems in the preceding carry arithmetic table depend only on the allowlisted axioms; the failed 350d86c5 checkpoint remains failed, superseded by the repair. Lint and standalone leanchecker disabled; local lean/lake absent, direct GitHub DNS resolution failed. Comparison from repair to starting head showed only FORMALIZATION.md and STATUS.md changes. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 and root imports unchanged.

New candidate [897134af518a5e728978188f9098c67da31c2858](https://github.com/h2ocoder/colored-carry-geometry/commit/897134af518a5e728978188f9098c67da31c2858), [CI run 49904708140](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49904708140), **VERIFIED** at this exact commit: [actual job 153801180920](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49904708140/job/153801180920), raw log retrieved 16 December 2026, exact checkout confirmed; 1219 successful build jobs and 1766 declarations under ColoredCarry audited within propext, Classical.choice, Quot.sound. All five named theorems printed only allowed axioms. Appended five theorems and one definition to Entropy.lean only; no existing statement, import, or audit policy changed.

| Exact statement | Proof source / dependencies / status |
|---|---|
| For every color c and list w, colorMass c w=0 iff c does not occur in w | V (897134af): ColoredCarry.colorMass_zero_iff; manuscript thm:triangle positivity/face proof; colorMass_nonneg, colorScale_eq and positive suffix scale. Combined with nonnegativity yields positive mass iff occurrence, including the zero color if desired. |
| A+B+G=colorWeightSum(w), where H([])=0 and H(c::w)=(if c=zero then 0 else colorScale(w))+2H(w) | V (897134af): ColoredCarry.colorMass_total; manuscript eq:weights and eq:colored, four-color recursion. Explicit bridge to the indexed binary weights h_i remains P. |
| For distinct colors a,b, equal masses imply both masses zero | V (897134af): ColoredCarry.colorMass_equal_zero; manuscript thm:triangle disjoint-subset argument; odd suffix scales and induction. Equality cannot hold if the head belongs to exactly one color. |
| If D divides A−G and B−G and at least one of A,B,G vanishes, D divides colorWeightSum(w) | V (897134af): ColoredCarry.colorPartition_boundary_dvd; thm:triangle boundary implication, total mass and integer divisibility witnesses. Does not assert a geometric face classification. |
| For every actual integer return x, x₂=0 implies B=G=0; x₁=0 implies A=G=0; x₁=x₂ implies A=B=0 | V (897134af): ColoredCarry.colored_return_axis_mass_zero; thm:triangle axis clause; colored_return_iff, colorCarry_partition and disjoint-mass lemma. All-even origin allowed; s>0 needed for a nondegenerate vertex interpretation. |

Read manuscript lem:cert, thm:triangle, cor:count, cor:projection, thm:lifts and relevant existing Entropy, Parity and Symbolic source; the earlier exact claim mapping remains valid. The new batch deliberately handles only finite arithmetic in the existing proof, not rational candidate uniqueness, indexed-weight bridge, barycentric uniqueness, geometric face classification, exact edge/interior counts, or two-color projection and split-lift wrappers. A scalar axis is a line, not a ray; the zero-mass implication includes both signs of D. No assumption of primitive period or scalar convergence was added. No new discovery work. Check actual CI and root audit before further Lean changes.


### 16 December 2026 — two-color projection in normalized orientation

Confirmed [897134af518a5e728978188f9098c67da31c2858](https://github.com/h2ocoder/colored-carry-geometry/commit/897134af518a5e728978188f9098c67da31c2858) from [actual CI job 153801180920](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49904708140/job/153801180920): 1219 build jobs, 1766 declarations, only the standard allowlist. The prior repair at 6d156f5 also independently rechecked (1739 declarations). The comparison to starting head 130d180533f6ac35cffd51ca1d25a720fa6bd3b2 showed only STATUS and FORMALIZATION changes. Root imports and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 unchanged. Local lean/lake absent and git ls-remote failed DNS; no local check, lint or standalone rechecker.

New [candidate 961579e34f88340eb4e10d64d28c7b51fc89548d](https://github.com/h2ocoder/colored-carry-geometry/commit/961579e34f88340eb4e10d64d28c7b51fc89548d) in Symbolic.lean, [CI run 49906043668](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49906043668) **VERIFIED** at this exact commit. Actual [job 153805986111](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49906043668/job/153805986111) raw log confirms exact checkout, 1,219 successful build jobs, 1,794 declarations audited within propext, Classical.choice, Quot.sound. All seven named declarations print only permitted axioms (scalarColorFollows_endpoint is axiom-free). Lint and standalone Nanoda rechecker skipped. Seven public theorem candidates and a recursive scalar parity predicate; no changes to existing statements or imports. Source: manuscript cor:projection, equations eq:pair and eq:point. Write pi(a,b)=a+b; use T=scalarStep 1. The normalized word excludes omegaSq, as in the proof after rotation.

| Exact statement | Proof dependencies / status |
|---|---|
| For z with colorOf z not omegaSq, T(pi z)=pi(step z), and pi(z) mod 2 equals 0 iff colorOf z is zero (otherwise 1) | V (961579e): ColoredCarry.twoColor_step_projection; three permitted parity branches, integer halving |
| Under the same color restriction, if both coordinates of z are positive, both coordinates of step z are positive | V (961579e): ColoredCarry.twoColor_step_positive; same three branches |
| If coloredFollows w x y and omegaSq is absent from w, then scalarColorFollows w (pi x) (pi y), where the latter recursively specifies the scalar parity bit at every position and the exact endpoint | V (961579e): ColoredCarry.twoColor_follows_projection; twoColor_step_projection and induction |
| scalarColorFollows w a b implies scalarOrbit 1 a w.length=b | V (961579e): ColoredCarry.scalarColorFollows_endpoint; recursive definition and shift identity |
| For an actual two-color segment with omegaSq absent and both initial coordinates positive, every projected scalar state at indices 0≤i≤length w is >1 | V (961579e): ColoredCarry.twoColor_follows_lower; step projection, positivity preservation, scalar shift, induction |
| For an actual integer return x following w with omegaSq absent, scalarColorFollows w (pi x) (pi x), scalarOrbit 1 (pi x) length(w)=pi x, and D*pi x=H | V (961579e): ColoredCarry.twoColor_return_projection; twoColor_follows_projection, scalarColorFollows_endpoint, colorMass_zero_iff, colored_return_iff, colorCarry_partition, colorMass_total. The H/D form needs D≠0, supplied by nonempty word. No sign assumption on D. |
| Under the return hypotheses, if one and omega both occur and D>0, then for each i≤length(w), scalarOrbit 1 (pi x) i>1 | V (961579e): ColoredCarry.twoColor_positive_return_nontrivial; positive masses via colorMass_nonneg and colorMass_zero_iff, closing equations, twoColor_follows_lower. Together with the preceding return this excludes the trivial scalar cycle in this normalized orientation. |

Limitations: third color exclusion is essential to the projection (e.g. z=(1,1) has pi=2 and pi(F(z))=2, but T(2)=1). Both colors occurring is essential to strict positivity of both initial coordinates. The D>0 premise cannot be dropped for the positive nontrivial conclusion (negative returns are allowed). The arbitrary-color-pair rotation wrapper, indexed parity/weight bridge, complete geometric classification and exact edge/interior counts remain paper-only. The scalar convergence problem remains open.

Re-read manuscript thm:periodlock, thm:order, thm:fiberdim, thm:subcritical, thm:growthdistortion and corresponding Period, Rational and ParityCoding modules. Existing inventory correctly identifies the block criterion as verified but the least-period wrapper and reduced-denominator group-order formula as paper-only. In thm:order the existence of a returning multiple implies q divides B^d−A^d and hence gcd(q,A)=1 (since q odd); this is not true of arbitrary rational states. In thm:fiberdim the finite count alone does not establish a Hausdorff lower bound; cylinder measures must be constructed and a mass-distribution argument supplied. The discrete Subcritical hypothesis is not a replacement for the printed analytic condition; its equivalence remains unformalized. No changes to either main or manuscript. Check actual CI before any additional Lean patch.


### 16 December 2026 — rotation equivariance and word transport

Re-read actual job 153805986111 at verified source 961579e34f88340eb4e10d64d28c7b51fc89548d: 1,219 build jobs, 1,794 audited declarations, allowed axioms only. The comparison to starting head 0406c5e915ff9d2041d942c70b14fcd245c5ec31 reports only the two status Markdown files changed. Root imports re-read; manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 re-read, especially cor:projection and lattice-map equivariance. Local lean/lake absent and direct git DNS failed; no local build.

New [candidate 898727b7154fb849f3fd060dd0efd57585663815](https://github.com/h2ocoder/colored-carry-geometry/commit/898727b7154fb849f3fd060dd0efd57585663815), [actual CI job 153812067593](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49907727733/job/153812067593) **VERIFIED** at this exact commit: raw job logs retrieved 16 December 2026, checkout matches 898727b7154fb849f3fd060dd0efd57585663815, 1,219 successful build jobs, 1,822 declarations audited under ColoredCarry, all within propext, Classical.choice, Quot.sound. All seven named declarations printed only allowed axioms. Lint and standalone leanchecker skipped. Seven public theorems and two definitions appended to Symbolic.lean; all prior declarations unchanged. R(a,b)=(-b,a-b) is multiplication by omega in the integer basis, and r cycles one→omega→omegaSq→one while fixing zero.

| Exact statement | Source, dependencies and status |
|---|---|
| For every integer point z, R(R(R(z)))=z | V (898727b): ColoredCarry.carryRotate_point_cube; omega^3=1, coordinate arithmetic |
| If colorOf x=c and step x=y, then colorOf(Rx)=r(c) and step(Rx)=Ry | V (898727b): ColoredCarry.carryRotate_branch; manuscript lattice map equivariance, colored_branch_iff in both directions, four correction-vector cases and linear arithmetic |
| For every x, step(Rx)=R(step x) | V (898727b): ColoredCarry.carryRotate_step; carryRotate_branch with actual color and successor |
| If coloredFollows w x y, then coloredFollows (map r w) (R x) (R y) | V (898727b): ColoredCarry.carryRotate_follows; exact branch transport and list induction |
| For every word w, colorScale(map r w)=colorScale(w) | V (898727b): ColoredCarry.carryRotate_scale; r fixes zero and preserves colorMul, induction |
| For every word w, colorDenom(map r w)=colorDenom(w) | V (898727b): ColoredCarry.carryRotate_denom; scale invariance and length_map |
| For every word w, colorWeightSum(map r w)=colorWeightSum(w) | V (898727b): ColoredCarry.carryRotate_weight; scale invariance, r fixes zero, recursive sum induction |

These are the finite rotation bridge for cor:projection; they do not yet assert the arbitrary-two-color existential normalization or identical original binary itinerary after rotation. Need to prove membership transport, binary word invariance, and combine the normalized return lemma with the three missing-color cases. No primitive-period assertion. No discovery work, no manuscript edit. Check actual job output and repair any failing declaration before further source changes.


### 16 December 2026 — arbitrary two-color projection and original binary itinerary

Confirmed the successful rotation checkpoint above from the actual job logs. Comparison of 898727b7154fb849f3fd060dd0efd57585663815 to starting head 3276aaee91a4264387c0ac684a32140a32bcf79b reports only FORMALIZATION.md and STATUS.md changes. Re-read root imports, the current Entropy and Symbolic modules, status/backlog and manuscript (especially cor:projection, thm:triangle, thm:lifts). Local lean/lake absent, direct git ls-remote failed DNS resolution, so no local build claimed.

New [candidate 3e1e331d7474b7496086e240b30879232a4d7a84](https://github.com/h2ocoder/colored-carry-geometry/commit/3e1e331d7474b7496086e240b30879232a4d7a84) appends four theorems to Symbolic.lean; no prior declaration or manuscript changed. **VERIFIED at this exact source commit.** Actual [job 153820559598](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49910073040/job/153820559598) completed: checkout SHA confirmed in raw log, 1219 build jobs, 1833 declarations audited under ColoredCarry within propext, Classical.choice, Quot.sound. All four named declarations printed only allowed axioms.

| Exact statement | Source, dependencies and status |
|---|---|
| carryRotateColor is injective on all four CarryColor constructors | V (3e1e331): ColoredCarry.carryRotate_color_injective; four-color rotation, finite constructor cases |
| For every c,w, r(c) is in map r w iff c is in w | V (3e1e331): ColoredCarry.carryRotate_mem; previous lemma, List.mem_map |
| For every w and integers a,b, scalarColorFollows (map r w) a b iff scalarColorFollows w a b | V (3e1e331): ColoredCarry.scalarColorFollows_rotate_iff; r fixes zero and permutes nonzero colors, induction over the word |
| If coloredFollows w x x and exactly two of one, omega, omegaSq occur, there exists integer m with scalarColorFollows w m m, scalarOrbit 1 m w.length=m, colorDenom w*m=colorWeightSum w, and if D>0 then for every i≤w.length, scalarOrbit 1 m i>1 | V (3e1e331): ColoredCarry.twoColor_return_projection_any; manuscript cor:projection, twoColor_return_projection, twoColor_positive_return_nontrivial, rotation of words/points, membership and binary predicate transport. One rotation for missing omega, two for missing one, none for missing omegaSq. |

The cleared equality D*m=H determines the rational value H/D when D is nonzero (nonempty word is forced by the two-color hypothesis and colorDenom_ne_zero). The recursive scalarColorFollows predicate is the exact original ordered zero/nonzero itinerary, not just matching the odd count. The theorem asserts a returning block, not equality of primitive periods; the trivial 1,2 cycle is excluded when D>0. This is an integer-point corollary, not an assertion for rational two-color cycles. Indexed scalar weights versus recursive H, rational/2-adic realization and geometry, explicit periodic-block extension, and finite split-lift residue enumeration still need their own audit and proofs. No discovery or new conjecture attack. Actual CI verified; see next entry.

### 16 December 2026 — finite triangle nondegeneracy and integral uniqueness

Re-read actual [job 153820559598](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49910073040/job/153820559598) at 3e1e331d7474b7496086e240b30879232a4d7a84: 1219 build jobs, 1833 audited declarations (+11 including generated declarations), all allowed axioms. Compared verified source to starting head e58e77d1af81bb4226dd93a45e155fff65493c0f: only STATUS and FORMALIZATION changed. Read root imports, Entropy, Symbolic, Parity, Rational, ResonantClosure, status/backlog and manuscript thm:triangle and cor:projection, unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Local lean/lake absent and direct GitHub DNS failed; no local build or standalone replay claimed.

New [candidate f5354408e41f4900aa9b99d6de8afeaab9cee805](https://github.com/h2ocoder/colored-carry-geometry/commit/f5354408e41f4900aa9b99d6de8afeaab9cee805) appends three elementary theorems to Entropy.lean. [CI run 49916677899](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49916677899) in_progress at first query. **VERIFIED** at f5354408e41f4900aa9b99d6de8afeaab9cee805: [actual job 153844125585](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49916677899/job/153844125585) confirms the exact checkout, 1219 build jobs and 1839 declarations audited under ColoredCarry, all within propext, Classical.choice, Quot.sound. All three named theorems printed only allowed axioms. Lint skipped; standalone replay not performed.

| Exact statement | Source, dependencies and status |
|---|---|
| For every w, colorOddCount w>0 implies colorWeightSum w>0 | V (f535440): ColoredCarry.colorWeightSum_pos; manuscript eq:weights and thm:triangle nondegenerate total mass, colorMass_nonneg, colorMass_total, positive suffix scale, induction. No positivity for all-even words. |
| For every nonempty w, coloredFollows w x x and coloredFollows w y y imply x=y | V (f535440): ColoredCarry.colored_return_unique; thm:triangle, colored_return_iff and colorDenom_ne_zero, integer cancellation. Empty word returns every point; not a rational existence proof. |
| If w,v have equal length and scale and both return the same integer point x, then w=v | V (f535440): ColoredCarry.colored_return_word_unique; thm:triangle, equality of denominators, colored_return_iff, colorCarry_inj. This is the integral specialization, not yet rational candidate injectivity. |

Remaining triangle gaps: explicit indexed weights, rational quotient candidate uniqueness/distinctness, geometric barycentric and face identification, exact edge/interior counts. The two-color integer projection is verified in the recursive word formulation, with indexed H/D identification and infinite periodic block wrapper separate. No manuscript edits, no discovery. Check actual new build and audit before further Lean edits.


### 16 December 2026 — rational affine candidate uniqueness

Actual CI job [153844125585](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49916677899/job/153844125585) checked for f5354408e41f4900aa9b99d6de8afeaab9cee805: 1219 successful build jobs and 1839 audited declarations (+6, not six separate research theorems); all three names allowed. Comparison to starting head 6dea85584a3dc7f5beae26570bff7516fee69a42 shows only inventory/status changes. Root imports, Entropy, Rational, Symbolic, status/backlog and manuscript thm:triangle reviewed; manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 unchanged. Local lean/lake absent; actual git ls-remote failed DNS. No local compilation.

New [candidate 16830e9b55c25bc06f8aae8526a783a70895e64a](https://github.com/h2ocoder/colored-carry-geometry/commit/16830e9b55c25bc06f8aae8526a783a70895e64a) in root-imported Rational.lean. **VERIFIED** at this exact SHA. Retrieved actual [CI run 49928334287, job 153884948181](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49928334287/job/153884948181): exact checkout, 1219 successful build jobs and 1851 declarations audited under ColoredCarry, all within propext, Classical.choice, Quot.sound. All three names printed only those axioms.

| Exact statement | Source, dependencies and status |
|---|---|
| Define q(w) in ℚ² by (C₁/D,C₂/D); for w nonempty, D q₁=C₁ and D q₂=C₂ | V (16830e9): ColoredCarry.coloredRationalCandidate_closes; thm:triangle eq:point, colorDenom_ne_zero, integer-to-rational cast and field cancellation. D can have either sign. |
| For nonempty w and x in ℚ², x=q(w) iff D x₁=C₁ and D x₂=C₂ | V (16830e9): ColoredCarry.coloredRationalCandidate_iff; previous lemma, cancellation by nonzero D. Equations are exactly the affine closing equations; this is not a separately constructed rational dynamical system. |
| If w nonempty, length(w)=length(v), scale(w)=scale(v), q(w)=q(v), then w=v | V (16830e9): ColoredCarry.coloredRationalCandidate_inj; equal denominator, preceding closing theorem, injectivity of integer casts, colorCarry_inj. A fixed nonempty binary itinerary supplies equal length and scale; indexed weight and explicit binary projection wrappers remain outstanding. |

Empty word excluded: D=0, C=0, so every rational coordinate pair solves the closing equations; division by zero in Lean does not recover this uniqueness. No assumptions of positivity of D, lattice integrality or convergence added. Rational coordinate representation does not yet establish the real convex hull or face classification. Next dependency: explicit indexed weights and barycentric formula with H>0, then exact geometric and counting clauses. Critical dimension and complementary product unchanged. Discovery paused; no main/manuscript changes.


### 16 December 2026 — rational barycentric coordinates

Prior rational candidate checkpoint 16830e9b55c25bc06f8aae8526a783a70895e64a: actual checkout and build/axiom log checked (1219 jobs, 1851 declarations, +12 declarations rather than 12 research theorems). Comparison to starting head 7ea8a749cfd61be4fc68a96f64852cef3ef3f33f shows only STATUS and FORMALIZATION Markdown changes. Manuscript thm:triangle, root imports, Entropy and Rational sources re-read; manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 unchanged. Local lean/lake absent and git ls-remote failed DNS in this run; no local compilation.

New [candidate c81d047170383a0dc5e11462f055686e34feea7f](https://github.com/h2ocoder/colored-carry-geometry/commit/c81d047170383a0dc5e11462f055686e34feea7f) in root-imported Rational.lean; [actual CI](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49937826186/job/153917805128) **VERIFIED** at this exact source commit: actual checkout and logs retrieved; 1,219 build jobs and 1,864 declarations audited under ColoredCarry within propext, Classical.choice, Quot.sound. All four named declarations print only these axioms. Lint and independent rechecker skipped.

Let H=colorWeightSum w, D=colorDenom w, A/B/G the three recursive masses, and define lambda(c)=colorMass c w / H in ℚ. All four statements below assume s=colorOddCount w>0, exactly as manuscript thm:triangle, with H>0 and D≠0; no D>0 restriction.

| Exact claim | Source, dependencies and status |
|---|---|
| For each c, 0≤lambda(c) | V (c81d047): ColoredCarry.colorBarycentric_nonneg; thm:triangle proof, colorMass_nonneg, colorWeightSum_pos, div_nonneg. |
| For each c, lambda(c)=0 iff c does not occur in w | V (c81d047): ColoredCarry.colorBarycentric_zero_iff; colorMass_zero_iff, H>0 and rational cancellation. In particular this applies to each of the three nonzero colors. |
| lambda(one)+lambda(omega)+lambda(omegaSq)=1 | V (c81d047): ColoredCarry.colorBarycentric_total; colorMass_total, H>0, division distributivity. |
| q(w)=((lambda(one)−lambda(omegaSq))H/D,(lambda(omega)−lambda(omegaSq))H/D) | V (c81d047): ColoredCarry.coloredRationalCandidate_barycentric; colorCarry_partition, colorDenom_ne_zero, positive H, field algebra. Exact coordinate convex combination of (H/D,0),(0,H/D),(−H/D,−H/D). |

Scope: excludes s=0 because H=0 and the triangle degenerates, even for nonempty all-even words. The affine coefficients are not restricted by the sign of D. Remaining P: identify recursive masses with indexed weights h_i, explicit affine independence and real convex hull/relative interior/vertex equivalences, exact enumeration (including free S3 action), full p-adic and analytic bridges. These verified declarations are algebraic components of the face theorem, not its full topological formalization. No manuscript or main edits; discovery paused.

### 16 December 2026 — uniqueness and strict support of rational affine coordinates

Re-read actual [job 153917805128](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49937826186/job/153917805128) at c81d047170383a0dc5e11462f055686e34feea7f: exact checkout, 1,219 successful build jobs, 1,864 audited declarations (+13, not 13 separate research claims); all four barycentric names passed within the standard allowlist. The compare to starting head 2dd2cdb0f7a53fbec9d15b4c73f5d4fe9c856213 lists only FORMALIZATION.md and STATUS.md changes. Manuscript thm:triangle and cor:count, root imports, Rational, Entropy, Symbolic and ParityCoding sources re-read, as well as the backlog/status. Manuscript blob remains 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Local lean/lake absent; direct git ls-remote failed DNS.

New [candidate f3444f348fba9e6bfe2304df4627712d6410b9e9](https://github.com/h2ocoder/colored-carry-geometry/commit/f3444f348fba9e6bfe2304df4627712d6410b9e9) in Rational.lean with a Linarith import. [Actual job 153950791195](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49947506044/job/153950791195) in_progress at check; raw log download returned 404 BlobNotFound while running. Neither theorem was verified at that earlier check. **VERIFIED** at f3444f348fba9e6bfe2304df4627712d6410b9e9: raw job 153950791195 retrieved 16 December (UTC 17 December 01:08), exact checkout, 1,219 successful build jobs and 1,866 audited declarations (+2); both printed names use only propext, Classical.choice, Quot.sound. Standalone leanchecker and lint were skipped; ordinary build emitted linter warnings. Let H=colorWeightSum w, D=colorDenom w, s=colorOddCount w>0, R=H/D in Q, q=coloredRationalCandidate w, and lambda(c)=colorBarycentric c w.

| Exact statement | Source, dependencies, status |
|---|---|
| For each color c, lambda(c)>0 iff c occurs in w | V (f3444f3): ColoredCarry.colorBarycentric_pos_iff; thm:triangle face proof, colorBarycentric_zero_iff, colorBarycentric_nonneg, order trichotomy. Face interpretation only for the three nonzero colors. |
| For arbitrary rational a,b,g with a+b+g=1 and q=((a-g)R,(b-g)R), necessarily (a,b,g)=(lambda(one),lambda(omega),lambda(omegaSq)) | V (f3444f3): ColoredCarry.coloredRationalCandidate_barycentric_unique; thm:triangle, colorWeightSum_pos, colorDenom_ne_zero, coloredRationalCandidate_barycentric, colorBarycentric_total, nonzero scale cancellation and linear arithmetic. No positivity hypothesis on proposed coefficients, no D>0 restriction. |

These formalize the algebraic uniqueness and support step of the existing face classification, not yet real convex hull, relative interior or vertex equivalences. For s=0, H=0, so the three vertices coincide and affine coordinates are not unique. Explicit indexed weights, real convex/face bridges, exact enumeration and analytic/p-adic consequences remain P or E as appropriate. No new discovery, no manuscript or main edit. Actual candidate CI checked and passed before further Lean edits.

### 16 December 2026 — indexed weights for the carry triangle

Read the actual successful [job 153950791195](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49947506044/job/153950791195) at f3444f348fba9e6bfe2304df4627712d6410b9e9 before editing; comparison to starting head b3e4a6afe9f966a10df467d58674e04a55825c35 reports only STATUS and FORMALIZATION changes. Re-read manuscript eq:weights, thm:triangle, cor:count, root imports, Rational, Entropy, Symbolic, Parity, ParityCoding, workflow and audit sources, backlog and status. Local lean/lake absent; direct git ls-remote failed DNS. The full manuscript and research corpus are not independently re-audited in this pass.

New [source candidate 9591b1016240c2fed8aa78149a597633237e73ec](https://github.com/h2ocoder/colored-carry-geometry/commit/9591b1016240c2fed8aa78149a597633237e73ec) adds a list of positional weighted terms to Entropy.lean. [CI job 153983017048](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49957131269/job/153983017048) completed successfully. Actual raw logs retrieved 16 December 2026 (17 December UTC): checkout exactly 9591b1016240c2fed8aa78149a597633237e73ec; 1219 successful build jobs; 1877 declarations audited under ColoredCarry within propext, Classical.choice, Quot.sound. All three named statements below print only allowed axioms. Lint and independent replay skipped. Let L(c,j,w)=colorIndexedTerms c j w, c a color, j a natural offset, w a finite colored word, and i a zero-based position.

| Exact statement | Source, dependencies, status |
|---|---|
| sum L(c,j,w)=2^j colorMass c w | V (9591b10): ColoredCarry.colorIndexedTerms_sum; manuscript eq:weights, recursive colorMass and colorScale, list sum induction, pow_succ, ring arithmetic. |
| L(c,j,w)[i]? = w[i]?.map(d ↦ if d=c then 2^(j+i) 3^colorOddCount(w.drop(i+1)) else 0) | V (9591b10): ColoredCarry.colorIndexedTerms_get; eq:weights, colorScale_eq, list induction and index/drop arithmetic. Out of range gives none. At each odd position j_i the suffix odd count is s-1-i in the manuscript's odd-position numbering. |
| sum L(c,0,w)=colorMass c w | V (9591b10): ColoredCarry.colorMass_indexed; preceding sum identity at offset zero. |

These statements cover all finite words, including the empty word, and all colors; for manuscript partition sums use the three nonzero colors, not the zero symbol. They link the recursive masses to the explicit weights at each word position. The separate conversion from suffix odd count to ordinal among nonzero positions, finite subset enumeration, geometric convex hull and relative interior, and analytic/p-adic bridges are not counted as verified by this batch. Critical dimension and complementary product manuscript statements unchanged. Check actual candidate CI before further Lean edits; repair any failure first.


### 16 December 2026 — odd-position ordinal conversion

Verified source checkpoint [9591b1016240c2fed8aa78149a597633237e73ec](https://github.com/h2ocoder/colored-carry-geometry/commit/9591b1016240c2fed8aa78149a597633237e73ec), [actual job 153983017048](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49957131269/job/153983017048): 1219 build jobs, 1877 audited declarations within the existing allowlist, all three indexed-weight declarations passed. Comparison to starting head 0e3164f5a416e1c84239d17a10a9d8ab11d4e329 shows only two documentation files changed. This declaration count includes generated declarations and is not a research theorem count.

New [candidate dc78528c47d2c2280fd1fc349490ec14afde8294](https://github.com/h2ocoder/colored-carry-geometry/commit/dc78528c47d2c2280fd1fc349490ec14afde8294) adds two theorems in Entropy.lean. [Actual CI job 154011604587](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49965738517/job/154011604587) is in progress. Raw log fetch during execution failed: NOT_FOUND: Error code: NOT_FOUND; Error: GitHub API error 404: ﻿<?xml version="1.0" encoding="utf-8"?><Error><Code>BlobNotFound</Code><Message>The specified blob does not exist.
RequestId:f39625f4-001e-00e2-0fd4-8d3f2b000000
Time:2026-12-17T03:13:53.2115052Z</Message></Error> Check exact commit's push workflow before another Lean edit. No new verification claimed.

| Exact statement | Source, dependencies, status |
|---|---|
| If w[i]? = some d and d ≠ zero, then colorOddCount(w) = colorOddCount(w.take i) + 1 + colorOddCount(w.drop(i+1)) | C: ColoredCarry.colorOddCount_at_nonzero; manuscript eq:weights, induction on word and position, recursive odd count, natural arithmetic. |
| If w[i]? = some c and c ≠ zero, then L(c,j,w)[i]? = some(2^(j+i) * 3^(colorOddCount(w)-1-colorOddCount(w.take i))) | C: ColoredCarry.colorIndexedTerms_get_ordinal; preceding identity, colorIndexedTerms_get, natural arithmetic. At j=0 this is the manuscript h_r with r the number of preceding nonzero symbols. |

The nonzero-occurrence hypothesis is essential for the extra unit in the count decomposition; e.g. w=[zero] has total odd count zero, not one. Out-of-range positions do not satisfy the occurrence premise. No condition on the closing denominator is introduced. This is the ordinal exponent identity, not a proof of the full subset-count bijection. Real convex face equivalences, finite subset enumeration, residue coding, and analytic/p-adic bridges remain outstanding. Re-read the relevant manuscript section, root imports and relevant modules; full corpus re-audit incomplete. Local lean/lake absent; direct git DNS failed. Main and manuscript unchanged; no discovery work.


### 16 December 2026 — verified ordinal weights; per-word boundary count criteria

Re-read [actual job 154011604587](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49965738517/job/154011604587) for exact source checkout `dc78528c47d2c2280fd1fc349490ec14afde8294`: completed successfully, 1,219 build jobs, 1,882 declarations audited under ColoredCarry, all within propext, Classical.choice, Quot.sound. Both named ordinal theorems printed only these axioms. Lint, tests and standalone nanoda replay skipped. Comparison to starting head ea5e7570e67fb15ba287370569e72c0b63d7f425 shows only FORMALIZATION and STATUS changes, no Lean/workflow/manuscript changes. Declaration count includes auxiliary/generated declarations, not the number of research claims. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9, cor:count and thm:lifts reread, root imports and relevant modules reviewed. Local lean/lake unavailable; direct git failed DNS. Full corpus audit incomplete.

| Exact statement | Source, dependencies, status |
|---|---|
| w[i]? = some d, d nonzero imply s = oddCount(w.take i) + 1 + oddCount(w.drop(i+1)) | V (dc78528): ColoredCarry.colorOddCount_at_nonzero; eq:weights; list induction, Nat arithmetic. |
| w[i]? = some c, c nonzero imply L(c,j,w)[i]? = some(2^(j+i) 3^(s-1-oddCount(w.take i))) | V (dc78528): ColoredCarry.colorIndexedTerms_get_ordinal; previous identity and colorIndexedTerms_get. |
| For any word w with G=0, an integral return following w exists iff D divides A and D divides H | C: ColoredCarry.colored_edge_return_iff; cor:count; colored_partition_return_iff, colorMass_total, explicit divisibility witnesses. Includes endpoints; actual open edge needs A,B>0. |
| If at least two of A,B,G are zero, an integral return following w exists iff D divides H | C: ColoredCarry.colored_vertex_return_iff; cor:count; colored_partition_return_iff, colorMass_total, signed divisibility. Positive odd count required for three distinct vertices, not for this per-word equivalence. |

New [candidate b59e27a4a8b452698aba9c7968faff4185312e4d](https://github.com/h2ocoder/colored-carry-geometry/commit/b59e27a4a8b452698aba9c7968faff4185312e4d), [CI run 49973884466](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49973884466) (in_progress); [job 154038496246](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49973884466/job/154038496246) running, raw logs returned 404 BlobNotFound mid-run. No verification claimed for either new declaration. No hypotheses in the manuscript or earlier statements weakened. The per-word edge lemma is for G=0; other edges via color permutations, finite subset/word bijections and exact cardinality 3(Z_w-2), free six-label action on interior partitions, real convex geometry, p-adic coding and analytic bridges remain outstanding. For s=0, H=0, all vertices coincide, so the count three cannot be claimed; manuscript's s>0 context essential. Next run must retrieve actual build and audit for the new exact commit before further Lean edits. Main, manuscript, critical dimension and complementary product unchanged; discovery paused.


### 16 December 2026 — verified edge/vertex criteria; all-boundary and support separation candidates

Actual [job 154038496246](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49973884466/job/154038496246) retrieved in full: checkout b59e27a4a8b452698aba9c7968faff4185312e4d, 1,219 successful build jobs, 1,889 declarations under ColoredCarry audited within propext, Classical.choice, Quot.sound. Both named declarations printed only allowed axioms. Lint, tests and standalone nanoda replay skipped. Comparison from the verified source to starting head 12c2bcab9ca30041245d00f08937d6154bf1c6c6 shows only FORMALIZATION and STATUS changed. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 remains unchanged. Reread cor:count, thm:triangle proof, root imports, Entropy, Symbolic, Rational, Parity and relevant inventory/backlog sections; not an independent audit of all modules or the entire manuscript.

| Exact statement | Source, dependencies, status |
|---|---|
| For any word with G=0, integral return exists iff D divides A and H | V (b59e27a): ColoredCarry.colored_edge_return_iff; cor:count, colored_partition_return_iff, colorMass_total. |
| If at least two masses vanish, integral return exists iff D divides H | V (b59e27a): ColoredCarry.colored_vertex_return_iff; same source/dependencies. |
| If any of A,B,G vanishes, an integral return following w exists iff D divides A, B and G individually | V (cb8096a): ColoredCarry.colored_boundary_return_all_dvd_iff; thm:triangle and cor:count, colored_partition_return_iff, explicit signed divisibility witnesses and dvd_sub. Covers all three edges and endpoints, even the degenerate all-even case. Missing-color premise needed: manuscript word 11101010 with masses (129,90,64), D=13, has integral return but none of the masses is divisible by 13. |
| For distinct colors a,b and a occurring in w, mass(a,w) differs from mass(b,w) | V (cb8096a): ColoredCarry.colorMass_ne_of_mem; thm:triangle disjoint subset sums, colorMass_equal_zero and colorMass_zero_iff. Applies in particular to any pair in a three-color assignment; if both colors are absent their masses coincide at zero. |

New [candidate cb8096a5c2b36e279ad0137024d0668fd2d8d80d](https://github.com/h2ocoder/colored-carry-geometry/commit/cb8096a5c2b36e279ad0137024d0668fd2d8d80d). [CI run 49981812359](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49981812359) status in_progress, conclusion pending. [Job 154064416762](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49981812359/job/154064416762). No verification claimed for new declarations. The mass inequality is not the free-action/cardinality proof. Remaining: finite subset/word bijections, exact edge and interior enumeration, permutation transport for all six label permutations, real convex faces, p-adic coding, analytic bridges and full corpus audit. No new discovery or manuscript changes.


### 17 December 2026 — boundary verification and permutation transport

Exact source checkpoint [cb8096a5c2b36e279ad0137024d0668fd2d8d80d](https://github.com/h2ocoder/colored-carry-geometry/commit/cb8096a5c2b36e279ad0137024d0668fd2d8d80d) passed [actual job 154064416762](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49981812359/job/154064416762). The raw log confirms checkout of the exact SHA, 1,219 successful build jobs, 1,893 declarations under ColoredCarry within propext, Classical.choice, Quot.sound, and successful axiom-audit. Both colored_boundary_return_all_dvd_iff and colorMass_ne_of_mem explicitly print only permitted axioms. The declaration count is not a count of independent theorems. The four intervening commits to da0c8f877de0d90d0a1a475141927416b153d202 changed only research/FORMALIZATION.md and research/STATUS.md. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 is unchanged; re-read cor:count and its proof. Root imports unchanged. The full source rescan was not completed in this pass; prior audited source baseline and actual build remain the evidence. Local lean/lake unavailable and direct GitHub DNS failed. No independent local kernel replay, lint or standalone tests claimed.

New candidate [7ee1286a65fec2f37e3335d897dae7b74ed4da4d](https://github.com/h2ocoder/colored-carry-geometry/commit/7ee1286a65fec2f37e3335d897dae7b74ed4da4d), [actual job 154091645481](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49990171891/job/154091645481) in progress when checked. The four declarations below are C (candidate), not verified. They transport masses under any permutation fixing zero, a prerequisite for the six-label free-action counting argument.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For e : CarryColor ≃ CarryColor, e(zero)=zero, every finite word w: colorOddCount(map e w)=colorOddCount(w) | cor:count, zero preservation and injectivity; list induction | C: ColoredCarry.colorOddCount_map_equiv |
| Under the same premises colorScale(map e w)=colorScale(w) | cor:count, colorScale_eq and previous candidate | C: ColoredCarry.colorScale_map_equiv |
| Under the same premises colorDenom(map e w)=colorDenom(w) | cor:count, length_map and previous candidate | C: ColoredCarry.colorDenom_map_equiv |
| Under the same premises for every color c (including zero), colorMass(e(c),map e w)=colorMass(c,w) | cor:count, recursive colorMass, scale transport, equivalence injectivity and list induction | C: ColoredCarry.colorMass_map_equiv |

Zero preservation is essential: a one-letter word [zero] has scale 1 and its relabeling to [one] has scale 3. The empty word is included in the transport statements. The existing cor:count assumes s>0 from thm:triangle; at s=0 all vertices coincide and the three-vertex count is not applicable. Still paper-only: congruence invariance under all permutations, full free action and orbit-cardinality divisibility by six, subset/word bijections and exact vertex/edge counts, and group-ring coefficient counts. Real convex geometry, p-adic coding, analytic dependencies and full corpus audit remain incomplete. Main and manuscript untouched; discovery remains paused.


**17 December CI repair (supersedes the pending state above).** Actual [failed job 154091645481](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49990171891/job/154091645481) for `7ee1286a65fec2f37e3335d897dae7b74ed4da4d` was retrieved: lake build failed at Entropy.lean:1080:36, where bare Equiv.injective did not elaborate as the fixed-argument equality implication. The failed build printed sorryAx for colorMass_map_equiv as a compiler error-recovery artifact; the source contained no explicit sorry/admit, and the separate axiom audit was skipped, not passed. The other three names printed permitted axioms but the batch is not verified. Last passing exact checkpoint remains `cb8096a5c2b36e279ad0137024d0668fd2d8d80d` (raw logs re-read: 1219 build jobs, 1893 audited declarations, all within allowlist). Repair candidate [80a3ed604da4231dce6b127fe60492e39383e6ab](https://github.com/h2ocoder/colored-carry-geometry/commit/80a3ed604da4231dce6b127fe60492e39383e6ab) replaces the equality iff proof with explicit constructor/intro and applications of e.injective and congrArg e. All four statements, dependencies, and zero-fixing hypothesis are unchanged. No new theorem added. [Repair job 154117726400](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49998161906/job/154117726400) in progress, raw log returned 404 BlobNotFound when checked. All four remain C until exact-commit successful build and audit are retrieved. Compared against prior successful checkpoint: only Entropy.lean and the two inventory/status files changed. Root imports read again; manuscript cor:count re-read, blob unchanged (6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Backlog read; full corpus and module rescan incomplete; local lean/lake unavailable, direct GitHub DNS resolution unavailable. Independent replay/lint not verified. Next run must check repair CI before any additional mathematics. No changes to main or manuscript, discovery paused.

### 17 December — permutation repair verified; pairwise congruence and stabilizer candidates

Actual [repair job 154117726400](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49998161906/job/154117726400) completed successfully; raw logs retrieved, exact checkout `80a3ed604da4231dce6b127fe60492e39383e6ab`, 1,219 build jobs, 1,897 declarations under ColoredCarry audited within [propext, Classical.choice, Quot.sound]. All four permutation transport declarations in the preceding table are now V at 80a3ed6; each prints only propext and Quot.sound. Tests, lint and independent nanoda replay skipped. Compared repair to starting HEAD: only FORMALIZATION.md and STATUS.md differed. All 48 root-imported modules were fetched and lexically scanned in this run; three hits were explanatory comments in CompanionBound, ParityCoding and TotientBound, no explicit sorry/admit or axiom/constant declarations detected. This is not a substitute for the actual kernel build and transitive axiom audit. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 and cor:count re-read; Backlog and root imports read. No full proof-level corpus audit claimed.

New source [candidate 0256919ded417db5959da8a9508c16741318563b](https://github.com/h2ocoder/colored-carry-geometry/commit/0256919ded417db5959da8a9508c16741318563b) adds three declarations in Entropy.lean. Initial push-run lookup empty; subsequent [actual job 154147993898](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50007341261/job/154147993898) is in progress (raw logs returned 404 BlobNotFound). **C, not verified**. Check exact source commit's actual build and axiom audit before further Lean edits.

| Exact statement | Source / dependencies | Status / declaration |
|---|---|---|
| For any finite w, existence of x:Point with coloredFollows w x x iff for every a,b:CarryColor distinct from zero individually, D(w) divides M_a(w)-M_b(w) | cor:count, eq:congruence; colored_partition_return_iff, pairwise subtraction of divisibilities, cases on four labels | V (0256919): ColoredCarry.colored_partition_return_pairwise_iff |
| For every equivalence e of CarryColor fixing zero and finite word w, existence of an integral return for map e w iff existence for w | cor:count; preceding pairwise criterion, colorDenom_map_equiv, colorMass_map_equiv, injectivity/surjectivity | V (0256919): ColoredCarry.colored_partition_return_map_equiv |
| For every zero-fixing equivalence e, finite word w with map e w=w, and c∈w, e(c)=c | cor:count; colorMass_map_equiv, colorMass_ne_of_mem | V (0256919): ColoredCarry.colorMap_stabilizer_fixes_mem |

The last statement implies trivial stabilizers when all three nonzero labels occur, with zero fixed by hypothesis. Without full support an unused pair of labels can be swapped: w=[one] is fixed by swapping omega and omegaSq. The pairwise criterion excludes the zero letter, whose mass is not part of eq:congruence; the empty word is allowed by these arithmetic statements, not by the nondegenerate triangle theorem. These candidates do not count six permutations, construct the orbit partition, prove cardinal divisibility, or establish the subset/word bijection and exact edge count. The real convex geometry and analytic/p-adic bridges remain paper-only or partially mapped; full corpus audit remains incomplete. No discovery, main or manuscript changes.


### 17 December — pairwise congruence and stabilizer verified; full-support orbit candidates

Actual [job 154147993898](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50007341261/job/154147993898) checked: exact checkout `0256919ded417db5959da8a9508c16741318563b`, 1,219 successful build jobs, 1,900 declarations under ColoredCarry within [propext, Classical.choice, Quot.sound]. The three preceding declarations each print exactly those permitted axioms; tests, lint and independent nanoda replay skipped. Compared source checkpoint to starting head c0ca9949995363297f777b163634fd5a99ac7831: only FORMALIZATION.md and STATUS.md changed. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 unchanged; re-read cor:count. Root imports, Backlog and Entropy.lean read. Full imported-module rescan attempted but connector call limit interrupted it; previous complete scan remains the prior checkpoint, not a new complete scan. Local lean/lake absent; direct GitHub DNS failed.

New [source candidate 4dd12ee](https://github.com/h2ocoder/colored-carry-geometry/commit/4dd12ee7ce734c063591d7842bf2ac2c0409942c) adds the following two declarations. **C, not verified.** [Exact job 154178713554](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50016455279/job/154178713554) in_progress/pending. Raw logs unavailable: NOT_FOUND: Error code: NOT_FOUND; Error: GitHub API error 404: ﻿<?xml version="1.0" encoding="utf-8"?><Error><Code>BlobNotFound</Code><Message>The specified blob does not exist.
RequestId:7e96552a-301e-002b-3405-8e672d000000
Time:2026-12-17T09:04:48.

| Exact statement | Source / dependencies | Status / declaration |
|---|---|---|
| For each zero-fixing equivalence e and finite w containing every nonzero CarryColor, every nonzero color occurs in map e w | cor:count, free label action; surjectivity, e(0)=0, List.mem_map | C: ColoredCarry.colorMap_full_support |
| For finite w containing every nonzero color, zero-fixing equivalences e,f, if map e w = map f w then e=f | cor:count; structural induction on list map equality, Equiv.ext, zero fixed by both | C: ColoredCarry.colorMap_injective_of_support |

These are the support and orbit injection prerequisites only. With w=[one], swapping omega and omegaSq fixes w; full support is sufficient, and not claimed necessary. The previous congruence invariance ensures integral return membership is preserved. Still needed: preservation of a fixed binary itinerary (not just length and count), the six-element permutation set, actual finite orbit partition and cardinal divisibility, subset/word bijections, edge count, real convex geometry and analytic/p-adic bridges. Full proof-level corpus audit incomplete. No manuscript, main, or discovery changes.


### 17 December — orbit injection verified; exact local orbit size candidate

Actual [job 154178713554](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50016455279/job/154178713554) checked: checkout 4dd12ee7ce734c063591d7842bf2ac2c0409942c, 1,219 successful build jobs, 1,902 declarations under ColoredCarry within [propext, Classical.choice, Quot.sound]. Both `ColoredCarry.colorMap_full_support` and `ColoredCarry.colorMap_injective_of_support` print only propext and Quot.sound; **V at 4dd12ee7ce734c063591d7842bf2ac2c0409942c**. Tests/lint/nanoda skipped. Comparison from that commit to the starting research head showed only FORMALIZATION.md and STATUS.md changed. Re-read STATUS, Backlog, inventory, root imports, Entropy and Symbolic, manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Full module rescan and corpus proof audit not completed this run. Local Lean/lake absent; direct GitHub DNS failed.

New [source candidate 28fe4c5](https://github.com/h2ocoder/colored-carry-geometry/commit/28fe4c5815eae276f320d9b3ce6799f491558bf3) adds the binary mask and the finite set of zero-fixing permutations, with the following four statements. **C, not verified.** [Exact job 154217122697](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50027707203/job/154217122697) in progress; raw logs returned 404 BlobNotFound. New import Mathlib.Data.Fintype.Perm (public API documentation checked; pinned version still needs CI).

| Exact statement | Source / dependencies | Status / declaration |
|---|---|---|
| For e fixing zero and every finite w, map (c ↦ decide(c ≠ zero)) (map e w) equals map (c ↦ decide(c ≠ zero)) w | cor:count fixed itinerary; list induction, injectivity, zero fixation | C: ColoredCarry.colorBinaryMask_map_equiv |
| e belongs to colorPerms = permsOfFinset {one, omega, omegaSq} iff e(zero)=zero | cor:count six label permutations; mathlib mem_perms_of_finset_iff, cases on CarryColor | C: ColoredCarry.mem_colorPerms_iff |
| colorPerms.card = 6 | cor:count; mathlib card_perms_of_finset, finite 3! computation | C: ColoredCarry.colorPerms_card |
| For w containing every nonzero color, (colorPerms.image (e ↦ map e w)).card = 6 | cor:count; colorMap_injective_of_support, mem_colorPerms_iff, Finset.card_image_iff, colorPerms_card | C: ColoredCarry.colorMap_orbit_card |

The binary mask is positionwise, not a mere count (e.g. [one,zero] and [zero,one] have equal length and odd count but different masks). The orbit cardinality is for one word, not for all integral interior words. Full support suffices; an all-zero word has orbit size one, and a one-color word has size three. To finish cor:count, construct the finite fixed-mask/full-support/integral-return set, show it is partitioned by these six-element orbits, transfer to distinct integral candidates, and prove the exact edge subset formula. Real convex geometry and analytic/p-adic bridges remain unverified or partial. Main and manuscript untouched; discovery paused.


### 17 December — local orbit build failed; proof/elaboration repair pending

Actual [job 154217122697](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50027707203/job/154217122697) for `28fe4c5815eae276f320d9b3ce6799f491558bf3` failed during lake build. Entropy.lean:1226 did not simplify the negated zero comparison under decide; lines 1258–1259 inferred a function type instead of Equiv.Perm for the Finset.image argument, leaving the orbit declaration unavailable at line 1270. The compiler's recovery printed sorryAx for colorBinaryMask_map_equiv (not a source admission). The independent root axiom audit was skipped. The other two permutation declarations printed only allowed axioms but are not promoted because the whole build failed.

[Repair source 1a76b53](https://github.com/h2ocoder/colored-carry-geometry/commit/1a76b53b4ebebd39deb4c079d17ff992fe52ba76) uses an explicit change to a cons equality, rewrites the tail by induction, and splits on c=zero using the established equivalence; explicitly annotates the permutation binder in both Finset.image expressions. No mathematical statement or hypothesis changes. All four rows immediately above remain C (candidate). [Exact repair job 154254455183](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50038563352/job/154254455183) in progress; raw log retrieval returned 404 BlobNotFound. No new verified count. Last successful exact commit 4dd12ee7ce734c063591d7842bf2ac2c0409942c, [actual job 154178713554](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50016455279/job/154178713554) re-read: 1219 build jobs, 1902 declarations within propext, Classical.choice, Quot.sound. Independent replay/lint/tests not established.

Re-read root imports (48), Entropy, fetched Symbolic, STATUS/Backlog/inventory and manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Full source rescan and corpus audit not completed; local Lean/lake absent and GitHub DNS did not resolve. No new theorem work until repair passes. Remaining exact global orbit partition, edge subset count, real geometry and analytic bridges as above. Main, manuscript and discovery untouched.

### 17 December — second binary-mask CI repair, exact audit pending

[Actual repair job 154254455183](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50038563352/job/154254455183) for `1a76b53b4ebebd39deb4c079d17ff992fe52ba76` failed at Entropy.lean:1230:4. In the positive case c=zero, simp [hc, hec] rewrote c before using hec and left precisely e CarryColor.zero = CarryColor.zero, already the hypothesis he. Compiler recovery printed sorryAx for colorBinaryMask_map_equiv, not an explicit admission. The three other candidate declarations (mem_colorPerms_iff, colorPerms_card, colorMap_orbit_card) printed only allowed axioms, but build failed and root axiom audit was skipped; all four remain candidates.

[Proof-only repair 2875565](https://github.com/h2ocoder/colored-carry-geometry/commit/2875565d9f239f074fb2d57314f56bbebc11414e) replaces the positive case by simp [hc, he]. No changes to statements, premises, imports or the other three proofs. [Exact source job 154293897298](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50050056986/job/154293897298) in progress at check; raw logs returned 404 BlobNotFound. Last verified exact source 4dd12ee7ce734c063591d7842bf2ac2c0409942c: [actual logs re-read](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50016455279/job/154178713554), 1219 build jobs and 1902 declarations within propext, Classical.choice, Quot.sound. Independent kernel replay, lint and tests not established.

Re-read STATUS, Backlog, inventory, 48 root imports, Entropy and Symbolic, and manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Full module rescan and corpus proof audit incomplete. Next check exact source CI first; no new theorem work before successful build and root audit. Global orbit partition/divisibility, edge subset bijection, real geometry and analytic bridges remain open. Main and manuscript unchanged; discovery paused.

### 17 December — exact six-element orbit repair verified; orbit-class candidates

[Exact source 2875565d9f239f074fb2d57314f56bbebc11414e](https://github.com/h2ocoder/colored-carry-geometry/commit/2875565d9f239f074fb2d57314f56bbebc11414e) passed [actual job 154293897298](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50050056986/job/154293897298): logs show exact checkout, 1222 successful build jobs (including the root rebuild), and 1909 declarations audited under ColoredCarry within propext, Classical.choice, Quot.sound. All four named declarations colorBinaryMask_map_equiv, mem_colorPerms_iff, colorPerms_card, colorMap_orbit_card printed only allowed axioms; V at this exact commit. The declaration count is not a count of paper claims. Nanoda replay skipped; no independent lint/test certification. Comparison from exact source to starting branch showed only STATUS and FORMALIZATION changes. Manuscript cor:count reread; blob remains 6a5dda3983e111a7a380df35ef5b1765ce3db3e9.

New [candidate c808be619941f6a9952a5415dc009bad049b8544](https://github.com/h2ocoder/colored-carry-geometry/commit/c808be619941f6a9952a5415dc009bad049b8544) defines O(w) as the image of colorPerms under e ↦ w.map e. [Exact push job 154330950083](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50060848099/job/154330950083) in progress; raw logs 404 BlobNotFound. No verification claimed. All five new statements are candidates.

| Exact statement | Proof source and dependencies | Status / declaration |
|---|---|---|
| w ∈ O(w) for every finite colored word w | cor:count, identity permutation in colorPerms via mem_colorPerms_iff, list induction | C: ColoredCarry.colorOrbit_self_mem |
| For e fixing zero, O(w.map e) ⊆ O(w) | cor:count; compose e with f fixing zero, mem_colorPerms_iff, Finset.mem_image, List.map_map | C: ColoredCarry.colorOrbit_map_subset |
| For e fixing zero, O(w.map e)=O(w) | inverse permutation fixes zero, list cancellation, previous subset lemma in both directions | C: ColoredCarry.colorOrbit_map_eq |
| v ∈ O(w) implies O(v)=O(w) | previous equality, Finset.mem_image | C: ColoredCarry.colorOrbit_eq_of_mem |
| v ∈ O(w), all nonzero colors occur in w ⇒ equal binary masks, all nonzero colors occur in v, and (∃x, coloredFollows v x x) ↔ (∃x, coloredFollows w x x) | colorBinaryMask_map_equiv, colorMap_full_support, colored_partition_return_map_equiv, membership criterion | C: ColoredCarry.colorOrbit_mem_invariants |

These statements concern marked words, not primitive cycles; full support is required for the existing six-element cardinality theorem, not orbit equality (e.g. all-zero word has singleton orbit). Global finite orbit partition/count and edge subset bijection remain unproved. Re-read STATUS, Backlog, inventory, root imports, Entropy and Symbolic, and manuscript cor:count; full module rescan and mathematical corpus audit not completed this run. No analytic bridge, critical-dimension or complementary-product manuscript edit, main edit or discovery work. Next verify exact candidate build and audit before further theorem work.

### 17 December — orbit equivalence verified; finite family cardinality candidates

Actual [job 154330950083](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50060848099/job/154330950083) passed for exact checkout `c808be619941f6a9952a5415dc009bad049b8544`: 1,222 successful build jobs, 1,915 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Each of colorOrbit_self_mem, colorOrbit_map_subset, colorOrbit_map_eq, colorOrbit_eq_of_mem and colorOrbit_mem_invariants printed only those axioms; all five preceding entries are V at that exact source commit. The preceding candidate record is historical. Comparison to starting head `8ebec5d54e2cc2f59cede5c93ca249d0ca131f1c` reports only FORMALIZATION and STATUS documentation changes. The count is of declarations, not independent paper claims.

New candidate [c7e9a1540b22d92dfc0fcea495af51a027ee7527](https://github.com/h2ocoder/colored-carry-geometry/commit/c7e9a1540b22d92dfc0fcea495af51a027ee7527), [push CI 50072655961](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50072655961) queued at first check; [job 154371973271](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50072655961/job/154371973271) subsequently in progress, raw logs returned 404 BlobNotFound; no new verification claimed.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For any finite family S closed under O(v) for all v∈S, and w∈S, {v∈S : O(v)=O(w)}=O(w) | manuscript cor:count free-action proof; colorOrbit_self_mem, colorOrbit_eq_of_mem, Finset.mem_filter | C: ColoredCarry.colorOrbit_filter_eq |
| Under the same closure hypothesis and full nonzero support for every member of S, card S = 6 card (image O S) | previous fiber equality, colorMap_orbit_card, Finset.card_eq_sum_card_fiberwise and sum_congr | C: ColoredCarry.colorOrbit_family_card |
| Under the same two hypotheses, 6 divides card S | previous exact cardinality identity | C: ColoredCarry.colorOrbit_family_six_dvd |

This is a generic finite family theorem, not yet the complete fixed-mask integral interior count: construct the finite family of all matching marked words, prove its exact membership characterization and closure by colorOrbit_mem_invariants, and identify it with the manuscript's interior candidates (including geometric/real bridge). Full support is indispensable: the singleton all-zero family is closed but its cardinality is one. Arbitrarily deleting relabelings from a fully supported family would violate closure. Edge subset count and analytic bridges remain unformalized. Read STATUS/Backlog/inventory, root imports, Entropy, Symbolic, and manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Full module rescan and corpus audit not completed; no independent local replay or manuscript compilation claimed. Main and manuscript untouched; no discovery work. Verify exact CI before any further mathematics.


### 17 December — finite family cardinality verified; complete fixed-mask family candidates

Actual [job 154371973271](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50072655961/job/154371973271) for exact checkout `c7e9a1540b22d92dfc0fcea495af51a027ee7527` passed: 1,222 successful build jobs, 1,918 declarations under ColoredCarry audited within [propext, Classical.choice, Quot.sound]. All three printed declarations colorOrbit_filter_eq, colorOrbit_family_card, colorOrbit_family_six_dvd depend only on these axioms; the preceding three entries are V at this exact commit. Test and lint steps skipped; no independent local kernel replay claimed. Comparison to starting head 0466e043d6108632e8cb9a627f96dd103f714093 shows only research/FORMALIZATION.md and research/STATUS.md changed.

New candidate [d9b25054c17bf3feb837c6cbdf75bf64804402f3](https://github.com/h2ocoder/colored-carry-geometry/commit/d9b25054c17bf3feb837c6cbdf75bf64804402f3), [exact push job 154412596772](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50084175245/job/154412596772) queued, raw log retrieval 404 BlobNotFound. No new verification claimed. Define W(n) recursively by prepending all four colors to every length-(n−1) word, with W(0)={[]}. Define I(b) by filtering W(length b) for binary mask b, full nonzero support and an integral return. The filter is noncomputable (classical decidability); it is an exact finite set, not an executable enumerator.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For n∈ℕ and colored list w, w∈W(n) iff length w=n | cor:count finite marked-word universe; induction on n, Finset.mem_biUnion, Finset.mem_image | C: ColoredCarry.mem_colorWordsOfLength_iff |
| For any binary list b and colored list w, w∈I(b) iff colorBinaryMask w=b, every nonzero color occurs in w, and ∃x:Point, coloredFollows w x x | cor:count; previous enumeration lemma, mask length preservation, Finset.mem_filter | C: ColoredCarry.mem_integralInteriorWords_iff |
| For w∈I(b), O(w)⊆I(b) | previous characterization and colorOrbit_mem_invariants | C: ColoredCarry.integralInteriorWords_closed |
| For every binary list b, 6 divides card I(b) | previous two lemmas, verified colorOrbit_family_six_dvd | C: ColoredCarry.integralInteriorWords_six_dvd |

No extra hypotheses on b (empty or short masks give no fully supported words). The family counts marked words, not primitive cycles; no quotient by cyclic rotations. Full support is not dispensable (all-zero singleton). Real geometric interior correspondence and point-count bijection still require explicit audit/formalization; exact edge subset cardinality and analytic bridges remain outstanding. Re-read STATUS, Backlog, inventory, 48 root imports, Entropy, Symbolic, and manuscript cor:count from blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; full module rescan and corpus audit incomplete. Local lean/lake unavailable. Main and manuscript untouched; no discovery research. Check exact candidate CI first next run.

## Claim/dependency audit: first batch

Status codes: V = module checked at the verified checkpoint (only the named
declaration, not surrounding paper claims); P = paper proof; C = candidate,
CI pending; E = external analytic theorem dependency; U = unreviewed.

| Claim / exact scope | Source | Dependencies / caveat | Status / declaration |
|---|---|---|---|
| Scalar parity coding injectivity with a fixed odd denominator | ParityCoding | fixed denominator, not rationality of complement | V: see module |
| Opposite parities force product contraction above numerator-height thresholds; two complementary fixed-odd-denominator orbits cannot both be nonperiodic | Symbolic | complementary parity at every step; does not prove every integer has rational complement | V: `complementary_product_drop`, `complementary_one_periodic` |
| A closed modular walk at its own positive D iff there is a positive integral return with prescribed word | ResonantClosure | positive odd count; specified length need not be least period | V: `closed_iff_cycle`, `closed_iff_dvd`, `quotient_realizes` |
| Exact carry displacement C=D*x+2^n(y-x) for a realized parity word | EndpointDefect | actual parity realization | V: `carry_displacement` |
| Shifted carry E=C+D and its cycle equation | EvenCharge | actual return for cycle statement | V: `evenCharge_eq`, `cycle_evenCharge` |
| E>=0, E+2^n<=3^n, E>0 given an even-input witness | Ordinary-time-prime-spacing §1 | all-odd arcs have E=0 | V (new checkpoint): `evenCharge_nonneg`, `evenCharge_bound`, `evenCharge_pos` |
| 2^n(y+1)=3^s(x+1)+E for an actual realized arc | Ordinary-time-prime-spacing §1 | verified prefix numerator and E=C+D | V (new checkpoint): `evenCharge_endpoint` |
| Common divisor m of x+1 and y+1 is <=3^n-2^n when at least one even input | Ordinary-time-prime-spacing §1 | previous candidates and Int.le_of_dvd; no pure-odd assertion | V (new checkpoint): `evenCharge_common_bound` |
| Marked gap N>delta log2(X)/(log2 3+delta), disjoint-gap density and short-tail bound | Ordinary-time-prime-spacing §§1–3 | common divisor bound, log monotonicity, X_j>=X_i/2^N, marked gap accounting, separate cyclic/open endpoints | P, finite arithmetic reviewed; not kernel verified |
| T=A/n tends to infinity | Global-peak-novelty §1 | fixed-R Evertse estimate from Peak-rough-separation; order of limits essential | E; not formalized |
| Height-weighted adaptive prime mass, exact Mersenne overlap, novelty limit | Global-peak-novelty §§2–3 | spacing, finite layer integration, exact h/d peak equation, T->infty for limit | P/E; finite algebra reviewed; no new Lean proof |
| Normalized carry B_ij<2^E 3^(O-d_last); exclusive product L/L2 and quadratic cut cost | Growing-peak-overlap §§1–2 | pairwise valuations and actual peak arcs; must not double count overlapping windows | P; reviewed finite identities; build valuation framework next |
| r=o(sqrt T) exclusive mass | Growing-peak-overlap §3 | previous exact budget and external clock-derived T->infty | P/E |
| Large-prime totient loss <=8n/(J-1) plus O(log n) open boundary | Totient-order-budget §1 | cyclic prime spacing, binomial bin bound, actual fixed seed for boundary | P; elementary proof reviewed |
| Low-order layers gcd(q,M_L); joint signed short relation modulus and grid injectivity | Totient-order-budget §§2–3 | pairwise coprime exclusive factors; higher valuation layers refer to ORIGINAL exponent | P; elementary proof reviewed |
| Exact repeated affine zero return clocks | Totient-order-budget §4 | odd prime LTE; only actually repeated modular block; zero starting residue | P; reviewed, formalize LTE dependency |
| Affine order D^(k-1)*q and residue period D^k/gcd(D^k,C-Dz) | Affine-closing-clocks §§1–2 | D>1 odd (coprime six if s>0); p-adic LTE and CRT; equivalent closure test, not independent incompatibility | P; reviewed; use mathlib LTE and modular group API |
| q=D/gcd(D,y-x) for true integer arc | Affine-closing-clocks §3 | EndpointDefect.carry_displacement, odd D for n>0 | V (e44fd66): carry_displacement_gcd; quotient bound P |
| Primitive packed rational word counterfamily | Affine-closing-clocks §4 | prime s, chosen n, nonintegral rational closure; no actual positive cycle witness | P; reviewed |
| Evertse fixed-window roughness budget | Peak-rough-separation §1 | published theorem with nondegeneracy, finite prime places, ordinary max height; verify cited statement independently before formalizing, no new axioms | E; pending source-level audit |

First-pass reviews above check local algebra, signs, divisibility,
scope and limit dependencies; they are not completed independent
claim-by-claim proof certifications. Nothing on the list is promoted
to V merely because it has been tested. Unverified analytic theorem dependencies
may require substantial mathlib development. Neither scalar problem is solved.

## Order of work

1. Check candidate CI and repair if necessary. Formalize actual-arc displacement
   divisor equivalence via EndpointDefect.remove_twos; prove the gcd formulation
   with exact hypotheses. Confirm elementary shifted arc bounds.
2. Formalize peak arc clocks, normalized even carry, shared rough gcd and
   prime-power valuation layers; finite list/window counting and CRT before logs.
3. Formalize totient tail and Mersenne/relation lcm facts; affine spectrum via
   existing mathlib LTE and ZMod units, proving every required bridge.
4. Audit external S-unit results, standard log bounds, asymptotic and
   averaging steps, exact certificates and counterexamples. Mark conditional
   theorems explicitly until all prerequisites are proved.
5. Older 171-note corpus and manuscript: map every theorem statement to its
   exact formalization, not just its closest module. Resolve gaps transparently.
   Critical fiber dimension and complementary-product manuscript statements
   must not be silently strengthened or removed. Final completion requires
   full coverage and a fresh successful audit, not just a green build.

## Baseline module import inventory (48, checked at baseline)

- `ColoredCarry.Entropy`
- `ColoredCarry.Symbolic`
- `ColoredCarry.CompanionBound`
- `ColoredCarry.ParityCoding`
- `ColoredCarry.IntegralComplement`
- `ColoredCarry.DenominatorClock`
- `ColoredCarry.GlobalClock`
- `ColoredCarry.TotientBound`
- `ColoredCarry.SuccessorCapacity`
- `ColoredCarry.FiniteHeight`
- `ColoredCarry.Parity`
- `ColoredCarry.Rational`
- `ColoredCarry.Sparsity`
- `ColoredCarry.Precision`
- `ColoredCarry.Contraction`
- `ColoredCarry.Period`
- `ColoredCarry.Valley`
- `ColoredCarry.ValleyTrace`
- `ColoredCarry.ResidueOperator`
- `ColoredCarry.VisitPacking`
- `ColoredCarry.HeightOperator`
- `ColoredCarry.PairedWindows`
- `ColoredCarry.ThreeWindows`
- `ColoredCarry.WindowCertificate`
- `ColoredCarry.AgreementBudget`
- `ColoredCarry.Overlap`
- `ColoredCarry.Shear`
- `ColoredCarry.PrimeCuts`
- `ColoredCarry.CarryFrequency`
- `ColoredCarry.WindowDivisors`
- `ColoredCarry.MixedDigits`
- `ColoredCarry.ShellCrossing`
- `ColoredCarry.TraceRecovery`
- `ColoredCarry.Transition`
- `ColoredCarry.ResonantClosure`
- `ColoredCarry.PrefixGap`
- `ColoredCarry.TraceRatio`
- `ColoredCarry.RotationGap`
- `ColoredCarry.OrbitFingerprint`
- `ColoredCarry.MergedEndpoint`
- `ColoredCarry.RuleQueries`
- `ColoredCarry.EvenCharge`
- `ColoredCarry.DropSum`
- `ColoredCarry.DualSum`
- `ColoredCarry.QuarterShift`
- `ColoredCarry.OrderedSums`
- `ColoredCarry.EndpointDefect`
- `ColoredCarry.InverseLift`

## Explicit declarations printed by the baseline log (109)

The full audit covered 1517 declarations; the following are the unique
explicit print-axiom names in the build log, not an exhaustive declaration list.

- `ColoredCarry.subcritical_eventuallyPeriodic`
- `ColoredCarry.expanding_line_not_periodic`
- `ColoredCarry.complementary_one_periodic`
- `ColoredCarry.rank_factor_bound`
- `ColoredCarry.companion_period_power_bound`
- `ColoredCarry.companion_period_bit_bound`
- `ColoredCarry.companion_denominator_gt_245b`
- `ColoredCarry.scalar_parity_prefix_dvd`
- `ColoredCarry.scalar_parity_injective`
- `ColoredCarry.complement_repeat_of_repeat`
- `ColoredCarry.complementary_both_periodic`
- `ColoredCarry.special_predecessor`
- `ColoredCarry.integral_complement_two_step`
- `ColoredCarry.integral_complementary_iff`
- `ColoredCarry.inverse_odd_numerator`
- `ColoredCarry.inverse_odd_preserves_three_unit`
- `ColoredCarry.forward_odd_clock`
- `ColoredCarry.forward_odd_preserves_three_unit`
- `ColoredCarry.global_three_clock`
- `ColoredCarry.positive_even_later`
- `ColoredCarry.power_three_companion_reaches_trivial`
- `ColoredCarry.divisor_rank_factor`
- `ColoredCarry.divisor_period_power_bound`
- `ColoredCarry.successor_distinct_capacity`
- `ColoredCarry.successor_region_capacity`
- `ColoredCarry.scalar_parity_prefix_eq_of_small_diff`
- `ColoredCarry.complementary_repeat_transfers_in_window`
- `ColoredCarry.finite_height_budget`
- `ColoredCarry.distinct_odd_rank_square`
- `ColoredCarry.line_prefix_no_repeat`
- `ColoredCarry.line_pair_obstruction`
- `ColoredCarry.numerator_equations`
- `ColoredCarry.rational_subcritical_repeat`
- `ColoredCarry.scalar_sparse`
- `ColoredCarry.segment_shift`
- `ColoredCarry.reciprocal_bound`
- `ColoredCarry.scalar_distortion`
- `ColoredCarry.uniform_complement`
- `ColoredCarry.scalar_escape_multiplier`
- `ColoredCarry.line_uniform`
- `ColoredCarry.rational_period_lock`
- `ColoredCarry.Valley.pair_chain`
- `ColoredCarry.Valley.valley_residue`
- `ColoredCarry.Valley.propagate_next`
- `ColoredCarry.Valley.many_arcs`
- `ColoredCarry.Valley.bracket`
- `ColoredCarry.Valley.complete_run`
- `ColoredCarry.Valley.expansion_bounds`
- `ColoredCarry.Valley.trace_eq`
- `ColoredCarry.Valley.separated_sum`
- `ColoredCarry.Residue.exact_contrast`
- `ColoredCarry.Residue.no_three_after_odd`
- `ColoredCarry.Residue.incompatible`
- `ColoredCarry.VisitPacking.row_injective`
- `ColoredCarry.VisitPacking.shift_packing`
- `ColoredCarry.VisitPacking.prefix_unique`
- `ColoredCarry.VisitPacking.high_prefix`
- `ColoredCarry.VisitPacking.capped_prefix`
- `ColoredCarry.PairedWindows.pooled_mass`
- `ColoredCarry.PairedWindows.stride_mass`
- `ColoredCarry.PairedWindows.incoming`
- `ColoredCarry.PairedWindows.translate_mass`
- `ColoredCarry.PairedWindows.suffix_gap`
- `ColoredCarry.ThreeWindows.three_forms`
- `ColoredCarry.ThreeWindows.exclude_plane`
- `ColoredCarry.ThreeWindows.three_mass`
- `ColoredCarry.ThreeWindows.short_vector_64`
- `ColoredCarry.ThreeWindows.address_64`
- `ColoredCarry.ThreeWindows.carry_floor`
- `ColoredCarry.ThreeWindows.unique_orbit_64`
- `ColoredCarry.ThreeWindows.witness_64`
- `ColoredCarry.AgreementBudget.scaled_carry`
- `ColoredCarry.AgreementBudget.line_cost`
- `ColoredCarry.AgreementBudget.total_gain`
- `ColoredCarry.TraceRatio.ratio_step`
- `ColoredCarry.TraceRatio.ratio_path`
- `ColoredCarry.TraceRatio.modulus_at_anchor`
- `ColoredCarry.merged_endpoint_window`
- `ColoredCarry.merged_endpoint_card`
- `ColoredCarry.ResonantClosure.evenCharge_eq`
- `ColoredCarry.ResonantClosure.evenCharge_prefix`
- `ColoredCarry.ResonantClosure.cycle_evenCharge`
- `ColoredCarry.DropSum.fullSum_eq`
- `ColoredCarry.DropSum.fullSum_gap`
- `ColoredCarry.DropSum.stride_inj`
- `ColoredCarry.DualSum.product_mod`
- `ColoredCarry.DualSum.reverse_sum_eq`
- `ColoredCarry.QuarterShift.step`
- `ColoredCarry.QuarterShift.telescope`
- `ColoredCarry.ResonantClosure.carry_displacement`
- `ColoredCarry.ResonantClosure.displacement_unique`
- `ColoredCarry.InverseLift.digit_unique`
- `ColoredCarry.InverseLift.odd_family`
- `ColoredCarry.ResonantClosure.bounded_displacement_realizes`
- `ColoredCarry.OrderedSums.adjacent_three_reset`
- `ColoredCarry.OrderedSums.reverse_four_bounds`
- `ColoredCarry.OrderedSums.minimum_exposure`
- `ColoredCarry.OrderedSums.reverse_power`
- `ColoredCarry.OrderedSums.no_split`
- `ColoredCarry.OrderedSums.keep_order`
- `ColoredCarry.OrderedSums.four_reset`
- `ColoredCarry.OrderedSums.seven_reset`
- `ColoredCarry.OrderedSums.isolated_three_reset`
- `ColoredCarry.OrderedSums.prime_shift`
- `ColoredCarry.OrderedSums.lift_count`
- `ColoredCarry.OrderedSums.weighted_pair`
- `ColoredCarry.OrderedSums.shiftSum_vanish`
- `ColoredCarry.OrderedSums.shiftSum_frobenius`
- `ColoredCarry.OrderedSums.prime_shift_on_sumset`

## Research note inventory (171 files at sprint start)

This is file-level coverage tracking, NOT completed theorem-level audit.
Every U entry must be split into claims, prerequisites, precise names and
status; even partly formalized material remains U here until reviewed.
No inference from a filename is made.

| File | First-pass status |
|---|---|
| [Adaptive-period.md](Adaptive-period.md) | U — not independently audited in this sprint |
| [Affine-closing-clocks.md](Affine-closing-clocks.md) | Affine order/spectrum proof reviewed; open-path displacement identity already verified, new order and spectra paper only. |
| [Agreement-budget.md](Agreement-budget.md) | U — not independently audited in this sprint |
| [Arithmetic-copy-budgets.md](Arithmetic-copy-budgets.md) | U — not independently audited in this sprint |
| [Arithmetic-tensor-observations.md](Arithmetic-tensor-observations.md) | U — not independently audited in this sprint |
| [Asymptotic-phase-transfer.md](Asymptotic-phase-transfer.md) | U — not independently audited in this sprint |
| [Backlog.md](Backlog.md) | Priority log, not a theorem. |
| [Band-capacity.md](Band-capacity.md) | U — not independently audited in this sprint |
| [Bidirectional-dimer-bound.md](Bidirectional-dimer-bound.md) | U — not independently audited in this sprint |
| [Block-clock.md](Block-clock.md) | U — not independently audited in this sprint |
| [Block-dilations.md](Block-dilations.md) | U — not independently audited in this sprint |
| [Branch-nullity.md](Branch-nullity.md) | U — not independently audited in this sprint |
| [Carry-partition-fourier.md](Carry-partition-fourier.md) | U — not independently audited in this sprint |
| [Clock-join.md](Clock-join.md) | U — not independently audited in this sprint |
| [Clock-resultants.md](Clock-resultants.md) | U — not independently audited in this sprint |
| [Coarse-CRT.md](Coarse-CRT.md) | U — not independently audited in this sprint |
| [Coherent-odd-blocks.md](Coherent-odd-blocks.md) | U — not independently audited in this sprint |
| [Coherent-single-even-clusters.md](Coherent-single-even-clusters.md) | U — not independently audited in this sprint |
| [Coherent-valley-propagation.md](Coherent-valley-propagation.md) | U — not independently audited in this sprint |
| [Collatz-questions.md](Collatz-questions.md) | U — not independently audited in this sprint |
| [Common-residue-cost.md](Common-residue-cost.md) | U — not independently audited in this sprint |
| [Companion-chain-capacity.md](Companion-chain-capacity.md) | U — not independently audited in this sprint |
| [Companion-coset-collision.md](Companion-coset-collision.md) | U — not independently audited in this sprint |
| [Companion-denominator-clock.md](Companion-denominator-clock.md) | U — not independently audited in this sprint |
| [Companion-denominator-sieve.md](Companion-denominator-sieve.md) | U — not independently audited in this sprint |
| [Companion-exit-tree-packing.md](Companion-exit-tree-packing.md) | U — not independently audited in this sprint |
| [Companion-multistep-capacity.md](Companion-multistep-capacity.md) | U — not independently audited in this sprint |
| [Companion-period-bound.md](Companion-period-bound.md) | U — not independently audited in this sprint |
| [Companion-real-window.md](Companion-real-window.md) | U — not independently audited in this sprint |
| [Companion-subgroup-bound.md](Companion-subgroup-bound.md) | U — not independently audited in this sprint |
| [Companion-successor-bound.md](Companion-successor-bound.md) | U — not independently audited in this sprint |
| [Complementary-cut-prime-sieve.md](Complementary-cut-prime-sieve.md) | U — not independently audited in this sprint |
| [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md) | U — not independently audited in this sprint |
| [Context-order.md](Context-order.md) | U — not independently audited in this sprint |
| [Critical-growth-distortion.md](Critical-growth-distortion.md) | U — not independently audited in this sprint |
| [Critical-zero-returns.md](Critical-zero-returns.md) | U — not independently audited in this sprint |
| [Cycle-spread.md](Cycle-spread.md) | U — not independently audited in this sprint |
| [Cyclic-weights.md](Cyclic-weights.md) | U — not independently audited in this sprint |
| [Dilated-sums.md](Dilated-sums.md) | U — not independently audited in this sprint |
| [Dilated-triples.md](Dilated-triples.md) | U — not independently audited in this sprint |
| [Distinct-lifts.md](Distinct-lifts.md) | U — not independently audited in this sprint |
| [Drop-factor-counts.md](Drop-factor-counts.md) | U — not independently audited in this sprint |
| [Drop-sum-decoder.md](Drop-sum-decoder.md) | U — not independently audited in this sprint |
| [Dual-sum-bounds.md](Dual-sum-bounds.md) | U — not independently audited in this sprint |
| [Dual-sum.md](Dual-sum.md) | U — not independently audited in this sprint |
| [Edit-factor-packing.md](Edit-factor-packing.md) | U — not independently audited in this sprint |
| [Effective-compressed-recurrence.md](Effective-compressed-recurrence.md) | U — not independently audited in this sprint |
| [Effective-prefix-gaps.md](Effective-prefix-gaps.md) | U — not independently audited in this sprint |
| [Endpoint-defect.md](Endpoint-defect.md) | U — not independently audited in this sprint |
| [Endpoint-suffix-extension.md](Endpoint-suffix-extension.md) | U — not independently audited in this sprint |
| [Entropy-bridge.md](Entropy-bridge.md) | U — not independently audited in this sprint |
| [Entropy-height-and-arithmetic-clocks.md](Entropy-height-and-arithmetic-clocks.md) | U — not independently audited in this sprint |
| [Escape-time.md](Escape-time.md) | U — not independently audited in this sprint |
| [Exact-phase-transfer.md](Exact-phase-transfer.md) | U — not independently audited in this sprint |
| [Finite-band.md](Finite-band.md) | U — not independently audited in this sprint |
| [Finite-certification-and-group-counterfamily.md](Finite-certification-and-group-counterfamily.md) | U — not independently audited in this sprint |
| [Finite-companion-height.md](Finite-companion-height.md) | U — not independently audited in this sprint |
| [Finite-prime-avoidance.md](Finite-prime-avoidance.md) | U — not independently audited in this sprint |
| [First-drop-counts.md](First-drop-counts.md) | U — not independently audited in this sprint |
| [Fixed-depth-counterfamily.md](Fixed-depth-counterfamily.md) | U — not independently audited in this sprint |
| [Floor-conditioned-budget.md](Floor-conditioned-budget.md) | U — not independently audited in this sprint |
| [Gap-decoder.md](Gap-decoder.md) | U — not independently audited in this sprint |
| [Gap-lattice.md](Gap-lattice.md) | U — not independently audited in this sprint |
| [Geometric-crossing-codes.md](Geometric-crossing-codes.md) | U — not independently audited in this sprint |
| [Global-peak-novelty.md](Global-peak-novelty.md) | Finite spacing/overlap algebra reviewed; external fixed-window S-unit clock premise not formalized. |
| [Grammar-height.md](Grammar-height.md) | U — not independently audited in this sprint |
| [Growing-peak-overlap.md](Growing-peak-overlap.md) | Finite carry/valuation and cut-count argument reviewed; asymptotic relies on Global-peak-novelty. |
| [Height-and-return-images.md](Height-and-return-images.md) | U — not independently audited in this sprint |
| [Heterogeneous-motif-position-bounds.md](Heterogeneous-motif-position-bounds.md) | U — not independently audited in this sprint |
| [Interlacing.md](Interlacing.md) | U — not independently audited in this sprint |
| [Intermediate-prime-budget.md](Intermediate-prime-budget.md) | U — not independently audited in this sprint |
| [Inverse-layers.md](Inverse-layers.md) | U — not independently audited in this sprint |
| [Inverse-rules.md](Inverse-rules.md) | U — not independently audited in this sprint |
| [Joint-shift-anchors.md](Joint-shift-anchors.md) | U — not independently audited in this sprint |
| [Joint-sparse-clock.md](Joint-sparse-clock.md) | U — not independently audited in this sprint |
| [Logarithmic-projective-gap.md](Logarithmic-projective-gap.md) | U — not independently audited in this sprint |
| [Mechanical-extremum-stability.md](Mechanical-extremum-stability.md) | U — not independently audited in this sprint |
| [Mechanical-factor-budgets.md](Mechanical-factor-budgets.md) | U — not independently audited in this sprint |
| [Merged-endpoint-budget.md](Merged-endpoint-budget.md) | U — not independently audited in this sprint |
| [Mixed-blocks.md](Mixed-blocks.md) | U — not independently audited in this sprint |
| [Mixed-center-budget.md](Mixed-center-budget.md) | U — not independently audited in this sprint |
| [Mixed-height-frequencies.md](Mixed-height-frequencies.md) | U — not independently audited in this sprint |
| [Multi-conflict.md](Multi-conflict.md) | U — not independently audited in this sprint |
| [Multirun-matching-sieve.md](Multirun-matching-sieve.md) | U — not independently audited in this sprint |
| [Narrow-shell-balance.md](Narrow-shell-balance.md) | U — not independently audited in this sprint |
| [Near-mechanical-denominators.md](Near-mechanical-denominators.md) | U — not independently audited in this sprint |
| [Near-prime.md](Near-prime.md) | U — not independently audited in this sprint |
| [Nine-signs.md](Nine-signs.md) | U — not independently audited in this sprint |
| [Noncontiguous-carry-partitions.md](Noncontiguous-carry-partitions.md) | U — not independently audited in this sprint |
| [Odd-density.md](Odd-density.md) | U — not independently audited in this sprint |
| [One-branch.md](One-branch.md) | U — not independently audited in this sprint |
| [Open-mechanical-packing.md](Open-mechanical-packing.md) | U — not independently audited in this sprint |
| [Open-prefix.md](Open-prefix.md) | U — not independently audited in this sprint |
| [Open-stretches.md](Open-stretches.md) | U — not independently audited in this sprint |
| [Open-window-charge.md](Open-window-charge.md) | U — not independently audited in this sprint |
| [Orbit-fingerprint.md](Orbit-fingerprint.md) | U — not independently audited in this sprint |
| [Ordered-sums.md](Ordered-sums.md) | U — not independently audited in this sprint |
| [Ordinary-time-prime-spacing.md](Ordinary-time-prime-spacing.md) | First-pass elementary arithmetic reviewed; five Lean declarations passed build and axiom audit; density proof not formalized. |
| [Overlapping-mismatches.md](Overlapping-mismatches.md) | U — not independently audited in this sprint |
| [Pade-height-cap.md](Pade-height-cap.md) | U — not independently audited in this sprint |
| [Pair-entropy-gap.md](Pair-entropy-gap.md) | U — not independently audited in this sprint |
| [Paired-windows.md](Paired-windows.md) | U — not independently audited in this sprint |
| [Parity-mismatch-certificates.md](Parity-mismatch-certificates.md) | U — not independently audited in this sprint |
| [Peak-clock-amortization.md](Peak-clock-amortization.md) | U — not independently audited in this sprint |
| [Peak-core-clocks.md](Peak-core-clocks.md) | U — not independently audited in this sprint |
| [Peak-rough-separation.md](Peak-rough-separation.md) | External Evertse theorem dependency identified; no full formalization or new source-level audit. |
| [Period-locking-and-Weyl-twists.md](Period-locking-and-Weyl-twists.md) | U — not independently audited in this sprint |
| [Period-thinning.md](Period-thinning.md) | U — not independently audited in this sprint |
| [Phase-reciprocal-budget.md](Phase-reciprocal-budget.md) | U — not independently audited in this sprint |
| [Pooled-anchor-packing.md](Pooled-anchor-packing.md) | U — not independently audited in this sprint |
| [Pooled-lifts.md](Pooled-lifts.md) | U — not independently audited in this sprint |
| [Precision-budget.md](Precision-budget.md) | U — not independently audited in this sprint |
| [Prime-cuts.md](Prime-cuts.md) | U — not independently audited in this sprint |
| [Prime-fragments.md](Prime-fragments.md) | U — not independently audited in this sprint |
| [Primitive-sums.md](Primitive-sums.md) | U — not independently audited in this sprint |
| [Projective-window-rigidity.md](Projective-window-rigidity.md) | U — not independently audited in this sprint |
| [Rank-gap-resets.md](Rank-gap-resets.md) | U — not independently audited in this sprint |
| [Ranked-valleys.md](Ranked-valleys.md) | U — not independently audited in this sprint |
| [Reciprocal-prime-mass.md](Reciprocal-prime-mass.md) | U — not independently audited in this sprint |
| [Reduced-shift-anchors.md](Reduced-shift-anchors.md) | U — not independently audited in this sprint |
| [Renyi-bound.md](Renyi-bound.md) | U — not independently audited in this sprint |
| [Repeat-compressed-projective-windows.md](Repeat-compressed-projective-windows.md) | U — not independently audited in this sprint |
| [Repeated-expansion-blocks.md](Repeated-expansion-blocks.md) | U — not independently audited in this sprint |
| [Residue-operators-and-visits.md](Residue-operators-and-visits.md) | U — not independently audited in this sprint |
| [Resonant-flow.md](Resonant-flow.md) | U — not independently audited in this sprint |
| [Reverse-addresses.md](Reverse-addresses.md) | U — not independently audited in this sprint |
| [Reverse-anchor.md](Reverse-anchor.md) | U — not independently audited in this sprint |
| [Rotation-gap.md](Rotation-gap.md) | U — not independently audited in this sprint |
| [Run-signature-integrality.md](Run-signature-integrality.md) | U — not independently audited in this sprint |
| [STATUS.md](STATUS.md) | Progress log, not a theorem. |
| [SU3-weight-lattice.md](SU3-weight-lattice.md) | U — not independently audited in this sprint |
| [Saturated-prime-escape.md](Saturated-prime-escape.md) | U — not independently audited in this sprint |
| [Seven-adic-rule.md](Seven-adic-rule.md) | U — not independently audited in this sprint |
| [Shared-lifts.md](Shared-lifts.md) | U — not independently audited in this sprint |
| [Shared-targets.md](Shared-targets.md) | U — not independently audited in this sprint |
| [Sharp-trace-exponent.md](Sharp-trace-exponent.md) | U — not independently audited in this sprint |
| [Shell-excursion-packing.md](Shell-excursion-packing.md) | U — not independently audited in this sprint |
| [Shell-residue-law.md](Shell-residue-law.md) | U — not independently audited in this sprint |
| [Shift-counts-and-periods.md](Shift-counts-and-periods.md) | U — not independently audited in this sprint |
| [Shift-floor.md](Shift-floor.md) | U — not independently audited in this sprint |
| [Short-clock-order.md](Short-clock-order.md) | U — not independently audited in this sprint |
| [Signed-pade.md](Signed-pade.md) | U — not independently audited in this sprint |
| [Sparse-expansion-defects.md](Sparse-expansion-defects.md) | U — not independently audited in this sprint |
| [Sparse-gap-CRT.md](Sparse-gap-CRT.md) | U — not independently audited in this sprint |
| [Sparse-pair-clock.md](Sparse-pair-clock.md) | U — not independently audited in this sprint |
| [Sparse-sampled-traces.md](Sparse-sampled-traces.md) | U — not independently audited in this sprint |
| [Tensor-normal-form.md](Tensor-normal-form.md) | U — not independently audited in this sprint |
| [Ternary-carry-trees.md](Ternary-carry-trees.md) | U — not independently audited in this sprint |
| [Ternary-height-operator.md](Ternary-height-operator.md) | U — not independently audited in this sprint |
| [Three-sum-barrier.md](Three-sum-barrier.md) | U — not independently audited in this sprint |
| [Three-windows.md](Three-windows.md) | U — not independently audited in this sprint |
| [Totient-companion-bound.md](Totient-companion-bound.md) | U — not independently audited in this sprint |
| [Totient-order-budget.md](Totient-order-budget.md) | Finite order layers, dyadic tail count, and affine clock proof reviewed; no new Lean declarations for these. |
| [Trace-injectivity.md](Trace-injectivity.md) | U — not independently audited in this sprint |
| [Trace-period-height.md](Trace-period-height.md) | U — not independently audited in this sprint |
| [Trace-period-lattice.md](Trace-period-lattice.md) | U — not independently audited in this sprint |
| [Transition-tensor.md](Transition-tensor.md) | U — not independently audited in this sprint |
| [Transition-witnesses.md](Transition-witnesses.md) | U — not independently audited in this sprint |
| [Two-sided-shell-packing.md](Two-sided-shell-packing.md) | U — not independently audited in this sprint |
| [Two-sum-barrier.md](Two-sum-barrier.md) | U — not independently audited in this sprint |
| [Uniform-phase-transfer.md](Uniform-phase-transfer.md) | U — not independently audited in this sprint |
| [Valley-price.md](Valley-price.md) | U — not independently audited in this sprint |
| [Valley-residue-cost.md](Valley-residue-cost.md) | U — not independently audited in this sprint |
| [Valley-windows.md](Valley-windows.md) | U — not independently audited in this sprint |
| [Variable-shift-packing.md](Variable-shift-packing.md) | U — not independently audited in this sprint |
| [Weighted-pair-entropy.md](Weighted-pair-entropy.md) | U — not independently audited in this sprint |
| [Weighted-shell-excursions.md](Weighted-shell-excursions.md) | U — not independently audited in this sprint |
| [Window-prime-cancellation.md](Window-prime-cancellation.md) | U — not independently audited in this sprint |
| [interior_records.md](interior_records.md) | U — not independently audited in this sprint |
| [rec_entropy.md](rec_entropy.md) | U — not independently audited in this sprint |
| [return_complexity.md](return_complexity.md) | U — not independently audited in this sprint |

## Manuscript coverage index

The manuscript blob was fetched (size 396869 characters). No full
manuscript claim audit or recompilation performed in this pass. The
following section inventory is a tracking aid, not a verification statement.

- Introduction
- The lattice map and its affine certificates
- The colored-carry triangle theorem
- Sector polarity and the obstruction to off-axis merging
- Exact examples and finite enumeration
- Finite two-color lifts and their limits
- Period locking and critical fiber dimension
- Complementary trajectories and limits of symbolic symmetry
- Counting low valleys and controlling long contraction windows
- Averaging residues and excluding individual visits
- Common sets of possible targets at bounded height
- A power saving from paired parity windows
- Three correlated parity windows
- Parity mismatches without a height floor
- Rigidity of paired projective windows
- Overlapping comparisons on one trajectory
- Arithmetic height and reusable parity grammars
- Prime observations of individual branches
- Prime cancellation in scalar windows
- Parity complexity of a narrow height shell
- A height restriction past the parity coding length
- Edit-robust factor budgets and joint congruences
- Shell crossings and the joint distribution of phase and residues
- Arithmetic tensor geometry of orbit observations
- A sharp exponent for complete traces
- Transition tensors and closed modular walks
- Conclusions and open problems
