import ColoredCarry.DropSum

/-! Cleared identities for a parity word and its reversal. The backward states
are indexed at the same boundaries as the forward states. All operations
here are integer identities with an arbitrary common scale d. -/
namespace ColoredCarry.DualSum

open ColoredCarry.ResonantClosure
open ColoredCarry.DropSum

def Follows (d : ℤ) (w : ℕ → Bool) (f : ℕ → ℤ) (n : ℕ) : Prop :=
  ∀ i < n, 2 * f (i+1) = (multiplier (w i) : ℤ) * f i + digit (w i) * d

def Backward (d : ℤ) (w : ℕ → Bool) (g : ℕ → ℤ) (n : ℕ) : Prop :=
  ∀ i < n, 2 * g i = (multiplier (w i) : ℤ) * g (i+1) + digit (w i) * d

def marked (w : ℕ → Bool) (f : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => marked w f n + digit (w n) * f n

def correction (w : ℕ → Bool) : ℕ → ℤ
  | 0 => 0
  | n+1 => 2 * correction w n + digit (w n) * C w n

theorem state_eq (d : ℤ) (w : ℕ → Bool) (f : ℕ → ℤ) (n : ℕ)
    (hf : Follows d w f n) :
    2^n * f n = 3^oddCount w n * f 0 + C w n * d := by
  induction n with
  | zero => simp [oddCount, C]
  | succ n ih =>
    have h := ih (fun i hi => hf i (by omega))
    have hs := hf n (by omega)
    rw [pow_succ, mul_assoc, hs, mul_add, mul_left_comm ((2:ℤ)^n) (multiplier (w n) : ℤ), h]
    rw [C, oddCount]
    cases w n <;> simp [multiplier, pow_succ] <;> ring

theorem marked_eq (d : ℤ) (w : ℕ → Bool) (f : ℕ → ℤ) (n : ℕ)
    (hf : Follows d w f n) :
    2^n * marked w f n = 2 * (revCarry w n * f 0 + d * correction w n) := by
  induction n with
  | zero => simp [marked, revCarry, correction]
  | succ n ih =>
    have hpre : Follows d w f n := fun i hi => hf i (by omega)
    have h := ih hpre
    have hs := state_eq d w f n hpre
    rw [marked, revCarry, correction, pow_succ, mul_comm ((2:ℤ)^n) 2, mul_assoc,
      mul_add ((2:ℤ)^n), h, mul_left_comm ((2:ℤ)^n) (digit (w n)), hs]
    ring

theorem product_mod (w : ℕ → Bool) (f : ℕ → ℤ) (n : ℕ)
    (hf : Follows (D w n) w f n) (hzero : f 0 = C w n) :
    D w n ∣ 2^n * marked w f n - 2 * C w n * revCarry w n := by
  refine ⟨2 * correction w n, ?_⟩
  rw [marked_eq _ _ _ _ hf, hzero]
  ring

theorem dual_telescoping (d : ℤ) (w : ℕ → Bool) (f g : ℕ → ℤ) (n : ℕ)
    (hf : Follows d w f n) (hg : Backward d w g n) :
    2 * (f n * g n - f 0 * g 0) =
      d * (marked w (fun i => g (i+1)) n - marked w f n) := by
  induction n with
  | zero => simp [marked]
  | succ n ih =>
    have h := ih (fun i hi => hf i (by omega)) (fun i hi => hg i (by omega))
    have a := hf n (by omega)
    have b := hg n (by omega)
    simp only [marked]
    calc
      _ = 2 * (f n * g n - f 0 * g 0) + (2 * f (n+1)) * g (n+1) - f n * (2 * g n) := by ring
      _ = _ := by rw [h, a, b]; ring

theorem reverse_sum_eq (d : ℤ) (w : ℕ → Bool) (f g : ℕ → ℤ) (n : ℕ)
    (hd : d ≠ 0) (hf : Follows d w f n) (hg : Backward d w g n)
    (hx : f n = f 0) (hy : g n = g 0) :
    marked w (fun i => g (i+1)) n = marked w f n := by
  have h := dual_telescoping d w f g n hf hg
  rw [hx, hy, sub_self, mul_zero] at h
  exact sub_eq_zero.mp ((mul_eq_zero.mp h.symm).resolve_left hd)

#print axioms product_mod
#print axioms reverse_sum_eq

end ColoredCarry.DualSum
