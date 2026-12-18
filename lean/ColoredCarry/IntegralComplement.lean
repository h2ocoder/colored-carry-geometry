import ColoredCarry.ParityCoding

/-!
# Integral complementary pairs

The product of the absolute values of two complementary integer
trajectories is nonincreasing, and contracts by at least 5/6 every two
steps unless the pair is one of the four special pairs. The zero cases
use the previously checked parity injectivity lemma.

Candidate formalization; consult the CI logs for kernel status.
-/

namespace ColoredCarry

def SpecialPair (x y : ℤ) : Prop :=
  (x=0 ∧ y = -1) ∨ (x = -1 ∧ y=0) ∨
  (x=1 ∧ y=2) ∨ (x=2 ∧ y=1)

def pairProduct (x y : ℤ) : ℕ := x.natAbs*y.natAbs

private theorem special_swap {x y : ℤ} (h : SpecialPair x y) :
    SpecialPair y x := by
  unfold SpecialPair at *
  omega

private theorem special_forward {x y : ℤ} (h : SpecialPair x y) :
    SpecialPair (scalarStep 1 x) (scalarStep 1 y) := by
  unfold SpecialPair at h
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    norm_num [SpecialPair,scalarStep]

private theorem special_opposite {x y : ℤ} (h : SpecialPair x y) :
    x%2 ≠ y%2 := by
  unfold SpecialPair at h
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide

theorem special_predecessor {x y : ℤ} (hp : x%2 ≠ y%2)
    (h : SpecialPair (scalarStep 1 x) (scalarStep 1 y)) :
    SpecialPair x y := by
  unfold SpecialPair at *
  rcases Int.emod_two_eq_zero_or_one x with hx | hx
  · have hy : y%2=1 := by
      have hy0 := Int.emod_two_eq_zero_or_one y
      omega
    simp [scalarStep,hx,hy] at h
    omega
  · have hy : y%2=0 := by
      have hy0 := Int.emod_two_eq_zero_or_one y
      omega
    simp [scalarStep,hx,hy] at h
    omega

private theorem int_odd_height_le {x : ℤ} (hx : x%2=1) :
    2*(scalarStep 1 x).natAbs ≤ 4*x.natAbs := by
  have h := odd_height (q := 1) (by decide) hx
  norm_num at h
  have hpos : 1 ≤ x.natAbs := by
    rcases Int.natAbs_eq x with h' | h' <;> omega
  omega

private theorem int_odd_height_strong {x : ℤ} (hx : x%2=1) (hne : x≠1) :
    6*(scalarStep 1 x).natAbs ≤ 10*x.natAbs := by
  have h := odd_height (q := 1) (by decide) hx
  norm_num at h
  by_cases hlarge : 3 ≤ x.natAbs
  · omega
  · have hm : x = -1 := by
      rcases Int.natAbs_eq x with h' | h' <;> omega
    rw [hm]
    decide

private theorem evenOdd_product_le {x y : ℤ} (hx : x%2=0) (hy : y%2=1) :
    pairProduct (scalarStep 1 x) (scalarStep 1 y) ≤ pairProduct x y := by
  have he := even_height (q := 1) hx
  have ho := int_odd_height_le hy
  have hb : 4*pairProduct (scalarStep 1 x) (scalarStep 1 y) ≤
      4*pairProduct x y := by
    calc
      4*pairProduct (scalarStep 1 x) (scalarStep 1 y) =
          (2*(scalarStep 1 y).natAbs)*(2*(scalarStep 1 x).natAbs) := by
            unfold pairProduct; ring
      _ = (2*(scalarStep 1 y).natAbs)*x.natAbs := by rw [he]
      _ ≤ (4*y.natAbs)*x.natAbs := Nat.mul_le_mul_right _ ho
      _ = 4*pairProduct x y := by unfold pairProduct; ring
  omega

private theorem evenOdd_product_strong {x y : ℤ} (hx : x%2=0)
    (hy : y%2=1) (hne : y≠1) :
    6*pairProduct (scalarStep 1 x) (scalarStep 1 y) ≤ 5*pairProduct x y := by
  have he := even_height (q := 1) hx
  have ho := int_odd_height_strong hy hne
  have hb : 12*pairProduct (scalarStep 1 x) (scalarStep 1 y) ≤
      10*pairProduct x y := by
    calc
      12*pairProduct (scalarStep 1 x) (scalarStep 1 y) =
          (6*(scalarStep 1 y).natAbs)*(2*(scalarStep 1 x).natAbs) := by
            unfold pairProduct; ring
      _ = (6*(scalarStep 1 y).natAbs)*x.natAbs := by rw [he]
      _ ≤ (10*y.natAbs)*x.natAbs := Nat.mul_le_mul_right _ ho
      _ = 10*pairProduct x y := by unfold pairProduct; ring
  omega

theorem integral_complement_product_le {x y : ℤ} (hp : x%2 ≠ y%2) :
    pairProduct (scalarStep 1 x) (scalarStep 1 y) ≤ pairProduct x y := by
  rcases Int.emod_two_eq_zero_or_one x with hx | hx
  · have hy : y%2=1 := by
      have h := Int.emod_two_eq_zero_or_one y
      omega
    exact evenOdd_product_le hx hy
  · have hy : y%2=0 := by
      have h := Int.emod_two_eq_zero_or_one y
      omega
    simpa [pairProduct,Nat.mul_comm] using evenOdd_product_le hy hx

private theorem evenOdd_two_step {x y : ℤ} (hx : x%2=0) (hy : y%2=1)
    (hp : scalarStep 1 x % 2 ≠ scalarStep 1 y % 2)
    (hs : ¬ SpecialPair x y) :
    6*pairProduct (scalarStep 1 (scalarStep 1 x)) (scalarStep 1 (scalarStep 1 y))
      ≤ 5*pairProduct x y := by
  by_cases h : y=1
  · have hy' : scalarStep 1 y = 2 := by rw [h]; decide
    have he : scalarStep 1 y % 2 = 0 := by rw [hy']; decide
    have ho : scalarStep 1 x % 2 = 1 := by
      have hh := Int.emod_two_eq_zero_or_one (scalarStep 1 x)
      omega
    have hne : scalarStep 1 x ≠ 1 := by
      intro hh
      have hsx : scalarStep 1 x = x/2 := by simp [scalarStep,hx]
      have heq : x=2 := by omega
      exact hs (by simp [SpecialPair,heq,h])
    have h1 := evenOdd_product_le hx hy
    have h2 : 6*pairProduct (scalarStep 1 (scalarStep 1 x)) (scalarStep 1 (scalarStep 1 y))
        ≤ 5*pairProduct (scalarStep 1 x) (scalarStep 1 y) := by
      simpa [pairProduct,Nat.mul_comm] using evenOdd_product_strong he ho hne
    omega
  · have h1 := evenOdd_product_strong hx hy h
    have h2 := integral_complement_product_le hp
    omega

/-- The exact 5/6 two-step bound, outside the four special pairs. -/
theorem integral_complement_two_step {x y : ℤ} (hp : x%2 ≠ y%2)
    (hp' : scalarStep 1 x % 2 ≠ scalarStep 1 y % 2)
    (hs : ¬ SpecialPair x y) :
    6*pairProduct (scalarStep 1 (scalarStep 1 x)) (scalarStep 1 (scalarStep 1 y))
      ≤ 5*pairProduct x y := by
  rcases Int.emod_two_eq_zero_or_one x with hx | hx
  · have hy : y%2=1 := by
      have h := Int.emod_two_eq_zero_or_one y
      omega
    exact evenOdd_two_step hx hy hp' hs
  · have hy : y%2=0 := by
      have h := Int.emod_two_eq_zero_or_one y
      omega
    have hh : ¬ SpecialPair y x := fun h => hs (special_swap h)
    simpa [pairProduct,Nat.mul_comm] using evenOdd_two_step hy hx (Ne.symm hp') hh

private theorem zero_orbit (n : ℕ) : scalarOrbit 1 0 n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [scalarOrbit,ih]
    decide

private theorem minusOne_orbit (n : ℕ) : scalarOrbit 1 (-1) n = -1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [scalarOrbit,ih]
    decide

private theorem complement_of_zero (y : ℤ)
    (hpar : ∀ i : ℕ, scalarOrbit 1 0 i % 2 ≠ scalarOrbit 1 y i % 2) :
    y = -1 := by
  apply scalar_parity_injective 1 (by decide)
  intro i
  rw [minusOne_orbit]
  have h := hpar i
  rw [zero_orbit] at h
  have hh := Int.emod_two_eq_zero_or_one (scalarOrbit 1 y i)
  omega

private theorem step_ne_zero {x : ℤ} (hx : x≠0) : scalarStep 1 x ≠ 0 := by
  rcases Int.emod_two_eq_zero_or_one x with h | h <;>
    simp [scalarStep,h] <;> omega

private theorem orbit_ne_zero {x : ℤ} (hx : x≠0) (n : ℕ) :
    scalarOrbit 1 x n ≠ 0 := by
  induction n with
  | zero => exact hx
  | succ n ih => exact step_ne_zero ih

private theorem natAbs_pos_of_ne_zero {x : ℤ} (hx : x≠0) : 0<x.natAbs := by
  rcases Int.natAbs_eq x with h | h <;> omega

theorem integral_complementary_special (x y : ℤ)
    (hpar : ∀ i : ℕ, scalarOrbit 1 x i % 2 ≠ scalarOrbit 1 y i % 2) :
    SpecialPair x y := by
  by_cases hx : x=0
  · subst x
    have hy := complement_of_zero y hpar
    simp [SpecialPair,hy]
  by_cases hy : y=0
  · subst y
    have hx' := complement_of_zero x (fun i => Ne.symm (hpar i))
    simp [SpecialPair,hx']
  by_contra hn
  have hns : ∀ i : ℕ, ¬ SpecialPair (scalarOrbit 1 x i) (scalarOrbit 1 y i) := by
    intro i
    induction i with
    | zero => exact hn
    | succ i ih =>
      intro h
      exact ih (special_predecessor (hpar i) h)
  let P : ℕ → ℕ := fun i => pairProduct (scalarOrbit 1 x i) (scalarOrbit 1 y i)
  have hpos : ∀ i, 0<P i := by
    intro i
    exact Nat.mul_pos (natAbs_pos_of_ne_zero (orbit_ne_zero hx i))
      (natAbs_pos_of_ne_zero (orbit_ne_zero hy i))
  have hdec : ∀ i, P (i+2) < P i := by
    intro i
    have hp : scalarStep 1 (scalarOrbit 1 x i) % 2 ≠
        scalarStep 1 (scalarOrbit 1 y i) % 2 := hpar (i+1)
    have h := integral_complement_two_step (hpar i) hp (hns i)
    change 6*P (i+2) ≤ 5*P i at h
    have hh := hpos i
    omega
  have hb : ∀ i : ℕ, P (2*i)+i ≤ P 0 := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      have h := hdec (2*i)
      have he : 2*(i+1)=2*i+2 := by omega
      rw [he]
      omega
  have hh := hb (P 0+1)
  omega

/-- The four pairs are exactly the infinite complementary integer pairs. -/
theorem integral_complementary_iff (x y : ℤ) :
    (∀ i : ℕ, scalarOrbit 1 x i % 2 ≠ scalarOrbit 1 y i % 2) ↔ SpecialPair x y := by
  constructor
  · exact integral_complementary_special x y
  · intro h i
    have hs : SpecialPair (scalarOrbit 1 x i) (scalarOrbit 1 y i) := by
      induction i with
      | zero => exact h
      | succ i ih => exact special_forward ih
    exact special_opposite hs

#print axioms special_predecessor
#print axioms integral_complement_two_step
#print axioms integral_complementary_iff


/-- Iterate the existing two-step contraction over a finite complementary
prefix, without assuming infinite complementarity or a return. -/
theorem integral_complement_prefix_product (x y : ℤ) (j : ℕ)
    (hx : x ≠ 0) (hy : y ≠ 0) (hs : ¬ SpecialPair x y)
    (hpar : ∀ i < 2*j, scalarOrbit 1 x i % 2 ≠ scalarOrbit 1 y i % 2) :
    (6 : ℕ)^j ≤ pairProduct x y * 5^j := by
  let P : ℕ → ℕ := fun i => pairProduct (scalarOrbit 1 x i) (scalarOrbit 1 y i)
  have hns : ∀ i ≤ 2*j, ¬ SpecialPair (scalarOrbit 1 x i) (scalarOrbit 1 y i) := by
    intro i
    induction i with
    | zero => intro _; exact hs
    | succ i ih =>
      intro hi h
      exact ih (by omega) (special_predecessor (hpar i (by omega)) h)
  have hb : ∀ k ≤ j, (6 : ℕ)^k * P (2*k) ≤ 5^k * P 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk
      have hp : scalarStep 1 (scalarOrbit 1 x (2*k)) % 2 ≠
          scalarStep 1 (scalarOrbit 1 y (2*k)) % 2 := hpar (2*k+1) (by omega)
      have h := integral_complement_two_step (hpar (2*k) (by omega)) hp
        (hns (2*k) (by omega))
      change 6*P (2*k+2) ≤ 5*P (2*k) at h
      rw [show 2*(k+1) = 2*k+2 by omega, pow_succ, pow_succ]
      calc
        _ = 6^k * (6*P (2*k+2)) := by ring
        _ ≤ 6^k * (5*P (2*k)) := Nat.mul_le_mul_left _ h
        _ = 5*(6^k * P (2*k)) := by ring
        _ ≤ 5*(5^k * P 0) := Nat.mul_le_mul_left _ (ih (by omega))
        _ = _ := by ring
  have hp : 0 < P (2*j) :=
    Nat.mul_pos (natAbs_pos_of_ne_zero (orbit_ne_zero hx _))
      (natAbs_pos_of_ne_zero (orbit_ne_zero hy _))
  calc
    (6 : ℕ)^j = 6^j * 1 := by simp
    _ ≤ 6^j * P (2*j) := Nat.mul_le_mul_left _ (by omega)
    _ ≤ 5^j * P 0 := hb j le_rfl
    _ = pairProduct x y * 5^j := by
      change 5^j * pairProduct x y = pairProduct x y * 5^j
      exact Nat.mul_comm _ _

/-- Exact finite-prefix clause of manuscript Theorem thm:pairinteger.
The first L input parities suffice; an odd trailing step is not needed. -/
theorem integral_complement_finite_prefix (x y : ℤ) (L : ℕ)
    (hx : x ≠ 0) (hy : y ≠ 0) (hs : ¬ SpecialPair x y)
    (hpar : ∀ i < L, scalarOrbit 1 x i % 2 ≠ scalarOrbit 1 y i % 2) :
    (6 : ℕ)^(L/2) ≤ pairProduct x y * 5^(L/2) := by
  apply integral_complement_prefix_product x y (L/2) hx hy hs
  intro i hi
  exact hpar i (by omega)

#print axioms integral_complement_prefix_product
#print axioms integral_complement_finite_prefix

end ColoredCarry
