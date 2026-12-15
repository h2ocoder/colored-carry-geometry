import ColoredCarry.DualSum
import Mathlib.Algebra.CharP.Lemmas

/-! Local arithmetic in the proof of distinct sums in a narrow cycle.
The normalization has odd states and digit corrections 1 or 3.
The geometric return gaps and the entropy bound are separate arguments. -/
namespace ColoredCarry.OrderedSums

/-- A deterministic step cannot erase a required power of two. -/
theorem reverse_power (x y b : ℤ) (j : ℕ) (hb : b = 1 ∨ b = 3)
    (h : 2 * y = b * x) (hy : (2:ℤ)^j ∣ y) : (2:ℤ)^(j+1) ∣ x := by
  have hy' : (2:ℤ)^(j+1) ∣ b * x := by
    rw [← h, pow_succ, mul_comm ((2:ℤ)^j)]
    exact mul_dvd_mul_left 2 hy
  rcases hb with hb | hb
  · simpa [hb] using hy'
  · rw [hb] at hy'
    have hr : ∃ a c : ℤ, 3*a + 2^(j+1)*c = 1 := by
      clear hy' hy h
      induction j with
      | zero => exact ⟨1, -1, by norm_num⟩
      | succ j ih =>
        obtain ⟨a,c,hac⟩ := ih
        exact ⟨a + 2^(j+1)*c, -c, by rw [pow_succ _ (j+1)]; exact Eq.trans (by ring : _ = 3*a + 2^(j+1)*c) hac⟩
    obtain ⟨a,c,hac⟩ := hr
    obtain ⟨z,hz⟩ := hy'
    refine ⟨a*z + c*x, ?_⟩
    calc
      x = (3*a + 2^(j+1)*c)*x := by rw [hac, one_mul]
      _ = a*(3*x) + 2^(j+1)*(c*x) := by ring
      _ = _ := by rw [hz]; ring

/-- Odd outputs forbid a tie splitting into different digits. -/
theorem no_split (x y m u v : ℤ)
    (hx : x % 2 = 1) (hy : y % 2 = 1)
    (hu : u = 1 ∨ u = 3) (hv : v = 1 ∨ v = 3)
    (h : 2*x = m + u) (g : 2*y = m + v) :
    x = y ∧ u = v := by omega

theorem keep_order (x y x' y' m u v : ℤ)
    (hx : x % 2 = 1) (hy : y % 2 = 1) (hxy : x < y)
    (hm : m = 1 ∨ m = 3) (hu : u = 1 ∨ u = 3) (hv : v = 1 ∨ v = 3)
    (h : 2*x' = m*x + u) (g : 2*y' = m*y + v) (hne : x' ≠ y') :
    x' < y' := by
  rcases hm with rfl | rfl <;> omega

/-- At most four summands, with a gap of two followed by at least three. -/
theorem four_reset (a b : ℤ) (ha : -4 ≤ a ∧ a ≤ 4)
    (h : -16 ≤ 4*b-3*a ∧ 4*b-3*a ≤ 16) (hb : 8 ∣ b) :
    b = 0 := by omega

/-- The consecutive gap pattern 2,3,3,at least 5 cannot carry a
difference past the fourth variable position, for at most seven summands. -/
theorem seven_reset (a b c d : ℤ) (ha : -7 ≤ a ∧ a ≤ 7)
    (h1 : -28 ≤ 4*b-3*a ∧ 4*b-3*a ≤ 28)
    (h2 : -56 ≤ 8*c-9*b ∧ 8*c-9*b ≤ 56)
    (h3 : -56 ≤ 8*d-9*c ∧ 8*d-9*c ≤ 56)
    (da : 4 ∣ a) (db : 8 ∣ b) (dc : 8 ∣ c) (dd : 32 ∣ d) :
    (-4 ≤ a ∧ a ≤ 4) ∧ (-8 ≤ b ∧ b ≤ 8) ∧ (-16 ≤ c ∧ c ≤ 16) ∧ d = 0 := by
  omega

/-- A one-step gap followed by gaps of two and three resets three terms. -/
theorem adjacent_three_reset (a b c : ℤ)
    (ha : -3 ≤ a ∧ a ≤ 3)
    (hb : -6 ≤ 2*b-3*a ∧ 2*b-3*a ≤ 6)
    (hc : -12 ≤ 4*c-3*b ∧ 4*c-3*b ≤ 12)
    (da : 2 ∣ a) (db : 4 ∣ b) (dc : 8 ∣ c) :
    (-2 ≤ a ∧ a ≤ 2) ∧ (-4 ≤ b ∧ b ≤ 4) ∧ c = 0 := by omega

/-- One reverse step in each phase interval. The previous difference
is 2^gap times s. -/
theorem reverse_four_bounds (s y e : ℤ) (he : -4 ≤ e ∧ e ≤ 4) :
    (y = 3*s+e → -48 ≤ y → y ≤ 48 → -34 ≤ 2*s ∧ 2*s ≤ 34) ∧
    (y = 9*s+e → -40 ≤ y → y ≤ 40 → -32 ≤ 8*s ∧ 8*s ≤ 32) ∧
    (y = 9*s+e → -48 ≤ y → y ≤ 48 → -40 ≤ 8*s ∧ 8*s ≤ 40) ∧
    (y = 3*s+e → -34 ≤ y → y ≤ 34 → -48 ≤ 4*s ∧ 4*s ≤ 48) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-- Two steps before a lone correction at the minimum. -/
theorem minimum_exposure (x y e : ℤ) (hy : 2 ∣ y)
    (he : e = 1 ∨ e = -1) (h : 4*y = 3*x + 4*e) : x % 8 = 4 := by
  rcases he with hpos | hneg <;> omega

#print axioms adjacent_three_reset
#print axioms reverse_four_bounds
#print axioms minimum_exposure

#print axioms reverse_power
#print axioms no_split
#print axioms keep_order
#print axioms four_reset
#print axioms seven_reset

/-- A first nonzero difference for three sums needs a variable digit.
If the following time is forced, the next difference would be odd. -/
theorem isolated_three_reset (a b m : ℤ) (ha : -3 ≤ a ∧ a ≤ 3)
    (hm : m = 1 ∨ m = 3) (h : 2*b = m*a) (hb : 2 ∣ b) :
    a = 0 := by
  rcases hm with rfl | rfl <;> omega

/-- P records the two triples of offsets, with multiplicity. -/
def shiftDifference {R : Type*} [CommRing R] (X : R) (a b c d e f : ℕ) : R :=
  (X^a + X^b + X^c) - (X^d + X^e + X^f)

/-- A finite shift relation can be dilated by a prime. For the application,
take X to be the polynomial variable over the prime field and L the additive
functional reading the parity bit at each monomial. Only shifts up to
(p-1)*D must satisfy the original relation. -/
theorem prime_shift {R : Type*} [CommRing R] (p : ℕ) [Fact p.Prime] [CharP R p]
    {M : Type*} [AddCommGroup M] (L : R →+ M) (X : R)
    (a b c d e f D : ℕ)
    (ha : a ≤ D) (hb : b ≤ D) (hc : c ≤ D) (hd : d ≤ D) (he : e ≤ D) (hf : f ≤ D)
    (h : ∀ t : ℕ, t ≤ (p-1)*D →
      L (X^t * shiftDifference X a b c d e f) = 0) :
    L (shiftDifference X (a*p) (b*p) (c*p) (d*p) (e*p) (f*p)) = 0 := by
  let P := shiftDifference X a b c d e f
  have iter : ∀ k t : ℕ, t+k*D ≤ (p-1)*D → L (X^t * P^(k+1)) = 0 := by
    intro k
    induction k with
    | zero =>
      intro t ht
      simpa only [zero_add, pow_one] using h t (by simpa using ht)
    | succ k ih =>
      intro t ht
      rw [Nat.succ_mul] at ht
      have step (j : ℕ) (hj : j ≤ D) : L (X^t * P^(k+1) * X^j) = 0 := by
        rw [mul_right_comm, ← pow_add]
        exact ih (t+j) (by omega)
      rw [pow_succ P (k+1), ← mul_assoc]
      change L (X^t * P^(k+1) * ((X^a + X^b + X^c) - (X^d + X^e + X^f))) = 0
      rw [mul_sub, mul_add, mul_add, mul_add, mul_add]
      simp only [map_sub, map_add, step a ha, step b hb, step c hc, step d hd,
        step e he, step f hf, add_zero, sub_self]
  have hp : 0 < p := (Fact.out : p.Prime).pos
  have hz := iter (p-1) 0 (by simp)
  rw [Nat.sub_add_cancel hp, pow_zero, one_mul] at hz
  unfold P shiftDifference at hz
  rw [sub_pow_char, add_pow_char, add_pow_char, add_pow_char, add_pow_char] at hz
  simpa only [shiftDifference, pow_mul] using hz

/-- Lifting the modular conclusion for counts up to B, including B = 28. -/
theorem lift_count (a b p B : ℤ) (ha : 0 ≤ a ∧ a ≤ B) (hb : 0 ≤ b ∧ b ≤ B)
    (hp : B < p) (h : p ∣ a-b) : a = b := by
  obtain ⟨k,hk⟩ := h
  rcases lt_trichotomy k 0 with hn | hz | hp'
  · have hm := mul_le_mul_of_nonneg_left (show k ≤ -1 by omega) (show 0 ≤ p by omega)
    rw [mul_neg_one] at hm
    omega
  · rw [hz, mul_zero] at hk
    omega
  · have hm := mul_le_mul_of_nonneg_left (show 1 ≤ k by omega) (show 0 ≤ p by omega)
    rw [mul_one] at hm
    omega

#print axioms isolated_three_reset
#print axioms prime_shift
#print axioms lift_count

/-- A four-term split across a two-step gap has an invariant weighted count.
The following gap of three forces the terminal difference to be zero. -/
theorem weighted_pair (a b u v : ℤ) (ha : a = -u)
    (hu : -4 ≤ u ∧ u ≤ 4) (hv : -4 ≤ v ∧ v ≤ 4)
    (h : 4*b = 3*a - 4*v) (hb : 8 ∣ b) :
    b = 0 ∧ 3*u + 4*v = 0 ∧ (u = 0 ↔ v = 0) := by omega

/-- The shifts tested in the weighted argument are just sums of k offsets
from the support. Repetition of an offset is permitted. -/
def offsetSum (J : List ℕ) : ℕ → ℕ → Prop
  | 0, t => t = 0
  | k+1, t => ∃ j ∈ J, ∃ s, offsetSum J k s ∧ t = s+j

def shiftSum {R : Type*} [CommRing R] (X : R) : List ℕ → R
  | [] => 0
  | i :: is => X^i + shiftSum X is

theorem shiftSum_vanish {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M]
    (L : R →+ M) (X A : R) (J : List ℕ) (h : ∀ i ∈ J, L (A * X^i) = 0) :
    L (A * shiftSum X J) = 0 := by
  induction J with
  | nil => simp [shiftSum]
  | cons j js ih =>
    rw [shiftSum, mul_add, map_add, h j (by simp), zero_add]
    exact ih (fun i hi => h i (by simp [hi]))

theorem shiftSum_frobenius {R : Type*} [CommRing R] (p : ℕ) [Fact p.Prime]
    [CharP R p] (X : R) (J : List ℕ) :
    (shiftSum X J)^p = shiftSum X (J.map (fun i => i*p)) := by
  induction J with
  | nil =>
    have hp : p ≠ 0 := (Fact.out : p.Prime).ne_zero
    simp [shiftSum, hp]
  | cons j js ih =>
    rw [shiftSum, add_pow_char, ih, List.map_cons, shiftSum, pow_mul]

/-- Dilation on a finite sumset, for lists of any size. Apply an additive
functional on polynomials that reads the digit or weighted pair at each
monomial. Values off the p-fold sumset can be chosen arbitrarily. -/
theorem prime_shift_on_sumset {R : Type*} [CommRing R] (p : ℕ) [Fact p.Prime]
    [CharP R p] {M : Type*} [AddCommGroup M] (L : R →+ M) (X : R)
    (U V : List ℕ)
    (h : ∀ t, offsetSum (U ++ V) (p-1) t →
      L (X^t * (shiftSum X U - shiftSum X V)) = 0) :
    L (shiftSum X (U.map (fun i => i*p)) - shiftSum X (V.map (fun i => i*p))) = 0 := by
  let P := shiftSum X U - shiftSum X V
  have iter : ∀ k l t : ℕ, k+l = p-1 → offsetSum (U ++ V) l t →
      L (X^t * P^(k+1)) = 0 := by
    intro k
    induction k with
    | zero =>
      intro l t hl ht
      rw [zero_add] at hl
      rw [hl] at ht
      simpa only [zero_add, pow_one] using h t ht
    | succ k ih =>
      intro l t hl ht
      have step : ∀ j ∈ U ++ V, L (X^t * P^(k+1) * X^j) = 0 := by
        intro j hj
        rw [mul_right_comm, ← pow_add]
        apply ih (l+1) (t+j) (by omega)
        exact ⟨j, hj, t, ht, rfl⟩
      rw [pow_succ P (k+1), ← mul_assoc]
      change L (X^t * P^(k+1) * (shiftSum X U - shiftSum X V)) = 0
      rw [mul_sub, map_sub]
      rw [shiftSum_vanish L X _ U (fun j hj => step j (List.mem_append.mpr (Or.inl hj))),
          shiftSum_vanish L X _ V (fun j hj => step j (List.mem_append.mpr (Or.inr hj))),
          sub_self]
  have hp : 0 < p := (Fact.out : p.Prime).pos
  have hz := iter (p-1) 0 0 (by simp) (by simp [offsetSum])
  rw [Nat.sub_add_cancel hp, pow_zero, one_mul] at hz
  unfold P at hz
  rw [sub_pow_char, shiftSum_frobenius, shiftSum_frobenius] at hz
  exact hz

#print axioms weighted_pair
#print axioms shiftSum_vanish
#print axioms shiftSum_frobenius
#print axioms prime_shift_on_sumset

end ColoredCarry.OrderedSums
