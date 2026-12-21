import ColoredCarry.LatticeRuns

/-! A binary 2 × 2 × 2 tensor records failure of affine parity in a row.
Two strides with few failed rows give few mismatches at four times their
difference. A finite height estimate then forces a return.
See research/Window-defects.md. -/

namespace ColoredCarry.WindowDefects
open Finset WalshStep WalshWindow E8Section

/-- Subtract the affine interpolation through corners 0, 1, 2, 4 modulo two. -/
def residual (z : Grid) : Grid :=
  ![0,0,0,(z 0+z 1+z 2+z 3)%2,0,(z 0+z 1+z 4+z 5)%2,
    (z 0+z 2+z 4+z 6)%2,(z 1+z 2+z 4+z 7)%2]

theorem active (z : Grid) : ¬ Code z ↔ ∃ i, residual z i = 1 := by
  rw [show Code z ↔ Faces z from ⟨faces_of_code,code_of_faces⟩]
  unfold Faces
  constructor
  · intro h
    by_contra! hn
    have a := hn 3
    have b := hn 5
    have c := hn 6
    have d := hn 7
    simp [residual] at a b c d
    omega
  · rintro ⟨i,hi⟩ h
    fin_cases i <;> simp [residual] at hi <;> omega

def block {I : Type} [DecidableEq I] (g : I → Grid) (i j k : I) (u v w : Corner) : ℤ :=
  if i = j ∧ i = k then
    residual (g i) (Fin.ofNat 8 (4*(u.val/4)+2*(v.val/2%2)+w.val%2))
  else 0

/-- Restrict each of the three cube axes to the corresponding bit of
    one selected nonzero corner per active block. -/
theorem diagonal {I : Type} [DecidableEq I] (g : I → Grid) :
    ∃ f : I → Corner, ∀ i j k : I, ¬ Code (g i) →
      block g i j k (f i) (f j) (f k) = if i = j ∧ i = k then 1 else 0 := by
  classical
  have sel (i : I) : ∃ u, ¬ Code (g i) → residual (g i) u = 1 := by
    by_cases h : Code (g i)
    · exact ⟨0,fun no => (no h).elim⟩
    exact ((active _).mp h).imp fun _ a _ => a
  choose f hf using sel
  have combine : ∀ u : Corner, Fin.ofNat 8 (4*(u.val/4)+2*(u.val/2%2)+u.val%2) = u := by
    decide
  refine ⟨f,fun i j k h => ?_⟩
  unfold block
  split
  · rename_i e
    obtain ⟨rfl,rfl⟩ := e
    rw [combine,hf i h]
  · rfl

def miss (x : ℕ → ℤ) (p i : ℕ) : ℕ := if x i % 2 = x (i+p) % 2 then 0 else 1
def count (x : ℕ → ℤ) (p n : ℕ) : ℕ := ∑ i ∈ range n, miss x p i
local instance (z : Grid) : Decidable (Faces z) := by unfold Faces; infer_instance

def bad (x : ℕ → ℤ) (d t : ℕ) : ℕ :=
  if Faces (samples x d t) then 0 else 1
def failures (x : ℕ → ℤ) (d : ℕ) : ℕ := ∑ t ∈ range (2*d), bad x d t

theorem good (x : ℕ → ℤ) (d t : ℕ) : bad x d t = 0 ↔ Code (samples x d t) := by
  rw [show Code _ ↔ Faces (samples x d t) from ⟨faces_of_code,code_of_faces⟩]
  simp [bad]

variable {x : ℕ → ℤ} {p d k n : ℕ}

private theorem row_pair (x : ℕ → ℤ) (d i : ℕ) :
    miss x (4*d) i + miss x (4*d) (d+i) + miss x (4*d) (2*d+i) +
      miss x (4*d) (3*d+i) + miss x (4*d) (4*d+i) ≤
        5 * (bad x d i + bad x d (d+i)) := by
  by_cases a : bad x d i + bad x d (d+i) = 0
  · have h := (row_code _ _ _).mp ((good x d i).mp (by omega))
    have b := (row_code _ _ _).mp ((good x d (d+i)).mp (by omega))
    have h0 : 2 ∣ diff x d i := by
      rw [← slide]
      exact dvd_sub h.1 (by rw [Nat.add_comm]; exact b.1)
    rw [show d+i = i+d by omega] at b ⊢
    rw [show i+d+d = i+2*d by omega,show i+d+2*d = i+3*d by omega,
        show i+d+3*d = i+4*d by omega] at b
    rw [show 2*d+i = i+2*d by omega,show 3*d+i = i+3*d by omega,
        show 4*d+i = i+4*d by omega]
    unfold diff at h h0 b
    unfold miss
    split_ifs <;> omega
  · have le (t : ℕ) : miss x (4*d) t ≤ 1 := by unfold miss; split <;> omega
    have := le i
    have := le (d+i)
    have := le (2*d+i)
    have := le (3*d+i)
    have := le (4*d+i)
    omega

theorem five (x : ℕ → ℤ) (d : ℕ) : count x (4*d) (5*d) ≤ 5 * failures x d := by
  have sum := sum_le_sum (s:=range d) (fun i _ => row_pair x d i)
  simp only [sum_add_distrib, ← mul_sum] at sum
  unfold count failures
  rw [show 5*d = 4*d+d by omega, sum_range_add, show 4*d = 3*d+d by omega,
    sum_range_add _ (3*d), show 3*d = 2*d+d by omega, sum_range_add _ (2*d),
    show 2*d = d+d by omega, sum_range_add _ d, sum_range_add _ d]
  convert sum using 1
  ring_nf

private theorem subinterval (x : ℕ → ℤ) (p : ℕ) {a m n : ℕ} (h : a+m ≤ n) :
    (∑ i ∈ range m, miss x p (a+i)) ≤ count x p n := by
  have b : count x p (a+m) ≤ count x p n :=
    sum_le_sum_of_subset_of_nonneg (range_mono h) (fun _ _ _ => Nat.zero_le _)
  rw [count,sum_range_add] at b
  omega

/-- Two short lists of failures constrain a different, possibly much shorter lag. -/
theorem compare (h : 4*k+n ≤ 5*d) (x : ℕ → ℤ) :
    count x (4*k) n ≤ 5*(failures x d + failures x (d+k)) := by
  have t (i : ℕ) : miss x (4*k) i ≤ miss x (4*d) (4*k+i) + miss x (4*(d+k)) i := by
    unfold miss
    rw [show 4*k+i = i+4*k by omega,show i+4*k+4*d = i+4*(d+k) by omega]
    split_ifs <;> omega
  have a := sum_le_sum (s:=range n) (fun i _ => t i)
  rw [sum_add_distrib] at a
  have b := (subinterval x (4*d) h).trans (five x d)
  have c := (subinterval x (4*(d+k)) (show 0+n ≤ 5*(d+k) by omega)).trans (five x (d+k))
  simp only [Nat.zero_add] at c
  unfold count
  omega

variable {q : ℤ} {H : ℕ}

private theorem height (qp : 0 < q) (hx : ∀ i, x (i+1) = scalarStep q (x i))
    (pos : 0 < x 0) (seed : x 0+q ≤ 2^H) (t : ℕ) : x t+q ≤ 2^(H+t) := by
  induction t with
  | zero => exact seed
  | succ i ih =>
    have step : x (i+1)+q ≤ 2*(x i+q) := by
      rw [hx]
      have := LatticeRuns.positive qp hx pos i
      unfold scalarStep
      split <;> omega
    rw [← Nat.add_assoc,pow_succ]
    omega

private theorem one_miss (hq : q%2 = 1) (qp : 0 < q)
    (hx : ∀ i, x (i+1) = scalarStep q (x i)) (pos : 0 < x 0)
    (seed : x 0+q ≤ 2^H) {a : ℕ} (ne : x a ≠ x (a+p)) :
    1 ≤ ∑ i ∈ range (H+p+a), miss x p (a+i) := by
  by_contra! h
  have agrees (i : ℕ) (hi : i < H+p+a) : x (a+i) % 2 = x (a+p+i) % 2 := by
    have b : miss x p (a+i) ≤ ∑ j ∈ range (H+p+a), miss x p (a+j) :=
      single_le_sum (f:=fun j => miss x p (a+j)) (fun _ _ => Nat.zero_le _) (mem_range.mpr hi)
    rw [miss, show a+i+p = a+p+i by omega] at b
    split at b <;> omega
  have adv (t i : ℕ) : x (t+(i+1)) = scalarStep q (x (t+i)) := by rw [← Nat.add_assoc,hx]
  have z := (WalshSwitch.prefix_iff hq (fun i => x (a+i)) (fun i => x (a+p+i))
    (adv _) (adv _) _).mp agrees
  simp only [Nat.add_zero] at z
  have h1 := (height qp hx pos seed a).trans (pow_le_pow_right₀
    (by decide : (1:ℤ) ≤ 2) (show H+a ≤ H+p+a by omega))
  have h2 := height qp hx pos seed (a+p)
  rw [show H+(a+p) = H+p+a by omega] at h2
  have := LatticeRuns.positive qp hx pos a
  have := LatticeRuns.positive qp hx pos (a+p)
  rcases lt_or_gt_of_ne ne with lt|gt
  · have := Int.le_of_dvd (show 0 < -(x a - x (a+p)) by omega) (dvd_neg.mpr z)
    omega
  · have := Int.le_of_dvd (show 0 < x a - x (a+p) by omega) z
    omega

/-- Disjoint intervals [a, 2a+L) with L = H+p. -/
def cut (L : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => cut L j + (L+cut L j)

theorem length (L j : ℕ) : cut L j + L = 2^j * L := by
  induction j with
  | zero => simp [cut]
  | succ j ih => rw [cut, pow_succ',mul_assoc,← ih]; omega

theorem lower (hq : q%2 = 1) (qp : 0 < q) (hx : ∀ i, x (i+1) = scalarStep q (x i))
    (pos : 0 < x 0) (seed : x 0+q ≤ 2^H) (ne : ∀ t ≤ n, x t ≠ x (t+p))
    (j : ℕ) (h : cut (H+p) j ≤ n) : j ≤ count x p n := by
  have inc (i : ℕ) (hi : cut (H+p) i ≤ n) : i ≤ count x p (cut (H+p) i) := by
    induction i with
    | zero => omega
    | succ i ih =>
      rw [cut] at hi
      have a := ih (by omega)
      have b := one_miss hq qp hx pos seed (ne (cut (H+p) i) (by omega))
      rw [count,cut,sum_range_add]
      unfold count at a
      omega
  exact (inc j h).trans (sum_le_sum_of_subset_of_nonneg (range_mono h) (fun _ _ _ => Nat.zero_le _))

/-- The finite bound is meaningful at sparse defect counts.
    Only the two windows of lengths 2d and 2(d+k) are tested. -/
theorem sparse_forces_return (hq : q%2 = 1) (qp : 0 < q)
    (hx : ∀ i, x (i+1) = scalarStep q (x i)) (pos : 0 < x 0)
    (seed : x 0+q ≤ 2^H) (hk : 0 < k)
    (few : 2^(5*(failures x d + failures x (d+k))+1) * (H+4*k) ≤ 5*d+H) :
    ∃ t ≤ 5*d-4*k, t < t+4*k ∧ x t = x (t+4*k) := by
  let j := 5*(failures x d + failures x (d+k))+1
  have span := (length (H+4*k) j).le.trans few
  have hk' : 4*k ≤ 5*d := by omega
  by_contra! h
  have a := lower (n:=5*d-4*k) (p:=4*k) hq qp hx pos seed
    (fun t ht => h t ht (by omega)) j (by omega)
  have b := compare (show 4*k+(5*d-4*k) ≤ 5*d by omega) x
  unfold j at a
  omega

theorem sparse_known (hx : ∀ i, x (i+1) = scalarStep 1 (x i))
    (pos : 0 < x 0) (seed : x 0+1 ≤ 2^H)
    (few : 2^(5*(failures x d + failures x (d+1))+1) * (H+4) ≤ 5*d+H) :
    ∃ t ≤ 5*d-4, x t = 1 ∨ x t = 2 := by
  obtain ⟨t,ht,_,h⟩ := sparse_forces_return (d:=d) (k:=1) rfl (by decide) hx pos seed
    (by decide) few
  have adv (i : ℕ) : x (t+(i+1)) = scalarStep 1 (x (t+i)) := by rw [← Nat.add_assoc,hx]
  exact ⟨t,ht,(four_steps (x:=fun i => x (t+i)) adv (LatticeRuns.positive (by decide)
    hx pos _)).mp h⟩

#print axioms active
#print axioms diagonal
#print axioms compare
#print axioms sparse_forces_return
#print axioms sparse_known
end ColoredCarry.WindowDefects
