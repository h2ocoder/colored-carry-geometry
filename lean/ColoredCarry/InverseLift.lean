import ColoredCarry.ResonantClosure

/-! Integer progression at an odd inverse step. No height condition is assumed. -/
namespace ColoredCarry.InverseLift

theorem dyadic_unit (t : ℕ) : (2:ℤ)^t % 3 = 1 ∨ (2:ℤ)^t % 3 = 2 := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [pow_succ]
    omega

theorem digit_unique (t : ℕ) (z : ℤ) :
    ∃! q : ℤ, 0 ≤ q ∧ q < 3 ∧ (z + (2:ℤ)^t*q) % 3 = 2 := by
  have hu := dyadic_unit t
  by_cases h : z % 3 = 2
  · refine ⟨0, by simp [h], ?_⟩
    rintro q ⟨hq,hq',hr⟩
    rcases (show q = 0 ∨ q = 1 ∨ q = 2 by omega) with rfl | rfl | rfl <;>
      (try simp only [mul_zero, mul_one] at hr) <;> omega
  by_cases h' : (z + (2:ℤ)^t) % 3 = 2
  · refine ⟨1, by simp [h'], ?_⟩
    rintro q ⟨hq,hq',hr⟩
    rcases (show q = 0 ∨ q = 1 ∨ q = 2 by omega) with rfl | rfl | rfl <;>
      (try simp only [mul_zero, mul_one] at hr) <;> omega
  · refine ⟨2, by omega, ?_⟩
    rintro q ⟨hq,hq',hr⟩
    rcases (show q = 0 ∨ q = 1 ∨ q = 2 by omega) with rfl | rfl | rfl <;>
      (try simp only [mul_zero, mul_one] at hr) <;> omega

theorem odd_family (t : ℕ) (z q : ℤ) (hq : (z + (2:ℤ)^t*q) % 3 = 2) :
    ∃ u : ℤ, ∀ j : ℤ, (u + 2^(t+1)*j) % 2 = 1 ∧
      scalarStep 1 (u + 2^(t+1)*j) = z + 2^t*(q + 3*j) := by
  let u := (2*(z + 2^t*q)-1)/3
  have eq : 3*u+1 = 2*(z + 2^t*q) := by unfold u; omega
  refine ⟨u, fun j => ?_⟩
  have h : 3*(u+2^(t+1)*j)+1 = 2*(z+2^t*(q+3*j)) := by
    rw [show 3*(u+2^(t+1)*j)+1 = (3*u+1)+3*2^(t+1)*j by ring, eq]
    ring
  have ho : (u + 2^(t+1)*j) % 2 = 1 := by omega
  refine ⟨ho, ?_⟩
  rw [scalarStep, ite_eq_right (by omega), h]
  omega

#print axioms digit_unique
#print axioms odd_family
end ColoredCarry.InverseLift

namespace ColoredCarry.ResonantClosure

/-- A product modulus larger than both nonnegative carries suffices.
The bounds and divisibility are hypotheses, independently of their source. -/
theorem bounded_displacement_realizes (w : ℕ → Bool) (n : ℕ) (x e m : ℤ)
    (hc : 0 ≤ C w n ∧ C w n < m)
    (ht : 0 ≤ D w n * x + 2^n*e ∧ D w n * x + 2^n*e < m)
    (hd : m ∣ C w n - (D w n * x + 2^n*e)) :
    (∀ i < n, scalarOrbit 1 x i % 2 = digit (w i)) ∧
    scalarOrbit 1 x n = x+e := by
  have he : C w n = D w n * x + 2^n*e := by
    rcases lt_trichotomy (C w n) (D w n*x+2^n*e) with h|h|h
    · have hneg := dvd_neg.mpr hd
      have hle := Int.le_of_dvd (by omega) hneg
      omega
    · exact h
    · have hle := Int.le_of_dvd (by omega) hd
      omega
  apply realize_endpoint
  unfold numerator
  rw [he]
  unfold D
  ring

#print axioms bounded_displacement_realizes
end ColoredCarry.ResonantClosure
