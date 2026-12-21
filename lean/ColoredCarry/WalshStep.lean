import ColoredCarry.CubeParity

/-! A profile consists of eight states with an affine parity mask and
a zero Walsh sum at a fixed nonzero index. Use 7 for opposite
differences and 3 for opposite sums. Under these hypotheses at successive times,
the shifted Walsh vector is integral and has exactly one odd coordinate.
The forbidden transition uses a profile at the step after the new mask. -/

namespace ColoredCarry.WalshStep

open Finset

abbrev Corner := Fin 8
abbrev Grid := Corner → ℤ

/-- The character $(-1)^{j \cdot u}$, labels in binary order. -/
def χ (j u : Corner) : ℤ :=
  let a := j.val &&& u.val
  if a = 0 ∨ a = 3 ∨ a = 5 ∨ a = 6 then 1 else -1

theorem sign (j u : Corner) : χ j u = 1 ∨ χ j u = -1 := by
  unfold χ
  dsimp
  split <;> simp

set_option maxRecDepth 4000 in
set_option maxHeartbeats 800000 in
theorem translate : ∀ j s u : Corner, χ (j ^^^ s) u = χ j u * χ s u := by
  decide

theorem shift_twice : ∀ j s : Corner, (j ^^^ s) ^^^ s = j := by decide
theorem shift_zero : ∀ j s : Corner, (j ^^^ s) = 0 ↔ j = s := by decide
theorem zero_shift : ∀ j : Corner, (0 ^^^ j) = j := by decide
theorem shift_trivial : ∀ j : Corner, (j ^^^ 0) = j := by decide

def W (x : Grid) (j : Corner) : ℤ := ∑ u, χ j u * x u

def unit (q : ℤ) (j : Corner) : ℤ := if j = 0 then q else 0

theorem character_sum (j : Corner) :
    (∑ u, χ j u) = 8 * unit 1 j := by
  have h : ∀ i : Corner, (∑ u, χ i u) = 8 * unit 1 i := by
    simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty, add_zero]
    decide
  exact h j

theorem const_transform (q : ℤ) (j : Corner) :
    W (fun _ => q) j = 8 * unit q j := by
  rw [W, ← sum_mul, character_sum]
  unfold unit
  split <;> ring

def step (q : ℤ) (x : Grid) : Grid := fun u => scalarStep q (x u)

variable {h₀ : Corner}

structure Profile (h₀ : Corner) (x : Grid) (s : Corner) (ε : ℤ) : Prop where
  polarity : ε = 1 ∨ ε = -1
  mask : ∀ u, 1 - 2 * (x u % 2) = ε * χ s u
  nonzero : h₀ ≠ 0
  top : W x h₀ = 0
  proper : s ≠ h₀

theorem even_difference (x : Grid) (j k : Corner) :
    (2 : ℤ) ∣ W x j - W x k := by
  rw [W, W, ← sum_sub_distrib]
  apply dvd_sum
  intro u _
  rcases sign j u with hj | hj <;> rcases sign k u with hk | hk <;>
    rw [hj, hk] <;> omega

/-- The alternating parity balance excludes the top mask. -/
theorem of_balance {x : Grid} {s : Corner} {ε : ℤ}
    (he : ε = 1 ∨ ε = -1)
    (hm : ∀ u, 1 - 2 * (x u % 2) = ε * χ s u)
    (hh : h₀ ≠ 0) (hx : W x h₀ = 0) (ha : W (fun u => x u % 2) h₀ = 0) : Profile h₀ x s ε := by
  refine ⟨he, hm, hh, hx, ?_⟩
  intro heq
  subst s
  have h : 2 * W (fun u => x u % 2) h₀ =
      (∑ u, χ h₀ u) - ε * (∑ u, χ (h₀ ^^^ h₀) u) := by
    rw [W, mul_sum, mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl
    intro u _
    rw [translate]
    linear_combination - χ h₀ u * hm u
  rw [ha, character_sum, character_sum, (shift_zero _ _).mpr rfl,
    unit, unit, ite_eq_right hh, ite_eq_left rfl] at h
  omega

theorem decompose_mask {x : Grid} {s : Corner} {ε : ℤ}
    (hm : ∀ u, 1 - 2 * (x u % 2) = ε * χ s u) (j : Corner) :
    2 * W x j = 4 * W (fun i => x i / 2) j +
        8 * unit 1 j - ε * (8 * unit 1 (j ^^^ s)) := by
  rw [← character_sum, ← character_sum, W, W, mul_sum, mul_sum, mul_sum,
    ← sum_add_distrib, ← sum_sub_distrib]
  apply sum_congr rfl
  intro u _
  have h : 2 * x u = 4 * (x u / 2) + 1 - ε * χ s u := by
    have := hm u
    omega
  rw [translate]
  linear_combination χ j u * h

theorem integral {x : Grid} {s : Corner} {ε : ℤ} (p : Profile h₀ x s ε)
    (j : Corner) : (4 : ℤ) ∣ W x j := by
  have a := decompose_mask p.mask j
  have b := decompose_mask p.mask h₀
  rw [p.top] at b
  have c := even_difference (fun i => x i / 2) j h₀
  rw [← mul_assoc, mul_comm ε 8, mul_assoc] at a b
  omega

def shifted (q : ℤ) (x : Grid) : Grid := fun i => 2*x i + q

def v (q : ℤ) (x : Grid) : Grid := fun j => W x j / 4 + unit q j

theorem scaled {x : Grid} {s : Corner} {ε : ℤ} (p : Profile h₀ x s ε)
    (q : ℤ) (j : Corner) : W (shifted q x) j = 8 * v q x j := by
  have h : W (shifted q x) j = 2 * W x j + W (fun _ => q) j := by
    simp only [W, shifted, mul_sum, ← sum_add_distrib]
    apply sum_congr rfl
    intro u _
    ring
  rw [h, const_transform, v]
  have := Int.mul_ediv_cancel' (integral p j)
  omega

theorem shifted_step {q : ℤ} (hq : q % 2 = 1) {x : Grid} {s : Corner} {ε : ℤ}
    (p : Profile h₀ x s ε) (u : Corner) :
    2 * shifted q (step q x) u =
      2 * shifted q x u - ε * χ s u * shifted q x u + q := by
  rw [← p.mask]
  unfold shifted step scalarStep
  split
  · rename_i hu
    rw [hu]
    omega
  · have h : x u % 2 = 1 := by omega
    rw [h]
    omega

theorem update {q : ℤ} (hq : q % 2 = 1) {x : Grid} {s t : Corner} {ε δ : ℤ}
    (p : Profile h₀ x s ε) (p' : Profile h₀ (step q x) t δ) (j : Corner) :
    2 * v q (step q x) j = 2 * v q x j - ε * v q x (j ^^^ s) + unit q j := by
  have h : 2 * W (shifted q (step q x)) j =
      2 * W (shifted q x) j - ε * W (shifted q x) (j ^^^ s) + W (fun _ => q) j := by
    simp only [W, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    apply sum_congr rfl
    intro u _
    rw [translate]
    linear_combination χ j u * shifted_step hq p u
  rw [scaled p', scaled p, scaled p, const_transform] at h
  rw [mul_left_comm ε] at h
  omega

/-- The shifted integral coordinate vector reduces to the basis vector at the mask. -/
theorem odd_coordinate {q : ℤ} (hq : q % 2 = 1) {x : Grid} {s t : Corner} {ε δ : ℤ}
    (p : Profile h₀ x s ε) (p' : Profile h₀ (step q x) t δ) (j : Corner) :
    v q x j % 2 = if j = s then 1 else 0 := by
  have h := update hq p p' (j ^^^ s)
  rw [shift_twice, unit, if_congr (shift_zero j s) rfl rfl] at h
  by_cases hj : j = s
  · rw [ite_eq_left hj] at h ⊢
    rcases p.polarity with he | he <;> rw [he] at h <;> omega
  · rw [ite_eq_right hj] at h ⊢
    rcases p.polarity with he | he <;> rw [he] at h <;> omega

theorem top_zero {q : ℤ} {x : Grid} {s : Corner} {ε : ℤ} (p : Profile h₀ x s ε) :
    v q x h₀ = 0 := by
  rw [v, p.top, unit, ite_eq_right p.nonzero]
  rfl

theorem second_zero {q : ℤ} (hq : q % 2 = 1) {x : Grid} {s t : Corner} {ε δ : ℤ}
    (p : Profile h₀ x s ε) (p' : Profile h₀ (step q x) t δ) :
    v q x (h₀ ^^^ s) = 0 ∧ v q (step q x) (h₀ ^^^ s) = 0 := by
  have ne : (h₀ ^^^ s) ≠ (0 : Corner) := fun h => p.proper ((shift_zero _ _).mp h).symm
  have a := update hq p p' h₀
  have b := update hq p p' (h₀ ^^^ s)
  rw [top_zero p, top_zero p', unit, ite_eq_right p.nonzero] at a
  rw [shift_twice, top_zero p, unit, ite_eq_right ne] at b
  rcases p.polarity with he | he <;> rw [he] at a b <;> omega

theorem preserve_zero {q : ℤ} (hq : q % 2 = 1) {x : Grid} {t j : Corner} {ε δ : ℤ}
    (p : Profile h₀ x 0 ε) (p' : Profile h₀ (step q x) t δ)
    (hj : j ≠ 0) (hz : v q x j = 0) : v q (step q x) j = 0 := by
  have h := update hq p p' j
  rw [shift_trivial, hz, unit, ite_eq_right hj] at h
  omega

theorem not_complement {q : ℤ} (hq : q % 2 = 1) {x : Grid} {s t r : Corner} {ε δ γ : ℤ}
    (p : Profile h₀ x s ε) (p' : Profile h₀ (step q x) t δ)
    (p'' : Profile h₀ (step q (step q x)) r γ) : t ≠ h₀ ^^^ s := by
  intro h
  have a := (second_zero hq p p').2
  have b := odd_coordinate hq p' p'' t
  rw [ite_eq_left rfl, h, a] at b
  omega

/-- A sequence of actual grids, allowing any number of constant masks in between.
No periodicity is assumed. -/
theorem zero_across_constants {q : ℤ} (hq : q % 2 = 1) (x : ℕ → Grid)
    (advance : ∀ i, x (i+1) = step q (x i)) (s : ℕ → Corner) (ε : ℕ → ℤ)
    (profiles : ∀ i, Profile h₀ (x i) (s i) (ε i))
    (n : ℕ) (gaps : ∀ i, 0 < i → i ≤ n → s i = 0) : v q (x (n+1)) (h₀ ^^^ s 0) = 0 := by
  have next (i : ℕ) : Profile h₀ (step q (x i)) (s (i+1)) (ε (i+1)) := by
    rw [← advance]
    exact profiles _
  have nz : (h₀ ^^^ s 0) ≠ (0 : Corner) := fun h =>
    (profiles 0).proper ((shift_zero _ _).mp h).symm
  have hold (k : ℕ) (hk : k ≤ n) : v q (x (k+1)) (h₀ ^^^ s 0) = 0 := by
    induction k with
    | zero =>
      rw [advance]
      exact (second_zero hq (profiles 0) (next 0)).2
    | succ k ih =>
      have h := profiles (k+1)
      rw [gaps (k+1) (by omega) hk] at h
      rw [advance]
      exact preserve_zero hq h (next (k+1)) nz (ih (by omega))
  exact hold n le_rfl

theorem across_constants {q : ℤ} (hq : q % 2 = 1) (x : ℕ → Grid)
    (advance : ∀ i, x (i+1) = step q (x i)) (s : ℕ → Corner) (ε : ℕ → ℤ)
    (profiles : ∀ i, Profile h₀ (x i) (s i) (ε i))
    (n : ℕ) (gaps : ∀ i, 0 < i → i ≤ n → s i = 0) : s (n+1) ≠ h₀ ^^^ s 0 := by
  have next (i : ℕ) : Profile h₀ (step q (x i)) (s (i+1)) (ε (i+1)) := by
    rw [← advance]
    exact profiles _
  intro heq
  have h := odd_coordinate hq (profiles (n+1)) (next (n+1)) (s (n+1))
  rw [ite_eq_left rfl, heq, zero_across_constants hq x advance s ε profiles n gaps] at h
  omega

end ColoredCarry.WalshStep
