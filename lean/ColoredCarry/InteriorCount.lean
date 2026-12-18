import ColoredCarry.EdgeCount
import Mathlib.Data.Int.ModEq

/-!
# The interior count as a count of ordered partitions (manuscript cor:count)

Manuscript cor:count, last clause: "The interior count is the number of
ordered partitions into three nonempty subsets satisfying
`A ≡ B ≡ G (mod |D|)`".

This file proves that clause for a FIXED marked binary itinerary `b`:

* `colorNonzeros`, `colorFill`: the ordinal color list of a word (its
  nonzero symbols, in order) and the decoder rebuilding a word from an
  itinerary and an ordinal color list, with both round trips;
* `colorMass_indexed_ordinal`: the mass of a nonzero color is the sum of
  the manuscript weights `h_i = maskWeight b i` over the ordinal indices
  carrying that color;
* `returnPartitions b`: ordered triples `(S₁, S₂, S₃)` of pairwise disjoint
  (possibly empty) subsets of `{0, …, s-1}` with union `{0, …, s-1}` whose
  three weight sums are congruent modulo `M = |D|`;
  `interiorPartitions b`: those with all three parts nonempty;
* `integralReturnPoints_card_partitions`,
  `integralInteriorPoints_card_partitions`: the numbers of integral
  returning points, respectively integral interior returning points, with
  itinerary `b` are the cardinalities of these two families;
* `interiorPartitions_card_eq_six_mul`: divisibility by six, proved directly
  on the partition side by permuting the three parts (an explicit family
  of representatives, `interiorPartitionReps b`, one per unordered
  partition).

The two cardinality theorems need no hypothesis on `b`; the degenerate
cases are covered (`returnPartitions_of_maskCount_zero`,
`three_le_of_mem_interiorPartitions`).  Only `returnPartitions_card`, which
quotes the vertex and edge counts of `EdgeCount.lean`, keeps `s > 0`.

What is NOT proved here: nothing about primitive cycles or least periods
(the counts are of points `x` with `F^k(x) = x` and prescribed `k`-step
binary itinerary), and no itinerary is asserted to have a returning point.
-/

namespace ColoredCarry

open Finset

/-! ## Ordinal color lists and the decoder -/

/-- The nonzero symbols of a word, in order: the `i`-th entry is the color
of the `i`-th nonzero position. -/
def colorNonzeros (w : List CarryColor) : List CarryColor :=
  w.filter (fun c => decide (c ≠ CarryColor.zero))

/-- Rebuild a word from a binary itinerary and a list of colors for its
`true` positions.  Missing colors default to `one`; the inverse theorems
require exactly the prescribed length. -/
def colorFill : List Bool → List CarryColor → List CarryColor
  | [], _ => []
  | false :: b, t => CarryColor.zero :: colorFill b t
  | true :: b, [] => CarryColor.one :: colorFill b []
  | true :: b, c :: t => c :: colorFill b t

theorem mem_colorNonzeros_iff (w : List CarryColor) (c : CarryColor) :
    c ∈ colorNonzeros w ↔ c ∈ w ∧ c ≠ CarryColor.zero := by
  simp [colorNonzeros]

theorem colorNonzeros_ne_zero (w : List CarryColor) :
    ∀ c ∈ colorNonzeros w, c ≠ CarryColor.zero :=
  fun c hc => ((mem_colorNonzeros_iff w c).mp hc).2

theorem colorNonzeros_nil : colorNonzeros [] = [] := rfl

theorem colorNonzeros_cons (c : CarryColor) (w : List CarryColor) :
    colorNonzeros (c :: w) =
      if c = CarryColor.zero then colorNonzeros w else c :: colorNonzeros w := by
  cases c <;> simp [colorNonzeros]

theorem colorNonzeros_length (w : List CarryColor) :
    (colorNonzeros w).length = colorOddCount w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    rw [colorNonzeros_cons]
    cases c <;> simp [colorOddCount, ih]

/-- Decoding the ordinal color list of a word along its own itinerary
returns the word. -/
theorem colorFill_colorNonzeros (w : List CarryColor) :
    colorFill (colorBinaryMask w) (colorNonzeros w) = w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have hm : colorBinaryMask (c :: w) =
        decide (c ≠ CarryColor.zero) :: colorBinaryMask w := rfl
    rw [hm, colorNonzeros_cons]
    cases c <;> simp [colorFill, ih]

/-- A correctly sized list of nonzero colors decodes to a word with the
prescribed itinerary. -/
theorem colorFill_mask (b : List Bool) (t : List CarryColor)
    (hl : t.length = colorMaskCount b) (hz : ∀ c ∈ t, c ≠ CarryColor.zero) :
    colorBinaryMask (colorFill b t) = b := by
  induction b generalizing t with
  | nil => rfl
  | cons p b ih =>
    cases p with
    | false =>
      have ht : t.length = colorMaskCount b := by simpa [colorMaskCount] using hl
      change false :: colorBinaryMask (colorFill b t) = false :: b
      rw [ih t ht hz]
    | true =>
      cases t with
      | nil => simp [colorMaskCount] at hl
      | cons c t =>
        have ht : t.length = colorMaskCount b := by simpa [colorMaskCount] using hl
        have hc : c ≠ CarryColor.zero := hz c (by simp)
        change decide (c ≠ CarryColor.zero) :: colorBinaryMask (colorFill b t) =
          true :: b
        rw [ih t ht (fun d hd => hz d (List.mem_cons_of_mem _ hd))]
        simp [hc]

/-- A correctly sized list of nonzero colors is recovered from its decoded
word. -/
theorem colorNonzeros_colorFill (b : List Bool) (t : List CarryColor)
    (hl : t.length = colorMaskCount b) (hz : ∀ c ∈ t, c ≠ CarryColor.zero) :
    colorNonzeros (colorFill b t) = t := by
  induction b generalizing t with
  | nil =>
    cases t with
    | nil => rfl
    | cons c t => simp [colorMaskCount] at hl
  | cons p b ih =>
    cases p with
    | false =>
      have ht : t.length = colorMaskCount b := by simpa [colorMaskCount] using hl
      change colorNonzeros (CarryColor.zero :: colorFill b t) = t
      rw [colorNonzeros_cons, ih t ht hz]
      simp
    | true =>
      cases t with
      | nil => simp [colorMaskCount] at hl
      | cons c t =>
        have ht : t.length = colorMaskCount b := by simpa [colorMaskCount] using hl
        have hc : c ≠ CarryColor.zero := hz c (by simp)
        change colorNonzeros (c :: colorFill b t) = c :: t
        rw [colorNonzeros_cons, ih t ht (fun d hd => hz d (List.mem_cons_of_mem _ hd))]
        simp [hc]

#print axioms colorNonzeros_length
#print axioms colorFill_colorNonzeros
#print axioms colorFill_mask
#print axioms colorNonzeros_colorFill


/-! ## Indexed mass formula

The mass of a nonzero color is the sum of the manuscript weights
`h_i = maskWeight b i` over the ordinal indices carrying that color. -/

/-- Boolean indicator list of the color `c` in an ordinal color list. -/
def colorIndicator (c : CarryColor) (t : List CarryColor) : List Bool :=
  t.map (fun d => decide (d = c))

theorem colorIndicator_length (c : CarryColor) (t : List CarryColor) :
    (colorIndicator c t).length = t.length := by
  simp [colorIndicator]

/-- Recursive form: the indicator list of a nonzero color selects exactly
the mass of that color from the ordered weight list. -/
theorem edgeSelectedSum_colorIndicator (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (w : List CarryColor) (j : ℕ) :
    edgeSelectedSum (edgeMaskWeights j (colorBinaryMask w))
        (colorIndicator c (colorNonzeros w)) = (2 : ℤ)^j * colorMass c w := by
  induction w generalizing j with
  | nil => simp [colorBinaryMask, colorNonzeros, colorIndicator, edgeMaskWeights,
      edgeSelectedSum, colorMass]
  | cons d w ih =>
    have hs : colorScale w = (3 : ℤ)^colorMaskCount (colorBinaryMask w) := by
      rw [colorScale_eq, colorMaskCount_binary]
    have ih' := ih (j+1)
    by_cases hd : d = CarryColor.zero
    · subst hd
      have hzc : ¬ CarryColor.zero = c := fun h => hc h.symm
      have e1 : colorBinaryMask (CarryColor.zero :: w) =
          false :: colorBinaryMask w := rfl
      have e2 : colorNonzeros (CarryColor.zero :: w) = colorNonzeros w := by
        simp [colorNonzeros_cons]
      rw [e1, e2, edgeMaskWeights, ih', colorMass]
      simp only [hzc, ↓reduceIte]
      rw [pow_succ]
      ring
    · have e1 : colorBinaryMask (d :: w) = true :: colorBinaryMask w := by
        change decide (d ≠ CarryColor.zero) :: colorBinaryMask w = _
        simp [hd]
      have e2 : colorNonzeros (d :: w) = d :: colorNonzeros w := by
        simp [colorNonzeros_cons, hd]
      have e3 : colorIndicator c (d :: colorNonzeros w) =
          decide (d = c) :: colorIndicator c (colorNonzeros w) := rfl
      rw [e1, e2, e3, edgeMaskWeights, edgeSelectedSum, ih', colorMass, hs]
      by_cases hdc : d = c
      · simp only [hdc, decide_true, ↓reduceIte]
        rw [pow_succ]
        ring
      · simp only [hdc, decide_false, ↓reduceIte, Bool.false_eq_true]
        rw [pow_succ]
        ring

/-- The ordinal indices of an ordinal color list whose color is `c`. -/
def colorClass (c : CarryColor) (t : List CarryColor) : Finset ℕ :=
  (range t.length).filter (fun i => t.getD i CarryColor.zero = c)

theorem colorClass_subset (c : CarryColor) (t : List CarryColor) :
    colorClass c t ⊆ range t.length :=
  filter_subset _ _

/-- Membership in the class is just "the `i`-th entry is `c`". -/
theorem mem_colorClass_iff (c : CarryColor) (t : List CarryColor) (i : ℕ) :
    i ∈ colorClass c t ↔ t[i]? = some c := by
  rw [colorClass, mem_filter, mem_range, List.getD_eq_getElem?_getD]
  constructor
  · rintro ⟨hi, hg⟩
    rw [List.getElem?_eq_getElem hi] at hg ⊢
    simpa using hg
  · intro h
    obtain ⟨hi, _⟩ := List.getElem?_eq_some_iff.mp h
    exact ⟨hi, by rw [h]; rfl⟩

theorem edgeChoiceSet_colorIndicator (c : CarryColor) (t : List CarryColor) :
    edgeChoiceSet (colorIndicator c t) = colorClass c t := by
  simp only [edgeChoiceSet, colorClass, colorIndicator, List.length_map]
  apply filter_congr
  intro i hi
  have hi' := mem_range.mp hi
  simp [List.getD_eq_getElem?_getD, hi']

/-- Indexed mass formula, class form. -/
theorem colorMass_eq_classSum (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (w : List CarryColor) :
    colorMass c w =
      ∑ i ∈ colorClass c (colorNonzeros w), maskWeight (colorBinaryMask w) i := by
  have hlen : (colorIndicator c (colorNonzeros w)).length =
      (edgeMaskWeights 0 (colorBinaryMask w)).length := by
    rw [colorIndicator_length, colorNonzeros_length, edgeMaskWeights_length,
      colorMaskCount_binary]
  have h := edgeSelectedSum_colorIndicator c hc w 0
  rw [edgeSelectedSum_eq_subsetSum _ _ hlen, edgeChoiceSet_colorIndicator] at h
  simp only [pow_zero, one_mul] at h
  rw [← h]
  apply sum_congr rfl
  intro i hi
  have hi' : i < colorMaskCount (colorBinaryMask w) := by
    have hr := mem_range.mp (colorClass_subset _ _ hi)
    rw [colorNonzeros_length] at hr
    rw [colorMaskCount_binary]
    exact hr
  exact edgeMaskWeights_getD _ i hi'

/-- Indexed mass formula (manuscript thm:triangle, "partition the weights
`h_i` into three labeled sets"): for a nonzero color `c`, `colorMass c w`
is the sum of `h_i` over the ordinal indices `i < s` whose symbol is `c`. -/
theorem colorMass_indexed_ordinal (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (w : List CarryColor) :
    colorMass c w =
      ∑ i ∈ (range (colorOddCount w)).filter
          (fun i => (colorNonzeros w).getD i CarryColor.zero = c),
        maskWeight (colorBinaryMask w) i := by
  rw [colorMass_eq_classSum c hc w, colorClass, colorNonzeros_length]

/-- A nonzero color occurs in a word exactly when its class is nonempty. -/
theorem mem_iff_colorClass_nonempty (c : CarryColor) (hc : c ≠ CarryColor.zero)
    (w : List CarryColor) :
    c ∈ w ↔ (colorClass c (colorNonzeros w)).Nonempty := by
  constructor
  · intro h
    have hn : c ∈ colorNonzeros w := (mem_colorNonzeros_iff w c).mpr ⟨h, hc⟩
    obtain ⟨i, hi⟩ := List.mem_iff_getElem?.mp hn
    exact ⟨i, (mem_colorClass_iff c _ i).mpr hi⟩
  · rintro ⟨i, hi⟩
    have hn : c ∈ colorNonzeros w :=
      List.mem_iff_getElem?.mpr ⟨i, (mem_colorClass_iff c _ i).mp hi⟩
    exact ((mem_colorNonzeros_iff w c).mp hn).1

#print axioms edgeSelectedSum_colorIndicator
#print axioms mem_colorClass_iff
#print axioms colorMass_eq_classSum
#print axioms colorMass_indexed_ordinal
#print axioms mem_iff_colorClass_nonempty


/-! ## Ordered triples of index sets versus ordinal color lists -/

/-- Ordered triples `(S₁, S₂, S₃)` of pairwise disjoint, possibly empty,
subsets of `{0, …, n-1}` whose union is `{0, …, n-1}`. -/
def orderedTriples (n : ℕ) : Finset (Finset ℕ × Finset ℕ × Finset ℕ) :=
  ((range n).powerset ×ˢ (range n).powerset ×ˢ (range n).powerset).filter
    (fun P => Disjoint P.1 P.2.1 ∧ Disjoint P.1 P.2.2 ∧ Disjoint P.2.1 P.2.2 ∧
      P.1 ∪ P.2.1 ∪ P.2.2 = range n)

theorem mem_orderedTriples_iff (n : ℕ) (P : Finset ℕ × Finset ℕ × Finset ℕ) :
    P ∈ orderedTriples n ↔
      Disjoint P.1 P.2.1 ∧ Disjoint P.1 P.2.2 ∧ Disjoint P.2.1 P.2.2 ∧
        P.1 ∪ P.2.1 ∪ P.2.2 = range n := by
  rw [orderedTriples, mem_filter, mem_product, mem_product, mem_powerset,
    mem_powerset, mem_powerset]
  constructor
  · exact fun h => h.2
  · rintro ⟨h1, h2, h3, hu⟩
    refine ⟨⟨?_, ?_, ?_⟩, h1, h2, h3, hu⟩
    · rw [← hu]
      exact subset_union_left.trans subset_union_left
    · rw [← hu]
      exact subset_union_right.trans subset_union_left
    · rw [← hu]
      exact subset_union_right

/-- The ordinal color list of an ordered triple: index `i` receives `1` on
`S₁`, `ω` on `S₂` and `ω²` otherwise. -/
def tripleColors (n : ℕ) (P : Finset ℕ × Finset ℕ × Finset ℕ) : List CarryColor :=
  (List.range n).map (fun i =>
    if i ∈ P.1 then CarryColor.one
    else if i ∈ P.2.1 then CarryColor.omega else CarryColor.omegaSq)

/-- The ordered triple of color classes of an ordinal color list. -/
def colorTriple (t : List CarryColor) : Finset ℕ × Finset ℕ × Finset ℕ :=
  (colorClass CarryColor.one t, colorClass CarryColor.omega t,
    colorClass CarryColor.omegaSq t)

theorem tripleColors_length (n : ℕ) (P : Finset ℕ × Finset ℕ × Finset ℕ) :
    (tripleColors n P).length = n := by
  simp [tripleColors]

theorem tripleColors_ne_zero (n : ℕ) (P : Finset ℕ × Finset ℕ × Finset ℕ) :
    ∀ c ∈ tripleColors n P, c ≠ CarryColor.zero := by
  intro c hc
  obtain ⟨i, _, rfl⟩ := List.mem_map.mp hc
  split_ifs <;> decide

theorem mem_colorClass_tripleColors (n : ℕ) (P : Finset ℕ × Finset ℕ × Finset ℕ)
    (c : CarryColor) (i : ℕ) :
    i ∈ colorClass c (tripleColors n P) ↔
      i < n ∧ (if i ∈ P.1 then CarryColor.one
        else if i ∈ P.2.1 then CarryColor.omega else CarryColor.omegaSq) = c := by
  rw [mem_colorClass_iff]
  constructor
  · intro h
    obtain ⟨hi, hg⟩ := List.getElem?_eq_some_iff.mp h
    rw [tripleColors_length] at hi
    refine ⟨hi, ?_⟩
    simpa [tripleColors] using hg
  · rintro ⟨hi, hg⟩
    simp [tripleColors, hi, hg]

theorem colorClass_disjoint (c d : CarryColor) (h : c ≠ d) (t : List CarryColor) :
    Disjoint (colorClass c t) (colorClass d t) := by
  rw [disjoint_left]
  intro i hc hd
  exact h ((mem_filter.mp hc).2.symm.trans (mem_filter.mp hd).2)

theorem colorClass_union (t : List CarryColor)
    (hz : ∀ c ∈ t, c ≠ CarryColor.zero) :
    colorClass CarryColor.one t ∪ colorClass CarryColor.omega t ∪
      colorClass CarryColor.omegaSq t = range t.length := by
  ext i
  simp only [mem_union, mem_colorClass_iff, mem_range]
  constructor
  · rintro ((h | h) | h) <;> exact (List.getElem?_eq_some_iff.mp h).1
  · intro hi
    have hne : t[i] ≠ CarryColor.zero := hz _ (List.getElem_mem hi)
    rw [List.getElem?_eq_getElem hi]
    generalize t[i] = d at hne
    cases d <;> simp_all

/-- The color classes of a list of nonzero colors form an ordered triple. -/
theorem colorTriple_mem_orderedTriples (t : List CarryColor)
    (hz : ∀ c ∈ t, c ≠ CarryColor.zero) :
    colorTriple t ∈ orderedTriples t.length :=
  (mem_orderedTriples_iff _ _).mpr
    ⟨colorClass_disjoint _ _ (by decide) t, colorClass_disjoint _ _ (by decide) t,
      colorClass_disjoint _ _ (by decide) t, colorClass_union t hz⟩

/-- A list of nonzero colors is recovered from its color classes. -/
theorem tripleColors_colorTriple (t : List CarryColor)
    (hz : ∀ c ∈ t, c ≠ CarryColor.zero) :
    tripleColors t.length (colorTriple t) = t := by
  apply List.ext_getElem
  · exact tripleColors_length _ _
  · intro i h₁ h₂
    have hne : t[i] ≠ CarryColor.zero := hz _ (List.getElem_mem h₂)
    have h1 : i ∈ colorClass CarryColor.one t ↔ t[i] = CarryColor.one := by
      rw [mem_colorClass_iff, List.getElem?_eq_getElem h₂, Option.some.injEq]
    have h2 : i ∈ colorClass CarryColor.omega t ↔ t[i] = CarryColor.omega := by
      rw [mem_colorClass_iff, List.getElem?_eq_getElem h₂, Option.some.injEq]
    simp only [tripleColors, colorTriple, List.getElem_map, List.getElem_range, h1, h2]
    generalize t[i] = d at hne
    cases d <;> simp_all

/-- An ordered triple is recovered from its ordinal color list. -/
theorem colorTriple_tripleColors (n : ℕ) (P : Finset ℕ × Finset ℕ × Finset ℕ)
    (hP : P ∈ orderedTriples n) : colorTriple (tripleColors n P) = P := by
  obtain ⟨h12, h13, h23, hu⟩ := (mem_orderedTriples_iff n P).mp hP
  have hu' : ∀ i, (i ∈ P.1 ∨ i ∈ P.2.1) ∨ i ∈ P.2.2 ↔ i < n := by
    intro i
    rw [← mem_range, ← hu, mem_union, mem_union]
  have d12 : ∀ i, i ∈ P.1 → i ∉ P.2.1 := fun _ hi => disjoint_left.mp h12 hi
  have d13 : ∀ i, i ∈ P.1 → i ∉ P.2.2 := fun _ hi => disjoint_left.mp h13 hi
  have d23 : ∀ i, i ∈ P.2.1 → i ∉ P.2.2 := fun _ hi => disjoint_left.mp h23 hi
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · ext i
    simp only [colorTriple, mem_colorClass_tripleColors]
    have := hu' i; have := d12 i; have := d13 i; have := d23 i
    by_cases a1 : i ∈ P.1 <;> by_cases a2 : i ∈ P.2.1 <;> by_cases a3 : i ∈ P.2.2 <;>
      simp_all
  · ext i
    simp only [colorTriple, mem_colorClass_tripleColors]
    have := hu' i; have := d12 i; have := d13 i; have := d23 i
    by_cases a1 : i ∈ P.1 <;> by_cases a2 : i ∈ P.2.1 <;> by_cases a3 : i ∈ P.2.2 <;>
      simp_all
  · ext i
    simp only [colorTriple, mem_colorClass_tripleColors]
    have := hu' i; have := d12 i; have := d13 i; have := d23 i
    by_cases a1 : i ∈ P.1 <;> by_cases a2 : i ∈ P.2.1 <;> by_cases a3 : i ∈ P.2.2 <;>
      simp_all

#print axioms mem_orderedTriples_iff
#print axioms colorTriple_mem_orderedTriples
#print axioms tripleColors_colorTriple
#print axioms colorTriple_tripleColors


/-! ## Words with a prescribed itinerary versus ordered triples -/

/-- The ordered triple of a word: the sets of ordinal indices carrying the
colors `1`, `ω`, `ω²`. -/
def wordTriple (w : List CarryColor) : Finset ℕ × Finset ℕ × Finset ℕ :=
  colorTriple (colorNonzeros w)

/-- The word with itinerary `b` whose `i`-th nonzero symbol is `1` on `S₁`,
`ω` on `S₂` and `ω²` otherwise. -/
def tripleWord (b : List Bool) (P : Finset ℕ × Finset ℕ × Finset ℕ) :
    List CarryColor :=
  colorFill b (tripleColors (colorMaskCount b) P)

theorem wordTriple_mem_orderedTriples (w : List CarryColor) :
    wordTriple w ∈ orderedTriples (colorOddCount w) := by
  have h := colorTriple_mem_orderedTriples (colorNonzeros w) (colorNonzeros_ne_zero w)
  rwa [colorNonzeros_length] at h

theorem tripleWord_mask (b : List Bool) (P : Finset ℕ × Finset ℕ × Finset ℕ) :
    colorBinaryMask (tripleWord b P) = b :=
  colorFill_mask b _ (tripleColors_length _ _) (tripleColors_ne_zero _ _)

theorem tripleWord_wordTriple (w : List CarryColor) :
    tripleWord (colorBinaryMask w) (wordTriple w) = w := by
  have hl : colorMaskCount (colorBinaryMask w) = (colorNonzeros w).length := by
    rw [colorMaskCount_binary, colorNonzeros_length]
  rw [tripleWord, wordTriple, hl,
    tripleColors_colorTriple _ (colorNonzeros_ne_zero w), colorFill_colorNonzeros]

theorem wordTriple_tripleWord (b : List Bool) (P : Finset ℕ × Finset ℕ × Finset ℕ)
    (hP : P ∈ orderedTriples (colorMaskCount b)) :
    wordTriple (tripleWord b P) = P := by
  rw [wordTriple, tripleWord,
    colorNonzeros_colorFill b _ (tripleColors_length _ _) (tripleColors_ne_zero _ _),
    colorTriple_tripleColors _ _ hP]

/-- The three masses `A`, `B`, `G` of a word are the weight sums over the
three parts of its ordered triple. -/
theorem colorMass_wordTriple (w : List CarryColor) :
    colorMass CarryColor.one w =
        ∑ i ∈ (wordTriple w).1, maskWeight (colorBinaryMask w) i ∧
      colorMass CarryColor.omega w =
        ∑ i ∈ (wordTriple w).2.1, maskWeight (colorBinaryMask w) i ∧
      colorMass CarryColor.omegaSq w =
        ∑ i ∈ (wordTriple w).2.2, maskWeight (colorBinaryMask w) i :=
  ⟨colorMass_eq_classSum _ (by decide) w, colorMass_eq_classSum _ (by decide) w,
    colorMass_eq_classSum _ (by decide) w⟩

/-- Integral return criterion (manuscript eq:congruence) in ordinal-index
form, with the manuscript modulus `M = |D|`. -/
theorem colored_return_iff_wordTriple (w : List CarryColor) :
    (∃ x : Point, coloredFollows w x x) ↔
      ((maskDenom (colorBinaryMask w)).natAbs : ℤ) ∣
          (∑ i ∈ (wordTriple w).1, maskWeight (colorBinaryMask w) i) -
            (∑ i ∈ (wordTriple w).2.2, maskWeight (colorBinaryMask w) i) ∧
        ((maskDenom (colorBinaryMask w)).natAbs : ℤ) ∣
          (∑ i ∈ (wordTriple w).2.1, maskWeight (colorBinaryMask w) i) -
            (∑ i ∈ (wordTriple w).2.2, maskWeight (colorBinaryMask w) i) := by
  obtain ⟨h1, h2, h3⟩ := colorMass_wordTriple w
  rw [colored_partition_return_iff, colorDenom_eq_maskDenom, Int.natAbs_dvd,
    Int.natAbs_dvd, h1, h2, h3]

/-- Full support (all three nonzero colors occur) is exactly nonemptiness
of the three parts. -/
theorem colorFullSupport_iff_wordTriple (w : List CarryColor) :
    (∀ c : CarryColor, c ≠ CarryColor.zero → c ∈ w) ↔
      (wordTriple w).1.Nonempty ∧ (wordTriple w).2.1.Nonempty ∧
        (wordTriple w).2.2.Nonempty := by
  rw [colorFullSupport_iff, mem_iff_colorClass_nonempty _ (by decide),
    mem_iff_colorClass_nonempty _ (by decide),
    mem_iff_colorClass_nonempty _ (by decide)]
  rfl

#print axioms wordTriple_mem_orderedTriples
#print axioms tripleWord_mask
#print axioms tripleWord_wordTriple
#print axioms wordTriple_tripleWord
#print axioms colorMass_wordTriple
#print axioms colored_return_iff_wordTriple
#print axioms colorFullSupport_iff_wordTriple


/-! ## Manuscript cor:count, interior clause

`returnPartitions b` and `interiorPartitions b` are explicit computable
finite sets depending only on the itinerary `b`, through
`s = colorMaskCount b`, the weights `h_i = maskWeight b i` and the modulus
`M = |D| = (maskDenom b).natAbs`. -/

/-- Ordered triples `(S₁, S₂, S₃)` of pairwise disjoint, possibly empty,
subsets of `{0, …, s-1}` with union `{0, …, s-1}` whose weight sums
`A, B, G` satisfy `A ≡ B ≡ G (mod |D|)`. -/
def returnPartitions (b : List Bool) : Finset (Finset ℕ × Finset ℕ × Finset ℕ) :=
  (orderedTriples (colorMaskCount b)).filter (fun P =>
    ((maskDenom b).natAbs : ℤ) ∣
        (∑ i ∈ P.1, maskWeight b i) - (∑ i ∈ P.2.2, maskWeight b i) ∧
      ((maskDenom b).natAbs : ℤ) ∣
        (∑ i ∈ P.2.1, maskWeight b i) - (∑ i ∈ P.2.2, maskWeight b i))

/-- The ordered partitions of manuscript cor:count: ordered triples
`(S₁, S₂, S₃)` of pairwise disjoint NONEMPTY subsets of `{0, …, s-1}` with
union `{0, …, s-1}` whose weight sums satisfy `A ≡ B ≡ G (mod |D|)`. -/
def interiorPartitions (b : List Bool) :
    Finset (Finset ℕ × Finset ℕ × Finset ℕ) :=
  (returnPartitions b).filter (fun P =>
    P.1.Nonempty ∧ P.2.1.Nonempty ∧ P.2.2.Nonempty)

theorem mem_returnPartitions_iff (b : List Bool)
    (P : Finset ℕ × Finset ℕ × Finset ℕ) :
    P ∈ returnPartitions b ↔
      (Disjoint P.1 P.2.1 ∧ Disjoint P.1 P.2.2 ∧ Disjoint P.2.1 P.2.2 ∧
        P.1 ∪ P.2.1 ∪ P.2.2 = range (colorMaskCount b)) ∧
      ((maskDenom b).natAbs : ℤ) ∣
        (∑ i ∈ P.1, maskWeight b i) - (∑ i ∈ P.2.2, maskWeight b i) ∧
      ((maskDenom b).natAbs : ℤ) ∣
        (∑ i ∈ P.2.1, maskWeight b i) - (∑ i ∈ P.2.2, maskWeight b i) := by
  rw [returnPartitions, mem_filter, mem_orderedTriples_iff]

theorem mem_interiorPartitions_iff (b : List Bool)
    (P : Finset ℕ × Finset ℕ × Finset ℕ) :
    P ∈ interiorPartitions b ↔
      (P.1.Nonempty ∧ P.2.1.Nonempty ∧ P.2.2.Nonempty) ∧
      (Disjoint P.1 P.2.1 ∧ Disjoint P.1 P.2.2 ∧ Disjoint P.2.1 P.2.2 ∧
        P.1 ∪ P.2.1 ∪ P.2.2 = range (colorMaskCount b)) ∧
      ((maskDenom b).natAbs : ℤ) ∣
        (∑ i ∈ P.1, maskWeight b i) - (∑ i ∈ P.2.2, maskWeight b i) ∧
      ((maskDenom b).natAbs : ℤ) ∣
        (∑ i ∈ P.2.1, maskWeight b i) - (∑ i ∈ P.2.2, maskWeight b i) := by
  rw [interiorPartitions, mem_filter, mem_returnPartitions_iff]
  tauto

/-- The congruence condition in the manuscript form
`A ≡ G` and `B ≡ G (mod |D|)`. -/
theorem mem_interiorPartitions_iff_modEq (b : List Bool)
    (P : Finset ℕ × Finset ℕ × Finset ℕ) :
    P ∈ interiorPartitions b ↔
      (P.1.Nonempty ∧ P.2.1.Nonempty ∧ P.2.2.Nonempty) ∧
      (Disjoint P.1 P.2.1 ∧ Disjoint P.1 P.2.2 ∧ Disjoint P.2.1 P.2.2 ∧
        P.1 ∪ P.2.1 ∪ P.2.2 = range (colorMaskCount b)) ∧
      (∑ i ∈ P.1, maskWeight b i) ≡ (∑ i ∈ P.2.2, maskWeight b i)
        [ZMOD ((maskDenom b).natAbs : ℤ)] ∧
      (∑ i ∈ P.2.1, maskWeight b i) ≡ (∑ i ∈ P.2.2, maskWeight b i)
        [ZMOD ((maskDenom b).natAbs : ℤ)] := by
  rw [mem_interiorPartitions_iff, Int.modEq_comm, Int.modEq_iff_dvd,
    Int.modEq_comm (a := ∑ i ∈ P.2.1, maskWeight b i), Int.modEq_iff_dvd]

/-- Three pairwise disjoint nonempty parts need at least three indices:
an itinerary with fewer than three nonzero symbols has no interior
partition. -/
theorem three_le_of_mem_interiorPartitions (b : List Bool)
    (P : Finset ℕ × Finset ℕ × Finset ℕ) (h : P ∈ interiorPartitions b) :
    3 ≤ colorMaskCount b := by
  obtain ⟨⟨n1, n2, n3⟩, ⟨d12, d13, d23, hu⟩, _, _⟩ :=
    (mem_interiorPartitions_iff b P).mp h
  have hc := congrArg card hu
  rw [card_range, card_union_of_disjoint (disjoint_union_left.mpr ⟨d13, d23⟩),
    card_union_of_disjoint d12] at hc
  have c1 := card_pos.mpr n1
  have c2 := card_pos.mpr n2
  have c3 := card_pos.mpr n3
  omega

/-- Degenerate case `s = 0` (the zero word): the only ordered triple is
`(∅, ∅, ∅)`, and it satisfies the congruence. -/
theorem returnPartitions_of_maskCount_zero (b : List Bool)
    (h : colorMaskCount b = 0) : returnPartitions b = {(∅, ∅, ∅)} := by
  ext P
  rw [mem_returnPartitions_iff, mem_singleton, h, range_zero]
  constructor
  · rintro ⟨⟨_, _, _, hu⟩, _, _⟩
    rw [union_eq_empty, union_eq_empty] at hu
    exact Prod.ext hu.1.1 (Prod.ext hu.1.2 hu.2)
  · rintro rfl
    simp

/-- Marked returning words with itinerary `b` correspond bijectively to
ordered triples satisfying the congruence. -/
theorem integralReturnWords_card_partitions (b : List Bool) :
    (integralReturnWords b).card = (returnPartitions b).card := by
  apply card_nbij' wordTriple (tripleWord b)
  · intro w hw
    obtain ⟨hm, hr⟩ := (mem_integralReturnWords_iff b w).mp (mem_coe.mp hw)
    have hT := wordTriple_mem_orderedTriples w
    have hd := (colored_return_iff_wordTriple w).mp hr
    rw [← colorMaskCount_binary, hm] at hT
    rw [hm] at hd
    exact mem_coe.mpr (mem_filter.mpr ⟨hT, hd⟩)
  · intro P hP
    obtain ⟨hT, hd⟩ := mem_filter.mp (mem_coe.mp hP)
    refine mem_coe.mpr ((mem_integralReturnWords_iff b _).mpr
      ⟨tripleWord_mask b P, ?_⟩)
    rw [colored_return_iff_wordTriple, tripleWord_mask, wordTriple_tripleWord b P hT]
    exact hd
  · intro w hw
    obtain ⟨hm, _⟩ := (mem_integralReturnWords_iff b w).mp (mem_coe.mp hw)
    rw [← hm]
    exact tripleWord_wordTriple w
  · intro P hP
    exact wordTriple_tripleWord b P (mem_filter.mp (mem_coe.mp hP)).1

/-- Marked interior words with itinerary `b` correspond bijectively to
ordered partitions into three nonempty parts satisfying the congruence. -/
theorem integralInteriorWords_card_partitions (b : List Bool) :
    (integralInteriorWords b).card = (interiorPartitions b).card := by
  apply card_nbij' wordTriple (tripleWord b)
  · intro w hw
    obtain ⟨hm, hs, hr⟩ := (mem_integralInteriorWords_iff b w).mp (mem_coe.mp hw)
    have hT := wordTriple_mem_orderedTriples w
    have hd := (colored_return_iff_wordTriple w).mp hr
    rw [← colorMaskCount_binary, hm] at hT
    rw [hm] at hd
    exact mem_coe.mpr (mem_filter.mpr ⟨mem_filter.mpr ⟨hT, hd⟩,
      (colorFullSupport_iff_wordTriple w).mp hs⟩)
  · intro P hP
    obtain ⟨hR, hne⟩ := mem_filter.mp (mem_coe.mp hP)
    obtain ⟨hT, hd⟩ := mem_filter.mp hR
    refine mem_coe.mpr ((mem_integralInteriorWords_iff b _).mpr
      ⟨tripleWord_mask b P, ?_, ?_⟩)
    · rw [colorFullSupport_iff_wordTriple, wordTriple_tripleWord b P hT]
      exact hne
    · rw [colored_return_iff_wordTriple, tripleWord_mask,
        wordTriple_tripleWord b P hT]
      exact hd
  · intro w hw
    obtain ⟨hm, _⟩ := (mem_integralInteriorWords_iff b w).mp (mem_coe.mp hw)
    rw [← hm]
    exact tripleWord_wordTriple w
  · intro P hP
    exact wordTriple_tripleWord b P
      (mem_filter.mp (mem_filter.mp (mem_coe.mp hP)).1).1

/-- All integral returning points: the number of integral points `x` with
`F^k(x) = x` and `k`-step binary itinerary `b` is the number of ordered
triples of pairwise disjoint (possibly empty) index sets covering
`{0, …, s-1}` with `A ≡ B ≡ G (mod |D|)`. -/
theorem integralReturnPoints_card_partitions (b : List Bool) :
    (integralReturnPoints b).card = (returnPartitions b).card := by
  rw [integralReturnPoints_card_words, integralReturnWords_card_partitions]

/-- Manuscript cor:count, interior clause: the number of integral interior
returning points with itinerary `b` is the number of ordered partitions of
`{0, …, s-1}` into three nonempty subsets with `A ≡ B ≡ G (mod |D|)`. -/
theorem integralInteriorPoints_card_partitions (b : List Bool) :
    (integralInteriorPoints b).card = (interiorPartitions b).card := by
  rw [integralInteriorPoints_card, integralInteriorWords_card_partitions]

#print axioms mem_returnPartitions_iff
#print axioms mem_interiorPartitions_iff
#print axioms mem_interiorPartitions_iff_modEq
#print axioms three_le_of_mem_interiorPartitions
#print axioms returnPartitions_of_maskCount_zero
#print axioms integralReturnWords_card_partitions
#print axioms integralInteriorWords_card_partitions
#print axioms integralReturnPoints_card_partitions
#print axioms integralInteriorPoints_card_partitions


/-! ## The six label permutations act freely, directly on partitions

`Entropy.lean` proves `6 ∣ #(interior points)` through relabeling orbits of
marked words.  Here the same divisibility is proved directly on the
partition side by permuting the three parts: rotating the parts moves the
part containing the index `0` to the first place, and exchanging the last
two parts orders their least elements.  This exhibits an explicit family of
representatives, one for each unordered partition. -/

/-- Cyclic rotation of the three parts preserves the interior partitions. -/
theorem interiorPartitions_rotate (b : List Bool)
    (P : Finset ℕ × Finset ℕ × Finset ℕ) (h : P ∈ interiorPartitions b) :
    (P.2.1, P.2.2, P.1) ∈ interiorPartitions b := by
  obtain ⟨⟨n1, n2, n3⟩, ⟨d12, d13, d23, hu⟩, hA, hB⟩ :=
    (mem_interiorPartitions_iff b P).mp h
  refine (mem_interiorPartitions_iff b _).mpr
    ⟨⟨n2, n3, n1⟩, ⟨d23, d12.symm, d13.symm, ?_⟩, ?_, ?_⟩
  · rw [← hu]
    ext i
    simp only [mem_union]
    tauto
  · have hd := dvd_sub hB hA
    rwa [sub_sub_sub_cancel_right] at hd
  · have hd := (dvd_neg (a := ((maskDenom b).natAbs : ℤ))).mpr hA
    rwa [neg_sub] at hd

/-- Exchanging the last two parts preserves the interior partitions. -/
theorem interiorPartitions_swap (b : List Bool)
    (P : Finset ℕ × Finset ℕ × Finset ℕ) (h : P ∈ interiorPartitions b) :
    (P.1, P.2.2, P.2.1) ∈ interiorPartitions b := by
  obtain ⟨⟨n1, n2, n3⟩, ⟨d12, d13, d23, hu⟩, hA, hB⟩ :=
    (mem_interiorPartitions_iff b P).mp h
  refine (mem_interiorPartitions_iff b _).mpr
    ⟨⟨n1, n3, n2⟩, ⟨d13, d12, d23.symm, ?_⟩, ?_, ?_⟩
  · rw [← hu]
    ext i
    simp only [mem_union]
    tauto
  · have hd := dvd_sub hA hB
    rwa [sub_sub_sub_cancel_right] at hd
  · have hd := (dvd_neg (a := ((maskDenom b).natAbs : ℤ))).mpr hB
    rwa [neg_sub] at hd

/-- Canonical representatives of the unordered partitions: the first part
contains the index `0` and the least element of the second part is smaller
than the least element of the third. -/
def interiorPartitionReps (b : List Bool) :
    Finset (Finset ℕ × Finset ℕ × Finset ℕ) :=
  (interiorPartitions b).filter (fun P => 0 ∈ P.1 ∧ P.2.1.min < P.2.2.min)

/-- The index `0` lies in one of the three parts of an interior partition. -/
theorem interiorPartitions_zero_mem (b : List Bool)
    (P : Finset ℕ × Finset ℕ × Finset ℕ) (h : P ∈ interiorPartitions b) :
    0 ∈ P.1 ∨ 0 ∈ P.2.1 ∨ 0 ∈ P.2.2 := by
  obtain ⟨⟨⟨i, hi⟩, _, _⟩, ⟨_, _, _, hu⟩, _, _⟩ :=
    (mem_interiorPartitions_iff b P).mp h
  have hi' : i ∈ range (colorMaskCount b) := by
    rw [← hu]
    exact mem_union_left _ (mem_union_left _ hi)
  have h0 : 0 ∈ range (colorMaskCount b) :=
    mem_range.mpr (Nat.zero_lt_of_lt (mem_range.mp hi'))
  rw [← hu, mem_union, mem_union] at h0
  tauto

/-- The least elements of the last two parts are different. -/
theorem interiorPartitions_min_ne (b : List Bool)
    (P : Finset ℕ × Finset ℕ × Finset ℕ) (h : P ∈ interiorPartitions b) :
    P.2.1.min ≠ P.2.2.min := by
  intro hEq
  obtain ⟨⟨_, n2, _⟩, ⟨_, _, d23, _⟩, _, _⟩ := (mem_interiorPartitions_iff b P).mp h
  obtain ⟨a, ha⟩ := Finset.min_of_nonempty n2
  have h2 : a ∈ P.2.1 := Finset.mem_of_min ha
  have h3 : a ∈ P.2.2 := Finset.mem_of_min (hEq ▸ ha)
  exact disjoint_left.mp d23 h2 h3

/-- The interior partitions fall into six classes of equal size, each in
bijection with the representatives: the six permutations of the three
labels act freely. -/
theorem interiorPartitions_card_eq_six_mul (b : List Bool) :
    (interiorPartitions b).card = 6 * (interiorPartitionReps b).card := by
  have hmem : ∀ P ∈ interiorPartitions b,
      Disjoint P.1 P.2.1 ∧ Disjoint P.1 P.2.2 ∧ Disjoint P.2.1 P.2.2 :=
    fun P hP => by
      obtain ⟨_, ⟨d12, d13, d23, _⟩, _, _⟩ := (mem_interiorPartitions_iff b P).mp hP
      exact ⟨d12, d13, d23⟩
  -- the three classes according to the part containing the index `0`
  have hsplit : interiorPartitions b =
      (interiorPartitions b).filter (fun P => 0 ∈ P.1) ∪
        (interiorPartitions b).filter (fun P => 0 ∈ P.2.1) ∪
        (interiorPartitions b).filter (fun P => 0 ∈ P.2.2) := by
    ext P
    simp only [mem_union, mem_filter]
    constructor
    · intro hP
      rcases interiorPartitions_zero_mem b P hP with h | h | h
      · exact Or.inl (Or.inl ⟨hP, h⟩)
      · exact Or.inl (Or.inr ⟨hP, h⟩)
      · exact Or.inr ⟨hP, h⟩
    · rintro ((h | h) | h) <;> exact h.1
  have hd12 : Disjoint ((interiorPartitions b).filter (fun P => 0 ∈ P.1))
      ((interiorPartitions b).filter (fun P => 0 ∈ P.2.1)) := by
    rw [disjoint_left]
    intro P h1 h2
    obtain ⟨hP, a1⟩ := mem_filter.mp h1
    exact disjoint_left.mp (hmem P hP).1 a1 (mem_filter.mp h2).2
  have hd3 : Disjoint ((interiorPartitions b).filter (fun P => 0 ∈ P.1) ∪
      (interiorPartitions b).filter (fun P => 0 ∈ P.2.1))
      ((interiorPartitions b).filter (fun P => 0 ∈ P.2.2)) := by
    rw [disjoint_union_left, disjoint_left, disjoint_left]
    constructor
    · intro P h1 h3
      obtain ⟨hP, a1⟩ := mem_filter.mp h1
      exact disjoint_left.mp (hmem P hP).2.1 a1 (mem_filter.mp h3).2
    · intro P h2 h3
      obtain ⟨hP, a2⟩ := mem_filter.mp h2
      exact disjoint_left.mp (hmem P hP).2.2 a2 (mem_filter.mp h3).2
  -- rotating the parts identifies the three classes
  have h21 : ((interiorPartitions b).filter (fun P => 0 ∈ P.2.1)).card =
      ((interiorPartitions b).filter (fun P => 0 ∈ P.1)).card := by
    apply card_nbij' (fun P => (P.2.1, P.2.2, P.1)) (fun P => (P.2.2, P.1, P.2.1))
    · intro P hP
      obtain ⟨hT, h0⟩ := mem_filter.mp (mem_coe.mp hP)
      exact mem_coe.mpr (mem_filter.mpr ⟨interiorPartitions_rotate b P hT, h0⟩)
    · intro P hP
      obtain ⟨hT, h0⟩ := mem_filter.mp (mem_coe.mp hP)
      exact mem_coe.mpr (mem_filter.mpr
        ⟨interiorPartitions_rotate b _ (interiorPartitions_rotate b P hT), h0⟩)
    · intro P _
      rfl
    · intro P _
      rfl
  have h31 : ((interiorPartitions b).filter (fun P => 0 ∈ P.2.2)).card =
      ((interiorPartitions b).filter (fun P => 0 ∈ P.1)).card := by
    apply card_nbij' (fun P => (P.2.2, P.1, P.2.1)) (fun P => (P.2.1, P.2.2, P.1))
    · intro P hP
      obtain ⟨hT, h0⟩ := mem_filter.mp (mem_coe.mp hP)
      exact mem_coe.mpr (mem_filter.mpr
        ⟨interiorPartitions_rotate b _ (interiorPartitions_rotate b P hT), h0⟩)
    · intro P hP
      obtain ⟨hT, h0⟩ := mem_filter.mp (mem_coe.mp hP)
      exact mem_coe.mpr (mem_filter.mpr ⟨interiorPartitions_rotate b P hT, h0⟩)
    · intro P _
      rfl
    · intro P _
      rfl
  -- exchanging the last two parts halves the first class
  have hrep : interiorPartitionReps b =
      ((interiorPartitions b).filter (fun P => 0 ∈ P.1)).filter
        (fun P => P.2.1.min < P.2.2.min) := by
    rw [interiorPartitionReps, filter_filter]
  have hhalf : (((interiorPartitions b).filter (fun P => 0 ∈ P.1)).filter
        (fun P => ¬ P.2.1.min < P.2.2.min)).card =
      (((interiorPartitions b).filter (fun P => 0 ∈ P.1)).filter
        (fun P => P.2.1.min < P.2.2.min)).card := by
    apply card_nbij' (fun P => (P.1, P.2.2, P.2.1)) (fun P => (P.1, P.2.2, P.2.1))
    · intro P hP
      obtain ⟨hP1, hlt⟩ := mem_filter.mp (mem_coe.mp hP)
      obtain ⟨hT, h0⟩ := mem_filter.mp hP1
      refine mem_coe.mpr (mem_filter.mpr
        ⟨mem_filter.mpr ⟨interiorPartitions_swap b P hT, h0⟩, ?_⟩)
      exact lt_of_le_of_ne (not_lt.mp hlt) (interiorPartitions_min_ne b P hT).symm
    · intro P hP
      obtain ⟨hP1, hlt⟩ := mem_filter.mp (mem_coe.mp hP)
      obtain ⟨hT, h0⟩ := mem_filter.mp hP1
      refine mem_coe.mpr (mem_filter.mpr
        ⟨mem_filter.mpr ⟨interiorPartitions_swap b P hT, h0⟩, ?_⟩)
      exact lt_asymm hlt
    · intro P _
      rfl
    · intro P _
      rfl
  have hfirst := card_filter_add_card_filter_not
    (s := (interiorPartitions b).filter (fun P => 0 ∈ P.1))
    (fun P => P.2.1.min < P.2.2.min)
  have hcard : (interiorPartitions b).card =
      ((interiorPartitions b).filter (fun P => 0 ∈ P.1)).card +
        ((interiorPartitions b).filter (fun P => 0 ∈ P.2.1)).card +
        ((interiorPartitions b).filter (fun P => 0 ∈ P.2.2)).card := by
    rw [← card_union_of_disjoint hd12, ← card_union_of_disjoint hd3, ← hsplit]
  rw [hrep]
  omega

/-- Manuscript cor:count, "in particular it is divisible by six", proved
directly on the partition side. -/
theorem interiorPartitions_six_dvd (b : List Bool) :
    6 ∣ (interiorPartitions b).card :=
  ⟨_, interiorPartitions_card_eq_six_mul b⟩

/-- The number of integral interior returning points is six times the
number of representative (unordered) partitions. -/
theorem integralInteriorPoints_card_eq_six_mul (b : List Bool) :
    (integralInteriorPoints b).card = 6 * (interiorPartitionReps b).card := by
  rw [integralInteriorPoints_card_partitions, interiorPartitions_card_eq_six_mul]

/-- Purely combinatorial form of the total count: for `s > 0`, the ordered
triples satisfying the congruence are the three vertices and the
`3 (Z_w - 2)` edge triples (present exactly when `M ∣ H`) together with
the interior partitions. -/
theorem returnPartitions_card (b : List Bool) (hs : 0 < colorMaskCount b) :
    (returnPartitions b).card =
      (if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then
        3 + 3 * (maskZeroCount b - 2) else 0) +
        (interiorPartitions b).card := by
  rw [← integralReturnPoints_card_partitions, ← integralInteriorPoints_card_partitions]
  exact integralReturnPoints_card b hs

#print axioms interiorPartitions_rotate
#print axioms interiorPartitions_swap
#print axioms interiorPartitions_card_eq_six_mul
#print axioms interiorPartitions_six_dvd
#print axioms integralInteriorPoints_card_eq_six_mul
#print axioms returnPartitions_card

end ColoredCarry
