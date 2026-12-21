import ColoredCarry.BinaryAdder
import ColoredCarry.Symbolic
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! A common recurrence for the state and carry bits of the shortened
positive integer map forces a return at a finite length cutoff. -/

namespace ColoredCarry.CarryWindow
open Hankel

def scalarAddition (x : ℤ) (t : ℕ) : Addition :=
  let z := scalarOrbit 1 x t
  ⟨z,bit z 0,bit z 0,bit_binary z 0,bit_binary z 0⟩

theorem scalar_update (x : ℤ) (t : ℕ) :
    (scalarAddition x (t+1)).x = (scalarAddition x t).out := by
  change scalarStep 1 (scalarOrbit 1 x t) = (scalarAddition x t).out
  generalize h : scalarOrbit 1 x t = z
  simp only [scalarAddition,Addition.out,h,bit,high,pow_zero,Int.ediv_one,scalarStep]
  split <;> rename_i he
  · rw [he]; omega
  · rw [show z%2 = 1 by omega]; omega

variable {K : Type} [Field K]

/-- Two rows per position, indexed by false for a state bit and true
for the incoming carry at an output bit. -/
def stream (K : Type) [Field K] (x : ℤ) (L : ℕ) :=
  record K (scalarAddition x) L

/-- The state/carry window has R+1 time origins and k+1 delays. -/
def matrix (K : Type) [Field K] (x : ℤ) (L R k : ℕ) :=
  recorded (stream K x L) R k

/-- The common recurrence gives the true state forever in the same width. -/
theorem fixed_width {x : ℤ} {L T : ℕ} (hl : 0 < L)
    (hx : ∀ t ≤ T, high (scalarOrbit 1 x t) L = 0)
    {E : LinearRecurrence K} {y : Bool × Fin L → ℕ → K}
    (hy : ∀ a, E.IsSolution (y a))
    (hmatch : ∀ a t, t ≤ T → y a t = stream K x L a t)
    (hlen : E.order*(E.order+3)/2 ≤ T) (t : ℕ) :
    Matches y t (scalarOrbit 1 x t) ∧ Reads y t (scalarAddition x t) := by
  have ha (i : ℕ) (hi : i ≤ T) : pad y false 0 i = ((scalarAddition x i).a : K) := by
    simp [pad,hl,hmatch _ i hi,stream,record,scalarAddition]
  have hg := extend_gates (scalar_update x) hx hy hmatch (pad_solution hy false 0) ha hlen
  have h0 := (Quadratic.linear (pad_solution hy true 0)).propagate
    (Quadratic.linear (pad_solution hy false 0)) hlen (fun i hi => by
      rw [ha _ hi.le]
      simp [pad,hl,hmatch _ i hi.le,stream,record,carry_zero,scalarAddition])
  have hstep (i : ℕ) (hi : Matches y i (scalarOrbit 1 x i)) :
      Matches y (i+1) (scalarOrbit 1 x (i+1)) ∧ Reads y i (scalarAddition x i) := by
    change Matches y (i+1) (scalarAddition x (i+1)).x ∧ _
    rw [scalar_update]
    exact hg.next _ hi (hi.2 0 hl) ((h0 i).trans (hi.2 0 hl))
  have hb : Matches y t (scalarOrbit 1 x t) := by
    induction t with
    | zero => exact match_initial (d := scalarAddition x) (hx 0 (by omega)) hmatch
    | succ t ih => exact (hstep t ih).1
  exact ⟨hb,(hstep t hb).2⟩

/-- Every fitted monic relation of the indicated order holds for the
actual bits and carries at every later time. -/
theorem recurrence_persists {x : ℤ} {L R : ℕ} (E : LinearRecurrence K)
    (hl : 0 < L) (hR : E.order*(E.order+3)/2 ≤ R+E.order)
    (hx : ∀ t ≤ R+E.order, 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (hf : ∀ a t, t ≤ R → stream K x L a (t+E.order) =
      ∑ j, E.coeffs j * stream K x L a (t+j.val)) :
    ∀ a, E.IsSolution (stream K x L a) := by
  choose y hy hm using fun a => fit_prefix E (stream K x L a) (hf a)
  have hz (t : ℕ) (ht : t ≤ R+E.order) : high (scalarOrbit 1 x t) L = 0 :=
    Int.ediv_eq_zero_of_lt (hx t ht).1 (hx t ht).2
  have he (a) : y a = stream K x L a := funext fun t => (fixed_width hl hz hy hm hR t).2 a
  exact fun a => he a ▸ hy a

/-- A defect over any field forces an actual return.
The width need only cover the observed R+k steps, including both ends. -/
theorem rank_defect_returns {x : ℤ} {L R k : ℕ}
    (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ t ≤ R+k, 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (hrank : (matrix K x L R k).rank ≤ k) :
    ScalarEventuallyPeriodic 1 x := by
  obtain ⟨E,he,hlen,y,hy,hm⟩ := fit_recorded (stream K x L) hR hrank
  have hhigh (t : ℕ) (ht : t ≤ R+E.order) : high (scalarOrbit 1 x t) L = 0 :=
    Int.ediv_eq_zero_of_lt (hx t (by omega)).1 (hx t (by omega)).2
  have hbound (i : ℕ) : 0 ≤ scalarOrbit 1 x i ∧ scalarOrbit 1 x i < (2:ℤ)^L := by
    exact bound_of_high (fixed_width hl hhigh hy hm hlen i).1.1
  let f : ℕ → Fin (2^L) := fun i =>
    ⟨(scalarOrbit 1 x i).toNat, (Int.toNat_lt (hbound i).1).mpr (by
      push_cast
      exact (hbound i).2)⟩
  obtain ⟨i,j,hij,heq⟩ := Finite.exists_ne_map_eq_of_infinite f
  have ht : (scalarOrbit 1 x i).toNat = (scalarOrbit 1 x j).toNat := congrArg Fin.val heq
  have := (hbound i).1
  have := (hbound j).1
  rcases lt_or_gt_of_ne hij with h | h
  · exact ⟨i,j,h,by omega⟩
  · exact ⟨j,i,h,by omega⟩

theorem mod_rank_defect_returns {p : ℕ} [Fact p.Prime]
    {x : ℤ} {L R k : ℕ} (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ t ≤ R+k, 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (hrank : (matrix (ZMod p) x L R k).rank ≤ k) :
    ScalarEventuallyPeriodic 1 x :=
  rank_defect_returns (K := ZMod p) hl hR hx hrank

/-- Columns of a lagged difference, using the same time origins. -/
def difference {ι : Type} (d : ι → ℕ → K) (lag R k : ℕ) :=
  recorded (fun a t => d a (t+lag) - d a t) R k

open Submodule Module in
theorem rank_from_difference {ι : Type} [Fintype ι] (d : ι → ℕ → K)
    (lag R k : ℕ) (hl : 0 < lag) :
    (recorded d R (k+lag)).rank ≤ (difference d lag R k).rank + lag := by
  let v (j : ℕ) : ι × Fin (R+1) → K := fun i => d i.1 (i.2.val+j)
  let w : Fin lag → ι × Fin (R+1) → K := fun j => v j.val
  let U := span K (Set.range (difference d lag R k).col)
  let V := span K (Set.range w)
  have hmem (j : ℕ) (hj : j ≤ k+lag) : v j ∈ U ⊔ V := by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      by_cases hsmall : j < lag
      · exact mem_sup_right (subset_span ⟨⟨j,hsmall⟩,rfl⟩)
      have he : v j - v (j-lag) = (difference d lag R k).col ⟨j-lag,by omega⟩ := by
        funext i
        change d i.1 (i.2.val+j) - d i.1 (i.2.val+(j-lag)) =
          d i.1 (i.2.val+(j-lag)+lag) - d i.1 (i.2.val+(j-lag))
        rw [show i.2.val+(j-lag)+lag = i.2.val+j by omega]
      have hm : v j - v (j-lag) ∈ U := subset_span ⟨_,he.symm⟩
      simpa using (U ⊔ V).add_mem (mem_sup_left hm) (ih (j-lag) (by omega) (by omega))
  have hsub : span K (Set.range (recorded d R (k+lag)).col) ≤ U ⊔ V := by
    apply span_le.mpr
    rintro _ ⟨j,rfl⟩
    exact hmem j (by omega)
  have hsize : finrank K V ≤ lag := (finrank_range_le_card w).trans (Fintype.card_fin lag).le
  rw [Matrix.rank_eq_finrank_span_cols, Matrix.rank_eq_finrank_span_cols]
  apply (Submodule.finrank_mono hsub).trans
  change finrank K ↥(U ⊔ V) ≤ finrank K U + lag
  have h := Submodule.finrank_sup_add_finrank_inf_eq U V
  omega

/-- Removing the 1,2 tail by taking second-lag differences keeps the
return criterion, with two extra delays charged in the length bound. -/
theorem difference_defect_returns {x : ℤ} {L R k : ℕ}
    (hl : 0 < L) (hR : (k+2)*(k+2+1)/2 ≤ R)
    (hx : ∀ t ≤ R+(k+2), 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (hrank : (difference (stream K x L) 2 R k).rank ≤ k) :
    ScalarEventuallyPeriodic 1 x :=
  rank_defect_returns (K := K) hl hR hx
    ((rank_from_difference (stream K x L) 2 R k (by decide)).trans (by omega))

#print axioms scalar_update
#print axioms fixed_width
#print axioms recurrence_persists
#print axioms rank_defect_returns
#print axioms mod_rank_defect_returns
#print axioms rank_from_difference
#print axioms difference_defect_returns

end ColoredCarry.CarryWindow
