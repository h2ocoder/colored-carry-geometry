import ColoredCarry.CubeParity

/-! Opposite-point sums on a grid. We assume the rectangle equations for
the sums of two trajectories per cell. The cells need to be disjoint.
All cells then split into opposite parities simultaneously. Between
two split times, the total odd count in a cell is independent of the
cell. We do not assume a parity mask or equal counts on intermediate steps. -/

namespace ColoredCarry.OppositePoints
open Finset

variable {B C : Type}

def Three (I : Type) : Prop := ∀ i j : I, ∃ k, k ≠ i ∧ k ≠ j

def Additive (f : B → C → ℤ) : Prop :=
  ∀ i k j l, f i j + f k l = f i l + f k j

structure Grid (B C : Type) where
  q : ℤ
  positive : 0 < q
  odd : q % 2 = 1
  x : ℕ → B → C → ℤ
  y : ℕ → B → C → ℤ
  xpos : ∀ t i j, 0 < x t i j
  ypos : ∀ t i j, 0 < y t i j
  xstep : ∀ t i j, x (t+1) i j = scalarStep q (x t i j)
  ystep : ∀ t i j, y (t+1) i j = scalarStep q (y t i j)
  disjoint : ∀ t i k j l, i ≠ k ∨ j ≠ l →
    x t i j ≠ x t k l ∧ x t i j ≠ y t k l ∧
    y t i j ≠ x t k l ∧ y t i j ≠ y t k l
  add : ∀ t, Additive (fun i j => x t i j + y t i j)

namespace Grid

variable (G : Grid B C)

def P (t : ℕ) (i : B) (j : C) := G.x t i j + G.y t i j
def h (t : ℕ) (i : B) (j : C) := G.x t i j % 2 + G.y t i j % 2
def Split (t : ℕ) : Prop := ∀ i j, G.P t i j % 2 = 1
def Common (t : ℕ) : Prop := ∀ i j, G.P t i j % 2 = 0
def Flat (t : ℕ) : Prop := ∀ i j l, G.P t i j = G.P t i l

def transpose : Grid C B where
  q := G.q
  positive := G.positive
  odd := G.odd
  x t j i := G.x t i j
  y t j i := G.y t i j
  xpos t j i := G.xpos t i j
  ypos t j i := G.ypos t i j
  xstep t j i := G.xstep t i j
  ystep t j i := G.ystep t i j
  disjoint t j l i k he := G.disjoint t i k j l he.symm
  add t j l i k := (G.add t i k j l).trans (add_comm _ _)

theorem addP (t : ℕ) : Additive (G.P t) := G.add t

private theorem diagonals (t : ℕ) {i k : B} {j l : C}
    (hi : i ≠ k) (hj : j ≠ l) :
    G.h t i j + G.h t k l = G.h t i l + G.h t k j ∧
    2 ∣ G.h t i j + G.h t k l := by
  let a : Fin 4 → ℤ := ![G.x t i j, G.y t i j, G.x t k l, G.y t k l]
  let b : Fin 4 → ℤ := ![G.x t i l, G.y t i l, G.x t k j, G.y t k j]
  have ha (u : Fin 4) : 0 < a u := by
    fin_cases u <;> first | exact G.xpos _ _ _ | exact G.ypos _ _ _
  have hb (u : Fin 4) : 0 < b u := by
    fin_cases u <;> first | exact G.xpos _ _ _ | exact G.ypos _ _ _
  have hd (u v : Fin 4) : a u ≠ b v := by
    obtain ⟨h₁,h₂,h₃,h₄⟩ := G.disjoint t i i j l (.inr hj)
    obtain ⟨h₅,h₆,h₇,h₈⟩ := G.disjoint t i k j j (.inl hi)
    obtain ⟨h₉,h₁₀,h₁₁,h₁₂⟩ := G.disjoint t k i l l (.inl hi.symm)
    obtain ⟨h₁₃,h₁₄,h₁₅,h₁₆⟩ := G.disjoint t k k l j (.inr hj.symm)
    fin_cases u <;> fin_cases v <;> simp [a,b] <;> assumption
  have h0 : ∑ u, a u = ∑ u, b u := by
    simpa [Fin.sum_univ_four, a, b, add_assoc] using G.add t i k j l
  have h1 : ∑ u, scalarStep G.q (a u) = ∑ u, scalarStep G.q (b u) := by
    simp [Fin.sum_univ_four, a, b, ← G.xstep, ← G.ystep, add_assoc]
    simpa only [add_assoc] using G.add (t+1) i k j l
  have hh := CubeParity.cube G.positive G.odd ha hb hd h0 h1
  simp [Fin.sum_univ_four, a, b] at hh
  unfold h
  omega

theorem addh (t : ℕ) : Additive (G.h t) := by
  intro i k j l
  by_cases hi : i = k
  · subst k; exact add_comm _ _
  by_cases hj : j = l
  · subst l; rfl
  exact (G.diagonals t hi hj).1

theorem sync (sB : Three B) (sC : Three C) (t : ℕ) (i k : B) (j l : C) :
    G.P t i j % 2 = G.P t k l % 2 := by
  obtain ⟨b,bi,bk⟩ := sB i k
  obtain ⟨c,cj,cl⟩ := sC j l
  have ha := (G.diagonals t bi cj).2
  have hb := (G.diagonals t bk cl).2
  unfold P h at *
  omega

theorem common_or_split (sB : Three B) (sC : Three C) (t : ℕ) :
    G.Common t ∨ G.Split t := by
  by_cases hh : G.Common t
  · exact .inl hh
  unfold Common at hh
  push Not at hh
  obtain ⟨i,j,hj⟩ := hh
  right
  intro k l
  rw [← G.sync sB sC t i k j l]
  omega

private theorem common_bits {t : ℕ} (hc : G.Common t) (i : B) (j : C) :
    G.x t i j % 2 = G.y t i j % 2 := by
  have := hc i j
  unfold P at this
  omega

/-- If one pair starts with distinct states, the grid has a split. -/
theorem exists_split (sB : Three B) (sC : Three C)
    (i : B) (j : C) (hne : G.x 0 i j ≠ G.y 0 i j) :
    ∃ s, G.Split s := by
  by_contra! h
  apply hne
  apply scalar_parity_injective G.q G.odd
  intro t
  have hx : scalarOrbit G.q (G.x 0 i j) t = G.x t i j := by
    induction t with
    | zero => rfl
    | succ t ih => rw [scalarOrbit, ih, G.xstep]
  have hy : scalarOrbit G.q (G.y 0 i j) t = G.y t i j := by
    clear hx
    induction t with
    | zero => rfl
    | succ t ih => rw [scalarOrbit, ih, G.ystep]
  rw [hx,hy]
  exact G.common_bits ((G.common_or_split sB sC t).resolve_right (h t)) i j

private theorem common_formula {t : ℕ} (hc : G.Common t) (i : B) (j : C) :
    2*G.P (t+1) i j = if G.x t i j % 2 = 0 then G.P t i j
                       else 3*G.P t i j + 2*G.q := by
  have hq := G.odd
  have hbit := G.common_bits hc i j
  rw [P, G.xstep, G.ystep]
  unfold scalarStep P
  split_ifs <;> omega

private theorem odd_formula {t : ℕ} (hs : G.Split t) (i : B) (j : C) :
    2*G.P (t+1) i j - G.P t i j =
      2*(if G.x t i j % 2 = 1 then G.x t i j else G.y t i j) + G.q := by
  have hq := G.odd
  have hbit := hs i j
  unfold P at *
  rw [G.xstep, G.ystep]
  unfold scalarStep
  split_ifs <;> omega

private theorem flat_of_change {t : ℕ} (hc : G.Common t) {i k : B} {j : C}
    (hne : G.x t i j % 2 ≠ G.x t k j % 2) : G.Flat t := by
  have one (l : C) : G.P t i j = G.P t i l := by
    have hh := G.addh t i k j l
    unfold h at hh
    rw [← G.common_bits hc i j, ← G.common_bits hc k l,
        ← G.common_bits hc i l, ← G.common_bits hc k j] at hh
    have h1 := G.common_formula hc i j
    have h2 := G.common_formula hc k j
    have h3 := G.common_formula hc i l
    have h4 := G.common_formula hc k l
    have ha := G.addP t i k j l
    have hb := G.addP (t+1) i k j l
    split_ifs at h1 h2 h3 h4 <;> omega
  intro b c d
  have hh := G.addP t i b c d
  rw [← one c, ← one d] at hh
  omega

private theorem flat_next (sB : Three B) (sC : Three C) {t : ℕ}
    (hc : G.Common t) (hf : G.Flat t) :
    G.Flat (t+1) ∧ ∀ i j l, G.x t i j % 2 = G.x t i l % 2 := by
  have both (i : B) (j l : C) :
      G.P (t+1) i j = G.P (t+1) i l ∧ G.x t i j % 2 = G.x t i l % 2 := by
    have hq := G.odd
    have a := G.common_formula hc i j
    have b := G.common_formula hc i l
    rw [hf i j l] at a
    have hp := hc i l
    have hn := G.sync sB sC (t+1) i i j l
    split_ifs at a b <;> omega
  exact ⟨fun i j l => (both i j l).1, fun i j l => (both i j l).2⟩

private theorem fixed_previous {t : ℕ} (hc : G.Common t)
    (hw : ∀ i k j l, G.x t i j % 2 = G.x t k l % 2) (hf : G.Flat (t+1)) :
    G.Flat t := by
  intro i j l
  have a := G.common_formula hc i j
  have b := G.common_formula hc i l
  rw [hf i j l, hw i i j l] at a
  split_ifs at a b <;> omega

private theorem uniform {t : ℕ} (hc : G.Common t)
    (hb : ¬ G.Flat t) (ha : ¬ G.transpose.Flat t) (i k : B) (j l : C) :
    G.x t i j % 2 = G.x t k l % 2 := by
  have e : G.x t i j % 2 = G.x t k j % 2 :=
    Classical.byContradiction fun hne => hb (G.flat_of_change hc hne)
  have f : G.transpose.x t j k % 2 = G.transpose.x t l k % 2 :=
    Classical.byContradiction fun hne => ha (G.transpose.flat_of_change (fun j i => hc i j) hne)
  exact e.trans f

/-- Follow the member which was odd at a given split, without reordering it. -/
def follow (s : ℕ) (i : B) (j : C) (u : ℕ) :=
  if G.x s i j % 2 = 1 then G.x (s+u) i j else G.y (s+u) i j

theorem follow_step (s : ℕ) (i : B) (j : C) (u : ℕ) :
    G.follow s i j (u+1) = scalarStep G.q (G.follow s i j u) := by
  simp only [follow, ← Nat.add_assoc, G.xstep, G.ystep]
  split <;> rfl

private theorem start_odd {s : ℕ} (hs : G.Split s) (i : B) (j : C) :
    G.follow s i j 0 % 2 = 1 := by
  have h := hs i j
  unfold P at h
  simp only [follow, Nat.add_zero]
  split <;> omega

private theorem follow_additive {s : ℕ} (hs : G.Split s) (i k : B) (j l : C) :
    G.follow s i j 0 - G.follow s i l 0 = G.follow s k j 0 - G.follow s k l 0 := by
  have ha := G.addP s i k j l
  have hb := G.addP (s+1) i k j l
  have h1 := G.odd_formula hs i j
  have h2 := G.odd_formula hs i l
  have h3 := G.odd_formula hs k j
  have h4 := G.odd_formula hs k l
  simp only [follow, Nat.add_zero]
  omega

private theorem abs_finish {s n : ℕ} (hs : G.Split (s+n)) (hf : G.Flat (s+n))
    (i : B) (j l : C) (hp : G.follow s i j n % 2 = G.follow s i l n % 2) :
    |G.follow s i j n - G.follow s i l n| =
      |G.follow (s+n) i j 0 - G.follow (s+n) i l 0| := by
  have pair (u : C) :
      G.follow s i u n = G.x (s+n) i u ∨ G.follow s i u n = G.y (s+n) i u := by
    unfold follow
    split <;> simp
  have alt (u : C) : G.follow (s+n) i u 0 =
      if G.follow s i u n % 2 = 1 then G.follow s i u n
      else G.P (s+n) i u - G.follow s i u n := by
    have := hs i u
    simp only [P] at *
    rcases pair u with h | h <;> simp only [follow, Nat.add_zero] at h ⊢ <;>
      split_ifs at * <;> omega
  rw [alt j, alt l, hf i j l, hp]
  split
  · rfl
  · rw [sub_sub_sub_cancel_left, abs_sub_comm]

private theorem shared_step {q x y : ℤ} (hq : q % 2 = 1)
    (hc : x % 2 = y % 2) :
    2 * (scalarStep q x - scalarStep q y) = 3^(x%2).toNat*(x-y) := by
  unfold scalarStep
  by_cases hx : x % 2 = 0
  · rw [hx]
    norm_num
    split <;> omega
  · have hz : x % 2 = 1 := by omega
    rw [hz]
    norm_num
    split <;> omega

private theorem telescope {a : ℕ → ℕ} {d : ℕ → ℤ} {n : ℕ}
    (h : ∀ t < n, 2*d (t+1) = 3^(a t)*d t) :
    2^n * d n = 3^(∑ t ∈ range n, a t) * d 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,mul_assoc,h n (by omega),sum_range_succ,pow_add]
    rw [mul_left_comm,ih (fun t ht => h t (by omega))]
    ring

private theorem same_parity {a b : ℕ → ℕ} {d e : ℕ → ℤ} {n : ℕ}
    (hd : ∀ t < n, 2*d (t+1) = 3^(a t)*d t)
    (he : ∀ t < n, 2*e (t+1) = 3^(b t)*e t)
    (h0 : d 0 = e 0) : d n % 2 = e n % 2 := by
  let A := ∑ t ∈ range n, a t
  let B := ∑ t ∈ range n, b t
  have hh : (3:ℤ)^B*d n = 3^A*e n := by
    apply mul_left_cancel₀ (show (2:ℤ)^n ≠ 0 from by positivity)
    rw [mul_left_comm, telescope hd, h0, mul_left_comm ((2:ℤ)^n), telescope he]
    exact mul_left_comm _ _ _
  have hm (k : ℕ) : (3:ℤ)^k % 2 = 1 := by
    induction k with
    | zero => decide
    | succ k ih => rw [pow_succ,Int.mul_emod,ih]; decide
  have hr := congrArg (fun x : ℤ => x % 2) hh
  simp only [Int.mul_emod ((3:ℤ)^B), Int.mul_emod ((3:ℤ)^A), hm,
      one_mul, Int.emod_emod] at hr
  exact hr

def count (s n : ℕ) (i : B) (j : C) : ℤ :=
  ∑ u ∈ range n, G.h (s+u) i j

def weight (s n : ℕ) (i : B) (j : C) :=
  ∑ u ∈ range n, (G.follow s i j u % 2).toNat

private theorem count_weight {s n : ℕ} (hs : G.Split s) (hn : 0 < n)
    (hc : ∀ u, 0 < u → u < n → G.Common (s+u)) (i : B) (j : C) :
    G.count s n i j + 1 = 2 * (G.weight s n i j : ℤ) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  rw [count, weight, sum_range_succ', sum_range_succ', Nat.cast_add, Nat.cast_sum,
    G.start_odd hs, Nat.add_zero, mul_add, mul_sum]
  have h0 : G.h s i j = 1 := by
    have hh := hs i j
    unfold P at hh
    unfold h
    omega
  rw [h0]
  have eq : (∑ u ∈ range m, G.h (s+(u+1)) i j) =
      ∑ u ∈ range m, (2:ℤ) * ((G.follow s i j (u+1) % 2).toNat : ℤ) := by
    apply sum_congr rfl
    intro u hu
    have hh := G.common_bits (hc (u+1) (by omega) (by have := mem_range.mp hu; omega)) i j
    rw [h,Int.ofNat_toNat,follow]
    split <;> omega
  rw [eq]
  norm_num
  ring

private theorem three_parities (sC : Three C) (a : C) (f : C → ℤ) :
    ∃ j l, j ≠ l ∧ f j % 2 = f l % 2 := by
  obtain ⟨b, ba, _⟩ := sC a a
  obtain ⟨c, ca, cb⟩ := sC a b
  by_cases e : f b % 2 = f a % 2
  · exact ⟨b,a,ba,e⟩
  by_cases e' : f c % 2 = f a % 2
  · exact ⟨c,a,ca,e'⟩
  exact ⟨c,b,cb,by omega⟩

private theorem flat_gap (sB : Three B) (sC : Three C) {s n : ℕ}
    (hn : 0 < n) (hs : G.Split s) (he : G.Split (s+n))
    (hc : ∀ u, 0 < u → u < n → G.Common (s+u))
    (hf : G.Flat (s+1)) (i k : B) (j l : C) :
    G.count s n i j = G.count s n k l := by
  have flat (u : ℕ) (hp : 0 < u) (hu : u ≤ n) : G.Flat (s+u) := by
    induction u with
    | zero => omega
    | succ u ih =>
      by_cases h : u = 0
      · subst u; exact hf
      rw [← Nat.add_assoc]
      exact (G.flat_next sB sC (hc u (by omega) (by omega))
        (ih (by omega) (by omega))).1
  have within (r : B) (a b : C) (u : ℕ) (hu : u < n) :
      G.follow s r a u % 2 = G.follow s r b u % 2 := by
    by_cases hz : u = 0
    · subst u; rw [G.start_odd hs, G.start_odd hs]
    have h := hc u (by omega) hu
    have hw := (G.flat_next sB sC h (flat u (by omega) hu.le)).2 r a b
    have ha := G.common_bits h r a
    have hb := G.common_bits h r b
    unfold follow
    split_ifs <;> omega
  have within_weight (r : B) (a b : C) : G.weight s n r a = G.weight s n r b := by
    apply sum_congr rfl
    intro u hu
    rw [within r a b u (mem_range.mp hu)]
  obtain ⟨a,b,hab,heq⟩ := three_parities sC j (fun m => G.follow s i m n)
  let d (r : B) (u : ℕ) := G.follow s r a u - G.follow s r b u
  let bit (r : B) (u : ℕ) := (G.follow s r a u % 2).toNat
  have step (r : B) (u : ℕ) (hu : u < n) : 2*d r (u+1) = 3^(bit r u)*d r u := by
    unfold d bit
    rw [G.follow_step, G.follow_step]
    exact shared_step G.odd (within r a b u hu)
  have h0 : d i 0 = d k 0 := G.follow_additive hs i k a b
  have hnz : d i 0 ≠ 0 := by
    obtain ⟨haa,hbb,hcc,hdd⟩ := G.disjoint s i i a b (.inr hab)
    simp only [d,follow,Nat.add_zero]
    split_ifs <;> omega
  have hk : G.follow s k a n % 2 = G.follow s k b n % 2 := by
    have hh := same_parity (step i) (step k) h0
    unfold d at hh
    omega
  have hlast : |d i n| = |d k n| := by
    unfold d
    rw [G.abs_finish he (flat n hn le_rfl) i a b heq,
        G.abs_finish he (flat n hn le_rfl) k a b hk,
        G.follow_additive he i k a b]
  have hw : G.weight s n i a = G.weight s n k a :=
    CubeParity.equal_block_counts (bit i) (bit k) (d i) (d k) n
      (step i) (step k) (congrArg abs h0) hlast hnz
  have ha := G.count_weight hs hn hc i j
  have hb := G.count_weight hs hn hc k l
  rw [within_weight i j a,hw,within_weight k a l] at ha
  omega

/-- The two endpoints are split times, with no split strictly between them.
The joint odd counts include the starting time and exclude the ending time. -/
theorem gap_counts (sB : Three B) (sC : Three C) {s n : ℕ}
    (hn : 0 < n) (hs : G.Split s) (he : G.Split (s+n))
    (hc : ∀ u, 0 < u → u < n → G.Common (s+u))
    (i k : B) (j l : C) :
    G.count s n i j = G.count s n k l := by
  by_cases hf : G.Flat (s+1)
  · exact G.flat_gap sB sC hn hs he hc hf i k j l
  by_cases ht : G.transpose.Flat (s+1)
  · exact G.transpose.flat_gap sC sB hn (fun j i => hs i j) (fun j i => he i j)
      (fun u hu h j i => hc u hu h i j) ht j l i k
  have nonflat (u : ℕ) (hp : 0 < u) (hu : u < n) :
      ¬ G.Flat (s+u) ∧ ¬ G.transpose.Flat (s+u) := by
    induction u with
    | zero => omega
    | succ u ih =>
      by_cases h : u = 0
      · subst u; exact ⟨hf, ht⟩
      obtain ⟨h₁,h₂⟩ := ih (by omega) (by omega)
      have hd := hc u (by omega) (by omega)
      have w := G.uniform hd h₁ h₂
      rw [← Nat.add_assoc]
      exact ⟨fun h => h₁ (G.fixed_previous hd w h),
        fun h => h₂ (G.transpose.fixed_previous (fun j i => hd i j)
          (fun j l i k => w i k j l) h)⟩
  apply sum_congr rfl
  intro u hu
  have hu' := mem_range.mp hu
  by_cases h : u = 0
  · subst u
    have ha := hs i j
    have hb := hs k l
    unfold P at ha hb
    rw [Nat.add_zero]
    unfold Grid.h
    omega
  obtain ⟨h₁,h₂⟩ := nonflat u (by omega) hu'
  have hd := hc u (by omega) hu'
  unfold Grid.h
  rw [← G.common_bits hd, ← G.common_bits hd k l, G.uniform hd h₁ h₂ i k j l]

private theorem count_add (s n m : ℕ) (i : B) (j : C) :
    G.count s (n+m) i j = G.count s n i j + G.count (s+n) m i j := by
  simp only [count, sum_range_add, Nat.add_assoc]

/-- Any interval between split times, allowing intermediate splits. -/
theorem split_counts (sB : Three B) (sC : Three C) {s n : ℕ}
    (hs : G.Split s) (he : G.Split (s+n)) (i k : B) (j l : C) :
    G.count s n i j = G.count s n k l := by
  induction n using Nat.strong_induction_on generalizing s with
  | h n ih =>
    by_cases hn : n = 0
    · simp [count,hn]
    by_cases hm : ∃ m, 0 < m ∧ m < n ∧ G.Split (s+m)
    · obtain ⟨m,hp,hl,hm⟩ := hm
      have a := ih m hl hs hm
      have b := ih (n-m) (by omega) hm (by rw [Nat.add_assoc,Nat.add_sub_of_le hl.le]; exact he)
      rw [← Nat.add_sub_of_le hl.le, G.count_add, G.count_add s m (n-m) k l, a,b]
    apply G.gap_counts sB sC (by omega) hs he _ i k j l
    intro u hu hv
    exact (G.common_or_split sB sC _).resolve_right fun h => hm ⟨u,hu,hv,h⟩

/-- Sum an interval starting at a split across all opposite pairs.
For a coprime shift grid a turn of length g runs through the orbit
once and ends at a split. -/
theorem divides [Fintype B] [Fintype C] [Nonempty B] [Nonempty C]
    (sB : Three B) (sC : Three C) {s g : ℕ}
    (hs : G.Split s) (he : G.Split (s+g)) :
    (Fintype.card B : ℤ) * Fintype.card C ∣ ∑ i, ∑ j, G.count s g i j := by
  obtain ⟨k⟩ := ‹Nonempty B›
  obtain ⟨l⟩ := ‹Nonempty C›
  refine ⟨G.count s g k l, ?_⟩
  calc
    _ = ∑ _i : B, ∑ _j : C, G.count s g k l :=
      sum_congr rfl fun i _ => sum_congr rfl fun j _ => G.split_counts sB sC hs he i k j l
    _ = _ := by simp [mul_assoc]

#print axioms sync
#print axioms gap_counts
#print axioms split_counts
#print axioms divides

end Grid
end ColoredCarry.OppositePoints
