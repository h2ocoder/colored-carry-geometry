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
    rw [evenCharge, oddCount]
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
/-! Formalization sprint: the elementary shifted-carry bounds used
in Ordinary-time-prime-spacing and Growing-peak-overlap. The
even-input witness is essential: an all-odd arc has zero carry. -/

theorem evenCharge_nonneg (w : ℕ → Bool) (n : ℕ) :
    0 ≤ evenCharge w n := by
  induction n with
  | zero => simp [evenCharge]
  | succ n ih =>
    have hp : (0 : ℤ) ≤ 2^n := by positivity
    rw [evenCharge]
    cases w n <;> simp [multiplier] <;> omega

theorem evenCharge_bound (w : ℕ → Bool) (n : ℕ) :
    evenCharge w n + 2^n ≤ (3 : ℤ)^n := by
  induction n with
  | zero => simp [evenCharge]
  | succ n ih =>
    have hc := evenCharge_nonneg w n
    have hp : (0 : ℤ) ≤ 2^n := by positivity
    rw [evenCharge, pow_succ, pow_succ]
    cases w n <;> simp [multiplier] <;> omega

theorem evenCharge_pos (w : ℕ → Bool) (n : ℕ)
    (h : ∃ i < n, w i = false) : 0 < evenCharge w n := by
  induction n with
  | zero =>
    obtain ⟨i, hi, _⟩ := h
    omega
  | succ n ih =>
    obtain ⟨i, hi, hw⟩ := h
    by_cases e : i = n
    · subst i
      have hc := evenCharge_nonneg w n
      have hp : (0 : ℤ) < 2^n := by positivity
      rw [evenCharge, hw]
      simp [multiplier] <;> omega
    · have hc := ih ⟨i, by omega, hw⟩
      have hp : (0 : ℤ) ≤ 2^n := by positivity
      rw [evenCharge]
      cases w n <;> simp [multiplier] <;> omega

theorem evenCharge_endpoint (w : ℕ → Bool) (n : ℕ) (x : ℤ)
    (hx : ∀ i < n, scalarOrbit 1 x i % 2 = digit (w i)) :
    (2 : ℤ)^n * (scalarOrbit 1 x n + 1) =
      3^oddCount w n * (x + 1) + evenCharge w n := by
  have h := prefix_numerator w n x hx
  unfold numerator at h
  rw [evenCharge_eq]
  unfold D
  nlinarith [h]

/-- An even input separates endpoints sharing a common divisor.
This is the finite arithmetic premise of the prime spacing
argument; no density or analytic estimates are asserted here. -/
theorem evenCharge_common_bound (w : ℕ → Bool) (n : ℕ) (x m : ℤ)
    (hx : ∀ i < n, scalarOrbit 1 x i % 2 = digit (w i))
    (he : ∃ i < n, w i = false)
    (h0 : m ∣ x + 1) (h1 : m ∣ scalarOrbit 1 x n + 1) :
    m ≤ (3 : ℤ)^n - 2^n := by
  have ha := evenCharge_endpoint w n x hx
  have hd : m ∣ evenCharge w n := by
    rw [show evenCharge w n =
      (2 : ℤ)^n * (scalarOrbit 1 x n + 1) -
        3^oddCount w n * (x + 1) by linarith]
    exact dvd_sub (dvd_mul_of_dvd_right h1 _) (dvd_mul_of_dvd_right h0 _)
  have hm := Int.le_of_dvd (evenCharge_pos w n he) hd
  have hb := evenCharge_bound w n
  omega

#print axioms evenCharge_nonneg
#print axioms evenCharge_bound
#print axioms evenCharge_pos
#print axioms evenCharge_endpoint
#print axioms evenCharge_common_bound

end ColoredCarry.ResonantClosure
