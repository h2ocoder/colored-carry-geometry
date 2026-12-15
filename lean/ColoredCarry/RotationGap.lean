import ColoredCarry.ResonantClosure

/-! For a split UV, the affine numerators of the two rotations are
X = a*c+B*d and Y = A*d+b*c. Here (A,B,c) are the multiplier,
denominator and carry of U, and (a,b,d) are those of V.
The statements work with arbitrary integer data and explicit
Bézout witnesses. -/

namespace ColoredCarry.RotationGap

theorem rotation_identity (A B a b c d : ℤ) :
    B * ((a*c+B*d) - (A*d+b*c)) =
      (B-A) * (a*c+B*d) - (B*b-A*a) * c := by
  ring

private theorem cancel_unit (m z e u v : ℤ) (h : u*e+v*m=1) :
    m ∣ e*z ↔ m ∣ z := by
  constructor
  · rintro ⟨k,hk⟩
    refine ⟨u*k+v*z,?_⟩
    calc
      z = (u*e+v*m)*z := by rw [h,one_mul]
      _ = u*(e*z)+v*m*z := by ring
      _ = m*(u*k+v*z) := by rw [hk]; ring
  · rintro ⟨k,hk⟩
    exact ⟨e*k,by rw [hk]; ring⟩

/-- For every scale t, the rotation gap and (B-A)*X have exactly
the same annihilators modulo m. Only B needs to be a unit. -/
theorem scaled_gap (m t A B a b c d u v : ℤ)
    (hD : m ∣ B*b-A*a) (hB : u*B+v*m=1) :
    m ∣ t*((a*c+B*d)-(A*d+b*c)) ↔ m ∣ (B-A)*(t*(a*c+B*d)) := by
  obtain ⟨j,hj⟩ := hD
  have he : B*(t*((a*c+B*d)-(A*d+b*c))) =
      (B-A)*(t*(a*c+B*d)) - m*(j*c*t) := by
    calc
      _ = t*(B*((a*c+B*d)-(A*d+b*c))) := by ring
      _ = _ := by rw [rotation_identity,hj]; ring
  rw [← cancel_unit m (t*((a*c+B*d)-(A*d+b*c))) B u v hB,he]
  constructor
  · rintro ⟨k,hk⟩
    refine ⟨k+j*c*t,?_⟩
    rw [mul_add m k (j*c*t),← hk]
    ring
  · rintro ⟨k,hk⟩
    exact ⟨k-j*c*t,by rw [hk]; ring⟩

/-- If B-A is also a unit, the two rotations detect the entire
additive order of X modulo m, including every prime power. -/
theorem scaled_gap_iff (m t A B a b c d u v r s : ℤ)
    (hD : m ∣ B*b-A*a) (hB : u*B+v*m=1) (hU : r*(B-A)+s*m=1) :
    m ∣ t*((a*c+B*d)-(A*d+b*c)) ↔ m ∣ t*(a*c+B*d) := by
  exact (scaled_gap m t A B a b c d u v hD hB).trans
    (cancel_unit m _ _ r s hU)

theorem gap_iff (m A B a b c d u v r s : ℤ)
    (hD : m ∣ B*b-A*a) (hB : u*B+v*m=1) (hU : r*(B-A)+s*m=1) :
    m ∣ (a*c+B*d)-(A*d+b*c) ↔ m ∣ a*c+B*d := by
  simpa only [one_mul] using
    (scaled_gap_iff m 1 A B a b c d u v r s hD hB hU)

end ColoredCarry.RotationGap
