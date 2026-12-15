import ColoredCarry.DualSum

/-! Local arithmetic in the proof of distinct sums in a narrow cycle.
The normalization has odd states and digit corrections 1 or 3.
The geometric return gaps and the entropy bound are separate arguments. -/
namespace ColoredCarry.OrderedSums

/-- A deterministic step cannot erase a required power of two. -/
theorem reverse_power (x y b : ℤ) (j : ℕ) (hb : b = 1 ∨ b = 3)
    (h : 2 * y = b * x) (hy : (2:ℤ)^j ∣ y) : (2:ℤ)^(j+1) ∣ x := by
  have hy' : (2:ℤ)^(j+1) ∣ b * x := by
    rw [← h, pow_succ, mul_comm ((2:ℤ)^j)]
    exact mul_dvd_mul_left 2 hy
  rcases hb with hb | hb
  · simpa [hb] using hy'
  · rw [hb] at hy'
    have hr : ∃ a c : ℤ, 3*a + 2^(j+1)*c = 1 := by
      clear hy' hy h
      induction j with
      | zero => exact ⟨1, -1, by norm_num⟩
      | succ j ih =>
        obtain ⟨a,c,hac⟩ := ih
        exact ⟨a + 2^(j+1)*c, -c, by rw [pow_succ _ (j+1)]; exact Eq.trans (by ring : _ = 3*a + 2^(j+1)*c) hac⟩
    obtain ⟨a,c,hac⟩ := hr
    obtain ⟨z,hz⟩ := hy'
    refine ⟨a*z + c*x, ?_⟩
    calc
      x = (3*a + 2^(j+1)*c)*x := by rw [hac, one_mul]
      _ = a*(3*x) + 2^(j+1)*(c*x) := by ring
      _ = _ := by rw [hz]; ring

/-- Odd outputs forbid a tie splitting into different digits. -/
theorem no_split (x y m u v : ℤ)
    (hx : x % 2 = 1) (hy : y % 2 = 1)
    (hu : u = 1 ∨ u = 3) (hv : v = 1 ∨ v = 3)
    (h : 2*x = m + u) (g : 2*y = m + v) :
    x = y ∧ u = v := by omega

theorem keep_order (x y x' y' m u v : ℤ)
    (hx : x % 2 = 1) (hy : y % 2 = 1) (hxy : x < y)
    (hm : m = 1 ∨ m = 3) (hu : u = 1 ∨ u = 3) (hv : v = 1 ∨ v = 3)
    (h : 2*x' = m*x + u) (g : 2*y' = m*y + v) (hne : x' ≠ y') :
    x' < y' := by
  rcases hm with rfl | rfl <;> omega

/-- At most four summands, with a gap of two followed by at least three. -/
theorem four_reset (a b : ℤ) (ha : -4 ≤ a ∧ a ≤ 4)
    (h : -16 ≤ 4*b-3*a ∧ 4*b-3*a ≤ 16) (hb : 8 ∣ b) :
    b = 0 := by omega

/-- The consecutive gap pattern 2,3,3,at least 5 cannot carry a
difference past the fourth variable position, for at most seven summands. -/
theorem seven_reset (a b c d : ℤ) (ha : -7 ≤ a ∧ a ≤ 7)
    (h1 : -28 ≤ 4*b-3*a ∧ 4*b-3*a ≤ 28)
    (h2 : -56 ≤ 8*c-9*b ∧ 8*c-9*b ≤ 56)
    (h3 : -56 ≤ 8*d-9*c ∧ 8*d-9*c ≤ 56)
    (da : 4 ∣ a) (db : 8 ∣ b) (dc : 8 ∣ c) (dd : 32 ∣ d) :
    (-4 ≤ a ∧ a ≤ 4) ∧ (-8 ≤ b ∧ b ≤ 8) ∧ (-16 ≤ c ∧ c ≤ 16) ∧ d = 0 := by
  omega

#print axioms reverse_power
#print axioms no_split
#print axioms keep_order
#print axioms four_reset
#print axioms seven_reset

end ColoredCarry.OrderedSums
