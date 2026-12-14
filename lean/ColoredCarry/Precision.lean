import ColoredCarry.Sparsity
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.FieldSimp

/-! Uniform reciprocal estimates on finite injective orbit segments. -/
namespace ColoredCarry
open Finset

/-- A k-step shift is injective after discarding at most k starts. -/
def ShiftBound (q : ℤ) (s : Finset ℤ) : Prop :=
  ∀ k : ℕ, ∃ t : Finset ℤ, #(s \ t) ≤ k ∧ Set.InjOn (fun x => scalarOrbit q x k) ↑t

theorem ShiftBound.subset {q : ℤ} {s u : Finset ℤ} (hs : ShiftBound q s)
    (hu : u ⊆ s) : ShiftBound q u := by
  intro k
  obtain ⟨t,ht,hi⟩ := hs k
  exact ⟨t,(card_le_card (sdiff_subset_sdiff hu (Subset.refl t))).trans ht,hi⟩

theorem scalarOrbit_add (q x : ℤ) (i k : ℕ) :
    scalarOrbit q (scalarOrbit q x i) k = scalarOrbit q x (i+k) := by
  induction k with
  | zero => rfl
  | succ k ih => exact congrArg (scalarStep q) ih

theorem segment_shift {q x : ℤ} {n : ℕ}
    (hi : Set.InjOn (scalarOrbit q x) ↑(range n)) :
    ShiftBound q ((range n).image (scalarOrbit q x)) := by
  intro k
  let t := (range (n-k)).image (scalarOrbit q x)
  refine ⟨t,?_,?_⟩
  · have hsub : t ⊆ (range n).image (scalarOrbit q x) :=
      image_mono _ (range_mono (Nat.sub_le n k))
    have hi' : Set.InjOn (scalarOrbit q x) ↑(range (n-k)) :=
      hi.mono (fun _ h => range_mono (Nat.sub_le n k) h)
    rw [card_sdiff, inter_eq_left.mpr hsub, card_image_of_injOn hi]
    unfold t
    rw [card_image_of_injOn hi',card_range,card_range]
    omega
  · intro u hu v hv he
    obtain ⟨i,hi',rfl⟩ := mem_image.mp hu
    obtain ⟨j,hj',rfl⟩ := mem_image.mp hv
    simp only [mem_range] at hi' hj'
    simp only [scalarOrbit_add] at he
    have h := hi (show i+k ∈ range n by rw [mem_range]; omega)
      (show j+k ∈ range n by rw [mem_range]; omega) he
    rw [show i = j by omega]

theorem shell_count {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    (h : ℕ) (s : Finset ℤ) (hs : ShiftBound q s)
    (hb : ∀ x ∈ s, x.natAbs < Q*32^(h+1)) : #s ≤ 171*Q*29^h := by
  have hpos : 0 < Q := by omega
  obtain ⟨t,ht,hi⟩ := hs (5*(h+1))
  have hc := scalar_sparse hq hQ (h+1) (s ∩ t)
    (fun x hx => hb x (mem_inter.mp hx).1)
    (hi.mono (fun _ hx => (mem_inter.mp hx).2))
  have h₁ : h+1 ≤ Q*29^h :=
    (Nat.lt_pow_self (by decide : 1 < (29:ℕ))).trans_le (Nat.le_mul_of_pos_left _ hpos)
  have h₂ := Nat.mul_le_mul_left (4*Q) (Nat.pow_le_pow_left (by decide : 27 ≤ 29) h)
  rw [pow_succ, pow_succ] at hc
  rw [← card_sdiff_add_card_inter s t]
  calc
    _ ≤ 5*(Q*29^h) + (4*Q*(29^h*27) + 2*Q*(29^h*29)) := by
      refine Nat.add_le_add (Nat.le_trans ht (Nat.mul_le_mul_left 5 h₁)) ?_
      simp only [← mul_assoc] at hc ⊢
      omega
    _ = _ := by ring

theorem reciprocal_shell {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    (h : ℕ) (s : Finset ℤ) (hs : ShiftBound q s)
    (hl : ∀ x ∈ s, Q*32^h ≤ x.natAbs)
    (hb : ∀ x ∈ s, x.natAbs < Q*32^(h+1)) :
    ∑ x ∈ s, (1:ℚ) / x.natAbs ≤ 171*(29/32:ℚ)^h := by
  have hp : 0 < Q := by omega
  have hc : (#s:ℚ) ≤ 171*Q*29^h := by exact_mod_cast shell_count hq hQ h s hs hb
  calc
    _ ≤ ∑ _x ∈ s, (1:ℚ) / (Q*32^h) := by
      apply sum_le_sum
      intro x hx
      exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast hl x hx)
    _ = (#s:ℚ) * (1 / (Q*32^h)) := by rw [sum_const,nsmul_eq_mul]
    _ ≤ 171*Q*29^h * (1 / (Q*32^h)) := mul_le_mul_of_nonneg_right hc (by positivity)
    _ = _ := by rw [div_pow]; field_simp

/-- Uniform in the segment length and in the odd denominator. -/
theorem reciprocal_bound {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    (s : Finset ℤ) (hs : ShiftBound q s) (hl : ∀ x ∈ s, Q ≤ x.natAbs) :
    ∑ x ∈ s, (1:ℚ) / x.natAbs ≤ 1824 := by
  have hp : 0 < Q := by omega
  suffices ∀ n : ℕ, ∀ t : Finset ℤ, t ⊆ s → (∀ x ∈ t, x.natAbs < Q*32^n) →
      ∑ x ∈ t, (1:ℚ) / x.natAbs ≤ 1824 * (1 - (29/32:ℚ)^n) by
    by_cases he : s.Nonempty
    · obtain ⟨y,_,hy⟩ := exists_max_image s Int.natAbs he
      have hm : y.natAbs < Q*32^y.natAbs :=
        (Nat.lt_pow_self (by decide : 1 < (32:ℕ))).trans_le (Nat.le_mul_of_pos_left _ hp)
      apply (this y.natAbs s (Subset.refl _) (fun x hx => (hy x hx).trans_lt hm)).trans
      rw [mul_sub, mul_one]
      exact sub_le_self _ (by positivity)
    · rw [not_nonempty_iff_eq_empty.mp he, sum_empty]; decide
  intro n
  induction n with
  | zero =>
    intro t ht hb
    have he : t = ∅ := eq_empty_of_forall_notMem fun x hx =>
      (Nat.not_lt_of_ge (hl x (ht hx))) (by simpa using hb x hx)
    simp [he]
  | succ n ih =>
    intro t ht hb
    let p := fun x : ℤ => x.natAbs < Q*32^n
    have h₁ := ih (t.filter p) ((filter_subset _ _).trans ht)
      (fun _ hx => (mem_filter.mp hx).2)
    have h₂ := reciprocal_shell hq hQ n (t.filter (fun x => ¬p x))
      (hs.subset ((filter_subset _ _).trans ht))
      (fun _ hx => Nat.le_of_not_lt (mem_filter.mp hx).2)
      (fun _ hx => hb _ (mem_filter.mp hx).1)
    rw [← sum_filter_add_sum_filter_not t p]
    apply (add_le_add h₁ h₂).trans_eq
    rw [pow_succ]
    ring

#print axioms segment_shift
#print axioms reciprocal_bound

end ColoredCarry
