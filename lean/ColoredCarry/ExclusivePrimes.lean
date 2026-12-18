import ColoredCarry.DominantPrime
import Mathlib.Tactic

/-!
# Exclusive primes: the finite parts of `thm:primesupport` and `thm:exclusive`

Manuscript `paper/colored_carry_geometry.tex`, lines 2946–2992.

For a trajectory `x_0, x_1, …` of the shortened map with odd `Q > 0`, the gaps
are `z_i = 2 x_i + Q` (`PrimeCuts.mark` is their absolute value). A prime is
*exclusive* at position `i` of a window if it divides `z_i` and no other gap
of the window (manuscript line 2963).

This file proves the finite statements used in the proofs of
`thm:primesupport` and `thm:exclusive`, and the exact three-position
characterization stated after `thm:exclusive`. It does **not** prove the two
theorems: their conclusions are asymptotic (`o(n)` exceptional positions or
windows), and the counting and the limit are not formalized here.

## Contents

* `pairCarry`, `windowCarry`: the carry `C_{ij}` in either order, and the
  product `D_i = ∏_{j ≠ i} Q C_{ij}` of the proof of `thm:exclusive`.
* `shared_dvd_windowCarry`: a modulus dividing `z_i` and another gap of the
  window divides `D_i`.
* `windowCarry_le`: `D_i ≤ Q^{L-1} 3^{L(L-1)/2}`; `windowCarry_pos`.
* `windowCarry_congr`: `D_i` depends only on the parities of the first
  `L - 1` states of the window ("this positive integer depends only on the
  word and position").
* `no_exclusive_above`: if no exclusive prime above `T` exists at `i`, every
  prime of `z_i` is at most `T` or divides `D_i`; `prime_dvd_windowCarry_le`:
  a prime dividing `D_i` is at most `max Q 3^{L-1}`.
* `factorial_le_prod_primes`: the product of `r` distinct primes is at least
  `(r+1)!`; `common_primes_factorial`: two gaps at distance `d` have `r`
  distinct common primes from a given set only if `(r+1)! ≤ Q (3^d - 2^d)`.
* `incidences_le`: the unweighted form of `eq:reuse`.
* `three_window_no_exclusive_iff`: for `Q = 1` and `x_0 > 0`, the first
  position of a three-position window has no exclusive prime exactly when
  `z_0` is a power of `3` or an odd power of `5` (manuscript line 2992).
-/

namespace ColoredCarry.ExclusivePrimes
open Finset
open ColoredCarry.PrimeCuts ColoredCarry.GapCarry

/-! ## The carry between two positions and the product `D_i` -/

/-- The carry `C_{ij}` between two positions, in either order. -/
def pairCarry (q x : ℤ) (i j : ℕ) : ℤ :=
  gapCarry q (scalarOrbit q x (min i j)) (max i j - min i j)

theorem pairCarry_comm (q x : ℤ) (i j : ℕ) : pairCarry q x i j = pairCarry q x j i := by
  unfold pairCarry
  rw [min_comm, max_comm]

theorem pairCarry_of_le (q x : ℤ) {i j : ℕ} (hij : i ≤ j) :
    pairCarry q x i j = gapCarry q (scalarOrbit q x i) (j - i) := by
  unfold pairCarry
  rw [min_eq_left hij, max_eq_right hij]

theorem pairCarry_pos (q x : ℤ) {i j : ℕ} (hij : i ≠ j) : 0 < pairCarry q x i j := by
  unfold pairCarry
  apply gapCarry_pos
  omega

/-- `C_{ij} ≤ 3^{|i-j|}`. -/
theorem pairCarry_le (q x : ℤ) (i j : ℕ) : pairCarry q x i j ≤ 3 ^ ((i - j) + (j - i)) := by
  unfold pairCarry
  have h := gapCarry_upper q (scalarOrbit q x (min i j)) (max i j - min i j)
  have e : max i j - min i j = (i - j) + (j - i) := by omega
  rw [e] at h ⊢
  have h2 : (0 : ℤ) ≤ 2 ^ ((i - j) + (j - i)) := by positivity
  omega

/-- A modulus dividing two gaps divides `Q C_{ij}` (`eq:gapcarry`). -/
theorem dvd_pairCarry (q x M : ℤ) (hq : q % 2 = 1) (i j : ℕ)
    (hi : M ∣ gap q (scalarOrbit q x i)) (hj : M ∣ gap q (scalarOrbit q x j)) :
    M ∣ q * pairCarry q x i j := by
  rcases le_total i j with hij | hij
  · rw [pairCarry_of_le q x hij]
    exact dvd_carry_of_dvd_gaps q x M hq hij hi hj
  · rw [pairCarry_comm, pairCarry_of_le q x hij]
    exact dvd_carry_of_dvd_gaps q x M hq hij hj hi

/-- The product `D_i = ∏_{j ≠ i} Q C_{ij}` over a window of length `L`
starting at `a` (proof of `thm:exclusive`). -/
def windowCarry (q x : ℤ) (a L : ℕ) (i : Fin L) : ℤ :=
  ∏ j ∈ univ.erase i, q * pairCarry q x (a + i) (a + j)

theorem windowCarry_pos (q x : ℤ) (hpos : 0 < q) (a L : ℕ) (i : Fin L) :
    0 < windowCarry q x a L i := by
  unfold windowCarry
  apply prod_pos
  intro j hj
  have hji : (j : ℕ) ≠ (i : ℕ) := fun h => (mem_erase.mp hj).1 (Fin.ext h)
  exact mul_pos hpos (pairCarry_pos q x (by omega))

/-- **Proof of `thm:exclusive`, first step**: a modulus shared by `z_i` and
another gap of the window divides `D_i`. -/
theorem shared_dvd_windowCarry (q x M : ℤ) (hq : q % 2 = 1) (a L : ℕ) (i j : Fin L)
    (hji : j ≠ i)
    (hi : M ∣ gap q (scalarOrbit q x (a + i))) (hj : M ∣ gap q (scalarOrbit q x (a + j))) :
    M ∣ windowCarry q x a L i :=
  (dvd_pairCarry q x M hq _ _ hi hj).trans
    (dvd_prod_of_mem _ (mem_erase.mpr ⟨hji, mem_univ _⟩))

/-- **Proof of `thm:exclusive`, displayed bound**:
`D_i ≤ Q^{L-1} 3^{L(L-1)/2}`. -/
theorem windowCarry_le (q x : ℤ) (hpos : 0 < q) (a L : ℕ) (i : Fin L) :
    windowCarry q x a L i ≤ q ^ (L - 1) * 3 ^ (L * (L - 1) / 2) := by
  unfold windowCarry
  have hcard : (univ.erase i : Finset (Fin L)).card = L - 1 := by
    rw [card_erase_of_mem (mem_univ i), card_univ, Fintype.card_fin]
  have hstep : ∀ j ∈ univ.erase i, q * pairCarry q x (a + i) (a + j) ≤
      q * 3 ^ (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ))) := by
    intro j _
    have h := pairCarry_le q x (a + i) (a + j)
    have e : (a + (i : ℕ) - (a + (j : ℕ))) + (a + (j : ℕ) - (a + (i : ℕ))) =
        ((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ)) := by omega
    rw [e] at h
    exact mul_le_mul_of_nonneg_left h hpos.le
  have hnn : ∀ j ∈ univ.erase i, 0 ≤ q * pairCarry q x (a + i) (a + j) := by
    intro j hj
    have hji : (j : ℕ) ≠ (i : ℕ) := fun h => (mem_erase.mp hj).1 (Fin.ext h)
    exact (mul_pos hpos (pairCarry_pos q x (by omega))).le
  calc ∏ j ∈ univ.erase i, q * pairCarry q x (a + i) (a + j)
      ≤ ∏ j ∈ univ.erase i, q * 3 ^ (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ))) :=
        Finset.prod_le_prod₀ hnn hstep
    _ = q ^ (L - 1) *
          3 ^ (∑ j ∈ univ.erase i, (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ)))) := by
        rw [prod_mul_distrib, prod_const, hcard, prod_pow_eq_pow_sum]
    _ ≤ q ^ (L - 1) * 3 ^ (L * (L - 1) / 2) :=
        mul_le_mul_of_nonneg_left
          (pow_le_pow_right₀ (by norm_num) (DominantPrime.sum_dist_le L i))
          (pow_nonneg hpos.le _)

/-! ## `D_i` depends only on the word -/

/-- The carry depends only on the parities of the inputs. -/
theorem gapCarry_congr (q x y : ℤ) (d : ℕ)
    (h : ∀ k < d, scalarOrbit q x k % 2 = scalarOrbit q y k % 2) :
    gapCarry q x d = gapCarry q y d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [gapCarry_succ, gapCarry_succ, ih (fun k hk => h k (by omega)), h d (by omega)]

/-- **Proof of `thm:exclusive`**: "this positive integer depends only on the
word and position". Two windows whose first `L - 1` states have the same
parities have the same `D_i`. -/
theorem windowCarry_congr (q x y : ℤ) (a b L : ℕ) (i : Fin L)
    (h : ∀ k, k + 1 < L → scalarOrbit q x (a + k) % 2 = scalarOrbit q y (b + k) % 2) :
    windowCarry q x a L i = windowCarry q y b L i := by
  unfold windowCarry
  refine prod_congr rfl fun j _ => ?_
  congr 1
  have hi := i.isLt
  have hj := j.isLt
  unfold pairCarry
  have e1 : min (a + (i : ℕ)) (a + (j : ℕ)) = a + min (i : ℕ) (j : ℕ) := by omega
  have e2 : min (b + (i : ℕ)) (b + (j : ℕ)) = b + min (i : ℕ) (j : ℕ) := by omega
  have e3 : max (a + (i : ℕ)) (a + (j : ℕ)) - min (a + (i : ℕ)) (a + (j : ℕ)) =
      max (i : ℕ) (j : ℕ) - min (i : ℕ) (j : ℕ) := by omega
  have e4 : max (b + (i : ℕ)) (b + (j : ℕ)) - min (b + (i : ℕ)) (b + (j : ℕ)) =
      max (i : ℕ) (j : ℕ) - min (i : ℕ) (j : ℕ) := by omega
  rw [e3, e4, e1, e2]
  apply gapCarry_congr
  intro k hk
  rw [scalarOrbit_add, scalarOrbit_add, Nat.add_assoc, Nat.add_assoc]
  exact h _ (by omega)

/-! ## Exclusive primes -/

/-- A prime is exclusive at position `i` of the window `a, …, a + L - 1` if it
divides `z_{a+i}` and no other gap of the window (manuscript line 2963). -/
def Exclusive (q x : ℤ) (a L : ℕ) (i : Fin L) (p : ℕ) : Prop :=
  p.Prime ∧ p ∣ mark q x (a + i) ∧ ∀ j : Fin L, j ≠ i → ¬ p ∣ mark q x (a + j)

/-- A prime of `z_i` that is not exclusive divides `D_i`. -/
theorem prime_dvd_windowCarry_of_not_exclusive (q x : ℤ) (hq : q % 2 = 1) (a L : ℕ)
    (i : Fin L) (p : ℕ) (hp : p.Prime) (hpi : p ∣ mark q x (a + i))
    (hne : ¬ Exclusive q x a L i p) : (p : ℤ) ∣ windowCarry q x a L i := by
  have hex : ∃ j : Fin L, j ≠ i ∧ p ∣ mark q x (a + j) := by
    by_contra hcon
    exact hne ⟨hp, hpi, fun j hji hpj => hcon ⟨j, hji, hpj⟩⟩
  obtain ⟨j, hji, hpj⟩ := hex
  exact shared_dvd_windowCarry q x p hq a L i j hji
    (Int.natCast_dvd.mpr hpi) (Int.natCast_dvd.mpr hpj)

/-- A prime of `z_i` that does not divide `D_i` is exclusive. -/
theorem exclusive_of_not_dvd_windowCarry (q x : ℤ) (hq : q % 2 = 1) (a L : ℕ)
    (i : Fin L) (p : ℕ) (hp : p.Prime) (hpi : p ∣ mark q x (a + i))
    (hnd : ¬ (p : ℤ) ∣ windowCarry q x a L i) : Exclusive q x a L i p := by
  by_contra hne
  exact hnd (prime_dvd_windowCarry_of_not_exclusive q x hq a L i p hp hpi hne)

/-- **Proof of `thm:exclusive`, the list**: if position `i` has no exclusive
prime above `T`, every prime of `z_i` is at most `T` or divides `D_i`. -/
theorem no_exclusive_above (q x : ℤ) (hq : q % 2 = 1) (a L : ℕ) (i : Fin L) (T : ℕ)
    (hno : ∀ p, T < p → ¬ Exclusive q x a L i p) (p : ℕ) (hp : p.Prime)
    (hpi : p ∣ mark q x (a + i)) : p ≤ T ∨ (p : ℤ) ∣ windowCarry q x a L i := by
  by_cases hT : p ≤ T
  · exact Or.inl hT
  · exact Or.inr (prime_dvd_windowCarry_of_not_exclusive q x hq a L i p hp hpi
      (hno p (not_le.mp hT)))

/-- **Proof of `thm:exclusive`, "by the individual carry bounds"**: a prime
dividing `D_i` is at most `max Q 3^{L-1}`. -/
theorem prime_dvd_windowCarry_le (q x : ℤ) (hpos : 0 < q) (a L : ℕ) (i : Fin L) (p : ℕ)
    (hp : p.Prime) (h : (p : ℤ) ∣ windowCarry q x a L i) :
    (p : ℤ) ≤ max q (3 ^ (L - 1)) := by
  have hpp : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
  unfold windowCarry at h
  obtain ⟨j, hj, hdvd⟩ := (hpp.dvd_finsetProd_iff _).mp h
  have hi := i.isLt
  have hjL := j.isLt
  have hji : (j : ℕ) ≠ (i : ℕ) := fun h => (mem_erase.mp hj).1 (Fin.ext h)
  rcases hpp.dvd_or_dvd hdvd with h1 | h1
  · exact (Int.le_of_dvd hpos h1).trans (le_max_left _ _)
  · have hc := pairCarry_pos q x (i := a + i) (j := a + j) (by omega)
    have hle := Int.le_of_dvd hc h1
    have hb := pairCarry_le q x (a + i) (a + j)
    have hexp : (a + (i : ℕ) - (a + (j : ℕ))) + (a + (j : ℕ) - (a + (i : ℕ))) ≤ L - 1 := by
      omega
    have h3 : (3 : ℤ) ^ ((a + (i : ℕ) - (a + (j : ℕ))) + (a + (j : ℕ) - (a + (i : ℕ)))) ≤
        3 ^ (L - 1) := pow_le_pow_right₀ (by norm_num) hexp
    exact (hle.trans (hb.trans h3)).trans (le_max_right _ _)

/-! ## Finite parts of the proof of `thm:primesupport` -/

/-- "The product of `r` distinct primes is at least `(r+1)!`." -/
theorem factorial_le_prod_primes (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime) :
    (S.card + 1).factorial ≤ ∏ p ∈ S, p := by
  induction S using Finset.induction_on_max with
  | empty => simp
  | insert a s hmax ih =>
    have ha : a ∉ s := fun h => lt_irrefl a (hmax a h)
    rw [card_insert_of_notMem ha, prod_insert ha, Nat.factorial_succ]
    have hsub : s ⊆ Ico 2 a := by
      intro b hb
      exact mem_Ico.mpr ⟨(hS b (mem_insert_of_mem hb)).two_le, hmax b hb⟩
    have hcard : s.card ≤ a - 2 := by
      have := card_le_card hsub
      rwa [Nat.card_Ico] at this
    have ha2 : 2 ≤ a := (hS a (mem_insert_self _ _)).two_le
    exact Nat.mul_le_mul (by omega) (ih fun p hp => hS p (mem_insert_of_mem hp))

/-- **Proof of `thm:primesupport`**: two gaps at distance `d = j - i` have `r`
distinct common primes from a given set only if `(r+1)! ≤ Q (3^d - 2^d)`. -/
theorem common_primes_factorial (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (S : Finset ℕ)
    (hS : ∀ p ∈ S, p.Prime) {i j : ℕ} (hij : i < j) :
    ((S.filter fun p => p ∣ mark q x i ∧ p ∣ mark q x j).card + 1).factorial ≤
      q.toNat * (3 ^ (j - i) - 2 ^ (j - i)) := by
  set t := S.filter fun p => p ∣ mark q x i ∧ p ∣ mark q x j with ht
  have hprime : ∀ p ∈ t, p.Prime := fun p hp => hS p (mem_filter.mp hp).1
  have hcop : ∀ a ∈ t, ∀ b ∈ t, a ≠ b → a.Coprime b := fun a ha b hb hab =>
    (Nat.coprime_primes (hprime a ha) (hprime b hb)).mpr hab
  have hi := joint_dvd t (mark q x i) hcop (fun p hp => (mem_filter.mp hp).2.1)
  have hj := joint_dvd t (mark q x j) hcop (fun p hp => (mem_filter.mp hp).2.2)
  exact (factorial_le_prod_primes t hprime).trans (common_bound q x hq hpos i j _ hij hi hj)

/-- **Unweighted form of `eq:reuse`** (proof of `thm:primesupport`): the number
of incidences of the primes of `S` on `n` positions is at most `|S|` plus the
number of common primes over all pairs of positions. -/
theorem incidences_le (z : ℕ → ℕ) (S : Finset ℕ) (n : ℕ) :
    ∑ p ∈ S, hits z p n ≤
      S.card + ∑ j ∈ range n, ∑ i ∈ range j, (S.filter fun p => p ∣ z i ∧ p ∣ z j).card := by
  have h1 : ∑ p ∈ S, hits z p n ≤
      ∑ p ∈ S, (1 + ∑ j ∈ range n, ∑ i ∈ range j, hit z p i * hit z p j) :=
    sum_le_sum fun p _ => charge z p n
  have h2 : ∑ p ∈ S, (1 + ∑ j ∈ range n, ∑ i ∈ range j, hit z p i * hit z p j) =
      S.card + ∑ j ∈ range n, ∑ i ∈ range j, ∑ p ∈ S, hit z p i * hit z p j := by
    rw [sum_add_distrib, sum_const, smul_eq_mul, mul_one, sum_comm]
    congr 1
    exact sum_congr rfl fun j _ => sum_comm
  have h3 : ∀ i j : ℕ, ∑ p ∈ S, hit z p i * hit z p j =
      (S.filter fun p => p ∣ z i ∧ p ∣ z j).card := by
    intro i j
    rw [card_filter]
    refine sum_congr rfl fun p _ => ?_
    by_cases a : p ∣ z i <;> by_cases b : p ∣ z j <;> simp [hit, a, b]
  rw [h2] at h1
  simpa only [h3] using h1

/-! ## Three positions, `Q = 1` (manuscript line 2992) -/

private theorem pow_three_mod_eight (a : ℕ) : 3 ^ a % 8 = 1 ∨ 3 ^ a % 8 = 3 := by
  induction a with
  | zero => simp
  | succ a ih => rw [pow_succ]; omega

private theorem pow_five_mod_eight (a : ℕ) :
    (a % 2 = 0 → 5 ^ a % 8 = 1) ∧ (a % 2 = 1 → 5 ^ a % 8 = 5) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ]
    constructor
    · intro h
      have := ih.2 (by omega)
      omega
    · intro h
      have := ih.1 (by omega)
      omega

/-- The three gaps of a window starting at a positive state, `Q = 1`. -/
private theorem three_marks (x : ℤ) (hx : 0 < x) :
    (mark 1 x 0 : ℤ) = 2 * x + 1 ∧
    (mark 1 x 1 : ℤ) = 2 * scalarStep 1 x + 1 ∧
    (mark 1 x 2 : ℤ) = 2 * scalarStep 1 (scalarStep 1 x) + 1 ∧
    0 < scalarStep 1 x ∧ 0 < scalarStep 1 (scalarStep 1 x) := by
  have h1 : 0 < scalarStep 1 x := by
    unfold scalarStep
    split_ifs <;> omega
  have h2 : 0 < scalarStep 1 (scalarStep 1 x) := by
    generalize scalarStep 1 x = y at h1 ⊢
    unfold scalarStep
    split_ifs <;> omega
  refine ⟨?_, ?_, ?_, h1, h2⟩
  · show ((gap 1 x).natAbs : ℤ) = _
    unfold gap
    omega
  · show ((gap 1 (scalarStep 1 x)).natAbs : ℤ) = _
    unfold gap
    omega
  · show ((gap 1 (scalarStep 1 (scalarStep 1 x))).natAbs : ℤ) = _
    unfold gap
    omega

/-- **Manuscript line 2992**: for `Q = 1` and `x_0 > 0`, in the window
`(z_0, z_1, z_2)` every prime of `z_0` divides another gap exactly when `z_0`
is a power of `3` or an odd power of `5`. -/
theorem three_window_no_exclusive_iff (x : ℤ) (hx : 0 < x) :
    (∀ p : ℕ, p.Prime → p ∣ mark 1 x 0 → p ∣ mark 1 x 1 ∨ p ∣ mark 1 x 2) ↔
      (∃ a : ℕ, 0 < a ∧ mark 1 x 0 = 3 ^ a) ∨ (∃ a : ℕ, a % 2 = 1 ∧ mark 1 x 0 = 5 ^ a) := by
  obtain ⟨m0, m1, m2, hy, hw⟩ := three_marks x hx
  have hq1 : (1 : ℤ) % 2 = 1 := by norm_num
  -- consecutive gaps are coprime
  have hcop : ∀ p : ℕ, p.Prime → p ∣ mark 1 x 0 → ¬ p ∣ mark 1 x 1 := by
    intro p hp h0 h1
    have h := blind_twice 1 x p hq1 (by norm_num) (i := 0) (j := 1) (by norm_num)
      (Int.natCast_dvd.mpr h0) (Int.natCast_dvd.mpr h1)
    have h2 := hp.two_le
    norm_num at h
    omega
  -- the carry over two steps
  have hC : gapCarry 1 x 2 = if scalarStep 1 x % 2 = 0 then 3 else 5 := by
    rw [gapCarry_succ, gapCarry_one]
    show (if scalarStep 1 x % 2 = 0 then (1 : ℤ) else 3) * 1 + 2 ^ 1 = _
    split_ifs <;> norm_num
  have hshare : ∀ p : ℕ, p ∣ mark 1 x 0 → p ∣ mark 1 x 2 → (p : ℤ) ∣ gapCarry 1 x 2 := by
    intro p h0 h2
    have h := dvd_carry_of_dvd_gaps 1 x p hq1 (i := 0) (j := 2) (by norm_num)
      (Int.natCast_dvd.mpr h0) (Int.natCast_dvd.mpr h2)
    rw [one_mul] at h
    exact h
  constructor
  · intro hall
    -- every prime of `z_0` equals `c`, where `c = 3` or `5`
    have hz0 : mark 1 x 0 ≠ 0 := by
      intro h
      rw [h] at m0
      push_cast at m0
      omega
    by_cases hpar : scalarStep 1 x % 2 = 0
    · left
      simp only [hpar, ↓reduceIte] at hC
      have huniq : ∀ {d : ℕ}, d.Prime → d ∣ mark 1 x 0 → d = 3 := by
        intro d hd hd0
        rcases hall d hd hd0 with h1 | h2
        · exact absurd h1 (hcop d hd hd0)
        · have h3 := hshare d hd0 h2
          rw [hC] at h3
          have h3' : d ∣ 3 := by exact_mod_cast h3
          exact (Nat.prime_dvd_prime_iff_eq hd Nat.prime_three).mp h3'
      have hpow := Nat.eq_prime_pow_of_unique_prime_dvd hz0 huniq
      refine ⟨_, ?_, hpow⟩
      by_contra h0
      have h0' : (mark 1 x 0).primeFactorsList.length = 0 := by omega
      rw [h0', pow_zero] at hpow
      rw [hpow] at m0
      push_cast at m0
      omega
    · right
      simp only [hpar, ↓reduceIte] at hC
      have huniq : ∀ {d : ℕ}, d.Prime → d ∣ mark 1 x 0 → d = 5 := by
        intro d hd hd0
        rcases hall d hd hd0 with h1 | h2
        · exact absurd h1 (hcop d hd hd0)
        · have h3 := hshare d hd0 h2
          rw [hC] at h3
          have h3' : d ∣ 5 := by exact_mod_cast h3
          exact (Nat.prime_dvd_prime_iff_eq hd Nat.prime_five).mp h3'
      have hpow := Nat.eq_prime_pow_of_unique_prime_dvd hz0 huniq
      refine ⟨_, ?_, hpow⟩
      by_contra hev
      have h8 := (pow_five_mod_eight (mark 1 x 0).primeFactorsList.length).1 (by omega)
      rw [← hpow] at h8
      -- `z_0 ≡ 1 (mod 8)` forces `x ≡ 0 (mod 4)`, so `x_1 = x/2` is even
      have h8' : (2 * x + 1) % 8 = 1 := by
        rw [← m0]
        exact_mod_cast h8
      apply hpar
      unfold scalarStep
      split_ifs <;> omega
  · rintro (⟨a, ha, hpow⟩ | ⟨a, ha, hpow⟩) p hp hp0
    · -- `z_0 = 3^a`: the only prime is `3`, and `3 ∣ z_2`
      right
      rw [hpow] at hp0
      have hp3 : p = 3 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
        (hp.dvd_of_dvd_pow hp0)
      subst hp3
      have h8 := pow_three_mod_eight a
      rw [← hpow] at h8
      have h3 : mark 1 x 0 % 3 = 0 := by
        rw [hpow]
        exact Nat.mod_eq_zero_of_dvd (dvd_pow_self 3 (by omega))
      have h8' : (2 * x + 1) % 8 = 1 ∨ (2 * x + 1) % 8 = 3 := by
        rw [← m0]
        exact_mod_cast h8
      have h3' : (2 * x + 1) % 3 = 0 := by
        rw [← m0]
        exact_mod_cast h3
      have hgoal : (2 * scalarStep 1 (scalarStep 1 x) + 1) % 3 = 0 := by
        unfold scalarStep
        split_ifs <;> omega
      rw [← m2] at hgoal
      exact_mod_cast Int.dvd_of_emod_eq_zero hgoal
    · -- `z_0 = 5^a`, `a` odd: the only prime is `5`, and `5 ∣ z_2`
      right
      rw [hpow] at hp0
      have hp5 : p = 5 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_five).mp
        (hp.dvd_of_dvd_pow hp0)
      subst hp5
      have h8 := (pow_five_mod_eight a).2 ha
      rw [← hpow] at h8
      have h5 : mark 1 x 0 % 5 = 0 := by
        rw [hpow]
        exact Nat.mod_eq_zero_of_dvd (dvd_pow_self 5 (by omega))
      have h8' : (2 * x + 1) % 8 = 5 := by
        rw [← m0]
        exact_mod_cast h8
      have h5' : (2 * x + 1) % 5 = 0 := by
        rw [← m0]
        exact_mod_cast h5
      have hgoal : (2 * scalarStep 1 (scalarStep 1 x) + 1) % 5 = 0 := by
        unfold scalarStep
        split_ifs <;> omega
      rw [← m2] at hgoal
      exact_mod_cast Int.dvd_of_emod_eq_zero hgoal

/-- The same statement in terms of `Exclusive`: the first position of the
window `(z_0, z_1, z_2)` has no exclusive prime exactly when `z_0` is a power
of `3` or an odd power of `5`. -/
theorem three_window_first_not_exclusive_iff (x : ℤ) (hx : 0 < x) :
    (∀ p : ℕ, ¬ Exclusive 1 x 0 3 (0 : Fin 3) p) ↔
      (∃ a : ℕ, 0 < a ∧ mark 1 x 0 = 3 ^ a) ∨ (∃ a : ℕ, a % 2 = 1 ∧ mark 1 x 0 = 5 ^ a) := by
  rw [← three_window_no_exclusive_iff x hx]
  constructor
  · intro h p hp hp0
    by_contra hcon
    rw [not_or] at hcon
    apply h p
    refine ⟨hp, by simpa using hp0, ?_⟩
    intro j hj
    fin_cases j
    · exact absurd rfl hj
    · simpa using hcon.1
    · simpa using hcon.2
  · rintro h p ⟨hp, hp0, hex⟩
    rcases h p hp (by simpa using hp0) with h1 | h2
    · exact hex (1 : Fin 3) (by decide) (by simpa using h1)
    · exact hex (2 : Fin 3) (by decide) (by simpa using h2)

/-- The manuscript's example: `x_0 = 62` gives the gaps `125, 63, 95`, and
`125 = 5^3` is an odd power of `5`, so the first position has no exclusive
prime. -/
theorem example_62_no_exclusive : ∀ p : ℕ, ¬ Exclusive 1 62 0 3 (0 : Fin 3) p := by
  rw [three_window_first_not_exclusive_iff 62 (by norm_num)]
  exact Or.inr ⟨3, by norm_num, by decide⟩

end ColoredCarry.ExclusivePrimes
