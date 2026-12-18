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

end ColoredCarry.PairedContent
