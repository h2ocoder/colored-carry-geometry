import ColoredCarry.PrefixGap

/-! Growth factors for every finite shortened orbit, without a return hypothesis. -/
namespace ColoredCarry.QuarterShift
open ColoredCarry.ResonantClosure
local notation "O" => scalarOrbit 1

theorem step (x : ℤ) (a : Bool) (ha : x % 2 = digit a) :
    2 * (4 * scalarStep 1 x + 1) = (multiplier a : ℤ) * (4*x + 2) := by
  cases a <;> simp [scalarStep, multiplier, digit] at ha ⊢ <;> split_ifs <;> omega

def factors (x b : ℤ) : ℕ → ℤ
  | 0 => 1
  | n+1 => factors x b n * (4 * O x n + b)

theorem telescope (w : ℕ → Bool) (x : ℤ) (n : ℕ)
    (hw : ∀ i < n, O x i % 2 = digit (w i)) :
    2^n * (4 * O x n + 1) * factors x 1 n =
    3^oddCount w n * (4*x + 1) * factors x 2 n := by
  induction n with
  | zero => simp [factors, scalarOrbit, oddCount]
  | succ n ih =>
    have h := ih (fun i hi => hw i (by omega))
    have hs := step (O x n) (w n) (hw n (by omega))
    have hm : (3:ℤ)^oddCount w (n+1) =
        3^oddCount w n * (multiplier (w n) : ℤ) := by
      rw [oddCount]
      cases w n <;> simp [multiplier, pow_succ]
    rw [factors, factors, hm, scalarOrbit]
    calc
      _ = 2^n * (4 * O x n + 1) * factors x 1 n *
          (2 * (4 * scalarStep 1 (O x n) + 1)) := by ring
      _ = _ := by rw [h, hs]; ring

#print axioms step
#print axioms telescope
end ColoredCarry.QuarterShift
