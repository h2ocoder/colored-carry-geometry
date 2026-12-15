import ColoredCarry.PairedWindows

/-! Odd-modulus observations of the shortened scalar map. The gap between
the doubled branch outputs itself has a positive carry on every step.
A product estimate bounds how often coprime cuts can be reused. -/

namespace ColoredCarry.PrimeCuts
open Finset

def gap (q x : ℤ) := 2*x+q

/-- Working with doubled outputs avoids dividing in the residue ring. -/
theorem same_outputs (q x m : ℤ) :
    (3*x+q)%m = x%m ↔ m ∣ gap q x := by
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, ← Int.dvd_iff_emod_eq_zero]
  rw [show 3*x+q-x = gap q x by unfold gap; ring]

theorem gap_step (q x : ℤ) (hq : q%2 = 1) :
    2 * gap q (scalarStep q x) =
      (if x%2 = 0 then 1 else 3) * gap q x + q := by
  unfold gap scalarStep
  split <;> omega

/-- A parity disagreement invisible at both ends requires a blind cut. -/
theorem hidden (q x y m : ℤ) (hq : q%2 = 1) (h : x%2 ≠ y%2)
    (h0 : m ∣ x-y) (h1 : m ∣ scalarStep q x - scalarStep q y) :
    m ∣ gap q x := by
  have hd := dvd_mul_of_dvd_right h1 (2:ℤ)
  by_cases hx : x%2=0
  · have he : gap q x = 3*(x-y) - 2*(scalarStep q x - scalarStep q y) := by
      unfold gap scalarStep
      split_ifs <;> omega
    rw [he]
    exact dvd_sub (dvd_mul_of_dvd_right h0 _) hd
  · have he : gap q x = 2*(scalarStep q x - scalarStep q y) - (x-y) := by
      unfold gap scalarStep
      split_ifs <;> omega
    rw [he]
    exact dvd_sub hd h0

/-- The multiplier may depend on the word. The additive part is always
positive after at least one step, including a run of halvings. -/
theorem affine (q x : ℤ) (hq : q%2 = 1) (t : ℕ) :
    ∃ a c : ℤ, 2^t * gap q (scalarOrbit q x t) = a * gap q x + q*c ∧
      0 ≤ c ∧ (0 < t → 0 < c) ∧ c+2^t ≤ 3^t := by
  induction t with
  | zero => exact ⟨1,0,by simp [scalarOrbit]⟩
  | succ t ih =>
    obtain ⟨a,c,he,hc,_,hu⟩ := ih
    let b : ℤ := if scalarOrbit q x t % 2 = 0 then 1 else 3
    have hb : b=1 ∨ b=3 := by unfold b; split <;> simp
    have h2 : (0:ℤ) < 2^t := by positivity
    refine ⟨b*a,b*c+2^t,?_,?_,?_,?_⟩
    · rw [scalarOrbit,pow_succ,mul_assoc,gap_step _ _ hq]
      change 2^t * (b * gap q (scalarOrbit q x t) + q) = _
      rw [mul_add,mul_left_comm,he]
      ring
    · rcases hb with e|e <;> rw [e] <;> omega
    · rcases hb with e|e <;> rw [e] <;> omega
    · rw [pow_succ,pow_succ]
      rcases hb with e|e <;> rw [e] <;> omega

def mark (q x : ℤ) (i : ℕ) := (gap q (scalarOrbit q x i)).natAbs

theorem common_bound (q x : ℤ) (hq : q%2=1) (hp : 0 < q)
    (i j m : ℕ) (hij : i < j)
    (hi : m ∣ mark q x i) (hj : m ∣ mark q x j) :
    m ≤ q.toNat * (3^(j-i)-2^(j-i)) := by
  have shift (k : ℕ) : scalarOrbit q (scalarOrbit q x i) k = scalarOrbit q x (i+k) := by
    induction k with
    | zero => rfl
    | succ k ih => rw [scalarOrbit,ih]; rfl
  obtain ⟨a,c,he,_,hc,hu⟩ := affine q (scalarOrbit q x i) hq (j-i)
  rw [shift, Nat.add_sub_of_le hij.le] at he
  have hi' : (m:ℤ) ∣ gap q (scalarOrbit q x i) := Int.natCast_dvd.mpr hi
  have hj' : (m:ℤ) ∣ gap q (scalarOrbit q x j) := Int.natCast_dvd.mpr hj
  have hd : (m:ℤ) ∣ q*c := by
    rw [eq_sub_of_add_eq' he.symm]
    exact dvd_sub (dvd_mul_of_dvd_right hj' _) (dvd_mul_of_dvd_right hi' _)
  have hc' := hc (by omega)
  have h := Int.le_of_dvd (mul_pos hp hc') hd
  have e : c.toNat+2^(j-i) ≤ (3:ℕ)^(j-i) := by
    apply Int.ofNat_le.mp
    simpa [Int.toNat_of_nonneg hc'.le] using hu
  have h' : m ≤ q.toNat*c.toNat := by
    apply Int.ofNat_le.mp
    simpa [Int.toNat_of_nonneg hp.le, Int.toNat_of_nonneg hc'.le] using h
  exact h'.trans (Nat.mul_le_mul_left _ (by omega))

/-- Combining coprime moduli is valid only for distinct factors. -/
theorem joint_dvd (s : Finset ℕ) (n : ℕ)
    (hc : ∀ a ∈ s, ∀ b ∈ s, a ≠ b → a.Coprime b)
    (hd : ∀ a ∈ s, a ∣ n) : (∏ a ∈ s, a) ∣ n := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [prod_insert ha]
    have H : ∀ b ∈ s, a.Coprime b := by
      intro b hb
      exact hc a (mem_insert_self _ _) b (mem_insert_of_mem hb) (by
        intro h; subst b; contradiction)
    have aux (t : Finset ℕ) (ht : ∀ b ∈ t, a.Coprime b) : a.Coprime (∏ b ∈ t, b) := by
      induction t using Finset.induction_on with
      | empty => exact Nat.coprime_one_right _
      | @insert b t hb iht =>
        rw [prod_insert hb]
        exact (ht b (mem_insert_self _ _)).mul_right
          (iht (fun c h => ht c (mem_insert_of_mem h)))
    apply (aux s H).mul_dvd_of_dvd_of_dvd (hd a (mem_insert_self _ _))
    exact ih (fun b h c h' => hc b (mem_insert_of_mem h) c (mem_insert_of_mem h'))
      (fun b h => hd b (mem_insert_of_mem h))

def hit (z : ℕ → ℕ) (p i : ℕ) : ℕ := if p ∣ z i then 1 else 0

def hits (z : ℕ → ℕ) (p n : ℕ) := ∑ i ∈ range n, hit z p i

/-- A first occurrence is free. Each later occurrence has an earlier
partner, so the total is at most one plus the number of pairs. -/
theorem charge (z : ℕ → ℕ) (p n : ℕ) :
    hits z p n ≤ 1 + ∑ j ∈ range n, ∑ i ∈ range j, hit z p i * hit z p j := by
  induction n with
  | zero => simp [hits]
  | succ n ih =>
    rw [show hits z p (n+1) = hits z p n + hit z p n by
      simp only [hits,sum_range_succ],sum_range_succ,← sum_mul]
    change hits z p n + hit z p n ≤ 1 + (_ + hits z p n * hit z p n)
    by_cases e : hit z p n = 0
    · rw [e,mul_zero]; omega
    have e' : hit z p n = 1 := by
      by_cases h : p ∣ z n <;> simp [hit,h] at e ⊢
    rw [e',mul_one]; omega

theorem charge_prod (z : ℕ → ℕ) (s : Finset ℕ) (n : ℕ) (hp : ∀ p ∈ s, 0 < p) :
    (∏ p ∈ s, p ^ hits z p n) ≤ (∏ p ∈ s, p) *
      ∏ j ∈ range n, ∏ i ∈ range j, ∏ p ∈ s, p ^ (hit z p i * hit z p j) := by
  have one (p : ℕ) (h : p ∈ s) : p ^ hits z p n ≤ p *
      ∏ j ∈ range n, ∏ i ∈ range j, p ^ (hit z p i * hit z p j) := by
    simp only [prod_pow_eq_pow_sum, ← pow_succ']
    exact Nat.pow_le_pow_right (hp p h) (by rw [Nat.add_comm]; exact charge z p n)
  have h := prod_le_prod one
  rw [prod_mul_distrib,prod_comm (s := s) (t := range n)] at h
  exact h.trans (le_of_eq (congrArg (_ * ·) (prod_congr rfl (fun j _ => prod_comm))))

/-- Weighted reuse over a whole trajectory. Taking logs makes the
prime weights additive. This also works for pairwise coprime composites. -/
theorem budget (q x : ℤ) (hq : q%2=1) (hpos : 0 < q) (s : Finset ℕ) (n : ℕ)
    (hp : ∀ p ∈ s, 0 < p) (hc : ∀ a ∈ s, ∀ b ∈ s, a ≠ b → a.Coprime b) :
    (∏ p ∈ s, p ^ hits (mark q x) p n) ≤ (∏ p ∈ s, p) *
      ∏ j ∈ range n, ∏ i ∈ range j, q.toNat * (3^(j-i)-2^(j-i)) := by
  apply (charge_prod _ _ _ hp).trans
  apply Nat.mul_le_mul_left
  apply prod_le_prod
  intro j _
  apply prod_le_prod
  intro i hi
  let z := mark q x
  let t := s.filter fun a => a ∣ z i ∧ a ∣ z j
  have hc' := fun a (h : a ∈ t) b (h' : b ∈ t) =>
    hc a (mem_filter.mp h).1 b (mem_filter.mp h').1
  have hi' := joint_dvd t (z i) hc' (fun _ ha => (mem_filter.mp ha).2.1)
  have hj' := joint_dvd t (z j) hc' (fun _ ha => (mem_filter.mp ha).2.2)
  apply le_trans _ (common_bound q x hq hpos i j _ (mem_range.mp hi) hi' hj')
  unfold t
  rw [prod_filter]
  apply prod_le_prod
  intro p _
  by_cases h1 : p ∣ mark q x i <;> by_cases h2 : p ∣ mark q x j <;>
    simp [hit,z,h1,h2]

end ColoredCarry.PrimeCuts
