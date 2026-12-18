import ColoredCarry.Symbolic

/-!
# The geometric `S_3` symmetry of the lattice map (manuscript Section 2)

In coordinates `(a, b) ↔ a + b ω` on `ℤ[ω]`, multiplication by `ω` is
`(a, b) ↦ (-b, a - b)` and complex conjugation is `(a, b) ↦ (a - b, -b)`.
The manuscript asserts that the map `F` of eq:map "commutes with
multiplication by `ω` and with complex conjugation", and that on the three
rays `n ω^j` it acts as the shortened `3n+1` map, on the opposite rays as
the shortened `3n-1` map.  This file proves these statements for the
integer map `step` (eq:pair), together with the induced action on colors
and on prescribed colored words.

Everything here is integer arithmetic; the identification of the
coordinates with complex numbers is made in `TriangleFaces.lean`.
-/

namespace ColoredCarry

/-- Multiplication by `ω` in the basis `1, ω`. -/
def mulOmega (z : Point) : Point := (-z.2, z.1 - z.2)

/-- Complex conjugation in the basis `1, ω`. -/
def conjPoint (z : Point) : Point := (z.1 - z.2, -z.2)

/-- The cyclic permutation `1 ↦ ω ↦ ω² ↦ 1` of the colors, fixing zero. -/
def colorRot : CarryColor → CarryColor
  | .zero => .zero
  | .one => .omega
  | .omega => .omegaSq
  | .omegaSq => .one

/-- The transposition `ω ↔ ω²` of the colors, fixing zero and one. -/
def colorConj : CarryColor → CarryColor
  | .zero => .zero
  | .one => .one
  | .omega => .omegaSq
  | .omegaSq => .omega

theorem mulOmega_mulOmega_mulOmega (z : Point) : mulOmega (mulOmega (mulOmega z)) = z := by
  apply Prod.ext
  · simp only [mulOmega]; omega
  · simp only [mulOmega]; omega

theorem conjPoint_conjPoint (z : Point) : conjPoint (conjPoint z) = z := by
  simp [conjPoint]

/-- `conj (ω z) = ω² conj z`. -/
theorem conjPoint_mulOmega (z : Point) :
    conjPoint (mulOmega z) = mulOmega (mulOmega (conjPoint z)) := by
  apply Prod.ext
  · simp only [conjPoint, mulOmega]; omega
  · simp only [conjPoint, mulOmega]; omega

theorem mulOmega_injective : Function.Injective mulOmega := by
  intro x y h
  have h' := congrArg (fun z => mulOmega (mulOmega z)) h
  simpa [mulOmega_mulOmega_mulOmega] using h'

theorem conjPoint_injective : Function.Injective conjPoint := by
  intro x y h
  have h' := congrArg conjPoint h
  simpa [conjPoint_conjPoint] using h'

theorem colorRot_injective : Function.Injective colorRot := by
  intro a b h
  cases a <;> cases b <;> simp [colorRot] at h ⊢

theorem colorConj_injective : Function.Injective colorConj := by
  intro a b h
  cases a <;> cases b <;> simp [colorConj] at h ⊢

theorem colorRot_zero_iff (c : CarryColor) : colorRot c = .zero ↔ c = .zero := by
  cases c <;> simp [colorRot]

theorem colorConj_zero_iff (c : CarryColor) : colorConj c = .zero ↔ c = .zero := by
  cases c <;> simp [colorConj]

/-- The residue representatives are permuted exactly as the colors:
`ω · u(c) = u(rot c)`. -/
theorem colorCorrection_colorRot (c : CarryColor) :
    colorCorrection (colorRot c) = mulOmega (colorCorrection c) := by
  cases c <;> simp [colorRot, colorCorrection, mulOmega]

theorem colorCorrection_colorConj (c : CarryColor) :
    colorCorrection (colorConj c) = conjPoint (colorCorrection c) := by
  cases c <;> simp [colorConj, colorCorrection, conjPoint]

/-- `F(ω z) = ω F(z)`, and the color of `ω z` is the rotated color. -/
theorem colorOf_step_mulOmega (x : Point) :
    colorOf (mulOmega x) = colorRot (colorOf x) ∧
      step (mulOmega x) = mulOmega (step x) := by
  have h := (colored_branch_iff (colorOf x) x (step x)).mpr ⟨rfl, rfl⟩
  apply (colored_branch_iff _ _ _).mp
  rw [colorCorrection_colorRot]
  cases hc : colorOf x <;> rw [hc] at h <;>
    simp [colorRot, colorMul, colorCorrection, mulOmega] at h ⊢ <;> omega

/-- `F(conj z) = conj F(z)`, and conjugation exchanges the colors `ω, ω²`. -/
theorem colorOf_step_conjPoint (x : Point) :
    colorOf (conjPoint x) = colorConj (colorOf x) ∧
      step (conjPoint x) = conjPoint (step x) := by
  have h := (colored_branch_iff (colorOf x) x (step x)).mpr ⟨rfl, rfl⟩
  apply (colored_branch_iff _ _ _).mp
  rw [colorCorrection_colorConj]
  cases hc : colorOf x <;> rw [hc] at h <;>
    simp [colorConj, colorMul, colorCorrection, conjPoint] at h ⊢ <;> omega

theorem colorOf_mulOmega (x : Point) : colorOf (mulOmega x) = colorRot (colorOf x) :=
  (colorOf_step_mulOmega x).1

theorem step_mulOmega (x : Point) : step (mulOmega x) = mulOmega (step x) :=
  (colorOf_step_mulOmega x).2

theorem colorOf_conjPoint (x : Point) : colorOf (conjPoint x) = colorConj (colorOf x) :=
  (colorOf_step_conjPoint x).1

theorem step_conjPoint (x : Point) : step (conjPoint x) = conjPoint (step x) :=
  (colorOf_step_conjPoint x).2

theorem orbit_mulOmega (x : Point) (n : ℕ) :
    orbit (mulOmega x) n = mulOmega (orbit x n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [orbit, ih, step_mulOmega, orbit]

theorem orbit_conjPoint (x : Point) (n : ℕ) :
    orbit (conjPoint x) n = conjPoint (orbit x n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [orbit, ih, step_conjPoint, orbit]

/-- A point follows a colored word exactly when its rotation follows the
rotated word. -/
theorem coloredFollows_mulOmega (w : List CarryColor) (x y : Point) :
    coloredFollows (w.map colorRot) (mulOmega x) (mulOmega y) ↔
      coloredFollows w x y := by
  induction w generalizing x with
  | nil =>
    simp only [List.map_nil, coloredFollows]
    exact ⟨fun h => mulOmega_injective h, fun h => by rw [h]⟩
  | cons c w ih =>
    simp only [List.map_cons, coloredFollows]
    rw [colorOf_mulOmega, step_mulOmega, ih]
    exact and_congr_left (fun _ => colorRot_injective.eq_iff)

theorem coloredFollows_conjPoint (w : List CarryColor) (x y : Point) :
    coloredFollows (w.map colorConj) (conjPoint x) (conjPoint y) ↔
      coloredFollows w x y := by
  induction w generalizing x with
  | nil =>
    simp only [List.map_nil, coloredFollows]
    exact ⟨fun h => conjPoint_injective h, fun h => by rw [h]⟩
  | cons c w ih =>
    simp only [List.map_cons, coloredFollows]
    rw [colorOf_conjPoint, step_conjPoint, ih]
    exact and_congr_left (fun _ => colorConj_injective.eq_iff)

/-- The binary itinerary is invariant under the rotation. -/
theorem colorBinaryMask_map_colorRot (w : List CarryColor) :
    colorBinaryMask (w.map colorRot) = colorBinaryMask w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    change decide (colorRot c ≠ CarryColor.zero) :: colorBinaryMask (w.map colorRot) =
      decide (c ≠ CarryColor.zero) :: colorBinaryMask w
    rw [ih]
    cases c <;> simp [colorRot]

theorem colorBinaryMask_map_colorConj (w : List CarryColor) :
    colorBinaryMask (w.map colorConj) = colorBinaryMask w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    change decide (colorConj c ≠ CarryColor.zero) :: colorBinaryMask (w.map colorConj) =
      decide (c ≠ CarryColor.zero) :: colorBinaryMask w
    rw [ih]
    cases c <;> simp [colorConj]

#print axioms colorOf_step_mulOmega
#print axioms colorOf_step_conjPoint
#print axioms orbit_mulOmega
#print axioms orbit_conjPoint
#print axioms coloredFollows_mulOmega
#print axioms coloredFollows_conjPoint


/-! ## Residues modulo `2 ℤ[ω]` and the form eq:map of the step -/

/-- Two lattice points have the same color exactly when they are
congruent modulo `2 ℤ[ω]`. -/
theorem colorOf_eq_iff (z z' : Point) :
    colorOf z = colorOf z' ↔ z.1 % 2 = z'.1 % 2 ∧ z.2 % 2 = z'.2 % 2 := by
  have h1 := Int.emod_two_eq_zero_or_one z.1
  have h2 := Int.emod_two_eq_zero_or_one z.2
  have h3 := Int.emod_two_eq_zero_or_one z'.1
  have h4 := Int.emod_two_eq_zero_or_one z'.2
  unfold colorOf
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;>
    rcases h3 with h3 | h3 <;> rcases h4 with h4 | h4 <;> simp [h1, h2, h3, h4]

/-- `u(z)` is a representative of the residue class of `z`. -/
theorem colorOf_colorCorrection (c : CarryColor) : colorOf (colorCorrection c) = c := by
  cases c <;> decide

theorem colorCorrection_colorOf_congr (z : Point) :
    (colorCorrection (colorOf z)).1 % 2 = z.1 % 2 ∧
      (colorCorrection (colorOf z)).2 % 2 = z.2 % 2 :=
  (colorOf_eq_iff _ _).mp (colorOf_colorCorrection (colorOf z))

/-- The coordinate rule eq:pair is the residue rule eq:map:
`2 F(z) = m z + u(z)` with `m = 1` if `u(z) = 0` and `m = 3` otherwise. -/
theorem two_mul_step (z : Point) :
    2 * (step z).1 = colorMul (colorOf z) * z.1 + (colorCorrection (colorOf z)).1 ∧
    2 * (step z).2 = colorMul (colorOf z) * z.2 + (colorCorrection (colorOf z)).2 := by
  have h := (colored_branch_iff (colorOf z) z (step z)).mpr ⟨rfl, rfl⟩
  exact ⟨h.1.symm, h.2.symm⟩

#print axioms colorOf_eq_iff
#print axioms colorCorrection_colorOf_congr
#print axioms two_mul_step


/-! ## The three axes and their opposite rays -/

/-- On the real axis the map is the shortened `3n+1` map. -/
theorem step_axis_one (n : ℤ) : step (n, 0) = (scalarStep 1 n, 0) := by
  by_cases h : n % 2 = 0 <;> simp [step, scalarStep, h]

/-- On the axis `ℤ ω` the map is the shortened `3n+1` map. -/
theorem step_axis_omega (n : ℤ) : step (0, n) = (0, scalarStep 1 n) := by
  have h := step_mulOmega (n, 0)
  rw [step_axis_one] at h
  simpa [mulOmega] using h

/-- On the axis `ℤ ω²` the map is the shortened `3n+1` map. -/
theorem step_axis_omegaSq (n : ℤ) :
    step (-n, -n) = (-scalarStep 1 n, -scalarStep 1 n) := by
  have h := step_mulOmega (0, n)
  rw [step_axis_omega] at h
  simpa [mulOmega] using h

/-- On the opposite real ray the magnitude follows the shortened `3n-1` map. -/
theorem step_axis_one_neg (n : ℤ) : step (-n, 0) = (-scalarStep (-1) n, 0) := by
  have hT : scalarStep 1 (-n) = -scalarStep (-1) n := by
    unfold scalarStep
    by_cases h : n % 2 = 0
    · have h' : -n % 2 = 0 := by omega
      simp only [h, h', ↓reduceIte]
      omega
    · have h' : ¬ (-n % 2 = 0) := by omega
      simp only [h, h', ↓reduceIte]
      omega
  rw [step_axis_one, hT]

theorem orbit_axis_one (n : ℤ) (k : ℕ) : orbit (n, 0) k = (scalarOrbit 1 n k, 0) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [orbit, ih, step_axis_one, scalarOrbit]

theorem orbit_axis_omega (n : ℤ) (k : ℕ) : orbit (0, n) k = (0, scalarOrbit 1 n k) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [orbit, ih, step_axis_omega, scalarOrbit]

theorem orbit_axis_omegaSq (n : ℤ) (k : ℕ) :
    orbit (-n, -n) k = (-scalarOrbit 1 n k, -scalarOrbit 1 n k) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [orbit, ih, step_axis_omegaSq, scalarOrbit]

#print axioms step_axis_one
#print axioms step_axis_omega
#print axioms step_axis_omegaSq
#print axioms step_axis_one_neg
#print axioms orbit_axis_omegaSq

end ColoredCarry
