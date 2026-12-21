import ColoredCarry.E8Section
import ColoredCarry.SwitchTensor

/-! Overlapping, equally spaced samples along one trajectory. A run of
Construction A windows makes one upper Walsh coefficient read off the
precision of a return at lag 4d. The test with a longer run of multiples
of four uses no code assumption. See research/Walsh-windows.md. -/

namespace ColoredCarry.WalshWindow
open WalshStep E8Section

def samples (x : ℕ → ℤ) (d t : ℕ) : Grid := fun u => x (t+u.val*d)

def coeff (x : ℕ → ℤ) (d : ℕ) (h : Corner) (t : ℕ) := W (samples x d t) h

def diff (x : ℕ → ℤ) (d t : ℕ) := x t - x (t+4*d)

private theorem upper_row {h : Corner} (hh : 4 ≤ h.val) (x : Grid) :
    W x h = x 0 - x 4 + χ h 1 * (x 1 - x 5) + χ h 2 * (x 2 - x 6) +
      χ h 1 * χ h 2 * (x 3 - x 7) := by
  have rows : ∀ j : Corner, 4 ≤ j.val → ∀ u,
      χ j u = ![1,χ j 1,χ j 2,χ j 1 * χ j 2,-1,-χ j 1,-χ j 2,-(χ j 1 * χ j 2)] u := by
    decide
  have calc_row (a b : ℤ) (r : ∀ u, χ h u = ![1,a,b,a*b,-1,-a,-b,-(a*b)] u) :
      W x h = x 0 - x 4 + a * (x 1 - x 5) + b * (x 2 - x 6) + a*b * (x 3 - x 7) := by
    simp [W,r,Fin.sum_univ_succ]
    ring
  exact calc_row _ _ (rows h hh)

variable {x : ℕ → ℤ} {q : ℤ} {h : Corner} {d T : ℕ}

theorem expansion (hh : 4 ≤ h.val) (x : ℕ → ℤ) (d t : ℕ) :
    coeff x d h t = diff x d t + χ h 1 * diff x d (t+d) +
      χ h 2 * diff x d (t+2*d) + χ h 1 * χ h 2 * diff x d (t+3*d) := by
  rw [coeff,upper_row hh]
  simp [samples,diff]
  ring_nf

private theorem follow (hx : ∀ j, x (j+1) = scalarStep q (x j)) (t j : ℕ) :
    x (t+(j+1)) = scalarStep q (x (t+j)) := by rw [← Nat.add_assoc,hx]

theorem gap_prefix (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j)) (d t b : ℕ) :
    (2:ℤ)^b ∣ diff x d t ↔ ∀ i < b, 2 ∣ diff x d (t+i) := by
  have a := WalshSwitch.prefix_iff hq (fun i => x (t+i)) (fun i => x (t+4*d+i))
    (follow hx t) (follow hx (t+4*d)) b
  simp only [Nat.add_zero] at a
  unfold diff
  rw [← a]
  exact forall_congr' fun i => forall_congr' fun _ => by
    rw [show t+i+4*d = t+4*d+i by omega]
    omega

private theorem advance (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    {i b n : ℕ} (hi : i+b ≤ n) (hd : (2:ℤ)^n ∣ diff x d 0) :
    (2:ℤ)^b ∣ diff x d i := by
  rw [gap_prefix hq hx] at hd ⊢
  intro j hj
  simpa using hd (i+j) (by omega)

private theorem join (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    {i b : ℕ} (p : ∀ j < i, 2 ∣ diff x d j) (a : (2:ℤ)^b ∣ diff x d i) :
    (2:ℤ)^(i+b) ∣ diff x d 0 := by
  rw [gap_prefix hq hx] at a ⊢
  intro j hj
  rw [Nat.zero_add]
  by_cases lt : j < i
  · exact p _ lt
  simpa [show i+(j-i) = j by omega] using a (j-i) (by omega)

/-- Agreement up to (but excluding) the last sampled difference suffices. -/
theorem readout (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hh : 4 ≤ h.val) (hd : 0 < d) {t : ℕ}
    (p : ∀ i < t+3*d, 2 ∣ diff x d i) (b : ℕ) :
    (2:ℤ)^b ∣ coeff x d h t ↔ (2:ℤ)^(t+3*d+b) ∣ diff x d 0 := by
  have reduce (k : ℕ) (prior : (2:ℤ)^(t+3*d+k) ∣ diff x d 0) :
      (2:ℤ)^(k+1) ∣ coeff x d h t ↔ (2:ℤ)^(k+1) ∣ diff x d (t+3*d) := by
    rw [expansion hh, dvd_add_right (dvd_add (dvd_add (advance hq hx (by omega) prior)
      (dvd_mul_of_dvd_right (advance hq hx (by omega) prior) _))
      (dvd_mul_of_dvd_right (advance hq hx (by omega) prior) _))]
    rcases sign h 1 with e|e <;> rcases sign h 2 with f|f <;> simp [e,f]
  induction b with
  | zero =>
    have a := join hq hx (b:=0) p (by simp)
    simpa using a
  | succ k ih =>
    constructor
    · intro a
      have prior := ih.mp ((pow_dvd_pow _ (by omega : k ≤ k+1)).trans a)
      exact join hq hx p ((reduce k prior).mp a)
    · intro a
      have prior : (2:ℤ)^(t+3*d+k) ∣ diff x d 0 := (pow_dvd_pow _ (by omega)).trans a
      exact (reduce k prior).mpr (advance hq hx le_rfl a)

def face (x : ℕ → ℤ) (d t : ℕ) := x t + x (t+d) + x (t+2*d) + x (t+3*d)

theorem slide (x : ℕ → ℤ) (d t : ℕ) : face x d t - face x d (t+d) = diff x d t := by
  unfold face diff
  rw [show t+d+d = t+2*d by omega,show t+d+2*d = t+3*d by omega,show t+d+3*d = t+4*d by omega]
  ring

theorem row_code (x : ℕ → ℤ) (d t : ℕ) :
    Code (samples x d t) ↔ 2 ∣ face x d t ∧
      diff x d t % 2 = diff x d (t+d) % 2 ∧
      diff x d t % 2 = diff x d (t+2*d) % 2 ∧
      diff x d t % 2 = diff x d (t+3*d) % 2 := by
  rw [show Code (samples x d t) ↔ Faces (samples x d t) from
    ⟨faces_of_code,code_of_faces⟩]
  simp [Faces, samples, face, diff]
  rw [show t+d+4*d = t+5*d by omega,show t+2*d+4*d = t+6*d by omega,
      show t+3*d+4*d = t+7*d by omega]
  omega

/-- Exactly two overlapping rows per residue modulo d suffice to propagate parity. -/
theorem overlap (hd : 0 < d) (ht : 2*d ≤ T+1) :
    (∀ t ≤ T, Code (samples x d t)) ↔
      (∀ i < d, 2 ∣ face x d i) ∧ (∀ i ≤ T+3*d, 2 ∣ diff x d i) := by
  constructor
  · intro code
    have row (t : ℕ) (h : t ≤ T) := (row_code x d t).mp (code t h)
    have initial (t : ℕ) (h : t+d ≤ T) : 2 ∣ diff x d t := by
      rw [← slide]
      exact dvd_sub (row t (by omega)).1 (row (t+d) h).1
    have base (t : ℕ) (h : t ≤ T) : 2 ∣ diff x d t := by
      by_cases e : t+d ≤ T
      · exact initial t e
      have p := initial (t-d) (by omega)
      have r := (row (t-d) (by omega)).2.1
      rw [show t-d+d = t by omega] at r
      omega
    refine ⟨fun i hi => (row i (by omega)).1, fun i hi => ?_⟩
    by_cases a : i ≤ T
    · exact base i a
    by_cases b : i ≤ T+d
    · have p := base (i-d) (by omega)
      have r := (row (i-d) (by omega)).2.1
      rw [show i-d+d = i by omega] at r
      omega
    by_cases c : i ≤ T+2*d
    · have p := base (i-2*d) (by omega)
      have r := (row (i-2*d) (by omega)).2.2.1
      rw [show i-2*d+2*d = i by omega] at r
      omega
    have p := base (i-3*d) (by omega)
    have r := (row (i-3*d) (by omega)).2.2.2
    rw [show i-3*d+3*d = i by omega] at r
    omega
  · rintro ⟨first,p⟩ t h
    have bottom (j : ℕ) (hj : j ≤ T) : 2 ∣ face x d j := by
      induction j using Nat.strong_induction_on with
      | h j ih =>
        by_cases lt : j < d
        · exact first j lt
        have z := p (j-d) (by omega)
        rw [← slide, show j-d+d = j by omega] at z
        exact (dvd_sub_right (ih (j-d) (by omega) (by omega))).mp z
    refine (row_code x d t).mpr ⟨bottom _ h, ?_⟩
    have := p t (by omega)
    have := p (t+d) (by omega)
    have := p (t+2*d) (by omega)
    have := p (t+3*d) (by omega)
    omega

private theorem all_powers {z : ℤ} : (∀ b : ℕ, (2:ℤ)^b ∣ z) ↔ z = 0 := by
  refine ⟨fun h => ?_, fun hz b => hz ▸ dvd_zero _⟩
  by_contra hn
  have a := Int.natAbs_dvd_natAbs.mpr (h z.natAbs)
  rw [Int.natAbs_pow] at a
  exact Nat.not_le_of_lt Nat.lt_two_pow_self (Nat.le_of_dvd (by omega) a)

theorem lattice_precision (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hh : 4 ≤ h.val) (hd : 0 < d) (ht : 2*d ≤ T+1)
    (code : ∀ j ≤ T, Code (samples x d j)) {t : ℕ} (le : t ≤ T) (b : ℕ) :
    (2:ℤ)^b ∣ coeff x d h t ↔ (2:ℤ)^(t+3*d+b) ∣ x 0 - x (4*d) := by
  have p := ((overlap hd ht).mp code).2
  simpa [diff] using readout hq hx hh hd (t:=t) (fun j hj => p j (by omega)) b

/-- One zero upper coefficient in any row of an overlapping lattice run
    detects exact return through the initial state. -/
theorem lattice_return (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hh : 4 ≤ h.val) (hd : 0 < d) (ht : 2*d ≤ T+1)
    (code : ∀ j ≤ T, Code (samples x d j)) {t : ℕ} (le : t ≤ T) :
    coeff x d h t = 0 ↔ x 0 = x (4*d) := by
  have hp := lattice_precision hq hx hh hd ht code le
  rw [← all_powers, ← sub_eq_zero (a:=x 0), ← all_powers]
  exact ⟨fun hv b => (pow_dvd_pow _ (by omega : b ≤ t+3*d+b)).trans ((hp b).mp (hv b)),
    fun hv b => (hp b).mpr (hv _)⟩

private theorem double (x : ℕ → ℤ) (d t : ℕ) :
    diff x (2*d) t = diff x d t + diff x d (t+4*d) := by
  unfold diff
  rw [show t+4*d+4*d = t+4*(2*d) by omega]
  ring

private theorem folded (hh : 4 ≤ h.val) (x : ℕ → ℤ) (d t : ℕ) :
    coeff x d h t - χ h 1 * coeff x d h (t+d) =
      if χ h 2 = 1 then 2 * diff x d t - diff x (2*d) t
      else diff x (2*d) t - 2 * diff x d (t+2*d) := by
  rw [expansion hh,expansion hh,double, show t+d+d = t+2*d by omega,
    show t+d+2*d = t+3*d by omega,show t+d+3*d = t+4*d by omega]
  rcases sign h 1 with e|e <;> rcases sign h 2 with f|f <;> simp [e,f] <;> ring

private theorem even_row (hh : 4 ≤ h.val) {t : ℕ} (a : 4 ∣ coeff x d h t) :
    2 ∣ diff x d t + diff x d (t+d) + diff x d (t+2*d) + diff x d (t+3*d) := by
  rw [expansion hh] at a
  rcases sign h 1 with e|e <;> rcases sign h 2 with f|f <;>
    simp only [e,f,one_mul,neg_mul,neg_neg] at a <;> omega

/-- Recover a parity match without assuming Construction A membership. -/
theorem four_prefix (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hh : 4 ≤ h.val) (hd : 0 < d) (ht : 4*d ≤ T)
    (a : ∀ t ≤ T, 4 ∣ coeff x d h t) :
    ∀ i ≤ T+3*d, 2 ∣ diff x d i := by
  have f (t : ℕ) (le : t+d ≤ T) :
      4 ∣ if χ h 2 = 1 then 2 * diff x d t - diff x (2*d) t
      else diff x (2*d) t - 2 * diff x d (t+2*d) := by
    rw [← folded hh]
    exact dvd_sub (a t (by omega)) (dvd_mul_of_dvd_right (a _ le) _)
  have even (t : ℕ) (le : t ≤ 3*d) : 2 ∣ diff x (2*d) t := by
    have eq := f t (by omega)
    split at eq <;> omega
  have four (t : ℕ) (lt : t < 3*d) : 4 ∣ diff x (2*d) t := by
    change (2:ℤ)^2 ∣ _
    rw [gap_prefix hq hx]
    exact fun i hi => even _ (by omega)
  have early (j : ℕ) (hj : j < 3*d) : 2 ∣ diff x d j := by
    by_cases e : χ h 2 = 1
    · have s := f j (by omega)
      rw [ite_eq_left e] at s
      have := four _ hj
      omega
    have mid (i : ℕ) (lo : 2*d ≤ i) (hi : i < 5*d) : 2 ∣ diff x d i := by
      have s := f (i-2*d) (by omega)
      rw [ite_eq_right e, show i-2*d+2*d = i by omega] at s
      have := four (i-2*d) (by omega)
      omega
    have first (i : ℕ) (hi : i < d) : 2 ∣ diff x d i := by
      have eq := even i (by omega)
      rw [double] at eq
      have := mid (i+4*d) (by omega) (by omega)
      omega
    by_cases lo : 2*d ≤ j
    · exact mid _ lo (by omega)
    by_cases hi : j < d
    · exact first _ hi
    have eq := even_row hh (a (j-d) (by omega))
    rw [show j-d+d = j by omega,show j-d+2*d = j+d by omega,
      show j-d+3*d = j+2*d by omega] at eq
    have := first (j-d) (by omega)
    have := mid (j+d) (by omega) (by omega)
    have := mid (j+2*d) (by omega) (by omega)
    omega
  intro i hi
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_cases lt : i < 3*d
    · exact early _ lt
    have eq := even_row hh (a (i-3*d) (by omega))
    rw [show i-3*d+3*d = i by omega] at eq
    have := ih (i-3*d) (by omega) (by omega)
    have := ih (i-3*d+d) (by omega) (by omega)
    have := ih (i-3*d+2*d) (by omega) (by omega)
    omega

/-- Longer windows detect the same return precision with only one coefficient. -/
theorem precision (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hh : 4 ≤ h.val) (hd : 0 < d) (ht : 4*d ≤ T) {b : ℕ} (hb : 2 ≤ b) :
    (∀ t ≤ T, (2:ℤ)^b ∣ coeff x d h t) ↔ (2:ℤ)^(T+3*d+b) ∣ x 0 - x (4*d) := by
  have eq : x 0 - x (4*d) = diff x d 0 := by simp [diff]
  rw [eq]
  constructor
  · intro rows
    have a (i : ℕ) (hi : i ≤ T) : 4 ∣ coeff x d h i :=
      (pow_dvd_pow (2:ℤ) hb).trans (rows _ hi)
    have p := four_prefix hq hx hh hd ht a
    exact (readout hq hx hh hd (fun i hi => p i (by omega)) b).mp (rows T le_rfl)
  · intro a t ht'
    have p (i : ℕ) (hi : i < t+3*d) : 2 ∣ diff x d i := by
      simpa using advance hq hx (i:=i) (b:=1) (by omega) a
    exact (readout hq hx hh hd p b).mpr ((pow_dvd_pow _ (by omega)).trans a)

theorem exact_return (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hh : 4 ≤ h.val) (hd : 0 < d) (ht : 4*d ≤ T) :
    (∀ t ≤ T, coeff x d h t = 0) ↔ x 0 = x (4*d) := by
  constructor
  · intro rows
    rw [← sub_eq_zero, ← all_powers]
    intro b
    have e := (precision hq hx hh hd ht (show 2 ≤ b+2 by omega)).mp
      (fun t le => by rw [rows t le]; simp)
    exact (pow_dvd_pow _ (by omega)).trans e
  · intro a t le
    rw [← all_powers]
    intro b
    have e := (precision hq hx hh hd ht (show 2 ≤ b+2 by omega)).mpr
      (by rw [a,sub_self]; simp)
    exact (pow_dvd_pow _ (by omega)).trans (e _ le)

/-- A gap of exact order e + 3d + b gives a full lower simplex of
    the integer stream after removing its common factor 2^b there. -/
theorem tensor (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hh : 4 ≤ h.val) (hd : 0 < d) {e b : ℕ}
    (a : (2:ℤ)^(e+3*d+b) ∣ x 0 - x (4*d))
    (n : ¬(2:ℤ)^(e+3*d+b+1) ∣ x 0 - x (4*d)) :
    (∀ j ≤ e, (2:ℤ)^b ∣ coeff x d h j) ∧
      SwitchTensor.Full (fun t => coeff x d h t / 2^b) e := by
  have eq : x 0 - x (4*d) = diff x d 0 := by simp [diff]
  rw [eq] at a n
  have r (t : ℕ) (le : t ≤ e) (k : ℕ) :
      (2:ℤ)^k ∣ coeff x d h t ↔ (2:ℤ)^(t+3*d+k) ∣ diff x d 0 := by
    apply readout hq hx hh hd
    intro i hi
    simpa using advance hq hx (i:=i) (b:=1) (by omega) a
  have low (t : ℕ) (le : t ≤ e) : (2:ℤ)^b ∣ coeff x d h t :=
    (r t le b).mpr ((pow_dvd_pow _ (by omega)).trans a)
  have z (t : ℕ) (le : t ≤ e) :
      2 ∣ coeff x d h t / 2^b ↔ (2:ℤ)^(t+3*d+b+1) ∣ diff x d 0 := by
    rw [Int.dvd_div_iff_mul_dvd (low t le), ← pow_succ, r _ le, Nat.add_assoc _ b 1]
  exact ⟨low, SwitchTensor.full_of_first_odd (fun i hi =>
    (z i hi.le).mpr ((pow_dvd_pow _ (by omega)).trans a)) (fun bad => n ((z e le_rfl).mp bad))⟩

private theorem odd_cancel {m z : ℤ} (hm : m % 2 = 1) (a : m ∣ 2*z) : m ∣ z := by
  obtain ⟨u,hu⟩ := a
  have h : m = 2*(m/2)+1 := by omega
  refine ⟨z-(m/2)*u,?_⟩
  linear_combination -z*h - (m/2)*hu

private theorem cancel_power {m z : ℤ} (hm : m % 2 = 1) (b : ℕ) (a : m ∣ 2^b*z) :
    m ∣ z := by
  induction b with
  | zero => simpa using a
  | succ i ih =>
    rw [pow_succ', mul_assoc] at a
    exact ih (odd_cancel hm a)

private theorem common_step (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    {i : ℕ} (e : 2 ∣ diff x d i) :
    2 * diff x d (i+1) = diff x d i ∨ 2 * diff x d (i+1) = 3*diff x d i := by
  unfold diff at *
  rw [show i+1+4*d = i+4*d+1 by omega, hx, hx]
  unfold scalarStep
  split_ifs <;> omega

/-- All observed entries, including after normalization, vanish modulo every
    odd divisor of the initial gap. Apply also to any shifted starting time. -/
theorem odd_divisor (hq : q % 2 = 1) (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hh : 4 ≤ h.val) (hd : 0 < d) {e b : ℕ}
    (a : (2:ℤ)^(e+3*d+b) ∣ x 0 - x (4*d)) {m : ℤ}
    (hm : m % 2 = 1) (init : m ∣ x 0 - x (4*d)) :
    ∀ t ≤ e, m ∣ coeff x d h t / 2^b := by
  have eq : x 0 - x (4*d) = diff x d 0 := by simp [diff]
  rw [eq] at a init
  have match_bits (i : ℕ) (hi : i < e+3*d+b) : 2 ∣ diff x d i := by
    simpa using advance hq hx (i:=i) (b:=1) (by omega) a
  have p (i : ℕ) (hi : i ≤ e+3*d) : m ∣ diff x d i := by
    induction i with
    | zero => exact init
    | succ i ih =>
      apply odd_cancel hm
      rcases common_step hq hx (match_bits i (by omega)) with step|step
      · rw [step]; exact ih (by omega)
      · rw [step]; exact dvd_mul_of_dvd_right (ih (by omega)) _
  intro t ht
  have lo := (readout hq hx hh hd (t:=t) (fun i hi => match_bits i (by omega)) b).mpr
    ((pow_dvd_pow _ (by omega)).trans a)
  apply cancel_power hm b
  rw [Int.mul_ediv_cancel' lo,expansion hh]
  exact dvd_add (dvd_add (dvd_add (p _ (by omega)) (dvd_mul_of_dvd_right (p _ (by omega)) _))
    (dvd_mul_of_dvd_right (p _ (by omega)) _)) (dvd_mul_of_dvd_right (p _ (by omega)) _)

theorem four_steps (hx : ∀ j, x (j+1) = scalarStep 1 (x j)) (pos : 0 < x 0) :
    x 0 = x 4 ↔ x 0 = 1 ∨ x 0 = 2 := by
  have h0 := hx 0
  have h1 := hx 1
  have h2 := hx 2
  have h3 := hx 3
  norm_num [scalarStep] at h0 h1 h2 h3
  split_ifs at * <;> omega

/-- Two consecutive Construction A windows suffice at stride one. -/
theorem known_cycle (hx : ∀ j, x (j+1) = scalarStep 1 (x j)) (pos : 0 < x 0)
    (hh : 4 ≤ h.val) (code : ∀ t ≤ 1, Code (samples x 1 t)) {t : ℕ} (le : t ≤ 1) :
    coeff x 1 h t = 0 ↔ x 0 = 1 ∨ x 0 = 2 :=
  (lattice_return (q:=1) rfl hx hh (by decide) (by decide) code le).trans (four_steps hx pos)

#print axioms known_cycle
#print axioms overlap
#print axioms lattice_return
#print axioms precision
#print axioms exact_return
#print axioms tensor
#print axioms odd_divisor
end ColoredCarry.WalshWindow
