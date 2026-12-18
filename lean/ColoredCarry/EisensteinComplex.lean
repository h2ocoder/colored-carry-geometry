import ColoredCarry.FaceCount
import ColoredCarry.Weyl
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The lattice map on Eisenstein integers inside `ℂ` (manuscript Section 2)

The Lean development works in coordinates `Point = ℤ × ℤ`, `(a, b) ↔ a + b ω`.
This file identifies those coordinates with actual complex numbers,
`ω = e^{2πi/3}`, and restates in `ℂ`:

* eq:map: `2 F(z) = m z + u(z)`, with `u(z) ∈ {0, 1, ω, ω²}` the residue
  representative (`two_mul_toEis_step`, `toEis_step_of_zero`,
  `toEis_step_of_ne_zero`);
* equivariance under multiplication by `ω` and complex conjugation
  (`toEis_mulOmega`, `toEis_conjPoint` with `Weyl.lean`);
* lem:cert: `3^s x + C = 2^k y` iff `x` follows the word and ends at `y`
  (`coloredFollows_iff_toEis`);
* eq:colored: `C = A + B ω + G ω²` (`toEis_colorCarry`);
* the face classification of integral returning points in the complex
  triangle `conv{H/D, (H/D)ω, (H/D)ω²}`.

`toEis` is injective, so nothing is lost in either direction.  The ring
`ℤ[ω]` itself, the field `𝔽₄ = ℤ[ω]/2` and the 2-adic completion are not
constructed.
-/

namespace ColoredCarry

open Complex

/-- The lattice point `(a, b)` as the Eisenstein integer `a + b ω ∈ ℂ`. -/
noncomputable def toEis (z : Point) : ℂ := (z.1 : ℂ) + (z.2 : ℂ) * eisOmega

theorem toEis_eq_eisPlane (z : Point) : toEis z = eisPlane (realPoint z) := by
  simp [toEis, eisPlane_apply, realPoint]

theorem toEis_injective : Function.Injective toEis := by
  intro x y h
  rw [toEis_eq_eisPlane, toEis_eq_eisPlane] at h
  have h' := eisPlane.injective h
  simp only [realPoint, Prod.mk.injEq] at h'
  exact Prod.ext (by exact_mod_cast h'.1) (by exact_mod_cast h'.2)

/-- `ω = e^{2πi/3}`. -/
theorem eisOmega_eq_exp :
    eisOmega = Complex.exp (((2 * Real.pi / 3 : ℝ) : ℂ) * Complex.I) := by
  have hc : Real.cos (2 * Real.pi / 3) = -1 / 2 := by
    have h : (2 * Real.pi / 3) = Real.pi - Real.pi / 3 := by ring
    rw [h, Real.cos_pi_sub, Real.cos_pi_div_three]
    norm_num
  have hs : Real.sin (2 * Real.pi / 3) = Real.sqrt 3 / 2 := by
    have h : (2 * Real.pi / 3) = Real.pi - Real.pi / 3 := by ring
    rw [h, Real.sin_pi_sub, Real.sin_pi_div_three]
  rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, hc, hs]
  apply Complex.ext <;> simp [eisOmega]

theorem eisOmega_add_sq : 1 + eisOmega + eisOmega ^ 2 = 0 := by
  rw [eisOmega_sq]; ring

theorem eisOmega_conj : (starRingEnd ℂ) eisOmega = eisOmega ^ 2 := by
  rw [eisOmega_sq]
  apply Complex.ext <;> simp [eisOmega]
  ring

/-- The complex residue representatives `0, 1, ω, ω²`. -/
noncomputable def colorUnit : CarryColor → ℂ
  | .zero => 0
  | .one => 1
  | .omega => eisOmega
  | .omegaSq => eisOmega ^ 2

theorem toEis_colorCorrection (c : CarryColor) :
    toEis (colorCorrection c) = colorUnit c := by
  cases c
  · simp [toEis, colorCorrection, colorUnit]
  · simp [toEis, colorCorrection, colorUnit]
  · simp [toEis, colorCorrection, colorUnit]
  · simp only [toEis, colorCorrection, colorUnit, eisOmega_sq]
    push_cast
    ring

/-- Multiplication by `ω` in coordinates. -/
theorem toEis_mulOmega (z : Point) : toEis (mulOmega z) = eisOmega * toEis z := by
  simp only [toEis, mulOmega]
  push_cast
  linear_combination (-(z.2 : ℂ)) * eisOmega_sq

/-- Complex conjugation in coordinates. -/
theorem toEis_conjPoint (z : Point) :
    toEis (conjPoint z) = (starRingEnd ℂ) (toEis z) := by
  simp only [toEis, conjPoint, map_add, map_mul, map_intCast, eisOmega_conj,
    eisOmega_sq]
  push_cast
  ring

theorem toEis_axis_one (n : ℤ) : toEis (n, 0) = (n : ℂ) := by
  simp [toEis]

theorem toEis_axis_omega (n : ℤ) : toEis (0, n) = (n : ℂ) * eisOmega := by
  simp [toEis]

theorem toEis_axis_omegaSq (n : ℤ) : toEis (-n, -n) = (n : ℂ) * eisOmega ^ 2 := by
  simp only [toEis, eisOmega_sq]
  push_cast
  ring

/-- eq:map in `ℂ`: `2 F(z) = m z + u(z)`. -/
theorem two_mul_toEis_step (z : Point) :
    2 * toEis (step z) =
      (colorMul (colorOf z) : ℂ) * toEis z + colorUnit (colorOf z) := by
  obtain ⟨h1, h2⟩ := two_mul_step z
  have h1' : (2 : ℂ) * ((step z).1 : ℂ) =
      (colorMul (colorOf z) : ℂ) * (z.1 : ℂ) + ((colorCorrection (colorOf z)).1 : ℂ) := by
    exact_mod_cast h1
  have h2' : (2 : ℂ) * ((step z).2 : ℂ) =
      (colorMul (colorOf z) : ℂ) * (z.2 : ℂ) + ((colorCorrection (colorOf z)).2 : ℂ) := by
    exact_mod_cast h2
  rw [← toEis_colorCorrection]
  simp only [toEis]
  linear_combination h1' + eisOmega * h2'

/-- eq:map, first branch: `F(z) = z / 2` when `u(z) = 0`. -/
theorem toEis_step_of_zero (z : Point) (h : colorOf z = .zero) :
    toEis (step z) = toEis z / 2 := by
  have h2 := two_mul_toEis_step z
  rw [h] at h2
  simp only [colorMul, colorUnit, Int.cast_one, one_mul, add_zero] at h2
  rw [← h2]
  ring

/-- eq:map, second branch: `F(z) = (3 z + u(z)) / 2` when `u(z) ≠ 0`. -/
theorem toEis_step_of_ne_zero (z : Point) (h : colorOf z ≠ .zero) :
    toEis (step z) = (3 * toEis z + colorUnit (colorOf z)) / 2 := by
  have h2 := two_mul_toEis_step z
  have hm : (colorMul (colorOf z) : ℂ) = 3 := by
    cases hc : colorOf z
    · exact (h hc).elim
    · simp [colorMul]
    · simp [colorMul]
    · simp [colorMul]
  rw [hm] at h2
  rw [← h2]
  ring

/-- lem:cert in `ℂ`: the affine identity `3^s x + C = 2^k y` holds exactly
when `x` follows the colored word and reaches `y` after `k` steps. -/
theorem coloredFollows_iff_toEis (w : List CarryColor) (x y : Point) :
    coloredFollows w x y ↔
      (3 : ℂ) ^ colorOddCount w * toEis x + toEis (colorCarry w) =
        (2 : ℂ) ^ w.length * toEis y := by
  rw [← colored_affine_iff, coloredAffine, colorScale_eq]
  have key : (3 : ℂ) ^ colorOddCount w * toEis x + toEis (colorCarry w) =
      toEis ((3 : ℤ) ^ colorOddCount w * x.1 + (colorCarry w).1,
        (3 : ℤ) ^ colorOddCount w * x.2 + (colorCarry w).2) := by
    simp only [toEis]
    push_cast
    ring
  have key2 : (2 : ℂ) ^ w.length * toEis y =
      toEis ((2 : ℤ) ^ w.length * y.1, (2 : ℤ) ^ w.length * y.2) := by
    simp only [toEis]
    push_cast
    ring
  rw [key, key2]
  constructor
  · rintro ⟨h1, h2⟩
    rw [h1, h2]
  · intro h
    have h' := toEis_injective h
    exact ⟨congrArg Prod.fst h', congrArg Prod.snd h'⟩

/-- eq:colored: `C = A + B ω + G ω²`. -/
theorem toEis_colorCarry (w : List CarryColor) :
    toEis (colorCarry w) =
      (colorMass .one w : ℂ) + (colorMass .omega w : ℂ) * eisOmega +
        (colorMass .omegaSq w : ℂ) * eisOmega ^ 2 := by
  simp only [toEis, (colorCarry_partition w).1, (colorCarry_partition w).2,
    eisOmega_sq]
  push_cast
  ring

/-- eq:point for an integral return: `D x = C`. -/
theorem colorDenom_mul_toEis_of_return (w : List CarryColor) (x : Point)
    (hx : coloredFollows w x x) :
    (colorDenom w : ℂ) * toEis x = toEis (colorCarry w) := by
  obtain ⟨h1, h2⟩ := (colored_return_iff w x).mp hx
  have h1' : (colorDenom w : ℂ) * (x.1 : ℂ) = ((colorCarry w).1 : ℂ) := by
    exact_mod_cast h1
  have h2' : (colorDenom w : ℂ) * (x.2 : ℂ) = ((colorCarry w).2 : ℂ) := by
    exact_mod_cast h2
  simp only [toEis]
  linear_combination h1' + eisOmega * h2'

#print axioms toEis_injective
#print axioms eisOmega_eq_exp
#print axioms toEis_mulOmega
#print axioms toEis_conjPoint
#print axioms two_mul_toEis_step
#print axioms coloredFollows_iff_toEis
#print axioms toEis_colorCarry


/-! ## Face classification of integral returns in the complex triangle -/

/-- thm:triangle: an integral returning point lies in its complex carry
triangle. -/
theorem toEis_mem_complexCarryTriangle (w : List CarryColor)
    (hs : 0 < colorOddCount w) (x : Point) (hx : coloredFollows w x x) :
    toEis x ∈ complexCarryTriangle w := by
  rw [toEis_eq_eisPlane, ← eisPlane_image_carryTriangle]
  exact Set.mem_image_of_mem _ (return_mem_carryTriangle w hs x hx)

/-- Vertices use one color. -/
theorem toEis_eq_vertex_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) {c : CarryColor} (hc : c ≠ .zero) :
    toEis x = complexTriangleVertex w c ↔
      c ∈ w ∧ ∀ d : CarryColor, d ≠ .zero → d ≠ c → d ∉ w := by
  rw [toEis_eq_eisPlane, ← eisPlane_triangleVertex, eisPlane.injective.eq_iff]
  exact return_eq_vertex_iff w hs x hx hc

/-- Relative interiors of edges use two colors. -/
theorem toEis_mem_openSegment_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) {a b g : CarryColor}
    (ha : a ≠ .zero) (hb : b ≠ .zero) (hg : g ≠ .zero)
    (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g) :
    toEis x ∈ openSegment ℝ (complexTriangleVertex w a) (complexTriangleVertex w b) ↔
      a ∈ w ∧ b ∈ w ∧ g ∉ w := by
  rw [toEis_eq_eisPlane, ← eisPlane_triangleVertex, ← eisPlane_triangleVertex,
    eisPlane_mem_openSegment_iff]
  exact return_mem_openSegment_iff w hs x hx ha hb hg hab hag hbg

/-- The interior uses all three colors. -/
theorem toEis_mem_interior_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) :
    toEis x ∈ interior (complexCarryTriangle w) ↔
      ∀ c : CarryColor, c ≠ .zero → c ∈ w := by
  rw [toEis_eq_eisPlane, ← eisPlane_image_carryTriangle,
    eisPlane_mem_interior_image_iff]
  exact return_mem_interior_iff w hs x hx

#print axioms toEis_mem_complexCarryTriangle
#print axioms toEis_eq_vertex_iff
#print axioms toEis_mem_openSegment_iff
#print axioms toEis_mem_interior_iff

end ColoredCarry
