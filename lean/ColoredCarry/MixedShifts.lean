import ColoredCarry.ParityCoding
import ColoredCarry.Precision

/-! The two-shift obstruction for positive numerator orbits.
A sum of terms each invariant under one of two shifts would have zero
mixed difference. The obstruction uses positivity and the actual branches. -/

namespace ColoredCarry.MixedShifts

/-- The input and output rectangles can both close only on a single branch.
The two sides at x are required to have nonzero length. -/
theorem rectangle_parity {q x y z w : ℤ} (hq : 0 < q)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (hw : 0 < w)
    (hxy : x ≠ y) (hxz : x ≠ z) (hin : x + w = y + z)
    (hout : scalarStep q x + scalarStep q w = scalarStep q y + scalarStep q z) :
    x % 2 = y % 2 ∧ x % 2 = z % 2 ∧ x % 2 = w % 2 := by
  unfold scalarStep at hout
  split_ifs at hout <;> omega

private theorem orbit_pos {q x : ℤ} (hq : 0 < q) (hx : 0 < x) (i : ℕ) :
    0 < scalarOrbit q x i := by
  induction i with
  | zero => exact hx
  | succ i ih =>
    rw [scalarOrbit]
    unfold scalarStep
    split <;> omega

/-- Both shifts are everywhere nontrivial, as happens at any two proper
shifts of a primitive positive cycle. They need not be distinct. -/
theorem mixed_witness {q x : ℤ} {d e : ℕ} (hq : 0 < q) (hodd : q % 2 = 1)
    (hx : 0 < x) (hd : ∀ i, scalarOrbit q x i ≠ scalarOrbit q x (i+d))
    (he : ∀ i, scalarOrbit q x i ≠ scalarOrbit q x (i+e)) :
    ∃ i, scalarOrbit q x i + scalarOrbit q x (i+d+e) ≠
         scalarOrbit q x (i+d) + scalarOrbit q x (i+e) := by
  by_contra! h
  apply hd 0
  apply scalar_parity_injective q hodd
  intro i
  rw [scalarOrbit_add, scalarOrbit_add, Nat.zero_add, Nat.zero_add, Nat.add_comm d]
  have hout := h (i+1)
  rw [show i+1+d+e = i+d+e+1 by omega,
      show i+1+d = i+d+1 by omega, show i+1+e = i+e+1 by omega] at hout
  exact (rectangle_parity hq (orbit_pos hq hx _) (orbit_pos hq hx _)
    (orbit_pos hq hx _) (orbit_pos hq hx _) (hd i) (he i) (h i) hout).1

/-- Return to the same phase after any whole number of turns. -/
private theorem wrap {q x : ℤ} {n : ℕ} (hr : scalarOrbit q x n = x)
    (k i : ℕ) : scalarOrbit q x (k*n+i) = scalarOrbit q x i := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul, Nat.add_comm (k*n) n, Nat.add_assoc,
      ← scalarOrbit_add q x n, hr, ih]

private theorem proper_shift {q x : ℤ} {n d : ℕ}
    (hr : scalarOrbit q x n = x)
    (hp : ∀ t, 0 < t → t < n → scalarOrbit q x t ≠ x)
    (hd : 0 < d) (hdn : d < n) (i : ℕ) :
    scalarOrbit q x i ≠ scalarOrbit q x (i+d) := by
  intro h
  have hle : i ≤ i*n := Nat.le_mul_of_pos_right i (by omega)
  have h' := congrArg (fun u => scalarOrbit q u (i*n-i)) h
  rw [scalarOrbit_add, scalarOrbit_add, show i+(i*n-i) = i*n+0 by omega,
      show i+d+(i*n-i) = i*n+d by omega, wrap hr, wrap hr] at h'
  exact hp d hd hdn h'.symm

theorem primitive_mixed_witness {q x : ℤ} {n d e : ℕ}
    (hq : 0 < q) (hodd : q % 2 = 1) (hx : 0 < x)
    (hr : scalarOrbit q x n = x)
    (hp : ∀ t, 0 < t → t < n → scalarOrbit q x t ≠ x)
    (hd : 0 < d) (hdn : d < n) (he : 0 < e) (hen : e < n) :
    ∃ i < n, scalarOrbit q x i + scalarOrbit q x (i+d+e) ≠
              scalarOrbit q x (i+d) + scalarOrbit q x (i+e) := by
  obtain ⟨i, hi⟩ := mixed_witness hq hodd hx
    (proper_shift hr hp hd hdn) (proper_shift hr hp he hen)
  refine ⟨i % n, Nat.mod_lt _ (by omega), ?_⟩
  have h : i = i/n*n+i%n := by
    rw [Nat.add_comm, Nat.mul_comm, Nat.mod_add_div]
  rw [h] at hi
  simpa only [Nat.add_assoc, wrap hr] using hi

/-- In any exponential expansion (in particular a discrete Fourier expansion),
at least one active frequency is changed by both shifts. -/
theorem common_frequency {q x : ℤ} {n d e : ℕ}
    (hq : 0 < q) (hodd : q % 2 = 1) (hx : 0 < x)
    (hr : scalarOrbit q x n = x)
    (hp : ∀ t, 0 < t → t < n → scalarOrbit q x t ≠ x)
    (hd : 0 < d) (hdn : d < n) (he : 0 < e) (hen : e < n)
    {ι K : Type*} [Fintype ι] [Field K] [CharZero K] (c u : ι → K)
    (hexp : ∀ i, (scalarOrbit q x i : K) = ∑ j, c j * u j ^ i) :
    ∃ j, c j ≠ 0 ∧ u j ^ d ≠ 1 ∧ u j ^ e ≠ 1 := by
  obtain ⟨i, _, hi⟩ := primitive_mixed_witness hq hodd hx hr hp hd hdn he hen
  by_contra! h
  apply hi
  apply Int.cast_injective (α := K)
  simp only [Int.cast_add, hexp, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  by_cases hc : c j = 0
  · simp [hc]
  by_cases hu : u j ^ d = 1
  · simp [pow_add, hu]
  · simp [pow_add, h j hc hu, add_comm]

#print axioms rectangle_parity
#print axioms mixed_witness
#print axioms primitive_mixed_witness
#print axioms common_frequency

end ColoredCarry.MixedShifts
