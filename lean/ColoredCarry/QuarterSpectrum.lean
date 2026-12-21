import ColoredCarry.CubeParity

/-! The alternating sum on four equally spaced phases of a positive
orbit. If the total odd count is odd, this component has least period
half the orbit period. Only the eight-corner balance is needed. -/

namespace ColoredCarry.QuarterSpectrum
open Finset

def alt (x : ℕ → ℤ) (T t : ℕ) : ℤ :=
  x t - x (t+T) + x (t+2*T) - x (t+3*T)

def count (x : ℕ → ℤ) (T t : ℕ) : ℤ :=
  x t % 2 + x (t+T) % 2 + x (t+2*T) % 2 + x (t+3*T) % 2

theorem exists_odd {x : ℕ → ℤ} {T : ℕ}
    (hs : (∑ t ∈ range (4*T), x t % 2) % 2 = 1) :
    ∃ t < T, alt x T t % 2 = 1 := by
  have hc : (∑ t ∈ range (4*T), x t % 2) = ∑ t ∈ range T, count x T t := by
    rw [show 4*T = 3*T+T by omega, sum_range_add,
      show 3*T = 2*T+T by omega, sum_range_add,
      show 2*T = T+T by omega, sum_range_add]
    rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
    apply sum_congr rfl
    intro t _
    rw [count, show T+t = t+T by omega, show T+T+t = t+2*T by omega,
      show T+T+T+t = t+3*T by omega]
  rw [hc] at hs
  by_contra! h
  have hd : (2 : ℤ) ∣ ∑ t ∈ range T, count x T t := by
    apply dvd_sum
    intro t ht
    have := h t (mem_range.mp ht)
    unfold alt at this
    unfold count
    omega
  omega

/-- Quarter sets at a separation less than 2T with the same current and next alternating
values have total odd count divisible by four. -/
theorem balanced {x : ℕ → ℤ} {q : ℤ} {T t u : ℕ}
    (hq : 0 < q) (ho : q % 2 = 1) (hx : ∀ i, 0 < x i)
    (hstep : ∀ i, x (i+1) = scalarStep q (x i))
    (hd : ∀ i j, i < j → j < i + 4*T → x i ≠ x j)
    (hper : ∀ i, x (i+4*T) = x i)
    (htu : t < u) (hu : u < t + 2*T)
    (he : alt x T t = alt x T u)
    (he' : alt x T (t+1) = alt x T (u+1)) :
    4 ∣ count x T t + count x T u := by
  have sep (a b : ℕ) (h : a ≠ b ∧ a+4*T ≠ b ∧ a ≠ b+4*T ∧
      a < b+8*T ∧ b < a+8*T) : x a ≠ x b := by
    rcases lt_or_gt_of_ne h.1 with hab | hba
    · by_cases hl : b < a+4*T
      · exact hd a b hab hl
      · rw [← hper a]; exact hd _ _ (by omega) (by omega)
    · by_cases hl : a < b+4*T
      · exact (hd b a hba hl).symm
      · rw [← hper b]; exact (hd _ _ (by omega) (by omega)).symm
  let a : Fin 4 → ℤ := ![x t, x (t+2*T), x (u+T), x (u+3*T)]
  let b : Fin 4 → ℤ := ![x (t+T), x (t+3*T), x u, x (u+2*T)]
  have ha (i : Fin 4) : 0 < a i := by fin_cases i <;> exact hx _
  have hb (i : Fin 4) : 0 < b i := by fin_cases i <;> exact hx _
  have hdis (i j : Fin 4) : a i ≠ b j := by
    fin_cases i <;> fin_cases j <;> simp [a,b] <;> apply sep <;> omega
  have hin : ∑ i, a i = ∑ i, b i := by
    simp [Fin.sum_univ_four, a, b]
    unfold alt at he
    omega
  have hout : ∑ i, scalarStep q (a i) = ∑ i, scalarStep q (b i) := by
    simp [Fin.sum_univ_four, a, b, ← hstep]
    unfold alt at he'
    simp only [show ∀ i j : ℕ, i+1+j = i+j+1 by intros; omega] at he'
    omega
  have h := (CubeParity.cube hq ho ha hb hdis hin hout).2
  simp [Fin.sum_univ_four, a, b] at h
  unfold count
  omega

theorem anti {x : ℕ → ℤ} {T : ℕ} (hper : ∀ i, x (i+4*T) = x i) (i : ℕ) :
    alt x T (i+T) = -alt x T i := by
  unfold alt
  rw [show i+T+3*T = i+4*T by omega, hper, show i+T+T = i+2*T by omega,
    show i+T+2*T = i+3*T by omega]
  omega

theorem half_period {x : ℕ → ℤ} {T : ℕ} (hper : ∀ i, x (i+4*T) = x i) (i : ℕ) :
    alt x T (i+2*T) = alt x T i := by
  rw [show i+2*T = i+T+T by omega, anti hper, anti hper, neg_neg]

/-- The stated period, positivity, distinctness and update are all
properties of a primitive positive numerator cycle of length 4T. -/
theorem least {x : ℕ → ℤ} {q : ℤ} {T : ℕ}
    (hq : 0 < q) (ho : q % 2 = 1) (hx : ∀ i, 0 < x i)
    (hstep : ∀ i, x (i+1) = scalarStep q (x i))
    (hd : ∀ i j, i < j → j < i + 4*T → x i ≠ x j)
    (hper : ∀ i, x (i+4*T) = x i)
    (hs : (∑ t ∈ range (4*T), x t % 2) % 2 = 1)
    {d : ℕ} (hd0 : 0 < d) (hdT : d < 2*T) :
    ∃ i, alt x T i ≠ alt x T (i+d) := by
  obtain ⟨t, _, ht⟩ := exists_odd hs
  have hno : ¬ ∀ i, alt x T i = alt x T (i+T) := by
    intro h
    have hbad := h t
    rw [anti hper] at hbad
    omega
  have small (m : ℕ) (hm : 0 < m) (hlt : m < T)
      (h : ∀ i, alt x T i = alt x T (i+m)) : False := by
    have hh (i : ℕ) : alt x T i = alt x T (i+2*m) := by
      rw [show i+2*m = i+m+m by omega, ← h (i+m), ← h]
    have pair (i : ℕ) : 4 ∣ count x T i + count x T (i+m) :=
      balanced hq ho hx hstep hd hper (by omega) (by omega)
        (h i) (by rw [show i+m+1 = i+1+m by omega]; exact h _)
    have h1 := pair t
    have h2 := pair (t+m)
    rw [show t+m+m = t+2*m by omega] at h2
    have h3 : 4 ∣ count x T t + count x T (t+2*m) :=
      balanced hq ho hx hstep hd hper (by omega) (by omega)
        (hh t) (by rw [show t+2*m+1 = t+1+2*m by omega]; exact hh _)
    have hc := CubeParity.face h1 h3 h2
    unfold count at hc
    unfold alt at ht
    omega
  by_contra! h
  rcases lt_trichotomy d T with hlt | he | hgt
  · exact small d hd0 hlt h
  · exact hno (he ▸ h)
  · apply small (2*T-d) (by omega) (by omega)
    intro i
    rw [h (i+(2*T-d)), show i+(2*T-d)+d = i+2*T by omega, half_period hper]

/-- In a supplied exponential expansion by roots of unity, any shorter
shift moves a frequency with quarter-turn eigenvalue minus one. -/
theorem frequency {x : ℕ → ℤ} {q : ℤ} {T : ℕ}
    (hq : 0 < q) (ho : q % 2 = 1) (hx : ∀ i, 0 < x i)
    (hstep : ∀ i, x (i+1) = scalarStep q (x i))
    (hd : ∀ i j, i < j → j < i + 4*T → x i ≠ x j)
    (hper : ∀ i, x (i+4*T) = x i)
    (hs : (∑ t ∈ range (4*T), x t % 2) % 2 = 1)
    {d : ℕ} (hd0 : 0 < d) (hdT : d < 2*T)
    {ι K : Type*} [Fintype ι] [Field K] [CharZero K] (c u : ι → K)
    (hexp : ∀ i, (x i : K) = ∑ j, c j * u j ^ i)
    (hr : ∀ j, u j ^ (4*T) = 1) :
    ∃ j, c j ≠ 0 ∧ u j ^ T = -1 ∧ u j ^ d ≠ 1 := by
  obtain ⟨i, hi⟩ := least hq ho hx hstep hd hper hs hd0 hdT
  let f (w : K) := 1 - w + w^2 - w^3
  have he (t : ℕ) :
      (alt x T t : K) = ∑ j, c j * u j ^ t * f (u j ^ T) := by
    simp only [alt, Int.cast_add, Int.cast_sub, hexp,
      ← sum_add_distrib, ← sum_sub_distrib]
    apply sum_congr rfl
    intro j _
    simp only [pow_add, pow_mul', f]
    ring
  by_contra! h
  apply hi
  apply Int.cast_injective (α := K)
  rw [he, he]
  apply sum_congr rfl
  intro j _
  by_cases hc : c j = 0
  · simp [hc]
  by_cases hu : u j ^ T = -1
  · simp [pow_add, h j hc hu]
  have hprod : (u j ^ T + 1) * f (u j ^ T) = 0 := by
    calc
      _ = 1 - (u j ^ T)^4 := by unfold f; ring
      _ = 0 := by rw [← pow_mul', hr, sub_self]
  have hf := (mul_eq_zero.mp hprod).resolve_left (fun hz => hu (eq_neg_of_add_eq_zero_left hz))
  simp [hf]

#print axioms frequency
#print axioms balanced
#print axioms least

end ColoredCarry.QuarterSpectrum
