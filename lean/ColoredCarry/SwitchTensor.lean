import ColoredCarry.WalshSwitch
import ColoredCarry.DelaySums

/-! At a switch the same paired differences give a full slice lower bound
over F₂ and vanish over F₃. The observation is only the lower simplex of
the three time indices. Later entries can be arbitrary. -/

namespace ColoredCarry.SwitchTensor
open WalshStep WalshSwitch DelaySums

def Full (z : ℕ → ℤ) (e : ℕ) : Prop :=
  ∀ {a b c : ℕ} (s : Slices (ZMod 2) (Fin (e+1)) (e+1) a b c),
    (∀ l i j, i.val+j.val+l.val ≤ e → s.entry l i j = z (i.val+j.val+l.val)) →
    e+1 ≤ a+b+c

theorem full_of_first_odd {e : ℕ} {z : ℕ → ℤ} (low : ∀ i < e, 2 ∣ z i)
    (high : ¬ 2 ∣ z e) : Full z e := by
  intro a b c s hs
  apply simplex_le_slices s
  · intro l i j h
    rw [hs l i j (by omega), ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact low _ (by omega)
  · intro l i j h
    rw [hs l i j (by omega), show i.val+j.val+l.val = e by omega]
    exact fun hz => high ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp hz)

def gap (x : ℕ → Grid) (u n : Corner) (i : ℕ) := x i u - x i (u ^^^ n)

private theorem first_odd {q : ℤ} (hq : q % 2 = 1)
    (x : ℕ → Grid) (advance : ∀ i, x (i+1) = WalshStep.step q (x i))
    (u n : Corner) (e : ℕ) (he : (2:ℤ)^e ∣ gap x u n 0)
    (hn : ¬ (2:ℤ)^(e+1) ∣ gap x u n 0) : Full (gap x u n) e := by
  have h (j : Corner) (i : ℕ) : x (i+1) j = scalarStep q (x i j) := by rw [advance]; rfl
  have initial (m : ℕ) : (∀ i < m, x i u % 2 = x i (u ^^^ n) % 2) ↔
      (2:ℤ)^m ∣ gap x u n 0 :=
    prefix_iff hq (fun i => x i u) (fun i => x i (u ^^^ n)) (h u) (h _) m
  have low := (initial e).mpr he
  apply full_of_first_odd
  · intro i hi
    have := low i hi
    unfold gap
    omega
  · intro heq
    apply hn
    apply (initial (e+1)).mp
    intro i hi
    by_cases eq : i = e
    · subst i
      unfold gap at heq
      omega
    exact low i (by omega)

private theorem third_step {q x y : ℤ} (hq : q % 2 = 1) (h : x%2 = y%2)
    (d : x%2 = 1 ∨ 3 ∣ x-y) : 3 ∣ scalarStep q x - scalarStep q y := by
  unfold scalarStep
  split_ifs <;> omega

private theorem odd_at {h s : Corner} {x : Grid} {ε : ℤ}
    (p : Profile h x s ε) (hs : s ≠ 0) : ∃ u, x u % 2 = 1 := by
  have some_neg : ∀ j : Corner, j ≠ 0 → ∃ u, χ j u = -1 := by decide
  obtain ⟨u,hu⟩ := some_neg s hs
  have h0 := p.mask 0
  rw [show χ s 0 = 1 from (show ∀ j, χ j 0 = 1 by decide) s] at h0
  have h1 := p.mask u
  rw [hu] at h1
  by_cases hv : x 0 % 2 = 1
  · exact ⟨0,hv⟩
  · exact ⟨u,by omega⟩

theorem tensor_at_switch {h : Corner} {q : ℤ} (hq : q % 2 = 1)
    (x : ℕ → Grid) (advance : ∀ i, x (i+1) = WalshStep.step q (x i))
    (a : ℕ → Corner) (ε : ℕ → ℤ) (p : ∀ i, Profile h (x i) (a i) (ε i))
    (r : ℕ) (gaps : ∀ i, 0 < i → i ≤ r → a i = 0)
    (hd : Function.Injective (x (r+1))) (hs : a 0 ≠ 0) (ht : a (r+1) ≠ 0)
    (hst : a 0 ≠ a (r+1)) :
    let s := a 0
    let t := a (r+1)
    let d := v q (x (r+1)) (fourth h s t)
    ∃ n, Normal h s t n ∧ d ≠ 0 ∧ 3 ∣ d ∧
      ∀ e : ℕ, (2:ℤ)^e ∣ d → ¬ (2:ℤ)^(e+1) ∣ d → ∀ u : Corner,
        let z := gap (fun i => x (r+1+i)) u n
        Full z e ∧ ∀ i ≤ e, 3 ∣ z i := by
  let s := a 0
  let t := a (r+1)
  let d := v q (x (r+1)) (fourth h s t)
  let y := fun i => x (r+1+i)
  have ha (i : ℕ) : y (i+1) = WalshStep.step q (y i) := advance _
  obtain ⟨n,N⟩ := normal_exists (p 0).nonzero hs ht hst (p 0).proper (p (r+1)).proper
    (across_constants hq x advance a ε p r gaps)
  have pn := p (r+1+1)
  rw [advance (r+1)] at pn
  have z1 := zero_across_constants hq x advance a ε p r gaps
  have z2 := (second_zero hq (p (r+1)) pn).1
  have values (u : Corner) : gap y u n 0 = χ (fourth h s t) u * d :=
    separation N (p (r+1)) z1 z2 u
  have d3 : 3 ∣ d := by
    obtain ⟨u,hu⟩ := odd_at (p 0) hs
    have earlier (i : ℕ) (hi : i ≤ r) : 3 ∣ gap x u n (i+1) := by
      induction i with
      | zero =>
        rw [gap,advance]
        exact third_step hq (same_branch N (p 0) (.inr (.inl rfl)) u) (.inl hu)
      | succ i ih =>
        rw [gap,advance]
        exact third_step hq (same_branch N (p (i+1)) (.inl (gaps _ (by omega) hi)) u)
          (.inr (ih (by omega)))
    have ev : 3 ∣ gap y u n 0 := earlier r le_rfl
    rw [values] at ev
    rcases sign (fourth h s t) u with he | he <;> rw [he] at ev <;> omega
  have sw := after_switch hq x advance a ε p r gaps hd hs ht hst
  refine ⟨n,N,sw.1,d3,fun e he hn u => ?_⟩
  have eq (m : ℕ) : (2:ℤ)^m ∣ gap y u n 0 ↔ (2:ℤ)^m ∣ d := by
    rw [values]
    rcases sign (fourth h s t) u with hk | hk <;> simp [hk]
  refine ⟨first_odd hq y ha u n e ((eq e).mpr he) (fun h => hn ((eq (e+1)).mp h)), ?_⟩
  intro i hi
  induction i with
  | zero =>
    change 3 ∣ gap y u n 0
    rw [values]
    exact dvd_mul_of_dvd_right d3 _
  | succ i ih =>
    change 3 ∣ gap y u n (i+1)
    rw [gap,ha]
    have hp := ((sw.2 e).1.mpr he) i hi
    exact third_step hq (same_branch N (p (r+1+i)) hp u) (.inr (ih (by omega)))

#print axioms simplex_le_slices
#print axioms tensor_at_switch
end ColoredCarry.SwitchTensor
