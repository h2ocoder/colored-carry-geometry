import ColoredCarry.EdgeCount
import ColoredCarry.FaceCount
import ColoredCarry.Weyl
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.IntervalCases

/-!
# Residue classes of colored words and finite two-color split lifts

This file formalizes

* the last sentence of manuscript `lem:cert` (lines 55–64): the starting
  points of a prescribed colored word of length `k` form exactly one residue
  class modulo `2^k ℤ[ω]`, namely `x ≡ -3^{-s} C`;
* manuscript `thm:lifts` (lines 177–188, "Finite split lifts");
* the `n = 27` computation of line 189.

Contents.

1. `exists_coloredFollows_iff` (divisibility form of `lem:cert`),
   `exists_coloredFollows_iff_residue` (the form `x ≡ -3^{-s} C`),
   `exists_coloredFollows_congr`, `coloredFollows_residue_unique`,
   `coloredFollows_of_residue`, `exists_coloredFollows`; the cylinder
   statements `colorItinerary_eq_iff`, `exists_colorItinerary_eq`,
   `image_colorItinerary_residueBox`, `card_colorWordsOfLength`.
2. `maskWeight_subsetSum_inj`, `maskWeight_subsetSum_ne`,
   `maskWeight_subsetSum_card`: the `2^s` subset sums of the weights `h_i`
   are pairwise incongruent modulo `2^k`.
3. `scalarParityWord`, `split_lifts_iff` (eq:split), `split_lifts_unique`,
   `split_lifts_card`, `split_lift_positive`, `split_positive_lift_iff`.
4. `split_step` (the live-set recipe of line 189), `split27_step24`,
   `split27_step25`, `split27_survivors_24`, `split27_survivors_25`,
   `split27_residue_count`, `scalarOrbit27_ge`, `scalarOrbit27_drop`,
   `split27_no_lift_to_first_drop`.

Limits and deviations.

* Everything concerns integer points of `ℤ × ℤ` and the integer map `step`.
* `thm:lifts` is proved for every integer `n` (the manuscript's hypothesis
  "`n` positive" is not needed for the residue statement or the count); the
  split is the lattice point `(a, n - a)`, and "lifts without the third
  color for `k` steps" means that none of the first `k` points
  `orbit (a, n - a) i`, `i < k`, has color `ω²`.
* Distinctness of the subset sums is proved through the colored coding
  (two subsets with congruent sums give two colored words followed by the
  same point), not through the manuscript's 2-adic valuation argument.
* The `n = 27` facts are proved by kernel evaluation (`decide`) of the
  explicit computable functions `colorItinerary` and `scalarOrbit`.
-/

namespace ColoredCarry

open Finset

/-! ## 1. Residue form of `lem:cert` -/

/-- `3^s` is a unit modulo `2^k`. -/
theorem isCoprime_two_pow_three_pow (k s : ℕ) : IsCoprime ((2 : ℤ) ^ k) ((3 : ℤ) ^ s) :=
  IsCoprime.pow ⟨-1, 1, by norm_num⟩

/-- `lem:cert`, proof ("`3^s` is invertible modulo `2^k`"): an inverse of
`3^s` modulo `2^k` exists. -/
theorem exists_three_pow_inverse (k s : ℕ) : ∃ v : ℤ, (2 : ℤ) ^ k ∣ v * (3 : ℤ) ^ s - 1 := by
  obtain ⟨u, v, h⟩ := isCoprime_two_pow_three_pow k s
  exact ⟨v, -u, by linear_combination h⟩

/-- `lem:cert` (lines 55–64), divisibility form: a lattice point `x` follows
the colored word `w` (to some endpoint) exactly when both coordinates of
`3^s x + C` are divisible by `2^k`. -/
theorem exists_coloredFollows_iff (w : List CarryColor) (x : Point) :
    (∃ y, coloredFollows w x y) ↔
      ((2 : ℤ) ^ w.length ∣ colorScale w * x.1 + (colorCarry w).1 ∧
       (2 : ℤ) ^ w.length ∣ colorScale w * x.2 + (colorCarry w).2) := by
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨h1, h2⟩ := (colored_affine_iff w x y).mpr hy
    exact ⟨⟨y.1, h1⟩, ⟨y.2, h2⟩⟩
  · rintro ⟨⟨u, hu⟩, ⟨v, hv⟩⟩
    exact ⟨(u, v), (colored_affine_iff w x (u, v)).mp ⟨hu, hv⟩⟩

/-- `lem:cert`, last sentence ("its starting residue class modulo `2^k ℤ[ω]`
is uniquely determined by `x ≡ -3^{-s} C`"): for any inverse `v` of `3^s`
modulo `2^k`, the points following `w` are exactly the points congruent to
`-v C` modulo `2^k` in both coordinates. -/
theorem exists_coloredFollows_iff_residue (w : List CarryColor) (x : Point) (v : ℤ)
    (hv : (2 : ℤ) ^ w.length ∣ v * colorScale w - 1) :
    (∃ y, coloredFollows w x y) ↔
      ((2 : ℤ) ^ w.length ∣ x.1 + v * (colorCarry w).1 ∧
       (2 : ℤ) ^ w.length ∣ x.2 + v * (colorCarry w).2) := by
  rw [exists_coloredFollows_iff]
  have key : ∀ t c : ℤ, (2 : ℤ) ^ w.length ∣ colorScale w * t + c ↔
      (2 : ℤ) ^ w.length ∣ t + v * c := by
    intro t c
    constructor
    · intro h
      have h2 := dvd_sub (Dvd.dvd.mul_left h v) (Dvd.dvd.mul_right hv t)
      have e : v * (colorScale w * t + c) - (v * colorScale w - 1) * t = t + v * c := by
        ring
      rwa [e] at h2
    · intro h
      have h2 := dvd_sub (Dvd.dvd.mul_left h (colorScale w)) (Dvd.dvd.mul_right hv c)
      have e : colorScale w * (t + v * c) - (v * colorScale w - 1) * c =
          colorScale w * t + c := by ring
      rwa [e] at h2
  rw [key, key]

/-- `lem:cert`, last sentence: once one point `x` follows `w`, the points
following `w` are exactly those congruent to `x` modulo `2^k` in both
coordinates (uniqueness of the residue class, and the whole class
follows). -/
theorem exists_coloredFollows_congr (w : List CarryColor) (x x' : Point)
    (h : ∃ y, coloredFollows w x y) :
    (∃ y', coloredFollows w x' y') ↔
      ((2 : ℤ) ^ w.length ∣ x'.1 - x.1 ∧ (2 : ℤ) ^ w.length ∣ x'.2 - x.2) := by
  rw [exists_coloredFollows_iff] at h ⊢
  have hco : IsCoprime ((2 : ℤ) ^ w.length) (colorScale w) := by
    rw [colorScale_eq]
    exact isCoprime_two_pow_three_pow _ _
  have key : ∀ t t' c : ℤ, (2 : ℤ) ^ w.length ∣ colorScale w * t + c →
      ((2 : ℤ) ^ w.length ∣ colorScale w * t' + c ↔ (2 : ℤ) ^ w.length ∣ t' - t) := by
    intro t t' c ht
    constructor
    · intro ht'
      have h2 := dvd_sub ht' ht
      have e : colorScale w * t' + c - (colorScale w * t + c) =
          colorScale w * (t' - t) := by ring
      rw [e] at h2
      exact hco.dvd_of_dvd_mul_left h2
    · intro hd
      have h2 := dvd_add ht (Dvd.dvd.mul_left hd (colorScale w))
      have e : colorScale w * t + c + colorScale w * (t' - t) =
          colorScale w * t' + c := by ring
      rwa [e] at h2
  rw [key _ _ _ h.1, key _ _ _ h.2]

/-- `lem:cert`, last sentence, uniqueness: two points following the same
colored word are congruent modulo `2^k` in both coordinates. -/
theorem coloredFollows_residue_unique (w : List CarryColor) (x x' y y' : Point)
    (h : coloredFollows w x y) (h' : coloredFollows w x' y') :
    (2 : ℤ) ^ w.length ∣ x'.1 - x.1 ∧ (2 : ℤ) ^ w.length ∣ x'.2 - x.2 :=
  (exists_coloredFollows_congr w x x' ⟨y, h⟩).mp ⟨y', h'⟩

/-- `lem:cert`, proof ("conversely such a residue makes the affine endpoint
integral"): every point congruent modulo `2^k` to a point following `w`
follows `w`. -/
theorem coloredFollows_of_residue (w : List CarryColor) (x x' y : Point)
    (h : coloredFollows w x y) (h1 : (2 : ℤ) ^ w.length ∣ x'.1 - x.1)
    (h2 : (2 : ℤ) ^ w.length ∣ x'.2 - x.2) : ∃ y', coloredFollows w x' y' :=
  (exists_coloredFollows_congr w x x' ⟨y, h⟩).mpr ⟨h1, h2⟩

/-- `lem:cert`, last sentence: the residue class is nonempty, i.e. every
colored word is followed by some lattice point. -/
theorem exists_coloredFollows (w : List CarryColor) : ∃ x y, coloredFollows w x y := by
  obtain ⟨v, hv⟩ := exists_three_pow_inverse w.length (colorOddCount w)
  rw [← colorScale_eq] at hv
  refine ⟨(-(v * (colorCarry w).1), -(v * (colorCarry w).2)), ?_⟩
  rw [exists_coloredFollows_iff_residue w _ v hv]
  constructor <;> simp

/-- A point follows a word exactly when the word is its color itinerary. -/
theorem colorItinerary_eq_iff_follows (w : List CarryColor) (x : Point) :
    colorItinerary w.length x = w ↔ ∃ y, coloredFollows w x y := by
  constructor
  · intro h
    have h' := coloredFollows_colorItinerary w.length x
    rw [h] at h'
    exact ⟨_, h'⟩
  · rintro ⟨y, hy⟩
    exact (eq_colorItinerary_of_follows w x y hy).symm

/-- Consequence of `lem:cert` (and Section 6, "the full four-symbol itinerary
map is an isometric bijection"), integer form: two lattice points have the
same four-symbol itinerary of length `k` exactly when they are congruent
modulo `2^k` in both coordinates.  The length-`k` cylinders are the residue
classes modulo `2^k ℤ[ω]`. -/
theorem colorItinerary_eq_iff (k : ℕ) (x x' : Point) :
    colorItinerary k x' = colorItinerary k x ↔
      ((2 : ℤ) ^ k ∣ x'.1 - x.1 ∧ (2 : ℤ) ^ k ∣ x'.2 - x.2) := by
  have hl := colorItinerary_length k x
  have hx : ∃ y, coloredFollows (colorItinerary k x) x y :=
    ⟨_, coloredFollows_colorItinerary k x⟩
  have h := exists_coloredFollows_congr (colorItinerary k x) x x' hx
  have h' := colorItinerary_eq_iff_follows (colorItinerary k x) x'
  rw [hl] at h h'
  exact h'.trans h

/-- Every colored word is the itinerary of some lattice point. -/
theorem exists_colorItinerary_eq (w : List CarryColor) :
    ∃ x, colorItinerary w.length x = w := by
  obtain ⟨x, y, h⟩ := exists_coloredFollows w
  exact ⟨x, (colorItinerary_eq_iff_follows w x).mpr ⟨y, h⟩⟩

/-- The standard representatives `[0, 2^k)²` of the residue classes modulo
`2^k ℤ[ω]`. -/
def residueBox (k : ℕ) : Finset Point :=
  Finset.Ico (0 : ℤ) (2 ^ k) ×ˢ Finset.Ico (0 : ℤ) (2 ^ k)

/-- Membership in the box of residue representatives. -/
theorem mem_residueBox (k : ℕ) (x : Point) :
    x ∈ residueBox k ↔ (0 ≤ x.1 ∧ x.1 < 2 ^ k) ∧ (0 ≤ x.2 ∧ x.2 < 2 ^ k) := by
  rw [residueBox, Finset.mem_product, Finset.mem_Ico, Finset.mem_Ico]

/-- There are `4^k` residue classes modulo `2^k ℤ[ω]`. -/
theorem card_residueBox (k : ℕ) : (residueBox k).card = 4 ^ k := by
  have h : ((2 : ℤ) ^ k - 0).toNat = 2 ^ k := by
    have e : (2 : ℤ) ^ k - 0 = ((2 ^ k : ℕ) : ℤ) := by push_cast; ring
    rw [e, Int.toNat_natCast]
  have e4 : (4 : ℕ) = 2 * 2 := rfl
  rw [residueBox, Finset.card_product, Int.card_Ico, h, e4, mul_pow]

/-- Different residue representatives have different length-`k`
itineraries. -/
theorem colorItinerary_injOn_residueBox (k : ℕ) :
    Set.InjOn (colorItinerary k) (residueBox k : Set Point) := by
  intro x hx x' hx' h
  rw [Finset.mem_coe, mem_residueBox] at hx hx'
  obtain ⟨h1, h2⟩ := (colorItinerary_eq_iff k x' x).mp h
  have e1 := Int.eq_zero_of_abs_lt_dvd h1 (by rw [abs_lt]; constructor <;> omega)
  have e2 := Int.eq_zero_of_abs_lt_dvd h2 (by rw [abs_lt]; constructor <;> omega)
  exact Prod.ext (by omega) (by omega)

/-- Consequence of `lem:cert`: the length-`k` itinerary map is a bijection
from the residue classes modulo `2^k ℤ[ω]` onto all four-symbol words of
length `k`. -/
theorem image_colorItinerary_residueBox (k : ℕ) :
    (residueBox k).image (colorItinerary k) = colorWordsOfLength k := by
  ext w
  rw [Finset.mem_image, mem_colorWordsOfLength_iff]
  constructor
  · rintro ⟨x, -, rfl⟩
    exact colorItinerary_length k x
  · intro hl
    subst hl
    obtain ⟨x, hx⟩ := exists_colorItinerary_eq w
    have hpos : (0 : ℤ) < 2 ^ w.length := by positivity
    refine ⟨(x.1 % 2 ^ w.length, x.2 % 2 ^ w.length), ?_, ?_⟩
    · rw [mem_residueBox]
      exact ⟨⟨Int.emod_nonneg _ hpos.ne', Int.emod_lt_of_pos _ hpos⟩,
        ⟨Int.emod_nonneg _ hpos.ne', Int.emod_lt_of_pos _ hpos⟩⟩
    · refine ((colorItinerary_eq_iff w.length x _).mpr ⟨?_, ?_⟩).trans hx
      · exact ⟨-(x.1 / 2 ^ w.length), by simp only [Int.emod_def]; ring⟩
      · exact ⟨-(x.2 / 2 ^ w.length), by simp only [Int.emod_def]; ring⟩

/-- There are exactly `4^k` length-`k` cylinders (four-symbol words), one
for each residue class modulo `2^k ℤ[ω]`. -/
theorem card_colorWordsOfLength (k : ℕ) : (colorWordsOfLength k).card = 4 ^ k := by
  rw [← image_colorItinerary_residueBox,
    Finset.card_image_of_injOn (colorItinerary_injOn_residueBox k), card_residueBox]

#print axioms exists_coloredFollows_iff
#print axioms exists_coloredFollows_iff_residue
#print axioms exists_coloredFollows_congr
#print axioms exists_coloredFollows
#print axioms colorItinerary_eq_iff
#print axioms image_colorItinerary_residueBox
#print axioms card_colorWordsOfLength

/-! ## 2. Two-color words of a binary itinerary and distinct subset sums -/

/-- The two-color word (colors `1` and `ω` only) with binary itinerary `b`
in which the `i`-th nonzero position carries the color `1` if `i ∈ S` and
`ω` otherwise (proof of `thm:lifts`: "assign odd positions in `S` to color
`1` and the others to color `ω`"). -/
def splitWord (b : List Bool) (S : Finset ℕ) : List CarryColor :=
  colorEdgeWord b (edgeSetChoices (colorMaskCount b) S)

/-- The binary itinerary of `splitWord b S` is `b` (auxiliary to `thm:lifts`). -/
theorem splitWord_mask (b : List Bool) (S : Finset ℕ) :
    colorBinaryMask (splitWord b S) = b :=
  colorEdgeWord_mask b _

/-- `splitWord b S` has the length `k` of `b` (auxiliary to `thm:lifts`). -/
theorem splitWord_length (b : List Bool) (S : Finset ℕ) :
    (splitWord b S).length = b.length := by
  have h := congrArg List.length (splitWord_mask b S)
  simpa [colorBinaryMask] using h

/-- `splitWord b S` does not use the third color (auxiliary to `thm:lifts`). -/
theorem splitWord_no_omegaSq (b : List Bool) (S : Finset ℕ) :
    CarryColor.omegaSq ∉ splitWord b S :=
  colorEdgeWord_no_omegaSq b _

/-- The multiplier of `splitWord b S` is `3^s` (auxiliary to `thm:lifts`). -/
theorem splitWord_scale (b : List Bool) (S : Finset ℕ) :
    colorScale (splitWord b S) = (3 : ℤ) ^ colorMaskCount b := by
  rw [colorScale_eq, ← colorMaskCount_binary, splitWord_mask]

/-- The mass of color `1` in `splitWord b S` is the subset sum
`∑_{i ∈ S} h_i` of the manuscript weights (eq:weights). -/
theorem splitWord_mass_one (b : List Bool) {S : Finset ℕ}
    (hS : S ⊆ range (colorMaskCount b)) :
    colorMass .one (splitWord b S) = ∑ i ∈ S, maskWeight b i := by
  have hl := edgeSetChoices_length (colorMaskCount b) S
  have h1 := edgeSelectedSum_edgeMaskWeights b (edgeSetChoices (colorMaskCount b) S) 0 hl
  rw [pow_zero, one_mul] at h1
  have hl' : (edgeSetChoices (colorMaskCount b) S).length =
      (edgeMaskWeights 0 b).length := by
    rw [hl, edgeMaskWeights_length]
  rw [edgeSelectedSum_eq_subsetSum _ _ hl', edgeChoiceSet_edgeSetChoices _ _ hS] at h1
  rw [splitWord, ← h1]
  exact sum_congr rfl (fun i hi => edgeMaskWeights_getD b i (mem_range.mp (hS hi)))

/-- The colored carry of `splitWord b S` is
`C = (∑_{i ∈ S} h_i) + (H - ∑_{i ∈ S} h_i) ω`. -/
theorem splitWord_carry (b : List Bool) {S : Finset ℕ}
    (hS : S ⊆ range (colorMaskCount b)) :
    colorCarry (splitWord b S) =
      (∑ i ∈ S, maskWeight b i, maskTotal b - ∑ i ∈ S, maskWeight b i) := by
  obtain ⟨h1, h2⟩ := colorCarry_partition (splitWord b S)
  have h0 : colorMass .omegaSq (splitWord b S) = 0 :=
    (colorMass_zero_iff _ _).mpr (splitWord_no_omegaSq b S)
  have ht := colorMass_total (splitWord b S)
  rw [colorWeightSum_eq_maskTotal, splitWord_mask, h0, splitWord_mass_one b hS] at ht
  rw [h0, splitWord_mass_one b hS] at h1
  rw [h0] at h2
  apply Prod.ext
  · simp only [h1, sub_zero]
  · simp only [h2]
    linarith

/-- Different subsets give different two-color words. -/
theorem splitWord_inj (b : List Bool) {S S' : Finset ℕ}
    (hS : S ⊆ range (colorMaskCount b)) (hS' : S' ⊆ range (colorMaskCount b))
    (h : splitWord b S = splitWord b S') : S = S' := by
  have h1 := congrArg colorEdgeChoices h
  rw [splitWord, splitWord,
    colorEdgeChoices_roundtrip b _ (edgeSetChoices_length _ _),
    colorEdgeChoices_roundtrip b _ (edgeSetChoices_length _ _)] at h1
  have h2 := congrArg edgeChoiceSet h1
  rwa [edgeChoiceSet_edgeSetChoices _ _ hS, edgeChoiceSet_edgeSetChoices _ _ hS'] at h2

/-- Every word without the color `ω²` is the two-color word of a subset of
its nonzero positions. -/
theorem eq_splitWord_of_no_omegaSq (w : List CarryColor)
    (hn : CarryColor.omegaSq ∉ w) :
    ∃ S, S ⊆ range (colorMaskCount (colorBinaryMask w)) ∧
      w = splitWord (colorBinaryMask w) S := by
  have hl : (colorEdgeChoices w).length = colorMaskCount (colorBinaryMask w) := by
    rw [colorEdgeChoices_length, colorMaskCount_binary]
  refine ⟨edgeChoiceSet (colorEdgeChoices w), ?_, ?_⟩
  · rw [← hl]
    exact edgeChoiceSet_subset _
  · rw [splitWord, ← hl, edgeSetChoices_edgeChoiceSet, colorEdgeWord_roundtrip w hn]

/-- `thm:lifts` ("The `2^s` subsets give distinct residues"): for a binary
word `b` of length `k` with `s` nonzero positions and weights
`h_i = 3^(s-1-i) 2^(j_i)` (eq:weights), two subsets of the `s` positions
whose subset sums are congruent modulo `2^k` are equal.

The manuscript argues with 2-adic valuations; here the statement is deduced
from the colored coding: congruent sums make one lattice point follow both
two-color words. -/
theorem maskWeight_subsetSum_inj (b : List Bool) {S S' : Finset ℕ}
    (hS : S ⊆ range (colorMaskCount b)) (hS' : S' ⊆ range (colorMaskCount b))
    (h : (2 : ℤ) ^ b.length ∣
      (∑ i ∈ S, maskWeight b i) - ∑ i ∈ S', maskWeight b i) : S = S' := by
  apply splitWord_inj b hS hS'
  obtain ⟨x, y, hxy⟩ := exists_coloredFollows (splitWord b S)
  have hx := (exists_coloredFollows_iff (splitWord b S) x).mp ⟨y, hxy⟩
  simp only [splitWord_length, splitWord_scale, splitWord_carry b hS] at hx
  obtain ⟨h1, h2⟩ := hx
  have hx' : ∃ y', coloredFollows (splitWord b S') x y' := by
    rw [exists_coloredFollows_iff]
    simp only [splitWord_length, splitWord_scale, splitWord_carry b hS']
    constructor
    · have h3 := dvd_sub h1 h
      have e : (3 : ℤ) ^ colorMaskCount b * x.1 + ∑ i ∈ S, maskWeight b i -
          ((∑ i ∈ S, maskWeight b i) - ∑ i ∈ S', maskWeight b i) =
          (3 : ℤ) ^ colorMaskCount b * x.1 + ∑ i ∈ S', maskWeight b i := by ring
      rwa [e] at h3
    · have h3 := dvd_add h2 h
      have e : (3 : ℤ) ^ colorMaskCount b * x.2 +
          (maskTotal b - ∑ i ∈ S, maskWeight b i) +
          ((∑ i ∈ S, maskWeight b i) - ∑ i ∈ S', maskWeight b i) =
          (3 : ℤ) ^ colorMaskCount b * x.2 +
            (maskTotal b - ∑ i ∈ S', maskWeight b i) := by ring
      rwa [e] at h3
  obtain ⟨y', hy'⟩ := hx'
  have e1 := eq_colorItinerary_of_follows _ x y hxy
  have e2 := eq_colorItinerary_of_follows _ x y' hy'
  rw [splitWord_length] at e1 e2
  exact e1.trans e2.symm

/-- `thm:lifts` ("The `2^s` subsets give distinct residues"), as stated for
the residues `a ≡ -3^{-s} ∑_{i ∈ S} h_i` of eq:split: one residue `a` cannot
come from two different subsets. -/
theorem maskWeight_residue_inj (b : List Bool) (a : ℤ) {S S' : Finset ℕ}
    (hS : S ⊆ range (colorMaskCount b)) (hS' : S' ⊆ range (colorMaskCount b))
    (h : (2 : ℤ) ^ b.length ∣
      (3 : ℤ) ^ colorMaskCount b * a + ∑ i ∈ S, maskWeight b i)
    (h' : (2 : ℤ) ^ b.length ∣
      (3 : ℤ) ^ colorMaskCount b * a + ∑ i ∈ S', maskWeight b i) : S = S' := by
  apply maskWeight_subsetSum_inj b hS hS'
  have h3 := dvd_sub h h'
  have e : (3 : ℤ) ^ colorMaskCount b * a + ∑ i ∈ S, maskWeight b i -
      ((3 : ℤ) ^ colorMaskCount b * a + ∑ i ∈ S', maskWeight b i) =
      (∑ i ∈ S, maskWeight b i) - ∑ i ∈ S', maskWeight b i := by ring
  rwa [e] at h3

/-- `thm:lifts` ("The `2^s` subsets give distinct residues"), contrapositive
form: two different subsets of the `s` odd positions have subset sums that
are incongruent modulo `2^k`. -/
theorem maskWeight_subsetSum_ne (b : List Bool) {S S' : Finset ℕ}
    (hS : S ⊆ range (colorMaskCount b)) (hS' : S' ⊆ range (colorMaskCount b))
    (hne : S ≠ S') :
    ¬ (2 : ℤ) ^ b.length ∣ (∑ i ∈ S, maskWeight b i) - ∑ i ∈ S', maskWeight b i :=
  fun h => hne (maskWeight_subsetSum_inj b hS hS' h)

/-- `thm:lifts` ("The `2^s` subsets give distinct residues"), as a count:
the subset sums of the weights occupy exactly `2^s` residues modulo `2^k`. -/
theorem maskWeight_subsetSum_card (b : List Bool) :
    ((range (colorMaskCount b)).powerset.image
      (fun S => (∑ i ∈ S, maskWeight b i) % (2 : ℤ) ^ b.length)).card =
      2 ^ colorMaskCount b := by
  rw [card_image_of_injOn, card_powerset, card_range]
  intro S hS S' hS' he
  rw [mem_coe, mem_powerset] at hS hS'
  have he' : (∑ i ∈ S, maskWeight b i) % (2 : ℤ) ^ b.length =
      (∑ i ∈ S', maskWeight b i) % (2 : ℤ) ^ b.length := he
  exact maskWeight_subsetSum_inj b hS hS'
    (Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he'))

#print axioms splitWord_carry
#print axioms maskWeight_subsetSum_card
#print axioms maskWeight_subsetSum_inj
#print axioms maskWeight_residue_inj

/-! ## 3. Finite split lifts (`thm:lifts`) -/

/-- The scalar parity word of `n` over `k` steps of the shortened `3n+1`
map: the `i`-th entry is `true` exactly when `T^i(n)` is odd. -/
def scalarParityWord : ℕ → ℤ → List Bool
  | 0, _ => []
  | k + 1, n => decide (n % 2 = 1) :: scalarParityWord k (scalarStep 1 n)

/-- The scalar parity word over `k` steps has length `k`. -/
theorem scalarParityWord_length (k : ℕ) (n : ℤ) : (scalarParityWord k n).length = k := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => simp [scalarParityWord, ih]

private theorem scalarOrbit_step (n : ℤ) (i : ℕ) :
    scalarOrbit 1 (scalarStep 1 n) i = scalarOrbit 1 n (i + 1) := by
  induction i with
  | zero => rfl
  | succ i ih => exact congrArg (scalarStep 1) ih

/-- `scalarParityWord k n` is the list of parities of `T^i(n)`, `i < k`. -/
theorem scalarParityWord_eq_map (k : ℕ) (n : ℤ) :
    scalarParityWord k n =
      (List.range k).map (fun i => decide (scalarOrbit 1 n i % 2 = 1)) := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    rw [scalarParityWord, ih, List.range_succ_eq_map, List.map_cons, List.map_map]
    refine congrArg₂ List.cons rfl ?_
    apply List.map_congr_left
    intro i _
    simp only [Function.comp, scalarOrbit_step]

/-- The colors occurring in the length-`k` itinerary are the colors of the
first `k` orbit points. -/
theorem mem_colorItinerary_iff (k : ℕ) (x : Point) (c : CarryColor) :
    c ∈ colorItinerary k x ↔ ∃ i < k, colorOf (orbit x i) = c := by
  induction k generalizing x with
  | zero => simp [colorItinerary]
  | succ k ih =>
    rw [colorItinerary, List.mem_cons, ih]
    constructor
    · rintro (rfl | ⟨i, hi, rfl⟩)
      · exact ⟨0, Nat.succ_pos k, rfl⟩
      · exact ⟨i + 1, Nat.succ_lt_succ hi, by rw [← orbit_step]⟩
    · rintro ⟨i, hi, rfl⟩
      cases i with
      | zero => exact Or.inl rfl
      | succ i => exact Or.inr ⟨i, Nat.lt_of_succ_lt_succ hi, by rw [orbit_step]⟩

/-- The third color is absent from the length-`k` itinerary exactly when
none of the first `k` orbit points has color `ω²`. -/
theorem omegaSq_notMem_colorItinerary_iff (k : ℕ) (x : Point) :
    CarryColor.omegaSq ∉ colorItinerary k x ↔
      ∀ i < k, colorOf (orbit x i) ≠ CarryColor.omegaSq := by
  rw [mem_colorItinerary_iff]
  constructor
  · intro h i hi he
    exact h ⟨i, hi, he⟩
  · rintro h ⟨i, hi, he⟩
    exact h i hi he

/-- Proof of `cor:projection` / `thm:lifts`: along a word without the color
`ω²` the binary itinerary is the scalar parity word of the sum coordinate. -/
theorem colorBinaryMask_eq_scalarParityWord (w : List CarryColor) (x y : Point)
    (h : coloredFollows w x y) (hn : CarryColor.omegaSq ∉ w) :
    colorBinaryMask w = scalarParityWord w.length (x.1 + x.2) := by
  induction w generalizing x with
  | nil => rfl
  | cons c w ih =>
    have hc : colorOf x = c := h.1
    have hnc : colorOf x ≠ .omegaSq := by
      rw [hc]
      intro he
      exact hn (by simp [he])
    have ht : CarryColor.omegaSq ∉ w := fun hm => hn (by simp [hm])
    have hs := twoColor_step_projection x hnc
    have e : colorBinaryMask (c :: w) =
        decide (c ≠ CarryColor.zero) :: colorBinaryMask w := rfl
    rw [e, List.length_cons, scalarParityWord, hs.1, ← ih (step x) h.2 ht]
    refine congrArg₂ List.cons ?_ rfl
    rw [hs.2, hc]
    cases c <;> simp

/-- Proof of `thm:lifts` ("its sum with the second coordinate is the
integral scalar endpoint"): along a word without the color `ω²`, the sum
coordinate satisfies the scalar affine identity `3^s n + H = 2^k n'`. -/
theorem twoColor_follows_sum (w : List CarryColor) (x y : Point)
    (h : coloredFollows w x y) (hn : CarryColor.omegaSq ∉ w) :
    colorScale w * (x.1 + x.2) + colorWeightSum w = (2 : ℤ) ^ w.length * (y.1 + y.2) := by
  obtain ⟨a1, a2⟩ := (colored_affine_iff w x y).mpr h
  obtain ⟨c1, c2⟩ := colorCarry_partition w
  have h0 : colorMass .omegaSq w = 0 := (colorMass_zero_iff _ _).mpr hn
  have ht := colorMass_total w
  rw [c1] at a1
  rw [c2] at a2
  linear_combination a1 + a2 - ht + 3 * h0

private theorem colorOf_axis_ne (m : ℤ) : colorOf (m, 0) ≠ CarryColor.omegaSq := by
  unfold colorOf
  by_cases h : m % 2 = 0 <;> simp [h]

/-- The scalar parity certificate (the scalar case of `lem:cert`, used in
the proof of `thm:lifts`): `3^s n + H = 2^k T^k(n)`, where `s` and `H`
belong to the parity word of the first `k` scalar steps of `n`. -/
theorem scalar_affine (n : ℤ) (k : ℕ) :
    (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * n +
        maskTotal (scalarParityWord k n) = (2 : ℤ) ^ k * scalarOrbit 1 n k := by
  have hfol := coloredFollows_colorItinerary k (n, 0)
  have hlen := colorItinerary_length k (n, 0)
  have hn : CarryColor.omegaSq ∉ colorItinerary k (n, 0) := by
    rw [omegaSq_notMem_colorItinerary_iff]
    intro i _
    rw [orbit_axis_one]
    exact colorOf_axis_ne _
  have hmask := colorBinaryMask_eq_scalarParityWord _ _ _ hfol hn
  have hsum := twoColor_follows_sum _ _ _ hfol hn
  rw [hlen] at hmask hsum
  simp only [add_zero] at hmask
  rw [orbit_axis_one, colorScale_eq, ← colorMaskCount_binary,
    colorWeightSum_eq_maskTotal, hmask] at hsum
  simpa using hsum

private theorem split_lifts_iff_aux (n : ℤ) (k : ℕ) (a : ℤ) (b : List Bool)
    (hb : scalarParityWord k n = b) :
    (∀ i < k, colorOf (orbit (a, n - a) i) ≠ CarryColor.omegaSq) ↔
      ∃ S, S ⊆ range (colorMaskCount b) ∧
        (2 : ℤ) ^ k ∣ (3 : ℤ) ^ colorMaskCount b * a + ∑ i ∈ S, maskWeight b i := by
  have hbl : b.length = k := by rw [← hb, scalarParityWord_length]
  rw [← omegaSq_notMem_colorItinerary_iff]
  constructor
  · intro hn
    have hfol := coloredFollows_colorItinerary k (a, n - a)
    have hlen := colorItinerary_length k (a, n - a)
    have hmask := colorBinaryMask_eq_scalarParityWord _ _ _ hfol hn
    have hsum : (a, n - a).1 + (a, n - a).2 = n := by
      show a + (n - a) = n
      ring
    rw [hlen, hsum, hb] at hmask
    obtain ⟨S, hS, hw⟩ := eq_splitWord_of_no_omegaSq _ hn
    rw [hmask] at hS hw
    refine ⟨S, hS, ?_⟩
    have hd := ((exists_coloredFollows_iff _ _).mp ⟨_, hfol⟩).1
    rw [hlen] at hd
    have hsc : colorScale (colorItinerary k (a, n - a)) = (3 : ℤ) ^ colorMaskCount b := by
      rw [colorScale_eq, ← colorMaskCount_binary, hmask]
    have hca : (colorCarry (colorItinerary k (a, n - a))).1 = ∑ i ∈ S, maskWeight b i := by
      have h3 := congrArg colorCarry hw
      rw [splitWord_carry b hS] at h3
      rw [h3]
    rw [hsc, hca] at hd
    exact hd
  · rintro ⟨S, hS, hd⟩
    have h2 := scalar_affine n k
    rw [hb] at h2
    have hx : ∃ y, coloredFollows (splitWord b S) (a, n - a) y := by
      rw [exists_coloredFollows_iff]
      simp only [splitWord_length, splitWord_scale, splitWord_carry b hS, hbl]
      refine ⟨hd, ?_⟩
      have e : (3 : ℤ) ^ colorMaskCount b * (n - a) +
          (maskTotal b - ∑ i ∈ S, maskWeight b i) =
          (2 : ℤ) ^ k * scalarOrbit 1 n k -
            ((3 : ℤ) ^ colorMaskCount b * a + ∑ i ∈ S, maskWeight b i) := by
        rw [← h2]
        ring
      rw [e]
      exact dvd_sub (dvd_mul_right _ _) hd
    obtain ⟨y, hy⟩ := hx
    have e := eq_colorItinerary_of_follows _ _ _ hy
    rw [splitWord_length, hbl] at e
    rw [← e]
    exact splitWord_no_omegaSq b S

/-- **Manuscript `thm:lifts` (lines 178–184), eq:split.**  Fix the first `k`
scalar steps of an integer `n`, with parity word `b`, `s` odd steps and
weights `h_i`.  The split `(a, n - a)` evolves without the third color
`ω²` during its first `k` steps if and only if
`3^s a + ∑_{i ∈ S} h_i ≡ 0 (mod 2^k)` for some subset `S` of the `s` odd
positions, i.e. `a ≡ -3^{-s} ∑_{i ∈ S} h_i (mod 2^k)`.

No positivity of `n` is needed (the manuscript states the theorem for a
positive scalar start). -/
theorem split_lifts_iff (n : ℤ) (k : ℕ) (a : ℤ) :
    (∀ i < k, colorOf (orbit (a, n - a) i) ≠ CarryColor.omegaSq) ↔
      ∃ S, S ⊆ range (colorMaskCount (scalarParityWord k n)) ∧
        (2 : ℤ) ^ k ∣ (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * a +
          ∑ i ∈ S, maskWeight (scalarParityWord k n) i :=
  split_lifts_iff_aux n k a _ rfl

/-- `thm:lifts`, eq:split in the manuscript's form: for any inverse `v` of
`3^s` modulo `2^k`, the lifting splits are exactly the integers
`a ≡ -v ∑_{i ∈ S} h_i (mod 2^k)` with `S` a subset of the odd positions. -/
theorem split_lifts_iff_residue (n : ℤ) (k : ℕ) (a v : ℤ)
    (hv : (2 : ℤ) ^ k ∣ v * (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) - 1) :
    (∀ i < k, colorOf (orbit (a, n - a) i) ≠ CarryColor.omegaSq) ↔
      ∃ S, S ⊆ range (colorMaskCount (scalarParityWord k n)) ∧
        (2 : ℤ) ^ k ∣ a + v * ∑ i ∈ S, maskWeight (scalarParityWord k n) i := by
  rw [split_lifts_iff]
  have key : ∀ c : ℤ,
      (2 : ℤ) ^ k ∣ (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * a + c ↔
        (2 : ℤ) ^ k ∣ a + v * c := by
    intro c
    constructor
    · intro h
      have h2 := dvd_sub (Dvd.dvd.mul_left h v) (Dvd.dvd.mul_right hv a)
      have e : v * ((3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * a + c) -
          (v * (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) - 1) * a = a + v * c := by
        ring
      rwa [e] at h2
    · intro h
      have h2 := dvd_sub
        (Dvd.dvd.mul_left h ((3 : ℤ) ^ colorMaskCount (scalarParityWord k n)))
        (Dvd.dvd.mul_right hv c)
      have e : (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * (a + v * c) -
          (v * (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) - 1) * c =
          (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * a + c := by ring
      rwa [e] at h2
  constructor
  · rintro ⟨S, hS, h⟩
    exact ⟨S, hS, (key _).mp h⟩
  · rintro ⟨S, hS, h⟩
    exact ⟨S, hS, (key _).mpr h⟩

/-- `thm:lifts` ("The `2^s` subsets give distinct residues"): the subset
`S` attached to a lifting split is unique. -/
theorem split_lifts_unique (n : ℤ) (k : ℕ) (a : ℤ) {S S' : Finset ℕ}
    (hS : S ⊆ range (colorMaskCount (scalarParityWord k n)))
    (hS' : S' ⊆ range (colorMaskCount (scalarParityWord k n)))
    (h : (2 : ℤ) ^ k ∣ (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * a +
      ∑ i ∈ S, maskWeight (scalarParityWord k n) i)
    (h' : (2 : ℤ) ^ k ∣ (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * a +
      ∑ i ∈ S', maskWeight (scalarParityWord k n) i) : S = S' := by
  apply maskWeight_residue_inj (scalarParityWord k n) a hS hS'
  · rw [scalarParityWord_length]; exact h
  · rw [scalarParityWord_length]; exact h'

/-- `thm:lifts` (count): the `2^s` subsets give `2^s` distinct residue
classes modulo `2^k`; equivalently, exactly `2^s` of the `2^k` integers
`a ∈ [0, 2^k)` give a split `(a, n - a)` that lifts without the third color
for `k` steps.  (The density of lifting splits is `2^(s-k)`, line 189.) -/
theorem split_lifts_card (n : ℤ) (k : ℕ) :
    ((Finset.Ico (0 : ℤ) (2 ^ k)).filter
      (fun a => ∀ i < k, colorOf (orbit (a, n - a) i) ≠ CarryColor.omegaSq)).card =
      2 ^ colorMaskCount (scalarParityWord k n) := by
  obtain ⟨v, hv⟩ := exists_three_pow_inverse k (colorMaskCount (scalarParityWord k n))
  have hpos : (0 : ℤ) < 2 ^ k := by positivity
  let f : Finset ℕ → ℤ :=
    fun S => (-(v * ∑ i ∈ S, maskWeight (scalarParityWord k n) i)) % 2 ^ k
  have hf0 : ∀ S, 0 ≤ f S := fun S => Int.emod_nonneg _ hpos.ne'
  have hf1 : ∀ S, f S < 2 ^ k := fun S => Int.emod_lt_of_pos _ hpos
  have hf : ∀ S, (2 : ℤ) ^ k ∣ f S + v * ∑ i ∈ S, maskWeight (scalarParityWord k n) i := by
    intro S
    refine ⟨-((-(v * ∑ i ∈ S, maskWeight (scalarParityWord k n) i)) / 2 ^ k), ?_⟩
    simp only [f, Int.emod_def]
    ring
  have himage : (Finset.Ico (0 : ℤ) (2 ^ k)).filter
      (fun a => ∀ i < k, colorOf (orbit (a, n - a) i) ≠ CarryColor.omegaSq) =
      (range (colorMaskCount (scalarParityWord k n))).powerset.image f := by
    ext a
    simp only [mem_filter, mem_Ico, mem_image, mem_powerset]
    constructor
    · rintro ⟨⟨h0, h1⟩, hl⟩
      obtain ⟨S, hS, hd⟩ := (split_lifts_iff_residue n k a v hv).mp hl
      refine ⟨S, hS, ?_⟩
      have h3 := dvd_sub (hf S) hd
      have e : f S + v * ∑ i ∈ S, maskWeight (scalarParityWord k n) i -
          (a + v * ∑ i ∈ S, maskWeight (scalarParityWord k n) i) = f S - a := by ring
      rw [e] at h3
      have h4 := Int.eq_zero_of_abs_lt_dvd h3 (by
        rw [abs_lt]
        have := hf0 S
        have := hf1 S
        constructor <;> omega)
      omega
    · rintro ⟨S, hS, rfl⟩
      exact ⟨⟨hf0 S, hf1 S⟩, (split_lifts_iff_residue n k _ v hv).mpr ⟨S, hS, hf S⟩⟩
  rw [himage, card_image_of_injOn, card_powerset, card_range]
  intro S hS S' hS' he
  rw [mem_coe, mem_powerset] at hS hS'
  have key : ∀ T, T ⊆ range (colorMaskCount (scalarParityWord k n)) →
      (2 : ℤ) ^ k ∣ (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * f T +
        ∑ i ∈ T, maskWeight (scalarParityWord k n) i := by
    intro T _
    have h2 := dvd_sub
      (Dvd.dvd.mul_left (hf T) ((3 : ℤ) ^ colorMaskCount (scalarParityWord k n)))
      (Dvd.dvd.mul_right hv (∑ i ∈ T, maskWeight (scalarParityWord k n) i))
    have e : (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) *
        (f T + v * ∑ i ∈ T, maskWeight (scalarParityWord k n) i) -
        (v * (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) - 1) *
          ∑ i ∈ T, maskWeight (scalarParityWord k n) i =
        (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * f T +
          ∑ i ∈ T, maskWeight (scalarParityWord k n) i := by ring
    rwa [e] at h2
  have k1 := key S hS
  have k2 := key S' hS'
  have he' : f S = f S' := he
  rw [← he'] at k2
  exact split_lifts_unique n k (f S) hS hS' k1 k2

/-- `cor:projection` / `thm:lifts`, orbit level: while the third color is
absent, the sum coordinate of the lattice orbit is the scalar orbit of the
sum. -/
theorem twoColor_orbit_projection (z : Point) (k : ℕ)
    (h : ∀ i < k, colorOf (orbit z i) ≠ CarryColor.omegaSq) :
    ∀ i ≤ k, (orbit z i).1 + (orbit z i).2 = scalarOrbit 1 (z.1 + z.2) i := by
  intro i hi
  induction i with
  | zero => rfl
  | succ i ih =>
    have hs := twoColor_step_projection (orbit z i) (h i (by omega))
    rw [orbit, scalarOrbit, ← ih (by omega), hs.1]

/-- `thm:lifts`, proof ("Positivity of both coordinates persists while only
the permitted colors are used"), orbit level. -/
theorem twoColor_orbit_positive (z : Point) (k : ℕ)
    (h : ∀ i < k, colorOf (orbit z i) ≠ CarryColor.omegaSq)
    (hp : 0 < z.1 ∧ 0 < z.2) :
    ∀ i ≤ k, 0 < (orbit z i).1 ∧ 0 < (orbit z i).2 := by
  intro i hi
  induction i with
  | zero => exact hp
  | succ i ih =>
    exact twoColor_step_positive (orbit z i) (h i (by omega)) (ih (by omega))

/-- `thm:lifts`, last sentence: a split with `1 ≤ a ≤ n - 1` that lifts for
`k` steps keeps both coordinates positive at all times `i ≤ k`, and its sum
coordinate is the scalar orbit of `n`. -/
theorem split_lift_positive (n a : ℤ) (k : ℕ) (h1 : 1 ≤ a) (h2 : a ≤ n - 1)
    (hl : ∀ i < k, colorOf (orbit (a, n - a) i) ≠ CarryColor.omegaSq) :
    ∀ i ≤ k, 0 < (orbit (a, n - a) i).1 ∧ 0 < (orbit (a, n - a) i).2 ∧
      (orbit (a, n - a) i).1 + (orbit (a, n - a) i).2 = scalarOrbit 1 n i := by
  intro i hi
  have hp : 0 < (a, n - a).1 ∧ 0 < (a, n - a).2 := by
    constructor
    · show 0 < a
      omega
    · show 0 < n - a
      omega
  have hpos := twoColor_orbit_positive (a, n - a) k hl hp i hi
  have hproj := twoColor_orbit_projection (a, n - a) k hl i hi
  have hsum : (a, n - a).1 + (a, n - a).2 = n := by
    show a + (n - a) = n
    ring
  rw [hsum] at hproj
  exact ⟨hpos.1, hpos.2, hproj⟩

/-- `thm:lifts`, last sentence ("Positive nondegenerate lifts are those with
`1 ≤ a ≤ n - 1`"): the split `(a, n - a)` lifts for `k` steps through points
with both coordinates positive exactly when `1 ≤ a ≤ n - 1` and `a`
satisfies the residue condition eq:split. -/
theorem split_positive_lift_iff (n a : ℤ) (k : ℕ) :
    ((∀ i < k, colorOf (orbit (a, n - a) i) ≠ CarryColor.omegaSq) ∧
      ∀ i ≤ k, 0 < (orbit (a, n - a) i).1 ∧ 0 < (orbit (a, n - a) i).2) ↔
    ((1 ≤ a ∧ a ≤ n - 1) ∧
      ∃ S, S ⊆ range (colorMaskCount (scalarParityWord k n)) ∧
        (2 : ℤ) ^ k ∣ (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) * a +
          ∑ i ∈ S, maskWeight (scalarParityWord k n) i) := by
  rw [← split_lifts_iff]
  constructor
  · rintro ⟨hl, hp⟩
    have h0 := hp 0 (Nat.zero_le k)
    have ha : 0 < a := h0.1
    have hb : 0 < n - a := h0.2
    exact ⟨⟨by omega, by omega⟩, hl⟩
  · rintro ⟨⟨h1, h2⟩, hl⟩
    refine ⟨hl, fun i hi => ?_⟩
    have h := split_lift_positive n a k h1 h2 hl i hi
    exact ⟨h.1, h.2.1⟩

#print axioms scalar_affine
#print axioms split_lifts_iff
#print axioms split_lifts_iff_residue
#print axioms split_lifts_unique
#print axioms split_lifts_card
#print axioms split_lift_positive
#print axioms split_positive_lift_iff

/-- Line 189 (the recipe "keep the set of live first coordinates: at an odd
scalar step send `a` to `(3a + (a mod 2))/2`, and at an even scalar step keep
only even `a` and halve it"): one step of a split `(a, n - a)`.  The third
color occurs exactly when `n` is even and `a` is odd; otherwise the next
point is again a split `(a', T(n) - a')` of the next scalar value, with
`a' = a/2` at an even scalar step and `a' = U a = (3a + (a mod 2))/2` at an
odd scalar step. -/
theorem split_step (n a : ℤ) :
    (colorOf (a, n - a) = CarryColor.omegaSq ↔ n % 2 = 0 ∧ a % 2 = 1) ∧
    (colorOf (a, n - a) ≠ CarryColor.omegaSq →
      step (a, n - a) =
        (if n % 2 = 0 then a / 2 else U a,
         scalarStep 1 n - (if n % 2 = 0 then a / 2 else U a))) := by
  rcases Int.emod_two_eq_zero_or_one a with ha | ha <;>
    rcases Int.emod_two_eq_zero_or_one n with hn | hn
  · have hb : (n - a) % 2 = 0 := by omega
    refine ⟨by simp [colorOf, ha, hb, hn], fun _ => ?_⟩
    apply Prod.ext <;> simp [step, scalarStep, ha, hb, hn]
    omega
  · have hb : (n - a) % 2 = 1 := by omega
    refine ⟨by simp [colorOf, ha, hb, hn], fun _ => ?_⟩
    apply Prod.ext <;> simp [step, scalarStep, U, ha, hb, hn]
    omega
  · have hb : (n - a) % 2 = 1 := by omega
    refine ⟨by simp [colorOf, ha, hb, hn], fun h => ?_⟩
    exact absurd (by simp [colorOf, ha, hb]) h
  · have hb : (n - a) % 2 = 0 := by omega
    refine ⟨by simp [colorOf, ha, hb, hn], fun _ => ?_⟩
    apply Prod.ext <;> simp [step, scalarStep, U, ha, hb, hn]
    omega

#print axioms split_step

/-! ## 4. The computation for `n = 27` (line 189) -/

/-- Line 189 ("26 initial positive splits reduce to two after 24 steps"):
among the positive splits `27 = a + (27 - a)`, `1 ≤ a ≤ 26`, exactly the two
splits `a = 13` and `a = 14` avoid the third color during the first 24
steps.  Proved by kernel evaluation of the 26 itineraries. -/
theorem split27_step24 (a : ℤ) (h1 : 1 ≤ a) (h2 : a ≤ 26) :
    (∀ i < 24, colorOf (orbit (a, 27 - a) i) ≠ CarryColor.omegaSq) ↔
      a = 13 ∨ a = 14 := by
  rw [← omegaSq_notMem_colorItinerary_iff]
  interval_cases a <;> decide

/-- Line 189 ("and to zero after 25 steps"): no positive split of `27`
avoids the third color during the first 25 steps.  Proved by kernel
evaluation of the 26 itineraries. -/
theorem split27_step25 (a : ℤ) (h1 : 1 ≤ a) (h2 : a ≤ 26) :
    ¬ ∀ i < 25, colorOf (orbit (a, 27 - a) i) ≠ CarryColor.omegaSq := by
  rw [← omegaSq_notMem_colorItinerary_iff]
  interval_cases a <;> decide

/-- Line 189: the two splits of `27` surviving 24 steps meet the third
color exactly at the 25th step (time index 24). -/
theorem split27_last_step :
    colorOf (orbit (13, 27 - 13) 24) = CarryColor.omegaSq ∧
      colorOf (orbit (14, 27 - 14) 24) = CarryColor.omegaSq := by
  decide

/-- Line 189, as a set: the positive splits of `27` surviving 24 steps are
`{13, 14}`. -/
theorem split27_survivors_24 :
    (Finset.Icc (1 : ℤ) 26).filter
      (fun a => ∀ i < (24 : ℕ), colorOf (orbit (a, 27 - a) i) ≠ CarryColor.omegaSq) =
      {13, 14} := by
  ext a
  simp only [mem_filter, mem_Icc, mem_insert, mem_singleton]
  constructor
  · rintro ⟨⟨h1, h2⟩, h⟩
    exact (split27_step24 a h1 h2).mp h
  · rintro (rfl | rfl)
    · exact ⟨⟨by norm_num, by norm_num⟩,
        (split27_step24 13 (by norm_num) (by norm_num)).mpr (Or.inl rfl)⟩
    · exact ⟨⟨by norm_num, by norm_num⟩,
        (split27_step24 14 (by norm_num) (by norm_num)).mpr (Or.inr rfl)⟩

/-- Line 189: exactly two of the 26 positive splits of `27` survive 24
steps. -/
theorem split27_survivors_24_card :
    ((Finset.Icc (1 : ℤ) 26).filter
      (fun a => ∀ i < (24 : ℕ), colorOf (orbit (a, 27 - a) i) ≠ CarryColor.omegaSq)).card = 2 := by
  rw [split27_survivors_24]
  rfl

/-- Line 189, as a set: no positive split of `27` survives 25 steps. -/
theorem split27_survivors_25 :
    (Finset.Icc (1 : ℤ) 26).filter
      (fun a => ∀ i < (25 : ℕ), colorOf (orbit (a, 27 - a) i) ≠ CarryColor.omegaSq) = ∅ := by
  ext a
  simp only [mem_filter, mem_Icc, notMem_empty, iff_false, not_and]
  rintro ⟨h1, h2⟩
  exact split27_step25 a h1 h2

/-- Line 189 ("the density `2^(s-k)` of allowable residue classes does not
guarantee an allowable split in the finite interval `[1, n-1]`"): the first
24 scalar steps of `27` contain `s = 18` odd steps. -/
theorem split27_oddCount : colorMaskCount (scalarParityWord 24 27) = 18 := by
  decide

/-- Line 189: by `thm:lifts`, `2^18` of the `2^24` residue classes of `a`
modulo `2^24` lift for 24 steps (density `2^(s-k) = 2^(-6)`), although only
the two classes of `13` and `14` meet the interval `[1, 26]`
(`split27_survivors_24`). -/
theorem split27_residue_count :
    ((Finset.Ico (0 : ℤ) (2 ^ 24)).filter
      (fun a => ∀ i < (24 : ℕ),
        colorOf (orbit (a, 27 - a) i) ≠ CarryColor.omegaSq)).card = 2 ^ 18 := by
  rw [split_lifts_card, split27_oddCount]

set_option maxRecDepth 10000 in
/-- Line 189 ("the scalar orbit first falls below 27 only at step 59"),
first half: the first 59 points of the scalar orbit of `27` are `≥ 27`. -/
theorem scalarOrbit27_ge : ∀ i < 59, 27 ≤ scalarOrbit 1 27 i := by
  decide

set_option maxRecDepth 10000 in
/-- Line 189, second half: at step 59 the scalar orbit of `27` is `23 < 27`. -/
theorem scalarOrbit27_drop : scalarOrbit 1 27 59 = 23 := by
  decide

/-- Line 189, conclusion ("the assertion that a nondegenerate two-color
lift always survives until the first drop is false"): the scalar orbit of
`27` first drops below `27` at step 59, but no positive split
`27 = a + (27 - a)` lifts without the third color for these 59 steps. -/
theorem split27_no_lift_to_first_drop :
    (∀ i < 59, 27 ≤ scalarOrbit 1 27 i) ∧ scalarOrbit 1 27 59 < 27 ∧
      ¬ ∃ a : ℤ, 1 ≤ a ∧ a ≤ 27 - 1 ∧
        ∀ i < 59, colorOf (orbit (a, 27 - a) i) ≠ CarryColor.omegaSq := by
  refine ⟨scalarOrbit27_ge, by rw [scalarOrbit27_drop]; norm_num, ?_⟩
  rintro ⟨a, h1, h2, h⟩
  exact split27_step25 a h1 (by omega) (fun i hi => h i (by omega))

#print axioms split27_step24
#print axioms split27_step25
#print axioms split27_last_step
#print axioms split27_survivors_24
#print axioms split27_survivors_24_card
#print axioms split27_survivors_25
#print axioms split27_oddCount
#print axioms split27_residue_count
#print axioms scalarOrbit27_ge
#print axioms scalarOrbit27_drop
#print axioms split27_no_lift_to_first_drop

end ColoredCarry
