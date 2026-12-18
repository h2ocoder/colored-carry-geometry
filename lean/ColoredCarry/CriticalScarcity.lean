import ColoredCarry.Sparsity
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic

/-!
# Scarcity of low-surplus scalar prefixes (manuscript `cor:criticalscarcity`)

Formalization of Corollary `cor:criticalscarcity` (`paper/colored_carry_geometry.tex`,
lines 326–340) for the shortened Collatz map `T = scalarStep 1` (`x/2` on even `x`,
`(3x+1)/2` on odd `x`) on positive integers.

Notation: `x_i = scalarOrbit 1 x i`, `s_i = visits 1 x i` (number of odd inputs among
`x_0, …, x_{i-1}`), `M_i = 3^{s_i} / 2^i`, `C = 64/27`.

## Contents

* `collatz_product_formula` (integers, division free) and `collatz_product_formula_rat`:
  the exact product formula `x_i = x_0 M_i ∏_{j<i, x_j odd} (1 + 1/(3 x_j))`.
* `collatz_lower_bound` (integers), `collatz_lower_bound_real`: `x_0 M_i ≤ x_i`.
* `collatz_upper_bound_ninth` (over `ℚ`), `collatz_upper_bound_ninth_int` (over `ℤ`):
  `x_i^9 ≤ (C x_0 M_i)^9 (i+1)`; `collatz_upper_bound`: the manuscript's
  `x_i ≤ C x_0 M_i (i+1)^{1/9}` with a real root (`Real.rpow`).
* `collatz_two_sided_bound`: the displayed two-sided bound, quantified as in the manuscript.
* `collatz_max_multiplier_ninth`, `collatz_max_multiplier`:
  `max_{i ≤ N} M_i ≥ (N+1)^{8/9}/(C x_0)`.
* `collatz_low_multiplier_count`: `#{0 ≤ i ≤ N : M_i ≤ A} ≤ C x_0 A (N+1)^{1/9}`.
* `collatz_low_multiplier_density_zero`, `collatz_low_surplus_density_zero`: on a positive
  orbit that is not eventually periodic the low-surplus times have density zero.

## Formalization choices, deviations and limits

* "Distinct states `x_0, …, x_N`" is `Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))`.  The
  upper bound at index `n` only uses distinctness of the *inputs* `x_0, …, x_{n-1}`
  (`range n`), which is weaker than the manuscript's hypothesis.  Distinctness cannot be
  dropped: on the cycle `1 → 2 → 1` the ninth-power bound fails at `i = 7`.
* The proof follows the manuscript's (product formula, units modulo three after the first
  odd step, the `m`-th odd unit is `≥ 3m - 2`, Bernoulli, telescoping, three omitted
  factors `≤ 4/3`), organized without sorting: the largest element of a set of `m` distinct
  positive odd units modulo three is `≥ 3m - 2`, and one inducts on the cardinality; the
  "first odd input" is replaced by "at most one odd input is divisible by three".
* The counting bound is proved for `A ≥ 0` (manuscript: `A > 0`) and the density statement
  for every real `β < 8/9` (manuscript: `0 ≤ β < 8/9`).
* "Nonperiodic orbit" is `¬ ScalarEventuallyPeriodic 1 x` (no repeated state); the density
  statement is false for eventually periodic positive orbits (e.g. `x = 1`).  Density zero
  is natural density: `#{i ≤ N : …} / (N+1) → 0`.  No positive orbit satisfying this
  hypothesis is known (its existence would refute the Collatz conjecture), so the density
  theorem may be vacuous; it does not show that such an orbit cannot exist.
-/

namespace ColoredCarry
open Finset

/-! ## The exact product formula and the lower bound -/

private theorem scalarStep_one_even {n : ℤ} (h : n % 2 = 0) : 2 * scalarStep 1 n = n := by
  simp [scalarStep, h]; omega

private theorem scalarStep_one_odd {n : ℤ} (h : n % 2 = 1) : 2 * scalarStep 1 n = 3 * n + 1 := by
  have h' : ¬ n % 2 = 0 := by omega
  simp [scalarStep, h']; omega

private theorem visits_succ_even {q x : ℤ} {k : ℕ} (h : scalarOrbit q x k % 2 = 0) :
    visits q x (k+1) = visits q x k := by
  simp [visits, h]

private theorem visits_succ_odd {q x : ℤ} {k : ℕ} (h : scalarOrbit q x k % 2 = 1) :
    visits q x (k+1) = visits q x k + 1 := by
  have h' : ¬ scalarOrbit q x k % 2 = 0 := by omega
  simp [visits, h']

/-- Positivity is preserved along the shortened Collatz orbit. -/
theorem collatz_orbit_pos {x : ℤ} (hx : 0 < x) (n : ℕ) : 0 < scalarOrbit 1 x n := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    rw [scalarOrbit]
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit 1 x n) with h | h
    · have := scalarStep_one_even h; omega
    · have := scalarStep_one_odd h; omega

/-- **Exact product formula**, division-free integer form (manuscript
`cor:criticalscarcity`, first sentence of the proof, line 338):
`2^n x_n ∏_{j<n, x_j odd} (3 x_j) = 3^{s_n} x_0 ∏_{j<n, x_j odd} (3 x_j + 1)`.
Valid for every integer start (no positivity is needed in this form). -/
theorem collatz_product_formula (x : ℤ) (n : ℕ) :
    2^n * scalarOrbit 1 x n *
        ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1), (3 * scalarOrbit 1 x j) =
      3^visits 1 x n * x *
        ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
          (3 * scalarOrbit 1 x j + 1) := by
  induction n with
  | zero => simp [scalarOrbit, visits]
  | succ n ih =>
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit 1 x n) with h | h
    · have hne : ¬ scalarOrbit 1 x n % 2 = 1 := by omega
      rw [range_add_one, filter_insert]
      simp only [hne, ↓reduceIte]
      rw [visits_succ_even h, pow_succ, ← ih]
      have hs := scalarStep_one_even h
      rw [scalarOrbit]
      linear_combination
        (2^n * ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
          (3 * scalarOrbit 1 x j)) * hs
    · rw [range_add_one, filter_insert]
      simp only [h, ↓reduceIte]
      rw [prod_insert (by simp), prod_insert (by simp), visits_succ_odd h, pow_succ, pow_succ]
      have hs := scalarStep_one_odd h
      rw [scalarOrbit]
      linear_combination
        (2^n * (3 * scalarOrbit 1 x n) *
          ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
            (3 * scalarOrbit 1 x j)) * hs + 3 * (3 * scalarOrbit 1 x n + 1) * ih

/-- **Lower bound** `x_0 M_n ≤ x_n` of `cor:criticalscarcity` in integer form:
`3^{s_n} x_0 ≤ 2^n x_n` for a positive start.  No distinctness is needed. -/
theorem collatz_lower_bound {x : ℤ} (hx : 0 < x) (n : ℕ) :
    3^visits 1 x n * x ≤ 2^n * scalarOrbit 1 x n := by
  induction n with
  | zero => simp [scalarOrbit, visits]
  | succ n ih =>
    have hp := collatz_orbit_pos hx n
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit 1 x n) with h | h
    · rw [visits_succ_even h, pow_succ, scalarOrbit]
      have hs := scalarStep_one_even h
      calc 3^visits 1 x n * x ≤ 2^n * scalarOrbit 1 x n := ih
        _ = 2^n * 2 * scalarStep 1 (scalarOrbit 1 x n) := by
          linear_combination (-(2:ℤ)^n) * hs
    · rw [visits_succ_odd h, pow_succ, pow_succ, scalarOrbit]
      have hs := scalarStep_one_odd h
      have h2 : (0:ℤ) < 2^n := by positivity
      calc 3^visits 1 x n * 3 * x = 3 * (3^visits 1 x n * x) := by ring
        _ ≤ 3 * (2^n * scalarOrbit 1 x n) := by linarith
        _ ≤ 2^n * (3 * scalarOrbit 1 x n + 1) := by nlinarith
        _ = 2^n * 2 * scalarStep 1 (scalarOrbit 1 x n) := by
          linear_combination (-(2:ℤ)^n) * hs

/-! ## Distinct odd units modulo three: counting and Bernoulli -/

/-- A set of positive integers `≡ 1, 5 (mod 6)` with largest element `U` has at most
`(U+2)/3` elements: the `m`-th odd unit modulo three is at least `3m - 2`. -/
private theorem unit_card_le (S : Finset ℤ) (hS : ∀ u ∈ S, u % 6 = 1 ∨ u % 6 = 5)
    (hpos : ∀ u ∈ S, 0 < u) {U : ℤ} (hU : U ∈ S) (hmax : ∀ u ∈ S, u ≤ U) :
    3 * (#S : ℤ) ≤ U + 2 := by
  have hc : #S ≤ #(Icc (0:ℤ) (U/3)) := by
    apply card_le_card_of_injOn (fun u => u / 3)
    · intro u hu
      have h1 := hpos u hu
      have h2 := hmax u hu
      change u / 3 ∈ Icc (0:ℤ) (U/3)
      exact mem_Icc.mpr ⟨by omega, by omega⟩
    · intro u hu v hv he
      have h1 := hS u hu
      have h2 := hS v hv
      simp only at he
      omega
  rw [Int.card_Icc] at hc
  have h3 := hS U hU
  have h4 := hpos U hU
  omega

/-- Bernoulli step: if `u ≥ 3(m+3) - 2` then `(1 + 1/(3u))^9 ≤ (m+2)/(m+1)`. -/
private theorem corr_pow_le {u : ℤ} {m : ℕ} (hu : 3 * (m:ℤ) + 7 ≤ u) :
    (1 + 1 / (3 * (u:ℚ)))^9 ≤ ((m:ℚ) + 2) / ((m:ℚ) + 1) := by
  have hm : (0:ℚ) ≤ m := Nat.cast_nonneg m
  have hu' : 3 * (m:ℚ) + 7 ≤ u := by exact_mod_cast hu
  obtain ⟨t, ht⟩ : ∃ t : ℚ, t = 3 * (u:ℚ) := ⟨_, rfl⟩
  rw [← ht]
  have ht' : 9 * (m:ℚ) + 21 ≤ t := by rw [ht]; linarith
  have hb := one_add_mul_le_pow (a := -1 / (t + 1)) (by
    rw [le_div_iff₀ (by linarith)]; linarith) 9
  have h1 : (1:ℚ) + ((9:ℕ):ℚ) * (-1 / (t+1)) = (t - 8) / (t + 1) := by
    have : t + 1 ≠ 0 := by linarith
    push_cast; field_simp; ring
  have h2 : (1:ℚ) + -1 / (t+1) = t / (t+1) := by
    have : t + 1 ≠ 0 := by linarith
    field_simp; ring
  rw [h1, h2] at hb
  have h3 : (1 + 1 / t) = (t / (t+1))⁻¹ := by
    have : t + 1 ≠ 0 := by linarith
    have : t ≠ 0 := by linarith
    field_simp
  rw [h3, inv_pow]
  have hpos : (0:ℚ) < (t - 8) / (t + 1) := by apply div_pos <;> linarith
  calc ((t / (t+1))^9)⁻¹ ≤ ((t - 8) / (t + 1))⁻¹ := inv_anti₀ hpos hb
    _ = (t + 1) / (t - 8) := inv_div _ _
    _ ≤ ((m:ℚ) + 2) / ((m:ℚ) + 1) := by
      rw [div_le_div_iff₀ (by linarith) (by linarith)]
      nlinarith

private theorem corr_le (u : ℤ) (hu : 0 < u) : (1 + 1 / (3 * (u:ℚ)))^9 ≤ (4/3)^9 := by
  have h1 : (1:ℚ) ≤ u := by exact_mod_cast hu
  apply pow_le_pow_left₀ (by positivity)
  have : 1 / (3 * (u:ℚ)) ≤ 1/3 := one_div_le_one_div_of_le (by norm_num) (by linarith)
  linarith

private theorem corr_nonneg (u : ℤ) (hu : 0 < u) : 0 ≤ (1 + 1 / (3 * (u:ℚ)))^9 := by
  have h1 : (0:ℚ) < u := by exact_mod_cast hu
  positivity

/-- Telescoping: `m+2` distinct positive odd units modulo three have ninth-power
correction product at most `(4/3)^18 (m+1)`. -/
private theorem unit_prod_aux (m : ℕ) : ∀ S : Finset ℤ, #S = m + 2 →
    (∀ u ∈ S, 0 < u ∧ (u % 6 = 1 ∨ u % 6 = 5)) →
    ∏ u ∈ S, (1 + 1 / (3 * (u:ℚ)))^9 ≤ (4/3)^18 * ((m:ℚ) + 1) := by
  induction m with
  | zero =>
    intro S hc hS
    calc ∏ u ∈ S, (1 + 1 / (3 * (u:ℚ)))^9 ≤ ∏ _u ∈ S, ((4:ℚ)/3)^9 :=
          prod_le_prod₀ (fun u hu => corr_nonneg u (hS u hu).1)
            (fun u hu => corr_le u (hS u hu).1)
      _ = (4/3)^18 * (((0:ℕ):ℚ) + 1) := by rw [prod_const, hc]; norm_num
  | succ m ih =>
    intro S hc hS
    have hne : S.Nonempty := card_pos.mp (by omega)
    have hU := max'_mem S hne
    have hcard := unit_card_le S (fun u hu => (hS u hu).2) (fun u hu => (hS u hu).1) hU
      (fun u hu => le_max' S u hu)
    rw [hc] at hcard
    have hbig : 3 * (m:ℤ) + 7 ≤ S.max' hne := by push_cast at hcard; omega
    have hb := corr_pow_le hbig
    have hrest := ih (S.erase (S.max' hne)) (by rw [card_erase_of_mem hU, hc]; rfl)
      (fun u hu => hS u (mem_of_mem_erase hu))
    rw [← mul_prod_erase S _ hU]
    have hm : (0:ℚ) ≤ m := Nat.cast_nonneg m
    calc _ ≤ (((m:ℚ) + 2) / ((m:ℚ) + 1)) * ((4/3)^18 * ((m:ℚ) + 1)) :=
          mul_le_mul hb hrest
            (prod_nonneg (fun u hu => corr_nonneg u (hS u (mem_of_mem_erase hu)).1))
            (by positivity)
      _ = (4/3)^18 * (((m+1:ℕ):ℚ) + 1) := by
        have : (m:ℚ) + 1 ≠ 0 := by linarith
        push_cast; field_simp; ring

private theorem unit_prod_bound (S : Finset ℤ)
    (hS : ∀ u ∈ S, 0 < u ∧ (u % 6 = 1 ∨ u % 6 = 5)) :
    ∏ u ∈ S, (1 + 1 / (3 * (u:ℚ)))^9 ≤ (4/3)^18 * ((#S:ℚ) + 1) := by
  have hcard : (0:ℚ) ≤ #S := Nat.cast_nonneg _
  rcases Nat.lt_or_ge #S 2 with h | h
  · calc ∏ u ∈ S, (1 + 1 / (3 * (u:ℚ)))^9 ≤ ∏ _u ∈ S, ((4:ℚ)/3)^9 :=
          prod_le_prod₀ (fun u hu => corr_nonneg u (hS u hu).1)
            (fun u hu => corr_le u (hS u hu).1)
      _ = (((4:ℚ)/3)^9)^#S := prod_const _
      _ ≤ (((4:ℚ)/3)^9)^2 := pow_le_pow_right₀ (by norm_num) h.le
      _ = (4/3)^18 * 1 := by norm_num
      _ ≤ (4/3)^18 * ((#S:ℚ) + 1) :=
        mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  · obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le h
    have hb := unit_prod_aux m S (by omega) hS
    apply hb.trans
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    rw [hm]; push_cast; linarith

/-! ## The correction product along a distinct positive orbit -/

/-- After an odd input, every later state is a unit modulo three. -/
private theorem unit3_after_odd {x : ℤ} {j : ℕ} (hj : scalarOrbit 1 x j % 2 = 1) (d : ℕ) :
    scalarOrbit 1 x (j + 1 + d) % 3 ≠ 0 := by
  induction d with
  | zero =>
    have := scalarStep_one_odd hj
    change scalarStep 1 (scalarOrbit 1 x j) % 3 ≠ 0
    omega
  | succ d ih =>
    change scalarStep 1 (scalarOrbit 1 x (j+1+d)) % 3 ≠ 0
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit 1 x (j+1+d)) with h | h
    · have := scalarStep_one_even h; omega
    · have := scalarStep_one_odd h; omega

/-- Ninth-power bound for the correction product `∏ (1 + 1/(3 x_j))` over the odd
inputs of a segment with distinct inputs: at most `(64/27)^9 (n+1)`. -/
private theorem correction_ninth_bound {x : ℤ} (hx : 0 < x) {n : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range n)) :
    (∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
        (1 + 1 / (3 * (scalarOrbit 1 x j : ℚ))))^9 ≤ (64/27)^9 * ((n:ℚ) + 1) := by
  obtain ⟨O, hO⟩ : ∃ O : Finset ℕ, O = (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1) :=
    ⟨_, rfl⟩
  obtain ⟨f, hf⟩ : ∃ f : ℕ → ℚ, f = fun j => (1 + 1 / (3 * (scalarOrbit 1 x j : ℚ)))^9 :=
    ⟨_, rfl⟩
  have hfnn : ∀ j, 0 ≤ f j := fun j => by rw [hf]; exact corr_nonneg _ (collatz_orbit_pos hx j)
  have hfle : ∀ j, f j ≤ (4/3)^9 := fun j => by rw [hf]; exact corr_le _ (collatz_orbit_pos hx j)
  rw [← prod_pow, ← hO]
  change ∏ j ∈ O, (fun j => (1 + 1 / (3 * (scalarOrbit 1 x j : ℚ)))^9) j ≤ _
  rw [← hf, ← prod_filter_mul_prod_filter_not O (fun j => scalarOrbit 1 x j % 3 = 0) f]
  have hOmem : ∀ j ∈ O, j < n ∧ scalarOrbit 1 x j % 2 = 1 := by
    intro j hj
    rw [hO, mem_filter, mem_range] at hj
    exact hj
  -- at most one odd input is divisible by three
  have h0card : #(O.filter (fun j => scalarOrbit 1 x j % 3 = 0)) ≤ 1 := by
    rw [card_le_one]
    intro a ha b hb
    obtain ⟨haO, ha3⟩ := mem_filter.mp ha
    obtain ⟨hbO, hb3⟩ := mem_filter.mp hb
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
    · have h := unit3_after_odd (hOmem a haO).2 (b - (a+1))
      rw [show a + 1 + (b - (a+1)) = b by omega] at h
      exact h hb3
    · have h := unit3_after_odd (hOmem b hbO).2 (a - (b+1))
      rw [show b + 1 + (a - (b+1)) = a by omega] at h
      exact h ha3
  have h0 : ∏ j ∈ O.filter (fun j => scalarOrbit 1 x j % 3 = 0), f j ≤ (4/3)^9 := by
    calc _ ≤ ∏ _j ∈ O.filter (fun j => scalarOrbit 1 x j % 3 = 0), ((4:ℚ)/3)^9 :=
          prod_le_prod₀ (fun j _ => hfnn j) (fun j _ => hfle j)
      _ = (((4:ℚ)/3)^9)^#(O.filter (fun j => scalarOrbit 1 x j % 3 = 0)) := prod_const _
      _ ≤ (((4:ℚ)/3)^9)^1 := pow_le_pow_right₀ (by norm_num) h0card
      _ = (4/3)^9 := pow_one _
  -- the remaining odd inputs are distinct positive odd units modulo three
  obtain ⟨O3, hO3⟩ : ∃ O3 : Finset ℕ, O3 = O.filter (fun j => ¬ scalarOrbit 1 x j % 3 = 0) :=
    ⟨_, rfl⟩
  rw [← hO3]
  have hO3mem : ∀ j ∈ O3, j < n ∧ scalarOrbit 1 x j % 2 = 1 ∧ ¬ scalarOrbit 1 x j % 3 = 0 := by
    intro j hj
    rw [hO3, mem_filter] at hj
    exact ⟨(hOmem j hj.1).1, (hOmem j hj.1).2, hj.2⟩
  have hinj3 : ∀ a ∈ O3, ∀ b ∈ O3, scalarOrbit 1 x a = scalarOrbit 1 x b → a = b := by
    intro a ha b hb he
    exact hinj (mem_coe.mpr (mem_range.mpr (hO3mem a ha).1))
      (mem_coe.mpr (mem_range.mpr (hO3mem b hb).1)) he
  have h3 : ∏ j ∈ O3, f j ≤ (4/3)^18 * ((n:ℚ) + 1) := by
    have himg := prod_image (s := O3) (g := scalarOrbit 1 x)
      (f := fun u : ℤ => (1 + 1 / (3 * (u : ℚ)))^9) hinj3
    have hb := unit_prod_bound (O3.image (scalarOrbit 1 x)) (by
      intro u hu
      obtain ⟨j, hj, rfl⟩ := mem_image.mp hu
      obtain ⟨_, h2, h3⟩ := hO3mem j hj
      have hp := collatz_orbit_pos hx j
      exact ⟨hp, by omega⟩)
    rw [himg, ← hf] at hb
    apply hb.trans
    have hc : #(O3.image (scalarOrbit 1 x)) ≤ n := by
      calc #(O3.image (scalarOrbit 1 x)) ≤ #O3 := card_image_le
        _ ≤ #O := by rw [hO3]; exact card_filter_le _ _
        _ ≤ #(range n) := by rw [hO]; exact card_filter_le _ _
        _ = n := card_range n
    have hc' : ((#(O3.image (scalarOrbit 1 x)) : ℚ)) ≤ n := by exact_mod_cast hc
    exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have hnn : 0 ≤ ∏ j ∈ O3, f j := prod_nonneg (fun j _ => hfnn j)
  calc _ ≤ (4/3)^9 * ((4/3)^18 * ((n:ℚ) + 1)) := mul_le_mul h0 h3 hnn (by positivity)
    _ = (64/27)^9 * ((n:ℚ) + 1) := by ring

/-- **Exact product formula**, rational form as in the manuscript (proof of
`cor:criticalscarcity`, line 338): `2^n x_n = 3^{s_n} x_0 ∏_{j<n, x_j odd} (1 + 1/(3 x_j))`,
i.e. `x_n = x_0 M_n ∏ (1 + 1/(3x_j))`, for a positive start. -/
theorem collatz_product_formula_rat {x : ℤ} (hx : 0 < x) (n : ℕ) :
    (2:ℚ)^n * scalarOrbit 1 x n = 3^visits 1 x n * x *
      ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
        (1 + 1 / (3 * (scalarOrbit 1 x j : ℚ))) := by
  have h := collatz_product_formula x n
  have hq : ((2:ℚ)^n * scalarOrbit 1 x n) *
      ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
        (3 * (scalarOrbit 1 x j : ℚ)) =
      3^visits 1 x n * x * ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
        (3 * (scalarOrbit 1 x j : ℚ) + 1) := by exact_mod_cast h
  have hpos : ∀ j, (0:ℚ) < scalarOrbit 1 x j := fun j => by
    exact_mod_cast collatz_orbit_pos hx j
  have hA : (0:ℚ) < ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
      (3 * (scalarOrbit 1 x j : ℚ)) :=
    prod_pos (fun j _ => by have := hpos j; positivity)
  have hfac : ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
        (1 + 1 / (3 * (scalarOrbit 1 x j : ℚ))) =
      (∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
        (3 * (scalarOrbit 1 x j : ℚ) + 1)) /
      ∏ j ∈ (range n).filter (fun j => scalarOrbit 1 x j % 2 = 1),
        (3 * (scalarOrbit 1 x j : ℚ)) := by
    rw [← prod_div_distrib]
    apply prod_congr rfl
    intro j _
    have := (hpos j).ne'
    field_simp
  rw [hfac, ← mul_div_assoc, eq_div_iff hA.ne', hq]

/-- **Upper bound of `cor:criticalscarcity` in ninth-power form** (no real roots):
if `x_0 > 0` and the inputs `x_0, …, x_{n-1}` are distinct, then
`(2^n x_n)^9 ≤ (64/27)^9 (3^{s_n} x_0)^9 (n+1)`, i.e. `x_n^9 ≤ (C x_0 M_n)^9 (n+1)`. -/
theorem collatz_upper_bound_ninth {x : ℤ} (hx : 0 < x) {n : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range n)) :
    ((2:ℚ)^n * scalarOrbit 1 x n)^9 ≤
      (64/27)^9 * (3^visits 1 x n * (x:ℚ))^9 * ((n:ℚ) + 1) := by
  rw [collatz_product_formula_rat hx n, mul_pow]
  have h := correction_ninth_bound hx hinj
  have hx' : (0:ℚ) < x := by exact_mod_cast hx
  have hnn : (0:ℚ) ≤ (3^visits 1 x n * (x:ℚ))^9 := by positivity
  calc _ ≤ (3^visits 1 x n * (x:ℚ))^9 * ((64/27)^9 * ((n:ℚ) + 1)) :=
        mul_le_mul_of_nonneg_left h hnn
    _ = _ := by ring

/-- Integer form of `collatz_upper_bound_ninth`:
`27^9 (2^n x_n)^9 ≤ 64^9 (3^{s_n} x_0)^9 (n+1)`. -/
theorem collatz_upper_bound_ninth_int {x : ℤ} (hx : 0 < x) {n : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range n)) :
    27^9 * (2^n * scalarOrbit 1 x n)^9 ≤
      64^9 * (3^visits 1 x n * x)^9 * ((n:ℤ) + 1) := by
  have h := mul_le_mul_of_nonneg_left (collatz_upper_bound_ninth hx hinj)
    (by positivity : (0:ℚ) ≤ 27^9)
  have h' : (27:ℚ)^9 * ((2:ℚ)^n * scalarOrbit 1 x n)^9 ≤
      64^9 * (3^visits 1 x n * (x:ℚ))^9 * ((n:ℚ) + 1) := by
    apply h.trans_eq
    ring
  exact_mod_cast h'

/-! ## Real-root forms of the two-sided bound -/

/-- **Lower bound** of `cor:criticalscarcity` in the manuscript's form `x_0 M_n ≤ x_n`,
with `M_n = 3^{s_n}/2^n`. -/
theorem collatz_lower_bound_real {x : ℤ} (hx : 0 < x) (n : ℕ) :
    (x:ℝ) * ((3:ℝ)^visits 1 x n / 2^n) ≤ (scalarOrbit 1 x n : ℝ) := by
  have h : (3:ℝ)^visits 1 x n * (x:ℝ) ≤ 2^n * (scalarOrbit 1 x n : ℝ) := by
    exact_mod_cast collatz_lower_bound hx n
  rw [← mul_div_assoc, div_le_iff₀ (by positivity)]
  linarith

private theorem ninth_root_pow {y : ℝ} (hy : 0 ≤ y) : (y^((1:ℝ)/9))^9 = y := by
  have h := Real.rpow_inv_natCast_pow hy (n := 9) (by norm_num)
  rw [one_div]
  exact_mod_cast h

/-- **Upper bound** of `cor:criticalscarcity` exactly as in the manuscript:
`x_n ≤ C x_0 M_n (n+1)^{1/9}` with `C = 64/27`, `M_n = 3^{s_n}/2^n`, for a positive start
whose inputs `x_0, …, x_{n-1}` are distinct. -/
theorem collatz_upper_bound {x : ℤ} (hx : 0 < x) {n : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range n)) :
    (scalarOrbit 1 x n : ℝ) ≤
      (64/27) * (x:ℝ) * ((3:ℝ)^visits 1 x n / 2^n) * ((n:ℝ) + 1)^((1:ℝ)/9) := by
  have hQ := (Rat.cast_le (K := ℝ)).mpr (collatz_upper_bound_ninth hx hinj)
  push_cast at hQ
  have hx' : (0:ℝ) < x := by exact_mod_cast hx
  have hn : (0:ℝ) ≤ (n:ℝ) + 1 := by positivity
  have hr0 : 0 ≤ ((n:ℝ) + 1)^((1:ℝ)/9) := Real.rpow_nonneg hn _
  have hr9 := ninth_root_pow hn
  have hle : (2:ℝ)^n * (scalarOrbit 1 x n : ℝ) ≤
      (64/27) * (3^visits 1 x n * (x:ℝ)) * ((n:ℝ) + 1)^((1:ℝ)/9) := by
    apply le_of_pow_le_pow_left₀ (n := 9) (by norm_num) (by positivity)
    calc ((2:ℝ)^n * (scalarOrbit 1 x n : ℝ))^9
        ≤ (64/27)^9 * (3^visits 1 x n * (x:ℝ))^9 * ((n:ℝ) + 1) := hQ
      _ = ((64/27) * (3^visits 1 x n * (x:ℝ)))^9 * (((n:ℝ) + 1)^((1:ℝ)/9))^9 := by
        rw [hr9]; ring
      _ = _ := by ring
  have h2 : (0:ℝ) < 2^n := by positivity
  calc (scalarOrbit 1 x n : ℝ) = (2^n * (scalarOrbit 1 x n : ℝ)) / 2^n := by field_simp
    _ ≤ ((64/27) * (3^visits 1 x n * (x:ℝ)) * ((n:ℝ) + 1)^((1:ℝ)/9)) / 2^n :=
      div_le_div_of_nonneg_right hle h2.le
    _ = _ := by ring

/-- **The two-sided bound of `cor:criticalscarcity`** (lines 327–330), quantified as in
the manuscript: if `x_0, …, x_N` are distinct positive states then for all `0 ≤ i ≤ N`,
`x_0 M_i ≤ x_i ≤ C x_0 M_i (i+1)^{1/9}` with `C = 64/27`, `M_i = 3^{s_i}/2^i`. -/
theorem collatz_two_sided_bound {x : ℤ} (hx : 0 < x) {N : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) (i : ℕ) (hi : i ≤ N) :
    (x:ℝ) * ((3:ℝ)^visits 1 x i / 2^i) ≤ (scalarOrbit 1 x i : ℝ) ∧
    (scalarOrbit 1 x i : ℝ) ≤
      (64/27) * (x:ℝ) * ((3:ℝ)^visits 1 x i / 2^i) * ((i:ℝ) + 1)^((1:ℝ)/9) :=
  ⟨collatz_lower_bound_real hx i, collatz_upper_bound hx (hinj.mono (fun j hj =>
    mem_coe.mpr (mem_range.mpr (by have := mem_range.mp (mem_coe.mp hj); omega))))⟩

/-! ## Consequences: the largest multiplier and the counting bound -/

/-- `N+1` distinct positive integers contain one that is at least `N+1`. -/
private theorem exists_large_state {x : ℤ} (hx : 0 < x) {N : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) :
    ∃ i ≤ N, (N:ℤ) + 1 ≤ scalarOrbit 1 x i := by
  by_contra hcon
  have hc : #(range (N+1)) ≤ #(Icc (1:ℤ) N) := by
    apply card_le_card_of_injOn (scalarOrbit 1 x) _ hinj
    intro i hi
    have hi' : i ≤ N := by have := mem_range.mp (mem_coe.mp hi); omega
    have h1 := collatz_orbit_pos hx i
    have h2 : scalarOrbit 1 x i < (N:ℤ) + 1 := by
      by_contra h
      exact hcon ⟨i, hi', by omega⟩
    exact mem_Icc.mpr ⟨by omega, by omega⟩
  rw [card_range, Int.card_Icc] at hc
  omega

private theorem injOn_prefix {x : ℤ} {N i : ℕ} (hi : i ≤ N)
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) :
    Set.InjOn (scalarOrbit 1 x) ↑(range i) :=
  hinj.mono (fun j hj => mem_coe.mpr (mem_range.mpr (by
    have := mem_range.mp (mem_coe.mp hj); omega)))

/-- **Largest multiplier**, ninth-power integer form of
`max_{i ≤ N} M_i ≥ (N+1)^{8/9}/(C x_0)` (`cor:criticalscarcity`): if `x_0, …, x_N` are
distinct positive states, some `i ≤ N` has
`27^9 (N+1)^8 (2^i)^9 ≤ 64^9 x_0^9 (3^{s_i})^9`. -/
theorem collatz_max_multiplier_ninth {x : ℤ} (hx : 0 < x) {N : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) :
    ∃ i ≤ N, 27^9 * ((N:ℤ) + 1)^8 * (2^i)^9 ≤ 64^9 * x^9 * (3^visits 1 x i)^9 := by
  obtain ⟨i, hi, hbig⟩ := exists_large_state hx hinj
  refine ⟨i, hi, ?_⟩
  have hub := collatz_upper_bound_ninth_int hx (injOn_prefix hi hinj)
  have hN : (0:ℤ) < (N:ℤ) + 1 := by positivity
  have hpow : ((N:ℤ) + 1)^9 ≤ (scalarOrbit 1 x i)^9 := pow_le_pow_left₀ hN.le hbig 9
  have hi' : (i:ℤ) + 1 ≤ (N:ℤ) + 1 := by exact_mod_cast Nat.succ_le_succ hi
  apply le_of_mul_le_mul_right _ hN
  calc 27^9 * ((N:ℤ) + 1)^8 * (2^i)^9 * ((N:ℤ) + 1) = 27^9 * (2^i)^9 * ((N:ℤ) + 1)^9 := by ring
    _ ≤ 27^9 * (2^i)^9 * (scalarOrbit 1 x i)^9 :=
      mul_le_mul_of_nonneg_left hpow (by positivity)
    _ = 27^9 * (2^i * scalarOrbit 1 x i)^9 := by ring
    _ ≤ 64^9 * (3^visits 1 x i * x)^9 * ((i:ℤ) + 1) := hub
    _ ≤ 64^9 * (3^visits 1 x i * x)^9 * ((N:ℤ) + 1) :=
      mul_le_mul_of_nonneg_left hi' (by positivity)
    _ = 64^9 * x^9 * (3^visits 1 x i)^9 * ((N:ℤ) + 1) := by ring

/-- **Largest multiplier** exactly as in `cor:criticalscarcity`:
if `x_0, …, x_N` are distinct positive states then
`max_{i ≤ N} M_i ≥ (N+1)^{8/9}/(C x_0)`, `C = 64/27`, `M_i = 3^{s_i}/2^i`. -/
theorem collatz_max_multiplier {x : ℤ} (hx : 0 < x) {N : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) :
    ∃ i ≤ N, ((N:ℝ) + 1)^((8:ℝ)/9) / ((64/27) * (x:ℝ)) ≤ (3:ℝ)^visits 1 x i / 2^i := by
  obtain ⟨i, hi, hbig⟩ := exists_large_state hx hinj
  refine ⟨i, hi, ?_⟩
  have hx' : (0:ℝ) < x := by exact_mod_cast hx
  have hub := collatz_upper_bound hx (injOn_prefix hi hinj)
  have hbig' : (N:ℝ) + 1 ≤ (scalarOrbit 1 x i : ℝ) := by exact_mod_cast hbig
  have hN : (0:ℝ) < (N:ℝ) + 1 := by positivity
  have hi' : (i:ℝ) + 1 ≤ (N:ℝ) + 1 := by exact_mod_cast Nat.succ_le_succ hi
  have hroot : ((i:ℝ) + 1)^((1:ℝ)/9) ≤ ((N:ℝ) + 1)^((1:ℝ)/9) :=
    Real.rpow_le_rpow (by positivity) hi' (by norm_num)
  have hsplit : ((N:ℝ) + 1)^((8:ℝ)/9) * ((N:ℝ) + 1)^((1:ℝ)/9) = (N:ℝ) + 1 := by
    rw [← Real.rpow_add hN]; norm_num
  have hrpos : 0 < ((N:ℝ) + 1)^((1:ℝ)/9) := Real.rpow_pos_of_pos hN _
  obtain ⟨M, hM⟩ : ∃ M : ℝ, M = (3:ℝ)^visits 1 x i / 2^i := ⟨_, rfl⟩
  rw [← hM] at hub ⊢
  have hMpos : 0 < M := by rw [hM]; positivity
  rw [div_le_iff₀ (by positivity)]
  apply le_of_mul_le_mul_right _ hrpos
  rw [hsplit]
  calc (N:ℝ) + 1 ≤ scalarOrbit 1 x i := hbig'
    _ ≤ (64/27) * x * M * ((i:ℝ) + 1)^((1:ℝ)/9) := hub
    _ ≤ (64/27) * x * M * ((N:ℝ) + 1)^((1:ℝ)/9) :=
      mul_le_mul_of_nonneg_left hroot (by positivity)
    _ = M * ((64/27) * x) * ((N:ℝ) + 1)^((1:ℝ)/9) := by ring

/-- **Counting bound** exactly as in `cor:criticalscarcity`: if `x_0, …, x_N` are distinct
positive states then `#{0 ≤ i ≤ N : M_i ≤ A} ≤ C x_0 A (N+1)^{1/9}`, `C = 64/27`.
(The manuscript assumes `A > 0`; `A ≥ 0` suffices.) -/
theorem collatz_low_multiplier_count {x : ℤ} (hx : 0 < x) {N : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) {A : ℝ} (hA : 0 ≤ A)
    [DecidablePred fun i : ℕ => (3:ℝ)^visits 1 x i / 2^i ≤ A] :
    (#((range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ A)) : ℝ) ≤
      (64/27) * (x:ℝ) * A * ((N:ℝ) + 1)^((1:ℝ)/9) := by
  have hx' : (0:ℝ) < x := by exact_mod_cast hx
  have hN : (0:ℝ) < (N:ℝ) + 1 := by positivity
  have hrN : 0 ≤ ((N:ℝ) + 1)^((1:ℝ)/9) := Real.rpow_nonneg hN.le _
  obtain ⟨T, hT⟩ : ∃ T : ℝ, T = (64/27) * (x:ℝ) * A * ((N:ℝ) + 1)^((1:ℝ)/9) := ⟨_, rfl⟩
  obtain ⟨I, hI⟩ : ∃ I : Finset ℕ,
      I = (range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ A) := ⟨_, rfl⟩
  rw [← hT, ← hI]
  have hT0 : 0 ≤ T := by rw [hT]; positivity
  have hImem : ∀ i ∈ I, i ≤ N ∧ (3:ℝ)^visits 1 x i / 2^i ≤ A := by
    intro i hi
    rw [hI, mem_filter, mem_range] at hi
    exact ⟨by omega, hi.2⟩
  have hc : #I ≤ #(Icc (1:ℤ) ⌊T⌋) := by
    apply card_le_card_of_injOn (scalarOrbit 1 x)
    · intro i hi
      obtain ⟨hiN, hiA⟩ := hImem i (mem_coe.mp hi)
      have hub := collatz_upper_bound hx (injOn_prefix hiN hinj)
      have hi' : (i:ℝ) + 1 ≤ (N:ℝ) + 1 := by exact_mod_cast Nat.succ_le_succ hiN
      have hroot : ((i:ℝ) + 1)^((1:ℝ)/9) ≤ ((N:ℝ) + 1)^((1:ℝ)/9) :=
        Real.rpow_le_rpow (by positivity) hi' (by norm_num)
      have hri : 0 ≤ ((i:ℝ) + 1)^((1:ℝ)/9) := Real.rpow_nonneg (by positivity) _
      have hle : (scalarOrbit 1 x i : ℝ) ≤ T := by
        rw [hT]
        calc (scalarOrbit 1 x i : ℝ)
            ≤ (64/27) * (x:ℝ) * ((3:ℝ)^visits 1 x i / 2^i) * ((i:ℝ) + 1)^((1:ℝ)/9) := hub
          _ ≤ (64/27) * (x:ℝ) * A * ((i:ℝ) + 1)^((1:ℝ)/9) :=
            mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hiA (by positivity)) hri
          _ ≤ (64/27) * (x:ℝ) * A * ((N:ℝ) + 1)^((1:ℝ)/9) :=
            mul_le_mul_of_nonneg_left hroot (by positivity)
      have hp := collatz_orbit_pos hx i
      exact mem_Icc.mpr ⟨by omega, Int.le_floor.mpr hle⟩
    · exact hinj.mono (fun i hi => mem_coe.mpr (mem_range.mpr (by
        have := (hImem i (mem_coe.mp hi)).1; omega)))
  rw [Int.card_Icc] at hc
  have hfl : (0:ℤ) ≤ ⌊T⌋ := Int.floor_nonneg.mpr hT0
  have hc' : (#I : ℤ) ≤ ⌊T⌋ := by omega
  calc (#I : ℝ) = ((#I : ℤ) : ℝ) := (Int.cast_natCast _).symm
    _ ≤ (⌊T⌋ : ℝ) := by exact_mod_cast hc'
    _ ≤ T := Int.floor_le T

/-! ## Density zero of low-surplus times on a nonperiodic positive orbit -/

private theorem collatz_injective {x : ℤ} (h : ¬ ScalarEventuallyPeriodic 1 x) :
    Function.Injective (scalarOrbit 1 x) := by
  intro i j he
  rcases lt_trichotomy i j with hl | hl | hl
  · exact False.elim (h ⟨i, j, hl, he⟩)
  · exact hl
  · exact False.elim (h ⟨j, i, hl, he.symm⟩)

/-- **Density zero**, multiplier form (last sentence of `cor:criticalscarcity`): on a
positive orbit of the shortened Collatz map that is not eventually periodic, for every
`β < 8/9` the indices `i` with `M_i = 3^{s_i}/2^i ≤ (i+1)^β` have asymptotic density
zero.  (The manuscript assumes `0 ≤ β < 8/9`; the lower restriction is not needed.) -/
theorem collatz_low_multiplier_density_zero {x : ℤ} (hx : 0 < x)
    (hnp : ¬ ScalarEventuallyPeriodic 1 x) {β : ℝ} (hβ : β < 8/9)
    [DecidablePred fun i : ℕ => (3:ℝ)^visits 1 x i / 2^i ≤ ((i:ℝ) + 1)^β] :
    Filter.Tendsto (fun N : ℕ =>
        (#((range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ ((i:ℝ) + 1)^β)) : ℝ) /
          ((N:ℝ) + 1)) Filter.atTop (nhds 0) := by
  classical
  have hinj := collatz_injective hnp
  have hx' : (0:ℝ) < x := by exact_mod_cast hx
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = max β 0 := ⟨_, rfl⟩
  have hγ0 : 0 ≤ γ := by rw [hγ]; exact le_max_right _ _
  have hβγ : β ≤ γ := by rw [hγ]; exact le_max_left _ _
  have hγ1 : γ < 8/9 := by rw [hγ]; exact max_lt hβ (by norm_num)
  have hδ : 0 < 8/9 - γ := by linarith
  have hlim : Filter.Tendsto (fun N : ℕ => (64/27) * (x:ℝ) * ((N:ℝ) + 1)^(-(8/9 - γ)))
      Filter.atTop (nhds 0) := by
    have h1 : Filter.Tendsto (fun N : ℕ => ((N:ℝ) + 1)) Filter.atTop Filter.atTop :=
      Filter.tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
    have h2 := (tendsto_rpow_neg_atTop hδ).comp h1
    have h3 := h2.const_mul ((64/27) * (x:ℝ))
    simpa using h3
  apply squeeze_zero (fun N => by positivity) (fun N => ?_) hlim
  have hN : (0:ℝ) < (N:ℝ) + 1 := by positivity
  rw [div_le_iff₀ hN]
  have hsub : (range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ ((i:ℝ) + 1)^β) ⊆
      (range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ ((N:ℝ) + 1)^γ) := by
    intro i hi
    obtain ⟨hiN, hiβ⟩ := mem_filter.mp hi
    refine mem_filter.mpr ⟨hiN, hiβ.trans ?_⟩
    have hi1 : (1:ℝ) ≤ (i:ℝ) + 1 := by
      have : (0:ℝ) ≤ i := Nat.cast_nonneg i
      linarith
    have hiN' : (i:ℝ) + 1 ≤ (N:ℝ) + 1 := by
      have h := mem_range.mp hiN
      exact_mod_cast h
    calc ((i:ℝ) + 1)^β ≤ ((i:ℝ) + 1)^γ := Real.rpow_le_rpow_of_exponent_le hi1 hβγ
      _ ≤ ((N:ℝ) + 1)^γ := Real.rpow_le_rpow (by linarith) hiN' hγ0
  have hcount := collatz_low_multiplier_count hx (hinj.injOn (s := ↑(range (N+1))))
    (A := ((N:ℝ) + 1)^γ) (Real.rpow_nonneg hN.le _)
  have hcard : (#((range (N+1)).filter
        (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ ((i:ℝ) + 1)^β)) : ℝ) ≤
      #((range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ ((N:ℝ) + 1)^γ)) := by
    exact_mod_cast card_le_card hsub
  calc (#((range (N+1)).filter
        (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ ((i:ℝ) + 1)^β)) : ℝ)
      ≤ #((range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ ((N:ℝ) + 1)^γ)) := hcard
    _ ≤ (64/27) * (x:ℝ) * ((N:ℝ) + 1)^γ * ((N:ℝ) + 1)^((1:ℝ)/9) := hcount
    _ = (64/27) * (x:ℝ) * ((N:ℝ) + 1)^(-(8/9 - γ)) * ((N:ℝ) + 1) := by
      rw [mul_assoc, ← Real.rpow_add hN, mul_assoc ((64/27) * (x:ℝ)),
        ← Real.rpow_add_one hN.ne']
      congr 2
      ring

/-- The logarithmic surplus condition `s log_2 3 - i ≤ β log_2 (i+1)` is the multiplier
condition `3^s/2^i ≤ (i+1)^β`. -/
theorem surplus_le_iff_multiplier_le (s i : ℕ) (β : ℝ) :
    (s:ℝ) * Real.logb 2 3 - i ≤ β * Real.logb 2 ((i:ℝ) + 1) ↔
      (3:ℝ)^s / 2^i ≤ ((i:ℝ) + 1)^β := by
  have hi : (0:ℝ) < (i:ℝ) + 1 := by positivity
  have h1 : Real.logb 2 ((3:ℝ)^s / 2^i) = (s:ℝ) * Real.logb 2 3 - i := by
    rw [Real.logb_div (by positivity) (by positivity), Real.logb_pow, Real.logb_pow,
      Real.logb_self_eq_one (by norm_num), mul_one]
  have h2 : Real.logb 2 (((i:ℝ) + 1)^β) = β * Real.logb 2 ((i:ℝ) + 1) :=
    Real.logb_rpow_eq_mul_logb_of_pos hi
  rw [← h1, ← h2]
  exact Real.logb_le_logb (by norm_num) (by positivity) (Real.rpow_pos_of_pos hi _)

/-- **Density zero**, exactly as in the last sentence of `cor:criticalscarcity`: on a
positive orbit of the shortened Collatz map that is not eventually periodic, for every
`β < 8/9` the indices with `s_i log_2 3 - i ≤ β log_2 (i+1)` have asymptotic density zero:
`#{i ≤ N : …}/(N+1) → 0`.  (The manuscript assumes `0 ≤ β`; this is not needed.) -/
theorem collatz_low_surplus_density_zero {x : ℤ} (hx : 0 < x)
    (hnp : ¬ ScalarEventuallyPeriodic 1 x) {β : ℝ} (hβ : β < 8/9)
    [DecidablePred fun i : ℕ =>
      (visits 1 x i : ℝ) * Real.logb 2 3 - i ≤ β * Real.logb 2 ((i:ℝ) + 1)] :
    Filter.Tendsto (fun N : ℕ =>
        (#((range (N+1)).filter (fun i =>
          (visits 1 x i : ℝ) * Real.logb 2 3 - i ≤ β * Real.logb 2 ((i:ℝ) + 1))) : ℝ) /
          ((N:ℝ) + 1)) Filter.atTop (nhds 0) := by
  classical
  have h := collatz_low_multiplier_density_zero hx hnp hβ
  have hset : ∀ N : ℕ,
      (range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ ((i:ℝ) + 1)^β) =
      (range (N+1)).filter (fun i =>
        (visits 1 x i : ℝ) * Real.logb 2 3 - i ≤ β * Real.logb 2 ((i:ℝ) + 1)) :=
    fun N => filter_congr (fun i _ => (surplus_le_iff_multiplier_le _ i β).symm)
  exact h.congr (fun N => by rw [hset N])

#print axioms collatz_product_formula
#print axioms collatz_lower_bound
#print axioms collatz_upper_bound_ninth
#print axioms collatz_upper_bound_ninth_int
#print axioms collatz_upper_bound
#print axioms collatz_two_sided_bound
#print axioms collatz_max_multiplier_ninth
#print axioms collatz_max_multiplier
#print axioms collatz_low_multiplier_count
#print axioms collatz_low_multiplier_density_zero
#print axioms collatz_low_surplus_density_zero

end ColoredCarry
