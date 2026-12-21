import Mathlib.Algebra.LinearRecurrence
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Matrix.Rank

/-! A finite vanishing test for quadratic observations of several solutions
of a common linear recurrence. The dimension only depends on the order.
This works over finite fields too. -/

namespace ColoredCarry.Hankel
open Finset Module Submodule

variable {K : Type} [Field K]

/-- The column of the infinite Hankel matrix at offset h. -/
def shift (y : ℕ → K) (h : ℕ) : ℕ → K := fun i => y (i+h)

def columns (y : ℕ → K) (r : ℕ) (j : Fin r) : ℕ → K := shift y j

/-- A first nonzero output at position n gives n+1 independent translates. -/
private theorem initial_independent {v : ℕ → K} {n : ℕ}
    (hz : ∀ j < n, v j = 0) (hn : v n ≠ 0) :
    LinearIndependent K (columns v (n+1)) := by
  apply Fintype.linearIndependent_iff.mpr
  intro g hg k
  suffices aux : ∀ m : ℕ, ∀ j : Fin (n+1), n-j.val = m → g j = 0 from aux _ _ rfl
  intro m
  induction m using Nat.strong_induction_on with
  | h m ih =>
    intro j hj
    have e := congrFun hg m
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, columns, shift, Pi.zero_apply] at e
    rw [sum_eq_single j] at e
    · rw [show m+j.val=n by omega] at e
      exact (mul_eq_zero.mp e).resolve_right hn
    · intro i _ hi
      have hij : i.val ≠ j.val := fun h => hi (Fin.ext h)
      rcases lt_or_gt_of_ne hij with h | h
      · rw [hz (m+i.val) (by omega), mul_zero]
      · rw [ih (n-i.val) (by omega) i rfl, zero_mul]
    · simp

theorem zero_of_initial {v : ℕ → K} {ι : Type} [Fintype ι]
    (b : ι → ℕ → K) (hv : ∀ h, shift v h ∈ span K (Set.range b))
    (h0 : ∀ i < Fintype.card ι, v i = 0) : ∀ i, v i = 0 := by
  classical
  by_contra! h
  let n := Nat.find h
  have hn : v n ≠ 0 := Nat.find_spec h
  have hz : ∀ j < n, v j = 0 := by
    intro j hj
    exact of_not_not (Nat.find_min h hj)
  have hle : span K (Set.range (columns v (n+1))) ≤ span K (Set.range b) := by
    apply span_le.mpr
    rintro _ ⟨j,rfl⟩
    exact hv j
  have := Module.Finite.span_of_finite K (Set.finite_range b)
  have hdim := (Submodule.finrank_mono hle).trans (finrank_range_le_card b)
  rw [finrank_span_eq_card (initial_independent hz hn), Fintype.card_fin] at hdim
  exact hn (h0 _ hdim)

/-- Linear and symmetric quadratic monomials, with the lower triangle indexed once. -/
abbrev Index (r : ℕ) := Fin r ⊕ (Σ i : Fin r, Fin (i.val+1))

def lifted {r : ℕ} (b : Fin r → ℕ → K) : Index r → ℕ → K
  | .inl i => b i
  | .inr ⟨i,j⟩ => b i * b ⟨j.val,lt_of_le_of_lt (Nat.le_of_lt_succ j.isLt) i.isLt⟩

theorem index_card (r : ℕ) : Fintype.card (Index r) = r*(r+3)/2 := by
  rw [Fintype.card_sum, Fintype.card_sigma]
  simp only [Fintype.card_fin, sum_add_distrib, sum_const, card_univ, smul_eq_mul,
    mul_one]
  rw [Fin.sum_univ_eq_sum_range (fun i : ℕ => i)]
  have h := sum_range_id_mul_two r
  cases r with
  | zero => simp
  | succ r =>
    simp only [Nat.add_sub_cancel] at h
    rw [show (r+1)*(r+1+3) = 2*(r+1+((∑ i ∈ range (r+1), i)+(r+1))) by
      linarith only [h]]
    omega

theorem product_mem {r : ℕ} {a : Fin r → ℕ → K} {u v : ℕ → K}
    (hu : u ∈ span K (Set.range a))
    (hv : v ∈ span K (Set.range a)) :
    u*v ∈ span K (Set.range (lifted a)) := by
  obtain ⟨a,rfl⟩ := (mem_span_range_iff_exists_fun K).mp hu
  obtain ⟨b,rfl⟩ := (mem_span_range_iff_exists_fun K).mp hv
  rw [sum_mul]
  refine sum_mem fun i _ => ?_
  rw [mul_sum]
  refine sum_mem fun j _ => ?_
  rw [smul_mul_assoc, mul_smul_comm]
  apply smul_mem
  apply smul_mem
  apply subset_span
  rcases le_total j.val i.val with h | h
  · exact ⟨.inr ⟨i,⟨j,Nat.lt_succ_of_le h⟩⟩,rfl⟩
  · rw [mul_comm]
    exact ⟨.inr ⟨j,⟨i,Nat.lt_succ_of_le h⟩⟩,rfl⟩

theorem first_dependence {V : Type} [AddCommGroup V] [Module K V]
    {k : ℕ} (v : ℕ → V) (h : ¬LinearIndependent K (fun i : Fin (k+1) => v i)) :
    ∃ r ≤ k, LinearIndependent K (fun i : Fin r => v i) ∧
      v r ∈ span K (Set.range (fun i : Fin r => v i)) := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases hi : LinearIndependent K (fun i : Fin k => v i)
    · refine ⟨k,le_rfl,hi,?_⟩
      by_contra hn
      apply h
      rw [← Fin.snoc_init_self (fun i : Fin (k+1) => v i), linearIndependent_finSnoc]
      exact ⟨hi,hn⟩
    · cases k with
      | zero => exact (hi linearIndependent_empty_type).elim
      | succ k =>
        obtain ⟨j,hj,hj'⟩ := ih k (by omega) hi
        exact ⟨j,by omega,hj'⟩

theorem shift_solution (E : LinearRecurrence K) {y : ℕ → K}
    (hy : E.IsSolution y) (j : ℕ) : shift y j ∈ E.solSpace := by
  rw [← E.is_sol_iff_mem_solSpace]
  intro i
  simp only [shift]
  rw [Nat.add_right_comm i E.order j,hy]
  exact sum_congr rfl fun k _ => by rw [Nat.add_right_comm i j k.val]

/-- A dependence witnessed on R+1 rows yields a rational continuation
agreeing through step R+E.order. -/
theorem fit_prefix (E : LinearRecurrence K) (x : ℕ → K) {R : ℕ}
    (hf : ∀ i ≤ R, (x (i+E.order) : K) = ∑ j, E.coeffs j * (x (i+j.val) : K)) :
    ∃ y, E.IsSolution y ∧ ∀ i ≤ R+E.order, y i = (x i : K) := by
  let init : Fin E.order → K := fun j => x j
  let y := E.mkSol init
  have hy : E.IsSolution y := E.is_sol_mkSol init
  refine ⟨y,hy,?_⟩
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    by_cases hs : i < E.order
    · exact E.mkSol_eq_init init ⟨i,hs⟩
    rw [show i = i-E.order+E.order by omega, hy, hf _ (by omega)]
    exact sum_congr rfl fun j _ => by rw [ih _ (by omega) (by omega)]


/-- One block of time rows for each observable. -/
def recorded {ι : Type} (d : ι → ℕ → K) (R k : ℕ) :
    Matrix (ι × Fin (R+1)) (Fin (k+1)) K :=
  Matrix.of fun i j => d i.1 (i.2.val + j.val)

/-- A rank defect gives a common recurrence. Its order r may be smaller
than k. Only the first R+r steps need to be fitted. -/
theorem fit_recorded {ι : Type} (d : ι → ℕ → K) {R k : ℕ}
    (hR : k*(k+1)/2 ≤ R) (hrank : (recorded d R k).rank ≤ k) :
    ∃ E : LinearRecurrence K, E.order ≤ k ∧ E.order*(E.order+3)/2 ≤ R+E.order ∧
      ∃ y : ι → ℕ → K, (∀ a, E.IsSolution (y a)) ∧
        ∀ a t, t ≤ R+E.order → y a t = d a t := by
  let v := fun j => fun i : ι × Fin (R+1) => d i.1 (i.2.val + j)
  have hdep : ¬LinearIndependent K (fun j : Fin (k+1) => v j) := by
    intro hi
    change LinearIndependent K (recorded d R k).col at hi
    rw [Matrix.rank_eq_finrank_span_cols, finrank_span_eq_card hi, Fintype.card_fin] at hrank
    omega
  obtain ⟨r,hrk,_,hmem⟩ := first_dependence v hdep
  obtain ⟨c,hc⟩ := (mem_span_range_iff_exists_fun K).mp hmem
  let E : LinearRecurrence K := ⟨r,c⟩
  have hf (a : ι) : ∀ i ≤ R, d a (i+r) = ∑ j, c j * d a (i+j.val) := by
    intro i hi
    simpa only [v, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using
      congrFun hc.symm (a,⟨i,by omega⟩)
  choose y hy hm using fun a => fit_prefix E (d a) (hf a)
  refine ⟨E,hrk,?_,y,hy,hm⟩
  change r*(r+3)/2 ≤ R+r
  have hs : r*(r+1) ≤ k*(k+1) := Nat.mul_le_mul hrk (by omega)
  rw [show r*(r+3) = r*(r+1)+2*r by ring]
  omega

noncomputable def solutions (E : LinearRecurrence K) (j : Fin E.order) : ℕ → K :=
  (E.basis j).val

theorem solution_mem {E : LinearRecurrence K} {v : ℕ → K} (hv : E.IsSolution v) :
    v ∈ span K (Set.range (solutions E)) := by
  let s : E.solSpace := ⟨v,hv⟩
  refine (mem_span_range_iff_exists_fun K).mpr ⟨fun i => E.basis.repr s i, ?_⟩
  have h := congrArg E.solSpace.subtype (E.basis.sum_repr s)
  rw [map_sum] at h
  simp only [map_smul] at h
  exact h

/-- Each translate is a combination of solutions and their pairwise products. -/
def Quadratic (E : LinearRecurrence K) (v : ℕ → K) : Prop :=
  ∀ j, shift v j ∈ span K (Set.range (lifted (solutions E)))

namespace Quadratic

variable {E : LinearRecurrence K} {u v : ℕ → K}

theorem linear (hv : E.IsSolution v) : Quadratic E v := by
  intro i
  have hsub : span K (Set.range (solutions E)) ≤
      span K (Set.range (lifted (solutions E))) := by
    apply span_le.mpr
    rintro _ ⟨j,rfl⟩
    exact subset_span ⟨.inl j,rfl⟩
  exact hsub (solution_mem (E := E) (v := shift v i) (shift_solution E hv i))

theorem mul (hu : E.IsSolution u) (hv : E.IsSolution v) : Quadratic E (u * v) :=
  fun i => product_mem (solution_mem (E := E) (v := shift u i) (shift_solution E hu i))
    (solution_mem (E := E) (v := shift v i) (shift_solution E hv i))

theorem add (hu : Quadratic E u) (hv : Quadratic E v) : Quadratic E (u + v) :=
  fun i => Submodule.add_mem _ (hu i) (hv i)

theorem sub (hu : Quadratic E u) (hv : Quadratic E v) : Quadratic E (u - v) :=
  fun i => Submodule.sub_mem _ (hu i) (hv i)

theorem smul (a : K) (hv : Quadratic E v) : Quadratic E (a • v) :=
  fun i => Submodule.smul_mem _ a (hv i)

theorem vanishes (hv : Quadratic E v) {L : ℕ} (hlen : E.order*(E.order+3)/2 ≤ L)
    (h : ∀ t < L, v t = 0) (i : ℕ) : v i = 0 :=
  zero_of_initial (lifted (solutions E)) hv
    (fun t ht => h t (ht.trans_le (by rwa [index_card]))) i

theorem propagate (hu : Quadratic E u) (hv : Quadratic E v) {L : ℕ}
    (hlen : E.order*(E.order+3)/2 ≤ L)
    (h : ∀ t < L, u t = v t) (i : ℕ) : u i = v i :=
  sub_eq_zero.mp ((hu.sub hv).vanishes hlen (fun t ht => sub_eq_zero.mpr (h t ht)) i)

theorem binary (hv : E.IsSolution v) {L : ℕ} (hlen : E.order*(E.order+3)/2 ≤ L)
    (h : ∀ t < L, v t = 0 ∨ v t = 1) (i : ℕ) : v i = 0 ∨ v i = 1 := by
  have he := (mul hv hv).propagate (linear hv) hlen (fun t ht => by
    rcases h t ht with hz | hz <;> simp [hz]) i
  exact mul_eq_zero.mp (show v i * (v i - 1) = 0 by
    rw [mul_sub, mul_one, sub_eq_zero]
    exact he) |>.imp_right sub_eq_zero.mp

end Quadratic

#print axioms fit_recorded
#print axioms Quadratic.propagate
#print axioms Quadratic.binary

end ColoredCarry.Hankel
