import ColoredCarry.ResonantClosure
import ColoredCarry.ParityCoding

/-! A common parity prefix gives one integer spacing factor for both
ends of the segment. Either end can certify equality. -/

namespace ColoredCarry.ResonantClosure

local notation "O" => scalarOrbit 1

theorem prefix_numerator (w : ℕ → Bool) (k : ℕ) (x : ℤ)
    (hx : ∀ i < k, O x i % 2 = digit (w i)) :
    numerator w x k = 2^k*O x k := by
  have hw : Walk 0 w (O x) k := by
    intro i hi
    have hb := hx i hi
    refine ⟨0,?_⟩
    rw [scalarOrbit]
    cases e : w i <;> simp [e,digit,multiplier,scalarStep] at hb ⊢ <;>
      split_ifs <;> omega
  obtain ⟨t,ht⟩ := walk_numerator 0 w (O x) k hw
  change numerator w x k - 2^k*O x k = 0*t at ht
  omega

/-- The same signed integer measures the initial dyadic gap and the
terminal power-of-three gap. No periodicity assumption is needed. -/
theorem prefix_gap (w : ℕ → Bool) (k : ℕ) (x y : ℤ)
    (hx : ∀ i < k, O x i % 2 = digit (w i))
    (hy : ∀ i < k, O y i % 2 = digit (w i)) :
    ∃ t : ℤ, x-y = 2^k*t ∧ O x k-O y k = 3^oddCount w k*t := by
  obtain ⟨t,ht⟩ := scalar_parity_prefix_dvd 1 (by decide) k x y
    (fun i hi => (hx i hi).trans (hy i hi).symm)
  refine ⟨t,ht,?_⟩
  apply mul_left_cancel₀ (by positivity : (2:ℤ)^k ≠ 0)
  calc
    _ = numerator w x k - numerator w y k := by
      rw [mul_sub,prefix_numerator w k x hx,prefix_numerator w k y hy]
    _ = 3^oddCount w k*(x-y) := by unfold numerator; ring
    _ = _ := by rw [ht]; ring

private theorem small_gap {a b m t : ℤ} (hm : 0 < m) (he : a-b = m*t)
    (h : a-b < m ∧ b-a < m) : t = 0 := by
  have hd : m ∣ a-b := ⟨t,he⟩
  have hz : a-b = 0 := by
    rcases lt_trichotomy a b with ha|ha|ha
    · have hd' : m ∣ b-a := by rw [← neg_sub]; exact dvd_neg.mpr hd
      have := Int.le_of_dvd (show 0 < b-a by omega) hd'
      omega
    · omega
    · have := Int.le_of_dvd (show 0 < a-b by omega) hd
      omega
  exact (mul_eq_zero.mp (he.symm.trans hz)).resolve_left hm.ne'

/-- The inclusive interval can constrain either the two starts or the
two ends. In both cases its diameter must be strictly below the gap. -/
theorem prefix_interval (w : ℕ → Bool) (k : ℕ) (x y a b : ℤ)
    (hx : ∀ i < k, O x i % 2 = digit (w i))
    (hy : ∀ i < k, O y i % 2 = digit (w i))
    (h : (a ≤ x ∧ x ≤ b ∧ a ≤ y ∧ y ≤ b ∧ b-a < 2^k) ∨
      (a ≤ O x k ∧ O x k ≤ b ∧ a ≤ O y k ∧ O y k ≤ b ∧ b-a < 3^oddCount w k)) :
    x = y := by
  obtain ⟨t,h₀,h₁⟩ := prefix_gap w k x y hx hy
  have ht : t = 0 := by
    rcases h with h|h
    · exact small_gap (by positivity) h₀ (by omega)
    · exact small_gap (by positivity) h₁ (by omega)
  rw [ht,mul_zero] at h₀
  omega

end ColoredCarry.ResonantClosure
