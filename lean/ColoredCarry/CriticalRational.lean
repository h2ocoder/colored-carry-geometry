import ColoredCarry.CriticalDimension
import ColoredCarry.RationalTransport

/-!
# Manuscript thm:subcritical for actual rational points, with hypothesis `d_w < 1`

`CriticalDimension.lean` proves `Subcritical w ↔ lowerExponent w < 1`, and
`RationalTransport.lean` transports the discrete numerator theorem to
points of `ℚ × ℚ` with odd denominators (the rational points of `ℤ_2[ω]`
in coordinates).  This file composes the two.

`lowerExponent w` is the liminf formula `d_w` of thm:fiberdim.  The
identification of that number with a Hausdorff dimension is *not*
formalized and is not used.
-/

namespace ColoredCarry

/-- thm:subcritical, first sentence: a rational point whose own binary
itinerary has `d_w < 1` has an eventually periodic orbit. -/
theorem rational_point_lowerExponent_repeat {z : ℚ × ℚ} (hz : OddDen₂ z)
    (hs : lowerExponent (fun n => ratBinaryOdd (ratStep^[n] z)) < 1) :
    ∃ i j : ℕ, i < j ∧ ratStep^[i] z = ratStep^[j] z :=
  rational_point_subcritical_repeat hz
    ((subcritical_iff_lowerExponent_lt_one _).mpr hs)

/-- thm:subcritical, second sentence: an itinerary with `d_w < 1` that is
not eventually periodic is the itinerary of no rational state. -/
theorem no_rational_state_of_lowerExponent_lt_one_aperiodic (w : ℕ → Bool)
    (hs : lowerExponent w < 1)
    (hw : ∀ i j : ℕ, i < j → ∃ t : ℕ, w (i + t) ≠ w (j + t))
    (z : ℚ × ℚ) (hz : OddDen₂ z) :
    ¬ ∀ n : ℕ, ratBinaryOdd (ratStep^[n] z) = w n :=
  no_rational_state_of_subcritical_aperiodic w
    ((subcritical_iff_lowerExponent_lt_one w).mpr hs) hw z hz

/-- Contrapositive for rational points: an orbit that never repeats a
state has `d_w ≥ 1`. -/
theorem one_le_lowerExponent_of_rational_no_repeat {z : ℚ × ℚ} (hz : OddDen₂ z)
    (hn : ∀ i j : ℕ, i < j → ratStep^[i] z ≠ ratStep^[j] z) :
    1 ≤ lowerExponent (fun n => ratBinaryOdd (ratStep^[n] z)) := by
  by_contra h
  obtain ⟨i, j, hij, he⟩ := rational_point_lowerExponent_repeat hz (not_le.mp h)
  exact hn i j hij he

#print axioms rational_point_lowerExponent_repeat
#print axioms no_rational_state_of_lowerExponent_lt_one_aperiodic
#print axioms one_le_lowerExponent_of_rational_no_repeat

end ColoredCarry
