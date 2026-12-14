import ColoredCarry.Rational

/-! Block returns of rational Eisenstein points are detected on the
common denominator. Being periodic and having a common binary shift
are essential hypotheses. -/
namespace ColoredCarry

private theorem cancel_two {q x : ℤ} (hq : q % 2 = 1)
    (h : q ∣ 2*x) : q ∣ x := by
  have he : x = q*x - (q/2)*(2*x) := by
    calc
      x = (q-2*(q/2))*x := by rw [show q-2*(q/2) = 1 by omega, one_mul]
      _ = _ := by ring
  exact he.symm ▸ (Int.dvd_sub (dvd_mul_right q x) (Int.dvd_mul_of_dvd_right h))

private theorem cancel_two_pow {q x : ℤ} (hq : q % 2 = 1) (n : ℕ)
    (h : q ∣ 2^n*x) : q ∣ x := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    rw [pow_succ',mul_assoc] at h
    exact ih (cancel_two hq h)

/-- Cleared congruence and the size of the coordinate correction. -/
def BranchCoord (q : ℤ) (b : Bool) (x y : ℤ) : Prop :=
  q ∣ 2*y - (multiplier b:ℤ)*x ∧
  if b then -q ≤ 2*y - 3*x ∧ 2*y - 3*x ≤ q else 2*y = x

theorem branch_coords {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q) (z : Point) :
    BranchCoord q (binaryOdd z) z.1 (numeratorStep q z).1 ∧
    BranchCoord q (binaryOdd z) z.2 (numeratorStep q z).2 := by
  obtain ⟨h₁,h₂⟩ := numerator_equations hq z
  generalize numeratorStep q z = y at *
  by_cases h : z.1 % 2 = 0 <;> by_cases k : z.2 % 2 = 0 <;>
    simp [BranchCoord,binaryOdd,multiplier,h,k] at h₁ h₂ ⊢ <;>
    simp [h₁,h₂,add_sub_cancel_left] <;> omega

private theorem branch_gap {q x y u v : ℤ} {b : Bool}
    (hq : q % 2 = 1)
    (hx : BranchCoord q b x u) (hy : BranchCoord q b y v)
    (hd : q ∣ y-x) : q ∣ v-u ∧ (x < y → u < v) ∧ (y < x → v < u) := by
  obtain ⟨h₁,h₃⟩ := hx
  obtain ⟨h₂,h₄⟩ := hy
  constructor
  · apply cancel_two hq
    have h := Int.dvd_add (Int.dvd_sub h₂ h₁)
      (Int.dvd_mul_of_dvd_right (b := (multiplier b:ℤ)) hd)
    convert h using 1
    ring
  · constructor
    · intro hxy
      have := Int.le_of_dvd (by omega : 0 < y-x) hd
      cases b <;> simp at h₃ h₄ <;> omega
    · intro hyx
      have hn : q ∣ x-y := by rw [← neg_sub]; exact Int.dvd_neg.mpr hd
      have := Int.le_of_dvd (by omega : 0 < x-y) hn
      cases b <;> simp at h₃ h₄ <;> omega

theorem coordinate_block_return {q : ℤ} (hq : q % 2 = 1)
    (w : ℕ → Bool) (f : ℕ → ℤ) (hs : ∀ i, BranchCoord q (w i) (f i) (f (i+1)))
    (k : ℕ) (hw : ∀ i, w (i+k) = w i) (hper : ∃ d : ℕ, 0 < d ∧ f (d*k) = f 0) :
    f k = f 0 ↔ q ∣ ((2:ℤ)^k - 3^oddCount w k) * f 0 := by
  have hc : ∀ i, q ∣ 2^i*f i - 3^oddCount w i*f 0 := by
    intro i
    induction i with
    | zero => simp [oddCount]
    | succ i ih =>
      have h := Int.dvd_add (Int.dvd_mul_of_dvd_right (b := (2:ℤ)^i) (hs i).1)
        (Int.dvd_mul_of_dvd_right (b := (multiplier (w i):ℤ)) ih)
      convert h using 1
      rw [oddCount]
      cases w i <;> simp [multiplier,pow_succ] <;> ring
  constructor
  · intro he
    have h := hc k
    rw [he] at h
    rwa [sub_mul]
  intro hd
  have hinit : q ∣ f k - f 0 := by
    apply cancel_two_pow hq k
    convert Int.dvd_sub (hc k) hd using 1
    ring
  have hprop : ∀ i, q ∣ f (i+k) - f i ∧
      (f 0 < f k → f i < f (i+k)) ∧ (f k < f 0 → f (i+k) < f i) := by
    intro i
    induction i with
    | zero => simpa using (show q ∣ f k - f 0 ∧ (f 0 < f k → f 0 < f k) ∧
          (f k < f 0 → f k < f 0) from ⟨hinit,id,id⟩)
    | succ i ih =>
      have h := hs (i+k)
      rw [hw] at h
      obtain ⟨ha,hb,hc'⟩ := branch_gap hq (hs i) h ih.1
      rw [show i+1+k = i+k+1 by omega]
      exact ⟨ha,fun hlt => hb (ih.2.1 hlt), fun hlt => hc' (ih.2.2 hlt)⟩
  obtain ⟨d,hd',he⟩ := hper
  have hh : (f 0 < f k → f 0 < f (d*k)) ∧ (f k < f 0 → f (d*k) < f 0) := by
    clear he
    induction d with
    | zero => omega
    | succ d ih =>
      rw [Nat.succ_mul]
      obtain ⟨_,ha,hb⟩ := hprop (d*k)
      by_cases hz : d = 0
      · simp [hz]
      · obtain ⟨hu,hv⟩ := ih (by omega)
        exact ⟨fun h => lt_trans (hu h) (ha h),fun h => lt_trans (hb h) (hv h)⟩
  omega

/-- For a periodic point with a k-periodic binary code, the block returns
exactly when the homogeneous multiplier fixes the point modulo the lattice.
The denominator need not be reduced. -/
theorem rational_period_lock {q : ℤ} (hq : q % 2 = 1) (hp : 0 < q)
    (z : Point) (k d : ℕ) (hd : 0 < d) (hr : numeratorOrbit q z (d*k) = z)
    (hw : ∀ i, binaryOdd (numeratorOrbit q z (i+k)) = binaryOdd (numeratorOrbit q z i)) :
    let D := (2:ℤ)^k - 3^oddCount (fun i => binaryOdd (numeratorOrbit q z i)) k
    numeratorOrbit q z k = z ↔ q ∣ D*z.1 ∧ q ∣ D*z.2 := by
  have h₁ := coordinate_block_return hq _ (fun i => (numeratorOrbit q z i).1)
    (fun i => (branch_coords hq hp (numeratorOrbit q z i)).1) k hw
    ⟨d,hd,congrArg Prod.fst hr⟩
  have h₂ := coordinate_block_return hq _ (fun i => (numeratorOrbit q z i).2)
    (fun i => (branch_coords hq hp (numeratorOrbit q z i)).2) k hw
    ⟨d,hd,congrArg Prod.snd hr⟩
  exact Prod.ext_iff.trans (and_congr h₁ h₂)

#print axioms rational_period_lock

end ColoredCarry
