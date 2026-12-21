import ColoredCarry.Entropy
import ColoredCarry.ParityCoding
import Mathlib.Data.Rat.Cast.Order
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.Intrinsic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Instances.Real.Lemmas

/-! Keep a common odd denominator q, storing only the numerator pair. -/

namespace ColoredCarry

def numeratorStep (q : ℤ) (z : Point) : Point :=
  if z.1 % 2 = 0 then
    if z.2 % 2 = 0 then (z.1 / 2, z.2 / 2)
    else (3*z.1 / 2, (3*z.2+q) / 2)
  else
    if z.2 % 2 = 0 then ((3*z.1+q) / 2, 3*z.2 / 2)
    else ((3*z.1-q) / 2, (3*z.2-q) / 2)

theorem numeratorStep_one : numeratorStep 1 = step := rfl

def numeratorOrbit (q : ℤ) (z : Point) : ℕ → Point
  | 0 => z
  | n+1 => numeratorStep q (numeratorOrbit q z n)

/-- Exact cleared branch equations, including absence of rounding. -/
theorem numerator_equations {q : ℤ} (hq : q % 2 = 1) (z : Point) :
    let c : Point := if z.1 % 2 = 0 then
        (if z.2 % 2 = 0 then (0,0) else (0,1))
      else (if z.2 % 2 = 0 then (1,0) else (-1,-1))
    2 * (numeratorStep q z).1 = (multiplier (binaryOdd z) : ℤ)*z.1 + q*c.1 ∧
    2 * (numeratorStep q z).2 = (multiplier (binaryOdd z) : ℤ)*z.2 + q*c.2 := by
  rcases z with ⟨a,b⟩
  by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0 <;>
    simp [numeratorStep,binaryOdd,multiplier,ha,hb] <;> omega

theorem numerator_height {q : ℤ} (hq : q % 2 = 1) (z : Point) :
    2 * height (numeratorStep q z) ≤ multiplier (binaryOdd z)*height z + q.natAbs := by
  obtain ⟨h₁,h₂⟩ := numerator_equations hq z
  have ha : z.1.natAbs ≤ height z := le_max_left _ _
  have hb : z.2.natAbs ≤ height z := le_max_right _ _
  generalize numeratorStep q z = y at *
  by_cases h : z.1 % 2 = 0 <;> by_cases k : z.2 % 2 = 0 <;>
    simp [binaryOdd,multiplier,h,k] at h₁ h₂ ⊢ <;>
    unfold height at * <;> omega

theorem rational_subcritical_repeat {q : ℤ} (hq : q % 2 = 1) (z : Point)
    (hs : Subcritical (fun i => binaryOdd (numeratorOrbit q z i))) :
    ∃ i j : ℕ, i < j ∧ numeratorOrbit q z i = numeratorOrbit q z j := by
  obtain ⟨K,_,hK⟩ := bounded_error_returns q.natAbs (by omega)
    (fun i => binaryOdd (numeratorOrbit q z i))
    (fun i => height (numeratorOrbit q z i))
    (fun i => numerator_height hq (numeratorOrbit q z i)) hs
  exact repeat_of_returns _ K hK

#print axioms numerator_equations
#print axioms rational_subcritical_repeat

/-- Repeat equality for a fixed odd-denominator numerator orbit propagates
through every subsequent step. The propagation itself needs no parity premise. -/
theorem numerator_repeat_persists {q : ℤ} {z : Point} {i j : ℕ}
    (h : numeratorOrbit q z i = numeratorOrbit q z j) (t : ℕ) :
    numeratorOrbit q z (i+t) = numeratorOrbit q z (j+t) := by
  induction t with
  | zero => simpa using h
  | succ t ih => exact congrArg (numeratorStep q) ih

/-- The negative lower homogeneous logarithmic rate implies eventual
periodicity on the fixed odd-denominator numerator lattice. This is not
yet an identification with the Hausdorff dimension of a 2-adic fiber. -/
theorem rational_negative_liminf_eventuallyPeriodic {q : ℤ}
    (hq : q % 2 = 1) (z : Point)
    (h : Filter.liminf
      (normalizedLogRate (fun i => binaryOdd (numeratorOrbit q z i)))
      Filter.atTop < 0) :
    ∃ i j : ℕ, i < j ∧
      ∀ t : ℕ, numeratorOrbit q z (i+t) = numeratorOrbit q z (j+t) := by
  have hs := (subcritical_iff_liminf_normalizedLogRate
    (fun i => binaryOdd (numeratorOrbit q z i))).mpr h
  obtain ⟨i, j, hij, he⟩ := rational_subcritical_repeat hq z hs
  exact ⟨i, j, hij, fun t => numerator_repeat_persists he t⟩

/-- The manuscript's growth obstruction for a nonperiodic integral
trajectory, independently of any unproved dimension identification. -/
theorem integer_nonperiodic_liminf_nonneg (z : Point)
    (h : ¬ EventuallyPeriodic z) :
    0 ≤ Filter.liminf (normalizedLogRate (code z)) Filter.atTop := by
  by_contra! hn
  exact h (subcritical_eventuallyPeriodic z
    ((subcritical_iff_liminf_normalizedLogRate (code z)).mpr hn))

#print axioms numerator_repeat_persists
#print axioms rational_negative_liminf_eventuallyPeriodic
#print axioms integer_nonperiodic_liminf_nonneg



/-- Odd rescaling preserves the parity class of an integer numerator. -/
theorem odd_scale_emod_two (k a : ℤ) (hk : k % 2 = 1) :
    (k*a) % 2 = a % 2 := by
  rw [Int.mul_emod, hk, one_mul, Int.emod_emod]

/-- The cleared numerator map is compatible with odd rescaling of its
common denominator. This is an arithmetic representation lemma, not
yet a construction of the map on all 2-adic integer points. -/
theorem numeratorStep_scale {q k : ℤ} (hq : q % 2 = 1)
    (hk : k % 2 = 1) (z : Point) :
    numeratorStep (k*q) (k*z.1,k*z.2) =
      (k*(numeratorStep q z).1,k*(numeratorStep q z).2) := by
  let y : Point := (k*z.1,k*z.2)
  have hkq : (k*q) % 2 = 1 := (odd_scale_emod_two k q hk).trans hq
  have ha : y.1 % 2 = z.1 % 2 := odd_scale_emod_two k z.1 hk
  have hb : y.2 % 2 = z.2 % 2 := odd_scale_emod_two k z.2 hk
  obtain ⟨h₁,h₂⟩ := numerator_equations hq z
  obtain ⟨g₁,g₂⟩ := numerator_equations hkq y
  change numeratorStep (k*q) y =
    (k*(numeratorStep q z).1,k*(numeratorStep q z).2)
  by_cases hza : z.1 % 2 = 0 <;> by_cases hzb : z.2 % 2 = 0
  all_goals
    simp [binaryOdd,multiplier,ha,hb,hza,hzb] at h₁ h₂ g₁ g₂
    have e₁ := congrArg (fun v : ℤ => k*v) h₁
    have e₂ := congrArg (fun v : ℤ => k*v) h₂
    change _ = _ at e₁
    change _ = _ at e₂
    dsimp only [y,Prod.fst,Prod.snd] at g₁ g₂
    apply Prod.ext
    · change (numeratorStep (k*q) y).1 = k*(numeratorStep q z).1
      dsimp only [y]
      nlinarith only [e₁,g₁]
    · change (numeratorStep (k*q) y).2 = k*(numeratorStep q z).2
      dsimp only [y]
      nlinarith only [e₂,g₂]

/-- Odd rescaling commutes with the entire numerator trajectory. -/
theorem numeratorOrbit_scale {q k : ℤ} (hq : q % 2 = 1)
    (hk : k % 2 = 1) (z : Point) (n : ℕ) :
    numeratorOrbit (k*q) (k*z.1,k*z.2) n =
      (k*(numeratorOrbit q z n).1,k*(numeratorOrbit q z n).2) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [numeratorOrbit,ih]
    exact numeratorStep_scale hq hk (numeratorOrbit q z n)

/-- Cross multiplication identifies different odd-denominator
representations throughout their numerator orbits. -/
theorem numeratorOrbit_cross {q r : ℤ} (hq : q % 2 = 1)
    (hr : r % 2 = 1) (z w : Point)
    (h : (r*z.1,r*z.2) = (q*w.1,q*w.2)) (n : ℕ) :
    (r*(numeratorOrbit q z n).1,r*(numeratorOrbit q z n).2) =
      (q*(numeratorOrbit r w n).1,q*(numeratorOrbit r w n).2) := by
  rw [← numeratorOrbit_scale hq hr, ← numeratorOrbit_scale hr hq,
    mul_comm r q,h]

#print axioms odd_scale_emod_two
#print axioms numeratorStep_scale
#print axioms numeratorOrbit_scale
#print axioms numeratorOrbit_cross

/-- The rational coordinates represented by a numerator pair and a common
denominator. Nonzero denominators are required by the equality lemma below. -/
def numeratorCoordinates (q : ℤ) (z : Point) : ℚ × ℚ :=
  ((z.1 : ℚ) / (q : ℚ), (z.2 : ℚ) / (q : ℚ))

/-- Equality of represented rational coordinates is exactly cross multiplication. -/
theorem numeratorCoordinates_eq_iff {q r : ℤ} (hq : q ≠ 0)
    (hr : r ≠ 0) (z w : Point) :
    numeratorCoordinates q z = numeratorCoordinates r w ↔
      (r*z.1,r*z.2) = (q*w.1,q*w.2) := by
  have hq' : (q : ℚ) ≠ 0 := by exact_mod_cast hq
  have hr' : (r : ℚ) ≠ 0 := by exact_mod_cast hr
  constructor
  · intro h
    have h₁ := congrArg Prod.fst h
    have h₂ := congrArg Prod.snd h
    change (z.1 : ℚ) / (q : ℚ) = (w.1 : ℚ) / (r : ℚ) at h₁
    change (z.2 : ℚ) / (q : ℚ) = (w.2 : ℚ) / (r : ℚ) at h₂
    have e₁ := (div_eq_div_iff hq' hr').mp h₁
    have e₂ := (div_eq_div_iff hq' hr').mp h₂
    apply Prod.ext
    · change r*z.1 = q*w.1
      rw [mul_comm r z.1, mul_comm q w.1]
      exact_mod_cast e₁
    · change r*z.2 = q*w.2
      rw [mul_comm r z.2, mul_comm q w.2]
      exact_mod_cast e₂
  · intro h
    have e₁ := congrArg Prod.fst h
    have e₂ := congrArg Prod.snd h
    change r*z.1 = q*w.1 at e₁
    change r*z.2 = q*w.2 at e₂
    rw [mul_comm r z.1, mul_comm q w.1] at e₁
    rw [mul_comm r z.2, mul_comm q w.2] at e₂
    apply Prod.ext
    · change (z.1 : ℚ) / (q : ℚ) = (w.1 : ℚ) / (r : ℚ)
      apply (div_eq_div_iff hq' hr').mpr
      exact_mod_cast e₁
    · change (z.2 : ℚ) / (q : ℚ) = (w.2 : ℚ) / (r : ℚ)
      apply (div_eq_div_iff hq' hr').mpr
      exact_mod_cast e₂

/-- The rational-coordinate trajectory is independent of the chosen
common odd-denominator representation. -/
theorem numeratorCoordinates_orbit_eq {q r : ℤ} (hq : q % 2 = 1)
    (hr : r % 2 = 1) (z w : Point)
    (h : numeratorCoordinates q z = numeratorCoordinates r w) (n : ℕ) :
    numeratorCoordinates q (numeratorOrbit q z n) =
      numeratorCoordinates r (numeratorOrbit r w n) := by
  have hq0 : q ≠ 0 := by omega
  have hr0 : r ≠ 0 := by omega
  exact (numeratorCoordinates_eq_iff hq0 hr0 _ _).mpr
    (numeratorOrbit_cross hq hr z w
      ((numeratorCoordinates_eq_iff hq0 hr0 z w).mp h) n)

/-- Both coordinate parity residues are independent of the chosen odd
denominator; this identifies the selected affine branch. -/
theorem numeratorCoordinates_parity_eq {q r : ℤ} (hq : q % 2 = 1)
    (hr : r % 2 = 1) (z w : Point)
    (h : numeratorCoordinates q z = numeratorCoordinates r w) :
    z.1 % 2 = w.1 % 2 ∧ z.2 % 2 = w.2 % 2 := by
  have hq0 : q ≠ 0 := by omega
  have hr0 : r ≠ 0 := by omega
  have e := (numeratorCoordinates_eq_iff hq0 hr0 z w).mp h
  have e₁ := congrArg (fun v : Point => v.1 % 2) e
  have e₂ := congrArg (fun v : Point => v.2 % 2) e
  change (r*z.1) % 2 = (q*w.1) % 2 at e₁
  change (r*z.2) % 2 = (q*w.2) % 2 at e₂
  rw [odd_scale_emod_two r z.1 hr, odd_scale_emod_two q w.1 hq] at e₁
  rw [odd_scale_emod_two r z.2 hr, odd_scale_emod_two q w.2 hq] at e₂
  exact ⟨e₁,e₂⟩

/-- The entire binary itinerary is independent of the chosen common
odd-denominator representation. -/
theorem numeratorCoordinates_code_eq {q r : ℤ} (hq : q % 2 = 1)
    (hr : r % 2 = 1) (z w : Point)
    (h : numeratorCoordinates q z = numeratorCoordinates r w) (n : ℕ) :
    binaryOdd (numeratorOrbit q z n) = binaryOdd (numeratorOrbit r w n) := by
  obtain ⟨ha,hb⟩ := numeratorCoordinates_parity_eq hq hr _ _
    (numeratorCoordinates_orbit_eq hq hr z w h n)
  simp only [binaryOdd,ha,hb]

#print axioms numeratorCoordinates_eq_iff
#print axioms numeratorCoordinates_orbit_eq
#print axioms numeratorCoordinates_parity_eq
#print axioms numeratorCoordinates_code_eq

/-! The rational points of the 2-adic coordinate plane have common
positive odd denominators. This is the arithmetic representation premise
of manuscript thm:subcritical, not yet a conjugacy with the 2-adic map. -/
section PadicRepresentation

local instance : Fact (Nat.Prime 2) := ⟨by decide⟩

/-- A rational lies in the 2-adic unit ball exactly when its reduced
denominator is odd. -/
theorem rational_padic_norm_le_one_iff (x : ℚ) :
    ‖(x : ℚ_[2])‖ ≤ 1 ↔ ¬ (2 : ℕ) ∣ x.den := by
  constructor
  · intro hx hd
    have hu : IsUnit (x.den : ℤ_[2]) := PadicInt.isUnit_den x hx
    have he : ‖(x.den : ℤ_[2])‖ = 1 := PadicInt.isUnit_iff.mp hu
    have hl : ‖(x.den : ℤ_[2])‖ < 1 :=
      PadicInt.norm_natCast_lt_one_iff.mpr hd
    exact (not_lt_of_ge he.ge) hl
  · exact Padic.norm_rat_le_one

/-- Two rational 2-adic integral coordinates admit a common positive odd
denominator, without assuming that the coordinates are nonzero. -/
theorem exists_common_odd_denominator (x y : ℚ)
    (hx : ‖(x : ℚ_[2])‖ ≤ 1) (hy : ‖(y : ℚ_[2])‖ ≤ 1) :
    ∃ (q : ℤ) (z : Point), 0 < q ∧ q % 2 = 1 ∧
      numeratorCoordinates q z = (x,y) := by
  have hxd := (rational_padic_norm_le_one_iff x).mp hx
  have hyd := (rational_padic_norm_le_one_iff y).mp hy
  have hxodd : (x.den : ℤ) % 2 = 1 := by omega
  have hyodd : (y.den : ℤ) % 2 = 1 := by omega
  have hxpos : 0 < (x.den : ℤ) := by exact_mod_cast x.pos
  have hypos : 0 < (y.den : ℤ) := by exact_mod_cast y.pos
  have hxr : (x.den : ℚ) ≠ 0 := by exact_mod_cast x.den_ne_zero
  have hyr : (y.den : ℚ) ≠ 0 := by exact_mod_cast y.den_ne_zero
  refine ⟨(x.den : ℤ) * (y.den : ℤ),
    (x.num * (y.den : ℤ), y.num * (x.den : ℤ)),
    mul_pos hxpos hypos, ?_, ?_⟩
  · rw [Int.mul_emod, hxodd, hyodd]
    decide
  · apply Prod.ext
    · change ((x.num * (y.den : ℤ) : ℤ) : ℚ) /
          (((x.den : ℤ) * (y.den : ℤ) : ℤ) : ℚ) = x
      push_cast
      calc
        (x.num : ℚ) * (y.den : ℚ) / ((x.den : ℚ) * (y.den : ℚ)) =
            (x.num : ℚ) / (x.den : ℚ) := by field_simp [hxr, hyr]
        _ = x := x.num_div_den
    · change ((y.num * (x.den : ℤ) : ℤ) : ℚ) /
          (((x.den : ℤ) * (y.den : ℤ) : ℤ) : ℚ) = y
      push_cast
      calc
        (y.num : ℚ) * (x.den : ℚ) / ((x.den : ℚ) * (y.den : ℚ)) =
            (y.num : ℚ) / (y.den : ℚ) := by field_simp [hxr, hyr] <;> ring
        _ = y := y.num_div_den

#print axioms rational_padic_norm_le_one_iff
#print axioms exists_common_odd_denominator

/-- Odd integer denominators have 2-adic norm one. -/
theorem odd_denominator_padic_norm {q : ℤ} (hq : q % 2 = 1) :
    ‖(q : ℚ_[2])‖ = 1 := by
  have hb : ‖(q : ℚ_[2])‖ ≤ 1 := by
    rw [← PadicInt.norm_intCast_eq_padic_norm]
    exact PadicInt.norm_le_one _
  have hn : ¬ ‖(q : ℚ_[2])‖ < 1 := by
    intro h
    have hd : (2 : ℤ) ∣ q := Padic.norm_intCast_lt_one_iff.mp h
    omega
  exact le_antisymm hb (le_of_not_gt hn)

/-- Every odd-denominator integer fraction belongs to the 2-adic unit
ball. This is the converse to existence of a common odd denominator. -/
theorem odd_denominator_padic_norm_le_one {q : ℤ} (hq : q % 2 = 1)
    (a : ℤ) : ‖(a : ℚ_[2]) / (q : ℚ_[2])‖ ≤ 1 := by
  rw [norm_div, odd_denominator_padic_norm hq, div_one,
    ← PadicInt.norm_intCast_eq_padic_norm]
  exact PadicInt.norm_le_one _

/-- Norm below one detects exactly the even numerator in any odd
denominator representation, independently of cancellation. -/
theorem odd_denominator_padic_even_iff {q : ℤ} (hq : q % 2 = 1)
    (a : ℤ) : ‖(a : ℚ_[2]) / (q : ℚ_[2])‖ < 1 ↔ a % 2 = 0 := by
  rw [norm_div, odd_denominator_padic_norm hq, div_one,
    Padic.norm_intCast_lt_one_iff]
  omega

#print axioms odd_denominator_padic_norm
#print axioms odd_denominator_padic_norm_le_one
#print axioms odd_denominator_padic_even_iff


/-- Coordinates in the ambient 2-adic field, using a common numerator
denominator. The unit-ball property is separately proved for odd q. -/
noncomputable def padicNumeratorCoordinates (q : ℤ) (z : Point) : ℚ_[2] × ℚ_[2] :=
  ((z.1 : ℚ_[2]) / (q : ℚ_[2]), (z.2 : ℚ_[2]) / (q : ℚ_[2]))

/-- The manuscript's four affine branches in ambient 2-adic coordinates.
Closure on arbitrary unit-ball points is a separate obligation. -/
noncomputable def padicCoordinateStep (z : ℚ_[2] × ℚ_[2]) :
    ℚ_[2] × ℚ_[2] :=
  if ‖z.1‖ < 1 then
    if ‖z.2‖ < 1 then (z.1 / 2, z.2 / 2)
    else (3*z.1 / 2, (3*z.2+1) / 2)
  else
    if ‖z.2‖ < 1 then ((3*z.1+1) / 2, 3*z.2 / 2)
    else ((3*z.1-1) / 2, (3*z.2-1) / 2)

/-- A cleared integer branch equation gives the same affine equation
after embedding into the 2-adic field. -/
private theorem padic_cleared_coordinate {q a b m c : ℤ}
    (hq : q ≠ 0) (h : 2*b = m*a+q*c) :
    ((m : ℚ_[2]) * ((a : ℚ_[2]) / (q : ℚ_[2])) + (c : ℚ_[2])) / 2 =
      (b : ℚ_[2]) / (q : ℚ_[2]) := by
  have hq' : (q : ℚ_[2]) ≠ 0 := by exact_mod_cast hq
  have ht : (2 : ℚ_[2]) ≠ 0 := by norm_num
  have he : (2 : ℚ_[2]) * (b : ℚ_[2]) =
      (m : ℚ_[2]) * (a : ℚ_[2]) + (q : ℚ_[2]) * (c : ℚ_[2]) := by
    exact_mod_cast h
  calc
    _ = ((m : ℚ_[2]) * (a : ℚ_[2]) + (q : ℚ_[2]) * (c : ℚ_[2])) /
        (2 * (q : ℚ_[2])) := by field_simp [hq',ht] <;> ring
    _ = _ := by rw [← he]; field_simp [hq',ht]

/-- The actual parity-selected affine branches commute with the fixed
odd-denominator numerator dynamics. -/
theorem padicCoordinateStep_numerator {q : ℤ} (hq : q % 2 = 1)
    (z : Point) :
    padicCoordinateStep (padicNumeratorCoordinates q z) =
      padicNumeratorCoordinates q (numeratorStep q z) := by
  have hq0 : q ≠ 0 := by omega
  obtain ⟨h₁,h₂⟩ := numerator_equations hq z
  have ha' := odd_denominator_padic_even_iff hq z.1
  have hb' := odd_denominator_padic_even_iff hq z.2
  by_cases ha : z.1 % 2 = 0 <;> by_cases hb : z.2 % 2 = 0
  all_goals
    simp [binaryOdd,multiplier,ha,hb] at h₁ h₂
    simp only [padicCoordinateStep,padicNumeratorCoordinates,ha',hb',ha,hb,
      if_true,if_false]
    apply Prod.ext
  · simpa using (padic_cleared_coordinate (a := z.1) (b := (numeratorStep q z).1) (m := 1) (c := 0) hq0 (by simpa [sub_eq_add_neg] using h₁))
  · simpa using (padic_cleared_coordinate (a := z.2) (b := (numeratorStep q z).2) (m := 1) (c := 0) hq0 (by simpa [sub_eq_add_neg] using h₂))
  · simpa using (padic_cleared_coordinate (a := z.1) (b := (numeratorStep q z).1) (m := 3) (c := 0) hq0 (by simpa [sub_eq_add_neg] using h₁))
  · simpa using (padic_cleared_coordinate (a := z.2) (b := (numeratorStep q z).2) (m := 3) (c := 1) hq0 (by simpa [sub_eq_add_neg] using h₂))
  · simpa using (padic_cleared_coordinate (a := z.1) (b := (numeratorStep q z).1) (m := 3) (c := 1) hq0 (by simpa [sub_eq_add_neg] using h₁))
  · simpa using (padic_cleared_coordinate (a := z.2) (b := (numeratorStep q z).2) (m := 3) (c := 0) hq0 (by simpa [sub_eq_add_neg] using h₂))
  · simpa [sub_eq_add_neg] using
      (padic_cleared_coordinate (a := z.1) (b := (numeratorStep q z).1) (m := 3) (c := -1) hq0 (by simpa [sub_eq_add_neg] using h₁))
  · simpa [sub_eq_add_neg] using
      (padic_cleared_coordinate (a := z.2) (b := (numeratorStep q z).2) (m := 3) (c := -1) hq0 (by simpa [sub_eq_add_neg] using h₂))

#print axioms padicCoordinateStep_numerator

/-- Iteration of the ambient affine branches; the full unit-ball self-map
is a separate obligation. -/
noncomputable def padicCoordinateOrbit (z : ℚ_[2] × ℚ_[2]) :
    ℕ → ℚ_[2] × ℚ_[2]
  | 0 => z
  | n+1 => padicCoordinateStep (padicCoordinateOrbit z n)

/-- Fixed odd-denominator transport at every finite time. -/
theorem padicCoordinateOrbit_numerator {q : ℤ} (hq : q % 2 = 1)
    (z : Point) (n : ℕ) :
    padicCoordinateOrbit (padicNumeratorCoordinates q z) n =
      padicNumeratorCoordinates q (numeratorOrbit q z n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [padicCoordinateOrbit, ih, padicCoordinateStep_numerator hq, numeratorOrbit]

/-- Every point of the transported rational orbit is in the unit ball. -/
theorem padicCoordinateOrbit_numerator_unitBall {q : ℤ} (hq : q % 2 = 1)
    (z : Point) (n : ℕ) :
    ‖(padicCoordinateOrbit (padicNumeratorCoordinates q z) n).1‖ ≤ 1 ∧
    ‖(padicCoordinateOrbit (padicNumeratorCoordinates q z) n).2‖ ≤ 1 := by
  rw [padicCoordinateOrbit_numerator hq]
  exact ⟨odd_denominator_padic_norm_le_one hq _,
    odd_denominator_padic_norm_le_one hq _⟩

/-- Binary itinerary in the ambient coordinates, restricted to unit-ball
orbits when interpreted as a parity itinerary. -/
noncomputable def padicCoordinateCode (z : ℚ_[2] × ℚ_[2]) (n : ℕ) : Bool :=
  decide (¬ (‖(padicCoordinateOrbit z n).1‖ < 1 ∧
    ‖(padicCoordinateOrbit z n).2‖ < 1))

theorem padicCoordinateCode_numerator {q : ℤ} (hq : q % 2 = 1)
    (z : Point) (n : ℕ) :
    padicCoordinateCode (padicNumeratorCoordinates q z) n =
      binaryOdd (numeratorOrbit q z n) := by
  unfold padicCoordinateCode
  rw [padicCoordinateOrbit_numerator hq]
  simp only [padicNumeratorCoordinates, Prod.fst, Prod.snd, binaryOdd,
    odd_denominator_padic_even_iff hq]

/-- The negative lower logarithmic growth criterion implies eventual
periodicity for the transported rational point. This is not yet a
Hausdorff dimension statement. -/
theorem padicNumerator_negative_liminf_eventuallyPeriodic {q : ℤ}
    (hq : q % 2 = 1) (z : Point)
    (h : Filter.liminf
      (normalizedLogRate (padicCoordinateCode (padicNumeratorCoordinates q z)))
      Filter.atTop < 0) :
    ∃ i j : ℕ, i < j ∧ ∀ t : ℕ,
      padicCoordinateOrbit (padicNumeratorCoordinates q z) (i+t) =
      padicCoordinateOrbit (padicNumeratorCoordinates q z) (j+t) := by
  have hc : padicCoordinateCode (padicNumeratorCoordinates q z) =
      (fun n => binaryOdd (numeratorOrbit q z n)) := by
    funext n
    exact padicCoordinateCode_numerator hq z n
  rw [hc] at h
  obtain ⟨i,j,hij,he⟩ := rational_negative_liminf_eventuallyPeriodic hq z h
  refine ⟨i,j,hij,fun t => ?_⟩
  rw [padicCoordinateOrbit_numerator hq, padicCoordinateOrbit_numerator hq, he t]

#print axioms padicCoordinateOrbit
#print axioms padicCoordinateOrbit_numerator
#print axioms padicCoordinateOrbit_numerator_unitBall
#print axioms padicCoordinateCode
#print axioms padicCoordinateCode_numerator
#print axioms padicNumerator_negative_liminf_eventuallyPeriodic

/-- Every rational pair in the 2-adic unit ball has an actual
fixed positive odd-denominator representation in the ambient field. -/
theorem exists_padic_common_odd_denominator (x y : ℚ)
    (hx : ‖(x : ℚ_[2])‖ ≤ 1) (hy : ‖(y : ℚ_[2])‖ ≤ 1) :
    ∃ (q : ℤ) (z : Point), 0 < q ∧ q % 2 = 1 ∧
      padicNumeratorCoordinates q z = ((x : ℚ_[2]), (y : ℚ_[2])) := by
  obtain ⟨q,z,hqpos,hq,he⟩ := exists_common_odd_denominator x y hx hy
  refine ⟨q,z,hqpos,hq,?_⟩
  apply Prod.ext
  · have h := congrArg (fun p : ℚ × ℚ => (p.1 : ℚ_[2])) he
    change (((z.1 : ℚ) / (q : ℚ) : ℚ) : ℚ_[2]) = (x : ℚ_[2]) at h
    push_cast at h
    exact h
  · have h := congrArg (fun p : ℚ × ℚ => (p.2 : ℚ_[2])) he
    change (((z.2 : ℚ) / (q : ℚ) : ℚ) : ℚ_[2]) = (y : ℚ_[2]) at h
    push_cast at h
    exact h

/-- Manuscript subcritical periodicity, in growth-rate form, for every
rational pair in the 2-adic unit ball. The dimension identification is
a separate obligation. -/
theorem padicRational_negative_liminf_eventuallyPeriodic (x y : ℚ)
    (hx : ‖(x : ℚ_[2])‖ ≤ 1) (hy : ‖(y : ℚ_[2])‖ ≤ 1)
    (h : Filter.liminf
      (normalizedLogRate (padicCoordinateCode ((x : ℚ_[2]), (y : ℚ_[2]))))
      Filter.atTop < 0) :
    ∃ i j : ℕ, i < j ∧ ∀ t : ℕ,
      padicCoordinateOrbit ((x : ℚ_[2]), (y : ℚ_[2])) (i+t) =
      padicCoordinateOrbit ((x : ℚ_[2]), (y : ℚ_[2])) (j+t) := by
  obtain ⟨q,z,_,hq,he⟩ := exists_padic_common_odd_denominator x y hx hy
  rw [← he] at h ⊢
  exact padicNumerator_negative_liminf_eventuallyPeriodic hq z h

#print axioms exists_padic_common_odd_denominator
#print axioms padicRational_negative_liminf_eventuallyPeriodic

/-- The shortened scalar map in ambient 2-adic coordinates. -/
noncomputable def padicScalarStep (x : ℚ_[2]) : ℚ_[2] :=
  if ‖x‖ < 1 then x/2 else (3*x+1)/2

/-- Fixed odd-denominator scalar transport. -/
theorem padicScalarStep_numerator {q : ℤ} (hq : q % 2 = 1) (a : ℤ) :
    padicScalarStep ((a : ℚ_[2]) / (q : ℚ_[2])) =
      (scalarStep q a : ℚ_[2]) / (q : ℚ_[2]) := by
  have hq0 : q ≠ 0 := by omega
  by_cases ha : a % 2 = 0
  · have he : 2 * scalarStep q a = a := by
      simp [scalarStep,ha]; omega
    simp only [padicScalarStep, odd_denominator_padic_even_iff hq, ha, if_true]
    simpa using (padic_cleared_coordinate (a := a) (b := scalarStep q a)
      (m := 1) (c := 0) hq0 (by simpa using he))
  · have he : 2 * scalarStep q a = 3*a+q := by
      have hodd := Int.emod_two_eq_zero_or_one a
      simp [scalarStep,ha]; omega
    simp only [padicScalarStep, odd_denominator_padic_even_iff hq, ha, if_false]
    simpa using (padic_cleared_coordinate (a := a) (b := scalarStep q a)
      (m := 3) (c := 1) hq0 (by simpa using he))

noncomputable def padicScalarOrbit (x : ℚ_[2]) : ℕ → ℚ_[2]
  | 0 => x
  | n+1 => padicScalarStep (padicScalarOrbit x n)

theorem padicScalarOrbit_numerator {q : ℤ} (hq : q % 2 = 1)
    (a : ℤ) (n : ℕ) :
    padicScalarOrbit ((a : ℚ_[2]) / (q : ℚ_[2])) n =
      (scalarOrbit q a n : ℚ_[2]) / (q : ℚ_[2]) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [padicScalarOrbit, ih, padicScalarStep_numerator hq, scalarOrbit]

theorem padicScalarOrbit_numerator_even_iff {q : ℤ} (hq : q % 2 = 1)
    (a : ℤ) (n : ℕ) :
    ‖padicScalarOrbit ((a : ℚ_[2]) / (q : ℚ_[2])) n‖ < 1 ↔
      scalarOrbit q a n % 2 = 0 := by
  rw [padicScalarOrbit_numerator hq, odd_denominator_padic_even_iff hq]

/-- Transport of the discrete complementary-product theorem to the
actual 2-adic scalar map on rational unit-ball points. -/
theorem padicRational_complementary_both_periodic (x y : ℚ)
    (hx : ‖(x : ℚ_[2])‖ ≤ 1) (hy : ‖(y : ℚ_[2])‖ ≤ 1)
    (h : ∀ n : ℕ, (‖padicScalarOrbit (x : ℚ_[2]) n‖ < 1) ↔
      ¬ (‖padicScalarOrbit (y : ℚ_[2]) n‖ < 1)) :
    (∃ i j : ℕ, i < j ∧ padicScalarOrbit (x : ℚ_[2]) i =
      padicScalarOrbit (x : ℚ_[2]) j) ∧
    (∃ i j : ℕ, i < j ∧ padicScalarOrbit (y : ℚ_[2]) i =
      padicScalarOrbit (y : ℚ_[2]) j) := by
  obtain ⟨q,z,_,hq,he⟩ := exists_padic_common_odd_denominator x y hx hy
  have hx' := congrArg Prod.fst he
  have hy' := congrArg Prod.snd he
  change (z.1 : ℚ_[2]) / (q : ℚ_[2]) = (x : ℚ_[2]) at hx'
  change (z.2 : ℚ_[2]) / (q : ℚ_[2]) = (y : ℚ_[2]) at hy'
  rw [← hx', ← hy'] at h ⊢
  have hp : ∀ n : ℕ, scalarOrbit q z.1 n % 2 ≠ scalarOrbit q z.2 n % 2 := by
    intro n
    have hn := h n
    rw [padicScalarOrbit_numerator_even_iff hq,
      padicScalarOrbit_numerator_even_iff hq] at hn
    intro heq
    rw [heq] at hn
    by_cases hz : scalarOrbit q z.2 n % 2 = 0 <;> simp [hz] at hn
  obtain ⟨⟨i,j,hij,hrep⟩,⟨k,l,hkl,hrep'⟩⟩ :=
    complementary_both_periodic hq hq hp
  refine ⟨⟨i,j,hij,?_⟩,⟨k,l,hkl,?_⟩⟩
  · rw [padicScalarOrbit_numerator hq, padicScalarOrbit_numerator hq, hrep]
  · rw [padicScalarOrbit_numerator hq, padicScalarOrbit_numerator hq, hrep']

#print axioms padicScalarStep
#print axioms padicScalarStep_numerator
#print axioms padicScalarOrbit
#print axioms padicScalarOrbit_numerator
#print axioms padicScalarOrbit_numerator_even_iff
#print axioms padicRational_complementary_both_periodic

/-- Division by two preserves 2-adic integrality on the even ball,
without a rationality or denominator assumption. -/
theorem padic_even_div_two_unitBall (x : ℚ_[2]) (hx : ‖x‖ < 1) :
    ‖x / 2‖ ≤ 1 := by
  let u : ℤ_[2] := ⟨x, hx.le⟩
  have hu : ‖u‖ < 1 := hx
  obtain ⟨v,hv⟩ := (PadicInt.norm_lt_one_iff_dvd u).mp hu
  have he := congrArg (fun t : ℤ_[2] => (t : ℚ_[2])) hv
  have he' : x = (2 : ℚ_[2]) * (v : ℚ_[2]) := by
    calc
      x = ((2 : ℕ) : ℚ_[2]) * (v : ℚ_[2]) := by
        simpa only [u, PadicInt.coe_mul, PadicInt.coe_natCast] using he
      _ = (2 : ℚ_[2]) * (v : ℚ_[2]) := by norm_num
  have hdiv : x / 2 = (v : ℚ_[2]) := by
    apply (div_eq_iff (by norm_num : (2 : ℚ_[2]) ≠ 0)).2
    simpa [mul_comm] using he'
  rw [hdiv]
  exact v.property

/-- The homogeneous odd multiplier also preserves integrality after
division by two when the coordinate being multiplied is even. -/
theorem padic_even_three_div_two_unitBall (x : ℚ_[2]) (hx : ‖x‖ < 1) :
    ‖3*x / 2‖ ≤ 1 := by
  apply padic_even_div_two_unitBall
  have h3 : ‖(3 : ℚ_[2])‖ = 1 := by
    simpa using (odd_denominator_padic_norm (q := 3) (by decide))
  rw [norm_mul, h3, one_mul]
  exact hx

#print axioms padic_even_div_two_unitBall
#print axioms padic_even_three_div_two_unitBall

/-- An odd point of the full 2-adic unit ball has residue one modulo two. -/
theorem padic_odd_sub_one_even (x : ℚ_[2]) (hx : ‖x‖ ≤ 1)
    (ho : ¬ ‖x‖ < 1) : ‖x - 1‖ < 1 := by
  let u : ℤ_[2] := ⟨x, hx⟩
  have hu : ¬ ‖u‖ < 1 := ho
  have hn : u.zmodRepr ≠ 0 := by
    intro hz
    exact hu ((PadicInt.norm_lt_one_iff_dvd u).mpr
      (PadicInt.zmodRepr_eq_zero_iff_dvd.mp hz))
  have hr : u.zmodRepr < 2 := PadicInt.zmodRepr_lt_p u
  have h1 : u.zmodRepr = 1 := by omega
  have h := PadicInt.norm_sub_zmodRepr_lt_one u
  rw [h1] at h
  change ‖((u - ((1 : ℕ) : ℤ_[2])) : ℚ_[2])‖ < 1 at h
  simpa only [u, PadicInt.coe_sub, PadicInt.coe_natCast, Nat.cast_one] using h

/-- The odd-minus branch preserves the entire 2-adic unit ball. -/
theorem padic_odd_three_sub_one_div_two_unitBall (x : ℚ_[2])
    (hx : ‖x‖ ≤ 1) (ho : ¬ ‖x‖ < 1) : ‖(3*x-1)/2‖ ≤ 1 := by
  have h3 : ‖(3 : ℚ_[2])‖ = 1 := by
    simpa using (odd_denominator_padic_norm (q := 3) (by decide))
  have hb : ‖3*x‖ ≤ 1 := by rw [norm_mul, h3, one_mul]; exact hx
  have hn : ¬ ‖3*x‖ < 1 := by rw [norm_mul, h3, one_mul]; exact ho
  exact padic_even_div_two_unitBall _ (padic_odd_sub_one_even _ hb hn)

/-- The odd-plus branch follows by negating the odd-minus branch. -/
theorem padic_odd_three_add_one_div_two_unitBall (x : ℚ_[2])
    (hx : ‖x‖ ≤ 1) (ho : ¬ ‖x‖ < 1) : ‖(3*x+1)/2‖ ≤ 1 := by
  have h := padic_odd_three_sub_one_div_two_unitBall (-x)
    (by simpa only [norm_neg] using hx) (by simpa only [norm_neg] using ho)
  have he : (3*x+1)/2 = -((3*(-x)-1)/2) := by ring
  rw [he, norm_neg]
  exact h

#print axioms padic_odd_sub_one_even
#print axioms padic_odd_three_sub_one_div_two_unitBall
#print axioms padic_odd_three_add_one_div_two_unitBall

end PadicRepresentation

/-! Rational coordinate closing candidates (manuscript thm:triangle).
These are affine candidates, not a claim about all rational points under
a separately defined 2-adic dynamical map. -/

def coloredRationalCandidate (w : List CarryColor) : ℚ × ℚ :=
  (((colorCarry w).1 : ℚ) / (colorDenom w : ℚ),
   ((colorCarry w).2 : ℚ) / (colorDenom w : ℚ))

theorem coloredRationalCandidate_closes (w : List CarryColor) (hw : w ≠ []) :
    (colorDenom w : ℚ) * (coloredRationalCandidate w).1 = ((colorCarry w).1 : ℚ) ∧
    (colorDenom w : ℚ) * (coloredRationalCandidate w).2 = ((colorCarry w).2 : ℚ) := by
  have hd : (colorDenom w : ℚ) ≠ 0 := by
    exact_mod_cast colorDenom_ne_zero w hw
  constructor <;> simp only [coloredRationalCandidate, Prod.fst, Prod.snd] <;>
    field_simp [hd] <;> ring

/-- The rational solution of the two affine closing equations is unique
for every nonempty word, regardless of the sign of the denominator. -/
theorem coloredRationalCandidate_iff (w : List CarryColor) (hw : w ≠ [])
    (x : ℚ × ℚ) :
    x = coloredRationalCandidate w ↔
      (colorDenom w : ℚ) * x.1 = ((colorCarry w).1 : ℚ) ∧
      (colorDenom w : ℚ) * x.2 = ((colorCarry w).2 : ℚ) := by
  have hd : (colorDenom w : ℚ) ≠ 0 := by
    exact_mod_cast colorDenom_ne_zero w hw
  obtain ⟨ha,hb⟩ := coloredRationalCandidate_closes w hw
  constructor
  · rintro rfl
    exact ⟨ha,hb⟩
  · rintro ⟨hx,hy⟩
    exact Prod.ext (mul_left_cancel₀ hd (hx.trans ha.symm))
      (mul_left_cancel₀ hd (hy.trans hb.symm))

/-- In particular, distinct colorings of a fixed nonempty binary word
give distinct rational candidates. Equal length and scale suffice. -/
theorem coloredRationalCandidate_inj (w v : List CarryColor)
    (hw : w ≠ []) (hl : w.length = v.length) (hs : colorScale w = colorScale v)
    (hc : coloredRationalCandidate w = coloredRationalCandidate v) : w = v := by
  have hv : v ≠ [] := by
    intro he
    subst v
    cases w <;> simp_all
  have hd : colorDenom w = colorDenom v := by
    simp only [colorDenom,hl,hs]
  obtain ⟨ha,hb⟩ := coloredRationalCandidate_closes w hw
  obtain ⟨hva,hvb⟩ := coloredRationalCandidate_closes v hv
  rw [← hd, ← hc] at hva hvb
  have ea : (colorCarry w).1 = (colorCarry v).1 := by
    exact_mod_cast ha.symm.trans hva
  have eb : (colorCarry w).2 = (colorCarry v).2 := by
    exact_mod_cast hb.symm.trans hvb
  exact colorCarry_inj w v hl hs (Prod.ext ea eb)

#print axioms coloredRationalCandidate_closes
#print axioms coloredRationalCandidate_iff
#print axioms coloredRationalCandidate_inj


/-! Barycentric coordinates of the existing manuscript carry triangle.
The algebra below works for either sign of D and uses H > 0. -/

def colorBarycentric (c : CarryColor) (w : List CarryColor) : ℚ :=
  (colorMass c w : ℚ) / (colorWeightSum w : ℚ)

theorem colorBarycentric_nonneg (c : CarryColor) (w : List CarryColor)
    (hs : 0 < colorOddCount w) : 0 ≤ colorBarycentric c w := by
  have hH : (0 : ℚ) < (colorWeightSum w : ℚ) := by
    exact_mod_cast colorWeightSum_pos w hs
  have hm : (0 : ℚ) ≤ (colorMass c w : ℚ) := by
    exact_mod_cast colorMass_nonneg c w
  exact div_nonneg hm hH.le

theorem colorBarycentric_zero_iff (c : CarryColor) (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    colorBarycentric c w = 0 ↔ c ∉ w := by
  have hH : (0 : ℚ) < (colorWeightSum w : ℚ) := by
    exact_mod_cast colorWeightSum_pos w hs
  constructor
  · intro hz
    have hm : (colorMass c w : ℚ) = 0 := by
      have he := (div_eq_iff hH.ne').mp hz
      simpa using he
    have hi : colorMass c w = 0 := by exact_mod_cast hm
    exact (colorMass_zero_iff c w).mp hi
  · intro hn
    simp [colorBarycentric, (colorMass_zero_iff c w).mpr hn]

theorem colorBarycentric_total (w : List CarryColor) (hs : 0 < colorOddCount w) :
    colorBarycentric .one w + colorBarycentric .omega w +
      colorBarycentric .omegaSq w = 1 := by
  have hH : (0 : ℚ) < (colorWeightSum w : ℚ) := by
    exact_mod_cast colorWeightSum_pos w hs
  have ht : (colorMass .one w : ℚ) + (colorMass .omega w : ℚ) +
      (colorMass .omegaSq w : ℚ) = (colorWeightSum w : ℚ) := by
    exact_mod_cast colorMass_total w
  unfold colorBarycentric
  rw [← add_div, ← add_div, ht, div_self hH.ne']

/-- Exact affine combination of the vertices (H/D,0), (0,H/D),
and (-H/D,-H/D), in the rational coordinate plane. -/
theorem coloredRationalCandidate_barycentric (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (coloredRationalCandidate w).1 =
      (colorBarycentric .one w - colorBarycentric .omegaSq w) *
        ((colorWeightSum w : ℚ) / (colorDenom w : ℚ)) ∧
    (coloredRationalCandidate w).2 =
      (colorBarycentric .omega w - colorBarycentric .omegaSq w) *
        ((colorWeightSum w : ℚ) / (colorDenom w : ℚ)) := by
  have hw : w ≠ [] := by
    intro he
    subst w
    simp [colorOddCount] at hs
  have hH : (0 : ℚ) < (colorWeightSum w : ℚ) := by
    exact_mod_cast colorWeightSum_pos w hs
  have hD : (colorDenom w : ℚ) ≠ 0 := by
    exact_mod_cast colorDenom_ne_zero w hw
  have ha : ((colorCarry w).1 : ℚ) =
      (colorMass .one w : ℚ) - (colorMass .omegaSq w : ℚ) := by
    exact_mod_cast (colorCarry_partition w).1
  have hb : ((colorCarry w).2 : ℚ) =
      (colorMass .omega w : ℚ) - (colorMass .omegaSq w : ℚ) := by
    exact_mod_cast (colorCarry_partition w).2
  constructor
  · simp only [coloredRationalCandidate, Prod.fst, colorBarycentric, ha]
    field_simp [hH.ne', hD] <;> ring
  · simp only [coloredRationalCandidate, Prod.snd, colorBarycentric, hb]
    field_simp [hH.ne', hD] <;> ring

#print axioms colorBarycentric_nonneg
#print axioms colorBarycentric_zero_iff
#print axioms colorBarycentric_total
#print axioms coloredRationalCandidate_barycentric


/-! Affine independence and support of the rational barycentric representation.
These are coordinate statements, not yet a real-topological face theorem. -/

theorem colorBarycentric_pos_iff (c : CarryColor) (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    0 < colorBarycentric c w ↔ c ∈ w := by
  constructor
  · intro hp
    by_contra hn
    exact (ne_of_gt hp) ((colorBarycentric_zero_iff c w hs).mpr hn)
  · intro hm
    have hn := colorBarycentric_nonneg c w hs
    have hz : colorBarycentric c w ≠ 0 := by
      intro he
      exact ((colorBarycentric_zero_iff c w hs).mp he) hm
    exact lt_of_le_of_ne hn (Ne.symm hz)

/-- The three noncollinear vertices have unique normalized affine
coordinates, even without requiring the proposed coefficients nonnegative. -/
theorem coloredRationalCandidate_barycentric_unique (w : List CarryColor)
    (hs : 0 < colorOddCount w) (a b g : ℚ)
    (ht : a + b + g = 1)
    (hx : (coloredRationalCandidate w).1 =
      (a-g) * ((colorWeightSum w : ℚ) / (colorDenom w : ℚ)))
    (hy : (coloredRationalCandidate w).2 =
      (b-g) * ((colorWeightSum w : ℚ) / (colorDenom w : ℚ))) :
    a = colorBarycentric .one w ∧ b = colorBarycentric .omega w ∧
      g = colorBarycentric .omegaSq w := by
  have hw : w ≠ [] := by
    intro he
    subst w
    simp [colorOddCount] at hs
  have hH : (0 : ℚ) < (colorWeightSum w : ℚ) := by
    exact_mod_cast colorWeightSum_pos w hs
  have hD : (colorDenom w : ℚ) ≠ 0 := by
    exact_mod_cast colorDenom_ne_zero w hw
  have hr : (colorWeightSum w : ℚ) / (colorDenom w : ℚ) ≠ 0 :=
    div_ne_zero hH.ne' hD
  obtain ⟨ha,hb⟩ := coloredRationalCandidate_barycentric w hs
  have h₁ : a-g = colorBarycentric .one w - colorBarycentric .omegaSq w :=
    mul_right_cancel₀ hr (hx.symm.trans ha)
  have h₂ : b-g = colorBarycentric .omega w - colorBarycentric .omegaSq w :=
    mul_right_cancel₀ hr (hy.symm.trans hb)
  have htotal := colorBarycentric_total w hs
  refine ⟨?_,?_,?_⟩ <;> linarith only [h₁,h₂,ht,htotal]

#print axioms colorBarycentric_pos_iff
#print axioms coloredRationalCandidate_barycentric_unique


/-! Real affine coordinates for the manuscript triangle.  The scale r = H/D
may have either sign.  This establishes the coordinate criterion, not yet
the topological interior or relative-interior identification. -/

/-- The unique normalized real affine coefficients of the three vertices
(r,0), (0,r), (-r,-r), expressed in terms of the normalized point. -/
theorem carryTriangle_real_affine_iff (r x y a b g : ℝ) (hr : r ≠ 0) :
    (a + b + g = 1 ∧ x = (a-g)*r ∧ y = (b-g)*r) ↔
      a = (1 + 2*(x/r) - y/r)/3 ∧
      b = (1 + 2*(y/r) - x/r)/3 ∧
      g = (1 - x/r - y/r)/3 := by
  constructor
  · rintro ⟨ht, hx, hy⟩
    have hx' : x/r = a-g := (div_eq_iff hr).mpr hx
    have hy' : y/r = b-g := (div_eq_iff hr).mpr hy
    rw [hx', hy']
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨ha, hb, hg⟩
    have hx' : x/r = a-g := by linarith
    have hy' : y/r = b-g := by linarith
    exact ⟨by linarith, (div_eq_iff hr).mp hx', (div_eq_iff hr).mp hy'⟩

/-- Membership in the triangle expressed by nonnegative normalized
affine coefficients, equivalently the three normalized half-plane
inequalities. No positivity of the signed scale is assumed. -/
theorem carryTriangle_real_nonneg_iff (r x y : ℝ) (hr : r ≠ 0) :
    (∃ a b g : ℝ, a + b + g = 1 ∧ x = (a-g)*r ∧ y = (b-g)*r ∧
      0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ g) ↔
      0 ≤ 1 + 2*(x/r) - y/r ∧
      0 ≤ 1 + 2*(y/r) - x/r ∧
      0 ≤ 1 - x/r - y/r := by
  constructor
  · rintro ⟨a,b,g,ht,hx,hy,ha,hb,hg⟩
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff r x y a b g hr).mp
      ⟨ht,hx,hy⟩
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨ha,hb,hg⟩
    obtain ⟨ht,hx,hy⟩ := (carryTriangle_real_affine_iff r x y
      ((1+2*(x/r)-y/r)/3) ((1+2*(y/r)-x/r)/3)
      ((1-x/r-y/r)/3) hr).mpr ⟨rfl,rfl,rfl⟩
    exact ⟨_,_,_,ht,hx,hy,by linarith,by linarith,by linarith⟩

#print axioms carryTriangle_real_affine_iff
#print axioms carryTriangle_real_nonneg_iff


/-- Strict barycentric positivity, expressed by strict normalized
half-plane inequalities. This is a coordinate criterion, not yet
an identification with the topological interior of a convex hull. -/
theorem carryTriangle_real_pos_iff (r x y : ℝ) (hr : r ≠ 0) :
    (∃ a b g : ℝ, a + b + g = 1 ∧ x = (a-g)*r ∧ y = (b-g)*r ∧
      0 < a ∧ 0 < b ∧ 0 < g) ↔
      0 < 1 + 2*(x/r) - y/r ∧
      0 < 1 + 2*(y/r) - x/r ∧
      0 < 1 - x/r - y/r := by
  constructor
  · rintro ⟨a,b,g,ht,hx,hy,ha,hb,hg⟩
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff r x y a b g hr).mp
      ⟨ht,hx,hy⟩
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨ha,hb,hg⟩
    obtain ⟨ht,hx,hy⟩ := (carryTriangle_real_affine_iff r x y
      ((1+2*(x/r)-y/r)/3) ((1+2*(y/r)-x/r)/3)
      ((1-x/r-y/r)/3) hr).mpr ⟨rfl,rfl,rfl⟩
    exact ⟨_,_,_,ht,hx,hy,by linarith,by linarith,by linarith⟩

/-- Rational barycentric support is preserved by the real embedding. -/
theorem colorBarycentric_real_pos_iff (c : CarryColor) (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    0 < (colorBarycentric c w : ℝ) ↔ c ∈ w := by
  constructor
  · intro hp
    apply (colorBarycentric_pos_iff c w hs).mp
    exact_mod_cast hp
  · intro hm
    have hp := (colorBarycentric_pos_iff c w hs).mpr hm
    exact_mod_cast hp

#print axioms carryTriangle_real_pos_iff
#print axioms colorBarycentric_real_pos_iff

/-- Transport the manuscript's normalized rational affine representation
to the real coordinate plane, without changing the signed scale. -/
theorem coloredRationalCandidate_real_barycentric (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (colorBarycentric .one w : ℝ) + (colorBarycentric .omega w : ℝ) +
      (colorBarycentric .omegaSq w : ℝ) = 1 ∧
    ((coloredRationalCandidate w).1 : ℝ) =
      ((colorBarycentric .one w : ℝ) - (colorBarycentric .omegaSq w : ℝ)) *
        ((colorWeightSum w : ℝ) / (colorDenom w : ℝ)) ∧
    ((coloredRationalCandidate w).2 : ℝ) =
      ((colorBarycentric .omega w : ℝ) - (colorBarycentric .omegaSq w : ℝ)) *
        ((colorWeightSum w : ℝ) / (colorDenom w : ℝ)) := by
  obtain ⟨hx,hy⟩ := coloredRationalCandidate_barycentric w hs
  have ht := colorBarycentric_total w hs
  refine ⟨?_,?_,?_⟩
  · exact_mod_cast ht
  · exact_mod_cast hx
  · exact_mod_cast hy

/-- Nondegeneracy of the signed real scale for the nonempty odd support. -/
theorem colorTriangle_real_scale_ne_zero (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (colorWeightSum w : ℝ) / (colorDenom w : ℝ) ≠ 0 := by
  have hw : w ≠ [] := by
    intro he
    subst w
    simp [colorOddCount] at hs
  have hH : (0 : ℝ) < (colorWeightSum w : ℝ) := by
    exact_mod_cast colorWeightSum_pos w hs
  have hD : (colorDenom w : ℝ) ≠ 0 := by
    exact_mod_cast colorDenom_ne_zero w hw
  exact div_ne_zero hH.ne' hD

#print axioms coloredRationalCandidate_real_barycentric
#print axioms colorTriangle_real_scale_ne_zero


/-- Every normalized nonnegative affine combination belongs to the
actual real convex hull of the three manuscript vertices. -/
theorem carryTriangle_mem_convexHull (r x y a b g : ℝ)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g) :
    (x,y) ∈ convexHull ℝ ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)) := by
  classical
  let coeff : Fin 3 → ℝ := ![a,b,g]
  let verts : Fin 3 → ℝ × ℝ := ![(r,0),(0,r),(-r,-r)]
  apply mem_convexHull_of_exists_fintype coeff verts
  · intro i
    fin_cases i <;> simp [coeff, ha, hb, hg]
  · simpa [Fin.sum_univ_three, coeff] using ht
  · intro i
    fin_cases i <;> simp [verts]
  · rw [Fin.sum_univ_three]
    apply Prod.ext <;> simp [coeff, verts, smul_eq_mul] <;>
      nlinarith [hx, hy]

/-- The real embedding of each manuscript rational candidate belongs to
the actual convex hull, with the original positive odd-count premise. -/
theorem coloredRationalCandidate_mem_real_convexHull (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      convexHull ℝ
        ({((colorWeightSum w : ℝ) / (colorDenom w : ℝ), 0),
          (0, (colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
          (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
           -((colorWeightSum w : ℝ) / (colorDenom w : ℝ)))} : Set (ℝ × ℝ)) := by
  obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
  apply carryTriangle_mem_convexHull _ _ _
    (colorBarycentric .one w : ℝ) (colorBarycentric .omega w : ℝ)
    (colorBarycentric .omegaSq w : ℝ) ht hx hy
  · exact_mod_cast colorBarycentric_nonneg .one w hs
  · exact_mod_cast colorBarycentric_nonneg .omega w hs
  · exact_mod_cast colorBarycentric_nonneg .omegaSq w hs

#print axioms carryTriangle_mem_convexHull
#print axioms coloredRationalCandidate_mem_real_convexHull


/-- Conversely, the convex hull contains only normalized nonnegative
affine combinations of the manuscript vertices. The signed scale need
not be nonzero for this equivalence. -/
theorem carryTriangle_mem_convexHull_iff (r x y : ℝ) :
    (x,y) ∈ convexHull ℝ ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)) ↔
    ∃ a b g : ℝ, a+b+g = 1 ∧ x = (a-g)*r ∧ y = (b-g)*r ∧
      0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ g := by
  let T : Set (ℝ × ℝ) := {p | ∃ a b g : ℝ,
    a+b+g = 1 ∧ p.1 = (a-g)*r ∧ p.2 = (b-g)*r ∧
    0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ g}
  have hsub : ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)) ⊆ T := by
    intro p hp
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
    rcases hp with hp | hp | hp
    · subst p
      exact ⟨1,0,0,by norm_num,by simp,by simp,by norm_num,by norm_num,by norm_num⟩
    · subst p
      exact ⟨0,1,0,by norm_num,by simp,by simp,by norm_num,by norm_num,by norm_num⟩
    · subst p
      exact ⟨0,0,1,by norm_num,by simp,by simp,by norm_num,by norm_num,by norm_num⟩
  have hconv : Convex ℝ T := by
    intro p hp q hq u v hu hv huv
    obtain ⟨a,b,g,ht,hx,hy,ha,hb,hg⟩ := hp
    obtain ⟨d,e,f,ht',hx',hy',hd,he,hf⟩ := hq
    refine ⟨u*a+v*d,u*b+v*e,u*g+v*f,?_,?_,?_,?_,?_,?_⟩
    · calc
        u*a+v*d+(u*b+v*e)+(u*g+v*f) =
            u*(a+b+g)+v*(d+e+f) := by ring
        _ = 1 := by simpa [ht, ht'] using huv
    · change u*p.1+v*q.1 = (u*a+v*d-(u*g+v*f))*r
      rw [hx,hx']
      ring
    · change u*p.2+v*q.2 = (u*b+v*e-(u*g+v*f))*r
      rw [hy,hy']
      ring
    · exact add_nonneg (mul_nonneg hu ha) (mul_nonneg hv hd)
    · exact add_nonneg (mul_nonneg hu hb) (mul_nonneg hv he)
    · exact add_nonneg (mul_nonneg hu hg) (mul_nonneg hv hf)
  constructor
  · intro h
    exact convexHull_min hsub hconv h
  · rintro ⟨a,b,g,ht,hx,hy,ha,hb,hg⟩
    exact carryTriangle_mem_convexHull r x y a b g ht hx hy ha hb hg

/-- Exact closed half-plane characterization of the real carry triangle.
Division by the signed scale requires nondegeneracy. -/
theorem carryTriangle_mem_convexHull_halfplanes_iff (r x y : ℝ) (hr : r ≠ 0) :
    (x,y) ∈ convexHull ℝ ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)) ↔
    0 ≤ 1 + 2*(x/r) - y/r ∧
    0 ≤ 1 + 2*(y/r) - x/r ∧
    0 ≤ 1 - x/r - y/r :=
  (carryTriangle_mem_convexHull_iff r x y).trans
    (carryTriangle_real_nonneg_iff r x y hr)

#print axioms carryTriangle_mem_convexHull_iff
#print axioms carryTriangle_mem_convexHull_halfplanes_iff


/-- Strict normalized half-plane inequalities place a point in the actual
topological interior, for either sign of the nonzero scale. -/
theorem carryTriangle_mem_interior_of_strict (r x y : ℝ) (hr : r ≠ 0)
    (ha : 0 < 1 + 2*(x/r) - y/r) (hb : 0 < 1 + 2*(y/r) - x/r)
    (hg : 0 < 1 - x/r - y/r) :
    (x,y) ∈ interior (convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))) := by
  let U : Set (ℝ × ℝ) := {p | 0 < 1 + 2*(p.1/r) - p.2/r ∧
    0 < 1 + 2*(p.2/r) - p.1/r ∧ 0 < 1 - p.1/r - p.2/r}
  have c₁ : Continuous (fun p : ℝ × ℝ => 1 + 2*(p.1/r) - p.2/r) := by
    exact (continuous_const.add (continuous_const.mul
      (continuous_fst.div_const r))).sub (continuous_snd.div_const r)
  have c₂ : Continuous (fun p : ℝ × ℝ => 1 + 2*(p.2/r) - p.1/r) := by
    exact (continuous_const.add (continuous_const.mul
      (continuous_snd.div_const r))).sub (continuous_fst.div_const r)
  have c₃ : Continuous (fun p : ℝ × ℝ => 1 - p.1/r - p.2/r) := by
    exact (continuous_const.sub (continuous_fst.div_const r)).sub
      (continuous_snd.div_const r)
  have hU : IsOpen U :=
    (isOpen_lt continuous_const c₁).inter
      ((isOpen_lt continuous_const c₂).inter (isOpen_lt continuous_const c₃))
  have hsub : U ⊆ convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ)) := by
    rintro ⟨u,v⟩ hp
    obtain ⟨h₁,h₂,h₃⟩ := hp
    exact (carryTriangle_mem_convexHull_halfplanes_iff r u v hr).mpr
      ⟨h₁.le,h₂.le,h₃.le⟩
  exact interior_maximal hsub hU ⟨ha,hb,hg⟩

/-- An itinerary using each of the three nonzero colors lies in the
topological interior of its carry triangle. This is one direction of
the manuscript's interior classification. -/
theorem coloredRationalCandidate_mem_interior_of_colors (w : List CarryColor)
    (hs : 0 < colorOddCount w) (ha : CarryColor.one ∈ w)
    (hb : CarryColor.omega ∈ w) (hg : CarryColor.omegaSq ∈ w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      interior (convexHull ℝ
        ({((colorWeightSum w : ℝ) / (colorDenom w : ℝ), 0),
          (0, (colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
          (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
           -((colorWeightSum w : ℝ) / (colorDenom w : ℝ)))} : Set (ℝ × ℝ))) := by
  obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
  have hr := colorTriangle_real_scale_ne_zero w hs
  have hp := (carryTriangle_real_pos_iff _ _ _ hr).mp
    ⟨(colorBarycentric .one w : ℝ), (colorBarycentric .omega w : ℝ),
      (colorBarycentric .omegaSq w : ℝ), ht,hx,hy,
      (colorBarycentric_real_pos_iff .one w hs).mpr ha,
      (colorBarycentric_real_pos_iff .omega w hs).mpr hb,
      (colorBarycentric_real_pos_iff .omegaSq w hs).mpr hg⟩
  exact carryTriangle_mem_interior_of_strict _ _ _ hr hp.1 hp.2.1 hp.2.2

#print axioms carryTriangle_mem_interior_of_strict
#print axioms coloredRationalCandidate_mem_interior_of_colors


/-- The converse interior condition: an interior point has all three
normalized half-plane inequalities strict. Perturb both coordinates
along the signed scale to test the two opposite directions. -/
theorem carryTriangle_mem_interior_iff (r x y : ℝ) (hr : r ≠ 0) :
    (x,y) ∈ interior (convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))) ↔
      0 < 1 + 2*(x/r) - y/r ∧
      0 < 1 + 2*(y/r) - x/r ∧ 0 < 1 - x/r - y/r := by
  constructor
  · intro h
    let T : Set (ℝ × ℝ) := convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))
    have nearby (f : ℝ → ℝ × ℝ) (hf : Continuous f)
        (hzero : f 0 = (x,y)) : ∃ t : ℝ, 0 < t ∧ f t ∈ T := by
      have hu : IsOpen (f ⁻¹' interior T) := isOpen_interior.preimage hf
      have h0 : (0 : ℝ) ∈ f ⁻¹' interior T := by
        change f 0 ∈ interior T
        rw [hzero]
        exact h
      obtain ⟨ε,hε,hball⟩ := Metric.isOpen_iff.mp hu 0 h0
      have ht : 0 < ε/2 := by linarith
      have hm : ε/2 ∈ Metric.ball (0 : ℝ) ε := by
        rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos ht]
        linarith
      have hi : f (ε/2) ∈ interior T := hball hm
      exact ⟨ε/2,ht,interior_subset hi⟩
    obtain ⟨t,ht,hm⟩ := nearby (fun u => (x-r*u,y-r*u))
      ((continuous_const.sub (continuous_const.mul continuous_id)).prodMk
        (continuous_const.sub (continuous_const.mul continuous_id)))
      (by simp)
    obtain ⟨u,hu,hp⟩ := nearby (fun v => (x+r*v,y+r*v))
      ((continuous_const.add (continuous_const.mul continuous_id)).prodMk
        (continuous_const.add (continuous_const.mul continuous_id)))
      (by simp)
    have hn := (carryTriangle_mem_convexHull_halfplanes_iff
      r (x-r*t) (y-r*t) hr).mp hm
    have hp' := (carryTriangle_mem_convexHull_halfplanes_iff
      r (x+r*u) (y+r*u) hr).mp hp
    have hxt : (x-r*t)/r = x/r-t := by field_simp [hr] <;> ring
    have hyt : (y-r*t)/r = y/r-t := by field_simp [hr] <;> ring
    have hxu : (x+r*u)/r = x/r+u := by field_simp [hr] <;> ring
    have hyu : (y+r*u)/r = y/r+u := by field_simp [hr] <;> ring
    rw [hxt,hyt] at hn
    rw [hxu,hyu] at hp'
    exact ⟨by linarith [hn.1],by linarith [hn.2.1],by linarith [hp'.2.2]⟩
  · rintro ⟨ha,hb,hg⟩
    exact carryTriangle_mem_interior_of_strict r x y hr ha hb hg

/-- The actual real interior is equivalent to occurrence of all three
nonzero colors, with the manuscript's positive odd-count premise. -/
theorem coloredRationalCandidate_mem_interior_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      interior (convexHull ℝ
        ({((colorWeightSum w : ℝ) / (colorDenom w : ℝ), 0),
          (0, (colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
          (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
           -((colorWeightSum w : ℝ) / (colorDenom w : ℝ)))} : Set (ℝ × ℝ))) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w := by
  constructor
  · intro h
    have hr := colorTriangle_real_scale_ne_zero w hs
    obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff _ _ _
      (colorBarycentric .one w : ℝ) (colorBarycentric .omega w : ℝ)
      (colorBarycentric .omegaSq w : ℝ) hr).mp ⟨ht,hx,hy⟩
    obtain ⟨ha,hb,hg⟩ := (carryTriangle_mem_interior_iff _ _ _ hr).mp h
    exact ⟨(colorBarycentric_real_pos_iff .one w hs).mp (by rw [ea]; linarith),
      (colorBarycentric_real_pos_iff .omega w hs).mp (by rw [eb]; linarith),
      (colorBarycentric_real_pos_iff .omegaSq w hs).mp (by rw [eg]; linarith)⟩
  · rintro ⟨ha,hb,hg⟩
    exact coloredRationalCandidate_mem_interior_of_colors w hs ha hb hg

#print axioms carryTriangle_mem_interior_iff
#print axioms coloredRationalCandidate_mem_interior_iff


/-- The open segment between the indicated vertices is exactly the
corresponding two-positive, one-zero normalized barycentric support. -/
theorem carryTriangle_mem_openSegment_one_omega_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) ∈ openSegment ℝ ((r,0) : ℝ × ℝ) (0,r) ↔
      0 < a ∧ 0 < b ∧ g = 0 := by
  constructor
  · rintro ⟨u,v,hu,hv,huv,he⟩
    have ex : x = (u-0)*r := by
      have h := congrArg Prod.fst he
      change u*r + v*0 = x at h
      linarith only [h]
    have ey : y = (v-0)*r := by
      have h := congrArg Prod.snd he
      change u*0 + v*r = y at h
      linarith only [h]
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff r x y a b g hr).mp
      ⟨ht,hx,hy⟩
    obtain ⟨eu,ev,ez⟩ := (carryTriangle_real_affine_iff r x y u v 0 hr).mp
      ⟨by linarith,ex,ey⟩
    exact ⟨by linarith,by linarith,by linarith⟩
  · rintro ⟨hp,hq,hz⟩
    refine ⟨a,b,hp,hq,by linarith,?_⟩
    apply Prod.ext <;> simp [smul_eq_mul,hx,hy,hz] <;> ring

#print axioms carryTriangle_mem_openSegment_one_omega_iff

/-- The open segment between the indicated vertices is exactly the
corresponding two-positive, one-zero normalized barycentric support. -/
theorem carryTriangle_mem_openSegment_one_omegaSq_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) ∈ openSegment ℝ ((r,0) : ℝ × ℝ) (-r,-r) ↔
      0 < a ∧ 0 < g ∧ b = 0 := by
  constructor
  · rintro ⟨u,v,hu,hv,huv,he⟩
    have ex : x = (u-v)*r := by
      have h := congrArg Prod.fst he
      change u*r + v*(-r) = x at h
      linarith only [h]
    have ey : y = (0-v)*r := by
      have h := congrArg Prod.snd he
      change u*0 + v*(-r) = y at h
      linarith only [h]
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff r x y a b g hr).mp
      ⟨ht,hx,hy⟩
    obtain ⟨eu,ev,ez⟩ := (carryTriangle_real_affine_iff r x y u 0 v hr).mp
      ⟨by linarith,ex,ey⟩
    exact ⟨by linarith,by linarith,by linarith⟩
  · rintro ⟨hp,hq,hz⟩
    refine ⟨a,g,hp,hq,by linarith,?_⟩
    apply Prod.ext <;> simp [smul_eq_mul,hx,hy,hz] <;> ring

#print axioms carryTriangle_mem_openSegment_one_omegaSq_iff

/-- The open segment between the indicated vertices is exactly the
corresponding two-positive, one-zero normalized barycentric support. -/
theorem carryTriangle_mem_openSegment_omega_omegaSq_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) ∈ openSegment ℝ ((0,r) : ℝ × ℝ) (-r,-r) ↔
      0 < b ∧ 0 < g ∧ a = 0 := by
  constructor
  · rintro ⟨u,v,hu,hv,huv,he⟩
    have ex : x = (0-v)*r := by
      have h := congrArg Prod.fst he
      change u*0 + v*(-r) = x at h
      linarith only [h]
    have ey : y = (u-v)*r := by
      have h := congrArg Prod.snd he
      change u*r + v*(-r) = y at h
      linarith only [h]
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff r x y a b g hr).mp
      ⟨ht,hx,hy⟩
    obtain ⟨eu,ev,ez⟩ := (carryTriangle_real_affine_iff r x y 0 u v hr).mp
      ⟨by linarith,ex,ey⟩
    exact ⟨by linarith,by linarith,by linarith⟩
  · rintro ⟨hp,hq,hz⟩
    refine ⟨b,g,hp,hq,by linarith,?_⟩
    apply Prod.ext <;> simp [smul_eq_mul,hx,hy,hz] <;> ring

#print axioms carryTriangle_mem_openSegment_omega_omegaSq_iff


/-- Vanishing barycentric coefficients are preserved by the real embedding. -/
theorem colorBarycentric_real_zero_iff (c : CarryColor) (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (colorBarycentric c w : ℝ) = 0 ↔ c ∉ w := by
  constructor
  · intro h
    apply (colorBarycentric_zero_iff c w hs).mp
    exact_mod_cast h
  · intro h
    have hz := (colorBarycentric_zero_iff c w hs).mpr h
    exact_mod_cast hz

#print axioms colorBarycentric_real_zero_iff

/-- The indicated open edge contains exactly the colorings using its
two endpoint colors, with no occurrence of the third color. -/
theorem coloredRationalCandidate_mem_openSegment_one_omega_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      openSegment ℝ ((((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),0) : ℝ × ℝ)
        (0,((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∉ w := by
  obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
  have hr := colorTriangle_real_scale_ne_zero w hs
  rw [carryTriangle_mem_openSegment_one_omega_iff _ _ _
    (colorBarycentric .one w : ℝ) (colorBarycentric .omega w : ℝ)
    (colorBarycentric .omegaSq w : ℝ) hr ht hx hy,
    colorBarycentric_real_pos_iff .one w hs,
    colorBarycentric_real_pos_iff .omega w hs,
    colorBarycentric_real_zero_iff .omegaSq w hs]

#print axioms coloredRationalCandidate_mem_openSegment_one_omega_iff

/-- The indicated open edge contains exactly the colorings using its
two endpoint colors, with no occurrence of the third color. -/
theorem coloredRationalCandidate_mem_openSegment_one_omegaSq_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      openSegment ℝ ((((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),0) : ℝ × ℝ)
        (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),-((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) ↔
      CarryColor.one ∈ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.omega ∉ w := by
  obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
  have hr := colorTriangle_real_scale_ne_zero w hs
  rw [carryTriangle_mem_openSegment_one_omegaSq_iff _ _ _
    (colorBarycentric .one w : ℝ) (colorBarycentric .omega w : ℝ)
    (colorBarycentric .omegaSq w : ℝ) hr ht hx hy,
    colorBarycentric_real_pos_iff .one w hs,
    colorBarycentric_real_pos_iff .omegaSq w hs,
    colorBarycentric_real_zero_iff .omega w hs]

#print axioms coloredRationalCandidate_mem_openSegment_one_omegaSq_iff

/-- The indicated open edge contains exactly the colorings using its
two endpoint colors, with no occurrence of the third color. -/
theorem coloredRationalCandidate_mem_openSegment_omega_omegaSq_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      openSegment ℝ ((0,((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) : ℝ × ℝ)
        (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),-((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) ↔
      CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.one ∉ w := by
  obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
  have hr := colorTriangle_real_scale_ne_zero w hs
  rw [carryTriangle_mem_openSegment_omega_omegaSq_iff _ _ _
    (colorBarycentric .one w : ℝ) (colorBarycentric .omega w : ℝ)
    (colorBarycentric .omegaSq w : ℝ) hr ht hx hy,
    colorBarycentric_real_pos_iff .omega w hs,
    colorBarycentric_real_pos_iff .omegaSq w hs,
    colorBarycentric_real_zero_iff .one w hs]

#print axioms coloredRationalCandidate_mem_openSegment_omega_omegaSq_iff


/-- Exact vertex criterion for the nondegenerate real carry triangle. -/
theorem carryTriangle_eq_vertex_one_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) = ((r,0) : ℝ × ℝ) ↔ b = 0 ∧ g = 0 := by
  constructor
  · intro h
    have ex := congrArg Prod.fst h
    have ey := congrArg Prod.snd h
    change x = r at ex
    change y = 0 at ey
    have ux : x/r = 1 := (div_eq_iff hr).mpr (by rw [ex]; ring)
    have uy : y/r = 0 := (div_eq_iff hr).mpr (by rw [ey]; ring)
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff r x y a b g hr).mp
      ⟨ht,hx,hy⟩
    rw [ux,uy] at ea eb eg
    exact ⟨by linarith,by linarith⟩
  · rintro ⟨hb,hg⟩
    have ha : a = 1 := by linarith
    apply Prod.ext <;> simp [hx,hy,ha,hb,hg] <;> ring

#print axioms carryTriangle_eq_vertex_one_iff

/-- Exact vertex criterion for the nondegenerate real carry triangle. -/
theorem carryTriangle_eq_vertex_omega_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) = ((0,r) : ℝ × ℝ) ↔ a = 0 ∧ g = 0 := by
  constructor
  · intro h
    have ex := congrArg Prod.fst h
    have ey := congrArg Prod.snd h
    change x = 0 at ex
    change y = r at ey
    have ux : x/r = 0 := (div_eq_iff hr).mpr (by rw [ex]; ring)
    have uy : y/r = 1 := (div_eq_iff hr).mpr (by rw [ey]; ring)
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff r x y a b g hr).mp
      ⟨ht,hx,hy⟩
    rw [ux,uy] at ea eb eg
    exact ⟨by linarith,by linarith⟩
  · rintro ⟨ha,hg⟩
    have hb : b = 1 := by linarith
    apply Prod.ext <;> simp [hx,hy,ha,hb,hg] <;> ring

#print axioms carryTriangle_eq_vertex_omega_iff

/-- Exact vertex criterion for the nondegenerate real carry triangle. -/
theorem carryTriangle_eq_vertex_omegaSq_iff
    (r x y a b g : ℝ) (hr : r ≠ 0)
    (ht : a+b+g = 1) (hx : x = (a-g)*r) (hy : y = (b-g)*r) :
    (x,y) = ((-r,-r) : ℝ × ℝ) ↔ a = 0 ∧ b = 0 := by
  constructor
  · intro h
    have ex := congrArg Prod.fst h
    have ey := congrArg Prod.snd h
    change x = -r at ex
    change y = -r at ey
    have ux : x/r = -1 := (div_eq_iff hr).mpr (by rw [ex]; ring)
    have uy : y/r = -1 := (div_eq_iff hr).mpr (by rw [ey]; ring)
    obtain ⟨ea,eb,eg⟩ := (carryTriangle_real_affine_iff r x y a b g hr).mp
      ⟨ht,hx,hy⟩
    rw [ux,uy] at ea eb eg
    exact ⟨by linarith,by linarith⟩
  · rintro ⟨ha,hb⟩
    have hg : g = 1 := by linarith
    apply Prod.ext <;> simp [hx,hy,ha,hb,hg] <;> ring

#print axioms carryTriangle_eq_vertex_omegaSq_iff

/-- The indicated real vertex is attained exactly by the corresponding
monochromatic nonzero support. Even positions remain unrestricted. -/
theorem coloredRationalCandidate_eq_vertex_one_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) =
      ((((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),0) : ℝ × ℝ) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∉ w ∧ CarryColor.omegaSq ∉ w := by
  obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
  have hr := colorTriangle_real_scale_ne_zero w hs
  rw [carryTriangle_eq_vertex_one_iff _ _ _
    (colorBarycentric .one w : ℝ) (colorBarycentric .omega w : ℝ)
    (colorBarycentric .omegaSq w : ℝ) hr ht hx hy]
  constructor
  · rintro ⟨hv,hw⟩
    exact ⟨(colorBarycentric_real_pos_iff .one w hs).mp (by linarith),
      (colorBarycentric_real_zero_iff .omega w hs).mp hv,
      (colorBarycentric_real_zero_iff .omegaSq w hs).mp hw⟩
  · rintro ⟨_,hv,hw⟩
    exact ⟨(colorBarycentric_real_zero_iff .omega w hs).mpr hv,
      (colorBarycentric_real_zero_iff .omegaSq w hs).mpr hw⟩

#print axioms coloredRationalCandidate_eq_vertex_one_iff

/-- The indicated real vertex is attained exactly by the corresponding
monochromatic nonzero support. Even positions remain unrestricted. -/
theorem coloredRationalCandidate_eq_vertex_omega_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) =
      ((0,((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) : ℝ × ℝ) ↔
      CarryColor.omega ∈ w ∧ CarryColor.one ∉ w ∧ CarryColor.omegaSq ∉ w := by
  obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
  have hr := colorTriangle_real_scale_ne_zero w hs
  rw [carryTriangle_eq_vertex_omega_iff _ _ _
    (colorBarycentric .one w : ℝ) (colorBarycentric .omega w : ℝ)
    (colorBarycentric .omegaSq w : ℝ) hr ht hx hy]
  constructor
  · rintro ⟨hv,hw⟩
    exact ⟨(colorBarycentric_real_pos_iff .omega w hs).mp (by linarith),
      (colorBarycentric_real_zero_iff .one w hs).mp hv,
      (colorBarycentric_real_zero_iff .omegaSq w hs).mp hw⟩
  · rintro ⟨_,hv,hw⟩
    exact ⟨(colorBarycentric_real_zero_iff .one w hs).mpr hv,
      (colorBarycentric_real_zero_iff .omegaSq w hs).mpr hw⟩

#print axioms coloredRationalCandidate_eq_vertex_omega_iff

/-- The indicated real vertex is attained exactly by the corresponding
monochromatic nonzero support. Even positions remain unrestricted. -/
theorem coloredRationalCandidate_eq_vertex_omegaSq_iff
    (w : List CarryColor) (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) =
      ((-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),-((colorWeightSum w : ℝ) / (colorDenom w : ℝ))) : ℝ × ℝ) ↔
      CarryColor.omegaSq ∈ w ∧ CarryColor.one ∉ w ∧ CarryColor.omega ∉ w := by
  obtain ⟨ht,hx,hy⟩ := coloredRationalCandidate_real_barycentric w hs
  have hr := colorTriangle_real_scale_ne_zero w hs
  rw [carryTriangle_eq_vertex_omegaSq_iff _ _ _
    (colorBarycentric .one w : ℝ) (colorBarycentric .omega w : ℝ)
    (colorBarycentric .omegaSq w : ℝ) hr ht hx hy]
  constructor
  · rintro ⟨hv,hw⟩
    exact ⟨(colorBarycentric_real_pos_iff .omegaSq w hs).mp (by linarith),
      (colorBarycentric_real_zero_iff .one w hs).mp hv,
      (colorBarycentric_real_zero_iff .omega w hs).mp hw⟩
  · rintro ⟨_,hv,hw⟩
    exact ⟨(colorBarycentric_real_zero_iff .one w hs).mpr hv,
      (colorBarycentric_real_zero_iff .omega w hs).mpr hw⟩

#print axioms coloredRationalCandidate_eq_vertex_omegaSq_iff


/-- The nondegenerate carry triangle spans the ambient real coordinate plane.
This is the affine-span premise of the manuscript's interior classification. -/
theorem carryTriangle_affineSpan_eq_top (r : ℝ) (hr : r ≠ 0) :
    affineSpan ℝ (convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))) = ⊤ := by
  let T : Set (ℝ × ℝ) := convexHull ℝ
    ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))
  let S : AffineSubspace ℝ (ℝ × ℝ) := affineSpan ℝ T
  change S = ⊤
  have hv : (r,0) ∈ S :=
    subset_affineSpan ℝ T (subset_convexHull ℝ _ (by simp))
  have hw : (0,r) ∈ S :=
    subset_affineSpan ℝ T (subset_convexHull ℝ _ (by simp))
  have hz : (-r,-r) ∈ S :=
    subset_affineSpan ℝ T (subset_convexHull ℝ _ (by simp))
  apply le_antisymm le_top
  rintro ⟨x,y⟩ _
  let a : ℝ := (1 + 2*(x/r) - y/r)/3
  let b : ℝ := (1 + 2*(y/r) - x/r)/3
  have h1 := S.smul_vsub_vadd_mem a hv hz hz
  have h2 := S.smul_vsub_vadd_mem b hw hz h1
  change (b * (0 - -r) + (a * (r - -r) + -r),
    b * (r - -r) + (a * (0 - -r) + -r)) ∈ S at h2
  have he : (b * (0 - -r) + (a * (r - -r) + -r),
      b * (r - -r) + (a * (0 - -r) + -r)) = (x,y) := by
    apply Prod.ext <;> dsimp [a,b] <;> field_simp [hr] <;> ring
  rw [he] at h2
  exact h2

/-- For a nondegenerate carry triangle, intrinsic interior agrees with
ambient interior. At zero scale this assertion would be false. -/
theorem carryTriangle_intrinsicInterior_eq_interior (r : ℝ) (hr : r ≠ 0) :
    intrinsicInterior ℝ (convexHull ℝ
      ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))) =
    interior (convexHull ℝ ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))) := by
  let T : Set (ℝ × ℝ) := convexHull ℝ
    ({(r,0),(0,r),(-r,-r)} : Set (ℝ × ℝ))
  change intrinsicInterior ℝ T = interior T
  have hs : affineSpan ℝ T = ⊤ := carryTriangle_affineSpan_eq_top r hr
  have hopen : IsOpen (affineSpan ℝ T : Set (ℝ × ℝ)) := by
    simpa [hs] using (isOpen_univ : IsOpen (Set.univ : Set (ℝ × ℝ)))
  apply Set.Subset.antisymm
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_intrinsicInterior.mp hx
    exact hopen.isOpenMap_subtype_val.interior_preimage_subset_preimage_interior hy
  · exact interior_subset_intrinsicInterior

/-- The manuscript's full-support classification in the intrinsic-interior API. -/
theorem coloredRationalCandidate_mem_intrinsicInterior_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) ∈
      intrinsicInterior ℝ (convexHull ℝ
        ({((colorWeightSum w : ℝ) / (colorDenom w : ℝ), 0),
          (0, (colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
          (-((colorWeightSum w : ℝ) / (colorDenom w : ℝ)),
           -((colorWeightSum w : ℝ) / (colorDenom w : ℝ)))} : Set (ℝ × ℝ))) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w := by
  rw [carryTriangle_intrinsicInterior_eq_interior _ (colorTriangle_real_scale_ne_zero w hs)]
  exact coloredRationalCandidate_mem_interior_iff w hs

#print axioms carryTriangle_affineSpan_eq_top
#print axioms carryTriangle_intrinsicInterior_eq_interior
#print axioms coloredRationalCandidate_mem_intrinsicInterior_iff

end ColoredCarry
