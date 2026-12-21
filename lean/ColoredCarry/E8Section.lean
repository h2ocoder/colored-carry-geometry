import ColoredCarry.WalshStep

/-! An integral description of the isometry between Construction A for
the binary affine code on eight letters and the usual D8+ model of E8.
The integer vectors x and y represent x / √2 and y / 2 respectively.
In these coordinates the isometry is 2y = W x with inverse 4x = W y.
No square roots, lattice determinants or classification are needed. -/

namespace ColoredCarry.E8Section
open WalshStep Finset

def Code (x : Grid) : Prop := ∃ s : Corner, ∃ ε : ℤ,
    (ε = 1 ∨ ε = -1) ∧ ∀ u, 1 - 2 * (x u % 2) = ε * χ s u

/-- y / 2 belongs to the union of D8 and its translate by (1/2,...,1/2). -/
def D8Plus (y : Grid) : Prop :=
  (∀ j, y j % 2 = y 0 % 2) ∧ 4 ∣ ∑ j, y j

/-- Four generator face conditions suffice. -/
def Faces (x : Grid) : Prop :=
  2 ∣ x 0 + x 1 + x 2 + x 3 ∧ 2 ∣ x 0 + x 1 + x 4 + x 5 ∧
  2 ∣ x 0 + x 2 + x 4 + x 6 ∧ 2 ∣ x 4 + x 5 + x 6 + x 7

private def letter (s : Corner) (ε : ℤ) : Grid := fun u => (1 - ε * χ s u) / 2

private theorem template_faces (s : Corner) {ε : ℤ} (he : ε = 1 ∨ ε = -1) :
    Faces (letter s ε) := by
  rcases he with rfl | rfl
  · exact (show ∀ i, Faces (letter i 1) by unfold Faces; decide) s
  · exact (show ∀ i, Faces (letter i (-1)) by unfold Faces; decide) s

private theorem templates : ∀ a b c d : Fin 2, ∃ s : Corner,
    let p := letter s (1-2*(a.val : ℤ))
    p 0 = a.val ∧ p 1 = b.val ∧ p 2 = c.val ∧ p 4 = d.val := by
  decide

private theorem template_bit (s : Corner) {ε : ℤ} (he : ε = 1 ∨ ε = -1)
    (u : Corner) : letter s ε u % 2 = letter s ε u ∧
      1 - 2 * letter s ε u = ε * χ s u := by
  unfold letter
  rcases he with rfl | rfl <;> rcases sign s u with h | h <;> rw [h] <;> decide

theorem code_of_faces {x : Grid} (hf : Faces x) : Code x := by
  let bit (i : Corner) : Fin 2 := ⟨(x i % 2).toNat, by omega⟩
  let ε := 1 - 2 * ((bit 0).val : ℤ)
  have val (i : Corner) : ((bit i).val : ℤ) = x i % 2 := by unfold bit; dsimp; omega
  have he : ε = 1 ∨ ε = -1 := by unfold ε; rw [val]; omega
  obtain ⟨s, h⟩ := templates (bit 0) (bit 1) (bit 2) (bit 4)
  let p := letter s ε
  change p 0 = _ ∧ p 1 = _ ∧ p 2 = _ ∧ p 4 = _ at h
  rw [val, val, val, val] at h
  obtain ⟨h0,h1,h2,h4⟩ := h
  obtain ⟨f3,f5,f6,f7⟩ := hf
  have fp : Faces p := template_faces s he
  obtain ⟨g3,g5,g6,g7⟩ := fp
  have good (u : Corner) : p u % 2 = p u := (template_bit s he u).1
  have h3 : p 3 = x 3 % 2 := by have := good 3; omega
  have h5 : p 5 = x 5 % 2 := by have := good 5; omega
  have h6 : p 6 = x 6 % 2 := by have := good 6; omega
  have h7 : p 7 = x 7 % 2 := by have := good 7; omega
  refine ⟨s, ε, he, fun u => ?_⟩
  have hbit : p u = x u % 2 := by
    fin_cases u <;> assumption
  rw [← hbit]
  exact (template_bit s he u).2

theorem symmetric : ∀ j u, χ j u = χ u j := by decide

theorem orthogonal (j k : Corner) :
    (∑ u, χ j u * χ k u) = if j = k then 8 else 0 := by
  simp_rw [← translate]
  rw [character_sum, unit, if_congr (shift_zero _ _) rfl rfl]
  split <;> rfl

theorem twice (x : Grid) (j : Corner) : W (W x) j = 8 * x j := by
  simp only [W, mul_sum, ← mul_assoc]
  rw [sum_comm]
  have e (k : Corner) : (∑ u, χ j u * χ u k * x k) =
      (if j = k then 8 else 0) * x k := by
    rw [← sum_mul, ← orthogonal]
    exact congrArg (· * x k) (sum_congr rfl fun u _ => by rw [symmetric u k])
  simp_rw [e]
  simp

theorem adjoint (x y : Grid) : (∑ j, W x j * y j) = ∑ i, x i * W y i := by
  simp only [W, sum_mul, mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  rw [symmetric i j]
  ring

/-- The squared norms after the two lattice scalings agree. -/
theorem norm_eq {x y : Grid} (h : ∀ j, W x j = 2 * y j) :
    (∑ j, y j ^ 2) = 2 * ∑ u, x u ^ 2 := by
  have hh := adjoint x (W x)
  simp_rw [twice] at hh
  simp_rw [h] at hh
  have l : (∑ i, 2 * y i * (2 * y i)) = 4 * ∑ i, y i ^ 2 := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
  have r : (∑ i, x i * (8 * x i)) = 8 * ∑ i, x i ^ 2 := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
  rw [l,r] at hh
  omega

theorem at_zero (x : Grid) : W x 0 = ∑ j, x j := by
  have h : ∀ j, χ 0 j = 1 := by decide
  simp [W, h]

theorem inverse_eq {x y : Grid} : (∀ j, W x j = 2 * y j) ↔ ∀ u, W y u = 4 * x u := by
  constructor
  · intro h u
    have e : W (W x) u = 2 * W y u := by
      unfold W
      rw [mul_sum]
      exact sum_congr rfl fun j _ => by rw [show (∑ v, χ j v * x v) = _ from h j]; ring
    rw [twice] at e
    omega
  · intro h u
    have e : W (W y) u = 4 * W x u := by
      unfold W
      rw [mul_sum]
      exact sum_congr rfl fun j _ => by rw [show (∑ v, χ j v * y v) = _ from h j]; ring
    rw [twice] at e
    omega

def forward (x : Grid) : Grid := fun j => W x j / 2
def back (y : Grid) : Grid := fun u => W y u / 4

theorem code_map {x : Grid} (hx : Code x) :
    D8Plus (forward x) ∧ ∀ j, W x j = 2 * forward x j := by
  obtain ⟨s, ε, _, mask⟩ := hx
  have data (j : Corner) :
      2 * W x j = 4 * W (fun i => x i / 2) j +
          8 * unit 1 j - 8 * (ε * unit 1 (j ^^^ s)) := by
    rw [decompose_mask mask j, mul_left_comm ε]
  have e (j : Corner) : W x j = 2 * forward x j := by
    have := data j
    unfold forward
    omega
  refine ⟨⟨fun j => ?_, ?_⟩, e⟩
  · have := data j
    have := data 0
    have := even_difference (fun i => x i / 2) j 0
    unfold forward
    omega
  · rw [← at_zero, inverse_eq.mp e 0]
    exact dvd_mul_right _ _

private theorem div_four {y : Grid} (hy : D8Plus y) (j : Corner) : 4 ∣ W y j := by
  let z : Grid := fun i => y i / 2
  have eq (i : Corner) : y i = 2*z i + y 0 % 2 := by
    have := hy.1 i
    unfold z
    omega
  have h (k : Corner) : W y k = 2 * W z k + 8 * unit (y 0 % 2) k := by
    rw [← const_transform]
    simp only [W, mul_sum, ← sum_add_distrib]
    exact sum_congr rfl fun i _ => by linear_combination χ k i * eq i
  have d : 4 ∣ W y 0 := by rw [at_zero]; exact hy.2
  have := even_difference z j 0
  rw [h 0] at d
  rw [h j]
  omega

/-- The Walsh coefficients in directions perpendicular to the four faces. -/
private theorem face_sums (x : Grid) :
    2*(x 0 + x 1 + x 2 + x 3) = W x 0 + W x 4 ∧
    2*(x 0 + x 1 + x 4 + x 5) = W x 0 + W x 2 ∧
    2*(x 0 + x 2 + x 4 + x 6) = W x 0 + W x 1 ∧
    2*(x 4 + x 5 + x 6 + x 7) = W x 0 - W x 4 := by
  have row0 : ∀ i, χ 0 i = 1 := by decide
  have row1 : ∀ i, χ 1 i = ![1,-1,1,-1,1,-1,1,-1] i := by decide
  have row2 : ∀ i, χ 2 i = ![1,1,-1,-1,1,1,-1,-1] i := by decide
  have row4 : ∀ i, χ 4 i = ![1,1,1,1,-1,-1,-1,-1] i := by decide
  simp [W, row0, row1, row2, row4, Fin.sum_univ_succ]
  omega

theorem faces_of_code {x : Grid} (hx : Code x) : Faces x := by
  obtain ⟨hy, eq⟩ := code_map hx
  have hf := face_sums x
  simp_rw [eq] at hf
  have := hy.1 1
  have := hy.1 2
  have := hy.1 4
  unfold Faces
  omega

theorem d8_map {y : Grid} (hy : D8Plus y) :
    Code (back y) ∧ ∀ u, W y u = 4 * back y u := by
  have e (u : Corner) : W y u = 4 * back y u := by
    have := div_four hy u
    unfold back
    omega
  refine ⟨code_of_faces ?_, e⟩
  have hf := face_sums (back y)
  simp_rw [inverse_eq.mpr e] at hf
  have := hy.1 1
  have := hy.1 2
  have := hy.1 4
  unfold Faces
  omega

theorem back_forward {x : Grid} (hx : Code x) : back (forward x) = x := by
  funext u
  rw [back, inverse_eq.mp (code_map hx).2 u]
  omega

theorem forward_back {y : Grid} (hy : D8Plus y) : forward (back y) = y := by
  funext u
  rw [forward, inverse_eq.mpr (d8_map hy).2 u]
  omega

/-- Both directions of the lattice identification, in integral coordinates.
The map preserves lengths by norm_eq. -/
def equivalence : {x : Grid // Code x} ≃ {y : Grid // D8Plus y} where
  toFun x := ⟨forward x, (code_map x.property).1⟩
  invFun y := ⟨back y, (d8_map y.property).1⟩
  left_inv x := Subtype.ext (back_forward x.property)
  right_inv y := Subtype.ext (forward_back y.property)

theorem zero_section {y : Grid} {h : Corner} (hy : D8Plus y) (h0 : y h = 0) :
    (∀ j, 2 ∣ y j) ∧ 2 ∣ ∑ j, y j / 2 := by
  have e (j : Corner) : 2 ∣ y j := by
    have := hy.1 h
    have := hy.1 j
    omega
  have sum : 2 * (∑ j, y j / 2) = ∑ j, y j := by
    rw [mul_sum]
    exact sum_congr rfl fun j _ => by have := e j; omega
  have := hy.2
  exact ⟨e, by omega⟩

#print axioms code_of_faces
#print axioms norm_eq
#print axioms equivalence
#print axioms zero_section
end ColoredCarry.E8Section
