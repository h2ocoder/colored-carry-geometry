import ColoredCarry.DenominatorClock

/-!
# Global three-primary clock on a fixed numerator lattice

No rational or p-adic API is required here. The fixed denominator is
3^e*r. Each companion odd step removes one factor of three from the
denominator until all e factors have been spent. The witness b is the
numerator in the resulting scaled representation; it is a unit modulo
three as long as some clock remains. Coprimality with r is a separate
part of the rational-denominator theorem.

Candidate formalization; consult CI for verification status.
-/

namespace ColoredCarry

private theorem odd_mul_parity (d x : ℤ) (hd : d%2=1) :
    (d*x)%2=x%2 := by
  rw [Int.mul_emod,hd,one_mul]
  omega

private theorem three_power_odd (e : ℕ) : ((3:ℤ)^e)%2=1 := by
  induction e with
  | zero => decide
  | succ e ih =>
    rw [pow_succ,Int.mul_emod,ih]
    decide

private theorem step_twice (q x : ℤ) (hq : q%2=1) :
    2*scalarStep q x = if x%2=0 then x else 3*x+q := by
  rcases Int.emod_two_eq_zero_or_one x with hx | hx <;>
    simp [scalarStep,hx] <;> omega

/-- A change of odd common denominator does not change the dynamics. -/
theorem scalarStep_scale (d q x : ℤ) (hd : d%2=1) (hq : q%2=1) :
    scalarStep (d*q) (d*x) = d*scalarStep q x := by
  have hq' : (d*q)%2=1 := by rw [odd_mul_parity d q hd,hq]
  have hL := step_twice (d*q) (d*x) hq'
  have hR := step_twice q x hq
  rw [odd_mul_parity d x hd] at hL
  by_cases hx : x%2=0
  · rw [ite_eq_left hx] at hL hR
    have hh : 2*(d*scalarStep q x)=d*x := by
      calc
        2*(d*scalarStep q x)=d*(2*scalarStep q x) := by ring
        _ = d*x := by rw [hR]
    omega
  · rw [ite_eq_right hx] at hL hR
    have hh : 2*(d*scalarStep q x)=3*(d*x)+d*q := by
      calc
        2*(d*scalarStep q x)=d*(2*scalarStep q x) := by ring
        _ = d*(3*x+q) := by rw [hR]
        _ = 3*(d*x)+d*q := by ring
    omega

theorem scalarOrbit_scale (d q x : ℤ) (hd : d%2=1) (hq : q%2=1)
    (n : ℕ) : scalarOrbit (d*q) (d*x) n = d*scalarOrbit q x n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change scalarStep (d*q) (scalarOrbit (d*q) (d*x) n) =
      d*scalarStep q (scalarOrbit q x n)
    rw [ih]
    exact scalarStep_scale d q _ hd hq

def scalarOddCount (q x : ℤ) : ℕ → ℕ
  | 0 => 0
  | n+1 => scalarOddCount q x n +
      if scalarOrbit q x n % 2 = 0 then 0 else 1

private theorem clock_orbit_shift (q x : ℤ) (i j : ℕ) :
    scalarOrbit q (scalarOrbit q x i) j = scalarOrbit q x (i+j) := by
  induction j with
  | zero => simp [scalarOrbit]
  | succ j ih =>
    rw [Nat.add_succ]
    change scalarStep q (scalarOrbit q (scalarOrbit q x i) j) =
      scalarStep q (scalarOrbit q x (i+j))
    exact congrArg (scalarStep q) ih

/-- The global clock, expressed without dividing a rational number.
If c=min(e,number of odd steps), the fixed numerator contains a factor
3^c, and the quotient is a three-unit whenever c<e. -/
theorem global_three_clock (r a : ℤ) (e : ℕ) (hr : r%2=1)
    (ha : 0<e → a%3≠0) (n : ℕ) :
    let c := min e (scalarOddCount ((3:ℤ)^e*r) a n)
    ∃ b : ℤ, scalarOrbit ((3:ℤ)^e*r) a n = (3:ℤ)^c*b ∧
      (c<e → b%3≠0) := by
  induction n with
  | zero =>
    refine ⟨a, ?_, ?_⟩
    · simp [scalarOddCount,scalarOrbit]
    · simpa [scalarOddCount] using ha
  | succ n ih =>
    let Q : ℤ := (3:ℤ)^e*r
    let C := scalarOddCount Q a n
    let c := min e C
    let q' : ℤ := (3:ℤ)^(e-c)*r
    change ∃ b : ℤ, scalarOrbit Q a n = (3:ℤ)^c*b ∧
      (c<e → b%3≠0) at ih
    obtain ⟨b,hb,hunit⟩ := ih
    change ∃ z : ℤ, scalarOrbit Q a (n+1) =
      (3:ℤ)^(min e (scalarOddCount Q a (n+1)))*z ∧
        (min e (scalarOddCount Q a (n+1))<e → z%3≠0)
    have hcdef : c=min e C := rfl
    have hce : c≤e := min_le_left _ _
    have hu : ((3:ℤ)^c)%2=1 := three_power_odd c
    have hq' : q'%2=1 := by
      dsimp [q']
      rw [odd_mul_parity _ r (three_power_odd _),hr]
    have hQ : Q=(3:ℤ)^c*q' := by
      dsimp [Q,q']
      have h : c+(e-c)=e := by omega
      calc
        (3:ℤ)^e*r = (3:ℤ)^(c+(e-c))*r := by rw [h]
        _ = (3:ℤ)^c*((3:ℤ)^(e-c)*r) := by rw [pow_add]; ring
    have hpar : scalarOrbit Q a n %2=b%2 := by
      rw [hb,odd_mul_parity _ b hu]
    have hs : scalarOrbit Q a (n+1) = (3:ℤ)^c*scalarStep q' b := by
      change scalarStep Q (scalarOrbit Q a n) = _
      rw [hb,hQ]
      exact scalarStep_scale _ q' b hu hq'
    rcases Int.emod_two_eq_zero_or_one b with he | ho
    · have hcount : scalarOddCount Q a (n+1)=C := by
        change scalarOddCount Q a n +
          (if scalarOrbit Q a n %2=0 then 0 else 1)=C
        rw [hpar,ite_eq_left he]
        simp [C]
      rw [hcount,← hcdef]
      refine ⟨scalarStep q' b,hs,?_⟩
      intro hh
      have hbu := hunit hh
      have hstep : scalarStep q' b=b/2 := by simp [scalarStep,he]
      rw [hstep]
      omega
    · have hcount : scalarOddCount Q a (n+1)=C+1 := by
        change scalarOddCount Q a n +
          (if scalarOrbit Q a n %2=0 then 0 else 1)=C+1
        rw [hpar,ite_eq_right (by omega : b%2≠0)]
      rw [hcount]
      by_cases hlt : c<e
      · have hnext : min e (C+1)=c+1 := by omega
        rw [hnext]
        let q'' : ℤ := (3:ℤ)^(e-(c+1))*r
        have hq'' : q''%2=1 := by
          dsimp [q'']
          rw [odd_mul_parity _ r (three_power_odd _),hr]
        have hqq : q'=3*q'' := by
          dsimp [q',q'']
          rw [show e-c=e-(c+1)+1 by omega,pow_succ]
          ring
        have hstep := forward_odd_clock b q'' ho hq''
        rw [hqq,hstep] at hs
        refine ⟨(b+q'')/2,?_,?_⟩
        · calc
            scalarOrbit Q a (n+1) = (3:ℤ)^c*(3*((b+q'')/2)) := hs
            _ = (3:ℤ)^(c+1)*((b+q'')/2) := by rw [pow_succ]; ring
        · intro hh
          have hdiv : q''%3=0 := by
            dsimp [q'']
            rw [show e-(c+1)=(e-(c+1)-1)+1 by omega,pow_succ]
            rw [show (3:ℤ)^(e-(c+1)-1)*3*r =
              3*((3:ℤ)^(e-(c+1)-1)*r) by ring]
            omega
          exact forward_odd_preserves_three_unit b q'' ho hq'' (hunit hlt) hdiv
      · have hnext : min e (C+1)=c := by omega
        rw [hnext]
        exact ⟨scalarStep q' b,hs,fun hh => False.elim (hlt hh)⟩

private theorem positive_scalar_step {x : ℤ} (hx : 0<x) :
    0<scalarStep 1 x := by
  rcases Int.emod_two_eq_zero_or_one x with he | ho
  · simp [scalarStep,he]; omega
  · simp [scalarStep,ho]; omega

private theorem positive_scalar_orbit {x : ℤ} (hx : 0<x) (n : ℕ) :
    0<scalarOrbit 1 x n := by
  induction n with
  | zero => exact hx
  | succ n ih => exact positive_scalar_step ih

private theorem minus_one_orbit_clock (n : ℕ) : scalarOrbit 1 (-1) n = -1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [scalarOrbit,ih]
    decide

/-- No positive integer trajectory can have a permanently all-odd tail. -/
theorem positive_even_later {x : ℤ} (hx : 0<x) (N : ℕ) :
    ∃ i : ℕ, N ≤ i ∧ scalarOrbit 1 x i %2=0 := by
  by_contra hn
  have he : scalarOrbit 1 x N = -1 := by
    apply scalar_parity_injective 1 (by decide)
    intro j
    rw [clock_orbit_shift,minus_one_orbit_clock]
    have hne : scalarOrbit 1 x (N+j)%2≠0 :=
      fun h => hn ⟨N+j,by omega,h⟩
    have hh := Int.emod_two_eq_zero_or_one (scalarOrbit 1 x (N+j))
    omega
  have hp := positive_scalar_orbit hx N
  omega

private theorem odd_count_mono (q y : ℤ) : Monotone (scalarOddCount q y) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [scalarOddCount]
  split <;> omega

theorem companion_odd_count_unbounded {q x y : ℤ} (hx : 0<x)
    (hpar : ∀ i : ℕ, scalarOrbit 1 x i %2 ≠ scalarOrbit q y i %2)
    (e : ℕ) : ∃ n : ℕ, e ≤ scalarOddCount q y n := by
  induction e with
  | zero => exact ⟨0,by simp [scalarOddCount]⟩
  | succ e ih =>
    obtain ⟨n,hn⟩ := ih
    obtain ⟨i,hi,he⟩ := positive_even_later hx n
    have hp := hpar i
    have ho : scalarOrbit q y i %2≠0 := by omega
    have hm := odd_count_mono q y hi
    refine ⟨i+1,?_⟩
    rw [scalarOddCount,ite_eq_right ho]
    omega

/-- The forward direction of the basin criterion: a power-of-three
denominator complementary rational numerator orbit forces entry into
the trivial positive integer cycle. This assumes complementary parity
at every step; it does not assert existence of such a numerator. -/
theorem power_three_companion_reaches_trivial (x y : ℤ) (e : ℕ)
    (hx : 0<x) (hy : 0<e → y%3≠0)
    (hpar : ∀ i : ℕ, scalarOrbit 1 x i %2 ≠
      scalarOrbit ((3:ℤ)^e) y i %2) :
    ∃ n : ℕ, scalarOrbit 1 x n=1 ∨ scalarOrbit 1 x n=2 := by
  let q : ℤ := (3:ℤ)^e
  have hq : q%2=1 := three_power_odd e
  change ∀ i : ℕ, scalarOrbit 1 x i %2 ≠ scalarOrbit q y i %2 at hpar
  obtain ⟨n,hn⟩ := companion_odd_count_unbounded hx hpar e
  have hc := global_three_clock 1 y e (by decide) hy n
  dsimp only at hc
  simp only [mul_one] at hc
  change e ≤ scalarOddCount ((3:ℤ)^e) y n at hn
  rw [min_eq_left hn] at hc
  obtain ⟨b,hb,_⟩ := hc
  change scalarOrbit q y n=q*b at hb
  have hp : ∀ i : ℕ, scalarOrbit 1 (scalarOrbit 1 x n) i %2 ≠
      scalarOrbit 1 b i %2 := by
    intro i
    have h := hpar (n+i)
    rw [← clock_orbit_shift 1 x n i,← clock_orbit_shift q y n i,hb] at h
    have hs : scalarOrbit q (q*b) i=q*scalarOrbit 1 b i := by
      simpa only [mul_one] using scalarOrbit_scale q 1 b hq (by decide) i
    rw [hs,odd_mul_parity q _ hq] at h
    exact h
  have hs := integral_complementary_special _ _ hp
  have hpos := positive_scalar_orbit hx n
  unfold SpecialPair at hs
  exact ⟨n,by omega⟩

#print axioms global_three_clock
#print axioms positive_even_later
#print axioms power_three_companion_reaches_trivial

end ColoredCarry
