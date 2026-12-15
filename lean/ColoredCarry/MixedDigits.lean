import ColoredCarry.CarryFrequency

/-! A mixed character tests the dyadic input together with an odd-modulus
carry. Read pairs forward. Scale their centered phases by a common positive
denominator P. Equal digits now recover a power of three. -/

namespace ColoredCarry.MixedDigits

open Finset

def Path (P : ℤ) (b : ℕ → ℕ) (h d : ℕ → ℤ) (L : ℕ) : Prop :=
  ∀ i < L, 4*h i = (3:ℤ)^(b i)*h (i+1) + P*d i

theorem telescope (P : ℤ) (b : ℕ → ℕ) (h g d : ℕ → ℤ) (L : ℕ)
    (hp : Path P b h d L) (gp : Path P b g d L) :
    (4:ℤ)^L*(h 0-g 0) = (3:ℤ)^(∑ i ∈ range L, b i)*(h L-g L) := by
  induction L with
  | zero => simp
  | succ L ih =>
    have prev := ih (fun i hi => hp i (by omega)) (fun i hi => gp i (by omega))
    have he : 4*(h L-g L) = (3:ℤ)^(b L)*(h (L+1)-g (L+1)) := by
      rw [mul_sub,hp L (by omega),gp L (by omega)]
      ring
    rw [pow_succ',mul_assoc,prev,mul_left_comm,he,sum_range_succ,pow_add,mul_assoc]

theorem recover (P : ℤ) (b : ℕ → ℕ) (h g d : ℕ → ℤ) (L : ℕ)
    (hp : Path P b h d L) (gp : Path P b g d L) :
    (3:ℤ)^(∑ i ∈ range L, b i) ∣ h 0-g 0 := by
  let t := ∑ i ∈ range L, b i
  have hd : (↑(3^t : ℕ) : ℤ) ∣ (↑(4^L : ℕ) : ℤ)*(h 0-g 0) := by
    refine ⟨h L-g L,?_⟩
    push_cast
    exact telescope P b h g d L hp gp
  rw [Int.natCast_dvd, Int.natAbs_mul, Int.natAbs_natCast] at hd
  have hc : (3^t : ℕ).Coprime (4^L) :=
    ((show Nat.Coprime 3 4 by decide).pow_left _).pow_right _
  have hh := Int.natCast_dvd.mpr (hc.dvd_of_dvd_mul_left hd)
  push_cast at hh
  exact hh

/-- Four times the absolute phase, clipped at the common denominator. -/
def clip (P h : ℤ) := min P (4*(h.natAbs:ℤ))

theorem step (P h g d : ℤ) (b : ℕ) (hb : b ≤ 2) (hP : 0 < P)
    (he : 4*h = (3:ℤ)^b*g + P*d) (hd : d ≠ 0) :
    4*P ≤ 4*clip P h + 9*clip P g := by
  have hv : P ≤ P*d ∨ P*d ≤ -P := by
    rcases lt_or_gt_of_ne hd with h1|h1
    · right
      have := mul_le_mul_of_nonneg_left (show d ≤ -1 by omega) hP.le
      omega
    · left
      have := mul_le_mul_of_nonneg_left (show 1 ≤ d by omega) hP.le
      omega
  unfold clip
  rcases (show b = 0 ∨ b = 1 ∨ b = 2 by omega) with rfl|rfl|rfl <;>
    norm_num at he <;> omega

theorem local_energy (P h g d : ℤ) (b : ℕ) (hb : b ≤ 2) (hP : 0 < P)
    (he : 4*h = (3:ℤ)^b*g + P*d) :
    (if d = 0 then 0 else 16*P^2) ≤ 52*(clip P h)^2 + 117*(clip P g)^2 := by
  split
  · positivity
  · rename_i hd
    have hs := step _ _ _ _ _ hb hP he hd
    have ht := sq_le_sq' (by omega : -(4*clip P h + 9*clip P g) ≤ 4*P) hs
    calc
      16*P^2 = (4*P)^2 := by ring
      _ ≤ (4*clip P h + 9*clip P g)^2 := ht
      _ ≤ (4*clip P h + 9*clip P g)^2 + 36*(clip P h-clip P g)^2 :=
        le_add_of_nonneg_right (by positivity)
      _ = _ := by ring

/-- Each interior phase pays at most 52+117 in the summed inequality. -/
theorem energy (P : ℤ) (b : ℕ → ℕ) (h d : ℕ → ℤ) (L : ℕ)
    (hP : 0 < P) (hp : Path P b h d L) (hb : ∀ i < L, b i ≤ 2) :
    (∑ i ∈ range L, if d i = 0 then 0 else 16*P^2) ≤
      169 * ∑ i ∈ range (L+1), (clip P (h i))^2 := by
  let f (i : ℕ) := (clip P (h i))^2
  have h1 : (∑ i ∈ range L, if d i = 0 then 0 else 16*P^2) ≤
      ∑ i ∈ range L, (52*f i + 117*f (i+1)) :=
    sum_le_sum fun i hi => local_energy _ _ _ _ _ (hb i (mem_range.mp hi))
      hP (hp i (mem_range.mp hi))
  have ha : ∑ i ∈ range L, f i ≤ ∑ i ∈ range (L+1), f i := by
    rw [sum_range_succ]
    exact le_add_of_nonneg_right (sq_nonneg _)
  have hb' : ∑ i ∈ range L, f (i+1) ≤ ∑ i ∈ range (L+1), f i := by
    rw [sum_range_succ' f]
    exact le_add_of_nonneg_right (sq_nonneg _)
  rw [sum_add_distrib, ← mul_sum, ← mul_sum] at h1
  change _ ≤ 169 * ∑ i ∈ range (L+1), f i
  omega

end ColoredCarry.MixedDigits
