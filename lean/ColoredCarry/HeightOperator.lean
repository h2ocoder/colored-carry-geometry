import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A finite level of the height operator in coordinates u = height^(3/2).
Index the three lifts by 2y = 3i + j + 1. Only j = 0 has an odd predecessor.
The even lookup runs over three copies of the old level in some order. -/

namespace ColoredCarry.HeightOperator

variable {R ι : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

theorem max_diff (x y u v : R) :
    |max x y - max u v| ≤ |x-u| + |y-v| := by
  obtain ⟨hx,hu⟩ := abs_sub_le_iff.mp (le_refl |x-u|)
  obtain ⟨hy,hv⟩ := abs_sub_le_iff.mp (le_refl |y-v|)
  have h := abs_nonneg (x-u)
  have k := abs_nonneg (y-v)
  rw [abs_sub_le_iff, sub_le_iff_le_add, sub_le_iff_le_add]
  constructor
  · exact max_le (by linarith [le_max_left u v]) (by linarith [le_max_right u v])
  · exact max_le (by linarith [le_max_left x y]) (by linarith [le_max_right x y])

def step (a b : R) (e : Equiv.Perm (ι × Fin 3)) (g : ι × Fin 3 → R)
    (f : ι → R) (z : ι × Fin 3) : R :=
  max (g z) (max (a*f (e z).1) (if z.2 = 0 then b*f z.1 else 0))

theorem step_diff {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (e : Equiv.Perm (ι × Fin 3)) (g : ι × Fin 3 → R) (f h : ι → R) (z : ι × Fin 3) :
    |step a b e g f z - step a b e g h z| ≤
      a*|f (e z).1-h (e z).1| + if z.2 = 0 then b*|f z.1-h z.1| else 0 := by
  unfold step
  refine (max_diff _ _ _ _).trans ?_
  rw [sub_self, abs_zero, zero_add]
  refine (max_diff _ _ _ _).trans ?_
  by_cases H : z.2 = 0 <;>
    simp [H, ← mul_sub, abs_mul, abs_of_nonneg ha, abs_of_nonneg hb]

variable [Fintype ι]

/-- After dividing by the new level size, the Lipschitz factor is a + b/3. -/
theorem finite_bound {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (e : Equiv.Perm (ι × Fin 3)) (g : ι × Fin 3 → R) (f h : ι → R) :
    (∑ z, |step a b e g f z - step a b e g h z|) ≤
      (3*a + b) * ∑ i, |f i - h i| := by
  refine (Finset.sum_le_sum (fun z _ => step_diff ha hb e g f h z)).trans ?_
  rw [Finset.sum_add_distrib, Equiv.sum_comp e (fun z => a*|f z.1-h z.1|)]
  rw [Fintype.sum_prod_type, Fintype.sum_prod_type]
  simp [Finset.mul_sum, add_mul, mul_assoc, Finset.sum_add_distrib]

/-- Algebraic form of the two 3/2-power weights. -/
theorem strict_factor {a b : R} (ha : 8*a^2=1) (hb : 8*b^2=27) :
    30*(3*a + b) < 87 := by
  have h1 : 1000*a < 354 := by nlinarith [sq_nonneg (1000*a - 354)]
  have h2 : 1000*b < 1838 := by nlinarith [sq_nonneg (1000*b - 1838)]
  linarith

theorem contract (a b : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ha' : 8*a^2=1) (hb' : 8*b^2=27)
    (e : Equiv.Perm (ι × Fin 3)) (g : ι × Fin 3 → R) (f h : ι → R) :
    30 * (∑ z, |step a b e g f z - step a b e g h z|) ≤
      87 * ∑ i, |f i - h i| := by
  have hh := finite_bound ha hb e g f h
  have hu := mul_le_mul_of_nonneg_right (strict_factor ha' hb').le
      (Finset.sum_nonneg (s := Finset.univ) (fun i _ => abs_nonneg (f i-h i)))
  rw [mul_assoc] at hu
  exact (mul_le_mul_of_nonneg_left hh (by norm_num : (0:R) ≤ 30)).trans hu

end ColoredCarry.HeightOperator
