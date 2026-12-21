import ColoredCarry.Hankel
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-! From a rank defect of a finite matrix of actual states to a repeat.
The first dependence gives a recurrence. The leading square block at
that order must be nonsingular, so it can clear the advance identities. -/

namespace ColoredCarry.Hankel
open Finset Submodule

/-- R+1 rows and k+1 columns use the first R+k steps including both endpoints. -/
def window (x : ℕ → ℤ) (R k : ℕ) : Matrix (Fin (R+1)) (Fin (k+1)) ℚ :=
  Matrix.of fun i j => (x (i.val+j.val) : ℚ)

/-- A dependence on the leading square block would propagate to all
the rows used in choosing the first dependent column. -/
private theorem leading_ne_zero (E : LinearRecurrence ℚ) {y : ℕ → ℚ} {x : ℕ → ℤ}
    {R : ℕ} (hR : E.order ≤ R) (hy : E.IsSolution y)
    (hx : ∀ i ≤ R+E.order, y i = (x i : ℚ))
    (hli : LinearIndependent ℚ (fun j : Fin E.order =>
      fun i : Fin (R+1) => (x (i.val+j.val) : ℚ))) :
    (block x E.order).det ≠ 0 := by
  intro hd
  obtain ⟨v,hv,he⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hd
  let w := ∑ j : Fin E.order, (v j : ℚ) • shift y j.val
  have hw : w ∈ E.solSpace :=
    sum_mem fun j _ => E.solSpace.smul_mem _ (shift_solution E hy j)
  have hzero : w = 0 := by
    apply (E.eq_iff_eqOn_range_order w 0 hw (zero_mem E.solSpace)).mpr
    intro i hi
    have hi' : i < E.order := mem_range.mp hi
    have hentry := congrFun he (⟨i,hi'⟩ : Fin E.order)
    change (∑ j, x (i+j.val)*v j) = 0 at hentry
    have heq : (∑ j, (x (i+j.val) : ℚ)*(v j : ℚ)) = 0 := by exact_mod_cast hentry
    simp only [w, Finset.sum_apply, Pi.smul_apply, shift, smul_eq_mul, Pi.zero_apply]
    rw [← heq]
    exact sum_congr rfl fun j _ => by rw [hx _ (by omega), mul_comm]
  have hcomb : ∑ j : Fin E.order, (v j : ℚ) •
      (fun i : Fin (R+1) => (x (i.val+j.val) : ℚ)) = 0 := by
    funext i
    have hwi := congrFun hzero i.val
    simp only [w, Finset.sum_apply, Pi.smul_apply, shift, smul_eq_mul, Pi.zero_apply] at hwi ⊢
    rw [← hwi]
    exact sum_congr rfl fun j _ => by rw [hx _ (by omega)]
  apply hv
  funext j
  have hj := Fintype.linearIndependent_iff.mp hli (fun i => (v i : ℚ)) hcomb j
  exact_mod_cast hj

/-- All conditions are finite and use only the first R+k steps.
Only nonzero leading determinants enter the valuation test. -/
theorem rank_defect_returns {q x : ℤ} {k R : ℕ} (hq : q%2 = 1) (hx : 0 < x)
    (hR : k*(k+1)/2 ≤ R)
    (hd : ∀ r, 0 < r → r ≤ k → (block (scalarOrbit q x) r).det ≠ 0 →
      ¬(2:ℤ)^(R+2-r) ∣ (block (scalarOrbit q x) r).det)
    (hrank : (window (scalarOrbit q x) R k).rank ≤ k) :
    ScalarEventuallyPeriodic q x := by
  let u := scalarOrbit q x
  let v := fun j => fun i : Fin (R+1) => (u (i.val+j) : ℚ)
  have hdep : ¬LinearIndependent ℚ (fun j : Fin (k+1) => v j) := by
    intro hi
    change LinearIndependent ℚ (window u R k).col at hi
    rw [Matrix.rank_eq_finrank_span_cols, finrank_span_eq_card hi, Fintype.card_fin] at hrank
    omega
  obtain ⟨r,hrk,hli,hmem⟩ := first_dependence v hdep
  obtain ⟨c,hc⟩ := (mem_span_range_iff_exists_fun ℚ).mp hmem
  let E : LinearRecurrence ℚ := ⟨r,c⟩
  have hf : ∀ i ≤ R, (u (i+r) : ℚ) = ∑ j, c j * (u (i+j.val) : ℚ) := by
    intro i hi
    simpa only [v, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using
      congrFun hc.symm (⟨i,by omega⟩ : Fin (R+1))
  have hr : 0 < r := by
    by_contra! h
    have he := hf 0 (Nat.zero_le R)
    have : IsEmpty (Fin r) := ⟨fun j => (not_lt_of_ge h) (Nat.zero_le j.val |>.trans_lt j.isLt)⟩
    rw [sum_of_isEmpty, show 0+r = 0 by omega] at he
    have : (x : ℚ) = 0 := he
    exact (ne_of_gt hx) (by exact_mod_cast this)
  obtain ⟨y,hy,hmatch⟩ := fit_prefix E (fun i => (u i : ℚ)) hf
  have hs : r*(r+1) ≤ k*(k+1) := Nat.mul_le_mul hrk (by omega)
  have hl : r*(r+3)/2 ≤ R+r := by
    rw [show r*(r+3) = r*(r+1)+2*r by ring]
    omega
  have hle : r ≤ R := by
    have : 2*r ≤ r*(r+1) := by nlinarith
    omega
  have hn := leading_ne_zero E hle hy hmatch hli
  refine finite_test (r := r) (L := R+r) hq hr (recurs_of_solution E hy) hmatch hl ?_
  rw [show R+r+2-2*r = R+2-r by omega]
  exact hd r hr hrk hn

#print axioms rank_defect_returns

end ColoredCarry.Hankel
