import ColoredCarry.PrefixGap

/-! The shifted coordinate 2*x+q has a common positive additive term.
The ratio of two shifted coordinates can increase only at a directed
parity mismatch, after clipping the ratio below at one. The finite
algebra here does not assume periodicity. -/

namespace ColoredCarry.TraceRatio

def gainBit (u v : Bool) : ℤ :=
  if u = false ∧ v = true then 3 else 1

def gain (u v : ℕ → Bool) : ℕ → ℤ
  | 0 => 1
  | n+1 => gainBit (u n) (v n) * gain u v n

theorem ratio_step (a b q x y X Y : ℤ) (u v : Bool)
    (ha : 0 < a) (hab : a ≤ b) (hq : 0 ≤ q)
    (hx : 0 ≤ x) (hxy : a*y ≤ b*x)
    (hX : 2*X = (if u then 3 else 1)*x+q)
    (hY : 2*Y = (if v then 3 else 1)*y+q) :
    a*Y ≤ gainBit u v * (b*X) := by
  have hb : 0 ≤ b := by omega
  have hq' : a*q ≤ b*q := mul_le_mul_of_nonneg_right hab hq
  have hbx : 0 ≤ b*x := mul_nonneg hb hx
  have hbq : 0 ≤ b*q := mul_nonneg hb hq
  have hX' : 2*(b*X) = (if u then 3 else 1)*(b*x)+b*q := by
    calc
      _ = b*(2*X) := by ring
      _ = _ := by rw [hX]; ring
  have hY' : 2*(a*Y) = (if v then 3 else 1)*(a*y)+a*q := by
    calc
      _ = a*(2*Y) := by ring
      _ = _ := by rw [hY]; ring
  cases u <;> cases v <;> simp [gainBit] at hX' hY' ⊢ <;> omega

theorem gain_ge_one (u v : ℕ → Bool) (n : ℕ) : 1 ≤ gain u v n := by
  induction n with
  | zero => simp [gain]
  | succ n ih =>
    rw [gain]
    unfold gainBit
    split_ifs <;> omega

theorem ratio_path (a b q : ℤ) (u v : ℕ → Bool) (x y : ℕ → ℤ)
    (ha : 0 < a) (hab : a ≤ b) (hq : 0 ≤ q)
    (hx : ∀ i, 0 ≤ x i) (h0 : a*y 0 ≤ b*x 0)
    (hX : ∀ i, 2*x (i+1) = (if u i then 3 else 1)*x i+q)
    (hY : ∀ i, 2*y (i+1) = (if v i then 3 else 1)*y i+q)
    (n : ℕ) : a*y n ≤ (gain u v n*b)*x n := by
  induction n with
  | zero => simpa [gain] using h0
  | succ n ih =>
    have hgb : b ≤ gain u v n*b := by
      calc
        b = 1*b := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right (gain_ge_one u v n) (by omega)
    have h := ratio_step a (gain u v n*b) q (x n) (y n)
      (x (n+1)) (y (n+1)) (u n) (v n) ha (le_trans hab hgb) hq
      (hx n) ih (hX n) (hY n)
    simpa only [gain,mul_assoc] using h

theorem modulus_at_anchor (m x y q K : ℤ)
    (hxy : x < y) (hd : m ∣ y-x)
    (hr : 2*y+q ≤ K*(2*x+q)) :
    2*m ≤ (K-1)*(2*x+q) := by
  have hm := Int.le_of_dvd (show 0 < y-x by omega) hd
  calc
    2*m ≤ 2*(y-x) := by omega
    _ = (2*y+q)-(2*x+q) := by ring
    _ ≤ K*(2*x+q)-(2*x+q) := sub_le_sub_right hr _
    _ = _ := by ring

#print axioms ratio_step
#print axioms ratio_path
#print axioms modulus_at_anchor

end ColoredCarry.TraceRatio
