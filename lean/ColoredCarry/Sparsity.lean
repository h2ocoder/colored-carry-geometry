import ColoredCarry.Parity
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! A uniform counting bound on sets on which an iterate is injective.
No density assumption on any individual parity sequence is used. -/

namespace ColoredCarry
open Finset

/-- Two starting numerators with the same k parity bits agree modulo 2^k. -/
theorem scalar_prefix_dvd {q : ℤ} (hq : q % 2 = 1) (x y : ℤ) (k : ℕ)
    (hp : ∀ t < k, scalarOrbit q x t % 2 = scalarOrbit q y t % 2) :
    (2:ℤ)^k ∣ x-y := by
  have hd : ∀ n t : ℕ, n+t ≤ k →
      2^n ∣ (scalarOrbit q x t - scalarOrbit q y t).natAbs := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro t ht
      have h : 2^(n+1) ∣ (2 * (scalarOrbit q x (t+1) - scalarOrbit q y (t+1))).natAbs := by
        rw [pow_succ', Int.natAbs_mul]
        exact Nat.mul_dvd_mul_left 2 (ih (t+1) (by omega))
      have he := hp t (by omega)
      have heq : 2 * (scalarOrbit q x (t+1) - scalarOrbit q y (t+1)) =
          scalarOrbit q x t - scalarOrbit q y t ∨
          2 * (scalarOrbit q x (t+1) - scalarOrbit q y (t+1)) =
          3 * (scalarOrbit q x t - scalarOrbit q y t) := by
        rw [scalarOrbit, scalarOrbit]
        unfold scalarStep
        split <;> split <;> omega
      rcases heq with he' | he'
      · rwa [he'] at h
      · rw [he', Int.natAbs_mul] at h
        exact ((show Nat.Coprime 2 3 by decide).pow_left (n+1)).dvd_of_dvd_mul_left h
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow]
  exact hd k 0 (by omega)

def visits (q x : ℤ) : ℕ → ℕ
  | 0 => 0
  | k+1 => visits q x k + if scalarOrbit q x k % 2 = 0 then 0 else 1

theorem visits_le (q x : ℤ) (k : ℕ) : visits q x k ≤ k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih => rw [visits]; split <;> omega

/-- Weight 2 per even step and 3 per odd step. -/
def mass (q : ℤ) (k : ℕ) (x : ℤ) := 3^visits q x k * 2^(k-visits q x k)

theorem mass_succ (q : ℤ) (k : ℕ) (x : ℤ) :
    mass q (k+1) x = (if scalarOrbit q x k % 2 = 0 then 2 else 3) * mass q k x := by
  have h := visits_le q x k
  unfold mass
  rw [visits]
  split
  · rw [Nat.add_zero, show k+1-visits q x k = k-visits q x k + 1 by omega, pow_succ]
    ring
  · rw [Nat.add_sub_add_right, pow_succ]
    ring

/-- A prefix tree with at most b starts at every leaf has mass at most b*5^k. -/
theorem tree_mass (q : ℤ) (b k : ℕ) (s : Finset ℤ)
    (hleaf : ∀ t : Finset ℤ, t ⊆ s →
      (∀ x ∈ t, ∀ y ∈ t, ∀ i < k, scalarOrbit q x i % 2 = scalarOrbit q y i % 2) →
      #t ≤ b) :
    ∑ x ∈ s, mass q k x ≤ b * 5^k := by
  induction k generalizing s with
  | zero => simpa [mass, visits] using hleaf s (Subset.refl _) (by intros; omega)
  | succ k ih =>
    let p := fun x => scalarOrbit q x k % 2 = 0
    have partial_bound (r : ℤ → Prop) [DecidablePred r]
        (hr : ∀ x y, r x → r y → scalarOrbit q x k % 2 = scalarOrbit q y k % 2) :
        ∑ x ∈ s.filter r, mass q k x ≤ b * 5^k := by
      apply ih
      intro t ht h
      apply hleaf t (ht.trans (filter_subset _ _))
      intro x hx y hy i hi
      by_cases he : i = k
      · subst i
        exact hr x y (mem_filter.mp (ht hx)).2 (mem_filter.mp (ht hy)).2
      · exact h x hx y hy i (by omega)
    have heven := partial_bound p (by unfold p; intros; omega)
    have hodd := partial_bound (fun x => ¬p x) (by unfold p; intros; omega)
    rw [← sum_filter_add_sum_filter_not s p (mass q (k+1)), pow_succ, ← mul_assoc]
    have hpart (r : ℤ → Prop) [DecidablePred r] (a : ℕ)
        (hr : ∀ x, r x → (if p x then 2 else 3) = a) :
        ∑ x ∈ s.filter r, mass q (k+1) x = a * ∑ x ∈ s.filter r, mass q k x := by
      rw [mul_sum]
      apply sum_congr rfl
      intro x hx
      rw [mass_succ, ← hr x (mem_filter.mp hx).2]
    rw [hpart p 2 (by intro x hx; exact ite_eq_left hx),
        hpart (fun x => ¬p x) 3 (by intro x hx; exact ite_eq_right hx)]
    omega

theorem interval_card {s : Finset ℤ} {f : ℤ → ℤ} {M : ℤ} (hM : 0 ≤ M)
    (hb : ∀ x ∈ s, -M ≤ f x ∧ f x < M)
    (hi : Set.InjOn f ↑s) : #s ≤ 2*M.toNat := by
  have hc : #s ≤ #(Ico (-M) M) :=
    card_le_card_of_injOn f (fun x hx => mem_Ico.mpr (hb x hx)) hi
  rw [Int.card_Ico] at hc
  omega

theorem box_mass {q : ℤ} (hq : q % 2 = 1) (Q k : ℕ) (s : Finset ℤ)
    (hb : ∀ x ∈ s, x.natAbs < Q * 2^k) :
    ∑ x ∈ s, mass q k x ≤ 2*Q * 5^k := by
  apply tree_mass
  intro t ht he
  have hp : (0:ℤ) < 2^k := by positivity
  have hc : #t ≤ 2*(Q:ℤ).toNat := by
    apply interval_card (f := fun x => x / 2^k) (by omega)
    · intro x hx
      have ha : (x.natAbs:ℤ) < (Q:ℤ) * 2^k := by exact_mod_cast hb x (ht hx)
      refine ⟨(Int.le_ediv_iff_mul_le hp).mpr ?_, (Int.ediv_lt_iff_lt_mul hp).mpr ?_⟩
      · rw [neg_mul]; omega
      · omega
    · intro x hx y hy hh
      have hd := scalar_prefix_dvd hq x y k (he x hx y hy)
      have hz := Int.sub_ediv_of_dvd_sub hd
      change x / 2^k = y / 2^k at hh
      rw [hh, sub_self] at hz
      have hm := Int.ediv_mul_cancel hd
      rw [hz, zero_mul] at hm
      omega
  simpa using hc

theorem scalar_affine_bound {q : ℤ} (hq : q % 2 = 1) (x : ℤ) (k : ℕ) :
    2^k * (scalarOrbit q x k).natAbs + q.natAbs ≤
      3^visits q x k * (x.natAbs + 2^k * q.natAbs) := by
  induction k with
  | zero => simp [scalarOrbit,visits]
  | succ k ih =>
    have hm : 2^k * q.natAbs ≤ 3^visits q x k * (2^k * q.natAbs) :=
      Nat.le_mul_of_pos_left _ (by positivity)
    rw [scalarOrbit, visits, pow_succ, mul_assoc]
    split
    next he =>
      rw [even_height he, Nat.add_zero]
      apply ih.trans
      apply Nat.mul_le_mul_left
      rw [mul_right_comm]
      omega
    next ho =>
      have h := Nat.mul_le_mul_left (2^k) (odd_height hq
        (show scalarOrbit q x k % 2 = 1 by omega))
      rw [pow_succ]
      calc
        _ ≤ 2^k * (3*(scalarOrbit q x k).natAbs+q.natAbs)+q.natAbs :=
          Nat.add_le_add_right h _
        _ ≤ 3 * (2^k * (scalarOrbit q x k).natAbs + q.natAbs) + 2^k*q.natAbs := by
          rw [mul_add, ← mul_assoc, mul_comm (2^k) 3, mul_assoc]
          omega
        _ ≤ 3 * (3^visits q x k * (x.natAbs + 2^k * q.natAbs)) +
              3 * (3^visits q x k * (2^k*q.natAbs)) := by omega
        _ = _ := by ring

theorem light_endpoint {q x : ℤ} {Q h : ℕ} (hq : q % 2 = 1)
    (hQ : q.natAbs ≤ Q) (hx : x.natAbs < Q*32^h)
    (hs : visits q x (5*h) ≤ 3*h) :
    (scalarOrbit q x (5*h)).natAbs < 2*Q*27^h := by
  have ha := scalar_affine_bound hq x (5*h)
  rw [pow_mul, show (2:ℕ)^5 = 32 by decide] at ha
  have hp := Nat.pow_le_pow_right (by decide : (3:ℕ)>0) hs
  rw [pow_mul, show (3:ℕ)^3 = 27 by decide] at hp
  apply Nat.lt_of_mul_lt_mul_left (a := 32^h)
  calc
    _ ≤ _ := (Nat.le_add_right _ _).trans ha
    _ ≤ 27^h * (x.natAbs + 32^h*q.natAbs) := Nat.mul_le_mul_right _ hp
    _ < 27^h * (Q*32^h + 32^h*Q) :=
      Nat.mul_lt_mul_of_pos_left (Nat.add_lt_add_of_lt_of_le hx (Nat.mul_le_mul_left _ hQ))
        (by positivity)
    _ = _ := by ring

theorem heavy_mass (q x : ℤ) (h : ℕ) (hs : 3*h ≤ visits q x (5*h)) :
    108^h ≤ mass q (5*h) x := by
  let d := visits q x (5*h) - 3*h
  let e := 5*h - visits q x (5*h)
  have hv := visits_le q x (5*h)
  calc
    108^h = 3^(3*h) * 2^(2*h) := by rw [pow_mul,pow_mul,← mul_pow]; rfl
    _ = 3^(3*h) * 2^d * 2^e := by
      rw [mul_assoc, ← pow_add, show d+e = 2*h by unfold d e; omega]
    _ ≤ 3^(3*h) * 3^d * 2^e :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) _))
    _ = _ := by rw [← pow_add, show 3*h+d = visits q x (5*h) by unfold d; omega]; rfl

/-- Power saving for any set of small starts with pairwise distinct endpoints.
This includes arbitrary subsets of cycles and of a nonrepeating trajectory. -/
theorem scalar_sparse {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    (h : ℕ) (s : Finset ℤ) (hb : ∀ x ∈ s, x.natAbs < Q*32^h)
    (hi : Set.InjOn (fun x => scalarOrbit q x (5*h)) ↑s) :
    #s ≤ 4*Q*27^h + 2*Q*29^h := by
  let p := fun x => visits q x (5*h) ≤ 3*h
  rw [← card_filter_add_card_filter_not p]
  apply Nat.add_le_add
  · have hc : #(s.filter p) ≤ 2*((2*Q*27^h:ℕ):ℤ).toNat := by
      apply interval_card (f := fun x => scalarOrbit q x (5*h)) (by omega)
      · intro x hx
        obtain ⟨hx',hp⟩ := mem_filter.mp hx
        have hh := light_endpoint hq hQ (hb x hx') hp
        omega
      · exact hi.mono (fun _ hx => (mem_filter.mp hx).1)
    rw [Int.toNat_natCast] at hc
    exact hc.trans_eq (by ring)
  · have hm := box_mass hq Q (5*h) s (by rw [pow_mul]; exact hb)
    let t := s.filter (fun x => ¬ p x)
    apply Nat.le_of_mul_le_mul_right (c := 108^h) _ (by positivity)
    calc
      #t * 108^h = ∑ _x ∈ t, 108^h := by simp
      _ ≤ ∑ x ∈ t, mass q (5*h) x := by
        apply sum_le_sum
        intro x hx
        exact heavy_mass q x h (Nat.le_of_not_ge (mem_filter.mp hx).2)
      _ ≤ ∑ x ∈ s, mass q (5*h) x := sum_le_sum_of_subset (filter_subset _ _)
      _ ≤ 2*Q * 5^(5*h) := hm
      _ ≤ 2*Q*29^h * 108^h := by
        rw [pow_mul, mul_assoc (2*Q), ← mul_pow]
        exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) _)

#print axioms scalar_sparse

end ColoredCarry
