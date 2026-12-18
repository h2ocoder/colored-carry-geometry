import ColoredCarry.Parity
import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Rat.Floor
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Finset.Max

/-!
# Simultaneous height bound (manuscript Theorem `thm:precision`)

Formalization of the subsection "A finite obstruction for simultaneous
approximations" of `paper/colored_carry_geometry.tex` (Theorem
`thm:precision`, its proof and the remarks after it).

Set-up (as in the manuscript): `a ≥ 1`, `a_i = UOrbit a i`; scalar starts
`x/q`, `y/r` with integer numerators and positive odd denominators are
followed through their numerators `x_i = scalarOrbit q x i`,
`y_i = scalarOrbit r y i`; `x` realizes the first `L` parities of `(a_i)`,
`y` the complementary parities.

Contents.
* `heightB q n` is the manuscript's `B_q(n) = ∏_{j=1}^n (1 + q/(3(2⌈j/2⌉−1)))`
  (over `ℚ`, literal ceiling); `heightB_eq` rewrites `2⌈j/2⌉−1` as
  `oddRank j = 2 * ((j+1)/2) - 1`.
* `rank_prod_le`: signed ranking lemma, `∏_{o ∈ S} (1 + q/(3|o|)) ≤ B_q(n)`
  for a set `S` of at most `n` odd integers.
* `complementary_step_product`, `complementary_step_product_corr`,
  `complementary_product_telescope`: the one-step product inequality and its
  telescoped form.
* `precision_no_repeat`: both numerator lists are repetition-free through
  time `m` (from `line_prefix_no_repeat`).
* `precision_height_product`: first inequality of `thm:precision`,
  `(4/3)^n / (B_q(n) B_r(n)) ≤ |x y|`, `n = m − 1`.
* `precision_height_linear`: second inequality, `n < 60 max(|x|,|y|,q,r)`.
* `precision_height_bound`: both conclusions together.
* `heightB_le_choose`, `choose_add_le_seventeen_pow`, `heightB_le_pow`:
  `B_q(n) ≤ C(n+q,q) ≤ (17/16)^n 17^q`; `precision_height_product_choose` is
  the first inequality with the binomial coefficients in place of `B`.
* Remarks: `UOrbit_succ_le`, `UOrbit_succ_le_rat`, `gap_of_three_pow_le`,
  `precision_height_bound_of_three_pow`, `precision_example_one`,
  `precision_swap_pair`; `precision_instance` is a concrete instance of the
  hypotheses (non-vacuity).

Limits. Rational starts are represented by their numerators with a fixed odd
denominator (`scalarOrbit`), exactly as in the manuscript's set-up; no
statement about reduced fractions or about `ℤ₂` is made. The asymptotic
sentence of the remark ("the required numerator product grows at least
exponentially in `L`") is not formalized beyond the explicit inequalities
above. In the proof of the second inequality the binomial bound is proved by
Pascal's rule instead of the binomial expansion of `(1+1/16)^{n+q}`, and the
numerical step uses `((4/3)(16/17)^2)^5 = (1024/867)^5 ≥ 2` directly instead
of passing through `7/6`; the statement and the constant `60` are the
manuscript's.
-/

namespace ColoredCarry

open Finset

/-! ## The product `B_q(n)` -/

/-- The `j`-th term (`j ≥ 1`) of the sequence `1,1,3,3,5,5,…`, i.e. the
natural-number form of `2⌈j/2⌉ − 1`. -/
def oddRank (j : ℕ) : ℕ := 2 * ((j + 1) / 2) - 1

/-- The product `B_q(n) = ∏_{j=1}^n (1 + q / (3 (2⌈j/2⌉ − 1)))` of the
manuscript's Theorem `thm:precision`, written literally with the integer
ceiling of `j/2`. -/
def heightB (q : ℚ) (n : ℕ) : ℚ :=
  ∏ j ∈ Icc 1 n, (1 + q / (3 * (2 * ((⌈(j : ℚ) / 2⌉ : ℤ) : ℚ) - 1)))

private theorem ceil_half (j : ℕ) : ⌈(j : ℚ) / 2⌉ = (((j + 1) / 2 : ℕ) : ℤ) := by
  obtain ⟨k, hk⟩ : ∃ k, k = (j + 1) / 2 := ⟨_, rfl⟩
  rw [← hk, Int.ceil_eq_iff]
  have h1 : 2 * k ≤ j + 1 := by omega
  have h2 : j ≤ 2 * k := by omega
  have h1' : (2 : ℚ) * k ≤ j + 1 := by exact_mod_cast h1
  have h2' : (j : ℚ) ≤ 2 * k := by exact_mod_cast h2
  constructor
  · push_cast; linarith
  · push_cast; linarith

/-- Helper for `thm:precision`: `2⌈j/2⌉ − 1 > 0` for `j ≥ 1`. -/
theorem oddRank_pos {j : ℕ} (hj : 1 ≤ j) : 0 < oddRank j := by
  unfold oddRank; omega

/-- Helper for `thm:precision`: the literal `2⌈j/2⌉ − 1` (integer ceiling in
`ℚ`) equals `oddRank j` for `j ≥ 1`. -/
theorem oddRank_cast {j : ℕ} (hj : 1 ≤ j) :
    2 * ((⌈(j : ℚ) / 2⌉ : ℤ) : ℚ) - 1 = (oddRank j : ℚ) := by
  rw [ceil_half]
  unfold oddRank
  obtain ⟨k, hk⟩ : ∃ k, k = (j + 1) / 2 := ⟨_, rfl⟩
  rw [← hk]
  have h : 1 ≤ 2 * k := by omega
  rw [Nat.cast_sub h]
  push_cast
  ring

/-- `B_q(n)` with `2⌈j/2⌉ − 1` rewritten as the natural number `oddRank j`. -/
theorem heightB_eq (q : ℚ) (n : ℕ) :
    heightB q n = ∏ j ∈ Icc 1 n, (1 + q / (3 * (oddRank j : ℚ))) := by
  unfold heightB
  apply prod_congr rfl
  intro j hj
  rw [oddRank_cast (mem_Icc.mp hj).1]

/-- Helper for `thm:precision`: `B_q(0) = 1` (empty product). -/
@[simp] theorem heightB_zero (q : ℚ) : heightB q 0 = 1 := by
  simp [heightB]

/-- Helper for `thm:precision`: recursion
`B_q(n+1) = B_q(n) (1 + q/(3(2⌈(n+1)/2⌉−1)))`. -/
theorem heightB_succ (q : ℚ) (n : ℕ) :
    heightB q (n + 1) = heightB q n * (1 + q / (3 * (oddRank (n + 1) : ℚ))) := by
  rw [heightB_eq, heightB_eq, prod_Icc_succ_top (by omega)]

/-- Sanity check of the definition: the denominators run through
`3·1, 3·1, 3·3, …`, so `B_q(3) = (1 + q/3)^2 (1 + q/9)`. -/
theorem heightB_three (q : ℚ) : heightB q 3 = (1 + q / 3) ^ 2 * (1 + q / 9) := by
  rw [heightB_succ, heightB_succ, heightB_succ, heightB_zero]
  have h1 : oddRank (0 + 1) = 1 := by decide
  have h2 : oddRank (0 + 1 + 1) = 1 := by decide
  have h3 : oddRank (0 + 1 + 1 + 1) = 3 := by decide
  rw [h1, h2, h3]
  push_cast
  ring

/-- Helper for `thm:precision`: `B_q(n) ≥ 1` for `q ≥ 0`. -/
theorem one_le_heightB {q : ℚ} (hq : 0 ≤ q) (n : ℕ) : 1 ≤ heightB q n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [heightB_succ]
    have h : (0 : ℚ) ≤ q / (3 * (oddRank (n + 1) : ℚ)) := by positivity
    nlinarith

/-- Helper for `thm:precision`: `B_q(n) > 0` for `q ≥ 0`. -/
theorem heightB_pos {q : ℚ} (hq : 0 ≤ q) (n : ℕ) : 0 < heightB q n :=
  lt_of_lt_of_le one_pos (one_le_heightB hq n)

/-- Helper for `thm:precision`: `B_q(n)` is nondecreasing in `n` for `q ≥ 0`
(used because the number of odd steps of one list is only *at most* `n`). -/
theorem heightB_mono {q : ℚ} (hq : 0 ≤ q) : Monotone (heightB q) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [heightB_succ]
  have h : (0 : ℚ) ≤ q / (3 * (oddRank (n + 1) : ℚ)) := by positivity
  have h1 := heightB_pos hq n
  nlinarith

/-! ## Signed ranking lemma -/

/-- At most `M + 1` odd integers have absolute value at most the odd number
`M` (namely `±1, ±3, …, ±M`). -/
theorem odd_card_le_natAbs_bound (S : Finset ℤ) (M : ℕ) (hM : M % 2 = 1)
    (hodd : ∀ o ∈ S, o % 2 = 1) (hle : ∀ o ∈ S, o.natAbs ≤ M) :
    S.card ≤ M + 1 := by
  have h := card_le_card_of_injOn (s := S) (t := Icc (0 : ℤ) M)
    (fun o => (o + M) / 2) ?_ ?_
  · simpa using h
  · intro o ho
    have h1 := hodd o (mem_coe.mp ho)
    have h2 := hle o (mem_coe.mp ho)
    simp only [coe_Icc, Set.mem_Icc]
    omega
  · intro o ho o' ho' heq
    have h1 := hodd o (mem_coe.mp ho)
    have h2 := hodd o' (mem_coe.mp ho')
    simp only at heq
    omega

/-- Ranking lemma, exact-cardinality form: the correction product over a set
of `n` distinct odd integers is at most `B_q(n)`. -/
theorem rank_prod_le_card {q : ℚ} (hq : 0 ≤ q) :
    ∀ (n : ℕ) (S : Finset ℤ), S.card = n → (∀ o ∈ S, o % 2 = 1) →
      ∏ o ∈ S, (1 + q / (3 * |(o : ℚ)|)) ≤ heightB q n := by
  intro n
  induction n with
  | zero =>
    intro S hS _
    rw [card_eq_zero.mp hS]
    simp
  | succ n ih =>
    intro S hS hodd
    have hne : S.Nonempty := card_pos.mp (by omega)
    obtain ⟨o, ho, hmax⟩ := S.exists_max_image (fun o => o.natAbs) hne
    have hoo := hodd o ho
    have hcard := odd_card_le_natAbs_bound S o.natAbs (by omega) hodd hmax
    have hrank : oddRank (n + 1) ≤ o.natAbs := by
      unfold oddRank
      have : o.natAbs % 2 = 1 := by omega
      omega
    have hpos : 0 < oddRank (n + 1) := oddRank_pos (by omega)
    have habs : |(o : ℚ)| = (o.natAbs : ℚ) := by
      rw [Nat.cast_natAbs, Int.cast_abs]
    rw [← mul_prod_erase S _ ho, heightB_succ, mul_comm]
    apply mul_le_mul
    · apply ih
      · rw [card_erase_of_mem ho, hS]; rfl
      · intro o' ho'
        exact hodd o' (mem_of_mem_erase ho')
    · rw [habs]
      have hpos' : (0 : ℚ) < (oddRank (n + 1) : ℚ) := by exact_mod_cast hpos
      have hrank' : (oddRank (n + 1) : ℚ) ≤ (o.natAbs : ℚ) := by exact_mod_cast hrank
      have : q / (3 * (o.natAbs : ℚ)) ≤ q / (3 * (oddRank (n + 1) : ℚ)) := by
        apply div_le_div_of_nonneg_left hq (by positivity) (by linarith)
      linarith
    · positivity
    · exact (heightB_pos hq n).le

/-- **Signed ranking lemma** (proof of `thm:precision`, "Among distinct signed
odd integers each absolute value occurs at most twice. Sorting the odd
magnitudes…"): for a finite set `S` of at most `n` odd integers and `q ≥ 0`,
`∏_{o ∈ S} (1 + q / (3 |o|)) ≤ B_q(n)`. Odd integers are automatically
nonzero. -/
theorem rank_prod_le {q : ℚ} (hq : 0 ≤ q) {n : ℕ} (S : Finset ℤ) (hS : S.card ≤ n)
    (hodd : ∀ o ∈ S, o % 2 = 1) :
    ∏ o ∈ S, (1 + q / (3 * |(o : ℚ)|)) ≤ heightB q n :=
  le_trans (rank_prod_le_card hq S.card S rfl hodd) (heightB_mono hq hS)

/-! ## One-step product inequality -/

private theorem scalarStep_two_mul_odd {q u : ℤ} (hq : q % 2 = 1) (hu : u % 2 = 1) :
    2 * scalarStep q u = 3 * u + q := by
  simp [scalarStep, hu]; omega

private theorem scalarStep_two_mul_even (q : ℤ) {u : ℤ} (hu : u % 2 = 0) :
    2 * scalarStep q u = u := by
  simp [scalarStep, hu]; omega

private theorem scalarStep_zero (q : ℤ) : scalarStep q 0 = 0 := by
  simp [scalarStep]

/-- **One-step product inequality** (proof of `thm:precision`: "At an
`x`-odd step the product of absolute numerators grows by at most
`(3/4)(1 + q/(3|x_i|))`"). Here `u` is the odd numerator (denominator `q`,
odd and positive) and `v` the even one (any denominator `r`). -/
theorem complementary_step_product {q u v : ℤ} (r : ℤ) (hq0 : 0 < q) (hq : q % 2 = 1)
    (hu : u % 2 = 1) (hv : v % 2 = 0) :
    |(scalarStep q u : ℚ)| * |(scalarStep r v : ℚ)| ≤
      3 / 4 * (1 + (q : ℚ) / (3 * |(u : ℚ)|)) * (|(u : ℚ)| * |(v : ℚ)|) := by
  have h1 : (2 : ℚ) * scalarStep q u = 3 * u + q := by
    exact_mod_cast scalarStep_two_mul_odd hq hu
  have h2 : (2 : ℚ) * scalarStep r v = v := by
    exact_mod_cast scalarStep_two_mul_even r hv
  have e1 : (scalarStep q u : ℚ) = (3 * u + q) / 2 := by linarith
  have e2 : (scalarStep r v : ℚ) = v / 2 := by linarith
  have hu0 : u ≠ 0 := by rintro rfl; simp at hu
  have hupos : (0 : ℚ) < |(u : ℚ)| := abs_pos.mpr (by exact_mod_cast hu0)
  have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
  have hrhs : 3 / 4 * (1 + (q : ℚ) / (3 * |(u : ℚ)|)) * (|(u : ℚ)| * |(v : ℚ)|) =
      (3 * |(u : ℚ)| + q) / 2 * (|(v : ℚ)| / 2) := by
    field_simp
    ring
  rw [hrhs, e1, e2, abs_div, abs_div, abs_of_pos (by norm_num : (0 : ℚ) < 2)]
  have hadd : |3 * (u : ℚ) + q| ≤ 3 * |(u : ℚ)| + q := by
    calc |3 * (u : ℚ) + q| ≤ |3 * (u : ℚ)| + |(q : ℚ)| := abs_add_le _ _
      _ = 3 * |(u : ℚ)| + q := by
        rw [abs_mul, abs_of_pos (by norm_num : (0 : ℚ) < 3), abs_of_pos hq0']
  have hv0 : (0 : ℚ) ≤ |(v : ℚ)| / 2 := by positivity
  have : |3 * (u : ℚ) + q| / 2 ≤ (3 * |(u : ℚ)| + q) / 2 := by linarith
  exact mul_le_mul_of_nonneg_right this hv0

/-- The correction factor of one numerator at one step: `1 + q/(3|u|)` if
`u` is odd, `1` if `u` is even. -/
def heightCorr (q : ℚ) (u : ℤ) : ℚ :=
  if u % 2 = 1 then 1 + q / (3 * |(u : ℚ)|) else 1

/-- Helper for `thm:precision`: every correction factor is at least `1`. -/
theorem one_le_heightCorr {q : ℚ} (hq : 0 ≤ q) (u : ℤ) : 1 ≤ heightCorr q u := by
  unfold heightCorr
  split_ifs
  · have : (0 : ℚ) ≤ q / (3 * |(u : ℚ)|) := by positivity
    linarith
  · exact le_refl 1

/-- One-step product inequality in symmetric form, for numerators of
opposite parity with odd positive denominators. -/
theorem complementary_step_product_corr {q r u v : ℤ} (hq0 : 0 < q) (hq : q % 2 = 1)
    (hr0 : 0 < r) (hr : r % 2 = 1) (hpar : u % 2 ≠ v % 2) :
    |(scalarStep q u : ℚ)| * |(scalarStep r v : ℚ)| ≤
      3 / 4 * (heightCorr q u * heightCorr r v) * (|(u : ℚ)| * |(v : ℚ)|) := by
  rcases Int.emod_two_eq_zero_or_one u with hu | hu
  · have hv : v % 2 = 1 := by
      have := Int.emod_two_eq_zero_or_one v
      omega
    have h := complementary_step_product q hr0 hr hv hu
    have hcu : heightCorr q u = 1 := by simp [heightCorr, hu]
    have hcv : heightCorr r v = 1 + (r : ℚ) / (3 * |(v : ℚ)|) := by simp [heightCorr, hv]
    rw [hcu, hcv, one_mul, mul_comm |(scalarStep q u : ℚ)|, mul_comm |(u : ℚ)|]
    exact h
  · have hv : v % 2 = 0 := by
      have := Int.emod_two_eq_zero_or_one v
      omega
    have h := complementary_step_product r hq0 hq hu hv
    have hcu : heightCorr q u = 1 + (q : ℚ) / (3 * |(u : ℚ)|) := by simp [heightCorr, hu]
    have hcv : heightCorr r v = 1 := by simp [heightCorr, hv]
    rw [hcu, hcv, mul_one]
    exact h

/-- Telescoped product inequality over `n` complementary steps. -/
theorem complementary_product_telescope {q r x y : ℤ} (hq0 : 0 < q) (hq : q % 2 = 1)
    (hr0 : 0 < r) (hr : r % 2 = 1) (n : ℕ)
    (hpar : ∀ i, i < n → scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2) :
    |(scalarOrbit q x n : ℚ)| * |(scalarOrbit r y n : ℚ)| ≤
      (3 / 4 : ℚ) ^ n *
        ((∏ i ∈ range n, heightCorr q (scalarOrbit q x i)) *
          (∏ i ∈ range n, heightCorr r (scalarOrbit r y i))) *
        (|(x : ℚ)| * |(y : ℚ)|) := by
  induction n with
  | zero => simp [scalarOrbit]
  | succ n ih =>
    have hstep := complementary_step_product_corr hq0 hq hr0 hr (hpar n (by omega))
    have ih' := ih (fun i hi => hpar i (by omega))
    have hc1 := one_le_heightCorr (q := (q : ℚ)) (by exact_mod_cast hq0.le) (scalarOrbit q x n)
    have hc2 := one_le_heightCorr (q := (r : ℚ)) (by exact_mod_cast hr0.le) (scalarOrbit r y n)
    have hcpos : (0 : ℚ) ≤ 3 / 4 * (heightCorr q (scalarOrbit q x n) *
        heightCorr r (scalarOrbit r y n)) := by positivity
    rw [prod_range_succ, prod_range_succ]
    change |((scalarStep q (scalarOrbit q x n) : ℤ) : ℚ)| *
      |((scalarStep r (scalarOrbit r y n) : ℤ) : ℚ)| ≤ _
    calc |((scalarStep q (scalarOrbit q x n) : ℤ) : ℚ)| *
          |((scalarStep r (scalarOrbit r y n) : ℤ) : ℚ)|
        ≤ 3 / 4 * (heightCorr q (scalarOrbit q x n) * heightCorr r (scalarOrbit r y n)) *
            (|(scalarOrbit q x n : ℚ)| * |(scalarOrbit r y n : ℚ)|) := hstep
      _ ≤ 3 / 4 * (heightCorr q (scalarOrbit q x n) * heightCorr r (scalarOrbit r y n)) *
            ((3 / 4 : ℚ) ^ n *
              ((∏ i ∈ range n, heightCorr q (scalarOrbit q x i)) *
                (∏ i ∈ range n, heightCorr r (scalarOrbit r y i))) *
              (|(x : ℚ)| * |(y : ℚ)|)) := mul_le_mul_of_nonneg_left ih' hcpos
      _ = _ := by ring

/-- The correction product along a repetition-free integer list of length
`n` is at most `B_q(n)`: the odd entries are distinct odd integers, so the
ranking lemma applies. -/
theorem heightCorr_prod_le {q : ℚ} (hq : 0 ≤ q) (f : ℕ → ℤ) (n : ℕ)
    (hinj : Set.InjOn f (range n : Finset ℕ)) :
    ∏ i ∈ range n, heightCorr q (f i) ≤ heightB q n := by
  have h1 : ∏ i ∈ range n, heightCorr q (f i) =
      ∏ i ∈ (range n).filter (fun i => f i % 2 = 1), (1 + q / (3 * |((f i : ℤ) : ℚ)|)) := by
    rw [prod_filter]
    rfl
  have hinj' : Set.InjOn f ((range n).filter (fun i => f i % 2 = 1) : Finset ℕ) :=
    hinj.mono (by
      intro i hi
      exact mem_coe.mpr (mem_of_mem_filter i (mem_coe.mp hi)))
  have h2 : ∏ i ∈ (range n).filter (fun i => f i % 2 = 1), (1 + q / (3 * |((f i : ℤ) : ℚ)|)) =
      ∏ o ∈ ((range n).filter (fun i => f i % 2 = 1)).image f, (1 + q / (3 * |(o : ℚ)|)) := by
    rw [prod_image]
    exact hinj'
  rw [h1, h2]
  apply rank_prod_le hq
  · calc (((range n).filter (fun i => f i % 2 = 1)).image f).card
        ≤ ((range n).filter (fun i => f i % 2 = 1)).card := card_image_le
      _ ≤ (range n).card := card_filter_le _ _
      _ = n := card_range n
  · intro o ho
    obtain ⟨i, hi, rfl⟩ := mem_image.mp ho
    exact (mem_filter.mp hi).2

/-! ## Theorem `thm:precision`: repetition-freeness and the first inequality -/

/-- Step 1 of the proof of `thm:precision`, for both numerator lists: under
the gap hypothesis `a_m − a < 2^(L−m)` the lists `x_0,…,x_m` and
`y_0,…,y_m` are repetition-free. -/
theorem precision_no_repeat {a q r x y : ℤ} {m L : ℕ} (ha : 0 < a)
    (hx : ∀ i, i < L → scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i, i < L → scalarOrbit r y i % 2 ≠ UOrbit a i % 2)
    (hmL : m ≤ L) (hgap : UOrbit a m - a < 2 ^ (L - m)) :
    (∀ i j, i < j → j ≤ m → scalarOrbit q x i ≠ scalarOrbit q x j) ∧
      (∀ i j, i < j → j ≤ m → scalarOrbit r y i ≠ scalarOrbit r y j) := by
  have h0 : 0 ≤ UOrbit a m - a := by
    have := (UOrbit_strictMono ha).monotone (Nat.zero_le m)
    simp only [UOrbit] at this
    omega
  have hgap' : (UOrbit a m - a).natAbs < 2 ^ (L - m) := by
    zify
    rw [abs_of_nonneg h0]
    exact hgap
  constructor
  · apply line_prefix_no_repeat ha hmL hgap'
    intro u v hu hv h
    rw [← hx u hu, ← hx v hv]
    exact h
  · apply line_prefix_no_repeat ha hmL hgap'
    intro u v hu hv h
    have h1 := hy u hu
    have h2 := hy v hv
    omega

/-- A repetition-free scalar numerator list through time `m` does not
contain zero before time `m`, because zero is fixed by `scalarStep`. -/
theorem scalarOrbit_ne_zero_of_no_repeat {q x : ℤ} {m : ℕ}
    (hd : ∀ i j, i < j → j ≤ m → scalarOrbit q x i ≠ scalarOrbit q x j)
    (i : ℕ) (hi : i < m) : scalarOrbit q x i ≠ 0 := by
  intro h0
  apply hd i (i + 1) (by omega) (by omega)
  change scalarOrbit q x i = scalarStep q (scalarOrbit q x i)
  rw [h0, scalarStep_zero]

private theorem injOn_of_no_repeat {f : ℕ → ℤ} {m : ℕ}
    (hd : ∀ i j, i < j → j ≤ m → f i ≠ f j) (n : ℕ) (hn : n ≤ m) :
    Set.InjOn f (range n : Finset ℕ) := by
  intro i hi j hj he
  have hi' : i < n := mem_range.mp (mem_coe.mp hi)
  have hj' : j < n := mem_range.mp (mem_coe.mp hj)
  rcases lt_trichotomy i j with hlt | heq | hgt
  · exact absurd he (hd i j hlt (by omega))
  · exact heq
  · exact absurd he.symm (hd j i hgt (by omega))

/-- Division-free core of the first inequality of `thm:precision`:
`1 ≤ (3/4)^n B_q(n) B_r(n) |x| |y|` with `n = m − 1`. -/
theorem precision_height_core {a q r x y : ℤ} {m L : ℕ} (ha : 0 < a)
    (hq0 : 0 < q) (hq : q % 2 = 1) (hr0 : 0 < r) (hr : r % 2 = 1)
    (hx : ∀ i, i < L → scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i, i < L → scalarOrbit r y i % 2 ≠ UOrbit a i % 2)
    (hm1 : 1 ≤ m) (hmL : m ≤ L) (hgap : UOrbit a m - a < 2 ^ (L - m)) :
    1 ≤ (3 / 4 : ℚ) ^ (m - 1) * (heightB q (m - 1) * heightB r (m - 1)) *
      (|(x : ℚ)| * |(y : ℚ)|) := by
  obtain ⟨hxd, hyd⟩ := precision_no_repeat ha hx hy hmL hgap
  have hq' : (0 : ℚ) ≤ q := by exact_mod_cast hq0.le
  have hr' : (0 : ℚ) ≤ r := by exact_mod_cast hr0.le
  have hxn : scalarOrbit q x (m - 1) ≠ 0 :=
    scalarOrbit_ne_zero_of_no_repeat hxd (m - 1) (by omega)
  have hyn : scalarOrbit r y (m - 1) ≠ 0 :=
    scalarOrbit_ne_zero_of_no_repeat hyd (m - 1) (by omega)
  have hpar : ∀ i, i < m - 1 → scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2 := by
    intro i hi
    rw [hx i (by omega)]
    exact (hy i (by omega)).symm
  have htel := complementary_product_telescope hq0 hq hr0 hr (m - 1) hpar
  have hcx := heightCorr_prod_le hq' (scalarOrbit q x) (m - 1)
    (injOn_of_no_repeat hxd (m - 1) (by omega))
  have hcy := heightCorr_prod_le hr' (scalarOrbit r y) (m - 1)
    (injOn_of_no_repeat hyd (m - 1) (by omega))
  have hone : (1 : ℚ) ≤ |(scalarOrbit q x (m - 1) : ℚ)| * |(scalarOrbit r y (m - 1) : ℚ)| := by
    have h1 : (1 : ℤ) ≤ |scalarOrbit q x (m - 1)| := Int.one_le_abs hxn
    have h2 : (1 : ℤ) ≤ |scalarOrbit r y (m - 1)| := Int.one_le_abs hyn
    have h1' : (1 : ℚ) ≤ |(scalarOrbit q x (m - 1) : ℚ)| := by exact_mod_cast h1
    have h2' : (1 : ℚ) ≤ |(scalarOrbit r y (m - 1) : ℚ)| := by exact_mod_cast h2
    nlinarith
  have hcx0 : (0 : ℚ) ≤ ∏ i ∈ range (m - 1), heightCorr q (scalarOrbit q x i) :=
    prod_nonneg (fun i _ => le_trans zero_le_one (one_le_heightCorr hq' _))
  have hcy0 : (0 : ℚ) ≤ ∏ i ∈ range (m - 1), heightCorr r (scalarOrbit r y i) :=
    prod_nonneg (fun i _ => le_trans zero_le_one (one_le_heightCorr hr' _))
  have hprod : (∏ i ∈ range (m - 1), heightCorr q (scalarOrbit q x i)) *
      (∏ i ∈ range (m - 1), heightCorr r (scalarOrbit r y i)) ≤
      heightB q (m - 1) * heightB r (m - 1) :=
    mul_le_mul hcx hcy hcy0 (heightB_pos hq' _).le
  calc (1 : ℚ) ≤ |(scalarOrbit q x (m - 1) : ℚ)| * |(scalarOrbit r y (m - 1) : ℚ)| := hone
    _ ≤ _ := htel
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      apply mul_le_mul_of_nonneg_left hprod (by positivity)

/-- **Theorem `thm:precision` (Simultaneous height bound), first inequality.**
Let `a ≥ 1`, `a_i = UOrbit a i`, and let the scalar starts `x/q`, `y/r`
(integer numerators, positive odd denominators) realize the first `L`
parities of `(a_i)` and of their complements. If `1 ≤ m ≤ L` and
`a_m − a < 2^(L−m)`, then with `n = m − 1`
`(4/3)^n / (B_q(n) B_r(n)) ≤ |x y|`. -/
theorem precision_height_product {a q r x y : ℤ} {m L : ℕ} (ha : 0 < a)
    (hq0 : 0 < q) (hq : q % 2 = 1) (hr0 : 0 < r) (hr : r % 2 = 1)
    (hx : ∀ i, i < L → scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i, i < L → scalarOrbit r y i % 2 ≠ UOrbit a i % 2)
    (hm1 : 1 ≤ m) (hmL : m ≤ L) (hgap : UOrbit a m - a < 2 ^ (L - m)) :
    (4 / 3 : ℚ) ^ (m - 1) / (heightB q (m - 1) * heightB r (m - 1)) ≤
      |((x * y : ℤ) : ℚ)| := by
  have hcore := precision_height_core ha hq0 hq hr0 hr hx hy hm1 hmL hgap
  have hq' : (0 : ℚ) ≤ q := by exact_mod_cast hq0.le
  have hr' : (0 : ℚ) ≤ r := by exact_mod_cast hr0.le
  have hB : (0 : ℚ) < heightB q (m - 1) * heightB r (m - 1) :=
    mul_pos (heightB_pos hq' _) (heightB_pos hr' _)
  rw [div_le_iff₀ hB, Int.cast_mul, abs_mul]
  have hpow : (4 / 3 : ℚ) ^ (m - 1) * (3 / 4 : ℚ) ^ (m - 1) = 1 := by
    rw [← mul_pow]; norm_num
  have h43 : (0 : ℚ) ≤ (4 / 3 : ℚ) ^ (m - 1) := by positivity
  calc (4 / 3 : ℚ) ^ (m - 1) = (4 / 3 : ℚ) ^ (m - 1) * 1 := by ring
    _ ≤ (4 / 3 : ℚ) ^ (m - 1) * ((3 / 4 : ℚ) ^ (m - 1) *
          (heightB q (m - 1) * heightB r (m - 1)) * (|(x : ℚ)| * |(y : ℚ)|)) :=
        mul_le_mul_of_nonneg_left hcore h43
    _ = ((4 / 3 : ℚ) ^ (m - 1) * (3 / 4 : ℚ) ^ (m - 1)) *
          (heightB q (m - 1) * heightB r (m - 1)) * (|(x : ℚ)| * |(y : ℚ)|) := by ring
    _ = |(x : ℚ)| * |(y : ℚ)| * (heightB q (m - 1) * heightB r (m - 1)) := by
        rw [hpow]; ring

/-! ## Binomial bound on `B_q(n)` and the second inequality -/

private theorem le_three_mul_oddRank (j : ℕ) : j ≤ 3 * oddRank j := by
  unfold oddRank; omega

/-- `B_q(n) ≤ ∏_{j=1}^n (1 + q/j)` (proof of `thm:precision`; the manuscript
quotes `2⌈j/2⌉ − 1 ≥ j/2`, what is used is `3 (2⌈j/2⌉ − 1) ≥ j`). -/
theorem heightB_le_prod {q : ℚ} (hq : 0 ≤ q) (n : ℕ) :
    heightB q n ≤ ∏ j ∈ Icc 1 n, (1 + q / (j : ℚ)) := by
  rw [heightB_eq]
  apply prod_le_prod₀
  · intro j _
    positivity
  · intro j hj
    have hj1 := (mem_Icc.mp hj).1
    have h1 : (j : ℚ) ≤ 3 * (oddRank j : ℚ) := by
      exact_mod_cast le_three_mul_oddRank j
    have h2 : (0 : ℚ) < j := by exact_mod_cast hj1
    have : q / (3 * (oddRank j : ℚ)) ≤ q / j := div_le_div_of_nonneg_left hq h2 h1
    linarith

/-- `∏_{j=1}^n (1 + q/j) = C(n+q, q)` for a natural number `q`. -/
theorem prod_one_add_div_eq_choose (q n : ℕ) :
    ∏ j ∈ Icc 1 n, (1 + (q : ℚ) / (j : ℚ)) = ((n + q).choose q : ℚ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [prod_Icc_succ_top (by omega), ih]
    have h := Nat.add_one_mul_choose_eq (n + q) n
    have e : n + q + 1 = n + 1 + q := by ring
    rw [Nat.choose_symm_add, e, Nat.choose_symm_add] at h
    have h' : ((n : ℚ) + 1 + q) * ((n + q).choose q : ℚ) =
        ((n + 1 + q).choose q : ℚ) * ((n : ℚ) + 1) := by exact_mod_cast h
    have hn : ((n : ℚ) + 1) ≠ 0 := by positivity
    push_cast
    field_simp
    linarith

/-- `C(n+q, q) ≤ (17/16)^n 17^q` (the manuscript reads this off the degree-`q`
term of `(1 + 1/16)^{n+q}`; here it is proved by Pascal's rule). -/
theorem choose_add_le_seventeen_pow (n q : ℕ) :
    ((n + q).choose q : ℚ) ≤ (17 / 16 : ℚ) ^ n * 17 ^ q := by
  induction n generalizing q with
  | zero =>
    simp only [zero_add, Nat.choose_self, Nat.cast_one, pow_zero, one_mul]
    exact one_le_pow₀ (by norm_num)
  | succ n ih =>
    induction q with
    | zero =>
      simp only [add_zero, Nat.choose_zero_right, Nat.cast_one, pow_zero, mul_one]
      exact one_le_pow₀ (by norm_num)
    | succ q ihq =>
      have e1 : n + 1 + (q + 1) = (n + 1 + q) + 1 := by ring
      have e2 : n + (q + 1) = n + 1 + q := by ring
      have h : (n + 1 + (q + 1)).choose (q + 1) =
          (n + 1 + q).choose q + (n + (q + 1)).choose (q + 1) := by
        rw [e1, Nat.choose_succ_succ, e2]
      rw [h]
      push_cast
      have h2 := ih (q + 1)
      calc ((n + 1 + q).choose q : ℚ) + ((n + (q + 1)).choose (q + 1) : ℚ)
          ≤ (17 / 16 : ℚ) ^ (n + 1) * 17 ^ q + (17 / 16 : ℚ) ^ n * 17 ^ (q + 1) :=
            add_le_add ihq h2
        _ = (17 / 16 : ℚ) ^ (n + 1) * 17 ^ (q + 1) := by ring

/-- `B_q(n) ≤ C(n+q, q)` for a natural number `q` (displayed chain in the
proof of `thm:precision`). -/
theorem heightB_le_choose (q n : ℕ) : heightB (q : ℚ) n ≤ ((n + q).choose q : ℚ) := by
  have h := heightB_le_prod (Nat.cast_nonneg q) n
  rwa [prod_one_add_div_eq_choose] at h

/-- `B_q(n) ≤ (17/16)^n 17^q` for a natural number `q` (displayed chain in the
proof of `thm:precision`). -/
theorem heightB_le_pow (q n : ℕ) : heightB (q : ℚ) n ≤ (17 / 16 : ℚ) ^ n * 17 ^ q :=
  le_trans (heightB_le_choose q n) (choose_add_le_seventeen_pow n q)

/-- **Theorem `thm:precision` (Simultaneous height bound), second
inequality.** Under the same hypotheses as `precision_height_product`,
`n = m − 1` satisfies `n < 60 · max(|x|, |y|, q, r)`. -/
theorem precision_height_linear {a q r x y : ℤ} {m L : ℕ} (ha : 0 < a)
    (hq0 : 0 < q) (hq : q % 2 = 1) (hr0 : 0 < r) (hr : r % 2 = 1)
    (hx : ∀ i, i < L → scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i, i < L → scalarOrbit r y i % 2 ≠ UOrbit a i % 2)
    (hm1 : 1 ≤ m) (hmL : m ≤ L) (hgap : UOrbit a m - a < 2 ^ (L - m)) :
    ((m - 1 : ℕ) : ℤ) < 60 * max (max |x| |y|) (max q r) := by
  have hHq : q ≤ max (max |x| |y|) (max q r) :=
    le_trans (le_max_left q r) (le_max_right _ _)
  have hHr : r ≤ max (max |x| |y|) (max q r) :=
    le_trans (le_max_right q r) (le_max_right _ _)
  have hHx : |x| ≤ max (max |x| |y|) (max q r) :=
    le_trans (le_max_left _ _) (le_max_left _ _)
  have hHy : |y| ≤ max (max |x| |y|) (max q r) :=
    le_trans (le_max_right _ _) (le_max_left _ _)
  generalize max (max |x| |y|) (max q r) = H at hHq hHr hHx hHy ⊢
  by_contra hcon
  have hcon' : 60 * H ≤ ((m - 1 : ℕ) : ℤ) := not_lt.mp hcon
  have hcore := precision_height_core ha hq0 hq hr0 hr hx hy hm1 hmL hgap
  obtain ⟨h, rfl⟩ : ∃ h : ℕ, (h : ℤ) = H := ⟨H.toNat, Int.toNat_of_nonneg (by omega)⟩
  obtain ⟨q', rfl⟩ : ∃ q' : ℕ, (q' : ℤ) = q := ⟨q.toNat, Int.toNat_of_nonneg hq0.le⟩
  obtain ⟨r', rfl⟩ : ∃ r' : ℕ, (r' : ℤ) = r := ⟨r.toNat, Int.toNat_of_nonneg hr0.le⟩
  generalize m - 1 = n at hcon' hcore
  have hqh : q' ≤ h := by exact_mod_cast hHq
  have hrh : r' ≤ h := by exact_mod_cast hHr
  have hh1 : 1 ≤ h := by omega
  have hnh : 60 * h ≤ n := by exact_mod_cast hcon'
  have hxh : |(x : ℚ)| ≤ (h : ℚ) := by exact_mod_cast hHx
  have hyh : |(y : ℚ)| ≤ (h : ℚ) := by exact_mod_cast hHy
  simp only [Int.cast_natCast] at hcore
  have hBq : heightB (q' : ℚ) n ≤ (17 / 16 : ℚ) ^ n * 17 ^ h :=
    le_trans (heightB_le_pow q' n)
      (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) hqh) (by positivity))
  have hBr : heightB (r' : ℚ) n ≤ (17 / 16 : ℚ) ^ n * 17 ^ h :=
    le_trans (heightB_le_pow r' n)
      (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) hrh) (by positivity))
  have hBq0 : (0 : ℚ) ≤ heightB (q' : ℚ) n := (heightB_pos (Nat.cast_nonneg q') n).le
  have hBr0 : (0 : ℚ) ≤ heightB (r' : ℚ) n := (heightB_pos (Nat.cast_nonneg r') n).le
  -- 1 ≤ (3/4)^n ((17/16)^n 17^H)^2 H^2
  have h1 : (1 : ℚ) ≤ (3 / 4 : ℚ) ^ n *
      (((17 / 16 : ℚ) ^ n * 17 ^ h) * ((17 / 16 : ℚ) ^ n * 17 ^ h)) * ((h : ℚ) * h) := by
    refine le_trans hcore ?_
    have hB := mul_le_mul hBq hBr hBr0 (by positivity)
    have hxy := mul_le_mul hxh hyh (abs_nonneg _) (Nat.cast_nonneg h)
    exact mul_le_mul (mul_le_mul_of_nonneg_left hB (by positivity)) hxy
      (by positivity) (by positivity)
  -- H^2 ≤ 4^H
  have hsq : (h : ℚ) * h ≤ 4 ^ h := by
    have hlt : h < 2 ^ h := Nat.lt_two_pow_self
    have h' : (h : ℚ) ≤ 2 ^ h := by exact_mod_cast hlt.le
    calc (h : ℚ) * h ≤ 2 ^ h * 2 ^ h := mul_le_mul h' h' (Nat.cast_nonneg h) (by positivity)
      _ = 4 ^ h := by rw [← mul_pow]; norm_num
  -- ((4/3)(16/17)^2)^n ≤ H^2 17^(2H) ≤ (4·17^2)^H
  have h2 : (1024 / 867 : ℚ) ^ n ≤ 1156 ^ h := by
    have e : (3 / 4 : ℚ) ^ n *
        (((17 / 16 : ℚ) ^ n * 17 ^ h) * ((17 / 16 : ℚ) ^ n * 17 ^ h)) * ((h : ℚ) * h) =
        (867 / 1024 : ℚ) ^ n * (289 ^ h * ((h : ℚ) * h)) := by
      have e867 : (867 / 1024 : ℚ) = 3 / 4 * (17 / 16) * (17 / 16) := by norm_num
      have e289 : (289 : ℚ) = 17 * 17 := by norm_num
      rw [e867, e289, mul_pow, mul_pow, mul_pow]
      ring
    rw [e] at h1
    have e2 : (1024 / 867 : ℚ) ^ n * (867 / 1024 : ℚ) ^ n = 1 := by
      rw [← mul_pow]; norm_num
    calc (1024 / 867 : ℚ) ^ n = (1024 / 867 : ℚ) ^ n * 1 := by ring
      _ ≤ (1024 / 867 : ℚ) ^ n * ((867 / 1024 : ℚ) ^ n * (289 ^ h * ((h : ℚ) * h))) :=
          mul_le_mul_of_nonneg_left h1 (by positivity)
      _ = ((1024 / 867 : ℚ) ^ n * (867 / 1024 : ℚ) ^ n) * (289 ^ h * ((h : ℚ) * h)) := by ring
      _ = 289 ^ h * ((h : ℚ) * h) := by rw [e2, one_mul]
      _ ≤ 289 ^ h * 4 ^ h := mul_le_mul_of_nonneg_left hsq (by positivity)
      _ = 1156 ^ h := by rw [← mul_pow]; norm_num
  -- 2^(12 H) ≤ ((4/3)(16/17)^2)^(60 H) ≤ ((4/3)(16/17)^2)^n
  have h3 : (4096 : ℚ) ^ h ≤ (1024 / 867 : ℚ) ^ n := by
    have h5 : (2 : ℚ) ≤ (1024 / 867 : ℚ) ^ 5 := by norm_num
    have h60 : (4096 : ℚ) ≤ (1024 / 867 : ℚ) ^ 60 := by
      calc (4096 : ℚ) = 2 ^ 12 := by norm_num
        _ ≤ ((1024 / 867 : ℚ) ^ 5) ^ 12 := pow_le_pow_left₀ (by norm_num) h5 12
        _ = (1024 / 867 : ℚ) ^ 60 := by rw [← pow_mul]
    calc (4096 : ℚ) ^ h ≤ ((1024 / 867 : ℚ) ^ 60) ^ h := pow_le_pow_left₀ (by norm_num) h60 h
      _ = (1024 / 867 : ℚ) ^ (60 * h) := by rw [← pow_mul]
      _ ≤ (1024 / 867 : ℚ) ^ n := pow_le_pow_right₀ (by norm_num) hnh
  have h4 : (1156 : ℚ) ^ h < 4096 ^ h :=
    pow_lt_pow_left₀ (by norm_num) (by norm_num) (by omega)
  linarith

/-- **Theorem `thm:precision` (Simultaneous height bound)**, both
conclusions together, with the manuscript's hypotheses:
`a ≥ 1`; `q, r` positive odd; `x/q` realizes the first `L` parities of
`a_i = UOrbit a i`, `y/r` the complementary ones; `1 ≤ m ≤ L`;
`2^(L−m) > a_m − a`. With `n = m − 1`:
`|x y| ≥ (4/3)^n / (B_q(n) B_r(n))` and `n < 60 max(|x|,|y|,q,r)`. -/
theorem precision_height_bound {a q r x y : ℤ} {m L : ℕ} (ha : 0 < a)
    (hq0 : 0 < q) (hq : q % 2 = 1) (hr0 : 0 < r) (hr : r % 2 = 1)
    (hx : ∀ i, i < L → scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i, i < L → scalarOrbit r y i % 2 ≠ UOrbit a i % 2)
    (hm1 : 1 ≤ m) (hmL : m ≤ L) (hgap : UOrbit a m - a < 2 ^ (L - m)) :
    (4 / 3 : ℚ) ^ (m - 1) / (heightB q (m - 1) * heightB r (m - 1)) ≤
        |((x * y : ℤ) : ℚ)| ∧
      ((m - 1 : ℕ) : ℤ) < 60 * max (max |x| |y|) (max q r) :=
  ⟨precision_height_product ha hq0 hq hr0 hr hx hy hm1 hmL hgap,
    precision_height_linear ha hq0 hq hr0 hr hx hy hm1 hmL hgap⟩

/-- First inequality of `thm:precision` with the binomial bounds
`B_q(n) ≤ C(n+q, q)`, `B_r(n) ≤ C(n+r, r)` of its proof inserted
(natural-number denominators, `n = m − 1`):
`(4/3)^n ≤ |x y| · C(n+q, q) · C(n+r, r)`. For fixed `q, r` the binomial
factors are polynomials in `n`; this is the explicit form behind the remark
"for fixed `a,q,r` the binomial bounds are polynomial in `n`". -/
theorem precision_height_product_choose {a x y : ℤ} {q r m L : ℕ} (ha : 0 < a)
    (hq : q % 2 = 1) (hr : r % 2 = 1)
    (hx : ∀ i, i < L → scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i, i < L → scalarOrbit r y i % 2 ≠ UOrbit a i % 2)
    (hm1 : 1 ≤ m) (hmL : m ≤ L) (hgap : UOrbit a m - a < 2 ^ (L - m)) :
    (4 / 3 : ℚ) ^ (m - 1) ≤ |((x * y : ℤ) : ℚ)| *
      (((m - 1 + q).choose q : ℚ) * ((m - 1 + r).choose r : ℚ)) := by
  have hq0 : (0 : ℤ) < q := by omega
  have hqi : (q : ℤ) % 2 = 1 := by omega
  have hr0 : (0 : ℤ) < r := by omega
  have hri : (r : ℤ) % 2 = 1 := by omega
  have h := precision_height_product ha hq0 hqi hr0 hri hx hy hm1 hmL hgap
  simp only [Int.cast_natCast] at h
  have hBq := heightB_le_choose q (m - 1)
  have hBr := heightB_le_choose r (m - 1)
  have hBq0 := heightB_pos (Nat.cast_nonneg (α := ℚ) q) (m - 1)
  have hBr0 := heightB_pos (Nat.cast_nonneg (α := ℚ) r) (m - 1)
  rw [div_le_iff₀ (mul_pos hBq0 hBr0)] at h
  exact le_trans h (mul_le_mul_of_nonneg_left
    (mul_le_mul hBq hBr hBr0.le (Nat.cast_nonneg _)) (abs_nonneg _))

/-! ## The remarks after `thm:precision` -/

private theorem U_succ_le (a : ℤ) : 2 * (U a + 1) ≤ 3 * (a + 1) := by
  unfold U; omega

/-- Remark after `thm:precision`: `a_m + 1 ≤ (3/2)^m (a + 1)`, in the
division-free form `2^m (a_m + 1) ≤ 3^m (a + 1)` (valid for every integer
`a`). -/
theorem UOrbit_succ_le (a : ℤ) (m : ℕ) :
    2 ^ m * (UOrbit a m + 1) ≤ 3 ^ m * (a + 1) := by
  induction m with
  | zero => simp [UOrbit]
  | succ m ih =>
    have h := U_succ_le (UOrbit a m)
    have h2 : (0 : ℤ) ≤ 2 ^ m := by positivity
    change 2 ^ (m + 1) * (U (UOrbit a m) + 1) ≤ 3 ^ (m + 1) * (a + 1)
    calc 2 ^ (m + 1) * (U (UOrbit a m) + 1)
        = 2 ^ m * (2 * (U (UOrbit a m) + 1)) := by ring
      _ ≤ 2 ^ m * (3 * (UOrbit a m + 1)) := mul_le_mul_of_nonneg_left h h2
      _ = 3 * (2 ^ m * (UOrbit a m + 1)) := by ring
      _ ≤ 3 * (3 ^ m * (a + 1)) := by linarith
      _ = 3 ^ (m + 1) * (a + 1) := by ring

/-- Remark after `thm:precision`, rational form:
`a_m + 1 ≤ (3/2)^m (a + 1)`. -/
theorem UOrbit_succ_le_rat (a : ℤ) (m : ℕ) :
    ((UOrbit a m : ℚ) + 1) ≤ (3 / 2 : ℚ) ^ m * ((a : ℚ) + 1) := by
  have h : (2 : ℚ) ^ m * ((UOrbit a m : ℚ) + 1) ≤ 3 ^ m * ((a : ℚ) + 1) := by
    exact_mod_cast UOrbit_succ_le a m
  have h2 : (0 : ℚ) < 2 ^ m := by positivity
  rw [div_pow, div_mul_eq_mul_div, le_div_iff₀ h2]
  linarith

/-- Remark after `thm:precision`: "any positive `m ≤ L` with
`3^m (a+1) ≤ 2^L` suffices" for the gap hypothesis `a_m − a < 2^(L−m)`. -/
theorem gap_of_three_pow_le {a : ℤ} {m L : ℕ} (ha : 0 < a) (hmL : m ≤ L)
    (h : 3 ^ m * (a + 1) ≤ 2 ^ L) : UOrbit a m - a < 2 ^ (L - m) := by
  have h1 := UOrbit_succ_le a m
  have h2 : (2 : ℤ) ^ L = 2 ^ m * 2 ^ (L - m) := by
    rw [← pow_add]
    congr 1
    omega
  have h3 : (2 : ℤ) ^ m * (UOrbit a m + 1) ≤ 2 ^ m * 2 ^ (L - m) := by linarith
  have h4 : UOrbit a m + 1 ≤ 2 ^ (L - m) := le_of_mul_le_mul_left h3 (by positivity)
  linarith

/-- `thm:precision` with the sufficient condition `3^m (a+1) ≤ 2^L` of the
remark in place of the gap hypothesis. -/
theorem precision_height_bound_of_three_pow {a q r x y : ℤ} {m L : ℕ} (ha : 0 < a)
    (hq0 : 0 < q) (hq : q % 2 = 1) (hr0 : 0 < r) (hr : r % 2 = 1)
    (hx : ∀ i, i < L → scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i, i < L → scalarOrbit r y i % 2 ≠ UOrbit a i % 2)
    (hm1 : 1 ≤ m) (hmL : m ≤ L) (hpow : 3 ^ m * (a + 1) ≤ 2 ^ L) :
    (4 / 3 : ℚ) ^ (m - 1) / (heightB q (m - 1) * heightB r (m - 1)) ≤
        |((x * y : ℤ) : ℚ)| ∧
      ((m - 1 : ℕ) : ℤ) < 60 * max (max |x| |y|) (max q r) :=
  precision_height_bound ha hq0 hq hr0 hr hx hy hm1 hmL (gap_of_three_pow_le ha hmL hpow)

/-- Remark after `thm:precision`: for `a = 1` the first three line bits are
`1,0,1`; they are also realized by the scalar cycle `1,2,1,2` (numerator
`1`, denominator `1`), which repeats inside the full prefix `L = 3`
(`x_0 = x_2`). Accordingly the gap hypothesis fails for `(L, m) = (3, 2)`
(`a_2 − a = 2 = 2^(3−2)`) and holds for `(L, m) = (3, 1)`. -/
theorem precision_example_one :
    (UOrbit 1 0 % 2 = 1 ∧ UOrbit 1 1 % 2 = 0 ∧ UOrbit 1 2 % 2 = 1) ∧
      (scalarOrbit 1 1 0 = 1 ∧ scalarOrbit 1 1 1 = 2 ∧ scalarOrbit 1 1 2 = 1 ∧
        scalarOrbit 1 1 3 = 2) ∧
      (∀ i, i < 3 → scalarOrbit 1 1 i % 2 = UOrbit 1 i % 2) ∧
      scalarOrbit 1 1 0 = scalarOrbit 1 1 2 ∧
      ¬ (UOrbit 1 2 - 1 < 2 ^ (3 - 2)) ∧ UOrbit 1 1 - 1 < 2 ^ (3 - 1) := by
  decide

/-- Remark after `thm:precision`: "Even at complementary steps strict
contraction can fail at small heights, as the pair `(1,2)` simply swaps." -/
theorem precision_swap_pair :
    scalarStep 1 1 = 2 ∧ scalarStep 1 2 = 1 ∧
      |scalarStep 1 1 * scalarStep 1 2| = |(1 : ℤ) * 2| := by
  decide

/-- A concrete instance of the hypotheses of `thm:precision` (non-vacuity):
`a = 1`, `L = 6`, `m = 3`, `x/q = −3/5`, `y/r = −6/1`. The line parities
`1,0,1,1,0,0` are realized by `−3/5` and their complements by `−6`, and
`a_3 − a = 4 < 2^(6−3)`. -/
theorem precision_instance :
    (∀ i, i < 6 → scalarOrbit 5 (-3) i % 2 = UOrbit 1 i % 2) ∧
      (∀ i, i < 6 → scalarOrbit 1 (-6) i % 2 ≠ UOrbit 1 i % 2) ∧
      UOrbit 1 3 - 1 < 2 ^ (6 - 3) := by
  decide

end ColoredCarry
