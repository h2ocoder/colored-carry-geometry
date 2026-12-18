import ColoredCarry.CompanionBound
import ColoredCarry.Symbolic
import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Finset.Max

/-!
# The ranked companion-period bound for genuine `T_r`-cycles

Formalization of the paragraph "Analytic companion-period bound" of
`paper/colored_carry_geometry.tex` (lines 875–888, equations
`eq:companionrank` and `eq:companionperiod`).

`ColoredCarry/CompanionBound.lean` proves the exponent arithmetic of that
paragraph but takes the product estimate
`2^k ≤ (r+3) * 2^(2*t+2*(u-1))` as a *hypothesis* (`hprod`). This module
derives that estimate from an actual cycle of the numerator map
`T_r = scalarStep r` (`T_r(n) = (3n+r)/2` for odd `n`, `n/2` otherwise), so
that the conclusions hold for genuine cycles with no product hypothesis.

Contents.
* `two_mul_scalarStep_odd_den`, `scalarStep_pos_of_pos`,
  `scalarOrbit_pos_of_pos`: division-free step and positivity.
* `cycleOddTimes r a k`, `cycleOddCount r a k`: the times `i < k` with an odd
  state, and their number `t`.
* `scalarOrbit_multiplier_prod`, `cycle_multiplier_identity`,
  `cycle_odd_multiplier_identity`: the cycle multiplier identity
  `2^k ∏ x_i = ∏ m(x_i)` and its odd-state form
  `2^k ∏_{odd} x_i = ∏_{odd} (3 x_i + r)` (integer, division free).
* `cycle_exists_odd_state`, `cycleOddCount_pos`: a nonzero cycle has an odd
  state.
* `cycle_odd_state_not_three_dvd`: odd states of a cycle are prime to three
  when `3 ∤ r`.
* `scalarOrbit_affine`, `cycle_den_dvd`, `cycle_den_not_three_dvd`: for a
  reduced periodic fraction `a/r` the denominator divides `2^k − 3^t`, hence
  is prime to three.
* `coprime_six_iff`, `cycle_odd_state_coprime_six`, `coprime_six_card_le`,
  `coprime_six_rank`, `coprime_six_rank_prod`: the ranking lemma for finite
  sets of positive integers coprime to six (`a_i ≥ 3i − 2` and the product
  form).
* `ceil_ninth_spec`: `(r+8)/9 = ⌈r/9⌉`;
  `three_pow_mul_choose_le_four_pow`: `3^n C(N,n) ≤ 4^N`.
* `cycle_states_distinct_of_least_period`: the states of a cycle of least
  period `k` are pairwise distinct.
* `companion_rank_choose_bound`, `companion_rank_four_pow_bound`,
  `companion_rank_two_pow_bound`: `eq:companionrank` for genuine primitive
  cycles.
* `companion_cycle_period_power_bound`, `companion_cycle_period_bit_bound`:
  `eq:companionperiod` for genuine primitive cycles of odd frequency below
  `3/8`.
* `companion_cycle_denominator_gt_245b` (and the `_of_reduced` variant): the
  conditional numerical corollary with the product estimate proved.
* `complementary_cycleOddCount`, `integer_cycle_multiplier_bounds`,
  `integer_cycle_frequency`, `integer_cycle_period_lower`,
  `companion_denominator_gt_245b_of_integer_cycle`: the frequency premise
  `8t < 3k` and the period premise `53k > 84s` derived from the original
  integer cycle (all states `≥ 32`) and parity complementarity, leaving
  Hercher's bound on the number of odd states as the only imported
  (non-Lean) input.
* `companion_rank_instance`, `companion_rank_fails_nonprimitive`,
  `companion_period_fails_nonprimitive`: a sharp instance and the
  counterexamples for non-least periods.

Limits and hypotheses.
* Primitivity (pairwise distinct states `x_0,…,x_{k-1}`) is a genuine
  hypothesis, as in the manuscript ("primitive"). The bounds are FALSE for a
  non-least period: for `r = 5`, `a = 1` (cycle `1 → 4 → 2 → 1`) and `k = 6`,
  `t = 2`, `u = 1` one has `2^6 = 64 > 48 = (r+3)·3·C(2,1)`, and for `k = 12`,
  `t = 4` one has `8t < 3k` but `2^12 = 4096 = (r+3)^4 2^{8(u-1)}`, so the
  strict inequality of `eq:companionperiod` fails (both are proved below).
* The frequency hypothesis `8 t < 3 k` (with `t` the actual number of odd
  states of the cycle) is the manuscript's hypothesis "since `8t < 3k` for a
  hypothetical positive integer cycle's companion". In
  `companion_cycle_period_power_bound`, `companion_cycle_period_bit_bound`
  and `companion_cycle_denominator_gt_245b` it is a hypothesis on the cycle;
  in `companion_denominator_gt_245b_of_integer_cycle` it is derived from the
  original integer cycle.
* The large-period premise (`84 * 137500000000 < 53 * k`, respectively
  `137500000000 < s`) is imported from the literature (Hercher/Barina), is
  not verified in Lean,
  and remains an explicit hypothesis.
* Existence, positivity and primitivity of the companion cycle, and `3 ∤ r`
  (or reducedness `gcd(a, r) = 1`, from which `3 ∤ r` is derived), are
  hypotheses describing the companion; they are not derived from the integer
  cycle here.
* The manuscript's displayed chain starts with the *equality*
  `2^k = ∏ (3 + r/a_i)`; here it is the division-free identity
  `cycle_odd_multiplier_identity`. The denominator `r` is an odd integer; in
  the final statements it is a natural number, as in `CompanionBound.lean`.
* The period bound is given in the logarithm-free form `k < 8(u-1) + 4L`
  for `r + 3 < 2^L`, as in `CompanionBound.lean`; the asymptotic remark on
  `r/k` and the comparison with Belaga's inequality are not formalized.
-/

namespace ColoredCarry

open Finset

/-! ## The numerator step -/

/-- Division-free form of the numerator map `T_r` for an odd denominator `r`
(manuscript line 875: `T_r(n) = (3n+r)/2` for odd `n`, `n/2` otherwise). -/
theorem two_mul_scalarStep_odd_den (r x : ℤ) (hr : r % 2 = 1) :
    2 * scalarStep r x = if x % 2 = 0 then x else 3 * x + r := by
  unfold scalarStep
  split_ifs with h <;> omega

private theorem companion_orbit_add (q x : ℤ) (i j : ℕ) :
    scalarOrbit q (scalarOrbit q x i) j = scalarOrbit q x (i + j) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change scalarStep q (scalarOrbit q (scalarOrbit q x i) j) =
      scalarStep q (scalarOrbit q x (i + j))
    exact congrArg (scalarStep q) ih

private theorem companion_orbit_periodic (q a : ℤ) (k : ℕ)
    (hper : scalarOrbit q a k = a) (i : ℕ) :
    scalarOrbit q a (i + k) = scalarOrbit q a i := by
  rw [Nat.add_comm, ← companion_orbit_add, hper]

/-- A positive numerator stays positive under `T_r` when `r > 0` (helper for
`eq:companionrank`, manuscript line 875: positive cycles). -/
theorem scalarStep_pos_of_pos {r x : ℤ} (hr : 0 < r) (hx : 0 < x) :
    0 < scalarStep r x := by
  unfold scalarStep
  split_ifs with h <;> omega

/-- All states of a positive start are positive when `r > 0` (positivity of
the states of a positive `T_r`-cycle, manuscript line 875). -/
theorem scalarOrbit_pos_of_pos {r a : ℤ} (hr : 0 < r) (ha : 0 < a) (i : ℕ) :
    0 < scalarOrbit r a i := by
  induction i with
  | zero => exact ha
  | succ i ih => exact scalarStep_pos_of_pos hr ih

/-! ## Odd times of an orbit segment -/

/-- The times `i < k` at which the state `scalarOrbit r a i` is odd. -/
def cycleOddTimes (r a : ℤ) (k : ℕ) : Finset ℕ :=
  (range k).filter (fun i => scalarOrbit r a i % 2 = 1)

/-- The number `t` of odd states among `x_0, …, x_{k-1}` (manuscript line
875: the number of odd numerators of the cycle, counted along one period). -/
def cycleOddCount (r a : ℤ) (k : ℕ) : ℕ := (cycleOddTimes r a k).card

/-- Membership in `cycleOddTimes` (helper for `eq:companionrank`). -/
theorem mem_cycleOddTimes {r a : ℤ} {k i : ℕ} :
    i ∈ cycleOddTimes r a k ↔ i < k ∧ scalarOrbit r a i % 2 = 1 := by
  simp [cycleOddTimes]

/-- Recursion for the odd count (helper for the affine form
`scalarOrbit_affine`, manuscript line 869). -/
theorem cycleOddCount_succ (r a : ℤ) (n : ℕ) :
    cycleOddCount r a (n + 1) =
      cycleOddCount r a n + if scalarOrbit r a n % 2 = 1 then 1 else 0 := by
  unfold cycleOddCount cycleOddTimes
  rw [range_add_one, filter_insert]
  split_ifs with h
  · rw [card_insert_of_notMem]
    simp
  · simp

/-- The odd count never exceeds the length of the segment (`t ≤ k`; helper
for the corollary of manuscript line 888). -/
theorem cycleOddCount_le (r a : ℤ) (k : ℕ) : cycleOddCount r a k ≤ k := by
  unfold cycleOddCount cycleOddTimes
  exact (card_filter_le _ _).trans (by simp)

/-! ## The cycle multiplier identity -/

/-- Multiplier product along any orbit segment (no periodicity assumed;
helper for the cycle identity of `eq:companionrank`):
`2^k ∏_{i<k} x_{i+1} = ∏_{i<k} m(x_i)` with `m(x) = x` for even `x` and
`m(x) = 3x + r` for odd `x`. -/
theorem scalarOrbit_multiplier_prod (r a : ℤ) (hr : r % 2 = 1) (k : ℕ) :
    2 ^ k * ∏ i ∈ range k, scalarOrbit r a (i + 1) =
      ∏ i ∈ range k, (if scalarOrbit r a i % 2 = 0 then scalarOrbit r a i
        else 3 * scalarOrbit r a i + r) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hs : scalarOrbit r a (k + 1) = scalarStep r (scalarOrbit r a k) := rfl
    rw [prod_range_succ, prod_range_succ, ← ih,
      ← two_mul_scalarStep_odd_den r (scalarOrbit r a k) hr, hs, pow_succ]
    ring

/-- **Cycle multiplier identity** (manuscript `eq:companionrank`, "multiplying
the cycle ratios"), division-free integer form over all states: if
`x_k = x_0` then `2^k ∏_{i<k} x_i = ∏_{i<k} m(x_i)`, where `m(x) = x` for
even `x` and `m(x) = 3x + r` for odd `x`. No sign or nonvanishing hypothesis
is needed in this form. -/
theorem cycle_multiplier_identity (r a : ℤ) (hr : r % 2 = 1) (k : ℕ)
    (hper : scalarOrbit r a k = a) :
    2 ^ k * ∏ i ∈ range k, scalarOrbit r a i =
      ∏ i ∈ range k, (if scalarOrbit r a i % 2 = 0 then scalarOrbit r a i
        else 3 * scalarOrbit r a i + r) := by
  rw [← scalarOrbit_multiplier_prod r a hr k]
  congr 1
  cases k with
  | zero => simp
  | succ n =>
    rw [prod_range_succ' (fun i => scalarOrbit r a i) n,
      prod_range_succ (fun i => scalarOrbit r a (i + 1)) n, hper]
    rfl

/-- **Cycle multiplier identity, odd-state form** (manuscript
`eq:companionrank`: `2^k = ∏_{i=1}^t (3 + r/a_i)`), written without division:
`2^k ∏_{x_i odd} x_i = ∏_{x_i odd} (3 x_i + r)`, the products running over the
odd times `i < k` of a periodic point with nonzero states. -/
theorem cycle_odd_multiplier_identity (r a : ℤ) (hr : r % 2 = 1) (k : ℕ)
    (hper : scalarOrbit r a k = a) (hne : ∀ i < k, scalarOrbit r a i ≠ 0) :
    2 ^ k * ∏ i ∈ cycleOddTimes r a k, scalarOrbit r a i =
      ∏ i ∈ cycleOddTimes r a k, (3 * scalarOrbit r a i + r) := by
  have h := cycle_multiplier_identity r a hr k hper
  have hL := prod_filter_mul_prod_filter_not (range k)
    (fun i => scalarOrbit r a i % 2 = 1) (fun i => scalarOrbit r a i)
  have hR := prod_filter_mul_prod_filter_not (range k)
    (fun i => scalarOrbit r a i % 2 = 1)
    (fun i => if scalarOrbit r a i % 2 = 0 then scalarOrbit r a i
        else 3 * scalarOrbit r a i + r)
  have hRo : ∏ i ∈ (range k).filter (fun i => scalarOrbit r a i % 2 = 1),
      (if scalarOrbit r a i % 2 = 0 then scalarOrbit r a i
        else 3 * scalarOrbit r a i + r) =
      ∏ i ∈ cycleOddTimes r a k, (3 * scalarOrbit r a i + r) := by
    apply prod_congr rfl
    intro i hi
    have hi2 := (mem_filter.mp hi).2
    have hi3 : ¬ scalarOrbit r a i % 2 = 0 := by omega
    simp only [hi3, ↓reduceIte]
  have hRe : ∏ i ∈ (range k).filter (fun i => ¬ scalarOrbit r a i % 2 = 1),
      (if scalarOrbit r a i % 2 = 0 then scalarOrbit r a i
        else 3 * scalarOrbit r a i + r) =
      ∏ i ∈ (range k).filter (fun i => ¬ scalarOrbit r a i % 2 = 1),
        scalarOrbit r a i := by
    apply prod_congr rfl
    intro i hi
    have hi2 := (mem_filter.mp hi).2
    have hi3 : scalarOrbit r a i % 2 = 0 := by omega
    simp only [hi3, ↓reduceIte]
  rw [hRo, hRe] at hR
  have hPe : ∏ i ∈ (range k).filter (fun i => ¬ scalarOrbit r a i % 2 = 1),
      scalarOrbit r a i ≠ 0 :=
    prod_ne_zero_iff.mpr (fun i hi => hne i (mem_range.mp (mem_filter.mp hi).1))
  rw [← hL, ← hR, ← mul_assoc] at h
  exact mul_right_cancel₀ hPe h

/-! ## Existence of an odd state -/

private theorem all_even_halving (r a : ℤ) (n : ℕ)
    (h : ∀ i < n, scalarOrbit r a i % 2 = 0) :
    2 ^ n * scalarOrbit r a n = a := by
  induction n with
  | zero => simp [scalarOrbit]
  | succ n ih =>
    have hn := h n (by omega)
    have hs : 2 * scalarOrbit r a (n + 1) = scalarOrbit r a n := by
      change 2 * scalarStep r (scalarOrbit r a n) = _
      unfold scalarStep
      simp only [hn, ↓reduceIte]
      omega
    rw [pow_succ, mul_assoc, hs]
    exact ih (fun i hi => h i (by omega))

/-- A cycle through a nonzero numerator has an odd state (manuscript line
869: "at least one odd step occurs in each period"). No hypothesis on `r`. -/
theorem cycle_exists_odd_state (r a : ℤ) (k : ℕ) (hk : 0 < k) (ha : a ≠ 0)
    (hper : scalarOrbit r a k = a) :
    ∃ i, i < k ∧ scalarOrbit r a i % 2 = 1 := by
  by_contra hcon
  have hall : ∀ i < k, scalarOrbit r a i % 2 = 0 := by
    intro i hi
    have : ¬ scalarOrbit r a i % 2 = 1 := fun h => hcon ⟨i, hi, h⟩
    omega
  have h := all_even_halving r a k hall
  rw [hper] at h
  have h2 : (2 : ℤ) ^ 1 ≤ 2 ^ k := pow_le_pow_right₀ (by norm_num) hk
  have h3 : ((2 : ℤ) ^ k - 1) * a = 0 := by linear_combination h
  rcases mul_eq_zero.mp h3 with h4 | h4
  · omega
  · exact ha h4

/-- The odd count `t` of a nonzero cycle is positive (`t ≥ 1` in
`eq:companionrank`; manuscript line 869). -/
theorem cycleOddCount_pos (r a : ℤ) (k : ℕ) (hk : 0 < k) (ha : a ≠ 0)
    (hper : scalarOrbit r a k = a) : 0 < cycleOddCount r a k := by
  obtain ⟨i, hi, hodd⟩ := cycle_exists_odd_state r a k hk ha hper
  exact card_pos.mpr ⟨i, mem_cycleOddTimes.mpr ⟨hi, hodd⟩⟩

/-! ## Odd states are prime to three -/

private theorem step_three_unit_of_odd (r x : ℤ) (hr2 : r % 2 = 1)
    (hr3 : ¬ (3 : ℤ) ∣ r) (hx : x % 2 = 1) : ¬ (3 : ℤ) ∣ scalarStep r x := by
  have h := two_mul_scalarStep_odd_den r x hr2
  have hx' : ¬ x % 2 = 0 := by omega
  simp only [hx', ↓reduceIte] at h
  omega

private theorem step_three_unit (r x : ℤ) (hr2 : r % 2 = 1)
    (hr3 : ¬ (3 : ℤ) ∣ r) (hx : ¬ (3 : ℤ) ∣ x) : ¬ (3 : ℤ) ∣ scalarStep r x := by
  have h := two_mul_scalarStep_odd_den r x hr2
  split_ifs at h <;> omega

private theorem orbit_three_unit (r x : ℤ) (hr2 : r % 2 = 1)
    (hr3 : ¬ (3 : ℤ) ∣ r) (hx : ¬ (3 : ℤ) ∣ x) (j : ℕ) :
    ¬ (3 : ℤ) ∣ scalarOrbit r x j := by
  induction j with
  | zero => exact hx
  | succ j ih => exact step_three_unit r _ hr2 hr3 ih

/-- **Odd states of a cycle are not divisible by three** when `3 ∤ r`
(manuscript lines 869 and 875: "thereafter the numerator is a unit modulo
three", "the odd numerators … are … coprime to six"). The state after an odd
step satisfies `2 x' = 3 x + r`, so it is prime to three, and this persists
around the cycle back to the odd state itself. No positivity is needed. -/
theorem cycle_odd_state_not_three_dvd (r a : ℤ) (hr2 : r % 2 = 1)
    (hr3 : ¬ (3 : ℤ) ∣ r) (k : ℕ) (hk : 0 < k)
    (hper : scalarOrbit r a k = a) (i : ℕ)
    (hodd : scalarOrbit r a i % 2 = 1) : ¬ (3 : ℤ) ∣ scalarOrbit r a i := by
  have h1 : ¬ (3 : ℤ) ∣ scalarOrbit r a (i + 1) :=
    step_three_unit_of_odd r _ hr2 hr3 hodd
  have h2 := orbit_three_unit r (scalarOrbit r a (i + 1)) hr2 hr3 h1 (k - 1)
  rw [companion_orbit_add, show i + 1 + (k - 1) = i + k by omega,
    companion_orbit_periodic r a k hper] at h2
  exact h2

/-! ## Reduced fractions: the denominator divides `2^k − 3^t` -/

/-- Affine form of `n` steps (helper for manuscript line 869, "`r` divides
`2^k − 3^t`"): `2^n x_n = 3^{t_n} x_0 + r c` for an integer
`c`, where `t_n` is the number of odd states among `x_0,…,x_{n-1}`. -/
theorem scalarOrbit_affine (r a : ℤ) (hr : r % 2 = 1) (n : ℕ) :
    ∃ c : ℤ, 2 ^ n * scalarOrbit r a n =
      3 ^ cycleOddCount r a n * a + r * c := by
  induction n with
  | zero => exact ⟨0, by simp [cycleOddCount, cycleOddTimes, scalarOrbit]⟩
  | succ n ih =>
    obtain ⟨c, hc⟩ := ih
    have hs := two_mul_scalarStep_odd_den r (scalarOrbit r a n) hr
    have hx : scalarOrbit r a (n + 1) = scalarStep r (scalarOrbit r a n) := rfl
    rw [cycleOddCount_succ, hx]
    by_cases h : scalarOrbit r a n % 2 = 1
    · have h' : ¬ scalarOrbit r a n % 2 = 0 := by omega
      simp only [h', ↓reduceIte] at hs
      simp only [h, ↓reduceIte]
      refine ⟨3 * c + 2 ^ n, ?_⟩
      rw [pow_succ, pow_succ]
      linear_combination (2 ^ n) * hs + 3 * hc
    · have h' : scalarOrbit r a n % 2 = 0 := by omega
      simp only [h', ↓reduceIte] at hs
      simp only [h, ↓reduceIte, add_zero]
      refine ⟨c, ?_⟩
      rw [pow_succ]
      linear_combination (2 ^ n) * hs + hc

/-- For a periodic point `a` with `gcd(a, r) = 1` (reduced fraction `a/r`),
the denominator divides `2^k − 3^t` (manuscript line 869: "Since `r` divides
`2^k − 3^t` …"). -/
theorem cycle_den_dvd (r a : ℤ) (hr : r % 2 = 1) (k : ℕ)
    (hper : scalarOrbit r a k = a) (hcop : Int.gcd a r = 1) :
    r ∣ 2 ^ k - 3 ^ cycleOddCount r a k := by
  obtain ⟨c, hc⟩ := scalarOrbit_affine r a hr k
  rw [hper] at hc
  have h : r ∣ (2 ^ k - 3 ^ cycleOddCount r a k) * a :=
    ⟨c, by linear_combination hc⟩
  exact Int.dvd_of_dvd_mul_left_of_gcd_one h (by rw [Int.gcd_comm]; exact hcop)

/-- The denominator of a reduced periodic fraction `a/r` (period `k > 0`) is
not divisible by three (manuscript line 869: "it is coprime to six"; oddness
of `r` is the standing hypothesis). The case `a = 0` forces `r = ±1`. -/
theorem cycle_den_not_three_dvd (r a : ℤ) (hr : r % 2 = 1) (k : ℕ)
    (hk : 0 < k) (hper : scalarOrbit r a k = a) (hcop : Int.gcd a r = 1) :
    ¬ (3 : ℤ) ∣ r := by
  intro h3
  by_cases ha : a = 0
  · subst ha
    rw [Int.gcd_zero_left] at hcop
    omega
  · have ht := cycleOddCount_pos r a k hk ha hper
    have hd := dvd_trans h3 (cycle_den_dvd r a hr k hper hcop)
    have h3t : (3 : ℤ) ∣ 3 ^ cycleOddCount r a k := dvd_pow_self 3 (by omega)
    have h2k : (3 : ℤ) ∣ 2 ^ k := by
      have := dvd_add hd h3t
      simpa using this
    have h32 : (3 : ℤ) ∣ 2 := Int.prime_three.dvd_of_dvd_pow h2k
    omega

/-! ## Ranking lemma for integers coprime to six -/

/-- Coprimality to six in the residue form used below (manuscript line 875:
"coprime to six"). -/
theorem coprime_six_iff (a : ℕ) : Nat.Coprime a 6 ↔ a % 2 = 1 ∧ a % 3 ≠ 0 := by
  rw [show (6 : ℕ) = 2 * 3 from rfl, Nat.coprime_mul_iff_right,
    Nat.coprime_two_right, Nat.odd_iff, Nat.coprime_comm,
    Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by omega⟩

/-- **The odd numerators of a cycle are coprime to six** when `3 ∤ r`
(manuscript line 875), in `Nat.Coprime` form for the absolute value. -/
theorem cycle_odd_state_coprime_six (r a : ℤ) (hr2 : r % 2 = 1)
    (hr3 : ¬ (3 : ℤ) ∣ r) (k : ℕ) (hk : 0 < k)
    (hper : scalarOrbit r a k = a) (i : ℕ)
    (hodd : scalarOrbit r a i % 2 = 1) :
    Nat.Coprime (scalarOrbit r a i).natAbs 6 := by
  have h3 := cycle_odd_state_not_three_dvd r a hr2 hr3 k hk hper i hodd
  rw [coprime_six_iff]
  constructor <;> omega

/-- At most `⌊M/3⌋ + 1` positive integers coprime to six are `≤ M` (counting
step behind the ranking `a_i ≥ 3i − 2` of manuscript line 875). -/
theorem coprime_six_card_le (S : Finset ℕ) (M : ℕ)
    (hS : ∀ a ∈ S, a % 2 = 1 ∧ a % 3 ≠ 0) (hle : ∀ a ∈ S, a ≤ M) :
    S.card ≤ M / 3 + 1 := by
  have h := card_le_card_of_injOn (s := S) (t := range (M / 3 + 1))
    (fun a => a / 3) ?_ ?_
  · simpa using h
  · intro a ha
    have h2 := hle a (mem_coe.mp ha)
    simp only [coe_range, Set.mem_Iio]
    omega
  · intro a ha b hb heq
    have h1 := hS a (mem_coe.mp ha)
    have h2 := hS b (mem_coe.mp hb)
    simp only at heq
    omega

/-- **Ranking** (manuscript line 875: "`a_1 < ⋯ < a_t`, so `a_i ≥ 3i − 2`").
If `a` is the `i`-th smallest element of a finite set `S` of positive
integers coprime to six, i.e. exactly `i` elements of `S` are `≤ a`, then
`3 i ≤ a + 2`. (Coprimality to six is written `a % 2 = 1 ∧ a % 3 ≠ 0`; an
odd natural number is automatically positive.) -/
theorem coprime_six_rank (S : Finset ℕ)
    (hS : ∀ a ∈ S, a % 2 = 1 ∧ a % 3 ≠ 0) (a : ℕ) (ha : a ∈ S) (i : ℕ)
    (hi : (S.filter (fun b => b ≤ a)).card = i) : 3 * i ≤ a + 2 := by
  have h := coprime_six_card_le (S.filter (fun b => b ≤ a)) a
    (fun b hb => hS b (mem_filter.mp hb).1) (fun b hb => (mem_filter.mp hb).2)
  have h3 := (hS a ha).2
  omega

/-- **Ranked product bound** (manuscript `eq:companionrank`, second
relation, in product form). For a set `S` of `n + 1` positive integers
coprime to six and `r ≤ 9u`,
`∏_{a∈S} (3a + r) ≤ (r+3) · 3^n · C(n+u, n) · ∏_{a∈S} a`.
Proof by removing the maximum `M ≥ 3(n+1)` (for `n + 2` elements) and using
`rank_factor_bound`; the base case is `first_rank_factor_bound`. -/
theorem coprime_six_rank_prod (r u : ℕ) (hr : r ≤ 9 * u) :
    ∀ (n : ℕ) (S : Finset ℕ), S.card = n + 1 →
      (∀ a ∈ S, a % 2 = 1 ∧ a % 3 ≠ 0) →
      ∏ a ∈ S, (3 * a + r) ≤
        (r + 3) * 3 ^ n * (n + u).choose n * ∏ a ∈ S, a := by
  intro n
  induction n with
  | zero =>
    intro S hS hcop
    obtain ⟨a, rfl⟩ := card_eq_one.mp hS
    have ha := (hcop a (mem_singleton_self a)).1
    simp only [prod_singleton, pow_zero, Nat.choose_zero_right, mul_one]
    exact first_rank_factor_bound r a (by omega)
  | succ n ih =>
    intro S hS hcop
    have hne : S.Nonempty := card_pos.mp (by omega)
    obtain ⟨M, hM, hmax⟩ := S.exists_max_image id hne
    have hcard := coprime_six_card_le S M hcop (fun a ha => hmax a ha)
    have hM3 : 3 * (n + 1) ≤ M := by omega
    have hE : (S.erase M).card = n + 1 := by
      rw [card_erase_of_mem hM, hS]
      rfl
    have hIH := ih (S.erase M) hE (fun a ha => hcop a (mem_of_mem_erase ha))
    have hfac := rank_factor_bound r u (n + 1) M hr hM3
    have hch : (n + 1 + u) * (n + u).choose n =
        (n + 1 + u).choose (n + 1) * (n + 1) := by
      have h := Nat.add_one_mul_choose_eq (n + u) n
      rw [show n + 1 + u = n + u + 1 by omega]
      exact h
    have hK : (3 * M + r) * (n + u).choose n ≤
        3 * M * (n + 1 + u).choose (n + 1) := by
      apply Nat.le_of_mul_le_mul_right _ (Nat.succ_pos n)
      calc (3 * M + r) * (n + u).choose n * (n + 1)
          = (3 * M + r) * (n + 1) * (n + u).choose n := by ring
        _ ≤ 3 * M * (n + 1 + u) * (n + u).choose n :=
          Nat.mul_le_mul_right _ hfac
        _ = 3 * M * ((n + 1 + u) * (n + u).choose n) := by ring
        _ = 3 * M * (n + 1 + u).choose (n + 1) * (n + 1) := by
          rw [hch]; ring
    rw [← mul_prod_erase S (fun a => 3 * a + r) hM,
      ← mul_prod_erase S (fun a => a) hM]
    calc (3 * M + r) * ∏ a ∈ S.erase M, (3 * a + r)
        ≤ (3 * M + r) *
          ((r + 3) * 3 ^ n * (n + u).choose n * ∏ a ∈ S.erase M, a) :=
          Nat.mul_le_mul_left _ hIH
      _ = (r + 3) * 3 ^ n * (∏ a ∈ S.erase M, a) *
          ((3 * M + r) * (n + u).choose n) := by ring
      _ ≤ (r + 3) * 3 ^ n * (∏ a ∈ S.erase M, a) *
          (3 * M * (n + 1 + u).choose (n + 1)) := Nat.mul_le_mul_left _ hK
      _ = (r + 3) * 3 ^ (n + 1) * (n + 1 + u).choose (n + 1) *
          (M * ∏ a ∈ S.erase M, a) := by ring

/-- `(r+8)/9` (natural division) is the ceiling `u = ⌈r/9⌉` of manuscript
line 875: it is the least `u` with `r ≤ 9u`. -/
theorem ceil_ninth_spec (r : ℕ) :
    r ≤ 9 * ((r + 8) / 9) ∧ ∀ u : ℕ, r ≤ 9 * u → (r + 8) / 9 ≤ u := by
  refine ⟨by omega, fun u hu => by omega⟩

/-- `3^n C(N, n) ≤ 4^N` (manuscript `eq:companionrank`, last relation: "the
last bound follows from the binomial expansion of `(1+3)^{t-1+u}`"; proved
here by Pascal's rule). -/
theorem three_pow_mul_choose_le_four_pow (N n : ℕ) :
    3 ^ n * N.choose n ≤ 4 ^ N := by
  induction N generalizing n with
  | zero => cases n <;> simp
  | succ N ih =>
    cases n with
    | zero =>
      simp only [pow_zero, Nat.choose_zero_right, mul_one]
      exact Nat.one_le_pow _ _ (by norm_num)
    | succ n =>
      have h1 := ih n
      have h2 := ih (n + 1)
      rw [Nat.choose_succ_succ', pow_succ 4 N]
      rw [pow_succ] at h2 ⊢
      nlinarith

/-! ## Primitive cycles -/

/-- The states `x_0,…,x_{k-1}` of a periodic point whose least positive
period is `k` are pairwise distinct ("primitive cycle", manuscript line
875). -/
theorem cycle_states_distinct_of_least_period (q a : ℤ) (k : ℕ)
    (hper : scalarOrbit q a k = a)
    (hmin : ∀ j, 0 < j → j < k → scalarOrbit q a j ≠ a) :
    ∀ i < k, ∀ j < k, scalarOrbit q a i = scalarOrbit q a j → i = j := by
  have key : ∀ i j, i < j → j < k → scalarOrbit q a i ≠ scalarOrbit q a j := by
    intro i j hij hjk he
    have h1 : scalarOrbit q a (i + (k - j)) = scalarOrbit q a (j + (k - j)) := by
      rw [← companion_orbit_add, ← companion_orbit_add, he]
    rw [show j + (k - j) = k by omega, hper] at h1
    exact hmin (i + (k - j)) (by omega) (by omega) h1
  intro i hi j hj he
  rcases Nat.lt_trichotomy i j with h | h | h
  · exact absurd he (key i j h hj)
  · exact h
  · exact absurd he.symm (key j i h hi)

/-! ## `eq:companionrank` for genuine cycles -/

/-- **`eq:companionrank`, first inequality, for a genuine primitive cycle.**
Let `r` be odd with `3 ∤ r`, `a > 0` a periodic point of `T_r` of period
`k > 0` whose states `x_0,…,x_{k-1}` are pairwise distinct, `t` the number of
odd states and `u = ⌈r/9⌉ = (r+8)/9`. Then
`2^k ≤ (r+3) · 3^{t-1} · C(t-1+u, t-1)`.
(`t ≥ 1` holds automatically, see `cycleOddCount_pos`. Distinctness cannot be
dropped: `r = 5`, `a = 1`, `k = 6` gives `64 > 48`.) -/
theorem companion_rank_choose_bound (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a) (hk : 0 < k)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j) :
    2 ^ k ≤ (r + 3) * 3 ^ (cycleOddCount r a k - 1) *
      (cycleOddCount r a k - 1 + (r + 8) / 9).choose (cycleOddCount r a k - 1) := by
  have hrZ2 : (r : ℤ) % 2 = 1 := by omega
  have hrZ3 : ¬ (3 : ℤ) ∣ (r : ℤ) := by omega
  have hrpos : (0 : ℤ) < (r : ℤ) := by omega
  have hpos : ∀ i, 0 < scalarOrbit (r : ℤ) a i := scalarOrbit_pos_of_pos hrpos ha
  have ht : 0 < cycleOddCount r a k :=
    cycleOddCount_pos r a k hk (ne_of_gt ha) hper
  obtain ⟨f, hf⟩ : ∃ f : ℕ → ℕ,
      ∀ i, ((f i : ℕ) : ℤ) = scalarOrbit (r : ℤ) a i :=
    ⟨fun i => (scalarOrbit (r : ℤ) a i).toNat,
      fun i => Int.toNat_of_nonneg (hpos i).le⟩
  have hid := cycle_odd_multiplier_identity r a hrZ2 k hper
    (fun i _ => ne_of_gt (hpos i))
  have hN : 2 ^ k * ∏ i ∈ cycleOddTimes r a k, f i =
      ∏ i ∈ cycleOddTimes r a k, (3 * f i + r) := by
    have h : ((2 ^ k * ∏ i ∈ cycleOddTimes r a k, f i : ℕ) : ℤ) =
        ((∏ i ∈ cycleOddTimes r a k, (3 * f i + r) : ℕ) : ℤ) := by
      push_cast
      simp only [hf]
      exact hid
    exact_mod_cast h
  have hinjf : Set.InjOn f (cycleOddTimes r a k) := by
    intro i hi j hj he
    have hi' := (mem_cycleOddTimes.mp (mem_coe.mp hi)).1
    have hj' := (mem_cycleOddTimes.mp (mem_coe.mp hj)).1
    apply hinj i hi' j hj'
    rw [← hf i, ← hf j, he]
  have hScard : ((cycleOddTimes r a k).image f).card =
      (cycleOddCount r a k - 1) + 1 := by
    rw [card_image_of_injOn hinjf]
    change cycleOddCount r a k = _
    omega
  have hScop : ∀ b ∈ (cycleOddTimes r a k).image f, b % 2 = 1 ∧ b % 3 ≠ 0 := by
    intro b hb
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hb
    have hodd := (mem_cycleOddTimes.mp hi).2
    have h3 := cycle_odd_state_not_three_dvd r a hrZ2 hrZ3 k hk hper i hodd
    have hfi := hf i
    constructor <;> omega
  have hrank := coprime_six_rank_prod r ((r + 8) / 9) (by omega)
    (cycleOddCount r a k - 1) _ hScard hScop
  rw [prod_image hinjf, prod_image hinjf, ← hN] at hrank
  have hP : 0 < ∏ i ∈ cycleOddTimes r a k, f i := by
    apply prod_pos
    intro i _
    have := hf i
    have := hpos i
    omega
  exact Nat.le_of_mul_le_mul_right hrank hP

/-- **`eq:companionrank`, second inequality, for a genuine primitive cycle:**
`2^k ≤ (r+3) · 4^{t-1+u}` with `u = (r+8)/9 = ⌈r/9⌉`. -/
theorem companion_rank_four_pow_bound (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a) (hk : 0 < k)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j) :
    2 ^ k ≤ (r + 3) * 4 ^ (cycleOddCount r a k - 1 + (r + 8) / 9) := by
  have h := companion_rank_choose_bound r a k hr2 hr3 ha hk hper hinj
  have h4 := three_pow_mul_choose_le_four_pow
    (cycleOddCount r a k - 1 + (r + 8) / 9) (cycleOddCount r a k - 1)
  calc 2 ^ k ≤ (r + 3) * 3 ^ (cycleOddCount r a k - 1) *
        (cycleOddCount r a k - 1 + (r + 8) / 9).choose (cycleOddCount r a k - 1) := h
    _ = (r + 3) * (3 ^ (cycleOddCount r a k - 1) *
        (cycleOddCount r a k - 1 + (r + 8) / 9).choose (cycleOddCount r a k - 1)) := by
      ring
    _ ≤ (r + 3) * 4 ^ (cycleOddCount r a k - 1 + (r + 8) / 9) :=
      Nat.mul_le_mul_left _ h4

/-- **The product estimate `hprod` of `ColoredCarry/CompanionBound.lean`,
derived for a genuine primitive cycle:**
`2^k ≤ (r+3) · 2^{2t + 2(u-1)}`, `u = (r+8)/9`, in exactly the shape assumed
by `companion_period_power_bound`. -/
theorem companion_rank_two_pow_bound (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a) (hk : 0 < k)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j) :
    (2 : ℕ) ^ k ≤ (r + 3) *
      2 ^ (2 * cycleOddCount r a k + 2 * ((r + 8) / 9 - 1)) := by
  have h := companion_rank_four_pow_bound r a k hr2 hr3 ha hk hper hinj
  have ht : 0 < cycleOddCount r a k :=
    cycleOddCount_pos r a k hk (ne_of_gt ha) hper
  have he : 2 * cycleOddCount r a k + 2 * ((r + 8) / 9 - 1) =
      2 * (cycleOddCount r a k - 1 + (r + 8) / 9) := by omega
  rw [he, pow_mul]
  exact h

/-! ## `eq:companionperiod` for genuine cycles -/

/-- **`eq:companionperiod` for a genuine primitive cycle** (no product
hypothesis): if moreover `8 t < 3 k`, then `2^k < (r+3)^4 · 2^{8(u-1)}`,
`u = (r+8)/9 = ⌈r/9⌉`. The frequency hypothesis `8 t < 3 k` is the
manuscript's ("since `8t<3k` for a hypothetical positive integer cycle's
companion"); `t` is the actual number of odd states. Distinctness cannot be
dropped: `r = 5`, `a = 1`, `k = 12`, `t = 4` gives `4096 < 4096`. -/
theorem companion_cycle_period_power_bound (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) :
    (2 : ℕ) ^ k < (r + 3) ^ 4 * 2 ^ (8 * ((r + 8) / 9 - 1)) :=
  companion_period_power_bound k (cycleOddCount r a k) r ((r + 8) / 9) hfreq
    (companion_rank_two_pow_bound r a k hr2 hr3 ha (by omega) hper hinj)

/-- **`eq:companionperiod`, logarithm-free period bound for a genuine
primitive cycle:** `k < 8(u-1) + 4L` whenever `r + 3 < 2^L` (the manuscript's
`k < 8u + 4 log_2(r+3) − 8`). -/
theorem companion_cycle_period_bit_bound (r : ℕ) (a : ℤ) (k L : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hL : r + 3 < 2 ^ L) :
    k < 8 * ((r + 8) / 9 - 1) + 4 * L :=
  companion_period_bit_bound k (cycleOddCount r a k) r ((r + 8) / 9) L hfreq
    (companion_rank_two_pow_bound r a k hr2 hr3 ha (by omega) hper hinj) hL

/-- **Conditional numerical corollary for a genuine primitive cycle**
(manuscript line 888). The product estimate is proved, not assumed. The
hypothesis `hperiod` is EXTERNAL: it encodes Hercher's Corollary 29 together
with Barina's verification (`s > 137500000000` odd states of the original
integer cycle and `53 k > 84 s`), is not verified in Lean, and must remain an
explicit hypothesis. `hfreq` is the manuscript's low-odd-frequency property
of the companion cycle, stated for its actual odd count. -/
theorem companion_cycle_denominator_gt_245b (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hperiod : 84 * 137500000000 < 53 * k) :
    245000000000 < r :=
  companion_denominator_gt_245b k (cycleOddCount r a k) r hfreq
    (companion_rank_two_pow_bound r a k hr2 hr3 ha (by omega) hper hinj) hperiod

/-- Variant of `companion_cycle_denominator_gt_245b` for a reduced fraction
`a/r` (manuscript line 869: "write the positive companion minimum as `a/r` in
lowest terms"): the hypothesis `3 ∤ r` is replaced by `gcd(a, r) = 1`, from
which it follows by `cycle_den_not_three_dvd`. `hperiod` is the imported
Hercher/Barina premise. -/
theorem companion_cycle_denominator_gt_245b_of_reduced (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hcop : Int.gcd a r = 1) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hperiod : 84 * 137500000000 < 53 * k) :
    245000000000 < r := by
  have h3 : ¬ (3 : ℤ) ∣ (r : ℤ) :=
    cycle_den_not_three_dvd r a (by omega) k (by omega) hper hcop
  exact companion_cycle_denominator_gt_245b r a k hr2 (by omega) ha hper hinj
    hfreq hperiod

/-! ## The original integer cycle: frequency and period premises

The manuscript applies `eq:companionperiod` to the companion of a
hypothetical positive integer cycle. The two inputs `8 t < 3 k` and
`53 k > 84 s` are derived here from the integer cycle itself (denominator
`1`), so that the only imported input left is Hercher's lower bound on the
number `s` of odd states. -/

/-- Parity-complementary orbit segments: the odd counts add up to the length
(manuscript line 869: `t = k − s`). -/
theorem complementary_cycleOddCount (q r x y : ℤ) (k : ℕ)
    (hcompl : ∀ i < k, scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2) :
    cycleOddCount q x k + cycleOddCount r y k = k := by
  have h : cycleOddTimes r y k =
      (range k).filter (fun i => ¬ scalarOrbit q x i % 2 = 1) := by
    unfold cycleOddTimes
    apply filter_congr
    intro i hi
    have := hcompl i (mem_range.mp hi)
    constructor <;> intro _ <;> omega
  unfold cycleOddCount
  rw [h]
  unfold cycleOddTimes
  rw [card_filter_add_card_filter_not, card_range]

/-- Multiplier bounds for an integer cycle of the shortened map (denominator
`1`) all of whose states are `≥ 32`, with `s` odd states in a period `k`:
`3^s ≤ 2^k` and `32^s · 2^k ≤ 97^s`, i.e. `3^s ≤ 2^k ≤ (3 + 1/32)^s`
(manuscript line 863, "the minimum hypothesis `m ≥ 32`"). Derived from
`cycle_odd_multiplier_identity`. -/
theorem integer_cycle_multiplier_bounds (n : ℤ) (k : ℕ)
    (hper : scalarOrbit 1 n k = n) (hmin : ∀ i < k, 32 ≤ scalarOrbit 1 n i) :
    3 ^ cycleOddCount 1 n k ≤ 2 ^ k ∧
      32 ^ cycleOddCount 1 n k * 2 ^ k ≤ 97 ^ cycleOddCount 1 n k := by
  have hpos : ∀ i ∈ cycleOddTimes 1 n k, 32 ≤ scalarOrbit 1 n i :=
    fun i hi => hmin i (mem_cycleOddTimes.mp hi).1
  have hid := cycle_odd_multiplier_identity 1 n (by norm_num) k hper
    (fun i hi => by have := hmin i hi; omega)
  have hP : 0 < ∏ i ∈ cycleOddTimes 1 n k, scalarOrbit 1 n i :=
    prod_pos (fun i hi => by have := hpos i hi; omega)
  have h3 : ∏ i ∈ cycleOddTimes 1 n k, (3 * scalarOrbit 1 n i) ≤
      ∏ i ∈ cycleOddTimes 1 n k, (3 * scalarOrbit 1 n i + 1) :=
    prod_le_prod₀ (fun i hi => by have := hpos i hi; omega)
      (fun i _ => by omega)
  have h97 : ∏ i ∈ cycleOddTimes 1 n k, (32 * (3 * scalarOrbit 1 n i + 1)) ≤
      ∏ i ∈ cycleOddTimes 1 n k, (97 * scalarOrbit 1 n i) :=
    prod_le_prod₀ (fun i hi => by have := hpos i hi; omega)
      (fun i hi => by have := hpos i hi; omega)
  rw [prod_mul_distrib, prod_const, ← hid] at h3
  rw [prod_mul_distrib, prod_const, prod_mul_distrib, prod_const, ← hid,
    ← mul_assoc] at h97
  have hc : cycleOddCount 1 n k = (cycleOddTimes 1 n k).card := rfl
  have a1 : (3 : ℤ) ^ cycleOddCount 1 n k ≤ 2 ^ k := by
    rw [hc]
    exact le_of_mul_le_mul_right h3 hP
  have a2 : (32 : ℤ) ^ cycleOddCount 1 n k * 2 ^ k ≤ 97 ^ cycleOddCount 1 n k := by
    rw [hc]
    exact le_of_mul_le_mul_right h97 hP
  exact ⟨by exact_mod_cast a1, by exact_mod_cast a2⟩

/-- Odd frequency of an integer cycle with all states `≥ 32`: `5 k < 8 s`
(manuscript line 863: "`(3+1/32)^5 < 2^8` implies `s > 5k/8`"). -/
theorem integer_cycle_frequency (n : ℤ) (k : ℕ) (hk : 0 < k)
    (hper : scalarOrbit 1 n k = n) (hmin : ∀ i < k, 32 ≤ scalarOrbit 1 n i) :
    5 * k < 8 * cycleOddCount 1 n k := by
  obtain ⟨_, h⟩ := integer_cycle_multiplier_bounds n k hper hmin
  have h0 : (32 : ℤ) ≤ n := hmin 0 hk
  have hs : cycleOddCount 1 n k ≠ 0 :=
    (cycleOddCount_pos 1 n k hk (by omega) hper).ne'
  generalize cycleOddCount 1 n k = s at h hs ⊢
  have h1 : (2 : ℕ) ^ ((5 * s + k) * 5) ≤ (97 ^ 5) ^ s := by
    calc (2 : ℕ) ^ ((5 * s + k) * 5) = (32 ^ s * 2 ^ k) ^ 5 := by
          rw [show (32 : ℕ) = 2 ^ 5 by norm_num, ← pow_mul, ← pow_add, ← pow_mul]
      _ ≤ (97 ^ s) ^ 5 := Nat.pow_le_pow_left h 5
      _ = (97 ^ 5) ^ s := by rw [← pow_mul, ← pow_mul, Nat.mul_comm]
  have h2 : ((97 : ℕ) ^ 5) ^ s < (2 ^ 33) ^ s :=
    Nat.pow_lt_pow_left (by norm_num) hs
  rw [← pow_mul 2 33 s] at h2
  have h3 := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).mp
    (lt_of_le_of_lt h1 h2)
  omega

/-- Period versus odd count of an integer cycle: `84 s < 53 k` (manuscript
line 888: "Since `3^53 > 2^84` and `2^k > 3^s`, one has `53k > 84s`"). The
hypothesis `≥ 32` is only used through positivity of the states. -/
theorem integer_cycle_period_lower (n : ℤ) (k : ℕ) (hk : 0 < k)
    (hper : scalarOrbit 1 n k = n) (hmin : ∀ i < k, 32 ≤ scalarOrbit 1 n i) :
    84 * cycleOddCount 1 n k < 53 * k := by
  obtain ⟨h, _⟩ := integer_cycle_multiplier_bounds n k hper hmin
  have h0 : (32 : ℤ) ≤ n := hmin 0 hk
  have hs : cycleOddCount 1 n k ≠ 0 :=
    (cycleOddCount_pos 1 n k hk (by omega) hper).ne'
  generalize cycleOddCount 1 n k = s at h hs ⊢
  have h1 : (2 : ℕ) ^ (84 * s) < 3 ^ (53 * s) := by
    rw [pow_mul, pow_mul]
    exact Nat.pow_lt_pow_left (by norm_num) hs
  have h2 : (3 : ℕ) ^ (53 * s) ≤ 2 ^ (53 * k) := by
    rw [Nat.mul_comm 53 s, Nat.mul_comm 53 k, pow_mul, pow_mul]
    exact Nat.pow_le_pow_left h 53
  exact (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).mp
    (lt_of_lt_of_le h1 h2)

/-- **The conditional corollary of manuscript line 888 with the frequency
and period premises derived, not assumed.** Let `n` be a periodic point of
the integer shortened map (`scalarOrbit 1`) of period `k` with all states
`≥ 32` (the manuscript's minimum hypothesis), and let `a/r` (`r` odd,
`3 ∤ r`, `a > 0`) be a period-`k` point of `T_r` with pairwise distinct
states whose first `k` parities are complementary to those of `n`. If the
integer cycle has more than `137500000000` odd states, then
`r > 245000000000`.

The ONLY imported (non-Lean) hypothesis is `hHercher`: it is the conclusion
of Hercher's
Corollary 29 combined with Barina's verification, is not verified in Lean,
and must remain an explicit hypothesis. All other hypotheses describe the
two cycles. Existence of the companion, its positivity, its primitivity and
`3 ∤ r` are assumed here as part of the description of the companion; they
are not derived from the integer cycle in this module. -/
theorem companion_denominator_gt_245b_of_integer_cycle (n : ℤ) (r : ℕ) (a : ℤ)
    (k : ℕ) (horig : scalarOrbit 1 n k = n)
    (hmin : ∀ i < k, 32 ≤ scalarOrbit 1 n i)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hcompl : ∀ i < k, scalarOrbit 1 n i % 2 ≠ scalarOrbit (r : ℤ) a i % 2)
    (hHercher : 137500000000 < cycleOddCount 1 n k) :
    245000000000 < r := by
  have hle := cycleOddCount_le 1 n k
  have hk : 0 < k := by omega
  have hsum := complementary_cycleOddCount 1 r n a k hcompl
  have hf := integer_cycle_frequency n k hk horig hmin
  have hp := integer_cycle_period_lower n k hk horig hmin
  exact companion_cycle_denominator_gt_245b r a k hr2 hr3 ha hper hinj
    (by omega) (by omega)

/-! ## Concrete instances: sharpness and necessity of primitivity -/

/-- Non-vacuity and sharpness: for `r = 5` the cycle `1 → 4 → 2 → 1`
(`k = 3`, `t = 1`, `u = 1`) satisfies all hypotheses of
`companion_rank_choose_bound`, and the bound is an equality `2^3 = 8`. -/
theorem companion_rank_instance :
    scalarOrbit 5 1 3 = 1 ∧
    (∀ i < 3, ∀ j < 3, scalarOrbit 5 1 i = scalarOrbit 5 1 j → i = j) ∧
    cycleOddCount 5 1 3 = 1 ∧
    2 ^ 3 = (5 + 3) * 3 ^ (cycleOddCount 5 1 3 - 1) *
      (cycleOddCount 5 1 3 - 1 + (5 + 8) / 9).choose (cycleOddCount 5 1 3 - 1) := by
  decide

/-- Primitivity cannot be dropped from `companion_rank_choose_bound`
(`eq:companionrank`): for `r = 5`, `a = 1` and the non-least period `k = 6`
(`t = 2`, `u = 1`) the point is periodic but `2^6 = 64 > 48`. -/
theorem companion_rank_fails_nonprimitive :
    scalarOrbit 5 1 6 = 1 ∧
    ¬ (2 ^ 6 ≤ (5 + 3) * 3 ^ (cycleOddCount 5 1 6 - 1) *
      (cycleOddCount 5 1 6 - 1 + (5 + 8) / 9).choose (cycleOddCount 5 1 6 - 1)) := by
  decide

/-- Primitivity cannot be dropped from `companion_cycle_period_power_bound`
(`eq:companionperiod`): for `r = 5`, `a = 1` and the non-least period
`k = 12` (`t = 4`, so `8t < 3k`) one has `2^12 = 4096 = (r+3)^4 2^{8(u-1)}`,
so the strict inequality fails. -/
theorem companion_period_fails_nonprimitive :
    scalarOrbit 5 1 12 = 1 ∧ 8 * cycleOddCount 5 1 12 < 3 * 12 ∧
    ¬ ((2 : ℕ) ^ 12 < (5 + 3) ^ 4 * 2 ^ (8 * ((5 + 8) / 9 - 1))) := by
  decide

#print axioms cycle_odd_multiplier_identity
#print axioms cycle_odd_state_not_three_dvd
#print axioms cycle_den_not_three_dvd
#print axioms coprime_six_rank
#print axioms coprime_six_rank_prod
#print axioms companion_rank_choose_bound
#print axioms companion_rank_two_pow_bound
#print axioms companion_cycle_period_power_bound
#print axioms companion_cycle_period_bit_bound
#print axioms companion_cycle_denominator_gt_245b
#print axioms companion_cycle_denominator_gt_245b_of_reduced
#print axioms companion_denominator_gt_245b_of_integer_cycle

end ColoredCarry
