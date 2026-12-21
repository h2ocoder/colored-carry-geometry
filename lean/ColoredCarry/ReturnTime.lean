import ColoredCarry.CarryWindow
import ColoredCarry.ParityCoding
import ColoredCarry.Precision

/-! A return certificate controls the time of entry into the cycle.
Its period can be larger than the order of the recurrence. -/

namespace ColoredCarry.CarryWindow
open Hankel Finset
variable {K : Type} [Field K]

/-- A recurrence sequence with a zero tail vanishes from its order
onwards, even if its constant coefficient is zero. -/
theorem zero_after_order {E : LinearRecurrence K} {v : ℕ → K} (hv : E.IsSolution v)
    {q : ℕ} (hz : ∀ i ≥ q, v i = 0) (j : ℕ) (hj : E.order ≤ j) : v j = 0 := by
  classical
  have prev (n : ℕ) (hn : E.order ≤ n) (ht : ∀ i > n, v i = 0) : v n = 0 := by
    by_cases h : ∃ i, E.coeffs i ≠ 0
    · let s := univ.filter (fun i => E.coeffs i ≠ 0)
      have hs : s.Nonempty := by simpa [s,Finset.Nonempty] using h
      let t := s.min' hs
      have ht0 : E.coeffs t ≠ 0 := (mem_filter.mp (s.min'_mem hs)).2
      have he := hv (n-t.val)
      rw [ht _ (by omega),sum_eq_single t] at he
      · rw [Nat.sub_add_cancel (by omega)] at he
        exact (mul_eq_zero.mp he.symm).resolve_left ht0
      · intro i _ hi
        by_cases hi' : E.coeffs i = 0
        · rw [hi',zero_mul]
        have hti : t ≤ i := s.min'_le i (mem_filter.mpr ⟨mem_univ _,hi'⟩)
        have : t.val < i.val := Fin.lt_def.mp (lt_of_le_of_ne hti (Ne.symm hi))
        rw [ht _ (by omega),mul_zero]
      · simp
    · push Not at h
      simpa only [Nat.sub_add_cancel hn,h,zero_mul,sum_const_zero] using hv (n-E.order)
  suffices ∀ b i, E.order ≤ i → q ≤ i+b → v i = 0 from this q j hj (by omega)
  intro b
  induction b with
  | zero => intro i hi h; exact hz i (by omega)
  | succ b ih =>
    intro i hi h
    exact prev i hi (fun t ht => ih t (by omega) (by omega))

private theorem low_bit {x : ℤ} {L : ℕ} (hl : 0 < L) (i : ℕ) :
    stream K x L (false,⟨0,hl⟩) i = ((scalarOrbit 1 x i % 2 : ℤ) : K) := by
  simp [stream,record,scalarAddition,bit,high]

/-- All record streams satisfy one short recurrence from the start. -/
theorem rank_defect_recurrence {x : ℤ} {L R k : ℕ}
    (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ t ≤ R+k, 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (hrank : (matrix K x L R k).rank ≤ k) :
    ∃ E : LinearRecurrence K, E.order ≤ k ∧ ∀ a, E.IsSolution (stream K x L a) := by
  obtain ⟨E,he,hlen,y,hy,hm⟩ := fit_recorded (stream K x L) hR hrank
  have hhigh (t : ℕ) (ht : t ≤ R+E.order) : high (scalarOrbit 1 x t) L = 0 :=
    Int.ediv_eq_zero_of_lt (hx t (by omega)).1 (hx t (by omega)).2
  refine ⟨E,he,fun a => ?_⟩
  have h : y a = stream K x L a :=
    funext fun t => (fixed_width hl hhigh hy hm hlen t).2 _
  rw [← h]
  exact hy _

/-- Any relation on the observed rows extends when the observations are
solutions of a common recurrence of order at most the number of origins. -/
theorem extend_rows {ι : Type} {d : ι → ℕ → K} {R k : ℕ} {E : LinearRecurrence K}
    (he : E.order ≤ R+1) (hd : ∀ a, E.IsSolution (d a))
    {v : Fin (k+1) → K} (hv : (recorded d R k).mulVec v = 0) (S : ℕ) :
    (recorded d S k).mulVec v = 0 := by
  funext a
  let f := ∑ j, v j • shift (d a.1) j.val
  have hf : f ∈ E.solSpace :=
    Submodule.sum_mem _ fun j _ => E.solSpace.smul_mem _ (shift_solution E (hd _) _)
  have zero : f = 0 := by
    apply (E.eq_iff_eqOn_range_order _ _ hf (zero_mem E.solSpace)).mpr
    intro i hi
    have hi' := mem_range.mp hi
    have hh := congrFun hv (a.1,⟨i,by omega⟩)
    simpa only [recorded, Matrix.mulVec, dotProduct, Matrix.of_apply, f, Finset.sum_apply,
      Pi.smul_apply, shift, smul_eq_mul, Pi.zero_apply, mul_comm] using hh
  simpa only [recorded, Matrix.mulVec, dotProduct, Matrix.of_apply, f, Finset.sum_apply,
    Pi.smul_apply, shift, smul_eq_mul, Pi.zero_apply, mul_comm] using congrFun zero a.2.val

theorem rank_defect_of_relation {ι : Type} {k : ℕ} {A : Matrix ι (Fin (k+1)) K}
    {v : Fin (k+1) → K} (hv : A.mulVec v = 0) (hne : v ≠ 0) : A.rank ≤ k := by
  have hmem : v ∈ A.mulVecLin.ker := LinearMap.mem_ker.mpr hv
  have hnt : Nontrivial A.mulVecLin.ker :=
    ⟨⟨⟨v,hmem⟩, 0, fun h => hne (congrArg Subtype.val h)⟩⟩
  have hp := (Module.finrank_pos_iff (R := K)).mpr hnt
  have hr := A.mulVecLin.finrank_range_add_finrank_ker
  rw [Module.finrank_pi,Fintype.card_fin] at hr
  unfold Matrix.rank
  omega

/-- At the cutoff every observed kernel vector works for any later window. -/
theorem kernel_stable {x : ℤ} {L R k : ℕ}
    (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ t ≤ R+k, 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    {v : Fin (k+1) → K} (hv : (matrix K x L R k).mulVec v = 0) (S : ℕ) :
    (matrix K x L S k).mulVec v = 0 := by
  by_cases hz : v = 0
  · simp [hz]
  obtain ⟨E,he,hd⟩ := rank_defect_recurrence hl hR hx (rank_defect_of_relation hv hz)
  have : 2*k ≤ k*(k+1) := by cases k <;> nlinarith
  exact extend_rows (R := R) (by omega : E.order ≤ R+1) hd hv S

/-- The lag contributes to the sample length but not the recurrence
order of the difference sequence. -/
theorem difference_recurrence {x : ℤ} {L R k lag : ℕ}
    (hl : 0 < L) (hlag : 0 < lag) (hR : (k+lag)*(k+lag+1)/2 ≤ R)
    (hx : ∀ t ≤ R+(k+lag), 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (hrank : (difference (stream K x L) lag R k).rank ≤ k) :
    ∃ F : LinearRecurrence K, F.order ≤ k ∧ ∀ a,
      F.IsSolution (shift (stream K x L a) lag - stream K x L a) := by
  let d := stream K x L
  let e := fun a => shift (d a) lag - d a
  have hr : (matrix K x L R (k+lag)).rank ≤ k+lag :=
    (rank_from_difference d lag R k hlag).trans (by unfold d; omega)
  obtain ⟨E,he,hsol⟩ := rank_defect_recurrence hl hR hx hr
  have hs (a) : E.IsSolution (e a) :=
    E.solSpace.sub_mem (shift_solution E (hsol a) lag) (hsol a)
  have hR' : k*(k+1)/2 ≤ R := by
    have : k*(k+1) ≤ (k+lag)*(k+lag+1) := Nat.mul_le_mul (by omega) (by omega)
    omega
  obtain ⟨F,hf,_,y,hy,hm⟩ := fit_recorded e hR' hrank
  refine ⟨F,hf,fun a => ?_⟩
  have hle : 2*(k+lag) ≤ (k+lag)*(k+lag+1) := by nlinarith
  have heq : shift (e a) F.order = ∑ j, F.coeffs j • shift (e a) j.val := by
    apply (E.eq_iff_eqOn_range_order _ _ (shift_solution E (hs a) _)
      (Submodule.sum_mem _ fun j _ => E.solSpace.smul_mem _ (shift_solution E (hs a) _))).mpr
    intro i hi
    have hi' := mem_range.mp hi
    simp only [shift, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    rw [← hm a _ (by omega), hy a]
    exact sum_congr rfl fun j _ => by rw [hm a _ (by omega)]
  intro i
  change e a (i+F.order) = ∑ j, F.coeffs j * e a (i+j.val)
  simpa only [shift, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using congrFun heq i


theorem difference_kernel_stable {x : ℤ} {L R k lag : ℕ}
    (hl : 0 < L) (hlag : 0 < lag) (hR : (k+lag)*(k+lag+1)/2 ≤ R)
    (hx : ∀ t ≤ R+(k+lag), 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    {v : Fin (k+1) → K} (hv : (difference (stream K x L) lag R k).mulVec v = 0) (S : ℕ) :
    (difference (stream K x L) lag S k).mulVec v = 0 := by
  by_cases hz : v = 0
  · simp [hz]
  obtain ⟨F,hf,hs⟩ := difference_recurrence hl hlag hR hx (rank_defect_of_relation hv hz)
  have : 2*(k+lag) ≤ (k+lag)*(k+lag+1) := by nlinarith
  exact extend_rows (R := R) (by omega : F.order ≤ R+1) hs hv S

private theorem cycle_of_zero_tail {x : ℤ} {L k : ℕ} (hl : 0 < L)
    (hper : ScalarEventuallyPeriodic 1 x)
    (hback : ∀ p i : ℕ, let f := stream K x L (false,⟨0,hl⟩)
                        (∀ n ≥ i, (shift f p - f) n = 0) →
                          ∀ n ≥ k, (shift f p - f) n = 0) :
    ∃ p : ℕ, 0 < p ∧ scalarOrbit 1 x (k+p) = scalarOrbit 1 x k := by
  obtain ⟨i,j,hij,hrep⟩ := hper
  let f := stream K x L (false,⟨0,hl⟩)
  let p := j-i
  have hz (n : ℕ) (hn : n ≥ i) : (shift f p - f) n = 0 := by
    have h := congrArg (fun z => scalarOrbit 1 z (n-i)) hrep
    simp only [scalarOrbit_add, Nat.add_sub_of_le hn] at h
    rw [show j+(n-i) = n+p by unfold p; omega] at h
    simp [shift,f,low_bit,h]
  have hd : ∀ n ≥ k, (shift f p - f) n = 0 := hback p i hz
  refine ⟨p, by unfold p; omega, ?_⟩
  apply scalar_parity_injective 1 (by decide)
  intro t
  have hh := hd (k+t) (by omega)
  change f (k+t+p) - f (k+t) = 0 at hh
  rw [scalarOrbit_add,scalarOrbit_add, Nat.add_right_comm k p t]
  simp only [f, low_bit,sub_eq_zero] at hh
  rcases Int.emod_two_eq_zero_or_one (scalarOrbit 1 x (k+t+p)) with h | h <;>
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit 1 x (k+t)) with h' | h' <;>
    simp [h,h'] at hh ⊢

/-- A dependence at delay k forces the state at time k itself to lie
on a cycle. The witnessing period is not assumed small. -/
theorem rank_defect_cycle {x : ℤ} {L R k : ℕ}
    (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ t ≤ R+k, 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (hrank : (matrix K x L R k).rank ≤ k) :
    ∃ p : ℕ, 0 < p ∧ scalarOrbit 1 x (k+p) = scalarOrbit 1 x k := by
  obtain ⟨E,he,hs⟩ := rank_defect_recurrence hl hR hx hrank
  apply cycle_of_zero_tail (K := K) hl (rank_defect_returns hl hR hx hrank)
  intro p i f hz j hj
  have hf : E.IsSolution f := hs _
  exact zero_after_order (E.solSpace.sub_mem (shift_solution E hf p) hf :
    E.IsSolution (shift f p - f)) hz j (by omega)

/-- An eventually zero sequence whose lag difference satisfies an
order-k recurrence is also zero from k, without an extra lag delay. -/
theorem zero_of_difference {E : LinearRecurrence K} {v : ℕ → K}
    {lag : ℕ} (hlag : 0 < lag) (hv : E.IsSolution (shift v lag - v))
    {q : ℕ} (hz : ∀ i ≥ q, v i = 0) (j : ℕ) (hj : E.order ≤ j) : v j = 0 := by
  have ht (i : ℕ) (hi : q ≤ i) : (shift v lag - v) i = 0 := by
    simp [shift,hz i hi,hz (i+lag) (by omega)]
  have heq (n : ℕ) : v (j + n*lag) = v j := by
    induction n with
    | zero => simp
    | succ n ih =>
      have h := zero_after_order hv ht (j+n*lag) (by omega)
      rw [Nat.succ_mul, ← Nat.add_assoc]
      exact (sub_eq_zero.mp h).trans ih
  rw [← heq q]
  exact hz _ (le_trans (Nat.le_mul_of_pos_right q hlag) (by omega))

/-- For any positive lag, the rank defect already certifies a cycle
through x_k. Only the number of observations depends on the lag. -/
theorem difference_defect_cycle {x : ℤ} {L R k lag : ℕ}
    (hl : 0 < L) (hlag : 0 < lag) (hR : (k+lag)*(k+lag+1)/2 ≤ R)
    (hx : ∀ t ≤ R+(k+lag), 0 ≤ scalarOrbit 1 x t ∧ scalarOrbit 1 x t < (2:ℤ)^L)
    (hrank : (difference (stream K x L) lag R k).rank ≤ k) :
    ∃ p : ℕ, 0 < p ∧ scalarOrbit 1 x (k+p) = scalarOrbit 1 x k := by
  have hr : (matrix K x L R (k+lag)).rank ≤ k+lag :=
    (rank_from_difference (stream K x L) lag R k hlag).trans (by omega)
  obtain ⟨F,hf,hs⟩ := difference_recurrence hl hlag hR hx hrank
  apply cycle_of_zero_tail (K := K) hl (rank_defect_returns hl hR hx hr)
  intro p i f hz j hj
  have hd : F.IsSolution (shift f lag - f) := hs _
  have heq : shift (shift f p - f) lag - (shift f p - f) =
      shift (shift f lag - f) p - (shift f lag - f) := by
    funext t
    simp only [shift, Pi.sub_apply, Nat.add_right_comm t lag p]
    ring
  apply zero_of_difference (E := F) hlag _ hz j (by omega)
  rw [heq]
  exact F.solSpace.sub_mem (shift_solution F hd p) hd

#print axioms zero_after_order
#print axioms rank_defect_recurrence
#print axioms kernel_stable
#print axioms difference_recurrence
#print axioms difference_kernel_stable
#print axioms rank_defect_cycle
#print axioms difference_defect_cycle

end ColoredCarry.CarryWindow
