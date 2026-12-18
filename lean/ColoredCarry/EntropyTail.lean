import ColoredCarry.EntropyCount
import ColoredCarry.PairedMass
import ColoredCarry.PeriodicTail
import Mathlib.Analysis.SpecialFunctions.Stirling
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

/-!
# The visit count at the entropy exponent: `eq:entropycount`

Manuscript `paper/colored_carry_geometry.tex`, paragraph "A sharper exponent for
the visit count" (lines 588–607).  With `ρ = log₃ 2` and
`α = -ρ log₂ ρ - (1-ρ) log₂ (1-ρ)`, the manuscript states

`N_j = O(q 2^(α j) / √(j+1))` with an absolute constant,

for a distinct segment, a nonrepeating orbit, or the union of all periodic points
at fixed `q`.  `EntropyCount.lean` has the recurrence
`N_j ≤ N_{j-1} + j + 2q ∑_{s > ⌊ρ(j-2)⌋} C(j, s)`.  This file adds the estimate of
the binomial tail and the summation.

* `factorial_le`: `n! ≤ e √n (n/e)^n` for `n ≥ 1` (from Mathlib's Stirling
  sequence); `choose_mul_le`: the binomial form;
* `choose_pmf_le`: `C(k+m, k) p^k (1-p)^m ≤ (e/(2π)) √((k+m)/(k m))` for
  `0 < p < 1`, `k, m ≥ 1`;
* `sum_Icc_choose_le`: a binomial tail whose consecutive ratios are at most `3/4`
  is at most four times its first term;
* `tail_le`: `∑_{s > ⌊ρ(j-2)⌋} C(j, s) ≤ A 2^(α j)/√j` for every `j ≥ 1`, with the
  explicit constant `tailConst`;
* `entropycount_segment`, `entropycount_orbit`, `entropycount_invariant`:
  `N_j ≤ C Q 2^(α j)/√(j+1)` for every `j`, every odd `q` and every `Q ≥ |q|`, with
  the explicit absolute constant `entropyConst`, for a distinct segment, for
  every horizon of a nonrepeating orbit, and for a finite set mapped injectively
  into itself;
* `entropycount_orbit_set`: for a nonrepeating orbit the set of all times with
  `|x_i| < Q 2^j` is finite and has at most `C Q 2^(α j)/√(j+1)` elements;
* `entropycount_periodic`: the set of all periodic points of `T_q` of magnitude
  below `Q 2^j` is finite and has at most `C Q 2^(α j)/√(j+1)` elements.

The manuscript has `Q = q > 0`.  The constant `entropyConst` is explicit but far
from optimal, and its numerical value is not evaluated here; nor is the
manuscript's numerical value `α ≃ 0.949956`.
-/

namespace ColoredCarry
namespace EntropyTail

open Finset Real EntropyCount

/-! ## Stirling bounds -/

/-- `n! ≤ e √n (n/e)^n` for `n ≥ 1`: the Stirling sequence is at most its first
term `e/√2`. -/
theorem factorial_le (n : ℕ) (hn : 1 ≤ n) :
    (n.factorial : ℝ) ≤ exp 1 * √n * (n / exp 1) ^ n := by
  have h := Stirling.stirlingSeq'_antitone (Nat.zero_le (n - 1))
  simp only [Function.comp_apply, Nat.succ_eq_add_one] at h
  rw [Nat.sub_add_cancel hn, zero_add, Stirling.stirlingSeq_one] at h
  unfold Stirling.stirlingSeq at h
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hpos : (0 : ℝ) < √(2 * n) * (n / exp 1) ^ n := by positivity
  rw [div_le_iff₀ hpos] at h
  have hs : √(2 * (n : ℝ)) = √2 * √n := Real.sqrt_mul (by norm_num) _
  have h2 : (0 : ℝ) < √2 := Real.sqrt_pos.mpr (by norm_num)
  calc (n.factorial : ℝ) ≤ exp 1 / √2 * (√(2 * n) * (n / exp 1) ^ n) := h
    _ = exp 1 * √n * (n / exp 1) ^ n := by
        rw [hs]
        field_simp

/-- Stirling's bounds for a binomial coefficient:
`C(k+m, k) k^k m^m ≤ (e/(2π)) √((k+m)/(k m)) (k+m)^(k+m)`. -/
theorem choose_mul_le (k m : ℕ) (hk : 1 ≤ k) (hm : 1 ≤ m) :
    ((k + m).choose k : ℝ) * ((k : ℝ) ^ k * (m : ℝ) ^ m) ≤
      exp 1 / (2 * π) * √(((k + m : ℕ) : ℝ) / ((k : ℝ) * m)) *
        ((k + m : ℕ) : ℝ) ^ (k + m) := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  have hE : (0 : ℝ) < exp 1 := exp_pos 1
  have hfac0 : (k + m).choose k * k.factorial * m.factorial = (k + m).factorial := by
    rw [Nat.choose_symm_add]
    exact Nat.add_choose_mul_factorial_mul_factorial k m
  have hfac : ((k + m).choose k : ℝ) * k.factorial * m.factorial = (k + m).factorial := by
    exact_mod_cast hfac0
  have hn := factorial_le (k + m) (by omega)
  have hk' := Stirling.le_factorial_stirling k
  have hm' := Stirling.le_factorial_stirling m
  have hC : (0 : ℝ) ≤ ((k + m).choose k : ℝ) := by positivity
  set C : ℝ := ((k + m).choose k : ℝ) with hCdef
  set n : ℝ := ((k + m : ℕ) : ℝ) with hndef
  have h1 : C * (√(2 * π * k) * (k / exp 1) ^ k) * (√(2 * π * m) * (m / exp 1) ^ m) ≤
      exp 1 * √n * (n / exp 1) ^ (k + m) := by
    calc C * (√(2 * π * k) * (k / exp 1) ^ k) * (√(2 * π * m) * (m / exp 1) ^ m)
        ≤ C * k.factorial * m.factorial :=
          mul_le_mul (mul_le_mul_of_nonneg_left hk' hC) hm' (by positivity) (by positivity)
      _ = (k + m).factorial := hfac
      _ ≤ exp 1 * √n * (n / exp 1) ^ (k + m) := hn
  have hsk : √(2 * π * k) = √(2 * π) * √k := Real.sqrt_mul (by positivity) _
  have hsm : √(2 * π * m) = √(2 * π) * √m := Real.sqrt_mul (by positivity) _
  have h2pi : √(2 * π) * √(2 * π) = 2 * π := Real.mul_self_sqrt (by positivity)
  have hEk : (0 : ℝ) < exp 1 ^ k := pow_pos hE k
  have hEm : (0 : ℝ) < exp 1 ^ m := pow_pos hE m
  have e1 : C * (√(2 * π * k) * (k / exp 1) ^ k) * (√(2 * π * m) * (m / exp 1) ^ m) =
      C * ((k : ℝ) ^ k * (m : ℝ) ^ m) * (2 * π * (√k * √m)) / (exp 1 ^ k * exp 1 ^ m) := by
    rw [hsk, hsm, div_pow, div_pow]
    field_simp
    nlinarith [h2pi]
  have e2 : exp 1 * √n * (n / exp 1) ^ (k + m) =
      exp 1 * √n * n ^ (k + m) / (exp 1 ^ k * exp 1 ^ m) := by
    simp only [div_pow, pow_add]
    field_simp
  rw [e1, e2] at h1
  have h3 : C * ((k : ℝ) ^ k * (m : ℝ) ^ m) * (2 * π * (√k * √m)) ≤ exp 1 * √n * n ^ (k + m) :=
    (div_le_div_iff_of_pos_right (mul_pos hEk hEm)).mp h1
  have hsq : √(n / ((k : ℝ) * m)) = √n / (√k * √m) := by
    rw [Real.sqrt_div' _ (by positivity), Real.sqrt_mul hk0.le]
  have hkm : (0 : ℝ) < √k * √m := mul_pos (Real.sqrt_pos.mpr hk0) (Real.sqrt_pos.mpr hm0)
  have e3 : exp 1 / (2 * π) * √(n / ((k : ℝ) * m)) * n ^ (k + m) =
      exp 1 * √n * n ^ (k + m) / (2 * π * (√k * √m)) := by
    rw [hsq]
    field_simp
  rw [e3, le_div_iff₀ (by positivity)]
  exact h3

/-- If `k a + m b = k + m` with `a, b > 0` then `a^k b^m ≤ 1` (weighted
arithmetic–geometric mean inequality, via `log x ≤ x - 1`). -/
theorem pow_mul_pow_le_one {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (k m : ℕ)
    (h : (k : ℝ) * a + m * b = k + m) : a ^ k * b ^ m ≤ 1 := by
  have hpos : 0 < a ^ k * b ^ m := by positivity
  have hlog : Real.log (a ^ k * b ^ m) ≤ 0 := by
    rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow]
    have h1 := Real.log_le_sub_one_of_pos ha
    have h2 := Real.log_le_sub_one_of_pos hb
    have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    nlinarith [mul_le_mul_of_nonneg_left h1 hk, mul_le_mul_of_nonneg_left h2 hm]
  by_contra hcon
  have : 0 < Real.log (a ^ k * b ^ m) := Real.log_pos (not_le.mp hcon)
  linarith

/-- Gibbs' inequality in product form: `p^k (1-p)^m (k+m)^(k+m) ≤ k^k m^m`. -/
theorem gibbs_pow (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (k m : ℕ) (hk : 1 ≤ k) (hm : 1 ≤ m) :
    p ^ k * (1 - p) ^ m * ((k + m : ℕ) : ℝ) ^ (k + m) ≤ (k : ℝ) ^ k * (m : ℝ) ^ m := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  have hn : ((k + m : ℕ) : ℝ) = (k : ℝ) + m := by push_cast; ring
  have ha : 0 < p * ((k : ℝ) + m) / k := by positivity
  have hb : 0 < (1 - p) * ((k : ℝ) + m) / m := by
    have : 0 < 1 - p := by linarith
    positivity
  have hsum : (k : ℝ) * (p * ((k : ℝ) + m) / k) + m * ((1 - p) * ((k : ℝ) + m) / m) =
      k + m := by
    field_simp
    ring
  have h := pow_mul_pow_le_one ha hb k m hsum
  have e : p ^ k * (1 - p) ^ m * ((k : ℝ) + m) ^ (k + m) =
      (p * ((k : ℝ) + m) / k) ^ k * ((1 - p) * ((k : ℝ) + m) / m) ^ m *
        ((k : ℝ) ^ k * (m : ℝ) ^ m) := by
    rw [div_pow, div_pow, mul_pow, mul_pow, pow_add]
    field_simp
  rw [hn, e]
  have hkm : (0 : ℝ) < (k : ℝ) ^ k * (m : ℝ) ^ m := by positivity
  calc (p * ((k : ℝ) + m) / k) ^ k * ((1 - p) * ((k : ℝ) + m) / m) ^ m *
        ((k : ℝ) ^ k * (m : ℝ) ^ m) ≤ 1 * ((k : ℝ) ^ k * (m : ℝ) ^ m) :=
        mul_le_mul_of_nonneg_right h hkm.le
    _ = (k : ℝ) ^ k * (m : ℝ) ^ m := one_mul _

/-- **Local bound for a binomial probability**: for `0 < p < 1` and `k, m ≥ 1`,
`C(k+m, k) p^k (1-p)^m ≤ (e/(2π)) √((k+m)/(k m))`. -/
theorem choose_pmf_le (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (k m : ℕ) (hk : 1 ≤ k) (hm : 1 ≤ m) :
    ((k + m).choose k : ℝ) * (p ^ k * (1 - p) ^ m) ≤
      exp 1 / (2 * π) * √(((k + m : ℕ) : ℝ) / ((k : ℝ) * m)) := by
  have h1 := choose_mul_le k m hk hm
  have h2 := gibbs_pow p hp0 hp1 k m hk hm
  have hC : (0 : ℝ) ≤ ((k + m).choose k : ℝ) := by positivity
  have hnn : (0 : ℝ) < ((k + m : ℕ) : ℝ) ^ (k + m) := by
    have : (0 : ℝ) < ((k + m : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < k + m)
    positivity
  have h3 : ((k + m).choose k : ℝ) * (p ^ k * (1 - p) ^ m) * ((k + m : ℕ) : ℝ) ^ (k + m) ≤
      exp 1 / (2 * π) * √(((k + m : ℕ) : ℝ) / ((k : ℝ) * m)) * ((k + m : ℕ) : ℝ) ^ (k + m) := by
    calc ((k + m).choose k : ℝ) * (p ^ k * (1 - p) ^ m) * ((k + m : ℕ) : ℝ) ^ (k + m)
        = ((k + m).choose k : ℝ) * (p ^ k * (1 - p) ^ m * ((k + m : ℕ) : ℝ) ^ (k + m)) := by ring
      _ ≤ ((k + m).choose k : ℝ) * ((k : ℝ) ^ k * (m : ℝ) ^ m) :=
          mul_le_mul_of_nonneg_left h2 hC
      _ ≤ _ := h1
  exact le_of_mul_le_mul_right h3 hnn

/-! ## A binomial tail with ratios at most `3/4` -/

/-- If `4 (j - s) ≤ 3 (s + 1)` then `∑_{v=s}^{j} C(j, v) ≤ 4 C(j, s)`: consecutive
terms decrease by a factor at most `3/4`. -/
theorem sum_Icc_choose_le (j : ℕ) : ∀ d s : ℕ, s + d = j → 4 * d ≤ 3 * (s + 1) →
    ∑ v ∈ Icc s j, j.choose v ≤ 4 * j.choose s := by
  intro d
  induction d with
  | zero =>
    intro s hs _
    have : s = j := by omega
    subst this
    simp
  | succ d ih =>
    intro s hs h
    have hsj : s ≤ j := by omega
    rw [← Finset.insert_Icc_add_one_left_eq_Icc hsj, Finset.sum_insert (by simp)]
    have h1 := ih (s + 1) (by omega) (by omega)
    have h2 : j.choose (s + 1) * (s + 1) = j.choose s * (j - s) := Nat.choose_succ_right_eq j s
    have h3 : j - s = d + 1 := by omega
    rw [h3] at h2
    have h4 : 4 * j.choose (s + 1) ≤ 3 * j.choose s := by
      have h5 : 4 * j.choose (s + 1) * (s + 1) ≤ 3 * j.choose s * (s + 1) := by
        calc 4 * j.choose (s + 1) * (s + 1) = 4 * (j.choose (s + 1) * (s + 1)) := by ring
          _ = 4 * (j.choose s * (d + 1)) := by rw [h2]
          _ = j.choose s * (4 * (d + 1)) := by ring
          _ ≤ j.choose s * (3 * (s + 1)) := Nat.mul_le_mul_left _ h
          _ = 3 * j.choose s * (s + 1) := by ring
      exact Nat.le_of_mul_le_mul_right h5 (by omega)
    omega

/-! ## The threshold `⌊ρ (j - 2)⌋` -/

theorem lt_pow_threshold_succ (j : ℕ) : 2 ^ (j - 2) < 3 ^ (threshold j + 1) :=
  Nat.lt_pow_succ_log_self (by norm_num) _

/-- `3 ⌊ρ (j-2)⌋ ≤ 2 (j - 2)`, from `8 < 9`. -/
theorem three_mul_threshold_le (j : ℕ) : 3 * threshold j ≤ 2 * (j - 2) := by
  have h : 2 ^ (3 * threshold j) ≤ 2 ^ (2 * (j - 2)) := by
    calc 2 ^ (3 * threshold j) = 8 ^ threshold j := by rw [pow_mul]; norm_num
      _ ≤ 9 ^ threshold j := Nat.pow_le_pow_left (by norm_num) _
      _ = (3 ^ threshold j) ^ 2 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
      _ ≤ (2 ^ (j - 2)) ^ 2 := Nat.pow_le_pow_left (threshold_spec j) 2
      _ = 2 ^ (2 * (j - 2)) := by rw [← pow_mul, mul_comm]
  exact (Nat.pow_le_pow_iff_right (by norm_num)).mp h

/-- For `j ≥ 12` the first index of the tail, `s₀ = ⌊ρ (j-2)⌋ + 1`, satisfies
`4 j ≤ 7 s₀ + 3`, from `2^70 ≥ 3^44`. -/
theorem four_mul_le_threshold (j : ℕ) (hj : 12 ≤ j) : 4 * j ≤ 7 * (threshold j + 1) + 3 := by
  by_contra hcon
  have h1 := lt_pow_threshold_succ j
  have h2 : (2 ^ (j - 2)) ^ 7 < (3 ^ (threshold j + 1)) ^ 7 :=
    Nat.pow_lt_pow_left h1 (by norm_num)
  rw [← pow_mul, ← pow_mul] at h2
  have h3 : 3 ^ ((threshold j + 1) * 7) ≤ 3 ^ (4 * (j - 1)) :=
    Nat.pow_le_pow_right (by norm_num) (by omega)
  have h4 : 3 ^ (4 * (j - 1)) ≤ 2 ^ ((j - 2) * 7) := by
    obtain ⟨e, rfl⟩ : ∃ e, j = e + 12 := ⟨j - 12, by omega⟩
    have e1 : 4 * (e + 12 - 1) = 44 + 4 * e := by omega
    have e2 : (e + 12 - 2) * 7 = 70 + 7 * e := by omega
    rw [e1, e2, pow_add, pow_add, pow_mul, pow_mul]
    exact Nat.mul_le_mul (by norm_num) (Nat.pow_le_pow_left (by norm_num) e)
  omega

/-! ## The constants `ρ`, `α` -/

/-- `ρ = log₃ 2`. -/
noncomputable def rho : ℝ := Real.logb 3 2

/-- `α = H₂(ρ) = -ρ log₂ ρ - (1-ρ) log₂ (1-ρ)` (manuscript line 589). -/
noncomputable def alpha : ℝ := PairedMass.pairAlpha rho

theorem rho_gt_half : 1 / 2 < rho := by
  unfold rho Real.logb
  have h3 : 0 < Real.log 3 := Real.log_pos (by norm_num)
  rw [lt_div_iff₀ h3]
  have h : Real.log 3 < Real.log 4 := Real.log_lt_log (by norm_num) (by norm_num)
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]
    norm_num
  linarith

theorem rho_le_three_quarters : rho ≤ 3 / 4 := by
  unfold rho Real.logb
  have h3 : 0 < Real.log 3 := Real.log_pos (by norm_num)
  rw [div_le_iff₀ h3]
  have h : Real.log 16 ≤ Real.log 27 := Real.log_le_log (by norm_num) (by norm_num)
  have h16 : Real.log 16 = 4 * Real.log 2 := by
    rw [show (16 : ℝ) = 2 ^ 4 by norm_num, Real.log_pow]
    norm_num
  have h27 : Real.log 27 = 3 * Real.log 3 := by
    rw [show (27 : ℝ) = 3 ^ 3 by norm_num, Real.log_pow]
    norm_num
  linarith

theorem rho_pos : 0 < rho := by linarith [rho_gt_half]

theorem rho_lt_one : rho < 1 := by linarith [rho_le_three_quarters]

theorem alpha_mul_log_two : alpha * Real.log 2 = Real.binEntropy rho := by
  unfold alpha
  rw [PairedMass.pairAlpha_eq_binEntropy]
  have : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  field_simp

theorem binEntropy_rho :
    Real.binEntropy rho = -(rho * Real.log rho) - (1 - rho) * Real.log (1 - rho) := by
  unfold Real.binEntropy
  rw [Real.log_inv, Real.log_inv]
  ring

/-- `α > 1/2`: the entropy decreases on `[1/2, 1]`, `ρ ≤ 3/4` and
`H(3/4) = 2 log 2 - (3/4) log 3 > (1/2) log 2`. -/
theorem alpha_gt_half : 1 / 2 < alpha := by
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hanti := Real.binEntropy_strictAntiOn.antitoneOn
  have hmem1 : rho ∈ Set.Icc (2⁻¹ : ℝ) 1 :=
    ⟨by have := rho_gt_half; norm_num at this ⊢; linarith, rho_lt_one.le⟩
  have hmem2 : (3 / 4 : ℝ) ∈ Set.Icc (2⁻¹ : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  have h1 : Real.binEntropy (3 / 4) ≤ Real.binEntropy rho := hanti hmem1 hmem2 rho_le_three_quarters
  have h2 : Real.binEntropy (3 / 4) = 2 * Real.log 2 - 3 / 4 * Real.log 3 := by
    unfold Real.binEntropy
    rw [Real.log_inv, Real.log_inv, show (1 : ℝ) - 3 / 4 = 1 / 4 by norm_num,
      Real.log_div (by norm_num) (by norm_num), Real.log_div (by norm_num) (by norm_num),
      Real.log_one, show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]
    push_cast
    ring
  have h3 : Real.log 3 < 2 * Real.log 2 := by
    have h : Real.log 3 < Real.log 4 := Real.log_lt_log (by norm_num) (by norm_num)
    have h4 : Real.log 4 = 2 * Real.log 2 := by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]
      norm_num
    linarith
  have h4 : 1 / 2 * Real.log 2 < alpha * Real.log 2 := by
    rw [alpha_mul_log_two]
    linarith
  exact lt_of_mul_lt_mul_right h4 hlog2.le

theorem alpha_pos : 0 < alpha := by linarith [alpha_gt_half]

/-- `2^(α n) = exp (n H(ρ))`. -/
theorem two_rpow_alpha (n : ℝ) : (2 : ℝ) ^ (alpha * n) = Real.exp (n * Real.binEntropy rho) := by
  rw [Real.rpow_def_of_pos (by norm_num), ← alpha_mul_log_two]
  congr 1
  ring

/-- The constant `κ = 2ρ (log ρ - log (1-ρ))`: `e^κ = (ρ/(1-ρ))^(2ρ)`. -/
noncomputable def kappa : ℝ := 2 * rho * (Real.log rho - Real.log (1 - rho))

/-- If `k ≥ ρ (k + m) - 2ρ` then `1 ≤ ρ^k (1-ρ)^m e^κ 2^(α (k+m))`. -/
theorem one_le_weight (k m : ℕ) (h : rho * ((k : ℝ) + m) - 2 * rho ≤ k) :
    1 ≤ rho ^ k * (1 - rho) ^ m * (Real.exp kappa * (2 : ℝ) ^ (alpha * ((k : ℝ) + m))) := by
  have hr0 := rho_pos
  have hr1 : 0 < 1 - rho := by linarith [rho_lt_one]
  have hlog : Real.log (1 - rho) < Real.log rho :=
    Real.log_lt_log hr1 (by linarith [rho_gt_half])
  have e1 : rho ^ k = Real.exp (k * Real.log rho) := by
    rw [← Real.log_pow, Real.exp_log (pow_pos hr0 k)]
  have e2 : (1 - rho) ^ m = Real.exp (m * Real.log (1 - rho)) := by
    rw [← Real.log_pow, Real.exp_log (pow_pos hr1 m)]
  rw [e1, e2, two_rpow_alpha, ← Real.exp_add, ← Real.exp_add, ← Real.exp_add, binEntropy_rho]
  apply Real.one_le_exp
  unfold kappa
  have hd : 0 < Real.log rho - Real.log (1 - rho) := by linarith
  have key : 0 ≤ ((k : ℝ) - (rho * ((k : ℝ) + m) - 2 * rho)) *
      (Real.log rho - Real.log (1 - rho)) := mul_nonneg (by linarith) hd.le
  nlinarith [key]

/-! ## The tail estimate -/

/-- The absolute constant of the tail estimate. -/
noncomputable def tailConst : ℝ :=
  4 * (Real.exp 1 / (2 * π)) * √6 * Real.exp kappa + 2 ^ 12 * √12

theorem tailConst_pos : 0 < tailConst := by
  unfold tailConst
  positivity

/-- The tail for `j ≥ 12`: four times its first term, Stirling, and the weight
bound. -/
theorem tail_le_large (j : ℕ) (hj : 12 ≤ j) :
    (tail j (threshold j) : ℝ) ≤
      4 * (Real.exp 1 / (2 * π)) * √6 * Real.exp kappa * ((2 : ℝ) ^ (alpha * j) / √j) := by
  obtain ⟨k, hk⟩ : ∃ k, k = threshold j + 1 := ⟨_, rfl⟩
  have h7 : 4 * j ≤ 7 * k + 3 := hk ▸ four_mul_le_threshold j hj
  have h3 : 3 * k ≤ 2 * j - 1 := by
    have := three_mul_threshold_le j
    omega
  obtain ⟨m, hm⟩ : ∃ m, j = k + m := ⟨j - k, by omega⟩
  have hk1 : 1 ≤ k := by omega
  have hm1 : 1 ≤ m := by omega
  -- the tail is at most four times its first term
  have htail : tail j (threshold j) ≤ 4 * j.choose k := by
    unfold tail
    have hIoc : Ioc (threshold j) j = Icc k j := by
      ext v
      simp only [mem_Ioc, mem_Icc]
      omega
    rw [hIoc]
    exact sum_Icc_choose_le j m k (by omega) (by omega)
  -- the first index exceeds `ρ (j - 2)`
  have hkρ : rho * ((k : ℝ) + m) - 2 * rho ≤ k := by
    have h1 := lt_pow_threshold_succ j
    rw [← hk] at h1
    have h2 : ((2 : ℝ) ^ (j - 2)) < (3 : ℝ) ^ k := by exact_mod_cast h1
    have h3' := Real.log_lt_log (by positivity) h2
    rw [Real.log_pow, Real.log_pow] at h3'
    have hl3 : 0 < Real.log 3 := Real.log_pos (by norm_num)
    have hj2 : ((j - 2 : ℕ) : ℝ) = (k : ℝ) + m - 2 := by
      rw [Nat.cast_sub (by omega), hm]
      push_cast
      ring
    rw [hj2] at h3'
    have hρ : rho * Real.log 3 = Real.log 2 := by
      unfold rho Real.logb
      field_simp
    have : rho * ((k : ℝ) + m - 2) * Real.log 3 < k * Real.log 3 := by
      calc rho * ((k : ℝ) + m - 2) * Real.log 3 = ((k : ℝ) + m - 2) * (rho * Real.log 3) := by ring
        _ = ((k : ℝ) + m - 2) * Real.log 2 := by rw [hρ]
        _ < k * Real.log 3 := h3'
    have := lt_of_mul_lt_mul_right this hl3.le
    linarith
  have hw := one_le_weight k m hkρ
  have hpmf := choose_pmf_le rho rho_pos rho_lt_one k m hk1 hm1
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm1
  have hj0 : (0 : ℝ) < j := by exact_mod_cast (by omega : 0 < j)
  have hjkm : (j : ℝ) = (k : ℝ) + m := by rw [hm]; push_cast; ring
  -- the square-root factor
  have hsqrt : √(((k + m : ℕ) : ℝ) / ((k : ℝ) * m)) ≤ √6 / √j := by
    rw [← Real.sqrt_div' _ hj0.le]
    apply Real.sqrt_le_sqrt
    rw [← hm, div_le_div_iff₀ (by positivity) hj0]
    have h2k : (j : ℝ) ≤ 2 * k := by
      have : j ≤ 2 * k := by omega
      exact_mod_cast this
    have h3m : (j : ℝ) ≤ 3 * m := by
      have : j ≤ 3 * m := by omega
      exact_mod_cast this
    nlinarith [mul_le_mul h2k h3m hj0.le (by positivity : (0 : ℝ) ≤ 2 * k)]
  have hC : (0 : ℝ) ≤ ((k + m).choose k : ℝ) := by positivity
  have hW : 0 < rho ^ k * (1 - rho) ^ m := by
    have : 0 < 1 - rho := by linarith [rho_lt_one]
    have := rho_pos
    positivity
  have hX : 0 < Real.exp kappa * (2 : ℝ) ^ (alpha * ((k : ℝ) + m)) := by positivity
  -- `C ≤ C · W · X ≤ bound · X`
  have hchoose : ((k + m).choose k : ℝ) ≤
      Real.exp 1 / (2 * π) * (√6 / √j) * (Real.exp kappa * (2 : ℝ) ^ (alpha * ((k : ℝ) + m))) := by
    calc ((k + m).choose k : ℝ)
        ≤ ((k + m).choose k : ℝ) *
            (rho ^ k * (1 - rho) ^ m * (Real.exp kappa * (2 : ℝ) ^ (alpha * ((k : ℝ) + m)))) :=
          le_mul_of_one_le_right hC hw
      _ = ((k + m).choose k : ℝ) * (rho ^ k * (1 - rho) ^ m) *
            (Real.exp kappa * (2 : ℝ) ^ (alpha * ((k : ℝ) + m))) := by ring
      _ ≤ Real.exp 1 / (2 * π) * √(((k + m : ℕ) : ℝ) / ((k : ℝ) * m)) *
            (Real.exp kappa * (2 : ℝ) ^ (alpha * ((k : ℝ) + m))) :=
          mul_le_mul_of_nonneg_right hpmf hX.le
      _ ≤ Real.exp 1 / (2 * π) * (√6 / √j) *
            (Real.exp kappa * (2 : ℝ) ^ (alpha * ((k : ℝ) + m))) := by
          apply mul_le_mul_of_nonneg_right _ hX.le
          exact mul_le_mul_of_nonneg_left hsqrt (by positivity)
  have hcast : (tail j (threshold j) : ℝ) ≤ 4 * ((k + m).choose k : ℝ) := by
    have : tail j (threshold j) ≤ 4 * (k + m).choose k := by rw [← hm]; exact htail
    exact_mod_cast this
  rw [hjkm]
  calc (tail j (threshold j) : ℝ) ≤ 4 * ((k + m).choose k : ℝ) := hcast
    _ ≤ 4 * (Real.exp 1 / (2 * π) * (√6 / √j) *
          (Real.exp kappa * (2 : ℝ) ^ (alpha * ((k : ℝ) + m)))) :=
        mul_le_mul_of_nonneg_left hchoose (by norm_num)
    _ = 4 * (Real.exp 1 / (2 * π)) * √6 * Real.exp kappa *
          ((2 : ℝ) ^ (alpha * ((k : ℝ) + m)) / √((k : ℝ) + m)) := by
        rw [hjkm]
        ring

/-- The tail is at most `2^j`. -/
theorem tail_le_two_pow (j σ : ℕ) : tail j σ ≤ 2 ^ j := by
  unfold tail
  rw [← Nat.sum_range_choose j]
  apply Finset.sum_le_sum_of_subset
  intro v hv
  rw [mem_Ioc] at hv
  rw [mem_range]
  omega

/-- **The binomial tail** (manuscript lines 602–604): for every `j ≥ 1`,
`∑_{s > ⌊ρ (j-2)⌋} C(j, s) ≤ A 2^(α j)/√j` with `A = tailConst`. -/
theorem tail_le (j : ℕ) (hj : 1 ≤ j) :
    (tail j (threshold j) : ℝ) ≤ tailConst * ((2 : ℝ) ^ (alpha * j) / √j) := by
  have hj0 : (0 : ℝ) < j := by exact_mod_cast hj
  have hf : 0 ≤ (2 : ℝ) ^ (alpha * j) / √j := by positivity
  unfold tailConst
  rw [add_mul]
  rcases le_or_gt 12 j with h12 | h12
  · have h := tail_le_large j h12
    have : 0 ≤ 2 ^ 12 * √12 * ((2 : ℝ) ^ (alpha * j) / √j) := by positivity
    linarith
  · have h1 : (tail j (threshold j) : ℝ) ≤ 2 ^ 12 := by
      have h2 : tail j (threshold j) ≤ 2 ^ 12 :=
        (tail_le_two_pow j _).trans (Nat.pow_le_pow_right (by norm_num) (by omega))
      exact_mod_cast h2
    have h3 : (1 : ℝ) ≤ (2 : ℝ) ^ (alpha * j) :=
      Real.one_le_rpow (by norm_num) (mul_nonneg alpha_pos.le hj0.le)
    have h4 : √(j : ℝ) ≤ √12 := Real.sqrt_le_sqrt (by exact_mod_cast h12.le)
    have h5 : 0 < √(j : ℝ) := Real.sqrt_pos.mpr hj0
    have h6 : (1 : ℝ) ≤ √12 * ((2 : ℝ) ^ (alpha * j) / √j) := by
      rw [← mul_div_assoc, le_div_iff₀ h5]
      nlinarith [Real.sqrt_nonneg (12 : ℝ)]
    have h7 : 0 ≤ 4 * (Real.exp 1 / (2 * π)) * √6 * Real.exp kappa *
        ((2 : ℝ) ^ (alpha * j) / √j) := by positivity
    calc (tail j (threshold j) : ℝ) ≤ 2 ^ 12 := h1
      _ = 2 ^ 12 * 1 := by ring
      _ ≤ 2 ^ 12 * (√12 * ((2 : ℝ) ^ (alpha * j) / √j)) :=
          mul_le_mul_of_nonneg_left h6 (by norm_num)
      _ ≤ _ := by linarith


/-! ## Summation of the recurrence -/

/-- The majorant `f(i) = 2^(α i)/√i`. -/
noncomputable def f (i : ℕ) : ℝ := (2 : ℝ) ^ (alpha * i) / √i

theorem f_nonneg (i : ℕ) : 0 ≤ f i := by
  unfold f
  positivity

/-- The ratio `r = √2 · 2^(-α)` of successive majorants; `r < 1` because
`α > 1/2`. -/
noncomputable def ratio : ℝ := √2 * (2 : ℝ) ^ (-alpha)

theorem ratio_pos : 0 < ratio := by
  unfold ratio
  positivity

theorem ratio_lt_one : ratio < 1 := by
  unfold ratio
  rw [Real.sqrt_eq_rpow, ← Real.rpow_add (by norm_num)]
  exact Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (by linarith [alpha_gt_half])

/-- "The successive majorants grow geometrically": `f(i) ≤ r f(i+1)`. -/
theorem f_step (i : ℕ) (hi : 1 ≤ i) : f i ≤ ratio * f (i + 1) := by
  unfold f ratio
  have hi0 : (0 : ℝ) < i := by exact_mod_cast hi
  have e : (2 : ℝ) ^ (-alpha) * (2 : ℝ) ^ (alpha * ((i + 1 : ℕ) : ℝ)) = (2 : ℝ) ^ (alpha * i) := by
    rw [← Real.rpow_add (by norm_num)]
    congr 1
    push_cast
    ring
  have hs : √((i + 1 : ℕ) : ℝ) ≤ √2 * √i := by
    rw [← Real.sqrt_mul (by norm_num)]
    apply Real.sqrt_le_sqrt
    push_cast
    have : (1 : ℝ) ≤ i := by exact_mod_cast hi
    linarith
  have hsi : 0 < √(i : ℝ) := Real.sqrt_pos.mpr hi0
  have hsi1 : 0 < √((i + 1 : ℕ) : ℝ) := Real.sqrt_pos.mpr (by positivity)
  have hP : 0 < (2 : ℝ) ^ (alpha * i) := by positivity
  calc (2 : ℝ) ^ (alpha * i) / √i ≤ √2 * (2 : ℝ) ^ (alpha * i) / √((i + 1 : ℕ) : ℝ) := by
        rw [div_le_div_iff₀ hsi hsi1]
        nlinarith [mul_le_mul_of_nonneg_left hs hP.le]
    _ = √2 * (2 : ℝ) ^ (-alpha) *
          ((2 : ℝ) ^ (alpha * ((i + 1 : ℕ) : ℝ)) / √((i + 1 : ℕ) : ℝ)) := by
        rw [← e]
        ring

theorem sum_f_le (j : ℕ) (hj : 1 ≤ j) : ∑ i ∈ Ico 1 (j + 1), f i ≤ f j / (1 - ratio) := by
  have hr : 0 < 1 - ratio := by linarith [ratio_lt_one]
  induction j, hj using Nat.le_induction with
  | base =>
    rw [Finset.sum_Ico_succ_top (le_refl 1), Finset.Ico_self, Finset.sum_empty, zero_add,
      le_div_iff₀ hr]
    nlinarith [mul_nonneg (f_nonneg 1) ratio_pos.le]
  | succ j hj ih =>
    rw [Finset.sum_Ico_succ_top (by omega), le_div_iff₀ hr]
    have h1 := f_step j hj
    rw [le_div_iff₀ hr] at ih
    nlinarith [ih, h1]

/-- For `i ≥ 2` the tail contains the terms `C(i, i-1) + C(i, i) = i + 1`. -/
theorem le_tail (i : ℕ) (hi : 2 ≤ i) : i ≤ tail i (threshold i) := by
  have hσ : threshold i < i - 1 := by
    unfold threshold
    apply Nat.log_lt_of_lt_pow (by positivity)
    calc 2 ^ (i - 2) ≤ 3 ^ (i - 2) := Nat.pow_le_pow_left (by norm_num) _
      _ < 3 ^ (i - 1) := Nat.pow_lt_pow_right (by norm_num) (by omega)
  unfold tail
  have hsub : ({i - 1, i} : Finset ℕ) ⊆ Ioc (threshold i) i := by
    intro v hv
    simp only [mem_insert, mem_singleton] at hv
    rw [mem_Ioc]
    omega
  have hch : i.choose (i - 1) = i := by
    rw [Nat.choose_symm (by omega : 1 ≤ i), Nat.choose_one_right]
  calc i ≤ i.choose (i - 1) + i.choose i := by rw [hch]; omega
    _ = ∑ v ∈ ({i - 1, i} : Finset ℕ), i.choose v := by rw [Finset.sum_pair (by omega)]
    _ ≤ ∑ v ∈ Ioc (threshold i) i, i.choose v := Finset.sum_le_sum_of_subset hsub

/-- The absolute constant of `eq:entropycount`. -/
noncomputable def entropyConst : ℝ := 4 + 3 * tailConst * √2 / (1 - ratio)

theorem four_le_entropyConst : 4 ≤ entropyConst := by
  unfold entropyConst
  have hr : 0 < 1 - ratio := by linarith [ratio_lt_one]
  have := tailConst_pos
  have : 0 ≤ 3 * tailConst * √2 / (1 - ratio) := by positivity
  linarith

/-- From the summed recurrence to the closed bound. -/
theorem count_bound (N Q j : ℕ) (hQ : 1 ≤ Q) (hj : 1 ≤ j)
    (h : N ≤ 4 * Q + 3 * Q * ∑ i ∈ Ico 2 (j + 1), tail i (threshold i)) :
    (N : ℝ) ≤ entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1) := by
  have hr : 0 < 1 - ratio := by linarith [ratio_lt_one]
  have hQ0 : (0 : ℝ) < Q := by exact_mod_cast hQ
  have hj0 : (0 : ℝ) < j := by exact_mod_cast hj
  have hsum : ((∑ i ∈ Ico 2 (j + 1), tail i (threshold i) : ℕ) : ℝ) ≤
      tailConst * (f j / (1 - ratio)) := by
    push_cast
    calc ∑ i ∈ Ico 2 (j + 1), (tail i (threshold i) : ℝ)
        ≤ ∑ i ∈ Ico 2 (j + 1), tailConst * f i := by
          apply Finset.sum_le_sum
          intro i hi
          rw [mem_Ico] at hi
          exact tail_le i (by omega)
      _ = tailConst * ∑ i ∈ Ico 2 (j + 1), f i := by rw [Finset.mul_sum]
      _ ≤ tailConst * ∑ i ∈ Ico 1 (j + 1), f i := by
          apply mul_le_mul_of_nonneg_left _ tailConst_pos.le
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro i hi
            rw [mem_Ico] at hi ⊢
            omega
          · intro i _ _
            exact f_nonneg i
      _ ≤ tailConst * (f j / (1 - ratio)) :=
          mul_le_mul_of_nonneg_left (sum_f_le j hj) tailConst_pos.le
  obtain ⟨g, hg⟩ : ∃ g : ℝ, g = (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1) := ⟨_, rfl⟩
  have hsj1 : 0 < √((j : ℝ) + 1) := Real.sqrt_pos.mpr (by positivity)
  have hP : 0 < (2 : ℝ) ^ (alpha * j) := by positivity
  have hfg : f j ≤ √2 * g := by
    unfold f
    rw [hg, ← mul_div_assoc, div_le_div_iff₀ (Real.sqrt_pos.mpr hj0) hsj1]
    have hs : √((j : ℝ) + 1) ≤ √2 * √j := by
      rw [← Real.sqrt_mul (by norm_num)]
      apply Real.sqrt_le_sqrt
      have : (1 : ℝ) ≤ j := by exact_mod_cast hj
      linarith
    nlinarith [mul_le_mul_of_nonneg_left hs hP.le]
  have hg1 : 1 ≤ g := by
    rw [hg, le_div_iff₀ hsj1, one_mul, Real.sqrt_le_iff]
    refine ⟨hP.le, ?_⟩
    have h3 : j + 1 ≤ 2 ^ j := Nat.lt_two_pow_self
    have h4 : ((j : ℝ) + 1) ≤ (2 : ℝ) ^ j := by exact_mod_cast h3
    have h5 : (2 : ℝ) ^ (j : ℝ) = (2 : ℝ) ^ j := Real.rpow_natCast 2 j
    have h6 : (2 : ℝ) ^ (j : ℝ) ≤ (2 : ℝ) ^ (alpha * j + alpha * j) := by
      apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
      nlinarith [alpha_gt_half]
    rw [Real.rpow_add (by norm_num)] at h6
    rw [sq]
    linarith
  have hN : (N : ℝ) ≤ 4 * Q + 3 * Q * ((∑ i ∈ Ico 2 (j + 1), tail i (threshold i) : ℕ) : ℝ) := by
    exact_mod_cast h
  have h1 : (N : ℝ) ≤ 4 * Q + 3 * Q * (tailConst * (f j / (1 - ratio))) := by
    have := mul_le_mul_of_nonneg_left hsum (by positivity : (0 : ℝ) ≤ 3 * Q)
    linarith
  have h2 : f j / (1 - ratio) ≤ √2 * g / (1 - ratio) := div_le_div_of_nonneg_right hfg hr.le
  have h3 : 3 * Q * (tailConst * (f j / (1 - ratio))) ≤
      3 * Q * (tailConst * (√2 * g / (1 - ratio))) := by
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact mul_le_mul_of_nonneg_left h2 tailConst_pos.le
  have h4 : (4 : ℝ) * Q ≤ 4 * Q * g := by nlinarith
  have e : entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1) = entropyConst * Q * g := by
    rw [hg]
    ring
  rw [e]
  calc (N : ℝ) ≤ 4 * Q * g + 3 * Q * (tailConst * (√2 * g / (1 - ratio))) := by linarith
    _ = entropyConst * Q * g := by
        unfold entropyConst
        ring

/-- The summands of the segment recurrence: `i + 2Q·tail_i ≤ 3Q·tail_i`. -/
theorem sum_segment_le (Q j : ℕ) (hQ : 1 ≤ Q) :
    ∑ i ∈ Ico 2 (j + 1), (i + 2 * Q * tail i (threshold i)) ≤
      3 * Q * ∑ i ∈ Ico 2 (j + 1), tail i (threshold i) := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  rw [mem_Ico] at hi
  have h1 := le_tail i hi.1
  have h2 : tail i (threshold i) ≤ Q * tail i (threshold i) := Nat.le_mul_of_pos_left _ hQ
  have h3 : 3 * Q * tail i (threshold i) = Q * tail i (threshold i) + 2 * Q * tail i (threshold i) := by
    ring
  omega

theorem natAbs_pos_of_odd {q : ℤ} (hq : q % 2 = 1) : 1 ≤ q.natAbs := by
  have : q ≠ 0 := by
    intro h
    rw [h] at hq
    norm_num at hq
  exact Int.natAbs_pos.mpr this

/-- At `j = 0` the bound reads `N_0 ≤ C Q`. -/
theorem bound_zero (N Q : ℕ) (h : N ≤ 4 * Q) :
    (N : ℝ) ≤ entropyConst * Q * (2 : ℝ) ^ (alpha * ((0 : ℕ) : ℝ)) / √(((0 : ℕ) : ℝ) + 1) := by
  have hN : (N : ℝ) ≤ 4 * Q := by exact_mod_cast h
  have hQ : (0 : ℝ) ≤ Q := Nat.cast_nonneg Q
  simp only [Nat.cast_zero, mul_zero, Real.rpow_zero, zero_add, Real.sqrt_one, div_one, mul_one]
  nlinarith [four_le_entropyConst]

/-- **`eq:entropycount` for a segment of `n` distinct states** (manuscript lines
588–607): the number of indices `i < n` with `|x_i| < Q 2^j` is at most
`C Q 2^(α j)/√(j+1)`, with the absolute constant `C = entropyConst`, for every odd
`q` and every `Q ≥ |q|`. -/
theorem entropycount_segment {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (x : ℤ) (n : ℕ)
    (hinj : Set.InjOn (scalarOrbit q x) ↑(range n)) (j : ℕ) :
    (lowCount q x Q n j : ℝ) ≤ entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1) := by
  have hQ1 : 1 ≤ Q := (natAbs_pos_of_odd hq).trans hQ
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · apply bound_zero
    have h1 := segment_count hq hQ x n hinj 1 (le_refl 1)
    have hmono : lowCount q x Q n 0 ≤ lowCount q x Q n 1 := by
      unfold lowCount
      apply card_le_card
      intro i hi
      rw [mem_filter] at hi ⊢
      refine ⟨hi.1, hi.2.trans_le ?_⟩
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) (by norm_num))
    simp only [Nat.reduceAdd, Finset.Ico_self, Finset.sum_empty, add_zero] at h1
    omega
  · apply count_bound _ Q j hQ1 hj
    have h1 := segment_count hq hQ x n hinj j hj
    have h2 := sum_segment_le Q j hQ1
    omega

/-- **`eq:entropycount` for an orbit with no repeated state**: the bound holds
for every length `n`, so it bounds the number of low inputs of the whole orbit. -/
theorem entropycount_orbit {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (x : ℤ)
    (hinj : Function.Injective (scalarOrbit q x)) (j n : ℕ) :
    (lowCount q x Q n j : ℝ) ≤ entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1) :=
  entropycount_segment hq hQ x n hinj.injOn j

/-- **`eq:entropycount` for an invariant set** (for example any finite union of
cycles of `T_q`, hence all periodic points below the height). -/
theorem entropycount_invariant {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    (s : Finset ℤ) (hmap : ∀ x ∈ s, scalarStep q x ∈ s) (hinj : Set.InjOn (scalarStep q) ↑s)
    (j : ℕ) :
    ((s.filter fun x => x.natAbs < Q * 2 ^ j).card : ℝ) ≤
      entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1) := by
  have hQ1 : 1 ≤ Q := (natAbs_pos_of_odd hq).trans hQ
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · apply bound_zero
    have h1 := invariant_count hq hQ s hmap hinj 1 (le_refl 1)
    have hmono : (s.filter fun x => x.natAbs < Q * 2 ^ 0).card ≤
        (s.filter fun x => x.natAbs < Q * 2 ^ 1).card := by
      apply card_le_card
      intro i hi
      rw [mem_filter] at hi ⊢
      refine ⟨hi.1, hi.2.trans_le ?_⟩
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) (by norm_num))
    simp only [Nat.reduceAdd, Finset.Ico_self, Finset.sum_empty, mul_zero, add_zero] at h1
    omega
  · apply count_bound _ Q j hQ1 hj
    have h1 := invariant_count hq hQ s hmap hinj j hj
    have h2 : 2 * Q * ∑ i ∈ Ico 2 (j + 1), tail i (threshold i) ≤
        3 * Q * ∑ i ∈ Ico 2 (j + 1), tail i (threshold i) :=
      Nat.mul_le_mul_right _ (by omega)
    omega


/-! ## The whole orbit and the set of all periodic points -/

/-- **`eq:entropycount` for a nonrepeating orbit, as a statement about the whole
orbit**: the set of times at which the orbit is below `Q 2^j` in magnitude is
finite and has at most `C Q 2^(α j)/√(j+1)` elements. -/
theorem entropycount_orbit_set {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (x : ℤ)
    (hinj : Function.Injective (scalarOrbit q x)) (j : ℕ) :
    {i : ℕ | (scalarOrbit q x i).natAbs < Q * 2 ^ j}.Finite ∧
      (({i : ℕ | (scalarOrbit q x i).natAbs < Q * 2 ^ j}.ncard : ℕ) : ℝ) ≤
        entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1) := by
  have hfin : {i : ℕ | (scalarOrbit q x i).natAbs < Q * 2 ^ j}.Finite := by
    have ht : {y : ℤ | y.natAbs < Q * 2 ^ j}.Finite := by
      apply Set.Finite.subset (Set.finite_Icc (-((Q * 2 ^ j : ℕ) : ℤ)) ((Q * 2 ^ j : ℕ) : ℤ))
      intro y hy
      change y.natAbs < Q * 2 ^ j at hy
      rw [Set.mem_Icc]
      generalize Q * 2 ^ j = M at hy ⊢
      omega
    exact Set.Finite.of_injOn (f := scalarOrbit q x) (fun i hi => hi) hinj.injOn ht
  refine ⟨hfin, ?_⟩
  rw [Set.ncard_eq_toFinset_card _ hfin]
  obtain ⟨n, hn⟩ : ∃ n, n = hfin.toFinset.sup id + 1 := ⟨_, rfl⟩
  have hsub : hfin.toFinset ⊆
      (range n).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ j := by
    intro i hi
    rw [mem_filter, mem_range]
    refine ⟨?_, (Set.Finite.mem_toFinset hfin).mp hi⟩
    have := Finset.le_sup (f := id) hi
    simp only [id] at this
    omega
  have h1 := entropycount_orbit hq hQ x hinj j n
  have h2 : (hfin.toFinset.card : ℝ) ≤ (lowCount q x Q n j : ℝ) := by
    unfold lowCount
    exact_mod_cast card_le_card hsub
  linarith

/-- A finite set of periodic points has a common return time. -/
theorem exists_common_period (q : ℤ) (F : Finset ℤ) (hF : ∀ x ∈ F, ScalarPeriodic q x) :
    ∃ N : ℕ, 0 < N ∧ ∀ x ∈ F, scalarOrbit q x N = x := by
  induction F using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert a F ha ih =>
    obtain ⟨N, hN, hall⟩ := ih (fun x hx => hF x (mem_insert_of_mem hx))
    obtain ⟨m, hm, hma⟩ := hF a (mem_insert_self a F)
    refine ⟨m * N, Nat.mul_pos hm hN, ?_⟩
    intro x hx
    rcases mem_insert.mp hx with rfl | hx
    · exact scalarOrbit_mul_of_return hma N
    · rw [mul_comm]
      exact scalarOrbit_mul_of_return (hall x hx) m

/-- **`eq:entropycount` for the union of all periodic points at fixed `q`**: the
set of periodic points of `T_q` of magnitude below `Q 2^j` is finite and has at
most `C Q 2^(α j)/√(j+1)` elements. -/
theorem entropycount_periodic {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (j : ℕ) :
    {x : ℤ | ScalarPeriodic q x ∧ x.natAbs < Q * 2 ^ j}.Finite ∧
      (({x : ℤ | ScalarPeriodic q x ∧ x.natAbs < Q * 2 ^ j}.ncard : ℕ) : ℝ) ≤
        entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1) := by
  have hfin : {x : ℤ | ScalarPeriodic q x ∧ x.natAbs < Q * 2 ^ j}.Finite := by
    apply Set.Finite.subset (Set.finite_Icc (-((Q * 2 ^ j : ℕ) : ℤ)) ((Q * 2 ^ j : ℕ) : ℤ))
    rintro y ⟨-, hy⟩
    rw [Set.mem_Icc]
    generalize Q * 2 ^ j = M at hy ⊢
    omega
  refine ⟨hfin, ?_⟩
  rw [Set.ncard_eq_toFinset_card _ hfin]
  have hper : ∀ x ∈ hfin.toFinset, ScalarPeriodic q x := fun x hx =>
    ((Set.Finite.mem_toFinset hfin).mp hx).1
  obtain ⟨N, hN, hret⟩ := exists_common_period q hfin.toFinset hper
  obtain ⟨s, hsdef⟩ : ∃ s : Finset ℤ,
      s = hfin.toFinset.biUnion fun x => (range N).image (scalarOrbit q x) := ⟨_, rfl⟩
  have hs : ∀ y ∈ s, ∃ x ∈ hfin.toFinset, ∃ i < N, scalarOrbit q x i = y := by
    intro y hy
    rw [hsdef] at hy
    obtain ⟨x, hx, hy⟩ := mem_biUnion.mp hy
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hy
    exact ⟨x, hx, i, mem_range.mp hi, rfl⟩
  have hmem : ∀ x ∈ hfin.toFinset, ∀ i < N, scalarOrbit q x i ∈ s := by
    intro x hx i hi
    rw [hsdef]
    exact mem_biUnion.mpr ⟨x, hx, mem_image.mpr ⟨i, mem_range.mpr hi, rfl⟩⟩
  have hmap : ∀ y ∈ s, scalarStep q y ∈ s := by
    intro y hy
    obtain ⟨x, hx, i, hi, rfl⟩ := hs y hy
    rcases Nat.lt_or_ge (i + 1) N with h | h
    · exact hmem x hx (i + 1) h
    · have hiN : i + 1 = N := by omega
      have h0 : scalarStep q (scalarOrbit q x i) = scalarOrbit q x 0 := by
        show scalarOrbit q x (i + 1) = x
        rw [hiN]
        exact hret x hx
      rw [h0]
      exact hmem x hx 0 hN
  have hsper : ∀ y ∈ s, ScalarPeriodic q y := by
    intro y hy
    obtain ⟨x, hx, i, hi, rfl⟩ := hs y hy
    refine ⟨N, hN, ?_⟩
    rw [scalarOrbit_add, Nat.add_comm, ← scalarOrbit_add, hret x hx]
  have hinj : Set.InjOn (scalarStep q) ↑s := by
    intro a ha b hb hab
    exact scalarOrbit_injOn_periodic q 1 (hsper a ha) (hsper b hb) hab
  have hsub : hfin.toFinset ⊆ s.filter fun x => x.natAbs < Q * 2 ^ j := by
    intro x hx
    rw [mem_filter]
    exact ⟨hmem x hx 0 hN, ((Set.Finite.mem_toFinset hfin).mp hx).2⟩
  have h1 := entropycount_invariant hq hQ s hmap hinj j
  have h2 : (hfin.toFinset.card : ℝ) ≤
      ((s.filter fun x => x.natAbs < Q * 2 ^ j).card : ℝ) := by
    exact_mod_cast card_le_card hsub
  linarith


end EntropyTail
end ColoredCarry
