import ColoredCarry.CompanionBound

/-!
# Divisor-sensitive companion bound

Arithmetic core of the totient ranking argument. The count of residues
coprime to 6*d, the rank product, and the short-t case remain paper proofs.
No sorry or new axioms; check CI before claiming verification.
-/

namespace ColoredCarry

theorem divisor_rank_factor (r h B u j a : ℕ)
    (hh : 0 < h) (hr : r*h ≤ 3*B*u) (ha : B*j ≤ h*a) :
    (3*a+r)*j ≤ 3*a*(j+u) := by
  have hc : h*((3*a+r)*j) ≤ h*(3*a*(j+u)) := by
    calc
      h*((3*a+r)*j) = h*3*a*j+(r*h)*j := by ring
      _ ≤ h*3*a*j+(3*B*u)*j :=
        Nat.add_le_add_left (Nat.mul_le_mul_right j hr) _
      _ = h*3*a*j+3*(B*j)*u := by ring
      _ ≤ h*3*a*j+3*(h*a)*u :=
        Nat.add_le_add_left (Nat.mul_le_mul_right u (Nat.mul_le_mul_left 3 ha)) _
      _ = h*(3*a*(j+u)) := by ring
  by_contra hn
  have ht : 3*a*(j+u) < (3*a+r)*j := by omega
  exact (not_lt_of_ge hc) (Nat.mul_lt_mul_of_pos_left ht hh)

/-- Long-odd-list case, written with t=h+v to avoid truncated subtraction.
The preceding product estimate must be established separately. -/
theorem divisor_period_power_bound (k h v r u : ℕ)
    (hfreq : 8*(h+v) < 3*k)
    (hprod : (2:ℕ)^k ≤ (r+3)^h*2^(2*v+2*u)) :
    (2:ℕ)^(k+8*h) < (r+3)^(4*h)*2^(8*u) := by
  have he : (2*v+2*u)*4 = 8*v+8*u := by omega
  have hupper : (2:ℕ)^(k*4) ≤ (r+3)^(4*h)*2^(8*v+8*u) := by
    calc
      (2:ℕ)^(k*4) = ((2:ℕ)^k)^4 := by rw [pow_mul]
      _ ≤ ((r+3)^h*2^(2*v+2*u))^4 := by gcongr
      _ = (r+3)^(4*h)*2^(8*v+8*u) := by
        rw [mul_pow, ← pow_mul, ← pow_mul, he]
        rw [Nat.mul_comm h 4]
  by_contra hn
  have hn' : (r+3)^(4*h)*2^(8*u) ≤ (2:ℕ)^(k+8*h) := le_of_not_gt hn
  have hless : (r+3)^(4*h)*2^(8*v+8*u) < (2:ℕ)^(k*4) := by
    calc
      (r+3)^(4*h)*2^(8*v+8*u) =
          ((r+3)^(4*h)*2^(8*u))*2^(8*v) := by rw [pow_add]; ring
      _ ≤ 2^(k+8*h)*2^(8*v) := Nat.mul_le_mul_right _ hn'
      _ = 2^(k+8*h+8*v) := (pow_add (2 : ℕ) (k+8*h) (8*v)).symm
      _ < 2^(k*4) := Nat.pow_lt_pow_right (by decide) (by omega)
  exact (not_lt_of_ge hupper) hless

#print axioms divisor_rank_factor
#print axioms divisor_period_power_bound

end ColoredCarry
