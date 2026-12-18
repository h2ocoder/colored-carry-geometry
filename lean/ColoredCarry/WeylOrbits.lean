import ColoredCarry.Weyl
import Mathlib.Basic.Sign.Defs
import Mathlib.Data.Set.Card
import Mathlib.Dynamics.PeriodicPts.Defs

/-!
# Weyl chambers and the six conjugate orbits of an off-axis point

This file formalizes the remark after Theorem `thm:periodlock`
(manuscript line 203):

> a Weyl permutation cannot induce a nontrivial time shift on an off-axis
> orbit: the signs of `a, b, a-b` are invariant by Theorem `thm:pol`, so the
> relative order of `2a-b, 2b-a, -a-b` is preserved.  Permuting these values
> can preserve that order only by fixing the triple.  Every off-axis cycle
> therefore has six distinct Weyl-conjugate cycles, even when starting
> points are forgotten.

Contents.

* `step_sign_iff`, `orbit_sign_iff`: the *strict* signs of `a`, `b`, `a - b`
  are invariant under the integer map `step` (eq:pair) and along orbits.
  (`step_axes_iff` in `Entropy.lean` only has the zero ↔ zero part.)
* `weylChamber`, `weylChamber_orbit`: the sign triple is an orbit invariant.
* `weylTriple`, `weylOrder`, `weylTriple_order_orbit`: the manuscript's
  formulation through the relative order of `2a-b, 2b-a, -a-b`; the Weyl
  group permutes these three values (`weylTriple_mulOmega`,
  `weylTriple_conjPoint`).
* `WeylElt`, `weylAct`: the six Weyl images `z, ωz, ω²z, z̄, ωz̄, ω²z̄`.
* `triple_perm_order_fixed`, `weylTriple_weylAct`: the six Weyl elements
  permute the triple, and a rearrangement of three distinct values with the
  same relative order is the identity.
* `weylChamber_weylAct_ne`: for an off-axis point the six images lie in six
  pairwise different chambers; `weylAct_orbit_ne`,
  `weylAct_orbit_disjoint`: the six conjugate forward orbits are pairwise
  disjoint (no periodicity assumption); `weylAct_no_time_shift`.
* `weyl_six_cycles`: the specialization to cycles.
* `offAxis_iff_weylAct_injective`, `not_offAxis_iff_exists_fixed`,
  `conjPoint_axis`, `axis_cycle_example`: the off-axis hypothesis is
  necessary.

Limits.  Everything is a statement about the integer map `step` on
`ℤ × ℤ`.  A "cycle" is represented by the forward orbit set
`Set.range (orbit z)` of a periodic point (which does not depend on the
starting point, `orbit_range_shift`).  No statement is made about rational
or 2-adic points.
-/

namespace ColoredCarry

open SignType

/-! ## Strict sign invariance of `a`, `b`, `a - b` (thm:pol, axis part) -/

/-- Manuscript `thm:pol` (lines 126–134, second paragraph of the proof:
"For axis invariance use `a, b, a-b`.  Each has a correction of absolute
value at most one, so a nonzero value retains its sign"), in the strict
two-sided form used at line 203: under one step of `F` the strict signs of
`a`, `b` and `a - b` are neither created nor destroyed. -/
theorem step_sign_iff (z : Point) :
    (0 < (step z).1 ↔ 0 < z.1) ∧ ((step z).1 < 0 ↔ z.1 < 0) ∧
    (0 < (step z).2 ↔ 0 < z.2) ∧ ((step z).2 < 0 ↔ z.2 < 0) ∧
    ((step z).1 < (step z).2 ↔ z.1 < z.2) ∧
    ((step z).2 < (step z).1 ↔ z.2 < z.1) := by
  rcases z with ⟨a, b⟩
  by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0
  all_goals
    simp only [step, ha, hb, ↓reduceIte]
    omega

/-- `thm:pol` / line 203: strict positivity of the first coordinate is
invariant under `step`. -/
theorem step_fst_pos_iff (z : Point) : 0 < (step z).1 ↔ 0 < z.1 :=
  (step_sign_iff z).1

/-- `thm:pol` / line 203: strict negativity of the first coordinate is
invariant under `step`. -/
theorem step_fst_neg_iff (z : Point) : (step z).1 < 0 ↔ z.1 < 0 :=
  (step_sign_iff z).2.1

/-- `thm:pol` / line 203: strict positivity of the second coordinate is
invariant under `step`. -/
theorem step_snd_pos_iff (z : Point) : 0 < (step z).2 ↔ 0 < z.2 :=
  (step_sign_iff z).2.2.1

/-- `thm:pol` / line 203: strict negativity of the second coordinate is
invariant under `step`. -/
theorem step_snd_neg_iff (z : Point) : (step z).2 < 0 ↔ z.2 < 0 :=
  (step_sign_iff z).2.2.2.1

/-- `thm:pol` / line 203: the strict order `a < b` (negative sign of
`a - b`) is invariant under `step`. -/
theorem step_fst_lt_snd_iff (z : Point) : (step z).1 < (step z).2 ↔ z.1 < z.2 :=
  (step_sign_iff z).2.2.2.2.1

/-- `thm:pol` / line 203: the strict order `b < a` (positive sign of
`a - b`) is invariant under `step`. -/
theorem step_snd_lt_fst_iff (z : Point) : (step z).2 < (step z).1 ↔ z.2 < z.1 :=
  (step_sign_iff z).2.2.2.2.2

/-- Line 203 ("the signs of `a, b, a-b` are invariant by `thm:pol`"): the
strict signs of `a`, `b`, `a - b` are the same at every time of an orbit. -/
theorem orbit_sign_iff (z : Point) (n : ℕ) :
    (0 < (orbit z n).1 ↔ 0 < z.1) ∧ ((orbit z n).1 < 0 ↔ z.1 < 0) ∧
    (0 < (orbit z n).2 ↔ 0 < z.2) ∧ ((orbit z n).2 < 0 ↔ z.2 < 0) ∧
    ((orbit z n).1 < (orbit z n).2 ↔ z.1 < z.2) ∧
    ((orbit z n).2 < (orbit z n).1 ↔ z.2 < z.1) := by
  induction n with
  | zero => exact ⟨Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl⟩
  | succ n ih =>
    obtain ⟨h1, h2, h3, h4, h5, h6⟩ := step_sign_iff (orbit z n)
    obtain ⟨i1, i2, i3, i4, i5, i6⟩ := ih
    exact ⟨h1.trans i1, h2.trans i2, h3.trans i3, h4.trans i4, h5.trans i5, h6.trans i6⟩

/-! ## The chamber invariant -/

/-- The Weyl chamber of a lattice point: the signs of `a`, `b`, `a - b`.
The three zero sets are the three axes `ℝ`, `ℝω`, `ℝω²` of `thm:pol`. -/
def weylChamber (z : Point) : SignType × SignType × SignType :=
  (SignType.sign z.1, SignType.sign z.2, SignType.sign (z.1 - z.2))

private theorem sign_eq_sign_iff (a b : ℤ) :
    SignType.sign a = SignType.sign b ↔ (0 < a ↔ 0 < b) ∧ (a < 0 ↔ b < 0) := by
  constructor
  · intro h
    have e1 : SignType.sign a = 1 ↔ SignType.sign b = 1 := by rw [h]
    have e2 : SignType.sign a = -1 ↔ SignType.sign b = -1 := by rw [h]
    rw [sign_eq_one_iff, sign_eq_one_iff] at e1
    rw [sign_eq_neg_one_iff, sign_eq_neg_one_iff] at e2
    exact ⟨e1, e2⟩
  · rintro ⟨h1, h2⟩
    rcases lt_trichotomy a 0 with ha | ha | ha
    · rw [sign_neg ha, sign_neg (h2.mp ha)]
    · have hb : b = 0 := by omega
      rw [ha, hb]
    · rw [sign_pos ha, sign_pos (h1.mp ha)]

/-- Two points lie in the same chamber exactly when `a`, `b`, `a - b` have
the same strict signs (unfolding of `weylChamber` into inequalities). -/
theorem weylChamber_eq_iff (z w : Point) :
    weylChamber z = weylChamber w ↔
      (0 < z.1 ↔ 0 < w.1) ∧ (z.1 < 0 ↔ w.1 < 0) ∧
      (0 < z.2 ↔ 0 < w.2) ∧ (z.2 < 0 ↔ w.2 < 0) ∧
      (z.1 < z.2 ↔ w.1 < w.2) ∧ (z.2 < z.1 ↔ w.2 < w.1) := by
  simp only [weylChamber, Prod.mk.injEq, sign_eq_sign_iff]
  constructor
  · rintro ⟨⟨h1, h2⟩, ⟨h3, h4⟩, h5, h6⟩
    refine ⟨h1, h2, h3, h4, ?_, ?_⟩ <;> omega
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    refine ⟨⟨h1, h2⟩, ⟨h3, h4⟩, ?_, ?_⟩ <;> omega

/-- Line 203 / `thm:pol`: the chamber is invariant under one step. -/
theorem weylChamber_step (z : Point) : weylChamber (step z) = weylChamber z :=
  (weylChamber_eq_iff _ _).mpr (step_sign_iff z)

/-- Line 203 / `thm:pol`: the chamber is an orbit invariant. -/
theorem weylChamber_orbit (z : Point) (n : ℕ) :
    weylChamber (orbit z n) = weylChamber z :=
  (weylChamber_eq_iff _ _).mpr (orbit_sign_iff z n)

/-! ## The manuscript's formulation: relative order of `2a-b, 2b-a, -a-b` -/

/-- The triple `(2a - b, 2b - a, -a - b)` of line 203.  In terms of
`z = a + bω` these are `2 Re z`, `2 Re (ω² z)`, `2 Re (ω z)`. -/
def weylTriple (z : Point) : ℤ × ℤ × ℤ :=
  (2 * z.1 - z.2, 2 * z.2 - z.1, -z.1 - z.2)

/-- The three entries of the triple of line 203 sum to zero. -/
theorem weylTriple_sum (z : Point) :
    (weylTriple z).1 + (weylTriple z).2.1 + (weylTriple z).2.2 = 0 := by
  simp only [weylTriple]; ring

/-- Line 203: the pairwise differences of `2a-b, 2b-a, -a-b` are
`3(a-b)`, `3b`, `3a`; hence their relative order is the sign data of
`a - b`, `b`, `a`. -/
theorem weylTriple_sub (z : Point) :
    (weylTriple z).1 - (weylTriple z).2.1 = 3 * (z.1 - z.2) ∧
    (weylTriple z).2.1 - (weylTriple z).2.2 = 3 * z.2 ∧
    (weylTriple z).1 - (weylTriple z).2.2 = 3 * z.1 := by
  simp only [weylTriple]
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Multiplication by `ω` permutes the triple cyclically. -/
theorem weylTriple_mulOmega (z : Point) :
    weylTriple (mulOmega z) =
      ((weylTriple z).2.2, (weylTriple z).1, (weylTriple z).2.1) := by
  simp only [weylTriple, mulOmega, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Complex conjugation exchanges the last two entries of the triple. -/
theorem weylTriple_conjPoint (z : Point) :
    weylTriple (conjPoint z) =
      ((weylTriple z).1, (weylTriple z).2.2, (weylTriple z).2.1) := by
  simp only [weylTriple, conjPoint, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Line 203 ("the relative order of `2a-b, 2b-a, -a-b` is preserved"):
every strict comparison between two entries of the triple is the same at
every time of an orbit. -/
theorem weylTriple_order_orbit (z : Point) (n : ℕ) :
    ((weylTriple (orbit z n)).1 < (weylTriple (orbit z n)).2.1 ↔
      (weylTriple z).1 < (weylTriple z).2.1) ∧
    ((weylTriple (orbit z n)).2.1 < (weylTriple (orbit z n)).1 ↔
      (weylTriple z).2.1 < (weylTriple z).1) ∧
    ((weylTriple (orbit z n)).2.1 < (weylTriple (orbit z n)).2.2 ↔
      (weylTriple z).2.1 < (weylTriple z).2.2) ∧
    ((weylTriple (orbit z n)).2.2 < (weylTriple (orbit z n)).2.1 ↔
      (weylTriple z).2.2 < (weylTriple z).2.1) ∧
    ((weylTriple (orbit z n)).1 < (weylTriple (orbit z n)).2.2 ↔
      (weylTriple z).1 < (weylTriple z).2.2) ∧
    ((weylTriple (orbit z n)).2.2 < (weylTriple (orbit z n)).1 ↔
      (weylTriple z).2.2 < (weylTriple z).1) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := orbit_sign_iff z n
  simp only [weylTriple]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> omega

/-- The relative order of the triple of line 203, recorded as the signs of
its three pairwise differences. -/
def weylOrder (z : Point) : SignType × SignType × SignType :=
  (SignType.sign ((weylTriple z).1 - (weylTriple z).2.1),
   SignType.sign ((weylTriple z).2.1 - (weylTriple z).2.2),
   SignType.sign ((weylTriple z).1 - (weylTriple z).2.2))

/-- Line 203: the relative order of `2a-b, 2b-a, -a-b` carries exactly the
same information as the signs of `a, b, a-b`. -/
theorem weylOrder_eq_iff (z w : Point) :
    weylOrder z = weylOrder w ↔ weylChamber z = weylChamber w := by
  rw [weylChamber_eq_iff]
  simp only [weylOrder, weylTriple, Prod.mk.injEq, sign_eq_sign_iff]
  constructor
  · rintro ⟨⟨h1, h2⟩, ⟨h3, h4⟩, h5, h6⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> omega
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> omega

/-- Line 203: the relative order of `2a-b, 2b-a, -a-b` is an orbit
invariant. -/
theorem weylOrder_orbit (z : Point) (n : ℕ) :
    weylOrder (orbit z n) = weylOrder z :=
  (weylOrder_eq_iff _ _).mpr (weylChamber_orbit z n)

/-! ## The six Weyl images -/

/-- The six elements of the Weyl group `S₃` generated by multiplication by
`ω` (`r`) and complex conjugation (`s`). -/
inductive WeylElt where
  | e | r | r2 | s | rs | r2s
  deriving DecidableEq

instance : Fintype WeylElt where
  elems := {.e, .r, .r2, .s, .rs, .r2s}
  complete := by intro g; cases g <;> decide

/-- The action on lattice points: `z, ωz, ω²z, z̄, ωz̄, ω²z̄`. -/
def weylAct : WeylElt → Point → Point
  | .e, z => z
  | .r, z => mulOmega z
  | .r2, z => mulOmega (mulOmega z)
  | .s, z => conjPoint z
  | .rs, z => mulOmega (conjPoint z)
  | .r2s, z => mulOmega (mulOmega (conjPoint z))

/-- There are exactly six Weyl elements. -/
theorem card_weylElt : Fintype.card WeylElt = 6 := rfl

/-- The multiplication table of the six maps. -/
def weylMul : WeylElt → WeylElt → WeylElt
  | .e, h => h
  | .r, .e => .r | .r, .r => .r2 | .r, .r2 => .e
  | .r, .s => .rs | .r, .rs => .r2s | .r, .r2s => .s
  | .r2, .e => .r2 | .r2, .r => .e | .r2, .r2 => .r
  | .r2, .s => .r2s | .r2, .rs => .s | .r2, .r2s => .rs
  | .s, .e => .s | .s, .r => .r2s | .s, .r2 => .rs
  | .s, .s => .e | .s, .rs => .r2 | .s, .r2s => .r
  | .rs, .e => .rs | .rs, .r => .s | .rs, .r2 => .r2s
  | .rs, .s => .r | .rs, .rs => .e | .rs, .r2s => .r2
  | .r2s, .e => .r2s | .r2s, .r => .rs | .r2s, .r2 => .s
  | .r2s, .s => .r2 | .r2s, .rs => .r | .r2s, .r2s => .e

/-- The six maps are closed under composition: they are the whole group
generated by `mulOmega` (`weylAct .r`) and `conjPoint` (`weylAct .s`), so
"the six Weyl images" of line 203 are exactly the images under `weylAct`. -/
theorem weylAct_weylMul (g h : WeylElt) (z : Point) :
    weylAct (weylMul g h) z = weylAct g (weylAct h z) := by
  cases g <;> cases h <;>
    (apply Prod.ext <;> simp only [weylAct, weylMul, mulOmega, conjPoint] <;> omega)

/-- Each Weyl element acts injectively. -/
theorem weylAct_injective (g : WeylElt) : Function.Injective (weylAct g) := by
  intro x y h
  cases g
  · exact h
  · exact mulOmega_injective h
  · exact mulOmega_injective (mulOmega_injective h)
  · exact conjPoint_injective h
  · exact conjPoint_injective (mulOmega_injective h)
  · exact conjPoint_injective (mulOmega_injective (mulOmega_injective h))

/-- Manuscript Section 2 ("`F` commutes with multiplication by `ω` and with
complex conjugation"), for all six Weyl elements. -/
theorem step_weylAct (g : WeylElt) (z : Point) :
    step (weylAct g z) = weylAct g (step z) := by
  cases g <;> simp only [weylAct, step_mulOmega, step_conjPoint]

/-- The Weyl group maps orbits to orbits, time by time. -/
theorem orbit_weylAct (g : WeylElt) (z : Point) (n : ℕ) :
    orbit (weylAct g z) n = weylAct g (orbit z n) := by
  cases g <;> simp only [weylAct, orbit_mulOmega, orbit_conjPoint]

/-! ## Off-axis points -/

/-- A lattice point is off-axis when it lies on none of the three lines
`ℝ`, `ℝω`, `ℝω²`, i.e. `b ≠ 0`, `a ≠ 0`, `a ≠ b`. -/
def OffAxis (z : Point) : Prop := z.1 ≠ 0 ∧ z.2 ≠ 0 ∧ z.1 ≠ z.2

/-- `thm:pol` (complete invariance of the axes): being off-axis is
invariant under `step`, in both directions. -/
theorem offAxis_step_iff (z : Point) : OffAxis (step z) ↔ OffAxis z := by
  obtain ⟨h1, h2, h3⟩ := step_axes_iff z
  simp only [OffAxis, ne_eq, h1, h2, h3]

/-- `thm:pol`: being off-axis is an orbit invariant. -/
theorem offAxis_orbit_iff (z : Point) (n : ℕ) : OffAxis (orbit z n) ↔ OffAxis z := by
  induction n with
  | zero => exact Iff.rfl
  | succ n ih => exact (offAxis_step_iff (orbit z n)).trans ih

/-- The Weyl group permutes the three axes, so it preserves off-axis
points. -/
theorem offAxis_weylAct_iff (g : WeylElt) (z : Point) :
    OffAxis (weylAct g z) ↔ OffAxis z := by
  cases g <;> simp only [OffAxis, weylAct, mulOmega, conjPoint] <;> omega

/-- Line 203 ("Permuting these values can preserve that order only by
fixing the triple"): for an off-axis point the six Weyl images lie in six
pairwise different chambers. -/
theorem weylChamber_weylAct_ne {z : Point} (hz : OffAxis z) {g h : WeylElt}
    (hgh : g ≠ h) : weylChamber (weylAct g z) ≠ weylChamber (weylAct h z) := by
  obtain ⟨ha, hb, hab⟩ := hz
  rw [Ne, weylChamber_eq_iff]
  cases g <;> cases h <;>
    first
    | exact absurd rfl hgh
    | (simp only [weylAct, mulOmega, conjPoint]; omega)

/-- Line 203, in the manuscript's wording: for an off-axis point two
different Weyl elements give different relative orders of the triple
`2a-b, 2b-a, -a-b` (which they permute, by `weylTriple_mulOmega` and
`weylTriple_conjPoint`). -/
theorem weylOrder_weylAct_ne {z : Point} (hz : OffAxis z) {g h : WeylElt}
    (hgh : g ≠ h) : weylOrder (weylAct g z) ≠ weylOrder (weylAct h z) := by
  rw [Ne, weylOrder_eq_iff]
  exact weylChamber_weylAct_ne hz hgh

/-- Line 203, the combinatorial sentence "Permuting these values can
preserve that order only by fixing the triple", literally: if `(p', q', r')`
is one of the six rearrangements of three integers `(p, q, r)` and has the
same relative order, then it is the triple `(p, q, r)` itself.  (No
distinctness is needed for this; distinctness of the three values, i.e. the
off-axis hypothesis, is what makes "fixing the triple" force the Weyl
element to be the identity, see `weylAct_eq_e_of_weylOrder_eq`.) -/
theorem triple_perm_order_fixed {p q r p' q' r' : ℤ}
    (hperm : (p', q', r') = (p, q, r) ∨ (p', q', r') = (q, r, p) ∨
      (p', q', r') = (r, p, q) ∨ (p', q', r') = (p, r, q) ∨
      (p', q', r') = (r, q, p) ∨ (p', q', r') = (q, p, r))
    (h1 : p' < q' ↔ p < q) (h2 : q' < r' ↔ q < r) (h3 : p' < r' ↔ p < r) :
    (p', q', r') = (p, q, r) := by
  simp only [Prod.mk.injEq] at hperm ⊢
  omega

/-- Line 203 ("Permuting these values"): the six Weyl elements act on the
triple `(2a-b, 2b-a, -a-b)` by the six permutations of its entries. -/
theorem weylTriple_weylAct (z : Point) :
    weylTriple (weylAct WeylElt.e z) =
      ((weylTriple z).1, (weylTriple z).2.1, (weylTriple z).2.2) ∧
    weylTriple (weylAct WeylElt.r z) =
      ((weylTriple z).2.2, (weylTriple z).1, (weylTriple z).2.1) ∧
    weylTriple (weylAct WeylElt.r2 z) =
      ((weylTriple z).2.1, (weylTriple z).2.2, (weylTriple z).1) ∧
    weylTriple (weylAct WeylElt.s z) =
      ((weylTriple z).1, (weylTriple z).2.2, (weylTriple z).2.1) ∧
    weylTriple (weylAct WeylElt.rs z) =
      ((weylTriple z).2.1, (weylTriple z).1, (weylTriple z).2.2) ∧
    weylTriple (weylAct WeylElt.r2s z) =
      ((weylTriple z).2.2, (weylTriple z).2.1, (weylTriple z).1) := by
  refine ⟨rfl, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (simp only [weylTriple, weylAct, mulOmega, conjPoint, Prod.mk.injEq]
     refine ⟨?_, ?_, ?_⟩ <;> ring)

/-- Line 203 ("Permuting these values can preserve that order only by
fixing the triple"), for the Weyl action: if a Weyl image `g z` has the same
relative order of `2a-b, 2b-a, -a-b` as `z`, then it has the same triple. -/
theorem weylTriple_fixed_of_weylOrder_eq (g : WeylElt) (z : Point)
    (h : weylOrder (weylAct g z) = weylOrder z) :
    weylTriple (weylAct g z) = weylTriple z := by
  have hsix := weylTriple_weylAct z
  simp only [weylOrder, Prod.mk.injEq, sign_eq_sign_iff] at h
  obtain ⟨⟨_, h1⟩, ⟨_, h2⟩, _, h3⟩ := h
  refine triple_perm_order_fixed (p := (weylTriple z).1) (q := (weylTriple z).2.1)
    (r := (weylTriple z).2.2) (p' := (weylTriple (weylAct g z)).1)
    (q' := (weylTriple (weylAct g z)).2.1) (r' := (weylTriple (weylAct g z)).2.2)
    ?_ (by omega) (by omega) (by omega)
  cases g
  · exact Or.inl hsix.1
  · exact Or.inr (Or.inr (Or.inl hsix.2.1))
  · exact Or.inr (Or.inl hsix.2.2.1)
  · exact Or.inr (Or.inr (Or.inr (Or.inl hsix.2.2.2.1)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hsix.2.2.2.2.1))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hsix.2.2.2.2.2))))

/-- For an off-axis point the three values `2a-b, 2b-a, -a-b` are pairwise
distinct (their differences are `3(a-b)`, `3b`, `3a`). -/
theorem weylTriple_pairwise_ne {z : Point} (hz : OffAxis z) :
    (weylTriple z).1 ≠ (weylTriple z).2.1 ∧
    (weylTriple z).2.1 ≠ (weylTriple z).2.2 ∧
    (weylTriple z).1 ≠ (weylTriple z).2.2 := by
  obtain ⟨ha, hb, hab⟩ := hz
  simp only [weylTriple]
  refine ⟨?_, ?_, ?_⟩ <;> omega

/-- Line 203: a Weyl element that preserves the relative order of the
triple of an off-axis point is the identity. -/
theorem weylAct_eq_e_of_weylOrder_eq {z : Point} (hz : OffAxis z) {g : WeylElt}
    (h : weylOrder (weylAct g z) = weylOrder z) : g = WeylElt.e := by
  by_contra hg
  exact weylOrder_weylAct_ne hz hg h

/-! ## Disjointness of the six conjugate orbits -/

/-- Line 203: for an off-axis point `z` and two different Weyl elements
`g ≠ h`, the forward orbits of `g z` and `h z` never meet, at any pair of
times.  No periodicity is assumed. -/
theorem weylAct_orbit_ne {z : Point} (hz : OffAxis z) {g h : WeylElt}
    (hgh : g ≠ h) (n m : ℕ) : orbit (weylAct g z) n ≠ orbit (weylAct h z) m := by
  intro he
  apply weylChamber_weylAct_ne hz hgh
  rw [← weylChamber_orbit (weylAct g z) n, he, weylChamber_orbit]

/-- Line 203 ("a Weyl permutation cannot induce a nontrivial time shift on
an off-axis orbit"): no nontrivial Weyl image of an off-axis point is a
forward iterate of that point, and conversely. -/
theorem weylAct_no_time_shift {z : Point} (hz : OffAxis z) {g : WeylElt}
    (hg : g ≠ WeylElt.e) (n m : ℕ) : orbit (weylAct g z) n ≠ orbit z m :=
  weylAct_orbit_ne hz hg n m

/-- Line 203: the six conjugate forward orbits of an off-axis point are
pairwise disjoint as sets. -/
theorem weylAct_orbit_disjoint {z : Point} (hz : OffAxis z) {g h : WeylElt}
    (hgh : g ≠ h) :
    Disjoint (Set.range (orbit (weylAct g z))) (Set.range (orbit (weylAct h z))) := by
  rw [Set.disjoint_left]
  rintro x ⟨n, rfl⟩ ⟨m, hm⟩
  exact weylAct_orbit_ne hz hgh n m hm.symm

/-- The orbit set of a Weyl image is the Weyl image of the orbit set. -/
theorem weylAct_orbit_range (g : WeylElt) (z : Point) :
    Set.range (orbit (weylAct g z)) = weylAct g '' Set.range (orbit z) := by
  rw [← Set.range_comp]
  congr 1
  funext n
  exact orbit_weylAct g z n

/-- Line 203: the six conjugate orbit sets of an off-axis point are six
different sets. -/
theorem weylAct_orbit_range_injective {z : Point} (hz : OffAxis z) :
    Function.Injective (fun g : WeylElt => Set.range (orbit (weylAct g z))) := by
  intro g h he
  by_contra hgh
  have he' : Set.range (orbit (weylAct g z)) = Set.range (orbit (weylAct h z)) := he
  have hmem : weylAct g z ∈ Set.range (orbit (weylAct g z)) := ⟨0, rfl⟩
  have hmem' : weylAct g z ∈ Set.range (orbit (weylAct h z)) := he' ▸ hmem
  exact Set.disjoint_left.mp (weylAct_orbit_disjoint hz hgh) hmem hmem'

/-- Line 203 ("six distinct Weyl-conjugate cycles"): an off-axis point has
exactly six distinct conjugate orbit sets. -/
theorem weylAct_orbit_range_ncard {z : Point} (hz : OffAxis z) :
    (Set.range fun g : WeylElt => Set.range (orbit (weylAct g z))).ncard = 6 := by
  rw [Set.ncard_range_of_injective (weylAct_orbit_range_injective hz),
    Nat.card_eq_fintype_card, card_weylElt]

/-! ## Periodic points and cycles -/

/-- `orbit` is iteration of `step` (private: a generic helper, kept local to
avoid name clashes with other modules). -/
private theorem orbit_eq_iterate (z : Point) (n : ℕ) : orbit z n = step^[n] z := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ← ih]; rfl

/-- Additivity of the orbit in time (private generic helper). -/
private theorem orbit_add (z : Point) (m n : ℕ) :
    orbit z (m + n) = orbit (orbit z m) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [← Nat.add_assoc, orbit, ih, orbit]

/-- A point and its Weyl images return at exactly the same times. -/
theorem orbit_weylAct_eq_iff (g : WeylElt) (z : Point) (k : ℕ) :
    orbit (weylAct g z) k = weylAct g z ↔ orbit z k = z := by
  rw [orbit_weylAct]
  exact (weylAct_injective g).eq_iff

/-- A point and its Weyl images have the same least period (in the sense
of `Function.minimalPeriod step`, which is `0` for non-periodic points;
`orbit z n = step^[n] z` by definition of `orbit`). -/
theorem minimalPeriod_weylAct (g : WeylElt) (z : Point) :
    Function.minimalPeriod step (weylAct g z) = Function.minimalPeriod step z := by
  rw [Function.minimalPeriod_eq_minimalPeriod_iff]
  intro n
  simp only [Function.IsPeriodicPt, Function.IsFixedPt, ← orbit_eq_iterate]
  exact orbit_weylAct_eq_iff g z n

private theorem orbit_add_mul_period {z : Point} {k : ℕ} (hper : orbit z k = z)
    (n i : ℕ) : orbit z (n + i * k) = orbit z n := by
  induction i with
  | zero => simp
  | succ i ih =>
    have h : n + (i + 1) * k = k + (n + i * k) := by ring
    rw [h, orbit_add, hper, ih]

/-- The forward orbit of a periodic point is the finite set of its first
`k` points: this set is the cycle. -/
theorem orbit_range_of_periodic {z : Point} {k : ℕ} (hk : 0 < k)
    (hper : orbit z k = z) :
    Set.range (orbit z) = ↑((Finset.range k).image (orbit z)) := by
  ext x
  simp only [Set.mem_range, Finset.coe_image, Finset.coe_range, Set.mem_image, Set.mem_Iio]
  constructor
  · rintro ⟨n, rfl⟩
    refine ⟨n % k, Nat.mod_lt n hk, ?_⟩
    have h := orbit_add_mul_period hper (n % k) (n / k)
    rw [Nat.mod_add_div' n k] at h
    exact h.symm
  · rintro ⟨n, -, rfl⟩
    exact ⟨n, rfl⟩

/-- "Starting points are forgotten" (line 203): the orbit set of a periodic
point does not depend on the point of the cycle at which one starts. -/
theorem orbit_range_shift {z : Point} {k : ℕ} (hk : 0 < k) (hper : orbit z k = z)
    (i : ℕ) : Set.range (orbit (orbit z i)) = Set.range (orbit z) := by
  ext x
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨i + n, orbit_add z i n⟩
  · rintro ⟨n, rfl⟩
    refine ⟨n + i * (k - 1), ?_⟩
    have h : i + (n + i * (k - 1)) = n + i * k := by
      obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      simp only [Nat.add_sub_cancel]
      ring
    rw [← orbit_add, h, orbit_add_mul_period hper]

/-- Line 203, final sentence: **every off-axis cycle has six distinct
Weyl-conjugate cycles, even when starting points are forgotten.**
If `z` is off-axis and `F^k(z) = z` with `k > 0`, then each of the six Weyl
images is periodic with the same period `k` and the same least period, its
forward orbit is the finite cycle of its first `k` points, these six cycles
are pairwise disjoint as sets, and hence they are six different sets. -/
theorem weyl_six_cycles {z : Point} (hz : OffAxis z) {k : ℕ} (hk : 0 < k)
    (hper : orbit z k = z) :
    (∀ g, orbit (weylAct g z) k = weylAct g z) ∧
    (∀ g, Function.minimalPeriod step (weylAct g z) = Function.minimalPeriod step z) ∧
    (∀ g, Set.range (orbit (weylAct g z)) =
      ↑((Finset.range k).image (orbit (weylAct g z)))) ∧
    (∀ g h, g ≠ h →
      Disjoint ((Finset.range k).image (orbit (weylAct g z)))
        ((Finset.range k).image (orbit (weylAct h z)))) ∧
    (Set.range fun g : WeylElt => Set.range (orbit (weylAct g z))).ncard = 6 := by
  have hperg : ∀ g, orbit (weylAct g z) k = weylAct g z :=
    fun g => (orbit_weylAct_eq_iff g z k).mpr hper
  refine ⟨hperg, fun g => minimalPeriod_weylAct g z,
    fun g => orbit_range_of_periodic hk (hperg g), ?_, weylAct_orbit_range_ncard hz⟩
  intro g h hgh
  rw [← Finset.disjoint_coe, ← orbit_range_of_periodic hk (hperg g),
    ← orbit_range_of_periodic hk (hperg h)]
  exact weylAct_orbit_disjoint hz hgh

/-! ## Necessity of the off-axis hypothesis -/

/-- On the real axis complex conjugation is the identity, so the conjugate
orbit coincides with the orbit itself: the off-axis hypothesis of line 203
cannot be dropped. -/
theorem conjPoint_axis (n : ℤ) : conjPoint (n, 0) = (n, 0) := by
  simp [conjPoint]

/-- A point is on one of the three axes exactly when it is fixed by a
nontrivial Weyl element (one of the three reflections). -/
theorem not_offAxis_iff_exists_fixed (z : Point) :
    ¬ OffAxis z ↔ ∃ g, g ≠ WeylElt.e ∧ weylAct g z = z := by
  constructor
  · intro h
    have h' : z.1 = 0 ∨ z.2 = 0 ∨ z.1 = z.2 := by
      unfold OffAxis at h
      omega
    rcases h' with h0 | h0 | h0
    · refine ⟨WeylElt.r2s, by decide, ?_⟩
      apply Prod.ext <;> simp only [weylAct, mulOmega, conjPoint] <;> omega
    · refine ⟨WeylElt.s, by decide, ?_⟩
      apply Prod.ext <;> simp only [weylAct, conjPoint] <;> omega
    · refine ⟨WeylElt.rs, by decide, ?_⟩
      apply Prod.ext <;> simp only [weylAct, mulOmega, conjPoint] <;> omega
  · rintro ⟨g, hg, hfix⟩ hz
    have h := weylAct_orbit_ne hz hg 0 0
    exact h hfix

/-- The off-axis hypothesis of line 203 is sharp: a point is off-axis
exactly when its six Weyl images are pairwise different points. -/
theorem offAxis_iff_weylAct_injective (z : Point) :
    OffAxis z ↔ Function.Injective (fun g : WeylElt => weylAct g z) := by
  constructor
  · intro hz g h he
    by_contra hgh
    exact weylAct_orbit_ne hz hgh 0 0 he
  · intro hinj
    by_contra hz
    obtain ⟨g, hg, hfix⟩ := (not_offAxis_iff_exists_fixed z).mp hz
    exact hg (hinj (hfix : weylAct g z = weylAct WeylElt.e z))

/-- A concrete on-axis cycle: `1 ↔ 2` on the real axis is fixed pointwise
by complex conjugation, so its Weyl orbit consists of only three cycles. -/
theorem axis_cycle_example :
    orbit (1, 0) 2 = (1, 0) ∧ weylAct WeylElt.s (1, 0) = (1, 0) ∧
      ¬ OffAxis (1, 0) := by
  refine ⟨by decide, by decide, ?_⟩
  intro h
  exact h.2.1 rfl

#print axioms step_sign_iff
#print axioms orbit_sign_iff
#print axioms weylChamber_orbit
#print axioms weylTriple_order_orbit
#print axioms weylOrder_orbit
#print axioms weylAct_weylMul
#print axioms weylChamber_weylAct_ne
#print axioms weylOrder_weylAct_ne
#print axioms triple_perm_order_fixed
#print axioms weylTriple_weylAct
#print axioms weylTriple_fixed_of_weylOrder_eq
#print axioms weylAct_eq_e_of_weylOrder_eq
#print axioms weylAct_orbit_ne
#print axioms weylAct_orbit_disjoint
#print axioms weylAct_orbit_range_ncard
#print axioms minimalPeriod_weylAct
#print axioms weyl_six_cycles
#print axioms offAxis_iff_weylAct_injective
#print axioms axis_cycle_example

end ColoredCarry
