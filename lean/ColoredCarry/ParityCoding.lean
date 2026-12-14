import ColoredCarry.CompanionBound

/-!
# Finite parity coding for fixed-denominator scalar numerator orbits

The finite prefix determines a residue class modulo 2^n. Here we prove
the direction needed for injectivity, without any p-adic API. The
complementary-product theorem then implies periodicity of BOTH rational
numerator orbits, rather than just one.

No new axioms or sorry. Check the build logs for verification status.
-/

namespace ColoredCarry

private theorem scalarOrbit_shift (q x : ℤ) (i j : ℕ) :
    scalarOrbit q (scalarOrbit q x i) j = scalarOrbit q x (i+j) := by
  induction j with
  | zero => simp [scalarOrbit]
  | succ j ih =>
    rw [Nat.add_succ]
    change scalarStep q (scalarOrbit q (scalarOrbit q x i) j) =
      scalarStep q (scalarOrbit q x (i+j))
    exact congrArg (scalarStep q) ih

private theorem two_pow_dvd_of_three_mul (n : ℕ) (d : ℤ)
    (h : (2:ℤ)^n ∣ 3*d) : (2:ℤ)^n ∣ d := by
  induction n generalizing d with
  | zero => simp
  | succ n ih =>
    obtain ⟨c,hc⟩ := h
    have h2 : 3*d = 2*((2:ℤ)^n*c) := by
      calc
        3*d = (2:ℤ)^(n+1)*c := hc
        _ = 2*((2:ℤ)^n*c) := by rw [pow_succ]; ring
    have hd : d = 2*(d/2) := by omega
    have hh : 3*(d/2) = (2:ℤ)^n*c := by omega
    obtain ⟨e,he⟩ := ih (d/2) ⟨c,hh⟩
    refine ⟨e,?_⟩
    calc
      d = 2*(d/2) := hd
      _ = (2:ℤ)^(n+1)*e := by rw [he,pow_succ]; ring

/-- Agreement of n parity digits forces congruence modulo 2^n.
q is any odd denominator (and can be the integer denominator 1). -/
theorem scalar_parity_prefix_dvd (q : ℤ) (hq : q%2=1)
    (n : ℕ) (x y : ℤ)
    (h : ∀ i : ℕ, i<n → scalarOrbit q x i % 2 = scalarOrbit q y i % 2) :
    (2:ℤ)^n ∣ x-y := by
  induction n generalizing x y with
  | zero => simp
  | succ n ih =>
    have h0 := h 0 (by omega)
    change x%2=y%2 at h0
    have htail : ∀ i : ℕ, i<n →
        scalarOrbit q (scalarStep q x) i % 2 =
        scalarOrbit q (scalarStep q y) i % 2 := by
      intro i hi
      change scalarOrbit q (scalarOrbit q x 1) i % 2 =
        scalarOrbit q (scalarOrbit q y 1) i % 2
      rw [scalarOrbit_shift,scalarOrbit_shift]
      exact h (1+i) (by omega)
    obtain ⟨c,hc⟩ := ih (scalarStep q x) (scalarStep q y) htail
    rcases Int.emod_two_eq_zero_or_one x with hx | hx
    · have hy : y%2=0 := by omega
      have hs : x-y = 2*(scalarStep q x-scalarStep q y) := by
        simp [scalarStep,hx,hy] <;> omega
      refine ⟨c,?_⟩
      calc
        x-y = 2*(scalarStep q x-scalarStep q y) := hs
        _ = (2:ℤ)^(n+1)*c := by rw [hc,pow_succ]; ring
    · have hy : y%2=1 := by omega
      have hs : 3*(x-y) = 2*(scalarStep q x-scalarStep q y) := by
        simp [scalarStep,hx,hy] <;> omega
      apply two_pow_dvd_of_three_mul
      refine ⟨c,?_⟩
      calc
        3*(x-y) = 2*(scalarStep q x-scalarStep q y) := hs
        _ = (2:ℤ)^(n+1)*c := by rw [hc,pow_succ]; ring

private theorem natAbs_two_pow (n : ℕ) : ((2:ℤ)^n).natAbs = (2:ℕ)^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [pow_succ,Int.natAbs_mul,ih,pow_succ]; rfl

private theorem self_lt_two_pow (n : ℕ) : n < (2:ℕ)^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [pow_succ]; omega

/-- The full scalar parity itinerary is injective on a fixed numerator
lattice. This is the elementary arithmetic part of parity conjugacy. -/
theorem scalar_parity_injective (q : ℤ) (hq : q%2=1) (x y : ℤ)
    (h : ∀ i : ℕ, scalarOrbit q x i % 2 = scalarOrbit q y i % 2) :
    x=y := by
  by_contra hne
  let n := (x-y).natAbs+1
  obtain ⟨c,hc⟩ := scalar_parity_prefix_dvd q hq n x y (fun i _ => h i)
  have hc0 : c≠0 := by
    intro hz
    rw [hz,mul_zero] at hc
    omega
  have hcpos : 1 ≤ c.natAbs := by
    rcases Int.natAbs_eq c with he | he <;> omega
  have ha := congrArg Int.natAbs hc
  rw [Int.natAbs_mul,natAbs_two_pow] at ha
  have hle : (2:ℕ)^n ≤ (x-y).natAbs := by
    calc
      (2:ℕ)^n = (2:ℕ)^n*1 := by simp
      _ ≤ (2:ℕ)^n*c.natAbs := Nat.mul_le_mul_left _ hcpos
      _ = (x-y).natAbs := ha.symm
  have hlt := self_lt_two_pow n
  dsimp [n] at hlt hle
  omega

/-- If one numerator orbit repeats, any rational complement repeats with
the same shift and at the same indices. No periodic code assumption is
added; the repeated state supplies it. -/
theorem complement_repeat_of_repeat (q r x y : ℤ) (hr : r%2=1)
    (hpar : ∀ i : ℕ, scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2)
    (a b : ℕ) (hrep : scalarOrbit q x a = scalarOrbit q x b) :
    scalarOrbit r y a = scalarOrbit r y b := by
  apply scalar_parity_injective r hr
  intro i
  rw [scalarOrbit_shift,scalarOrbit_shift]
  have he : scalarOrbit q x (a+i) = scalarOrbit q x (b+i) := by
    rw [← scalarOrbit_shift, ← scalarOrbit_shift, hrep]
  have hpa := hpar (a+i)
  have hpb := hpar (b+i)
  have hxe := congrArg (fun z : ℤ => z%2) he
  have h1 := Int.emod_two_eq_zero_or_one (scalarOrbit q x (a+i))
  have h2 := Int.emod_two_eq_zero_or_one (scalarOrbit q x (b+i))
  have h3 := Int.emod_two_eq_zero_or_one (scalarOrbit r y (a+i))
  have h4 := Int.emod_two_eq_zero_or_one (scalarOrbit r y (b+i))
  omega

/-- Strengthens complementary_one_periodic: both fixed odd-denominator
rational trajectories are eventually periodic. -/
theorem complementary_both_periodic {q r x y : ℤ}
    (hq : q%2=1) (hr : r%2=1)
    (hpar : ∀ i : ℕ, scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2) :
    ScalarEventuallyPeriodic q x ∧ ScalarEventuallyPeriodic r y := by
  rcases complementary_one_periodic hq hr hpar with h | h
  · obtain ⟨a,b,hab,hrep⟩ := h
    exact ⟨⟨a,b,hab,hrep⟩,⟨a,b,hab,complement_repeat_of_repeat q r x y hr hpar a b hrep⟩⟩
  · obtain ⟨a,b,hab,hrep⟩ := h
    have hp : ∀ i : ℕ, scalarOrbit r y i % 2 ≠ scalarOrbit q x i % 2 :=
      fun i => Ne.symm (hpar i)
    exact ⟨⟨a,b,hab,complement_repeat_of_repeat r q y x hq hp a b hrep⟩,⟨a,b,hab,hrep⟩⟩

#print axioms scalar_parity_prefix_dvd
#print axioms scalar_parity_injective
#print axioms complement_repeat_of_repeat
#print axioms complementary_both_periodic

end ColoredCarry
