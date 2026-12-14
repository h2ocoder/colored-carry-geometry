import ColoredCarry.Sparsity

/-! Packing trajectories recorded at returns, without a bound on time outside
the observed set. Stamps past the last observed visit can be extended by
successive integers. The entropy and random-walk estimates are on paper. -/

namespace ColoredCarry.VisitPacking

open Finset

variable {α ι : Type*} {F : α → α} {S : Set α} {K : ℕ}

/-- A segment indexed by K+1 consecutive visits to S, starting in S. -/
structure History (F : α → α) (S : Set α) (K : ℕ) where
  start : α
  stamp : ℕ → ℕ
  zero : stamp 0 = 0
  strict : StrictMono stamp
  inside : ∀ i ≤ K, F^[stamp i] start ∈ S
  full : ∀ t ≤ stamp K, F^[t] start ∈ S → ∃ i ≤ K, stamp i = t

def History.atVisit (h : History F S K) (i : ℕ) : α := F^[h.stamp i] h.start

theorem History.gap (h : History F S K) {i j : ℕ} (hij : i ≤ j) :
    h.stamp i + (j-i) ≤ h.stamp j := by
  induction j, hij using Nat.le_induction with
  | base => simp
  | succ j hj ih =>
    have := h.strict (show j < j+1 by omega)
    omega

theorem History.at_later (h : History F S K) (i t : ℕ) :
    F^[h.stamp i + t] h.start = F^[t] (h.atVisit i) := by
  rw [Nat.add_comm,Function.iterate_add_apply]
  rfl

/-- A fixed number of raw steps ending inside S advances the visit index
by at most that many. -/
theorem History.shift (h : History F S K) {i t : ℕ} (hi : i+t ≤ K)
    (hs : F^[t] (h.atVisit i) ∈ S) :
    ∃ j ≤ i+t, h.stamp j = h.stamp i + t ∧ h.atVisit j = F^[t] (h.atVisit i) := by
  have hc := h.gap (show i ≤ K by omega)
  obtain ⟨j,hj,he⟩ := h.full (h.stamp i+t) (by omega)
    (by rw [h.at_later]; exact hs)
  have hu : j ≤ i+t := by
    by_contra! hgt
    have := h.gap (show i ≤ j by omega)
    omega
  exact ⟨j,hu,he,by rw [← h.at_later,← he]; rfl⟩

/-- At a visit the next waiting time is determined by the state alone. -/
theorem History.first (h : History F S K) {i : ℕ} (hi : i < K) :
    let d := h.stamp (i+1) - h.stamp i
    0 < d ∧ F^[d] (h.atVisit i) = h.atVisit (i+1) ∧
    ∀ t, 0 < t → F^[t] (h.atVisit i) ∈ S → d ≤ t := by
  have hl := h.strict (show i < i+1 by omega)
  refine ⟨by omega, ?_, ?_⟩
  · rw [← h.at_later, Nat.add_sub_of_le hl.le]; rfl
  · intro t ht hx
    by_contra! hlt
    have he := h.strict.monotone (show i+1 ≤ K by omega)
    obtain ⟨j,hj,hc⟩ := h.full (h.stamp i+t) (by omega)
      (by rw [h.at_later]; exact hx)
    by_cases H : j ≤ i
    · have := h.strict.monotone H
      omega
    · have := h.strict.monotone (show i+1 ≤ j by omega)
      omega

theorem History.next_eq {a b : History F S K} {i : ℕ} (hi : i < K)
    (he : a.atVisit i = b.atVisit i) :
    a.atVisit (i+1) = b.atVisit (i+1) := by
  obtain ⟨ha,ea,la⟩ := a.first hi
  obtain ⟨hb,eb,lb⟩ := b.first hi
  have hu := la _ hb (by rw [he,eb]; exact b.inside _ hi)
  have hv := lb _ ha (by rw [← he,ea]; exact a.inside _ hi)
  rw [← ea,← eb,he,le_antisymm hu hv]

theorem History.endpoint_eq {a b : History F S K} {i : ℕ} (hi : i ≤ K)
    (he : a.atVisit i = b.atVisit i) : a.atVisit K = b.atVisit K := by
  have go (j : ℕ) (hj : i ≤ j) (hk : j ≤ K) : a.atVisit j = b.atVisit j := by
    induction j, hj using Nat.le_induction with
    | base => exact he
    | succ j hj ih => exact History.next_eq (by omega) (ih (by omega))
  exact go _ hi le_rfl

theorem row_injective (hist : ι → History F S K)
    (hend : Function.Injective (fun a => (hist a).atVisit K)) {i : ℕ} (hi : i ≤ K) :
    Function.Injective (fun a => (hist a).atVisit i) :=
  fun _ _ e => hend (History.endpoint_eq hi e)

/-- Count all tagged occurrences across the histories. The new index can
vary with the history and the source row. There is no factor t in the bound. -/
theorem shift_packing (hist : ι → History F S K)
    (src dst : Finset (ι × ℕ)) {r t : ℕ} (hr : r+t ≤ K)
    (B : Set α) (hB : B ⊆ S)
    (hs : ∀ p ∈ src, p.2 ≤ r ∧ F^[t] ((hist p.1).atVisit p.2) ∈ B)
    (hd : ∀ a j, j ≤ r+t → (hist a).atVisit j ∈ B → (a,j) ∈ dst) :
    #src ≤ #dst := by
  classical
  have ex (p : ι × ℕ) : ∃ j, p ∈ src → (p.1,j) ∈ dst ∧
      (hist p.1).stamp j = (hist p.1).stamp p.2 + t := by
    by_cases hp : p ∈ src
    · obtain ⟨hr',hb⟩ := hs p hp
      obtain ⟨j,hj,he,hx⟩ := (hist p.1).shift (i:=p.2) (t:=t) (by omega) (hB hb)
      exact ⟨j,fun _ => ⟨hd _ _ (by omega) (hx.symm ▸ hb),he⟩⟩
    · exact ⟨0,fun h => (hp h).elim⟩
  choose f hf using ex
  apply card_le_card_of_injOn (fun p => (p.1, f p)) (fun p hp => (hf p hp).1)
  rintro ⟨a,i⟩ hi ⟨b,j⟩ hj he
  obtain ⟨rfl,he'⟩ := Prod.mk.inj he
  have e₁ := (hf (a,i) hi).2
  have e₂ := (hf (a,j) hj).2
  rw [he'] at e₁
  have hh := (hist a).strict.injective (Nat.add_right_cancel (e₁.symm.trans e₂))
  exact Prod.ext rfl hh

/-- Each positive height cell of width 2^k has at most one representative
per parity prefix. -/
theorem prefix_unique {x y : ℤ} {k : ℕ}
    (hx : 0 < x ∧ x ≤ 2^k) (hy : 0 < y ∧ y ≤ 2^k)
    (he : ∀ i < k, scalarOrbit 1 x i % 2 = scalarOrbit 1 y i % 2) : x = y := by
  have hd := scalar_parity_prefix_dvd 1 (by decide) k x y he
  rcases lt_trichotomy x y with h|h|h
  · have := Int.le_of_dvd (show 0 < y-x by omega)
      (show (2:ℤ)^k ∣ y-x by rw [← neg_sub]; exact dvd_neg.mpr hd)
    omega
  · exact h
  · have := Int.le_of_dvd (show 0 < x-y by omega) hd
    omega

/-- Exact integer form of the moving lower barrier on the odd count.
Writing the threshold by cross multiplication also covers b > i. -/
theorem high_prefix {i b t : ℕ} {x : ℤ} (ht : t ≤ i) (hx : x.natAbs ≤ 2^i)
    (hy : 2^i < 2^b * (scalarOrbit 1 x t).natAbs) :
    2^t < 2^(b+1) * 3^visits 1 x t := by
  have ha := scalar_affine_bound (q:=1) (by decide) x t
  simp only [Int.natAbs_one, mul_one] at ha
  have hb : x.natAbs + 2^t ≤ 2 * 2^i := by
    have hp := Nat.pow_le_pow_right (by decide : 0 < 2) ht
    omega
  apply Nat.lt_of_mul_lt_mul_right (a:=2^i)
  calc
    2^t * 2^i < 2^t * (2^b * (scalarOrbit 1 x t).natAbs) :=
      Nat.mul_lt_mul_of_pos_left hy (by positivity)
    _ = 2^b * (2^t * (scalarOrbit 1 x t).natAbs) := by ring
    _ ≤ 2^b * (3^visits 1 x t * (x.natAbs + 2^t)) :=
      Nat.mul_le_mul_left _ (by omega)
    _ ≤ 2^b * (3^visits 1 x t * (2 * 2^i)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hb)
    _ = _ := by rw [pow_succ]; ring

theorem scalar_lower (x : ℤ) (t : ℕ) :
    (3:ℤ)^visits 1 x t * x ≤ 2^t * scalarOrbit 1 x t := by
  induction t with
  | zero => simp [visits,scalarOrbit]
  | succ t ih =>
    have hs : 3^(if scalarOrbit 1 x t % 2 = 0 then 0 else 1 : ℕ) *
        scalarOrbit 1 x t ≤ 2*scalarOrbit 1 x (t+1) := by
      rw [scalarOrbit,scalarStep]
      split <;> norm_num <;> omega
    rw [visits,pow_add,pow_succ]
    calc
      _ = 3^(if scalarOrbit 1 x t % 2 = 0 then 0 else 1 : ℕ) *
          (3^visits 1 x t * x) := by ring
      _ ≤ 3^(if scalarOrbit 1 x t % 2 = 0 then 0 else 1 : ℕ) *
          (2^t * scalarOrbit 1 x t) := mul_le_mul_of_nonneg_left ih (by positivity)
      _ ≤ _ := by rw [mul_left_comm, mul_assoc ((2:ℤ)^t)]; exact mul_le_mul_of_nonneg_left hs (by positivity)

theorem capped_prefix {J D t : ℕ} {x : ℤ} (hx : 2^J < 2^D*x)
    (hy : scalarOrbit 1 x t ≤ 2^J) : (3:ℤ)^visits 1 x t < 2^(t+D) := by
  have h := scalar_lower x t
  apply lt_of_mul_lt_mul_right _ (by positivity : 0 ≤ (2:ℤ)^J)
  calc
    _ < 3^visits 1 x t * (2^D*x) := mul_lt_mul_of_pos_left hx (by positivity)
    _ = 2^D*(3^visits 1 x t*x) := by ring
    _ ≤ 2^D*(2^t*scalarOrbit 1 x t) := mul_le_mul_of_nonneg_left h (by positivity)
    _ ≤ 2^D*(2^t*2^J) := mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left hy (by positivity)) (by positivity)
    _ = _ := by rw [pow_add]; ring

#print axioms row_injective
#print axioms shift_packing
#print axioms prefix_unique
#print axioms high_prefix
#print axioms capped_prefix

end ColoredCarry.VisitPacking
