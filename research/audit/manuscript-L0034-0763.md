# Audit inventory — `paper/colored_carry_geometry.tex`, lines 34–763

## Summary

1. **Coverage.** 45 inventory entries covering every theorem/lemma/corollary environment (labeled or not) and every substantive running-text claim in lines 34–763. All of the range was read and proof-checked; limits of coverage are listed in item 8.
2. **Status counts (baseline modules, defined under "Conventions").** Verified 3 · Partial 13 · Paper-only 20 · Conditional 9 · Gap 0 · False 0.
3. **Gap / False findings.** None. No counterexample and no unjustified step was found. Minor wording/hypothesis issues only: (a) thm:triangle proof says "an odd power of 3" where "a power of 3 (which is odd)" is meant; (b) thm:order and eq:local silently use lem:cert for points of `E_2` with odd denominators, although lem:cert is stated only for `x,y ∈ E` (the proof transfers verbatim); thm:order does not state that `q` is odd; (c) line 490 "requires m < 2343·2^60" is not derived from the displayed constant 0.1243 (which alone gives ≈2234·2^60); it is a different row of `research/Shared-lifts.md`.
4. **Numerical claims re-derived independently (Python, stdlib): exact agreement everywhere.** Table tab:counts (all six rows, including 13,608 / 96 / 48+48 and 721,710 / 33), both worked examples of lines 137–139 and the six points of fig:triangle, thm:lifts and the n=27 claims, the period-two rational point, thm:order (4000 random cases), eq:local (234 cases), the local-correlation paragraph (13608, 96, 7952, 1482, 510.98, 510.89), every constant in lines 414–586 that does not need the external scripts, and the critical-word certificate (positions 11262/12316, 4096 bits, 16413 bits, 2^4073). Numerical agreement is evidence, not proof.
5. **Most important manuscript ↔ Lean discrepancies.** (i) Lean works on `Point = ℤ × ℤ`; there is no `ℤ[ω]`, `F_4`, `E_2` metric, itinerary conjugacy or Hausdorff dimension anywhere. (ii) In the baseline, thm:triangle exists only as barycentric algebra (no convex hull / faces), cor:count only as one-edge counts over Boolean lists (no `3(Z_w−2)` total, no vertex count 3, no index-subset `Z_w`), and thm:subcritical only with the integer-power hypothesis `Subcritical` and numerator coordinates. Candidate files written by other agents during this audit (`TriangleFaces.lean`, `EdgeCount.lean`, `InteriorCount.lean`, `CriticalDimension.lean`, `RationalTransport.lean`, `CriticalRational.lean`, `Weyl.lean`) contain statements that would close these three items; I did not compile them — **in progress elsewhere**. (iii) thm:periodlock and thm:order exist only as `rational_period_lock` (one block, non-reduced `q`, no least-period or multiplicative-order statement). (iv) thm:sparse lacks the periodic-point case of eq:tail; cor:uniform lacks the convergence of `|x_n|/M_n`. (v) thm:fiberdim, thm:growthdistortion, cor:criticalscarcity, thm:lifts, eq:local, eq:entropycount, eq:bridge, the summability corollary and the critical-code subsection have no Lean counterpart. (vi) Lines 414–586 rest on computer certificates (`merged_budget.py`, `shared_lifts.py`, `open_prefix.py`, `endpoint_excursions.cpp`, `precision_budget.py`) and, for the cycle-window bound, on the external verification below 2^71 (Bařina); only the small lemmas the manuscript itself names as formalized (`EvenCharge`, `QuarterShift`, `EndpointDefect`, `InverseLift`) are in Lean, and they match what the text says about them.
6. **Top 5 highest-leverage unformalized elementary lemmas.**
   1. *Block/order wrapper for `rational_period_lock`*: `oddCount` of a `k`-periodic code over `e·k` steps is `e·oddCount k`; for a reduced numerator pair, `q ∣ D·z.1 ∧ q ∣ D·z.2 ↔ q ∣ D`; least period of a periodic point = least period of its code (`q = 1`) and `= k·orderOf(3^s·2^{-k} mod q)` in general. Promotes thm:periodlock, the "no new integral points under repetition" claim, thm:order, and is the only dynamical input of eq:local.
   2. *Strict sign preservation of `z.1`, `z.2`, `z.1 − z.2` under `step`* (same `omega` case split as `step_polarity_factors`). With `ω`/conjugation equivariance this gives the "six distinct Weyl-conjugate cycles" claim (line 203) and the free `S_3` orbits in eq:local.
   3. *Residue form of lem:cert*: `(∃ y, coloredFollows w x y) ↔ 2^k ∣ 3^s·x.i + C.i (i = 1,2)`, and injectivity of subset sums of the weights `h_i` modulo `2^k` (the 2-adic valuation argument already inside `colorCarry_inj`). Promotes the last sentence of lem:cert, thm:lifts, and the cylinder structure used for the `E_2` coding.
   4. *`ShiftBound q s` for every finite set of `T_q`-periodic points* (`t = s`; `T_q` is injective on periodic points). Completes eq:tail of thm:sparse for cycles and is the entry point for the cycle half of the summability corollary.
   5. *Two-sided one-step max-norm bound `3R − q ≤ 2R' ≤ 3R + q` for `numeratorStep` on odd branches plus the packing bound `Σ 1/R_i ≤ 4√(2N)` for distinct nonzero lattice points.* These two finite facts are the whole of thm:growthdistortion's displayed inequality; the scalar analogue (Bernoulli product bound) is the whole of cor:criticalscarcity, which the manuscript itself flags as not kernel-verified.
7. **Method.** Statuses were assigned from the theorem statements in the `.lean` files, not from `research/STATUS.md`, `research/FORMALIZATION.md` or module headers. No Lean, lake or git command was run and no existing file was modified.
8. **Not audited in depth (honest limits).** The proofs inside the cited research notes (`Shared-lifts.md`, `Open-prefix.md`, `Endpoint-defect.md`, `Precision-budget.md`, `Merged-endpoint-budget.md`) and the internals of their scripts; only `experiments/merged_budget.py` was re-run (output identical to the stored results). The Lean files created on 18 Dec during the audit were read but never compiled by me and were still changing.

## Conventions used below

- "Baseline" = modules present before other agents began extending the formalization during this audit: `Entropy.lean`, `Symbolic.lean`, `Rational.lean`, `Period.lean`, `Sparsity.lean`, `Precision.lean`, `Contraction.lean`, `ParityCoding.lean`, `EvenCharge.lean`, `QuarterShift.lean`, `EndpointDefect.lean`, `InverseLift.lean`, `MergedEndpoint.lean` (all under `lean/ColoredCarry/`). The **Status** field refers to the baseline.
- "In flux" = files written by other agents while this audit ran. Snapshot at 2026-12-18 03:43 UTC: `EdgeCount.lean` (1141 lines), `CriticalDimension.lean` (746), `RationalTransport.lean` (770), `CriticalRational.lean` (48), `Weyl.lean` (279) were imported by `lean/ColoredCarry.lean`; `TriangleFaces.lean` (1422, still growing) and `InteriorCount.lean` (421, still growing) were not imported. None contained `sorry` when read. I did not compile any of them, so nothing in them is counted as Verified here.
- Lean encodings: `Point := ℤ × ℤ` with `(a,b) ↔ a + bω`; `step` is eq:pair; `orbit z n` iterates it; `CarryColor = {zero, one, omega, omegaSq}`; `colorScale w = 3^s`; `colorCarry w = C` in coordinates; `colorDenom w = D = 2^k − 3^s`; `colorWeightSum w = H`; `colorMass c w` = `A`, `B`, `G`; `coloredFollows w x y` = "x has colored itinerary w and `F^k x = y`"; `scalarStep q` / `scalarOrbit q` = `T_q` on numerators; `numeratorStep q` / `numeratorOrbit q` = `F` on numerator pairs of `q^{-1}E`; `visits q x n = s_n`; `oddCount w n = s_n` for a Boolean word.
- Numerical checks were done with my own scripts (not the repo's), unless stated.

---

## Section "The lattice map and its affine certificates" (34–64)

### unlabeled running text near line 39 — F is well defined, eq:pair, symmetries, action on rays (lines 35–47)
- **Statement:** With `ω = e^{2πi/3}`, `E = ℤ[ω]`, `E/2E ≅ F_4` with representatives `{0,1,ω,ω²}`, and `u(z)` the representative of `z` mod `2E`: the map `F(z) = z/2` if `u(z)=0`, `(3z+u(z))/2` otherwise, is well defined on `E`; it commutes with multiplication by `ω` and with complex conjugation; on each ray `{nω^j : n>0}` it acts as the shortened map `T` on the magnitude, and on the opposite rays as the shortened `3n−1` map; in coordinates `z = a+bω` it is the four-case rule eq:pair.
- **Hypotheses that matter:** none beyond the definitions (`ω² = −1−ω`, so `ω² ↔ (−1,−1)`).
- **Dependencies:** irreducibility of `X²+X+1` over `F_2`.
- **Paper proof strategy:** `3z+u ≡ z+u ≡ 0 (mod 2E)`; the other assertions are stated without proof (direct case checks).
- **Proof check:** All verified by hand: `u` commutes with `ω`-multiplication and conjugation (both preserve `2E` and permute the representatives), hence so does `F`; eq:pair follows from `u = 1, ω, ω²` ↔ `(odd,even), (even,odd), (odd,odd)`; on `−n` (n odd) `F(−n) = −(3n−1)/2`. No issue.
- **Lean:** `step` (`Entropy.lean:28`) *is* eq:pair by definition. `colored_branch_iff` (`Entropy.lean:451`): `colorMul c·x + colorCorrection c = 2y` (both coordinates) `↔ colorOf x = c ∧ step x = y`. `carryRotate_step` (`Symbolic.lean:380`): `step (−b, a−b) = carryRotatePoint (step (a,b))`, i.e. `ω`-equivariance. `twoColor_step_projection` (`Symbolic.lean:193`) with `step_axes_iff` (`Entropy.lean:264`) implies the action on the real axis but is not stated as such. Baseline has **no** conjugation equivariance, no explicit ray statements, and no ring `ℤ[ω]`/`F_4`/`u(z)` (so "eq:map = eq:pair" is definitional, not proved). In flux (`Weyl.lean`, imported by root at snapshot): `step_mulOmega` (:113), `step_conjPoint` (:119), `orbit_mulOmega`, `orbit_conjPoint`, `step_axis_one` (:228) `step (n,0) = (scalarStep 1 n, 0)`, `step_axis_omega` (:232), `step_axis_omegaSq` (:238), `step_axis_one_neg` (:245) `step (−n,0) = (−scalarStep (−1) n, 0)`; these state every assertion of this paragraph except the identification with `ℤ[ω]`.
- **Status:** Partial (baseline: eq:pair by definition and `ω`-equivariance only). In flux elsewhere: `Weyl.lean` would complete the coordinate statements.
- **Unlocks / leverage:** conjugation equivariance + axis lemmas (already drafted in `Weyl.lean`) are needed by the Weyl-orbit claims of line 203 and eq:local.

### lem:cert — Affine realization (lines 55–64)
- **Statement:** For `x,y ∈ E` and a colored word of length `k ≥ 1` with `s` nonzero symbols, weights `h_i = 3^{s−1−i}2^{j_i}` and carry `C = Σ h_i u_i`: `3^s x + C = 2^k y` holds iff `x` follows exactly that colored word and `F^k(x) = y`. In particular the starting residue class modulo `2^k E` is uniquely determined: `x ≡ −3^{−s}C (mod 2^k E)`.
- **Hypotheses that matter:** `x,y` integral (the proof only uses reduction mod `2E`, so it also works over `E_2`; the manuscript later uses that extension without stating it).
- **Dependencies:** eq:pair; `3` is a unit mod `2`.
- **Paper proof strategy:** Compose the affine branches; conversely reduce mod `2E` to read off the first symbol, divide by 2, induct on `k`.
- **Proof check:** Followed completely; `C = 3^{s'}v + 2C'` matches the weights (first symbol has `j=0`, later positions shift by one). Residue clause: `3^s` invertible mod `2^k`; converse direction ("such a residue makes the affine endpoint integral") is correct. No issue.
- **Lean:** `colored_affine_iff` (`Entropy.lean:533`): `coloredAffine w x y ↔ coloredFollows w x y`, where `coloredAffine w x y := colorScale w·x.i + (colorCarry w).i = 2^{w.length}·y.i` for `i=1,2` (`Entropy.lean:492`) and `coloredFollows` (`:497`) is the recursive "prescribed color at each step, endpoint `y`". `colored_follows_endpoint` (`:559`): `coloredFollows w x y → orbit x w.length = y`. `colorScale_eq` (`:470`): `colorScale w = 3^{colorOddCount w}`. That `colorCarry` is the manuscript's `Σ h_i u_i` with the stated weights: `colorCarry_partition` (`:593`), `colorMass_indexed` (`:887`), `colorIndexedTerms_get_ordinal` (`:922`, weight of the `i`-th position is `2^i·3^{s−1−#(nonzero before i)}`). The main equivalence is therefore a Lean theorem with the same hypotheses and conclusion. **Missing:** the "in particular" residue-class sentence has no declaration (it is a one-line corollary of `coloredAffine`); the empty word is allowed in Lean (harmless).
- **Status:** Partial (main equivalence is verified; only the residue-class sentence is unstated).
- **Unlocks / leverage:** Leverage lemma 3 (residue form) promotes this entry to Verified and is the first step of thm:lifts.

## Section "The colored-carry triangle theorem" (66–118)

### thm:triangle — Carry triangle and exact face classification (lines 71–90)
- **Statement:** Fix a binary itinerary with `s>0`, weights `h_i`, `H = Σh_i`, `D = 2^k − 3^s`. For each coloring, with `A,B,G` the sums of the weights colored `1, ω, ω²`: (1) there is a unique rational periodic candidate `z = ((A−G)+(B−G)ω)/D ∈ ℚ(ω)`; (2) candidates of different colorings are distinct; (3) every candidate lies in `Δ_w = conv{H/D, (H/D)ω, (H/D)ω²}`; (4) a candidate is an actual periodic point in `E` with the given itinerary iff `A ≡ B ≡ G (mod |D|)`; (5) vertices ↔ one color, relative interiors of edges ↔ two colors, interior ↔ three colors; (6) if a vertex or edge contains an actual periodic point then `D ∣ H`; (7) any actual periodic point on a line `ℝω^j` is a vertex of its own carry triangle.
- **Hypotheses that matter:** `s>0` (for `s=0` the triangle degenerates to `{0}`); `D ≠ 0` (automatic for `k ≥ 1`). "Periodic point … with the given itinerary" means a marked return `F^k z = z` along the word, not a primitive cycle.
- **Dependencies:** lem:cert; positivity of the weights; 2-adic valuations of the weights are strictly increasing.
- **Paper proof strategy:** Set `x=y` in eq:cert; barycentric coordinates `(A/H, B/H, G/H)`; distinctness and "disjoint nonempty subsets have different sums" from the smallest 2-adic valuation at the earliest differing position.
- **Proof check:** Followed completely. Integrality: `D ∣ A−G` and `D ∣ B−G` is eq:congruence. Boundary: one sum zero forces `D` to divide the other two, hence `H`. Axis: `B=G` with disjoint supports forces `B=G=0`. Wording nit: "an odd power of 3" should be "a power of 3 (an odd integer)". No mathematical issue. Numerically: for all 502 binary words with `s>0`, `k ≤ 8` (87,372 colorings, 198 integral) items (2), (4), (6), (7) hold with 0 mismatches, every integral candidate being iterated to confirm its colored itinerary and return; the counts implied by (5) were checked on all 2036 words with `k ≤ 10` (see cor:count).
- **Lean (baseline):** (1) `coloredRationalCandidate` (`Rational.lean:62`), `coloredRationalCandidate_closes` (`:66`), `coloredRationalCandidate_iff` (`:76`): for `w ≠ []`, `x : ℚ×ℚ` equals the candidate iff `D·x.i = C.i`. This is uniqueness of the solution of the fixed-point *affine equation*; it is not a statement that the candidate is a periodic point of a map on rational/2-adic points. (2) `coloredRationalCandidate_inj` (`:93`): same length, same `colorScale`, equal candidates ⇒ equal words; `colorCarry_inj` (`Entropy.lean:611`); `colorScale_eq_of_mask_eq` (`:1483`). (3) only algebraically: `colorBarycentric_nonneg` (`Rational.lean:122`), `colorBarycentric_total` (`:145`), `coloredRationalCandidate_barycentric` (`:158`), `coloredRationalCandidate_barycentric_unique` (`:211`) — no convex hull. (4) `colored_return_iff` (`Entropy.lean:650`), `colored_integral_return_iff` (`:659`), `colored_partition_return_iff` (`:672`): `(∃ x, coloredFollows w x x) ↔ D ∣ A−G ∧ D ∣ B−G`; `colored_partition_return_pairwise_iff` (`:1098`). (5) only as support ↔ sign of barycentric coordinates: `colorBarycentric_zero_iff` (`Rational.lean:130`), `colorBarycentric_pos_iff` (`:195`), `colored_return_full_support_iff_strict` (`Entropy.lean:1609`), `mem_integralInteriorPoints_iff_strict` (`:1642`). (6) `colorPartition_boundary_dvd` (`:747`). (7) `colored_return_axis_mass_zero` (`:774`): a return with `x.2=0` (resp. `x.1=0`, `x.1=x.2`) has the other two masses zero. **Missing in baseline:** the convex-geometric statements — membership in `conv{…}`, "vertex", "relative interior of an edge", "interior" as subsets of the plane.
- **Lean (in flux, in progress elsewhere):** `TriangleFaces.lean` (not imported by the root at snapshot, never compiled by me): `carryTriangle w := convexHull ℝ {three vertices}` in `ℝ×ℝ` (:506), `coloredRealCandidate_mem_carryTriangle` (:810), `coloredRealCandidate_eq_vertex_iff` (:817), `coloredRealCandidate_mem_openSegment_iff` (:846), `coloredRealCandidate_mem_interior_iff` (:859), `coloredRealCandidate_mem_frontier_iff` (:869), `coloredRealCandidate_{vertex,openEdge,interior}_iff_card` (:1002–1044), `return_frontier_dvd` (:1059), `return_axis_eq_vertex` (:1076), and a transport to `ℂ` via `eisPlane` with `eisOmega = −1/2 + (√3/2)i` (:1199–1369). As read, these state (3), (5), (6), (7) in convex-geometric form with hypothesis `0 < colorOddCount w`.
- **Status:** Partial (baseline: items 1, 2, 4, 6 and the algebraic core of 3, 5, 7 are Lean theorems; the convex-hull/face formulation is not). In progress elsewhere.
- **Unlocks / leverage:** the convex-face statement is being supplied by `TriangleFaces.lean`; once imported and audited, thm:triangle becomes Verified up to the encoding `ℚ(ω) ↔ ℚ×ℚ`.

### cor:count — Exact edge count (lines 92–105)
- **Statement:** With `M = |D|` and `Z_w = #{S ⊆ {0..s−1} : Σ_{i∈S} h_i ≡ 0 (mod M)}`: there are exactly three integral vertices if `M ∣ H` and none otherwise; the number of integral candidates in the open edges is `E_w = 3(Z_w − 2)` if `M ∣ H` and `0` otherwise; the interior count equals the number of ordered partitions of the weights into three nonempty subsets satisfying eq:congruence, and is divisible by six.
- **Hypotheses that matter:** `s>0`. Counts are of marked colorings (= distinct starting points for the fixed marked binary word, by thm:triangle), not of primitive cycles.
- **Dependencies:** thm:triangle (distinctness, face classification).
- **Paper proof strategy:** For each of the three color pairs, nonempty proper zero-residue subsets; free action of the six label permutations on full-support colorings.
- **Proof check:** Followed. If `M ∣ H`, a zero-residue subset has zero-residue complement, so `Z_w − 2` proper choices per pair; the three pairs give disjoint sets of points. `Z_w ≥ 2` when `M ∣ H`, so no truncation issue. Numerically: 2036 binary words (`k ≤ 10`), vertex/edge/interior counts all agree (0 mismatches).
- **Lean (baseline, `Entropy.lean`):** `colored_vertex_return_iff` (:970), `colored_edge_return_iff` (:944), `colored_boundary_return_all_dvd_iff` (:996); `integralFixedEdgePoints_card_zeroResidue` (:2135): for the *one* edge `{one, omega}` and `s>0`, `#points = if D ∣ H then #edgeZeroResidueChoices − 2 else 0`, where `edgeZeroResidueChoices` is a family of Boolean lists (`mem_edgeZeroResidueChoices_iff_weighted`, :2191); `integralRelabeledEdgePoints_card_zeroResidue` (:2354) and `integralRelabeledEdgePoints_disjoint` (:2363) for relabelings; `integralInteriorWords_six_dvd` (:1467), `integralInteriorPoints_six_dvd` (:1551), `colorMap_orbit_card` (:1261). **Missing in baseline:** the total `3(Z_w−2)` over the three edges, the vertex count `3`, `Z_w` as a count of index subsets, and the "ordered partitions" description of the interior count.
- **Lean (in flux, in progress elsewhere):** `EdgeCount.lean` (imported by root at snapshot): `maskWeight` (:223) `= 2^{pos_i}·3^{s−1−i}`, `maskDenom` (:240), `maskTotal` (:244), `maskZeroSubsets`/`maskZeroCount` (:282/:287, `Z_w` as subsets of `range s`), `edgeZeroResidueChoices_card` (:297), `integralVertexPoints_card` (:1087: `#support-1 points = if |D| ∣ H then 3 else 0`), `integralEdgePoints_card` (:1096: `#support-2 points = if |D| ∣ H then 3·(Z_w−2) else 0`), `integralInteriorClass_six_dvd` (:1105), `integralReturnPoints_card` (:1111), `integralEdgePoints_pairwise_disjoint` (:1010), `two_le_maskZeroCount` (:1074). `InteriorCount.lean` (not imported, still being written) targets the ordered-partition clause. Classes are defined by color-support size (1/2/3); the identification with geometric vertices/open edges/interior is thm:triangle (5).
- **Status:** Partial (baseline: single-edge count over Boolean choices, divisibility by six, vertex/edge criteria). In progress elsewhere.
- **Unlocks / leverage:** none needed beyond the in-progress files; after they are audited the only remaining link is support-size ↔ geometric face (`TriangleFaces.lean`).

### unlabeled running text near line 106 — generating-function forms of the counts (lines 106–110)
- **Statement:** `Z_w` is the coefficient of `X^0` in `Π_i (1+X^{h_i})` in `ℤ[X]/(X^M−1)`; the total number of integral colorings is the coefficient of `X^0Y^0` in `Π_i (X^{h_i}+Y^{h_i}+X^{−h_i}Y^{−h_i})` in the group ring of `(ℤ/M)^2`. These count marked words, not primitive cycles.
- **Hypotheses that matter:** `M = |D|`.
- **Dependencies:** cor:count, eq:congruence.
- **Paper proof strategy:** stated as a computational reformulation (no proof).
- **Proof check:** Correct: exponent `(A−G, B−G) mod M` vanishes iff eq:congruence. Verified numerically for all 2036 words with `k ≤ 10` (0 mismatches).
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** low; a `Finset.sum` over colorings filtered by the congruence already exists implicitly in `integralReturnWords` (in flux).

### cor:projection — Projection of a two-color cycle (lines 112–118)
- **Statement:** If a periodic point uses exactly two colors, then (after rotating the colors to `1, ω`) `π(a+bω) = a+b` maps it to a scalar periodic point of `T` with the same binary itinerary and value `H/D`. If `D>0`, this scalar periodic orbit is nontrivial (not the cycle `1 ↔ 2`). Consequence stated after the proof: absence of nontrivial positive scalar cycles would exclude every two-color periodic point with `D>0`; the converse and the exclusion itself are explicitly *not* claimed.
- **Hypotheses that matter:** exactly two nonzero colors occur; "periodic point" = marked return along the word.
- **Dependencies:** eq:pair, eq:point, rotation equivariance.
- **Paper proof strategy:** `π∘F = T∘π` on the branches `0, 1, ω`; projected value `(A+B)/D`; for `D>0` both coordinates are positive integers and stay positive, so the sum is never 1.
- **Proof check:** Followed; correct (both coordinates ≥ 1 gives sum ≥ 2 at every time).
- **Lean:** `twoColor_return_projection_any` (`Symbolic.lean:455`): if `coloredFollows w x x` and exactly two of the three nonzero colors occur in `w` (three cases), then `∃ m : ℤ, scalarColorFollows w m m ∧ scalarOrbit 1 m w.length = m ∧ colorDenom w·m = colorWeightSum w ∧ (0 < colorDenom w → ∀ i ≤ w.length, 1 < scalarOrbit 1 m i)`. Supporting: `twoColor_return_projection` (:295, unrotated case with `m = x.1+x.2` explicit), `twoColor_positive_return_nontrivial` (:311), `twoColor_step_projection` (:193), `carryRotate_follows` (:384). Difference from the manuscript: in the rotated cases `m` is existential (the statement does not record `m = π(rotated x)`), but `D·m = H` pins `m` uniquely and the unrotated theorem plus `carryRotate_follows` give the projection explicitly. Same hypotheses, same conclusion up to this encoding.
- **Status:** Verified.
- **Unlocks / leverage:** none needed.

## Section "Sector polarity and the obstruction to off-axis merging" (120–134)

### unlabeled running text near line 121 — P(z) = 2Re(z³) in coordinates (lines 121–125)
- **Statement:** `P(z) = 2 Re(z³)` equals `(2a−b)(a−2b)(a+b)` for `z = a+bω`; it is rotation invariant; the three positive sectors contain the positive scalar rays, the negative sectors the mirror rays; the neutral lines bisect adjacent rays.
- **Hypotheses that matter:** none.
- **Dependencies:** `ω³ = 1`.
- **Paper proof strategy:** asserted (direct expansion).
- **Proof check:** Identity verified by hand (`2Re(z·ω^{−j})`, `j = 0,1,2`, are `2a−b, 2b−a, −a−b`; their product is `2Re(z³)` by `cos θ·cos(θ−2π/3)·cos(θ+2π/3) = cos(3θ)/4`, and it equals `(2a−b)(a−2b)(a+b)`) and numerically on 2000 random integer points. `P(1,0)=2>0`, `P(−1,0)<0`. Correct.
- **Lean:** `cubicPolarity` (`Entropy.lean:290`) is *defined* as the product; the identity with `2Re(z³)` and rotation invariance are not stated.
- **Status:** Paper-only.
- **Unlocks / leverage:** low (cosmetic bridge; `eisPlane` in the in-flux `TriangleFaces.lean` would make it a one-line `ring` identity).

### thm:pol — Cubic polarity and invariant axes (lines 126–134)
- **Statement:** Under `F`, strict positive and strict negative polarity are each preserved; every nonzero neutral lattice point enters negative polarity in finitely many steps; each line `ℝω^j` is completely invariant (a lattice point maps into the line iff it already lies on it). Remark after the proof: hence no off-axis ancestor can merge into a scalar inverse fiber.
- **Hypotheses that matter:** lattice (integer) points.
- **Dependencies:** eq:pair.
- **Paper proof strategy:** Each linear factor `L` updates by `L/2` or `(3L+L(u))/2` with `|L(u)| ≤ 2`, so nonzero integer values keep their sign; neutral points are halved until odd and then one explicit step gives factors `(9b−1)/2, −1, (9b+1)/2`; axes are the zero sets of `a, b, a−b` with corrections of size ≤ 1.
- **Proof check:** Followed; correct (for `|L| ≥ 1`, `3|L| − 2 ≥ 1`; neutral case computed explicitly).
- **Lean:** `step_polarity` (`Entropy.lean:295`): `0 < P z → 0 < P (step z)` and `P z < 0 → P (step z) < 0`; `step_polarity_factors` (:275); `neutral_eventually_negative` (:403): `z ≠ (0,0) → P z = 0 → ∃ n, P (orbit z n) < 0`; `neutral_odd_step` (:327), `neutral_even_step` (:359); `step_axes_iff` (:264): `(step z).1 = 0 ↔ z.1 = 0`, `(step z).2 = 0 ↔ z.2 = 0`, `(step z).1 = (step z).2 ↔ z.1 = z.2`. Same hypotheses and conclusions, with `P` given by the product formula.
- **Status:** Verified.
- **Unlocks / leverage:** the *proof* also shows strict sign preservation of `a, b, a−b`; that is not a Lean statement and is leverage lemma 2.

## Section "Exact examples and finite enumeration" (136–175)

### unlabeled example near line 137 — the word 110 (line 137)
- **Statement:** For the word `110`: `h = (3,2)`, `H = 5`, `D = −1`; every coloring is integral, giving three vertices and six open-edge points; each two-color point projects, after rotation, to the scalar cycle containing `−5`.
- **Hypotheses that matter:** none.
- **Dependencies:** thm:triangle, cor:projection.
- **Paper proof strategy:** direct computation.
- **Proof check:** **Independently re-derived, exact agreement:** weights `(3,2)`, `H=5`, `D=−1`; all 9 colorings integral; 3 one-color, 6 two-color; each two-color point projects to `−5`; scalar orbit `−5 → −7 → −10 → −5`.
- **Lean:** none specific (follows from `colored_partition_return_iff` with `|D| = 1` and `twoColor_return_projection_any`, but not stated).
- **Status:** Paper-only.
- **Unlocks / leverage:** a `decide` example would suffice.

### unlabeled example near line 139 and fig:triangle — the word 11101010 (lines 139–156)
- **Statement:** For `11101010`: weights `(81,54,36,48,64)`, `H=283`, `D=13`; colors `(1,ω,ω,1,ω²)` give `(A,B,G) = (129,90,64)`, congruent mod 13, point `5+2ω`; the six color permutations give six integral interior candidates and there are no others among the `3^5` colorings; no boundary candidate since `13 ∤ 283`; `P(5,2) = 56 > 0`; `5+2ω` has exact period eight. Figure: the six points `(5,2), (3,−2), (2,5), (−2,3), (−3,−5), (−5,−3)`.
- **Hypotheses that matter:** none.
- **Dependencies:** thm:triangle, cor:count; exhaustive enumeration of 243 colorings; direct iteration.
- **Paper proof strategy:** computation.
- **Proof check:** **Independently re-derived, exact agreement on every number:** weights, `H`, `D`, `(129,90,64) ≡ 12 (mod 13)`, point `(5,2)`, `P = 56`, orbit `(5,2),(8,3),(12,5),(18,8),(9,4),(14,6),(7,3),(10,4)` of exact period 8, exactly 6 integral colorings of 243 (the six permutations), and the six points of the figure.
- **Lean:** none found for this word.
- **Status:** Conditional (on a finite enumeration of 243 colorings with no Lean certificate; reproduced independently here).
- **Unlocks / leverage:** a kernel-checked `decide`/`native_decide`-free enumeration of this one word would give a verified witness that three-color returns exist when `D ∤ H`.

### tab:counts — exact finite enumeration by color support (lines 158–175)
- **Statement:** For `(k,s) = (1,1), (2,1), (3,2), (5,3), (8,5), (11,7)`, enumerating all `C(k,s)·3^s` marked colored words, testing eq:congruence and iterating every integral candidate: `D = −1, 1, −1, 5, 13, −139`; words tested `3, 6, 27, 270, 13608, 721710`; one-color `3, 6, 9, 0, 0, 33`; two-color `0, 0, 18, 0, 0, 0`; three-color `0, 0, 0, 0, 96, 0`. Caption: the `(8,5)` cell has 48 positive-polarity and 48 negative-polarity marked points.
- **Hypotheses that matter:** counts include all starting positions and non-primitive words.
- **Dependencies:** eq:pair, eq:congruence; computer enumeration.
- **Paper proof strategy:** exhaustive enumeration.
- **Proof check:** **Independently re-derived with my own enumeration using eq:pair (every integral candidate iterated and its itinerary and return checked): exact agreement in every cell**, including `D`, the words-tested column, `9/18/0`, `0/0/0`, `0/0/96`, `33/0/0`, and the 48/48 polarity split; zero itinerary failures.
- **Lean:** none found (the general counting theorems of cor:count do not evaluate these cells).
- **Status:** Conditional (computer enumeration without Lean certificate; reproduced independently).
- **Unlocks / leverage:** low; the table is a sanity check of thm:triangle/cor:count.

## Section "Finite two-color lifts and their limits" (177–189)

### thm:lifts — Finite split lifts (lines 179–188)
- **Statement:** Fix the first `k` scalar steps of a positive integer `n`, with weights `h_i` and `s` odd steps. The splits `n = a+b` whose point `a+bω` evolves for these `k` steps using only the colors `0, 1, ω` are exactly the integers `a` with `a ≡ −3^{−s} Σ_{i∈S} h_i (mod 2^k)` for some subset `S` of the `s` odd positions; the `2^s` subsets give distinct residues; positive nondegenerate lifts are those with `1 ≤ a ≤ n−1`.
- **Hypotheses that matter:** the scalar itinerary is that of `n` itself.
- **Dependencies:** lem:cert (residue form), cor:projection, 2-adic valuations of the weights.
- **Paper proof strategy:** Color the positions in `S` by `1`, the rest by `ω`; integrality of the first coordinate plus integrality of the scalar endpoint gives the second; lem:cert; distinctness by smallest 2-adic valuation.
- **Proof check:** Followed; correct. Necessity uses that a lift without the third color projects to the scalar orbit, so its mask is the itinerary of `n`. Tested on 300 random `(n,k)` (set of surviving splits versus the predicted residue set, and distinctness of the `2^s` residues): 0 mismatches.
- **Lean:** none found (searched `split`, `lift`, `twoColor`; only the projection direction `twoColor_follows_projection`, `Symbolic.lean:228`, exists).
- **Status:** Paper-only.
- **Unlocks / leverage:** leverage lemma 3 (residue form of lem:cert + subset-sum injectivity mod `2^k`).

### unlabeled claim near line 189 — n = 27 and failure of "a lift always survives until the first drop" (line 189)
- **Statement:** The density `2^{s−k}` of admissible residue classes does not guarantee a split in `[1, n−1]`: for `n = 27`, the 26 positive splits reduce to two after 24 steps and to zero after 25 steps, while the scalar orbit first falls below 27 only at step 59. Hence "a nondegenerate two-color lift always survives until the first drop" is false.
- **Hypotheses that matter:** shortened map.
- **Dependencies:** the live-set recursion described in the text; computation.
- **Paper proof strategy:** explicit computation.
- **Proof check:** **Reproduced exactly** two ways (live-set recursion and direct iteration of `F` on all 26 splits): 26 → 2 after 24 steps → 0 after 25; first `T^i(27) < 27` at `i = 59`.
- **Lean:** none found.
- **Status:** Conditional (finite computation without Lean certificate; reproduced independently). The conclusion is a refutation of a strategy, not a positive theorem.
- **Unlocks / leverage:** a `decide` proof is feasible (26 points × 25 steps).

## Section "Period locking and critical fiber dimension" (191–763)

### unlabeled running text near line 193 — 2-adic coding of F (lines 193–195)
- **Statement:** On `E_2 = ℤ_2[ω]` with `d(z,z') = 2^{−min(v_2(a−a'), v_2(b−b'))}`, every inverse branch `g_u(y) = (2y−u)/m_u` (`m_0 = 1`, `m_u = 3` otherwise) maps `E_2` bijectively onto the residue class `u` mod `2E_2` and is a similarity of ratio `1/2`; hence the four-symbol itinerary map `Q` is an isometric bijection onto the one-sided full shift with the common-prefix metric and conjugates `F` to the shift.
- **Hypotheses that matter:** `2` inert in `ℤ[ω]`; common-prefix metric normalised as `2^{−(\text{common prefix length})}`.
- **Dependencies:** scalar parity coding (cited `bernstein`) as analogue only.
- **Paper proof strategy:** contraction/similarity of inverse branches.
- **Proof check:** Followed; correct (`3z = 2y − u ⇒ z ≡ u mod 2`; division by 3 is an isometry).
- **Lean:** none in baseline for `E_2`. Scalar analogue only: `scalar_parity_prefix_dvd` (`ParityCoding.lean:46`), `scalar_parity_injective` (`:93`). In flux: `RationalTransport.lean` defines `padicT` (:577) and `padicStep` (:716) on `ℤ_[2]` / `ℤ_[2]×ℤ_[2]` and their compatibility with rational points, but no isometry, bijection or conjugacy statement.
- **Status:** Paper-only.
- **Unlocks / leverage:** leverage lemma 3 gives the cylinder ↔ residue-class dictionary for integer points, which is the finite content of this claim.

### thm:periodlock — Period locking (lines 197–202)
- **Statement:** For an integer periodic point of `F`, its least period equals the least period of its binary itinerary.
- **Hypotheses that matter:** the point is in `E` (false for rational points, see the next example).
- **Dependencies:** eq:pair.
- **Paper proof strategy:** Along a common binary branch a strict order of corresponding integer coordinates is preserved (`2(y'−x') = 3(y−x) + δ_y − δ_x ≥ 1`); if the binary period `r` is a proper divisor of `k` and `F^r z ≠ z`, block iterates give a strictly monotone chain from `z` back to `z`.
- **Proof check:** Followed; correct (corrections in `{−1,0,1}`, integer gap ≥ 1 gives `3 − 2 ≥ 1`).
- **Lean:** `rational_period_lock` (`Period.lean:112`): for odd `q > 0`, `z : Point`, `k d` with `0 < d`, `numeratorOrbit q z (d·k) = z` and binary code `k`-periodic: `numeratorOrbit q z k = z ↔ q ∣ D·z.1 ∧ q ∣ D·z.2` with `D = 2^k − 3^{oddCount … k}`; `coordinate_block_return` (`:59`); `numeratorStep_one : numeratorStep 1 = step` (`Rational.lean:18`). At `q = 1` this gives: an integer point with some period `d·k` and `k`-periodic binary code satisfies `F^k z = z`. **Missing:** the statement about *least* periods (needs "the code of a `p`-periodic point is `p`-periodic" and "the least period divides every period").
- **Status:** Partial.
- **Unlocks / leverage:** leverage lemma 1 (least-period wrapper).

### unlabeled claim near line 203 (first sentence) — repeating a primitive binary word gives no new integral points (line 203)
- **Statement:** Repeating a primitive binary word introduces no new integral colored periodic points: an integer point returning along `w^d` already returns along `w`.
- **Hypotheses that matter:** integer points.
- **Dependencies:** thm:periodlock.
- **Paper proof strategy:** immediate corollary.
- **Proof check:** Correct: the infinite itinerary is `w^∞`, whose least period divides `|w|`.
- **Lean:** the core is `rational_period_lock` at `q = 1` (above); the corollary in terms of `coloredFollows (w^d) x x → coloredFollows w x x` is not stated.
- **Status:** Partial.
- **Unlocks / leverage:** leverage lemma 1.

### unlabeled claim near line 203 (second part) — six distinct Weyl-conjugate cycles (line 203)
- **Statement:** A Weyl permutation cannot induce a nontrivial time shift on an off-axis orbit: the signs of `a, b, a−b` are invariant, so the relative order of `2a−b, 2b−a, −a−b` is preserved along the orbit, and a permutation of these values preserving the order must be trivial. Hence every off-axis cycle has six distinct Weyl-conjugate cycles, even when starting points are forgotten.
- **Hypotheses that matter:** off-axis (all of `a, b, a−b` nonzero), so the three values are distinct.
- **Dependencies:** thm:pol (the sign preservation is in its *proof*, not its statement); `ω`- and conjugation-equivariance of `F`.
- **Paper proof strategy:** order-pattern invariant.
- **Proof check:** Followed; correct: pairwise differences of the three values are `3(a−b), 3b, 3a`, so the order pattern is determined by the signs of `a, b, a−b`, which are preserved; `S_3` acts faithfully on the three values.
- **Lean:** none in baseline: `step_axes_iff` gives only zero ↔ zero for `a, b, a−b`; `step_polarity_factors` gives signs of `2a−b, a−2b, a+b` (a different triple). In flux: `Weyl.lean` has equivariance (`step_mulOmega`, `step_conjPoint`, `coloredFollows_mulOmega`, `coloredFollows_conjPoint`) but, as read, no six-cycle statement.
- **Status:** Paper-only.
- **Unlocks / leverage:** leverage lemma 2.

### unlabeled example near line 207 — the rational point −(3+2ω)/5 (lines 206–209)
- **Statement:** The colors `1, ω` repeated give the rational point `−(3+2ω)/5` of period two with constant binary word, so the integer hypothesis in thm:periodlock is necessary.
- **Hypotheses that matter:** `F` extended to odd-denominator rationals.
- **Dependencies:** eq:point.
- **Paper proof strategy:** direct computation.
- **Proof check:** Reproduced: `D = 4 − 9 = −5`, `C = 3 + 2ω`; the point has period 2 with colors `1, ω` alternating and binary word `11…`.
- **Lean:** none in baseline. In flux: an `example` in `TriangleFaces.lean` evaluates `coloredRealCandidate [.one, .omega] = (−3/5, −2/5)` (candidate only, not the period-two dynamics).
- **Status:** Paper-only.
- **Unlocks / leverage:** `ratStep` (in-flux `RationalTransport.lean`) would allow a two-line verified example.

### thm:order — Rational block returns (lines 211–235)
- **Statement:** Let `z` be a periodic rational state with binary word `w` repeated, `|w| = k`, `s` ones, `A = 3^s`, `B = 2^k`, and `q` the least positive integer with `qz ∈ E`. For every `e ≥ 1`: `F^{ek} z = z ⟺ q ∣ B^e − A^e`. If `w` is the least binary period, the least full period is `k·ord_q(AB^{-1})` (order one for `q = 1`).
- **Hypotheses that matter:** `z` periodic; `q` odd (implicit: `z ∈ E_2`); `q` *reduced* (least); binary itinerary exactly `w^∞`.
- **Dependencies:** block affine identity (lem:cert over `E_2`), the integer-gap argument of thm:periodlock.
- **Paper proof strategy:** `B^e(F^{ek}z − z) = (A^e − B^e)z + C` with `C ∈ E`; minimality of `q` gives integrality of the difference iff `q ∣ B^e − A^e`; an integral nonzero difference would be strictly monotone along a periodic sequence.
- **Proof check:** Followed; correct. For numerators the gap argument reads `2Δ' = 3Δ + q(c_y − c_x)` with `q ∣ Δ ≠ 0`, so `|Δ| ≥ q` and the sign persists. Invertibility of `A` mod `q` follows from a returning multiple of `k`. Unstated: oddness of `q`; use of lem:cert on `E_2`. Tested on 4000 random rational periodic points: 0 mismatches for both the iff and the order formula.
- **Lean:** `rational_period_lock` (`Period.lean:112`, stated above) is the one-block case with a possibly non-reduced denominator: `F^k z = z ↔ q ∣ D·a ∧ q ∣ D·b`. **Missing:** (i) passage to `e` blocks (`oddCount` over `e·k` steps `= e·s`), (ii) reduced-denominator form `q ∣ B^e − A^e`, (iii) the least-period formula with `orderOf`.
- **Status:** Partial.
- **Unlocks / leverage:** leverage lemma 1.

### eq:local — local color counts and their S_3 decomposition (lines 237–257)
- **Statement:** Let `R_v(m)` count colorings of a marked binary word `v` whose carry lies in `mE`; `M_j = |B^j − A^j|`; for `m ∣ M_d`, `Q = M_d/m`, `e = ord_Q(AB^{-1})`: `R_{w^d}(m) = R_{w^e}(M_e/Q)`. In particular `R_{w^d}(M_d/M_1) = 3^s`; every surviving coloring repeats one block; for `s>0` these form one three-element orbit of monochromatic words and `(3^s − 3)/6` free `S_3`-orbits.
- **Hypotheses that matter:** `m ∣ M_d`; `A` invertible mod `Q` (holds since `Q ∣ B^d − A^d` and `Q` is odd).
- **Dependencies:** thm:order; lem:cert for odd-denominator rational points (unstated extension); thm:triangle distinctness.
- **Paper proof strategy:** the left test says the reduced denominator of the candidate divides `Q`; thm:order forces a return after `e` blocks; repetition does not change the candidate.
- **Proof check:** Followed; correct, given the (routine, verbatim) extension of lem:cert to `E_2`. Two-color words have trivial stabiliser in `S_3`, so the orbit count is right. Tested on 234 cases `(w,d,m)`: 0 mismatches.
- **Lean:** none found for `R_v(m)` or eq:local. Only ingredients: `rational_period_lock`, `colorMap_orbit_card` (`Entropy.lean:1261`, full-support words have six relabelings).
- **Status:** Paper-only.
- **Unlocks / leverage:** leverage lemmas 1 and 2; plus a statement of lem:cert for `numeratorStep`/`ratStep`.

### unlabeled paragraph near line 259 — "A check on local correlations" (lines 259–271)
- **Statement:** For `(k,s) = (8,5)`: `B−A = 13`, `B+A = 499`; among the 56 doubled binary words of type `(16,10)` eq:local predicts `56·3^5 = 13608` local hits mod 499 and exactly the 96 shorter integral hits mod `13·499`; subset enumeration confirms both and finds no joint hits among the other 7952 words. At `(19,12)` there are 1482 joint hits mod `23·311`, versus 510.98 predicted by conditional independence given the binary word and 510.89 when also conditioning on sorted color multiplicities; the discrepancy is unexplained.
- **Hypotheses that matter:** exhaustive enumeration.
- **Dependencies:** eq:local; computation.
- **Paper proof strategy:** computation and comparison to models (explicitly not a theorem).
- **Proof check:** **Reproduced exactly:** 56 doubled words, 13608 local hits, 96 joint hits, 7952 other words with 0 joint hits; `(19,12)`: 50388 words, `2^19 − 3^12 = −7153 = −23·311`, 1482 joint hits, model values 510.9822 and 510.8926.
- **Lean:** none found.
- **Status:** Conditional (computer enumeration; reproduced independently). The manuscript claims no theorem here.
- **Unlocks / leverage:** none.

### thm:fiberdim — Binary fiber dimension (lines 274–283)
- **Statement:** For an infinite binary word `w` with `s_k` ones before time `k`, the set `X_w ⊂ E_2` of states with binary itinerary `w` has Hausdorff dimension `d_w = liminf_k (s_k/k) log_2 3`. In particular `3^{s_k}/2^k` has lower logarithmic growth rate `(d_w − 1) log 2`.
- **Hypotheses that matter:** metric of line 194.
- **Dependencies:** the coding of lines 193–195; mass distribution principle (standard).
- **Paper proof strategy:** `3^{s_k}` cylinders of diameter `2^{−k}` for the upper bound; uniform measure on allowed choices and the mass distribution principle for the lower bound.
- **Proof check:** Followed; standard and correct (balls of the ultrametric are cylinders). The last sentence is pure algebra of logarithms.
- **Lean:** none in baseline (no Hausdorff measure/dimension is used anywhere). In flux (`CriticalDimension.lean`, imported by root at snapshot): `lowerExponent w := liminf ((oddCount w n)/n · logb 2 3)` (:62, explicitly "NOT a Hausdorff dimension claim") and `liminf_log_multiplier` (:329): `liminf (log(3^{s_n}/2^n)/n) = (lowerExponent w − 1)·log 2`, i.e. only the "in particular" sentence.
- **Status:** Paper-only (baseline). In flux elsewhere: the final growth-rate sentence only; the Hausdorff-dimension equality remains paper-only.
- **Unlocks / leverage:** low for the programme: only the liminf formula is used downstream (thm:subcritical, thm:growthdistortion).

### thm:subcritical — Subcritical fibers have only eventually periodic rational states (lines 285–297)
- **Statement:** If `d_w < 1`, every point of `X_w` with rational coordinates has an eventually periodic `F`-orbit. Thus an itinerary that is not eventually periodic and has `d_w < 1` contains no rational state; any non-eventually-periodic integer orbit has `d_w ≥ 1`.
- **Hypotheses that matter:** `d_w` is used only through the liminf formula; rational points of `E_2` have a common odd denominator.
- **Dependencies:** affine expansion; finiteness of bounded subsets of `q^{-1}E`.
- **Paper proof strategy:** record-minimum times of `S_k + ηk`; at those times `‖z_t‖_∞ ≤ e^{−ηt}‖z_0‖_∞ + 1/(2(1−e^{−η}))`; a bounded region of `q^{-1}E` is finite.
- **Proof check:** Followed; correct. `S_k + ηk` unbounded below for `η < (1−d_w) log 2`; at a record minimum of `S_j + ηj` one has `S_t − S_j ≤ −η(t−j)`; the correction sum is a geometric series.
- **Lean (baseline):** `Subcritical w := ∃ K > 0, ∀ C N, ∃ n ≥ N, C·(K+1)^n·3^{s_n} < (2K)^n` (`Entropy.lean:160`, via `adjusted`); `subcritical_eventuallyPeriodic` (`:251`): `Subcritical (code z) → EventuallyPeriodic z` for integer `z`; `bounded_error_returns` (`:164`); `rational_subcritical_repeat` (`Rational.lean:45`): for odd `q` and a numerator pair `z`, `Subcritical` of its code ⇒ `∃ i < j, numeratorOrbit q z i = numeratorOrbit q z j`. **Differences:** hypothesis is the integer-power predicate, not `d_w < 1`; rational points appear only as numerators with a fixed denominator; the "no rational state" sentence is not stated.
- **Lean (in flux, in progress elsewhere):** `CriticalDimension.lean`: `eventuallyPeriodic_of_lowerExponent_lt_one` (:291), `one_le_lowerExponent_of_not_eventuallyPeriodic` (:296), `rational_lowerExponent_repeat` (:303). `RationalTransport.lean`: `ratStep` on `ℚ×ℚ` (:281), `OddDen₂` (:273), `rational_point_subcritical_repeat` (:426), `no_rational_state_of_subcritical_aperiodic` (:459). `CriticalRational.lean`: `rational_point_lowerExponent_repeat` (:21), `no_rational_state_of_lowerExponent_lt_one_aperiodic` (:29), `one_le_lowerExponent_of_rational_no_repeat` (:40). As read, these state all three sentences with hypothesis `lowerExponent … < 1` for points of `ℚ×ℚ` with odd denominators.
- **Status:** Partial (baseline: discrete hypothesis, integer points and fixed-denominator numerators). In progress elsewhere.
- **Unlocks / leverage:** supplied by the in-flux files; no further lemma needed.

### unlabeled running text near line 298 — Haar-typical odd frequencies (line 298)
- **Statement:** For Haar-typical points of `E_2` the odd frequency is `3/4` and the fiber dimension `(3/4) log_2 3 > 1`; on a scalar axis the Haar frequency is `1/2` and the ambient fiber dimension `(1/2) log_2 3 < 1`; these measure statements do not apply to the countable Haar-null set of rational points; the scalar odd-frequency obstruction is classical (cited `monks`).
- **Hypotheses that matter:** Haar measure on `E_2` resp. `ℤ_2`.
- **Dependencies:** the conjugacy of lines 193–195 (Haar ↦ uniform Bernoulli measure), strong law of large numbers; citation `monks` for the classical scalar statement.
- **Paper proof strategy:** asserted without proof.
- **Proof check:** Standard and correct given the isometric conjugacy; `(3/4)·1.585 = 1.189`, `(1/2)·1.585 = 0.792`. No proof is given in the text.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none (context remark).

### unlabeled running text near line 300 — the Lean predicate is equivalent to d_w < 1 (lines 300–305)
- **Statement:** `∃ K > 0 ∀ C, N ∃ n ≥ N: C(K+1)^n 3^{s_n} < (2K)^n` holds iff `d_w < 1`; equality `d_w = 1` is handled by neither direction.
- **Hypotheses that matter:** none.
- **Dependencies:** definition of `d_w` as a liminf.
- **Paper proof strategy:** the logarithm of the ratio is `S_n + n log(1+1/K)`; choose the tilt below `(1−d_w) log 2`; conversely `C = 1` gives `d_w ≤ 1 − log_2(1+1/K)`.
- **Proof check:** Followed; correct in both directions.
- **Lean (baseline):** none (no real-valued `d_w` in baseline modules).
- **Lean (in flux, in progress elsewhere):** `CriticalDimension.lean`: `subcritical_iff_lowerExponent_lt_one` (:257): `Subcritical w ↔ lowerExponent w < 1`; `subcritical_iff_exists_frequently_adjusted_lt` (:273, the constant `C` is redundant); sharpness examples `fixed_K_boundary_can_fail` (:627), `fixed_K_boundary_can_hold` (:693), `not_subcritical_criticalWord` (:465). As read, this is exactly the claim.
- **Status:** Paper-only (baseline). In progress elsewhere; would be Verified once that file is confirmed by the build and axiom audit.
- **Unlocks / leverage:** converts every `Subcritical` theorem to the manuscript hypothesis.

### thm:growthdistortion — Actual growth on distinct rational lattice trajectories (lines 307–324)
- **Statement:** Let `z_i = (a_i + b_i ω)/q` be a rational trajectory with fixed positive odd `q`, `R_i = max(|a_i|,|b_i|)`, `M_N = 3^{s_N}/2^N`. If the first `N` input states are distinct and all `N+1` states are nonzero, and `B` is the number of inputs of radius `< q`, then `|log(R_N/R_0) − log M_N| ≤ 2√2·q·√N + B·log(3q)` with `B ≤ (2q−1)² − 1`. In particular every non-eventually-periodic rational trajectory has `liminf_N log‖z_N‖_∞/N = (d_w − 1) log 2` (and the analogous limsup with the upper exponent).
- **Hypotheses that matter:** distinctness of the first `N` inputs; all states nonzero (the fixed point `−1` shows the bound fails without distinctness).
- **Dependencies:** thm:fiberdim only through the liminf identity.
- **Paper proof strategy:** per-step bound `3R_i − q ≤ 2R_{i+1} ≤ 3R_i + q`; log discrepancy `≤ q/(2R_i)` if `R_i ≥ q`, else `≤ log(3q)`; packing: the `j`-th smallest radius satisfies `j ≤ 8r_j²`, so `Σ 1/R_i ≤ 4√(2N)`.
- **Proof check:** Every step followed and re-derived: `−log(1−u) ≤ 1.5u` for `u ≤ 1/3`; small-radius ratio lies in `[1/(3q), 3q]`; `(2r+1)² − 1 ≤ 8r²` for `r ≥ 1`; `Σ_{j≤N} √8/√j ≤ 4√(2N)`. Correct.
- **Lean:** none found for the two-sided bound or the packing estimate. Only one-sided one-step bounds: `step_height` (`Entropy.lean:75`), `numerator_height` (`Rational.lean:35`): `2·height(next) ≤ multiplier·height + |q|`.
- **Status:** Paper-only.
- **Unlocks / leverage:** leverage lemma 5 (two-sided step bound + packing) gives the finite inequality; the liminf consequence then needs only `liminf_log_multiplier` (in flux).

### cor:criticalscarcity — Scarcity of low-surplus scalar prefixes (lines 326–340)
- **Statement:** Let `x_0,…,x_N` be distinct positive integer states of `T`, `M_i = 3^{s_i}/2^i`, `C = 64/27`. Then `x_0 M_i ≤ x_i ≤ C x_0 M_i (i+1)^{1/9}` for all `0 ≤ i ≤ N`; hence `max_{i≤N} M_i ≥ (N+1)^{8/9}/(C x_0)` and `#{i ≤ N : M_i ≤ A} ≤ C x_0 A (N+1)^{1/9}` for every `A > 0`; for a nonperiodic positive integer orbit and `0 ≤ β < 8/9`, the indices with `s_i log_2 3 − i ≤ β log_2(i+1)` have density zero. The text states that these proofs are not kernel-verified.
- **Hypotheses that matter:** distinct positive integers; `q = 1`.
- **Dependencies:** product formula `x_i = x_0 M_i Π(1+1/(3x_j))`; Bernoulli's inequality.
- **Paper proof strategy:** after the first odd step all states are units mod 3; the `j`-th distinct odd 3-unit is `≥ 3j−2`; `(1+1/(3u_j))^9 ≤ (3u_j+1)/(3u_j−8) ≤ (j−1)/(j−2)` telescopes; three omitted factors `≤ 4/3`.
- **Proof check:** Every step re-derived: Bernoulli applies since `1/(3u+1) ≤ 1` and `3u > 8` for `j ≥ 3` (`u_j ≥ 7`); `(9j−5)(j−2) ≤ (9j−14)(j−1)` (difference 4), also checked numerically for `j = 3..2000`; `(4/3)^3 = 64/27`. Correct.
- **Lean:** none found (`FiniteHeight.distinct_odd_rank_square` is a different inequality; the manuscript itself says not kernel-verified).
- **Status:** Paper-only.
- **Unlocks / leverage:** self-contained finite inequality; a good candidate for formalization (rational arithmetic only, as the ninth-power form avoids real roots).

### thm:sparse — Counting by shifted endpoints (lines 351–384)
- **Statement:** For positive odd `q`, integer `Q ≥ q`, `h ≥ 0`, and a set `S` of integers with `|x| < Q·32^h` on which `T_q^{5h}` is injective: `|S| ≤ 4Q·27^h + 2Q·29^h`. Consequently, for the set of inputs of any finite segment without repeated inputs, or any finite set of periodic points, `Σ_{x∈S, |x|≥Q} 1/|x| ≤ 1824` (no size cutoff).
- **Hypotheses that matter:** `q` odd; injectivity of the `5h`-step shift.
- **Dependencies:** affine bound `2^k|T_q^k x| + q ≤ 3^s(|x| + 2^k q)`.
- **Paper proof strategy:** split parity words of length `5h` by `s ≤ 3h` (outputs in a box of radius `2Q·27^h`, injectivity) and `s > 3h` (weight `3^s 2^{k−s} ≥ 108^h` against total `5^k`); shells with ratio `29/32`.
- **Proof check:** Re-derived: `2Q` starts per word; `3125/108 = 28.94 ≤ 29`; shell contribution `(108·27^h + 58·29^h + 5(h+1))/32^h ≤ 171(29/32)^h`; `171·32/3 = 1824`. Correct.
- **Lean:** `scalar_sparse` (`Sparsity.lean:161`): `q % 2 = 1`, `|q| ≤ Q`, `∀ x ∈ s, |x| < Q·32^h`, `InjOn (scalarOrbit q · (5h)) s` ⇒ `#s ≤ 4·Q·27^h + 2·Q·29^h` — exactly the first display (also for negative odd `q`). `scalar_affine_bound` (:99), `box_mass` (:76), `tree_mass` (:34). `ShiftBound q s := ∀ k, ∃ t, #(s \ t) ≤ k ∧ InjOn (scalarOrbit q · k) t` (`Precision.lean:13`); `segment_shift` (:28): the inputs of a segment without repeats satisfy `ShiftBound`; `shell_count` (:51); `reciprocal_bound` (:88): `ShiftBound q s`, all `|x| ≥ Q` ⇒ `Σ 1/|x| ≤ 1824`. So the counting bound and eq:tail for segments are Lean theorems. **Missing:** eq:tail for "any finite set of periodic points" — there is no lemma that such a set satisfies `ShiftBound` (searched all uses of `ShiftBound`).
- **Status:** Partial.
- **Unlocks / leverage:** leverage lemma 4.

### cor:uniform — Uniform scalar distortion (lines 386–412)
- **Statement:** With `x_i = T_q^i x`, `M_n = 3^{s_n}/2^n`, `W_q(x) = max(q,|x|)`: if `x_0,…,x_{n−1}` are distinct then `W_q(x_n) ≤ 2^{3652q+1} W_q(x) M_n`. For every nonrepeating orbit, `M_n → ∞` and `|x_n|/M_n` converges to a finite strictly positive limit.
- **Hypotheses that matter:** `q` positive odd; distinctness.
- **Dependencies:** thm:sparse eq:tail.
- **Paper proof strategy:** `2W(x_{i+1}) ≤ m_i W(x_i) + q`, product of `(1+t_i)` with `Σ t_i ≤ 1826q`, `1+t ≤ 2^{2t}`; for the limit, absolute summability of `log(1+q/(3x_i))` by eq:tail.
- **Proof check:** Re-derived: at most `2q−1` inputs with `|x| < q`; `Σ t_i ≤ 2q + 1824q`; `|log(1+u)| ≤ 1.5|u|` for `|u| ≤ 1/3`; inputs are nonzero on a nonrepeating orbit. Correct.
- **Lean:** `scalar_distortion` (`Contraction.lean:111`): `InjOn (scalarOrbit q x) (range n)` ⇒ `2^n·W q (x_n) ≤ 3^{visits q x n}·W q x·2^{3652|q|+1}` — exactly the displayed inequality. `cost_sum` (:20, `Σ cost ≤ 1826|q|`), `dyadic_product` (:56), `W_step` (:91). `scalar_escape_multiplier` (:162): `¬ScalarEventuallyPeriodic q x → ∀ C, ∃ N, ∀ n ≥ N, C·2^n < 3^{visits q x n}`, i.e. `M_n → ∞`. **Missing:** convergence of `|x_n|/M_n` to a finite positive limit (no `Tendsto` statement).
- **Status:** Partial.
- **Unlocks / leverage:** the limit needs `reciprocal_bound` plus a real-analysis wrapper (absolutely convergent product); medium effort, used by the summability corollary only through the inequality already verified.

### unlabeled bound near line 420 — effective bound for high positive inputs (lines 414–465)
- **Statement:** For `T = T_1`, let `F` send an odd input to the odd part of `3x+1`, and let `S` consist of odd positive integers coprime to 3 above `L = 3·2^123`, such that `F` maps `S` injectively into itself or `S` is a finite segment of consecutive distinct odd returns. Then `Σ_{x∈S} log(1+1/(3x)) < 0.014167`. In particular a distinct positive segment with these odd inputs and `2^n ≥ 1.0144·3^{s_n}` drops strictly. The text adds that nothing forces this hypothesis.
- **Hypotheses that matter:** all odd inputs above `3·2^123` and coprime to 3; injectivity or distinct segment.
- **Dependencies:** exact computation `experiments/merged_budget.py` (`Σ_{k=123}^{512} D_k/(9·2^k) < 0.014166564541`); tail estimate.
- **Paper proof strategy:** shell-by-shell injection below `X/2`, prefix tests, cut at `h = 20`, residues modulo `3m·2^{k+1−h}` with charge 2 or 3 per group, dynamic programme over remaining bits; analytic tail for `k > 512`.
- **Proof check:** I followed the argument step by step and found no flaw, and re-derived the arithmetic: `3.0001^6309 < 2^10000`; `(4/3)(5/3)^{−0.6309} = 0.96599 ≤ 0.967`; tail `Σ_{k≥513}(10/27)·0.967^k = 3.748897·10^{−7}`; discards `(K+2)/(9·2^{K−1}) ≈ 2.6·10^{−36}`; total `0.014166939431 < 0.014167`; `1/(1−0.014167) = 1.01437 ≤ 1.0144`. I re-ran `experiments/merged_budget.py` (read-only): output identical to the stored results (finite part `14166564541·10^{−12}`). I did **not** audit the script line by line against the text, so the finite sum is taken on trust in the script.
- **Lean:** `merged_endpoint_window` (`MergedEndpoint.lean:9`) and `merged_endpoint_card` (`:18`) formalize only the no-wrap residue step for a fixed multiplier; the dynamical injectivity, the enumeration and the bound itself are not in Lean.
- **Status:** Conditional (on the computation `experiments/merged_budget.py`, not verified in the repo by Lean).
- **Unlocks / leverage:** not elementary; would need a verified certificate checker for `D_k`.

### unlabeled bound near line 473 — shared progression inside a cycle window (lines 467–491)
- **Statement:** For a nontrivial primitive positive cycle of `T_1` with minimum `m`, length `n`, odd count `s`: under the external premise `m ≥ 2^71`, the argument and certificate in `research/Shared-lifts.md` / `experiments/shared_lifts.py` give `0 < 2^71 (n ln 2 − s ln 3)/n < 0.1243`. Counting step: inputs sharing a 56-bit parity prefix with `a` odd steps form a progression `x_0 + 2^56 q` with time-56 states `y_0 + 3^a q`; with at most `U` consecutive lifts and a weight bound `f` for the remaining 14 steps depending on the residue mod `2^14`, the suffix weight for the prefix is at most `max_{z mod 2^14, e mod 3} Σ_{0≤q<U, q≢e (3)} f(z + 3^a q)`. The calculation still admits the count pair `(114208327604, 72057431991)` and requires `m < 2343·2^60` for it; it has no Lean certificate.
- **Hypotheses that matter:** external premise `m ≥ 2^71` (computational verification of the conjecture below `2^71`, Bařina); the certificate script.
- **Dependencies:** external computation (Bařina); `shared_lifts.py`; `Shared-lifts.md`.
- **Paper proof strategy:** residue counting with one forbidden class mod 3 (cycles avoid multiples of 3), combined with a cost summed over cyclic rotations (in the note).
- **Proof check:** The counting step in the text is correct (`T^56(x_0 + 2^56 q) = T^56(x_0) + 3^a q`; `2^56 ≡ 1 mod 3` so exactly one class of `q` is forbidden). I checked that the pair `(114208327604, 72057431991)` has `2^71·gap/n = 0.113934 < 0.1243`, consistent with "still admits". The constant `2343·2^60` matches `experiments/shared_lifts_results.txt` but comes from a different row of the note; the displayed `0.1243` alone would give ≈`2234·2^60` — a presentation mismatch, not an error. The note's full argument and `shared_lifts.py` were **not** audited or re-run.
- **Lean:** none for this bound (the manuscript says so).
- **Status:** Conditional (on the external verification below `2^71` and on `experiments/shared_lifts.py` / `research/Shared-lifts.md`).
- **Unlocks / leverage:** none elementary.

### unlabeled claim near line 493 — even-charge identities (lines 493–497)
- **Statement:** In the coordinate `x+1` the cleared carry starts at `A_0 = 0` and updates to `3A_j` on odd inputs and `A_j + 2^j` on even inputs; hence `A_j/3^{s_j}` is nondecreasing, and exact return forces `A_n = (2^n − 3^s)(x+1)`. "These identities and the cross-multiplied prefix inequality are formalized in `EvenCharge.lean`."
- **Hypotheses that matter:** scalar map `T_1`.
- **Dependencies:** none.
- **Paper proof strategy:** direct recursion.
- **Proof check:** Correct.
- **Lean:** `evenCharge` (`EvenCharge.lean:7`, the stated recursion), `evenCharge_eq` (:12): `evenCharge w n = C w n + D w n`; `evenCharge_prefix` (:21): `k ≤ n → 3^{s_n}·evenCharge w k ≤ 3^{s_k}·evenCharge w n`; `cycle_evenCharge` (:31): `Realizes w x n → evenCharge w n = D w n·(x+1)`; `evenCharge_endpoint` (:86): `2^n(x_n + 1) = 3^{s_n}(x+1) + evenCharge w n` along the itinerary. These are exactly the three assertions.
- **Status:** Verified.
- **Unlocks / leverage:** none needed.

### unlabeled claim near line 501 — ordering before the first possible failure of coefficient descent (lines 499–523)
- **Statement:** With `X = 28·10^18`, `B = 10439860591`: on a segment of the positive shortened map all of whose states are `≥ X`, every pair fewer than `B` steps apart has distance `> 2680000000`, and their order agrees with the homogeneous multiplier. Ingredients: `2(4T_1(x)+1) = 3^{x mod 2}(4x+2)`, so for a subpath `y → z` with `k` steps and `t` odd inputs `ln((z+1/4)/(y+1/4)) = t ln 3 − k ln 2 + H` with `0 < H < k/(4X)`; `L = (630138897, 397573379)`, `U = (9809721694, 6189245291)` have determinant one and bracket `log_3 2`; the absolute homogeneous log gaps of `L, U` times `X` exceed `2963000000` and `2680000000`.
- **Hypotheses that matter:** all states of the segment `≥ X`.
- **Dependencies:** continued-fraction data for `log_3 2` (the two vectors); elementary estimates.
- **Paper proof strategy:** telescoped quarter-shift product; unimodular cone decomposition of step-count vectors; subtract the correction `k/(4X)`.
- **Proof check:** Re-derived numerically with high precision: `det(L,U) = 1`; slopes bracket `log_3 2`; `gap(L)·X = 2963617676.09`, `|gap(U)|·X = 2680170167.11`; contraction with `a = 1`: `2963617676.09 − 630138897/4 = 2806082951.8`; with `a ≥ 2`: `2·2963617676.09 − B/4 = 3317270204.4`; all exceed `2680000000`; `z ≥ X` converts log gaps to distances. The branch identity checked for `|x| ≤ 1000`. Correct.
- **Lean:** `QuarterShift.step` (`QuarterShift.lean:8`): `x % 2 = digit a → 2(4·scalarStep 1 x + 1) = multiplier a·(4x+2)`; `QuarterShift.telescope` (:16): `2^n(4x_n+1)·Π(4x_i+1) = 3^{s_n}(4x+1)·Π(4x_i+2)`. These are the "branch identity and cleared product" the text says are formalized. The spacing/ordering estimates and the vectors `L, U` are not in Lean (the text says so).
- **Status:** Partial.
- **Unlocks / leverage:** the remaining estimates are finite rational inequalities plus two logarithm enclosures; formalizable with interval bounds on `log 2`, `log 3`.

### unlabeled claims near line 525 — consequences at the first failure length (lines 525–536)
- **Statement:** (a) A first coefficient contraction failing to drop from a start `≥ X` requires at least `B` shortened steps, and at length `B` the only possible counts are `L+U`. (b) The weighted argument in `research/Open-prefix.md` restricts the displacement there to `[0, 1120000000)` and gives `2^71(n ln 2 − s ln 3)/n < 0.12207` on any nonempty segment staying at or above `2075·2^60` and ending at least as high as it started; repeated inputs are handled by removing closed laps. Neither argument forces a coefficient contraction on every orbit.
- **Hypotheses that matter:** start `≥ X`; for (b) the floor `2075·2^60`.
- **Dependencies:** previous entry for (a); `research/Open-prefix.md` and `experiments/open_prefix.py` for (b).
- **Paper proof strategy:** (a) from the ordering claim (states before the first contraction are `≥ x ≥ X`); (b) cited note.
- **Proof check:** (a) verified: before the first contraction `x_i ≥ x M_i ≥ x`; for `k < B` order agrees with the multiplier; at `k = B` the only integer vector in the open cone is `L+U`, and vectors outside it have gap far above `B/(4X)`. At `L+U` the gap is `1.01·10^{−11} < B/(4X) = 9.3·10^{−11}`, so a drop is indeed not forced there. (b) the note and its script were only skimmed, **not** audited or re-run.
- **Lean:** none for these statements.
- **Status:** Conditional (on `research/Open-prefix.md` / `experiments/open_prefix.py`; part (a) alone is paper-only and checked).
- **Unlocks / leverage:** none elementary.

### unlabeled claim near line 543 — every 246 consecutive states exceed 5x (lines 538–553)
- **Statement:** For `x ≥ X` and `(n,s) = (10439860591, 6586818670)`: if the first coefficient contraction is at `n` and fails to drop, then every 246 consecutive states among `x_1,…,x_n` include a state `> 5x`; hence at least 42,438,457 distinct indices exceed the threshold.
- **Hypotheses that matter:** the bound `x < 120.23·2^60` from `Open-prefix.md`; the enumeration in `experiments/endpoint_excursions.cpp` (at most 120 forward and 124 backward steps within `[a, 5a]` from a minimum `a ∈ [X, 605·2^60)` among units mod 3).
- **Dependencies:** `research/Open-prefix.md`; `experiments/endpoint_excursions.cpp`.
- **Paper proof strategy:** a block staying `≤ 5x` has a minimum `a`, and the enumeration bounds how long the orbit can stay in `[a, 5a]` on each side.
- **Proof check:** The reduction is correct: `x_0` must be odd (an even first step is an immediate dropping contraction), so `x_1,…` are units mod 3; states before the contraction are `≥ x ≥ X`; `5·120.23 < 605`; `120 + 124 + 1 = 245 < 246`; `⌊10439860591/246⌋ = 42438457`. The enumeration itself and the bound `120.23·2^60` were **not** re-run or audited.
- **Lean:** none.
- **Status:** Conditional (on `experiments/endpoint_excursions.cpp` and `research/Open-prefix.md`).
- **Unlocks / leverage:** none elementary.

### unlabeled claim near line 555 — displacement is determined by the carry modulo P³ (lines 555–566)
- **Statement:** With `e = x_n − x`, `D = 2^n − 3^s`, forward carry `C`: `C = Dx + 2^n e`; the displacement is unique given `C` modulo any odd divisor of `D` wider than its interval ("as formalized in `EndpointDefect.lean`"); for `P = 79·1153·5821007` each prime divides `D` exactly once, so `C mod P³` determines `e mod P`, then `x mod P²`, enough for both ranges. The converse fails: the construction in `research/Endpoint-defect.md` satisfies the carry equation modulo `P³·2^245·3^43` and the excursion frequency, agrees with the prescribed start through 245 steps but takes the wrong branch at step 246.
- **Hypotheses that matter:** `e ∈ [0, 1120000000)`, `x < 120.23·2^60` (from the previous entries).
- **Dependencies:** previous entries; arithmetic of `D mod p²`; `research/Endpoint-defect.md` for the counter-construction.
- **Paper proof strategy:** reduce `C = Dx + 2^n e` modulo `P`, then divide by `P`.
- **Proof check:** Verified by modular exponentiation: 79, 1153, 5821007 are prime and each divides `2^n − 3^s` exactly once; `P = 530218064609 > 1.12·10^9`; `P² ≈ 2.8·10^23 > 120.23·2^60`; so `e` and then `x` are determined. The counter-construction of `Endpoint-defect.md` was **not** audited.
- **Lean:** `carry_displacement` (`EndpointDefect.lean:7`): along the itinerary, `C w k = D w k·x + 2^k·(scalarOrbit 1 x k − x)`; `displacement_unique` (:27): `m = 2r+1`, `m ∣ d`, `m ∣ (d·x + 2^k e) − (d·y + 2^k f)`, `e − f < m`, `f − e < m` ⇒ `e = f`. These match the sentence "as formalized". The specific primes, the two-stage determination of `x`, and the failing converse are not in Lean (`5821007` occurs in no `.lean` file).
- **Status:** Partial (the general displacement lemma is verified; the instance and the counter-construction are paper/computation).
- **Unlocks / leverage:** the divisibility facts `p ‖ 2^n − 3^s` are single modular-exponentiation certificates.

### unlabeled claim near line 568 — "How much agreement suffices?" (lines 568–586)
- **Statement:** At these counts, with `X = 28·10^18`, `K = (n+s+1)/9`, `x ≥ X`, `e ≥ 0`, `y = x+e`, filtering candidates by `Dx + 2^n e < K·2^n` and the congruence mod `P³`: agreement for `k` forward steps from `x` and `d` inverse steps from `y` with `b` odd inversions gives `2^k 3^b ∣ C − Dx − 2^n e`; `C < K·2^n`; since `2^86·K < P³`, agreement with `2^k 3^b ≥ 2^{n−86}` forces equality; if the inverse segment ends at `z` and stays `≥ X` then `2^d/3^b ≤ (z/y)/(1 − n/(3X))`, so `z ≤ 5y` and `n−k−d ≤ 83` suffice; no such cut has been forced. `research/Precision-budget.md` gives the target filter and a false match with 7,316,841,831 genuine inverse steps. "The general implication from bounded congruence to realization is formalized in `InverseLift.lean`."
- **Hypotheses that matter:** the filter bounds; `P³`-congruence.
- **Dependencies:** carry expansion; `research/Precision-budget.md` / `experiments/precision_budget.py` for the false match.
- **Paper proof strategy:** bound `C/3^s` termwise (each odd position `≤ 1/3`, `≤ 2/9` if preceded by an odd position, at least `2s−n−1` adjacencies); modulus larger than both sides forces equality.
- **Proof check:** Re-derived. Divisibility: splitting the word into forward block, middle, inverse block gives `C + 3^s x − 2^n y = 2^k 3^b(3^{s_2}x_k + C_2 − 2^{n−k−d}z')`. Carry bound: each term of `C/3^s` is `(1/3)/M_j ≤ 1/3` because every proper prefix is expanding before the first coefficient contraction (this uses the standing scenario "first contraction at `n`"), and `≤ 2/9` after an adjacent odd position; adjacencies `≥ s − (n−s+1) = 2s−n−1 = 2733776748`; so `C/3^s ≤ s/3 − (2s−n−1)/9 = (n+s+1)/9 = K` and `3^s < 2^n` gives `C < K·2^n`. `K = 1891853251.33`; `2^86·K/P³ = 0.98198 < 1` (fails at `2^87`). Cut: `2^k 3^b ≥ 2^{n−83}·3^b/2^d ≥ 2^{n−83}(1 − n/(3X))/5 ≥ 2^{n−86}` when `z ≤ 5y`. The false match of `Precision-budget.md` was **not** re-run or audited.
- **Lean:** `ResonantClosure.bounded_displacement_realizes` (`InverseLift.lean:53`): `0 ≤ C w n < m`, `0 ≤ D w n·x + 2^n e < m`, `m ∣ C w n − (D w n·x + 2^n e)` ⇒ `x` follows `w` for `n` steps and `scalarOrbit 1 x n = x + e`. This matches the sentence about `InverseLift.lean`. The bound `C < K·2^n`, the inequality `2^86 K < P³` and the false match are not in Lean.
- **Status:** Partial (the general implication is verified; the instance bounds are paper arithmetic; the false match is conditional on `precision_budget.py`).
- **Unlocks / leverage:** `C < K·2^n` is an elementary induction on the word (adjacent odd positions), a self-contained formalization target.

### eq:entropycount — a sharper exponent for the visit count (lines 588–609)
- **Statement:** With `ρ = log_3 2` and `α = −ρ log_2 ρ − (1−ρ) log_2(1−ρ) ≈ 0.949956`: for a distinct segment, a nonrepeating orbit, or the union of all periodic points of `T_q`, the number `N_j` of distinct inputs of magnitude below `q·2^j` satisfies `N_j = O(q·2^{αj}/√(j+1))` with an absolute constant.
- **Hypotheses that matter:** fixed positive odd `q`.
- **Dependencies:** affine bound of thm:sparse; Stirling bounds for binomial coefficients.
- **Paper proof strategy:** shift by `j` steps; words with at most `⌊ρ(j−2)⌋` ones land in the box of radius `q·2^{j−1}`, giving `N_j ≤ N_{j−1} + j + 2q·Σ_{s>⌊ρ(j−2)⌋} C(j,s)`; the binomial tail is dominated by its first term.
- **Proof check:** Followed: `|T_q^j x| < 2q·3^s ≤ q·2^{j−1}` when `3^s ≤ 2^{j−2}`; tail ratio `(j−s)/(s+1) → (1−ρ)/ρ = 0.585 < 1`; `N_1 ≤ 4q`; `α = 0.94995553` recomputed. Correct. The constant is not made explicit.
- **Lean:** none found for `N_j` or the entropy exponent. Only the ingredient `scalar_affine_bound` (`Sparsity.lean:99`); the header of `VisitPacking.lean` says the entropy and random-walk estimates are on paper.
- **Status:** Paper-only.
- **Unlocks / leverage:** the recurrence `N_j ≤ N_{j−1} + j + 2q·Σ C(j,s)` is a finite combinatorial statement provable from `scalar_affine_bound` exactly as `scalar_sparse`; the asymptotic evaluation needs Stirling.

### eq:bridge — intermediate drops and the endpoint exponent (lines 611–665)
- **Statement:** `N_j = O(q·2^{αj}(1+log j)²/j^{3/2})` for `j ≥ 2`.
- **Hypotheses that matter:** as for eq:entropycount.
- **Dependencies:** eq:entropycount; optional stopping for a bounded walk; binomial mode bound.
- **Paper proof strategy:** with `D = ⌈4 log_2 j⌉`, discard starts that visit the box of radius `q·2^{j−D}` (cost `j·N_{j−D}`); the remaining words satisfy a terminal condition and a one-sided path condition `s_t − ρt ≥ −ρ(D+1)`; a ballot-type estimate `O((b+1)/√l)` on the first and (reversed) last thirds and a mode bound on the middle third give probability `O((H+1)(H+z+1)j^{−3/2})`; convert to word counts with `2^{−αj}(ρ/(1−ρ))^z` and sum a geometric tail.
- **Proof check:** Followed step by step: `|x_t| < 2q·2^{j−t}3^{s_t}`; `j·N_{j−D} = O(q·2^{αj} j^{1−4α})` with `1−4α < −3/2`; optional stopping identities (`E Y = 0`, `E Y² = v·E τ`, overshoot ≤ 1) and the two exit bounds; independence of the three blocks; word probability; summation over `z`. No flaw found. Constants implicit.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** not elementary (martingale/Stirling); the path restriction itself is a consequence of `scalar_affine_bound`.

### unlabeled corollary near line 667 — Summability at the entropy exponent (lines 667–687)
- **Statement:** For any nonrepeating scalar orbit of fixed odd denominator, `Σ_{n≥0} M_n^{−α} < ∞`. For fixed `q`, over all distinct positive primitive cycles `C` of `T_q` on integer numerators with lengths `k_C` and odd counts `s_C`: `Σ_C (k_C log 2 − s_C log 3)^α < ∞`.
- **Hypotheses that matter:** `α` as above; positive cycles for the second sum.
- **Dependencies:** eq:bridge; cor:uniform; cycle product identity.
- **Paper proof strategy:** dyadic shells give `Σ |x|^{−α} < ∞` over either set; orbit: `M_n ≥ c·|x_n|`; cycle: gap `= Σ_{x odd} log(1+q/(3x)) ≤ Σ q/(3x)` and subadditivity of `t ↦ t^α`.
- **Proof check:** Followed: shell `j` contributes `O(q^{1−α}(1+log j)² j^{−3/2})`; `M_n^{−α} ≤ c'·W(x_n)^{−α}`; disjointness of cycles. Correct given eq:bridge. The statement does not assert finiteness or infiniteness of the set of cycles.
- **Lean:** none found (only the ingredient `scalar_distortion`).
- **Status:** Paper-only.
- **Unlocks / leverage:** depends on eq:bridge; leverage lemma 4 is needed for the cycle half.

### unlabeled claims near line 688 — density consequence and remarks (lines 688–703)
- **Statement:** For any nonrepeating scalar orbit, `#{n < N : M_n ≤ (n+1)^{1/α}} = O_{x,q}(N(1+log log N)²/(log N)^{3/2})` for `N ≥ 3`; hence the logarithmic surplus coefficient at density-one times improves from any `β < 8/9` to `1/α > 1.052`. On the positive integer axis, convergence of `Σ M_n^{−α}` is equivalent to nonrepetition (every positive cycle has multiplier below one). Neither conclusion solves the scalar problem.
- **Hypotheses that matter:** nonrepeating orbit.
- **Dependencies:** cor:uniform; eq:bridge.
- **Paper proof strategy:** such inputs are distinct and of size `O(N^{1/α})`; apply eq:bridge at `q·2^j ≍ N^{1/α}`.
- **Proof check:** Correct: `1/α = 1.05268`; for an eventually periodic positive integer orbit `M_n → 0`, so the series diverges.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** depends on eq:bridge.

### unlabeled claim near line 708 — block complexity lower bound (lines 707–718)
- **Statement:** For any nonrepeating rational scalar orbit with `M_i = O((i+1)^γ)`, `γ > 0`, the number `p(L)` of distinct length-`L` blocks of its parity sequence satisfies `liminf_L log_2 p(L)/L ≥ 1/γ`.
- **Hypotheses that matter:** nonrepeating; polynomial growth of `M_i`.
- **Dependencies:** cor:uniform (first inequality); agreement of `L` parity bits implies `2^L` divides the difference of numerators.
- **Paper proof strategy:** the first `N = ⌊c·2^{L/γ}⌋` numerators are distinct and `O(N^γ)`, so no two share an `L`-block.
- **Proof check:** Correct.
- **Lean:** none for the statement; both ingredients are verified: `scalar_distortion` (`Contraction.lean:111`) and `scalar_parity_prefix_dvd` (`ParityCoding.lean:46`).
- **Status:** Paper-only.
- **Unlocks / leverage:** a finite version ("the first `N` blocks of length `L` are pairwise distinct when `2^L > 2^{3652q+2}·W·max_i M_i`") is a short corollary of the two verified lemmas.

### unlabeled claim near line 720 — the critical code and its growth (lines 720–735)
- **Statement:** Let `b_i = ⌊(i+1)ρ⌋ − ⌊iρ⌋`, and insert two ones immediately before each base digit of index `1, 2, 4, 8, …`. The resulting word has frequency `ρ`, hence `d_w = 1`. If a prefix of length `n` consumes `u` base digits and `v` inserted digits, `M_n = 3^{⌊uρ⌋}/2^u · (3/2)^v`; for `2^t ≤ u < 2^{t+1}`, `2t ≤ v ≤ 2t+2`; so `M_n ≍ (n+1)^γ` with `γ = log_2(9/4)`; `αγ > 1` (because `α > H_2(2/3) = log_2 3 − 2/3 > 8/9` and `γ > 9/8`), so `Σ M_n^{−α}` converges for this word.
- **Hypotheses that matter:** none.
- **Dependencies:** none.
- **Paper proof strategy:** direct computation.
- **Proof check:** Verified: formula for `M_n` and `2t ≤ v ≤ 2t+2` checked on the first 30000 positions; `M_n/(n+1)^γ ∈ [0.167, 2.21]` there; `γ = 1.169925`, `αγ = 1.1114`; `H_2` is decreasing on `[1/2, 1]` and `ρ < 2/3`. Correct.
- **Lean:** none in baseline. In flux: `CriticalDimension.lean` defines `criticalWord` (:425) as the *uninserted* mechanical word of slope `log_3 2` and proves `lowerExponent_criticalWord = 1` (:449) and `not_subcritical_criticalWord` (:465); the manuscript's word with inserted digits and its growth exponent `γ` are not formalized.
- **Status:** Paper-only.
- **Unlocks / leverage:** none elementary beyond what is in flux.

### unlabeled claim near line 736 — the scalar realization of the critical code is irrational (lines 736–747)
- **Statement:** The unique scalar 2-adic realization of the critical code is irrational: the irrational frequency excludes eventual repetition, and for `t ≥ 2`, `L = 2^{t−1} − 1`, the `2^t` uninterrupted base digits starting at index `2^t` contain `L+2` window starts but at most `L+1` distinct length-`L` blocks, so two positions agree for `L` digits; their numerators would differ by at least `2^L`, impossible at polynomial height. This excludes the scalar realization only, not other colorings of the same binary itinerary.
- **Hypotheses that matter:** rational start with odd denominator.
- **Dependencies:** Sturmian block count (`L+1` factors of length `L`); cor:uniform; parity-prefix divisibility.
- **Paper proof strategy:** pigeonhole on Sturmian factors versus polynomial height.
- **Proof check:** Correct: `2^t − 2L − 1 = 1 ≥ 0` so the windows fit; a rational realization would be nonrepeating (irrational frequency), hence distinct numerators at the two positions, of size `O(L^γ)` by cor:uniform, contradicting `2^L ∣` difference for large `t`.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** the Sturmian factor bound is the only non-verified ingredient besides the block-complexity corollary above.

### unlabeled claim near line 749 — explicit finite certificate for the critical code (lines 749–762)
- **Statement:** For any rational start `x/q` matching enough digits, `|x_n| ≤ M_n(|x| + (q/3) Σ_{ℓ<n} M_ℓ^{−1})`; the full sum of reciprocals is at most `1 + 3 Σ_{t≥0}(2^t+2)(4/9)^t < 39`; hence `2^L ≤ 28·(9/4)^{t+1}·max(|x|, q)`. Positions 11262 and 12316 (zero based) agree for 4096 bits and then disagree; with `t = 13` the first 16413 bits force `max(|x|, q) ≥ 2^4073` (checked in `experiments/critical_word.py`). The construction gives no positive integer trajectory with this code.
- **Hypotheses that matter:** the start matches the first 16413 bits.
- **Dependencies:** affine formula; computation of the word.
- **Paper proof strategy:** explicit bound plus one computed coincidence of windows.
- **Proof check:** **Reproduced independently:** affine formula re-derived (`(q/2)/M_{ℓ+1} = q/(3M_ℓ)` on odd steps); termwise `M_ℓ^{−1} ≤ 3(4/9)^t` (max observed ratio 2.30) and closed bound `38.8 < 39` (actual sum ≈ 11.9); `2·(1 + 39/3) = 28`; positions 11262 and 12316 agree for exactly 4096 bits and then disagree; 16413 bits are needed; `4096 − log_2(28·(9/4)^14) = 4074.8 ≥ 4073`.
- **Lean:** none found.
- **Status:** Conditional (on the computation `experiments/critical_word.py`; reproduced independently here).
- **Unlocks / leverage:** none (illustrative certificate).

---

## Appendix: checks performed (my own scripts, Python stdlib)

- Independent enumeration with eq:pair for tab:counts, iterating every integral candidate: exact agreement, zero itinerary failures.
- cor:count, the generating-function forms and thm:triangle items (2)–(7): all 2036 binary words with `k ≤ 10`, 0 mismatches.
- thm:lifts: 300 random `(n,k)`; n = 27 live-set recursion and direct iteration.
- thm:order: 4000 random rational periodic points; eq:local: 234 cases.
- Local-correlation paragraph: full enumeration at `(16,10)` and `(19,12)`.
- High-precision arithmetic for all constants in lines 414–586 that do not depend on external scripts; modular-exponentiation check of `79, 1153, 5821007 ‖ 2^n − 3^s`.
- Critical word: construction, growth formula, window coincidence, certificate bound.
- Re-run (read-only) of `experiments/merged_budget.py`: output identical to the stored results.
- Not run: Lean, lake, git; `shared_lifts.py`, `open_prefix.py`, `endpoint_excursions.cpp`, `precision_budget.py`, `critical_growth_distortion.js`, `critical_prefix_scarcity.js`.
