import ColoredCarry.PairedWindows

/-! Common carries, the obstruction to a fixed rational relation between
two outputs, and finite summation of dyadic cut gains. The selection of
linear forms and the Subspace Theorem application are paper arguments. -/

namespace ColoredCarry.AgreementBudget
open PairedWindows Finset
local notation "O" => scalarOrbit 1

/-- A shared word costs one carry even when the two starts differ. -/
theorem same_carry (x y : ℤ) (t : ℕ)
    (h : ∀ i < t, O y i % 2 = O x i % 2) :
    visits 1 y t = visits 1 x t ∧ carry y t = carry x t := by
  induction t with
  | zero => simp [carry,scalarOrbit,visits]
  | succ t ih =>
    obtain ⟨hv,hc⟩ := ih (fun i hi => h i (by omega))
    rw [visits,visits,carry_succ,carry_succ,hv,hc,h t (by omega)]
    exact ⟨rfl,rfl⟩

/-- Keep the cost of even bits separate from the cost of odd bits. -/
theorem scaled_carry (x : ℤ) (t : ℕ) :
    2^visits 1 x t * (carry x t + 2^t) ≤ 2^t * 3^visits 1 x t := by
  induction t with
  | zero => simp [carry,scalarOrbit,visits]
  | succ t ih =>
    have hc := mul_nonneg (show (0:ℤ) ≤ 2^visits 1 x t by positivity) (carry_bound x t).1
    rw [carry_succ,visits,pow_succ (2:ℤ) t]
    split
    · simp only [Nat.add_zero]
      linarith only [ih,hc]
    · rw [pow_succ,pow_succ]
      linarith only [ih]

/-- In the ordinary map, after the first odd input no state is a
multiple of three. The proof does not use positivity of the seed. -/
theorem unit_output (x : ℤ) (t : ℕ) (h : 0 < visits 1 x t) :
    ¬ (3:ℤ) ∣ O x t := by
  induction t with
  | zero => simp [visits] at h
  | succ t ih =>
    have he : 2*O x (t+1) = if O x t%2=0 then O x t else 3*O x t+1 := by
      simp only [scalarOrbit,scalarStep]
      split <;> omega
    rw [visits] at h
    by_cases hz : O x t%2 = 0
    · simp only [hz, ↓reduceIte] at h he
      have old := ih h
      omega
    · simp only [hz, ↓reduceIte] at he
      omega

/-- After a common word any rational line through the two different
outputs has a coefficient sum of magnitude at least three to the
number of odd steps. -/
theorem line_cost (x y A B : ℤ) (t : ℕ)
    (h : ∀ i < t, O y i % 2 = O x i % 2)
    (ho : 0 < visits 1 x t) (hne : O y t ≠ O x t) (hab : A ≠ 0 ∨ B ≠ 0)
    (rel : A*O x t + B*O y t = 0) :
    3^visits 1 x t ≤ (A+B).natAbs := by
  have unit3 := unit_output x t ho
  have hc : Nat.Coprime 3 (O x t).natAbs := by
    have hf : ¬ (3:ℕ) ∣ (O x t).natAbs := fun d => unit3 (Int.natAbs_dvd_natAbs.mp d)
    have he := Nat.dvd_iff_mod_eq_zero.not.mp hf
    rw [Nat.coprime_iff_gcd_eq_one,Nat.gcd_rec]
    rcases show (O x t).natAbs % 3 = 1 ∨ (O x t).natAbs % 3 = 2 by omega with e|e
    · rw [e]; decide
    · rw [e]; decide
  have hr : (A+B)*O x t = -B*(O y t-O x t) := by
    calc
      _ = A*O x t + B*O y t - B*(O y t-O x t) := by ring
      _ = _ := by rw [rel]; ring
  have hn : A+B ≠ 0 := by
    intro hz
    rw [hz,zero_mul] at hr
    have hB := (mul_eq_zero.mp hr.symm).resolve_right (sub_ne_zero.mpr hne)
    omega
  have hd : (3:ℤ)^visits 1 x t ∣ (A+B)*O x t := by
    rw [hr]
    exact dvd_mul_of_dvd_right (incoming x y t h) _
  have hnat := Int.natAbs_dvd_natAbs.mpr hd
  rw [Int.natAbs_pow,Int.natAbs_mul] at hnat
  exact Nat.le_of_dvd (Int.natAbs_pos.mpr hn) ((hc.pow_left _).dvd_of_dvd_mul_right hnat)

/-- A time weight counts the unit cuts it crosses. -/
theorem cuts {ι : Type*} (s : Finset ι) (w : ι → ℕ) (N : ℕ)
    (bound : ∀ i ∈ s, w i ≤ N) :
    ∑ t ∈ range N, (s.filter fun i => t < w i).card = ∑ i ∈ s, w i := by
  have step (t : ℕ) : (s.filter fun i => t < w i).card =
      ∑ i ∈ s, if t < w i then (1:ℕ) else 0 := by simp
  simp_rw [step]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  have eq : ((range N).filter fun t => t < w i) = range (w i) := by
    ext j
    simp only [mem_filter,mem_range]
    have := bound i hi
    omega
  rw [sum_boole,eq,card_range]
  rfl

/-- Convert a rank gain for each cut into a gain in total order.
The rank bounds are explicit hypotheses, not a formalization of
the choice of a basis on an exceptional subspace. -/
theorem total_gain {ι κ : Type*} (s : Finset ι) (r : Finset κ)
    (w : ι → ℕ) (v : κ → ℕ) (N : ℕ) (g : ℕ → ℕ)
    (hw : ∀ i ∈ s, w i ≤ N) (hv : ∀ i ∈ r, v i ≤ N)
    (h : ∀ t < N, (s.filter fun i => t < w i).card + g t ≤
      (r.filter fun i => t < v i).card) :
    (∑ i ∈ s, w i) + (∑ t ∈ range N, g t) ≤ ∑ i ∈ r, v i := by
  rw [← cuts s w N hw, ← cuts r v N hv, ← sum_add_distrib]
  exact sum_le_sum fun t ht => h t (mem_range.mp ht)

#print axioms scaled_carry
#print axioms line_cost
#print axioms total_gain
end ColoredCarry.AgreementBudget
