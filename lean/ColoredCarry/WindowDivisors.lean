import ColoredCarry.PrimeCuts

/-! Two scalar words of the same length share a prefix after rotation.
A common factor of both cancellations divides a short carry difference
or a short difference of powers. -/

namespace ColoredCarry.WindowDivisors

/-- Cancel a unit and bound a common divisor by a short nonzero difference. -/
theorem difference (m u : ℕ) (a b : ℕ) (c : ℤ)
    (hu : m.Coprime u) (ha : (m:ℤ) ∣ c + (u:ℤ)*a) (hb : (m:ℤ) ∣ c + (u:ℤ)*b)
    (hne : a ≠ b) (B : ℕ) (h1 : a < B) (h2 : b < B) : m < B := by
  have h := dvd_sub ha hb
  rw [add_sub_add_left_eq_sub, ← mul_sub, Int.natCast_dvd, Int.natAbs_mul,
    Int.natAbs_natCast] at h
  have hh := Nat.le_of_dvd (by omega : 0 < ((a:ℤ)-b).natAbs) (hu.dvd_of_dvd_mul_left h)
  omega

/-- Equal suffix counts. The two suffix carries are distinct and each < 3^r. -/
theorem equal_counts (m k r a b p t : ℕ) (hu : m.Coprime 2)
    (ha : m ∣ 3^t*p + 2^k*a) (hb : m ∣ 3^t*p + 2^k*b)
    (hne : a ≠ b) (h1 : a < 3^r) (h2 : b < 3^r) : m < 3^r := by
  apply difference m (2^k) a b (↑(3^t*p : ℕ)) (hu.pow_right k) _ _ hne _ h1 h2
  · exact_mod_cast ha
  · exact_mod_cast hb

/-- Unequal counts. Here k counts ones in the common prefix and n is the
whole length. The signs of the two closing denominators are unrestricted. -/
theorem unequal_counts (m k r a b n : ℕ) (hu : m.Coprime 3)
    (ha : (m:ℤ) ∣ (2:ℤ)^n - 3^(k+a)) (hb : (m:ℤ) ∣ (2:ℤ)^n - 3^(k+b))
    (hne : a ≠ b) (h1 : a ≤ r) (h2 : b ≤ r) : m < 3^r := by
  have aux (i j : ℕ) (hi : (m:ℤ) ∣ (2:ℤ)^n - 3^(k+i))
      (hj : (m:ℤ) ∣ (2:ℤ)^n - 3^(k+j)) (hlt : i < j) (hle : j ≤ r) : m < 3^r := by
    have hd := dvd_sub hi hj
    rw [sub_sub_sub_cancel_left, show k+j = k+i+(j-i) by omega,
      pow_add (3:ℤ) (k+i), ← mul_sub_one] at hd
    have he : m ∣ 3^(k+i) * (3^(j-i) - 1 : ℕ) := by
      have hp : 1 ≤ 3^(j-i) := Nat.one_le_pow _ _ (by decide)
      have hh : (m:ℤ) ∣ (↑(3^(k+i) * (3^(j-i)-1) : ℕ) : ℤ) := by
        push_cast [hp]
        exact hd
      exact_mod_cast hh
    have hl : 3^0 < (3:ℕ)^(j-i) := Nat.pow_lt_pow_right (by decide) (by omega)
    have hh := Nat.le_of_dvd (by omega : 0 < (3:ℕ)^(j-i)-1)
      ((hu.pow_right _).dvd_of_dvd_mul_left he)
    have := Nat.pow_le_pow_right (by decide : 0 < 3) (by omega : j-i ≤ r)
    omega
  rcases lt_or_gt_of_ne hne with h|h
  · exact aux a b ha hb h h2
  · exact aux b a hb ha h h1

end ColoredCarry.WindowDivisors
