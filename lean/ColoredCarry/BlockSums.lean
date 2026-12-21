import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Int.Interval
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Sym.Card
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Short signed sums of boundaries of blocks. The block multiplier is common
to all phases. We use only the width of the digits and the coprimality of
the common digit spacing with the base. No periodicity is needed. -/

namespace ColoredCarry.BlockSums

open Finset

variable {ι : Type*} [Fintype ι]

/-- The integral point associated to a coefficient vector. -/
def val (a v : ι → ℤ) : ℤ := ∑ i, a i * v i

/-- Every point lies in the same interval. -/
def Range (x : ι → ℤ) (lo L : ℤ) : Prop :=
  ∀ i, lo ≤ x i ∧ x i ≤ lo + L

/-- Half of the diameter times the ℓ¹ norm bounds a zero-mass sum. -/
theorem oscillation {a b v : ι → ℤ} {K lo L : ℤ}
    (ha : ∑ i, |a i| ≤ K) (hb : ∑ i, |b i| ≤ K)
    (hm : ∑ i, a i = ∑ i, b i)
    (hL : 0 ≤ L) (hv : Range v lo L) :
    |val a v - val b v| ≤ K * L := by
  let z (i : ι) := (a i-b i) * (2*v i - (2*lo+L))
  have hz : ∑ i, z i = 2 * (val a v - val b v) := by
    unfold val
    calc
      ∑ i, z i =
          2*(∑ i, a i * v i - ∑ i, b i * v i) -
            (∑ i, a i - ∑ i, b i)*(2*lo+L) := by
              rw [← sum_sub_distrib, ← sum_sub_distrib, mul_sum, sum_mul,
                  ← sum_sub_distrib]
              exact sum_congr rfl (by intros; unfold z; ring)
      _ = _ := by rw [hm]; ring
  have hbound : |∑ i, z i| ≤ (K+K)*L := by
    refine (abs_sum_le_sum_abs _ _).trans ?_
    calc
      ∑ i, |z i| ≤ ∑ i, (|a i|+|b i|) * L := by
        refine sum_le_sum fun i _ => ?_
        have hi := hv i
        have hs : |2 * v i - (2 * lo + L)| ≤ L := abs_le.mpr (by omega)
        unfold z
        rw [abs_mul]
        exact mul_le_mul (abs_sub _ _) hs (abs_nonneg _) (by positivity)
      _ = (∑ i, |a i| + ∑ i, |b i|) * L := by rw [← sum_mul, sum_add_distrib]
      _ ≤ _ := mul_le_mul_of_nonneg_right (add_le_add ha hb) hL
  rw [hz, abs_mul, abs_of_pos (by decide : (0:ℤ) < 2)] at hbound
  linarith

/-- Equal signed sums of the first values force equality of all future
sums of values and digits, provided each possible digit difference is
strictly smaller than the radix. -/
theorem propagate {A B g K S : ℤ} {v w : ℕ → ι → ℤ} {d lo : ℕ → ℤ}
    (hc : IsCoprime B g)
    (step : ∀ t i, B * v (t+1) i = A * v t i + g * w t i + d t)
    (hw : ∀ t, Range (w t) (lo t) S) (hs : 0 ≤ S) (small : K * S < B)
    {a b : ι → ℤ} (ha : ∑ i, |a i| ≤ K) (hb : ∑ i, |b i| ≤ K)
    (hm : ∑ i, a i = ∑ i, b i) (h0 : val a (v 0) = val b (v 0)) :
    ∀ t, val a (v t) = val b (v t) ∧ val a (w t) = val b (w t) := by
  have hk : 0 ≤ K := (sum_nonneg fun _ _ => abs_nonneg _).trans ha
  have hB : 0 < B := (mul_nonneg hk hs).trans_lt small
  have act (t : ℕ) (c : ι → ℤ) :
      B * val c (v (t+1)) = A * val c (v t) + g * val c (w t) + d t * ∑ i, c i := by
    unfold val
    simp only [mul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_left_comm, step]
    ring
  have advance (t) (h : val a (v t) = val b (v t)) :
      val a (w t) = val b (w t) ∧ val a (v (t+1)) = val b (v (t+1)) := by
    have he : B * (val a (v (t+1)) - val b (v (t+1))) =
        g * (val a (w t) - val b (w t)) := by
      rw [mul_sub, act, act, h, hm]
      ring
    have hd := hc.dvd_of_dvd_mul_left (dvd_of_mul_right_eq _ he)
    have hlt := (oscillation ha hb hm hs (hw t)).trans_lt small
    have heq : val a (w t) - val b (w t) = 0 := by
      by_contra hne
      exact (not_le.mpr hlt) (Int.le_of_dvd (abs_pos.mpr hne) (by
        rcases le_total 0 (val a (w t) - val b (w t)) with hp | hn
        · rwa [abs_of_nonneg hp]
        · rwa [abs_of_nonpos hn, dvd_neg]))
    rw [heq, mul_zero] at he
    exact ⟨sub_eq_zero.mp heq, sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left hB.ne')⟩
  intro t
  have h : val a (v t) = val b (v t) := by
    induction t with
    | zero => exact h0
    | succ t ih => exact (advance t ih).2
  exact ⟨h, (advance t h).1⟩

/-- The leading coordinate allows an affine span of the digit shifts. -/
def columns (w : ℕ → ι → ℤ) (i : ι) : ℚ × (ℕ → ℚ) :=
  (1, fun t => w t i)

/-- A short sum can be read from just the initial values if the augmented
digit columns are independent. This conclusion includes signed weights. -/
theorem unique {A B g K S : ℤ} {v w : ℕ → ι → ℤ} {d lo : ℕ → ℤ}
    (hc : IsCoprime B g)
    (step : ∀ t i, B * v (t+1) i = A * v t i + g * w t i + d t)
    (hw : ∀ t, Range (w t) (lo t) S) (hs : 0 ≤ S) (small : K * S < B)
    (hli : LinearIndependent ℚ (columns w))
    {a b : ι → ℤ} (ha : ∑ i, |a i| ≤ K) (hb : ∑ i, |b i| ≤ K)
    (hm : ∑ i, a i = ∑ i, b i) (h0 : val a (v 0) = val b (v 0)) :
    a = b := by
  have hh := propagate hc step hw hs small ha hb hm h0
  let c : ι → ℚ := fun i => (a i : ℚ) - b i
  have he : ∑ i, c i • columns w i = 0 := by
    refine Prod.ext ?_ ?_
    · rw [Prod.fst_sum]
      simp [columns, c, sum_sub_distrib, ← Int.cast_sum, hm]
    · rw [Prod.snd_sum]
      funext t
      have h := (hh t).2
      unfold val at h
      simp [columns, c, sum_apply, sub_mul, sum_sub_distrib, sub_eq_zero]
      exact_mod_cast h
  funext i
  have hv := (Fintype.linearIndependent_iff.mp hli c he i)
  exact_mod_cast sub_eq_zero.mp hv

/-- An explicit bound on any finite collection of short signed sums of
a given total mass. Use all weak compositions for the binomial bound. -/
theorem packing {A B g K S L low total : ℤ} {v w : ℕ → ι → ℤ} {d lo : ℕ → ℤ}
    (hc : IsCoprime B g)
    (step : ∀ t i, B * v (t+1) i = A * v t i + g * w t i + d t)
    (hw : ∀ t, Range (w t) (lo t) S) (hs : 0 ≤ S) (small : K * S < B)
    (hli : LinearIndependent ℚ (columns w))
    (hv : Range (v 0) low L) (hL : 0 ≤ L) (hk : 0 ≤ K)
    (C : Finset (ι → ℤ)) (norm : ∀ a ∈ C, ∑ i, |a i| ≤ K)
    (mass : ∀ a ∈ C, ∑ i, a i = total) :
    (C.card : ℤ) ≤ K * L + 1 := by
  have hkl := mul_nonneg hk hL
  rcases C.eq_empty_or_nonempty with h | h
  · simp [h]; omega
  let f (a : ι → ℤ) := val a (v 0)
  let D := C.image f
  have hd : D.Nonempty := h.image f
  let m := D.min' hd
  obtain ⟨b,hb,he⟩ := mem_image.mp (min'_mem D hd)
  have cover : Set.MapsTo f ↑C ↑(Icc m (m + K * L)) := by
    intro a ha
    have bound := oscillation (norm a ha) (norm b hb)
      ((mass a ha).trans (mass b hb).symm) hL hv
    change |f a - f b| ≤ K * L at bound
    rw [he, abs_le] at bound
    exact mem_Icc.mpr ⟨min'_le D _ (mem_image_of_mem f ha), by unfold m; omega⟩
  have hinj : Set.InjOn f ↑C := by
    intro a ha b hb he
    exact unique hc step hw hs small hli (norm a ha) (norm b hb)
      ((mass a ha).trans (mass b hb).symm) he
  have card := card_le_card_of_injOn f cover hinj
  rw [Int.card_Icc] at card
  omega

/-- The binomial form. With m+1 independent augmented columns, the
left side is the binomial coefficient (m+K choose K). -/
theorem binomial {A B g S L low : ℤ} {K : ℕ} {v w : ℕ → ι → ℤ} {d lo : ℕ → ℤ}
    (hc : IsCoprime B g)
    (step : ∀ t i, B * v (t+1) i = A * v t i + g * w t i + d t)
    (hw : ∀ t, Range (w t) (lo t) S) (hs : 0 ≤ S) (small : (K : ℤ) * S < B)
    (hli : LinearIndependent ℚ (columns w))
    (hv : Range (v 0) low L) (hL : 0 ≤ L) :
    ((Fintype.card ι + K - 1).choose K : ℤ) ≤ K * L + 1 := by
  classical
  let f (a : Sym ι K) (i : ι) : ℤ := (a : Multiset ι).count i
  have hf : Function.Injective f := by
    intro a b he
    apply Sym.ext
    apply Multiset.ext'
    intro i
    have h := congrFun he i
    unfold f at h
    exact_mod_cast h
  have mass (a : Sym ι K) : ∑ i, f a i = K := by
    have h : ∑ i : ι, (a : Multiset ι).count i = K :=
      (Multiset.sum_count_eq_card (by intros; exact mem_univ _)).trans a.card_coe
    unfold f
    exact_mod_cast h
  let C := univ.image f
  have hcard : C.card = (Fintype.card ι + K - 1).choose K := by
    unfold C
    rw [card_image_of_injective _ hf, card_univ, Sym.card_sym_eq_choose]
  rw [← hcard]
  apply packing (total := K) hc step hw hs small hli hv hL (by omega)
  · intro b hb
    obtain ⟨a, _, rfl⟩ := mem_image.mp hb
    have pos (i) : |f a i| = f a i := abs_of_nonneg (Int.natCast_nonneg _)
    simp only [pos, mass, le_refl]
  · intro b hb
    obtain ⟨a, _, rfl⟩ := mem_image.mp hb
    exact mass a

#print axioms propagate
#print axioms packing
#print axioms binomial
end ColoredCarry.BlockSums
