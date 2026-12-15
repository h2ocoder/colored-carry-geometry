import ColoredCarry.Symbolic

/-! A closed walk at the word's own denominator detects an integral
periodic point with exactly that parity word. The periodic point need
not lift the particular residue representatives of the witnessing walk.
The specified return length need not be the least period. -/

namespace ColoredCarry.ResonantClosure

local notation "T" => scalarStep 1
local notation "O" => scalarOrbit 1

def digit (b : Bool) : ℤ := if b then 1 else 0

/-- Additive numerator in the cleared affine word map. -/
def C (w : ℕ → Bool) : ℕ → ℤ
  | 0 => 0
  | i+1 => (multiplier (w i):ℤ)*C w i + 2^i*digit (w i)

def D (w : ℕ → Bool) (n : ℕ) : ℤ := 2^n - 3^oddCount w n

def numerator (w : ℕ → Bool) (x : ℤ) (i : ℕ) : ℤ :=
  3^oddCount w i*x + C w i

/-- A label specifies a branch of the modular graph. No parity
restriction is imposed on the chosen residue representatives. -/
def Walk (m : ℤ) (w : ℕ → Bool) (f : ℕ → ℤ) (n : ℕ) : Prop :=
  ∀ i < n, m ∣ (multiplier (w i):ℤ)*f i + digit (w i) - 2*f (i+1)

def Closed (m : ℤ) (w : ℕ → Bool) (n : ℕ) : Prop :=
  ∃ f : ℕ → ℤ, Walk m w f n ∧ m ∣ f n-f 0

def Realizes (w : ℕ → Bool) (x : ℤ) (n : ℕ) : Prop :=
  (∀ i < n, O x i % 2 = digit (w i)) ∧ O x n = x

theorem numerator_step (w : ℕ → Bool) (x : ℤ) (i : ℕ) :
    numerator w x (i+1) =
      (multiplier (w i):ℤ)*numerator w x i + 2^i*digit (w i) := by
  unfold numerator
  rw [C,oddCount]
  cases w i <;> simp [multiplier,pow_succ] <;> ring

theorem carry_sign (w : ℕ → Bool) (n : ℕ) :
    0 ≤ C w n ∧ (0 < oddCount w n → 0 < C w n) := by
  induction n with
  | zero => simp [C,oddCount]
  | succ n ih =>
    have hp : (0:ℤ) < 2^n := by positivity
    rw [C,oddCount]
    cases w n <;> simp [multiplier,digit] <;> omega

theorem walk_numerator (m : ℤ) (w : ℕ → Bool) (f : ℕ → ℤ) (n : ℕ)
    (h : Walk m w f n) : m ∣ numerator w (f 0) n - 2^n*f n := by
  induction n with
  | zero => simp [numerator,oddCount,C]
  | succ n ih =>
    have h₀ := ih (fun i hi => h i (by omega))
    have h₁ := h n (by omega)
    rw [show numerator w (f 0) (n+1) - 2^(n+1)*f (n+1) =
        (multiplier (w n):ℤ)*(numerator w (f 0) n - 2^n*f n) +
        2^n*((multiplier (w n):ℤ)*f n + digit (w n) - 2*f (n+1)) by
      rw [numerator_step,pow_succ]
      ring]
    exact dvd_add (dvd_mul_of_dvd_right h₀ _) (dvd_mul_of_dvd_right h₁ _)

/-- At resonance the initial representative drops out. -/
theorem closed_dvd (w : ℕ → Bool) (n : ℕ) (h : Closed (D w n) w n) :
    D w n ∣ C w n := by
  obtain ⟨f,hw,hc⟩ := h
  have ht := walk_numerator (D w n) w f n hw
  rw [show C w n = (numerator w (f 0) n - 2^n*f n) +
      2^n*(f n-f 0) + D w n*f 0 by unfold numerator D; ring]
  exact dvd_add (dvd_add ht (dvd_mul_of_dvd_right hc _)) (dvd_mul_right _ _)

private theorem cancel_three (n : ℕ) (x : ℤ)
    (h : (2:ℤ)^n ∣ 3*x) : (2:ℤ)^n ∣ x := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    obtain ⟨c,hc⟩ := h
    rw [pow_succ',mul_assoc] at hc
    have hx : x = 2*(x/2) := by omega
    have hh : 3*(x/2) = (2:ℤ)^n*c := by omega
    obtain ⟨e,he⟩ := ih (x/2) ⟨c,hh⟩
    exact ⟨e,by rw [pow_succ',mul_assoc,← he]; exact hx⟩

private theorem step_iff (b : Bool) (x y : ℤ) :
    (multiplier b:ℤ)*x + digit b = 2*y ↔ x%2 = digit b ∧ T x = y := by
  cases b <;> simp [multiplier,digit,scalarStep] <;> split_ifs <;> omega

/-- Clearing the whole denominator is sufficient. Stripping off the
last branch forces the preceding numerator to be divisible by 2^n.
The recovered intermediate integer then has the specified parity. -/
theorem realize_endpoint (w : ℕ → Bool) (x : ℤ) (n : ℕ) (y : ℤ)
    (he : numerator w x n = 2^n*y) :
    (∀ i < n, O x i % 2 = digit (w i)) ∧ O x n = y := by
  induction n generalizing y with
  | zero =>
    refine ⟨fun i hi => by omega,?_⟩
    simpa [numerator,oddCount,C,scalarOrbit] using he
  | succ n ih =>
    rw [numerator_step] at he
    have hd : (2:ℤ)^n ∣ (multiplier (w n):ℤ)*numerator w x n := by
      refine ⟨2*y-digit (w n),?_⟩
      calc
        _ = 2^(n+1)*y - 2^n*digit (w n) := by omega
        _ = _ := by rw [pow_succ]; ring
    have hp : (2:ℤ)^n ∣ numerator w x n := by
      cases e : w n
      · simpa [e,multiplier] using hd
      · exact cancel_three n _ (by simpa [e,multiplier] using hd)
    obtain ⟨z,hz⟩ := hp
    obtain ⟨hpar,horb⟩ := ih z hz
    have hs : (multiplier (w n):ℤ)*z + digit (w n) = 2*y := by
      apply mul_left_cancel₀ (by positivity : (2:ℤ)^n ≠ 0)
      calc
        _ = (multiplier (w n):ℤ)*(2^n*z) + 2^n*digit (w n) := by ring
        _ = 2^(n+1)*y := by rw [← hz]; exact he
        _ = _ := by rw [pow_succ,mul_assoc]
    obtain ⟨hb,ht⟩ := (step_iff _ _ _).mp hs
    constructor
    · intro i hi
      by_cases hin : i = n
      · subst i
        rw [horb]
        exact hb
      · exact hpar i (by omega)
    · rw [scalarOrbit,horb]
      exact ht

/-- The quotient is a positive integer following the full prescribed word. -/
theorem quotient_realizes (w : ℕ → Bool) (n : ℕ) (hs : 0 < oddCount w n)
    (hD : 0 < D w n) (hd : D w n ∣ C w n) :
    0 < C w n / D w n ∧ Realizes w (C w n / D w n) n := by
  have he : C w n = D w n * (C w n / D w n) := by
    have h := Int.emod_add_mul_ediv (C w n) (D w n)
    rw [Int.dvd_iff_emod_eq_zero.mp hd,zero_add] at h
    exact h.symm
  constructor
  · by_contra hn
    have hneg := mul_nonpos_of_nonneg_of_nonpos hD.le (le_of_not_gt hn)
    have hp := (carry_sign w n).2 hs
    omega
  · apply realize_endpoint
    unfold numerator
    calc
      _ = 3^oddCount w n*(C w n / D w n) + D w n*(C w n / D w n) :=
        congrArg (fun z : ℤ => 3^oddCount w n*(C w n / D w n) + z) he
      _ = _ := by unfold D; ring

theorem realizes_closed (m : ℤ) (w : ℕ → Bool) (x : ℤ) (n : ℕ)
    (h : Realizes w x n) : Closed m w n := by
  refine ⟨O x,?_,?_⟩
  · intro i hi
    have he := (step_iff (w i) (O x i) (O x (i+1))).mpr ⟨h.1 i hi,rfl⟩
    rw [he,sub_self]
    exact dvd_zero _
  · change m ∣ O x n-x
    rw [h.2,sub_self]
    exact dvd_zero _

theorem closed_iff_dvd (w : ℕ → Bool) (n : ℕ) (hs : 0 < oddCount w n)
    (hD : 0 < D w n) : Closed (D w n) w n ↔ D w n ∣ C w n := by
  exact ⟨closed_dvd w n,fun hd =>
    realizes_closed _ w _ n (quotient_realizes w n hs hD hd).2⟩

theorem closed_iff_cycle (w : ℕ → Bool) (n : ℕ) (hs : 0 < oddCount w n)
    (hD : 0 < D w n) :
    Closed (D w n) w n ↔ ∃ x : ℤ, 0 < x ∧ Realizes w x n := by
  constructor
  · intro h
    exact ⟨C w n / D w n,quotient_realizes w n hs hD (closed_dvd w n h)⟩
  · rintro ⟨x,_,hx⟩
    exact realizes_closed _ w x n hx

end ColoredCarry.ResonantClosure
