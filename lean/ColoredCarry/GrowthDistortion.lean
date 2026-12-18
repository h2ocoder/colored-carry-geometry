import ColoredCarry.CriticalDimension
import ColoredCarry.PeriodOrder
import Mathlib.Topology.Algebra.Order.LiminfLimsup

/-!
# Actual growth on distinct rational lattice trajectories (manuscript `thm:growthdistortion`)

A rational trajectory `z_i = (a_i + b_i ω) / q` with fixed positive odd
denominator `q` is stored by its numerator pairs `numeratorOrbit q z i`
(`ColoredCarry/Rational.lean`).  The radius `R_i = max (|a_i|, |b_i|)` of the
manuscript is `height (numeratorOrbit q z i)`, the binary itinerary is
`numeratorCode q z`, `s_N = oddCount (numeratorCode q z) N`, and
`M_N = 3^{s_N} / 2^N`.

Contents.

* One-step radius bounds: `numerator_height_even` (`2 R' = R` on even
  steps), `numerator_height_lower`, `numerator_height_odd_lower`,
  `numerator_height_odd_upper`, `numerator_height_odd_two_sided`
  (`3R - q ≤ 2R' ≤ 3R + q` on nonzero colors).
* Local logarithmic discrepancy: `numerator_log_discrepancy_large`
  (`≤ q / (2R)` for `R ≥ q`) and `numerator_log_discrepancy_small`
  (`≤ log (3q)` for `R < q`, both states nonzero).
* Packing of distinct nonzero lattice pairs: `card_add_one_le_of_height_le`,
  `card_le_eight_mul_sq_of_height_le`, `card_le_of_height_lt`,
  `sum_inv_height_le` (`∑ 1/R ≤ 4 √(2N)`).
* The finite theorem with the manuscript's hypotheses and constants:
  `growth_distortion`, with `B = lowRadiusCount q z N` and
  `lowRadiusCount_le : B ≤ (2q-1)^2 - 1`; `growth_distortion_with_count`,
  `growth_distortion_explicit`.
* The "in particular" clause for trajectories that never repeat a state
  (i.e. are not eventually periodic): `numeratorOrbit_ne_zero_of_no_repeat`,
  `growth_distortion_of_no_repeat`, `tendsto_log_height_sub_log_multiplier`,
  `liminf_log_height_of_no_repeat`, `liminf_log_norm_of_no_repeat`
  (sup-norm `R_N / q`), `rational_point_liminf_log_norm` (actual points of
  `ℚ × ℚ` with odd denominators under `ratStep`),
  `liminf_log_height_of_not_eventuallyPeriodic` (integer points), and the
  `limsup` companions.
* Remarks after the theorem: `tendsto_height_atTop_of_no_repeat`,
  `liminf_log_height_nonneg_of_no_repeat`,
  `liminf_log_height_pos_iff_of_no_repeat`,
  `growth_rate_fails_at_fixed_point`; non-vacuity witness
  `expanding_line_growth_rate`.

Limits.

* The sup-norm is the coordinate norm `max (|x|, |y|)` of `x + y ω`, as in
  the manuscript's `R_i`; no other norm on `ℚ(ω)` is considered.
* `lowerExponent` is the liminf formula `d_w`; its identification with a
  Hausdorff dimension is not formalized and not used.
* The repository has no definition of the "upper odd-frequency exponent";
  in the `limsup` statements it is written out as
  `limsup (s_n / n * log_2 3)`.
* The packing bound is proved by removing a point of maximal radius and
  inducting, not by sorting the radii; the count `N ≤ (2r+1)^2 - 1 ≤ 8 r^2`
  used is the manuscript's.
-/

namespace ColoredCarry

/-! ## One-step radius bounds -/

/-- Proof of `thm:growthdistortion` ("never hits zero"): the zero numerator
pair is a fixed state of every numerator map. -/
theorem numeratorStep_zero_fixed (q : ℤ) : numeratorStep q (0, 0) = (0, 0) := by
  simp [numeratorStep]

private theorem height_eq_zero_iff (z : Point) : height z = 0 ↔ z = (0, 0) := by
  rcases z with ⟨a, b⟩
  simp only [height, Prod.mk.injEq]
  omega

private theorem height_pos_iff (z : Point) : 0 < height z ↔ z ≠ (0, 0) := by
  rw [Nat.pos_iff_ne_zero, Ne, height_eq_zero_iff]

/-- Proof of `thm:growthdistortion`, first sentence: "an even step satisfies
`2 R_{i+1} = R_i`".  No hypothesis on `q` is needed. -/
theorem numerator_height_even (q : ℤ) (z : Point) (hz : binaryOdd z = false) :
    2 * height (numeratorStep q z) = height z := by
  rcases z with ⟨a, b⟩
  by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0 <;>
    simp [binaryOdd, ha, hb] at hz
  simp only [numeratorStep, ha, hb, ↓reduceIte, height]
  omega

/-- Lower companion of `numerator_height`: for every odd `q` (of either
sign) `m R ≤ 2 R' + |q|`, with `m` the multiplier of the step. -/
theorem numerator_height_lower {q : ℤ} (hq : q % 2 = 1) (z : Point) :
    multiplier (binaryOdd z) * height z ≤ 2 * height (numeratorStep q z) + q.natAbs := by
  obtain ⟨h₁, h₂⟩ := numerator_equations hq z
  generalize numeratorStep q z = y at *
  by_cases h : z.1 % 2 = 0 <;> by_cases k : z.2 % 2 = 0 <;>
    simp [binaryOdd, multiplier, h, k] at h₁ h₂ ⊢ <;>
    unfold height at * <;> omega

/-- Proof of `thm:growthdistortion`: a nonzero color satisfies
`3 R_i - q ≤ 2 R_{i+1}` (stated without truncated subtraction, for odd `q`
of either sign). -/
theorem numerator_height_odd_lower {q : ℤ} (hq : q % 2 = 1) (z : Point)
    (hz : binaryOdd z = true) :
    3 * height z ≤ 2 * height (numeratorStep q z) + q.natAbs := by
  simpa [hz, multiplier] using numerator_height_lower hq z

/-- Proof of `thm:growthdistortion`: a nonzero color satisfies
`2 R_{i+1} ≤ 3 R_i + q`. -/
theorem numerator_height_odd_upper {q : ℤ} (hq : q % 2 = 1) (z : Point)
    (hz : binaryOdd z = true) :
    2 * height (numeratorStep q z) ≤ 3 * height z + q.natAbs := by
  simpa [hz, multiplier] using numerator_height hq z

/-- Proof of `thm:growthdistortion`: for positive odd `q` a nonzero color
satisfies `3 R_i - q ≤ 2 R_{i+1} ≤ 3 R_i + q` (integer form). -/
theorem numerator_height_odd_two_sided {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (hz : binaryOdd z = true) :
    3 * (height z : ℤ) - q ≤ 2 * (height (numeratorStep q z) : ℤ) ∧
      2 * (height (numeratorStep q z) : ℤ) ≤ 3 * (height z : ℤ) + q := by
  have h₁ := numerator_height_odd_lower hq z hz
  have h₂ := numerator_height_odd_upper hq z hz
  omega

/-! ## Local logarithmic discrepancy -/

private theorem abs_log_le_of_near_one {t x : ℝ} (hx0 : 0 ≤ x) (hx : x ≤ 1 / 3)
    (h1 : 1 - x ≤ t) (h2 : t ≤ 1 + x) : |Real.log t| ≤ 3 / 2 * x := by
  have ht : 0 < t := by linarith
  rw [abs_le]
  constructor
  · have h := Real.one_sub_inv_le_log_of_pos ht
    have hinv : t⁻¹ ≤ 1 + 3 / 2 * x := by
      rw [inv_le_iff_one_le_mul₀ ht]
      nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ 1 + 3 / 2 * x) (sub_nonneg.mpr h1),
        mul_nonneg hx0 (sub_nonneg.mpr hx)]
    linarith
  · have h := Real.log_le_sub_one_of_pos ht
    linarith

private theorem log_discrepancy_large {R R' Q : ℝ} (hQ : 0 ≤ Q) (hR : 0 < R) (hQR : Q ≤ R)
    (hlo : 3 * R ≤ 2 * R' + Q) (hhi : 2 * R' ≤ 3 * R + Q) :
    |Real.log (R' / R) - Real.log (3 / 2)| ≤ Q / (2 * R) := by
  have hR' : 0 < R' := by linarith
  rw [← Real.log_div (by positivity) (by norm_num)]
  have e : R' / R / (3 / 2) = 2 * R' / (3 * R) := by field_simp
  have hx0 : 0 ≤ Q / (3 * R) := by positivity
  have hx : Q / (3 * R) ≤ 1 / 3 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith
  have h1 : 1 - Q / (3 * R) ≤ R' / R / (3 / 2) := by
    rw [e, sub_le_iff_le_add, ← add_div, le_div_iff₀ (by positivity)]
    linarith
  have h2 : R' / R / (3 / 2) ≤ 1 + Q / (3 * R) := by
    rw [e, div_le_iff₀ (by positivity)]
    have h3 : (1 + Q / (3 * R)) * (3 * R) = 3 * R + Q := by field_simp
    rw [h3]
    exact hhi
  calc |Real.log (R' / R / (3 / 2))| ≤ 3 / 2 * (Q / (3 * R)) :=
        abs_log_le_of_near_one hx0 hx h1 h2
    _ = Q / (2 * R) := by field_simp

private theorem log_discrepancy_small {R R' Q : ℝ} (hR : 1 ≤ R) (hR' : 1 ≤ R') (hRQ : R ≤ Q)
    (hhi : 2 * R' ≤ 3 * R + Q) :
    |Real.log (R' / R) - Real.log (3 / 2)| ≤ Real.log (3 * Q) := by
  have hR0 : 0 < R := by linarith
  have hR'0 : 0 < R' := by linarith
  have hQ0 : 0 < Q := by linarith
  rw [← Real.log_div (by positivity) (by norm_num)]
  have e : R' / R / (3 / 2) = 2 * R' / (3 * R) := by field_simp
  have ht : 0 < R' / R / (3 / 2) := by positivity
  rw [abs_le]
  constructor
  · rw [← Real.log_inv]
    apply Real.log_le_log (by positivity)
    rw [e, le_div_iff₀ (by positivity), inv_mul_le_iff₀ (by positivity)]
    nlinarith [mul_nonneg hQ0.le (sub_nonneg.mpr hR')]
  · apply Real.log_le_log ht
    rw [e, div_le_iff₀ (by positivity)]
    nlinarith [mul_nonneg hQ0.le (sub_nonneg.mpr hR),
      mul_nonneg hR0.le (sub_nonneg.mpr (hR.trans hRQ))]

/-- Proof of `thm:growthdistortion`: "if `R_i ≥ q`, the absolute log
discrepancy from the homogeneous factor is at most `q / (2 R_i)`".  Here
`multiplier (binaryOdd z) / 2 ∈ {1/2, 3/2}` is the homogeneous factor.  The
hypothesis `R ≥ q > 0` already forces `z` and its image to be nonzero. -/
theorem numerator_log_discrepancy_large {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (hR : q ≤ (height z : ℤ)) :
    |Real.log ((height (numeratorStep q z) : ℝ) / (height z : ℝ))
        - Real.log ((multiplier (binaryOdd z) : ℝ) / 2)|
      ≤ (q : ℝ) / (2 * (height z : ℝ)) := by
  have hRpos : (0 : ℝ) < (height z : ℝ) := by
    have h : 0 < height z := by omega
    exact_mod_cast h
  have hqR : (q : ℝ) ≤ (height z : ℝ) := by exact_mod_cast hR
  have hq0' : (0 : ℝ) < q := by exact_mod_cast hq0
  cases hz : binaryOdd z with
  | false =>
    have h := numerator_height_even q z hz
    have h2 : (2 : ℝ) * (height (numeratorStep q z) : ℝ) = (height z : ℝ) := by
      exact_mod_cast h
    have h' : (height (numeratorStep q z) : ℝ) / (height z : ℝ) = 1 / 2 := by
      rw [div_eq_div_iff hRpos.ne' two_ne_zero]
      linarith
    rw [h']
    simp only [multiplier, Bool.false_eq_true, ↓reduceIte, Nat.cast_one, sub_self, abs_zero]
    positivity
  | true =>
    have hlo := numerator_height_odd_lower hq z hz
    have hhi := numerator_height_odd_upper hq z hz
    have hlo' : (3 : ℝ) * (height z : ℝ) ≤ 2 * (height (numeratorStep q z) : ℝ) + q := by
      have h : (3 : ℤ) * (height z : ℤ) ≤ 2 * (height (numeratorStep q z) : ℤ) + q := by omega
      exact_mod_cast h
    have hhi' : (2 : ℝ) * (height (numeratorStep q z) : ℝ) ≤ 3 * (height z : ℝ) + q := by
      have h : (2 : ℤ) * (height (numeratorStep q z) : ℤ) ≤ 3 * (height z : ℤ) + q := by omega
      exact_mod_cast h
    have h := log_discrepancy_large hq0'.le hRpos hqR hlo' hhi'
    simpa [multiplier] using h

/-- Proof of `thm:growthdistortion`: "otherwise the positive integer output
radius gives discrepancy at most `log (3q)`".  Both the state and its image
must be nonzero (e.g. `q = 3`, `z = (-1, 0)` is sent to the origin). -/
theorem numerator_log_discrepancy_small {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (hz0 : z ≠ (0, 0)) (hz1 : numeratorStep q z ≠ (0, 0)) (hR : (height z : ℤ) < q) :
    |Real.log ((height (numeratorStep q z) : ℝ) / (height z : ℝ))
        - Real.log ((multiplier (binaryOdd z) : ℝ) / 2)|
      ≤ Real.log (3 * (q : ℝ)) := by
  have hR1 : 1 ≤ height z := (height_pos_iff z).mpr hz0
  have hR1' : 1 ≤ height (numeratorStep q z) := (height_pos_iff _).mpr hz1
  have hRr : (1 : ℝ) ≤ (height z : ℝ) := by exact_mod_cast hR1
  have hRr' : (1 : ℝ) ≤ (height (numeratorStep q z) : ℝ) := by exact_mod_cast hR1'
  have hRq : (height z : ℝ) ≤ (q : ℝ) := by exact_mod_cast hR.le
  cases hz : binaryOdd z with
  | false =>
    have h := numerator_height_even q z hz
    have h2 : (2 : ℝ) * (height (numeratorStep q z) : ℝ) = (height z : ℝ) := by
      exact_mod_cast h
    have h' : (height (numeratorStep q z) : ℝ) / (height z : ℝ) = 1 / 2 := by
      rw [div_eq_div_iff (by linarith) two_ne_zero]
      linarith
    rw [h']
    simp only [multiplier, Bool.false_eq_true, ↓reduceIte, Nat.cast_one, sub_self, abs_zero]
    exact Real.log_nonneg (by linarith)
  | true =>
    have hhi := numerator_height_odd_upper hq z hz
    have hhi' : (2 : ℝ) * (height (numeratorStep q z) : ℝ) ≤ 3 * (height z : ℝ) + q := by
      have h : (2 : ℤ) * (height (numeratorStep q z) : ℤ) ≤ 3 * (height z : ℤ) + q := by omega
      exact_mod_cast h
    have h := log_discrepancy_small hRr hRr' hRq hhi'
    simpa [multiplier] using h

/-! ## Packing of distinct nonzero lattice pairs -/

/-- Proof of `thm:growthdistortion`, packing count: a set of nonzero lattice
pairs of radius at most `r` has at most `(2r+1)^2 - 1` elements. -/
theorem card_add_one_le_of_height_le (S : Finset Point) (r : ℕ) (h0 : (0, 0) ∉ S)
    (hr : ∀ p ∈ S, height p ≤ r) : S.card + 1 ≤ (2 * r + 1) ^ 2 := by
  classical
  have hsub : insert (0, 0) S ⊆
      Finset.Icc (-(r : ℤ)) r ×ˢ Finset.Icc (-(r : ℤ)) r := by
    intro p hp
    rw [Finset.mem_insert] at hp
    rw [Finset.mem_product, Finset.mem_Icc, Finset.mem_Icc]
    rcases hp with rfl | hp
    · simp
    · have h := hr p hp
      unfold height at h
      omega
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem h0, Finset.card_product, Int.card_Icc] at hcard
  have ht : ((r : ℤ) + 1 - -(r : ℤ)).toNat = 2 * r + 1 := by omega
  rw [ht] at hcard
  rw [sq]
  exact hcard

/-- Proof of `thm:growthdistortion`: "distinct nonzero lattice pairs imply
`j ≤ (2 r_j + 1)^2 - 1 ≤ 8 r_j^2`", for a set of `j` nonzero pairs of radius
at most `r`. -/
theorem card_le_eight_mul_sq_of_height_le (S : Finset Point) (r : ℕ) (h0 : (0, 0) ∉ S)
    (hr : ∀ p ∈ S, height p ≤ r) : S.card ≤ 8 * r ^ 2 := by
  have h := card_add_one_le_of_height_le S r h0 hr
  rcases Nat.eq_zero_or_pos r with rfl | hpos
  · simp only [Nat.mul_zero, Nat.zero_add, one_pow] at h
    omega
  · nlinarith

/-- `thm:growthdistortion`, the bound `B ≤ (2q-1)^2 - 1`: a set of nonzero
lattice pairs of radius less than `q` has at most `(2q-1)^2 - 1` elements. -/
theorem card_le_of_height_lt (S : Finset Point) (q : ℤ) (h0 : (0, 0) ∉ S)
    (hS : ∀ p ∈ S, (height p : ℤ) < q) : (S.card : ℤ) ≤ (2 * q - 1) ^ 2 - 1 := by
  by_cases hq : q ≤ 0
  · have hE : S = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro p hp
      have h := hS p hp
      omega
    subst hE
    simp only [Finset.card_empty, Nat.cast_zero]
    nlinarith
  · obtain ⟨r, rfl⟩ : ∃ r : ℕ, q = (r : ℤ) + 1 := ⟨(q - 1).toNat, by omega⟩
    have h := card_add_one_le_of_height_le S r h0 (fun p hp => by have := hS p hp; omega)
    have h' : ((S.card : ℤ) + 1) ≤ (2 * (r : ℤ) + 1) ^ 2 := by exact_mod_cast h
    have e : (2 * ((r : ℤ) + 1) - 1) ^ 2 = (2 * (r : ℤ) + 1) ^ 2 := by ring
    rw [e]
    omega

private theorem sum_inv_height_le_aux : ∀ (n : ℕ) (S : Finset Point), S.card = n →
    (0, 0) ∉ S →
    ∑ p ∈ S, (1 : ℝ) / (height p : ℝ) ≤ 4 * Real.sqrt 2 * Real.sqrt n := by
  classical
  intro n
  induction n with
  | zero =>
    intro S hS _
    rw [Finset.card_eq_zero] at hS
    subst hS
    simp
  | succ n ih =>
    intro S hS h0
    have hne : S.Nonempty := by
      rw [← Finset.card_pos]
      omega
    obtain ⟨p, hp, hmax⟩ := Finset.exists_max_image S height hne
    have hp0 : p ≠ (0, 0) := fun h => h0 (h ▸ hp)
    have hr : 1 ≤ height p := (height_pos_iff p).mpr hp0
    have hcard := card_add_one_le_of_height_le S (height p) h0 hmax
    rw [hS] at hcard
    have h8 : n + 1 ≤ 8 * height p ^ 2 := by nlinarith
    have hE := ih (S.erase p) (by rw [Finset.card_erase_of_mem hp, hS]; rfl)
      (fun h => h0 (Finset.mem_of_mem_erase h))
    rw [← Finset.add_sum_erase S _ hp]
    -- real-number bookkeeping
    have hrR : (1 : ℝ) ≤ (height p : ℝ) := by exact_mod_cast hr
    have h8R : ((n : ℝ) + 1) ≤ 8 * (height p : ℝ) ^ 2 := by exact_mod_cast h8
    have ha0 : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
    have ha2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    have hs0 : 0 < Real.sqrt ((n : ℝ) + 1) := Real.sqrt_pos.mpr (by positivity)
    have hs2 : Real.sqrt ((n : ℝ) + 1) ^ 2 = (n : ℝ) + 1 := Real.sq_sqrt (by positivity)
    have ht0 : 0 ≤ Real.sqrt (n : ℝ) := Real.sqrt_nonneg _
    have ht2 : Real.sqrt (n : ℝ) ^ 2 = (n : ℝ) := Real.sq_sqrt (by positivity)
    have hsr : Real.sqrt ((n : ℝ) + 1) ≤ 2 * Real.sqrt 2 * (height p : ℝ) := by
      rw [Real.sqrt_le_iff]
      refine ⟨by positivity, ?_⟩
      calc ((n : ℝ) + 1) ≤ 8 * (height p : ℝ) ^ 2 := h8R
        _ = 4 * Real.sqrt 2 ^ 2 * (height p : ℝ) ^ 2 := by rw [ha2]; ring
        _ = (2 * Real.sqrt 2 * (height p : ℝ)) ^ 2 := by ring
    have h1 : (1 : ℝ) / (height p : ℝ) ≤ 2 * Real.sqrt 2 / Real.sqrt ((n : ℝ) + 1) := by
      rw [div_le_div_iff₀ (by linarith) hs0]
      linarith
    have h2 : 2 * Real.sqrt 2 / Real.sqrt ((n : ℝ) + 1) ≤
        4 * Real.sqrt 2 * (Real.sqrt ((n : ℝ) + 1) - Real.sqrt (n : ℝ)) := by
      rw [div_le_iff₀ hs0]
      have h3 : 1 ≤ 2 * (Real.sqrt ((n : ℝ) + 1) - Real.sqrt (n : ℝ)) *
          Real.sqrt ((n : ℝ) + 1) := by
        nlinarith [sq_nonneg (Real.sqrt ((n : ℝ) + 1) - Real.sqrt (n : ℝ))]
      nlinarith
    push_cast
    linarith

/-- Proof of `thm:growthdistortion`, packing sum: for `N` distinct nonzero
lattice pairs, `∑ 1 / R ≤ 4 √(2N)`.  (The manuscript sorts the radii and
uses `j ≤ (2 r_j + 1)^2 - 1 ≤ 8 r_j^2`; the proof here removes a point of
maximal radius and inducts, using the same count.) -/
theorem sum_inv_height_le (S : Finset Point) (h0 : (0, 0) ∉ S) :
    ∑ p ∈ S, (1 : ℝ) / (height p : ℝ) ≤ 4 * Real.sqrt (2 * (S.card : ℝ)) := by
  have h := sum_inv_height_le_aux S.card S rfl h0
  rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), ← mul_assoc]
  exact h

/-! ## The finite growth-distortion theorem -/

/-- The number `B` of `thm:growthdistortion`: how many of the first `N`
input states have radius less than `q`. -/
def lowRadiusCount (q : ℤ) (z : Point) (N : ℕ) : ℕ :=
  ((Finset.range N).filter
    (fun i => (height (numeratorOrbit q z i) : ℤ) < q)).card

/-- `thm:growthdistortion`, second displayed inequality `B ≤ (2q-1)^2 - 1`,
for distinct nonzero input states. -/
theorem lowRadiusCount_le {q : ℤ} (z : Point) (N : ℕ)
    (hinj : Set.InjOn (numeratorOrbit q z) ↑(Finset.range N))
    (hne : ∀ i < N, numeratorOrbit q z i ≠ (0, 0)) :
    (lowRadiusCount q z N : ℤ) ≤ (2 * q - 1) ^ 2 - 1 := by
  classical
  set F := (Finset.range N).filter
    (fun i => (height (numeratorOrbit q z i) : ℤ) < q) with hF
  have hsub : (F : Set ℕ) ⊆ ↑(Finset.range N) := by
    intro i hi
    exact Finset.mem_coe.mpr (Finset.mem_of_mem_filter i (Finset.mem_coe.mp hi))
  have hcard : (F.image (numeratorOrbit q z)).card = F.card :=
    Finset.card_image_of_injOn (hinj.mono hsub)
  have h0 : (0, 0) ∉ F.image (numeratorOrbit q z) := by
    intro h
    obtain ⟨i, hi, he⟩ := Finset.mem_image.mp h
    exact hne i (Finset.mem_range.mp (Finset.mem_of_mem_filter i hi)) he
  have hS : ∀ p ∈ F.image (numeratorOrbit q z), (height p : ℤ) < q := by
    intro p hp
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hp
    exact (Finset.mem_filter.mp hi).2
  have h := card_le_of_height_lt _ q h0 hS
  rw [hcard] at h
  exact h

private theorem log_ratio_telescope {q : ℤ} (z : Point) (N : ℕ)
    (hne : ∀ i ≤ N, numeratorOrbit q z i ≠ (0, 0)) :
    Real.log ((height (numeratorOrbit q z N) : ℝ) / (height z : ℝ))
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N)
      = ∑ i ∈ Finset.range N,
          (Real.log ((height (numeratorOrbit q z (i + 1)) : ℝ) /
              (height (numeratorOrbit q z i) : ℝ))
            - Real.log ((multiplier (numeratorCode q z i) : ℝ) / 2)) := by
  have hpos : ∀ i ≤ N, (0 : ℝ) < (height (numeratorOrbit q z i) : ℝ) := by
    intro i hi
    exact_mod_cast (height_pos_iff _).mpr (hne i hi)
  have h0 : (0 : ℝ) < (height z : ℝ) := hpos 0 (Nat.zero_le N)
  induction N with
  | zero =>
    have e : numeratorOrbit q z 0 = z := rfl
    simp [e, oddCount, div_self h0.ne']
  | succ N ih =>
    have ih' := ih (fun i hi => hne i (Nat.le_succ_of_le hi))
      (fun i hi => hpos i (Nat.le_succ_of_le hi))
    rw [Finset.sum_range_succ, ← ih']
    have hN : (0 : ℝ) < (height (numeratorOrbit q z N) : ℝ) := hpos N (Nat.le_succ N)
    have hN1 : (0 : ℝ) < (height (numeratorOrbit q z (N + 1)) : ℝ) := hpos (N + 1) le_rfl
    have hm : (0 : ℝ) < (multiplier (numeratorCode q z N) : ℝ) / 2 := by
      have := multiplier_pos (numeratorCode q z N)
      positivity
    have hM : Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) (N + 1) / 2 ^ (N + 1)) =
        Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N) +
          Real.log ((multiplier (numeratorCode q z N) : ℝ) / 2) := by
      rw [← Real.log_mul (by positivity) hm.ne']
      congr 1
      cases hw : numeratorCode q z N <;> simp [oddCount, multiplier, hw] <;> ring
    rw [hM, Real.log_div hN1.ne' h0.ne', Real.log_div hN.ne' h0.ne',
      Real.log_div hN1.ne' hN.ne']
    ring

/-- **Manuscript `thm:growthdistortion`, displayed inequality.**  For a
rational trajectory with fixed positive odd denominator `q`, stored by its
numerator pairs, with radii `R_i = height (numeratorOrbit q z i)` and
`M_N = 3^{s_N} / 2^N`: if the first `N` input states are distinct and all
`N + 1` states are nonzero, then
`|log (R_N / R_0) - log M_N| ≤ 2 √2 q √N + B log (3q)`,
where `B = lowRadiusCount q z N` counts the inputs of radius less than `q`.
The companion bound `B ≤ (2q-1)^2 - 1` is `lowRadiusCount_le`. -/
theorem growth_distortion {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point) (N : ℕ)
    (hinj : Set.InjOn (numeratorOrbit q z) ↑(Finset.range N))
    (hne : ∀ i ≤ N, numeratorOrbit q z i ≠ (0, 0)) :
    |Real.log ((height (numeratorOrbit q z N) : ℝ) / (height z : ℝ))
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N)|
      ≤ 2 * Real.sqrt 2 * (q : ℝ) * Real.sqrt N
        + (lowRadiusCount q z N : ℝ) * Real.log (3 * (q : ℝ)) := by
  classical
  have hq0' : (0 : ℝ) < q := by exact_mod_cast hq0
  rw [log_ratio_telescope z N hne]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  have hloc : ∀ i ∈ Finset.range N,
      |Real.log ((height (numeratorOrbit q z (i + 1)) : ℝ) /
            (height (numeratorOrbit q z i) : ℝ))
          - Real.log ((multiplier (numeratorCode q z i) : ℝ) / 2)|
        ≤ (q : ℝ) / 2 * (1 / (height (numeratorOrbit q z i) : ℝ))
          + (if (height (numeratorOrbit q z i) : ℤ) < q then Real.log (3 * (q : ℝ))
              else 0) := by
    intro i hi
    have hi' : i < N := Finset.mem_range.mp hi
    have hnn : (0 : ℝ) ≤ (q : ℝ) / 2 * (1 / (height (numeratorOrbit q z i) : ℝ)) := by
      positivity
    by_cases hlt : (height (numeratorOrbit q z i) : ℤ) < q
    · simp only [hlt, ↓reduceIte]
      have h := numerator_log_discrepancy_small hq hq0 (numeratorOrbit q z i)
        (hne i hi'.le) (hne (i + 1) hi') hlt
      have h' : |Real.log ((height (numeratorOrbit q z (i + 1)) : ℝ) /
            (height (numeratorOrbit q z i) : ℝ))
          - Real.log ((multiplier (numeratorCode q z i) : ℝ) / 2)|
          ≤ Real.log (3 * (q : ℝ)) := h
      linarith
    · simp only [hlt, ↓reduceIte, add_zero]
      have h := numerator_log_discrepancy_large hq hq0 (numeratorOrbit q z i) (not_lt.mp hlt)
      have h' : |Real.log ((height (numeratorOrbit q z (i + 1)) : ℝ) /
            (height (numeratorOrbit q z i) : ℝ))
          - Real.log ((multiplier (numeratorCode q z i) : ℝ) / 2)|
          ≤ (q : ℝ) / (2 * (height (numeratorOrbit q z i) : ℝ)) := h
      rw [div_mul_div_comm, mul_one]
      exact h'
  refine (Finset.sum_le_sum hloc).trans ?_
  rw [Finset.sum_add_distrib, ← Finset.mul_sum]
  have hsum1 : ∑ i ∈ Finset.range N, (1 : ℝ) / (height (numeratorOrbit q z i) : ℝ)
      ≤ 4 * Real.sqrt 2 * Real.sqrt N := by
    have h0 : (0, 0) ∉ (Finset.range N).image (numeratorOrbit q z) := by
      intro h
      obtain ⟨i, hi, he⟩ := Finset.mem_image.mp h
      exact hne i (Finset.mem_range.mp hi).le he
    have h := sum_inv_height_le_aux _ _ rfl h0
    rw [Finset.sum_image hinj, Finset.card_image_of_injOn hinj, Finset.card_range] at h
    exact h
  have hsum2 : ∑ i ∈ Finset.range N,
      (if (height (numeratorOrbit q z i) : ℤ) < q then Real.log (3 * (q : ℝ)) else 0)
        = (lowRadiusCount q z N : ℝ) * Real.log (3 * (q : ℝ)) := by
    rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
    rfl
  rw [hsum2]
  have h3 : (q : ℝ) / 2 * ∑ i ∈ Finset.range N, (1 : ℝ) / (height (numeratorOrbit q z i) : ℝ)
      ≤ (q : ℝ) / 2 * (4 * Real.sqrt 2 * Real.sqrt N) :=
    mul_le_mul_of_nonneg_left hsum1 (by positivity)
  have h4 : (q : ℝ) / 2 * (4 * Real.sqrt 2 * Real.sqrt N) =
      2 * Real.sqrt 2 * (q : ℝ) * Real.sqrt N := by ring
  linarith

/-- **Manuscript `thm:growthdistortion`, both displayed inequalities in one
statement.** -/
theorem growth_distortion_with_count {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (N : ℕ) (hinj : Set.InjOn (numeratorOrbit q z) ↑(Finset.range N))
    (hne : ∀ i ≤ N, numeratorOrbit q z i ≠ (0, 0)) :
    |Real.log ((height (numeratorOrbit q z N) : ℝ) / (height z : ℝ))
          - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N)|
        ≤ 2 * Real.sqrt 2 * (q : ℝ) * Real.sqrt N
          + (lowRadiusCount q z N : ℝ) * Real.log (3 * (q : ℝ)) ∧
      (lowRadiusCount q z N : ℤ) ≤ (2 * q - 1) ^ 2 - 1 :=
  ⟨growth_distortion hq hq0 z N hinj hne,
    lowRadiusCount_le z N hinj (fun i hi => hne i hi.le)⟩

/-- `thm:growthdistortion` with the bound `B ≤ (2q-1)^2 - 1` inserted: an
explicit `O_q(√N)` error. -/
theorem growth_distortion_explicit {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point) (N : ℕ)
    (hinj : Set.InjOn (numeratorOrbit q z) ↑(Finset.range N))
    (hne : ∀ i ≤ N, numeratorOrbit q z i ≠ (0, 0)) :
    |Real.log ((height (numeratorOrbit q z N) : ℝ) / (height z : ℝ))
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N)|
      ≤ 2 * Real.sqrt 2 * (q : ℝ) * Real.sqrt N
        + ((2 * (q : ℝ) - 1) ^ 2 - 1) * Real.log (3 * (q : ℝ)) := by
  have h := growth_distortion hq hq0 z N hinj hne
  have hB := lowRadiusCount_le z N hinj (fun i hi => hne i hi.le)
  have hB' : (lowRadiusCount q z N : ℝ) ≤ (2 * (q : ℝ) - 1) ^ 2 - 1 := by exact_mod_cast hB
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast hq0
  have hlog : 0 ≤ Real.log (3 * (q : ℝ)) := Real.log_nonneg (by linarith)
  have := mul_le_mul_of_nonneg_right hB' hlog
  linarith

/-! ## Non-eventually-periodic trajectories -/

open Filter Topology

/-- Proof of `thm:growthdistortion`: "a nonperiodic rational trajectory ...
never hits zero" (zero is a fixed state, so hitting it is a repetition). -/
theorem numeratorOrbit_ne_zero_of_no_repeat {q : ℤ} {z : Point}
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) (i : ℕ) :
    numeratorOrbit q z i ≠ (0, 0) := by
  intro h
  refine hnp i (i + 1) (Nat.lt_succ_self i) ?_
  change numeratorOrbit q z i = numeratorStep q (numeratorOrbit q z i)
  rw [h, numeratorStep_zero_fixed]

/-- Proof of `thm:growthdistortion`: "a nonperiodic rational trajectory has
distinct states". -/
theorem numeratorOrbit_injective_of_no_repeat {q : ℤ} {z : Point}
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    Function.Injective (numeratorOrbit q z) := by
  intro i j he
  rcases lt_trichotomy i j with h | h | h
  · exact absurd he (hnp i j h)
  · exact h
  · exact absurd he.symm (hnp j i h)

/-- `thm:growthdistortion` for a trajectory without repeated states: the
finite inequality holds for every `N`, with `B` replaced by its uniform
bound `(2q-1)^2 - 1` ("`B` is bounded independently of `N`"). -/
theorem growth_distortion_of_no_repeat {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) (N : ℕ) :
    |Real.log ((height (numeratorOrbit q z N) : ℝ) / (height z : ℝ))
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N)|
      ≤ 2 * Real.sqrt 2 * (q : ℝ) * Real.sqrt N
        + ((2 * (q : ℝ) - 1) ^ 2 - 1) * Real.log (3 * (q : ℝ)) :=
  growth_distortion_explicit hq hq0 z N
    (numeratorOrbit_injective_of_no_repeat hnp).injOn
    (fun i _ => numeratorOrbit_ne_zero_of_no_repeat hnp i)

/-- Proof of `thm:growthdistortion`, "divide by `N`": along a trajectory
without repeated states the normalized logarithm of the radius and of the
homogeneous multiplier differ by a null sequence. -/
theorem tendsto_log_height_sub_log_multiplier {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q)
    (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    Tendsto (fun N : ℕ => Real.log (height (numeratorOrbit q z N) : ℝ) / (N : ℝ)
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N) / (N : ℝ))
      atTop (𝓝 0) := by
  have hpos : ∀ i : ℕ, (0 : ℝ) < (height (numeratorOrbit q z i) : ℝ) := by
    intro i
    exact_mod_cast (height_pos_iff _).mpr (numeratorOrbit_ne_zero_of_no_repeat hnp i)
  have hz : (0 : ℝ) < (height z : ℝ) := hpos 0
  set C₁ : ℝ := 2 * Real.sqrt 2 * (q : ℝ) with hC₁
  set C₂ : ℝ := ((2 * (q : ℝ) - 1) ^ 2 - 1) * Real.log (3 * (q : ℝ))
    + |Real.log (height z : ℝ)| with hC₂
  have hbound : ∀ N : ℕ,
      ‖Real.log (height (numeratorOrbit q z N) : ℝ) / (N : ℝ)
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N) / (N : ℝ)‖
      ≤ C₁ * (Real.sqrt N)⁻¹ + C₂ / N := by
    intro N
    have h := growth_distortion_of_no_repeat hq hq0 z hnp N
    rw [Real.log_div (hpos N).ne' hz.ne'] at h
    have h2 : |Real.log (height (numeratorOrbit q z N) : ℝ)
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N)|
        ≤ C₁ * Real.sqrt N + C₂ := by
      have h3 := abs_le.mp h
      have h4 := le_abs_self (Real.log (height z : ℝ))
      have h5 := neg_abs_le (Real.log (height z : ℝ))
      rw [abs_le]
      constructor <;> linarith [h3.1, h3.2]
    rw [Real.norm_eq_abs, ← sub_div, abs_div, Nat.abs_cast]
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp
    · have hNr : (0 : ℝ) < N := by exact_mod_cast hN
      rw [div_le_iff₀ hNr]
      have e1 : (Real.sqrt N)⁻¹ * (N : ℝ) = Real.sqrt N := by
        rw [inv_mul_eq_div, Real.div_sqrt]
      have e : (C₁ * (Real.sqrt N)⁻¹ + C₂ / N) * N = C₁ * Real.sqrt N + C₂ := by
        rw [add_mul, div_mul_cancel₀ _ hNr.ne', mul_assoc, e1]
      rw [e]
      exact h2
  have hlim : Tendsto (fun N : ℕ => C₁ * (Real.sqrt N)⁻¹ + C₂ / N) atTop (𝓝 0) := by
    have h1 : Tendsto (fun N : ℕ => (Real.sqrt (N : ℝ))⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp
        (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)
    have h2 : Tendsto (fun N : ℕ => C₂ / (N : ℝ)) atTop (𝓝 0) :=
      tendsto_const_div_atTop_nhds_zero_nat C₂
    simpa using (h1.const_mul C₁).add h2
  exact squeeze_zero_norm hbound hlim

private theorem liminf_limsup_le_of_near {f h : ℕ → ℝ}
    (hhb : ∃ b : ℝ, ∀ᶠ n in atTop, b ≤ h n)
    (hfb : ∃ b : ℝ, ∀ᶠ n in atTop, b ≤ f n) (hfB : ∃ B : ℝ, ∀ᶠ n in atTop, f n ≤ B)
    (hnear : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, h n ≤ f n + ε) :
    liminf h atTop ≤ liminf f atTop ∧ limsup h atTop ≤ limsup f atTop := by
  obtain ⟨b, hb⟩ := hhb
  obtain ⟨b', hb'⟩ := hfb
  obtain ⟨B, hB⟩ := hfB
  have hfB : IsBoundedUnder (· ≤ ·) atTop f := isBoundedUnder_of_eventually_le hB
  have hfb : IsBoundedUnder (· ≥ ·) atTop f := isBoundedUnder_of_eventually_ge hb'
  have hhb : IsBoundedUnder (· ≥ ·) atTop h := isBoundedUnder_of_eventually_ge hb
  have hshift : ∀ ε : ℝ, IsBoundedUnder (· ≤ ·) atTop (fun n => f n + ε) := fun ε =>
    isBoundedUnder_of_eventually_le (a := B + ε) (by
      filter_upwards [hB] with n hn
      linarith)
  constructor
  · apply le_of_forall_pos_le_add
    intro ε hε
    rw [← liminf_add_const atTop f ε hfB.isCoboundedUnder_ge hfb]
    exact liminf_le_liminf (hnear ε hε) hhb (hshift ε).isCoboundedUnder_ge
  · apply le_of_forall_pos_le_add
    intro ε hε
    rw [← limsup_add_const atTop f ε hfB hfb.isCoboundedUnder_le]
    exact limsup_le_limsup (hnear ε hε) hhb.isCoboundedUnder_le (hshift ε)

private theorem liminf_limsup_eq_of_tendsto_sub {f h : ℕ → ℝ}
    (hfb : ∃ b : ℝ, ∀ᶠ n in atTop, b ≤ f n) (hfB : ∃ B : ℝ, ∀ᶠ n in atTop, f n ≤ B)
    (hd : Tendsto (fun n => h n - f n) atTop (𝓝 0)) :
    liminf h atTop = liminf f atTop ∧ limsup h atTop = limsup f atTop := by
  have hnear : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, |h n - f n| < ε := by
    intro ε hε
    have h1 := (Metric.tendsto_nhds.mp hd) ε hε
    filter_upwards [h1] with n hn
    simpa [Real.dist_eq] using hn
  obtain ⟨b, hb⟩ := hfb
  obtain ⟨B, hB⟩ := hfB
  have hhb : ∃ b : ℝ, ∀ᶠ n in atTop, b ≤ h n := ⟨b - 1, by
    filter_upwards [hb, hnear 1 one_pos] with n h1 h2
    have := (abs_lt.mp h2).1
    linarith⟩
  have hhB : ∃ B : ℝ, ∀ᶠ n in atTop, h n ≤ B := ⟨B + 1, by
    filter_upwards [hB, hnear 1 one_pos] with n h1 h2
    have := (abs_lt.mp h2).2
    linarith⟩
  have h1 := liminf_limsup_le_of_near hhb ⟨b, hb⟩ ⟨B, hB⟩ (fun ε hε => by
    filter_upwards [hnear ε hε] with n hn
    have := (abs_lt.mp hn).2
    linarith)
  have h2 := liminf_limsup_le_of_near ⟨b, hb⟩ hhb hhB (fun ε hε => by
    filter_upwards [hnear ε hε] with n hn
    have := (abs_lt.mp hn).1
    linarith)
  exact ⟨le_antisymm h1.1 h2.1, le_antisymm h1.2 h2.2⟩

private theorem log_multiplier_bounds (w : ℕ → Bool) :
    (∃ b : ℝ, ∀ᶠ n : ℕ in atTop,
        b ≤ Real.log ((3 : ℝ) ^ oddCount w n / 2 ^ n) / (n : ℝ)) ∧
      (∃ B : ℝ, ∀ᶠ n : ℕ in atTop,
        Real.log ((3 : ℝ) ^ oddCount w n / 2 ^ n) / (n : ℝ) ≤ B) := by
  constructor
  · refine ⟨-Real.log 2, ?_⟩
    filter_upwards [eventually_gt_atTop 0] with n hn
    rw [log_multiplier_div w n hn]
    nlinarith [mul_nonneg (exponentTerm_nonneg w n) log_two_pos.le]
  · refine ⟨(Real.logb 2 3 - 1) * Real.log 2, ?_⟩
    filter_upwards [eventually_gt_atTop 0] with n hn
    rw [log_multiplier_div w n hn]
    have := exponentTerm_le w n
    exact mul_le_mul_of_nonneg_right (by linarith) log_two_pos.le

/-- **Manuscript `thm:growthdistortion`, "in particular" clause**, in
numerator coordinates: for a rational trajectory with positive odd
denominator `q` that never repeats a state, the radius `R_N` has lower
exponential growth rate `(d_w - 1) log 2`, where `d_w = lowerExponent` of its
own binary itinerary. -/
theorem liminf_log_height_of_no_repeat {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    liminf (fun N : ℕ => Real.log (height (numeratorOrbit q z N) : ℝ) / (N : ℝ)) atTop
      = (lowerExponent (numeratorCode q z) - 1) * Real.log 2 := by
  rw [← liminf_log_multiplier]
  obtain ⟨hlo, hhi⟩ := log_multiplier_bounds (numeratorCode q z)
  exact (liminf_limsup_eq_of_tendsto_sub hlo hhi
    (tendsto_log_height_sub_log_multiplier hq hq0 z hnp)).1

/-- Limsup companion of `liminf_log_multiplier` (not in the manuscript as a
separate statement; used for the last clause of `thm:growthdistortion`). -/
private theorem limsup_log_multiplier_aux (w : ℕ → Bool) :
    limsup (fun n : ℕ =>
        Real.log ((3 : ℝ) ^ (oddCount w n) / (2 : ℝ) ^ n) / (n : ℝ)) atTop =
      (limsup (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3) atTop - 1)
        * Real.log 2 := by
  have hmono : Monotone (fun x : ℝ => (x - 1) * Real.log 2) := by
    intro x y hxy
    exact mul_le_mul_of_nonneg_right (by linarith) log_two_pos.le
  have hcont : Continuous (fun x : ℝ => (x - 1) * Real.log 2) := by fun_prop
  have hmap := hmono.map_limsup_of_continuousAt
    (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3) hcont.continuousAt
    (exponentTerm_isBoundedUnder_le w) (exponentTerm_isBoundedUnder_ge w).isCoboundedUnder_le
  have hcongr : limsup (fun n : ℕ =>
        Real.log ((3 : ℝ) ^ (oddCount w n) / (2 : ℝ) ^ n) / (n : ℝ)) atTop =
      limsup ((fun x : ℝ => (x - 1) * Real.log 2) ∘
        (fun n : ℕ => ((oddCount w n : ℝ) / (n : ℝ)) * Real.logb 2 3)) atTop := by
    apply limsup_congr
    filter_upwards [eventually_gt_atTop 0] with n hn
    exact log_multiplier_div w n hn
  rw [hcongr, ← hmap]

/-- **Manuscript `thm:growthdistortion`, last clause** ("the analogous upper
limit uses the upper odd-frequency exponent"), in numerator coordinates.
The upper exponent is written out as a `limsup`; the repository has no
separate definition for it. -/
theorem limsup_log_height_of_no_repeat {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    limsup (fun N : ℕ => Real.log (height (numeratorOrbit q z N) : ℝ) / (N : ℝ)) atTop
      = (limsup (fun n : ℕ =>
            ((oddCount (numeratorCode q z) n : ℝ) / (n : ℝ)) * Real.logb 2 3) atTop - 1)
          * Real.log 2 := by
  rw [← limsup_log_multiplier_aux]
  obtain ⟨hlo, hhi⟩ := log_multiplier_bounds (numeratorCode q z)
  exact (liminf_limsup_eq_of_tendsto_sub hlo hhi
    (tendsto_log_height_sub_log_multiplier hq hq0 z hnp)).2

/-! ### The sup-norm `‖z_N‖_∞ = R_N / q` and actual rational points -/

/-- The same null-sequence statement for the sup-norm `R_N / q` of the
rational state: the extra term `log q / N` vanishes. -/
theorem tendsto_log_norm_sub_log_multiplier {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q)
    (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    Tendsto (fun N : ℕ =>
        Real.log ((height (numeratorOrbit q z N) : ℝ) / (q : ℝ)) / (N : ℝ)
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N) / (N : ℝ))
      atTop (𝓝 0) := by
  have hq0' : (0 : ℝ) < q := by exact_mod_cast hq0
  have hpos : ∀ i : ℕ, (0 : ℝ) < (height (numeratorOrbit q z i) : ℝ) := by
    intro i
    exact_mod_cast (height_pos_iff _).mpr (numeratorOrbit_ne_zero_of_no_repeat hnp i)
  have h := (tendsto_log_height_sub_log_multiplier hq hq0 z hnp).sub
    (tendsto_const_div_atTop_nhds_zero_nat (Real.log (q : ℝ)))
  rw [sub_zero] at h
  refine h.congr (fun N => ?_)
  rw [Real.log_div (hpos N).ne' hq0'.ne']
  ring

/-- **Manuscript `thm:growthdistortion`, "in particular" clause**, with the
sup-norm `‖z_N‖_∞ = R_N / q` of the rational state `z_N = (a_N + b_N ω) / q`
exactly as displayed in the manuscript. -/
theorem liminf_log_norm_of_no_repeat {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    liminf (fun N : ℕ =>
        Real.log ((height (numeratorOrbit q z N) : ℝ) / (q : ℝ)) / (N : ℝ)) atTop
      = (lowerExponent (numeratorCode q z) - 1) * Real.log 2 := by
  rw [← liminf_log_multiplier]
  obtain ⟨hlo, hhi⟩ := log_multiplier_bounds (numeratorCode q z)
  exact (liminf_limsup_eq_of_tendsto_sub hlo hhi
    (tendsto_log_norm_sub_log_multiplier hq hq0 z hnp)).1

/-- Upper-limit companion of `liminf_log_norm_of_no_repeat`. -/
theorem limsup_log_norm_of_no_repeat {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    limsup (fun N : ℕ =>
        Real.log ((height (numeratorOrbit q z N) : ℝ) / (q : ℝ)) / (N : ℝ)) atTop
      = (limsup (fun n : ℕ =>
            ((oddCount (numeratorCode q z) n : ℝ) / (n : ℝ)) * Real.logb 2 3) atTop - 1)
          * Real.log 2 := by
  rw [← limsup_log_multiplier_aux]
  obtain ⟨hlo, hhi⟩ := log_multiplier_bounds (numeratorCode q z)
  exact (liminf_limsup_eq_of_tendsto_sub hlo hhi
    (tendsto_log_norm_sub_log_multiplier hq hq0 z hnp)).2

private theorem height_cast_real (z : Point) :
    (height z : ℝ) = max |(z.1 : ℝ)| |(z.2 : ℝ)| := by
  simp [height, Nat.cast_max, Nat.cast_natAbs]

private theorem ratStep_norm_div {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (w : Point) (N : ℕ) :
    max |((ratStep^[N] ((w.1 : ℚ) / q, (w.2 : ℚ) / q)).1 : ℝ)|
        |((ratStep^[N] ((w.1 : ℚ) / q, (w.2 : ℚ) / q)).2 : ℝ)|
      = (height (numeratorOrbit q w N) : ℝ) / (q : ℝ) := by
  have hq0' : (0 : ℝ) < q := by exact_mod_cast hq0
  rw [ratStep_iterate_div hq, height_cast_real]
  simp only [Rat.cast_div, Rat.cast_intCast]
  rw [abs_div, abs_div, abs_of_pos hq0', max_div_div_right hq0'.le]

/-- **Manuscript `thm:growthdistortion`, "in particular" clause, for actual
rational points.**  A rational Eisenstein point `z = x + y ω` with odd
coordinate denominators whose `ratStep`-orbit never repeats a state has
`liminf log ‖z_N‖_∞ / N = (d_w - 1) log 2`, where `‖(x, y)‖_∞ = max (|x|, |y|)`
is the coordinate sup-norm and `d_w` is `lowerExponent` of its own binary
itinerary `ratCode z`. -/
theorem rational_point_liminf_log_norm {z : ℚ × ℚ} (hz : OddDen₂ z)
    (hn : ∀ i j : ℕ, i < j → ratStep^[i] z ≠ ratStep^[j] z) :
    liminf (fun N : ℕ =>
        Real.log (max |((ratStep^[N] z).1 : ℝ)| |((ratStep^[N] z).2 : ℝ)|) / (N : ℝ)) atTop
      = (lowerExponent (ratCode z) - 1) * Real.log 2 := by
  obtain ⟨q, w, hq, hq0, rfl⟩ := oddDen₂_common_den hz
  have hnp : ∀ i j : ℕ, i < j → numeratorOrbit q w i ≠ numeratorOrbit q w j :=
    fun i j hij he => hn i j hij ((ratStep_iterate_div_eq_iff hq w i j).mpr he)
  rw [ratCode_div hq, ← liminf_log_norm_of_no_repeat hq hq0 w hnp]
  simp only [ratStep_norm_div hq hq0]

/-- Upper-limit companion of `rational_point_liminf_log_norm` (last clause
of `thm:growthdistortion`), the upper exponent written as a `limsup`. -/
theorem rational_point_limsup_log_norm {z : ℚ × ℚ} (hz : OddDen₂ z)
    (hn : ∀ i j : ℕ, i < j → ratStep^[i] z ≠ ratStep^[j] z) :
    limsup (fun N : ℕ =>
        Real.log (max |((ratStep^[N] z).1 : ℝ)| |((ratStep^[N] z).2 : ℝ)|) / (N : ℝ)) atTop
      = (limsup (fun n : ℕ =>
            ((oddCount (ratCode z) n : ℝ) / (n : ℝ)) * Real.logb 2 3) atTop - 1)
          * Real.log 2 := by
  obtain ⟨q, w, hq, hq0, rfl⟩ := oddDen₂_common_den hz
  have hnp : ∀ i j : ℕ, i < j → numeratorOrbit q w i ≠ numeratorOrbit q w j :=
    fun i j hij he => hn i j hij ((ratStep_iterate_div_eq_iff hq w i j).mpr he)
  rw [ratCode_div hq, ← limsup_log_norm_of_no_repeat hq hq0 w hnp]
  simp only [ratStep_norm_div hq hq0]

/-! ### Integer points, and the remarks after `thm:growthdistortion` -/

private theorem numeratorOrbit_one_eq (z : Point) (n : ℕ) :
    numeratorOrbit 1 z n = orbit z n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change numeratorStep 1 (numeratorOrbit 1 z n) = step (orbit z n)
    rw [ih, numeratorStep_one]

/-- `thm:growthdistortion`, "in particular" clause, for integer lattice
points (`q = 1`): an orbit of the lattice map that is not eventually
periodic has `liminf log R_N / N = (d_w - 1) log 2`. -/
theorem liminf_log_height_of_not_eventuallyPeriodic (z : Point)
    (hz : ¬ EventuallyPeriodic z) :
    liminf (fun N : ℕ => Real.log (height (orbit z N) : ℝ) / (N : ℝ)) atTop
      = (lowerExponent (code z) - 1) * Real.log 2 := by
  have hnp : ∀ i j : ℕ, i < j → numeratorOrbit 1 z i ≠ numeratorOrbit 1 z j := by
    intro i j hij he
    rw [numeratorOrbit_one_eq, numeratorOrbit_one_eq] at he
    exact hz ⟨i, j, hij, he⟩
  have h := liminf_log_height_of_no_repeat (q := 1) (by decide) one_pos z hnp
  rw [numeratorCode_one] at h
  simpa only [numeratorOrbit_one_eq] using h

/-- Remark after `thm:growthdistortion`: "local finiteness forces escape".
A trajectory without repeated states has radius tending to infinity. -/
theorem tendsto_height_atTop_of_no_repeat {q : ℤ} {z : Point}
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    Tendsto (fun N : ℕ => height (numeratorOrbit q z N)) atTop atTop := by
  rw [tendsto_atTop]
  intro K
  have hf : ((numeratorOrbit q z) ⁻¹' {p : Point | height p < K}).Finite :=
    Set.Finite.preimage (numeratorOrbit_injective_of_no_repeat hnp).injOn
      (finite_height_box K)
  have h := hf.eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at h
  filter_upwards [h] with N hN
  exact not_lt.mp hN

/-- Remark after `thm:growthdistortion`: the lower growth rate of a
trajectory without repeated states is nonnegative (since `d_w ≥ 1` by
`rational_lowerExponent_repeat`). -/
theorem liminf_log_height_nonneg_of_no_repeat {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q)
    (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    0 ≤ liminf (fun N : ℕ =>
      Real.log (height (numeratorOrbit q z N) : ℝ) / (N : ℝ)) atTop := by
  rw [liminf_log_height_of_no_repeat hq hq0 z hnp]
  have h1 : 1 ≤ lowerExponent (numeratorCode q z) := by
    by_contra h
    obtain ⟨i, j, hij, he⟩ := rational_lowerExponent_repeat hq z (not_le.mp h)
    exact hnp i j hij he
  exact mul_nonneg (by linarith) log_two_pos.le

/-- Remark after `thm:growthdistortion`: "supercritical nonperiodic rational
orbits have positive lower exponential growth rate; at critical dimension
the lower rate is zero". -/
theorem liminf_log_height_pos_iff_of_no_repeat {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q)
    (z : Point)
    (hnp : ∀ i j : ℕ, i < j → numeratorOrbit q z i ≠ numeratorOrbit q z j) :
    0 < liminf (fun N : ℕ =>
        Real.log (height (numeratorOrbit q z N) : ℝ) / (N : ℝ)) atTop
      ↔ 1 < lowerExponent (numeratorCode q z) := by
  rw [liminf_log_height_of_no_repeat hq hq0 z hnp]
  constructor
  · intro h
    by_contra hle
    have h2 : (lowerExponent (numeratorCode q z) - 1) * Real.log 2 ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) log_two_pos.le
    linarith
  · intro h
    exact mul_pos (by linarith) log_two_pos

/-- On the expanding line `a + b = -1` every step has a nonzero color. -/
theorem expanding_line_code (a : ℤ) (n : ℕ) : code (a, -1 - a) n = true := by
  rw [code, line_orbit]
  simp only [binaryOdd, decide_eq_true_eq]
  omega

/-- Non-vacuity of the "in particular" clause of `thm:growthdistortion`: the
integer points `(a, -1 - a)`, `a > 0`, are not eventually periodic
(`expanding_line_not_periodic`), and the theorem gives their exact lower
growth rate `log (3/2) = log 3 - log 2`. -/
theorem expanding_line_growth_rate {a : ℤ} (ha : 0 < a) :
    liminf (fun N : ℕ => Real.log (height (orbit (a, -1 - a) N) : ℝ) / (N : ℝ)) atTop
      = Real.log 3 - Real.log 2 := by
  rw [liminf_log_height_of_not_eventuallyPeriodic _ (expanding_line_not_periodic ha)]
  have hcode : code (a, -1 - a) = fun _ => true := funext (expanding_line_code a)
  rw [hcode, lowerExponent_const_true, ← Real.log_div_log, sub_mul, one_mul,
    div_mul_cancel₀ _ log_two_pos.ne']

/-- Remark after `thm:growthdistortion`: "the nonperiodicity restriction
matters (the scalar fixed point `-1` is a counterexample otherwise)".  At
the fixed point `-1 = (-1, 0)` the radius is constant, so the growth rate is
`0`, while `(d_w - 1) log 2 = log (3/2) ≠ 0`. -/
theorem growth_rate_fails_at_fixed_point :
    liminf (fun N : ℕ => Real.log (height (orbit (-1, 0) N) : ℝ) / (N : ℝ)) atTop = 0 ∧
      (lowerExponent (code (-1, 0)) - 1) * Real.log 2 ≠ 0 := by
  have horb : ∀ N : ℕ, orbit (-1, 0) N = (-1, 0) := by
    intro N
    induction N with
    | zero => rfl
    | succ N ih =>
      change step (orbit (-1, 0) N) = (-1, 0)
      rw [ih]
      decide
  have hcode : code (-1, 0) = fun _ => true := by
    funext n
    simp only [code, horb]
    decide
  constructor
  · have hfun : (fun N : ℕ => Real.log (height (orbit (-1, 0) N) : ℝ) / (N : ℝ))
        = fun _ => 0 := by
      funext N
      have hh : height (-1, 0) = 1 := by decide
      rw [horb, hh]
      simp
    rw [hfun]
    exact liminf_const 0
  · rw [hcode, lowerExponent_const_true]
    exact (mul_pos (by linarith [one_lt_logb_two_three]) log_two_pos).ne'

/-- The nonzero-image hypothesis of `numerator_log_discrepancy_small` (and
the "all `N + 1` states are nonzero" hypothesis of `thm:growthdistortion`)
is not automatic: `-1/3` is sent to `0`. -/
theorem numeratorStep_can_hit_zero : numeratorStep 3 (-1, 0) = (0, 0) := by decide

#print axioms numerator_height_odd_two_sided
#print axioms numerator_log_discrepancy_large
#print axioms numerator_log_discrepancy_small
#print axioms sum_inv_height_le
#print axioms growth_distortion
#print axioms lowRadiusCount_le
#print axioms growth_distortion_with_count
#print axioms growth_distortion_explicit
#print axioms liminf_log_height_of_no_repeat
#print axioms limsup_log_height_of_no_repeat
#print axioms rational_point_liminf_log_norm
#print axioms rational_point_limsup_log_norm
#print axioms liminf_log_height_of_not_eventuallyPeriodic
#print axioms tendsto_height_atTop_of_no_repeat
#print axioms liminf_log_height_pos_iff_of_no_repeat
#print axioms growth_rate_fails_at_fixed_point
#print axioms expanding_line_growth_rate

end ColoredCarry
