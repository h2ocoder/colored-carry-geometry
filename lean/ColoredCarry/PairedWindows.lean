import ColoredCarry.VisitPacking
import ColoredCarry.HeightOperator

/-! Two adjacent parity windows. The paired sum is over all lifts at fixed
translation, with no assumption that the two itineraries are independent.
The arithmetic separation lemma stops before the external S-unit estimate. -/

namespace ColoredCarry.PairedWindows

open Finset
local notation "T" => scalarStep 1
local notation "O" => scalarOrbit 1

theorem after_one (x : ℤ) (n : ℕ) : O x (n+1) = O (T x) n := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg T ih

/-- The two children of one input cylinder agree through the old precision,
and have opposite next bits. -/
theorem lift_bits (k : ℕ) (x y u : ℤ) (hu : u % 2 = 1)
    (he : y = x + 2^k*u) :
    (∀ i < k, O y i % 2 = O x i % 2) ∧ O y k % 2 ≠ O x k % 2 := by
  induction k generalizing x y u with
  | zero =>
    simp only [pow_zero,one_mul] at he
    refine ⟨fun i hi => (Nat.not_lt_zero i hi).elim, ?_⟩
    change y%2 ≠ x%2
    omega
  | succ k ih =>
    rw [pow_succ, mul_right_comm] at he
    have h0 : y % 2 = x % 2 := by omega
    obtain ⟨v,hv,e⟩ : ∃ v : ℤ, v%2=1 ∧ T y = T x + 2^k*v := by
      by_cases hz : x%2=0
      · refine ⟨u,hu,?_⟩
        simp [scalarStep,h0,hz]; omega
      · refine ⟨3*u,by omega,?_⟩
        rw [mul_left_comm]
        simp [scalarStep,h0,hz]; omega
    obtain ⟨low,top⟩ := ih (T x) (T y) v hv e
    constructor
    · rintro (_|i) hi
      · exact h0
      · rw [after_one,after_one]
        exact low i (by omega)
    · rw [after_one,after_one]
      exact top

section Weights
variable {R : Type*} [CommRing R]

/-- The two agreement weights are 2u and 2v. Disagreement gets u+v. -/
def factor (u v : R) (x y : ℤ) : R :=
  if x%2 = y%2 then (if x%2 = 0 then 2*u else 2*v) else u+v

theorem split_factor (u v : R) (x y x' y' : ℤ)
    (hx : x'%2 ≠ x%2) (hy : y'%2 ≠ y%2) :
    factor u v x y + factor u v x' y' = 2*(u+v) := by
  unfold factor
  split_ifs <;> first | omega | ring

def weight (u v : R) (x y : ℤ) : ℕ → R
  | 0 => 1
  | k+1 => weight u v x y k * factor u v (O x k) (O y k)

theorem weight_congr (u v : R) (x y x' y' : ℤ) (k : ℕ)
    (hx : ∀ i < k, O x' i % 2 = O x i % 2)
    (hy : ∀ i < k, O y' i % 2 = O y i % 2) :
    weight u v x' y' k = weight u v x y k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [weight, factor, hx k (by omega), hy k (by omega),
      ih (fun i h => hx i (by omega)) (fun i h => hy i (by omega))]

/-- Different odd strides are allowed for the two incoming cylinders. -/
theorem stride_mass (u v : R) (x y r s : ℤ) (hr : r%2=1) (hs : s%2=1) (k : ℕ) :
    (∑ i ∈ range (2^k), weight u v (x+i*r) (y+i*s) k) = (2*(u+v))^k := by
  induction k with
  | zero => simp [weight]
  | succ k ih =>
    rw [pow_succ (2:ℕ), Nat.mul_two,sum_range_add,← sum_add_distrib,
      pow_succ,← ih, sum_mul]
    apply sum_congr rfl
    intro i _
    rw [Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat]
    obtain ⟨lx,hx⟩ := lift_bits k (x+i*r) (x+(2^k+i)*r) r hr (by ring)
    obtain ⟨ly,hy⟩ := lift_bits k (y+i*s) (y+(2^k+i)*s) s hs (by ring)
    simp only [weight]
    rw [weight_congr u v _ _ _ _ k lx ly, ← mul_add, split_factor u v _ _ _ _ hx hy]

/-- At any fixed translation the normalized paired mass is one. -/
theorem translate_mass (u v : R) (x y : ℤ) (k : ℕ) :
    (∑ i ∈ range (2^k), weight u v (x+i) (y+i) k) = (2*(u+v))^k := by
  simpa using stride_mass u v x y 1 1 (by decide) (by decide) k
/-- On a fixed input cylinder, the states after its prefix form an
arithmetic progression with odd stride, also for negative shifts. -/
theorem cylinder (x : ℤ) (a : ℕ) :
    ∃ r : ℤ, r%2=1 ∧ ∀ i : ℤ, O (x+2^a*i) a = O x a + i*r := by
  induction a generalizing x with
  | zero => exact ⟨1,by decide,fun i => by simp [scalarOrbit]⟩
  | succ a ih =>
    obtain ⟨r,hr,h⟩ := ih (T x)
    by_cases hx : x%2=0
    · refine ⟨r,hr,fun i => ?_⟩
      have he : T (x+2^(a+1)*i) = T x+2^a*i := by
        rw [pow_succ,mul_right_comm]
        simp only [scalarStep]
        split_ifs <;> omega
      rw [after_one,after_one x,he,h]
    · refine ⟨3*r,by omega,fun i => ?_⟩
      have he : T (x+2^(a+1)*i) = T x+2^a*(3*i) := by
        rw [pow_succ,mul_right_comm,mul_left_comm ((2:ℤ)^a) 3]
        simp only [scalarStep]
        split_ifs <;> omega
      rw [after_one,after_one x,he,h]
      ring

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem weight_nonneg (u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v) (x y : ℤ) (b : ℕ) :
    0 ≤ weight u v x y b := by
  induction b with
  | zero => simp [weight]
  | succ b ih =>
    rw [weight]
    apply mul_nonneg ih
    unfold factor
    split_ifs <;> positivity

/-- All incoming words may share one mass bound. At fixed translation and
prefix, a label determines a lift in a block of length 2^b. The only
multiplicity hypothesis is that the first middle states are distinct. -/
theorem pooled_mass {ι : Type*} (labels : Finset ι) (idx : ι → ℕ)
    (u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v) (x shift : ℤ) (a b : ℕ)
    (hmem : ∀ j ∈ labels, idx j < 2^b)
    (hinj : Set.InjOn (fun j => x+2^a*(idx j : ℤ)) ↑labels) :
    (∑ j ∈ labels, weight u v (O (x+2^a*(idx j : ℤ)) a)
      (O (x+2^a*(idx j : ℤ)+shift) a) b) ≤ (2*(u+v))^b := by
  obtain ⟨r,hr,hx⟩ := cylinder x a
  obtain ⟨s,hs,hy⟩ := cylinder (x+shift) a
  let f (i : ℕ) := weight u v (O x a+i*r) (O (x+shift) a+i*s) b
  have hi : Set.InjOn idx ↑labels := by
    intro i hi j hj he
    exact hinj hi hj (by simp only [he])
  calc
    _ = ∑ j ∈ labels, f (idx j) := by
      apply sum_congr rfl
      intro j _
      unfold f
      rw [add_right_comm x _ shift, hx, hy]
    _ = ∑ i ∈ labels.image idx, f i := (sum_image hi).symm
    _ ≤ ∑ i ∈ range (2^b), f i := by
      apply sum_le_sum_of_subset_of_nonneg
      · intro i h
        obtain ⟨j,hj,rfl⟩ := mem_image.mp h
        exact mem_range.mpr (hmem j hj)
      · intro i _ _
        exact weight_nonneg u v hu hv _ _ _
    _ = _ := stride_mass u v (O x a) (O (x+shift) a) r s hr hs b

end Weights

/-- An identical incoming word determines the outgoing ternary class. -/
theorem incoming (x y : ℤ) (b : ℕ)
    (h : ∀ i < b, O y i % 2 = O x i % 2) :
    (3:ℤ)^visits 1 x b ∣ O y b - O x b := by
  induction b with
  | zero => simp [visits]
  | succ b ih =>
    have hb := h b (by omega)
    obtain ⟨d,hd⟩ := ih (fun i hi => h i (by omega))
    let l := visits 1 x b
    have odd_pow (i : ℕ) : ((3:ℤ)^i)%2=1 := by
      induction i with
      | zero => decide
      | succ i hi => rw [pow_succ,Int.mul_emod,hi]; decide
    have hv := odd_pow l
    have heven : d%2=0 := by
      change O y b - O x b = 3^l*d at hd
      have hh : ((3:ℤ)^l * d)%2=0 := by rw [← hd]; omega
      rw [Int.mul_emod,hv] at hh
      omega
    have hd' : O y b - O x b = 2*(3^l*(d/2)) := by
      calc
        _ = 3^l*d := hd
        _ = 3^l*(2*(d/2)) := congrArg (fun n : ℤ => 3^l*n) (by omega)
        _ = _ := by ring
    refine ⟨d/2,?_⟩
    change T (O y b) - T (O x b) = 3^(l + if O x b%2=0 then 0 else 1 : ℕ)*(d/2)
    by_cases hz : O x b%2=0
    · simp [scalarStep,hb,hz]; omega
    · simp [scalarStep,hb,hz,pow_succ]
      rw [mul_right_comm]
      omega

/-- The additive part after clearing the power of two. -/
def carry (x : ℤ) (t : ℕ) := 2^t*O x t - 3^visits 1 x t*x

theorem carry_succ (x : ℤ) (t : ℕ) :
    carry x (t+1) = if O x t%2=0 then carry x t else 3*carry x t + 2^t := by
  have he : 2*O x (t+1) = if O x t%2=0 then O x t else 3*O x t+1 := by
    simp only [scalarOrbit,scalarStep]
    split <;> omega
  unfold carry
  rw [pow_succ, mul_assoc, he, visits, pow_add]
  split <;> simp
  ring

theorem carry_bound (x : ℤ) (t : ℕ) : 0 ≤ carry x t ∧ carry x t + 2^t ≤ 3^t := by
  induction t with
  | zero => simp [carry,scalarOrbit,visits]
  | succ t ih =>
    have hp : (0:ℤ) < 2^t := by positivity
    rw [carry_succ,pow_succ,pow_succ]
    split <;> constructor <;> omega

/-- Same incoming ternary address and middle odd count. An identical
outgoing parity suffix forces a short difference of two large terms. -/
theorem suffix_gap (a b l : ℕ) (x y d : ℤ)
    (hd : y-x = 3^l*d)
    (he : visits 1 x a = visits 1 y a)
    (hs : ∀ i < b, O (O y a) i % 2 = O (O x a) i % 2)
    (hn : O y a ≠ O x a) :
    ∃ k : ℤ, k ≠ 0 ∧ |3^(l+visits 1 x a)*d - 2^(a+b)*k| < 3^a := by
  obtain ⟨k,hk⟩ := scalar_parity_prefix_dvd 1 (by decide) b (O y a) (O x a) hs
  refine ⟨k,fun h => hn (by rw [h,mul_zero] at hk; omega),?_⟩
  have identity : 3^(l+visits 1 x a)*d - 2^(a+b)*k = carry x a - carry y a := by
    unfold carry
    rw [← he,pow_add,pow_add]
    rw [mul_comm ((3:ℤ)^l),mul_assoc,← hd, mul_assoc ((2:ℤ)^a),← hk]
    ring
  have ex := carry_bound x a
  have ey := carry_bound y a
  have hp : (0:ℤ) < 2^a := by positivity
  rw [identity, abs_lt]
  constructor <;> omega

#print axioms pooled_mass
#print axioms stride_mass
#print axioms incoming
#print axioms translate_mass
#print axioms suffix_gap

end ColoredCarry.PairedWindows
