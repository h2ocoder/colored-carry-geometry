import ColoredCarry.PairedWindows
import ColoredCarry.ParityTwoSided
import ColoredCarry.GapCarry
import Mathlib.InformationTheory.Hamming
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Tactic

/-!
# The carry of a parity word and the paired mass identity, for every odd `Q`

Formalization of the elementary statements at the start of Section
"A power saving from paired parity windows" of
`paper/colored_carry_geometry.tex` (lines 1514–1543), for the shortened map
with an arbitrary fixed odd `Q`: `scalarStep q`, `scalarOrbit q x i`
(`Symbolic.lean`) with the hypothesis `q % 2 = 1`. The manuscript takes `Q`
positive; positivity is never used here. States are arbitrary integers.
The existing module `PairedWindows.lean` has these statements for `Q = 1`
only and the mass identity only with abstract weights.

Everything is in the namespace `ColoredCarry.PairedMass`.

## Contents

**The carry formula** (manuscript lines 1514–1519).
* `orbitCarry q x t`: `C = Σ_{j<t, x_j odd} 2^j 3^{s_t - s_j - 1}`, with
  `s_j = scalarOddCount q x j` (`GlobalClock.lean`; it equals `visits q x j`
  of `Sparsity.lean`, `scalarOddCount_eq_visits`).
* `carry_formula`: `2^t T_Q^t(x) = 3^{s_t} x + Q C`.
* `orbitCarry_nonneg`, `orbitCarry_le`, `orbitCarry_le_scaled`:
  `0 ≤ C ≤ 3^t - 2^t` and `C ≤ 3^{s_t} (2^t - 1)`; `orbitCarry_succ` is the
  recursion "appending one bit".
* `onesBefore`, `wordOnes`, `wordCarry`: `s_j`, `s_t` and `C(v)` as functions
  of a binary word `v : Fin t → Bool`; `wordCarry_parityWord`,
  `carry_formula_word`, `carry_eq_of_parityWord_eq`: the carry depends only
  on the parity word `parityWord q t x` (`ParityTwoSided.lean`);
  `wordCarry_bounds`: the bounds for every binary word.
* `lift_bits`: adding `2^j` times an odd integer preserves the first `j`
  parity bits and flips the next one; `parityWord_class`: each parity word
  occurs in exactly one class modulo `2^t`. Both are restatements of results
  of `ParityTwoSided.lean` (`scalar_parity_first_disagreement_same_den`,
  `parityWord_existsUnique`, `parityWord_eq_iff`).
* `orbitCarry_one`, `gapCarry_eq`: comparison with `PairedWindows.carry` and
  with `GapCarry.gapCarry`.

**Lemma `lem:pairedmass`** (manuscript lines 1528–1541).
* `pairWeight`, `stride_mass`: the identity with abstract weights in any
  commutative ring, for every odd `Q` (`PairedWindows.stride_mass` is the
  case `Q = 1`).
* `wordWeight p v = p^s (1-p)^{b-s}`, `pairGamma p = 2 √(p(1-p))`,
  `paired_mass`: for real `0 < p < 1`, integers `x, y`, odd strides `r, s`,
  `Σ_{i<2^b} √(π(u_i) π(v_i)) γ^{-m_i} = 1`, where `m_i` is Mathlib's
  `hammingDist` of the two parity words.
* `pairLambda p = log₂ (p/(1-p))`, `pairAlpha p = -p log₂ p - (1-p) log₂ (1-p)`
  (`pairAlpha_eq_binEntropy`), `wordWeight_eq_rpow`:
  `π(v) = 2^{-α b + λ (s - p b)}`.
* `paired_count`, `paired_count_filter`: the count
  `#C ≤ 2^{α b + λ L} γ^h`, under the hypothesis `1/2 ≤ p < 1`;
  `paired_count_fails_below_half`: the count is false for every
  `0 < p < 1/2`; `logb_three_two_bounds`, `paired_mass_log32`: the
  manuscript's `p = log_3 2` satisfies `1/2 ≤ p < 1`.

**The remark after the lemma** (manuscript line 1543).
* `half_displacement`, `equal_strides_half_displacement`: with equal strides
  and displacement `2^{b-1}` the two words differ exactly at the last index;
  `half_displacement_mass`: then `Σ_i √(π(u_i) π(v_i)) = γ`.

## Limits and deviations

* The manuscript fixes `p = log_3 2` for the whole section. The identity is
  proved for every real `0 < p < 1`; the count needs `λ ≥ 0`, which is stated
  as the explicit hypothesis `1/2 ≤ p` (true for `log_3 2`, and necessary).
* In the count, `L` is an arbitrary real and `h` a natural number.
* Nothing else of the section (Lemma `lem:onerank`, Lemma `lem:pairedsep`,
  Theorem `thm:paired`) is formalized here.
-/

namespace ColoredCarry
namespace PairedMass

open Finset

/-! ## Odd counts -/

/-- The odd count `s_j` of manuscript line 1514 does not change at an even
input (auxiliary). -/
theorem scalarOddCount_succ_even {q x : ℤ} {n : ℕ} (h : scalarOrbit q x n % 2 = 0) :
    scalarOddCount q x (n + 1) = scalarOddCount q x n := by
  simp [scalarOddCount, h]

/-- The odd count `s_j` of manuscript line 1514 increases by one at an odd
input (auxiliary). -/
theorem scalarOddCount_succ_odd {q x : ℤ} {n : ℕ} (h : scalarOrbit q x n % 2 = 1) :
    scalarOddCount q x (n + 1) = scalarOddCount q x n + 1 := by
  have h' : ¬ scalarOrbit q x n % 2 = 0 := by omega
  simp [scalarOddCount, h']

/-- At most `n` of the first `n` inputs are odd (auxiliary for the weight
`π` of manuscript line 1530). -/
theorem scalarOddCount_le (q x : ℤ) (n : ℕ) : scalarOddCount q x n ≤ n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih => rw [scalarOddCount]; split <;> omega

/-- The odd counts `s_j` of manuscript line 1514 are nondecreasing in `j`
(auxiliary). -/
theorem scalarOddCount_mono (q x : ℤ) : Monotone (scalarOddCount q x) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [scalarOddCount]
  omega

/-- The two odd counts of the project coincide: `scalarOddCount`
(`GlobalClock.lean`) and `visits` (`Sparsity.lean`). -/
theorem scalarOddCount_eq_visits (q x : ℤ) (n : ℕ) :
    scalarOddCount q x n = visits q x n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [scalarOddCount, visits, ih]

/-- The odd count is the number of odd inputs before index `n` (the `s_j` of
manuscript line 1514, "odd inputs before index `j` counted from zero"). -/
theorem scalarOddCount_eq_card (q x : ℤ) (n : ℕ) :
    scalarOddCount q x n =
      ((range n).filter fun i => scalarOrbit q x i % 2 = 1).card := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [range_add_one, filter_insert]
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x n) with h | h
    · have h' : ¬ scalarOrbit q x n % 2 = 1 := by omega
      simp only [h', ↓reduceIte]
      rw [scalarOddCount_succ_even h, ih]
    · simp only [h, ↓reduceIte]
      rw [card_insert_of_notMem (by simp), scalarOddCount_succ_odd h, ih]

/-! ## The carry of an orbit segment (manuscript lines 1514–1519) -/

/-- The carry `C = Σ_{j < t, x_j odd} 2^j 3^{s_t - s_j - 1}` of the first `t`
steps of the orbit of `x` (manuscript line 1516), `s_j` being the number of
odd inputs before index `j`. -/
def orbitCarry (q x : ℤ) (t : ℕ) : ℤ :=
  ∑ j ∈ range t, if scalarOrbit q x j % 2 = 1 then
    2 ^ j * 3 ^ (scalarOddCount q x t - scalarOddCount q x j - 1) else 0

/-- The empty word has carry `0` (manuscript line 1516 with `t = 0`). -/
@[simp] theorem orbitCarry_zero (q x : ℤ) : orbitCarry q x 0 = 0 := by
  simp [orbitCarry]

/-- Appending an even input leaves the carry unchanged (manuscript line 1518,
"appending one bit"). -/
theorem orbitCarry_succ_even {q x : ℤ} {t : ℕ} (h : scalarOrbit q x t % 2 = 0) :
    orbitCarry q x (t + 1) = orbitCarry q x t := by
  have h' : ¬ scalarOrbit q x t % 2 = 1 := by omega
  rw [orbitCarry, sum_range_succ, scalarOddCount_succ_even h]
  simp only [h', ↓reduceIte, add_zero]
  rfl

/-- Appending an odd input: `C ↦ 3 C + 2^t` (manuscript line 1518, "appending
one bit"). -/
theorem orbitCarry_succ_odd {q x : ℤ} {t : ℕ} (h : scalarOrbit q x t % 2 = 1) :
    orbitCarry q x (t + 1) = 3 * orbitCarry q x t + 2 ^ t := by
  rw [orbitCarry, sum_range_succ, scalarOddCount_succ_odd h]
  simp only [h, ↓reduceIte]
  have hlast : scalarOddCount q x t + 1 - scalarOddCount q x t - 1 = 0 := by omega
  rw [hlast, pow_zero, mul_one, orbitCarry, mul_sum]
  congr 1
  apply sum_congr rfl
  intro j hj
  by_cases hodd : scalarOrbit q x j % 2 = 1
  · simp only [hodd, ↓reduceIte]
    have hjt : j + 1 ≤ t := by simpa using hj
    have hm := scalarOddCount_mono q x hjt
    rw [scalarOddCount_succ_odd hodd] at hm
    have he : scalarOddCount q x t + 1 - scalarOddCount q x j - 1 =
        (scalarOddCount q x t - scalarOddCount q x j - 1) + 1 := by omega
    rw [he, pow_succ]
    ring
  · simp only [hodd, ↓reduceIte, mul_zero]

/-- The recursion "appending one bit" (manuscript line 1518). -/
theorem orbitCarry_succ (q x : ℤ) (t : ℕ) :
    orbitCarry q x (t + 1) =
      if scalarOrbit q x t % 2 = 0 then orbitCarry q x t
      else 3 * orbitCarry q x t + 2 ^ t := by
  rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x t) with h | h
  · simp only [h, ↓reduceIte]
    exact orbitCarry_succ_even h
  · have h' : ¬ scalarOrbit q x t % 2 = 0 := by omega
    simp only [h', ↓reduceIte]
    exact orbitCarry_succ_odd h

/-- **The carry formula** (manuscript lines 1514–1517):
`2^t T_Q^t(x) = 3^{s_t} x + Q C`, for every odd `Q`, every integer `x` and
every `t`, with `C = Σ_{j<t, x_j odd} 2^j 3^{s_t - s_j - 1}`. -/
theorem carry_formula (q x : ℤ) (hq : q % 2 = 1) (t : ℕ) :
    2 ^ t * scalarOrbit q x t =
      3 ^ scalarOddCount q x t * x + q * orbitCarry q x t := by
  induction t with
  | zero => simp [scalarOrbit, scalarOddCount]
  | succ t ih =>
    have hs : scalarOrbit q x (t + 1) = scalarStep q (scalarOrbit q x t) := rfl
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x t) with h | h
    · have h2 : 2 * scalarStep q (scalarOrbit q x t) = scalarOrbit q x t := by
        simp only [scalarStep, h, ↓reduceIte]; omega
      rw [hs, scalarOddCount_succ_even h, orbitCarry_succ_even h, pow_succ, ← ih]
      linear_combination (2 : ℤ) ^ t * h2
    · have h' : ¬ scalarOrbit q x t % 2 = 0 := by omega
      have h2 : 2 * scalarStep q (scalarOrbit q x t) =
          3 * scalarOrbit q x t + q := by
        simp only [scalarStep, h', ↓reduceIte]; omega
      rw [hs, scalarOddCount_succ_odd h, orbitCarry_succ_odd h, pow_succ, pow_succ]
      linear_combination (2 : ℤ) ^ t * h2 + 3 * ih

/-- `0 ≤ C` (manuscript line 1518). -/
theorem orbitCarry_nonneg (q x : ℤ) (t : ℕ) : 0 ≤ orbitCarry q x t := by
  apply sum_nonneg
  intro j _
  split_ifs
  · positivity
  · exact le_refl 0

/-- `C ≤ 3^t - 2^t` (manuscript line 1518, "appending one bit shows
`0 ≤ C(v) ≤ 3^t - 2^t`"). -/
theorem orbitCarry_le (q x : ℤ) (t : ℕ) : orbitCarry q x t ≤ 3 ^ t - 2 ^ t := by
  induction t with
  | zero => simp
  | succ t ih =>
    have h0 := orbitCarry_nonneg q x t
    have hp : (0 : ℤ) < 2 ^ t := by positivity
    rw [orbitCarry_succ, pow_succ, pow_succ]
    split <;> omega

/-- `C ≤ 3^{s_t} (2^t - 1)` (manuscript line 1518). -/
theorem orbitCarry_le_scaled (q x : ℤ) (t : ℕ) :
    orbitCarry q x t ≤ 3 ^ scalarOddCount q x t * (2 ^ t - 1) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hp : (1 : ℤ) ≤ 2 ^ t := one_le_pow₀ (by norm_num)
    have h3 : (1 : ℤ) ≤ 3 ^ scalarOddCount q x t := one_le_pow₀ (by norm_num)
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x t) with h | h
    · rw [orbitCarry_succ_even h, scalarOddCount_succ_even h, pow_succ]
      nlinarith
    · rw [orbitCarry_succ_odd h, scalarOddCount_succ_odd h, pow_succ, pow_succ]
      nlinarith

/-- The carry of this file for `Q = 1` is the carry of `PairedWindows.lean`
(manuscript line 1516 with `Q = 1`). -/
theorem orbitCarry_one (x : ℤ) (t : ℕ) :
    orbitCarry 1 x t = PairedWindows.carry x t := by
  have h := carry_formula 1 x (by decide) t
  rw [scalarOddCount_eq_visits] at h
  unfold PairedWindows.carry
  linear_combination -h

/-- Relation of the carry of manuscript line 1516 with the gap carry of
`GapCarry.lean` (manuscript `eq:gapcarry`, the carry of `z = 2 x + Q`):
`C^{gap} = 2 C + 2^t - 3^{s_t}`. -/
theorem gapCarry_eq (q x : ℤ) (t : ℕ) :
    GapCarry.gapCarry q x t =
      2 * orbitCarry q x t + 2 ^ t - 3 ^ scalarOddCount q x t := by
  induction t with
  | zero => simp [scalarOddCount]
  | succ t ih =>
    rw [GapCarry.gapCarry_succ, ih]
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x t) with h | h
    · rw [orbitCarry_succ_even h, scalarOddCount_succ_even h]
      simp only [h, ↓reduceIte]
      ring
    · have h' : ¬ scalarOrbit q x t % 2 = 0 := by omega
      rw [orbitCarry_succ_odd h, scalarOddCount_succ_odd h]
      simp only [h', ↓reduceIte]
      ring

/-! ## The carry as a function of the parity word -/

/-- `s_j`: the number of ones of the word `v` before index `j` (indices from
zero). -/
def onesBefore {t : ℕ} (v : Fin t → Bool) (j : ℕ) : ℕ :=
  (univ.filter fun i : Fin t => (i : ℕ) < j ∧ v i = true).card

/-- The number of ones of a binary word. -/
def wordOnes {t : ℕ} (v : Fin t → Bool) : ℕ :=
  (univ.filter fun i : Fin t => v i = true).card

/-- `s_t` is the number of ones (notation of manuscript line 1514). -/
theorem onesBefore_length {t : ℕ} (v : Fin t → Bool) :
    onesBefore v t = wordOnes v := by
  unfold onesBefore wordOnes
  congr 1
  ext i
  simp

/-- A word of length `t` has at most `t` ones (auxiliary for the weight `π`
of manuscript line 1530). -/
theorem wordOnes_le {t : ℕ} (v : Fin t → Bool) : wordOnes v ≤ t := by
  unfold wordOnes
  calc (univ.filter fun i : Fin t => v i = true).card
      ≤ (univ : Finset (Fin t)).card := card_filter_le _ _
    _ = t := by simp

/-- The carry `C(v) = Σ_{j : v_j = 1} 2^j 3^{s_t - s_j - 1}` of a parity word
`v` of length `t` (manuscript line 1516). It is a function of the word
alone. -/
def wordCarry {t : ℕ} (v : Fin t → Bool) : ℤ :=
  ∑ j : Fin t, if v j = true then
    2 ^ (j : ℕ) * 3 ^ (wordOnes v - onesBefore v j - 1) else 0

/-- The ones of the parity word before index `j ≤ t` are the odd inputs
before index `j` (the `s_j` of manuscript line 1514). -/
theorem onesBefore_parityWord (q x : ℤ) {t j : ℕ} (hj : j ≤ t) :
    onesBefore (parityWord q t x) j = scalarOddCount q x j := by
  rw [scalarOddCount_eq_card, onesBefore]
  apply card_bij (fun (i : Fin t) _ => i.val)
  · intro i hi
    simp only [mem_filter, mem_univ, true_and, parityWord_apply] at hi
    simp only [mem_filter, mem_range]
    exact hi
  · intro a _ b _ h
    exact Fin.ext h
  · intro k hk
    simp only [mem_filter, mem_range] at hk
    refine ⟨⟨k, by omega⟩, ?_, rfl⟩
    simp only [mem_filter, mem_univ, true_and, parityWord_apply]
    exact hk

/-- The number of ones of the length-`t` parity word of `x` is the number of
odd inputs among the first `t` (the `s_t` of manuscript line 1514). -/
theorem wordOnes_parityWord (q x : ℤ) (t : ℕ) :
    wordOnes (parityWord q t x) = scalarOddCount q x t := by
  rw [← onesBefore_length, onesBefore_parityWord q x (le_refl t)]

/-- The carry of an orbit segment is the carry of its parity word (manuscript
line 1516: `C(v)` is a function of the word). -/
theorem wordCarry_parityWord (q x : ℤ) (t : ℕ) :
    wordCarry (parityWord q t x) = orbitCarry q x t := by
  rw [orbitCarry, ← Fin.sum_univ_eq_sum_range
    (fun j => if scalarOrbit q x j % 2 = 1 then
      (2 : ℤ) ^ j * 3 ^ (scalarOddCount q x t - scalarOddCount q x j - 1) else 0) t,
    wordCarry]
  apply sum_congr rfl
  intro j _
  rw [wordOnes_parityWord, onesBefore_parityWord q x j.isLt.le]
  simp only [parityWord_apply]

/-- **The carry formula in word form** (manuscript lines 1514–1517): for a
state `x` with length-`t` parity word `v`,
`2^t T_Q^t(x) = 3^{s_t} x + Q C(v)`, where `s_t` is the number of ones of `v`
and `C(v)` depends on the word only. -/
theorem carry_formula_word (q x : ℤ) (hq : q % 2 = 1) (t : ℕ) :
    2 ^ t * scalarOrbit q x t =
      3 ^ wordOnes (parityWord q t x) * x + q * wordCarry (parityWord q t x) := by
  rw [wordOnes_parityWord, wordCarry_parityWord]
  exact carry_formula q x hq t

/-- **The carry depends only on the parity word** (manuscript line 1514,
"`C(v)`"): two states with the same length-`t` parity word, even for two
different parameters `Q`, `Q'`, have the same carry and the same odd
count. -/
theorem carry_eq_of_parityWord_eq (q q' x y : ℤ) (t : ℕ)
    (h : parityWord q t x = parityWord q' t y) :
    orbitCarry q x t = orbitCarry q' y t ∧
      scalarOddCount q x t = scalarOddCount q' y t := by
  rw [← wordCarry_parityWord, ← wordCarry_parityWord, ← wordOnes_parityWord,
    ← wordOnes_parityWord, h]
  exact ⟨rfl, rfl⟩

/-- Every binary word of length `t` is the parity word of some integer (for
`Q = 1`); from `parityWord_residue_bijective` (manuscript line 1518, "each
parity word occurs …"). -/
theorem exists_parityWord_eq {t : ℕ} (v : Fin t → Bool) :
    ∃ x : ℤ, parityWord 1 t x = v := by
  obtain ⟨x, hx⟩ := (parityWord_residue_bijective 1 (by decide) t).2 v
  exact ⟨(x.val : ℤ), hx⟩

/-- **Bounds for the carry of every word** (manuscript line 1518):
`0 ≤ C(v) ≤ 3^t - 2^t` and `C(v) ≤ 3^{s_t} (2^t - 1)` for every binary word
`v` of length `t` with `s_t` ones. -/
theorem wordCarry_bounds {t : ℕ} (v : Fin t → Bool) :
    0 ≤ wordCarry v ∧ wordCarry v ≤ 3 ^ t - 2 ^ t ∧
      wordCarry v ≤ 3 ^ wordOnes v * (2 ^ t - 1) := by
  obtain ⟨x, rfl⟩ := exists_parityWord_eq v
  rw [wordCarry_parityWord, wordOnes_parityWord]
  exact ⟨orbitCarry_nonneg 1 x t, orbitCarry_le 1 x t, orbitCarry_le_scaled 1 x t⟩

/-- **Adding `2^j` (times an odd integer) preserves the first `j` parity bits
and flips the next one** (manuscript line 1518), for every odd `Q`. This is
`PairedWindows.lift_bits` for general odd `Q`; it is a restatement of
`scalar_parity_first_disagreement_same_den`. -/
theorem lift_bits (q : ℤ) (hq : q % 2 = 1) (j : ℕ) (x u : ℤ) (hu : u % 2 = 1) :
    (∀ i < j, scalarOrbit q (x + 2 ^ j * u) i % 2 = scalarOrbit q x i % 2) ∧
      scalarOrbit q (x + 2 ^ j * u) j % 2 ≠ scalarOrbit q x j % 2 := by
  apply scalar_parity_first_disagreement_same_den q hq (x + 2 ^ j * u) x j
  · exact ⟨u, by ring⟩
  · rintro ⟨c, hc⟩
    have h2 : (2 : ℤ) ^ j * u = 2 ^ j * (2 * c) := by
      rw [pow_succ] at hc
      linear_combination hc
    have h3 : u = 2 * c := mul_left_cancel₀ (by positivity) h2
    omega

/-- **Each parity word occurs in exactly one class modulo `2^t`** (manuscript
line 1518), for every odd `Q`: for every binary word `v` of length `t` there
is a residue `0 ≤ x₀ < 2^t` such that the integers with parity word `v` are
exactly those congruent to `x₀` modulo `2^t`. Obtained from
`parityWord_existsUnique` and `parityWord_eq_iff` (`ParityTwoSided.lean`). -/
theorem parityWord_class (q : ℤ) (hq : q % 2 = 1) (t : ℕ) (v : Fin t → Bool) :
    ∃ x₀ : ℤ, 0 ≤ x₀ ∧ x₀ < 2 ^ t ∧
      ∀ x : ℤ, parityWord q t x = v ↔ (2 : ℤ) ^ t ∣ x - x₀ := by
  obtain ⟨x₀, ⟨h0, h1, hw⟩, _⟩ := parityWord_existsUnique q hq t v
  refine ⟨x₀, h0, h1, fun x => ?_⟩
  rw [← hw]
  exact parityWord_eq_iff q hq t x x₀

/-! ## The paired mass identity with abstract weights, for every odd `Q` -/

section Weights
variable {R : Type*} [CommRing R]

/-- The product over the first `k` positions of the pair factors
`PairedWindows.factor u v` (`2u` for a bit pair `00`, `2v` for `11`, `u + v`
for `01` and `10`), along the orbits of `x` and `y` under `scalarStep q`.
For `q = 1` this is `PairedWindows.weight`. -/
def pairWeight (q : ℤ) (u v : R) (x y : ℤ) : ℕ → R
  | 0 => 1
  | k + 1 => pairWeight q u v x y k *
      PairedWindows.factor u v (scalarOrbit q x k) (scalarOrbit q y k)

/-- For `Q = 1` the weight is `PairedWindows.weight` (compatibility with the
existing form of `lem:pairedmass`). -/
theorem pairWeight_one (u v : R) (x y : ℤ) (k : ℕ) :
    pairWeight 1 u v x y k = PairedWindows.weight u v x y k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pairWeight, PairedWindows.weight, ih]

/-- The weight depends only on the two parity prefixes (auxiliary for
`lem:pairedmass`: "each split … preserves both old prefixes", manuscript
line 1540). -/
theorem pairWeight_congr (q : ℤ) (u v : R) (x y x' y' : ℤ) (k : ℕ)
    (hx : ∀ i < k, scalarOrbit q x' i % 2 = scalarOrbit q x i % 2)
    (hy : ∀ i < k, scalarOrbit q y' i % 2 = scalarOrbit q y i % 2) :
    pairWeight q u v x' y' k = pairWeight q u v x y k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [pairWeight, PairedWindows.factor, hx k (by omega), hy k (by omega),
      ih (fun i h => hx i (by omega)) (fun i h => hy i (by omega))]

/-- **Paired mass with abstract weights, any odd `Q`, two odd strides**
(the generalization of `PairedWindows.stride_mass` from `Q = 1` to every odd
`Q`; manuscript `lem:pairedmass`, lines 1533–1541, unnormalized form). -/
theorem stride_mass (q : ℤ) (hq : q % 2 = 1) (u v : R) (x y r s : ℤ)
    (hr : r % 2 = 1) (hs : s % 2 = 1) (k : ℕ) :
    (∑ i ∈ range (2 ^ k), pairWeight q u v (x + r * i) (y + s * i) k) =
      (2 * (u + v)) ^ k := by
  induction k with
  | zero => simp [pairWeight]
  | succ k ih =>
    rw [pow_succ (2 : ℕ), Nat.mul_two, sum_range_add, ← sum_add_distrib,
      pow_succ, ← ih, sum_mul]
    apply sum_congr rfl
    intro i _
    rw [Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat]
    have ex : x + r * (2 ^ k + (i : ℤ)) = (x + r * i) + 2 ^ k * r := by ring
    have ey : y + s * (2 ^ k + (i : ℤ)) = (y + s * i) + 2 ^ k * s := by ring
    obtain ⟨lx, hx⟩ := lift_bits q hq k (x + r * i) r hr
    obtain ⟨ly, hy⟩ := lift_bits q hq k (y + s * i) s hs
    rw [ex, ey]
    simp only [pairWeight]
    rw [pairWeight_congr q u v _ _ _ _ k lx ly, ← mul_add,
      PairedWindows.split_factor u v _ _ _ _ hx hy]

end Weights

/-- The abstract weight is nonnegative for nonnegative `u, v` (auxiliary for
`lem:pairedmass`). -/
theorem pairWeight_nonneg {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q : ℤ) (u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (x y : ℤ) (b : ℕ) : 0 ≤ pairWeight q u v x y b := by
  induction b with
  | zero => simp [pairWeight]
  | succ b ih =>
    rw [pairWeight]
    apply mul_nonneg ih
    unfold PairedWindows.factor
    split_ifs <;> positivity

/-! ## The manuscript's form of `lem:pairedmass` -/

/-- The counting weight `π(v) = p^s (1-p)^{b-s}` of a binary word `v` of
length `b` with `s` ones (manuscript line 1530). -/
noncomputable def wordWeight (p : ℝ) {b : ℕ} (v : Fin b → Bool) : ℝ :=
  p ^ wordOnes v * (1 - p) ^ (b - wordOnes v)

/-- `γ = 2 √(p (1 - p))` (manuscript line 1534). -/
noncomputable def pairGamma (p : ℝ) : ℝ := 2 * Real.sqrt (p * (1 - p))

/-- The number of indices `i < n` at which the parities of the orbits of `x`
and `y` differ. -/
def mismatchCount (q x y : ℤ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => mismatchCount q x y n +
      if scalarOrbit q x n % 2 = scalarOrbit q y n % 2 then 0 else 1

/-- The mismatch count is the number of indices `i < n` with different
parities (the Hamming distance `m_i` of manuscript line 1534, see
`hammingDist_parityWord`). -/
theorem mismatchCount_eq_card (q x y : ℤ) (n : ℕ) :
    mismatchCount q x y n =
      ((range n).filter fun i =>
        scalarOrbit q x i % 2 ≠ scalarOrbit q y i % 2).card := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [range_add_one, filter_insert, mismatchCount]
    by_cases h : scalarOrbit q x n % 2 = scalarOrbit q y n % 2
    · simp only [h, ne_eq, not_true_eq_false, ↓reduceIte, add_zero]
      exact ih
    · simp only [h, ne_eq, not_false_eq_true, ↓reduceIte]
      rw [card_insert_of_notMem (by simp), ih]

/-- Two parity words differ at an index iff the two states have different
parities there (auxiliary for the Hamming distance of manuscript line
1534). -/
theorem parityWord_ne_iff (q : ℤ) (b : ℕ) (x y : ℤ) (i : Fin b) :
    parityWord q b x i ≠ parityWord q b y i ↔
      scalarOrbit q x i % 2 ≠ scalarOrbit q y i % 2 := by
  simp only [parityWord, ne_eq, decide_eq_decide]
  omega

/-- The Hamming distance `m_i` of two parity words (manuscript line 1534) is
the number of indices at which the parities of the two orbits differ. -/
theorem hammingDist_parityWord (q x y : ℤ) (b : ℕ) :
    hammingDist (parityWord q b x) (parityWord q b y) = mismatchCount q x y b := by
  rw [mismatchCount_eq_card, hammingDist]
  apply card_bij (fun (i : Fin b) _ => i.val)
  · intro i hi
    simp only [mem_filter, mem_univ, true_and] at hi
    simp only [mem_filter, mem_range]
    exact ⟨i.isLt, (parityWord_ne_iff q b x y i).mp hi⟩
  · intro a _ c _ h
    exact Fin.ext h
  · intro k hk
    simp only [mem_filter, mem_range] at hk
    refine ⟨⟨k, hk.1⟩, ?_, rfl⟩
    simp only [mem_filter, mem_univ, true_and]
    exact (parityWord_ne_iff q b x y ⟨k, hk.1⟩).mpr hk.2

/-- The counting weight of the first `b` parities of the orbit of `x`. -/
private noncomputable def orbWeight (p : ℝ) (q x : ℤ) (b : ℕ) : ℝ :=
  p ^ scalarOddCount q x b * (1 - p) ^ (b - scalarOddCount q x b)

private theorem orbWeight_succ_even (p : ℝ) {q x : ℤ} {b : ℕ}
    (h : scalarOrbit q x b % 2 = 0) :
    orbWeight p q x (b + 1) = orbWeight p q x b * (1 - p) := by
  have hle := scalarOddCount_le q x b
  unfold orbWeight
  rw [scalarOddCount_succ_even h, Nat.succ_sub hle, pow_succ]
  ring

private theorem orbWeight_succ_odd (p : ℝ) {q x : ℤ} {b : ℕ}
    (h : scalarOrbit q x b % 2 = 1) :
    orbWeight p q x (b + 1) = orbWeight p q x b * p := by
  unfold orbWeight
  rw [scalarOddCount_succ_odd h, Nat.add_sub_add_right, pow_succ]
  ring

private theorem wordWeight_parityWord (p : ℝ) (q x : ℤ) (b : ℕ) :
    wordWeight p (parityWord q b x) = orbWeight p q x b := by
  unfold wordWeight orbWeight
  rw [wordOnes_parityWord]

/-- The polynomial identity behind `lem:pairedmass`:
`π(u) π(v) = W² (4 p (1-p))^m`, where `W` is the product of the pair factors
`1 - p` (bits `00`), `p` (bits `11`), `1/2` (bits `01`, `10`) and `m` the
number of mismatches. -/
private theorem pair_sq_identity (p : ℝ) (q x y : ℤ) (b : ℕ) :
    orbWeight p q x b * orbWeight p q y b =
      pairWeight q ((1 - p) / 2) (p / 2) x y b ^ 2 *
        (4 * (p * (1 - p))) ^ mismatchCount q x y b := by
  induction b with
  | zero => simp [orbWeight, pairWeight, mismatchCount, scalarOddCount]
  | succ b ih =>
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x b) with hx | hx <;>
      rcases Int.emod_two_eq_zero_or_one (scalarOrbit q y b) with hy | hy
    · have hf : PairedWindows.factor ((1 - p) / 2) (p / 2)
          (scalarOrbit q x b) (scalarOrbit q y b) = 1 - p := by
        simp only [PairedWindows.factor, hx, hy, ↓reduceIte]; ring
      rw [orbWeight_succ_even p hx, orbWeight_succ_even p hy, pairWeight,
        mismatchCount, hf]
      simp only [hx, hy, ↓reduceIte, add_zero]
      linear_combination (1 - p) ^ 2 * ih
    · have hf : PairedWindows.factor ((1 - p) / 2) (p / 2)
          (scalarOrbit q x b) (scalarOrbit q y b) = 1 / 2 := by
        simp only [PairedWindows.factor, hx, hy]; norm_num; ring
      rw [orbWeight_succ_even p hx, orbWeight_succ_odd p hy, pairWeight,
        mismatchCount, hf]
      simp only [hx, hy]
      norm_num
      rw [pow_succ]
      linear_combination p * (1 - p) * ih
    · have hf : PairedWindows.factor ((1 - p) / 2) (p / 2)
          (scalarOrbit q x b) (scalarOrbit q y b) = 1 / 2 := by
        simp only [PairedWindows.factor, hx, hy]; norm_num; ring
      rw [orbWeight_succ_odd p hx, orbWeight_succ_even p hy, pairWeight,
        mismatchCount, hf]
      simp only [hx, hy]
      norm_num
      rw [pow_succ]
      linear_combination p * (1 - p) * ih
    · have hf : PairedWindows.factor ((1 - p) / 2) (p / 2)
          (scalarOrbit q x b) (scalarOrbit q y b) = p := by
        simp only [PairedWindows.factor, hx, hy]; norm_num; ring
      rw [orbWeight_succ_odd p hx, orbWeight_succ_odd p hy, pairWeight,
        mismatchCount, hf]
      simp only [hx, hy, ↓reduceIte, add_zero]
      linear_combination p ^ 2 * ih

/-- `γ > 0` for `0 < p < 1` (`γ` of manuscript line 1534). -/
theorem pairGamma_pos {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) : 0 < pairGamma p := by
  have h : 0 < p * (1 - p) := mul_pos hp0 (by linarith)
  unfold pairGamma
  have := Real.sqrt_pos.mpr h
  linarith

/-- `γ² = 4 p (1 - p)` (`γ` of manuscript line 1534). -/
theorem pairGamma_sq {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) :
    pairGamma p ^ 2 = 4 * (p * (1 - p)) := by
  have h : 0 ≤ p * (1 - p) := (mul_pos hp0 (by linarith)).le
  unfold pairGamma
  rw [mul_pow, Real.sq_sqrt h]
  norm_num

/-- `γ ≤ 1` for every `0 < p < 1` (arithmetic–geometric mean; used for the
count of manuscript line 1538). -/
theorem pairGamma_le_one {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) : pairGamma p ≤ 1 := by
  have h2 := pairGamma_sq hp0 hp1
  have hpos := pairGamma_pos hp0 hp1
  nlinarith [sq_nonneg (2 * p - 1)]

/-- Each summand of `lem:pairedmass` is the product of the pair factors:
`√(π(u) π(v)) γ^{-m} = Π_j f(u_j, v_j)` with `f(0,0) = 1 - p`,
`f(1,1) = p`, `f(0,1) = f(1,0) = 1/2` (manuscript line 1540). -/
theorem summand_eq_pairWeight (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (q x y : ℤ)
    (b : ℕ) :
    Real.sqrt (wordWeight p (parityWord q b x) * wordWeight p (parityWord q b y)) *
        pairGamma p ^ (-(hammingDist (parityWord q b x) (parityWord q b y) : ℤ)) =
      pairWeight q ((1 - p) / 2) (p / 2) x y b := by
  have hg := pairGamma_pos hp0 hp1
  have hW : 0 ≤ pairWeight q ((1 - p) / 2) (p / 2) x y b :=
    pairWeight_nonneg q _ _ (by linarith) (by linarith) x y b
  have hsq : wordWeight p (parityWord q b x) * wordWeight p (parityWord q b y) =
      (pairWeight q ((1 - p) / 2) (p / 2) x y b *
        pairGamma p ^ mismatchCount q x y b) ^ 2 := by
    rw [wordWeight_parityWord, wordWeight_parityWord, pair_sq_identity,
      ← pairGamma_sq hp0 hp1]
    ring
  rw [hsq, Real.sqrt_sq (mul_nonneg hW (pow_nonneg hg.le _)), hammingDist_parityWord,
    zpow_neg, zpow_natCast, mul_assoc, mul_inv_cancel₀ (pow_ne_zero _ hg.ne'), mul_one]

/-- **Lemma `lem:pairedmass`** (manuscript lines 1533–1538), for every odd
`Q`: let `0 < p < 1`, `π(v) = p^s (1-p)^{b-s}` for a binary word of length `b`
with `s` ones, and `γ = 2 √(p(1-p))`. For integers `x, y`, odd strides `r, s`
and `u_i, v_i` the length-`b` parity words of `x + r i`, `y + s i`
(`0 ≤ i < 2^b`), with Hamming distance `m_i`,
`Σ_i √(π(u_i) π(v_i)) γ^{-m_i} = 1`. -/
theorem paired_mass (q : ℤ) (hq : q % 2 = 1) (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1)
    (x y r s : ℤ) (hr : r % 2 = 1) (hs : s % 2 = 1) (b : ℕ) :
    (∑ i ∈ range (2 ^ b),
      Real.sqrt (wordWeight p (parityWord q b (x + r * i)) *
          wordWeight p (parityWord q b (y + s * i))) *
        pairGamma p ^ (-(hammingDist (parityWord q b (x + r * i))
          (parityWord q b (y + s * i)) : ℤ))) = 1 := by
  have h := stride_mass q hq ((1 - p) / 2) (p / 2) x y r s hr hs b
  rw [show 2 * ((1 - p) / 2 + p / 2) = (1 : ℝ) by ring, one_pow] at h
  rw [← h]
  apply sum_congr rfl
  intro i _
  exact summand_eq_pairWeight p hp0 hp1 q _ _ b

/-! ## The count in `lem:pairedmass` -/

/-- `λ = log₂ (p / (1 - p))` (manuscript line 1530). -/
noncomputable def pairLambda (p : ℝ) : ℝ := Real.logb 2 (p / (1 - p))

/-- `α = H₂(p) = -p log₂ p - (1 - p) log₂ (1 - p)`, the binary entropy
(manuscript line 1503). -/
noncomputable def pairAlpha (p : ℝ) : ℝ :=
  -p * Real.logb 2 p - (1 - p) * Real.logb 2 (1 - p)

/-- `α` is Mathlib's binary entropy (natural logarithm) divided by `log 2`. -/
theorem pairAlpha_eq_binEntropy (p : ℝ) :
    pairAlpha p = Real.binEntropy p / Real.log 2 := by
  unfold pairAlpha Real.binEntropy Real.logb
  rw [Real.log_inv, Real.log_inv]
  ring

/-- `λ ≥ 0` for `1/2 ≤ p < 1` (`λ` of manuscript line 1530; used for the count
of line 1538). -/
theorem pairLambda_nonneg {p : ℝ} (hp : 1 / 2 ≤ p) (hp1 : p < 1) :
    0 ≤ pairLambda p := by
  apply Real.logb_nonneg (by norm_num)
  rw [le_div_iff₀ (by linarith)]
  linarith

/-- The identity `π(v) = 2^{-α b + λ (s - p b)}` of manuscript line 1530, for
every `0 < p < 1` and every binary word `v` of length `b` with `s` ones. -/
theorem wordWeight_eq_rpow (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) {b : ℕ}
    (v : Fin b → Bool) :
    wordWeight p v =
      (2 : ℝ) ^ (-pairAlpha p * b + pairLambda p * ((wordOnes v : ℝ) - p * b)) := by
  have h1 : (0 : ℝ) < 1 - p := by linarith
  have hle := wordOnes_le v
  have hexp : -pairAlpha p * b + pairLambda p * ((wordOnes v : ℝ) - p * b) =
      Real.logb 2 p * (wordOnes v : ℕ) +
        Real.logb 2 (1 - p) * ((b - wordOnes v : ℕ) : ℝ) := by
    unfold pairAlpha pairLambda
    rw [Real.logb_div hp0.ne' h1.ne', Nat.cast_sub hle]
    ring
  rw [hexp, Real.rpow_add (by norm_num), Real.rpow_mul (by norm_num),
    Real.rpow_mul (by norm_num), Real.rpow_logb (by norm_num) (by norm_num) hp0,
    Real.rpow_logb (by norm_num) (by norm_num) h1, Real.rpow_natCast,
    Real.rpow_natCast]
  rfl

/-- A word with at least `p b - L` ones has weight at least `2^{-(α b + λ L)}`,
provided `λ ≥ 0`, i.e. `1/2 ≤ p < 1` (manuscript line 1541, "bounding each
qualifying summand below"). -/
theorem wordWeight_ge (p : ℝ) (hp : 1 / 2 ≤ p) (hp1 : p < 1) {b : ℕ}
    (v : Fin b → Bool) (L : ℝ) (hv : p * b - L ≤ (wordOnes v : ℝ)) :
    (2 : ℝ) ^ (-(pairAlpha p * b + pairLambda p * L)) ≤ wordWeight p v := by
  rw [wordWeight_eq_rpow p (by linarith) hp1]
  apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
  have hl := pairLambda_nonneg hp hp1
  nlinarith [mul_nonneg hl (by linarith : (0 : ℝ) ≤ (wordOnes v : ℝ) - p * b + L)]

/-- **The count of `lem:pairedmass`** (manuscript line 1538, "In particular
if both odd counts must be at least `p b - L` and the distance at least `h`,
at most `2^{α b + λ L} γ^h` indices qualify"), for every odd `Q`, every real
`1/2 ≤ p < 1`, every real `L` and every natural `h`: a set `C` of indices
`i < 2^b` all of which qualify has at most `2^{α b + λ L} γ^h` elements.

The hypothesis `1/2 ≤ p` (equivalently `λ ≥ 0`) is satisfied by the
manuscript's `p = log_3 2` (`logb_three_two_bounds`); for `p < 1/2` the
statement is false, see `paired_count_fails_below_half`. -/
theorem paired_count (q : ℤ) (hq : q % 2 = 1) (p : ℝ) (hp : 1 / 2 ≤ p) (hp1 : p < 1)
    (x y r s : ℤ) (hr : r % 2 = 1) (hs : s % 2 = 1) (b : ℕ) (L : ℝ) (h : ℕ)
    (C : Finset ℕ)
    (hC : ∀ i ∈ C, i < 2 ^ b ∧
      p * b - L ≤ (wordOnes (parityWord q b (x + r * i)) : ℝ) ∧
      p * b - L ≤ (wordOnes (parityWord q b (y + s * i)) : ℝ) ∧
      h ≤ hammingDist (parityWord q b (x + r * i)) (parityWord q b (y + s * i))) :
    (C.card : ℝ) ≤
      (2 : ℝ) ^ (pairAlpha p * b + pairLambda p * L) * pairGamma p ^ h := by
  have hp0 : 0 < p := by linarith
  have hg := pairGamma_pos hp0 hp1
  have hg1 := pairGamma_le_one hp0 hp1
  set e : ℝ := pairAlpha p * b + pairLambda p * L with he
  have h2e : (0 : ℝ) < 2 ^ e := Real.rpow_pos_of_pos (by norm_num) e
  have hgh : (0 : ℝ) < pairGamma p ^ h := pow_pos hg h
  set T : ℕ → ℝ := fun i =>
    Real.sqrt (wordWeight p (parityWord q b (x + r * i)) *
        wordWeight p (parityWord q b (y + s * i))) *
      pairGamma p ^ (-(hammingDist (parityWord q b (x + r * i))
        (parityWord q b (y + s * i)) : ℤ)) with hT
  have hTnonneg : ∀ i, 0 ≤ T i := by
    intro i
    exact mul_nonneg (Real.sqrt_nonneg _) (zpow_nonneg hg.le _)
  have hlow : ∀ i ∈ C, ((2 : ℝ) ^ e)⁻¹ * (pairGamma p ^ h)⁻¹ ≤ T i := by
    intro i hi
    obtain ⟨_, hu, hv, hm⟩ := hC i hi
    have h1 := wordWeight_ge p hp hp1 _ L hu
    have h2 := wordWeight_ge p hp hp1 _ L hv
    rw [← he, Real.rpow_neg (by norm_num)] at h1 h2
    have hc : (0 : ℝ) ≤ ((2 : ℝ) ^ e)⁻¹ := (inv_pos.mpr h2e).le
    have hsqrt : ((2 : ℝ) ^ e)⁻¹ ≤
        Real.sqrt (wordWeight p (parityWord q b (x + r * i)) *
          wordWeight p (parityWord q b (y + s * i))) := by
      rw [Real.le_sqrt hc (mul_nonneg (hc.trans h1) (hc.trans h2)), sq]
      exact mul_le_mul h1 h2 hc (hc.trans h1)
    have hpow : (pairGamma p ^ h)⁻¹ ≤
        pairGamma p ^ (-(hammingDist (parityWord q b (x + r * i))
          (parityWord q b (y + s * i)) : ℤ)) := by
      rw [zpow_neg, zpow_natCast]
      exact inv_anti₀ (pow_pos hg _) (pow_le_pow_of_le_one hg.le hg1 hm)
    exact mul_le_mul hsqrt hpow (inv_pos.mpr hgh).le (Real.sqrt_nonneg _)
  have hsub : C ⊆ range (2 ^ b) := fun i hi => mem_range.mpr (hC i hi).1
  have hsum : (C.card : ℝ) * (((2 : ℝ) ^ e)⁻¹ * (pairGamma p ^ h)⁻¹) ≤ 1 := by
    calc (C.card : ℝ) * (((2 : ℝ) ^ e)⁻¹ * (pairGamma p ^ h)⁻¹)
        = ∑ _i ∈ C, ((2 : ℝ) ^ e)⁻¹ * (pairGamma p ^ h)⁻¹ := by
          rw [sum_const, nsmul_eq_mul]
      _ ≤ ∑ i ∈ C, T i := sum_le_sum hlow
      _ ≤ ∑ i ∈ range (2 ^ b), T i :=
          sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => hTnonneg i)
      _ = 1 := paired_mass q hq p hp0 hp1 x y r s hr hs b
  rw [← mul_inv] at hsum
  have := (mul_inv_le_iff₀ (mul_pos h2e hgh)).mp hsum
  linarith

open Classical in
/-- The count of `lem:pairedmass` for the set of all qualifying indices
(manuscript line 1538: "at most `2^{α b + λ L} γ^h` indices qualify"). -/
theorem paired_count_filter (q : ℤ) (hq : q % 2 = 1) (p : ℝ) (hp : 1 / 2 ≤ p)
    (hp1 : p < 1) (x y r s : ℤ) (hr : r % 2 = 1) (hs : s % 2 = 1) (b : ℕ) (L : ℝ)
    (h : ℕ) :
    (((range (2 ^ b)).filter fun i : ℕ =>
        p * b - L ≤ (wordOnes (parityWord q b (x + r * i)) : ℝ) ∧
        p * b - L ≤ (wordOnes (parityWord q b (y + s * i)) : ℝ) ∧
        h ≤ hammingDist (parityWord q b (x + r * i))
          (parityWord q b (y + s * i))).card : ℝ) ≤
      (2 : ℝ) ^ (pairAlpha p * b + pairLambda p * L) * pairGamma p ^ h := by
  apply paired_count q hq p hp hp1 x y r s hr hs b L h
  intro i hi
  rw [mem_filter, mem_range] at hi
  exact hi

/-- **The hypothesis `1/2 ≤ p` of `paired_count` cannot be dropped.** For
every `0 < p < 1/2`, every `b ≥ 1` and all `Q, x, y, r, s`, take `L = p b` and
`h = 0`: all `2^b` indices qualify (the conditions are `0 ≤` odd counts and
`0 ≤` distance), but the bound `2^{α b + λ L} γ^h` equals `(1 - p)^{-b} < 2^b`.
(The manuscript fixes `p = log_3 2 > 1/2`, so this is not an error of the
manuscript.) -/
theorem paired_count_fails_below_half (q : ℤ) (p : ℝ) (hp0 : 0 < p)
    (hp : p < 1 / 2) (x y r s : ℤ) (b : ℕ) (hb : 0 < b) :
    (∀ i ∈ range (2 ^ b), i < 2 ^ b ∧
      p * b - p * b ≤ (wordOnes (parityWord q b (x + r * i)) : ℝ) ∧
      p * b - p * b ≤ (wordOnes (parityWord q b (y + s * i)) : ℝ) ∧
      0 ≤ hammingDist (parityWord q b (x + r * i)) (parityWord q b (y + s * i))) ∧
    (2 : ℝ) ^ (pairAlpha p * b + pairLambda p * (p * b)) * pairGamma p ^ 0 <
      ((range (2 ^ b)).card : ℝ) := by
  have h1 : (0 : ℝ) < 1 - p := by linarith
  constructor
  · intro i hi
    refine ⟨mem_range.mp hi, ?_, ?_, Nat.zero_le _⟩
    · rw [sub_self]; exact Nat.cast_nonneg _
    · rw [sub_self]; exact Nat.cast_nonneg _
  · have hexp : pairAlpha p * b + pairLambda p * (p * b) =
        (-Real.logb 2 (1 - p)) * (b : ℝ) := by
      unfold pairAlpha pairLambda
      rw [Real.logb_div hp0.ne' h1.ne']
      ring
    rw [hexp, Real.rpow_mul (by norm_num), Real.rpow_neg (by norm_num),
      Real.rpow_logb (by norm_num) (by norm_num) h1, Real.rpow_natCast, pow_zero,
      mul_one, card_range, Nat.cast_pow, Nat.cast_ofNat]
    apply pow_lt_pow_left₀ _ (inv_pos.mpr h1).le hb.ne'
    rw [inv_lt_comm₀ h1 (by norm_num)]
    linarith

/-- The manuscript's `p = log_3 2` (line 1503) satisfies `1/2 ≤ p < 1`. -/
theorem logb_three_two_bounds : 1 / 2 ≤ Real.logb 3 2 ∧ Real.logb 3 2 < 1 := by
  constructor
  · rw [Real.le_logb_iff_rpow_le (by norm_num) (by norm_num), ← Real.sqrt_eq_rpow,
      Real.sqrt_le_left (by norm_num)]
    norm_num
  · rw [Real.logb_lt_iff_lt_rpow (by norm_num) (by norm_num), Real.rpow_one]
    norm_num

/-- `lem:pairedmass` with the manuscript's `p = log_3 2`, both the identity
and the count. -/
theorem paired_mass_log32 (q : ℤ) (hq : q % 2 = 1) (x y r s : ℤ)
    (hr : r % 2 = 1) (hs : s % 2 = 1) (b : ℕ) :
    (∑ i ∈ range (2 ^ b),
      Real.sqrt (wordWeight (Real.logb 3 2) (parityWord q b (x + r * i)) *
          wordWeight (Real.logb 3 2) (parityWord q b (y + s * i))) *
        pairGamma (Real.logb 3 2) ^ (-(hammingDist (parityWord q b (x + r * i))
          (parityWord q b (y + s * i)) : ℤ))) = 1 ∧
    ∀ (L : ℝ) (h : ℕ) (C : Finset ℕ),
      (∀ i ∈ C, i < 2 ^ b ∧
        Real.logb 3 2 * b - L ≤ (wordOnes (parityWord q b (x + r * i)) : ℝ) ∧
        Real.logb 3 2 * b - L ≤ (wordOnes (parityWord q b (y + s * i)) : ℝ) ∧
        h ≤ hammingDist (parityWord q b (x + r * i))
          (parityWord q b (y + s * i))) →
      (C.card : ℝ) ≤
        (2 : ℝ) ^ (pairAlpha (Real.logb 3 2) * b + pairLambda (Real.logb 3 2) * L) *
          pairGamma (Real.logb 3 2) ^ h := by
  obtain ⟨h1, h2⟩ := logb_three_two_bounds
  exact ⟨paired_mass q hq _ (by linarith) h2 x y r s hr hs b,
    fun L h C hC => paired_count q hq _ h1 h2 x y r s hr hs b L h C hC⟩

/-! ## Equal strides and displacement `2^{b-1}` (the remark after `lem:pairedmass`) -/

/-- **Displacement `2^{b-1}`** (manuscript line 1543): for `b ≥ 1` the
length-`b` parity words of `z` and `z + 2^{b-1}` differ exactly at the last
index `b - 1`; in particular their Hamming distance is `1`. -/
theorem half_displacement (q : ℤ) (hq : q % 2 = 1) (b : ℕ) (hb : 0 < b) (z : ℤ) :
    (∀ j : Fin b, parityWord q b z j ≠ parityWord q b (z + 2 ^ (b - 1)) j ↔
        (j : ℕ) = b - 1) ∧
      hammingDist (parityWord q b z) (parityWord q b (z + 2 ^ (b - 1))) = 1 := by
  obtain ⟨hlow, htop⟩ := lift_bits q hq (b - 1) z 1 (by decide)
  rw [mul_one] at hlow htop
  have hiff : ∀ j : Fin b,
      parityWord q b z j ≠ parityWord q b (z + 2 ^ (b - 1)) j ↔ (j : ℕ) = b - 1 := by
    intro j
    rw [parityWord_ne_iff]
    constructor
    · intro hne
      by_contra hj
      have hlt : (j : ℕ) < b - 1 := by have := j.isLt; omega
      exact hne (hlow j hlt).symm
    · intro hj
      rw [hj]
      exact fun h => htop h.symm
  refine ⟨hiff, ?_⟩
  rw [hammingDist, card_eq_one]
  refine ⟨⟨b - 1, by omega⟩, ?_⟩
  ext j
  simp only [mem_filter, mem_univ, true_and, mem_singleton, hiff j, Fin.ext_iff]

/-- **The remark after `lem:pairedmass`** (manuscript line 1543: "With equal
strides and displacement `2^{b-1}` every pair differs at just the last bit"):
for `y = x + 2^{b-1}`, `s = r`, `b ≥ 1` and every index `i`, the words `u_i`,
`v_i` differ exactly at the index `b - 1`, so `m_i = 1`. (Neither the range of
`i` nor the parity of the stride matters here.) -/
theorem equal_strides_half_displacement (q : ℤ) (hq : q % 2 = 1) (b : ℕ)
    (hb : 0 < b) (x r : ℤ) (i : ℕ) :
    (∀ j : Fin b, parityWord q b (x + r * i) j ≠
        parityWord q b ((x + 2 ^ (b - 1)) + r * i) j ↔ (j : ℕ) = b - 1) ∧
      hammingDist (parityWord q b (x + r * i))
        (parityWord q b ((x + 2 ^ (b - 1)) + r * i)) = 1 := by
  have e : (x + 2 ^ (b - 1)) + r * (i : ℤ) = (x + r * i) + 2 ^ (b - 1) := by ring
  rw [e]
  exact half_displacement q hq b hb (x + r * i)

/-- With equal odd strides and displacement `2^{b-1}` (`b ≥ 1`) every pair
has exactly one mismatch, so `lem:pairedmass` reads
`Σ_{i<2^b} √(π(u_i) π(v_i)) = γ` (manuscript line 1543, "a single pair need
not exhibit many mismatches"). -/
theorem half_displacement_mass (q : ℤ) (hq : q % 2 = 1) (p : ℝ) (hp0 : 0 < p)
    (hp1 : p < 1) (x r : ℤ) (hr : r % 2 = 1) (b : ℕ) (hb : 0 < b) :
    (∑ i ∈ range (2 ^ b),
      Real.sqrt (wordWeight p (parityWord q b (x + r * i)) *
        wordWeight p (parityWord q b ((x + 2 ^ (b - 1)) + r * i)))) =
      pairGamma p := by
  have h := paired_mass q hq p hp0 hp1 x (x + 2 ^ (b - 1)) r r hr hr b
  have hg := pairGamma_pos hp0 hp1
  have hterm : ∀ i ∈ range (2 ^ b),
      Real.sqrt (wordWeight p (parityWord q b (x + r * i)) *
          wordWeight p (parityWord q b ((x + 2 ^ (b - 1)) + r * i))) *
        pairGamma p ^ (-(hammingDist (parityWord q b (x + r * i))
          (parityWord q b ((x + 2 ^ (b - 1)) + r * i)) : ℤ)) =
      Real.sqrt (wordWeight p (parityWord q b (x + r * i)) *
          wordWeight p (parityWord q b ((x + 2 ^ (b - 1)) + r * i))) *
        (pairGamma p)⁻¹ := by
    intro i _
    rw [(equal_strides_half_displacement q hq b hb x r i).2]
    simp
  rw [sum_congr rfl hterm, ← sum_mul] at h
  exact (mul_inv_eq_one₀ hg.ne').mp h

/-! ## Sanity checks on concrete data -/

/-- `Q = 3`, `x = 5`: the orbit is `5, 9, 15, 24, 12`, the parity word `1110`,
`s_4 = 3`, `C = 9 + 6 + 4 = 19` and `2^4 · 12 = 3^3 · 5 + 3 · 19`. -/
example : scalarOrbit 3 5 4 = 12 ∧ scalarOddCount 3 5 4 = 3 ∧
    orbitCarry 3 5 4 = 19 ∧ wordCarry ![true, true, true, false] = 19 := by
  decide

/-- A negative start: `Q = 5`, `x = -7`: the orbit is `-7, -8, -4`, the word
`10`, `C = 1` and `2^2 · (-4) = 3 · (-7) + 5 · 1`. -/
example : scalarOrbit 5 (-7) 2 = -4 ∧ scalarOddCount 5 (-7) 2 = 1 ∧
    orbitCarry 5 (-7) 2 = 1 := by
  decide

#print axioms carry_formula
#print axioms half_displacement_mass
#print axioms carry_formula_word
#print axioms wordCarry_bounds
#print axioms parityWord_class
#print axioms stride_mass
#print axioms paired_mass
#print axioms paired_count
#print axioms paired_count_filter
#print axioms paired_count_fails_below_half
#print axioms paired_mass_log32
#print axioms equal_strides_half_displacement

end PairedMass
end ColoredCarry
