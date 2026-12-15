import ColoredCarry.PrefixGap
import Mathlib.Tactic.Linarith

/-! Even-input charges in the x+1 coordinate, cleared of denominators. -/
namespace ColoredCarry.ResonantClosure

def evenCharge (w : ℕ → Bool) : ℕ → ℤ
  | 0 => 0
  | j+1 => (multiplier (w j) : ℤ) * evenCharge w j +
      (if w j then 0 else 2^j)

theorem evenCharge_eq (w : ℕ → Bool) (n : ℕ) :
    evenCharge w n = C w n + D w n := by
  unfold D
  induction n with
  | zero => simp [evenCharge, C, oddCount]
  | succ n ih =>
    rw [evenCharge, ih, C, oddCount]
    cases w n <;> simp [digit, multiplier, pow_succ] <;> ring

theorem evenCharge_prefix (w : ℕ → Bool) (k n : ℕ) (h : k ≤ n) :
    (3:ℤ) ^ oddCount w n * evenCharge w k ≤
      3 ^ oddCount w k * evenCharge w n := by
  induction n, h using Nat.le_induction with
  | base => exact le_rfl
  | succ n _ ih =>
    rw [evenCharge w (n+1), oddCount w (n+1)]
    have hp : (0:ℤ) ≤ 3 ^ oddCount w k * 2 ^ n := by positivity
    cases w n <;> simp [multiplier, pow_succ] <;> nlinarith

theorem cycle_evenCharge {w : ℕ → Bool} {x : ℤ} {n : ℕ}
    (hx : Realizes w x n) :
    evenCharge w n = D w n * (x + 1) := by
  have h := prefix_numerator w n x hx.1
  rw [hx.2] at h
  unfold numerator at h
  rw [evenCharge_eq]
  unfold D
  nlinarith [h]

#print axioms evenCharge_eq
#print axioms evenCharge_prefix
#print axioms cycle_evenCharge
end ColoredCarry.ResonantClosure
