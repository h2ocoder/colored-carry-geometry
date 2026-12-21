import Mathlib.NumberTheory.Padics.PadicNorm
import ColoredCarry.Precision

/-! Rigidity of a rational affine map on five distinct signed powers
of three. Applied to partitions on the large axis of a three-shift grid. -/

namespace ColoredCarry.SignedPowers

local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
local notation "N" => padicNorm 3

/-- The product formula using just the two relevant absolute values. -/
def Power (x : ℚ) : Prop := N x * |x| = 1

theorem Power.ne {x : ℚ} (hx : Power x) : x ≠ 0 := by
  intro h
  simp [Power, h] at hx

theorem Power.div {x y : ℚ} (hx : Power x) (hy : Power y) : Power (x/y) := by
  unfold Power at *
  rw [padicNorm.div, abs_div, ← mul_div_mul_comm, hx, hy]
  norm_num

theorem nat_three (n : ℕ) : Power ((3 : ℚ) ^ n) := by
  induction n with
  | zero => simp [Power]
  | succ n ih =>
    have h : N 3 = (3 : ℚ)⁻¹ := by
      exact_mod_cast padicNorm.padicNorm_p (p := 3) (by decide)
    unfold Power at *
    rw [pow_succ, padicNorm.mul, abs_mul, h, mul_mul_mul_comm, ih]
    norm_num

theorem signed {x : ℚ} {k : ℤ} (h : x = (3 : ℚ) ^ k ∨ x = - (3 : ℚ) ^ k) :
    Power x := by
  have ht : Power ((3 : ℚ) ^ k) := by
    cases k with
    | ofNat n => simpa using nat_three n
    | negSucc n =>
      have hc := (nat_three 0).div (nat_three (n+1))
      simpa [zpow_negSucc] using hc
  rcases h with rfl | rfl
  · exact ht
  · simpa [Power] using ht

theorem up_to_sign {x y : ℚ} (hx : Power x) (hy : Power y) (h : N x = N y) :
    x = y ∨ x = -y := by
  have hn : N x ≠ 0 := padicNorm.nonzero hx.ne
  unfold Power at hx hy
  apply abs_eq_abs.mp
  apply mul_left_cancel₀ hn
  rw [hx, h, hy]

private theorem ball_norm {x c : ℚ} (h : N (x-c) < N c) : N x = N c := by
  have u := padicNorm.add_eq_max_of_ne h.ne
  rwa [sub_add_cancel, max_eq_right h.le] at u

/-- A strict ball away from zero contains at most one signed power.
Two opposite powers are separated by their full 3-adic radius. -/
theorem strict_ball {x y c : ℚ} (hx : Power x) (hy : Power y)
    (ha : N (x-c) < N c) (hb : N (y-c) < N c) : x = y := by
  have nx := ball_norm ha
  obtain he | he := up_to_sign hx hy (nx.trans (ball_norm hb).symm)
  · exact he
  have h2 : N 2 = 1 := by
    exact_mod_cast (padicNorm.nat_eq_one_iff (p := 3) 2).mpr (by decide)
  have h := padicNorm.nonarchimedean (q := x-c) (r := -(y-c)) (p := 3)
  rw [padicNorm.neg] at h
  have t : x-c + -(y-c) = 2*x := by rw [he]; ring
  rw [t, padicNorm.mul, h2, one_mul, nx] at h
  exact (not_lt_of_ge h (max_lt ha hb)).elim

private theorem close_ratio {x a b : ℚ} (hx : Power x) (h : N b < N (a*x)) :
    N ((a*x+b)/x - a) < N a := by
  have pos : 0 < N x := (padicNorm.nonneg x).lt_of_ne (padicNorm.nonzero hx.ne).symm
  rw [add_div, mul_div_cancel_right₀ _ hx.ne, add_sub_cancel_left, padicNorm.div,
      div_lt_iff₀ pos, ← padicNorm.mul]
  exact h

private def tag (a b x : ℚ) : Fin 4 :=
  if N (a*x) < N b then 0 else if N b < N (a*x) then 1 else if x < 0 then 2 else 3

private theorem tag_inj {a b x y : ℚ} (ha : a ≠ 0) (hb : b ≠ 0)
    (hx : Power x) (hy : Power y) (hhx : Power (a*x+b)) (hhy : Power (a*y+b))
    (h : tag a b x = tag a b y) : x = y := by
  unfold tag at h
  by_cases h1 : N (a*x) < N b
  · have h2 : N (a*y) < N b := by
      by_contra he
      rw [ite_eq_left h1, ite_eq_right he] at h
      split_ifs at h <;> contradiction
    have he := strict_ball (c := b) hhx hhy (by simpa using h1) (by simpa using h2)
    exact mul_left_cancel₀ ha (add_right_cancel he)
  have h2 : ¬ N (a*y) < N b := by
    intro he
    rw [ite_eq_right h1, ite_eq_left he] at h
    split_ifs at h <;> contradiction
  rw [ite_eq_right h1, ite_eq_right h2] at h
  by_cases h3 : N b < N (a*x)
  · have h4 : N b < N (a*y) := by
      by_contra he
      rw [ite_eq_left h3, ite_eq_right he] at h
      split at h <;> contradiction
    have he := strict_ball (hhx.div hx) (hhy.div hy)
      (close_ratio hx h3) (close_ratio hy h4)
    rw [div_eq_div_iff hx.ne hy.ne] at he
    exact mul_left_cancel₀ hb (show b*x = b*y by linear_combination -he)
  have h4 : ¬ N b < N (a*y) := by
    intro he
    rw [ite_eq_right h3, ite_eq_left he] at h
    split at h <;> contradiction
  have hn : N (a*x) = N (a*y) := (le_antisymm (le_of_not_gt h3) (le_of_not_gt h1)).trans
    (le_antisymm (le_of_not_gt h2) (le_of_not_gt h4))
  rw [padicNorm.mul, padicNorm.mul] at hn
  obtain he | he := up_to_sign hx hy (mul_left_cancel₀ (padicNorm.nonzero ha) hn)
  · exact he
  rw [ite_eq_right h3, ite_eq_right h4] at h
  split_ifs at h <;> first | contradiction | linarith

/-- At most four distinct signed powers if the translation is nonzero. -/
theorem affine_rigid {ι : Type*} [Fintype ι] (hsize : 5 ≤ Fintype.card ι)
    {a b : ℚ} (ha : a ≠ 0) (x : ι → ℚ) (hi : Function.Injective x)
    (hx : ∀ i, Power (x i)) (hy : ∀ i, Power (a*x i+b)) : b = 0 := by
  by_contra hb
  have h : Function.Injective (fun i => tag a b (x i)) :=
    fun i j he => hi (tag_inj ha hb (hx i) (hx j) (hy i) (hy j) he)
  have hu := Fintype.card_le_of_injective _ h
  rw [Fintype.card_fin] at hu
  omega

/-- Independent nonzero normalizations of the two sets are allowed. -/
theorem scaled_rigid {ι : Type*} [Fintype ι] (hsize : 5 ≤ Fintype.card ι)
    {a b c d : ℚ} (ha : a ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0)
    (x : ι → ℚ) (hi : Function.Injective x) (hx : ∀ i, Power (x i / c))
    (hy : ∀ i, Power ((a*x i+b) / d)) : b = 0 := by
  have hi' : Function.Injective (fun i => x i / c) :=
    fun _ _ h => hi ((div_left_inj' hc).mp h)
  have h := affine_rigid (b := b/d) hsize (div_ne_zero (mul_ne_zero ha hc) hd)
    _ hi' hx (fun i => by
      have h : a*c/d * (x i / c) + b/d = (a*x i+b) / d := by
        field_simp
      rw [h]
      exact hy i)
  exact (div_eq_zero_iff.mp h).resolve_right hd

end ColoredCarry.SignedPowers
