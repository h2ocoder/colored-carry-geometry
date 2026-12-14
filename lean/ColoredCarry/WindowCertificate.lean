import ColoredCarry.ThreeWindows

/-! One effective certificate for three observations, independent of
the asymptotic Diophantine argument. -/

namespace ColoredCarry.ThreeWindows

private theorem tiny (z : ℤ) (h : |z| < 1) : z = 0 := by
  rw [abs_lt] at h
  omega

set_option maxHeartbeats 550000 in
/-- At J=64 with counts 40 and 41, differences sharing 30 bits in
each row cannot satisfy the carry bounds unless all three vanish.
The three integer forms were found by lattice reduction. -/
theorem short_vector_64 (d e f : ℤ)
    (hd : |d| ≤ 2^34)
    (he : |3^40*d - 2^64*e| ≤ 1408 * 2^34)
    (hf : |3^41*e - 2^64*f| ≤ 1408 * 2^34) :
    d = 0 ∧ e = 0 ∧ f = 0 := by
  rw [abs_le] at hd he hf
  norm_num at hd he hf
  have h1 : -138188*d + 410882*e - 101765*f = 0 := by
    have h : |-138188*d + 410882*e - 101765*f| < 1 := by
      rw [abs_lt]
      constructor <;> linarith only [hd.1,hd.2,he.1,he.2,hf.1,hf.2]
    exact tiny _ h
  have h2 : -4985*d + 457453*e - 227538*f = 0 := by
    have h : |-4985*d + 457453*e - 227538*f| < 1 := by
      rw [abs_lt]
      constructor <;> linarith only [hd.1,hd.2,he.1,he.2,hf.1,hf.2]
    exact tiny _ h
  have h3 : 104964*d - 265271*e + 53616*f = 0 := by
    have h : |104964*d - 265271*e + 53616*f| < 1 := by
      rw [abs_lt]
      constructor <;> linarith only [hd.1,hd.2,he.1,he.2,hf.1,hf.2]
    exact tiny _ h
  refine ⟨?_,?_,?_⟩ <;> linarith only [h1,h2,h3]

/-- Three residues and two affine strips have a unique possible triple.
The implication makes no assumption about how the observations were obtained. -/
theorem address_64 (x y z : ℤ)
    (hx : 0 ≤ x ∧ x ≤ 2^64)
    (hxy : 0 ≤ 2^64*y-3^40*x ∧ 2^64*y-3^40*x ≤ 1408*2^64)
    (hyz : 0 ≤ 2^64*z-3^41*y ∧ 2^64*z-3^41*y ≤ 1408*2^64)
    (rx : x % 2^30 = 170298243) (ry : y % 2^30 = 984804295)
    (rz : z % 2^30 = 1042741851) :
    x = 8780560539440286595 ∧ y = 5786989679856511943 ∧ z = 11442065482382244443 := by
  norm_num at hx hxy hyz rx ry rz
  let d := x / 1073741824 - 8177534248
  let e := y / 1073741824 - 5389554127
  let f := z / 1073741824 - 10656253883
  have dd : 1073741824*d = x - 8780560539440286595 := by unfold d; omega
  have ee : 1073741824*e = y - 5786989679856511943 := by unfold e; omega
  have ff : 1073741824*f = z - 11442065482382244443 := by unfold f; omega
  have h := short_vector_64 d e f (by
      rw [abs_le]; norm_num; constructor <;> linarith only [dd,hx.1,hx.2]) (by
      rw [abs_le]; norm_num; constructor <;> linarith only [dd,ee,hxy.1,hxy.2]) (by
      rw [abs_le]; norm_num; constructor <;> linarith only [ee,ff,hyz.1,hyz.2])
  rw [h.1] at dd
  rw [h.2.1] at ee
  rw [h.2.2] at ff
  omega

open PairedWindows
local notation "O" => scalarOrbit 1

/-- The normalized additive carry is at most t times the endpoint
divided by three times the minimum input. -/
theorem carry_floor (x h : ℤ) (t : ℕ) (floor : ∀ i < t, h ≤ O x i)
    (hh : 0 ≤ h) : 3*h*carry x t ≤ (t:ℤ)*2^t*O x t := by
  induction t with
  | zero => simp [carry,scalarOrbit,visits]
  | succ t ih =>
    have old := ih (fun i hi => floor i (by omega))
    have now := floor t (by omega)
    have hp : (0:ℤ) < 2^t := by positivity
    have hnow := mul_le_mul_of_nonneg_left now hp.le
    have hn := mul_nonneg hp.le hh
    have he : 2*O x (t+1) = if O x t%2=0 then O x t else 3*O x t+1 := by
      simp only [scalarOrbit,scalarStep]
      split <;> omega
    rw [carry_succ, Nat.cast_succ, pow_succ, ← mul_assoc _ ((2:ℤ)^t) 2,
      mul_assoc _ 2 (O x (t+1)), he]
    split <;> linarith only [old, hnow, hn, mul_nonneg (Int.natCast_nonneg t) hp.le, hp]

/-- A 64-step block with the given floor, endpoint cap and odd count
lies in one of the affine strips of the finite certificate. -/
theorem strip_64 (x : ℤ) (s : ℕ) (floor : ∀ i : Fin 64, (2:ℤ)^58 ≤ O x i.val)
    (cap : O x 64 ≤ 2^64) (count : visits 1 x 64 = s) :
    0 ≤ 2^64*O x 64-3^s*x ∧ 2^64*O x 64-3^s*x ≤ 1408*2^64 := by
  rw [← count]
  change 0 ≤ carry x 64 ∧ carry x 64 ≤ 1408*2^64
  have bound := carry_floor x (2^58) 64 (fun i hi => floor ⟨i,hi⟩) (by positivity)
  norm_num at bound cap
  exact ⟨(carry_bound x 64).1, by linarith only [bound, cap]⟩

/-- Knowing two earlier residues, their odd counts and the current
residue excludes every alternative current value in this class. -/
theorem unique_orbit_64 (x : ℤ)
    (cap : x ≤ 2^64) (cy : O x 64 ≤ 2^64) (cz : O (O x 64) 64 ≤ 2^64)
    (lo : ∀ i : Fin 64, (2:ℤ)^58 ≤ O x i.val)
    (hi : ∀ i : Fin 64, (2:ℤ)^58 ≤ O (O x 64) i.val)
    (n : visits 1 x 64 = 40) (m : visits 1 (O x 64) 64 = 41)
    (rx : x % 2^30 = 170298243) (ry : O x 64 % 2^30 = 984804295)
    (rz : O (O x 64) 64 % 2^30 = 1042741851) :
    x = 8780560539440286595 ∧ O x 64 = 5786989679856511943 ∧
      O (O x 64) 64 = 11442065482382244443 := by
  have hx : (2:ℤ)^58 ≤ x := lo ⟨0,by decide⟩
  exact address_64 _ _ _ ⟨le_trans (by positivity) hx,cap⟩
    (strip_64 _ _ lo cy n) (strip_64 _ _ hi cz m) rx ry rz

set_option maxRecDepth 4096 in
set_option maxHeartbeats 800000 in
/-- The example is realized on the ordinary positive scalar map. -/
theorem witness_64 :
    let x : ℤ := 8780560539440286595
    let y : ℤ := 5786989679856511943
    let z : ℤ := 11442065482382244443
    O x 64 = y ∧ O y 64 = z ∧ visits 1 x 64 = 40 ∧ visits 1 y 64 = 41 ∧
    x ≤ 2^64 ∧ y ≤ 2^64 ∧ z ≤ 2^64 ∧
    (∀ i : Fin 64, (2:ℤ)^58 ≤ O x i.val) ∧ (∀ i : Fin 64, (2:ℤ)^58 ≤ O y i.val) ∧
    x % 2^30 = 170298243 ∧ y % 2^30 = 984804295 ∧ z % 2^30 = 1042741851 := by
  decide +kernel

#print axioms short_vector_64
#print axioms address_64
#print axioms carry_floor
#print axioms unique_orbit_64
#print axioms witness_64

end ColoredCarry.ThreeWindows
