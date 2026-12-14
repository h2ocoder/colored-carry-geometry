import ColoredCarry.PairedWindows

/-! Finite ingredients of three-window separation. The Subspace Theorem,
the asymptotic choice of parameters and entropy bounds are external. -/

namespace ColoredCarry.ThreeWindows

open PairedWindows Finset
local notation "O" => scalarOrbit 1

/-- A difference at one common odd count has a small additive error
exactly when the two carries are close. -/
theorem carry_difference (J : ℕ) (x y : ℤ)
    (h : visits 1 x J = visits 1 y J) :
    2^J*(O y J-O x J) - 3^visits 1 x J*(y-x) = carry y J-carry x J := by
  unfold carry
  rw [← h]
  ring

/-- Real forms evaluated on the three integer coordinates used in the
Subspace Theorem. The right sides use only two single-block errors. -/
theorem three_forms (J n m : ℕ) (d e f : ℤ) :
    (2^J*3^m*e - 3^(n+m)*d = 3^m*(2^J*e-3^n*d)) ∧
    (2^(J+J)*f - 2^J*3^m*e = 2^J*(2^J*f-3^m*e)) := by
  rw [pow_add,pow_add]
  constructor <;> ring

/-- The last nonzero coefficient of an exceptional relation would have
to be large if that row shares a long dyadic prefix. -/
theorem last_coefficient (k n b : ℕ) (c d : ℤ) (hc : c ≠ 0) (hd : d ≠ 0)
    (h2 : (2:ℤ)^b ∣ d) (h3 : (3:ℤ)^n ∣ 2^k*(c*d)) :
    2^b * 3^n ≤ c.natAbs * d.natAbs := by
  have h := Int.natAbs_dvd_natAbs.mpr h3
  simp only [Int.natAbs_mul, Int.natAbs_pow] at h
  have h' := Int.natAbs_dvd_natAbs.mpr h2
  rw [Int.natAbs_pow] at h'
  have cp : Nat.Coprime 3 2 := by decide
  have hv : 3^n ∣ c.natAbs*d.natAbs := (cp.pow n k).dvd_of_dvd_mul_left h
  apply Nat.le_of_dvd
  · exact Nat.mul_pos (Int.natAbs_pos.mpr hc) (Int.natAbs_pos.mpr hd)
  · exact (cp.symm.pow b n).mul_dvd_of_dvd_of_dvd (dvd_mul_of_dvd_right h' _) hv

/-- No exceptional plane with coefficients satisfying the two explicit
size bounds contains this vector. No bound on the first coefficient
is required. -/
theorem exclude_plane (J n m b r : ℕ) (d e f A B C : ℤ)
    (hd : d ≠ 0) (he : e ≠ 0) (hf : f ≠ 0)
    (hb : (2:ℤ)^b ∣ e) (hr : (2:ℤ)^r ∣ f)
    (hs : B.natAbs * e.natAbs < 2^b * 3^n)
    (ht : C.natAbs * f.natAbs < 2^r * 3^m)
    (h : A*(3^(n+m)*d) + B*(2^J*3^m*e) + C*(2^(J+J)*f) = 0) :
    A = 0 ∧ B = 0 ∧ C = 0 := by
  rw [pow_add] at h
  have hC : C = 0 := by
    by_contra hne
    apply (Nat.not_le.mpr ht) (last_coefficient (J+J) m r C f hne hf hr ?_)
    refine ⟨-(A*3^n*d + B*2^J*e), ?_⟩
    apply sub_eq_zero.mp
    calc
      _ = A*(3^n*3^m*d) + B*(2^J*3^m*e) + C*(2^(J+J)*f) := by ring
      _ = 0 := h
  rw [hC, zero_mul, add_zero] at h
  have h0 : A*3^n*d + 2^J*(B*e) = 0 := by
    apply (mul_eq_zero.mp (show (3:ℤ)^m * (A*3^n*d + 2^J*(B*e)) = 0 by
      calc
        _ = A*(3^n*3^m*d) + B*(2^J*3^m*e) := by ring
        _ = 0 := h)).resolve_left
    positivity
  have hB : B = 0 := by
    by_contra hne
    apply (Nat.not_le.mpr hs) (last_coefficient J n b B e hne he hb ?_)
    refine ⟨-(A*d), ?_⟩
    apply sub_eq_zero.mp
    calc
      _ = A*3^n*d + 2^J*(B*e) := by ring
      _ = 0 := h0
  rw [hB, zero_mul, mul_zero, add_zero] at h0
  exact ⟨(mul_eq_zero.mp ((mul_eq_zero.mp h0).resolve_right hd)).resolve_right
    (by positivity),hB,hC⟩

/-- An injection into three separately translated parity trees pays
the product of their masses. No independence assumption is needed. -/
theorem three_mass {ι R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (labels : Finset ι) (code : ι → ℕ × ℕ × ℕ) (b : ℕ)
    (hi : Set.InjOn code ↑labels)
    (hm : ∀ j ∈ labels, code j ∈ range (2^b) ×ˢ (range (2^b) ×ˢ range (2^b)))
    (u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v) (x y z : ℤ) :
    (∑ j ∈ labels,
      weight u v (code j).1 (x+(code j).1) b *
      (weight u v (code j).2.1 (y+(code j).2.1) b *
       weight u v (code j).2.2 (z+(code j).2.2) b)) ≤ (2*(u+v))^(b+b+b) := by
  let W (t : ℤ) (i : ℕ) := weight u v (i:ℤ) (t+i) b
  let F (p : ℕ × ℕ × ℕ) := W x p.1 * (W y p.2.1 * W z p.2.2)
  let s := range (2^b)
  have total (t : ℤ) : ∑ i ∈ s, W t i = (2*(u+v))^b := by
    simpa [s,W] using translate_mass u v 0 t b
  calc
    _ = ∑ p ∈ labels.image code, F p := (sum_image hi).symm
    _ ≤ ∑ p ∈ s ×ˢ (s ×ˢ s), F p := by
      apply sum_le_sum_of_subset_of_nonneg
      · intro p hp
        obtain ⟨j,hj,rfl⟩ := mem_image.mp hp
        exact hm j hj
      · intro p _ _
        exact mul_nonneg (weight_nonneg _ _ hu hv _ _ _)
          (mul_nonneg (weight_nonneg _ _ hu hv _ _ _) (weight_nonneg _ _ hu hv _ _ _))
    _ = _ := by
      simp only [sum_product, F, ← mul_sum, ← sum_mul, total, pow_add]
      ring

#print axioms three_forms
#print axioms exclude_plane
#print axioms three_mass

end ColoredCarry.ThreeWindows
