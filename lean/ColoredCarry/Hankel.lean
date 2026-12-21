import ColoredCarry.ParityCoding
import ColoredCarry.Precision
import ColoredCarry.Quadratic
import Mathlib.LinearAlgebra.Matrix.Adjugate

/-! Finite recurrence certificates on the successive states of one orbit.
The quadratic stage only determines the branch equation. The determinant
condition below is separate because the rational continuation might leave ℤ. -/

namespace ColoredCarry.Hankel
open Finset Module Submodule

def Recurs (y : ℕ → ℚ) (r : ℕ) : Prop :=
  ∀ h, shift y h ∈ span ℚ (Set.range (columns y r))

theorem recurs_of_solution (E : LinearRecurrence ℚ) {y : ℕ → ℚ}
    (hy : E.IsSolution y) : Recurs y E.order := by
  intro h
  induction h using Nat.strong_induction_on with
  | h h ih =>
    by_cases hsmall : h < E.order
    · exact subset_span ⟨⟨h,hsmall⟩,rfl⟩
    have heq : shift y h =
        ∑ j : Fin E.order, E.coeffs j • shift y (h-E.order+j) := by
      funext i
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, shift]
      rw [show i+h = i+(h-E.order)+E.order by omega, hy]
      simp only [Nat.add_assoc]
    rw [heq]
    exact sum_mem fun j _ => smul_mem _ _ (ih _ (by omega))

def residual (q : ℤ) (y : ℕ → ℚ) (i : ℕ) : ℚ :=
  (2*y (i+1)-y i) * (2*y (i+1)-3*y i-q)

/-- Enough exact quadratic tests force one of the two branch equations forever. -/
theorem branch_forever {q : ℤ} {r : ℕ} {y : ℕ → ℚ} (hr : Recurs y r)
    (h : ∀ i < r*(r+3)/2, residual q y i = 0) :
    ∀ i, residual q y i = 0 := by
  refine zero_of_initial (lifted (columns y r)) ?_ (by rwa [index_card])
  intro i
  let V := span ℚ (Set.range (columns y r))
  let W := span ℚ (Set.range (lifted (columns y r)))
  have hVW : V ≤ W := by
    apply span_le.mpr
    rintro _ ⟨j,rfl⟩
    exact subset_span ⟨.inl j,rfl⟩
  let u := (2:ℚ) • shift y (i+1) - shift y i
  let v := (2:ℚ) • shift y (i+1) - (3:ℚ) • shift y i
  have hu : u ∈ V := V.sub_mem (V.smul_mem _ (hr _)) (hr _)
  have hv : v ∈ V := V.sub_mem (V.smul_mem _ (hr _)) (V.smul_mem _ (hr _))
  have e : shift (residual q y) i = u*v - (q:ℚ) • u := by
    funext t
    simp only [shift, residual, u, v, Pi.smul_apply, Pi.sub_apply, Pi.mul_apply,
      smul_eq_mul, Nat.add_assoc]
    ring
  rw [e]
  exact W.sub_mem (product_mem hu hv) (W.smul_mem _ (hVW hu))

/-- Integral leading block from a given sequence. -/
def block (x : ℕ → ℤ) (r : ℕ) : Matrix (Fin r) (Fin r) ℤ :=
  Matrix.of fun i j => x (i+j.val)

/-- Clearing the same determinant works at every offset whose first r
entries are integral. No division or choice of a different minor is needed. -/
theorem integral_shift {r : ℕ} {y : ℕ → ℚ} (hr : Recurs y r)
    (A : Matrix (Fin r) (Fin r) ℤ)
    (ha : ∀ i j, (A i j : ℚ) = y (i.val+j.val))
    (h : ℕ) (v : Fin r → ℤ) (hv : ∀ i, (v i : ℚ) = y (i.val+h)) :
    ∃ b : Fin r → ℤ, ∀ i, (A.det : ℚ) * y (i+h) = ∑ j, (b j : ℚ) * y (i+j.val) := by
  obtain ⟨c,hc⟩ := (mem_span_range_iff_exists_fun ℚ).mp (hr h)
  have he (i : ℕ) : y (i+h) = ∑ j, c j * y (i+j.val) := by
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, columns, shift]
      using congrFun hc.symm i
  have hvc (i : Fin r) : (v i : ℚ) = ∑ j, (A i j : ℚ)*c j := by
    rw [hv, he]
    simp only [ha, mul_comm]
  let b := A.adjugate.mulVec v
  have hb (j : Fin r) : (b j : ℚ) = (A.det : ℚ) * c j := by
    calc
      _ = ∑ l, (A.adjugate j l : ℚ) * (v l : ℚ) := by
        simp [b, Matrix.mulVec, dotProduct]
      _ = ∑ k, (∑ l, (A.adjugate j l : ℚ) * (A l k : ℚ)) * c k := by
        simp only [hvc, Finset.mul_sum, Finset.sum_mul, ← mul_assoc]
        rw [sum_comm]
      _ = ∑ k, ((A.adjugate * A) j k : ℚ) * c k := by simp [Matrix.mul_apply]
      _ = _ := by
        rw [Matrix.adjugate_mul]
        simp [Matrix.one_apply, mul_ite, ite_mul]
  refine ⟨b, fun i => ?_⟩
  rw [he, Finset.mul_sum]
  simp only [hb, mul_assoc]

def Integral (x : ℚ) : Prop := ∃ z : ℤ, x = z

private theorem either_branch {q : ℤ} {y : ℕ → ℚ}
    (hy : ∀ i, residual q y i = 0) (i : ℕ) :
    2*y (i+1) = y i ∨ 2*y (i+1) = 3*y i + q := by
  rcases mul_eq_zero.mp (hy i) with h | h
  · exact .inl (sub_eq_zero.mp h)
  · exact .inr (by linarith)

/-- At the first fractional step the denominator is two. Every subsequent
step doubles it, regardless of the choice of branch. -/
theorem fractional_tail {q : ℤ} {y : ℕ → ℚ} (hy : ∀ i, residual q y i = 0)
    {t : ℕ} (hint : Integral (y t)) (hfail : ¬Integral (y (t+1))) (j : ℕ) :
    ∃ u : ℤ, u % 2 = 1 ∧ (2:ℚ)^(j+1)*y (t+1+j) = u := by
  induction j with
  | zero =>
    obtain ⟨z,hz⟩ := hint
    have h2 : ∃ u : ℤ, 2*y (t+1) = u := by
      rcases either_branch hy t with h | h
      · exact ⟨z,h.trans hz⟩
      · exact ⟨3*z+q,by rw [h,hz]; push_cast; rfl⟩
    obtain ⟨u,hu⟩ := h2
    refine ⟨u, ?_, by simpa using hu⟩
    by_contra he
    have h : u = 2*(u/2) := by omega
    have heq : (u:ℚ) = 2*((u/2:ℤ):ℚ) := by exact_mod_cast h
    exact hfail ⟨u/2,by linarith⟩
  | succ j ih =>
    obtain ⟨u,ho,hu⟩ := ih
    rcases either_branch hy (t+1+j) with h | h
    · refine ⟨u,ho,?_⟩
      rw [Nat.add_succ (t+1) j, pow_succ _ (j+1), mul_assoc, h, hu]
    · refine ⟨3*u + 2^(j+1)*q, ?_, ?_⟩
      · rw [pow_succ, mul_right_comm ((2:ℤ)^j) 2 q]
        omega
      · rw [Nat.add_succ (t+1) j, pow_succ _ (j+1), mul_assoc, h]
        push_cast
        rw [← hu]
        ring

/-- Contradiction between an advance identity and a fractional tail. -/
theorem advance_integral {q δ : ℤ} {r h : ℕ} {y : ℕ → ℚ}
    (hbranch : ∀ i, residual q y i = 0) (h0 : Integral (y 0))
    (hsize : r ≤ h+1) (hd : ¬(2:ℤ)^(h+1-r) ∣ δ)
    (b : Fin r → ℤ)
    (hb : ∀ i, (δ : ℚ)*y (i+h) = ∑ j, (b j : ℚ)*y (i+j.val)) :
    ∀ i, Integral (y i) := by
  intro i
  induction i with
  | zero => exact h0
  | succ t ih =>
    by_contra hf
    choose u ho hu using fractional_tail hbranch ih hf
    have heq : δ*u h = ∑ j : Fin r, b j * (2:ℤ)^(h-j.val) * u j.val := by
      apply Int.cast_injective (α := ℚ)
      push_cast
      simp only [← hu]
      rw [mul_left_comm, hb, Finset.mul_sum]
      refine sum_congr rfl fun j _ => ?_
      rw [show h+1 = (h-j.val)+(j.val+1) by omega, pow_add]
      ring
    have hc : IsCoprime (2:ℤ) (u h) := by
      refine ⟨-(u h / 2),1,?_⟩
      have := ho h
      omega
    apply hd
    apply hc.pow_left.dvd_of_dvd_mul_right
    rw [heq]
    exact Finset.dvd_sum fun j _ => dvd_mul_of_dvd_left
      (dvd_mul_of_dvd_right (pow_dvd_pow _ (by omega)) _) _

private theorem branch_test (q x : ℤ) (hq : q % 2 = 1) :
    2 * scalarStep q x = x ∨ 2 * scalarStep q x = 3*x+q := by
  unfold scalarStep
  split <;> omega

private theorem initial_tests {q x : ℤ} {y : ℕ → ℚ} {L : ℕ} (hq : q % 2 = 1)
    (hx : ∀ i ≤ L, y i = (scalarOrbit q x i : ℚ)) :
    ∀ i < L, residual q y i = 0 := by
  intro i hi
  rw [residual, hx _ hi.le, hx _ hi, scalarOrbit]
  rcases branch_test q (scalarOrbit q x i) hq with h | h
  · apply mul_eq_zero.mpr
    left
    apply sub_eq_zero.mpr
    exact_mod_cast h
  · apply mul_eq_zero.mpr
    right
    apply sub_eq_zero.mpr
    rw [sub_eq_iff_eq_add, add_comm]
    exact_mod_cast h

theorem agrees_forever {q x : ℤ} {y : ℕ → ℚ} (hq : q % 2 = 1) (hx : y 0 = x)
    (hy : ∀ i, residual q y i = 0) (hint : ∀ i, Integral (y i)) :
    ∀ i, y i = (scalarOrbit q x i : ℚ) := by
  intro i
  induction i with
  | zero => exact hx
  | succ i ih =>
    obtain ⟨z,hz⟩ := hint (i+1)
    rw [hz, scalarOrbit]
    apply congrArg (fun u : ℤ => (u : ℚ))
    have he := either_branch hy i
    rw [ih,hz] at he
    have h : 2*z = scalarOrbit q x i ∨ 2*z = 3*scalarOrbit q x i+q := by
      exact_mod_cast he
    unfold scalarStep
    split <;> omega

/-- A single nonzero clearing factor for all future offsets suffices for a
repeat, because a collision modulo twice that factor propagates modulo two. -/
theorem cleared_returns {q x δ : ℤ} {r : ℕ} (hq : q % 2 = 1) (hd : δ ≠ 0)
    (hc : ∀ h : ℕ, ∃ b : Fin r → ℤ, ∀ i,
      δ * scalarOrbit q x (i+h) = ∑ j, b j * scalarOrbit q x (i+j.val)) :
    ScalarEventuallyPeriodic q x := by
  let m := (2*δ).natAbs
  have : NeZero m := ⟨by simp [m,hd]⟩
  let f : ℕ → Fin r → ZMod m := fun i j => (scalarOrbit q x (i+j.val) : ZMod m)
  obtain ⟨i,k,hne,hfk⟩ := Finite.exists_ne_map_eq_of_infinite f
  have heq : scalarOrbit q x i = scalarOrbit q x k := by
    apply scalar_parity_injective q hq
    intro h
    rw [scalarOrbit_add, scalarOrbit_add]
    obtain ⟨b,hb⟩ := hc h
    have hdvd : 2*δ ∣ δ * scalarOrbit q x (k+h) - δ * scalarOrbit q x (i+h) := by
      rw [hb k, hb i, ← Finset.sum_sub_distrib]
      apply Finset.dvd_sum
      intro j _
      rw [← mul_sub]
      apply dvd_mul_of_dvd_right
      have hcj := ((ZMod.intCast_eq_intCast_iff _ _ m).mp (congrFun hfk j)).dvd
      simpa only [m,Int.natCast_natAbs,abs_dvd] using hcj
    obtain ⟨a,ha⟩ := hdvd
    have hdiff : scalarOrbit q x (k+h) - scalarOrbit q x (i+h) = 2*a := by
      apply mul_left_cancel₀ hd
      rw [mul_sub, ha]
      ring
    omega
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨i,k,h,heq⟩
  · exact ⟨k,i,h,heq.symm⟩

/-- Finite determinant test from the window note, with L steps after the
chosen starting state. All matrix entries in the test belong to that prefix. -/
theorem finite_test {q x : ℤ} {r L : ℕ} {y : ℕ → ℚ}
    (hq : q % 2 = 1) (hr : 0 < r) (hy : Recurs y r)
    (hx : ∀ i ≤ L, y i = (scalarOrbit q x i : ℚ))
    (hl : r*(r+3)/2 ≤ L)
    (hd : ¬(2:ℤ)^(L+2-2*r) ∣ (block (scalarOrbit q x) r).det) :
    ScalarEventuallyPeriodic q x := by
  let A := block (scalarOrbit q x) r
  have hsize : 2*r ≤ L := by
    have : 4*r ≤ r*(r+3) := by nlinarith
    omega
  have ha : ∀ i j, (A i j : ℚ) = y (i.val+j.val) :=
    fun i j => (hx _ (by omega)).symm
  have hf := branch_forever hy fun i hi => initial_tests hq hx i (hi.trans_le hl)
  let h := L+1-r
  have h0 : y 0 = x := hx 0 (by omega)
  have he : h+1-r = L+2-2*r := by unfold h; omega
  obtain ⟨b,hb⟩ := integral_shift hy A ha h (fun i => scalarOrbit q x (i.val+h))
    (fun i => (hx _ (by unfold h; omega)).symm)
  have hint := advance_integral hf ⟨x,h0⟩ (by unfold h; omega)
    (by rw [he]; exact hd) b hb
  have hall := agrees_forever hq h0 hf hint
  have hdet : A.det ≠ 0 := by
    intro hzero
    apply hd
    change _ ∣ A.det
    rw [hzero]
    exact dvd_zero _
  apply cleared_returns (r := r) hq hdet
  intro t
  obtain ⟨c,hc⟩ := integral_shift hy A ha t (fun i => scalarOrbit q x (i.val+t))
    (fun i => (hall _).symm)
  refine ⟨c,fun i => ?_⟩
  specialize hc i
  simp only [hall] at hc
  exact_mod_cast hc

#print axioms branch_forever
#print axioms integral_shift
#print axioms fractional_tail
#print axioms advance_integral
#print axioms cleared_returns
#print axioms finite_test

end ColoredCarry.Hankel
