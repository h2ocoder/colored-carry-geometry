import ColoredCarry.PrimeCuts
import ColoredCarry.Precision
import ColoredCarry.ParityTwoSided
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# The exact gap carry and the blind positions of a residue trace

Formalization of the elementary statements of Section "Prime observations of
individual branches" of `paper/colored_carry_geometry.tex`:

* equation `eq:gapcarry` (lines 2924–2930) in full, for every odd `Q`: with
  `z_i = 2 x_i + Q`, `d = j - i` and `s` the number of odd inputs among
  `x_i, …, x_{j-1}`,
  `2^d z_j = 3^s z_i + Q C_ij`, `2^d - 1 ≤ C_ij ≤ 3^d - 2^d`,
  together with `gcd(z_i, z_j) ∣ Q C_ij`, the bound `M ≤ Q (3^d - 2^d)` for a
  modulus blind twice, and the count of blind positions
  `b_M ≤ 1 + n log 3 / log (M / Q)`;
* the mismatch bound `m ≤ 2 D + b_M` (lines 2932–2936);
* Theorem `thm:blindtrace` (lines 2870–2875): for odd `M` and odd `Q`, exactly
  `2^{b_M}` parity words are compatible with a realized residue trace, each
  comes from one class modulo `M 2^n`, and a second coprime modulus resolves
  exactly `b_M - b_{M M'}` further bits.

Conventions. States are integers (signs are not restricted), the map is
`scalarStep q` with orbit `scalarOrbit q x i`, the gap is
`PrimeCuts.gap q x = 2 x + q`, and the odd count is `scalarOddCount q x d`
(`GlobalClock.lean`). Position `i` is *blind* for `M` when `M ∣ 2 x_i + q`.
The existing weaker forms are `PrimeCuts.affine` (no multiplier, no lower
bound), `PrimeCuts.common_bound` and `TraceRecovery.fiber_card` (upper bound,
`Q = 1`).
-/

namespace ColoredCarry.GapCarry
open Finset

local notation "gap" => PrimeCuts.gap

/-! ## The exact gap carry -/

/-- The gap carry `C_{0d}` of the orbit of `x`: `C_{00} = 0` and
`C_{0,d+1} = 3^{a_d} C_{0d} + 2^d` (manuscript line 2929). -/
def gapCarry (q x : ℤ) : ℕ → ℤ
  | 0 => 0
  | d+1 => (if scalarOrbit q x d % 2 = 0 then 1 else 3) * gapCarry q x d + 2^d

@[simp] theorem gapCarry_zero (q x : ℤ) : gapCarry q x 0 = 0 := rfl

theorem gapCarry_succ (q x : ℤ) (d : ℕ) :
    gapCarry q x (d+1) =
      (if scalarOrbit q x d % 2 = 0 then 1 else 3) * gapCarry q x d + 2^d := rfl

/-- The first carry is `1`, whatever the first input. -/
theorem gapCarry_one (q x : ℤ) : gapCarry q x 1 = 1 := by
  simp [gapCarry_succ]

/-- **Exact gap carry** (manuscript `eq:gapcarry`, first part, with `i = 0`):
`2^d z_d = 3^s z_0 + Q C_{0d}`, where `s` is the number of odd inputs among the
first `d`. -/
theorem gap_carry_exact (q x : ℤ) (hq : q % 2 = 1) (d : ℕ) :
    2^d * gap q (scalarOrbit q x d) =
      3^(scalarOddCount q x d) * gap q x + q * gapCarry q x d := by
  induction d with
  | zero => simp [scalarOrbit, scalarOddCount]
  | succ d ih =>
    have hstep := PrimeCuts.gap_step q (scalarOrbit q x d) hq
    have hs : scalarOrbit q x (d+1) = scalarStep q (scalarOrbit q x d) := rfl
    rw [hs, pow_succ, mul_assoc, hstep, gapCarry_succ]
    by_cases he : scalarOrbit q x d % 2 = 0
    · have hc : scalarOddCount q x (d+1) = scalarOddCount q x d := by
        simp [scalarOddCount, he]
      rw [hc]
      simp only [he, ↓reduceIte]
      linear_combination ih
    · have hc : scalarOddCount q x (d+1) = scalarOddCount q x d + 1 := by
        simp [scalarOddCount, he]
      rw [hc]
      simp only [he, ↓reduceIte]
      linear_combination 3 * ih

/-- Lower bound of `eq:gapcarry`: `2^d - 1 ≤ C_{0d}`. -/
theorem gapCarry_lower (q x : ℤ) (d : ℕ) : 2^d - 1 ≤ gapCarry q x d := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [gapCarry_succ, pow_succ]
    have h2 : (1:ℤ) ≤ 2^d := one_le_pow₀ (by norm_num)
    split_ifs <;> nlinarith

/-- Upper bound of `eq:gapcarry`: `C_{0d} ≤ 3^d - 2^d`. -/
theorem gapCarry_upper (q x : ℤ) (d : ℕ) : gapCarry q x d ≤ 3^d - 2^d := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [gapCarry_succ, pow_succ, pow_succ]
    have h0 : 0 ≤ gapCarry q x d := by
      have := gapCarry_lower q x d
      have h2 : (1:ℤ) ≤ 2^d := one_le_pow₀ (by norm_num)
      omega
    split_ifs <;> nlinarith

theorem gapCarry_nonneg (q x : ℤ) (d : ℕ) : 0 ≤ gapCarry q x d := by
  have := gapCarry_lower q x d
  have h2 : (1:ℤ) ≤ 2^d := one_le_pow₀ (by norm_num)
  omega

/-- The carry is positive after at least one step, "even for pure halving"
(manuscript line 2929). -/
theorem gapCarry_pos (q x : ℤ) {d : ℕ} (hd : 0 < d) : 0 < gapCarry q x d := by
  have := gapCarry_lower q x d
  have h2 : (2:ℤ) ≤ 2^d := by
    calc (2:ℤ) = 2^1 := by norm_num
      _ ≤ 2^d := pow_le_pow_right₀ (by norm_num) hd
  omega

/-- The lower bound is attained when all inputs after the first are even. -/
theorem gapCarry_eq_lower (q x : ℤ) (d : ℕ)
    (h : ∀ i, 0 < i → i < d → scalarOrbit q x i % 2 = 0) :
    gapCarry q x d = 2^d - 1 := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [gapCarry_succ, pow_succ]
    rcases Nat.eq_zero_or_pos d with h0 | h0
    · subst h0; simp
    · have he := h d h0 (by omega)
      rw [ih (fun i hi hid => h i hi (by omega))]
      simp only [he, ↓reduceIte]
      ring

/-- The upper bound is attained when all inputs after the first are odd. -/
theorem gapCarry_eq_upper (q x : ℤ) (d : ℕ)
    (h : ∀ i, 0 < i → i < d → scalarOrbit q x i % 2 = 1) :
    gapCarry q x d = 3^d - 2^d := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [gapCarry_succ, pow_succ, pow_succ]
    rcases Nat.eq_zero_or_pos d with h0 | h0
    · subst h0; simp
    · have ho := h d h0 (by omega)
      have hne : ¬ scalarOrbit q x d % 2 = 0 := by omega
      rw [ih (fun i hi hid => h i hi (by omega))]
      simp only [hne, ↓reduceIte]
      ring

/-- The odd count over a later stretch. -/
theorem scalarOddCount_add (q x : ℤ) (i k : ℕ) :
    scalarOddCount q x (i+k) =
      scalarOddCount q x i + scalarOddCount q (scalarOrbit q x i) k := by
  induction k with
  | zero => simp [scalarOddCount]
  | succ k ih =>
    rw [← Nat.add_assoc]
    simp only [scalarOddCount, ih, scalarOrbit_add]
    omega

/-- **Exact gap carry between two times** (manuscript `eq:gapcarry`): for
`i ≤ j`, with `d = j - i` and `s` the odd count on `[i, j)`,
`2^d z_j = 3^s z_i + Q C_ij`, where `C_ij` is the gap carry of the orbit
started at `x_i`. -/
theorem gap_carry_between (q x : ℤ) (hq : q % 2 = 1) {i j : ℕ} (hij : i ≤ j) :
    2^(j-i) * gap q (scalarOrbit q x j) =
      3^(scalarOddCount q x j - scalarOddCount q x i) * gap q (scalarOrbit q x i)
        + q * gapCarry q (scalarOrbit q x i) (j-i) := by
  have h := gap_carry_exact q (scalarOrbit q x i) hq (j-i)
  rw [scalarOrbit_add, Nat.add_sub_cancel' hij] at h
  have hc := scalarOddCount_add q x i (j-i)
  rw [Nat.add_sub_cancel' hij] at hc
  rw [hc, Nat.add_sub_cancel_left]
  exact h

/-- Bounds of `eq:gapcarry` between two times. -/
theorem gapCarry_between_bounds (q x : ℤ) (i j : ℕ) :
    2^(j-i) - 1 ≤ gapCarry q (scalarOrbit q x i) (j-i) ∧
      gapCarry q (scalarOrbit q x i) (j-i) ≤ 3^(j-i) - 2^(j-i) :=
  ⟨gapCarry_lower _ _ _, gapCarry_upper _ _ _⟩

/-- A common divisor of two gaps divides `Q C_ij` (manuscript line 2930,
"`gcd(z_i, z_j) ∣ Q C_ij`"). -/
theorem dvd_carry_of_dvd_gaps (q x M : ℤ) (hq : q % 2 = 1) {i j : ℕ} (hij : i ≤ j)
    (hi : M ∣ gap q (scalarOrbit q x i)) (hj : M ∣ gap q (scalarOrbit q x j)) :
    M ∣ q * gapCarry q (scalarOrbit q x i) (j-i) := by
  have h := gap_carry_between q x hq hij
  have h' : q * gapCarry q (scalarOrbit q x i) (j-i) =
      2^(j-i) * gap q (scalarOrbit q x j) -
        3^(scalarOddCount q x j - scalarOddCount q x i) * gap q (scalarOrbit q x i) := by
    linear_combination -h
  rw [h']
  exact dvd_sub (dvd_mul_of_dvd_right hj _) (dvd_mul_of_dvd_right hi _)

/-- `gcd(z_i, z_j) ∣ Q C_ij` (manuscript line 2930). -/
theorem gcd_gaps_dvd (q x : ℤ) (hq : q % 2 = 1) {i j : ℕ} (hij : i ≤ j) :
    ((Int.gcd (gap q (scalarOrbit q x i)) (gap q (scalarOrbit q x j)) : ℕ) : ℤ) ∣
      q * gapCarry q (scalarOrbit q x i) (j-i) :=
  dvd_carry_of_dvd_gaps q x _ hq hij (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)

/-- The right side `Q C_ij` is nonzero for `i < j` (manuscript: "a nonzero
right side even for pure halving"). -/
theorem carry_ne_zero (q x : ℤ) (hq : q % 2 = 1) {i j : ℕ} (hij : i < j) :
    q * gapCarry q (scalarOrbit q x i) (j-i) ≠ 0 := by
  have h1 : q ≠ 0 := by rintro rfl; simp at hq
  have h2 := gapCarry_pos q (scalarOrbit q x i) (show 0 < j - i by omega)
  exact mul_ne_zero h1 h2.ne'

/-- **A modulus blind twice** (manuscript line 2930): if `M` divides `z_i` and
`z_j` with `i < j`, then `M ≤ Q (3^d - 2^d)`, `d = j - i`. -/
theorem blind_twice (q x M : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) {i j : ℕ} (hij : i < j)
    (hi : M ∣ gap q (scalarOrbit q x i)) (hj : M ∣ gap q (scalarOrbit q x j)) :
    M ≤ q * (3^(j-i) - 2^(j-i)) := by
  have hd := dvd_carry_of_dvd_gaps q x M hq hij.le hi hj
  have hc := gapCarry_pos q (scalarOrbit q x i) (show 0 < j - i by omega)
  have hle := Int.le_of_dvd (mul_pos hpos hc) hd
  exact hle.trans (mul_le_mul_of_nonneg_left (gapCarry_upper _ _ _) hpos.le)

/-- If the modulus is coprime to `Q`, it divides the carry itself and is at
most `3^d - 2^d`; in particular a residue with `M > 3^d` cannot be blind twice
within `d` steps (used at manuscript line 2896, "`u_j = 0` for `1 ≤ j ≤ d`,
since `Q` is invertible"). -/
theorem blind_twice_coprime (q x M : ℤ) (hq : q % 2 = 1) (hM : IsCoprime M q)
    {i j : ℕ} (hij : i < j)
    (hi : M ∣ gap q (scalarOrbit q x i)) (hj : M ∣ gap q (scalarOrbit q x j)) :
    M ∣ gapCarry q (scalarOrbit q x i) (j-i) ∧ M ≤ 3^(j-i) - 2^(j-i) := by
  have hd := dvd_carry_of_dvd_gaps q x M hq hij.le hi hj
  have hdc : M ∣ gapCarry q (scalarOrbit q x i) (j-i) := hM.dvd_of_dvd_mul_left hd
  have hc := gapCarry_pos q (scalarOrbit q x i) (show 0 < j - i by omega)
  exact ⟨hdc, (Int.le_of_dvd hc hdc).trans (gapCarry_upper _ _ _)⟩

/-! ## The number of blind positions -/

/-- The blind positions of the modulus `M` among the first `n` inputs of the
orbit of `x` (manuscript line 2866: `M ∣ z_i`). -/
def blindSet (M q x : ℤ) (n : ℕ) : Finset ℕ :=
  (range n).filter fun i => M ∣ gap q (scalarOrbit q x i)

theorem mem_blindSet {M q x : ℤ} {n i : ℕ} :
    i ∈ blindSet M q x n ↔ i < n ∧ M ∣ gap q (scalarOrbit q x i) := by
  simp [blindSet]

/-- A set of naturals in which any two elements `i < j` satisfy
`M ≤ K 3^{j-i}` and which lies below `m` satisfies
`M^{#S - 1} ≤ K^{#S - 1} 3^m`. -/
private theorem spaced_card_bound (M K : ℤ) (hM : 0 ≤ M) (hK : 0 ≤ K) (S : Finset ℕ) :
    (∀ i ∈ S, ∀ j ∈ S, i < j → M ≤ K * 3^(j-i)) →
    ∀ m : ℕ, (∀ i ∈ S, i ≤ m) → M^(S.card - 1) ≤ K^(S.card - 1) * 3^m := by
  induction S using Finset.induction_on_max with
  | empty =>
    intro _ m _
    simp only [card_empty, Nat.zero_sub, pow_zero, one_mul]
    exact one_le_pow₀ (by norm_num)
  | insert a S ha ih =>
    intro hsp m hm
    have haS : a ∉ S := fun h => lt_irrefl a (ha a h)
    rw [card_insert_of_notMem haS, Nat.add_sub_cancel]
    rcases S.eq_empty_or_nonempty with he | hne
    · subst he
      simp only [card_empty, pow_zero, one_mul]
      exact one_le_pow₀ (by norm_num)
    · have hl : S.max' hne ∈ S := max'_mem S hne
      have hla : S.max' hne < a := ha _ hl
      have h1 := ih (fun i hi j hj hij =>
        hsp i (mem_insert_of_mem hi) j (mem_insert_of_mem hj) hij) (S.max' hne)
        (fun i hi => le_max' S i hi)
      have h2 := hsp _ (mem_insert_of_mem hl) a (mem_insert_self a S) hla
      have hcard : S.card = (S.card - 1) + 1 := by
        have := card_pos.mpr hne; omega
      have ham : a ≤ m := hm a (mem_insert_self a S)
      have h3 : (3:ℤ)^(S.max' hne) * 3^(a - S.max' hne) ≤ 3^m := by
        rw [← pow_add]
        exact pow_le_pow_right₀ (by norm_num) (by omega)
      calc M^S.card = M^(S.card - 1) * M := by rw [← pow_succ, ← hcard]
        _ ≤ (K^(S.card - 1) * 3^(S.max' hne)) * (K * 3^(a - S.max' hne)) :=
          mul_le_mul h1 h2 hM (by positivity)
        _ = K^((S.card - 1) + 1) * (3^(S.max' hne) * 3^(a - S.max' hne)) := by ring
        _ = K^S.card * (3^(S.max' hne) * 3^(a - S.max' hne)) := by rw [← hcard]
        _ ≤ K^S.card * 3^m := mul_le_mul_of_nonneg_left h3 (by positivity)

/-- **Count of blind positions, multiplicative form** (manuscript line 2930):
with `b = b_M` blind positions among `n ≥ 1` inputs,
`M^{b-1} ≤ Q^{b-1} 3^{n-1}`. -/
theorem blind_count_pow (q x M : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (hM : 0 ≤ M)
    (n : ℕ) :
    M^((blindSet M q x n).card - 1) ≤ q^((blindSet M q x n).card - 1) * 3^(n-1) := by
  apply spaced_card_bound M q hM hpos.le
  · intro i hi j hj hij
    have h := blind_twice q x M hq hpos hij (mem_blindSet.mp hi).2 (mem_blindSet.mp hj).2
    have h2 : (0:ℤ) ≤ 2^(j-i) := by positivity
    nlinarith
  · intro i hi
    have := (mem_blindSet.mp hi).1
    omega

/-- **Count of blind positions** (manuscript line 2930): for `M > Q`,
`b_M ≤ 1 + n log 3 / log (M / Q)`. -/
theorem blind_count_log (q x M : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (hMq : q < M)
    (n : ℕ) :
    ((blindSet M q x n).card : ℝ) ≤
      1 + (n : ℝ) * Real.log 3 / Real.log ((M : ℝ) / (q : ℝ)) := by
  set b := (blindSet M q x n).card with hb
  have hq' : (0:ℝ) < q := by exact_mod_cast hpos
  have hM' : (0:ℝ) < M := by exact_mod_cast hpos.trans hMq
  have hlog : 0 < Real.log ((M : ℝ) / (q : ℝ)) := by
    apply Real.log_pos
    rw [lt_div_iff₀ hq']
    simpa using (show (q:ℝ) < M by exact_mod_cast hMq)
  rcases Nat.eq_zero_or_pos b with h0 | h0
  · rw [h0]
    have : 0 ≤ (n : ℝ) * Real.log 3 / Real.log ((M : ℝ) / (q : ℝ)) :=
      div_nonneg (mul_nonneg (Nat.cast_nonneg n) (Real.log_nonneg (by norm_num))) hlog.le
    simp only [Nat.cast_zero]
    linarith
  · have hpow := blind_count_pow q x M hq hpos (hpos.trans hMq).le n
    rw [← hb] at hpow
    have hpowR : (M:ℝ)^(b-1) ≤ (q:ℝ)^(b-1) * 3^(n-1) := by exact_mod_cast hpow
    have hl := Real.log_le_log (by positivity) hpowR
    rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow,
      Real.log_pow] at hl
    have hdiv : Real.log ((M : ℝ) / (q : ℝ)) = Real.log M - Real.log q :=
      Real.log_div hM'.ne' hq'.ne'
    have hb1 : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by
      rw [Nat.cast_sub h0]; simp
    have hn1 : ((n - 1 : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast Nat.sub_le n 1
    have hlog3 : 0 ≤ Real.log 3 := Real.log_nonneg (by norm_num)
    have key : ((b : ℝ) - 1) * Real.log ((M : ℝ) / (q : ℝ)) ≤ (n : ℝ) * Real.log 3 := by
      rw [hdiv, ← hb1]
      nlinarith [mul_le_mul_of_nonneg_right hn1 hlog3]
    have : (b : ℝ) - 1 ≤ (n : ℝ) * Real.log 3 / Real.log ((M : ℝ) / (q : ℝ)) := by
      rw [le_div_iff₀ hlog]
      exact key
    linarith

/-! ## Parity mismatches and residue differences -/

/-- **`m ≤ 2 D + b_M`** (manuscript lines 2932–2936). Compare the first `n`
inputs of two orbits. `m` counts positions with different parities, `D` counts
the positions among the `n + 1` states (endpoints included) whose residues
modulo `M` differ, and `b_M` counts blind positions of the first orbit.
No hypothesis on `M` is needed. -/
theorem parity_mismatch_bound (q M x y : ℤ) (hq : q % 2 = 1) (n : ℕ) :
    ((range n).filter fun i => scalarOrbit q x i % 2 ≠ scalarOrbit q y i % 2).card ≤
      2 * ((range (n+1)).filter fun i => ¬ M ∣ scalarOrbit q x i - scalarOrbit q y i).card
        + (blindSet M q x n).card := by
  set P := (range n).filter fun i => scalarOrbit q x i % 2 ≠ scalarOrbit q y i % 2 with hP
  set R := (range (n+1)).filter fun i => ¬ M ∣ scalarOrbit q x i - scalarOrbit q y i with hR
  have hsub : P ⊆ (R ∪ R.image Nat.pred) ∪ blindSet M q x n := by
    intro i hi
    rw [hP, mem_filter, mem_range] at hi
    obtain ⟨hin, hpar⟩ := hi
    by_cases h0 : M ∣ scalarOrbit q x i - scalarOrbit q y i
    · by_cases h1 : M ∣ scalarOrbit q x (i+1) - scalarOrbit q y (i+1)
      · apply mem_union_right
        rw [mem_blindSet]
        exact ⟨hin, PrimeCuts.hidden q _ _ M hq hpar h0 h1⟩
      · apply mem_union_left
        apply mem_union_right
        rw [mem_image]
        refine ⟨i+1, ?_, rfl⟩
        rw [hR, mem_filter, mem_range]
        exact ⟨by omega, h1⟩
    · apply mem_union_left
      apply mem_union_left
      rw [hR, mem_filter, mem_range]
      exact ⟨by omega, h0⟩
  calc P.card ≤ ((R ∪ R.image Nat.pred) ∪ blindSet M q x n).card := card_le_card hsub
    _ ≤ (R ∪ R.image Nat.pred).card + (blindSet M q x n).card := card_union_le _ _
    _ ≤ (R.card + (R.image Nat.pred).card) + (blindSet M q x n).card :=
      Nat.add_le_add_right (card_union_le _ _) _
    _ ≤ (R.card + R.card) + (blindSet M q x n).card :=
      Nat.add_le_add_right (Nat.add_le_add_left card_image_le _) _
    _ = 2 * R.card + (blindSet M q x n).card := by ring

/-! ## The blind-trace theorem (`thm:blindtrace`) -/

/-- `x` has the same residue trace modulo `M` as `z` through time `n`, the
endpoint included (manuscript line 2871: "a realized trace
`(x_i mod M)_{0 ≤ i ≤ n}`"). -/
def SameTrace (q M x z : ℤ) (n : ℕ) : Prop :=
  ∀ i ≤ n, M ∣ scalarOrbit q x i - scalarOrbit q z i

instance (q M x z : ℤ) (n : ℕ) : Decidable (SameTrace q M x z n) := by
  unfold SameTrace; infer_instance

/-- One step: from equal residues modulo an odd `M`, the next residues are
equal as soon as the parities agree or the position is blind. -/
theorem step_congr (q M u v : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1)
    (h : M ∣ u - v) (hb : u % 2 = v % 2 ∨ M ∣ gap q v) :
    M ∣ scalarStep q u - scalarStep q v := by
  have hcop : IsCoprime M 2 := ⟨1, -(M/2), by omega⟩
  have h2 : M ∣ 2 * (scalarStep q u - scalarStep q v) := by
    by_cases hu : u % 2 = 0 <;> by_cases hv : v % 2 = 0
    · have e : 2 * (scalarStep q u - scalarStep q v) = u - v := by
        unfold scalarStep; simp only [hu, hv, ↓reduceIte]; omega
      rw [e]; exact h
    · have hb' : M ∣ gap q v := by
        rcases hb with hb | hb
        · omega
        · exact hb
      have e : 2 * (scalarStep q u - scalarStep q v) = (u - v) - gap q v := by
        unfold scalarStep PrimeCuts.gap; simp only [hu, hv, ↓reduceIte]; omega
      rw [e]; exact dvd_sub h hb'
    · have hb' : M ∣ gap q v := by
        rcases hb with hb | hb
        · omega
        · exact hb
      have e : 2 * (scalarStep q u - scalarStep q v) = 3 * (u - v) + gap q v := by
        unfold scalarStep PrimeCuts.gap; simp only [hu, hv, ↓reduceIte]; omega
      rw [e]; exact dvd_add (dvd_mul_of_dvd_right h _) hb'
    · have e : 2 * (scalarStep q u - scalarStep q v) = 3 * (u - v) := by
        unfold scalarStep; simp only [hu, hv, ↓reduceIte]; omega
      rw [e]; exact dvd_mul_of_dvd_right h _
  exact hcop.dvd_of_dvd_mul_left h2

/-- **Characterization of equal traces** (the proof of `thm:blindtrace`): for
odd `M` and odd `Q`, `x` has the trace of `z` through time `n` exactly when
the initial residues agree and, at every input position `i < n`, the parities
agree or the position is blind. -/
theorem sameTrace_iff (q M x z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ) :
    SameTrace q M x z n ↔ M ∣ x - z ∧ ∀ i < n,
      (scalarOrbit q x i % 2 = scalarOrbit q z i % 2 ∨ M ∣ gap q (scalarOrbit q z i)) := by
  induction n with
  | zero =>
    constructor
    · intro h
      exact ⟨h 0 le_rfl, fun i hi => absurd hi (Nat.not_lt_zero i)⟩
    · rintro ⟨h, -⟩ i hi
      obtain rfl : i = 0 := by omega
      exact h
  | succ n ih =>
    constructor
    · intro h
      have hn : SameTrace q M x z n := fun i hi => h i (by omega)
      obtain ⟨h0, hrest⟩ := ih.mp hn
      refine ⟨h0, fun i hi => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact hrest i hlt
      · by_cases hp : scalarOrbit q x i % 2 = scalarOrbit q z i % 2
        · exact Or.inl hp
        · right
          have hx := PrimeCuts.hidden q _ _ M hq hp (h i (by omega)) (h (i+1) le_rfl)
          have e : gap q (scalarOrbit q z i) = gap q (scalarOrbit q x i) -
              2 * (scalarOrbit q x i - scalarOrbit q z i) := by
            unfold PrimeCuts.gap; ring
          rw [e]
          exact dvd_sub hx (dvd_mul_of_dvd_right (h i (by omega)) _)
    · rintro ⟨h0, hrest⟩
      have hn : SameTrace q M x z n := ih.mpr ⟨h0, fun i hi => hrest i (by omega)⟩
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.mp (Nat.lt_succ_of_le hi) with hlt | rfl
      · exact hn i (by omega)
      · exact step_congr q M _ _ hq hM (hn n le_rfl) (hrest n (by omega))

private theorem parity_eq_of_word_eq {q : ℤ} {n : ℕ} {x z : ℤ} {i : Fin n}
    (h : parityWord q n x i = parityWord q n z i) :
    scalarOrbit q x i % 2 = scalarOrbit q z i % 2 := by
  simp only [parityWord, decide_eq_decide] at h
  by_cases hx : scalarOrbit q x i % 2 = 1
  · rw [hx, h.mp hx]
  · have hz : ¬ scalarOrbit q z i % 2 = 1 := fun hz => hx (h.mpr hz)
    omega

private theorem word_eq_of_parity_eq {q : ℤ} {n : ℕ} {x z : ℤ} {i : Fin n}
    (h : scalarOrbit q x i % 2 = scalarOrbit q z i % 2) :
    parityWord q n x i = parityWord q n z i := by
  simp only [parityWord, h]

/-- A parity word of length `n` is *compatible* with the trace of `z` modulo
`M` when some integer has that trace and that parity word (manuscript line
2872). -/
def Compatible (q M z : ℤ) (n : ℕ) (w : Fin n → Bool) : Prop :=
  ∃ x : ℤ, SameTrace q M x z n ∧ parityWord q n x = w

/-- The parity word of `z` itself is compatible with its trace. -/
theorem compatible_self (q M z : ℤ) (n : ℕ) : Compatible q M z n (parityWord q n z) :=
  ⟨z, fun _ _ => by simp, rfl⟩

/-- **The compatible words** (`thm:blindtrace`): a word is compatible with the
trace of `z` exactly when it agrees with the parity word of `z` at every
position that is not blind. The choices at blind positions are free and
independent. -/
theorem compatible_iff (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ)
    (w : Fin n → Bool) :
    Compatible q M z n w ↔
      ∀ i : Fin n, (w i = parityWord q n z i ∨ M ∣ gap q (scalarOrbit q z i)) := by
  constructor
  · rintro ⟨x, hx, rfl⟩ i
    rcases ((sameTrace_iff q M x z hq hM n).mp hx).2 i i.isLt with h | h
    · exact Or.inl (word_eq_of_parity_eq h)
    · exact Or.inr h
  · intro h
    obtain ⟨c, hc⟩ := (parityWord_residue_bijective q hq n).2 w
    have hcop : IsCoprime M ((2:ℤ)^n) := IsCoprime.pow_right ⟨1, -(M/2), by omega⟩
    obtain ⟨a, b, hab⟩ := hcop
    refine ⟨z + a * M * ((c.val : ℤ) - z), ?_, ?_⟩
    · have hword : parityWord q n (z + a * M * ((c.val : ℤ) - z)) = w := by
        rw [← hc]
        apply (parityWord_eq_iff q hq n _ _).mpr
        refine ⟨b * (z - (c.val : ℤ)), ?_⟩
        linear_combination (-(z - (c.val : ℤ))) * hab
      rw [sameTrace_iff q M _ z hq hM n]
      refine ⟨⟨a * ((c.val : ℤ) - z), by ring⟩, fun i hi => ?_⟩
      rcases h ⟨i, hi⟩ with hw | hb
      · left
        have := congrFun hword ⟨i, hi⟩
        exact parity_eq_of_word_eq (i := ⟨i, hi⟩) (this.trans hw)
      · exact Or.inr hb
    · rw [← hc]
      apply (parityWord_eq_iff q hq n _ _).mpr
      refine ⟨b * (z - (c.val : ℤ)), ?_⟩
      linear_combination (-(z - (c.val : ℤ))) * hab

/-- The blind positions as a set of indices of the word. -/
def blindFin (M q z : ℤ) (n : ℕ) : Finset (Fin n) :=
  univ.filter fun i => M ∣ gap q (scalarOrbit q z i)

theorem mem_blindFin {M q z : ℤ} {n : ℕ} {i : Fin n} :
    i ∈ blindFin M q z n ↔ M ∣ gap q (scalarOrbit q z i) := by
  simp [blindFin]

theorem card_blindFin (M q z : ℤ) (n : ℕ) :
    (blindFin M q z n).card = (blindSet M q z n).card := by
  have h : blindSet M q z n = (blindFin M q z n).map Fin.valEmbedding := by
    ext i
    simp only [mem_blindSet, mem_map, mem_blindFin, Fin.valEmbedding_apply]
    constructor
    · rintro ⟨hi, hd⟩
      exact ⟨⟨i, hi⟩, hd, rfl⟩
    · rintro ⟨a, hd, rfl⟩
      exact ⟨a.isLt, hd⟩
  rw [h, card_map]

/-- **Theorem `thm:blindtrace`, first sentence**: for odd `M` and odd `Q`, if
`b_M` of the `n` input positions are blind, exactly `2^{b_M}` parity words are
compatible with the trace. -/
theorem compatible_card (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ) :
    Nat.card {w : Fin n → Bool // Compatible q M z n w} = 2 ^ (blindSet M q z n).card := by
  classical
  let t : Fin n → Finset Bool := fun i =>
    if i ∈ blindFin M q z n then univ else {parityWord q n z i}
  have hmem : ∀ w : Fin n → Bool, Compatible q M z n w ↔ w ∈ Fintype.piFinset t := by
    intro w
    rw [compatible_iff q M z hq hM n w, Fintype.mem_piFinset]
    refine forall_congr' fun i => ?_
    by_cases hb : i ∈ blindFin M q z n
    · have hd : M ∣ gap q (scalarOrbit q z i) := mem_blindFin.mp hb
      simp [t, hb, hd]
    · have hd : ¬ M ∣ gap q (scalarOrbit q z i) := fun h => hb (mem_blindFin.mpr h)
      simp [t, hb, hd]
  have hcard : ∀ i, (t i).card = if i ∈ blindFin M q z n then 2 else 1 := by
    intro i
    by_cases hb : i ∈ blindFin M q z n <;> simp [t, hb]
  rw [Nat.card_congr (Equiv.subtypeEquivRight hmem), Nat.card_eq_fintype_card,
    Fintype.card_coe, Fintype.card_piFinset, ← card_blindFin]
  simp only [hcard]
  rw [prod_ite_mem, univ_inter, prod_const]

/-- **`thm:blindtrace`, second sentence** ("each comes from one class modulo
`M 2^n`"), uniqueness: two integers with the trace of `z` and the same parity
word are congruent modulo `M 2^n`. -/
theorem compatible_class_unique (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ)
    {x y : ℤ} (hx : SameTrace q M x z n) (hy : SameTrace q M y z n)
    (hw : parityWord q n x = parityWord q n y) : M * 2^n ∣ x - y := by
  have hcop : IsCoprime M ((2:ℤ)^n) := IsCoprime.pow_right ⟨1, -(M/2), by omega⟩
  have h1 : M ∣ x - y := by
    have e : x - y = (x - z) - (y - z) := by ring
    rw [e]
    exact dvd_sub (hx 0 (Nat.zero_le n)) (hy 0 (Nat.zero_le n))
  exact hcop.mul_dvd h1 ((parityWord_eq_iff q hq n x y).mp hw)

/-- **`thm:blindtrace`, second sentence**, existence: every integer in the
class modulo `M 2^n` of an integer with the trace of `z` has the same trace
and the same parity word. -/
theorem sameTrace_of_class (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ)
    {x y : ℤ} (hx : SameTrace q M x z n) (hd : M * 2^n ∣ y - x) :
    SameTrace q M y z n ∧ parityWord q n y = parityWord q n x := by
  have hword : parityWord q n y = parityWord q n x :=
    (parityWord_eq_iff q hq n y x).mpr (dvd_of_mul_left_dvd hd)
  refine ⟨?_, hword⟩
  obtain ⟨h0, hrest⟩ := (sameTrace_iff q M x z hq hM n).mp hx
  rw [sameTrace_iff q M y z hq hM n]
  refine ⟨?_, fun i hi => ?_⟩
  · have e : y - z = (y - x) + (x - z) := by ring
    rw [e]
    exact dvd_add (dvd_of_mul_right_dvd hd) h0
  · have hp : scalarOrbit q y i % 2 = scalarOrbit q x i % 2 :=
      parity_eq_of_word_eq (i := ⟨i, hi⟩) (congrFun hword ⟨i, hi⟩)
    rcases hrest i hi with h | h
    · exact Or.inl (hp.trans h)
    · exact Or.inr h

/-- The manuscript works with positive integers: every compatible word is
realized by a positive integer with the trace of `z` (any `M ≠ 0`). -/
theorem compatible_pos_witness (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ)
    (w : Fin n → Bool) (h : Compatible q M z n w) :
    ∃ x : ℤ, 0 < x ∧ SameTrace q M x z n ∧ parityWord q n x = w := by
  obtain ⟨x, hx, hw⟩ := h
  have hne : M * 2^n ≠ 0 := by
    have hM0 : M ≠ 0 := by rintro rfl; simp at hM
    exact mul_ne_zero hM0 (by positivity)
  have habs : (1:ℤ) ≤ |M * 2^n| := Int.one_le_abs hne
  have hd : M * 2^n ∣ (x + (|x| + 1) * |M * 2^n|) - x := by
    rw [add_sub_cancel_left]
    exact dvd_mul_of_dvd_right ((dvd_abs _ _).mpr dvd_rfl) _
  obtain ⟨ht, hw'⟩ := sameTrace_of_class q M z hq hM n hx hd
  refine ⟨x + (|x| + 1) * |M * 2^n|, ?_, ht, hw'.trans hw⟩
  have h1 : (|x| + 1) * 1 ≤ (|x| + 1) * |M * 2^n| :=
    mul_le_mul_of_nonneg_left habs (by positivity)
  have h2 := neg_abs_le x
  linarith

/-- **Exact fiber count** (the equality version of `TraceRecovery.fiber_card`,
for every odd `Q`): in a complete residue system modulo `M 2^n`, exactly
`2^{b_M}` integers have the trace of `z` through time `n`. -/
theorem fiber_card_eq (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (hpos : 0 < M) (n : ℕ) :
    ((Ico (0:ℤ) (M * 2^n)).filter fun x => SameTrace q M x z n).card =
      2 ^ (blindSet M q z n).card := by
  classical
  have hmod : (0:ℤ) < M * 2^n := mul_pos hpos (by positivity)
  set F := (Ico (0:ℤ) (M * 2^n)).filter fun x => SameTrace q M x z n with hF
  have hinj : Set.InjOn (parityWord q n) (F : Set ℤ) := by
    intro x hx y hy hxy
    rw [mem_coe, hF, mem_filter, mem_Ico] at hx hy
    have hd := compatible_class_unique q M z hq hM n hx.2 hy.2 hxy
    obtain ⟨k, hk⟩ := hd
    have hk0 : k = 0 := by
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have : M * 2^n * k ≤ M * 2^n * (-1) :=
          mul_le_mul_of_nonneg_left (by omega) hmod.le
        nlinarith [hx.1, hy.1]
      · have : M * 2^n * 1 ≤ M * 2^n * k :=
          mul_le_mul_of_nonneg_left (by omega) hmod.le
        nlinarith [hx.1, hy.1]
    rw [hk0, mul_zero] at hk
    omega
  have himg : F.image (parityWord q n) = univ.filter (Compatible q M z n) := by
    ext w
    simp only [mem_image, mem_filter, mem_univ, true_and]
    constructor
    · rintro ⟨x, hx, rfl⟩
      rw [hF, mem_filter] at hx
      exact ⟨x, hx.2, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      have hd : M * 2^n ∣ x % (M * 2^n) - x := by
        refine ⟨-(x / (M * 2^n)), ?_⟩
        have := Int.emod_add_mul_ediv x (M * 2^n)
        linear_combination this
      obtain ⟨ht, hw⟩ := sameTrace_of_class q M z hq hM n hx hd
      refine ⟨x % (M * 2^n), ?_, hw⟩
      rw [hF, mem_filter, mem_Ico]
      exact ⟨⟨Int.emod_nonneg _ hmod.ne', Int.emod_lt_of_pos _ hmod⟩, ht⟩
  rw [← card_image_of_injOn hinj, himg, ← compatible_card q M z hq hM n,
    Nat.card_eq_fintype_card, Fintype.card_subtype]

/-- "Joint blindness is intersection" (manuscript line 2875): for coprime
moduli, the blind positions of the product are the common blind positions. -/
theorem blindSet_mul (M M' q x : ℤ) (h : IsCoprime M M') (n : ℕ) :
    blindSet (M * M') q x n = blindSet M q x n ∩ blindSet M' q x n := by
  ext i
  simp only [mem_blindSet, mem_inter]
  constructor
  · rintro ⟨hi, hd⟩
    exact ⟨⟨hi, dvd_of_mul_right_dvd hd⟩, ⟨hi, dvd_of_mul_left_dvd hd⟩⟩
  · rintro ⟨⟨hi, h1⟩, ⟨-, h2⟩⟩
    exact ⟨hi, h.mul_dvd h1 h2⟩

/-- Adding a coprime modulus can only remove blind positions. -/
theorem blindSet_mul_card_le (M M' q x : ℤ) (h : IsCoprime M M') (n : ℕ) :
    (blindSet (M * M') q x n).card ≤ (blindSet M q x n).card := by
  rw [blindSet_mul M M' q x h n]
  exact card_le_card inter_subset_left

/-- A word compatible with the trace modulo `M M'` is compatible with the
trace modulo `M`. -/
theorem compatible_of_mul (q M M' z : ℤ) (n : ℕ) (w : Fin n → Bool)
    (h : Compatible q (M * M') z n w) : Compatible q M z n w := by
  obtain ⟨x, hx, hw⟩ := h
  exact ⟨x, fun i hi => dvd_of_mul_right_dvd (hx i hi), hw⟩

/-- **`thm:blindtrace`, last sentence**: adding the full trace at a modulus
`M'` coprime to `M` (for instance a prime `q ∤ M`) resolves exactly
`b_M - b_{M M'}` additional bits: the number of compatible words is divided by
`2^{b_M - b_{M M'}}`. -/
theorem compatible_card_resolve (q M M' z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1)
    (hM' : M' % 2 = 1) (h : IsCoprime M M') (n : ℕ) :
    Nat.card {w : Fin n → Bool // Compatible q M z n w} =
      2 ^ ((blindSet M q z n).card - (blindSet (M * M') q z n).card) *
        Nat.card {w : Fin n → Bool // Compatible q (M * M') z n w} := by
  have hMM : (M * M') % 2 = 1 := by rw [Int.mul_emod, hM, hM']; rfl
  rw [compatible_card q M z hq hM n, compatible_card q (M * M') z hq hMM n, ← pow_add,
    Nat.sub_add_cancel (blindSet_mul_card_le M M' q z h n)]

/-- "Observing the initial residue alone leaves all `2^n` words possible over
the lifts" (manuscript line 2877): every parity word is realized by an integer
with the initial residue of `z`. -/
theorem exists_lift_with_word (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ)
    (w : Fin n → Bool) : ∃ x : ℤ, M ∣ x - z ∧ parityWord q n x = w := by
  obtain ⟨c, hc⟩ := (parityWord_residue_bijective q hq n).2 w
  have hcop : IsCoprime M ((2:ℤ)^n) := IsCoprime.pow_right ⟨1, -(M/2), by omega⟩
  obtain ⟨a, b, hab⟩ := hcop
  refine ⟨z + a * M * ((c.val : ℤ) - z), ⟨a * ((c.val : ℤ) - z), by ring⟩, ?_⟩
  rw [← hc]
  apply (parityWord_eq_iff q hq n _ _).mpr
  refine ⟨b * (z - (c.val : ℤ)), ?_⟩
  linear_combination (-(z - (c.val : ℤ))) * hab

/-! ## The worked example (manuscript line 2877) -/

/-- "The first 108 steps from 192751 leave 20, 4, 0 blind positions for
`M = 5, 35, 385`": the count for `M = 5`. -/
theorem blind_192751_five : (blindSet 5 1 192751 108).card = 20 := by decide +kernel

/-- The count for `M = 35`. -/
theorem blind_192751_thirtyFive : (blindSet 35 1 192751 108).card = 4 := by decide +kernel

/-- The count for `M = 385`. -/
theorem blind_192751_threeEightyFive : (blindSet 385 1 192751 108).card = 0 := by
  decide +kernel

/-- For the trace of 192751 through 108 steps, exactly `2^20`, `2^4` and `1`
parity words are compatible modulo `5`, `35` and `385`: "the second prime
resolves 16 additional bits, the third resolves four". -/
theorem compatible_192751 :
    Nat.card {w : Fin 108 → Bool // Compatible 1 5 192751 108 w} = 2^20 ∧
    Nat.card {w : Fin 108 → Bool // Compatible 1 35 192751 108 w} = 2^4 ∧
    Nat.card {w : Fin 108 → Bool // Compatible 1 385 192751 108 w} = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [compatible_card 1 5 192751 (by decide) (by decide) 108, blind_192751_five]
  · rw [compatible_card 1 35 192751 (by decide) (by decide) 108, blind_192751_thirtyFive]
  · rw [compatible_card 1 385 192751 (by decide) (by decide) 108,
      blind_192751_threeEightyFive, pow_zero]

/-- Both bounds of `eq:gapcarry` are attained: pure halving from `8`, and the
all-odd orbit of `7` (three odd inputs `7, 11, 17`). -/
theorem gapCarry_sharp : gapCarry 1 8 3 = 2^3 - 1 ∧ gapCarry 1 7 3 = 3^3 - 2^3 := by
  decide +kernel

end ColoredCarry.GapCarry
