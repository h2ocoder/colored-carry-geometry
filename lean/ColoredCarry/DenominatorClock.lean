import ColoredCarry.IntegralComplement

/-!
# Denominator clock: local integer identities

For a rational point a/q with q odd, the inverse odd branch has
representation (2*a-q)/(3*q), and the inverse even branch has
representation 2*a/q. If 3 already divides q and a is a unit modulo
3, neither inverse step introduces a factor of 3 into the numerator.

These are the local arithmetic lemmas; reduction of general rational
fractions, the basin theorem and the global clock are paper proofs.
-/

namespace ColoredCarry

theorem inverse_odd_numerator (a q : ℤ) (hq : q%2=1) :
    scalarStep (3*q) (2*a-q) = 3*a := by
  have h : (2*a-q)%2=1 := by omega
  simp [scalarStep,h] <;> omega

theorem inverse_even_numerator (a q : ℤ) :
    scalarStep q (2*a)=a := by
  have h : (2*a)%2=0 := by omega
  simp [scalarStep,h] <;> omega

theorem inverse_odd_preserves_three_unit (a q : ℤ)
    (ha : a%3≠0) (hq : q%3=0) : (2*a-q)%3≠0 := by omega

theorem inverse_even_preserves_three_unit (a : ℤ)
    (ha : a%3≠0) : (2*a)%3≠0 := by omega

theorem forward_odd_clock (a q : ℤ) (ha : a%2=1) (hq : q%2=1) :
    scalarStep (3*q) a = 3*((a+q)/2) := by
  simp [scalarStep,ha] <;> omega

theorem forward_odd_preserves_three_unit (a q : ℤ)
    (ha : a%2=1) (hq : q%2=1) (ha3 : a%3≠0) (hq3 : q%3=0) :
    ((a+q)/2)%3≠0 := by omega

#print axioms inverse_odd_numerator
#print axioms inverse_odd_preserves_three_unit
#print axioms forward_odd_clock
#print axioms forward_odd_preserves_three_unit

end ColoredCarry
