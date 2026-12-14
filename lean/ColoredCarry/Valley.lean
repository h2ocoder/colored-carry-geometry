import ColoredCarry.Symbolic
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.Linarith

/-! Exact valley arithmetic. The cyclic decomposition, logarithms and
external lower bounds are not hypotheses about the dynamics hidden in Lean. -/

namespace ColoredCarry.Valley

/-- The actual odd-even transition around 1, allowing an even output. -/
theorem pair_step {n : ℤ} (ho : n % 2 = 1) (he : scalarStep 1 n % 2 = 0) :
    4 * (scalarStep 1 (scalarStep 1 n) - 1) = 3 * (n - 1) := by
  rw [scalarStep, ite_eq_left he, scalarStep, ite_eq_right (by omega : n % 2 ≠ 0)]
  rw [scalarStep, ite_eq_right (by omega : n % 2 ≠ 0)] at he
  omega

/-- A run of u pairs 10 has an exact scaled displacement. -/
theorem pair_chain (x : ℤ) (u : ℕ)
    (ho : ∀ i < u, scalarOrbit 1 x (2*i) % 2 = 1)
    (he : ∀ i < u, scalarOrbit 1 x (2*i+1) % 2 = 0) :
    4^u * (scalarOrbit 1 x (2*u) - 1) = 3^u * (x - 1) := by
  induction u with
  | zero => simp [scalarOrbit]
  | succ u ih =>
    have h := ih (fun i hi => ho i (by omega)) (fun i hi => he i (by omega))
    have hp := pair_step (ho u (by omega)) (he u (by omega))
    rw [show 2*(u+1) = 2*u+1+1 by omega, scalarOrbit, scalarOrbit]
    rw [pow_succ, mul_assoc, hp, mul_left_comm, h, pow_succ', mul_assoc]

/-- Holds for raw displacements n-1 as well as normalized ones. -/
theorem endpoints {z y u : ℕ} (h : 4^u * y = 3^u * z) :
    ∃ t : ℕ, y = 3^u*t ∧ z = 4^u*t := by
  have hc := ((show Nat.Coprime 3 4 by decide).pow_left u).pow_right u
  have hd : 3^u ∣ 4^u*y := by rw [h]; exact Nat.dvd_mul_right _ _
  obtain ⟨t,ht⟩ := hc.dvd_of_dvd_mul_left hd
  refine ⟨t,ht,Nat.mul_left_cancel (by positivity : 0 < (3:ℕ)^u) ?_⟩
  rw [← h,ht]
  ring

theorem raw_floor {z y u : ℕ} (h : 4^u * y = 3^u * z) (hy : 0 < y) :
    3^u ≤ y := by
  obtain ⟨t,ht,_⟩ := endpoints h
  exact Nat.le_of_dvd hy ⟨t,ht⟩

/-- The flanking expansion assumptions are represented by the two residues.
The cofactor 5 modulo 6 also gives the exact 3-adic valuation. -/
theorem valley_residue {z y u : ℕ} (h : 4^u * y = 3^u * z)
    (hz : z % 3 = 2) (hy : y % 2 = 1) :
    (∃ t : ℕ, y = 3^u*t ∧ z = 4^u*t ∧ t % 6 = 5) ∧ 5*3^u ≤ y := by
  obtain ⟨t,ht,ht'⟩ := endpoints h
  rw [ht, Nat.mul_mod, Nat.pow_mod 3 u 2] at hy
  rw [ht', Nat.mul_mod, Nat.pow_mod 4 u 3] at hz
  norm_num at hy hz
  have hr : t % 6 = 5 := by omega
  refine ⟨⟨t,ht,ht',hr⟩,?_⟩
  rw [ht,mul_comm 5]
  exact Nat.mul_le_mul_left _ (by omega)

/-- Positive multiplier propagation, without division or taking logarithms. -/
theorem propagate {x y u P L : ℕ}
    (hf : L*3^u ≤ x) (hm : 3^P*x ≤ 4^P*y) :
    L*3^(u+P) ≤ 4^P*y := by
  rw [pow_add, ← mul_assoc, mul_comm]
  exact (Nat.mul_le_mul_left _ hf).trans hm

theorem propagate_next {x y z P u : ℕ}
    (h : 3^P*x ≤ 4^P*y) (h' : 3^u*y ≤ 4^u*z) :
    3^(P+u)*x ≤ 4^(P+u)*z := by
  rw [pow_add, pow_add, mul_comm (3^P), mul_assoc, mul_assoc]
  apply (Nat.mul_le_mul_left _ h).trans
  rw [mul_left_comm]
  exact Nat.mul_le_mul_left _ h'

/-- At most 18 extra halvings can be charged as 44 contracting pairs. -/
theorem extra_halvings {x y h : ℕ} (he : x = 2^h*y) (hh : h ≤ 18) :
    3^44*x ≤ 4^44*y := by
  rw [he,← mul_assoc]
  exact Nat.mul_le_mul_right _ ((Nat.mul_le_mul_left (3^44)
    (Nat.pow_le_pow_right (by decide : 0 < (2:ℕ)) hh)).trans (by decide))

/-- Geometric cost of a backwards arc, with a rational upper slope. -/
def geo (a : ℚ) : ℕ → ℚ
  | 0 => 0
  | i+1 => a * geo a i + 1

theorem arc_bound (P : ℕ → ℚ) {a T : ℚ} (ha : 0 ≤ a) (h0 : P 0 = 0)
    (n : ℕ) (hs : ∀ i < n, P (i+1) ≤ a*P i+T) :
    P n ≤ geo a n * T := by
  induction n with
  | zero => simp [geo,h0]
  | succ n ih =>
    have h := ih (fun i hi => hs i (by omega))
    apply (hs n (by omega)).trans
    rw [geo, add_mul, one_mul, mul_assoc]
    exact add_le_add (mul_le_mul_of_nonneg_left h ha) (le_refl _)

theorem geo_one (a : ℚ) : geo a 1 = 1 := by simp [geo]

theorem geo_mono {a : ℚ} (ha : 1 ≤ a) : Monotone (geo a) := by
  apply monotone_nat_of_le_succ
  intro i
  induction i with
  | zero => simp [geo]
  | succ i ih =>
    change a * geo a i + 1 ≤ a * geo a (i+1) + 1
    exact add_le_add (mul_le_mul_of_nonneg_left ih (by linarith)) (le_refl _)

/-- Among positive arc lengths of fixed total, concentrating the excess
in one arc maximizes the sum of the geometric costs. -/
theorem merge_arcs {a : ℚ} (ha : 1 ≤ a) (m n : ℕ) :
    geo a (m+1) + geo a (n+1) ≤ geo a (m+n+1) + 1 := by
  induction n with
  | zero => simp [geo_one]
  | succ n ih =>
    have h := geo_mono ha (show n+1 ≤ m+n+1 by omega)
    have hp := mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr h)
    rw [show m+n.succ+1 = m+n+1+1 by omega]
    change geo a (m+1) + (a*geo a (n+1)+1) ≤ (a*geo a (m+n+1)+1)+1
    linarith

theorem many_arcs {a : ℚ} (ha : 1 ≤ a) (extra : List ℕ) :
    (extra.map (fun e => geo a (e+1))).sum + 1 ≤
      geo a (extra.sum+1) + extra.length := by
  induction extra with
  | nil => simp [geo_one]
  | cons e es ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_add,Nat.cast_one]
    linarith [merge_arcs ha e es.sum]

#print axioms pair_chain
#print axioms valley_residue
#print axioms propagate_next
#print axioms many_arcs
/-- A positive linear form smaller than the upper neighbour's gap
requires at least the sum of the two denominators. No convergent
optimality or coprimality assumption on k,s is needed. -/
theorem bracket {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {A B : K} (hA : 0 < A) {p q r t k s : ℤ}
    (ht : 0 < t) (hq : 0 < q) (hs : 0 < s)
    (det : p*t-r*q = 1)
    (lo : (r:K)*A - t*B < 0)
    (pos : 0 < (k:K)*A - s*B)
    (hi : (k:K)*A - s*B < p*A - q*B) :
    q+t ≤ s := by
  let a := k*t-r*s
  let b := p*s-k*q
  have ha : 0 < a := by
    have hp : 0 < (t:K) * (k*A - s*B) := mul_pos (by exact_mod_cast ht) pos
    have hn : (s:K) * (r*A - t*B) < 0 := mul_neg_of_pos_of_neg (by exact_mod_cast hs) lo
    have h : (0:K) < a*A := by unfold a; push_cast; linarith
    have h' := pos_of_mul_pos_left h hA.le
    exact_mod_cast h'
  have h₁ : k = a*p+b*r := by
    calc
      k = k*(p*t-r*q) := by rw [det,mul_one]
      _ = _ := by unfold a b; ring
  have h₂ : s = a*q+b*t := by
    calc
      s = s*(p*t-r*q) := by rw [det,mul_one]
      _ = _ := by unfold a b; ring
  have hb : 0 < b := by
    by_contra! h
    have hh : (0:K) ≤ (b:K) * (r*A - t*B) :=
      mul_nonneg_of_nonpos_of_nonpos (by exact_mod_cast h) lo.le
    have hm : p*A - q*B ≤ (a:K) * (p*A - q*B) :=
      le_mul_of_one_le_left (pos.trans hi).le (by exact_mod_cast (show 1 ≤ a by omega))
    rw [h₁, h₂] at hi
    push_cast at hi
    linarith
  have hu := Int.mul_le_mul_of_nonneg_right (by omega : 1 ≤ a) hq.le
  have hv := Int.mul_le_mul_of_nonneg_right (by omega : 1 ≤ b) ht.le
  omega

#print axioms bracket

end ColoredCarry.Valley
