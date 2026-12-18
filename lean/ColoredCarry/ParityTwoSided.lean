import ColoredCarry.ParityCoding
import ColoredCarry.GlobalClock
import Mathlib.Tactic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Pi
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-!
# Two-sided parity coding and the finite certification variant

Formalization of the sentences following Theorem `thm:product` in
`paper/colored_carry_geometry.tex` (line 778, "A finite certification
variant follows from the classical parity coding …").

Rational states `x/q` with a fixed odd denominator `q` are followed through
their numerators, `scalarOrbit q x i` (`ColoredCarry/Symbolic.lean`); the
parity digit of the state at time `i` is `scalarOrbit q x i % 2`.

Contents.
* `scalar_parity_prefix_of_dvd`: the converse of `scalar_parity_prefix_dvd`
  (`ColoredCarry/ParityCoding.lean`), for every integer denominator
  parameter `q`.
* `scalar_parity_prefix_iff`: **two-sided parity coding** for a general odd
  denominator: the first `n` parities agree iff `2^n ∣ x − y`.
* `parityWord`, `parityWord_eq_iff`, `parityWord_emod`,
  `parityWord_residue_bijective`, `parityWord_existsUnique`,
  `scalar_parity_word_existsUnique`: the first-`n`-parity map is a bijection
  from the residues `0 ≤ x < 2^n` onto the words of length `n`, and it is
  constant exactly on residue classes modulo `2^n`.
* `scalar_parity_first_disagreement_same_den`,
  `scalar_parity_prefix_iff_two_den`, `scalar_parity_first_disagreement`,
  `scalar_parity_first_disagreement_padic`: for odd denominators `q, r` and
  `r x − q y ≠ 0` the parity digits of `x/q` and `y/r` first disagree at index
  `v_2(r x − q y)` (indices starting at zero).
* `complement_certificate_fail_at`, `complement_certificate_fail`,
  `complement_certificate_fail_padic`: if the proposed complementary orbit
  repeats at `a < b` while `d = X_b − X_a ≠ 0`, complementarity fails within
  the first `b + v_2(d) + 1` digits (more precisely at index `a + v_2(d)` or
  `b + v_2(d)`).
* `complement_certificate_forever`: if both orbits repeat at `a < b`,
  complementarity on the first `b` digits implies complementarity forever.
* `complement_certificate_iff`: the resulting finite test.
* `complement_certificate_instance`, `complement_certificate_fail_instance`:
  concrete instances of both cases (non-vacuity).

Limits. Everything is stated for numerators over fixed odd denominators, as
in the manuscript's proof ("after clearing denominators"); no statement about
`ℤ₂` or about reduced fractions is made. The manuscript asks for *positive*
odd denominators; positivity is not needed for any statement here, only
oddness (and for some statements not even that; see the docstrings). The
last sentences of the manuscript paragraph ("This is a finite test … not a
bound on the height of a rational complement …", and the equivalence with
absence of divergent trajectories) are commentary and are not formalized.
-/

namespace ColoredCarry

/-! ## Orbit bookkeeping -/

private theorem pts_orbit_add (q x : ℤ) (i j : ℕ) :
    scalarOrbit q (scalarOrbit q x i) j = scalarOrbit q x (i + j) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change scalarStep q (scalarOrbit q (scalarOrbit q x i) j) =
      scalarStep q (scalarOrbit q x (i + j))
    exact congrArg (scalarStep q) ih

private theorem pts_orbit_succ (q x : ℤ) (i : ℕ) :
    scalarOrbit q x (i + 1) = scalarOrbit q (scalarStep q x) i := by
  have h := pts_orbit_add q x 1 i
  rw [Nat.add_comm 1 i] at h
  exact h.symm

private theorem pts_orbit_shift_eq (q x : ℤ) (a b : ℕ)
    (h : scalarOrbit q x a = scalarOrbit q x b) (j : ℕ) :
    scalarOrbit q x (a + j) = scalarOrbit q x (b + j) := by
  rw [← pts_orbit_add, ← pts_orbit_add, h]

/-! ## Two-sided parity coding -/

/-- **Converse of `scalar_parity_prefix_dvd`** (manuscript line 778, "the
classical parity coding"): numerators congruent modulo `2^n` have the same
first `n` parity digits. This direction holds for every integer `q` (no
oddness is used). -/
theorem scalar_parity_prefix_of_dvd (q : ℤ) (n : ℕ) (x y : ℤ)
    (h : (2 : ℤ) ^ n ∣ x - y) :
    ∀ i : ℕ, i < n → scalarOrbit q x i % 2 = scalarOrbit q y i % 2 := by
  induction n generalizing x y with
  | zero => intro i hi; omega
  | succ n ih =>
    obtain ⟨c, hc⟩ := h
    have hm : x - y = 2 * ((2 : ℤ) ^ n * c) := by rw [hc, pow_succ]; ring
    have hdm : (2 : ℤ) ^ n ∣ (2 : ℤ) ^ n * c := Dvd.intro _ rfl
    generalize (2 : ℤ) ^ n * c = m at hm hdm
    have h0 : x % 2 = y % 2 := by omega
    have hstep : (2 : ℤ) ^ n ∣ scalarStep q x - scalarStep q y := by
      rcases Int.emod_two_eq_zero_or_one x with hx | hx
      · have hy : y % 2 = 0 := by omega
        have he : scalarStep q x - scalarStep q y = m := by
          simp only [scalarStep, hx, hy, ↓reduceIte]
          omega
        rw [he]
        exact hdm
      · have hx' : ¬ x % 2 = 0 := by omega
        have hy' : ¬ y % 2 = 0 := by omega
        have he : scalarStep q x - scalarStep q y = 3 * m := by
          simp only [scalarStep, hx', hy', ↓reduceIte]
          omega
        rw [he]
        exact Dvd.dvd.mul_left hdm 3
    intro i hi
    cases i with
    | zero => exact h0
    | succ i =>
      rw [pts_orbit_succ, pts_orbit_succ]
      exact ih _ _ hstep i (by omega)

/-- **Two-sided parity coding for a general odd denominator** (manuscript
line 778, "the classical parity coding"): the first `n` parity digits of the
numerator orbits of `x` and `y` agree if and only if `2^n ∣ x − y`. The
forward direction is `scalar_parity_prefix_dvd`. -/
theorem scalar_parity_prefix_iff (q : ℤ) (hq : q % 2 = 1) (n : ℕ) (x y : ℤ) :
    (∀ i : ℕ, i < n → scalarOrbit q x i % 2 = scalarOrbit q y i % 2) ↔
      (2 : ℤ) ^ n ∣ x - y :=
  ⟨scalar_parity_prefix_dvd q hq n x y, scalar_parity_prefix_of_dvd q n x y⟩

/-! ## Bijection between residues modulo `2^n` and parity words -/

/-- The word of the first `n` parity digits of the numerator orbit of `x`
over the denominator `q` (`true` = odd). -/
def parityWord (q : ℤ) (n : ℕ) (x : ℤ) : Fin n → Bool :=
  fun i => decide (scalarOrbit q x i % 2 = 1)

/-- Unfolding of `parityWord`. -/
theorem parityWord_apply (q : ℤ) (n : ℕ) (x : ℤ) (i : Fin n) :
    parityWord q n x i = true ↔ scalarOrbit q x i % 2 = 1 := by
  simp [parityWord]

/-- Two numerators have the same parity word of length `n` iff they are
congruent modulo `2^n` (two-sided parity coding in word form; manuscript
line 778). -/
theorem parityWord_eq_iff (q : ℤ) (hq : q % 2 = 1) (n : ℕ) (x y : ℤ) :
    parityWord q n x = parityWord q n y ↔ (2 : ℤ) ^ n ∣ x - y := by
  rw [← scalar_parity_prefix_iff q hq n x y]
  constructor
  · intro h i hi
    have h1 := congrFun h ⟨i, hi⟩
    simp only [parityWord, decide_eq_decide] at h1
    by_cases hx : scalarOrbit q x i % 2 = 1
    · rw [hx, h1.mp hx]
    · have hy : ¬ scalarOrbit q y i % 2 = 1 := fun hy => hx (h1.mpr hy)
      omega
  · intro h
    funext i
    have h1 := h i i.isLt
    simp only [parityWord, h1]

/-- The parity word of length `n` only depends on the residue modulo `2^n`
(odd `q` is not needed for this direction). -/
theorem parityWord_emod (q : ℤ) (n : ℕ) (x : ℤ) :
    parityWord q n (x % 2 ^ n) = parityWord q n x := by
  funext i
  have h : (2 : ℤ) ^ n ∣ x % 2 ^ n - x := by
    refine ⟨-(x / 2 ^ n), ?_⟩
    have := Int.emod_add_mul_ediv x ((2 : ℤ) ^ n)
    linear_combination this
  have h1 := scalar_parity_prefix_of_dvd q n _ _ h i i.isLt
  simp only [parityWord, h1]

/-- **The first-`n`-parity map is a bijection from the residues
`{0,…,2^n − 1}` onto the binary words of length `n`** (manuscript proof of
`thm:product` and line 778: "the scalar parity bijection", finite form), for
every odd denominator `q`. Injectivity is two-sided parity coding;
surjectivity follows by counting. -/
theorem parityWord_residue_bijective (q : ℤ) (hq : q % 2 = 1) (n : ℕ) :
    Function.Bijective (fun x : Fin (2 ^ n) => parityWord q n (x.val : ℤ)) := by
  rw [Fintype.bijective_iff_injective_and_card]
  constructor
  · intro x y hxy
    have hd : (2 : ℤ) ^ n ∣ (x.val : ℤ) - (y.val : ℤ) :=
      (parityWord_eq_iff q hq n _ _).mp hxy
    have hx : (x.val : ℤ) < (2 : ℤ) ^ n := by exact_mod_cast x.isLt
    have hy : (y.val : ℤ) < (2 : ℤ) ^ n := by exact_mod_cast y.isLt
    have hx0 : (0 : ℤ) ≤ (x.val : ℤ) := Int.natCast_nonneg _
    have hy0 : (0 : ℤ) ≤ (y.val : ℤ) := Int.natCast_nonneg _
    have habs : |(x.val : ℤ) - (y.val : ℤ)| < (2 : ℤ) ^ n := by
      rw [abs_lt]; constructor <;> linarith
    have h0 := Int.eq_zero_of_abs_lt_dvd hd habs
    apply Fin.ext
    have : (x.val : ℤ) = (y.val : ℤ) := by linarith
    exact_mod_cast this
  · simp

/-- **Every binary word of length `n` is the parity word of exactly one
numerator `0 ≤ x < 2^n`** (existence and uniqueness modulo `2^n`; manuscript
line 778, "the classical parity coding"), for every odd denominator `q`. -/
theorem parityWord_existsUnique (q : ℤ) (hq : q % 2 = 1) (n : ℕ)
    (w : Fin n → Bool) :
    ∃! x : ℤ, 0 ≤ x ∧ x < 2 ^ n ∧ parityWord q n x = w := by
  obtain ⟨x, hx⟩ := (parityWord_residue_bijective q hq n).2 w
  refine ⟨(x.val : ℤ), ⟨Int.natCast_nonneg _, by exact_mod_cast x.isLt, hx⟩, ?_⟩
  rintro y ⟨hy0, hy1, hyw⟩
  have hd : (2 : ℤ) ^ n ∣ y - (x.val : ℤ) :=
    (parityWord_eq_iff q hq n _ _).mp (hyw.trans hx.symm)
  have hx1 : (x.val : ℤ) < (2 : ℤ) ^ n := by exact_mod_cast x.isLt
  have hx0 : (0 : ℤ) ≤ (x.val : ℤ) := Int.natCast_nonneg _
  have habs : |y - (x.val : ℤ)| < (2 : ℤ) ^ n := by
    rw [abs_lt]; constructor <;> linarith
  have h0 := Int.eq_zero_of_abs_lt_dvd hd habs
  linarith

/-- The same statement written out with parities: for every word `w` of
length `n` there is exactly one `0 ≤ x < 2^n` such that, for all `i < n`,
the state at time `i` is odd iff `w i = true` (manuscript line 778). -/
theorem scalar_parity_word_existsUnique (q : ℤ) (hq : q % 2 = 1) (n : ℕ)
    (w : Fin n → Bool) :
    ∃! x : ℤ, 0 ≤ x ∧ x < 2 ^ n ∧
      ∀ i : Fin n, (scalarOrbit q x i % 2 = 1 ↔ w i = true) := by
  obtain ⟨x, ⟨hx0, hx1, hxw⟩, huniq⟩ := parityWord_existsUnique q hq n w
  refine ⟨x, ⟨hx0, hx1, fun i => ?_⟩, ?_⟩
  · rw [← hxw, parityWord_apply]
  · rintro y ⟨hy0, hy1, hyw⟩
    apply huniq y ⟨hy0, hy1, ?_⟩
    funext i
    have h := hyw i
    cases hw : w i
    · rw [hw] at h
      simp only [parityWord]
      simpa using h
    · rw [hw] at h
      simp only [parityWord]
      simpa using h

/-! ## The first disagreement index -/

/-- First disagreement for a common odd denominator: if `2^v` exactly
divides `x − y`, the parity digits of `x` and `y` agree at all indices `< v`
and differ at index `v` (manuscript line 778 after clearing denominators). -/
theorem scalar_parity_first_disagreement_same_den (q : ℤ) (hq : q % 2 = 1)
    (x y : ℤ) (v : ℕ) (hv : (2 : ℤ) ^ v ∣ x - y)
    (hv' : ¬ (2 : ℤ) ^ (v + 1) ∣ x - y) :
    (∀ i : ℕ, i < v → scalarOrbit q x i % 2 = scalarOrbit q y i % 2) ∧
      scalarOrbit q x v % 2 ≠ scalarOrbit q y v % 2 := by
  refine ⟨scalar_parity_prefix_of_dvd q v x y hv, fun heq => hv' ?_⟩
  apply scalar_parity_prefix_dvd q hq (v + 1) x y
  intro i hi
  rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
  · exact scalar_parity_prefix_of_dvd q v x y hv i h
  · rw [h]; exact heq

private theorem pts_scale_parity_left (q r x : ℤ) (hq : q % 2 = 1)
    (hr : r % 2 = 1) (i : ℕ) :
    scalarOrbit (r * q) (r * x) i % 2 = scalarOrbit q x i % 2 := by
  rw [scalarOrbit_scale r q x hr hq i, Int.mul_emod, hr]
  omega

private theorem pts_scale_parity_right (q r y : ℤ) (hq : q % 2 = 1)
    (hr : r % 2 = 1) (i : ℕ) :
    scalarOrbit (r * q) (q * y) i % 2 = scalarOrbit r y i % 2 := by
  rw [mul_comm r q, scalarOrbit_scale q r y hq hr i, Int.mul_emod, hq]
  omega

private theorem pts_odd_mul (q r : ℤ) (hq : q % 2 = 1) (hr : r % 2 = 1) :
    (r * q) % 2 = 1 := by
  rw [Int.mul_emod, hq, hr]
  rfl

/-- **Two-sided parity coding for two odd denominators**: the first `n`
parity digits of `x/q` and `y/r` agree iff `2^n ∣ r x − q y` (manuscript line
778, "after clearing denominators"). -/
theorem scalar_parity_prefix_iff_two_den (q r x y : ℤ) (hq : q % 2 = 1)
    (hr : r % 2 = 1) (n : ℕ) :
    (∀ i : ℕ, i < n → scalarOrbit q x i % 2 = scalarOrbit r y i % 2) ↔
      (2 : ℤ) ^ n ∣ r * x - q * y := by
  rw [← scalar_parity_prefix_iff (r * q) (pts_odd_mul q r hq hr) n (r * x) (q * y)]
  simp only [pts_scale_parity_left q r x hq hr, pts_scale_parity_right q r y hq hr]

/-- **First disagreement index** (manuscript line 778: "for rational initial
states `x/q` and `y/r` with positive odd denominators and `rx − qy ≠ 0`,
their parity digits first disagree at index `v_2(rx − qy)` (starting at
zero)"), with the valuation expressed by exact divisibility: if
`2^v ∣ r x − q y` and `2^{v+1} ∤ r x − q y`, the parity digits agree at all
indices `< v` and differ at index `v`. Only oddness of `q, r` is used; their
sign is irrelevant. -/
theorem scalar_parity_first_disagreement (q r x y : ℤ) (hq : q % 2 = 1)
    (hr : r % 2 = 1) (v : ℕ) (hv : (2 : ℤ) ^ v ∣ r * x - q * y)
    (hv' : ¬ (2 : ℤ) ^ (v + 1) ∣ r * x - q * y) :
    (∀ i : ℕ, i < v → scalarOrbit q x i % 2 = scalarOrbit r y i % 2) ∧
      scalarOrbit q x v % 2 ≠ scalarOrbit r y v % 2 := by
  have key := scalar_parity_first_disagreement_same_den (r * q)
    (pts_odd_mul q r hq hr) (r * x) (q * y) v hv hv'
  simp only [pts_scale_parity_left q r x hq hr,
    pts_scale_parity_right q r y hq hr] at key
  exact key

private theorem pts_padic_exact (d : ℤ) (hd : d ≠ 0) :
    (2 : ℤ) ^ padicValInt 2 d ∣ d ∧ ¬ (2 : ℤ) ^ (padicValInt 2 d + 1) ∣ d := by
  constructor
  · exact_mod_cast padicValInt_dvd (p := 2) d
  · intro h
    have h2 : ((2 : ℕ) : ℤ) ^ (padicValInt 2 d + 1) ∣ d := by exact_mod_cast h
    rcases (padicValInt_dvd_iff (p := 2) _ _).mp h2 with h0 | h1
    · exact hd h0
    · omega

/-- **First disagreement index, `v_2` form** (manuscript line 778): for odd
`q, r` and `r x − q y ≠ 0`, with `v = v_2(r x − q y) = padicValInt 2 (r x − q y)`,
the parity digits of `x/q` and `y/r` agree at all indices `< v` and differ at
index `v`. -/
theorem scalar_parity_first_disagreement_padic (q r x y : ℤ) (hq : q % 2 = 1)
    (hr : r % 2 = 1) (hne : r * x - q * y ≠ 0) :
    (∀ i : ℕ, i < padicValInt 2 (r * x - q * y) →
        scalarOrbit q x i % 2 = scalarOrbit r y i % 2) ∧
      scalarOrbit q x (padicValInt 2 (r * x - q * y)) % 2 ≠
        scalarOrbit r y (padicValInt 2 (r * x - q * y)) % 2 :=
  scalar_parity_first_disagreement q r x y hq hr _
    (pts_padic_exact _ hne).1 (pts_padic_exact _ hne).2

/-! ## Finite certification of a periodic complement candidate -/

/-- **Certification failure, located** (manuscript line 778: "the original
shifted trajectories disagree at relative index `v_2(d)`, whereas the
proposed shifts are identical"). Let `X_i = scalarOrbit q x i` (`q` odd) be
the original numerator orbit and `Y_i = scalarOrbit r y i` a proposed
complement with `Y_a = Y_b`. If `2^v` exactly divides `d = X_b − X_a`, then
the parities of `X` and `Y` coincide at index `a + v` or at index `b + v`,
i.e. complementarity fails there. Neither `a < b` nor any hypothesis on `r`
is needed (`d ≠ 0` is implied by the exactness hypothesis). -/
theorem complement_certificate_fail_at (q r x y : ℤ) (hq : q % 2 = 1)
    (a b v : ℕ) (hrep : scalarOrbit r y a = scalarOrbit r y b)
    (hv : (2 : ℤ) ^ v ∣ scalarOrbit q x b - scalarOrbit q x a)
    (hv' : ¬ (2 : ℤ) ^ (v + 1) ∣ scalarOrbit q x b - scalarOrbit q x a) :
    scalarOrbit q x (a + v) % 2 = scalarOrbit r y (a + v) % 2 ∨
      scalarOrbit q x (b + v) % 2 = scalarOrbit r y (b + v) % 2 := by
  have hX := (scalar_parity_first_disagreement_same_den q hq
    (scalarOrbit q x b) (scalarOrbit q x a) v hv hv').2
  rw [pts_orbit_add, pts_orbit_add] at hX
  have hY := pts_orbit_shift_eq r y a b hrep v
  rw [hY]
  omega

/-- **Certification failure within `b + v + 1` digits**, exact-divisibility
form (manuscript line 778): if the proposed complementary numerator orbit
repeats at indices `a < b` (`a ≤ b` suffices) and `2^v` exactly divides
`d = X_b − X_a`, then the two parity sequences are not complementary on the
first `b + v + 1` digits. -/
theorem complement_certificate_fail (q r x y : ℤ) (hq : q % 2 = 1)
    (a b v : ℕ) (hab : a ≤ b) (hrep : scalarOrbit r y a = scalarOrbit r y b)
    (hv : (2 : ℤ) ^ v ∣ scalarOrbit q x b - scalarOrbit q x a)
    (hv' : ¬ (2 : ℤ) ^ (v + 1) ∣ scalarOrbit q x b - scalarOrbit q x a) :
    ¬ ∀ i : ℕ, i < b + v + 1 →
      scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2 := by
  intro hcompl
  rcases complement_certificate_fail_at q r x y hq a b v hrep hv hv' with h | h
  · exact hcompl (a + v) (by omega) h
  · exact hcompl (b + v) (by omega) h

/-- **Finite certification variant, failure case** (manuscript line 778:
"If a proposed complementary numerator orbit repeats at indices `a<b` but the
original numerator orbit has difference `d = X_b − X_a ≠ 0`, then
complementarity must fail within the first `b + v_2(d) + 1` digits"). Here
`X_i = scalarOrbit q x i` with `q` odd, `Y_i = scalarOrbit r y i`, and
`v_2(d) = padicValInt 2 d`. -/
theorem complement_certificate_fail_padic (q r x y : ℤ) (hq : q % 2 = 1)
    (a b : ℕ) (hab : a < b) (hrep : scalarOrbit r y a = scalarOrbit r y b)
    (hd : scalarOrbit q x b - scalarOrbit q x a ≠ 0) :
    ¬ ∀ i : ℕ,
      i < b + padicValInt 2 (scalarOrbit q x b - scalarOrbit q x a) + 1 →
      scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2 :=
  complement_certificate_fail q r x y hq a b _ hab.le hrep
    (pts_padic_exact _ hd).1 (pts_padic_exact _ hd).2

/-- **Finite certification variant, success case** (manuscript line 778:
"If `d = 0`, both shifts repeat and the first `b` comparisons suffice to
certify infinite complementarity"). If both numerator orbits repeat at the
same indices `a < b` and the parities are complementary at all indices
`< b`, they are complementary at every index. No hypothesis on `q, r` is
used. -/
theorem complement_certificate_forever (q r x y : ℤ) (a b : ℕ) (hab : a < b)
    (hX : scalarOrbit q x a = scalarOrbit q x b)
    (hY : scalarOrbit r y a = scalarOrbit r y b)
    (hcompl : ∀ i : ℕ, i < b →
      scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2) :
    ∀ i : ℕ, scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2 := by
  intro i
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    by_cases hi : i < b
    · exact hcompl i hi
    · have hj : i = b + (i - b) := by omega
      have h1 := pts_orbit_shift_eq q x a b hX (i - b)
      have h2 := pts_orbit_shift_eq r y a b hY (i - b)
      have h3 := ih (a + (i - b)) (by omega)
      rw [h1, h2, ← hj] at h3
      exact h3

/-- **The finite test of manuscript line 778 as an equivalence.** Suppose the
proposed complementary numerator orbit `Y` repeats at indices `a < b` and
the original denominator `q` is odd. Then `X` and `Y` have complementary
parities at every index if and only if `X_a = X_b` and the parities are
complementary at all indices `< b`. (If `X_a ≠ X_b`, complementarity already
fails within the first `b + v_2(X_b − X_a) + 1` digits, see
`complement_certificate_fail_padic`.) -/
theorem complement_certificate_iff (q r x y : ℤ) (hq : q % 2 = 1) (a b : ℕ)
    (hab : a < b) (hY : scalarOrbit r y a = scalarOrbit r y b) :
    (∀ i : ℕ, scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2) ↔
      (scalarOrbit q x a = scalarOrbit q x b ∧
        ∀ i : ℕ, i < b → scalarOrbit q x i % 2 ≠ scalarOrbit r y i % 2) := by
  constructor
  · intro h
    refine ⟨?_, fun i _ => h i⟩
    by_contra hne
    have hd : scalarOrbit q x b - scalarOrbit q x a ≠ 0 := by
      intro h0
      exact hne (by linarith)
    exact complement_certificate_fail_padic q r x y hq a b hab hY hd
      (fun i _ => h i)
  · rintro ⟨hX, hc⟩
    exact complement_certificate_forever q r x y a b hab hX hY hc

/-- Non-vacuity of the finite test (manuscript line 778): the integer orbits
`1 → 2 → 1 → ⋯` and `2 → 1 → 2 → ⋯` (denominators `1`) both repeat at
`a = 0 < b = 2` and are complementary on the first two digits, hence
complementary forever by `complement_certificate_forever`. -/
theorem complement_certificate_instance :
    ∀ i : ℕ, scalarOrbit 1 1 i % 2 ≠ scalarOrbit 1 2 i % 2 :=
  complement_certificate_forever 1 1 1 2 0 2 (by decide) (by decide)
    (by decide) (by decide)

/-- Non-vacuity of the failure case (manuscript line 778): for the original
integer orbit `3 → 5 → 8 → ⋯` and the proposed complement `2 → 1 → 2 → ⋯`
(repeating at `a = 0 < b = 2`), `d = X_2 − X_0 = 5` has `v_2(d) = 0`, and
complementarity indeed fails within the first `b + v_2(d) + 1 = 3` digits. -/
theorem complement_certificate_fail_instance :
    ¬ ∀ i : ℕ, i < 2 + 0 + 1 →
      scalarOrbit 1 3 i % 2 ≠ scalarOrbit 1 2 i % 2 :=
  complement_certificate_fail 1 1 3 2 (by decide) 0 2 0 (by decide)
    (by decide) (by decide) (by decide)

#print axioms scalar_parity_prefix_iff
#print axioms parityWord_residue_bijective
#print axioms parityWord_existsUnique
#print axioms scalar_parity_word_existsUnique
#print axioms scalar_parity_first_disagreement
#print axioms scalar_parity_first_disagreement_padic
#print axioms complement_certificate_fail_padic
#print axioms complement_certificate_forever
#print axioms complement_certificate_iff

end ColoredCarry
