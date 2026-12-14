import ColoredCarry.Entropy

/-!
# Symbolic symmetry obstruction: expanding line and complementary product

The first theorem describes the invariant line a+b=-1. The second proves
that two scalar orbits with complementary parity cannot both escape
when represented using fixed odd denominators. Together with the
four-symbol coding theorem, these are the discrete core of the
rationality-preserving relabeling classification in the manuscript.

No p-adic analytic or Hausdorff dimension API is assumed in this file.
Status: candidate formalization; build with lake. No sorry or new axiom.
-/

namespace ColoredCarry

/-- The expanding rational-base map on one coordinate of a+b=-1. -/
def U (a : ℤ) : ℤ := (3*a+a%2)/2

theorem expanding_line_step (a : ℤ) :
    step (a,-1-a) = (U a,-1-U a) := by
  rcases Int.emod_two_eq_zero_or_one a with ha | ha
  · have hb : (-1-a) % 2 = 1 := by omega
    apply Prod.ext <;> simp [step,U,ha,hb] <;> omega
  · have hb : (-1-a) % 2 = 0 := by omega
    apply Prod.ext <;> simp [step,U,ha,hb] <;> omega

theorem U_increases {a : ℤ} (ha : 0 < a) : a < U a := by
  unfold U
  have h := Int.emod_two_eq_zero_or_one a
  omega

def UOrbit (a : ℤ) : ℕ → ℤ
  | 0 => a
  | n+1 => U (UOrbit a n)

theorem UOrbit_pos {a : ℤ} (ha : 0 < a) (n : ℕ) : 0 < UOrbit a n := by
  induction n with
  | zero => exact ha
  | succ n ih => exact lt_trans ih (U_increases ih)

theorem UOrbit_strictMono {a : ℤ} (ha : 0 < a) : StrictMono (UOrbit a) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact U_increases (UOrbit_pos ha n)

theorem line_orbit (a : ℤ) (n : ℕ) :
    orbit (a,-1-a) n = (UOrbit a n,-1-UOrbit a n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [orbit,ih,expanding_line_step,UOrbit]

theorem expanding_line_not_periodic {a : ℤ} (ha : 0 < a) :
    ¬ EventuallyPeriodic (a,-1-a) := by
  rintro ⟨i,j,hij,he⟩
  rw [line_orbit,line_orbit] at he
  have h := congrArg Prod.fst he
  exact (ne_of_lt ((UOrbit_strictMono ha) hij)) h

/-- Multiplying the shortened scalar map by an odd common denominator q.
When q is odd, n/q has the parity of n. -/
def scalarStep (q n : ℤ) : ℤ :=
  if n % 2 = 0 then n/2 else (3*n+q)/2

def scalarOrbit (q n : ℤ) : ℕ → ℤ
  | 0 => n
  | k+1 => scalarStep q (scalarOrbit q n k)

def ScalarEventuallyPeriodic (q n : ℤ) : Prop :=
  ∃ i j : ℕ, i < j ∧ scalarOrbit q n i = scalarOrbit q n j

theorem even_height {q n : ℤ} (hn : n % 2 = 0) :
    2 * (scalarStep q n).natAbs = n.natAbs := by
  have h : 2 * scalarStep q n = n := by
    simp [scalarStep,hn] <;> omega
  have he := congrArg Int.natAbs h
  simpa [Int.natAbs_mul] using he

theorem odd_height {q n : ℤ} (hq : q % 2 = 1) (hn : n % 2 = 1) :
    2 * (scalarStep q n).natAbs ≤ 3*n.natAbs+q.natAbs := by
  have h : 2 * scalarStep q n = 3*n+q := by
    simp [scalarStep,hn] <;> omega
  calc
    2*(scalarStep q n).natAbs = (2*scalarStep q n).natAbs := by
      rw [Int.natAbs_mul]; rfl
    _ = (3*n+q).natAbs := by rw [h]
    _ ≤ (3*n).natAbs+q.natAbs := Int.natAbs_add_le _ _
    _ = 3*n.natAbs+q.natAbs := by rw [Int.natAbs_mul]; rfl

/-- If exactly one branch is odd and both magnitudes exceed the
odd denominator thresholds, the product of numerator heights drops. -/
theorem product_drop_of_odd_even {X Y X' Y' Q : ℕ}
    (hx : Q < X) (hy : 0 < Y)
    (hodd : 2*X' ≤ 3*X+Q) (heven : 2*Y' = Y) :
    X'*Y' < X*Y := by
  have h1 : 2*X' < 4*X := by omega
  have h2 : 4*(X'*Y') < 4*(X*Y) := by
    calc
      4*(X'*Y') = (2*X')*(2*Y') := by ring
      _ = (2*X')*Y := by rw [heven]
      _ < (4*X)*Y := Nat.mul_lt_mul_of_pos_right h1 hy
      _ = 4*(X*Y) := by ring
  omega

theorem complementary_product_drop {q r x y : ℤ}
    (hq : q % 2 = 1) (hr : r % 2 = 1)
    (hpar : x % 2 ≠ y % 2)
    (hx : q.natAbs < x.natAbs) (hy : r.natAbs < y.natAbs) :
    (scalarStep q x).natAbs * (scalarStep r y).natAbs < x.natAbs*y.natAbs := by
  rcases Int.emod_two_eq_zero_or_one x with hxe | hxo
  · have hyo : y % 2 = 1 := by
      have h := Int.emod_two_eq_zero_or_one y
      omega
    have hd := product_drop_of_odd_even hy (by omega : 0 < x.natAbs)
      (odd_height hr hyo) (even_height (q := q) hxe)
    simpa [Nat.mul_comm] using hd
  · have hye : y % 2 = 0 := by
      have h := Int.emod_two_eq_zero_or_one y
      omega
    exact product_drop_of_odd_even hx (by omega : 0 < y.natAbs)
      (odd_height hq hxo) (even_height (q := r) hye)

theorem finite_scalar_box (K : ℕ) : {x : ℤ | x.natAbs ≤ K}.Finite := by
  apply (Set.finite_Icc (-(K : ℤ)) (K : ℤ)).subset
  intro x hx
  change x.natAbs ≤ K at hx
  change -(K : ℤ) ≤ x ∧ x ≤ (K : ℤ)
  rcases Int.natAbs_eq x with h | h <;> omega

theorem scalar_escape {q x : ℤ} (h : ¬ ScalarEventuallyPeriodic q x)
    (K : ℕ) : ∃ N : ℕ, ∀ n : ℕ, N ≤ n → K < (scalarOrbit q x n).natAbs := by
  have hinj : Function.Injective (scalarOrbit q x) := by
    intro i j he
    rcases lt_trichotomy i j with hij | hij | hij
    · exact False.elim (h ⟨i,j,hij,he⟩)
    · exact hij
    · exact False.elim (h ⟨j,i,hij,he.symm⟩)
  have hf : ((scalarOrbit q x) ⁻¹' {v : ℤ | v.natAbs ≤ K}).Finite :=
    Set.Finite.preimage hinj.injOn (finite_scalar_box K)
  obtain ⟨N,hN⟩ := hf.bddAbove
  refine ⟨N+1,?_⟩
  intro n hn
  by_contra hh
  have hmem : n ∈ (scalarOrbit q x) ⁻¹' {v : ℤ | v.natAbs ≤ K} := by
    change (scalarOrbit q x n).natAbs ≤ K
    omega
  have hle := hN hmem
  omega

/-- Two fixed-odd-denominator scalar orbits with complementary parity
cannot both be nonperiodic. This proof is purely discrete. -/
theorem complementary_one_periodic {q r x y : ℤ}
    (hq : q % 2 = 1) (hr : r % 2 = 1)
    (hpar : ∀ n : ℕ, scalarOrbit q x n % 2 ≠ scalarOrbit r y n % 2) :
    ScalarEventuallyPeriodic q x ∨ ScalarEventuallyPeriodic r y := by
  classical
  by_contra h
  have hx : ¬ ScalarEventuallyPeriodic q x := fun hx => h (Or.inl hx)
  have hy : ¬ ScalarEventuallyPeriodic r y := fun hy => h (Or.inr hy)
  obtain ⟨Nx,hNx⟩ := scalar_escape hx q.natAbs
  obtain ⟨Ny,hNy⟩ := scalar_escape hy r.natAbs
  let N := max Nx Ny
  let P : ℕ → ℕ := fun t =>
    (scalarOrbit q x (N+t)).natAbs * (scalarOrbit r y (N+t)).natAbs
  have hd : ∀ t, P (t+1) < P t := by
    intro t
    have hx' := hNx (N+t) (by dsimp [N]; omega)
    have hy' := hNy (N+t) (by dsimp [N]; omega)
    have he := complementary_product_drop hq hr (hpar (N+t)) hx' hy'
    change (scalarStep q (scalarOrbit q x (N+t))).natAbs *
      (scalarStep r (scalarOrbit r y (N+t))).natAbs <
      (scalarOrbit q x (N+t)).natAbs * (scalarOrbit r y (N+t)).natAbs
    exact he
  have hb : ∀ t, P t+t ≤ P 0 := by
    intro t
    induction t with
    | zero => simp
    | succ t ih =>
      have he := hd t
      omega
  have he := hb (P 0+1)
  omega

#print axioms expanding_line_not_periodic
#print axioms complementary_one_periodic

end ColoredCarry
