import ColoredCarry.ParityTwoSided
import ColoredCarry.Precision
import Mathlib.Tactic

/-!
# Factor charging for distinct low inputs

The manuscript (`paper/colored_carry_geometry.tex`) uses one counting pattern
several times (edit and cut capacity, lines 4276–4292; mechanical reference
packing; shell packing): the length-`l` parity factors that start at distinct
inputs in a window of `2^l` consecutive integers are pairwise different, a
"cheap" factor belongs to a small universal language, and every other eligible
start pays at least `e + 1` out of a total cost that each position can receive
from at most `l` factors.

This file proves that pattern once.

* `window_cost_sum_le`: if position `j` carries cost `κ j`, the costs of all
  nonwrapping length-`l` windows of `0, …, n - 1` add up to at most
  `l * ∑ κ` (line 4276: "the sum of the costs of all nonwrapping length-`l`
  factors is at most `lE`").
* `charge_count`: if the factor map is injective on a finite set of starts and
  every start of cost at most `e` has its factor in a set `B`, then
  `(e + 1) * (#starts - #B) ≤ ∑ cost`.
* `factor_injOn_low`: for an odd parameter `q` and a segment of pairwise
  distinct states of `scalarOrbit q`, the starts whose state lies in an
  interval `[a, a + 2^l)` have pairwise different length-`l` parity factors
  (line 4290: "distinct eligible low inputs cannot share a factor, by the usual
  divisibility by `2^l` of their difference").
* `factor_capacity` and `edit_capacity`: the inequality
  `(e + 1) (V - l + 1 - P) ≤ l E` of the theorem "Edit and cut capacity"
  (lines 4285–4289), with `P` the size of any finite language that contains
  the factor of every eligible start of cost at most `e`.

Limits.  The manuscript takes `P = P_l(e)`, an explicit upper bound for the
number of words obtained from at most `e + 1` mechanical pieces by at most `e`
edits (lines 4277–4283).  That count is **not** formalized here: the language
is a parameter and its defining property is the hypothesis `hLang`.  The
asymptotic sentence of the theorem (`E = Ω(n)`) is not formalized either.
Costs are natural numbers attached to positions; how an alignment produces
them is outside this file.
-/

namespace ColoredCarry.FactorCharge

open Finset

/-! ### Double counting of window costs -/

/-- Each position lies in at most `l` windows: the total cost of the windows
`[i, i + l)` with `i + l ≤ n` is at most `l` times the total cost of the
positions `0, …, n - 1` (manuscript line 4276). -/
theorem window_cost_sum_le (κ : ℕ → ℕ) (n l : ℕ) :
    ∑ i ∈ range (n + 1 - l), ∑ j ∈ Ico i (i + l), κ j ≤ l * ∑ j ∈ range n, κ j := by
  have h1 : ∀ i, ∑ j ∈ Ico i (i + l), κ j = ∑ d ∈ range l, κ (i + d) := by
    intro i
    rw [sum_Ico_eq_sum_range]
    simp
  simp only [h1]
  rw [sum_comm]
  have h2 : ∀ d ∈ range l, ∑ i ∈ range (n + 1 - l), κ (i + d) ≤ ∑ j ∈ range n, κ j := by
    intro d hd
    have hd' : d < l := mem_range.mp hd
    have h3 : ∑ i ∈ range (n + 1 - l), κ (i + d) = ∑ j ∈ Ico d (d + (n + 1 - l)), κ j := by
      rw [sum_Ico_eq_sum_range]
      simp only [Nat.add_sub_cancel_left]
      exact sum_congr rfl fun i _ => by rw [Nat.add_comm]
    rw [h3]
    apply sum_le_sum_of_subset
    intro j hj
    rw [mem_Ico] at hj
    rw [mem_range]
    omega
  calc ∑ d ∈ range l, ∑ i ∈ range (n + 1 - l), κ (i + d)
      ≤ ∑ _d ∈ range l, ∑ j ∈ range n, κ j := sum_le_sum h2
    _ = l * ∑ j ∈ range n, κ j := by rw [sum_const, card_range, smul_eq_mul]

/-! ### The abstract charging inequality -/

/-- **Charging.** Let `F` be a finite set of starts, `φ` a factor map that is
injective on `F`, and `c` a cost.  If every start of cost at most `e` has its
factor in the finite set `B`, then all but `#B` starts pay at least `e + 1`:
`(e + 1) * (#F - #B) ≤ ∑_{i ∈ F} c i`.  The subtraction is truncated, which
only weakens the statement when `#F < #B`. -/
theorem charge_count {ι α : Type*} [DecidableEq α] (F : Finset ι) (φ : ι → α)
    (c : ι → ℕ) (hφ : Set.InjOn φ (F : Set ι)) (B : Finset α) (e : ℕ)
    (hB : ∀ i ∈ F, c i ≤ e → φ i ∈ B) :
    (e + 1) * (F.card - B.card) ≤ ∑ i ∈ F, c i := by
  classical
  have hcheap : (F.filter fun i => c i ≤ e).card ≤ B.card := by
    apply card_le_card_of_injOn φ
    · intro i hi
      have hi' := mem_filter.mp (mem_coe.mp hi)
      exact mem_coe.mpr (hB i hi'.1 hi'.2)
    · intro i hi j hj hij
      exact hφ (mem_coe.mpr (mem_filter.mp (mem_coe.mp hi)).1)
        (mem_coe.mpr (mem_filter.mp (mem_coe.mp hj)).1) hij
  have hsplit : (F.filter fun i => c i ≤ e).card + (F.filter fun i => ¬ c i ≤ e).card =
      F.card := card_filter_add_card_filter_not _
  have hexp : (e + 1) * (F.filter fun i => ¬ c i ≤ e).card ≤
      ∑ i ∈ F.filter fun i => ¬ c i ≤ e, c i := by
    rw [Nat.mul_comm, ← smul_eq_mul, ← sum_const]
    apply sum_le_sum
    intro i hi
    have := (mem_filter.mp hi).2
    omega
  have hsub : ∑ i ∈ F.filter fun i => ¬ c i ≤ e, c i ≤ ∑ i ∈ F, c i :=
    sum_le_sum_of_subset (filter_subset _ _)
  have hle : F.card - B.card ≤ (F.filter fun i => ¬ c i ≤ e).card := by omega
  calc (e + 1) * (F.card - B.card)
      ≤ (e + 1) * (F.filter fun i => ¬ c i ≤ e).card := Nat.mul_le_mul_left _ hle
    _ ≤ ∑ i ∈ F.filter fun i => ¬ c i ≤ e, c i := hexp
    _ ≤ ∑ i ∈ F, c i := hsub

/-! ### Factors of an orbit segment -/

/-- The length-`l` parity factor of the orbit of `x` over the odd parameter `q`
that starts at time `i` (`true` = odd). -/
def factor (q x : ℤ) (l i : ℕ) : Fin l → Bool :=
  parityWord q l (scalarOrbit q x i)

/-- The `j`-th letter of the factor starting at `i` is the parity of the state
at time `i + j`. -/
theorem factor_apply (q x : ℤ) (l i : ℕ) (j : Fin l) :
    factor q x l i j = true ↔ scalarOrbit q x (i + j) % 2 = 1 := by
  unfold factor
  rw [parityWord_apply, scalarOrbit_add]

/-- **Distinct low inputs have distinct factors** (manuscript line 4290).
For odd `q` and pairwise distinct states `x_0, …, x_{n-1}`, the times whose
state lies in a window `[a, a + 2^l)` have pairwise different length-`l`
parity factors: equal factors force `2^l ∣ x_i - x_j`. -/
theorem factor_injOn_low (q x : ℤ) (hq : q % 2 = 1) (n l : ℕ) (a : ℤ)
    (hinj : ∀ i < n, ∀ j < n, scalarOrbit q x i = scalarOrbit q x j → i = j) :
    Set.InjOn (factor q x l)
      {i | i < n ∧ a ≤ scalarOrbit q x i ∧ scalarOrbit q x i < a + 2 ^ l} := by
  intro i hi j hj hij
  obtain ⟨hin, hia, hib⟩ := hi
  obtain ⟨hjn, hja, hjb⟩ := hj
  have hdvd : (2 : ℤ) ^ l ∣ scalarOrbit q x i - scalarOrbit q x j :=
    (parityWord_eq_iff q hq l _ _).mp hij
  have hpow : (0 : ℤ) < 2 ^ l := by positivity
  have heq : scalarOrbit q x i - scalarOrbit q x j = 0 := by
    apply Int.eq_zero_of_abs_lt_dvd hdvd
    rw [abs_lt]
    constructor <;> omega
  exact hinj i hin j hjn (by omega)

/-! ### The capacity inequality -/

/-- **Factor capacity.** Let `q` be odd and let the states `x_0, …, x_{n-1}`
of `scalarOrbit q` be pairwise distinct.  Let `V` be the number of times
`i < n` with `a ≤ x_i ≤ b`, where `b - a < 2^l` and `l ≥ 1`.  Give each
position a cost `κ j`, and let `Lang` be a finite set of words that contains
the factor of every such start `i` with `i + l ≤ n` whose window `[i, i + l)`
has cost at most `e`.  Then, in `ℤ`,
`(e + 1) (V - l + 1 - #Lang) ≤ l * ∑_{j < n} κ j`.

At most `l - 1` of the starts are too close to the end to have a full factor;
the others have pairwise different factors (`factor_injOn_low`), so all but
`#Lang` of them pay at least `e + 1` (`charge_count`), and each position is
charged by at most `l` factors (`window_cost_sum_le`).

The hypothesis `l ≥ 1` is needed: for `l = 0` the inequality would read
`(e + 1) (V + 1 - #Lang) ≤ 0`, which fails for `V = #Lang = 1`. -/
theorem factor_capacity (q x : ℤ) (hq : q % 2 = 1) (n l : ℕ) (hl : 1 ≤ l) (a b : ℤ)
    (hab : b - a < 2 ^ l)
    (hinj : ∀ i < n, ∀ j < n, scalarOrbit q x i = scalarOrbit q x j → i = j)
    (κ : ℕ → ℕ) (e : ℕ) (Lang : Finset (Fin l → Bool))
    (hLang : ∀ i, i + l ≤ n → a ≤ scalarOrbit q x i → scalarOrbit q x i ≤ b →
      ∑ j ∈ Ico i (i + l), κ j ≤ e → factor q x l i ∈ Lang) :
    ((e : ℤ) + 1) *
        ((((range n).filter fun i =>
            a ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ b).card : ℤ) -
          l + 1 - Lang.card) ≤
      l * ∑ j ∈ range n, (κ j : ℤ) := by
  classical
  set Low := (range n).filter fun i =>
    a ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ b with hLow
  set F := Low.filter fun i => i + l ≤ n with hF
  -- at most `l - 1` low starts have no full factor
  have hbound : Low.card ≤ F.card + (l - 1) := by
    have h1 : F.card + (Low.filter fun i => ¬ i + l ≤ n).card = Low.card :=
      card_filter_add_card_filter_not _
    have h2 : (Low.filter fun i => ¬ i + l ≤ n).card ≤ (Ico (n + 1 - l) n).card := by
      apply card_le_card
      intro i hi
      have hi' := mem_filter.mp hi
      have hin : i < n := mem_range.mp (mem_filter.mp hi'.1).1
      rw [mem_Ico]
      omega
    rw [Nat.card_Ico] at h2
    omega
  -- the charging inequality on the eligible starts
  have hinjF : Set.InjOn (factor q x l) (F : Set ℕ) := by
    intro i hi j hj hij
    have hi' := mem_filter.mp (mem_coe.mp hi)
    have hj' := mem_filter.mp (mem_coe.mp hj)
    have hiL := mem_filter.mp hi'.1
    have hjL := mem_filter.mp hj'.1
    exact factor_injOn_low q x hq n l a hinj
      ⟨mem_range.mp hiL.1, hiL.2.1, by omega⟩ ⟨mem_range.mp hjL.1, hjL.2.1, by omega⟩ hij
  have hcharge := charge_count F (factor q x l) (fun i => ∑ j ∈ Ico i (i + l), κ j)
    hinjF Lang e (by
      intro i hi hc
      have hi' := mem_filter.mp hi
      have hiL := mem_filter.mp hi'.1
      exact hLang i hi'.2 hiL.2.1 hiL.2.2 hc)
  have hFsub : F ⊆ range (n + 1 - l) := by
    intro i hi
    have hi' := mem_filter.mp hi
    rw [mem_range]
    omega
  have hsum : ∑ i ∈ F, ∑ j ∈ Ico i (i + l), κ j ≤ l * ∑ j ∈ range n, κ j :=
    (sum_le_sum_of_subset hFsub).trans (window_cost_sum_le κ n l)
  have hnat : (e + 1) * (F.card - Lang.card) ≤ l * ∑ j ∈ range n, κ j := hcharge.trans hsum
  have hcast : (((e + 1) * (F.card - Lang.card) : ℕ) : ℤ) ≤
      ((l * ∑ j ∈ range n, κ j : ℕ) : ℤ) := by exact_mod_cast hnat
  rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_sum] at hcast
  have hstep : ((Low.card : ℤ) - l + 1 - Lang.card) ≤ ((F.card - Lang.card : ℕ) : ℤ) := by
    have : (Low.card : ℤ) ≤ F.card + ((l - 1 : ℕ) : ℤ) := by exact_mod_cast hbound
    have hl' : ((l - 1 : ℕ) : ℤ) = (l : ℤ) - 1 := by
      rw [Nat.cast_sub hl]
      simp
    omega
  have hpos : (0 : ℤ) ≤ (e : ℤ) + 1 := by positivity
  calc ((e : ℤ) + 1) * ((Low.card : ℤ) - l + 1 - Lang.card)
      ≤ ((e : ℤ) + 1) * ((F.card - Lang.card : ℕ) : ℤ) :=
        mul_le_mul_of_nonneg_left hstep hpos
    _ = (((e + 1 : ℕ) : ℤ)) * ((F.card - Lang.card : ℕ) : ℤ) := by push_cast; ring
    _ ≤ l * ∑ j ∈ range n, (κ j : ℤ) := hcast

/-- **Edit and cut capacity, first assertion** (manuscript lines 4285–4289),
with the universal language as a parameter.  For an odd parameter `q`, `n`
pairwise distinct states, an integer `H ≤ 2^l` with `l ≥ 1`, and `V` the
number of states in `[1, H]`:
`(e + 1) (V - l + 1 - #Lang) ≤ l E`, where `E = ∑ κ` is the total cost and
`Lang` contains the factor of every low start of window cost at most `e`.

The manuscript has `l = ⌈log₂ H⌉` (so `H ≤ 2^l`), positive inputs, and
`#Lang ≤ P_l(e)`; the bound `P_l(e)` for its language of edited mechanical
words is not formalized. -/
theorem edit_capacity (q x : ℤ) (hq : q % 2 = 1) (n l : ℕ) (hl : 1 ≤ l) (H : ℤ)
    (hH : H ≤ 2 ^ l)
    (hinj : ∀ i < n, ∀ j < n, scalarOrbit q x i = scalarOrbit q x j → i = j)
    (κ : ℕ → ℕ) (e : ℕ) (Lang : Finset (Fin l → Bool))
    (hLang : ∀ i, i + l ≤ n → 1 ≤ scalarOrbit q x i → scalarOrbit q x i ≤ H →
      ∑ j ∈ Ico i (i + l), κ j ≤ e → factor q x l i ∈ Lang) :
    ((e : ℤ) + 1) *
        ((((range n).filter fun i =>
            1 ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ H).card : ℤ) -
          l + 1 - Lang.card) ≤
      l * ∑ j ∈ range n, (κ j : ℤ) :=
  factor_capacity q x hq n l hl 1 H (by omega) hinj κ e Lang hLang

end ColoredCarry.FactorCharge
