import ColoredCarry.Entropy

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

end ColoredCarry
