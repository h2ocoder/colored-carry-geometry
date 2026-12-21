import ColoredCarry.Quadratic

/-! One binary addition x ↦ floor(x/2) + a*x + e. Both a and e
are bits. A second quadratic equation checks the outgoing carry even in
characteristics 2 and 3. The scalar and two-coordinate tests use this
same gate with different choices of a and e. -/

namespace ColoredCarry.CarryWindow
open Hankel

structure Addition where
  x : ℤ
  a : ℤ
  e : ℤ
  ha : a = 0 ∨ a = 1
  he : e = 0 ∨ e = 1

def Addition.out (d : Addition) : ℤ := d.x / 2 + d.a*d.x + d.e

def high (x : ℤ) (j : ℕ) := x / 2^j
def bit (x : ℤ) (j : ℕ) := high x j % 2

def carry (d : Addition) (j : ℕ) := high d.out j - high d.x (j+1) - d.a * high d.x j

theorem high_succ (x : ℤ) (j : ℕ) : high x (j+1) = high x j / 2 := by
  unfold high
  rw [Int.ediv_ediv_of_nonneg (by positivity), pow_succ]

theorem bit_binary (x : ℤ) (j : ℕ) : bit x j = 0 ∨ bit x j = 1 :=
  Int.emod_two_eq_zero_or_one _

theorem carry_zero (d : Addition) : carry d 0 = d.e := by
  simp [carry,high,Addition.out]
  ring

theorem column (d : Addition) (j : ℕ) :
    bit d.out j + 2*carry d (j+1) =
    bit d.x (j+1) + d.a * bit d.x j + carry d j := by
  unfold carry
  rcases d.ha with he | he <;> rw [he] <;>
    simp only [bit, high_succ] <;> omega

theorem carry_binary (d : Addition) (j : ℕ) : carry d j = 0 ∨ carry d j = 1 := by
  induction j with
  | zero => rw [carry_zero]; exact d.he
  | succ j ih =>
    have h := column d j
    have h1 := bit_binary d.x j
    have h2 := bit_binary d.x (j+1)
    have h3 := bit_binary d.out j
    rcases d.ha with he | he <;> rw [he] at h <;> omega

/-- The high parts above L positions vanish at both ends of a step. -/
theorem no_overflow {d : Addition} {L : ℕ} (hx : high d.x L = 0)
    (hy : high d.out L = 0) : carry d L = 0 := by
  simp [carry,high_succ,hx,hy]

/-- A quadratic form of the majority gate. The factor on the outgoing
carry is always 1 or -1, including in characteristics two and three. -/
theorem majority (d : Addition) (j : ℕ) :
    carry d (j+1) - 2*(carry d j * carry d (j+1)) =
      bit d.x (j+1) * (d.a * bit d.x j) - carry d j * (bit d.x (j+1) + d.a * bit d.x j) := by
  have h := column d j
  have hd := bit_binary d.out j
  have ha : d.a * bit d.x j = 0 ∨ d.a * bit d.x j = 1 := by
    rcases d.ha with he | he
    · simp [he]
    · simpa [he] using bit_binary d.x j
  rcases ha with ha | ha <;> rcases bit_binary d.x (j+1) with hb | hb <;>
    rcases carry_binary d j with hc | hc <;> rw [ha,hb,hc] at h ⊢ <;> omega

variable {K : Type} [Field K]

private theorem colK (d : Addition) (j : ℕ) :
    (bit d.out j : K) + 2*(carry d (j+1) : K) -
        (bit d.x (j+1) : K) - (carry d j : K) = (d.a : K) * (bit d.x j : K) := by
  have h := congrArg (fun a : ℤ => (a : K)) (column d j)
  push_cast at h
  rw [h]
  ring

private theorem majK (d : Addition) (j : ℕ) :
    (carry d (j+1) : K) - 2*((carry d j : K) * (carry d (j+1) : K)) =
      (bit d.x (j+1) : K) * ((d.a : K) * (bit d.x j : K)) -
        (carry d j : K) * ((bit d.x (j+1) : K) + (d.a : K) * (bit d.x j : K)) := by
  have h := congrArg (fun a : ℤ => (a : K)) (majority d j)
  push_cast at h
  exact h

/-- Solving the outgoing carry uses no division by 2 or 3. -/
private theorem cancel_majority {u v : K} (d : Addition) (j : ℕ)
    (h : u - 2*((carry d j : K)*u) = v - 2*((carry d j : K)*v)) : u = v := by
  rcases carry_binary d j with he | he
  · simpa [he] using h
  · simp only [he,Int.cast_one,one_mul,two_mul] at h
    simpa only [← sub_sub, sub_self, zero_sub, neg_inj] using h

/-- The incoming carries and the state bits are recorded at the same time. -/
def record (K : Type) [Field K] (d : ℕ → Addition) (L : ℕ) (a : Bool × Fin L) (t : ℕ) : K :=
  if a.1 then (carry (d t) a.2 : K) else (bit (d t).x a.2 : K)

def pad {L : ℕ} (y : Bool × Fin L → ℕ → K) (a : Bool) (j : ℕ) : ℕ → K :=
  if h : j < L then y (a,⟨j,h⟩) else 0

theorem pad_solution {L : ℕ} {E : LinearRecurrence K} {y : Bool × Fin L → ℕ → K}
    (hy : ∀ a, E.IsSolution (y a)) (a : Bool) (j : ℕ) :
    E.IsSolution (pad y a j) := by
  unfold pad
  split
  · exact hy _
  · exact Submodule.zero_mem E.solSpace

/-- The conditional addend is recorded implicitly by a linear
combination of time and bit shifts, once we include the carries. -/
def addend {L : ℕ} (y : Bool × Fin L → ℕ → K) (j : ℕ) : ℕ → K :=
  shift (pad y false j) 1 + (2:K) • pad y true (j+1) - pad y false (j+1) - pad y true j

private theorem addend_solution {L : ℕ} {E : LinearRecurrence K}
    {y : Bool × Fin L → ℕ → K} (hy : ∀ a, E.IsSolution (y a)) (j : ℕ) :
    E.IsSolution (addend y j) :=
  E.solSpace.sub_mem (E.solSpace.sub_mem
    (E.solSpace.add_mem (shift_solution E (pad_solution hy false j) 1)
      (E.solSpace.smul_mem 2 (pad_solution hy true (j+1)))) (pad_solution hy false (j+1)))
    (pad_solution hy true j)

private theorem addend_apply {L : ℕ} (y : Bool × Fin L → ℕ → K) (j t : ℕ) :
    addend y j t = pad y false j (t+1) + 2*pad y true (j+1) t -
      pad y false (j+1) t - pad y true j t := rfl


/-- Gate identities in a field, at every time. -/
structure Gates {L : ℕ} (y : Bool × Fin L → ℕ → K) (a : ℕ → K) : Prop where
  sum : ∀ j < L, ∀ t, addend y j t = a t * pad y false j t
  maj : ∀ j < L, ∀ t, pad y true (j+1) t - 2*(pad y true j t * pad y true (j+1) t) =
      pad y false (j+1) t * addend y j t - pad y true j t * (pad y false (j+1) t + addend y j t)

/-- Correct state digits within the fixed width at a single time. -/
def Matches {L : ℕ} (y : Bool × Fin L → ℕ → K) (t : ℕ) (x : ℤ) : Prop :=
  high x L = 0 ∧ ∀ j < L, pad y false j t = (bit x j : K)

theorem match_initial {L T : ℕ} {d : ℕ → Addition} {y : Bool × Fin L → ℕ → K}
    (hx : high (d 0).x L = 0) (hm : ∀ a t, t ≤ T → y a t = record K d L a t) :
    Matches y 0 (d 0).x :=
  ⟨hx, fun j hj => by simp [pad,hj,hm _ 0 (Nat.zero_le T),record]⟩

/-- Vanishing in the field propagates both checks. The source of the
activation bit a can be different for different dynamical systems. -/
theorem extend_gates {d : ℕ → Addition} {L T : ℕ}
    (hd : ∀ t, (d (t+1)).x = (d t).out)
    (hx : ∀ t ≤ T, high (d t).x L = 0)
    {E : LinearRecurrence K} {y : Bool × Fin L → ℕ → K}
    (hy : ∀ a, E.IsSolution (y a))
    (hmatch : ∀ a t, t ≤ T → y a t = record K d L a t)
    {a : ℕ → K} (ha : E.IsSolution a) (ha' : ∀ t ≤ T, a t = ((d t).a : K))
    (hlen : E.order*(E.order+3)/2 ≤ T) : Gates y a := by
  have hb (j : ℕ) (hj : j ≤ L) (t : ℕ) (ht : t ≤ T) :
      pad y false j t = (bit (d t).x j : K) := by
    rcases lt_or_eq_of_le hj with h | rfl
    · simp [pad,h,hmatch _ t ht,record]
    · simp [pad,bit,hx t ht]
  have hc (j : ℕ) (hj : j ≤ L) (t : ℕ) (ht : t < T) :
      pad y true j t = (carry (d t) j : K) := by
    rcases lt_or_eq_of_le hj with h | rfl
    · simp [pad,h,hmatch _ t ht.le,record]
    · have hh := hx (t+1) ht
      rw [hd] at hh
      simp [pad,no_overflow (hx t ht.le) hh]
  have hadd (j : ℕ) (hj : j < L) (t : ℕ) (ht : t < T) :
      addend y j t = ((d t).a : K) * (bit (d t).x j : K) := by
    rw [addend_apply,hb _ hj.le _ ht,hc _ hj _ ht,hb _ hj _ ht.le,hc _ hj.le _ ht,hd]
    exact colK _ _
  constructor
  · intro j hj
    apply (Quadratic.linear (addend_solution hy j)).propagate
      (Quadratic.mul ha (pad_solution hy false j)) hlen
    intro t ht
    rw [hadd _ hj _ ht,Pi.mul_apply,ha' _ ht.le,hb _ hj.le _ ht.le]
  · intro j hj
    have hs : E.IsSolution (pad y false (j+1) + addend y j) :=
      E.solSpace.add_mem (pad_solution hy false (j+1)) (addend_solution hy j)
    have hleft := (Quadratic.linear (pad_solution hy true (j+1))).sub
      (Quadratic.smul (2:K) (Quadratic.mul (pad_solution hy true j) (pad_solution hy true (j+1))))
    have hright := (Quadratic.mul (pad_solution hy false (j+1)) (addend_solution hy j)).sub
      (Quadratic.mul (pad_solution hy true j) hs)
    refine hleft.propagate hright hlen ?_
    intro t ht
    simp only [Pi.sub_apply,Pi.smul_apply,Pi.mul_apply,smul_eq_mul]
    rw [hc _ hj _ ht,hc _ hj.le _ ht,hb _ hj _ ht.le,hadd _ hj _ ht]
    exact majK _ _

def Reads {L : ℕ} (y : Bool × Fin L → ℕ → K) (t : ℕ) (d : Addition) : Prop :=
  ∀ i, y i t = if i.1 then (carry d i.2 : K) else (bit d.x i.2 : K)

/-- From the actual current input, activation and low carry, the gates
force the actual next state and rule out hidden overflow. -/
theorem Gates.next {L t : ℕ} {y : Bool × Fin L → ℕ → K} {a : ℕ → K}
    (g : Gates y a) (d : Addition) (hx : Matches y t d.x)
    (ha : a t = (d.a : K)) (he : pad y true 0 t = (d.e : K)) :
    Matches y (t+1) d.out ∧ Reads y t d := by
  have hb (j : ℕ) (hj : j ≤ L) : pad y false j t = (bit d.x j : K) := by
    rcases lt_or_eq_of_le hj with h | rfl
    · exact hx.2 j h
    · simp [pad,bit,hx.1]
  have hadd (j : ℕ) (hj : j < L) : addend y j t = (d.a : K) * (bit d.x j : K) := by
    rw [g.sum j hj t,ha,hb _ hj.le]
  have hc (j : ℕ) (hj : j ≤ L) : pad y true j t = (carry d j : K) := by
    induction j with
    | zero => rw [he,carry_zero]
    | succ j ihj =>
      apply cancel_majority d j
      have h := g.maj j hj t
      rw [ihj (by omega),hb _ hj,hadd _ hj, ← majK] at h
      exact h
  refine ⟨?_,?_⟩
  · constructor
    · have hover : carry d L = 0 := by
        have h := hc L le_rfl
        rcases carry_binary d L with h0 | h1
        · exact h0
        · simp [pad,h1] at h
      unfold carry at hover
      simpa [high_succ,hx.1] using hover
    · intro j hj
      have h := hadd j hj
      rw [addend_apply,hc _ hj,hb _ hj,hc _ hj.le,← colK] at h
      exact add_right_cancel (sub_left_inj.mp (sub_left_inj.mp h))
  · rintro ⟨_|_,j⟩
    · simpa [pad,j.isLt] using hx.2 j j.isLt
    · simpa [pad,j.isLt] using hc j j.isLt.le


theorem bound_of_high {x : ℤ} {L : ℕ} (h : high x L = 0) : 0 ≤ x ∧ x < (2:ℤ)^L := by
  unfold high at h
  have hmod := Int.emod_add_mul_ediv x ((2:ℤ)^L)
  rw [h,mul_zero,add_zero] at hmod
  have hpos : 0 < (2:ℤ)^L := by positivity
  exact ⟨hmod ▸ Int.emod_nonneg _ hpos.ne', hmod ▸ Int.emod_lt_of_pos _ hpos⟩

#print axioms column
#print axioms carry_binary
#print axioms majority
#print axioms extend_gates
#print axioms Gates.next

end ColoredCarry.CarryWindow
