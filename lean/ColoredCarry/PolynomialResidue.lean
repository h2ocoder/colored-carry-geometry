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

/-- Each basis vector with an arbitrary integer coefficient has a polynomial
preimage, using the least nonnegative residue representative. -/
theorem edgePolynomialEval_surjective (m : ℕ) (hm : 0 < m) :
    Function.Surjective (edgePolynomialEval m) := by
  letI : NeZero m := ⟨Nat.ne_of_gt hm⟩
  intro y
  refine AddMonoidAlgebra.induction_linear
    (motive := fun y => ∃ p : Polynomial ℤ, edgePolynomialEval m p = y)
    y ?_ ?_ ?_
  · exact ⟨0, map_zero _⟩
  · intro a b ha hb
    obtain ⟨p, hp⟩ := ha
    obtain ⟨q, hq⟩ := hb
    exact ⟨p + q, by rw [map_add, hp, hq]⟩
  · intro a c
    refine ⟨c • ((Polynomial.X : Polynomial ℤ) ^ a.val), ?_⟩
    rw [map_zsmul, edgePolynomialEval_X_pow, AddMonoidAlgebra.smul_single,
      ZMod.natCast_zmod_val]
    simp

theorem edgePolynomialQuotientEval_surjective (m : ℕ) (hm : 0 < m) :
    Function.Surjective (edgePolynomialQuotientEval m) := by
  intro y
  obtain ⟨p, hp⟩ := edgePolynomialEval_surjective m hm y
  refine ⟨Ideal.Quotient.mk _ p, ?_⟩
  change edgePolynomialEval m p = y
  exact hp

#print axioms edgePolynomialEval_surjective
#print axioms edgePolynomialQuotientEval_surjective

end ColoredCarry
