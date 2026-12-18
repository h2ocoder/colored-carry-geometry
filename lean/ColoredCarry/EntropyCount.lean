import ColoredCarry.Sparsity
import ColoredCarry.Precision
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Tactic

/-!
# The visit-count recurrence at the entropy exponent

Manuscript `paper/colored_carry_geometry.tex`, paragraph "A sharper exponent for the visit
count" (lines 588–607).  For a distinct segment, a nonrepeating orbit, or the union of all
periodic points of `T_q` at a fixed odd `q`, let `N_j` count the distinct inputs of magnitude
below `q 2^j`.  The manuscript's argument is: shift by `j` steps; if the first `j` steps have at
most `⌊ρ (j-2)⌋` odd inputs (`ρ = log₃ 2`) the affine bound puts the endpoint below `q 2^(j-1)`;
otherwise the parity word has more than `⌊ρ (j-2)⌋` ones, and each parity word of length `j`
is followed by at most `2q` integers of the box.  Dropping up to `j` terminal inputs of a
finite segment, for `j ≥ 2`,

  `N_j ≤ N_{j-1} + j + 2q ∑_{s > ⌊ρ (j-2)⌋}^{j} C(j, s)`.

This file proves that recurrence, for every odd `q` and every `Q ≥ |q|`, in the three settings
of the manuscript, and sums it to an explicit finite majorant:

* `entropy_step`: the one-step inequality for any finite set on which the `j`-fold map is
  injective and maps into a second set;
* `segment_step`, `segment_count`: a segment of `n` pairwise distinct states (with the `+ j`);
* `orbit_step`, `orbit_count`: an orbit with no repeated state (no `+ j`, uniform in the length);
* `invariant_step`, `invariant_count`: a finite set mapped into itself injectively by the
  scalar step, for example any finite union of cycles (no `+ j`).

The threshold is `Nat.log 3 (2^(j-2))`, the largest `σ` with `3^σ ≤ 2^(j-2)`;
`natFloor_logb_eq` identifies it with the manuscript's `⌊ρ (j-2)⌋`.

**Not proved here.**  The asymptotic conclusion `N_j = O(q 2^{α j}/√(j+1))` (`eq:entropycount`)
needs Stirling-type bounds for the binomial tail and is not formalized; nor is `eq:bridge`.
The theorems below are exact finite inequalities.
-/

namespace ColoredCarry.EntropyCount

open Finset

/-- The positions of the odd inputs among the first `j` steps from `x`. -/
def oddSet (q x : ℤ) (j : ℕ) : Finset ℕ :=
  (range j).filter fun i => scalarOrbit q x i % 2 = 1

theorem oddSet_subset (q x : ℤ) (j : ℕ) : oddSet q x j ⊆ range j := filter_subset _ _

/-- `visits` (the number of odd inputs among the first `j` steps) is the size of `oddSet`. -/
theorem visits_eq_card_oddSet (q x : ℤ) (j : ℕ) : visits q x j = #(oddSet q x j) := by
  induction j with
  | zero => simp [visits, oddSet]
  | succ k ih =>
    rw [visits, ih]
    unfold oddSet
    rw [range_add_one, filter_insert]
    by_cases h : scalarOrbit q x k % 2 = 1
    · simp [h]
    · have h0 : scalarOrbit q x k % 2 = 0 := by omega
      simp [h0]

theorem parity_eq_of_oddSet_eq {q x y : ℤ} {j : ℕ} (h : oddSet q x j = oddSet q y j) :
    ∀ i < j, scalarOrbit q x i % 2 = scalarOrbit q y i % 2 := by
  intro i hi
  have hx : i ∈ oddSet q x j ↔ scalarOrbit q x i % 2 = 1 := by simp [oddSet, hi]
  have hy : i ∈ oddSet q y j ↔ scalarOrbit q y i % 2 = 1 := by simp [oddSet, hi]
  rw [h] at hx
  have hxy := hx.symm.trans hy
  omega

/-- At most `2Q` integers of the box `|x| < Q 2^k` share a parity prefix of length `k`. -/
theorem class_card {q : ℤ} (hq : q % 2 = 1) (Q k : ℕ) (t : Finset ℤ)
    (hb : ∀ x ∈ t, x.natAbs < Q * 2 ^ k)
    (he : ∀ x ∈ t, ∀ y ∈ t, ∀ i < k, scalarOrbit q x i % 2 = scalarOrbit q y i % 2) :
    #t ≤ 2 * Q := by
  have hp : (0:ℤ) < 2 ^ k := by positivity
  have hc : #t ≤ 2 * (Q:ℤ).toNat := by
    apply interval_card (f := fun x => x / 2 ^ k) (by omega)
    · intro x hx
      have ha : (x.natAbs:ℤ) < (Q:ℤ) * 2 ^ k := by exact_mod_cast hb x hx
      refine ⟨(Int.le_ediv_iff_mul_le hp).mpr ?_, (Int.ediv_lt_iff_lt_mul hp).mpr ?_⟩
      · rw [neg_mul]; omega
      · omega
    · intro x hx y hy hh
      have hd := scalar_parity_prefix_dvd q hq k x y (he x hx y hy)
      have hz := Int.sub_ediv_of_dvd_sub hd
      change x / 2 ^ k = y / 2 ^ k at hh
      rw [hh, sub_self] at hz
      have hm := Int.ediv_mul_cancel hd
      rw [hz, zero_mul] at hm
      omega
  simpa using hc

/-- The number of subsets of `range j` with more than `σ` elements. -/
theorem card_heavy_sets (j σ : ℕ) :
    #((range j).powerset.filter fun A => σ < #A) = ∑ v ∈ Ioc σ j, j.choose v := by
  have h : (range j).powerset.filter (fun A => σ < #A)
      = (Ioc σ j).biUnion fun v => powersetCard v (range j) := by
    ext A
    simp only [mem_filter, mem_powerset, mem_biUnion, mem_Ioc, mem_powersetCard]
    constructor
    · rintro ⟨hA, hσ⟩
      have hc := card_le_card hA
      rw [card_range] at hc
      exact ⟨#A, ⟨hσ, hc⟩, hA, rfl⟩
    · rintro ⟨v, ⟨h1, _⟩, hA, rfl⟩
      exact ⟨hA, h1⟩
  rw [h, card_biUnion]
  · simp
  · intro a _ b _ hab
    exact pairwise_disjoint_powersetCard _ hab

/-- The tail of the manuscript's recurrence: the number of binary words of length `j` with more
than `σ` ones, `∑_{σ < v ≤ j} C(j, v)`. -/
def tail (j σ : ℕ) : ℕ := ∑ v ∈ Ioc σ j, j.choose v

/-- Box points whose first `j` steps have more than `σ` odd inputs: at most `2Q` per parity
word. -/
theorem heavy_card {q : ℤ} (hq : q % 2 = 1) (Q j σ : ℕ) (s : Finset ℤ)
    (hb : ∀ x ∈ s, x.natAbs < Q * 2 ^ j) :
    #(s.filter fun x => σ < visits q x j) ≤ 2 * Q * tail j σ := by
  set t := s.filter fun x => σ < visits q x j with ht
  have h1 : #t ≤ (2 * Q) * #(t.image fun x => oddSet q x j) := by
    apply card_le_mul_card_image
    intro A _
    apply class_card hq Q j
    · intro x hx
      exact hb x (mem_filter.mp (mem_filter.mp hx).1).1
    · intro x hx y hy
      apply parity_eq_of_oddSet_eq
      rw [(mem_filter.mp hx).2, (mem_filter.mp hy).2]
  have h2 : #(t.image fun x => oddSet q x j) ≤ tail j σ := by
    rw [tail, ← card_heavy_sets]
    apply card_le_card
    intro A hA
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hA
    rw [mem_filter, mem_powerset, ← visits_eq_card_oddSet]
    exact ⟨oddSet_subset q x j, (mem_filter.mp hx).2⟩
  exact h1.trans (Nat.mul_le_mul_left _ h2)

/-- The affine bound: with at most `σ` odd inputs, `3^σ ≤ 2^(j-2)`, a start below `Q 2^j`
ends below `Q 2^(j-1)`. -/
theorem light_endpoint_pow {q x : ℤ} {Q j σ : ℕ} (hq : q % 2 = 1) (hQ : q.natAbs ≤ Q)
    (hj : 2 ≤ j) (hσ : 3 ^ σ ≤ 2 ^ (j - 2)) (hx : x.natAbs < Q * 2 ^ j)
    (hs : visits q x j ≤ σ) :
    (scalarOrbit q x j).natAbs < Q * 2 ^ (j - 1) := by
  have ha := scalar_affine_bound hq x j
  have hp : 3 ^ visits q x j ≤ 2 ^ (j - 2) :=
    (Nat.pow_le_pow_right (by decide) hs).trans hσ
  have h2 : (2:ℕ) ^ (j - 2) * 2 = 2 ^ (j - 1) := by
    rw [← pow_succ]; congr 1; omega
  apply Nat.lt_of_mul_lt_mul_left (a := 2 ^ j)
  calc 2 ^ j * (scalarOrbit q x j).natAbs
      ≤ 3 ^ visits q x j * (x.natAbs + 2 ^ j * q.natAbs) := (Nat.le_add_right _ _).trans ha
    _ ≤ 2 ^ (j - 2) * (x.natAbs + 2 ^ j * q.natAbs) := Nat.mul_le_mul_right _ hp
    _ < 2 ^ (j - 2) * (Q * 2 ^ j + 2 ^ j * Q) :=
        Nat.mul_lt_mul_of_pos_left
          (Nat.add_lt_add_of_lt_of_le hx (Nat.mul_le_mul_left _ hQ)) (by positivity)
    _ = 2 ^ j * (Q * 2 ^ (j - 1)) := by rw [← h2]; ring

/-- **One step of the recurrence**, for sets.  If the `j`-fold map sends `s` into `s'` and is
injective on `s`, then the number of points of `s` below `Q 2^j` is at most the number of
points of `s'` below `Q 2^(j-1)`, plus `2Q` times the binomial tail above `σ`, for any `σ`
with `3^σ ≤ 2^(j-2)`. -/
theorem entropy_step {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) {j σ : ℕ}
    (hj : 2 ≤ j) (hσ : 3 ^ σ ≤ 2 ^ (j - 2)) (s s' : Finset ℤ)
    (hmap : ∀ x ∈ s, scalarOrbit q x j ∈ s')
    (hinj : Set.InjOn (fun x => scalarOrbit q x j) ↑s) :
    #(s.filter fun x => x.natAbs < Q * 2 ^ j)
      ≤ #(s'.filter fun y => y.natAbs < Q * 2 ^ (j - 1)) + 2 * Q * tail j σ := by
  set b := s.filter fun x => x.natAbs < Q * 2 ^ j with hb
  rw [← card_filter_add_card_filter_not (s := b) (fun x => visits q x j ≤ σ)]
  apply Nat.add_le_add
  · apply card_le_card_of_injOn (fun x => scalarOrbit q x j)
    · intro x hx
      have hx' : x ∈ b.filter fun x => visits q x j ≤ σ := hx
      obtain ⟨hxb, hv⟩ := mem_filter.mp hx'
      obtain ⟨hxs, hlow⟩ := mem_filter.mp hxb
      exact mem_filter.mpr ⟨hmap x hxs, light_endpoint_pow hq hQ hj hσ hlow hv⟩
    · intro x hx y hy hxy
      have hx' : x ∈ b.filter fun x => visits q x j ≤ σ := hx
      have hy' : y ∈ b.filter fun x => visits q x j ≤ σ := hy
      exact hinj (mem_filter.mp (mem_filter.mp hx').1).1
        (mem_filter.mp (mem_filter.mp hy').1).1 hxy
  · have hf : (b.filter fun x => ¬ visits q x j ≤ σ) = b.filter fun x => σ < visits q x j := by
      apply filter_congr
      intro x _
      exact not_le
    rw [hf]
    exact heavy_card hq Q j σ b (fun x hx => (mem_filter.mp hx).2)

/-- `N_j` for the first `n` states of the orbit of `x`: the number of indices `i < n` with
`|x_i| < Q 2^j`.  When the states are pairwise distinct this is the number of distinct inputs
below `Q 2^j`. -/
def lowCount (q x : ℤ) (Q n j : ℕ) : ℕ :=
  #((range n).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ j)

theorem lowCount_le (q x : ℤ) (Q n j : ℕ) : lowCount q x Q n j ≤ n := by
  unfold lowCount
  exact (card_filter_le _ _).trans (card_range n).le

theorem lowCount_mono_length (q x : ℤ) (Q j : ℕ) {n n' : ℕ} (h : n ≤ n') :
    lowCount q x Q n j ≤ lowCount q x Q n' j := by
  unfold lowCount
  exact card_le_card (filter_subset_filter _ (range_mono h))

/-- **The recurrence along an orbit**, without the terminal correction: the low inputs among
the first `n` states are shifted `j` steps inside the first `n + j` states. -/
theorem orbit_step {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) {j σ : ℕ}
    (hj : 2 ≤ j) (hσ : 3 ^ σ ≤ 2 ^ (j - 2)) (x : ℤ) (n : ℕ)
    (hinj : Set.InjOn (scalarOrbit q x) ↑(range (n + j))) :
    lowCount q x Q n j ≤ lowCount q x Q (n + j) (j - 1) + 2 * Q * tail j σ := by
  have hstep := entropy_step hq hQ hj hσ ((range n).image (scalarOrbit q x))
    ((range (n + j)).image (scalarOrbit q x))
    (by
      intro y hy
      obtain ⟨i, hi, rfl⟩ := mem_image.mp hy
      rw [scalarOrbit_add]
      exact mem_image.mpr ⟨i + j, by simpa using mem_range.mp hi, rfl⟩)
    (by
      intro y hy z hz hyz
      obtain ⟨i, hi, rfl⟩ := mem_image.mp (mem_coe.mp hy)
      obtain ⟨i', hi', rfl⟩ := mem_image.mp (mem_coe.mp hz)
      simp only [scalarOrbit_add] at hyz
      have hi1 : i + j ∈ (↑(range (n + j)) : Set ℕ) := by
        have := mem_range.mp hi
        simp only [coe_range, Set.mem_Iio]; omega
      have hi2 : i' + j ∈ (↑(range (n + j)) : Set ℕ) := by
        have := mem_range.mp hi'
        simp only [coe_range, Set.mem_Iio]; omega
      have := hinj hi1 hi2 hyz
      have hii : i = i' := by omega
      rw [hii])
  have hleft : lowCount q x Q n j
      ≤ #(((range n).image (scalarOrbit q x)).filter fun y => y.natAbs < Q * 2 ^ j) := by
    unfold lowCount
    apply card_le_card_of_injOn (scalarOrbit q x)
    · intro i hi
      have hi' : i ∈ (range n).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ j := hi
      obtain ⟨h1, h2⟩ := mem_filter.mp hi'
      exact mem_filter.mpr ⟨mem_image_of_mem _ h1, h2⟩
    · intro i hi i' hi' hii
      have h1 : i ∈ (range n).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ j := hi
      have h2 : i' ∈ (range n).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ j := hi'
      have h1' := mem_range.mp (mem_filter.mp h1).1
      have h2' := mem_range.mp (mem_filter.mp h2).1
      apply hinj _ _ hii
      · simp only [coe_range, Set.mem_Iio]; omega
      · simp only [coe_range, Set.mem_Iio]; omega
  have hright : #(((range (n + j)).image (scalarOrbit q x)).filter
      fun y => y.natAbs < Q * 2 ^ (j - 1)) ≤ lowCount q x Q (n + j) (j - 1) := by
    unfold lowCount
    rw [filter_image]
    exact card_image_le
  omega

/-- Dropping at most `j` terminal inputs. -/
theorem lowCount_le_drop (q x : ℤ) (Q n j k : ℕ) :
    lowCount q x Q n j ≤ lowCount q x Q (n - k) j + k := by
  unfold lowCount
  have hsub : ((range n).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ j)
      ⊆ ((range (n - k)).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ j)
        ∪ Ico (n - k) n := by
    intro i hi
    obtain ⟨h1, h2⟩ := mem_filter.mp hi
    have := mem_range.mp h1
    by_cases hik : i < n - k
    · exact mem_union_left _ (mem_filter.mpr ⟨mem_range.mpr hik, h2⟩)
    · exact mem_union_right _ (mem_Ico.mpr ⟨by omega, this⟩)
  have h := (card_le_card hsub).trans (card_union_le _ _)
  rw [Nat.card_Ico] at h
  omega

/-- **The manuscript's recurrence for a distinct segment** (lines 599–603):
`N_j ≤ N_{j-1} + j + 2Q ∑_{v > σ} C(j, v)` for `n` pairwise distinct states and `j ≥ 2`. -/
theorem segment_step {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) {j σ : ℕ}
    (hj : 2 ≤ j) (hσ : 3 ^ σ ≤ 2 ^ (j - 2)) (x : ℤ) (n : ℕ)
    (hinj : Set.InjOn (scalarOrbit q x) ↑(range n)) :
    lowCount q x Q n j ≤ lowCount q x Q n (j - 1) + j + 2 * Q * tail j σ := by
  by_cases hnj : j ≤ n
  · have h1 := lowCount_le_drop q x Q n j j
    have h2 := orbit_step hq hQ hj hσ x (n - j) (by rwa [Nat.sub_add_cancel hnj])
    rw [Nat.sub_add_cancel hnj] at h2
    omega
  · have := lowCount_le q x Q n j
    omega

/-- Fewer than `4Q` integers have magnitude below `2Q`: the base case `N_1 ≤ 4Q`. -/
theorem lowCount_one_le (q x : ℤ) (Q n : ℕ) (hinj : Set.InjOn (scalarOrbit q x) ↑(range n)) :
    lowCount q x Q n 1 ≤ 4 * Q := by
  unfold lowCount
  have h := interval_card (s := ((range n).filter fun i =>
      (scalarOrbit q x i).natAbs < Q * 2 ^ 1).image (scalarOrbit q x)) (f := id)
    (M := 2 * (Q:ℤ)) (by positivity)
    (by
      intro y hy
      obtain ⟨i, hi, rfl⟩ := mem_image.mp hy
      have := (mem_filter.mp hi).2
      simp only [id]
      omega)
    (Set.injOn_id _)
  rw [card_image_of_injOn] at h
  · have h4 : 2 * (2 * (Q:ℤ)).toNat = 4 * Q := by omega
    omega
  · intro i hi i' hi' hii
    have h1 : i ∈ (range n).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ 1 := hi
    have h2 : i' ∈ (range n).filter fun i => (scalarOrbit q x i).natAbs < Q * 2 ^ 1 := hi'
    exact hinj (mem_coe.mpr (mem_filter.mp h1).1) (mem_coe.mpr (mem_filter.mp h2).1) hii

/-- The threshold `⌊ρ (j-2)⌋` of the manuscript in integer form: the largest `σ` with
`3^σ ≤ 2^(j-2)`. -/
def threshold (j : ℕ) : ℕ := Nat.log 3 (2 ^ (j - 2))

theorem threshold_spec (j : ℕ) : 3 ^ threshold j ≤ 2 ^ (j - 2) :=
  Nat.pow_log_le_self 3 (by positivity)

theorem threshold_max (j σ : ℕ) (h : 3 ^ σ ≤ 2 ^ (j - 2)) : σ ≤ threshold j :=
  Nat.le_log_of_pow_le (by decide) h

/-- The integer threshold is the manuscript's `⌊ρ (j-2)⌋`, `ρ = log₃ 2`. -/
theorem natFloor_logb_eq (m : ℕ) : ⌊(m:ℝ) * Real.logb 3 2⌋₊ = Nat.log 3 (2 ^ m) := by
  have h := Real.natFloor_logb_natCast 3 (2 ^ m)
  rw [← h]
  congr 1
  push_cast
  rw [Real.logb_pow]

/-- **Summed recurrence for a segment of `n` distinct states**: for `j ≥ 1`,
`N_j ≤ 4Q + ∑_{i=2}^{j} (i + 2Q · tail_i)`, with `tail_i = ∑_{v > ⌊ρ(i-2)⌋} C(i, v)`. -/
theorem segment_count {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (x : ℤ) (n : ℕ)
    (hinj : Set.InjOn (scalarOrbit q x) ↑(range n)) (j : ℕ) (hj : 1 ≤ j) :
    lowCount q x Q n j
      ≤ 4 * Q + ∑ i ∈ Ico 2 (j + 1), (i + 2 * Q * tail i (threshold i)) := by
  induction j, hj using Nat.le_induction with
  | base => simpa using lowCount_one_le q x Q n hinj
  | succ j hj ih =>
    have hs := segment_step hq hQ (j := j + 1) (by omega) (threshold_spec (j + 1)) x n hinj
    rw [Nat.add_sub_cancel] at hs
    rw [Finset.sum_Ico_succ_top (by omega)]
    omega

/-- **Summed recurrence for an orbit with no repeated state**: for `j ≥ 1` and every length
`n`, `N_j ≤ 4Q + 2Q ∑_{i=2}^{j} tail_i`.  The bound does not depend on `n`, so it bounds the
number of low inputs of the whole orbit. -/
theorem orbit_count {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (x : ℤ)
    (hinj : Function.Injective (scalarOrbit q x)) (j : ℕ) (hj : 1 ≤ j) (n : ℕ) :
    lowCount q x Q n j ≤ 4 * Q + 2 * Q * ∑ i ∈ Ico 2 (j + 1), tail i (threshold i) := by
  induction j, hj using Nat.le_induction generalizing n with
  | base => simpa using lowCount_one_le q x Q n hinj.injOn
  | succ j hj ih =>
    have hs := orbit_step hq hQ (j := j + 1) (by omega) (threshold_spec (j + 1)) x n hinj.injOn
    rw [Nat.add_sub_cancel] at hs
    have hi := ih (n + (j + 1))
    rw [Finset.sum_Ico_succ_top (by omega), mul_add]
    omega

/-- The `j`-fold map on a set that the scalar step maps into itself. -/
theorem scalarOrbit_mem_of_invariant {q : ℤ} {s : Finset ℤ}
    (hmap : ∀ x ∈ s, scalarStep q x ∈ s) (j : ℕ) : ∀ x ∈ s, scalarOrbit q x j ∈ s := by
  induction j with
  | zero => intro x hx; exact hx
  | succ k ih => intro x hx; exact hmap _ (ih x hx)

theorem scalarOrbit_injOn_of_invariant {q : ℤ} {s : Finset ℤ}
    (hmap : ∀ x ∈ s, scalarStep q x ∈ s) (hinj : Set.InjOn (scalarStep q) ↑s) (j : ℕ) :
    Set.InjOn (fun x => scalarOrbit q x j) ↑s := by
  induction j with
  | zero => intro x _ y _ h; exact h
  | succ k ih =>
    intro x hx y hy h
    exact ih hx hy (hinj (mem_coe.mpr (scalarOrbit_mem_of_invariant hmap k x (mem_coe.mp hx)))
      (mem_coe.mpr (scalarOrbit_mem_of_invariant hmap k y (mem_coe.mp hy))) h)

/-- **The recurrence for an invariant set** (for example a finite union of cycles of `T_q`):
no terminal correction. -/
theorem invariant_step {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) {j σ : ℕ}
    (hj : 2 ≤ j) (hσ : 3 ^ σ ≤ 2 ^ (j - 2)) (s : Finset ℤ)
    (hmap : ∀ x ∈ s, scalarStep q x ∈ s) (hinj : Set.InjOn (scalarStep q) ↑s) :
    #(s.filter fun x => x.natAbs < Q * 2 ^ j)
      ≤ #(s.filter fun y => y.natAbs < Q * 2 ^ (j - 1)) + 2 * Q * tail j σ :=
  entropy_step hq hQ hj hσ s s (scalarOrbit_mem_of_invariant hmap j)
    (scalarOrbit_injOn_of_invariant hmap hinj j)

/-- **Summed recurrence for an invariant set**: for `j ≥ 1`,
`#{x ∈ s : |x| < Q 2^j} ≤ 4Q + 2Q ∑_{i=2}^{j} tail_i`.  Uniform in the set, so it bounds the
number of periodic points of `T_q` below `Q 2^j`. -/
theorem invariant_count {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (s : Finset ℤ)
    (hmap : ∀ x ∈ s, scalarStep q x ∈ s) (hinj : Set.InjOn (scalarStep q) ↑s)
    (j : ℕ) (hj : 1 ≤ j) :
    #(s.filter fun x => x.natAbs < Q * 2 ^ j)
      ≤ 4 * Q + 2 * Q * ∑ i ∈ Ico 2 (j + 1), tail i (threshold i) := by
  induction j, hj using Nat.le_induction with
  | base =>
    have h := interval_card (s := s.filter fun x => x.natAbs < Q * 2 ^ 1) (f := id)
      (M := 2 * (Q:ℤ)) (by positivity)
      (by
        intro y hy
        have := (mem_filter.mp hy).2
        simp only [id]
        omega)
      (Set.injOn_id _)
    have h4 : 2 * (2 * (Q:ℤ)).toNat = 4 * Q := by omega
    simpa using h4 ▸ h
  | succ j hj ih =>
    have hs := invariant_step hq hQ (j := j + 1) (by omega) (threshold_spec (j + 1)) s hmap hinj
    rw [Nat.add_sub_cancel] at hs
    rw [Finset.sum_Ico_succ_top (by omega), mul_add]
    omega

/-- Kernel-checked values of the threshold and the tail: `⌊ρ·8⌋ = 5` and
`∑_{v > 5} C(10, v) = 386`. -/
example : threshold 10 = 5 ∧ tail 10 5 = 386 := by decide

end ColoredCarry.EntropyCount
