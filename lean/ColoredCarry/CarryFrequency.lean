import ColoredCarry.PairedWindows

/-! The integer part of the fixed-count carry estimate. Reading pairs from
the end gives a modular frequency process. Its centered lifts satisfy an
integer recurrence with a small signed digit at each transition. -/

namespace ColoredCarry.CarryFrequency

open Finset

def Centered (M h : ℤ) : Prop := -M < 2*h ∧ 2*h < M

def Large (M h : ℤ) : Prop := 13*h ≤ -M ∨ M ≤ 13*h

instance (M h : ℤ) : Decidable (Large M h) := by unfold Large; infer_instance

def Path (M : ℤ) (b : ℕ → ℕ) (h d : ℕ → ℤ) (L : ℕ) : Prop :=
  ∀ i < L, 4*h (i+1) = (3:ℤ)^(b i)*h i + M*d i

/-- Equal digits at fixed pair counts recover the low 2L bits of the input. -/
theorem recover (M : ℤ) (b : ℕ → ℕ) (h g d : ℕ → ℤ) (L : ℕ)
    (hp : Path M b h d L) (gp : Path M b g d L) :
    (4:ℤ)^L ∣ h 0 - g 0 := by
  induction L generalizing b h g d with
  | zero => simp
  | succ L ih =>
    obtain ⟨z,hz⟩ := ih (fun i => b (i+1)) (fun i => h (i+1))
      (fun i => g (i+1)) (fun i => d (i+1))
      (fun i hi => hp (i+1) (by omega)) (fun i hi => gp (i+1) (by omega))
    change h 1 - g 1 = (4:ℤ)^L * z at hz
    have he : (3:ℤ)^(b 0)*(h 0-g 0) = 4*(h 1-g 1) := by
      rw [mul_sub, mul_sub, hp 0 (by omega), gp 0 (by omega)]
      ring
    have hd : (↑(4^(L+1) : ℕ) : ℤ) ∣ (↑(3^(b 0) : ℕ) : ℤ)*(h 0-g 0) := by
      refine ⟨z,?_⟩
      push_cast
      rw [he,hz,pow_succ]
      ring
    rw [Int.natCast_dvd, Int.natAbs_mul, Int.natAbs_natCast] at hd
    have hc : (4^(L+1) : ℕ).Coprime (3^(b 0)) :=
      ((show Nat.Coprime 4 3 by decide).pow_left _).pow_right _
    have hh := Int.natCast_dvd.mpr (hc.dvd_of_dvd_mul_left hd)
    push_cast at hh
    exact hh

theorem unique_start (M : ℤ) (b : ℕ → ℕ) (h g d : ℕ → ℤ) (L : ℕ)
    (hp : Path M b h d L) (gp : Path M b g d L)
    (hc : Centered M (h 0)) (gc : Centered M (g 0)) (hl : M ≤ 4^L) :
    h 0 = g 0 := by
  unfold Centered at hc gc
  apply sub_eq_zero.mp
  exact Int.eq_zero_of_dvd_of_natAbs_lt_natAbs (recover M b h g d L hp gp) (by omega)

theorem zero_digits (M : ℤ) (b : ℕ → ℕ) (h : ℕ → ℤ) (L : ℕ)
    (hp : Path M b h (fun _ => 0) L)
    (hc : Centered M (h 0)) (hl : M ≤ 4^L) : h 0 = 0 := by
  exact unique_start M b h (fun _ => 0) _ L hp (by simp [Path])
    hc (by unfold Centered at *; omega) hl

theorem digit_bound (M h g d : ℤ) (b : ℕ) (hb : b ≤ 2)
    (hc : Centered M h) (gc : Centered M g)
    (he : 4*g = (3:ℤ)^b*h + M*d) : -6 ≤ d ∧ d ≤ 6 := by
  unfold Centered at hc gc
  have hm : 0 < M := by omega
  have ht : -(13*M) < 2*(M*d) ∧ 2*(M*d) < 13*M := by
    rcases (show b = 0 ∨ b = 1 ∨ b = 2 by omega) with rfl|rfl|rfl <;>
      norm_num at he <;> omega
  constructor
  · by_contra! hh
    have := mul_le_mul_of_nonneg_left (show d ≤ -7 by omega) hm.le
    omega
  · by_contra! hh
    have := mul_le_mul_of_nonneg_left (show 7 ≤ d by omega) hm.le
    omega

theorem large_neighbor (M h g d : ℤ) (b : ℕ) (hb : b ≤ 2)
    (he : 4*g = (3:ℤ)^b*h + M*d) (hd : d ≠ 0) :
    Large M h ∨ Large M g := by
  unfold Large
  by_contra! hn
  have hm : 0 < M := by omega
  have ht : -M < M*d ∧ M*d < M := by
    rcases (show b = 0 ∨ b = 1 ∨ b = 2 by omega) with rfl|rfl|rfl <;>
      norm_num at he <;> omega
  rcases lt_or_gt_of_ne hd with hh|hh
  · have := mul_le_mul_of_nonneg_left (show d ≤ -1 by omega) hm.le
    omega
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ d by omega) hm.le
    omega

/-- A large frequency can be charged at most twice across adjacent digits. -/
theorem support (M : ℤ) (b : ℕ → ℕ) (h d : ℕ → ℤ) (L : ℕ)
    (hp : Path M b h d L) (hb : ∀ i < L, b i ≤ 2) :
    (∑ i ∈ range L, if d i = 0 then 0 else 1 : ℕ) ≤
      2 * ∑ i ∈ range (L+1), if Large M (h i) then 1 else 0 := by
  let f (i : ℕ) : ℕ := if Large M (h i) then 1 else 0
  have aux : (∑ i ∈ range L, if d i = 0 then 0 else 1 : ℕ) + f 0 + f L ≤
      2 * ∑ i ∈ range (L+1), f i := by
    induction L with
    | zero => simp; omega
    | succ L ih =>
      have prev := ih (fun i hi => hp i (by omega)) (fun i hi => hb i (by omega))
      have one : (if d L = 0 then 0 else 1 : ℕ) ≤ f L + f (L+1) := by
        split
        · omega
        · rename_i hd
          rcases large_neighbor _ _ _ _ _ (hb L (by omega)) (hp L (by omega)) hd with h1|h1
          · simp [f,h1]
          · simp [f,h1]
      rw [sum_range_succ, sum_range_succ f (L+1)]
      omega
  exact le_trans (by exact Nat.le_add_right_of_le (Nat.le_add_right _ _)) aux

end ColoredCarry.CarryFrequency
