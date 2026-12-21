import ColoredCarry.ReturnTime
import ColoredCarry.Symbolic

/-! A common record for the two magnitudes of an Eisenstein orbit.
The low carry in either coordinate recovers the joint odd-odd bit.
No additional color or sign rows are required. -/

namespace ColoredCarry.LatticeWindow
open CarryWindow Hankel

def coord (z : Point) (i : Bool) := if i then z.2 else z.1
def low (z : Point) (i : Bool) := bit |coord z i| 0
def both (z : Point) := low z false * low z true
def active (z : Point) := low z false + low z true - both z
def initial (z : Point) (i : Bool) :=
  if coord z i < 0 then both z else low z i - both z

theorem low_mod (z : Point) (i : Bool) : low z i = coord z i % 2 := by
  simp only [low,bit,high,pow_zero,Int.ediv_one]
  rw [abs_eq_max_neg]
  omega

theorem active_binary (z : Point) : active z = 0 ∨ active z = 1 := by
  simp only [active,both,low_mod]
  rcases Int.emod_two_eq_zero_or_one (coord z false) with h | h <;> rw [h] <;> omega

theorem initial_binary (z : Point) (i : Bool) : initial z i = 0 ∨ initial z i = 1 := by
  cases i <;> simp only [initial,both,low_mod] <;>
    rcases Int.emod_two_eq_zero_or_one (coord z false) with h | h <;> rw [h] <;>
    split <;> omega

theorem sign_step (z : Point) (i : Bool) :
    coord (step z) i < 0 ↔ coord z i < 0 := by
  cases i <;> simp [coord,step] <;> split_ifs <;> omega

theorem sign_constant (z : Point) (i : Bool) (t : ℕ) :
    coord (orbit z t) i < 0 ↔ coord z i < 0 := by
  induction t with
  | zero => rfl
  | succ t ih => rw [orbit,sign_step,ih]

def adder (z : Point) (i : Bool) : Addition :=
  ⟨|coord z i|, active z, initial z i, active_binary z, initial_binary z i⟩

theorem magnitude_step (z : Point) (i : Bool) :
    |coord (step z) i| = (adder z i).out := by
  rcases z with ⟨x,y⟩
  have h1 := Int.emod_two_eq_zero_or_one x
  have h2 := Int.emod_two_eq_zero_or_one y
  cases i <;>
    simp [adder,Addition.out,active,initial,both,low_mod,coord,step] <;>
    rcases h1 with hx | hx <;> rcases h2 with hy | hy <;>
    simp [hx,hy,abs_eq_max_neg] <;> split_ifs <;> omega

def track (z : Point) (i : Bool) (t : ℕ) := adder (orbit z t) i

theorem track_update (z : Point) (i : Bool) (t : ℕ) :
    (track z i (t+1)).x = (track z i t).out := magnitude_step _ _

variable {K : Type} [Field K]

/-- The 4L bit streams, indexed by coordinate, state/carry tag and position. -/
def stream (K : Type) [Field K] (z : Point) (L : ℕ) (a : Bool × Bool × Fin L) :=
  record K (track z a.1) L a.2

def matrix (K : Type) [Field K] (z : Point) (L R k : ℕ) :=
  recorded (stream K z L) R k

abbrev Records (K : Type) (L : ℕ) := Bool → Bool × Fin L → ℕ → K

variable {L T : ℕ} {z : Point} {y : Records K L} {E : LinearRecurrence K}

/-- Recover the common odd-odd flag from one low carry. -/
def common (z : Point) (y : Records K L) : ℕ → K :=
  if coord z false < 0 then pad (y false) true 0
  else pad (y false) false 0 - pad (y false) true 0

def activation (z : Point) (y : Records K L) :=
  pad (y false) false 0 + pad (y true) false 0 - common z y

def seedCarry (z : Point) (y : Records K L) (i : Bool) :=
  if coord z i < 0 then common z y else pad (y i) false 0 - common z y

theorem initial_at (z : Point) (i : Bool) (t : ℕ) :
    initial (orbit z t) i = if coord z i < 0 then both (orbit z t)
      else low (orbit z t) i - both (orbit z t) := by
  unfold initial
  simp only [sign_constant]

private theorem pad_bits (hl : 0 < L)
    (hm : ∀ i a t, t ≤ T → y i a t = record K (track z i) L a t)
    (i : Bool) (t : ℕ) (ht : t ≤ T) : pad (y i) false 0 t = (low (orbit z t) i : K) := by
  simp [pad,hl,hm _ _ t ht,record,track,adder,low]

private theorem pad_carries (hl : 0 < L)
    (hm : ∀ i a t, t ≤ T → y i a t = record K (track z i) L a t)
    (i : Bool) (t : ℕ) (ht : t ≤ T) : pad (y i) true 0 t = (initial (orbit z t) i : K) := by
  simp [pad,hl,hm _ _ t ht,record,carry_zero,track,adder]

private theorem common_prefix (hl : 0 < L)
    (hm : ∀ i a t, t ≤ T → y i a t = record K (track z i) L a t)
    (t : ℕ) (ht : t ≤ T) : common z y t = (both (orbit z t) : K) := by
  unfold common
  split <;> rename_i h
  · rw [pad_carries hl hm _ _ ht,initial_at,ite_eq_left h]
  · rw [Pi.sub_apply,pad_bits hl hm _ _ ht,pad_carries hl hm _ _ ht,initial_at,ite_eq_right h]
    push_cast
    ring

private theorem common_solution (z : Point) (hy : ∀ i a, E.IsSolution (y i a)) :
    E.IsSolution (common z y) := by
  unfold common
  split
  · exact pad_solution (hy false) _ _
  · exact E.solSpace.sub_mem (pad_solution (hy false) _ _) (pad_solution (hy false) _ _)

/-- The low carry in each coordinate and the common activation are
determined by the three possible nonzero correction colors. -/
private theorem color_equations (hl : 0 < L)
    (hy : ∀ i a, E.IsSolution (y i a))
    (hm : ∀ i a t, t ≤ T → y i a t = record K (track z i) L a t)
    (hlen : E.order*(E.order+3)/2 ≤ T) :
    (∀ t, common z y t = pad (y false) false 0 t * pad (y true) false 0 t) ∧
    (∀ i t, pad (y i) true 0 t = seedCarry z y i t) := by
  constructor
  · refine (Quadratic.linear (common_solution z hy)).propagate
      (Quadratic.mul (pad_solution (hy false) false 0) (pad_solution (hy true) false 0)) hlen ?_
    intro t ht
    rw [common_prefix hl hm _ ht.le,pad_bits hl hm _ _ ht.le,
      pad_bits hl hm _ _ ht.le,both,Int.cast_mul]
  · intro i
    have hs : E.IsSolution (seedCarry z y i) := by
      unfold seedCarry
      split
      · exact common_solution z hy
      · exact E.solSpace.sub_mem (pad_solution (hy i) _ _) (common_solution z hy)
    apply (Quadratic.linear (pad_solution (hy i) true 0)).propagate (Quadratic.linear hs) hlen
    intro t ht
    rw [pad_carries hl hm _ _ ht.le,initial_at,seedCarry]
    split
    · exact (common_prefix hl hm _ ht.le).symm
    · rw [Pi.sub_apply,pad_bits hl hm _ _ ht.le,common_prefix hl hm _ ht.le,Int.cast_sub]

/-- With a common recurrence, verified low carries and both addition
laws persist. The two coordinates must be advanced together. -/
theorem fixed_width (hl : 0 < L) (hx : ∀ i t, t ≤ T → high (track z i t).x L = 0)
    (hy : ∀ i a, E.IsSolution (y i a))
    (hm : ∀ i a t, t ≤ T → y i a t = record K (track z i) L a t)
    (hlen : E.order*(E.order+3)/2 ≤ T) (t : ℕ) :
    ∀ i, Matches (y i) t (track z i t).x ∧ Reads (y i) t (track z i t) := by
  have ha : E.IsSolution (activation z y) := E.solSpace.sub_mem
    (E.solSpace.add_mem (pad_solution (hy false) false 0) (pad_solution (hy true) false 0))
    (common_solution z hy)
  have ha' (i : Bool) (t : ℕ) (ht : t ≤ T) : activation z y t = ((track z i t).a : K) := by
    change _ = (active (orbit z t) : K)
    rw [activation,Pi.sub_apply,Pi.add_apply,pad_bits hl hm _ _ ht,pad_bits hl hm _ _ ht,
      common_prefix hl hm _ ht,active,Int.cast_sub,Int.cast_add]
  have hg (i : Bool) := extend_gates (track_update z i) (hx i) (hy i) (hm i) ha (ha' i) hlen
  obtain ⟨hc,hs⟩ := color_equations hl hy hm hlen
  have advance (t : ℕ) (ih : ∀ i, Matches (y i) t (track z i t).x) :
      ∀ i, Matches (y i) (t+1) (track z i (t+1)).x ∧ Reads (y i) t (track z i t) := by
    have hb (i : Bool) : pad (y i) false 0 t = (low (orbit z t) i : K) := (ih i).2 0 hl
    have hh : common z y t = (both (orbit z t) : K) := by
      rw [hc,hb,hb,both,Int.cast_mul]
    intro i
    rw [track_update]
    apply (hg i).next (track z i t) (ih i)
    · change _ = (active (orbit z t) : K)
      rw [activation,Pi.sub_apply,Pi.add_apply,hb,hb,hh,active,Int.cast_sub,Int.cast_add]
    · change _ = (initial (orbit z t) i : K)
      rw [hs,initial_at,seedCarry]
      split
      · exact hh
      · rw [Pi.sub_apply,hb,hh,Int.cast_sub]

  have hall : ∀ i, Matches (y i) t (track z i t).x := by
    induction t with
    | zero => exact fun i => match_initial (d := track z i) (hx i 0 (Nat.zero_le _)) (hm i)
    | succ t ih => exact fun i => (advance t ih i).1
  exact fun i => ⟨hall i,(advance t hall i).2⟩

theorem recurrence_persists {R : ℕ} (E : LinearRecurrence K)
    (hl : 0 < L) (hR : E.order*(E.order+3)/2 ≤ R+E.order)
    (hx : ∀ i t, t ≤ R+E.order → |coord (orbit z t) i| < (2:ℤ)^L)
    (hf : ∀ a t, t ≤ R → stream K z L a (t+E.order) =
      ∑ j, E.coeffs j * stream K z L a (t+j.val)) :
    ∀ a, E.IsSolution (stream K z L a) := by
  choose w hw hfit using fun a => fit_prefix E (stream K z L a) (hf a)
  let y : Records K L := fun i a => w (i,a)
  have hy (i a) : E.IsSolution (y i a) := hw _
  have hm (i a t) (ht : t ≤ R+E.order) : y i a t = record K (track z i) L a t :=
    hfit (i,a) t ht
  have hz (i t) (ht : t ≤ R+E.order) : high (track z i t).x L = 0 :=
    Int.ediv_eq_zero_of_lt (abs_nonneg _) (hx i t ht)
  intro a
  have he : w a = stream K z L a := funext fun t => (fixed_width hl hz hy hm hR t a.1).2 a.2
  rw [← he]
  exact hw a

/-- Both recurrences and the width bound hold on the actual orbit. -/
theorem rank_defect_recurrence {R k : ℕ} (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ i t, t ≤ R+k → |coord (orbit z t) i| < (2:ℤ)^L)
    (hrank : (matrix K z L R k).rank ≤ k) :
    (∃ E : LinearRecurrence K, E.order ≤ k ∧ ∀ a, E.IsSolution (stream K z L a)) ∧
    ∀ t i, high |coord (orbit z t) i| L = 0 := by
  obtain ⟨E,he,hlen,w,hw,hfit⟩ := fit_recorded (stream K z L) hR hrank
  let y : Records K L := fun i a => w (i,a)
  have hy (i a) : E.IsSolution (y i a) := hw _
  have hm (i a t) (ht : t ≤ R+E.order) : y i a t = record K (track z i) L a t :=
    hfit (i,a) t ht
  have hz (i t) (ht : t ≤ R+E.order) : high (track z i t).x L = 0 :=
    Int.ediv_eq_zero_of_lt (abs_nonneg _) (hx i t (by omega))
  refine ⟨⟨E,he,fun a => ?_⟩, fun t i => (fixed_width hl hz hy hm hlen t i).1.1⟩
  have h : w a = stream K z L a :=
    funext fun t => (fixed_width hl hz hy hm hlen t a.1).2 a.2
  rw [← h]
  exact hw _

/-- Actual colored orbit, all sign sectors, any field. -/
theorem rank_defect_returns {R k : ℕ} (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ i t, t ≤ R+k → |coord (orbit z t) i| < (2:ℤ)^L)
    (hrank : (matrix K z L R k).rank ≤ k) : EventuallyPeriodic z := by
  have hz := (rank_defect_recurrence hl hR hx hrank).2
  have hbound (t : ℕ) (i : Bool) : |coord (orbit z t) i| < (2:ℤ)^L :=
    (bound_of_high (hz t i)).2
  let f (t : ℕ) (i : Bool) : Fin (2^L) :=
    ⟨|coord (orbit z t) i|.toNat, (Int.toNat_lt (abs_nonneg _)).mpr
      (by push_cast; exact hbound t i)⟩
  obtain ⟨s,t,hst,heq⟩ := Finite.exists_ne_map_eq_of_infinite f
  have hc (i : Bool) : coord (orbit z s) i = coord (orbit z t) i := by
    have ht : |coord (orbit z s) i|.toNat = |coord (orbit z t) i|.toNat :=
      congrArg Fin.val (congrFun heq i)
    have hs := sign_constant z i s
    have hu := sign_constant z i t
    simp only [abs_eq_max_neg] at ht
    omega
  have h : orbit z s = orbit z t := Prod.ext (hc false) (hc true)
  rcases lt_or_gt_of_ne hst with h' | h'
  · exact ⟨s,t,h',h⟩
  · exact ⟨t,s,h',h.symm⟩

/-- Reading all low bits is injective in any field for magnitudes
bounded by the chosen width. -/
private theorem bits_injective {x y : ℤ} (hx : high x L = 0) (hy : high y L = 0)
    (hb : ∀ j < L, (bit x j : K) = (bit y j : K)) : x = y := by
  suffices aux : ∀ l ≤ L, high x l = high y l → x = y from aux L le_rfl (hx.trans hy.symm)
  intro l
  induction l with
  | zero => intro _ h; simpa [high] using h
  | succ l ind =>
    intro hl ht
    rw [high_succ,high_succ] at ht
    have b := hb l (by omega)
    have bitEq : bit x l = bit y l := by
      rcases bit_binary x l with h1 | h1 <;> rcases bit_binary y l with h2 | h2 <;>
        simp [h1,h2] at b ⊢
    unfold bit at bitEq
    exact ind (by omega) (by omega)

theorem kernel_stable {R k : ℕ} (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ i t, t ≤ R+k → |coord (orbit z t) i| < (2:ℤ)^L)
    {v : Fin (k+1) → K} (hv : (matrix K z L R k).mulVec v = 0) (S : ℕ) :
    (matrix K z L S k).mulVec v = 0 := by
  by_cases hv0 : v = 0
  · simp [hv0]
  obtain ⟨E,he,hs⟩ :=
    (rank_defect_recurrence hl hR hx (rank_defect_of_relation hv hv0)).1
  have : 2*k ≤ k*(k+1) := by cases k <;> nlinarith
  exact extend_rows (R := R) (by omega : E.order ≤ R+1) hs hv S

/-- The point at the specified delay already belongs to a lattice cycle. -/
theorem rank_defect_cycle {R k : ℕ} (hl : 0 < L) (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ i t, t ≤ R+k → |coord (orbit z t) i| < (2:ℤ)^L)
    (hrank : (matrix K z L R k).rank ≤ k) :
    ∃ p : ℕ, 0 < p ∧ orbit z (k+p) = orbit z k := by
  obtain ⟨s,t,hst,hrep⟩ := rank_defect_returns hl hR hx hrank
  obtain ⟨⟨E,he,hs⟩,hz⟩ := rank_defect_recurrence hl hR hx hrank
  let p := t-s
  have hc (i : Bool) : coord (orbit z (k+p)) i = coord (orbit z k) i := by
    have hmag : |coord (orbit z (k+p)) i| = |coord (orbit z k) i| := by
      apply bits_injective (K := K) (hz (k+p) i) (hz k i)
      intro j hj
      let f := stream K z L (i,false,⟨j,hj⟩)
      have hf : E.IsSolution f := hs _
      have hd : E.IsSolution (shift f p - f) :=
        E.solSpace.sub_mem (shift_solution E hf p) hf
      have ht (n : ℕ) (hn : s ≤ n) : (shift f p - f) n = 0 := by
        have h := repeat_persists hrep (n-s)
        rw [Nat.add_sub_of_le hn, show t+(n-s)=n+p by unfold p; omega] at h
        simp [shift,f,stream,record,track,h]
      exact sub_eq_zero.mp (zero_after_order hd ht k he)
    have h0 := sign_constant z i (k+p)
    have h1 := sign_constant z i k
    rw [abs_eq_max_neg,abs_eq_max_neg] at hmag
    omega
  exact ⟨p,by unfold p; omega,Prod.ext (hc false) (hc true)⟩

/-- The expanding line supplies a family of full-rank matrices. -/
theorem expanding_full_rank {m : ℤ} (hm : 0 < m) {R k : ℕ} (hl : 0 < L)
    (hR : k*(k+1)/2 ≤ R)
    (hx : ∀ i t, t ≤ R+k → |coord (orbit (m,-1-m) t) i| < (2:ℤ)^L) :
    (matrix K (m,-1-m) L R k).rank = k+1 := by
  apply le_antisymm (Matrix.rank_le_card_width _ |>.trans (by simp))
  by_contra! h
  exact expanding_line_not_periodic hm (rank_defect_returns hl hR hx (Nat.le_of_lt_succ h))

#print axioms sign_constant
#print axioms magnitude_step
#print axioms fixed_width
#print axioms recurrence_persists
#print axioms rank_defect_recurrence
#print axioms kernel_stable
#print axioms rank_defect_cycle
#print axioms rank_defect_returns
#print axioms expanding_full_rank

end ColoredCarry.LatticeWindow
