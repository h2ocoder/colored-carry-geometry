import ColoredCarry.Period
import ColoredCarry.FaceCount
import ColoredCarry.RationalTransport
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.ZMod.Basic

/-!
# Period locking and rational block returns (manuscript thm:periodlock, thm:order)

`Period.lean` proves the block-return criterion `rational_period_lock` for a
fixed odd denominator.  This file derives from it the manuscript statements
of Section "Period locking and critical fiber dimension"
(`paper/colored_carry_geometry.tex`, Theorems `thm:periodlock`, `thm:order`
and the text between them):

* Part 1 (`thm:periodlock`): for an integer periodic point of `F = step`,
  the return times are exactly the periods of its binary itinerary
  (`orbit_return_iff_code_periodic`); hence the least period of the point
  equals the least period of the itinerary (`period_lock_isLeast`,
  `period_lock_exists`, `period_lock_minimalPeriod`).
* Part 2 (sentence after `thm:periodlock`): repeating a binary word
  introduces no new integral colored returning points
  (`return_replicate_iff`, `integralReturnPoints_replicate`,
  `mem_integralReturnWords_replicate_iff`).
* Part 3 (`thm:order`, first assertion, numerator form): for a periodic
  rational state `z / q` in lowest terms whose binary itinerary is
  `k`-periodic with `s` odd steps per block, `F^{ek}` returns exactly when
  `q ∣ (2^k)^e - (3^s)^e` (`rational_block_return`).
* Part 4 (`thm:order`, least period): if `k` is the least binary period, the
  least period is `k e₀` with `e₀` the least `e ≥ 1` such that
  `q ∣ (2^k)^e - (3^s)^e` (`rational_least_period`), and
  `e₀ = orderOf (3^s 2^{-k})` in `(ZMod q)ˣ`
  (`rational_least_period_orderOf`, `rational_minimalPeriod_orderOf`,
  `rational_least_period_unitOfCoprime`).
* Part 5: the example `-(3+2ω)/5` (`rationalExample_period_lock_fails`).
* Part 6: the same statements for points of `ℚ × ℚ` under `ratStep`, with
  `q` the least positive integer such that `q z ∈ ℤ × ℤ`
  (`rat_block_return`, `rat_return_iff`, `rat_least_period_orderOf`,
  `rat_minimalPeriod_orderOf`).

Scope and limits.  Rational states are handled through the numerator maps
`numeratorStep q`, `numeratorOrbit q` of `Rational.lean` (Parts 3 and 4) and
through `ratStep` of `RationalTransport.lean` (Part 6); the ring `ℤ₂[ω]`
is not used.  "Periodic" always means purely periodic (`F^N z = z` for some
`N > 0`).  Returning points are counted for a marked itinerary of a given
length, not as primitive cycles.  Nothing here asserts that a given binary
word is the itinerary of some periodic point.  The remainder of the
paragraph after `thm:periodlock` (Weyl permutations and time shifts) and
the local color counts after `thm:order` are not treated in this file.
-/

namespace ColoredCarry

/-! ## Generalities on orbits and periodic sequences -/

private theorem numeratorOrbit_one_eq_orbit (z : Point) (n : ℕ) :
    numeratorOrbit 1 z n = orbit z n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change numeratorStep 1 (numeratorOrbit 1 z n) = step (orbit z n)
    rw [ih, numeratorStep_one]

private theorem numeratorOrbit_eq_iterate (q : ℤ) (z : Point) (n : ℕ) :
    numeratorOrbit q z n = (numeratorStep q)^[n] z := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ← ih]
    rfl

private theorem orbit_eq_iterate (z : Point) (n : ℕ) : orbit z n = step^[n] z := by
  rw [← numeratorOrbit_one_eq_orbit, numeratorOrbit_eq_iterate, numeratorStep_one]

private theorem numeratorOrbit_add (q : ℤ) (z : Point) (m n : ℕ) :
    numeratorOrbit q z (m + n) = numeratorOrbit q (numeratorOrbit q z m) n := by
  rw [numeratorOrbit_eq_iterate, numeratorOrbit_eq_iterate, numeratorOrbit_eq_iterate,
    Nat.add_comm, Function.iterate_add_apply]

/-- A return time is a period of the whole orbit. -/
private theorem numeratorOrbit_add_of_return {q : ℤ} {z : Point} {r : ℕ}
    (h : numeratorOrbit q z r = z) (i : ℕ) :
    numeratorOrbit q z (i + r) = numeratorOrbit q z i := by
  rw [Nat.add_comm, numeratorOrbit_add, h]

/-- Multiples of a return time are return times. -/
private theorem numeratorOrbit_mul_of_return {q : ℤ} {z : Point} {r : ℕ}
    (h : numeratorOrbit q z r = z) (d : ℕ) : numeratorOrbit q z (d * r) = z := by
  induction d with
  | zero => simp [numeratorOrbit]
  | succ d ih => rw [Nat.succ_mul, numeratorOrbit_add_of_return h, ih]

/-- A period of a sequence is a period of all its multiples. -/
private theorem seq_period_mul {α : Type*} {w : ℕ → α} {k : ℕ} (hw : ∀ i, w (i + k) = w i)
    (e i : ℕ) : w (i + e * k) = w i := by
  induction e with
  | zero => simp
  | succ e ih => rw [Nat.succ_mul, ← Nat.add_assoc, hw, ih]

private theorem seq_period_mod {α : Type*} {w : ℕ → α} {k : ℕ} (hw : ∀ i, w (i + k) = w i)
    (n : ℕ) : w n = w (n % k) := by
  conv_lhs => rw [← Nat.mod_add_div n k, Nat.mul_comm]
  exact seq_period_mul hw _ _

/-- The least positive period of a sequence divides every period. -/
private theorem seq_least_period_dvd {α : Type*} {w : ℕ → α} {k : ℕ} (hk : 0 < k)
    (hw : ∀ i, w (i + k) = w i)
    (hmin : ∀ r : ℕ, 0 < r → (∀ i, w (i + r) = w i) → k ≤ r)
    {n : ℕ} (hn : ∀ i, w (i + n) = w i) : k ∣ n := by
  have hr : ∀ i, w (i + n % k) = w i := by
    intro i
    have h1 : w (i + n % k + (n / k) * k) = w (i + n % k) := seq_period_mul hw _ _
    have h2 : i + n % k + (n / k) * k = i + n := by
      have := Nat.mod_add_div n k
      rw [Nat.mul_comm] at this
      omega
    rw [← h1, h2, hn]
  by_contra hd
  have hpos : 0 < n % k := Nat.pos_of_ne_zero (fun h => hd (Nat.dvd_of_mod_eq_zero h))
  have := hmin (n % k) hpos hr
  have := Nat.mod_lt n hk
  omega

/-- Over a period, the number of odd steps is additive. -/
private theorem oddCount_add_period {w : ℕ → Bool} {k : ℕ} (hw : ∀ i, w (i + k) = w i) (n : ℕ) :
    oddCount w (k + n) = oddCount w k + oddCount w n := by
  induction n with
  | zero => simp [oddCount]
  | succ n ih =>
    rw [← Nat.add_assoc, oddCount, ih, oddCount, Nat.add_comm k n, hw, Nat.add_assoc]

private theorem oddCount_mul_period {w : ℕ → Bool} {k : ℕ} (hw : ∀ i, w (i + k) = w i) (e : ℕ) :
    oddCount w (e * k) = e * oddCount w k := by
  induction e with
  | zero => simp [oddCount]
  | succ e ih =>
    rw [Nat.succ_mul, Nat.add_comm, oddCount_add_period hw, ih]
    ring

/-! ## Part 1: period locking for integer points (manuscript thm:periodlock) -/

/-- A return time of an integer point is a period of its binary itinerary.
No periodicity hypothesis is needed for this direction. -/
theorem code_periodic_of_return {z : Point} {r : ℕ} (h : orbit z r = z) (i : ℕ) :
    code z (i + r) = code z i := by
  have h' : numeratorOrbit 1 z r = z := by rw [numeratorOrbit_one_eq_orbit]; exact h
  have := numeratorOrbit_add_of_return h' i
  rw [numeratorOrbit_one_eq_orbit, numeratorOrbit_one_eq_orbit] at this
  unfold code
  rw [this]

/-- Manuscript `thm:periodlock` (period locking), in its return-time form:
for an integer periodic point `z` of `F`, a number `r` is a return time of
`z` exactly when it is a period of the binary itinerary of `z`.  The
content is the direction "itinerary `r`-periodic ⇒ `F^r z = z`".  The
statement also holds, trivially, for `r = 0`. -/
theorem orbit_return_iff_code_periodic (z : Point) (p : ℕ) (hp : 0 < p)
    (hz : orbit z p = z) (r : ℕ) :
    orbit z r = z ↔ ∀ i, code z (i + r) = code z i := by
  constructor
  · exact fun h => code_periodic_of_return h
  · intro hw
    have hz' : numeratorOrbit 1 z p = z := by rw [numeratorOrbit_one_eq_orbit]; exact hz
    have hw' : ∀ i, binaryOdd (numeratorOrbit 1 z (i + r)) =
        binaryOdd (numeratorOrbit 1 z i) := by
      intro i
      rw [numeratorOrbit_one_eq_orbit, numeratorOrbit_one_eq_orbit]
      exact hw i
    have h := rational_period_lock (q := 1) (by decide) (by decide) z r p hp
      (Nat.mul_comm r p ▸ numeratorOrbit_mul_of_return hz' r) hw'
    have h2 : numeratorOrbit 1 z r = z := h.mpr ⟨one_dvd _, one_dvd _⟩
    rwa [numeratorOrbit_one_eq_orbit] at h2

/-- Manuscript `thm:periodlock`: for an integer periodic point, the set of
positive return times equals the set of positive periods of the binary
itinerary. -/
theorem period_lock_sets (z : Point) (p : ℕ) (hp : 0 < p) (hz : orbit z p = z) :
    {r : ℕ | 0 < r ∧ orbit z r = z} =
      {r : ℕ | 0 < r ∧ ∀ i, code z (i + r) = code z i} := by
  ext r
  simp only [Set.mem_ofPred_eq]
  rw [orbit_return_iff_code_periodic z p hp hz r]

/-- Manuscript `thm:periodlock`, least-period form with `IsLeast`: for an
integer periodic point `z` of `F`, a number `n` is the least positive
period of `z` if and only if it is the least positive period of the binary
itinerary `code z`. -/
theorem period_lock_isLeast (z : Point) (p : ℕ) (hp : 0 < p) (hz : orbit z p = z)
    (n : ℕ) :
    IsLeast {r : ℕ | 0 < r ∧ orbit z r = z} n ↔
      IsLeast {r : ℕ | 0 < r ∧ ∀ i, code z (i + r) = code z i} n := by
  rw [period_lock_sets z p hp hz]

/-- Manuscript `thm:periodlock`, existence form: an integer periodic point
has a least positive period, and it is also the least positive period of
its binary itinerary. -/
theorem period_lock_exists (z : Point) (p : ℕ) (hp : 0 < p) (hz : orbit z p = z) :
    ∃ n : ℕ, IsLeast {r : ℕ | 0 < r ∧ orbit z r = z} n ∧
      IsLeast {r : ℕ | 0 < r ∧ ∀ i, code z (i + r) = code z i} n := by
  classical
  have hex : ∃ r : ℕ, 0 < r ∧ orbit z r = z := ⟨p, hp, hz⟩
  have h : IsLeast {r : ℕ | 0 < r ∧ orbit z r = z} (Nat.find hex) :=
    ⟨Nat.find_spec hex, fun r hr => Nat.find_min' hex hr⟩
  exact ⟨Nat.find hex, h, (period_lock_isLeast z p hp hz _).mp h⟩

/-- The one-sided shift on sequences. -/
def seqShift {α : Type*} (w : ℕ → α) : ℕ → α := fun i => w (i + 1)

/-- Auxiliary: the `r`-th iterate of the shift is translation by `r`. -/
theorem seqShift_iterate {α : Type*} (w : ℕ → α) (r : ℕ) :
    seqShift^[r] w = fun i => w (i + r) := by
  induction r generalizing w with
  | zero => rfl
  | succ r ih =>
    rw [Function.iterate_succ_apply, ih]
    rfl

/-- Auxiliary: `w` is an `r`-periodic point of the shift exactly when `r` is
a period of the sequence `w`. -/
theorem isPeriodicPt_seqShift_iff {α : Type*} (w : ℕ → α) (r : ℕ) :
    Function.IsPeriodicPt seqShift r w ↔ ∀ i, w (i + r) = w i := by
  unfold Function.IsPeriodicPt Function.IsFixedPt
  rw [seqShift_iterate]
  exact funext_iff

/-- Auxiliary: Mathlib's `IsPeriodicPt step r z` is `orbit z r = z`. -/
theorem isPeriodicPt_step_iff (z : Point) (r : ℕ) :
    Function.IsPeriodicPt step r z ↔ orbit z r = z := by
  unfold Function.IsPeriodicPt Function.IsFixedPt
  rw [orbit_eq_iterate]

/-- Manuscript `thm:periodlock`, least-period form with Mathlib's
`Function.minimalPeriod`: for an integer periodic point `z` of `F = step`,
the minimal period of `z` equals the minimal period of its binary itinerary
`code z` under the shift.  (`Function.minimalPeriod` is the least positive
period of a periodic point, and `0` for a non-periodic point; here both
sides are positive.) -/
theorem period_lock_minimalPeriod (z : Point) (hz : z ∈ Function.periodicPts step) :
    Function.minimalPeriod step z = Function.minimalPeriod seqShift (code z) := by
  obtain ⟨p, hp, hzp⟩ := hz
  rw [Function.minimalPeriod_eq_minimalPeriod_iff]
  intro n
  rw [isPeriodicPt_step_iff, isPeriodicPt_seqShift_iff]
  exact orbit_return_iff_code_periodic z p hp ((isPeriodicPt_step_iff z p).mp hzp) n

/-- Complement to `period_lock_minimalPeriod` (manuscript `thm:periodlock`):
the binary itinerary of an integer periodic point is periodic under the
shift, i.e. both minimal periods in `period_lock_minimalPeriod` are positive. -/
theorem period_lock_minimalPeriod_pos (z : Point) (hz : z ∈ Function.periodicPts step) :
    0 < Function.minimalPeriod seqShift (code z) := by
  rw [← period_lock_minimalPeriod z hz]
  exact Function.minimalPeriod_pos_of_mem_periodicPts hz


/-! ## Part 2: repeating a binary word gives no new integral returning points -/

private theorem orbit_mul_of_return {z : Point} {r : ℕ} (h : orbit z r = z) (d : ℕ) :
    orbit z (d * r) = z := by
  have h' : numeratorOrbit 1 z r = z := by rw [numeratorOrbit_one_eq_orbit]; exact h
  have := numeratorOrbit_mul_of_return h' d
  rwa [numeratorOrbit_one_eq_orbit] at this

private theorem length_flatten_replicate {α : Type*} (d : ℕ) (b : List α) :
    ((List.replicate d b).flatten).length = d * b.length := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [List.replicate_succ', List.flatten_append, List.flatten_singleton,
      List.length_append, ih, Nat.succ_mul]

/-- The first `d` blocks of a `k`-periodic sequence whose first block is `b`
form the `d`-fold repetition of `b`. -/
private theorem map_range_mul_of_periodic {α : Type*} {f : ℕ → α} {b : List α}
    (hf : ∀ i, f (i + b.length) = f i) (hb : (List.range b.length).map f = b) (d : ℕ) :
    (List.range (d * b.length)).map f = (List.replicate d b).flatten := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.succ_mul, List.range_add, List.map_append, ih, List.replicate_succ',
      List.flatten_append, List.flatten_singleton, List.map_map]
    congr 1
    refine Eq.trans ?_ hb
    apply List.map_congr_left
    intro i _
    simp only [Function.comp]
    rw [Nat.add_comm]
    exact seq_period_mul hf d i

/-- If the first `d * k` terms of a sequence form the `d`-fold repetition of
a word `b` of length `k`, each of the first `d` blocks equals `b`. -/
private theorem block_of_map_range_mul {α : Type*} {f : ℕ → α} {b : List α} {d : ℕ}
    (h : (List.range (d * b.length)).map f = (List.replicate d b).flatten) :
    ∀ j, j < d → (List.range b.length).map (fun i => f (j * b.length + i)) = b := by
  induction d with
  | zero => intro j hj; omega
  | succ d ih =>
    rw [Nat.succ_mul, List.range_add, List.map_append, List.replicate_succ',
      List.flatten_append, List.flatten_singleton, List.map_map] at h
    obtain ⟨h1, h2⟩ := List.append_inj' h (by simp)
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj' | rfl
    · exact ih h1 j hj'
    · exact h2

/-- Sentence after manuscript `thm:periodlock`, pointwise form: for a binary
word `b` and `d ≥ 1`, an integer point returns after `d * |b|` steps with
binary itinerary `b^d` if and only if it returns after `|b|` steps with
binary itinerary `b`.  Here `b^d = (List.replicate d b).flatten`. -/
theorem return_replicate_iff (b : List Bool) (d : ℕ) (hd : 0 < d) (x : Point) :
    (orbit x (d * b.length) = x ∧
        (List.range (d * b.length)).map (code x) = (List.replicate d b).flatten) ↔
      (orbit x b.length = x ∧ (List.range b.length).map (code x) = b) := by
  by_cases hb : b = []
  · subst hb
    simp [orbit]
  have hk : 0 < b.length := List.length_pos_iff.mpr hb
  have hdk : 0 < d * b.length := Nat.mul_pos hd hk
  constructor
  · rintro ⟨ho, hc⟩
    have hper : ∀ i, code x (i + d * b.length) = code x i := code_periodic_of_return ho
    have hblk := block_of_map_range_mul hc
    have h0 : (List.range b.length).map (code x) = b := by
      have := hblk 0 hd
      simpa using this
    have hji : ∀ j, j < d → ∀ i, i < b.length →
        code x (j * b.length + i) = code x i := by
      intro j hj i hi
      have h1 := (hblk j hj).trans h0.symm
      exact List.map_inj_left.mp h1 i (List.mem_range.mpr hi)
    have hmod : ∀ n, code x n = code x (n % b.length) := by
      intro n
      rw [seq_period_mod hper n]
      have hm : n % (d * b.length) < d * b.length := Nat.mod_lt _ hdk
      have hdiv : n % (d * b.length) / b.length < d :=
        Nat.div_lt_of_lt_mul (lt_of_lt_of_eq hm (Nat.mul_comm d b.length))
      have hsplit : n % (d * b.length) =
          (n % (d * b.length) / b.length) * b.length + n % (d * b.length) % b.length := by
        have := Nat.div_add_mod (n % (d * b.length)) b.length
        rw [Nat.mul_comm] at this
        exact this.symm
      have h3 := hji _ hdiv _ (Nat.mod_lt (n % (d * b.length)) hk)
      rw [← hsplit] at h3
      rw [h3, Nat.mod_mul_left_mod]
    have hcode : ∀ i, code x (i + b.length) = code x i := by
      intro i
      rw [hmod (i + b.length), Nat.add_mod_right, ← hmod]
    exact ⟨(orbit_return_iff_code_periodic x _ hdk ho _).mpr hcode, h0⟩
  · rintro ⟨ho, hc⟩
    exact ⟨orbit_mul_of_return ho d,
      map_range_mul_of_periodic (code_periodic_of_return ho) hc d⟩

/-- Sentence after manuscript `thm:periodlock` ("repeating a primitive
binary word introduces no new integral colored periodic points"): for a
binary word `b` and `d ≥ 1`, the integral points returning after `d * |b|`
steps with binary itinerary `b^d` are exactly the integral points returning
after `|b|` steps with binary itinerary `b`.  Primitivity of `b` is not
needed.  (Here `b^d = (List.replicate d b).flatten`, and for `b ≠ []`,
`integralReturnPoints b` is the set of `x` with `F^{|b|} x = x` whose first
`|b|` binary symbols are `b`, see `mem_integralReturnPoints_iff_orbit`.) -/
theorem integralReturnPoints_replicate (b : List Bool) (d : ℕ) (hd : 0 < d) :
    integralReturnPoints (List.replicate d b).flatten = integralReturnPoints b := by
  by_cases hb : b = []
  · subst hb
    simp
  have hk : 0 < b.length := List.length_pos_iff.mpr hb
  have hlen := length_flatten_replicate d b
  have hdk : 0 < d * b.length := Nat.mul_pos hd hk
  have hne : (List.replicate d b).flatten ≠ [] := by
    intro h
    rw [h] at hlen
    simp only [List.length_nil] at hlen
    omega
  ext x
  rw [mem_integralReturnPoints_iff_orbit _ hne, mem_integralReturnPoints_iff_orbit _ hb,
    hlen]
  exact return_replicate_iff b d hd x

/-- Sentence after manuscript `thm:periodlock`, counting form: a binary word
`b` and its repetition `b^d` (`d ≥ 1`) have the same number of colorings
with an integral return (`integralReturnWords`), i.e. repetition
creates no new integral colored returning points. -/
theorem integralReturnWords_replicate_card (b : List Bool) (d : ℕ) (hd : 0 < d) :
    (integralReturnWords (List.replicate d b).flatten).card =
      (integralReturnWords b).card := by
  rw [← integralReturnPoints_card_words, ← integralReturnPoints_card_words,
    integralReturnPoints_replicate b d hd]

private theorem colorItinerary_add (m n : ℕ) (x : Point) :
    colorItinerary (m + n) x = colorItinerary m x ++ colorItinerary n (orbit x m) := by
  induction m generalizing x with
  | zero => simp [colorItinerary, orbit]
  | succ m ih =>
    rw [Nat.succ_add]
    change colorOf x :: colorItinerary (m + n) (step x) =
      colorOf x :: colorItinerary m (step x) ++ colorItinerary n (orbit x (m + 1))
    rw [ih (step x), orbit_step]
    rfl

private theorem colorItinerary_mul_of_return {x : Point} {k : ℕ} (h : orbit x k = x)
    (d : ℕ) :
    colorItinerary (d * k) x = (List.replicate d (colorItinerary k x)).flatten := by
  induction d with
  | zero => simp [colorItinerary]
  | succ d ih =>
    rw [Nat.succ_mul, colorItinerary_add, ih, orbit_mul_of_return h, List.replicate_succ',
      List.flatten_append, List.flatten_singleton]

/-- Sentence after manuscript `thm:periodlock`, colored form: the colored
words with binary itinerary `b^d` (`d ≥ 1`) with an integral return are
exactly the `d`-fold repetitions `v^d` of the colored words `v` with binary
itinerary `b` with an integral return. -/
theorem mem_integralReturnWords_replicate_iff (b : List Bool) (d : ℕ) (hd : 0 < d)
    (w : List CarryColor) :
    w ∈ integralReturnWords (List.replicate d b).flatten ↔
      ∃ v ∈ integralReturnWords b, w = (List.replicate d v).flatten := by
  constructor
  · intro hw
    obtain ⟨hm, x, hr⟩ := (mem_integralReturnWords_iff _ w).mp hw
    have hl : w.length = d * b.length := by
      have := congrArg List.length hm
      rw [length_flatten_replicate] at this
      simpa [colorBinaryMask] using this
    have hw' := eq_colorItinerary_of_follows w x x hr
    have ho : orbit x (d * b.length) = x := hl ▸ colored_follows_endpoint w x x hr
    have hc : (List.range (d * b.length)).map (code x) = (List.replicate d b).flatten := by
      rw [← colorBinaryMask_colorItinerary, ← hl, ← hw', hm]
    obtain ⟨ho', hc'⟩ := (return_replicate_iff b d hd x).mp ⟨ho, hc⟩
    refine ⟨colorItinerary b.length x, (mem_integralReturnWords_iff _ _).mpr ⟨?_, x, ?_⟩, ?_⟩
    · rw [colorBinaryMask_colorItinerary, hc']
    · have h := coloredFollows_colorItinerary b.length x
      rwa [ho'] at h
    · rw [← colorItinerary_mul_of_return ho', ← hl]
      exact hw'
  · rintro ⟨v, hv, rfl⟩
    obtain ⟨hm, x, hr⟩ := (mem_integralReturnWords_iff _ v).mp hv
    have hl : v.length = b.length := by
      simpa [colorBinaryMask] using congrArg List.length hm
    have hv' := eq_colorItinerary_of_follows v x x hr
    have ho : orbit x b.length = x := hl ▸ colored_follows_endpoint v x x hr
    have hc : (List.range b.length).map (code x) = b := by
      rw [← colorBinaryMask_colorItinerary, ← hl, ← hv', hm]
    obtain ⟨ho', hc'⟩ := (return_replicate_iff b d hd x).mpr ⟨ho, hc⟩
    have hrep : (List.replicate d v).flatten = colorItinerary (d * b.length) x := by
      rw [colorItinerary_mul_of_return ho, ← hl, ← hv']
    refine (mem_integralReturnWords_iff _ _).mpr ⟨?_, x, ?_⟩
    · rw [hrep, colorBinaryMask_colorItinerary, hc']
    · rw [hrep]
      have h := coloredFollows_colorItinerary (d * b.length) x
      rwa [ho'] at h

/-! ## Part 3: rational block returns (manuscript thm:order, numerator form)

A rational state is `z / q` with `q` odd and positive and `z : Point` its
numerator pair; `F` acts on numerators by `numeratorStep q`. -/

/-- The binary itinerary of the rational state `z / q`. -/
def numeratorCode (q : ℤ) (z : Point) (i : ℕ) : Bool := binaryOdd (numeratorOrbit q z i)

/-- Auxiliary: for denominator `1` the binary itinerary is `code`. -/
theorem numeratorCode_one (z : Point) : numeratorCode 1 z = code z := by
  funext i
  simp only [numeratorCode, code, numeratorOrbit_one_eq_orbit]

/-- A return time of a rational state is a period of its binary itinerary. -/
theorem numeratorCode_periodic_of_return {q : ℤ} {z : Point} {r : ℕ}
    (h : numeratorOrbit q z r = z) (i : ℕ) :
    numeratorCode q z (i + r) = numeratorCode q z i := by
  unfold numeratorCode
  rw [numeratorOrbit_add_of_return h]

/-- If `q` is coprime to the content of `(a, b)` then `q` divides both
`D a` and `D b` only if it divides `D`. -/
private theorem dvd_scaled_coords_iff {q a b : ℤ} (hred : Int.gcd q (Int.gcd a b) = 1)
    (D : ℤ) : (q ∣ D * a ∧ q ∣ D * b) ↔ q ∣ D := by
  constructor
  · rintro ⟨h1, h2⟩
    have h := Int.dvd_coe_gcd h1 h2
    rw [Int.gcd_mul_left, Int.natCast_mul] at h
    exact Int.dvd_natAbs.mp (Int.dvd_of_dvd_mul_left_of_gcd_one h hred)
  · intro h
    exact ⟨Dvd.dvd.mul_right h a, Dvd.dvd.mul_right h b⟩

/-- Manuscript `thm:order` (rational block returns), first assertion, in
numerator form.  Let `z / q` be a periodic rational state, `q > 0` odd,
written in lowest terms (`gcd(q, z.1, z.2) = 1`, i.e. `q` is the least
positive integer with `q · (z/q) ∈ E`), and let its binary itinerary be
`k`-periodic with `s` odd steps among the first `k`.  With `B = 2^k` and
`A = 3^s`, for every `e`:
`F^{ek}(z/q) = z/q ↔ q ∣ B^e - A^e`.
The cases `e = 0` and `k = 0` are included and trivial.  The lowest-terms
hypothesis cannot be dropped, see `rational_block_return_needs_reduced`. -/
theorem rational_block_return {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i) (e : ℕ) :
    numeratorOrbit q z (e * k) = z ↔
      q ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (numeratorCode q z) k) ^ e := by
  obtain ⟨N, hN, hz⟩ := hper
  have hw' : ∀ i, numeratorCode q z (i + e * k) = numeratorCode q z i :=
    fun i => seq_period_mul hw e i
  have hret : numeratorOrbit q z (N * (e * k)) = z :=
    Nat.mul_comm (e * k) N ▸ numeratorOrbit_mul_of_return hz (e * k)
  have h := rational_period_lock hq hp z (e * k) N hN hret hw'
  dsimp only at h
  have hodd : oddCount (fun i => binaryOdd (numeratorOrbit q z i)) (e * k) =
      e * oddCount (numeratorCode q z) k := oddCount_mul_period hw e
  rw [h, hodd, dvd_scaled_coords_iff hred, ← pow_mul, ← pow_mul, Nat.mul_comm e k,
    Nat.mul_comm e (oddCount (numeratorCode q z) k)]

/-- The same statement with the exponents multiplied out:
`F^{ek}(z/q) = z/q ↔ q ∣ 2^{ke} - 3^{se}`. -/
theorem rational_block_return' {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i) (e : ℕ) :
    numeratorOrbit q z (e * k) = z ↔
      q ∣ (2 : ℤ) ^ (k * e) - 3 ^ (oddCount (numeratorCode q z) k * e) := by
  rw [rational_block_return hq hp z hred hper k hw e, pow_mul, pow_mul]

/-- The lowest-terms hypothesis of `rational_block_return` is necessary:
the integer point `1` written as `3/3` returns after `k = 2` steps with
`s = 1`, but `3 ∤ 2^2 - 3^1 = 1`. -/
theorem rational_block_return_needs_reduced :
    numeratorOrbit 3 (3, 0) 2 = (3, 0) ∧
      (∀ i, numeratorCode 3 (3, 0) (i + 2) = numeratorCode 3 (3, 0) i) ∧
      oddCount (numeratorCode 3 (3, 0)) 2 = 1 ∧
      ¬ ((3 : ℤ) ∣ ((2 : ℤ) ^ 2) ^ 1 - (3 ^ 1) ^ 1) := by
  have h2 : numeratorOrbit 3 (3, 0) 2 = (3, 0) := by decide
  refine ⟨h2, numeratorCode_periodic_of_return h2, by decide, by decide⟩

/-! ## Part 4: the least period (manuscript thm:order, second assertion) -/

/-- If `k` is the least binary period, the return times of `z / q` are
exactly the multiples `k e` with `q ∣ B^e - A^e`. -/
theorem rational_return_iff {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hk : 0 < k) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i)
    (hmin : ∀ r : ℕ, 0 < r →
      (∀ i, numeratorCode q z (i + r) = numeratorCode q z i) → k ≤ r)
    (n : ℕ) :
    numeratorOrbit q z n = z ↔
      ∃ e : ℕ, n = k * e ∧
        q ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (numeratorCode q z) k) ^ e := by
  constructor
  · intro hn
    obtain ⟨e, rfl⟩ :=
      seq_least_period_dvd hk hw hmin (numeratorCode_periodic_of_return hn)
    refine ⟨e, rfl, ?_⟩
    rw [Nat.mul_comm] at hn
    exact (rational_block_return hq hp z hred hper k hw e).mp hn
  · rintro ⟨e, rfl, he⟩
    rw [Nat.mul_comm]
    exact (rational_block_return hq hp z hred hper k hw e).mpr he

/-- Manuscript `thm:order`, least-period assertion, elementary form: if `k`
is the least positive binary period and `e₀` is the least `e ≥ 1` with
`q ∣ B^e - A^e`, then `k e₀` is the least positive period of `z / q`. -/
theorem rational_least_period {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hk : 0 < k) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i)
    (hmin : ∀ r : ℕ, 0 < r →
      (∀ i, numeratorCode q z (i + r) = numeratorCode q z i) → k ≤ r)
    (e₀ : ℕ)
    (he₀ : IsLeast {e : ℕ | 0 < e ∧
      q ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (numeratorCode q z) k) ^ e} e₀) :
    IsLeast {n : ℕ | 0 < n ∧ numeratorOrbit q z n = z} (k * e₀) := by
  have hiff := rational_return_iff hq hp z hred hper k hk hw hmin
  constructor
  · exact ⟨Nat.mul_pos hk he₀.1.1, (hiff _).mpr ⟨e₀, rfl, he₀.1.2⟩⟩
  · rintro n ⟨hn, hz⟩
    obtain ⟨e, rfl, he⟩ := (hiff n).mp hz
    have he0 : 0 < e := Nat.pos_of_ne_zero (fun h => by rw [h] at hn; simp at hn)
    exact Nat.mul_le_mul_left k (he₀.2 ⟨he0, he⟩)

/-- Under the hypotheses of `thm:order` the exponent `e₀` exists. -/
theorem rational_least_exponent_exists {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i) :
    ∃ e₀ : ℕ, IsLeast {e : ℕ | 0 < e ∧
      q ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (numeratorCode q z) k) ^ e} e₀ := by
  classical
  have hex : ∃ e : ℕ, 0 < e ∧
      q ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (numeratorCode q z) k) ^ e := by
    obtain ⟨N, hN, hz⟩ := hper
    refine ⟨N, hN, ?_⟩
    have h := numeratorOrbit_mul_of_return hz k
    rw [Nat.mul_comm] at h
    exact (rational_block_return hq hp z hred ⟨N, hN, hz⟩ k hw N).mp h
  exact ⟨Nat.find hex, Nat.find_spec hex, fun e he => Nat.find_min' hex he⟩


/-! ### Identification of `e₀` with a multiplicative order

The residue ring is `ZMod q.natAbs` (`q > 0`, so `q.natAbs = q`).  The unit
`A B⁻¹` of the manuscript is described by its defining equation
`u * 2^k = 3^s`; under the hypotheses of `thm:order` it exists and is
unique (`rational_ratio_unit_existsUnique`), and it is also written
explicitly with `ZMod.unitOfCoprime` (`rational_least_period_unitOfCoprime`). -/

private theorem intCast_zmod_natAbs_eq_zero_iff (q x : ℤ) :
    ((x : ℤ) : ZMod q.natAbs) = 0 ↔ q ∣ x :=
  (ZMod.intCast_zmod_eq_zero_iff_dvd x q.natAbs).trans Int.natAbs_dvd

private theorem isUnit_two_zmod_of_odd {q : ℤ} (hq : q % 2 = 1) : IsUnit (2 : ZMod q.natAbs) := by
  have h2 : (2 : ℤ) * ((q + 1) / 2) = q + 1 := by omega
  have hq0 : ((q : ℤ) : ZMod q.natAbs) = 0 :=
    (intCast_zmod_natAbs_eq_zero_iff q q).mpr dvd_rfl
  have h : (2 : ZMod q.natAbs) * (((q + 1) / 2 : ℤ) : ZMod q.natAbs) = 1 := by
    have := congrArg (fun x : ℤ => (x : ZMod q.natAbs)) h2
    simpa [hq0] using this
  exact IsUnit.of_mul_eq_one _ h

private theorem zmod_pow_eq_iff (q : ℤ) (k s e : ℕ) :
    ((3 : ZMod q.natAbs) ^ s) ^ e = ((2 : ZMod q.natAbs) ^ k) ^ e ↔
      q ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ s) ^ e := by
  rw [← intCast_zmod_natAbs_eq_zero_iff]
  push_cast
  rw [sub_eq_zero]
  exact eq_comm

/-- For a unit `u` with `u * 2^k = 3^s` modulo the odd number `q`:
`u^e = 1 ↔ q ∣ B^e - A^e`. -/
theorem unit_pow_eq_one_iff {q : ℤ} (hq : q % 2 = 1) (k s : ℕ) (u : (ZMod q.natAbs)ˣ)
    (hu : (u : ZMod q.natAbs) * 2 ^ k = 3 ^ s) (e : ℕ) :
    u ^ e = 1 ↔ q ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ s) ^ e := by
  have h2 : IsUnit (((2 : ZMod q.natAbs) ^ k) ^ e) :=
    ((isUnit_two_zmod_of_odd hq).pow k).pow e
  rw [← zmod_pow_eq_iff, ← hu, mul_pow, ← Units.val_pow_eq_pow_val]
  constructor
  · intro h
    rw [h, Units.val_one, one_mul]
  · intro h
    have h' : ((u ^ e : (ZMod q.natAbs)ˣ) : ZMod q.natAbs) * ((2 ^ k) ^ e) =
        1 * ((2 ^ k) ^ e) := by rw [h, one_mul]
    exact Units.val_eq_one.mp (h2.mul_right_cancel h')

/-- Under the hypotheses of `thm:order`, `A = 3^s` is invertible modulo `q`
(manuscript: "Periodicity supplies a returning multiple of `k`, so `A` as
well as `B` is invertible modulo `q`"). -/
theorem isUnit_three_pow_zmod {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i) :
    IsUnit ((3 : ZMod q.natAbs) ^ oddCount (numeratorCode q z) k) := by
  obtain ⟨N, hN, hz⟩ := hper
  have h := numeratorOrbit_mul_of_return hz k
  rw [Nat.mul_comm] at h
  have hd := (rational_block_return hq hp z hred ⟨N, hN, hz⟩ k hw N).mp h
  rw [← zmod_pow_eq_iff] at hd
  have hu : IsUnit (((3 : ZMod q.natAbs) ^ oddCount (numeratorCode q z) k) ^ N) := by
    rw [hd]
    exact ((isUnit_two_zmod_of_odd hq).pow k).pow N
  exact (isUnit_pow_iff (Nat.pos_iff_ne_zero.mp hN)).mp hu

/-- The unit `A B⁻¹ = 3^s 2^{-k}` modulo `q` exists and is unique. -/
theorem rational_ratio_unit_existsUnique {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i) :
    ∃! u : (ZMod q.natAbs)ˣ,
      (u : ZMod q.natAbs) * 2 ^ k = 3 ^ oddCount (numeratorCode q z) k := by
  have h3 := isUnit_three_pow_zmod hq hp z hred hper k hw
  have h2 : IsUnit ((2 : ZMod q.natAbs) ^ k) := (isUnit_two_zmod_of_odd hq).pow k
  refine ⟨h3.unit * h2.unit⁻¹, ?_, ?_⟩
  · show ((h3.unit * h2.unit⁻¹ : (ZMod q.natAbs)ˣ) : ZMod q.natAbs) * 2 ^ k = _
    rw [Units.val_mul, mul_assoc, IsUnit.val_inv_mul, mul_one, IsUnit.unit_spec]
  · intro v hv
    apply Units.ext
    apply h2.mul_right_cancel
    rw [hv, Units.val_mul, mul_assoc, IsUnit.val_inv_mul, mul_one, IsUnit.unit_spec]

/-- Manuscript `thm:order`: the least exponent `e₀ ≥ 1` with
`q ∣ B^e - A^e` is the multiplicative order of `u = A B⁻¹` in `(ℤ/q)ˣ`. -/
theorem rational_least_exponent_eq_orderOf {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q)
    (z : Point) (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i)
    (u : (ZMod q.natAbs)ˣ)
    (hu : (u : ZMod q.natAbs) * 2 ^ k = 3 ^ oddCount (numeratorCode q z) k) :
    IsLeast {e : ℕ | 0 < e ∧
      q ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (numeratorCode q z) k) ^ e} (orderOf u) := by
  have hiff := unit_pow_eq_one_iff hq k (oddCount (numeratorCode q z) k) u hu
  obtain ⟨e₁, ⟨he₁, hd₁⟩, -⟩ := rational_least_exponent_exists hq hp z hred hper k hw
  have hfin : IsOfFinOrder u :=
    isOfFinOrder_iff_pow_eq_one.mpr ⟨e₁, he₁, (hiff e₁).mpr hd₁⟩
  constructor
  · exact ⟨orderOf_pos_iff.mpr hfin, (hiff _).mp (pow_orderOf_eq_one u)⟩
  · rintro e ⟨he, hd⟩
    exact orderOf_le_of_pow_eq_one he ((hiff e).mpr hd)

/-- Manuscript `thm:order`, least-period assertion: if `k` is the least
positive period of the binary itinerary of the periodic rational state
`z / q` (lowest terms, `q > 0` odd), then its least positive period is
`k · ord_q(A B⁻¹)`, where `A = 3^s`, `B = 2^k` and the order is taken in
`(ℤ/q)ˣ`.  Here `u` is the unit `A B⁻¹`, given by `u * 2^k = 3^s`. -/
theorem rational_least_period_orderOf {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hk : 0 < k) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i)
    (hmin : ∀ r : ℕ, 0 < r →
      (∀ i, numeratorCode q z (i + r) = numeratorCode q z i) → k ≤ r)
    (u : (ZMod q.natAbs)ˣ)
    (hu : (u : ZMod q.natAbs) * 2 ^ k = 3 ^ oddCount (numeratorCode q z) k) :
    IsLeast {n : ℕ | 0 < n ∧ numeratorOrbit q z n = z} (k * orderOf u) :=
  rational_least_period hq hp z hred hper k hk hw hmin (orderOf u)
    (rational_least_exponent_eq_orderOf hq hp z hred hper k hw u hu)

/-- The least element of the set of positive periods is Mathlib's
`Function.minimalPeriod`. -/
private theorem minimalPeriod_eq_of_isLeast {α : Type*} {f : α → α} {x : α} {m : ℕ}
    (h : IsLeast {n : ℕ | 0 < n ∧ f^[n] x = x} m) : Function.minimalPeriod f x = m := by
  obtain ⟨⟨hm, hx⟩, hmin⟩ := h
  have hper : Function.IsPeriodicPt f m x := hx
  apply le_antisymm (hper.minimalPeriod_le hm)
  exact hmin ⟨Function.minimalPeriod_pos_of_mem_periodicPts
    (Function.mk_mem_periodicPts hm hper), Function.isPeriodicPt_minimalPeriod f x⟩

/-- Manuscript `thm:order`, least-period assertion, with Mathlib's
`Function.minimalPeriod` for the numerator map. -/
theorem rational_minimalPeriod_orderOf {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hk : 0 < k) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i)
    (hmin : ∀ r : ℕ, 0 < r →
      (∀ i, numeratorCode q z (i + r) = numeratorCode q z i) → k ≤ r)
    (u : (ZMod q.natAbs)ˣ)
    (hu : (u : ZMod q.natAbs) * 2 ^ k = 3 ^ oddCount (numeratorCode q z) k) :
    Function.minimalPeriod (numeratorStep q) z = k * orderOf u := by
  apply minimalPeriod_eq_of_isLeast
  have h := rational_least_period_orderOf hq hp z hred hper k hk hw hmin u hu
  simpa only [numeratorOrbit_eq_iterate] using h

/-- Auxiliary to manuscript `thm:order`: `B = 2^k` is coprime to the odd
denominator `q`. -/
theorem coprime_two_pow_natAbs_of_odd {q : ℤ} (hq : q % 2 = 1) (k : ℕ) :
    Nat.Coprime (2 ^ k) q.natAbs := by
  apply Nat.Coprime.pow_left
  rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_two]
  omega

/-- Auxiliary to manuscript `thm:order`: under its hypotheses `A = 3^s` is
coprime to `q` (see `isUnit_three_pow_zmod`). -/
theorem coprime_three_pow_natAbs {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point)
    (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i) :
    Nat.Coprime (3 ^ oddCount (numeratorCode q z) k) q.natAbs := by
  have h := isUnit_three_pow_zmod hq hp z hred hper k hw
  rw [← ZMod.isUnit_iff_coprime]
  push_cast
  exact h

/-- Manuscript `thm:order`, least-period assertion, with the unit
`A B⁻¹` written explicitly as
`unitOfCoprime (3^s) * (unitOfCoprime (2^k))⁻¹` in `(ZMod q)ˣ`.  The two
coprimality hypotheses are consequences of the other hypotheses
(`coprime_two_pow_natAbs_of_odd`, `coprime_three_pow_natAbs`); they are
arguments only because the unit depends on their proofs. -/
theorem rational_least_period_unitOfCoprime {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q)
    (z : Point) (hred : Int.gcd q (Int.gcd z.1 z.2) = 1)
    (hper : ∃ N : ℕ, 0 < N ∧ numeratorOrbit q z N = z)
    (k : ℕ) (hk : 0 < k) (hw : ∀ i, numeratorCode q z (i + k) = numeratorCode q z i)
    (hmin : ∀ r : ℕ, 0 < r →
      (∀ i, numeratorCode q z (i + r) = numeratorCode q z i) → k ≤ r)
    (h2 : Nat.Coprime (2 ^ k) q.natAbs)
    (h3 : Nat.Coprime (3 ^ oddCount (numeratorCode q z) k) q.natAbs) :
    IsLeast {n : ℕ | 0 < n ∧ numeratorOrbit q z n = z}
      (k * orderOf (ZMod.unitOfCoprime (3 ^ oddCount (numeratorCode q z) k) h3 *
        (ZMod.unitOfCoprime (2 ^ k) h2)⁻¹)) := by
  apply rational_least_period_orderOf hq hp z hred hper k hk hw hmin
  have e2 : (2 : ZMod q.natAbs) ^ k = ((ZMod.unitOfCoprime (2 ^ k) h2 : (ZMod q.natAbs)ˣ) :
      ZMod q.natAbs) := by
    rw [ZMod.coe_unitOfCoprime]
    push_cast
    rfl
  rw [Units.val_mul, e2, mul_assoc, Units.inv_mul, mul_one, ZMod.coe_unitOfCoprime]
  push_cast
  rfl

/-- "With order one for `q = 1`": the unit group modulo `1` is trivial. -/
theorem orderOf_unit_zmod_one (u : (ZMod (1 : ℤ).natAbs)ˣ) : orderOf u = 1 := by
  have h : u = 1 := Units.ext (Subsingleton.elim (α := ZMod 1) _ _)
  rw [h, orderOf_one]


/-! ## Part 5: the example `-(3+2ω)/5` (manuscript, before thm:order)

The rational point `-(3+2ω)/5` has numerator pair `(-3, -2)` over `q = 5`.
It has period two, colors `1, ω` repeated, and constant binary itinerary:
the integer hypothesis of `thm:periodlock` is necessary. -/

/-- The example before manuscript `thm:order`: `-(3+2ω)/5` returns after
two steps. -/
theorem rationalExample_return_two : numeratorOrbit 5 (-3, -2) 2 = (-3, -2) := by decide

/-- The example before manuscript `thm:order`: `-(3+2ω)/5` is not fixed. -/
theorem rationalExample_not_fixed : numeratorOrbit 5 (-3, -2) 1 ≠ (-3, -2) := by decide

/-- The colors along the cycle are `1, ω`. -/
theorem rationalExample_colors :
    colorOf (numeratorOrbit 5 (-3, -2) 0) = CarryColor.one ∧
      colorOf (numeratorOrbit 5 (-3, -2) 1) = CarryColor.omega := by decide

/-- The binary itinerary of `-(3+2ω)/5` is constant (every step is odd). -/
theorem rationalExample_code (i : ℕ) : numeratorCode 5 (-3, -2) i = true := by
  rw [seq_period_mod (numeratorCode_periodic_of_return rationalExample_return_two) i]
  rcases Nat.mod_two_eq_zero_or_one i with h | h <;> rw [h] <;> decide

/-- The example preceding manuscript `thm:order`: the rational point
`-(3+2ω)/5` has least period `2` while its binary itinerary has least
period `1`.  So period locking (`thm:periodlock`) fails for non-integral
rational points. -/
theorem rationalExample_period_lock_fails :
    IsLeast {n : ℕ | 0 < n ∧ numeratorOrbit 5 (-3, -2) n = (-3, -2)} 2 ∧
      IsLeast {r : ℕ | 0 < r ∧
        ∀ i, numeratorCode 5 (-3, -2) (i + r) = numeratorCode 5 (-3, -2) i} 1 := by
  refine ⟨⟨⟨by decide, rationalExample_return_two⟩, ?_⟩, ⟨⟨by decide, ?_⟩, ?_⟩⟩
  · rintro n ⟨hn, hz⟩
    by_contra hlt
    have h1 : n = 1 := by omega
    rw [h1] at hz
    exact rationalExample_not_fixed hz
  · intro i
    rw [rationalExample_code, rationalExample_code]
  · rintro r ⟨hr, -⟩
    exact hr

/-- The example is consistent with `thm:order`: here `q = 5`, `k = 1`,
`s = 1`, and `5 ∣ 2^e - 3^e` exactly for even `e`; the unit
`3 · 2⁻¹ = 4` has order two modulo `5`. -/
theorem rationalExample_order (u : (ZMod (5 : ℤ).natAbs)ˣ)
    (hu : (u : ZMod (5 : ℤ).natAbs) * 2 ^ 1 = 3 ^ 1) : orderOf u = 2 := by
  have hs : oddCount (numeratorCode 5 (-3, -2)) 1 = 1 := by
    simp [oddCount, rationalExample_code]
  have h := rational_least_period_orderOf (q := 5) (by decide) (by decide) (-3, -2)
    (by decide) ⟨2, by decide, rationalExample_return_two⟩ 1 (by decide)
    (fun i => by rw [rationalExample_code, rationalExample_code]) (fun r hr _ => hr) u
    (by rw [hs]; exact hu)
  have h2 := rationalExample_period_lock_fails.1
  have := h.unique h2
  omega


/-! ## Part 6: the same statements for rational points of `ℚ × ℚ`

`ratStep` is the map `F` on rational coordinate pairs with odd
denominators (`RationalTransport.lean`).  The denominator `q` of the
manuscript, "the least positive integer such that `q z ∈ E`", is expressed
literally by `IsLeast {m | ClearsDen z m} q`; it equals
`Nat.lcm z.1.den z.2.den` (`isLeast_clearsDen_lcm`). -/

/-- The binary itinerary of a rational point. -/
def ratCode (z : ℚ × ℚ) (i : ℕ) : Bool := ratBinaryOdd (ratStep^[i] z)

/-- `m` is a positive integer with `m z ∈ E = ℤ[ω]`. -/
def ClearsDen (z : ℚ × ℚ) (m : ℕ) : Prop :=
  0 < m ∧ ∃ a b : ℤ, (m : ℚ) * z.1 = a ∧ (m : ℚ) * z.2 = b

/-- Auxiliary: the binary itinerary of `w / q` is the numerator itinerary. -/
theorem ratCode_div {q : ℤ} (hq : q % 2 = 1) (w : Point) :
    ratCode ((w.1 : ℚ) / q, (w.2 : ℚ) / q) = numeratorCode q w := by
  funext i
  simp only [ratCode, numeratorCode]
  rw [ratStep_iterate_div hq, ratBinaryOdd_div hq]

/-- Auxiliary: `w / q` returns under `ratStep` exactly when the numerator
pair returns under `numeratorStep q`. -/
theorem ratStep_iterate_div_eq_self_iff {q : ℤ} (hq : q % 2 = 1) (w : Point) (n : ℕ) :
    ratStep^[n] ((w.1 : ℚ) / q, (w.2 : ℚ) / q) = ((w.1 : ℚ) / q, (w.2 : ℚ) / q) ↔
      numeratorOrbit q w n = w :=
  ratStep_iterate_div_eq_iff hq w n 0

/-- The least clearing denominator is the least common multiple of the two
reduced coordinate denominators. -/
theorem isLeast_clearsDen_lcm (z : ℚ × ℚ) :
    IsLeast {m : ℕ | ClearsDen z m} (Nat.lcm z.1.den z.2.den) := by
  have key : ∀ x : ℚ, ∀ L : ℕ, x.den ∣ L → ∃ a : ℤ, (L : ℚ) * x = a := by
    intro x L hL
    obtain ⟨c, rfl⟩ := hL
    refine ⟨x.num * c, ?_⟩
    have h := Rat.mul_den_eq_num x
    push_cast
    rw [← h]
    ring
  have key2 : ∀ x : ℚ, ∀ m : ℕ, 0 < m → (∃ a : ℤ, (m : ℚ) * x = a) → x.den ∣ m := by
    rintro x m hm ⟨a, ha⟩
    have hmQ : (m : ℚ) ≠ 0 := by exact_mod_cast hm.ne'
    have hx : x = Rat.divInt a (m : ℤ) := by
      rw [Rat.divInt_eq_div, ← ha]
      push_cast
      field_simp
    have h := Rat.den_dvd a (m : ℤ)
    rw [← hx] at h
    exact Int.natCast_dvd_natCast.mp h
  constructor
  · obtain ⟨a, ha⟩ := key z.1 _ (Nat.dvd_lcm_left z.1.den z.2.den)
    obtain ⟨b, hb⟩ := key z.2 _ (Nat.dvd_lcm_right z.1.den z.2.den)
    exact ⟨Nat.lcm_pos z.1.den_pos z.2.den_pos, a, b, ha, hb⟩
  · rintro m ⟨hm, a, b, ha, hb⟩
    exact Nat.le_of_dvd hm (Nat.lcm_dvd (key2 z.1 m hm ⟨a, ha⟩) (key2 z.2 m hm ⟨b, hb⟩))

/-- If `q` is the least clearing denominator of `z` and `q z = (a, b)`,
then `gcd(q, a, b) = 1`: otherwise `q / gcd` would be a smaller clearing
denominator. -/
theorem gcd_eq_one_of_isLeast_clearsDen {z : ℚ × ℚ} {q : ℕ}
    (hq : IsLeast {m : ℕ | ClearsDen z m} q) {a b : ℤ}
    (ha : (q : ℚ) * z.1 = a) (hb : (q : ℚ) * z.2 = b) :
    Int.gcd q (Int.gcd a b) = 1 := by
  obtain ⟨⟨hq0, -⟩, hmin⟩ := hq
  have hgq : ((Int.gcd q (Int.gcd a b) : ℕ) : ℤ) ∣ (q : ℤ) := Int.gcd_dvd_left _ _
  have hgab : ((Int.gcd q (Int.gcd a b) : ℕ) : ℤ) ∣ ((Int.gcd a b : ℕ) : ℤ) :=
    Int.gcd_dvd_right _ _
  have hga : ((Int.gcd q (Int.gcd a b) : ℕ) : ℤ) ∣ a := hgab.trans (Int.gcd_dvd_left _ _)
  have hgb : ((Int.gcd q (Int.gcd a b) : ℕ) : ℤ) ∣ b := hgab.trans (Int.gcd_dvd_right _ _)
  generalize Int.gcd q (Int.gcd a b) = g at hgq hga hgb ⊢
  obtain ⟨q', hq'⟩ := Int.natCast_dvd_natCast.mp hgq
  obtain ⟨a', ha'⟩ := hga
  obtain ⟨b', hb'⟩ := hgb
  have hgpos : 0 < g := Nat.pos_of_ne_zero (by
    rintro rfl
    rw [Nat.zero_mul] at hq'
    omega)
  have hq'pos : 0 < q' := Nat.pos_of_ne_zero (by
    rintro rfl
    rw [Nat.mul_zero] at hq'
    omega)
  have hgQ : (g : ℚ) ≠ 0 := by exact_mod_cast hgpos.ne'
  have hqg : (q : ℚ) = (g : ℚ) * (q' : ℚ) := by rw [hq']; push_cast; ring
  have hmem : ClearsDen z q' := by
    refine ⟨hq'pos, a', b', ?_, ?_⟩
    · apply mul_left_cancel₀ hgQ
      rw [← mul_assoc, ← hqg, ha, ha']
      push_cast
      ring
    · apply mul_left_cancel₀ hgQ
      rw [← mul_assoc, ← hqg, hb, hb']
      push_cast
      ring
  have hle : q ≤ q' := hmin hmem
  rw [hq'] at hle
  have h1 : g * q' ≤ 1 * q' := by omega
  have := Nat.le_of_mul_le_mul_right h1 hq'pos
  omega

/-- The lowest-terms hypothesis `gcd(q, w.1, w.2) = 1` of
`rational_block_return` is exactly the manuscript's hypothesis that `q` is
the least positive integer with `q · (w / q) ∈ E`. -/
theorem isLeast_clearsDen_div_iff {q : ℕ} (hq : 0 < q) (w : Point) :
    IsLeast {m : ℕ | ClearsDen ((w.1 : ℚ) / (q : ℚ), (w.2 : ℚ) / (q : ℚ)) m} q ↔
      Int.gcd q (Int.gcd w.1 w.2) = 1 := by
  have hqQ : (q : ℚ) ≠ 0 := by exact_mod_cast hq.ne'
  have h1 : (q : ℚ) * ((w.1 : ℚ) / (q : ℚ)) = w.1 := by field_simp
  have h2 : (q : ℚ) * ((w.2 : ℚ) / (q : ℚ)) = w.2 := by field_simp
  constructor
  · intro h
    exact gcd_eq_one_of_isLeast_clearsDen h h1 h2
  · intro hred
    refine ⟨⟨hq, w.1, w.2, h1, h2⟩, ?_⟩
    rintro m ⟨hm, a, b, ha, hb⟩
    have e1 : (m : ℤ) * w.1 = q * a := by
      have h : (m : ℚ) * (w.1 : ℚ) = (q : ℚ) * (a : ℚ) := by
        rw [← ha]
        field_simp
      exact_mod_cast h
    have e2 : (m : ℤ) * w.2 = q * b := by
      have h : (m : ℚ) * (w.2 : ℚ) = (q : ℚ) * (b : ℚ) := by
        rw [← hb]
        field_simp
      exact_mod_cast h
    have hd : (q : ℤ) ∣ (m : ℤ) :=
      (dvd_scaled_coords_iff hred (m : ℤ)).mp ⟨⟨a, e1⟩, ⟨b, e2⟩⟩
    exact Nat.le_of_dvd hm (Int.natCast_dvd_natCast.mp hd)

/-- A rational point with odd coordinate denominators is `w / q` with `q`
its least clearing denominator, `q` odd, and `gcd(q, w.1, w.2) = 1`. -/
theorem exists_reduced_numerator {z : ℚ × ℚ} (hz : OddDen₂ z) {q : ℕ}
    (hq : IsLeast {m : ℕ | ClearsDen z m} q) :
    ∃ w : Point, (q : ℤ) % 2 = 1 ∧ (0 : ℤ) < q ∧ Int.gcd q (Int.gcd w.1 w.2) = 1 ∧
      z = ((w.1 : ℚ) / ((q : ℤ) : ℚ), (w.2 : ℚ) / ((q : ℤ) : ℚ)) := by
  have hq_eq : q = Nat.lcm z.1.den z.2.den := hq.unique (isLeast_clearsDen_lcm z)
  obtain ⟨⟨hq0, a, b, ha, hb⟩, -⟩ := id hq
  have hqQ : (q : ℚ) ≠ 0 := by exact_mod_cast hq0.ne'
  refine ⟨(a, b), ?_, by exact_mod_cast hq0, gcd_eq_one_of_isLeast_clearsDen hq ha hb, ?_⟩
  · -- `q` is odd: it divides the odd number `z.1.den * z.2.den`
    obtain ⟨h1, h2⟩ := hz
    have hdvd : q ∣ z.1.den * z.2.den := by
      rw [hq_eq]
      exact Nat.lcm_dvd (Nat.dvd_mul_right _ _) (Nat.dvd_mul_left _ _)
    have hM : (z.1.den * z.2.den) % 2 = 1 := by rw [Nat.mul_mod, h1, h2]
    obtain ⟨c, hc⟩ := hdvd
    rw [hc, Nat.mul_mod] at hM
    rcases Nat.mod_two_eq_zero_or_one q with h | h
    · rw [h] at hM
      simp at hM
    · omega
  · refine Prod.ext ?_ ?_
    · simp only [Int.cast_natCast]
      rw [← ha]
      field_simp
    · simp only [Int.cast_natCast]
      rw [← hb]
      field_simp

/-- Manuscript `thm:order` (rational block returns), first assertion, for
points of `ℚ × ℚ`.  Let `z` be a rational state with odd coordinate
denominators which is periodic under `F = ratStep`, let its binary
itinerary be `k`-periodic with `s` odd steps among the first `k`, and let
`q` be the least positive integer with `q z ∈ E`.  Then for every `e`,
`F^{ek} z = z ↔ q ∣ B^e - A^e`, where `B = 2^k`, `A = 3^s`. -/
theorem rat_block_return {z : ℚ × ℚ} (hz : OddDen₂ z) {q : ℕ}
    (hq : IsLeast {m : ℕ | ClearsDen z m} q)
    (hper : ∃ N : ℕ, 0 < N ∧ ratStep^[N] z = z)
    (k : ℕ) (hw : ∀ i, ratCode z (i + k) = ratCode z i) (e : ℕ) :
    ratStep^[e * k] z = z ↔
      (q : ℤ) ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (ratCode z) k) ^ e := by
  obtain ⟨w, hodd, hpos, hred, rfl⟩ := exists_reduced_numerator hz hq
  rw [ratCode_div hodd] at hw ⊢
  rw [ratStep_iterate_div_eq_self_iff hodd]
  simp only [ratStep_iterate_div_eq_self_iff hodd] at hper
  exact rational_block_return hodd hpos w hred hper k hw e

/-- Manuscript `thm:order` for points of `ℚ × ℚ`, return-time form: if `k`
is the least positive binary period, the return times of `z` are exactly
the multiples `k e` with `q ∣ B^e - A^e`. -/
theorem rat_return_iff {z : ℚ × ℚ} (hz : OddDen₂ z) {q : ℕ}
    (hq : IsLeast {m : ℕ | ClearsDen z m} q)
    (hper : ∃ N : ℕ, 0 < N ∧ ratStep^[N] z = z)
    (k : ℕ) (hk : 0 < k) (hw : ∀ i, ratCode z (i + k) = ratCode z i)
    (hmin : ∀ r : ℕ, 0 < r → (∀ i, ratCode z (i + r) = ratCode z i) → k ≤ r)
    (n : ℕ) :
    ratStep^[n] z = z ↔
      ∃ e : ℕ, n = k * e ∧
        (q : ℤ) ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (ratCode z) k) ^ e := by
  obtain ⟨w, hodd, hpos, hred, rfl⟩ := exists_reduced_numerator hz hq
  rw [ratCode_div hodd] at hw hmin ⊢
  rw [ratStep_iterate_div_eq_self_iff hodd]
  simp only [ratStep_iterate_div_eq_self_iff hodd] at hper
  exact rational_return_iff hodd hpos w hred hper k hk hw hmin n

/-- Manuscript `thm:order`, least-period assertion, for points of `ℚ × ℚ`:
if moreover `k` is the least positive period of the binary itinerary, the
least positive period of `z` under `F = ratStep` is `k · ord_q(A B⁻¹)`.
The unit `u = A B⁻¹` of `(ℤ/q)ˣ` is given by `u * 2^k = 3^s`. -/
theorem rat_least_period_orderOf {z : ℚ × ℚ} (hz : OddDen₂ z) {q : ℕ}
    (hq : IsLeast {m : ℕ | ClearsDen z m} q)
    (hper : ∃ N : ℕ, 0 < N ∧ ratStep^[N] z = z)
    (k : ℕ) (hk : 0 < k) (hw : ∀ i, ratCode z (i + k) = ratCode z i)
    (hmin : ∀ r : ℕ, 0 < r → (∀ i, ratCode z (i + r) = ratCode z i) → k ≤ r)
    (u : (ZMod q)ˣ) (hu : (u : ZMod q) * 2 ^ k = 3 ^ oddCount (ratCode z) k) :
    IsLeast {n : ℕ | 0 < n ∧ ratStep^[n] z = z} (k * orderOf u) := by
  obtain ⟨w, hodd, hpos, hred, rfl⟩ := exists_reduced_numerator hz hq
  rw [ratCode_div hodd] at hw hmin hu
  simp only [ratStep_iterate_div_eq_self_iff hodd] at hper ⊢
  exact rational_least_period_orderOf (q := (q : ℤ)) hodd hpos w hred hper k hk hw hmin u hu

/-- The same with Mathlib's `Function.minimalPeriod`. -/
theorem rat_minimalPeriod_orderOf {z : ℚ × ℚ} (hz : OddDen₂ z) {q : ℕ}
    (hq : IsLeast {m : ℕ | ClearsDen z m} q)
    (hper : ∃ N : ℕ, 0 < N ∧ ratStep^[N] z = z)
    (k : ℕ) (hk : 0 < k) (hw : ∀ i, ratCode z (i + k) = ratCode z i)
    (hmin : ∀ r : ℕ, 0 < r → (∀ i, ratCode z (i + r) = ratCode z i) → k ≤ r)
    (u : (ZMod q)ˣ) (hu : (u : ZMod q) * 2 ^ k = 3 ^ oddCount (ratCode z) k) :
    Function.minimalPeriod ratStep z = k * orderOf u :=
  minimalPeriod_eq_of_isLeast (rat_least_period_orderOf hz hq hper k hk hw hmin u hu)

/-- The unit `A B⁻¹` exists and is unique, for rational points. -/
theorem rat_ratio_unit_existsUnique {z : ℚ × ℚ} (hz : OddDen₂ z) {q : ℕ}
    (hq : IsLeast {m : ℕ | ClearsDen z m} q)
    (hper : ∃ N : ℕ, 0 < N ∧ ratStep^[N] z = z)
    (k : ℕ) (hw : ∀ i, ratCode z (i + k) = ratCode z i) :
    ∃! u : (ZMod q)ˣ, (u : ZMod q) * 2 ^ k = 3 ^ oddCount (ratCode z) k := by
  obtain ⟨w, hodd, hpos, hred, rfl⟩ := exists_reduced_numerator hz hq
  rw [ratCode_div hodd] at hw ⊢
  simp only [ratStep_iterate_div_eq_self_iff hodd] at hper
  exact rational_ratio_unit_existsUnique (q := (q : ℤ)) hodd hpos w hred hper k hw

/-- The example of the manuscript as a point of `ℚ × ℚ`:
`-(3+2ω)/5` has period two under `F`, is not fixed, and has constant
binary itinerary. -/
theorem rationalExample_ratStep :
    ratStep^[2] ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) = ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) ∧
      ratStep ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) ≠ ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) ∧
      ∀ i, ratCode ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) i = true := by
  have hz : ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) =
      ((((-3, -2) : Point).1 : ℚ) / ((5 : ℤ) : ℚ),
        (((-3, -2) : Point).2 : ℚ) / ((5 : ℤ) : ℚ)) := by
    norm_num
  rw [hz]
  refine ⟨?_, ?_, ?_⟩
  · exact (ratStep_iterate_div_eq_self_iff (by decide) _ 2).mpr rationalExample_return_two
  · intro h
    exact rationalExample_not_fixed
      ((ratStep_iterate_div_eq_self_iff (q := 5) (by decide) (-3, -2) 1).mp h)
  · intro i
    rw [ratCode_div (by decide)]
    exact rationalExample_code i

/-- The least period of the example as a point of `ℚ × ℚ`. -/
theorem rationalExample_minimalPeriod :
    Function.minimalPeriod ratStep ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) = 2 := by
  obtain ⟨h2, h1, -⟩ := rationalExample_ratStep
  apply minimalPeriod_eq_of_isLeast
  refine ⟨⟨by decide, h2⟩, ?_⟩
  rintro n ⟨hn, hz⟩
  by_contra hlt
  have hn1 : n = 1 := by omega
  subst hn1
  exact h1 hz

/-- The hypotheses of `rat_block_return` and `rat_least_period_orderOf` are
satisfiable: they hold for `z = -(3+2ω)/5` with `q = 5` and `k = 1`. -/
theorem rationalExample_hypotheses :
    OddDen₂ ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) ∧
      IsLeast {m : ℕ | ClearsDen ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) m} 5 ∧
      (∃ N : ℕ, 0 < N ∧
        ratStep^[N] ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) = ((-3 / 5 : ℚ), (-2 / 5 : ℚ))) ∧
      (∀ i, ratCode ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) (i + 1) =
        ratCode ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) i) ∧
      (∀ r : ℕ, 0 < r →
        (∀ i, ratCode ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) (i + r) =
          ratCode ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) i) → 1 ≤ r) := by
  obtain ⟨h2, -, hc⟩ := rationalExample_ratStep
  refine ⟨?_, ?_, ⟨2, by decide, h2⟩, fun i => by rw [hc, hc], fun r hr _ => hr⟩
  · have e : ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) =
        ((((-3, -2) : Point).1 : ℚ) / ((5 : ℤ) : ℚ),
          (((-3, -2) : Point).2 : ℚ) / ((5 : ℤ) : ℚ)) := by
      norm_num
    rw [e]
    exact oddDen₂_div (by decide) (-3, -2)
  · have e : ((-3 / 5 : ℚ), (-2 / 5 : ℚ)) =
        ((((-3, -2) : Point).1 : ℚ) / ((5 : ℕ) : ℚ),
          (((-3, -2) : Point).2 : ℚ) / ((5 : ℕ) : ℚ)) := by
      norm_num
    rw [e]
    exact (isLeast_clearsDen_div_iff (by decide) (-3, -2)).mpr (by decide)

#print axioms orbit_return_iff_code_periodic
#print axioms period_lock_isLeast
#print axioms period_lock_exists
#print axioms period_lock_minimalPeriod
#print axioms return_replicate_iff
#print axioms integralReturnPoints_replicate
#print axioms integralReturnWords_replicate_card
#print axioms mem_integralReturnWords_replicate_iff
#print axioms rational_block_return
#print axioms rational_block_return_needs_reduced
#print axioms rational_return_iff
#print axioms rational_least_period
#print axioms rational_least_exponent_exists
#print axioms rational_ratio_unit_existsUnique
#print axioms rational_least_exponent_eq_orderOf
#print axioms rational_least_period_orderOf
#print axioms rational_minimalPeriod_orderOf
#print axioms rational_least_period_unitOfCoprime
#print axioms rationalExample_period_lock_fails
#print axioms rationalExample_order
#print axioms isLeast_clearsDen_lcm
#print axioms isLeast_clearsDen_div_iff
#print axioms rat_block_return
#print axioms rat_return_iff
#print axioms rat_least_period_orderOf
#print axioms rat_minimalPeriod_orderOf
#print axioms rat_ratio_unit_existsUnique
#print axioms rationalExample_ratStep
#print axioms rationalExample_minimalPeriod
#print axioms rationalExample_hypotheses

end ColoredCarry
