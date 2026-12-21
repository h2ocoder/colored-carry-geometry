import ColoredCarry.ParityCoding
import Mathlib.RingTheory.Coprime.Basic

/-! Equalizing the multipliers of unequal blocks of a scalar cycle.
The two offsets need only be nonnegative and satisfy the balance
equations. Distinctness of the rescaled boundaries uses the actual
branches, including on the arc crossing the end of a period. -/

namespace ColoredCarry.BlockClock

/-- A numerator orbit of least period n, with its running count of odd inputs. -/
structure Cycle (n : ℕ) where
  q : ℤ
  odd : q % 2 = 1
  unit : ¬ (3 : ℤ) ∣ q
  x : ℕ → ℤ
  step : ∀ t, x (t+1) = scalarStep q (x t)
  period : ∀ t, x (t+n) = x t
  distinct : ∀ i j, i < j → j < i+n → x i ≠ x j
  count : ℕ → ℕ
  init : count 0 = 0
  tick : ∀ t, count (t+1) = count t + if x t % 2 = 0 then 0 else 1
  active : 0 < count n

namespace Cycle
variable {n : ℕ} (o : Cycle n)

theorem count_mono : Monotone o.count := by
  apply monotone_nat_of_le_succ
  intro i
  rw [o.tick]
  omega

theorem count_period (i : ℕ) : o.count (i+n) = o.count i + o.count n := by
  induction i with
  | zero => simp [o.init]
  | succ i ih =>
    rw [show i+1+n = i+n+1 by omega, o.tick, o.period, ih, o.tick]
    omega

private theorem all_even (i l : ℕ) (h : (3 : ℤ) ∣ o.x (i+l)) :
    o.count (i+l) = o.count i ∧ (3 : ℤ) ∣ o.x i := by
  induction l with
  | zero => exact ⟨rfl,h⟩
  | succ l ih =>
    rw [← Nat.add_assoc, o.step, scalarStep] at h
    have odd := o.odd
    have unit := o.unit
    split at h
    · rename_i he
      obtain ⟨c,d⟩ := ih (by omega)
      rw [← Nat.add_assoc, o.tick, ite_eq_left he, c, Nat.add_zero]
      exact ⟨rfl,d⟩
    · omega

theorem unit_three (i : ℕ) : ¬ (3 : ℤ) ∣ o.x i := by
  intro h
  have eq := (o.all_even i n (by rw [o.period]; exact h)).1
  rw [o.count_period] at eq
  have := o.active
  omega

/-- A chain of halvings has no odd input. -/
private theorem chain (i d : ℕ) (y : ℤ) (h : o.x i = 2^d*y) :
    o.x (i+d) = y ∧ o.count (i+d) = o.count i := by
  induction d generalizing i with
  | zero => simpa using h
  | succ d ih =>
    rw [pow_succ', mul_assoc] at h
    have he : o.x i % 2 = 0 := by omega
    have hh : o.x (i+1) = 2^d*y := by
      rw [o.step, scalarStep, ite_eq_left he]
      omega
    rw [show i+(d+1) = i+1+d by omega]
    have := ih (i+1) hh
    rw [o.tick i, ite_eq_left he, Nat.add_zero] at this
    exact this

private theorem no_power {i j : ℕ} (hj : j < i+n)
    (hc : o.count i < o.count j) (d : ℕ) : o.x i ≠ 2^d * o.x j := by
  intro h
  obtain ⟨he,hh⟩ := o.chain i d (o.x j) h
  by_cases hle : j ≤ i+d
  · have := o.count_mono hle
    omega
  · exact o.distinct (i+d) j (by omega) (by omega) he

private theorem unit_two (i a : ℕ) : ¬ (3 : ℤ) ∣ 2^a * o.x i := by
  induction a with
  | zero => simpa using o.unit_three i
  | succ a ih => rw [pow_succ', mul_assoc]; omega

/-- No collision after multiplying the boundary at t_i by
2^a_i 3^b_i, given that count(t_i)+b_i increases by s per block. -/
theorem separate {i j a b c d u v s : ℕ}
    (hi : i < j) (hj : j < i+n) (hu : u < v) (hs : 0 < s)
    (hn : v*s < o.count n)
    (hoff : o.count j + d + u*s = o.count i + b + v*s) :
    (2:ℤ)^a * 3^b * o.x i ≠ (2:ℤ)^c * 3^d * o.x j := by
  intro eq
  rw [mul_right_comm, mul_right_comm ((2:ℤ)^c)] at eq
  have lt (i j a c b d : ℕ) (hlt : b < d)
      (h : (2:ℤ)^a * o.x i * 3^b = (2:ℤ)^c * o.x j * 3^d) : False := by
    obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le (show b+1 ≤ d by omega)
    rw [hz, Nat.add_right_comm, pow_succ, pow_add, mul_comm ((3:ℤ)^b)] at h
    have hmul : ((2:ℤ)^a * o.x i) * 3^b =
        ((2:ℤ)^c * o.x j * 3^z * 3) * 3^b := by rw [h]; ring
    have h3 := mul_right_cancel₀ (by positivity : (3:ℤ)^b ≠ 0) hmul
    exact o.unit_two i a (dvd_of_mul_left_eq _ h3.symm)
  have bd : b = d := by
    rcases lt_trichotomy b d with h|h|h
    · exact (lt i j a c b d h eq).elim
    · exact h
    · exact (lt j i c a d b h eq.symm).elim
  subst d
  have e := mul_right_cancel₀ (by positivity : (3:ℤ)^b ≠ 0) eq
  have hl := Nat.mul_lt_mul_of_pos_right hu hs
  rcases le_total a c with h|h
  · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
    rw [hk, pow_add, mul_assoc] at e
    exact o.no_power hj (by omega) k (mul_left_cancel₀ (by positivity) e)
  · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
    rw [hk, pow_add, mul_assoc] at e
    have hji : o.count j < o.count (i+n) := by rw [o.count_period]; omega
    apply o.no_power (show i+n < j+n by omega) hji k
    rw [o.period]
    exact mul_left_cancel₀ (by positivity) e.symm

end Cycle

/-- One block with arbitrary length l and odd count h. The two
offset identities turn its affine equation into a common one. -/
theorem normalize {x y q c : ℤ} {k s l h a a' b b' : ℕ}
    (step : (2:ℤ)^l * y = 3^h * x + q*c)
    (time : k+a' = a+l) (count : b'+h = b+s) :
    (2:ℤ)^k * (2^a' * 3^b' * y) =
      3^s * (2^a * 3^b * x) + q * (2^a * 3^b' * c) := by
  calc
    _ = (2:ℤ)^(k+a') * 3^b' * y := by rw [pow_add]; ring
    _ = (2:ℤ)^a * 3^b' * (2^l * y) := by rw [time, pow_add]; ring
    _ = (2:ℤ)^a * (3^(b'+h) * x) + q * (2^a * 3^b' * c) := by
      rw [step, pow_add]; ring
    _ = _ := by rw [count, pow_add]; ring

#print axioms Cycle.separate
#print axioms normalize
end ColoredCarry.BlockClock
