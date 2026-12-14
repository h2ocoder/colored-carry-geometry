import ColoredCarry.SuccessorCapacity
import ColoredCarry.ParityCoding

/-!
# Finite complementary height budgets

Candidate arithmetic core. The actual dyadic height, coset count,
and distinct odd-rank product remain paper proofs. Check CI before
claiming kernel verification.
-/

namespace ColoredCarry

private theorem finiteHeight_two_pow_abs (n : ℕ) :
    ((2:ℤ)^n).natAbs = (2:ℕ)^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [pow_succ,Int.natAbs_mul,ih,pow_succ]; rfl

/-- Agreement on a long enough finite parity word distinguishes nearby
integer numerators on a fixed odd denominator lattice. -/
theorem scalar_parity_prefix_eq_of_small_diff (q : ℤ) (hq : q%2=1)
    (n : ℕ) (x y : ℤ)
    (h : ∀ i : ℕ, i<n → scalarOrbit q x i % 2 = scalarOrbit q y i % 2)
    (hsize : (x-y).natAbs < (2:ℕ)^n) : x=y := by
  by_contra hne
  obtain ⟨c,hc⟩ := scalar_parity_prefix_dvd q hq n x y h
  have hc0 : c≠0 := by
    intro hz
    rw [hz,mul_zero] at hc
    omega
  have hcpos : 1 ≤ c.natAbs := by
    rcases Int.natAbs_eq c with he | he <;> omega
  have ha := congrArg Int.natAbs hc
  rw [Int.natAbs_mul,finiteHeight_two_pow_abs] at ha
  have hle : (2:ℕ)^n ≤ (x-y).natAbs := by
    calc
      (2:ℕ)^n = (2:ℕ)^n*1 := by simp
      _ ≤ (2:ℕ)^n*c.natAbs := Nat.mul_le_mul_left _ hcpos
      _ = (x-y).natAbs := ha.symm
  omega

private theorem finiteHeight_orbit_shift (q x : ℤ) (i j : ℕ) :
    scalarOrbit q (scalarOrbit q x i) j = scalarOrbit q x (i+j) := by
  induction j with
  | zero => simp [scalarOrbit]
  | succ j ih =>
    rw [Nat.add_succ]
    change scalarStep q (scalarOrbit q (scalarOrbit q x i) j) =
      scalarStep q (scalarOrbit q x (i+j))
    exact congrArg (scalarStep q) ih

/-- A finite complementary suffix transfers a repeat when the compared
original states are closer than the corresponding power of two. -/
theorem complementary_repeat_transfers_in_window
    (q r x y : ℤ) (hq : q%2=1) (L i j n : ℕ)
    (hij : i≤j) (hwindow : j+n≤L)
    (hpar : ∀ l : ℕ, l<L → scalarOrbit q x l %2 ≠ scalarOrbit r y l %2)
    (hrep : scalarOrbit r y i = scalarOrbit r y j)
    (hsize : (scalarOrbit q x i - scalarOrbit q x j).natAbs < (2:ℕ)^n) :
    scalarOrbit q x i = scalarOrbit q x j := by
  refine scalar_parity_prefix_eq_of_small_diff q hq n _ _ ?_ hsize
  intro z hz
  rw [finiteHeight_orbit_shift,finiteHeight_orbit_shift]
  have hpa := hpar (i+z) (by omega)
  have hpb := hpar (j+z) (by omega)
  have he : scalarOrbit r y (i+z) = scalarOrbit r y (j+z) := by
    rw [← finiteHeight_orbit_shift,← finiteHeight_orbit_shift,hrep]
  have he' := congrArg (fun a : ℤ => a%2) he
  have h1 := Int.emod_two_eq_zero_or_one (scalarOrbit q x (i+z))
  have h2 := Int.emod_two_eq_zero_or_one (scalarOrbit q x (j+z))
  have h3 := Int.emod_two_eq_zero_or_one (scalarOrbit r y (i+z))
  have h4 := Int.emod_two_eq_zero_or_one (scalarOrbit r y (j+z))
  omega

def heightPrefixSum (w : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => heightPrefixSum w n + w n

/-- Local height accounting with an odd-step indicator O and a small-even
indicator B. This theorem assumes the local inequality, not its
Collatz-specific derivation. -/
theorem finite_height_budget (H O B : ℕ → ℕ)
    (hstep : ∀ i : ℕ, H (i+1)+1 ≤ H i+2*O i+B i)
    (N : ℕ) :
    H N+N ≤ H 0+2*heightPrefixSum O N+heightPrefixSum B N := by
  induction N with
  | zero => simp [heightPrefixSum]
  | succ N ih =>
    have hs := hstep N
    simp only [heightPrefixSum]
    omega

/-- Cross-multiplied squared rank-factor inequality, with i=j+1. -/
theorem distinct_odd_rank_square (j : ℕ) :
    (j+1)*(6*j+4)^2 ≤ (j+2)*(6*j+3)^2 := by
  have he : (j+2)*(6*j+3)^2 =
      (j+1)*(6*j+4)^2+(24*j^2+17*j+2) := by ring
  omega

#print axioms scalar_parity_prefix_eq_of_small_diff
#print axioms complementary_repeat_transfers_in_window
#print axioms finite_height_budget
#print axioms distinct_odd_rank_square

end ColoredCarry
