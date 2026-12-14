import ColoredCarry.Precision
import Mathlib.Tactic.Linarith

/-! Uniform distortion for a nonrepeating finite scalar segment.
The clamped height keeps the estimate valid even at zero. -/
namespace ColoredCarry
open Finset

def W (q x : ℤ) := max q.natAbs x.natAbs
def cost (q x : ℤ) : ℚ := (q.natAbs : ℚ) / W q x

theorem cost_range {q : ℤ} (hq : q % 2 = 1) (x : ℤ) :
    0 ≤ cost q x ∧ cost q x ≤ 1 := by
  have hp : 0 < W q x := by unfold W; omega
  unfold cost
  refine ⟨by positivity, (div_le_iff₀ (by positivity)).mpr ?_⟩
  rw [one_mul]
  exact_mod_cast (le_max_left q.natAbs x.natAbs)

theorem cost_sum {q x : ℤ} (hq : q % 2 = 1) {n : ℕ}
    (hi : Set.InjOn (scalarOrbit q x) ↑(range n)) :
    ∑ i ∈ range n, cost q (scalarOrbit q x i) ≤ 1826 * (q.natAbs:ℚ) := by
  let s := (range n).image (scalarOrbit q x)
  let p := fun y : ℤ => q.natAbs ≤ y.natAbs
  have h₁ : ∑ y ∈ s.filter p, cost q y ≤ (q.natAbs:ℚ)*1824 := by
    have hr := reciprocal_bound hq (le_refl _) (s.filter p)
      ((segment_shift hi).subset (filter_subset _ _)) (fun _ hy => (mem_filter.mp hy).2)
    apply le_trans _ (mul_le_mul_of_nonneg_left hr (by positivity : 0 ≤ (q.natAbs:ℚ)))
    rw [mul_sum]
    apply le_of_eq
    apply sum_congr rfl
    intro y hy
    have hp : q.natAbs ≤ y.natAbs := (mem_filter.mp hy).2
    simp [cost, W, max_eq_right hp, div_eq_mul_inv]
  let t := s.filter (fun y => ¬p y)
  have hc : #t ≤ 2*q.natAbs := by
    have hh : #t ≤ 2*(q.natAbs:ℤ).toNat := by
      apply interval_card (f := id) (by omega)
      · intro y hy
        have h : ¬q.natAbs ≤ y.natAbs := (mem_filter.mp hy).2
        change _ ≤ y ∧ y < _
        omega
      · exact Set.injOn_id _
    simpa only [Int.toNat_natCast] using hh
  have h₂ : ∑ y ∈ t, cost q y ≤ 2*(q.natAbs:ℚ) := by
    calc
      _ ≤ ∑ _y ∈ t, (1:ℚ) := sum_le_sum (fun y _ => (cost_range hq y).2)
      _ = (#t:ℚ) := by simp
      _ ≤ _ := by exact_mod_cast hc
  rw [← sum_image hi, ← sum_filter_add_sum_filter_not s p]
  apply (add_le_add h₁ h₂).trans_eq
  ring

/-- Elementary replacement for exp on finite products. Each time the
fractional part exceeds 1 we double the scale and halve the excess. -/
theorem dyadic_product (t : ℕ → ℚ) (ht : ∀ i, 0 ≤ t i ∧ t i ≤ 1) (n : ℕ) :
    ∃ k : ℕ, ∃ r : ℚ, 0 ≤ r ∧ r ≤ 1 ∧
      k + r ≤ 2 * ∑ i ∈ range n, t i ∧
      ∏ i ∈ range n, (1+t i) ≤ 2^k * (1+r) := by
  induction n with
  | zero => exact ⟨0,0,by simp⟩
  | succ n ih =>
    obtain ⟨k,r,hr,hr',hb,hp⟩ := ih
    obtain ⟨ha,ha'⟩ := ht n
    rw [sum_range_succ, prod_range_succ]
    have he := (mul_le_mul_of_nonneg_right hp (show 0 ≤ 1+t n by linarith)).trans
      (show (2:ℚ)^k*(1+r)*(1+t n) ≤ 2^k*(1+(r+2*t n)) by
        rw [mul_assoc]
        exact mul_le_mul_of_nonneg_left (by nlinarith) (by positivity))
    by_cases h : r+2*t n ≤ 1
    · exact ⟨k,r+2*t n,by linarith,h,by linarith,he⟩
    · refine ⟨k+1,(r+2*t n-1)/2,by linarith,by linarith,?_,?_⟩
      · rw [Nat.cast_add,Nat.cast_one]; linarith
      · apply he.trans_eq
        rw [pow_succ]; ring

theorem correction_bound {q x : ℤ} (hq : q % 2 = 1) {n : ℕ}
    (hi : Set.InjOn (scalarOrbit q x) ↑(range n)) :
    ∏ i ∈ range n, (1 + cost q (scalarOrbit q x i)) ≤ (2:ℚ)^(3652*q.natAbs+1) := by
  obtain ⟨k,r,hr,hr',hb,hp⟩ := dyadic_product (fun i => cost q (scalarOrbit q x i))
    (fun i => cost_range hq _) n
  have hk : (k:ℚ) ≤ 3652 * (q.natAbs:ℚ) := by linarith [cost_sum hq hi]
  have hn : k ≤ 3652 * q.natAbs := by exact_mod_cast hk
  calc
    _ ≤ _ := hp
    _ ≤ (2:ℚ)^k*2 := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    _ ≤ _ := by
      rw [← pow_succ]
      exact pow_le_pow_right₀ (by decide) (by omega)

theorem W_step {q : ℤ} (hq : q % 2 = 1) (x : ℤ) :
    2 * (W q (scalarStep q x) : ℚ) ≤
      3^(if x % 2 = 0 then 0 else 1 : ℕ) * (W q x : ℚ) * (1 + cost q x) := by
  let m := (3:ℕ)^(if x % 2 = 0 then 0 else 1 : ℕ)
  have hs : 2 * W q (scalarStep q x) ≤ m * W q x + q.natAbs := by
    unfold m W
    split
    next h => simp only [pow_zero,one_mul]; have := even_height (q := q) h; omega
    next h =>
      simp only [pow_one]
      have := odd_height hq (show x % 2 = 1 by omega)
      omega
  have hw : 0 < W q x := by unfold W; omega
  have hm : 1 ≤ (m:ℚ) := by exact_mod_cast (show 1 ≤ m by unfold m; split <;> decide)
  calc
    _ ≤ (m:ℚ) * W q x + q.natAbs := by exact_mod_cast hs
    _ ≤ (m:ℚ) * W q x + (m:ℚ) * q.natAbs :=
      add_le_add (le_refl _) (le_mul_of_one_le_left (by positivity) hm)
    _ = _ := by unfold m cost; push_cast; field_simp

theorem scalar_distortion {q x : ℤ} (hq : q % 2 = 1) {n : ℕ}
    (hi : Set.InjOn (scalarOrbit q x) ↑(range n)) :
    2^n * W q (scalarOrbit q x n) ≤
      3^visits q x n * W q x * 2^(3652*q.natAbs+1) := by
  have hb (k : ℕ) :
      (2:ℚ)^k * W q (scalarOrbit q x k) ≤
      3^visits q x k * W q x * ∏ i ∈ range k, (1+cost q (scalarOrbit q x i)) := by
    induction k with
    | zero => simp [scalarOrbit,visits]
    | succ k ih =>
      let m := (3:ℚ)^(if scalarOrbit q x k % 2 = 0 then 0 else 1 : ℕ)
      have ht := (cost_range hq (scalarOrbit q x k)).1
      have hm : 0 ≤ m := by unfold m; positivity
      rw [pow_succ, scalarOrbit, mul_assoc, visits, pow_add, prod_range_succ]
      apply (mul_le_mul_of_nonneg_left (W_step hq (scalarOrbit q x k))
        (by positivity : 0 ≤ (2:ℚ)^k)).trans
      have he := mul_le_mul_of_nonneg_right ih
        (by positivity : 0 ≤ m * (1+cost q (scalarOrbit q x k)))
      unfold m at he
      convert he using 1 <;> ring
  have hr := (hb n).trans (mul_le_mul_of_nonneg_left (correction_bound hq hi) (by positivity))
  exact_mod_cast hr

/-- A constant independent of length multiplies the homogeneous contraction. -/
theorem uniform_complement {q r x y : ℤ} (hq : q % 2 = 1) (hr : r % 2 = 1) {n : ℕ}
    (hx : Set.InjOn (scalarOrbit q x) ↑(range n))
    (hy : Set.InjOn (scalarOrbit r y) ↑(range n))
    (hp : ∀ i < n, scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2) :
    4^n * (W q (scalarOrbit q x n) * W r (scalarOrbit r y n)) ≤
      3^n * (W q x * W r y) * 2^(3652*(q.natAbs+r.natAbs)+2) := by
  have he : visits q x n + visits r y n = n := by
    clear hx hy
    induction n with
    | zero => rfl
    | succ n ih =>
      have h := ih (fun i hi => hp i (by omega))
      have h' := hp n (by omega)
      rw [visits, visits]
      split <;> split <;> omega
  calc
    _ = (2^n*W q (scalarOrbit q x n)) * (2^n*W r (scalarOrbit r y n)) := by
      rw [show (4:ℕ) = 2*2 by decide, mul_pow]
      ring
    _ ≤ _ := Nat.mul_le_mul (scalar_distortion hq hx) (scalar_distortion hr hy)
    _ = _ := by
      rw [show 3652*(q.natAbs+r.natAbs)+2 = (3652*q.natAbs+1)+(3652*r.natAbs+1) by omega,
        pow_add, show 3^n = 3^visits q x n * 3^visits r y n by rw [← pow_add, he]]
      ring

/-- Nonrepetition forces the homogeneous multiplier to tend to infinity,
even at the critical lower odd density. -/
theorem scalar_escape_multiplier {q x : ℤ} (hq : q % 2 = 1)
    (h : ¬ScalarEventuallyPeriodic q x) (C : ℕ) :
    ∃ N : ℕ, ∀ n ≥ N, C * 2^n < 3^visits q x n := by
  let B := W q x * 2^(3652*q.natAbs+1)
  have hi : Function.Injective (scalarOrbit q x) := by
    intro i j he
    rcases lt_trichotomy i j with hl | hl | hl
    · exact False.elim (h ⟨i,j,hl,he⟩)
    · exact hl
    · exact False.elim (h ⟨j,i,hl,he.symm⟩)
  obtain ⟨N,hN⟩ := scalar_escape h (C*B)
  refine ⟨N,fun n hn => ?_⟩
  have hw : C*B < W q (scalarOrbit q x n) := (hN n hn).trans_le (le_max_right _ _)
  apply Nat.lt_of_mul_lt_mul_right (a := B)
  calc
    C*2^n*B = 2^n*(C*B) := by ring
    _ < 2^n*W q (scalarOrbit q x n) := Nat.mul_lt_mul_of_pos_left hw (by positivity)
    _ ≤ _ := scalar_distortion hq (hi.injOn (s := ↑(range n)))
    _ = _ := by unfold B; ring

theorem line_uniform {a q r x y : ℤ} {m L : ℕ}
    (ha : 0 < a) (hq : q % 2 = 1) (hr : r % 2 = 1) (hm : m ≤ L)
    (hgap : (UOrbit a m - a).natAbs < 2^(L-m))
    (hx : ∀ i < L, scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i < L, scalarOrbit r y i % 2 ≠ UOrbit a i % 2) :
    4^m * (q.natAbs*r.natAbs) ≤
      3^m * (W q x * W r y) * 2^(3652*(q.natAbs+r.natAbs)+2) := by
  have hInj (d z : ℤ)
      (hp : ∀ i j, i < L → j < L → scalarOrbit d z i % 2 = scalarOrbit d z j % 2 →
        UOrbit a i % 2 = UOrbit a j % 2) :
      Set.InjOn (scalarOrbit d z) ↑(range m) := by
    intro i hi j hj he
    have hi' := mem_range.mp hi
    have hj' := mem_range.mp hj
    rcases lt_trichotomy i j with h | h | h
    · exact False.elim (line_prefix_no_repeat ha hm hgap hp i j h hj'.le he)
    · exact h
    · exact False.elim (line_prefix_no_repeat ha hm hgap hp j i h hi'.le he.symm)
  have h₁ := hInj q x (by intro i j hi hj; rw [hx i hi,hx j hj]; exact id)
  have h₂ := hInj r y (by
    intro i j hi hj he
    have h := hy i hi
    have h' := hy j hj
    omega)
  apply le_trans _ (uniform_complement hq hr h₁ h₂ (by
    intro i hi
    have hl := hi.trans_le hm
    rw [hx i hl]
    exact (hy i hl).symm))
  exact Nat.mul_le_mul_left _ (Nat.mul_le_mul (le_max_left _ _) (le_max_left _ _))

#print axioms scalar_distortion
#print axioms uniform_complement
#print axioms scalar_escape_multiplier
#print axioms line_uniform

end ColoredCarry
