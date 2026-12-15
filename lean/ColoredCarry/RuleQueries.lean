import ColoredCarry.PrefixGap

/-! A relation describes all legal rows. A projection determines a question
if equal projected values always give equivalent answers. No finite table
or bound on positive integers is used. -/

namespace ColoredCarry.RuleQueries
open ColoredCarry.ResonantClosure

/-- Functional dependency for a truth-valued column. -/
def Determines {A K : Type} (key : A → K) (question : A → Prop) : Prop :=
  ∀ a b, key a = key b → (question a ↔ question b)

/-- Exactly the questions that factor through a projection can be
answered from the projected data alone. This is a logical factorization. -/
theorem determines_iff_lookup {A K : Type} (key : A → K) (question : A → Prop) :
    Determines key question ↔
      ∃ lookup : K → Prop, ∀ a, lookup (key a) ↔ question a := by
  constructor
  · intro h
    refine ⟨fun k => ∃ b, key b = k ∧ question b, ?_⟩
    intro a
    constructor
    · rintro ⟨b, hb, hq⟩
      exact (h b a hb).mp hq
    · intro hq
      exact ⟨a, rfl, hq⟩
  · rintro ⟨lookup, h⟩ a b hab
    have ha := h a
    rw [hab] at ha
    exact ha.symm.trans (h b)

/-- The forward parity labels are the reverse of the inverse word.
Only positions less than steps are used. -/
structure Pattern where
  steps : ℕ
  bits : ℕ → Bool
  nonempty : 0 < steps

/-- Follow a particular word from ancestor x to target y. -/
def Segment (p : Pattern) (y x : ℤ) : Prop :=
  (∀ i < p.steps, scalarOrbit 1 x i % 2 = digit (p.bits i)) ∧
  scalarOrbit 1 x p.steps = y

/-- The affine equation is both necessary and sufficient for a real
integer segment with the requested parity labels. -/
theorem segment_iff (p : Pattern) (y x : ℤ) :
    Segment p y x ↔ numerator p.bits x p.steps = 2^p.steps*y := by
  constructor
  · rintro ⟨hp, he⟩
    rw [prefix_numerator p.bits p.steps x hp, he]
  · exact realize_endpoint p.bits x p.steps y

/-- The path and target identify at most one ancestor. -/
theorem unique_ancestor (p : Pattern) (y x z : ℤ)
    (hx : Segment p y x) (hz : Segment p y z) : x = z := by
  have he := ((segment_iff p y x).mp hx).trans ((segment_iff p y z).mp hz).symm
  unfold numerator at he
  exact mul_left_cancel₀ (by positivity : (3 : ℤ)^oddCount p.bits p.steps ≠ 0)
    (add_right_cancel he)

/-- The unit-path query projects away x. A unit is coprime to three. -/
def Admits (p : Pattern) (y : ℤ) : Prop :=
  0 < y ∧ ∃ x : ℤ, 0 < x ∧ x % 3 ≠ 0 ∧ Segment p y x

/-- Return uses the same value for both roles. A shorter period is allowed. -/
def HasReturn (p : Pattern) : Prop :=
  ∃ y : ℤ, 0 < y ∧ Segment p y y

/-- Two integer columns from the affine map, in the order (P-Q, B). -/
def returnKey (p : Pattern) : ℤ × ℤ :=
  (D p.bits p.steps, C p.bits p.steps)

theorem hasReturn_iff (p : Pattern) :
    HasReturn p ↔ ∃ y : ℤ, 0 < y ∧ (returnKey p).2 = (returnKey p).1*y := by
  unfold HasReturn
  apply exists_congr
  intro y
  rw [segment_iff]
  change (0 < y ∧ numerator p.bits y p.steps = 2^p.steps*y) ↔
    (0 < y ∧ C p.bits p.steps = D p.bits p.steps*y)
  unfold numerator D
  rw [sub_mul]
  omega

theorem returnKey_determines_return : Determines returnKey HasReturn := by
  intro p q he
  rw [hasReturn_iff p, hasReturn_iff q, he]

/-- Every modulus with these two divisibility facts certifies an empty
return query. In particular, no search through starting integers is needed. -/
theorem obstruction (p : Pattern) (m : ℤ)
    (hd : m ∣ (returnKey p).1) (hb : ¬ m ∣ (returnKey p).2) :
    ¬ HasReturn p := by
  intro h
  obtain ⟨y, _, hy⟩ := (hasReturn_iff p).mp h
  apply hb
  rw [hy]
  exact dvd_mul_of_dvd_left hd y

def pathDO : Pattern := ⟨2, fun i => decide (i = 0), by decide⟩
def pathDOD : Pattern := ⟨3, fun i => decide (i = 1), by decide⟩

theorem segment_do (y x : ℤ) : Segment pathDO y x ↔ 3*x+1 = 4*y := by
  rw [segment_iff]
  unfold numerator
  rw [show (3 : ℤ)^oddCount pathDO.bits pathDO.steps = 3 by decide,
      show C pathDO.bits pathDO.steps = 1 by decide,
      show (2 : ℤ)^pathDO.steps = 4 by decide]

theorem segment_dod (y x : ℤ) : Segment pathDOD y x ↔ 3*x+2 = 8*y := by
  rw [segment_iff]
  unfold numerator
  rw [show (3 : ℤ)^oddCount pathDOD.bits pathDOD.steps = 3 by decide,
      show C pathDOD.bits pathDOD.steps = 2 by decide,
      show (2 : ℤ)^pathDOD.steps = 8 by decide]

/-- The code 12 reads trits from the units place. -/
def code12 (y : ℤ) : Prop := 0 < y ∧ y % 3 = 1 ∧ y % 9 ≠ 7

theorem admits_do (y : ℤ) : Admits pathDO y ↔ code12 y := by
  unfold Admits code12
  constructor
  · rintro ⟨hy, x, hx, hu, hs⟩
    rw [segment_do] at hs
    omega
  · rintro ⟨hy, h3, h9⟩
    refine ⟨hy, (4*y-1)/3, ?_, ?_, (segment_do _ _).mpr ?_⟩ <;> omega

theorem admits_dod (y : ℤ) : Admits pathDOD y ↔ code12 y := by
  unfold Admits code12
  constructor
  · rintro ⟨hy, x, hx, hu, hs⟩
    rw [segment_dod] at hs
    omega
  · rintro ⟨hy, h3, h9⟩
    refine ⟨hy, (8*y-2)/3, ?_, ?_, (segment_dod _ _).mpr ?_⟩ <;> omega

theorem do_returns : HasReturn pathDO :=
  ⟨1, by decide, (segment_do 1 1).mpr (by decide)⟩

theorem dod_translation (y x : ℤ) (h : Segment pathDOD y x) :
    (x-y) % 5 = 1 := by
  rw [segment_dod] at h
  omega

theorem dod_no_return : ¬ HasReturn pathDOD :=
  obstruction pathDOD 5 (by decide) (by decide)

/-- Even the entire set of admitted targets loses information about closure. -/
theorem admission_does_not_determine_return : ¬ Determines Admits HasReturn := by
  intro h
  have he : Admits pathDO = Admits pathDOD := by
    funext y
    exact propext ((admits_do y).trans (admits_dod y).symm)
  exact dod_no_return ((h pathDO pathDOD he).mp do_returns)

end ColoredCarry.RuleQueries
