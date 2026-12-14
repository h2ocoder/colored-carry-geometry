import ColoredCarry.Valley

/-! From the scalar branches to the signed sum used in the window argument.
The Diophantine inequality and its applications are separate paper proofs. -/

namespace ColoredCarry.Valley

theorem prev_residue {l m n z : ℤ} (h : 2*m = 3*l+1)
    (h' : 2*n = 3*m+1) (h'' : n = 2*(6*z+1)) : z % 3 = 2 := by
  omega

theorem next_residue {y m : ℤ}
    (h : 2*m = 3*(6*y+1)+1) (ho : m % 2 = 1) : y % 2 = 1 := by
  omega

theorem odd_chain (x : ℤ) (a : ℕ) (ho : ∀ i < a, scalarOrbit 1 x i % 2 = 1) :
    2^a * (scalarOrbit 1 x a + 1) = 3^a * (x+1) := by
  induction a with
  | zero => simp [scalarOrbit]
  | succ a ih =>
    have h := ih (fun i hi => ho i (by omega))
    have hc := ho a (by omega)
    have he : 2*(scalarOrbit 1 x (a+1) + 1) = 3*(scalarOrbit 1 x a + 1) := by
      rw [scalarOrbit,scalarStep,ite_eq_right (by omega : scalarOrbit 1 x a % 2 ≠ 0)]
      omega
    rw [pow_succ, mul_assoc, he, mul_left_comm, h, pow_succ', mul_assoc]

theorem complete_run (x : ℤ) (a : ℕ) (ho : ∀ i < a, scalarOrbit 1 x i % 2 = 1)
    (he : scalarOrbit 1 x a % 2 = 0) :
    2^(a+1) * scalarOrbit 1 x (a+1) = 3^a*x + (3^a-2^a) := by
  have h := odd_chain x a ho
  have hs : 2 * scalarOrbit 1 x (a+1) = scalarOrbit 1 x a := by
    rw [scalarOrbit,scalarStep,ite_eq_left he]
    omega
  rw [pow_succ, mul_assoc, hs]
  linarith

theorem expansion_bounds (a : ℕ) (ha : 2 ≤ a) :
    let p := (3:ℤ)^a
    let q := (2:ℤ)^(a+1)
    let c := p-2^a
    q < p ∧ p-q ≤ c ∧ c ≤ 5*(p-q) := by
  have h : 9*(2:ℤ)^a ≤ 4*3^a := by
    induction a, ha using Nat.le_induction with
    | base => norm_num
    | succ a _ ih =>
      rw [pow_succ, pow_succ]
      linarith [show 0 < (3:ℤ)^a by positivity]
  dsimp
  rw [pow_succ]
  have hp : 0 < (2:ℤ)^a := by positivity
  constructor
  · linarith
  constructor <;> linarith

/-- Composing raw expansion carries preserves both bounds. -/
theorem carry_compose {p q c r s b : ℤ} (hr : 0 < r) (hq : 0 < q)
    (hc : p-q ≤ c ∧ c ≤ 5*(p-q)) (hb : r-s ≤ b ∧ b ≤ 5*(r-s)) :
    r*p-s*q ≤ r*c+q*b ∧ r*c+q*b ≤ 5*(r*p-s*q) := by
  constructor
  · linarith [mul_le_mul_of_nonneg_left hc.1 hr.le, mul_le_mul_of_nonneg_left hb.1 hq.le]
  · linarith [mul_le_mul_of_nonneg_left hc.2 hr.le, mul_le_mul_of_nonneg_left hb.2 hq.le]

/-- An affine equation q*y = p*x + c. Use displaced coordinates x=n-1
for the window trace, so the extra halvings have a negative carry. -/
structure Block where
  p : ℤ
  q : ℤ
  c : ℤ

def legal : List Block → ℤ → ℤ → Prop
  | [], x, y => x = y
  | a :: w, x, y => ∃ z, a.q*z = a.p*x + a.c ∧ legal w z y

def numerator (w : List Block) := (w.map Block.p).prod
def denominator (w : List Block) := (w.map Block.q).prod

def carries : List Block → List ℤ
  | [] => []
  | a :: w => (a.c * numerator w) :: (carries w).map (a.q * ·)

theorem trace_eq {x y : ℤ} {w : List Block} (h : legal w x y) :
    denominator w * y = numerator w * x + (carries w).sum := by
  induction w generalizing x with
  | nil => simp [denominator,numerator,carries,show x = y from h]
  | cons a w ih =>
    obtain ⟨z,hz,hw⟩ := h
    change a.q * denominator w * y =
      a.p * numerator w * x + ((a.c * numerator w) :: (carries w).map (a.q * ·)).sum
    have hsum (l : List ℤ) : (l.map (a.q * ·)).sum = a.q * l.sum := by
      induction l with
      | nil => simp
      | cons k l hl => simp only [List.map_cons,List.sum_cons,hl,mul_add]
    rw [mul_assoc, ih hw, List.sum_cons, hsum]
    linarith [congrArg (fun k => numerator w * k) hz]

/-- Unequal dyadic orders prevent cancellation. This induction is
applied to a selected list of nonzero carries in chronological order. -/
theorem separated_sum {a : ℤ} {tail : List ℤ} {D : ℤ}
    (ha : ¬D ∣ a) (ht : ∀ b ∈ tail, D ∣ b) : (a :: tail).sum ≠ 0 := by
  have hd : D ∣ tail.sum := by
    induction tail with
    | nil => simp
    | cons b bs ih =>
      rw [List.sum_cons]
      exact dvd_add (ht b (by simp)) (ih fun x hx => ht x (by simp [hx]))
  rw [List.sum_cons]
  intro h
  apply ha
  rw [show a = -tail.sum by omega]
  exact dvd_neg.mpr hd

#print axioms complete_run
#print axioms expansion_bounds
#print axioms trace_eq
#print axioms separated_sum

end ColoredCarry.Valley
