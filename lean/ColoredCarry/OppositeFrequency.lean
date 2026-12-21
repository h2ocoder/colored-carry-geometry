import ColoredCarry.OppositePoints

/-! Apply the opposite-point grid theorem to the actual cyclic sequence.
A frequency in the sum of opposite points must detect both shift directions
whenever their product does not divide the odd count. -/

namespace ColoredCarry.OppositePoints

open Finset

variable {b c g : ℕ}

private theorem three_fin {m : ℕ} (hm : 3 ≤ m) : Three (Fin m) := by
  intro i j
  suffices ∃ k : ℕ, k < m ∧ k ≠ i.val ∧ k ≠ j.val by
    obtain ⟨k,hk,hi,hj⟩ := this
    exact ⟨⟨k,hk⟩,fun e => hi (congrArg Fin.val e),fun e => hj (congrArg Fin.val e)⟩
  by_cases h : i.val ≠ 0 ∧ j.val ≠ 0
  · exact ⟨0,by omega,by omega⟩
  by_cases h₁ : i.val ≠ 1 ∧ j.val ≠ 1
  · exact ⟨1,by omega,by omega⟩
  exact ⟨2,by omega,by omega⟩


private def index (hb : 3 ≤ b) (hc : 3 ≤ c) (i : Fin b × Fin c) : Fin (b*c) :=
  ⟨(i.1.val*c + i.2.val*b) % (b*c), Nat.mod_lt _ (Nat.mul_pos (by omega) (by omega))⟩

private theorem index_injective (hb : 3 ≤ b) (hc : 3 ≤ c) (hbc : b.Coprime c) :
    Function.Injective (index hb hc) := by
  intro i j e
  have h : i.1.val*c + i.2.val*b ≡ j.1.val*c + j.2.val*b [MOD b*c] :=
    congrArg Fin.val e
  apply Prod.ext <;> apply Fin.ext
  · have h₂ : i.2.val*b ≡ j.2.val*b [MOD b] :=
      (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_left b i.2.val)).trans
        (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_left b j.2.val)).symm
    exact ((h₂.add_right_cancel (h.of_dvd (dvd_mul_right b c))).cancel_right_of_coprime
      hbc).eq_of_lt_of_lt i.1.isLt j.1.isLt
  · have h₁ : i.1.val*c ≡ j.1.val*c [MOD c] :=
      (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_left c i.1.val)).trans
        (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_left c j.1.val)).symm
    exact ((h₁.add_left_cancel (h.of_dvd (dvd_mul_left c b))).cancel_right_of_coprime
      hbc.symm).eq_of_lt_of_lt i.2.isLt j.2.isLt

noncomputable def offsets (hb : 3 ≤ b) (hc : 3 ≤ c) (hbc : b.Coprime c) :
    (Fin b × Fin c) ≃ Fin (b*c) :=
  Equiv.ofBijective (index hb hc)
    ((Fintype.bijective_iff_injective_and_card _).mpr
      ⟨index_injective hb hc hbc, by simp⟩)

def pair (x : ℕ → ℤ) (m t : ℕ) := x t + x (t+m)

private theorem pair_period {x : ℕ → ℤ} {m : ℕ}
    (hper : ∀ t, x (t+2*m) = x t) (i : ℕ) :
    pair x m (i+m) = pair x m i := by
  unfold pair
  rw [show i+m+m = i+2*m by omega, hper,add_comm]

private theorem mod_offset {x : ℕ → ℤ} {m : ℕ}
    (hper : ∀ t, x (t+2*(m*g)) = x t) (t k : ℕ) :
    pair x (m*g) (t + (k % m)*g) = pair x (m*g) (t+k*g) := by
  have h (v u : ℕ) : pair x (m*g) (u+v*(m*g)) = pair x (m*g) u := by
    induction v with
    | zero => simp
    | succ v ih => rw [Nat.succ_mul, ← Nat.add_assoc, pair_period hper, ih]
  have hh := h (k/m) (t+(k%m)*g)
  rw [← Nat.mul_assoc, Nat.mul_comm (k/m), Nat.add_assoc, ← Nat.add_mul,
      Nat.mod_add_div] at hh
  exact hh.symm

private theorem orbit_sum {x : ℕ → ℤ} {n : ℕ}
    (hper : ∀ t, x (t+n) = x t) (s : ℕ) :
    (∑ i ∈ range n, x (s+i) % 2) = ∑ i ∈ range n, x i % 2 := by
  have h := sum_range_add (fun i => x i % 2) s n
  rw [Nat.add_comm s n,sum_range_add] at h
  simp only [Nat.add_comm n,hper] at h
  omega

private theorem block_sum (f : ℕ → ℤ) (s m g : ℕ) :
    (∑ i : Fin m, ∑ t ∈ range g, f (s+t+i.val*g)) = ∑ i ∈ range (m*g), f (s+i) := by
  rw [Fin.sum_univ_eq_sum_range (fun i => ∑ t ∈ range g, f (s+t+i*g))]
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ, ih, Nat.succ_mul, sum_range_add]
    refine congrArg (_ + ·) (sum_congr rfl fun i _ => ?_)
    congr 1
    omega

private theorem total {x : ℕ → ℤ} {m : ℕ} (hper : ∀ t, x (t+2*(m*g)) = x t)
    (s : ℕ) :
    (∑ i : Fin m, ∑ t ∈ range g,
      (x (s+t+i.val*g) % 2 + x (s+t+i.val*g+m*g) % 2)) =
      ∑ t ∈ range (2*(m*g)), x t % 2 := by
  simp only [sum_add_distrib]
  rw [block_sum (fun u => x u % 2),block_sum (fun u => x (u+m*g) % 2),
    ← orbit_sum hper s]
  rw [show 2*(m*g) = m*g + m*g by omega, sum_range_add]
  congr 1
  apply sum_congr rfl
  intro i _
  rw [show s+i+m*g = s+(m*g+i) by omega]

private theorem separated {m : ℕ} {x : ℕ → ℤ}
    (hd : ∀ i j, i < j → j < i + 2*(m*g) → x i ≠ x j)
    (hg : 0 < g) (t : ℕ) {i j : Fin m} (h : i ≠ j) :
    x (t+i.val*g) ≠ x (t+j.val*g) ∧
    x (t+i.val*g) ≠ x (t+j.val*g+m*g) ∧
    x (t+i.val*g+m*g) ≠ x (t+j.val*g) ∧
    x (t+i.val*g+m*g) ≠ x (t+j.val*g+m*g) := by
  have hi := Nat.mul_lt_mul_of_pos_right i.isLt hg
  have hj := Nat.mul_lt_mul_of_pos_right j.isLt hg
  have hn : i.val*g ≠ j.val*g := fun he => h (Fin.ext (Nat.eq_of_mul_eq_mul_right hg he))
  have diff (a b : ℕ) (ne : a ≠ b) (ha : a < 2*(m*g)) (hb : b < 2*(m*g)) :
      x (t+a) ≠ x (t+b) := by
    rcases lt_or_gt_of_ne ne with h | h
    · exact hd _ _ (by omega) (by omega)
    · exact (hd _ _ (by omega) (by omega)).symm
  simp only [Nat.add_assoc]
  exact ⟨diff _ _ hn (by omega) (by omega), diff _ _ (by omega) (by omega) (by omega),
    diff _ _ (by omega) (by omega) (by omega), diff _ _ (by omega) (by omega) (by omega)⟩

/-- If the opposite sums separate additively on the two axes then their product
divides the full odd count. The two coprime sizes need only be at least three. -/
theorem count_divisible {x : ℕ → ℤ} {q : ℤ}
    (hb : 3 ≤ b) (hc : 3 ≤ c) (hbc : b.Coprime c) (hg : 0 < g)
    (hq : 0 < q) (ho : q % 2 = 1) (hx : ∀ t, 0 < x t)
    (hstep : ∀ t, x (t+1) = scalarStep q (x t))
    (hd : ∀ i j, i < j → j < i + 2*(b*c*g) → x i ≠ x j)
    (hper : ∀ t, x (t+2*(b*c*g)) = x t)
    (hadd : ∀ t, Additive (fun (i : Fin b) (j : Fin c) =>
      pair x (b*c*g) (t + (i.val*c+j.val*b)*g))) :
    (b : ℤ)*c ∣ ∑ t ∈ range (2*(b*c*g)), x t % 2 := by
  let E := offsets hb hc hbc
  have hm : 0 < b*c*g := Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) hg
  have heq (t : ℕ) (i : Fin b) (j : Fin c) :
      pair x (b*c*g) (t + (E (i,j)).val*g) =
        pair x (b*c*g) (t+(i.val*c+j.val*b)*g) :=
    mod_offset hper t _
  let G : Grid (Fin b) (Fin c) :=
    { q := q
      positive := hq
      odd := ho
      x := fun t i j => x (t + (E (i,j)).val*g)
      y := fun t i j => x (t + (E (i,j)).val*g+b*c*g)
      xpos := fun _ _ _ => hx _
      ypos := fun _ _ _ => hx _
      xstep := by
        intro t i j
        rw [show t+1+(E (i,j)).val*g = t+(E (i,j)).val*g+1 by omega, hstep]
      ystep := by
        intro t i j
        rw [show t+1+(E (i,j)).val*g+b*c*g = t+(E (i,j)).val*g+b*c*g+1 by omega, hstep]
      disjoint := by
        intro t i k j l h
        apply separated hd hg
        intro h'
        have eq := E.injective h'
        exact h.elim (fun e => e (congrArg Prod.fst eq)) (fun e => e (congrArg Prod.snd eq))
      add := by
        intro t
        change Additive (fun i j => pair x (b*c*g) (t+(E (i,j)).val*g))
        simp_rw [heq]
        exact hadd t }
  let i : Fin b := ⟨0,by omega⟩
  let j : Fin c := ⟨0,by omega⟩
  obtain ⟨s,hs⟩ := G.exists_split (three_fin hb) (three_fin hc) i j
    (hd (0+(E (i,j)).val*g) _ (by omega) (by omega))
  have end_split : G.Split (s+g) := by
    intro a d
    let u := (E (a,d)).val
    have hpos : 0 < b*c := Nat.mul_pos (by omega) (by omega)
    obtain ⟨⟨k,l⟩,hkl⟩ := E.surjective ⟨(u+1) % (b*c), Nat.mod_lt _ hpos⟩
    have hh := hs k l
    change pair x (b*c*g) (s+(E (k,l)).val*g) % 2 = 1 at hh
    rw [hkl] at hh
    change pair x (b*c*g) (s+((u+1) % (b*c))*g) % 2 = 1 at hh
    rw [mod_offset hper] at hh
    change pair x (b*c*g) (s+g+u*g) % 2 = 1
    rw [show s+g+u*g = s+(u+1)*g by rw [Nat.succ_mul]; omega]
    exact hh
  let _ : Nonempty (Fin b) := ⟨i⟩
  let _ : Nonempty (Fin c) := ⟨j⟩
  have hsum := G.divides (three_fin hb) (three_fin hc) hs end_split
  simp only [Fintype.card_fin] at hsum
  let F : Fin (b*c) → ℤ := fun u => ∑ t ∈ range g,
    (x (s+t+u.val*g) % 2 + x (s+t+u.val*g+b*c*g) % 2)
  have hval := E.sum_comp F
  rw [Fintype.sum_prod_type] at hval
  change (b : ℤ)*c ∣ ∑ i, ∑ j, F (E (i,j)) at hsum
  rw [hval] at hsum
  rwa [← total hper s]

/-- On an expansion by roots of unity, detect both directions within
the spectrum retained by adding the opposite points. -/
theorem sum_frequency {x : ℕ → ℤ} {q : ℤ}
    (hb : 3 ≤ b) (hc : 3 ≤ c) (hbc : b.Coprime c) (hg : 0 < g)
    (hq : 0 < q) (ho : q % 2 = 1) (hx : ∀ t, 0 < x t)
    (hstep : ∀ t, x (t+1) = scalarStep q (x t))
    (hd : ∀ i j, i < j → j < i + 2*(b*c*g) → x i ≠ x j)
    (hper : ∀ t, x (t+2*(b*c*g)) = x t)
    (hs : ¬ ((b : ℤ)*c ∣ ∑ t ∈ range (2*(b*c*g)), x t % 2))
    {ι K : Type*} [Fintype ι] [Field K] [CharZero K] (a u : ι → K)
    (hexp : ∀ t, (x t : K) = ∑ v, a v * u v ^ t)
    (hr : ∀ v, u v ^ (2*(b*c*g)) = 1) :
    ∃ v, a v ≠ 0 ∧ u v ^ (b*c*g) = 1 ∧ u v ^ (c*g) ≠ 1 ∧ u v ^ (b*g) ≠ 1 := by
  have he (t i j : ℕ) :
      (pair x (b*c*g) (t+(i*c+j*b)*g) : K) =
        ∑ v, a v * u v ^ t * (1 + u v ^ (b*c*g)) *
          (u v ^ (c*g))^i * (u v ^ (b*g))^j := by
    simp only [pair, Int.cast_add, hexp, ← sum_add_distrib]
    apply sum_congr rfl
    intro v _
    rw [Nat.add_mul, Nat.mul_assoc i, Nat.mul_assoc j]
    simp only [pow_add,pow_mul']
    ring
  by_contra! h
  apply hs
  apply count_divisible hb hc hbc hg hq ho hx hstep hd hper
  intro t i k j l
  apply Int.cast_injective (α := K)
  simp only [Int.cast_add, he, ← sum_add_distrib]
  apply sum_congr rfl
  intro v _
  by_cases hz : a v = 0
  · simp [hz]
  by_cases hu : u v ^ (b*c*g) = 1
  · by_cases hp : u v ^ (c*g) = 1
    · simp [hp,add_comm]
    · simp [h v hz hu hp]
  have hzero : (1+u v ^ (b*c*g))*(u v ^ (b*c*g)-1) = 0 := by
    calc
      _ = (u v ^ (b*c*g))^2-1 := by ring
      _ = 0 := by rw [← pow_mul',hr,sub_self]
  simp [(mul_eq_zero.mp hzero).resolve_right (sub_ne_zero.mpr hu)]

#print axioms count_divisible
#print axioms sum_frequency
end ColoredCarry.OppositePoints
