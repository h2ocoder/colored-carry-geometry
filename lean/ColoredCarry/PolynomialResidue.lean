import ColoredCarry.Entropy
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.RingTheory.Ideal.Quotient.Operations

namespace ColoredCarry

/-- Evaluate an integer polynomial at the basis vector of residue one. -/
noncomputable def edgePolynomialEval (m : ℕ) :
    Polynomial ℤ →+* AddMonoidAlgebra ℤ (ZMod m) :=
  Polynomial.eval₂RingHom (Int.castRingHom _)
    (AddMonoidAlgebra.single (1 : ZMod m) 1)

theorem edgePolynomialEval_X_pow (m n : ℕ) :
    edgePolynomialEval m (Polynomial.X ^ n) =
      AddMonoidAlgebra.single (n : ZMod m) 1 := by
  rw [map_pow]
  have hx : edgePolynomialEval m Polynomial.X =
      AddMonoidAlgebra.single (1 : ZMod m) 1 := by
    simp [edgePolynomialEval]
  rw [hx]
  simp [AddMonoidAlgebra.single_pow, nsmul_eq_mul]

theorem edgePolynomialEval_period (m : ℕ) :
    edgePolynomialEval m (Polynomial.X ^ m - 1) = 0 := by
  rw [map_sub, map_one, edgePolynomialEval_X_pow, ZMod.natCast_self,
    ← AddMonoidAlgebra.one_def, sub_self]

/-- Factorization through the period ideal; not yet an isomorphism. -/
noncomputable def edgePolynomialQuotientEval (m : ℕ) :
    (Polynomial ℤ ⧸ Ideal.span {((Polynomial.X : Polynomial ℤ) ^ m - (1 : Polynomial ℤ))}) →+*
      AddMonoidAlgebra ℤ (ZMod m) :=
  Ideal.Quotient.lift
    (Ideal.span {((Polynomial.X : Polynomial ℤ) ^ m - (1 : Polynomial ℤ))})
    (edgePolynomialEval m) (by
    have h : Ideal.span {((Polynomial.X : Polynomial ℤ) ^ m - (1 : Polynomial ℤ))} ≤
        RingHom.ker (edgePolynomialEval m) := by
      apply Ideal.span_le.mpr
      intro p hp
      have he : p = (Polynomial.X : Polynomial ℤ) ^ m - (1 : Polynomial ℤ) :=
        Set.mem_singleton_iff.mp hp
      subst p
      exact RingHom.mem_ker.mpr (edgePolynomialEval_period m)
    intro p hp
    exact RingHom.mem_ker.mp (h hp))

#print axioms edgePolynomialEval_X_pow
#print axioms edgePolynomialEval_period
#print axioms edgePolynomialQuotientEval

end ColoredCarry
