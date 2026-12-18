import ColoredCarry.Precision
import Mathlib.Dynamics.PeriodicPts.Defs

/-!
# The reciprocal tail bound for periodic points

`thm:sparse` of the manuscript states the bound `∑ 1/|x| ≤ 1824` over the
inputs `|x| ≥ Q` of two kinds of finite sets: the inputs of a finite segment
without repeated inputs, and any finite set of periodic points of `T_q`.
`Precision.lean` proves the bound for every set satisfying `ShiftBound` and
shows that segments satisfy it.  This file supplies the second case: every
iterate of `T_q` is injective on its periodic points, so a finite set of
periodic points satisfies `ShiftBound` with nothing discarded.
-/
namespace ColoredCarry
open Finset

/-- `x` is a periodic point of the scalar numerator map `T_q`. -/
def ScalarPeriodic (q x : ℤ) : Prop := ∃ n : ℕ, 0 < n ∧ scalarOrbit q x n = x

/-- `scalarOrbit` is iteration of `scalarStep`. -/
theorem scalarOrbit_eq_iterate (q x : ℤ) (n : ℕ) :
    scalarOrbit q x n = (scalarStep q)^[n] x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ← ih]; rfl

/-- `ScalarPeriodic` is Mathlib's notion of a periodic point of `scalarStep q`. -/
theorem scalarPeriodic_iff_mem_periodicPts (q x : ℤ) :
    ScalarPeriodic q x ↔ x ∈ Function.periodicPts (scalarStep q) := by
  constructor
  · rintro ⟨n, hn, h⟩
    exact ⟨n, hn, by rw [Function.IsPeriodicPt, Function.IsFixedPt, ← scalarOrbit_eq_iterate, h]⟩
  · rintro ⟨n, hn, h⟩
    exact ⟨n, hn, by rw [scalarOrbit_eq_iterate]; exact h⟩

/-- A return time can be repeated. -/
theorem scalarOrbit_mul_of_return {q x : ℤ} {n : ℕ} (h : scalarOrbit q x n = x) (j : ℕ) :
    scalarOrbit q x (n * j) = x := by
  induction j with
  | zero => rfl
  | succ j ih => rw [Nat.mul_succ, ← scalarOrbit_add, ih, h]

/-- Every iterate of `T_q` is injective on the set of periodic points. -/
theorem scalarOrbit_injOn_periodic (q : ℤ) (k : ℕ) :
    Set.InjOn (fun x => scalarOrbit q x k) {x | ScalarPeriodic q x} := by
  rintro x ⟨m, hm, hx⟩ y ⟨n, hn, hy⟩ h
  have hN : k ≤ m * n * (k + 1) := by
    have h1 : 1 ≤ m * n := Nat.mul_pos hm hn
    calc k ≤ 1 * (k + 1) := by omega
      _ ≤ m * n * (k + 1) := Nat.mul_le_mul_right _ h1
  have hx' : scalarOrbit q x (m * n * (k + 1)) = x := by
    rw [mul_assoc]; exact scalarOrbit_mul_of_return hx _
  have hy' : scalarOrbit q y (m * n * (k + 1)) = y := by
    rw [mul_comm m n, mul_assoc]; exact scalarOrbit_mul_of_return hy _
  have hsplit : ∀ z : ℤ, scalarOrbit q z (m * n * (k + 1)) =
      scalarOrbit q (scalarOrbit q z k) (m * n * (k + 1) - k) := by
    intro z
    rw [scalarOrbit_add, Nat.add_sub_cancel' hN]
  have h' : scalarOrbit q x k = scalarOrbit q y k := h
  rw [← hx', ← hy', hsplit x, hsplit y, h']

/-- A finite set of periodic points satisfies `ShiftBound`, discarding nothing. -/
theorem periodic_shift {q : ℤ} {s : Finset ℤ} (hs : ∀ x ∈ s, ScalarPeriodic q x) :
    ShiftBound q s := fun k =>
  ⟨s, by simp, (scalarOrbit_injOn_periodic q k).mono (fun x hx => hs x hx)⟩

/-- `thm:sparse`, equation (tail), for a finite set of periodic points: the
reciprocals of the members of absolute value at least `Q` sum to at most
`1824`, with no cutoff on the size of the set. -/
theorem periodic_reciprocal_bound {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    (s : Finset ℤ) (hs : ∀ x ∈ s, ScalarPeriodic q x) :
    ∑ x ∈ s.filter (fun x => Q ≤ x.natAbs), (1 : ℚ) / x.natAbs ≤ 1824 :=
  reciprocal_bound hq hQ _ ((periodic_shift hs).subset (filter_subset _ _))
    (fun _ hx => (mem_filter.mp hx).2)

/-- `thm:sparse`, equation (tail), for the inputs of a finite segment without
repeated inputs, in the same filtered form. -/
theorem segment_reciprocal_bound {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    {x : ℤ} {n : ℕ} (hi : Set.InjOn (scalarOrbit q x) ↑(range n)) :
    ∑ y ∈ ((range n).image (scalarOrbit q x)).filter (fun y => Q ≤ y.natAbs),
      (1 : ℚ) / y.natAbs ≤ 1824 :=
  reciprocal_bound hq hQ _ ((segment_shift hi).subset (filter_subset _ _))
    (fun _ hy => (mem_filter.mp hy).2)

/-- The same bound written with `|x|` in the rationals, as in the manuscript. -/
theorem periodic_reciprocal_bound_abs {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    (s : Finset ℤ) (hs : ∀ x ∈ s, ScalarPeriodic q x) :
    ∑ x ∈ s.filter (fun x => (Q : ℤ) ≤ |x|), (1 : ℚ) / |(x : ℚ)| ≤ 1824 := by
  have h := periodic_reciprocal_bound hq hQ s hs
  have hf : s.filter (fun x => (Q : ℤ) ≤ |x|) = s.filter (fun x => Q ≤ x.natAbs) := by
    apply filter_congr
    intro x _
    rw [Int.abs_eq_natAbs]
    exact Int.ofNat_le
  rw [hf]
  refine le_of_eq_of_le (sum_congr rfl fun x _ => ?_) h
  rw [Nat.cast_natAbs, Int.cast_abs]

/-- Sanity check: the cycle `1 → 2 → 1` of `T_1` consists of periodic points. -/
theorem scalarPeriodic_one_two : ScalarPeriodic 1 1 ∧ ScalarPeriodic 1 2 :=
  ⟨⟨2, by decide, by decide⟩, ⟨2, by decide, by decide⟩⟩

/-- Sanity check: `4` is not a periodic point of `T_1` (its orbit enters the
cycle `1 → 2 → 1` and never returns), so `ScalarPeriodic` is a genuine
restriction. -/
theorem not_scalarPeriodic_four : ¬ ScalarPeriodic 1 4 := by
  rintro ⟨n, hn, h⟩
  have key : ∀ m : ℕ, scalarOrbit 1 4 (m + 1) = 1 ∨ scalarOrbit 1 4 (m + 1) = 2 := by
    intro m
    induction m with
    | zero => right; decide
    | succ m ih =>
      rcases ih with h1 | h2
      · right
        show scalarStep 1 (scalarOrbit 1 4 (m + 1)) = 2
        rw [h1]; decide
      · left
        show scalarStep 1 (scalarOrbit 1 4 (m + 1)) = 1
        rw [h2]; decide
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rcases key m with h1 | h2 <;> omega

#print axioms scalarOrbit_injOn_periodic
#print axioms periodic_shift
#print axioms periodic_reciprocal_bound
#print axioms periodic_reciprocal_bound_abs
#print axioms segment_reciprocal_bound
#print axioms not_scalarPeriodic_four

end ColoredCarry
