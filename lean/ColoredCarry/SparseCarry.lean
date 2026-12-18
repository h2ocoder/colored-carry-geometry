import ColoredCarry.ValleyTrace
import Mathlib.Tactic
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The sparse carry identity and the ternary carry tree

Manuscript: subsection "Ternary carry trees and an absolute recurrence
obstruction" (`paper/colored_carry_geometry.tex`, lines 2214--2264), together
with the definitions it relies on: the complete run `C_a = 1^a 0` and its
normalized map `F_a` (lines 1007--1011); the affine map `(N x + c) / D` of a
word of complete runs (lines 1217 and 1949--1951); the paired projective
coordinates `r_y`, `r_z` (lines 1949--1969).

A *word* is a list of labels `w = [a_1, …, a_r]`; the run `a_1` is applied
first. `S = w.sum`, `r = w.length`, `K = S + r`, `N = 3 ^ S`, `D = 2 ^ K`,
`P_i = (w.take i).sum`. The normalized coordinate of a raw state `n` is `x`
with `n = 6 x + 1`.

## Contents

* `runCarry`, `carry`: the carry `c_w`, defined by the composition law (not by
  the closed formula). `carry_append` is the general composition law
  `c_{UV} = N_V c_U + D_U c_V`.
* `wordMap_eq`: `carry w` is the constant of the affine map `(N x + c_w) / D`
  obtained by composing the normalized run maps `F_a` (over `ℚ`).
* `carry_of_scalar_runs`: connection with the actual scalar dynamics
  (`scalarOrbit 1`): if the shortened map performs the complete runs
  `1^{a_1} 0, …, 1^{a_r} 0` from the raw state `6 x + 1` to the raw state
  `6 y + 1`, then `D y = N x + c_w`.
* `sparse_carry` (and the subtraction-free form `twelve_carry`): the sparse
  carry identity; `carry_pair`: its two-label case.
* `carry_sub_factor`, `carry_sub_padicVal`, `carry_sub_dvd`: the valuation
  formula `v_3(c_w - c_{w'}) = T + min(a, a') - 1`; `exists_suffix_split` shows
  that every pair of distinct words of equal length has the required shape
  (`carry_sub_padicVal_of_ne`), and `carry_injective` is the resulting
  injectivity on a clock class.
* `no_three_equal_valuations`, `two_child`, `two_child_card`: the two-child
  property of the ternary carry tree.
* `no_three_term_ap`, `no_three_term_gp`: absence of nonconstant three-term
  arithmetic and geometric progressions.
* `carry_odd`, `carry_add_two_pow`, `carry_gcd_six`: `c_w` is odd,
  `c_w ≡ -D (mod 3)` and `gcd(c_w, 6) = 1`.
* `valleyCoord`, `peakCoord`, `Circuit`, `Circuit.scale`: paired projective
  coordinates of one fully flanked integral circuit, and the common scale of
  two circuits with the same pair (the one-stretch core of the carry-content
  theorem, lines 1971--1996).
* `no_three_consecutive_copies`, `no_three_consecutive_copies_scalar`: the
  theorem "No three consecutive distinct paired copies" (lines 2249--2264), in
  normalized coordinates and for actual runs of `scalarOrbit 1`.

## Limits

* The class of carries is that of the manuscript: words of complete runs with
  single even steps. Nothing is claimed for raw parity words with longer even
  runs (the manuscript, lines 2290--2292, notes that the progression exclusion
  fails there).
* The three-copies theorem is formalized for the following explicit model of
  the manuscript's informal hypotheses, described in the docstrings of
  `Circuit`, `no_three_consecutive_copies` and
  `no_three_consecutive_copies_scalar`: a trajectory segment is a sequence of
  consecutive circuits (expanding word, then a contraction `A^v`, `v ≥ 1`,
  then again an expanding run), the paired window is the sequence of rational
  pairs `(r_y, r_z)`, and "three consecutive copies" is `b`-periodicity of that
  sequence over `3b` consecutive circuits. The conclusion is that the first two
  copies start at the same state.
* Of the "Paired-window carry content" theorem (lines 1971--2005) only the
  common scale of one stretch (`Circuit.scale`) is formalized; the statements
  about `h, k ≥ 5`, carry contents and `k^{L-1} ∣ g_0` are not. The exact
  clocks table (lines 1955--1969) is not formalized (it is not needed here).
* The packing bound (lines 2266--2284) is not formalized.
* The word-level statements are proved under `1 ≤ a` for the labels that
  matter (the manuscript assumes `2 ≤ a` throughout); the docstrings say which
  hypothesis is used where, and where `2 ≤ a` is really needed.
-/

namespace ColoredCarry.SparseCarry

/-! ## The carry of a word of complete runs -/

/-- The carry `3^{a-1} - 2^{a-1}` of one complete run `C_a = 1^a 0` in the
normalized coordinate `n = 6 x + 1` (manuscript line 1009:
`F_a(x) = (3^a x + 3^{a-1} - 2^{a-1}) / 2^{a+1}`). The exponents use truncated
subtraction, so the value at `a = 0` (which is `0`) has no dynamical meaning;
every theorem below that needs the true value assumes `1 ≤ a`. -/
def runCarry (a : ℕ) : ℤ := 3 ^ (a - 1) - 2 ^ (a - 1)

/-- The carry `c_w` of the word `w = [a_1, …, a_r]` (run `a_1` first), defined
by the composition law `c_{C_a V} = N_V c_{C_a} + D_{C_a} c_V` with
`N_V = 3 ^ V.sum`, `D_{C_a} = 2 ^ (a + 1)` (manuscript line 1125, "the
composition rule is `P'c + Qc'`"). The empty word has carry `0`. -/
def carry : List ℕ → ℤ
  | [] => 0
  | a :: w => 3 ^ w.sum * runCarry a + 2 ^ (a + 1) * carry w

/-- The empty word has carry `0` (its map is the identity). -/
@[simp] theorem carry_nil : carry [] = 0 := rfl

/-- Unfolding of the defining composition rule `c_{C_a V} = N_V c_{C_a} + D_{C_a} c_V`. -/
theorem carry_cons (a : ℕ) (w : List ℕ) :
    carry (a :: w) = 3 ^ w.sum * runCarry a + 2 ^ (a + 1) * carry w := rfl

/-- A one-label word has the carry of its run. -/
theorem carry_singleton (a : ℕ) : carry [a] = runCarry a := by
  simp [carry]

/-- The composition law for carries, `c_{UV} = N_V c_U + D_U c_V` with
`N_V = 3^{S_V}` and `D_U = 2^{K_U}`, `K_U = S_U + r_U` (manuscript line 1125;
used at lines 2026--2029 and throughout Section "Rigidity of paired projective
windows"). No hypothesis on the labels. -/
theorem carry_append (u v : List ℕ) :
    carry (u ++ v) = 3 ^ v.sum * carry u + 2 ^ (u.sum + u.length) * carry v := by
  induction u with
  | nil => simp [carry]
  | cons a u ih =>
    simp only [List.cons_append, carry_cons, ih, List.sum_append, List.sum_cons,
      List.length_cons]
    ring

/-- The normalized map `F_a(x) = (3^a x + 3^{a-1} - 2^{a-1}) / 2^{a+1}` of a
complete run (manuscript line 1009), over `ℚ`. It is the manuscript's map for
`1 ≤ a`. -/
def runMap (a : ℕ) (x : ℚ) : ℚ := (3 ^ a * x + (3 ^ (a - 1) - 2 ^ (a - 1))) / 2 ^ (a + 1)

/-- The map of a word: apply the run maps `F_{a_1}, …, F_{a_r}` in this order. -/
def wordMap : List ℕ → ℚ → ℚ
  | [], x => x
  | a :: w, x => wordMap w (runMap a x)

/-- The composition of the run maps of `w` is the affine map `(N x + c_w) / D`
with `N = 3^S`, `D = 2^K`, `K = S + r` (manuscript lines 1217 and 1950: "write
its affine map as `(N x + c) / D`"). Since an affine map determines its
constant term, this identifies `carry w` with the manuscript's `c_w`. -/
theorem wordMap_eq (w : List ℕ) (x : ℚ) :
    wordMap w x = (3 ^ w.sum * x + carry w) / 2 ^ (w.sum + w.length) := by
  induction w generalizing x with
  | nil => simp [wordMap]
  | cons a w ih =>
    rw [wordMap, ih, carry_cons, runMap]
    simp only [List.sum_cons, List.length_cons, runCarry]
    push_cast
    field_simp
    ring

/-! ## Connection with the scalar dynamics -/

/-- `RunsFollow w n m`: started at the raw state `n`, the shortened map with
`q = 1` (`scalarOrbit 1`) performs the complete runs `1^{a_1} 0, …, 1^{a_r} 0`
of `w` (for each label `a`: `a` odd states, then one even state, then the next
run starts after `a + 1` steps) and arrives at `m`. -/
def RunsFollow : List ℕ → ℤ → ℤ → Prop
  | [], n, m => n = m
  | a :: w, n, m =>
      (∀ i < a, scalarOrbit 1 n i % 2 = 1) ∧ scalarOrbit 1 n a % 2 = 0 ∧
        RunsFollow w (scalarOrbit 1 n (a + 1)) m

/-- The carry of a word in the raw coordinate `n` (auxiliary; one run
contributes `3^a - 2^a`, see `Valley.complete_run`). -/
def rawCarry : List ℕ → ℤ
  | [] => 0
  | a :: w => 3 ^ w.sum * (3 ^ a - 2 ^ a) + 2 ^ (a + 1) * rawCarry w

/-- Raw affine identity along actual complete runs: `D m = N n + rawCarry w`. -/
theorem raw_affine {w : List ℕ} {n m : ℤ} (h : RunsFollow w n m) :
    2 ^ (w.sum + w.length) * m = 3 ^ w.sum * n + rawCarry w := by
  induction w generalizing n with
  | nil =>
    have h' : n = m := h
    simp [rawCarry, h']
  | cons a w ih =>
    obtain ⟨ho, he, hw⟩ := h
    have h1 := Valley.complete_run n a ho he
    have h2 := ih hw
    simp only [List.sum_cons, List.length_cons, rawCarry]
    have h3 : (2 : ℤ) ^ (a + w.sum + (w.length + 1)) = 2 ^ (a + 1) * 2 ^ (w.sum + w.length) := by
      ring
    rw [h3, mul_assoc, h2]
    linear_combination 3 ^ w.sum * h1

/-- Raw and normalized carries: `rawCarry w + N - D = 6 c_w` when all labels
are at least one. -/
theorem rawCarry_eq {w : List ℕ} (hw : ∀ a ∈ w, 1 ≤ a) :
    rawCarry w + 3 ^ w.sum - 2 ^ (w.sum + w.length) = 6 * carry w := by
  induction w with
  | nil => simp [rawCarry]
  | cons a w ih =>
    have ha : 1 ≤ a := hw a (by simp)
    have hw' := ih (fun b hb => hw b (by simp [hb]))
    obtain ⟨k, rfl⟩ : ∃ k, a = k + 1 := ⟨a - 1, by omega⟩
    simp only [rawCarry, carry_cons, runCarry, List.sum_cons, List.length_cons,
      Nat.add_sub_cancel]
    linear_combination 2 ^ (k + 1 + 1) * hw'

/-- **The carry is the carry of the scalar dynamics.** If the shortened map
(`scalarOrbit 1`) started at the raw state `6 x + 1` performs the complete runs
`1^{a_1} 0, …, 1^{a_r} 0` with all `a_j ≥ 1` and arrives at the raw state
`6 y + 1`, then the normalized endpoints satisfy `D y = N x + c_w`, i.e.
`c_w = D y - N x` is the manuscript's carry of the word (lines 1007--1011,
1217, 1950, 1993). The hypothesis `1 ≤ a` is what the proof uses; label `1` is
the contraction `A = C_1`, labels `≥ 2` are the expanding runs. -/
theorem carry_of_scalar_runs {w : List ℕ} (hw : ∀ a ∈ w, 1 ≤ a) {x y : ℤ}
    (h : RunsFollow w (6 * x + 1) (6 * y + 1)) :
    2 ^ (w.sum + w.length) * y = 3 ^ w.sum * x + carry w := by
  have h1 := raw_affine h
  have h2 := rawCarry_eq hw
  have h3 : 6 * (2 ^ (w.sum + w.length) * y) = 6 * (3 ^ w.sum * x + carry w) := by
    linear_combination h1 + h2
  linarith

/-- The manuscript's example (line 2012): `C_3 C_2` and `C_2 C_3` have carries
`61` and `67`. -/
example : carry [3, 2] = 61 ∧ carry [2, 3] = 67 := by decide

/-- `RunsFollow` is decidable (finitely many parity checks along the orbit). -/
instance RunsFollow.decidable : ∀ (w : List ℕ) (n m : ℤ), Decidable (RunsFollow w n m)
  | [], n, m => inferInstanceAs (Decidable (n = m))
  | a :: w, n, m =>
    haveI := RunsFollow.decidable w (scalarOrbit 1 n (a + 1)) m
    inferInstanceAs (Decidable ((∀ i < a, scalarOrbit 1 n i % 2 = 1) ∧
      scalarOrbit 1 n a % 2 = 0 ∧ RunsFollow w (scalarOrbit 1 n (a + 1)) m))

/-- A realized instance: from `43 = 6·7 + 1` the orbit `43, 65, 98, 49`
performs `C_2` and arrives at `49 = 6·8 + 1`; indeed `8·8 = 9·7 + 1`. -/
example : RunsFollow [2] (6 * 7 + 1) (6 * 8 + 1) := by decide

/-- The manuscript's realizations (lines 2011--2014): `C_3 C_2` from the
normalized valley `9209841` to the peak `17484308`, and `C_2 C_3` from
`10115727` to `19204076`, are performed by the scalar map. -/
example : RunsFollow [3, 2] (6 * 9209841 + 1) (6 * 17484308 + 1) ∧
    RunsFollow [2, 3] (6 * 10115727 + 1) (6 * 19204076 + 1) := by decide

/-! ## The sparse carry identity -/

/-- The sum over the internal cuts `i = 1, …, r-1` of
`G_i = 2^{P_i + i} 3^{S - P_i}` (prefix-dyadic times suffix-ternary product),
defined by recursion on the word. See `cutSum_eq_sum` for the closed form. -/
def cutSum : List ℕ → ℤ
  | [] => 0
  | [_] => 0
  | a :: b :: w => 2 ^ (a + 1) * (3 ^ (b :: w).sum + cutSum (b :: w))

/-- `cutSum w = ∑_{i=1}^{r-1} 2^{P_i + i} 3^{S - P_i}`, where
`P_i = (w.take i).sum` and `S - P_i = (w.drop i).sum`. -/
theorem cutSum_eq_sum (w : List ℕ) :
    cutSum w = ∑ i ∈ Finset.Ico 1 w.length,
      (2 : ℤ) ^ ((w.take i).sum + i) * 3 ^ (w.drop i).sum := by
  induction w with
  | nil => simp [cutSum]
  | cons a w ih =>
    cases w with
    | nil => simp [cutSum]
    | cons b w =>
      rw [cutSum, ih, Finset.sum_Ico_eq_sum_range, Finset.sum_Ico_eq_sum_range]
      simp only [List.length_cons, Nat.add_sub_cancel]
      rw [Finset.sum_range_succ', mul_add, Finset.mul_sum]
      have h0 : (2 : ℤ) ^ (a + 1) * 3 ^ (b :: w).sum =
          2 ^ ((List.take (1 + 0) (a :: b :: w)).sum + (1 + 0)) *
            3 ^ (List.drop (1 + 0) (a :: b :: w)).sum := by
        simp
      rw [← h0, add_comm]
      congr 1
      refine Finset.sum_congr rfl fun k _ => ?_
      have h1 : 1 + (k + 1) = (1 + k) + 1 := by omega
      rw [h1, List.take_succ_cons, List.drop_succ_cons, List.sum_cons]
      ring

/-- **Sparse carry identity, subtraction-free form**:
`12 c_w = 4·3^S - 3·2^K + ∑_{i=1}^{r-1} 2^{P_i + i} 3^{S - P_i}` for a nonempty
word with all labels at least one. (Manuscript lines 2217--2221 multiplied by
`12`; see `sparse_carry` for the displayed form.) -/
theorem twelve_carry {w : List ℕ} (hne : w ≠ []) (hw : ∀ a ∈ w, 1 ≤ a) :
    12 * carry w = 4 * 3 ^ w.sum - 3 * 2 ^ (w.sum + w.length) + cutSum w := by
  induction w with
  | nil => exact absurd rfl hne
  | cons a w ih =>
    have ha : 1 ≤ a := hw a (by simp)
    obtain ⟨k, rfl⟩ : ∃ k, a = k + 1 := ⟨a - 1, by omega⟩
    cases w with
    | nil =>
      simp only [carry_cons, carry_nil, runCarry, cutSum, List.sum_cons, List.sum_nil,
        List.length_cons, List.length_nil, Nat.add_sub_cancel]
      ring
    | cons b w =>
      have hw' := ih (by simp) (fun c hc => hw c (by simp [hc]))
      rw [carry_cons, cutSum]
      simp only [runCarry, List.sum_cons, List.length_cons, Nat.add_sub_cancel] at hw' ⊢
      linear_combination 2 ^ (k + 1 + 1) * hw'

/-- **Sparse carry identity** (manuscript lines 2215--2221): for a nonempty
word `w = [a_1, …, a_r]` with `S = w.sum`, `K = S + r`, `P_i = (w.take i).sum`,
`c_w = 3^{S-1} - 2^{K-2} + ∑_{i=1}^{r-1} 2^{P_i + i - 2} 3^{S - P_i - 1}`.

Hypothesis: all labels `≥ 1` (weaker than the manuscript's `≥ 2`); under it
none of the natural-number subtractions in the exponents truncates
(`S ≥ 1`, `K ≥ 2`, `P_i + i ≥ 2` and `S - P_i ≥ 1` for `1 ≤ i < r`). The
statement is false for words containing the label `0`, e.g. `[0, 0]`
(`carry [0, 0] = 0` while the right side is `1 - 1 + 1 = 1`). For `r = 1` the
sum is empty and the identity reads `c = 3^{a-1} - 2^{a-1}`. -/
theorem sparse_carry {w : List ℕ} (hne : w ≠ []) (hw : ∀ a ∈ w, 1 ≤ a) :
    carry w = 3 ^ (w.sum - 1) - 2 ^ (w.sum + w.length - 2) +
      ∑ i ∈ Finset.Ico 1 w.length,
        (2 : ℤ) ^ ((w.take i).sum + i - 2) * 3 ^ (w.sum - (w.take i).sum - 1) := by
  have h12 := twelve_carry hne hw
  rw [cutSum_eq_sum] at h12
  have hlen : 1 ≤ w.length := List.length_pos_iff.mpr hne
  have hS : w.length ≤ w.sum := List.length_le_sum_of_one_le w hw
  obtain ⟨s, hs⟩ : ∃ s, w.sum = s + 1 := ⟨w.sum - 1, by omega⟩
  obtain ⟨k, hk⟩ : ∃ k, w.sum + w.length = k + 2 := ⟨w.sum + w.length - 2, by omega⟩
  have hterm : ∀ i ∈ Finset.Ico 1 w.length,
      (2 : ℤ) ^ ((w.take i).sum + i) * 3 ^ (w.drop i).sum =
        12 * ((2 : ℤ) ^ ((w.take i).sum + i - 2) * 3 ^ (w.sum - (w.take i).sum - 1)) := by
    intro i hi
    rw [Finset.mem_Ico] at hi
    have hsplit : (w.take i).sum + (w.drop i).sum = w.sum := List.sum_take_add_sum_drop w i
    have h1 : (w.take i).length ≤ (w.take i).sum :=
      List.length_le_sum_of_one_le _ fun a ha => hw a (List.mem_of_mem_take ha)
    have h2 : (w.drop i).length ≤ (w.drop i).sum :=
      List.length_le_sum_of_one_le _ fun a ha => hw a (List.mem_of_mem_drop ha)
    rw [List.length_take] at h1
    rw [List.length_drop] at h2
    obtain ⟨e, he⟩ : ∃ e, (w.take i).sum + i = e + 2 := ⟨(w.take i).sum + i - 2, by omega⟩
    obtain ⟨q, hq⟩ : ∃ q, (w.drop i).sum = q + 1 := ⟨(w.drop i).sum - 1, by omega⟩
    have e1 : (w.take i).sum + i - 2 = e := by omega
    have e2 : w.sum - (w.take i).sum - 1 = q := by omega
    rw [e1, e2, he, hq]
    ring
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum] at h12
  have e3 : w.sum - 1 = s := by omega
  have e4 : w.sum + w.length - 2 = k := by omega
  have p3 : (3 : ℤ) ^ w.sum = 3 * 3 ^ s := by rw [hs]; ring
  have p2 : (2 : ℤ) ^ (w.sum + w.length) = 4 * 2 ^ k := by rw [hk]; ring
  rw [e3, e4]
  have h : 12 * carry w = 12 * (3 ^ s - 2 ^ k +
      ∑ i ∈ Finset.Ico 1 w.length,
        (2 : ℤ) ^ ((w.take i).sum + i - 2) * 3 ^ (w.sum - (w.take i).sum - 1)) := by
    linear_combination h12 + 4 * p3 - 3 * p2
  linarith

/-- The identity `sparse_carry` fails for the word `[0, 0]` (label `0` is not
a complete run; with truncated exponents the right side is `1 - 1 + 1 = 1`
while `carry [0, 0] = 0`). -/
example : carry [0, 0] = 0 ∧
    (3 : ℤ) ^ ([0, 0].sum - 1) - 2 ^ ([0, 0].sum + [0, 0].length - 2) +
      ∑ i ∈ Finset.Ico 1 [0, 0].length,
        (2 : ℤ) ^ (([0, 0].take i).sum + i - 2) *
          3 ^ ([0, 0].sum - ([0, 0].take i).sum - 1) = 1 := by
  decide

/-- The two-label case (manuscript lines 2105--2106): for the word `(j, S - j)`
the carry is `3^{S-1} - 2^S + 3^{S-j-1} 2^{j-1}` (here `k = S - j`). -/
theorem carry_pair {j k : ℕ} (hj : 1 ≤ j) (hk : 1 ≤ k) :
    carry [j, k] = 3 ^ (j + k - 1) - 2 ^ (j + k) + 3 ^ (k - 1) * 2 ^ (j - 1) := by
  obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  obtain ⟨k, rfl⟩ : ∃ i, k = i + 1 := ⟨k - 1, by omega⟩
  simp only [carry_cons, carry_nil, runCarry, List.sum_cons, List.sum_nil, Nat.add_sub_cancel,
    show j + 1 + (k + 1) - 1 = j + k + 1 by omega]
  ring

/-! ## Ternary valuation of carry differences -/

private theorem three_not_dvd_two_pow (k : ℕ) : ¬ (3 : ℤ) ∣ 2 ^ k := by
  intro h
  have h2 : (3 : ℤ) ∣ 2 := Int.prime_three.dvd_of_dvd_pow h
  omega

/-- `3 c_u + 2^{K_u}` is a ternary unit, for every word `u` (also the empty one). -/
private theorem unit_not_dvd (u : List ℕ) :
    ¬ (3 : ℤ) ∣ 3 * carry u + 2 ^ (u.sum + u.length) := by
  intro h
  exact three_not_dvd_two_pow _ ((dvd_add_right (Dvd.intro _ rfl)).mp h)

/-- `v_3(3^e m) = e + v_3(m)` for `m ≠ 0`. -/
theorem padicValInt_three_pow_mul' (e : ℕ) {m : ℤ} (hm : m ≠ 0) :
    padicValInt 3 (3 ^ e * m) = e + padicValInt 3 m := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have h3 : padicValInt 3 ((3 : ℤ) ^ e) = e := by
    have : ((3 : ℤ) ^ e) = ((3 ^ e : ℕ) : ℤ) := by push_cast; rfl
    rw [this, padicValInt.of_nat, padicValNat.prime_pow]
  rw [padicValInt.mul (pow_ne_zero _ (by norm_num)) hm, h3]

/-- `v_3(3^e m) = e` when `3 ∤ m`. -/
theorem padicValInt_three_pow_mul (e : ℕ) {m : ℤ} (hm : ¬ (3 : ℤ) ∣ m) :
    padicValInt 3 (3 ^ e * m) = e := by
  have hm0 : m ≠ 0 := by
    rintro rfl
    exact hm (dvd_zero _)
  rw [padicValInt_three_pow_mul' e hm0,
    padicValInt.eq_zero_of_not_dvd (by exact_mod_cast hm), add_zero]

/-- `3^n ∣ a ↔ a = 0 ∨ n ≤ v_3(a)`. -/
theorem three_pow_dvd_iff (n : ℕ) (a : ℤ) :
    (3 : ℤ) ^ n ∣ a ↔ a = 0 ∨ n ≤ padicValInt 3 a := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  exact_mod_cast padicValInt_dvd_iff (p := 3) n a

/-- The algebraic core of the valuation formula. For words `u ++ (α+1) :: t`
and `u' ++ (α'+1) :: t` with `|u| = |u'|` and the same total, the constant
terms, the terms of the common suffix `t` and the dyadic parts of the two runs
cancel, leaving
`c_w - c_{w'} = 3^T (3^α (3 c_u + 2^{K_u}) - 3^{α'} (3 c_{u'} + 2^{K_{u'}}))`. -/
theorem carry_sub_split (u u' t : List ℕ) (α α' : ℕ) (hlen : u.length = u'.length)
    (hsum : u.sum + α = u'.sum + α') :
    carry (u ++ (α + 1) :: t) - carry (u' ++ (α' + 1) :: t) =
      3 ^ t.sum * (3 ^ α * (3 * carry u + 2 ^ (u.sum + u.length)) -
        3 ^ α' * (3 * carry u' + 2 ^ (u'.sum + u'.length))) := by
  have E : (2 : ℤ) ^ (u.sum + u.length) * 2 ^ α = 2 ^ (u'.sum + u'.length) * 2 ^ α' := by
    rw [← pow_add, ← pow_add]
    congr 1
    omega
  rw [carry_append, carry_append, carry_cons, carry_cons]
  simp only [runCarry, List.sum_cons, Nat.add_sub_cancel]
  linear_combination (4 * carry t - 3 ^ t.sum) * E

/-- **Valuation formula, factored form** (manuscript lines 2222--2231). Let
`w = u ++ a :: t` and `w' = u' ++ a' :: t` have the same length and the same
sum, with `a ≠ a'` (so `t` is the longest common suffix, of odd count
`T = t.sum`, and `a, a'` are the unequal labels preceding it). Then
`c_w - c_{w'} = 3^{T + min(a, a') - 1} · m` with `3 ∤ m`.

Hypotheses used: `1 ≤ a`, `1 ≤ a'` only; no condition on the other labels
(the manuscript assumes all labels `≥ 2`). Each of "same sum", "same length",
`1 ≤ a, a'` is necessary: see the examples after `carry_sub_ne_zero`. -/
theorem carry_sub_factor {u u' t : List ℕ} {a a' : ℕ} (ha : 1 ≤ a) (ha' : 1 ≤ a')
    (hne : a ≠ a') (hlen : (u ++ a :: t).length = (u' ++ a' :: t).length)
    (hsum : (u ++ a :: t).sum = (u' ++ a' :: t).sum) :
    ∃ m : ℤ, ¬ (3 : ℤ) ∣ m ∧
      carry (u ++ a :: t) - carry (u' ++ a' :: t) = 3 ^ (t.sum + min a a' - 1) * m := by
  obtain ⟨α, rfl⟩ : ∃ α, a = α + 1 := ⟨a - 1, by omega⟩
  obtain ⟨α', rfl⟩ : ∃ α', a' = α' + 1 := ⟨a' - 1, by omega⟩
  simp only [List.length_append, List.length_cons, List.sum_append, List.sum_cons] at hlen hsum
  have hl : u.length = u'.length := by omega
  have hs : u.sum + α = u'.sum + α' := by omega
  rw [carry_sub_split u u' t α α' hl hs]
  have hU := unit_not_dvd u
  have hU' := unit_not_dvd u'
  generalize 3 * carry u + 2 ^ (u.sum + u.length) = U at hU
  generalize 3 * carry u' + 2 ^ (u'.sum + u'.length) = U' at hU'
  rcases Nat.lt_or_gt_of_ne (show α ≠ α' by omega) with h | h
  · obtain ⟨k, rfl⟩ : ∃ k, α' = α + k + 1 := ⟨α' - α - 1, by omega⟩
    refine ⟨U - 3 * (3 ^ k * U'), ?_, ?_⟩
    · generalize 3 ^ k * U' = X
      omega
    · have e : t.sum + min (α + 1) (α + k + 1 + 1) - 1 = t.sum + α := by omega
      rw [e]
      ring
  · obtain ⟨k, rfl⟩ : ∃ k, α = α' + k + 1 := ⟨α - α' - 1, by omega⟩
    refine ⟨3 * (3 ^ k * U) - U', ?_, ?_⟩
    · generalize 3 ^ k * U = X
      omega
    · have e : t.sum + min (α' + k + 1 + 1) (α' + 1) - 1 = t.sum + α' := by omega
      rw [e]
      ring

/-- **Valuation formula** (manuscript lines 2222--2226): if the words
`w = u ++ a :: t` and `w' = u' ++ a' :: t` have the same length `r` and the
same sum `S` (same clock class) and `a ≠ a'`, then
`v_3(c_w - c_{w'}) = T + min(a, a') - 1`, `T = t.sum`.
Hypotheses used: `1 ≤ a`, `1 ≤ a'`. The case `T = 0` is `t = []`. -/
theorem carry_sub_padicVal {u u' t : List ℕ} {a a' : ℕ} (ha : 1 ≤ a) (ha' : 1 ≤ a')
    (hne : a ≠ a') (hlen : (u ++ a :: t).length = (u' ++ a' :: t).length)
    (hsum : (u ++ a :: t).sum = (u' ++ a' :: t).sum) :
    padicValInt 3 (carry (u ++ a :: t) - carry (u' ++ a' :: t)) = t.sum + min a a' - 1 := by
  obtain ⟨m, hm, h⟩ := carry_sub_factor ha ha' hne hlen hsum
  rw [h, padicValInt_three_pow_mul _ hm]

/-- The same statement as an explicit divisibility: `3^e` divides the
difference and `3^{e+1}` does not, `e = T + min(a, a') - 1`. -/
theorem carry_sub_dvd {u u' t : List ℕ} {a a' : ℕ} (ha : 1 ≤ a) (ha' : 1 ≤ a')
    (hne : a ≠ a') (hlen : (u ++ a :: t).length = (u' ++ a' :: t).length)
    (hsum : (u ++ a :: t).sum = (u' ++ a' :: t).sum) :
    (3 : ℤ) ^ (t.sum + min a a' - 1) ∣ carry (u ++ a :: t) - carry (u' ++ a' :: t) ∧
      ¬ (3 : ℤ) ^ (t.sum + min a a' - 1 + 1) ∣
        carry (u ++ a :: t) - carry (u' ++ a' :: t) := by
  obtain ⟨m, hm, h⟩ := carry_sub_factor ha ha' hne hlen hsum
  rw [h]
  refine ⟨Dvd.intro _ rfl, fun hd => hm ?_⟩
  rw [pow_succ] at hd
  exact (mul_dvd_mul_iff_left (pow_ne_zero _ (by norm_num))).mp hd

/-- In particular the two carries are different. -/
theorem carry_sub_ne_zero {u u' t : List ℕ} {a a' : ℕ} (ha : 1 ≤ a) (ha' : 1 ≤ a')
    (hne : a ≠ a') (hlen : (u ++ a :: t).length = (u' ++ a' :: t).length)
    (hsum : (u ++ a :: t).sum = (u' ++ a' :: t).sum) :
    carry (u ++ a :: t) - carry (u' ++ a' :: t) ≠ 0 := by
  obtain ⟨m, hm, h⟩ := carry_sub_factor ha ha' hne hlen hsum
  rw [h]
  refine mul_ne_zero (pow_ne_zero _ (by norm_num)) ?_
  rintro rfl
  exact hm (dvd_zero _)

/-- Necessity of "same sum": `[2,2]` and `[3,2]` (common suffix `[2]`, labels
`2 ≠ 3`, same length, sums `4 ≠ 5`) have carry difference `-44`, of valuation
`0`, while the formula would give `2 + 2 - 1 = 3`. -/
example : carry [2, 2] - carry [3, 2] = -44 := by decide

/-- Necessity of "same length": `[4]` and `[2,2]` (empty common suffix, labels
`4 ≠ 2`, same sum `4`, lengths `1 ≠ 2`) have carry difference `2`, of valuation
`0`, while the formula would give `0 + 2 - 1 = 1`. -/
example : carry [4] - carry [2, 2] = 2 := by decide

/-- Necessity of `1 ≤ a'` (with the truncated `runCarry 0 = 0`): `[1,1,1]` and
`[2,0,1]` (common suffix `[1]`, labels `1 ≠ 0`, same length and sum) have carry
difference `-3`, of valuation `1`, while the formula (in truncated arithmetic)
would give `1 + 0 - 1 = 0`. -/
example : carry [1, 1, 1] - carry [2, 0, 1] = -3 := by decide

private theorem exists_suffix_split_aux : ∀ (n : ℕ) (w w' : List ℕ), w.length = n →
    w'.length = n → w ≠ w' →
    ∃ (u u' : List ℕ) (a a' : ℕ) (t : List ℕ),
      w = u ++ a :: t ∧ w' = u' ++ a' :: t ∧ a ≠ a' ∧ u.length = u'.length := by
  intro n
  induction n with
  | zero =>
    intro w w' hw hw' hne
    rw [List.length_eq_zero_iff] at hw hw'
    exact absurd (hw.trans hw'.symm) hne
  | succ n ih =>
    intro w w' hw hw' hne
    rcases List.eq_nil_or_concat' w with rfl | ⟨v, h, rfl⟩
    · simp at hw
    rcases List.eq_nil_or_concat' w' with rfl | ⟨v', h', rfl⟩
    · simp at hw'
    simp only [List.length_append, List.length_cons, List.length_nil] at hw hw'
    by_cases hh : h = h'
    · subst hh
      have hv : v ≠ v' := fun e => hne (by rw [e])
      obtain ⟨u, u', a, a', t, rfl, rfl, hne', hl⟩ := ih v v' (by omega) (by omega) hv
      exact ⟨u, u', a, a', t ++ [h], by simp, by simp, hne', hl⟩
    · exact ⟨v, v', h, h', [], rfl, rfl, hh, by omega⟩

/-- Two distinct words of the same length split as `u ++ a :: t` and
`u' ++ a' :: t` with `a ≠ a'` and `|u| = |u'|`: `t` is their longest common
suffix and `a, a'` are the unequal labels preceding it. Thus the hypotheses of
`carry_sub_padicVal` cover every pair of distinct same-clock words. -/
theorem exists_suffix_split {w w' : List ℕ} (hlen : w.length = w'.length) (hne : w ≠ w') :
    ∃ (u u' : List ℕ) (a a' : ℕ) (t : List ℕ),
      w = u ++ a :: t ∧ w' = u' ++ a' :: t ∧ a ≠ a' ∧ u.length = u'.length :=
  exists_suffix_split_aux w'.length w w' hlen rfl hne

/-- **Valuation formula for an arbitrary pair** (manuscript lines 2222--2226):
two distinct words with the same sum `S` and the same length `r`, all labels
`≥ 1`, have a longest common suffix `t` preceded by unequal labels `a ≠ a'`,
and `v_3(c_w - c_{w'}) = t.sum + min(a, a') - 1`. -/
theorem carry_sub_padicVal_of_ne {w w' : List ℕ} (hw : ∀ a ∈ w, 1 ≤ a)
    (hw' : ∀ a ∈ w', 1 ≤ a) (hlen : w.length = w'.length) (hsum : w.sum = w'.sum)
    (hne : w ≠ w') :
    ∃ (u u' : List ℕ) (a a' : ℕ) (t : List ℕ),
      w = u ++ a :: t ∧ w' = u' ++ a' :: t ∧ a ≠ a' ∧
        carry w - carry w' ≠ 0 ∧
        padicValInt 3 (carry w - carry w') = t.sum + min a a' - 1 := by
  obtain ⟨u, u', a, a', t, rfl, rfl, hne', -⟩ := exists_suffix_split hlen hne
  have ha : 1 ≤ a := hw a (by simp)
  have ha' : 1 ≤ a' := hw' a' (by simp)
  exact ⟨u, u', a, a', t, rfl, rfl, hne', carry_sub_ne_zero ha ha' hne' hlen hsum,
    carry_sub_padicVal ha ha' hne' hlen hsum⟩

/-- **Injectivity of the carry on a clock class** (noted in
`research/Ternary-carry-trees.md`, §1; implicit in the manuscript's "distinct
carries"): words with the same sum and length and all labels `≥ 1` that have
equal carries are equal. -/
theorem carry_injective {w w' : List ℕ} (hw : ∀ a ∈ w, 1 ≤ a) (hw' : ∀ a ∈ w', 1 ≤ a)
    (hlen : w.length = w'.length) (hsum : w.sum = w'.sum) (hc : carry w = carry w') :
    w = w' := by
  by_contra hne
  obtain ⟨_, _, _, _, _, _, _, _, h0, _⟩ := carry_sub_padicVal_of_ne hw hw' hlen hsum hne
  exact h0 (sub_eq_zero.mpr hc)

/-! ## The two-child ternary tree -/

/-- Words with a common suffix `t` and prefixes of the same sum and length:
the carry difference is `3^T` times the carry difference of the prefixes. -/
theorem carry_append_sub {u u' : List ℕ} (t : List ℕ) (hlen : u.length = u'.length)
    (hsum : u.sum = u'.sum) :
    carry (u ++ t) - carry (u' ++ t) = 3 ^ t.sum * (carry u - carry u') := by
  rw [carry_append, carry_append, hlen, hsum]
  ring

/-- The two cases for a pair of same-clock words written with their last labels. -/
private theorem pair_snoc {u u' : List ℕ} {h h' : ℕ} (hu : ∀ a ∈ u, 1 ≤ a)
    (hu' : ∀ a ∈ u', 1 ≤ a) (hh : 1 ≤ h) (hh' : 1 ≤ h') (hlen : u.length = u'.length)
    (hsum : u.sum + h = u'.sum + h') (hne : u ++ [h] ≠ u' ++ [h']) :
    (h ≠ h' → padicValInt 3 (carry (u ++ [h]) - carry (u' ++ [h'])) = min h h' - 1) ∧
      (h = h' → u ≠ u' ∧ padicValInt 3 (carry (u ++ [h]) - carry (u' ++ [h'])) =
        h + padicValInt 3 (carry u - carry u')) := by
  constructor
  · intro hd
    have key := carry_sub_padicVal (u := u) (u' := u') (t := []) hh hh' hd
      (by simp [hlen]) (by simp only [List.sum_append, List.sum_cons, List.sum_nil]; omega)
    simpa using key
  · rintro rfl
    have hne' : u ≠ u' := fun e => hne (by rw [e])
    have hs : u.sum = u'.sum := by omega
    have hc : carry u - carry u' ≠ 0 := fun e =>
      hne' (carry_injective hu hu' hlen hs (sub_eq_zero.mp e))
    refine ⟨hne', ?_⟩
    rw [carry_append_sub [h] hlen hs, List.sum_singleton, padicValInt_three_pow_mul' h hc]

private theorem triple_aux : ∀ (n : ℕ) (w₁ w₂ w₃ : List ℕ), w₁.length = n → w₂.length = n →
    w₃.length = n → w₁.sum = w₂.sum → w₁.sum = w₃.sum → (∀ a ∈ w₁, 1 ≤ a) →
    (∀ a ∈ w₂, 1 ≤ a) → (∀ a ∈ w₃, 1 ≤ a) → w₁ ≠ w₂ → w₁ ≠ w₃ → w₂ ≠ w₃ →
    ¬ (padicValInt 3 (carry w₁ - carry w₂) = padicValInt 3 (carry w₁ - carry w₃) ∧
        padicValInt 3 (carry w₁ - carry w₃) = padicValInt 3 (carry w₂ - carry w₃)) := by
  intro n
  induction n with
  | zero =>
    intro w₁ w₂ w₃ l₁ l₂ _ _ _ _ _ _ n₁₂
    rw [List.length_eq_zero_iff] at l₁ l₂
    exact absurd (l₁.trans l₂.symm) n₁₂
  | succ n ih =>
    intro w₁ w₂ w₃ l₁ l₂ l₃ s₁₂ s₁₃ p₁ p₂ p₃ n₁₂ n₁₃ n₂₃
    rcases List.eq_nil_or_concat' w₁ with rfl | ⟨u₁, h₁, rfl⟩
    · simp at l₁
    rcases List.eq_nil_or_concat' w₂ with rfl | ⟨u₂, h₂, rfl⟩
    · simp at l₂
    rcases List.eq_nil_or_concat' w₃ with rfl | ⟨u₃, h₃, rfl⟩
    · simp at l₃
    simp only [List.length_append, List.length_cons, List.length_nil, List.sum_append,
      List.sum_cons, List.sum_nil] at l₁ l₂ l₃ s₁₂ s₁₃
    have q₁ : ∀ a ∈ u₁, 1 ≤ a := fun a ha => p₁ a (by simp [ha])
    have q₂ : ∀ a ∈ u₂, 1 ≤ a := fun a ha => p₂ a (by simp [ha])
    have q₃ : ∀ a ∈ u₃, 1 ≤ a := fun a ha => p₃ a (by simp [ha])
    have g₁ : 1 ≤ h₁ := p₁ h₁ (by simp)
    have g₂ : 1 ≤ h₂ := p₂ h₂ (by simp)
    have g₃ : 1 ≤ h₃ := p₃ h₃ (by simp)
    have P12 := pair_snoc q₁ q₂ g₁ g₂ (by omega) (by omega) n₁₂
    have P13 := pair_snoc q₁ q₃ g₁ g₃ (by omega) (by omega) n₁₃
    have P23 := pair_snoc q₂ q₃ g₂ g₃ (by omega) (by omega) n₂₃
    generalize padicValInt 3 (carry (u₁ ++ [h₁]) - carry (u₂ ++ [h₂])) = v12 at P12 ⊢
    generalize padicValInt 3 (carry (u₁ ++ [h₁]) - carry (u₃ ++ [h₃])) = v13 at P13 ⊢
    generalize padicValInt 3 (carry (u₂ ++ [h₂]) - carry (u₃ ++ [h₃])) = v23 at P23 ⊢
    by_cases hall : h₁ = h₂ ∧ h₁ = h₃
    · -- the three last labels agree: strip them and use the induction hypothesis
      obtain ⟨e12, e13⟩ := hall
      obtain ⟨m12, E12⟩ := P12.2 e12
      obtain ⟨m13, E13⟩ := P13.2 e13
      obtain ⟨m23, E23⟩ := P23.2 (e12.symm.trans e13)
      have IH := ih u₁ u₂ u₃ (by omega) (by omega) (by omega) (by omega) (by omega)
        q₁ q₂ q₃ m12 m13 m23
      omega
    · -- otherwise the least last label decides
      have A12 := P12.1
      have A13 := P13.1
      have A23 := P23.1
      have B12 : h₁ = h₂ → h₁ ≤ v12 := fun e => by have := (P12.2 e).2; omega
      have B13 : h₁ = h₃ → h₁ ≤ v13 := fun e => by have := (P13.2 e).2; omega
      have B23 : h₂ = h₃ → h₂ ≤ v23 := fun e => by have := (P23.2 e).2; omega
      omega

/-- **No three-way split, word form** (manuscript lines 2233--2239): for three
pairwise distinct words of the same clock class (same sum `S`, same length
`r`), the three ternary valuations of the pairwise carry differences are not
all equal. Hypothesis used: all labels `≥ 1` (the manuscript assumes `≥ 2`). -/
theorem no_three_equal_valuations_words {w₁ w₂ w₃ : List ℕ} (p₁ : ∀ a ∈ w₁, 1 ≤ a)
    (p₂ : ∀ a ∈ w₂, 1 ≤ a) (p₃ : ∀ a ∈ w₃, 1 ≤ a) (l₁₂ : w₁.length = w₂.length)
    (l₁₃ : w₁.length = w₃.length) (s₁₂ : w₁.sum = w₂.sum) (s₁₃ : w₁.sum = w₃.sum)
    (n₁₂ : w₁ ≠ w₂) (n₁₃ : w₁ ≠ w₃) (n₂₃ : w₂ ≠ w₃) :
    ¬ (padicValInt 3 (carry w₁ - carry w₂) = padicValInt 3 (carry w₁ - carry w₃) ∧
        padicValInt 3 (carry w₁ - carry w₃) = padicValInt 3 (carry w₂ - carry w₃)) :=
  triple_aux w₁.length w₁ w₂ w₃ rfl l₁₂.symm l₁₃.symm s₁₂ s₁₃ p₁ p₂ p₃ n₁₂ n₁₃ n₂₃

/-- The carries of the words of complete runs `C_a`, `a ≥ 1` (contractions
`A = C_1` allowed), with odd count `S` and `r` labels. This class is larger
than the manuscript's; the tree statements below hold for it. -/
def runCarries (S r : ℕ) : Set ℤ :=
  {c | ∃ w : List ℕ, (∀ a ∈ w, 1 ≤ a) ∧ w.sum = S ∧ w.length = r ∧ carry w = c}

/-- The carries of the expanding clock class `(S, r)` of the manuscript (line
2215): words of `r` labels, all `≥ 2`, with sum `S` (so `N = 3^S`,
`D = 2^{S+r}`). -/
def clockCarries (S r : ℕ) : Set ℤ :=
  {c | ∃ w : List ℕ, (∀ a ∈ w, 2 ≤ a) ∧ w.sum = S ∧ w.length = r ∧ carry w = c}

/-- The manuscript's expanding class is contained in the larger class with
labels `≥ 1`. -/
theorem clockCarries_subset_runCarries (S r : ℕ) : clockCarries S r ⊆ runCarries S r := by
  rintro c ⟨w, hw, hS, hr, hc⟩
  exact ⟨w, fun a ha => le_trans (by norm_num) (hw a ha), hS, hr, hc⟩

/-- No three distinct carries of one class `runCarries S r` have all three
pairwise difference valuations equal. -/
theorem runCarries_no_three_equal_valuations {S r : ℕ} {c₁ c₂ c₃ : ℤ}
    (h₁ : c₁ ∈ runCarries S r) (h₂ : c₂ ∈ runCarries S r) (h₃ : c₃ ∈ runCarries S r)
    (n₁₂ : c₁ ≠ c₂) (n₁₃ : c₁ ≠ c₃) (n₂₃ : c₂ ≠ c₃) :
    ¬ (padicValInt 3 (c₁ - c₂) = padicValInt 3 (c₁ - c₃) ∧
        padicValInt 3 (c₁ - c₃) = padicValInt 3 (c₂ - c₃)) := by
  obtain ⟨w₁, p₁, s₁, l₁, rfl⟩ := h₁
  obtain ⟨w₂, p₂, s₂, l₂, rfl⟩ := h₂
  obtain ⟨w₃, p₃, s₃, l₃, rfl⟩ := h₃
  exact no_three_equal_valuations_words p₁ p₂ p₃ (l₁.trans l₂.symm) (l₁.trans l₃.symm)
    (s₁.trans s₂.symm) (s₁.trans s₃.symm) (fun e => n₁₂ (by rw [e])) (fun e => n₁₃ (by rw [e]))
    (fun e => n₂₃ (by rw [e]))

/-- **No three-way split** (manuscript lines 2238--2239): "no three distinct
carries have all three pairwise difference valuations equal", for the
expanding clock class `(S, r)`. -/
theorem no_three_equal_valuations {S r : ℕ} {c₁ c₂ c₃ : ℤ}
    (h₁ : c₁ ∈ clockCarries S r) (h₂ : c₂ ∈ clockCarries S r) (h₃ : c₃ ∈ clockCarries S r)
    (n₁₂ : c₁ ≠ c₂) (n₁₃ : c₁ ≠ c₃) (n₂₃ : c₂ ≠ c₃) :
    ¬ (padicValInt 3 (c₁ - c₂) = padicValInt 3 (c₁ - c₃) ∧
        padicValInt 3 (c₁ - c₃) = padicValInt 3 (c₂ - c₃)) :=
  runCarries_no_three_equal_valuations (clockCarries_subset_runCarries S r h₁)
    (clockCarries_subset_runCarries S r h₂) (clockCarries_subset_runCarries S r h₃) n₁₂ n₁₃ n₂₃

/-- From "no equilateral triple" to "at most two lifts": three integers in one
residue class modulo `3^e` whose pairwise difference valuations are not all
equal (when distinct) contain two that agree modulo `3^{e+1}`. -/
private theorem two_lifts_of_not_equilateral {c₁ c₂ c₃ : ℤ}
    (H : c₁ ≠ c₂ → c₁ ≠ c₃ → c₂ ≠ c₃ →
      ¬ (padicValInt 3 (c₁ - c₂) = padicValInt 3 (c₁ - c₃) ∧
        padicValInt 3 (c₁ - c₃) = padicValInt 3 (c₂ - c₃)))
    (e : ℕ) (d₁₂ : (3 : ℤ) ^ e ∣ c₁ - c₂) (d₁₃ : (3 : ℤ) ^ e ∣ c₁ - c₃) :
    (3 : ℤ) ^ (e + 1) ∣ c₁ - c₂ ∨ (3 : ℤ) ^ (e + 1) ∣ c₁ - c₃ ∨ (3 : ℤ) ^ (e + 1) ∣ c₂ - c₃ := by
  by_cases n₁₂ : c₁ = c₂
  · exact Or.inl (by rw [n₁₂, sub_self]; exact dvd_zero _)
  by_cases n₁₃ : c₁ = c₃
  · exact Or.inr (Or.inl (by rw [n₁₃, sub_self]; exact dvd_zero _))
  by_cases n₂₃ : c₂ = c₃
  · exact Or.inr (Or.inr (by rw [n₂₃, sub_self]; exact dvd_zero _))
  have d₂₃ : (3 : ℤ) ^ e ∣ c₂ - c₃ := by
    have := dvd_sub d₁₃ d₁₂
    rwa [show c₁ - c₃ - (c₁ - c₂) = c₂ - c₃ by ring] at this
  have H' := H n₁₂ n₁₃ n₂₃
  rw [three_pow_dvd_iff] at d₁₂ d₁₃ d₂₃
  rw [three_pow_dvd_iff, three_pow_dvd_iff, three_pow_dvd_iff]
  have z₁₂ : c₁ - c₂ ≠ 0 := sub_ne_zero.mpr n₁₂
  have z₁₃ : c₁ - c₃ ≠ 0 := sub_ne_zero.mpr n₁₃
  have z₂₃ : c₂ - c₃ ≠ 0 := sub_ne_zero.mpr n₂₃
  have a₁₂ : e ≤ padicValInt 3 (c₁ - c₂) := d₁₂.resolve_left z₁₂
  have a₁₃ : e ≤ padicValInt 3 (c₁ - c₃) := d₁₃.resolve_left z₁₃
  have a₂₃ : e ≤ padicValInt 3 (c₂ - c₃) := d₂₃.resolve_left z₂₃
  generalize padicValInt 3 (c₁ - c₂) = v12 at *
  generalize padicValInt 3 (c₁ - c₃) = v13 at *
  generalize padicValInt 3 (c₂ - c₃) = v23 at *
  have : e + 1 ≤ v12 ∨ e + 1 ≤ v13 ∨ e + 1 ≤ v23 := by omega
  rcases this with h | h | h
  · exact Or.inl (Or.inr h)
  · exact Or.inr (Or.inl (Or.inr h))
  · exact Or.inr (Or.inr (Or.inr h))

/-- Two-child property for the class `runCarries S r` (labels `≥ 1`). -/
theorem runCarries_two_child {S r : ℕ} {c₁ c₂ c₃ : ℤ} (h₁ : c₁ ∈ runCarries S r)
    (h₂ : c₂ ∈ runCarries S r) (h₃ : c₃ ∈ runCarries S r) (e : ℕ)
    (d₁₂ : (3 : ℤ) ^ e ∣ c₁ - c₂) (d₁₃ : (3 : ℤ) ^ e ∣ c₁ - c₃) :
    (3 : ℤ) ^ (e + 1) ∣ c₁ - c₂ ∨ (3 : ℤ) ^ (e + 1) ∣ c₁ - c₃ ∨ (3 : ℤ) ^ (e + 1) ∣ c₂ - c₃ :=
  two_lifts_of_not_equilateral (runCarries_no_three_equal_valuations h₁ h₂ h₃) e d₁₂ d₁₃

/-- **Two-child property** (manuscript lines 2239--2241, "each occupied
ternary residue has at most two occupied lifts to the next ternary
precision"), pigeonhole form: among three carries of the expanding clock class
`(S, r)` that are congruent modulo `3^e`, two are congruent modulo `3^{e+1}`. -/
theorem two_child {S r : ℕ} {c₁ c₂ c₃ : ℤ} (h₁ : c₁ ∈ clockCarries S r)
    (h₂ : c₂ ∈ clockCarries S r) (h₃ : c₃ ∈ clockCarries S r) (e : ℕ)
    (d₁₂ : (3 : ℤ) ^ e ∣ c₁ - c₂) (d₁₃ : (3 : ℤ) ^ e ∣ c₁ - c₃) :
    (3 : ℤ) ^ (e + 1) ∣ c₁ - c₂ ∨ (3 : ℤ) ^ (e + 1) ∣ c₁ - c₃ ∨ (3 : ℤ) ^ (e + 1) ∣ c₂ - c₃ :=
  runCarries_two_child (clockCarries_subset_runCarries S r h₁)
    (clockCarries_subset_runCarries S r h₂) (clockCarries_subset_runCarries S r h₃) e d₁₂ d₁₃

/-- Cardinality form of "at most two lifts" for a set with the pigeonhole
property: the set of occupied lifts is finite and has at most two elements. -/
private theorem lifts_ncard_le_two {C : Set ℤ}
    (hC : ∀ c₁ ∈ C, ∀ c₂ ∈ C, ∀ c₃ ∈ C, ∀ e : ℕ, (3 : ℤ) ^ e ∣ c₁ - c₂ → (3 : ℤ) ^ e ∣ c₁ - c₃ →
      (3 : ℤ) ^ (e + 1) ∣ c₁ - c₂ ∨ (3 : ℤ) ^ (e + 1) ∣ c₁ - c₃ ∨ (3 : ℤ) ^ (e + 1) ∣ c₂ - c₃)
    (e : ℕ) (ρ : ℤ) :
    ((fun c : ℤ => c % 3 ^ (e + 1)) '' {c ∈ C | c % 3 ^ e = ρ}).Finite ∧
      Set.ncard ((fun c : ℤ => c % 3 ^ (e + 1)) '' {c ∈ C | c % 3 ^ e = ρ}) ≤ 2 := by
  have hpos : (0 : ℤ) < 3 ^ (e + 1) := by positivity
  have hfin : ((fun c : ℤ => c % 3 ^ (e + 1)) '' {c ∈ C | c % 3 ^ e = ρ}).Finite := by
    refine (Set.finite_Ico (0 : ℤ) (3 ^ (e + 1))).subset ?_
    rintro _ ⟨c, -, rfl⟩
    exact ⟨Int.emod_nonneg _ hpos.ne', Int.emod_lt_of_pos _ hpos⟩
  refine ⟨hfin, ?_⟩
  by_contra hcard
  rw [not_le, Set.two_lt_ncard hfin] at hcard
  obtain ⟨_, ⟨c₁, ⟨m₁, r₁⟩, rfl⟩, _, ⟨c₂, ⟨m₂, r₂⟩, rfl⟩, _, ⟨c₃, ⟨m₃, r₃⟩, rfl⟩, n₁₂, n₁₃, n₂₃⟩ :=
    hcard
  have d₁₂ : (3 : ℤ) ^ e ∣ c₁ - c₂ :=
    Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp (r₁.trans r₂.symm))
  have d₁₃ : (3 : ℤ) ^ e ∣ c₁ - c₃ :=
    Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp (r₁.trans r₃.symm))
  rcases hC c₁ m₁ c₂ m₂ c₃ m₃ e d₁₂ d₁₃ with h | h | h
  · exact n₁₂ (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h))
  · exact n₁₃ (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h))
  · exact n₂₃ (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h))

/-- Cardinality form of the two-child property for `runCarries S r` (labels
`≥ 1`): the set of occupied lifts is finite with at most two elements. -/
theorem runCarries_two_child_card (S r e : ℕ) (ρ : ℤ) :
    ((fun c : ℤ => c % 3 ^ (e + 1)) '' {c ∈ runCarries S r | c % 3 ^ e = ρ}).Finite ∧
      Set.ncard ((fun c : ℤ => c % 3 ^ (e + 1)) '' {c ∈ runCarries S r | c % 3 ^ e = ρ}) ≤ 2 :=
  lifts_ncard_le_two (fun _ h₁ _ h₂ _ h₃ e => runCarries_two_child h₁ h₂ h₃ e) e ρ

/-- **Two-child property, cardinality form** (manuscript lines 2239--2241,
"each occupied ternary residue has at most two occupied lifts to the next
ternary precision"): for every precision `e` and every residue `ρ`, the
carries of the expanding clock class `(S, r)` that are `≡ ρ (mod 3^e)` occupy a
finite set of at most two residues modulo `3^{e+1}`. (Finiteness is stated
because `Set.ncard` of an infinite set is `0`.) -/
theorem two_child_card (S r e : ℕ) (ρ : ℤ) :
    ((fun c : ℤ => c % 3 ^ (e + 1)) '' {c ∈ clockCarries S r | c % 3 ^ e = ρ}).Finite ∧
      Set.ncard ((fun c : ℤ => c % 3 ^ (e + 1)) '' {c ∈ clockCarries S r | c % 3 ^ e = ρ}) ≤ 2 :=
  lifts_ncard_le_two (fun _ h₁ _ h₂ _ h₃ e => two_child h₁ h₂ h₃ e) e ρ

/-! ## Progressions -/

/-- Three integers in arithmetic progression with nonzero difference have
equal ternary valuations of the three pairwise differences (`d, 2d, d`). -/
theorem ap_valuations {a b c : ℤ} (hab : a ≠ b) (h : a + c = 2 * b) :
    padicValInt 3 (a - b) = padicValInt 3 (a - c) ∧
      padicValInt 3 (a - c) = padicValInt 3 (b - c) := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hd : a - b ≠ 0 := sub_ne_zero.mpr hab
  have e1 : a - c = 2 * (a - b) := by linarith
  have e2 : b - c = a - b := by linarith
  have h2 : padicValInt 3 (2 : ℤ) = 0 := padicValInt.eq_zero_of_not_dvd (by norm_num)
  rw [e1, e2, padicValInt.mul (by norm_num) hd, h2, zero_add]
  exact ⟨rfl, rfl⟩

/-- Three integers `a, b, c` with `a c = b^2`, `a ≠ b`, `a ≡ b (mod 3)` and
`3 ∤ a` have equal ternary valuations of the three pairwise differences
(manuscript lines 2243--2247: the ratio is `≡ 1 (mod 3)`, so `λ` and `1 + λ`
are ternary units). -/
theorem gp_valuations {a b c : ℤ} (hab : a ≠ b) (ha : ¬ (3 : ℤ) ∣ a) (hmod : (3 : ℤ) ∣ a - b)
    (h : a * c = b * b) :
    padicValInt 3 (a - b) = padicValInt 3 (a - c) ∧
      padicValInt 3 (a - c) = padicValInt 3 (b - c) := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hb : ¬ (3 : ℤ) ∣ b := by omega
  have hs : ¬ (3 : ℤ) ∣ a + b := by omega
  have ha0 : a ≠ 0 := by rintro rfl; exact ha (dvd_zero _)
  have hb0 : b ≠ 0 := by rintro rfl; exact hb (dvd_zero _)
  have hs0 : a + b ≠ 0 := by intro e; exact hs (e ▸ dvd_zero _)
  have hd : a - b ≠ 0 := sub_ne_zero.mpr hab
  -- `a (b - c) = b (a - b)` and `a (a - c) = (a - b)(a + b)`
  have i1 : a * (b - c) = b * (a - b) := by linear_combination -h
  have i2 : a * (a - c) = (a - b) * (a + b) := by linear_combination -h
  have hbc : b - c ≠ 0 := by
    intro e
    rw [e, mul_zero] at i1
    exact mul_ne_zero hb0 hd i1.symm
  have hac : a - c ≠ 0 := by
    intro e
    rw [e, mul_zero] at i2
    exact mul_ne_zero hd hs0 i2.symm
  have va : padicValInt 3 a = 0 := padicValInt.eq_zero_of_not_dvd (by exact_mod_cast ha)
  have vb : padicValInt 3 b = 0 := padicValInt.eq_zero_of_not_dvd (by exact_mod_cast hb)
  have vs : padicValInt 3 (a + b) = 0 := padicValInt.eq_zero_of_not_dvd (by exact_mod_cast hs)
  have j1 := congrArg (padicValInt 3) i1
  have j2 := congrArg (padicValInt 3) i2
  rw [padicValInt.mul ha0 hbc, padicValInt.mul hb0 hd, va, vb, zero_add, zero_add] at j1
  rw [padicValInt.mul ha0 hac, padicValInt.mul hd hs0, va, vs, zero_add, add_zero] at j2
  exact ⟨j2.symm, j2.trans j1.symm⟩

/-- No nonconstant three-term arithmetic progression among the carries of
`runCarries S r` (labels `≥ 1`): `c₁ + c₃ = 2 c₂` forces `c₁ = c₂ = c₃`. -/
theorem runCarries_no_three_term_ap {S r : ℕ} {c₁ c₂ c₃ : ℤ} (h₁ : c₁ ∈ runCarries S r)
    (h₂ : c₂ ∈ runCarries S r) (h₃ : c₃ ∈ runCarries S r) (hap : c₁ + c₃ = 2 * c₂) :
    c₁ = c₂ ∧ c₂ = c₃ := by
  by_cases n₁₂ : c₁ = c₂
  · exact ⟨n₁₂, by linarith⟩
  exfalso
  have n₂₃ : c₂ ≠ c₃ := fun e => n₁₂ (by linarith)
  have n₁₃ : c₁ ≠ c₃ := fun e => n₁₂ (by linarith)
  exact runCarries_no_three_equal_valuations h₁ h₂ h₃ n₁₂ n₁₃ n₂₃ (ap_valuations n₁₂ hap)

/-- **No three-term arithmetic progression** (manuscript lines 2241--2243):
if `c₁, c₂, c₃` are carries of the expanding clock class `(S, r)` and
`c₁ + c₃ = 2 c₂`, then `c₁ = c₂ = c₃`. -/
theorem no_three_term_ap {S r : ℕ} {c₁ c₂ c₃ : ℤ} (h₁ : c₁ ∈ clockCarries S r)
    (h₂ : c₂ ∈ clockCarries S r) (h₃ : c₃ ∈ clockCarries S r) (hap : c₁ + c₃ = 2 * c₂) :
    c₁ = c₂ ∧ c₂ = c₃ :=
  runCarries_no_three_term_ap (clockCarries_subset_runCarries S r h₁)
    (clockCarries_subset_runCarries S r h₂) (clockCarries_subset_runCarries S r h₃) hap

/-! ## Residues of the carry modulo two and three -/

/-- A word whose first label is at least two has an odd carry (manuscript line
1951, "prime to six"; line 1310, "the composed carry is odd"). Only the first
label matters. With first label `1` the carry can be even: `carry [1, 2] = 4`. -/
theorem carry_odd {a : ℕ} (ha : 2 ≤ a) (t : List ℕ) : carry (a :: t) % 2 = 1 := by
  obtain ⟨k, rfl⟩ : ∃ k, a = k + 2 := ⟨a - 2, by omega⟩
  have h3 : ((3 : ℤ) ^ (t.sum + (k + 1))) % 2 = 1 :=
    Int.odd_iff.mp (Odd.pow (by decide))
  have e : carry ((k + 2) :: t) =
      3 ^ (t.sum + (k + 1)) + 2 * (2 ^ (k + 2) * carry t - 3 ^ t.sum * 2 ^ k) := by
    rw [carry_cons, runCarry]
    simp only [show k + 2 - 1 = k + 1 by omega]
    ring
  rw [e]
  omega

/-- The two remarks in the docstrings of `carry_odd` and `carry_add_two_pow`:
with first label `1` the carry can be even, with last label `1` it is divisible
by three. -/
example : carry [1, 2] = 4 ∧ carry [2, 1] = 3 := by decide

/-- A nonempty word whose last label is at least two has carry `≡ -D (mod 3)`,
`D = 2^{S+r}` (manuscript line 2244, "the common nonzero residue `-D mod 3`").
Only the last label matters. With last label `1` the carry is divisible by
three: `carry [2, 1] = 3`. -/
theorem carry_add_two_pow {h : ℕ} (hh : 2 ≤ h) (u : List ℕ) :
    (3 : ℤ) ∣ carry (u ++ [h]) + 2 ^ ((u ++ [h]).sum + (u ++ [h]).length) := by
  obtain ⟨k, rfl⟩ : ∃ k, h = k + 2 := ⟨h - 2, by omega⟩
  refine ⟨3 ^ (k + 1) * carry u + 2 ^ (u.sum + u.length) * 3 ^ k +
    2 ^ (u.sum + u.length) * 2 ^ (k + 1), ?_⟩
  rw [carry_append, carry_singleton, runCarry]
  simp only [List.sum_append, List.sum_singleton, List.length_append, List.length_singleton,
    show k + 2 - 1 = k + 1 by omega]
  have e : (2 : ℤ) ^ (u.sum + (k + 2) + (u.length + 1)) =
      2 ^ (u.sum + u.length) * 2 ^ (k + 1) * 4 := by ring
  rw [e]
  ring

/-- The carry of a nonempty word with all labels `≥ 2` is not divisible by three. -/
theorem carry_not_three_dvd {w : List ℕ} (hne : w ≠ []) (hw : ∀ a ∈ w, 2 ≤ a) :
    ¬ (3 : ℤ) ∣ carry w := by
  rcases List.eq_nil_or_concat' w with rfl | ⟨u, h, rfl⟩
  · exact absurd rfl hne
  intro hd
  have h1 := carry_add_two_pow (hw h (by simp)) u
  exact three_not_dvd_two_pow _ ((dvd_add_right hd).mp h1)

/-- **`gcd(c_w, 6) = 1`** for a nonempty word with all labels `≥ 2`
(manuscript line 1951: "the integers `c, m, q` are prime to six"; used at line
1995). Oddness needs only the first label `≥ 2`, the ternary part only the
last label `≥ 2`; see `carry_odd`, `carry_add_two_pow`. -/
theorem carry_gcd_six {w : List ℕ} (hne : w ≠ []) (hw : ∀ a ∈ w, 2 ≤ a) :
    Int.gcd (carry w) 6 = 1 := by
  have h3 := carry_not_three_dvd hne hw
  have h2 : carry w % 2 = 1 := by
    cases w with
    | nil => exact absurd rfl hne
    | cons a t => exact carry_odd (hw a (by simp)) t
  rw [← Int.isCoprime_iff_gcd_eq_one]
  have a2 : IsCoprime (carry w) 2 :=
    (Int.prime_two.coprime_iff_not_dvd.mpr (by omega)).symm
  have a3 : IsCoprime (carry w) 3 := (Int.prime_three.coprime_iff_not_dvd.mpr h3).symm
  exact (a2.mul_right a3 : IsCoprime (carry w) (2 * 3))

/-- **No three-term geometric progression** (manuscript lines 2243--2247): if
`c₁, c₂, c₃` are carries of the expanding clock class `(S, r)` and
`c₁ c₃ = c₂²`, then `c₁ = c₂ = c₃`.

Here the hypothesis "labels `≥ 2`" is necessary: in the larger class
`runCarries 4 3` the carries `9, 12, 16` of `[2,1,1]`, `[1,2,1]`, `[1,1,2]`
form a geometric progression (see the example below). -/
theorem no_three_term_gp {S r : ℕ} {c₁ c₂ c₃ : ℤ} (h₁ : c₁ ∈ clockCarries S r)
    (h₂ : c₂ ∈ clockCarries S r) (h₃ : c₃ ∈ clockCarries S r) (hgp : c₁ * c₃ = c₂ * c₂) :
    c₁ = c₂ ∧ c₂ = c₃ := by
  have g₁ := h₁
  have g₂ := h₂
  have g₃ := h₃
  obtain ⟨w₁, p₁, s₁, l₁, e₁⟩ := h₁
  obtain ⟨w₂, p₂, s₂, l₂, e₂⟩ := h₂
  obtain ⟨w₃, p₃, s₃, l₃, e₃⟩ := h₃
  rcases Nat.eq_zero_or_pos r with hr | hr
  · -- the empty word is the only word of length zero
    rw [hr, List.length_eq_zero_iff] at l₁ l₂ l₃
    subst l₁ l₂ l₃
    rw [← e₁, ← e₂, ← e₃]
    exact ⟨rfl, rfl⟩
  have ne₁ : w₁ ≠ [] := List.length_pos_iff.mp (l₁ ▸ hr)
  have ne₂ : w₂ ≠ [] := List.length_pos_iff.mp (l₂ ▸ hr)
  have ne₃ : w₃ ≠ [] := List.length_pos_iff.mp (l₃ ▸ hr)
  -- residues modulo three
  have res : ∀ w : List ℕ, w ≠ [] → (∀ a ∈ w, 2 ≤ a) → w.sum = S → w.length = r →
      (3 : ℤ) ∣ carry w + 2 ^ (S + r) := by
    intro w hne hw hS hl
    rcases List.eq_nil_or_concat' w with rfl | ⟨u, h, rfl⟩
    · exact absurd rfl hne
    have := carry_add_two_pow (hw h (by simp)) u
    rwa [hS, hl] at this
  have r₁ := res w₁ ne₁ p₁ s₁ l₁
  have r₂ := res w₂ ne₂ p₂ s₂ l₂
  have r₃ := res w₃ ne₃ p₃ s₃ l₃
  have u₁ : ¬ (3 : ℤ) ∣ c₁ := e₁ ▸ carry_not_three_dvd ne₁ p₁
  have u₂ : ¬ (3 : ℤ) ∣ c₂ := e₂ ▸ carry_not_three_dvd ne₂ p₂
  rw [e₁] at r₁
  rw [e₂] at r₂
  rw [e₃] at r₃
  have m₁₂ : (3 : ℤ) ∣ c₁ - c₂ := by
    have := dvd_sub r₁ r₂
    rwa [show c₁ + 2 ^ (S + r) - (c₂ + 2 ^ (S + r)) = c₁ - c₂ by ring] at this
  have c₂0 : c₂ ≠ 0 := by rintro rfl; exact u₂ (dvd_zero _)
  by_cases n₁₂ : c₁ = c₂
  · refine ⟨n₁₂, ?_⟩
    rw [n₁₂] at hgp
    exact (mul_left_cancel₀ c₂0 hgp).symm
  exfalso
  have vals := gp_valuations n₁₂ u₁ m₁₂ hgp
  have n₂₃ : c₂ ≠ c₃ := by
    intro e
    rw [← e] at hgp
    exact n₁₂ (mul_right_cancel₀ c₂0 hgp)
  have n₁₃ : c₁ ≠ c₃ := by
    intro e
    -- then `c₁² = c₂²` with `c₁ ≠ c₂`, so `c₁ + c₂ = 0`, impossible modulo three
    have hz : (c₁ - c₂) * (c₁ + c₂) = 0 := by rw [← e] at hgp; linear_combination hgp
    rcases mul_eq_zero.mp hz with h | h
    · exact n₁₂ (sub_eq_zero.mp h)
    · omega
  exact no_three_equal_valuations g₁ g₂ g₃ n₁₂ n₁₃ n₂₃ vals

/-- With a label `1` allowed, geometric progressions exist: the words
`[2,1,1]`, `[1,2,1]`, `[1,1,2]` of the class `S = 4`, `r = 3` have carries
`9, 12, 16`. -/
example : carry [2, 1, 1] = 9 ∧ carry [1, 2, 1] = 12 ∧ carry [1, 1, 2] = 16 ∧
    carry [2, 1, 1] * carry [1, 1, 2] = carry [1, 2, 1] * carry [1, 2, 1] := by decide

/-! ## Paired projective coordinates and three consecutive copies

Manuscript lines 1949--1969 (coordinates `r_y`, `r_z`), 1971--2005 (carry
content: common scale of endpoints and carries) and 2249--2264 (no three
consecutive distinct paired copies). Everything is stated in the normalized
coordinate `n = 6 x + 1`; `no_three_consecutive_copies_scalar` restates the
final theorem with the affine relations replaced by actual runs of the scalar
map. -/

/-- `p^m A = p^n B` with `p ∤ A`, `p ∤ B` forces `m = n`. -/
private theorem pow_mul_inj {p : ℕ} (hp : p.Prime) {m n : ℕ} {A B : ℤ} (hA : ¬ (p : ℤ) ∣ A)
    (hB : ¬ (p : ℤ) ∣ B) (h : (p : ℤ) ^ m * A = (p : ℤ) ^ n * B) : m = n := by
  have : Fact p.Prime := ⟨hp⟩
  have key : ∀ (e : ℕ) (M : ℤ), ¬ (p : ℤ) ∣ M → padicValInt p ((p : ℤ) ^ e * M) = e := by
    intro e M hM
    have hM0 : M ≠ 0 := by
      rintro rfl
      exact hM (dvd_zero _)
    have hpe : padicValInt p ((p : ℤ) ^ e) = e := by
      have : ((p : ℤ) ^ e) = ((p ^ e : ℕ) : ℤ) := by push_cast; rfl
      rw [this, padicValInt.of_nat, padicValNat.prime_pow]
    rw [padicValInt.mul (pow_ne_zero _ (by exact_mod_cast hp.ne_zero)) hM0, hpe,
      padicValInt.eq_zero_of_not_dvd hM, add_zero]
  have h' := congrArg (padicValInt p) h
  rwa [key m A hA, key n B hB] at h'

private theorem two_pow_mul_inj {m n : ℕ} {A B : ℤ} (hA : A % 2 = 1) (hB : B % 2 = 1)
    (h : (2 : ℤ) ^ m * A = 2 ^ n * B) : m = n :=
  pow_mul_inj (A := A) (B := B) Nat.prime_two (by rw [Nat.cast_ofNat]; omega)
    (by rw [Nat.cast_ofNat]; omega) (by exact_mod_cast h)

private theorem three_pow_mul_inj {m n : ℕ} {A B : ℤ} (hA : ¬ (3 : ℤ) ∣ A) (hB : ¬ (3 : ℤ) ∣ B)
    (h : (3 : ℤ) ^ m * A = 3 ^ n * B) : m = n :=
  pow_mul_inj (A := A) (B := B) Nat.prime_three (by rw [Nat.cast_ofNat]; exact hA)
    (by rw [Nat.cast_ofNat]; exact hB) (by exact_mod_cast h)

private theorem three_pow_odd (n : ℕ) : ((3 : ℤ) ^ n) % 2 = 1 :=
  Int.odd_iff.mp (Odd.pow (by decide))

/-- The valley coordinate `r_y = y / p`, `p = c / (N - D)` (manuscript lines
1950--1953), of an expanding word `w` at the normalized valley `y`. -/
def valleyCoord (w : List ℕ) (y : ℤ) : ℚ :=
  y * (3 ^ w.sum - 2 ^ (w.sum + w.length)) / carry w

/-- The peak coordinate `r_z = -z / p - 1`, `p = c / (N - D)` (manuscript lines
1950--1953), of an expanding word `w` at the normalized peak `z`. -/
def peakCoord (w : List ℕ) (z : ℤ) : ℚ :=
  -(z * (3 ^ w.sum - 2 ^ (w.sum + w.length)) / carry w) - 1

/-- The manuscript's example (lines 2011--2015): `C_3 C_2` at valley `9209841`,
peak `17484308` and `C_2 C_3` at valley `10115727`, peak `19204076` both have
the paired coordinates `(17362815, -32962221)`. -/
example : valleyCoord [3, 2] 9209841 = 17362815 ∧ peakCoord [3, 2] 17484308 = -32962221 ∧
    valleyCoord [2, 3] 10115727 = 17362815 ∧ peakCoord [2, 3] 19204076 = -32962221 := by
  norm_num [valleyCoord, peakCoord, carry, runCarry]

/-- One *fully flanked integral circuit* in normalized coordinates: a nonempty
expanding word `w` (all labels `≥ 2`) taking the valley `y` to the peak `z`
(`D z = N y + c_w`), followed by the contraction `A^v`, `v ≥ 1`, taking `z` to
the next valley `y'` (`4^v y' = 3^v z`), where `y'` is odd (the contraction is
maximal: the next run is expanding, manuscript lines 1964--1966) and `y ≠ 0`.
All fields are hypotheses of the manuscript's "fully flanked single-even"
setting; nothing is asserted. The manuscript's further condition `3 ∣ y` (the
valley is preceded by a contraction) is not needed below. -/
structure Circuit (w : List ℕ) (v : ℕ) (y z y' : ℤ) : Prop where
  ne_nil : w ≠ []
  two_le : ∀ a ∈ w, 2 ≤ a
  one_le_v : 1 ≤ v
  y_ne : y ≠ 0
  next_odd : y' % 2 = 1
  expand : 2 ^ (w.sum + w.length) * z = 3 ^ w.sum * y + carry w
  contract : 4 ^ v * y' = 3 ^ v * z

namespace Circuit

variable {w : List ℕ} {v : ℕ} {y z y' : ℤ}

/-- The manuscript's realization of `C_3 C_2` (lines 2011--2014) followed by
the contraction `A`: a circuit exists. -/
example : Circuit [3, 2] 1 9209841 17484308 13113231 where
  ne_nil := by simp
  two_le := by simp
  one_le_v := le_refl 1
  y_ne := by norm_num
  next_odd := by norm_num
  expand := by norm_num [carry, runCarry]
  contract := by norm_num

/-- The carry of the expanding word of a circuit is odd (`carry_odd`). -/
theorem carry_odd' (h : Circuit w v y z y') : carry w % 2 = 1 := by
  obtain ⟨hne, hw⟩ := (⟨h.ne_nil, h.two_le⟩ : w ≠ [] ∧ ∀ a ∈ w, 2 ≤ a)
  cases w with
  | nil => exact absurd rfl hne
  | cons a t => exact carry_odd (hw a (by simp)) t

/-- The carry of the expanding word of a circuit is nonzero. -/
theorem carry_ne_zero (h : Circuit w v y z y') : carry w ≠ 0 := by
  have := h.carry_odd'
  intro e
  rw [e] at this
  omega

/-- The peak is even (it is followed by at least one contraction step). -/
theorem peak_even (h : Circuit w v y z y') : z % 2 = 0 := by
  obtain ⟨k, hk⟩ : ∃ k, v = k + 1 := ⟨v - 1, by have := h.one_le_v; omega⟩
  have hc := h.contract
  rw [hk] at hc
  have e1 : (3 : ℤ) ^ (k + 1) * z = 2 * (2 * (4 ^ k * y')) := by rw [← hc]; ring
  have e2 : (3 : ℤ) ^ (k + 1) * z % 2 = z % 2 := by
    rw [Int.mul_emod, three_pow_odd, one_mul, Int.emod_emod_of_dvd _ (dvd_refl 2)]
  rw [e1, Int.mul_emod_right] at e2
  exact e2.symm

/-- `N - D` is odd, hence nonzero. -/
theorem gap_odd (h : Circuit w v y z y') :
    ((3 : ℤ) ^ w.sum - 2 ^ (w.sum + w.length)) % 2 = 1 := by
  have hl : 1 ≤ w.length := List.length_pos_iff.mpr h.ne_nil
  obtain ⟨k, hk⟩ : ∃ k, w.sum + w.length = k + 1 := ⟨w.sum + w.length - 1, by omega⟩
  have h3 := three_pow_odd w.sum
  rw [hk, pow_succ]
  omega

/-- `D ((N - D) z + c) = N ((N - D) y + c)` (manuscript line 1967,
`D(qz + m) = N(qy + m)` before reduction). -/
theorem slope (h : Circuit w v y z y') :
    (2 : ℤ) ^ (w.sum + w.length) * ((3 ^ w.sum - 2 ^ (w.sum + w.length)) * z + carry w) =
      3 ^ w.sum * ((3 ^ w.sum - 2 ^ (w.sum + w.length)) * y + carry w) := by
  linear_combination ((3 : ℤ) ^ w.sum - 2 ^ (w.sum + w.length)) * h.expand

/-- **Common scale of two circuits with the same paired coordinates**
(manuscript lines 1971--1996, the one-stretch core of the "Paired-window carry
content" theorem). If two fully flanked integral circuits have the same valley
coordinate `r_y` and the same peak coordinate `r_z`, then they have the same
clocks `S`, `r` (hence `N`, `D`) and `v`, and their valleys, peaks and next
valleys are proportional to their carries: `y c' = y' c`, `z c' = z' c`,
`y⁺ c' = y'⁺ c`, i.e. all are scaled by the common ratio `λ = c' / c`.

Deviation from the manuscript's argument: the slope `N / D` is recovered from
`(r_y + 1) / (-r_z)` rather than from the two exact clocks, so the valley
condition `v_3(y) = u` is not used; `v` is recovered from the parity of the
next valley as in the manuscript. -/
theorem scale {w₁ w₂ : List ℕ} {v₁ v₂ : ℕ} {y₁ z₁ n₁ y₂ z₂ n₂ : ℤ}
    (h₁ : Circuit w₁ v₁ y₁ z₁ n₁) (h₂ : Circuit w₂ v₂ y₂ z₂ n₂)
    (hy : valleyCoord w₁ y₁ = valleyCoord w₂ y₂) (hz : peakCoord w₁ z₁ = peakCoord w₂ z₂) :
    w₁.sum = w₂.sum ∧ w₁.length = w₂.length ∧ v₁ = v₂ ∧
      y₁ * carry w₂ = y₂ * carry w₁ ∧ z₁ * carry w₂ = z₂ * carry w₁ ∧
      n₁ * carry w₂ = n₂ * carry w₁ := by
  have c1 := h₁.carry_ne_zero
  have c2 := h₂.carry_ne_zero
  have o1 := h₁.carry_odd'
  have o2 := h₂.carry_odd'
  -- integer forms of the two coordinate equalities
  have Ey : y₁ * (3 ^ w₁.sum - 2 ^ (w₁.sum + w₁.length)) * carry w₂ =
      y₂ * (3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * carry w₁ := by
    have e := hy
    unfold valleyCoord at e
    rw [div_eq_div_iff (by exact_mod_cast c1) (by exact_mod_cast c2)] at e
    exact_mod_cast e
  have Ez : z₁ * (3 ^ w₁.sum - 2 ^ (w₁.sum + w₁.length)) * carry w₂ =
      z₂ * (3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * carry w₁ := by
    have e := hz
    unfold peakCoord at e
    rw [sub_left_inj, neg_inj, div_eq_div_iff (by exact_mod_cast c1) (by exact_mod_cast c2)] at e
    exact_mod_cast e
  have s1 := h₁.slope
  have s2 := h₂.slope
  have g1 := h₁.gap_odd
  have g2 := h₂.gap_odd
  have t1 := h₁.contract
  have t2 := h₂.contract
  have pe2 := h₂.peak_even
  have nodd1 := h₁.next_odd
  have nodd2 := h₂.next_odd
  generalize carry w₁ = c at *
  generalize carry w₂ = c' at *
  -- the second circuit has `(N' - D') z₂ + c'` odd, hence nonzero
  have Zodd : ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * z₂ + c') % 2 = 1 := by
    obtain ⟨t, ht⟩ : ∃ t, z₂ = 2 * t := ⟨z₂ / 2, by omega⟩
    have e : ((3 : ℤ) ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * z₂ + c' =
        2 * ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * t) + c' := by rw [ht]; ring
    rw [e]
    omega
  have Z0 : ((3 : ℤ) ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * z₂ + c' ≠ 0 := by
    intro e
    rw [e] at Zodd
    omega
  have X0 : ((3 : ℤ) ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * y₂ + c' ≠ 0 := by
    intro e
    rw [e, mul_zero] at s2
    exact mul_ne_zero (pow_ne_zero _ (by norm_num)) Z0 s2
  -- the slope of the first circuit also fits the second pair `(X', Z')`
  have key : (2 : ℤ) ^ (w₁.sum + w₁.length) *
        ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * z₂ + c') =
      3 ^ w₁.sum * ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * y₂ + c') := by
    have e : ((2 : ℤ) ^ (w₁.sum + w₁.length) *
          ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * z₂ + c') -
        3 ^ w₁.sum * ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * y₂ + c')) * c = 0 := by
      linear_combination (-(2 : ℤ) ^ (w₁.sum + w₁.length)) * Ez + (3 : ℤ) ^ w₁.sum * Ey + c' * s1
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right c1)
  have cross : (2 : ℤ) ^ (w₁.sum + w₁.length) * 3 ^ w₂.sum =
      2 ^ (w₂.sum + w₂.length) * 3 ^ w₁.sum := by
    have e : ((2 : ℤ) ^ (w₁.sum + w₁.length) * 3 ^ w₂.sum -
        2 ^ (w₂.sum + w₂.length) * 3 ^ w₁.sum) *
          (((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * y₂ + c') *
            ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * z₂ + c')) = 0 := by
      linear_combination
        ((3 : ℤ) ^ w₂.sum * ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * y₂ + c')) * key -
          ((3 : ℤ) ^ w₁.sum * ((3 ^ w₂.sum - 2 ^ (w₂.sum + w₂.length)) * y₂ + c')) * s2
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right (mul_ne_zero X0 Z0))
  have hK : w₁.sum + w₁.length = w₂.sum + w₂.length :=
    two_pow_mul_inj (three_pow_odd _) (three_pow_odd _) cross
  have hS : w₁.sum = w₂.sum := by
    refine (three_pow_mul_inj (three_not_dvd_two_pow (w₁.sum + w₁.length))
      (three_not_dvd_two_pow (w₁.sum + w₁.length)) ?_).symm
    rw [hK] at cross ⊢
    linear_combination cross
  have hL : w₁.length = w₂.length := by omega
  rw [← hS, ← hL] at Ey Ez
  have L0 : ((3 : ℤ) ^ w₁.sum - 2 ^ (w₁.sum + w₁.length)) ≠ 0 := by
    intro e
    rw [e] at g1
    omega
  have Ey' : y₁ * c' = y₂ * c := by
    have e : (y₁ * c' - y₂ * c) * ((3 : ℤ) ^ w₁.sum - 2 ^ (w₁.sum + w₁.length)) = 0 := by
      linear_combination Ey
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right L0)
  have Ez' : z₁ * c' = z₂ * c := by
    have e : (z₁ * c' - z₂ * c) * ((3 : ℤ) ^ w₁.sum - 2 ^ (w₁.sum + w₁.length)) = 0 := by
      linear_combination Ez
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right L0)
  -- the contraction length from the parity of the next valleys
  have hv : v₁ = v₂ := by
    have e : (2 : ℤ) ^ (2 * v₁) * (3 ^ v₂ * c' * n₁) = 2 ^ (2 * v₂) * (3 ^ v₁ * c * n₂) := by
      rw [pow_mul, pow_mul]
      norm_num
      linear_combination ((3 : ℤ) ^ v₂ * c') * t1 - ((3 : ℤ) ^ v₁ * c) * t2 +
        ((3 : ℤ) ^ v₁ * 3 ^ v₂) * Ez'
    have oddA : (3 ^ v₂ * c' * n₁) % 2 = 1 :=
      Int.odd_iff.mp (((Odd.pow (by decide)).mul (Int.odd_iff.mpr o2)).mul (Int.odd_iff.mpr nodd1))
    have oddB : (3 ^ v₁ * c * n₂) % 2 = 1 :=
      Int.odd_iff.mp (((Odd.pow (by decide)).mul (Int.odd_iff.mpr o1)).mul (Int.odd_iff.mpr nodd2))
    have := two_pow_mul_inj oddA oddB e
    omega
  refine ⟨hS, hL, hv, Ey', Ez', ?_⟩
  rw [← hv] at t2
  have e : (n₁ * c' - n₂ * c) * (4 : ℤ) ^ v₁ = 0 := by
    linear_combination c' * t1 - c * t2 + (3 : ℤ) ^ v₁ * Ez'
  exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right (pow_ne_zero _ (by norm_num)))

/-- Joint satisfiability of the hypotheses of `scale` in a nontrivial case
(different words, different valleys): the manuscript's two realizations (lines
2011--2015). Here `λ = 67 / 61`. -/
example : Circuit [3, 2] 1 9209841 17484308 13113231 ∧
    Circuit [2, 3] 1 10115727 19204076 14403057 ∧
    valleyCoord [3, 2] 9209841 = valleyCoord [2, 3] 10115727 ∧
    peakCoord [3, 2] 17484308 = peakCoord [2, 3] 19204076 := by
  refine ⟨⟨by simp, by simp, le_refl 1, by norm_num, by norm_num, ?_, by norm_num⟩,
    ⟨by simp, by simp, le_refl 1, by norm_num, by norm_num, ?_, by norm_num⟩, ?_, ?_⟩ <;>
  norm_num [valleyCoord, peakCoord, carry, runCarry]

end Circuit

/-- **No three consecutive distinct paired copies, normalized form**
(manuscript theorem at lines 2249--2264).

Model. A segment of a trajectory consisting of `3b` consecutive fully flanked
circuits is given by sequences `w i` (expanding words), `v i` (contraction
lengths), `y i` (normalized valleys), `z i` (normalized peaks), with
`Circuit (w i) (v i) (y i) (z i) (y (i+1))` for `i < 3b`: circuit `i` ends at
the valley where circuit `i+1` starts. The paired projective window of `b`
consecutive stretches is the sequence of pairs `(r_y, r_z)`; "three consecutive
copies of the same nonempty window" is `b ≥ 1` together with equality of the
pairs of circuits `i` and `i + b` for all `i < 2b`.

Conclusion: the three copies start at the same valley,
`y 0 = y b = y (2b)`; so the three starting states cannot be distinct (already
`y 0 ≠ y b` is contradictory; the manuscript assumes three distinct starts).

Proof as in the manuscript: by `Circuit.scale` the ratio of corresponding
valleys is constant along the window, so the starting valleys of the three
copies and the carries of their first expansions are in geometric progression;
the carries lie in one clock class, and `no_three_term_gp` applies. -/
theorem no_three_consecutive_copies (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b : ℕ)
    (hb : 1 ≤ b) (hC : ∀ i < 3 * b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : ∀ i < 2 * b, valleyCoord (w i) (y i) = valleyCoord (w (i + b)) (y (i + b)) ∧
      peakCoord (w i) (z i) = peakCoord (w (i + b)) (z (i + b))) :
    y 0 = y b ∧ y b = y (2 * b) := by
  have sc : ∀ i < 2 * b, (w i).sum = (w (i + b)).sum ∧ (w i).length = (w (i + b)).length ∧
      v i = v (i + b) ∧ y i * carry (w (i + b)) = y (i + b) * carry (w i) ∧
      z i * carry (w (i + b)) = z (i + b) * carry (w i) ∧
      y (i + 1) * carry (w (i + b)) = y (i + b + 1) * carry (w i) := fun i hi =>
    Circuit.scale (hC i (by omega)) (hC (i + b) (by omega)) (hrec i hi).1 (hrec i hi).2
  -- the ratio of corresponding valleys of copies two and one is constant
  have ratio : ∀ i, i ≤ b → y 0 * y (i + b) = y b * y i := by
    intro i
    induction i with
    | zero =>
      intro _
      rw [Nat.zero_add, mul_comm]
    | succ i ih =>
      intro hi
      have IH := ih (by omega)
      obtain ⟨-, -, -, E1, -, E2⟩ := sc i (by omega)
      have hyi : y i ≠ 0 := (hC i (by omega)).y_ne
      have hci : carry (w i) ≠ 0 := (hC i (by omega)).carry_ne_zero
      have e : (y 0 * y (i + b + 1) - y b * y (i + 1)) * (y i * carry (w i)) = 0 := by
        linear_combination (-(y 0 * y i)) * E2 + (y 0 * y (i + 1)) * E1 +
          (y (i + 1) * carry (w i)) * IH
      rw [show i + 1 + b = i + b + 1 by omega]
      exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right (mul_ne_zero hyi hci))
  have R : y 0 * y (b + b) = y b * y b := ratio b le_rfl
  -- the first circuits of the three copies
  obtain ⟨S01, L01, -, I1, -, -⟩ := sc 0 (by omega)
  obtain ⟨S12, L12, -, I2, -, -⟩ := sc b (by omega)
  rw [Nat.zero_add] at S01 L01 I1
  have m0 : carry (w 0) ∈ clockCarries (w 0).sum (w 0).length :=
    ⟨w 0, (hC 0 (by omega)).two_le, rfl, rfl, rfl⟩
  have mb : carry (w b) ∈ clockCarries (w 0).sum (w 0).length :=
    ⟨w b, (hC b (by omega)).two_le, S01.symm, L01.symm, rfl⟩
  have m2b : carry (w (b + b)) ∈ clockCarries (w 0).sum (w 0).length :=
    ⟨w (b + b), (hC (b + b) (by omega)).two_le, (S01.trans S12).symm, (L01.trans L12).symm, rfl⟩
  have y0 : y 0 ≠ 0 := (hC 0 (by omega)).y_ne
  have yb : y b ≠ 0 := (hC b (by omega)).y_ne
  have cb : carry (w b) ≠ 0 := (hC b (by omega)).carry_ne_zero
  have gp : carry (w 0) * carry (w (b + b)) = carry (w b) * carry (w b) := by
    have e : (carry (w 0) * carry (w (b + b)) - carry (w b) * carry (w b)) * (y 0 * y b) = 0 := by
      linear_combination (y 0 * carry (w 0)) * I2 + (carry (w 0) * carry (w b)) * R -
        (y b * carry (w b)) * I1
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right (mul_ne_zero y0 yb))
  have hc : carry (w 0) = carry (w b) := (no_three_term_gp m0 mb m2b gp).1
  rw [hc] at I1
  have h01 : y 0 = y b := mul_right_cancel₀ cb I1
  refine ⟨h01, ?_⟩
  rw [h01] at R
  rw [two_mul]
  exact (mul_left_cancel₀ yb R).symm

/-- The contraction `A^v` is the word of `v` labels `1`; its carry is zero. -/
theorem carry_replicate_one (v : ℕ) : carry (List.replicate v 1) = 0 := by
  induction v with
  | zero => rfl
  | succ v ih => rw [List.replicate_succ, carry_cons, ih, runCarry]; simp

/-- A state `6 y + 1` that starts an expanding complete run (`a ≥ 2` odd steps)
has `y` odd (manuscript line 1021: "its first shortened odd step on `6x+1` is
`9x+2`"). -/
theorem odd_of_expanding_start {a : ℕ} {t : List ℕ} {y m : ℤ} (ha : 2 ≤ a)
    (h : RunsFollow (a :: t) (6 * y + 1) m) : y % 2 = 1 := by
  have h1 := h.1 1 (by omega)
  simp only [scalarOrbit, scalarStep] at h1
  split_ifs at h1 <;> omega

/-- A circuit of the scalar dynamics: if the shortened map performs the
expanding word `w` from the raw state `6 y + 1` to `6 z + 1`, then the
contraction `A^v` (`v` runs `10`) from `6 z + 1` to `6 y' + 1`, and the state
`6 y' + 1` starts an expanding complete run, then `Circuit w v y z y'`. -/
theorem Circuit.of_runs {w : List ℕ} {v : ℕ} {y z y' : ℤ} (hne : w ≠ [])
    (hw : ∀ a ∈ w, 2 ≤ a) (hv : 1 ≤ v) (hy : y ≠ 0)
    (hexp : RunsFollow w (6 * y + 1) (6 * z + 1))
    (hcon : RunsFollow (List.replicate v 1) (6 * z + 1) (6 * y' + 1))
    (hnext : ∃ (a : ℕ) (t : List ℕ) (m : ℤ), 2 ≤ a ∧ RunsFollow (a :: t) (6 * y' + 1) m) :
    Circuit w v y z y' where
  ne_nil := hne
  two_le := hw
  one_le_v := hv
  y_ne := hy
  next_odd := by
    obtain ⟨a, t, m, ha, h⟩ := hnext
    exact odd_of_expanding_start ha h
  expand := carry_of_scalar_runs (fun a ha => le_trans (by norm_num) (hw a ha)) hexp
  contract := by
    have h := carry_of_scalar_runs (w := List.replicate v 1)
      (fun a ha => by rw [List.eq_of_mem_replicate ha]) hcon
    rw [carry_replicate_one, add_zero, List.sum_replicate, List.length_replicate, smul_eq_mul,
      mul_one, ← two_mul, pow_mul] at h
    norm_num at h
    exact h

/-- Non-vacuity of the hypotheses of `Circuit.of_runs`: the manuscript's
realization of `C_3 C_2` (lines 2011--2017; scalar seed `65492203`, run labels
`(2,1,3,2,1,2)`): the scalar map performs `C_3 C_2` from the valley `9209841`
to the peak `17484308`, then one contraction `A` to the valley `13113231`,
which starts the expanding run `C_2`. -/
example : Circuit [3, 2] 1 9209841 17484308 13113231 :=
  Circuit.of_runs (by simp) (by simp) le_rfl (by norm_num) (by decide) (by decide)
    ⟨2, [], 88514311, le_rfl, by decide⟩

/-- **No three consecutive distinct paired copies, scalar form** (manuscript
theorem at lines 2249--2264: "Under the fully flanked single-even hypotheses, a
positive scalar trajectory cannot contain three consecutive copies of the same
nonempty paired projective window at three distinct starting states").

Hypotheses, all about the orbit of the shortened map `scalarOrbit 1` started
at the raw state `6 (y 0) + 1`:
* `hw`, `hv`: stretch `i` is a nonempty word `w i` of expanding complete runs
  (labels `≥ 2`), followed by the contraction `A^{v i}`, `v i ≥ 1`
  (single even runs throughout);
* `hexp`, `hcon`: the orbit actually performs these runs, from the valley
  `6 (y i) + 1` to the peak `6 (z i) + 1` and on to the valley `6 (y (i+1)) + 1`;
* `hflank`: the state after the last contraction starts an expanding complete
  run (the last contraction is maximal; for `i + 1 < 3b` this is `hexp (i+1)`);
* `hpos`: the valleys are positive (only `y i ≠ 0` is used);
* `hrec`: the paired projective coordinates `(r_y, r_z)` of stretch `i` and of
  stretch `i + b` agree for all `i < 2b`, i.e. the window of `b` stretches
  occurs three consecutive times, `b ≥ 1`.

Conclusion: `y 0 = y b = y (2b)`, i.e. the three copies start at the same
state; three distinct starting states are impossible. -/
theorem no_three_consecutive_copies_scalar (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b : ℕ)
    (hb : 1 ≤ b) (hw : ∀ i < 3 * b, w i ≠ [] ∧ ∀ a ∈ w i, 2 ≤ a) (hv : ∀ i < 3 * b, 1 ≤ v i)
    (hpos : ∀ i < 3 * b, 0 < y i)
    (hexp : ∀ i < 3 * b, RunsFollow (w i) (6 * y i + 1) (6 * z i + 1))
    (hcon : ∀ i < 3 * b, RunsFollow (List.replicate (v i) 1) (6 * z i + 1) (6 * y (i + 1) + 1))
    (hflank : ∃ (a : ℕ) (t : List ℕ) (m : ℤ), 2 ≤ a ∧ RunsFollow (a :: t) (6 * y (3 * b) + 1) m)
    (hrec : ∀ i < 2 * b, valleyCoord (w i) (y i) = valleyCoord (w (i + b)) (y (i + b)) ∧
      peakCoord (w i) (z i) = peakCoord (w (i + b)) (z (i + b))) :
    y 0 = y b ∧ y b = y (2 * b) := by
  refine no_three_consecutive_copies w v y z b hb (fun i hi => ?_) hrec
  refine Circuit.of_runs (hw i hi).1 (hw i hi).2 (hv i hi) (hpos i hi).ne' (hexp i hi)
    (hcon i hi) ?_
  by_cases hlast : i + 1 < 3 * b
  · obtain ⟨hne, h2⟩ := hw (i + 1) hlast
    have hrun := hexp (i + 1) hlast
    cases hwi : w (i + 1) with
    | nil => exact absurd hwi hne
    | cons a t =>
      rw [hwi] at hrun h2
      exact ⟨a, t, _, h2 a (by simp), hrun⟩
  · have e : i + 1 = 3 * b := by omega
    rw [e]
    exact hflank

end ColoredCarry.SparseCarry
