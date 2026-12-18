import ColoredCarry.ParityCoding
import ColoredCarry.Rational
import Mathlib.Data.Rat.Lemmas
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.NumberTheory.Padics.RingHoms

/-!
# Transport of the fixed-denominator numerator theorems to actual rationals

`Symbolic.lean`, `ParityCoding.lean` and `Rational.lean` prove the
complementary-product theorem and the subcritical repetition theorem for
integer *numerators*, the odd denominator `q` being an external parameter.
Here the maps are defined on `ℚ` and on `ℚ × ℚ` themselves, shown to be
represented by the numerator maps for every odd denominator (reduced or
not, of either sign), and the two manuscript statements about rational
states are derived.

* Part 1: `ratT` on `ℚ`, representation by `scalarStep`/`scalarOrbit`, and
  manuscript `thm:product` (`complementary_rational_both_periodic`).
* Part 2: `ratStep` on `ℚ × ℚ`, representation by
  `numeratorStep`/`numeratorOrbit`, and the rational clause of manuscript
  `thm:subcritical` under the discrete hypothesis `Subcritical`
  (`rational_point_subcritical_repeat`).
* Parts 3 and 4: comparison with Mathlib's `ℤ_[2]`: odd reduced denominator
  is `‖x‖ ≤ 1` in `ℚ_[2]`, the numerator parity is `PadicInt.toZMod`, and
  `ratT`, `ratStep` are restrictions of maps `padicT`, `padicStep` defined on
  `ℤ_[2]` and `ℤ_[2] × ℤ_[2]`.

Scope: the hypothesis `Subcritical` is the integer-power predicate of
`Entropy.lean`; its relation to the manuscript condition `d_w < 1` is not
part of this file. The maps `padicT` and `padicStep` are defined here in
coordinates; the ring `ℤ₂[ω]` itself is not constructed.
-/

namespace ColoredCarry

/-! ## Part 1: the scalar map on `ℚ ∩ ℤ₂` -/

/-- `x ∈ ℚ ∩ ℤ₂`: the reduced denominator is odd. -/
def OddDen (x : ℚ) : Prop := x.den % 2 = 1

/-- 2-adic parity of a rational with odd denominator: the parity of its
reduced numerator. -/
def ratParity (x : ℚ) : ℤ := x.num % 2

/-- The shortened Collatz map on rationals, the branch being selected by
the parity of the reduced numerator. -/
def ratT (x : ℚ) : ℚ := if x.num % 2 = 0 then x / 2 else (3 * x + 1) / 2

/-- Reduced form as a quotient of integer casts. -/
private theorem rat_num_div_den (x : ℚ) : ((x.num : ℤ) : ℚ) / ((x.den : ℤ) : ℚ) = x := by
  rw [Int.cast_natCast]
  exact Rat.num_div_den x

/-- Cross multiplication of an arbitrary representation against the
reduced one. -/
private theorem div_cross (p q : ℤ) (hq : q ≠ 0) :
    p * (((p : ℚ) / q).den : ℤ) = ((p : ℚ) / q).num * q := by
  have hq' : (q : ℚ) ≠ 0 := by exact_mod_cast hq
  have hd : ((((p : ℚ) / q).den : ℕ) : ℚ) ≠ 0 := by
    exact_mod_cast ((p : ℚ) / q).den_nz
  have h1 := Rat.num_div_den ((p : ℚ) / q)
  rw [div_eq_div_iff hd hq'] at h1
  exact_mod_cast h1.symm

private theorem emod_two_of_cross {p n d q : ℤ} (hd : d % 2 = 1) (hq : q % 2 = 1)
    (h : p * d = n * q) : n % 2 = p % 2 := by
  have h1 : p * d % 2 = n * q % 2 := by rw [h]
  rw [Int.mul_emod, Int.mul_emod n q, hd, hq, mul_one, mul_one] at h1
  omega

private theorem cast_ne_zero_of_odd {q : ℤ} (hq : q % 2 = 1) : (q : ℚ) ≠ 0 := by
  have h : q ≠ 0 := by omega
  exact_mod_cast h

/-- Target 2a: any quotient with an odd integer denominator (of either
sign, not necessarily reduced) lies in `ℚ ∩ ℤ₂`. -/
theorem oddDen_div {q : ℤ} (hq : q % 2 = 1) (p : ℤ) : OddDen ((p : ℚ) / q) := by
  unfold OddDen
  have hdvd : (((p : ℚ) / q).den : ℤ) ∣ q := by
    have h := Rat.den_dvd p q
    rwa [Rat.divInt_eq_div] at h
  obtain ⟨c, hc⟩ := hdvd
  have h1 : q % 2 = ((((p : ℚ) / q).den : ℤ) % 2) * (c % 2) % 2 := by
    conv_lhs => rw [hc, Int.mul_emod]
  rcases Int.emod_two_eq_zero_or_one (((p : ℚ) / q).den : ℤ) with h | h
  · rw [h, zero_mul] at h1
    omega
  · omega

/-- Target 2b: the parity is independent of the representation. -/
theorem ratParity_div {q : ℤ} (hq : q % 2 = 1) (p : ℤ) :
    ratParity ((p : ℚ) / q) = p % 2 := by
  unfold ratParity
  have hden : (((p : ℚ) / q).den : ℤ) % 2 = 1 := by
    have h := oddDen_div hq p
    unfold OddDen at h
    omega
  exact emod_two_of_cross hden hq (div_cross p q (by omega))

/-- Target 2c: `ratT` is represented by `scalarStep q` on numerators, for
every odd denominator `q`. -/
theorem ratT_div {q : ℤ} (hq : q % 2 = 1) (p : ℤ) :
    ratT ((p : ℚ) / q) = ((scalarStep q p : ℤ) : ℚ) / q := by
  have hq0 : (q : ℚ) ≠ 0 := cast_ne_zero_of_odd hq
  have hpar : ((p : ℚ) / q).num % 2 = p % 2 := ratParity_div hq p
  unfold ratT
  rcases Int.emod_two_eq_zero_or_one p with hp | hp
  · have h2 : 2 * scalarStep q p = p := by
      simp [scalarStep, hp]; omega
    have h2' : (2 : ℚ) * ((scalarStep q p : ℤ) : ℚ) = p := by exact_mod_cast h2
    rw [ite_eq_left (by rw [hpar]; exact hp)]
    field_simp
    linarith
  · have h2 : 2 * scalarStep q p = 3 * p + q := by
      simp [scalarStep, hp]; omega
    have h2' : (2 : ℚ) * ((scalarStep q p : ℤ) : ℚ) = 3 * p + q := by exact_mod_cast h2
    rw [ite_eq_right (by rw [hpar, hp]; decide)]
    field_simp
    linarith

/-- Target 3: iterates of `ratT` are represented by `scalarOrbit q`. -/
theorem ratT_iterate_div {q : ℤ} (hq : q % 2 = 1) (p : ℤ) (n : ℕ) :
    ratT^[n] ((p : ℚ) / q) = ((scalarOrbit q p n : ℤ) : ℚ) / q := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, ratT_div hq]
    rfl

/-- Target 1a: `ℚ ∩ ℤ₂` is closed under `ratT`. -/
theorem oddDen_ratT {x : ℚ} (hx : OddDen x) : OddDen (ratT x) := by
  have hq : (x.den : ℤ) % 2 = 1 := by
    unfold OddDen at hx
    omega
  have h := oddDen_div hq (scalarStep (x.den : ℤ) x.num)
  rwa [← ratT_div hq, rat_num_div_den] at h

theorem oddDen_ratT_iterate {x : ℚ} (hx : OddDen x) (n : ℕ) : OddDen (ratT^[n] x) := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact oddDen_ratT ih

/-- Target 1b: `ratT` extends the integer shortened Collatz map. -/
theorem ratT_intCast (n : ℤ) : ratT (n : ℚ) = ((scalarStep 1 n : ℤ) : ℚ) := by
  have h := ratT_div (q := 1) (by decide) n
  simpa using h

theorem ratT_iterate_intCast (m : ℤ) (n : ℕ) :
    ratT^[n] (m : ℚ) = ((scalarOrbit 1 m n : ℤ) : ℚ) := by
  have h := ratT_iterate_div (q := 1) (by decide) m n
  simpa using h

theorem oddDen_intCast (n : ℤ) : OddDen (n : ℚ) := by
  unfold OddDen
  rw [Rat.den_intCast]

theorem ratParity_intCast (n : ℤ) : ratParity (n : ℚ) = n % 2 := by
  unfold ratParity
  rw [Rat.num_intCast]

/-- The orbit of an arbitrary point of `ℚ ∩ ℤ₂` in terms of its reduced
numerator and denominator. -/
theorem ratT_iterate_eq {x : ℚ} (hx : OddDen x) (n : ℕ) :
    ratT^[n] x = ((scalarOrbit (x.den : ℤ) x.num n : ℤ) : ℚ) / ((x.den : ℤ) : ℚ) := by
  have hq : (x.den : ℤ) % 2 = 1 := by
    unfold OddDen at hx
    omega
  have h := ratT_iterate_div hq x.num n
  rwa [rat_num_div_den] at h

/-- Faithfulness: with a fixed odd denominator, coincidence of rational
states is coincidence of numerators. -/
theorem ratT_iterate_div_eq_iff {q : ℤ} (hq : q % 2 = 1) (p : ℤ) (i j : ℕ) :
    ratT^[i] ((p : ℚ) / q) = ratT^[j] ((p : ℚ) / q) ↔
      scalarOrbit q p i = scalarOrbit q p j := by
  rw [ratT_iterate_div hq, ratT_iterate_div hq, div_left_inj' (cast_ne_zero_of_odd hq)]
  exact Int.cast_inj

/-- A repeated rational state is the same thing as a repeated numerator. -/
theorem ratT_repeat_iff_scalarEventuallyPeriodic {q : ℤ} (hq : q % 2 = 1) (p : ℤ) :
    (∃ i j : ℕ, i < j ∧ ratT^[i] ((p : ℚ) / q) = ratT^[j] ((p : ℚ) / q)) ↔
      ScalarEventuallyPeriodic q p := by
  unfold ScalarEventuallyPeriodic
  constructor
  · rintro ⟨i, j, hij, h⟩
    exact ⟨i, j, hij, (ratT_iterate_div_eq_iff hq p i j).mp h⟩
  · rintro ⟨i, j, hij, h⟩
    exact ⟨i, j, hij, (ratT_iterate_div_eq_iff hq p i j).mpr h⟩

/-- A repeated state persists: this is why a repetition is called eventual
periodicity. -/
theorem ratT_repeat_persists {x : ℚ} {i j : ℕ} (h : ratT^[i] x = ratT^[j] x) (t : ℕ) :
    ratT^[i + t] x = ratT^[j + t] x := by
  rw [Nat.add_comm i t, Nat.add_comm j t, Function.iterate_add_apply,
    Function.iterate_add_apply, h]

/-- Common-index form of manuscript `thm:product`: two points of `ℚ ∩ ℤ₂`
with complementary infinite parity itineraries repeat at the same pair of
times. -/
theorem complementary_rational_common_repeat {x y : ℚ} (hx : OddDen x) (hy : OddDen y)
    (hpar : ∀ n : ℕ, ratParity (ratT^[n] x) ≠ ratParity (ratT^[n] y)) :
    ∃ i j : ℕ, i < j ∧ ratT^[i] x = ratT^[j] x ∧ ratT^[i] y = ratT^[j] y := by
  have hqx : (x.den : ℤ) % 2 = 1 := by
    unfold OddDen at hx
    omega
  have hqy : (y.den : ℤ) % 2 = 1 := by
    unfold OddDen at hy
    omega
  have hp : ∀ i : ℕ, scalarOrbit (x.den : ℤ) x.num i % 2 ≠
      scalarOrbit (y.den : ℤ) y.num i % 2 := by
    intro i
    have h := hpar i
    rwa [ratT_iterate_eq hx, ratT_iterate_eq hy, ratParity_div hqx, ratParity_div hqy] at h
  obtain ⟨⟨i, j, hij, h1⟩, -⟩ := complementary_both_periodic hqx hqy hp
  have h2 := complement_repeat_of_repeat (x.den : ℤ) (y.den : ℤ) x.num y.num hqy hp i j h1
  exact ⟨i, j, hij, by rw [ratT_iterate_eq hx, ratT_iterate_eq hx, h1],
    by rw [ratT_iterate_eq hy, ratT_iterate_eq hy, h2]⟩

/-- Target 4, manuscript `thm:product` (complementary rational product
descent): two points of `ℚ ∩ ℤ₂` whose infinite scalar parity itineraries
under `T` are complementary both have eventually periodic orbits. -/
theorem complementary_rational_both_periodic {x y : ℚ} (hx : OddDen x) (hy : OddDen y)
    (hpar : ∀ n : ℕ, ratParity (ratT^[n] x) ≠ ratParity (ratT^[n] y)) :
    (∃ i j : ℕ, i < j ∧ ratT^[i] x = ratT^[j] x) ∧
      (∃ i j : ℕ, i < j ∧ ratT^[i] y = ratT^[j] y) := by
  obtain ⟨i, j, hij, h1, h2⟩ := complementary_rational_common_repeat hx hy hpar
  exact ⟨⟨i, j, hij, h1⟩, ⟨i, j, hij, h2⟩⟩

/-- The hypotheses of `complementary_rational_both_periodic` are
satisfiable: `0` has the all-even itinerary and `-1` the all-odd one. -/
theorem complementary_rational_hypotheses_satisfiable :
    OddDen 0 ∧ OddDen (-1) ∧
      ∀ n : ℕ, ratParity (ratT^[n] 0) ≠ ratParity (ratT^[n] (-1)) := by
  have h0 : ratT 0 = 0 := by
    have h := ratT_intCast 0
    simpa [scalarStep] using h
  have h1 : ratT (-1) = -1 := by
    have h := ratT_intCast (-1)
    simpa [scalarStep] using h
  refine ⟨oddDen_intCast 0, ?_, fun n => ?_⟩
  · have h := oddDen_intCast (-1)
    simpa using h
  · rw [Function.iterate_fixed h0, Function.iterate_fixed h1]
    have e0 : ratParity 0 = 0 := by
      have h := ratParity_intCast 0
      simpa using h
    have e1 : ratParity (-1) = 1 := by
      have h := ratParity_intCast (-1)
      simpa using h
    rw [e0, e1]
    decide

#print axioms oddDen_div
#print axioms ratParity_div
#print axioms ratT_div
#print axioms ratT_iterate_div
#print axioms oddDen_ratT
#print axioms ratT_intCast
#print axioms ratT_repeat_iff_scalarEventuallyPeriodic
#print axioms complementary_rational_common_repeat
#print axioms complementary_rational_both_periodic
#print axioms complementary_rational_hypotheses_satisfiable

/-! ## Part 2: the lattice map on rational Eisenstein points -/

/-- Rational Eisenstein points `a + bω` with odd denominators in both
coordinates. -/
def OddDen₂ (z : ℚ × ℚ) : Prop := z.1.den % 2 = 1 ∧ z.2.den % 2 = 1

theorem OddDen₂.fst {z : ℚ × ℚ} (hz : OddDen₂ z) : OddDen z.1 := hz.1

theorem OddDen₂.snd {z : ℚ × ℚ} (hz : OddDen₂ z) : OddDen z.2 := hz.2

/-- The lattice map `F` of the manuscript (equation `eq:pair`) on rational
coordinate pairs, the branch being selected by the two numerator parities. -/
def ratStep (z : ℚ × ℚ) : ℚ × ℚ :=
  if z.1.num % 2 = 0 then
    (if z.2.num % 2 = 0 then (z.1/2, z.2/2) else (3*z.1/2, (3*z.2+1)/2))
  else
    (if z.2.num % 2 = 0 then ((3*z.1+1)/2, 3*z.2/2) else ((3*z.1-1)/2, (3*z.2-1)/2))

/-- The binary itinerary digit: `false` exactly on the residue class zero
modulo two. -/
def ratBinaryOdd (z : ℚ × ℚ) : Bool := decide (¬ (z.1.num % 2 = 0 ∧ z.2.num % 2 = 0))

private theorem cast_ediv_two {n : ℤ} (h : n % 2 = 0) : ((n / 2 : ℤ) : ℚ) = (n : ℚ) / 2 := by
  have h2 : 2 * (n / 2) = n := by omega
  have h3 : (2 : ℚ) * ((n / 2 : ℤ) : ℚ) = n := by exact_mod_cast h2
  linarith

/-- Target 6a: `ratStep` is represented by `numeratorStep q` for every odd
common denominator `q`. -/
theorem ratStep_div {q : ℤ} (hq : q % 2 = 1) (z : Point) :
    ratStep ((z.1 : ℚ) / q, (z.2 : ℚ) / q) =
      (((numeratorStep q z).1 : ℚ) / q, ((numeratorStep q z).2 : ℚ) / q) := by
  rcases z with ⟨a, b⟩
  have hq0 : (q : ℚ) ≠ 0 := cast_ne_zero_of_odd hq
  have ha : ((a : ℚ) / q).num % 2 = a % 2 := ratParity_div hq a
  have hb : ((b : ℚ) / q).num % 2 = b % 2 := ratParity_div hq b
  by_cases ha2 : a % 2 = 0 <;> by_cases hb2 : b % 2 = 0
  · simp only [ratStep, numeratorStep, ha, hb, ha2, hb2, ite_true]
    rw [cast_ediv_two ha2, cast_ediv_two hb2]
    refine Prod.ext ?_ ?_ <;> simp only <;> field_simp
  · simp only [ratStep, numeratorStep, ha, hb, ha2, hb2, ite_true, ite_false]
    rw [cast_ediv_two (n := 3 * a) (by omega), cast_ediv_two (n := 3 * b + q) (by omega)]
    refine Prod.ext ?_ ?_ <;> simp only <;> push_cast <;> field_simp
  · simp only [ratStep, numeratorStep, ha, hb, ha2, hb2, ite_true, ite_false]
    rw [cast_ediv_two (n := 3 * a + q) (by omega), cast_ediv_two (n := 3 * b) (by omega)]
    refine Prod.ext ?_ ?_ <;> simp only <;> push_cast <;> field_simp
  · simp only [ratStep, numeratorStep, ha, hb, ha2, hb2, ite_false]
    rw [cast_ediv_two (n := 3 * a - q) (by omega), cast_ediv_two (n := 3 * b - q) (by omega)]
    refine Prod.ext ?_ ?_ <;> simp only <;> push_cast <;> field_simp

/-- Target 6b: the binary digit is independent of the representation. -/
theorem ratBinaryOdd_div {q : ℤ} (hq : q % 2 = 1) (z : Point) :
    ratBinaryOdd ((z.1 : ℚ) / q, (z.2 : ℚ) / q) = binaryOdd z := by
  have ha : ((z.1 : ℚ) / q).num % 2 = z.1 % 2 := ratParity_div hq z.1
  have hb : ((z.2 : ℚ) / q).num % 2 = z.2 % 2 := ratParity_div hq z.2
  simp only [ratBinaryOdd, binaryOdd, ha, hb]

theorem oddDen₂_div {q : ℤ} (hq : q % 2 = 1) (z : Point) :
    OddDen₂ ((z.1 : ℚ) / q, (z.2 : ℚ) / q) :=
  ⟨oddDen_div hq z.1, oddDen_div hq z.2⟩

/-- Target 6d: iterates of `ratStep` are represented by `numeratorOrbit q`. -/
theorem ratStep_iterate_div {q : ℤ} (hq : q % 2 = 1) (z : Point) (n : ℕ) :
    ratStep^[n] ((z.1 : ℚ) / q, (z.2 : ℚ) / q) =
      (((numeratorOrbit q z n).1 : ℚ) / q, ((numeratorOrbit q z n).2 : ℚ) / q) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, ratStep_div hq]
    rfl

/-- Target 7: a rational point with odd coordinate denominators has a
common positive odd denominator. -/
theorem oddDen₂_common_den {z : ℚ × ℚ} (hz : OddDen₂ z) :
    ∃ (q : ℤ) (w : Point), q % 2 = 1 ∧ 0 < q ∧ z = ((w.1 : ℚ) / q, (w.2 : ℚ) / q) := by
  obtain ⟨h1, h2⟩ := hz
  have hd1 : (z.1.den : ℚ) ≠ 0 := by exact_mod_cast z.1.den_nz
  have hd2 : (z.2.den : ℚ) ≠ 0 := by exact_mod_cast z.2.den_nz
  have e1 : z.1 * (z.1.den : ℚ) = z.1.num := Rat.mul_den_eq_num z.1
  have e2 : z.2 * (z.2.den : ℚ) = z.2.num := Rat.mul_den_eq_num z.2
  refine ⟨(z.1.den : ℤ) * (z.2.den : ℤ), (z.1.num * z.2.den, z.2.num * z.1.den), ?_, ?_, ?_⟩
  · rw [Int.mul_emod]
    have h1' : (z.1.den : ℤ) % 2 = 1 := by omega
    have h2' : (z.2.den : ℤ) % 2 = 1 := by omega
    rw [h1', h2']
    rfl
  · have p1 : (0 : ℤ) < z.1.den := by exact_mod_cast z.1.den_pos
    have p2 : (0 : ℤ) < z.2.den := by exact_mod_cast z.2.den_pos
    exact Int.mul_pos p1 p2
  · refine Prod.ext ?_ ?_
    · simp only
      push_cast
      rw [← e1]
      field_simp
    · simp only
      push_cast
      rw [← e2]
      field_simp

/-- Target 6c: rational Eisenstein points with odd denominators are closed
under `ratStep`. -/
theorem oddDen₂_ratStep {z : ℚ × ℚ} (hz : OddDen₂ z) : OddDen₂ (ratStep z) := by
  obtain ⟨q, w, hq, -, rfl⟩ := oddDen₂_common_den hz
  rw [ratStep_div hq]
  exact oddDen₂_div hq _

theorem oddDen₂_ratStep_iterate {z : ℚ × ℚ} (hz : OddDen₂ z) (n : ℕ) :
    OddDen₂ (ratStep^[n] z) := by
  induction n with
  | zero => exact hz
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact oddDen₂_ratStep ih

/-- Target 6e: on integer points `ratStep` is the lattice map `step`. -/
theorem ratStep_intCast (z : Point) :
    ratStep ((z.1 : ℚ), (z.2 : ℚ)) = (((step z).1 : ℚ), ((step z).2 : ℚ)) := by
  have h := ratStep_div (q := 1) (by decide) z
  rw [numeratorStep_one] at h
  simpa using h

private theorem numeratorOrbit_one (z : Point) (n : ℕ) : numeratorOrbit 1 z n = orbit z n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change numeratorStep 1 (numeratorOrbit 1 z n) = step (orbit z n)
    rw [ih, numeratorStep_one]

theorem ratStep_iterate_intCast (z : Point) (n : ℕ) :
    ratStep^[n] ((z.1 : ℚ), (z.2 : ℚ)) = (((orbit z n).1 : ℚ), ((orbit z n).2 : ℚ)) := by
  have h := ratStep_iterate_div (q := 1) (by decide) z n
  rw [numeratorOrbit_one] at h
  simpa using h

theorem ratBinaryOdd_intCast (z : Point) :
    ratBinaryOdd ((z.1 : ℚ), (z.2 : ℚ)) = binaryOdd z := by
  have h := ratBinaryOdd_div (q := 1) (by decide) z
  simpa using h

/-- Faithfulness: with a fixed odd common denominator, coincidence of
rational states is coincidence of numerator pairs. -/
theorem ratStep_iterate_div_eq_iff {q : ℤ} (hq : q % 2 = 1) (z : Point) (i j : ℕ) :
    ratStep^[i] ((z.1 : ℚ) / q, (z.2 : ℚ) / q) = ratStep^[j] ((z.1 : ℚ) / q, (z.2 : ℚ) / q) ↔
      numeratorOrbit q z i = numeratorOrbit q z j := by
  have hq0 : (q : ℚ) ≠ 0 := cast_ne_zero_of_odd hq
  rw [ratStep_iterate_div hq, ratStep_iterate_div hq, Prod.ext_iff, Prod.ext_iff]
  simp only [div_left_inj' hq0, Int.cast_inj]

theorem ratStep_repeat_persists {z : ℚ × ℚ} {i j : ℕ}
    (h : ratStep^[i] z = ratStep^[j] z) (t : ℕ) :
    ratStep^[i + t] z = ratStep^[j + t] z := by
  rw [Nat.add_comm i t, Nat.add_comm j t, Function.iterate_add_apply,
    Function.iterate_add_apply, h]

/-- Target 8, rational clause of manuscript `thm:subcritical` in its
discrete hypothesis form: a rational Eisenstein point with odd coordinate
denominators whose binary itinerary is subcritical has a repeating orbit. -/
theorem rational_point_subcritical_repeat {z : ℚ × ℚ} (hz : OddDen₂ z)
    (hs : Subcritical (fun n => ratBinaryOdd (ratStep^[n] z))) :
    ∃ i j : ℕ, i < j ∧ ratStep^[i] z = ratStep^[j] z := by
  obtain ⟨q, w, hq, -, rfl⟩ := oddDen₂_common_den hz
  have hcode : (fun n => ratBinaryOdd (ratStep^[n] ((w.1 : ℚ) / q, (w.2 : ℚ) / q))) =
      fun i => binaryOdd (numeratorOrbit q w i) := by
    funext n
    rw [ratStep_iterate_div hq, ratBinaryOdd_div hq]
  rw [hcode] at hs
  obtain ⟨i, j, hij, h⟩ := rational_subcritical_repeat hq w hs
  exact ⟨i, j, hij, (ratStep_iterate_div_eq_iff hq w i j).mpr h⟩

/-- Contrapositive form used in the manuscript: a rational state whose
orbit never repeats does not have a subcritical binary itinerary. -/
theorem not_subcritical_of_rational_no_repeat {z : ℚ × ℚ} (hz : OddDen₂ z)
    (hn : ∀ i j : ℕ, i < j → ratStep^[i] z ≠ ratStep^[j] z) :
    ¬ Subcritical (fun n => ratBinaryOdd (ratStep^[n] z)) := by
  intro hs
  obtain ⟨i, j, hij, h⟩ := rational_point_subcritical_repeat hz hs
  exact hn i j hij h

/-- Under the subcritical hypothesis the binary itinerary of a rational
state is eventually periodic. -/
theorem rational_point_subcritical_code_periodic {z : ℚ × ℚ} (hz : OddDen₂ z)
    (hs : Subcritical (fun n => ratBinaryOdd (ratStep^[n] z))) :
    ∃ i j : ℕ, i < j ∧
      ∀ t : ℕ, ratBinaryOdd (ratStep^[i + t] z) = ratBinaryOdd (ratStep^[j + t] z) := by
  obtain ⟨i, j, hij, h⟩ := rational_point_subcritical_repeat hz hs
  exact ⟨i, j, hij, fun t => by rw [ratStep_repeat_persists h t]⟩

/-- Second sentence of manuscript `thm:subcritical`, discrete hypothesis
form: a subcritical binary word which is not eventually periodic is the
binary itinerary of no rational state. -/
theorem no_rational_state_of_subcritical_aperiodic (w : ℕ → Bool) (hs : Subcritical w)
    (hw : ∀ i j : ℕ, i < j → ∃ t : ℕ, w (i + t) ≠ w (j + t))
    (z : ℚ × ℚ) (hz : OddDen₂ z) :
    ¬ ∀ n : ℕ, ratBinaryOdd (ratStep^[n] z) = w n := by
  intro h
  have hcode : (fun n => ratBinaryOdd (ratStep^[n] z)) = w := funext h
  rw [← hcode] at hs
  obtain ⟨i, j, hij, hp⟩ := rational_point_subcritical_code_periodic hz hs
  obtain ⟨t, ht⟩ := hw i j hij
  exact ht (by rw [← h, ← h, hp t])

#print axioms ratStep_div
#print axioms ratBinaryOdd_div
#print axioms ratStep_iterate_div
#print axioms oddDen₂_common_den
#print axioms oddDen₂_ratStep
#print axioms ratStep_intCast
#print axioms ratStep_iterate_div_eq_iff
#print axioms rational_point_subcritical_repeat
#print axioms not_subcritical_of_rational_no_repeat
#print axioms rational_point_subcritical_code_periodic
#print axioms no_rational_state_of_subcritical_aperiodic

/-! ## Part 3: comparison with Mathlib's 2-adic integers

This justifies the names: `OddDen` is membership in `ℤ₂`, `ratParity` is
the residue modulo two, and `ratT` is the restriction of the 2-adic
shortened Collatz map. -/

/-- Target 5a: a rational has odd reduced denominator exactly when it is a
2-adic integer. -/
theorem oddDen_iff_padic_norm_le_one (x : ℚ) : OddDen x ↔ ‖(x : ℚ_[2])‖ ≤ 1 := by
  unfold OddDen
  constructor
  · intro h
    exact Padic.norm_rat_le_one (by omega)
  · intro h
    have hu : ‖((x.den : ℕ) : ℤ_[2])‖ = 1 :=
      PadicInt.isUnit_iff.1 (PadicInt.isUnit_den x h)
    rw [PadicInt.norm_natCast_eq_one_iff] at hu
    have hnd : ¬ 2 ∣ x.den := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mp hu
    omega

/-- The element of `ℤ₂` given by a rational with odd denominator. -/
noncomputable def ratToPadicInt (x : ℚ) (hx : OddDen x) : ℤ_[2] :=
  ⟨(x : ℚ_[2]), (oddDen_iff_padic_norm_le_one x).mp hx⟩

theorem coe_ratToPadicInt (x : ℚ) (hx : OddDen x) :
    ((ratToPadicInt x hx : ℤ_[2]) : ℚ_[2]) = (x : ℚ_[2]) := rfl

theorem ratToPadicInt_injective {x y : ℚ} (hx : OddDen x) (hy : OddDen y)
    (h : ratToPadicInt x hx = ratToPadicInt y hy) : x = y := by
  have h' : ((x : ℚ) : ℚ_[2]) = ((y : ℚ) : ℚ_[2]) :=
    congrArg (fun z : ℤ_[2] => (z : ℚ_[2])) h
  exact Rat.cast_injective h'

/-- Target 5b: `ratParity` is the residue modulo two of the 2-adic integer. -/
theorem toZMod_ratToPadicInt (x : ℚ) (hx : OddDen x) :
    PadicInt.toZMod (ratToPadicInt x hx) = ((ratParity x : ℤ) : ZMod 2) := by
  have hmul : ratToPadicInt x hx * ((x.den : ℕ) : ℤ_[2]) = ((x.num : ℤ) : ℤ_[2]) := by
    apply PadicInt.ext
    rw [PadicInt.coe_mul, PadicInt.coe_natCast, PadicInt.coe_intCast, coe_ratToPadicInt]
    have h := Rat.mul_den_eq_num x
    exact_mod_cast congrArg (fun r : ℚ => (r : ℚ_[2])) h
  have h2 := congrArg (PadicInt.toZMod (p := 2)) hmul
  rw [map_mul, map_natCast, map_intCast] at h2
  have hden : ((x.den : ℕ) : ZMod 2) = 1 := by
    unfold OddDen at hx
    rw [← ZMod.natCast_mod, hx]
    rfl
  rw [hden, mul_one] at h2
  rw [h2]
  unfold ratParity
  exact_mod_cast (ZMod.intCast_mod x.num 2).symm

/-- The same statement, read as an integer in `{0, 1}`. -/
theorem ratParity_eq_toZMod_val (x : ℚ) (hx : OddDen x) :
    ratParity x = ((PadicInt.toZMod (ratToPadicInt x hx)).val : ℤ) := by
  rw [toZMod_ratToPadicInt]
  unfold ratParity
  rcases Int.emod_two_eq_zero_or_one x.num with h | h <;> rw [h] <;> rfl

private theorem padic_half_norm_le_one {w : ℤ_[2]} (h : PadicInt.toZMod w = 0) :
    ‖(w : ℚ_[2]) / 2‖ ≤ 1 := by
  have hk : w ∈ RingHom.ker (PadicInt.toZMod (p := 2)) := RingHom.mem_ker.mpr h
  rw [PadicInt.ker_toZMod, PadicInt.maximalIdeal_eq_span_p, Ideal.mem_span_singleton] at hk
  obtain ⟨c, rfl⟩ := hk
  have e : (((2 : ℕ) : ℤ_[2]) * c : ℤ_[2]) / (2 : ℚ_[2]) = (c : ℚ_[2]) := by
    rw [PadicInt.coe_mul, PadicInt.coe_natCast]
    push_cast
    field_simp
  rw [e]
  exact c.2

private theorem zmod_two_odd_branch : ∀ a : ZMod 2, a ≠ 0 → 3 * a + 1 = 0 := by decide

private theorem padicInt_coe_ofNat (n : ℕ) [n.AtLeastTwo] :
    ((OfNat.ofNat n : ℤ_[2]) : ℚ_[2]) = OfNat.ofNat n := by
  rw [← Nat.cast_ofNat (R := ℤ_[2]), PadicInt.coe_natCast, Nat.cast_ofNat]

/-- The value in `ℚ₂` of the shortened Collatz map on `ℤ₂`: `z/2` on the
residue class zero and `(3z+1)/2` on the residue class one. -/
noncomputable def padicTval (z : ℤ_[2]) : ℚ_[2] :=
  if PadicInt.toZMod z = 0 then (z : ℚ_[2]) / 2 else (3 * (z : ℚ_[2]) + 1) / 2

theorem padicTval_norm_le_one (z : ℤ_[2]) : ‖padicTval z‖ ≤ 1 := by
  unfold padicTval
  by_cases h : PadicInt.toZMod z = 0
  · rw [ite_eq_left h]
    exact padic_half_norm_le_one h
  · rw [ite_eq_right h]
    have h1 : PadicInt.toZMod (3 * z + 1) = 0 := by
      rw [map_add, map_mul, map_one, map_ofNat]
      exact zmod_two_odd_branch _ h
    have h2 := padic_half_norm_le_one h1
    rwa [PadicInt.coe_add, PadicInt.coe_mul, PadicInt.coe_one, padicInt_coe_ofNat] at h2

/-- The shortened Collatz map on the 2-adic integers. -/
noncomputable def padicT (z : ℤ_[2]) : ℤ_[2] := ⟨padicTval z, padicTval_norm_le_one z⟩

theorem coe_padicT (z : ℤ_[2]) : ((padicT z : ℤ_[2]) : ℚ_[2]) = padicTval z := rfl

theorem coe_padicT_of_even {z : ℤ_[2]} (h : PadicInt.toZMod z = 0) :
    ((padicT z : ℤ_[2]) : ℚ_[2]) = (z : ℚ_[2]) / 2 := by
  rw [coe_padicT, padicTval, ite_eq_left h]

theorem coe_padicT_of_odd {z : ℤ_[2]} (h : PadicInt.toZMod z ≠ 0) :
    ((padicT z : ℤ_[2]) : ℚ_[2]) = (3 * (z : ℚ_[2]) + 1) / 2 := by
  rw [coe_padicT, padicTval, ite_eq_right h]

/-- `padicT` halves the residue class zero. -/
theorem two_mul_padicT_of_even {z : ℤ_[2]} (h : PadicInt.toZMod z = 0) :
    2 * padicT z = z := by
  apply PadicInt.ext
  rw [PadicInt.coe_mul, coe_padicT_of_even h, padicInt_coe_ofNat]
  field_simp

/-- `padicT` is `(3z+1)/2` on the residue class one. -/
theorem two_mul_padicT_of_odd {z : ℤ_[2]} (h : PadicInt.toZMod z ≠ 0) :
    2 * padicT z = 3 * z + 1 := by
  apply PadicInt.ext
  rw [PadicInt.coe_mul, coe_padicT_of_odd h, PadicInt.coe_add, PadicInt.coe_mul,
    PadicInt.coe_one, padicInt_coe_ofNat, padicInt_coe_ofNat]
  field_simp

/-- Target 5c: `ratT` is the restriction of the 2-adic shortened Collatz
map to `ℚ ∩ ℤ₂`. -/
theorem padicT_ratToPadicInt (x : ℚ) (hx : OddDen x) :
    padicT (ratToPadicInt x hx) = ratToPadicInt (ratT x) (oddDen_ratT hx) := by
  have hres := toZMod_ratToPadicInt x hx
  unfold ratParity at hres
  apply PadicInt.ext
  rw [coe_ratToPadicInt]
  rcases Int.emod_two_eq_zero_or_one x.num with h | h
  · have hz : PadicInt.toZMod (ratToPadicInt x hx) = 0 := by
      rw [hres, h]
      rfl
    rw [coe_padicT_of_even hz, coe_ratToPadicInt, ratT, ite_eq_left h]
    push_cast
    rfl
  · have hz : PadicInt.toZMod (ratToPadicInt x hx) ≠ 0 := by
      rw [hres, h]
      decide
    rw [coe_padicT_of_odd hz, coe_ratToPadicInt, ratT, ite_eq_right (by omega)]
    push_cast
    rfl

/-- Iterated form of the comparison, stated in `ℚ₂`. -/
theorem coe_padicT_iterate_ratToPadicInt (x : ℚ) (hx : OddDen x) (n : ℕ) :
    ((padicT^[n] (ratToPadicInt x hx) : ℤ_[2]) : ℚ_[2]) = ((ratT^[n] x : ℚ) : ℚ_[2]) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have e : padicT^[n] (ratToPadicInt x hx) =
        ratToPadicInt (ratT^[n] x) (oddDen_ratT_iterate hx n) := PadicInt.ext ih
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', e, padicT_ratToPadicInt,
      coe_ratToPadicInt]

theorem padicT_iterate_ratToPadicInt (x : ℚ) (hx : OddDen x) (n : ℕ) :
    padicT^[n] (ratToPadicInt x hx) =
      ratToPadicInt (ratT^[n] x) (oddDen_ratT_iterate hx n) :=
  PadicInt.ext (coe_padicT_iterate_ratToPadicInt x hx n)

#print axioms oddDen_iff_padic_norm_le_one
#print axioms toZMod_ratToPadicInt
#print axioms ratParity_eq_toZMod_val
#print axioms two_mul_padicT_of_even
#print axioms two_mul_padicT_of_odd
#print axioms padicT_ratToPadicInt
#print axioms padicT_iterate_ratToPadicInt

/-! ## Part 4: the lattice map on `ℤ₂ × ℤ₂`

Coordinate form of the map `F` on `ℤ₂[ω]`, and the statement that `ratStep`
is its restriction to the rational points. -/

theorem oddDen₂_iff_padic_norm_le_one (z : ℚ × ℚ) :
    OddDen₂ z ↔ ‖(z.1 : ℚ_[2])‖ ≤ 1 ∧ ‖(z.2 : ℚ_[2])‖ ≤ 1 :=
  and_congr (oddDen_iff_padic_norm_le_one z.1) (oddDen_iff_padic_norm_le_one z.2)

theorem toZMod_ratToPadicInt_eq_zero_iff (x : ℚ) (hx : OddDen x) :
    PadicInt.toZMod (ratToPadicInt x hx) = 0 ↔ x.num % 2 = 0 := by
  rw [toZMod_ratToPadicInt]
  unfold ratParity
  rcases Int.emod_two_eq_zero_or_one x.num with h | h <;> rw [h] <;> decide

private theorem zmod_two_branches :
    ∀ a : ZMod 2, (a = 0 → 3 * a = 0) ∧ (a ≠ 0 → 3 * a - 1 = 0) := by decide

private theorem padic_three_half_norm_le_one {w : ℤ_[2]} (h : PadicInt.toZMod w = 0) :
    ‖3 * (w : ℚ_[2]) / 2‖ ≤ 1 := by
  have h1 : PadicInt.toZMod (3 * w) = 0 := by
    rw [map_mul, map_ofNat]
    exact (zmod_two_branches _).1 h
  have h2 := padic_half_norm_le_one h1
  rwa [PadicInt.coe_mul, padicInt_coe_ofNat] at h2

private theorem padic_plus_half_norm_le_one {w : ℤ_[2]} (h : PadicInt.toZMod w ≠ 0) :
    ‖(3 * (w : ℚ_[2]) + 1) / 2‖ ≤ 1 := by
  have h1 : PadicInt.toZMod (3 * w + 1) = 0 := by
    rw [map_add, map_mul, map_one, map_ofNat]
    exact zmod_two_odd_branch _ h
  have h2 := padic_half_norm_le_one h1
  rwa [PadicInt.coe_add, PadicInt.coe_mul, PadicInt.coe_one, padicInt_coe_ofNat] at h2

private theorem padic_minus_half_norm_le_one {w : ℤ_[2]} (h : PadicInt.toZMod w ≠ 0) :
    ‖(3 * (w : ℚ_[2]) - 1) / 2‖ ≤ 1 := by
  have h1 : PadicInt.toZMod (3 * w - 1) = 0 := by
    rw [map_sub, map_mul, map_one, map_ofNat]
    exact (zmod_two_branches _).2 h
  have h2 := padic_half_norm_le_one h1
  rwa [PadicInt.coe_sub, PadicInt.coe_mul, PadicInt.coe_one, padicInt_coe_ofNat] at h2

/-- Coordinates in `ℚ₂` of the lattice map on `ℤ₂ × ℤ₂` (manuscript
equation `eq:pair`, branches selected by the residues modulo two). -/
noncomputable def padicStepVal (z : ℤ_[2] × ℤ_[2]) : ℚ_[2] × ℚ_[2] :=
  if PadicInt.toZMod z.1 = 0 then
    (if PadicInt.toZMod z.2 = 0 then ((z.1 : ℚ_[2]) / 2, (z.2 : ℚ_[2]) / 2)
      else (3 * (z.1 : ℚ_[2]) / 2, (3 * (z.2 : ℚ_[2]) + 1) / 2))
  else
    (if PadicInt.toZMod z.2 = 0 then ((3 * (z.1 : ℚ_[2]) + 1) / 2, 3 * (z.2 : ℚ_[2]) / 2)
      else ((3 * (z.1 : ℚ_[2]) - 1) / 2, (3 * (z.2 : ℚ_[2]) - 1) / 2))

theorem padicStepVal_norm_le_one (z : ℤ_[2] × ℤ_[2]) :
    ‖(padicStepVal z).1‖ ≤ 1 ∧ ‖(padicStepVal z).2‖ ≤ 1 := by
  unfold padicStepVal
  by_cases h1 : PadicInt.toZMod z.1 = 0 <;> by_cases h2 : PadicInt.toZMod z.2 = 0
  · rw [ite_eq_left h1, ite_eq_left h2]
    exact ⟨padic_half_norm_le_one h1, padic_half_norm_le_one h2⟩
  · rw [ite_eq_left h1, ite_eq_right h2]
    exact ⟨padic_three_half_norm_le_one h1, padic_plus_half_norm_le_one h2⟩
  · rw [ite_eq_right h1, ite_eq_left h2]
    exact ⟨padic_plus_half_norm_le_one h1, padic_three_half_norm_le_one h2⟩
  · rw [ite_eq_right h1, ite_eq_right h2]
    exact ⟨padic_minus_half_norm_le_one h1, padic_minus_half_norm_le_one h2⟩

/-- The lattice map on pairs of 2-adic integers. -/
noncomputable def padicStep (z : ℤ_[2] × ℤ_[2]) : ℤ_[2] × ℤ_[2] :=
  (⟨(padicStepVal z).1, (padicStepVal_norm_le_one z).1⟩,
   ⟨(padicStepVal z).2, (padicStepVal_norm_le_one z).2⟩)

theorem coe_padicStep (z : ℤ_[2] × ℤ_[2]) :
    ((((padicStep z).1 : ℤ_[2]) : ℚ_[2]), (((padicStep z).2 : ℤ_[2]) : ℚ_[2])) =
      padicStepVal z := rfl

/-- `ratStep` is the restriction of the 2-adic lattice map to rational
points. -/
theorem padicStep_ratToPadicInt (z : ℚ × ℚ) (hz : OddDen₂ z) :
    padicStep (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd) =
      (ratToPadicInt (ratStep z).1 (oddDen₂_ratStep hz).fst,
       ratToPadicInt (ratStep z).2 (oddDen₂_ratStep hz).snd) := by
  have c1 := toZMod_ratToPadicInt_eq_zero_iff z.1 hz.fst
  have c2 := toZMod_ratToPadicInt_eq_zero_iff z.2 hz.snd
  have key : padicStepVal (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd) =
      (((ratStep z).1 : ℚ_[2]), ((ratStep z).2 : ℚ_[2])) := by
    simp only [padicStepVal, ratStep, c1, c2]
    split_ifs <;> push_cast <;> rfl
  refine Prod.ext (PadicInt.ext ?_) (PadicInt.ext ?_)
  · exact congrArg Prod.fst key
  · exact congrArg Prod.snd key

/-- The binary digit of a rational point is read off from the two residues
modulo two. -/
theorem ratBinaryOdd_eq_toZMod (z : ℚ × ℚ) (hz : OddDen₂ z) :
    ratBinaryOdd z = decide (¬ (PadicInt.toZMod (ratToPadicInt z.1 hz.fst) = 0 ∧
      PadicInt.toZMod (ratToPadicInt z.2 hz.snd) = 0)) := by
  unfold ratBinaryOdd
  simp only [toZMod_ratToPadicInt_eq_zero_iff]

/-- Iterated form: the 2-adic lattice orbit of a rational point is its
`ratStep` orbit. -/
theorem coe_padicStep_iterate_ratToPadicInt (z : ℚ × ℚ) (hz : OddDen₂ z) (n : ℕ) :
    ((((padicStep^[n] (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd)).1 : ℤ_[2]) : ℚ_[2]),
     (((padicStep^[n] (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd)).2 : ℤ_[2]) : ℚ_[2])) =
      (((ratStep^[n] z).1 : ℚ_[2]), ((ratStep^[n] z).2 : ℚ_[2])) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hn := oddDen₂_ratStep_iterate hz n
    have e : padicStep^[n] (ratToPadicInt z.1 hz.fst, ratToPadicInt z.2 hz.snd) =
        (ratToPadicInt (ratStep^[n] z).1 hn.fst, ratToPadicInt (ratStep^[n] z).2 hn.snd) :=
      Prod.ext (PadicInt.ext (congrArg Prod.fst ih)) (PadicInt.ext (congrArg Prod.snd ih))
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', e,
      padicStep_ratToPadicInt _ hn]
    rfl

#print axioms oddDen₂_iff_padic_norm_le_one
#print axioms padicStep_ratToPadicInt
#print axioms coe_padicStep_iterate_ratToPadicInt
#print axioms ratBinaryOdd_eq_toZMod

end ColoredCarry
