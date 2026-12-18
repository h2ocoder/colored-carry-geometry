import ColoredCarry.Entropy
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Exact edge, vertex and total counts for the carry triangle (manuscript cor:count)

`Entropy.lean` counts, for a fixed reference edge, the Boolean choice lists
whose selected carry mass is divisible by the signed closing denominator.
This file completes the remaining obligations of manuscript `cor:count`:

* the Boolean choice lists are identified with subsets of the ordinal index
  set `{0, …, s-1}`, and the selected mass with the subset sum of the
  manuscript weights `h_i = 3^(s-1-i) * 2^(j_i)`;
* signed divisibility by `D` is identified with divisibility by `M = |D|`;
* the three open edges are assembled into one family, shown pairwise
  disjoint, and characterized intrinsically by "exactly two nonzero colors";
* the three vertices are counted;
* all integral returning points with a given binary itinerary are partitioned
  into vertex, edge and interior points.

Every count is a count of distinct integral starting points for a FIXED
marked binary itinerary. Nothing here counts primitive cycles, and nothing
asserts that any particular itinerary has a returning point. The positive
odd-count hypothesis `0 < colorMaskCount b` (the manuscript's `s > 0`) is
retained wherever it is needed; for `s = 0` the triangle degenerates.
-/

namespace ColoredCarry

open Finset

/-! ## Boolean choice lists versus subsets of ordinal indices -/

/-- The set of ordinal indices selected by a Boolean choice list. -/
def edgeChoiceSet (t : List Bool) : Finset ℕ :=
  (range t.length).filter (fun i => t.getD i false = true)

/-- The length-`n` Boolean choice list of a set of ordinal indices. -/
def edgeSetChoices (n : ℕ) (S : Finset ℕ) : List Bool :=
  (List.range n).map (fun i => decide (i ∈ S))

theorem edgeSetChoices_length (n : ℕ) (S : Finset ℕ) :
    (edgeSetChoices n S).length = n := by
  simp [edgeSetChoices]

theorem edgeChoiceSet_subset (t : List Bool) :
    edgeChoiceSet t ⊆ range t.length :=
  filter_subset _ _

theorem edgeSetChoices_edgeChoiceSet (t : List Bool) :
    edgeSetChoices t.length (edgeChoiceSet t) = t := by
  apply List.ext_getElem
  · simp [edgeSetChoices]
  · intro i h₁ h₂
    simp only [edgeSetChoices, List.getElem_map, List.getElem_range, edgeChoiceSet,
      mem_filter, mem_range]
    have hg : t.getD i false = t[i] := by
      simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h₂]
    rw [hg]
    cases t[i] <;> simp [h₂]

theorem edgeChoiceSet_edgeSetChoices (n : ℕ) (S : Finset ℕ)
    (hS : S ⊆ range n) : edgeChoiceSet (edgeSetChoices n S) = S := by
  ext i
  simp only [edgeChoiceSet, mem_filter, mem_range, edgeSetChoices_length]
  constructor
  · rintro ⟨hi, hg⟩
    have he : (edgeSetChoices n S).getD i false = decide (i ∈ S) := by
      simp [edgeSetChoices, List.getD_eq_getElem?_getD, hi]
    rw [he] at hg
    simpa using hg
  · intro hi
    have hn : i < n := mem_range.mp (hS hi)
    refine ⟨hn, ?_⟩
    simp [edgeSetChoices, List.getD_eq_getElem?_getD, hn, hi]

/-- The selected sum is the indicator-weighted sum over all ordinal indices. -/
theorem edgeSelectedSum_eq_range (ws : List ℤ) (t : List Bool)
    (h : t.length = ws.length) :
    edgeSelectedSum ws t =
      ∑ i ∈ range ws.length, if t.getD i false = true then ws.getD i 0 else 0 := by
  induction ws generalizing t with
  | nil => simp [edgeSelectedSum]
  | cons a as ih =>
    cases t with
    | nil => simp at h
    | cons q t =>
      have ht : t.length = as.length := by simpa using h
      rw [List.length_cons, sum_range_succ', edgeSelectedSum, ih t ht]
      simp [add_comm]

/-- The selected sum of a correctly sized choice list is the subset sum
over its index set. -/
theorem edgeSelectedSum_eq_subsetSum (ws : List ℤ) (t : List Bool)
    (h : t.length = ws.length) :
    edgeSelectedSum ws t = ∑ i ∈ edgeChoiceSet t, ws.getD i 0 := by
  rw [edgeSelectedSum_eq_range ws t h, edgeChoiceSet, h, sum_filter]

/-- Residue-filtered Boolean lists of length `n` are in bijection with
residue-filtered subsets of `{0, …, n-1}`. -/
theorem edgeBoolWords_filter_card (ws : List ℤ) (d : ℤ) :
    ((edgeBoolWordsOfLength ws.length).filter
        (fun t => d ∣ edgeSelectedSum ws t)).card =
      ((range ws.length).powerset.filter
        (fun S => d ∣ ∑ i ∈ S, ws.getD i 0)).card := by
  apply card_nbij' edgeChoiceSet (edgeSetChoices ws.length)
  · intro t ht
    have ht' := mem_filter.mp (mem_coe.mp ht)
    have hl := (mem_edgeBoolWordsOfLength_iff _ t).mp ht'.1
    refine mem_coe.mpr (mem_filter.mpr ⟨mem_powerset.mpr ?_, ?_⟩)
    · rw [← hl]
      exact edgeChoiceSet_subset t
    · rw [← edgeSelectedSum_eq_subsetSum ws t hl]
      exact ht'.2
  · intro S hS
    have hS' := mem_filter.mp (mem_coe.mp hS)
    have hsub := mem_powerset.mp hS'.1
    have hl := edgeSetChoices_length ws.length S
    refine mem_coe.mpr (mem_filter.mpr
      ⟨(mem_edgeBoolWordsOfLength_iff _ _).mpr hl, ?_⟩)
    rw [edgeSelectedSum_eq_subsetSum ws _ hl, edgeChoiceSet_edgeSetChoices _ _ hsub]
    exact hS'.2
  · intro t ht
    have hl := (mem_edgeBoolWordsOfLength_iff _ t).mp (mem_filter.mp (mem_coe.mp ht)).1
    rw [← hl]
    exact edgeSetChoices_edgeChoiceSet t
  · intro S hS
    exact edgeChoiceSet_edgeSetChoices _ _
      (mem_powerset.mp (mem_filter.mp (mem_coe.mp hS)).1)

#print axioms edgeSelectedSum_eq_subsetSum
#print axioms edgeBoolWords_filter_card


/-! ## The manuscript weights `h_i = 3^(s-1-i) * 2^(j_i)` (eq:weights)

`maskPositions j b` lists, in increasing order and with offset `j`, the
binary positions of the nonzero symbols of an itinerary `b`. -/

def maskPositions (j : ℕ) : List Bool → List ℕ
  | [] => []
  | false :: b => maskPositions (j+1) b
  | true :: b => j :: maskPositions (j+1) b

theorem maskPositions_length (b : List Bool) (j : ℕ) :
    (maskPositions j b).length = colorMaskCount b := by
  induction b generalizing j with
  | nil => rfl
  | cons p b ih => cases p <;> simp [maskPositions, colorMaskCount, ih]

/-- The listed positions are exactly the (offset) indices of `true` entries. -/
theorem mem_maskPositions_iff (b : List Bool) (j p : ℕ) :
    p ∈ maskPositions j b ↔ ∃ i : ℕ, p = j + i ∧ b[i]? = some true := by
  induction b generalizing j with
  | nil => simp [maskPositions]
  | cons q b ih =>
    cases q with
    | false =>
      rw [maskPositions, ih]
      constructor
      · rintro ⟨i, hp, hb⟩
        exact ⟨i+1, by omega, by simpa using hb⟩
      · rintro ⟨i, hp, hb⟩
        cases i with
        | zero => simp at hb
        | succ i => exact ⟨i, by omega, by simpa using hb⟩
    | true =>
      rw [maskPositions, List.mem_cons, ih]
      constructor
      · rintro (rfl | ⟨i, hp, hb⟩)
        · exact ⟨0, rfl, rfl⟩
        · exact ⟨i+1, by omega, by simpa using hb⟩
      · rintro ⟨i, hp, hb⟩
        cases i with
        | zero => exact Or.inl hp
        | succ i => exact Or.inr ⟨i, by omega, by simpa using hb⟩

theorem maskPositions_ge (b : List Bool) (j p : ℕ)
    (hp : p ∈ maskPositions j b) : j ≤ p := by
  obtain ⟨i, rfl, _⟩ := (mem_maskPositions_iff b j p).mp hp
  omega

/-- The positions are strictly increasing: `j_0 < j_1 < … < j_(s-1)`. -/
theorem maskPositions_sorted (b : List Bool) (j : ℕ) :
    (maskPositions j b).Pairwise (· < ·) := by
  induction b generalizing j with
  | nil => simp [maskPositions]
  | cons q b ih =>
    cases q with
    | false => exact ih (j+1)
    | true =>
      rw [maskPositions, List.pairwise_cons]
      refine ⟨fun p hp => ?_, ih (j+1)⟩
      have := maskPositions_ge b (j+1) p hp
      omega

/-- Entrywise form of the ordered weight list: the `i`-th weight is
`2^(j_i) * 3^(s-1-i)`. -/
theorem edgeMaskWeights_getElem? (b : List Bool) (j i : ℕ) :
    (edgeMaskWeights j b)[i]? =
      ((maskPositions j b)[i]?).map
        (fun p => (2 : ℤ)^p * (3 : ℤ)^(colorMaskCount b - 1 - i)) := by
  induction b generalizing j i with
  | nil => simp [edgeMaskWeights, maskPositions]
  | cons q b ih =>
    cases q with
    | false =>
      rw [edgeMaskWeights, maskPositions, ih]
      simp [colorMaskCount]
    | true =>
      cases i with
      | zero => simp [edgeMaskWeights, maskPositions, colorMaskCount]
      | succ i =>
        rw [edgeMaskWeights, maskPositions, List.getElem?_cons_succ,
          List.getElem?_cons_succ, ih]
        have he : colorMaskCount (true :: b) - 1 - (i+1) = colorMaskCount b - 1 - i := by
          simp [colorMaskCount]
          omega
        rw [he]

/-- The manuscript weight attached to the `i`-th nonzero symbol. -/
def maskWeight (b : List Bool) (i : ℕ) : ℤ :=
  (2 : ℤ)^((maskPositions 0 b).getD i 0) * (3 : ℤ)^(colorMaskCount b - 1 - i)

theorem edgeMaskWeights_getD (b : List Bool) (i : ℕ)
    (hi : i < colorMaskCount b) :
    (edgeMaskWeights 0 b).getD i 0 = maskWeight b i := by
  have hl : i < (maskPositions 0 b).length := by
    rw [maskPositions_length]; exact hi
  rw [List.getD_eq_getElem?_getD, edgeMaskWeights_getElem?, maskWeight,
    List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hl]
  simp

theorem maskWeight_pos (b : List Bool) (i : ℕ) : 0 < maskWeight b i := by
  unfold maskWeight
  positivity

/-- The closing denominator `D = 2^k - 3^s` of a binary itinerary. -/
def maskDenom (b : List Bool) : ℤ :=
  (2 : ℤ)^b.length - (3 : ℤ)^colorMaskCount b

/-- The total weight `H = h_0 + … + h_(s-1)` of a binary itinerary. -/
def maskTotal (b : List Bool) : ℤ :=
  ∑ i ∈ range (colorMaskCount b), maskWeight b i

theorem colorDenom_eq_maskDenom (v : List CarryColor) :
    colorDenom v = maskDenom (colorBinaryMask v) := by
  have hl : (colorBinaryMask v).length = v.length := by simp [colorBinaryMask]
  rw [colorDenom, maskDenom, colorScale_eq, colorMaskCount_binary, hl]

private theorem list_sum_eq_range (ws : List ℤ) :
    ws.sum = ∑ i ∈ range ws.length, ws.getD i 0 := by
  induction ws with
  | nil => simp
  | cons a as ih =>
    rw [List.length_cons, sum_range_succ', List.sum_cons, ih]
    simp [add_comm]

private theorem edgeMaskWeights_sum (w : List CarryColor) (j : ℕ) :
    (edgeMaskWeights j (colorBinaryMask w)).sum = (2 : ℤ)^j * colorWeightSum w := by
  induction w generalizing j with
  | nil => simp [colorBinaryMask, edgeMaskWeights, colorWeightSum]
  | cons c w ih =>
    have hm : colorBinaryMask (c :: w) =
        decide (c ≠ CarryColor.zero) :: colorBinaryMask w := rfl
    have hs : colorScale w = (3 : ℤ)^colorMaskCount (colorBinaryMask w) := by
      rw [colorScale_eq, colorMaskCount_binary]
    cases c <;>
      simp [hm, edgeMaskWeights, colorWeightSum, ih, hs, pow_succ] <;> ring

/-- The recursive total `colorWeightSum` is the manuscript `H`. -/
theorem colorWeightSum_eq_maskTotal (v : List CarryColor) :
    colorWeightSum v = maskTotal (colorBinaryMask v) := by
  have h := edgeMaskWeights_sum v 0
  rw [list_sum_eq_range, edgeMaskWeights_length] at h
  simp only [pow_zero, one_mul] at h
  rw [← h, maskTotal]
  exact sum_congr rfl (fun i hi => edgeMaskWeights_getD _ i (mem_range.mp hi))

/-- The zero-residue subsets of manuscript cor:count, with modulus `M = |D|`. -/
def maskZeroSubsets (b : List Bool) : Finset (Finset ℕ) :=
  (range (colorMaskCount b)).powerset.filter
    (fun S => ((maskDenom b).natAbs : ℤ) ∣ ∑ i ∈ S, maskWeight b i)

/-- `Z_w` of manuscript cor:count. -/
def maskZeroCount (b : List Bool) : ℕ := (maskZeroSubsets b).card

theorem mem_maskZeroSubsets_iff (b : List Bool) (S : Finset ℕ) :
    S ∈ maskZeroSubsets b ↔
      S ⊆ range (colorMaskCount b) ∧
        (∑ i ∈ S, maskWeight b i) % ((maskDenom b).natAbs : ℤ) = 0 := by
  rw [maskZeroSubsets, mem_filter, mem_powerset, Int.dvd_iff_emod_eq_zero]

/-- The Boolean zero-residue family of `Entropy.lean` has exactly `Z_w`
elements: the explicit ordinal-index subset correspondence. -/
theorem edgeZeroResidueChoices_card (v : List CarryColor) :
    (edgeZeroResidueChoices v).card = maskZeroCount (colorBinaryMask v) := by
  classical
  have hlen : (edgeMaskWeights 0 (colorBinaryMask v)).length =
      colorMaskCount (colorBinaryMask v) := edgeMaskWeights_length _ 0
  have h₁ : edgeZeroResidueChoices v =
      (edgeBoolWordsOfLength (edgeMaskWeights 0 (colorBinaryMask v)).length).filter
        (fun t => colorDenom v ∣
          edgeSelectedSum (edgeMaskWeights 0 (colorBinaryMask v)) t) := by
    ext t
    rw [mem_edgeZeroResidueChoices_iff_weighted, mem_filter,
      mem_edgeBoolWordsOfLength_iff, hlen]
  have h₂ : maskZeroSubsets (colorBinaryMask v) =
      (range (edgeMaskWeights 0 (colorBinaryMask v)).length).powerset.filter
        (fun S => colorDenom v ∣
          ∑ i ∈ S, (edgeMaskWeights 0 (colorBinaryMask v)).getD i 0) := by
    ext S
    rw [maskZeroSubsets, mem_filter, mem_filter, hlen, mem_powerset,
      Int.natAbs_dvd, colorDenom_eq_maskDenom]
    refine and_congr_right (fun hS => ?_)
    rw [sum_congr rfl (fun i hi =>
      edgeMaskWeights_getD _ i (mem_range.mp (hS hi)))]
  rw [maskZeroCount, h₁, h₂]
  exact edgeBoolWords_filter_card _ _

#print axioms mem_maskPositions_iff
#print axioms maskPositions_sorted
#print axioms edgeMaskWeights_getElem?
#print axioms colorWeightSum_eq_maskTotal
#print axioms mem_maskZeroSubsets_iff
#print axioms edgeZeroResidueChoices_card



/-! ## Arithmetic support classes

`colorSupportCount w` is the number of distinct nonzero colors occurring
in `w`.  For a word with at least one nonzero symbol it is 1, 2 or 3:
these are the arithmetic vertex, edge and interior classes. -/

/-- The set of nonzero colors occurring in a word. -/
def colorSupport (w : List CarryColor) : Finset CarryColor :=
  w.toFinset.erase CarryColor.zero

/-- The number of distinct nonzero colors occurring in a word. -/
def colorSupportCount (w : List CarryColor) : ℕ := (colorSupport w).card

theorem mem_colorSupport_iff (w : List CarryColor) (c : CarryColor) :
    c ∈ colorSupport w ↔ c ≠ CarryColor.zero ∧ c ∈ w := by
  simp [colorSupport]

theorem colorSupportCount_eq (w : List CarryColor) :
    colorSupportCount w =
      (if CarryColor.one ∈ w then 1 else 0) +
        (if CarryColor.omega ∈ w then 1 else 0) +
        (if CarryColor.omegaSq ∈ w then 1 else 0) := by
  classical
  have h : colorSupport w =
      ({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} :
        Finset CarryColor).filter (fun c => c ∈ w) := by
    ext c
    cases c <;> simp [colorSupport]
  rw [colorSupportCount, h, card_filter, sum_insert (by decide),
    sum_insert (by decide), sum_singleton]
  omega

theorem colorSupportCount_le_three (w : List CarryColor) :
    colorSupportCount w ≤ 3 := by
  rw [colorSupportCount_eq]
  split_ifs <;> omega

theorem colorOddCount_pos_iff (w : List CarryColor) :
    0 < colorOddCount w ↔ ∃ c ∈ w, c ≠ CarryColor.zero := by
  induction w with
  | nil => simp [colorOddCount]
  | cons c w ih =>
    cases c <;> simp [colorOddCount, ih]

theorem colorSupportCount_pos (w : List CarryColor) (h : 0 < colorOddCount w) :
    0 < colorSupportCount w := by
  obtain ⟨c, hc, hz⟩ := (colorOddCount_pos_iff w).mp h
  exact card_pos.mpr ⟨c, (mem_colorSupport_iff w c).mpr ⟨hz, hc⟩⟩

theorem colorFullSupport_iff (w : List CarryColor) :
    (∀ c : CarryColor, c ≠ CarryColor.zero → c ∈ w) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w := by
  constructor
  · intro h
    exact ⟨h _ (by decide), h _ (by decide), h _ (by decide)⟩
  · rintro ⟨h1, h2, h3⟩ c hc
    cases c with
    | zero => exact (hc rfl).elim
    | one => exact h1
    | omega => exact h2
    | omegaSq => exact h3

/-- Interior class: all three nonzero colors occur. -/
theorem colorSupportCount_eq_three_iff (w : List CarryColor) :
    colorSupportCount w = 3 ↔ ∀ c : CarryColor, c ≠ CarryColor.zero → c ∈ w := by
  rw [colorFullSupport_iff, colorSupportCount_eq]
  by_cases h1 : CarryColor.one ∈ w <;> by_cases h2 : CarryColor.omega ∈ w <;>
    by_cases h3 : CarryColor.omegaSq ∈ w <;> simp [h1, h2, h3]

/-- Edge class: exactly one nonzero color is missing. -/
theorem colorSupportCount_eq_two_iff (w : List CarryColor) :
    colorSupportCount w = 2 ↔
      (CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w) ∨
      (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.omega ∈ w) ∨
      (CarryColor.omega ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omegaSq ∈ w) := by
  rw [colorSupportCount_eq]
  by_cases h1 : CarryColor.one ∈ w <;> by_cases h2 : CarryColor.omega ∈ w <;>
    by_cases h3 : CarryColor.omegaSq ∈ w <;> simp [h1, h2, h3]

/-- Vertex class: exactly one nonzero color occurs. -/
theorem colorSupportCount_eq_one_iff (w : List CarryColor) :
    colorSupportCount w = 1 ↔
      (CarryColor.one ∈ w ∧ CarryColor.omega ∉ w ∧ CarryColor.omegaSq ∉ w) ∨
      (CarryColor.omega ∈ w ∧ CarryColor.one ∉ w ∧ CarryColor.omegaSq ∉ w) ∨
      (CarryColor.omegaSq ∈ w ∧ CarryColor.one ∉ w ∧ CarryColor.omega ∉ w) := by
  rw [colorSupportCount_eq]
  by_cases h1 : CarryColor.one ∈ w <;> by_cases h2 : CarryColor.omega ∈ w <;>
    by_cases h3 : CarryColor.omegaSq ∈ w <;> simp [h1, h2, h3]

#print axioms colorSupportCount_eq
#print axioms colorSupportCount_pos
#print axioms colorSupportCount_eq_three_iff
#print axioms colorSupportCount_eq_two_iff
#print axioms colorSupportCount_eq_one_iff


/-! ## All integral returning points with a prescribed binary itinerary -/

/-- All colored words with binary itinerary `b` admitting an integral
return.  No least-period condition is imposed. -/
noncomputable def integralReturnWords (b : List Bool) :
    Finset (List CarryColor) := by
  classical
  exact (colorWordsOfLength b.length).filter (fun w =>
    colorBinaryMask w = b ∧ (∃ x : Point, coloredFollows w x x))

theorem mem_integralReturnWords_iff (b : List Bool) (w : List CarryColor) :
    w ∈ integralReturnWords b ↔
      colorBinaryMask w = b ∧ (∃ x : Point, coloredFollows w x x) := by
  classical
  rw [integralReturnWords, mem_filter]
  constructor
  · exact fun h => h.2
  · intro h
    refine ⟨(mem_colorWordsOfLength_iff _ _).mpr ?_, h⟩
    have hl := congrArg List.length h.1
    simpa [colorBinaryMask] using hl

/-- Distinct marked words with the same binary itinerary return at
distinct points. -/
theorem colorReturnPoint_injOn (b : List Bool) :
    Set.InjOn colorReturnPoint (integralReturnWords b : Set (List CarryColor)) := by
  intro w hw z hz h
  obtain ⟨hmw, hrw⟩ := (mem_integralReturnWords_iff b w).mp (mem_coe.mp hw)
  obtain ⟨hmz, hrz⟩ := (mem_integralReturnWords_iff b z).mp (mem_coe.mp hz)
  have hm := hmw.trans hmz.symm
  have hl : w.length = z.length := by
    simpa [colorBinaryMask] using congrArg List.length hm
  have hf := colorReturnPoint_follows z hrz
  rw [← h] at hf
  exact colored_return_word_unique w z _ hl (colorScale_eq_of_mask_eq w z hm)
    (colorReturnPoint_follows w hrw) hf

/-- The integral points `x` with `F^k(x) = x` whose binary itinerary over
those `k` steps is `b`. -/
noncomputable def integralReturnPoints (b : List Bool) : Finset Point :=
  (integralReturnWords b).image colorReturnPoint

theorem mem_integralReturnPoints_iff (b : List Bool) (hb : b ≠ []) (x : Point) :
    x ∈ integralReturnPoints b ↔
      ∃ w : List CarryColor, colorBinaryMask w = b ∧ coloredFollows w x x := by
  rw [integralReturnPoints, mem_image]
  constructor
  · rintro ⟨w, hw, rfl⟩
    obtain ⟨hm, hr⟩ := (mem_integralReturnWords_iff b w).mp hw
    exact ⟨w, hm, colorReturnPoint_follows w hr⟩
  · rintro ⟨w, hm, hr⟩
    have hn : w ≠ [] := by
      rintro rfl
      exact hb (by simpa [colorBinaryMask] using hm.symm)
    exact ⟨w, (mem_integralReturnWords_iff b w).mpr ⟨hm, x, hr⟩,
      colored_return_unique w _ x hn (colorReturnPoint_follows w ⟨x, hr⟩) hr⟩

theorem integralReturnPoints_card_words (b : List Bool) :
    (integralReturnPoints b).card = (integralReturnWords b).card :=
  card_image_of_injOn (colorReturnPoint_injOn b)

/-- Returning words in a prescribed support class. -/
noncomputable def returnWordsWithSupport (b : List Bool) (n : ℕ) :
    Finset (List CarryColor) :=
  (integralReturnWords b).filter (fun w => colorSupportCount w = n)

/-- Returning points in a prescribed support class
(1 = vertex, 2 = open edge, 3 = interior). -/
noncomputable def returnPointsWithSupport (b : List Bool) (n : ℕ) : Finset Point :=
  (returnWordsWithSupport b n).image colorReturnPoint

theorem mem_returnWordsWithSupport_iff (b : List Bool) (n : ℕ)
    (w : List CarryColor) :
    w ∈ returnWordsWithSupport b n ↔
      colorBinaryMask w = b ∧ colorSupportCount w = n ∧
        (∃ x : Point, coloredFollows w x x) := by
  rw [returnWordsWithSupport, mem_filter, mem_integralReturnWords_iff]
  tauto

theorem mem_returnPointsWithSupport_iff (b : List Bool) (hb : b ≠ []) (n : ℕ)
    (x : Point) :
    x ∈ returnPointsWithSupport b n ↔
      ∃ w : List CarryColor, colorBinaryMask w = b ∧
        colorSupportCount w = n ∧ coloredFollows w x x := by
  rw [returnPointsWithSupport, mem_image]
  constructor
  · rintro ⟨w, hw, rfl⟩
    obtain ⟨hm, hn, hr⟩ := (mem_returnWordsWithSupport_iff b n w).mp hw
    exact ⟨w, hm, hn, colorReturnPoint_follows w hr⟩
  · rintro ⟨w, hm, hc, hr⟩
    have hn : w ≠ [] := by
      rintro rfl
      exact hb (by simpa [colorBinaryMask] using hm.symm)
    exact ⟨w, (mem_returnWordsWithSupport_iff b n w).mpr ⟨hm, hc, x, hr⟩,
      colored_return_unique w _ x hn (colorReturnPoint_follows w ⟨x, hr⟩) hr⟩

theorem returnPointsWithSupport_card (b : List Bool) (n : ℕ) :
    (returnPointsWithSupport b n).card = (returnWordsWithSupport b n).card :=
  card_image_of_injOn ((colorReturnPoint_injOn b).mono
    (coe_subset.mpr (filter_subset _ _)))

/-- Different support classes contain different points. -/
theorem returnPointsWithSupport_disjoint (b : List Bool) (m n : ℕ) (h : m ≠ n) :
    Disjoint (returnPointsWithSupport b m) (returnPointsWithSupport b n) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨w, hw, rfl⟩ := mem_image.mp hx
  obtain ⟨z, hz, hzw⟩ := mem_image.mp hy
  have hw' := mem_filter.mp hw
  have hz' := mem_filter.mp hz
  have he : z = w := colorReturnPoint_injOn b (mem_coe.mpr hz'.1)
    (mem_coe.mpr hw'.1) hzw
  rw [he] at hz'
  exact h (hw'.2.symm.trans hz'.2)

/-- Every returning point of a nondegenerate itinerary is a vertex, an
open-edge point or an interior point. -/
theorem integralReturnPoints_eq_union (b : List Bool) (hs : 0 < colorMaskCount b) :
    integralReturnPoints b =
      returnPointsWithSupport b 1 ∪ returnPointsWithSupport b 2 ∪
        returnPointsWithSupport b 3 := by
  ext x
  simp only [integralReturnPoints, returnPointsWithSupport, returnWordsWithSupport,
    mem_union, mem_image, mem_filter]
  constructor
  · rintro ⟨w, hw, rfl⟩
    have hm := ((mem_integralReturnWords_iff b w).mp hw).1
    have hpos : 0 < colorSupportCount w :=
      colorSupportCount_pos w (by rw [← colorMaskCount_binary, hm]; exact hs)
    have hle := colorSupportCount_le_three w
    have hc : colorSupportCount w = 1 ∨ colorSupportCount w = 2 ∨
        colorSupportCount w = 3 := by omega
    rcases hc with h | h | h
    · exact Or.inl (Or.inl ⟨w, ⟨hw, h⟩, rfl⟩)
    · exact Or.inl (Or.inr ⟨w, ⟨hw, h⟩, rfl⟩)
    · exact Or.inr ⟨w, ⟨hw, h⟩, rfl⟩
  · rintro ((⟨w, ⟨hw, _⟩, rfl⟩ | ⟨w, ⟨hw, _⟩, rfl⟩) | ⟨w, ⟨hw, _⟩, rfl⟩) <;>
      exact ⟨w, hw, rfl⟩

theorem integralReturnPoints_card_classes (b : List Bool)
    (hs : 0 < colorMaskCount b) :
    (integralReturnPoints b).card =
      (returnPointsWithSupport b 1).card + (returnPointsWithSupport b 2).card +
        (returnPointsWithSupport b 3).card := by
  rw [integralReturnPoints_eq_union b hs, card_union_of_disjoint,
    card_union_of_disjoint]
  · exact returnPointsWithSupport_disjoint b 1 2 (by decide)
  · rw [disjoint_union_left]
    exact ⟨returnPointsWithSupport_disjoint b 1 3 (by decide),
      returnPointsWithSupport_disjoint b 2 3 (by decide)⟩

/-- The interior class is the family already counted in `Entropy.lean`. -/
theorem returnWordsWithSupport_three (b : List Bool) :
    returnWordsWithSupport b 3 = integralInteriorWords b := by
  ext w
  rw [mem_returnWordsWithSupport_iff, mem_integralInteriorWords_iff,
    colorSupportCount_eq_three_iff]

theorem returnPointsWithSupport_three (b : List Bool) :
    returnPointsWithSupport b 3 = integralInteriorPoints b := by
  rw [returnPointsWithSupport, returnWordsWithSupport_three, integralInteriorPoints]

#print axioms colorReturnPoint_injOn
#print axioms mem_integralReturnPoints_iff
#print axioms mem_returnPointsWithSupport_iff
#print axioms returnPointsWithSupport_disjoint
#print axioms integralReturnPoints_eq_union
#print axioms integralReturnPoints_card_classes
#print axioms returnPointsWithSupport_three



/-! ## Vertices: monochromatic words -/

/-- The word with itinerary `b` all of whose nonzero symbols equal `c`. -/
def colorMonoWord (c : CarryColor) (b : List Bool) : List CarryColor :=
  b.map (fun p => if p then c else CarryColor.zero)

theorem colorMonoWord_mask (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (b : List Bool) : colorBinaryMask (colorMonoWord c b) = b := by
  induction b with
  | nil => rfl
  | cons p b ih =>
    have h : colorBinaryMask (colorMonoWord c (p :: b)) =
        decide ((if p then c else CarryColor.zero) ≠ CarryColor.zero) ::
          colorBinaryMask (colorMonoWord c b) := rfl
    rw [h, ih]
    cases p <;> simp [hc]

theorem colorMonoWord_mem (c d : CarryColor) (b : List Bool)
    (h : d ∈ colorMonoWord c b) : d = CarryColor.zero ∨ d = c := by
  obtain ⟨p, _, rfl⟩ := List.mem_map.mp h
  cases p <;> simp

theorem colorMonoWord_self_mem (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (b : List Bool) (hs : 0 < colorMaskCount b) : c ∈ colorMonoWord c b := by
  have h0 : 0 < colorOddCount (colorMonoWord c b) := by
    rw [← colorMaskCount_binary, colorMonoWord_mask c hc b]
    exact hs
  obtain ⟨d, hd, hz⟩ := (colorOddCount_pos_iff _).mp h0
  rcases colorMonoWord_mem c d b hd with h | h
  · exact (hz h).elim
  · exact h ▸ hd

theorem colorMonoWord_injective (c d : CarryColor) (hc : c ≠ CarryColor.zero)
    (b : List Bool) (hs : 0 < colorMaskCount b)
    (h : colorMonoWord c b = colorMonoWord d b) : c = d := by
  have hm := colorMonoWord_self_mem c hc b hs
  rw [h] at hm
  rcases colorMonoWord_mem d c b hm with h' | h'
  · exact (hc h').elim
  · exact h'

/-- A word using a single nonzero color is the monochromatic word of its
own itinerary. -/
theorem eq_colorMonoWord (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (w : List CarryColor) (h : ∀ d ∈ w, d = CarryColor.zero ∨ d = c) :
    w = colorMonoWord c (colorBinaryMask w) := by
  induction w with
  | nil => rfl
  | cons d w ih =>
    have hw := ih (fun e he => h e (List.mem_cons_of_mem _ he))
    have hd := h d (by simp)
    change d :: w = (if decide (d ≠ CarryColor.zero) then c else CarryColor.zero) ::
      colorMonoWord c (colorBinaryMask w)
    rw [← hw]
    rcases hd with rfl | rfl
    · simp
    · simp [hc]

theorem colorSupportCount_eq_one_iff_mono (w : List CarryColor)
    (h0 : 0 < colorOddCount w) :
    colorSupportCount w = 1 ↔
      ∃ c : CarryColor, c ≠ CarryColor.zero ∧
        w = colorMonoWord c (colorBinaryMask w) := by
  constructor
  · intro h
    rcases (colorSupportCount_eq_one_iff w).mp h with
      ⟨_, h2, h3⟩ | ⟨_, h1, h3⟩ | ⟨_, h1, h2⟩
    · refine ⟨.one, by decide, eq_colorMonoWord _ (by decide) w ?_⟩
      intro d hd
      cases d <;> simp_all
    · refine ⟨.omega, by decide, eq_colorMonoWord _ (by decide) w ?_⟩
      intro d hd
      cases d <;> simp_all
    · refine ⟨.omegaSq, by decide, eq_colorMonoWord _ (by decide) w ?_⟩
      intro d hd
      cases d <;> simp_all
  · rintro ⟨c, hc, hw⟩
    have hs : 0 < colorMaskCount (colorBinaryMask w) := by
      rw [colorMaskCount_binary]; exact h0
    have hself := colorMonoWord_self_mem c hc (colorBinaryMask w) hs
    rw [← hw] at hself
    have hother : ∀ d : CarryColor, d ≠ CarryColor.zero → d ≠ c → d ∉ w := by
      intro d hd hdc hmem
      rw [hw] at hmem
      rcases colorMonoWord_mem c d _ hmem with h | h
      · exact hd h
      · exact hdc h
    rw [colorSupportCount_eq_one_iff]
    cases c with
    | zero => exact (hc rfl).elim
    | one =>
      exact Or.inl ⟨hself, hother _ (by decide) (by decide),
        hother _ (by decide) (by decide)⟩
    | omega =>
      exact Or.inr (Or.inl ⟨hself, hother _ (by decide) (by decide),
        hother _ (by decide) (by decide)⟩)
    | omegaSq =>
      exact Or.inr (Or.inr ⟨hself, hother _ (by decide) (by decide),
        hother _ (by decide) (by decide)⟩)

/-- Masses of a monochromatic word: the whole weight `H` sits on its color. -/
theorem colorMonoWord_mass (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (b : List Bool) (d : CarryColor) (hd : d ≠ CarryColor.zero) :
    colorMass d (colorMonoWord c b) = if d = c then maskTotal b else 0 := by
  have habs : ∀ e : CarryColor, e ≠ CarryColor.zero → e ≠ c →
      colorMass e (colorMonoWord c b) = 0 := by
    intro e he hec
    apply (colorMass_zero_iff e _).mpr
    intro hmem
    rcases colorMonoWord_mem c e b hmem with h | h
    · exact he h
    · exact hec h
  have ht := colorMass_total (colorMonoWord c b)
  rw [colorWeightSum_eq_maskTotal, colorMonoWord_mask c hc b] at ht
  by_cases hdc : d = c
  · subst hdc
    simp only [↓reduceIte]
    cases d with
    | zero => exact (hc rfl).elim
    | one =>
      rw [habs .omega (by decide) (by decide),
        habs .omegaSq (by decide) (by decide)] at ht
      omega
    | omega =>
      rw [habs .one (by decide) (by decide),
        habs .omegaSq (by decide) (by decide)] at ht
      omega
    | omegaSq =>
      rw [habs .one (by decide) (by decide),
        habs .omega (by decide) (by decide)] at ht
      omega
  · simp only [hdc, ↓reduceIte]
    exact habs d hd hdc

/-- Exact closing equations of a monochromatic word. -/
theorem colorMonoWord_return_iff (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (b : List Bool) (x : Point) :
    coloredFollows (colorMonoWord c b) x x ↔
      maskDenom b * x.1 =
        (if CarryColor.one = c then maskTotal b else 0) -
          (if CarryColor.omegaSq = c then maskTotal b else 0) ∧
      maskDenom b * x.2 =
        (if CarryColor.omega = c then maskTotal b else 0) -
          (if CarryColor.omegaSq = c then maskTotal b else 0) := by
  rw [colored_return_iff, (colorCarry_partition _).1, (colorCarry_partition _).2,
    colorDenom_eq_maskDenom, colorMonoWord_mask c hc b,
    colorMonoWord_mass c hc b .one (by decide),
    colorMonoWord_mass c hc b .omega (by decide),
    colorMonoWord_mass c hc b .omegaSq (by decide)]

theorem colorMonoWord_exists_return_iff (c : CarryColor)
    (hc : c ≠ CarryColor.zero) (b : List Bool) :
    (∃ x : Point, coloredFollows (colorMonoWord c b) x x) ↔
      maskDenom b ∣ maskTotal b := by
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨h1, h2⟩ := (colorMonoWord_return_iff c hc b x).mp hx
    cases c with
    | zero => exact (hc rfl).elim
    | one => exact ⟨x.1, by simpa using h1.symm⟩
    | omega => exact ⟨x.2, by simpa using h2.symm⟩
    | omegaSq =>
      refine ⟨-x.1, ?_⟩
      have h : maskDenom b * x.1 = -maskTotal b := by simpa using h1
      rw [mul_neg, h, neg_neg]
  · rintro ⟨m, hm⟩
    cases c with
    | zero => exact (hc rfl).elim
    | one =>
      exact ⟨(m, 0), (colorMonoWord_return_iff _ hc b _).mpr (by simp [hm])⟩
    | omega =>
      exact ⟨(0, m), (colorMonoWord_return_iff _ hc b _).mpr (by simp [hm])⟩
    | omegaSq =>
      exact ⟨(-m, -m), (colorMonoWord_return_iff _ hc b _).mpr (by simp [hm])⟩

theorem maskDenom_ne_zero (b : List Bool) (hb : b ≠ []) : maskDenom b ≠ 0 := by
  have h := colorDenom_ne_zero (colorMonoWord .one b)
    (by simpa [colorMonoWord] using hb)
  rwa [colorDenom_eq_maskDenom, colorMonoWord_mask _ (by decide)] at h

theorem mem_returnWordsWithSupport_one_iff (b : List Bool)
    (hs : 0 < colorMaskCount b) (w : List CarryColor) :
    w ∈ returnWordsWithSupport b 1 ↔
      maskDenom b ∣ maskTotal b ∧
        ∃ c : CarryColor, c ≠ CarryColor.zero ∧ w = colorMonoWord c b := by
  rw [mem_returnWordsWithSupport_iff]
  constructor
  · rintro ⟨hm, h1, hr⟩
    have h0 : 0 < colorOddCount w := by
      rw [← colorMaskCount_binary, hm]; exact hs
    obtain ⟨c, hc, hw⟩ := (colorSupportCount_eq_one_iff_mono w h0).mp h1
    rw [hm] at hw
    subst hw
    exact ⟨(colorMonoWord_exists_return_iff c hc b).mp hr, c, hc, rfl⟩
  · rintro ⟨hd, c, hc, rfl⟩
    have hm := colorMonoWord_mask c hc b
    have h0 : 0 < colorOddCount (colorMonoWord c b) := by
      rw [← colorMaskCount_binary, hm]; exact hs
    exact ⟨hm, (colorSupportCount_eq_one_iff_mono _ h0).mpr ⟨c, hc, by rw [hm]⟩,
      (colorMonoWord_exists_return_iff c hc b).mpr hd⟩

/-- Marked vertex count of manuscript cor:count (signed denominator). -/
theorem returnWordsWithSupport_one_card (b : List Bool)
    (hs : 0 < colorMaskCount b) :
    (returnWordsWithSupport b 1).card =
      if maskDenom b ∣ maskTotal b then 3 else 0 := by
  split_ifs with hd
  · apply card_eq_three.mpr
    refine ⟨colorMonoWord .one b, colorMonoWord .omega b, colorMonoWord .omegaSq b,
      ?_, ?_, ?_, ?_⟩
    · intro h
      exact absurd (colorMonoWord_injective _ _ (by decide) b hs h) (by decide)
    · intro h
      exact absurd (colorMonoWord_injective _ _ (by decide) b hs h) (by decide)
    · intro h
      exact absurd (colorMonoWord_injective _ _ (by decide) b hs h) (by decide)
    · ext w
      rw [mem_returnWordsWithSupport_one_iff b hs, mem_insert, mem_insert,
        mem_singleton]
      constructor
      · rintro ⟨_, c, hc, rfl⟩
        cases c with
        | zero => exact (hc rfl).elim
        | one => exact Or.inl rfl
        | omega => exact Or.inr (Or.inl rfl)
        | omegaSq => exact Or.inr (Or.inr rfl)
      · rintro (rfl | rfl | rfl)
        · exact ⟨hd, _, by decide, rfl⟩
        · exact ⟨hd, _, by decide, rfl⟩
        · exact ⟨hd, _, by decide, rfl⟩
  · rw [card_eq_zero]
    ext w
    simp [mem_returnWordsWithSupport_one_iff b hs, hd]

/-- The integral vertices are exactly `m`, `m ω`, `m ω²` with `H = D m`
(in coordinates `(m,0)`, `(0,m)`, `(-m,-m)`). -/
theorem mem_returnPointsWithSupport_one_iff (b : List Bool)
    (hs : 0 < colorMaskCount b) (x : Point) :
    x ∈ returnPointsWithSupport b 1 ↔
      ∃ m : ℤ, maskTotal b = maskDenom b * m ∧
        (x = (m, 0) ∨ x = (0, m) ∨ x = (-m, -m)) := by
  have hb : b ≠ [] := by
    rintro rfl
    simp [colorMaskCount] at hs
  have hD := maskDenom_ne_zero b hb
  rw [mem_returnPointsWithSupport_iff b hb]
  constructor
  · rintro ⟨w, hm, h1, hr⟩
    have h0 : 0 < colorOddCount w := by
      rw [← colorMaskCount_binary, hm]; exact hs
    obtain ⟨c, hc, hw⟩ := (colorSupportCount_eq_one_iff_mono w h0).mp h1
    rw [hm] at hw
    subst hw
    obtain ⟨e1, e2⟩ := (colorMonoWord_return_iff c hc b x).mp hr
    cases c with
    | zero => exact (hc rfl).elim
    | one =>
      have e1' : maskDenom b * x.1 = maskTotal b := by simpa using e1
      have e2' : maskDenom b * x.2 = 0 := by simpa using e2
      have hx2 : x.2 = 0 := by
        rcases mul_eq_zero.mp e2' with h | h
        · exact (hD h).elim
        · exact h
      exact ⟨x.1, e1'.symm, Or.inl (Prod.ext rfl hx2)⟩
    | omega =>
      have e1' : maskDenom b * x.1 = 0 := by simpa using e1
      have e2' : maskDenom b * x.2 = maskTotal b := by simpa using e2
      have hx1 : x.1 = 0 := by
        rcases mul_eq_zero.mp e1' with h | h
        · exact (hD h).elim
        · exact h
      exact ⟨x.2, e2'.symm, Or.inr (Or.inl (Prod.ext hx1 rfl))⟩
    | omegaSq =>
      have e1' : maskDenom b * x.1 = -maskTotal b := by simpa using e1
      have e2' : maskDenom b * x.2 = -maskTotal b := by simpa using e2
      have hx : x.2 = x.1 := mul_left_cancel₀ hD (e2'.trans e1'.symm)
      refine ⟨-x.1, by rw [mul_neg, e1', neg_neg], Or.inr (Or.inr ?_)⟩
      exact Prod.ext (by simp) (by simp [hx])
  · rintro ⟨m, hm, rfl | rfl | rfl⟩
    · refine ⟨colorMonoWord .one b, colorMonoWord_mask _ (by decide) b, ?_, ?_⟩
      · have h0 : 0 < colorOddCount (colorMonoWord .one b) := by
          rw [← colorMaskCount_binary, colorMonoWord_mask _ (by decide) b]; exact hs
        exact (colorSupportCount_eq_one_iff_mono _ h0).mpr
          ⟨.one, by decide, by rw [colorMonoWord_mask _ (by decide) b]⟩
      · exact (colorMonoWord_return_iff _ (by decide) b _).mpr (by simp [hm])
    · refine ⟨colorMonoWord .omega b, colorMonoWord_mask _ (by decide) b, ?_, ?_⟩
      · have h0 : 0 < colorOddCount (colorMonoWord .omega b) := by
          rw [← colorMaskCount_binary, colorMonoWord_mask _ (by decide) b]; exact hs
        exact (colorSupportCount_eq_one_iff_mono _ h0).mpr
          ⟨.omega, by decide, by rw [colorMonoWord_mask _ (by decide) b]⟩
      · exact (colorMonoWord_return_iff _ (by decide) b _).mpr (by simp [hm])
    · refine ⟨colorMonoWord .omegaSq b, colorMonoWord_mask _ (by decide) b, ?_, ?_⟩
      · have h0 : 0 < colorOddCount (colorMonoWord .omegaSq b) := by
          rw [← colorMaskCount_binary, colorMonoWord_mask _ (by decide) b]; exact hs
        exact (colorSupportCount_eq_one_iff_mono _ h0).mpr
          ⟨.omegaSq, by decide, by rw [colorMonoWord_mask _ (by decide) b]⟩
      · exact (colorMonoWord_return_iff _ (by decide) b _).mpr (by simp [hm])

#print axioms colorMonoWord_mask
#print axioms eq_colorMonoWord
#print axioms colorSupportCount_eq_one_iff_mono
#print axioms colorMonoWord_return_iff
#print axioms colorMonoWord_exists_return_iff
#print axioms returnWordsWithSupport_one_card
#print axioms mem_returnPointsWithSupport_one_iff



/-! ## Edges: the three relabeled copies of the reference edge -/

/-- Marked-word version of `integralRelabeledEdgePoints_disjoint`. -/
theorem integralRelabeledEdgeWords_disjoint (v : List CarryColor)
    (e f : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (hf : f .zero = .zero)
    (hc : e CarryColor.omegaSq = f CarryColor.one ∨
      e CarryColor.omegaSq = f CarryColor.omega) :
    Disjoint (integralRelabeledEdgeWords v e) (integralRelabeledEdgeWords v f) := by
  apply disjoint_left.mpr
  intro w hw hz
  obtain ⟨_, hg, _, _, _⟩ := (mem_integralRelabeledEdgeWords_iff v w e he).mp hw
  obtain ⟨_, _, h1, h2, _⟩ := (mem_integralRelabeledEdgeWords_iff v w f hf).mp hz
  rcases hc with hc | hc
  · exact hg (hc ▸ h1)
  · exact hg (hc ▸ h2)

/-- The edge on which `ω²` is missing (the reference edge). -/
abbrev edgePermA : CarryColor ≃ CarryColor := Equiv.refl CarryColor
/-- The edge on which `1` is missing. -/
abbrev edgePermB : CarryColor ≃ CarryColor :=
  Equiv.swap CarryColor.omegaSq CarryColor.one
/-- The edge on which `ω` is missing. -/
abbrev edgePermC : CarryColor ≃ CarryColor :=
  Equiv.swap CarryColor.omegaSq CarryColor.omega

/-- The open-edge class is exactly the union of the three relabeled
copies of the reference edge family of `Entropy.lean`. -/
theorem returnWordsWithSupport_two (b : List Bool) :
    returnWordsWithSupport b 2 =
      integralRelabeledEdgeWords (colorMonoWord .one b) edgePermA ∪
      integralRelabeledEdgeWords (colorMonoWord .one b) edgePermB ∪
      integralRelabeledEdgeWords (colorMonoWord .one b) edgePermC := by
  ext w
  have hv : colorBinaryMask (colorMonoWord .one b) = b :=
    colorMonoWord_mask _ (by decide) b
  have z1 : edgePermB CarryColor.zero = CarryColor.zero :=
    Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)
  have z2 : edgePermC CarryColor.zero = CarryColor.zero :=
    Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)
  have a1 : edgePermB CarryColor.omegaSq = CarryColor.one :=
    Equiv.swap_apply_left _ _
  have a2 : edgePermB CarryColor.one = CarryColor.omegaSq :=
    Equiv.swap_apply_right _ _
  have a3 : edgePermB CarryColor.omega = CarryColor.omega :=
    Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)
  have c1 : edgePermC CarryColor.omegaSq = CarryColor.omega :=
    Equiv.swap_apply_left _ _
  have c2 : edgePermC CarryColor.one = CarryColor.one :=
    Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)
  have c3 : edgePermC CarryColor.omega = CarryColor.omegaSq :=
    Equiv.swap_apply_right _ _
  have h0 := mem_integralRelabeledEdgeWords_iff (colorMonoWord .one b) w
    edgePermA rfl
  have h1 := mem_integralRelabeledEdgeWords_iff (colorMonoWord .one b) w
    edgePermB z1
  have h2 := mem_integralRelabeledEdgeWords_iff (colorMonoWord .one b) w
    edgePermC z2
  rw [hv] at h0 h1 h2
  rw [a1, a2, a3] at h1
  rw [c1, c2, c3] at h2
  rw [mem_union, mem_union, h0, h1, h2, mem_returnWordsWithSupport_iff,
    colorSupportCount_eq_two_iff]
  constructor
  · rintro ⟨hm, (⟨p, q, r⟩ | ⟨p, q, r⟩ | ⟨p, q, r⟩), hr⟩
    · exact Or.inl (Or.inl ⟨hm, p, q, r, hr⟩)
    · exact Or.inl (Or.inr ⟨hm, p, q, r, hr⟩)
    · exact Or.inr ⟨hm, p, q, r, hr⟩
  · rintro ((⟨hm, p, q, r, hr⟩ | ⟨hm, p, q, r, hr⟩) | ⟨hm, p, q, r, hr⟩)
    · exact ⟨hm, Or.inl ⟨p, q, r⟩, hr⟩
    · exact ⟨hm, Or.inr (Or.inl ⟨p, q, r⟩), hr⟩
    · exact ⟨hm, Or.inr (Or.inr ⟨p, q, r⟩), hr⟩

/-- Point-level form: the open-edge points are the union of the three
edge families. -/
theorem returnPointsWithSupport_two (b : List Bool) :
    returnPointsWithSupport b 2 =
      integralRelabeledEdgePoints (colorMonoWord .one b) edgePermA ∪
      integralRelabeledEdgePoints (colorMonoWord .one b) edgePermB ∪
      integralRelabeledEdgePoints (colorMonoWord .one b) edgePermC := by
  rw [returnPointsWithSupport, returnWordsWithSupport_two, image_union, image_union]
  rfl

theorem edgePermB_zero : edgePermB CarryColor.zero = CarryColor.zero :=
  Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)

theorem edgePermC_zero : edgePermC CarryColor.zero = CarryColor.zero :=
  Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)

private theorem edgePerm_AB :
    edgePermA CarryColor.omegaSq = edgePermB CarryColor.one :=
  (Equiv.swap_apply_right _ _).symm

private theorem edgePerm_AC :
    edgePermA CarryColor.omegaSq = edgePermC CarryColor.omega :=
  (Equiv.swap_apply_right _ _).symm

private theorem edgePerm_BC :
    edgePermB CarryColor.omegaSq = edgePermC CarryColor.one :=
  (Equiv.swap_apply_left _ _).trans
    (Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)).symm

/-- The three edge families are pairwise disjoint as sets of points. -/
theorem integralEdgePoints_pairwise_disjoint (b : List Bool) :
    Disjoint (integralRelabeledEdgePoints (colorMonoWord .one b) edgePermA)
      (integralRelabeledEdgePoints (colorMonoWord .one b) edgePermB) ∧
    Disjoint (integralRelabeledEdgePoints (colorMonoWord .one b) edgePermA)
      (integralRelabeledEdgePoints (colorMonoWord .one b) edgePermC) ∧
    Disjoint (integralRelabeledEdgePoints (colorMonoWord .one b) edgePermB)
      (integralRelabeledEdgePoints (colorMonoWord .one b) edgePermC) :=
  ⟨integralRelabeledEdgePoints_disjoint _ _ _ rfl edgePermB_zero (Or.inl edgePerm_AB),
   integralRelabeledEdgePoints_disjoint _ _ _ rfl edgePermC_zero (Or.inr edgePerm_AC),
   integralRelabeledEdgePoints_disjoint _ _ _ edgePermB_zero edgePermC_zero
    (Or.inl edgePerm_BC)⟩

/-- Marked open-edge count (signed denominator). -/
theorem returnWordsWithSupport_two_card (b : List Bool)
    (hs : 0 < colorMaskCount b) :
    (returnWordsWithSupport b 2).card =
      if maskDenom b ∣ maskTotal b then 3 * (maskZeroCount b - 2) else 0 := by
  have hv : colorBinaryMask (colorMonoWord .one b) = b :=
    colorMonoWord_mask _ (by decide) b
  have hs' : 0 < colorMaskCount (colorBinaryMask (colorMonoWord .one b)) := by
    rw [hv]; exact hs
  have hcard : ∀ e : CarryColor ≃ CarryColor,
      (integralRelabeledEdgeWords (colorMonoWord .one b) e).card =
        if maskDenom b ∣ maskTotal b then maskZeroCount b - 2 else 0 := by
    intro e
    rw [integralRelabeledEdgeWords_card_zeroResidue _ e hs',
      colorDenom_eq_maskDenom, colorWeightSum_eq_maskTotal,
      edgeZeroResidueChoices_card, hv]
  rw [returnWordsWithSupport_two, card_union_of_disjoint, card_union_of_disjoint,
    hcard, hcard, hcard]
  · split_ifs <;> omega
  · exact integralRelabeledEdgeWords_disjoint _ _ _ rfl edgePermB_zero
      (Or.inl edgePerm_AB)
  · rw [disjoint_union_left]
    exact ⟨integralRelabeledEdgeWords_disjoint _ _ _ rfl edgePermC_zero
        (Or.inr edgePerm_AC),
      integralRelabeledEdgeWords_disjoint _ _ _ edgePermB_zero edgePermC_zero
        (Or.inl edgePerm_BC)⟩

#print axioms returnWordsWithSupport_two
#print axioms returnPointsWithSupport_two
#print axioms integralEdgePoints_pairwise_disjoint
#print axioms returnWordsWithSupport_two_card


/-! ## Manuscript cor:count

All statements below use the manuscript modulus `M = |D|`, the weights
`h_i` of eq:weights, and `Z_w = maskZeroCount b`.  The hypothesis
`0 < colorMaskCount b` (at least one nonzero symbol, `s > 0`) is the
nondegeneracy assumption of thm:triangle; no least-period or primitivity
condition is imposed, so these count points `x` with `F^k(x) = x` and the
given `k`-step binary itinerary, not primitive cycles. -/

theorem empty_mem_maskZeroSubsets (b : List Bool) : ∅ ∈ maskZeroSubsets b := by
  simp [maskZeroSubsets]

theorem range_mem_maskZeroSubsets_iff (b : List Bool) :
    range (colorMaskCount b) ∈ maskZeroSubsets b ↔
      ((maskDenom b).natAbs : ℤ) ∣ maskTotal b := by
  simp [maskZeroSubsets, maskTotal]

/-- When `M ∣ H` the empty and the full index sets are two distinct
zero-residue subsets, so `Z_w - 2` is a genuine subtraction. -/
theorem two_le_maskZeroCount (b : List Bool) (hs : 0 < colorMaskCount b)
    (hd : ((maskDenom b).natAbs : ℤ) ∣ maskTotal b) : 2 ≤ maskZeroCount b := by
  have h1 := empty_mem_maskZeroSubsets b
  have h2 := (range_mem_maskZeroSubsets_iff b).mpr hd
  have hne : (∅ : Finset ℕ) ≠ range (colorMaskCount b) := by
    intro h
    have h0 : 0 ∈ range (colorMaskCount b) := mem_range.mpr hs
    rw [← h] at h0
    simp at h0
  exact one_lt_card.mpr ⟨_, h1, _, h2, hne⟩

/-- cor:count, vertices: the three vertices are integral returning points
exactly when `M ∣ H`; otherwise there is none. -/
theorem integralVertexPoints_card (b : List Bool) (hs : 0 < colorMaskCount b) :
    (returnPointsWithSupport b 1).card =
      if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then 3 else 0 := by
  rw [returnPointsWithSupport_card, returnWordsWithSupport_one_card b hs]
  simp only [Int.natAbs_dvd]

/-- cor:count, edges: `E_w = 3 (Z_w - 2)` if `M ∣ H`, and `E_w = 0`
otherwise, where `E_w` counts integral returning points in the relative
interiors of the three edges. -/
theorem integralEdgePoints_card (b : List Bool) (hs : 0 < colorMaskCount b) :
    (returnPointsWithSupport b 2).card =
      if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then
        3 * (maskZeroCount b - 2) else 0 := by
  rw [returnPointsWithSupport_card, returnWordsWithSupport_two_card b hs]
  simp only [Int.natAbs_dvd]

/-- cor:count, interior: the number of integral interior returning points
is divisible by six. -/
theorem integralInteriorClass_six_dvd (b : List Bool) :
    6 ∣ (returnPointsWithSupport b 3).card := by
  rw [returnPointsWithSupport_three]
  exact integralInteriorPoints_six_dvd b

/-- Exact total number of integral returning points with itinerary `b`. -/
theorem integralReturnPoints_card (b : List Bool) (hs : 0 < colorMaskCount b) :
    (integralReturnPoints b).card =
      (if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then
        3 + 3 * (maskZeroCount b - 2) else 0) +
        (integralInteriorPoints b).card := by
  rw [integralReturnPoints_card_classes b hs, integralVertexPoints_card b hs,
    integralEdgePoints_card b hs, returnPointsWithSupport_three]
  split_ifs <;> omega

/-- If `M ∤ H`, every integral returning point is an interior point. -/
theorem integralReturnPoints_eq_interior_of_not_dvd (b : List Bool)
    (hs : 0 < colorMaskCount b)
    (hd : ¬ ((maskDenom b).natAbs : ℤ) ∣ maskTotal b) :
    integralReturnPoints b = integralInteriorPoints b := by
  have h1 : returnPointsWithSupport b 1 = ∅ := by
    rw [← card_eq_zero, integralVertexPoints_card b hs]
    simp only [hd, ↓reduceIte]
  have h2 : returnPointsWithSupport b 2 = ∅ := by
    rw [← card_eq_zero, integralEdgePoints_card b hs]
    simp only [hd, ↓reduceIte]
  rw [integralReturnPoints_eq_union b hs, h1, h2, returnPointsWithSupport_three]
  simp

#print axioms two_le_maskZeroCount
#print axioms integralVertexPoints_card
#print axioms integralEdgePoints_card
#print axioms integralInteriorClass_six_dvd
#print axioms integralReturnPoints_card
#print axioms integralReturnPoints_eq_interior_of_not_dvd

end ColoredCarry
