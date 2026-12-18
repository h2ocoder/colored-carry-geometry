import ColoredCarry.Rational
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.Topology
import Mathlib.LinearAlgebra.AffineSpace.Independent
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Tactic

/-! # Real convex geometry of the carry triangle (manuscript thm:triangle)

`Rational.lean` contains only rational barycentric coordinate identities.
This file proves the genuine convex-geometric face classification over `ℝ`
in the coordinate plane `ℝ × ℝ` (basis `1, ω` of the Eisenstein plane).

The file has the following layers.

* A colouring-free layer about the triangle with vertices `(ρ,0)`, `(0,ρ)`,
  `(-ρ,-ρ)` for an arbitrary real `ρ ≠ 0`: explicit barycentric description of
  the convex hull, its topological interior, its frontier, its three open
  edges and its three vertices, and the fact that these seven faces partition
  the triangle.
* The colouring layer: the closing candidate of a coloured word with `s > 0`
  has barycentric coordinates `(A/H, B/H, G/H)`, hence lies at a vertex, in an
  open edge or in the interior exactly according to the set of colours used.
  Both signs of `D = 2^k - 3^s` are covered; only `H/D ≠ 0` is used.
* Integral returning points are candidates, so the same classification holds
  for them, together with `D ∣ H` on the frontier and the axis statement.
* The degenerate case `s = 0`, showing which statements need `s > 0`.
* Transfer of all statements to `ℂ` along `(a, b) ↦ a + bω`.

Scope: nothing here asserts that candidates are periodic points of a map on
`ℚ(ω)`; integrality and realization are the separate statements of
`Entropy.lean` (`colored_return_iff` and its consequences).
-/

open Set Topology

namespace ColoredCarry

/-! ## Elementary facts about the three nonzero colours

These helpers are `private`: sibling modules developed in parallel state
similar facts under their own names, and private names cannot clash when the
root file imports several modules. -/

private theorem forall_nonzero_color_iff (P : CarryColor → Prop) :
    (∀ c : CarryColor, c ≠ .zero → P c) ↔ P .one ∧ P .omega ∧ P .omegaSq := by
  constructor
  · intro h
    exact ⟨h _ (by decide), h _ (by decide), h _ (by decide)⟩
  · rintro ⟨h₁, h₂, h₃⟩ c hc
    cases c
    · exact (hc rfl).elim
    · exact h₁
    · exact h₂
    · exact h₃

private theorem exists_nonzero_color_iff (P : CarryColor → Prop) :
    (∃ c : CarryColor, c ≠ .zero ∧ P c) ↔ P .one ∨ P .omega ∨ P .omegaSq := by
  constructor
  · rintro ⟨c, hc, h⟩
    cases c
    · exact (hc rfl).elim
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  · rintro (h | h | h)
    · exact ⟨_, by decide, h⟩
    · exact ⟨_, by decide, h⟩
    · exact ⟨_, by decide, h⟩

/-- Three pairwise distinct nonzero colours exhaust the nonzero colours. -/
private theorem nonzero_color_cases {a b g : CarryColor} (ha : a ≠ .zero) (hb : b ≠ .zero)
    (hg : g ≠ .zero) (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g)
    (c : CarryColor) (hc : c ≠ .zero) : c = a ∨ c = b ∨ c = g := by
  cases a <;> cases b <;> cases g <;> cases c <;> simp_all

/-! ## Colouring-free geometry of the triangle with parameter `ρ` -/

/-- Vertices `(ρ,0)`, `(0,ρ)`, `(-ρ,-ρ)`, i.e. `ρ`, `ρω`, `ρω²` in the basis `1, ω`.
The value at the non-colour `zero` is a junk value (the centroid). -/
def eisVertex (ρ : ℝ) : CarryColor → ℝ × ℝ
  | .one => (ρ, 0)
  | .omega => (0, ρ)
  | .omegaSq => (-ρ, -ρ)
  | .zero => (0, 0)

/-- Explicit barycentric coordinate functions of the triangle. The value for
the non-colour `zero` is the junk value `0`. -/
noncomputable def eisBary (ρ : ℝ) : CarryColor → ℝ × ℝ → ℝ
  | .one, p => (1 + (2 * p.1 - p.2) / ρ) / 3
  | .omega, p => (1 + (2 * p.2 - p.1) / ρ) / 3
  | .omegaSq, p => (1 - (p.1 + p.2) / ρ) / 3
  | .zero, _ => 0

/-- The closed triangle: the real convex hull of the three vertices. -/
def eisTriangle (ρ : ℝ) : Set (ℝ × ℝ) :=
  convexHull ℝ {eisVertex ρ .one, eisVertex ρ .omega, eisVertex ρ .omegaSq}

theorem eisBary_sum (ρ : ℝ) (p : ℝ × ℝ) :
    eisBary ρ .one p + eisBary ρ .omega p + eisBary ρ .omegaSq p = 1 := by
  simp only [eisBary]
  ring

/-- The sum of the coordinates attached to any three distinct nonzero colours is one. -/
theorem eisBary_sum_of_distinct (ρ : ℝ) (p : ℝ × ℝ) {a b g : CarryColor}
    (ha : a ≠ .zero) (hb : b ≠ .zero) (hg : g ≠ .zero)
    (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g) :
    eisBary ρ a p + eisBary ρ b p + eisBary ρ g p = 1 := by
  have h := eisBary_sum ρ p
  cases a <;> cases b <;> cases g <;> simp_all <;> linarith

/-- The coordinate functions are affine. -/
theorem eisBary_combo (ρ : ℝ) (c : CarryColor) {s t : ℝ} (hst : s + t = 1)
    (x y : ℝ × ℝ) :
    eisBary ρ c (s • x + t • y) = s * eisBary ρ c x + t * eisBary ρ c y := by
  obtain rfl : t = 1 - s := by linarith
  cases c <;>
    simp only [eisBary, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      smul_eq_mul] <;> ring

theorem eisBary_vertex {ρ : ℝ} (hρ : ρ ≠ 0) {c a : CarryColor}
    (hc : c ≠ .zero) (ha : a ≠ .zero) :
    eisBary ρ c (eisVertex ρ a) = if c = a then 1 else 0 := by
  cases c <;> cases a <;> simp_all [eisBary, eisVertex] <;> field_simp <;> ring

/-- A point is recovered from its barycentric coordinates. -/
theorem eisBary_reconstruct {ρ : ℝ} (hρ : ρ ≠ 0) (p : ℝ × ℝ) :
    p = (ρ * (eisBary ρ .one p - eisBary ρ .omegaSq p),
         ρ * (eisBary ρ .omega p - eisBary ρ .omegaSq p)) := by
  refine Prod.ext ?_ ?_ <;> simp only [eisBary] <;> field_simp <;> ring

theorem eisBary_ext {ρ : ℝ} (hρ : ρ ≠ 0) {p q : ℝ × ℝ}
    (h : ∀ c : CarryColor, c ≠ .zero → eisBary ρ c p = eisBary ρ c q) : p = q := by
  rw [eisBary_reconstruct hρ p, eisBary_reconstruct hρ q,
    h _ (by decide : CarryColor.one ≠ .zero), h _ (by decide : CarryColor.omega ≠ .zero),
    h _ (by decide : CarryColor.omegaSq ≠ .zero)]

theorem continuous_eisBary (ρ : ℝ) (c : CarryColor) : Continuous (eisBary ρ c) := by
  change Continuous (fun p => eisBary ρ c p)
  cases c <;> simp only [eisBary] <;> fun_prop

/-- The closed triangle is cut out by the three barycentric inequalities. -/
theorem mem_eisTriangle_iff {ρ : ℝ} (hρ : ρ ≠ 0) (p : ℝ × ℝ) :
    p ∈ eisTriangle ρ ↔ ∀ c : CarryColor, c ≠ .zero → 0 ≤ eisBary ρ c p := by
  constructor
  · intro hp c hc
    have hconv : Convex ℝ {q : ℝ × ℝ | 0 ≤ eisBary ρ c q} := by
      intro x hx y hy s t hs ht hst
      change 0 ≤ eisBary ρ c (s • x + t • y)
      rw [eisBary_combo ρ c hst]
      exact add_nonneg (mul_nonneg hs hx) (mul_nonneg ht hy)
    have hsub : ({eisVertex ρ .one, eisVertex ρ .omega, eisVertex ρ .omegaSq} :
        Set (ℝ × ℝ)) ⊆ {q : ℝ × ℝ | 0 ≤ eisBary ρ c q} := by
      rintro q (rfl | rfl | rfl) <;> change 0 ≤ eisBary ρ c _ <;>
        rw [eisBary_vertex hρ hc (by decide)] <;> split <;> norm_num
    exact convexHull_min hsub hconv hp
  · intro h
    have h₁ := h .one (by decide)
    have h₂ := h .omega (by decide)
    have h₃ := h .omegaSq (by decide)
    have hsum := eisBary_sum ρ p
    have hmem : ∑ i : Fin 3,
        (![eisBary ρ .one p, eisBary ρ .omega p, eisBary ρ .omegaSq p] i) •
          (![eisVertex ρ .one, eisVertex ρ .omega, eisVertex ρ .omegaSq] i) ∈
        eisTriangle ρ := by
      refine (convex_convexHull ℝ _).sum_mem ?_ ?_ ?_
      · intro i _
        fin_cases i <;> simpa
      · simpa [Fin.sum_univ_three] using hsum
      · intro i _
        apply subset_convexHull
        fin_cases i <;> simp
    have hp : p = ∑ i : Fin 3,
        (![eisBary ρ .one p, eisBary ρ .omega p, eisBary ρ .omegaSq p] i) •
          (![eisVertex ρ .one, eisVertex ρ .omega, eisVertex ρ .omegaSq] i) := by
      conv_lhs => rw [eisBary_reconstruct hρ p]
      simp only [Fin.sum_univ_three, eisVertex]
      refine Prod.ext ?_ ?_ <;> simp <;> ring
    rw [hp]
    exact hmem

theorem isClosed_eisTriangle (ρ : ℝ) : IsClosed (eisTriangle ρ) :=
  (((Set.finite_singleton _).insert _).insert _).isClosed_convexHull ℝ

theorem isCompact_eisTriangle (ρ : ℝ) : IsCompact (eisTriangle ρ) :=
  (((Set.finite_singleton _).insert _).insert _).isCompact_convexHull ℝ

/-- If a set lies in the half plane `0 ≤ f`, and `f` decreases linearly along some
line through `p`, then an interior point `p` has `0 < f p`. -/
private theorem pos_of_mem_interior {S : Set (ℝ × ℝ)} {f : ℝ × ℝ → ℝ} {p v : ℝ × ℝ}
    (hS : ∀ q ∈ S, 0 ≤ f q) (hf : ∀ t : ℝ, f (p + t • v) = f p - t)
    (hp : p ∈ interior S) : 0 < f p := by
  have hcont : ContinuousAt (fun t : ℝ => p + t • v) 0 := by fun_prop
  have hmem : S ∈ 𝓝 ((fun t : ℝ => p + t • v) 0) := by
    simpa using mem_interior_iff_mem_nhds.mp hp
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp (hcont.eventually hmem)
  have hd : dist (ε / 2) (0 : ℝ) < ε := by
    rw [Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
    linarith
  have h := hS _ (hball hd)
  rw [hf] at h
  linarith

/-- The topological interior is cut out by the three strict inequalities. -/
theorem mem_interior_eisTriangle_iff {ρ : ℝ} (hρ : ρ ≠ 0) (p : ℝ × ℝ) :
    p ∈ interior (eisTriangle ρ) ↔ ∀ c : CarryColor, c ≠ .zero → 0 < eisBary ρ c p := by
  constructor
  · intro hp c hc
    have hS : ∀ q ∈ eisTriangle ρ, 0 ≤ eisBary ρ c q :=
      fun q hq => (mem_eisTriangle_iff hρ q).mp hq c hc
    cases c
    · exact (hc rfl).elim
    · refine pos_of_mem_interior (v := (-ρ, ρ)) hS ?_ hp
      intro t
      simp only [eisBary, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        smul_eq_mul]
      field_simp
      ring
    · refine pos_of_mem_interior (v := (ρ, -ρ)) hS ?_ hp
      intro t
      simp only [eisBary, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        smul_eq_mul]
      field_simp
      ring
    · refine pos_of_mem_interior (v := (2 * ρ, ρ)) hS ?_ hp
      intro t
      simp only [eisBary, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        smul_eq_mul]
      field_simp
      ring
  · intro h
    have hopen : IsOpen {q : ℝ × ℝ | ∀ c : CarryColor, c ≠ .zero → 0 < eisBary ρ c q} := by
      have he : {q : ℝ × ℝ | ∀ c : CarryColor, c ≠ .zero → 0 < eisBary ρ c q} =
          {q | 0 < eisBary ρ .one q} ∩ ({q | 0 < eisBary ρ .omega q} ∩
            {q | 0 < eisBary ρ .omegaSq q}) := by
        ext q
        simp only [mem_ofPred_eq, mem_inter_iff]
        exact forall_nonzero_color_iff _
      rw [he]
      exact (isOpen_lt continuous_const (continuous_eisBary ρ _)).inter
        ((isOpen_lt continuous_const (continuous_eisBary ρ _)).inter
          (isOpen_lt continuous_const (continuous_eisBary ρ _)))
    have hsub : {q : ℝ × ℝ | ∀ c : CarryColor, c ≠ .zero → 0 < eisBary ρ c q} ⊆
        eisTriangle ρ := fun q hq =>
      (mem_eisTriangle_iff hρ q).mpr fun c hc => (hq c hc).le
    exact interior_maximal hsub hopen h

/-- The frontier consists of the triangle points with a vanishing coordinate. -/
theorem mem_frontier_eisTriangle_iff {ρ : ℝ} (hρ : ρ ≠ 0) (p : ℝ × ℝ) :
    p ∈ frontier (eisTriangle ρ) ↔
      (∀ c : CarryColor, c ≠ .zero → 0 ≤ eisBary ρ c p) ∧
      ∃ c : CarryColor, c ≠ .zero ∧ eisBary ρ c p = 0 := by
  rw [(isClosed_eisTriangle ρ).frontier_eq, mem_sdiff, mem_eisTriangle_iff hρ,
    mem_interior_eisTriangle_iff hρ]
  constructor
  · rintro ⟨h, hn⟩
    refine ⟨h, ?_⟩
    by_contra hne
    exact hn fun c hc =>
      lt_of_le_of_ne (h c hc) fun he => hne ⟨c, hc, he.symm⟩
  · rintro ⟨h, c, hc, he⟩
    exact ⟨h, fun hpos => (hpos c hc).ne' he⟩

/-- Vertex criterion: a point is the vertex `c` exactly when the other two
coordinates vanish. -/
theorem eq_eisVertex_iff {ρ : ℝ} (hρ : ρ ≠ 0) {c : CarryColor} (hc : c ≠ .zero)
    (p : ℝ × ℝ) :
    p = eisVertex ρ c ↔
      ∀ d : CarryColor, d ≠ .zero → d ≠ c → eisBary ρ d p = 0 := by
  constructor
  · rintro rfl d hd hdc
    rw [eisBary_vertex hρ hd hc, ite_eq_right hdc]
  · intro h
    apply eisBary_ext hρ
    intro d hd
    rw [eisBary_vertex hρ hd hc]
    by_cases hdc : d = c
    · subst hdc
      rw [ite_eq_left rfl]
      have hsum := eisBary_sum ρ p
      cases d
      · exact (hc rfl).elim
      · have h₂ := h .omega (by decide) (by decide)
        have h₃ := h .omegaSq (by decide) (by decide)
        linarith
      · have h₁ := h .one (by decide) (by decide)
        have h₃ := h .omegaSq (by decide) (by decide)
        linarith
      · have h₁ := h .one (by decide) (by decide)
        have h₂ := h .omega (by decide) (by decide)
        linarith
    · rw [ite_eq_right hdc]
      exact h d hd hdc

theorem eq_eisVertex_one_iff {ρ : ℝ} (hρ : ρ ≠ 0) (p : ℝ × ℝ) :
    p = eisVertex ρ .one ↔ eisBary ρ .omega p = 0 ∧ eisBary ρ .omegaSq p = 0 := by
  rw [eq_eisVertex_iff hρ (by decide), forall_nonzero_color_iff]
  simp

theorem eq_eisVertex_omega_iff {ρ : ℝ} (hρ : ρ ≠ 0) (p : ℝ × ℝ) :
    p = eisVertex ρ .omega ↔ eisBary ρ .one p = 0 ∧ eisBary ρ .omegaSq p = 0 := by
  rw [eq_eisVertex_iff hρ (by decide), forall_nonzero_color_iff]
  simp

theorem eq_eisVertex_omegaSq_iff {ρ : ℝ} (hρ : ρ ≠ 0) (p : ℝ × ℝ) :
    p = eisVertex ρ .omegaSq ↔ eisBary ρ .one p = 0 ∧ eisBary ρ .omega p = 0 := by
  rw [eq_eisVertex_iff hρ (by decide), forall_nonzero_color_iff]
  simp

/-- Open-edge criterion: the relative interior of the edge joining the vertices
`a` and `b` is cut out by the vanishing of the third coordinate and the
positivity of the other two. -/
theorem mem_openSegment_eisVertex_iff {ρ : ℝ} (hρ : ρ ≠ 0) {a b g : CarryColor}
    (ha : a ≠ .zero) (hb : b ≠ .zero) (hg : g ≠ .zero)
    (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g) (p : ℝ × ℝ) :
    p ∈ openSegment ℝ (eisVertex ρ a) (eisVertex ρ b) ↔
      eisBary ρ g p = 0 ∧ 0 < eisBary ρ a p ∧ 0 < eisBary ρ b p := by
  constructor
  · rintro ⟨s, t, hs, ht, hst, rfl⟩
    simp only [eisBary_combo ρ _ hst, eisBary_vertex hρ hg ha, eisBary_vertex hρ hg hb,
      eisBary_vertex hρ ha ha, eisBary_vertex hρ ha hb, eisBary_vertex hρ hb ha,
      eisBary_vertex hρ hb hb, ite_eq_right hag.symm, ite_eq_right hbg.symm, ite_eq_right hab,
      ite_eq_right hab.symm, ite_true]
    refine ⟨by ring, by linarith, by linarith⟩
  · rintro ⟨h0, hpa, hpb⟩
    have hsum := eisBary_sum_of_distinct ρ p ha hb hg hab hag hbg
    have hst : eisBary ρ a p + eisBary ρ b p = 1 := by linarith
    refine ⟨eisBary ρ a p, eisBary ρ b p, hpa, hpb, hst, ?_⟩
    apply eisBary_ext hρ
    intro c hc
    rw [eisBary_combo ρ c hst, eisBary_vertex hρ hc ha, eisBary_vertex hρ hc hb]
    rcases nonzero_color_cases ha hb hg hab hag hbg c hc with rfl | rfl | rfl
    · rw [ite_eq_left rfl, ite_eq_right hab]
      ring
    · rw [ite_eq_right hab.symm, ite_eq_left rfl]
      ring
    · rw [ite_eq_right hag.symm, ite_eq_right hbg.symm, h0]
      ring

/-- Closed-edge criterion. -/
theorem mem_segment_eisVertex_iff {ρ : ℝ} (hρ : ρ ≠ 0) {a b g : CarryColor}
    (ha : a ≠ .zero) (hb : b ≠ .zero) (hg : g ≠ .zero)
    (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g) (p : ℝ × ℝ) :
    p ∈ segment ℝ (eisVertex ρ a) (eisVertex ρ b) ↔
      eisBary ρ g p = 0 ∧ 0 ≤ eisBary ρ a p ∧ 0 ≤ eisBary ρ b p := by
  constructor
  · rintro ⟨s, t, hs, ht, hst, rfl⟩
    simp only [eisBary_combo ρ _ hst, eisBary_vertex hρ hg ha, eisBary_vertex hρ hg hb,
      eisBary_vertex hρ ha ha, eisBary_vertex hρ ha hb, eisBary_vertex hρ hb ha,
      eisBary_vertex hρ hb hb, ite_eq_right hag.symm, ite_eq_right hbg.symm, ite_eq_right hab,
      ite_eq_right hab.symm, ite_true]
    refine ⟨by ring, by linarith, by linarith⟩
  · rintro ⟨h0, hpa, hpb⟩
    have hsum := eisBary_sum_of_distinct ρ p ha hb hg hab hag hbg
    have hst : eisBary ρ a p + eisBary ρ b p = 1 := by linarith
    refine ⟨eisBary ρ a p, eisBary ρ b p, hpa, hpb, hst, ?_⟩
    apply eisBary_ext hρ
    intro c hc
    rw [eisBary_combo ρ c hst, eisBary_vertex hρ hc ha, eisBary_vertex hρ hc hb]
    rcases nonzero_color_cases ha hb hg hab hag hbg c hc with rfl | rfl | rfl
    · rw [ite_eq_left rfl, ite_eq_right hab]
      ring
    · rw [ite_eq_right hab.symm, ite_eq_left rfl]
      ring
    · rw [ite_eq_right hag.symm, ite_eq_right hbg.symm, h0]
      ring

/-- The three vertices are pairwise distinct. -/
theorem eisVertex_injOn {ρ : ℝ} (hρ : ρ ≠ 0) {c d : CarryColor}
    (hc : c ≠ .zero) (hd : d ≠ .zero) (h : eisVertex ρ c = eisVertex ρ d) : c = d := by
  by_contra hcd
  have h₁ := eisBary_vertex hρ hc hc
  rw [h, eisBary_vertex hρ hc hd, ite_eq_left rfl, ite_eq_right hcd] at h₁
  exact zero_ne_one h₁

/-- The three vertices are affinely independent: the triangle is nondegenerate. -/
theorem affineIndependent_eisVertex {ρ : ℝ} (hρ : ρ ≠ 0) :
    AffineIndependent ℝ ![eisVertex ρ .one, eisVertex ρ .omega, eisVertex ρ .omegaSq] := by
  rw [affineIndependent_iff_of_fintype]
  intro wt hsum hvs
  rw [Finset.weightedVSub_eq_weightedVSubOfPoint_of_sum_eq_zero _ _ _ hsum (0 : ℝ × ℝ),
    Finset.weightedVSubOfPoint_apply] at hvs
  simp [Fin.sum_univ_three, eisVertex, Prod.ext_iff] at hvs hsum
  obtain ⟨h₁, h₂⟩ := hvs
  have e₁ : wt 0 = wt 2 := by
    have : (wt 0 - wt 2) * ρ = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · linarith
    · exact (hρ h).elim
  have e₂ : wt 1 = wt 2 := by
    have : (wt 1 - wt 2) * ρ = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · linarith
    · exact (hρ h).elim
  have e₃ : wt 2 = 0 := by linarith
  intro i
  fin_cases i <;> simp <;> linarith

/-- The closed triangle is the union of its three vertices, its three open
edges and its topological interior. -/
theorem eisTriangle_eq_faces {ρ : ℝ} (hρ : ρ ≠ 0) :
    eisTriangle ρ =
      ({eisVertex ρ .one, eisVertex ρ .omega, eisVertex ρ .omegaSq} : Set (ℝ × ℝ)) ∪
      (openSegment ℝ (eisVertex ρ .one) (eisVertex ρ .omega) ∪
        openSegment ℝ (eisVertex ρ .omega) (eisVertex ρ .omegaSq) ∪
        openSegment ℝ (eisVertex ρ .omegaSq) (eisVertex ρ .one)) ∪
      interior (eisTriangle ρ) := by
  ext p
  have hsum := eisBary_sum ρ p
  simp only [mem_union, mem_insert_iff, mem_singleton_iff, eq_eisVertex_one_iff hρ,
    eq_eisVertex_omega_iff hρ, eq_eisVertex_omegaSq_iff hρ,
    mem_openSegment_eisVertex_iff hρ (a := .one) (b := .omega) (g := .omegaSq)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    mem_openSegment_eisVertex_iff hρ (a := .omega) (b := .omegaSq) (g := .one)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    mem_openSegment_eisVertex_iff hρ (a := .omegaSq) (b := .one) (g := .omega)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    mem_interior_eisTriangle_iff hρ, mem_eisTriangle_iff hρ, forall_nonzero_color_iff]
  generalize eisBary ρ .one p = α at hsum ⊢
  generalize eisBary ρ .omega p = β at hsum ⊢
  generalize eisBary ρ .omegaSq p = γ at hsum ⊢
  grind

/-- The seven faces (three vertices, three open edges, the interior) are
pairwise disjoint. -/
theorem eisTriangle_faces_pairwise_disjoint {ρ : ℝ} (hρ : ρ ≠ 0) :
    List.Pairwise Disjoint
      [({eisVertex ρ .one} : Set (ℝ × ℝ)), {eisVertex ρ .omega}, {eisVertex ρ .omegaSq},
        openSegment ℝ (eisVertex ρ .one) (eisVertex ρ .omega),
        openSegment ℝ (eisVertex ρ .omega) (eisVertex ρ .omegaSq),
        openSegment ℝ (eisVertex ρ .omegaSq) (eisVertex ρ .one),
        interior (eisTriangle ρ)] := by
  have key : ∀ A B : Set (ℝ × ℝ), (∀ p, p ∈ A → p ∈ B → False) → Disjoint A B :=
    fun A B h => Set.disjoint_left.mpr h
  simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false,
    forall_eq_or_imp, forall_eq, List.Pairwise.nil, and_true, IsEmpty.forall_iff,
    implies_true]
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩,
    ⟨?_, ?_⟩, ?_⟩
  all_goals
    apply key
    intro p
    have hsum := eisBary_sum ρ p
    simp only [mem_singleton_iff, eq_eisVertex_one_iff hρ,
      eq_eisVertex_omega_iff hρ, eq_eisVertex_omegaSq_iff hρ,
      mem_openSegment_eisVertex_iff hρ (a := .one) (b := .omega) (g := .omegaSq)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
      mem_openSegment_eisVertex_iff hρ (a := .omega) (b := .omegaSq) (g := .one)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
      mem_openSegment_eisVertex_iff hρ (a := .omegaSq) (b := .one) (g := .omega)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
      mem_interior_eisTriangle_iff hρ, forall_nonzero_color_iff]
    intro h₁ h₂
    casesm* _ ∧ _
    linarith

/-- The frontier is the union of the three vertices and the three open edges. -/
theorem frontier_eisTriangle_eq {ρ : ℝ} (hρ : ρ ≠ 0) :
    frontier (eisTriangle ρ) =
      ({eisVertex ρ .one, eisVertex ρ .omega, eisVertex ρ .omegaSq} : Set (ℝ × ℝ)) ∪
      (openSegment ℝ (eisVertex ρ .one) (eisVertex ρ .omega) ∪
        openSegment ℝ (eisVertex ρ .omega) (eisVertex ρ .omegaSq) ∪
        openSegment ℝ (eisVertex ρ .omegaSq) (eisVertex ρ .one)) := by
  ext p
  have hsum := eisBary_sum ρ p
  simp only [mem_union, mem_insert_iff, mem_singleton_iff, eq_eisVertex_one_iff hρ,
    eq_eisVertex_omega_iff hρ, eq_eisVertex_omegaSq_iff hρ,
    mem_openSegment_eisVertex_iff hρ (a := .one) (b := .omega) (g := .omegaSq)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    mem_openSegment_eisVertex_iff hρ (a := .omega) (b := .omegaSq) (g := .one)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    mem_openSegment_eisVertex_iff hρ (a := .omegaSq) (b := .one) (g := .omega)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    mem_frontier_eisTriangle_iff hρ, forall_nonzero_color_iff, exists_nonzero_color_iff]
  generalize eisBary ρ .one p = α at hsum ⊢
  generalize eisBary ρ .omega p = β at hsum ⊢
  generalize eisBary ρ .omegaSq p = γ at hsum ⊢
  grind

#print axioms mem_eisTriangle_iff
#print axioms mem_interior_eisTriangle_iff
#print axioms mem_frontier_eisTriangle_iff
#print axioms eq_eisVertex_iff
#print axioms mem_openSegment_eisVertex_iff
#print axioms mem_segment_eisVertex_iff
#print axioms eisVertex_injOn
#print axioms affineIndependent_eisVertex
#print axioms eisTriangle_eq_faces
#print axioms eisTriangle_faces_pairwise_disjoint
#print axioms frontier_eisTriangle_eq


/-! ## The carry triangle of a coloured word -/

/-- The ratio `ρ = H / D`. -/
noncomputable def triangleRatio (w : List CarryColor) : ℝ :=
  (colorWeightSum w : ℝ) / (colorDenom w : ℝ)

/-- The vertices `(H/D)`, `(H/D)ω`, `(H/D)ω²` in the basis `1, ω`.
The value at the non-colour `zero` is a junk value. -/
noncomputable def triangleVertex (w : List CarryColor) : CarryColor → ℝ × ℝ
  | .one => (triangleRatio w, 0)
  | .omega => (0, triangleRatio w)
  | .omegaSq => (-triangleRatio w, -triangleRatio w)
  | .zero => (0, 0)

/-- The carry triangle `Δ_w` of the manuscript, as a real convex hull. -/
noncomputable def carryTriangle (w : List CarryColor) : Set (ℝ × ℝ) :=
  convexHull ℝ {triangleVertex w .one, triangleVertex w .omega, triangleVertex w .omegaSq}

/-- The closing candidate `C / D` in real coordinates. -/
noncomputable def coloredRealCandidate (w : List CarryColor) : ℝ × ℝ :=
  (((colorCarry w).1 : ℝ) / (colorDenom w : ℝ), ((colorCarry w).2 : ℝ) / (colorDenom w : ℝ))

/-- Explicit barycentric coordinate functions of the carry triangle. -/
noncomputable def triangleBary (w : List CarryColor) (c : CarryColor) (p : ℝ × ℝ) : ℝ :=
  eisBary (triangleRatio w) c p

theorem triangleBary_one (w : List CarryColor) (p : ℝ × ℝ) :
    triangleBary w .one p = (1 + (2 * p.1 - p.2) / triangleRatio w) / 3 := rfl

theorem triangleBary_omega (w : List CarryColor) (p : ℝ × ℝ) :
    triangleBary w .omega p = (1 + (2 * p.2 - p.1) / triangleRatio w) / 3 := rfl

theorem triangleBary_omegaSq (w : List CarryColor) (p : ℝ × ℝ) :
    triangleBary w .omegaSq p = (1 - (p.1 + p.2) / triangleRatio w) / 3 := rfl

theorem triangleVertex_eq (w : List CarryColor) (c : CarryColor) :
    triangleVertex w c = eisVertex (triangleRatio w) c := by
  cases c <;> rfl

theorem carryTriangle_eq (w : List CarryColor) :
    carryTriangle w = eisTriangle (triangleRatio w) := by
  simp only [carryTriangle, eisTriangle, triangleVertex_eq]

private theorem ne_nil_of_colorOddCount_pos {w : List CarryColor} (hs : 0 < colorOddCount w) :
    w ≠ [] := by
  rintro rfl
  simp [colorOddCount] at hs

/-- `s > 0` means precisely that some nonzero colour occurs. -/
private theorem colorOddCount_pos_iff (w : List CarryColor) :
    0 < colorOddCount w ↔ ∃ c : CarryColor, c ≠ .zero ∧ c ∈ w := by
  induction w with
  | nil => simp [colorOddCount]
  | cons d w ih =>
    by_cases hd : d = .zero
    · subst hd
      have he : colorOddCount (CarryColor.zero :: w) = colorOddCount w := by
        simp [colorOddCount]
      rw [he, ih]
      constructor
      · rintro ⟨c, hc, hm⟩
        exact ⟨c, hc, List.mem_cons_of_mem _ hm⟩
      · rintro ⟨c, hc, hm⟩
        rcases List.mem_cons.mp hm with rfl | hm
        · exact (hc rfl).elim
        · exact ⟨c, hc, hm⟩
    · constructor
      · intro _
        exact ⟨d, hd, List.mem_cons_self⟩
      · intro _
        simp [colorOddCount, hd]

/-- For `s > 0` the ratio `H/D` is a nonzero real number (of either sign). -/
theorem triangleRatio_ne_zero (w : List CarryColor) (hs : 0 < colorOddCount w) :
    triangleRatio w ≠ 0 := by
  have hH : (0 : ℝ) < (colorWeightSum w : ℝ) := by
    exact_mod_cast colorWeightSum_pos w hs
  have hD : (colorDenom w : ℝ) ≠ 0 := by
    exact_mod_cast colorDenom_ne_zero w (ne_nil_of_colorOddCount_pos hs)
  exact div_ne_zero hH.ne' hD

/-- Target 1: the real candidate is the coordinatewise cast of the rational one.
No hypothesis on the word is needed. -/
theorem coloredRealCandidate_eq_cast (w : List CarryColor) :
    coloredRealCandidate w =
      (((coloredRationalCandidate w).1 : ℝ), ((coloredRationalCandidate w).2 : ℝ)) := by
  simp [coloredRealCandidate, coloredRationalCandidate]

/-- The real barycentric coordinates of the candidate are the rational
ratios `A/H`, `B/H`, `G/H` of `Rational.lean`. -/
theorem triangleBary_coloredRealCandidate (w : List CarryColor)
    (hs : 0 < colorOddCount w) {c : CarryColor} (hc : c ≠ .zero) :
    triangleBary w c (coloredRealCandidate w) = ((colorBarycentric c w : ℚ) : ℝ) := by
  have hH : (0 : ℝ) < (colorWeightSum w : ℝ) := by
    exact_mod_cast colorWeightSum_pos w hs
  have hD : (colorDenom w : ℝ) ≠ 0 := by
    exact_mod_cast colorDenom_ne_zero w (ne_nil_of_colorOddCount_pos hs)
  have ha : ((colorCarry w).1 : ℝ) =
      (colorMass .one w : ℝ) - (colorMass .omegaSq w : ℝ) := by
    exact_mod_cast (colorCarry_partition w).1
  have hb : ((colorCarry w).2 : ℝ) =
      (colorMass .omega w : ℝ) - (colorMass .omegaSq w : ℝ) := by
    exact_mod_cast (colorCarry_partition w).2
  have ht : (colorMass .one w : ℝ) + (colorMass .omega w : ℝ) +
      (colorMass .omegaSq w : ℝ) = (colorWeightSum w : ℝ) := by
    exact_mod_cast colorMass_total w
  have hH' : (colorMass .one w : ℝ) + (colorMass .omega w : ℝ) +
      (colorMass .omegaSq w : ℝ) ≠ 0 := by
    rw [ht]
    exact hH.ne'
  cases c
  · exact (hc rfl).elim
  all_goals
    simp only [triangleBary, eisBary, triangleRatio, coloredRealCandidate, colorBarycentric,
      Rat.cast_div, Rat.cast_intCast, ha, hb, ← ht]
    field_simp
    ring

/-! ### Target 8: colouring-free description of the carry triangle and its faces -/

/-- The carry triangle is cut out by the three barycentric inequalities. -/
theorem mem_carryTriangle_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (p : ℝ × ℝ) :
    p ∈ carryTriangle w ↔ ∀ c : CarryColor, c ≠ .zero → 0 ≤ triangleBary w c p := by
  rw [carryTriangle_eq]
  exact mem_eisTriangle_iff (triangleRatio_ne_zero w hs) p

theorem mem_carryTriangle_iff' (w : List CarryColor) (hs : 0 < colorOddCount w)
    (p : ℝ × ℝ) :
    p ∈ carryTriangle w ↔
      0 ≤ (1 + (2 * p.1 - p.2) / triangleRatio w) / 3 ∧
      0 ≤ (1 + (2 * p.2 - p.1) / triangleRatio w) / 3 ∧
      0 ≤ (1 - (p.1 + p.2) / triangleRatio w) / 3 := by
  rw [mem_carryTriangle_iff w hs, forall_nonzero_color_iff]
  rfl

/-- The topological interior (in `ℝ × ℝ`) is cut out by the strict inequalities. -/
theorem mem_interior_carryTriangle_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (p : ℝ × ℝ) :
    p ∈ interior (carryTriangle w) ↔
      ∀ c : CarryColor, c ≠ .zero → 0 < triangleBary w c p := by
  rw [carryTriangle_eq]
  exact mem_interior_eisTriangle_iff (triangleRatio_ne_zero w hs) p

theorem mem_interior_carryTriangle_iff' (w : List CarryColor) (hs : 0 < colorOddCount w)
    (p : ℝ × ℝ) :
    p ∈ interior (carryTriangle w) ↔
      0 < (1 + (2 * p.1 - p.2) / triangleRatio w) / 3 ∧
      0 < (1 + (2 * p.2 - p.1) / triangleRatio w) / 3 ∧
      0 < (1 - (p.1 + p.2) / triangleRatio w) / 3 := by
  rw [mem_interior_carryTriangle_iff w hs, forall_nonzero_color_iff]
  rfl

/-- The frontier consists of the triangle points with a vanishing coordinate. -/
theorem mem_frontier_carryTriangle_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (p : ℝ × ℝ) :
    p ∈ frontier (carryTriangle w) ↔
      (∀ c : CarryColor, c ≠ .zero → 0 ≤ triangleBary w c p) ∧
      ∃ c : CarryColor, c ≠ .zero ∧ triangleBary w c p = 0 := by
  rw [carryTriangle_eq]
  exact mem_frontier_eisTriangle_iff (triangleRatio_ne_zero w hs) p

/-- A point is the vertex `c` exactly when the two other coordinates vanish. -/
theorem eq_triangleVertex_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    {c : CarryColor} (hc : c ≠ .zero) (p : ℝ × ℝ) :
    p = triangleVertex w c ↔
      ∀ d : CarryColor, d ≠ .zero → d ≠ c → triangleBary w d p = 0 := by
  rw [triangleVertex_eq]
  exact eq_eisVertex_iff (triangleRatio_ne_zero w hs) hc p

theorem eq_triangleVertex_one_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (p : ℝ × ℝ) :
    p = triangleVertex w .one ↔
      triangleBary w .omega p = 0 ∧ triangleBary w .omegaSq p = 0 := by
  rw [triangleVertex_eq]
  exact eq_eisVertex_one_iff (triangleRatio_ne_zero w hs) p

theorem eq_triangleVertex_omega_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (p : ℝ × ℝ) :
    p = triangleVertex w .omega ↔
      triangleBary w .one p = 0 ∧ triangleBary w .omegaSq p = 0 := by
  rw [triangleVertex_eq]
  exact eq_eisVertex_omega_iff (triangleRatio_ne_zero w hs) p

theorem eq_triangleVertex_omegaSq_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (p : ℝ × ℝ) :
    p = triangleVertex w .omegaSq ↔
      triangleBary w .one p = 0 ∧ triangleBary w .omega p = 0 := by
  rw [triangleVertex_eq]
  exact eq_eisVertex_omegaSq_iff (triangleRatio_ne_zero w hs) p

/-- The relative interior of the edge joining the vertices `a` and `b`: the
third coordinate vanishes and the two others are positive. -/
theorem mem_openSegment_triangleVertex_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) {a b g : CarryColor}
    (ha : a ≠ .zero) (hb : b ≠ .zero) (hg : g ≠ .zero)
    (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g) (p : ℝ × ℝ) :
    p ∈ openSegment ℝ (triangleVertex w a) (triangleVertex w b) ↔
      triangleBary w g p = 0 ∧ 0 < triangleBary w a p ∧ 0 < triangleBary w b p := by
  rw [triangleVertex_eq, triangleVertex_eq]
  exact mem_openSegment_eisVertex_iff (triangleRatio_ne_zero w hs) ha hb hg hab hag hbg p

/-- Target 3a: the three vertices are pairwise distinct. -/
theorem triangleVertex_injOn (w : List CarryColor) (hs : 0 < colorOddCount w)
    {c d : CarryColor} (hc : c ≠ .zero) (hd : d ≠ .zero)
    (h : triangleVertex w c = triangleVertex w d) : c = d := by
  rw [triangleVertex_eq, triangleVertex_eq] at h
  exact eisVertex_injOn (triangleRatio_ne_zero w hs) hc hd h

theorem triangleVertex_pairwise_ne (w : List CarryColor) (hs : 0 < colorOddCount w) :
    triangleVertex w .one ≠ triangleVertex w .omega ∧
    triangleVertex w .omega ≠ triangleVertex w .omegaSq ∧
    triangleVertex w .omegaSq ≠ triangleVertex w .one := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩ <;>
    exact absurd (triangleVertex_injOn w hs (by decide) (by decide) h) (by decide)

/-- Target 3b: the three vertices are affinely independent, so the carry
triangle is a genuine two-dimensional simplex. -/
theorem affineIndependent_triangleVertex (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    AffineIndependent ℝ
      ![triangleVertex w .one, triangleVertex w .omega, triangleVertex w .omegaSq] := by
  simp only [triangleVertex_eq]
  exact affineIndependent_eisVertex (triangleRatio_ne_zero w hs)

theorem isCompact_carryTriangle (w : List CarryColor) : IsCompact (carryTriangle w) := by
  rw [carryTriangle_eq]
  exact isCompact_eisTriangle _

/-- The carry triangle is the union of its three vertices, its three open
edges and its interior. -/
theorem carryTriangle_eq_faces (w : List CarryColor) (hs : 0 < colorOddCount w) :
    carryTriangle w =
      ({triangleVertex w .one, triangleVertex w .omega, triangleVertex w .omegaSq} :
        Set (ℝ × ℝ)) ∪
      (openSegment ℝ (triangleVertex w .one) (triangleVertex w .omega) ∪
        openSegment ℝ (triangleVertex w .omega) (triangleVertex w .omegaSq) ∪
        openSegment ℝ (triangleVertex w .omegaSq) (triangleVertex w .one)) ∪
      interior (carryTriangle w) := by
  simp only [triangleVertex_eq, carryTriangle_eq]
  exact eisTriangle_eq_faces (triangleRatio_ne_zero w hs)

/-- The seven faces are pairwise disjoint; with `carryTriangle_eq_faces` they
partition the carry triangle. -/
theorem carryTriangle_faces_pairwise_disjoint (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    List.Pairwise Disjoint
      [({triangleVertex w .one} : Set (ℝ × ℝ)), {triangleVertex w .omega},
        {triangleVertex w .omegaSq},
        openSegment ℝ (triangleVertex w .one) (triangleVertex w .omega),
        openSegment ℝ (triangleVertex w .omega) (triangleVertex w .omegaSq),
        openSegment ℝ (triangleVertex w .omegaSq) (triangleVertex w .one),
        interior (carryTriangle w)] := by
  simp only [triangleVertex_eq, carryTriangle_eq]
  exact eisTriangle_faces_pairwise_disjoint (triangleRatio_ne_zero w hs)

/-- The frontier is the union of the three vertices and the three open edges. -/
theorem frontier_carryTriangle_eq (w : List CarryColor) (hs : 0 < colorOddCount w) :
    frontier (carryTriangle w) =
      ({triangleVertex w .one, triangleVertex w .omega, triangleVertex w .omegaSq} :
        Set (ℝ × ℝ)) ∪
      (openSegment ℝ (triangleVertex w .one) (triangleVertex w .omega) ∪
        openSegment ℝ (triangleVertex w .omega) (triangleVertex w .omegaSq) ∪
        openSegment ℝ (triangleVertex w .omegaSq) (triangleVertex w .one)) := by
  simp only [triangleVertex_eq, carryTriangle_eq]
  exact frontier_eisTriangle_eq (triangleRatio_ne_zero w hs)

#print axioms mem_carryTriangle_iff
#print axioms mem_carryTriangle_iff'
#print axioms mem_interior_carryTriangle_iff
#print axioms mem_interior_carryTriangle_iff'
#print axioms mem_frontier_carryTriangle_iff
#print axioms eq_triangleVertex_iff
#print axioms mem_openSegment_triangleVertex_iff
#print axioms triangleVertex_injOn
#print axioms triangleVertex_pairwise_ne
#print axioms affineIndependent_triangleVertex
#print axioms carryTriangle_eq_faces
#print axioms carryTriangle_faces_pairwise_disjoint
#print axioms frontier_carryTriangle_eq


/-! ### Targets 1, 2, 4-7: face classification of the closing candidate -/

theorem triangleBary_candidate_nonneg (w : List CarryColor) (hs : 0 < colorOddCount w)
    {c : CarryColor} (hc : c ≠ .zero) :
    0 ≤ triangleBary w c (coloredRealCandidate w) := by
  rw [triangleBary_coloredRealCandidate w hs hc]
  exact_mod_cast colorBarycentric_nonneg c w hs

theorem triangleBary_candidate_pos_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    {c : CarryColor} (hc : c ≠ .zero) :
    0 < triangleBary w c (coloredRealCandidate w) ↔ c ∈ w := by
  rw [triangleBary_coloredRealCandidate w hs hc, Rat.cast_pos]
  exact colorBarycentric_pos_iff c w hs

theorem triangleBary_candidate_zero_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    {c : CarryColor} (hc : c ≠ .zero) :
    triangleBary w c (coloredRealCandidate w) = 0 ↔ c ∉ w := by
  rw [triangleBary_coloredRealCandidate w hs hc, Rat.cast_eq_zero]
  exact colorBarycentric_zero_iff c w hs

/-- The candidate is the explicit convex combination of the three vertices
with weights `A/H`, `B/H`, `G/H`. -/
theorem coloredRealCandidate_eq_combination (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    coloredRealCandidate w =
      ((colorBarycentric .one w : ℚ) : ℝ) • triangleVertex w .one +
      ((colorBarycentric .omega w : ℚ) : ℝ) • triangleVertex w .omega +
      ((colorBarycentric .omegaSq w : ℚ) : ℝ) • triangleVertex w .omegaSq := by
  have hρ := triangleRatio_ne_zero w hs
  rw [← triangleBary_coloredRealCandidate w hs (by decide : CarryColor.one ≠ .zero),
    ← triangleBary_coloredRealCandidate w hs (by decide : CarryColor.omega ≠ .zero),
    ← triangleBary_coloredRealCandidate w hs (by decide : CarryColor.omegaSq ≠ .zero)]
  conv_lhs => rw [eisBary_reconstruct hρ (coloredRealCandidate w)]
  simp only [triangleBary, triangleVertex]
  refine Prod.ext ?_ ?_ <;> simp <;> ring

/-- Target 2: the candidate lies in the real carry triangle. -/
theorem coloredRealCandidate_mem_carryTriangle (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    coloredRealCandidate w ∈ carryTriangle w :=
  (mem_carryTriangle_iff w hs _).mpr fun _ hc => triangleBary_candidate_nonneg w hs hc

/-- Target 4: the candidate is the vertex `c` exactly when no other nonzero
colour occurs. -/
theorem coloredRealCandidate_eq_vertex_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) {c : CarryColor} (hc : c ≠ .zero) :
    coloredRealCandidate w = triangleVertex w c ↔
      ∀ d : CarryColor, d ≠ .zero → d ≠ c → d ∉ w := by
  rw [eq_triangleVertex_iff w hs hc]
  refine forall_congr' fun d => forall_congr' fun hd => forall_congr' fun _ => ?_
  exact triangleBary_candidate_zero_iff w hs hd

/-- Remark to target 4: since `s > 0`, the single colour of a vertex candidate
does occur. -/
theorem mem_of_coloredRealCandidate_eq_vertex (w : List CarryColor)
    (hs : 0 < colorOddCount w) {c : CarryColor} (hc : c ≠ .zero)
    (h : coloredRealCandidate w = triangleVertex w c) : c ∈ w := by
  obtain ⟨d, hd, hm⟩ := (colorOddCount_pos_iff w).mp hs
  by_cases hdc : d = c
  · exact hdc ▸ hm
  · exact absurd hm ((coloredRealCandidate_eq_vertex_iff w hs hc).mp h d hd hdc)

theorem coloredRealCandidate_eq_vertex_iff' (w : List CarryColor)
    (hs : 0 < colorOddCount w) {c : CarryColor} (hc : c ≠ .zero) :
    coloredRealCandidate w = triangleVertex w c ↔
      c ∈ w ∧ ∀ d : CarryColor, d ≠ .zero → d ≠ c → d ∉ w :=
  ⟨fun h => ⟨mem_of_coloredRealCandidate_eq_vertex w hs hc h,
      (coloredRealCandidate_eq_vertex_iff w hs hc).mp h⟩,
    fun h => (coloredRealCandidate_eq_vertex_iff w hs hc).mpr h.2⟩

/-- Target 5: the candidate lies in the relative interior of the edge joining
the vertices `a` and `b` exactly when `a` and `b` occur and the third colour
`g` does not. -/
theorem coloredRealCandidate_mem_openSegment_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) {a b g : CarryColor}
    (ha : a ≠ .zero) (hb : b ≠ .zero) (hg : g ≠ .zero)
    (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g) :
    coloredRealCandidate w ∈ openSegment ℝ (triangleVertex w a) (triangleVertex w b) ↔
      a ∈ w ∧ b ∈ w ∧ g ∉ w := by
  rw [mem_openSegment_triangleVertex_iff w hs ha hb hg hab hag hbg,
    triangleBary_candidate_zero_iff w hs hg, triangleBary_candidate_pos_iff w hs ha,
    triangleBary_candidate_pos_iff w hs hb]
  tauto

/-- Target 6: the candidate lies in the topological interior exactly when all
three nonzero colours occur. -/
theorem coloredRealCandidate_mem_interior_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    coloredRealCandidate w ∈ interior (carryTriangle w) ↔
      ∀ c : CarryColor, c ≠ .zero → c ∈ w := by
  rw [mem_interior_carryTriangle_iff w hs]
  exact forall_congr' fun c => forall_congr' fun hc =>
    triangleBary_candidate_pos_iff w hs hc

/-- Target 7: the candidate lies on the frontier exactly when some nonzero
colour is missing. -/
theorem coloredRealCandidate_mem_frontier_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    coloredRealCandidate w ∈ frontier (carryTriangle w) ↔
      ∃ c : CarryColor, c ≠ .zero ∧ c ∉ w := by
  rw [mem_frontier_carryTriangle_iff w hs]
  constructor
  · rintro ⟨_, c, hc, h0⟩
    exact ⟨c, hc, (triangleBary_candidate_zero_iff w hs hc).mp h0⟩
  · rintro ⟨c, hc, hn⟩
    exact ⟨fun d hd => triangleBary_candidate_nonneg w hs hd,
      c, hc, (triangleBary_candidate_zero_iff w hs hc).mpr hn⟩

#print axioms coloredRealCandidate_eq_cast
#print axioms triangleBary_coloredRealCandidate
#print axioms coloredRealCandidate_eq_combination
#print axioms coloredRealCandidate_mem_carryTriangle
#print axioms coloredRealCandidate_eq_vertex_iff
#print axioms mem_of_coloredRealCandidate_eq_vertex
#print axioms coloredRealCandidate_eq_vertex_iff'
#print axioms coloredRealCandidate_mem_openSegment_iff
#print axioms coloredRealCandidate_mem_interior_iff
#print axioms coloredRealCandidate_mem_frontier_iff

/-! ### Target 9: integral returning points -/

/-- An integral returning point of a nonempty word is its closing candidate. -/
theorem coloredRealCandidate_of_return (w : List CarryColor) (x : Point)
    (hw : w ≠ []) (hx : coloredFollows w x x) :
    coloredRealCandidate w = ((x.1 : ℝ), (x.2 : ℝ)) := by
  obtain ⟨h₁, h₂⟩ := (colored_return_iff w x).mp hx
  have hD : (colorDenom w : ℝ) ≠ 0 := by
    exact_mod_cast colorDenom_ne_zero w hw
  have e₁ : ((colorCarry w).1 : ℝ) = (colorDenom w : ℝ) * (x.1 : ℝ) := by
    exact_mod_cast h₁.symm
  have e₂ : ((colorCarry w).2 : ℝ) = (colorDenom w : ℝ) * (x.2 : ℝ) := by
    exact_mod_cast h₂.symm
  simp only [coloredRealCandidate, e₁, e₂]
  refine Prod.ext ?_ ?_ <;> simp only <;> field_simp

/-- An integral returning point lies in its own carry triangle. -/
theorem return_mem_carryTriangle (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) :
    ((x.1 : ℝ), (x.2 : ℝ)) ∈ carryTriangle w := by
  rw [← coloredRealCandidate_of_return w x (ne_nil_of_colorOddCount_pos hs) hx]
  exact coloredRealCandidate_mem_carryTriangle w hs

/-- An integral returning point is the vertex `c` of its own carry triangle
exactly when `c` is the only nonzero colour of the word. -/
theorem return_eq_vertex_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) {c : CarryColor} (hc : c ≠ .zero) :
    ((x.1 : ℝ), (x.2 : ℝ)) = triangleVertex w c ↔
      c ∈ w ∧ ∀ d : CarryColor, d ≠ .zero → d ≠ c → d ∉ w := by
  rw [← coloredRealCandidate_of_return w x (ne_nil_of_colorOddCount_pos hs) hx]
  exact coloredRealCandidate_eq_vertex_iff' w hs hc

/-- An integral returning point lies in the relative interior of the edge
joining the vertices `a`, `b` exactly when the word uses the two colours
`a`, `b` and not the third. -/
theorem return_mem_openSegment_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) {a b g : CarryColor}
    (ha : a ≠ .zero) (hb : b ≠ .zero) (hg : g ≠ .zero)
    (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g) :
    ((x.1 : ℝ), (x.2 : ℝ)) ∈ openSegment ℝ (triangleVertex w a) (triangleVertex w b) ↔
      a ∈ w ∧ b ∈ w ∧ g ∉ w := by
  rw [← coloredRealCandidate_of_return w x (ne_nil_of_colorOddCount_pos hs) hx]
  exact coloredRealCandidate_mem_openSegment_iff w hs ha hb hg hab hag hbg

/-- An integral returning point lies in the interior of its own carry triangle
exactly when the word uses all three nonzero colours. -/
theorem return_mem_interior_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) :
    ((x.1 : ℝ), (x.2 : ℝ)) ∈ interior (carryTriangle w) ↔
      ∀ c : CarryColor, c ≠ .zero → c ∈ w := by
  rw [← coloredRealCandidate_of_return w x (ne_nil_of_colorOddCount_pos hs) hx]
  exact coloredRealCandidate_mem_interior_iff w hs

/-- An integral returning point lies on the frontier of its own carry triangle
exactly when some nonzero colour is missing from the word. -/
theorem return_mem_frontier_iff (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) :
    ((x.1 : ℝ), (x.2 : ℝ)) ∈ frontier (carryTriangle w) ↔
      ∃ c : CarryColor, c ≠ .zero ∧ c ∉ w := by
  rw [← coloredRealCandidate_of_return w x (ne_nil_of_colorOddCount_pos hs) hx]
  exact coloredRealCandidate_mem_frontier_iff w hs

#print axioms coloredRealCandidate_of_return
#print axioms return_mem_carryTriangle
#print axioms return_eq_vertex_iff
#print axioms return_mem_openSegment_iff
#print axioms return_mem_interior_iff
#print axioms return_mem_frontier_iff


/-! ### The manuscript sentence, literally: one / two / three colours -/

/-- The set of nonzero colours occurring in a word. -/
def colorsUsed (w : List CarryColor) : Finset CarryColor :=
  ({.one, .omega, .omegaSq} : Finset CarryColor).filter (fun c => c ∈ w)

theorem mem_colorsUsed_iff (w : List CarryColor) (c : CarryColor) :
    c ∈ colorsUsed w ↔ c ≠ .zero ∧ c ∈ w := by
  cases c <;> simp [colorsUsed]

theorem colorsUsed_card (w : List CarryColor) :
    (colorsUsed w).card =
      (if CarryColor.one ∈ w then 1 else 0) + (if CarryColor.omega ∈ w then 1 else 0) +
        (if CarryColor.omegaSq ∈ w then 1 else 0) := by
  by_cases h₁ : CarryColor.one ∈ w <;> by_cases h₂ : CarryColor.omega ∈ w <;>
    by_cases h₃ : CarryColor.omegaSq ∈ w <;>
    simp [colorsUsed, Finset.filter_insert, Finset.filter_singleton, h₁, h₂, h₃]

theorem colorsUsed_card_le (w : List CarryColor) : (colorsUsed w).card ≤ 3 := by
  rw [colorsUsed_card]
  split <;> split <;> split <;> norm_num

theorem colorsUsed_card_pos_iff (w : List CarryColor) :
    0 < (colorsUsed w).card ↔ 0 < colorOddCount w := by
  rw [colorOddCount_pos_iff, exists_nonzero_color_iff, colorsUsed_card]
  by_cases h₁ : CarryColor.one ∈ w <;> by_cases h₂ : CarryColor.omega ∈ w <;>
    by_cases h₃ : CarryColor.omegaSq ∈ w <;> simp [h₁, h₂, h₃]

/-- For distinct nonzero colours `a`, `b` there is a third nonzero colour. -/
private theorem exists_third_color {a b : CarryColor} (ha : a ≠ .zero) (hb : b ≠ .zero)
    (hab : a ≠ b) : ∃ g : CarryColor, g ≠ .zero ∧ a ≠ g ∧ b ≠ g := by
  cases a <;> cases b <;> simp_all
  · exact ⟨.omegaSq, by decide, by decide, by decide⟩
  · exact ⟨.omega, by decide, by decide, by decide⟩
  · exact ⟨.omegaSq, by decide, by decide, by decide⟩
  · exact ⟨.one, by decide, by decide, by decide⟩
  · exact ⟨.omega, by decide, by decide, by decide⟩
  · exact ⟨.one, by decide, by decide, by decide⟩

/-- Vertices use exactly one colour. -/
theorem coloredRealCandidate_vertex_iff_card (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (∃ c : CarryColor, c ≠ .zero ∧ coloredRealCandidate w = triangleVertex w c) ↔
      (colorsUsed w).card = 1 := by
  have hpos := (colorsUsed_card_pos_iff w).mpr hs
  rw [exists_nonzero_color_iff, coloredRealCandidate_eq_vertex_iff w hs (by decide),
    coloredRealCandidate_eq_vertex_iff w hs (by decide),
    coloredRealCandidate_eq_vertex_iff w hs (by decide)]
  simp only [forall_nonzero_color_iff]
  rw [colorsUsed_card] at hpos ⊢
  by_cases h₁ : CarryColor.one ∈ w <;> by_cases h₂ : CarryColor.omega ∈ w <;>
    by_cases h₃ : CarryColor.omegaSq ∈ w <;> simp [h₁, h₂, h₃] at hpos ⊢

/-- Relative interiors of edges use exactly two colours. -/
theorem coloredRealCandidate_openEdge_iff_card (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    (∃ a b : CarryColor, a ≠ .zero ∧ b ≠ .zero ∧ a ≠ b ∧
        coloredRealCandidate w ∈
          openSegment ℝ (triangleVertex w a) (triangleVertex w b)) ↔
      (colorsUsed w).card = 2 := by
  constructor
  · rintro ⟨a, b, ha, hb, hab, hmem⟩
    obtain ⟨g, hg, hag, hbg⟩ := exists_third_color ha hb hab
    obtain ⟨hma, hmb, hmg⟩ :=
      (coloredRealCandidate_mem_openSegment_iff w hs ha hb hg hab hag hbg).mp hmem
    rw [colorsUsed_card]
    cases a <;> cases b <;> cases g <;> simp_all
  · intro hcard
    rw [colorsUsed_card] at hcard
    by_cases h₁ : CarryColor.one ∈ w <;> by_cases h₂ : CarryColor.omega ∈ w <;>
      by_cases h₃ : CarryColor.omegaSq ∈ w <;> simp [h₁, h₂, h₃] at hcard
    · exact ⟨.one, .omega, by decide, by decide, by decide,
        (coloredRealCandidate_mem_openSegment_iff w hs (g := .omegaSq) (by decide)
          (by decide) (by decide) (by decide) (by decide) (by decide)).mpr ⟨h₁, h₂, h₃⟩⟩
    · exact ⟨.one, .omegaSq, by decide, by decide, by decide,
        (coloredRealCandidate_mem_openSegment_iff w hs (g := .omega) (by decide)
          (by decide) (by decide) (by decide) (by decide) (by decide)).mpr ⟨h₁, h₃, h₂⟩⟩
    · exact ⟨.omega, .omegaSq, by decide, by decide, by decide,
        (coloredRealCandidate_mem_openSegment_iff w hs (g := .one) (by decide)
          (by decide) (by decide) (by decide) (by decide) (by decide)).mpr ⟨h₂, h₃, h₁⟩⟩

/-- The interior uses all three colours. -/
theorem coloredRealCandidate_interior_iff_card (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    coloredRealCandidate w ∈ interior (carryTriangle w) ↔ (colorsUsed w).card = 3 := by
  rw [coloredRealCandidate_mem_interior_iff w hs, forall_nonzero_color_iff, colorsUsed_card]
  by_cases h₁ : CarryColor.one ∈ w <;> by_cases h₂ : CarryColor.omega ∈ w <;>
    by_cases h₃ : CarryColor.omegaSq ∈ w <;> simp [h₁, h₂, h₃]

#print axioms coloredRealCandidate_vertex_iff_card
#print axioms coloredRealCandidate_openEdge_iff_card
#print axioms coloredRealCandidate_interior_iff_card

/-! ### Geometric form of the last two sentences of manuscript thm:triangle -/

/-- If an integral returning point lies on the frontier of its own carry
triangle (a vertex or an edge), then `D ∣ H`. -/
theorem return_frontier_dvd (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x)
    (hf : ((x.1 : ℝ), (x.2 : ℝ)) ∈ frontier (carryTriangle w)) :
    colorDenom w ∣ colorWeightSum w := by
  obtain ⟨h₁, h₂⟩ := (colored_partition_return_iff w).mp ⟨x, hx⟩
  obtain ⟨c, hc, hn⟩ := (return_mem_frontier_iff w hs x hx).mp hf
  have hz := (colorMass_zero_iff c w).mpr hn
  refine colorPartition_boundary_dvd w h₁ h₂ ?_
  cases c
  · exact (hc rfl).elim
  · exact Or.inl hz
  · exact Or.inr (Or.inl hz)
  · exact Or.inr (Or.inr hz)

/-- An integral returning point on one of the three lines `ℝ`, `ℝω`, `ℝω²`
(in coordinates: `b = 0`, `a = 0`, `a = b`) is the corresponding vertex of its
own carry triangle. -/
theorem return_axis_eq_vertex (w : List CarryColor) (hs : 0 < colorOddCount w)
    (x : Point) (hx : coloredFollows w x x) :
    (x.2 = 0 → ((x.1 : ℝ), (x.2 : ℝ)) = triangleVertex w .one) ∧
    (x.1 = 0 → ((x.1 : ℝ), (x.2 : ℝ)) = triangleVertex w .omega) ∧
    (x.1 = x.2 → ((x.1 : ℝ), (x.2 : ℝ)) = triangleVertex w .omegaSq) := by
  obtain ⟨h₁, h₂, h₃⟩ := colored_return_axis_mass_zero w x hx
  have hcand := coloredRealCandidate_of_return w x (ne_nil_of_colorOddCount_pos hs) hx
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · obtain ⟨hb, hg⟩ := h₁ h
    rw [← hcand, coloredRealCandidate_eq_vertex_iff w hs (by decide),
      forall_nonzero_color_iff]
    exact ⟨fun hne => (hne rfl).elim, fun _ => (colorMass_zero_iff _ w).mp hb,
      fun _ => (colorMass_zero_iff _ w).mp hg⟩
  · obtain ⟨ha, hg⟩ := h₂ h
    rw [← hcand, coloredRealCandidate_eq_vertex_iff w hs (by decide),
      forall_nonzero_color_iff]
    exact ⟨fun _ => (colorMass_zero_iff _ w).mp ha, fun hne => (hne rfl).elim,
      fun _ => (colorMass_zero_iff _ w).mp hg⟩
  · obtain ⟨ha, hb⟩ := h₃ h
    rw [← hcand, coloredRealCandidate_eq_vertex_iff w hs (by decide),
      forall_nonzero_color_iff]
    exact ⟨fun _ => (colorMass_zero_iff _ w).mp ha,
      fun _ => (colorMass_zero_iff _ w).mp hb, fun hne => (hne rfl).elim⟩

#print axioms return_frontier_dvd
#print axioms return_axis_eq_vertex


/-! ### The degenerate case `s = 0`: why the hypothesis `0 < colorOddCount w` is kept

For `s = 0` (no nonzero colour) the three vertices coincide with the origin,
the carry triangle is a single point with empty interior, and the candidate
is that point. Membership (target 2) survives, but nondegeneracy (target 3)
and the open-edge criterion (target 5) fail. -/

theorem colorCarry_eq_zero_of_colorOddCount_eq_zero (w : List CarryColor)
    (h : colorOddCount w = 0) : colorWeightSum w = 0 ∧ colorCarry w = (0, 0) := by
  induction w with
  | nil => simp [colorWeightSum, colorCarry]
  | cons c w ih =>
    cases c <;> simp [colorOddCount] at h
    obtain ⟨h₁, h₂⟩ := ih h
    simp [colorWeightSum, colorCarry, colorCorrection, h₁, h₂]

theorem triangleVertex_of_colorOddCount_eq_zero (w : List CarryColor)
    (h : colorOddCount w = 0) (c : CarryColor) : triangleVertex w c = (0, 0) := by
  have hρ : triangleRatio w = 0 := by
    simp [triangleRatio, (colorCarry_eq_zero_of_colorOddCount_eq_zero w h).1]
  cases c <;> simp [triangleVertex, hρ]

theorem carryTriangle_of_colorOddCount_eq_zero (w : List CarryColor)
    (h : colorOddCount w = 0) : carryTriangle w = {((0 : ℝ), (0 : ℝ))} := by
  simp [carryTriangle, triangleVertex_of_colorOddCount_eq_zero w h]

theorem coloredRealCandidate_of_colorOddCount_eq_zero (w : List CarryColor)
    (h : colorOddCount w = 0) : coloredRealCandidate w = (0, 0) := by
  simp [coloredRealCandidate, (colorCarry_eq_zero_of_colorOddCount_eq_zero w h).2]

/-- Target 2 without any hypothesis: membership also holds in the degenerate
case, where the triangle is the single point `0`. -/
theorem coloredRealCandidate_mem_carryTriangle' (w : List CarryColor) :
    coloredRealCandidate w ∈ carryTriangle w := by
  rcases Nat.eq_zero_or_pos (colorOddCount w) with h | h
  · rw [carryTriangle_of_colorOddCount_eq_zero w h,
      coloredRealCandidate_of_colorOddCount_eq_zero w h]
    exact mem_singleton _
  · exact coloredRealCandidate_mem_carryTriangle w h

/-- The hypothesis `s > 0` is exactly nondegeneracy of the carry triangle. -/
theorem affineIndependent_triangleVertex_iff (w : List CarryColor) :
    AffineIndependent ℝ
      ![triangleVertex w .one, triangleVertex w .omega, triangleVertex w .omegaSq] ↔
      0 < colorOddCount w := by
  refine ⟨fun hind => ?_, affineIndependent_triangleVertex w⟩
  by_contra hn
  have h0 : colorOddCount w = 0 := by omega
  have hinj := hind.injective
  have he : (![triangleVertex w .one, triangleVertex w .omega,
      triangleVertex w .omegaSq] : Fin 3 → ℝ × ℝ) 0 =
      (![triangleVertex w .one, triangleVertex w .omega,
        triangleVertex w .omegaSq] : Fin 3 → ℝ × ℝ) 1 := by
    simp [triangleVertex_of_colorOddCount_eq_zero w h0]
  exact absurd (hinj he) (by decide)

/-- The carry triangle has nonempty interior exactly when `s > 0`. -/
theorem interior_carryTriangle_nonempty_iff (w : List CarryColor) :
    (interior (carryTriangle w)).Nonempty ↔ 0 < colorOddCount w := by
  constructor
  · rintro ⟨p, hp⟩
    by_contra hn
    have h0 : colorOddCount w = 0 := by omega
    rw [carryTriangle_of_colorOddCount_eq_zero w h0, interior_singleton] at hp
    exact hp
  · intro hs
    refine ⟨(0, 0), (mem_interior_carryTriangle_iff' w hs _).mpr ?_⟩
    norm_num

/-- The open-edge criterion (target 5) is false without `s > 0`: for `s = 0`
the candidate lies in every "open edge" although no nonzero colour occurs. -/
theorem openSegment_criterion_fails_of_colorOddCount_eq_zero (w : List CarryColor)
    (h : colorOddCount w = 0) (a b : CarryColor) :
    coloredRealCandidate w ∈ openSegment ℝ (triangleVertex w a) (triangleVertex w b) ∧
      ∀ c : CarryColor, c ≠ .zero → c ∉ w := by
  constructor
  · rw [triangleVertex_of_colorOddCount_eq_zero w h, triangleVertex_of_colorOddCount_eq_zero w h,
      coloredRealCandidate_of_colorOddCount_eq_zero w h, openSegment_same]
    exact mem_singleton _
  · intro c hc hm
    have hpos := (colorOddCount_pos_iff w).mpr ⟨c, hc, hm⟩
    omega

#print axioms coloredRealCandidate_mem_carryTriangle'
#print axioms affineIndependent_triangleVertex_iff
#print axioms interior_carryTriangle_nonempty_iff
#print axioms openSegment_criterion_fails_of_colorOddCount_eq_zero

/-! ## Transfer to the complex plane

The coordinate plane `ℝ × ℝ` is identified with `ℂ` by `(a, b) ↦ a + bω`,
`ω = -1/2 + (√3/2) i`. This is an `ℝ`-linear homeomorphism, so convex hulls,
open segments, topological interiors and frontiers correspond. -/

/-- The primitive cube root of unity `ω = e^{2πi/3}`. -/
noncomputable def eisOmega : ℂ := ⟨-1 / 2, Real.sqrt 3 / 2⟩

theorem eisOmega_sq : eisOmega ^ 2 = -1 - eisOmega := by
  have h3 : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)
  apply Complex.ext
  · simp [pow_two, eisOmega]
    nlinarith
  · simp [pow_two, eisOmega]
    ring

theorem eisOmega_cube : eisOmega ^ 3 = 1 := by
  have h := eisOmega_sq
  calc eisOmega ^ 3 = eisOmega ^ 2 * eisOmega := by ring
    _ = (-1 - eisOmega) * eisOmega := by rw [h]
    _ = -eisOmega - eisOmega ^ 2 := by ring
    _ = 1 := by rw [h]; ring

theorem eisOmega_ne_one : eisOmega ≠ 1 := by
  intro h
  have := congrArg Complex.re h
  norm_num [eisOmega] at this

/-- The coordinate map `(a, b) ↦ a + bω` as an `ℝ`-linear equivalence. -/
noncomputable def eisPlane : (ℝ × ℝ) ≃ₗ[ℝ] ℂ where
  toFun p := (p.1 : ℂ) + (p.2 : ℂ) * eisOmega
  map_add' p q := by
    simp only [Prod.fst_add, Prod.snd_add, Complex.ofReal_add]
    ring
  map_smul' t p := by
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.ofReal_mul,
      RingHom.id_apply, Complex.real_smul]
    ring
  invFun z := (z.re + z.im / Real.sqrt 3, 2 * z.im / Real.sqrt 3)
  left_inv p := by
    have h3 : Real.sqrt 3 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
    refine Prod.ext ?_ ?_ <;> simp [eisOmega] <;> field_simp
    ring
  right_inv z := by
    have h3 : Real.sqrt 3 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
    apply Complex.ext <;> simp [eisOmega] <;> field_simp
    ring

theorem eisPlane_apply (p : ℝ × ℝ) :
    eisPlane p = (p.1 : ℂ) + (p.2 : ℂ) * eisOmega := rfl

/-- The coordinate map as a homeomorphism (linear maps on finite-dimensional
real spaces are continuous). -/
noncomputable def eisPlaneHomeo : (ℝ × ℝ) ≃ₜ ℂ :=
  eisPlane.toContinuousLinearEquiv.toHomeomorph

theorem eisPlaneHomeo_apply (p : ℝ × ℝ) : eisPlaneHomeo p = eisPlane p := rfl

theorem eisPlane_mem_interior_image_iff (S : Set (ℝ × ℝ)) (p : ℝ × ℝ) :
    eisPlane p ∈ interior (eisPlane '' S) ↔ p ∈ interior S := by
  have h := eisPlaneHomeo.image_interior S
  change eisPlaneHomeo p ∈ interior (eisPlaneHomeo '' S) ↔ _
  rw [← h]
  exact eisPlaneHomeo.injective.mem_set_image

theorem eisPlane_mem_frontier_image_iff (S : Set (ℝ × ℝ)) (p : ℝ × ℝ) :
    eisPlane p ∈ frontier (eisPlane '' S) ↔ p ∈ frontier S := by
  have h := eisPlaneHomeo.image_frontier S
  change eisPlaneHomeo p ∈ frontier (eisPlaneHomeo '' S) ↔ _
  rw [← h]
  exact eisPlaneHomeo.injective.mem_set_image

theorem eisPlane_mem_openSegment_iff (x y p : ℝ × ℝ) :
    eisPlane p ∈ openSegment ℝ (eisPlane x) (eisPlane y) ↔ p ∈ openSegment ℝ x y := by
  have h := image_openSegment ℝ (eisPlane : (ℝ × ℝ) →ₗ[ℝ] ℂ).toAffineMap x y
  simp only [LinearMap.coe_toAffineMap, LinearEquiv.coe_coe] at h
  rw [← h]
  exact eisPlane.injective.mem_set_image

/-- The vertices `H/D`, `(H/D)ω`, `(H/D)ω²` of the manuscript, in `ℂ`. -/
noncomputable def complexTriangleVertex (w : List CarryColor) : CarryColor → ℂ
  | .one => (triangleRatio w : ℂ)
  | .omega => (triangleRatio w : ℂ) * eisOmega
  | .omegaSq => (triangleRatio w : ℂ) * eisOmega ^ 2
  | .zero => 0

/-- The carry triangle `Δ_w = conv{H/D, (H/D)ω, (H/D)ω²}` of the manuscript, in `ℂ`. -/
noncomputable def complexCarryTriangle (w : List CarryColor) : Set ℂ :=
  convexHull ℝ {complexTriangleVertex w .one, complexTriangleVertex w .omega,
    complexTriangleVertex w .omegaSq}

/-- The closing candidate `z = C/D = ((A-G) + (B-G)ω)/D` of the manuscript, in `ℂ`. -/
noncomputable def coloredComplexCandidate (w : List CarryColor) : ℂ :=
  (((colorCarry w).1 : ℂ) + ((colorCarry w).2 : ℂ) * eisOmega) / (colorDenom w : ℂ)

theorem eisPlane_triangleVertex (w : List CarryColor) (c : CarryColor) :
    eisPlane (triangleVertex w c) = complexTriangleVertex w c := by
  cases c <;> simp [eisPlane_apply, triangleVertex, complexTriangleVertex, eisOmega_sq]
  ring

theorem eisPlane_coloredRealCandidate (w : List CarryColor) :
    eisPlane (coloredRealCandidate w) = coloredComplexCandidate w := by
  simp only [eisPlane_apply, coloredRealCandidate, coloredComplexCandidate]
  push_cast
  ring

theorem eisPlane_image_carryTriangle (w : List CarryColor) :
    eisPlane '' carryTriangle w = complexCarryTriangle w := by
  have h := LinearMap.image_convexHull (eisPlane : (ℝ × ℝ) →ₗ[ℝ] ℂ)
    {triangleVertex w .one, triangleVertex w .omega, triangleVertex w .omegaSq}
  simp only [LinearEquiv.coe_coe, image_insert_eq, image_singleton,
    eisPlane_triangleVertex] at h
  exact h

/-- Membership in `ℂ` (no hypothesis needed). -/
theorem coloredComplexCandidate_mem_complexCarryTriangle (w : List CarryColor) :
    coloredComplexCandidate w ∈ complexCarryTriangle w := by
  rw [← eisPlane_coloredRealCandidate, ← eisPlane_image_carryTriangle]
  exact mem_image_of_mem _ (coloredRealCandidate_mem_carryTriangle' w)

/-- Nondegeneracy in `ℂ`. -/
theorem affineIndependent_complexTriangleVertex (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    AffineIndependent ℝ ![complexTriangleVertex w .one, complexTriangleVertex w .omega,
      complexTriangleVertex w .omegaSq] := by
  have h := (affineIndependent_triangleVertex w hs).map'
    (eisPlane : (ℝ × ℝ) →ₗ[ℝ] ℂ).toAffineMap eisPlane.injective
  have he : (⇑(eisPlane : (ℝ × ℝ) →ₗ[ℝ] ℂ).toAffineMap ∘
      ![triangleVertex w .one, triangleVertex w .omega, triangleVertex w .omegaSq]) =
      ![complexTriangleVertex w .one, complexTriangleVertex w .omega,
        complexTriangleVertex w .omegaSq] := by
    funext i
    fin_cases i <;> simp [eisPlane_triangleVertex]
  rw [he] at h
  exact h

/-- Vertex criterion in `ℂ`. -/
theorem coloredComplexCandidate_eq_vertex_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) {c : CarryColor} (hc : c ≠ .zero) :
    coloredComplexCandidate w = complexTriangleVertex w c ↔
      c ∈ w ∧ ∀ d : CarryColor, d ≠ .zero → d ≠ c → d ∉ w := by
  rw [← coloredRealCandidate_eq_vertex_iff' w hs hc, ← eisPlane_coloredRealCandidate,
    ← eisPlane_triangleVertex]
  exact eisPlane.injective.eq_iff

/-- Open-edge criterion in `ℂ`. -/
theorem coloredComplexCandidate_mem_openSegment_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) {a b g : CarryColor}
    (ha : a ≠ .zero) (hb : b ≠ .zero) (hg : g ≠ .zero)
    (hab : a ≠ b) (hag : a ≠ g) (hbg : b ≠ g) :
    coloredComplexCandidate w ∈
        openSegment ℝ (complexTriangleVertex w a) (complexTriangleVertex w b) ↔
      a ∈ w ∧ b ∈ w ∧ g ∉ w := by
  rw [← coloredRealCandidate_mem_openSegment_iff w hs ha hb hg hab hag hbg,
    ← eisPlane_coloredRealCandidate, ← eisPlane_triangleVertex, ← eisPlane_triangleVertex]
  exact eisPlane_mem_openSegment_iff _ _ _

/-- Interior criterion in `ℂ` (Euclidean topology). -/
theorem coloredComplexCandidate_mem_interior_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    coloredComplexCandidate w ∈ interior (complexCarryTriangle w) ↔
      ∀ c : CarryColor, c ≠ .zero → c ∈ w := by
  rw [← coloredRealCandidate_mem_interior_iff w hs, ← eisPlane_coloredRealCandidate,
    ← eisPlane_image_carryTriangle]
  exact eisPlane_mem_interior_image_iff _ _

/-- Frontier criterion in `ℂ`. -/
theorem coloredComplexCandidate_mem_frontier_iff (w : List CarryColor)
    (hs : 0 < colorOddCount w) :
    coloredComplexCandidate w ∈ frontier (complexCarryTriangle w) ↔
      ∃ c : CarryColor, c ≠ .zero ∧ c ∉ w := by
  rw [← coloredRealCandidate_mem_frontier_iff w hs, ← eisPlane_coloredRealCandidate,
    ← eisPlane_image_carryTriangle]
  exact eisPlane_mem_frontier_image_iff _ _

/-- An integral returning point `a + bω` of a nonempty word is the complex candidate. -/
theorem coloredComplexCandidate_of_return (w : List CarryColor) (x : Point)
    (hw : w ≠ []) (hx : coloredFollows w x x) :
    coloredComplexCandidate w = (x.1 : ℂ) + (x.2 : ℂ) * eisOmega := by
  rw [← eisPlane_coloredRealCandidate, coloredRealCandidate_of_return w x hw hx,
    eisPlane_apply]
  push_cast
  rfl

#print axioms eisOmega_sq
#print axioms eisOmega_cube
#print axioms eisPlane_image_carryTriangle
#print axioms eisPlane_coloredRealCandidate
#print axioms coloredComplexCandidate_mem_complexCarryTriangle
#print axioms affineIndependent_complexTriangleVertex
#print axioms coloredComplexCandidate_eq_vertex_iff
#print axioms coloredComplexCandidate_mem_openSegment_iff
#print axioms coloredComplexCandidate_mem_interior_iff
#print axioms coloredComplexCandidate_mem_frontier_iff
#print axioms coloredComplexCandidate_of_return

/-! ## Sanity checks of the definitions on explicit words

These examples evaluate the definitions directly; they guard against a
vacuous or mis-oriented formalization. -/

/-- The word `[one, omega]`: `D = 2² - 3² = -5`, `H = 5`, `C = 3 + 2ω`. -/
example : colorDenom [.one, .omega] = -5 ∧ colorWeightSum [.one, .omega] = 5 ∧
    colorCarry [.one, .omega] = (3, 2) := by decide

example : triangleRatio [.one, .omega] = -1 := by
  have h : colorDenom [.one, .omega] = -5 ∧ colorWeightSum [.one, .omega] = 5 := by decide
  rw [triangleRatio, h.1, h.2]
  norm_num

example : coloredRealCandidate [.one, .omega] = (-3 / 5, -2 / 5) := by
  have h : colorDenom [.one, .omega] = -5 ∧ colorCarry [.one, .omega] = (3, 2) := by decide
  rw [coloredRealCandidate, h.1, h.2]
  norm_num

/-- The classical fixed point `-1` of `x ↦ (3x+1)/2` follows the word `[one]`
and is the vertex `one` of its own carry triangle (here `D = -1`, `H = 1`). -/
example : (((-1 : ℤ) : ℝ), ((0 : ℤ) : ℝ)) = triangleVertex [.one] .one := by
  have hstep : step (-1, 0) = (-1, 0) := by decide
  have hx : coloredFollows [.one] (-1, 0) (-1, 0) := ⟨by decide, hstep⟩
  refine (return_eq_vertex_iff [.one] (by decide) (-1, 0) hx (by decide)).mpr
    ⟨by decide, ?_⟩
  intro d _ hdc hm
  exact hdc (List.mem_singleton.mp hm)

end ColoredCarry
