import ColoredCarry.ReturnTime
import Mathlib.Data.Matrix.ColumnRowPartitioned

/-! Slice decompositions of a tensor which records the column index twice.
The proof uses only finite-dimensional linear algebra over a field. -/

namespace ColoredCarry.RecordedSlices
open Module Finset Matrix
variable {K I J : Type} [Field K] [Fintype I] [Fintype J]

/-- At the first site the tensor W(A) has matrix slices diag(A i).
The three summands separate a first-, second- and third-site vector
respectively, grouped into a, b, c slices. -/
structure Slices [DecidableEq J] (A : Matrix I J K) (a b c : ℕ) where
  first : Matrix (Fin a) I K
  lastTwo : Fin a → Matrix J J K
  second : Matrix J (Fin b) K
  outerTwo : I → Matrix (Fin b) J K
  third : Matrix (Fin c) J K
  firstTwo : I → Matrix J (Fin c) K
  repr : ∀ i, diagonal (A i) =
    (∑ e, first e i • lastTwo e) + second * outerTwo i + firstTwo i * third

/-- Choose a first-site contraction of maximal support on the diagonal,
subject to killing the first a slices. The support need not be all of J. -/
private theorem large_contraction (A : Matrix I J K) {a : ℕ} (U : Matrix (Fin a) I K)
    [DecidableEq J] :
    ∃ v : I → K, U *ᵥ v = 0 ∧ A.rank ≤ a + (diagonal (Aᵀ *ᵥ v)).rank := by
  classical
  let f := Aᵀ.mulVecLin
  let g := U.mulVecLin
  let supp (v : I → K) := univ.filter fun j => f v j ≠ 0
  let good := univ.filter fun s : Finset J => ∃ v : I → K, g v = 0 ∧ supp v = s
  have hs (v : I → K) (h : g v = 0) : supp v ∈ good :=
    mem_filter.mpr ⟨mem_univ _, v,h,rfl⟩
  obtain ⟨s,hgood,hmax⟩ := exists_max_image good Finset.card ⟨_, hs 0 (map_zero _)⟩
  obtain ⟨v,hv,rfl⟩ := (mem_filter.mp hgood).2
  let h : (I → K) →ₗ[K] (Fin a → K) × (↥(supp v) → K) :=
    g.prod (LinearMap.pi fun j => (LinearMap.proj j.val).comp f)
  have hker : h.ker ≤ f.ker := by
    intro x hx
    have he := LinearMap.mem_ker.mp hx
    have hxg : g x = 0 := congrArg Prod.fst he
    have hxf (j : J) (hj : j ∈ supp v) : f x j = 0 :=
      congrFun (congrArg Prod.snd he) ⟨j,hj⟩
    have hss : supp v ⊆ supp (v+x) := by
      intro j hj
      have hn := (mem_filter.mp hj).2
      apply mem_filter.mpr
      exact ⟨mem_univ _,by rw [map_add, Pi.add_apply,hxf j hj,add_zero]; exact hn⟩
    have heq := eq_of_subset_of_card_le hss (hmax _ (hs (v+x) (by rw [map_add,hv,hxg,add_zero])))
    apply LinearMap.mem_ker.mpr
    funext j
    change f x j = 0
    by_cases hm : j ∈ supp v
    · exact hxf j hm
    · have hm' : j ∉ supp (v+x) := heq ▸ hm
      simp only [supp,mem_filter,mem_univ,true_and,not_not] at hm hm'
      rwa [map_add, Pi.add_apply,hm,zero_add] at hm'
  have hr : finrank K f.range ≤ finrank K h.range := by
    have := Submodule.finrank_mono hker
    have := f.finrank_range_add_finrank_ker
    have := h.finrank_range_add_finrank_ker
    omega
  have hb := hr.trans h.range.finrank_le
  rw [Module.finrank_prod, Module.finrank_pi, Fintype.card_fin, Module.finrank_pi,
      Fintype.card_coe] at hb
  refine ⟨v,hv,?_⟩
  rw [← Matrix.rank_transpose A, Matrix.rank_diagonal, Fintype.card_subtype]
  exact hb

/-- No combination of fewer than rank A slices gives W(A). -/
theorem rank_le_slices [DecidableEq J] {A : Matrix I J K} {a b c : ℕ}
    (s : Slices A a b c) : A.rank ≤ a+b+c := by
  classical
  obtain ⟨v,hv,hbound⟩ := large_contraction A s.first
  have hdiag : diagonal (Aᵀ *ᵥ v) = ∑ i, v i • diagonal (A i) := by
    ext j k
    simp only [diagonal_apply, Matrix.sum_apply, Matrix.smul_apply,
      smul_eq_mul, Matrix.mulVec, dotProduct, transpose_apply]
    split <;> simp [mul_comm]
  have hzero : (∑ i, v i • ∑ e, s.first e i • s.lastTwo e) = 0 := by
    simp only [Finset.smul_sum, smul_smul]
    rw [sum_comm]
    refine sum_eq_zero fun e _ => ?_
    rw [← Finset.sum_smul]
    have he : (∑ i, s.first e i * v i) = 0 := congrFun hv e
    simp [mul_comm (v _),he]
  let M := Matrix.fromCols s.second (∑ i, v i • s.firstTwo i)
  let N := Matrix.fromRows (∑ i, v i • s.outerTwo i) s.third
  have hprod : diagonal (Aᵀ *ᵥ v) = M * N := by
    rw [hdiag]
    simp only [s.repr,smul_add,Finset.sum_add_distrib,hzero,zero_add,
      M,N,Matrix.fromCols_mul_fromRows,Matrix.mul_sum,Matrix.sum_mul,
      Matrix.mul_smul,Matrix.smul_mul]
  have hr : (M*N).rank ≤ b+c := by
    apply (Matrix.rank_mul_le_left _ _).trans
    exact M.rank_le_card_width.trans (by simp)
  rw [hprod] at hbound
  omega

/-- The lower bound is always attained, using slices on the first site. -/
theorem slices_of_rank [DecidableEq J] (A : Matrix I J K) :
    Nonempty (Slices A A.rank 0 0) := by
  classical
  rw [Matrix.rank_eq_finrank_span_cols]
  let U := Submodule.span K (Set.range A.col)
  let basis := Module.finBasis K U
  let col (j : J) : U := ⟨A.col j,Submodule.subset_span ⟨j,rfl⟩⟩
  refine ⟨⟨Matrix.of (fun e i => (basis e).val i),
    (fun e => diagonal (fun j => basis.repr (col j) e)),0,0,0,0,?_⟩⟩
  intro i
  simp only [Matrix.zero_mul, Matrix.mul_zero, add_zero]
  ext j k
  simp only [Matrix.diagonal_apply, Matrix.sum_apply, Matrix.smul_apply, Matrix.of_apply,
    smul_eq_mul]
  split
  · have h := congrArg U.subtype (basis.sum_repr (col j))
    rw [map_sum] at h
    have ht := congrFun h i
    simp only [map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at ht
    simpa [mul_comm,col] using ht.symm
  · simp

/-- A small slice decomposition of the actual tensor at any prime is
a finite certificate for a Collatz repeat. This covers arbitrary slices. -/
theorem small_slices_return {x : ℤ} {L R k a b c : ℕ}
    (hl : 0 < L) (hR : (k+2)*(k+2+1)/2 ≤ R)
    (hx : ∀ t ≤ R+(k+2), 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (s : Slices (CarryWindow.difference (CarryWindow.stream K x L) 2 R k) a b c)
    (hs : a+b+c ≤ k) : ScalarEventuallyPeriodic 1 x :=
  CarryWindow.difference_defect_returns (K := K) hl hR hx ((rank_le_slices s).trans hs)

/-- Even with an arbitrary positive lag, the entry time is at most k. -/
theorem small_slices_cycle {x : ℤ} {L R k lag a b c : ℕ}
    (hl : 0 < L) (hlag : 0 < lag) (hR : (k+lag)*(k+lag+1)/2 ≤ R)
    (hx : ∀ t ≤ R+(k+lag), 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (s : Slices (CarryWindow.difference (CarryWindow.stream K x L) lag R k) a b c)
    (hs : a+b+c ≤ k) :
    ∃ p : ℕ, 0 < p ∧ scalarOrbit 1 x (k+p) = scalarOrbit 1 x k :=
  CarryWindow.difference_defect_cycle (K := K) hl hlag hR hx ((rank_le_slices s).trans hs)

#print axioms small_slices_cycle
#print axioms rank_le_slices
#print axioms slices_of_rank
#print axioms small_slices_return

end ColoredCarry.RecordedSlices
