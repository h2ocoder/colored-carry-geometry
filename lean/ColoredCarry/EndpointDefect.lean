import ColoredCarry.PrefixGap

/-! The displacement of a segment is determined by a carry residue
whenever the available odd divisor is wider than its displacement interval. -/
namespace ColoredCarry.ResonantClosure

theorem carry_displacement (w : ℕ → Bool) (k : ℕ) (x : ℤ)
    (hx : ∀ i < k, scalarOrbit 1 x i % 2 = digit (w i)) :
    C w k = D w k * x + 2^k * (scalarOrbit 1 x k - x) := by
  have h := prefix_numerator w k x hx
  unfold numerator at h
  unfold D
  rw [show ((2:ℤ)^k - 3^oddCount w k)*x + 2^k*(scalarOrbit 1 x k-x) = 2^k*scalarOrbit 1 x k - 3^oddCount w k*x by ring]
  omega

private theorem remove_twos {m r : ℤ} (hm : m = 2*r+1)
    (k : ℕ) (z : ℤ) (h : m ∣ 2^k*z) : m ∣ z := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    apply ih
    rw [pow_succ', mul_assoc] at h
    have hh := dvd_sub (dvd_mul_right m ((2:ℤ)^k*z)) (dvd_mul_of_dvd_right h r)
    rw [show m * ((2:ℤ)^k*z) - r*(2*(2^k*z)) = 2^k*z by rw [hm]; ring] at hh
    exact hh

theorem displacement_unique {m r d x y e f : ℤ} (k : ℕ)
    (hm : m = 2*r+1) (hd : m ∣ d)
    (hc : m ∣ (d*x + 2^k*e) - (d*y + 2^k*f))
    (lo : e-f < m) (hi : f-e < m) : e = f := by
  have h : m ∣ 2^k*(e-f) := by
    rw [show (2:ℤ)^k*(e-f) = ((d*x+2^k*e)-(d*y+2^k*f))-d*(x-y) by ring]
    exact dvd_sub hc (dvd_mul_of_dvd_left hd _)
  have hh := remove_twos hm k (e-f) h
  rcases lt_trichotomy e f with he|he|he
  · have hn : m ∣ f-e := by rw [← neg_sub]; exact dvd_neg.mpr hh
    exact False.elim (hi.not_ge (Int.le_of_dvd (by omega) hn))
  · exact he
  · exact False.elim (lo.not_ge (Int.le_of_dvd (by omega) hh))

#print axioms carry_displacement
#print axioms displacement_unique
end ColoredCarry.ResonantClosure
