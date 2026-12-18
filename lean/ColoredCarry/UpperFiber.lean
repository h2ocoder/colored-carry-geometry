import ColoredCarry.CopyBudget
import ColoredCarry.CriticalScarcity

/-!
# Upper fiber exponent and grammar complexity

Manuscript theorem "Upper fiber exponent and grammar complexity"
(`paper/colored_carry_geometry.tex`, lines 2805–2829).

For a positive seed with a nonrepeating orbit let `g(n)` be the least number of
rules of a run-length grammar for the parity word of the first `n` steps, and
`α = limsup log₂(x_i)/i`.  The manuscript states

`liminf g(n)/log₂ n ≥ 1/log₂(1 + α)` (infinite when `α = 0`),

and that `g(n)/log₂ n → ∞` when the odd frequency converges to `log₃ 2`.

Here the minimum over grammars is expressed by quantifying over all grammars,
and "`liminf ≥ Λ`" by "for every `c < Λ`, eventually `c log₂ n ≤ g`" (for every
real `c` when `Λ` is infinite):

* `grammar_log_bound`: the finite inequality behind the theorem;
* `eventually_grammar_ge`: the statement for any `β` with `log₂ x_i ≤ β i`
  eventually;
* `upper_fiber_exponent`: the theorem with `α = upperExponent q x`, the `limsup`;
* `grammar_growth_of_critical_frequency`: the last sentence, for `q = 1`.

All bounds are proved for `E = g - a + 1` (`CopyBudget.events`), which is at
most the number `g` of rules (`events_le_card`).
-/

namespace ColoredCarry
namespace UpperFiber

open Filter Finset Topology GrammarHeight GrammarHeight.Gram CopyBudget

/-- A grammar has a terminal rule, so `E = g - a + 1 ≤ g`. -/
theorem events_le_card (k : Gram) : events k ≤ (sub k).card := by
  obtain ⟨b, hb⟩ := exists_bit_mem_sub k
  have h1 : 1 ≤ tCount (sub k) := by
    unfold tCount
    exact card_pos.mpr ⟨bit b, mem_filter.mpr ⟨hb, rfl⟩⟩
  have := events_add_tCount k
  omega

/-- **The finite inequality** (manuscript line 2822: "`C + β n ≤ C (1 + β)^{g(n)}`"),
in logarithmic form: if `log₂ x_i ≤ C + β i` for all `i`, then
`log₂ n + log₂ (β/C) ≤ E log₂ (1 + β)`. -/
theorem grammar_log_bound (q x : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hx : 0 < x)
    (hinj : Function.Injective (scalarOrbit q x))
    (C β : ℝ) (hC : 1 ≤ C) (hβ : 0 < β)
    (hheight : ∀ i, Real.logb 2 (scalarOrbit q x i) ≤ C + β * i)
    (n : ℕ) (hn : 0 < n) (k : Gram) (hk : WF k) (hexp : expand k = parityList q x 0 n) :
    Real.logb 2 n + Real.logb 2 (β / C) ≤ events k * Real.logb 2 (1 + β) := by
  have hpot := potential_bound q x hq hq0 hx n (fun i _ j _ h => hinj h) C β hC hβ.le
    (fun i _ => hheight i) k hk hexp
  have hC0 : 0 < C := by linarith
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hle : (n : ℝ) * (β / C) ≤ (1 + β) ^ events k := by
    rw [mul_div_assoc', div_le_iff₀ hC0]
    nlinarith
  have hlog := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) hle
  rw [Real.logb_mul hn'.ne' (by positivity), Real.logb_pow] at hlog
  exact hlog

/-- **Eventual form**: if `log₂ x_i ≤ β i` for all large `i`, then for every
`c < 1 / log₂ (1 + β)`, every grammar for the `n`-step parity prefix has
`E ≥ c log₂ n`, for all large `n`. -/
theorem eventually_grammar_ge (q x : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hx : 0 < x)
    (hinj : Function.Injective (scalarOrbit q x))
    (β : ℝ) (hβ : 0 < β)
    (hev : ∀ᶠ i : ℕ in atTop, Real.logb 2 (scalarOrbit q x i) ≤ β * i)
    (c : ℝ) (hc : c < 1 / Real.logb 2 (1 + β)) :
    ∀ᶠ n : ℕ in atTop, ∀ k, WF k → expand k = parityList q x 0 n →
      c * Real.logb 2 n ≤ events k := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  -- a constant that absorbs the first `N` states
  have hnonneg : ∀ i, 0 ≤ Real.logb 2 (scalarOrbit q x i) := by
    intro i
    have : (1 : ℝ) ≤ scalarOrbit q x i := by
      exact_mod_cast (orbit_pos q x hq0 hx i : 0 < scalarOrbit q x i)
    exact Real.logb_nonneg (by norm_num) this
  set C : ℝ := 1 + ∑ i ∈ range N, Real.logb 2 (scalarOrbit q x i) with hCdef
  have hC : 1 ≤ C := by
    have : 0 ≤ ∑ i ∈ range N, Real.logb 2 (scalarOrbit q x i) :=
      Finset.sum_nonneg fun i _ => hnonneg i
    linarith
  have hheight : ∀ i : ℕ, Real.logb 2 (scalarOrbit q x i) ≤ C + β * i := by
    intro i
    have hβi : (0 : ℝ) ≤ β * i := by positivity
    rcases Nat.lt_or_ge i N with hi | hi
    · have := Finset.single_le_sum (f := fun i => Real.logb 2 (scalarOrbit q x i))
        (fun j _ => hnonneg j) (mem_range.mpr hi)
      linarith
    · have := hN i hi
      linarith
  set lam : ℝ := Real.logb 2 (1 + β) with hlam
  have hlam0 : 0 < lam := Real.logb_pos (by norm_num) (by linarith)
  set D : ℝ := Real.logb 2 (β / C) with hD
  have hδ : 0 < 1 - c * lam := by
    have := (lt_div_iff₀ hlam0).mp hc
    linarith
  -- threshold for `log₂ n`
  set T : ℝ := -D / (1 - c * lam) with hT
  refine eventually_atTop.mpr ⟨max 1 ⌈(2 : ℝ) ^ T⌉₊, fun n hn k hk hexp => ?_⟩
  have hn1 : 1 ≤ n := le_trans (le_max_left _ _) hn
  have hnT : (2 : ℝ) ^ T ≤ n := by
    have h1 : (2 : ℝ) ^ T ≤ ⌈(2 : ℝ) ^ T⌉₊ := Nat.le_ceil _
    have h2 : ((⌈(2 : ℝ) ^ T⌉₊ : ℕ) : ℝ) ≤ n := by
      exact_mod_cast le_trans (le_max_right _ _) hn
    linarith
  have hlogn : T ≤ Real.logb 2 n := by
    have := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) hnT
    rwa [Real.logb_rpow (by norm_num) (by norm_num)] at this
  have hmain := grammar_log_bound q x hq hq0 hx hinj C β hC hβ hheight n (by omega) k hk hexp
  rw [← hlam, ← hD] at hmain
  -- `(1 - c lam) log₂ n ≥ -D`
  have h3 : -D ≤ (1 - c * lam) * Real.logb 2 n := by
    have := mul_le_mul_of_nonneg_left hlogn hδ.le
    rw [hT, mul_div_cancel₀ _ hδ.ne'] at this
    exact this
  have h4 : c * Real.logb 2 n * lam ≤ events k * lam := by nlinarith
  exact le_of_mul_le_mul_right h4 hlam0

/-- The upper exponent `α = limsup log₂(x_i)/i` (manuscript line 2809). -/
noncomputable def upperExponent (q x : ℤ) : ℝ :=
  limsup (fun i : ℕ => Real.logb 2 (scalarOrbit q x i) / i) atTop

/-- `log₂ x_i ≤ log₂ (x + q) + i log₂ (3/2)`. -/
theorem logb_orbit_le (q x : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hx : 0 < x) (i : ℕ) :
    Real.logb 2 (scalarOrbit q x i) ≤ Real.logb 2 ((x : ℝ) + q) + i * Real.logb 2 (3 / 2) := by
  have h := height_le q x hq hq0 hx.le (le_refl i)
  have hpos : (0 : ℝ) < scalarOrbit q x i := by
    exact_mod_cast (orbit_pos q x hq0 hx i : 0 < scalarOrbit q x i)
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq0
  have hxq : (0 : ℝ) < (x : ℝ) + q := by
    have : (0 : ℝ) < x := by exact_mod_cast hx
    linarith
  have hR : (2 : ℝ) ^ i * ((scalarOrbit q x i : ℝ) + q) ≤ 3 ^ i * ((x : ℝ) + q) := by
    exact_mod_cast h
  have h2i : (0 : ℝ) < 2 ^ i := by positivity
  have hle : (scalarOrbit q x i : ℝ) ≤ (3 / 2) ^ i * ((x : ℝ) + q) := by
    rw [div_pow, div_mul_eq_mul_div, le_div_iff₀ h2i]
    nlinarith
  have hlog := Real.logb_le_logb_of_le (b := 2) (by norm_num) hpos hle
  rw [Real.logb_mul (by positivity) hxq.ne', Real.logb_pow] at hlog
  linarith

/-- The ratios `log₂(x_i)/i` are bounded above. -/
theorem ratio_bounded (q x : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hx : 0 < x) :
    IsBoundedUnder (· ≤ ·) atTop
      (fun i : ℕ => Real.logb 2 (scalarOrbit q x i) / i) := by
  have hh : 0 ≤ Real.logb 2 ((x : ℝ) + q) := by
    have : (1 : ℝ) ≤ (x : ℝ) + q := by exact_mod_cast (by omega : (1 : ℤ) ≤ x + q)
    exact Real.logb_nonneg (by norm_num) this
  have hr : 0 < Real.logb 2 (3 / 2) := Real.logb_pos (by norm_num) (by norm_num)
  refine isBoundedUnder_of ⟨Real.logb 2 ((x : ℝ) + q) + Real.logb 2 (3 / 2), fun i => ?_⟩
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · simp only [Nat.cast_zero, div_zero]
    linarith
  · have hi' : (1 : ℝ) ≤ i := by exact_mod_cast hi
    have := logb_orbit_le q x hq hq0 hx i
    rw [div_le_iff₀ (by linarith)]
    nlinarith

/-- **Upper fiber exponent and grammar complexity** (manuscript lines 2805–2829),
for every odd `q > 0`.  Let `x > 0` have a nonrepeating orbit and let
`α = limsup log₂(x_i)/i`.  If `α = 0`, then for every real `c`, and otherwise
for every `c < 1/log₂(1 + α)`, every run-length grammar for the parity word of
the first `n` steps has `E = g - a + 1 ≥ c log₂ n` once `n` is large.  This is
`liminf g(n)/log₂ n ≥ 1/log₂(1 + α)`, the right side being infinite when
`α = 0`. -/
theorem upper_fiber_exponent (q x : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hx : 0 < x)
    (hinj : Function.Injective (scalarOrbit q x)) (c : ℝ)
    (hc : upperExponent q x = 0 ∨ c < 1 / Real.logb 2 (1 + upperExponent q x)) :
    ∀ᶠ n : ℕ in atTop, ∀ k, WF k → expand k = parityList q x 0 n →
      c * Real.logb 2 n ≤ events k := by
  set α := upperExponent q x with hα
  -- every `β > α` is eventually a height bound
  have hbound : ∀ β : ℝ, α < β → 0 < β →
      ∀ᶠ i : ℕ in atTop, Real.logb 2 (scalarOrbit q x i) ≤ β * i := by
    intro β hαβ _
    have h1 := eventually_lt_of_limsup_lt (show limsup
      (fun i : ℕ => Real.logb 2 (scalarOrbit q x i) / i) atTop < β from hαβ)
      (ratio_bounded q x hq hq0 hx)
    filter_upwards [h1, eventually_gt_atTop 0] with i hi hi0
    have hi' : (0 : ℝ) < i := by exact_mod_cast hi0
    have := (div_lt_iff₀ hi').mp hi
    linarith
  -- choose `β > α` with `c < 1 / log₂ (1 + β)`
  obtain ⟨β, hαβ, hβ0, hcβ⟩ : ∃ β : ℝ, α < β ∧ 0 < β ∧ c < 1 / Real.logb 2 (1 + β) := by
    rcases le_or_gt c 0 with hc0 | hc0
    · refine ⟨max α 0 + 1, by linarith [le_max_left α 0], by linarith [le_max_right α 0], ?_⟩
      have : 0 < Real.logb 2 (1 + (max α 0 + 1)) :=
        Real.logb_pos (by norm_num) (by linarith [le_max_right α 0])
      have : 0 < 1 / Real.logb 2 (1 + (max α 0 + 1)) := by positivity
      linarith
    · -- `M = 2^(1/c) - 1`
      have hM1 : (1 : ℝ) < 2 ^ (1 / c) := Real.one_lt_rpow (by norm_num) (by positivity)
      have hmax : max α 0 < 2 ^ (1 / c) - 1 := by
        rcases le_or_gt α 0 with hα0 | hα0
        · rw [max_eq_right hα0]; linarith
        · rw [max_eq_left hα0.le]
          rcases hc with h0 | hlt
          · linarith
          · have hL : 0 < Real.logb 2 (1 + α) := Real.logb_pos (by norm_num) (by linarith)
            have h1 : c * Real.logb 2 (1 + α) < 1 := (lt_div_iff₀ hL).mp hlt
            have h2 : Real.logb 2 (1 + α) < 1 / c := by
              rw [lt_div_iff₀ hc0]; linarith
            have h3 : (2 : ℝ) ^ Real.logb 2 (1 + α) < 2 ^ (1 / c) :=
              Real.rpow_lt_rpow_of_exponent_lt (by norm_num) h2
            rw [Real.rpow_logb (by norm_num) (by norm_num) (by linarith)] at h3
            linarith
      refine ⟨(max α 0 + (2 ^ (1 / c) - 1)) / 2, ?_, ?_, ?_⟩
      · have := le_max_left α 0; linarith
      · have := le_max_right α 0; linarith
      · set β := (max α 0 + (2 ^ (1 / c) - 1)) / 2 with hβ
        have hβ0 : 0 < β := by have := le_max_right α 0; linarith
        have hβM : 1 + β < 2 ^ (1 / c) := by linarith
        have hL : 0 < Real.logb 2 (1 + β) := Real.logb_pos (by norm_num) (by linarith)
        have h1 : Real.logb 2 (1 + β) < 1 / c := by
          have := Real.logb_lt_logb (b := 2) (by norm_num) (by linarith) hβM
          rwa [Real.logb_rpow (by norm_num) (by norm_num)] at this
        rw [lt_div_iff₀ hL]
        have := (lt_div_iff₀ hc0).mp h1
        linarith
  exact eventually_grammar_ge q x hq hq0 hx hinj β hβ0 (hbound β hαβ hβ0) c hcβ

/-- **Critical odd frequency** (manuscript line 2815: "if the odd frequency
converges to `log₃ 2`, then `g(n)/log₂ n → ∞`"), for the shortened map
(`q = 1`): for every real `c`, every grammar for the `n`-step parity prefix of a
nonrepeating positive orbit has `E ≥ c log₂ n` once `n` is large. -/
theorem grammar_growth_of_critical_frequency (x : ℤ) (hx : 0 < x)
    (hinj : Function.Injective (scalarOrbit 1 x))
    (hfreq : Tendsto (fun i : ℕ => (visits 1 x i : ℝ) / i) atTop (𝓝 (Real.logb 3 2)))
    (c : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ k, WF k → expand k = parityList 1 x 0 n →
      c * Real.logb 2 n ≤ events k := by
  have hx' : (0 : ℝ) < x := by exact_mod_cast hx
  have hl3 : 0 < Real.logb 2 3 := Real.logb_pos (by norm_num) (by norm_num)
  have hinv : Real.logb 3 2 * Real.logb 2 3 = 1 := by
    rw [Real.logb, Real.logb]
    have h2 : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
    have h3 : Real.log 3 ≠ 0 := (Real.log_pos (by norm_num)).ne'
    field_simp
  -- every `β > 0` is eventually a height bound
  have hbound : ∀ β : ℝ, 0 < β →
      ∀ᶠ i : ℕ in atTop, Real.logb 2 (scalarOrbit 1 x i) ≤ β * i := by
    intro β hβ
    -- (i) the odd count
    have hε : 0 < β / (2 * Real.logb 2 3) := by positivity
    have h1 : ∀ᶠ i : ℕ in atTop,
        (visits 1 x i : ℝ) / i < Real.logb 3 2 + β / (2 * Real.logb 2 3) :=
      hfreq.eventually (gt_mem_nhds (by linarith))
    -- (ii) the logarithmic term
    set A : ℝ := Real.logb 2 (64 / 27 * x) with hA
    have ht : Tendsto (fun i : ℕ => ((i + 1 : ℕ) : ℝ)) atTop atTop :=
      tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)
    have hδ : 0 < β * Real.log 2 := mul_pos hβ (Real.log_pos (by norm_num))
    have h2 := (Real.isLittleO_log_id_atTop.comp_tendsto ht).def hδ
    have h3 : ∀ᶠ i : ℕ in atTop, |A| + 1 ≤ β / 4 * (i : ℝ) := by
      have : Tendsto (fun i : ℕ => β / 4 * (i : ℝ)) atTop atTop :=
        tendsto_natCast_atTop_atTop.const_mul_atTop (by positivity)
      exact this.eventually_ge_atTop _
    filter_upwards [h1, h2, h3, eventually_gt_atTop 0] with i hi1 hi2 hi3 hi0
    have hi' : (0 : ℝ) < i := by exact_mod_cast hi0
    have hi1' : (1 : ℝ) ≤ i := by exact_mod_cast hi0
    -- the upper bound of `cor:criticalscarcity`
    have hub := collatz_upper_bound hx (n := i) hinj.injOn
    have hpos : (0 : ℝ) < scalarOrbit 1 x i := by
      exact_mod_cast (orbit_pos 1 x (by norm_num) hx i : 0 < scalarOrbit 1 x i)
    have hlog := Real.logb_le_logb_of_le (b := 2) (by norm_num) hpos hub
    have hi1pos : (0 : ℝ) < (i : ℝ) + 1 := by linarith
    rw [Real.logb_mul (by positivity) (by positivity),
      Real.logb_mul (by positivity) (by positivity),
      Real.logb_div (by positivity) (by positivity), Real.logb_pow, Real.logb_pow,
      Real.logb_self_eq_one (by norm_num), mul_one,
      Real.logb_rpow_eq_mul_logb_of_pos hi1pos] at hlog
    -- odd count term
    have hs : (visits 1 x i : ℝ) * Real.logb 2 3 - i ≤ β / 2 * i := by
      have h := (div_lt_iff₀ hi').mp hi1
      have h' : (visits 1 x i : ℝ) * Real.logb 2 3 <
          (Real.logb 3 2 + β / (2 * Real.logb 2 3)) * i * Real.logb 2 3 :=
        mul_lt_mul_of_pos_right h hl3
      have e : (Real.logb 3 2 + β / (2 * Real.logb 2 3)) * i * Real.logb 2 3 =
          (Real.logb 3 2 * Real.logb 2 3) * i + β / 2 * i := by
        field_simp
      rw [e, hinv] at h'
      linarith
    -- logarithmic term: `log (i+1) ≤ β log 2 (i+1)`
    have hl : Real.logb 2 ((i : ℝ) + 1) ≤ β * ((i : ℝ) + 1) := by
      simp only [Function.comp, id, Real.norm_eq_abs] at hi2
      have hcast : ((i + 1 : ℕ) : ℝ) = (i : ℝ) + 1 := by push_cast; ring
      rw [hcast] at hi2
      have h5 : Real.log ((i : ℝ) + 1) ≤ β * Real.log 2 * ((i : ℝ) + 1) := by
        have := le_abs_self (Real.log ((i : ℝ) + 1))
        rw [abs_of_pos hi1pos] at hi2
        linarith
      rw [Real.logb, div_le_iff₀ (Real.log_pos (by norm_num))]
      linarith
    have hAle : A ≤ |A| := le_abs_self A
    -- collect: `A + (s log₂ 3 - i) + (1/9) log₂ (i+1) ≤ β i`
    have h9 : (1 : ℝ) / 9 * Real.logb 2 ((i : ℝ) + 1) ≤ β / 9 * (2 * i) := by
      have : β * ((i : ℝ) + 1) ≤ β * (2 * i) := by nlinarith
      nlinarith
    rw [← hA] at hlog
    nlinarith
  -- choose `β > 0` with `c < 1 / log₂ (1 + β)`
  obtain ⟨β, hβ0, hcβ⟩ : ∃ β : ℝ, 0 < β ∧ c < 1 / Real.logb 2 (1 + β) := by
    rcases le_or_gt c 0 with hc0 | hc0
    · refine ⟨1, by norm_num, ?_⟩
      have : 0 < Real.logb 2 (1 + 1) := Real.logb_pos (by norm_num) (by norm_num)
      have : 0 < 1 / Real.logb 2 (1 + 1) := by positivity
      linarith
    · have hM1 : (1 : ℝ) < 2 ^ (1 / c) := Real.one_lt_rpow (by norm_num) (by positivity)
      refine ⟨(2 ^ (1 / c) - 1) / 2, by linarith, ?_⟩
      set β := ((2 : ℝ) ^ (1 / c) - 1) / 2 with hβ
      have hβ0 : 0 < β := by linarith
      have hβM : 1 + β < 2 ^ (1 / c) := by linarith
      have hL : 0 < Real.logb 2 (1 + β) := Real.logb_pos (by norm_num) (by linarith)
      have h1 : Real.logb 2 (1 + β) < 1 / c := by
        have := Real.logb_lt_logb (b := 2) (by norm_num) (by linarith) hβM
        rwa [Real.logb_rpow (by norm_num) (by norm_num)] at this
      rw [lt_div_iff₀ hL]
      have := (lt_div_iff₀ hc0).mp h1
      linarith
  exact eventually_grammar_ge 1 x (by norm_num) (by norm_num) hx hinj β hβ0 (hbound β hβ0) c hcβ

end UpperFiber
end ColoredCarry
