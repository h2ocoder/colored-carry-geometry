import Mathlib.Analysis.SpecialFunctions.Pow.Real
import ColoredCarry.CarryCalculus

/-!
# The cancellation budget and the counting assertion of `thm:cancelpack`

Manuscript `paper/colored_carry_geometry.tex`, Theorem `thm:cancelpack`
(lines 3094–3112, section "A deterministic bound for overlapping returns").
For a binary sequence `a : ℕ → Bool` and a window length `n` the windows are
`w_i = a_i … a_{i+n-1}` (`CarryCalculus.shift a i` read to length `n`), with
cancellation `G_i = CarryCalculus.G (shift a i) n = gcd(H(w_i), |D_i|)`,
denominator `D_i = ResonantClosure.D (shift a i) n = 2^n - 3^{s(w_i)}` and odd
count `s(w_i) = oddCount (shift a i) n`.  Nothing is redefined here.

The first display of the theorem (`gcd(G_i, G_j) < 3^{j-i}` for
representatives `i < j` with `j - i ≤ n`) and the coprimality at distances
one and two are `CarryCalculus.cancelpack`, `cancelpack_adjacent`,
`cancelpack_distance_two`.  This file proves the rest.

Conventions.
* `IsRepSet a n I`: the finite set `I` of starts is a set of representatives,
  i.e. any two elements `i < j` of `I` are separated by a mismatch
  `a_t ≠ a_{t+n}`, `i ≤ t < j` (the hypothesis of `CarryCalculus.cancelpack`
  on every pair; at most one index per stretch).  `isRepSet_of_mismatch`:
  all mismatch positions can be used together; `stretch_invariants`: `G`, `D`
  and the odd count agree for two starts not separated by a mismatch.
* `pairProd I f = ∏_{i<j in I} f i j` and `pairSum I f = ∑_{i<j in I} f i j`
  (iterated product/sum over `i ∈ I` and `j ∈ I` with `i < j`;
  `pairProd_eq_prod_offDiag` gives the form over `I.offDiag`).
* "diameter at most `n`" is `∀ i ∈ I, ∀ j ∈ I, j - i ≤ n` (truncated
  subtraction in `ℕ`).

Contents.
* B1 (pure number theory): `prod_dvd_lcm_mul_pairProd_gcd`,
  `∏_{i∈I} g_i ∣ lcm_{i∈I} g_i · ∏_{i<j} gcd(g_i, g_j)` for every finite
  `I ⊆ ℕ` and every `g : ℕ → ℕ`; `prod_dvd_lcm_mul_pairProd_gcd_of_dvd`,
  `prod_le_lcm_mul_pairProd_gcd` (with `g_i ∣ d_i`).
* B2 (`eq:cancelbudget`): `cancelbudget` (both inequalities),
  `cancelbudget_left`, `cancelbudget_dvd` (the first inequality as a
  divisibility, for every finite set of starts), `pairProd_gcd_le`.
* B3 (counting assertion): `large_same_count_block` (step 1: fewer than `k`
  large representatives of one odd count in a block of `1 + ⌊n / C(k,2)⌋`
  starts), `large_representatives_card_le` (step 2:
  `|R| ≤ (k - 1) B ⌈N / b⌉`), `large_representatives_card_le_explicit`,
  `large_representatives_card_mul_le`
  (`|R| n ≤ (k - 1) C(k,2) B (n + N)`), `large_mismatch_card_mul_le`, and
  with the manuscript's real threshold `G_i ≥ 3^{θ n}`, `k = ⌈2/θ⌉`:
  `large_of_theta`, `cancelpack_count`, `cancelpack_count_real`.
* B4: `cancelpack_full`, the three assertions of `thm:cancelpack` together.
* `cancelbudget_sharp_example`, `cancelbudget_example`, `large_example`:
  concrete instances (the hypotheses are satisfiable; the first inequality of
  `eq:cancelbudget` can be an equality).

Deviations from the manuscript and limits.
* No error was found in `thm:cancelpack`.  The block size
  `1 + ⌊n / C(k,2)⌋`, the strict inequality `|D_i| < 3^n` and the arithmetic
  `∑_{i<j}(j - i) ≤ C(k,2) ⌊n / C(k,2)⌋ ≤ n` of the proof are correct as
  stated.
* No nondegeneracy hypothesis is needed: `eq:cancelbudget` holds for every
  `n` (for `n = 0` all `G_i = 0`), and the counting assertion for every
  `n` and every `θ > 0` (the manuscript's reduction to `θ ≤ 1` is not used;
  in integer form the only hypothesis is `k ≥ 1`).
* The first inequality of `eq:cancelbudget` is proved in the stronger form of
  a divisibility, by induction on the largest element of `I` instead of the
  manuscript's prime-by-prime argument.
* `O_θ(B(1 + N/n))` is not formalized as an asymptotic statement but as the
  explicit inequality `|R| ≤ K_θ B (1 + N/n)` with
  `K_θ = (⌈2/θ⌉ - 1) · C(⌈2/θ⌉, 2)`, for all `a, n, N, i₀` at once.
* In B3 the number `B` only has to bound the number of odd counts of the
  windows of the representatives counted (`large_representatives_card_le`);
  the manuscript's `B`, the number of odd counts among all `N` starts, is
  used in `cancelpack_count`, `cancelpack_count_real`, `cancelpack_full`.
* The bounds are not claimed to be sharp.  Stretches are not introduced as
  objects: a set of representatives is any set of starts pairwise separated
  by a mismatch.  Nothing here is probabilistic; `cor:typicalmismatch` is not
  formalized.
-/

namespace ColoredCarry
namespace CancelBudget

open ResonantClosure CarryCalculus

/-! ### Products and sums over the pairs `i < j` of a finite set -/

/-- The product `∏_{i<j in I} f i j` over the ordered pairs `i < j` of a
finite set `I ⊆ ℕ` (the encoding of the manuscript's `∏_{i<j in I}`,
eq:cancelbudget, line 3103): an iterated product over `i ∈ I` and over the
`j ∈ I` with `i < j`.  `pairProd_eq_prod_offDiag` gives the equivalent form
as one product over the pairs of `I.offDiag` with `p.1 < p.2`. -/
@[to_additive /-- The sum `∑_{i<j in I} f i j` over the ordered pairs
`i < j` of a finite set `I ⊆ ℕ` (the manuscript's `∑_{i<j in I}`,
eq:cancelbudget, line 3104). -/]
def pairProd {M : Type*} [CommMonoid M] (I : Finset ℕ) (f : ℕ → ℕ → M) : M :=
  ∏ i ∈ I, ∏ j ∈ I with i < j, f i j

/-- Unfolding lemma for `pairProd` (auxiliary). -/
@[to_additive /-- Unfolding lemma for `pairSum` (auxiliary). -/]
theorem pairProd_def {M : Type*} [CommMonoid M] (I : Finset ℕ) (f : ℕ → ℕ → M) :
    pairProd I f = ∏ i ∈ I, ∏ j ∈ I with i < j, f i j := rfl

/-- The pair product over the empty set is `1` (auxiliary). -/
@[to_additive (attr := simp)
  /-- The pair sum over the empty set is `0` (auxiliary). -/]
theorem pairProd_empty {M : Type*} [CommMonoid M] (f : ℕ → ℕ → M) :
    pairProd ∅ f = 1 := by
  simp [pairProd]

/-- Adding an element `a` larger than all elements of `s` adds exactly the
pairs `(i, a)`, `i ∈ s` (auxiliary; this is the induction step behind
eq:cancelbudget). -/
@[to_additive /-- Adding an element `a` larger than all
elements of `s` adds exactly the pairs `(i, a)`, `i ∈ s` (auxiliary). -/]
theorem pairProd_insert_max {M : Type*} [CommMonoid M] (s : Finset ℕ) (a : ℕ)
    (ha : ∀ x ∈ s, x < a) (f : ℕ → ℕ → M) :
    pairProd (insert a s) f = pairProd s f * ∏ i ∈ s, f i a := by
  have hnot : a ∉ s := fun h => lt_irrefl a (ha a h)
  have h1 : (insert a s).filter (fun j => a < j) = ∅ := by
    apply Finset.filter_eq_empty_iff.mpr
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact lt_irrefl _
    · exact not_lt.mpr (le_of_lt (ha j hj))
  unfold pairProd
  rw [Finset.prod_insert hnot, h1, Finset.prod_empty, one_mul, ← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i hi
  have h2 : (insert a s).filter (fun j => i < j) = insert a (s.filter (fun j => i < j)) := by
    rw [Finset.filter_insert]
    simp only [ha i hi, ↓reduceIte]
  have h3 : a ∉ s.filter (fun j => i < j) := fun h => hnot (Finset.mem_filter.mp h).1
  rw [h2, Finset.prod_insert h3, mul_comm]

/-- The pair product as a single product over the pairs `p ∈ I.offDiag` with
`p.1 < p.2` (auxiliary: equivalence of the two natural encodings of
`∏_{i<j in I}`). -/
@[to_additive /-- The pair sum as a single sum over the
pairs `p ∈ I.offDiag` with `p.1 < p.2` (auxiliary). -/]
theorem pairProd_eq_prod_offDiag {M : Type*} [CommMonoid M] (I : Finset ℕ)
    (f : ℕ → ℕ → M) :
    pairProd I f = ∏ p ∈ I.offDiag with p.1 < p.2, f p.1 p.2 := by
  have h : I.offDiag.filter (fun p => p.1 < p.2) =
      (I ×ˢ I).filter (fun p => p.1 < p.2) := by
    ext p
    simp only [Finset.mem_filter, Finset.mem_offDiag, Finset.mem_product]
    constructor
    · rintro ⟨⟨h1, h2, _⟩, h3⟩
      exact ⟨⟨h1, h2⟩, h3⟩
    · rintro ⟨⟨h1, h2⟩, h3⟩
      exact ⟨⟨h1, h2, ne_of_lt h3⟩, h3⟩
  rw [h, Finset.prod_filter, Finset.prod_product, pairProd_def]
  apply Finset.prod_congr rfl
  intro i _
  rw [Finset.prod_filter]

/-- `∏_{i<j} b^{f i j} = b^{∑_{i<j} f i j}` (auxiliary). -/
theorem pairProd_pow (I : Finset ℕ) (b : ℕ) (f : ℕ → ℕ → ℕ) :
    pairProd I (fun i j => b ^ f i j) = b ^ pairSum I f := by
  rw [pairProd_def, pairSum_def, ← Finset.prod_pow_eq_pow_sum]
  apply Finset.prod_congr rfl
  intro i _
  rw [Finset.prod_pow_eq_pow_sum]

/-- Monotonicity of the pair product of natural numbers (auxiliary). -/
theorem pairProd_le_pairProd (I : Finset ℕ) (f g : ℕ → ℕ → ℕ)
    (h : ∀ i ∈ I, ∀ j ∈ I, i < j → f i j ≤ g i j) :
    pairProd I f ≤ pairProd I g := by
  rw [pairProd_def, pairProd_def]
  refine Finset.prod_le_prod₀ (fun _ _ => Nat.zero_le _) (fun i hi => ?_)
  refine Finset.prod_le_prod₀ (fun _ _ => Nat.zero_le _) (fun j hj => ?_)
  exact h i hi j (Finset.mem_filter.mp hj).1 (Finset.mem_filter.mp hj).2

/-- A pair product of nonzero natural numbers is nonzero (auxiliary). -/
theorem pairProd_ne_zero (I : Finset ℕ) (f : ℕ → ℕ → ℕ)
    (h : ∀ i ∈ I, ∀ j ∈ I, i < j → f i j ≠ 0) : pairProd I f ≠ 0 := by
  rw [pairProd_def]
  apply Finset.prod_ne_zero_iff.mpr
  intro i hi
  apply Finset.prod_ne_zero_iff.mpr
  intro j hj
  exact h i hi j (Finset.mem_filter.mp hj).1 (Finset.mem_filter.mp hj).2

/-- A set with `c` elements has `C(c, 2)` pairs `i < j`: if every term is at
most `m` then `∑_{i<j in I} f i j ≤ C(|I|, 2) · m` (auxiliary; used for the
exponent `∑_{i<j}(j - i)` in the last paragraph of the proof of
`thm:cancelpack`, line 3110). -/
theorem pairSum_le_choose_mul (I : Finset ℕ) (f : ℕ → ℕ → ℕ) (m : ℕ)
    (h : ∀ i ∈ I, ∀ j ∈ I, i < j → f i j ≤ m) :
    pairSum I f ≤ I.card.choose 2 * m := by
  induction I using Finset.induction_on_max with
  | empty => simp
  | insert a s ha ih =>
    have hnot : a ∉ s := fun h => lt_irrefl a (ha a h)
    have h1 : pairSum s f ≤ s.card.choose 2 * m :=
      ih (fun i hi j hj hij =>
        h i (Finset.mem_insert_of_mem hi) j (Finset.mem_insert_of_mem hj) hij)
    have h2 : ∑ i ∈ s, f i a ≤ s.card * m := by
      have := Finset.sum_le_card_nsmul s (fun i => f i a) m
        (fun i hi => h i (Finset.mem_insert_of_mem hi) a (Finset.mem_insert_self a s) (ha i hi))
      simpa using this
    rw [pairSum_insert_max s a ha, Finset.card_insert_of_notMem hnot,
      Nat.choose_succ_succ, Nat.choose_one_right]
    calc pairSum s f + ∑ i ∈ s, f i a ≤ s.card.choose 2 * m + s.card * m :=
          Nat.add_le_add h1 h2
      _ = (s.card + s.card.choose 2) * m := by ring

/-! ### B1. The budget inequality as pure number theory -/

/-- `gcd(x, lcm_{i∈s} g_i)` divides `∏_{i∈s} gcd(g_i, x)` (auxiliary: "pairing
its index with every other index covers all remaining exponents", proof of
`thm:cancelpack`, line 3111). -/
theorem gcd_lcm_dvd_prod_gcd (x : ℕ) (s : Finset ℕ) (g : ℕ → ℕ) :
    Nat.gcd x (s.lcm g) ∣ ∏ i ∈ s, Nat.gcd (g i) x := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert b s hb ih =>
    rw [Finset.lcm_insert, lcm_eq_nat_lcm, Finset.prod_insert hb]
    have h1 : Nat.gcd x (Nat.lcm (g b) (s.lcm g)) ∣ Nat.gcd x (g b * s.lcm g) :=
      Nat.gcd_dvd_gcd_of_dvd_right x (Nat.lcm_dvd_mul _ _)
    have h2 : Nat.gcd x (g b * s.lcm g) ∣ Nat.gcd x (g b) * Nat.gcd x (s.lcm g) :=
      Nat.gcd_mul_right_dvd_mul_gcd _ _ _
    rw [Nat.gcd_comm (g b) x]
    exact (h1.trans h2).trans (mul_dvd_mul (dvd_refl _) ih)

/-- **B1: the general budget divisibility** (the number-theoretic content of
the first inequality of eq:cancelbudget; manuscript line 3111: "For each prime
the largest exponent is covered by the lcm.  Pairing its index with every
other index covers all remaining exponents").  For every finite set `I ⊆ ℕ`
and every `g : ℕ → ℕ`,
`∏_{i∈I} g_i` divides `lcm_{i∈I} g_i · ∏_{i<j in I} gcd(g_i, g_j)`.
No positivity is needed (`0 ∣ 0`). -/
theorem prod_dvd_lcm_mul_pairProd_gcd (I : Finset ℕ) (g : ℕ → ℕ) :
    ∏ i ∈ I, g i ∣ I.lcm g * pairProd I (fun i j => Nat.gcd (g i) (g j)) := by
  induction I using Finset.induction_on_max with
  | empty => simp
  | insert a s ha ih =>
    have hnot : a ∉ s := fun h => lt_irrefl a (ha a h)
    rw [Finset.prod_insert hnot, Finset.lcm_insert, lcm_eq_nat_lcm,
      pairProd_insert_max s a ha]
    have h1 : g a * s.lcm g =
        Nat.lcm (g a) (s.lcm g) * Nat.gcd (g a) (s.lcm g) := by
      rw [mul_comm (Nat.lcm _ _), Nat.gcd_mul_lcm]
    have h2 : Nat.gcd (g a) (s.lcm g) ∣ ∏ i ∈ s, Nat.gcd (g i) (g a) :=
      gcd_lcm_dvd_prod_gcd (g a) s g
    calc g a * ∏ i ∈ s, g i
        ∣ g a * (s.lcm g * pairProd s (fun i j => Nat.gcd (g i) (g j))) :=
          mul_dvd_mul_left _ ih
      _ = Nat.lcm (g a) (s.lcm g) *
            (Nat.gcd (g a) (s.lcm g) * pairProd s (fun i j => Nat.gcd (g i) (g j))) := by
          rw [← mul_assoc, h1, mul_assoc]
      _ ∣ Nat.lcm (g a) (s.lcm g) *
            (pairProd s (fun i j => Nat.gcd (g i) (g j)) * ∏ i ∈ s, Nat.gcd (g i) (g a)) := by
          apply mul_dvd_mul_left
          rw [mul_comm]
          exact mul_dvd_mul_left _ h2

/-- **B1 with divisors**: if `g_i ∣ d_i` for `i ∈ I` then `∏_{i∈I} g_i`
divides `lcm_{i∈I} d_i · ∏_{i<j in I} gcd(g_i, g_j)` (the form used in
eq:cancelbudget with `g_i = G_i`, `d_i = |D_i|`). -/
theorem prod_dvd_lcm_mul_pairProd_gcd_of_dvd (I : Finset ℕ) (g d : ℕ → ℕ)
    (h : ∀ i ∈ I, g i ∣ d i) :
    ∏ i ∈ I, g i ∣ I.lcm d * pairProd I (fun i j => Nat.gcd (g i) (g j)) :=
  (prod_dvd_lcm_mul_pairProd_gcd I g).trans
    (mul_dvd_mul_right (Finset.lcm_mono_fun h) _)

/-- **B1 as an inequality**: if `g_i ∣ d_i` and `d_i ≠ 0` for `i ∈ I` then
`∏_{i∈I} g_i ≤ lcm_{i∈I} d_i · ∏_{i<j in I} gcd(g_i, g_j)`.  The hypothesis
`d_i ≠ 0` cannot be dropped: `I = {0}`, `g_0 = 1`, `d_0 = 0` gives `1 ≤ 0`. -/
theorem prod_le_lcm_mul_pairProd_gcd (I : Finset ℕ) (g d : ℕ → ℕ)
    (h : ∀ i ∈ I, g i ∣ d i) (hd : ∀ i ∈ I, d i ≠ 0) :
    ∏ i ∈ I, g i ≤ I.lcm d * pairProd I (fun i j => Nat.gcd (g i) (g j)) := by
  have hg : ∀ i ∈ I, g i ≠ 0 := by
    intro i hi h0
    have := h i hi
    rw [h0] at this
    exact hd i hi (Nat.eq_zero_of_zero_dvd this)
  have hl : I.lcm d ≠ 0 := Finset.lcm_ne_zero_iff.mpr hd
  have hp : pairProd I (fun i j => Nat.gcd (g i) (g j)) ≠ 0 :=
    pairProd_ne_zero I _ (fun i hi j _ _ h0 => hg i hi (Nat.eq_zero_of_gcd_eq_zero_left h0))
  exact Nat.le_of_dvd (Nat.pos_of_ne_zero (mul_ne_zero hl hp))
    (prod_dvd_lcm_mul_pairProd_gcd_of_dvd I g d h)

/-! ### Representatives of stretches -/

/-- A finite set `I ⊆ ℕ` of window starts is a **set of representatives**
(manuscript line 3092: "Take one representative per stretch joined by these
rotations") for the sequence `a` and the window length `n` if any two of its
elements `i < j` are separated by a mismatch `a_t ≠ a_{t+n}`, `i ≤ t < j`,
i.e. lie in different stretches.  This is exactly the hypothesis `hrep` of
`CarryCalculus.cancelpack`, imposed on every pair of `I`. -/
def IsRepSet (a : ℕ → Bool) (n : ℕ) (I : Finset ℕ) : Prop :=
  ∀ i ∈ I, ∀ j ∈ I, i < j → ∃ t, i ≤ t ∧ t < j ∧ a t ≠ a (t + n)

/-- A subset of a set of representatives is a set of representatives
(auxiliary). -/
theorem IsRepSet.subset {a : ℕ → Bool} {n : ℕ} {I J : Finset ℕ}
    (h : IsRepSet a n I) (hJ : J ⊆ I) : IsRepSet a n J :=
  fun i hi j hj hij => h i (hJ hi) j (hJ hj) hij

/-- Manuscript line 3092: "In particular all indices `i` with
`a_i ≠ a_{i+n}` can be used together, as the last indices of their
stretches." -/
theorem isRepSet_of_mismatch (a : ℕ → Bool) (n : ℕ) (I : Finset ℕ)
    (h : ∀ i ∈ I, a i ≠ a (i + n)) : IsRepSet a n I :=
  fun i hi _ _ hij => ⟨i, le_refl i, hij, h i hi⟩

/-- Two starts `i ≤ j` *not* separated by a mismatch (same stretch) have the
same cancellation, denominator and odd count (manuscript line 3092: "Sliding
one step with `a_i = a_{i+n}` rotates the word and leaves `G_i` unchanged").
Restatement of `CarryCalculus.G_stretch`, `D_stretch`, `oddCount_stretch` in
the indexing of `IsRepSet`: it shows that counting representatives is
counting stretches. -/
theorem stretch_invariants (a : ℕ → Bool) (n i j : ℕ) (hij : i ≤ j)
    (h : ∀ t, i ≤ t → t < j → a t = a (t + n)) :
    G (shift a j) n = G (shift a i) n ∧ D (shift a j) n = D (shift a i) n ∧
      oddCount (shift a j) n = oddCount (shift a i) n := by
  have hs : ∀ t < j - i, shift a i (t + n) = shift a i t := by
    intro t ht
    rw [shift_apply, shift_apply]
    have e : t + n + i = t + i + n := by omega
    rw [e]
    exact (h (t + i) (by omega) (by omega)).symm
  have e : i + (j - i) = j := by omega
  have h1 := G_stretch (shift a i) n (j - i) hs
  have h2 := D_stretch (shift a i) n (j - i) hs
  have h3 := oddCount_stretch (shift a i) n (j - i) hs
  rw [shift_shift, e] at h1 h2 h3
  exact ⟨h1, h2, h3⟩

/-! ### B2. The cancellation budget `eq:cancelbudget` -/

/-- `G(w)` divides `|D|`, as natural numbers (auxiliary; manuscript line 3082). -/
theorem G_dvd_natAbs_D (w : ℕ → Bool) (n : ℕ) : G w n ∣ (D w n).natAbs :=
  Int.gcd_dvd_natAbs_right _ _

/-- The cancellation of the empty word is `0 = gcd(0, 0)` (auxiliary: the
degenerate case `n = 0`, in which `D = 2^0 - 3^0 = 0`). -/
theorem G_zero_length (w : ℕ → Bool) : G w 0 = 0 := by
  simp [G, C, D, oddCount]

/-- `|D| = |2^n - 3^s| < 3^n` (manuscript line 3111: "since `|D_i| < 3^n`").
True for every `n`, including `n = 0`. -/
theorem natAbs_D_lt (w : ℕ → Bool) (n : ℕ) : (D w n).natAbs < 3 ^ n := by
  have hs := oddCount_le_length w n
  have h1 : (3 : ℤ) ^ oddCount w n ≤ 3 ^ n := pow_le_pow_right₀ (by norm_num) hs
  have h2 : (2 : ℤ) ^ n ≤ 3 ^ n := pow_le_pow_left₀ (by norm_num) (by norm_num) n
  have h3 : (0 : ℤ) < 2 ^ n := by positivity
  have h4 : (0 : ℤ) < 3 ^ oddCount w n := by positivity
  have h5 : ((D w n).natAbs : ℤ) < 3 ^ n := by
    unfold D
    rw [Int.natCast_natAbs, abs_lt]
    constructor <;> linarith
  exact_mod_cast h5

/-- **`eq:cancelbudget`, first inequality, as a divisibility** (manuscript
lines 3101–3103 and 3111): for *every* finite set `I` of starts (no
representative or diameter hypothesis, and every `n`),
`∏_{i∈I} G_i` divides `lcm_{i∈I} |D_i| · ∏_{i<j in I} gcd(G_i, G_j)`,
where `G_i = G (shift a i) n` and `D_i = D (shift a i) n = 2^n - 3^{s(w_i)}`.
This is stronger than the manuscript's `≤`. -/
theorem cancelbudget_dvd (a : ℕ → Bool) (n : ℕ) (I : Finset ℕ) :
    ∏ i ∈ I, G (shift a i) n ∣
      I.lcm (fun i => (D (shift a i) n).natAbs) *
        pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) :=
  prod_dvd_lcm_mul_pairProd_gcd_of_dvd I (fun i => G (shift a i) n)
    (fun i => (D (shift a i) n).natAbs) (fun _ _ => G_dvd_natAbs_D _ _)

/-- **`eq:cancelbudget`, first inequality** (manuscript lines 3101–3103):
`∏_{i∈I} G_i ≤ lcm_{i∈I} |D_i| · ∏_{i<j in I} gcd(G_i, G_j)` for every finite
set `I` of starts.  No hypothesis is needed: for `n ≥ 1` all `D_i ≠ 0`, and
for `n = 0` every `G_i` is `0`. -/
theorem cancelbudget_left (a : ℕ → Bool) (n : ℕ) (I : Finset ℕ) :
    ∏ i ∈ I, G (shift a i) n ≤
      I.lcm (fun i => (D (shift a i) n).natAbs) *
        pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rcases I.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
    · simp
    · rw [Finset.prod_eq_zero hi (G_zero_length _)]
      exact Nat.zero_le _
  · exact prod_le_lcm_mul_pairProd_gcd I (fun i => G (shift a i) n)
      (fun i => (D (shift a i) n).natAbs) (fun i _ => G_dvd_natAbs_D _ _)
      (fun i _ => Int.natAbs_ne_zero.mpr (D_ne_zero _ n hn))

/-- **`eq:cancelbudget`, the pairwise factor** (manuscript lines 3103–3104):
for a set `I` of representatives of diameter at most `n`,
`∏_{i<j in I} gcd(G_i, G_j) ≤ 3^{∑_{i<j in I} (j - i)}`.  Product of
`CarryCalculus.cancelpack` over the pairs. -/
theorem pairProd_gcd_le (a : ℕ → Bool) (n : ℕ) (I : Finset ℕ) (hrep : IsRepSet a n I)
    (hdiam : ∀ i ∈ I, ∀ j ∈ I, j - i ≤ n) :
    pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) ≤
      3 ^ pairSum I (fun i j => j - i) := by
  rw [← pairProd_pow]
  apply pairProd_le_pairProd
  intro i hi j hj hij
  exact le_of_lt (cancelpack a n i j (hdiam i hi j hj) (hrep i hi j hj hij))

/-- **`eq:cancelbudget`** (manuscript `thm:cancelpack`, lines 3099–3105), both
inequalities.  For a binary sequence `a`, window length `n`,
`G_i = G (shift a i) n`, `D_i = D (shift a i) n = 2^n - 3^{s(w_i)}`, and a
set `I` of representatives (`IsRepSet a n I`) of diameter at most `n`,
`∏_{i∈I} G_i ≤ lcm_{i∈I} |D_i| · ∏_{i<j in I} gcd(G_i, G_j)
  ≤ lcm_{i∈I} |D_i| · 3^{∑_{i<j in I} (j - i)}`.
No nondegeneracy hypothesis (such as `n ≥ 1`) is needed.  The first inequality
does not use `hrep` or `hdiam` (`cancelbudget_left`, `cancelbudget_dvd`). -/
theorem cancelbudget (a : ℕ → Bool) (n : ℕ) (I : Finset ℕ) (hrep : IsRepSet a n I)
    (hdiam : ∀ i ∈ I, ∀ j ∈ I, j - i ≤ n) :
    ∏ i ∈ I, G (shift a i) n ≤
        I.lcm (fun i => (D (shift a i) n).natAbs) *
          pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) ∧
      I.lcm (fun i => (D (shift a i) n).natAbs) *
          pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) ≤
        I.lcm (fun i => (D (shift a i) n).natAbs) * 3 ^ pairSum I (fun i j => j - i) :=
  ⟨cancelbudget_left a n I, Nat.mul_le_mul_left _ (pairProd_gcd_le a n I hrep hdiam)⟩

/-! ### B3. The counting assertion -/

/-- If `T` has exactly `k ≥ 1` elements and `m ≤ g_i^k` for each of them then
`m ≤ ∏_{i∈T} g_i` (auxiliary; manuscript line 3111: "`k` such representatives
… would give a product at least `3^{2n}`"). -/
theorem le_prod_of_le_pow (T : Finset ℕ) (g : ℕ → ℕ) (m k : ℕ) (hk : k ≠ 0)
    (hcard : T.card = k) (h : ∀ i ∈ T, m ≤ g i ^ k) : m ≤ ∏ i ∈ T, g i := by
  by_contra hlt
  have h1 : (∏ i ∈ T, g i) ^ k < m ^ k := Nat.pow_lt_pow_left (not_le.mp hlt) hk
  have h2 : m ^ k ≤ (∏ i ∈ T, g i) ^ k := by
    calc m ^ k = ∏ _i ∈ T, m := by rw [Finset.prod_const, hcard]
      _ ≤ ∏ i ∈ T, g i ^ k := Finset.prod_le_prod₀ (fun _ _ => Nat.zero_le _) h
      _ = (∏ i ∈ T, g i) ^ k := Finset.prod_pow _ _ _
  exact absurd h1 (not_lt.mpr h2)

/-- **Counting assertion of `thm:cancelpack`, step 1** (manuscript line 3111:
"In a block of `1 + ⌊n / C(k,2)⌋` starts, `k` such representatives of the same
count would give a product at least `3^{2n}`, whereas the bound is strictly
smaller, since `|D_i| < 3^n`").

Fix `k ≥ 1` (the manuscript's `k = ⌈2/θ⌉ ≥ 2`).  Call a start `i` *large*
if `3^{2n} ≤ G_i^k`, i.e. `G_i ≥ 3^{2n/k}`.  In a block
`[i₀, i₀ + b)` of `b = 1 + ⌊n / C(k,2)⌋` consecutive starts, a set `S` of
representatives that all have the same odd count `s` and are all large has
fewer than `k` elements.

Proof as in the manuscript: for `k` such representatives the budget
`eq:cancelbudget` gives `∏ G_i ≤ |2^n - 3^s| · 3^{C(k,2)(b-1)} < 3^n · 3^n`,
because `lcm |D_i| = |2^n - 3^s| < 3^n` and
`∑_{i<j}(j - i) ≤ C(k,2) · ⌊n / C(k,2)⌋ ≤ n`.  The block size and the strict
inequality of the manuscript are correct.  For `k = 1` Lean's convention
`n / 0 = 0` gives `b = 1` and the statement says that no start is large
(`G_i ≤ |D_i| < 3^n ≤ 3^{2n}`).  The hypothesis `k ≥ 1` cannot be dropped:
for `k = 0` the conclusion `|S| < 0` is false (`S = ∅`; also `n = 0`,
`S = {0}`, where every start is large). -/
theorem large_same_count_block (a : ℕ → Bool) (n k i₀ s : ℕ) (hk : 1 ≤ k) (S : Finset ℕ)
    (hrep : IsRepSet a n S)
    (hblock : ∀ i ∈ S, i₀ ≤ i ∧ i < i₀ + (1 + n / k.choose 2))
    (hcount : ∀ i ∈ S, oddCount (shift a i) n = s)
    (hlarge : ∀ i ∈ S, 3 ^ (2 * n) ≤ G (shift a i) n ^ k) :
    S.card < k := by
  by_contra hcon
  obtain ⟨T, hTS, hTcard⟩ := Finset.exists_subset_card_eq (not_lt.mp hcon)
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have hdiam' : ∀ i ∈ T, ∀ j ∈ T, j - i ≤ n / k.choose 2 := by
    intro i hi j hj
    have h1 := hblock i (hTS hi)
    have h2 := hblock j (hTS hj)
    omega
  have hdiam : ∀ i ∈ T, ∀ j ∈ T, j - i ≤ n :=
    fun i hi j hj => (hdiam' i hi j hj).trans (Nat.div_le_self _ _)
  have hbud := cancelbudget a n T (hrep.subset hTS) hdiam
  have hle : ∏ i ∈ T, G (shift a i) n ≤
      T.lcm (fun i => (D (shift a i) n).natAbs) * 3 ^ pairSum T (fun i j => j - i) :=
    hbud.1.trans hbud.2
  -- equal counts: all the denominators coincide
  have hD : ∀ i ∈ T, (D (shift a i) n).natAbs = ((2 : ℤ) ^ n - 3 ^ s).natAbs := by
    intro i hi
    unfold D
    rw [hcount i (hTS hi)]
  obtain ⟨i₁, hi₁⟩ := hTne
  have hlcm : T.lcm (fun i => (D (shift a i) n).natAbs) = ((2 : ℤ) ^ n - 3 ^ s).natAbs := by
    apply Nat.dvd_antisymm
    · exact Finset.lcm_dvd (fun j hj => by rw [hD j hj])
    · have h := Finset.dvd_lcm (f := fun i => (D (shift a i) n).natAbs) hi₁
      simp only [hD i₁ hi₁] at h
      exact h
  have hdlt : ((2 : ℤ) ^ n - 3 ^ s).natAbs < 3 ^ n := by
    rw [← hD i₁ hi₁]
    exact natAbs_D_lt _ _
  -- the exponent: `C(k,2)` pairs, each of width at most `⌊n / C(k,2)⌋`
  have hsum : pairSum T (fun i j => j - i) ≤ n := by
    have h := pairSum_le_choose_mul T (fun i j => j - i) (n / k.choose 2)
      (fun i hi j hj _ => hdiam' i hi j hj)
    rw [hTcard] at h
    exact h.trans (Nat.mul_div_le n _)
  have hlt : ∏ i ∈ T, G (shift a i) n < 3 ^ (2 * n) := by
    rw [hlcm] at hle
    calc ∏ i ∈ T, G (shift a i) n
        ≤ ((2 : ℤ) ^ n - 3 ^ s).natAbs * 3 ^ pairSum T (fun i j => j - i) := hle
      _ ≤ ((2 : ℤ) ^ n - 3 ^ s).natAbs * 3 ^ n :=
          Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) hsum)
      _ < 3 ^ n * 3 ^ n := Nat.mul_lt_mul_of_pos_right hdlt (by positivity)
      _ = 3 ^ (2 * n) := by rw [← pow_add, two_mul]
  have hge := le_prod_of_le_pow T (fun i => G (shift a i) n) (3 ^ (2 * n)) k (by omega)
    hTcard (fun i hi => hlarge i (hTS hi))
  exact absurd hlt (not_lt.mpr hge)

/-- **Counting assertion of `thm:cancelpack`, step 2** (manuscript line 3106
and the end of the proof, line 3111: "Partition the starts into these
blocks").  Fix `k ≥ 1`.  Let `R` be a set of representatives inside a window
`[i₀, i₀ + N)` of `N` successive starts, all large (`3^{2n} ≤ G_i^k`), whose
windows have at most `B` different odd counts.  Then
`|R| ≤ (k - 1) · B · ⌈N / b⌉`, `b = 1 + ⌊n / C(k,2)⌋`,
where the ceiling is written `⌈N / b⌉ = (N + (b - 1)) / b`.
Here `B` only has to bound the number of odd counts of the windows *of `R`*;
the manuscript's `B` (number of odd counts among all `N` starts) is an upper
bound for it, see `cancelpack_count`. -/
theorem large_representatives_card_le (a : ℕ → Bool) (n k i₀ N B : ℕ) (hk : 1 ≤ k)
    (R : Finset ℕ) (hrep : IsRepSet a n R)
    (hwin : ∀ i ∈ R, i₀ ≤ i ∧ i < i₀ + N)
    (hB : (R.image (fun i => oddCount (shift a i) n)).card ≤ B)
    (hlarge : ∀ i ∈ R, 3 ^ (2 * n) ≤ G (shift a i) n ^ k) :
    R.card ≤ (k - 1) * B * ((N + n / k.choose 2) / (1 + n / k.choose 2)) := by
  have hbpos : 0 < 1 + n / k.choose 2 := Nat.add_pos_left Nat.one_pos _
  -- block index and odd count of a start
  let f : ℕ → ℕ × ℕ :=
    fun i => ((i - i₀) / (1 + n / k.choose 2), oddCount (shift a i) n)
  have hfib : ∀ p ∈ R.image f, (R.filter (fun x => f x = p)).card ≤ k - 1 := by
    intro p _
    have hlt : (R.filter (fun x => f x = p)).card < k := by
      apply large_same_count_block a n k (i₀ + p.1 * (1 + n / k.choose 2)) p.2 hk
      · exact hrep.subset (Finset.filter_subset _ _)
      · intro x hx
        obtain ⟨hxR, hfx⟩ := Finset.mem_filter.mp hx
        have h1 := hwin x hxR
        have hq : (x - i₀) / (1 + n / k.choose 2) = p.1 := congrArg Prod.fst hfx
        have h2 := Nat.div_add_mod (x - i₀) (1 + n / k.choose 2)
        have h3 := Nat.mod_lt (x - i₀) hbpos
        rw [hq, Nat.mul_comm] at h2
        constructor <;> omega
      · intro x hx
        exact congrArg Prod.snd (Finset.mem_filter.mp hx).2
      · intro x hx
        exact hlarge x (Finset.mem_filter.mp hx).1
    omega
  have hcard := Finset.card_le_mul_card_image R (k - 1) hfib
  have himg : R.image f ⊆
      Finset.range ((N + n / k.choose 2) / (1 + n / k.choose 2)) ×ˢ
        R.image (fun i => oddCount (shift a i) n) := by
    intro p hp
    obtain ⟨x, hxR, rfl⟩ := Finset.mem_image.mp hp
    rw [Finset.mem_product]
    refine ⟨Finset.mem_range.mpr ?_, Finset.mem_image_of_mem _ hxR⟩
    have h1 := hwin x hxR
    have h2 := Nat.lt_div_mul_add (a := N + n / k.choose 2) hbpos
    change (x - i₀) / (1 + n / k.choose 2) < _
    rw [Nat.div_lt_iff_lt_mul hbpos]
    omega
  have hprod : (R.image f).card ≤ (N + n / k.choose 2) / (1 + n / k.choose 2) * B := by
    calc (R.image f).card
        ≤ (Finset.range ((N + n / k.choose 2) / (1 + n / k.choose 2)) ×ˢ
            R.image (fun i => oddCount (shift a i) n)).card := Finset.card_le_card himg
      _ = (N + n / k.choose 2) / (1 + n / k.choose 2) *
            (R.image (fun i => oddCount (shift a i) n)).card := by
          rw [Finset.card_product, Finset.card_range]
      _ ≤ (N + n / k.choose 2) / (1 + n / k.choose 2) * B := Nat.mul_le_mul_left _ hB
  calc R.card ≤ (k - 1) * (R.image f).card := hcard
    _ ≤ (k - 1) * ((N + n / k.choose 2) / (1 + n / k.choose 2) * B) :=
        Nat.mul_le_mul_left _ hprod
    _ = (k - 1) * B * ((N + n / k.choose 2) / (1 + n / k.choose 2)) := by ring

/-- Number of blocks: `⌈N / b⌉ ≤ 1 + ⌊N c / n⌋` for `b = 1 + ⌊n / c⌋`, `n, c ≥ 1`
(auxiliary arithmetic turning the block count into `1 + O(N/n)`). -/
theorem ceil_block_le (n c N : ℕ) (hn : 0 < n) (hc : 0 < c) :
    (N + n / c) / (1 + n / c) ≤ 1 + N * c / n := by
  have hb : 0 < 1 + n / c := Nat.add_pos_left Nat.one_pos _
  have h1 : (N + n / c) / (1 + n / c) ≤ (N + (1 + n / c)) / (1 + n / c) :=
    Nat.div_le_div_right (by omega)
  rw [Nat.add_div_right _ hb] at h1
  have h2 : N / (1 + n / c) ≤ N * c / n := by
    rw [Nat.le_div_iff_mul_le hn]
    have h3 : n ≤ c * (n / c + 1) := le_of_lt (Nat.lt_mul_div_succ n hc)
    calc N / (1 + n / c) * n ≤ N / (1 + n / c) * (c * (n / c + 1)) :=
          Nat.mul_le_mul_left _ h3
      _ = N / (1 + n / c) * (1 + n / c) * c := by ring
      _ ≤ N * c := Nat.mul_le_mul_right _ (Nat.div_mul_le_self _ _)
  omega

/-- No start is large when `n = 0` (auxiliary: then `G_i = 0`). -/
theorem not_large_zero (w : ℕ → Bool) (k : ℕ) (hk : 1 ≤ k) :
    ¬ 3 ^ (2 * 0) ≤ G w 0 ^ k := by
  rw [G_zero_length, zero_pow (by omega)]
  norm_num

/-- **Counting assertion, explicit form** (manuscript line 3106).  Under the
hypotheses of `large_representatives_card_le`,
`|R| ≤ (k - 1) · B · (1 + ⌊N · C(k,2) / n⌋)`.
Holds for all `n` and `k ≥ 1` (for `n = 0` or `k = 1` there are no large
starts at all). -/
theorem large_representatives_card_le_explicit (a : ℕ → Bool) (n k i₀ N B : ℕ)
    (hk : 1 ≤ k) (R : Finset ℕ) (hrep : IsRepSet a n R)
    (hwin : ∀ i ∈ R, i₀ ≤ i ∧ i < i₀ + N)
    (hB : (R.image (fun i => oddCount (shift a i) n)).card ≤ B)
    (hlarge : ∀ i ∈ R, 3 ^ (2 * n) ≤ G (shift a i) n ^ k) :
    R.card ≤ (k - 1) * B * (1 + N * k.choose 2 / n) := by
  have h := large_representatives_card_le a n k i₀ N B hk R hrep hwin hB hlarge
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · have hR : R = ∅ := by
      apply Finset.eq_empty_of_forall_notMem
      intro i hi
      exact not_large_zero _ k hk (hlarge i hi)
    rw [hR]
    simp
  · rcases Nat.lt_or_ge k 2 with hk2 | hk2
    · have e : k - 1 = 0 := by omega
      rw [e, Nat.zero_mul, Nat.zero_mul] at h
      exact h.trans (Nat.zero_le _)
    · have hc : 0 < k.choose 2 := Nat.choose_pos hk2
      exact h.trans (Nat.mul_le_mul_left _ (ceil_block_le n _ N hn hc))

/-- **Counting assertion, division-free form** (manuscript line 3106:
"the number of representatives with `G_i ≥ 3^{θ n}` is `O_θ(B(1 + N/n))`").
Under the hypotheses of `large_representatives_card_le`,
`|R| · n ≤ (k - 1) · C(k,2) · B · (n + N)`,
i.e. `|R| ≤ K · B · (1 + N/n)` with the explicit constant
`K = (k - 1) · C(k,2)` depending only on `k = ⌈2/θ⌉`. -/
theorem large_representatives_card_mul_le (a : ℕ → Bool) (n k i₀ N B : ℕ)
    (hk : 1 ≤ k) (R : Finset ℕ) (hrep : IsRepSet a n R)
    (hwin : ∀ i ∈ R, i₀ ≤ i ∧ i < i₀ + N)
    (hB : (R.image (fun i => oddCount (shift a i) n)).card ≤ B)
    (hlarge : ∀ i ∈ R, 3 ^ (2 * n) ≤ G (shift a i) n ^ k) :
    R.card * n ≤ (k - 1) * k.choose 2 * B * (n + N) := by
  have h := large_representatives_card_le_explicit a n k i₀ N B hk R hrep hwin hB hlarge
  rcases Nat.lt_or_ge k 2 with hk2 | hk2
  · have e : k - 1 = 0 := by omega
    rw [e, Nat.zero_mul, Nat.zero_mul] at h
    rw [Nat.le_zero.mp h, Nat.zero_mul]
    exact Nat.zero_le _
  · have hc : 1 ≤ k.choose 2 := Nat.choose_pos hk2
    calc R.card * n ≤ (k - 1) * B * (1 + N * k.choose 2 / n) * n :=
          Nat.mul_le_mul_right _ h
      _ = (k - 1) * B * (n + N * k.choose 2 / n * n) := by ring
      _ ≤ (k - 1) * B * (n + N * k.choose 2) :=
          Nat.mul_le_mul_left _ (Nat.add_le_add_left (Nat.div_mul_le_self _ _) _)
      _ ≤ (k - 1) * B * (k.choose 2 * n + N * k.choose 2) :=
          Nat.mul_le_mul_left _ (Nat.add_le_add_right (Nat.le_mul_of_pos_left n hc) _)
      _ = (k - 1) * k.choose 2 * B * (n + N) := by ring

/-- **Counting assertion for the canonical representatives** (manuscript
lines 3092 and 3106).  The mismatch positions `a_i ≠ a_{i+n}` are the last
indices of their stretches; among the `N` successive starts `[i₀, i₀ + N)`,
with `B` the number of different odd counts of these `N` windows, the number
`L` of large mismatch positions (`3^{2n} ≤ G_i^k`, `k ≥ 1`) satisfies
`L · n ≤ (k - 1) · C(k,2) · B · (n + N)`. -/
theorem large_mismatch_card_mul_le (a : ℕ → Bool) (n k i₀ N : ℕ) (hk : 1 ≤ k) :
    ((Finset.Ico i₀ (i₀ + N)).filter
        (fun i => a i ≠ a (i + n) ∧ 3 ^ (2 * n) ≤ G (shift a i) n ^ k)).card * n ≤
      (k - 1) * k.choose 2 *
        ((Finset.Ico i₀ (i₀ + N)).image (fun i => oddCount (shift a i) n)).card *
          (n + N) := by
  apply large_representatives_card_mul_le a n k i₀ N _ hk
  · exact isRepSet_of_mismatch a n _ (fun i hi => (Finset.mem_filter.mp hi).2.1)
  · exact fun i hi => Finset.mem_Ico.mp (Finset.mem_filter.mp hi).1
  · exact Finset.card_le_card (Finset.image_subset_image (Finset.filter_subset _ _))
  · exact fun i hi => (Finset.mem_filter.mp hi).2.2

/-! ### The counting assertion with the manuscript's threshold `3^{θ n}` -/

/-- The manuscript's largeness `G_i ≥ 3^{θ n}` (real `θ > 0`) implies the
integer largeness `3^{2n} ≤ G_i^k` for `k = ⌈2/θ⌉` (manuscript line 3111:
"Set `k = ⌈2/θ⌉`"), since `k θ ≥ 2`. -/
theorem large_of_theta (θ : ℝ) (hθ : 0 < θ) (g n : ℕ) (h : (3 : ℝ) ^ (θ * n) ≤ g) :
    3 ^ (2 * n) ≤ g ^ ⌈2 / θ⌉₊ := by
  have hk : 2 / θ ≤ (⌈2 / θ⌉₊ : ℝ) := Nat.le_ceil _
  rw [div_le_iff₀ hθ] at hk
  have h3 : (0 : ℝ) ≤ 3 ^ (θ * n) := by positivity
  have h1 : ((3 : ℝ) ^ (θ * n)) ^ ⌈2 / θ⌉₊ ≤ (g : ℝ) ^ ⌈2 / θ⌉₊ :=
    pow_le_pow_left₀ h3 h _
  have h2 : (3 : ℝ) ^ ((2 * n : ℕ) : ℝ) ≤ ((3 : ℝ) ^ (θ * n)) ^ ⌈2 / θ⌉₊ := by
    rw [← Real.rpow_natCast ((3 : ℝ) ^ (θ * n)), ← Real.rpow_mul (by norm_num)]
    apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
    push_cast
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    nlinarith [mul_le_mul_of_nonneg_right hk hn]
  rw [Real.rpow_natCast] at h2
  have h4 : (3 : ℝ) ^ (2 * n) ≤ (g : ℝ) ^ ⌈2 / θ⌉₊ := h2.trans h1
  exact_mod_cast h4

/-- **Counting assertion of `thm:cancelpack`** (manuscript line 3106:
"among `N` successive starts with `B` different odd counts, the number of
representatives with `G_i ≥ 3^{θ n}` is `O_θ(B(1 + N/n))` for fixed `θ > 0`"),
division-free form.  For real `θ > 0`, `k = ⌈2/θ⌉`, a set `R` of
representatives among the `N` successive starts `[i₀, i₀ + N)`, all with
`G_i ≥ 3^{θ n}`, and `B` the number of different odd counts `s(w_i)` of the
`N` windows,
`|R| · n ≤ (k - 1) · C(k,2) · B · (n + N)`.
The manuscript's reduction to `θ ≤ 1` is not needed. -/
theorem cancelpack_count (a : ℕ → Bool) (n i₀ N : ℕ) (θ : ℝ) (hθ : 0 < θ) (R : Finset ℕ)
    (hrep : IsRepSet a n R) (hwin : ∀ i ∈ R, i₀ ≤ i ∧ i < i₀ + N)
    (hlarge : ∀ i ∈ R, (3 : ℝ) ^ (θ * n) ≤ G (shift a i) n) :
    R.card * n ≤ (⌈2 / θ⌉₊ - 1) * (⌈2 / θ⌉₊).choose 2 *
      ((Finset.Ico i₀ (i₀ + N)).image (fun i => oddCount (shift a i) n)).card *
        (n + N) := by
  have hk : 1 ≤ ⌈2 / θ⌉₊ := Nat.ceil_pos.mpr (div_pos two_pos hθ)
  apply large_representatives_card_mul_le a n ⌈2 / θ⌉₊ i₀ N _ hk R hrep hwin
  · exact Finset.card_le_card
      (Finset.image_subset_image (fun i hi => Finset.mem_Ico.mpr (hwin i hi)))
  · exact fun i hi => large_of_theta θ hθ _ n (hlarge i hi)

/-- **Counting assertion of `thm:cancelpack`, in the manuscript's form**
(line 3106): with the notation of `cancelpack_count`,
`|R| ≤ K_θ · B · (1 + N/n)`, `K_θ = (⌈2/θ⌉ - 1) · C(⌈2/θ⌉, 2)`,
an explicit version of `O_θ(B(1 + N/n))`: the constant depends on `θ` only.
(For `n = 0` Lean reads `N/n` as `0`; then `R` is empty.) -/
theorem cancelpack_count_real (a : ℕ → Bool) (n i₀ N : ℕ) (θ : ℝ) (hθ : 0 < θ)
    (R : Finset ℕ) (hrep : IsRepSet a n R) (hwin : ∀ i ∈ R, i₀ ≤ i ∧ i < i₀ + N)
    (hlarge : ∀ i ∈ R, (3 : ℝ) ^ (θ * n) ≤ G (shift a i) n) :
    (R.card : ℝ) ≤ (((⌈2 / θ⌉₊ - 1) * (⌈2 / θ⌉₊).choose 2 : ℕ) : ℝ) *
      (((Finset.Ico i₀ (i₀ + N)).image (fun i => oddCount (shift a i) n)).card : ℝ) *
        (1 + (N : ℝ) / n) := by
  have h := cancelpack_count a n i₀ N θ hθ R hrep hwin hlarge
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · have hR : R = ∅ := by
      apply Finset.eq_empty_of_forall_notMem
      intro i hi
      have h0 := hlarge i hi
      rw [G_zero_length] at h0
      norm_num at h0
    rw [hR]
    simp only [Finset.card_empty, Nat.cast_zero]
    positivity
  · have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
    have h' : (R.card : ℝ) * n ≤ (((⌈2 / θ⌉₊ - 1) * (⌈2 / θ⌉₊).choose 2 : ℕ) : ℝ) *
        (((Finset.Ico i₀ (i₀ + N)).image (fun i => oddCount (shift a i) n)).card : ℝ) *
          ((n : ℝ) + N) := by
      exact_mod_cast h
    have e : (1 : ℝ) + (N : ℝ) / n = ((n : ℝ) + N) / n := by
      field_simp
    rw [e, ← mul_div_assoc, le_div_iff₀ hn']
    exact h'

/-! ### B4. The three assertions of `thm:cancelpack` together -/

/-- The denominator of the window `w_i` is `D_i = 2^n - 3^{s(w_i)}`
(manuscript line 3099), by definition of `ResonantClosure.D`. -/
theorem D_shift_eq (a : ℕ → Bool) (n i : ℕ) :
    D (shift a i) n = 2 ^ n - 3 ^ oddCount (shift a i) n := rfl

/-- **`thm:cancelpack`** (manuscript lines 3094–3107), all three assertions,
for a binary sequence `a : ℕ → Bool` and a window length `n`, with
`w_i = a_i … a_{i+n-1}` (`shift a i` read to length `n`),
`G_i = G (shift a i) n`, `D_i = D (shift a i) n = 2^n - 3^{s(w_i)}`
(`D_shift_eq`), `s(w_i) = oddCount (shift a i) n`.

1. For representatives `i < j` (a mismatch `a_t ≠ a_{t+n}`, `i ≤ t < j`,
   intervenes) with `r = j - i ≤ n`: `gcd(G_i, G_j) < 3^r`.
   (`CarryCalculus.cancelpack`.)
2. For any set `I` of representatives (`IsRepSet a n I`) of diameter at most
   `n`: `∏_{i∈I} G_i ≤ lcm_{i∈I}|D_i| · ∏_{i<j in I} gcd(G_i, G_j)
   ≤ lcm_{i∈I}|D_i| · 3^{∑_{i<j in I}(j - i)}` (`eq:cancelbudget`), where
   `∏_{i<j in I}` is `pairProd I` and `∑_{i<j in I}` is `pairSum I`.
3. For fixed `θ > 0`: among the `N` successive starts `[i₀, i₀ + N)`, whose
   windows have `B` different odd counts, a set `R` of representatives with
   `G_i ≥ 3^{θ n}` has `|R| ≤ K_θ · B · (1 + N/n)` with
   `K_θ = (⌈2/θ⌉ - 1) · C(⌈2/θ⌉, 2)`; this is the manuscript's
   `O_θ(B(1 + N/n))` with an explicit constant.

No hypothesis beyond the manuscript's is used (in particular `n ≥ 1` is not
needed; for `n = 0` Lean's `N / 0 = 0` makes 3 the statement `|R| ≤ K_θ B`,
and in fact `R = ∅`). -/
theorem cancelpack_full (a : ℕ → Bool) (n : ℕ) :
    (∀ i j : ℕ, j - i ≤ n → (∃ t, i ≤ t ∧ t < j ∧ a t ≠ a (t + n)) →
        Nat.gcd (G (shift a i) n) (G (shift a j) n) < 3 ^ (j - i)) ∧
    (∀ I : Finset ℕ, IsRepSet a n I → (∀ i ∈ I, ∀ j ∈ I, j - i ≤ n) →
        ∏ i ∈ I, G (shift a i) n ≤
            I.lcm (fun i => (D (shift a i) n).natAbs) *
              pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) ∧
          I.lcm (fun i => (D (shift a i) n).natAbs) *
              pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) ≤
            I.lcm (fun i => (D (shift a i) n).natAbs) *
              3 ^ pairSum I (fun i j => j - i)) ∧
    (∀ θ : ℝ, 0 < θ → ∀ (i₀ N : ℕ) (R : Finset ℕ), IsRepSet a n R →
        (∀ i ∈ R, i₀ ≤ i ∧ i < i₀ + N) →
        (∀ i ∈ R, (3 : ℝ) ^ (θ * n) ≤ G (shift a i) n) →
        (R.card : ℝ) ≤ (((⌈2 / θ⌉₊ - 1) * (⌈2 / θ⌉₊).choose 2 : ℕ) : ℝ) *
          (((Finset.Ico i₀ (i₀ + N)).image
              (fun i => oddCount (shift a i) n)).card : ℝ) *
            (1 + (N : ℝ) / n)) :=
  ⟨fun i j hr hrep => cancelpack a n i j hr hrep,
    fun I hrep hdiam => cancelbudget a n I hrep hdiam,
    fun θ hθ i₀ N R hrep hwin hlarge =>
      cancelpack_count_real a n i₀ N θ hθ R hrep hwin hlarge⟩

/-! ### Concrete instances -/

/-- **`eq:cancelbudget` can be an equality in its first inequality.**  In the
sequence `110…` with `n = 2` the starts `0, 1` are representatives
(`a_0 ≠ a_2`), the windows are `11` (`G = |D| = 5`) and `10` (`G = |D| = 1`),
and `∏ G_i = 5 = lcm |D_i| · ∏_{i<j} gcd(G_i, G_j)`, while the last member of
`eq:cancelbudget` is `5 · 3^1`.  (Sanity check of the encoding; no manuscript
counterpart.) -/
theorem cancelbudget_sharp_example :
    IsRepSet (ofList [true, true, false]) 2 {0, 1} ∧
      ∏ i ∈ ({0, 1} : Finset ℕ), G (shift (ofList [true, true, false]) i) 2 = 5 ∧
      ({0, 1} : Finset ℕ).lcm
          (fun i => (D (shift (ofList [true, true, false]) i) 2).natAbs) *
        pairProd {0, 1} (fun i j => Nat.gcd (G (shift (ofList [true, true, false]) i) 2)
          (G (shift (ofList [true, true, false]) j) 2)) = 5 ∧
      3 ^ pairSum ({0, 1} : Finset ℕ) (fun i j => j - i) = 3 :=
  ⟨isRepSet_of_mismatch _ _ _ (by decide), by decide⟩

/-- **`eq:cancelbudget` on the manuscript's example** (line 3109:
"`011000110` has width-six cancellations `5, 1, 1, 5`").  The starts `0, 3`
are representatives at distance three with `G_0 = G_3 = 5`, `|D_0| = |D_3| =
55`: the three members of `eq:cancelbudget` are `25 ≤ 55 · 5 ≤ 55 · 3^3`. -/
theorem cancelbudget_example :
    IsRepSet (ofList [false, true, true, false, false, false, true, true, false]) 6 {0, 3} ∧
      ∏ i ∈ ({0, 3} : Finset ℕ),
          G (shift (ofList [false, true, true, false, false, false, true, true, false]) i) 6
        = 25 ∧
      ({0, 3} : Finset ℕ).lcm (fun i => (D (shift
          (ofList [false, true, true, false, false, false, true, true, false]) i) 6).natAbs)
        = 55 ∧
      pairProd {0, 3} (fun i j => Nat.gcd
          (G (shift (ofList [false, true, true, false, false, false, true, true, false]) i) 6)
          (G (shift (ofList [false, true, true, false, false, false, true, true, false]) j) 6))
        = 5 ∧
      pairSum ({0, 3} : Finset ℕ) (fun i j => j - i) = 3 := by
  refine ⟨?_, by decide⟩
  intro i hi j hj hij
  simp only [Finset.mem_insert, Finset.mem_singleton] at hi hj
  rcases hi with rfl | rfl <;> rcases hj with rfl | rfl
  · omega
  · exact ⟨0, le_refl 0, by norm_num, by decide⟩
  · omega
  · omega

/-- **The largeness hypothesis of the counting assertion is satisfiable**: the
window `11` (`n = 2`, `G = 5`) is large for `k = 3`, `3^{2n} = 81 ≤ 125 = G^3`.
(For `k = 1, 2` no start is ever large, since `G_i ≤ |D_i| < 3^n` for `n ≥ 1`
and `G_i = 0` for `n = 0`.) -/
theorem large_example : 3 ^ (2 * 2) ≤ G (ofList [true, true]) 2 ^ 3 := by
  decide

end CancelBudget
end ColoredCarry
