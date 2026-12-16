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
/-! The exact reduced closing denominator of a realized nonempty arc.
The denominator is odd even when its odd count is zero. The result
does not assume a return or a positive denominator. -/

theorem denominator_odd (w : ℕ → Bool) (k : ℕ) (hk : 0 < k) :
    D w k % 2 = 1 := by
  have h3 (s : ℕ) : (3 : ℤ)^s % 2 = 1 := by
    induction s with
    | zero => decide
    | succ s ih =>
      rw [pow_succ]
      omega
  cases k with
  | zero => omega
  | succ k =>
    unfold D
    rw [pow_succ (2 : ℤ) k]
    have h := h3 (oddCount w (k+1))
    omega

/-- Every common divisor of D and the carry is precisely a common
divisor of D and the actual endpoint displacement. -/
theorem carry_dvd_iff_displacement (w : ℕ → Bool) (k : ℕ) (x m : ℤ)
    (hk : 0 < k)
    (hx : ∀ i < k, scalarOrbit 1 x i % 2 = digit (w i))
    (hd : m ∣ D w k) :
    m ∣ C w k ↔ m ∣ scalarOrbit 1 x k - x := by
  have hm : m % 2 = 1 := by
    have hD := denominator_odd w k hk
    obtain ⟨a, ha⟩ := hd
    rcases Int.emod_two_eq_zero_or_one m with h | h
    · rw [ha, Int.mul_emod, h, zero_mul] at hD
      omega
    · exact h
  have hm' : m = 2*(m/2)+1 := by omega
  have hc := carry_displacement w k x hx
  constructor
  · intro h
    have h' := dvd_sub h (dvd_mul_of_dvd_left hd x)
    rw [hc, show D w k * x + 2^k * (scalarOrbit 1 x k - x) - D w k * x =
      2^k * (scalarOrbit 1 x k - x) by ring] at h'
    exact remove_twos hm' k _ h'
  · intro h
    rw [hc]
    exact dvd_add (dvd_mul_of_dvd_left hd x) (dvd_mul_of_dvd_right h _)

/-- Natural gcds of signed integer magnitudes, with no sign ambiguity.
Dividing the same positive D by either gcd gives the same reduced
denominator. A nonempty word is essential for the oddness argument. -/
theorem carry_displacement_gcd (w : ℕ → Bool) (k : ℕ) (x : ℤ)
    (hk : 0 < k)
    (hx : ∀ i < k, scalarOrbit 1 x i % 2 = digit (w i)) :
    Nat.gcd (D w k).natAbs (C w k).natAbs =
      Nat.gcd (D w k).natAbs (scalarOrbit 1 x k - x).natAbs := by
  apply Nat.dvd_antisymm
  · let g := Nat.gcd (D w k).natAbs (C w k).natAbs
    have hd : (g : ℤ) ∣ D w k := Int.natCast_dvd.mpr (Nat.gcd_dvd_left _ _)
    have hc : (g : ℤ) ∣ C w k := Int.natCast_dvd.mpr (Nat.gcd_dvd_right _ _)
    have he := (carry_dvd_iff_displacement w k x (g : ℤ) hk hx hd).mp hc
    exact Nat.dvd_gcd (Int.natCast_dvd.mp hd) (Int.natCast_dvd.mp he)
  · let g := Nat.gcd (D w k).natAbs (scalarOrbit 1 x k - x).natAbs
    have hd : (g : ℤ) ∣ D w k := Int.natCast_dvd.mpr (Nat.gcd_dvd_left _ _)
    have he : (g : ℤ) ∣ scalarOrbit 1 x k - x :=
      Int.natCast_dvd.mpr (Nat.gcd_dvd_right _ _)
    have hc := (carry_dvd_iff_displacement w k x (g : ℤ) hk hx hd).mpr he
    exact Nat.dvd_gcd (Int.natCast_dvd.mp hd) (Int.natCast_dvd.mp hc)

#print axioms denominator_odd
#print axioms carry_dvd_iff_displacement
#print axioms carry_displacement_gcd

end ColoredCarry.ResonantClosure
