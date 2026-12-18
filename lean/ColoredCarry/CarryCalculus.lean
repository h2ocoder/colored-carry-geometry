import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.List.GetD
import Mathlib.Data.List.Rotate
import Mathlib.Tactic
import ColoredCarry.EndpointDefect

/-!
# Word-level calculus of the scalar carry `ResonantClosure.C`

The manuscript (`paper/colored_carry_geometry.tex`) attaches to a binary word
`w` of length `n` with `s` ones at positions `j_0 < … < j_{s-1}` the carry
`H(w) = ∑ 3^{s-1-i} 2^{j_i}` and the denominator `D = 2^n - 3^s`
(eq:weights, line 50).  In Lean these are `ResonantClosure.C w n` and
`ResonantClosure.D w n` for an infinite word `w : ℕ → Bool` of which only the
first `n` letters matter (`C_congr`, `D_congr`); `C_eq_sum` proves that `C`
is the sum of eq:weights.  The carry is *not* redefined here: every statement
is about `ResonantClosure.C`.

Convention.  A subword is a shifted word `shift w m = fun i => w (i + m)`,
so the concatenation `uv` with `|u| = m`, `|v| = k` is the word `w` read to
length `m + k`, with `u = w` to length `m` and `v = shift w m` to length `k`.
Cyclic rotation of the first `n` letters is `rot n k w = fun i => w ((i + k) % n)`.
A finite-list interface (`ofList`, `carry`, `ones`, `denom`, `cancel`) is
derived from the word-level statements; it is defined through `C`, `oddCount`,
`D`, and `carry_prefixList` etc. show the converse agreement.

Contents (manuscript lines are recorded in each docstring).
* K1 `C_add`, `C_add_three`, `D_add`, `carry_append`:
  `C(uv) = 3^{s(v)} C(u) + 2^{|u|} C(v)`.
* K2 `C_emod_two`, `carry_emod_two`: the parity of the carry of a nonempty
  word is its first letter.
* K3 `C_nonneg`, `C_lower`, `C_le`, `C_lt_weight`, `C_add_pow_le_three_pow`,
  with the words attaining the two sharp bounds (`C_upper_attained`,
  `C_lower_attained`).
* K4 `word_eq_of_carry_eq`, `list_eq_of_carry_eq`: length, odd count and carry
  determine the word; `carry_collision` shows that the odd count cannot be
  dropped.
* K5 `C_slide`, `C_slide_of_eq`, `C_rot`, `carry_rotate_one`: one-letter
  rotation identity; `G_slide`, `G_stretch`, `G_rot`, `cancel_rotate`:
  invariance of `G = gcd(C, |D|)` under rotation, with no extra hypothesis;
  `D_isCoprime_six`: `gcd(D, 6) = 1` for `s > 0`.
* K6 consumers, all fully proved:
  - `cancelpack`, `cancelpack_adjacent`, `cancelpack_distance_two`: the first
    display of `thm:cancelpack` and coprimality at distances one and two;
  - `suffix_unique`: the suffix-uniqueness step of `thm:gcdlaw`;
  - `shared_suffix_test_loops`, `shared_suffix_bound_loops` (and the variants
    `shared_suffix_test`, `shared_suffix_bound` with a prescribed intermediate
    residue), `joining_path_identity`, `joining_path_dvd`, `joining_path_odd`,
    `joining_path_test`: the two tests in the proof of `thm:two_branch`;
    `carry_append_three`: the three-word formula of `thm:interlace`;
  - `C_swap`, `carry_swap`, `G_eq_one_of_swap`, `mech_swap`, `G_mech`,
    `mech_no_cycle`: the balanced-word obstruction for mechanical words of
    coprime clocks;
  - `rot_agreement_two`, `rot_agreement_two_le`, `rot_agreement_three`,
    `rot_eq_of_carry_eq`: the agreement-run divisibility used in the
    near-mechanical and anchored denominator theorems.

Limits.  Nothing here is probabilistic or asymptotic.  The product budget
`eq:cancelbudget` and the counting assertion of `thm:cancelpack` are in
`CancelBudget.lean`.  Not formalized: the graph case analysis of
`thm:two_branch` (only its two
arithmetic tests are proved) and its tensor-rank assertion; the certificate
and the excursion argument of `thm:interlace`; the reduction of balanced
words to mechanical words (manuscript lines 3676–3683); the size bounds
`H_i ≤ s 2^n 3^{b-1}` and the mismatch counts of the near-mechanical and
anchored denominator theorems, hence those theorems themselves; all of
`thm:gcdlaw` except the suffix-uniqueness step.  `Arc` is a congruence
between integers modulo `m`; its labels are not tied to parities, as for
`ResonantClosure.Walk`.
-/

namespace ColoredCarry
namespace CarryCalculus

open ResonantClosure

/-! ### Shifts and elementary unfolding lemmas -/

/-- The word read from position `m` on: `shift w m = fun i => w (i + m)`. -/
def shift (w : ℕ → Bool) (m : ℕ) : ℕ → Bool := fun i => w (i + m)

/-- Unfolding lemma for `shift` (auxiliary; no manuscript counterpart). -/
theorem shift_apply (w : ℕ → Bool) (m i : ℕ) : shift w m i = w (i + m) := rfl

/-- Shifting by zero does nothing (auxiliary). -/
theorem shift_zero (w : ℕ → Bool) : shift w 0 = w := rfl

/-- Shifts compose additively (auxiliary). -/
theorem shift_shift (w : ℕ → Bool) (a b : ℕ) :
    shift (shift w a) b = shift w (a + b) := by
  funext i
  simp only [shift_apply]
  congr 1
  omega

/-- The multiplier of an even letter is `1` (auxiliary). -/
theorem mult_false : (multiplier false : ℤ) = 1 := by simp [multiplier]

/-- The multiplier of an odd letter is `3` (auxiliary). -/
theorem mult_true : (multiplier true : ℤ) = 3 := by simp [multiplier]

/-- The digit of an even letter is `0` (auxiliary). -/
theorem digit_false : digit false = 0 := by simp [digit]

/-- The digit of an odd letter is `1` (auxiliary). -/
theorem digit_true : digit true = 1 := by simp [digit]

/-- The carry of the empty word is `0` (unfolding of `ResonantClosure.C`). -/
theorem C_zero (w : ℕ → Bool) : C w 0 = 0 := rfl

/-- The defining recursion of `ResonantClosure.C` (appending one letter). -/
theorem C_succ (w : ℕ → Bool) (n : ℕ) :
    C w (n + 1) = (multiplier (w n) : ℤ) * C w n + 2 ^ n * digit (w n) := rfl

/-- Appending an even letter does not change the carry. -/
theorem C_succ_false (w : ℕ → Bool) (n : ℕ) (h : w n = false) :
    C w (n + 1) = C w n := by
  rw [C_succ, h, mult_false, digit_false]
  ring

/-- Appending an odd letter at position `n`: `C ↦ 3 C + 2^n`. -/
theorem C_succ_true (w : ℕ → Bool) (n : ℕ) (h : w n = true) :
    C w (n + 1) = 3 * C w n + 2 ^ n := by
  rw [C_succ, h, mult_true, digit_true]
  ring

/-- The odd count of the empty word is `0` (unfolding of `oddCount`). -/
theorem oddCount_zero (w : ℕ → Bool) : oddCount w 0 = 0 := rfl

/-- The defining recursion of `oddCount`. -/
theorem oddCount_succ (w : ℕ → Bool) (n : ℕ) :
    oddCount w (n + 1) = oddCount w n + if w n then 1 else 0 := rfl

/-- Appending an even letter does not change the odd count. -/
theorem oddCount_succ_false (w : ℕ → Bool) (n : ℕ) (h : w n = false) :
    oddCount w (n + 1) = oddCount w n := by
  rw [oddCount_succ, h]
  simp

/-- Appending an odd letter increases the odd count by one. -/
theorem oddCount_succ_true (w : ℕ → Bool) (n : ℕ) (h : w n = true) :
    oddCount w (n + 1) = oddCount w n + 1 := by
  rw [oddCount_succ, h]
  simp

/-- The odd count of a word of length `n` is at most `n`. -/
theorem oddCount_le_length (w : ℕ → Bool) (n : ℕ) : oddCount w n ≤ n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih =>
    cases h : w n
    · rw [oddCount_succ_false w n h]; omega
    · rw [oddCount_succ_true w n h]; omega

/-- Only the first `n` letters matter for the odd count. -/
theorem oddCount_congr {w w' : ℕ → Bool} {n : ℕ} (h : ∀ i < n, w i = w' i) :
    oddCount w n = oddCount w' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [oddCount_succ, oddCount_succ, ih (fun i hi => h i (by omega)), h n (by omega)]

/-- Only the first `n` letters matter for the carry. -/
theorem C_congr {w w' : ℕ → Bool} {n : ℕ} (h : ∀ i < n, w i = w' i) :
    C w n = C w' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [C_succ, C_succ, ih (fun i hi => h i (by omega)), h n (by omega)]

/-- Only the first `n` letters matter for the denominator. -/
theorem D_congr {w w' : ℕ → Bool} {n : ℕ} (h : ∀ i < n, w i = w' i) :
    D w n = D w' n := by
  unfold D
  rw [oddCount_congr h]

/-! ### K1. Concatenation -/

/-- Additivity of the odd count under concatenation: `s(uv) = s(u) + s(v)`. -/
theorem oddCount_add (w : ℕ → Bool) (m k : ℕ) :
    oddCount w (m + k) = oddCount w m + oddCount (shift w m) k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have h1 : oddCount w (m + (k + 1)) =
        oddCount w (m + k) + if w (m + k) then 1 else 0 := rfl
    have h2 : oddCount (shift w m) (k + 1) =
        oddCount (shift w m) k + if w (k + m) then 1 else 0 := rfl
    rw [h1, h2, ih, Nat.add_comm k m, Nat.add_assoc]

/-- **K1, concatenation law** (manuscript line 3200, `thm:gcdlaw`:
`H(uv) = 3^{s(v)} H(u) + 2^{|u|} H(v)`; line 4765, `thm:two_branch`:
`C_{PQ} = 3^{s_Q} C_P + 2^{|P|} C_Q`; also used at 3109 and 3149).
Here `u` is `w` to length `m` and `v` is `shift w m` to length `k`. -/
theorem C_add (w : ℕ → Bool) (m k : ℕ) :
    C w (m + k) =
      3 ^ oddCount (shift w m) k * C w m + 2 ^ m * C (shift w m) k := by
  induction k with
  | zero =>
    have h0 : C w (m + 0) = C w m := rfl
    rw [h0, C_zero, oddCount_zero]
    ring
  | succ k ih =>
    have h1 : C w (m + (k + 1)) =
        (multiplier (w (m + k)) : ℤ) * C w (m + k) + 2 ^ (m + k) * digit (w (m + k)) := rfl
    have h2 : C (shift w m) (k + 1) =
        (multiplier (w (k + m)) : ℤ) * C (shift w m) k + 2 ^ k * digit (w (k + m)) := rfl
    have h3 : oddCount (shift w m) (k + 1) =
        oddCount (shift w m) k + if w (k + m) then 1 else 0 := rfl
    rw [h1, h2, h3, ih, Nat.add_comm k m]
    cases w (m + k)
    · rw [mult_false, digit_false]
      simp
    · rw [mult_true, digit_true]
      simp only [↓reduceIte]
      ring

/-- The denominator of a concatenation:
`D(uv) = 2^{|u|} D(v) + 3^{s(v)} D(u)`. -/
theorem D_add (w : ℕ → Bool) (m k : ℕ) :
    D w (m + k) =
      2 ^ m * D (shift w m) k + 3 ^ oddCount (shift w m) k * D w m := by
  unfold D
  rw [oddCount_add, pow_add, pow_add]
  ring

/-- The affine numerator of a concatenation: the numerator of `uv` at `x` is
`3^{s(v)}` times the numerator of `u` at `x`, plus `2^{|u|} C(v)`. -/
theorem numerator_add (w : ℕ → Bool) (x : ℤ) (m k : ℕ) :
    numerator w x (m + k) =
      3 ^ oddCount (shift w m) k * numerator w x m + 2 ^ m * C (shift w m) k := by
  unfold numerator
  rw [oddCount_add, C_add, pow_add]
  ring

/-- **Three-word carry formula** (manuscript line 4851, proof of
`thm:interlace`): `C_{ABC} = 3^{s_B+s_C} C_A + 2^{|A|} 3^{s_C} C_B +
2^{|A|+|B|} C_C`, with `A = w` to length `a`, `B = shift w a` to length `b`,
`C = shift w (a + b)` to length `c`. -/
theorem C_add_three (w : ℕ → Bool) (a b c : ℕ) :
    C w (a + b + c) =
      3 ^ (oddCount (shift w a) b + oddCount (shift w (a + b)) c) * C w a +
        2 ^ a * 3 ^ oddCount (shift w (a + b)) c * C (shift w a) b +
        2 ^ (a + b) * C (shift w (a + b)) c := by
  rw [C_add w (a + b) c, C_add w a b, pow_add, pow_add]
  ring

/-- Removing the first letter: `C(a v) = 3^{s(v)} a + 2 C(v)`. -/
theorem C_head (w : ℕ → Bool) (k : ℕ) :
    C w (k + 1) =
      3 ^ oddCount (shift w 1) k * digit (w 0) + 2 * C (shift w 1) k := by
  have h := C_add w 1 k
  rw [Nat.add_comm 1 k] at h
  have h1 : C w 1 = digit (w 0) := by
    rw [C_succ, C_zero]
    ring
  rw [h, h1]
  ring

/-- Removing the first letter from the odd count. -/
theorem oddCount_head (w : ℕ → Bool) (k : ℕ) :
    oddCount w (k + 1) = (if w 0 then 1 else 0) + oddCount (shift w 1) k := by
  have h := oddCount_add w 1 k
  rw [Nat.add_comm 1 k] at h
  have h1 : oddCount w 1 = if w 0 then 1 else 0 := by
    rw [oddCount_succ, oddCount_zero, Nat.zero_add]
  rw [h, h1]

/-- The odd count is monotone in the length. -/
theorem oddCount_mono (w : ℕ → Bool) {m n : ℕ} (h : m ≤ n) :
    oddCount w m ≤ oddCount w n := by
  obtain ⟨k, rfl⟩ : ∃ k, n = m + k := ⟨n - m, by omega⟩
  rw [oddCount_add]
  omega

/-- **`ResonantClosure.C` is the manuscript's `H`** (eq:weights, lines 49–52:
`h_i = 3^{s-1-i} 2^{j_i}`, `H = ∑ h_i` over the odd positions
`j_0 < … < j_{s-1}`).  An odd letter at position `j` contributes `2^j` times
`3` to the number of odd letters after it; that number is
`oddCount w n - oddCount w (j + 1) = s - 1 - i` when `j = j_i`. -/
theorem C_eq_sum (w : ℕ → Bool) (n : ℕ) :
    C w n = ∑ j ∈ Finset.range n,
      digit (w j) * 2 ^ j * 3 ^ (oddCount w n - oddCount w (j + 1)) := by
  induction n with
  | zero => rw [C_zero, Finset.range_zero, Finset.sum_empty]
  | succ n ih =>
    rw [Finset.sum_range_succ, Nat.sub_self, pow_zero, mul_one, C_succ, ih,
      Finset.mul_sum]
    congr 1
    · apply Finset.sum_congr rfl
      intro j hj
      have hjn : j + 1 ≤ n := by
        have := Finset.mem_range.mp hj
        omega
      have hmono := oddCount_mono w hjn
      cases hw : w n
      · rw [oddCount_succ_false w n hw, mult_false]
        ring
      · have e : oddCount w n + 1 - oddCount w (j + 1) =
            (oddCount w n - oddCount w (j + 1)) + 1 := by omega
        rw [oddCount_succ_true w n hw, mult_true, e, pow_succ]
        ring
    · ring

/-- The carry of a two-letter word. -/
theorem C_two (w : ℕ → Bool) :
    C w 2 = (multiplier (w 1) : ℤ) * digit (w 0) + 2 * digit (w 1) := by
  have e : C w 2 = (multiplier (w 1) : ℤ) *
      ((multiplier (w 0) : ℤ) * 0 + 2 ^ 0 * digit (w 0)) + 2 ^ 1 * digit (w 1) := rfl
  rw [e]
  ring

/-- The odd count of a two-letter word. -/
theorem oddCount_two (w : ℕ → Bool) :
    oddCount w 2 = (if w 0 then 1 else 0) + if w 1 then 1 else 0 := by
  have e : oddCount w 2 = 0 + (if w 0 then 1 else 0) + if w 1 then 1 else 0 := rfl
  rw [e, Nat.zero_add]

/-! ### K2. Parity -/

private theorem three_pow_emod_two (s : ℕ) : (3 : ℤ) ^ s % 2 = 1 := by
  induction s with
  | zero => decide
  | succ s ih =>
    rw [pow_succ]
    omega

/-- **K2, parity** (manuscript line 3718: "The parity of `H_i` is `w_i`";
line 4768: "Its parity is the initial bit for nonempty words").
For `n ≥ 1` the carry is congruent modulo 2 to the first bit. -/
theorem C_emod_two (w : ℕ → Bool) (n : ℕ) (hn : 0 < n) :
    C w n % 2 = digit (w 0) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  rw [C_head]
  have h3 := three_pow_emod_two (oddCount (shift w 1) k)
  cases w 0
  · rw [digit_false]
    omega
  · rw [digit_true]
    omega

/-- Carries of nonempty words with different first bits are different
(the form in which parity is used at line 4771). -/
theorem C_ne_of_first_bit_ne (w w' : ℕ → Bool) (n n' : ℕ) (hn : 0 < n)
    (hn' : 0 < n') (h : w 0 ≠ w' 0) : C w n ≠ C w' n' := by
  intro he
  have h1 := C_emod_two w n hn
  have h2 := C_emod_two w' n' hn'
  rw [he, h2] at h1
  apply h
  revert h1
  cases w 0 <;> cases w' 0 <;> simp [digit]

/-! ### K3. Bounds -/

/-- **K3, lower bound 0** (manuscript line 3109, line 4766).  This is
`ResonantClosure.carry_sign`. -/
theorem C_nonneg (w : ℕ → Bool) (n : ℕ) : 0 ≤ C w n := (carry_sign w n).1

private theorem upper_aux (w : ℕ → Bool) (n : ℕ) :
    ∃ e, e + oddCount w n = n ∧ C w n + 2 ^ n ≤ 2 ^ e * 3 ^ oddCount w n := by
  induction n with
  | zero => exact ⟨0, rfl, by rw [C_zero, oddCount_zero]; norm_num⟩
  | succ n ih =>
    obtain ⟨e, he, hb⟩ := ih
    have h0 := C_nonneg w n
    have hp : (0 : ℤ) < 2 ^ n := by positivity
    cases hw : w n
    · refine ⟨e + 1, ?_, ?_⟩
      · rw [oddCount_succ_false w n hw]; omega
      · rw [C_succ_false w n hw, oddCount_succ_false w n hw, pow_succ, pow_succ]
        nlinarith
    · refine ⟨e, ?_, ?_⟩
      · rw [oddCount_succ_true w n hw]; omega
      · rw [C_succ_true w n hw, oddCount_succ_true w n hw, pow_succ, pow_succ]
        nlinarith

/-- **K3, sharp upper bound, additive form**:
`C(w) + 2^n ≤ 2^{n-s} 3^s`. -/
theorem C_add_pow_le (w : ℕ → Bool) (n : ℕ) :
    C w n + 2 ^ n ≤ 2 ^ (n - oddCount w n) * 3 ^ oddCount w n := by
  obtain ⟨e, he, hb⟩ := upper_aux w n
  have : n - oddCount w n = e := by omega
  rw [this]
  exact hb

/-- **K3, sharp upper bound** (manuscript line 4766, `thm:two_branch`:
`C_P ≤ 2^{|P|-s_P}(3^{s_P} - 2^{s_P})`, "by moving the ones last"). -/
theorem C_le (w : ℕ → Bool) (n : ℕ) :
    C w n ≤ 2 ^ (n - oddCount w n) * (3 ^ oddCount w n - 2 ^ oddCount w n) := by
  obtain ⟨e, he, hb⟩ := upper_aux w n
  have h1 : n - oddCount w n = e := by omega
  have h2 : (2 : ℤ) ^ e * 2 ^ oddCount w n = 2 ^ n := by
    rw [← pow_add, he]
  rw [h1, mul_sub, h2]
  linarith

/-- **K3, weight form** (manuscript line 4766: `C_P < 2^{w_P}` with
`w_P = |P| - s_P + s_P log_2 3`, i.e. `2^{w_P} = 2^{|P|-s_P} 3^{s_P}`). -/
theorem C_lt_weight (w : ℕ → Bool) (n : ℕ) :
    C w n < 2 ^ (n - oddCount w n) * 3 ^ oddCount w n := by
  have h := C_add_pow_le w n
  have hp : (0 : ℤ) < 2 ^ n := by positivity
  linarith

/-- **K3, crude upper bound** (manuscript line 3109: "Each carry lies in
`[0, 3^r - 2^r]` by induction"; line 3200: `0 ≤ H(v) < 3^ℓ`). -/
theorem C_add_pow_le_three_pow (w : ℕ → Bool) (n : ℕ) :
    C w n + 2 ^ n ≤ 3 ^ n := by
  induction n with
  | zero => rw [C_zero]; norm_num
  | succ n ih =>
    have h0 := C_nonneg w n
    have hp : (0 : ℤ) < 2 ^ n := by positivity
    cases hw : w n
    · rw [C_succ_false w n hw, pow_succ, pow_succ]
      linarith
    · rw [C_succ_true w n hw, pow_succ, pow_succ]
      linarith

/-- The carry of a word of length `n` is strictly below `3^n`. -/
theorem C_lt_three_pow (w : ℕ → Bool) (n : ℕ) : C w n < 3 ^ n := by
  have h := C_add_pow_le_three_pow w n
  have hp : (0 : ℤ) < 2 ^ n := by positivity
  linarith

/-- **K3, sharp lower bound**: `3^s - 2^s ≤ C(w)` (ones first).  Not stated
in the manuscript; it refines `0 ≤ C(w)` and gives `C(w) > 0` for `s > 0`. -/
theorem C_lower (w : ℕ → Bool) (n : ℕ) :
    3 ^ oddCount w n - 2 ^ oddCount w n ≤ C w n := by
  induction n with
  | zero => rw [C_zero, oddCount_zero]; norm_num
  | succ n ih =>
    cases hw : w n
    · rw [C_succ_false w n hw, oddCount_succ_false w n hw]
      exact ih
    · have hle : (2 : ℤ) ^ oddCount w n ≤ 2 ^ n :=
        pow_le_pow_right₀ (by norm_num) (oddCount_le_length w n)
      rw [C_succ_true w n hw, oddCount_succ_true w n hw, pow_succ, pow_succ]
      linarith

/-- The carry of the all-zero word vanishes. -/
theorem C_const_false (n : ℕ) : C (fun _ => false) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [C_succ_false _ n rfl, ih]

/-- The carry of the all-one word of length `n` is `3^n - 2^n`. -/
theorem C_const_true (n : ℕ) : C (fun _ => true) n = 3 ^ n - 2 ^ n := by
  induction n with
  | zero => rw [C_zero]; norm_num
  | succ n ih =>
    rw [C_succ_true _ n rfl, ih, pow_succ, pow_succ]
    ring

/-- The odd count of the all-zero word. -/
theorem oddCount_const_false' (n : ℕ) : oddCount (fun _ => false) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [oddCount_succ_false _ n rfl, ih]

/-- The odd count of the all-one word. -/
theorem oddCount_const_true' (n : ℕ) : oddCount (fun _ => true) n = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [oddCount_succ_true _ n rfl, ih]

/-- The upper bound `C_le` is attained by `0^e 1^s` ("moving the ones last",
line 4768). -/
theorem C_upper_attained (e s : ℕ) :
    oddCount (fun i => decide (e ≤ i)) (e + s) = s ∧
      C (fun i => decide (e ≤ i)) (e + s) = 2 ^ e * (3 ^ s - 2 ^ s) := by
  have hpre : ∀ i < e, (fun i => decide (e ≤ i)) i = (fun _ => false) i := by
    intro i hi
    simp only [decide_eq_false_iff_not]
    omega
  have hsuf : shift (fun i => decide (e ≤ i)) e = fun _ => true := by
    funext i
    simp [shift_apply]
  constructor
  · rw [oddCount_add, hsuf, oddCount_congr hpre, oddCount_const_false',
      oddCount_const_true']
    omega
  · rw [C_add, hsuf, C_congr hpre, C_const_false, C_const_true]
    ring

/-- The lower bound `C_lower` is attained by `1^s 0^e`. -/
theorem C_lower_attained (s e : ℕ) :
    oddCount (fun i => decide (i < s)) (s + e) = s ∧
      C (fun i => decide (i < s)) (s + e) = 3 ^ s - 2 ^ s := by
  have hpre : ∀ i < s, (fun i => decide (i < s)) i = (fun _ => true) i := by
    intro i hi
    simp only [decide_eq_true_eq]
    exact hi
  have hsuf : shift (fun i => decide (i < s)) s = fun _ => false := by
    funext i
    simp [shift_apply]
  constructor
  · rw [oddCount_add, hsuf, oddCount_congr hpre, oddCount_const_false',
      oddCount_const_true']
    omega
  · rw [C_add, hsuf, C_congr hpre, C_const_false, C_const_true,
      oddCount_const_false']
    ring

/-! ### K4. Rigidity -/

private theorem digit_injective {a b : Bool} (h : digit a = digit b) : a = b := by
  revert h
  cases a <;> cases b <;> simp [digit]

/-- **K4, rigidity** (manuscript line 3109, proof of `thm:cancelpack`: "the
length and count together with the carry determine the dyadic starting
residue, hence the word"; also the uniqueness used at line 3200).  Two words
with the same odd count and the same carry at length `n` agree on their first
`n` letters.  The odd-count hypothesis cannot be dropped: see
`carry_collision`. -/
theorem word_eq_of_carry_eq (n : ℕ) : ∀ (w w' : ℕ → Bool),
    oddCount w n = oddCount w' n → C w n = C w' n → ∀ i < n, w i = w' i := by
  induction n with
  | zero =>
    intro w w' _ _ i hi
    omega
  | succ k ih =>
    intro w w' hs hc
    have hp := C_emod_two w (k + 1) (by omega)
    have hp' := C_emod_two w' (k + 1) (by omega)
    rw [hc, hp'] at hp
    have h0 : w 0 = w' 0 := (digit_injective hp).symm
    have hs' : oddCount (shift w 1) k = oddCount (shift w' 1) k := by
      rw [oddCount_head w k, oddCount_head w' k, h0] at hs
      exact Nat.add_left_cancel hs
    have hc' : C (shift w 1) k = C (shift w' 1) k := by
      have h1 := C_head w k
      have h2 := C_head w' k
      rw [hs', h0] at h1
      linarith
    intro i hi
    rcases Nat.eq_zero_or_pos i with rfl | hpos
    · exact h0
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      exact ih (shift w 1) (shift w' 1) hs' hc' j (by omega)

/-- Contrapositive form of rigidity: two words with equal odd counts that
differ somewhere in the first `n` letters have different carries. -/
theorem C_ne_of_word_ne (n : ℕ) (w w' : ℕ → Bool)
    (hs : oddCount w n = oddCount w' n) (hne : ∃ i < n, w i ≠ w' i) :
    C w n ≠ C w' n := by
  intro hc
  obtain ⟨i, hi, h⟩ := hne
  exact h (word_eq_of_carry_eq n w w' hs hc i hi)

/-- **The odd-count hypothesis in K4 is necessary.**  The words `11100` and
`10001` have the same length `5` and the same carry `19` (odd counts `3` and
`2`), and they differ at position `1`.  Exhaustive search (evidence only)
shows that `5` is the least length with such a collision. -/
theorem carry_collision :
    C (fun i => decide (i < 3)) 5 = 19 ∧
      C (fun i => decide (i = 0 ∨ i = 4)) 5 = 19 ∧
      oddCount (fun i => decide (i < 3)) 5 = 3 ∧
      oddCount (fun i => decide (i = 0 ∨ i = 4)) 5 = 2 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-! ### K5. One-letter rotation and invariance of the gcd -/

/-- **Sliding identity** (no hypothesis): comparing the two ways of reading
`w` to length `n + 1`, first letter removed or last letter removed,
`2 C(w_1 … w_n) + 3^{s(w_1 … w_n)} w_0 = 3^{w_n} C(w_0 … w_{n-1}) + 2^n w_n`. -/
theorem C_slide (w : ℕ → Bool) (n : ℕ) :
    2 * C (shift w 1) n + 3 ^ oddCount (shift w 1) n * digit (w 0) =
      (multiplier (w n) : ℤ) * C w n + 2 ^ n * digit (w n) := by
  rw [← C_succ, C_head]
  ring

/-- Sliding the window by one letter changes the odd count by the letter
entering minus the letter leaving. -/
theorem oddCount_slide (w : ℕ → Bool) (n : ℕ) :
    (if w 0 then 1 else 0) + oddCount (shift w 1) n =
      oddCount w n + if w n then 1 else 0 := by
  rw [← oddCount_succ, oddCount_head]

/-- If the letter entering equals the letter leaving, the odd count of the
window is unchanged. -/
theorem oddCount_slide_of_eq (w : ℕ → Bool) (n : ℕ) (h : w n = w 0) :
    oddCount (shift w 1) n = oddCount w n := by
  have h1 := oddCount_slide w n
  rw [h, Nat.add_comm] at h1
  exact Nat.add_right_cancel h1

/-- If the letter entering equals the letter leaving, the denominator of the
window is unchanged (`D` is rotation invariant). -/
theorem D_slide_of_eq (w : ℕ → Bool) (n : ℕ) (h : w n = w 0) :
    D (shift w 1) n = D w n := by
  unfold D
  rw [oddCount_slide_of_eq w n h]

/-- **K5, one-letter rotation identity, sliding form** (manuscript line 3092:
"Sliding one step with `a_i = a_{i+n}` rotates the word …
`2H(rot w) = 3^{a_i} H(w) + a_i D`"; lines 3688 and 3717:
`2H_{i+1} = 3^{w_i} H_i + w_i D`). -/
theorem C_slide_of_eq (w : ℕ → Bool) (n : ℕ) (h : w n = w 0) :
    2 * C (shift w 1) n =
      (multiplier (w 0) : ℤ) * C w n + digit (w 0) * D w n := by
  have h1 := C_slide w n
  rw [oddCount_slide_of_eq w n h, h] at h1
  unfold D
  cases hw : w 0
  · rw [hw, mult_false, digit_false] at h1
    rw [mult_false, digit_false]
    linarith
  · rw [hw, mult_true, digit_true] at h1
    rw [mult_true, digit_true]
    linarith

/-- The denominator of a nonempty word is coprime to 2 (manuscript line 3084:
"Even when `s = 0`, `D` is odd").  Uses `ResonantClosure.denominator_odd`. -/
theorem D_isCoprime_two (w : ℕ → Bool) (n : ℕ) (hn : 0 < n) :
    IsCoprime (D w n) 2 := by
  have h := denominator_odd w n hn
  exact ⟨1, -(D w n / 2), by omega⟩

private theorem two_pow_emod_three (n : ℕ) :
    (2 : ℤ) ^ n % 3 = 1 ∨ (2 : ℤ) ^ n % 3 = 2 := by
  induction n with
  | zero => left; norm_num
  | succ n ih =>
    rw [pow_succ]
    omega

/-- The denominator of a word with at least one odd letter is coprime to 3. -/
theorem D_isCoprime_three (w : ℕ → Bool) (n : ℕ) (hs : 0 < oddCount w n) :
    IsCoprime (D w n) 3 := by
  obtain ⟨t, ht⟩ : ∃ t, oddCount w n = t + 1 := ⟨oddCount w n - 1, by omega⟩
  have h2 := two_pow_emod_three n
  have hD : D w n = 2 ^ n - 3 * 3 ^ t := by
    unfold D
    rw [ht, pow_succ]
    ring
  rcases h2 with h | h
  · have hmod : D w n % 3 = 1 := by rw [hD]; omega
    exact ⟨1, -(D w n / 3), by omega⟩
  · have hmod : D w n % 3 = 2 := by rw [hD]; omega
    exact ⟨2, -(2 * D w n / 3), by omega⟩

/-- **`D` is coprime to 6 when `s > 0`** (manuscript line 3084: "For `s > 0`
the integer `D` is coprime to 6"; line 3691). -/
theorem D_isCoprime_six (w : ℕ → Bool) (n : ℕ) (hs : 0 < oddCount w n) :
    IsCoprime (D w n) 6 := by
  have hn : 0 < n := lt_of_lt_of_le hs (oddCount_le_length w n)
  have h := (D_isCoprime_two w n hn).mul_right (D_isCoprime_three w n hs)
  have h6 : (6 : ℤ) = 2 * 3 := by norm_num
  rw [h6]
  exact h

/-- The denominator of a nonempty word is nonzero. -/
theorem D_ne_zero (w : ℕ → Bool) (n : ℕ) (hn : 0 < n) : D w n ≠ 0 := by
  have h := denominator_odd w n hn
  intro h0
  rw [h0] at h
  omega

/-- A nonempty word whose first letter is odd has positive odd count. -/
theorem oddCount_pos_of_first (w : ℕ → Bool) (n : ℕ) (hn : 0 < n)
    (h : w 0 = true) : 0 < oddCount w n := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  rw [oddCount_head, h]
  simp

/-- One-letter rotation preserves divisibility of the carry by any divisor of
the denominator.  No coprimality hypothesis is needed: a divisor of `D` is
odd, and it is prime to 3 as soon as the rotated letter is odd. -/
theorem dvd_C_slide_iff (w : ℕ → Bool) (n : ℕ) (hn : 0 < n) (h : w n = w 0)
    (g : ℤ) (hg : g ∣ D w n) :
    g ∣ C (shift w 1) n ↔ g ∣ C w n := by
  have h2 : IsCoprime g 2 := (D_isCoprime_two w n hn).of_isCoprime_of_dvd_left hg
  have hrot := C_slide_of_eq w n h
  constructor
  · intro hd
    have h1 : g ∣ (multiplier (w 0) : ℤ) * C w n := by
      have he : (multiplier (w 0) : ℤ) * C w n =
          2 * C (shift w 1) n - digit (w 0) * D w n := by
        rw [hrot]
        ring
      rw [he]
      exact dvd_sub (dvd_mul_of_dvd_right hd _) (dvd_mul_of_dvd_right hg _)
    cases hw : w 0
    · rw [hw, mult_false, one_mul] at h1
      exact h1
    · rw [hw, mult_true] at h1
      have h3 : IsCoprime g 3 :=
        (D_isCoprime_three w n (oddCount_pos_of_first w n hn hw)).of_isCoprime_of_dvd_left hg
      exact h3.dvd_of_dvd_mul_left h1
  · intro hd
    have h1 : g ∣ 2 * C (shift w 1) n := by
      rw [hrot]
      exact dvd_add (dvd_mul_of_dvd_right hd _) (dvd_mul_of_dvd_right hg _)
    exact h2.dvd_of_dvd_mul_left h1

/-- The cancellation `G(w) = gcd(H(w), |D|)` of a word of length `n`
(manuscript line 3082), as a natural number.  It equals
`Nat.gcd (D w n).natAbs (C w n).natAbs` of
`ResonantClosure.carry_displacement_gcd` up to the order of the arguments
(`G_eq_natAbs_gcd`). -/
def G (w : ℕ → Bool) (n : ℕ) : ℕ := Int.gcd (C w n) (D w n)

/-- `G` in the form used by `ResonantClosure.carry_displacement_gcd`
(manuscript line 3086). -/
theorem G_eq_natAbs_gcd (w : ℕ → Bool) (n : ℕ) :
    G w n = Nat.gcd (D w n).natAbs (C w n).natAbs := Nat.gcd_comm _ _

/-- `G` divides the carry. -/
theorem G_dvd_C (w : ℕ → Bool) (n : ℕ) : (G w n : ℤ) ∣ C w n :=
  Int.gcd_dvd_left _ _

/-- `G` divides the denominator. -/
theorem G_dvd_D (w : ℕ → Bool) (n : ℕ) : (G w n : ℤ) ∣ D w n :=
  Int.gcd_dvd_right _ _

/-- Only the first `n` letters matter for `G`. -/
theorem G_congr {w w' : ℕ → Bool} {n : ℕ} (h : ∀ i < n, w i = w' i) :
    G w n = G w' n := by
  unfold G
  rw [C_congr h, D_congr h]

/-- `G` is positive for a nonempty word. -/
theorem G_pos (w : ℕ → Bool) (n : ℕ) (hn : 0 < n) : 0 < G w n :=
  Int.gcd_pos_of_ne_zero_right _ (D_ne_zero w n hn)

/-- `G` is odd for a nonempty word. -/
theorem G_isCoprime_two (w : ℕ → Bool) (n : ℕ) (hn : 0 < n) :
    IsCoprime (G w n : ℤ) 2 :=
  (D_isCoprime_two w n hn).of_isCoprime_of_dvd_left (G_dvd_D w n)

private theorem gcd_eq_of_dvd_iff {a b c : ℤ}
    (h : ∀ g : ℤ, g ∣ c → (g ∣ a ↔ g ∣ b)) : Int.gcd a c = Int.gcd b c := by
  apply Nat.dvd_antisymm
  · exact Int.dvd_gcd ((h _ (Int.gcd_dvd_right a c)).mp (Int.gcd_dvd_left a c))
      (Int.gcd_dvd_right a c)
  · exact Int.dvd_gcd ((h _ (Int.gcd_dvd_right b c)).mpr (Int.gcd_dvd_left b c))
      (Int.gcd_dvd_right b c)

/-- **K5, gcd invariance, sliding form** (manuscript line 3092: "Sliding one
step with `a_i = a_{i+n}` rotates the word and leaves `G_i` unchanged").
True for every `n` and every word, with no coprimality hypothesis. -/
theorem G_slide (w : ℕ → Bool) (n : ℕ) (h : w n = w 0) :
    G (shift w 1) n = G w n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rfl
  · unfold G
    rw [D_slide_of_eq w n h]
    exact gcd_eq_of_dvd_iff (fun g hg => dvd_C_slide_iff w n hn h g hg)

/-- Along a stretch `a_i = a_{i+n}` for `i < k` the odd count of the window
is constant. -/
theorem oddCount_stretch (w : ℕ → Bool) (n k : ℕ) (h : ∀ i < k, w (i + n) = w i) :
    oddCount (shift w k) n = oddCount w n := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hk : shift w k n = shift w k 0 := by
      rw [shift_apply, shift_apply, Nat.zero_add, Nat.add_comm]
      exact h k (by omega)
    rw [← shift_shift w k 1, oddCount_slide_of_eq (shift w k) n hk]
    exact ih (fun i hi => h i (by omega))

/-- Along a stretch the denominator of the window is constant. -/
theorem D_stretch (w : ℕ → Bool) (n k : ℕ) (h : ∀ i < k, w (i + n) = w i) :
    D (shift w k) n = D w n := by
  unfold D
  rw [oddCount_stretch w n k h]

/-- **K5, gcd invariance along a stretch** (manuscript line 3092: "Take one
representative per stretch joined by these rotations"). -/
theorem G_stretch (w : ℕ → Bool) (n k : ℕ) (h : ∀ i < k, w (i + n) = w i) :
    G (shift w k) n = G w n := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hk : shift w k n = shift w k 0 := by
      rw [shift_apply, shift_apply, Nat.zero_add, Nat.add_comm]
      exact h k (by omega)
    rw [← shift_shift w k 1, G_slide (shift w k) n hk]
    exact ih (fun i hi => h i (by omega))

/-- Cyclic rotation by `k` letters of the first `n` letters of `w`: the
letter at position `i` of `rot n k w` is `w ((i + k) % n)`. -/
def rot (n k : ℕ) (w : ℕ → Bool) : ℕ → Bool := fun i => w ((i + k) % n)

/-- Unfolding lemma for `rot` (auxiliary). -/
theorem rot_apply (n k : ℕ) (w : ℕ → Bool) (i : ℕ) :
    rot n k w i = w ((i + k) % n) := rfl

/-- `rot n 1` moves letters one place to the left … -/
theorem rot_one_apply_lt (n : ℕ) (w : ℕ → Bool) (i : ℕ) (hi : i + 1 < n) :
    rot n 1 w i = w (i + 1) := by
  rw [rot_apply, Nat.mod_eq_of_lt hi]

/-- … and puts the first letter last. -/
theorem rot_one_apply_last (n : ℕ) (w : ℕ → Bool) (hn : 0 < n) :
    rot n 1 w (n - 1) = w 0 := by
  rw [rot_apply, Nat.sub_add_cancel hn, Nat.mod_self]

/-- Periodic extension of the first `n` letters. -/
private def per (n : ℕ) (w : ℕ → Bool) : ℕ → Bool := fun i => w (i % n)

private theorem per_agree (n : ℕ) (w : ℕ → Bool) : ∀ i < n, per n w i = w i := by
  intro i hi
  unfold per
  rw [Nat.mod_eq_of_lt hi]

private theorem per_periodic (n : ℕ) (w : ℕ → Bool) (i : ℕ) :
    per n w (i + n) = per n w i := by
  unfold per
  rw [Nat.add_mod_right]

private theorem rot_eq_shift_per (n k : ℕ) (w : ℕ → Bool) :
    rot n k w = shift (per n w) k := rfl

/-- The odd count is rotation invariant. -/
theorem oddCount_rot (n k : ℕ) (w : ℕ → Bool) :
    oddCount (rot n k w) n = oddCount w n := by
  rw [rot_eq_shift_per, oddCount_stretch (per n w) n k (fun i _ => per_periodic n w i)]
  exact oddCount_congr (per_agree n w)

/-- The denominator is rotation invariant (manuscript line 3687). -/
theorem D_rot (n k : ℕ) (w : ℕ → Bool) : D (rot n k w) n = D w n := by
  unfold D
  rw [oddCount_rot]

/-- **K5, one-letter rotation identity** (manuscript line 3688: "rotation of
first bit `b` gives `2H(w') = 3^b H(w) + bD`"; lines 3092, 3717).  Here
`rot n 1 w` is the word `w_1 … w_{n-1} w_0`. -/
theorem C_rot (n : ℕ) (w : ℕ → Bool) (hn : 0 < n) :
    2 * C (rot n 1 w) n =
      (multiplier (w 0) : ℤ) * C w n + digit (w 0) * D w n := by
  have h0 : per n w 0 = w 0 := per_agree n w 0 hn
  have hper : per n w n = per n w 0 := by
    have h := per_periodic n w 0
    rw [Nat.zero_add] at h
    exact h
  have h := C_slide_of_eq (per n w) n hper
  rw [h0, C_congr (per_agree n w), D_congr (per_agree n w)] at h
  exact h

/-- **K5, gcd invariance under rotation** (manuscript line 3688: "The gcd
with `|D|` is constant under rotation"; line 3717: "The identity
`2H_{i+1} = 3^{w_i} H_i + w_i D` preserves `G`").  It holds for every word,
every length and every rotation amount, with no coprimality hypothesis. -/
theorem G_rot (n k : ℕ) (w : ℕ → Bool) : G (rot n k w) n = G w n := by
  rw [rot_eq_shift_per, G_stretch (per n w) n k (fun i _ => per_periodic n w i)]
  exact G_congr (per_agree n w)

/-- Rotation preserves divisibility of the carry by a divisor of `D`
(in particular the property `D ∣ C`, i.e. integrality of the cycle). -/
theorem dvd_C_rot_iff (n k : ℕ) (w : ℕ → Bool) (g : ℕ) (hg : (g : ℤ) ∣ D w n) :
    (g : ℤ) ∣ C (rot n k w) n ↔ (g : ℤ) ∣ C w n := by
  have hG := G_rot n k w
  have hD := D_rot n k w
  constructor
  · intro h
    have h1 : g ∣ G (rot n k w) n := Int.dvd_gcd h (by rw [hD]; exact hg)
    rw [hG] at h1
    exact (Int.natCast_dvd_natCast.mpr h1).trans (G_dvd_C w n)
  · intro h
    have h1 : g ∣ G w n := Int.dvd_gcd h hg
    rw [← hG] at h1
    exact (Int.natCast_dvd_natCast.mpr h1).trans (G_dvd_C (rot n k w) n)

/-! ### K6a. Overlapping windows: the pairwise bound of `thm:cancelpack` -/

private theorem int_lt_of_dvd_sub {g a b B : ℤ} (hd : g ∣ a - b)
    (hne : a ≠ b) (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (ha : a < B) (hb : b < B) : g < B := by
  rcases lt_or_gt_of_ne hne with h | h
  · have h' : g ∣ b - a := by
      have h1 := dvd_neg.mpr hd
      rw [neg_sub] at h1
      exact h1
    have h2 := Int.le_of_dvd (by linarith) h'
    linarith
  · have h2 := Int.le_of_dvd (by linarith) hd
    linarith

private theorem dvd_three_pow_sub_one (g : ℤ) (hg3 : IsCoprime g 3) (n k a b : ℕ)
    (hab : a < b) (ha : g ∣ 2 ^ n - 3 ^ (k + a)) (hb : g ∣ 2 ^ n - 3 ^ (k + b)) :
    g ∣ 3 ^ (b - a) - 1 := by
  have he : (2 : ℤ) ^ n - 3 ^ (k + a) - (2 ^ n - 3 ^ (k + b)) =
      3 ^ (k + a) * (3 ^ (b - a) - 1) := by
    have e : k + b = (k + a) + (b - a) := by omega
    rw [e]
    ring
  have hd := dvd_sub ha hb
  rw [he] at hd
  exact (hg3.pow_right (n := k + a)).dvd_of_dvd_mul_left hd

/-- Core of the proof of `thm:cancelpack` (manuscript line 3109).  Write the
windows as `uP` and `Pv` with `|u| = |v| = r`, `|P| = m`.  A common divisor
`g` of `G(uP)` and `G(Pv)` either divides `C(u) - C(v)` (equal counts of `u`
and `v`), or divides `3^δ - 1` for some `0 < δ ≤ r` (unequal counts).  This
is the word-level instance of `WindowDivisors.equal_counts` and
`WindowDivisors.unequal_counts`. -/
theorem cancelpack_core (w : ℕ → Bool) (m r : ℕ) (hn : 0 < m + r) (g : ℕ)
    (hgl : g ∣ G w (m + r)) (hgr : g ∣ G (shift w r) (m + r)) :
    (oddCount w r = oddCount (shift w (r + m)) r ∧
        (g : ℤ) ∣ C w r - C (shift w (r + m)) r) ∨
      ∃ δ, 0 < δ ∧ δ ≤ r ∧ (g : ℤ) ∣ 3 ^ δ - 1 := by
  have hg1 : (g : ℤ) ∣ (G w (m + r) : ℤ) := Int.natCast_dvd_natCast.mpr hgl
  have hg2 : (g : ℤ) ∣ (G (shift w r) (m + r) : ℤ) := Int.natCast_dvd_natCast.mpr hgr
  have hC1 : (g : ℤ) ∣ C w (m + r) := hg1.trans (G_dvd_C w _)
  have hD1 : (g : ℤ) ∣ D w (m + r) := hg1.trans (G_dvd_D w _)
  have hC2 : (g : ℤ) ∣ C (shift w r) (m + r) := hg2.trans (G_dvd_C _ _)
  have hD2 : (g : ℤ) ∣ D (shift w r) (m + r) := hg2.trans (G_dvd_D _ _)
  -- rotate the first window `uP` to `Pu`
  have hCq : (g : ℤ) ∣ C (rot (m + r) r w) (m + r) :=
    (dvd_C_rot_iff (m + r) r w g hD1).mpr hC1
  have hq1 : ∀ i < m, rot (m + r) r w i = shift w r i := by
    intro i hi
    rw [rot_apply, shift_apply, Nat.mod_eq_of_lt (by omega)]
  have hq2 : ∀ i < r, shift (rot (m + r) r w) m i = w i := by
    intro i hi
    rw [shift_apply, rot_apply, Nat.add_assoc, Nat.add_mod_right,
      Nat.mod_eq_of_lt (by omega)]
  have hq : C (rot (m + r) r w) (m + r) =
      3 ^ oddCount w r * C (shift w r) m + 2 ^ m * C w r := by
    rw [C_add, oddCount_congr hq2, C_congr hq1, C_congr hq2]
  -- the second window is `Pv`
  have hy : C (shift w r) (m + r) =
      3 ^ oddCount (shift w (r + m)) r * C (shift w r) m +
        2 ^ m * C (shift w (r + m)) r := by
    rw [C_add, shift_shift]
  have hs1 : oddCount w (m + r) = oddCount (shift w r) m + oddCount w r := by
    rw [Nat.add_comm m r, oddCount_add, Nat.add_comm]
  have hs2 : oddCount (shift w r) (m + r) =
      oddCount (shift w r) m + oddCount (shift w (r + m)) r := by
    rw [oddCount_add, shift_shift]
  by_cases hcnt : oddCount w r = oddCount (shift w (r + m)) r
  · -- equal counts: the common divisor divides `C(u) - C(v)`
    left
    have h2 : IsCoprime (g : ℤ) (2 ^ m) :=
      ((D_isCoprime_two w (m + r) hn).of_isCoprime_of_dvd_left hD1).pow_right
    have hd : (g : ℤ) ∣ 2 ^ m * (C w r - C (shift w (r + m)) r) := by
      have h := dvd_sub hCq hC2
      rw [hq, hy, ← hcnt] at h
      have he : 3 ^ oddCount w r * C (shift w r) m + 2 ^ m * C w r -
          (3 ^ oddCount w r * C (shift w r) m + 2 ^ m * C (shift w (r + m)) r) =
          2 ^ m * (C w r - C (shift w (r + m)) r) := by ring
      rw [he] at h
      exact h
    exact ⟨hcnt, h2.dvd_of_dvd_mul_left hd⟩
  · -- unequal counts: the common divisor divides a difference of powers of 3
    right
    have h3 : IsCoprime (g : ℤ) 3 := by
      rcases Nat.eq_zero_or_pos (oddCount (shift w (r + m)) r) with h0 | hpos
      · have hpos1 : 0 < oddCount w (m + r) := by rw [hs1]; omega
        exact (D_isCoprime_three w _ hpos1).of_isCoprime_of_dvd_left hD1
      · have hpos2 : 0 < oddCount (shift w r) (m + r) := by rw [hs2]; omega
        exact (D_isCoprime_three _ _ hpos2).of_isCoprime_of_dvd_left hD2
    have hD1' : (g : ℤ) ∣ 2 ^ (m + r) - 3 ^ (oddCount (shift w r) m + oddCount w r) := by
      rw [← hs1]
      exact hD1
    have hD2' : (g : ℤ) ∣
        2 ^ (m + r) - 3 ^ (oddCount (shift w r) m + oddCount (shift w (r + m)) r) := by
      rw [← hs2]
      exact hD2
    have hu := oddCount_le_length w r
    have hv := oddCount_le_length (shift w (r + m)) r
    rcases Nat.lt_or_gt_of_ne hcnt with hlt | hlt
    · exact ⟨oddCount (shift w (r + m)) r - oddCount w r, by omega, by omega,
        dvd_three_pow_sub_one _ h3 _ _ _ _ hlt hD1' hD2'⟩
    · exact ⟨oddCount w r - oddCount (shift w (r + m)) r, by omega, by omega,
        dvd_three_pow_sub_one _ h3 _ _ _ _ hlt hD2' hD1'⟩

/-- **`thm:cancelpack`, first display** (manuscript lines 3094–3098 and the
first paragraph of the proof, 3109), for the windows `w_0 = w` and
`w_r = shift w r` of length `n` of one binary sequence.  The hypothesis
`∃ t < r, w t ≠ w (t + n)` says that the discarded word `u = w_0 … w_{r-1}`
and the arriving word `v = w_n … w_{n+r-1}` differ, i.e. that the two starts
lie in different stretches ("a mismatch intervenes").  Then
`gcd(G_0, G_r) < 3^r`. -/
theorem cancelpack_pair (w : ℕ → Bool) (n r : ℕ) (hr : r ≤ n)
    (hmis : ∃ t < r, w t ≠ w (t + n)) :
    Nat.gcd (G w n) (G (shift w r) n) < 3 ^ r := by
  obtain ⟨t, ht, hne⟩ := hmis
  obtain ⟨m, rfl⟩ : ∃ m, n = m + r := ⟨n - r, by omega⟩
  have hgl : Nat.gcd (G w (m + r)) (G (shift w r) (m + r)) ∣ G w (m + r) :=
    Nat.gcd_dvd_left _ _
  have hgr : Nat.gcd (G w (m + r)) (G (shift w r) (m + r)) ∣ G (shift w r) (m + r) :=
    Nat.gcd_dvd_right _ _
  generalize Nat.gcd (G w (m + r)) (G (shift w r) (m + r)) = g at hgl hgr ⊢
  have hne' : w t ≠ shift w (r + m) t := by
    rw [shift_apply, Nat.add_comm r m]
    exact hne
  have key : (g : ℤ) < 3 ^ r := by
    rcases cancelpack_core w m r (by omega) g hgl hgr with ⟨hcnt, hd⟩ | ⟨δ, hδ0, hδr, hd⟩
    · have hCne := C_ne_of_word_ne r w (shift w (r + m)) hcnt ⟨t, ht, hne'⟩
      exact int_lt_of_dvd_sub hd hCne (C_nonneg _ _) (C_nonneg _ _)
        (C_lt_three_pow _ _) (C_lt_three_pow _ _)
    · have h1 := one_lt_pow₀ (by norm_num : (1 : ℤ) < 3) (by omega : δ ≠ 0)
      have hle := Int.le_of_dvd (by linarith) hd
      have hpow : (3 : ℤ) ^ δ ≤ 3 ^ r := pow_le_pow_right₀ (by norm_num) hδr
      linarith
  exact_mod_cast key

/-- **`thm:cancelpack`, first display, in the manuscript's indexing**
(lines 3094–3098): for a binary sequence `a`, window length `n`,
`w_i = a_i … a_{i+n-1}`, `G_i = G(w_i)`, and starts `i ≤ j` with
`r = j - i ≤ n` separated by a mismatch `a_t ≠ a_{t+n}`, `i ≤ t < j`
(different stretches, so both can be representatives),
`gcd(G_i, G_j) < 3^r`. -/
theorem cancelpack (a : ℕ → Bool) (n i j : ℕ) (hr : j - i ≤ n)
    (hrep : ∃ t, i ≤ t ∧ t < j ∧ a t ≠ a (t + n)) :
    Nat.gcd (G (shift a i) n) (G (shift a j) n) < 3 ^ (j - i) := by
  obtain ⟨t, hit, htj, hne⟩ := hrep
  have hmis : ∃ t' < j - i, shift a i t' ≠ shift a i (t' + n) := by
    refine ⟨t - i, by omega, ?_⟩
    have e1 : t - i + i = t := by omega
    have e2 : t - i + n + i = t + n := by omega
    rw [shift_apply, shift_apply, e1, e2]
    exact hne
  have h := cancelpack_pair (shift a i) n (j - i) hr hmis
  have e : i + (j - i) = j := by omega
  rw [shift_shift, e] at h
  exact h

/-- **Coprimality at distance one** (manuscript line 3109: "These arguments
also show coprimality at distances one and two"; distance two is
`cancelpack_distance_two`).  If `a_i ≠ a_{i+n}` then `G_i` and `G_{i+1}` are
coprime. -/
theorem cancelpack_adjacent (a : ℕ → Bool) (n i : ℕ)
    (h : a i ≠ a (i + n)) :
    Nat.gcd (G (shift a i) n) (G (shift a (i + 1)) n) = 1 := by
  have hn : 0 < n := by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact absurd rfl h
    · exact hn
  have e : i + 1 - i = 1 := by omega
  have hlt := cancelpack a n i (i + 1) (by omega) ⟨i, le_refl i, by omega, h⟩
  rw [e, pow_one] at hlt
  have hdvd : Nat.gcd (G (shift a i) n) (G (shift a (i + 1)) n) ∣ G (shift a i) n :=
    Nat.gcd_dvd_left _ _
  have hodd : Nat.Coprime (G (shift a i) n) 2 :=
    Nat.isCoprime_iff_coprime.mp (by exact_mod_cast G_isCoprime_two (shift a i) n hn)
  have hpos : 0 < G (shift a i) n := G_pos (shift a i) n hn
  generalize Nat.gcd (G (shift a i) n) (G (shift a (i + 1)) n) = g at hlt hdvd
  have h0 : g ≠ 0 := by
    rintro rfl
    have := Nat.eq_zero_of_zero_dvd hdvd
    omega
  have h2 : g ≠ 2 := by
    rintro rfl
    have h1 : (2 : ℕ) ∣ Nat.gcd (G (shift a i) n) 2 := Nat.dvd_gcd hdvd (dvd_refl 2)
    rw [hodd] at h1
    exact absurd h1 (by decide)
  omega

private theorem two_letter_diff (b0 b1 c0 c1 : Bool)
    (hcnt : ((if b0 then 1 else 0) + (if b1 then 1 else 0) : ℕ) =
      (if c0 then 1 else 0) + (if c1 then 1 else 0))
    (hmis : b0 ≠ c0 ∨ b1 ≠ c1) :
    ((multiplier b1 : ℤ) * digit b0 + 2 * digit b1) -
        ((multiplier c1 : ℤ) * digit c0 + 2 * digit c1) = 1 ∨
      ((multiplier b1 : ℤ) * digit b0 + 2 * digit b1) -
        ((multiplier c1 : ℤ) * digit c0 + 2 * digit c1) = -1 := by
  revert hcnt hmis
  cases b0 <;> cases b1 <;> cases c0 <;> cases c1 <;> simp [multiplier, digit]

/-- **Coprimality at distance two**, window form (manuscript line 3109: "At
distance two the unequal-count differences give only 2 or 8, and the
equal-count distinct suffixes are `01, 10`"). -/
theorem cancelpack_pair_two (w : ℕ → Bool) (n : ℕ) (hn : 2 ≤ n)
    (hmis : w 0 ≠ w n ∨ w 1 ≠ w (n + 1)) :
    Nat.gcd (G w n) (G (shift w 2) n) = 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  have hgl : Nat.gcd (G w (m + 2)) (G (shift w 2) (m + 2)) ∣ G w (m + 2) :=
    Nat.gcd_dvd_left _ _
  have hgr : Nat.gcd (G w (m + 2)) (G (shift w 2) (m + 2)) ∣ G (shift w 2) (m + 2) :=
    Nat.gcd_dvd_right _ _
  generalize Nat.gcd (G w (m + 2)) (G (shift w 2) (m + 2)) = g at hgl hgr ⊢
  have hodd : IsCoprime (g : ℤ) 2 :=
    (G_isCoprime_two w (m + 2) (by omega)).of_isCoprime_of_dvd_left
      (Int.natCast_dvd_natCast.mpr hgl)
  have hone : (g : ℤ) ∣ 1 := by
    rcases cancelpack_core w m 2 (by omega) g hgl hgr with ⟨hcnt, hd⟩ | ⟨δ, hδ0, hδ2, hd⟩
    · have hm0 : shift w (2 + m) 0 = w (m + 2) := by
        rw [shift_apply]
        congr 1
        omega
      have hm1 : shift w (2 + m) 1 = w (m + 2 + 1) := by
        rw [shift_apply]
        congr 1
        omega
      rw [C_two, C_two, hm0, hm1] at hd
      rw [oddCount_two, oddCount_two, hm0, hm1] at hcnt
      rcases two_letter_diff (w 0) (w 1) (w (m + 2)) (w (m + 2 + 1)) hcnt hmis with h | h
      · rw [h] at hd
        exact hd
      · rw [h] at hd
        exact dvd_neg.mp hd
    · rcases (by omega : δ = 1 ∨ δ = 2) with rfl | rfl
      · have e : (3 : ℤ) ^ 1 - 1 = 1 * 2 := by norm_num
        rw [e] at hd
        exact hodd.dvd_of_dvd_mul_right hd
      · have e : (3 : ℤ) ^ 2 - 1 = 1 * 2 ^ 3 := by norm_num
        rw [e] at hd
        exact (hodd.pow_right (n := 3)).dvd_of_dvd_mul_right hd
  have h1 : g ∣ 1 := by exact_mod_cast hone
  exact Nat.dvd_one.mp h1

/-- **Coprimality at distance two** in the manuscript's indexing (line 3109):
if `a_i ≠ a_{i+n}` or `a_{i+1} ≠ a_{i+1+n}` then `G_i` and `G_{i+2}` are
coprime. -/
theorem cancelpack_distance_two (a : ℕ → Bool) (n i : ℕ) (hn : 2 ≤ n)
    (h : a i ≠ a (i + n) ∨ a (i + 1) ≠ a (i + 1 + n)) :
    Nat.gcd (G (shift a i) n) (G (shift a (i + 2)) n) = 1 := by
  have e0 : shift a i 0 = a i := by rw [shift_apply, Nat.zero_add]
  have e1 : shift a i n = a (i + n) := by rw [shift_apply, Nat.add_comm]
  have e2 : shift a i 1 = a (i + 1) := by rw [shift_apply, Nat.add_comm]
  have e3 : shift a i (n + 1) = a (i + 1 + n) := by
    rw [shift_apply]
    congr 1
    omega
  have h' := cancelpack_pair_two (shift a i) n hn (by rw [e0, e1, e2, e3]; exact h)
  rw [shift_shift] at h'
  exact h'

/-! ### K6b. Suffix uniqueness: a step of `thm:gcdlaw` -/

/-- **Suffix uniqueness** (manuscript line 3200, proof of `thm:gcdlaw`:
"fix the prefix before the last `ℓ` bits.  The required count forces the
suffix count.  Since `H(uv) = 3^{s(v)} H(u) + 2^{|u|} H(v)` and
`0 ≤ H(v) < 3^ℓ ≤ m`, at most one suffix attains the prescribed residue and
count").  Two words of length `k + l` with the same first `k` letters and the
same odd count, whose carries satisfy the same congruence `m ∣ a H + b`
with `m ≥ 3^l` odd and prime to `a`, are equal.  (The manuscript has `m`
dividing a `D_0` coprime to 6 and `gcd(a, D_0) = 1`; only `m` odd and
`gcd(a, m) = 1` are used.) -/
theorem suffix_unique (w w' : ℕ → Bool) (k l : ℕ) (m a b : ℤ)
    (hpre : ∀ i < k, w i = w' i)
    (hcount : oddCount w (k + l) = oddCount w' (k + l))
    (hm2 : IsCoprime m 2) (hma : IsCoprime m a) (hlm : 3 ^ l ≤ m)
    (h1 : m ∣ a * C w (k + l) + b) (h2 : m ∣ a * C w' (k + l) + b) :
    ∀ i < k + l, w i = w' i := by
  have hsv : oddCount (shift w k) l = oddCount (shift w' k) l := by
    rw [oddCount_add, oddCount_add, oddCount_congr hpre] at hcount
    exact Nat.add_left_cancel hcount
  have hd : m ∣ a * (2 ^ k * (C (shift w k) l - C (shift w' k) l)) := by
    have h := dvd_sub h1 h2
    have he : a * C w (k + l) + b - (a * C w' (k + l) + b) =
        a * (2 ^ k * (C (shift w k) l - C (shift w' k) l)) := by
      rw [C_add w k l, C_add w' k l, hsv, C_congr hpre]
      ring
    rw [he] at h
    exact h
  have hd' : m ∣ C (shift w k) l - C (shift w' k) l :=
    (hm2.pow_right (n := k)).dvd_of_dvd_mul_left (hma.dvd_of_dvd_mul_left hd)
  have hC : C (shift w k) l = C (shift w' k) l := by
    by_contra hne
    have hlt := int_lt_of_dvd_sub hd' hne (C_nonneg _ _) (C_nonneg _ _)
      (C_lt_three_pow _ _) (C_lt_three_pow _ _)
    linarith
  have hsuf := word_eq_of_carry_eq l (shift w k) (shift w' k) hsv hC
  intro i hi
  rcases Nat.lt_or_ge i k with hik | hik
  · exact hpre i hik
  · have h := hsuf (i - k) (by omega)
    rw [shift_apply, shift_apply, Nat.sub_add_cancel hik] at h
    exact h

/-! ### Finite words as lists

A thin interface for finite words.  `carry`, `ones`, `denom`, `cancel` are
*defined* through `ResonantClosure.C`, `oddCount`, `ResonantClosure.D` and
`G`, and `carry_prefixList` etc. show that conversely every `C w n` is the
carry of the list of the first `n` letters of `w`. -/

/-- The infinite word obtained by padding a list with `false`. -/
def ofList (l : List Bool) : ℕ → Bool := fun i => l.getD i false

/-- Unfolding lemma for `ofList` (auxiliary). -/
theorem ofList_apply (l : List Bool) (i : ℕ) : ofList l i = l.getD i false := rfl

/-- The carry `H(l)` of a finite word, by definition `C (ofList l) l.length`. -/
def carry (l : List Bool) : ℤ := C (ofList l) l.length

/-- The odd count `s(l)` of a finite word (`ones_eq_count`: it is
`l.count true`). -/
def ones (l : List Bool) : ℕ := oddCount (ofList l) l.length

/-- The denominator `D(l) = 2^{|l|} - 3^{s(l)}` of a finite word. -/
def denom (l : List Bool) : ℤ := D (ofList l) l.length

/-- The cancellation `G(l) = gcd(H(l), |D(l)|)` of a finite word. -/
def cancel (l : List Bool) : ℕ := G (ofList l) l.length

/-- The denominator of a finite word, written out (eq:weights, line 51). -/
theorem denom_eq (l : List Bool) : denom l = 2 ^ l.length - 3 ^ ones l := rfl

/-- The cancellation of a finite word, written out (manuscript line 3082). -/
theorem cancel_eq (l : List Bool) : cancel l = Int.gcd (carry l) (denom l) := rfl

/-- `G(l)` divides the carry `H(l)`. -/
theorem cancel_dvd_carry (l : List Bool) : (cancel l : ℤ) ∣ carry l :=
  G_dvd_C _ _

/-- `G(l)` divides the denominator `D(l)`. -/
theorem cancel_dvd_denom (l : List Bool) : (cancel l : ℤ) ∣ denom l :=
  G_dvd_D _ _

/-- The padded word of `u ++ v` starts with `u` (auxiliary). -/
theorem ofList_append_left (u v : List Bool) :
    ∀ i < u.length, ofList (u ++ v) i = ofList u i := by
  intro i hi
  exact List.getD_append u v false i hi

/-- The padded word of `u ++ v`, shifted by `|u|`, is the padded word of `v`
(auxiliary). -/
theorem shift_ofList_append (u v : List Bool) :
    shift (ofList (u ++ v)) u.length = ofList v := by
  funext i
  rw [shift_apply, ofList_apply, ofList_apply,
    List.getD_append_right u v false (i + u.length) (Nat.le_add_left _ _),
    Nat.add_sub_cancel]

/-- `s(uv) = s(u) + s(v)`. -/
theorem ones_append (u v : List Bool) : ones (u ++ v) = ones u + ones v := by
  unfold ones
  rw [List.length_append, oddCount_add, shift_ofList_append,
    oddCount_congr (ofList_append_left u v)]

/-- **K1 for lists** (manuscript lines 3200, 4765):
`H(uv) = 3^{s(v)} H(u) + 2^{|u|} H(v)`. -/
theorem carry_append (u v : List Bool) :
    carry (u ++ v) = 3 ^ ones v * carry u + 2 ^ u.length * carry v := by
  unfold carry ones
  rw [List.length_append, C_add, shift_ofList_append,
    C_congr (ofList_append_left u v)]

/-- `D(uv) = 2^{|u|} D(v) + 3^{s(v)} D(u)`. -/
theorem denom_append (u v : List Bool) :
    denom (u ++ v) = 2 ^ u.length * denom v + 3 ^ ones v * denom u := by
  rw [denom_eq, denom_eq, denom_eq, ones_append, List.length_append, pow_add, pow_add]
  ring

/-- The carry of the empty list is `0`. -/
theorem carry_nil : carry [] = 0 := rfl

/-- The odd count of the empty list is `0`. -/
theorem ones_nil : ones [] = 0 := rfl

/-- The carry of a one-letter word is its letter. -/
theorem carry_singleton (a : Bool) : carry [a] = digit a := by
  have h : ofList [a] 0 = a := rfl
  show C (ofList [a]) 1 = digit a
  rw [C_succ, C_zero, h]
  ring

/-- The odd count of a one-letter word. -/
theorem ones_singleton (a : Bool) : ones [a] = if a then 1 else 0 := by
  have h : ofList [a] 0 = a := rfl
  show oddCount (ofList [a]) 1 = if a then 1 else 0
  rw [oddCount_succ, oddCount_zero, Nat.zero_add, h]

/-- Removing the first letter: `H(a v) = 3^{s(v)} a + 2 H(v)`. -/
theorem carry_cons (a : Bool) (l : List Bool) :
    carry (a :: l) = 3 ^ ones l * digit a + 2 * carry l := by
  have h := carry_append [a] l
  rw [List.singleton_append] at h
  rw [h, carry_singleton, List.length_singleton, pow_one]

/-- Removing the first letter from the odd count. -/
theorem ones_cons (a : Bool) (l : List Bool) :
    ones (a :: l) = (if a then 1 else 0) + ones l := by
  have h := ones_append [a] l
  rw [List.singleton_append] at h
  rw [h, ones_singleton]

/-- The odd count is the number of `true` letters. -/
theorem ones_eq_count (l : List Bool) : ones l = l.count true := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [ones_cons, ih, List.count_cons]
    cases a <;> simp [Nat.add_comm]

/-- The odd count of a finite word is at most its length. -/
theorem ones_le_length (l : List Bool) : ones l ≤ l.length :=
  oddCount_le_length _ _

/-- The first `n` letters of an infinite word, as a list. -/
def prefixList (w : ℕ → Bool) (n : ℕ) : List Bool := (List.range n).map w

/-- The list of the first `n` letters has length `n` (auxiliary). -/
theorem length_prefixList (w : ℕ → Bool) (n : ℕ) : (prefixList w n).length = n := by
  simp [prefixList]

/-- The padded word of `prefixList w n` agrees with `w` on the first `n`
letters (auxiliary). -/
theorem ofList_prefixList (w : ℕ → Bool) (n : ℕ) :
    ∀ i < n, ofList (prefixList w n) i = w i := by
  intro i hi
  rw [ofList_apply, List.getD_eq_getElem _ _ (by rw [length_prefixList]; exact hi)]
  simp [prefixList]

/-- Agreement with `ResonantClosure.C`: the carry of the list of the first
`n` letters of `w` is `C w n`. -/
theorem carry_prefixList (w : ℕ → Bool) (n : ℕ) : carry (prefixList w n) = C w n := by
  unfold carry
  rw [length_prefixList]
  exact C_congr (ofList_prefixList w n)

/-- Agreement with `oddCount`: the odd count of the list of the first `n`
letters of `w` is `oddCount w n`. -/
theorem ones_prefixList (w : ℕ → Bool) (n : ℕ) :
    ones (prefixList w n) = oddCount w n := by
  unfold ones
  rw [length_prefixList]
  exact oddCount_congr (ofList_prefixList w n)

/-- Agreement with `ResonantClosure.D`. -/
theorem denom_prefixList (w : ℕ → Bool) (n : ℕ) : denom (prefixList w n) = D w n := by
  unfold denom
  rw [length_prefixList]
  exact D_congr (ofList_prefixList w n)

/-- Agreement with `G`. -/
theorem cancel_prefixList (w : ℕ → Bool) (n : ℕ) : cancel (prefixList w n) = G w n := by
  unfold cancel
  rw [length_prefixList]
  exact G_congr (ofList_prefixList w n)

/-- **K2 for lists** (manuscript lines 3718, 4768): the parity of the carry
of a nonempty word is its first letter. -/
theorem carry_emod_two (a : Bool) (l : List Bool) : carry (a :: l) % 2 = digit a :=
  C_emod_two (ofList (a :: l)) (a :: l).length (Nat.succ_pos _)

/-- Words with different first letters have different carries. -/
theorem carry_ne_of_head_ne (a b : Bool) (A B : List Bool) (h : a ≠ b) :
    carry (a :: A) ≠ carry (b :: B) := by
  intro he
  have h1 := carry_emod_two a A
  rw [he, carry_emod_two] at h1
  exact h (digit_injective h1).symm

/-- **K3 for lists.** -/
theorem carry_nonneg (l : List Bool) : 0 ≤ carry l := C_nonneg _ _

/-- **K3 for lists**, sharp upper bound (manuscript line 4766). -/
theorem carry_le (l : List Bool) :
    carry l ≤ 2 ^ (l.length - ones l) * (3 ^ ones l - 2 ^ ones l) := C_le _ _

/-- **K3 for lists**, weight form `C_P < 2^{w_P}` (manuscript line 4766). -/
theorem carry_lt_weight (l : List Bool) :
    carry l < 2 ^ (l.length - ones l) * 3 ^ ones l := C_lt_weight _ _

/-- **K3 for lists**, crude form (manuscript lines 3109, 3200). -/
theorem carry_lt_three_pow (l : List Bool) : carry l < 3 ^ l.length :=
  C_lt_three_pow _ _

/-- **K3 for lists**, sharp lower bound. -/
theorem carry_lower (l : List Bool) : 3 ^ ones l - 2 ^ ones l ≤ carry l :=
  C_lower _ _

/-- **K4 for lists** (manuscript line 3109): length, odd count and carry
determine the word. -/
theorem list_eq_of_carry_eq (l l' : List Bool) (hlen : l.length = l'.length)
    (hs : ones l = ones l') (hc : carry l = carry l') : l = l' := by
  have h := word_eq_of_carry_eq l.length (ofList l) (ofList l')
    (by unfold ones at hs; rw [hs, hlen]) (by unfold carry at hc; rw [hc, hlen])
  apply List.ext_getElem hlen
  intro i h1 h2
  have hi := h i h1
  rw [ofList_apply, ofList_apply, List.getD_eq_getElem _ _ h1,
    List.getD_eq_getElem _ _ h2] at hi
  exact hi

/-- **K5 for lists, one-letter rotation identity** (manuscript lines 3092,
3688, 3717): `2 H(l a) = 3^a H(a l) + a D`. -/
theorem carry_rotate_one (a : Bool) (l : List Bool) :
    2 * carry (l ++ [a]) =
      (multiplier a : ℤ) * carry (a :: l) + digit a * denom (a :: l) := by
  rw [carry_append, carry_singleton, ones_singleton, carry_cons, denom_eq, ones_cons,
    List.length_cons]
  cases a
  · rw [mult_false, digit_false]
    simp
  · rw [mult_true, digit_true]
    simp only [↓reduceIte]
    ring

/-- Moving the first letter to the end does not change the odd count. -/
theorem ones_rotate_one (a : Bool) (l : List Bool) : ones (l ++ [a]) = ones (a :: l) := by
  rw [ones_append, ones_singleton, ones_cons, Nat.add_comm]

/-- Moving the first letter to the end does not change `G` (one step of
`cancel_rotate`; manuscript lines 3092, 3688). -/
theorem cancel_rotate_one (a : Bool) (l : List Bool) :
    cancel (l ++ [a]) = cancel (a :: l) := by
  have hlen : (l ++ [a]).length = (a :: l).length := by simp
  unfold cancel
  rw [hlen]
  refine (G_congr ?_).trans (G_rot (a :: l).length 1 (ofList (a :: l)))
  intro i hi
  rw [List.length_cons] at hi ⊢
  rcases Nat.lt_or_ge i l.length with h | h
  · rw [rot_one_apply_lt _ _ _ (by omega), ofList_apply, ofList_apply,
      List.getD_append l [a] false i h, List.getD_cons_succ]
  · have hi' : i = l.length := by omega
    subst hi'
    have h1 := rot_one_apply_last (l.length + 1) (ofList (a :: l)) (by omega)
    rw [Nat.add_sub_cancel] at h1
    rw [h1, ofList_apply, ofList_apply,
      List.getD_append_right l [a] false l.length (le_refl _), Nat.sub_self]
    rfl

/-- The odd count is invariant under `List.rotate`. -/
theorem ones_rotate (l : List Bool) (k : ℕ) : ones (l.rotate k) = ones l := by
  induction k generalizing l with
  | zero => rw [List.rotate_zero]
  | succ k ih =>
    cases l with
    | nil => simp
    | cons a l => rw [List.rotate_cons_succ, ih, ones_rotate_one]

/-- The denominator is invariant under `List.rotate`. -/
theorem denom_rotate (l : List Bool) (k : ℕ) : denom (l.rotate k) = denom l := by
  rw [denom_eq, denom_eq, List.length_rotate, ones_rotate]

/-- **K5 for lists, gcd invariance** (manuscript lines 3092, 3688, 3717):
`gcd(H, |D|)` is the same for all cyclic rotations of a word.  No hypothesis
is needed. -/
theorem cancel_rotate (l : List Bool) (k : ℕ) : cancel (l.rotate k) = cancel l := by
  induction k generalizing l with
  | zero => rw [List.rotate_zero]
  | succ k ih =>
    cases l with
    | nil => simp
    | cons a l => rw [List.rotate_cons_succ, ih, cancel_rotate_one]

/-- `G(uv) = G(vu)`. -/
theorem cancel_append_comm (u v : List Bool) : cancel (u ++ v) = cancel (v ++ u) := by
  rw [← List.rotate_append_length_eq u v, cancel_rotate]

/-- The denominator of a nonempty finite word is odd. -/
theorem denom_isCoprime_two (l : List Bool) (h : l ≠ []) : IsCoprime (denom l) 2 :=
  D_isCoprime_two _ _ (List.length_pos_iff.mpr h)

/-- The denominator of a finite word with an odd letter is prime to 3. -/
theorem denom_isCoprime_three (l : List Bool) (h : 0 < ones l) :
    IsCoprime (denom l) 3 :=
  D_isCoprime_three _ _ h

/-- **Distance three is possible** (manuscript line 3109: "`011000110` has
width-six cancellations `5, 1, 1, 5`"): the four windows of width 6 of
`011000110`.  The first window `011000` is also the example of line 3789
(`D = 55`, `G = 5`). -/
theorem cancelpack_distance_three_example :
    G (ofList [false, true, true, false, false, false, true, true, false]) 6 = 5 ∧
      G (shift (ofList [false, true, true, false, false, false, true, true, false]) 1) 6 = 1 ∧
      G (shift (ofList [false, true, true, false, false, false, true, true, false]) 2) 6 = 1 ∧
      G (shift (ofList [false, true, true, false, false, false, true, true, false]) 3) 6 = 5 ∧
      D (ofList [false, true, true, false, false, false, true, true, false]) 6 = 55 := by
  decide

/-! ### K6c. Closed modular walks: steps of `thm:two_branch` and `thm:interlace` -/

/-- **Three-word carry formula for lists** (manuscript line 4851, proof of
`thm:interlace`): `C_{ABC} = 3^{s_B+s_C} C_A + 2^{|A|} 3^{s_C} C_B +
2^{|A|+|B|} C_C`. -/
theorem carry_append_three (A B E : List Bool) :
    carry (A ++ B ++ E) =
      3 ^ (ones B + ones E) * carry A + 2 ^ A.length * 3 ^ ones E * carry B +
        2 ^ (A.length + B.length) * carry E := by
  rw [carry_append, carry_append, List.length_append, pow_add, pow_add]
  ring

/-- The integer `2^{w_P} = 2^{|P| - s_P} 3^{s_P}` attached to the additive
weight `w_P = |P| - s_P + s_P log_2 3` of the manuscript (line 4761). -/
def weightPow (P : List Bool) : ℤ := 2 ^ (P.length - ones P) * 3 ^ ones P

/-- The weight `2^{w_P}` is positive. -/
theorem weightPow_pos (P : List Bool) : 0 < weightPow P := by
  unfold weightPow
  positivity

/-- The weight is additive: `2^{w_{PQ}} = 2^{w_P} 2^{w_Q}`. -/
theorem weightPow_append (P Q : List Bool) :
    weightPow (P ++ Q) = weightPow P * weightPow Q := by
  unfold weightPow
  have hP := ones_le_length P
  have hQ := ones_le_length Q
  have e : (P ++ Q).length - ones (P ++ Q) =
      (P.length - ones P) + (Q.length - ones Q) := by
    rw [List.length_append, ones_append]
    omega
  rw [e, ones_append, pow_add, pow_add]
  ring

/-- `C_P < 2^{w_P}` (manuscript line 4766). -/
theorem carry_lt_weightPow (P : List Bool) : carry P < weightPow P :=
  carry_lt_weight P

/-- `Arc m P x y`: reading the labelled path `P` from the residue `x` modulo
`m` ends at the residue `y`, in the cleared form
`m ∣ 3^{s_P} x + C_P - 2^{|P|} y`.  As for `ResonantClosure.Walk`, the labels
are not tied to the parities of representatives.  `arc_of_walk_segment`
shows that every segment of a `ResonantClosure.Walk` is an arc. -/
def Arc (m : ℤ) (P : List Bool) (x y : ℤ) : Prop :=
  m ∣ 3 ^ ones P * x + carry P - 2 ^ P.length * y

/-- Arcs compose along concatenation. -/
theorem Arc.append {m : ℤ} {P Q : List Bool} {x y z : ℤ}
    (h1 : Arc m P x y) (h2 : Arc m Q y z) : Arc m (P ++ Q) x z := by
  unfold Arc at h1 h2 ⊢
  have he : 3 ^ ones (P ++ Q) * x + carry (P ++ Q) - 2 ^ (P ++ Q).length * z =
      3 ^ ones Q * (3 ^ ones P * x + carry P - 2 ^ P.length * y) +
        2 ^ P.length * (3 ^ ones Q * y + carry Q - 2 ^ Q.length * z) := by
    rw [ones_append, carry_append, List.length_append, pow_add, pow_add]
    ring
  rw [he]
  exact dvd_add (dvd_mul_of_dvd_right h1 _) (dvd_mul_of_dvd_right h2 _)

/-- A loop at `x` is the congruence `C_P ≡ D_P x (mod m)`. -/
theorem arc_loop_iff (m : ℤ) (P : List Bool) (x : ℤ) :
    Arc m P x x ↔ m ∣ carry P - denom P * x := by
  unfold Arc
  have e : 3 ^ ones P * x + carry P - 2 ^ P.length * x = carry P - denom P * x := by
    rw [denom_eq]
    ring
  rw [e]

/-- A walk restricted to a later starting time is a walk for the shifted word. -/
theorem walk_shift (m : ℤ) (w : ℕ → Bool) (f : ℕ → ℤ) (n i k : ℕ)
    (h : Walk m w f n) (hik : i + k ≤ n) :
    Walk m (shift w i) (fun t => f (t + i)) k := by
  intro t ht
  have h1 := h (t + i) (by omega)
  have e : t + 1 + i = t + i + 1 := by omega
  show m ∣ (multiplier (w (t + i)) : ℤ) * f (t + i) + digit (w (t + i)) - 2 * f (t + 1 + i)
  rw [e]
  exact h1

/-- A modular walk of length `n` is an arc from its first to its last residue
(this is `ResonantClosure.walk_numerator`). -/
theorem arc_of_walk (m : ℤ) (w : ℕ → Bool) (f : ℕ → ℤ) (n : ℕ) (h : Walk m w f n) :
    Arc m (prefixList w n) (f 0) (f n) := by
  have h1 := walk_numerator m w f n h
  unfold Arc
  rw [ones_prefixList, carry_prefixList, length_prefixList]
  exact h1

/-- Every segment `[i, j]` of a modular walk is an arc from `f i` to `f j`
labelled by the corresponding subword. -/
theorem arc_of_walk_segment (m : ℤ) (w : ℕ → Bool) (f : ℕ → ℤ) (n i j : ℕ)
    (h : Walk m w f n) (hij : i ≤ j) (hjn : j ≤ n) :
    Arc m (prefixList (shift w i) (j - i)) (f i) (f j) := by
  have h1 := arc_of_walk m (shift w i) (fun t => f (t + i)) (j - i)
    (walk_shift m w f n i (j - i) h (by omega))
  simp only [Nat.zero_add, Nat.sub_add_cancel hij] at h1
  exact h1

/-- Two arcs with the same endpoints, length and odd count have congruent
carries. -/
theorem arc_carry_sub {m : ℤ} {P Q : List Bool} {x y : ℤ}
    (hP : Arc m P x y) (hQ : Arc m Q x y)
    (hlen : P.length = Q.length) (hs : ones P = ones Q) : m ∣ carry P - carry Q := by
  unfold Arc at hP hQ
  have h := dvd_sub hP hQ
  rw [hlen, hs] at h
  have he : 3 ^ ones Q * x + carry P - 2 ^ Q.length * y -
      (3 ^ ones Q * x + carry Q - 2 ^ Q.length * y) = carry P - carry Q := by ring
  rw [he] at h
  exact h

/-- **Shared-suffix test of `thm:two_branch`** (manuscript lines 4769–4771):
"If two loops `AS, BS` at the same vertex start with different bits, with
`A, B` nonempty, compose them in either order and cancel the common final
`S`.  Then `m ∣ C_{ASB} - C_{BSA} ≠ 0` by parity."  Here the vertex is the
residue `x`, and it is *assumed* that both loops pass through the same
residue `y` before reading `S`: `A`, `B` are arcs from `x` to `y` whose first
letters `a ≠ b` differ and `S` is an arc from `y` to `x`.  No coprimality
hypothesis on `m` is needed in this form.  The form with two loops `AS`, `BS`
at `x` and no assumption on the intermediate residues is
`shared_suffix_test_loops`; it needs `m` prime to 3. -/
theorem shared_suffix_test (m x y : ℤ) (a b : Bool) (A B S : List Bool) (hab : a ≠ b)
    (hA : Arc m (a :: A) x y) (hB : Arc m (b :: B) x y) (hS : Arc m S y x) :
    m ∣ carry ((a :: A) ++ S ++ (b :: B)) - carry ((b :: B) ++ S ++ (a :: A)) ∧
      carry ((a :: A) ++ S ++ (b :: B)) ≠ carry ((b :: B) ++ S ++ (a :: A)) := by
  constructor
  · apply arc_carry_sub ((hA.append hS).append hB) ((hB.append hS).append hA)
    · simp only [List.length_append]
      omega
    · simp only [ones_append]
      omega
  · simp only [List.cons_append]
    exact carry_ne_of_head_ne a b _ _ hab

/-- **Conclusion of the shared-suffix test** (manuscript line 4772: "Hence
`w_A + w_B + w_S > L`, charging the shared suffix only once"), in the
multiplicative form `|m| < 2^{w_A} 2^{w_S} 2^{w_B}`. -/
theorem shared_suffix_bound (m x y : ℤ) (a b : Bool) (A B S : List Bool) (hab : a ≠ b)
    (hA : Arc m (a :: A) x y) (hB : Arc m (b :: B) x y) (hS : Arc m S y x) :
    |m| < weightPow (a :: A) * weightPow S * weightPow (b :: B) := by
  obtain ⟨hd, hne⟩ := shared_suffix_test m x y a b A B S hab hA hB hS
  have hX : carry ((a :: A) ++ S ++ (b :: B)) < weightPow ((a :: A) ++ S ++ (b :: B)) :=
    carry_lt_weightPow _
  have hY : carry ((b :: B) ++ S ++ (a :: A)) < weightPow ((b :: B) ++ S ++ (a :: A)) :=
    carry_lt_weightPow _
  rw [weightPow_append, weightPow_append] at hX hY
  have e : weightPow (b :: B) * weightPow S * weightPow (a :: A) =
      weightPow (a :: A) * weightPow S * weightPow (b :: B) := by ring
  rw [e] at hY
  exact int_lt_of_dvd_sub ((abs_dvd m _).mpr hd) hne (carry_nonneg _) (carry_nonneg _) hX hY

/-- **Shared-suffix test of `thm:two_branch`, loop form** (manuscript lines
4769–4771, as worded there): two loops `AS`, `BS` at the same residue `x`
modulo `m`, with `A = a A'`, `B = b B'` starting with different letters.
Composing them in either order gives `m ∣ C_{ASBS} - C_{BSAS} =
3^{s_S} (C_{ASB} - C_{BSA})`, and the common final `S` is cancelled using
`gcd(m, 3) = 1`.  Nothing is assumed about the residues reached after `A`
and after `B`. -/
theorem shared_suffix_test_loops (m x : ℤ) (a b : Bool) (A B S : List Bool)
    (hab : a ≠ b) (hm3 : IsCoprime m 3)
    (hA : Arc m ((a :: A) ++ S) x x) (hB : Arc m ((b :: B) ++ S) x x) :
    m ∣ carry ((a :: A) ++ S ++ (b :: B)) - carry ((b :: B) ++ S ++ (a :: A)) ∧
      carry ((a :: A) ++ S ++ (b :: B)) ≠ carry ((b :: B) ++ S ++ (a :: A)) := by
  constructor
  · have h : m ∣ carry ((a :: A) ++ S ++ ((b :: B) ++ S)) -
        carry ((b :: B) ++ S ++ ((a :: A) ++ S)) := by
      apply arc_carry_sub (hA.append hB) (hB.append hA)
      · simp only [List.length_append]
        omega
      · simp only [ones_append]
        omega
    have e1 : (a :: A) ++ S ++ ((b :: B) ++ S) = ((a :: A) ++ S ++ (b :: B)) ++ S :=
      (List.append_assoc ((a :: A) ++ S) (b :: B) S).symm
    have e2 : (b :: B) ++ S ++ ((a :: A) ++ S) = ((b :: B) ++ S ++ (a :: A)) ++ S :=
      (List.append_assoc ((b :: B) ++ S) (a :: A) S).symm
    have hX := carry_append ((a :: A) ++ S ++ (b :: B)) S
    have hY := carry_append ((b :: B) ++ S ++ (a :: A)) S
    have hl : ((a :: A) ++ S ++ (b :: B)).length = ((b :: B) ++ S ++ (a :: A)).length := by
      simp only [List.length_append]
      omega
    have he : carry ((a :: A) ++ S ++ ((b :: B) ++ S)) -
        carry ((b :: B) ++ S ++ ((a :: A) ++ S)) =
        3 ^ ones S *
          (carry ((a :: A) ++ S ++ (b :: B)) - carry ((b :: B) ++ S ++ (a :: A))) := by
      rw [e1, e2, hX, hY, hl]
      ring
    rw [he] at h
    exact (hm3.pow_right (n := ones S)).dvd_of_dvd_mul_left h
  · simp only [List.cons_append]
    exact carry_ne_of_head_ne a b _ _ hab

/-- **Conclusion of the shared-suffix test, loop form** (manuscript line
4772: "Hence `w_A + w_B + w_S > L`, charging the shared suffix only once"):
`|m| < 2^{w_A} 2^{w_S} 2^{w_B}` for two loops `AS`, `BS` at the same residue
modulo `m` prime to 3 whose first letters differ. -/
theorem shared_suffix_bound_loops (m x : ℤ) (a b : Bool) (A B S : List Bool)
    (hab : a ≠ b) (hm3 : IsCoprime m 3)
    (hA : Arc m ((a :: A) ++ S) x x) (hB : Arc m ((b :: B) ++ S) x x) :
    |m| < weightPow (a :: A) * weightPow S * weightPow (b :: B) := by
  obtain ⟨hd, hne⟩ := shared_suffix_test_loops m x a b A B S hab hm3 hA hB
  have hX : carry ((a :: A) ++ S ++ (b :: B)) < weightPow ((a :: A) ++ S ++ (b :: B)) :=
    carry_lt_weightPow _
  have hY : carry ((b :: B) ++ S ++ (a :: A)) < weightPow ((b :: B) ++ S ++ (a :: A)) :=
    carry_lt_weightPow _
  rw [weightPow_append, weightPow_append] at hX hY
  have e : weightPow (b :: B) * weightPow S * weightPow (a :: A) =
      weightPow (a :: A) * weightPow S * weightPow (b :: B) := by ring
  rw [e] at hY
  exact int_lt_of_dvd_sub ((abs_dvd m _).mpr hd) hne (carry_nonneg _) (carry_nonneg _) hX hY

/-- **The two expressions for `J`** (manuscript lines 4778–4783, joining-path
test of `thm:two_branch`):
`(3^{s_P} C_A + C_P D_A) D_B - 2^{|P|} C_B D_A =
 -C_{APB} + 2^{|B|} C_{AP} + 3^{s_A} C_{PB} - 3^{s_A} 2^{|B|} C_P`. -/
theorem joining_path_identity (A P B : List Bool) :
    (3 ^ ones P * carry A + carry P * denom A) * denom B -
        2 ^ P.length * carry B * denom A =
      -carry (A ++ P ++ B) + 2 ^ B.length * carry (A ++ P) +
        3 ^ ones A * carry (P ++ B) - 3 ^ ones A * 2 ^ B.length * carry P := by
  simp only [carry_append, denom_eq, List.length_append, pow_add]
  ring

/-- **`m ∣ J`** (manuscript line 4776: "The loop equations and the affine
formula for `P` give `m ∣ J`"): for a loop `A` at `x`, a loop `B` at `y` and
an arc `P` from `x` to `y`. -/
theorem joining_path_dvd (m x y : ℤ) (A P B : List Bool)
    (hA : Arc m A x x) (hB : Arc m B y y) (hP : Arc m P x y) :
    m ∣ (3 ^ ones P * carry A + carry P * denom A) * denom B -
        2 ^ P.length * carry B * denom A := by
  unfold Arc at hA hB hP
  have he : (3 ^ ones P * carry A + carry P * denom A) * denom B -
        2 ^ P.length * carry B * denom A =
      3 ^ ones P * denom B * (3 ^ ones A * x + carry A - 2 ^ A.length * x) +
        denom A * denom B * (3 ^ ones P * x + carry P - 2 ^ P.length * y) -
        2 ^ P.length * denom A * (3 ^ ones B * y + carry B - 2 ^ B.length * y) := by
    rw [denom_eq, denom_eq]
    ring
  rw [he]
  exact dvd_sub (dvd_add (dvd_mul_of_dvd_right hA _) (dvd_mul_of_dvd_right hP _))
    (dvd_mul_of_dvd_right hB _)

/-! ### K6d. Adjacent swaps and the arithmetic core of the balanced-word obstruction -/

/-- **Adjacent swap, list form** (manuscript line 3689: "An adjacent swap at
position `j` changes the carry by `±2^j 3^k` where `k` counts later ones"). -/
theorem carry_swap (p q : List Bool) :
    carry (p ++ [false, true] ++ q) - carry (p ++ [true, false] ++ q) =
      2 ^ p.length * 3 ^ ones q := by
  have h1 : carry [false, true] = 2 := by decide
  have h2 : carry [true, false] = 1 := by decide
  have h3 : ones [false, true] = 1 := by decide
  have h4 : ones [true, false] = 1 := by decide
  simp only [carry_append, List.length_append, List.length_cons, List.length_nil,
    h1, h2, h3, h4]
  ring

/-- **Adjacent swap, word form** (manuscript line 3689).  If `u` and `u'`
agree on the first `n` letters except that `u` reads `01` and `u'` reads `10`
at positions `t, t+1`, then `C(u) - C(u') = 2^t 3^k`, where `k` is the number
of ones of `u` after position `t + 1`. -/
theorem C_swap (u u' : ℕ → Bool) (n t : ℕ) (ht : t + 2 ≤ n)
    (hagree : ∀ i < n, i ≠ t → i ≠ t + 1 → u i = u' i)
    (h0 : u t = false) (h1 : u (t + 1) = true)
    (h0' : u' t = true) (h1' : u' (t + 1) = false) :
    C u n - C u' n = 2 ^ t * 3 ^ oddCount (shift u (t + 2)) (n - (t + 2)) := by
  obtain ⟨c, rfl⟩ : ∃ c, n = t + 2 + c := ⟨n - (t + 2), by omega⟩
  have hc : t + 2 + c - (t + 2) = c := by omega
  have hpre : ∀ i < t, u i = u' i := fun i hi => hagree i (by omega) (by omega) (by omega)
  have hsuf : ∀ i < c, shift u (t + 2) i = shift u' (t + 2) i := by
    intro i hi
    rw [shift_apply, shift_apply]
    exact hagree _ (by omega) (by omega) (by omega)
  have a0 : shift u t 0 = false := by rw [shift_apply, Nat.zero_add]; exact h0
  have a1 : shift u t 1 = true := by rw [shift_apply, Nat.add_comm]; exact h1
  have a0' : shift u' t 0 = true := by rw [shift_apply, Nat.zero_add]; exact h0'
  have a1' : shift u' t 1 = false := by rw [shift_apply, Nat.add_comm]; exact h1'
  have hC2 : C (shift u t) 2 = 2 := by
    rw [C_two, a0, a1, mult_true, digit_false, digit_true]
    norm_num
  have hC2' : C (shift u' t) 2 = 1 := by
    rw [C_two, a0', a1', mult_false, digit_false, digit_true]
    norm_num
  have hs2 : oddCount (shift u t) 2 = 1 := by
    rw [oddCount_two, a0, a1]
    simp
  have hs2' : oddCount (shift u' t) 2 = 1 := by
    rw [oddCount_two, a0', a1']
    simp
  rw [hc, C_add_three u t 2 c, C_add_three u' t 2 c, hC2, hC2', hs2, hs2',
    ← C_congr hpre, ← C_congr hsuf, ← oddCount_congr hsuf]
  ring

/-- A word with an odd letter among its first `n` letters has positive odd count. -/
theorem oddCount_pos_of_true (w : ℕ → Bool) (n i : ℕ) (hi : i < n) (h : w i = true) :
    0 < oddCount w n := by
  obtain ⟨c, rfl⟩ : ∃ c, n = i + c := ⟨n - i, by omega⟩
  have h1 : 0 < oddCount (shift w i) c :=
    oddCount_pos_of_first (shift w i) c (by omega)
      (by rw [shift_apply, Nat.zero_add]; exact h)
  rw [oddCount_add]
  omega

/-- **Arithmetic core of the balanced-word obstruction** (manuscript lines
3684–3691): if two words with the same cancellation `G` (for instance two
rotations of one word) differ by one adjacent swap `01 ↔ 10`, then
`gcd(H, |D|) = 1`: the common gcd divides `2^j 3^k` and `gcd(D, 6) = 1`. -/
theorem G_eq_one_of_swap (u u' : ℕ → Bool) (n t : ℕ) (ht : t + 2 ≤ n)
    (hagree : ∀ i < n, i ≠ t → i ≠ t + 1 → u i = u' i)
    (h0 : u t = false) (h1 : u (t + 1) = true)
    (h0' : u' t = true) (h1' : u' (t + 1) = false)
    (hG : G u' n = G u n) : G u n = 1 := by
  have hsw := C_swap u u' n t ht hagree h0 h1 h0' h1'
  have hd1 : (G u n : ℤ) ∣ C u n := G_dvd_C u n
  have hd2 : (G u n : ℤ) ∣ C u' n := by
    rw [← hG]
    exact G_dvd_C u' n
  have hd : (G u n : ℤ) ∣ 1 * (2 ^ t * 3 ^ oddCount (shift u (t + 2)) (n - (t + 2))) := by
    rw [one_mul, ← hsw]
    exact dvd_sub hd1 hd2
  have hpos : 0 < oddCount u n := oddCount_pos_of_true u n (t + 1) (by omega) h1
  have hn : 0 < n := by omega
  have c2 : IsCoprime (G u n : ℤ) 2 := G_isCoprime_two u n hn
  have c3 : IsCoprime (G u n : ℤ) 3 :=
    (D_isCoprime_three u n hpos).of_isCoprime_of_dvd_left (G_dvd_D u n)
  have hone : (G u n : ℤ) ∣ 1 :=
    (c2.pow_right.mul_right c3.pow_right).dvd_of_dvd_mul_right hd
  have h1' : G u n ∣ 1 := by exact_mod_cast hone
  exact Nat.dvd_one.mp h1'

/-- List form of the arithmetic core: if two rotations of `l` differ by one
adjacent swap, then `gcd(H(l), |D(l)|) = 1`. -/
theorem cancel_eq_one_of_swap (l p q : List Bool) (i j : ℕ)
    (h1 : l.rotate i = p ++ [false, true] ++ q)
    (h2 : l.rotate j = p ++ [true, false] ++ q) : cancel l = 1 := by
  have hc1 : cancel (p ++ [false, true] ++ q) = cancel l := by
    rw [← h1, cancel_rotate]
  have hc2 : cancel (p ++ [true, false] ++ q) = cancel l := by
    rw [← h2, cancel_rotate]
  have hd1 : (cancel l : ℤ) ∣ carry (p ++ [false, true] ++ q) := by
    rw [← hc1]
    exact cancel_dvd_carry _
  have hd2 : (cancel l : ℤ) ∣ carry (p ++ [true, false] ++ q) := by
    rw [← hc2]
    exact cancel_dvd_carry _
  have hD : (cancel l : ℤ) ∣ denom (p ++ [false, true] ++ q) := by
    rw [← hc1]
    exact cancel_dvd_denom _
  have hd : (cancel l : ℤ) ∣ 1 * (2 ^ p.length * 3 ^ ones q) := by
    rw [one_mul, ← carry_swap]
    exact dvd_sub hd1 hd2
  have hne : p ++ [false, true] ++ q ≠ [] := by simp
  have hpos : 0 < ones (p ++ [false, true] ++ q) := by
    have h3 : ones [false, true] = 1 := by decide
    rw [ones_append, ones_append, h3]
    omega
  have c2 : IsCoprime (cancel l : ℤ) 2 :=
    (denom_isCoprime_two _ hne).of_isCoprime_of_dvd_left hD
  have c3 : IsCoprime (cancel l : ℤ) 3 :=
    (denom_isCoprime_three _ hpos).of_isCoprime_of_dvd_left hD
  have hone : (cancel l : ℤ) ∣ 1 :=
    (c2.pow_right.mul_right c3.pow_right).dvd_of_dvd_mul_right hd
  have h1' : cancel l ∣ 1 := by exact_mod_cast hone
  exact Nat.dvd_one.mp h1'

private theorem three_pow_emod_eight (s : ℕ) :
    (3 : ℤ) ^ s % 8 = 1 ∨ (3 : ℤ) ^ s % 8 = 3 := by
  induction s with
  | zero => left; norm_num
  | succ s ih =>
    rw [pow_succ]
    omega

/-- **`D = 1` is impossible for `n ≥ 3`** (manuscript line 3692: "requires
`D = 1`, impossible modulo eight when `n ≥ 3`"). -/
theorem D_ne_one (w : ℕ → Bool) (n : ℕ) (hn : 3 ≤ n) : D w n ≠ 1 := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n - 3, by omega⟩
  have h3 := three_pow_emod_eight (oddCount w (k + 3))
  have h8 : (2 : ℤ) ^ (k + 3) = 8 * 2 ^ k := by ring
  unfold D
  rw [h8]
  omega

/-- **No positive integral cycle when `gcd(H, |D|) = 1` and `n ≥ 3`**
(manuscript lines 3691–3693: "A positive integral cycle of this type requires
`D = 1`, impossible modulo eight when `n ≥ 3`").  A positive integer `x`
realizing the word `w` with return time `n` gives `C = D x`, hence `D > 0`
and `D ∣ gcd(C, D)`. -/
theorem no_cycle_of_G_eq_one (w : ℕ → Bool) (n : ℕ) (hn : 3 ≤ n)
    (hs : 0 < oddCount w n) (hG : G w n = 1) :
    ¬ ∃ x : ℤ, 0 < x ∧ Realizes w x n := by
  rintro ⟨x, hx, hpar, hret⟩
  have hC := carry_displacement w n x hpar
  rw [hret, sub_self, mul_zero, add_zero] at hC
  have hCpos : 0 < C w n := (carry_sign w n).2 hs
  have hDpos : 0 < D w n := by
    by_contra hneg
    have h1 : D w n * x ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp hneg) hx.le
    linarith
  have hdvd : D w n ∣ (G w n : ℤ) :=
    Int.dvd_coe_gcd ⟨x, hC⟩ (dvd_refl _)
  rw [hG, Nat.cast_one] at hdvd
  have hle := Int.le_of_dvd (by norm_num) hdvd
  exact D_ne_one w n hn (by omega)

/-! ### K6e. Mechanical words of coprime clocks: the balanced-word obstruction -/

/-- The mechanical word of clocks `(n, s)` and intercept `h` (manuscript line
3662 with `h = 0`, line 3753 in general):
`v_j = ⌊((j+1)s + h)/n⌋ - ⌊(js + h)/n⌋`.  For `s < n` this difference is `1`
exactly when `(js + h) mod n + s ≥ n`, which is the definition used here;
`mech_floor` proves the equivalence with the floor formula. -/
def mech (n s h : ℕ) : ℕ → Bool := fun j => decide (n ≤ (j * s + h) % n + s)

/-- Unfolding lemma for `mech` (auxiliary). -/
theorem mech_apply (n s h j : ℕ) :
    mech n s h j = decide (n ≤ (j * s + h) % n + s) := rfl

/-- The definition of `mech` agrees with the manuscript's floor formula
(lines 3662, 3753) when `s < n`. -/
theorem mech_floor (n s h j : ℕ) (hsn : s < n) :
    ((j + 1) * s + h) / n = (j * s + h) / n + if mech n s h j then 1 else 0 := by
  have e : (j + 1) * s + h = (j * s + h) + s := by ring
  rw [e, Nat.add_div (by omega : 0 < n), Nat.div_eq_of_lt hsn, Nat.mod_eq_of_lt hsn,
    Nat.add_zero]
  simp [mech]

/-- A mechanical word of clocks `(n, s)` has exactly `s` ones. -/
theorem oddCount_mech (n s h : ℕ) (hsn : s < n) : oddCount (mech n s h) n = s := by
  have aux : ∀ j, oddCount (mech n s h) j + h / n = (j * s + h) / n := by
    intro j
    induction j with
    | zero => rw [oddCount_zero, Nat.zero_mul, Nat.zero_add, Nat.zero_add]
    | succ j ih =>
      rw [oddCount_succ, mech_floor n s h j hsn, ← ih, Nat.add_right_comm]
  have h1 := aux n
  rw [Nat.mul_add_div (by omega : n > 0)] at h1
  exact Nat.add_right_cancel h1

/-- The denominator of a mechanical word is `2^n - 3^s`. -/
theorem D_mech (n s h : ℕ) (hsn : s < n) : D (mech n s h) n = 2 ^ n - 3 ^ s := by
  unfold D
  rw [oddCount_mech n s h hsn]

/-- Shifting a mechanical word by `k` letters adds `k s` to the intercept
(manuscript line 3684: "The `n` mechanical intercept words are rotations"). -/
theorem mech_shift (n s h k : ℕ) : shift (mech n s h) k = mech n s (h + k * s) := by
  funext j
  have e : (j + k) * s + h = j * s + (h + k * s) := by ring
  rw [shift_apply, mech_apply, mech_apply, e]

/-- A mechanical word is `n`-periodic in the position. -/
theorem mech_periodic (n s h j : ℕ) : mech n s h (j + n) = mech n s h j := by
  have e : (j + n) * s + h = j * s + h + n * s := by ring
  rw [mech_apply, mech_apply, e, Nat.add_mul_mod_self_left]

/-- The mechanical word depends only on the intercept modulo `n`. -/
theorem mech_congr (n s h h' : ℕ) (e : h % n = h' % n) : mech n s h = mech n s h' := by
  funext j
  rw [mech_apply, mech_apply, Nat.add_mod (j * s) h n, Nat.add_mod (j * s) h' n, e]

/-- Changing the intercept by a multiple of `s` rotates the word, hence
preserves `G`. -/
theorem G_mech_shift (n s h k : ℕ) : G (mech n s (h + k * s)) n = G (mech n s h) n := by
  rw [← mech_shift]
  exact G_stretch (mech n s h) n k (fun i _ => mech_periodic n s h i)

private theorem mul_mod_injective (n s : ℕ) (hcop : Nat.Coprime s n) :
    ∀ j j' : ℕ, j < n → j' < n → (j * s) % n = (j' * s) % n → j = j' := by
  have aux : ∀ j j' : ℕ, j ≤ j' → j' < n → (j * s) % n = (j' * s) % n → j = j' := by
    intro j j' hle hj' h
    have hd : n ∣ j' * s - j * s :=
      (Nat.modEq_iff_dvd' (Nat.mul_le_mul_right s hle)).mp h
    rw [← Nat.sub_mul] at hd
    have hd' : n ∣ j' - j := (Nat.Coprime.symm hcop).dvd_of_dvd_mul_right hd
    have h0 := Nat.eq_zero_of_dvd_of_lt hd' (by omega)
    omega
  intro j j' hj hj' h
  rcases Nat.le_total j j' with hle | hle
  · exact aux j j' hle hj' h
  · exact (aux j' j hle hj h.symm).symm

private theorem succ_mul_mod (n s j : ℕ) :
    ((j + 1) * s) % n = ((j * s) % n + s) % n := by
  rw [Nat.succ_mul, Nat.mod_add_mod]

/-- **Adjacent intercepts differ by one adjacent swap** (manuscript lines
3684–3686: "increasing the intercept numerator from `i` to `i + 1 < n`
changes exactly one interior floor: one adjacent swap `01 ↔ 10`"), for the
intercepts `0` and `1` and coprime clocks `0 < s < n`. -/
theorem mech_swap (n s : ℕ) (hs0 : 0 < s) (hsn : s < n) (hcop : Nat.Coprime s n) :
    ∃ t, t + 2 ≤ n ∧
      (∀ i < n, i ≠ t → i ≠ t + 1 → mech n s 0 i = mech n s 1 i) ∧
      mech n s 0 t = false ∧ mech n s 0 (t + 1) = true ∧
      mech n s 1 t = true ∧ mech n s 1 (t + 1) = false := by
  have hn : n ≠ 0 := by omega
  obtain ⟨t, htn, ht⟩ := Nat.exists_mul_mod_eq_of_coprime (n - s - 1) hcop hn
  have hr : (t * s) % n = n - s - 1 := by
    rw [Nat.mul_comm, ht, Nat.mod_eq_of_lt (by omega)]
  have hr1 : ((t + 1) * s) % n = n - 1 := by
    rw [succ_mul_mod, hr, Nat.mod_eq_of_lt (by omega)]
    omega
  have ht1 : t + 1 < n := by
    by_contra hge
    have htn' : t + 1 = n := by omega
    rw [htn', Nat.mul_mod_right] at hr1
    omega
  have key : ∀ i, mech n s 0 i = decide (n ≤ (i * s) % n + s) := by
    intro i
    rw [mech_apply, Nat.add_zero]
  have key1 : ∀ i, mech n s 1 i = decide (n ≤ ((i * s) % n + 1) % n + s) := by
    intro i
    rw [mech_apply, Nat.mod_add_mod]
  refine ⟨t, by omega, ?_, ?_, ?_, ?_, ?_⟩
  · intro i hi hit hit1
    have hri : (i * s) % n < n := Nat.mod_lt _ (by omega)
    have h1 : (i * s) % n ≠ n - s - 1 := fun h =>
      hit (mul_mod_injective n s hcop i t hi htn (h.trans hr.symm))
    have h2 : (i * s) % n ≠ n - 1 := fun h =>
      hit1 (mul_mod_injective n s hcop i (t + 1) hi ht1 (h.trans hr1.symm))
    rw [key, key1]
    generalize (i * s) % n = r at hri h1 h2 ⊢
    rw [Nat.mod_eq_of_lt (by omega : r + 1 < n)]
    apply decide_eq_decide.mpr
    omega
  · rw [key, hr, decide_eq_false_iff_not]
    omega
  · rw [key, hr1, decide_eq_true_eq]
    omega
  · rw [key1, hr, Nat.mod_eq_of_lt (by omega : n - s - 1 + 1 < n), decide_eq_true_eq]
    omega
  · have e : n - 1 + 1 = n := by omega
    rw [key1, hr1, e, Nat.mod_self, decide_eq_false_iff_not]
    omega

/-- **Mechanical words of coprime clocks have `gcd(H, |D|) = 1`** (manuscript
lines 3684–3691, the arithmetic of the balanced-word obstruction; classical,
attributed there to Knight).  Intercept `0`. -/
theorem G_mech_zero (n s : ℕ) (hs0 : 0 < s) (hsn : s < n) (hcop : Nat.Coprime s n) :
    G (mech n s 0) n = 1 := by
  obtain ⟨t, ht, hagree, h0, h1, h0', h1'⟩ := mech_swap n s hs0 hsn hcop
  have hn : n ≠ 0 := by omega
  obtain ⟨k, _, hk⟩ := Nat.exists_mul_mod_eq_of_coprime 1 hcop hn
  have hrot : G (mech n s 1) n = G (mech n s 0) n := by
    have e : mech n s 1 = mech n s (0 + k * s) :=
      mech_congr n s 1 (0 + k * s) (by rw [Nat.zero_add, Nat.mul_comm, hk])
    rw [e]
    exact G_mech_shift n s 0 k
  exact G_eq_one_of_swap (mech n s 0) (mech n s 1) n t ht hagree h0 h1 h0' h1' hrot

/-- **Mechanical words of coprime clocks have `gcd(H, |D|) = 1`**, for every
intercept `h` (all intercept words are rotations of the one with `h = 0`). -/
theorem G_mech (n s h : ℕ) (hs0 : 0 < s) (hsn : s < n) (hcop : Nat.Coprime s n) :
    G (mech n s h) n = 1 := by
  have hn : n ≠ 0 := by omega
  obtain ⟨k, _, hk⟩ := Nat.exists_mul_mod_eq_of_coprime h hcop hn
  have e : mech n s h = mech n s (0 + k * s) :=
    mech_congr n s h (0 + k * s) (by rw [Nat.zero_add, Nat.mul_comm, hk])
  rw [e, G_mech_shift]
  exact G_mech_zero n s hs0 hsn hcop

/-- The same statement with the denominator written out:
`gcd(H(v), |2^n - 3^s|) = 1` for a mechanical word `v` of coprime clocks, so
the reduced denominator of its rational cycle is the full `|2^n - 3^s|`. -/
theorem mech_gcd (n s h : ℕ) (hs0 : 0 < s) (hsn : s < n) (hcop : Nat.Coprime s n) :
    Int.gcd (C (mech n s h) n) (2 ^ n - 3 ^ s) = 1 := by
  rw [← D_mech n s h hsn]
  exact G_mech n s h hs0 hsn hcop

/-- **Balanced-word obstruction for mechanical words** (manuscript lines
3684–3693): for coprime clocks `0 < s < n` with `n ≥ 3`, no positive integer
has the mechanical word of clocks `(n, s)` (any intercept) as the parity word
of an `n`-step return of the shortened map.  The reduction of an arbitrary
primitive nonconstant cyclic balanced word to a mechanical word of coprime
clocks (lines 3676–3683) is *not* formalized. -/
theorem mech_no_cycle (n s h : ℕ) (hn : 3 ≤ n) (hs0 : 0 < s) (hsn : s < n)
    (hcop : Nat.Coprime s n) :
    ¬ ∃ x : ℤ, 0 < x ∧ Realizes (mech n s h) x n :=
  no_cycle_of_G_eq_one (mech n s h) n hn
    (by rw [oddCount_mech n s h hsn]; exact hs0) (G_mech n s h hs0 hsn hcop)

/-! ### K6f. The joining-path test of `thm:two_branch` -/

/-- `2^{|B|} ≤ 2^{w_B}`. -/
theorem two_pow_length_le_weightPow (B : List Bool) : (2 : ℤ) ^ B.length ≤ weightPow B := by
  unfold weightPow
  have h := ones_le_length B
  have e : B.length = (B.length - ones B) + ones B := by omega
  have h23 : (2 : ℤ) ^ ones B ≤ 3 ^ ones B :=
    pow_le_pow_left₀ (by norm_num) (by norm_num) _
  have hp : (0 : ℤ) ≤ 2 ^ (B.length - ones B) := by positivity
  have h2 : (2 : ℤ) ^ B.length = 2 ^ (B.length - ones B) * 2 ^ ones B := by
    rw [← pow_add, ← e]
  rw [h2]
  exact mul_le_mul_of_nonneg_left h23 hp

/-- `3^{s_A} ≤ 2^{w_A}`. -/
theorem three_pow_ones_le_weightPow (A : List Bool) : (3 : ℤ) ^ ones A ≤ weightPow A := by
  unfold weightPow
  have hp : (1 : ℤ) ≤ 2 ^ (A.length - ones A) := one_le_pow₀ (by norm_num)
  have h3 : (0 : ℤ) ≤ 3 ^ ones A := by positivity
  nlinarith

/-- The denominator of a nonempty finite word is odd. -/
theorem denom_emod_two (l : List Bool) (h : l ≠ []) : denom l % 2 = 1 :=
  denominator_odd _ _ (List.length_pos_iff.mpr h)

private theorem modEq_two_of_emod {x b : ℤ} (h : x % 2 = b) (hb : b % 2 = b) :
    Int.ModEq 2 x b := by
  unfold Int.ModEq
  rw [h, hb]

/-- **`J` is odd** (manuscript line 4785: "The first line is odd"): for
nonempty `A = a A'`, `P = p P'` with different first letters and a nonempty
loop `B`. -/
theorem joining_path_odd (a p : Bool) (A P B : List Bool) (hap : a ≠ p) (hB : B ≠ []) :
    ((3 ^ ones (p :: P) * carry (a :: A) + carry (p :: P) * denom (a :: A)) * denom B -
        2 ^ (p :: P).length * carry B * denom (a :: A)) % 2 = 1 := by
  have hDA : Int.ModEq 2 (denom (a :: A)) 1 :=
    modEq_two_of_emod (denom_emod_two _ (List.cons_ne_nil a A)) rfl
  have hDB : Int.ModEq 2 (denom B) 1 := modEq_two_of_emod (denom_emod_two _ hB) rfl
  have h3 : Int.ModEq 2 (3 ^ ones (p :: P)) 1 :=
    modEq_two_of_emod (three_pow_emod_two _) rfl
  have h2 : Int.ModEq 2 (2 ^ (p :: P).length) 0 := by
    have e : (2 : ℤ) ^ (p :: P).length = 2 * 2 ^ P.length := by
      rw [List.length_cons, pow_succ]
      ring
    exact modEq_two_of_emod (by rw [e]; omega) rfl
  have hCA : Int.ModEq 2 (carry (a :: A)) (digit a) :=
    modEq_two_of_emod (carry_emod_two a A) (by cases a <;> simp [digit])
  have hCP : Int.ModEq 2 (carry (p :: P)) (digit p) :=
    modEq_two_of_emod (carry_emod_two p P) (by cases p <;> simp [digit])
  have hJ := (((h3.mul hCA).add (hCP.mul hDA)).mul hDB).sub
    ((h2.mul (Int.ModEq.refl (carry B))).mul hDA)
  unfold Int.ModEq at hJ
  rw [hJ]
  revert hap
  cases a <;> cases p <;> simp [digit]

/-- **Joining-path test of `thm:two_branch`** (manuscript lines 4774–4786):
"A second test uses loops `A, B` joined by a nonempty directed path `P` from
the first to the second, starting differently from `A` … `m ∣ J` … The first
line is odd.  The second has two terms of each sign, each of magnitude below
`2^{w_A+w_B+w_P}`.  Thus `w_A + w_B + w_P > L - 1`."  In multiplicative form:
`|m| < 2 · 2^{w_A} 2^{w_P} 2^{w_B}`. -/
theorem joining_path_test (m x y : ℤ) (a p : Bool) (A P B : List Bool) (hap : a ≠ p)
    (hBne : B ≠ []) (hA : Arc m (a :: A) x x) (hB : Arc m B y y)
    (hP : Arc m (p :: P) x y) :
    |m| < 2 * (weightPow (a :: A) * weightPow (p :: P) * weightPow B) := by
  have hdvd := joining_path_dvd m x y (a :: A) (p :: P) B hA hB hP
  have hodd := joining_path_odd a p A P B hap hBne
  rw [joining_path_identity (a :: A) (p :: P) B] at hdvd hodd
  have hne : -carry ((a :: A) ++ (p :: P) ++ B) + 2 ^ B.length * carry ((a :: A) ++ (p :: P)) +
      3 ^ ones (a :: A) * carry ((p :: P) ++ B) -
      3 ^ ones (a :: A) * 2 ^ B.length * carry (p :: P) ≠ 0 := by
    intro h0
    rw [h0] at hodd
    omega
  have hle := Int.le_of_dvd (abs_pos.mpr hne) ((abs_dvd_abs m _).mpr hdvd)
  have t1 : carry ((a :: A) ++ (p :: P) ++ B) <
      weightPow (a :: A) * weightPow (p :: P) * weightPow B := by
    have h := carry_lt_weightPow ((a :: A) ++ (p :: P) ++ B)
    rw [weightPow_append, weightPow_append] at h
    exact h
  have t2 : 2 ^ B.length * carry ((a :: A) ++ (p :: P)) <
      weightPow B * (weightPow (a :: A) * weightPow (p :: P)) := by
    have h := carry_lt_weightPow ((a :: A) ++ (p :: P))
    rw [weightPow_append] at h
    exact mul_lt_mul' (two_pow_length_le_weightPow B) h (carry_nonneg _) (weightPow_pos B)
  have t3 : 3 ^ ones (a :: A) * carry ((p :: P) ++ B) <
      weightPow (a :: A) * (weightPow (p :: P) * weightPow B) := by
    have h := carry_lt_weightPow ((p :: P) ++ B)
    rw [weightPow_append] at h
    exact mul_lt_mul' (three_pow_ones_le_weightPow (a :: A)) h (carry_nonneg _)
      (weightPow_pos (a :: A))
  have t4 : 3 ^ ones (a :: A) * 2 ^ B.length * carry (p :: P) <
      weightPow (a :: A) * weightPow B * weightPow (p :: P) := by
    have h1 : (3 : ℤ) ^ ones (a :: A) * 2 ^ B.length ≤ weightPow (a :: A) * weightPow B :=
      mul_le_mul (three_pow_ones_le_weightPow (a :: A)) (two_pow_length_le_weightPow B)
        (by positivity) (weightPow_pos (a :: A)).le
    exact mul_lt_mul' h1 (carry_lt_weightPow (p :: P)) (carry_nonneg _)
      (mul_pos (weightPow_pos (a :: A)) (weightPow_pos B))
  have n1 := carry_nonneg ((a :: A) ++ (p :: P) ++ B)
  have n2 : 0 ≤ 2 ^ B.length * carry ((a :: A) ++ (p :: P)) :=
    mul_nonneg (by positivity) (carry_nonneg _)
  have n3 : 0 ≤ 3 ^ ones (a :: A) * carry ((p :: P) ++ B) :=
    mul_nonneg (by positivity) (carry_nonneg _)
  have n4 : 0 ≤ 3 ^ ones (a :: A) * 2 ^ B.length * carry (p :: P) :=
    mul_nonneg (by positivity) (carry_nonneg _)
  have hlt : |(-carry ((a :: A) ++ (p :: P) ++ B) + 2 ^ B.length * carry ((a :: A) ++ (p :: P)) +
      3 ^ ones (a :: A) * carry ((p :: P) ++ B) -
      3 ^ ones (a :: A) * 2 ^ B.length * carry (p :: P))| <
      2 * (weightPow (a :: A) * weightPow (p :: P) * weightPow B) := by
    rw [abs_lt]
    constructor <;> nlinarith
  linarith

/-! ### K6g. Agreement runs: the divisibility step of the near-mechanical and
anchored denominator theorems -/

/-- The carry of the rotation `Pu` of the word `uP`, `|u| = r`, `|P| = m`:
`C(Pu) = 3^{s(u)} C(P) + 2^{|P|} C(u)` (manuscript line 3109). -/
theorem C_rot_add (w : ℕ → Bool) (m r : ℕ) :
    C (rot (m + r) r w) (m + r) =
      3 ^ oddCount w r * C (shift w r) m + 2 ^ m * C w r := by
  have hq1 : ∀ i < m, rot (m + r) r w i = shift w r i := by
    intro i hi
    rw [rot_apply, shift_apply, Nat.mod_eq_of_lt (by omega)]
  have hq2 : ∀ i < r, shift (rot (m + r) r w) m i = w i := by
    intro i hi
    rw [shift_apply, rot_apply, Nat.add_assoc, Nat.add_mod_right,
      Nat.mod_eq_of_lt (by omega)]
  rw [C_add, oddCount_congr hq2, C_congr hq1, C_congr hq2]

/-- Rotating twice. -/
theorem rot_rot (n i l : ℕ) (w : ℕ → Bool) (t : ℕ) :
    rot n l (rot n i w) t = rot n (i + l) w t := by
  have e : t + l + i = t + (i + l) := by omega
  rw [rot_apply, rot_apply, rot_apply, Nat.mod_add_mod, e]

/-- A word without odd letters has zero carry. -/
theorem C_eq_zero_of_oddCount_eq_zero (w : ℕ → Bool) (n : ℕ) (h : oddCount w n = 0) :
    C w n = 0 := by
  have h1 := C_le w n
  rw [h] at h1
  norm_num at h1
  exact le_antisymm h1 (C_nonneg w n)

/-- **Agreement run, dyadic form** (manuscript lines 3743–3747, proof of the
near-mechanical denominator bound: "For a run of `ℓ` equal bits … subtract
the carry recurrences and divide by `G`").  If two words of the same length
and odd count agree on their first `ℓ` letters, then every odd common divisor
`g` of their carries satisfies `g 2^ℓ ∣ C(w) - C(w')`. -/
theorem agreement_two_dvd (w w' : ℕ → Bool) (n l : ℕ) (hl : l ≤ n)
    (hagree : ∀ i < l, w i = w' i) (hs : oddCount w n = oddCount w' n)
    (g : ℤ) (hg2 : IsCoprime g 2) (h1 : g ∣ C w n) (h2 : g ∣ C w' n) :
    g * 2 ^ l ∣ C w n - C w' n := by
  obtain ⟨c, rfl⟩ : ∃ c, n = l + c := ⟨n - l, by omega⟩
  have hsv : oddCount (shift w l) c = oddCount (shift w' l) c := by
    rw [oddCount_add, oddCount_add, oddCount_congr hagree] at hs
    exact Nat.add_left_cancel hs
  have he : C w (l + c) - C w' (l + c) =
      (C (shift w l) c - C (shift w' l) c) * 2 ^ l := by
    rw [C_add w l c, C_add w' l c, hsv, C_congr hagree]
    ring
  have hd : g ∣ (C (shift w l) c - C (shift w' l) c) * 2 ^ l := by
    rw [← he]
    exact dvd_sub h1 h2
  have hd' : g ∣ C (shift w l) c - C (shift w' l) c :=
    (hg2.pow_right (n := l)).dvd_of_dvd_mul_right hd
  rw [he]
  exact mul_dvd_mul_right hd' _

/-- **Agreement run, ternary form** (manuscript line 3748:
`G 3^k ≤ |H_{i+d+ℓ} - H_{i+ℓ}|`).  If `u`, `u'` agree on their first `ℓ`
letters, with `k` ones among them, then every common divisor `g` prime to 3
of the carries of their rotations by `ℓ` satisfies
`g 3^k ∣ C(rot_ℓ u) - C(rot_ℓ u')`. -/
theorem agreement_three_dvd (u u' : ℕ → Bool) (n l : ℕ) (hl : l ≤ n)
    (hagree : ∀ i < l, u i = u' i) (g : ℤ) (hg3 : IsCoprime g 3)
    (h1 : g ∣ C (rot n l u) n) (h2 : g ∣ C (rot n l u') n) :
    g * 3 ^ oddCount u l ∣ C (rot n l u) n - C (rot n l u') n := by
  obtain ⟨c, rfl⟩ : ∃ c, n = c + l := ⟨n - l, by omega⟩
  have he : C (rot (c + l) l u) (c + l) - C (rot (c + l) l u') (c + l) =
      (C (shift u l) c - C (shift u' l) c) * 3 ^ oddCount u l := by
    rw [C_rot_add u c l, C_rot_add u' c l, ← oddCount_congr hagree, ← C_congr hagree]
    ring
  have hd : g ∣ (C (shift u l) c - C (shift u' l) c) * 3 ^ oddCount u l := by
    rw [← he]
    exact dvd_sub h1 h2
  have hd' : g ∣ C (shift u l) c - C (shift u' l) c :=
    (hg3.pow_right (n := oddCount u l)).dvd_of_dvd_mul_right hd
  rw [he]
  exact mul_dvd_mul_right hd' _

/-- **Agreement run for rotated carries, dyadic form** (manuscript lines
3743–3747 and 3858–3859): with `H_i = C(rot_i w)` the rotated carries of a
word of length `n` and `G = gcd(H_0, |D|)`, if the rotations by `i` and `j`
agree on their first `ℓ` letters then `G 2^ℓ ∣ H_i - H_j`. -/
theorem rot_agreement_two (n i j l : ℕ) (w : ℕ → Bool) (hl : l ≤ n)
    (hagree : ∀ t < l, rot n i w t = rot n j w t) :
    (G w n : ℤ) * 2 ^ l ∣ C (rot n i w) n - C (rot n j w) n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [C_zero, C_zero, sub_zero]
    exact dvd_zero _
  · apply agreement_two_dvd (rot n i w) (rot n j w) n l hl hagree
      (by rw [oddCount_rot, oddCount_rot]) _ (G_isCoprime_two w n hn)
    · rw [← G_rot n i w]
      exact G_dvd_C _ _
    · rw [← G_rot n j w]
      exact G_dvd_C _ _

/-- **Distinct rotated carries** (manuscript lines 3718–3719: "equality of
two carries propagates forward and would contradict primitivity"): two
rotations of a word with the same carry are equal as words. -/
theorem rot_eq_of_carry_eq (n i j : ℕ) (w : ℕ → Bool)
    (h : C (rot n i w) n = C (rot n j w) n) : ∀ t < n, rot n i w t = rot n j w t :=
  word_eq_of_carry_eq n _ _ (by rw [oddCount_rot, oddCount_rot]) h

/-- **`G 2^ℓ ≤ |H_i - H_j|`** (manuscript line 3747, and line 3859 for
anchors): the inequality form of `rot_agreement_two`, for two rotations that
are different words. -/
theorem rot_agreement_two_le (n i j l : ℕ) (w : ℕ → Bool) (hl : l ≤ n)
    (hagree : ∀ t < l, rot n i w t = rot n j w t)
    (hne : ∃ t < n, rot n i w t ≠ rot n j w t) :
    (G w n : ℤ) * 2 ^ l ≤ |C (rot n i w) n - C (rot n j w) n| := by
  have hd := rot_agreement_two n i j l w hl hagree
  have hC := C_ne_of_word_ne n (rot n i w) (rot n j w)
    (by rw [oddCount_rot, oddCount_rot]) hne
  exact Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hC)) ((dvd_abs _ _).mpr hd)

/-- **Agreement run for rotated carries, ternary form** (manuscript line
3748): if the rotations by `i` and `j` agree on their first `ℓ` letters, with
`k` ones among them, then `G 3^k ∣ H_{i+ℓ} - H_{j+ℓ}`. -/
theorem rot_agreement_three (n i j l : ℕ) (w : ℕ → Bool) (hl : l ≤ n)
    (hagree : ∀ t < l, rot n i w t = rot n j w t) :
    (G w n : ℤ) * 3 ^ oddCount (rot n i w) l ∣
      C (rot n (i + l) w) n - C (rot n (j + l) w) n := by
  have e1 : C (rot n (i + l) w) n = C (rot n l (rot n i w)) n :=
    C_congr (fun t _ => (rot_rot n i l w t).symm)
  have e2 : C (rot n (j + l) w) n = C (rot n l (rot n j w)) n :=
    C_congr (fun t _ => (rot_rot n j l w t).symm)
  rcases Nat.eq_zero_or_pos (oddCount w n) with h0 | hpos
  · rw [C_eq_zero_of_oddCount_eq_zero _ n (by rw [oddCount_rot]; exact h0),
      C_eq_zero_of_oddCount_eq_zero _ n (by rw [oddCount_rot]; exact h0), sub_zero]
    exact dvd_zero _
  · have c3 : IsCoprime (G w n : ℤ) 3 :=
      (D_isCoprime_three w n hpos).of_isCoprime_of_dvd_left (G_dvd_D w n)
    rw [e1, e2]
    apply agreement_three_dvd (rot n i w) (rot n j w) n l hl hagree _ c3
    · rw [← G_rot n i w, ← G_rot n l (rot n i w)]
      exact G_dvd_C _ _
    · rw [← G_rot n j w, ← G_rot n l (rot n j w)]
      exact G_dvd_C _ _

end CarryCalculus
end ColoredCarry
