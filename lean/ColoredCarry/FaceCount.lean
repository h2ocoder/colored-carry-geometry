import ColoredCarry.InteriorCount
import ColoredCarry.TriangleFaces
import Mathlib.Data.Set.Card

/-!
# Geometric form of manuscript cor:count

`EdgeCount.lean` counts integral returning points by the arithmetic support
class of their colored word (one, two or three nonzero colors), and
`TriangleFaces.lean` proves that this class is the face of the carry
triangle containing the point.  This file joins the two:

* `mem_integralReturnPoints_iff_orbit`: the finite set
  `integralReturnPoints b` is exactly the set of lattice points `x` with
  `F^k(x) = x` whose first `k` binary symbols are `b` (no auxiliary word);
* the three support classes are exactly the returning points at a vertex,
  in an open edge, and in the topological interior of the triangle
  `conv{ρ, ρω, ρω²}`, `ρ = H/D`;
* cor:count as statements about these geometric sets
  (`ncard_vertexReturns`, `ncard_openEdgeReturns`, `ncard_interiorReturns`).

Throughout, `0 < colorMaskCount b` (at least one nonzero symbol) is the
nondegeneracy hypothesis of thm:triangle.  Returning points are counted for
the given length `k = b.length`; `k` need not be the least period.
-/

namespace ColoredCarry

open Finset

/-! ## Returning points without an auxiliary word -/

/-- The colors of the first `k` points of the orbit of `x`. -/
def colorItinerary : ℕ → Point → List CarryColor
  | 0, _ => []
  | k+1, x => colorOf x :: colorItinerary k (step x)

theorem colorItinerary_length (k : ℕ) (x : Point) :
    (colorItinerary k x).length = k := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih => simp [colorItinerary, ih]

theorem orbit_step (z : Point) (n : ℕ) : orbit (step z) n = orbit z (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg step ih

/-- Every point follows its own color itinerary. -/
theorem coloredFollows_colorItinerary (k : ℕ) (x : Point) :
    coloredFollows (colorItinerary k x) x (orbit x k) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    refine ⟨rfl, ?_⟩
    rw [← orbit_step]
    exact ih (step x)

/-- A followed word is the color itinerary. -/
theorem eq_colorItinerary_of_follows (w : List CarryColor) (x y : Point)
    (h : coloredFollows w x y) : w = colorItinerary w.length x := by
  induction w generalizing x with
  | nil => rfl
  | cons c w ih =>
    obtain ⟨hc, hw⟩ := h
    change c :: w = colorOf x :: colorItinerary w.length (step x)
    rw [hc, ← ih (step x) hw]

theorem binaryOdd_eq_decide (z : Point) :
    binaryOdd z = decide (colorOf z ≠ CarryColor.zero) := by
  unfold binaryOdd colorOf
  by_cases h1 : z.1 % 2 = 0 <;> by_cases h2 : z.2 % 2 = 0 <;> simp [h1, h2]

/-- The binary mask of the color itinerary is the binary code of the orbit. -/
theorem colorBinaryMask_colorItinerary (k : ℕ) (x : Point) :
    colorBinaryMask (colorItinerary k x) = (List.range k).map (code x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    have h : colorBinaryMask (colorItinerary (k+1) x) =
        decide (colorOf x ≠ CarryColor.zero) ::
          colorBinaryMask (colorItinerary k (step x)) := rfl
    rw [h, ih (step x), List.range_succ_eq_map, List.map_cons, List.map_map]
    congr 1
    · exact (binaryOdd_eq_decide x).symm
    · apply List.map_congr_left
      intro i _
      simp only [Function.comp, code]
      rw [orbit_step]

/-- `integralReturnPoints b` is exactly the set of lattice points returning
to themselves after `k = b.length` steps with binary itinerary `b`. -/
theorem mem_integralReturnPoints_iff_orbit (b : List Bool) (hb : b ≠ [])
    (x : Point) :
    x ∈ integralReturnPoints b ↔
      orbit x b.length = x ∧ (List.range b.length).map (code x) = b := by
  rw [mem_integralReturnPoints_iff b hb]
  constructor
  · rintro ⟨w, hm, hr⟩
    have hl : w.length = b.length := by
      simpa [colorBinaryMask] using congrArg List.length hm
    have hw := eq_colorItinerary_of_follows w x x hr
    refine ⟨hl ▸ colored_follows_endpoint w x x hr, ?_⟩
    rw [← hl, ← colorBinaryMask_colorItinerary, ← hw, hm]
  · rintro ⟨ho, hc⟩
    refine ⟨colorItinerary b.length x, ?_, ?_⟩
    · rw [colorBinaryMask_colorItinerary, hc]
    · have h := coloredFollows_colorItinerary b.length x
      rwa [ho] at h

#print axioms coloredFollows_colorItinerary
#print axioms eq_colorItinerary_of_follows
#print axioms colorBinaryMask_colorItinerary
#print axioms mem_integralReturnPoints_iff_orbit


/-! ## The carry triangle of a binary itinerary -/

/-- The lattice point `a + b ω` as a point of the real plane. -/
def realPoint (x : Point) : ℝ × ℝ := ((x.1 : ℝ), (x.2 : ℝ))

/-- `ρ = H / D` for a binary itinerary. -/
noncomputable def maskRatio (b : List Bool) : ℝ :=
  (maskTotal b : ℝ) / (maskDenom b : ℝ)

theorem triangleRatio_eq_maskRatio (w : List CarryColor) :
    triangleRatio w = maskRatio (colorBinaryMask w) := by
  rw [triangleRatio, maskRatio, colorWeightSum_eq_maskTotal, colorDenom_eq_maskDenom]

theorem colorsUsed_eq_colorSupport (w : List CarryColor) :
    colorsUsed w = colorSupport w := by
  ext c
  rw [mem_colorsUsed_iff, mem_colorSupport_iff]

theorem colorsUsed_card_eq_colorSupportCount (w : List CarryColor) :
    (colorsUsed w).card = colorSupportCount w := by
  rw [colorsUsed_eq_colorSupport, colorSupportCount]

/-- The three vertices `ρ, ρω, ρω²` of the triangle of `b`. -/
noncomputable def maskVertices (b : List Bool) : Set (ℝ × ℝ) :=
  {eisVertex (maskRatio b) .one, eisVertex (maskRatio b) .omega,
    eisVertex (maskRatio b) .omegaSq}

/-- The union of the three open edges of the triangle of `b`. -/
noncomputable def maskOpenEdges (b : List Bool) : Set (ℝ × ℝ) :=
  openSegment ℝ (eisVertex (maskRatio b) .one) (eisVertex (maskRatio b) .omega) ∪
    openSegment ℝ (eisVertex (maskRatio b) .omega) (eisVertex (maskRatio b) .omegaSq) ∪
    openSegment ℝ (eisVertex (maskRatio b) .omegaSq) (eisVertex (maskRatio b) .one)

private theorem oddCount_pos_of_mask {b : List Bool} (hs : 0 < colorMaskCount b)
    {w : List CarryColor} (hm : colorBinaryMask w = b) : 0 < colorOddCount w := by
  rw [← colorMaskCount_binary, hm]; exact hs

private theorem ne_nil_of_maskCount_pos {b : List Bool} (hs : 0 < colorMaskCount b) :
    b ≠ [] := by
  rintro rfl
  simp [colorMaskCount] at hs

/-- Every returning point lies in the closed triangle. -/
theorem realPoint_mem_triangle_of_return (b : List Bool) (hs : 0 < colorMaskCount b)
    (x : Point) (hx : x ∈ integralReturnPoints b) :
    realPoint x ∈ eisTriangle (maskRatio b) := by
  obtain ⟨w, hm, hr⟩ :=
    (mem_integralReturnPoints_iff b (ne_nil_of_maskCount_pos hs) x).mp hx
  have h := return_mem_carryTriangle w (oddCount_pos_of_mask hs hm) x hr
  rwa [carryTriangle_eq, triangleRatio_eq_maskRatio, hm] at h

/-- Support class 3 = returning points in the topological interior. -/
theorem mem_returnPointsWithSupport_three_iff_interior (b : List Bool)
    (hs : 0 < colorMaskCount b) (x : Point) :
    x ∈ returnPointsWithSupport b 3 ↔
      x ∈ integralReturnPoints b ∧
        realPoint x ∈ interior (eisTriangle (maskRatio b)) := by
  have hb := ne_nil_of_maskCount_pos hs
  rw [mem_returnPointsWithSupport_iff b hb, mem_integralReturnPoints_iff b hb]
  have key : ∀ w : List CarryColor, colorBinaryMask w = b → coloredFollows w x x →
      (realPoint x ∈ interior (eisTriangle (maskRatio b)) ↔
        colorSupportCount w = 3) := by
    intro w hm hr
    have h := return_mem_interior_iff w (oddCount_pos_of_mask hs hm) x hr
    rw [carryTriangle_eq, triangleRatio_eq_maskRatio, hm] at h
    rw [colorSupportCount_eq_three_iff]
    exact h
  constructor
  · rintro ⟨w, hm, h3, hr⟩
    exact ⟨⟨w, hm, hr⟩, (key w hm hr).mpr h3⟩
  · rintro ⟨⟨w, hm, hr⟩, hi⟩
    exact ⟨w, hm, (key w hm hr).mp hi, hr⟩

/-- Support class 1 = returning points at a vertex. -/
theorem mem_returnPointsWithSupport_one_iff_vertex (b : List Bool)
    (hs : 0 < colorMaskCount b) (x : Point) :
    x ∈ returnPointsWithSupport b 1 ↔
      x ∈ integralReturnPoints b ∧ realPoint x ∈ maskVertices b := by
  have hb := ne_nil_of_maskCount_pos hs
  rw [mem_returnPointsWithSupport_iff b hb, mem_integralReturnPoints_iff b hb]
  have key : ∀ w : List CarryColor, colorBinaryMask w = b → coloredFollows w x x →
      (realPoint x ∈ maskVertices b ↔ colorSupportCount w = 1) := by
    intro w hm hr
    have hv : ∀ c : CarryColor, c ≠ .zero →
        (realPoint x = eisVertex (maskRatio b) c ↔
          c ∈ w ∧ ∀ d : CarryColor, d ≠ .zero → d ≠ c → d ∉ w) := by
      intro c hc
      have h := return_eq_vertex_iff w (oddCount_pos_of_mask hs hm) x hr hc
      rwa [triangleVertex_eq, triangleRatio_eq_maskRatio, hm] at h
    rw [colorSupportCount_eq_one_iff, maskVertices, Set.mem_insert_iff,
      Set.mem_insert_iff, Set.mem_singleton_iff, hv .one (by decide),
      hv .omega (by decide), hv .omegaSq (by decide)]
    constructor
    · rintro (⟨h, hd⟩ | ⟨h, hd⟩ | ⟨h, hd⟩)
      · exact Or.inl ⟨h, hd _ (by decide) (by decide), hd _ (by decide) (by decide)⟩
      · exact Or.inr (Or.inl ⟨h, hd _ (by decide) (by decide),
          hd _ (by decide) (by decide)⟩)
      · exact Or.inr (Or.inr ⟨h, hd _ (by decide) (by decide),
          hd _ (by decide) (by decide)⟩)
    · rintro (⟨h, h2, h3⟩ | ⟨h, h1, h3⟩ | ⟨h, h1, h2⟩)
      · refine Or.inl ⟨h, fun d hd hdc => ?_⟩
        cases d <;> simp_all
      · refine Or.inr (Or.inl ⟨h, fun d hd hdc => ?_⟩)
        cases d <;> simp_all
      · refine Or.inr (Or.inr ⟨h, fun d hd hdc => ?_⟩)
        cases d <;> simp_all
  constructor
  · rintro ⟨w, hm, h1, hr⟩
    exact ⟨⟨w, hm, hr⟩, (key w hm hr).mpr h1⟩
  · rintro ⟨⟨w, hm, hr⟩, hi⟩
    exact ⟨w, hm, (key w hm hr).mp hi, hr⟩

/-- Support class 2 = returning points in the relative interior of an edge. -/
theorem mem_returnPointsWithSupport_two_iff_openEdge (b : List Bool)
    (hs : 0 < colorMaskCount b) (x : Point) :
    x ∈ returnPointsWithSupport b 2 ↔
      x ∈ integralReturnPoints b ∧ realPoint x ∈ maskOpenEdges b := by
  have hb := ne_nil_of_maskCount_pos hs
  rw [mem_returnPointsWithSupport_iff b hb, mem_integralReturnPoints_iff b hb]
  have key : ∀ w : List CarryColor, colorBinaryMask w = b → coloredFollows w x x →
      (realPoint x ∈ maskOpenEdges b ↔ colorSupportCount w = 2) := by
    intro w hm hr
    have he : ∀ a c g : CarryColor, a ≠ .zero → c ≠ .zero → g ≠ .zero →
        a ≠ c → a ≠ g → c ≠ g →
        (realPoint x ∈ openSegment ℝ (eisVertex (maskRatio b) a)
            (eisVertex (maskRatio b) c) ↔ a ∈ w ∧ c ∈ w ∧ g ∉ w) := by
      intro a c g ha hc hg hac hag hcg
      have h := return_mem_openSegment_iff w (oddCount_pos_of_mask hs hm) x hr
        ha hc hg hac hag hcg
      rwa [triangleVertex_eq, triangleVertex_eq, triangleRatio_eq_maskRatio, hm] at h
    rw [colorSupportCount_eq_two_iff, maskOpenEdges, Set.mem_union, Set.mem_union,
      he .one .omega .omegaSq (by decide) (by decide) (by decide) (by decide)
        (by decide) (by decide),
      he .omega .omegaSq .one (by decide) (by decide) (by decide) (by decide)
        (by decide) (by decide),
      he .omegaSq .one .omega (by decide) (by decide) (by decide) (by decide)
        (by decide) (by decide)]
    constructor
    · rintro ((⟨p, q, r⟩ | ⟨p, q, r⟩) | ⟨p, q, r⟩)
      · exact Or.inl ⟨r, p, q⟩
      · exact Or.inr (Or.inl ⟨r, q, p⟩)
      · exact Or.inr (Or.inr ⟨r, q, p⟩)
    · rintro (⟨p, q, r⟩ | ⟨p, q, r⟩ | ⟨p, q, r⟩)
      · exact Or.inl (Or.inl ⟨q, r, p⟩)
      · exact Or.inl (Or.inr ⟨r, q, p⟩)
      · exact Or.inr ⟨r, q, p⟩
  constructor
  · rintro ⟨w, hm, h2, hr⟩
    exact ⟨⟨w, hm, hr⟩, (key w hm hr).mpr h2⟩
  · rintro ⟨⟨w, hm, hr⟩, hi⟩
    exact ⟨w, hm, (key w hm hr).mp hi, hr⟩

#print axioms realPoint_mem_triangle_of_return
#print axioms mem_returnPointsWithSupport_three_iff_interior
#print axioms mem_returnPointsWithSupport_one_iff_vertex
#print axioms mem_returnPointsWithSupport_two_iff_openEdge


/-! ## cor:count for the geometric faces -/

/-- Returning points at the vertices of the triangle. -/
def vertexReturns (b : List Bool) : Set Point :=
  {x | x ∈ integralReturnPoints b ∧ realPoint x ∈ maskVertices b}

/-- Returning points in the relative interiors of the edges. -/
def openEdgeReturns (b : List Bool) : Set Point :=
  {x | x ∈ integralReturnPoints b ∧ realPoint x ∈ maskOpenEdges b}

/-- Returning points in the topological interior of the triangle. -/
def interiorReturns (b : List Bool) : Set Point :=
  {x | x ∈ integralReturnPoints b ∧
    realPoint x ∈ interior (eisTriangle (maskRatio b))}

theorem vertexReturns_eq (b : List Bool) (hs : 0 < colorMaskCount b) :
    vertexReturns b = ↑(returnPointsWithSupport b 1) := by
  ext x
  exact (mem_returnPointsWithSupport_one_iff_vertex b hs x).symm

theorem openEdgeReturns_eq (b : List Bool) (hs : 0 < colorMaskCount b) :
    openEdgeReturns b = ↑(returnPointsWithSupport b 2) := by
  ext x
  exact (mem_returnPointsWithSupport_two_iff_openEdge b hs x).symm

theorem interiorReturns_eq (b : List Bool) (hs : 0 < colorMaskCount b) :
    interiorReturns b = ↑(integralInteriorPoints b) := by
  ext x
  rw [← returnPointsWithSupport_three]
  exact (mem_returnPointsWithSupport_three_iff_interior b hs x).symm

/-- cor:count: there are exactly three integral vertices if `M ∣ H`, and
none otherwise. -/
theorem ncard_vertexReturns (b : List Bool) (hs : 0 < colorMaskCount b) :
    (vertexReturns b).ncard =
      if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then 3 else 0 := by
  rw [vertexReturns_eq b hs, Set.ncard_coe_finset, integralVertexPoints_card b hs]

/-- cor:count: the number of integral returning points in the open edges
is `3 (Z_w - 2)` if `M ∣ H`, and `0` otherwise. -/
theorem ncard_openEdgeReturns (b : List Bool) (hs : 0 < colorMaskCount b) :
    (openEdgeReturns b).ncard =
      if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then
        3 * (maskZeroCount b - 2) else 0 := by
  rw [openEdgeReturns_eq b hs, Set.ncard_coe_finset, integralEdgePoints_card b hs]

/-- cor:count: the interior count is the number of ordered partitions into
three nonempty subsets satisfying the congruence; it is divisible by six. -/
theorem ncard_interiorReturns (b : List Bool) (hs : 0 < colorMaskCount b) :
    (interiorReturns b).ncard = (interiorPartitions b).card ∧
      6 ∣ (interiorReturns b).ncard := by
  rw [interiorReturns_eq b hs, Set.ncard_coe_finset]
  exact ⟨integralInteriorPoints_card_partitions b, integralInteriorPoints_six_dvd b⟩

/-- The three geometric families exhaust the returning points. -/
theorem integralReturnPoints_eq_faces (b : List Bool) (hs : 0 < colorMaskCount b) :
    (↑(integralReturnPoints b) : Set Point) =
      vertexReturns b ∪ openEdgeReturns b ∪ interiorReturns b := by
  rw [vertexReturns_eq b hs, openEdgeReturns_eq b hs, interiorReturns_eq b hs,
    ← returnPointsWithSupport_three, integralReturnPoints_eq_union b hs]
  push_cast
  rfl

#print axioms ncard_vertexReturns
#print axioms ncard_openEdgeReturns
#print axioms ncard_interiorReturns
#print axioms integralReturnPoints_eq_faces

end ColoredCarry
