import ColoredCarry.PrimeCuts

/-! A finite connection between actual shell crossings and modular observations.
Here h is the lower edge of [h,3h), for instance h = 3^k. The spacing
bound uses a floor on the inputs strictly after the first observation,
including the second observation. No logarithms or limiting hypotheses. -/

namespace ColoredCarry.ShellCrossing

local notation "T" => scalarStep 1
local notation "O" => scalarOrbit 1
local notation "Z" => PrimeCuts.gap 1

def crosses (h x : ℤ) : Prop := T x < h ∨ 3*h ≤ T x

/-- For integral x, the extra one in the odd step does not shift the
threshold. The bit which stays in this shell is the low-side indicator. -/
theorem crosses_iff (h x : ℤ) (hx : h ≤ x ∧ x < 3*h) :
    crosses h x ↔ x%2 ≠ (if x < 2*h then 1 else 0) := by
  unfold crosses scalarStep
  split_ifs <;> omega

/-- An alternative input agrees on the side of its own shell and on
both residues, yet disagrees on whether the step crosses a boundary. -/
def ambiguous (m x : ℤ) : Prop :=
  ∃ h k y : ℤ, (h ≤ x ∧ x < 3*h) ∧ (k ≤ y ∧ y < 3*k) ∧
    (x < 2*h ↔ y < 2*k) ∧ m ∣ x-y ∧ m ∣ T x - T y ∧
    ¬ (crosses h x ↔ crosses k y)

theorem ambiguous_dvd (m x : ℤ) (ha : ambiguous m x) : m ∣ Z x := by
  obtain ⟨h,k,y,hx,hy,hs,h0,h1,hd⟩ := ha
  refine PrimeCuts.hidden 1 x y m (by decide) ?_ h0 h1
  intro he
  apply hd
  rw [crosses_iff _ _ hx,crosses_iff _ _ hy,he]
  by_cases hl : x < 2*h
  · simp [hl,hs.mp hl]
  · have hr : ¬ y < 2*k := fun hy' => hl (hs.mpr hy')
    simp [hl,hr]

/-- The gap affine carry satisfies a bound using only the final gap
and a common lower bound. There is no upper bound on intervening gaps. -/
theorem gap_carry (x L : ℤ) (d : ℕ)
    (hf : ∀ i : ℕ, 0 < i → i ≤ d → L ≤ Z (O x i)) :
    ∃ a c : ℤ, 2^d * Z (O x d) = a * Z x + c ∧
      0 ≤ c ∧ (0 < d → 0 < c) ∧ 2*c*L ≤ (d:ℤ)*2^d * Z (O x d) := by
  induction d with
  | zero => exact ⟨1,0,by simp [scalarOrbit]⟩
  | succ d ih =>
    obtain ⟨a,c,he,hc,_,hb⟩ := ih (fun i hi hil => hf i hi (by omega))
    let b : ℤ := if O x d % 2 = 0 then 1 else 3
    have hn : 0 ≤ b := by unfold b; split <;> omega
    have hstep : 2 * Z (O x (d+1)) = b * Z (O x d) + 1 :=
      PrimeCuts.gap_step 1 (O x d) (by decide)
    have hp : (0:ℤ) < 2^d := by positivity
    have hv : 0 < b*c + 2^d := add_pos_of_nonneg_of_pos (mul_nonneg hn hc) hp
    refine ⟨b*a,b*c+2^d,?_,hv.le,fun _ => hv,?_⟩
    · rw [pow_succ,mul_assoc,hstep,mul_add,mul_left_comm,he]
      ring
    · have hz : b * Z (O x d) ≤ 2 * Z (O x (d+1)) := by omega
      have h1 := mul_le_mul_of_nonneg_left hb hn
      have h2 := mul_le_mul_of_nonneg_left hz
        (show (0:ℤ) ≤ (d:ℤ)*2^d by positivity)
      have h3 := mul_le_mul_of_nonneg_left (hf (d+1) (by omega) (by omega))
        (show (0:ℤ) ≤ 2^(d+1) by positivity)
      push_cast
      calc
        2*(b*c+2^d)*L = b*(2*c*L) + 2^(d+1)*L := by rw [pow_succ]; ring
        _ ≤ b*((d:ℤ)*2^d * Z (O x d)) + 2^(d+1)*Z (O x (d+1)) :=
          add_le_add h1 h3
        _ = ((d:ℤ)*2^d)*(b*Z (O x d)) + 2^(d+1)*Z (O x (d+1)) := by ring
        _ ≤ ((d:ℤ)*2^d)*(2*Z (O x (d+1))) + 2^(d+1)*Z (O x (d+1)) :=
          add_le_add h2 le_rfl
        _ = ((d:ℤ)+1)*2^(d+1)*Z (O x (d+1)) := by rw [pow_succ]; ring

/-- At a return to the floor, the right side after cancellation yields
2m ≤ d 2^d. Even when only the final height is comparable with the floor
the bound grows at the dyadic rate up to a linear factor. -/
theorem common_gap (m x L : ℤ) (d : ℕ) (hd : 0 < d) (hL : 0 ≤ L)
    (hf : ∀ i : ℕ, 0 < i → i ≤ d → L ≤ Z (O x i))
    (h0 : m ∣ Z x) (h1 : m ∣ Z (O x d)) :
    2*m*L ≤ (d:ℤ)*2^d * Z (O x d) := by
  obtain ⟨a,c,he,_,hc,hb⟩ := gap_carry x L d hf
  have hmc : m ∣ c := by
    rw [show c = 2^d * Z (O x d) - a * Z x by omega]
    exact dvd_sub (dvd_mul_of_dvd_right h1 _) (dvd_mul_of_dvd_right h0 _)
  have hm := Int.le_of_dvd (hc hd) hmc
  exact le_trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hm (by decide : (0:ℤ) ≤ 2)) hL) hb

theorem ambiguous_spacing (m x L : ℤ) (d : ℕ) (hd : 0 < d) (hL : 0 ≤ L)
    (hf : ∀ i : ℕ, 0 < i → i ≤ d → L ≤ O x i)
    (h0 : ambiguous m x) (h1 : ambiguous m (O x d)) :
    2*m*(2*L+1) ≤ (d:ℤ)*2^d * (2*O x d+1) := by
  refine common_gap m x (2*L+1) d hd (by omega) ?_
    (ambiguous_dvd _ _ h0) (ambiguous_dvd _ _ h1)
  intro i hi hil
  have := hf i hi hil
  unfold PrimeCuts.gap
  omega

end ColoredCarry.ShellCrossing
