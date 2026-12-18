import ColoredCarry.Rational
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.LiminfLimsup

/-!
# The analytic form of the subcritical hypothesis

Manuscript `paper/colored_carry_geometry.tex`, the paragraph after
Theorem `thm:subcritical` (lines 300-305), asserts without proof that the
integer-power hypothesis `Subcritical` used by the discrete theorem
`subcritical_eventuallyPeriodic` is the same condition as `d_w < 1`, where

  `d_w = liminf_{k → ∞} (s_k / k) * log_2 3`

and `s_k` is the number of ones of the binary word `w` before time `k`.
This file proves that equivalence, with no extra hypotheses, and restates the
verified discrete theorems with the real-analytic hypothesis.

## Main results

* `lowerExponent_nonneg`, `lowerExponent_le`, `exists_lowerExponent_eq`:
  the range of `d_w` is exactly `[0, log_2 3]`.
* `subcritical_iff_lowerExponent_lt_one`: `Subcritical w ↔ lowerExponent w < 1`.
* `lowerExponent_le_of_frequently_adjusted_lt`,
  `frequently_adjusted_lt_of_lowerExponent_lt`: the two quantitative halves for
  a fixed `K`, exactly as sketched in the manuscript.
* `eventuallyPeriodic_of_lowerExponent_lt_one`,
  `one_le_lowerExponent_of_not_eventuallyPeriodic`,
  `rational_lowerExponent_repeat`: manuscript Theorem `thm:subcritical` in the
  forms already verified discretely (integer points; rational points with a
  fixed odd denominator in numerator coordinates).
* `liminf_log_multiplier`: the lower logarithmic growth rate of `3^{s_n}/2^n`
  is `(d_w - 1) log 2` (last sentence of manuscript Theorem `thm:fiberdim`).
* Sharpness: `subcritical_const_false`, `not_subcritical_const_true`,
  `lowerExponent_criticalWord` (a word with `d_w = 1` exactly), and
  `fixed_K_boundary_can_fail`, `fixed_K_boundary_can_hold` (for a fixed `K`
  the boundary value `d_w = 1 - log_2 (1 + 1/K)` is genuinely undecided).

## Scope

`lowerExponent w` is *defined* here as the lower odd-frequency exponent.
Nothing in this file identifies it with a Hausdorff dimension; the dimension
half of manuscript Theorem `thm:fiberdim` is proved in `FiberDimension.lean`
(`dimH_binaryFiber`).

## Conventions

The term of index `0` is `0 / 0 * log_2 3 = 0` in Lean; a single term does not
affect a `liminf` along `atTop`.  The real numbers are only conditionally
complete, so every `liminf` lemma below is applied together with an explicit
boundedness proof (`exponentTerm_isBoundedUnder_ge`,
`exponentTerm_isBoundedUnder_le`, `exponentTerm_isCoboundedUnder_ge`).
-/

namespace ColoredCarry

open Filter

/-- The manuscript's `d_w` as the lower odd-frequency exponent
(not by itself a Hausdorff dimension claim; see `dimH_binaryFiber` in
`FiberDimension.lean`). -/
noncomputable def lowerExponent (w : ℕ → Bool) : ℝ :=
  Filter.liminf (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3) Filter.atTop

/-! ### Elementary bounds -/

theorem oddCount_le (w : ℕ → Bool) (n : ℕ) : oddCount w n ≤ n := by
  induction n with
  | zero => simp [oddCount]
  | succ n ih =>
    rw [oddCount]
    split <;> omega

theorem log_two_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)

theorem one_lt_logb_two_three : 1 < Real.logb 2 3 := by
  rw [← Real.log_div_log, lt_div_iff₀ log_two_pos, one_mul]
  exact Real.log_lt_log (by norm_num) (by norm_num)

theorem logb_two_three_pos : 0 < Real.logb 2 3 :=
  lt_trans zero_lt_one one_lt_logb_two_three

theorem exponentTerm_nonneg (w : ℕ → Bool) (n : ℕ) :
    0 ≤ ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3 :=
  mul_nonneg (div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)) logb_two_three_pos.le

theorem exponentTerm_le (w : ℕ → Bool) (n : ℕ) :
    ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3 ≤ Real.logb 2 3 := by
  have h : (oddCount w n : ℝ) / (n : ℝ) ≤ 1 :=
    div_le_one_of_le₀ (by exact_mod_cast oddCount_le w n) (Nat.cast_nonneg n)
  calc ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3
      ≤ 1 * Real.logb 2 3 := mul_le_mul_of_nonneg_right h logb_two_three_pos.le
    _ = Real.logb 2 3 := one_mul _

/-- The sequence defining `lowerExponent` is bounded below (by `0`). -/
theorem exponentTerm_isBoundedUnder_ge (w : ℕ → Bool) :
    IsBoundedUnder (· ≥ ·) atTop
      (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3) :=
  isBoundedUnder_of ⟨0, fun n => exponentTerm_nonneg w n⟩

/-- The sequence defining `lowerExponent` is bounded above (by `log_2 3`). -/
theorem exponentTerm_isBoundedUnder_le (w : ℕ → Bool) :
    IsBoundedUnder (· ≤ ·) atTop
      (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3) :=
  isBoundedUnder_of ⟨Real.logb 2 3, fun n => exponentTerm_le w n⟩

theorem exponentTerm_isCoboundedUnder_ge (w : ℕ → Bool) :
    IsCoboundedUnder (· ≥ ·) atTop
      (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3) :=
  (exponentTerm_isBoundedUnder_le w).isCoboundedUnder_ge

theorem lowerExponent_nonneg (w : ℕ → Bool) : 0 ≤ lowerExponent w :=
  le_liminf_of_le (exponentTerm_isCoboundedUnder_ge w)
    (Eventually.of_forall (exponentTerm_nonneg w))

theorem lowerExponent_le (w : ℕ → Bool) : lowerExponent w ≤ Real.logb 2 3 :=
  liminf_le_of_frequently_le (Frequently.of_forall (exponentTerm_le w))
    (exponentTerm_isBoundedUnder_ge w)

#print axioms lowerExponent_nonneg
#print axioms lowerExponent_le

/-! ### The logarithmic form of the integer inequality -/

/-- Exact logarithmic form of the integer inequality in `Subcritical`,
for positive `K` and positive `C`.  No restriction on `n`. -/
theorem adjusted_lt_iff_log (K C : ℕ) (w : ℕ → Bool) (n : ℕ) (hK : 0 < K) (hC : 0 < C) :
    C * adjusted K w n < (2*K)^n ↔
      Real.log C + (oddCount w n : ℝ) * Real.log 3 + (n : ℝ) * Real.log ((K : ℝ) + 1) <
        (n : ℝ) * (Real.log 2 + Real.log K) := by
  have hC' : (0 : ℝ) < C := by exact_mod_cast hC
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  rw [adjusted_eq, ← @Nat.cast_lt ℝ]
  push_cast
  rw [← Real.log_lt_log_iff (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_pow, Real.log_pow, Real.log_pow, Real.log_mul (by norm_num) hK'.ne']
  constructor <;> intro h <;> linarith

/-- For `n ≥ 1` the homogeneous exponent `s_n log 3` is the term of the
`lowerExponent` sequence times `n log 2`. -/
theorem oddCount_mul_log_three (w : ℕ → Bool) (n : ℕ) (hn : 0 < n) :
    (oddCount w n : ℝ) * Real.log 3 =
      ((oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3) * ((n : ℝ) * Real.log 2) := by
  have h2 : Real.log 2 ≠ 0 := log_two_pos.ne'
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [← Real.log_div_log]
  field_simp

/-- The manuscript's tilt `log_2 (1 + 1/K)`, in natural logarithms. -/
theorem tilt_mul_log_two (K : ℕ) (hK : 0 < K) :
    Real.logb 2 (1 + 1 / (K : ℝ)) * Real.log 2 = Real.log ((K : ℝ) + 1) - Real.log K := by
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  have h2 : Real.log 2 ≠ 0 := log_two_pos.ne'
  have he : 1 + 1 / (K : ℝ) = ((K : ℝ) + 1) / K := by field_simp
  rw [he, ← Real.log_div_log, Real.log_div (by positivity) hK'.ne']
  field_simp

theorem tilt_pos (K : ℕ) (hK : 0 < K) : 0 < Real.logb 2 (1 + 1 / (K : ℝ)) := by
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  apply Real.logb_pos (by norm_num)
  have : 0 < 1 / (K : ℝ) := by positivity
  linarith

/-- The tilt can be made arbitrarily small by choosing `K` large. -/
theorem exists_tilt_lt {ε : ℝ} (hε : 0 < ε) :
    ∃ K : ℕ, 0 < K ∧ Real.logb 2 (1 + 1 / (K : ℝ)) < ε := by
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (mul_pos hε log_two_pos)
  refine ⟨m + 1, Nat.succ_pos m, ?_⟩
  have hpos : (0 : ℝ) < 1 + 1 / ((m + 1 : ℕ) : ℝ) := by positivity
  have hlog := Real.log_le_sub_one_of_pos hpos
  rw [← Real.log_div_log, div_lt_iff₀ log_two_pos]
  push_cast at hlog ⊢
  linarith

/-! ### The two quantitative halves, for a fixed `K` -/

/-- Manuscript: "Conversely `C = 1` gives `d_w ≤ 1 - log_2 (1 + 1/K)`."
Only the instance `C = 1` of the integer hypothesis is used. -/
theorem lowerExponent_le_of_frequently_adjusted_lt (w : ℕ → Bool) (K : ℕ) (hK : 0 < K)
    (h : ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ adjusted K w n < (2*K)^n) :
    lowerExponent w ≤ 1 - Real.logb 2 (1 + 1 / (K : ℝ)) := by
  refine liminf_le_of_frequently_le ?_ (exponentTerm_isBoundedUnder_ge w)
  rw [frequently_atTop]
  intro N
  obtain ⟨n, hn, hlt⟩ := h (N + 1)
  have hn0 : 0 < n := by omega
  refine ⟨n, by omega, ?_⟩
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn0
  have hlog := (adjusted_lt_iff_log K 1 w n hK Nat.one_pos).mp (by simpa using hlt)
  rw [Nat.cast_one, Real.log_one, zero_add, oddCount_mul_log_three w n hn0] at hlog
  have htilt := tilt_mul_log_two K hK
  have hpos : 0 < (n : ℝ) * Real.log 2 := mul_pos hn' log_two_pos
  have key : ((oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3) * ((n : ℝ) * Real.log 2) <
      (1 - Real.logb 2 (1 + 1 / (K : ℝ))) * ((n : ℝ) * Real.log 2) := by
    have e : (1 - Real.logb 2 (1 + 1 / (K : ℝ))) * ((n : ℝ) * Real.log 2) =
        (n : ℝ) * Real.log 2 -
          (n : ℝ) * (Real.logb 2 (1 + 1 / (K : ℝ)) * Real.log 2) := by ring
    rw [e, htilt]
    linarith
  exact (lt_of_mul_lt_mul_right key hpos.le).le

/-- Manuscript: "For `d_w < 1` choose `K` making this tilt smaller than
`(1 - d_w) log 2`."  Any `K` with `d_w < 1 - log_2 (1 + 1/K)` works, for every
`C` and `N`. -/
theorem frequently_adjusted_lt_of_lowerExponent_lt (w : ℕ → Bool) (K : ℕ) (hK : 0 < K)
    (h : lowerExponent w < 1 - Real.logb 2 (1 + 1 / (K : ℝ))) :
    ∀ C N : ℕ, ∃ n : ℕ, N ≤ n ∧ C * adjusted K w n < (2*K)^n := by
  intro C N
  rcases Nat.eq_zero_or_pos C with hC | hC
  · refine ⟨N, le_rfl, ?_⟩
    rw [hC, zero_mul]
    positivity
  -- an intermediate level strictly between `d_w` and `1 - tilt`
  set τ : ℝ := Real.logb 2 (1 + 1 / (K : ℝ)) with hτ
  set c : ℝ := (lowerExponent w + (1 - τ)) / 2 with hc
  have hc1 : lowerExponent w < c := by rw [hc]; linarith
  have hc2 : c < 1 - τ := by rw [hc]; linarith
  have hfreq := frequently_lt_of_liminf_lt (exponentTerm_isCoboundedUnder_ge w) hc1
  rw [frequently_atTop] at hfreq
  -- the gap absorbs the constant `C`
  have hη : 0 < (1 - τ - c) * Real.log 2 := mul_pos (by linarith) log_two_pos
  obtain ⟨M, hM⟩ := exists_nat_gt (Real.log C / ((1 - τ - c) * Real.log 2))
  rw [div_lt_iff₀ hη] at hM
  obtain ⟨n, hn, hlt⟩ := hfreq (max N (max M 1))
  have hnN : N ≤ n := le_trans (le_max_left _ _) hn
  have hnM : M ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hn0 : 0 < n := lt_of_lt_of_le Nat.one_pos
    (le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn)
  refine ⟨n, hnN, ?_⟩
  rw [adjusted_lt_iff_log K C w n hK hC, oddCount_mul_log_three w n hn0]
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn0
  have hpos : 0 < (n : ℝ) * Real.log 2 := mul_pos hn' log_two_pos
  have htilt : τ * Real.log 2 = Real.log ((K : ℝ) + 1) - Real.log K := tilt_mul_log_two K hK
  have h1 : ((oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3) * ((n : ℝ) * Real.log 2) <
      c * ((n : ℝ) * Real.log 2) := mul_lt_mul_of_pos_right hlt hpos
  have h2 : Real.log C < (n : ℝ) * ((1 - τ - c) * Real.log 2) := by
    have hMn : (M : ℝ) ≤ n := by exact_mod_cast hnM
    calc Real.log C < (M : ℝ) * ((1 - τ - c) * Real.log 2) := hM
      _ ≤ (n : ℝ) * ((1 - τ - c) * Real.log 2) := mul_le_mul_of_nonneg_right hMn hη.le
  have h3 : (n : ℝ) * (τ * Real.log 2) =
      (n : ℝ) * Real.log ((K : ℝ) + 1) - (n : ℝ) * Real.log K := by
    rw [htilt]; ring
  nlinarith [h1, h2, h3]

/-- With `K = 1` the integer inequality never holds (already for `C = 1`). -/
theorem not_adjusted_one_lt (w : ℕ → Bool) (n : ℕ) : ¬ adjusted 1 w n < (2 * 1) ^ n := by
  rw [adjusted_eq, not_lt]
  calc (2 * 1) ^ n = (1 + 1) ^ n * 1 := by norm_num
    _ ≤ (1 + 1) ^ n * 3 ^ oddCount w n :=
      Nat.mul_le_mul_left _ (Nat.one_le_pow _ _ (by norm_num))

/-! ### The equivalence -/

/-- **Manuscript lines 300-305.**  The integer-power hypothesis of the discrete
critical theorem is exactly the strict inequality `d_w < 1`. -/
theorem subcritical_iff_lowerExponent_lt_one (w : ℕ → Bool) :
    Subcritical w ↔ lowerExponent w < 1 := by
  constructor
  · rintro ⟨K, hK, h⟩
    have hle := lowerExponent_le_of_frequently_adjusted_lt w K hK
      (fun N => by simpa using h 1 N)
    have hpos := tilt_pos K hK
    linarith
  · intro h
    obtain ⟨K, hK, hτ⟩ := exists_tilt_lt (sub_pos.mpr h)
    exact ⟨K, hK, frequently_adjusted_lt_of_lowerExponent_lt w K hK (by linarith)⟩

#print axioms subcritical_iff_lowerExponent_lt_one

/-- The constant `C` in `Subcritical` is redundant: the instance `C = 1`
already forces the full hypothesis (for a possibly larger `K`). -/
theorem subcritical_iff_exists_frequently_adjusted_lt (w : ℕ → Bool) :
    Subcritical w ↔
      ∃ K : ℕ, 0 < K ∧ ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ adjusted K w n < (2*K)^n := by
  constructor
  · rintro ⟨K, hK, h⟩
    exact ⟨K, hK, fun N => by simpa using h 1 N⟩
  · rintro ⟨K, hK, h⟩
    rw [subcritical_iff_lowerExponent_lt_one]
    have hle := lowerExponent_le_of_frequently_adjusted_lt w K hK h
    have hpos := tilt_pos K hK
    linarith

#print axioms subcritical_iff_exists_frequently_adjusted_lt

/-! ### The verified discrete theorems with the analytic hypothesis -/

/-- Manuscript Theorem `thm:subcritical` for integer points: `d_w < 1` for the
itinerary of `z` forces a repeated state. -/
theorem eventuallyPeriodic_of_lowerExponent_lt_one (z : Point)
    (h : lowerExponent (code z) < 1) : EventuallyPeriodic z :=
  subcritical_eventuallyPeriodic z ((subcritical_iff_lowerExponent_lt_one (code z)).mpr h)

/-- "Any non-eventually-periodic integer orbit has `d_w ≥ 1`." -/
theorem one_le_lowerExponent_of_not_eventuallyPeriodic (z : Point)
    (h : ¬ EventuallyPeriodic z) : 1 ≤ lowerExponent (code z) := by
  by_contra hlt
  exact h (eventuallyPeriodic_of_lowerExponent_lt_one z (not_le.mp hlt))

/-- Manuscript Theorem `thm:subcritical` for rational points with a fixed odd
common denominator `q`, in numerator coordinates. -/
theorem rational_lowerExponent_repeat {q : ℤ} (hq : q % 2 = 1) (z : Point)
    (hs : lowerExponent (fun i => binaryOdd (numeratorOrbit q z i)) < 1) :
    ∃ i j : ℕ, i < j ∧ numeratorOrbit q z i = numeratorOrbit q z j :=
  rational_subcritical_repeat hq z ((subcritical_iff_lowerExponent_lt_one _).mpr hs)

#print axioms eventuallyPeriodic_of_lowerExponent_lt_one
#print axioms one_le_lowerExponent_of_not_eventuallyPeriodic
#print axioms rational_lowerExponent_repeat

/-! ### Lower logarithmic growth rate of the homogeneous multiplier

The last sentence of manuscript Theorem `thm:fiberdim`.  This is a statement
about the sequence `3^{s_n} / 2^n` alone; no dimension theory is involved. -/

/-- For `n ≥ 1` the normalised logarithm of the homogeneous multiplier is an
affine function of the term of the `lowerExponent` sequence. -/
theorem log_multiplier_div (w : ℕ → Bool) (n : ℕ) (hn : 0 < n) :
    Real.log ((3 : ℝ) ^ (oddCount w n) / (2 : ℝ) ^ n) / (n : ℝ) =
      ((oddCount w n : ℝ) / (n : ℝ) * Real.logb 2 3 - 1) * Real.log 2 := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [Real.log_div (by positivity) (by positivity), Real.log_pow, Real.log_pow,
    oddCount_mul_log_three w n hn]
  field_simp

/-- "Its real homogeneous multiplier `3^{s_k}/2^k` has lower logarithmic growth
rate `(d_w - 1) log 2`." -/
theorem liminf_log_multiplier (w : ℕ → Bool) :
    Filter.liminf (fun n : ℕ =>
        Real.log ((3 : ℝ) ^ (oddCount w n) / (2 : ℝ) ^ n) / (n : ℝ)) Filter.atTop =
      (lowerExponent w - 1) * Real.log 2 := by
  have hmono : Monotone (fun x : ℝ => (x - 1) * Real.log 2) := by
    intro x y hxy
    exact mul_le_mul_of_nonneg_right (by linarith) log_two_pos.le
  have hcont : Continuous (fun x : ℝ => (x - 1) * Real.log 2) := by fun_prop
  have hmap := hmono.map_liminf_of_continuousAt
    (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3) hcont.continuousAt
    (exponentTerm_isCoboundedUnder_ge w) (exponentTerm_isBoundedUnder_ge w)
  have hcongr : Filter.liminf (fun n : ℕ =>
        Real.log ((3 : ℝ) ^ (oddCount w n) / (2 : ℝ) ^ n) / (n : ℝ)) Filter.atTop =
      Filter.liminf ((fun x : ℝ => (x - 1) * Real.log 2) ∘
        (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3)) Filter.atTop := by
    apply liminf_congr
    filter_upwards [eventually_gt_atTop 0] with n hn
    exact log_multiplier_div w n hn
  rw [hcongr, ← hmap]
  rfl

#print axioms liminf_log_multiplier

/-! ### Sharpness witnesses

The criterion is neither vacuous nor trivial: the all-even word is
subcritical with `d_w = 0`, the all-odd word is supercritical with
`d_w = log_2 3 > 1`, and an explicit balanced word sits exactly at the critical
value `d_w = 1`, where `Subcritical` fails. -/

theorem oddCount_const_false (n : ℕ) : oddCount (fun _ => false) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [oddCount, ih]

theorem oddCount_const_true (n : ℕ) : oddCount (fun _ => true) n = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [oddCount, ih]

theorem lowerExponent_const_false : lowerExponent (fun _ => false) = 0 := by
  unfold lowerExponent
  have h : (fun n : ℕ => ((oddCount (fun _ => false) n : ℝ) / (n : ℝ)) * Real.logb 2 3) =
      fun _ => (0 : ℝ) := by
    funext n
    rw [oddCount_const_false, Nat.cast_zero, zero_div, zero_mul]
  rw [h]
  exact liminf_const 0

theorem subcritical_const_false : Subcritical (fun _ => false) := by
  rw [subcritical_iff_lowerExponent_lt_one, lowerExponent_const_false]
  exact zero_lt_one

theorem lowerExponent_const_true : lowerExponent (fun _ => true) = Real.logb 2 3 := by
  unfold lowerExponent
  have h : (fun n : ℕ => ((oddCount (fun _ => true) n : ℝ) / (n : ℝ)) * Real.logb 2 3) =ᶠ[atTop]
      fun _ => Real.logb 2 3 := by
    filter_upwards [eventually_gt_atTop 0] with n hn
    have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
    rw [oddCount_const_true, div_self hn', one_mul]
  exact (liminf_congr h).trans (liminf_const _)

theorem one_lt_lowerExponent_const_true : 1 < lowerExponent (fun _ => true) := by
  rw [lowerExponent_const_true]
  exact one_lt_logb_two_three

theorem not_subcritical_const_true : ¬ Subcritical (fun _ => true) := by
  rw [subcritical_iff_lowerExponent_lt_one, lowerExponent_const_true]
  exact not_lt.mpr one_lt_logb_two_three.le

#print axioms lowerExponent_const_false
#print axioms subcritical_const_false
#print axioms lowerExponent_const_true
#print axioms not_subcritical_const_true

/-! #### A word exactly at the critical value

The mechanical (Beatty) word of slope `log_3 2`: position `n` is odd exactly
when `⌊(n+1) log_3 2⌋ > ⌊n log_3 2⌋`.  Its odd count is `⌊n log_3 2⌋`, so the
odd frequency converges to `log_3 2` and `d_w = 1`. -/

theorem logb_three_two_pos : 0 < Real.logb 3 2 :=
  Real.logb_pos (by norm_num) (by norm_num)

theorem logb_three_two_lt_one : Real.logb 3 2 < 1 := by
  have h3 : 0 < Real.log 3 := Real.log_pos (by norm_num)
  rw [← Real.log_div_log, div_lt_one h3]
  exact Real.log_lt_log (by norm_num) (by norm_num)

theorem logb_three_two_mul_logb_two_three : Real.logb 3 2 * Real.logb 2 3 = 1 := by
  have h2 : Real.log 2 ≠ 0 := log_two_pos.ne'
  have h3 : Real.log 3 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  rw [← Real.log_div_log, ← Real.log_div_log]
  field_simp

/-- The mechanical word of slope `log_3 2`. -/
noncomputable def criticalWord (n : ℕ) : Bool :=
  decide (⌊(n : ℝ) * Real.logb 3 2⌋₊ < ⌊((n : ℝ) + 1) * Real.logb 3 2⌋₊)

theorem oddCount_criticalWord (n : ℕ) :
    oddCount criticalWord n = ⌊(n : ℝ) * Real.logb 3 2⌋₊ := by
  induction n with
  | zero => simp [oddCount]
  | succ n ih =>
    have hθ0 := logb_three_two_pos.le
    have hθ1 := logb_three_two_lt_one.le
    have hx : 0 ≤ (n : ℝ) * Real.logb 3 2 := by positivity
    have hmono : ⌊(n : ℝ) * Real.logb 3 2⌋₊ ≤ ⌊((n : ℝ) + 1) * Real.logb 3 2⌋₊ :=
      Nat.floor_mono (by nlinarith)
    have hup : ⌊((n : ℝ) + 1) * Real.logb 3 2⌋₊ ≤ ⌊(n : ℝ) * Real.logb 3 2⌋₊ + 1 := by
      rw [← Nat.floor_add_one hx]
      exact Nat.floor_mono (by nlinarith)
    rw [oddCount, ih, criticalWord]
    push_cast
    by_cases hlt : ⌊(n : ℝ) * Real.logb 3 2⌋₊ < ⌊((n : ℝ) + 1) * Real.logb 3 2⌋₊
    · simp only [hlt, decide_true, ↓reduceIte]
      omega
    · simp only [hlt, decide_false, Bool.false_eq_true, ↓reduceIte]
      omega

theorem lowerExponent_criticalWord : lowerExponent criticalWord = 1 := by
  have ht : Tendsto (fun n : ℕ => (⌊Real.logb 3 2 * (n : ℝ)⌋₊ : ℝ) / (n : ℝ)) atTop
      (nhds (Real.logb 3 2)) :=
    (tendsto_nat_floor_mul_div_atTop logb_three_two_pos.le).comp tendsto_natCast_atTop_atTop
  have ht2 := ht.mul_const (Real.logb 2 3)
  rw [logb_three_two_mul_logb_two_three] at ht2
  unfold lowerExponent
  have h : (fun n : ℕ => ((oddCount criticalWord n : ℝ) / (n : ℝ)) * Real.logb 2 3) =
      fun n : ℕ => (⌊Real.logb 3 2 * (n : ℝ)⌋₊ : ℝ) / (n : ℝ) * Real.logb 2 3 := by
    funext n
    rw [oddCount_criticalWord, mul_comm (n : ℝ)]
  rw [h]
  exact ht2.liminf_eq

/-- At the critical value the integer hypothesis fails, so the discrete
theorem says nothing about this itinerary. -/
theorem not_subcritical_criticalWord : ¬ Subcritical criticalWord := by
  rw [subcritical_iff_lowerExponent_lt_one, lowerExponent_criticalWord]
  exact lt_irrefl 1

#print axioms oddCount_criticalWord
#print axioms lowerExponent_criticalWord
#print axioms not_subcritical_criticalWord

/-! #### Mechanical words: every exponent in `[0, log_2 3]` is attained

For a slope `θ ∈ [0,1]` and a clock `m` (nondecreasing, unit steps, `m 0 = 0`)
the word that is odd at `n` exactly when `⌊m (n+1) θ⌋ > ⌊m n θ⌋` has odd count
`⌊m n θ⌋`.  With the identity clock this is the Beatty word of slope `θ`; with
the delayed clock `n - ⌊√n⌋` the odd count lags behind `n θ` by an unbounded
but sublinear amount. -/

/-- The mechanical word of slope `θ` read along the clock `m`. -/
noncomputable def mechWord (θ : ℝ) (m : ℕ → ℕ) (n : ℕ) : Bool :=
  decide (⌊(m n : ℝ) * θ⌋₊ < ⌊(m (n + 1) : ℝ) * θ⌋₊)

theorem oddCount_mechWord {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 1) {m : ℕ → ℕ} (hm0 : m 0 = 0)
    (hmono : ∀ n, m n ≤ m (n + 1)) (hstep : ∀ n, m (n + 1) ≤ m n + 1) (n : ℕ) :
    oddCount (mechWord θ m) n = ⌊(m n : ℝ) * θ⌋₊ := by
  induction n with
  | zero => simp [oddCount, hm0]
  | succ n ih =>
    have hx : 0 ≤ (m n : ℝ) * θ := by positivity
    have hle : (m n : ℝ) ≤ (m (n + 1) : ℝ) := by exact_mod_cast hmono n
    have hle1 : (m (n + 1) : ℝ) ≤ (m n : ℝ) + 1 := by exact_mod_cast hstep n
    have hmonoF : ⌊(m n : ℝ) * θ⌋₊ ≤ ⌊(m (n + 1) : ℝ) * θ⌋₊ :=
      Nat.floor_mono (mul_le_mul_of_nonneg_right hle h0)
    have hup : ⌊(m (n + 1) : ℝ) * θ⌋₊ ≤ ⌊(m n : ℝ) * θ⌋₊ + 1 := by
      rw [← Nat.floor_add_one hx]
      apply Nat.floor_mono
      have := mul_le_mul_of_nonneg_right hle1 h0
      linarith
    rw [oddCount, ih, mechWord]
    by_cases hlt : ⌊(m n : ℝ) * θ⌋₊ < ⌊(m (n + 1) : ℝ) * θ⌋₊
    · simp only [hlt, decide_true, ↓reduceIte]
      omega
    · simp only [hlt, decide_false, Bool.false_eq_true, ↓reduceIte]
      omega

/-- If the clock has density one, the mechanical word of slope `θ` has odd
frequency `θ` (as a limit), hence `d_w = θ log_2 3`. -/
theorem lowerExponent_mechWord {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 1) {m : ℕ → ℕ} (hm0 : m 0 = 0)
    (hmono : ∀ n, m n ≤ m (n + 1)) (hstep : ∀ n, m (n + 1) ≤ m n + 1)
    (hlim : Tendsto (fun n : ℕ => (m n : ℝ) / (n : ℝ)) atTop (nhds 1)) :
    lowerExponent (mechWord θ m) = θ * Real.logb 2 3 := by
  have hlow : Tendsto (fun n : ℕ => (m n : ℝ) / (n : ℝ) * θ - 1 / (n : ℝ)) atTop
      (nhds (1 * θ - 0)) :=
    (hlim.mul_const θ).sub tendsto_one_div_atTop_nhds_zero_nat
  have hupp : Tendsto (fun n : ℕ => (m n : ℝ) / (n : ℝ) * θ) atTop (nhds (1 * θ)) :=
    hlim.mul_const θ
  rw [one_mul, sub_zero] at hlow
  rw [one_mul] at hupp
  have ht : Tendsto (fun n : ℕ => (⌊(m n : ℝ) * θ⌋₊ : ℝ) / (n : ℝ)) atTop (nhds θ) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le hlow hupp (fun n => ?_) (fun n => ?_)
    · have hfl := Nat.lt_floor_add_one ((m n : ℝ) * θ)
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      calc (m n : ℝ) / (n : ℝ) * θ - 1 / (n : ℝ) = ((m n : ℝ) * θ - 1) / (n : ℝ) := by ring
        _ ≤ (⌊(m n : ℝ) * θ⌋₊ : ℝ) / (n : ℝ) :=
          div_le_div_of_nonneg_right (by linarith) hn
    · have hfl := Nat.floor_le (show 0 ≤ (m n : ℝ) * θ by positivity)
      calc (⌊(m n : ℝ) * θ⌋₊ : ℝ) / (n : ℝ) ≤ ((m n : ℝ) * θ) / (n : ℝ) :=
            div_le_div_of_nonneg_right hfl (Nat.cast_nonneg n)
        _ = (m n : ℝ) / (n : ℝ) * θ := by ring
  have ht2 := ht.mul_const (Real.logb 2 3)
  unfold lowerExponent
  have h : (fun n : ℕ => ((oddCount (mechWord θ m) n : ℝ) / (n : ℝ)) * Real.logb 2 3) =
      fun n : ℕ => (⌊(m n : ℝ) * θ⌋₊ : ℝ) / (n : ℝ) * Real.logb 2 3 := by
    funext n
    rw [oddCount_mechWord h0 h1 hm0 hmono hstep]
  rw [h]
  exact ht2.liminf_eq

theorem tendsto_natCast_div_self :
    Tendsto (fun n : ℕ => ((n : ℕ) : ℝ) / (n : ℝ)) atTop (nhds 1) := by
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  exact (div_self hn').symm

/-- The Beatty word of slope `θ ∈ [0,1]` has `d_w = θ log_2 3`. -/
theorem lowerExponent_beatty {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 1) :
    lowerExponent (mechWord θ (fun n => n)) = θ * Real.logb 2 3 :=
  lowerExponent_mechWord h0 h1 rfl (fun n => Nat.le_succ n) (fun _ => le_rfl)
    tendsto_natCast_div_self

/-- The range of `lowerExponent` is exactly `[0, log_2 3]`
(together with `lowerExponent_nonneg` and `lowerExponent_le`). -/
theorem exists_lowerExponent_eq {d : ℝ} (h0 : 0 ≤ d) (h1 : d ≤ Real.logb 2 3) :
    ∃ w : ℕ → Bool, lowerExponent w = d := by
  refine ⟨mechWord (d / Real.logb 2 3) (fun n => n), ?_⟩
  rw [lowerExponent_beatty (div_nonneg h0 logb_two_three_pos.le)
    ((div_le_one logb_two_three_pos).mpr h1)]
  exact div_mul_cancel₀ d logb_two_three_pos.ne'

#print axioms oddCount_mechWord
#print axioms lowerExponent_mechWord
#print axioms exists_lowerExponent_eq

/-- The explicit critical word is the Beatty word of slope `log_3 2`. -/
theorem criticalWord_eq_mechWord :
    criticalWord = mechWord (Real.logb 3 2) (fun n => n) := by
  funext n
  simp only [criticalWord, mechWord]
  push_cast
  rfl

/-! #### The boundary value for a fixed `K`

For a fixed `K` the two quantitative halves
(`lowerExponent_le_of_frequently_adjusted_lt` and
`frequently_adjusted_lt_of_lowerExponent_lt`) leave the single value
`d_w = 1 - log_2 (1 + 1/K)` undecided.  Both outcomes occur there, so neither
half can be sharpened; this is the precise content of the manuscript's remark
"Neither argument handles equality".  The existential quantifier over `K` in
`Subcritical` is what removes the gap in
`subcritical_iff_lowerExponent_lt_one`. -/

/-- The slope whose density-one mechanical words have
`d_w = 1 - log_2 (1 + 1/K)`. -/
noncomputable def boundarySlope (K : ℕ) : ℝ :=
  (1 - Real.logb 2 (1 + 1 / (K : ℝ))) * Real.logb 3 2

theorem tilt_le_one (K : ℕ) (hK : 0 < K) : Real.logb 2 (1 + 1 / (K : ℝ)) ≤ 1 := by
  have hK' : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have h : 1 / (K : ℝ) ≤ 1 := by
    rw [div_le_one (by linarith)]
    exact hK'
  have hpos : (0 : ℝ) < 1 + 1 / (K : ℝ) := by positivity
  calc Real.logb 2 (1 + 1 / (K : ℝ)) ≤ Real.logb 2 2 :=
        Real.logb_le_logb_of_le (by norm_num) hpos (by linarith)
    _ = 1 := Real.logb_self_eq_one (by norm_num)

theorem boundarySlope_nonneg (K : ℕ) (hK : 0 < K) : 0 ≤ boundarySlope K :=
  mul_nonneg (sub_nonneg.mpr (tilt_le_one K hK)) logb_three_two_pos.le

theorem boundarySlope_le_one (K : ℕ) (hK : 0 < K) : boundarySlope K ≤ 1 := by
  have h1 : 1 - Real.logb 2 (1 + 1 / (K : ℝ)) ≤ 1 := by linarith [tilt_pos K hK]
  have h2 := sub_nonneg.mpr (tilt_le_one K hK)
  calc boundarySlope K ≤ 1 * 1 :=
        mul_le_mul h1 logb_three_two_lt_one.le logb_three_two_pos.le zero_le_one
    _ = 1 := one_mul 1

theorem boundarySlope_mul_logb (K : ℕ) :
    boundarySlope K * Real.logb 2 3 = 1 - Real.logb 2 (1 + 1 / (K : ℝ)) := by
  rw [boundarySlope, mul_assoc, logb_three_two_mul_logb_two_three, mul_one]

theorem boundarySlope_mul_log_three (K : ℕ) (hK : 0 < K) :
    boundarySlope K * Real.log 3 = Real.log 2 + Real.log K - Real.log ((K : ℝ) + 1) := by
  have h3 : Real.log 3 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  have e : Real.logb 3 2 * Real.log 3 = Real.log 2 := by
    rw [← Real.log_div_log, div_mul_cancel₀ _ h3]
  have htilt := tilt_mul_log_two K hK
  rw [boundarySlope, mul_assoc, e, sub_mul, one_mul, htilt]
  ring

/-- At the boundary value the fixed-`K` integer condition can fail (for every
`K ≥ 1`): the Beatty word of the boundary slope violates it already for
`C = 3`, at every time `n`. -/
theorem fixed_K_boundary_can_fail (K : ℕ) (hK : 0 < K) :
    ∃ w : ℕ → Bool, lowerExponent w = 1 - Real.logb 2 (1 + 1 / (K : ℝ)) ∧
      ¬ ∀ C N : ℕ, ∃ n : ℕ, N ≤ n ∧ C * adjusted K w n < (2*K)^n := by
  have h0 := boundarySlope_nonneg K hK
  have h1 := boundarySlope_le_one K hK
  refine ⟨mechWord (boundarySlope K) (fun n => n), ?_, ?_⟩
  · rw [lowerExponent_beatty h0 h1, boundarySlope_mul_logb]
  · intro h
    obtain ⟨n, -, hn⟩ := h 3 0
    rw [adjusted_lt_iff_log K 3 _ n hK (by norm_num),
      oddCount_mechWord h0 h1 rfl (fun n => Nat.le_succ n) (fun _ => le_rfl)] at hn
    have hfl := Nat.lt_floor_add_one ((n : ℝ) * boundarySlope K)
    have h3 : 0 < Real.log 3 := Real.log_pos (by norm_num)
    have hmul := mul_lt_mul_of_pos_right hfl h3
    have e := boundarySlope_mul_log_three K hK
    have e' : (n : ℝ) * boundarySlope K * Real.log 3 =
        (n : ℝ) * (Real.log 2 + Real.log K - Real.log ((K : ℝ) + 1)) := by
      rw [mul_assoc, e]
    rw [e'] at hmul
    push_cast at hn
    nlinarith [hmul, hn]

/-- The delayed clock `n - ⌊√n⌋` has density one. -/
theorem tendsto_natSqrt_div :
    Tendsto (fun n : ℕ => (Nat.sqrt n : ℝ) / (n : ℝ)) atTop (nhds 0) := by
  have h1 : Tendsto (fun n : ℕ => (Real.sqrt (n : ℝ))⁻¹) atTop (nhds 0) :=
    tendsto_inv_atTop_zero.comp (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h1
    (fun n => by positivity) (fun n => ?_)
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    have hs : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.mpr hn'
    have hsq : Real.sqrt (n : ℝ) * Real.sqrt (n : ℝ) = n := Real.mul_self_sqrt hn'.le
    have hle : (Nat.sqrt n : ℝ) ≤ Real.sqrt (n : ℝ) := Real.nat_sqrt_le_real_sqrt
    show (Nat.sqrt n : ℝ) / (n : ℝ) ≤ (Real.sqrt (n : ℝ))⁻¹
    rw [div_le_iff₀ hn', inv_mul_eq_div, le_div_iff₀ hs]
    calc (Nat.sqrt n : ℝ) * Real.sqrt (n : ℝ) ≤ Real.sqrt (n : ℝ) * Real.sqrt (n : ℝ) :=
          mul_le_mul_of_nonneg_right hle hs.le
      _ = n := hsq

theorem tendsto_delayClock_div :
    Tendsto (fun n : ℕ => ((n - Nat.sqrt n : ℕ) : ℝ) / (n : ℝ)) atTop (nhds 1) := by
  have h := (tendsto_const_nhds (x := (1 : ℝ))).sub tendsto_natSqrt_div
  rw [sub_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [Nat.cast_sub (Nat.sqrt_le_self n)]
  field_simp

theorem delayClock_mono (n : ℕ) : n - Nat.sqrt n ≤ (n + 1) - Nat.sqrt (n + 1) := by
  have h1 := Nat.sqrt_succ_le_succ_sqrt n
  have h2 := Nat.sqrt_le_self n
  simp only [Nat.succ_eq_add_one] at h1
  omega

theorem delayClock_step (n : ℕ) : (n + 1) - Nat.sqrt (n + 1) ≤ (n - Nat.sqrt n) + 1 := by
  have h1 : Nat.sqrt n ≤ Nat.sqrt (n + 1) := Nat.sqrt_le_sqrt (Nat.le_succ n)
  have h2 := Nat.sqrt_le_self n
  omega

/-- At the boundary value the fixed-`K` integer condition can also hold (for
every `K ≥ 2`): the mechanical word of the boundary slope along the delayed
clock satisfies it for all `C` and `N`.  By `not_adjusted_one_lt` the
restriction `K ≥ 2` is necessary. -/
theorem fixed_K_boundary_can_hold (K : ℕ) (hK : 2 ≤ K) :
    ∃ w : ℕ → Bool, lowerExponent w = 1 - Real.logb 2 (1 + 1 / (K : ℝ)) ∧
      ∀ C N : ℕ, ∃ n : ℕ, N ≤ n ∧ C * adjusted K w n < (2*K)^n := by
  have hK0 : 0 < K := by omega
  have h0 := boundarySlope_nonneg K hK0
  have h1 := boundarySlope_le_one K hK0
  have hodd := oddCount_mechWord h0 h1 (m := fun n => n - Nat.sqrt n) (by simp)
    delayClock_mono delayClock_step
  refine ⟨mechWord (boundarySlope K) (fun n => n - Nat.sqrt n), ?_, ?_⟩
  · rw [lowerExponent_mechWord h0 h1 (by simp) delayClock_mono delayClock_step
      tendsto_delayClock_div, boundarySlope_mul_logb]
  · intro C N
    rcases Nat.eq_zero_or_pos C with hC | hC
    · refine ⟨N, le_rfl, ?_⟩
      rw [hC, zero_mul]
      positivity
    -- the per-step deficit `lam = log (2K/(K+1))` is positive for `K ≥ 2`
    have hK' : (0 : ℝ) < K := by exact_mod_cast hK0
    have hK2 : (2 : ℝ) ≤ K := by exact_mod_cast hK
    have e := boundarySlope_mul_log_three K hK0
    have hlam : 0 < Real.log 2 + Real.log K - Real.log ((K : ℝ) + 1) := by
      rw [← Real.log_mul (by norm_num) hK'.ne', sub_pos]
      exact Real.log_lt_log (by positivity) (by linarith)
    obtain ⟨M, hM⟩ := exists_nat_gt
      (Real.log C / (Real.log 2 + Real.log K - Real.log ((K : ℝ) + 1)))
    rw [div_lt_iff₀ hlam] at hM
    obtain ⟨n, hn⟩ : ∃ n : ℕ, n = N + M * M := ⟨_, rfl⟩
    have hNn : N ≤ n := by omega
    have hsqrt : M ≤ Nat.sqrt n := Nat.le_sqrt.mpr (by omega)
    have hsqrt' : (M : ℝ) ≤ (Nat.sqrt n : ℝ) := by exact_mod_cast hsqrt
    refine ⟨n, hNn, ?_⟩
    rw [adjusted_lt_iff_log K C _ n hK0 hC, hodd n]
    have hx : 0 ≤ ((n - Nat.sqrt n : ℕ) : ℝ) * boundarySlope K := by positivity
    have hfl := Nat.floor_le hx
    have h3 : 0 < Real.log 3 := Real.log_pos (by norm_num)
    have hmul : (⌊((n - Nat.sqrt n : ℕ) : ℝ) * boundarySlope K⌋₊ : ℝ) * Real.log 3 ≤
        ((n : ℝ) - (Nat.sqrt n : ℝ)) *
          (Real.log 2 + Real.log K - Real.log ((K : ℝ) + 1)) := by
      calc (⌊((n - Nat.sqrt n : ℕ) : ℝ) * boundarySlope K⌋₊ : ℝ) * Real.log 3
          ≤ (((n - Nat.sqrt n : ℕ) : ℝ) * boundarySlope K) * Real.log 3 :=
            mul_le_mul_of_nonneg_right hfl h3.le
        _ = ((n - Nat.sqrt n : ℕ) : ℝ) * (boundarySlope K * Real.log 3) := mul_assoc _ _ _
        _ = ((n : ℝ) - (Nat.sqrt n : ℝ)) *
              (Real.log 2 + Real.log K - Real.log ((K : ℝ) + 1)) := by
          rw [e, Nat.cast_sub (Nat.sqrt_le_self n)]
    have hgap : Real.log C <
        (Nat.sqrt n : ℝ) * (Real.log 2 + Real.log K - Real.log ((K : ℝ) + 1)) :=
      lt_of_lt_of_le hM (mul_le_mul_of_nonneg_right hsqrt' hlam.le)
    nlinarith [hmul, hgap]

#print axioms fixed_K_boundary_can_fail
#print axioms fixed_K_boundary_can_hold

end ColoredCarry
