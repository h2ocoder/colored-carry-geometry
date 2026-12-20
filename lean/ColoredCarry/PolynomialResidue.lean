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


/-- Evaluation of each monomial preserves its coefficient and reduces its exponent. -/
theorem edgePolynomialEval_monomial (m n : ℕ) (c : ℤ) :
    edgePolynomialEval m (Polynomial.monomial n c) =
      AddMonoidAlgebra.single (n : ZMod m) c := by
  have hC : edgePolynomialEval m (Polynomial.C c) =
      (c : AddMonoidAlgebra ℤ (ZMod m)) := by
    simp [edgePolynomialEval]
  rw [← Polynomial.C_mul_X_pow_eq_monomial, map_mul, hC,
    edgePolynomialEval_X_pow, AddMonoidAlgebra.intCast_def,
    AddMonoidAlgebra.single_mul_single]
  simp

/-- Finite expansion of polynomial evaluation in the residue basis. -/
theorem edgePolynomialEval_sum (m : ℕ) (p : Polynomial ℤ) :
    edgePolynomialEval m p =
      ∑ n ∈ p.support, AddMonoidAlgebra.single (n : ZMod m) (p.coeff n) := by
  calc
    edgePolynomialEval m p =
        edgePolynomialEval m (∑ n ∈ p.support, Polynomial.monomial n (p.coeff n)) := by
      congr 1
      exact (Polynomial.sum_monomial_eq p).symm
    _ = _ := by rw [map_sum]; simp only [edgePolynomialEval_monomial]

/-- For a polynomial supported below the modulus, distinct exponents remain
distinct residues, so every coefficient is recovered without aliasing. -/
theorem edgePolynomialEval_coeff_of_support_lt (m : ℕ) (p : Polynomial ℤ)
    (hp : ∀ n ∈ p.support, n < m) (k : ℕ) (hk : k < m) :
    (edgePolynomialEval m p).coeff (k : ZMod m) = p.coeff k := by
  classical
  rw [edgePolynomialEval_sum, AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
  simp only [AddMonoidAlgebra.coeff_single_apply]
  rw [Finset.sum_eq_single k]
  · simp
  · intro n hn hnk
    have hne : (n : ZMod m) ≠ (k : ZMod m) := by
      intro he
      apply hnk
      simpa [ZMod.val_natCast_of_lt (hp n hn), ZMod.val_natCast_of_lt hk] using
        congrArg ZMod.val he
    simp [hne]
  · intro hks
    have hz : p.coeff k = 0 := by
      by_contra hne
      exact hks (Polynomial.mem_support_iff.mpr hne)
    simp [hz]

#print axioms edgePolynomialEval_monomial
#print axioms edgePolynomialEval_sum
#print axioms edgePolynomialEval_coeff_of_support_lt

end ColoredCarry
