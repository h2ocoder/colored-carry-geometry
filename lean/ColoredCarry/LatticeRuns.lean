import ColoredCarry.WalshWindow

/-! Large strides in runs of E8 parity windows.
One run detects a period, two runs at consecutive strides detect the known cycle.
The existence of such runs for arbitrary positive starts remains open. -/

namespace ColoredCarry.LatticeRuns
open E8Section WalshWindow

/-- The initial time may vary with the stride. -/
def Run (x : ℕ → ℤ) (d : ℕ) : Prop :=
  ∃ a ≤ 4*d, ∀ t < 2*d, Code (samples (fun i => x (a+i)) d t)

def Large (x : ℕ → ℤ) (q : ℤ) (d : ℕ) : Prop :=
  (3:ℤ)^(8*d) * (x 0+q) ≤ 2^(13*d)

variable {x : ℕ → ℤ} {q : ℤ} {d : ℕ}

theorem large_of_linear (h : 5*(x 0+q) ≤ (d:ℤ)+5) : Large x q d := by
  have growth (n : ℕ) : ((n:ℤ)+5) * 3^(8*n) ≤ 5 * 2^(13*n) := by
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [Nat.mul_succ, Nat.mul_succ, pow_add,pow_add,Nat.cast_succ]
      have a : (0:ℤ) ≤ n * 3^(8*n) := by positivity
      have b : (0:ℤ) ≤ 3^(8*n) := by positivity
      linarith
  unfold Large
  have a := mul_le_mul_of_nonneg_right h (show 0 ≤ (3:ℤ)^(8*d) by positivity)
  linarith [growth d]

theorem positive (hq : 0 < q) (hx : ∀ j, x (j+1) = scalarStep q (x j)) (pos : 0 < x 0)
    (n : ℕ) : 0 < x n := by
  induction n with
  | zero => exact pos
  | succ i ih =>
    rw [hx]
    unfold scalarStep
    split <;> omega

theorem height (hq : 0 < q) (hx : ∀ j, x (j+1) = scalarStep q (x j)) (pos : 0 < x 0)
    {i n : ℕ} (hi : i ≤ n) : 2^n * (x i+q) ≤ 3^n * (x 0+q) := by
  induction n generalizing i with
  | zero =>
    rw [show i = 0 by omega]
    simp
  | succ n ih =>
    rw [pow_succ, pow_succ]
    have a (k : ℕ) (le : k ≤ n) : (2:ℤ)^n * (3*(x k+q)) ≤ 3^n * 3 * (x 0+q) := by
      linarith [ih (i:=k) le]
    rw [mul_assoc]
    by_cases h : i ≤ n
    · exact le_trans (mul_le_mul_of_nonneg_left (by have := positive hq hx pos i; omega :
          2*(x i+q) ≤ 3*(x i+q)) (by positivity)) (a i h)
    have b : 2*(x i+q) ≤ 3*(x n+q) := by
      rw [show i = n+1 by omega,hx]
      have := positive hq hx pos n
      unfold scalarStep
      split <;> omega
    exact le_trans (mul_le_mul_of_nonneg_left b (by positivity)) (a n le_rfl)

/-- A sufficiently large run forces return through its start. -/
theorem period (hq : q % 2 = 1) (qp : 0 < q) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (pos : 0 < x 0) (hd : 0 < d) (large : Large x q d) (run : Run x d) :
    ∃ a ≤ 4*d, x a = x (a+4*d) := by
  obtain ⟨a,ha,h⟩ := run
  let y (i : ℕ) := x (a+i)
  have hy (i : ℕ) : y (i+1) = scalarStep q (y i) := by unfold y; rw [← Nat.add_assoc,hx]
  have p := ((overlap (x:=y) hd (T:=2*d-1) (by omega)).mp (fun i hi => h i (by omega))).2
  have close : (2:ℤ)^(5*d) ∣ x a - x (a+4*d) := by
    have m : (2:ℤ)^(5*d) ∣ diff y d 0 := by
      rw [gap_prefix hq hy]
      exact fun i hi => p (0+i) (by omega)
    simpa [diff,y] using m
  have bound (i : ℕ) (hi : i ≤ 8*d) : 0 < x i ∧ x i < 2^(5*d) := by
    have b := (height qp hx pos hi).trans large
    rw [show 13*d = 8*d+5*d by omega, pow_add] at b
    have := le_of_mul_le_mul_left b (show 0 < (2:ℤ)^(8*d) by positivity)
    exact ⟨positive qp hx pos i,by omega⟩
  refine ⟨a,ha,?_⟩
  have b := bound a (by omega)
  have c := bound (a+4*d) (by omega)
  rcases lt_trichotomy (x a) (x (a+4*d)) with lt|eq|gt
  · have := Int.le_of_dvd (show 0 < -(x a - x (a+4*d)) by omega) (dvd_neg.mpr close)
    omega
  · exact eq
  · have := Int.le_of_dvd (show 0 < x a - x (a+4*d) by omega) close
    omega

private theorem tail (hx : ∀ j, x (j+1) = scalarStep q (x j))
    {a p : ℕ} (h : x a = x (a+p)) {i : ℕ} (hi : a ≤ i) : x i = x (i+p) := by
  induction i, hi using Nat.le_induction with
  | base => exact h
  | succ i _ ih =>
    rw [show i+1+p = i+p+1 by omega,hx,hx,ih]

/-- Period dividing 2d supplies the run. -/
theorem of_half (hx : ∀ j, x (j+1) = scalarStep q (x j))
    {a : ℕ} (ha : a ≤ 4*d) (h : x a = x (a+2*d)) : Run x d := by
  let y (i : ℕ) := x (a+i)
  have e (i : ℕ) : y i = y (i+2*d) := by
    unfold y
    rw [← Nat.add_assoc]
    exact tail hx h (by omega)
  have m (i : ℕ) : diff y d i = 0 := by
    unfold diff
    rw [sub_eq_zero, show i+4*d = i+2*d+2*d by omega]
    exact (e i).trans (e (i+2*d))
  refine ⟨a,ha,fun t _ => (row_code y d t).mpr ⟨?_,by simp [m]⟩⟩
  have s := e (t+d)
  rw [show t+d+2*d = t+3*d by omega] at s
  have := e t
  unfold face
  omega

theorem repeat_iff (hq : q % 2 = 1) (qp : 0 < q) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (pos : 0 < x 0) : (∃ a b : ℕ, a < b ∧ x a = x b) ↔ ∀ n, ∃ d ≥ n, Run x d := by
  constructor
  · rintro ⟨a,b,lt,h⟩ n
    let p := b-a
    have hp : 0 < p := by unfold p; omega
    have e : x a = x (a+p) := by simpa [p,Nat.add_sub_of_le lt.le] using h
    have mult (m : ℕ) : x a = x (a+m*p) := by
      induction m with
      | zero => simp
      | succ m ih =>
        rw [Nat.succ_mul, ← Nat.add_assoc]
        exact ih.trans (tail hx e (by omega))
    let k := n+a
    have l : k ≤ k*p := Nat.le_mul_of_pos_right k hp
    refine ⟨k*p,by unfold k at *; omega,of_half hx (a:=a) (by unfold k at *; omega) ?_⟩
    rw [← Nat.mul_assoc]
    exact mult _
  · intro runs
    obtain ⟨d,hd,r⟩ := runs (5*(x 0+q).natAbs+1)
    obtain ⟨a,_,ha⟩ := period hq qp hx pos (by omega) (large_of_linear (by omega)) r
    exact ⟨a,a+4*d,by omega,ha⟩

theorem consecutive (hx : ∀ j, x (j+1) = scalarStep 1 (x j))
    (pos : 0 < x 0) (hd : 0 < d) (large : Large x 1 d) (large' : Large x 1 (d+1))
    (r : Run x d) (r' : Run x (d+1)) :
    x (4*(d+1)) = 1 ∨ x (4*(d+1)) = 2 := by
  let t := 4*(d+1)
  have step' (i : ℕ) : x (t+(i+1)) = scalarStep 1 (x (t+i)) := by rw [← Nat.add_assoc,hx]
  apply (four_steps (x:=fun i => x (t+i)) step' (positive (by decide) hx pos _)).mp
  obtain ⟨a,ha,e⟩ := period rfl (by decide) hx pos hd large r
  obtain ⟨b,hb,f⟩ := period rfl (by decide) hx pos (by omega) large' r'
  have u := tail hx e (show a ≤ t+4 by unfold t; omega)
  have v := tail hx f (show b ≤ t from hb)
  rw [show t+4+4*d = t+4*(d+1) by omega] at u
  exact v.trans u.symm

theorem known_iff (hx : ∀ j, x (j+1) = scalarStep 1 (x j)) (pos : 0 < x 0) :
    (∃ a, x a = 1 ∨ x a = 2) ↔ ∀ n, ∃ d ≥ n, Run x d ∧ Run x (d+1) := by
  constructor
  · rintro ⟨a,h⟩ n
    have e : x a = x (a+2) := by
      rw [show a+2 = a+1+1 by omega,hx,hx]
      rcases h with h|h <;> rw [h] <;> decide
    have mult (k : ℕ) : x a = x (a+2*k) := by
      induction k with
      | zero => simp
      | succ k ih =>
        rw [Nat.mul_succ, ← Nat.add_assoc]
        exact ih.trans (tail hx e (by omega))
    exact ⟨n+a,by omega,of_half hx (by omega) (mult _),of_half hx (by omega) (mult _)⟩
  · intro runs
    obtain ⟨d,hd,r,r'⟩ := runs (5*(x 0).natAbs+1)
    exact ⟨_,consecutive hx pos (by omega) (large_of_linear (by omega))
      (large_of_linear (by omega)) r r'⟩

#print axioms period
#print axioms repeat_iff
#print axioms consecutive
#print axioms known_iff
end ColoredCarry.LatticeRuns
