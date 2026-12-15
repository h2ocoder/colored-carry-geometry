import ColoredCarry.PrefixGap
import Mathlib.Tactic.Linarith

/-! Full-map sums along a specified shortened Collatz prefix.
A true bit includes the intermediate value 3x+1. The final state is excluded.
The count and the stride of the sum recover every bit at fixed length. -/
namespace ColoredCarry.DropSum

open ColoredCarry.ResonantClosure
local notation "O" => scalarOrbit 1

def fullSum (w : ℕ → Bool) (x : ℤ) : ℕ → ℤ
  | 0 => 0
  | k+1 => fullSum w x k + if w k then 4 * O x k + 1 else O x k

def oddSum (w : ℕ → Bool) (x : ℤ) : ℕ → ℤ
  | 0 => 0
  | k+1 => oddSum w x k + if w k then O x k else 0

def revCarry (w : ℕ → Bool) : ℕ → ℤ
  | 0 => 0
  | k+1 => 2 * revCarry w k + digit (w k) * 3 ^ oddCount w k

def stride (w : ℕ → Bool) (k : ℕ) : ℤ := 10 * revCarry w k + 2 * D w k

theorem fullSum_eq (w : ℕ → Bool) (x : ℤ) (k : ℕ)
    (hx : ∀ i < k, O x i % 2 = digit (w i)) :
    fullSum w x k = 5 * oddSum w x k + 2 * (oddCount w k : ℤ) + 2 * (x - O x k) := by
  induction k with
  | zero => simp [fullSum, oddSum, oddCount, scalarOrbit]
  | succ k ih =>
    have h := ih (fun i hi => hx i (by omega))
    have hb := hx k (by omega)
    rw [fullSum, oddSum, oddCount, scalarOrbit]
    cases he : w k <;> simp [he, digit, scalarStep] at hb ⊢ <;> split_ifs <;> omega

theorem oddSum_gap (w : ℕ → Bool) (x y : ℤ) (k : ℕ)
    (hx : ∀ i < k, O x i % 2 = digit (w i))
    (hy : ∀ i < k, O y i % 2 = digit (w i)) (t : ℤ) (ht : x-y = 2^k*t) :
    oddSum w x k - oddSum w y k = 2 * revCarry w k * t := by
  induction k generalizing t with
  | zero => simp [oddSum, revCarry]
  | succ k ih =>
    have hx' : ∀ i < k, O x i % 2 = digit (w i) := fun i hi => hx i (by omega)
    have hy' : ∀ i < k, O y i % 2 = digit (w i) := fun i hi => hy i (by omega)
    have ht' : x-y = 2^k*(2*t) := by rw [ht, pow_succ, mul_assoc]
    have h := ih hx' hy' (2*t) ht'
    obtain ⟨u, hu, hg⟩ := prefix_gap w k x y hx' hy'
    have he : u = 2*t := mul_left_cancel₀ (by positivity : (2:ℤ)^k ≠ 0) (hu.symm.trans ht')
    rw [he] at hg
    rw [oddSum, oddSum w y, revCarry]
    cases w k <;> simp [digit] <;> nlinarith

theorem fullSum_gap (w : ℕ → Bool) (x y : ℤ) (k : ℕ)
    (hx : ∀ i < k, O x i % 2 = digit (w i))
    (hy : ∀ i < k, O y i % 2 = digit (w i)) (t : ℤ) (ht : x-y = 2^k*t) :
    fullSum w x k - fullSum w y k = stride w k * t := by
  have h := oddSum_gap w x y k hx hy t ht
  obtain ⟨u, hu, hg⟩ := prefix_gap w k x y hx hy
  have he : u = t := mul_left_cancel₀ (by positivity : (2:ℤ)^k ≠ 0) (hu.symm.trans ht)
  rw [he] at hg
  rw [fullSum_eq w x k hx, fullSum_eq w y k hy]
  unfold stride D
  nlinarith

private theorem pow_three_odd (n : ℕ) : ∃ z : ℤ, (3:ℤ)^n = 2*z+1 := by
  induction n with
  | zero => exact ⟨0, by norm_num⟩
  | succ n ih =>
    obtain ⟨z,hz⟩ := ih
    exact ⟨3*z+1, by rw [pow_succ,hz]; ring⟩

theorem revCarry_inj (w v : ℕ → Bool) (k : ℕ) (hc : oddCount w k = oddCount v k)
    (hr : revCarry w k = revCarry v k) : ∀ i < k, w i = v i := by
  induction k with
  | zero => intro i hi; omega
  | succ k ih =>
    obtain ⟨z,hz⟩ := pow_three_odd (oddCount w k)
    obtain ⟨t,ht⟩ := pow_three_odd (oddCount v k)
    rw [revCarry, revCarry v] at hr
    have hb : w k = v k := by
      by_contra hne
      cases hw : w k <;> cases hv : v k <;> simp [hw, hv, digit] at hne hr <;> omega
    rw [oddCount, oddCount v, hb] at hc
    have ha : oddCount w k = oddCount v k := Nat.add_right_cancel hc
    rw [hb,ha] at hr
    intro i hi
    by_cases he : i = k
    · simpa [he] using hb
    · exact ih ha (by omega) i (by omega)

theorem stride_inj (w v : ℕ → Bool) (k : ℕ) (hc : oddCount w k = oddCount v k)
    (hs : stride w k = stride v k) : ∀ i < k, w i = v i := by
  unfold stride D at hs
  rw [hc] at hs
  exact revCarry_inj w v k hc (by omega)

#print axioms fullSum_eq
#print axioms fullSum_gap
#print axioms stride_inj

end ColoredCarry.DropSum
