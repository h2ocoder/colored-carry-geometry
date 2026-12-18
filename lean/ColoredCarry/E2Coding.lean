import ColoredCarry.LabelPermutations
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The four-symbol coding of `E₂` (manuscript lines 191–195)

Manuscript, Section "Period locking and critical fiber dimension"
(`paper/colored_carry_geometry.tex`, lines 191–195): *put `E₂ = ℤ₂[ω]` with the
metric `d(z,z') = 2^{-min(v₂(a-a'), v₂(b-b'))}`.  Every inverse branch
`g_u(y) = (2y - u)/m_u` (`m_0 = 1`, `m_u = 3` otherwise) maps `E₂` bijectively
onto the residue class `u` modulo `2E₂` and is a similarity of ratio `1/2`.
Consequently the full four-symbol itinerary map `Q` is an isometric bijection
to the one-sided full shift with the common-prefix metric, and conjugates `F`
to the shift.*

## Model

`E₂` is modelled as the type `ℤ_[2] × ℤ_[2]`, the pair `(a, b)` standing for
`a + bω`; this is the model on which `padicStep` (`RationalTransport.lean`) is
defined.  The ring structure of `ℤ₂[ω]` is **not** constructed and is not
needed: the statements only involve the additive group, multiplication by the
rational integers `2`, `3`, the residue classes modulo `2E₂` (pairs of
residues modulo two) and the two coordinate valuations.  The one-sided full
shift is the type `ℕ → CarryColor` with `codeShift`.

## Contents

* Part 1: `padicColor`, `padicCode` (the map `Q`), the embedding `intToE2` of
  integer points, agreement with `colorOf`/`orbit` on integer points and with
  `ratColorOf`/`ratColorCode` on rational points with odd denominators, and
  the branch equations `two_mul_padicStep` (`2F(z) = m_u z + u`).
* Part 2: conjugacy with the shift (`padicCode_padicStep`,
  `padicCode_semiconj`).
* Part 3: the cylinder lemma `padicCode_prefix_eq_iff` (the first `k` symbols
  of two codes agree iff the two coordinate differences are divisible by
  `2^k`) and its norm form.
* Part 4: the inverse branches `padicBranch u`: image in the class of `u`,
  right inverse of `F`, left inverse on the class of `u`, similarity of ratio
  `1/2` for `e2Dist`.
* Part 5: `padicCode` is injective and surjective onto all sequences;
  `padicCodeEquiv`.
* Part 6: the common-prefix metric `prefixDist` and the isometry
  `e2Dist_eq_prefixDist`.

## Conventions and limits

* The metric of the manuscript is `e2Dist z z' = max ‖z.1 - z'.1‖ ‖z.2 - z'.2‖`
  (2-adic norms); for `z ≠ z'` this is `2^{-min(v₂(a-a'), v₂(b-b'))}`
  (`e2Dist_eq_zpow_neg_min_valuation`, `e2Dist_of_fst_eq`, `e2Dist_of_snd_eq`)
  and it is `0` for `z = z'`.  It coincides with Mathlib's product (sup)
  distance on `ℤ_[2] × ℤ_[2]` (`e2Dist_eq_dist`).
* The common-prefix metric is normalised as
  `prefixDist c c' = 2^{-n}`, `n` the least index with `c n ≠ c' n` (the length
  of the longest common prefix), and `0` if `c = c'`.  With this normalisation
  the coding is an isometry on the nose.
* "`g_u` maps `E₂` bijectively onto the residue class `u`" is stated as the
  three facts `padicColor_padicBranch`, `padicStep_padicBranch`,
  `padicBranch_padicStep`, bundled in `padicBranch_bijOn`; the set
  `{z | padicColor z = u}` is the residue class of `colorCorrection u` modulo
  `2E₂` by `padicColor_eq_iff_sub_colorCorrection`.
* Surjectivity of the coding is proved with compositions of inverse branches
  and completeness of `ℤ_[2] × ℤ_[2]`; the integer-point lifting lemmas of
  `Lifts.lean` are not used.
-/

namespace ColoredCarry

/-! ## Part 1 (T1): colour, code, integer and rational points, branch equations -/

/-- The colour of a point of `E₂ = ℤ₂ × ℤ₂` (coordinates in the basis `1, ω`):
its residue class modulo `2E₂`, read from the two residues modulo two, with
the convention of `colorOf`. -/
noncomputable def padicColor (z : ℤ_[2] × ℤ_[2]) : CarryColor :=
  if PadicInt.toZMod z.1 = 0 then
    if PadicInt.toZMod z.2 = 0 then .zero else .omega
  else
    if PadicInt.toZMod z.2 = 0 then .one else .omegaSq

/-- The four-symbol itinerary map `Q` of the manuscript (line 194):
`padicCode z n` is the colour of the `n`-th iterate of `z` under the lattice
map `padicStep` on `E₂`. -/
noncomputable def padicCode (z : ℤ_[2] × ℤ_[2]) (n : ℕ) : CarryColor :=
  padicColor (padicStep^[n] z)

/-- The embedding of the Eisenstein integers `ℤ[ω]` (integer coordinate pairs)
into `E₂`. -/
noncomputable def intToE2 (P : Point) : ℤ_[2] × ℤ_[2] := ((P.1 : ℤ_[2]), (P.2 : ℤ_[2]))

private theorem padicInt_coe_two : (((2 : ℤ_[2]) : ℤ_[2]) : ℚ_[2]) = 2 := by
  rw [← Nat.cast_ofNat (R := ℤ_[2]), PadicInt.coe_natCast, Nat.cast_ofNat]

private theorem padicInt_coe_three : (((3 : ℤ_[2]) : ℤ_[2]) : ℚ_[2]) = 3 := by
  rw [← Nat.cast_ofNat (R := ℤ_[2]), PadicInt.coe_natCast, Nat.cast_ofNat]

/-- Branch equations of the lattice map on `E₂` (manuscript `eq:pair`, cleared
of the denominator): on the residue class of colour `u`,
`2 F(z) = m_u z + u`, with `m_u = colorMul u` and `u = colorCorrection u`. -/
theorem two_mul_padicStep (z : ℤ_[2] × ℤ_[2]) :
    2 * (padicStep z).1 = ((colorMul (padicColor z) : ℤ) : ℤ_[2]) * z.1 +
        (((colorCorrection (padicColor z)).1 : ℤ) : ℤ_[2]) ∧
    2 * (padicStep z).2 = ((colorMul (padicColor z) : ℤ) : ℤ_[2]) * z.2 +
        (((colorCorrection (padicColor z)).2 : ℤ) : ℤ_[2]) := by
  have e1 : (((padicStep z).1 : ℤ_[2]) : ℚ_[2]) = (padicStepVal z).1 := rfl
  have e2 : (((padicStep z).2 : ℤ_[2]) : ℚ_[2]) = (padicStepVal z).2 := rfl
  constructor <;> apply PadicInt.ext
  · rw [PadicInt.coe_mul, e1, padicInt_coe_two]
    by_cases h1 : PadicInt.toZMod z.1 = 0 <;> by_cases h2 : PadicInt.toZMod z.2 = 0 <;>
      simp [padicStepVal, padicColor, h1, h2, colorMul, colorCorrection, padicInt_coe_three] <;>
      field_simp
    ring
  · rw [PadicInt.coe_mul, e2, padicInt_coe_two]
    by_cases h1 : PadicInt.toZMod z.1 = 0 <;> by_cases h2 : PadicInt.toZMod z.2 = 0 <;>
      simp [padicStepVal, padicColor, h1, h2, colorMul, colorCorrection, padicInt_coe_three] <;>
      field_simp
    ring

private theorem two_mul_cancel {a b : ℤ_[2]} (h : 2 * a = 2 * b) : a = b :=
  mul_left_cancel₀ two_ne_zero h

/-- On integer points the colour on `E₂` is `colorOf`. -/
theorem padicColor_intToE2 (P : Point) : padicColor (intToE2 P) = colorOf P := by
  have h : ∀ a : ℤ, PadicInt.toZMod (a : ℤ_[2]) = 0 ↔ a % 2 = 0 := by
    intro a
    rw [map_intCast, ZMod.intCast_zmod_eq_zero_iff_dvd]
    simp only [Nat.cast_ofNat]
    omega
  simp only [padicColor, intToE2, colorOf, h]

/-- The lattice map on `E₂` restricts to `step` on integer points. -/
theorem padicStep_intToE2 (P : Point) : padicStep (intToE2 P) = intToE2 (step P) := by
  obtain ⟨h1, h2⟩ := two_mul_padicStep (intToE2 P)
  obtain ⟨g1, g2⟩ := (colored_branch_iff (colorOf P) P (step P)).mpr ⟨rfl, rfl⟩
  rw [padicColor_intToE2] at h1 h2
  refine Prod.ext (two_mul_cancel ?_) (two_mul_cancel ?_)
  · rw [h1]
    change ((colorMul (colorOf P) : ℤ) : ℤ_[2]) * ((P.1 : ℤ) : ℤ_[2]) +
      (((colorCorrection (colorOf P)).1 : ℤ) : ℤ_[2]) = 2 * (((step P).1 : ℤ) : ℤ_[2])
    exact_mod_cast g1
  · rw [h2]
    change ((colorMul (colorOf P) : ℤ) : ℤ_[2]) * ((P.2 : ℤ) : ℤ_[2]) +
      (((colorCorrection (colorOf P)).2 : ℤ) : ℤ_[2]) = 2 * (((step P).2 : ℤ) : ℤ_[2])
    exact_mod_cast g2

/-- Iterated form of `padicStep_intToE2`. -/
theorem padicStep_iterate_intToE2 (P : Point) (n : ℕ) :
    padicStep^[n] (intToE2 P) = intToE2 (orbit P n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, padicStep_intToE2, orbit]

/-- On integer points the four-symbol code on `E₂` is the colour sequence of
the integer orbit. -/
theorem padicCode_intToE2 (P : Point) (n : ℕ) :
    padicCode (intToE2 P) n = colorOf (orbit P n) := by
  rw [padicCode, padicStep_iterate_intToE2, padicColor_intToE2]

/-- The embedding of integer points is injective. -/
theorem intToE2_injective : Function.Injective intToE2 := by
  intro P P' h
  have h1 : ((P.1 : ℤ) : ℤ_[2]) = ((P'.1 : ℤ) : ℤ_[2]) := congrArg Prod.fst h
  have h2 : ((P.2 : ℤ) : ℤ_[2]) = ((P'.2 : ℤ) : ℤ_[2]) := congrArg Prod.snd h
  exact Prod.ext (Int.cast_injective h1) (Int.cast_injective h2)

/-- An integer point of `E₂` is the rational point with the same coordinates. -/
theorem intToE2_eq_ratToPadicInt (P : Point) :
    intToE2 P = (ratToPadicInt (P.1 : ℚ) (oddDen_intCast P.1),
      ratToPadicInt (P.2 : ℚ) (oddDen_intCast P.2)) := by
  refine Prod.ext (PadicInt.ext ?_) (PadicInt.ext ?_)
  · change (((P.1 : ℤ) : ℤ_[2]) : ℚ_[2]) = _
    rw [PadicInt.coe_intCast, coe_ratToPadicInt, Rat.cast_intCast]
  · change (((P.2 : ℤ) : ℤ_[2]) : ℚ_[2]) = _
    rw [PadicInt.coe_intCast, coe_ratToPadicInt, Rat.cast_intCast]

/-- On rational points with odd denominators the colour on `E₂` is
`ratColorOf`. -/
theorem padicColor_ratToPadicInt (z : ℚ × ℚ) (hz : OddDen₂ z) :
    padicColor (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd) = ratColorOf z := by
  simp only [padicColor, ratColorOf, toZMod_ratToPadicInt_eq_zero_iff]

/-- The `padicStep` orbit of a rational point with odd denominators is its
`ratStep` orbit (equality in `E₂`; the `ℚ₂`-valued form is
`coe_padicStep_iterate_ratToPadicInt`). -/
theorem padicStep_iterate_ratToPadicInt (z : ℚ × ℚ) (hz : OddDen₂ z) (n : ℕ) :
    padicStep^[n] (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd) =
      (ratToPadicInt (ratStep^[n] z).1 (oddDen₂_ratStep_iterate hz n).fst,
       ratToPadicInt (ratStep^[n] z).2 (oddDen₂_ratStep_iterate hz n).snd) :=
  Prod.ext (PadicInt.ext (congrArg Prod.fst (coe_padicStep_iterate_ratToPadicInt z hz n)))
    (PadicInt.ext (congrArg Prod.snd (coe_padicStep_iterate_ratToPadicInt z hz n)))

/-- On rational points with odd denominators the four-symbol code on `E₂` is
`ratColorCode`. -/
theorem padicCode_ratToPadicInt (z : ℚ × ℚ) (hz : OddDen₂ z) (n : ℕ) :
    padicCode (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd) n = ratColorCode z n := by
  rw [padicCode, padicStep_iterate_ratToPadicInt z hz n,
    padicColor_ratToPadicInt _ (oddDen₂_ratStep_iterate hz n), ratColorCode]

/-! ## Part 2 (T4): conjugacy with the shift -/

/-- The one-sided shift on colour sequences. -/
def codeShift (c : ℕ → CarryColor) : ℕ → CarryColor := fun n => c (n + 1)

/-- The first symbol of the code `Q(z)` is the colour of `z`. -/
theorem padicCode_zero (z : ℤ_[2] × ℤ_[2]) : padicCode z 0 = padicColor z := rfl

/-- Manuscript line 194, "`Q` conjugates `F` to the shift", pointwise form:
`Q(F z)_n = Q(z)_{n+1}`. -/
theorem padicCode_padicStep (z : ℤ_[2] × ℤ_[2]) (n : ℕ) :
    padicCode (padicStep z) n = padicCode z (n + 1) := by
  rw [padicCode, padicCode, Function.iterate_succ_apply]

/-- Manuscript line 194, "`Q` conjugates `F` to the shift":
`Q ∘ F = shift ∘ Q`.  (Together with the bijectivity of `Q`,
`padicCodeEquiv`, this is a conjugacy.) -/
theorem padicCode_semiconj : Function.Semiconj padicCode padicStep codeShift :=
  fun z => funext fun n => padicCode_padicStep z n

/-- Iterated form of `padicCode_padicStep`. -/
theorem padicCode_padicStep_iterate (z : ℤ_[2] × ℤ_[2]) (m n : ℕ) :
    padicCode (padicStep^[m] z) n = padicCode z (n + m) := by
  rw [padicCode, padicCode, ← Function.iterate_add_apply]

/-! ## Part 3 (T2): the cylinder lemma -/

private theorem two_dvd_iff_toZMod (x : ℤ_[2]) : (2 : ℤ_[2]) ∣ x ↔ PadicInt.toZMod x = 0 := by
  rw [← RingHom.mem_ker, PadicInt.ker_toZMod, PadicInt.maximalIdeal_eq_span_p,
    Ideal.mem_span_singleton, Nat.cast_ofNat]

private theorem zmod_color_aux : ∀ a b a' b' : ZMod 2,
    ((if a = 0 then (if b = 0 then CarryColor.zero else CarryColor.omega)
        else (if b = 0 then CarryColor.one else CarryColor.omegaSq)) =
      (if a' = 0 then (if b' = 0 then CarryColor.zero else CarryColor.omega)
        else (if b' = 0 then CarryColor.one else CarryColor.omegaSq))) ↔
      (a - a' = 0 ∧ b - b' = 0) := by decide

/-- Two points of `E₂` have the same colour exactly when they are congruent
modulo `2E₂` (the colours are the four residue classes modulo `2E₂`). -/
theorem padicColor_eq_iff (z z' : ℤ_[2] × ℤ_[2]) :
    padicColor z = padicColor z' ↔ ((2 : ℤ_[2]) ∣ z.1 - z'.1 ∧ (2 : ℤ_[2]) ∣ z.2 - z'.2) := by
  rw [two_dvd_iff_toZMod, two_dvd_iff_toZMod, map_sub, map_sub]
  exact zmod_color_aux _ _ _ _

/-- The set of points of colour `u` is the residue class of `u` modulo `2E₂`
(`u` identified with the point `colorCorrection u`), as in manuscript
line 193. -/
theorem padicColor_eq_iff_sub_colorCorrection (u : CarryColor) (z : ℤ_[2] × ℤ_[2]) :
    padicColor z = u ↔
      ((2 : ℤ_[2]) ∣ z.1 - (((colorCorrection u).1 : ℤ) : ℤ_[2]) ∧
       (2 : ℤ_[2]) ∣ z.2 - (((colorCorrection u).2 : ℤ) : ℤ_[2])) := by
  have h := padicColor_eq_iff z (intToE2 (colorCorrection u))
  rw [padicColor_intToE2, colorOf_colorCorrection] at h
  exact h

private theorem norm_colorMul (u : CarryColor) : ‖((colorMul u : ℤ) : ℤ_[2])‖ = 1 := by
  rw [PadicInt.norm_intCast_eq_one_iff]
  cases u
  · exact isCoprime_one_left
  all_goals exact ⟨1, -1, by simp [colorMul]⟩

private theorem isUnit_colorMul (u : CarryColor) : IsUnit ((colorMul u : ℤ) : ℤ_[2]) :=
  PadicInt.isUnit_iff.mpr (norm_colorMul u)

/-- On a common residue class the lattice map multiplies differences by
`m_u / 2`. -/
theorem two_mul_padicStep_sub (z z' : ℤ_[2] × ℤ_[2]) (h : padicColor z = padicColor z') :
    2 * ((padicStep z).1 - (padicStep z').1) =
        ((colorMul (padicColor z) : ℤ) : ℤ_[2]) * (z.1 - z'.1) ∧
    2 * ((padicStep z).2 - (padicStep z').2) =
        ((colorMul (padicColor z) : ℤ) : ℤ_[2]) * (z.2 - z'.2) := by
  obtain ⟨a1, a2⟩ := two_mul_padicStep z
  obtain ⟨b1, b2⟩ := two_mul_padicStep z'
  rw [← h] at b1 b2
  constructor
  · rw [mul_sub, a1, b1]
    ring
  · rw [mul_sub, a2, b2]
    ring

private theorem pow_succ_dvd_iff (k : ℕ) {d e u : ℤ_[2]} (hu : IsUnit u) (h : 2 * e = u * d) :
    (2 : ℤ_[2]) ^ (k + 1) ∣ d ↔ (2 : ℤ_[2]) ^ k ∣ e := by
  rw [← hu.dvd_mul_left, ← h, pow_succ', mul_dvd_mul_iff_left two_ne_zero]

/-- Cylinder lemma on `E₂` (the content of manuscript lines 193–194): the
first `k` symbols of the four-symbol codes of `z` and `z'` agree if and only if
`z ≡ z'` modulo `2^k E₂`, i.e. both coordinate differences are divisible by
`2^k` in `ℤ₂`. -/
theorem padicCode_prefix_eq_iff (k : ℕ) (z z' : ℤ_[2] × ℤ_[2]) :
    (∀ i < k, padicCode z i = padicCode z' i) ↔
      ((2 : ℤ_[2]) ^ k ∣ z.1 - z'.1 ∧ (2 : ℤ_[2]) ^ k ∣ z.2 - z'.2) := by
  induction k generalizing z z' with
  | zero => simp
  | succ k ih =>
    constructor
    · intro h
      have h0 : padicColor z = padicColor z' := h 0 (Nat.succ_pos k)
      have hs : ∀ i < k, padicCode (padicStep z) i = padicCode (padicStep z') i := by
        intro i hi
        rw [padicCode_padicStep, padicCode_padicStep]
        exact h (i + 1) (by omega)
      obtain ⟨d1, d2⟩ := (ih _ _).mp hs
      obtain ⟨s1, s2⟩ := two_mul_padicStep_sub z z' h0
      exact ⟨(pow_succ_dvd_iff k (isUnit_colorMul _) s1).mpr d1,
        (pow_succ_dvd_iff k (isUnit_colorMul _) s2).mpr d2⟩
    · rintro ⟨d1, d2⟩
      have h2 : (2 : ℤ_[2]) ∣ 2 ^ (k + 1) := dvd_pow_self 2 (Nat.succ_ne_zero k)
      have h0 : padicColor z = padicColor z' :=
        (padicColor_eq_iff z z').mpr ⟨dvd_trans h2 d1, dvd_trans h2 d2⟩
      obtain ⟨s1, s2⟩ := two_mul_padicStep_sub z z' h0
      have hs := (ih (padicStep z) (padicStep z')).mpr
        ⟨(pow_succ_dvd_iff k (isUnit_colorMul _) s1).mp d1,
          (pow_succ_dvd_iff k (isUnit_colorMul _) s2).mp d2⟩
      intro i hi
      cases i with
      | zero => exact h0
      | succ i =>
        rw [← padicCode_padicStep, ← padicCode_padicStep]
        exact hs i (by omega)

private theorem pow_dvd_iff_norm_le (k : ℕ) (x : ℤ_[2]) :
    (2 : ℤ_[2]) ^ k ∣ x ↔ ‖x‖ ≤ (2 : ℝ) ^ (-(k : ℤ)) := by
  have h := PadicInt.norm_le_pow_iff_mem_span_pow x k
  rw [Ideal.mem_span_singleton] at h
  simp only [Nat.cast_ofNat] at h
  exact h.symm

/-- The metric of the manuscript on `E₂` (line 192):
`d(z,z') = 2^{-min(v₂(a-a'), v₂(b-b'))}`, written with the 2-adic norms of the
coordinate differences (`0` when `z = z'`). -/
noncomputable def e2Dist (z z' : ℤ_[2] × ℤ_[2]) : ℝ := max ‖z.1 - z'.1‖ ‖z.2 - z'.2‖

/-- `e2Dist` is Mathlib's product distance on `ℤ_[2] × ℤ_[2]`. -/
theorem e2Dist_eq_dist (z z' : ℤ_[2] × ℤ_[2]) : e2Dist z z' = dist z z' := by
  rw [Prod.dist_eq, dist_eq_norm, dist_eq_norm, e2Dist]

/-- The manuscript metric vanishes on the diagonal ("the usual convention for
zero differences", line 192). -/
theorem e2Dist_self (z : ℤ_[2] × ℤ_[2]) : e2Dist z z = 0 := by
  rw [e2Dist_eq_dist, dist_self]

/-- The manuscript metric separates points. -/
theorem e2Dist_eq_zero_iff (z z' : ℤ_[2] × ℤ_[2]) : e2Dist z z' = 0 ↔ z = z' := by
  rw [e2Dist_eq_dist, dist_eq_zero]

/-- `e2Dist` is literally the manuscript formula (line 192)
`d(z,z') = 2^{-min(v₂(a-a'), v₂(b-b'))}` when both coordinate differences are
nonzero (`PadicInt.valuation` is the 2-adic valuation `v₂`). -/
theorem e2Dist_eq_zpow_neg_min_valuation (z z' : ℤ_[2] × ℤ_[2]) (h1 : z.1 ≠ z'.1)
    (h2 : z.2 ≠ z'.2) :
    e2Dist z z' =
      (2 : ℝ) ^ (-((min (z.1 - z'.1).valuation (z.2 - z'.2).valuation : ℕ) : ℤ)) := by
  rw [e2Dist, PadicInt.norm_eq_zpow_neg_valuation (sub_ne_zero.mpr h1),
    PadicInt.norm_eq_zpow_neg_valuation (sub_ne_zero.mpr h2)]
  simp only [Nat.cast_ofNat]
  rcases le_total (z.1 - z'.1).valuation (z.2 - z'.2).valuation with hvw | hvw
  · rw [min_eq_left hvw]
    exact max_eq_left (zpow_le_zpow_right₀ (by norm_num) (by omega))
  · rw [min_eq_right hvw]
    exact max_eq_right (zpow_le_zpow_right₀ (by norm_num) (by omega))

/-- The manuscript formula with the convention `v₂(0) = ∞`: if the first
coordinates agree and the second differ, `d(z,z') = 2^{-v₂(b-b')}`. -/
theorem e2Dist_of_fst_eq (z z' : ℤ_[2] × ℤ_[2]) (h1 : z.1 = z'.1) (h2 : z.2 ≠ z'.2) :
    e2Dist z z' = (2 : ℝ) ^ (-((z.2 - z'.2).valuation : ℤ)) := by
  rw [e2Dist, h1, sub_self, norm_zero, max_eq_right (norm_nonneg _),
    PadicInt.norm_eq_zpow_neg_valuation (sub_ne_zero.mpr h2)]
  simp only [Nat.cast_ofNat]

/-- The manuscript formula with the convention `v₂(0) = ∞`: if the second
coordinates agree and the first differ, `d(z,z') = 2^{-v₂(a-a')}`. -/
theorem e2Dist_of_snd_eq (z z' : ℤ_[2] × ℤ_[2]) (h1 : z.1 ≠ z'.1) (h2 : z.2 = z'.2) :
    e2Dist z z' = (2 : ℝ) ^ (-((z.1 - z'.1).valuation : ℤ)) := by
  rw [e2Dist, h2, sub_self, norm_zero, max_eq_left (norm_nonneg _),
    PadicInt.norm_eq_zpow_neg_valuation (sub_ne_zero.mpr h1)]
  simp only [Nat.cast_ofNat]

/-- Cylinder lemma, norm form: the first `k` symbols of the codes agree if and
only if `max ‖a - a'‖ ‖b - b'‖ ≤ 2^{-k}`. -/
theorem padicCode_prefix_eq_iff_norm_le (k : ℕ) (z z' : ℤ_[2] × ℤ_[2]) :
    (∀ i < k, padicCode z i = padicCode z' i) ↔
      max ‖z.1 - z'.1‖ ‖z.2 - z'.2‖ ≤ (2 : ℝ) ^ (-(k : ℤ)) := by
  rw [padicCode_prefix_eq_iff, pow_dvd_iff_norm_le, pow_dvd_iff_norm_le, max_le_iff]

/-- Cylinder lemma in terms of `e2Dist`: cylinders of length `k` are the
closed balls of radius `2^{-k}`. -/
theorem padicCode_prefix_eq_iff_e2Dist_le (k : ℕ) (z z' : ℤ_[2] × ℤ_[2]) :
    (∀ i < k, padicCode z i = padicCode z' i) ↔ e2Dist z z' ≤ (2 : ℝ) ^ (-(k : ℤ)) :=
  padicCode_prefix_eq_iff_norm_le k z z'

/-! ## Part 4 (T6): the inverse branches -/

/-- The inverse branch `g_u(y) = (2y - u)/m_u` of the manuscript (line 193) on
`E₂`; division by `m_u ∈ {1, 3}` is multiplication by the inverse of the
2-adic unit `m_u` (`PadicInt.inv`).  The defining equation
`m_u g_u(y) = 2y - u` is `colorMul_mul_padicBranch`. -/
noncomputable def padicBranch (u : CarryColor) (y : ℤ_[2] × ℤ_[2]) : ℤ_[2] × ℤ_[2] :=
  (PadicInt.inv ((colorMul u : ℤ) : ℤ_[2]) *
      (2 * y.1 - (((colorCorrection u).1 : ℤ) : ℤ_[2])),
   PadicInt.inv ((colorMul u : ℤ) : ℤ_[2]) *
      (2 * y.2 - (((colorCorrection u).2 : ℤ) : ℤ_[2])))

/-- Defining equation of the inverse branch: `m_u g_u(y) = 2y - u`.  Since
`m_u` is not a zero divisor this determines `padicBranch u y`. -/
theorem colorMul_mul_padicBranch (u : CarryColor) (y : ℤ_[2] × ℤ_[2]) :
    ((colorMul u : ℤ) : ℤ_[2]) * (padicBranch u y).1 =
        2 * y.1 - (((colorCorrection u).1 : ℤ) : ℤ_[2]) ∧
    ((colorMul u : ℤ) : ℤ_[2]) * (padicBranch u y).2 =
        2 * y.2 - (((colorCorrection u).2 : ℤ) : ℤ_[2]) := by
  constructor
  · change ((colorMul u : ℤ) : ℤ_[2]) * (PadicInt.inv ((colorMul u : ℤ) : ℤ_[2]) * _) = _
    rw [← mul_assoc, PadicInt.mul_inv (norm_colorMul u), one_mul]
  · change ((colorMul u : ℤ) : ℤ_[2]) * (PadicInt.inv ((colorMul u : ℤ) : ℤ_[2]) * _) = _
    rw [← mul_assoc, PadicInt.mul_inv (norm_colorMul u), one_mul]

/-- The inverse branch in `ℚ₂`-coordinates is literally the manuscript formula
`g_u(y) = (2y - u)/m_u`. -/
theorem coe_padicBranch (u : CarryColor) (y : ℤ_[2] × ℤ_[2]) :
    (((padicBranch u y).1 : ℤ_[2]) : ℚ_[2]) =
        (2 * (y.1 : ℚ_[2]) - (((colorCorrection u).1 : ℤ) : ℚ_[2])) /
          ((colorMul u : ℤ) : ℚ_[2]) ∧
    (((padicBranch u y).2 : ℤ_[2]) : ℚ_[2]) =
        (2 * (y.2 : ℚ_[2]) - (((colorCorrection u).2 : ℤ) : ℚ_[2])) /
          ((colorMul u : ℤ) : ℚ_[2]) := by
  obtain ⟨h1, h2⟩ := colorMul_mul_padicBranch u y
  have hm : ((colorMul u : ℤ) : ℚ_[2]) ≠ 0 := by
    cases u <;> simp [colorMul]
  have c1 := congrArg (fun x : ℤ_[2] => (x : ℚ_[2])) h1
  have c2 := congrArg (fun x : ℤ_[2] => (x : ℚ_[2])) h2
  simp only [PadicInt.coe_mul, PadicInt.coe_sub, PadicInt.coe_intCast, padicInt_coe_two]
    at c1 c2
  constructor
  · rw [eq_div_iff hm, mul_comm]
    exact c1
  · rw [eq_div_iff hm, mul_comm]
    exact c2

private theorem zmod_branch_aux : ∀ a : ZMod 2,
    (1 * a = 2 * 0 - 0 → a = 0) ∧ (3 * a = 2 * 0 - 0 → a = 0) ∧
    (3 * a = 2 * 0 - 1 → a ≠ 0) ∧ (3 * a = 2 * 0 - (-1) → a ≠ 0) := by decide

/-- Manuscript line 193: the inverse branch `g_u` takes its values in the
residue class of `u` modulo `2E₂`. -/
theorem padicColor_padicBranch (u : CarryColor) (y : ℤ_[2] × ℤ_[2]) :
    padicColor (padicBranch u y) = u := by
  obtain ⟨h1, h2⟩ := colorMul_mul_padicBranch u y
  have t1 := congrArg (PadicInt.toZMod (p := 2)) h1
  have t2 := congrArg (PadicInt.toZMod (p := 2)) h2
  simp only [map_mul, map_sub, map_intCast, map_ofNat] at t1 t2
  have two0 : (2 : ZMod 2) = 0 := by decide
  rw [two0, zero_mul] at t1 t2
  cases u
  · have a1 : PadicInt.toZMod (padicBranch .zero y).1 = 0 := by
      apply (zmod_branch_aux _).1
      simpa [colorMul, colorCorrection] using t1
    have a2 : PadicInt.toZMod (padicBranch .zero y).2 = 0 := by
      apply (zmod_branch_aux _).1
      simpa [colorMul, colorCorrection] using t2
    simp [padicColor, a1, a2]
  · have a1 : PadicInt.toZMod (padicBranch .one y).1 ≠ 0 := by
      apply (zmod_branch_aux _).2.2.1
      simpa [colorMul, colorCorrection] using t1
    have a2 : PadicInt.toZMod (padicBranch .one y).2 = 0 := by
      apply (zmod_branch_aux _).2.1
      simpa [colorMul, colorCorrection] using t2
    simp [padicColor, a1, a2]
  · have a1 : PadicInt.toZMod (padicBranch .omega y).1 = 0 := by
      apply (zmod_branch_aux _).2.1
      simpa [colorMul, colorCorrection] using t1
    have a2 : PadicInt.toZMod (padicBranch .omega y).2 ≠ 0 := by
      apply (zmod_branch_aux _).2.2.1
      simpa [colorMul, colorCorrection] using t2
    simp [padicColor, a1, a2]
  · have a1 : PadicInt.toZMod (padicBranch .omegaSq y).1 ≠ 0 := by
      apply (zmod_branch_aux _).2.2.2
      simpa [colorMul, colorCorrection] using t1
    have a2 : PadicInt.toZMod (padicBranch .omegaSq y).2 ≠ 0 := by
      apply (zmod_branch_aux _).2.2.2
      simpa [colorMul, colorCorrection] using t2
    simp [padicColor, a1, a2]

/-- Manuscript line 193: `g_u` is an inverse branch of `F`, i.e.
`F(g_u(y)) = y` for every `y ∈ E₂`. -/
theorem padicStep_padicBranch (u : CarryColor) (y : ℤ_[2] × ℤ_[2]) :
    padicStep (padicBranch u y) = y := by
  obtain ⟨h1, h2⟩ := two_mul_padicStep (padicBranch u y)
  obtain ⟨g1, g2⟩ := colorMul_mul_padicBranch u y
  rw [padicColor_padicBranch] at h1 h2
  refine Prod.ext (two_mul_cancel ?_) (two_mul_cancel ?_)
  · rw [h1, g1]
    ring
  · rw [h2, g2]
    ring

/-- Manuscript line 193: on the residue class of `u` the branch `g_u` inverts
`F`, i.e. `g_u(F(z)) = z` whenever `z` has colour `u`.  With
`padicColor_padicBranch` and `padicStep_padicBranch` this says that `g_u` maps
`E₂` bijectively onto the residue class of `u`. -/
theorem padicBranch_padicStep (u : CarryColor) (z : ℤ_[2] × ℤ_[2]) (h : padicColor z = u) :
    padicBranch u (padicStep z) = z := by
  obtain ⟨h1, h2⟩ := two_mul_padicStep z
  obtain ⟨g1, g2⟩ := colorMul_mul_padicBranch u (padicStep z)
  rw [h] at h1 h2
  refine Prod.ext ((isUnit_colorMul u).mul_left_cancel ?_)
    ((isUnit_colorMul u).mul_left_cancel ?_)
  · rw [g1, h1]
    ring
  · rw [g2, h2]
    ring

/-- Manuscript line 193, bundled: the inverse branch `g_u` maps `E₂`
bijectively onto the residue class `u` modulo `2E₂`. -/
theorem padicBranch_bijOn (u : CarryColor) :
    Set.BijOn (padicBranch u) Set.univ {z | padicColor z = u} := by
  refine ⟨fun y _ => padicColor_padicBranch u y, ?_, ?_⟩
  · intro y _ y' _ h
    rw [← padicStep_padicBranch u y, ← padicStep_padicBranch u y', h]
  · intro z hz
    exact ⟨padicStep z, Set.mem_univ _, padicBranch_padicStep u z hz⟩

private theorem norm_two : ‖(2 : ℤ_[2])‖ = 2⁻¹ := by
  have h := PadicInt.norm_p (p := 2)
  simp only [Nat.cast_ofNat] at h
  exact h

private theorem norm_branch_sub {m g g' d : ℤ_[2]} (hm : ‖m‖ = 1) (h : m * (g - g') = 2 * d) :
    ‖g - g'‖ = ‖d‖ / 2 := by
  have h' := congrArg (fun x : ℤ_[2] => ‖x‖) h
  simp only [norm_mul, hm, one_mul, norm_two] at h'
  rw [h']
  ring

/-- Manuscript line 193: every inverse branch `g_u` is a similarity of ratio
`1/2` for the metric of `E₂`. -/
theorem e2Dist_padicBranch (u : CarryColor) (y y' : ℤ_[2] × ℤ_[2]) :
    e2Dist (padicBranch u y) (padicBranch u y') = e2Dist y y' / 2 := by
  obtain ⟨a1, a2⟩ := colorMul_mul_padicBranch u y
  obtain ⟨b1, b2⟩ := colorMul_mul_padicBranch u y'
  have e1 : ‖(padicBranch u y).1 - (padicBranch u y').1‖ = ‖y.1 - y'.1‖ / 2 := by
    apply norm_branch_sub (norm_colorMul u)
    rw [mul_sub, a1, b1]
    ring
  have e2 : ‖(padicBranch u y).2 - (padicBranch u y').2‖ = ‖y.2 - y'.2‖ / 2 := by
    apply norm_branch_sub (norm_colorMul u)
    rw [mul_sub, a2, b2]
    ring
  rw [e2Dist, e2Dist, e1, e2, max_div_div_right (by norm_num)]

/-- Companion of `e2Dist_padicBranch`: on a common residue class the lattice
map `F` doubles distances. -/
theorem e2Dist_padicStep (z z' : ℤ_[2] × ℤ_[2]) (h : padicColor z = padicColor z') :
    e2Dist (padicStep z) (padicStep z') = 2 * e2Dist z z' := by
  have hz := padicBranch_padicStep (padicColor z) z rfl
  have hz' := padicBranch_padicStep (padicColor z) z' h.symm
  have key := e2Dist_padicBranch (padicColor z) (padicStep z) (padicStep z')
  rw [hz, hz'] at key
  rw [key]
  ring

/-! ## Part 5 (T3): the coding is a bijection onto the full shift -/

/-- Manuscript line 194: the four-symbol itinerary map `Q` is injective. -/
theorem padicCode_injective : Function.Injective padicCode := by
  intro z z' h
  have hd : e2Dist z z' ≤ 0 := by
    by_contra hpos
    obtain ⟨k, hk⟩ := PadicInt.exists_pow_neg_lt 2 (not_le.mp hpos)
    have hle := (padicCode_prefix_eq_iff_e2Dist_le k z z').mp (fun i _ => congrFun h i)
    simp only [Nat.cast_ofNat] at hk
    exact absurd hle (not_le.mpr hk)
  rw [e2Dist_eq_dist] at hd
  exact dist_le_zero.mp hd

/-- Finite approximations: `codeApprox k c = g_{c 0}(g_{c 1}(⋯ g_{c (k-1)}(0)))`. -/
private noncomputable def codeApprox : ℕ → (ℕ → CarryColor) → ℤ_[2] × ℤ_[2]
  | 0, _ => (0, 0)
  | k + 1, c => padicBranch (c 0) (codeApprox k (fun n => c (n + 1)))

private theorem padicCode_codeApprox (k : ℕ) (c : ℕ → CarryColor) :
    ∀ i < k, padicCode (codeApprox k c) i = c i := by
  induction k generalizing c with
  | zero =>
    intro i hi
    omega
  | succ k ih =>
    intro i hi
    cases i with
    | zero => exact padicColor_padicBranch _ _
    | succ i =>
      rw [← padicCode_padicStep]
      change padicCode (padicStep (padicBranch (c 0) (codeApprox k fun n => c (n + 1)))) i =
        c (i + 1)
      rw [padicStep_padicBranch]
      exact ih (fun n => c (n + 1)) i (by omega)

/-- Every finite word is the code prefix of some point of `E₂` (a composition
of inverse branches applied to `0`). -/
theorem exists_padicCode_prefix (k : ℕ) (c : ℕ → CarryColor) :
    ∃ z : ℤ_[2] × ℤ_[2], ∀ i < k, padicCode z i = c i :=
  ⟨codeApprox k c, padicCode_codeApprox k c⟩

/-- Manuscript line 194: the four-symbol itinerary map `Q` is onto the full
one-sided shift, i.e. every colour sequence is the code of a point of `E₂`.
(Compositions of inverse branches give a Cauchy sequence by the cylinder
lemma; its limit, which exists by completeness of `ℤ₂`, has the prescribed
code.) -/
theorem padicCode_surjective : Function.Surjective padicCode := by
  intro c
  have hcauchy : CauchySeq (fun k => codeApprox k c) := by
    apply cauchySeq_of_le_geometric (2⁻¹ : ℝ) 1 (by norm_num)
    intro k
    rw [← e2Dist_eq_dist, one_mul]
    have h := (padicCode_prefix_eq_iff_e2Dist_le k (codeApprox k c) (codeApprox (k + 1) c)).mp
      (fun i hi => by
        rw [padicCode_codeApprox k c i hi, padicCode_codeApprox (k + 1) c i (by omega)])
    rwa [zpow_neg, zpow_natCast, ← inv_pow] at h
  obtain ⟨L, hL⟩ := cauchySeq_tendsto_of_complete hcauchy
  refine ⟨L, funext fun n => ?_⟩
  have hle : dist L (codeApprox (n + 1) c) ≤ (2 : ℝ) ^ (-((n + 1 : ℕ) : ℤ)) := by
    refine le_of_tendsto (hL.dist tendsto_const_nhds) ?_
    filter_upwards [Filter.eventually_ge_atTop (n + 1)] with l hl
    rw [← e2Dist_eq_dist]
    exact (padicCode_prefix_eq_iff_e2Dist_le (n + 1) _ _).mp (fun i hi => by
      rw [padicCode_codeApprox l c i (by omega), padicCode_codeApprox (n + 1) c i hi])
  rw [← e2Dist_eq_dist] at hle
  rw [(padicCode_prefix_eq_iff_e2Dist_le (n + 1) _ _).mpr hle n (Nat.lt_succ_self n)]
  exact padicCode_codeApprox (n + 1) c n (Nat.lt_succ_self n)

/-- Manuscript line 194: `Q` is a bijection of `E₂` onto the one-sided full
shift on four symbols. -/
theorem padicCode_bijective : Function.Bijective padicCode :=
  ⟨padicCode_injective, padicCode_surjective⟩

/-- The four-symbol coding `Q` as an equivalence between `E₂` and the full
one-sided shift `ℕ → CarryColor`. -/
noncomputable def padicCodeEquiv : ℤ_[2] × ℤ_[2] ≃ (ℕ → CarryColor) :=
  Equiv.ofBijective padicCode padicCode_bijective

/-- `padicCodeEquiv` is the coding `Q = padicCode`. -/
theorem padicCodeEquiv_apply (z : ℤ_[2] × ℤ_[2]) : padicCodeEquiv z = padicCode z := rfl

/-- `Q(Q⁻¹(c)) = c`: every colour sequence is the code of its preimage. -/
theorem padicCode_padicCodeEquiv_symm (c : ℕ → CarryColor) :
    padicCode (padicCodeEquiv.symm c) = c :=
  padicCodeEquiv.apply_symm_apply c

/-- `Q⁻¹(Q(z)) = z`: a point of `E₂` is recovered from its code. -/
theorem padicCodeEquiv_symm_padicCode (z : ℤ_[2] × ℤ_[2]) :
    padicCodeEquiv.symm (padicCode z) = z :=
  padicCodeEquiv.symm_apply_apply z

/-- The conjugacy of manuscript line 194 in equivalence form:
`Q ∘ F ∘ Q⁻¹ = shift`. -/
theorem padicCodeEquiv_conj_padicStep (c : ℕ → CarryColor) :
    padicCodeEquiv (padicStep (padicCodeEquiv.symm c)) = codeShift c := by
  rw [padicCodeEquiv_apply, padicCode_semiconj (padicCodeEquiv.symm c),
    padicCode_padicCodeEquiv_symm]

/-! ## Part 6 (T5): the coding is an isometry -/

open Classical in
/-- The common-prefix metric on colour sequences, normalised as `2^{-n}` with
`n` the least index of disagreement (the length of the longest common prefix),
and `0` for equal sequences. -/
noncomputable def prefixDist (c c' : ℕ → CarryColor) : ℝ :=
  if h : ∃ n, c n ≠ c' n then (2 : ℝ) ^ (-(Nat.find h : ℤ)) else 0

/-- The common-prefix metric vanishes on the diagonal. -/
theorem prefixDist_self (c : ℕ → CarryColor) : prefixDist c c = 0 := by
  have h : ¬ ∃ n, c n ≠ c n := fun ⟨_, hn⟩ => hn rfl
  simp only [prefixDist, h, ↓reduceDIte]

/-- The defining property of `prefixDist`: if `n` is the first index at which
`c` and `c'` differ, then `prefixDist c c' = 2^{-n}`. -/
theorem prefixDist_of_first_ne {c c' : ℕ → CarryColor} {n : ℕ} (hn : c n ≠ c' n)
    (hlt : ∀ i < n, c i = c' i) : prefixDist c c' = (2 : ℝ) ^ (-(n : ℤ)) := by
  have h : ∃ n, c n ≠ c' n := ⟨n, hn⟩
  have hfind : Nat.find h = n :=
    (Nat.find_eq_iff h).mpr ⟨hn, fun i hi => not_not.mpr (hlt i hi)⟩
  simp only [prefixDist, h, ↓reduceDIte, hfind]

private theorem norm_ge_of_not_le (x : ℤ_[2]) (n : ℕ)
    (h : ¬ ‖x‖ ≤ (2 : ℝ) ^ (-((n + 1 : ℕ) : ℤ))) : (2 : ℝ) ^ (-(n : ℤ)) ≤ ‖x‖ := by
  have h1 := PadicInt.norm_le_pow_iff_norm_lt_pow_add_one x (-((n + 1 : ℕ) : ℤ))
  simp only [Nat.cast_ofNat] at h1
  rw [h1] at h
  have e : -((n + 1 : ℕ) : ℤ) + 1 = -(n : ℤ) := by
    push_cast
    ring
  rw [e] at h
  exact not_lt.mp h

/-- Manuscript line 194: the four-symbol itinerary map `Q` is an isometry from
`E₂` with the metric `d(z,z') = 2^{-min(v₂(a-a'), v₂(b-b'))}` to the full shift
with the common-prefix metric `prefixDist` (normalised as `2^{-n}`, `n` the
least index of disagreement). -/
theorem e2Dist_eq_prefixDist (z z' : ℤ_[2] × ℤ_[2]) :
    e2Dist z z' = prefixDist (padicCode z) (padicCode z') := by
  by_cases h : ∃ n, padicCode z n ≠ padicCode z' n
  · have hn := Nat.find_spec h
    have hmin : ∀ i < Nat.find h, padicCode z i = padicCode z' i :=
      fun i hi => not_not.mp (Nat.find_min h hi)
    rw [prefixDist_of_first_ne hn hmin]
    generalize Nat.find h = n at hn hmin
    have hle : e2Dist z z' ≤ (2 : ℝ) ^ (-(n : ℤ)) :=
      (padicCode_prefix_eq_iff_e2Dist_le n z z').mp hmin
    have hnot : ¬ e2Dist z z' ≤ (2 : ℝ) ^ (-((n + 1 : ℕ) : ℤ)) := fun hc =>
      hn ((padicCode_prefix_eq_iff_e2Dist_le (n + 1) z z').mpr hc n (Nat.lt_succ_self n))
    refine le_antisymm hle ?_
    rw [e2Dist, max_le_iff, not_and_or] at hnot
    rcases hnot with h1 | h2
    · exact le_trans (norm_ge_of_not_le _ n h1) (le_max_left _ _)
    · exact le_trans (norm_ge_of_not_le _ n h2) (le_max_right _ _)
  · have hc : padicCode z = padicCode z' :=
      funext fun n => by_contra fun hn => h ⟨n, hn⟩
    rw [hc, prefixDist_self, padicCode_injective hc, e2Dist_self]

/-- The isometry statement with Mathlib's product distance on `ℤ_[2] × ℤ_[2]`. -/
theorem dist_eq_prefixDist (z z' : ℤ_[2] × ℤ_[2]) :
    dist z z' = prefixDist (padicCode z) (padicCode z') := by
  rw [← e2Dist_eq_dist, e2Dist_eq_prefixDist]

/-- `prefixDist` is the distance of `E₂` transported by the coding; in
particular it is an (ultra)metric on the full shift. -/
theorem prefixDist_eq_dist (c c' : ℕ → CarryColor) :
    prefixDist c c' = dist (padicCodeEquiv.symm c) (padicCodeEquiv.symm c') := by
  rw [dist_eq_prefixDist, padicCode_padicCodeEquiv_symm, padicCode_padicCodeEquiv_symm]

/-- Manuscript lines 193–194, summary: `Q` is a bijection of `E₂` onto the
one-sided full shift, isometric for the common-prefix metric, and conjugates
`F` to the shift. -/
theorem padicCode_isometric_conjugacy :
    Function.Bijective padicCode ∧
    (∀ z z' : ℤ_[2] × ℤ_[2], e2Dist z z' = prefixDist (padicCode z) (padicCode z')) ∧
    Function.Semiconj padicCode padicStep codeShift :=
  ⟨padicCode_bijective, e2Dist_eq_prefixDist, padicCode_semiconj⟩

#print axioms two_mul_padicStep
#print axioms padicCode_intToE2
#print axioms padicCode_ratToPadicInt
#print axioms padicCode_prefix_eq_iff
#print axioms padicBranch_bijOn
#print axioms e2Dist_padicBranch
#print axioms e2Dist_padicStep
#print axioms e2Dist_eq_zpow_neg_min_valuation
#print axioms padicColor_eq_iff_sub_colorCorrection
#print axioms coe_padicBranch
#print axioms padicCodeEquiv_conj_padicStep
#print axioms padicCode_isometric_conjugacy
#print axioms prefixDist_eq_dist

end ColoredCarry
