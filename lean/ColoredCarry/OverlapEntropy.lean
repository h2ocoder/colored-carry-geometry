import ColoredCarry.Overlap
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Tactic

/-!
# The overlap code in entropy form (manuscript `thm:overlapcode`)

Manuscript `paper/colored_carry_geometry.tex`, Section "Overlapping
comparisons on one trajectory", Theorem `thm:overlapcode` (lines 2521–2534).

Fix an odd `q` and an orbit `x_i = scalarOrbit q x i` of the shortened map
with denominator `q`.  For a lag `d`, a window length `L`, a horizon `N` and a
finite set `S` of times, the manuscript writes

* `a_j = x_j mod 2`                         (`parityBit q x j`),
* `e_j = a_j xor a_{j+d}`                   (`mismatch q x d j`, a natural `0/1`),
* `m = ∑_{j<N} e_j`                          (`mismatchCount q x d N`),
* `c_j = #{t ∈ S : t ≤ j < t + L}`          (`cover S L j`),
* `E = ∑_{j<N} c_j e_j`                      (`chargedMismatch q x d S L N`),
* `V = #S`,

and states `V (log₂ V − d) ≤ V L H₂(E/(V L)) ≤ L N H₂(m/N)`.

Correspondence with `ColoredCarry.Overlap`: `Overlap.score z d a b i` compares
the parities of `z i` and `z (i+d)` (lag `d` *forward*), so
`score (scalarOrbit q x) d a b j = if e_j = 0 then a else b` (`score_eq`), and
`Overlap.lag_mass` multiplies the scores at the absolute indices
`t, t+1, …, t+L-1` of a window starting at `t`.  These are exactly the
indices `j` with `t ≤ j < t + L` counted by `c_j`.

Contents.

* O1: the definitions and `cover_le`, `sum_cover`, `chargedMismatch_le_mul`,
  `chargedMismatch_le`, `card_mul_sub_chargedMismatch_le`, and the double
  counting identity `chargedMismatch_eq_sum_windows`.
* O2: `inner_weight_bound`, the inner inequality in exponentiated integer
  form for arbitrary natural weights.
* O3: `overlap_code_inner`, `overlap_code_outer`, `overlap_code`, the real
  logarithmic statements with `H₂ = Real.binEntropy / Real.log 2`, and
  `overlap_code_manuscript`, the same chain under the literal hypotheses of
  the manuscript.
* O4: `overlap_instance`, a kernel-checked instance on the orbit of `27`.

Limits.  The asymptotic remark after the theorem (manuscript line 2535) is
not formalized.  The hypothesis `0 < d` cannot be dropped, and the selected
times must satisfy `t + L ≤ N`; see the docstring of `overlap_code` for the
counterexamples.
-/

namespace ColoredCarry.OverlapEntropy
open Finset

/-! ## O1. Definitions and counting facts -/

/-- The parity bit `a_j = x_j mod 2` of the orbit `x_j = scalarOrbit q x j`
(manuscript line 2517). -/
def parityBit (q x : ℤ) (j : ℕ) : Bool := decide (scalarOrbit q x j % 2 = 1)

/-- The mismatch indicator `e_j = a_j xor a_{j+d}` at lag `d`, as a natural
number `0` or `1` (manuscript line 2521). -/
def mismatch (q x : ℤ) (d j : ℕ) : ℕ :=
  (xor (parityBit q x j) (parityBit q x (j + d))).toNat

/-- The number of mismatches `m = ∑_{j<N} e_j` (manuscript line 2521). -/
def mismatchCount (q x : ℤ) (d N : ℕ) : ℕ := ∑ j ∈ range N, mismatch q x d j

/-- The multiplicity `c_j = #{t ∈ S : t ≤ j < t + L}` (manuscript
`thm:overlapcode`). -/
def cover (S : Finset ℕ) (L j : ℕ) : ℕ := #{t ∈ S | t ≤ j ∧ j < t + L}

/-- The charged mismatch count `E = ∑_{j<N} c_j e_j` (manuscript
`thm:overlapcode`). -/
def chargedMismatch (q x : ℤ) (d : ℕ) (S : Finset ℕ) (L N : ℕ) : ℕ :=
  ∑ j ∈ range N, cover S L j * mismatch q x d j

theorem mismatch_le_one (q x : ℤ) (d j : ℕ) : mismatch q x d j ≤ 1 :=
  Bool.toNat_le _

/-- `e_j` is `0` exactly when `x_j` and `x_{j+d}` have the same parity. -/
theorem mismatch_eq_ite (q x : ℤ) (d j : ℕ) :
    mismatch q x d j =
      if scalarOrbit q x j % 2 = scalarOrbit q x (j + d) % 2 then 0 else 1 := by
  unfold mismatch parityBit
  rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x j) with h1 | h1 <;>
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x (j + d)) with h2 | h2 <;>
    simp [h1, h2]

/-- The score of `ColoredCarry.Overlap` is the weight `a` on agreement
(`e_j = 0`) and `b` on mismatch (`e_j = 1`). -/
theorem score_eq (q x : ℤ) (d a b j : ℕ) :
    Overlap.score (scalarOrbit q x) d a b j =
      if mismatch q x d j = 0 then a else b := by
  rw [mismatch_eq_ite]
  unfold Overlap.score
  split <;> simp

theorem mismatchCount_le (q x : ℤ) (d N : ℕ) : mismatchCount q x d N ≤ N := by
  unfold mismatchCount
  simpa using sum_le_sum (s := range N) (fun j _ => mismatch_le_one q x d j)

/-- `c_j ≤ L`: an absolute index lies in at most `L` windows of length `L`. -/
theorem cover_le (S : Finset ℕ) (L j : ℕ) : cover S L j ≤ L := by
  unfold cover
  calc #{t ∈ S | t ≤ j ∧ j < t + L} ≤ #(Icc (j + 1 - L) j) := by
        apply card_le_card
        intro t ht
        obtain ⟨-, h1, h2⟩ := mem_filter.mp ht
        exact mem_Icc.mpr ⟨by omega, h1⟩
    _ ≤ L := by rw [Nat.card_Icc]; omega

/-- Double counting: a sum over absolute indices weighted by `c_j` equals the
sum over the windows, when every window `[t, t+L)` lies inside `[0, N)`. -/
theorem sum_cover_mul (f : ℕ → ℕ) (S : Finset ℕ) (L N : ℕ)
    (hs : ∀ t ∈ S, t + L ≤ N) :
    ∑ j ∈ range N, cover S L j * f j = ∑ t ∈ S, ∑ i ∈ range L, f (t + i) := by
  unfold cover
  simp_rw [card_filter, sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro t ht
  simp_rw [ite_mul, one_mul, zero_mul]
  rw [← sum_filter]
  have hset : (range N).filter (fun j => t ≤ j ∧ j < t + L) = Ico t (t + L) := by
    ext j
    simp only [mem_filter, mem_range, mem_Ico]
    have := hs t ht
    omega
  rw [hset, sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]

/-- `∑_{j<N} c_j = V L` when every selected time `t` has `t + L ≤ N`. -/
theorem sum_cover (S : Finset ℕ) (L N : ℕ) (hs : ∀ t ∈ S, t + L ≤ N) :
    ∑ j ∈ range N, cover S L j = #S * L := by
  have h := sum_cover_mul (fun _ => 1) S L N hs
  simpa using h

/-- `E` is the total number of mismatches seen by the windows, with
multiplicity: `E = ∑_{t∈S} ∑_{i<L} e_{t+i}`. -/
theorem chargedMismatch_eq_sum_windows (q x : ℤ) (d : ℕ) (S : Finset ℕ) (L N : ℕ)
    (hs : ∀ t ∈ S, t + L ≤ N) :
    chargedMismatch q x d S L N =
      ∑ t ∈ S, ∑ i ∈ range L, mismatch q x d (t + i) :=
  sum_cover_mul _ S L N hs

/-- `E ≤ L m` (no hypothesis on `S` is needed). -/
theorem chargedMismatch_le_mul (q x : ℤ) (d : ℕ) (S : Finset ℕ) (L N : ℕ) :
    chargedMismatch q x d S L N ≤ L * mismatchCount q x d N := by
  unfold chargedMismatch mismatchCount
  rw [mul_sum]
  exact sum_le_sum fun j _ => Nat.mul_le_mul_right _ (cover_le S L j)

/-- `E ≤ V L` when every selected time `t` has `t + L ≤ N`. -/
theorem chargedMismatch_le (q x : ℤ) (d : ℕ) (S : Finset ℕ) (L N : ℕ)
    (hs : ∀ t ∈ S, t + L ≤ N) :
    chargedMismatch q x d S L N ≤ #S * L := by
  rw [← sum_cover S L N hs]
  unfold chargedMismatch
  exact sum_le_sum fun j _ =>
    (Nat.mul_le_mul_left _ (mismatch_le_one q x d j)).trans (by simp)

/-- `V L − E ≤ L (N − m)` when every selected time `t` has `t + L ≤ N`
(truncated subtraction; both differences are genuine by
`chargedMismatch_le` and `mismatchCount_le`). -/
theorem card_mul_sub_chargedMismatch_le (q x : ℤ) (d : ℕ) (S : Finset ℕ) (L N : ℕ)
    (hs : ∀ t ∈ S, t + L ≤ N) :
    #S * L - chargedMismatch q x d S L N ≤ L * (N - mismatchCount q x d N) := by
  have hagree : ∑ j ∈ range N, (1 - mismatch q x d j) = N - mismatchCount q x d N := by
    have h : ∑ j ∈ range N, (1 - mismatch q x d j) + mismatchCount q x d N = N := by
      unfold mismatchCount
      rw [← sum_add_distrib,
        sum_congr rfl (fun j _ => Nat.sub_add_cancel (mismatch_le_one q x d j))]
      simp
    omega
  have hle : #S * L ≤
      chargedMismatch q x d S L N + L * (N - mismatchCount q x d N) := by
    rw [← sum_cover S L N hs, ← hagree, mul_sum]
    unfold chargedMismatch
    rw [← sum_add_distrib]
    apply sum_le_sum
    intro j _
    have hc := cover_le S L j
    obtain h | h : mismatch q x d j = 0 ∨ mismatch q x d j = 1 := by
      have := mismatch_le_one q x d j
      omega
    · rw [h]; simpa using hc
    · rw [h]; simp
  omega

/-! ## O2. The inner inequality in exponentiated integer form -/

/-- A product of two-valued weights selected by a `0/1` sequence. -/
theorem prod_ite_pow (e : ℕ → ℕ) (he : ∀ i, e i ≤ 1) (a b : ℕ) (s : Finset ℕ) :
    ∏ i ∈ s, (if e i = 0 then a else b) =
      a ^ (#s - ∑ i ∈ s, e i) * b ^ (∑ i ∈ s, e i) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    have hle : ∑ j ∈ s, e j ≤ #s := by
      simpa using sum_le_sum (s := s) (fun j _ => he j)
    rw [prod_insert hi, sum_insert hi, card_insert_of_notMem hi, ih]
    obtain h | h : e i = 0 ∨ e i = 1 := by have := he i; omega
    · rw [h]
      have e1 : #s + 1 - (0 + ∑ j ∈ s, e j) = (#s - ∑ j ∈ s, e j) + 1 := by omega
      rw [e1, Nat.zero_add, pow_succ]
      simp only [↓reduceIte]
      ring
    · rw [h]
      have e1 : #s + 1 - (1 + ∑ j ∈ s, e j) = #s - ∑ j ∈ s, e j := by omega
      rw [e1, pow_add]
      simp only [one_ne_zero, ↓reduceIte, pow_one]
      ring

/-- The mass of one window: `a` to the number of agreements times `b` to the
number of mismatches among the `L` comparisons starting at `t`. -/
theorem window_prod (q x : ℤ) (d a b L t : ℕ) :
    ∏ i ∈ range L, Overlap.score (scalarOrbit q x) d a b (t + i) =
      a ^ (L - ∑ i ∈ range L, mismatch q x d (t + i)) *
        b ^ (∑ i ∈ range L, mismatch q x d (t + i)) := by
  simp_rw [score_eq]
  have h := prod_ite_pow (fun i => mismatch q x d (t + i))
    (fun i => mismatch_le_one q x d (t + i)) a b (range L)
  simpa using h

/-- **Inner inequality of `thm:overlapcode`, exponentiated integer form**
(manuscript lines 2527–2533: the masses of the selected words sum to at most
one, then AM–GM).  For an odd `q`, a lag `d ≥ 1`, and a set `S` of `V = #S`
times with `t + L ≤ N`, states `1 ≤ x_t ≤ 2^(d+L)` pairwise distinct on `S`,
and for all natural weights `a` (agreement) and `b` (mismatch):

`V^V · a^(V L − E) · b^E ≤ (2^d)^V · (a+b)^(V L)`.

With real weights `a = 1 − q`, `b = q` and logarithms this is the manuscript's
displayed inequality `V(log₂ V − d) ≤ −E log₂ q − (V L − E) log₂(1 − q)`.
It is obtained from `Overlap.lag_mass` and `Overlap.prod_cap`. -/
theorem inner_weight_bound (q x : ℤ) (hq : q % 2 = 1) (S : Finset ℕ)
    (a b d L N : ℕ) (hd : 0 < d) (hs : ∀ t ∈ S, t + L ≤ N)
    (hb : ∀ t ∈ S, 1 ≤ scalarOrbit q x t ∧ scalarOrbit q x t ≤ 2 ^ (d + L))
    (hi : Set.InjOn (scalarOrbit q x) ↑S) :
    #S ^ #S * a ^ (#S * L - chargedMismatch q x d S L N) *
        b ^ chargedMismatch q x d S L N ≤
      (2 ^ d) ^ #S * (a + b) ^ (#S * L) := by
  let Et : ℕ → ℕ := fun t => ∑ i ∈ range L, mismatch q x d (t + i)
  have hEt : ∀ t, Et t ≤ L := fun t => by
    simpa using sum_le_sum (s := range L) (fun i _ => mismatch_le_one q x d (t + i))
  have hE : chargedMismatch q x d S L N = ∑ t ∈ S, Et t :=
    chargedMismatch_eq_sum_windows q x d S L N hs
  have hlm := Overlap.lag_mass q x hq S a b d L hd hb hi
  simp_rw [window_prod] at hlm
  have h : ∑ t ∈ S, #S * (a ^ (L - Et t) * b ^ Et t) ≤ #S * (2 ^ d * (a + b) ^ L) := by
    rw [← mul_sum]
    exact Nat.mul_le_mul_left _ hlm
  have p := Overlap.prod_cap S _ _ h
  have hsub : ∑ t ∈ S, (L - Et t) = #S * L - ∑ t ∈ S, Et t := by
    have h' : ∑ t ∈ S, (L - Et t) + ∑ t ∈ S, Et t = #S * L := by
      rw [← sum_add_distrib, sum_congr rfl (fun t _ => Nat.sub_add_cancel (hEt t))]
      simp
    omega
  rw [prod_mul_distrib, prod_const, prod_mul_distrib, prod_pow_eq_pow_sum,
    prod_pow_eq_pow_sum, hsub, ← hE] at p
  rw [mul_assoc]
  refine p.trans (le_of_eq ?_)
  rw [mul_pow, ← pow_mul (a + b), Nat.mul_comm L]

/-! ## O3. Logarithmic (entropy) form -/

/-- Base-two binary entropy `H₂(p) = −p log₂ p − (1−p) log₂(1−p)`, defined as
Mathlib's natural-logarithm `Real.binEntropy` divided by `Real.log 2`.  The
convention `0 log 0 = 0` of the manuscript (line 2521) is built in, because
`Real.log 0 = 0`; see `H₂_eq`, `H₂_zero`, `H₂_one`. -/
noncomputable def H₂ (p : ℝ) : ℝ := Real.binEntropy p / Real.log 2

/-- `H₂` written with base-two logarithms. -/
theorem H₂_eq (p : ℝ) :
    H₂ p = -(p * Real.logb 2 p) - (1 - p) * Real.logb 2 (1 - p) := by
  unfold H₂ Real.binEntropy Real.logb
  rw [Real.log_inv, Real.log_inv]
  ring

@[simp] theorem H₂_zero : H₂ 0 = 0 := by simp [H₂]

@[simp] theorem H₂_one : H₂ 1 = 0 := by simp [H₂]

theorem H₂_nonneg {p : ℝ} (h0 : 0 ≤ p) (h1 : p ≤ 1) : 0 ≤ H₂ p :=
  div_nonneg (Real.binEntropy_nonneg h0 h1) (Real.log_nonneg (by norm_num))

private theorem self_pow_pos (n : ℕ) : 0 < (n : ℝ) ^ n := by
  rcases Nat.eq_zero_or_pos n with rfl | h
  · simp
  · exact pow_pos (Nat.cast_pos.mpr h) n

/-- `n · h(k/n) = n log n − k log k − (n−k) log(n−k)` (natural logarithms,
`0 log 0 = 0`). -/
private theorem mul_binEntropy_div (n k : ℝ) (hn : n ≠ 0) :
    n * Real.binEntropy (k / n) =
      n * Real.log n - k * Real.log k - (n - k) * Real.log (n - k) := by
  have h1 : k / n * Real.log (k / n) = k / n * (Real.log k - Real.log n) := by
    by_cases hk : k = 0
    · simp [hk]
    · rw [Real.log_div hk hn]
  have h2 : (1 - k / n) * Real.log (1 - k / n) =
      (n - k) / n * (Real.log (n - k) - Real.log n) := by
    have e : 1 - k / n = (n - k) / n := by field_simp
    rw [e]
    by_cases hk : n - k = 0
    · simp [hk]
    · rw [Real.log_div hk hn]
  unfold Real.binEntropy
  rw [Real.log_inv, Real.log_inv]
  have e3 : n * (k / n * -Real.log (k / n) + (1 - k / n) * -Real.log (1 - k / n)) =
      -(n * (k / n * Real.log (k / n))) - n * ((1 - k / n) * Real.log (1 - k / n)) := by
    ring
  rw [e3, h1, h2]
  field_simp
  ring

private theorem neg_mul_log_le (p q : ℝ) (hp : 0 ≤ p) (hq : 0 < q) :
    -(p * Real.log p) ≤ -(p * Real.log q) + (q - p) := by
  rcases hp.eq_or_lt with rfl | hp'
  · simpa using hq.le
  · have h := Real.log_le_sub_one_of_pos (div_pos hq hp')
    rw [Real.log_div hq.ne' hp'.ne'] at h
    have h' := mul_le_mul_of_nonneg_left h hp
    have e : p * (q / p - 1) = q - p := by field_simp
    rw [e] at h'
    linarith

/-- **Gibbs' inequality, two-point form** (cross-entropy is at least entropy):
for `0 ≤ p ≤ 1` and `0 < q < 1`,
`h(p) ≤ −p log q − (1−p) log(1−q)`.  This is the statement "minimize at
`q = E/(VL)`" in the proof of `thm:overlapcode` (manuscript line 2533).  The
condition `0 < q < 1` is needed with the convention `Real.log 0 = 0`: at
`q = 0`, `p = 1/2` the right side is `0 < h(1/2)`. -/
theorem binEntropy_le_cross (p q : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (hq0 : 0 < q) (hq1 : q < 1) :
    Real.binEntropy p ≤ -(p * Real.log q) - (1 - p) * Real.log (1 - q) := by
  have h1 := neg_mul_log_le p q hp0 hq0
  have h2 := neg_mul_log_le (1 - p) (1 - q) (by linarith) (by linarith)
  unfold Real.binEntropy
  rw [Real.log_inv, Real.log_inv]
  linarith

/-- The logarithm of the integer inequality at the weights `a = n − k`,
`b = k` (so `a + b = n`). -/
private theorem log_inner_aux (V n k d : ℕ) (hk : k ≤ n)
    (h : V ^ V * (n - k) ^ (n - k) * k ^ k ≤ (2 ^ d) ^ V * n ^ n) :
    (V : ℝ) * (Real.logb 2 V - d) ≤ n * H₂ (k / n) := by
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hR : (V : ℝ) ^ V * ((n - k : ℕ) : ℝ) ^ (n - k) * (k : ℝ) ^ k ≤
      ((2 : ℝ) ^ d) ^ V * (n : ℝ) ^ n := by exact_mod_cast h
  have hVV := self_pow_pos V
  have hrr := self_pow_pos (n - k)
  have hkk := self_pow_pos k
  have hnn := self_pow_pos n
  have h2 : (0 : ℝ) < ((2 : ℝ) ^ d) ^ V := by positivity
  have hl := Real.log_le_log (mul_pos (mul_pos hVV hrr) hkk) hR
  rw [Real.log_mul (mul_pos hVV hrr).ne' hkk.ne', Real.log_mul hVV.ne' hrr.ne',
    Real.log_mul h2.ne' hnn.ne'] at hl
  simp only [Real.log_pow] at hl
  have key : (n : ℝ) * Real.binEntropy (k / n) =
      n * Real.log n - k * Real.log k -
        ((n - k : ℕ) : ℝ) * Real.log ((n - k : ℕ) : ℝ) := by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have hk0 : k = 0 := by omega
      subst hk0
      simp
    · have hne : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
      rw [mul_binEntropy_div _ _ hne, Nat.cast_sub hk]
  have e1 : (V : ℝ) * (Real.logb 2 V - d) =
      (V * Real.log V - V * (d * Real.log 2)) / Real.log 2 := by
    unfold Real.logb
    field_simp
  have e2 : (n : ℝ) * H₂ (k / n) = (n * Real.binEntropy (k / n)) / Real.log 2 := by
    unfold H₂
    ring
  rw [e1, e2, key]
  exact div_le_div_of_nonneg_right (by linarith) hlog2.le

/-- The outer comparison as a statement about numbers: if `k ≤ L m` and
`n − k ≤ L (N − m)` then `n H₂(k/n) ≤ L N H₂(m/N)`.  The middle term is at
most the cross-entropy cost at `q = m/N`, which is at most `L` times the
cost on the absolute indices. -/
private theorem log_outer_aux (n k L N m : ℕ) (hk : k ≤ n) (hm : m ≤ N)
    (h1 : k ≤ L * m) (h2 : n - k ≤ L * (N - m)) :
    (n : ℝ) * H₂ (k / n) ≤ L * N * H₂ (m / N) := by
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hrhs : 0 ≤ (L : ℝ) * N * H₂ (m / N) := by
    apply mul_nonneg (by positivity)
    apply H₂_nonneg (by positivity)
    exact div_le_one_of_le₀ (by exact_mod_cast hm) (by positivity)
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simpa using hrhs
  rcases Nat.eq_zero_or_pos m with rfl | hm0
  · have hk0 : k = 0 := by simpa using h1
    subst hk0
    simp
  rcases hm.eq_or_lt with rfl | hmN
  · have h2' : n - k = 0 := by simpa using h2
    have hkn : k = n := by omega
    subst hkn
    have e : (k : ℝ) / k = 1 := div_self (by exact_mod_cast hn.ne')
    rw [e, H₂_one, mul_zero]
    exact hrhs
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  obtain ⟨p, hp⟩ : ∃ p : ℝ, p = (k : ℝ) / n := ⟨_, rfl⟩
  obtain ⟨q, hq⟩ : ∃ q : ℝ, q = (m : ℝ) / N := ⟨_, rfl⟩
  have hkp : (k : ℝ) = p * n := by rw [hp]; field_simp
  have hmq : (m : ℝ) = q * N := by rw [hq]; field_simp
  have hq0 : 0 < q := by rw [hq]; exact div_pos (by exact_mod_cast hm0) hNpos
  have hq1 : q < 1 := by rw [hq]; exact (div_lt_one hNpos).mpr (by exact_mod_cast hmN)
  have hp0 : 0 ≤ p := by rw [hp]; positivity
  have hp1 : p ≤ 1 := by rw [hp]; exact (div_le_one hnpos).mpr (by exact_mod_cast hk)
  have hg := binEntropy_le_cross p q hp0 hp1 hq0 hq1
  have hlq : Real.log q ≤ 0 := Real.log_nonpos hq0.le hq1.le
  have hlq' : Real.log (1 - q) ≤ 0 := Real.log_nonpos (by linarith) (by linarith)
  have h1' : p * n ≤ L * (q * N) := by
    rw [← hkp, ← hmq]
    exact_mod_cast h1
  have h2' : (n : ℝ) - p * n ≤ L * (N - q * N) := by
    have h : ((n - k : ℕ) : ℝ) ≤ L * ((N - m : ℕ) : ℝ) := by exact_mod_cast h2
    rwa [Nat.cast_sub hk, Nat.cast_sub hm, hkp, hmq] at h
  have hqent : Real.binEntropy q = -(q * Real.log q) - (1 - q) * Real.log (1 - q) := by
    unfold Real.binEntropy
    rw [Real.log_inv, Real.log_inv]
    ring
  have A := mul_le_mul_of_nonneg_left hg hnpos.le
  have B := mul_nonneg (sub_nonneg.mpr h1') (neg_nonneg.mpr hlq)
  have C := mul_nonneg (sub_nonneg.mpr h2') (neg_nonneg.mpr hlq')
  have e1 : (n : ℝ) * H₂ p = (n * Real.binEntropy p) / Real.log 2 := by
    unfold H₂
    ring
  have e2 : (L : ℝ) * N * H₂ q = (L * (N * Real.binEntropy q)) / Real.log 2 := by
    unfold H₂
    ring
  rw [← hp, ← hq, e1, e2, hqent]
  exact div_le_div_of_nonneg_right (by linarith) hlog2.le

/-- **`thm:overlapcode`, first inequality** (manuscript line 2525):
`V (log₂ V − d) ≤ V L · H₂(E/(V L))`, where `V = #S`,
`E = chargedMismatch q x d S L N`.

Hypotheses: `q` odd, lag `d ≥ 1`, every selected time has `t + L ≤ N`
(the manuscript's `0 ≤ t ≤ N − L`), the selected states lie in the box
`1 ≤ x_t ≤ 2^(d+L)` and are pairwise distinct.  The manuscript's `L ≥ 1`
and `V > 0` are not needed (with `Real.logb 2 0 = 0` and `x / 0 = 0` both
sides vanish when `V = 0`; for `L = 0` the right side is `0` and the left
side is `≤ 0`).  The edge cases `E = 0` and `E = V L` are included, with
`H₂ 0 = H₂ 1 = 0`. -/
theorem overlap_code_inner (q x : ℤ) (hq : q % 2 = 1) (S : Finset ℕ)
    (d L N : ℕ) (hd : 0 < d) (hs : ∀ t ∈ S, t + L ≤ N)
    (hb : ∀ t ∈ S, 1 ≤ scalarOrbit q x t ∧ scalarOrbit q x t ≤ 2 ^ (d + L))
    (hi : Set.InjOn (scalarOrbit q x) ↑S) :
    (#S : ℝ) * (Real.logb 2 #S - d) ≤
      #S * L * H₂ (chargedMismatch q x d S L N / (#S * L)) := by
  have hE := chargedMismatch_le q x d S L N hs
  have h := inner_weight_bound q x hq S (#S * L - chargedMismatch q x d S L N)
    (chargedMismatch q x d S L N) d L N hd hs hb hi
  rw [Nat.sub_add_cancel hE] at h
  have h' := log_inner_aux #S (#S * L) _ d hE h
  push_cast at h'
  exact h'

/-- **`thm:overlapcode`, second inequality** (manuscript line 2525):
`V L · H₂(E/(V L)) ≤ L N · H₂(m/N)`, where `V = #S`,
`E = chargedMismatch q x d S L N`, `m = mismatchCount q x d N`.

This half is purely combinatorial: it only uses `t + L ≤ N` for the selected
times (no parity of `q`, no box, no distinctness, no condition on `d`).  The
edge cases `m = 0` (then `E = 0`), `m = N` (then `E = V L`), `V L = 0` and
`N = 0` are included. -/
theorem overlap_code_outer (q x : ℤ) (S : Finset ℕ) (d L N : ℕ)
    (hs : ∀ t ∈ S, t + L ≤ N) :
    (#S : ℝ) * L * H₂ (chargedMismatch q x d S L N / (#S * L)) ≤
      L * N * H₂ (mismatchCount q x d N / N) := by
  have h := log_outer_aux (#S * L) (chargedMismatch q x d S L N) L N
    (mismatchCount q x d N) (chargedMismatch_le q x d S L N hs)
    (mismatchCount_le q x d N) (chargedMismatch_le_mul q x d S L N)
    (card_mul_sub_chargedMismatch_le q x d S L N hs)
  push_cast at h
  exact h

/-- **Manuscript `thm:overlapcode`** (lines 2521–2526), general form.

Let `q` be odd, `x_i = scalarOrbit q x i`, `d ≥ 1`, and let `S` be a finite
set of `V = #S` times with `t + L ≤ N`, with states `1 ≤ x_t ≤ 2^(d+L)`
pairwise distinct on `S`.  With `e_j = mismatch q x d j`,
`m = mismatchCount q x d N = ∑_{j<N} e_j`, `c_j = cover S L j` and
`E = chargedMismatch q x d S L N = ∑_{j<N} c_j e_j`:

`V (log₂ V − d) ≤ V L · H₂(E/(V L)) ≤ L N · H₂(m/N)`.

Deviations from the manuscript wording, all of them generalizations:
`q` may be any odd integer and positivity is only required of the selected
states (the manuscript takes `Q > 0` and a positive orbit, see
`overlap_code_manuscript`); `L ≥ 1` and `V > 0` are not needed.

The remaining hypotheses are necessary (numerical counterexamples, `q = 1`):
* `d = 0` fails: `x = 27`, `L = 7`, `N = 20`, `S = {0,1,2,3,4,5,6,9,11,14}`
  (states `27,41,62,31,47,71,107,121,91,103 ≤ 2^7`) has `E = m = 0` and
  `V log₂ V = 10 log₂ 10 > 0`.
* `t + L ≤ N` cannot be replaced by the truncated natural-number reading
  `t ≤ N - L`: `x = 1`, `d = 1`, `L = 2`, `N = 1`, `S = {0}` has `V = 1`,
  `E = m = 1`, middle term `2 · H₂(1/2) = 2 > 0 = L N H₂(1)`.
* Nonpositive selected states fail: `x = -40`, `d = L = 1`, `N = 12`,
  `S = {0,1,2,3,4}` (states `-40,-20,-10,-5,-7`) has `E = 2` and
  `5 (log₂ 5 − 1) ≈ 6.61 > 5 · H₂(2/5) ≈ 4.85`. -/
theorem overlap_code (q x : ℤ) (hq : q % 2 = 1) (S : Finset ℕ)
    (d L N : ℕ) (hd : 0 < d) (hs : ∀ t ∈ S, t + L ≤ N)
    (hb : ∀ t ∈ S, 1 ≤ scalarOrbit q x t ∧ scalarOrbit q x t ≤ 2 ^ (d + L))
    (hi : Set.InjOn (scalarOrbit q x) ↑S) :
    (#S : ℝ) * (Real.logb 2 #S - d) ≤
        #S * L * H₂ (chargedMismatch q x d S L N / (#S * L)) ∧
      (#S : ℝ) * L * H₂ (chargedMismatch q x d S L N / (#S * L)) ≤
        L * N * H₂ (mismatchCount q x d N / N) :=
  ⟨overlap_code_inner q x hq S d L N hd hs hb hi, overlap_code_outer q x S d L N hs⟩

/-- The outer bound of `thm:overlapcode` alone:
`V (log₂ V − d) ≤ L N · H₂(m/N)`.  This is the logarithm of
`Overlap.overlap_bound` at the weights `a = N − m`, `b = m`. -/
theorem overlap_code_ends (q x : ℤ) (hq : q % 2 = 1) (S : Finset ℕ)
    (d L N : ℕ) (hd : 0 < d) (hs : ∀ t ∈ S, t + L ≤ N)
    (hb : ∀ t ∈ S, 1 ≤ scalarOrbit q x t ∧ scalarOrbit q x t ≤ 2 ^ (d + L))
    (hi : Set.InjOn (scalarOrbit q x) ↑S) :
    (#S : ℝ) * (Real.logb 2 #S - d) ≤ L * N * H₂ (mismatchCount q x d N / N) :=
  (overlap_code_inner q x hq S d L N hd hs hb hi).trans
    (overlap_code_outer q x S d L N hs)

private theorem scalarOrbit_pos (Q x : ℤ) (hQ : 0 < Q) (hx : 0 < x) (i : ℕ) :
    0 < scalarOrbit Q x i := by
  induction i with
  | zero => exact hx
  | succ i ih =>
    rw [scalarOrbit]
    unfold scalarStep
    split <;> omega

/-- **Manuscript `thm:overlapcode`** (lines 2514–2526) under its literal
hypotheses: a positive odd `Q`, a positive integer orbit
`x_i = scalarOrbit Q x i` (so `x_{i+1} = T_Q x_i` up to the common
denominator), `d, L ≥ 1`, and a set `S` of `V > 0` times `0 ≤ t ≤ N − L`
(written `t + L ≤ N`) with distinct states `x_t ≤ 2^J`, `J = d + L`.  Then

`V (log₂ V − d) ≤ V L · H₂(E/(V L)) ≤ L N · H₂(m/N)`

with `V = #S`, `E = chargedMismatch Q x d S L N`,
`m = mismatchCount Q x d N`.  The hypotheses `1 ≤ L` and `0 < V` are stated
for comparison with the manuscript only; `overlap_code` does not use them. -/
theorem overlap_code_manuscript (Q x : ℤ) (hQ : 0 < Q) (hQodd : Q % 2 = 1)
    (hx : 0 < x) (d L N : ℕ) (hd : 1 ≤ d) (_hL : 1 ≤ L) (S : Finset ℕ)
    (_hV : 0 < #S) (hS : ∀ t ∈ S, t + L ≤ N)
    (hbox : ∀ t ∈ S, scalarOrbit Q x t ≤ 2 ^ (d + L))
    (hdist : Set.InjOn (scalarOrbit Q x) ↑S) :
    (#S : ℝ) * (Real.logb 2 #S - d) ≤
        #S * L * H₂ (chargedMismatch Q x d S L N / (#S * L)) ∧
      (#S : ℝ) * L * H₂ (chargedMismatch Q x d S L N / (#S * L)) ≤
        L * N * H₂ (mismatchCount Q x d N / N) :=
  overlap_code Q x hQodd S d L N hd hS
    (fun t ht => ⟨by have := scalarOrbit_pos Q x hQ hx t; omega, hbox t ht⟩) hdist

/-! ## O4. A concrete instance -/

/-- The hypotheses of `overlap_code` are satisfiable: on the orbit of `27`
(`Q = 1`) with lag `d = 2`, windows of length `L = 5`, horizon `N = 20` and
`S = {0, 3, 5}` (states `27, 31, 71 ≤ 2^7`, pairwise distinct) one has
`m = 8` and `E = 4`.  Kernel-checked. -/
theorem overlap_instance :
    (∀ t ∈ ({0, 3, 5} : Finset ℕ), t + 5 ≤ 20 ∧ 1 ≤ scalarOrbit 1 27 t ∧
        scalarOrbit 1 27 t ≤ 2 ^ (2 + 5)) ∧
      (∀ s ∈ ({0, 3, 5} : Finset ℕ), ∀ t ∈ ({0, 3, 5} : Finset ℕ),
        scalarOrbit 1 27 s = scalarOrbit 1 27 t → s = t) ∧
      mismatchCount 1 27 2 20 = 8 ∧ chargedMismatch 1 27 2 {0, 3, 5} 5 20 = 4 := by
  decide

end ColoredCarry.OverlapEntropy
