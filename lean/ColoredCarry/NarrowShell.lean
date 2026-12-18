import ColoredCarry.ParityTwoSided
import Mathlib.Tactic

/-!
# Parity complexity of a narrow height shell

Formalization of the unconditional part of the manuscript section "Parity
complexity of a narrow height shell" (`paper/colored_carry_geometry.tex`,
`sec:narrowshell`, lines 3283–3331; research note
`research/Narrow-shell-balance.md`).

The setting is one trajectory `X i = scalarOrbit q x i` of the shortened map
`scalarStep q` (numerators over a fixed denominator `q > 0`; `q = 1` is the
shortened Collatz map `T`). The parity word is `scalarParity q x i = true`
iff `X i` is odd.

Contents.

* Words: `windowCount`, `factorAt`, `factorSet`, `BalancedUpTo`, and the
  balanced-word complexity bound `balanced_factorSet_card_le` (`p(k) ≤ k+1`
  for a finite word balanced through length `m ≥ k`), proved by the
  right-special argument of the manuscript
  (`balanced_factorSet_card_succ_le`: `p(k+1) ≤ p(k) + 1`).
* Endpoint ratio: `scalarOrbit_ratio_lower`, `scalarOrbit_ratio_upper`
  (`3^s x ≤ 2^k X_k` and `2^k X_k (3L)^k ≤ 3^s x (3L+q)^k`).
* Balance in a shell: `narrow_shell_balanced`, complexity
  `narrow_shell_factorSet_card_le`, and the length bound
  `narrow_shell_length` (`n ≤ 2m` for distinct states).
* Factor-three shell, first bound only: `factor_three_shell_general`
  (denominator `q`), `factor_three_shell` (`q = 1`, any `m ≥ 1` with
  `U - L < 2^m`), `factor_three_shell_clog` (`q = 1`, the manuscript's
  `m = max(1, ⌈log₂(U-L+1)⌉)`).
* Formal counterexamples fixing the conventions:
  `narrow_shell_last_parity_counterexample`,
  `narrow_shell_distinct_counterexample`.

Conventions and limits.

* All inequalities are integer inequalities; no real numbers are used.
* General denominator: for `scalarStep q` with `q > 0` the correction of an
  odd step is `1 + q/(3x)`, so the manuscript's `3L+1` becomes `3L+q` and
  `d = ⌈m/3⌉` becomes any `d` with `m q ≤ 3 d`. Oddness of `q` is used only
  for the parity coding (`narrow_shell_length` and the factor-three bound).
* The states are `X 0, …, X n` (`n+1` states). The parity word has the `n`
  letters `scalarParity q x 0, …, scalarParity q x (n-1)`: a factor of length
  `k` starting at `i` is allowed only when `i + k ≤ n`, so that both of its
  endpoints `X i` and `X (i+k)` are among the given states. (With the
  parity of `X n` included the balance statement is false: the states
  `3, 5, 8, 4` lie in `[3, 8]`, satisfy the balance inequality with `m = 2`,
  and have parities `1, 1, 0, 0`; see
  `narrow_shell_last_parity_counterexample`.)
* The length bound `n ≤ 2m` needs the states to be pairwise distinct (as in
  the manuscript theorem; `narrow_shell_distinct_counterexample`). It does
  not need `m ≥ 1`.
* The second assertion of the manuscript theorem (the `4m+3` bound, which
  uses Matveev's theorem) is NOT formalized here.
* Every statement in this file is proved; nothing is assumed beyond the
  listed hypotheses.
-/

namespace ColoredCarry

/-! ## Finite binary words: windows, factors, balance -/

/-- Number of `true` letters among `w i, …, w (i+k-1)`. -/
def windowCount (w : ℕ → Bool) (i k : ℕ) : ℕ := oddCount (fun t => w (i + t)) k

/-- The factor of length `k` of `w` starting at position `i`. -/
def factorAt (w : ℕ → Bool) (k i : ℕ) : Fin k → Bool := fun t => w (i + t)

/-- The set of distinct factors of length `k` of the finite word
`w 0, …, w (N-1)` (start positions `i` with `i + k ≤ N`). -/
def factorSet (w : ℕ → Bool) (N k : ℕ) : Finset (Fin k → Bool) :=
  (Finset.range (N + 1 - k)).image (factorAt w k)

/-- The finite word `w 0, …, w (N-1)` is balanced through length `m`: any two
of its factors of equal length `k ≤ m` have numbers of `true` letters
differing by at most one. -/
def BalancedUpTo (w : ℕ → Bool) (N m : ℕ) : Prop :=
  ∀ k : ℕ, k ≤ m → ∀ i j : ℕ, i + k ≤ N → j + k ≤ N →
    windowCount w i k ≤ windowCount w j k + 1

/-- Auxiliary (counting letters of a factor, manuscript lines 3295–3296):
the empty window has count zero. -/
theorem windowCount_zero (w : ℕ → Bool) (i : ℕ) : windowCount w i 0 = 0 := rfl

/-- Auxiliary (counting letters of a factor, manuscript lines 3295–3296):
extending a window by one letter on the right. -/
theorem windowCount_succ (w : ℕ → Bool) (i k : ℕ) :
    windowCount w i (k + 1) = windowCount w i k + if w (i + k) then 1 else 0 := rfl

/-- Auxiliary (counting letters of a factor, manuscript lines 3295–3296):
extending a window by one letter on the left. -/
theorem windowCount_succ_left (w : ℕ → Bool) (i k : ℕ) :
    windowCount w i (k + 1) = (if w i then 1 else 0) + windowCount w (i + 1) k := by
  induction k with
  | zero => simp [windowCount, oddCount]
  | succ k ih =>
    rw [windowCount_succ, ih, windowCount_succ]
    have h : i + 1 + k = i + (k + 1) := by omega
    rw [h]
    omega

/-- Auxiliary (manuscript lines 3295–3296): equal factors have equal
counts. -/
theorem windowCount_congr (w w' : ℕ → Bool) (i j k : ℕ)
    (h : ∀ t : ℕ, t < k → w (i + t) = w' (j + t)) :
    windowCount w i k = windowCount w' j k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [windowCount_succ, windowCount_succ, ih (fun t ht => h t (by omega)),
      h k (by omega)]

/-- Auxiliary (manuscript lines 3295–3296, "odd counts" of factors): the
count of the window `[i, i+k)` is a difference of the prefix counts
`oddCount` of `ColoredCarry/Entropy.lean`:
`oddCount w (i+k) = oddCount w i + windowCount w i k`. -/
theorem oddCount_add_window (w : ℕ → Bool) (i k : ℕ) :
    oddCount w (i + k) = oddCount w i + windowCount w i k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [windowCount_succ, ← Nat.add_assoc]
    change oddCount w (i + k) + (if w (i + k) then 1 else 0) = _
    rw [ih]
    omega

/-- Auxiliary (manuscript line 3296, "distinct factors"): a word of length
`k` belongs to `factorSet w N k` iff it occurs at a position `i` with
`i + k ≤ N`. -/
theorem mem_factorSet {w : ℕ → Bool} {N k : ℕ} {f : Fin k → Bool} :
    f ∈ factorSet w N k ↔ ∃ i : ℕ, i + k ≤ N ∧ factorAt w k i = f := by
  simp only [factorSet, Finset.mem_image, Finset.mem_range]
  constructor
  · rintro ⟨i, hi, rfl⟩
    exact ⟨i, by omega, rfl⟩
  · rintro ⟨i, hi, rfl⟩
    exact ⟨i, by omega, rfl⟩

/-- Auxiliary (manuscript lines 3295–3296): balance through length `m`
implies balance through every smaller length. -/
theorem BalancedUpTo.mono {w : ℕ → Bool} {N m m' : ℕ} (h : BalancedUpTo w N m)
    (hm : m' ≤ m) : BalancedUpTo w N m' :=
  fun k hk i j hi hj => h k (le_trans hk hm) i j hi hj

/-- Two windows `0 v 0` and `1 v 1` with the same middle `v` of length `ℓ`
have counts differing by two. -/
private theorem ns_count_gap (w : ℕ → Bool) (p p' ℓ : ℕ)
    (hmid : ∀ r : ℕ, r < ℓ → w (p + 1 + r) = w (p' + 1 + r))
    (h1 : w p = false) (h2 : w (p + 1 + ℓ) = false)
    (h3 : w p' = true) (h4 : w (p' + 1 + ℓ) = true) :
    windowCount w p' (ℓ + 2) = windowCount w p (ℓ + 2) + 2 := by
  have e1 : windowCount w p (ℓ + 2) = windowCount w (p + 1) ℓ := by
    rw [windowCount_succ_left, windowCount_succ, h1, h2]
    simp
  have e2 : windowCount w p' (ℓ + 2) = windowCount w (p' + 1) ℓ + 2 := by
    rw [windowCount_succ_left, windowCount_succ, h3, h4]
    simp
    omega
  rw [e1, e2, windowCount_congr w w (p + 1) (p' + 1) ℓ hmid]

/-- Uniqueness of the right-special factor of length `k` in a word balanced
through length `k+1`: if `u 0, u 1, u' 0, u' 1` all occur (at `a0, a1, b0,
b1`), then `u = u'`. Otherwise the longest common suffix `v` of `u, u'` is
preceded by opposite letters and `0 v 0`, `1 v 1` both occur. -/
private theorem ns_right_special_unique (w : ℕ → Bool) (N k : ℕ)
    (hbal : BalancedUpTo w N (k + 1)) (a0 a1 b0 b1 : ℕ)
    (ha0 : a0 + (k + 1) ≤ N) (ha1 : a1 + (k + 1) ≤ N)
    (hb0 : b0 + (k + 1) ≤ N) (hb1 : b1 + (k + 1) ≤ N)
    (haa : ∀ t : ℕ, t < k → w (a0 + t) = w (a1 + t))
    (hbb : ∀ t : ℕ, t < k → w (b0 + t) = w (b1 + t))
    (ha0e : w (a0 + k) = false) (ha1e : w (a1 + k) = true)
    (hb0e : w (b0 + k) = false) (hb1e : w (b1 + k) = true) :
    ∀ t : ℕ, t < k → w (a0 + t) = w (b0 + t) := by
  have key : ∀ d : ℕ, ∀ t : ℕ, t < k → k ≤ t + d → w (a0 + t) = w (b0 + t) := by
    intro d
    induction d with
    | zero => intro t ht hk; omega
    | succ d ih =>
      intro t ht hk
      by_cases hk' : k ≤ t + d
      · exact ih t ht hk'
      · have htd : t + d + 1 = k := by omega
        by_contra hne
        have hsuf : ∀ r : ℕ, r < d → w (a0 + (t + 1 + r)) = w (b0 + (t + 1 + r)) :=
          fun r hr => ih (t + 1 + r) (by omega) (by omega)
        cases hat : w (a0 + t) with
        | false =>
          have hbt : w (b0 + t) = true := by
            cases hb : w (b0 + t) with
            | false => rw [hat, hb] at hne; exact absurd rfl hne
            | true => rfl
          -- `0 v 0` at `a0 + t`, `1 v 1` at `b1 + t`
          have hgap := ns_count_gap w (a0 + t) (b1 + t) d
            (by
              intro r hr
              have e1 : a0 + t + 1 + r = a0 + (t + 1 + r) := by omega
              have e2 : b1 + t + 1 + r = b1 + (t + 1 + r) := by omega
              rw [e1, e2, hsuf r hr, hbb (t + 1 + r) (by omega)])
            hat
            (by
              have e : a0 + t + 1 + d = a0 + k := by omega
              rw [e]; exact ha0e)
            (by rw [← hbb t ht]; exact hbt)
            (by
              have e : b1 + t + 1 + d = b1 + k := by omega
              rw [e]; exact hb1e)
          have hb := hbal (d + 2) (by omega) (b1 + t) (a0 + t) (by omega) (by omega)
          omega
        | true =>
          have hbt : w (b0 + t) = false := by
            cases hb : w (b0 + t) with
            | false => rfl
            | true => rw [hat, hb] at hne; exact absurd rfl hne
          -- `0 v 0` at `b0 + t`, `1 v 1` at `a1 + t`
          have hgap := ns_count_gap w (b0 + t) (a1 + t) d
            (by
              intro r hr
              have e1 : b0 + t + 1 + r = b0 + (t + 1 + r) := by omega
              have e2 : a1 + t + 1 + r = a1 + (t + 1 + r) := by omega
              rw [e1, e2, ← hsuf r hr, haa (t + 1 + r) (by omega)])
            hbt
            (by
              have e : b0 + t + 1 + d = b0 + k := by omega
              rw [e]; exact hb0e)
            (by rw [← haa t ht]; exact hat)
            (by
              have e : a1 + t + 1 + d = a1 + k := by omega
              rw [e]; exact ha1e)
          have hb := hbal (d + 2) (by omega) (a1 + t) (b0 + t) (by omega) (by omega)
          omega
  intro t ht
  exact key k t ht (by omega)

/-- Restriction of a word of length `k+1` to its first `k` letters. -/
private def nsInit (k : ℕ) (f : Fin (k + 1) → Bool) : Fin k → Bool :=
  fun t => f t.castSucc

private theorem nsInit_injOn (k : ℕ) (c : Bool) (f g : Fin (k + 1) → Bool)
    (hf : f (Fin.last k) = c) (hg : g (Fin.last k) = c)
    (h : nsInit k f = nsInit k g) : f = g := by
  funext t
  induction t using Fin.lastCases with
  | last => rw [hf, hg]
  | cast t => exact congrFun h t

/-- **Balanced-word complexity, inductive step** (manuscript line 3297:
`p(k+1) ≤ p(k) + 1`; research note `Narrow-shell-balance.md` §1): in a
finite word balanced through length `k+1` there is at most one
right-special factor of length `k`, so the number of distinct factors grows
by at most one from length `k` to length `k+1`. -/
theorem balanced_factorSet_card_succ_le (w : ℕ → Bool) (N k : ℕ)
    (hbal : BalancedUpTo w N (k + 1)) :
    (factorSet w N (k + 1)).card ≤ (factorSet w N k).card + 1 := by
  classical
  set F := factorSet w N (k + 1) with hF
  set F0 := F.filter (fun f => f (Fin.last k) = false) with hF0
  set F1 := F.filter (fun f => ¬ f (Fin.last k) = false) with hF1
  have hsplit : F0.card + F1.card = F.card :=
    Finset.card_filter_add_card_filter_not (s := F) (fun f => f (Fin.last k) = false)
  have hinj0 : Set.InjOn (nsInit k) (F0 : Set (Fin (k + 1) → Bool)) := by
    intro f hf g hg h
    have hf' := (Finset.mem_filter.mp (Finset.mem_coe.mp hf)).2
    have hg' := (Finset.mem_filter.mp (Finset.mem_coe.mp hg)).2
    exact nsInit_injOn k false f g hf' hg' h
  have hinj1 : Set.InjOn (nsInit k) (F1 : Set (Fin (k + 1) → Bool)) := by
    intro f hf g hg h
    have hf' := (Finset.mem_filter.mp (Finset.mem_coe.mp hf)).2
    have hg' := (Finset.mem_filter.mp (Finset.mem_coe.mp hg)).2
    exact nsInit_injOn k true f g (by simpa using hf') (by simpa using hg') h
  have hc0 : (F0.image (nsInit k)).card = F0.card := Finset.card_image_of_injOn hinj0
  have hc1 : (F1.image (nsInit k)).card = F1.card := Finset.card_image_of_injOn hinj1
  -- description of the two images
  have hA : ∀ u : Fin k → Bool, u ∈ F0.image (nsInit k) →
      ∃ a : ℕ, a + (k + 1) ≤ N ∧ w (a + k) = false ∧ ∀ t : Fin k, u t = w (a + t) := by
    intro u hu
    obtain ⟨f, hf, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨hfF, hlast⟩ := Finset.mem_filter.mp hf
    obtain ⟨a, ha, rfl⟩ := mem_factorSet.mp hfF
    refine ⟨a, ha, ?_, fun t => rfl⟩
    simpa [factorAt] using hlast
  have hB : ∀ u : Fin k → Bool, u ∈ F1.image (nsInit k) →
      ∃ a : ℕ, a + (k + 1) ≤ N ∧ w (a + k) = true ∧ ∀ t : Fin k, u t = w (a + t) := by
    intro u hu
    obtain ⟨f, hf, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨hfF, hlast⟩ := Finset.mem_filter.mp hf
    obtain ⟨a, ha, rfl⟩ := mem_factorSet.mp hfF
    refine ⟨a, ha, ?_, fun t => rfl⟩
    simpa [factorAt] using hlast
  have hunion : F0.image (nsInit k) ∪ F1.image (nsInit k) ⊆ factorSet w N k := by
    intro u hu
    rcases Finset.mem_union.mp hu with hu | hu
    · obtain ⟨a, ha, -, hau⟩ := hA u hu
      exact mem_factorSet.mpr ⟨a, by omega, funext fun t => (hau t).symm⟩
    · obtain ⟨a, ha, -, hau⟩ := hB u hu
      exact mem_factorSet.mpr ⟨a, by omega, funext fun t => (hau t).symm⟩
  have hinter : (F0.image (nsInit k) ∩ F1.image (nsInit k)).card ≤ 1 := by
    rw [Finset.card_le_one]
    intro u hu u' hu'
    obtain ⟨hu0, hu1⟩ := Finset.mem_inter.mp hu
    obtain ⟨hu0', hu1'⟩ := Finset.mem_inter.mp hu'
    obtain ⟨a0, ha0, ha0e, ha0u⟩ := hA u hu0
    obtain ⟨a1, ha1, ha1e, ha1u⟩ := hB u hu1
    obtain ⟨b0, hb0, hb0e, hb0u⟩ := hA u' hu0'
    obtain ⟨b1, hb1, hb1e, hb1u⟩ := hB u' hu1'
    have h := ns_right_special_unique w N k hbal a0 a1 b0 b1 ha0 ha1 hb0 hb1
      (fun t ht => by rw [← ha0u ⟨t, ht⟩, ← ha1u ⟨t, ht⟩])
      (fun t ht => by rw [← hb0u ⟨t, ht⟩, ← hb1u ⟨t, ht⟩])
      ha0e ha1e hb0e hb1e
    funext t
    rw [ha0u t, hb0u t]
    exact h t t.isLt
  have hui := Finset.card_union_add_card_inter (F0.image (nsInit k)) (F1.image (nsInit k))
  have hle := Finset.card_le_card hunion
  omega

/-- **Balanced-word complexity** (manuscript lines 3296–3302, `p(1) ≤ 2`,
`p(k+1) ≤ p(k)+1`; Lothaire, Proposition 2.1.2, for finite words): a finite
word `w 0, …, w (N-1)` balanced through length `m` has at most `k+1`
distinct factors of each length `k ≤ m`. -/
theorem balanced_factorSet_card_le (w : ℕ → Bool) (N m : ℕ)
    (hbal : BalancedUpTo w N m) (k : ℕ) (hk : k ≤ m) :
    (factorSet w N k).card ≤ k + 1 := by
  induction k with
  | zero => exact le_trans (Finset.card_le_one_of_subsingleton _) (by omega)
  | succ k ih =>
    have h1 := balanced_factorSet_card_succ_le w N k (hbal.mono hk)
    have h2 := ih (by omega)
    omega

/-! ## The parity word of a scalar trajectory and the endpoint ratio -/

/-- Parity word of the trajectory `scalarOrbit q x`: `true` iff the `i`-th
state is odd. -/
def scalarParity (q x : ℤ) : ℕ → Bool :=
  fun i => decide (scalarOrbit q x i % 2 = 1)

private theorem ns_orbit_add (q x : ℤ) (i j : ℕ) :
    scalarOrbit q (scalarOrbit q x i) j = scalarOrbit q x (i + j) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change scalarStep q (scalarOrbit q (scalarOrbit q x i) j) =
      scalarStep q (scalarOrbit q x (i + j))
    rw [ih]

/-- Auxiliary (manuscript line 3289, "length-`k` factor" of one trajectory):
the parity word of the `i`-th state is the parity word shifted by `i`. -/
theorem scalarParity_shift (q x : ℤ) (i t : ℕ) :
    scalarParity q (scalarOrbit q x i) t = scalarParity q x (i + t) := by
  simp only [scalarParity, ns_orbit_add]

/-- Auxiliary (manuscript line 3289): the odd count of the first `k` steps
from the `i`-th state is the count of the window `[i, i+k)` of the parity
word. -/
theorem oddCount_scalarParity_shift (q x : ℤ) (i k : ℕ) :
    oddCount (scalarParity q (scalarOrbit q x i)) k =
      windowCount (scalarParity q x) i k := by
  unfold windowCount
  congr 1
  funext t
  exact scalarParity_shift q x i t

/-- Auxiliary (manuscript lines 3303–3304): the factor of length `m` of the
parity word at position `i` is the parity word (`parityWord`,
`ColoredCarry/ParityTwoSided.lean`) of the `i`-th state. -/
theorem factorAt_scalarParity (q x : ℤ) (m i : ℕ) :
    factorAt (scalarParity q x) m i = parityWord q m (scalarOrbit q x i) := by
  funext t
  simp only [factorAt, parityWord, scalarParity, ns_orbit_add]

private theorem ns_step_even (q y : ℤ) (h : y % 2 = 0) : 2 * scalarStep q y = y := by
  simp only [scalarStep, h, ↓reduceIte]
  omega

private theorem ns_step_odd (q y : ℤ) (hq : 0 < q) (h : y % 2 = 1) :
    3 * y ≤ 2 * scalarStep q y ∧ 2 * scalarStep q y ≤ 3 * y + q := by
  have h' : ¬ y % 2 = 0 := by omega
  simp only [scalarStep, h', ↓reduceIte]
  omega

private theorem ns_parity_even (q x : ℤ) (k : ℕ) (h : scalarOrbit q x k % 2 = 0) :
    scalarParity q x k = false := by
  simp [scalarParity, h]

private theorem ns_parity_odd (q x : ℤ) (k : ℕ) (h : scalarOrbit q x k % 2 = 1) :
    scalarParity q x k = true := by
  simp [scalarParity, h]

/-- **Endpoint ratio, lower bound** (manuscript lines 3289–3290, `1 ≤ P`):
after `k` steps with `s` odd steps, `3^s x ≤ 2^k T^k(x)`. Only `q > 0` is
used; no positivity of the states is needed. -/
theorem scalarOrbit_ratio_lower (q : ℤ) (hq : 0 < q) (x : ℤ) (k : ℕ) :
    3 ^ oddCount (scalarParity q x) k * x ≤ 2 ^ k * scalarOrbit q x k := by
  induction k with
  | zero => simp [oddCount, scalarOrbit]
  | succ k ih =>
    have hstep : scalarOrbit q x (k + 1) = scalarStep q (scalarOrbit q x k) := rfl
    have hcount : oddCount (scalarParity q x) (k + 1) =
        oddCount (scalarParity q x) k + if scalarParity q x k then 1 else 0 := rfl
    have h2k : (0 : ℤ) ≤ 2 ^ k := by positivity
    rw [hstep, hcount]
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x k) with he | ho
    · have hT := ns_step_even q _ he
      rw [ns_parity_even q x k he]
      simp only [Bool.false_eq_true, ↓reduceIte, add_zero]
      calc 3 ^ oddCount (scalarParity q x) k * x
          ≤ 2 ^ k * scalarOrbit q x k := ih
        _ = 2 ^ k * (2 * scalarStep q (scalarOrbit q x k)) := by rw [hT]
        _ = 2 ^ (k + 1) * scalarStep q (scalarOrbit q x k) := by ring
    · have hT := (ns_step_odd q _ hq ho).1
      rw [ns_parity_odd q x k ho]
      simp only [↓reduceIte]
      calc 3 ^ (oddCount (scalarParity q x) k + 1) * x
          = 3 * (3 ^ oddCount (scalarParity q x) k * x) := by ring
        _ ≤ 3 * (2 ^ k * scalarOrbit q x k) := by linarith
        _ = 2 ^ k * (3 * scalarOrbit q x k) := by ring
        _ ≤ 2 ^ k * (2 * scalarStep q (scalarOrbit q x k)) :=
            mul_le_mul_of_nonneg_left hT h2k
        _ = 2 ^ (k + 1) * scalarStep q (scalarOrbit q x k) := by ring

/-- **Endpoint ratio, upper bound** (manuscript lines 3289–3290,
`P ≤ (1 + 1/(3L))^k`, in the integer form
`2^k T^k(x) (3L)^k ≤ 3^s x (3L+q)^k`): if the states `X 0, …, X (k-1)`
(the starting state and the intermediate ones; not the endpoint) are all
`≥ L ≥ 0`, the correction product is at most `((3L+q)/(3L))^k`. -/
theorem scalarOrbit_ratio_upper (q : ℤ) (hq : 0 < q) (L : ℤ) (hL : 0 ≤ L)
    (x : ℤ) (k : ℕ) (hlow : ∀ i : ℕ, i < k → L ≤ scalarOrbit q x i) :
    2 ^ k * scalarOrbit q x k * (3 * L) ^ k ≤
      3 ^ oddCount (scalarParity q x) k * x * (3 * L + q) ^ k := by
  induction k with
  | zero => simp [oddCount, scalarOrbit]
  | succ k ih =>
    have ih' := ih (fun i hi => hlow i (by omega))
    have hyL : L ≤ scalarOrbit q x k := hlow k (by omega)
    have hx0 : 0 ≤ x := le_trans hL (hlow 0 (by omega))
    have hstep : scalarOrbit q x (k + 1) = scalarStep q (scalarOrbit q x k) := rfl
    have hcount : oddCount (scalarParity q x) (k + 1) =
        oddCount (scalarParity q x) k + if scalarParity q x k then 1 else 0 := rfl
    have h2k : (0 : ℤ) ≤ 2 ^ k := by positivity
    have h3L : (0 : ℤ) ≤ (3 * L) ^ k := by positivity
    have h3Lq : (0 : ℤ) ≤ (3 * L + q) ^ k := by positivity
    have h3s : (0 : ℤ) ≤ 3 ^ oddCount (scalarParity q x) k := by positivity
    rw [hstep, hcount]
    rcases Int.emod_two_eq_zero_or_one (scalarOrbit q x k) with he | ho
    · have hT := ns_step_even q _ he
      rw [ns_parity_even q x k he]
      simp only [Bool.false_eq_true, ↓reduceIte, add_zero]
      have hR : 0 ≤ 3 ^ oddCount (scalarParity q x) k * x * (3 * L + q) ^ k :=
        mul_nonneg (mul_nonneg h3s hx0) h3Lq
      calc 2 ^ (k + 1) * scalarStep q (scalarOrbit q x k) * (3 * L) ^ (k + 1)
          = 2 ^ k * (2 * scalarStep q (scalarOrbit q x k)) * (3 * L) ^ k * (3 * L) := by
            ring
        _ = 2 ^ k * scalarOrbit q x k * (3 * L) ^ k * (3 * L) := by rw [hT]
        _ ≤ 3 ^ oddCount (scalarParity q x) k * x * (3 * L + q) ^ k * (3 * L) :=
            mul_le_mul_of_nonneg_right ih' (by linarith)
        _ ≤ 3 ^ oddCount (scalarParity q x) k * x * (3 * L + q) ^ k * (3 * L + q) :=
            mul_le_mul_of_nonneg_left (by linarith) hR
        _ = 3 ^ oddCount (scalarParity q x) k * x * (3 * L + q) ^ (k + 1) := by ring
    · have hT := (ns_step_odd q _ hq ho).2
      rw [ns_parity_odd q x k ho]
      simp only [↓reduceIte]
      have hqL : q * L ≤ q * scalarOrbit q x k := mul_le_mul_of_nonneg_left hyL hq.le
      have hmid : 2 * scalarStep q (scalarOrbit q x k) * (3 * L) ≤
          3 * scalarOrbit q x k * (3 * L + q) := by
        calc 2 * scalarStep q (scalarOrbit q x k) * (3 * L)
            ≤ (3 * scalarOrbit q x k + q) * (3 * L) :=
              mul_le_mul_of_nonneg_right hT (by linarith)
          _ ≤ 3 * scalarOrbit q x k * (3 * L + q) := by linarith
      calc 2 ^ (k + 1) * scalarStep q (scalarOrbit q x k) * (3 * L) ^ (k + 1)
          = 2 ^ k * (3 * L) ^ k * (2 * scalarStep q (scalarOrbit q x k) * (3 * L)) := by
            ring
        _ ≤ 2 ^ k * (3 * L) ^ k * (3 * scalarOrbit q x k * (3 * L + q)) :=
            mul_le_mul_of_nonneg_left hmid (mul_nonneg h2k h3L)
        _ = 3 * (3 * L + q) * (2 ^ k * scalarOrbit q x k * (3 * L) ^ k) := by ring
        _ ≤ 3 * (3 * L + q) *
              (3 ^ oddCount (scalarParity q x) k * x * (3 * L + q) ^ k) :=
            mul_le_mul_of_nonneg_left ih' (by linarith)
        _ = 3 ^ (oddCount (scalarParity q x) k + 1) * x * (3 * L + q) ^ (k + 1) := by
            ring

/-! ## Balance and complexity in a narrow shell -/

/-- Arithmetic core of the balance argument: the two endpoint-ratio bounds
for windows of length `k ≤ m` with odd counts `s` and `≥ s+2` contradict
the shell inequality. -/
private theorem ns_balance_arith (q L U : ℤ) (hq : 0 < q) (hL : 0 < L) (hU : 0 ≤ U)
    (m k s : ℕ) (hk : k ≤ m)
    (hbal : U ^ 2 * (3 * L + q) ^ m < 9 * L ^ 2 * (3 * L) ^ m)
    (h1 : 9 * 3 ^ s * L ≤ 2 ^ k * U)
    (h2 : 2 ^ k * L * (3 * L) ^ k ≤ 3 ^ s * U * (3 * L + q) ^ k) : False := by
  have h3 : (3 ^ s * 2 ^ k) * (9 * L ^ 2 * (3 * L) ^ k) ≤
      (3 ^ s * 2 ^ k) * (U ^ 2 * (3 * L + q) ^ k) := by
    have h := mul_le_mul h1 h2 (by positivity) (by positivity)
    calc (3 ^ s * 2 ^ k) * (9 * L ^ 2 * (3 * L) ^ k)
        = (9 * 3 ^ s * L) * (2 ^ k * L * (3 * L) ^ k) := by ring
      _ ≤ (2 ^ k * U) * (3 ^ s * U * (3 * L + q) ^ k) := h
      _ = (3 ^ s * 2 ^ k) * (U ^ 2 * (3 * L + q) ^ k) := by ring
  have h4 : 9 * L ^ 2 * (3 * L) ^ k ≤ U ^ 2 * (3 * L + q) ^ k :=
    le_of_mul_le_mul_left h3 (by positivity)
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hk
  have hr : (3 * L) ^ r ≤ (3 * L + q) ^ r :=
    pow_le_pow_left₀ (by positivity) (by linarith) r
  have hr0 : (0 : ℤ) ≤ (3 * L) ^ r := by positivity
  have hbal' : U ^ 2 * (3 * L + q) ^ k * (3 * L + q) ^ r <
      9 * L ^ 2 * (3 * L) ^ k * (3 * L) ^ r := by
    rw [pow_add, pow_add] at hbal
    linarith
  have h5 : U ^ 2 * (3 * L + q) ^ k * (3 * L) ^ r ≤
      U ^ 2 * (3 * L + q) ^ k * (3 * L + q) ^ r :=
    mul_le_mul_of_nonneg_left hr (by positivity)
  have h6 : 9 * L ^ 2 * (3 * L) ^ k * (3 * L) ^ r ≤
      U ^ 2 * (3 * L + q) ^ k * (3 * L) ^ r :=
    mul_le_mul_of_nonneg_right h4 hr0
  exact absurd (lt_of_lt_of_le (lt_of_le_of_lt h5 hbal') h6) (lt_irrefl _)

/-- **Balance of the parity word in a narrow shell** (manuscript lines
3291–3296): if the states `X 0, …, X n` of a trajectory of `scalarStep q`
(`q > 0`) lie in `[L, U]` with `L > 0` and
`U² (3L+q)^m < 9 L² (3L)^m`, then any two factors of equal length `k ≤ m`
of the parity word `scalarParity q x 0, …, scalarParity q x (n-1)` have odd
counts differing by at most one. For `q = 1` this is the manuscript
inequality `U² (3L+1)^m < 9 L² (3L)^m`. Neither `m ≥ 1` nor `U - L < 2^m`
nor oddness of `q` is needed here. -/
theorem narrow_shell_balanced (q : ℤ) (hq : 0 < q) (x L U : ℤ) (hL : 0 < L) (n m : ℕ)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ U)
    (hbal : U ^ 2 * (3 * L + q) ^ m < 9 * L ^ 2 * (3 * L) ^ m) :
    BalancedUpTo (scalarParity q x) n m := by
  intro k hk i j hi hj
  by_contra hcon
  have hgap : windowCount (scalarParity q x) j k + 2 ≤
      windowCount (scalarParity q x) i k := by omega
  have hU0 : 0 ≤ U := by
    have h := hrange 0 (by omega)
    linarith [h.1, h.2]
  have hlow := scalarOrbit_ratio_lower q hq (scalarOrbit q x i) k
  rw [oddCount_scalarParity_shift, ns_orbit_add] at hlow
  have hup := scalarOrbit_ratio_upper q hq L hL.le (scalarOrbit q x j) k
    (by
      intro r hr
      rw [ns_orbit_add]
      exact (hrange (j + r) (by omega)).1)
  rw [oddCount_scalarParity_shift, ns_orbit_add] at hup
  have hpow : (3 : ℤ) ^ (windowCount (scalarParity q x) j k + 2) ≤
      3 ^ windowCount (scalarParity q x) i k :=
    pow_le_pow_right₀ (by norm_num) hgap
  have h1 : 9 * 3 ^ windowCount (scalarParity q x) j k * L ≤ 2 ^ k * U := by
    calc 9 * 3 ^ windowCount (scalarParity q x) j k * L
        = 3 ^ (windowCount (scalarParity q x) j k + 2) * L := by ring
      _ ≤ 3 ^ windowCount (scalarParity q x) i k * L :=
          mul_le_mul_of_nonneg_right hpow hL.le
      _ ≤ 3 ^ windowCount (scalarParity q x) i k * scalarOrbit q x i :=
          mul_le_mul_of_nonneg_left (hrange i (by omega)).1 (by positivity)
      _ ≤ 2 ^ k * scalarOrbit q x (i + k) := hlow
      _ ≤ 2 ^ k * U := mul_le_mul_of_nonneg_left (hrange (i + k) hi).2 (by positivity)
  have h2 : 2 ^ k * L * (3 * L) ^ k ≤
      3 ^ windowCount (scalarParity q x) j k * U * (3 * L + q) ^ k := by
    calc 2 ^ k * L * (3 * L) ^ k
        ≤ 2 ^ k * scalarOrbit q x (j + k) * (3 * L) ^ k :=
          mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_left (hrange (j + k) hj).1 (by positivity))
            (by positivity)
      _ ≤ 3 ^ windowCount (scalarParity q x) j k * scalarOrbit q x j *
            (3 * L + q) ^ k := hup
      _ ≤ 3 ^ windowCount (scalarParity q x) j k * U * (3 * L + q) ^ k :=
          mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_left (hrange j (by omega)).2 (by positivity))
            (by positivity)
  exact ns_balance_arith q L U hq hL hU0 m k _ hk hbal h1 h2

/-- **Parity complexity in a narrow shell** (manuscript lines 3296–3302):
under the hypotheses of `narrow_shell_balanced`, the parity word of the
states `X 0, …, X n` (its `n` letters `0, …, n-1`) has at most `k+1`
distinct factors of each length `k ≤ m`. -/
theorem narrow_shell_factorSet_card_le (q : ℤ) (hq : 0 < q) (x L U : ℤ) (hL : 0 < L)
    (n m : ℕ)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ U)
    (hbal : U ^ 2 * (3 * L + q) ^ m < 9 * L ^ 2 * (3 * L) ^ m)
    (k : ℕ) (hk : k ≤ m) :
    (factorSet (scalarParity q x) n k).card ≤ k + 1 :=
  balanced_factorSet_card_le _ n m (narrow_shell_balanced q hq x L U hL n m hrange hbal)
    k hk

/-- **Length of a distinct segment in a narrow shell** (manuscript lines
3303–3305): if the states `X 0, …, X n` of a trajectory of `scalarStep q`
(`q > 0` odd) are pairwise distinct, lie in `[L, U]` with `L > 0`,
`U - L < 2^m` and `U² (3L+q)^m < 9 L² (3L)^m`, then `n ≤ 2m`. Otherwise two
of the `n - m + 1 ≥ m + 2` factors of length `m` agree; by the parity coding
(`parityWord_eq_iff`) their starting states are congruent modulo `2^m`, hence
equal. The hypothesis `m ≥ 1` of the manuscript is not needed. Distinctness
is necessary: the states `1, 2, 1, 2, …` (`q = 1`, `L = 1`, `U = 2`, `m = 1`)
satisfy all other hypotheses for every `n`. -/
theorem narrow_shell_length (q : ℤ) (hq : 0 < q) (hodd : q % 2 = 1) (x L U : ℤ)
    (hL : 0 < L) (n m : ℕ)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ U)
    (hinj : ∀ i j : ℕ, i ≤ n → j ≤ n → scalarOrbit q x i = scalarOrbit q x j → i = j)
    (hbal : U ^ 2 * (3 * L + q) ^ m < 9 * L ^ 2 * (3 * L) ^ m)
    (hwidth : U - L < 2 ^ m) :
    n ≤ 2 * m := by
  by_contra hcon
  have hcard := narrow_shell_factorSet_card_le q hq x L U hL n m hrange hbal m le_rfl
  have hlt : (factorSet (scalarParity q x) n m).card < (Finset.range (n + 1 - m)).card := by
    rw [Finset.card_range]
    omega
  obtain ⟨i, hi, j, hj, hij, hfac⟩ :=
    Finset.exists_ne_map_eq_of_card_lt_of_maps_to hlt
      (f := factorAt (scalarParity q x) m) (fun a ha => Finset.mem_image_of_mem _ ha)
  rw [Finset.mem_range] at hi hj
  rw [factorAt_scalarParity, factorAt_scalarParity, parityWord_eq_iff q hodd] at hfac
  have hi' := hrange i (by omega)
  have hj' := hrange j (by omega)
  have hzero : scalarOrbit q x i - scalarOrbit q x j = 0 := by
    apply Int.eq_zero_of_abs_lt_dvd hfac
    rw [abs_lt]
    constructor <;> linarith [hi'.1, hi'.2, hj'.1, hj'.2]
  exact hij (hinj i j (by omega) (by omega) (by linarith))

/-! ## Residence in a factor-three shell (first bound) -/

/-- Bernoulli's inequality `(1 - q/(a+q))^m ≥ 1 - m q/(a+q)` in integer
form. -/
private theorem ns_bernoulli (a q : ℤ) (ha : 0 ≤ a) (hq : 0 ≤ q) (m : ℕ) :
    (a + q) ^ m * (a + q - m * q) ≤ a ^ m * (a + q) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have h1 : (a + q) ^ (m + 1) * (a + q - ((m + 1 : ℕ) : ℤ) * q) =
        a * ((a + q) ^ m * (a + q - m * q)) - m * q ^ 2 * (a + q) ^ m := by
      push_cast
      ring
    have h2 : a ^ (m + 1) * (a + q) = a * (a ^ m * (a + q)) := by ring
    have h3 : (0 : ℤ) ≤ m * q ^ 2 * (a + q) ^ m := by positivity
    have h4 := mul_le_mul_of_nonneg_left ih ha
    rw [h1, h2]
    linarith

/-- The balance inequality with the raised lower endpoint `A = L + d`
(manuscript lines 3323–3330): if `U ≤ 3L` and `m q ≤ 3 d`, `d ≥ 1`, then
`U² (3A+q)^m < 9 A² (3A)^m`. -/
private theorem ns_core_balance (q L U A : ℤ) (d m : ℕ) (hq : 0 < q) (hL : 0 < L)
    (hU0 : 0 < U) (hU : U ≤ 3 * L) (hA : A = L + d) (hd1 : 1 ≤ d)
    (hd : (m : ℤ) * q ≤ 3 * d) :
    U ^ 2 * (3 * A + q) ^ m < 9 * A ^ 2 * (3 * A) ^ m := by
  have hd1' : (1 : ℤ) ≤ d := by exact_mod_cast hd1
  have hA0 : 0 < A := by omega
  have hLA : L ≤ A := by omega
  have hbpos : 0 < 3 * A + q := by omega
  have hP : (0 : ℤ) < (3 * A + q) ^ m := by positivity
  have hQ : (0 : ℤ) ≤ (3 * A) ^ m := by positivity
  have hB := ns_bernoulli (3 * A) q (by omega) hq.le m
  have hkey : L * (3 * A + q) < A * (3 * A + q - m * q) := by
    have h1 : A * (m * q) ≤ A * (3 * d) := mul_le_mul_of_nonneg_left hd hA0.le
    have h2 : 0 < (d : ℤ) * q := by positivity
    have h3 : A * (3 * A + q - m * q) - L * (3 * A + q) =
        d * q + (A * (3 * d) - A * (m * q)) := by
      rw [hA]
      ring
    linarith
  have hg1 : (3 * A + q) ^ m * L < A * (3 * A) ^ m := by
    have h1 : (3 * A + q) ^ m * L * (3 * A + q) < A * (3 * A) ^ m * (3 * A + q) := by
      calc (3 * A + q) ^ m * L * (3 * A + q)
          = (3 * A + q) ^ m * (L * (3 * A + q)) := by ring
        _ < (3 * A + q) ^ m * (A * (3 * A + q - m * q)) :=
            mul_lt_mul_of_pos_left hkey hP
        _ = A * ((3 * A + q) ^ m * (3 * A + q - m * q)) := by ring
        _ ≤ A * ((3 * A) ^ m * (3 * A + q)) := mul_le_mul_of_nonneg_left hB hA0.le
        _ = A * (3 * A) ^ m * (3 * A + q) := by ring
    exact lt_of_mul_lt_mul_right h1 hbpos.le
  have hU2 : U ^ 2 ≤ 9 * L ^ 2 := by nlinarith
  have hfin : L * (U ^ 2 * (3 * A + q) ^ m) < L * (9 * A ^ 2 * (3 * A) ^ m) := by
    calc L * (U ^ 2 * (3 * A + q) ^ m)
        = U ^ 2 * ((3 * A + q) ^ m * L) := by ring
      _ < U ^ 2 * (A * (3 * A) ^ m) := mul_lt_mul_of_pos_left hg1 (by positivity)
      _ ≤ 9 * L ^ 2 * (A * (3 * A) ^ m) :=
          mul_le_mul_of_nonneg_right hU2 (mul_nonneg hA0.le hQ)
      _ = L * (9 * A * (3 * A) ^ m) * L := by ring
      _ ≤ L * (9 * A * (3 * A) ^ m) * A :=
          mul_le_mul_of_nonneg_left hLA
            (mul_nonneg hL.le (mul_nonneg (by linarith) hQ))
      _ = L * (9 * A ^ 2 * (3 * A) ^ m) := by ring
  exact lt_of_mul_lt_mul_left hfin hL.le

/-- If every block of `g` consecutive indices below `N` meets `B`, then
`N < (|B| + 1) g`: the `⌊N/g⌋` disjoint aligned blocks each contain an
element of `B`. -/
private theorem ns_gap_count (B : Finset ℕ) (N g : ℕ) (hg : 0 < g)
    (h : ∀ i : ℕ, i + g ≤ N → ∃ b ∈ B, i ≤ b ∧ b < i + g) :
    N < (B.card + 1) * g := by
  have hsub : Finset.range (N / g) ⊆ B.image (fun b => b / g) := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hjg : j * g + g ≤ N := by
      have h1 : (j + 1) * g ≤ (N / g) * g := Nat.mul_le_mul_right g (by omega)
      have h2 : (N / g) * g ≤ N := Nat.div_mul_le_self N g
      have h3 : (j + 1) * g = j * g + g := by ring
      omega
    obtain ⟨b, hb, hb1, hb2⟩ := h (j * g) hjg
    refine Finset.mem_image.mpr ⟨b, hb, ?_⟩
    exact Nat.div_eq_of_lt_le hb1 (by rw [Nat.add_mul, Nat.one_mul]; exact hb2)
  have hcard : N / g ≤ B.card := by
    have h1 := Finset.card_le_card hsub
    rw [Finset.card_range] at h1
    exact le_trans h1 Finset.card_image_le
  have h1 : N < (N / g + 1) * g := by
    have h2 := Nat.div_add_mod N g
    have h3 := Nat.mod_lt N hg
    have h4 : (N / g + 1) * g = g * (N / g) + g := by ring
    omega
  exact lt_of_lt_of_le h1 (Nat.mul_le_mul_right g (by omega))

/-- **Residence in a factor-three shell, first bound, general denominator**
(manuscript theorem at lines 3307–3313 and its proof, lines 3323–3331): if
the `n+1` states `X 0, …, X n` of a trajectory of `scalarStep q` (`q > 0`
odd) are pairwise distinct and lie in `[L, U]` with `0 < L`, `U ≤ 3L`, and
`m ≥ 1`, `U - L < 2^m`, `m q ≤ 3 d`, then
`n + 1 ≤ d + (d+1)(2m+1)`. For `q = 1` the least admissible `d` is
`⌈m/3⌉`, the manuscript's value. -/
theorem factor_three_shell_general (q : ℤ) (hq : 0 < q) (hodd : q % 2 = 1) (x L U : ℤ)
    (hL : 0 < L) (n m d : ℕ) (hm : 1 ≤ m)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ U)
    (hinj : ∀ i j : ℕ, i ≤ n → j ≤ n → scalarOrbit q x i = scalarOrbit q x j → i = j)
    (hU : U ≤ 3 * L) (hwidth : U - L < 2 ^ m) (hd : (m : ℤ) * q ≤ 3 * d) :
    n + 1 ≤ d + (d + 1) * (2 * m + 1) := by
  classical
  have hm' : (1 : ℤ) ≤ m := by exact_mod_cast hm
  have hmq : (1 : ℤ) ≤ m * q := by nlinarith
  have hd1 : 1 ≤ d := by omega
  have hU0 : 0 < U := by
    have h := hrange 0 (by omega)
    linarith [h.1, h.2]
  have hcore := ns_core_balance q L U (L + d) d m hq hL hU0 hU rfl hd1 hd
  -- the bottom indices
  let B : Finset ℕ := (Finset.range (n + 1)).filter (fun i => scalarOrbit q x i < L + d)
  have hBmem : ∀ i : ℕ, i ∈ B ↔ i < n + 1 ∧ scalarOrbit q x i < L + d := by
    intro i
    simp only [B, Finset.mem_filter, Finset.mem_range]
  have hBcard : B.card ≤ d := by
    have h := Finset.card_le_card_of_injOn (s := B) (t := Finset.range d)
      (fun i => (scalarOrbit q x i - L).toNat)
      (by
        intro i hi
        have hi' := (hBmem i).mp (Finset.mem_coe.mp hi)
        have hr := hrange i (by omega)
        simp only [Finset.coe_range, Set.mem_Iio]
        omega)
      (by
        intro i hi j hj hij
        have hi' := (hBmem i).mp (Finset.mem_coe.mp hi)
        have hj' := (hBmem j).mp (Finset.mem_coe.mp hj)
        have hri := hrange i (by omega)
        have hrj := hrange j (by omega)
        simp only at hij
        exact hinj i j (by omega) (by omega) (by omega))
    simpa using h
  -- every block of `2m+2` consecutive indices contains a bottom index
  have hwin : ∀ i : ℕ, i + (2 * m + 2) ≤ n + 1 →
      ∃ b ∈ B, i ≤ b ∧ b < i + (2 * m + 2) := by
    intro i hi
    by_contra hno
    have hge : ∀ t : ℕ, t ≤ 2 * m + 1 → L + d ≤ scalarOrbit q x (i + t) := by
      intro t ht
      by_contra hlt
      exact hno ⟨i + t, (hBmem (i + t)).mpr ⟨by omega, by omega⟩, by omega, by omega⟩
    have hlen := narrow_shell_length q hq hodd (scalarOrbit q x i) (L + d) U (by omega)
      (2 * m + 1) m
      (by
        intro t ht
        rw [ns_orbit_add]
        exact ⟨hge t ht, (hrange (i + t) (by omega)).2⟩)
      (by
        intro s t hs ht hst
        rw [ns_orbit_add, ns_orbit_add] at hst
        have h := hinj (i + s) (i + t) (by omega) (by omega) hst
        omega)
      hcore (by linarith)
    omega
  have hcount := ns_gap_count B (n + 1) (2 * m + 2) (by omega) hwin
  have h1 : (B.card + 1) * (2 * m + 2) ≤ (d + 1) * (2 * m + 2) :=
    Nat.mul_le_mul_right _ (by omega)
  have h2 : (d + 1) * (2 * m + 2) = (d + 1) * (2 * m + 1) + (d + 1) := by ring
  omega

/-- **Residence in a factor-three shell, first bound** (manuscript theorem
at lines 3307–3313, first displayed inequality; the `4m+3` assertion is not
formalized): if the `n+1` states `X 0, …, X n` of a trajectory of the
shortened Collatz map are pairwise distinct and lie in `[L, U]` with
`0 < L` and `U ≤ 3L`, and `m ≥ 1` satisfies `U - L < 2^m`, then with
`d = ⌈m/3⌉ = (m+2)/3`,
`n + 1 ≤ d + (d+1)(2m+1) < (m+3)²`.
Any such `m` is allowed; the manuscript's `m = max(1, ⌈log₂(U-L+1)⌉)` is
the least one (see `factor_three_shell_clog`). -/
theorem factor_three_shell (x L U : ℤ) (hL : 0 < L) (n m : ℕ) (hm : 1 ≤ m)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit 1 x i ∧ scalarOrbit 1 x i ≤ U)
    (hinj : ∀ i j : ℕ, i ≤ n → j ≤ n → scalarOrbit 1 x i = scalarOrbit 1 x j → i = j)
    (hU : U ≤ 3 * L) (hwidth : U - L < 2 ^ m) :
    n + 1 ≤ (m + 2) / 3 + ((m + 2) / 3 + 1) * (2 * m + 1) ∧
      (m + 2) / 3 + ((m + 2) / 3 + 1) * (2 * m + 1) < (m + 3) ^ 2 := by
  constructor
  · exact factor_three_shell_general 1 one_pos (by norm_num) x L U hL n m ((m + 2) / 3) hm
      hrange hinj hU hwidth (by push_cast; omega)
  · have hd : 3 * ((m + 2) / 3) ≤ m + 2 := Nat.mul_div_le (m + 2) 3
    generalize (m + 2) / 3 = d at hd
    nlinarith [Nat.mul_le_mul_right (2 * m + 2) hd]

/-- **Residence in a factor-three shell, first bound, with the manuscript's
`m`** (lines 3307–3313): `m = max(1, ⌈log₂(U-L+1)⌉)`, written without real
logarithms as `max 1 (Nat.clog 2 (U - L + 1).toNat)` (`Nat.clog 2 N` is the
least `k` with `N ≤ 2^k`), and `d = ⌈m/3⌉ = (m+2)/3`. -/
theorem factor_three_shell_clog (x L U : ℤ) (hL : 0 < L) (n m : ℕ)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit 1 x i ∧ scalarOrbit 1 x i ≤ U)
    (hinj : ∀ i j : ℕ, i ≤ n → j ≤ n → scalarOrbit 1 x i = scalarOrbit 1 x j → i = j)
    (hU : U ≤ 3 * L) (hm : m = max 1 (Nat.clog 2 (U - L + 1).toNat)) :
    n + 1 ≤ (m + 2) / 3 + ((m + 2) / 3 + 1) * (2 * m + 1) ∧
      (m + 2) / 3 + ((m + 2) / 3 + 1) * (2 * m + 1) < (m + 3) ^ 2 := by
  have hm1 : 1 ≤ m := by
    rw [hm]
    exact le_max_left _ _
  have hwidth : U - L < 2 ^ m := by
    have h1 : (U - L + 1).toNat ≤ 2 ^ Nat.clog 2 (U - L + 1).toNat :=
      Nat.le_pow_clog (by norm_num) _
    have h2 : 2 ^ Nat.clog 2 (U - L + 1).toNat ≤ 2 ^ m :=
      Nat.pow_le_pow_right (by norm_num) (by rw [hm]; exact le_max_right _ _)
    have h3 : ((U - L + 1).toNat : ℤ) ≤ ((2 ^ m : ℕ) : ℤ) := by
      exact_mod_cast le_trans h1 h2
    push_cast at h3
    have h4 : U - L + 1 ≤ ((U - L + 1).toNat : ℤ) := Int.self_le_toNat _
    linarith
  exact factor_three_shell x L U hL n m hm1 hrange hinj hU hwidth

/-! ## Sharpness of the conventions (formal counterexamples) -/

/-- **The endpoint of a factor must be one of the given states**
(convention for manuscript lines 3289–3296). The states `3, 5, 8, 4` of the
shortened Collatz map lie in `[3, 8]` and satisfy the shell inequality with
`m = 2`; their parity word with the letters of `X 0, X 1, X 2` is balanced
(`narrow_shell_balanced` with `n = 3`), but with the parity of the last state
`X 3 = 4` included (word `1, 1, 0, 0`, factors `11` and `00`) it is not. -/
theorem narrow_shell_last_parity_counterexample :
    (∀ i : ℕ, i ≤ 3 → (3 : ℤ) ≤ scalarOrbit 1 3 i ∧ scalarOrbit 1 3 i ≤ 8) ∧
      (8 : ℤ) ^ 2 * (3 * 3 + 1) ^ 2 < 9 * 3 ^ 2 * (3 * 3) ^ 2 ∧
      BalancedUpTo (scalarParity 1 3) 3 2 ∧
      ¬ BalancedUpTo (scalarParity 1 3) 4 2 := by
  have hrange : ∀ i : ℕ, i ≤ 3 → (3 : ℤ) ≤ scalarOrbit 1 3 i ∧ scalarOrbit 1 3 i ≤ 8 := by
    intro i hi
    interval_cases i <;> decide
  have hbal : (8 : ℤ) ^ 2 * (3 * 3 + 1) ^ 2 < 9 * 3 ^ 2 * (3 * 3) ^ 2 := by norm_num
  refine ⟨hrange, hbal,
    narrow_shell_balanced 1 one_pos 3 3 8 (by norm_num) 3 2 hrange hbal, ?_⟩
  intro h
  have h2 := h 2 le_rfl 0 2 (by norm_num) (by norm_num)
  revert h2
  decide

/-- **Distinctness is necessary in `narrow_shell_length`** (manuscript lines
3303–3308). The states `1, 2, 1, 2` of the shortened Collatz map lie in
`[1, 2]`, and `L = 1`, `U = 2`, `m = 1` satisfy the shell inequality and
`U - L < 2^m`, but `n = 3 > 2m`. (The same holds for every `n`, the
trajectory being periodic.) -/
theorem narrow_shell_distinct_counterexample :
    (∀ i : ℕ, i ≤ 3 → (1 : ℤ) ≤ scalarOrbit 1 1 i ∧ scalarOrbit 1 1 i ≤ 2) ∧
      (2 : ℤ) ^ 2 * (3 * 1 + 1) ^ 1 < 9 * 1 ^ 2 * (3 * 1) ^ 1 ∧
      (2 : ℤ) - 1 < 2 ^ 1 ∧ ¬ (3 ≤ 2 * 1) := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  intro i hi
  interval_cases i <;> decide

end ColoredCarry
