import ColoredCarry.GapCarry
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

/-!
# Dominant primes give full multiplicative rank (`thm:dominantprime`)

Formalization of Theorem `thm:dominantprime` of
`paper/colored_carry_geometry.tex` (lines 3006–3018) and of the counting
remark that follows it.

For positive integers `z_i` indexed by a finite type, suppose
`z_i > ∏_{j ≠ i} gcd(z_i, z_j)` for every `i`. Then

* each position has a prime `q_i` with `v_{q_i}(z_i) > ∑_{j ≠ i} v_{q_i}(z_j)`
  (`exists_dominant_prime`);
* these primes are different (`dominant_prime_injective`);
* the list has full multiplicative rank, in both forms of the manuscript's
  definition (line 2996): the columns `(v_p(z_i))_p` of the valuation matrix
  are linearly independent over `ℚ` (`valuation_columns_linearIndependent`),
  and the only integral relation `∏ z_i^{e_i} = 1` is the trivial one
  (`full_multiplicative_rank`).

For a window of `L` consecutive gaps `z_i = 2 x_i + Q` of the shortened map
with odd `Q > 0`, the hypothesis holds as soon as every gap of the window
exceeds `Q^{L-1} 3^{L(L-1)/2}` (`window_dominant_of_large`), and among the
windows inside `n` distinct positive states at most `L Q^{L-1} 3^{L(L-1)/2}`
fail that size condition (`small_windows_card_le`). The example
`(125, 63, 95)` of the manuscript is `example_125_63_95`.

The manuscript's sentence "full column rank means that the only integral
relation is the trivial one" is not itself proved as an equivalence here;
both forms are proved separately under the hypothesis of the theorem. The
product in the relation is taken in `ℚ` with integer exponents. Valuations
are `Nat.factorization`. The asymptotic remark after the theorem (the bound
is `o(n)` for `L = ⌊c √(log n)⌋`) is not formalized.
-/

namespace ColoredCarry.DominantPrime
open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [Fintype ι] in
/-- Truncating every summand preserves the truncated lower bound. -/
private theorem min_sum_le (a : ℕ) (S : Finset ι) (b : ι → ℕ) :
    min a (∑ j ∈ S, b j) ≤ ∑ j ∈ S, min a (b j) := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert j S hj ih =>
    rw [sum_insert hj, sum_insert hj]
    omega

/-- **`thm:dominantprime`, first assertion**: if `z_i` exceeds the product of
its gcds with the other entries, some prime `p` has
`v_p(z_i) > ∑_{j ≠ i} v_p(z_j)`. -/
theorem exists_dominant_prime (z : ι → ℕ) (hz : ∀ i, 0 < z i) (i : ι)
    (h : ∏ j ∈ univ.erase i, Nat.gcd (z i) (z j) < z i) :
    ∃ p : ℕ, p.Prime ∧
      ∑ j ∈ univ.erase i, (z j).factorization p < (z i).factorization p := by
  by_contra hne
  have hgcd : ∀ j, Nat.gcd (z i) (z j) ≠ 0 := fun j =>
    (Nat.gcd_pos_of_pos_left _ (hz i)).ne'
  have hall : ∀ p : ℕ, (z i).factorization p ≤
      ∑ j ∈ univ.erase i, (Nat.gcd (z i) (z j)).factorization p := by
    intro p
    by_cases hp : p.Prime
    · have h1 : (z i).factorization p ≤ ∑ j ∈ univ.erase i, (z j).factorization p := by
        by_contra hlt
        exact hne ⟨p, hp, not_le.mp hlt⟩
      calc (z i).factorization p
          = min ((z i).factorization p) (∑ j ∈ univ.erase i, (z j).factorization p) :=
            (min_eq_left h1).symm
        _ ≤ ∑ j ∈ univ.erase i, min ((z i).factorization p) ((z j).factorization p) :=
            min_sum_le _ _ _
        _ = ∑ j ∈ univ.erase i, (Nat.gcd (z i) (z j)).factorization p := by
            refine sum_congr rfl fun j _ => ?_
            rw [Nat.factorization_gcd (hz i).ne' (hz j).ne', Finsupp.inf_apply]
    · rw [Nat.factorization_eq_zero_of_not_prime _ hp]
      exact Nat.zero_le _
  have hprod_ne : ∏ j ∈ univ.erase i, Nat.gcd (z i) (z j) ≠ 0 :=
    prod_ne_zero_iff.mpr fun j _ => hgcd j
  have hdvd : z i ∣ ∏ j ∈ univ.erase i, Nat.gcd (z i) (z j) := by
    rw [← Nat.factorization_le_iff_dvd (hz i).ne' hprod_ne]
    intro p
    rw [Nat.factorization_prod_apply (fun j _ => hgcd j)]
    exact hall p
  exact absurd (Nat.le_of_dvd (Nat.pos_of_ne_zero hprod_ne) hdvd) (not_le.mpr h)

/-- **`thm:dominantprime`, "a different prime"**: primes that dominate at two
different positions are different. -/
theorem dominant_prime_injective (z : ι → ℕ) (q : ι → ℕ)
    (hq : ∀ i, ∑ j ∈ univ.erase i, (z j).factorization (q i) < (z i).factorization (q i)) :
    Function.Injective q := by
  intro i k hik
  by_contra hne
  have h1 := hq i
  have h2 := hq k
  rw [hik] at h1
  have a1 : (z k).factorization (q k) ≤ ∑ j ∈ univ.erase i, (z j).factorization (q k) :=
    single_le_sum (f := fun j => (z j).factorization (q k)) (fun _ _ => Nat.zero_le _)
      (mem_erase.mpr ⟨Ne.symm hne, mem_univ _⟩)
  have a2 : (z i).factorization (q k) ≤ ∑ j ∈ univ.erase k, (z j).factorization (q k) :=
    single_le_sum (f := fun j => (z j).factorization (q k)) (fun _ _ => Nat.zero_le _)
      (mem_erase.mpr ⟨hne, mem_univ _⟩)
  omega

/-- A nonnegative integer matrix that is strictly diagonally dominant along
its rows has trivial kernel (proof of `thm:dominantprime`: "any nonzero
relation fails in a row corresponding to a coefficient of maximal absolute
value"). -/
theorem diag_dominant_trivial {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v : ι → ι → R) (hnn : ∀ k i, 0 ≤ v k i)
    (hdom : ∀ k, ∑ j ∈ univ.erase k, v k j < v k k) (e : ι → R)
    (hrel : ∀ k, ∑ i, e i * v k i = 0) : e = 0 := by
  by_contra hne
  have hex : ∃ i, e i ≠ 0 := by
    by_contra h
    exact hne (funext fun i => by
      by_contra hi
      exact h ⟨i, hi⟩)
  obtain ⟨i0, hi0⟩ := hex
  obtain ⟨k, -, hk⟩ := exists_max_image univ (fun i => |e i|) ⟨i0, mem_univ _⟩
  have hkpos : 0 < |e k| := lt_of_lt_of_le (abs_pos.mpr hi0) (hk i0 (mem_univ _))
  have hsplit := hrel k
  rw [← add_sum_erase univ _ (mem_univ k)] at hsplit
  have hneg : e k * v k k = -∑ j ∈ univ.erase k, e j * v k j :=
    eq_neg_of_add_eq_zero_left hsplit
  have h1 : |e k| * v k k = |∑ j ∈ univ.erase k, e j * v k j| := by
    rw [← abs_neg (∑ j ∈ univ.erase k, e j * v k j), ← hneg, abs_mul,
      abs_of_nonneg (hnn k k)]
  have h2 : |∑ j ∈ univ.erase k, e j * v k j| ≤ |e k| * ∑ j ∈ univ.erase k, v k j := by
    rw [mul_sum]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun j _ => ?_)
    rw [abs_mul, abs_of_nonneg (hnn k j)]
    exact mul_le_mul_of_nonneg_right (hk j (mem_univ _)) (hnn k j)
  have h3 : |e k| * v k k ≤ |e k| * ∑ j ∈ univ.erase k, v k j := h1 ▸ h2
  exact absurd (hdom k) (not_lt.mpr (le_of_mul_le_mul_left h3 hkpos))

omit [Fintype ι] in
/-- Valuation of a finite product of integer powers of positive integers. -/
private theorem padicValRat_prod_zpow (p : ℕ) [Fact p.Prime] (z : ι → ℕ)
    (hz : ∀ i, 0 < z i) (e : ι → ℤ) (S : Finset ι) :
    padicValRat p (∏ i ∈ S, (z i : ℚ) ^ (e i)) =
      ∑ i ∈ S, e i * (padicValNat p (z i) : ℤ) := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert j S hj ih =>
    have hzq : ∀ i, (z i : ℚ) ^ (e i) ≠ 0 := fun i =>
      zpow_ne_zero _ (Nat.cast_ne_zero.mpr (hz i).ne')
    rw [prod_insert hj, sum_insert hj,
      padicValRat.mul (hzq j) (prod_ne_zero_iff.mpr fun i _ => hzq i), ih,
      padicValRat.zpow, padicValRat.of_nat]

/-- **`thm:dominantprime`, "full multiplicative rank"**: under the hypothesis
`z_i > ∏_{j ≠ i} gcd(z_i, z_j)` for every `i`, the only integral relation
`∏ z_i^{e_i} = 1` is the trivial one. -/
theorem full_multiplicative_rank (z : ι → ℕ) (hz : ∀ i, 0 < z i)
    (h : ∀ i, ∏ j ∈ univ.erase i, Nat.gcd (z i) (z j) < z i)
    (e : ι → ℤ) (hrel : ∏ i, (z i : ℚ) ^ (e i) = 1) : e = 0 := by
  choose q hqp hq using fun i => exists_dominant_prime z hz i (h i)
  apply diag_dominant_trivial (fun k i => ((z i).factorization (q k) : ℤ))
  · intro k i
    exact Int.natCast_nonneg _
  · intro k
    exact_mod_cast hq k
  · intro k
    have : Fact (q k).Prime := ⟨hqp k⟩
    have hval := padicValRat_prod_zpow (q k) z hz e univ
    rw [hrel, padicValRat.one] at hval
    rw [hval]
    refine sum_congr rfl fun i _ => ?_
    rw [Nat.factorization_def _ (hqp k)]

/-- **`thm:dominantprime`, "full multiplicative rank" as a matrix rank**: the
columns `(v_p(z_i))_p` of the valuation matrix (rows indexed by all natural
numbers `p`; the rows at non-primes are zero) are linearly independent over
`ℚ`, so the matrix has full column rank. -/
theorem valuation_columns_linearIndependent (z : ι → ℕ) (hz : ∀ i, 0 < z i)
    (h : ∀ i, ∏ j ∈ univ.erase i, Nat.gcd (z i) (z j) < z i) :
    LinearIndependent ℚ (fun i : ι => fun p : ℕ => ((z i).factorization p : ℚ)) := by
  choose q hqp hq using fun i => exists_dominant_prime z hz i (h i)
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have h0 : g = 0 := by
    apply diag_dominant_trivial (fun k i => ((z i).factorization (q k) : ℚ))
    · intro k i
      exact Nat.cast_nonneg _
    · intro k
      exact_mod_cast hq k
    · intro k
      have hk := congrFun hg (q k)
      simpa [Finset.sum_apply, smul_eq_mul] using hk
  intro i
  rw [h0]
  rfl

/-- The three assertions of `thm:dominantprime` together. -/
theorem dominant_prime_theorem (z : ι → ℕ) (hz : ∀ i, 0 < z i)
    (h : ∀ i, ∏ j ∈ univ.erase i, Nat.gcd (z i) (z j) < z i) :
    (∃ q : ι → ℕ, Function.Injective q ∧ ∀ i, (q i).Prime ∧
        ∑ j ∈ univ.erase i, (z j).factorization (q i) < (z i).factorization (q i)) ∧
      LinearIndependent ℚ (fun i : ι => fun p : ℕ => ((z i).factorization p : ℚ)) ∧
      ∀ e : ι → ℤ, ∏ i, (z i : ℚ) ^ (e i) = 1 → e = 0 := by
  refine ⟨?_, valuation_columns_linearIndependent z hz h, full_multiplicative_rank z hz h⟩
  choose q hqp hq using fun i => exists_dominant_prime z hz i (h i)
  exact ⟨q, dominant_prime_injective z q hq, fun i => ⟨hqp i, hq i⟩⟩

/-! ## Windows of gaps of the shortened map -/

/-- The gcd of two different gaps is at most `Q 3^{|i-j|}` (from
`eq:gapcarry`). -/
theorem gcd_mark_le (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) {i j : ℕ} (hij : i ≠ j) :
    Nat.gcd (PrimeCuts.mark q x i) (PrimeCuts.mark q x j) ≤ q.toNat * 3 ^ ((i - j) + (j - i)) := by
  rcases Nat.lt_or_gt_of_ne hij with hlt | hgt
  · have h := PrimeCuts.common_bound q x hq hpos i j _ hlt
      (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)
    have e : (i - j) + (j - i) = j - i := by omega
    rw [e]
    exact h.trans (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
  · have h := PrimeCuts.common_bound q x hq hpos j i _ hgt
      (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_left _ _)
    have e : (i - j) + (j - i) = i - j := by omega
    rw [e]
    exact h.trans (Nat.mul_le_mul_left _ (Nat.sub_le _ _))

/-- `∑_{j ≠ i} |i - j| ≤ L (L - 1) / 2` for indices of a window of length `L`
(manuscript line 3016). -/
theorem sum_dist_le (L : ℕ) (i : Fin L) :
    ∑ j ∈ univ.erase i, (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ))) ≤ L * (L - 1) / 2 := by
  -- charge `j > i` to `j` and `j < i` to `i - j`: an injection into `1, …, L - 1`
  let φ : Fin L → ℕ := fun j => if (i : ℕ) < (j : ℕ) then (j : ℕ) else (i : ℕ) - (j : ℕ)
  have hle : ∀ j ∈ univ.erase i, (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ))) ≤ φ j := by
    intro j _
    simp only [φ]
    split_ifs <;> omega
  have hinj : Set.InjOn φ (univ.erase i : Finset (Fin L)) := by
    intro j hj k hk hjk
    have hj' : j ≠ i := (mem_erase.mp hj).1
    have hk' : k ≠ i := (mem_erase.mp hk).1
    have hji : (j : ℕ) ≠ (i : ℕ) := fun h => hj' (Fin.ext h)
    have hki : (k : ℕ) ≠ (i : ℕ) := fun h => hk' (Fin.ext h)
    simp only [φ] at hjk
    apply Fin.ext
    split_ifs at hjk <;> omega
  have himg : (univ.erase i).image φ ⊆ range L := by
    intro m hm
    obtain ⟨j, -, rfl⟩ := mem_image.mp hm
    simp only [φ, mem_range]
    have := j.isLt
    have := i.isLt
    split_ifs <;> omega
  calc ∑ j ∈ univ.erase i, (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ)))
      ≤ ∑ j ∈ univ.erase i, φ j := sum_le_sum hle
    _ = ∑ m ∈ (univ.erase i).image φ, m := (sum_image (f := fun m => m) hinj).symm
    _ ≤ ∑ m ∈ range L, m := sum_le_sum_of_subset himg
    _ = L * (L - 1) / 2 := Finset.sum_range_id L

/-- **`thm:dominantprime`, sufficient condition**: in a window of `L`
consecutive gaps `z_{a+i} = |2 x_{a+i} + Q|` of the shortened map with odd
`Q > 0`, if every gap exceeds `Q^{L-1} 3^{L(L-1)/2}` then
`z_i > ∏_{j ≠ i} gcd(z_i, z_j)` for every position of the window. -/
theorem window_dominant_of_large (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (a L : ℕ)
    (hbig : ∀ i : Fin L, q.toNat ^ (L - 1) * 3 ^ (L * (L - 1) / 2) < PrimeCuts.mark q x (a + i))
    (i : Fin L) :
    ∏ j ∈ univ.erase i,
        Nat.gcd (PrimeCuts.mark q x (a + i)) (PrimeCuts.mark q x (a + j)) <
      PrimeCuts.mark q x (a + i) := by
  have hq1 : 1 ≤ q.toNat := by omega
  have hcard : (univ.erase i : Finset (Fin L)).card = L - 1 := by
    rw [card_erase_of_mem (mem_univ i), card_univ, Fintype.card_fin]
  have hstep : ∀ j ∈ univ.erase i,
      Nat.gcd (PrimeCuts.mark q x (a + i)) (PrimeCuts.mark q x (a + j)) ≤
        q.toNat * 3 ^ (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ))) := by
    intro j hj
    have hji : (j : ℕ) ≠ (i : ℕ) := fun h => (mem_erase.mp hj).1 (Fin.ext h)
    have h := gcd_mark_le q x hq hpos (i := a + i) (j := a + j) (by omega)
    have e : (a + (i : ℕ) - (a + (j : ℕ))) + (a + (j : ℕ) - (a + (i : ℕ))) =
        ((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ)) := by omega
    rw [e] at h
    exact h
  calc ∏ j ∈ univ.erase i,
        Nat.gcd (PrimeCuts.mark q x (a + i)) (PrimeCuts.mark q x (a + j))
      ≤ ∏ j ∈ univ.erase i, q.toNat * 3 ^ (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ))) :=
        prod_le_prod hstep
    _ = q.toNat ^ (L - 1) *
          3 ^ (∑ j ∈ univ.erase i, (((i : ℕ) - (j : ℕ)) + ((j : ℕ) - (i : ℕ)))) := by
        rw [prod_mul_distrib, prod_const, hcard, prod_pow_eq_pow_sum]
    _ ≤ q.toNat ^ (L - 1) * 3 ^ (L * (L - 1) / 2) :=
        Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) (sum_dist_le L i))
    _ < PrimeCuts.mark q x (a + i) := hbig i

/-- Full multiplicative rank of a window of large gaps (the sufficient
condition combined with `thm:dominantprime`). -/
theorem window_full_rank_of_large (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (a L : ℕ)
    (hbig : ∀ i : Fin L, q.toNat ^ (L - 1) * 3 ^ (L * (L - 1) / 2) < PrimeCuts.mark q x (a + i))
    (e : Fin L → ℤ) (hrel : ∏ i : Fin L, (PrimeCuts.mark q x (a + i) : ℚ) ^ (e i) = 1) :
    e = 0 := by
  apply full_multiplicative_rank (fun i : Fin L => PrimeCuts.mark q x (a + i)) _ _ e hrel
  · intro i
    exact lt_of_le_of_lt (Nat.zero_le _) (hbig i)
  · intro i
    exact window_dominant_of_large q x hq hpos a L hbig i

/-! ## Counting the windows that fail the size condition -/

/-- The size threshold `Q^{L-1} 3^{L(L-1)/2}` of the sufficient condition. -/
def threshold (q : ℤ) (L : ℕ) : ℕ := q.toNat ^ (L - 1) * 3 ^ (L * (L - 1) / 2)

/-- A gap is odd, hence positive as a natural number. -/
theorem mark_pos (q x : ℤ) (hq : q % 2 = 1) (m : ℕ) : 0 < PrimeCuts.mark q x m := by
  unfold PrimeCuts.mark PrimeCuts.gap
  omega

/-- Distinct positive states have distinct gaps. -/
theorem mark_injOn_of_pos (q x : ℤ) (hpos : 0 < q) (n : ℕ)
    (hx : ∀ m < n, 0 < scalarOrbit q x m)
    (hinj : ∀ m < n, ∀ k < n, scalarOrbit q x m = scalarOrbit q x k → m = k) :
    ∀ m < n, ∀ k < n, PrimeCuts.mark q x m = PrimeCuts.mark q x k → m = k := by
  intro m hm k hk hmk
  apply hinj m hm k hk
  have h1 := hx m hm
  have h2 := hx k hk
  unfold PrimeCuts.mark PrimeCuts.gap at hmk
  omega

/-- Among `n` distinct positive states, at most `Q^{L-1} 3^{L(L-1)/2}`
positions carry a gap not exceeding the threshold. -/
theorem small_positions_card_le (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (n L : ℕ)
    (hx : ∀ m < n, 0 < scalarOrbit q x m)
    (hinj : ∀ m < n, ∀ k < n, scalarOrbit q x m = scalarOrbit q x k → m = k) :
    ((range n).filter fun m => PrimeCuts.mark q x m ≤ threshold q L).card ≤ threshold q L := by
  have hmark := mark_injOn_of_pos q x hpos n hx hinj
  have hcard : ((range n).filter fun m => PrimeCuts.mark q x m ≤ threshold q L).card ≤
      (Icc 1 (threshold q L)).card := by
    apply card_le_card_of_injOn (PrimeCuts.mark q x)
    · intro m hm
      have hm' := mem_filter.mp (mem_coe.mp hm)
      exact mem_coe.mpr (mem_Icc.mpr ⟨mark_pos q x hq m, hm'.2⟩)
    · intro m hm k hk hmk
      have hm' := mem_filter.mp (mem_coe.mp hm)
      have hk' := mem_filter.mp (mem_coe.mp hk)
      exact hmark m (mem_range.mp hm'.1) k (mem_range.mp hk'.1) hmk
  simpa using hcard

/-- **Counting remark after `thm:dominantprime`** (manuscript line 3019): among
`n` distinct positive states, at most `L Q^{L-1} 3^{L(L-1)/2}` windows of
length `L` contain a gap that does not exceed the threshold. -/
theorem small_windows_card_le (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (n L : ℕ)
    (hx : ∀ m < n, 0 < scalarOrbit q x m)
    (hinj : ∀ m < n, ∀ k < n, scalarOrbit q x m = scalarOrbit q x k → m = k) :
    ((range n).filter fun a => a + L ≤ n ∧
        ∃ i < L, PrimeCuts.mark q x (a + i) ≤ threshold q L).card ≤ L * threshold q L := by
  set S := (range n).filter fun m => PrimeCuts.mark q x m ≤ threshold q L with hS
  have hSle : S.card ≤ threshold q L := small_positions_card_le q x hq hpos n L hx hinj
  have hsub : ((range n).filter fun a => a + L ≤ n ∧
        ∃ i < L, PrimeCuts.mark q x (a + i) ≤ threshold q L) ⊆
      (range L ×ˢ S).image fun p => p.2 - p.1 := by
    intro a ha
    obtain ⟨-, haL, i, hi, hsmall⟩ := mem_filter.mp ha
    refine mem_image.mpr ⟨(i, a + i), mem_product.mpr ⟨mem_range.mpr hi, ?_⟩, ?_⟩
    · exact mem_filter.mpr ⟨mem_range.mpr (by omega), hsmall⟩
    · simp
  calc _ ≤ ((range L ×ˢ S).image fun p => p.2 - p.1).card := card_le_card hsub
    _ ≤ (range L ×ˢ S).card := card_image_le
    _ = L * S.card := by rw [card_product, card_range]
    _ ≤ L * threshold q L := Nat.mul_le_mul_left _ hSle

/-- Every window of length `L` inside `n` distinct positive states, outside
an exceptional set of at most `L Q^{L-1} 3^{L(L-1)/2}` windows, has full
multiplicative rank. -/
theorem window_full_rank_outside_small (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (n L a : ℕ)
    (ha : a ∉ (range n).filter fun a => a + L ≤ n ∧
        ∃ i < L, PrimeCuts.mark q x (a + i) ≤ threshold q L)
    (han : a < n) (haL : a + L ≤ n)
    (e : Fin L → ℤ) (hrel : ∏ i : Fin L, (PrimeCuts.mark q x (a + i) : ℚ) ^ (e i) = 1) :
    e = 0 := by
  apply window_full_rank_of_large q x hq hpos a L _ e hrel
  intro i
  by_contra hle
  exact ha (mem_filter.mpr ⟨mem_range.mpr han, haL, i, i.isLt, not_lt.mp hle⟩)

/-! ## The manuscript's example `(125, 63, 95)` -/

/-- The gaps of the first three states of the orbit of `62` (with `Q = 1`)
are `125, 63, 95`; the prime `5` is shared by the first and third, the
hypothesis of `thm:dominantprime` holds at each position, and `5^2` divides
only the first. -/
theorem example_125_63_95 :
    PrimeCuts.mark 1 62 0 = 125 ∧ PrimeCuts.mark 1 62 1 = 63 ∧ PrimeCuts.mark 1 62 2 = 95 ∧
    Nat.gcd 125 63 * Nat.gcd 125 95 < 125 ∧
    Nat.gcd 63 125 * Nat.gcd 63 95 < 63 ∧
    Nat.gcd 95 125 * Nat.gcd 95 63 < 95 ∧
    5 ∣ 125 ∧ 5 ∣ 95 ∧ 25 ∣ 125 ∧ ¬ 25 ∣ 63 ∧ ¬ 25 ∣ 95 := by
  decide

end ColoredCarry.DominantPrime
