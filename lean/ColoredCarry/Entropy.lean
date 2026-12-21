import Mathlib.Basic.Finite.Prod
import Mathlib.Data.List.OfFn
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.MonoidAlgebra.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Order.LiminfLimsup

open scoped Filter

/-!
# The discrete core of the critical-dimension theorem

The subcritical hypothesis uses an exact integer-power deficit test.
The finite logarithmic identities below are the first analytic bridge;
the lower-exponent equivalence and the Hausdorff dimension formula are
separate obligations. The discrete core does not depend on those bridges.

-/

namespace ColoredCarry

abbrev Point := ℤ × ℤ

def binaryOdd (z : Point) : Bool :=
  decide (¬ (z.1 % 2 = 0 ∧ z.2 % 2 = 0))

def multiplier (b : Bool) : ℕ := if b then 3 else 1

def step (z : Point) : Point :=
  if z.1 % 2 = 0 then
    if z.2 % 2 = 0 then (z.1 / 2, z.2 / 2)
    else (3 * z.1 / 2, (3 * z.2 + 1) / 2)
  else
    if z.2 % 2 = 0 then ((3 * z.1 + 1) / 2, 3 * z.2 / 2)
    else ((3 * z.1 - 1) / 2, (3 * z.2 - 1) / 2)

def orbit (z : Point) : ℕ → Point
  | 0 => z
  | n + 1 => step (orbit z n)

def height (z : Point) : ℕ := max z.1.natAbs z.2.natAbs

def code (z : Point) (n : ℕ) : Bool := binaryOdd (orbit z n)

theorem multiplier_pos (b : Bool) : 0 < multiplier b := by
  cases b <;> decide

theorem step_equations (z : Point) :
    ∃ c d : ℤ, c.natAbs ≤ 1 ∧ d.natAbs ≤ 1 ∧
      2 * (step z).1 = (multiplier (binaryOdd z) : ℤ) * z.1 + c ∧
      2 * (step z).2 = (multiplier (binaryOdd z) : ℤ) * z.2 + d := by
  rcases z with ⟨a,b⟩
  have ha01 := Int.emod_two_eq_zero_or_one a
  have hb01 := Int.emod_two_eq_zero_or_one b
  by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0
  · refine ⟨0,0,by decide,by decide,?_,?_⟩ <;>
      simp [step,binaryOdd,multiplier,ha,hb] <;> omega
  · refine ⟨0,1,by decide,by decide,?_,?_⟩ <;>
      simp [step,binaryOdd,multiplier,ha,hb] <;> omega
  · refine ⟨1,0,by decide,by decide,?_,?_⟩ <;>
      simp [step,binaryOdd,multiplier,ha,hb] <;> omega
  · refine ⟨-1,-1,by decide,by decide,?_,?_⟩ <;>
      simp [step,binaryOdd,multiplier,ha,hb] <;> omega

theorem coordinate_bound {x y d : ℤ} {m : ℕ}
    (h : 2*y = (m : ℤ)*x+d) (hd : d.natAbs ≤ 1) :
    2*y.natAbs ≤ m*x.natAbs+1 := by
  calc
    2*y.natAbs = (2*y).natAbs := by rw [Int.natAbs_mul]; rfl
    _ = ((m : ℤ)*x+d).natAbs := by rw [h]
    _ ≤ ((m : ℤ)*x).natAbs+d.natAbs := Int.natAbs_add_le _ _
    _ ≤ m*x.natAbs+1 := by
      rw [Int.natAbs_mul]
      simpa using Nat.add_le_add_left hd (m*x.natAbs)

theorem step_height (z : Point) :
    2 * height (step z) ≤ multiplier (binaryOdd z) * height z + 1 := by
  obtain ⟨c,d,hc,hd,ha,hb⟩ := step_equations z
  have hA := coordinate_bound ha hc
  have hB := coordinate_bound hb hd
  have h1 : z.1.natAbs ≤ height z := le_max_left _ _
  have h2 : z.2.natAbs ≤ height z := le_max_right _ _
  have hA' := hA.trans (Nat.add_le_add_right
    (Nat.mul_le_mul_left (multiplier (binaryOdd z)) h1) 1)
  have hB' := hB.trans (Nat.add_le_add_right
    (Nat.mul_le_mul_left (multiplier (binaryOdd z)) h2) 1)
  unfold height
  rcases le_total (step z).1.natAbs (step z).2.natAbs with h | h
  · rw [max_eq_right h]
    exact hB'
  · rw [max_eq_left h]
    exact hA'

def oddCount (w : ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | n + 1 => oddCount w n + if w n then 1 else 0

/-- Integer numerator of the adjusted homogeneous growth product. -/
def adjusted (K : ℕ) (w : ℕ → Bool) : ℕ → ℕ
  | 0 => 1
  | n + 1 => (K+1) * multiplier (w n) * adjusted K w n

theorem adjusted_eq (K : ℕ) (w : ℕ → Bool) (n : ℕ) :
    adjusted K w n = (K+1)^n * 3^oddCount w n := by
  induction n with
  | zero => simp [adjusted,oddCount]
  | succ n ih =>
    rw [adjusted, ih, oddCount]
    cases w n <;> simp [multiplier,pow_succ] <;> ring

theorem adjusted_pos (K : ℕ) (w : ℕ → Bool) (n : ℕ) :
    0 < adjusted K w n := by
  rw [adjusted_eq]
  positivity


/-- Exact logarithm of the adjusted homogeneous numerator. This is a
finite identity, independent of any dimension or limiting hypothesis. -/
theorem adjusted_log (K : ℕ) (w : ℕ → Bool) (n : ℕ) :
    Real.log (adjusted K w n : ℝ) =
      (n : ℝ) * Real.log ((K : ℝ) + 1) +
        (oddCount w n : ℝ) * Real.log 3 := by
  rw [adjusted_eq]
  push_cast
  rw [Real.log_mul (by positivity) (by positivity),
    Real.log_pow, Real.log_pow]

/-- A positive integer deficit test is exactly a tilted logarithmic
inequality. The zero threshold is treated separately in Subcritical. -/
theorem adjusted_power_lt_iff_log (K C n : ℕ) (w : ℕ → Bool)
    (hK : 0 < K) (hC : 0 < C) :
    C * adjusted K w n < (2*K)^n ↔
      Real.log (C : ℝ) +
        ((oddCount w n : ℝ) * Real.log 3 - (n : ℝ) * Real.log 2) +
        (n : ℝ) * (Real.log ((K : ℝ) + 1) - Real.log (K : ℝ)) < 0 := by
  have hk : 0 < (K : ℝ) := by exact_mod_cast hK
  have hc : 0 < (C : ℝ) := by exact_mod_cast hC
  have ha : 0 < (adjusted K w n : ℝ) := by
    exact_mod_cast adjusted_pos K w n
  have hcast : C * adjusted K w n < (2*K)^n ↔
      (C : ℝ) * (adjusted K w n : ℝ) < (2 * (K : ℝ))^n := by
    norm_cast
  rw [hcast, ← Real.log_lt_log_iff (mul_pos hc ha)
    (by positivity : 0 < (2 * (K : ℝ))^n)]
  rw [Real.log_mul (ne_of_gt hc) (ne_of_gt ha), adjusted_log,
    Real.log_pow, Real.log_mul (by norm_num : (2 : ℝ) ≠ 0) (ne_of_gt hk)]
  constructor <;> intro h <;> linarith

#print axioms adjusted_log
#print axioms adjusted_power_lt_iff_log

/-- A single large-height step: absorb the bounded correction by a relative factor (K+1)/K. -/
theorem step_large {K x y m B : ℕ} (hm : 1 ≤ m) (hK : K*B ≤ x)
    (h : 2*y ≤ m*x+B) :
    (2*K)*y ≤ ((K+1)*m)*x := by
  have hmul : x ≤ m*x := by
    simpa using Nat.mul_le_mul_right x hm
  have hk : K*B ≤ m*x := hK.trans hmul
  calc
    (2*K)*y = K*(2*y) := by ring
    _ ≤ K*(m*x+B) := Nat.mul_le_mul_left K h
    _ = K*m*x+K*B := by ring
    _ ≤ K*m*x+m*x := Nat.add_le_add_left hk _
    _ = ((K+1)*m)*x := by ring

/-- Shifted finite product inequality, with no division or real-valued logs. -/
theorem tail_product_bound (w : ℕ → Bool) (h : ℕ → ℕ)
    (K N B : ℕ)
    (hstep : ∀ i, 2*h (i+1) ≤ multiplier (w i)*h i+B)
    (hlarge : ∀ i, N ≤ i → K*B ≤ h i) (t : ℕ) :
    (2*K)^(N+t)*h (N+t)*adjusted K w N ≤
      (2*K)^N*h N*adjusted K w (N+t) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hs := step_large (Nat.succ_le_iff.mpr (multiplier_pos (w (N+t))))
      (hlarge (N+t) (by omega)) (hstep (N+t))
    rw [Nat.add_succ]
    calc
      (2*K)^(N+t+1)*h (N+t+1)*adjusted K w N =
          ((2*K)^(N+t)*((2*K)*h (N+t+1)))*adjusted K w N := by
            rw [pow_succ]; ring
      _ ≤ ((2*K)^(N+t)*(((K+1)*multiplier (w (N+t)))*h (N+t)))*
            adjusted K w N :=
          Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hs)
      _ = ((K+1)*multiplier (w (N+t)))*
            ((2*K)^(N+t)*h (N+t)*adjusted K w N) := by ring
      _ ≤ ((K+1)*multiplier (w (N+t)))*
            ((2*K)^N*h N*adjusted K w (N+t)) :=
          Nat.mul_le_mul_left _ ih
      _ = (2*K)^N*h N*adjusted K w (N+t+1) := by
          rw [adjusted]; ring

/-- Exact arithmetic counterpart of a strictly negative lower growth exponent.
The outer K fixes a single gap from the critical slope. The constants C and N
are arbitrary, so there are arbitrarily late arbitrarily strong deficits. -/
def Subcritical (w : ℕ → Bool) : Prop :=
  ∃ K : ℕ, 0 < K ∧ ∀ C N : ℕ, ∃ n : ℕ, N ≤ n ∧
    C * adjusted K w n < (2*K)^n


/-- The adjustment tilt is strictly positive for a positive integer K. -/
theorem adjusted_tilt_pos (K : ℕ) (hK : 0 < K) :
    0 < Real.log ((K : ℝ) + 1) - Real.log (K : ℝ) := by
  have hk : 0 < (K : ℝ) := by exact_mod_cast hK
  exact sub_pos.mpr ((Real.log_lt_log_iff hk (by positivity)).mpr (by linarith))

/-- The positive adjustment tilt can be made arbitrarily small. -/
theorem exists_adjusted_tilt_lt (ε : ℝ) (hε : 0 < ε) :
    ∃ K : ℕ, 0 < K ∧
      Real.log ((K : ℝ) + 1) - Real.log (K : ℝ) < ε := by
  obtain ⟨K, hK⟩ := exists_nat_gt (1 / ε)
  have hk : 0 < (K : ℝ) := (by positivity : 0 < 1 / ε).trans hK
  have hkn : 0 < K := by exact_mod_cast hk
  refine ⟨K, hkn, ?_⟩
  have hprod : 1 < (K : ℝ) * ε := (div_lt_iff₀ hε).mp hK
  have hrec : 1 / (K : ℝ) < ε := (div_lt_iff₀ hk).mpr (by
    simpa [mul_comm] using hprod)
  rw [← Real.log_div (ne_of_gt (show 0 < (K : ℝ) + 1 by positivity)) (ne_of_gt hk)]
  have hb := Real.log_le_sub_one_of_pos
    (show 0 < ((K : ℝ) + 1) / (K : ℝ) by positivity)
  have he : ((K : ℝ) + 1) / (K : ℝ) - 1 = 1 / (K : ℝ) := by
    field_simp [ne_of_gt hk] <;> ring
  rw [he] at hb
  exact hb.trans_lt hrec

/-- A strict negative lower homogeneous rate, expressed as a fixed
linear deficit at arbitrarily late times. This is the quantified
bridge; the identification with Filter.liminf is a separate step. -/
theorem subcritical_iff_linear_log_deficit (w : ℕ → Bool) :
    Subcritical w ↔ ∃ ε : ℝ, 0 < ε ∧ ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧
      (oddCount w n : ℝ) * Real.log 3 - (n : ℝ) * Real.log 2 <
        -(n : ℝ) * ε := by
  constructor
  · rintro ⟨K, hK, hdef⟩
    refine ⟨Real.log ((K : ℝ) + 1) - Real.log (K : ℝ),
      adjusted_tilt_pos K hK, ?_⟩
    intro N
    obtain ⟨n, hn, hd⟩ := hdef 1 N
    have hh := (adjusted_power_lt_iff_log K 1 n w hK (by decide)).mp hd
    simp only [Nat.cast_one, Real.log_one, zero_add] at hh
    exact ⟨n, hn, by linarith⟩
  · rintro ⟨ε, hε, hdef⟩
    obtain ⟨K, hK, ht⟩ := exists_adjusted_tilt_lt (ε / 2) (by linarith)
    refine ⟨K, hK, ?_⟩
    intro C N
    by_cases hC : C = 0
    · subst C
      refine ⟨N, le_rfl, ?_⟩
      simp only [zero_mul]
      exact pow_pos (by omega) _
    · have hc : 0 < C := by omega
      obtain ⟨L, hL⟩ := exists_nat_gt (Real.log (C : ℝ) / (ε / 2))
      obtain ⟨n, hn, hd⟩ := hdef (max N L)
      have hnL : L ≤ n := (le_max_right N L).trans hn
      have hnL' : (L : ℝ) ≤ (n : ℝ) := by exact_mod_cast hnL
      have hlog : Real.log (C : ℝ) < (n : ℝ) * (ε / 2) :=
        (div_lt_iff₀ (show 0 < ε / 2 by linarith)).mp (hL.trans_le hnL')
      have htilt := mul_le_mul_of_nonneg_left ht.le (Nat.cast_nonneg n : 0 ≤ (n : ℝ))
      refine ⟨n, (le_max_left N L).trans hn, ?_⟩
      apply (adjusted_power_lt_iff_log K C n w hK hc).mpr
      linarith

#print axioms adjusted_tilt_pos
#print axioms exists_adjusted_tilt_lt
#print axioms subcritical_iff_linear_log_deficit

/-- A prefix contains at most its length many ones. -/
theorem oddCount_le_index (w : ℕ → Bool) (n : ℕ) : oddCount w n ≤ n := by
  induction n with
  | zero => simp [oddCount]
  | succ n ih =>
    cases h : w n <;> simp [oddCount, h] <;> omega

/-- Normalized homogeneous logarithmic growth. At n=0 Lean division
sets this to zero; that isolated term does not affect the lower limit. -/
noncomputable def normalizedLogRate (w : ℕ → Bool) (n : ℕ) : ℝ :=
  ((oddCount w n : ℝ) * Real.log 3 - (n : ℝ) * Real.log 2) / (n : ℝ)

/-- Uniform two-sided bounds needed for real-valued filter lower limits. -/
theorem normalizedLogRate_bounds (w : ℕ → Bool) (n : ℕ) :
    -Real.log 2 ≤ normalizedLogRate w n ∧ normalizedLogRate w n ≤ Real.log 3 := by
  have h2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h3 : 0 ≤ Real.log 3 := Real.log_nonneg (by norm_num)
  by_cases hn : n = 0
  · subst n
    simp [normalizedLogRate, h3, h2]
  · have hp : 0 < (n : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hn
    have hs : (oddCount w n : ℝ) ≤ (n : ℝ) := by
      exact_mod_cast oddCount_le_index w n
    have hnon : 0 ≤ (oddCount w n : ℝ) * Real.log 3 :=
      mul_nonneg (Nat.cast_nonneg _) h3
    have hmul := mul_le_mul_of_nonneg_right hs h3
    have hn2 := mul_nonneg hp.le h2
    unfold normalizedLogRate
    constructor
    · apply (le_div_iff₀ hp).2
      linarith [show -Real.log 2 * (n : ℝ) = -(n : ℝ) * Real.log 2 by ring]
    · apply (div_le_iff₀ hp).2
      linarith [mul_comm (Real.log 3) (n : ℝ)]

/-- The existing integer deficit criterion is exactly negativity of the
real lower homogeneous logarithmic growth exponent. No fiber dimension
formula is assumed here. -/
theorem subcritical_iff_liminf_normalizedLogRate (w : ℕ → Bool) :
    Subcritical w ↔ Filter.liminf (normalizedLogRate w) Filter.atTop < 0 := by
  have hb : Filter.IsBoundedUnder (· ≥ ·) Filter.atTop (normalizedLogRate w) :=
    Filter.isBoundedUnder_of_eventually_ge
      (Filter.Eventually.of_forall fun n => (normalizedLogRate_bounds w n).1)
  have hc : Filter.IsCoboundedUnder (· ≥ ·) Filter.atTop (normalizedLogRate w) :=
    Filter.isCoboundedUnder_ge_of_eventually_le Filter.atTop
      (Filter.Eventually.of_forall fun n => (normalizedLogRate_bounds w n).2)
  rw [subcritical_iff_linear_log_deficit]
  constructor
  · rintro ⟨ε, hε, hdef⟩
    have hf : ∃ᶠ n in Filter.atTop, normalizedLogRate w n ≤ -ε := by
      apply Filter.frequently_atTop.mpr
      intro N
      obtain ⟨n, hn, hd⟩ := hdef (max N 1)
      have hn1 : 1 ≤ n := (le_max_right N 1).trans hn
      have hp : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
      refine ⟨n, (le_max_left N 1).trans hn, ?_⟩
      unfold normalizedLogRate
      apply (div_le_iff₀ hp).2
      linarith [show -ε * (n : ℝ) = -(n : ℝ) * ε by ring]
    exact (Filter.liminf_le_of_frequently_le hf hb).trans_lt (by linarith)
  · intro hl
    let ε : ℝ := -Filter.liminf (normalizedLogRate w) Filter.atTop / 2
    have hε : 0 < ε := by dsimp [ε]; linarith
    have hlt : Filter.liminf (normalizedLogRate w) Filter.atTop < -ε := by
      dsimp [ε]
      linarith
    have hf := Filter.frequently_lt_of_liminf_lt hc hlt
    refine ⟨ε, hε, ?_⟩
    intro N
    obtain ⟨n, hn, hd⟩ := Filter.frequently_atTop.mp hf (max N 1)
    have hn1 : 1 ≤ n := (le_max_right N 1).trans hn
    have hp : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
    unfold normalizedLogRate at hd
    have he := (div_lt_iff₀ hp).mp hd
    exact ⟨n, (le_max_left N 1).trans hn,
      by linarith [show -ε * (n : ℝ) = -(n : ℝ) * ε by ring]⟩

#print axioms oddCount_le_index
#print axioms normalizedLogRate_bounds
#print axioms subcritical_iff_liminf_normalizedLogRate

theorem bounded_error_returns (B : ℕ) (hB : 0 < B) (w : ℕ → Bool) (h : ℕ → ℕ)
    (hstep : ∀ i, 2*h (i+1) ≤ multiplier (w i)*h i+B)
    (hsub : Subcritical w) :
    ∃ K : ℕ, 0 < K ∧ ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ h n < K := by
  obtain ⟨K,hK,hdef⟩ := hsub
  have hKB := Nat.mul_pos hK hB
  refine ⟨K*B,hKB,?_⟩
  intro N
  by_contra hn
  have hlarge : ∀ i, N ≤ i → K*B ≤ h i := by
    intro i hi
    by_contra hh
    exact hn ⟨i,hi,by omega⟩
  obtain ⟨n,hnN,hsmall⟩ := hdef ((2*K)^N*h N) N
  obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le hnN
  subst n
  have hb := tail_product_bound w h K N B hstep hlarge t
  have hh : 1 ≤ h (N+t) := by
    have hp := hlarge (N+t) (by omega)
    omega
  have ha : 1 ≤ adjusted K w N := by
    have hp := adjusted_pos K w N
    omega
  have hleft : (2*K)^(N+t) ≤
      (2*K)^(N+t)*h (N+t)*adjusted K w N := by
    calc
      (2*K)^(N+t) = (2*K)^(N+t)*1 := by simp
      _ ≤ (2*K)^(N+t)*h (N+t) := Nat.mul_le_mul_left _ hh
      _ = (2*K)^(N+t)*h (N+t)*1 := by simp
      _ ≤ (2*K)^(N+t)*h (N+t)*adjusted K w N :=
        Nat.mul_le_mul_left _ ha
  exact (not_lt_of_ge (hleft.trans hb)) hsmall

theorem subcritical_returns (w : ℕ → Bool) (h : ℕ → ℕ)
    (hstep : ∀ i, 2*h (i+1) ≤ multiplier (w i)*h i+1)
    (hsub : Subcritical w) :
    ∃ K : ℕ, 0 < K ∧ ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ h n < K :=
  bounded_error_returns 1 (by decide) w h hstep hsub

/-- A repeated integer state is the finite witness for eventual periodicity. -/
def EventuallyPeriodic (z : Point) : Prop :=
  ∃ i j : ℕ, i < j ∧ orbit z i = orbit z j

theorem repeat_persists {z : Point} {i j : ℕ}
    (h : orbit z i = orbit z j) (t : ℕ) :
    orbit z (i+t) = orbit z (j+t) := by
  induction t with
  | zero => simpa using h
  | succ t ih => exact congrArg step ih

theorem finite_height_box (K : ℕ) : {z : Point | height z < K}.Finite := by
  have hf := (Set.finite_Icc (-(K : ℤ)) (K : ℤ)).prod
    (Set.finite_Icc (-(K : ℤ)) (K : ℤ))
  apply hf.subset
  intro z hz
  change height z < K at hz
  have ha : z.1.natAbs < K := lt_of_le_of_lt (le_max_left _ _) hz
  have hb : z.2.natAbs < K := lt_of_le_of_lt (le_max_right _ _) hz
  change (-(K : ℤ) ≤ z.1 ∧ z.1 ≤ (K : ℤ)) ∧
    (-(K : ℤ) ≤ z.2 ∧ z.2 ≤ (K : ℤ))
  rcases Int.natAbs_eq z.1 with ha' | ha' <;>
    rcases Int.natAbs_eq z.2 with hb' | hb' <;> omega

theorem repeat_of_returns (f : ℕ → Point) (K : ℕ)
    (hr : ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ height (f n) < K) :
    ∃ i j : ℕ, i < j ∧ f i = f j := by
  classical
  by_contra hn
  have hinj : Function.Injective f := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact False.elim (hn ⟨i,j,h,he⟩)
    · exact h
    · exact False.elim (hn ⟨j,i,h,he.symm⟩)
  have hf : (f ⁻¹' {p : Point | height p < K}).Finite :=
    Set.Finite.preimage hinj.injOn (finite_height_box K)
  obtain ⟨N,hN⟩ := hf.bddAbove
  obtain ⟨n,hnN,hnK⟩ := hr (N+1)
  have hle : n ≤ N := hN (show n ∈ f ⁻¹' {p : Point | height p < K} from hnK)
  omega

theorem periodic_of_returns (z : Point) (K : ℕ)
    (hr : ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ height (orbit z n) < K) :
    EventuallyPeriodic z :=
  repeat_of_returns (orbit z) K hr

/-- The integer-power version of the critical fiber dimension theorem. -/
theorem subcritical_eventuallyPeriodic (z : Point)
    (hsub : Subcritical (code z)) : EventuallyPeriodic z := by
  obtain ⟨K,_,hK⟩ := subcritical_returns (code z) (fun i => height (orbit z i))
    (fun i => step_height (orbit z i)) hsub
  exact periodic_of_returns z K hK

#print axioms subcritical_eventuallyPeriodic


/-! Finite lattice polarity and complete axis invariance, manuscript
Theorem thm:pol. These statements concern the existing integer-pair map. -/

/-- Each scalar axis is completely invariant, not merely forward invariant. -/
theorem step_axes_iff (z : Point) :
    ((step z).1 = 0 ↔ z.1 = 0) ∧
    ((step z).2 = 0 ↔ z.2 = 0) ∧
    ((step z).1 = (step z).2 ↔ z.1 = z.2) := by
  rcases z with ⟨a,b⟩
  have ha01 := Int.emod_two_eq_zero_or_one a
  have hb01 := Int.emod_two_eq_zero_or_one b
  by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0 <;>
    simp [step,ha,hb] <;> omega

/-- Every nonzero linear polarity factor retains its strict sign. -/
theorem step_polarity_factors (z : Point) :
    (0 < 2*z.1-z.2 → 0 < 2*(step z).1-(step z).2) ∧
    (2*z.1-z.2 < 0 → 2*(step z).1-(step z).2 < 0) ∧
    (0 < z.1-2*z.2 → 0 < (step z).1-2*(step z).2) ∧
    (z.1-2*z.2 < 0 → (step z).1-2*(step z).2 < 0) ∧
    (0 < z.1+z.2 → 0 < (step z).1+(step z).2) ∧
    (z.1+z.2 < 0 → (step z).1+(step z).2 < 0) := by
  rcases z with ⟨a,b⟩
  have ha01 := Int.emod_two_eq_zero_or_one a
  have hb01 := Int.emod_two_eq_zero_or_one b
  by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0
  all_goals
    simp only [step,ha,hb,if_true,if_false,Prod.fst,Prod.snd]
    omega

def cubicPolarity (z : Point) : ℤ :=
  (2*z.1-z.2)*(z.1-2*z.2)*(z.1+z.2)

/-- Both strict polarity sectors are forward invariant. Neutral points
can enter the negative sector, so the negative implication is not reversed. -/
theorem step_polarity (z : Point) :
    (0 < cubicPolarity z → 0 < cubicPolarity (step z)) ∧
    (cubicPolarity z < 0 → cubicPolarity (step z) < 0) := by
  obtain ⟨hp₁,hn₁,hp₂,hn₂,hp₃,hn₃⟩ := step_polarity_factors z
  constructor
  · intro h
    unfold cubicPolarity at h ⊢
    rcases mul_pos_iff.mp h with ⟨h₁,h₃⟩ | ⟨h₁,h₃⟩
    · rcases mul_pos_iff.mp h₁ with ⟨ha,hb⟩ | ⟨ha,hb⟩
      · exact mul_pos (mul_pos (hp₁ ha) (hp₂ hb)) (hp₃ h₃)
      · exact mul_pos (mul_pos_of_neg_of_neg (hn₁ ha) (hn₂ hb)) (hp₃ h₃)
    · rcases mul_neg_iff.mp h₁ with ⟨ha,hb⟩ | ⟨ha,hb⟩
      · exact mul_pos_of_neg_of_neg (mul_neg_of_pos_of_neg (hp₁ ha) (hn₂ hb)) (hn₃ h₃)
      · exact mul_pos_of_neg_of_neg (mul_neg_of_neg_of_pos (hn₁ ha) (hp₂ hb)) (hn₃ h₃)
  · intro h
    unfold cubicPolarity at h ⊢
    rcases mul_neg_iff.mp h with ⟨h₁,h₃⟩ | ⟨h₁,h₃⟩
    · rcases mul_pos_iff.mp h₁ with ⟨ha,hb⟩ | ⟨ha,hb⟩
      · exact mul_neg_of_pos_of_neg (mul_pos (hp₁ ha) (hp₂ hb)) (hn₃ h₃)
      · exact mul_neg_of_pos_of_neg (mul_pos_of_neg_of_neg (hn₁ ha) (hn₂ hb)) (hn₃ h₃)
    · rcases mul_neg_iff.mp h₁ with ⟨ha,hb⟩ | ⟨ha,hb⟩
      · exact mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (hp₁ ha) (hn₂ hb)) (hp₃ h₃)
      · exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (hn₁ ha) (hp₂ hb)) (hp₃ h₃)

#print axioms step_axes_iff
#print axioms step_polarity_factors
#print axioms step_polarity


/-- The first non-even input on any of the three neutral lines goes
strictly negative. All three lines are handled directly, without
assuming a rotation-equivariance theorem. -/
theorem neutral_odd_step (z : Point) (h : cubicPolarity z = 0)
    (he : ¬ (z.1 % 2 = 0 ∧ z.2 % 2 = 0)) :
    cubicPolarity (step z) < 0 := by
  rcases z with ⟨a,b⟩
  have ha01 := Int.emod_two_eq_zero_or_one a
  have hb01 := Int.emod_two_eq_zero_or_one b
  unfold cubicPolarity at h ⊢
  simp only [Prod.fst, Prod.snd] at h he
  have hl : (2*a-b = 0 ∨ a-2*b = 0) ∨ a+b = 0 := by
    rcases mul_eq_zero.mp h with h | h
    · exact Or.inl (mul_eq_zero.mp h)
    · exact Or.inr h
  by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0
  · exact False.elim (he ⟨ha,hb⟩)
  · have hab : a = 2*b := by rcases hl with (h|h)|h <;> omega
    simp only [step,ha,hb,if_true,if_false,Prod.fst,Prod.snd]
    by_cases hp : 0 < b
    · exact mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by omega) (by omega)) (by omega)
    · exact mul_neg_of_pos_of_neg (mul_pos_of_neg_of_neg (by omega) (by omega)) (by omega)
  · have hab : b = 2*a := by rcases hl with (h|h)|h <;> omega
    simp only [step,ha,hb,if_true,if_false,Prod.fst,Prod.snd]
    by_cases hp : 0 < a
    · exact mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by omega) (by omega)) (by omega)
    · exact mul_neg_of_pos_of_neg (mul_pos (by omega) (by omega)) (by omega)
  · have hab : a+b = 0 := by rcases hl with (h|h)|h <;> omega
    simp only [step,ha,hb,if_true,if_false,Prod.fst,Prod.snd]
    by_cases hp : 0 < a
    · exact mul_neg_of_pos_of_neg (mul_pos (by omega) (by omega)) (by omega)
    · exact mul_neg_of_pos_of_neg (mul_pos_of_neg_of_neg (by omega) (by omega)) (by omega)

/-- An even step from a nonzero neutral point stays neutral and
nonzero and strictly decreases the integer height. -/
theorem neutral_even_step (z : Point) (hz : z ≠ (0,0))
    (h : cubicPolarity z = 0)
    (he : z.1 % 2 = 0 ∧ z.2 % 2 = 0) :
    cubicPolarity (step z) = 0 ∧
      height (step z) < height z ∧ step z ≠ (0,0) := by
  rcases z with ⟨a,b⟩
  obtain ⟨ha,hb⟩ := he
  change a % 2 = 0 at ha
  change b % 2 = 0 at hb
  have hna : a.natAbs ≤ height (a,b) := le_max_left _ _
  have hnb : b.natAbs ≤ height (a,b) := le_max_right _ _
  have hge : 2 ≤ height (a,b) := by
    by_contra hh
    have ha0 : a = 0 := by
      rcases Int.natAbs_eq a with e|e <;> omega
    have hb0 : b = 0 := by
      rcases Int.natAbs_eq b with e|e <;> omega
    exact hz (by simp [ha0,hb0])
  have hb0 : binaryOdd (a,b) = false := by simp [binaryOdd,ha,hb]
  have hbound := step_height (a,b)
  rw [hb0] at hbound
  simp [multiplier] at hbound
  refine ⟨?_, by omega, ?_⟩
  · unfold cubicPolarity at h ⊢
    simp only [Prod.fst,Prod.snd] at h
    simp only [step,ha,hb,if_true,Prod.fst,Prod.snd]
    rcases mul_eq_zero.mp h with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact mul_eq_zero.mpr (Or.inl (mul_eq_zero.mpr (Or.inl (by omega))))
      · exact mul_eq_zero.mpr (Or.inl (mul_eq_zero.mpr (Or.inr (by omega))))
    · exact mul_eq_zero.mpr (Or.inr (by omega))
  · intro hstep
    have hx := (step_axes_iff (a,b)).1.mp (congrArg Prod.fst hstep)
    have hy := (step_axes_iff (a,b)).2.1.mp (congrArg Prod.snd hstep)
    exact hz (Prod.ext hx hy)

private theorem polarity_orbit_from_step (z : Point) (n : ℕ) :
    orbit (step z) n = orbit z (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg step ih

/-- Every nonzero neutral integer point eventually enters negative
polarity, the remaining clause of manuscript Theorem thm:pol. -/
theorem neutral_eventually_negative (z : Point) (hz : z ≠ (0,0))
    (h : cubicPolarity z = 0) :
    ∃ n : ℕ, cubicPolarity (orbit z n) < 0 := by
  have aux (k : ℕ) : ∀ p : Point, height p < k → p ≠ (0,0) →
      cubicPolarity p = 0 → ∃ n : ℕ, cubicPolarity (orbit p n) < 0 := by
    induction k with
    | zero =>
      intro p hp
      omega
    | succ k ih =>
      intro p hp hn hc
      by_cases he : p.1 % 2 = 0 ∧ p.2 % 2 = 0
      · obtain ⟨hc',hd,hn'⟩ := neutral_even_step p hn hc he
        obtain ⟨n,hnn⟩ := ih (step p) (by omega) hn' hc'
        exact ⟨n+1, by rw [← polarity_orbit_from_step]; exact hnn⟩
      · exact ⟨1, neutral_odd_step p hc he⟩
  exact aux (height z + 1) z (by omega) hz h

#print axioms neutral_odd_step
#print axioms neutral_even_step
#print axioms neutral_eventually_negative


/-! Exact colored affine realization (manuscript lem:cert).
The four constructors encode the actual Eisenstein residue representatives
in the basis 1, omega. No assumption of a scalar axis is made. -/

inductive CarryColor where
  | zero | one | omega | omegaSq
  deriving DecidableEq

def colorOf (z : Point) : CarryColor :=
  if z.1 % 2 = 0 then
    if z.2 % 2 = 0 then .zero else .omega
  else
    if z.2 % 2 = 0 then .one else .omegaSq

def colorCorrection : CarryColor → Point
  | .zero => (0,0)
  | .one => (1,0)
  | .omega => (0,1)
  | .omegaSq => (-1,-1)

def colorMul : CarryColor → ℤ
  | .zero => 1
  | _ => 3

/-- The two cleared equations characterize exactly one legal colored step. -/
theorem colored_branch_iff (c : CarryColor) (x y : Point) :
    (colorMul c * x.1 + (colorCorrection c).1 = 2*y.1 ∧
      colorMul c * x.2 + (colorCorrection c).2 = 2*y.2) ↔
      colorOf x = c ∧ step x = y := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨u,v⟩
  have ha01 := Int.emod_two_eq_zero_or_one a
  have hb01 := Int.emod_two_eq_zero_or_one b
  cases c <;> by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0 <;>
    simp [colorMul,colorCorrection,colorOf,step,ha,hb,Prod.mk.injEq] <;> omega

def colorScale : List CarryColor → ℤ
  | [] => 1
  | c :: w => colorScale w * colorMul c

def colorOddCount : List CarryColor → ℕ
  | [] => 0
  | c :: w => colorOddCount w + (if c = .zero then 0 else 1)

theorem colorScale_eq (w : List CarryColor) :
    colorScale w = (3:ℤ)^colorOddCount w := by
  induction w with
  | nil => simp [colorScale,colorOddCount]
  | cons c w ih =>
    cases c <;> simp [colorScale,colorOddCount,colorMul,ih,pow_succ]

theorem colorScale_odd (w : List CarryColor) : colorScale w % 2 = 1 := by
  induction w with
  | nil => decide
  | cons c w ih =>
    rw [colorScale,Int.mul_emod,ih]
    cases c <;> decide

/-- Recursive carry: the first correction is multiplied by the scale of
the remaining word, and the remaining carry is shifted by one binary digit. -/
def colorCarry : List CarryColor → Point
  | [] => (0,0)
  | c :: w =>
      (colorScale w * (colorCorrection c).1 + 2*(colorCarry w).1,
       colorScale w * (colorCorrection c).2 + 2*(colorCarry w).2)

def coloredAffine (w : List CarryColor) (x y : Point) : Prop :=
  colorScale w*x.1 + (colorCarry w).1 = (2:ℤ)^w.length*y.1 ∧
  colorScale w*x.2 + (colorCarry w).2 = (2:ℤ)^w.length*y.2

/-- Follow the prescribed ordered word, with no freedom in the states. -/
def coloredFollows : List CarryColor → Point → Point → Prop
  | [], x, y => x = y
  | c :: w, x, y => colorOf x = c ∧ coloredFollows w (step x) y

private theorem colored_affine_strip (a m c b x y : ℤ) (n : ℕ)
    (ha : a % 2 = 1) :
    (a*m)*x+(a*c+2*b) = (2:ℤ)^(n+1)*y ↔
      ∃ v : ℤ, m*x+c = 2*v ∧ a*v+b = (2:ℤ)^n*y := by
  constructor
  · intro h
    have he : a*(m*x+c) = 2*((2:ℤ)^n*y-b) := by
      calc
        a*(m*x+c) = (a*m)*x+(a*c+2*b)-2*b := by ring
        _ = (2:ℤ)^(n+1)*y-2*b := by rw [h]
        _ = _ := by rw [pow_succ]; ring
    have hu : m*x+c = 2*((2:ℤ)^n*y-b-(a/2)*(m*x+c)) := by
      calc
        m*x+c = (a-2*(a/2))*(m*x+c) := by
          rw [show a-2*(a/2) = 1 by omega,one_mul]
        _ = a*(m*x+c)-2*(a/2)*(m*x+c) := by ring
        _ = _ := by rw [he]; ring
    let v : ℤ := (m*x+c)/2
    have hv : m*x+c = 2*v := by dsimp [v]; omega
    have ht : 2*(a*v+b) = 2*((2:ℤ)^n*y) := by
      calc
        2*(a*v+b) = a*(2*v)+2*b := by ring
        _ = _ := by rw [← hv,he]; ring
    exact ⟨v,hv,by omega⟩
  · rintro ⟨v,hv,ht⟩
    calc
      (a*m)*x+(a*c+2*b) = a*(m*x+c)+2*b := by ring
      _ = 2*(a*v+b) := by rw [hv]; ring
      _ = (2:ℤ)^(n+1)*y := by rw [ht,pow_succ]; ring

/-- Full two-coordinate cleared affine equations are necessary AND
sufficient for realization of an arbitrary finite colored word. -/
theorem colored_affine_iff (w : List CarryColor) (x y : Point) :
    coloredAffine w x y ↔ coloredFollows w x y := by
  induction w generalizing x y with
  | nil =>
    simp [coloredAffine,colorScale,colorCarry,coloredFollows,Prod.ext_iff]
  | cons c w ih =>
    have ha := colorScale_odd w
    let strip := colored_affine_strip (colorScale w) (colorMul c)
    constructor
    · rintro ⟨h₁,h₂⟩
      obtain ⟨u,hu,htu⟩ := (strip (colorCorrection c).1 (colorCarry w).1
        x.1 y.1 w.length ha).mp h₁
      obtain ⟨v,hv,htv⟩ := (strip (colorCorrection c).2 (colorCarry w).2
        x.2 y.2 w.length ha).mp h₂
      obtain ⟨hc,hs⟩ := (colored_branch_iff c x (u,v)).mp ⟨hu,hv⟩
      refine ⟨hc, (ih (step x) y).mp ?_⟩
      rw [hs]
      exact ⟨htu,htv⟩
    · rintro ⟨hc,hw⟩
      have hs := (colored_branch_iff c x (step x)).mpr ⟨hc,rfl⟩
      have ht := (ih (step x) y).mpr hw
      exact ⟨(strip (colorCorrection c).1 (colorCarry w).1 x.1 y.1 w.length ha).mpr
        ⟨(step x).1,hs.1,ht.1⟩,
        (strip (colorCorrection c).2 (colorCarry w).2 x.2 y.2 w.length ha).mpr
        ⟨(step x).2,hs.2,ht.2⟩⟩

theorem colored_follows_endpoint (w : List CarryColor) (x y : Point)
    (h : coloredFollows w x y) : orbit x w.length = y := by
  induction w generalizing x with
  | nil => simpa [coloredFollows,orbit] using h
  | cons c w ih =>
    rw [List.length_cons, ← polarity_orbit_from_step]
    exact ih (step x) h.2

#print axioms colored_branch_iff
#print axioms colorScale_eq
#print axioms colorScale_odd
#print axioms colored_affine_iff
#print axioms colored_follows_endpoint


/-! Integer arithmetic of the carry triangle (manuscript thm:triangle).
The mass recursion uses precisely the suffix scale of the weight at
the current position. Convex geometry and finite counting are separate. -/

def colorMass (c : CarryColor) : List CarryColor → ℤ
  | [] => 0
  | d :: w => (if d = c then colorScale w else 0) + 2 * colorMass c w

theorem colorMass_nonneg (c : CarryColor) (w : List CarryColor) :
    0 ≤ colorMass c w := by
  induction w with
  | nil => simp [colorMass]
  | cons d w ih =>
    have hp : 0 < colorScale w := by rw [colorScale_eq]; positivity
    rw [colorMass]
    split <;> omega

/-- The two carry coordinates are exactly the differences of the three
labeled sums. Zero symbols contribute to neither side. -/
theorem colorCarry_partition (w : List CarryColor) :
    (colorCarry w).1 = colorMass .one w - colorMass .omegaSq w ∧
    (colorCarry w).2 = colorMass .omega w - colorMass .omegaSq w := by
  induction w with
  | nil => simp [colorCarry,colorMass]
  | cons c w ih =>
    cases c <;> constructor <;>
      simp [colorCarry,colorMass,colorCorrection,ih.1,ih.2] <;> ring

private theorem color_head_unique (a b : ℤ) (ha : a % 2 = 1) (hb : b % 2 = 1)
    (c d : CarryColor) (p q : Point)
    (h₁ : a*(colorCorrection c).1+2*p.1 = b*(colorCorrection d).1+2*q.1)
    (h₂ : a*(colorCorrection c).2+2*p.2 = b*(colorCorrection d).2+2*q.2) :
    c = d := by
  cases c <;> cases d <;> simp [colorCorrection] at h₁ h₂ ⊢ <;> omega

/-- Same length and homogeneous multiplier suffice for carry injectivity,
in particular for all colorings of a fixed binary itinerary. -/
theorem colorCarry_inj (w v : List CarryColor) (hl : w.length = v.length)
    (hs : colorScale w = colorScale v) (hc : colorCarry w = colorCarry v) :
    w = v := by
  induction w generalizing v with
  | nil =>
    cases v with
    | nil => rfl
    | cons d v => simp at hl
  | cons c w ih =>
    cases v with
    | nil => simp at hl
    | cons d v =>
      have h₁ := congrArg Prod.fst hc
      have h₂ := congrArg Prod.snd hc
      simp only [colorCarry,Prod.fst,Prod.snd] at h₁ h₂
      have hh : c = d := color_head_unique (colorScale w) (colorScale v)
        (colorScale_odd w) (colorScale_odd v) c d (colorCarry w) (colorCarry v) h₁ h₂
      subst d
      have hm : colorScale w = colorScale v := by
        simp only [colorScale] at hs
        cases c <;> simp [colorMul] at hs <;> omega
      rw [hm] at h₁ h₂
      have ht : colorCarry w = colorCarry v := Prod.ext (by omega) (by omega)
      exact congrArg (List.cons c) (ih v (by simpa using hl) hm ht)

def colorDenom (w : List CarryColor) : ℤ := (2:ℤ)^w.length - colorScale w

theorem colorDenom_ne_zero (w : List CarryColor) (hw : w ≠ []) :
    colorDenom w ≠ 0 := by
  cases w with
  | nil => exact (hw rfl).elim
  | cons c w =>
    have h := colorScale_odd (c::w)
    unfold colorDenom
    rw [List.length_cons,pow_succ]
    omega

/-- An integral return is equivalent to the two exact closing equations.
This does not impose that the indicated return length is the least period. -/
theorem colored_return_iff (w : List CarryColor) (x : Point) :
    coloredFollows w x x ↔
      colorDenom w*x.1 = (colorCarry w).1 ∧
      colorDenom w*x.2 = (colorCarry w).2 := by
  rw [← colored_affine_iff]
  unfold coloredAffine colorDenom
  simp only [sub_mul]
  omega

theorem colored_integral_return_iff (w : List CarryColor) :
    (∃ x : Point, coloredFollows w x x) ↔
      colorDenom w ∣ (colorCarry w).1 ∧ colorDenom w ∣ (colorCarry w).2 := by
  constructor
  · rintro ⟨x,hx⟩
    obtain ⟨ha,hb⟩ := (colored_return_iff w x).mp hx
    exact ⟨⟨x.1,ha.symm⟩,⟨x.2,hb.symm⟩⟩
  · rintro ⟨⟨a,ha⟩,⟨b,hb⟩⟩
    exact ⟨(a,b),(colored_return_iff w (a,b)).mpr ⟨ha.symm,hb.symm⟩⟩

/-- The three partition sums agree modulo the signed denominator exactly
when the word has an integral return. Signed divisibility is equivalent
to divisibility by its absolute value. -/
theorem colored_partition_return_iff (w : List CarryColor) :
    (∃ x : Point, coloredFollows w x x) ↔
      colorDenom w ∣ colorMass .one w - colorMass .omegaSq w ∧
      colorDenom w ∣ colorMass .omega w - colorMass .omegaSq w := by
  rw [colored_integral_return_iff,(colorCarry_partition w).1,(colorCarry_partition w).2]

#print axioms colorMass_nonneg
#print axioms colorCarry_partition
#print axioms colorCarry_inj
#print axioms colorDenom_ne_zero
#print axioms colored_return_iff
#print axioms colored_integral_return_iff
#print axioms colored_partition_return_iff


/-! Finite mass and axis facts for manuscript thm:triangle and cor:count.
No geometric identification or enumeration is asserted here. -/

theorem colorMass_zero_iff (c : CarryColor) (w : List CarryColor) :
    colorMass c w = 0 ↔ c ∉ w := by
  induction w with
  | nil => simp [colorMass]
  | cons d w ih =>
    have hp : 0 < colorScale w := by rw [colorScale_eq]; positivity
    have hn := colorMass_nonneg c w
    by_cases h : d = c
    · constructor
      · intro hz
        rw [colorMass, if_pos h] at hz
        omega
      · intro hnot
        exact False.elim (hnot (by simp [h]))
    · rw [colorMass, if_neg h, zero_add]
      have hm : c ∈ d :: w ↔ c ∈ w := by simp [Ne.symm h]
      rw [hm, ← ih]
      omega

/-- The scalar total of all nonzero-symbol weights, using the
same suffix-scale recursion as the individual masses. -/
def colorWeightSum : List CarryColor → ℤ
  | [] => 0
  | c :: w => (if c = .zero then 0 else colorScale w) + 2 * colorWeightSum w

theorem colorMass_total (w : List CarryColor) :
    colorMass .one w + colorMass .omega w + colorMass .omegaSq w =
      colorWeightSum w := by
  induction w with
  | nil => simp [colorMass,colorWeightSum]
  | cons c w ih =>
    cases c <;> simp [colorMass,colorWeightSum] <;> omega

/-- Disjoint color classes cannot have equal nonzero mass. The first
head assigned to either color contributes an odd suffix scale. -/
theorem colorMass_equal_zero (a b : CarryColor) (hab : a ≠ b)
    (w : List CarryColor) (he : colorMass a w = colorMass b w) :
    colorMass a w = 0 ∧ colorMass b w = 0 := by
  induction w with
  | nil => simp [colorMass]
  | cons d w ih =>
    have ho := colorScale_odd w
    by_cases ha : d = a
    · have hb : d ≠ b := fun h => hab (ha.symm.trans h)
      simp only [colorMass, if_pos ha, if_neg hb, zero_add] at he
      omega
    · by_cases hb : d = b
      · simp only [colorMass, if_neg ha, if_pos hb, zero_add] at he
        omega
      · have ht : colorMass a w = colorMass b w := by
          simp only [colorMass, if_neg ha, if_neg hb, zero_add] at he
          omega
        obtain ⟨h₁,h₂⟩ := ih ht
        simp [colorMass,ha,hb,h₁,h₂]

/-- The boundary congruence forces the total weight to be divisible
by the closing denominator whenever at least one color mass vanishes. -/
theorem colorPartition_boundary_dvd (w : List CarryColor)
    (h₁ : colorDenom w ∣ colorMass .one w - colorMass .omegaSq w)
    (h₂ : colorDenom w ∣ colorMass .omega w - colorMass .omegaSq w)
    (hz : colorMass .one w = 0 ∨ colorMass .omega w = 0 ∨
      colorMass .omegaSq w = 0) : colorDenom w ∣ colorWeightSum w := by
  obtain ⟨u,hu⟩ := h₁
  obtain ⟨v,hv⟩ := h₂
  rw [← colorMass_total]
  rcases hz with ha | hb | hg
  · refine ⟨v-2*u, ?_⟩
    calc
      _ = (colorMass .omega w - colorMass .omegaSq w) -
          2*(colorMass .one w - colorMass .omegaSq w) := by omega
      _ = _ := by rw [hu,hv]; ring
  · refine ⟨u-2*v, ?_⟩
    calc
      _ = (colorMass .one w - colorMass .omegaSq w) -
          2*(colorMass .omega w - colorMass .omegaSq w) := by omega
      _ = _ := by rw [hu,hv]; ring
  · refine ⟨u+v, ?_⟩
    calc
      _ = (colorMass .one w - colorMass .omegaSq w) +
          (colorMass .omega w - colorMass .omegaSq w) := by omega
      _ = _ := by rw [hu,hv]; ring

/-- An actual return on any of the three scalar axes has no mass
in the other two nonzero colors. The all-even origin is allowed. -/
theorem colored_return_axis_mass_zero (w : List CarryColor) (x : Point)
    (hx : coloredFollows w x x) :
    (x.2 = 0 → colorMass .omega w = 0 ∧ colorMass .omegaSq w = 0) ∧
    (x.1 = 0 → colorMass .one w = 0 ∧ colorMass .omegaSq w = 0) ∧
    (x.1 = x.2 → colorMass .one w = 0 ∧ colorMass .omega w = 0) := by
  obtain ⟨h₁,h₂⟩ := (colored_return_iff w x).mp hx
  rw [(colorCarry_partition w).1] at h₁
  rw [(colorCarry_partition w).2] at h₂
  refine ⟨?_,?_,?_⟩
  · intro h
    rw [h,mul_zero] at h₂
    exact colorMass_equal_zero .omega .omegaSq (by decide) w (by omega)
  · intro h
    rw [h,mul_zero] at h₁
    exact colorMass_equal_zero .one .omegaSq (by decide) w (by omega)
  · intro h
    rw [h] at h₁
    exact colorMass_equal_zero .one .omega (by decide) w (by omega)

#print axioms colorMass_zero_iff
#print axioms colorMass_total
#print axioms colorMass_equal_zero
#print axioms colorPartition_boundary_dvd
#print axioms colored_return_axis_mass_zero


/-! Nondegeneracy and uniqueness for the finite carry triangle.
These integer statements do not yet identify rational convex faces. -/

theorem colorWeightSum_pos (w : List CarryColor) (h : 0 < colorOddCount w) :
    0 < colorWeightSum w := by
  induction w with
  | nil => simp [colorOddCount] at h
  | cons c w ih =>
    have hn₁ := colorMass_nonneg .one w
    have hn₂ := colorMass_nonneg .omega w
    have hn₃ := colorMass_nonneg .omegaSq w
    have ht := colorMass_total w
    have hn : 0 ≤ colorWeightSum w := by omega
    have hp : 0 < colorScale w := by rw [colorScale_eq]; positivity
    cases c <;> simp [colorOddCount,colorWeightSum] at h ⊢ <;> omega

/-- A nonempty word has at most one integral returning point. The
empty word is excluded because every point returns in zero steps. -/
theorem colored_return_unique (w : List CarryColor) (x y : Point)
    (hw : w ≠ []) (hx : coloredFollows w x x) (hy : coloredFollows w y y) :
    x = y := by
  obtain ⟨hx₁,hx₂⟩ := (colored_return_iff w x).mp hx
  obtain ⟨hy₁,hy₂⟩ := (colored_return_iff w y).mp hy
  have hD := colorDenom_ne_zero w hw
  exact Prod.ext (mul_left_cancel₀ hD (hx₁.trans hy₁.symm))
    (mul_left_cancel₀ hD (hx₂.trans hy₂.symm))

/-- Distinct words of the same length and scale cannot yield the same
integral returning point. This is the integral part of distinctness
in manuscript thm:triangle, not yet the rational candidate statement. -/
theorem colored_return_word_unique (w v : List CarryColor) (x : Point)
    (hl : w.length = v.length) (hs : colorScale w = colorScale v)
    (hw : coloredFollows w x x) (hv : coloredFollows v x x) :
    w = v := by
  have hD : colorDenom w = colorDenom v := by
    simp only [colorDenom,hl,hs]
  obtain ⟨hw₁,hw₂⟩ := (colored_return_iff w x).mp hw
  obtain ⟨hv₁,hv₂⟩ := (colored_return_iff v x).mp hv
  rw [hD] at hw₁ hw₂
  exact colorCarry_inj w v hl hs
    (Prod.ext (hw₁.symm.trans hv₁) (hw₂.symm.trans hv₂))

#print axioms colorWeightSum_pos
#print axioms colored_return_unique
#print axioms colored_return_word_unique


/-! Indexed weights in manuscript eq:weights. Keep one entry for every
word position (zero for a position not assigned to the chosen color). -/

/-- Offset j records the binary place of the first symbol. -/
def colorIndexedTerms (c : CarryColor) (j : ℕ) : List CarryColor → List ℤ
  | [] => []
  | d :: w =>
    (if d = c then (2 : ℤ)^j * colorScale w else 0) ::
      colorIndexedTerms c (j+1) w

theorem colorIndexedTerms_sum (c : CarryColor) (j : ℕ) (w : List CarryColor) :
    (colorIndexedTerms c j w).sum = (2 : ℤ)^j * colorMass c w := by
  induction w generalizing j with
  | nil => simp [colorIndexedTerms,colorMass]
  | cons d w ih =>
    by_cases h : d = c <;>
      simp [colorIndexedTerms,colorMass,h,ih,pow_succ] <;> ring

/-- At position i the suffix odd count is exactly the exponent of 3
in the manuscript weight. The option is none out of bounds. -/
theorem colorIndexedTerms_get (c : CarryColor) (j : ℕ) (w : List CarryColor)
    (i : ℕ) :
    (colorIndexedTerms c j w)[i]? =
      (w[i]?).map (fun d =>
        if d = c then (2 : ℤ)^(j+i) * (3 : ℤ)^colorOddCount (w.drop (i+1))
        else 0) := by
  induction w generalizing j i with
  | nil => simp [colorIndexedTerms]
  | cons d w ih =>
    cases i with
    | zero => simp [colorIndexedTerms,colorScale_eq]
    | succ i =>
      change (colorIndexedTerms c (j+1) w)[i]? =
        (w[i]?).map (fun d =>
          if d = c then (2 : ℤ)^(j+(i+1)) * (3 : ℤ)^colorOddCount (w.drop (i+1))
          else 0)
      rw [ih (j+1) i]
      have he : j+1+i = j+(i+1) := by omega
      rw [he]

theorem colorMass_indexed (c : CarryColor) (w : List CarryColor) :
    (colorIndexedTerms c 0 w).sum = colorMass c w := by
  simpa using colorIndexedTerms_sum c 0 w

#print axioms colorIndexedTerms_sum
#print axioms colorIndexedTerms_get
#print axioms colorMass_indexed


/-! Convert manuscript positional weights to the ordinal among nonzero
symbols. The prefix count is zero-based; no assumption on D is needed. -/

theorem colorOddCount_at_nonzero (w : List CarryColor) (i : ℕ)
    (d : CarryColor) (hi : w[i]? = some d) (hd : d ≠ .zero) :
    colorOddCount w = colorOddCount (w.take i) + 1 +
      colorOddCount (w.drop (i+1)) := by
  induction w generalizing i with
  | nil => simp at hi
  | cons a w ih =>
    cases i with
    | zero =>
      have ha : a = d := by simpa using hi
      subst a
      simp [colorOddCount,hd] <;> omega
    | succ i =>
      have hh : w[i]? = some d := by simpa using hi
      have h := ih i hh
      change colorOddCount (a::w) =
        colorOddCount (a :: w.take i) + 1 + colorOddCount (w.drop (i+1))
      simp only [colorOddCount]
      omega

/-- At an occurrence of a nonzero color c, the suffix exponent is
s-1-r, where r counts the nonzero symbols strictly before this occurrence.
The binary position is i (or j+i when an offset is supplied). -/
theorem colorIndexedTerms_get_ordinal (c : CarryColor) (j : ℕ)
    (w : List CarryColor) (i : ℕ) (hi : w[i]? = some c)
    (hc : c ≠ .zero) :
    (colorIndexedTerms c j w)[i]? =
      some ((2 : ℤ)^(j+i) *
        (3 : ℤ)^(colorOddCount w - 1 - colorOddCount (w.take i))) := by
  have h := colorOddCount_at_nonzero w i c hi hc
  have he : colorOddCount (w.drop (i+1)) =
      colorOddCount w - 1 - colorOddCount (w.take i) := by omega
  rw [colorIndexedTerms_get, hi]
  simp [he]

#print axioms colorOddCount_at_nonzero
#print axioms colorIndexedTerms_get_ordinal


/-! Exact per-word boundary integrality, manuscript cor:count.
These are arithmetic criteria, not yet cardinality statements. -/

/-- On the edge with the third mass zero, a return exists precisely when
the total mass and the first mass are divisible by the signed denominator.
The endpoints are included; strict support is a separate condition. -/
theorem colored_edge_return_iff (w : List CarryColor)
    (hg : colorMass .omegaSq w = 0) :
    (∃ x : Point, coloredFollows w x x) ↔
      colorDenom w ∣ colorMass .one w ∧ colorDenom w ∣ colorWeightSum w := by
  simp only [colored_partition_return_iff, hg, sub_zero]
  have ht := colorMass_total w
  constructor
  · rintro ⟨ha,hb⟩
    refine ⟨ha, ?_⟩
    obtain ⟨a,ha⟩ := ha
    obtain ⟨b,hb⟩ := hb
    refine ⟨a+b, ?_⟩
    rw [← ht,hg,ha,hb]
    ring
  · rintro ⟨ha,hH⟩
    refine ⟨ha, ?_⟩
    obtain ⟨a,ha⟩ := ha
    obtain ⟨t,hh⟩ := hH
    refine ⟨t-a, ?_⟩
    calc
      colorMass .omega w = colorWeightSum w - colorMass .one w := by omega
      _ = _ := by rw [hh,ha]; ring

/-- The monochromatic vertex criterion, including all three possible
nonzero colors. Nondegeneracy of the triangle is supplied separately
by a positive odd count. -/
theorem colored_vertex_return_iff (w : List CarryColor)
    (hz : (colorMass .one w = 0 ∧ colorMass .omega w = 0) ∨
      (colorMass .one w = 0 ∧ colorMass .omegaSq w = 0) ∨
      (colorMass .omega w = 0 ∧ colorMass .omegaSq w = 0)) :
    (∃ x : Point, coloredFollows w x x) ↔ colorDenom w ∣ colorWeightSum w := by
  have ht := colorMass_total w
  rw [colored_partition_return_iff]
  rcases hz with ⟨ha,hb⟩ | ⟨ha,hg⟩ | ⟨hb,hg⟩
  · have he : colorWeightSum w = colorMass .omegaSq w := by omega
    rw [he]
    simp [ha,hb]
  · have he : colorWeightSum w = colorMass .omega w := by omega
    rw [he]
    simp [ha,hg]
  · have he : colorWeightSum w = colorMass .one w := by omega
    rw [he]
    simp [hb,hg]

#print axioms colored_edge_return_iff
#print axioms colored_vertex_return_iff

/-! Boundary integrality and support separation for the counting proof.
These are per-assignment facts, not yet the finite cardinality formula. -/

/-- With any missing color, all three masses must be multiples of D,
and conversely. This includes all three edges and the vertices. -/
theorem colored_boundary_return_all_dvd_iff (w : List CarryColor)
    (hz : colorMass .one w = 0 ∨ colorMass .omega w = 0 ∨
      colorMass .omegaSq w = 0) :
    (∃ x : Point, coloredFollows w x x) ↔
      colorDenom w ∣ colorMass .one w ∧
      colorDenom w ∣ colorMass .omega w ∧
      colorDenom w ∣ colorMass .omegaSq w := by
  rw [colored_partition_return_iff]
  constructor
  · rintro ⟨⟨a,ha⟩,⟨b,hb⟩⟩
    have hg : colorDenom w ∣ colorMass .omegaSq w := by
      rcases hz with h | h | h
      · refine ⟨-a, ?_⟩
        calc
          _ = -(colorMass .one w - colorMass .omegaSq w) := by omega
          _ = _ := by rw [ha]; ring
      · refine ⟨-b, ?_⟩
        calc
          _ = -(colorMass .omega w - colorMass .omegaSq w) := by omega
          _ = _ := by rw [hb]; ring
      · rw [h]
        exact dvd_zero _
    obtain ⟨g,hg⟩ := hg
    refine ⟨⟨a+g, ?_⟩,⟨b+g, ?_⟩,⟨g,hg⟩⟩
    · calc
        _ = (colorMass .one w - colorMass .omegaSq w) +
            colorMass .omegaSq w := by ring
        _ = _ := by rw [ha,hg]; ring
    · calc
        _ = (colorMass .omega w - colorMass .omegaSq w) +
            colorMass .omegaSq w := by ring
        _ = _ := by rw [hb,hg]; ring
  · rintro ⟨ha,hb,hg⟩
    exact ⟨dvd_sub ha hg,dvd_sub hb hg⟩

/-- The masses of any two distinct occurring colors differ. In
particular, the three masses of an interior assignment are pairwise
distinct; no permutation of unequal masses can be hidden by equality. -/
theorem colorMass_ne_of_mem (a b : CarryColor) (w : List CarryColor)
    (hab : a ≠ b) (ha : a ∈ w) :
    colorMass a w ≠ colorMass b w := by
  intro h
  exact ((colorMass_zero_iff a w).mp
    (colorMass_equal_zero a b hab w h).1) ha

#print axioms colored_boundary_return_all_dvd_iff
#print axioms colorMass_ne_of_mem

/-! Relabeling transport for manuscript cor:count.
An arbitrary permutation of the four letters fixing zero restricts
to a permutation of the three nonzero labels. The binary positions
and weights are unchanged. This is not yet the cardinality argument. -/

theorem colorOddCount_map_equiv (e : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (w : List CarryColor) :
    colorOddCount (w.map e) = colorOddCount w := by
  induction w with
  | nil => rfl
  | cons d w ih =>
    have hz : e d = .zero ↔ d = .zero := by
      constructor
      · intro h
        exact e.injective (h.trans he.symm)
      · intro h
        exact (congrArg e h).trans he
    simp only [List.map_cons, colorOddCount, ih, hz]

theorem colorScale_map_equiv (e : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (w : List CarryColor) :
    colorScale (w.map e) = colorScale w := by
  simp only [colorScale_eq, colorOddCount_map_equiv e he]

theorem colorDenom_map_equiv (e : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (w : List CarryColor) :
    colorDenom (w.map e) = colorDenom w := by
  simp only [colorDenom, List.length_map, colorScale_map_equiv e he]

/-- Relabeling transports the mass of each color, including the zero
letter. The zero-fixing premise preserves the suffix multiplier. -/
theorem colorMass_map_equiv (e : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (c : CarryColor) (w : List CarryColor) :
    colorMass (e c) (w.map e) = colorMass c w := by
  induction w with
  | nil => rfl
  | cons d w ih =>
    have hc : e d = e c ↔ d = c := by
      constructor
      · intro h
        exact e.injective h
      · intro h
        exact congrArg e h
    simp only [List.map_cons, colorMass, colorScale_map_equiv e he, ih, hc]

#print axioms colorOddCount_map_equiv
#print axioms colorScale_map_equiv
#print axioms colorDenom_map_equiv
#print axioms colorMass_map_equiv


/-! Pairwise congruences and trivial stabilizers for manuscript cor:count.
These establish invariance and freeness, not the orbit cardinality formula. -/

theorem colored_partition_return_pairwise_iff (w : List CarryColor) :
    (∃ x : Point, coloredFollows w x x) ↔
      ∀ a b : CarryColor, a ≠ .zero → b ≠ .zero →
        colorDenom w ∣ colorMass a w - colorMass b w := by
  rw [colored_partition_return_iff]
  constructor
  · rintro ⟨h₁,h₂⟩
    have hbase (c : CarryColor) (hc : c ≠ .zero) :
        colorDenom w ∣ colorMass c w - colorMass .omegaSq w := by
      cases c with
      | zero => exact False.elim (hc rfl)
      | one => exact h₁
      | omega => exact h₂
      | omegaSq => simp
    intro a b ha hb
    have h := dvd_sub (hbase a ha) (hbase b hb)
    rw [show (colorMass a w - colorMass .omegaSq w) -
        (colorMass b w - colorMass .omegaSq w) =
        colorMass a w - colorMass b w by ring] at h
    exact h
  · intro h
    exact ⟨h .one .omegaSq (by decide) (by decide),
      h .omega .omegaSq (by decide) (by decide)⟩

/-- Return existence is invariant under every permutation fixing zero. -/
theorem colored_partition_return_map_equiv (e : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (w : List CarryColor) :
    (∃ x : Point, coloredFollows (w.map e) x x) ↔
      (∃ x : Point, coloredFollows w x x) := by
  rw [colored_partition_return_pairwise_iff, colored_partition_return_pairwise_iff]
  constructor
  · intro h a b ha hb
    have hne (c : CarryColor) (hc : c ≠ .zero) : e c ≠ .zero := by
      intro hz
      exact hc (e.injective (hz.trans he.symm))
    have hd := h (e a) (e b) (hne a ha) (hne b hb)
    rw [colorDenom_map_equiv e he, colorMass_map_equiv e he a w,
      colorMass_map_equiv e he b w] at hd
    exact hd
  · intro h a b ha hb
    obtain ⟨a',ha'⟩ := e.surjective a
    obtain ⟨b',hb'⟩ := e.surjective b
    have hna : a' ≠ .zero := fun hz => ha (by rw [← ha',hz,he])
    have hnb : b' ≠ .zero := fun hz => hb (by rw [← hb',hz,he])
    rw [← ha', ← hb', colorDenom_map_equiv e he,
      colorMass_map_equiv e he a' w, colorMass_map_equiv e he b' w]
    exact h a' b' hna hnb

/-- An occurring color is fixed by any zero-fixing stabilizer of a word.
This uses the existing mass-separation theorem, without a cardinality claim. -/
theorem colorMap_stabilizer_fixes_mem (e : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (w : List CarryColor)
    (hw : w.map e = w) (c : CarryColor) (hc : c ∈ w) :
    e c = c := by
  have hm := colorMass_map_equiv e he c w
  rw [hw] at hm
  by_contra hn
  exact (colorMass_ne_of_mem c (e c) w (Ne.symm hn) hc) hm.symm

#print axioms colored_partition_return_pairwise_iff
#print axioms colored_partition_return_map_equiv
#print axioms colorMap_stabilizer_fixes_mem

/-! Full-support relabeling orbits for manuscript cor:count.
Freeness and support preservation are separated from cardinality. -/

/-- Relabeling by a zero-fixing equivalence preserves full nonzero support. -/
theorem colorMap_full_support (e : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (w : List CarryColor)
    (hw : ∀ c : CarryColor, c ≠ .zero → c ∈ w) :
    ∀ c : CarryColor, c ≠ .zero → c ∈ w.map e := by
  intro c hc
  obtain ⟨a, ha⟩ := e.surjective c
  have hna : a ≠ .zero := by
    intro hz
    exact hc (ha.symm.trans ((congrArg e hz).trans he))
  exact List.mem_map.mpr ⟨a, hw a hna, ha⟩

/-- For a fully supported word, two zero-fixing relabelings give the
same word only if they are the same equivalence. -/
theorem colorMap_injective_of_support (w : List CarryColor)
    (hs : ∀ c : CarryColor, c ≠ .zero → c ∈ w)
    (e f : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (hf : f .zero = .zero)
    (h : w.map e = w.map f) : e = f := by
  have hpoint : ∀ (v : List CarryColor), v.map e = v.map f →
      ∀ c : CarryColor, c ∈ v → e c = f c := by
    intro v
    induction v with
    | nil =>
      intro _ c hc
      simp at hc
    | cons a v ih =>
      intro hh c hc
      simp only [List.map_cons, List.cons.injEq] at hh
      rcases List.mem_cons.mp hc with hca | hcv
      · subst c
        exact hh.1
      · exact ih hh.2 c hcv
  apply Equiv.ext
  intro c
  by_cases hc : c = .zero
  · subst c
    exact he.trans hf.symm
  · exact hpoint w h c (hs c hc)

#print axioms colorMap_full_support
#print axioms colorMap_injective_of_support


/-! Exact finite relabeling orbits for manuscript cor:count.
The binary mask is positionwise, not merely the length and odd count. -/

def colorBinaryMask (w : List CarryColor) : List Bool :=
  w.map (fun c => decide (c ≠ CarryColor.zero))

theorem colorBinaryMask_map_equiv (e : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (w : List CarryColor) :
    colorBinaryMask (w.map e) = colorBinaryMask w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have hz : e c = .zero ↔ c = .zero := by
      constructor
      · intro h
        exact e.injective (h.trans he.symm)
      · intro h
        exact (congrArg e h).trans he
    change decide (e c ≠ CarryColor.zero) :: colorBinaryMask (w.map e) =
      decide (c ≠ CarryColor.zero) :: colorBinaryMask w
    rw [ih]
    by_cases hc : c = CarryColor.zero
    · simp [hc, he]
    · have hec : e c ≠ CarryColor.zero := fun h => hc (hz.mp h)
      simp [hc, hec]

/-- Precisely the permutations supported on the three nonzero letters. -/
def colorPerms : Finset (Equiv.Perm CarryColor) :=
  permsOfFinset {CarryColor.one, CarryColor.omega, CarryColor.omegaSq}

theorem mem_colorPerms_iff (e : Equiv.Perm CarryColor) :
    e ∈ colorPerms ↔ e .zero = .zero := by
  unfold colorPerms
  rw [mem_perms_of_finset_iff]
  constructor
  · intro h
    by_contra hn
    have hm := h hn
    exact (by decide : CarryColor.zero ∉
      ({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} : Finset CarryColor)) hm
  · intro h c hc
    cases c with
    | zero => exact False.elim (hc h)
    | one => decide
    | omega => decide
    | omegaSq => decide

theorem colorPerms_card : colorPerms.card = 6 := by
  rw [colorPerms, card_perms_of_finset]
  decide

/-- The relabeling orbit of a fully supported word has exactly six
distinct marked words. This is not yet the partition of the entire fiber. -/
theorem colorMap_orbit_card (w : List CarryColor)
    (hs : ∀ c : CarryColor, c ≠ .zero → c ∈ w) :
    (colorPerms.image (fun e : Equiv.Perm CarryColor => w.map e)).card = 6 := by
  have hcard : (colorPerms.image (fun e : Equiv.Perm CarryColor => w.map e)).card =
      colorPerms.card := by
    apply Finset.card_image_iff.mpr
    intro e he f hf h
    exact colorMap_injective_of_support w hs e f
      ((mem_colorPerms_iff e).mp he) ((mem_colorPerms_iff f).mp hf) h
  exact hcard.trans colorPerms_card

#print axioms colorBinaryMask_map_equiv
#print axioms mem_colorPerms_iff
#print axioms colorPerms_card
#print axioms colorMap_orbit_card


/-! The equivalence classes used in the manuscript's interior count.
These are finite orbits of marked words, not least-period cycles. -/

def colorOrbit (w : List CarryColor) : Finset (List CarryColor) :=
  colorPerms.image (fun e : Equiv.Perm CarryColor => w.map e)

theorem colorOrbit_self_mem (w : List CarryColor) : w ∈ colorOrbit w := by
  unfold colorOrbit
  apply Finset.mem_image.mpr
  refine ⟨Equiv.refl CarryColor, (mem_colorPerms_iff _).mpr rfl, ?_⟩
  induction w with
  | nil => rfl
  | cons c w ih =>
    change c :: w.map (Equiv.refl CarryColor) = c :: w
    rw [ih]

theorem colorOrbit_map_subset (e : Equiv.Perm CarryColor)
    (he : e .zero = .zero) (w : List CarryColor) :
    colorOrbit (w.map e) ⊆ colorOrbit w := by
  intro v hv
  unfold colorOrbit at hv ⊢
  obtain ⟨f,hf,hv⟩ := Finset.mem_image.mp hv
  have hf0 := (mem_colorPerms_iff f).mp hf
  have hg0 : (e.trans f) CarryColor.zero = CarryColor.zero := by
    change f (e CarryColor.zero) = CarryColor.zero
    rw [he,hf0]
  apply Finset.mem_image.mpr
  refine ⟨e.trans f, (mem_colorPerms_iff _).mpr hg0, ?_⟩
  rw [← hv, List.map_map]
  rfl

theorem colorOrbit_map_eq (e : Equiv.Perm CarryColor)
    (he : e .zero = .zero) (w : List CarryColor) :
    colorOrbit (w.map e) = colorOrbit w := by
  have he' : e.symm CarryColor.zero = CarryColor.zero := by
    apply e.injective
    rw [e.apply_symm_apply, he]
  have hcancel : (w.map e).map e.symm = w := by
    induction w with
    | nil => rfl
    | cons c w ih =>
      change e.symm (e c) :: (w.map e).map e.symm = c :: w
      rw [e.symm_apply_apply, ih]
  have h := colorOrbit_map_subset e.symm he' (w.map e)
  rw [hcancel] at h
  exact Finset.Subset.antisymm (colorOrbit_map_subset e he w) h

theorem colorOrbit_eq_of_mem (w v : List CarryColor) (hv : v ∈ colorOrbit w) :
    colorOrbit v = colorOrbit w := by
  unfold colorOrbit at hv
  obtain ⟨e,he,hv⟩ := Finset.mem_image.mp hv
  rw [← hv]
  exact colorOrbit_map_eq e ((mem_colorPerms_iff e).mp he) w

theorem colorOrbit_mem_invariants (w v : List CarryColor)
    (hv : v ∈ colorOrbit w)
    (hs : ∀ c : CarryColor, c ≠ .zero → c ∈ w) :
    colorBinaryMask v = colorBinaryMask w ∧
      (∀ c : CarryColor, c ≠ .zero → c ∈ v) ∧
      ((∃ x : Point, coloredFollows v x x) ↔
        (∃ x : Point, coloredFollows w x x)) := by
  unfold colorOrbit at hv
  obtain ⟨e,he,hv⟩ := Finset.mem_image.mp hv
  have h0 := (mem_colorPerms_iff e).mp he
  rw [← hv]
  exact ⟨colorBinaryMask_map_equiv e h0 w,
    colorMap_full_support e h0 w hs, colored_partition_return_map_equiv e h0 w⟩

#print axioms colorOrbit_self_mem
#print axioms colorOrbit_map_subset
#print axioms colorOrbit_map_eq
#print axioms colorOrbit_eq_of_mem
#print axioms colorOrbit_mem_invariants


/-! Counting the disjoint orbit classes of a finite relabeling-closed
family. The complete fixed-mask family still needs an enumeration bridge. -/

/-- The fiber of the orbit map over a member's orbit is exactly that orbit,
provided the finite family contains every relabeling of each member. -/
theorem colorOrbit_filter_eq (S : Finset (List CarryColor))
    (hclosed : ∀ w ∈ S, colorOrbit w ⊆ S)
    (w : List CarryColor) (hw : w ∈ S) :
    S.filter (fun v => colorOrbit v = colorOrbit w) = colorOrbit w := by
  classical
  ext v
  rw [Finset.mem_filter]
  constructor
  · rintro ⟨_, hv⟩
    rw [← hv]
    exact colorOrbit_self_mem v
  · intro hv
    exact ⟨hclosed w hw hv, colorOrbit_eq_of_mem w v hv⟩

/-- Each class has six elements, so the family cardinality is six times
the number of distinct orbits. Full nonzero support is essential. -/
theorem colorOrbit_family_card (S : Finset (List CarryColor))
    (hclosed : ∀ w ∈ S, colorOrbit w ⊆ S)
    (hs : ∀ w ∈ S, ∀ c : CarryColor, c ≠ .zero → c ∈ w) :
    S.card = 6 * (S.image colorOrbit).card := by
  classical
  have hf : ∀ O ∈ S.image colorOrbit,
      (S.filter (fun v => colorOrbit v = O)).card = 6 := by
    intro O hO
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hO
    rw [colorOrbit_filter_eq S hclosed w hw]
    exact colorMap_orbit_card w (hs w hw)
  calc
    S.card = (S.image colorOrbit).sum
        (fun O => (S.filter (fun v => colorOrbit v = O)).card) :=
      Finset.card_eq_sum_card_fiberwise
        (fun w hw => Finset.mem_image.mpr ⟨w, hw, rfl⟩)
    _ = (S.image colorOrbit).sum (fun _ => (6 : ℕ)) :=
      Finset.sum_congr rfl hf
    _ = 6 * (S.image colorOrbit).card := by simp [Nat.mul_comm]

theorem colorOrbit_family_six_dvd (S : Finset (List CarryColor))
    (hclosed : ∀ w ∈ S, colorOrbit w ⊆ S)
    (hs : ∀ w ∈ S, ∀ c : CarryColor, c ≠ .zero → c ∈ w) :
    6 ∣ S.card :=
  ⟨(S.image colorOrbit).card, colorOrbit_family_card S hclosed hs⟩

#print axioms colorOrbit_filter_eq
#print axioms colorOrbit_family_card
#print axioms colorOrbit_family_six_dvd


/-! The complete finite family of integral marked words with a prescribed
binary itinerary and all three nonzero colors present (cor:count). -/

/-- All length-n words, without a mask or return constraint. -/
def colorWordsOfLength : ℕ → Finset (List CarryColor)
  | 0 => {[]}
  | n+1 => ({CarryColor.zero, CarryColor.one, CarryColor.omega, CarryColor.omegaSq} :
      Finset CarryColor).biUnion
      (fun c => (colorWordsOfLength n).image (List.cons c))

theorem mem_colorWordsOfLength_iff (n : ℕ) (w : List CarryColor) :
    w ∈ colorWordsOfLength n ↔ w.length = n := by
  induction n generalizing w with
  | zero =>
    cases w <;> simp [colorWordsOfLength]
  | succ n ih =>
    rw [colorWordsOfLength, Finset.mem_biUnion]
    constructor
    · rintro ⟨c, _, hc⟩
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hc
      simpa using congrArg Nat.succ ((ih v).mp hv)
    · intro h
      cases w with
      | nil => simp at h
      | cons c v =>
        exact ⟨c, (by cases c <;> decide), Finset.mem_image.mpr
          ⟨v, (ih v).mpr (by simpa using h), rfl⟩⟩

/-- Filter the complete finite enumeration by the exact itinerary, full
support and existence of an integral return. No numerical bound on points
or least-period assumption enters the definition. -/
noncomputable def integralInteriorWords (b : List Bool) :
    Finset (List CarryColor) := by
  classical
  exact (colorWordsOfLength b.length).filter (fun w =>
    colorBinaryMask w = b ∧ (∀ c : CarryColor, c ≠ .zero → c ∈ w) ∧
      (∃ x : Point, coloredFollows w x x))

theorem mem_integralInteriorWords_iff (b : List Bool) (w : List CarryColor) :
    w ∈ integralInteriorWords b ↔
      colorBinaryMask w = b ∧ (∀ c : CarryColor, c ≠ .zero → c ∈ w) ∧
        (∃ x : Point, coloredFollows w x x) := by
  classical
  rw [integralInteriorWords, Finset.mem_filter]
  constructor
  · exact fun h => h.2
  · intro h
    refine ⟨(mem_colorWordsOfLength_iff _ _).mpr ?_, h⟩
    have hl := congrArg List.length h.1
    simpa [colorBinaryMask] using hl

theorem integralInteriorWords_closed (b : List Bool) (w : List CarryColor)
    (hw : w ∈ integralInteriorWords b) :
    colorOrbit w ⊆ integralInteriorWords b := by
  obtain ⟨hm, hs, hr⟩ := (mem_integralInteriorWords_iff b w).mp hw
  intro v hv
  obtain ⟨hm', hs', hr'⟩ := colorOrbit_mem_invariants w v hv hs
  exact (mem_integralInteriorWords_iff b v).mpr
    ⟨hm'.trans hm, hs', hr'.mpr hr⟩

/-- The marked-word version of the interior divisibility assertion.
The identification with real open-interior geometry is separate. -/
theorem integralInteriorWords_six_dvd (b : List Bool) :
    6 ∣ (integralInteriorWords b).card := by
  apply colorOrbit_family_six_dvd
  · exact integralInteriorWords_closed b
  · intro w hw
    exact ((mem_integralInteriorWords_iff b w).mp hw).2.1

#print axioms mem_colorWordsOfLength_iff
#print axioms mem_integralInteriorWords_iff
#print axioms integralInteriorWords_closed
#print axioms integralInteriorWords_six_dvd


/-! The fixed-mask marked-word count transfers to distinct integral
returning points. This is a discrete correspondence, not a convexity claim. -/

theorem colorScale_eq_of_mask_eq (w v : List CarryColor)
    (h : colorBinaryMask w = colorBinaryMask v) :
    colorScale w = colorScale v := by
  induction w generalizing v with
  | nil =>
    cases v with
    | nil => rfl
    | cons d v => simp [colorBinaryMask] at h
  | cons c w ih =>
    cases v with
    | nil => simp [colorBinaryMask] at h
    | cons d v =>
      change decide (c ≠ CarryColor.zero) :: colorBinaryMask w =
        decide (d ≠ CarryColor.zero) :: colorBinaryMask v at h
      have hh := List.cons.inj h
      have ht := ih v hh.2
      cases c <;> cases d <;>
        simp [colorScale, colorMul, ht] at hh ⊢

/-- A total representative function, used only on words known to return. -/
noncomputable def colorReturnPoint (w : List CarryColor) : Point := by
  classical
  exact if h : ∃ x : Point, coloredFollows w x x then Classical.choose h else (0, 0)

theorem colorReturnPoint_follows (w : List CarryColor)
    (h : ∃ x : Point, coloredFollows w x x) :
    coloredFollows w (colorReturnPoint w) (colorReturnPoint w) := by
  classical
  simpa only [colorReturnPoint, dif_pos h] using Classical.choose_spec h

noncomputable def integralInteriorPoints (b : List Bool) : Finset Point :=
  (integralInteriorWords b).image colorReturnPoint

theorem mem_integralInteriorPoints_iff (b : List Bool) (x : Point) :
    x ∈ integralInteriorPoints b ↔
      ∃ w : List CarryColor, colorBinaryMask w = b ∧
        (∀ c : CarryColor, c ≠ .zero → c ∈ w) ∧ coloredFollows w x x := by
  classical
  rw [integralInteriorPoints, Finset.mem_image]
  constructor
  · rintro ⟨w, hw, rfl⟩
    obtain ⟨hm, hs, hr⟩ := (mem_integralInteriorWords_iff b w).mp hw
    exact ⟨w, hm, hs, colorReturnPoint_follows w hr⟩
  · rintro ⟨w, hm, hs, hr⟩
    have he : ∃ y : Point, coloredFollows w y y := ⟨x, hr⟩
    have hn : w ≠ [] := by
      intro h
      have hc := hs .one (by decide)
      simp [h] at hc
    exact ⟨w, (mem_integralInteriorWords_iff b w).mpr ⟨hm, hs, he⟩,
      colored_return_unique w _ x hn (colorReturnPoint_follows w he) hr⟩

theorem integralInteriorPoints_card (b : List Bool) :
    (integralInteriorPoints b).card = (integralInteriorWords b).card := by
  classical
  unfold integralInteriorPoints
  apply Finset.card_image_iff.mpr
  intro w hw v hv h
  obtain ⟨hmw, _, hrw⟩ := (mem_integralInteriorWords_iff b w).mp hw
  obtain ⟨hmv, _, hrv⟩ := (mem_integralInteriorWords_iff b v).mp hv
  have hm := hmw.trans hmv.symm
  have hl : w.length = v.length := by
    simpa [colorBinaryMask] using congrArg List.length hm
  have hf := colorReturnPoint_follows v hrv
  rw [← h] at hf
  exact colored_return_word_unique w v _ hl (colorScale_eq_of_mask_eq w v hm)
    (colorReturnPoint_follows w hrw) hf

theorem integralInteriorPoints_six_dvd (b : List Bool) :
    6 ∣ (integralInteriorPoints b).card := by
  rw [integralInteriorPoints_card]
  exact integralInteriorWords_six_dvd b

#print axioms colorScale_eq_of_mask_eq
#print axioms colorReturnPoint_follows
#print axioms mem_integralInteriorPoints_iff
#print axioms integralInteriorPoints_card
#print axioms integralInteriorPoints_six_dvd


/-! Fixed-itinerary arithmetic and the three strict affine inequalities
for the existing carry triangle. These do not invoke real convex topology. -/

theorem colorDenom_eq_of_mask_eq (w v : List CarryColor)
    (h : colorBinaryMask w = colorBinaryMask v) :
    colorDenom w = colorDenom v := by
  have hl : w.length = v.length := by
    simpa [colorBinaryMask] using congrArg List.length h
  simp only [colorDenom, hl, colorScale_eq_of_mask_eq w v h]

theorem colorWeightSum_eq_of_mask_eq (w v : List CarryColor)
    (h : colorBinaryMask w = colorBinaryMask v) :
    colorWeightSum w = colorWeightSum v := by
  induction w generalizing v with
  | nil =>
    cases v with
    | nil => rfl
    | cons d v => simp [colorBinaryMask] at h
  | cons c w ih =>
    cases v with
    | nil => simp [colorBinaryMask] at h
    | cons d v =>
      change decide (c ≠ CarryColor.zero) :: colorBinaryMask w =
        decide (d ≠ CarryColor.zero) :: colorBinaryMask v at h
      have hh := List.cons.inj h
      have ht := ih v hh.2
      have hs := colorScale_eq_of_mask_eq w v hh.2
      cases c <;> cases d <;>
        simp [colorWeightSum, ht, hs] at hh ⊢

/-- Three times each mass is the corresponding affine numerator.
The signed denominator is used, so both signs of D are covered. -/
theorem colored_return_mass_coordinates (w : List CarryColor) (x : Point)
    (hx : coloredFollows w x x) :
    3 * colorMass .one w =
      colorWeightSum w + 2 * (colorDenom w * x.1) - colorDenom w * x.2 ∧
    3 * colorMass .omega w =
      colorWeightSum w + 2 * (colorDenom w * x.2) - colorDenom w * x.1 ∧
    3 * colorMass .omegaSq w =
      colorWeightSum w - colorDenom w * x.1 - colorDenom w * x.2 := by
  obtain ⟨ha, hb⟩ := (colored_return_iff w x).mp hx
  rw [(colorCarry_partition w).1] at ha
  rw [(colorCarry_partition w).2] at hb
  have ht := colorMass_total w
  refine ⟨?_, ?_, ?_⟩ <;> omega

theorem colored_return_full_support_iff_strict (w : List CarryColor)
    (x : Point) (hx : coloredFollows w x x) :
    (∀ c : CarryColor, c ≠ .zero → c ∈ w) ↔
      0 < colorWeightSum w + 2 * (colorDenom w * x.1) - colorDenom w * x.2 ∧
      0 < colorWeightSum w + 2 * (colorDenom w * x.2) - colorDenom w * x.1 ∧
      0 < colorWeightSum w - colorDenom w * x.1 - colorDenom w * x.2 := by
  obtain ⟨ha, hb, hg⟩ := colored_return_mass_coordinates w x hx
  have hp (c : CarryColor) : 0 < colorMass c w ↔ c ∈ w := by
    have hn := colorMass_nonneg c w
    constructor
    · intro h
      by_contra hnot
      have hz := (colorMass_zero_iff c w).mpr hnot
      omega
    · intro hm
      by_contra hnot
      have hz : colorMass c w = 0 := by omega
      exact (colorMass_zero_iff c w).mp hz hm
  constructor
  · intro h
    have hA := (hp .one).mpr (h .one (by decide))
    have hB := (hp .omega).mpr (h .omega (by decide))
    have hG := (hp .omegaSq).mpr (h .omegaSq (by decide))
    refine ⟨?_, ?_, ?_⟩ <;> omega
  · rintro ⟨hA, hB, hG⟩ c hc
    cases c with
    | zero => exact (hc rfl).elim
    | one => exact (hp .one).mp (by omega)
    | omega => exact (hp .omega).mp (by omega)
    | omegaSq => exact (hp .omegaSq).mp (by omega)

/-- A fixed reference word supplies the same H and D for every
word with its binary mask. This is the arithmetic point criterion. -/
theorem mem_integralInteriorPoints_iff_strict (v : List CarryColor) (x : Point) :
    x ∈ integralInteriorPoints (colorBinaryMask v) ↔
      (∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        coloredFollows w x x) ∧
      0 < colorWeightSum v + 2 * (colorDenom v * x.1) - colorDenom v * x.2 ∧
      0 < colorWeightSum v + 2 * (colorDenom v * x.2) - colorDenom v * x.1 ∧
      0 < colorWeightSum v - colorDenom v * x.1 - colorDenom v * x.2 := by
  rw [mem_integralInteriorPoints_iff]
  constructor
  · rintro ⟨w, hm, hs, hr⟩
    have h := (colored_return_full_support_iff_strict w x hr).mp hs
    rw [colorWeightSum_eq_of_mask_eq w v hm, colorDenom_eq_of_mask_eq w v hm] at h
    exact ⟨⟨w, hm, hr⟩, h⟩
  · rintro ⟨⟨w, hm, hr⟩, h⟩
    refine ⟨w, hm, ?_, hr⟩
    apply (colored_return_full_support_iff_strict w x hr).mpr
    rw [colorWeightSum_eq_of_mask_eq w v hm, colorDenom_eq_of_mask_eq w v hm]
    exact h

#print axioms colorDenom_eq_of_mask_eq
#print axioms colorWeightSum_eq_of_mask_eq
#print axioms colored_return_mass_coordinates
#print axioms colored_return_full_support_iff_strict
#print axioms mem_integralInteriorPoints_iff_strict


/-! A fixed edge (colors one and omega) is encoded by one Boolean per
nonzero position, in order. This is the word/subset bridge for cor:count,
not yet the finite residue cardinality formula. -/

def colorMaskCount : List Bool → ℕ
  | [] => 0
  | p :: b => colorMaskCount b + (if p then 1 else 0)

def colorEdgeChoices : List CarryColor → List Bool
  | [] => []
  | .zero :: w => colorEdgeChoices w
  | .one :: w => true :: colorEdgeChoices w
  | .omega :: w => false :: colorEdgeChoices w
  | .omegaSq :: w => false :: colorEdgeChoices w

/-- Decode a choice at each nonzero position. Missing choices default to
omega; the inverse theorem requires exactly the prescribed length. -/
def colorEdgeWord : List Bool → List Bool → List CarryColor
  | [], _ => []
  | false :: b, t => .zero :: colorEdgeWord b t
  | true :: b, [] => .omega :: colorEdgeWord b []
  | true :: b, q :: t => (if q then .one else .omega) :: colorEdgeWord b t

theorem colorMaskCount_binary (w : List CarryColor) :
    colorMaskCount (colorBinaryMask w) = colorOddCount w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    change colorMaskCount (decide (c ≠ CarryColor.zero) :: colorBinaryMask w) =
      colorOddCount (c :: w)
    cases c <;> simp [colorMaskCount, colorOddCount, ih]

theorem colorEdgeChoices_length (w : List CarryColor) :
    (colorEdgeChoices w).length = colorOddCount w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    cases c <;> simp [colorEdgeChoices, colorOddCount, ih]

theorem colorEdgeWord_mask (b t : List Bool) :
    colorBinaryMask (colorEdgeWord b t) = b := by
  induction b generalizing t with
  | nil => rfl
  | cons p b ih =>
    cases p with
    | false =>
      change false :: colorBinaryMask (colorEdgeWord b t) = false :: b
      rw [ih t]
    | true =>
      cases t with
      | nil =>
        change true :: colorBinaryMask (colorEdgeWord b []) = true :: b
        rw [ih []]
      | cons q t =>
        cases q <;>
          change true :: colorBinaryMask (colorEdgeWord b t) = true :: b <;>
          rw [ih t]

theorem colorEdgeWord_no_omegaSq (b t : List Bool) :
    CarryColor.omegaSq ∉ colorEdgeWord b t := by
  induction b generalizing t with
  | nil => simp [colorEdgeWord]
  | cons p b ih =>
    cases p with
    | false => simp [colorEdgeWord, ih t]
    | true =>
      cases t with
      | nil => simp [colorEdgeWord, ih []]
      | cons q t => cases q <;> simp [colorEdgeWord, ih t]

theorem colorEdgeWord_roundtrip (w : List CarryColor)
    (h : CarryColor.omegaSq ∉ w) :
    colorEdgeWord (colorBinaryMask w) (colorEdgeChoices w) = w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have ht : CarryColor.omegaSq ∉ w := fun hm =>
      h (List.mem_cons_of_mem c hm)
    have hi := ih ht
    cases c with
    | zero =>
      change CarryColor.zero :: colorEdgeWord (colorBinaryMask w)
        (colorEdgeChoices w) = CarryColor.zero :: w
      rw [hi]
    | one =>
      change CarryColor.one :: colorEdgeWord (colorBinaryMask w)
        (colorEdgeChoices w) = CarryColor.one :: w
      rw [hi]
    | omega =>
      change CarryColor.omega :: colorEdgeWord (colorBinaryMask w)
        (colorEdgeChoices w) = CarryColor.omega :: w
      rw [hi]
    | omegaSq => exact (h (by simp)).elim

theorem colorEdgeChoices_roundtrip (b t : List Bool)
    (h : t.length = colorMaskCount b) :
    colorEdgeChoices (colorEdgeWord b t) = t := by
  induction b generalizing t with
  | nil =>
    cases t with
    | nil => rfl
    | cons q t => simp [colorMaskCount] at h
  | cons p b ih =>
    cases p with
    | false =>
      have ht : t.length = colorMaskCount b := by simpa [colorMaskCount] using h
      change colorEdgeChoices (colorEdgeWord b t) = t
      exact ih t ht
    | true =>
      cases t with
      | nil => simp [colorMaskCount] at h
      | cons q t =>
        have ht : t.length = colorMaskCount b := by simpa [colorMaskCount] using h
        cases q with
        | false =>
          change false :: colorEdgeChoices (colorEdgeWord b t) = false :: t
          rw [ih t ht]
        | true =>
          change true :: colorEdgeChoices (colorEdgeWord b t) = true :: t
          rw [ih t ht]

#print axioms colorMaskCount_binary
#print axioms colorEdgeChoices_length
#print axioms colorEdgeWord_mask
#print axioms colorEdgeWord_no_omegaSq
#print axioms colorEdgeWord_roundtrip
#print axioms colorEdgeChoices_roundtrip



/-! Translate the fixed-edge integrality and proper-subset predicates to
the verified Boolean encoding (manuscript cor:count). -/

theorem colorEdgeChoices_true_mem (w : List CarryColor) :
    true ∈ colorEdgeChoices w ↔ CarryColor.one ∈ w := by
  induction w with
  | nil => simp [colorEdgeChoices]
  | cons c w ih =>
    cases c <;> simp [colorEdgeChoices, ih]

theorem colorEdgeChoices_false_mem (w : List CarryColor)
    (h : CarryColor.omegaSq ∉ w) :
    false ∈ colorEdgeChoices w ↔ CarryColor.omega ∈ w := by
  induction w with
  | nil => simp [colorEdgeChoices]
  | cons c w ih =>
    have ht : CarryColor.omegaSq ∉ w := fun hm =>
      h (List.mem_cons_of_mem c hm)
    have hi := ih ht
    cases c with
    | zero => simp [colorEdgeChoices, hi]
    | one => simp [colorEdgeChoices, hi]
    | omega => simp [colorEdgeChoices, hi]
    | omegaSq => exact (h (by simp)).elim

theorem colorEdgeWord_proper_iff (b t : List Bool)
    (h : t.length = colorMaskCount b) :
    (CarryColor.one ∈ colorEdgeWord b t ∧
      CarryColor.omega ∈ colorEdgeWord b t) ↔
      true ∈ t ∧ false ∈ t := by
  have h₁ := colorEdgeChoices_true_mem (colorEdgeWord b t)
  have h₂ := colorEdgeChoices_false_mem (colorEdgeWord b t)
    (colorEdgeWord_no_omegaSq b t)
  rw [colorEdgeChoices_roundtrip b t h] at h₁ h₂
  exact and_congr h₁.symm h₂.symm

theorem colorEdgeWord_return_iff (v : List CarryColor) (t : List Bool) :
    (∃ x : Point, coloredFollows (colorEdgeWord (colorBinaryMask v) t) x x) ↔
      colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t) ∧
      colorDenom v ∣ colorWeightSum v := by
  have hm := colorEdgeWord_mask (colorBinaryMask v) t
  have hg := (colorMass_zero_iff .omegaSq _).mpr
    (colorEdgeWord_no_omegaSq (colorBinaryMask v) t)
  rw [colored_edge_return_iff _ hg, colorDenom_eq_of_mask_eq _ v hm,
    colorWeightSum_eq_of_mask_eq _ v hm]

#print axioms colorEdgeChoices_true_mem
#print axioms colorEdgeChoices_false_mem
#print axioms colorEdgeWord_proper_iff
#print axioms colorEdgeWord_return_iff


/-! Finite fixed-reference edge families for manuscript cor:count.
The residue family uses the selected carry mass; the bridge to the
indexed weights in the manuscript and the two endpoint subtraction
are separate obligations. -/

def edgeBoolWordsOfLength : ℕ → Finset (List Bool)
  | 0 => {[]}
  | n+1 => ({false, true} : Finset Bool).biUnion
      (fun c => (edgeBoolWordsOfLength n).image (List.cons c))

theorem mem_edgeBoolWordsOfLength_iff (n : ℕ) (t : List Bool) :
    t ∈ edgeBoolWordsOfLength n ↔ t.length = n := by
  induction n generalizing t with
  | zero =>
    cases t <;> simp [edgeBoolWordsOfLength]
  | succ n ih =>
    rw [edgeBoolWordsOfLength, Finset.mem_biUnion]
    constructor
    · rintro ⟨c, _, hc⟩
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hc
      simpa using congrArg Nat.succ ((ih v).mp hv)
    · intro h
      cases t with
      | nil => simp at h
      | cons c v =>
        exact ⟨c, (by cases c <;> decide), Finset.mem_image.mpr
          ⟨v, (ih v).mpr (by simpa using h), rfl⟩⟩

noncomputable def edgeZeroResidueChoices (v : List CarryColor) :
    Finset (List Bool) := by
  classical
  exact (edgeBoolWordsOfLength (colorMaskCount (colorBinaryMask v))).filter
    (fun t => colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t))

noncomputable def edgeProperResidueChoices (v : List CarryColor) :
    Finset (List Bool) := by
  classical
  exact (edgeZeroResidueChoices v).filter (fun t => true ∈ t ∧ false ∈ t)

theorem mem_edgeProperResidueChoices_iff (v : List CarryColor) (t : List Bool) :
    t ∈ edgeProperResidueChoices v ↔
      t.length = colorMaskCount (colorBinaryMask v) ∧
      colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t) ∧
      true ∈ t ∧ false ∈ t := by
  classical
  simp only [edgeProperResidueChoices, edgeZeroResidueChoices, Finset.mem_filter,
    mem_edgeBoolWordsOfLength_iff, and_assoc]

noncomputable def integralFixedEdgeWords (v : List CarryColor) :
    Finset (List CarryColor) := by
  classical
  exact if colorDenom v ∣ colorWeightSum v then
    (edgeProperResidueChoices v).image (colorEdgeWord (colorBinaryMask v))
    else ∅

theorem mem_integralFixedEdgeWords_iff (v w : List CarryColor) :
    w ∈ integralFixedEdgeWords v ↔
      colorBinaryMask w = colorBinaryMask v ∧
      CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧
      (∃ x : Point, coloredFollows w x x) := by
  classical
  constructor
  · intro hw
    unfold integralFixedEdgeWords at hw
    split at hw
    next hd =>
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hw
      obtain ⟨hl, ha, hp⟩ := (mem_edgeProperResidueChoices_iff v t).mp ht
      obtain ⟨h1, h2⟩ := (colorEdgeWord_proper_iff _ t hl).mpr hp
      exact ⟨colorEdgeWord_mask _ _, colorEdgeWord_no_omegaSq _ _, h1, h2,
        (colorEdgeWord_return_iff v t).mpr ⟨ha, hd⟩⟩
    next _ => simp at hw
  · rintro ⟨hm, hg, h1, h2, hr⟩
    let t := colorEdgeChoices w
    have he : colorEdgeWord (colorBinaryMask v) t = w := by
      rw [← hm]
      exact colorEdgeWord_roundtrip w hg
    have hl : t.length = colorMaskCount (colorBinaryMask v) := by
      rw [← hm, colorMaskCount_binary]
      exact colorEdgeChoices_length w
    have hp : true ∈ t ∧ false ∈ t :=
      (colorEdgeWord_proper_iff _ t hl).mp (by rw [he]; exact ⟨h1, h2⟩)
    have hr' : ∃ x : Point, coloredFollows (colorEdgeWord (colorBinaryMask v) t) x x := by
      rw [he]
      exact hr
    obtain ⟨ha, hd⟩ := (colorEdgeWord_return_iff v t).mp hr'
    rw [integralFixedEdgeWords, if_pos hd]
    exact Finset.mem_image.mpr ⟨t,
      (mem_edgeProperResidueChoices_iff v t).mpr ⟨hl, ha, hp⟩, he⟩

theorem integralFixedEdgeWords_card (v : List CarryColor) :
    (integralFixedEdgeWords v).card =
      if colorDenom v ∣ colorWeightSum v then (edgeProperResidueChoices v).card else 0 := by
  classical
  by_cases hd : colorDenom v ∣ colorWeightSum v
  · rw [integralFixedEdgeWords, if_pos hd, if_pos hd]
    apply Finset.card_image_iff.mpr
    intro t ht u hu h
    have ht' := ((mem_edgeProperResidueChoices_iff v t).mp ht).1
    have hu' := ((mem_edgeProperResidueChoices_iff v u).mp hu).1
    have hh := congrArg colorEdgeChoices h
    rwa [colorEdgeChoices_roundtrip _ t ht', colorEdgeChoices_roundtrip _ u hu'] at hh
  · rw [integralFixedEdgeWords, if_neg hd, if_neg hd]
    simp

#print axioms mem_edgeBoolWordsOfLength_iff
#print axioms mem_edgeProperResidueChoices_iff
#print axioms mem_integralFixedEdgeWords_iff
#print axioms integralFixedEdgeWords_card


/-! The two monochromatic endpoint choices in cor:count.  This counts
Boolean residue choices, not yet the indexed subsets or all three edges. -/

theorem mem_edgeZeroResidueChoices_iff (v : List CarryColor) (t : List Bool) :
    t ∈ edgeZeroResidueChoices v ↔
      t.length = colorMaskCount (colorBinaryMask v) ∧
      colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t) := by
  classical
  simp only [edgeZeroResidueChoices, Finset.mem_filter,
    mem_edgeBoolWordsOfLength_iff]

theorem edgeBool_eq_replicate_of_absent (t : List Bool) (q : Bool)
    (h : (!q) ∉ t) : t = List.replicate t.length q := by
  induction t with
  | nil => rfl
  | cons c t ih =>
    have hc : c = q := by
      cases c <;> cases q <;> simp_all
    have ht : (!q) ∉ t := fun hm => h (List.mem_cons_of_mem c hm)
    change c :: t = List.replicate (t.length + 1) q
    rw [List.replicate_succ, hc]
    exact congrArg (List.cons q) (ih ht)

theorem edgeZeroResidueChoices_endpoints (v : List CarryColor)
    (hd : colorDenom v ∣ colorWeightSum v) :
    List.replicate (colorMaskCount (colorBinaryMask v)) true ∈ edgeZeroResidueChoices v ∧
    List.replicate (colorMaskCount (colorBinaryMask v)) false ∈ edgeZeroResidueChoices v := by
  let n := colorMaskCount (colorBinaryMask v)
  let t := List.replicate n true
  let u := List.replicate n false
  let w := colorEdgeWord (colorBinaryMask v) t
  let z := colorEdgeWord (colorBinaryMask v) u
  have ht : t.length = n := by simp [t]
  have hu : u.length = n := by simp [u]
  have hw : colorEdgeChoices w = t := colorEdgeChoices_roundtrip _ _ ht
  have hz : colorEdgeChoices z = u := colorEdgeChoices_roundtrip _ _ hu
  have hω : CarryColor.omega ∉ w := by
    intro hm
    have hf := (colorEdgeChoices_false_mem w (colorEdgeWord_no_omegaSq _ _)).mpr hm
    rw [hw] at hf
    simpa [t] using hf
  have hg : CarryColor.omegaSq ∉ w := colorEdgeWord_no_omegaSq _ _
  have hm : colorMass .one w = colorWeightSum v := by
    have he := colorMass_total w
    rw [(colorMass_zero_iff .omega w).mpr hω,
      (colorMass_zero_iff .omegaSq w).mpr hg,
      colorWeightSum_eq_of_mask_eq w v (colorEdgeWord_mask _ _)] at he
    omega
  have h1 : CarryColor.one ∉ z := by
    intro hm
    have hf := (colorEdgeChoices_true_mem z).mpr hm
    rw [hz] at hf
    simpa [u] using hf
  have hzero := (colorMass_zero_iff .one z).mpr h1
  constructor
  · apply (mem_edgeZeroResidueChoices_iff v t).mpr
    exact ⟨ht, by change colorDenom v ∣ colorMass .one w; rw [hm]; exact hd⟩
  · apply (mem_edgeZeroResidueChoices_iff v u).mpr
    exact ⟨hu, by change colorDenom v ∣ colorMass .one z; rw [hzero]; exact dvd_zero _⟩

theorem edgeZeroResidueChoices_eq_insert (v : List CarryColor)
    (hd : colorDenom v ∣ colorWeightSum v) :
    edgeZeroResidueChoices v =
      insert (List.replicate (colorMaskCount (colorBinaryMask v)) true)
        (insert (List.replicate (colorMaskCount (colorBinaryMask v)) false)
          (edgeProperResidueChoices v)) := by
  classical
  obtain ⟨ha, hb⟩ := edgeZeroResidueChoices_endpoints v hd
  ext t
  simp only [Finset.mem_insert]
  constructor
  · intro ht
    have hl := ((mem_edgeZeroResidueChoices_iff v t).mp ht).1
    by_cases hf : false ∈ t
    · by_cases htr : true ∈ t
      · exact Or.inr (Or.inr (Finset.mem_filter.mpr ⟨ht, htr, hf⟩))
      · right; left
        simpa [hl] using edgeBool_eq_replicate_of_absent t false htr
    · left
      simpa [hl] using edgeBool_eq_replicate_of_absent t true hf
  · rintro (rfl | rfl | ht)
    · exact ha
    · exact hb
    · exact (Finset.mem_filter.mp ht).1

theorem edgeProperResidueChoices_card (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : colorDenom v ∣ colorWeightSum v) :
    (edgeProperResidueChoices v).card + 2 = (edgeZeroResidueChoices v).card := by
  classical
  let n := colorMaskCount (colorBinaryMask v)
  let a := List.replicate n true
  let b := List.replicate n false
  have hna : a ∉ edgeProperResidueChoices v := by
    intro h
    have hf := ((mem_edgeProperResidueChoices_iff v a).mp h).2.2.2
    simpa [a] using hf
  have hnb : b ∉ edgeProperResidueChoices v := by
    intro h
    have hf := ((mem_edgeProperResidueChoices_iff v b).mp h).2.2.1
    simpa [b] using hf
  have hab : a ≠ b := by
    intro h
    have hn : n ≠ 0 := Nat.ne_of_gt hs
    have hf : true ∈ a := by simp [a, hn]
    rw [h] at hf
    simpa [b] using hf
  have hnab : a ∉ insert b (edgeProperResidueChoices v) := by
    simp [hab, hna]
  rw [edgeZeroResidueChoices_eq_insert v hd]
  change _ + 2 = (insert a (insert b (edgeProperResidueChoices v))).card
  rw [Finset.card_insert_of_notMem hnab, Finset.card_insert_of_notMem hnb]

theorem integralFixedEdgeWords_card_zeroResidue (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralFixedEdgeWords v).card =
      if colorDenom v ∣ colorWeightSum v then
        (edgeZeroResidueChoices v).card - 2 else 0 := by
  by_cases hd : colorDenom v ∣ colorWeightSum v
  · rw [integralFixedEdgeWords_card, if_pos hd, if_pos hd]
    have h := edgeProperResidueChoices_card v hs hd
    omega
  · rw [integralFixedEdgeWords_card, if_neg hd, if_neg hd]

#print axioms mem_edgeZeroResidueChoices_iff
#print axioms edgeBool_eq_replicate_of_absent
#print axioms edgeZeroResidueChoices_endpoints
#print axioms edgeZeroResidueChoices_eq_insert
#print axioms edgeProperResidueChoices_card
#print axioms integralFixedEdgeWords_card_zeroResidue


/-! Transfer the fixed-reference edge word count to distinct integral
returning points, as required by manuscript cor:count. This is not yet
the real relative-interior identification or transport to other edges. -/

noncomputable def integralFixedEdgePoints (v : List CarryColor) : Finset Point :=
  (integralFixedEdgeWords v).image colorReturnPoint

theorem mem_integralFixedEdgePoints_iff (v : List CarryColor) (x : Point) :
    x ∈ integralFixedEdgePoints v ↔
      ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧
        coloredFollows w x x := by
  classical
  rw [integralFixedEdgePoints, Finset.mem_image]
  constructor
  · rintro ⟨w, hw, rfl⟩
    obtain ⟨hm, hg, h1, h2, hr⟩ := (mem_integralFixedEdgeWords_iff v w).mp hw
    exact ⟨w, hm, hg, h1, h2, colorReturnPoint_follows w hr⟩
  · rintro ⟨w, hm, hg, h1, h2, hr⟩
    have he : ∃ y : Point, coloredFollows w y y := ⟨x, hr⟩
    have hn : w ≠ [] := by
      intro h
      simp [h] at h1
    exact ⟨w, (mem_integralFixedEdgeWords_iff v w).mpr ⟨hm, hg, h1, h2, he⟩,
      colored_return_unique w _ x hn (colorReturnPoint_follows w he) hr⟩

theorem integralFixedEdgePoints_card (v : List CarryColor) :
    (integralFixedEdgePoints v).card = (integralFixedEdgeWords v).card := by
  classical
  unfold integralFixedEdgePoints
  apply Finset.card_image_iff.mpr
  intro w hw z hz h
  obtain ⟨hmw, _, _, _, hrw⟩ := (mem_integralFixedEdgeWords_iff v w).mp hw
  obtain ⟨hmz, _, _, _, hrz⟩ := (mem_integralFixedEdgeWords_iff v z).mp hz
  have hm := hmw.trans hmz.symm
  have hl : w.length = z.length := by
    simpa [colorBinaryMask] using congrArg List.length hm
  have hf := colorReturnPoint_follows z hrz
  rw [← h] at hf
  exact colored_return_word_unique w z _ hl (colorScale_eq_of_mask_eq w z hm)
    (colorReturnPoint_follows w hrw) hf

theorem integralFixedEdgePoints_card_zeroResidue (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralFixedEdgePoints v).card =
      if colorDenom v ∣ colorWeightSum v then
        (edgeZeroResidueChoices v).card - 2 else 0 := by
  rw [integralFixedEdgePoints_card]
  exact integralFixedEdgeWords_card_zeroResidue v hs

#print axioms mem_integralFixedEdgePoints_iff
#print axioms integralFixedEdgePoints_card
#print axioms integralFixedEdgePoints_card_zeroResidue

/-! Explicit ordered weights and Boolean subset sums for manuscript
cor:count. The length premise prevents missing choices from being confused
with a subset of the prescribed ordinal set. -/

def edgeMaskWeights (j : ℕ) : List Bool → List ℤ
  | [] => []
  | false :: b => edgeMaskWeights (j+1) b
  | true :: b => ((2 : ℤ)^j * (3 : ℤ)^colorMaskCount b) ::
      edgeMaskWeights (j+1) b

def edgeSelectedSum : List ℤ → List Bool → ℤ
  | [], _ => 0
  | _, [] => 0
  | a :: as, q :: t => (if q then a else 0) + edgeSelectedSum as t

theorem edgeMaskWeights_length (b : List Bool) (j : ℕ) :
    (edgeMaskWeights j b).length = colorMaskCount b := by
  induction b generalizing j with
  | nil => rfl
  | cons p b ih =>
    cases p <;> simp [edgeMaskWeights, colorMaskCount, ih]

theorem edgeSelectedSum_edgeMaskWeights (b t : List Bool) (j : ℕ)
    (h : t.length = colorMaskCount b) :
    edgeSelectedSum (edgeMaskWeights j b) t =
      (2 : ℤ)^j * colorMass .one (colorEdgeWord b t) := by
  induction b generalizing t j with
  | nil => simp [edgeMaskWeights, edgeSelectedSum, colorEdgeWord, colorMass]
  | cons p b ih =>
    cases p with
    | false =>
      have ht : t.length = colorMaskCount b := by simpa [colorMaskCount] using h
      simp [edgeMaskWeights, colorEdgeWord, colorMass, ih t (j+1) ht, pow_succ] <;> ring
    | true =>
      cases t with
      | nil => simp [colorMaskCount] at h
      | cons q t =>
        have ht : t.length = colorMaskCount b := by simpa [colorMaskCount] using h
        have hscale : colorScale (colorEdgeWord b t) = (3 : ℤ)^colorMaskCount b := by
          rw [colorScale_eq, ← colorMaskCount_binary, colorEdgeWord_mask]
        cases q <;>
          simp [edgeMaskWeights, edgeSelectedSum, colorEdgeWord, colorMass,
            hscale, ih t (j+1) ht, pow_succ] <;> ring

theorem mem_edgeZeroResidueChoices_iff_weighted (v : List CarryColor)
    (t : List Bool) :
    t ∈ edgeZeroResidueChoices v ↔
      t.length = colorMaskCount (colorBinaryMask v) ∧
        colorDenom v ∣ edgeSelectedSum (edgeMaskWeights 0 (colorBinaryMask v)) t := by
  rw [mem_edgeZeroResidueChoices_iff]
  constructor
  · rintro ⟨hl, hd⟩
    have he := edgeSelectedSum_edgeMaskWeights (colorBinaryMask v) t 0 hl
    simp at he
    exact ⟨hl, by rw [he]; exact hd⟩
  · rintro ⟨hl, hd⟩
    have he := edgeSelectedSum_edgeMaskWeights (colorBinaryMask v) t 0 hl
    simp at he
    exact ⟨hl, by rw [he] at hd; exact hd⟩

#print axioms edgeMaskWeights_length
#print axioms edgeSelectedSum_edgeMaskWeights
#print axioms mem_edgeZeroResidueChoices_iff_weighted


/-! Transport of the fixed reference edge under a zero-fixing
permutation. These families count marked words. Distinct point counts
and the disjoint union of the three edges are separate obligations. -/

theorem colorMem_map_equiv_iff (e : CarryColor ≃ CarryColor)
    (c : CarryColor) (w : List CarryColor) :
    e c ∈ w.map e ↔ c ∈ w := by
  constructor
  · intro h
    obtain ⟨a, ha, he⟩ := List.mem_map.mp h
    exact (e.injective he) ▸ ha
  · intro h
    exact List.mem_map.mpr ⟨c, h, rfl⟩

theorem colorMap_equiv_cancel (e : CarryColor ≃ CarryColor)
    (w : List CarryColor) : (w.map e).map e.symm = w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    change e.symm (e c) :: (w.map e).map e.symm = c :: w
    rw [e.symm_apply_apply, ih]

noncomputable def integralRelabeledEdgeWords (v : List CarryColor)
    (e : CarryColor ≃ CarryColor) : Finset (List CarryColor) :=
  (integralFixedEdgeWords v).image (fun w => w.map e)

theorem mem_integralRelabeledEdgeWords_iff (v w : List CarryColor)
    (e : CarryColor ≃ CarryColor) (he : e .zero = .zero) :
    w ∈ integralRelabeledEdgeWords v e ↔
      colorBinaryMask w = colorBinaryMask v ∧
      e CarryColor.omegaSq ∉ w ∧ e CarryColor.one ∈ w ∧
      e CarryColor.omega ∈ w ∧
      (∃ x : Point, coloredFollows w x x) := by
  classical
  rw [integralRelabeledEdgeWords, Finset.mem_image]
  constructor
  · rintro ⟨u, hu, rfl⟩
    obtain ⟨hm, hg, h1, h2, hr⟩ := (mem_integralFixedEdgeWords_iff v u).mp hu
    exact ⟨(colorBinaryMask_map_equiv e he u).trans hm,
      fun h => hg ((colorMem_map_equiv_iff e _ u).mp h),
      (colorMem_map_equiv_iff e _ u).mpr h1,
      (colorMem_map_equiv_iff e _ u).mpr h2,
      (colored_partition_return_map_equiv e he u).mpr hr⟩
  · rintro ⟨hm, hg, h1, h2, hr⟩
    let u := w.map e.symm
    have hu : u.map e = w := colorMap_equiv_cancel e.symm w
    have hmask : colorBinaryMask u = colorBinaryMask v := by
      rw [← colorBinaryMask_map_equiv e he u, hu]
      exact hm
    have hng : CarryColor.omegaSq ∉ u := by
      intro h
      apply hg
      rw [← hu]
      exact (colorMem_map_equiv_iff e _ u).mpr h
    have h1' : CarryColor.one ∈ u := by
      apply (colorMem_map_equiv_iff e _ u).mp
      rwa [hu]
    have h2' : CarryColor.omega ∈ u := by
      apply (colorMem_map_equiv_iff e _ u).mp
      rwa [hu]
    have hr' : ∃ x : Point, coloredFollows u x x := by
      apply (colored_partition_return_map_equiv e he u).mp
      rwa [hu]
    exact ⟨u, (mem_integralFixedEdgeWords_iff v u).mpr
      ⟨hmask, hng, h1', h2', hr'⟩, hu⟩

theorem integralRelabeledEdgeWords_card (v : List CarryColor)
    (e : CarryColor ≃ CarryColor) :
    (integralRelabeledEdgeWords v e).card = (integralFixedEdgeWords v).card := by
  unfold integralRelabeledEdgeWords
  apply Finset.card_image_iff.mpr
  intro w _ z _ h
  have hh := congrArg (fun t : List CarryColor => t.map e.symm) h
  change (w.map e).map e.symm = (z.map e).map e.symm at hh
  rwa [colorMap_equiv_cancel, colorMap_equiv_cancel] at hh

theorem integralRelabeledEdgeWords_card_zeroResidue (v : List CarryColor)
    (e : CarryColor ≃ CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralRelabeledEdgeWords v e).card =
      if colorDenom v ∣ colorWeightSum v then
        (edgeZeroResidueChoices v).card - 2 else 0 := by
  rw [integralRelabeledEdgeWords_card]
  exact integralFixedEdgeWords_card_zeroResidue v hs

#print axioms colorMem_map_equiv_iff
#print axioms colorMap_equiv_cancel
#print axioms mem_integralRelabeledEdgeWords_iff
#print axioms integralRelabeledEdgeWords_card
#print axioms integralRelabeledEdgeWords_card_zeroResidue


/-! Transfer each relabeled edge to distinct integral returning points.
The zero-fixing premise is necessary for the itinerary and support
interpretation. The last lemma separates edges with incompatible support. -/

noncomputable def integralRelabeledEdgePoints (v : List CarryColor)
    (e : CarryColor ≃ CarryColor) : Finset Point :=
  (integralRelabeledEdgeWords v e).image colorReturnPoint

theorem mem_integralRelabeledEdgePoints_iff (v : List CarryColor) (x : Point)
    (e : CarryColor ≃ CarryColor) (he : e .zero = .zero) :
    x ∈ integralRelabeledEdgePoints v e ↔
      ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        e CarryColor.omegaSq ∉ w ∧ e CarryColor.one ∈ w ∧
        e CarryColor.omega ∈ w ∧ coloredFollows w x x := by
  classical
  rw [integralRelabeledEdgePoints, Finset.mem_image]
  constructor
  · rintro ⟨w, hw, rfl⟩
    obtain ⟨hm, hg, h1, h2, hr⟩ :=
      (mem_integralRelabeledEdgeWords_iff v w e he).mp hw
    exact ⟨w, hm, hg, h1, h2, colorReturnPoint_follows w hr⟩
  · rintro ⟨w, hm, hg, h1, h2, hr⟩
    have hex : ∃ y : Point, coloredFollows w y y := ⟨x, hr⟩
    have hn : w ≠ [] := by
      intro h
      simp [h] at h1
    exact ⟨w, (mem_integralRelabeledEdgeWords_iff v w e he).mpr
      ⟨hm, hg, h1, h2, hex⟩,
      colored_return_unique w _ x hn (colorReturnPoint_follows w hex) hr⟩

theorem integralRelabeledEdgePoints_card (v : List CarryColor)
    (e : CarryColor ≃ CarryColor) (he : e .zero = .zero) :
    (integralRelabeledEdgePoints v e).card =
      (integralRelabeledEdgeWords v e).card := by
  classical
  unfold integralRelabeledEdgePoints
  apply Finset.card_image_iff.mpr
  intro w hw z hz h
  obtain ⟨hmw, _, _, _, hrw⟩ :=
    (mem_integralRelabeledEdgeWords_iff v w e he).mp hw
  obtain ⟨hmz, _, _, _, hrz⟩ :=
    (mem_integralRelabeledEdgeWords_iff v z e he).mp hz
  have hm := hmw.trans hmz.symm
  have hl : w.length = z.length := by
    simpa [colorBinaryMask] using congrArg List.length hm
  have hf := colorReturnPoint_follows z hrz
  rw [← h] at hf
  exact colored_return_word_unique w z _ hl (colorScale_eq_of_mask_eq w z hm)
    (colorReturnPoint_follows w hrw) hf

theorem integralRelabeledEdgePoints_card_zeroResidue (v : List CarryColor)
    (e : CarryColor ≃ CarryColor) (he : e .zero = .zero)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralRelabeledEdgePoints v e).card =
      if colorDenom v ∣ colorWeightSum v then
        (edgeZeroResidueChoices v).card - 2 else 0 := by
  rw [integralRelabeledEdgePoints_card v e he]
  exact integralRelabeledEdgeWords_card_zeroResidue v e hs

theorem integralRelabeledEdgePoints_disjoint (v : List CarryColor)
    (e f : CarryColor ≃ CarryColor)
    (he : e .zero = .zero) (hf : f .zero = .zero)
    (hc : e CarryColor.omegaSq = f CarryColor.one ∨
      e CarryColor.omegaSq = f CarryColor.omega) :
    Disjoint (integralRelabeledEdgePoints v e)
      (integralRelabeledEdgePoints v f) := by
  classical
  apply Finset.disjoint_left.mpr
  intro x hx hy
  obtain ⟨w, hmw, hgw, _, _, hw⟩ :=
    (mem_integralRelabeledEdgePoints_iff v x e he).mp hx
  obtain ⟨z, hmz, _, h1z, h2z, hz⟩ :=
    (mem_integralRelabeledEdgePoints_iff v x f hf).mp hy
  have hm := hmw.trans hmz.symm
  have hl : w.length = z.length := by
    simpa [colorBinaryMask] using congrArg List.length hm
  have h : w = z :=
    colored_return_word_unique w z x hl (colorScale_eq_of_mask_eq w z hm) hw hz
  rw [h] at hgw
  rcases hc with hc | hc
  · exact hgw (hc.symm ▸ h1z)
  · exact hgw (hc.symm ▸ h2z)

#print axioms mem_integralRelabeledEdgePoints_iff
#print axioms integralRelabeledEdgePoints_card
#print axioms integralRelabeledEdgePoints_card_zeroResidue
#print axioms integralRelabeledEdgePoints_disjoint


/-! The three concrete reference-edge transports, with distinct missing
nonzero colors. This counts their union; the exhaustive support and real
geometric interpretations are separate obligations. -/

noncomputable def integralThreeEdgePoints (v : List CarryColor) : Finset Point :=
  (integralRelabeledEdgePoints v (Equiv.refl CarryColor) ∪
    integralRelabeledEdgePoints v (Equiv.swap CarryColor.omegaSq CarryColor.omega)) ∪
    integralRelabeledEdgePoints v (Equiv.swap CarryColor.omegaSq CarryColor.one)

theorem integralThreeEdgePoints_card (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralThreeEdgePoints v).card =
      if colorDenom v ∣ colorWeightSum v then
        3 * ((edgeZeroResidueChoices v).card - 2) else 0 := by
  classical
  let e : CarryColor ≃ CarryColor := Equiv.refl CarryColor
  let f : CarryColor ≃ CarryColor := Equiv.swap CarryColor.omegaSq CarryColor.omega
  let g : CarryColor ≃ CarryColor := Equiv.swap CarryColor.omegaSq CarryColor.one
  have he : e .zero = .zero := rfl
  have hf : f .zero = .zero := by decide
  have hg : g .zero = .zero := by decide
  have hef : Disjoint (integralRelabeledEdgePoints v e)
      (integralRelabeledEdgePoints v f) :=
    integralRelabeledEdgePoints_disjoint v e f he hf (by decide)
  have heg : Disjoint (integralRelabeledEdgePoints v e)
      (integralRelabeledEdgePoints v g) :=
    integralRelabeledEdgePoints_disjoint v e g he hg (by decide)
  have hfg : Disjoint (integralRelabeledEdgePoints v f)
      (integralRelabeledEdgePoints v g) :=
    integralRelabeledEdgePoints_disjoint v f g hf hg (by decide)
  have h : Disjoint
      (integralRelabeledEdgePoints v e ∪ integralRelabeledEdgePoints v f)
      (integralRelabeledEdgePoints v g) := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    rcases Finset.mem_union.mp hx with hx | hx
    · exact Finset.disjoint_left.mp heg hx hy
    · exact Finset.disjoint_left.mp hfg hx hy
  change ((integralRelabeledEdgePoints v e ∪ integralRelabeledEdgePoints v f) ∪
    integralRelabeledEdgePoints v g).card = _
  rw [Finset.card_union_of_disjoint h, Finset.card_union_of_disjoint hef,
    integralRelabeledEdgePoints_card_zeroResidue v e he hs,
    integralRelabeledEdgePoints_card_zeroResidue v f hf hs,
    integralRelabeledEdgePoints_card_zeroResidue v g hg hs]
  split <;> omega

#print axioms integralThreeEdgePoints_card


/-! The three transported families exhaust exactly two nonzero colors.
This is an arithmetic support statement, not yet a real convex-face theorem. -/

theorem mem_integralThreeEdgePoints_iff (v : List CarryColor) (x : Point) :
    x ∈ integralThreeEdgePoints v ↔
      ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        coloredFollows w x x ∧
        ((CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w) ∨
         (CarryColor.omega ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omegaSq ∈ w) ∨
         (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.omega ∈ w)) := by
  classical
  let e : CarryColor ≃ CarryColor := Equiv.refl CarryColor
  let f : CarryColor ≃ CarryColor := Equiv.swap CarryColor.omegaSq CarryColor.omega
  let g : CarryColor ≃ CarryColor := Equiv.swap CarryColor.omegaSq CarryColor.one
  have he : e .zero = .zero := rfl
  have hf : f .zero = .zero := by decide
  have hg : g .zero = .zero := by decide
  have fe : f .omegaSq = .omega := by decide
  have f1 : f .one = .one := by decide
  have f2 : f .omega = .omegaSq := by decide
  have ge : g .omegaSq = .one := by decide
  have g1 : g .one = .omegaSq := by decide
  have g2 : g .omega = .omega := by decide
  have E := mem_integralRelabeledEdgePoints_iff v x e he
  have F := mem_integralRelabeledEdgePoints_iff v x f hf
  have G := mem_integralRelabeledEdgePoints_iff v x g hg
  rw [fe, f1, f2] at F
  rw [ge, g1, g2] at G
  change x ∈ (integralRelabeledEdgePoints v e ∪ integralRelabeledEdgePoints v f) ∪
    integralRelabeledEdgePoints v g ↔ _
  rw [Finset.mem_union, Finset.mem_union, E, F, G]
  constructor
  · rintro ((⟨w, hm, hn, h1, h2, hr⟩ | ⟨w, hm, hn, h1, h2, hr⟩) |
      ⟨w, hm, hn, h1, h2, hr⟩)
    · exact ⟨w, hm, hr, Or.inl ⟨hn, h1, h2⟩⟩
    · exact ⟨w, hm, hr, Or.inr (Or.inl ⟨hn, h1, h2⟩)⟩
    · exact ⟨w, hm, hr, Or.inr (Or.inr ⟨hn, h1, h2⟩)⟩
  · rintro ⟨w, hm, hr, h | h | h⟩
    · exact Or.inl (Or.inl ⟨w, hm, h.1, h.2.1, h.2.2, hr⟩)
    · exact Or.inl (Or.inr ⟨w, hm, h.1, h.2.1, h.2.2, hr⟩)
    · exact Or.inr ⟨w, hm, h.1, h.2.1, h.2.2, hr⟩

#print axioms mem_integralThreeEdgePoints_iff

/-! The manuscript uses the nonnegative modulus M = |D| rather than
the signed closing denominator D. Divisibility is unchanged even for
the negative-denominator itineraries. No indexed subset or real geometry
claim is made in this bridge. -/

theorem colorDenom_abs_dvd_iff (v : List CarryColor) (a : ℤ) :
    |colorDenom v| ∣ a ↔ colorDenom v ∣ a := by
  by_cases h : 0 ≤ colorDenom v
  · rw [abs_of_nonneg h]
  · rw [abs_of_neg (lt_of_not_ge h)]
    constructor
    · rintro ⟨k, hk⟩
      exact ⟨-k, by rw [hk]; ring⟩
    · rintro ⟨k, hk⟩
      exact ⟨-k, by rw [hk]; ring⟩

theorem mem_edgeZeroResidueChoices_iff_abs_weighted
    (v : List CarryColor) (t : List Bool) :
    t ∈ edgeZeroResidueChoices v ↔
      t.length = colorMaskCount (colorBinaryMask v) ∧
        |colorDenom v| ∣ edgeSelectedSum (edgeMaskWeights 0 (colorBinaryMask v)) t := by
  rw [colorDenom_abs_dvd_iff]
  exact mem_edgeZeroResidueChoices_iff_weighted v t

theorem integralThreeEdgePoints_card_abs (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralThreeEdgePoints v).card =
      if |colorDenom v| ∣ colorWeightSum v then
        3 * ((edgeZeroResidueChoices v).card - 2) else 0 := by
  by_cases h : colorDenom v ∣ colorWeightSum v
  · have ha : |colorDenom v| ∣ colorWeightSum v :=
      (colorDenom_abs_dvd_iff v _).mpr h
    simpa only [if_pos h, if_pos ha] using integralThreeEdgePoints_card v hs
  · have ha : ¬ (|colorDenom v| ∣ colorWeightSum v) :=
      fun ha => h ((colorDenom_abs_dvd_iff v _).mp ha)
    simpa only [if_neg h, if_neg ha] using integralThreeEdgePoints_card v hs

#print axioms colorDenom_abs_dvd_iff
#print axioms mem_edgeZeroResidueChoices_iff_abs_weighted
#print axioms integralThreeEdgePoints_card_abs

/-! The total of the ordered weights is H. Complementary Boolean choices
partition this total, provided there is exactly one choice per weight.
These are finite identities for the proof of manuscript cor:count. -/

theorem edgeMaskWeights_sum (v : List CarryColor) (j : ℕ) :
    (edgeMaskWeights j (colorBinaryMask v)).sum =
      (2 : ℤ)^j * colorWeightSum v := by
  induction v generalizing j with
  | nil => simp [colorBinaryMask, edgeMaskWeights, colorWeightSum]
  | cons c v ih =>
    have hs : (3 : ℤ)^colorMaskCount (colorBinaryMask v) = colorScale v := by
      rw [colorMaskCount_binary, colorScale_eq]
    change (edgeMaskWeights j
      (decide (c ≠ CarryColor.zero) :: colorBinaryMask v)).sum = _
    cases c <;>
      simp [edgeMaskWeights, colorWeightSum, ih, hs, pow_succ] <;> ring

theorem edgeSelectedSum_complement (a : List ℤ) (t : List Bool)
    (h : t.length = a.length) :
    edgeSelectedSum a t + edgeSelectedSum a (t.map fun q => !q) =
      a.sum := by
  induction a generalizing t with
  | nil => simp [edgeSelectedSum]
  | cons x a ih =>
    cases t with
    | nil => simp at h
    | cons q t =>
      have ht : t.length = a.length := by simpa using h
      have he := ih t ht
      cases q <;> simp [edgeSelectedSum] <;> omega

#print axioms edgeMaskWeights_sum
#print axioms edgeSelectedSum_complement

/-! Complementation preserves the zero-residue condition when the total
weight is divisible by the modulus. The total-divisibility premise is
essential, not a conclusion of this equivalence. -/
theorem edgeSelectedSum_complement_dvd_iff (a : List ℤ) (t : List Bool)
    (d : ℤ) (h : t.length = a.length) (hd : d ∣ a.sum) :
    d ∣ edgeSelectedSum a (t.map fun q => !q) ↔
      d ∣ edgeSelectedSum a t := by
  have he := edgeSelectedSum_complement a t h
  constructor
  · intro ht
    have hc : edgeSelectedSum a t =
        a.sum - edgeSelectedSum a (t.map fun q => !q) := by omega
    rw [hc]
    exact dvd_sub hd ht
  · intro ht
    have hc : edgeSelectedSum a (t.map fun q => !q) =
        a.sum - edgeSelectedSum a t := by omega
    rw [hc]
    exact dvd_sub hd ht

theorem mem_edgeZeroResidueChoices_complement_iff (v : List CarryColor)
    (t : List Bool) (hd : |colorDenom v| ∣ colorWeightSum v) :
    (t.map fun q => !q) ∈ edgeZeroResidueChoices v ↔
      t ∈ edgeZeroResidueChoices v := by
  have hs : (edgeMaskWeights 0 (colorBinaryMask v)).sum =
      colorWeightSum v := by
    simpa using edgeMaskWeights_sum v 0
  have hsum : |colorDenom v| ∣ (edgeMaskWeights 0 (colorBinaryMask v)).sum := by
    rw [hs]
    exact hd
  simp only [mem_edgeZeroResidueChoices_iff_abs_weighted, List.length_map]
  constructor
  · rintro ⟨hl, hm⟩
    have hlen : t.length = (edgeMaskWeights 0 (colorBinaryMask v)).length :=
      hl.trans (edgeMaskWeights_length (colorBinaryMask v) 0).symm
    exact ⟨hl, (edgeSelectedSum_complement_dvd_iff _ t _ hlen hsum).mp hm⟩
  · rintro ⟨hl, hm⟩
    have hlen : t.length = (edgeMaskWeights 0 (colorBinaryMask v)).length :=
      hl.trans (edgeMaskWeights_length (colorBinaryMask v) 0).symm
    exact ⟨hl, (edgeSelectedSum_complement_dvd_iff _ t _ hlen hsum).mpr hm⟩

#print axioms edgeSelectedSum_complement_dvd_iff
#print axioms mem_edgeZeroResidueChoices_complement_iff

/-! The finite ordinal subset encoding used in manuscript cor:count.
This is the bijection with fixed-length Boolean lists; a separate
lemma is needed to identify the selected sum with a Finset sum. -/

def edgeOrdinalChoices {n : ℕ} (S : Finset (Fin n)) : List Bool :=
  List.ofFn (fun i : Fin n => decide (i ∈ S))

theorem edgeOrdinalChoices_injective (n : ℕ) :
    Function.Injective (@edgeOrdinalChoices n) := by
  intro S T h
  unfold edgeOrdinalChoices at h
  have hh := List.ofFn_injective h
  ext i
  have hi := congrFun hh i
  by_cases hs : i ∈ S <;> by_cases ht : i ∈ T <;> simp_all

theorem exists_edgeOrdinalChoices_iff (n : ℕ) (t : List Bool) :
    (∃ S : Finset (Fin n), edgeOrdinalChoices S = t) ↔ t.length = n := by
  constructor
  · rintro ⟨S, rfl⟩
    simp [edgeOrdinalChoices]
  · intro h
    subst n
    classical
    refine ⟨Finset.univ.filter (fun i : Fin t.length => t.get i = true), ?_⟩
    have hf : (fun i : Fin t.length =>
        decide (i ∈ Finset.univ.filter (fun j : Fin t.length => t.get j = true))) =
        t.get := by
      funext i
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      cases t.get i <;> simp
    unfold edgeOrdinalChoices
    rw [hf, List.ofFn_get]

#print axioms edgeOrdinalChoices_injective
#print axioms exists_edgeOrdinalChoices_iff


/-! Indexed finite sums for the ordinal subset encoding of cor:count.
Using Fin indices retains multiplicity even when weight values coincide. -/

theorem edgeSelectedSum_ofFn (n : ℕ) (f : Fin n → ℤ)
    (q : Fin n → Bool) :
    edgeSelectedSum (List.ofFn f) (List.ofFn q) =
      Finset.univ.sum (fun i : Fin n => if q i then f i else 0) := by
  induction n with
  | zero => simp [List.ofFn_zero, edgeSelectedSum]
  | succ n ih =>
    rw [List.ofFn_succ, List.ofFn_succ, edgeSelectedSum,
      Fin.sum_univ_succ, ih]

theorem edgeSelectedSum_ordinal_ofFn (n : ℕ) (f : Fin n → ℤ)
    (S : Finset (Fin n)) :
    edgeSelectedSum (List.ofFn f) (edgeOrdinalChoices S) = S.sum f := by
  classical
  have hfilter : Finset.univ.filter (fun i : Fin n => i ∈ S) = S := by
    ext i
    simp
  calc
    edgeSelectedSum (List.ofFn f) (edgeOrdinalChoices S) =
        Finset.univ.sum (fun i : Fin n => if i ∈ S then f i else 0) := by
      rw [edgeOrdinalChoices, edgeSelectedSum_ofFn]
      apply Finset.sum_congr rfl
      intro i hi
      by_cases hm : i ∈ S <;> simp [hm]
    _ = S.sum f := by rw [← Finset.sum_filter, hfilter]

theorem edgeSelectedSum_ordinal (a : List ℤ)
    (S : Finset (Fin a.length)) :
    edgeSelectedSum a (edgeOrdinalChoices S) = S.sum a.get := by
  simpa only [List.ofFn_get] using edgeSelectedSum_ordinal_ofFn a.length a.get S

#print axioms edgeSelectedSum_ofFn
#print axioms edgeSelectedSum_ordinal_ofFn
#print axioms edgeSelectedSum_ordinal

/-! Filter the ordinal subsets by the manuscript's zero-residue condition.
The index length is the actual weight-list length, already proved equal
to the odd count by edgeMaskWeights_length. -/

noncomputable def edgeOrdinalZeroResidueSubsets (v : List CarryColor) :
    Finset (Finset (Fin (edgeMaskWeights 0 (colorBinaryMask v)).length)) := by
  classical
  exact Finset.univ.filter (fun S =>
    |colorDenom v| ∣ S.sum (edgeMaskWeights 0 (colorBinaryMask v)).get)

theorem mem_edgeOrdinalZeroResidueSubsets_iff (v : List CarryColor)
    (S : Finset (Fin (edgeMaskWeights 0 (colorBinaryMask v)).length)) :
    S ∈ edgeOrdinalZeroResidueSubsets v ↔
      edgeOrdinalChoices S ∈ edgeZeroResidueChoices v := by
  classical
  have hl : (edgeOrdinalChoices S).length = colorMaskCount (colorBinaryMask v) := by
    rw [edgeOrdinalChoices, List.length_ofFn, edgeMaskWeights_length]
  rw [mem_edgeZeroResidueChoices_iff_abs_weighted, edgeSelectedSum_ordinal]
  simp only [edgeOrdinalZeroResidueSubsets, Finset.mem_filter,
    Finset.mem_univ, true_and, hl]

theorem edgeOrdinalZeroResidueSubsets_image (v : List CarryColor) :
    (edgeOrdinalZeroResidueSubsets v).image (fun S => edgeOrdinalChoices S) =
      edgeZeroResidueChoices v := by
  classical
  ext t
  rw [Finset.mem_image]
  constructor
  · rintro ⟨S, hS, rfl⟩
    exact (mem_edgeOrdinalZeroResidueSubsets_iff v S).mp hS
  · intro ht
    have hl := ((mem_edgeZeroResidueChoices_iff_abs_weighted v t).mp ht).1
    have hlen : t.length = (edgeMaskWeights 0 (colorBinaryMask v)).length :=
      hl.trans (edgeMaskWeights_length (colorBinaryMask v) 0).symm
    obtain ⟨S, hS⟩ := (exists_edgeOrdinalChoices_iff _ t).mpr hlen
    refine ⟨S, (mem_edgeOrdinalZeroResidueSubsets_iff v S).mpr ?_, hS⟩
    rw [hS]
    exact ht

theorem edgeOrdinalZeroResidueSubsets_card (v : List CarryColor) :
    (edgeZeroResidueChoices v).card = (edgeOrdinalZeroResidueSubsets v).card := by
  classical
  rw [← edgeOrdinalZeroResidueSubsets_image v]
  apply Finset.card_image_iff.mpr
  intro S hS T hT h
  exact edgeOrdinalChoices_injective _ h

theorem integralThreeEdgePoints_card_ordinal (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralThreeEdgePoints v).card =
      if |colorDenom v| ∣ colorWeightSum v then
        3 * ((edgeOrdinalZeroResidueSubsets v).card - 2) else 0 := by
  rw [integralThreeEdgePoints_card_abs v hs, edgeOrdinalZeroResidueSubsets_card]

#print axioms mem_edgeOrdinalZeroResidueSubsets_iff
#print axioms edgeOrdinalZeroResidueSubsets_image
#print axioms edgeOrdinalZeroResidueSubsets_card
#print axioms integralThreeEdgePoints_card_ordinal

/-! Identify each manuscript weight by its binary position and its rank
among the nonzero positions. The lookup is optional so the statement does
not require a dependent cast between the binary and ordinal indices. -/

theorem edgeMaskCount_at_true (b : List Bool) (i : ℕ)
    (hi : b[i]? = some true) :
    colorMaskCount b = colorMaskCount (b.take i) + 1 +
      colorMaskCount (b.drop (i+1)) := by
  induction b generalizing i with
  | nil => simp at hi
  | cons p b ih =>
    cases i with
    | zero =>
      have hp : p = true := by simpa using hi
      subst p
      simp [colorMaskCount] <;> omega
    | succ i =>
      have hh : b[i]? = some true := by simpa using hi
      have h := ih i hh
      change colorMaskCount (p :: b) =
        colorMaskCount (p :: b.take i) + 1 + colorMaskCount (b.drop (i+1))
      simp only [colorMaskCount]
      omega

theorem edgeMaskWeights_get_at_true (b : List Bool) (j i : ℕ)
    (hi : b[i]? = some true) :
    (edgeMaskWeights j b)[colorMaskCount (b.take i)]? =
      some ((2 : ℤ)^(j+i) * (3 : ℤ)^colorMaskCount (b.drop (i+1))) := by
  induction b generalizing j i with
  | nil => simp at hi
  | cons p b ih =>
    cases i with
    | zero =>
      have hp : p = true := by simpa using hi
      subst p
      simp [edgeMaskWeights, colorMaskCount]
    | succ i =>
      have hh : b[i]? = some true := by simpa using hi
      have he : j+1+i = j+(i+1) := by omega
      cases p <;>
        change (edgeMaskWeights (j+1) b)[colorMaskCount (b.take i)]? =
          some ((2 : ℤ)^(j+(i+1)) * (3 : ℤ)^colorMaskCount (b.drop (i+1)))
      all_goals simpa only [he] using ih (j+1) i hh

theorem edgeMaskWeights_get_ordinal_at_true (b : List Bool) (j i : ℕ)
    (hi : b[i]? = some true) :
    (edgeMaskWeights j b)[colorMaskCount (b.take i)]? =
      some ((2 : ℤ)^(j+i) *
        (3 : ℤ)^(colorMaskCount b - 1 - colorMaskCount (b.take i))) := by
  have h := edgeMaskCount_at_true b i hi
  have he : colorMaskCount (b.drop (i+1)) =
      colorMaskCount b - 1 - colorMaskCount (b.take i) := by omega
  rw [edgeMaskWeights_get_at_true b j i hi, he]

#print axioms edgeMaskCount_at_true
#print axioms edgeMaskWeights_get_at_true
#print axioms edgeMaskWeights_get_ordinal_at_true


/-! Every ordinal rank is realized by a nonzero binary position.
This completes the existence direction of the explicit positional lookup. -/

theorem exists_edgeMask_true_at_rank (b : List Bool) (r : ℕ)
    (hr : r < colorMaskCount b) :
    ∃ i : ℕ, b[i]? = some true ∧ colorMaskCount (b.take i) = r := by
  induction b generalizing r with
  | nil => simp [colorMaskCount] at hr
  | cons p b ih =>
    cases p with
    | false =>
      have ht : r < colorMaskCount b := by simpa [colorMaskCount] using hr
      obtain ⟨i, hi, he⟩ := ih r ht
      refine ⟨i+1, ?_, ?_⟩
      · simpa using hi
      · change colorMaskCount (false :: b.take i) = r
        simpa [colorMaskCount] using he
    | true =>
      cases r with
      | zero => exact ⟨0, rfl, rfl⟩
      | succ r =>
        have ht : r < colorMaskCount b := by
          simpa [colorMaskCount] using hr
        obtain ⟨i, hi, he⟩ := ih r ht
        refine ⟨i+1, ?_, ?_⟩
        · simpa using hi
        · change colorMaskCount (true :: b.take i) = r+1
          simp [colorMaskCount, he]

theorem edgeMaskWeights_get_rank (b : List Bool) (j r : ℕ)
    (hr : r < colorMaskCount b) :
    ∃ i : ℕ, b[i]? = some true ∧ colorMaskCount (b.take i) = r ∧
      (edgeMaskWeights j b)[r]? =
        some ((2 : ℤ)^(j+i) * (3 : ℤ)^(colorMaskCount b - 1 - r)) := by
  obtain ⟨i, hi, he⟩ := exists_edgeMask_true_at_rank b r hr
  refine ⟨i, hi, he, ?_⟩
  simpa only [he] using edgeMaskWeights_get_ordinal_at_true b j i hi

#print axioms exists_edgeMask_true_at_rank
#print axioms edgeMaskWeights_get_rank


/-! The true positions occur in strictly increasing ordinal rank.
This proves uniqueness of the positional representative without assuming
that the list of numerical weights has already been shown injective. -/
theorem edgeMaskRank_strictMono (b : List Bool) (i k : ℕ)
    (hi : b[i]? = some true) (hk : b[k]? = some true) (hik : i < k) :
    colorMaskCount (b.take i) < colorMaskCount (b.take k) := by
  induction b generalizing i k with
  | nil => simp at hi
  | cons p b ih =>
    cases i with
    | zero =>
      cases k with
      | zero => omega
      | succ k =>
        have hp : p = true := by simpa using hi
        change colorMaskCount [] < colorMaskCount (p :: b.take k)
        simp [colorMaskCount, hp] <;> omega
    | succ i =>
      cases k with
      | zero => omega
      | succ k =>
        have hti : b[i]? = some true := by simpa using hi
        have htk : b[k]? = some true := by simpa using hk
        have h := ih i k hti htk (by omega)
        change colorMaskCount (p :: b.take i) <
          colorMaskCount (p :: b.take k)
        simp only [colorMaskCount]
        omega

theorem edgeMaskRank_injective (b : List Bool) (i k : ℕ)
    (hi : b[i]? = some true) (hk : b[k]? = some true)
    (he : colorMaskCount (b.take i) = colorMaskCount (b.take k)) :
    i = k := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have hh := edgeMaskRank_strictMono b i k hi hk h
    omega
  · have hh := edgeMaskRank_strictMono b k i hk hi h
    omega

#print axioms edgeMaskRank_strictMono
#print axioms edgeMaskRank_injective


/-! Finite coefficient recursion for the subset product in cor:count.
Keep the Boolean choices themselves, not a set of distinct numerical
sums: different subsets at the same residue contribute separately. -/

noncomputable def edgeResidueChoices (a : List ℤ) (d r : ℤ) :
    Finset (List Bool) := by
  classical
  exact (edgeBoolWordsOfLength a.length).filter
    (fun t => d ∣ edgeSelectedSum a t - r)

theorem mem_edgeResidueChoices_iff (a : List ℤ) (d r : ℤ) (t : List Bool) :
    t ∈ edgeResidueChoices a d r ↔
      t.length = a.length ∧ d ∣ edgeSelectedSum a t - r := by
  classical
  simp only [edgeResidueChoices, Finset.mem_filter, mem_edgeBoolWordsOfLength_iff]

theorem edgeResidueChoices_cons (x : ℤ) (a : List ℤ) (d r : ℤ) :
    edgeResidueChoices (x :: a) d r =
      ((edgeResidueChoices a d r).image (List.cons false)) ∪
      ((edgeResidueChoices a d (r-x)).image (List.cons true)) := by
  classical
  ext t
  constructor
  · intro ht
    obtain ⟨hl, hd⟩ := (mem_edgeResidueChoices_iff _ _ _ _).mp ht
    cases t with
    | nil => simp at hl
    | cons q u =>
      have hu : u.length = a.length := by simpa using hl
      cases q with
      | false =>
        apply Finset.mem_union.mpr
        left
        refine Finset.mem_image.mpr ⟨u, ?_, rfl⟩
        exact (mem_edgeResidueChoices_iff _ _ _ _).mpr
          ⟨hu, by simpa [edgeSelectedSum] using hd⟩
      | true =>
        apply Finset.mem_union.mpr
        right
        refine Finset.mem_image.mpr ⟨u, ?_, rfl⟩
        have he : edgeSelectedSum (x :: a) (true :: u) - r =
            edgeSelectedSum a u - (r-x) := by
          simp [edgeSelectedSum] <;> ring
        exact (mem_edgeResidueChoices_iff _ _ _ _).mpr
          ⟨hu, by rw [he] at hd; exact hd⟩
  · intro ht
    rcases Finset.mem_union.mp ht with ht | ht
    · obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp ht
      obtain ⟨hl, hd⟩ := (mem_edgeResidueChoices_iff _ _ _ _).mp hu
      exact (mem_edgeResidueChoices_iff _ _ _ _).mpr
        ⟨by simp [hl], by simpa [edgeSelectedSum] using hd⟩
    · obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp ht
      obtain ⟨hl, hd⟩ := (mem_edgeResidueChoices_iff _ _ _ _).mp hu
      have he : edgeSelectedSum (x :: a) (true :: u) - r =
          edgeSelectedSum a u - (r-x) := by
        simp [edgeSelectedSum] <;> ring
      exact (mem_edgeResidueChoices_iff _ _ _ _).mpr
        ⟨by simp [hl], by rw [he]; exact hd⟩

theorem edgeResidueChoices_card_cons (x : ℤ) (a : List ℤ) (d r : ℤ) :
    (edgeResidueChoices (x :: a) d r).card =
      (edgeResidueChoices a d r).card +
      (edgeResidueChoices a d (r-x)).card := by
  classical
  have hdis : Disjoint
      ((edgeResidueChoices a d r).image (List.cons false))
      ((edgeResidueChoices a d (r-x)).image (List.cons true)) := by
    apply Finset.disjoint_left.mpr
    intro t ht hu
    obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨v, _, hv⟩ := Finset.mem_image.mp hu
    simp at hv
  have hc (s : Finset (List Bool)) (q : Bool) :
      (s.image (List.cons q)).card = s.card := by
    apply Finset.card_image_iff.mpr
    intro u hu v hv h
    exact (List.cons.inj h).2
  rw [edgeResidueChoices_cons, Finset.card_union_of_disjoint hdis, hc, hc]

theorem edgeResidueChoices_zero_eq (v : List CarryColor) :
    edgeResidueChoices (edgeMaskWeights 0 (colorBinaryMask v)) |colorDenom v| 0 =
      edgeZeroResidueChoices v := by
  classical
  ext t
  rw [mem_edgeResidueChoices_iff, mem_edgeZeroResidueChoices_iff_abs_weighted,
    edgeMaskWeights_length, sub_zero]

#print axioms mem_edgeResidueChoices_iff
#print axioms edgeResidueChoices_cons
#print axioms edgeResidueChoices_card_cons
#print axioms edgeResidueChoices_zero_eq


/-! Group-ring coefficient of the subset product in manuscript cor:count.
The group algebra is over the integers, and each exponent is reduced in ZMod. -/

theorem edgeResidueChoices_card_nil (d r : ℤ) :
    (edgeResidueChoices [] d r).card = if d ∣ -r then 1 else 0 := by
  classical
  by_cases h : d ∣ -r <;>
    simp [edgeResidueChoices, edgeBoolWordsOfLength, edgeSelectedSum, h]

noncomputable def edgeResidueProduct (m : ℕ) :
    List ℤ → AddMonoidAlgebra ℤ (ZMod m)
  | [] => 1
  | x :: a => edgeResidueProduct m a * (1 + AddMonoidAlgebra.single (x : ZMod m) 1)

theorem edgeResidueProduct_coeff (m : ℕ) (a : List ℤ) (r : ℤ) :
    (edgeResidueProduct m a).coeff (r : ZMod m) =
      ((edgeResidueChoices a (m : ℤ) r).card : ℤ) := by
  classical
  induction a generalizing r with
  | nil =>
    have he : (0 : ZMod m) = (r : ZMod m) ↔ (m : ℤ) ∣ -r := by
      calc
        (0 : ZMod m) = (r : ZMod m) ↔ (r : ZMod m) = 0 := eq_comm
        _ ↔ (m : ℤ) ∣ -r := by
          simpa only [Int.cast_zero, zero_sub] using ZMod.intCast_eq_intCast_iff_dvd_sub r 0 m
    rw [edgeResidueProduct, edgeResidueChoices_card_nil,
      AddMonoidAlgebra.one_def, AddMonoidAlgebra.coeff_single_apply]
    by_cases hd : (m : ℤ) ∣ -r <;> simp [he, hd]
  | cons x a ih =>
    rw [edgeResidueProduct, mul_add, mul_one]
    change (edgeResidueProduct m a).coeff (r : ZMod m) +
      (edgeResidueProduct m a * AddMonoidAlgebra.single (x : ZMod m) 1).coeff
        (r : ZMod m) = _
    rw [AddMonoidAlgebra.coeff_mul_single_apply, mul_one]
    have hx : (r : ZMod m) + -(x : ZMod m) = ((r-x : ℤ) : ZMod m) := by
      simp [sub_eq_add_neg]
    rw [hx, ih r, ih (r-x), edgeResidueChoices_card_cons, Nat.cast_add]

theorem edgeResidueProduct_zero_coeff (v : List CarryColor) :
    (edgeResidueProduct (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0 =
      ((edgeZeroResidueChoices v).card : ℤ) := by
  have h := edgeResidueProduct_coeff (colorDenom v).natAbs
    (edgeMaskWeights 0 (colorBinaryMask v)) 0
  rw [Int.natCast_natAbs, edgeResidueChoices_zero_eq] at h
  simpa using h

#print axioms edgeResidueChoices_card_nil
#print axioms edgeResidueProduct_coeff
#print axioms edgeResidueProduct_zero_coeff


/-! Connect the verified group-ring coefficient to the actual ordinal
subset count and the open-edge point cardinality in manuscript cor:count.
The positive odd-count premise rules out the empty-word degeneracy. -/

theorem edgeResidueProduct_modulus_pos (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    0 < (colorDenom v).natAbs := by
  apply Int.natAbs_pos.mpr
  apply colorDenom_ne_zero
  intro he
  subst v
  simp [colorBinaryMask, colorMaskCount] at hs

theorem edgeResidueProduct_zero_coeff_ordinal (v : List CarryColor) :
    (edgeResidueProduct (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0 =
      ((edgeOrdinalZeroResidueSubsets v).card : ℤ) := by
  rw [edgeResidueProduct_zero_coeff, edgeOrdinalZeroResidueSubsets_card]

theorem integralThreeEdgePoints_card_groupRing (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralThreeEdgePoints v).card =
      if |colorDenom v| ∣ colorWeightSum v then
        3 * (((edgeResidueProduct (colorDenom v).natAbs
          (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0).toNat - 2)
      else 0 := by
  rw [edgeResidueProduct_zero_coeff]
  simpa using integralThreeEdgePoints_card_abs v hs

#print axioms edgeResidueProduct_modulus_pos
#print axioms edgeResidueProduct_zero_coeff_ordinal
#print axioms integralThreeEdgePoints_card_groupRing

/-! Two-dimensional group-ring factor of cor:count. The three
monomials encode the three nonzero color vectors; coincident residues
are added, not deduplicated. -/

noncomputable def threeColorResidueProduct (m : ℕ) :
    List ℤ → AddMonoidAlgebra ℤ (ZMod m × ZMod m)
  | [] => 1
  | x :: a => threeColorResidueProduct m a *
      (AddMonoidAlgebra.single ((x : ZMod m), 0) 1 +
       AddMonoidAlgebra.single (0, (x : ZMod m)) 1 +
       AddMonoidAlgebra.single (-(x : ZMod m), -(x : ZMod m)) 1)

theorem threeColorResidueProduct_coeff_nil (m : ℕ)
    (r : ZMod m × ZMod m) :
    (threeColorResidueProduct m []).coeff r =
      if 0 = r then 1 else 0 := by
  classical
  rw [threeColorResidueProduct, AddMonoidAlgebra.one_def,
    AddMonoidAlgebra.coeff_single_apply]

theorem threeColorResidueProduct_coeff_cons (m : ℕ) (x : ℤ)
    (a : List ℤ) (r : ZMod m × ZMod m) :
    (threeColorResidueProduct m (x :: a)).coeff r =
      (threeColorResidueProduct m a).coeff (r + -((x : ZMod m), 0)) +
      (threeColorResidueProduct m a).coeff (r + -(0, (x : ZMod m))) +
      (threeColorResidueProduct m a).coeff
        (r + -(-(x : ZMod m), -(x : ZMod m))) := by
  classical
  rw [threeColorResidueProduct, mul_add, mul_add]
  change
    (threeColorResidueProduct m a *
      AddMonoidAlgebra.single ((x : ZMod m), 0) 1).coeff r +
    (threeColorResidueProduct m a *
      AddMonoidAlgebra.single (0, (x : ZMod m)) 1).coeff r +
    (threeColorResidueProduct m a *
      AddMonoidAlgebra.single (-(x : ZMod m), -(x : ZMod m)) 1).coeff r = _
  simp only [AddMonoidAlgebra.coeff_mul_single_apply, mul_one]

#print axioms threeColorResidueProduct_coeff_nil
#print axioms threeColorResidueProduct_coeff_cons


/-! A finite enumeration of nonzero color words for the rank-two residue
product. Prefixes distinguish choices even when their residues coincide.
The recursion uses only the three colors appearing in cor:count. -/

noncomputable def threeColorResidueWords (m : ℕ) :
    List ℤ → (ZMod m × ZMod m) → Finset (List CarryColor)
  | [], r => if 0 = r then {[]} else ∅
  | x :: a, r =>
    ((threeColorResidueWords m a (r + -((x : ZMod m), 0))).image
      (List.cons CarryColor.one) ∪
     (threeColorResidueWords m a (r + -(0, (x : ZMod m)))).image
      (List.cons CarryColor.omega)) ∪
    (threeColorResidueWords m a (r + -(-(x : ZMod m), -(x : ZMod m)))).image
      (List.cons CarryColor.omegaSq)

theorem threeColorResidueWords_card_nil (m : ℕ) (r : ZMod m × ZMod m) :
    (threeColorResidueWords m [] r).card = if 0 = r then 1 else 0 := by
  classical
  by_cases h : 0 = r <;> simp [threeColorResidueWords, h]

theorem threeColorResidueWords_card_cons (m : ℕ) (x : ℤ) (a : List ℤ)
    (r : ZMod m × ZMod m) :
    (threeColorResidueWords m (x :: a) r).card =
      (threeColorResidueWords m a (r + -((x : ZMod m), 0))).card +
      (threeColorResidueWords m a (r + -(0, (x : ZMod m)))).card +
      (threeColorResidueWords m a
        (r + -(-(x : ZMod m), -(x : ZMod m)))).card := by
  classical
  have hp (s t : Finset (List CarryColor)) (p q : CarryColor) (hne : p ≠ q) :
      Disjoint (s.image (List.cons p)) (t.image (List.cons q)) := by
    apply Finset.disjoint_left.mpr
    intro w hw hv
    obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp hw
    obtain ⟨v, _, he⟩ := Finset.mem_image.mp hv
    exact hne ((List.cons.inj he).1.symm)
  have hc (s : Finset (List CarryColor)) (p : CarryColor) :
      (s.image (List.cons p)).card = s.card := by
    apply Finset.card_image_iff.mpr
    intro u hu v hv h
    exact (List.cons.inj h).2
  let A := threeColorResidueWords m a (r + -((x : ZMod m), 0))
  let B := threeColorResidueWords m a (r + -(0, (x : ZMod m)))
  let C := threeColorResidueWords m a (r + -(-(x : ZMod m), -(x : ZMod m)))
  have hab := hp A B .one .omega (by decide)
  have hac := hp A C .one .omegaSq (by decide)
  have hbc := hp B C .omega .omegaSq (by decide)
  have hd : Disjoint
      (A.image (List.cons CarryColor.one) ∪ B.image (List.cons CarryColor.omega))
      (C.image (List.cons CarryColor.omegaSq)) := by
    apply Finset.disjoint_left.mpr
    intro w hw hz
    rcases Finset.mem_union.mp hw with hw | hw
    · exact Finset.disjoint_left.mp hac hw hz
    · exact Finset.disjoint_left.mp hbc hw hz
  change ((A.image (List.cons CarryColor.one) ∪
    B.image (List.cons CarryColor.omega)) ∪
    C.image (List.cons CarryColor.omegaSq)).card = A.card + B.card + C.card
  rw [Finset.card_union_of_disjoint hd, Finset.card_union_of_disjoint hab]
  simp only [hc]

theorem threeColorResidueProduct_coeff_words (m : ℕ) (a : List ℤ)
    (r : ZMod m × ZMod m) :
    (threeColorResidueProduct m a).coeff r =
      ((threeColorResidueWords m a r).card : ℤ) := by
  classical
  induction a generalizing r with
  | nil =>
    by_cases h : 0 = r <;>
      simp [threeColorResidueProduct_coeff_nil, threeColorResidueWords_card_nil, h]
  | cons x a ih =>
    simp only [threeColorResidueProduct_coeff_cons, threeColorResidueWords_card_cons,
      Nat.cast_add, ih]

#print axioms threeColorResidueWords_card_nil
#print axioms threeColorResidueWords_card_cons
#print axioms threeColorResidueProduct_coeff_words

/-! Membership in the rank-two residue enumeration is an actual weighted
vector-sum condition on nonzero color words of exactly the given length.
This is independent of the coefficient recurrence. -/

noncomputable def threeColorResidueVector (m : ℕ) (x : ℤ) :
    CarryColor → ZMod m × ZMod m
  | .zero => 0
  | .one => ((x : ZMod m), 0)
  | .omega => (0, (x : ZMod m))
  | .omegaSq => (-(x : ZMod m), -(x : ZMod m))

noncomputable def threeColorWeightedResidue (m : ℕ) :
    List ℤ → List CarryColor → ZMod m × ZMod m
  | x :: a, p :: w =>
    threeColorResidueVector m x p + threeColorWeightedResidue m a w
  | _, _ => 0

theorem mem_threeColorResidueWords_iff (m : ℕ) (a : List ℤ)
    (r : ZMod m × ZMod m) (w : List CarryColor) :
    w ∈ threeColorResidueWords m a r ↔
      w.length = a.length ∧ CarryColor.zero ∉ w ∧
        threeColorWeightedResidue m a w = r := by
  classical
  have hp (s : Finset (List CarryColor)) (p q : CarryColor)
      (u : List CarryColor) :
      p :: u ∈ s.image (List.cons q) ↔ q = p ∧ u ∈ s := by
    constructor
    · intro h
      obtain ⟨v, hv, he⟩ := Finset.mem_image.mp h
      obtain ⟨hq, hu⟩ := List.cons.inj he
      exact ⟨hq, hu ▸ hv⟩
    · rintro ⟨rfl, hu⟩
      exact Finset.mem_image.mpr ⟨u, hu, rfl⟩
  have hshift (t r u : ZMod m × ZMod m) :
      t = r + -u ↔ u + t = r := by
    constructor
    · intro h
      rw [h, ← add_assoc, add_comm u r, add_assoc, add_neg_cancel, add_zero]
    · intro h
      calc
        t = t + 0 := (add_zero t).symm
        _ = t + (u + -u) := by rw [add_neg_cancel]
        _ = (u + t) + -u := by rw [← add_assoc, add_comm t u]
        _ = r + -u := by rw [h]
  induction a generalizing r w with
  | nil =>
    cases w <;> by_cases h : (0 : ZMod m × ZMod m) = r <;>
      simp [threeColorResidueWords, threeColorWeightedResidue, h]
  | cons x a ih =>
    cases w with
    | nil => simp [threeColorResidueWords, Finset.mem_image]
    | cons p w =>
      simp only [threeColorResidueWords, Finset.mem_union, hp, ih, hshift]
      cases p <;> simp [threeColorWeightedResidue, threeColorResidueVector, and_assoc]

#print axioms mem_threeColorResidueWords_iff

/-! Compress the marked itinerary to its ordered nonzero colors and
reinsert zeros at the prescribed mask positions. The defaults outside
the valid domain are not part of the counting bijection. -/

def threeColorCompress : List CarryColor → List CarryColor
  | [] => []
  | .zero :: w => threeColorCompress w
  | .one :: w => .one :: threeColorCompress w
  | .omega :: w => .omega :: threeColorCompress w
  | .omegaSq :: w => .omegaSq :: threeColorCompress w

def threeColorExpand : List Bool → List CarryColor → List CarryColor
  | [], _ => []
  | false :: b, w => .zero :: threeColorExpand b w
  | true :: b, [] => .one :: threeColorExpand b []
  | true :: b, c :: w => c :: threeColorExpand b w

theorem threeColorCompress_length (w : List CarryColor) :
    (threeColorCompress w).length = colorOddCount w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    cases c <;> simp [threeColorCompress, colorOddCount, ih]

theorem threeColorCompress_no_zero (w : List CarryColor) :
    CarryColor.zero ∉ threeColorCompress w := by
  induction w with
  | nil => simp [threeColorCompress]
  | cons c w ih =>
    cases c <;> simp [threeColorCompress, ih]

theorem threeColorExpand_compress (w : List CarryColor) :
    threeColorExpand (colorBinaryMask w) (threeColorCompress w) = w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    change threeColorExpand (decide (c ≠ CarryColor.zero) :: colorBinaryMask w)
      (threeColorCompress (c :: w)) = c :: w
    cases c <;> simp [threeColorCompress, threeColorExpand, ih]

theorem threeColorCompress_expand (b : List Bool) (w : List CarryColor)
    (hl : w.length = colorMaskCount b) (hn : CarryColor.zero ∉ w) :
    threeColorCompress (threeColorExpand b w) = w := by
  induction b generalizing w with
  | nil =>
    cases w with
    | nil => rfl
    | cons c w => simp [colorMaskCount] at hl
  | cons p b ih =>
    cases p with
    | false =>
      have ht : w.length = colorMaskCount b := by
        simpa [colorMaskCount] using hl
      simpa [threeColorExpand, threeColorCompress] using ih w ht hn
    | true =>
      cases w with
      | nil => simp [colorMaskCount] at hl
      | cons c w =>
        have ht : w.length = colorMaskCount b := by
          simpa [colorMaskCount] using hl
        have hz : CarryColor.zero ∉ w := fun h => hn (List.mem_cons_of_mem c h)
        cases c with
        | zero => exact (hn (by simp)).elim
        | one => simp [threeColorExpand, threeColorCompress, ih w ht hz]
        | omega => simp [threeColorExpand, threeColorCompress, ih w ht hz]
        | omegaSq => simp [threeColorExpand, threeColorCompress, ih w ht hz]

#print axioms threeColorCompress_length
#print axioms threeColorCompress_no_zero
#print axioms threeColorExpand_compress
#print axioms threeColorCompress_expand


/-! The fixed-mask reconstruction is a bijection on valid marked words.
The exact-length and nonzero-color domain agrees with cor:count. -/

theorem threeColorExpand_mask (b : List Bool) (w : List CarryColor)
    (hl : w.length = colorMaskCount b) (hn : CarryColor.zero ∉ w) :
    colorBinaryMask (threeColorExpand b w) = b := by
  induction b generalizing w with
  | nil => rfl
  | cons p b ih =>
    cases p with
    | false =>
      have ht : w.length = colorMaskCount b := by
        simpa [colorMaskCount] using hl
      change false :: colorBinaryMask (threeColorExpand b w) = false :: b
      rw [ih w ht hn]
    | true =>
      cases w with
      | nil => simp [colorMaskCount] at hl
      | cons c w =>
        have ht : w.length = colorMaskCount b := by
          simpa [colorMaskCount] using hl
        have hz : CarryColor.zero ∉ w := fun h => hn (List.mem_cons_of_mem c h)
        cases c with
        | zero => exact (hn (by simp)).elim
        | one =>
          change true :: colorBinaryMask (threeColorExpand b w) = true :: b
          rw [ih w ht hz]
        | omega =>
          change true :: colorBinaryMask (threeColorExpand b w) = true :: b
          rw [ih w ht hz]
        | omegaSq =>
          change true :: colorBinaryMask (threeColorExpand b w) = true :: b
          rw [ih w ht hz]

theorem threeColorCompress_eq_iff_of_mask_eq (u v : List CarryColor)
    (hm : colorBinaryMask u = colorBinaryMask v) :
    threeColorCompress u = threeColorCompress v ↔ u = v := by
  constructor
  · intro h
    calc
      u = threeColorExpand (colorBinaryMask u) (threeColorCompress u) :=
        (threeColorExpand_compress u).symm
      _ = threeColorExpand (colorBinaryMask v) (threeColorCompress v) := by rw [hm, h]
      _ = v := threeColorExpand_compress v
  · intro h
    exact congrArg threeColorCompress h

#print axioms threeColorExpand_mask
#print axioms threeColorCompress_eq_iff_of_mask_eq


/-! The marked positional weights recover each of the three nonzero
color masses. This integer identity precedes reduction modulo the
closing denominator. -/

def threeColorSelectedMass (c : CarryColor) : List ℤ → List CarryColor → ℤ
  | x :: a, p :: w =>
    (if p = c then x else 0) + threeColorSelectedMass c a w
  | _, _ => 0

theorem threeColorSelectedMass_weights (c : CarryColor) (w : List CarryColor)
    (hc : c ≠ CarryColor.zero) (j : ℕ) :
    threeColorSelectedMass c (edgeMaskWeights j (colorBinaryMask w))
      (threeColorCompress w) = (2 : ℤ)^j * colorMass c w := by
  have hcz : CarryColor.zero ≠ c := Ne.symm hc
  induction w generalizing j with
  | nil => simp [colorBinaryMask, edgeMaskWeights, threeColorCompress,
      threeColorSelectedMass, colorMass]
  | cons d w ih =>
    have hm : colorBinaryMask (d :: w) =
        decide (d ≠ CarryColor.zero) :: colorBinaryMask w := rfl
    rw [hm]
    have hs : colorScale w = (3 : ℤ)^colorMaskCount (colorBinaryMask w) := by
      rw [colorScale_eq, colorMaskCount_binary]
    cases d <;>
      simp [edgeMaskWeights, threeColorCompress, threeColorSelectedMass,
        colorMass, hcz, hs, ih (j+1), pow_succ] <;>
      (try split) <;> ring

#print axioms threeColorSelectedMass_weights


/-! Relate the rank-two weighted residue to the integer carry, then to
the actual integral-return criterion. No least-period assertion. -/

theorem threeColorWeightedResidue_selectedMass (m : ℕ)
    (a : List ℤ) (w : List CarryColor) :
    threeColorWeightedResidue m a w =
      (((threeColorSelectedMass .one a w - threeColorSelectedMass .omegaSq a w : ℤ) : ZMod m),
       ((threeColorSelectedMass .omega a w - threeColorSelectedMass .omegaSq a w : ℤ) : ZMod m)) := by
  induction a generalizing w with
  | nil => cases w <;> simp [threeColorWeightedResidue, threeColorSelectedMass] <;> rfl
  | cons x a ih =>
    cases w with
    | nil => simp [threeColorWeightedResidue, threeColorSelectedMass] <;> rfl
    | cons c w =>
      cases c <;> apply Prod.ext <;>
        simp [threeColorWeightedResidue, threeColorResidueVector,
          threeColorSelectedMass, ih w, Int.cast_add, Int.cast_sub] <;> ring

theorem threeColorWeightedResidue_carry (m : ℕ) (w : List CarryColor) :
    threeColorWeightedResidue m (edgeMaskWeights 0 (colorBinaryMask w))
      (threeColorCompress w) =
        (((colorCarry w).1 : ZMod m), ((colorCarry w).2 : ZMod m)) := by
  rw [threeColorWeightedResidue_selectedMass]
  simp only [threeColorSelectedMass_weights .one w (by decide) 0,
    threeColorSelectedMass_weights .omega w (by decide) 0,
    threeColorSelectedMass_weights .omegaSq w (by decide) 0,
    pow_zero, one_mul, ← (colorCarry_partition w).1, ← (colorCarry_partition w).2]

theorem threeColorWeightedResidue_zero_iff_return (w : List CarryColor) :
    threeColorWeightedResidue (colorDenom w).natAbs
      (edgeMaskWeights 0 (colorBinaryMask w)) (threeColorCompress w) = 0 ↔
      ∃ x : Point, coloredFollows w x x := by
  let m := (colorDenom w).natAbs
  have hz (r : ℤ) : (r : ZMod m) = 0 ↔ colorDenom w ∣ r := by
    calc
      (r : ZMod m) = 0 ↔ (0 : ZMod m) = (r : ZMod m) := eq_comm
      _ ↔ (m : ℤ) ∣ r := by
        simpa only [Int.cast_zero, sub_zero] using
          ZMod.intCast_eq_intCast_iff_dvd_sub 0 r m
      _ ↔ colorDenom w ∣ r := by
        change ((colorDenom w).natAbs : ℤ) ∣ r ↔ colorDenom w ∣ r
        rw [Int.natCast_natAbs, colorDenom_abs_dvd_iff]
  rw [threeColorWeightedResidue_carry, colored_integral_return_iff]
  constructor
  · intro h
    exact ⟨(hz _).mp (congrArg Prod.fst h), (hz _).mp (congrArg Prod.snd h)⟩
  · rintro ⟨h₁, h₂⟩
    exact Prod.ext ((hz _).mpr h₁) ((hz _).mpr h₂)

#print axioms threeColorWeightedResidue_selectedMass
#print axioms threeColorWeightedResidue_carry
#print axioms threeColorWeightedResidue_zero_iff_return


/-! Fixed-mask residue words and distinct integral starting points.
The positive marked count in cor:count excludes the empty itinerary. -/

theorem mem_threeColorResidueWords_compress_iff (v w : List CarryColor)
    (hm : colorBinaryMask w = colorBinaryMask v) :
    threeColorCompress w ∈ threeColorResidueWords (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v)) 0 ↔
      ∃ x : Point, coloredFollows w x x := by
  rw [mem_threeColorResidueWords_iff]
  have hl : (threeColorCompress w).length =
      (edgeMaskWeights 0 (colorBinaryMask v)).length := by
    rw [threeColorCompress_length, edgeMaskWeights_length, ← hm, colorMaskCount_binary]
  have hr := threeColorWeightedResidue_zero_iff_return w
  rw [hm, colorDenom_eq_of_mask_eq w v hm] at hr
  exact ⟨fun h => hr.mp h.2.2,
    fun h => ⟨hl, threeColorCompress_no_zero w, hr.mpr h⟩⟩

theorem threeColorExpand_return_of_mem (v u : List CarryColor)
    (hu : u ∈ threeColorResidueWords (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v)) 0) :
    colorBinaryMask (threeColorExpand (colorBinaryMask v) u) = colorBinaryMask v ∧
      ∃ x : Point, coloredFollows (threeColorExpand (colorBinaryMask v) u) x x := by
  obtain ⟨hl, hn, _⟩ := (mem_threeColorResidueWords_iff _ _ _ _).mp hu
  rw [edgeMaskWeights_length] at hl
  have hm := threeColorExpand_mask (colorBinaryMask v) u hl hn
  have hc := threeColorCompress_expand (colorBinaryMask v) u hl hn
  refine ⟨hm, (mem_threeColorResidueWords_compress_iff v _ hm).mp ?_⟩
  rw [hc]
  exact hu

noncomputable def integralMarkedPoints (v : List CarryColor) : Finset Point :=
  (threeColorResidueWords (colorDenom v).natAbs
    (edgeMaskWeights 0 (colorBinaryMask v)) 0).image
    (fun u => colorReturnPoint (threeColorExpand (colorBinaryMask v) u))

theorem mem_integralMarkedPoints_iff (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) (x : Point) :
    x ∈ integralMarkedPoints v ↔
      ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        coloredFollows w x x := by
  classical
  rw [integralMarkedPoints, Finset.mem_image]
  constructor
  · rintro ⟨u, hu, rfl⟩
    obtain ⟨hm, hr⟩ := threeColorExpand_return_of_mem v u hu
    exact ⟨_, hm, colorReturnPoint_follows _ hr⟩
  · rintro ⟨w, hm, hr⟩
    have he : ∃ y : Point, coloredFollows w y y := ⟨x, hr⟩
    have hn : w ≠ [] := by
      intro hnil
      rw [← hm, hnil] at hs
      exact (Nat.lt_irrefl 0) hs
    refine ⟨threeColorCompress w,
      (mem_threeColorResidueWords_compress_iff v w hm).mpr he, ?_⟩
    rw [← hm, threeColorExpand_compress]
    exact colored_return_unique w _ x hn (colorReturnPoint_follows w he) hr

theorem integralMarkedPoints_card_groupRing (v : List CarryColor) :
    ((integralMarkedPoints v).card : ℤ) =
      (threeColorResidueProduct (colorDenom v).natAbs
        (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0 := by
  classical
  rw [threeColorResidueProduct_coeff_words]
  congr 1
  unfold integralMarkedPoints
  apply Finset.card_image_iff.mpr
  intro u hu t ht he
  obtain ⟨hmu, hru⟩ := threeColorExpand_return_of_mem v u hu
  obtain ⟨hmt, hrt⟩ := threeColorExpand_return_of_mem v t ht
  have hm := hmu.trans hmt.symm
  have hl : (threeColorExpand (colorBinaryMask v) u).length =
      (threeColorExpand (colorBinaryMask v) t).length := by
    simpa [colorBinaryMask] using congrArg List.length hm
  have hf := colorReturnPoint_follows _ hrt
  change colorReturnPoint (threeColorExpand (colorBinaryMask v) u) =
    colorReturnPoint (threeColorExpand (colorBinaryMask v) t) at he
  rw [← he] at hf
  have hw := colored_return_word_unique _ _ _ hl (colorScale_eq_of_mask_eq _ _ hm)
    (colorReturnPoint_follows _ hru) hf
  obtain ⟨hlu, hnu, _⟩ := (mem_threeColorResidueWords_iff _ _ _ _).mp hu
  obtain ⟨hlt, hnt, _⟩ := (mem_threeColorResidueWords_iff _ _ _ _).mp ht
  rw [edgeMaskWeights_length] at hlu hlt
  have hc := congrArg threeColorCompress hw
  rwa [threeColorCompress_expand _ _ hlu hnu,
    threeColorCompress_expand _ _ hlt hnt] at hc

#print axioms mem_threeColorResidueWords_compress_iff
#print axioms threeColorExpand_return_of_mem
#print axioms mem_integralMarkedPoints_iff
#print axioms integralMarkedPoints_card_groupRing

/-! The two- and three-color families in cor:count are disjoint
subfamilies of the exact marked-point enumeration. This is not yet
the full partition including the three vertices. -/

theorem integralInteriorPoints_subset_marked (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    integralInteriorPoints (colorBinaryMask v) ⊆ integralMarkedPoints v := by
  intro x hx
  obtain ⟨w, hm, _, hr⟩ := (mem_integralInteriorPoints_iff _ _).mp hx
  exact (mem_integralMarkedPoints_iff v hs x).mpr ⟨w, hm, hr⟩

theorem integralThreeEdgePoints_subset_marked (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    integralThreeEdgePoints v ⊆ integralMarkedPoints v := by
  intro x hx
  obtain ⟨w, hm, hr, _⟩ := (mem_integralThreeEdgePoints_iff v x).mp hx
  exact (mem_integralMarkedPoints_iff v hs x).mpr ⟨w, hm, hr⟩

theorem integralInteriorPoints_disjoint_threeEdge (v : List CarryColor) :
    Disjoint (integralInteriorPoints (colorBinaryMask v)) (integralThreeEdgePoints v) := by
  apply Finset.disjoint_left.mpr
  intro x hx hy
  obtain ⟨u, hu, hfull, hru⟩ := (mem_integralInteriorPoints_iff _ _).mp hx
  obtain ⟨w, hw, hrw, hedge⟩ := (mem_integralThreeEdgePoints_iff v x).mp hy
  have hm := hu.trans hw.symm
  have hl : u.length = w.length := by
    simpa [colorBinaryMask] using congrArg List.length hm
  have he := colored_return_word_unique u w x hl (colorScale_eq_of_mask_eq u w hm) hru hrw
  subst w
  rcases hedge with h | h | h
  · exact h.1 (hfull .omegaSq (by decide))
  · exact h.1 (hfull .omega (by decide))
  · exact h.1 (hfull .one (by decide))

theorem integralInterior_edge_card_le_marked (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralInteriorPoints (colorBinaryMask v)).card +
      (integralThreeEdgePoints v).card ≤ (integralMarkedPoints v).card := by
  classical
  rw [← Finset.card_union_of_disjoint (integralInteriorPoints_disjoint_threeEdge v)]
  apply Finset.card_le_card
  intro x hx
  rcases Finset.mem_union.mp hx with h | h
  · exact integralInteriorPoints_subset_marked v hs h
  · exact integralThreeEdgePoints_subset_marked v hs h

#print axioms integralInteriorPoints_subset_marked
#print axioms integralThreeEdgePoints_subset_marked
#print axioms integralInteriorPoints_disjoint_threeEdge
#print axioms integralInterior_edge_card_le_marked


/-! The residual family is exactly the monochromatic returning points
in the positive marked-count domain of cor:count. Its cardinality
(three or zero) is a separate obligation. -/

noncomputable def integralVertexPoints (v : List CarryColor) : Finset Point :=
  integralMarkedPoints v \ (integralInteriorPoints (colorBinaryMask v) ∪
    integralThreeEdgePoints v)

theorem colorFullSupport_iff (w : List CarryColor) :
    (∀ c : CarryColor, c ≠ .zero → c ∈ w) ↔
      CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ CarryColor.omegaSq ∈ w := by
  constructor
  · intro h
    exact ⟨h .one (by decide), h .omega (by decide), h .omegaSq (by decide)⟩
  · rintro ⟨ha, hb, hg⟩ c hc
    cases c with
    | zero => exact (hc rfl).elim
    | one => exact ha
    | omega => exact hb
    | omegaSq => exact hg

theorem colorVertexSupport_iff (w : List CarryColor) :
    ((CarryColor.one ∉ w ∧ CarryColor.omega ∉ w) ∨
     (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∉ w) ∨
     (CarryColor.omega ∉ w ∧ CarryColor.omegaSq ∉ w)) ↔
    ¬ (∀ c : CarryColor, c ≠ .zero → c ∈ w) ∧
    ¬ ((CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w) ∨
       (CarryColor.omega ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omegaSq ∈ w) ∨
       (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∈ w ∧ CarryColor.omega ∈ w)) := by
  rw [colorFullSupport_iff]
  by_cases ha : CarryColor.one ∈ w <;>
    by_cases hb : CarryColor.omega ∈ w <;>
    by_cases hg : CarryColor.omegaSq ∈ w <;> simp [ha, hb, hg]

theorem mem_integralVertexPoints_iff (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) (x : Point) :
    x ∈ integralVertexPoints v ↔
      ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧
        coloredFollows w x x ∧
        ((CarryColor.one ∉ w ∧ CarryColor.omega ∉ w) ∨
         (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∉ w) ∨
         (CarryColor.omega ∉ w ∧ CarryColor.omegaSq ∉ w)) := by
  classical
  have hu (w t : List CarryColor)
      (hm : colorBinaryMask w = colorBinaryMask v)
      (hn : colorBinaryMask t = colorBinaryMask v)
      (hw : coloredFollows w x x) (ht : coloredFollows t x x) : w = t := by
    have he := hm.trans hn.symm
    have hl : w.length = t.length := by
      simpa [colorBinaryMask] using congrArg List.length he
    exact colored_return_word_unique w t x hl (colorScale_eq_of_mask_eq w t he) hw ht
  simp only [integralVertexPoints, Finset.mem_sdiff, Finset.mem_union]
  constructor
  · rintro ⟨hm, hn⟩
    obtain ⟨w, hw, hr⟩ := (mem_integralMarkedPoints_iff v hs x).mp hm
    refine ⟨w, hw, hr, (colorVertexSupport_iff w).mpr ⟨?_, ?_⟩⟩
    · intro hf
      exact hn (Or.inl ((mem_integralInteriorPoints_iff _ _).mpr ⟨w, hw, hf, hr⟩))
    · intro he
      exact hn (Or.inr ((mem_integralThreeEdgePoints_iff v x).mpr ⟨w, hw, hr, he⟩))
  · rintro ⟨w, hw, hr, hv⟩
    obtain ⟨hf, he⟩ := (colorVertexSupport_iff w).mp hv
    refine ⟨(mem_integralMarkedPoints_iff v hs x).mpr ⟨w, hw, hr⟩, ?_⟩
    intro h
    rcases h with h | h
    · obtain ⟨t, ht, hsupp, hret⟩ := (mem_integralInteriorPoints_iff _ _).mp h
      rw [← hu w t hw ht hr hret] at hsupp
      exact hf hsupp
    · obtain ⟨t, ht, hret, hsupp⟩ := (mem_integralThreeEdgePoints_iff v x).mp h
      rw [← hu w t hw ht hr hret] at hsupp
      exact he hsupp

#print axioms colorFullSupport_iff
#print axioms colorVertexSupport_iff
#print axioms mem_integralVertexPoints_iff


/-! Exact cardinality partition, with the vertex count still to be evaluated. -/

theorem integralMarkedPoints_card_partition (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralVertexPoints v).card +
      ((integralInteriorPoints (colorBinaryMask v)).card +
        (integralThreeEdgePoints v).card) = (integralMarkedPoints v).card := by
  classical
  have hsub : integralInteriorPoints (colorBinaryMask v) ∪
      integralThreeEdgePoints v ⊆ integralMarkedPoints v := by
    intro x hx
    rcases Finset.mem_union.mp hx with hi | he
    · exact integralInteriorPoints_subset_marked v hs hi
    · exact integralThreeEdgePoints_subset_marked v hs he
  unfold integralVertexPoints
  rw [← Finset.card_union_of_disjoint (integralInteriorPoints_disjoint_threeEdge v)]
  exact Finset.card_sdiff_add_card_eq_card hsub

theorem integralVertexPoints_dvd_of_mem (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) (x : Point)
    (hx : x ∈ integralVertexPoints v) :
    colorDenom v ∣ colorWeightSum v := by
  obtain ⟨w, hm, hr, hz⟩ := (mem_integralVertexPoints_iff v hs x).mp hx
  have hz' : (colorMass .one w = 0 ∧ colorMass .omega w = 0) ∨
      (colorMass .one w = 0 ∧ colorMass .omegaSq w = 0) ∨
      (colorMass .omega w = 0 ∧ colorMass .omegaSq w = 0) := by
    simpa only [colorMass_zero_iff] using hz
  have hd := (colored_vertex_return_iff w hz').mp ⟨x, hr⟩
  rwa [colorDenom_eq_of_mask_eq w v hm, colorWeightSum_eq_of_mask_eq w v hm] at hd

#print axioms integralMarkedPoints_card_partition
#print axioms integralVertexPoints_dvd_of_mem


/-! Monochromatic words with prescribed mask, for the three-vertex count
in cor:count. The zero color is excluded from the mask-preservation claim. -/

def colorMonochrome (c : CarryColor) : List Bool → List CarryColor
  | [] => []
  | p :: b => (if p then c else .zero) :: colorMonochrome c b

theorem colorMonochrome_mask (c : CarryColor) (hc : c ≠ .zero) (b : List Bool) :
    colorBinaryMask (colorMonochrome c b) = b := by
  induction b with
  | nil => rfl
  | cons p b ih =>
    change decide ((if p then c else CarryColor.zero) ≠ CarryColor.zero) ::
      colorBinaryMask (colorMonochrome c b) = p :: b
    cases p <;> simp [hc, ih]

theorem colorMonochrome_support (c d : CarryColor) (b : List Bool)
    (hd : d ∈ colorMonochrome c b) : d = .zero ∨ d = c := by
  induction b with
  | nil => simp [colorMonochrome] at hd
  | cons p b ih =>
    simp only [colorMonochrome, List.mem_cons] at hd
    rcases hd with he | he
    · cases p <;> simp_all
    · exact ih he

theorem colorMonochrome_eq_of_support (c : CarryColor) (w : List CarryColor)
    (h : ∀ d ∈ w, d = .zero ∨ d = c) :
    colorMonochrome c (colorBinaryMask w) = w := by
  induction w with
  | nil => rfl
  | cons d w ih =>
    have hd := h d (by simp)
    have ht := ih (fun e he => h e (List.mem_cons_of_mem d he))
    change (if decide (d ≠ CarryColor.zero) then c else CarryColor.zero) ::
      colorMonochrome c (colorBinaryMask w) = d :: w
    rw [ht]
    rcases hd with hd | hd
    · simp [hd]
    · by_cases hc : c = CarryColor.zero <;> simp [hd, hc]

theorem colorMonochrome_vertex (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : colorDenom v ∣ colorWeightSum v) (c : CarryColor) (hc : c ≠ .zero) :
    colorReturnPoint (colorMonochrome c (colorBinaryMask v)) ∈ integralVertexPoints v := by
  let w := colorMonochrome c (colorBinaryMask v)
  have hm : colorBinaryMask w = colorBinaryMask v :=
    colorMonochrome_mask c hc _
  have hn (d : CarryColor) (h0 : d ≠ .zero) (h1 : d ≠ c) : d ∉ w := by
    intro h
    rcases colorMonochrome_support c d (colorBinaryMask v) h with h | h
    · exact h0 h
    · exact h1 h
  have hz : (CarryColor.one ∉ w ∧ CarryColor.omega ∉ w) ∨
      (CarryColor.one ∉ w ∧ CarryColor.omegaSq ∉ w) ∨
      (CarryColor.omega ∉ w ∧ CarryColor.omegaSq ∉ w) := by
    cases c with
    | zero => exact (hc rfl).elim
    | one => exact Or.inr (Or.inr ⟨hn .omega (by decide) (by decide),
        hn .omegaSq (by decide) (by decide)⟩)
    | omega => exact Or.inr (Or.inl ⟨hn .one (by decide) (by decide),
        hn .omegaSq (by decide) (by decide)⟩)
    | omegaSq => exact Or.inl ⟨hn .one (by decide) (by decide),
        hn .omega (by decide) (by decide)⟩
  have hz' : (colorMass .one w = 0 ∧ colorMass .omega w = 0) ∨
      (colorMass .one w = 0 ∧ colorMass .omegaSq w = 0) ∨
      (colorMass .omega w = 0 ∧ colorMass .omegaSq w = 0) := by
    simpa only [colorMass_zero_iff] using hz
  have hr : ∃ x : Point, coloredFollows w x x := by
    apply (colored_vertex_return_iff w hz').mpr
    rwa [colorDenom_eq_of_mask_eq w v hm, colorWeightSum_eq_of_mask_eq w v hm]
  exact (mem_integralVertexPoints_iff v hs _).mpr
    ⟨w, hm, colorReturnPoint_follows w hr, hz⟩

theorem integralVertexPoints_eq_empty_of_not_dvd (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : ¬ colorDenom v ∣ colorWeightSum v) :
    integralVertexPoints v = ∅ := by
  ext x
  constructor
  · intro hx
    exact (hd (integralVertexPoints_dvd_of_mem v hs x hx)).elim
  · simp

#print axioms colorMonochrome_mask
#print axioms colorMonochrome_support
#print axioms colorMonochrome_eq_of_support
#print axioms colorMonochrome_vertex
#print axioms integralVertexPoints_eq_empty_of_not_dvd

/-! Enumerate the vertex family by the three nonzero labels. -/

theorem colorMonochrome_mem_of_pos (c : CarryColor) (b : List Bool)
    (h : 0 < colorMaskCount b) : c ∈ colorMonochrome c b := by
  induction b with
  | nil => simp [colorMaskCount] at h
  | cons p b ih =>
    cases p
    · have hb : 0 < colorMaskCount b := by
        simpa [colorMaskCount] using h
      exact List.mem_cons_of_mem _ (ih hb)
    · simp [colorMonochrome]

noncomputable def colorVertexCandidates (v : List CarryColor) : Finset Point :=
  ({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} : Finset CarryColor).image
    (fun c => colorReturnPoint (colorMonochrome c (colorBinaryMask v)))

theorem integralVertexPoints_eq_candidates_of_dvd (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : colorDenom v ∣ colorWeightSum v) :
    integralVertexPoints v = colorVertexCandidates v := by
  classical
  ext x
  constructor
  · intro hx
    obtain ⟨w, hm, hr, hz⟩ := (mem_integralVertexPoints_iff v hs x).mp hx
    have hn : w ≠ [] := by
      intro hnil
      rw [← hm, hnil] at hs
      exact (Nat.lt_irrefl 0) hs
    have hmono (c : CarryColor)
        (hc : c ∈ ({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} :
          Finset CarryColor)) (h : ∀ d ∈ w, d = .zero ∨ d = c) :
        x ∈ colorVertexCandidates v := by
      have hw := colorMonochrome_eq_of_support c w h
      rw [hm] at hw
      have hp : colorReturnPoint (colorMonochrome c (colorBinaryMask v)) = x := by
        rw [hw]
        exact colored_return_unique w _ x hn (colorReturnPoint_follows w ⟨x, hr⟩) hr
      unfold colorVertexCandidates
      exact Finset.mem_image.mpr ⟨c, hc, hp⟩
    rcases hz with h | h | h
    · apply hmono .omegaSq (by simp)
      intro d he
      cases d with
      | zero => exact Or.inl rfl
      | one => exact (h.1 he).elim
      | omega => exact (h.2 he).elim
      | omegaSq => exact Or.inr rfl
    · apply hmono .omega (by simp)
      intro d he
      cases d with
      | zero => exact Or.inl rfl
      | one => exact (h.1 he).elim
      | omega => exact Or.inr rfl
      | omegaSq => exact (h.2 he).elim
    · apply hmono .one (by simp)
      intro d he
      cases d with
      | zero => exact Or.inl rfl
      | one => exact Or.inr rfl
      | omega => exact (h.1 he).elim
      | omegaSq => exact (h.2 he).elim
  · intro hx
    unfold colorVertexCandidates at hx
    obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hx
    have hc0 : c ≠ .zero := by
      intro he
      subst c
      simp at hc
    exact colorMonochrome_vertex v hs hd c hc0

#print axioms colorMonochrome_mem_of_pos
#print axioms integralVertexPoints_eq_candidates_of_dvd


/-! Evaluate the vertex image in cor:count, retaining positive mask count
for injectivity of the three nonzero monochromatic labels. -/

theorem colorMonochrome_follows_of_dvd (v : List CarryColor)
    (hd : colorDenom v ∣ colorWeightSum v) (c : CarryColor) (hc : c ≠ .zero) :
    coloredFollows (colorMonochrome c (colorBinaryMask v))
      (colorReturnPoint (colorMonochrome c (colorBinaryMask v)))
      (colorReturnPoint (colorMonochrome c (colorBinaryMask v))) := by
  let w := colorMonochrome c (colorBinaryMask v)
  have hm : colorBinaryMask w = colorBinaryMask v :=
    colorMonochrome_mask c hc _
  have hn (d : CarryColor) (h0 : d ≠ .zero) (h1 : d ≠ c) : colorMass d w = 0 := by
    apply (colorMass_zero_iff d w).mpr
    intro h
    rcases colorMonochrome_support c d (colorBinaryMask v) h with h | h
    · exact h0 h
    · exact h1 h
  have hz : (colorMass .one w = 0 ∧ colorMass .omega w = 0) ∨
      (colorMass .one w = 0 ∧ colorMass .omegaSq w = 0) ∨
      (colorMass .omega w = 0 ∧ colorMass .omegaSq w = 0) := by
    cases c with
    | zero => exact (hc rfl).elim
    | one => exact Or.inr (Or.inr ⟨hn .omega (by decide) (by decide),
        hn .omegaSq (by decide) (by decide)⟩)
    | omega => exact Or.inr (Or.inl ⟨hn .one (by decide) (by decide),
        hn .omegaSq (by decide) (by decide)⟩)
    | omegaSq => exact Or.inl ⟨hn .one (by decide) (by decide),
        hn .omega (by decide) (by decide)⟩
  apply colorReturnPoint_follows w
  apply (colored_vertex_return_iff w hz).mpr
  rwa [colorDenom_eq_of_mask_eq w v hm, colorWeightSum_eq_of_mask_eq w v hm]

theorem integralVertexPoints_card_of_dvd (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v))
    (hd : colorDenom v ∣ colorWeightSum v) :
    (integralVertexPoints v).card = 3 := by
  have hthree : ({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} :
      Finset CarryColor).card = 3 := by decide
  classical
  rw [integralVertexPoints_eq_candidates_of_dvd v hs hd]
  unfold colorVertexCandidates
  suffices he : (({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} :
      Finset CarryColor).image
        (fun c => colorReturnPoint (colorMonochrome c (colorBinaryMask v)))).card =
      ({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} : Finset CarryColor).card by
    exact he.trans hthree
  apply Finset.card_image_iff.mpr
  intro c hc d hdmem he
  have hn (e : CarryColor) (hm : e ∈
      ({CarryColor.one, CarryColor.omega, CarryColor.omegaSq} : Finset CarryColor)) :
      e ≠ .zero := by
    intro hz
    subst e
    simp at hm
  have hc0 := hn c hc
  have hd0 := hn d hdmem
  have hm := (colorMonochrome_mask c hc0 (colorBinaryMask v)).trans
    (colorMonochrome_mask d hd0 (colorBinaryMask v)).symm
  have hl : (colorMonochrome c (colorBinaryMask v)).length =
      (colorMonochrome d (colorBinaryMask v)).length := by
    simpa [colorBinaryMask] using congrArg List.length hm
  have hf := colorMonochrome_follows_of_dvd v hd d hd0
  change colorReturnPoint (colorMonochrome c (colorBinaryMask v)) =
    colorReturnPoint (colorMonochrome d (colorBinaryMask v)) at he
  rw [← he] at hf
  have hw := colored_return_word_unique _ _ _ hl (colorScale_eq_of_mask_eq _ _ hm)
    (colorMonochrome_follows_of_dvd v hd c hc0) hf
  have hmem := colorMonochrome_mem_of_pos c (colorBinaryMask v) hs
  rw [hw] at hmem
  rcases colorMonochrome_support d c (colorBinaryMask v) hmem with h | h
  · exact (hc0 h).elim
  · exact h

theorem integralVertexPoints_card (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralVertexPoints v).card = if colorDenom v ∣ colorWeightSum v then 3 else 0 := by
  by_cases hd : colorDenom v ∣ colorWeightSum v
  · rw [if_pos hd]
    exact integralVertexPoints_card_of_dvd v hs hd
  · rw [if_neg hd, integralVertexPoints_eq_empty_of_not_dvd v hs hd]
    simp

#print axioms colorMonochrome_follows_of_dvd
#print axioms integralVertexPoints_card_of_dvd
#print axioms integralVertexPoints_card


/-! Combine the finite counts of cor:count without identifying marked
points with primitive cycles. The positive mask count excludes the
degenerate empty itinerary. -/

theorem integralMarkedPoints_card_explicit (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (integralMarkedPoints v).card =
      (if |colorDenom v| ∣ colorWeightSum v then 3 else 0) +
      ((integralInteriorPoints (colorBinaryMask v)).card +
        (if |colorDenom v| ∣ colorWeightSum v then
          3 * (((edgeResidueProduct (colorDenom v).natAbs
            (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0).toNat - 2)
        else 0)) := by
  have hv : (integralVertexPoints v).card =
      if |colorDenom v| ∣ colorWeightSum v then 3 else 0 := by
    by_cases hd : colorDenom v ∣ colorWeightSum v
    · have ha : |colorDenom v| ∣ colorWeightSum v :=
        (colorDenom_abs_dvd_iff v _).mpr hd
      rw [if_pos ha]
      exact integralVertexPoints_card_of_dvd v hs hd
    · have ha : ¬ |colorDenom v| ∣ colorWeightSum v :=
        fun h => hd ((colorDenom_abs_dvd_iff v _).mp h)
      rw [if_neg ha, integralVertexPoints_eq_empty_of_not_dvd v hs hd]
      simp
  have h := integralMarkedPoints_card_partition v hs
  rw [hv, integralThreeEdgePoints_card_groupRing v hs] at h
  exact h.symm

theorem threeColorResidueProduct_zero_coeff_partition (v : List CarryColor)
    (hs : 0 < colorMaskCount (colorBinaryMask v)) :
    (threeColorResidueProduct (colorDenom v).natAbs
      (edgeMaskWeights 0 (colorBinaryMask v))).coeff 0 =
      ((integralVertexPoints v).card : ℤ) +
        ((integralInteriorPoints (colorBinaryMask v)).card +
          (integralThreeEdgePoints v).card : ℤ) := by
  rw [← integralMarkedPoints_card_groupRing]
  exact_mod_cast (integralMarkedPoints_card_partition v hs).symm

#print axioms integralMarkedPoints_card_explicit
#print axioms threeColorResidueProduct_zero_coeff_partition

end ColoredCarry
