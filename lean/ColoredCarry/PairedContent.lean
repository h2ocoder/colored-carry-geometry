import ColoredCarry.SparseCarry

/-!
# Paired-window carry content

Manuscript `paper/colored_carry_geometry.tex`, Section "Rigidity of paired
projective windows", theorem "Paired-window carry content" (lines 1971–2005).
`SparseCarry.lean` has the one-stretch core `Circuit.scale`.  This file proves
the rest of the theorem in the same model.

Model (as in `SparseCarry.no_three_consecutive_copies`).  A window of `b`
consecutive fully flanked circuits is given by sequences `w i` (expanding words,
labels `≥ 2`), `v i` (contraction lengths), `y i` (normalized valleys), `z i`
(normalized peaks) with `Circuit (w i) (v i) (y i) (z i) (y (i+1))` for `i < b`.
Its paired record is the sequence of pairs `(valleyCoord, peakCoord)`, and its
carry content is the greatest common divisor of the carries `carry (w i)`,
`i < b`.

* `shift_bounds`: the shift `p = c/(N - D)` of a word with labels `≥ 2` lies in
  `(1/3, 1]` (manuscript line 1951), in the form `c ≤ N - D < 3c`;
  `carry_pos`.
* `paired_window_content`: two windows with the same paired record differ on
  valleys, peaks and carries by a common scale `λ = h/k` in lowest terms, with
  `h, k` prime to six and `1/3 < λ < 3`; `k` divides the carry content of the
  first window and `h` that of the second; either `h = k = 1` or `h, k ≥ 5`
  (`five_le_of_differ`: the second case holds as soon as one pair of
  corresponding endpoints differs).
* `content_one_unique`: a window with carry content one has no other integral
  realization of its paired record.
* `consecutive_copies_content`: if a record of `b` circuits occurs `L ≥ 2`
  consecutive times, the carries of copy `j` are `λ^j` times those of copy `0`;
  hence `k^(L-1)` divides the first content, `h^(L-1)` the last, and if the
  first two copies start at different valleys both contents are at least
  `5^(L-1)`.

By `SparseCarry.no_three_consecutive_copies` the hypothesis "the copies start at
different valleys" cannot hold for `L ≥ 3`, so the last clause of
`consecutive_copies_content` has content only for `L = 2` (the manuscript says
so at lines 2266–2268).  The divisibility clauses do not use that hypothesis.

* `two_child_card_le`, `valleys_twoChild`, `valley_packing`,
  `valley_packing_clog`: the packing bound for the realizations of one paired
  record (manuscript lines 2269–2278): the valleys of circuits with one pair of
  projective coordinates have the two-child ternary property, and at most
  `2^max(0, ⌈log₃(L/3^u)⌉)` of them, all divisible by `3^u`, lie in a half-open
  interval of width `L`.

Not formalized: the table of exact clocks (lines 1955–1969), which the proofs
here do not need; the sentence about the minimal cyclic period of a primitive
cycle (lines 2007–2009).
-/

namespace ColoredCarry.PairedContent

open Finset
open ColoredCarry.SparseCarry

/-! ## The shift bounds -/

private theorem three_mul_two_pow_le (k : ℕ) : 3 * (2 : ℤ) ^ (k + 1) ≤ 2 * 3 ^ (k + 1) := by
  have h : (2 : ℤ) ^ k ≤ 3 ^ k := pow_le_pow_left₀ (by norm_num) (by norm_num) k
  rw [pow_succ, pow_succ]
  linarith

/-- **The shift bounds** (manuscript line 1951, `p = c/(N - D) ∈ (1/3, 1]`): for
a word with all labels `≥ 2`, `c ≤ N - D ≤ 3c`, and `N - D < 3c` if the word is
nonempty. -/
theorem shift_bounds : ∀ w : List ℕ, (∀ a ∈ w, 2 ≤ a) →
    carry w ≤ 3 ^ w.sum - 2 ^ (w.sum + w.length) ∧
      (3 : ℤ) ^ w.sum - 2 ^ (w.sum + w.length) ≤ 3 * carry w ∧
      (w ≠ [] → (3 : ℤ) ^ w.sum - 2 ^ (w.sum + w.length) < 3 * carry w)
  | [], _ => by simp
  | a :: t, hw => by
    obtain ⟨ih1, ih2, -⟩ := shift_bounds t (fun x hx => hw x (List.mem_cons_of_mem a hx))
    have ha : 2 ≤ a := hw a List.mem_cons_self
    obtain ⟨k, rfl⟩ : ∃ k, a = k + 2 := ⟨a - 2, by omega⟩
    have hAB := three_mul_two_pow_le k
    have hX : (0 : ℤ) < 3 ^ t.sum := by positivity
    have hB : (0 : ℤ) < 2 ^ (k + 1) := by positivity
    have e1 : carry ((k + 2) :: t) =
        3 ^ t.sum * (3 ^ (k + 1) - 2 ^ (k + 1)) + 4 * 2 ^ (k + 1) * carry t := by
      rw [carry_cons, runCarry]
      have e : k + 2 - 1 = k + 1 := by omega
      rw [e]
      ring
    have e2 : (3 : ℤ) ^ ((k + 2) :: t).sum -
          2 ^ (((k + 2) :: t).sum + ((k + 2) :: t).length) =
        3 * 3 ^ (k + 1) * 3 ^ t.sum - 4 * 2 ^ (k + 1) * 2 ^ (t.sum + t.length) := by
      simp only [List.sum_cons, List.length_cons]
      ring
    rw [e1, e2]
    generalize (3 : ℤ) ^ t.sum = X at *
    generalize (2 : ℤ) ^ (t.sum + t.length) = Y at *
    generalize (3 : ℤ) ^ (k + 1) = A at *
    generalize (2 : ℤ) ^ (k + 1) = B at *
    generalize carry t = c at *
    have h4B : (0 : ℤ) ≤ 4 * B := by linarith
    have p1 := mul_le_mul_of_nonneg_left ih1 h4B
    have p2 := mul_le_mul_of_nonneg_left ih2 h4B
    have p3 := mul_le_mul_of_nonneg_right hAB hX.le
    have p4 := mul_pos hB hX
    refine ⟨by nlinarith, by nlinarith, fun _ => by nlinarith⟩

/-- The carry of a nonempty word with labels `≥ 2` is positive. -/
theorem carry_pos {w : List ℕ} (hne : w ≠ []) (hw : ∀ a ∈ w, 2 ≤ a) : 0 < carry w := by
  obtain ⟨h1, -, h3⟩ := shift_bounds w hw
  have := h3 hne
  linarith

/-! ## The common scale along a window -/

/-- Along two windows with the same paired record the ratios of corresponding
valleys, peaks and carries are all equal to the ratio of the first carries. -/
theorem scale_chain (b : ℕ) (w w' : ℕ → List ℕ) (v v' : ℕ → ℕ) (y z y' z' : ℕ → ℤ)
    (hC : ∀ i < b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hC' : ∀ i < b, Circuit (w' i) (v' i) (y' i) (z' i) (y' (i + 1)))
    (hrec : ∀ i < b, valleyCoord (w i) (y i) = valleyCoord (w' i) (y' i) ∧
      peakCoord (w i) (z i) = peakCoord (w' i) (z' i)) (hb : 1 ≤ b) :
    (∀ i, i ≤ b → carry (w 0) * y' i = carry (w' 0) * y i) ∧
      ∀ i, i < b → carry (w 0) * carry (w' i) = carry (w' 0) * carry (w i) ∧
        carry (w 0) * z' i = carry (w' 0) * z i := by
  have sc : ∀ i < b, (w i).sum = (w' i).sum ∧ (w i).length = (w' i).length ∧ v i = v' i ∧
      y i * carry (w' i) = y' i * carry (w i) ∧ z i * carry (w' i) = z' i * carry (w i) ∧
      y (i + 1) * carry (w' i) = y' (i + 1) * carry (w i) := fun i hi =>
    Circuit.scale (hC i hi) (hC' i hi) (hrec i hi).1 (hrec i hi).2
  have A : ∀ i, i ≤ b → carry (w 0) * y' i = carry (w' 0) * y i := by
    intro i
    induction i with
    | zero =>
      intro _
      obtain ⟨-, -, -, E1, -, -⟩ := sc 0 (by omega)
      linear_combination -E1
    | succ i ih =>
      intro hi
      have IH := ih (by omega)
      obtain ⟨-, -, -, E1, -, E3⟩ := sc i (by omega)
      have hyi : y i ≠ 0 := (hC i (by omega)).y_ne
      have hci : carry (w i) ≠ 0 := (hC i (by omega)).carry_ne_zero
      have e : (carry (w 0) * y' (i + 1) - carry (w' 0) * y (i + 1)) *
          (y i * carry (w i)) = 0 := by
        linear_combination (-(carry (w 0) * y i)) * E3 + (carry (w 0) * y (i + 1)) * E1 +
          (y (i + 1) * carry (w i)) * IH
      exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right (mul_ne_zero hyi hci))
  refine ⟨A, fun i hi => ?_⟩
  obtain ⟨-, -, -, E1, E2, -⟩ := sc i hi
  have Ai := A i hi.le
  have hyi : y i ≠ 0 := (hC i hi).y_ne
  have hci : carry (w i) ≠ 0 := (hC i hi).carry_ne_zero
  have Bi : carry (w 0) * carry (w' i) = carry (w' 0) * carry (w i) := by
    have e : (carry (w 0) * carry (w' i) - carry (w' 0) * carry (w i)) * y i = 0 := by
      linear_combination carry (w 0) * E1 + carry (w i) * Ai
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right hyi)
  refine ⟨Bi, ?_⟩
  have e : (carry (w 0) * z' i - carry (w' 0) * z i) * carry (w i) = 0 := by
    linear_combination z i * Bi - carry (w 0) * E2
  exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right hci)

private theorem eq_one_of_lt_three {a c : ℕ} (ha : 0 < a) (h6 : a.Coprime 6) (hlt : a < 3 * c)
    (hc : c = 1) : a = 1 := by
  subst hc
  revert h6
  interval_cases a <;> decide

private theorem five_le_of_coprime_six {a : ℕ} (ha : 0 < a) (h6 : a.Coprime 6) (h1 : a ≠ 1) :
    5 ≤ a := by
  by_contra hlt
  have h4 : a ≤ 4 := by omega
  revert h6 h1
  interval_cases a <;> decide

/-- **Paired-window carry content** (manuscript lines 1971–1979 and
1988–1996).  Two windows of `b ≥ 1` consecutive fully flanked circuits with the
same sequence of paired projective coordinates differ on their valleys, peaks
and carries by a common positive rational scale `λ = h/k` in lowest terms:
`k y'_i = h y_i`, `k z'_i = h z_i`, `k c'_i = h c_i`.  Both `h` and `k` are
prime to six, `1/3 < λ < 3`, `k` divides the greatest common divisor of the
carries of the first window and `h` that of the second.  Either `h = k = 1`
(the two windows coincide) or `h, k ≥ 5`; see `five_le_of_differ` for "if their
endpoints differ, then `h, k ≥ 5`". -/
theorem paired_window_content (b : ℕ) (hb : 1 ≤ b) (w w' : ℕ → List ℕ) (v v' : ℕ → ℕ)
    (y z y' z' : ℕ → ℤ)
    (hC : ∀ i < b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hC' : ∀ i < b, Circuit (w' i) (v' i) (y' i) (z' i) (y' (i + 1)))
    (hrec : ∀ i < b, valleyCoord (w i) (y i) = valleyCoord (w' i) (y' i) ∧
      peakCoord (w i) (z i) = peakCoord (w' i) (z' i)) :
    ∃ h k : ℕ, 0 < h ∧ 0 < k ∧ h.Coprime k ∧ h.Coprime 6 ∧ k.Coprime 6 ∧
      h < 3 * k ∧ k < 3 * h ∧
      (∀ i ≤ b, (k : ℤ) * y' i = h * y i) ∧
      (∀ i < b, (k : ℤ) * z' i = h * z i ∧ (k : ℤ) * carry (w' i) = h * carry (w i)) ∧
      (k : ℤ) ∣ (range b).gcd (fun i => carry (w i)) ∧
      (h : ℤ) ∣ (range b).gcd (fun i => carry (w' i)) ∧
      ((h = 1 ∧ k = 1) ∨ (5 ≤ h ∧ 5 ≤ k)) := by
  obtain ⟨A, B⟩ := scale_chain b w w' v v' y z y' z' hC hC' hrec hb
  have h0 := hC 0 (by omega)
  have h0' := hC' 0 (by omega)
  obtain ⟨hS, hLen, -, -, -, -⟩ :=
    Circuit.scale h0 h0' (hrec 0 (by omega)).1 (hrec 0 (by omega)).2
  have p0 : 0 < carry (w 0) := carry_pos h0.ne_nil h0.two_le
  have p0' : 0 < carry (w' 0) := carry_pos h0'.ne_nil h0'.two_le
  obtain ⟨sb1, -, sb3⟩ := shift_bounds (w 0) h0.two_le
  obtain ⟨sb1', -, sb3'⟩ := shift_bounds (w' 0) h0'.two_le
  have sb3 := sb3 h0.ne_nil
  have sb3' := sb3' h0'.ne_nil
  rw [← hS, ← hLen] at sb1' sb3'
  have g6 := carry_gcd_six h0.ne_nil h0.two_le
  have g6' := carry_gcd_six h0'.ne_nil h0'.two_le
  obtain ⟨m, hm⟩ : ∃ m : ℕ, carry (w 0) = m :=
    ⟨(carry (w 0)).toNat, (Int.toNat_of_nonneg p0.le).symm⟩
  obtain ⟨m', hm'⟩ : ∃ m' : ℕ, carry (w' 0) = m' :=
    ⟨(carry (w' 0)).toNat, (Int.toNat_of_nonneg p0'.le).symm⟩
  rw [hm] at p0 sb1 sb3 g6 A B
  rw [hm'] at p0' sb1' sb3' g6' A B
  have mpos : 0 < m := by exact_mod_cast p0
  have mpos' : 0 < m' := by exact_mod_cast p0'
  have c6 : m.Coprime 6 := by
    have e : Int.gcd (m : ℤ) ((6 : ℕ) : ℤ) = 1 := g6
    rwa [Int.gcd_natCast_natCast] at e
  have c6' : m'.Coprime 6 := by
    have e : Int.gcd (m' : ℤ) ((6 : ℕ) : ℤ) = 1 := g6'
    rwa [Int.gcd_natCast_natCast] at e
  have lt1 : m' < 3 * m := by
    have : (m' : ℤ) < 3 * m := by linarith
    exact_mod_cast this
  have lt2 : m < 3 * m' := by
    have : (m : ℤ) < 3 * m' := by linarith
    exact_mod_cast this
  obtain ⟨h, k, hcop, hh, hk⟩ := Nat.exists_coprime m' m
  have gpos : 0 < Nat.gcd m' m := Nat.gcd_pos_of_pos_right _ mpos
  generalize Nat.gcd m' m = g at hh hk gpos
  subst hh hk
  have hpos : 0 < h := Nat.pos_of_mul_pos_right mpos'
  have kpos : 0 < k := Nat.pos_of_mul_pos_right mpos
  have h6 : h.Coprime 6 := Nat.Coprime.coprime_dvd_left (Dvd.intro _ rfl) c6'
  have k6 : k.Coprime 6 := Nat.Coprime.coprime_dvd_left (Dvd.intro _ rfl) c6
  have hlt : h < 3 * k := by
    have : h * g < 3 * k * g := by
      calc h * g < 3 * (k * g) := lt1
        _ = 3 * k * g := by ring
    exact Nat.lt_of_mul_lt_mul_right this
  have klt : k < 3 * h := by
    have : k * g < 3 * h * g := by
      calc k * g < 3 * (h * g) := lt2
        _ = 3 * h * g := by ring
    exact Nat.lt_of_mul_lt_mul_right this
  have gne : (g : ℤ) ≠ 0 := by exact_mod_cast gpos.ne'
  have cancel : ∀ X X' : ℤ, ((k * g : ℕ) : ℤ) * X' = ((h * g : ℕ) : ℤ) * X →
      (k : ℤ) * X' = h * X := by
    intro X X' e
    push_cast at e
    have e' : ((k : ℤ) * X' - h * X) * g = 0 := by linear_combination e
    exact sub_eq_zero.mp ((mul_eq_zero.mp e').resolve_right gne)
  have Ay : ∀ i ≤ b, (k : ℤ) * y' i = h * y i := fun i hi => cancel _ _ (A i hi)
  have Bz : ∀ i < b, (k : ℤ) * z' i = h * z i ∧ (k : ℤ) * carry (w' i) = h * carry (w i) :=
    fun i hi => ⟨cancel _ _ (B i hi).2, cancel _ _ (B i hi).1⟩
  have copZ : IsCoprime (h : ℤ) (k : ℤ) := Nat.isCoprime_iff_coprime.mpr hcop
  refine ⟨h, k, hpos, kpos, hcop, h6, k6, hlt, klt, Ay, Bz, ?_, ?_, ?_⟩
  · apply Finset.dvd_gcd
    intro i hi
    have E := (Bz i (mem_range.mp hi)).2
    exact copZ.symm.dvd_of_dvd_mul_left (Dvd.intro _ E)
  · apply Finset.dvd_gcd
    intro i hi
    have E := (Bz i (mem_range.mp hi)).2
    exact copZ.dvd_of_dvd_mul_left (Dvd.intro _ E.symm)
  · by_cases hnot : h = 1 ∧ k = 1
    · exact Or.inl hnot
    · have hk1 : k ≠ 1 := fun e => hnot ⟨eq_one_of_lt_three hpos h6 hlt e, e⟩
      have hh1 : h ≠ 1 := fun e => hnot ⟨e, eq_one_of_lt_three kpos k6 klt e⟩
      exact Or.inr ⟨five_le_of_coprime_six hpos h6 hh1, five_le_of_coprime_six kpos k6 hk1⟩

/-- "If their endpoints differ, then `h, k ≥ 5`" (manuscript line 1975): in the
situation of `paired_window_content`, if `k X' = h X` for some integers
`X' ≠ X` (for example a pair of corresponding valleys, peaks or carries), the
alternative `h = k = 1` is excluded. -/
theorem five_le_of_differ {h k : ℕ} (hd : (h = 1 ∧ k = 1) ∨ (5 ≤ h ∧ 5 ≤ k)) {X X' : ℤ}
    (e : (k : ℤ) * X' = h * X) (hne : X' ≠ X) : 5 ≤ h ∧ 5 ≤ k := by
  rcases hd with ⟨rfl, rfl⟩ | h5
  · simp only [Nat.cast_one, one_mul] at e
    exact absurd e hne
  · exact h5

/-- **A window with carry content one cannot have a distinct integral
realization** (manuscript lines 1978–1979): if the carries of the first window
have greatest common divisor one, every window with the same paired record has
the same valleys, peaks, expanding words and contraction lengths. -/
theorem content_one_unique (b : ℕ) (hb : 1 ≤ b) (w w' : ℕ → List ℕ) (v v' : ℕ → ℕ)
    (y z y' z' : ℕ → ℤ)
    (hC : ∀ i < b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hC' : ∀ i < b, Circuit (w' i) (v' i) (y' i) (z' i) (y' (i + 1)))
    (hrec : ∀ i < b, valleyCoord (w i) (y i) = valleyCoord (w' i) (y' i) ∧
      peakCoord (w i) (z i) = peakCoord (w' i) (z' i))
    (hone : (range b).gcd (fun i => carry (w i)) = 1) :
    (∀ i ≤ b, y' i = y i) ∧ ∀ i < b, z' i = z i ∧ w' i = w i ∧ v' i = v i := by
  obtain ⟨h, k, hpos, kpos, -, h6, -, hlt, -, Ay, Bz, hk, -, -⟩ :=
    paired_window_content b hb w w' v v' y z y' z' hC hC' hrec
  rw [hone] at hk
  have k1 : k = 1 := by
    have : (k : ℤ) ∣ ((1 : ℕ) : ℤ) := by simpa using hk
    exact Nat.dvd_one.mp (Int.natCast_dvd_natCast.mp this)
  have h1 : h = 1 := eq_one_of_lt_three hpos h6 hlt k1
  subst k1 h1
  simp only [Nat.cast_one, one_mul] at Ay Bz
  refine ⟨Ay, fun i hi => ⟨(Bz i hi).1, ?_, ?_⟩⟩
  · obtain ⟨hS, hLen, -, -, -, -⟩ :=
      Circuit.scale (hC i hi) (hC' i hi) (hrec i hi).1 (hrec i hi).2
    exact (carry_injective (fun a ha => le_trans (by norm_num) ((hC i hi).two_le a ha))
      (fun a ha => le_trans (by norm_num) ((hC' i hi).two_le a ha)) hLen hS (Bz i hi).2.symm).symm
  · exact (Circuit.scale (hC i hi) (hC' i hi) (hrec i hi).1 (hrec i hi).2).2.2.1.symm

/-- The hypotheses of `paired_window_content` are satisfiable with different
starting valleys: the manuscript's realizations of `C_3 C_2` and `C_2 C_3`
(lines 2010–2015; carries `61` and `67`, so `λ = 67/61`) form two windows of one
circuit each with the same paired record. -/
example : ∃ h k : ℕ, h.Coprime k ∧ 5 ≤ h ∧ 5 ≤ k ∧
    (k : ℤ) * 10115727 = h * 9209841 ∧ (k : ℤ) ∣ carry [3, 2] ∧ (h : ℤ) ∣ carry [2, 3] := by
  have c1 : Circuit [3, 2] 1 9209841 17484308 13113231 :=
    ⟨by simp, by simp, le_refl 1, by norm_num, by norm_num, by norm_num [carry, runCarry],
      by norm_num⟩
  have c2 : Circuit [2, 3] 1 10115727 19204076 14403057 :=
    ⟨by simp, by simp, le_refl 1, by norm_num, by norm_num, by norm_num [carry, runCarry],
      by norm_num⟩
  obtain ⟨h, k, -, -, hcop, -, -, -, -, Ay, -, dk, dh, hd⟩ :=
    paired_window_content 1 le_rfl (fun _ => [3, 2]) (fun _ => [2, 3]) (fun _ => 1) (fun _ => 1)
      (fun i => if i = 0 then 9209841 else 13113231) (fun _ => 17484308)
      (fun i => if i = 0 then 10115727 else 14403057) (fun _ => 19204076)
      (by
        intro i hi
        obtain rfl : i = 0 := by omega
        exact c1)
      (by
        intro i hi
        obtain rfl : i = 0 := by omega
        exact c2)
      (by
        intro i hi
        obtain rfl : i = 0 := by omega
        constructor <;> norm_num [valleyCoord, peakCoord, carry, runCarry])
  have e0 : (k : ℤ) * 10115727 = h * 9209841 := by simpa using Ay 0 (by omega)
  obtain ⟨h5, k5⟩ := five_le_of_differ hd e0 (by norm_num)
  refine ⟨h, k, hcop, h5, k5, e0, ?_, ?_⟩
  · exact dk.trans (Finset.gcd_dvd (mem_range.mpr zero_lt_one))
  · exact dh.trans (Finset.gcd_dvd (mem_range.mpr zero_lt_one))

/-! ## Consecutive copies of one record -/

private theorem gcd_pos_of_circuits (b : ℕ) (hb : 1 ≤ b) (f : ℕ → ℤ) (h0 : f 0 ≠ 0) :
    0 < (range b).gcd f := by
  have hnn : (0 : ℤ) ≤ (range b).gcd f := by
    rw [← Finset.normalize_gcd, ← Int.abs_eq_normalize]
    exact abs_nonneg _
  have hne : (range b).gcd f ≠ 0 := by
    intro e
    exact h0 (Finset.gcd_eq_zero_iff.mp e 0 (mem_range.mpr (by omega)))
  omega

/-- **Carry content of consecutive copies** (manuscript lines 1980–1986 and
1997–2004).  Let `L·b` consecutive fully flanked circuits (`b ≥ 1`, `L ≥ 2`)
have a paired record of period `b`, so that the record of the first `b` circuits
occurs `L` consecutive times.  Then there are coprime positive integers `h, k`
prime to six such that the carries of copy `j` are `(h/k)^j` times those of
copy `0`, and likewise the starting valleys.  Consequently `k^(L-1)` divides
the carry content `g_0` of the first copy and `h^(L-1)` divides the content
`g_{L-1}` of the last.  If the first two copies start at different valleys,
then `h, k ≥ 5` and `min(g_0, g_{L-1}) ≥ 5^(L-1)`.

For `L ≥ 3` the hypothesis `y b ≠ y 0` of the last clause is contradictory by
`SparseCarry.no_three_consecutive_copies`. -/
theorem consecutive_copies_content (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b L : ℕ)
    (hb : 1 ≤ b) (hL : 2 ≤ L)
    (hC : ∀ i < L * b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : ∀ i < (L - 1) * b,
      valleyCoord (w i) (y i) = valleyCoord (w (i + b)) (y (i + b)) ∧
        peakCoord (w i) (z i) = peakCoord (w (i + b)) (z (i + b))) :
    ∃ h k : ℕ, 0 < h ∧ 0 < k ∧ h.Coprime k ∧ h.Coprime 6 ∧ k.Coprime 6 ∧
      (∀ j < L, ∀ i < b, (k : ℤ) ^ j * carry (w (i + j * b)) = (h : ℤ) ^ j * carry (w i)) ∧
      (∀ j < L, (k : ℤ) ^ j * y (j * b) = (h : ℤ) ^ j * y 0) ∧
      (k : ℤ) ^ (L - 1) ∣ (range b).gcd (fun i => carry (w i)) ∧
      (h : ℤ) ^ (L - 1) ∣ (range b).gcd (fun i => carry (w (i + (L - 1) * b))) ∧
      (y b ≠ y 0 → 5 ≤ h ∧ 5 ≤ k ∧
        (5 : ℤ) ^ (L - 1) ≤ (range b).gcd (fun i => carry (w i)) ∧
        (5 : ℤ) ^ (L - 1) ≤ (range b).gcd (fun i => carry (w (i + (L - 1) * b)))) := by
  obtain ⟨l, rfl⟩ : ∃ l, L = l + 2 := ⟨L - 2, by omega⟩
  have eL : l + 2 - 1 = l + 1 := by omega
  rw [eL] at hrec ⊢
  have hM : (l + 1) * b + b = (l + 2) * b := by ring
  have hMpos : 1 ≤ (l + 1) * b := Nat.mul_pos (by omega) hb
  obtain ⟨h, k, hpos, kpos, hcop, h6, k6, -, -, Ay, Bz, -, -, hd⟩ :=
    paired_window_content ((l + 1) * b) hMpos w (fun i => w (i + b)) v (fun i => v (i + b))
      y z (fun i => y (i + b)) (fun i => z (i + b))
      (fun i hi => hC i (by omega))
      (fun i hi => by
        have hc := hC (i + b) (by omega)
        rwa [show i + b + 1 = i + 1 + b by omega] at hc)
      hrec
  have Ay' : ∀ i ≤ (l + 1) * b, (k : ℤ) * y (i + b) = h * y i := Ay
  have Bc : ∀ i < (l + 1) * b, (k : ℤ) * carry (w (i + b)) = h * carry (w i) :=
    fun i hi => (Bz i hi).2
  have step : ∀ j, j + 1 < l + 2 → (j + 1) * b ≤ (l + 1) * b := fun j hj =>
    Nat.mul_le_mul_right b (by omega)
  have pow_c : ∀ j, j < l + 2 → ∀ i < b,
      (k : ℤ) ^ j * carry (w (i + j * b)) = (h : ℤ) ^ j * carry (w i) := by
    intro j
    induction j with
    | zero =>
      intro _ i _
      simp
    | succ j ih =>
      intro hj i hi
      have IH := ih (by omega) i hi
      have h1 := step j hj
      have h2 : (j + 1) * b = j * b + b := Nat.succ_mul j b
      have E := Bc (i + j * b) (by omega)
      have e : i + (j + 1) * b = i + j * b + b := by omega
      rw [e, pow_succ, pow_succ]
      linear_combination (k : ℤ) ^ j * E + (h : ℤ) * IH
  have pow_y : ∀ j, j < l + 2 → (k : ℤ) ^ j * y (j * b) = (h : ℤ) ^ j * y 0 := by
    intro j
    induction j with
    | zero =>
      intro _
      simp
    | succ j ih =>
      intro hj
      have IH := ih (by omega)
      have h1 := step j hj
      have h2 : (j + 1) * b = j * b + b := Nat.succ_mul j b
      have E := Ay' (j * b) (by omega)
      rw [h2, pow_succ, pow_succ]
      linear_combination (k : ℤ) ^ j * E + (h : ℤ) * IH
  have copZ : IsCoprime ((h : ℤ) ^ (l + 1)) ((k : ℤ) ^ (l + 1)) :=
    (Nat.isCoprime_iff_coprime.mpr hcop).pow
  have dk : (k : ℤ) ^ (l + 1) ∣ (range b).gcd (fun i => carry (w i)) := by
    apply Finset.dvd_gcd
    intro i hi
    have E := pow_c (l + 1) (by omega) i (mem_range.mp hi)
    exact copZ.symm.dvd_of_dvd_mul_left (Dvd.intro _ E)
  have dh : (h : ℤ) ^ (l + 1) ∣ (range b).gcd (fun i => carry (w (i + (l + 1) * b))) := by
    apply Finset.dvd_gcd
    intro i hi
    have E := pow_c (l + 1) (by omega) i (mem_range.mp hi)
    exact copZ.dvd_of_dvd_mul_left (Dvd.intro _ E.symm)
  refine ⟨h, k, hpos, kpos, hcop, h6, k6, pow_c, pow_y, dk, dh, ?_⟩
  intro hne
  obtain ⟨h5, k5⟩ := five_le_of_differ hd (by simpa using Ay' 0 (Nat.zero_le _)) hne
  have g0 : 0 < (range b).gcd (fun i => carry (w i)) :=
    gcd_pos_of_circuits b hb _ (hC 0 (by omega)).carry_ne_zero
  have gL : 0 < (range b).gcd (fun i => carry (w (i + (l + 1) * b))) := by
    apply gcd_pos_of_circuits b hb
    simpa using (hC ((l + 1) * b) (by omega)).carry_ne_zero
  have k5' : (5 : ℤ) ≤ k := by exact_mod_cast k5
  have h5' : (5 : ℤ) ≤ h := by exact_mod_cast h5
  exact ⟨h5, k5,
    (pow_le_pow_left₀ (by norm_num) k5' _).trans (Int.le_of_dvd g0 dk),
    (pow_le_pow_left₀ (by norm_num) h5' _).trans (Int.le_of_dvd gL dh)⟩

/-! ## A packing bound for the realizations of one record

Manuscript lines 2269–2278: the initial valleys of the integral realizations of
a fixed paired record are proportional, by a fixed rational factor, to the first
expanding carries; so they inherit the two-child ternary property, and few of
them fit in a short interval. -/

/-- The two-child property of a set of integers, in pigeonhole form: among three
elements congruent modulo `3^e`, two are congruent modulo `3^(e+1)`. -/
def TwoChild (T : Set ℤ) : Prop :=
  ∀ c₁ ∈ T, ∀ c₂ ∈ T, ∀ c₃ ∈ T, ∀ e : ℕ, (3 : ℤ) ^ e ∣ c₁ - c₂ → (3 : ℤ) ^ e ∣ c₁ - c₃ →
    (3 : ℤ) ^ (e + 1) ∣ c₁ - c₂ ∨ (3 : ℤ) ^ (e + 1) ∣ c₁ - c₃ ∨ (3 : ℤ) ^ (e + 1) ∣ c₂ - c₃

theorem TwoChild.mono {S T : Set ℤ} (hST : S ⊆ T) (hT : TwoChild T) : TwoChild S :=
  fun c₁ h₁ c₂ h₂ c₃ h₃ => hT c₁ (hST h₁) c₂ (hST h₂) c₃ (hST h₃)

/-- The carries of one expanding clock class have the two-child property
(`SparseCarry.two_child`). -/
theorem twoChild_clockCarries (S r : ℕ) : TwoChild (clockCarries S r) :=
  fun _ h₁ _ h₂ _ h₃ e => two_child h₁ h₂ h₃ e

/-- **Counting in a two-child set.**  A finite set of integers with the
two-child property, all of whose elements are congruent modulo `3^e` and
pairwise incongruent modulo `3^(e+m)`, has at most `2^m` elements. -/
theorem two_child_card_le : ∀ (m e : ℕ) (T : Finset ℤ), TwoChild (T : Set ℤ) →
    (∀ a ∈ T, ∀ b ∈ T, (3 : ℤ) ^ e ∣ a - b) →
    (∀ a ∈ T, ∀ b ∈ T, (3 : ℤ) ^ (e + m) ∣ a - b → a = b) → T.card ≤ 2 ^ m := by
  intro m
  induction m with
  | zero =>
    intro e T _ hcong hsep
    rw [pow_zero, Finset.card_le_one]
    intro a ha b hb
    exact hsep a ha b hb (hcong a ha b hb)
  | succ m ih =>
    intro e T hT hcong hsep
    have himg : (T.image fun c : ℤ => c % 3 ^ (e + 1)).card ≤ 2 := by
      by_contra hcon
      rw [not_le, Finset.two_lt_card] at hcon
      obtain ⟨r₁, m₁, r₂, m₂, r₃, m₃, n₁₂, n₁₃, n₂₃⟩ := hcon
      obtain ⟨c₁, h₁, rfl⟩ := Finset.mem_image.mp m₁
      obtain ⟨c₂, h₂, rfl⟩ := Finset.mem_image.mp m₂
      obtain ⟨c₃, h₃, rfl⟩ := Finset.mem_image.mp m₃
      rcases hT c₁ (Finset.mem_coe.mpr h₁) c₂ (Finset.mem_coe.mpr h₂) c₃ (Finset.mem_coe.mpr h₃) e
        (hcong c₁ h₁ c₂ h₂) (hcong c₁ h₁ c₃ h₃) with h | h | h
      · exact n₁₂ (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h))
      · exact n₁₃ (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h))
      · exact n₂₃ (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h))
    rw [Finset.card_eq_sum_card_image (fun c : ℤ => c % 3 ^ (e + 1)) T]
    calc ∑ ρ ∈ T.image (fun c : ℤ => c % 3 ^ (e + 1)),
          (T.filter fun a => a % 3 ^ (e + 1) = ρ).card
        ≤ ∑ _ρ ∈ T.image (fun c : ℤ => c % 3 ^ (e + 1)), 2 ^ m := by
          apply Finset.sum_le_sum
          intro ρ _
          apply ih (e + 1)
          · exact hT.mono (Finset.coe_subset.mpr (Finset.filter_subset _ _))
          · intro a ha b hb
            have ea := (Finset.mem_filter.mp ha).2
            have eb := (Finset.mem_filter.mp hb).2
            exact Int.dvd_of_emod_eq_zero
              (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp (ea.trans eb.symm))
          · intro a ha b hb hd
            apply hsep a (Finset.mem_filter.mp ha).1 b (Finset.mem_filter.mp hb).1
            rwa [show e + (m + 1) = e + 1 + m by omega]
      _ = (T.image fun c : ℤ => c % 3 ^ (e + 1)).card * 2 ^ m := by
          rw [Finset.sum_const, smul_eq_mul]
      _ ≤ 2 * 2 ^ m := Nat.mul_le_mul_right _ himg
      _ = 2 ^ (m + 1) := by ring

private theorem three_pow_dvd_of_mul {k : ℕ} {t x : ℤ} (ht : ¬ (3 : ℤ) ∣ t)
    (h : (3 : ℤ) ^ k ∣ t * x) : (3 : ℤ) ^ k ∣ x :=
  ((Int.prime_three.coprime_iff_not_dvd.mpr ht).pow_left (m := k)).dvd_of_dvd_mul_left h

/-- **The valleys of the realizations of one record have the two-child
property** (manuscript lines 2269–2272).  `Y` is any set of normalized valleys,
each starting a fully flanked circuit with the same pair of projective
coordinates `(ρ_y, ρ_z)`. -/
theorem valleys_twoChild (ρy ρz : ℚ) (Y : Set ℤ)
    (hY : ∀ y ∈ Y, ∃ (w : List ℕ) (v : ℕ) (z y' : ℤ), Circuit w v y z y' ∧
      valleyCoord w y = ρy ∧ peakCoord w z = ρz) : TwoChild Y := by
  intro y₁ h₁ y₂ h₂ y₃ h₃ e d₁₂ d₁₃
  obtain ⟨w₁, v₁, z₁, n₁, C₁, ey₁, ez₁⟩ := hY y₁ h₁
  obtain ⟨w₂, v₂, z₂, n₂, C₂, ey₂, ez₂⟩ := hY y₂ h₂
  obtain ⟨w₃, v₃, z₃, n₃, C₃, ey₃, ez₃⟩ := hY y₃ h₃
  obtain ⟨S₁₂, L₁₂, -, E₁₂, -, -⟩ :=
    Circuit.scale C₁ C₂ (ey₁.trans ey₂.symm) (ez₁.trans ez₂.symm)
  obtain ⟨S₁₃, L₁₃, -, E₁₃, -, -⟩ :=
    Circuit.scale C₁ C₃ (ey₁.trans ey₃.symm) (ez₁.trans ez₃.symm)
  have m₁ : carry w₁ ∈ clockCarries w₁.sum w₁.length := ⟨w₁, C₁.two_le, rfl, rfl, rfl⟩
  have m₂ : carry w₂ ∈ clockCarries w₁.sum w₁.length :=
    ⟨w₂, C₂.two_le, S₁₂.symm, L₁₂.symm, rfl⟩
  have m₃ : carry w₃ ∈ clockCarries w₁.sum w₁.length :=
    ⟨w₃, C₃.two_le, S₁₃.symm, L₁₃.symm, rfl⟩
  have hc₁ : ¬ (3 : ℤ) ∣ carry w₁ := carry_not_three_dvd C₁.ne_nil C₁.two_le
  obtain ⟨t, hy₁, ht⟩ :=
    (Int.finiteMultiplicity_iff.mpr ⟨by norm_num, C₁.y_ne⟩ :
      FiniteMultiplicity (3 : ℤ) y₁).exists_eq_pow_mul_and_not_dvd
  generalize multiplicity (3 : ℤ) y₁ = α at hy₁
  have I₁₂ : (y₁ - y₂) * carry w₁ = y₁ * (carry w₁ - carry w₂) := by linear_combination E₁₂
  have I₁₃ : (y₁ - y₃) * carry w₁ = y₁ * (carry w₁ - carry w₃) := by linear_combination E₁₃
  have I₂₃ : (y₂ - y₃) * carry w₁ = y₁ * (carry w₂ - carry w₃) := by
    linear_combination E₁₃ - E₁₂
  have up : ∀ (k : ℕ) (X D : ℤ), X * carry w₁ = y₁ * D → (3 : ℤ) ^ k ∣ y₁ * D →
      (3 : ℤ) ^ k ∣ X := by
    intro k X D hI hd
    rw [← hI, mul_comm] at hd
    exact three_pow_dvd_of_mul hc₁ hd
  have down : ∀ (k : ℕ) (X D : ℤ), X * carry w₁ = y₁ * D → (3 : ℤ) ^ k ∣ X →
      (3 : ℤ) ^ k ∣ y₁ * D := by
    intro k X D hI hd
    rw [← hI]
    exact Dvd.dvd.mul_right hd _
  rcases Nat.lt_or_ge e α with hlt | hge
  · left
    apply up (e + 1) _ _ I₁₂
    apply Dvd.dvd.mul_right
    rw [hy₁]
    exact Dvd.dvd.mul_right (pow_dvd_pow _ (by omega)) _
  · obtain ⟨f, rfl⟩ : ∃ f, e = α + f := ⟨e - α, by omega⟩
    have red : ∀ D : ℤ, (3 : ℤ) ^ (α + f) ∣ y₁ * D → (3 : ℤ) ^ f ∣ D := by
      intro D hd
      rw [hy₁, pow_add, mul_assoc] at hd
      have h3 := (mul_dvd_mul_iff_left (pow_ne_zero α (by norm_num : (3 : ℤ) ≠ 0))).mp hd
      exact three_pow_dvd_of_mul ht h3
    have ext : ∀ D : ℤ, (3 : ℤ) ^ (f + 1) ∣ D → (3 : ℤ) ^ (α + f + 1) ∣ y₁ * D := by
      intro D hd
      rw [hy₁, show α + f + 1 = α + (f + 1) by omega, pow_add, mul_assoc]
      exact mul_dvd_mul_left _ (Dvd.dvd.mul_left hd _)
    have q₁₂ := red _ (down _ _ _ I₁₂ d₁₂)
    have q₁₃ := red _ (down _ _ _ I₁₃ d₁₃)
    rcases two_child m₁ m₂ m₃ f q₁₂ q₁₃ with h | h | h
    · exact Or.inl (up _ _ _ I₁₂ (ext _ h))
    · exact Or.inr (Or.inl (up _ _ _ I₁₃ (ext _ h)))
    · exact Or.inr (Or.inr (up _ _ _ I₂₃ (ext _ h)))

/-- **Packing bound for one paired record** (manuscript lines 2269–2278).  Let
`Y` be a finite set of normalized valleys, each starting a fully flanked
circuit with the same pair of projective coordinates, all divisible by `3^u`
(`u` the incoming contraction clock) and all in a half-open interval
`[a, a + L)` with `L ≤ 3^(u+m)`.  Then `Y` has at most `2^m` elements. -/
theorem valley_packing (ρy ρz : ℚ) (Y : Finset ℤ)
    (hY : ∀ y ∈ Y, ∃ (w : List ℕ) (v : ℕ) (z y' : ℤ), Circuit w v y z y' ∧
      valleyCoord w y = ρy ∧ peakCoord w z = ρz)
    (u m : ℕ) (hu : ∀ y ∈ Y, (3 : ℤ) ^ u ∣ y) (a L : ℤ) (hI : ∀ y ∈ Y, a ≤ y ∧ y < a + L)
    (hL : L ≤ 3 ^ (u + m)) : Y.card ≤ 2 ^ m := by
  apply two_child_card_le m u Y
  · exact valleys_twoChild ρy ρz (Y : Set ℤ) (fun y hy => hY y (Finset.mem_coe.mp hy))
  · intro y₁ h₁ y₂ h₂
    exact dvd_sub (hu y₁ h₁) (hu y₂ h₂)
  · intro y₁ h₁ y₂ h₂ hd
    have b₁ := hI y₁ h₁
    have b₂ := hI y₂ h₂
    have habs : |y₁ - y₂| < 3 ^ (u + m) := by
      rw [abs_lt]
      constructor <;> linarith
    exact sub_eq_zero.mp (Int.eq_zero_of_abs_lt_dvd hd habs)

/-- The exponent of the manuscript's display: for a natural width `L`, the
least `m` with `L ≤ 3^(u+m)` is `Nat.clog 3 L - u`, i.e.
`max(0, ⌈log₃(L/3^u)⌉)`. -/
theorem le_pow_iff_clog (L u m : ℕ) : L ≤ 3 ^ (u + m) ↔ Nat.clog 3 L - u ≤ m := by
  rw [← Nat.clog_le_iff_le_pow (by norm_num : 1 < 3)]
  omega

/-- **Packing bound, with the manuscript's exponent** (line 2277): in a
half-open interval of natural width `L` there are at most
`2^(Nat.clog 3 L - u) = 2^max(0, ⌈log₃(L/3^u)⌉)` valleys of realizations of one
paired record with incoming contraction clock `u`. -/
theorem valley_packing_clog (ρy ρz : ℚ) (Y : Finset ℤ)
    (hY : ∀ y ∈ Y, ∃ (w : List ℕ) (v : ℕ) (z y' : ℤ), Circuit w v y z y' ∧
      valleyCoord w y = ρy ∧ peakCoord w z = ρz)
    (u : ℕ) (hu : ∀ y ∈ Y, (3 : ℤ) ^ u ∣ y) (a : ℤ) (L : ℕ)
    (hI : ∀ y ∈ Y, a ≤ y ∧ y < a + L) : Y.card ≤ 2 ^ (Nat.clog 3 L - u) := by
  apply valley_packing ρy ρz Y hY u (Nat.clog 3 L - u) hu a L hI
  have h := (le_pow_iff_clog L u (Nat.clog 3 L - u)).mpr le_rfl
  exact_mod_cast h

end ColoredCarry.PairedContent
