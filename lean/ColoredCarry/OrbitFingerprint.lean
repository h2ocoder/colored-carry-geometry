import ColoredCarry.Symbolic

/-! Exact unsigned changes for positive numerator orbits on an odd
denominator q. Physical step sizes are obtained by dividing by q. -/

namespace ColoredCarry.OrbitFingerprint

def gap (q x : ℤ) : ℤ :=
  if scalarStep q x ≤ x then x - scalarStep q x else scalarStep q x - x

theorem gap_abs (q x : ℤ) : gap q x = |scalarStep q x - x| := by
  unfold gap
  split
  · rw [abs_of_nonpos (by omega)]
    omega
  · rw [abs_of_nonneg (by omega)]

private theorem edge (q x : ℤ) (hq : 0 < q) (ho : q % 2 = 1) (hx : 0 < x) :
    0 < gap q x ∧ 0 < scalarStep q x ∧
    ((x = 2 * gap q x ∧ scalarStep q x = gap q x) ∨
     (x = 2 * gap q x - q ∧ scalarStep q x = 3 * gap q x - q)) := by
  unfold gap scalarStep
  split_ifs <;> omega

/-- Adjacent unsigned changes recover the starting numerator up to
the two phases of the return q,2q. No periodicity hypothesis. -/
theorem two_gaps (q x y : ℤ) (hq : 0 < q) (ho : q % 2 = 1)
    (hx : 0 < x) (hy : 0 < y) (hd : gap q x = gap q y)
    (he : gap q (scalarStep q x) = gap q (scalarStep q y)) :
    x = y ∨ (x = q ∧ y = 2*q) ∨ (x = 2*q ∧ y = q) := by
  obtain ⟨dx,px,ex⟩ := edge q x hq ho hx
  obtain ⟨dy,py,ey⟩ := edge q y hq ho hy
  have fx := (edge q _ hq ho px).2.2
  have fy := (edge q _ hq ho py).2.2
  rcases ex with ex|ex <;> rcases ey with ey|ey <;>
    rcases fx with fx|fx <;> rcases fy with fy|fy <;> omega

/-- A positive invariant set with minimum m and a predecessor of m.
Every positive periodic orbit supplies these hypotheses. -/
theorem least_gap {q m : ℤ} (S : ℤ → Prop) (hq : 0 < q) (ho : q % 2 = 1)
    (hm : 0 < m) (hs : S m) (hl : ∀ x, S x → m ≤ x)
    (hc : ∀ x, S x → S (scalarStep q x))
    (hp : ∃ x, S x ∧ scalarStep q x = m) :
    ∃ d : ℤ, (∃ x, S x ∧ gap q x = d) ∧ (∀ x, S x → d ≤ gap q x) ∧
      m = (if d ≤ q then d else 2*d-q) := by
  have hmin := hl _ (hc _ hs)
  obtain ⟨p,sp,ep⟩ := hp
  have ple := hl p sp
  have ha := edge q m hq ho hm
  have hb := edge q p hq ho (by omega)
  have hpval : gap q p = m := by omega
  have hmval : 2 * gap q m = m+q := by omega
  by_cases le : m ≤ q
  · refine ⟨m, ⟨p,sp,hpval⟩, ?_, by split <;> omega⟩
    intro x h
    have h₁ := hl x h
    have h₂ := hl _ (hc _ h)
    have h₃ := edge q x hq ho (by omega)
    omega
  · refine ⟨gap q m, ⟨m,hs,rfl⟩, ?_, ?_⟩
    · intro x h
      have h₁ := hl x h
      have h₂ := hl _ (hc _ h)
      have h₃ := edge q x hq ho (by omega)
      omega
    · split <;> omega

end ColoredCarry.OrbitFingerprint
