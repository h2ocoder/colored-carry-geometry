import ColoredCarry.E2Coding

/-!
# Label permutations acting on `E₂` (manuscript `thm:s4`, as stated)

Manuscript `thm:s4` (`paper/colored_carry_geometry.tex`, lines 780–786):
*within the four-symbol permutation group, a permutation preserves
rational-coordinate points of `E₂` if and only if it fixes zero; each of the
other eighteen permutations sends at least one actual Eisenstein integer to a
point with a nonrational coordinate.*

`LabelPermutations.lean` proves the `E₂`-free content of this theorem, with
"the image of `P` under `σ` is rational" rendered as `RationalRealizes (σ ∘
code P)`.  Here the statement is proved in the form of the manuscript, on the
model `E₂ = ℤ_[2] × ℤ_[2]` of `E2Coding.lean` (`(a, b)` standing for `a + bω`;
the ring `ℤ₂[ω]` is not constructed), using the coding bijection
`padicCodeEquiv : E₂ ≃ (ℕ → CarryColor)` proved there:

* `IsRationalPoint z`: both coordinates of `z ∈ E₂` are (images of) rational
  numbers; equivalently (`isRationalPoint_iff`) `z` is the image of a pair of
  rationals with odd denominators.
* `labelPermAct σ z = Q⁻¹(σ ∘ Q(z))`: the action of a permutation `σ` of the
  four labels on `E₂` through the coding `Q = padicCode`.  It is a group
  action by isometries commuting with `F` (`labelPermAct_one`,
  `labelPermAct_mul`, `e2Dist_labelPermAct`, `padicStep_labelPermAct`).
* `labelPermAct_preserves_rational_iff`, `labelPermAct_moves_integer_point`,
  `label_permutation_classification_E2`: manuscript `thm:s4`.  "A point with
  a nonrational coordinate" is `¬ IsRationalPoint` (`not_isRationalPoint_iff`,
  `labelPermAct_integer_point_nonrational_coordinate`).
* `labelPermAct_eq_padicWeyl`: a permutation fixing zero acts on all of `E₂`
  as the `ℤ₂`-linear map `padicWeyl σ` with the integer matrix of `weylMap σ`
  ("every permutation fixing zero is geometric").

The mathematical input (the two-letter complement obstruction and the Weyl
maps) is entirely in `LabelPermutations.lean`; this file only transports it
through the coding bijection.
-/

namespace ColoredCarry

/-! ## Part 1 (T7): rational points of `E₂` -/

/-- A point of `E₂ = ℤ₂ × ℤ₂` with rational coordinates: both coordinates are
images of rational numbers in `ℚ₂`. -/
def IsRationalPoint (z : ℤ_[2] × ℤ_[2]) : Prop :=
  ∃ x y : ℚ, ((x : ℚ_[2]) = (z.1 : ℚ_[2])) ∧ ((y : ℚ_[2]) = (z.2 : ℚ_[2]))

/-- The rational-coordinate points of `E₂` are exactly the images of the pairs
of rationals with odd denominators. -/
theorem isRationalPoint_iff (z : ℤ_[2] × ℤ_[2]) :
    IsRationalPoint z ↔ ∃ q : ℚ × ℚ, ∃ hq : OddDen₂ q,
      z = (ratToPadicInt q.1 hq.fst, ratToPadicInt q.2 hq.snd) := by
  constructor
  · rintro ⟨x, y, hx, hy⟩
    have ox : OddDen x := (oddDen_iff_padic_norm_le_one x).mpr (by rw [hx]; exact z.1.2)
    have oy : OddDen y := (oddDen_iff_padic_norm_le_one y).mpr (by rw [hy]; exact z.2.2)
    exact ⟨(x, y), ⟨ox, oy⟩, Prod.ext (PadicInt.ext hx.symm) (PadicInt.ext hy.symm)⟩
  · rintro ⟨q, hq, rfl⟩
    exact ⟨q.1, q.2, rfl, rfl⟩

/-- The image of a rational pair with odd denominators is a rational point. -/
theorem isRationalPoint_ratToPadicInt (q : ℚ × ℚ) (hq : OddDen₂ q) :
    IsRationalPoint (ratToPadicInt q.1 hq.fst, ratToPadicInt q.2 hq.snd) :=
  (isRationalPoint_iff _).mpr ⟨q, hq, rfl⟩

/-- Eisenstein integers are rational points of `E₂`. -/
theorem isRationalPoint_intToE2 (P : Point) : IsRationalPoint (intToE2 P) := by
  rw [intToE2_eq_ratToPadicInt]
  exact isRationalPoint_ratToPadicInt ((P.1 : ℚ), (P.2 : ℚ)) (oddDen₂_intCast P)

/-- A point is not rational exactly when one of its two coordinates is not a
rational number ("a point with a nonrational coordinate"). -/
theorem not_isRationalPoint_iff (z : ℤ_[2] × ℤ_[2]) :
    ¬ IsRationalPoint z ↔
      (∀ x : ℚ, (x : ℚ_[2]) ≠ (z.1 : ℚ_[2])) ∨ (∀ y : ℚ, (y : ℚ_[2]) ≠ (z.2 : ℚ_[2])) := by
  constructor
  · intro h
    by_contra hc
    rw [not_or] at hc
    obtain ⟨h1, h2⟩ := hc
    obtain ⟨x, hx⟩ := not_forall.mp h1
    obtain ⟨y, hy⟩ := not_forall.mp h2
    exact h ⟨x, y, not_not.mp hx, not_not.mp hy⟩
  · rintro (h | h) ⟨x, y, hx, hy⟩
    · exact h x hx
    · exact h y hy

/-! ## Part 2 (T8): the action of the label permutations on `E₂` -/

/-- The action of a permutation `σ` of the four labels on `E₂` through the
coding: `labelPermAct σ z = Q⁻¹(σ ∘ Q(z))` (manuscript `thm:s4`). -/
noncomputable def labelPermAct (σ : Equiv.Perm CarryColor) (z : ℤ_[2] × ℤ_[2]) :
    ℤ_[2] × ℤ_[2] :=
  padicCodeEquiv.symm (fun n => σ (padicCode z n))

/-- The code of `labelPermAct σ z` is the code of `z` relabelled by `σ`. -/
theorem padicCode_labelPermAct (σ : Equiv.Perm CarryColor) (z : ℤ_[2] × ℤ_[2]) (n : ℕ) :
    padicCode (labelPermAct σ z) n = σ (padicCode z n) :=
  congrFun (padicCode_padicCodeEquiv_symm (fun n => σ (padicCode z n))) n

/-- `labelPermAct σ z` is the unique point whose code is the code of `z`
relabelled by `σ`. -/
theorem labelPermAct_eq_iff (σ : Equiv.Perm CarryColor) (z w : ℤ_[2] × ℤ_[2]) :
    labelPermAct σ z = w ↔ ∀ n, padicCode w n = σ (padicCode z n) := by
  constructor
  · rintro rfl n
    exact padicCode_labelPermAct σ z n
  · intro h
    exact padicCode_injective (funext fun n => by rw [padicCode_labelPermAct, h n])

/-- The identity permutation acts trivially. -/
theorem labelPermAct_one (z : ℤ_[2] × ℤ_[2]) : labelPermAct 1 z = z :=
  (labelPermAct_eq_iff 1 z z).mpr fun _ => rfl

/-- The label permutations act on `E₂` (left action of the group
`Equiv.Perm CarryColor`). -/
theorem labelPermAct_mul (σ τ : Equiv.Perm CarryColor) (z : ℤ_[2] × ℤ_[2]) :
    labelPermAct (σ * τ) z = labelPermAct σ (labelPermAct τ z) :=
  (labelPermAct_eq_iff (σ * τ) z _).mpr fun n => by
    rw [padicCode_labelPermAct, padicCode_labelPermAct, Equiv.Perm.mul_apply]

/-- Each label permutation acts bijectively on `E₂`. -/
theorem labelPermAct_bijective (σ : Equiv.Perm CarryColor) :
    Function.Bijective (labelPermAct σ) := by
  refine Function.bijective_iff_has_inverse.mpr ⟨labelPermAct σ⁻¹, fun z => ?_, fun z => ?_⟩
  · rw [← labelPermAct_mul, inv_mul_cancel, labelPermAct_one]
  · rw [← labelPermAct_mul, mul_inv_cancel, labelPermAct_one]

/-- The label permutations commute with the lattice map `F` on `E₂`: they are
symbolic symmetries of the dynamics. -/
theorem padicStep_labelPermAct (σ : Equiv.Perm CarryColor) (z : ℤ_[2] × ℤ_[2]) :
    padicStep (labelPermAct σ z) = labelPermAct σ (padicStep z) :=
  ((labelPermAct_eq_iff σ (padicStep z) _).mpr fun n => by
    rw [padicCode_padicStep, padicCode_padicStep, padicCode_labelPermAct]).symm

private theorem prefixDist_perm (σ : Equiv.Perm CarryColor) (c c' : ℕ → CarryColor) :
    prefixDist (fun n => σ (c n)) (fun n => σ (c' n)) = prefixDist c c' := by
  by_cases h : ∃ n, c n ≠ c' n
  · have hn := Nat.find_spec h
    have hmin : ∀ i < Nat.find h, c i = c' i := fun i hi => not_not.mp (Nat.find_min h hi)
    rw [prefixDist_of_first_ne hn hmin,
      prefixDist_of_first_ne (c := fun n => σ (c n)) (c' := fun n => σ (c' n))
        (n := Nat.find h) (fun e => hn (σ.injective e)) (fun i hi => congrArg σ (hmin i hi))]
  · have hc : c = c' := funext fun n => by_contra fun hn => h ⟨n, hn⟩
    rw [hc, prefixDist_self, prefixDist_self]

/-- The label permutations act on `E₂` by isometries of the metric
`d(z,z') = 2^{-min(v₂(a-a'), v₂(b-b'))}`. -/
theorem e2Dist_labelPermAct (σ : Equiv.Perm CarryColor) (z z' : ℤ_[2] × ℤ_[2]) :
    e2Dist (labelPermAct σ z) (labelPermAct σ z') = e2Dist z z' := by
  have h1 : padicCode (labelPermAct σ z) = fun n => σ (padicCode z n) :=
    funext (padicCode_labelPermAct σ z)
  have h2 : padicCode (labelPermAct σ z') = fun n => σ (padicCode z' n) :=
    funext (padicCode_labelPermAct σ z')
  rw [e2Dist_eq_prefixDist, e2Dist_eq_prefixDist, h1, h2, prefixDist_perm]

/-! ## Part 3 (T8): manuscript `thm:s4` on `E₂` -/

/-- Bridge to `LabelPermutations.lean`: for a rational point `q` with odd
denominators, the image of `q` under the label permutation `σ` is a rational
point of `E₂` if and only if the relabelled code `σ ∘ code(q)` is rationally
realized. -/
theorem isRationalPoint_labelPermAct_iff (σ : Equiv.Perm CarryColor) (q : ℚ × ℚ)
    (hq : OddDen₂ q) :
    IsRationalPoint (labelPermAct σ (ratToPadicInt q.1 hq.fst, ratToPadicInt q.2 hq.snd)) ↔
      RationalRealizes (fun n => σ (ratColorCode q n)) := by
  rw [isRationalPoint_iff]
  constructor
  · rintro ⟨q', hq', h⟩
    refine ⟨q', hq', fun n => ?_⟩
    rw [← padicCode_ratToPadicInt q' hq', ← h, padicCode_labelPermAct,
      padicCode_ratToPadicInt q hq]
  · rintro ⟨q', hq', h⟩
    refine ⟨q', hq', (labelPermAct_eq_iff _ _ _).mpr fun n => ?_⟩
    rw [padicCode_ratToPadicInt q' hq', h n, padicCode_ratToPadicInt q hq]

/-- Bridge for Eisenstein integers: the image of the integer point `P` under
`σ` is a rational point of `E₂` if and only if `σ ∘ code(P)` is rationally
realized. -/
theorem isRationalPoint_labelPermAct_intToE2_iff (σ : Equiv.Perm CarryColor) (P : Point) :
    IsRationalPoint (labelPermAct σ (intToE2 P)) ↔
      RationalRealizes (fun n => σ (colorOf (orbit P n))) := by
  rw [intToE2_eq_ratToPadicInt]
  have h := isRationalPoint_labelPermAct_iff σ ((P.1 : ℚ), (P.2 : ℚ)) (oddDen₂_intCast P)
  simp only [ratColorCode_intCast] at h
  exact h

/-- Manuscript `thm:s4`, first sentence, on `E₂`: a permutation `σ` of the four
labels, acting on `E₂` through the coding, preserves the rational-coordinate
points of `E₂` if and only if it fixes zero. -/
theorem labelPermAct_preserves_rational_iff (σ : Equiv.Perm CarryColor) :
    (∀ z : ℤ_[2] × ℤ_[2], IsRationalPoint z → IsRationalPoint (labelPermAct σ z)) ↔
      σ .zero = .zero := by
  rw [← label_perm_preserves_rational_iff σ]
  constructor
  · intro h q hq
    exact (isRationalPoint_labelPermAct_iff σ q hq).mp
      (h _ (isRationalPoint_ratToPadicInt q hq))
  · intro h z hz
    obtain ⟨q, hq, rfl⟩ := (isRationalPoint_iff z).mp hz
    exact (isRationalPoint_labelPermAct_iff σ q hq).mpr (h q hq)

/-- Manuscript `thm:s4`, second sentence, on `E₂`: a permutation `σ` moving
zero sends at least one actual Eisenstein integer to a point of `E₂` that is
not a rational-coordinate point. -/
theorem labelPermAct_moves_integer_point (σ : Equiv.Perm CarryColor)
    (hσ : σ .zero ≠ .zero) :
    ∃ P : Point, ¬ IsRationalPoint (labelPermAct σ (intToE2 P)) := by
  obtain ⟨P, hP⟩ := label_perm_moves_integer_point σ hσ
  exact ⟨P, fun h => hP ((isRationalPoint_labelPermAct_intToE2_iff σ P).mp h)⟩

/-- Manuscript `thm:s4`, second sentence, with the coordinate made explicit:
for `σ` moving zero there is an Eisenstein integer `P` whose image has a
nonrational first coordinate or a nonrational second coordinate. -/
theorem labelPermAct_integer_point_nonrational_coordinate (σ : Equiv.Perm CarryColor)
    (hσ : σ .zero ≠ .zero) :
    ∃ P : Point,
      (∀ x : ℚ, (x : ℚ_[2]) ≠ ((labelPermAct σ (intToE2 P)).1 : ℚ_[2])) ∨
      (∀ y : ℚ, (y : ℚ_[2]) ≠ ((labelPermAct σ (intToE2 P)).2 : ℚ_[2])) := by
  obtain ⟨P, hP⟩ := labelPermAct_moves_integer_point σ hσ
  exact ⟨P, (not_isRationalPoint_iff _).mp hP⟩

/-- The explicit witnesses of the manuscript proof: for `σ` moving zero and
`a > 0`, the images of the two integer points `obstructionPoint σ a`,
`obstructionPoint' σ a` (Weyl images of the divergent point `(a, -1 - a)`) are
not both rational points of `E₂`. -/
theorem labelPermAct_obstruction_not_both_rational (σ : Equiv.Perm CarryColor)
    (hσ : σ .zero ≠ .zero) {a : ℤ} (ha : 0 < a) :
    ¬ (IsRationalPoint (labelPermAct σ (intToE2 (obstructionPoint σ a))) ∧
       IsRationalPoint (labelPermAct σ (intToE2 (obstructionPoint' σ a)))) := by
  rintro ⟨h1, h2⟩
  exact label_perm_not_both_rational σ hσ ha
    ⟨(isRationalPoint_labelPermAct_intToE2_iff σ _).mp h1,
      (isRationalPoint_labelPermAct_intToE2_iff σ _).mp h2⟩

/-- Manuscript `thm:s4` (global rationality-preserving label permutations), on
`E₂ = ℤ₂ × ℤ₂` with the action `labelPermAct σ = Q⁻¹ ∘ σ ∘ Q`: a label
permutation preserves the rational-coordinate points of `E₂` if and only if it
fixes zero; exactly eighteen permutations move zero; and each of them sends at
least one Eisenstein integer to a point that is not rational. -/
theorem label_permutation_classification_E2 :
    (∀ σ : Equiv.Perm CarryColor,
      (∀ z : ℤ_[2] × ℤ_[2], IsRationalPoint z → IsRationalPoint (labelPermAct σ z)) ↔
        σ .zero = .zero) ∧
    Fintype.card {σ : Equiv.Perm CarryColor // σ .zero ≠ .zero} = 18 ∧
    (∀ σ : Equiv.Perm CarryColor, σ .zero ≠ .zero →
      ∃ P : Point, ¬ IsRationalPoint (labelPermAct σ (intToE2 P))) :=
  ⟨labelPermAct_preserves_rational_iff, card_perm_moving_zero,
    labelPermAct_moves_integer_point⟩

/-- Exactly six of the twenty-four label permutations preserve the
rational-coordinate points of `E₂` (the geometric `S₃`); complement of "the
other eighteen" in manuscript `thm:s4`. -/
theorem card_labelPermAct_preserving_rational :
    Nat.card {σ : Equiv.Perm CarryColor //
      ∀ z : ℤ_[2] × ℤ_[2], IsRationalPoint z → IsRationalPoint (labelPermAct σ z)} = 6 := by
  rw [Nat.card_congr (Equiv.subtypeEquivRight labelPermAct_preserves_rational_iff),
    Nat.card_eq_fintype_card, card_perm_fixing_zero]

/-! ## Part 4: permutations fixing zero are geometric on all of `E₂` -/

/-- The Weyl map of `E₂` attached to a label permutation `τ`: the `ℤ₂`-linear
map with the integer matrix of `weylMap τ` (columns `colorCorrection (τ 1)`,
`colorCorrection (τ ω)`). -/
noncomputable def padicWeyl (τ : Equiv.Perm CarryColor) (z : ℤ_[2] × ℤ_[2]) :
    ℤ_[2] × ℤ_[2] :=
  (z.1 * (((colorCorrection (τ .one)).1 : ℤ) : ℤ_[2]) +
      z.2 * (((colorCorrection (τ .omega)).1 : ℤ) : ℤ_[2]),
   z.1 * (((colorCorrection (τ .one)).2 : ℤ) : ℤ_[2]) +
      z.2 * (((colorCorrection (τ .omega)).2 : ℤ) : ℤ_[2]))

/-- On Eisenstein integers `padicWeyl τ` is `weylMap τ`. -/
theorem padicWeyl_intToE2 (τ : Equiv.Perm CarryColor) (P : Point) :
    padicWeyl τ (intToE2 P) = intToE2 (weylMap τ P) := by
  refine Prod.ext ?_ ?_ <;> simp [padicWeyl, intToE2, weylMap]

/-- For `τ` fixing zero, `padicWeyl τ` permutes the residue classes modulo
`2E₂` by `τ`. -/
theorem padicColor_padicWeyl (τ : Equiv.Perm CarryColor) (h : τ .zero = .zero)
    (z : ℤ_[2] × ℤ_[2]) : padicColor (padicWeyl τ z) = τ (padicColor z) := by
  have hc : padicColor z = padicColor (intToE2 (colorCorrection (padicColor z))) := by
    rw [padicColor_intToE2, colorOf_colorCorrection]
  obtain ⟨d1, d2⟩ := (padicColor_eq_iff _ _).mp hc
  have hw : padicColor (padicWeyl τ z) =
      padicColor (padicWeyl τ (intToE2 (colorCorrection (padicColor z)))) := by
    rw [padicColor_eq_iff]
    constructor
    · have e : (padicWeyl τ z).1 -
          (padicWeyl τ (intToE2 (colorCorrection (padicColor z)))).1 =
          (z.1 - (intToE2 (colorCorrection (padicColor z))).1) *
              (((colorCorrection (τ .one)).1 : ℤ) : ℤ_[2]) +
            (z.2 - (intToE2 (colorCorrection (padicColor z))).2) *
              (((colorCorrection (τ .omega)).1 : ℤ) : ℤ_[2]) := by
        simp only [padicWeyl]
        ring
      rw [e]
      exact dvd_add (Dvd.dvd.mul_right d1 _) (Dvd.dvd.mul_right d2 _)
    · have e : (padicWeyl τ z).2 -
          (padicWeyl τ (intToE2 (colorCorrection (padicColor z)))).2 =
          (z.1 - (intToE2 (colorCorrection (padicColor z))).1) *
              (((colorCorrection (τ .one)).2 : ℤ) : ℤ_[2]) +
            (z.2 - (intToE2 (colorCorrection (padicColor z))).2) *
              (((colorCorrection (τ .omega)).2 : ℤ) : ℤ_[2]) := by
        simp only [padicWeyl]
        ring
      rw [e]
      exact dvd_add (Dvd.dvd.mul_right d1 _) (Dvd.dvd.mul_right d2 _)
  rw [hw, padicWeyl_intToE2, padicColor_intToE2, weylMap_colorCorrection τ h,
    colorOf_colorCorrection]

private theorem two_mul_cancel' {a b : ℤ_[2]} (h : 2 * a = 2 * b) : a = b :=
  mul_left_cancel₀ two_ne_zero h

/-- For `τ` fixing zero, `padicWeyl τ` commutes with the lattice map `F` on
`E₂`. -/
theorem padicStep_padicWeyl (τ : Equiv.Perm CarryColor) (h : τ .zero = .zero)
    (z : ℤ_[2] × ℤ_[2]) : padicStep (padicWeyl τ z) = padicWeyl τ (padicStep z) := by
  obtain ⟨a1, a2⟩ := two_mul_padicStep z
  obtain ⟨b1, b2⟩ := two_mul_padicStep (padicWeyl τ z)
  rw [padicColor_padicWeyl τ h, colorMul_perm τ h, ← weylMap_colorCorrection τ h] at b1 b2
  refine Prod.ext (two_mul_cancel' ?_) (two_mul_cancel' ?_)
  · have e : 2 * (padicWeyl τ (padicStep z)).1 =
        (2 * (padicStep z).1) * (((colorCorrection (τ .one)).1 : ℤ) : ℤ_[2]) +
          (2 * (padicStep z).2) * (((colorCorrection (τ .omega)).1 : ℤ) : ℤ_[2]) := by
      simp only [padicWeyl]
      ring
    rw [b1, e, a1, a2]
    simp only [padicWeyl, weylMap]
    push_cast
    ring
  · have e : 2 * (padicWeyl τ (padicStep z)).2 =
        (2 * (padicStep z).1) * (((colorCorrection (τ .one)).2 : ℤ) : ℤ_[2]) +
          (2 * (padicStep z).2) * (((colorCorrection (τ .omega)).2 : ℤ) : ℤ_[2]) := by
      simp only [padicWeyl]
      ring
    rw [b2, e, a1, a2]
    simp only [padicWeyl, weylMap]
    push_cast
    ring

/-- For `τ` fixing zero, `padicWeyl τ` relabels the four-symbol code by `τ`. -/
theorem padicCode_padicWeyl (τ : Equiv.Perm CarryColor) (h : τ .zero = .zero)
    (z : ℤ_[2] × ℤ_[2]) (n : ℕ) : padicCode (padicWeyl τ z) n = τ (padicCode z n) := by
  induction n generalizing z with
  | zero => exact padicColor_padicWeyl τ h z
  | succ n ih =>
    rw [← padicCode_padicStep, padicStep_padicWeyl τ h, ih, padicCode_padicStep]

/-- Manuscript `thm:s4`, converse half ("every permutation fixing zero is
geometric"), on all of `E₂`: a label permutation fixing zero acts on `E₂` as
the `ℤ₂`-linear Weyl map `padicWeyl σ`, whose matrix has integer entries. -/
theorem labelPermAct_eq_padicWeyl (σ : Equiv.Perm CarryColor) (h : σ .zero = .zero)
    (z : ℤ_[2] × ℤ_[2]) : labelPermAct σ z = padicWeyl σ z :=
  (labelPermAct_eq_iff σ z _).mpr (padicCode_padicWeyl σ h z)

/-- A label permutation fixing zero maps Eisenstein integers to Eisenstein
integers, by the Weyl map `weylMap σ` of `LabelPermutations.lean`. -/
theorem labelPermAct_intToE2_of_fix_zero (σ : Equiv.Perm CarryColor) (h : σ .zero = .zero)
    (P : Point) : labelPermAct σ (intToE2 P) = intToE2 (weylMap σ P) := by
  rw [labelPermAct_eq_padicWeyl σ h, padicWeyl_intToE2]

#print axioms isRationalPoint_iff
#print axioms labelPermAct_mul
#print axioms e2Dist_labelPermAct
#print axioms padicStep_labelPermAct
#print axioms isRationalPoint_labelPermAct_iff
#print axioms labelPermAct_obstruction_not_both_rational
#print axioms labelPermAct_integer_point_nonrational_coordinate
#print axioms label_permutation_classification_E2
#print axioms card_labelPermAct_preserving_rational
#print axioms labelPermAct_eq_padicWeyl
#print axioms labelPermAct_intToE2_of_fix_zero

end ColoredCarry
