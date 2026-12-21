import ColoredCarry.MixedShifts

/-! A vanished third mixed difference of the input and the output
forces balanced parities on an eight-state grid. The two lists of four
are the positive and negative corners of the alternating sum. -/

namespace ColoredCarry.CubeParity
open Finset

def side (x : Fin 4 → ℤ) (a : ℤ) := univ.filter (fun i => x i % 2 = a)

def mass (q : ℤ) (x : Fin 4 → ℤ) (a : ℤ) :=
  ∑ i ∈ side x a, (2*x i + q)

theorem odd_mass {q : ℤ} (hq : q % 2 = 1) (x : Fin 4 → ℤ) :
    mass q x 1 = 2*(∑ i, scalarStep q (x i)) - ∑ i, x i := by
  rw [mass, side, sum_filter, mul_sum, ← sum_sub_distrib]
  apply sum_congr rfl
  intro i _
  unfold scalarStep
  split_ifs <;> omega

theorem split_mass (q : ℤ) (x : Fin 4 → ℤ) :
    mass q x 0 + mass q x 1 = 2*(∑ i, x i) + 4*q := by
  have h : ∑ _ : Fin 4, q = 4*q := by simp
  rw [mass, mass, side, side, sum_filter, sum_filter, ← sum_add_distrib, mul_sum,
      ← h, ← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  split_ifs <;> omega

private theorem mass_mod {q : ℤ} (x : Fin 4 → ℤ) (a : ℤ) :
    4 ∣ mass q x a - ((side x a).card : ℤ) * (2*a + q) := by
  have h : ∑ _ ∈ side x a, (2*a+q) = ((side x a).card : ℤ)*(2*a+q) := by simp
  rw [mass, ← h, ← sum_sub_distrib]
  apply dvd_sum
  intro i hi
  have hxa := (mem_filter.mp hi).2
  omega

private theorem mass_pos {q : ℤ} (hq : 0 < q) {x : Fin 4 → ℤ} (hx : ∀ i, 0 < x i)
    {a : ℤ} (h : 0 < (side x a).card) : 0 < mass q x a :=
  sum_pos (fun i _ => by have := hx i; omega) (card_pos.mp h)

private theorem same_size {q a : ℤ} (hq : 0 < q) (ho : q % 2 = 1)
    {x y : Fin 4 → ℤ} (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (hm : mass q x a = mass q y a) : (side x a).card = (side y a).card := by
  have mod : (4:ℤ) ∣ (((side x a).card : ℤ) - (side y a).card) * (2*a+q) := by
    have hm1 := mass_mod (q := q) x a
    have hm2 := mass_mod (q := q) y a
    rw [sub_mul]
    omega
  have hd : (4:ℤ) ∣ (((side x a).card : ℤ) - (side y a).card) := by
    let d : ℤ := (side x a).card - ((side y a).card : ℤ)
    change (4:ℤ) ∣ d
    change (4:ℤ) ∣ d * (2*a+q) at mod
    have h : (2*a+q) % 4 = 1 ∨ (2*a+q) % 4 = 3 := by omega
    rw [Int.dvd_iff_emod_eq_zero, Int.mul_emod] at mod
    rcases h with h | h <;> rw [h] at mod <;> omega
  have hsmall (f : Fin 4 → ℤ) : (side f a).card ≤ 4 := by
    simpa using card_le_univ (side f a)
  have h1 := hsmall x
  have h2 := hsmall y
  by_cases h : (side x a).card = 0
  · have hzero : mass q x a = 0 := by simp [mass,card_eq_zero.mp h]
    by_contra hn
    have := mass_pos hq hy (show 0 < (side y a).card by omega)
    omega
  by_cases h' : (side y a).card = 0
  · have hzero : mass q y a = 0 := by simp [mass,card_eq_zero.mp h']
    have := mass_pos hq hx (show 0 < (side x a).card by omega)
    omega
  omega

private theorem no_one {q a : ℤ} {x y : Fin 4 → ℤ}
    (hd : ∀ i j, x i ≠ y j) (hm : mass q x a = mass q y a)
    (hs : (side x a).card = (side y a).card) : (side x a).card ≠ 1 := by
  intro h
  obtain ⟨i,hi⟩ := card_eq_one.mp h
  obtain ⟨j,hj⟩ := card_eq_one.mp (hs.symm.trans h)
  simp only [mass,hi,hj,sum_singleton] at hm
  exact hd i j (by omega)

private theorem count_bit (x : Fin 4 → ℤ) : (∑ i, x i % 2) = ((side x 1).card : ℤ) := by
  have h : ∑ _ ∈ side x 1, (1:ℤ) = ((side x 1).card : ℤ) := by simp
  rw [← h, side, sum_filter]
  exact sum_congr rfl fun i _ => by split <;> omega

/-- The parity counts on the two diagonals agree and are even.
This uses only disjointness between diagonals. -/
theorem cube {q : ℤ} (hq : 0 < q) (ho : q % 2 = 1)
    {x y : Fin 4 → ℤ} (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (hd : ∀ i j, x i ≠ y j) (hin : ∑ i, x i = ∑ i, y i)
    (hout : ∑ i, scalarStep q (x i) = ∑ i, scalarStep q (y i)) :
    (∑ i, x i % 2) = (∑ i, y i % 2) ∧
    4 ∣ (∑ i, x i % 2) + (∑ i, y i % 2) := by
  have h1 : mass q x 1 = mass q y 1 := by rw [odd_mass ho, odd_mass ho, hin, hout]
  have h0 : mass q x 0 = mass q y 0 := by
    have := split_mass q x
    have := split_mass q y
    omega
  have e0 := same_size hq ho hx hy h0
  have e1 := same_size hq ho hx hy h1
  have n0 := no_one hd h0 e0
  have n1 := no_one hd h1 e1
  have h : (side x 0).card + (side x 1).card = 4 := by
    have he : side x 1 = univ.filter (fun i => ¬ x i % 2 = 0) := by
      ext i
      simp [side]
      omega
    rw [he,side,card_filter_add_card_filter_not]
    simp
  rw [count_bit, count_bit]
  omega

/-- Any face lying in a direction with at least three levels has even
parity sum, using the three parallel faces in pairs. -/
theorem face {a b c : ℤ} (hab : 4 ∣ a+b) (hac : 4 ∣ a+c) (hbc : 4 ∣ b+c) :
    2 ∣ a := by omega

/-- A rectangle and its image under a checkerboard of two distinct
multipliers can both be additive only if the opposite entries cancel.
Here the entries are differences in a third, inactive direction. -/
theorem opposite {a b c d m n : ℤ} (hne : m ≠ n) (h : a+d = b+c)
    (h' : m*a + m*d = n*b + n*c) : a = -d ∧ b = -c := by
  have hzero : (m-n)*(a+d) = 0 := by
    rw [sub_mul, mul_add, h', h, mul_add, sub_self]
  have hsum := (mul_eq_zero.mp hzero).resolve_left (sub_ne_zero.mpr hne)
  omega

/-- A difference along one coordinate is constant when another
coordinate changes the multiplier while that first one does not. -/
theorem unchanged {a b c d m n : ℤ} (hne : m ≠ n) (h : a+d = b+c)
    (h' : m*a + n*d = m*b + n*c) : a = b ∧ c = d := by
  have hzero : (m-n)*(a-b) = 0 := by
    rw [sub_mul]
    calc
      _ = m*(a-b) - n*(c-d) := by rw [show a-b = c-d by omega]
      _ = 0 := by rw [mul_sub,mul_sub]; omega
  have hsum := (mul_eq_zero.mp hzero).resolve_left (sub_ne_zero.mpr hne)
  omega

private theorem scale_difference (a : ℕ → ℕ) (d : ℕ → ℤ) (n : ℕ)
    (h : ∀ t < n, 2*d (t+1) = 3^(a t)*d t) :
    2^n * |d n| = 3^(∑ t ∈ range n, a t) * |d 0| := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hs : 2 * |d (n+1)| = 3^(a n)*|d n| := by
      simpa [abs_mul,abs_pow] using congrArg abs (h n (by omega))
    rw [pow_succ,mul_assoc,hs,sum_range_succ,pow_add]
    rw [mul_left_comm, ih (fun t ht => h t (by omega))]
    ring

/-- The two boundary magnitudes suffice to compare odd counts. -/
theorem equal_block_counts (a b : ℕ → ℕ) (d e : ℕ → ℤ) (n : ℕ)
    (hd : ∀ t < n, 2*d (t+1) = 3^(a t)*d t)
    (he : ∀ t < n, 2*e (t+1) = 3^(b t)*e t)
    (h0 : |d 0| = |e 0|) (hn : |d n| = |e n|) (hne : d 0 ≠ 0) :
    (∑ t ∈ range n, a t) = ∑ t ∈ range n, b t := by
  have hh := scale_difference b e n he
  rw [← h0,← hn,scale_difference a d n hd] at hh
  have hp := mul_right_cancel₀ (abs_ne_zero.mpr hne) hh
  exact (pow_right_strictMono₀ (show (1:ℤ) < 3 by decide)).injective hp

/-- Sum whole equally weighted time intervals over all grid levels. -/
theorem grid_divisibility {ι : Type} [Fintype ι] [Nonempty ι] (a : ι → ℕ → ℕ) (g : ℕ)
    (he : ∀ i j : ι, (∑ t ∈ range g, a i t) = ∑ t ∈ range g, a j t) :
    Fintype.card ι ∣ ∑ i, ∑ t ∈ range g, a i t := by
  obtain ⟨j⟩ := ‹Nonempty ι›
  refine ⟨∑ t ∈ range g, a j t, ?_⟩
  exact (sum_congr rfl fun i _ => he i j).trans (by simp)

#print axioms opposite
#print axioms unchanged
#print axioms equal_block_counts
#print axioms grid_divisibility
#print axioms cube
#print axioms face

end ColoredCarry.CubeParity
