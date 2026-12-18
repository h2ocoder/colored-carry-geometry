import ColoredCarry.EdgeCount
import Mathlib.Data.Int.ModEq

/-!
# A verified fast counter for the census cells of manuscript `tab:counts`

Manuscript `tab:counts` (`paper/colored_carry_geometry.tex`, lines 158-175)
lists, for each cell `(k, s)`, the denominator `D = 2^k - 3^s`, the number
`binom k s * 3^s` of marked colored words tested, and the numbers of integral
returning points with one, two and three nonzero colors, summed over all
binary words of length `k` with `s` ones.  `Examples.lean` checks the cells
with `k ≤ 5` word by word with the `Finset` definitions; those definitions
are far too slow for the cells `(8, 5)` and `(11, 7)`.  This file provides a
verified fast counter and kernel-checks all six cells.

## Contents

* `cellMasks k s`: the binary words of length `k` with `s` ones
  (`mem_cellMasks_iff`, `cellMasks_card : (cellMasks k s).card = k.choose s`).
* `cellCount k s n`: the cell total, the sum over `b ∈ cellMasks k s` of
  `(returnPointsWithSupport b n).card` (`EdgeCount.lean`), i.e. the number of
  integral points returning after `k` steps along a binary itinerary of the
  cell and using exactly `n` nonzero colors.
* `cellCount_eq_card_cellWords`: the cell total is the number of colored
  words `w` of length `k` with `s` nonzero letters, `n` distinct nonzero
  colors and `colorDenom w ∣ (colorCarry w).1 ∧ colorDenom w ∣ (colorCarry w).2`.
* `fastCount`: a counter defined by explicit primitive recursion on the
  number of remaining letters, using only `Nat` arithmetic on accumulators.
  `fastCount_eq_card` proves, for an arbitrary leaf test, that it counts the
  words of the cell whose carry passes the test; `cellCount_eq_fastCount`
  specializes this to the cell total, for all `k, s, n`.
* `card_colorWords_oddCount`: the column "Words tested", `binom k s * 3^s`.
* `cellCount_1_1`, `cellCount_2_1`, `cellCount_3_2`, `cellCount_5_3`,
  `cellCount_8_5`, `cellCount_11_7`: the six rows of the table.
* `cellPolarityCount_8_5`: the caption's split of the `(8, 5)` cell into 48
  positive-polarity and 48 negative-polarity marked points
  (`cellPolarityCount_eq_fastCount` is the general reduction).
* `sum_integralReturnPoints_card`, `cellTotal_8_5`, `cellTotal_11_7`: for
  `0 < s` the three color classes exhaust the integral returning points of a
  cell, so the cells `(8, 5)` and `(11, 7)` contain exactly `96` and `33`
  integral returning points.

## Method and limits

* Every numerical statement is a closed evaluation of `fastCount` checked by
  the Lean kernel (`decide +kernel`); no compiled code is trusted.
  The cell `(11, 7)` (`721,710` words) is split by `fastCount_node` into 81
  separately stated sub-counts of at most `20,412` leaves each, so that no
  single kernel evaluation is large.
* As in the manuscript's table, the counts are of marked starting points of
  `k`-step returns ("including periodic words whose period may divide `k`");
  no least-period or primitivity statement is made.
* The integral points counted really follow the dynamics: this is built into
  `returnPointsWithSupport` (`mem_returnPointsWithSupport_iff`), and the
  passage to the divisibility test is `colored_integral_return_iff`.
-/

namespace ColoredCarry

open Finset

/-! ## The binary words of a cell -/

/-- The binary words of length `k` with exactly `s` ones. -/
def cellMasks : ℕ → ℕ → Finset (List Bool)
  | 0, 0 => {[]}
  | 0, _ + 1 => ∅
  | k + 1, 0 => (cellMasks k 0).image (List.cons false)
  | k + 1, s + 1 =>
      (cellMasks k (s + 1)).image (List.cons false) ∪ (cellMasks k s).image (List.cons true)

/-- `cellMasks k s` consists exactly of the binary words of length `k` with
`s` ones (`colorMaskCount` counts the entries `true`). -/
theorem mem_cellMasks_iff (k s : ℕ) (b : List Bool) :
    b ∈ cellMasks k s ↔ b.length = k ∧ colorMaskCount b = s := by
  induction k generalizing s b with
  | zero =>
    cases s with
    | zero => cases b <;> simp [cellMasks, colorMaskCount]
    | succ s => cases b <;> simp [cellMasks, colorMaskCount]
  | succ k ih =>
    cases b with
    | nil => cases s <;> simp [cellMasks]
    | cons a b =>
      cases s with
      | zero => cases a <;> simp [cellMasks, colorMaskCount, ih]
      | succ s => cases a <;> simp [cellMasks, colorMaskCount, ih]

/-- There are `binom k s` binary words of length `k` with `s` ones. -/
theorem cellMasks_card (k s : ℕ) : (cellMasks k s).card = Nat.choose k s := by
  induction k generalizing s with
  | zero => cases s <;> simp [cellMasks]
  | succ k ih =>
    cases s with
    | zero =>
      rw [cellMasks, card_image_of_injective _ List.cons_injective, ih]
      simp
    | succ s =>
      have hdisj : Disjoint ((cellMasks k (s + 1)).image (List.cons false))
          ((cellMasks k s).image (List.cons true)) := by
        rw [disjoint_left]
        intro b hb hb'
        obtain ⟨x, _, rfl⟩ := mem_image.mp hb
        obtain ⟨y, _, h⟩ := mem_image.mp hb'
        cases h
      rw [cellMasks, card_union_of_disjoint hdisj,
        card_image_of_injective _ List.cons_injective,
        card_image_of_injective _ List.cons_injective, ih, ih, Nat.choose_succ_succ, add_comm]

/-! ## The cell total -/

/-- The cell total of manuscript `tab:counts`: the number of integral
returning points with exactly `n` nonzero colors, summed over all binary
words of length `k` with `s` ones.  As in the manuscript, this counts marked
starting points of `k`-step returns; no least-period condition is imposed. -/
noncomputable def cellCount (k s n : ℕ) : ℕ :=
  ∑ b ∈ cellMasks k s, (returnPointsWithSupport b n).card

/-- The colored words of length `k` with `s` nonzero letters and exactly `n`
distinct nonzero colors that satisfy the integrality congruences. -/
def cellWords (k s n : ℕ) : Finset (List CarryColor) :=
  (colorWordsOfLength k).filter (fun w =>
    colorOddCount w = s ∧ colorSupportCount w = n ∧
      colorDenom w ∣ (colorCarry w).1 ∧ colorDenom w ∣ (colorCarry w).2)

/-- Fiberwise decomposition of the words of a cell by their binary mask: for
any property `Q` of words, the returning words with property `Q`, summed
over the binary words of the cell, are the words of `cellWords` with `Q`. -/
theorem sum_card_filter_returnWords (Q : List CarryColor → Prop) [DecidablePred Q]
    (k s n : ℕ) :
    ∑ b ∈ cellMasks k s, ((returnWordsWithSupport b n).filter Q).card =
      ((cellWords k s n).filter Q).card := by
  have hmaps : ∀ w ∈ (cellWords k s n).filter Q, colorBinaryMask w ∈ cellMasks k s := by
    intro w hw
    rw [mem_filter, cellWords, mem_filter, mem_colorWordsOfLength_iff] at hw
    rw [mem_cellMasks_iff]
    exact ⟨by simp [colorBinaryMask, hw.1.1], by rw [colorMaskCount_binary]; exact hw.1.2.1⟩
  rw [card_eq_sum_card_fiberwise hmaps]
  refine sum_congr rfl fun b hb => ?_
  congr 1
  ext w
  obtain ⟨hbl, hbs⟩ := (mem_cellMasks_iff k s b).mp hb
  rw [mem_filter, mem_returnWordsWithSupport_iff, colored_integral_return_iff, mem_filter,
    mem_filter, cellWords, mem_filter, mem_colorWordsOfLength_iff]
  constructor
  · rintro ⟨⟨hm, hn, hd⟩, hq⟩
    refine ⟨⟨⟨?_, ?_, hn, hd⟩, hq⟩, hm⟩
    · have := congrArg List.length hm
      simpa [colorBinaryMask, hbl] using this
    · rw [← colorMaskCount_binary, hm, hbs]
  · rintro ⟨⟨⟨_, _, hn, hd⟩, hq⟩, hm⟩
    exact ⟨⟨hm, hn, hd⟩, hq⟩

/-- The cell total equals the number of marked colored words of the cell
with `n` colors passing the divisibility test (manuscript `eq:congruence`
in the form of `colored_integral_return_iff`). -/
theorem cellCount_eq_card_cellWords (k s n : ℕ) :
    cellCount k s n = (cellWords k s n).card := by
  have h := sum_card_filter_returnWords (fun _ => True) k s n
  simp only [filter_true] at h
  rw [cellCount, ← h]
  exact sum_congr rfl fun b _ => returnPointsWithSupport_card b n

/-- For `0 < s` the three color classes exhaust the integral returning points
of a cell: the total number of integral returning points over all binary
words of the cell is the sum of the three columns of manuscript `tab:counts`
(`integralReturnPoints_card_classes`). -/
theorem sum_integralReturnPoints_card (k s : ℕ) (hs : 0 < s) :
    ∑ b ∈ cellMasks k s, (integralReturnPoints b).card =
      cellCount k s 1 + cellCount k s 2 + cellCount k s 3 := by
  simp only [cellCount, ← sum_add_distrib]
  refine sum_congr rfl fun b hb => ?_
  exact integralReturnPoints_card_classes b
    (by rw [((mem_cellMasks_iff k s b).mp hb).2]; exact hs)

/-! ## The fast counter

The word is read from its head.  The state consists of the number `m` of
remaining letters, the number `r` of remaining nonzero letters, the power
`p = 2 ^ (letters consumed)`, three natural accumulators `A`, `B`, `G` (the
masses of the letters colored `1`, `ω`, `ω²` consumed so far, so that the
carry accumulated so far is `(A - G, B - G)`), and three Booleans recording
which nonzero colors have been seen.  A nonzero letter followed by `r`
further nonzero letters contributes `p * 3 ^ r` to its accumulator.  At a
leaf (no nonzero letter left) the carry test `φ A B G` is evaluated and the
number of colors seen is compared with `n`.  Branches that already have more
than `n` colors, or fewer remaining letters than remaining nonzero letters,
are pruned. -/

/-- The number of flags among `s₁ s₂ s₃` that are `true`. -/
def seenNum (s₁ s₂ s₃ : Bool) : ℕ :=
  Nat.add (cond s₁ 1 0) (Nat.add (cond s₂ 1 0) (cond s₃ 1 0))

/-- The leaf value of the fast counter: `1` if the carry test `φ` holds and
exactly `n` colors were seen, else `0`. -/
def fastLeaf (φ : ℕ → ℕ → ℕ → Bool) (n A B G : ℕ) (s₁ s₂ s₃ : Bool) : ℕ :=
  cond (φ A B G) (cond (Nat.beq (seenNum s₁ s₂ s₃) n) 1 0) 0

/-- The fast counter `fastCount φ n m r p A B G s₁ s₂ s₃`.  It is written
with explicit `Nat.rec` and the primitive `Nat` operations so that the kernel
evaluates it cheaply; it is `noncomputable` only because no compiled code is
generated for `Nat.rec` (it is never run, only evaluated by the kernel).
The defining equations are `fastCount_zero_right`, `fastCount_zero_succ` and
`fastCount_succ_succ`. -/
noncomputable def fastCount (φ : ℕ → ℕ → ℕ → Bool) (n m : ℕ) :
    ℕ → ℕ → ℕ → ℕ → ℕ → Bool → Bool → Bool → ℕ :=
  Nat.rec (motive := fun _ => ℕ → ℕ → ℕ → ℕ → ℕ → Bool → Bool → Bool → ℕ)
    (fun r _ A B G s₁ s₂ s₃ =>
      Nat.rec (motive := fun _ => ℕ) (fastLeaf φ n A B G s₁ s₂ s₃) (fun _ _ => 0) r)
    (fun m ih r p A B G s₁ s₂ s₃ =>
      Nat.rec (motive := fun _ => ℕ) (fastLeaf φ n A B G s₁ s₂ s₃)
        (fun r _ =>
          cond (Nat.ble (seenNum s₁ s₂ s₃) n)
            (Nat.add
              (cond (Nat.ble (Nat.succ r) m)
                (ih (Nat.succ r) (Nat.mul 2 p) A B G s₁ s₂ s₃) 0)
              (Nat.add
                (ih r (Nat.mul 2 p) (Nat.add A (Nat.mul p (Nat.pow 3 r))) B G true s₂ s₃)
                (Nat.add
                  (ih r (Nat.mul 2 p) A (Nat.add B (Nat.mul p (Nat.pow 3 r))) G s₁ true s₃)
                  (ih r (Nat.mul 2 p) A B (Nat.add G (Nat.mul p (Nat.pow 3 r))) s₁ s₂ true))))
            0)
        r)
    m

/-- `seenNum` in ordinary notation. -/
theorem seenNum_eq (s₁ s₂ s₃ : Bool) :
    seenNum s₁ s₂ s₃ =
      (bif s₁ then 1 else 0) + ((bif s₂ then 1 else 0) + (bif s₃ then 1 else 0)) :=
  rfl

/-- No nonzero letter left: the remaining letters are all zero and do not
change the carry, so the leaf test is applied at once. -/
theorem fastCount_zero_right (φ : ℕ → ℕ → ℕ → Bool) (n m p A B G : ℕ) (s₁ s₂ s₃ : Bool) :
    fastCount φ n m 0 p A B G s₁ s₂ s₃ = fastLeaf φ n A B G s₁ s₂ s₃ := by
  cases m <;> rfl

/-- No letter left but a nonzero letter is still required. -/
theorem fastCount_zero_succ (φ : ℕ → ℕ → ℕ → Bool) (n r p A B G : ℕ) (s₁ s₂ s₃ : Bool) :
    fastCount φ n 0 (r + 1) p A B G s₁ s₂ s₃ = 0 :=
  rfl

/-- The recursive step: the next letter is zero, `1`, `ω` or `ω²`. -/
theorem fastCount_succ_succ (φ : ℕ → ℕ → ℕ → Bool) (n m r p A B G : ℕ) (s₁ s₂ s₃ : Bool) :
    fastCount φ n (m + 1) (r + 1) p A B G s₁ s₂ s₃ =
      bif Nat.ble (seenNum s₁ s₂ s₃) n then
        (bif Nat.ble (r + 1) m then fastCount φ n m (r + 1) (2 * p) A B G s₁ s₂ s₃ else 0) +
          (fastCount φ n m r (2 * p) (A + p * 3 ^ r) B G true s₂ s₃ +
            (fastCount φ n m r (2 * p) A (B + p * 3 ^ r) G s₁ true s₃ +
              fastCount φ n m r (2 * p) A B (G + p * 3 ^ r) s₁ s₂ true))
      else 0 :=
  rfl

/-- One level of the recursion with the four sub-counts supplied as
hypotheses.  This is the rule used to split a large cell into separately
kernel-checked sub-counts. -/
theorem fastCount_node (φ : ℕ → ℕ → ℕ → Bool) (n m r p A B G : ℕ) (s₁ s₂ s₃ : Bool)
    (c₀ c₁ c₂ c₃ : ℕ) (hn : seenNum s₁ s₂ s₃ ≤ n) (hr : r + 1 ≤ m)
    (h₀ : fastCount φ n m (r + 1) (2 * p) A B G s₁ s₂ s₃ = c₀)
    (h₁ : fastCount φ n m r (2 * p) (A + p * 3 ^ r) B G true s₂ s₃ = c₁)
    (h₂ : fastCount φ n m r (2 * p) A (B + p * 3 ^ r) G s₁ true s₃ = c₂)
    (h₃ : fastCount φ n m r (2 * p) A B (G + p * 3 ^ r) s₁ s₂ true = c₃) :
    fastCount φ n (m + 1) (r + 1) p A B G s₁ s₂ s₃ = c₀ + c₁ + c₂ + c₃ := by
  rw [fastCount_succ_succ, h₀, h₁, h₂, h₃, Nat.ble_eq_true_of_le hn, Nat.ble_eq_true_of_le hr]
  simp only [Bool.cond_true]
  omega

/-! ### Specification of the counter -/

/-- Indicator of a proposition (classical decidability; proof device only). -/
private noncomputable def ind (P : Prop) : ℕ := by
  classical exact if P then 1 else 0

private theorem ind_eq_ite (P : Prop) [Decidable P] : ind P = if P then 1 else 0 := by
  unfold ind
  by_cases h : P <;> simp [h]

private theorem ind_pos {P : Prop} (h : P) : ind P = 1 := by
  classical simp [ind_eq_ite, h]

private theorem ind_neg {P : Prop} (h : ¬P) : ind P = 0 := by
  classical simp [ind_eq_ite, h]

private theorem ind_congr {P Q : Prop} (h : P ↔ Q) : ind P = ind Q := by
  rw [propext h]

private theorem card_filter_eq_sum_ind {α : Type*} (s : Finset α) (P : α → Prop)
    [DecidablePred P] : (s.filter P).card = ∑ a ∈ s, ind (P a) := by
  rw [card_filter]
  exact sum_congr rfl fun a _ => (ind_eq_ite (P a)).symm

/-- Summation over all words of length `m + 1`, by the head letter. -/
private theorem sum_colorWordsOfLength_succ (m : ℕ) (f : List CarryColor → ℕ) :
    ∑ w ∈ colorWordsOfLength (m + 1), f w =
      ∑ v ∈ colorWordsOfLength m, f (CarryColor.zero :: v) +
        ∑ v ∈ colorWordsOfLength m, f (CarryColor.one :: v) +
        ∑ v ∈ colorWordsOfLength m, f (CarryColor.omega :: v) +
        ∑ v ∈ colorWordsOfLength m, f (CarryColor.omegaSq :: v) := by
  have hdisj : Set.PairwiseDisjoint
      (↑({CarryColor.zero, CarryColor.one, CarryColor.omega, CarryColor.omegaSq} :
        Finset CarryColor))
      (fun c => (colorWordsOfLength m).image (List.cons c)) := by
    intro c _ c' _ hne
    rw [Function.onFun, disjoint_left]
    intro w hw hw'
    obtain ⟨v, _, rfl⟩ := mem_image.mp hw
    obtain ⟨v', _, h⟩ := mem_image.mp hw'
    exact hne (List.cons.inj h).1.symm
  have himg : ∀ c : CarryColor, ∑ w ∈ (colorWordsOfLength m).image (List.cons c), f w =
      ∑ v ∈ colorWordsOfLength m, f (c :: v) := fun c =>
    sum_image fun _ _ _ _ h => (List.cons.inj h).2
  rw [colorWordsOfLength, sum_biUnion hdisj, sum_insert (by decide), sum_insert (by decide),
    sum_insert (by decide), sum_singleton, himg, himg, himg, himg]
  omega

private theorem colorOddCount_le_length (v : List CarryColor) :
    colorOddCount v ≤ v.length := by
  induction v with
  | nil => simp [colorOddCount]
  | cons c v ih =>
    rw [colorOddCount, List.length_cons]
    split_ifs <;> omega

/-- The number of nonzero colors seen, given the flags and a further word. -/
private noncomputable def seenCount (s₁ s₂ s₃ : Bool) (v : List CarryColor) : ℕ :=
  ind (s₁ = true ∨ CarryColor.one ∈ v) + ind (s₂ = true ∨ CarryColor.omega ∈ v) +
    ind (s₃ = true ∨ CarryColor.omegaSq ∈ v)

private theorem seenCount_nil (s₁ s₂ s₃ : Bool) :
    seenCount s₁ s₂ s₃ [] = seenNum s₁ s₂ s₃ := by
  cases s₁ <;> cases s₂ <;> cases s₃ <;> simp [seenCount, ind_eq_ite, seenNum_eq]

private theorem seenCount_false (v : List CarryColor) :
    seenCount false false false v = colorSupportCount v := by
  rw [colorSupportCount_eq, seenCount]
  simp [ind_eq_ite]

private theorem seenCount_cons_zero (s₁ s₂ s₃ : Bool) (v : List CarryColor) :
    seenCount s₁ s₂ s₃ (CarryColor.zero :: v) = seenCount s₁ s₂ s₃ v := by
  simp [seenCount]

private theorem seenCount_cons_one (s₁ s₂ s₃ : Bool) (v : List CarryColor) :
    seenCount s₁ s₂ s₃ (CarryColor.one :: v) = seenCount true s₂ s₃ v := by
  simp [seenCount]

private theorem seenCount_cons_omega (s₁ s₂ s₃ : Bool) (v : List CarryColor) :
    seenCount s₁ s₂ s₃ (CarryColor.omega :: v) = seenCount s₁ true s₃ v := by
  simp [seenCount]

private theorem seenCount_cons_omegaSq (s₁ s₂ s₃ : Bool) (v : List CarryColor) :
    seenCount s₁ s₂ s₃ (CarryColor.omegaSq :: v) = seenCount s₁ s₂ true v := by
  simp [seenCount]

private theorem seenNum_le_seenCount (s₁ s₂ s₃ : Bool) (v : List CarryColor) :
    seenNum s₁ s₂ s₃ ≤ seenCount s₁ s₂ s₃ v := by
  cases s₁ <;> cases s₂ <;> cases s₃ <;> simp [seenCount, ind_pos, seenNum_eq] <;> omega

/-- The specification of the counter in state `(m, r, p, (a₁, a₂), s₁ s₂ s₃)`:
the number of words `v` of length `m` with `r` nonzero letters such that the
flags together with `v` show exactly `n` colors and the completed carry
`(a₁, a₂) + p * colorCarry v` satisfies `Ψ`. -/
private noncomputable def specCount (Ψ : ℤ × ℤ → Prop) (n m r : ℕ) (p a₁ a₂ : ℤ)
    (s₁ s₂ s₃ : Bool) : ℕ :=
  ∑ v ∈ colorWordsOfLength m,
    ind (colorOddCount v = r ∧ seenCount s₁ s₂ s₃ v = n ∧
      Ψ (a₁ + p * (colorCarry v).1, a₂ + p * (colorCarry v).2))

private theorem specCount_congr (Ψ : ℤ × ℤ → Prop) (n m r : ℕ) {p p' a₁ a₁' a₂ a₂' : ℤ}
    (s₁ s₂ s₃ : Bool) (hp : p = p') (h₁ : a₁ = a₁') (h₂ : a₂ = a₂') :
    specCount Ψ n m r p a₁ a₂ s₁ s₂ s₃ = specCount Ψ n m r p' a₁' a₂' s₁ s₂ s₃ := by
  subst hp h₁ h₂
  rfl

private theorem carry_cons (c : CarryColor) (v : List CarryColor) (p a₁ a₂ : ℤ) :
    ((a₁ + p * (colorCarry (c :: v)).1, a₂ + p * (colorCarry (c :: v)).2) : ℤ × ℤ) =
      (a₁ + p * 3 ^ colorOddCount v * (colorCorrection c).1 + 2 * p * (colorCarry v).1,
        a₂ + p * 3 ^ colorOddCount v * (colorCorrection c).2 + 2 * p * (colorCarry v).2) := by
  simp only [colorCarry, colorScale_eq]
  refine Prod.ext ?_ ?_ <;> simp only <;> ring

private theorem specCount_zero (Ψ : ℤ × ℤ → Prop) (n r : ℕ) (p a₁ a₂ : ℤ) (s₁ s₂ s₃ : Bool) :
    specCount Ψ n 0 r p a₁ a₂ s₁ s₂ s₃ = ind (r = 0 ∧ seenNum s₁ s₂ s₃ = n ∧ Ψ (a₁, a₂)) := by
  rw [specCount, colorWordsOfLength, sum_singleton]
  apply ind_congr
  simp only [colorOddCount, seenCount_nil, colorCarry, mul_zero, add_zero]
  constructor
  · rintro ⟨h, h'⟩
    exact ⟨h.symm, h'⟩
  · rintro ⟨h, h'⟩
    exact ⟨h.symm, h'⟩

/-- The contribution of the words with head letter zero. -/
private theorem spec_head_zero (Ψ : ℤ × ℤ → Prop) (n m r : ℕ) (p a₁ a₂ : ℤ) (s₁ s₂ s₃ : Bool) :
    ∑ v ∈ colorWordsOfLength m,
      ind (colorOddCount (CarryColor.zero :: v) = r ∧
        seenCount s₁ s₂ s₃ (CarryColor.zero :: v) = n ∧
        Ψ (a₁ + p * (colorCarry (CarryColor.zero :: v)).1,
          a₂ + p * (colorCarry (CarryColor.zero :: v)).2)) =
      specCount Ψ n m r (2 * p) a₁ a₂ s₁ s₂ s₃ := by
  rw [specCount]
  refine sum_congr rfl fun v _ => ind_congr ?_
  rw [carry_cons, seenCount_cons_zero]
  simp [colorOddCount, colorCorrection]

/-- The contribution of the words with a given nonzero head letter. -/
private theorem spec_head_nonzero (Ψ : ℤ × ℤ → Prop) (n m r : ℕ) (p a₁ a₂ : ℤ)
    (s₁ s₂ s₃ t₁ t₂ t₃ : Bool) (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (hseen : ∀ v, seenCount s₁ s₂ s₃ (c :: v) = seenCount t₁ t₂ t₃ v) :
    ∑ v ∈ colorWordsOfLength m,
      ind (colorOddCount (c :: v) = r + 1 ∧ seenCount s₁ s₂ s₃ (c :: v) = n ∧
        Ψ (a₁ + p * (colorCarry (c :: v)).1, a₂ + p * (colorCarry (c :: v)).2)) =
      specCount Ψ n m r (2 * p) (a₁ + p * 3 ^ r * (colorCorrection c).1)
        (a₂ + p * 3 ^ r * (colorCorrection c).2) t₁ t₂ t₃ := by
  rw [specCount]
  refine sum_congr rfl fun v _ => ind_congr ?_
  have hodd : colorOddCount (c :: v) = colorOddCount v + 1 := by simp [colorOddCount, hc]
  rw [carry_cons, hseen, hodd]
  constructor
  · rintro ⟨h₁, h₂, h₃⟩
    have hr : colorOddCount v = r := by omega
    rw [hr] at h₃
    exact ⟨hr, h₂, h₃⟩
  · rintro ⟨h₁, h₂, h₃⟩
    rw [h₁]
    exact ⟨rfl, h₂, h₃⟩

/-- A nonzero head letter is impossible when no nonzero letter is allowed. -/
private theorem spec_head_none (Ψ : ℤ × ℤ → Prop) (n m : ℕ) (p a₁ a₂ : ℤ)
    (s₁ s₂ s₃ : Bool) (c : CarryColor) (hc : c ≠ CarryColor.zero) :
    ∑ v ∈ colorWordsOfLength m,
      ind (colorOddCount (c :: v) = 0 ∧ seenCount s₁ s₂ s₃ (c :: v) = n ∧
        Ψ (a₁ + p * (colorCarry (c :: v)).1, a₂ + p * (colorCarry (c :: v)).2)) = 0 := by
  refine sum_eq_zero fun v _ => ind_neg ?_
  rintro ⟨h, _⟩
  simp [colorOddCount, hc] at h

private theorem specCount_succ_zero (Ψ : ℤ × ℤ → Prop) (n m : ℕ) (p a₁ a₂ : ℤ)
    (s₁ s₂ s₃ : Bool) :
    specCount Ψ n (m + 1) 0 p a₁ a₂ s₁ s₂ s₃ = specCount Ψ n m 0 (2 * p) a₁ a₂ s₁ s₂ s₃ := by
  rw [specCount, sum_colorWordsOfLength_succ, spec_head_zero,
    spec_head_none Ψ n m p a₁ a₂ s₁ s₂ s₃ _ (by decide),
    spec_head_none Ψ n m p a₁ a₂ s₁ s₂ s₃ _ (by decide),
    spec_head_none Ψ n m p a₁ a₂ s₁ s₂ s₃ _ (by decide)]
  rfl

private theorem specCount_succ_succ (Ψ : ℤ × ℤ → Prop) (n m r : ℕ) (p a₁ a₂ : ℤ)
    (s₁ s₂ s₃ : Bool) :
    specCount Ψ n (m + 1) (r + 1) p a₁ a₂ s₁ s₂ s₃ =
      specCount Ψ n m (r + 1) (2 * p) a₁ a₂ s₁ s₂ s₃ +
        specCount Ψ n m r (2 * p) (a₁ + p * 3 ^ r) a₂ true s₂ s₃ +
        specCount Ψ n m r (2 * p) a₁ (a₂ + p * 3 ^ r) s₁ true s₃ +
        specCount Ψ n m r (2 * p) (a₁ - p * 3 ^ r) (a₂ - p * 3 ^ r) s₁ s₂ true := by
  rw [specCount, sum_colorWordsOfLength_succ, spec_head_zero,
    spec_head_nonzero Ψ n m r p a₁ a₂ s₁ s₂ s₃ true s₂ s₃ _ (by decide)
      (seenCount_cons_one s₁ s₂ s₃),
    spec_head_nonzero Ψ n m r p a₁ a₂ s₁ s₂ s₃ s₁ true s₃ _ (by decide)
      (seenCount_cons_omega s₁ s₂ s₃),
    spec_head_nonzero Ψ n m r p a₁ a₂ s₁ s₂ s₃ s₁ s₂ true _ (by decide)
      (seenCount_cons_omegaSq s₁ s₂ s₃)]
  congr 1
  · congr 1
    · congr 1
      exact specCount_congr Ψ n m r true s₂ s₃ rfl (by simp [colorCorrection])
        (by simp [colorCorrection])
    · exact specCount_congr Ψ n m r s₁ true s₃ rfl (by simp [colorCorrection])
        (by simp [colorCorrection])
  · exact specCount_congr Ψ n m r s₁ s₂ true rfl (by simp [colorCorrection]; ring)
      (by simp [colorCorrection]; ring)

private theorem specCount_eq_zero_of_lt (Ψ : ℤ × ℤ → Prop) (n m r : ℕ) (p a₁ a₂ : ℤ)
    (s₁ s₂ s₃ : Bool) (h : m < r) : specCount Ψ n m r p a₁ a₂ s₁ s₂ s₃ = 0 := by
  refine sum_eq_zero fun v hv => ind_neg ?_
  rintro ⟨h₁, _⟩
  have := colorOddCount_le_length v
  rw [mem_colorWordsOfLength_iff] at hv
  omega

private theorem specCount_eq_zero_of_seen (Ψ : ℤ × ℤ → Prop) (n m r : ℕ) (p a₁ a₂ : ℤ)
    (s₁ s₂ s₃ : Bool) (h : n < seenNum s₁ s₂ s₃) : specCount Ψ n m r p a₁ a₂ s₁ s₂ s₃ = 0 := by
  refine sum_eq_zero fun v _ => ind_neg ?_
  rintro ⟨_, h₂, _⟩
  have := seenNum_le_seenCount s₁ s₂ s₃ v
  omega

private theorem fastLeaf_eq (φ : ℕ → ℕ → ℕ → Bool) (Ψ : ℤ × ℤ → Prop)
    (hφ : ∀ A B G : ℕ, φ A B G = true ↔ Ψ ((A : ℤ) - G, (B : ℤ) - G))
    (n A B G : ℕ) (s₁ s₂ s₃ : Bool) :
    fastLeaf φ n A B G s₁ s₂ s₃ =
      ind (seenNum s₁ s₂ s₃ = n ∧ Ψ ((A : ℤ) - G, (B : ℤ) - G)) := by
  unfold fastLeaf
  by_cases h : φ A B G = true
  · have hΨ := (hφ A B G).mp h
    by_cases hn : seenNum s₁ s₂ s₃ = n
    · rw [ind_pos ⟨hn, hΨ⟩, h, hn]
      simp
    · rw [ind_neg (fun hh => hn hh.1), h]
      simp [hn]
  · rw [ind_neg (fun hh => h ((hφ A B G).mpr hh.2))]
    simp [h]

/-- The fast counter meets its specification in every state. -/
private theorem fastCount_eq_specCount (φ : ℕ → ℕ → ℕ → Bool) (Ψ : ℤ × ℤ → Prop)
    (hφ : ∀ A B G : ℕ, φ A B G = true ↔ Ψ ((A : ℤ) - G, (B : ℤ) - G)) (n : ℕ) :
    ∀ (m r p A B G : ℕ) (s₁ s₂ s₃ : Bool),
      fastCount φ n m r p A B G s₁ s₂ s₃ =
        specCount Ψ n m r (p : ℤ) ((A : ℤ) - G) ((B : ℤ) - G) s₁ s₂ s₃ := by
  intro m
  induction m with
  | zero =>
    intro r p A B G s₁ s₂ s₃
    rw [specCount_zero]
    cases r with
    | zero =>
      rw [fastCount_zero_right, fastLeaf_eq φ Ψ hφ]
      exact ind_congr (by simp)
    | succ r =>
      rw [fastCount_zero_succ, ind_neg (by simp)]
  | succ m ih =>
    intro r p A B G s₁ s₂ s₃
    cases r with
    | zero =>
      have h := ih 0 (2 * p) A B G s₁ s₂ s₃
      rw [fastCount_zero_right] at h
      rw [fastCount_zero_right, specCount_succ_zero, h]
      exact specCount_congr Ψ n m 0 s₁ s₂ s₃ (by push_cast; ring) rfl rfl
    | succ r =>
      rw [fastCount_succ_succ]
      by_cases hn : seenNum s₁ s₂ s₃ ≤ n
      · have e₀ : (bif Nat.ble (r + 1) m then
              fastCount φ n m (r + 1) (2 * p) A B G s₁ s₂ s₃ else 0) =
            specCount Ψ n m (r + 1) (2 * (p : ℤ)) ((A : ℤ) - G) ((B : ℤ) - G) s₁ s₂ s₃ := by
          by_cases hr : r + 1 ≤ m
          · rw [Nat.ble_eq_true_of_le hr, Bool.cond_true, ih]
            exact specCount_congr Ψ n m (r + 1) s₁ s₂ s₃ (by push_cast; ring) rfl rfl
          · rw [specCount_eq_zero_of_lt Ψ n m (r + 1) _ _ _ s₁ s₂ s₃ (by omega)]
            have : Nat.ble (r + 1) m = false := by
              rw [← Bool.not_eq_true, Nat.ble_eq]
              exact hr
            rw [this, Bool.cond_false]
        have e₁ : fastCount φ n m r (2 * p) (A + p * 3 ^ r) B G true s₂ s₃ =
            specCount Ψ n m r (2 * (p : ℤ)) ((A : ℤ) - G + p * 3 ^ r) ((B : ℤ) - G)
              true s₂ s₃ := by
          rw [ih]
          exact specCount_congr Ψ n m r true s₂ s₃ (by push_cast; ring) (by push_cast; ring) rfl
        have e₂ : fastCount φ n m r (2 * p) A (B + p * 3 ^ r) G s₁ true s₃ =
            specCount Ψ n m r (2 * (p : ℤ)) ((A : ℤ) - G) ((B : ℤ) - G + p * 3 ^ r)
              s₁ true s₃ := by
          rw [ih]
          exact specCount_congr Ψ n m r s₁ true s₃ (by push_cast; ring) rfl (by push_cast; ring)
        have e₃ : fastCount φ n m r (2 * p) A B (G + p * 3 ^ r) s₁ s₂ true =
            specCount Ψ n m r (2 * (p : ℤ)) ((A : ℤ) - G - p * 3 ^ r)
              ((B : ℤ) - G - p * 3 ^ r) s₁ s₂ true := by
          rw [ih]
          exact specCount_congr Ψ n m r s₁ s₂ true (by push_cast; ring) (by push_cast; ring)
            (by push_cast; ring)
        rw [e₀, e₁, e₂, e₃, Nat.ble_eq_true_of_le hn, Bool.cond_true, specCount_succ_succ]
        omega
      · rw [specCount_eq_zero_of_seen Ψ n (m + 1) (r + 1) _ _ _ s₁ s₂ s₃ (by omega)]
        have : Nat.ble (seenNum s₁ s₂ s₃) n = false := by
          rw [← Bool.not_eq_true, Nat.ble_eq]
          exact hn
        rw [this, Bool.cond_false]

/-- **Correctness of the fast counter.**  If the Boolean test `φ A B G`
decides a property `Ψ` of the carry `(A - G, B - G)`, then
`fastCount φ n k s 1 0 0 0 false false false` is the number of colored words
of length `k` with `s` nonzero letters and exactly `n` distinct nonzero
colors whose carry `colorCarry w` satisfies `Ψ`. -/
theorem fastCount_eq_card (φ : ℕ → ℕ → ℕ → Bool) (Ψ : ℤ × ℤ → Prop) [DecidablePred Ψ]
    (hφ : ∀ A B G : ℕ, φ A B G = true ↔ Ψ ((A : ℤ) - G, (B : ℤ) - G)) (n k s : ℕ) :
    fastCount φ n k s 1 0 0 0 false false false =
      ((colorWordsOfLength k).filter (fun w =>
        colorOddCount w = s ∧ colorSupportCount w = n ∧ Ψ (colorCarry w))).card := by
  rw [fastCount_eq_specCount φ Ψ hφ, card_filter_eq_sum_ind, specCount]
  refine sum_congr rfl fun v _ => ind_congr ?_
  simp [seenCount_false]

/-- The carry test of the census: `A ≡ G` and `B ≡ G` modulo `d`. -/
def carryTest (d A B G : ℕ) : Bool :=
  cond (Nat.beq (Nat.mod A d) (Nat.mod G d)) (Nat.beq (Nat.mod B d) (Nat.mod G d)) false

private theorem int_dvd_sub_iff (D : ℤ) (A G : ℕ) :
    D ∣ (A : ℤ) - G ↔ A % D.natAbs = G % D.natAbs := by
  rw [← Int.natAbs_dvd, ← Nat.modEq_iff_dvd]
  exact ⟨fun h => h.symm, fun h => h.symm⟩

/-- `carryTest |D|` decides divisibility of both carry coordinates by `D`. -/
theorem carryTest_iff (D : ℤ) (A B G : ℕ) :
    carryTest D.natAbs A B G = true ↔ D ∣ (A : ℤ) - G ∧ D ∣ (B : ℤ) - G := by
  rw [int_dvd_sub_iff, int_dvd_sub_iff]
  change cond (Nat.beq (A % D.natAbs) (G % D.natAbs))
    (Nat.beq (B % D.natAbs) (G % D.natAbs)) false = true ↔ _
  by_cases h : A % D.natAbs = G % D.natAbs
  · simp [h]
  · simp [h]

/-- **The cell total is computed by the fast counter**, for all `k, s, n`
(`D = 2^k - 3^s` is the denominator of every word of the cell). -/
theorem cellCount_eq_fastCount (k s n : ℕ) :
    cellCount k s n =
      fastCount (carryTest ((2 : ℤ) ^ k - 3 ^ s).natAbs) n k s 1 0 0 0 false false false := by
  rw [cellCount_eq_card_cellWords,
    fastCount_eq_card (carryTest ((2 : ℤ) ^ k - 3 ^ s).natAbs)
      (fun c => ((2 : ℤ) ^ k - 3 ^ s) ∣ c.1 ∧ ((2 : ℤ) ^ k - 3 ^ s) ∣ c.2)
      (carryTest_iff _) n k s, cellWords]
  congr 1
  refine filter_congr fun w hw => ?_
  have hl := (mem_colorWordsOfLength_iff k w).mp hw
  constructor
  · rintro ⟨hs, hn, hd⟩
    have hD : colorDenom w = (2 : ℤ) ^ k - 3 ^ s := by rw [colorDenom, colorScale_eq, hl, hs]
    rw [hD] at hd
    exact ⟨hs, hn, hd⟩
  · rintro ⟨hs, hn, hd⟩
    have hD : colorDenom w = (2 : ℤ) ^ k - 3 ^ s := by rw [colorDenom, colorScale_eq, hl, hs]
    rw [← hD] at hd
    exact ⟨hs, hn, hd⟩

/-- Version of `cellCount_eq_fastCount` with the absolute value of the
denominator supplied as a numeral. -/
theorem cellCount_eq_fastCount_of_natAbs (k s n d : ℕ)
    (hd : ((2 : ℤ) ^ k - 3 ^ s).natAbs = d) :
    cellCount k s n = fastCount (carryTest d) n k s 1 0 0 0 false false false := by
  rw [cellCount_eq_fastCount, hd]

/-! ## The column "Words tested" -/

/-- Manuscript `tab:counts`, column "Words tested": there are
`binom k s * 3^s` colored words of length `k` with `s` nonzero letters. -/
theorem card_colorWords_oddCount (k s : ℕ) :
    ((colorWordsOfLength k).filter (fun w => colorOddCount w = s)).card =
      Nat.choose k s * 3 ^ s := by
  rw [card_filter_eq_sum_ind]
  induction k generalizing s with
  | zero =>
    rw [colorWordsOfLength, sum_singleton]
    cases s with
    | zero => simp [colorOddCount, ind_pos]
    | succ s => simp [colorOddCount, ind_neg]
  | succ k ih =>
    rw [sum_colorWordsOfLength_succ]
    cases s with
    | zero =>
      have h0 := ih 0
      simp only [colorOddCount, reduceCtorEq, ↓reduceIte, add_zero, Nat.add_eq_zero_iff,
        one_ne_zero, and_false, ind_neg (not_false), sum_const_zero] at h0 ⊢
      rw [h0]
      simp
    | succ s =>
      have h1 := ih (s + 1)
      have h2 := ih s
      simp only [colorOddCount, reduceCtorEq, ↓reduceIte, add_zero, Nat.add_right_cancel_iff]
        at h1 h2 ⊢
      rw [h1, h2, Nat.choose_succ_succ]
      ring

/-- Manuscript `tab:counts`, column "Words tested" for the six cells:
`3`, `6`, `27`, `270`, `13,608`, `721,710`. -/
theorem card_colorWords_oddCount_cells :
    ((colorWordsOfLength 1).filter (fun w => colorOddCount w = 1)).card = 3 ∧
      ((colorWordsOfLength 2).filter (fun w => colorOddCount w = 1)).card = 6 ∧
      ((colorWordsOfLength 3).filter (fun w => colorOddCount w = 2)).card = 27 ∧
      ((colorWordsOfLength 5).filter (fun w => colorOddCount w = 3)).card = 270 ∧
      ((colorWordsOfLength 8).filter (fun w => colorOddCount w = 5)).card = 13608 ∧
      ((colorWordsOfLength 11).filter (fun w => colorOddCount w = 7)).card = 721710 := by
  simp only [card_colorWords_oddCount]
  decide

/-- Manuscript `tab:counts`, column `D = 2^k - 3^s` for the six cells. -/
theorem cell_denominators :
    (2 : ℤ) ^ 1 - 3 ^ 1 = -1 ∧ (2 : ℤ) ^ 2 - 3 ^ 1 = 1 ∧ (2 : ℤ) ^ 3 - 3 ^ 2 = -1 ∧
      (2 : ℤ) ^ 5 - 3 ^ 3 = 5 ∧ (2 : ℤ) ^ 8 - 3 ^ 5 = 13 ∧ (2 : ℤ) ^ 11 - 3 ^ 7 = -139 := by
  norm_num

/-! ## Polarity classes of a cell

The caption of manuscript `tab:counts` also splits the marked points of a
cell by the sign of the cubic polarity `cubicPolarity` (manuscript `eq:pol`).
The returning point `x` of a word `w` satisfies `D * x = colorCarry w` with
`D = colorDenom w ≠ 0`, hence `D * P(colorCarry w) = D^4 * P(x)`: a sign
condition on `P(x)` is a sign condition on `D * P(colorCarry w)`, which the
fast counter can test at its leaves. -/

/-- The number of integral returning points with exactly `n` nonzero colors
whose cubic polarity satisfies `σ`, summed over all binary words of length
`k` with `s` ones. -/
noncomputable def cellPolarityCount (σ : ℤ → Prop) [DecidablePred σ] (k s n : ℕ) : ℕ :=
  ∑ b ∈ cellMasks k s,
    ((returnPointsWithSupport b n).filter (fun x => σ (cubicPolarity x))).card

/-- Leaf test for a polarity class: the carry test modulo `d` together with
`σ (D * P(A - G, B - G))`. -/
def polarityTest (σ : ℤ → Prop) [DecidablePred σ] (d : ℕ) (D : ℤ) (A B G : ℕ) : Bool :=
  cond (carryTest d A B G)
    (decide (σ (D * cubicPolarity ((A : ℤ) - G, (B : ℤ) - G)))) false

/-- `polarityTest σ |D| D` decides divisibility of both carry coordinates by
`D` together with `σ (D * P(carry))`. -/
theorem polarityTest_iff (σ : ℤ → Prop) [DecidablePred σ] (D : ℤ) (A B G : ℕ) :
    polarityTest σ D.natAbs D A B G = true ↔
      D ∣ (A : ℤ) - G ∧ D ∣ (B : ℤ) - G ∧
        σ (D * cubicPolarity ((A : ℤ) - G, (B : ℤ) - G)) := by
  rw [← and_assoc, ← carryTest_iff, polarityTest]
  cases carryTest D.natAbs A B G <;> simp

/-- **A polarity class of a cell is computed by the fast counter.**  Here
`σ` is any property of integers invariant under multiplication by positive
integers (for instance `0 < ·` or `· < 0`), `D = 2^k - 3^s`, `d = |D|`, and
`0 < k` is needed because the returning point of the empty word is not
determined. -/
theorem cellPolarityCount_eq_fastCount (σ : ℤ → Prop) [DecidablePred σ]
    (hσ : ∀ c t : ℤ, 0 < c → (σ (c * t) ↔ σ t)) (k s n d : ℕ) (D : ℤ) (hk : 0 < k)
    (hD : (2 : ℤ) ^ k - 3 ^ s = D) (hd : D.natAbs = d) :
    cellPolarityCount σ k s n =
      fastCount (polarityTest σ d D) n k s 1 0 0 0 false false false := by
  subst hd
  have h1 : ∀ b ∈ cellMasks k s,
      ((returnPointsWithSupport b n).filter (fun x => σ (cubicPolarity x))).card =
        ((returnWordsWithSupport b n).filter
          (fun w => σ (colorDenom w * cubicPolarity (colorCarry w)))).card := by
    intro b hb
    obtain ⟨hbl, -⟩ := (mem_cellMasks_iff k s b).mp hb
    rw [returnPointsWithSupport, filter_image, card_image_of_injOn]
    · congr 1
      refine filter_congr fun w hw => ?_
      obtain ⟨hm, -, hr⟩ := (mem_returnWordsWithSupport_iff b n w).mp hw
      have hw0 : w ≠ [] := by
        rintro rfl
        rw [← hm] at hbl
        simp [colorBinaryMask] at hbl
        omega
      have hD0 := colorDenom_ne_zero w hw0
      obtain ⟨e₁, e₂⟩ := (colored_return_iff w _).mp (colorReturnPoint_follows w hr)
      have key : colorDenom w * cubicPolarity (colorCarry w) =
          colorDenom w ^ 4 * cubicPolarity (colorReturnPoint w) := by
        rw [cubicPolarity, cubicPolarity, ← e₁, ← e₂]
        ring
      rw [key]
      exact (hσ _ _ (Even.pow_pos (by decide) hD0)).symm
    · refine (colorReturnPoint_injOn b).mono ?_
      intro w hw
      rw [mem_coe, mem_filter, returnWordsWithSupport, mem_filter] at hw
      exact mem_coe.mpr hw.1.1
  rw [cellPolarityCount, sum_congr rfl h1, sum_card_filter_returnWords,
    fastCount_eq_card (polarityTest σ D.natAbs D)
      (fun c => D ∣ c.1 ∧ D ∣ c.2 ∧ σ (D * cubicPolarity c)) (polarityTest_iff σ D) n k s,
    cellWords, filter_filter]
  congr 1
  refine filter_congr fun w hw => ?_
  have hl := (mem_colorWordsOfLength_iff k w).mp hw
  constructor
  · rintro ⟨⟨hs, hn, hd⟩, hq⟩
    have hDw : colorDenom w = D := by rw [colorDenom, colorScale_eq, hl, hs, hD]
    rw [hDw] at hd hq
    exact ⟨hs, hn, hd.1, hd.2, hq⟩
  · rintro ⟨hs, hn, hd₁, hd₂, hq⟩
    have hDw : colorDenom w = D := by rw [colorDenom, colorScale_eq, hl, hs, hD]
    rw [← hDw] at hd₁ hd₂ hq
    exact ⟨⟨hs, hn, hd₁, hd₂⟩, hq⟩

/-! ## The cells of manuscript `tab:counts`

Each cell is reduced by `cellCount_eq_fastCount_of_natAbs` to closed
evaluations of `fastCount`, which are checked by the kernel
(`decide +kernel`; no compiler trust is involved). -/

/-- Manuscript `tab:counts`, cell `(k, s) = (1, 1)`, `D = -1`:
`3` one-color, `0` two-color, `0` three-color marked points. -/
theorem cellCount_1_1 :
    cellCount 1 1 1 = 3 ∧ cellCount 1 1 2 = 0 ∧ cellCount 1 1 3 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [cellCount_eq_fastCount_of_natAbs 1 1 _ 1 (by decide)] <;>
    decide +kernel

/-- Manuscript `tab:counts`, cell `(2, 1)`, `D = 1`: `6`, `0`, `0`. -/
theorem cellCount_2_1 :
    cellCount 2 1 1 = 6 ∧ cellCount 2 1 2 = 0 ∧ cellCount 2 1 3 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [cellCount_eq_fastCount_of_natAbs 2 1 _ 1 (by decide)] <;>
    decide +kernel

/-- Manuscript `tab:counts`, cell `(3, 2)`, `D = -1`: `9`, `18`, `0`. -/
theorem cellCount_3_2 :
    cellCount 3 2 1 = 9 ∧ cellCount 3 2 2 = 18 ∧ cellCount 3 2 3 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [cellCount_eq_fastCount_of_natAbs 3 2 _ 1 (by decide)] <;>
    decide +kernel

/-- Manuscript `tab:counts`, cell `(5, 3)`, `D = 5`: `0`, `0`, `0`. -/
theorem cellCount_5_3 :
    cellCount 5 3 1 = 0 ∧ cellCount 5 3 2 = 0 ∧ cellCount 5 3 3 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [cellCount_eq_fastCount_of_natAbs 5 3 _ 5 (by decide)] <;>
    decide +kernel

/-- Manuscript `tab:counts`, cell `(8, 5)`, `D = 13`: `0` one-color, `0`
two-color and `96` three-color marked points among the `13,608` words. -/
theorem cellCount_8_5 :
    cellCount 8 5 1 = 0 ∧ cellCount 8 5 2 = 0 ∧ cellCount 8 5 3 = 96 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [cellCount_eq_fastCount_of_natAbs 8 5 _ 13 (by decide)] <;>
    decide +kernel

/-- The `(8, 5)` cell contains exactly `96` integral returning points in
total (all of them three-color). -/
theorem cellTotal_8_5 : ∑ b ∈ cellMasks 8 5, (integralReturnPoints b).card = 96 := by
  rw [sum_integralReturnPoints_card 8 5 (by decide), cellCount_8_5.1, cellCount_8_5.2.1,
    cellCount_8_5.2.2]

/-- Caption of manuscript `tab:counts`: the `(8, 5)` cell contains `48`
positive-polarity and `48` negative-polarity marked points (all three-color,
by `cellCount_8_5`). -/
theorem cellPolarityCount_8_5 :
    cellPolarityCount (fun t => 0 < t) 8 5 3 = 48 ∧
      cellPolarityCount (fun t => t < 0) 8 5 3 = 48 := by
  constructor
  · rw [cellPolarityCount_eq_fastCount (fun t => 0 < t)
      (fun c t hc => mul_pos_iff_of_pos_left hc) 8 5 3 13 13 (by decide) (by norm_num)
      (by decide)]
    decide +kernel
  · rw [cellPolarityCount_eq_fastCount (fun t => t < 0)
      (fun c t hc => ⟨fun h => by_contra fun ht =>
          absurd (mul_nonneg hc.le (not_lt.mp ht)) (not_le.mpr h),
        fun h => mul_neg_of_pos_of_neg hc h⟩) 8 5 3 13 13 (by decide) (by norm_num)
      (by decide)]
    decide +kernel

/-! ## The cell `(11, 7)`

The cell (`D = -139`) has `721,710` words, too many for a single kernel
evaluation within reasonable memory.  The recursion is therefore unfolded by `fastCount_node`
down to sub-counts of at most `20,412` leaves, each of which is a separately
stated lemma checked by `decide +kernel` (the kernel releases its memory
between declarations).  The statements below were generated by a script that
mirrors `fastCount`; every one of them is checked by the kernel, so the
script is not trusted.  The lemma names record the path from the root
(`0` = zero letter, `1`, `2`, `3` = letters `1`, `ω`, `ω²`). -/

/-! ### Cell `(11, 7)`, `n = 1`: one kernel-checked count -/

private theorem cell_11_7_n1_root :
    fastCount (carryTest 139) 1 11 7 1 0 0 0 false false false = 33 := by
  decide +kernel

/-! ### Cell `(11, 7)`, `n = 2`: 16 kernel-checked sub-counts -/

private theorem cell_11_7_n2_00 :
    fastCount (carryTest 139) 2 9 7 4 0 0 0 false false false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_01 :
    fastCount (carryTest 139) 2 9 6 4 1458 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_02 :
    fastCount (carryTest 139) 2 9 6 4 0 1458 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_03 :
    fastCount (carryTest 139) 2 9 6 4 0 0 1458 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n2_0 :
    fastCount (carryTest 139) 2 10 7 2 0 0 0 false false false = 0 :=
  fastCount_node (carryTest 139) 2 9 6 2 0 0 0 false false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n2_00 cell_11_7_n2_01 cell_11_7_n2_02 cell_11_7_n2_03

private theorem cell_11_7_n2_10 :
    fastCount (carryTest 139) 2 9 6 4 729 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_11 :
    fastCount (carryTest 139) 2 9 5 4 1215 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_12 :
    fastCount (carryTest 139) 2 9 5 4 729 486 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_13 :
    fastCount (carryTest 139) 2 9 5 4 729 0 486 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n2_1 :
    fastCount (carryTest 139) 2 10 6 2 729 0 0 true false false = 0 :=
  fastCount_node (carryTest 139) 2 9 5 2 729 0 0 true false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n2_10 cell_11_7_n2_11 cell_11_7_n2_12 cell_11_7_n2_13

private theorem cell_11_7_n2_20 :
    fastCount (carryTest 139) 2 9 6 4 0 729 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_21 :
    fastCount (carryTest 139) 2 9 5 4 486 729 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_22 :
    fastCount (carryTest 139) 2 9 5 4 0 1215 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n2_23 :
    fastCount (carryTest 139) 2 9 5 4 0 729 486 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n2_2 :
    fastCount (carryTest 139) 2 10 6 2 0 729 0 false true false = 0 :=
  fastCount_node (carryTest 139) 2 9 5 2 0 729 0 false true false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n2_20 cell_11_7_n2_21 cell_11_7_n2_22 cell_11_7_n2_23

private theorem cell_11_7_n2_30 :
    fastCount (carryTest 139) 2 9 6 4 0 0 729 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n2_31 :
    fastCount (carryTest 139) 2 9 5 4 486 0 729 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n2_32 :
    fastCount (carryTest 139) 2 9 5 4 0 486 729 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n2_33 :
    fastCount (carryTest 139) 2 9 5 4 0 0 1215 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n2_3 :
    fastCount (carryTest 139) 2 10 6 2 0 0 729 false false true = 0 :=
  fastCount_node (carryTest 139) 2 9 5 2 0 0 729 false false true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n2_30 cell_11_7_n2_31 cell_11_7_n2_32 cell_11_7_n2_33

private theorem cell_11_7_n2_root :
    fastCount (carryTest 139) 2 11 7 1 0 0 0 false false false = 0 :=
  fastCount_node (carryTest 139) 2 10 6 1 0 0 0 false false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n2_0 cell_11_7_n2_1 cell_11_7_n2_2 cell_11_7_n2_3

/-! ### Cell `(11, 7)`, `n = 3`: 64 kernel-checked sub-counts -/

private theorem cell_11_7_n3_000 :
    fastCount (carryTest 139) 3 8 7 8 0 0 0 false false false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_001 :
    fastCount (carryTest 139) 3 8 6 8 2916 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_002 :
    fastCount (carryTest 139) 3 8 6 8 0 2916 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_003 :
    fastCount (carryTest 139) 3 8 6 8 0 0 2916 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_00 :
    fastCount (carryTest 139) 3 9 7 4 0 0 0 false false false = 0 :=
  fastCount_node (carryTest 139) 3 8 6 4 0 0 0 false false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_000 cell_11_7_n3_001 cell_11_7_n3_002 cell_11_7_n3_003

private theorem cell_11_7_n3_010 :
    fastCount (carryTest 139) 3 8 6 8 1458 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_011 :
    fastCount (carryTest 139) 3 8 5 8 2430 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_012 :
    fastCount (carryTest 139) 3 8 5 8 1458 972 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_013 :
    fastCount (carryTest 139) 3 8 5 8 1458 0 972 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_01 :
    fastCount (carryTest 139) 3 9 6 4 1458 0 0 true false false = 0 :=
  fastCount_node (carryTest 139) 3 8 5 4 1458 0 0 true false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_010 cell_11_7_n3_011 cell_11_7_n3_012 cell_11_7_n3_013

private theorem cell_11_7_n3_020 :
    fastCount (carryTest 139) 3 8 6 8 0 1458 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_021 :
    fastCount (carryTest 139) 3 8 5 8 972 1458 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_022 :
    fastCount (carryTest 139) 3 8 5 8 0 2430 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_023 :
    fastCount (carryTest 139) 3 8 5 8 0 1458 972 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_02 :
    fastCount (carryTest 139) 3 9 6 4 0 1458 0 false true false = 0 :=
  fastCount_node (carryTest 139) 3 8 5 4 0 1458 0 false true false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_020 cell_11_7_n3_021 cell_11_7_n3_022 cell_11_7_n3_023

private theorem cell_11_7_n3_030 :
    fastCount (carryTest 139) 3 8 6 8 0 0 1458 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_031 :
    fastCount (carryTest 139) 3 8 5 8 972 0 1458 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_032 :
    fastCount (carryTest 139) 3 8 5 8 0 972 1458 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_033 :
    fastCount (carryTest 139) 3 8 5 8 0 0 2430 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_03 :
    fastCount (carryTest 139) 3 9 6 4 0 0 1458 false false true = 0 :=
  fastCount_node (carryTest 139) 3 8 5 4 0 0 1458 false false true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_030 cell_11_7_n3_031 cell_11_7_n3_032 cell_11_7_n3_033

private theorem cell_11_7_n3_0 :
    fastCount (carryTest 139) 3 10 7 2 0 0 0 false false false = 0 :=
  fastCount_node (carryTest 139) 3 9 6 2 0 0 0 false false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_00 cell_11_7_n3_01 cell_11_7_n3_02 cell_11_7_n3_03

private theorem cell_11_7_n3_100 :
    fastCount (carryTest 139) 3 8 6 8 729 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_101 :
    fastCount (carryTest 139) 3 8 5 8 1701 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_102 :
    fastCount (carryTest 139) 3 8 5 8 729 972 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_103 :
    fastCount (carryTest 139) 3 8 5 8 729 0 972 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_10 :
    fastCount (carryTest 139) 3 9 6 4 729 0 0 true false false = 0 :=
  fastCount_node (carryTest 139) 3 8 5 4 729 0 0 true false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_100 cell_11_7_n3_101 cell_11_7_n3_102 cell_11_7_n3_103

private theorem cell_11_7_n3_110 :
    fastCount (carryTest 139) 3 8 5 8 1215 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_111 :
    fastCount (carryTest 139) 3 8 4 8 1539 0 0 true false false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_112 :
    fastCount (carryTest 139) 3 8 4 8 1215 324 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_113 :
    fastCount (carryTest 139) 3 8 4 8 1215 0 324 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_11 :
    fastCount (carryTest 139) 3 9 5 4 1215 0 0 true false false = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 1215 0 0 true false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_110 cell_11_7_n3_111 cell_11_7_n3_112 cell_11_7_n3_113

private theorem cell_11_7_n3_120 :
    fastCount (carryTest 139) 3 8 5 8 729 486 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_121 :
    fastCount (carryTest 139) 3 8 4 8 1053 486 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_122 :
    fastCount (carryTest 139) 3 8 4 8 729 810 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_123 :
    fastCount (carryTest 139) 3 8 4 8 729 486 324 true true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_12 :
    fastCount (carryTest 139) 3 9 5 4 729 486 0 true true false = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 729 486 0 true true false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_120 cell_11_7_n3_121 cell_11_7_n3_122 cell_11_7_n3_123

private theorem cell_11_7_n3_130 :
    fastCount (carryTest 139) 3 8 5 8 729 0 486 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_131 :
    fastCount (carryTest 139) 3 8 4 8 1053 0 486 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_132 :
    fastCount (carryTest 139) 3 8 4 8 729 324 486 true true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_133 :
    fastCount (carryTest 139) 3 8 4 8 729 0 810 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_13 :
    fastCount (carryTest 139) 3 9 5 4 729 0 486 true false true = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 729 0 486 true false true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_130 cell_11_7_n3_131 cell_11_7_n3_132 cell_11_7_n3_133

private theorem cell_11_7_n3_1 :
    fastCount (carryTest 139) 3 10 6 2 729 0 0 true false false = 0 :=
  fastCount_node (carryTest 139) 3 9 5 2 729 0 0 true false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_10 cell_11_7_n3_11 cell_11_7_n3_12 cell_11_7_n3_13

private theorem cell_11_7_n3_200 :
    fastCount (carryTest 139) 3 8 6 8 0 729 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_201 :
    fastCount (carryTest 139) 3 8 5 8 972 729 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_202 :
    fastCount (carryTest 139) 3 8 5 8 0 1701 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_203 :
    fastCount (carryTest 139) 3 8 5 8 0 729 972 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_20 :
    fastCount (carryTest 139) 3 9 6 4 0 729 0 false true false = 0 :=
  fastCount_node (carryTest 139) 3 8 5 4 0 729 0 false true false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_200 cell_11_7_n3_201 cell_11_7_n3_202 cell_11_7_n3_203

private theorem cell_11_7_n3_210 :
    fastCount (carryTest 139) 3 8 5 8 486 729 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_211 :
    fastCount (carryTest 139) 3 8 4 8 810 729 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_212 :
    fastCount (carryTest 139) 3 8 4 8 486 1053 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_213 :
    fastCount (carryTest 139) 3 8 4 8 486 729 324 true true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_21 :
    fastCount (carryTest 139) 3 9 5 4 486 729 0 true true false = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 486 729 0 true true false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_210 cell_11_7_n3_211 cell_11_7_n3_212 cell_11_7_n3_213

private theorem cell_11_7_n3_220 :
    fastCount (carryTest 139) 3 8 5 8 0 1215 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_221 :
    fastCount (carryTest 139) 3 8 4 8 324 1215 0 true true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_222 :
    fastCount (carryTest 139) 3 8 4 8 0 1539 0 false true false = 0 := by
  decide +kernel

private theorem cell_11_7_n3_223 :
    fastCount (carryTest 139) 3 8 4 8 0 1215 324 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_22 :
    fastCount (carryTest 139) 3 9 5 4 0 1215 0 false true false = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 0 1215 0 false true false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_220 cell_11_7_n3_221 cell_11_7_n3_222 cell_11_7_n3_223

private theorem cell_11_7_n3_230 :
    fastCount (carryTest 139) 3 8 5 8 0 729 486 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_231 :
    fastCount (carryTest 139) 3 8 4 8 324 729 486 true true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_232 :
    fastCount (carryTest 139) 3 8 4 8 0 1053 486 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_233 :
    fastCount (carryTest 139) 3 8 4 8 0 729 810 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_23 :
    fastCount (carryTest 139) 3 9 5 4 0 729 486 false true true = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 0 729 486 false true true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_230 cell_11_7_n3_231 cell_11_7_n3_232 cell_11_7_n3_233

private theorem cell_11_7_n3_2 :
    fastCount (carryTest 139) 3 10 6 2 0 729 0 false true false = 0 :=
  fastCount_node (carryTest 139) 3 9 5 2 0 729 0 false true false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_20 cell_11_7_n3_21 cell_11_7_n3_22 cell_11_7_n3_23

private theorem cell_11_7_n3_300 :
    fastCount (carryTest 139) 3 8 6 8 0 0 729 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_301 :
    fastCount (carryTest 139) 3 8 5 8 972 0 729 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_302 :
    fastCount (carryTest 139) 3 8 5 8 0 972 729 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_303 :
    fastCount (carryTest 139) 3 8 5 8 0 0 1701 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_30 :
    fastCount (carryTest 139) 3 9 6 4 0 0 729 false false true = 0 :=
  fastCount_node (carryTest 139) 3 8 5 4 0 0 729 false false true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_300 cell_11_7_n3_301 cell_11_7_n3_302 cell_11_7_n3_303

private theorem cell_11_7_n3_310 :
    fastCount (carryTest 139) 3 8 5 8 486 0 729 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_311 :
    fastCount (carryTest 139) 3 8 4 8 810 0 729 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_312 :
    fastCount (carryTest 139) 3 8 4 8 486 324 729 true true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_313 :
    fastCount (carryTest 139) 3 8 4 8 486 0 1053 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_31 :
    fastCount (carryTest 139) 3 9 5 4 486 0 729 true false true = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 486 0 729 true false true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_310 cell_11_7_n3_311 cell_11_7_n3_312 cell_11_7_n3_313

private theorem cell_11_7_n3_320 :
    fastCount (carryTest 139) 3 8 5 8 0 486 729 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_321 :
    fastCount (carryTest 139) 3 8 4 8 324 486 729 true true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_322 :
    fastCount (carryTest 139) 3 8 4 8 0 810 729 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_323 :
    fastCount (carryTest 139) 3 8 4 8 0 486 1053 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_32 :
    fastCount (carryTest 139) 3 9 5 4 0 486 729 false true true = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 0 486 729 false true true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_320 cell_11_7_n3_321 cell_11_7_n3_322 cell_11_7_n3_323

private theorem cell_11_7_n3_330 :
    fastCount (carryTest 139) 3 8 5 8 0 0 1215 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_331 :
    fastCount (carryTest 139) 3 8 4 8 324 0 1215 true false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_332 :
    fastCount (carryTest 139) 3 8 4 8 0 324 1215 false true true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_333 :
    fastCount (carryTest 139) 3 8 4 8 0 0 1539 false false true = 0 := by
  decide +kernel

private theorem cell_11_7_n3_33 :
    fastCount (carryTest 139) 3 9 5 4 0 0 1215 false false true = 0 :=
  fastCount_node (carryTest 139) 3 8 4 4 0 0 1215 false false true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_330 cell_11_7_n3_331 cell_11_7_n3_332 cell_11_7_n3_333

private theorem cell_11_7_n3_3 :
    fastCount (carryTest 139) 3 10 6 2 0 0 729 false false true = 0 :=
  fastCount_node (carryTest 139) 3 9 5 2 0 0 729 false false true
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_30 cell_11_7_n3_31 cell_11_7_n3_32 cell_11_7_n3_33

private theorem cell_11_7_n3_root :
    fastCount (carryTest 139) 3 11 7 1 0 0 0 false false false = 0 :=
  fastCount_node (carryTest 139) 3 10 6 1 0 0 0 false false false
    0 0 0 0 (by decide) (by decide)
    cell_11_7_n3_0 cell_11_7_n3_1 cell_11_7_n3_2 cell_11_7_n3_3

/-- Manuscript `tab:counts`, cell `(11, 7)`, `D = -139`: `33` one-color, `0`
two-color and `0` three-color marked points among the `721,710` words. -/
theorem cellCount_11_7 :
    cellCount 11 7 1 = 33 ∧ cellCount 11 7 2 = 0 ∧ cellCount 11 7 3 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [cellCount_eq_fastCount_of_natAbs 11 7 _ 139 (by decide)]
  · exact cell_11_7_n1_root
  · exact cell_11_7_n2_root
  · exact cell_11_7_n3_root

/-- The `(11, 7)` cell contains exactly `33` integral returning points in
total (all of them one-color). -/
theorem cellTotal_11_7 : ∑ b ∈ cellMasks 11 7, (integralReturnPoints b).card = 33 := by
  rw [sum_integralReturnPoints_card 11 7 (by decide), cellCount_11_7.1, cellCount_11_7.2.1,
    cellCount_11_7.2.2]

#print axioms mem_cellMasks_iff
#print axioms cellMasks_card
#print axioms cellCount_eq_card_cellWords
#print axioms fastCount_eq_card
#print axioms cellCount_eq_fastCount
#print axioms card_colorWords_oddCount
#print axioms card_colorWords_oddCount_cells
#print axioms cellCount_1_1
#print axioms cellCount_2_1
#print axioms cellCount_3_2
#print axioms cellCount_5_3
#print axioms cellCount_8_5
#print axioms cellPolarityCount_eq_fastCount
#print axioms cellPolarityCount_8_5
#print axioms cellCount_11_7
#print axioms cellTotal_8_5
#print axioms cellTotal_11_7

end ColoredCarry
