import ColoredCarry.Sparsity

/-! Finite coding on one orbit. Distinct states pay for the bits of a
predictor's initial history. Each later position has one binary split,
even if several earlier bits are used to predict it. -/

namespace ColoredCarry.Overlap
open Finset

/-- Integer AM-GM by balancing one large entry against one small one. -/
theorem prod_cap (s : Finset ℕ) (f : ℕ → ℕ) (b : ℕ)
    (h : ∑ t ∈ s, f t ≤ #s * b) : ∏ t ∈ s, f t ≤ b^#s := by
  induction s using Finset.strongInductionOn generalizing f with
  | _ s ih =>
    by_cases hall : ∀ t ∈ s, f t ≤ b
    · simpa using (prod_le_prod hall)
    push Not at hall
    obtain ⟨x,hx,hbig⟩ := hall
    obtain ⟨y,hy,hsmall⟩ := exists_le_of_sum_le (g := fun _ => b)
      ⟨x,hx⟩ (by simpa using h)
    have hy' : y ∈ s.erase x := mem_erase.mpr ⟨by intro e; subst y; omega,hy⟩
    let g := fun t => if t=y then f x+f y-b else f t
    have he : ∀ t ∈ (s.erase x).erase y, g t = f t := by
      intro t ht
      exact ite_eq_right (mem_erase.mp ht).1
    have hg : g y = f x+f y-b := ite_eq_left rfl
    have hs : ∑ t ∈ s.erase x, g t ≤ #(s.erase x)*b := by
      rw [← add_sum_erase _ _ hy', hg, sum_congr rfl he]
      rw [← add_sum_erase _ _ hx, ← add_sum_erase _ _ hy',
          ← card_erase_add_one hx, Nat.add_mul, one_mul] at h
      change f x + (f y + ((s.erase x).erase y).sum f) ≤ #(s.erase x)*b+b at h
      omega
    have hm : f x*f y ≤ b*g y := by
      have ht : g y+b = f x+f y := by omega
      have he' := Nat.mul_le_mul_left (f x-b) hsmall
      rw [Nat.sub_mul,Nat.sub_mul] at he'
      have eq := congrArg (b * ·) ht
      rw [Nat.mul_add,Nat.mul_add b (f x),Nat.mul_comm b (f x)] at eq
      have := Nat.mul_le_mul_right b hbig.le
      omega
    calc
      ∏ t ∈ s, f t = f x*f y * ∏ t ∈ (s.erase x).erase y, f t := by
        rw [mul_assoc,mul_prod_erase _ _ hy',mul_prod_erase _ _ hx]
      _ ≤ b * ∏ t ∈ s.erase x, g t := by
        rw [← mul_prod_erase _ _ hy',prod_congr rfl he,← mul_assoc]
        exact Nat.mul_le_mul_right _ hm
      _ ≤ b * b^#(s.erase x) := Nat.mul_le_mul_left _ (ih _ (erase_ssubset hx) g hs)
      _ = b^#s := by rw [← pow_succ',card_erase_add_one hx]

/-- Bound the mass of distinct words for a causal binary predictor.
The two integer weights may vary with depth. -/
theorem tree (z pred : ℕ → ℕ → ℤ) (a b : ℕ → ℕ)
    (causal : ∀ t u k, (∀ i < k, z t i = z u i) → pred t k = pred u k)
    (binary : ∀ t u k, pred t k = pred u k →
      (z t k = pred t k ↔ z u k = pred u k) → z t k = z u k)
    (n k : ℕ) (s : Finset ℕ)
    (past : ∀ t ∈ s, ∀ u ∈ s, ∀ i < k, z t i = z u i)
    (sep : ∀ t ∈ s, ∀ u ∈ s, (∀ i < k+n, z t i = z u i) → t = u) :
    (∑ t ∈ s, ∏ i ∈ range n,
      if z t (k+i) = pred t (k+i) then a (k+i) else b (k+i)) ≤
      ∏ i ∈ range n, (a (k+i) + b (k+i)) := by
  induction n generalizing k s with
  | zero =>
    simpa using ((card_le_one (s := s)).mpr fun t ht u hu =>
      sep t ht u hu (past t ht u hu))
  | succ n ih =>
    let p := fun t => z t k = pred t k
    let w := fun t => ∏ i ∈ range n,
      if z t (k+1+i) = pred t (k+1+i) then a (k+1+i) else b (k+1+i)
    let W := ∏ i ∈ range n, (a (k+1+i) + b (k+1+i))
    have child (r : ℕ → Prop) [DecidablePred r]
        (hr : ∀ t u, r t → r u → (p t ↔ p u)) :
        ∑ t ∈ s.filter r, w t ≤ W := by
      apply ih (k+1)
      · intro t ht u hu i hi
        obtain ⟨ht,h1⟩ := mem_filter.mp ht
        obtain ⟨hu,h2⟩ := mem_filter.mp hu
        by_cases e : i=k
        · subst i
          exact binary t u k (causal t u k (past t ht u hu)) (hr t u h1 h2)
        exact past t ht u hu i (by omega)
      · intro t ht u hu he
        exact sep t (mem_filter.mp ht).1 u (mem_filter.mp hu).1
          (fun i hi => he i (by omega))
    simp only [prod_range_succ', Nat.add_zero, ← Nat.add_assoc, Nat.add_right_comm k _ 1]
    change (∑ t ∈ s, w t * (if p t then a k else b k)) ≤ W * (a k + b k)
    rw [← sum_filter_add_sum_filter_not s p, mul_add]
    apply Nat.add_le_add
    · apply le_trans _ (Nat.mul_le_mul_right (a k) (child p (by grind)))
      rw [sum_mul]
      exact sum_le_sum fun t ht => le_of_eq (by rw [ite_eq_left (mem_filter.mp ht).2])
    · apply le_trans _ (Nat.mul_le_mul_right (b k) (child (fun t => ¬p t) (by grind)))
      rw [sum_mul]
      exact sum_le_sum fun t ht => le_of_eq (by rw [ite_eq_right (mem_filter.mp ht).2])

/-- Equal words from two distinct positions in a positive box are impossible. -/
theorem box_separates (q x : ℤ) (hq : q%2 = 1) (J t u : ℕ)
    (ht : 1 ≤ scalarOrbit q x t ∧ scalarOrbit q x t ≤ 2^J)
    (hu : 1 ≤ scalarOrbit q x u ∧ scalarOrbit q x u ≤ 2^J)
    (he : ∀ i < J, scalarOrbit q x (t+i)%2 = scalarOrbit q x (u+i)%2) :
    scalarOrbit q x t = scalarOrbit q x u := by
  have shift (v i : ℕ) : scalarOrbit q (scalarOrbit q x v) i = scalarOrbit q x (v+i) := by
    induction i with
    | zero => rfl
    | succ i ih => rw [scalarOrbit,ih]; rfl
  have hd := scalar_parity_prefix_dvd q hq J (scalarOrbit q x t)
    (scalarOrbit q x u) (by simpa only [shift] using he)
  exact sub_eq_zero.mp (Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd (by omega))

def score (z : ℕ → ℤ) (d a b i : ℕ) : ℕ :=
  if z i%2 = z (i+d)%2 then a else b

/-- Kraft bound for possibly overlapping words. The first d bits are paid
in full. No separation of the selected starting times is required. -/
theorem lag_mass (q x : ℤ) (hq : q%2 = 1) (s : Finset ℕ) (a b d L : ℕ) (hd : 0 < d)
    (hb : ∀ t ∈ s, 1 ≤ scalarOrbit q x t ∧ scalarOrbit q x t ≤ 2^(d+L))
    (hi : Set.InjOn (scalarOrbit q x) ↑s) :
    (∑ t ∈ s, ∏ i ∈ range L, score (scalarOrbit q x) d a b (t+i)) ≤
      2^d * (a+b)^L := by
  let z := fun t i => scalarOrbit q x (t+i)%2
  let pred := fun t k => if k < d then 0 else z t (k-d)
  let A := fun i => if i < d then 1 else a
  let B := fun i => if i < d then 1 else b
  have h := tree z pred A B (by
    intro t u k h
    unfold pred
    split
    · rfl
    · exact h _ (by omega)) (by
    intro t u k e h
    unfold pred z at *
    split at e <;> split_ifs at h <;> omega) (d+L) 0 s (by intros; omega)
      (fun t ht u hu he => hi ht hu
        (box_separates q x hq (d+L) t u (hb t ht) (hb u hu)
          (fun i hi => he i (by omega))))
  have hp (t : ℕ) : (∏ i ∈ range d, if z t i = pred t i then A i else B i) = 1 := by
    apply prod_eq_one
    intro i hi
    simp [A,B,mem_range.mp hi]
  have hq' : (∏ i ∈ range d, (A i+B i)) = 2^d := by
    rw [prod_eq_pow_card (b := 2),card_range]
    intro i hi
    simp [A,B,mem_range.mp hi]
  simp only [Nat.zero_add,prod_range_add,hp,one_mul,hq'] at h
  simpa [pred,z,A,B,score,Nat.add_assoc, Nat.add_comm d, eq_comm] using h

/-- Every absolute comparison is charged at most L times. -/
theorem charge (f : ℕ → ℕ) (s : Finset ℕ) (L N : ℕ)
    (hs : ∀ t ∈ s, t+L ≤ N) :
    (∑ t ∈ s, ∑ i ∈ range L, f (t+i)) ≤ L * ∑ j ∈ range N, f j := by
  rw [sum_comm]
  suffices h : ∀ i ∈ range L, ∑ t ∈ s, f (t+i) ≤ ∑ j ∈ range N, f j by
    simpa using sum_le_sum h
  intro i hi
  rw [← sum_image (g := fun t => t+i) (by intro t ht u hu e; exact Nat.add_right_cancel e)]
  apply sum_le_sum_of_subset
  intro j hj
  obtain ⟨t,ht,rfl⟩ := mem_image.mp hj
  exact mem_range.mpr (by have := hs t ht; have := mem_range.mp hi; omega)

/-- Multiplicative version. Each omitted score is bounded by its
normalizing denominator. -/
theorem prod_charge (f : ℕ → ℕ) (s : Finset ℕ) (L N D : ℕ)
    (hs : ∀ t ∈ s, t+L ≤ N) (hf : ∀ j, f j ≤ D) :
    (∏ j ∈ range N, f j)^L ≤
      (∏ t ∈ s, ∏ i ∈ range L, f (t+i)) * (D^(N-#s))^L := by
  have row (i : ℕ) (hi : i ∈ range L) :
      (∏ j ∈ range N, f j) ≤ (∏ t ∈ s, f (t+i)) * D^(N-#s) := by
    let u := fun t => t+i
    have hin : Set.InjOn u ↑s := fun _ _ _ _ e => Nat.add_right_cancel e
    have hsub : s.image u ⊆ range N := by
      intro j hj
      obtain ⟨t,ht,rfl⟩ := mem_image.mp hj
      exact mem_range.mpr (by unfold u; have := hs t ht; have := mem_range.mp hi; omega)
    rw [← prod_sdiff hsub, mul_comm,prod_image hin]
    apply Nat.mul_le_mul_left
    have h := prod_le_prod (s := range N \ s.image u) (fun j _ => hf j)
    rwa [prod_const,card_sdiff_of_subset hsub,card_range,card_image_of_injOn hin] at h
  simpa only [prod_mul_distrib,prod_const,card_range,prod_comm (s := range L) (t := s)]
    using prod_le_prod row

/-- A global integer inequality with each lag comparison used once after
taking the L-th root. The selected times can be arbitrary box visits. -/
theorem overlap_bound (q x : ℤ) (hq : q%2 = 1) (s : Finset ℕ)
    (a b d L N : ℕ) (hd : 0 < d) (hs : ∀ t ∈ s, t+L ≤ N) (hN : #s ≤ N)
    (hb : ∀ t ∈ s, 1 ≤ scalarOrbit q x t ∧ scalarOrbit q x t ≤ 2^(d+L))
    (hi : Set.InjOn (scalarOrbit q x) ↑s) :
    #s^#s * (∏ j ∈ range N, score (scalarOrbit q x) d a b j)^L ≤
      (2^d)^#s * ((a+b)^N)^L := by
  let f := score (scalarOrbit q x) d a b
  let w := fun t => ∏ i ∈ range L, f (t+i)
  have h : ∑ t ∈ s, #s * w t ≤ #s * (2^d * (a+b)^L) := by
    rw [← mul_sum]
    exact Nat.mul_le_mul_left _ (lag_mass q x hq s a b d L hd hb hi)
  have p := prod_cap s _ _ h
  rw [prod_mul_distrib, prod_const, mul_pow] at p
  have r := prod_charge f s L N (a+b) hs (by intro j; unfold f score; split <;> omega)
  calc
    _ ≤ #s^#s * ((∏ t ∈ s, w t) * ((a+b)^(N-#s))^L) := Nat.mul_le_mul_left _ r
    _ ≤ ((2^d)^#s * ((a+b)^L)^#s) * ((a+b)^(N-#s))^L := by
      rw [← mul_assoc]
      exact Nat.mul_le_mul_right _ p
    _ = _ := by
      rw [mul_assoc,← pow_mul (a+b) L, Nat.mul_comm L, pow_mul (a+b) (#s),
        ← mul_pow, ← pow_add, Nat.add_sub_of_le hN]

end ColoredCarry.Overlap
