import ColoredCarry.E2Coding
import ColoredCarry.CriticalDimension
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.Analysis.Real.OfDigits
import Mathlib.Data.Nat.Nth

/-!
# Hausdorff dimension of the binary fiber (manuscript Theorem `thm:fiberdim`)

Manuscript `paper/colored_carry_geometry.tex`, lines 274–283, Theorem
`thm:fiberdim` ("Binary fiber dimension"): *let `w` be an infinite binary word
and `s_k` its number of ones before time `k`.  The set `X_w ⊂ E₂` of states
with this binary itinerary has Hausdorff dimension
`d_w = liminf_k (s_k / k) log₂ 3`.  In particular its real homogeneous
multiplier `3^{s_k}/2^k` has lower logarithmic growth rate `(d_w - 1) log 2`.*

This file proves the dimension statement in full, for every `w : ℕ → Bool` and
with no extra hypothesis:

* `dimH_binaryFiber : dimH (binaryFiber w) = ENNReal.ofReal (lowerExponent w)`.

The second sentence of the theorem was already `liminf_log_multiplier`
(`CriticalDimension.lean`); `binaryFiber_dimension_and_growth` states both.

## Model, metric and definitions

* `E₂` is the type `ℤ_[2] × ℤ_[2]` of `E2Coding.lean` (`(a, b)` standing for
  `a + bω`), with the lattice map `padicStep` and the four-symbol itinerary
  `padicCode`.
* `dimH` is Mathlib's Hausdorff dimension for the product (sup) metric on
  `ℤ_[2] × ℤ_[2]`.  This metric is the manuscript metric
  `d(z,z') = 2^{-min(v₂(a-a'), v₂(b-b'))}` (`e2Dist`, `e2Dist_eq_dist`,
  `edist_eq_ofReal_e2Dist`).  `dimH` takes values in `ℝ≥0∞`; since
  `0 ≤ d_w ≤ log₂ 3` the statement is equivalent to
  `(dimH (binaryFiber w)).toReal = lowerExponent w` (`toReal_dimH_binaryFiber`).
* The binary itinerary of a state records at each time whether the colour of
  the iterate is nonzero, i.e. whether the iterate is outside `2E₂`
  (`padicBinaryCode`); `binaryFiber w` is the set of states with binary
  itinerary `w`.  On integer points this is the code `code` / `binaryOdd` of
  `Entropy.lean` (`padicBinaryCode_intToE2`, `intToE2_mem_binaryFiber_iff`), on
  rational points with odd denominators it is `ratBinaryOdd` along the
  `ratStep` orbit (`padicBinaryCode_ratToPadicInt`).
* `d_w` is `lowerExponent w` of `CriticalDimension.lean`, the lower limit along
  `atTop` of `(oddCount w k / k) * Real.logb 2 3` (the term of index `0` is
  `0 / 0 * log₂ 3 = 0` and does not affect the lower limit);
  `dimH_binaryFiber_eq_liminf` displays it.

## Contents

* Part 1: the fiber is closed, compact and nonempty; the level `k` of its
  prefix tree (`binaryFiberPrefixes`) is the set of length-`k` colour prefixes
  realised in the fiber and has `3^{s_k}` elements
  (`ncard_binaryFiber_prefixes`); exactly `3^{s_k}` ambient cylinders of length
  `k` (closed balls of radius `2^{-k}`) meet the fiber
  (`ncard_cylinders_meeting_binaryFiber`).
* Part 2: the upper bound `dimH_binaryFiber_le`, by covering with the
  `3^{s_k}` cylinders of diameter at most `2^{-k}` along the times where
  `(s_k / k) log₂ 3` is below a level above the lower limit (the manuscript's
  argument, through `MeasureTheory.Measure.hausdorffMeasure_le_liminf_sum`).
* Part 3: the lower bound `ofReal_lowerExponent_le_dimH_binaryFiber`.
* Part 4: the theorem.
* Part 5: edge cases (all zeros: the fiber is the point `0`; eventually zero:
  the fiber has `3^{s}` points and `d_w = 0`, both sides computed
  independently; all ones: dimension `log₂ 3`), the range of fiber dimensions,
  and `Subcritical w ↔ dimH (binaryFiber w) < 1`.

## Deviation from the manuscript's proof (not from its statement)

The manuscript proves the lower bound with the mass distribution principle for
the measure giving every depth-`k` cylinder of the fiber the mass `3^{-s_k}`.
That measure is **not** constructed here.  The lower bound is proved instead
with a Hölder map: reading the colours at the ones of `w` as ternary digits
(`fiberTernary`) maps the fiber onto `[0, 1]` when `w` has infinitely many
ones, and points in a common depth-`k` cylinder have images at distance at
most `3^{-s_k}` (`abs_fiberTernary_sub_le`; the bound `3^{-s_k}` is the
manuscript's cylinder mass).  For `0 < d < d_w` this makes the map `d`-Hölder
(`holderOnWith_fiberTernary`), so `1 = dim_H [0, 1] ≤ dim_H X_w / d` by
Mathlib's `HolderOnWith.dimH_image_le` and `Real.dimH_of_nonempty_interior`.
When `d_w = 0` there is nothing to prove.

No Hausdorff *measure* statement at the critical exponent is made.
-/

namespace ColoredCarry

open Filter Set MeasureTheory
open scoped ENNReal NNReal Topology

/-! ## Part 1 (F1): the binary fiber and its prefix tree -/

/-- The binary itinerary of a point of `E₂`: at time `n` it records whether the
colour of the `n`-th iterate is nonzero (the iterate is "odd", i.e. not in
`2E₂`). -/
noncomputable def padicBinaryCode (z : ℤ_[2] × ℤ_[2]) (n : ℕ) : Bool :=
  decide (padicCode z n ≠ CarryColor.zero)

/-- The binary fiber `X_w ⊂ E₂` of manuscript Theorem `thm:fiberdim`: the set of
states whose binary itinerary is the infinite binary word `w`. -/
def binaryFiber (w : ℕ → Bool) : Set (ℤ_[2] × ℤ_[2]) :=
  {z | ∀ n, (padicCode z n ≠ CarryColor.zero ↔ w n = true)}

/-- Membership in the binary fiber, unfolded. -/
theorem mem_binaryFiber_iff (w : ℕ → Bool) (z : ℤ_[2] × ℤ_[2]) :
    z ∈ binaryFiber w ↔ ∀ n, (padicCode z n ≠ CarryColor.zero ↔ w n = true) := Iff.rfl

/-- The binary fiber of `w` is the set of points whose binary itinerary
`padicBinaryCode` is `w`. -/
theorem mem_binaryFiber_iff_padicBinaryCode (w : ℕ → Bool) (z : ℤ_[2] × ℤ_[2]) :
    z ∈ binaryFiber w ↔ padicBinaryCode z = w := by
  rw [mem_binaryFiber_iff, funext_iff]
  refine forall_congr' fun n => ?_
  rw [padicBinaryCode]
  cases w n <;> simp

/-- Every point lies in the binary fiber of its own binary itinerary (the
fibers partition `E₂`). -/
theorem mem_binaryFiber_padicBinaryCode (z : ℤ_[2] × ℤ_[2]) :
    z ∈ binaryFiber (padicBinaryCode z) :=
  (mem_binaryFiber_iff_padicBinaryCode _ z).mpr rfl

/-- On integer points the binary itinerary on `E₂` is the binary code `code`
of the integer orbit (`binaryOdd` of the iterates). -/
theorem padicBinaryCode_intToE2 (P : Point) (n : ℕ) :
    padicBinaryCode (intToE2 P) n = code P n := by
  rw [padicBinaryCode, padicCode_intToE2, code, binaryOdd, colorOf]
  by_cases h1 : (orbit P n).1 % 2 = 0 <;> by_cases h2 : (orbit P n).2 % 2 = 0 <;>
    simp [h1, h2]

/-- An integer point lies in the binary fiber of `w` exactly when its integer
binary code is `w`: the definition of `binaryFiber` agrees with `code` /
`binaryOdd` on integer points. -/
theorem intToE2_mem_binaryFiber_iff (w : ℕ → Bool) (P : Point) :
    intToE2 P ∈ binaryFiber w ↔ ∀ n, code P n = w n := by
  rw [mem_binaryFiber_iff_padicBinaryCode, funext_iff]
  exact forall_congr' fun n => by rw [padicBinaryCode_intToE2]

/-- On rational points with odd denominators the binary itinerary on `E₂` is
the binary code `ratBinaryOdd` of the `ratStep` orbit (the code used in the
rational form of manuscript Theorem `thm:subcritical`). -/
theorem padicBinaryCode_ratToPadicInt (z : ℚ × ℚ) (hz : OddDen₂ z) (n : ℕ) :
    padicBinaryCode (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd) n =
      ratBinaryOdd (ratStep^[n] z) := by
  rw [padicBinaryCode, padicCode_ratToPadicInt z hz, ratColorCode,
    ratBinaryOdd_eq_decide_ratColorOf]

/-- A rational point with odd denominators lies in the binary fiber of `w`
exactly when the binary code of its `ratStep` orbit is `w`. -/
theorem ratToPadicInt_mem_binaryFiber_iff (w : ℕ → Bool) (z : ℚ × ℚ) (hz : OddDen₂ z) :
    (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd) ∈ binaryFiber w ↔
      ∀ n, ratBinaryOdd (ratStep^[n] z) = w n := by
  rw [mem_binaryFiber_iff_padicBinaryCode, funext_iff]
  exact forall_congr' fun n => by rw [padicBinaryCode_ratToPadicInt z hz]

/-- The point with a prescribed colour sequence lies in the binary fiber of
`w` exactly when the sequence is nonzero precisely at the ones of `w`. -/
theorem padicCodeEquiv_symm_mem_binaryFiber_iff (w : ℕ → Bool) (c : ℕ → CarryColor) :
    padicCodeEquiv.symm c ∈ binaryFiber w ↔ ∀ n, (c n ≠ CarryColor.zero ↔ w n = true) := by
  rw [mem_binaryFiber_iff, padicCode_padicCodeEquiv_symm]

/-- The binary fiber is nonempty for every binary word. -/
theorem binaryFiber_nonempty (w : ℕ → Bool) : (binaryFiber w).Nonempty := by
  refine ⟨padicCodeEquiv.symm (fun n => if w n then CarryColor.one else CarryColor.zero), ?_⟩
  rw [padicCodeEquiv_symm_mem_binaryFiber_iff]
  intro n
  cases w n <;> simp

/-- The extended distance of `ℤ_[2] × ℤ_[2]` with respect to which `dimH` is
computed below is the metric of the manuscript,
`d(z,z') = 2^{-min(v₂(a-a'), v₂(b-b'))}` (`e2Dist`). -/
theorem edist_eq_ofReal_e2Dist (z z' : ℤ_[2] × ℤ_[2]) :
    edist z z' = ENNReal.ofReal (e2Dist z z') := by
  rw [e2Dist_eq_dist, edist_dist]

/-- The ambient cylinder of length `k` around `z` (the points whose colour
itinerary has the same first `k` symbols) is the closed ball of radius `2^{-k}`
for Mathlib's product distance on `ℤ_[2] × ℤ_[2]`. -/
theorem padicCode_cylinder_eq_closedBall (k : ℕ) (z : ℤ_[2] × ℤ_[2]) :
    {z' : ℤ_[2] × ℤ_[2] | ∀ i < k, padicCode z' i = padicCode z i} =
      Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ))) := by
  ext z'
  rw [mem_ofPred_eq, Metric.mem_closedBall, ← e2Dist_eq_dist]
  exact padicCode_prefix_eq_iff_e2Dist_le k z' z

private theorem ofReal_two_zpow_neg (k : ℕ) :
    ENNReal.ofReal ((2 : ℝ) ^ (-(k : ℤ))) = (2⁻¹ : ℝ≥0∞) ^ k := by
  rw [zpow_neg, zpow_natCast, ← inv_pow, ENNReal.ofReal_pow (by norm_num),
    ENNReal.ofReal_inv_of_pos (by norm_num)]
  norm_num

/-- An ambient cylinder of length `k` has diameter exactly `2^{-k}`
(manuscript proof of `thm:fiberdim`: "ambient cylinders of diameter
`2^{-k}`"). -/
theorem ediam_closedBall_two_zpow (k : ℕ) (z : ℤ_[2] × ℤ_[2]) :
    Metric.ediam (Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ)))) = (2⁻¹ : ℝ≥0∞) ^ k := by
  apply le_antisymm
  · refine Metric.ediam_le fun x hx y hy => ?_
    rw [← padicCode_cylinder_eq_closedBall, mem_ofPred_eq] at hx hy
    rw [edist_dist, ← ofReal_two_zpow_neg, ← e2Dist_eq_dist]
    exact ENNReal.ofReal_le_ofReal ((padicCode_prefix_eq_iff_e2Dist_le k x y).mp
      fun i hi => (hx i hi).trans (hy i hi).symm)
  · set c' : ℕ → CarryColor := fun n =>
      if n = k then (if padicCode z k = CarryColor.zero then CarryColor.one else CarryColor.zero)
      else padicCode z n with hc'
    have hlt : ∀ i < k, padicCode z i = c' i := fun i hi => by simp [hc', hi.ne]
    have hk : padicCode z k ≠ c' k := by
      simp only [hc', ↓reduceIte]
      by_cases h : padicCode z k = CarryColor.zero <;> simp [h]
    have hdist : dist z (padicCodeEquiv.symm c') = (2 : ℝ) ^ (-(k : ℤ)) := by
      rw [dist_eq_prefixDist, padicCode_padicCodeEquiv_symm, prefixDist_of_first_ne hk hlt]
    have hmem : padicCodeEquiv.symm c' ∈ Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ))) := by
      rw [Metric.mem_closedBall, dist_comm, hdist]
    calc (2⁻¹ : ℝ≥0∞) ^ k = edist z (padicCodeEquiv.symm c') := by
          rw [edist_dist, hdist, ofReal_two_zpow_neg]
      _ ≤ Metric.ediam (Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ)))) :=
          Metric.edist_le_ediam_of_mem (Metric.mem_closedBall_self (by positivity)) hmem

/-- The binary fiber is closed in `E₂`. -/
theorem isClosed_binaryFiber (w : ℕ → Bool) : IsClosed (binaryFiber w) := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro z hz
  rw [mem_compl_iff, mem_binaryFiber_iff, not_forall] at hz
  obtain ⟨n, hn⟩ := hz
  refine ⟨(2 : ℝ) ^ (-((n + 1 : ℕ) : ℤ)), by positivity, ?_⟩
  intro z' hz' hmem
  apply hn
  have hd : e2Dist z' z ≤ (2 : ℝ) ^ (-((n + 1 : ℕ) : ℤ)) := by
    rw [e2Dist_eq_dist]
    exact (Metric.mem_ball.mp hz').le
  have hc := (padicCode_prefix_eq_iff_e2Dist_le (n + 1) z' z).mpr hd n (Nat.lt_succ_self n)
  rw [← hc]
  exact hmem n

/-- The binary fiber is compact (`E₂ = ℤ₂ × ℤ₂` is compact). -/
theorem isCompact_binaryFiber (w : ℕ → Bool) : IsCompact (binaryFiber w) :=
  (isClosed_binaryFiber w).isCompact

/-- The colours allowed at a position of the prefix tree of the fiber: the
three nonzero colours at a one of `w`, the zero colour at a zero of `w`. -/
def fiberAlphabet (b : Bool) : Finset CarryColor :=
  if b then {CarryColor.one, CarryColor.omega, CarryColor.omegaSq} else {CarryColor.zero}

/-- A colour is allowed at a position with binary symbol `b` iff it is nonzero
exactly when `b` is a one. -/
theorem mem_fiberAlphabet (b : Bool) (u : CarryColor) :
    u ∈ fiberAlphabet b ↔ (u ≠ CarryColor.zero ↔ b = true) := by
  cases b <;> cases u <;> simp [fiberAlphabet]

/-- "One allowed child at a zero and three at a one" (manuscript proof of
`thm:fiberdim`). -/
theorem card_fiberAlphabet (b : Bool) : (fiberAlphabet b).card = if b then 3 else 1 := by
  cases b <;> rfl

/-- The colour words of length `k` allowed by the binary word `w`: the level
`k` of the prefix tree of the fiber. -/
def binaryFiberPrefixes (w : ℕ → Bool) (k : ℕ) : Finset (Fin k → CarryColor) :=
  Fintype.piFinset fun i : Fin k => fiberAlphabet (w i)

/-- Membership in the level `k` of the prefix tree. -/
theorem mem_binaryFiberPrefixes (w : ℕ → Bool) (k : ℕ) (c : Fin k → CarryColor) :
    c ∈ binaryFiberPrefixes w k ↔ ∀ i : Fin k, (c i ≠ CarryColor.zero ↔ w i = true) := by
  rw [binaryFiberPrefixes, Fintype.mem_piFinset]
  exact forall_congr' fun i => mem_fiberAlphabet _ _

/-- The allowed colour words of length `k` are exactly the length-`k` colour
prefixes realised by points of the fiber. -/
theorem mem_binaryFiberPrefixes_iff_exists (w : ℕ → Bool) (k : ℕ) (c : Fin k → CarryColor) :
    c ∈ binaryFiberPrefixes w k ↔
      ∃ z ∈ binaryFiber w, ∀ i : Fin k, padicCode z i = c i := by
  rw [mem_binaryFiberPrefixes]
  constructor
  · intro hc
    refine ⟨padicCodeEquiv.symm (fun n => if h : n < k then c ⟨n, h⟩ else
      if w n then CarryColor.one else CarryColor.zero), ?_, ?_⟩
    · rw [padicCodeEquiv_symm_mem_binaryFiber_iff]
      intro n
      by_cases h : n < k
      · simp only [h, ↓reduceDIte]
        exact hc ⟨n, h⟩
      · simp only [h, ↓reduceDIte]
        cases w n <;> simp
    · intro i
      rw [padicCode_padicCodeEquiv_symm]
      simp only [i.isLt, ↓reduceDIte, Fin.eta]
  · rintro ⟨z, hz, hzc⟩ i
    rw [← hzc i]
    exact hz i

/-- `oddCount` is Mathlib's `Nat.count` of the ones of `w`. -/
theorem oddCount_eq_natCount (w : ℕ → Bool) (n : ℕ) :
    oddCount w n = Nat.count (fun i => w i = true) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [oddCount, Nat.count_succ, ih]

/-- Manuscript proof of `thm:fiberdim`: the level `k` of the prefix tree has
`3^{s_k}` elements. -/
theorem card_binaryFiberPrefixes (w : ℕ → Bool) (k : ℕ) :
    (binaryFiberPrefixes w k).card = 3 ^ oddCount w k := by
  rw [binaryFiberPrefixes, Fintype.card_piFinset]
  simp only [card_fiberAlphabet]
  rw [Fin.prod_univ_eq_prod_range (fun i => if w i then 3 else 1) k]
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Finset.prod_range_succ, ih, oddCount]
    cases w k <;> simp [pow_succ]

/-- Manuscript proof of `thm:fiberdim`, finite count: exactly `3^{s_k}` colour
words of length `k` occur as itinerary prefixes of points of the fiber. -/
theorem ncard_binaryFiber_prefixes (w : ℕ → Bool) (k : ℕ) :
    Set.ncard {c : Fin k → CarryColor |
      ∃ z ∈ binaryFiber w, ∀ i : Fin k, padicCode z i = c i} = 3 ^ oddCount w k := by
  have h : {c : Fin k → CarryColor | ∃ z ∈ binaryFiber w, ∀ i : Fin k, padicCode z i = c i} =
      (binaryFiberPrefixes w k : Set (Fin k → CarryColor)) := by
    ext c
    rw [mem_ofPred_eq, Finset.mem_coe, mem_binaryFiberPrefixes_iff_exists]
  rw [h, Set.ncard_coe_finset, card_binaryFiberPrefixes]

/-- Manuscript proof of `thm:fiberdim`, count of cylinders: there are exactly
`3^{s_k}` distinct closed balls of radius `2^{-k}` centred at points of the
fiber.  (These are the ambient cylinders of length `k` that meet the fiber:
see `ncard_cylinders_meeting_binaryFiber`.) -/
theorem ncard_binaryFiber_cylinders (w : ℕ → Bool) (k : ℕ) :
    Set.ncard ((fun z : ℤ_[2] × ℤ_[2] => Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ)))) ''
      binaryFiber w) = 3 ^ oddCount w k := by
  set G : (Fin k → CarryColor) → Set (ℤ_[2] × ℤ_[2]) :=
    fun c => {z | ∀ i : Fin k, padicCode z i = c i} with hG
  have hGball : ∀ z : ℤ_[2] × ℤ_[2],
      G (fun i => padicCode z i) = Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ))) := by
    intro z
    rw [← padicCode_cylinder_eq_closedBall, hG]
    ext z'
    simp only [mem_ofPred_eq]
    exact ⟨fun h i hi => h ⟨i, hi⟩, fun h i => h i i.isLt⟩
  have hinj : Function.Injective G := by
    intro c c' h
    obtain ⟨z, hz⟩ := exists_padicCode_prefix k
      (fun n => if h : n < k then c ⟨n, h⟩ else CarryColor.zero)
    have hzc : z ∈ G c := by
      intro i
      rw [hz i i.isLt]
      simp only [i.isLt, ↓reduceDIte, Fin.eta]
    have hzc' : z ∈ G c' := h ▸ hzc
    funext i
    rw [← hzc i, ← hzc' i]
  have himg : (fun z : ℤ_[2] × ℤ_[2] => Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ)))) ''
      binaryFiber w = G '' (binaryFiberPrefixes w k : Set (Fin k → CarryColor)) := by
    ext B
    constructor
    · rintro ⟨z, hz, rfl⟩
      refine ⟨fun i => padicCode z i, ?_, hGball z⟩
      rw [Finset.mem_coe, mem_binaryFiberPrefixes_iff_exists]
      exact ⟨z, hz, fun _ => rfl⟩
    · rintro ⟨c, hc, rfl⟩
      rw [Finset.mem_coe, mem_binaryFiberPrefixes_iff_exists] at hc
      obtain ⟨z, hz, hzc⟩ := hc
      refine ⟨z, hz, ?_⟩
      change Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ))) = G c
      rw [← hGball z]
      congr 1
      funext i
      exact hzc i
  rw [himg, Set.ncard_image_of_injective _ hinj, Set.ncard_coe_finset, card_binaryFiberPrefixes]

/-- Ultrametric property of `E₂` at the scales `2^{-k}`: a cylinder of length
`k` is the cylinder around each of its points. -/
theorem e2_closedBall_eq_of_mem (k : ℕ) {z z' : ℤ_[2] × ℤ_[2]}
    (h : z' ∈ Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ)))) :
    Metric.closedBall z' ((2 : ℝ) ^ (-(k : ℤ))) = Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ))) := by
  rw [← padicCode_cylinder_eq_closedBall, mem_ofPred_eq] at h
  rw [← padicCode_cylinder_eq_closedBall, ← padicCode_cylinder_eq_closedBall]
  ext y
  simp only [mem_ofPred_eq]
  exact ⟨fun hy i hi => (hy i hi).trans (h i hi), fun hy i hi => (hy i hi).trans (h i hi).symm⟩

/-- Manuscript proof of `thm:fiberdim`, literal form: "at depth `k` the fiber
meets `3^{s_k}` ambient cylinders of diameter `2^{-k}`".  The ambient cylinders
of length `k` are the closed balls of radius `2^{-k}`
(`padicCode_cylinder_eq_closedBall`), of diameter exactly `2^{-k}`
(`ediam_closedBall_two_zpow`), and exactly `3^{s_k}` of them have a nonempty
intersection with the fiber. -/
theorem ncard_cylinders_meeting_binaryFiber (w : ℕ → Bool) (k : ℕ) :
    Set.ncard {B : Set (ℤ_[2] × ℤ_[2]) |
      (∃ z, B = Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ)))) ∧ (B ∩ binaryFiber w).Nonempty} =
      3 ^ oddCount w k := by
  have h : {B : Set (ℤ_[2] × ℤ_[2]) |
      (∃ z, B = Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ)))) ∧ (B ∩ binaryFiber w).Nonempty} =
      (fun z : ℤ_[2] × ℤ_[2] => Metric.closedBall z ((2 : ℝ) ^ (-(k : ℤ)))) '' binaryFiber w := by
    ext B
    constructor
    · rintro ⟨⟨z, rfl⟩, z', hz', hz'w⟩
      exact ⟨z', hz'w, e2_closedBall_eq_of_mem k hz'⟩
    · rintro ⟨z, hz, rfl⟩
      exact ⟨⟨z, rfl⟩, z, Metric.mem_closedBall_self (by positivity), hz⟩
  rw [h, ncard_binaryFiber_cylinders]

/-! ## Part 2 (F2): the upper bound -/

private theorem three_pow_eq_two_rpow (s : ℕ) :
    (3 : ℝ) ^ s = (2 : ℝ) ^ ((s : ℝ) * Real.logb 2 3) := by
  rw [mul_comm, Real.rpow_mul (by norm_num),
    Real.rpow_logb (by norm_num) (by norm_num) (by norm_num), Real.rpow_natCast]

private theorem oddCount_mul_logb (w : ℕ → Bool) {n : ℕ} (hn : 0 < n) :
    (oddCount w n : ℝ) * Real.logb 2 3 =
      (n : ℝ) * ((oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3) := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  field_simp

/-- If the `n`-th term of the sequence defining `d_w` is at most `d`, the
number `3^{s_n}` of cylinders is at most `2^{n d}`. -/
theorem three_pow_oddCount_le_two_rpow (w : ℕ → Bool) {n : ℕ} (hn : 0 < n) {d : ℝ}
    (h : (oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3 ≤ d) :
    (3 : ℝ) ^ oddCount w n ≤ (2 : ℝ) ^ ((n : ℝ) * d) := by
  rw [three_pow_eq_two_rpow, oddCount_mul_logb w hn]
  exact Real.rpow_le_rpow_of_exponent_le (by norm_num)
    (mul_le_mul_of_nonneg_left h (Nat.cast_nonneg n))

/-- If the `n`-th term of the sequence defining `d_w` is at least `d`, the
number `3^{s_n}` of cylinders is at least `2^{n d}`. -/
theorem two_rpow_le_three_pow_oddCount (w : ℕ → Bool) {n : ℕ} (hn : 0 < n) {d : ℝ}
    (h : d ≤ (oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3) :
    (2 : ℝ) ^ ((n : ℝ) * d) ≤ (3 : ℝ) ^ oddCount w n := by
  rw [three_pow_eq_two_rpow, oddCount_mul_logb w hn]
  exact Real.rpow_le_rpow_of_exponent_le (by norm_num)
    (mul_le_mul_of_nonneg_left h (Nat.cast_nonneg n))

/-- A cylinder of length `k` has diameter at most `2^{-k}`. -/
theorem ediam_padicCode_cylinder_le (k : ℕ) (c : Fin k → CarryColor) :
    Metric.ediam {z : ℤ_[2] × ℤ_[2] | ∀ i : Fin k, padicCode z i = c i} ≤
      (2⁻¹ : ℝ≥0∞) ^ k := by
  refine Metric.ediam_le fun x hx y hy => ?_
  have hxy : ∀ i < k, padicCode x i = padicCode y i := fun i hi => by
    rw [hx ⟨i, hi⟩, hy ⟨i, hi⟩]
  have hd := (padicCode_prefix_eq_iff_e2Dist_le k x y).mp hxy
  rw [e2Dist_eq_dist] at hd
  rw [edist_dist]
  rw [← ofReal_two_zpow_neg]
  exact ENNReal.ofReal_le_ofReal hd

/-- The fiber is covered by the cylinders of the level `k` of its prefix
tree. -/
theorem binaryFiber_subset_iUnion_cylinders (w : ℕ → Bool) (k : ℕ) :
    binaryFiber w ⊆ ⋃ p : binaryFiberPrefixes w k,
      {z : ℤ_[2] × ℤ_[2] | ∀ i : Fin k, padicCode z i = p.1 i} := by
  intro z hz
  rw [mem_iUnion]
  refine ⟨⟨fun i => padicCode z i, ?_⟩, fun i => rfl⟩
  rw [mem_binaryFiberPrefixes_iff_exists]
  exact ⟨z, hz, fun _ => rfl⟩

private theorem ennreal_cover_sum_le_one {s k : ℕ} {c : ℝ}
    (h : (3 : ℝ) ^ s ≤ (2 : ℝ) ^ ((k : ℝ) * c)) :
    (3 : ℝ≥0∞) ^ s * ((2⁻¹ : ℝ≥0∞) ^ k) ^ c ≤ 1 := by
  have h2 : ((2⁻¹ : ℝ≥0∞) ^ k) ^ c = (ENNReal.ofReal ((2 : ℝ) ^ ((k : ℝ) * c)))⁻¹ := by
    rw [← ENNReal.ofReal_rpow_of_pos (by norm_num : (0 : ℝ) < 2), ENNReal.rpow_mul,
      ENNReal.rpow_natCast, ← ENNReal.inv_pow, ENNReal.inv_rpow]
    norm_num
  have h3 : (3 : ℝ≥0∞) ^ s = ENNReal.ofReal ((3 : ℝ) ^ s) := by
    rw [ENNReal.ofReal_pow (by norm_num)]
    norm_num
  rw [h2, h3, ← div_eq_mul_inv]
  refine ENNReal.div_le_of_le_mul ?_
  rw [one_mul]
  exact ENNReal.ofReal_le_ofReal h

/-- **Upper bound of manuscript Theorem `thm:fiberdim`**:
`dim_H X_w ≤ d_w = liminf_k (s_k / k) log₂ 3`, by covering the fiber with the
`3^{s_k}` cylinders of diameter at most `2^{-k}` along the times at which
`(s_k / k) log₂ 3` is below a given level above the lower limit. -/
theorem dimH_binaryFiber_le (w : ℕ → Bool) :
    dimH (binaryFiber w) ≤ ENNReal.ofReal (lowerExponent w) := by
  borelize (ℤ_[2] × ℤ_[2])
  refine le_of_forall_gt_imp_ge_of_dense fun c hc => ?_
  rcases eq_or_ne c ⊤ with rfl | hctop
  · exact le_top
  lift c to ℝ≥0 using hctop
  have hlt : lowerExponent w < (c : ℝ) :=
    (ENNReal.ofReal_lt_coe_iff (lowerExponent_nonneg w)).mp hc
  apply dimH_le_of_hausdorffMeasure_ne_top
  have hfreq : ∃ᶠ n in atTop, ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3 < (c : ℝ) :=
    frequently_lt_of_liminf_lt (exponentTerm_isCoboundedUnder_ge w) hlt
  have hle : μH[(c : ℝ)] (binaryFiber w) ≤ 1 := by
    refine (Measure.hausdorffMeasure_le_liminf_sum (l := atTop) (c : ℝ) (binaryFiber w)
      (fun k : ℕ => (2⁻¹ : ℝ≥0∞) ^ k) ?_
      (fun k (p : binaryFiberPrefixes w k) =>
        {z : ℤ_[2] × ℤ_[2] | ∀ i : Fin k, padicCode z i = p.1 i}) ?_ ?_).trans ?_
    · exact ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
    · exact Eventually.of_forall fun k p => ediam_padicCode_cylinder_le k p.1
    · exact Eventually.of_forall fun k => binaryFiber_subset_iUnion_cylinders w k
    · refine liminf_le_of_frequently_le' ?_
      refine (hfreq.and_eventually (eventually_gt_atTop 0)).mono ?_
      rintro k ⟨hk, hk0⟩
      calc ∑ p : binaryFiberPrefixes w k,
            Metric.ediam {z : ℤ_[2] × ℤ_[2] | ∀ i : Fin k, padicCode z i = p.1 i} ^ (c : ℝ)
          ≤ ∑ _p : binaryFiberPrefixes w k, ((2⁻¹ : ℝ≥0∞) ^ k) ^ (c : ℝ) :=
            Finset.sum_le_sum fun p _ =>
              ENNReal.rpow_le_rpow (ediam_padicCode_cylinder_le k p.1) c.coe_nonneg
        _ = (3 : ℝ≥0∞) ^ oddCount w k * ((2⁻¹ : ℝ≥0∞) ^ k) ^ (c : ℝ) := by
            rw [Finset.sum_const, Finset.card_univ, Fintype.card_coe, card_binaryFiberPrefixes,
              nsmul_eq_mul, Nat.cast_pow]
            norm_num
        _ ≤ 1 := ennreal_cover_sum_le_one (three_pow_oddCount_le_two_rpow w hk0 hk.le)
  exact (hle.trans_lt ENNReal.one_lt_top).ne

/-! ## Part 3 (F3): the lower bound

Instead of constructing the equidistributed measure of the manuscript and
quoting the mass distribution principle, the lower bound is obtained from a
Hölder map onto the unit interval: reading the colours at the ones of `w` as
ternary digits sends the fiber onto `[0, 1]` (when `w` has infinitely many
ones), and two points whose itineraries agree up to time `k` have images at
distance at most `3^{-s_k}` (this is the manuscript's cylinder mass).  Hausdorff dimension does not increase by more
than the factor `1/d` under a `d`-Hölder map, and `[0, 1]` has dimension `1`.
The manuscript's measure is not constructed. -/

/-- The ternary digit attached to a colour (`one ↦ 0`, `omega ↦ 1`,
`omegaSq ↦ 2`; the value at the zero colour is irrelevant). -/
def fiberColorDigit : CarryColor → Fin 3
  | .zero => 0
  | .one => 0
  | .omega => 1
  | .omegaSq => 2

/-- The nonzero colour attached to a ternary digit. -/
def fiberDigitColor : Fin 3 → CarryColor
  | 0 => .one
  | 1 => .omega
  | 2 => .omegaSq

/-- Reading the digit of the colour attached to a digit gives the digit back. -/
theorem fiberColorDigit_fiberDigitColor :
    ∀ a : Fin 3, fiberColorDigit (fiberDigitColor a) = a := by decide

/-- The colour attached to a ternary digit is nonzero. -/
theorem fiberDigitColor_ne_zero :
    ∀ a : Fin 3, fiberDigitColor a ≠ CarryColor.zero := by decide

/-- The ternary digit sequence of a point relative to the binary word `w`: the
`j`-th digit is read from the colour at the time of the `j`-th one of `w`. -/
noncomputable def fiberDigits (w : ℕ → Bool) (z : ℤ_[2] × ℤ_[2]) (j : ℕ) : Fin 3 :=
  fiberColorDigit (padicCode z (Nat.nth (fun n => w n = true) j))

/-- The ternary coordinate on `E₂` relative to `w`: the real number in `[0, 1]`
whose ternary digits are `fiberDigits w z`. -/
noncomputable def fiberTernary (w : ℕ → Bool) (z : ℤ_[2] × ℤ_[2]) : ℝ :=
  Real.ofDigits (fiberDigits w z)

/-- Two points in a common cylinder of length `k` have ternary coordinates at
distance at most `3^{-s_k}`, the mass that the manuscript's measure gives to a
depth-`k` cylinder. -/
theorem abs_fiberTernary_sub_le (w : ℕ → Bool) (k : ℕ) (z z' : ℤ_[2] × ℤ_[2])
    (h : ∀ i < k, padicCode z i = padicCode z' i) :
    |fiberTernary w z - fiberTernary w z'| ≤ ((3 : ℝ) ^ oddCount w k)⁻¹ := by
  have key := Real.abs_ofDigits_sub_ofDigits_le (b := 3) (x := fiberDigits w z)
    (y := fiberDigits w z') (n := oddCount w k) (by
      intro j hj
      rw [oddCount_eq_natCount] at hj
      rw [fiberDigits, fiberDigits, h _ (Nat.nth_lt_of_lt_count hj)])
  simpa [fiberTernary] using key

/-- If `w` has infinitely many ones, every point of the unit interval is the
ternary coordinate of a point of the fiber. -/
theorem Icc_subset_fiberTernary_image (w : ℕ → Bool) (hw : {n | w n = true}.Infinite) :
    Set.Icc (0 : ℝ) 1 ⊆ fiberTernary w '' binaryFiber w := by
  intro x hx
  obtain ⟨a, -, rfl⟩ := Real.ofDigits_SurjOn (b := 3) (by norm_num) hx
  refine ⟨padicCodeEquiv.symm (fun n =>
    if w n then fiberDigitColor (a (Nat.count (fun i => w i = true) n))
    else CarryColor.zero), ?_, ?_⟩
  · rw [padicCodeEquiv_symm_mem_binaryFiber_iff]
    intro n
    cases h : w n <;> simp [fiberDigitColor_ne_zero]
  · rw [fiberTernary]
    congr 1
    funext j
    have h1 : w (Nat.nth (fun n => w n = true) j) = true := Nat.nth_mem_of_infinite hw j
    rw [fiberDigits, padicCode_padicCodeEquiv_symm]
    simp only [h1, ↓reduceIte]
    rw [Nat.count_nth_of_infinite hw, fiberColorDigit_fiberDigitColor]

/-- The ternary coordinate takes its values in the unit interval. -/
theorem fiberTernary_mem_Icc (w : ℕ → Bool) (z : ℤ_[2] × ℤ_[2]) :
    fiberTernary w z ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨Real.ofDigits_nonneg _, Real.ofDigits_le_one _⟩

/-- If `w` has infinitely many ones, the ternary coordinate maps the fiber
onto the unit interval. -/
theorem fiberTernary_image_binaryFiber (w : ℕ → Bool) (hw : {n | w n = true}.Infinite) :
    fiberTernary w '' binaryFiber w = Set.Icc (0 : ℝ) 1 := by
  refine Subset.antisymm ?_ (Icc_subset_fiberTernary_image w hw)
  rintro x ⟨z, -, rfl⟩
  exact fiberTernary_mem_Icc w z

/-- A word with positive lower exponent has infinitely many ones. -/
theorem infinite_ones_of_lowerExponent_pos (w : ℕ → Bool) (h : 0 < lowerExponent w) :
    {n | w n = true}.Infinite := by
  by_contra hfin
  rw [Set.not_infinite] at hfin
  have hbound : ∀ n, oddCount w n ≤ hfin.toFinset.card := fun n => by
    rw [oddCount_eq_natCount]
    exact Nat.count_le_card hfin n
  set M : ℕ := hfin.toFinset.card with hM
  have hε : 0 < lowerExponent w / 2 := by linarith
  obtain ⟨N, hN⟩ := exists_nat_gt ((M : ℝ) * Real.logb 2 3 / (lowerExponent w / 2))
  have hle : lowerExponent w ≤ lowerExponent w / 2 := by
    refine liminf_le_of_frequently_le (Eventually.frequently ?_)
      (exponentTerm_isBoundedUnder_ge w)
    filter_upwards [eventually_ge_atTop (max N 1)] with n hn
    have hn1 : 1 ≤ n := le_trans (le_max_right _ _) hn
    have hnN : (N : ℝ) ≤ n := by exact_mod_cast le_trans (le_max_left _ _) hn
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
    have hs : (oddCount w n : ℝ) ≤ M := by exact_mod_cast hbound n
    rw [div_lt_iff₀ hε] at hN
    rw [div_mul_eq_mul_div, div_le_iff₀ hn0]
    calc (oddCount w n : ℝ) * Real.logb 2 3 ≤ (M : ℝ) * Real.logb 2 3 :=
          mul_le_mul_of_nonneg_right hs logb_two_three_pos.le
      _ ≤ (N : ℝ) * (lowerExponent w / 2) := hN.le
      _ ≤ (n : ℝ) * (lowerExponent w / 2) := mul_le_mul_of_nonneg_right hnN hε.le
      _ = lowerExponent w / 2 * (n : ℝ) := mul_comm _ _
  linarith

/-- The Hölder estimate behind the lower bound, in real form.  If
`d < (s_n / n) log₂ 3` for all `n ≥ K` (so that the cylinder mass `3^{-s_n}` is
at most `2^{-n d}` from time `K` on, as in the manuscript), then the ternary
coordinate is `d`-Hölder with constant `2^{K d}` for the metric of `E₂`. -/
theorem abs_fiberTernary_sub_le_dist_rpow (w : ℕ → Bool) {d : ℝ} (hd0 : 0 < d) (K : ℕ)
    (hK : ∀ n ≥ K, d < (oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3)
    (z z' : ℤ_[2] × ℤ_[2]) :
    |fiberTernary w z - fiberTernary w z'| ≤ (2 : ℝ) ^ ((K : ℝ) * d) * dist z z' ^ d := by
  by_cases hne : ∃ n, padicCode z n ≠ padicCode z' n
  · have hn := Nat.find_spec hne
    have hmin : ∀ i < Nat.find hne, padicCode z i = padicCode z' i :=
      fun i hi => not_not.mp (Nat.find_min hne hi)
    have hdist : dist z z' = (2 : ℝ) ^ (-(Nat.find hne : ℤ)) := by
      rw [dist_eq_prefixDist, prefixDist_of_first_ne hn hmin]
    generalize Nat.find hne = k at hn hmin hdist
    have hφ := abs_fiberTernary_sub_le w k z z' hmin
    have hpow : dist z z' ^ d = ((2 : ℝ) ^ ((k : ℝ) * d))⁻¹ := by
      rw [hdist, zpow_neg, zpow_natCast, Real.inv_rpow (by positivity), ← Real.rpow_natCast,
        ← Real.rpow_mul (by norm_num)]
    rw [hpow]
    refine hφ.trans ?_
    by_cases hkK : K ≤ k
    · have hk0 : 0 < k := by
        rcases Nat.eq_zero_or_pos k with rfl | h
        · have h0 := hK 0 hkK
          rw [Nat.cast_zero, div_zero, zero_mul] at h0
          linarith
        · exact h
      have h1 := two_rpow_le_three_pow_oddCount w hk0 (hK k hkK).le
      calc ((3 : ℝ) ^ oddCount w k)⁻¹ ≤ ((2 : ℝ) ^ ((k : ℝ) * d))⁻¹ :=
            inv_anti₀ (by positivity) h1
        _ ≤ (2 : ℝ) ^ ((K : ℝ) * d) * ((2 : ℝ) ^ ((k : ℝ) * d))⁻¹ :=
            le_mul_of_one_le_left (by positivity)
              (Real.one_le_rpow (by norm_num) (by positivity))
    · have hkK' : (k : ℝ) ≤ K := by exact_mod_cast (not_le.mp hkK).le
      have h1 : ((3 : ℝ) ^ oddCount w k)⁻¹ ≤ 1 :=
        inv_le_one_of_one_le₀ (one_le_pow₀ (by norm_num))
      have h2 : (1 : ℝ) ≤ (2 : ℝ) ^ ((K : ℝ) * d) * ((2 : ℝ) ^ ((k : ℝ) * d))⁻¹ := by
        rw [← Real.rpow_neg (by norm_num), ← Real.rpow_add (by norm_num)]
        exact Real.one_le_rpow (by norm_num) (by nlinarith)
      exact h1.trans h2
  · have hc : padicCode z = padicCode z' :=
      funext fun n => by_contra fun hn => hne ⟨n, hn⟩
    rw [padicCode_injective hc, sub_self, abs_zero]
    positivity

/-- The ternary coordinate is Hölder of exponent `d` on the fiber (in fact on
all of `E₂`) whenever `d < (s_n / n) log₂ 3` for all `n ≥ K`. -/
theorem holderOnWith_fiberTernary (w : ℕ → Bool) {d : ℝ} (hd0 : 0 < d) (K : ℕ)
    (hK : ∀ n ≥ K, d < (oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3) :
    HolderOnWith (Real.toNNReal ((2 : ℝ) ^ ((K : ℝ) * d))) (Real.toNNReal d)
      (fiberTernary w) (binaryFiber w) := by
  intro z _ z' _
  rw [edist_dist, edist_dist, Real.dist_eq, Real.coe_toNNReal d hd0.le,
    ENNReal.ofReal_rpow_of_nonneg dist_nonneg hd0.le]
  change ENNReal.ofReal _ ≤ ENNReal.ofReal _ * ENNReal.ofReal _
  rw [← ENNReal.ofReal_mul (by positivity)]
  exact ENNReal.ofReal_le_ofReal (abs_fiberTernary_sub_le_dist_rpow w hd0 K hK z z')

/-- Lower bound of manuscript Theorem `thm:fiberdim` at a level strictly below
the lower limit: every `0 < d < d_w` is at most the Hausdorff dimension of the
fiber. -/
theorem ofReal_le_dimH_binaryFiber_of_lt (w : ℕ → Bool) {d : ℝ} (hd0 : 0 < d)
    (hd : d < lowerExponent w) : ENNReal.ofReal d ≤ dimH (binaryFiber w) := by
  have hinf := infinite_ones_of_lowerExponent_pos w (hd0.trans hd)
  have hev : ∀ᶠ n in atTop, d < (oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3 :=
    eventually_lt_of_lt_liminf hd (exponentTerm_isBoundedUnder_ge w)
  obtain ⟨K, hK⟩ := eventually_atTop.mp hev
  have hr : 0 < Real.toNNReal d := Real.toNNReal_pos.mpr hd0
  have h1 := (holderOnWith_fiberTernary w hd0 K hK).dimH_image_le hr
  have hIcc : dimH (Set.Icc (0 : ℝ) 1) = 1 := by
    have h := Real.dimH_of_nonempty_interior (s := Set.Icc (0 : ℝ) 1) (by
      rw [interior_Icc]
      exact ⟨1 / 2, by norm_num⟩)
    rw [h, Module.finrank_self, Nat.cast_one]
  have h2 : (1 : ℝ≥0∞) ≤ dimH (fiberTernary w '' binaryFiber w) := by
    rw [← hIcc]
    exact dimH_mono (Icc_subset_fiberTernary_image w hinf)
  have h3 := h2.trans h1
  rw [ENNReal.le_div_iff_mul_le (Or.inl (by exact_mod_cast hr.ne')) (Or.inl ENNReal.coe_ne_top),
    one_mul] at h3
  exact h3

/-- **Lower bound of manuscript Theorem `thm:fiberdim`**:
`d_w = liminf_k (s_k / k) log₂ 3 ≤ dim_H X_w`. -/
theorem ofReal_lowerExponent_le_dimH_binaryFiber (w : ℕ → Bool) :
    ENNReal.ofReal (lowerExponent w) ≤ dimH (binaryFiber w) := by
  refine le_of_forall_lt_imp_le_of_dense fun c hc => ?_
  have hctop : c ≠ ⊤ := ne_top_of_lt hc
  rcases eq_or_ne c 0 with rfl | hc0
  · exact bot_le
  have hcpos : 0 < c.toReal := ENNReal.toReal_pos hc0 hctop
  have hlt : c.toReal < lowerExponent w := (ENNReal.lt_ofReal_iff_toReal_lt hctop).mp hc
  have h := ofReal_le_dimH_binaryFiber_of_lt w hcpos hlt
  rwa [ENNReal.ofReal_toReal hctop] at h

/-! ## Part 4 (F4): the theorem -/

/-- **Manuscript Theorem `thm:fiberdim` (binary fiber dimension)**: for every
infinite binary word `w`, the set `X_w ⊂ E₂` of states with binary itinerary
`w` has Hausdorff dimension `d_w = liminf_k (s_k / k) log₂ 3`, with `s_k` the
number of ones of `w` before time `k`.  No hypothesis on `w` is needed.  The
dimension is that of Mathlib's product metric on `ℤ_[2] × ℤ_[2]`, which is the
metric `d(z,z') = 2^{-min(v₂(a-a'), v₂(b-b'))}` of the manuscript
(`e2Dist_eq_dist`). -/
theorem dimH_binaryFiber (w : ℕ → Bool) :
    dimH (binaryFiber w) = ENNReal.ofReal (lowerExponent w) :=
  le_antisymm (dimH_binaryFiber_le w) (ofReal_lowerExponent_le_dimH_binaryFiber w)

/-- Manuscript Theorem `thm:fiberdim` with `d_w` written out as the lower
limit. -/
theorem dimH_binaryFiber_eq_liminf (w : ℕ → Bool) :
    dimH (binaryFiber w) = ENNReal.ofReal
      (liminf (fun k : ℕ => ((oddCount w k : ℝ) / (k : ℝ)) * Real.logb 2 3) atTop) :=
  dimH_binaryFiber w

/-- Manuscript Theorem `thm:fiberdim`, real-valued form: the Hausdorff
dimension of the fiber is finite and equals `d_w`. -/
theorem toReal_dimH_binaryFiber (w : ℕ → Bool) :
    (dimH (binaryFiber w)).toReal = lowerExponent w := by
  rw [dimH_binaryFiber, ENNReal.toReal_ofReal (lowerExponent_nonneg w)]

/-- Manuscript Theorem `thm:fiberdim`, both sentences: the Hausdorff dimension
of the fiber is `d_w`, and the homogeneous multiplier `3^{s_k}/2^k` has lower
logarithmic growth rate `(dim_H X_w - 1) log 2`. -/
theorem binaryFiber_dimension_and_growth (w : ℕ → Bool) :
    dimH (binaryFiber w) = ENNReal.ofReal (lowerExponent w) ∧
    liminf (fun n : ℕ =>
        Real.log ((3 : ℝ) ^ (oddCount w n) / (2 : ℝ) ^ n) / (n : ℝ)) atTop =
      ((dimH (binaryFiber w)).toReal - 1) * Real.log 2 := by
  refine ⟨dimH_binaryFiber w, ?_⟩
  rw [toReal_dimH_binaryFiber]
  exact liminf_log_multiplier w

/-! ## Part 5: edge cases and consequences -/

/-- The fiber dimension never exceeds `log₂ 3`. -/
theorem dimH_binaryFiber_le_logb (w : ℕ → Bool) :
    dimH (binaryFiber w) ≤ ENNReal.ofReal (Real.logb 2 3) := by
  rw [dimH_binaryFiber]
  exact ENNReal.ofReal_le_ofReal (lowerExponent_le w)

/-- Every value in `[0, log₂ 3]` is the Hausdorff dimension of a binary fiber. -/
theorem exists_dimH_binaryFiber_eq {d : ℝ} (h0 : 0 ≤ d) (h1 : d ≤ Real.logb 2 3) :
    ∃ w : ℕ → Bool, dimH (binaryFiber w) = ENNReal.ofReal d := by
  obtain ⟨w, hw⟩ := exists_lowerExponent_eq h0 h1
  exact ⟨w, by rw [dimH_binaryFiber, hw]⟩

/-- The hypothesis `d_w < 1` of manuscript Theorem `thm:subcritical`, read as a
statement about the Hausdorff dimension of the fiber. -/
theorem dimH_binaryFiber_lt_one_iff (w : ℕ → Bool) :
    dimH (binaryFiber w) < 1 ↔ lowerExponent w < 1 := by
  rw [dimH_binaryFiber, ENNReal.ofReal_lt_one]

/-- The integer-power hypothesis `Subcritical` of the discrete critical theorem
is the condition that the binary fiber has Hausdorff dimension less than one. -/
theorem subcritical_iff_dimH_binaryFiber_lt_one (w : ℕ → Bool) :
    Subcritical w ↔ dimH (binaryFiber w) < 1 := by
  rw [dimH_binaryFiber_lt_one_iff, subcritical_iff_lowerExponent_lt_one]

/-- Edge case, all ones: the fiber of the constant word `true` (all colours
nonzero) has dimension `log₂ 3`. -/
theorem dimH_binaryFiber_const_true :
    dimH (binaryFiber fun _ => true) = ENNReal.ofReal (Real.logb 2 3) := by
  rw [dimH_binaryFiber, lowerExponent_const_true]

/-- The fiber of the balanced word `criticalWord` has dimension exactly one. -/
theorem dimH_binaryFiber_criticalWord : dimH (binaryFiber criticalWord) = 1 := by
  rw [dimH_binaryFiber, lowerExponent_criticalWord, ENNReal.ofReal_one]

/-- The origin of `E₂` has the constant colour itinerary `zero`. -/
theorem padicCode_origin (n : ℕ) : padicCode (0 : ℤ_[2] × ℤ_[2]) n = CarryColor.zero := by
  have h0 : (0 : ℤ_[2] × ℤ_[2]) = intToE2 (0, 0) :=
    Prod.ext (by simp [intToE2]) (by simp [intToE2])
  have horb : ∀ m, orbit (0, 0) m = (0, 0) := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [orbit, ih]
      simp [step]
  rw [h0, padicCode_intToE2, horb]
  simp [colorOf]

/-- Edge case, all zeros: the fiber of the constant word `false` is the single
point `0`. -/
theorem binaryFiber_const_false : binaryFiber (fun _ => false) = {0} := by
  ext z
  rw [mem_binaryFiber_iff, mem_singleton_iff]
  constructor
  · intro h
    apply padicCode_injective
    funext n
    rw [padicCode_origin]
    simpa using h n
  · rintro rfl n
    simp [padicCode_origin]

/-- Edge case, all zeros: dimension `0`, computed directly from
`binaryFiber_const_false` (and in agreement with `dimH_binaryFiber` and
`lowerExponent_const_false`). -/
theorem dimH_binaryFiber_const_false : dimH (binaryFiber fun _ => false) = 0 := by
  rw [binaryFiber_const_false, dimH_singleton]

private theorem binaryFiber_prefix_injOn (w : ℕ → Bool) (N : ℕ)
    (hN : ∀ n ≥ N, w n = false) :
    Set.InjOn (fun z : ℤ_[2] × ℤ_[2] => fun i : Fin N => padicCode z i) (binaryFiber w) := by
  intro z hz z' hz' h
  apply padicCode_injective
  funext n
  by_cases hn : n < N
  · exact congrFun h ⟨n, hn⟩
  · have hw := hN n (not_lt.mp hn)
    have h1 := hz n
    have h2 := hz' n
    rw [hw] at h1 h2
    simp only [ne_eq, Bool.false_eq_true, iff_false, not_not] at h1 h2
    rw [h1, h2]

private theorem binaryFiber_prefix_image (w : ℕ → Bool) (N : ℕ) :
    (fun z : ℤ_[2] × ℤ_[2] => fun i : Fin N => padicCode z i) '' binaryFiber w =
      (binaryFiberPrefixes w N : Set (Fin N → CarryColor)) := by
  ext c
  rw [Finset.mem_coe, mem_binaryFiberPrefixes_iff_exists, mem_image]
  constructor
  · rintro ⟨z, hz, rfl⟩
    exact ⟨z, hz, fun _ => rfl⟩
  · rintro ⟨z, hz, hzc⟩
    exact ⟨z, hz, funext hzc⟩

/-- Edge case, eventually zero: if `w n = false` for all `n ≥ N`, the fiber is
finite. -/
theorem finite_binaryFiber_of_eventually_false (w : ℕ → Bool) (N : ℕ)
    (hN : ∀ n ≥ N, w n = false) : (binaryFiber w).Finite := by
  refine Set.Finite.of_finite_image ?_ (binaryFiber_prefix_injOn w N hN)
  rw [binaryFiber_prefix_image]
  exact Finset.finite_toSet _

/-- Edge case, eventually zero: if `w n = false` for all `n ≥ N`, the fiber has
exactly `3^{s_N}` points (so it is a single point only when `w` has no ones). -/
theorem ncard_binaryFiber_of_eventually_false (w : ℕ → Bool) (N : ℕ)
    (hN : ∀ n ≥ N, w n = false) : Set.ncard (binaryFiber w) = 3 ^ oddCount w N := by
  rw [← (binaryFiber_prefix_injOn w N hN).ncard_image, binaryFiber_prefix_image,
    Set.ncard_coe_finset, card_binaryFiberPrefixes]

/-- Edge case, eventually zero: the fiber has dimension `0`, computed directly
from its finiteness (independently of `dimH_binaryFiber`). -/
theorem dimH_binaryFiber_of_eventually_false (w : ℕ → Bool) (N : ℕ)
    (hN : ∀ n ≥ N, w n = false) : dimH (binaryFiber w) = 0 :=
  dimH_finite (finite_binaryFiber_of_eventually_false w N hN)

/-- Edge case, eventually zero: the exponent `d_w` vanishes, computed directly
from the definition; with `dimH_binaryFiber_of_eventually_false` this checks
`dimH_binaryFiber` independently on these words. -/
theorem lowerExponent_eq_zero_of_eventually_false (w : ℕ → Bool) (N : ℕ)
    (hN : ∀ n ≥ N, w n = false) : lowerExponent w = 0 := by
  by_contra hne
  have hpos : 0 < lowerExponent w := lt_of_le_of_ne (lowerExponent_nonneg w) (Ne.symm hne)
  refine infinite_ones_of_lowerExponent_pos w hpos ((Set.finite_lt_nat N).subset ?_)
  intro n hn
  by_contra hlt
  have hw := hN n (not_lt.mp hlt)
  rw [mem_ofPred_eq] at hn
  rw [hn] at hw
  exact Bool.noConfusion hw

#print axioms ncard_binaryFiber_prefixes
#print axioms ncard_cylinders_meeting_binaryFiber
#print axioms isCompact_binaryFiber
#print axioms dimH_binaryFiber_le
#print axioms ofReal_lowerExponent_le_dimH_binaryFiber
#print axioms dimH_binaryFiber
#print axioms binaryFiber_dimension_and_growth
#print axioms subcritical_iff_dimH_binaryFiber_lt_one
#print axioms ncard_binaryFiber_of_eventually_false
#print axioms lowerExponent_eq_zero_of_eventually_false

end ColoredCarry
