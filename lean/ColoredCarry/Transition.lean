import ColoredCarry.PrimeCuts
import Mathlib.Data.Nat.Prime.Basic

/-! Alternating walks in the input/output support of the shortened
Collatz map. Each edge follows the odd branch forward and the even
branch backward. The intervening output is shared modulo m.
This is a walk on input classes, not iteration of the scalar map. -/

namespace ColoredCarry.Transition

local notation "T" => scalarStep 1
local notation "Z" => PrimeCuts.gap 1

/-- The two input lifts can be distinct from the chosen representatives. -/
def Edge (m x y : ℤ) : Prop :=
  ∃ u v : ℤ, u%2 = 1 ∧ v%2 = 0 ∧ m ∣ x-u ∧ m ∣ T u-T v ∧ m ∣ v-y

theorem common_output (m u v : ℤ) (hu : u%2 = 1) (hv : v%2 = 0)
    (hout : m ∣ T u-T v) : m ∣ 3*u+1-v := by
  rw [show 3*u+1-v = 2*(T u-T v) by
    unfold scalarStep
    split_ifs <;> omega]
  exact dvd_mul_of_dvd_right hout _

theorem affine_edge (m x y : ℤ) (h : Edge m x y) : m ∣ 3*x+1-y := by
  obtain ⟨u,v,hu,hv,hx,hout,hy⟩ := h
  rw [show 3*x+1-y = 3*(x-u)+(3*u+1-v)+(v-y) by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_right hx _)
    (common_output m u v hu hv hout)) hy

/-- This converse uses unrestricted integer lifts. It need not hold
for a support restricted to samples from a given finite trajectory. -/
theorem edge_iff (m x y : ℤ) (hm : m%2 = 1) :
    Edge m x y ↔ m ∣ 3*x+1-y := by
  refine ⟨affine_edge m x y, ?_⟩
  intro h
  have hl : ∃ u : ℤ, u%2 = 1 ∧ m ∣ x-u := by
    by_cases hx : x%2 = 1
    · exact ⟨x,hx,by simp⟩
    · refine ⟨x+m,by omega,?_⟩
      rw [show x-(x+m) = -m by ring]
      simp
  obtain ⟨u,hu,hx⟩ := hl
  refine ⟨u,3*u+1,hu,by omega,hx,?_,?_⟩
  · have e : T u = T (3*u+1) := by
      unfold scalarStep
      split_ifs <;> omega
    simp [e]
  · rw [show 3*u+1-y = (3*x+1-y)-3*(x-u) by ring]
    exact dvd_sub h (dvd_mul_of_dvd_right hx _)

theorem gap_edge (m x y : ℤ) (h : Edge m x y) : m ∣ 3*Z x-Z y := by
  rw [show 3*Z x-Z y = 2*(3*x+1-y) by unfold PrimeCuts.gap; ring]
  exact dvd_mul_of_dvd_right (affine_edge m x y h) _

/-- A walk of k pairs uses 2k branch incidences. -/
theorem walk (m : ℤ) (x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, Edge m (x i) (x (i+1))) :
    m ∣ 3^k*Z (x 0)-Z (x k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h0 := ih (fun i hi => h i (by omega))
    have h1 := gap_edge m _ _ (h k (by omega))
    rw [show 3^(k+1)*Z (x 0)-Z (x (k+1)) =
        3*(3^k*Z (x 0)-Z (x k))+(3*Z (x k)-Z (x (k+1))) by
      rw [pow_succ]
      ring]
    exact dvd_add (dvd_mul_of_dvd_right h0 _) h1

theorem cycle (m : ℤ) (x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, Edge m (x i) (x (i+1))) (hc : m ∣ x k-x 0) :
    m ∣ (3^k-1)*Z (x 0) := by
  rw [show (3^k-1)*Z (x 0) = (3^k*Z (x 0)-Z (x k))+2*(x k-x 0) by
    unfold PrimeCuts.gap
    ring]
  exact dvd_add (walk m x k h) (dvd_mul_of_dvd_right hc _)

theorem prime_cycle (p : ℕ) (hp : p.Prime) (x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, Edge p (x i) (x (i+1))) (hc : (p:ℤ) ∣ x k-x 0) :
    (p:ℤ) ∣ (3^k-1:ℤ) ∨ (p:ℤ) ∣ Z (x 0) := by
  have hd := Int.natCast_dvd.mp (cycle p x k h hc)
  rw [Int.natAbs_mul] at hd
  rcases hp.dvd_mul.mp hd with he|he
  · exact Or.inl (Int.natCast_dvd.mpr he)
  · exact Or.inr (Int.natCast_dvd.mpr he)

/-- A blind starting class cannot move, even for composite m. -/
theorem blind_walk (m : ℤ) (x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, Edge m (x i) (x (i+1))) (hb : m ∣ Z (x 0)) :
    m ∣ x k-x 0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h0 := ih (fun i hi => h i (by omega))
    have h1 := affine_edge m _ _ (h k (by omega))
    rw [show x (k+1)-x 0 = 3*(x k-x 0)+Z (x 0)-(3*x k+1-x (k+1)) by
      unfold PrimeCuts.gap
      ring]
    exact dvd_sub (dvd_add (dvd_mul_of_dvd_right h0 _) hb) h1

/-- Any return that visits a second input class obeys the order constraint. -/
theorem nonconstant_cycle (p : ℕ) (hp : p.Prime) (x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, Edge p (x i) (x (i+1))) (hc : (p:ℤ) ∣ x k-x 0)
    (hm : ∃ i ≤ k, ¬ (p:ℤ) ∣ x i-x 0) : (p:ℤ) ∣ (3^k-1:ℤ) := by
  rcases prime_cycle p hp x k h hc with he|hb
  · exact he
  · obtain ⟨i,hi,hn⟩ := hm
    exact (hn (blind_walk p x i (fun j hj => h j (by omega)) hb)).elim

/-- Compare 01 (even then odd) with 10 (odd then even).
The intermediate states need not have the same residue. -/
def SwapEdge (m x y : ℤ) : Prop :=
  ∃ u v : ℤ, u%2 = 0 ∧ T u%2 = 1 ∧ v%2 = 1 ∧ T v%2 = 0 ∧
    m ∣ x-u ∧ m ∣ T (T u)-T (T v) ∧ m ∣ v-y

theorem twice_even (x : ℤ) (hx : x%2 = 0) : 2*T x = x := by
  unfold scalarStep
  split <;> omega

theorem twice_odd (x : ℤ) (hx : x%2 = 1) : 2*T x = 3*x+1 := by
  unfold scalarStep
  split <;> omega

theorem swap_output (m u v : ℤ) (hu : u%2 = 0) (hu' : T u%2 = 1)
    (hv : v%2 = 1) (hv' : T v%2 = 0) (hout : m ∣ T (T u)-T (T v)) :
    m ∣ 3*u+1-3*v := by
  have ha := twice_even u hu
  have hb := twice_odd (T u) hu'
  have hc := twice_odd v hv
  have hd := twice_even (T v) hv'
  rw [show 3*u+1-3*v = 4*(T (T u)-T (T v)) by omega]
  exact dvd_mul_of_dvd_right hout _

theorem swap_edge (m x y : ℤ) (h : SwapEdge m x y) : m ∣ 3*x+1-3*y := by
  obtain ⟨u,v,hu,hu',hv,hv',hx,hout,hy⟩ := h
  rw [show 3*x+1-3*y = 3*(x-u)+(3*u+1-3*v)+3*(v-y) by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_right hx _)
    (swap_output m u v hu hu' hv hv' hout)) (dvd_mul_of_dvd_right hy _)

/-- Each alternating pair translates the scaled input 3*x by one. -/
theorem swap_walk (m : ℤ) (x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, SwapEdge m (x i) (x (i+1))) :
    m ∣ 3*x 0+(k:ℤ)-3*x k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h0 := ih (fun i hi => h i (by omega))
    have h1 := swap_edge m _ _ (h k (by omega))
    rw [show 3*x 0+((k+1:ℕ):ℤ)-3*x (k+1) =
        (3*x 0+(k:ℤ)-3*x k)+(3*x k+1-3*x (k+1)) by omega]
    exact dvd_add h0 h1

/-- A return of k pairs forces m to divide k, without a prime or
coprimality assumption. This statement concerns the two chosen words. -/
theorem swap_cycle (m : ℤ) (x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, SwapEdge m (x i) (x (i+1))) (hc : m ∣ x k-x 0) :
    m ∣ (k:ℤ) := by
  have h0 := swap_walk m x k h
  have h1 := dvd_mul_of_dvd_right hc (3:ℤ)
  have he : (3*x 0+(k:ℤ)-3*x k)+3*(x k-x 0) = (k:ℤ) := by ring
  have hd := dvd_add h0 h1
  rw [he] at hd
  exact hd

theorem no_short_swap_cycle (m : ℤ) (x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, SwapEdge m (x i) (x (i+1))) (hk : 0 < k) (hm : (k:ℤ) < m) :
    ¬ m ∣ x k-x 0 := by
  intro hc
  exact (not_le_of_gt hm) (Int.le_of_dvd (by omega) (swap_cycle m x k h hc))

end ColoredCarry.Transition
