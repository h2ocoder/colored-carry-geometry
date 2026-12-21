import ColoredCarry.E8Section

/-! At a change of nonconstant masks s → t, the cube has three
zero Walsh coordinates h, h+s, h+t. The fourth coordinate in that
coset records the common separation of four pairs of states. Its
2-adic valuation is exactly the time to the next mask outside the
span of s and t. -/

namespace ColoredCarry.WalshSwitch
open WalshStep Finset

def InPlane (s t j : Corner) : Prop := j = 0 ∨ j = s ∨ j = t ∨ j = s ^^^ t

/-- The fourth point of the coset. -/
def fourth (h s t : Corner) : Corner := (h ^^^ s) ^^^ t

structure Normal (h s t n : Corner) : Prop where
  ne : n ≠ 0
  plane : ∀ j, χ j n = 1 ↔ InPlane s t j
  minus : ∀ j, χ j n = -1 → j = h ∨ j = h ^^^ s ∨ j = h ^^^ t ∨ j = fourth h s t
  other : χ (fourth h s t) n = -1

set_option maxRecDepth 8000 in
set_option maxHeartbeats 3000000 in
theorem normal_exists {h s t : Corner} (hh : h ≠ 0) (hs : s ≠ 0) (ht : t ≠ 0)
    (hd : s ≠ t) (h1 : s ≠ h) (h2 : t ≠ h) (hn : t ≠ h ^^^ s) :
    ∃ n, Normal h s t n := by
  have e : ∀ a b c : Corner, a ≠ 0 → b ≠ 0 → c ≠ 0 →
      b ≠ c → b ≠ a → c ≠ a → c ≠ a ^^^ b → ∃ n : Corner, n ≠ 0 ∧
      (∀ j, χ j n = 1 ↔ InPlane b c j) ∧
      (∀ j, χ j n = -1 → j = a ∨ j = a ^^^ b ∨ j = a ^^^ c ∨ j = fourth a b c) ∧
      χ (fourth a b c) n = -1 := by
    unfold InPlane
    decide +kernel
  obtain ⟨n,a,b,c,d⟩ := e h s t hh hs ht hd h1 h2 hn
  exact ⟨n,a,b,c,d⟩

theorem shift_sign (j u n : Corner) : χ j (u ^^^ n) = χ j u * χ j n := by
  rw [E8Section.symmetric, translate, E8Section.symmetric u j, E8Section.symmetric n j]

private theorem recover {h : Corner} {x : Grid} {t : Corner} {ε : ℤ}
    (p : Profile h x t ε) (q : ℤ) (u : Corner) :
    W (v q x) u = 2*x u + q := by
  have e : W (W (shifted q x)) u = 8 * W (v q x) u := by
    rw [W, show W (v q x) u = ∑ j, χ u j * v q x j from rfl, mul_sum]
    apply sum_congr rfl
    intro j _
    rw [scaled p q]
    ring
  rw [E8Section.twice, shifted] at e
  omega

/-- Unsigned separation is common to the four pairs in direction n. -/
theorem separation {h s t n : Corner} {q ε : ℤ} {x : Grid} (N : Normal h s t n)
    (p : Profile h x t ε) (z1 : v q x (h ^^^ s) = 0) (z2 : v q x (h ^^^ t) = 0)
    (u : Corner) :
    x u - x (u ^^^ n) = χ (fourth h s t) u * v q x (fourth h s t) := by
  let c := fourth h s t
  have hv : W (v q x) u - W (v q x) (u ^^^ n) =
      2*(χ c u * v q x c) := by
    rw [W, W, ← sum_sub_distrib, sum_eq_single c]
    · rw [E8Section.symmetric u c, E8Section.symmetric (u ^^^ n) c, shift_sign,
          show χ c n = -1 from N.other]
      ring
    · intro j _ hn
      rw [E8Section.symmetric u j, E8Section.symmetric (u ^^^ n) j, shift_sign]
      rcases sign j n with hj | hj
      · rw [hj]
        ring
      rcases N.minus j hj with rfl | rfl | rfl | eq
      · rw [top_zero p]; ring
      · rw [z1]; ring
      · rw [z2]; ring
      · exact False.elim (hn eq)
    · simp
  rw [recover p, recover p] at hv
  unfold c at hv
  omega

/-- Prefix agreement in both directions, for actual numerator trajectories. -/
theorem prefix_iff {q : ℤ} (hq : q % 2 = 1) (x y : ℕ → ℤ)
    (hx : ∀ j, x (j+1) = scalarStep q (x j))
    (hy : ∀ j, y (j+1) = scalarStep q (y j)) (m : ℕ) :
    (∀ j < m, x j % 2 = y j % 2) ↔ (2:ℤ)^m ∣ x 0 - y 0 := by
  constructor
  · intro h
    apply scalar_parity_prefix_dvd q hq m
    have eq (z : ℕ → ℤ) (hz : ∀ i, z (i+1) = scalarStep q (z i)) (j : ℕ) :
        scalarOrbit q (z 0) j = z j := by
      induction j with
      | zero => rfl
      | succ i ih => rw [scalarOrbit, ih, hz]
    intro j hj
    rw [eq x hx j, eq y hy j]
    exact h j hj
  · intro hd j hj
    have follow (i : ℕ) (hi : i ≤ j) : (2:ℤ)^(m-i) ∣ x i - y i := by
      induction i with
      | zero => exact hd
      | succ i ih =>
        obtain ⟨k,hk⟩ := ih (by omega)
        rw [show m-i = m-(i+1)+1 by omega, pow_succ, mul_comm _ 2, mul_assoc] at hk
        rw [hx,hy]
        unfold scalarStep
        split_ifs
        · exact ⟨k, by omega⟩
        · omega
        · omega
        · exact ⟨3*k, by rw [mul_left_comm]; omega⟩
    obtain ⟨k,hk⟩ := follow j le_rfl
    rw [show m-j = m-j-1+1 by omega, pow_succ, mul_comm _ 2, mul_assoc] at hk
    omega

private theorem zero_letter : ∀ i, χ i 0 = 1 := by decide

theorem mask_plane {h s t n k : Corner} {ε : ℤ} {x : Grid}
    (N : Normal h s t n) (p : Profile h x k ε) :
    InPlane s t k ↔ x 0 % 2 = x n % 2 := by
  rw [← N.plane]
  have a := p.mask 0
  have b := p.mask n
  rw [zero_letter] at a
  rcases p.polarity with he | he <;> rw [he] at a b <;> omega

theorem same_branch {h s t n k : Corner} {ε : ℤ} {x : Grid}
    (N : Normal h s t n) (p : Profile h x k ε) (hk : InPlane s t k)
    (u : Corner) : x u % 2 = x (u ^^^ n) % 2 := by
  have a := p.mask u
  have b := p.mask (u ^^^ n)
  rw [shift_sign, (N.plane k).mpr hk, mul_one] at b
  omega

private theorem positive_step {q x y d : ℤ} (hq : q % 2 = 1)
    (h : x % 2 = y % 2) (hd : 0 < d * (x-y)) :
    0 < d * (scalarStep q x - scalarStep q y) := by
  have e : 2 * (scalarStep q x - scalarStep q y) = x-y ∨
      2 * (scalarStep q x - scalarStep q y) = 3*(x-y) := by
    unfold scalarStep
    split_ifs <;> omega
  rcases e with he | he
  · have := congrArg (d * ·) he
    rw [mul_left_comm] at this
    omega
  · have := congrArg (d * ·) he
    rw [mul_left_comm, mul_left_comm d 3] at this
    omega

/-- The initial fourth coordinate keeps its sign through the first exit,
even when a mask is repeated and the two branches have unequal counts. -/
theorem keep_sign {h s t n : Corner} {q : ℤ} (hq : q % 2 = 1)
    (N : Normal h s t n) (x : ℕ → Grid)
    (advance : ∀ i, x (i+1) = WalshStep.step q (x i))
    (a : ℕ → Corner) (ε : ℕ → ℤ) (p : ∀ i, Profile h (x i) (a i) (ε i))
    (d : ℤ) (hd : d ≠ 0)
    (hin : ∀ u, x 0 u - x 0 (u ^^^ n) = χ (fourth h s t) u * d)
    (m : ℕ) (hp : ∀ i < m, InPlane s t (a i)) :
    0 < d * v q (x m) (fourth h s t) := by
  let c := fourth h s t
  have hn : χ c n = -1 := N.other
  have hc : c ≠ 0 := by
    intro e
    rw [e,E8Section.symmetric,zero_letter] at hn
    omega
  have pair (u : Corner) (i : ℕ) (hi : i ≤ m) :
      0 < (χ c u * d) * (x i u - x i (u ^^^ n)) := by
    induction i with
    | zero =>
      rw [hin]
      have nz : χ c u * d ≠ 0 := mul_ne_zero (by rcases sign c u with h|h <;> omega) hd
      exact mul_self_pos.mpr nz
    | succ i ih =>
      rw [advance]
      exact positive_step hq (same_branch N (p i) (hp i hi) u) (ih (by omega))
  have hz : 0 < ∑ u, (χ c u * d) * (x m u - x m (u ^^^ n)) :=
    sum_pos (fun u _ => pair u m le_rfl) univ_nonempty
  let perm : Corner ≃ Corner := ⟨(· ^^^ n), (· ^^^ n), fun u => shift_twice u n,
      fun u => shift_twice u n⟩
  have value : (∑ u, (χ c u * d) * (x m u - x m (u ^^^ n))) =
      d * W (x m) c + d * W (x m) c := by
    have e := perm.sum_comp (fun u => χ c u * x m u)
    rw [W]
    conv_rhs => rhs; rw [← e]
    simp only [mul_sum, ← sum_add_distrib]
    apply sum_congr rfl
    intro u _
    change _ = d * (χ c u * x m u) + d * (χ c (u ^^^ n) * x m (u ^^^ n))
    rw [shift_sign, hn]
    ring
  rw [value] at hz
  have hw : W (x m) c = 4 * v q (x m) c := by
    rw [v,unit,ite_eq_right hc]
    have := integral (p m) c
    omega
  rw [hw,mul_left_comm d] at hz
  change 0 < d * v q (x m) c
  omega

private theorem associate : ∀ h s t : Corner, fourth h s t = h ^^^ (s ^^^ t) := by
  decide

/-- A switch records the time to leave the span of its two masks.
The current mask is t, the earlier mask s supplies the old zero z1,
which persists through intermediate constant masks. -/
theorem exit_time {h s : Corner} {q : ℤ} (hq : q % 2 = 1)
    (x : ℕ → Grid) (advance : ∀ i, x (i+1) = WalshStep.step q (x i))
    (a : ℕ → Corner) (ε : ℕ → ℤ) (p : ∀ i, Profile h (x i) (a i) (ε i))
    (hd : Function.Injective (x 0)) (hs : s ≠ 0) (ht : a 0 ≠ 0)
    (hst : s ≠ a 0) (hsh : s ≠ h) (z1 : v q (x 0) (h ^^^ s) = 0) :
    let d := v q (x 0) (fourth h s (a 0))
    d ≠ 0 ∧ ∀ m : ℕ,
      ((∀ i < m, InPlane s (a 0) (a i)) ↔ (2:ℤ)^m ∣ d) ∧
      ((∀ i < m, a i = 0 ∨ a i = s ∨ a i = a 0) ↔ (2:ℤ)^m ∣ d) := by
  dsimp only
  have pn (i : ℕ) : Profile h (WalshStep.step q (x i)) (a (i+1)) (ε (i+1)) := by
    rw [← advance]; exact p _
  have z2 := (second_zero hq (p 0) (pn 0)).1
  have hn : a 0 ≠ h ^^^ s := by
    intro e
    have k := odd_coordinate hq (p 0) (pn 0) (a 0)
    rw [ite_eq_left rfl, e, z1] at k
    omega
  obtain ⟨n,N⟩ := normal_exists (p 0).nonzero hs ht hst hsh (p 0).proper hn
  have diff := separation N (p 0) z1 z2 0
  rw [zero_shift, zero_letter, one_mul] at diff
  have nd : v q (x 0) (fourth h s (a 0)) ≠ 0 := by
    rw [← diff]
    exact sub_ne_zero.mpr (fun e => N.ne (hd e).symm)
  refine ⟨nd, fun m => ?_⟩
  have hx (u : Corner) (i : ℕ) : x (i+1) u = scalarStep q (x i u) := by
    rw [advance]; rfl
  have e : (∀ i < m, InPlane s (a 0) (a i)) ↔ (2:ℤ)^m ∣ v q (x 0) (fourth h s (a 0)) := by
    rw [← diff, ← prefix_iff hq (fun i => x i 0) (fun i => x i n) (hx 0) (hx n) m]
    exact forall_congr' fun i => forall_congr' fun _ => mask_plane N (p i)
  refine ⟨e, Iff.trans ?_ e⟩
  constructor
  · intro h i hi
    unfold InPlane
    have := h i hi
    tauto
  · intro he i hi
    rcases he i hi with hz | ha | hb | hc
    · exact .inl hz
    · exact .inr (.inl ha)
    · exact .inr (.inr hb)
    have pos := keep_sign hq N x advance a ε p _ nd (separation N (p 0) z1 z2)
      i (fun k hk => he k (lt_trans hk hi))
    have bad := (second_zero hq (p i) (pn i)).1
    rw [hc, ← associate] at bad
    rw [bad, mul_zero] at pos
    omega

/-- Start at mask a 0. Skip r constant steps. For a switch at r+1 there
is an exact test for every prefix length beginning at that switch. -/
theorem after_switch {h : Corner} {q : ℤ} (hq : q % 2 = 1)
    (x : ℕ → Grid) (advance : ∀ i, x (i+1) = WalshStep.step q (x i))
    (a : ℕ → Corner) (ε : ℕ → ℤ) (p : ∀ i, Profile h (x i) (a i) (ε i))
    (r : ℕ) (gaps : ∀ i, 0 < i → i ≤ r → a i = 0)
    (hd : Function.Injective (x (r+1))) (hs : a 0 ≠ 0) (ht : a (r+1) ≠ 0)
    (hst : a 0 ≠ a (r+1)) :
    let s := a 0
    let t := a (r+1)
    let d := v q (x (r+1)) (fourth h s t)
    d ≠ 0 ∧ ∀ m : ℕ,
      ((∀ i < m, InPlane s t (a (r+1+i))) ↔ (2:ℤ)^m ∣ d) ∧
      ((∀ i < m, a (r+1+i) = 0 ∨ a (r+1+i) = s ∨ a (r+1+i) = t) ↔ (2:ℤ)^m ∣ d) := by
  have hz := zero_across_constants hq x advance a ε p r gaps
  exact exit_time hq (fun i => x (r+1+i)) (fun i => advance (r+1+i))
    (fun i => a (r+1+i)) (fun i => ε (r+1+i)) (fun i => p (r+1+i))
    hd hs ht hst (p 0).proper hz

#print axioms exit_time
#print axioms after_switch
end ColoredCarry.WalshSwitch
