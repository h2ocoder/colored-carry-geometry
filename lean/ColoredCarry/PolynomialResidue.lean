import ColoredCarry.Entropy
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Degree.Support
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

/-- Factorization through the period ideal. -/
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

/-- Monic division by the period polynomial gives a representative with
every exponent strictly below the positive modulus. -/
theorem edgePolynomialRemainder_support_lt (m : ℕ) (hm : 0 < m)
    (p : Polynomial ℤ) :
    ∀ n ∈ (Polynomial.modByMonic p ((Polynomial.X : Polynomial ℤ) ^ m - 1)).support,
      n < m := by
  have hd : ((Polynomial.X : Polynomial ℤ) ^ m - 1).natDegree = m := by
    simpa using (Polynomial.natDegree_X_pow_sub_C (R := ℤ) (n := m) (r := 1))
  have hn1 : (Polynomial.X : Polynomial ℤ) ^ m - 1 ≠ 1 := by
    intro he
    rw [he, Polynomial.natDegree_one] at hd
    omega
  have hr := Polynomial.natDegree_modByMonic_lt p
    (Polynomial.monic_X_pow_sub_one (R := ℤ) (Nat.ne_of_gt hm)) hn1
  rw [hd] at hr
  intro n hn
  exact lt_of_le_of_lt (Polynomial.le_natDegree_of_mem_supp n hn) hr

/-- Reduction by the period polynomial does not change residue evaluation. -/
theorem edgePolynomialEval_remainder (m : ℕ) (p : Polynomial ℤ) :
    edgePolynomialEval m (Polynomial.modByMonic p ((Polynomial.X : Polynomial ℤ) ^ m - 1)) =
      edgePolynomialEval m p := by
  have h := congrArg (edgePolynomialEval m)
    (Polynomial.modByMonic_add_div p ((Polynomial.X : Polynomial ℤ) ^ m - 1))
  rw [map_add, map_mul, edgePolynomialEval_period, zero_mul, add_zero] at h
  exact h

/-- The reduced constant coefficient is the zero-residue coefficient. -/
theorem edgePolynomialEval_reduced_constant (m : ℕ) (hm : 0 < m)
    (p : Polynomial ℤ) :
    (edgePolynomialEval m p).coeff 0 =
      (Polynomial.modByMonic p ((Polynomial.X : Polynomial ℤ) ^ m - 1)).coeff 0 := by
  rw [← edgePolynomialEval_remainder m p]
  simpa using edgePolynomialEval_coeff_of_support_lt m
    (Polynomial.modByMonic p ((Polynomial.X : Polynomial ℤ) ^ m - 1))
    (edgePolynomialRemainder_support_lt m hm p) 0 hm

#print axioms edgePolynomialRemainder_support_lt
#print axioms edgePolynomialEval_remainder
#print axioms edgePolynomialEval_reduced_constant


/-- A polynomial with zero residue evaluation has zero monic remainder,
so it belongs to the period ideal. -/
theorem edgePolynomialEval_ker_le_period (m : ℕ) (hm : 0 < m) :
    RingHom.ker (edgePolynomialEval m) ≤
      Ideal.span {((Polynomial.X : Polynomial ℤ) ^ m - (1 : Polynomial ℤ))} := by
  intro p hp
  let r := Polynomial.modByMonic p ((Polynomial.X : Polynomial ℤ) ^ m - 1)
  have hs : ∀ k ∈ r.support, k < m :=
    edgePolynomialRemainder_support_lt m hm p
  have he : edgePolynomialEval m r = 0 :=
    (edgePolynomialEval_remainder m p).trans (RingHom.mem_ker.mp hp)
  have hr : r = 0 := by
    apply Polynomial.ext
    intro k
    by_cases hk : k < m
    · simpa [he] using (edgePolynomialEval_coeff_of_support_lt m r hs k hk).symm
    · have hz : r.coeff k = 0 := by
        by_contra hn
        exact hk (hs k (Polynomial.mem_support_iff.mpr hn))
      simpa using hz
  exact Ideal.mem_span_singleton.mpr
    ((Polynomial.modByMonic_eq_zero_iff_dvd
      (Polynomial.monic_X_pow_sub_one (R := ℤ) (Nat.ne_of_gt hm))).mp hr)

/-- Evaluation on the polynomial quotient is injective at positive modulus. -/
theorem edgePolynomialQuotientEval_injective (m : ℕ) (hm : 0 < m) :
    Function.Injective (edgePolynomialQuotientEval m) := by
  unfold edgePolynomialQuotientEval
  exact RingHom.lift_injective_of_ker_le_ideal _ _
    (edgePolynomialEval_ker_le_period m hm)

/-- The polynomial quotient and the cyclic residue group ring are equivalent
as rings, via the previously constructed evaluation homomorphism. -/
noncomputable def edgePolynomialQuotientEquiv (m : ℕ) (hm : 0 < m) :
    (Polynomial ℤ ⧸ Ideal.span {((Polynomial.X : Polynomial ℤ) ^ m - (1 : Polynomial ℤ))}) ≃+*
      AddMonoidAlgebra ℤ (ZMod m) :=
  RingEquiv.ofBijective (edgePolynomialQuotientEval m)
    ⟨edgePolynomialQuotientEval_injective m hm,
      edgePolynomialQuotientEval_surjective m hm⟩

#print axioms edgePolynomialEval_ker_le_period
#print axioms edgePolynomialQuotientEval_injective
#print axioms edgePolynomialQuotientEquiv

/-- Ordinary subset-product polynomial. Integer weights are converted to
natural exponents; correspondence with the residue product requires nonnegativity. -/
noncomputable def edgePolynomialProduct : List ℤ → Polynomial ℤ
  | [] => 1
  | x :: a => edgePolynomialProduct a * (1 + Polynomial.X ^ x.toNat)

theorem edgePolynomialEval_product (m : ℕ) (a : List ℤ)
    (ha : ∀ x ∈ a, 0 ≤ x) :
    edgePolynomialEval m (edgePolynomialProduct a) = edgeResidueProduct m a := by
  induction a with
  | nil => simp [edgePolynomialProduct, edgeResidueProduct]
  | cons x a ih =>
    have hx : 0 ≤ x := ha x (by simp)
    have ht : ∀ y ∈ a, 0 ≤ y := by
      intro y hy
      exact ha y (List.mem_cons_of_mem x hy)
    have hc : (x.toNat : ZMod m) = (x : ZMod m) := by
      simpa only [Int.cast_natCast] using
        congrArg (fun z : ℤ => (z : ZMod m)) (Int.toNat_of_nonneg hx)
    simp only [edgePolynomialProduct, edgeResidueProduct, map_mul, map_add,
      map_one, edgePolynomialEval_X_pow, ih ht, hc]

theorem edgeMaskWeights_nonneg (b : List Bool) (j : ℕ) :
    ∀ x ∈ edgeMaskWeights j b, 0 ≤ x := by
  induction b generalizing j with
  | nil => simp [edgeMaskWeights]
  | cons p b ih =>
    cases p with
    | false => exact ih (j+1)
    | true =>
      intro x hx
      rw [edgeMaskWeights] at hx
      rcases List.mem_cons.mp hx with h | h
      · rw [h]
        positivity
      · exact ih (j+1) x h

/-- The reduced constant coefficient of the manuscript's subset-product
counts indexed zero-residue subsets, including the empty subset. -/
theorem edgePolynomialProduct_reduced_constant_ordinal (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (Polynomial.modByMonic
      (edgePolynomialProduct (edgeMaskWeights 0 (colorBinaryMask v)))
      ((Polynomial.X : Polynomial ℤ) ^ (colorDenom v).natAbs - 1)).coeff 0 =
      ((edgeOrdinalZeroResidueSubsets v).card : ℤ) := by
  rw [← edgePolynomialEval_reduced_constant _ (edgeResidueProduct_modulus_pos v hs)]
  rw [edgePolynomialEval_product _ _ (edgeMaskWeights_nonneg _ _)]
  exact edgeResidueProduct_zero_coeff_ordinal v

#print axioms edgePolynomialProduct
#print axioms edgePolynomialEval_product
#print axioms edgeMaskWeights_nonneg
#print axioms edgePolynomialProduct_reduced_constant_ordinal

end ColoredCarry
