import ColoredCarry.CompanionRank
import ColoredCarry.TotientBound
import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.ZMod.Units
import Mathlib.Data.Nat.Totient
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Set.Card
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.Algebra.Group.Subgroup.Finite

/-!
# Divisor-sensitive and multiplicative-coset refinements of the companion bound

Manuscript `paper/colored_carry_geometry.tex`, paragraphs "Divisor-sensitive refinement" and
"Multiplicative-coset refinement" (lines 892–905).  A *companion cycle* is a primitive positive
cycle of `T_r` (`scalarOrbit r`) with `r` odd and `3 ∤ r`; `t = cycleOddCount r a k` is its
number of odd states and `k` its period.  `CompanionRank.lean` proves the unrefined bounds
(`eq:companionrank`, `eq:companionperiod`).  This file proves the two refinements for a divisor
`d ∣ r`, with the cycle product estimate discharged (no product hypothesis).

Contents.
* D1, ranking in a union of residue classes: `residue_class_rank` (the `i`-th smallest element
  of a set of positive integers whose residues modulo `M` lie in at most `h` classes is at
  least `M ⌊(i-1)/h⌋ + 1`), `residue_class_rank_excess`, `residue_class_rank_prod`
  (`∏ (3a + r) ≤ (r+3)^h 3^v C(v+u, v) ∏ a` when `r h ≤ 3 M u`), and the cycle forms
  `cycle_residue_choose_bound`, `cycle_residue_period_power_bound`.
* D2, the invariant coset: `twoThreeSubgroup d = ⟨2, 3⟩ ≤ (ℤ/d)ˣ`, `twoThreeOrder d = g`;
  `scalarOrbit_mem_coset` (every state is `w · a` modulo `d` with `w ∈ ⟨2, 3⟩`);
  `card_cosetResidues_le`, `card_cosetResidues_unit` (at most, and for a unit exactly, `2g`
  residues modulo `6d` are odd, prime to three and in the coset);
  `card_coprime_residues_six_mul` (`φ(6d) = 2φ(d)` residues are coprime to `6d`);
  `cycle_odd_state_coprime_six_mul` (odd states of a reduced cycle are coprime to `6d`).
* D3, divisor-sensitive refinement (`h = 2φ(d)`, any `u` with `r φ(d) ≤ 9 d u`, in particular
  `u = ⌈r φ(d)/(9d)⌉`): `companion_divisor_choose_bound`
  (`2^k ≤ (r+3)^h 3^{t-h} C(t-h+u, t-h)` for `t ≥ h`), `companion_divisor_four_pow_bound`,
  `companion_divisor_period_power_bound` (`2^{k+8h} < (r+3)^{4h} 2^{8u}` when `8t < 3k`, for
  every `t`), `companion_divisor_period_bit_bound`, `companion_divisor_period_linear_bound`.
* D4, coset refinement (`h = 2g`, `r g ≤ 9 d u`): `companion_coset_*`, the same five statements
  with `g = twoThreeOrder d` in place of `φ(d)`; `twoThreeOrder_dvd_totient`.
* D5, the manuscript's values `g = 11, 23, 253` at `d = 23, 47, 1081`: `twoThreeOrder_23`,
  `twoThreeOrder_47`, `twoThreeOrder_1081`, `twoThreeOrder_index_examples`.
* D6, the numerical corollaries with the external input as explicit hypotheses:
  `companion_cycle_denominator_gt_306b_of_five_dvd`, `…_286b_of_seven_dvd`, `…_357b_of_35_dvd`,
  `…_512b_of_23_dvd`, `…_500b_of_47_dvd`, `…_1040b_of_1081_dvd`.  Their hypotheses
  `8 t < 3 k` and `84 · 137500000000 < 53 k` are derived in `companion_premises_of_integer_cycle`
  from an integer cycle with minimum at least 32, complementary to the `T_r`-word, **and the
  hypothesis** `137500000000 < s` (Hercher's Corollary 29 with Bařina's verification), which is
  not proved here.  These six theorems are therefore conditional on that published bound.

Deviations from the manuscript and limits.
* The refinements hold without assuming that the start is reduced (`gcd(a, r) = 1`): the coset
  count `card_cosetResidues_le` bounds the admissible residues by `2g ≤ 2φ(d)` for every start.
  Reducedness is needed only for the coprimality statement itself
  (`coprimality_fails_nonreduced`).
* Primitivity (pairwise distinct states over one period) cannot be dropped:
  `companion_divisor_choose_fails_nonprimitive`, `companion_divisor_period_fails_nonprimitive`.
* The asymptotic sentences `liminf r/k ≥ 9d/(8φ(d))` and `≥ 9d/(8g)` are not formalized as
  limits; `companion_divisor_period_linear_bound` and `companion_coset_period_linear_bound` are
  the explicit inequalities `9dk + 144dg < 8rg + 72d + 72dgL` (with `r + 3 < 2^L`) from which
  they follow.
* The construction of the companion cycle from a complementary word, and the fact that its
  denominator is at least five, are not part of this file.
-/

namespace ColoredCarry.CompanionDivisor

open Finset

/-! ## D1. Ranking in a union of residue classes -/

/-- Block count behind the ranking of manuscript line 892. -/
theorem residue_block_card_le (S R : Finset ℕ) (M q : ℕ) (hM : 0 < M)
    (hS : ∀ a ∈ S, 0 < a ∧ a % M ∈ R) (hle : ∀ a ∈ S, a ≤ M * q) :
    S.card ≤ R.card * q := by
  have h := card_le_card_of_injOn (s := S) (t := R ×ˢ range q)
    (fun a => (a % M, (a - 1) / M)) ?_ ?_
  · simpa [card_product] using h
  · intro a ha
    have h1 := hS a (mem_coe.mp ha)
    have h2 := hle a (mem_coe.mp ha)
    simp only [coe_product, coe_range, Set.mem_prod, mem_coe, Set.mem_Iio]
    refine ⟨h1.2, ?_⟩
    rw [Nat.div_lt_iff_lt_mul hM]
    have hc : M * q = q * M := Nat.mul_comm _ _
    omega
  · intro a ha b hb heq
    have h1 := hS a (mem_coe.mp ha)
    have h2 := hS b (mem_coe.mp hb)
    simp only [Prod.mk.injEq] at heq
    obtain ⟨hmod, hdiv⟩ := heq
    have hmod' : (a - 1) % M = (b - 1) % M := by
      have h3 : (a - 1) + 1 ≡ (b - 1) + 1 [MOD M] := by
        rw [Nat.sub_add_cancel h1.1, Nat.sub_add_cancel h2.1]
        exact hmod
      exact Nat.ModEq.add_right_cancel' 1 h3
    have ha' := Nat.div_add_mod (a - 1) M
    have hb' := Nat.div_add_mod (b - 1) M
    rw [hdiv, hmod'] at ha'
    omega

/-- Crude count. -/
theorem residue_class_card_le (S R : Finset ℕ) (M h x : ℕ)
    (hR : R.card ≤ h) (hS : ∀ a ∈ S, a % M ∈ R) :
    (S.filter (fun b => b ≤ x)).card ≤ h * (x / M + 1) := by
  have h1 := card_le_card_of_injOn (s := S.filter (fun b => b ≤ x))
    (t := R ×ˢ range (x / M + 1)) (fun a => (a % M, a / M)) ?_ ?_
  · rw [card_product, card_range] at h1
    exact h1.trans (Nat.mul_le_mul_right _ hR)
  · intro a ha
    have h2 := mem_filter.mp (mem_coe.mp ha)
    simp only [coe_product, coe_range, Set.mem_prod, mem_coe, Set.mem_Iio]
    exact ⟨hS a h2.1, Nat.lt_succ_of_le (Nat.div_le_div_right h2.2)⟩
  · intro a _ b _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨hmod, hdiv⟩ := heq
    have ha' := Nat.div_add_mod a M
    have hb' := Nat.div_add_mod b M
    rw [hdiv, hmod] at ha'
    omega

/-- Sharp count for positive elements. -/
theorem residue_class_card_le_of_pos (S R : Finset ℕ) (M h x : ℕ) (hM : 0 < M)
    (hR : R.card ≤ h) (hS : ∀ a ∈ S, 0 < a ∧ a % M ∈ R) :
    (S.filter (fun b => b ≤ x)).card ≤ h * ((x + M - 1) / M) := by
  have hx : x ≤ M * ((x + M - 1) / M) := by
    have h1 := Nat.lt_mul_div_succ (x + M - 1) hM
    rw [Nat.mul_add, Nat.mul_one] at h1
    omega
  have h1 := residue_block_card_le (S.filter (fun b => b ≤ x)) R M
    ((x + M - 1) / M) hM (fun a ha => hS a (mem_filter.mp ha).1)
    (fun a ha => le_trans (mem_filter.mp ha).2 hx)
  exact h1.trans (Nat.mul_le_mul_right _ hR)

/-- Ranking. -/
theorem residue_class_rank (S R : Finset ℕ) (M h : ℕ) (hM : 0 < M)
    (hR : R.card ≤ h) (hS : ∀ a ∈ S, 0 < a ∧ a % M ∈ R) (a : ℕ) (ha : a ∈ S)
    (i : ℕ) (hi : (S.filter (fun b => b ≤ a)).card = i) :
    M * ((i - 1) / h) + 1 ≤ a := by
  by_contra hcon
  have hle : a ≤ M * ((i - 1) / h) := by omega
  have h1 := residue_block_card_le (S.filter (fun b => b ≤ a)) R M
    ((i - 1) / h) hM (fun b hb => hS b (mem_filter.mp hb).1)
    (fun b hb => le_trans (mem_filter.mp hb).2 hle)
  have h2 : R.card * ((i - 1) / h) ≤ h * ((i - 1) / h) :=
    Nat.mul_le_mul_right _ hR
  have h3 : h * ((i - 1) / h) ≤ i - 1 := Nat.mul_div_le (i - 1) h
  have hpos : 0 < i := by
    rw [← hi]
    exact card_pos.mpr ⟨a, mem_filter.mpr ⟨ha, le_refl a⟩⟩
  omega

/-- Ranking beyond the first `h` elements. -/
theorem residue_class_rank_excess (S R : Finset ℕ) (M h : ℕ) (hM : 0 < M)
    (hh : 0 < h) (hR : R.card ≤ h) (hS : ∀ a ∈ S, 0 < a ∧ a % M ∈ R) (a : ℕ)
    (ha : a ∈ S) (j : ℕ) (hi : (S.filter (fun b => b ≤ a)).card = h + j) :
    M * j ≤ h * a := by
  have hr := residue_class_rank S R M h hM hR hS a ha (h + j) hi
  have h1 : h + j - 1 < h * ((h + j - 1) / h + 1) := Nat.lt_mul_div_succ _ hh
  rw [Nat.mul_add, Nat.mul_one] at h1
  have h2 : j ≤ h * ((h + j - 1) / h) := by omega
  calc M * j ≤ M * (h * ((h + j - 1) / h)) := Nat.mul_le_mul_left _ h2
    _ = h * (M * ((h + j - 1) / h)) := by ring
    _ ≤ h * a := Nat.mul_le_mul_left _ (by omega)

/-! ## D2. The ranked product -/

/-- Every factor is at most `(r+3) a`. -/
theorem prod_three_mul_add_le (r : ℕ) (S : Finset ℕ) (hS : ∀ a ∈ S, 0 < a) :
    ∏ a ∈ S, (3 * a + r) ≤ (r + 3) ^ S.card * ∏ a ∈ S, a := by
  calc ∏ a ∈ S, (3 * a + r) ≤ ∏ a ∈ S, ((r + 3) * a) :=
        prod_le_prod (fun a ha => first_rank_factor_bound r a (hS a ha))
    _ = (r + 3) ^ S.card * ∏ a ∈ S, a := by
        rw [prod_mul_distrib, prod_const]

/-- Ranked product. -/
theorem residue_class_rank_prod (r u M h : ℕ) (hM : 0 < M) (hh : 0 < h)
    (hr : r * h ≤ 3 * M * u) (R : Finset ℕ) (hR : R.card ≤ h) :
    ∀ (v : ℕ) (S : Finset ℕ), S.card = h + v →
      (∀ a ∈ S, 0 < a ∧ a % M ∈ R) →
      ∏ a ∈ S, (3 * a + r) ≤
        (r + 3) ^ h * 3 ^ v * (v + u).choose v * ∏ a ∈ S, a := by
  intro v
  induction v with
  | zero =>
    intro S hS hres
    have h1 := prod_three_mul_add_le r S (fun a ha => (hres a ha).1)
    rw [hS] at h1
    simpa using h1
  | succ n ih =>
    intro S hS hres
    have hne : S.Nonempty := card_pos.mp (by omega)
    obtain ⟨X, hX, hmax⟩ := S.exists_max_image id hne
    have hfil : S.filter (fun b => b ≤ X) = S :=
      filter_true_of_mem (fun b hb => hmax b hb)
    have hrank := residue_class_rank_excess S R M h hM hh hR hres X hX (n + 1)
      (by rw [hfil, hS])
    have hE : (S.erase X).card = h + n := by
      rw [card_erase_of_mem hX, hS]
      rfl
    have hIH := ih (S.erase X) hE (fun a ha => hres a (mem_of_mem_erase ha))
    have hfac := divisor_rank_factor r h M u (n + 1) X hh hr hrank
    have hch : (n + 1 + u) * (n + u).choose n =
        (n + 1 + u).choose (n + 1) * (n + 1) := by
      have h := Nat.add_one_mul_choose_eq (n + u) n
      rw [show n + 1 + u = n + u + 1 by omega]
      exact h
    have hK : (3 * X + r) * (n + u).choose n ≤
        3 * X * (n + 1 + u).choose (n + 1) := by
      apply Nat.le_of_mul_le_mul_right _ (Nat.succ_pos n)
      calc (3 * X + r) * (n + u).choose n * (n + 1)
          = (3 * X + r) * (n + 1) * (n + u).choose n := by ring
        _ ≤ 3 * X * (n + 1 + u) * (n + u).choose n :=
          Nat.mul_le_mul_right _ hfac
        _ = 3 * X * ((n + 1 + u) * (n + u).choose n) := by ring
        _ = 3 * X * (n + 1 + u).choose (n + 1) * (n + 1) := by
          rw [hch]; ring
    rw [← mul_prod_erase S (fun a => 3 * a + r) hX,
      ← mul_prod_erase S (fun a => a) hX]
    calc (3 * X + r) * ∏ a ∈ S.erase X, (3 * a + r)
        ≤ (3 * X + r) *
          ((r + 3) ^ h * 3 ^ n * (n + u).choose n * ∏ a ∈ S.erase X, a) :=
          Nat.mul_le_mul_left _ hIH
      _ = (r + 3) ^ h * 3 ^ n * (∏ a ∈ S.erase X, a) *
          ((3 * X + r) * (n + u).choose n) := by ring
      _ ≤ (r + 3) ^ h * 3 ^ n * (∏ a ∈ S.erase X, a) *
          (3 * X * (n + 1 + u).choose (n + 1)) := Nat.mul_le_mul_left _ hK
      _ = (r + 3) ^ h * 3 ^ (n + 1) * (n + 1 + u).choose (n + 1) *
          (X * ∏ a ∈ S.erase X, a) := by ring

/-- Ranked product, `4`-power form. -/
theorem residue_class_rank_prod_four_pow (r u M h : ℕ) (hM : 0 < M) (hh : 0 < h)
    (hr : r * h ≤ 3 * M * u) (R : Finset ℕ) (hR : R.card ≤ h)
    (v : ℕ) (S : Finset ℕ) (hS : S.card = h + v)
    (hres : ∀ a ∈ S, 0 < a ∧ a % M ∈ R) :
    ∏ a ∈ S, (3 * a + r) ≤ (r + 3) ^ h * 4 ^ (v + u) * ∏ a ∈ S, a := by
  have h1 := residue_class_rank_prod r u M h hM hh hr R hR v S hS hres
  have h4 := three_pow_mul_choose_le_four_pow (v + u) v
  calc ∏ a ∈ S, (3 * a + r)
      ≤ (r + 3) ^ h * 3 ^ v * (v + u).choose v * ∏ a ∈ S, a := h1
    _ = (r + 3) ^ h * (3 ^ v * (v + u).choose v) * ∏ a ∈ S, a := by ring
    _ ≤ (r + 3) ^ h * 4 ^ (v + u) * ∏ a ∈ S, a :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h4)

/-! ## Genuine cycles with odd states in `h` residue classes -/

private theorem cycle_nat_states (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (ha : 0 < a) (hper : scalarOrbit (r : ℤ) a k = a) :
    ∃ f : ℕ → ℕ, (∀ i, ((f i : ℕ) : ℤ) = scalarOrbit (r : ℤ) a i) ∧
      (∀ i, 0 < f i) ∧
      2 ^ k * ∏ i ∈ cycleOddTimes r a k, f i =
        ∏ i ∈ cycleOddTimes r a k, (3 * f i + r) := by
  have hrZ2 : (r : ℤ) % 2 = 1 := by omega
  have hrpos : (0 : ℤ) < (r : ℤ) := by omega
  have hpos : ∀ i, 0 < scalarOrbit (r : ℤ) a i := scalarOrbit_pos_of_pos hrpos ha
  obtain ⟨f, hf⟩ : ∃ f : ℕ → ℕ,
      ∀ i, ((f i : ℕ) : ℤ) = scalarOrbit (r : ℤ) a i :=
    ⟨fun i => (scalarOrbit (r : ℤ) a i).toNat,
      fun i => Int.toNat_of_nonneg (hpos i).le⟩
  refine ⟨f, hf, fun i => ?_, ?_⟩
  · have h1 := hf i
    have h2 := hpos i
    omega
  · have hid := cycle_odd_multiplier_identity r a hrZ2 k hper
      (fun i _ => ne_of_gt (hpos i))
    have h : ((2 ^ k * ∏ i ∈ cycleOddTimes r a k, f i : ℕ) : ℤ) =
        ((∏ i ∈ cycleOddTimes r a k, (3 * f i + r) : ℕ) : ℤ) := by
      push_cast
      simp only [hf]
      exact hid
    exact_mod_cast h

/-- Short bound `2^k ≤ (r+3)^t`. -/
theorem cycle_two_pow_le_pow_oddCount (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (ha : 0 < a) (hper : scalarOrbit (r : ℤ) a k = a) :
    2 ^ k ≤ (r + 3) ^ cycleOddCount r a k := by
  obtain ⟨f, _, hfpos, hN⟩ := cycle_nat_states r a k hr2 ha hper
  have h1 : ∏ i ∈ cycleOddTimes r a k, (3 * f i + r) ≤
      ∏ i ∈ cycleOddTimes r a k, ((r + 3) * f i) :=
    prod_le_prod (fun i _ => first_rank_factor_bound r (f i) (hfpos i))
  rw [prod_mul_distrib, prod_const, ← hN] at h1
  have hP : 0 < ∏ i ∈ cycleOddTimes r a k, f i := prod_pos (fun i _ => hfpos i)
  exact Nat.le_of_mul_le_mul_right h1 hP

/-- Generic ranked bound for a genuine cycle. -/
theorem cycle_residue_choose_bound (r : ℕ) (a : ℤ) (k M h u : ℕ) (R : Finset ℕ)
    (hr2 : r % 2 = 1) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hM : 0 < M) (hh : 0 < h) (hR : R.card ≤ h)
    (hres : ∀ i < k, scalarOrbit (r : ℤ) a i % 2 = 1 →
      (scalarOrbit (r : ℤ) a i).natAbs % M ∈ R)
    (hu : r * h ≤ 3 * M * u) (hht : h ≤ cycleOddCount r a k) :
    2 ^ k ≤ (r + 3) ^ h * 3 ^ (cycleOddCount r a k - h) *
      (cycleOddCount r a k - h + u).choose (cycleOddCount r a k - h) := by
  obtain ⟨f, hf, hfpos, hN⟩ := cycle_nat_states r a k hr2 ha hper
  have hinjf : Set.InjOn f (cycleOddTimes r a k) := by
    intro i hi j hj he
    have hi' := (mem_cycleOddTimes.mp (mem_coe.mp hi)).1
    have hj' := (mem_cycleOddTimes.mp (mem_coe.mp hj)).1
    apply hinj i hi' j hj'
    rw [← hf i, ← hf j, he]
  have hScard : ((cycleOddTimes r a k).image f).card =
      h + (cycleOddCount r a k - h) := by
    rw [card_image_of_injOn hinjf]
    change cycleOddCount r a k = _
    omega
  have hSres : ∀ b ∈ (cycleOddTimes r a k).image f, 0 < b ∧ b % M ∈ R := by
    intro b hb
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hb
    obtain ⟨hik, hodd⟩ := mem_cycleOddTimes.mp hi
    have h1 := hres i hik hodd
    rw [← hf i, Int.natAbs_natCast] at h1
    exact ⟨hfpos i, h1⟩
  have hrank := residue_class_rank_prod r u M h hM hh hu R hR
    (cycleOddCount r a k - h) _ hScard hSres
  rw [prod_image hinjf, prod_image hinjf, ← hN] at hrank
  have hP : 0 < ∏ i ∈ cycleOddTimes r a k, f i := prod_pos (fun i _ => hfpos i)
  exact Nat.le_of_mul_le_mul_right hrank hP

/-- Generic ranked bound, `4`-power form. -/
theorem cycle_residue_four_pow_bound (r : ℕ) (a : ℤ) (k M h u : ℕ) (R : Finset ℕ)
    (hr2 : r % 2 = 1) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hM : 0 < M) (hh : 0 < h) (hR : R.card ≤ h)
    (hres : ∀ i < k, scalarOrbit (r : ℤ) a i % 2 = 1 →
      (scalarOrbit (r : ℤ) a i).natAbs % M ∈ R)
    (hu : r * h ≤ 3 * M * u) (hht : h ≤ cycleOddCount r a k) :
    2 ^ k ≤ (r + 3) ^ h * 4 ^ (cycleOddCount r a k - h + u) := by
  have h1 := cycle_residue_choose_bound r a k M h u R hr2 ha hper hinj hM hh hR
    hres hu hht
  have h4 := three_pow_mul_choose_le_four_pow
    (cycleOddCount r a k - h + u) (cycleOddCount r a k - h)
  calc 2 ^ k ≤ (r + 3) ^ h * 3 ^ (cycleOddCount r a k - h) *
        (cycleOddCount r a k - h + u).choose (cycleOddCount r a k - h) := h1
    _ = (r + 3) ^ h * (3 ^ (cycleOddCount r a k - h) *
        (cycleOddCount r a k - h + u).choose (cycleOddCount r a k - h)) := by
      ring
    _ ≤ (r + 3) ^ h * 4 ^ (cycleOddCount r a k - h + u) :=
      Nat.mul_le_mul_left _ h4

/-- The short case `t < h` of the period bound. -/
theorem short_period_power_bound (k t h r u : ℕ) (hr2 : r % 2 = 1)
    (hfreq : 8 * t < 3 * k) (hth : t < h) (hshort : 2 ^ k ≤ (r + 3) ^ t) :
    2 ^ (k + 8 * h) < (r + 3) ^ (4 * h) * 2 ^ (8 * u) := by
  by_cases hr : r ≤ 3
  · exfalso
    have h6 : r + 3 ≤ 6 := by omega
    have h1 : (2 : ℕ) ^ (3 * k) ≤ 2 ^ (8 * t) := by
      calc (2 : ℕ) ^ (3 * k) = (2 ^ k) ^ 3 := by rw [← pow_mul, Nat.mul_comm]
        _ ≤ ((r + 3) ^ t) ^ 3 := Nat.pow_le_pow_left hshort 3
        _ ≤ (6 ^ t) ^ 3 := Nat.pow_le_pow_left (Nat.pow_le_pow_left h6 t) 3
        _ = (6 ^ 3) ^ t := by rw [← pow_mul, ← pow_mul, Nat.mul_comm]
        _ ≤ (2 ^ 8) ^ t := Nat.pow_le_pow_left (by norm_num) t
        _ = 2 ^ (8 * t) := by rw [← pow_mul]
    have h2 := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).mp h1
    omega
  · have h8 : (8 : ℕ) ≤ r + 3 := by omega
    have e2 : (r + 3) ^ (4 * h) = (r + 3) ^ t * (r + 3) ^ (4 * h - t) := by
      rw [← pow_add]
      congr 1
      omega
    have e3 : (2 : ℕ) ^ (8 * h) < (r + 3) ^ (4 * h - t) := by
      calc (2 : ℕ) ^ (8 * h) < 2 ^ (3 * (4 * h - t)) :=
            Nat.pow_lt_pow_right (by norm_num) (by omega)
        _ = 8 ^ (4 * h - t) := by rw [pow_mul]; norm_num
        _ ≤ (r + 3) ^ (4 * h - t) := Nat.pow_le_pow_left h8 _
    calc 2 ^ (k + 8 * h) = 2 ^ k * 2 ^ (8 * h) := pow_add _ _ _
      _ ≤ (r + 3) ^ t * 2 ^ (8 * h) := Nat.mul_le_mul_right _ hshort
      _ < (r + 3) ^ t * (r + 3) ^ (4 * h - t) :=
        Nat.mul_lt_mul_of_pos_left e3 (by positivity)
      _ = (r + 3) ^ (4 * h) := e2.symm
      _ ≤ (r + 3) ^ (4 * h) * 2 ^ (8 * u) := Nat.le_mul_of_pos_right _ (by positivity)

/-- Generic period bound for a genuine cycle. -/
theorem cycle_residue_period_power_bound (r : ℕ) (a : ℤ) (k M h u : ℕ)
    (R : Finset ℕ) (hr2 : r % 2 = 1) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hM : 0 < M) (hh : 0 < h) (hR : R.card ≤ h)
    (hres : ∀ i < k, scalarOrbit (r : ℤ) a i % 2 = 1 →
      (scalarOrbit (r : ℤ) a i).natAbs % M ∈ R)
    (hu : r * h ≤ 3 * M * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) :
    2 ^ (k + 8 * h) < (r + 3) ^ (4 * h) * 2 ^ (8 * u) := by
  rcases Nat.lt_or_ge (cycleOddCount r a k) h with hth | hht
  · exact short_period_power_bound k (cycleOddCount r a k) h r u hr2 hfreq hth
      (cycle_two_pow_le_pow_oddCount r a k hr2 ha hper)
  · have h1 := cycle_residue_four_pow_bound r a k M h u R hr2 ha hper hinj hM hh
      hR hres hu hht
    have e : (4 : ℕ) ^ (cycleOddCount r a k - h + u) =
        2 ^ (2 * (cycleOddCount r a k - h) + 2 * u) := by
      rw [show (4 : ℕ) = 2 ^ 2 by norm_num, ← pow_mul]
      congr 1
      omega
    rw [e] at h1
    exact divisor_period_power_bound k h (cycleOddCount r a k - h) r u
      (by omega) h1

/-- Logarithm-free form of the period bound. -/
theorem period_bit_bound_of_power_bound (k h r u L : ℕ)
    (hpow : 2 ^ (k + 8 * h) < (r + 3) ^ (4 * h) * 2 ^ (8 * u))
    (hL : r + 3 < 2 ^ L) : k + 8 * h < 8 * u + 4 * h * L := by
  have h1 : (r + 3) ^ (4 * h) ≤ (2 ^ L) ^ (4 * h) :=
    Nat.pow_le_pow_left hL.le _
  have h2 : (2 : ℕ) ^ (k + 8 * h) < 2 ^ (8 * u + 4 * h * L) := by
    calc (2 : ℕ) ^ (k + 8 * h) < (r + 3) ^ (4 * h) * 2 ^ (8 * u) := hpow
      _ ≤ (2 ^ L) ^ (4 * h) * 2 ^ (8 * u) := Nat.mul_le_mul_right _ h1
      _ = 2 ^ (8 * u + 4 * h * L) := by
        rw [← pow_mul, ← pow_add]
        congr 1
        ring
  exact (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).mp h2

/-! ## The subgroup `G_d = ⟨2, 3⟩` and the coset of a cycle -/

/-- `G_d = ⟨2, 3⟩ ≤ (ℤ/dℤ)ˣ`. -/
def twoThreeSubgroup (d : ℕ) : Subgroup (ZMod d)ˣ :=
  Subgroup.closure {w : (ZMod d)ˣ | (w : ZMod d) = 2 ∨ (w : ZMod d) = 3}

/-- `g = |G_d|`. -/
noncomputable def twoThreeOrder (d : ℕ) : ℕ := Nat.card (twoThreeSubgroup d)

private theorem coprime_two_of_dvd {r d : ℕ} (hr2 : r % 2 = 1) (hd : d ∣ r) :
    Nat.Coprime 2 d :=
  (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr
    (fun h => by have := Nat.dvd_trans h hd; omega)

private theorem coprime_three_of_dvd {r d : ℕ} (hr3 : ¬ 3 ∣ r) (hd : d ∣ r) :
    Nat.Coprime 3 d :=
  (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr
    (fun h => hr3 (Nat.dvd_trans h hd))

private theorem coprime_six_of_dvd {r d : ℕ} (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (hd : d ∣ r) : Nat.Coprime 6 d :=
  show Nat.Coprime (2 * 3) d from
    Nat.Coprime.mul_left (coprime_two_of_dvd hr2 hd) (coprime_three_of_dvd hr3 hd)

private theorem pos_of_dvd_odd {r d : ℕ} (hr2 : r % 2 = 1) (hd : d ∣ r) : 0 < d :=
  Nat.pos_of_dvd_of_pos hd (by omega)

/-- Numerator step modulo a divisor of the denominator. -/
theorem two_mul_scalarStep_zmod (r d : ℕ) (hr2 : r % 2 = 1) (hd : d ∣ r) (x : ℤ) :
    (2 : ZMod d) * ((scalarStep (r : ℤ) x : ℤ) : ZMod d) =
      if x % 2 = 0 then (x : ZMod d) else 3 * (x : ZMod d) := by
  have h := two_mul_scalarStep_odd_den (r : ℤ) x (by omega)
  have hrz : ((r : ℕ) : ZMod d) = 0 := (ZMod.natCast_eq_zero_iff r d).mpr hd
  by_cases hx : x % 2 = 0
  · simp only [hx, ↓reduceIte] at h ⊢
    have h' := congrArg (Int.cast : ℤ → ZMod d) h
    push_cast at h'
    exact h'
  · simp only [hx, ↓reduceIte] at h ⊢
    have h' := congrArg (Int.cast : ℤ → ZMod d) h
    push_cast at h'
    rw [h', hrz, add_zero]

/-- All states lie in one orbit `G_d · a` modulo `d`. -/
theorem scalarOrbit_mem_coset (r d : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (hd : d ∣ r) (a : ℤ) (i : ℕ) :
    ∃ w ∈ twoThreeSubgroup d,
      ((scalarOrbit (r : ℤ) a i : ℤ) : ZMod d) = (w : ZMod d) * (a : ZMod d) := by
  have h2 := coprime_two_of_dvd hr2 hd
  have h3 := coprime_three_of_dvd hr3 hd
  obtain ⟨u2, hu2⟩ : ∃ u2 : (ZMod d)ˣ, (u2 : ZMod d) = 2 :=
    ⟨ZMod.unitOfCoprime 2 h2, by rw [ZMod.coe_unitOfCoprime]; norm_num⟩
  obtain ⟨u3, hu3⟩ : ∃ u3 : (ZMod d)ˣ, (u3 : ZMod d) = 3 :=
    ⟨ZMod.unitOfCoprime 3 h3, by rw [ZMod.coe_unitOfCoprime]; norm_num⟩
  have hm2 : u2 ∈ twoThreeSubgroup d := Subgroup.subset_closure (Or.inl hu2)
  have hm3 : u3 ∈ twoThreeSubgroup d := Subgroup.subset_closure (Or.inr hu3)
  induction i with
  | zero => exact ⟨1, one_mem _, by simp [scalarOrbit]⟩
  | succ i ih =>
    obtain ⟨w, hw, hx⟩ := ih
    have hs := two_mul_scalarStep_zmod r d hr2 hd (scalarOrbit (r : ℤ) a i)
    have hstep : scalarOrbit (r : ℤ) a (i + 1) =
        scalarStep (r : ℤ) (scalarOrbit (r : ℤ) a i) := rfl
    rw [hstep]
    have key : ∀ y : ZMod d, y = (↑(u2⁻¹) : ZMod d) * ((2 : ZMod d) * y) := by
      intro y
      rw [← hu2, ← mul_assoc, Units.inv_mul, one_mul]
    by_cases hpar : scalarOrbit (r : ℤ) a i % 2 = 0
    · simp only [hpar, ↓reduceIte] at hs
      refine ⟨u2⁻¹ * w, mul_mem (inv_mem hm2) hw, ?_⟩
      rw [key ((scalarStep (r : ℤ) (scalarOrbit (r : ℤ) a i) : ℤ) : ZMod d), hs,
        hx, Units.val_mul]
      ring
    · simp only [hpar, ↓reduceIte] at hs
      refine ⟨u2⁻¹ * (u3 * w), mul_mem (inv_mem hm2) (mul_mem hm3 hw), ?_⟩
      rw [key ((scalarStep (r : ℤ) (scalarOrbit (r : ℤ) a i) : ℤ) : ZMod d), hs,
        hx, Units.val_mul, Units.val_mul, hu3]
      ring

/-- Every state is coprime to `d` when the start is. -/
theorem scalarOrbit_gcd_eq_one (r d : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (hd : d ∣ r) (a : ℤ) (hcop : Int.gcd a d = 1) (i : ℕ) :
    Int.gcd (scalarOrbit (r : ℤ) a i) d = 1 := by
  obtain ⟨w, _, hx⟩ := scalarOrbit_mem_coset r d hr2 hr3 hd a i
  have ha : IsUnit ((a : ℤ) : ZMod d) :=
    (ZMod.coe_int_isUnit_iff_isCoprime a d).mpr
      (Int.isCoprime_iff_gcd_eq_one.mpr (by rw [Int.gcd_comm]; exact hcop))
  have hxu : IsUnit ((scalarOrbit (r : ℤ) a i : ℤ) : ZMod d) := by
    rw [hx]
    exact (Units.isUnit w).mul ha
  have h1 := Int.isCoprime_iff_gcd_eq_one.mp
    ((ZMod.coe_int_isUnit_iff_isCoprime _ d).mp hxu)
  rw [Int.gcd_comm]
  exact h1

/-- Odd states of a reduced cycle are coprime to `6d`. -/
theorem cycle_odd_state_coprime_six_mul (r d : ℕ) (a : ℤ) (hr2 : r % 2 = 1)
    (hr3 : ¬ 3 ∣ r) (hd : d ∣ r) (hcop : Int.gcd a d = 1) (k : ℕ) (hk : 0 < k)
    (hper : scalarOrbit (r : ℤ) a k = a) (i : ℕ)
    (hodd : scalarOrbit (r : ℤ) a i % 2 = 1) :
    Nat.Coprime (scalarOrbit (r : ℤ) a i).natAbs (6 * d) := by
  have h6 := cycle_odd_state_coprime_six (r : ℤ) a (by omega) (by omega) k hk
    hper i hodd
  have hd' : Nat.gcd (scalarOrbit (r : ℤ) a i).natAbs ((d : ℤ).natAbs) = 1 :=
    scalarOrbit_gcd_eq_one r d hr2 hr3 hd a hcop i
  rw [Int.natAbs_natCast] at hd'
  exact Nat.Coprime.mul_right h6 hd'

/-- Exactly `φ(6d) = 2 φ(d)` residues modulo `6d` are coprime to `6d`. -/
theorem card_coprime_residues_six_mul (d : ℕ) (hd : Nat.Coprime 6 d) :
    ((range (6 * d)).filter (fun n => Nat.Coprime n (6 * d))).card =
      2 * Nat.totient d := by
  have h1 : (range (6 * d)).filter (fun n => Nat.Coprime n (6 * d)) =
      (range (6 * d)).filter (fun n => Nat.Coprime (6 * d) n) :=
    filter_congr (fun n _ => Nat.coprime_comm)
  have h6 : Nat.totient 6 = 2 := by decide
  rw [h1, ← Nat.totient_eq_card_coprime, Nat.totient_mul hd, h6]

open Classical in
/-- The residues modulo `d` in the orbit `G_d · c`. -/
noncomputable def cosetClasses (d : ℕ) (c : ZMod d) : Finset ℕ :=
  (range d).filter (fun y => ∃ w ∈ twoThreeSubgroup d,
    (y : ZMod d) = (w : ZMod d) * c)

open Classical in
/-- The residues modulo `6d` that are odd, prime to three and reduce modulo
`d` into the orbit `G_d · c`. -/
noncomputable def cosetResidues (d : ℕ) (c : ZMod d) : Finset ℕ :=
  (range (6 * d)).filter (fun n => n % 2 = 1 ∧ n % 3 ≠ 0 ∧
    ∃ w ∈ twoThreeSubgroup d, (n : ZMod d) = (w : ZMod d) * c)

/-- Membership in `cosetClasses`. -/
theorem mem_cosetClasses {d : ℕ} {c : ZMod d} {y : ℕ} :
    y ∈ cosetClasses d c ↔
      y < d ∧ ∃ w ∈ twoThreeSubgroup d, (y : ZMod d) = (w : ZMod d) * c := by
  simp [cosetClasses]

/-- Membership in `cosetResidues`. -/
theorem mem_cosetResidues {d : ℕ} {c : ZMod d} {n : ℕ} :
    n ∈ cosetResidues d c ↔
      n < 6 * d ∧ n % 2 = 1 ∧ n % 3 ≠ 0 ∧
        ∃ w ∈ twoThreeSubgroup d, (n : ZMod d) = (w : ZMod d) * c := by
  simp [cosetResidues]

/-- Chinese remainder count. -/
theorem card_cosetResidues (d : ℕ) (hd0 : 0 < d) (hcop : Nat.Coprime 6 d)
    (c : ZMod d) : (cosetResidues d c).card = 2 * (cosetClasses d c).card := by
  classical
  have h2 : (({1, 5} : Finset ℕ) ×ˢ cosetClasses d c).card =
      2 * (cosetClasses d c).card := by
    rw [card_product]
    rfl
  rw [← h2]
  apply card_bij (fun n _ => (n % 6, n % d))
  · intro n hn
    simp only [cosetResidues, mem_filter, mem_range] at hn
    obtain ⟨hlt, hodd, h3, w, hw, hx⟩ := hn
    simp only [mem_product, mem_insert, mem_singleton, cosetClasses, mem_filter,
      mem_range]
    refine ⟨by omega, Nat.mod_lt _ hd0, w, hw, ?_⟩
    rw [ZMod.natCast_mod]
    exact hx
  · intro n₁ hn₁ n₂ hn₂ heq
    simp only [cosetResidues, mem_filter, mem_range] at hn₁ hn₂
    simp only [Prod.mk.injEq] at heq
    have hmod : n₁ ≡ n₂ [MOD 6 * d] :=
      (Nat.modEq_and_modEq_iff_modEq_mul hcop).mp ⟨heq.1, heq.2⟩
    exact Nat.ModEq.eq_of_lt_of_lt hmod hn₁.1 hn₂.1
  · rintro ⟨x, y⟩ hxy
    simp only [mem_product, mem_insert, mem_singleton, cosetClasses, mem_filter,
      mem_range] at hxy
    obtain ⟨hx, hy, w, hw, hyw⟩ := hxy
    have hk := (Nat.chineseRemainder hcop x y).2
    have hlt := Nat.chineseRemainder_lt_mul hcop x y (by norm_num) (by omega)
    generalize (Nat.chineseRemainder hcop x y : ℕ) = k at hk hlt
    have hk6 : k % 6 = x := by
      have h1 : k % 6 = x % 6 := hk.1
      omega
    have hkd : k % d = y := by
      have h1 : k % d = y % d := hk.2
      rw [h1]
      exact Nat.mod_eq_of_lt hy
    refine ⟨k, ?_, by rw [hk6, hkd]⟩
    simp only [cosetResidues, mem_filter, mem_range]
    refine ⟨hlt, by omega, by omega, w, hw, ?_⟩
    rw [← hyw]
    exact (ZMod.natCast_eq_natCast_iff k y d).mpr hk.2

private theorem cosetClasses_coe (d : ℕ) [NeZero d] (c : ZMod d) :
    (cosetClasses d c : Set ℕ) =
      (fun w : (ZMod d)ˣ => ((w : ZMod d) * c).val) ''
        (twoThreeSubgroup d : Set (ZMod d)ˣ) := by
  ext y
  simp only [cosetClasses, coe_filter, mem_range, Set.mem_ofPred_eq, Set.mem_image,
    SetLike.mem_coe]
  constructor
  · rintro ⟨hy, w, hw, hyw⟩
    exact ⟨w, hw, by rw [← hyw, ZMod.val_cast_of_lt hy]⟩
  · rintro ⟨w, hw, rfl⟩
    exact ⟨ZMod.val_lt _, w, hw, ZMod.natCast_zmod_val _⟩

/-- An orbit `G_d · c` has at most `g` elements. -/
theorem card_cosetClasses_le (d : ℕ) (hd0 : 0 < d) (c : ZMod d) :
    (cosetClasses d c).card ≤ twoThreeOrder d := by
  have : NeZero d := ⟨hd0.ne'⟩
  have h1 : (cosetClasses d c).card =
      ((fun w : (ZMod d)ˣ => ((w : ZMod d) * c).val) ''
        (twoThreeSubgroup d : Set (ZMod d)ˣ)).ncard := by
    rw [← cosetClasses_coe, Set.ncard_coe_finset]
  have h2 : (twoThreeSubgroup d : Set (ZMod d)ˣ).ncard = twoThreeOrder d :=
    (Nat.card_coe_set_eq _).symm
  rw [h1, ← h2]
  exact Set.ncard_image_le (Set.toFinite _)

/-- A coset `G_d · c` of a unit has exactly `g` elements. -/
theorem card_cosetClasses_unit (d : ℕ) (hd0 : 0 < d) (c : (ZMod d)ˣ) :
    (cosetClasses d (c : ZMod d)).card = twoThreeOrder d := by
  have : NeZero d := ⟨hd0.ne'⟩
  have h1 : (cosetClasses d (c : ZMod d)).card =
      ((fun w : (ZMod d)ˣ => ((w : ZMod d) * (c : ZMod d)).val) ''
        (twoThreeSubgroup d : Set (ZMod d)ˣ)).ncard := by
    rw [← cosetClasses_coe, Set.ncard_coe_finset]
  have h2 : (twoThreeSubgroup d : Set (ZMod d)ˣ).ncard = twoThreeOrder d :=
    (Nat.card_coe_set_eq _).symm
  rw [h1, ← h2]
  apply Set.ncard_image_of_injective
  intro w w' h
  have h3 : (w : ZMod d) * (c : ZMod d) = (w' : ZMod d) * (c : ZMod d) :=
    ZMod.val_injective d h
  exact Units.ext ((Units.isUnit c).mul_left_inj.mp h3)

/-- At most `2g` permitted residues per block of `6d` integers. -/
theorem card_cosetResidues_le (d : ℕ) (hd0 : 0 < d) (hcop : Nat.Coprime 6 d)
    (c : ZMod d) : (cosetResidues d c).card ≤ 2 * twoThreeOrder d := by
  rw [card_cosetResidues d hd0 hcop c]
  exact Nat.mul_le_mul_left 2 (card_cosetClasses_le d hd0 c)

/-- Exactly `2g` permitted residues per block of `6d` integers. -/
theorem card_cosetResidues_unit (d : ℕ) (hd0 : 0 < d) (hcop : Nat.Coprime 6 d)
    (c : (ZMod d)ˣ) : (cosetResidues d (c : ZMod d)).card = 2 * twoThreeOrder d := by
  rw [card_cosetResidues d hd0 hcop, card_cosetClasses_unit d hd0 c]

/-- `g` is positive. -/
theorem twoThreeOrder_pos (d : ℕ) (hd0 : 0 < d) : 0 < twoThreeOrder d := by
  have : NeZero d := ⟨hd0.ne'⟩
  exact Nat.card_pos

/-- `g` divides `φ(d)`. -/
theorem twoThreeOrder_dvd_totient (d : ℕ) (hd0 : 0 < d) :
    twoThreeOrder d ∣ Nat.totient d := by
  have : NeZero d := ⟨hd0.ne'⟩
  have h := Subgroup.card_subgroup_dvd_card (twoThreeSubgroup d)
  have e : Nat.card (ZMod d)ˣ = Nat.totient d := by
    rw [Nat.card_eq_fintype_card, ZMod.card_units_eq_totient]
  rw [e] at h
  exact h

/-- `g ≤ φ(d)`. -/
theorem twoThreeOrder_le_totient (d : ℕ) (hd0 : 0 < d) :
    twoThreeOrder d ≤ Nat.totient d :=
  Nat.le_of_dvd (Nat.totient_pos.mpr hd0) (twoThreeOrder_dvd_totient d hd0)

/-- Odd states of a cycle lie in the permitted residues. -/
theorem cycle_odd_state_mem_cosetResidues (r d : ℕ) (a : ℤ) (hr2 : r % 2 = 1)
    (hr3 : ¬ 3 ∣ r) (hd : d ∣ r) (ha : 0 < a) (k : ℕ) (hk : 0 < k)
    (hper : scalarOrbit (r : ℤ) a k = a) (i : ℕ)
    (hodd : scalarOrbit (r : ℤ) a i % 2 = 1) :
    (scalarOrbit (r : ℤ) a i).natAbs % (6 * d) ∈ cosetResidues d (a : ZMod d) := by
  have hd0 : 0 < d := pos_of_dvd_odd hr2 hd
  have h3 := cycle_odd_state_not_three_dvd (r : ℤ) a (by omega) (by omega) k hk
    hper i hodd
  obtain ⟨w, hw, hx⟩ := scalarOrbit_mem_coset r d hr2 hr3 hd a i
  have hpos : 0 < scalarOrbit (r : ℤ) a i :=
    scalarOrbit_pos_of_pos (by omega) ha i
  generalize scalarOrbit (r : ℤ) a i = x at hodd h3 hx hpos ⊢
  simp only [cosetResidues, mem_filter, mem_range]
  have e2 : x.natAbs % (6 * d) % 2 = x.natAbs % 2 :=
    Nat.mod_mod_of_dvd _ ⟨3 * d, by ring⟩
  have e3 : x.natAbs % (6 * d) % 3 = x.natAbs % 3 :=
    Nat.mod_mod_of_dvd _ ⟨2 * d, by ring⟩
  refine ⟨Nat.mod_lt _ (by omega), by omega, by omega, w, hw, ?_⟩
  rw [← hx]
  have e4 : ((x.natAbs % (6 * d) : ℕ) : ZMod d) = ((x.natAbs : ℕ) : ZMod d) := by
    rw [ZMod.natCast_eq_natCast_iff']
    exact Nat.mod_mod_of_dvd _ ⟨6, by ring⟩
  have e5 : ((x.natAbs : ℕ) : ℤ) = x := Int.natAbs_of_nonneg hpos.le
  calc ((x.natAbs % (6 * d) : ℕ) : ZMod d) = ((x.natAbs : ℕ) : ZMod d) := e4
    _ = (((x.natAbs : ℕ) : ℤ) : ZMod d) := (Int.cast_natCast _).symm
    _ = (x : ZMod d) := by rw [e5]

/-! ## D3 / D4. The divisor and coset bounds for genuine cycles -/

/-- `(N + D - 1) / D` is the ceiling of `N / D`. -/
theorem ceil_div_spec (N D : ℕ) (hD : 0 < D) :
    N ≤ D * ((N + D - 1) / D) ∧ ∀ u : ℕ, N ≤ D * u → (N + D - 1) / D ≤ u := by
  constructor
  · have h1 := Nat.lt_mul_div_succ (N + D - 1) hD
    rw [Nat.mul_add, Nat.mul_one] at h1
    omega
  · intro u hu
    have h1 : (N + D - 1) / D < u + 1 := by
      rw [Nat.div_lt_iff_lt_mul hD]
      have h2 : (u + 1) * D = D * u + D := by ring
      omega
    omega

private theorem orbit_residue_card (r d g : ℕ) (a : ℤ) (hr2 : r % 2 = 1)
    (hr3 : ¬ 3 ∣ r) (hd : d ∣ r) (hg : twoThreeOrder d ≤ g) :
    (cosetResidues d (a : ZMod d)).card ≤ 2 * g :=
  (card_cosetResidues_le d (pos_of_dvd_odd hr2 hd)
    (coprime_six_of_dvd hr2 hr3 hd) _).trans (by omega)

private theorem orbit_hu {r d g u : ℕ} (hu : r * g ≤ 9 * d * u) :
    r * (2 * g) ≤ 3 * (6 * d) * u := by
  have e1 : r * (2 * g) = 2 * (r * g) := by ring
  have e2 : 3 * (6 * d) * u = 2 * (9 * d * u) := by ring
  omega

/-- General ranked bound for any `g ≥ |G_d|`. -/
theorem companion_orbit_choose_bound (r : ℕ) (a : ℤ) (k d g u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hg : twoThreeOrder d ≤ g) (hu : r * g ≤ 9 * d * u)
    (hht : 2 * g ≤ cycleOddCount r a k) :
    2 ^ k ≤ (r + 3) ^ (2 * g) * 3 ^ (cycleOddCount r a k - 2 * g) *
      (cycleOddCount r a k - 2 * g + u).choose (cycleOddCount r a k - 2 * g) := by
  have hd0 : 0 < d := pos_of_dvd_odd hr2 hd
  have hg0 : 0 < g := lt_of_lt_of_le (twoThreeOrder_pos d hd0) hg
  have hk : 0 < k := by
    have := cycleOddCount_le r a k
    omega
  exact cycle_residue_choose_bound r a k (6 * d) (2 * g) u
    (cosetResidues d (a : ZMod d)) hr2 ha hper hinj (by omega) (by omega)
    (orbit_residue_card r d g a hr2 hr3 hd hg)
    (fun i _ hodd =>
      cycle_odd_state_mem_cosetResidues r d a hr2 hr3 hd ha k hk hper i hodd)
    (orbit_hu hu) hht

/-- General ranked bound, `4`-power form. -/
theorem companion_orbit_four_pow_bound (r : ℕ) (a : ℤ) (k d g u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hg : twoThreeOrder d ≤ g) (hu : r * g ≤ 9 * d * u)
    (hht : 2 * g ≤ cycleOddCount r a k) :
    2 ^ k ≤ (r + 3) ^ (2 * g) * 4 ^ (cycleOddCount r a k - 2 * g + u) := by
  have hd0 : 0 < d := pos_of_dvd_odd hr2 hd
  have hg0 : 0 < g := lt_of_lt_of_le (twoThreeOrder_pos d hd0) hg
  have hk : 0 < k := by
    have := cycleOddCount_le r a k
    omega
  exact cycle_residue_four_pow_bound r a k (6 * d) (2 * g) u
    (cosetResidues d (a : ZMod d)) hr2 ha hper hinj (by omega) (by omega)
    (orbit_residue_card r d g a hr2 hr3 hd hg)
    (fun i _ hodd =>
      cycle_odd_state_mem_cosetResidues r d a hr2 hr3 hd ha k hk hper i hodd)
    (orbit_hu hu) hht

/-- General period bound for any `g ≥ |G_d|`. -/
theorem companion_orbit_period_power_bound (r : ℕ) (a : ℤ) (k d g u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hg : twoThreeOrder d ≤ g) (hu : r * g ≤ 9 * d * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) :
    2 ^ (k + 8 * (2 * g)) < (r + 3) ^ (4 * (2 * g)) * 2 ^ (8 * u) := by
  have hd0 : 0 < d := pos_of_dvd_odd hr2 hd
  have hg0 : 0 < g := lt_of_lt_of_le (twoThreeOrder_pos d hd0) hg
  have hk : 0 < k := by omega
  exact cycle_residue_period_power_bound r a k (6 * d) (2 * g) u
    (cosetResidues d (a : ZMod d)) hr2 ha hper hinj (by omega) (by omega)
    (orbit_residue_card r d g a hr2 hr3 hd hg)
    (fun i _ hodd =>
      cycle_odd_state_mem_cosetResidues r d a hr2 hr3 hd ha k hk hper i hodd)
    (orbit_hu hu) hfreq

/-- General logarithm-free period bound for any `g ≥ |G_d|`. -/
theorem companion_orbit_period_bit_bound (r : ℕ) (a : ℤ) (k d g u L : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hg : twoThreeOrder d ≤ g) (hu : r * g ≤ 9 * d * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) (hL : r + 3 < 2 ^ L) :
    k + 8 * (2 * g) < 8 * u + 4 * (2 * g) * L :=
  period_bit_bound_of_power_bound k (2 * g) r u L
    (companion_orbit_period_power_bound r a k d g u hr2 hr3 ha hper hinj hd hg hu
      hfreq) hL

/-- Division-free linear form of the period bound (ceiling eliminated). -/
theorem companion_orbit_period_linear_bound (r : ℕ) (a : ℤ) (k d g L : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hg : twoThreeOrder d ≤ g)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) (hL : r + 3 < 2 ^ L) :
    9 * d * k + 144 * d * g < 8 * (r * g) + 72 * d + 72 * d * g * L := by
  have hd0 : 0 < d := pos_of_dvd_odd hr2 hd
  have h9 : 0 < 9 * d := by omega
  obtain ⟨hc1, -⟩ := ceil_div_spec (r * g) (9 * d) h9
  have hb := companion_orbit_period_bit_bound r a k d g
    ((r * g + 9 * d - 1) / (9 * d)) L hr2 hr3 ha hper hinj hd hg hc1 hfreq hL
  have hc2 : 9 * d * ((r * g + 9 * d - 1) / (9 * d)) ≤ r * g + 9 * d - 1 :=
    Nat.mul_div_le _ _
  generalize (r * g + 9 * d - 1) / (9 * d) = u at hb hc2
  have h1 : 9 * d * (k + 8 * (2 * g) + 1) ≤ 9 * d * (8 * u + 4 * (2 * g) * L) :=
    Nat.mul_le_mul_left _ (by omega)
  have h2 : 9 * d * u + 1 ≤ r * g + 9 * d := by omega
  nlinarith [h1, h2]

/-- The odd states of an orbit segment, as natural numbers. -/
def cycleOddStates (r a : ℤ) (k : ℕ) : Finset ℕ :=
  (cycleOddTimes r a k).image (fun i => (scalarOrbit r a i).natAbs)

/-- Ranking of the odd states of a genuine cycle. -/
theorem cycle_odd_state_rank (r d g : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (hr3 : ¬ 3 ∣ r) (hd : d ∣ r) (ha : 0 < a) (hk : 0 < k)
    (hper : scalarOrbit (r : ℤ) a k = a) (hg : twoThreeOrder d ≤ g)
    (b : ℕ) (hb : b ∈ cycleOddStates r a k) (i : ℕ)
    (hi : ((cycleOddStates r a k).filter (fun c => c ≤ b)).card = i) :
    6 * d * ((i - 1) / (2 * g)) + 1 ≤ b := by
  have hd0 : 0 < d := pos_of_dvd_odd hr2 hd
  refine residue_class_rank (cycleOddStates r a k) (cosetResidues d (a : ZMod d))
    (6 * d) (2 * g) (by omega) (orbit_residue_card r d g a hr2 hr3 hd hg) ?_ b hb
    i hi
  intro c hc
  obtain ⟨j, hj, rfl⟩ := mem_image.mp hc
  obtain ⟨_, hodd⟩ := mem_cycleOddTimes.mp hj
  have hpos : 0 < scalarOrbit (r : ℤ) a j := scalarOrbit_pos_of_pos (by omega) ha j
  exact ⟨by omega,
    cycle_odd_state_mem_cosetResidues r d a hr2 hr3 hd ha k hk hper j hodd⟩

/-! ### D3: `h = φ(6d) = 2 φ(d)` -/

/-- D3 choose bound. -/
theorem companion_divisor_choose_bound (r : ℕ) (a : ℤ) (k d u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * Nat.totient d ≤ 9 * d * u)
    (hht : 2 * Nat.totient d ≤ cycleOddCount r a k) :
    2 ^ k ≤ (r + 3) ^ (2 * Nat.totient d) *
      3 ^ (cycleOddCount r a k - 2 * Nat.totient d) *
      (cycleOddCount r a k - 2 * Nat.totient d + u).choose
        (cycleOddCount r a k - 2 * Nat.totient d) :=
  companion_orbit_choose_bound r a k d (Nat.totient d) u hr2 hr3 ha hper hinj hd
    (twoThreeOrder_le_totient d (pos_of_dvd_odd hr2 hd)) hu hht

/-- D3 four-power bound. -/
theorem companion_divisor_four_pow_bound (r : ℕ) (a : ℤ) (k d u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * Nat.totient d ≤ 9 * d * u)
    (hht : 2 * Nat.totient d ≤ cycleOddCount r a k) :
    2 ^ k ≤ (r + 3) ^ (2 * Nat.totient d) *
      4 ^ (cycleOddCount r a k - 2 * Nat.totient d + u) :=
  companion_orbit_four_pow_bound r a k d (Nat.totient d) u hr2 hr3 ha hper hinj hd
    (twoThreeOrder_le_totient d (pos_of_dvd_odd hr2 hd)) hu hht

/-- D3 period bound. -/
theorem companion_divisor_period_power_bound (r : ℕ) (a : ℤ) (k d u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * Nat.totient d ≤ 9 * d * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) :
    2 ^ (k + 8 * (2 * Nat.totient d)) <
      (r + 3) ^ (4 * (2 * Nat.totient d)) * 2 ^ (8 * u) :=
  companion_orbit_period_power_bound r a k d (Nat.totient d) u hr2 hr3 ha hper
    hinj hd (twoThreeOrder_le_totient d (pos_of_dvd_odd hr2 hd)) hu hfreq

/-- D3 bit bound. -/
theorem companion_divisor_period_bit_bound (r : ℕ) (a : ℤ) (k d u L : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * Nat.totient d ≤ 9 * d * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) (hL : r + 3 < 2 ^ L) :
    k + 8 * (2 * Nat.totient d) < 8 * u + 4 * (2 * Nat.totient d) * L :=
  companion_orbit_period_bit_bound r a k d (Nat.totient d) u L hr2 hr3 ha hper
    hinj hd (twoThreeOrder_le_totient d (pos_of_dvd_odd hr2 hd)) hu hfreq hL

/-- D3 linear bound. -/
theorem companion_divisor_period_linear_bound (r : ℕ) (a : ℤ) (k d L : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) (hL : r + 3 < 2 ^ L) :
    9 * d * k + 144 * d * Nat.totient d <
      8 * (r * Nat.totient d) + 72 * d + 72 * d * Nat.totient d * L :=
  companion_orbit_period_linear_bound r a k d (Nat.totient d) L hr2 hr3 ha hper
    hinj hd (twoThreeOrder_le_totient d (pos_of_dvd_odd hr2 hd)) hfreq hL

/-! ### D4: `h = 2 g`, `g = |G_d|` -/

/-- D4 choose bound. -/
theorem companion_coset_choose_bound (r : ℕ) (a : ℤ) (k d u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * twoThreeOrder d ≤ 9 * d * u)
    (hht : 2 * twoThreeOrder d ≤ cycleOddCount r a k) :
    2 ^ k ≤ (r + 3) ^ (2 * twoThreeOrder d) *
      3 ^ (cycleOddCount r a k - 2 * twoThreeOrder d) *
      (cycleOddCount r a k - 2 * twoThreeOrder d + u).choose
        (cycleOddCount r a k - 2 * twoThreeOrder d) :=
  companion_orbit_choose_bound r a k d (twoThreeOrder d) u hr2 hr3 ha hper hinj hd
    (le_refl _) hu hht

/-- D4 four-power bound. -/
theorem companion_coset_four_pow_bound (r : ℕ) (a : ℤ) (k d u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * twoThreeOrder d ≤ 9 * d * u)
    (hht : 2 * twoThreeOrder d ≤ cycleOddCount r a k) :
    2 ^ k ≤ (r + 3) ^ (2 * twoThreeOrder d) *
      4 ^ (cycleOddCount r a k - 2 * twoThreeOrder d + u) :=
  companion_orbit_four_pow_bound r a k d (twoThreeOrder d) u hr2 hr3 ha hper hinj
    hd (le_refl _) hu hht

/-- D4 period bound. -/
theorem companion_coset_period_power_bound (r : ℕ) (a : ℤ) (k d u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * twoThreeOrder d ≤ 9 * d * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) :
    2 ^ (k + 8 * (2 * twoThreeOrder d)) <
      (r + 3) ^ (4 * (2 * twoThreeOrder d)) * 2 ^ (8 * u) :=
  companion_orbit_period_power_bound r a k d (twoThreeOrder d) u hr2 hr3 ha hper
    hinj hd (le_refl _) hu hfreq

/-- D4 bit bound. -/
theorem companion_coset_period_bit_bound (r : ℕ) (a : ℤ) (k d u L : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * twoThreeOrder d ≤ 9 * d * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) (hL : r + 3 < 2 ^ L) :
    k + 8 * (2 * twoThreeOrder d) < 8 * u + 4 * (2 * twoThreeOrder d) * L :=
  companion_orbit_period_bit_bound r a k d (twoThreeOrder d) u L hr2 hr3 ha hper
    hinj hd (le_refl _) hu hfreq hL

/-- D4 linear bound. -/
theorem companion_coset_period_linear_bound (r : ℕ) (a : ℤ) (k d L : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) (hL : r + 3 < 2 ^ L) :
    9 * d * k + 144 * d * twoThreeOrder d <
      8 * (r * twoThreeOrder d) + 72 * d + 72 * d * twoThreeOrder d * L :=
  companion_orbit_period_linear_bound r a k d (twoThreeOrder d) L hr2 hr3 ha hper
    hinj hd (le_refl _) hfreq hL

/-! ## D5. The examples `d = 23, 47, 1081` -/

/-- When `3` is a power of `2` modulo `d`, `G_d` is generated by `2`. -/
theorem twoThreeSubgroup_eq_zpowers (d m : ℕ) (u2 : (ZMod d)ˣ)
    (hu2 : (u2 : ZMod d) = 2) (h3 : (2 : ZMod d) ^ m = 3) :
    twoThreeSubgroup d = Subgroup.zpowers u2 := by
  apply Subgroup.closure_eq_of_le
  · rintro w (hw | hw)
    · have e : w = u2 := Units.ext (by rw [hw, hu2])
      rw [e]
      exact Subgroup.mem_zpowers u2
    · have e : w = u2 ^ m :=
        Units.ext (by rw [hw, Units.val_pow_eq_pow_val, hu2, h3])
      rw [e]
      exact Subgroup.npow_mem_zpowers u2 m
  · exact Subgroup.zpowers_le.mpr (Subgroup.subset_closure (Or.inl hu2))

/-- When `3` is a power of `2` modulo `d`, `g` is the order of `2`. -/
theorem twoThreeOrder_eq_orderOf (d m : ℕ) (h2 : Nat.Coprime 2 d)
    (h3 : (2 : ZMod d) ^ m = 3) : twoThreeOrder d = orderOf (2 : ZMod d) := by
  have hu2 : ((ZMod.unitOfCoprime 2 h2 : (ZMod d)ˣ) : ZMod d) = 2 := by
    rw [ZMod.coe_unitOfCoprime]
    norm_num
  unfold twoThreeOrder
  rw [twoThreeSubgroup_eq_zpowers d m _ hu2 h3, Nat.card_zpowers, ← orderOf_units,
    hu2]

private theorem zmod_two_pow (d e c : ℕ) (h : 2 ^ e % d = c % d) :
    (2 : ZMod d) ^ e = (c : ZMod d) := by
  have h1 := (ZMod.natCast_eq_natCast_iff' (2 ^ e) c d).mpr h
  push_cast at h1
  exact h1

private theorem zmod_two_pow_ne_one (d e : ℕ) (h : 2 ^ e % d ≠ 1 % d) :
    (2 : ZMod d) ^ e ≠ 1 := by
  intro hc
  apply h
  have h1 : ((2 ^ e : ℕ) : ZMod d) = ((1 : ℕ) : ZMod d) := by
    push_cast
    exact hc
  exact (ZMod.natCast_eq_natCast_iff' _ _ _).mp h1

/-- `g = 11` at `d = 23`. -/
theorem twoThreeOrder_23 : twoThreeOrder 23 = 11 := by
  have h3 : (2 : ZMod 23) ^ 8 = 3 := by
    have h := zmod_two_pow 23 8 3 (by norm_num)
    simpa using h
  rw [twoThreeOrder_eq_orderOf 23 8 (by norm_num) h3]
  have : Fact (Nat.Prime 11) := ⟨by norm_num⟩
  refine orderOf_eq_prime ?_ ?_
  · have h := zmod_two_pow 23 11 1 (by norm_num)
    simpa using h
  · have h := zmod_two_pow_ne_one 23 1 (by norm_num)
    simpa using h

/-- `g = 23` at `d = 47`. -/
theorem twoThreeOrder_47 : twoThreeOrder 47 = 23 := by
  have h3 : (2 : ZMod 47) ^ 19 = 3 := by
    have h := zmod_two_pow 47 19 3 (by norm_num)
    simpa using h
  rw [twoThreeOrder_eq_orderOf 47 19 (by norm_num) h3]
  have : Fact (Nat.Prime 23) := ⟨by norm_num⟩
  refine orderOf_eq_prime ?_ ?_
  · have h := zmod_two_pow 47 23 1 (by norm_num)
    simpa using h
  · have h := zmod_two_pow_ne_one 47 1 (by norm_num)
    simpa using h

/-- `g = 253` at `d = 1081 = 23 · 47`. -/
theorem twoThreeOrder_1081 : twoThreeOrder 1081 = 253 := by
  have h3 : (2 : ZMod 1081) ^ 19 = 3 := by
    have h := zmod_two_pow 1081 19 3 (by norm_num)
    simpa using h
  rw [twoThreeOrder_eq_orderOf 1081 19 (by norm_num) h3]
  refine orderOf_eq_of_pow_and_pow_div_prime (by norm_num) ?_ ?_
  · have h := zmod_two_pow 1081 253 1 (by norm_num)
    simpa using h
  · intro p hp hdvd
    have h : p = 11 ∨ p = 23 := by
      have h1 : p ∣ 11 * 23 := hdvd
      rcases (Nat.Prime.dvd_mul hp).mp h1 with h | h
      · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp h)
      · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp h)
    rcases h with rfl | rfl
    · exact zmod_two_pow_ne_one 1081 (253 / 11) (by norm_num)
    · exact zmod_two_pow_ne_one 1081 (253 / 23) (by norm_num)

/-- Index examples. -/
theorem twoThreeOrder_index_examples :
    Nat.totient 23 = 2 * twoThreeOrder 23 ∧ Nat.totient 47 = 2 * twoThreeOrder 47 ∧
      Nat.totient 1081 = 4 * twoThreeOrder 1081 := by
  have h23 : Nat.totient 23 = 22 := Nat.totient_prime (by norm_num)
  have h47 : Nat.totient 47 = 46 := Nat.totient_prime (by norm_num)
  have h1081 : Nat.totient 1081 = 1012 := by
    rw [show (1081 : ℕ) = 23 * 47 by norm_num, Nat.totient_mul (by norm_num), h23, h47]
  rw [twoThreeOrder_23, twoThreeOrder_47, twoThreeOrder_1081, h23, h47, h1081]
  exact ⟨rfl, rfl, rfl⟩

/-! ## D6. Conditional numerical corollaries -/

/-- D6 5. -/
theorem companion_cycle_denominator_gt_306b_of_five_dvd (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hperiod : 84 * 137500000000 < 53 * k) (h5 : 5 ∣ r) :
    306000000000 < r := by
  by_contra hn
  have hr : r ≤ 306000000000 := by omega
  have hphi : Nat.totient 5 = 4 := by decide
  have hb := companion_divisor_period_bit_bound r a k 5
    ((4 * r + 44) / 45) 39 hr2 hr3 ha hper hinj h5
    (by rw [hphi]; omega) hfreq (by norm_num; omega)
  rw [hphi] at hb
  omega

/-- D6 7. -/
theorem companion_cycle_denominator_gt_286b_of_seven_dvd (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hperiod : 84 * 137500000000 < 53 * k) (h7 : 7 ∣ r) :
    286000000000 < r := by
  by_contra hn
  have hr : r ≤ 286000000000 := by omega
  have hphi : Nat.totient 7 = 6 := by decide
  have hb := companion_divisor_period_bit_bound r a k 7
    ((6 * r + 62) / 63) 39 hr2 hr3 ha hper hinj h7
    (by rw [hphi]; omega) hfreq (by norm_num; omega)
  rw [hphi] at hb
  omega

/-- D6 35. -/
theorem companion_cycle_denominator_gt_357b_of_35_dvd (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hperiod : 84 * 137500000000 < 53 * k) (h35 : 35 ∣ r) :
    357000000000 < r := by
  by_contra hn
  have hr : r ≤ 357000000000 := by omega
  have hphi : Nat.totient 35 = 24 := by decide
  have hb := companion_divisor_period_bit_bound r a k 35
    ((24 * r + 314) / 315) 39 hr2 hr3 ha hper hinj h35
    (by rw [hphi]; omega) hfreq (by norm_num; omega)
  rw [hphi] at hb
  omega

/-- D6 23. -/
theorem companion_cycle_denominator_gt_512b_of_23_dvd (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hperiod : 84 * 137500000000 < 53 * k) (h23 : 23 ∣ r) :
    512000000000 < r := by
  by_contra hn
  have hr : r ≤ 512000000000 := by omega
  have hb := companion_coset_period_bit_bound r a k 23
    ((11 * r + 206) / 207) 39 hr2 hr3 ha hper hinj h23
    (by rw [twoThreeOrder_23]; omega) hfreq (by norm_num; omega)
  rw [twoThreeOrder_23] at hb
  omega

/-- D6 47. -/
theorem companion_cycle_denominator_gt_500b_of_47_dvd (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hperiod : 84 * 137500000000 < 53 * k) (h47 : 47 ∣ r) :
    500000000000 < r := by
  by_contra hn
  have hr : r ≤ 500000000000 := by omega
  have hb := companion_coset_period_bit_bound r a k 47
    ((23 * r + 422) / 423) 39 hr2 hr3 ha hper hinj h47
    (by rw [twoThreeOrder_47]; omega) hfreq (by norm_num; omega)
  rw [twoThreeOrder_47] at hb
  omega

/-- D6 1081. -/
theorem companion_cycle_denominator_gt_1040b_of_1081_dvd (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hfreq : 8 * cycleOddCount r a k < 3 * k)
    (hperiod : 84 * 137500000000 < 53 * k) (h1081 : 1081 ∣ r) :
    1040000000000 < r := by
  by_contra hn
  have hr : r ≤ 1040000000000 := by omega
  have hb := companion_coset_period_bit_bound r a k 1081
    ((253 * r + 9728) / 9729) 40 hr2 hr3 ha hper hinj h1081
    (by rw [twoThreeOrder_1081]; omega) hfreq (by norm_num; omega)
  rw [twoThreeOrder_1081] at hb
  omega

/-- The two premises derived from the original integer cycle. -/
theorem companion_premises_of_integer_cycle (n : ℤ) (r : ℕ) (a : ℤ) (k : ℕ)
    (horig : scalarOrbit 1 n k = n) (hmin : ∀ i < k, 32 ≤ scalarOrbit 1 n i)
    (hcompl : ∀ i < k, scalarOrbit 1 n i % 2 ≠ scalarOrbit (r : ℤ) a i % 2)
    (hHercher : 137500000000 < cycleOddCount 1 n k) :
    8 * cycleOddCount r a k < 3 * k ∧ 84 * 137500000000 < 53 * k := by
  have hle := cycleOddCount_le 1 n k
  have hk : 0 < k := by omega
  have hsum := complementary_cycleOddCount 1 r n a k hcompl
  have hf := integer_cycle_frequency n k hk horig hmin
  have hp := integer_cycle_period_lower n k hk horig hmin
  exact ⟨by omega, by omega⟩

/-! ## Concrete instances -/

/-- Reduced-start hypothesis: a divisor of a coprime denominator. -/
theorem int_gcd_eq_one_of_dvd {a : ℤ} {r d : ℕ} (hd : d ∣ r)
    (h : Int.gcd a r = 1) : Int.gcd a d = 1 := by
  have h1 : Nat.gcd a.natAbs ((r : ℤ).natAbs) = 1 := h
  rw [Int.natAbs_natCast] at h1
  have h2 : Nat.Coprime a.natAbs d := Nat.Coprime.coprime_dvd_right hd h1
  show Nat.gcd a.natAbs ((d : ℤ).natAbs) = 1
  rw [Int.natAbs_natCast]
  exact h2

/-- Non-vacuity. -/
theorem companion_divisor_instance :
    scalarOrbit 25 7 16 = 7 ∧
    (∀ i < 16, ∀ j < 16, scalarOrbit 25 7 i = scalarOrbit 25 7 j → i = j) ∧
    Int.gcd 7 25 = 1 ∧ cycleOddCount 25 7 16 = 8 ∧ 2 * Nat.totient 5 = 8 ∧
    25 * Nat.totient 5 ≤ 9 * 5 * 3 := by
  decide

/-- Reducedness is needed for the coprimality statements. -/
theorem coprimality_fails_nonreduced :
    scalarOrbit 5 5 2 = 5 ∧
    (∀ i < 2, ∀ j < 2, scalarOrbit 5 5 i = scalarOrbit 5 5 j → i = j) ∧
    scalarOrbit 5 5 0 % 2 = 1 ∧ Int.gcd (scalarOrbit 5 5 0) 5 = 5 := by
  decide

/-- Primitivity cannot be dropped (choose bound). -/
theorem companion_divisor_choose_fails_nonprimitive :
    scalarOrbit 5 1 27 = 1 ∧ 5 ∣ 5 ∧ 5 * Nat.totient 5 ≤ 9 * 5 * 1 ∧
    2 * Nat.totient 5 ≤ cycleOddCount 5 1 27 ∧
    ¬ (2 ^ 27 ≤ (5 + 3) ^ (2 * Nat.totient 5) *
      3 ^ (cycleOddCount 5 1 27 - 2 * Nat.totient 5) *
      (cycleOddCount 5 1 27 - 2 * Nat.totient 5 + 1).choose
        (cycleOddCount 5 1 27 - 2 * Nat.totient 5)) := by
  decide

/-- Primitivity cannot be dropped (period bound). -/
theorem companion_divisor_period_fails_nonprimitive :
    scalarOrbit 5 1 42 = 1 ∧ 5 ∣ 5 ∧ 5 * Nat.totient 5 ≤ 9 * 5 * 1 ∧
    8 * cycleOddCount 5 1 42 < 3 * 42 ∧
    ¬ (2 ^ (42 + 8 * (2 * Nat.totient 5)) <
      (5 + 3) ^ (4 * (2 * Nat.totient 5)) * 2 ^ (8 * 1)) := by
  decide +kernel

#print axioms residue_class_card_le
#print axioms residue_class_rank
#print axioms residue_class_rank_excess
#print axioms residue_class_rank_prod
#print axioms residue_class_rank_prod_four_pow
#print axioms cycle_residue_choose_bound
#print axioms cycle_residue_period_power_bound
#print axioms scalarOrbit_mem_coset
#print axioms scalarOrbit_gcd_eq_one
#print axioms cycle_odd_state_coprime_six_mul
#print axioms card_coprime_residues_six_mul
#print axioms card_cosetResidues_unit
#print axioms card_cosetResidues_le
#print axioms twoThreeOrder_dvd_totient
#print axioms cycle_odd_state_rank
#print axioms companion_orbit_choose_bound
#print axioms companion_orbit_period_power_bound
#print axioms companion_divisor_choose_bound
#print axioms companion_divisor_four_pow_bound
#print axioms companion_divisor_period_power_bound
#print axioms companion_divisor_period_bit_bound
#print axioms companion_divisor_period_linear_bound
#print axioms companion_coset_choose_bound
#print axioms companion_coset_four_pow_bound
#print axioms companion_coset_period_power_bound
#print axioms companion_coset_period_bit_bound
#print axioms companion_coset_period_linear_bound
#print axioms twoThreeOrder_23
#print axioms twoThreeOrder_47
#print axioms twoThreeOrder_1081
#print axioms twoThreeOrder_index_examples
#print axioms companion_cycle_denominator_gt_306b_of_five_dvd
#print axioms companion_cycle_denominator_gt_286b_of_seven_dvd
#print axioms companion_cycle_denominator_gt_357b_of_35_dvd
#print axioms companion_cycle_denominator_gt_512b_of_23_dvd
#print axioms companion_cycle_denominator_gt_500b_of_47_dvd
#print axioms companion_cycle_denominator_gt_1040b_of_1081_dvd
#print axioms companion_premises_of_integer_cycle
#print axioms companion_divisor_instance
#print axioms coprimality_fails_nonreduced
#print axioms companion_divisor_choose_fails_nonprimitive
#print axioms companion_divisor_period_fails_nonprimitive

end ColoredCarry.CompanionDivisor
