import ColoredCarry.PairedContent
import Mathlib.NumberTheory.DiophantineApproximation.Basic

/-!
# Two consecutive copies of one paired record

Exploratory material for the question left open by
`SparseCarry.no_three_consecutive_copies`: can one paired projective record
occur twice in a row at different starting valleys?  Research notes:
`research/Two-consecutive-copies.md`, `research/One-circuit-case.md`.  Nothing
here decides the question.

Model as in `PairedContent`: `2b` consecutive fully flanked circuits
`Circuit (w i) (v i) (y i) (z i) (y (i+1))`, the paired coordinates of circuit
`i` and circuit `i + b` agree for `i < b`, and `y b ≠ y 0`.

* `runMap_merge`, `carry_merge`: the merge identity
  `C_{p+q-1} = C_q ∘ A⁻¹ ∘ C_p` and the resulting carry law
  `12 c(U ⋄ V) = 4 N_V c_U + 3 D_U c_V`; `ratio_append`, `ratio_merge`: pairs of
  words with one carry ratio are closed under concatenation and under merging.
* `winP`, `winQ`, `winC`, `window_affine`: the affine map of a window of `b`
  circuits, `Q y_b = P y_0 + C`.
* `two_copies_determinant`: with `λ = h/k` the common scale and
  `Δ = h Q - k P`, there is an integer `t` with `y_0 = k² t`, `y_b = h k t`,
  `y_{2b} = h² t`; the window carries of the two copies are `k Δ t` and
  `h Δ t`; `t` is odd, `t = 3^{v_{b-1}} t₀` with `t₀ ≡ 2 (mod 3)`.
* `two_copies_valley_dvd`, `two_copies_size`: the valley after circuit `i < b`
  is a nonzero multiple of `3^{v_i} k` (of `3^{v_i} h` in the second copy).
* `one_circuit_two_copies`: the case `b = 1`: `c = k Δ t₀`, `c' = h Δ t₀` and the
  five endpoints.
* `one_circuit_approx`, `one_circuit_convergent`: for `b = 1`,
  `2 k |Δ| < 2^{S+r+2v}`, hence by Legendre's theorem `c'/c` is a convergent of
  the continued fraction of `3^{S+v} / 2^{S+r+2v}`.
* `one_circuit_two_copies_exist`: the converse for `b = 1` in this model: if
  two words of one clock class have carries `k Δ t₀` and `h Δ t₀`, `h ≠ k`, the
  five endpoints form two circuits with the same paired coordinates.

* `one_circuit_dvd`, `one_circuit_two_copies_of_dvd`, `one_circuit_iff_dvd`: the
  case `b = 1` without valleys: for words `w ≠ w'` of one clock class and
  `v ≥ 1`, a configuration exists if and only if `2^{S+r+2v} c' - 3^{S+v} c`
  divides `c²` (note `research/One-circuit-case.md`).
* `one_circuit_quality`, `one_circuit_quality_of_two_copies`:
  `(3^v k |t₀| - 1) |Δ| < 2^{S+r+2v}`, with `t₀ ≥ 5` for a positive first valley.
* `carry_sandwich_sub`, `dvd_middle_sub`, `one_circuit_scale_dvd_middle`: the
  scale `Δ t₀` divides the carry difference of the middle parts of the two
  words; `carry_pair`, `carry_pair_sub`, `two_label_gcd_dvd`: two-label words.

Not formalized: the converse for `b ≥ 2` (it needs the 2-adic descent along the
window), the passage from the approximation inequality to the size of a partial
quotient, and every statement of the notes that rests on a computer search or
on an external Diophantine theorem.
-/

namespace ColoredCarry.TwoCopies

open Finset
open ColoredCarry.SparseCarry ColoredCarry.PairedContent

/-! ## The merge identity -/

/-- **Merge identity**: `C_{p+q-1} = C_q ∘ A⁻¹ ∘ C_p`, where `A⁻¹ x = 4x/3` is
the inverse of the contraction `A = C_1`.  (`runMap` applies its run to `x`.) -/
theorem runMap_merge {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) (x : ℚ) :
    runMap (p + q - 1) x = runMap q (4 / 3 * runMap p x) := by
  obtain ⟨p, rfl⟩ : ∃ p', p = p' + 1 := ⟨p - 1, by omega⟩
  obtain ⟨q, rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
  have e : p + 1 + (q + 1) - 1 = p + q + 1 := by omega
  simp only [runMap, e, Nat.add_sub_cancel]
  field_simp
  ring

/-- **Carry of a merged word.**  For `U = u ++ [p]` and `V = q :: v` let
`U ⋄ V = u ++ (p + q - 1) :: v` (the last label of `U` and the first label of
`V` are merged).  Then `c(U ⋄ V) = (N_V / 3) c_U + (D_U / 4) c_V`, in the form
`12 c(U ⋄ V) = 4 N_V c_U + 3 D_U c_V`. -/
theorem carry_merge (u v : List ℕ) {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) :
    12 * carry (u ++ (p + q - 1) :: v) =
      4 * 3 ^ (q :: v).sum * carry (u ++ [p]) +
        3 * 2 ^ ((u ++ [p]).sum + (u ++ [p]).length) * carry (q :: v) := by
  obtain ⟨p, rfl⟩ : ∃ p', p = p' + 1 := ⟨p - 1, by omega⟩
  obtain ⟨q, rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
  have e : p + 1 + (q + 1) - 1 = p + q + 1 := by omega
  rw [e, carry_append, carry_append, carry_singleton, carry_cons, carry_cons]
  simp only [runCarry, List.sum_cons, List.sum_append, List.length_append,
    List.length_singleton, Nat.add_sub_cancel, List.sum_nil, Nat.add_zero]
  ring

/-- Pairs of words with the same clocks and carry ratio `h/k` are closed under
concatenation. -/
theorem ratio_append {u u' v v' : List ℕ} {h k : ℤ} (hv : v'.sum = v.sum)
    (hu : u'.sum + u'.length = u.sum + u.length)
    (eu : k * carry u' = h * carry u) (ev : k * carry v' = h * carry v) :
    k * carry (u' ++ v') = h * carry (u ++ v) := by
  rw [carry_append, carry_append, hv, hu]
  linear_combination 3 ^ v.sum * eu + 2 ^ (u.sum + u.length) * ev

/-- Pairs of words with the same clocks and carry ratio `h/k` are closed under
merging. -/
theorem ratio_merge {u u' v v' : List ℕ} {p p' q q' : ℕ} {h k : ℤ}
    (hp : 1 ≤ p) (hp' : 1 ≤ p') (hq : 1 ≤ q) (hq' : 1 ≤ q')
    (hv : (q' :: v').sum = (q :: v).sum)
    (hu : (u' ++ [p']).sum + (u' ++ [p']).length = (u ++ [p]).sum + (u ++ [p]).length)
    (eu : k * carry (u' ++ [p']) = h * carry (u ++ [p]))
    (ev : k * carry (q' :: v') = h * carry (q :: v)) :
    k * carry (u' ++ (p' + q' - 1) :: v') = h * carry (u ++ (p + q - 1) :: v) := by
  have m := carry_merge u v hp hq
  have m' := carry_merge u' v' hp' hq'
  rw [hv, hu] at m'
  have e : 12 * (k * carry (u' ++ (p' + q' - 1) :: v') -
      h * carry (u ++ (p + q - 1) :: v)) = 0 := by
    linear_combination k * m' - h * m + 4 * 3 ^ (q :: v).sum * eu +
      3 * 2 ^ ((u ++ [p]).sum + (u ++ [p]).length) * ev
  have := (mul_eq_zero.mp e).resolve_left (by norm_num)
  linarith

/-- The smallest instance (ratio `67/61`): `C_3 C_2` and `C_2 C_3`, their
squares, and their merged squares `C_3 C_4 C_2`, `C_2 C_4 C_3`. -/
example : carry [3, 2] = 61 ∧ carry [2, 3] = 67 ∧
    61 * carry [2, 3, 2, 3] = 67 * carry [3, 2, 3, 2] ∧
    61 * carry [2, 4, 3] = 67 * carry [3, 4, 2] := by decide

/-! ## The affine map of a window -/

/-- The ternary multiplier `∏_{i<b} 3^{S_i + v_i}` of a window of `b` circuits. -/
def winP (w : ℕ → List ℕ) (v : ℕ → ℕ) : ℕ → ℤ
  | 0 => 1
  | b + 1 => 3 ^ ((w b).sum + v b) * winP w v b

/-- The binary multiplier `∏_{i<b} 2^{K_i + 2 v_i}` of a window of `b` circuits. -/
def winQ (w : ℕ → List ℕ) (v : ℕ → ℕ) : ℕ → ℤ
  | 0 => 1
  | b + 1 => 2 ^ ((w b).sum + (w b).length + 2 * v b) * winQ w v b

/-- The carry of a window of `b` circuits:
`∑_i c_i 3^{v_i + ∑_{j>i}(S_j+v_j)} 2^{∑_{j<i}(K_j+2v_j)}`, by recursion. -/
def winC (w : ℕ → List ℕ) (v : ℕ → ℕ) : ℕ → ℤ
  | 0 => 0
  | b + 1 => 3 ^ ((w b).sum + v b) * winC w v b + 3 ^ v b * carry (w b) * winQ w v b

@[simp] theorem winP_zero (w : ℕ → List ℕ) (v : ℕ → ℕ) : winP w v 0 = 1 := rfl
@[simp] theorem winQ_zero (w : ℕ → List ℕ) (v : ℕ → ℕ) : winQ w v 0 = 1 := rfl
@[simp] theorem winC_zero (w : ℕ → List ℕ) (v : ℕ → ℕ) : winC w v 0 = 0 := rfl

theorem winP_succ (w : ℕ → List ℕ) (v : ℕ → ℕ) (b : ℕ) :
    winP w v (b + 1) = 3 ^ ((w b).sum + v b) * winP w v b := rfl

theorem winQ_succ (w : ℕ → List ℕ) (v : ℕ → ℕ) (b : ℕ) :
    winQ w v (b + 1) = 2 ^ ((w b).sum + (w b).length + 2 * v b) * winQ w v b := rfl

theorem winC_succ (w : ℕ → List ℕ) (v : ℕ → ℕ) (b : ℕ) :
    winC w v (b + 1) =
      3 ^ ((w b).sum + v b) * winC w v b + 3 ^ v b * carry (w b) * winQ w v b := rfl

theorem winP_pos (w : ℕ → List ℕ) (v : ℕ → ℕ) : ∀ b, 0 < winP w v b
  | 0 => by simp
  | b + 1 => by
    rw [winP_succ]
    exact mul_pos (pow_pos (by norm_num) _) (winP_pos w v b)

theorem winQ_pos (w : ℕ → List ℕ) (v : ℕ → ℕ) : ∀ b, 0 < winQ w v b
  | 0 => by simp
  | b + 1 => by
    rw [winQ_succ]
    exact mul_pos (pow_pos (by norm_num) _) (winQ_pos w v b)

/-- `winQ` is a power of two: it is coprime to every odd number. -/
theorem winQ_isCoprime (w : ℕ → List ℕ) (v : ℕ → ℕ) {k : ℤ} (hk : IsCoprime (2 : ℤ) k) :
    ∀ b, IsCoprime (winQ w v b) k
  | 0 => by simpa using isCoprime_one_left
  | b + 1 => by
    rw [winQ_succ]
    exact IsCoprime.mul_left (IsCoprime.pow_left hk) (winQ_isCoprime w v hk b)

theorem winP_congr {w w' : ℕ → List ℕ} {v v' : ℕ → ℕ} :
    ∀ b, (∀ i < b, (w' i).sum = (w i).sum ∧ v' i = v i) → winP w' v' b = winP w v b
  | 0, _ => rfl
  | b + 1, hh => by
    rw [winP_succ, winP_succ, winP_congr b (fun i hi => hh i (by omega)), (hh b (by omega)).1,
      (hh b (by omega)).2]

theorem winQ_congr {w w' : ℕ → List ℕ} {v v' : ℕ → ℕ} :
    ∀ b, (∀ i < b, (w' i).sum = (w i).sum ∧ (w' i).length = (w i).length ∧ v' i = v i) →
      winQ w' v' b = winQ w v b
  | 0, _ => rfl
  | b + 1, hh => by
    rw [winQ_succ, winQ_succ, winQ_congr b (fun i hi => hh i (by omega)), (hh b (by omega)).1,
      (hh b (by omega)).2.1, (hh b (by omega)).2.2]

/-- The window carry is linear in the carries of its circuits. -/
theorem winC_scale {w w' : ℕ → List ℕ} {v v' : ℕ → ℕ} {h k : ℤ} :
    ∀ b, (∀ i < b, (w' i).sum = (w i).sum ∧ (w' i).length = (w i).length ∧ v' i = v i ∧
        k * carry (w' i) = h * carry (w i)) → k * winC w' v' b = h * winC w v b
  | 0, _ => by simp
  | b + 1, hh => by
    have ih := winC_scale b (fun i hi => hh i (by omega))
    obtain ⟨e1, -, e3, e4⟩ := hh b (by omega)
    have eQ : winQ w' v' b = winQ w v b :=
      winQ_congr b (fun i hi => ⟨(hh i (by omega)).1, (hh i (by omega)).2.1,
        (hh i (by omega)).2.2.1⟩)
    rw [winC_succ, winC_succ, eQ, e1, e3]
    linear_combination 3 ^ ((w b).sum + v b) * ih + 3 ^ v b * winQ w v b * e4

theorem dvd_winC {w : ℕ → List ℕ} {v : ℕ → ℕ} {d : ℤ} :
    ∀ b, (∀ i < b, d ∣ carry (w i)) → d ∣ winC w v b
  | 0, _ => by simp
  | b + 1, hh => by
    rw [winC_succ]
    exact dvd_add (Dvd.dvd.mul_left (dvd_winC b fun i hi => hh i (by omega)) _)
      (Dvd.dvd.mul_right (Dvd.dvd.mul_left (hh b (by omega)) _) _)

theorem winC_pos {w : ℕ → List ℕ} {v : ℕ → ℕ} :
    ∀ b, 1 ≤ b → (∀ i < b, w i ≠ [] ∧ ∀ a ∈ w i, 2 ≤ a) → 0 < winC w v b
  | 0, h0, _ => absurd h0 (by norm_num)
  | b + 1, _, hh => by
    rw [winC_succ]
    have hc : 0 < carry (w b) := carry_pos (hh b (by omega)).1 (hh b (by omega)).2
    have hq : 0 < winQ w v b := winQ_pos w v b
    have hnn : 0 ≤ winC w v b := by
      rcases Nat.eq_zero_or_pos b with rfl | hb
      · simp
      · exact (winC_pos b hb fun i hi => hh i (by omega)).le
    have h1 : 0 ≤ (3 : ℤ) ^ ((w b).sum + v b) * winC w v b :=
      mul_nonneg (pow_nonneg (by norm_num) _) hnn
    have h2 : 0 < (3 : ℤ) ^ v b * carry (w b) * winQ w v b :=
      mul_pos (mul_pos (pow_pos (by norm_num) _) hc) hq
    linarith

/-- **The affine map of a window**: along `b` consecutive circuits,
`Q y_b = P y_0 + C`. -/
theorem window_affine (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) :
    ∀ b, (∀ i < b, Circuit (w i) (v i) (y i) (z i) (y (i + 1))) →
      winQ w v b * y b = winP w v b * y 0 + winC w v b
  | 0, _ => by simp
  | b + 1, hC => by
    have ih := window_affine w v y z b (fun i hi => hC i (by omega))
    have hb := hC b (by omega)
    have e4 : (2 : ℤ) ^ ((w b).sum + (w b).length + 2 * v b) =
        2 ^ ((w b).sum + (w b).length) * 4 ^ v b := by
      rw [pow_add, pow_mul]
      norm_num
    have e3 : (3 : ℤ) ^ ((w b).sum + v b) = 3 ^ (w b).sum * 3 ^ v b := pow_add _ _ _
    rw [winQ_succ, winP_succ, winC_succ, e4, e3]
    linear_combination (2 ^ ((w b).sum + (w b).length) * winQ w v b) * hb.contract +
      (3 ^ v b * winQ w v b) * hb.expand + (3 ^ (w b).sum * 3 ^ v b) * ih

/-! ## Residues -/

private theorem three_not_dvd_two_pow (n : ℕ) : ¬ (3 : ℤ) ∣ 2 ^ n := fun hd => by
  have := Int.prime_three.dvd_of_dvd_pow hd
  omega

private theorem four_pow_emod_three (n : ℕ) : (4 : ℤ) ^ n % 3 = 1 := by
  induction n with
  | zero => norm_num
  | succ n ih => rw [pow_succ, Int.mul_emod, ih]; norm_num

private theorem three_pow_emod_two (n : ℕ) : (3 : ℤ) ^ n % 2 = 1 :=
  Int.odd_iff.mp (Odd.pow (by decide))

/-- The peak of a circuit is `≡ 2 (mod 3)`: the last label of an expanding
word is at least two (manuscript line 2244). -/
theorem three_dvd_peak_add_one {w : List ℕ} {v : ℕ} {y z y' : ℤ} (h : Circuit w v y z y') :
    (3 : ℤ) ∣ z + 1 := by
  rcases List.eq_nil_or_concat' w with rfl | ⟨u, a, rfl⟩
  · exact absurd rfl h.ne_nil
  have ha : 2 ≤ a := h.two_le a (by simp)
  have h1 := carry_add_two_pow ha u
  obtain ⟨s, hs⟩ : ∃ s, (u ++ [a]).sum = s + 1 :=
    ⟨(u ++ [a]).sum - 1, by simp only [List.sum_append, List.sum_singleton]; omega⟩
  have e3 : (3 : ℤ) ^ (u ++ [a]).sum = 3 * 3 ^ s := by rw [hs, pow_succ]; ring
  have hx := h.expand
  rw [e3] at hx
  have hd : (3 : ℤ) ∣ 2 ^ ((u ++ [a]).sum + (u ++ [a]).length) * (z + 1) := by
    have e : (2 : ℤ) ^ ((u ++ [a]).sum + (u ++ [a]).length) * (z + 1) =
        3 * (3 ^ s * y) +
          (carry (u ++ [a]) + 2 ^ ((u ++ [a]).sum + (u ++ [a]).length)) := by
      linear_combination hx
    rw [e]
    exact dvd_add (dvd_mul_right _ _) h1
  exact (Int.prime_three.dvd_or_dvd hd).resolve_left (three_not_dvd_two_pow _)

/-! ## The determinant criterion -/

/-- **Two consecutive copies: the determinant criterion (necessity).**
Let `2b` consecutive fully flanked circuits have a paired record of period `b`
and let the two copies start at different valleys.  Let `λ = h/k` be the common
scale (`h, k ≥ 5`, coprime, prime to six, `1/3 < λ < 3`), `P`, `Q`, `C` the
coefficients of the affine map of the first copy and `Δ = h Q - k P`.  Then
there is an integer `t` with

* `y_0 = k² t`, `y_b = h k t`, `y_{2b} = h² t`;
* `C = k Δ t` and the window carry of the second copy is `h Δ t`;
* `t` is odd and `t = 3^{v_{b-1}} t₀` with `t₀ ≡ 2 (mod 3)`.

In particular `Δ` divides `C / k`, and the sign of `Δ` is the sign of the
valleys. -/
theorem two_copies_determinant (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b : ℕ)
    (hb : 1 ≤ b)
    (hC : ∀ i < 2 * b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : ∀ i < b, valleyCoord (w i) (y i) = valleyCoord (w (i + b)) (y (i + b)) ∧
      peakCoord (w i) (z i) = peakCoord (w (i + b)) (z (i + b)))
    (hne : y b ≠ y 0) :
    ∃ (h k : ℕ) (t : ℤ), h.Coprime k ∧ h.Coprime 6 ∧ k.Coprime 6 ∧ 5 ≤ h ∧ 5 ≤ k ∧
      h < 3 * k ∧ k < 3 * h ∧
      (∀ i < b, (w (i + b)).sum = (w i).sum ∧ (w (i + b)).length = (w i).length ∧
        v (i + b) = v i ∧ (k : ℤ) * carry (w (i + b)) = h * carry (w i)) ∧
      (∀ i ≤ b, (k : ℤ) * y (i + b) = h * y i) ∧
      y 0 = (k : ℤ) ^ 2 * t ∧ y b = h * k * t ∧ y (2 * b) = (h : ℤ) ^ 2 * t ∧
      winC w v b = k * (h * winQ w v b - k * winP w v b) * t ∧
      winC (fun i => w (i + b)) (fun i => v (i + b)) b =
        h * (h * winQ w v b - k * winP w v b) * t ∧
      t % 2 = 1 ∧ ∃ t₀ : ℤ, t = 3 ^ v (b - 1) * t₀ ∧ t₀ % 3 = 2 := by
  have sc : ∀ i < b, (w i).sum = (w (i + b)).sum ∧ (w i).length = (w (i + b)).length ∧
      v i = v (i + b) := fun i hi => by
    obtain ⟨h1, h2, h3, -⟩ :=
      Circuit.scale (hC i (by omega)) (hC (i + b) (by omega)) (hrec i hi).1 (hrec i hi).2
    exact ⟨h1, h2, h3⟩
  have hC2 : ∀ i < b,
      Circuit (w (i + b)) (v (i + b)) (y (i + b)) (z (i + b)) (y (i + 1 + b)) := fun i hi => by
    have hc := hC (i + b) (by omega)
    rwa [show i + b + 1 = i + 1 + b by omega] at hc
  obtain ⟨h, k, hpos, kpos, hcop, h6, k6, hlt, klt, Ay, Bz, dk, -, hd⟩ :=
    paired_window_content b hb w (fun i => w (i + b)) v (fun i => v (i + b)) y z
      (fun i => y (i + b)) (fun i => z (i + b)) (fun i hi => hC i (by omega)) hC2 hrec
  have Ay' : ∀ i ≤ b, (k : ℤ) * y (i + b) = h * y i := Ay
  have Bc : ∀ i < b, (k : ℤ) * carry (w (i + b)) = h * carry (w i) := fun i hi => (Bz i hi).2
  have e0 : (k : ℤ) * y b = h * y 0 := by simpa using Ay' 0 (Nat.zero_le _)
  have eb : (k : ℤ) * y (b + b) = h * y b := Ay' b le_rfl
  obtain ⟨h5, k5⟩ := five_le_of_differ hd e0 hne
  -- the affine maps of the two copies
  have W1 := window_affine w v y z b (fun i hi => hC i (by omega))
  have W2 : winQ (fun i => w (i + b)) (fun i => v (i + b)) b * y (b + b) =
      winP (fun i => w (i + b)) (fun i => v (i + b)) b * y (0 + b) +
        winC (fun i => w (i + b)) (fun i => v (i + b)) b :=
    window_affine (fun i => w (i + b)) (fun i => v (i + b)) (fun i => y (i + b))
      (fun i => z (i + b)) b hC2
  have eC : (k : ℤ) * winC (fun i => w (i + b)) (fun i => v (i + b)) b = h * winC w v b :=
    winC_scale b (fun i hi => ⟨(sc i hi).1.symm, (sc i hi).2.1.symm, (sc i hi).2.2.symm,
      Bc i hi⟩)
  have kne : (k : ℤ) ≠ 0 := by exact_mod_cast kpos.ne'
  -- `Δ y_0 = k C`
  have E1 : ((h : ℤ) * winQ w v b - k * winP w v b) * y 0 = k * winC w v b := by
    linear_combination (k : ℤ) * W1 - winQ w v b * e0
  have Cpos : 0 < winC w v b :=
    winC_pos b hb (fun i hi => ⟨(hC i (by omega)).ne_nil, (hC i (by omega)).two_le⟩)
  have Dne : (h : ℤ) * winQ w v b - k * winP w v b ≠ 0 := by
    intro e
    rw [e, zero_mul] at E1
    exact (mul_ne_zero kne Cpos.ne') E1.symm
  -- `k ∣ C`
  obtain ⟨G, hG⟩ : (k : ℤ) ∣ winC w v b :=
    dvd_winC b (fun i hi => dk.trans (Finset.gcd_dvd (mem_range.mpr hi)))
  -- `Δ` is prime to `k`
  have c6k : IsCoprime (6 : ℤ) (k : ℤ) := by
    have := Nat.isCoprime_iff_coprime.mpr k6.symm
    simpa using this
  have ck2 : IsCoprime (2 : ℤ) (k : ℤ) :=
    IsCoprime.of_mul_left_left (show IsCoprime ((2 : ℤ) * 3) k by norm_num; exact c6k)
  have chk : IsCoprime (h : ℤ) (k : ℤ) := Nat.isCoprime_iff_coprime.mpr hcop
  have cD : IsCoprime ((h : ℤ) * winQ w v b - k * winP w v b) (k : ℤ) := by
    have h1 : IsCoprime ((h : ℤ) * winQ w v b) (k : ℤ) :=
      chk.mul_left (winQ_isCoprime w v ck2 b)
    have h2 := h1.add_mul_left_left (-winP w v b)
    have e : (h : ℤ) * winQ w v b + k * -winP w v b = h * winQ w v b - k * winP w v b := by ring
    rwa [e] at h2
  obtain ⟨t, ht⟩ : (h : ℤ) * winQ w v b - k * winP w v b ∣ G := by
    have h1 : (h : ℤ) * winQ w v b - k * winP w v b ∣ k * (k * G) :=
      ⟨y 0, by rw [← hG]; exact E1.symm⟩
    exact cD.dvd_of_dvd_mul_left (cD.dvd_of_dvd_mul_left h1)
  have y0 : y 0 = (k : ℤ) ^ 2 * t := by
    have e : ((h : ℤ) * winQ w v b - k * winP w v b) * (y 0 - (k : ℤ) ^ 2 * t) = 0 := by
      rw [hG, ht] at E1
      linear_combination E1
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left Dne)
  have yb : y b = h * k * t := by
    have e : (k : ℤ) * (y b - h * k * t) = 0 := by
      rw [y0] at e0
      linear_combination e0
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left kne)
  have y2b : y (b + b) = (h : ℤ) ^ 2 * t := by
    have e : (k : ℤ) * (y (b + b) - (h : ℤ) ^ 2 * t) = 0 := by
      rw [yb] at eb
      linear_combination eb
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left kne)
  have C1 : winC w v b = k * (h * winQ w v b - k * winP w v b) * t := by
    rw [hG, ht]
    ring
  have C2 : winC (fun i => w (i + b)) (fun i => v (i + b)) b =
      h * (h * winQ w v b - k * winP w v b) * t := by
    have e : (k : ℤ) * (winC (fun i => w (i + b)) (fun i => v (i + b)) b -
        h * (h * winQ w v b - k * winP w v b) * t) = 0 := by
      rw [C1] at eC
      linear_combination eC
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left kne)
  -- the last circuit of the second copy
  have hlast := hC2 (b - 1) (by omega)
  rw [show b - 1 + 1 = b by omega] at hlast
  have vlast : v (b - 1 + b) = v (b - 1) := ((sc (b - 1) (by omega)).2.2).symm
  have todd : t % 2 = 1 := by
    have hodd := hlast.next_odd
    rw [y2b] at hodd
    rcases Int.emod_two_eq_zero_or_one t with h0 | h1
    · exfalso
      have : (h : ℤ) ^ 2 * t % 2 = 0 := by rw [Int.mul_emod, h0]; simp
      omega
    · exact h1
  -- the ternary part of `t`
  have h3 : h % 3 ≠ 0 := by
    intro e
    have : 3 ∣ Nat.gcd h 6 := Nat.dvd_gcd (Nat.dvd_of_mod_eq_zero e) (by norm_num)
    rw [Nat.Coprime.gcd_eq_one h6] at this
    omega
  have c3h : IsCoprime (3 : ℤ) (h : ℤ) := by
    have c6h : IsCoprime (6 : ℤ) (h : ℤ) := by
      have := Nat.isCoprime_iff_coprime.mpr h6.symm
      simpa using this
    exact IsCoprime.of_mul_left_right (show IsCoprime ((2 : ℤ) * 3) h by norm_num; exact c6h)
  have c34 : IsCoprime (3 : ℤ) (4 : ℤ) := ⟨-1, 1, by norm_num⟩
  have hcon := hlast.contract
  rw [vlast, y2b] at hcon
  have cop : IsCoprime ((3 : ℤ) ^ v (b - 1)) (4 ^ v (b - 1) * (h : ℤ) ^ 2) :=
    IsCoprime.pow_left (IsCoprime.mul_right (IsCoprime.pow_right c34) (IsCoprime.pow_right c3h))
  obtain ⟨t₀, ht₀⟩ : (3 : ℤ) ^ v (b - 1) ∣ t := by
    have h1 : (3 : ℤ) ^ v (b - 1) ∣ 4 ^ v (b - 1) * (h : ℤ) ^ 2 * t :=
      ⟨z (b - 1 + b), by linear_combination hcon⟩
    exact cop.dvd_of_dvd_mul_left h1
  have hz : z (b - 1 + b) = 4 ^ v (b - 1) * (h : ℤ) ^ 2 * t₀ := by
    have e : (3 : ℤ) ^ v (b - 1) * (z (b - 1 + b) - 4 ^ v (b - 1) * (h : ℤ) ^ 2 * t₀) = 0 := by
      rw [ht₀] at hcon
      linear_combination -hcon
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left (pow_ne_zero _ (by norm_num)))
  have t₀mod : t₀ % 3 = 2 := by
    obtain ⟨m, hm⟩ := three_dvd_peak_add_one hlast
    rw [hz] at hm
    have hX : (4 : ℤ) ^ v (b - 1) * (h : ℤ) ^ 2 % 3 = 1 := by
      have hh : (h : ℤ) ^ 2 % 3 = 1 := by
        have : (h : ℤ) % 3 = 1 ∨ (h : ℤ) % 3 = 2 := by omega
        rcases this with e | e <;> simp [pow_two, Int.mul_emod, e]
      rw [Int.mul_emod, four_pow_emod_three, hh]
      norm_num
    obtain ⟨q, hq⟩ : ∃ q, (4 : ℤ) ^ v (b - 1) * (h : ℤ) ^ 2 = 3 * q + 1 :=
      ⟨(4 : ℤ) ^ v (b - 1) * (h : ℤ) ^ 2 / 3, by omega⟩
    rw [hq] at hm
    have e : t₀ = 3 * (m - q * t₀) - 1 := by linear_combination hm
    generalize q * t₀ = s at e
    omega
  refine ⟨h, k, t, hcop, h6, k6, h5, k5, hlt, klt, fun i hi => ⟨(sc i hi).1.symm,
    (sc i hi).2.1.symm, (sc i hi).2.2.symm, Bc i hi⟩, Ay', y0, yb, ?_, C1, C2, todd, t₀, ht₀,
    t₀mod⟩
  rw [two_mul]
  exact y2b

/-! ## Size conditions -/

/-- The valley after a contraction of length `v` is divisible by `3 ^ v`. -/
theorem three_pow_dvd_next_valley {w : List ℕ} {v : ℕ} {y z y' : ℤ}
    (h : Circuit w v y z y') : (3 : ℤ) ^ v ∣ y' := by
  have hcop : IsCoprime ((3 : ℤ) ^ v) ((4 : ℤ) ^ v) :=
    IsCoprime.pow ⟨-1, 1, by norm_num⟩
  exact hcop.dvd_of_dvd_mul_left ⟨z, h.contract⟩

/-- In two consecutive copies with scale `h/k` (the data produced by
`two_copies_determinant`), the valley after circuit `i < b` is divisible by
`3^{v_i} k`, and the corresponding valley of the second copy by `3^{v_i} h`. -/
theorem two_copies_valley_dvd (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b h k : ℕ)
    (hC : ∀ i < 2 * b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hhk : h.Coprime k) (hh6 : h.Coprime 6) (hk6 : k.Coprime 6)
    (hv : ∀ i < b, v (i + b) = v i)
    (hy : ∀ i ≤ b, (k : ℤ) * y (i + b) = h * y i) (i : ℕ) (hi : i < b) :
    (3 : ℤ) ^ v i * k ∣ y (i + 1) ∧ (3 : ℤ) ^ v i * h ∣ y (i + 1 + b) := by
  have e := hy (i + 1) (by omega)
  have c3 : ∀ {m : ℕ}, m.Coprime 6 → IsCoprime ((3 : ℤ) ^ v i) (m : ℤ) := fun {m} hm => by
    have h3 : Nat.Coprime 3 m :=
      (Nat.Coprime.coprime_dvd_right (by norm_num : 3 ∣ 6) hm).symm
    have h3' : IsCoprime (3 : ℤ) (m : ℤ) := by
      exact_mod_cast Nat.isCoprime_iff_coprime.mpr h3
    exact h3'.pow_left
  have chk : IsCoprime (h : ℤ) (k : ℤ) := Nat.isCoprime_iff_coprime.mpr hhk
  constructor
  · refine (c3 hk6).mul_dvd (three_pow_dvd_next_valley (hC i (by omega))) ?_
    exact chk.symm.dvd_of_dvd_mul_left ⟨y (i + 1 + b), e.symm⟩
  · have hd := three_pow_dvd_next_valley (hC (i + b) (by omega))
    rw [hv i hi, show i + b + 1 = i + 1 + b by omega] at hd
    refine (c3 hh6).mul_dvd hd ?_
    exact chk.dvd_of_dvd_mul_left ⟨y (i + 1), e⟩

/-- **Size conditions for two consecutive copies.**  With the scale `h/k` of
`two_copies_determinant`: for `i < b` the valley after circuit `i` is a nonzero
multiple of `3^{v_i} k`, so `3^{v_i} k ≤ |y_{i+1}|`. -/
theorem two_copies_size (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b : ℕ)
    (hb : 1 ≤ b)
    (hC : ∀ i < 2 * b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : ∀ i < b, valleyCoord (w i) (y i) = valleyCoord (w (i + b)) (y (i + b)) ∧
      peakCoord (w i) (z i) = peakCoord (w (i + b)) (z (i + b)))
    (hne : y b ≠ y 0) :
    ∃ h k : ℕ, h.Coprime k ∧ 5 ≤ h ∧ 5 ≤ k ∧
      (∀ i ≤ b, (k : ℤ) * y (i + b) = h * y i) ∧
      ∀ i < b, (3 : ℤ) ^ v i * k ∣ y (i + 1) ∧ (3 : ℤ) ^ v i * h ∣ y (i + 1 + b) ∧
        (3 : ℤ) ^ v i * k ≤ |y (i + 1)| := by
  obtain ⟨h, k, t, hhk, hh6, hk6, h5, k5, -, -, hcl, hy, -⟩ :=
    two_copies_determinant w v y z b hb hC hrec hne
  refine ⟨h, k, hhk, h5, k5, hy, fun i hi => ?_⟩
  obtain ⟨d1, d2⟩ := two_copies_valley_dvd w v y z b h k hC hhk hh6 hk6
    (fun j hj => (hcl j hj).2.2.1) hy i hi
  have hne' : y (i + 1) ≠ 0 := (hC (i + 1) (by omega)).y_ne
  exact ⟨d1, d2, Int.le_of_dvd (abs_pos.mpr hne') ((dvd_abs _ _).mpr d1)⟩

/-! ## One circuit per copy -/

/-- **One circuit per copy.**  If two consecutive circuits have the same paired
coordinates and start at different valleys, then with `λ = h/k` and
`Δ = h 2^{S+r+2v} - k 3^{S+v}` there is an integer `t₀`, odd and `≡ 2 (mod 3)`,
such that the carries are `c = k Δ t₀`, `c' = h Δ t₀` and the five endpoints
are `3^v k² t₀`, `4^v h k t₀`, `3^v h k t₀`, `4^v h² t₀`, `3^v h² t₀`
(`research/Consecutive-pair-determinant.md`, Section 2). -/
theorem one_circuit_two_copies (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ)
    (hC : ∀ i < 2, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : valleyCoord (w 0) (y 0) = valleyCoord (w 1) (y 1) ∧
      peakCoord (w 0) (z 0) = peakCoord (w 1) (z 1))
    (hne : y 1 ≠ y 0) :
    ∃ (h k : ℕ) (t₀ : ℤ), h.Coprime k ∧ h.Coprime 6 ∧ k.Coprime 6 ∧ 5 ≤ h ∧ 5 ≤ k ∧
      (w 1).sum = (w 0).sum ∧ (w 1).length = (w 0).length ∧ v 1 = v 0 ∧
      carry (w 0) = k * (h * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
        k * 3 ^ ((w 0).sum + v 0)) * t₀ ∧
      carry (w 1) = h * (h * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
        k * 3 ^ ((w 0).sum + v 0)) * t₀ ∧
      y 0 = 3 ^ v 0 * (k : ℤ) ^ 2 * t₀ ∧ y 1 = 3 ^ v 0 * (h * k) * t₀ ∧
      y 2 = 3 ^ v 0 * (h : ℤ) ^ 2 * t₀ ∧
      z 0 = 4 ^ v 0 * (h * k) * t₀ ∧ z 1 = 4 ^ v 0 * (h : ℤ) ^ 2 * t₀ ∧
      t₀ % 2 = 1 ∧ t₀ % 3 = 2 := by
  obtain ⟨h, k, t, hcop, h6, k6, h5, k5, -, -, hcl, -, y0, y1, y2, C1, -, todd, t₀, ht₀, t₀mod⟩ :=
    two_copies_determinant w v y z 1 le_rfl (by simpa using hC)
      (fun i hi => by
        obtain rfl : i = 0 := by omega
        simpa using hrec)
      hne
  obtain ⟨eS, eL, ev, ec⟩ := hcl 0 (by norm_num)
  simp only [Nat.zero_add] at eS eL ev ec
  have ht₀' : t = 3 ^ v 0 * t₀ := by simpa using ht₀
  have p3 : (3 : ℤ) ^ v 0 ≠ 0 := pow_ne_zero _ (by norm_num)
  have kne : (k : ℤ) ≠ 0 := by
    have : 0 < k := by omega
    exact_mod_cast this.ne'
  have c0 : carry (w 0) = k * (h * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
      k * 3 ^ ((w 0).sum + v 0)) * t₀ := by
    have e : (3 : ℤ) ^ v 0 * (carry (w 0) - k * (h * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
        k * 3 ^ ((w 0).sum + v 0)) * t₀) = 0 := by
      simp only [winC_succ, winC_zero, winQ_succ, winQ_zero, winP_succ, winP_zero, mul_zero,
        zero_add, mul_one] at C1
      rw [ht₀'] at C1
      linear_combination C1
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left p3)
  have c1 : carry (w 1) = h * (h * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
      k * 3 ^ ((w 0).sum + v 0)) * t₀ := by
    have e : (k : ℤ) * (carry (w 1) - h * (h * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
        k * 3 ^ ((w 0).sum + v 0)) * t₀) = 0 := by
      rw [c0] at ec
      linear_combination ec
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left kne)
  have hz0 : z 0 = 4 ^ v 0 * (h * k) * t₀ := by
    have hc := (hC 0 (by norm_num)).contract
    simp only [Nat.zero_add] at hc
    have e : (3 : ℤ) ^ v 0 * (z 0 - 4 ^ v 0 * (h * k) * t₀) = 0 := by
      rw [y1, ht₀'] at hc
      linear_combination -hc
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left p3)
  have hz1 : z 1 = 4 ^ v 0 * (h : ℤ) ^ 2 * t₀ := by
    have hc := (hC 1 (by norm_num)).contract
    rw [ev] at hc
    have y2' : y (1 + 1) = (h : ℤ) ^ 2 * t := y2
    have e : (3 : ℤ) ^ v 0 * (z 1 - 4 ^ v 0 * (h : ℤ) ^ 2 * t₀) = 0 := by
      rw [y2', ht₀'] at hc
      linear_combination -hc
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left p3)
  have t₀odd : t₀ % 2 = 1 := by
    rw [ht₀'] at todd
    rcases Int.emod_two_eq_zero_or_one t₀ with h0 | h1
    · exfalso
      have : (3 : ℤ) ^ v 0 * t₀ % 2 = 0 := by rw [Int.mul_emod, h0]; simp
      omega
    · exact h1
  refine ⟨h, k, t₀, hcop, h6, k6, h5, k5, eS, eL, ev, c0, c1, ?_, ?_, ?_, hz0, hz1, t₀odd,
    t₀mod⟩
  · rw [y0, ht₀']; ring
  · rw [y1, ht₀']; ring
  · have y2' : y 2 = (h : ℤ) ^ 2 * t := y2
    rw [y2', ht₀']; ring

/-- **The approximation inequality for one circuit per copy.**  In the situation
of `one_circuit_two_copies`, `2 k |h 2^{S+r+2v} - k 3^{S+v}| < 2^{S+r+2v}`, i.e.
`|3^{S+v} / 2^{S+r+2v} - h/k| < 1/(2k²)`. -/
theorem one_circuit_approx (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ)
    (hC : ∀ i < 2, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : valleyCoord (w 0) (y 0) = valleyCoord (w 1) (y 1) ∧
      peakCoord (w 0) (z 0) = peakCoord (w 1) (z 1))
    (hne : y 1 ≠ y 0) :
    ∃ h k : ℕ, h.Coprime k ∧ 0 < k ∧ (k : ℤ) * carry (w 1) = h * carry (w 0) ∧
      2 * (k : ℤ) * |(h : ℤ) * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
        k * 3 ^ ((w 0).sum + v 0)| < 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) := by
  obtain ⟨h, k, t₀, hcop, -, -, h5, k5, eS, eL, -, c0, c1, -, -, -, -, -, -, -⟩ :=
    one_circuit_two_copies w v y z hC hrec hne
  have hc0 := hC 0 (by norm_num)
  have hc1 := hC 1 (by norm_num)
  have p0 : 0 < carry (w 0) := carry_pos hc0.ne_nil hc0.two_le
  have p1 : 0 < carry (w 1) := carry_pos hc1.ne_nil hc1.two_le
  obtain ⟨sb0, -, -⟩ := shift_bounds (w 0) hc0.two_le
  obtain ⟨sb1, -, -⟩ := shift_bounds (w 1) hc1.two_le
  rw [eS, eL] at sb1
  have hv : 1 ≤ v 0 := hc0.one_le_v
  have eP : (3 : ℤ) ^ ((w 0).sum + v 0) = 3 ^ (w 0).sum * 3 ^ v 0 := pow_add _ _ _
  have p3v : (3 : ℤ) ≤ 3 ^ v 0 := by
    calc (3 : ℤ) = 3 ^ 1 := by norm_num
      _ ≤ 3 ^ v 0 := pow_le_pow_right₀ (by norm_num) hv
  have Dpos : (0 : ℤ) < 2 ^ ((w 0).sum + (w 0).length) := by positivity
  have Npos : (0 : ℤ) < 3 ^ (w 0).sum := by positivity
  have hh : (0 : ℤ) < h := by
    have : 0 < h := by omega
    exact_mod_cast this
  have hk : (1 : ℤ) ≤ k := by
    have : 1 ≤ k := by omega
    exact_mod_cast this
  refine ⟨h, k, hcop, by omega, by rw [c0, c1]; ring, ?_⟩
  generalize hΔ : (h : ℤ) * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
    k * 3 ^ ((w 0).sum + v 0) = Δ at c0 c1 ⊢
  rw [eP] at hΔ
  generalize (2 : ℤ) ^ ((w 0).sum + (w 0).length + 2 * v 0) = Q at hΔ ⊢
  generalize (3 : ℤ) ^ (w 0).sum = N at hΔ sb0 sb1 Npos
  generalize (2 : ℤ) ^ ((w 0).sum + (w 0).length) = D at sb0 sb1 Dpos
  generalize (3 : ℤ) ^ v 0 = T at hΔ p3v
  have t₀ne : t₀ ≠ 0 := by
    rintro rfl
    simp at c0
    omega
  have t1 : 1 ≤ |t₀| := Int.one_le_abs t₀ne
  have E0 : 0 ≤ |Δ| := abs_nonneg _
  have kE : (k : ℤ) * |Δ| < N := by
    have e : (k : ℤ) * |Δ| * |t₀| = carry (w 0) := by
      rw [← abs_of_pos p0, c0, abs_mul, abs_mul, abs_of_pos (by linarith : (0 : ℤ) < k)]
    have : (k : ℤ) * |Δ| ≤ (k : ℤ) * |Δ| * |t₀| :=
      le_mul_of_one_le_right (mul_nonneg (by linarith) E0) t1
    linarith
  have hE : (h : ℤ) * |Δ| < N := by
    have e : (h : ℤ) * |Δ| * |t₀| = carry (w 1) := by
      rw [← abs_of_pos p1, c1, abs_mul, abs_mul, abs_of_pos hh]
    have : (h : ℤ) * |Δ| ≤ (h : ℤ) * |Δ| * |t₀| :=
      le_mul_of_one_le_right (mul_nonneg hh.le E0) t1
    linarith
  have kpos : (0 : ℤ) < k := by linarith
  have step1 : (h : ℤ) * (2 * k * |Δ|) < 2 * k * N := by
    have := mul_lt_mul_of_pos_left hE (by linarith : (0 : ℤ) < 2 * k)
    linarith
  have kN : N ≤ (k : ℤ) * N := le_mul_of_one_le_left Npos.le hk
  have kNT : 3 * ((k : ℤ) * N) ≤ k * (N * T) := by
    have := mul_le_mul_of_nonneg_left p3v (mul_nonneg kpos.le Npos.le)
    linarith
  have key : (h : ℤ) * (2 * k * |Δ|) < h * Q := by
    rcases le_or_gt 0 Δ with hpos | hneg
    · have h1 : (k : ℤ) * (N * T) ≤ h * Q := by linarith
      linarith
    · have eabs : |Δ| = -Δ := abs_of_neg hneg
      have h2 : |Δ| < N := by
        have : |Δ| ≤ (k : ℤ) * |Δ| := le_mul_of_one_le_left E0 hk
        linarith
      have h1 : (h : ℤ) * Q = k * (N * T) - |Δ| := by rw [eabs, ← hΔ]; ring
      linarith
  exact lt_of_mul_lt_mul_left key hh.le

/-- **Legendre's criterion for one circuit per copy.**  If two consecutive
circuits have the same paired coordinates and start at different valleys, the
ratio `c'/c` of their carries is a convergent of the continued fraction of
`3^{S+v} / 2^{S+r+2v}` (`S`, `r` the clocks of the expanding words, `v` the
contraction length). -/
theorem one_circuit_convergent (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ)
    (hC : ∀ i < 2, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : valleyCoord (w 0) (y 0) = valleyCoord (w 1) (y 1) ∧
      peakCoord (w 0) (z 0) = peakCoord (w 1) (z 1))
    (hne : y 1 ≠ y 0) :
    ∃ n : ℕ, (carry (w 1) : ℚ) / (carry (w 0) : ℚ) =
      ((3 : ℝ) ^ ((w 0).sum + v 0) / 2 ^ ((w 0).sum + (w 0).length + 2 * v 0)).convergent n := by
  obtain ⟨h, k, hcop, kpos, hck, hkey⟩ := one_circuit_approx w v y z hC hrec hne
  have c0ne : carry (w 0) ≠ 0 := (hC 0 (by norm_num)).carry_ne_zero
  have kposZ : (0 : ℤ) < k := by exact_mod_cast kpos
  have hq : (carry (w 1) : ℚ) / (carry (w 0) : ℚ) = ((h : ℤ) : ℚ) / ((k : ℤ) : ℚ) := by
    have c0ne' : (carry (w 0) : ℚ) ≠ 0 := by exact_mod_cast c0ne
    have kne' : (((k : ℤ) : ℚ)) ≠ 0 := by exact_mod_cast kposZ.ne'
    rw [div_eq_div_iff c0ne' kne']
    have : ((carry (w 1) * (k : ℤ) : ℤ) : ℚ) = (((h : ℤ) * carry (w 0) : ℤ) : ℚ) := by
      rw [← hck]; push_cast; ring
    exact_mod_cast this
  have hden : ((((h : ℤ) : ℚ) / ((k : ℤ) : ℚ)).den : ℤ) = k :=
    Rat.den_div_eq_of_coprime kposZ (by simpa using hcop)
  have hden' : (((((h : ℤ) : ℚ) / ((k : ℤ) : ℚ)).den : ℕ) : ℝ) = k := by exact_mod_cast hden
  rw [hq]
  apply Real.exists_rat_eq_convergent
  rw [hden']
  have kR : (0 : ℝ) < k := by exact_mod_cast kpos
  have QR : (0 : ℝ) < 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) := by positivity
  have keyR : 2 * (k : ℝ) * |(h : ℝ) * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
      k * 3 ^ ((w 0).sum + v 0)| < 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) := by
    exact_mod_cast hkey
  have e : (3 : ℝ) ^ ((w 0).sum + v 0) / 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) -
      ((((h : ℤ) : ℚ) / ((k : ℤ) : ℚ) : ℚ) : ℝ) =
      -((h : ℝ) * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) - k * 3 ^ ((w 0).sum + v 0)) /
        (k * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0)) := by
    push_cast
    field_simp
    ring
  rw [e, abs_div, abs_neg, abs_of_pos (mul_pos kR QR), div_lt_div_iff₀ (mul_pos kR QR)
    (by positivity)]
  nlinarith [mul_lt_mul_of_pos_left keyR kR]

/-- **Converse for one circuit per copy.**  Let `w`, `w'` be expanding words of
one clock class and `v ≥ 1`.  If, with `Δ = h 2^{S+r+2v} - k 3^{S+v}`, the
carries are `c = k Δ t₀` and `c' = h Δ t₀` for integers `h ≠ k` and `t₀`, then
the five endpoints of `one_circuit_two_copies` form two consecutive circuits
with the same paired coordinates and different starting valleys.  (The first
valley is divisible by `3^v`, so it is preceded by a contraction.) -/
theorem one_circuit_two_copies_exist {w w' : List ℕ} {v : ℕ} {h k t₀ : ℤ}
    (hne : w ≠ []) (hw : ∀ a ∈ w, 2 ≤ a) (hne' : w' ≠ []) (hw' : ∀ a ∈ w', 2 ≤ a)
    (hS : w'.sum = w.sum) (hL : w'.length = w.length) (hv : 1 ≤ v) (hhk : h ≠ k)
    (hc : carry w = k * (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * t₀)
    (hc' : carry w' = h * (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * t₀) :
    Circuit w v (3 ^ v * k ^ 2 * t₀) (4 ^ v * (h * k) * t₀) (3 ^ v * (h * k) * t₀) ∧
      Circuit w' v (3 ^ v * (h * k) * t₀) (4 ^ v * h ^ 2 * t₀) (3 ^ v * h ^ 2 * t₀) ∧
      valleyCoord w (3 ^ v * k ^ 2 * t₀) = valleyCoord w' (3 ^ v * (h * k) * t₀) ∧
      peakCoord w (4 ^ v * (h * k) * t₀) = peakCoord w' (4 ^ v * h ^ 2 * t₀) ∧
      3 ^ v * (h * k) * t₀ ≠ 3 ^ v * k ^ 2 * t₀ := by
  have p0 : 0 < carry w := carry_pos hne hw
  have p1 : 0 < carry w' := carry_pos hne' hw'
  have o0 : Odd (carry w) := by
    cases w with
    | nil => exact absurd rfl hne
    | cons a t => exact Int.odd_iff.mpr (carry_odd (hw a (by simp)) t)
  have o1 : Odd (carry w') := by
    cases w' with
    | nil => exact absurd rfl hne'
    | cons a t => exact Int.odd_iff.mpr (carry_odd (hw' a (by simp)) t)
  have e4 : (2 : ℤ) ^ (w.sum + w.length + 2 * v) = 2 ^ (w.sum + w.length) * 4 ^ v := by
    rw [pow_add, pow_mul]
    norm_num
  have e3 : (3 : ℤ) ^ (w.sum + v) = 3 ^ w.sum * 3 ^ v := pow_add _ _ _
  rw [e4, e3] at hc hc'
  rw [hc] at p0 o0
  rw [hc'] at p1 o1
  obtain ⟨okΔ, ot⟩ := Int.odd_mul.mp o0
  obtain ⟨ok, -⟩ := Int.odd_mul.mp okΔ
  obtain ⟨ohΔ, -⟩ := Int.odd_mul.mp o1
  obtain ⟨oh, -⟩ := Int.odd_mul.mp ohΔ
  have kne : k ≠ 0 := by rintro rfl; simp at p0
  have hne0 : h ≠ 0 := by rintro rfl; simp at p1
  have tne : t₀ ≠ 0 := by rintro rfl; simp at p0
  have Δne : h * (2 ^ (w.sum + w.length) * 4 ^ v) - k * (3 ^ w.sum * 3 ^ v) ≠ 0 := by
    intro e
    rw [e] at p0
    simp at p0
  have o3 : Odd ((3 : ℤ) ^ v) := Odd.pow (by decide)
  have p3 : (3 : ℤ) ^ v ≠ 0 := pow_ne_zero _ (by norm_num)
  have C1 : Circuit w v (3 ^ v * k ^ 2 * t₀) (4 ^ v * (h * k) * t₀) (3 ^ v * (h * k) * t₀) :=
    { ne_nil := hne
      two_le := hw
      one_le_v := hv
      y_ne := mul_ne_zero (mul_ne_zero p3 (pow_ne_zero _ kne)) tne
      next_odd := Int.odd_iff.mp ((o3.mul (oh.mul ok)).mul ot)
      expand := by rw [hc]; ring
      contract := by ring }
  have C2 : Circuit w' v (3 ^ v * (h * k) * t₀) (4 ^ v * h ^ 2 * t₀) (3 ^ v * h ^ 2 * t₀) :=
    { ne_nil := hne'
      two_le := hw'
      one_le_v := hv
      y_ne := mul_ne_zero (mul_ne_zero p3 (mul_ne_zero hne0 kne)) tne
      next_odd := Int.odd_iff.mp ((o3.mul (oh.pow)).mul ot)
      expand := by rw [hS, hL, hc']; ring
      contract := by ring }
  have kQ : (k : ℚ) ≠ 0 := by exact_mod_cast kne
  have hQ : (h : ℚ) ≠ 0 := by exact_mod_cast hne0
  have tQ : (t₀ : ℚ) ≠ 0 := by exact_mod_cast tne
  have ΔQ : (h : ℚ) * (2 ^ (w.sum + w.length) * 4 ^ v) - k * (3 ^ w.sum * 3 ^ v) ≠ 0 := by
    have : ((h * (2 ^ (w.sum + w.length) * 4 ^ v) - k * (3 ^ w.sum * 3 ^ v) : ℤ) : ℚ) ≠ 0 :=
      Int.cast_ne_zero.mpr Δne
    push_cast at this
    exact this
  refine ⟨C1, C2, ?_, ?_, ?_⟩
  · simp only [valleyCoord, hS, hL, hc, hc']
    push_cast
    field_simp
  · simp only [peakCoord, hS, hL, hc, hc']
    push_cast
    field_simp
  · intro e
    apply hhk
    have e' : (3 : ℤ) ^ v * k * t₀ * (h - k) = 0 := by linear_combination e
    have := (mul_eq_zero.mp e').resolve_left (mul_ne_zero (mul_ne_zero p3 kne) tne)
    linarith

/-! ## One circuit per copy: the criterion without valleys -/

/-- **Necessity of the divisibility.**  In the situation of
`one_circuit_two_copies`, with `β = S + r + 2v`, `a = S + v` and
`F = 2^β c' - 3^a c`: `F` divides `c²`, and the first two valleys are
`y₀ = 3^v c² / F`, `y₁ = 3^v c c' / F`. -/
theorem one_circuit_dvd (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ)
    (hC : ∀ i < 2, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : valleyCoord (w 0) (y 0) = valleyCoord (w 1) (y 1) ∧
      peakCoord (w 0) (z 0) = peakCoord (w 1) (z 1))
    (hne : y 1 ≠ y 0) :
    (2 ^ ((w 0).sum + (w 0).length + 2 * v 0) * carry (w 1) -
        3 ^ ((w 0).sum + v 0) * carry (w 0)) ∣ carry (w 0) ^ 2 ∧
      y 0 * (2 ^ ((w 0).sum + (w 0).length + 2 * v 0) * carry (w 1) -
        3 ^ ((w 0).sum + v 0) * carry (w 0)) = 3 ^ v 0 * carry (w 0) ^ 2 ∧
      y 1 * (2 ^ ((w 0).sum + (w 0).length + 2 * v 0) * carry (w 1) -
        3 ^ ((w 0).sum + v 0) * carry (w 0)) = 3 ^ v 0 * (carry (w 0) * carry (w 1)) := by
  obtain ⟨h, k, t₀, -, -, -, -, -, -, -, -, c0, c1, y0, y1, -⟩ :=
    one_circuit_two_copies w v y z hC hrec hne
  refine ⟨⟨(k : ℤ) ^ 2 * t₀, ?_⟩, ?_, ?_⟩
  · rw [c0, c1]; ring
  · rw [y0, c0, c1]; ring
  · rw [y1, c0, c1]; ring

/-- **Sufficiency of the divisibility.**  Let `w ≠ w'` be expanding words of one
clock class and `v ≥ 1`.  If `F = 2^β c' - 3^a c` divides `c²`
(`β = S + r + 2v`, `a = S + v`), then there are two consecutive circuits with
words `w`, `w'`, contraction length `v`, the same paired coordinates and
different starting valleys. -/
theorem one_circuit_two_copies_of_dvd {w w' : List ℕ} {v : ℕ}
    (hne : w ≠ []) (hw : ∀ a ∈ w, 2 ≤ a) (hne' : w' ≠ []) (hw' : ∀ a ∈ w', 2 ≤ a)
    (hS : w'.sum = w.sum) (hL : w'.length = w.length) (hv : 1 ≤ v) (hww : w ≠ w')
    (hd : (2 ^ (w.sum + w.length + 2 * v) * carry w' - 3 ^ (w.sum + v) * carry w) ∣
      carry w ^ 2) :
    ∃ y₀ z₀ y₁ z₁ y₂ : ℤ, Circuit w v y₀ z₀ y₁ ∧ Circuit w' v y₁ z₁ y₂ ∧
      valleyCoord w y₀ = valleyCoord w' y₁ ∧ peakCoord w z₀ = peakCoord w' z₁ ∧ y₁ ≠ y₀ := by
  have p0 : 0 < carry w := carry_pos hne hw
  have o0 : carry w % 2 = 1 := by
    cases w with
    | nil => exact absurd rfl hne
    | cons a t => exact carry_odd (hw a (by simp)) t
  have cne : carry w ≠ carry w' := fun e =>
    hww (carry_injective (fun a ha => le_trans (by norm_num) (hw a ha))
      (fun a ha => le_trans (by norm_num) (hw' a ha)) hL.symm hS.symm e)
  have gpos : 0 < Int.gcd (carry w) (carry w') := Int.gcd_pos_of_ne_zero_left _ p0.ne'
  obtain ⟨k, h, hkh, ek, eh⟩ := Int.exists_gcd_one gpos
  have gposZ : (0 : ℤ) < (Int.gcd (carry w) (carry w') : ℤ) := by exact_mod_cast gpos
  generalize ((Int.gcd (carry w) (carry w') : ℕ) : ℤ) = g at ek eh gposZ
  have cop : IsCoprime k h := Int.isCoprime_iff_gcd_eq_one.mpr hkh
  have kodd : k % 2 = 1 := by
    have : Odd (k * g) := by rw [← ek]; exact Int.odd_iff.mpr o0
    exact Int.odd_iff.mp (Int.odd_mul.mp this).1
  have c2 : IsCoprime (2 : ℤ) k := Int.prime_two.coprime_iff_not_dvd.mpr (by omega)
  have copΔ : IsCoprime (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) k := by
    have e : h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v) =
        h * 2 ^ (w.sum + w.length + 2 * v) + k * (-3 ^ (w.sum + v)) := by ring
    rw [e]
    exact (IsCoprime.mul_left cop.symm c2.pow_left).add_mul_left_left _
  have hΔg : (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) ∣ k ^ 2 * g := by
    obtain ⟨x, hx⟩ := hd
    refine ⟨x, ?_⟩
    have e : g * (k ^ 2 * g -
        (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * x) = 0 := by
      rw [ek, eh] at hx
      linear_combination hx
    have := (mul_eq_zero.mp e).resolve_left gposZ.ne'
    linarith
  obtain ⟨t₀, ht⟩ : (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) ∣ g :=
    (copΔ.pow_right (n := 2)).dvd_of_dvd_mul_left hΔg
  have hhk : h ≠ k := by
    rintro rfl
    exact cne (by rw [ek, eh])
  have hc : carry w =
      k * (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * t₀ := by
    rw [mul_assoc, ← ht]; exact ek
  have hc' : carry w' =
      h * (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * t₀ := by
    rw [mul_assoc, ← ht]; exact eh
  obtain ⟨C1, C2, e1, e2, e3⟩ :=
    one_circuit_two_copies_exist hne hw hne' hw' hS hL hv hhk hc hc'
  exact ⟨_, _, _, _, _, C1, C2, e1, e2, e3⟩

/-- **Criterion without valleys.**  For two different expanding words `w`, `w'`
of one clock class `(S, r)` and a contraction length `v ≥ 1`: two consecutive
circuits with these words and this contraction length, the same paired
coordinates and different starting valleys exist if and only if
`2^{S+r+2v} c' - 3^{S+v} c` divides `c²`. -/
theorem one_circuit_iff_dvd {w w' : List ℕ} {v : ℕ}
    (hne : w ≠ []) (hw : ∀ a ∈ w, 2 ≤ a) (hne' : w' ≠ []) (hw' : ∀ a ∈ w', 2 ≤ a)
    (hS : w'.sum = w.sum) (hL : w'.length = w.length) (hv : 1 ≤ v) (hww : w ≠ w') :
    (∃ y₀ z₀ y₁ z₁ y₂ : ℤ, Circuit w v y₀ z₀ y₁ ∧ Circuit w' v y₁ z₁ y₂ ∧
      valleyCoord w y₀ = valleyCoord w' y₁ ∧ peakCoord w z₀ = peakCoord w' z₁ ∧ y₁ ≠ y₀) ↔
    (2 ^ (w.sum + w.length + 2 * v) * carry w' - 3 ^ (w.sum + v) * carry w) ∣ carry w ^ 2 := by
  constructor
  · rintro ⟨y₀, z₀, y₁, z₁, y₂, C1, C2, e1, e2, e3⟩
    have hC : ∀ i < 2, Circuit ((fun i => if i = 0 then w else w') i) ((fun _ => v) i)
        ((fun i => if i = 0 then y₀ else if i = 1 then y₁ else y₂) i)
        ((fun i => if i = 0 then z₀ else z₁) i)
        ((fun i => if i = 0 then y₀ else if i = 1 then y₁ else y₂) (i + 1)) := by
      intro i hi
      interval_cases i
      · simpa using C1
      · simpa using C2
    have := (one_circuit_dvd (fun i => if i = 0 then w else w') (fun _ => v)
      (fun i => if i = 0 then y₀ else if i = 1 then y₁ else y₂)
      (fun i => if i = 0 then z₀ else z₁) hC (by simpa using ⟨e1, e2⟩) (by simpa using e3)).1
    simpa using this
  · exact one_circuit_two_copies_of_dvd hne hw hne' hw' hS hL hv hww

/-! ## One circuit per copy: the quality of the approximation -/

/-- **Sharp approximation inequality.**  If the carry of an expanding word `w'`
of the clock class of `w` is `c' = h Δ t₀` with `Δ = h 2^β - k 3^a`
(`β = S + r + 2v`, `a = S + v`) and `h, k > 0`, then
`(3^v k |t₀| - 1) |Δ| < 2^β`, i.e.
`|3^a / 2^β - h/k| < 1 / (k (3^v k |t₀| - 1))`.  Only `c' ≤ 3^S - 2^{S+r}` is
used. -/
theorem one_circuit_quality {w w' : List ℕ} {v : ℕ} {h k t₀ : ℤ}
    (hne' : w' ≠ []) (hw' : ∀ a ∈ w', 2 ≤ a)
    (hS : w'.sum = w.sum) (hL : w'.length = w.length) (hh : 0 < h) (hk : 0 < k)
    (hc' : carry w' = h * (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * t₀) :
    (3 ^ v * k * |t₀| - 1) * |h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)| <
      2 ^ (w.sum + w.length + 2 * v) := by
  have p1 : 0 < carry w' := carry_pos hne' hw'
  obtain ⟨sb, -, -⟩ := shift_bounds w' hw'
  rw [hS, hL] at sb
  have e4 : (2 : ℤ) ^ (w.sum + w.length + 2 * v) = 2 ^ (w.sum + w.length) * 4 ^ v := by
    rw [pow_add, pow_mul]
    norm_num
  have e3 : (3 : ℤ) ^ (w.sum + v) = 3 ^ w.sum * 3 ^ v := pow_add _ _ _
  have Dpos : (0 : ℤ) < 2 ^ (w.sum + w.length) := by positivity
  have Tpos : (0 : ℤ) < 3 ^ v := by positivity
  rw [e4, e3] at hc' ⊢
  clear e4 e3
  generalize hΔ : h * (2 ^ (w.sum + w.length) * 4 ^ v) - k * (3 ^ w.sum * 3 ^ v) = Δ at hc' ⊢
  generalize (2 : ℤ) ^ (w.sum + w.length) = D at hΔ sb Dpos ⊢
  generalize (3 : ℤ) ^ w.sum = N at hΔ sb
  generalize (3 : ℤ) ^ v = T at hΔ Tpos ⊢
  generalize (4 : ℤ) ^ v = V at hΔ ⊢
  have habs : h * |Δ| * |t₀| = carry w' := by
    rw [← abs_of_pos p1, hc', abs_mul, abs_mul, abs_of_pos hh]
  have E0 : 0 ≤ |Δ| := abs_nonneg _
  have hle : h * |Δ| * |t₀| ≤ N - D := by rw [habs]; exact sb
  have h1 : T * k * (h * |Δ| * |t₀|) ≤ T * k * (N - D) :=
    mul_le_mul_of_nonneg_left hle (mul_pos Tpos hk).le
  have h2 : -Δ ≤ |Δ| := neg_le_abs Δ
  have h3 : |Δ| ≤ h * |Δ| := le_mul_of_one_le_left E0 hh
  have h4 : 0 < T * k * D := mul_pos (mul_pos Tpos hk) Dpos
  have key : h * ((T * k * |t₀| - 1) * |Δ|) < h * (D * V) := by
    nlinarith [h1, h2, h3, h4, hΔ]
  exact lt_of_mul_lt_mul_left key hh.le

/-- **Quality of the approximation for one circuit per copy.**  In the situation
of `one_circuit_two_copies`: `(3^v k |t₀| - 1) |Δ| < 2^β`, where `t₀ ≠ 0` and
`t₀ ≥ 5` when the first valley is positive.  Since `h/k` is a convergent of
`3^a / 2^β` (`one_circuit_convergent`), the partial quotient following it is
larger than `3^v |t₀| - 3` (note `research/One-circuit-case.md`, Section 3; this
last step is not formalized). -/
theorem one_circuit_quality_of_two_copies (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ)
    (hC : ∀ i < 2, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : valleyCoord (w 0) (y 0) = valleyCoord (w 1) (y 1) ∧
      peakCoord (w 0) (z 0) = peakCoord (w 1) (z 1))
    (hne : y 1 ≠ y 0) :
    ∃ (h k : ℕ) (t₀ : ℤ), h.Coprime k ∧ 5 ≤ h ∧ 5 ≤ k ∧
      (k : ℤ) * carry (w 1) = h * carry (w 0) ∧
      y 0 = 3 ^ v 0 * (k : ℤ) ^ 2 * t₀ ∧ t₀ ≠ 0 ∧ (0 < y 0 → 5 ≤ t₀) ∧
      (3 ^ v 0 * (k : ℤ) * |t₀| - 1) *
          |(h : ℤ) * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) - k * 3 ^ ((w 0).sum + v 0)| <
        2 ^ ((w 0).sum + (w 0).length + 2 * v 0) := by
  obtain ⟨h, k, t₀, hcop, -, -, h5, k5, eS, eL, -, c0, c1, y0, -, -, -, -, todd, tmod⟩ :=
    one_circuit_two_copies w v y z hC hrec hne
  have hc1 := hC 1 (by norm_num)
  have hhZ : (0 : ℤ) < h := by exact_mod_cast (by omega : 0 < h)
  have hkZ : (0 : ℤ) < k := by exact_mod_cast (by omega : 0 < k)
  refine ⟨h, k, t₀, hcop, h5, k5, by rw [c0, c1]; ring, y0, ?_, ?_, ?_⟩
  · intro e
    rw [e] at todd
    omega
  · intro hpos
    have hpk : (0 : ℤ) < 3 ^ v 0 * (k : ℤ) ^ 2 := by positivity
    have tpos : 0 < t₀ := by
      by_contra hn
      have := mul_nonpos_of_nonneg_of_nonpos hpk.le (not_lt.mp hn)
      rw [y0] at hpos
      linarith
    omega
  · exact one_circuit_quality hc1.ne_nil hc1.two_le eS eL hhZ hkZ c1

/-! ## The common divisor of two carries of one class -/

/-- Words with a common prefix `s` and a common suffix `t` whose middle parts
have the same sum and length: the carry difference is
`3^{S_t} 2^{K_s}` times the carry difference of the middle parts. -/
theorem carry_sandwich_sub (s t : List ℕ) {m m' : List ℕ} (hlen : m.length = m'.length)
    (hsum : m.sum = m'.sum) :
    carry (s ++ m ++ t) - carry (s ++ m' ++ t) =
      3 ^ t.sum * 2 ^ (s.sum + s.length) * (carry m - carry m') := by
  rw [carry_append (s ++ m) t, carry_append (s ++ m') t, carry_append s m, carry_append s m']
  simp only [List.sum_append, List.length_append, hlen, hsum]
  ring

/-- A common divisor, prime to six, of the carries of `s m t` and `s m' t`
divides the carry difference of the middle parts. -/
theorem dvd_middle_sub {s t m m' : List ℕ} {g : ℤ} (hlen : m.length = m'.length)
    (hsum : m.sum = m'.sum) (h2 : IsCoprime g 2) (h3 : IsCoprime g 3)
    (h : g ∣ carry (s ++ m ++ t)) (h' : g ∣ carry (s ++ m' ++ t)) :
    g ∣ carry m - carry m' := by
  have hd : g ∣ 3 ^ t.sum * 2 ^ (s.sum + s.length) * (carry m - carry m') := by
    rw [← carry_sandwich_sub s t hlen hsum]
    exact dvd_sub h h'
  exact (IsCoprime.mul_right h3.pow_right h2.pow_right).dvd_of_dvd_mul_left hd

/-- **The scale of a one-circuit configuration divides the middle difference.**
If the carries of `s m t` and `s m' t` are `k Δ t₀` and `h Δ t₀`, then
`Δ t₀` divides `c_m - c_{m'}`. -/
theorem one_circuit_scale_dvd_middle {s t m m' : List ℕ} {h k Δ t₀ : ℤ}
    (hne : s ++ m ++ t ≠ []) (hw : ∀ a ∈ s ++ m ++ t, 2 ≤ a)
    (hlen : m.length = m'.length) (hsum : m.sum = m'.sum)
    (hc : carry (s ++ m ++ t) = k * Δ * t₀) (hc' : carry (s ++ m' ++ t) = h * Δ * t₀) :
    Δ * t₀ ∣ carry m - carry m' := by
  have h6 : IsCoprime (carry (s ++ m ++ t)) 6 :=
    Int.isCoprime_iff_gcd_eq_one.mpr (carry_gcd_six hne hw)
  have e : carry (s ++ m ++ t) = Δ * t₀ * k := by rw [hc]; ring
  rw [e] at h6
  have g6 : IsCoprime (Δ * t₀) (2 * 3) := by
    have := h6.of_mul_left_left
    norm_num at this ⊢
    exact this
  exact dvd_middle_sub hlen hsum g6.of_mul_right_left g6.of_mul_right_right
    ⟨k, by rw [hc]; ring⟩ ⟨h, by rw [hc']; ring⟩

/-- The carry of a two-label word:
`c_{(p,q)} = 3^{p+q-1} - 2^{p+q} + 2^{p-1} 3^{q-1}`. -/
theorem carry_pair {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) :
    carry [p, q] = 3 ^ (p + q - 1) - 2 ^ (p + q) + 2 ^ (p - 1) * 3 ^ (q - 1) := by
  obtain ⟨p, rfl⟩ : ∃ p', p = p' + 1 := ⟨p - 1, by omega⟩
  obtain ⟨q, rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
  have e : p + 1 + (q + 1) - 1 = p + q + 1 := by omega
  simp only [carry, runCarry, List.sum_cons, List.sum_nil, Nat.add_sub_cancel, add_zero, e]
  ring

/-- Two-label words of one class: `c_{(p,q+d)} - c_{(p+d,q)} =
2^{p-1} 3^{q-1} (3^d - 2^d)`. -/
theorem carry_pair_sub {p q : ℕ} (d : ℕ) (hp : 1 ≤ p) (hq : 1 ≤ q) :
    carry [p, q + d] - carry [p + d, q] = 2 ^ (p - 1) * 3 ^ (q - 1) * (3 ^ d - 2 ^ d) := by
  obtain ⟨p, rfl⟩ : ∃ p', p = p' + 1 := ⟨p - 1, by omega⟩
  obtain ⟨q, rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
  rw [carry_pair (by omega) (by omega), carry_pair (by omega) (by omega)]
  have e1 : p + 1 + (q + 1 + d) - 1 = p + q + d + 1 := by omega
  have e2 : p + 1 + d + (q + 1) - 1 = p + q + d + 1 := by omega
  have e3 : q + 1 + d - 1 = q + d := by omega
  have e4 : p + 1 + d - 1 = p + d := by omega
  rw [e1, e2, e3, e4]
  simp only [Nat.add_sub_cancel]
  ring

/-- **Two labels.**  A common divisor, prime to six, of the carries of
`(p, q+d)` and `(p+d, q)` divides `3^d - 2^d`. -/
theorem two_label_gcd_dvd {p q : ℕ} (d : ℕ) {g : ℤ} (hp : 1 ≤ p) (hq : 1 ≤ q)
    (h2 : IsCoprime g 2) (h3 : IsCoprime g 3)
    (h : g ∣ carry [p, q + d]) (h' : g ∣ carry [p + d, q]) : g ∣ 3 ^ d - 2 ^ d := by
  have hd : g ∣ 2 ^ (p - 1) * 3 ^ (q - 1) * (3 ^ d - 2 ^ d) := by
    rw [← carry_pair_sub d hp hq]
    exact dvd_sub h h'
  exact (IsCoprime.mul_right h2.pow_right h3.pow_right).dvd_of_dvd_mul_left hd

end ColoredCarry.TwoCopies
