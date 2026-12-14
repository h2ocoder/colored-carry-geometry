import ColoredCarry.TotientBound
import Mathlib.Data.Finset.Card

/-!
# Abstract finite-set successor capacity
The Collatz-specific forest classification, weighted dynamic program, and
CRT estimates are not formalized here. Check CI before claiming verification.
-/

namespace ColoredCarry

/-- Possible endpoints of n+1 consecutive visits to A. -/
def successorRegion {α : Type*} [DecidableEq α]
    (f : α → α) (A : Finset α) : ℕ → Finset α
  | 0 => A
  | n + 1 => A ∩ (successorRegion f A n).image f

theorem successor_region_subset {α : Type*} [DecidableEq α]
    (f : α → α) (A : Finset α) (n : ℕ) :
    successorRegion f A n ⊆ A := by
  cases n with
  | zero =>
    intro x hx
    exact hx
  | succ n =>
    intro x hx
    change x ∈ A ∩ (successorRegion f A n).image f at hx
    exact (Finset.mem_inter.mp hx).1

theorem successor_region_mono {α : Type*} [DecidableEq α]
    (f : α → α) {A B : Finset α} (hAB : A ⊆ B) (n : ℕ) :
    successorRegion f A n ⊆ successorRegion f B n := by
  induction n with
  | zero => exact hAB
  | succ n ih =>
    intro x hx
    change x ∈ A ∩ (successorRegion f A n).image f at hx
    change x ∈ B ∩ (successorRegion f B n).image f
    rcases Finset.mem_inter.mp hx with ⟨ha, himg⟩
    rcases Finset.mem_image.mp himg with ⟨y, hy, heq⟩
    exact Finset.mem_inter.mpr ⟨hAB ha, Finset.mem_image.mpr ⟨y, ih hy, heq⟩⟩

private theorem successor_inter_card {α : Type*} [DecidableEq α]
    (S B C : Finset α) (hBS : B ⊆ S) (hCS : C ⊆ S) :
    B.card + C.card ≤ S.card + (B ∩ C).card := by
  have h : B ∪ C ⊆ S := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact hBS hx
    · exact hCS hx
  have h1 := Finset.card_le_card h
  have h2 := Finset.card_union_add_card_inter B C
  omega

/-- Distinct images constrain the selected cardinality. -/
theorem successor_distinct_capacity {α : Type*} [DecidableEq α]
    (S A : Finset α) (f : α → α)
    (hinj : Set.InjOn f (↑S : Set α)) :
    (S ∩ A).card ≤ (A.image f).card := by
  let B := S ∩ A
  have hBS : B ⊆ S := by
    intro x hx
    exact (Finset.mem_inter.mp hx).1
  have hBA : B ⊆ A := by
    intro x hx
    exact (Finset.mem_inter.mp hx).2
  have hBI : Set.InjOn f (↑B : Set α) := by
    intro x hx y hy hxy
    exact hinj (hBS (show x ∈ B from hx)) (hBS (show y ∈ B from hy)) hxy
  have hc : (B.image f).card = B.card := Finset.card_image_of_injOn hBI
  have hs : B.image f ⊆ A.image f := by
    intro x hx
    rcases Finset.mem_image.mp hx with ⟨a, ha, heq⟩
    exact Finset.mem_image.mpr ⟨a, hBA ha, heq⟩
  have hle := Finset.card_le_card hs
  change B.card ≤ (A.image f).card
  omega

/-- The n-step inclusion-exclusion capacity, including one-step flow
at n=1 and three consecutive low states at n=2. -/
theorem successor_region_capacity {α : Type*} [DecidableEq α]
    (S A : Finset α) (f : α → α)
    (hinj : Set.InjOn f (↑S : Set α))
    (hclosed : ∀ a ∈ S, f a ∈ S) (n : ℕ) :
    (n+1)*(S ∩ A).card ≤ n*S.card + (successorRegion f A n).card := by
  let B := S ∩ A
  have hBS : B ⊆ S := by
    intro x hx
    exact (Finset.mem_inter.mp hx).1
  have hBA : B ⊆ A := by
    intro x hx
    exact (Finset.mem_inter.mp hx).2
  have hcore : ∀ j : ℕ,
      (j+1)*B.card ≤ j*S.card + (successorRegion f B j).card := by
    intro j
    induction j with
    | zero => simp [successorRegion]
    | succ j ih =>
      let P := successorRegion f B j
      have hPS : P ⊆ S := by
        intro x hx
        exact hBS (successor_region_subset f B j hx)
      have hPI : Set.InjOn f (↑P : Set α) := by
        intro x hx y hy hxy
        exact hinj (hPS (show x ∈ P from hx)) (hPS (show y ∈ P from hy)) hxy
      have hpCard : (P.image f).card = P.card := Finset.card_image_of_injOn hPI
      have hImgS : P.image f ⊆ S := by
        intro x hx
        rcases Finset.mem_image.mp hx with ⟨a, ha, rfl⟩
        exact hclosed a (hPS ha)
      have h := successor_inter_card S B (P.image f) hBS hImgS
      have hstep : B.card + P.card ≤
          S.card + (successorRegion f B (j+1)).card := by
        change B.card + P.card ≤ S.card + (B ∩ P.image f).card
        omega
      change (j+1)*B.card ≤ j*S.card + P.card at ih
      change (j+1+1)*B.card ≤ (j+1)*S.card + (successorRegion f B (j+1)).card
      rw [show (j+1+1)*B.card = (j+1)*B.card+B.card by ring,
          show (j+1)*S.card = j*S.card+S.card by ring]
      omega
  have hc := Finset.card_le_card (successor_region_mono f hBA n)
  have hh := hcore n
  change (n+1)*B.card ≤ n*S.card + (successorRegion f A n).card
  omega

#print axioms successor_distinct_capacity
#print axioms successor_region_capacity

end ColoredCarry
