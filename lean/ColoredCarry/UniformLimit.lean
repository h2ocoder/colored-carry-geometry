import ColoredCarry.Contraction
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Tactic

/-!
# The limit sentence of the uniform scalar distortion corollary (`cor:uniform`)

Manuscript: `paper/colored_carry_geometry.tex`, Corollary `cor:uniform` (lines 386–412).
The inequality `W_q(x_n) ≤ 2^{3652q+1} W_q(x) M_n` of that corollary is `scalar_distortion`
and `M_n → ∞` is `scalar_escape_multiplier` (both in `ColoredCarry/Contraction.lean`).
This file proves the remaining sentence (lines 392–393):

> For every nonrepeating orbit … `|x_n|/M_n` converges to a finite strictly positive limit.

Notation: `T_q = scalarStep q`, `x_n = scalarOrbit q x n`, `s_n = visits q x n` (number of
odd inputs among `x_0, …, x_{n-1}`), `M_n = 3^{s_n}/2^n`.

## Contents

* `scalar_injective_of_nonperiodic`, `scalar_ne_zero_of_nonperiodic`, `scalar_finite_below`,
  `scalar_abs_tendsto_atTop`: a nonrepeating orbit has distinct nonzero states and
  `|x_n| → ∞` (no parity hypothesis on `q` is needed for these).
* `scalar_product_formula` (integers, division free), `scalar_product_formula_real`
  (ratio form): `2^n x_n = 3^{s_n} x_0 ∏_{i<n, x_i odd} (1 + q/(3 x_i))` for odd `q`.
* `oddStepFactor`, `normalized_height_step`, `oddStepFactor_pos`,
  `abs_log_oddStepFactor_le`, `scalar_log_error_summable`: the step errors
  `log |1 + q/(3x_i)|` are absolutely summable (using `reciprocal_bound`, eq. (tail)).
* `scalar_normalized_tendsto`, `scalar_normalized_limit`, `scalar_normalized_limit_div`:
  the limit, with the explicit value `|x_0| exp(∑ log |1 + q/(3x_i)|) > 0`.

## Hypotheses and deviations from the manuscript wording

* "Nonrepeating orbit" is `¬ ScalarEventuallyPeriodic q x` (no two indices carry the same
  state).
* The manuscript takes `q` positive and odd.  Here `q % 2 = 1` (any odd integer, of
  either sign) suffices; positivity of `q` is not used.
* The normalized quantity is written `|x_n| * 2^n / 3^{s_n}`; `scalar_normalized_limit_div`
  restates it literally as `|x_n| / (3^{s_n} / 2^n)`.
* Nothing is assumed about summability: it is derived from `reciprocal_bound` on the tail
  of the orbit beyond the last index with `|x_i| ≤ |q|` (which exists by `scalar_escape`).
-/

namespace ColoredCarry
open Finset

/-! ## U1: nonrepeating orbits avoid zero and escape -/

/-- A scalar orbit that is not eventually periodic has pairwise distinct states. -/
theorem scalar_injective_of_nonperiodic {q x : ℤ} (h : ¬ ScalarEventuallyPeriodic q x) :
    Function.Injective (scalarOrbit q x) := by
  intro i j he
  rcases lt_trichotomy i j with hl | hl | hl
  · exact False.elim (h ⟨i, j, hl, he⟩)
  · exact hl
  · exact False.elim (h ⟨j, i, hl, he.symm⟩)

/-- "No input is zero" (proof of `cor:uniform`, line 411): a scalar orbit that is not
eventually periodic never visits `0`, because `0` is a fixed point of `T_q`. -/
theorem scalar_ne_zero_of_nonperiodic {q x : ℤ} (h : ¬ ScalarEventuallyPeriodic q x)
    (n : ℕ) : scalarOrbit q x n ≠ 0 := by
  intro h0
  apply h
  refine ⟨n, n+1, Nat.lt_succ_self n, ?_⟩
  change scalarOrbit q x n = scalarStep q (scalarOrbit q x n)
  rw [h0]
  simp [scalarStep]

/-- "`|x_n| → ∞` by discreteness" (proof of `cor:uniform`, line 406), finiteness form:
on a scalar orbit that is not eventually periodic, only finitely many indices have
`|x_n| ≤ K`. -/
theorem scalar_finite_below {q x : ℤ} (h : ¬ ScalarEventuallyPeriodic q x) (K : ℕ) :
    {n : ℕ | (scalarOrbit q x n).natAbs ≤ K}.Finite := by
  obtain ⟨N, hN⟩ := scalar_escape h K
  apply (Set.finite_Iio N).subset
  intro n hn
  change (scalarOrbit q x n).natAbs ≤ K at hn
  change n < N
  by_contra hcon
  have := hN n (by omega)
  omega

/-- "`|x_n| → ∞` by discreteness" (proof of `cor:uniform`, line 406), filter form. -/
theorem scalar_abs_tendsto_atTop {q x : ℤ} (h : ¬ ScalarEventuallyPeriodic q x) :
    Filter.Tendsto (fun n => |(scalarOrbit q x n : ℝ)|) Filter.atTop Filter.atTop := by
  rw [Filter.tendsto_atTop_atTop]
  intro b
  obtain ⟨N, hN⟩ := scalar_escape h ⌈b⌉₊
  refine ⟨N, fun n hn => ?_⟩
  have h1 : (⌈b⌉₊ : ℝ) < ((scalarOrbit q x n).natAbs : ℝ) := by exact_mod_cast hN n hn
  rw [Nat.cast_natAbs, Int.cast_abs] at h1
  exact (Nat.le_ceil b).trans h1.le

/-! ## U2: the exact product formula for an odd denominator -/

private theorem scalarStep_even {q n : ℤ} (h : n % 2 = 0) : 2 * scalarStep q n = n := by
  simp [scalarStep, h]; omega

private theorem scalarStep_odd {q n : ℤ} (hq : q % 2 = 1) (h : n % 2 = 1) :
    2 * scalarStep q n = 3 * n + q := by
  have h' : ¬ n % 2 = 0 := by omega
  simp [scalarStep, h']; omega

private theorem visits_succ_even {q x : ℤ} {k : ℕ} (h : scalarOrbit q x k % 2 = 0) :
    visits q x (k+1) = visits q x k := by
  simp [visits, h]

private theorem visits_succ_odd {q x : ℤ} {k : ℕ} (h : scalarOrbit q x k % 2 = 1) :
    visits q x (k+1) = visits q x k + 1 := by
  have h' : ¬ scalarOrbit q x k % 2 = 0 := by omega
  simp [visits, h']

/-- **Exact product formula** for `T_q`, `q` odd, division-free integer form (the
identity behind the proof of `cor:uniform`, lines 406–411):
`2^n x_n ∏_{i<n, x_i odd} (3 x_i) = 3^{s_n} x_0 ∏_{i<n, x_i odd} (3 x_i + q)`.
Valid for every integer start. -/
theorem scalar_product_formula {q : ℤ} (hq : q % 2 = 1) (x : ℤ) (n : ℕ) :
    2^n * scalarOrbit q x n *
        ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1), (3 * scalarOrbit q x i) =
      3^visits q x n * x *
        ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
          (3 * scalarOrbit q x i + q) := by
  induction n with
  | zero => simp [scalarOrbit, visits]
  | succ n ih =>
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x n) with h | h
    · have hne : ¬ scalarOrbit q x n % 2 = 1 := by omega
      rw [range_add_one, filter_insert]
      simp only [hne, ↓reduceIte]
      rw [visits_succ_even h, pow_succ, ← ih]
      have hs := scalarStep_even (q := q) h
      rw [scalarOrbit]
      linear_combination
        (2^n * ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
          (3 * scalarOrbit q x i)) * hs
    · rw [range_add_one, filter_insert]
      simp only [h, ↓reduceIte]
      rw [prod_insert (by simp), prod_insert (by simp), visits_succ_odd h, pow_succ, pow_succ]
      have hs := scalarStep_odd hq h
      rw [scalarOrbit]
      linear_combination
        (2^n * (3 * scalarOrbit q x n) *
          ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
            (3 * scalarOrbit q x i)) * hs + 3 * (3 * scalarOrbit q x n + q) * ih

/-- **Exact product formula**, ratio form over `ℝ` (proof of `cor:uniform`):
`2^n x_n = 3^{s_n} x_0 ∏_{i<n, x_i odd} (1 + q/(3 x_i))`, i.e.
`x_n = x_0 M_n ∏ (1 + q/(3x_i))`.  No nonvanishing hypothesis is needed: the product runs
over odd inputs only, and an odd input is never zero. -/
theorem scalar_product_formula_real {q : ℤ} (hq : q % 2 = 1) (x : ℤ) (n : ℕ) :
    (2:ℝ)^n * scalarOrbit q x n = 3^visits q x n * x *
      ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
        (1 + (q:ℝ) / (3 * (scalarOrbit q x i : ℝ))) := by
  have h := scalar_product_formula hq x n
  have hR : ((2:ℝ)^n * scalarOrbit q x n) *
      ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
        (3 * (scalarOrbit q x i : ℝ)) =
      3^visits q x n * x * ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
        (3 * (scalarOrbit q x i : ℝ) + q) := by exact_mod_cast h
  have hne : ∀ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
      (scalarOrbit q x i : ℝ) ≠ 0 := by
    intro i hi
    have hodd := (mem_filter.mp hi).2
    have h0 : scalarOrbit q x i ≠ 0 := by omega
    exact_mod_cast h0
  have hA : ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
      (3 * (scalarOrbit q x i : ℝ)) ≠ 0 :=
    prod_ne_zero_iff.mpr (fun i hi => mul_ne_zero (by norm_num) (hne i hi))
  have hfac : ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
        (1 + (q:ℝ) / (3 * (scalarOrbit q x i : ℝ))) =
      (∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
        (3 * (scalarOrbit q x i : ℝ) + q)) /
      ∏ i ∈ (range n).filter (fun i => scalarOrbit q x i % 2 = 1),
        (3 * (scalarOrbit q x i : ℝ)) := by
    rw [← prod_div_distrib]
    apply prod_congr rfl
    intro i hi
    have := hne i hi
    field_simp
  rw [hfac, ← mul_div_assoc, eq_div_iff hA, hR]

/-! ## U3: convergence of `|x_n| / M_n` -/

/-- The multiplicative error of one step of `T_q` relative to the homogeneous factor:
`1` on an even input and `|1 + q/(3y)|` on an odd input `y`. -/
noncomputable def oddStepFactor (q y : ℤ) : ℝ :=
  if y % 2 = 0 then 1 else |1 + (q:ℝ) / (3 * (y:ℝ))|

/-- One step of the normalized height `|x_n| 2^n / 3^{s_n} = |x_n|/M_n` multiplies it by
the step factor (proof of `cor:uniform`, lines 407–409; even steps have factor one). -/
theorem normalized_height_step {q : ℤ} (hq : q % 2 = 1) (x : ℤ) (n : ℕ) :
    |(scalarOrbit q x (n+1) : ℝ)| * 2^(n+1) / 3^visits q x (n+1) =
      (|(scalarOrbit q x n : ℝ)| * 2^n / 3^visits q x n) *
        oddStepFactor q (scalarOrbit q x n) := by
  rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x n) with h | h
  · have hs := scalarStep_even (q := q) h
    have hR : (2:ℝ) * (scalarStep q (scalarOrbit q x n) : ℝ) = scalarOrbit q x n := by
      exact_mod_cast hs
    rw [visits_succ_even h]
    simp only [oddStepFactor, h, ↓reduceIte, mul_one]
    rw [scalarOrbit, ← hR, abs_mul, abs_two, pow_succ]
    ring
  · have hs := scalarStep_odd hq h
    have hne : ¬ scalarOrbit q x n % 2 = 0 := by omega
    have hR : (2:ℝ) * (scalarStep q (scalarOrbit q x n) : ℝ) = 3 * scalarOrbit q x n + q := by
      exact_mod_cast hs
    have hy0 : (scalarOrbit q x n : ℝ) ≠ 0 := by
      have : scalarOrbit q x n ≠ 0 := by omega
      exact_mod_cast this
    have hfac : (1 + (q:ℝ) / (3 * (scalarOrbit q x n : ℝ))) =
        (2 * (scalarStep q (scalarOrbit q x n) : ℝ)) / (3 * scalarOrbit q x n) := by
      rw [hR]; field_simp
    rw [visits_succ_odd h]
    simp only [oddStepFactor, hne, ↓reduceIte]
    rw [hfac, abs_div, abs_mul, abs_mul, abs_two, abs_of_pos (by norm_num : (0:ℝ) < 3),
      pow_succ, pow_succ]
    change |(scalarStep q (scalarOrbit q x n) : ℝ)| * (2^n * 2) / (3^visits q x n * 3) = _
    have habs : |(scalarOrbit q x n : ℝ)| ≠ 0 := abs_ne_zero.mpr hy0
    field_simp

/-- The step factor is positive whenever the output is nonzero: no factor
`1 + q/(3x_i)` vanishes because `x_{i+1} ≠ 0` (proof of `cor:uniform`, line 411). -/
theorem oddStepFactor_pos {q : ℤ} (hq : q % 2 = 1) {y : ℤ} (hy : scalarStep q y ≠ 0) :
    0 < oddStepFactor q y := by
  rcases Int.emod_two_eq_zero_or_one y with h | h
  · simp [oddStepFactor, h]
  · have hne : ¬ y % 2 = 0 := by omega
    have hs := scalarStep_odd hq h
    have hR : (2:ℝ) * (scalarStep q y : ℝ) = 3 * y + q := by exact_mod_cast hs
    have hy0 : (y:ℝ) ≠ 0 := by
      have : y ≠ 0 := by omega
      exact_mod_cast this
    have hs0 : (scalarStep q y : ℝ) ≠ 0 := by exact_mod_cast hy
    have hfac : (1 + (q:ℝ) / (3 * (y:ℝ))) = (2 * (scalarStep q y : ℝ)) / (3 * y) := by
      rw [hR]; field_simp
    simp only [oddStepFactor, hne, ↓reduceIte]
    rw [hfac]
    exact abs_pos.mpr (div_ne_zero (mul_ne_zero (by norm_num) hs0) (mul_ne_zero (by norm_num) hy0))

/-- `|log(1+u)| ≤ (3/2)|u|` for `|u| ≤ 1/3`. -/
private theorem abs_log_one_add_le {u : ℝ} (hu : |u| ≤ 1/3) :
    |Real.log (1 + u)| ≤ 3/2 * |u| := by
  have h1 := abs_le.mp hu
  have hpos : 0 < 1 + u := by linarith
  have habs := abs_nonneg u
  rw [abs_le]
  constructor
  · have h := Real.log_le_sub_one_of_pos (inv_pos.mpr hpos)
    rw [Real.log_inv] at h
    have h2 : (1 + u)⁻¹ ≤ 1 + 3/2 * |u| := by
      rw [inv_eq_one_div, div_le_iff₀ hpos]
      nlinarith [mul_nonneg habs (by linarith : (0:ℝ) ≤ 1 + u - 2/3), neg_abs_le u]
    linarith
  · have h := Real.log_le_sub_one_of_pos hpos
    have := le_abs_self u
    linarith

/-- "Beyond a finite prefix, the absolute logarithmic error at each odd step is
`|log(1 + q/(3x_i))| ≤ q/(2|x_i|)`, and even steps have zero error" (proof of
`cor:uniform`, lines 407–409).  The prefix condition is `|y| ≥ |q|`. -/
theorem abs_log_oddStepFactor_le {q : ℤ} (hq : q % 2 = 1) {y : ℤ}
    (hy : q.natAbs ≤ y.natAbs) :
    |Real.log (oddStepFactor q y)| ≤ (q.natAbs : ℝ) / (2 * (y.natAbs : ℝ)) := by
  have hq1 : 1 ≤ q.natAbs := by omega
  have hypos : (0:ℝ) < (y.natAbs : ℝ) := by exact_mod_cast (by omega : 0 < y.natAbs)
  rcases Int.emod_two_eq_zero_or_one y with h | h
  · simp only [oddStepFactor, h, ↓reduceIte, Real.log_one, abs_zero]
    positivity
  · have hne : ¬ y % 2 = 0 := by omega
    have hqy : (q.natAbs : ℝ) ≤ (y.natAbs : ℝ) := by exact_mod_cast hy
    have hu : |(q:ℝ) / (3 * (y:ℝ))| = (q.natAbs : ℝ) / (3 * (y.natAbs : ℝ)) := by
      rw [abs_div, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 3), Nat.cast_natAbs,
        Nat.cast_natAbs, Int.cast_abs, Int.cast_abs]
    have hu3 : |(q:ℝ) / (3 * (y:ℝ))| ≤ 1/3 := by
      rw [hu, div_le_iff₀ (by positivity)]
      linarith
    have hpos : 0 < 1 + (q:ℝ) / (3 * (y:ℝ)) := by
      have := (abs_le.mp hu3).1
      linarith
    simp only [oddStepFactor, hne, ↓reduceIte]
    rw [abs_of_pos hpos]
    calc |Real.log (1 + (q:ℝ) / (3 * (y:ℝ)))| ≤ 3/2 * |(q:ℝ) / (3 * (y:ℝ))| :=
          abs_log_one_add_le hu3
      _ = (q.natAbs : ℝ) / (2 * (y.natAbs : ℝ)) := by
        rw [hu]; field_simp

/-- "Equation (tail) bounds all partial sums of the absolute errors" (proof of
`cor:uniform`, line 410): on a scalar orbit that is not eventually periodic the
logarithmic step errors are absolutely summable. -/
theorem scalar_log_error_summable {q x : ℤ} (hq : q % 2 = 1)
    (h : ¬ ScalarEventuallyPeriodic q x) :
    Summable (fun n => |Real.log (oddStepFactor q (scalarOrbit q x n))|) := by
  obtain ⟨N0, hN0⟩ := scalar_escape h q.natAbs
  rw [← summable_nat_add_iff N0]
  apply summable_of_sum_range_le (c := 912 * (q.natAbs : ℝ)) (fun n => abs_nonneg _)
  intro n
  have hinj := scalar_injective_of_nonperiodic h
  obtain ⟨y0, hy0⟩ : ∃ y0 : ℤ, y0 = scalarOrbit q x N0 := ⟨_, rfl⟩
  have hshift : ∀ i, scalarOrbit q x (i + N0) = scalarOrbit q y0 i := fun i => by
    rw [hy0, scalarOrbit_add, Nat.add_comm]
  have hinj' : Set.InjOn (scalarOrbit q y0) ↑(range n) := by
    intro i _ j _ he
    rw [← hshift, ← hshift] at he
    have := hinj he
    omega
  have hbig : ∀ i, q.natAbs ≤ (scalarOrbit q y0 i).natAbs := fun i => by
    rw [← hshift]; exact (hN0 (i + N0) (by omega)).le
  have hrec := reciprocal_bound hq (le_refl q.natAbs) ((range n).image (scalarOrbit q y0))
    (segment_shift hinj') (by
      intro y hy
      obtain ⟨i, _, rfl⟩ := mem_image.mp hy
      exact hbig i)
  rw [sum_image hinj'] at hrec
  have hrecR : ∑ i ∈ range n, (1:ℝ) / ((scalarOrbit q y0 i).natAbs : ℝ) ≤ 1824 := by
    have h' := (Rat.cast_le (K := ℝ)).mpr hrec
    push_cast at h'
    exact h'
  calc ∑ i ∈ range n, |Real.log (oddStepFactor q (scalarOrbit q x (i + N0)))|
      ≤ ∑ i ∈ range n, (q.natAbs : ℝ) / 2 * ((1:ℝ) / ((scalarOrbit q y0 i).natAbs : ℝ)) := by
        apply sum_le_sum
        intro i _
        rw [hshift]
        calc _ ≤ _ := abs_log_oddStepFactor_le hq (hbig i)
          _ = _ := by ring
    _ = (q.natAbs : ℝ) / 2 * ∑ i ∈ range n, (1:ℝ) / ((scalarOrbit q y0 i).natAbs : ℝ) := by
      rw [mul_sum]
    _ ≤ (q.natAbs : ℝ) / 2 * 1824 := mul_le_mul_of_nonneg_left hrecR (by positivity)
    _ = 912 * (q.natAbs : ℝ) := by ring

/-- **Limit sentence of `cor:uniform`** (lines 392–393) with the explicit limit: for
every odd `q` and every orbit of `T_q` that is not eventually periodic,
`|x_n| / M_n = |x_n| 2^n / 3^{s_n}` converges to
`|x_0| exp(∑_i log (oddStepFactor q x_i))`, the infinite product of the step factors. -/
theorem scalar_normalized_tendsto {q x : ℤ} (hq : q % 2 = 1)
    (h : ¬ ScalarEventuallyPeriodic q x) :
    Filter.Tendsto (fun n => |(scalarOrbit q x n : ℝ)| * 2^n / 3^(visits q x n))
      Filter.atTop
      (nhds (|(x:ℝ)| * Real.exp (∑' i, Real.log (oddStepFactor q (scalarOrbit q x i))))) := by
  have hne := scalar_ne_zero_of_nonperiodic h
  have hsum : Summable (fun n => Real.log (oddStepFactor q (scalarOrbit q x n))) :=
    (scalar_log_error_summable hq h).of_abs
  have hpos : ∀ n, 0 < oddStepFactor q (scalarOrbit q x n) := fun n =>
    oddStepFactor_pos hq (hne (n+1))
  have hformula : ∀ n, |(scalarOrbit q x n : ℝ)| * 2^n / 3^(visits q x n) =
      |(x:ℝ)| * Real.exp (∑ i ∈ range n, Real.log (oddStepFactor q (scalarOrbit q x i))) := by
    intro n
    induction n with
    | zero => simp [scalarOrbit, visits]
    | succ n ih =>
      rw [normalized_height_step hq, ih, sum_range_succ, Real.exp_add, Real.exp_log (hpos n)]
      ring
  have ht := hsum.hasSum.tendsto_sum_nat
  have he := (Real.continuous_exp.tendsto _).comp ht
  have hc := he.const_mul |(x:ℝ)|
  exact hc.congr (fun n => (hformula n).symm)

/-- **Limit sentence of `cor:uniform`** (lines 392–393): for every odd `q` and every
orbit of `T_q` that is not eventually periodic, `|x_n| / M_n = |x_n| 2^n / 3^{s_n}`
converges to a finite strictly positive limit. -/
theorem scalar_normalized_limit {q x : ℤ} (hq : q % 2 = 1)
    (h : ¬ ScalarEventuallyPeriodic q x) :
    ∃ L : ℝ, 0 < L ∧ Filter.Tendsto
      (fun n => |(scalarOrbit q x n : ℝ)| * 2^n / 3^(visits q x n))
      Filter.atTop (nhds L) := by
  refine ⟨_, ?_, scalar_normalized_tendsto hq h⟩
  have hx0 : x ≠ 0 := scalar_ne_zero_of_nonperiodic h 0
  have hx0' : (x:ℝ) ≠ 0 := by exact_mod_cast hx0
  have := abs_pos.mpr hx0'
  positivity

/-- The limit sentence of `cor:uniform` written literally as `|x_n| / M_n` with
`M_n = 3^{s_n} / 2^n`. -/
theorem scalar_normalized_limit_div {q x : ℤ} (hq : q % 2 = 1)
    (h : ¬ ScalarEventuallyPeriodic q x) :
    ∃ L : ℝ, 0 < L ∧ Filter.Tendsto
      (fun n => |(scalarOrbit q x n : ℝ)| / ((3:ℝ)^(visits q x n) / 2^n))
      Filter.atTop (nhds L) := by
  obtain ⟨L, hL, ht⟩ := scalar_normalized_limit hq h
  exact ⟨L, hL, ht.congr (fun n => by rw [div_div_eq_mul_div])⟩

#print axioms scalar_product_formula
#print axioms scalar_product_formula_real
#print axioms scalar_log_error_summable
#print axioms scalar_ne_zero_of_nonperiodic
#print axioms scalar_finite_below
#print axioms scalar_abs_tendsto_atTop
#print axioms scalar_normalized_tendsto
#print axioms scalar_normalized_limit
#print axioms scalar_normalized_limit_div

end ColoredCarry
