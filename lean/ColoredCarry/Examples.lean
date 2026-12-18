import ColoredCarry.EisensteinComplex

/-!
# The polarity formula and the worked examples of the manuscript

* `cubicPolarity_eq_two_re_cube`: manuscript equation `eq:pol`,
  `P(z) = 2 Re(z^3) = (2a - b)(a - 2b)(a + b)` for `z = a + b ω`.
* The word `110` (manuscript, section "Exact examples and finite
  enumeration"): weights `(3, 2)`, `H = 5`, `D = -1`, three integral vertices
  and six integral open-edge points, no interior point.
* The word `11101010`: weights `(81, 54, 36, 48, 64)`, `H = 283`, `D = 13`,
  the point `5 + 2ω` returns along the colors `(1, ω, ω, 1, ω²)`, it has
  polarity `56` and exact period eight, there is no integral boundary point,
  and the integral returning points are exactly the six Weyl images of
  `5 + 2ω`.

Everything here is a kernel-checked finite computation built on the general
theorems of `EdgeCount.lean`, `InteriorCount.lean` and `FaceCount.lean`.
-/

namespace ColoredCarry

open Finset

/-- Manuscript `eq:pol`: the cubic polarity is `2 Re(z^3)`. -/
theorem cubicPolarity_eq_two_re_cube (z : Point) :
    ((cubicPolarity z : ℤ) : ℝ) = 2 * ((toEis z) ^ 3).re := by
  have h2 : eisOmega ^ 2 = -1 - eisOmega := eisOmega_sq
  have h3 : eisOmega ^ 3 = 1 := eisOmega_cube
  have key : (toEis z) ^ 3 =
      ((z.1 : ℂ) ^ 3 + (z.2 : ℂ) ^ 3 - 3 * (z.1 : ℂ) * (z.2 : ℂ) ^ 2) +
        (3 * (z.1 : ℂ) ^ 2 * (z.2 : ℂ) - 3 * (z.1 : ℂ) * (z.2 : ℂ) ^ 2) * eisOmega := by
    rw [toEis]
    calc ((z.1 : ℂ) + (z.2 : ℂ) * eisOmega) ^ 3
        = (z.1 : ℂ) ^ 3 + 3 * (z.1 : ℂ) ^ 2 * (z.2 : ℂ) * eisOmega
            + 3 * (z.1 : ℂ) * (z.2 : ℂ) ^ 2 * eisOmega ^ 2
            + (z.2 : ℂ) ^ 3 * eisOmega ^ 3 := by ring
      _ = _ := by rw [h2, h3]; ring
  rw [key, cubicPolarity]
  have hre : eisOmega.re = -1 / 2 := rfl
  have him : eisOmega.im = Real.sqrt 3 / 2 := rfl
  simp only [Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.mul_im,
    Complex.sub_im, hre, him, pow_succ, pow_zero, one_mul,
    Complex.intCast_re, Complex.intCast_im, Complex.re_ofNat, Complex.im_ofNat]
  push_cast
  ring

/-! ## The word `110` -/

/-- The binary itinerary `110`. -/
def word110 : List Bool := [true, true, false]

theorem word110_weights :
    maskWeight word110 0 = 3 ∧ maskWeight word110 1 = 2 := by
  decide

theorem word110_total : maskTotal word110 = 5 := by decide

theorem word110_denom : maskDenom word110 = -1 := by decide

theorem word110_zeroCount : maskZeroCount word110 = 4 := by decide

/-- The word `110` has exactly three integral vertices. -/
theorem word110_vertices : (returnPointsWithSupport word110 1).card = 3 := by
  rw [integralVertexPoints_card word110 (by decide)]
  decide

/-- The word `110` has exactly six integral points in the open edges. -/
theorem word110_edges : (returnPointsWithSupport word110 2).card = 6 := by
  rw [integralEdgePoints_card word110 (by decide), word110_zeroCount]
  decide

/-- The word `110` has no integral interior point (it has only two odd steps). -/
theorem word110_interior : (integralInteriorPoints word110).card = 0 := by
  rw [integralInteriorPoints_card_partitions, card_eq_zero]
  refine eq_empty_of_forall_notMem fun P hP => ?_
  have := three_le_of_mem_interiorPartitions word110 P hP
  revert this
  decide

/-- The word `110` has exactly nine integral returning points. -/
theorem word110_returns : (integralReturnPoints word110).card = 9 := by
  rw [integralReturnPoints_card word110 (by decide), word110_interior,
    word110_zeroCount]
  decide

/-! ## The word `11101010` -/

/-- The binary itinerary `11101010`. -/
def word11101010 : List Bool :=
  [true, true, true, false, true, false, true, false]

theorem word11101010_weights :
    (List.range 5).map (maskWeight word11101010) = [81, 54, 36, 48, 64] := by
  decide

theorem word11101010_total : maskTotal word11101010 = 283 := by decide

theorem word11101010_denom : maskDenom word11101010 = 13 := by decide

/-- The coloring `(1, ω, ω, 1, ω²)` of the odd positions of `11101010`. -/
def word11101010_coloring : List CarryColor :=
  [.one, .omega, .omega, .zero, .one, .zero, .omegaSq, .zero]

theorem word11101010_coloring_mask :
    colorBinaryMask word11101010_coloring = word11101010 := by decide

/-- The masses of the coloring are `(A, B, G) = (129, 90, 64)`. -/
theorem word11101010_masses :
    colorMass .one word11101010_coloring = 129 ∧
      colorMass .omega word11101010_coloring = 90 ∧
      colorMass .omegaSq word11101010_coloring = 64 := by
  decide

/-- The point `5 + 2ω` follows the coloring and returns to itself. -/
theorem word11101010_point_returns :
    coloredFollows word11101010_coloring (5, 2) (5, 2) := by
  rw [← colored_affine_iff, coloredAffine]
  decide

/-- `P(5, 2) = 56`: the point has positive polarity. -/
theorem word11101010_point_polarity : cubicPolarity (5, 2) = 56 := by decide

/-- The point `5 + 2ω` has exact period eight. -/
theorem word11101010_point_period :
    orbit (5, 2) 8 = (5, 2) ∧ ∀ i : ℕ, 0 < i → i < 8 → orbit (5, 2) i ≠ (5, 2) := by
  refine ⟨by decide, fun i h0 h8 => ?_⟩
  interval_cases i <;> decide

/-- No integral vertex and no integral open-edge point: `13 ∤ 283`. -/
theorem word11101010_no_boundary :
    (returnPointsWithSupport word11101010 1).card = 0 ∧
      (returnPointsWithSupport word11101010 2).card = 0 := by
  rw [integralVertexPoints_card word11101010 (by decide),
    integralEdgePoints_card word11101010 (by decide)]
  decide

set_option maxRecDepth 100000 in
/-- Exactly six ordered partitions of the five weights into three nonempty
classes satisfy `A ≡ B ≡ G (mod 13)`. This is a kernel evaluation over all
`32^3` triples of index sets (no compiler trust is involved). -/
theorem word11101010_partitions : (interiorPartitions word11101010).card = 6 := by
  decide +kernel

/-- The word `11101010` has exactly six integral interior points. -/
theorem word11101010_interior : (integralInteriorPoints word11101010).card = 6 := by
  rw [integralInteriorPoints_card_partitions, word11101010_partitions]

/-- The word `11101010` has exactly six integral returning points, all
interior. -/
theorem word11101010_returns : (integralReturnPoints word11101010).card = 6 := by
  rw [integralReturnPoints_card word11101010 (by decide), word11101010_interior]
  decide

/-- The six points of manuscript `fig:triangle`: the Weyl images of `5 + 2ω`. -/
def word11101010_points : Finset Point :=
  {(5, 2), (3, -2), (2, 5), (-2, 3), (-3, -5), (-5, -3)}

/-- The integral returning points of `11101010` are exactly the six Weyl
images of `5 + 2ω`: "there are no others for this word". -/
theorem word11101010_returns_eq :
    integralReturnPoints word11101010 = word11101010_points := by
  symm
  apply eq_of_subset_of_card_le
  · intro x hx
    rw [mem_integralReturnPoints_iff_orbit word11101010 (by decide)]
    revert x
    decide
  · rw [word11101010_returns]
    decide

/-! ## Small cells of manuscript `tab:counts`

The table lists, for each `(k, s)`, the total number of marked colored words
(returning starting points) with one, two and three colors, summed over the
`binom k s` binary words. The cells with `k ≤ 5` are checked here word by
word; the totals of the table are the per-word counts times the number of
words. The cells `(8, 5)` and `(11, 7)`, and the cell totals of all six rows,
are kernel-checked in `FastCounts.lean`. -/

/-- Cell `(k, s) = (1, 1)`: the single word `1` has three vertices and
nothing else (total `3`). -/
theorem tab_counts_1_1 :
    (returnPointsWithSupport [true] 1).card = 3 ∧
      (integralReturnPoints [true]).card = 3 := by
  refine ⟨?_, ?_⟩
  · rw [integralVertexPoints_card _ (by decide)]; decide
  · rw [integralReturnPoints_card _ (by decide), integralInteriorPoints_card_partitions]
    decide +kernel

/-- Cell `(2, 1)`: each of the two words has three vertices and nothing else
(total `6`). -/
theorem tab_counts_2_1 (b : List Bool) (hl : b.length = 2) (hs : colorMaskCount b = 1) :
    (returnPointsWithSupport b 1).card = 3 ∧ (integralReturnPoints b).card = 3 := by
  match b, hl with
  | [a₁, a₂], _ =>
    cases a₁ <;> cases a₂ <;>
      first
      | exact absurd hs (by decide)
      | (refine ⟨?_, ?_⟩
         · rw [integralVertexPoints_card _ (by decide)]; decide
         · rw [integralReturnPoints_card _ (by decide),
             integralInteriorPoints_card_partitions]
           decide +kernel)

/-- Cell `(3, 2)`: each of the three words has three vertices, six open-edge
points and no interior point (totals `9`, `18`, `0`). -/
theorem tab_counts_3_2 (b : List Bool) (hl : b.length = 3) (hs : colorMaskCount b = 2) :
    (returnPointsWithSupport b 1).card = 3 ∧ (returnPointsWithSupport b 2).card = 6 ∧
      (integralInteriorPoints b).card = 0 := by
  match b, hl with
  | [a₁, a₂, a₃], _ =>
    cases a₁ <;> cases a₂ <;> cases a₃ <;>
      first
      | exact absurd hs (by decide)
      | (refine ⟨?_, ?_, ?_⟩
         · rw [integralVertexPoints_card _ (by decide)]; decide
         · rw [integralEdgePoints_card _ (by decide)]; decide +kernel
         · rw [integralInteriorPoints_card_partitions]; decide +kernel)

/-- Cell `(5, 3)`: none of the ten words has an integral returning point. -/
theorem tab_counts_5_3 (b : List Bool) (hl : b.length = 5) (hs : colorMaskCount b = 3) :
    (integralReturnPoints b).card = 0 := by
  match b, hl with
  | [a₁, a₂, a₃, a₄, a₅], _ =>
    cases a₁ <;> cases a₂ <;> cases a₃ <;> cases a₄ <;> cases a₅ <;>
      first
      | exact absurd hs (by decide)
      | (rw [integralReturnPoints_card _ (by decide),
           integralInteriorPoints_card_partitions]
         decide +kernel)

end ColoredCarry
