import ColoredCarry.ParityCoding

/-! Parity rigidity for both the expanding line and the scalar map. -/

namespace ColoredCarry

theorem prefix_dvd (f : ℕ → ℤ)
    (hs : ∀ i j, f i % 2 = f j % 2 →
      2 * (f (i+1) - f (j+1)) = f i - f j ∨
      2 * (f (i+1) - f (j+1)) = 3 * (f i - f j))
    (i j L : ℕ) (hp : ∀ t, t < L → f (i+t) % 2 = f (j+t) % 2) :
    2^L ∣ (f i - f j).natAbs := by
  have hd : ∀ n t : ℕ, n+t ≤ L → 2^n ∣ (f (i+t) - f (j+t)).natAbs := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro t ht
      have h : 2^(n+1) ∣ (2 * (f (i+t+1) - f (j+t+1))).natAbs := by
        rw [pow_succ', Int.natAbs_mul]
        exact Nat.mul_dvd_mul_left 2 (ih (t+1) (by omega))
      rcases hs _ _ (hp t (by omega)) with he | he
      · rwa [he] at h
      · rw [he, Int.natAbs_mul] at h
        exact ((show Nat.Coprime 2 3 by decide).pow_left (n+1)).dvd_of_dvd_mul_left h
  exact hd L 0 (by omega)

/-- Equal parity tails force equality if the doubled difference evolves
by either odd multiplier 1 or 3. -/
theorem parity_rigid (f : ℕ → ℤ)
    (hs : ∀ i j, f i % 2 = f j % 2 →
      2 * (f (i+1) - f (j+1)) = f i - f j ∨
      2 * (f (i+1) - f (j+1)) = 3 * (f i - f j))
    (i j : ℕ) (hp : ∀ t, f (i+t) % 2 = f (j+t) % 2) :
    f i = f j := by
  have hd := prefix_dvd f hs i j (f i - f j).natAbs (fun t _ => hp t)
  have hz := Nat.eq_zero_of_dvd_of_lt hd Nat.lt_two_pow_self
  simp at hz
  omega

/-- The parity of the positive coordinate on the expanding line and its
complement cannot both be realized by fixed-odd-denominator scalar orbits. -/
theorem line_pair_obstruction {a q r x y : ℤ} (ha : 0 < a)
    (hq : q % 2 = 1) (hr : r % 2 = 1)
    (hx : ∀ n, scalarOrbit q x n % 2 = UOrbit a n % 2)
    (hy : ∀ n, scalarOrbit r y n % 2 ≠ UOrbit a n % 2) : False := by
  have hp : ∀ n, scalarOrbit q x n % 2 ≠ scalarOrbit r y n % 2 :=
    fun n => by rw [hx]; exact (hy n).symm
  obtain ⟨i,j,hij,he⟩ := (complementary_both_periodic hq hr hp).1
  apply (ne_of_lt (UOrbit_strictMono ha hij))
  apply parity_rigid
  · intro u v huv
    right
    rw [UOrbit,UOrbit]
    unfold U
    omega
  · intro t
    rw [← hx, ← hx]
    have ht : scalarOrbit q x (i+t) = scalarOrbit q x (j+t) := by
      induction t with
      | zero => exact he
      | succ t ih => exact congrArg (scalarStep q) ih
    rw [ht]

/-- A scalar repeat would force a repeated block of the expanding-line
parities. Only equality of bits matters, so the lemma covers either labeling. -/
theorem line_prefix_no_repeat {a q x : ℤ} {m L : ℕ}
    (ha : 0 < a) (hm : m ≤ L)
    (hgap : (UOrbit a m - a).natAbs < 2^(L-m))
    (hp : ∀ u v, u < L → v < L →
      scalarOrbit q x u % 2 = scalarOrbit q x v % 2 →
      UOrbit a u % 2 = UOrbit a v % 2)
    (i j : ℕ) (hij : i < j) (hj : j ≤ m) :
    scalarOrbit q x i ≠ scalarOrbit q x j := by
  intro he
  have hd : 2^(L-m) ∣ (UOrbit a i - UOrbit a j).natAbs := by
    apply prefix_dvd
    · intro u v huv
      right
      rw [UOrbit,UOrbit]
      unfold U
      omega
    · intro t ht
      apply hp _ _ (by omega) (by omega)
      have ht' : scalarOrbit q x (i+t) = scalarOrbit q x (j+t) := by
        induction t with
        | zero => exact he
        | succ t ih => exact congrArg (scalarStep q) (ih (by omega))
      rw [ht']
  have hi : a ≤ UOrbit a i := (UOrbit_strictMono ha).monotone (Nat.zero_le i)
  have hj' := (UOrbit_strictMono ha).monotone hj
  have hlt := UOrbit_strictMono ha hij
  have hz := Nat.eq_zero_of_dvd_of_lt hd (by omega)
  omega

#print axioms line_prefix_no_repeat
#print axioms line_pair_obstruction

end ColoredCarry
