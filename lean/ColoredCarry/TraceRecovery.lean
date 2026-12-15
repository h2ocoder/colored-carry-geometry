import ColoredCarry.ShellCrossing
import Mathlib.Data.Finset.Powerset

/-! A trace through step d includes its final residue. On a positive
interval of height m * 2^d the only additional data required to recover
the initial integer are the parity choices at blind times before d. -/

namespace ColoredCarry.TraceRecovery
open Finset

local notation "O" => scalarOrbit 1
local notation "Z" => PrimeCuts.gap 1

def Same (m x y : ℤ) (d : ℕ) : Prop :=
  ∀ i : ℕ, i ≤ d → m ∣ O x i - O y i

/-- Either the desired dyadic precision already divides u, or there is
a first lower binary digit with odd remaining quotient. -/
theorem split_dyadic (d : ℕ) (u : ℤ) :
    (2:ℤ)^d ∣ u ∨ ∃ k < d, ∃ t : ℤ, t%2 = 1 ∧ u = 2^k*t := by
  induction d with
  | zero => left; simp
  | succ d ih =>
    rcases ih with ⟨t,ht⟩ | ⟨k,hk,t,ho,ht⟩
    · rcases Int.emod_two_eq_zero_or_one t with he | ho
      · left
        refine ⟨t/2,?_⟩
        calc
          u = 2^d*t := ht
          _ = 2^d*(2*(t/2)) := congrArg (fun a : ℤ => (2:ℤ)^d*a) (by omega)
          _ = 2^(d+1)*(t/2) := by rw [pow_succ,mul_assoc]
      · exact Or.inr ⟨d,by omega,t,ho,ht⟩
    · exact Or.inr ⟨k,by omega,t,ho,ht⟩

/-- The exact first conflict is charged to both gap values. -/
theorem first_conflict (m x y : ℤ) (d : ℕ) (hm : m%2 = 1)
    (hx : 0 < x ∧ x ≤ m*2^d) (hy : 0 < y ∧ y ≤ m*2^d)
    (hs : Same m x y d) (hne : x ≠ y) :
    ∃ k < d, (∀ j < k, O x j%2 = O y j%2) ∧ O x k%2 ≠ O y k%2 ∧
      (∃ t : ℤ, t%2 = 1 ∧ x-y = m*2^k*t) ∧ m ∣ Z (O x k) ∧ m ∣ Z (O y k) := by
  have h0 : m ∣ x-y := hs 0 (by omega)
  obtain ⟨u,hu⟩ := h0
  rcases split_dyadic d u with ⟨t,ht⟩ | ⟨k,hk,t,ho,ht⟩
  · have hd : m*2^d ∣ x-y := ⟨t, by rw [hu,ht,mul_assoc]⟩
    rcases lt_trichotomy x y with h|h|h
    · have := Int.le_of_dvd (show 0 < y-x by omega)
        (show m*2^d ∣ y-x by rw [← neg_sub]; exact dvd_neg.mpr hd)
      omega
    · exact (hne h).elim
    · have := Int.le_of_dvd (show 0 < x-y by omega) hd
      omega
  · have hodd : (m*t)%2=1 := by rw [Int.mul_emod,hm,ho]; decide
    have he : x-y = m*2^k*t := by rw [hu,ht,mul_assoc]
    have eq : x = y+2^k*(m*t) := by
      rw [show 2^k*(m*t) = m*2^k*t by ring]
      omega
    obtain ⟨lo,top⟩ := PairedWindows.lift_bits k y x (m*t) hodd eq
    have hgap := PrimeCuts.hidden 1 (O x k) (O y k) m (by decide) top
      (hs k hk.le) (hs (k+1) (by omega))
    refine ⟨k,hk,lo,top,⟨t,ho,he⟩,hgap,?_⟩
    rw [show Z (O y k) = Z (O x k) - 2*(O x k-O y k) by unfold PrimeCuts.gap; ring]
    exact dvd_sub hgap (dvd_mul_of_dvd_right (hs k hk.le) _)

def blind (m z : ℤ) (d : ℕ) : Finset ℕ :=
  (range d).filter fun i => m ∣ Z (O z i)

def oddAt (B : Finset ℕ) (x : ℤ) : Finset ℕ :=
  B.filter fun i => O x i % 2 = 1

/-- Even if a longer trace was recorded, it suffices to count the
blind decisions strictly before the joint dyadic and modular cutoff. -/
theorem fiber_card (m z : ℤ) (d : ℕ) (hm : m%2 = 1) (s : Finset ℤ)
    (hb : ∀ x ∈ s, 0 < x ∧ x ≤ m*2^d)
    (hs : ∀ x ∈ s, Same m x z d) :
    s.card ≤ 2^(blind m z d).card := by
  rw [← card_powerset]
  apply card_le_card_of_injOn (oddAt (blind m z d))
  · intro x _
    exact mem_powerset.mpr (filter_subset _ _)
  · intro x hx y hy he
    by_contra hne
    have hxy : Same m x y d := by
      intro i hi
      rw [show O x i-O y i = (O x i-O z i)-(O y i-O z i) by ring]
      exact dvd_sub (hs x hx i hi) (hs y hy i hi)
    obtain ⟨k,hk,_,top,_,hd,_⟩ :=
      first_conflict m x y d hm (hb x hx) (hb y hy) hxy hne
    have hz : m ∣ Z (O z k) := by
      rw [show Z (O z k) = Z (O x k) - 2*(O x k-O z k) by unfold PrimeCuts.gap; ring]
      exact dvd_sub hd (dvd_mul_of_dvd_right (hs x hx k hk.le) _)
    have hmem : k ∈ blind m z d := mem_filter.mpr ⟨mem_range.mpr hk,hz⟩
    have e : k ∈ oddAt (blind m z d) x ↔ k ∈ oddAt (blind m z d) y := by rw [he]
    simp only [oddAt,mem_filter,hmem,true_and] at e
    omega

end ColoredCarry.TraceRecovery
