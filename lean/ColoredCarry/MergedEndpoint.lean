import Mathlib.Data.Finset.Card

/-! The no-wrap step for a fixed odd count. The dynamical injectivity
hypothesis and the enumeration of attainable residues are separate. -/
namespace ColoredCarry

/-- When L < x ≤ X and the carry is smaller than mL, translating the
scaled endpoint by mL puts it in one interval of length mX. -/
theorem merged_endpoint_window {L X m x c : ℕ}
    (hl : L < x) (hu : x ≤ X) (hc : c < m * L) :
    m * L ≤ m * x + c ∧ m * x + c - m * L < m * X := by
  have h₁ := Nat.mul_le_mul_left m hl.le
  have h₂ := Nat.mul_le_mul_left m hu
  omega

/-- In one fixed-multiplier class, count labels by the image of a
translated residue, even when several carries have the same residue. -/
theorem merged_endpoint_card (S : Finset ℕ) (c : ℕ → ℕ) (L X m : ℕ)
    (hb : ∀ x ∈ S, L < x ∧ x ≤ X ∧ c x < m * L)
    (hi : Set.InjOn (fun x => m * x + c x) (↑S : Set ℕ)) :
    (S.image (fun x => (m * x + c x - m * L) % (m * X))).card = S.card := by
  apply Finset.card_image_of_injOn
  intro x hx y hy he
  obtain ⟨lx, ux, cx⟩ := hb x hx
  obtain ⟨ly, uy, cy⟩ := hb y hy
  obtain ⟨bx, tx⟩ := merged_endpoint_window lx ux cx
  obtain ⟨by', ty⟩ := merged_endpoint_window ly uy cy
  change (m * x + c x - m * L) % (m * X) =
    (m * y + c y - m * L) % (m * X) at he
  rw [Nat.mod_eq_of_lt tx, Nat.mod_eq_of_lt ty] at he
  apply hi hx hy
  change m * x + c x = m * y + c y
  omega

#print axioms merged_endpoint_window
#print axioms merged_endpoint_card
end ColoredCarry
