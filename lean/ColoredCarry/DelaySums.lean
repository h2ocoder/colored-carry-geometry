import ColoredCarry.RecordedSlices

/-! Slice lower bound for a triangle of sums of delays. Only entries
with j+l < R are fixed. The rest of the completion is arbitrary. -/

namespace ColoredCarry.DelaySums
open Module Finset Matrix
variable {K I : Type} [Field K] {R a b c : ℕ}

/-- The last site l is fixed in each matrix. The three summands
separate the l, i and j coordinates respectively. -/
structure Slices (K I : Type) [Field K] (R a b c : ℕ) where
  entry : Fin R → Matrix I (Fin R) K
  first : Matrix (Fin a) (Fin R) K
  lastTwo : Fin a → Matrix I (Fin R) K
  second : Matrix I (Fin b) K
  outerTwo : Fin R → Matrix (Fin b) (Fin R) K
  third : Matrix (Fin c) (Fin R) K
  firstTwo : Fin R → Matrix I (Fin c) K
  repr : ∀ l, entry l =
    (∑ e, first e l • lastTwo e) + second * outerTwo l + firstTwo l * third

structure Completion (A : Matrix I (Fin R) K) (a b c : ℕ) extends Slices K I R a b c where
  agrees : ∀ l i j (h : j.val+l.val < R), entry l i j = A i ⟨j.val+l.val, h⟩

/-- Matrix of multiplication by a polynomial supported on 0 through a.
The output has room for every coefficient of the product. -/
def convolution (R : ℕ) (u : Fin (a+1) → K) : Matrix (Fin R) (Fin (R-a)) K :=
  Matrix.of fun i j => ∑ l, if i.val = j.val + l.val then u l else 0

private theorem top {n : ℕ} {v : Fin n → K} (hv : v ≠ 0) :
    ∃ j, v j ≠ 0 ∧ ∀ k, v k ≠ 0 → k.val ≤ j.val := by
  classical
  have h : (univ.filter (fun k => v k ≠ 0)).Nonempty := by
    obtain ⟨j,hj⟩ := Function.ne_iff.mp hv
    exact ⟨j,mem_filter.mpr ⟨mem_univ _,hj⟩⟩
  obtain ⟨j,hj,hmax⟩ := exists_max_image _ Fin.val h
  exact ⟨j,(mem_filter.mp hj).2,fun k hk => hmax k (mem_filter.mpr ⟨mem_univ _,hk⟩)⟩

theorem convolution_injective (R : ℕ) {u : Fin (a+1) → K} (hu : u ≠ 0) :
    Function.Injective (convolution R u).mulVecLin := by
  rw [← LinearMap.ker_eq_bot]
  apply LinearMap.ker_eq_bot'.mpr
  intro v hv
  by_contra hne
  obtain ⟨j,hj,hmax⟩ := top hne
  obtain ⟨l,hl,hml⟩ := top hu
  let t : Fin R := ⟨j.val+l.val,by omega⟩
  have h := congrFun hv t
  change (∑ k, (∑ d, if t.val = k.val+d.val then u d else 0)*v k) = 0 at h
  rw [sum_eq_single j] at h
  · apply (mul_ne_zero _ hj) h
    rw [sum_eq_single l]
    · simpa only [t,ite_true] using hl
    · intro d _ hd
      exact ite_eq_right (by have : d.val ≠ l.val := Fin.val_ne_of_ne hd; dsimp [t]; omega)
    · simp
  · intro k _ hk
    by_cases he : v k = 0
    · rw [he,mul_zero]
    have hk' := hmax k he
    have hlt : k.val < j.val := lt_of_le_of_ne hk' (Fin.val_ne_of_ne hk)
    suffices hz : (∑ d, if t.val = k.val+d.val then u d else 0) = 0 by rw [hz,zero_mul]
    apply sum_eq_zero
    intro d _
    by_cases hd : u d = 0
    · simp [hd]
    have := hml d hd
    exact ite_eq_right (by dsimp [t]; omega)
  · simp

theorem rank_after_convolution (A : Matrix I (Fin R) K) {u : Fin (a+1) → K}
    (hu : u ≠ 0) : A.rank ≤ (A * convolution R u).rank + a := by
  let B := convolution R u
  have hle : Submodule.map B.mulVecLin (A*B).mulVecLin.ker ≤ A.mulVecLin.ker := by
    rintro _ ⟨v,hv,rfl⟩
    rw [mulVecLin_mul] at hv
    exact hv
  have he := (Submodule.equivMapOfInjective B.mulVecLin
    (convolution_injective R hu) (A*B).mulVecLin.ker).finrank_eq
  have hk := he.le.trans (Submodule.finrank_mono hle)
  have ha := A.mulVecLin.finrank_range_add_finrank_ker
  have hb := (A*B).mulVecLin.finrank_range_add_finrank_ker
  simp only [Module.finrank_pi,Fintype.card_fin] at ha hb
  change A.rank ≤ (A*B).rank + a
  unfold Matrix.rank
  omega

private theorem kill (U : Matrix (Fin a) (Fin R) K) (ha : a < R) :
    ∃ u : Fin (a+1) → K, u ≠ 0 ∧
      ∀ e, (∑ l, u l * U e (Fin.castLE ha l)) = 0 := by
  let v (l : Fin (a+1)) := U.col (Fin.castLE ha l)
  have hn : ¬LinearIndependent K v := by
    intro hi
    have h := hi.fintype_card_le_finrank
    simp at h
  obtain ⟨u,hu,l,hl⟩ := Fintype.not_linearIndependent_iff.mp hn
  exact ⟨u,fun h => hl (congrFun h l),fun e => by
    simpa only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply,v,Matrix.col,Matrix.transpose_apply]
      using congrFun hu e⟩

/-- Contract the last site with a nonzero functional on the first
a+1 labels. The remaining rank is at most the number of other slices. -/
theorem Slices.contract (s : Slices K I R a b c) (ha : a < R) :
    ∃ u : Fin (a+1) → K, u ≠ 0 ∧
      (∑ l, u l • s.entry (Fin.castLE ha l)).rank ≤ b+c := by
  obtain ⟨u,hu,hkill⟩ := kill s.first ha
  let e := Fin.castLE ha
  let C := ∑ l, u l • s.entry (e l)
  refine ⟨u,hu,?_⟩
  have hzero : (∑ l, u l • ∑ f, s.first f (e l) • s.lastTwo f) = 0 := by
    simp only [Finset.smul_sum, smul_smul]
    rw [sum_comm]
    refine sum_eq_zero fun f _ => ?_
    rw [← Finset.sum_smul, show (∑ l, u l * s.first f (e l)) = 0 from hkill f, zero_smul]
  let M := Matrix.fromCols s.second (∑ l, u l • s.firstTwo (e l))
  let N := Matrix.fromRows (∑ l, u l • s.outerTwo (e l)) s.third
  have heq : C = M*N := by
    simp only [C, s.repr, smul_add, Finset.sum_add_distrib, hzero, zero_add,
      M, N, Matrix.fromCols_mul_fromRows, Matrix.mul_sum, Matrix.sum_mul,
      Matrix.mul_smul, Matrix.smul_mul]
  change C.rank ≤ b+c
  calc
    _ = (M*N).rank := by rw [heq]
    _ ≤ b+c := by
      apply (Matrix.rank_mul_le_left _ _).trans
      exact M.rank_le_card_width.trans (by simp)

/-- A lower simplex alone suffices. Below a fixed sum all entries are
zero, on it each is nonzero, and above it everything is unconstrained. -/
theorem simplex_le_slices (s : Slices K (Fin R) R a b c)
    (below : ∀ l i j, i.val + j.val + l.val + 1 < R → s.entry l i j = 0)
    (edge : ∀ l i j, i.val + j.val + l.val + 1 = R → s.entry l i j ≠ 0) :
    R ≤ a+b+c := by
  classical
  by_cases ha : a < R
  case neg => omega
  obtain ⟨u,hu,hc⟩ := s.contract ha
  obtain ⟨l,hl,hlmax⟩ := top hu
  let e := Fin.castLE ha
  let j : Fin (R-a) → Fin R := Fin.castLE (Nat.sub_le R a)
  let C := ∑ d, u d • s.entry (e d)
  let D := C.submatrix id j
  have hker : D.mulVecLin.ker = ⊥ := by
    apply LinearMap.ker_eq_bot'.mpr
    intro v hv
    by_contra hvn
    obtain ⟨k,hk,hkmax⟩ := top hvn
    let i : Fin R := ⟨R-1-k.val-l.val, by omega⟩
    have border : i.val+k.val+l.val+1 = R := by dsimp [i]; omega
    have h := congrFun hv i
    change (∑ f, D i f * v f) = 0 at h
    simp only [D,Matrix.submatrix_apply,C,Matrix.sum_apply,Matrix.smul_apply,
      smul_eq_mul,id_eq] at h
    rw [sum_eq_single k] at h
    · apply (mul_ne_zero _ hk) h
      rw [sum_eq_single l]
      · exact mul_ne_zero hl (edge _ _ _ border)
      · intro d _ hne
        by_cases hz : u d = 0
        · rw [hz,zero_mul]
        have := lt_of_le_of_ne (hlmax d hz) (Fin.val_ne_of_ne hne)
        rw [below (e d) i (j k) (by simp [e,j]; omega), mul_zero]
      · simp
    · intro f _ hne
      by_cases hz : v f = 0
      · rw [hz,mul_zero]
      have hf := lt_of_le_of_ne (hkmax f hz) (Fin.val_ne_of_ne hne)
      suffices h0 : (∑ d, u d * s.entry (e d) i (j f)) = 0 by rw [h0,zero_mul]
      apply sum_eq_zero
      intro d _
      by_cases hz' : u d = 0
      · rw [hz',zero_mul]
      have := hlmax d hz'
      rw [below (e d) i (j f) (by simp [e,j]; omega), mul_zero]
    · simp
  have hd : D.rank = R-a := by
    have h := D.mulVecLin.finrank_range_add_finrank_ker
    have hk : finrank K D.mulVecLin.ker = 0 := Submodule.finrank_eq_zero.mpr hker
    rw [hk, add_zero] at h
    simpa [Matrix.rank] using h
  have he : D.rank ≤ b+c := (C.rank_submatrix_le id j).trans hc
  omega

/-- Every completion of the triangle of sums needs at least rank A slices. -/
theorem rank_le_slices {A : Matrix I (Fin R) K} (s : Completion A a b c) :
    A.rank ≤ a+b+c := by
  classical
  by_cases ha : a < R
  case neg =>
    have h := A.rank_le_card_width
    rw [Fintype.card_fin] at h
    omega
  obtain ⟨u,hu,hc⟩ := s.toSlices.contract ha
  let e := Fin.castLE ha
  let j : Fin (R-a) → Fin R := Fin.castLE (Nat.sub_le R a)
  let C := ∑ l, u l • s.entry (e l)
  have hsub : A * convolution R u = C.submatrix id j := by
    ext i d
    simp only [convolution, Matrix.mul_apply, Matrix.of_apply, C, Matrix.submatrix_apply,
      Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, id_eq]
    simp only [Finset.mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro l _
    let t : Fin R := ⟨d.val+l.val,by omega⟩
    rw [sum_eq_single t]
    · rw [s.agrees (e l) i (j d) (by simp [e,j]; omega)]
      simp [t,e,j]
      exact mul_comm _ _
    · intro k _ hkt
      have hn : k.val ≠ d.val+l.val := fun h => hkt (Fin.ext h)
      simp [hn]
    · simp
  have hh := rank_after_convolution A hu
  rw [hsub] at hh
  have := (C.rank_submatrix_le id j).trans hc
  omega

/-- Any sum-of-delays completion with fewer than k+1 slices, for any
positive lag, certifies that the state at k is already on a cycle. -/
theorem small_slices_cycle {x : ℤ} {L R k lag : ℕ}
    (hl : 0 < L) (hlag : 0 < lag) (hR : (k+lag)*(k+lag+1)/2 ≤ R)
    (hx : ∀ t ≤ R+(k+lag), 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (s : Completion (CarryWindow.difference (CarryWindow.stream K x L) lag R k) a b c)
    (hs : a+b+c ≤ k) :
    ∃ p : ℕ, 0 < p ∧ scalarOrbit 1 x (k+p) = scalarOrbit 1 x k :=
  CarryWindow.difference_defect_cycle (K := K) hl hlag hR hx ((rank_le_slices s).trans hs)

#print axioms simplex_le_slices
#print axioms rank_le_slices
#print axioms small_slices_cycle

end ColoredCarry.DelaySums
