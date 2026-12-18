import ColoredCarry.Entropy

/-!
# Symbolic symmetry obstruction: expanding line and complementary product

The first theorem describes the invariant line a+b=-1. The second proves
that two scalar orbits with complementary parity cannot both escape
when represented using fixed odd denominators. Together with the
four-symbol coding theorem, these are the discrete core of the
rationality-preserving relabeling classification in the manuscript.

No p-adic analytic or Hausdorff dimension API is assumed in this file.
-/

namespace ColoredCarry

/-- The expanding rational-base map on one coordinate of a+b=-1. -/
def U (a : ℤ) : ℤ := (3*a+a%2)/2

theorem expanding_line_step (a : ℤ) :
    step (a,-1-a) = (U a,-1-U a) := by
  rcases Int.emod_two_eq_zero_or_one a with ha | ha
  · have hb : (-1-a) % 2 = 1 := by omega
    apply Prod.ext <;> simp [step,U,ha,hb]
    omega
  · have hb : (-1-a) % 2 = 0 := by omega
    apply Prod.ext <;> simp [step,U,ha,hb]
    omega

theorem U_increases {a : ℤ} (ha : 0 < a) : a < U a := by
  unfold U
  have h := Int.emod_two_eq_zero_or_one a
  omega

def UOrbit (a : ℤ) : ℕ → ℤ
  | 0 => a
  | n+1 => U (UOrbit a n)

theorem UOrbit_pos {a : ℤ} (ha : 0 < a) (n : ℕ) : 0 < UOrbit a n := by
  induction n with
  | zero => exact ha
  | succ n ih => exact lt_trans ih (U_increases ih)

theorem UOrbit_strictMono {a : ℤ} (ha : 0 < a) : StrictMono (UOrbit a) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact U_increases (UOrbit_pos ha n)

theorem line_orbit (a : ℤ) (n : ℕ) :
    orbit (a,-1-a) n = (UOrbit a n,-1-UOrbit a n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [orbit,ih,expanding_line_step,UOrbit]

theorem expanding_line_not_periodic {a : ℤ} (ha : 0 < a) :
    ¬ EventuallyPeriodic (a,-1-a) := by
  rintro ⟨i,j,hij,he⟩
  rw [line_orbit,line_orbit] at he
  have h := congrArg Prod.fst he
  exact (ne_of_lt ((UOrbit_strictMono ha) hij)) h

/-- Multiplying the shortened scalar map by an odd common denominator q.
When q is odd, n/q has the parity of n. -/
def scalarStep (q n : ℤ) : ℤ :=
  if n % 2 = 0 then n/2 else (3*n+q)/2

def scalarOrbit (q n : ℤ) : ℕ → ℤ
  | 0 => n
  | k+1 => scalarStep q (scalarOrbit q n k)

def ScalarEventuallyPeriodic (q n : ℤ) : Prop :=
  ∃ i j : ℕ, i < j ∧ scalarOrbit q n i = scalarOrbit q n j

theorem even_height {q n : ℤ} (hn : n % 2 = 0) :
    2 * (scalarStep q n).natAbs = n.natAbs := by
  have h : 2 * scalarStep q n = n := by
    simp [scalarStep,hn]; omega
  have he := congrArg Int.natAbs h
  simpa [Int.natAbs_mul] using he

theorem odd_height {q n : ℤ} (hq : q % 2 = 1) (hn : n % 2 = 1) :
    2 * (scalarStep q n).natAbs ≤ 3*n.natAbs+q.natAbs := by
  have h : 2 * scalarStep q n = 3*n+q := by
    simp [scalarStep,hn]; omega
  calc
    2*(scalarStep q n).natAbs = (2*scalarStep q n).natAbs := by
      rw [Int.natAbs_mul]; rfl
    _ = (3*n+q).natAbs := by rw [h]
    _ ≤ (3*n).natAbs+q.natAbs := Int.natAbs_add_le _ _
    _ = 3*n.natAbs+q.natAbs := by rw [Int.natAbs_mul]; rfl

/-- If exactly one branch is odd and both magnitudes exceed the
odd denominator thresholds, the product of numerator heights drops. -/
theorem product_drop_of_odd_even {X Y X' Y' Q : ℕ}
    (hx : Q < X) (hy : 0 < Y)
    (hodd : 2*X' ≤ 3*X+Q) (heven : 2*Y' = Y) :
    X'*Y' < X*Y := by
  have h1 : 2*X' < 4*X := by omega
  have h2 : 4*(X'*Y') < 4*(X*Y) := by
    calc
      4*(X'*Y') = (2*X')*(2*Y') := by ring
      _ = (2*X')*Y := by rw [heven]
      _ < (4*X)*Y := Nat.mul_lt_mul_of_pos_right h1 hy
      _ = 4*(X*Y) := by ring
  omega

theorem complementary_product_drop {q r x y : ℤ}
    (hq : q % 2 = 1) (hr : r % 2 = 1)
    (hpar : x % 2 ≠ y % 2)
    (hx : q.natAbs < x.natAbs) (hy : r.natAbs < y.natAbs) :
    (scalarStep q x).natAbs * (scalarStep r y).natAbs < x.natAbs*y.natAbs := by
  rcases Int.emod_two_eq_zero_or_one x with hxe | hxo
  · have hyo : y % 2 = 1 := by
      have h := Int.emod_two_eq_zero_or_one y
      omega
    have hd := product_drop_of_odd_even hy (by omega : 0 < x.natAbs)
      (odd_height hr hyo) (even_height (q := q) hxe)
    simpa [Nat.mul_comm] using hd
  · have hye : y % 2 = 0 := by
      have h := Int.emod_two_eq_zero_or_one y
      omega
    exact product_drop_of_odd_even hx (by omega : 0 < y.natAbs)
      (odd_height hq hxo) (even_height (q := r) hye)

theorem finite_scalar_box (K : ℕ) : {x : ℤ | x.natAbs ≤ K}.Finite := by
  apply (Set.finite_Icc (-(K : ℤ)) (K : ℤ)).subset
  intro x hx
  change x.natAbs ≤ K at hx
  change -(K : ℤ) ≤ x ∧ x ≤ (K : ℤ)
  rcases Int.natAbs_eq x with h | h <;> omega

theorem scalar_escape {q x : ℤ} (h : ¬ ScalarEventuallyPeriodic q x)
    (K : ℕ) : ∃ N : ℕ, ∀ n : ℕ, N ≤ n → K < (scalarOrbit q x n).natAbs := by
  have hinj : Function.Injective (scalarOrbit q x) := by
    intro i j he
    rcases lt_trichotomy i j with hij | hij | hij
    · exact False.elim (h ⟨i,j,hij,he⟩)
    · exact hij
    · exact False.elim (h ⟨j,i,hij,he.symm⟩)
  have hf : ((scalarOrbit q x) ⁻¹' {v : ℤ | v.natAbs ≤ K}).Finite :=
    Set.Finite.preimage hinj.injOn (finite_scalar_box K)
  obtain ⟨N,hN⟩ := hf.bddAbove
  refine ⟨N+1,?_⟩
  intro n hn
  by_contra hh
  have hmem : n ∈ (scalarOrbit q x) ⁻¹' {v : ℤ | v.natAbs ≤ K} := by
    change (scalarOrbit q x n).natAbs ≤ K
    omega
  have hle := hN hmem
  omega

/-- Two fixed-odd-denominator scalar orbits with complementary parity
cannot both be nonperiodic. This proof is purely discrete. -/
theorem complementary_one_periodic {q r x y : ℤ}
    (hq : q % 2 = 1) (hr : r % 2 = 1)
    (hpar : ∀ n : ℕ, scalarOrbit q x n % 2 ≠ scalarOrbit r y n % 2) :
    ScalarEventuallyPeriodic q x ∨ ScalarEventuallyPeriodic r y := by
  classical
  by_contra h
  have hx : ¬ ScalarEventuallyPeriodic q x := fun hx => h (Or.inl hx)
  have hy : ¬ ScalarEventuallyPeriodic r y := fun hy => h (Or.inr hy)
  obtain ⟨Nx,hNx⟩ := scalar_escape hx q.natAbs
  obtain ⟨Ny,hNy⟩ := scalar_escape hy r.natAbs
  let N := max Nx Ny
  let P : ℕ → ℕ := fun t =>
    (scalarOrbit q x (N+t)).natAbs * (scalarOrbit r y (N+t)).natAbs
  have hd : ∀ t, P (t+1) < P t := by
    intro t
    have hx' := hNx (N+t) (by dsimp [N]; omega)
    have hy' := hNy (N+t) (by dsimp [N]; omega)
    have he := complementary_product_drop hq hr (hpar (N+t)) hx' hy'
    exact he
  have hb : ∀ t, P t+t ≤ P 0 := by
    intro t
    induction t with
    | zero => simp
    | succ t ih =>
      have he := hd t
      omega
  have he := hb (P 0+1)
  omega

#print axioms expanding_line_not_periodic
#print axioms complementary_one_periodic


/-! Two-color scalar projection, after the rotation in manuscript
Corollary cor:projection has selected the colors one and omega.
Rotation equivariance and the arbitrary-color-pair wrapper are separate. -/

/-- The sum coordinate follows the scalar map and its parity is the
zero/nonzero color bit, provided the third nonzero color is absent. -/
theorem twoColor_step_projection (z : Point) (h : colorOf z ≠ .omegaSq) :
    scalarStep 1 (z.1+z.2) = (step z).1+(step z).2 ∧
      (z.1+z.2)%2 = (if colorOf z = .zero then 0 else 1) := by
  rcases z with ⟨a,b⟩
  have ha01 := Int.emod_two_eq_zero_or_one a
  have hb01 := Int.emod_two_eq_zero_or_one b
  by_cases ha : a%2=0 <;> by_cases hb : b%2=0
  · have hs : (a+b)%2=0 := by omega
    simp [colorOf,step,scalarStep,ha,hb,hs] <;> omega
  · have hs : (a+b)%2=1 := by omega
    simp [colorOf,step,scalarStep,ha,hb,hs] <;> omega
  · have hs : (a+b)%2=1 := by omega
    simp [colorOf,step,scalarStep,ha,hb,hs] <;> omega
  · exact False.elim (h (by simp [colorOf,ha,hb]))

theorem twoColor_step_positive (z : Point) (h : colorOf z ≠ .omegaSq)
    (hp : 0 < z.1 ∧ 0 < z.2) :
    0 < (step z).1 ∧ 0 < (step z).2 := by
  rcases z with ⟨a,b⟩
  obtain ⟨ha',hb'⟩ := hp
  change 0 < a at ha'
  change 0 < b at hb'
  by_cases ha : a%2=0 <;> by_cases hb : b%2=0
  · simp [step,ha,hb] <;> omega
  · simp [step,ha,hb] <;> omega
  · simp [step,ha,hb] <;> omega
  · exact False.elim (h (by simp [colorOf,ha,hb]))

/-- This predicate records every scalar parity bit, not only the endpoint. -/
def scalarColorFollows : List CarryColor → ℤ → ℤ → Prop
  | [], a, b => a = b
  | c::w, a, b =>
      a%2 = (if c = .zero then 0 else 1) ∧
        scalarColorFollows w (scalarStep 1 a) b

theorem twoColor_follows_projection (w : List CarryColor) (x y : Point)
    (h : coloredFollows w x y) (hn : CarryColor.omegaSq ∉ w) :
    scalarColorFollows w (x.1+x.2) (y.1+y.2) := by
  induction w generalizing x with
  | nil =>
    change x = y at h
    subst x
    rfl
  | cons c w ih =>
    have hc : colorOf x = c := h.1
    have hnc : colorOf x ≠ .omegaSq := by
      intro he
      have he' : c = .omegaSq := hc.symm.trans he
      exact hn (by simp [he'])
    have ht : CarryColor.omegaSq ∉ w := fun hm => hn (by simp [hm])
    have hs := twoColor_step_projection x hnc
    refine ⟨?_,?_⟩
    · simpa only [hc] using hs.2
    · rw [hs.1]
      exact ih (step x) h.2 ht

private theorem twoColor_scalar_shift (a : ℤ) (n : ℕ) :
    scalarOrbit 1 (scalarStep 1 a) n = scalarOrbit 1 a (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg (scalarStep 1) ih

theorem scalarColorFollows_endpoint (w : List CarryColor) (a b : ℤ)
    (h : scalarColorFollows w a b) : scalarOrbit 1 a w.length = b := by
  induction w generalizing a with
  | nil => exact h
  | cons c w ih =>
    rw [List.length_cons, ← twoColor_scalar_shift]
    exact ih (scalarStep 1 a) h.2

/-- At every input and at the terminal state of a positive split
following the two-color word, the projected scalar value exceeds one. -/
theorem twoColor_follows_lower (w : List CarryColor) (x y : Point)
    (h : coloredFollows w x y) (hn : CarryColor.omegaSq ∉ w)
    (hp : 0 < x.1 ∧ 0 < x.2) (i : ℕ) (hi : i ≤ w.length) :
    1 < scalarOrbit 1 (x.1+x.2) i := by
  induction w generalizing x i with
  | nil =>
    have hi' : i = 0 := by simpa using hi
    subst i
    change 1 < x.1+x.2
    omega
  | cons c w ih =>
    cases i with
    | zero =>
      change 1 < x.1+x.2
      omega
    | succ i =>
      have hc : colorOf x = c := h.1
      have hnc : colorOf x ≠ .omegaSq := by
        intro he
        have he' : c = .omegaSq := hc.symm.trans he
        exact hn (by simp [he'])
      have ht : CarryColor.omegaSq ∉ w := fun hm => hn (by simp [hm])
      have hs := twoColor_step_projection x hnc
      have hp' := twoColor_step_positive x hnc hp
      rw [← twoColor_scalar_shift,hs.1]
      exact ih (step x) h.2 ht hp' i (by simpa using hi)

/-- Projection of an actual return with no third color, including the
signed case. The cleared equality gives the projected value H/D
whenever the word is nonempty (so D is nonzero). -/
theorem twoColor_return_projection (w : List CarryColor) (x : Point)
    (h : coloredFollows w x x) (hn : CarryColor.omegaSq ∉ w) :
    scalarColorFollows w (x.1+x.2) (x.1+x.2) ∧
      scalarOrbit 1 (x.1+x.2) w.length = x.1+x.2 ∧
      colorDenom w*(x.1+x.2) = colorWeightSum w := by
  have hs := twoColor_follows_projection w x x h hn
  refine ⟨hs,scalarColorFollows_endpoint w _ _ hs,?_⟩
  have hg := (colorMass_zero_iff .omegaSq w).mpr hn
  obtain ⟨ha,hb⟩ := (colored_return_iff w x).mp h
  rw [(colorCarry_partition w).1,hg,sub_zero] at ha
  rw [(colorCarry_partition w).2,hg,sub_zero] at hb
  rw [mul_add,ha,hb,← colorMass_total,hg,add_zero]

/-- Both colors occur, and D is positive: the projected scalar return
is positive and cannot be the trivial 1,2 cycle, since it avoids 1
at every index of the returning word. -/
theorem twoColor_positive_return_nontrivial (w : List CarryColor) (x : Point)
    (h : coloredFollows w x x) (hn : CarryColor.omegaSq ∉ w)
    (ha : CarryColor.one ∈ w) (hb : CarryColor.omega ∈ w)
    (hD : 0 < colorDenom w) (i : ℕ) (hi : i ≤ w.length) :
    1 < scalarOrbit 1 (x.1+x.2) i := by
  have hg := (colorMass_zero_iff .omegaSq w).mpr hn
  obtain ⟨he₁,he₂⟩ := (colored_return_iff w x).mp h
  rw [(colorCarry_partition w).1,hg,sub_zero] at he₁
  rw [(colorCarry_partition w).2,hg,sub_zero] at he₂
  have hA : 0 < colorMass .one w := by
    have h₁ := colorMass_nonneg .one w
    have h₂ : colorMass .one w ≠ 0 := fun hz =>
      (colorMass_zero_iff .one w).mp hz ha
    omega
  have hB : 0 < colorMass .omega w := by
    have h₁ := colorMass_nonneg .omega w
    have h₂ : colorMass .omega w ≠ 0 := fun hz =>
      (colorMass_zero_iff .omega w).mp hz hb
    omega
  have hx₁ : 0 < x.1 := by
    by_contra hh
    have hle := mul_nonpos_of_nonneg_of_nonpos hD.le (le_of_not_gt hh)
    omega
  have hx₂ : 0 < x.2 := by
    by_contra hh
    have hle := mul_nonpos_of_nonneg_of_nonpos hD.le (le_of_not_gt hh)
    omega
  exact twoColor_follows_lower w x x h hn ⟨hx₁,hx₂⟩ i hi

#print axioms twoColor_step_projection
#print axioms twoColor_step_positive
#print axioms twoColor_follows_projection
#print axioms scalarColorFollows_endpoint
#print axioms twoColor_follows_lower
#print axioms twoColor_return_projection
#print axioms twoColor_positive_return_nontrivial


/-! Rotation by omega in the integer basis (1, omega).
This transports the exact colored branch and word equations without
using an analytic representation of Eisenstein integers. -/

def carryRotatePoint (z : Point) : Point := (-z.2,z.1-z.2)

def carryRotateColor : CarryColor → CarryColor
  | .zero => .zero
  | .one => .omega
  | .omega => .omegaSq
  | .omegaSq => .one

theorem carryRotate_point_cube (z : Point) :
    carryRotatePoint (carryRotatePoint (carryRotatePoint z)) = z := by
  rcases z with ⟨a,b⟩
  apply Prod.ext <;> simp [carryRotatePoint] <;> omega

theorem carryRotate_branch (c : CarryColor) (x y : Point)
    (h : colorOf x = c ∧ step x = y) :
    colorOf (carryRotatePoint x) = carryRotateColor c ∧
      step (carryRotatePoint x) = carryRotatePoint y := by
  have he := (colored_branch_iff c x y).mpr h
  apply (colored_branch_iff (carryRotateColor c)
    (carryRotatePoint x) (carryRotatePoint y)).mp
  rcases x with ⟨a,b⟩
  rcases y with ⟨u,v⟩
  obtain ⟨h₁,h₂⟩ := he
  cases c <;> constructor <;>
    simp [carryRotatePoint,carryRotateColor,colorMul,colorCorrection] at h₁ h₂ ⊢ <;>
    omega

theorem carryRotate_step (x : Point) :
    step (carryRotatePoint x) = carryRotatePoint (step x) :=
  (carryRotate_branch (colorOf x) x (step x) ⟨rfl,rfl⟩).2

theorem carryRotate_follows (w : List CarryColor) (x y : Point)
    (h : coloredFollows w x y) :
    coloredFollows (w.map carryRotateColor) (carryRotatePoint x) (carryRotatePoint y) := by
  induction w generalizing x with
  | nil =>
    change x = y at h
    exact congrArg carryRotatePoint h
  | cons c w ih =>
    have hr := carryRotate_branch c x (step x) ⟨h.1,rfl⟩
    change colorOf (carryRotatePoint x) = carryRotateColor c ∧
      coloredFollows (w.map carryRotateColor) (step (carryRotatePoint x)) (carryRotatePoint y)
    refine ⟨hr.1,?_⟩
    rw [hr.2]
    exact ih (step x) h.2

theorem carryRotate_scale (w : List CarryColor) :
    colorScale (w.map carryRotateColor) = colorScale w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    cases c <;> simp [List.map_cons,carryRotateColor,colorScale,colorMul,ih]

theorem carryRotate_denom (w : List CarryColor) :
    colorDenom (w.map carryRotateColor) = colorDenom w := by
  simp [colorDenom,carryRotate_scale]

theorem carryRotate_weight (w : List CarryColor) :
    colorWeightSum (w.map carryRotateColor) = colorWeightSum w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    cases c <;> simp [List.map_cons,carryRotateColor,colorWeightSum,carryRotate_scale,ih]

#print axioms carryRotate_point_cube
#print axioms carryRotate_branch
#print axioms carryRotate_step
#print axioms carryRotate_follows
#print axioms carryRotate_scale
#print axioms carryRotate_denom
#print axioms carryRotate_weight


/-! Complete arbitrary-two-color projection (manuscript cor:projection).
The projection is an existential integer scalar return, with the original
ordered binary itinerary, not a claim of equal primitive periods. -/

theorem carryRotate_color_injective : Function.Injective carryRotateColor := by
  intro a b h
  cases a <;> cases b <;> simp_all [carryRotateColor]

theorem carryRotate_mem (c : CarryColor) (w : List CarryColor) :
    carryRotateColor c ∈ w.map carryRotateColor ↔ c ∈ w := by
  constructor
  · intro h
    obtain ⟨d,hd,he⟩ := List.mem_map.mp h
    have hdc : d = c := carryRotate_color_injective he
    simpa only [hdc] using hd
  · intro h
    exact List.mem_map.mpr ⟨c,h,rfl⟩

theorem scalarColorFollows_rotate_iff (w : List CarryColor) (a b : ℤ) :
    scalarColorFollows (w.map carryRotateColor) a b ↔ scalarColorFollows w a b := by
  induction w generalizing a with
  | nil => rfl
  | cons c w ih =>
    cases c <;> simp [scalarColorFollows,carryRotateColor,ih]

/-- Exactly two of the three nonzero colors occur. In each case rotation
gives the normalized pair. The projected scalar return follows the
original binary itinerary and has cleared value D*m=H. If D>0, it avoids
the trivial positive cycle throughout the returning block. -/
theorem twoColor_return_projection_any (w : List CarryColor) (x : Point)
    (h : coloredFollows w x x)
    (ht : (CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∉ w) ∨
      (CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.one ∉ w) ∨
      (CarryColor.omegaSq ∈ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∉ w)) :
    ∃ m : ℤ, scalarColorFollows w m m ∧ scalarOrbit 1 m w.length = m ∧
      colorDenom w*m = colorWeightSum w ∧
      (0 < colorDenom w → ∀ i ≤ w.length, 1 < scalarOrbit 1 m i) := by
  have finish (v : List CarryColor) (z : Point) (hz : coloredFollows v z z)
      (ha : CarryColor.one ∈ v) (hb : CarryColor.omega ∈ v)
      (hc : CarryColor.omegaSq ∉ v) :
      ∃ m : ℤ, scalarColorFollows v m m ∧ scalarOrbit 1 m v.length = m ∧
        colorDenom v*m = colorWeightSum v ∧
        (0 < colorDenom v → ∀ i ≤ v.length, 1 < scalarOrbit 1 m i) := by
    obtain ⟨hp,hr,he⟩ := twoColor_return_projection v z hz hc
    exact ⟨z.1+z.2,hp,hr,he,fun hD i hi =>
      twoColor_positive_return_nontrivial v z hz hc ha hb hD i hi⟩
  rcases ht with ⟨ha,hb,hc⟩ | ⟨ha,hb,hc⟩ | ⟨ha,hb,hc⟩
  · exact finish w x h ha hb hc
  · let v := w.map carryRotateColor
    have hv := carryRotate_follows w x x h
    have hR := carryRotate_follows v (carryRotatePoint x) (carryRotatePoint x) hv
    have h1 : CarryColor.one ∈ v.map carryRotateColor :=
      (carryRotate_mem .omegaSq v).mpr ((carryRotate_mem .omega w).mpr ha)
    have h2 : CarryColor.omega ∈ v.map carryRotateColor :=
      (carryRotate_mem .one v).mpr ((carryRotate_mem .omegaSq w).mpr hb)
    have h3 : CarryColor.omegaSq ∉ v.map carryRotateColor := by
      intro hm
      exact hc ((carryRotate_mem .one w).mp ((carryRotate_mem .omega v).mp hm))
    simpa only [v,scalarColorFollows_rotate_iff,List.length_map,carryRotate_denom,
      carryRotate_weight] using
        finish (v.map carryRotateColor) _ hR h1 h2 h3
  · have hR := carryRotate_follows w x x h
    have h1 : CarryColor.one ∈ w.map carryRotateColor :=
      (carryRotate_mem .omegaSq w).mpr ha
    have h2 : CarryColor.omega ∈ w.map carryRotateColor :=
      (carryRotate_mem .one w).mpr hb
    have h3 : CarryColor.omegaSq ∉ w.map carryRotateColor := by
      intro hm
      exact hc ((carryRotate_mem .omega w).mp hm)
    simpa only [scalarColorFollows_rotate_iff,List.length_map,carryRotate_denom,
      carryRotate_weight] using finish (w.map carryRotateColor) _ hR h1 h2 h3

#print axioms carryRotate_color_injective
#print axioms carryRotate_mem
#print axioms scalarColorFollows_rotate_iff
#print axioms twoColor_return_projection_any

end ColoredCarry
