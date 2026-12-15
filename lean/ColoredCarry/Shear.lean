import ColoredCarry.PairedWindows

/-! Compare a tilted parity law with its pullback by a reversible bit
transformation. Only strictly earlier bits can choose the next flip. -/

namespace ColoredCarry.Shear
open Finset PairedWindows
local notation "O" => scalarOrbit 1

def Causal (f : ℤ → ℕ → Bool) : Prop :=
  ∀ x y k, (∀ i < k, O y i % 2 = O x i % 2) → f y k = f x k

/-- At time k use the two bits ending at k-1, with no circular wrap. -/
def lag (d : ℕ) (x : ℤ) (k : ℕ) : Bool :=
  decide (d < k ∧ O x (k-1-d) % 2 ≠ O x (k-1) % 2)

theorem lag_causal (d : ℕ) : Causal (lag d) := by
  intro x y k h
  by_cases hd : d < k
  · simp only [lag,h (k-1-d) (by omega),h (k-1) (by omega)]
  · simp [lag,hd]

/-- The numerator of the normalized geometric mean, or an ordinary
Bernoulli law with selected bits flipped. All denominators are 2*(u+v). -/
def splitWeight (fair : Bool) (u v : ℕ) (flip : Bool) (z : ℤ) : ℕ :=
  if flip then
    if fair then u+v else if z%2 = 0 then 2*v else 2*u
  else if z%2 = 0 then 2*u else 2*v

def mass (fair : Bool) (u v : ℕ) (f : ℤ → ℕ → Bool) (x : ℤ) : ℕ → ℕ
  | 0 => 1
  | n+1 => mass fair u v f x n * splitWeight fair u v (f x n) (O x n)

theorem mass_congr (fair : Bool) (u v : ℕ) {f : ℤ → ℕ → Bool} (hf : Causal f)
    (x y : ℤ) (k : ℕ) (h : ∀ i < k, O y i % 2 = O x i % 2) :
    mass fair u v f y k = mass fair u v f x k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have lo : ∀ i < k, O y i % 2 = O x i % 2 := fun i hi => h i (by omega)
    simp only [mass, ih lo, splitWeight,hf _ _ _ lo,h k (by omega)]

theorem mass_sum (fair : Bool) (u v : ℕ) {f : ℤ → ℕ → Bool} (hf : Causal f)
    (x : ℤ) (k : ℕ) :
    (∑ i ∈ range (2^k), mass fair u v f (x+i) k) = (2*(u+v))^k := by
  induction k with
  | zero => simp [mass]
  | succ k ih =>
    rw [pow_succ (2:ℕ), Nat.mul_two,sum_range_add,← sum_add_distrib,
      pow_succ,← ih,sum_mul]
    apply sum_congr rfl
    intro i _
    obtain ⟨lo,top⟩ := lift_bits k (x+i) (x+↑((2:ℕ)^k+i)) 1 (by decide)
      (by push_cast; ring)
    rw [mass,mass,mass_congr fair u v hf _ _ k lo, hf _ _ _ lo, ← mul_add]
    congr 1
    unfold splitWeight
    split_ifs <;> omega

def flips (f : ℤ → ℕ → Bool) (x : ℤ) (n : ℕ) : ℕ :=
  ∑ i ∈ range n, if f x i then 1 else 0

/-- Squared pathwise affinity for square weights. On a flipped split
the loss relative to the normalized law is exactly 2*r*s/(r^2+s^2). -/
theorem affinity (r s : ℕ) (f : ℤ → ℕ → Bool) (x : ℤ) (n : ℕ) :
    mass false (r^2) (s^2) (fun _ _ => false) x n *
      mass false (r^2) (s^2) f x n * ((r^2+s^2)^flips f x n)^2 =
    (mass true (r^2) (s^2) f x n)^2 * ((2*r*s)^flips f x n)^2 := by
  induction n with
  | zero => simp [mass,flips]
  | succ n ih =>
    have hu : flips f x (n+1) = flips f x n + if f x n then 1 else 0 :=
      sum_range_succ _ _
    have h : splitWeight false (r^2) (s^2) false (O x n) *
        splitWeight false (r^2) (s^2) (f x n) (O x n) *
        ((r^2+s^2)^(if f x n then 1 else 0 : ℕ))^2 =
        (splitWeight true (r^2) (s^2) (f x n) (O x n))^2 *
        ((2*r*s)^(if f x n then 1 else 0 : ℕ))^2 := by
      cases hf : f x n <;> by_cases ho : O x n % 2 = 0 <;>
        simp [splitWeight,ho] <;> ring
    rw [mass,mass,mass,hu,pow_add,pow_add (2*r*s)]
    simp only [mul_pow] at *
    exact (by convert congrArg₂ (· * ·) ih h using 1 <;> ring)

end ColoredCarry.Shear
