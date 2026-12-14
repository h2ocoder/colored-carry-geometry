import ColoredCarry.Symbolic

/-!
# Arithmetic consequences of the ranked odd-numerator bound

The cycle multiplier identity and ranking of distinct positive odd numerators
are established in the manuscript. This module isolates individual
rank-factor inequalities and the exact exponent arithmetic after the
binomial-product bound. It does not yet formalize the entire rank product,
the external cycle-length bound, or parity conjugacy.

No sorry or new axiom. Check the actual Lean CI result before claiming
kernel verification.
-/

namespace ColoredCarry

theorem rank_factor_bound (r u j a : ℕ)
    (hr : r ≤ 9*u) (ha : 3*j ≤ a) :
    (3*a+r)*j ≤ 3*a*(j+u) := by
  calc
    (3*a+r)*j = 3*a*j+r*j := by ring
    _ ≤ 3*a*j+(9*u)*j := Nat.add_le_add_left (Nat.mul_le_mul_right j hr) _
    _ = 3*a*j+(3*(3*j))*u := by ring
    _ ≤ 3*a*j+(3*a)*u := Nat.add_le_add_left
      (Nat.mul_le_mul_right u (Nat.mul_le_mul_left 3 ha)) _
    _ = 3*a*(j+u) := by ring

theorem first_rank_factor_bound (r a : ℕ) (ha : 1 ≤ a) :
    3*a+r ≤ (r+3)*a := by
  have h : r ≤ r*a := by
    simpa using Nat.mul_le_mul_left r ha
  calc
    3*a+r ≤ 3*a+r*a := Nat.add_le_add_left h _
    _ = (r+3)*a := by ring

/-- Given the ranked-product estimate and low odd frequency, the period
satisfies a denominator-only exponential bound. -/
theorem companion_period_power_bound (k t r u : ℕ)
    (hfreq : 8*t < 3*k)
    (hprod : (2:ℕ)^k ≤ (r+3)*2^(2*t+2*(u-1))) :
    (2:ℕ)^k < (r+3)^4*2^(8*(u-1)) := by
  have he : (2*t+2*(u-1))*4 = 8*t+8*(u-1) := by omega
  have hupper : (2:ℕ)^(k*4) ≤ (r+3)^4*2^(8*t+8*(u-1)) := by
    calc
      (2:ℕ)^(k*4) = ((2:ℕ)^k)^4 := by rw [pow_mul]
      _ ≤ ((r+3)*2^(2*t+2*(u-1)))^4 := by gcongr
      _ = (r+3)^4*2^(8*t+8*(u-1)) := by rw [mul_pow, ← pow_mul, he]
  by_contra hn
  have hn' : (r+3)^4*2^(8*(u-1)) ≤ (2:ℕ)^k := le_of_not_gt hn
  have hless : (r+3)^4*2^(8*t+8*(u-1)) < (2:ℕ)^(k*4) := by
    calc
      (r+3)^4*2^(8*t+8*(u-1)) =
          ((r+3)^4*2^(8*(u-1)))*2^(8*t) := by rw [pow_add]; ring
      _ ≤ 2^k*2^(8*t) := Nat.mul_le_mul_right _ hn'
      _ = 2^(k+8*t) := by rw [pow_add]
      _ < 2^(k*4) := by
        exact Nat.pow_lt_pow_right (by decide) (by omega)
  exact (not_lt_of_ge hupper) hless

/-- Log-free bit bound: choose any L with r+3 < 2^L. -/
theorem companion_period_bit_bound (k t r u L : ℕ)
    (hfreq : 8*t < 3*k)
    (hprod : (2:ℕ)^k ≤ (r+3)*2^(2*t+2*(u-1)))
    (hr : r+3 < (2:ℕ)^L) :
    k < 8*(u-1)+4*L := by
  have h := companion_period_power_bound k t r u hfreq hprod
  have hp : (r+3)^4 < ((2:ℕ)^L)^4 := by gcongr
  have hpow : (2:ℕ)^k < 2^(8*(u-1)+4*L) := by
    calc
      (2:ℕ)^k < (r+3)^4*2^(8*(u-1)) := h
      _ < ((2:ℕ)^L)^4*2^(8*(u-1)) :=
        Nat.mul_lt_mul_of_pos_right hp (by positivity)
      _ = 2^(8*(u-1)+4*L) := by
        rw [← pow_mul, ← pow_add]
        congr 1 <;> omega
  by_contra hn
  have hle : 8*(u-1)+4*L ≤ k := by omega
  exact (not_lt_of_ge (Nat.pow_le_pow_right (by decide : 0 < (2:ℕ)) hle)) hpow

/-- Conditional arithmetic corollary. The large-period premise is imported
as a hypothesis, NOT asserted as a Lean-verified Collatz cycle bound. -/
theorem companion_denominator_gt_245b (k t r : ℕ)
    (hfreq : 8*t < 3*k)
    (hprod : (2:ℕ)^k ≤ (r+3)*2^(2*t+2*((r+8)/9-1)))
    (hperiod : 84*137500000000 < 53*k) :
    245000000000 < r := by
  by_contra hn
  have hr : r ≤ 245000000000 := by omega
  have hu : (r+8)/9 ≤ 27222222223 := by omega
  have hrpow : r+3 < (2:ℕ)^38 := by norm_num <;> omega
  have hk := companion_period_bit_bound k t r ((r+8)/9) 38 hfreq hprod hrpow
  omega

#print axioms rank_factor_bound
#print axioms companion_period_power_bound
#print axioms companion_period_bit_bound
#print axioms companion_denominator_gt_245b

end ColoredCarry
