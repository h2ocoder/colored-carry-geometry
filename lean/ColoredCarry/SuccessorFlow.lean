import ColoredCarry.CompanionRank
import ColoredCarry.SuccessorCapacity
import ColoredCarry.Precision
import Mathlib.Tactic
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-!
# Successor-flow refinement of the companion bound

Manuscript `paper/colored_carry_geometry.tex`, paragraphs "Successor-flow refinement" (lines
909–913) and "Coset flow and disjoint successor collisions" (lines 915–919, case `d = 1`).
`S` is the set of odd states of a positive cycle of `T_r` (`scalarOrbit r`, `r` odd, `3 ∤ r`),
`t = |S|`, and `U_r(a) = (3a + r)/2^{v_2(3a+r)}` is the accelerated odd successor.

Contents.
* `oddSucc`, `oddSucc_bijOn_cycleOddStates`: `U_r` is a permutation of `S`
  (`exists_next_odd_state`, `exists_prev_odd_state`, `image_oddSucc_cycleOddStates`).
* `candidates L` (positive odd three-units up to `L`, `N` of them), `exits r L` (candidates
  with `3a + r ≡ 2 (mod 4)` and `3a + r > 2L`, `B` of them),
  `low_states_subset_candidates`, and **`flow_inequality`**: `2m + B ≤ t + N` for
  `m = |S ∩ [1, L]|`, the manuscript's `m - (N - B) ≤ t - m`.
* The two counts: `card_candidates_le` (`N ≤ L/3 + 1`), `card_exits_ge`
  (`L + r < 18B + 36`, the manuscript's `B ≥ (L + r)/18 - 2`, for `2L ≥ r`).
* **`successor_flow_threshold`, `successor_flow_rank`**: `36 m + r ≤ 5L + 18t + 54` for
  `2L ≥ r`, i.e. `5 a_i ≥ 36 i - 18 t + r - 54` at the `i`-th smallest odd state.
* Collisions, for `d = 1`: `oddSucc_collision` (`U(4a + r) = U(a)`), `firsts r L` (the first
  endpoints, `J` of them), `card_firsts_ge` (`J ≥ (L - r)/24 - 1`),
  **`flow_inequality_collision`** (`2m + B + J ≤ t + N`), and
  **`collision_flow_threshold`, `collision_flow_rank`**: `144 m + r ≤ 17L + 72t + 360` for
  `L ≥ r`, i.e. `17 a_i ≥ 144 i - 72 t + r - 360`.
* `flow_instance`: a kernel-checked instance on the `T_5` cycle through 19.

Only `r` odd, `3 ∤ r`, a positive start and `k`-periodicity (`k > 0`) are used; the period
need not be the least one, because `t` is the number of distinct odd states.  The versions with
`cycleOddCount` (odd times in one period) follow from `|S| ≤ cycleOddCount`.

**Not formalized.**  The coset versions for a divisor `d > 1` (the counts restricted to the
invariant coset, with `g`, `c = g/d`, `ρ = cr`); the exact successor-chain capacity of lines
917–919; the block-product certificates and every numerical lower bound for `r` in these
paragraphs (`r > 6k/5`, `r > 261500000000`, `ρ/k > 243/200`, …).  Those remain paper
arguments with executed finite checks.
-/

namespace ColoredCarry.SuccessorFlow

open Finset

/-! ## The odd part and the accelerated odd successor -/

/-- The odd part `n / 2^{v_2(n)}` of a natural number (`oddPart 0 = 0`). -/
def oddPart (n : ℕ) : ℕ := n / 2 ^ padicValNat 2 n

/-- **The accelerated odd successor** `U_r(a) = (3a + r) / 2^{v_2(3a+r)}` of
manuscript lines 909 and 915, on natural numbers (`r` the odd denominator,
`a` a numerator). -/
def oddSucc (r a : ℕ) : ℕ := oddPart (3 * a + r)

/-- The odd part of `2^e · m` with `m` odd is `m` (helper for the successor
`U_r`, manuscript line 909). -/
theorem oddPart_two_pow_mul (e m : ℕ) (hm : m % 2 = 1) :
    oddPart (2 ^ e * m) = m := by
  have hm0 : m ≠ 0 := by omega
  have hv : padicValNat 2 (2 ^ e * m) = e := by
    rw [padicValNat.mul (pow_ne_zero e (by norm_num)) hm0, padicValNat.prime_pow,
      padicValNat.eq_zero_of_not_dvd (by omega), add_zero]
  unfold oddPart
  rw [hv, Nat.mul_div_cancel_left _ (by positivity)]

/-- A nonzero `n` is `2^{v_2(n)}` times its odd part, which is odd (helper
for the successor `U_r`, manuscript line 909). -/
theorem oddPart_spec (n : ℕ) (hn : n ≠ 0) :
    2 ^ padicValNat 2 n * oddPart n = n ∧ oddPart n % 2 = 1 := by
  have hd : 2 ^ padicValNat 2 n ∣ n := pow_padicValNat_dvd
  have h1 : 2 ^ padicValNat 2 n * oddPart n = n := Nat.mul_div_cancel' hd
  refine ⟨h1, ?_⟩
  by_contra h
  have h2 : 2 ∣ oddPart n := by omega
  obtain ⟨c, hc⟩ := h2
  apply pow_succ_padicValNat_not_dvd (p := 2) hn
  refine ⟨c, ?_⟩
  calc n = 2 ^ padicValNat 2 n * oddPart n := h1.symm
    _ = 2 ^ (padicValNat 2 n + 1) * c := by rw [hc, pow_succ, mul_assoc]

/-- Characterisation of the accelerated odd successor: if
`3a + r = 2^e · b` with `b` odd, then `U_r(a) = b` (manuscript line 909). -/
theorem oddSucc_eq_of_two_pow_mul (r a b e : ℕ) (h : 3 * a + r = 2 ^ e * b)
    (hb : b % 2 = 1) : oddSucc r a = b := by
  unfold oddSucc
  rw [h]
  exact oddPart_two_pow_mul e b hb

/-- For odd `a` and odd `r` the successor `U_r(a)` is odd and
`2^e U_r(a) = 3a + r` for some `e ≥ 1` (manuscript line 909). -/
theorem oddSucc_spec (r a : ℕ) (hr : r % 2 = 1) (ha : a % 2 = 1) :
    oddSucc r a % 2 = 1 ∧ ∃ e, 1 ≤ e ∧ 2 ^ e * oddSucc r a = 3 * a + r := by
  have hn : 3 * a + r ≠ 0 := by omega
  obtain ⟨h1, h2⟩ := oddPart_spec (3 * a + r) hn
  refine ⟨h2, padicValNat 2 (3 * a + r), ?_, h1⟩
  by_contra hcon
  have h0 : padicValNat 2 (3 * a + r) = 0 := by omega
  rw [h0, pow_zero, one_mul] at h1
  have : oddSucc r a = 3 * a + r := h1
  unfold oddSucc at this
  omega

/-! ## The successor along a cycle of `T_r` -/

/-- A run of halvings after an odd state: if `x_i` is odd and
`x_{i+1},…,x_{i+d}` are even, then `2^{d+1} x_{i+d+1} = 3 x_i + r`
(manuscript line 909: the accelerated successor advances to the next odd
state). -/
theorem odd_then_even_run (r a : ℤ) (hr : r % 2 = 1) (i : ℕ)
    (hodd : scalarOrbit r a i % 2 = 1) (d : ℕ)
    (hev : ∀ j, i < j → j ≤ i + d → scalarOrbit r a j % 2 = 0) :
    2 ^ (d + 1) * scalarOrbit r a (i + d + 1) = 3 * scalarOrbit r a i + r := by
  induction d with
  | zero =>
    have h := two_mul_scalarStep_odd_den r (scalarOrbit r a i) hr
    have h' : ¬ scalarOrbit r a i % 2 = 0 := by omega
    simp only [h', ↓reduceIte] at h
    change 2 ^ (0 + 1) * scalarStep r (scalarOrbit r a i) = _
    rw [← h]
    ring
  | succ d ih =>
    have h1 := ih (fun j hj1 hj2 => hev j hj1 (by omega))
    have he := hev (i + d + 1) (by omega) (by omega)
    have h := two_mul_scalarStep_odd_den r (scalarOrbit r a (i + d + 1)) hr
    simp only [he, ↓reduceIte] at h
    change 2 ^ (d + 1 + 1) * scalarStep r (scalarOrbit r a (i + d + 1)) = _
    rw [← h1, pow_succ]
    linear_combination (2 ^ (d + 1)) * h

/-- Periodicity: `x_{i+k} = x_i` for a `k`-periodic point. -/
theorem scalarOrbit_add_period (q a : ℤ) (k : ℕ) (hper : scalarOrbit q a k = a)
    (i : ℕ) : scalarOrbit q a (i + k) = scalarOrbit q a i := by
  rw [Nat.add_comm, ← scalarOrbit_add, hper]

/-- Periodicity: `x_{i mod k} = x_i` for a `k`-periodic point. -/
theorem scalarOrbit_mod_period (q a : ℤ) (k : ℕ) (hper : scalarOrbit q a k = a)
    (i : ℕ) : scalarOrbit q a (i % k) = scalarOrbit q a i := by
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    by_cases h : i < k
    · rw [Nat.mod_eq_of_lt h]
    · have h1 : i = (i - k) + k := by omega
      by_cases hk : k = 0
      · subst hk; simp
      · rw [h1, Nat.add_mod_right, ih (i - k) (by omega),
          scalarOrbit_add_period q a k hper]

/-- The set `S` of odd states of the orbit segment `x_0,…,x_{k-1}` of
`T_r = scalarStep r`, as natural numbers (manuscript line 909: "the `t`
distinct odd numerators of a primitive-period positive `T_r`-cycle"). For a
positive start all states are positive, so `Int.toNat` loses nothing. -/
def cycleOddStates (r a : ℤ) (k : ℕ) : Finset ℕ :=
  (cycleOddTimes r a k).image (fun i => (scalarOrbit r a i).toNat)

/-- Membership in `cycleOddStates`. -/
theorem mem_cycleOddStates {r a : ℤ} {k b : ℕ} :
    b ∈ cycleOddStates r a k ↔
      ∃ i, i < k ∧ scalarOrbit r a i % 2 = 1 ∧ (scalarOrbit r a i).toNat = b := by
  unfold cycleOddStates
  rw [mem_image]
  constructor
  · rintro ⟨i, hi, rfl⟩
    exact ⟨i, (mem_cycleOddTimes.mp hi).1, (mem_cycleOddTimes.mp hi).2, rfl⟩
  · rintro ⟨i, hi, hodd, rfl⟩
    exact ⟨i, mem_cycleOddTimes.mpr ⟨hi, hodd⟩, rfl⟩

/-- The number of odd states is at most the number `t` of odd times
(`cycleOddCount`). -/
theorem card_cycleOddStates_le (r a : ℤ) (k : ℕ) :
    (cycleOddStates r a k).card ≤ cycleOddCount r a k :=
  card_image_le

/-- For a positive cycle with pairwise distinct states `x_0,…,x_{k-1}`
(least period `k`), the set `S` has exactly `t = cycleOddCount r a k`
elements (manuscript line 909: "the `t` distinct odd numerators"). -/
theorem card_cycleOddStates (r a : ℤ) (k : ℕ) (hr : 0 < r) (ha : 0 < a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit r a i = scalarOrbit r a j → i = j) :
    (cycleOddStates r a k).card = cycleOddCount r a k := by
  unfold cycleOddStates cycleOddCount
  apply card_image_of_injOn
  intro i hi j hj he
  have hi' := (mem_cycleOddTimes.mp (mem_coe.mp hi)).1
  have hj' := (mem_cycleOddTimes.mp (mem_coe.mp hj)).1
  have hpi := scalarOrbit_pos_of_pos hr ha i
  have hpj := scalarOrbit_pos_of_pos hr ha j
  apply hinj i hi' j hj'
  simp only at he
  omega

/-- **The accelerated successor of an odd state is the next odd state**
(manuscript line 909). If `x_i` is odd, `x_{i+1},…,x_{i+d}` are even and
`x_{i+d+1}` is odd, then `U_r(x_i) = x_{i+d+1}`. Here `r` is an odd natural
number and the start `a` is positive; no periodicity is needed. -/
theorem oddSucc_eq_next_odd_state (r : ℕ) (a : ℤ) (hr2 : r % 2 = 1) (ha : 0 < a)
    (i d : ℕ) (hodd : scalarOrbit (r : ℤ) a i % 2 = 1)
    (hev : ∀ j, i < j → j ≤ i + d → scalarOrbit (r : ℤ) a j % 2 = 0)
    (hodd' : scalarOrbit (r : ℤ) a (i + d + 1) % 2 = 1) :
    oddSucc r (scalarOrbit (r : ℤ) a i).toNat =
      (scalarOrbit (r : ℤ) a (i + d + 1)).toNat := by
  have hrpos : (0 : ℤ) < (r : ℤ) := by omega
  have hp1 := scalarOrbit_pos_of_pos hrpos ha i
  have hp2 := scalarOrbit_pos_of_pos hrpos ha (i + d + 1)
  have hrun := odd_then_even_run (r : ℤ) a (by omega) i hodd d hev
  obtain ⟨u, hu⟩ : ∃ u : ℕ, (u : ℤ) = scalarOrbit (r : ℤ) a i :=
    ⟨_, Int.toNat_of_nonneg hp1.le⟩
  obtain ⟨v, hv⟩ : ∃ v : ℕ, (v : ℤ) = scalarOrbit (r : ℤ) a (i + d + 1) :=
    ⟨_, Int.toNat_of_nonneg hp2.le⟩
  rw [← hu, ← hv] at hrun ⊢
  rw [← hv] at hodd'
  simp only [Int.toNat_natCast]
  apply oddSucc_eq_of_two_pow_mul r u v (d + 1)
  · exact_mod_cast hrun.symm
  · omega

/-- **Existence of the next odd state on a cycle** (manuscript line 909). On
a positive `k`-periodic orbit every odd state `x_i` is followed, after
`d < k` even states, by an odd state `x_{i+d+1}`, and `U_r(x_i) = x_{i+d+1}`. -/
theorem exists_next_odd_state (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (i : ℕ)
    (hodd : scalarOrbit (r : ℤ) a i % 2 = 1) :
    ∃ d, d < k ∧ (∀ j, i < j → j ≤ i + d → scalarOrbit (r : ℤ) a j % 2 = 0) ∧
      scalarOrbit (r : ℤ) a (i + d + 1) % 2 = 1 ∧
      oddSucc r (scalarOrbit (r : ℤ) a i).toNat =
        (scalarOrbit (r : ℤ) a (i + d + 1)).toNat := by
  have hex : ∃ d, scalarOrbit (r : ℤ) a (i + d + 1) % 2 = 1 := by
    refine ⟨k - 1, ?_⟩
    rw [show i + (k - 1) + 1 = i + k by omega,
      scalarOrbit_add_period (r : ℤ) a k hper]
    exact hodd
  classical
  have hspec := Nat.find_spec hex
  have hmin : ∀ m, m < Nat.find hex →
      ¬ scalarOrbit (r : ℤ) a (i + m + 1) % 2 = 1 := fun m hm => Nat.find_min hex hm
  have hle : Nat.find hex ≤ k - 1 := by
    apply Nat.find_min' hex
    rw [show i + (k - 1) + 1 = i + k by omega,
      scalarOrbit_add_period (r : ℤ) a k hper]
    exact hodd
  have hev : ∀ j, i < j → j ≤ i + Nat.find hex →
      scalarOrbit (r : ℤ) a j % 2 = 0 := by
    intro j hj1 hj2
    have := hmin (j - i - 1) (by omega)
    rw [show i + (j - i - 1) + 1 = j by omega] at this
    omega
  exact ⟨Nat.find hex, by omega, hev, hspec,
    oddSucc_eq_next_odd_state r a hr2 ha i _ hodd hev hspec⟩

/-- Every odd state of a positive cycle is the accelerated successor of an
odd state (the last odd state before it; manuscript line 909). -/
theorem exists_prev_odd_state (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (j : ℕ)
    (hj : scalarOrbit (r : ℤ) a j % 2 = 1) :
    ∃ i, i < k ∧ scalarOrbit (r : ℤ) a i % 2 = 1 ∧
      oddSucc r (scalarOrbit (r : ℤ) a i).toNat =
        (scalarOrbit (r : ℤ) a j).toNat := by
  classical
  set P : ℕ → Prop := fun i => scalarOrbit (r : ℤ) a i % 2 = 1 with hP
  set i₀ := Nat.findGreatest P (j + k - 1) with hi₀
  have hPi : P i₀ := Nat.findGreatest_spec (P := P) (m := j) (by omega) hj
  have hle : i₀ ≤ j + k - 1 := Nat.findGreatest_le _
  have hev : ∀ m, i₀ < m → m ≤ i₀ + (j + k - 1 - i₀) →
      scalarOrbit (r : ℤ) a m % 2 = 0 := by
    intro m hm1 hm2
    have hnot : ¬ P m := Nat.findGreatest_is_greatest hm1 (by omega)
    simp only [hP] at hnot
    omega
  have hjk : scalarOrbit (r : ℤ) a (i₀ + (j + k - 1 - i₀) + 1) % 2 = 1 := by
    rw [show i₀ + (j + k - 1 - i₀) + 1 = j + k by omega,
      scalarOrbit_add_period (r : ℤ) a k hper]
    exact hj
  have h := oddSucc_eq_next_odd_state r a hr2 ha i₀ (j + k - 1 - i₀) hPi hev hjk
  rw [show i₀ + (j + k - 1 - i₀) + 1 = j + k by omega,
    scalarOrbit_add_period (r : ℤ) a k hper] at h
  refine ⟨i₀ % k, Nat.mod_lt _ hk, ?_, ?_⟩
  · rw [scalarOrbit_mod_period (r : ℤ) a k hper]
    exact hPi
  · rw [scalarOrbit_mod_period (r : ℤ) a k hper]
    exact h

/-- **The accelerated odd successor maps the set `S` of odd states of a
positive cycle onto itself** (manuscript line 909: "Its accelerated odd
successor is a permutation of `S`"). Only `r` odd, `a > 0` and
`k`-periodicity are used (neither `3 ∤ r` nor minimality of the period). -/
theorem image_oddSucc_cycleOddStates (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) :
    (cycleOddStates (r : ℤ) a k).image (oddSucc r) = cycleOddStates (r : ℤ) a k := by
  symm
  apply eq_of_subset_of_card_le
  · intro b hb
    obtain ⟨j, _, hodd, rfl⟩ := mem_cycleOddStates.mp hb
    obtain ⟨i, hi, hoddi, he⟩ := exists_prev_odd_state r a k hr2 ha hk hper j hodd
    exact mem_image.mpr ⟨_, mem_cycleOddStates.mpr ⟨i, hi, hoddi, rfl⟩, he⟩
  · exact card_image_le

/-- `U_r` maps `S` into `S` (manuscript line 909). -/
theorem oddSucc_mem_cycleOddStates (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (b : ℕ)
    (hb : b ∈ cycleOddStates (r : ℤ) a k) :
    oddSucc r b ∈ cycleOddStates (r : ℤ) a k := by
  rw [← image_oddSucc_cycleOddStates r a k hr2 ha hk hper]
  exact mem_image_of_mem _ hb

/-- `U_r` is injective on `S` (manuscript line 909). -/
theorem oddSucc_injOn_cycleOddStates (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) :
    Set.InjOn (oddSucc r) (↑(cycleOddStates (r : ℤ) a k) : Set ℕ) := by
  apply card_image_iff.mp
  rw [image_oddSucc_cycleOddStates r a k hr2 ha hk hper]

/-- **`U_r` is a permutation of `S`** (manuscript line 909): it is a
bijection of the set of odd states of a positive cycle onto itself. -/
theorem oddSucc_bijOn_cycleOddStates (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) :
    Set.BijOn (oddSucc r) (↑(cycleOddStates (r : ℤ) a k) : Set ℕ)
      (↑(cycleOddStates (r : ℤ) a k) : Set ℕ) := by
  refine ⟨fun b hb => ?_, oddSucc_injOn_cycleOddStates r a k hr2 ha hk hper, ?_⟩
  · exact mem_coe.mpr
      (oddSucc_mem_cycleOddStates r a k hr2 ha hk hper b (mem_coe.mp hb))
  · intro b hb
    have hb' : b ∈ (cycleOddStates (r : ℤ) a k).image (oddSucc r) := by
      rw [image_oddSucc_cycleOddStates r a k hr2 ha hk hper]
      exact mem_coe.mp hb
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hb'
    exact ⟨c, mem_coe.mpr hc, rfl⟩

/-! ## Candidates, forced exits and the flow inequality -/

/-- The candidates at threshold `L`: the positive odd three-units up to `L`
(manuscript line 909; their number is `N`). -/
def candidates (L : ℕ) : Finset ℕ :=
  (Icc 1 L).filter fun a => a % 2 = 1 ∧ a % 3 ≠ 0

/-- The forced exits at threshold `L`: candidates `a` with `3a + r ≡ 2 (mod 4)` and
`3a + r > 2L` (manuscript line 909; their number is `B`). -/
def exits (r L : ℕ) : Finset ℕ :=
  (candidates L).filter fun a => (3 * a + r) % 4 = 2 ∧ 2 * L < 3 * a + r

theorem mem_candidates {L a : ℕ} :
    a ∈ candidates L ↔ 1 ≤ a ∧ a ≤ L ∧ a % 2 = 1 ∧ a % 3 ≠ 0 := by
  simp [candidates, and_assoc]

theorem mem_exits {r L a : ℕ} :
    a ∈ exits r L ↔ a ∈ candidates L ∧ (3 * a + r) % 4 = 2 ∧ 2 * L < 3 * a + r := by
  simp [exits]

theorem exits_subset (r L : ℕ) : exits r L ⊆ candidates L := filter_subset _ _

/-- A candidate with `3a + r ≡ 2 (mod 4)` has successor `(3a + r)/2`. -/
theorem two_mul_oddSucc_of_mod_four (r a : ℕ) (h : (3 * a + r) % 4 = 2) :
    2 * oddSucc r a = 3 * a + r := by
  have hb : ((3 * a + r) / 2) % 2 = 1 := by omega
  have h2 : 3 * a + r = 2 ^ 1 * ((3 * a + r) / 2) := by omega
  rw [oddSucc_eq_of_two_pow_mul r a _ 1 h2 hb]
  omega

/-- A forced exit has its successor above `L`. -/
theorem lt_oddSucc_of_mem_exits {r L a : ℕ} (h : a ∈ exits r L) : L < oddSucc r a := by
  obtain ⟨_, h4, hL⟩ := mem_exits.mp h
  have := two_mul_oddSucc_of_mod_four r a h4
  omega

/-- The odd states of a positive cycle are positive and odd. -/
theorem cycleOddStates_pos_odd (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (ha : 0 < a)
    (b : ℕ) (hb : b ∈ cycleOddStates (r : ℤ) a k) : 0 < b ∧ b % 2 = 1 := by
  obtain ⟨i, _, hodd, rfl⟩ := mem_cycleOddStates.mp hb
  have hrpos : (0 : ℤ) < (r : ℤ) := by omega
  have hp := scalarOrbit_pos_of_pos hrpos ha i
  omega

/-- The odd states of a positive cycle of `T_r`, `3 ∤ r`, are three-units: each is the
successor of an odd state, `2^e b = 3c + r`. -/
theorem cycleOddStates_not_three_dvd (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (hr3 : ¬ 3 ∣ r) (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a)
    (b : ℕ) (hb : b ∈ cycleOddStates (r : ℤ) a k) : b % 3 ≠ 0 := by
  have hb' : b ∈ (cycleOddStates (r : ℤ) a k).image (oddSucc r) := by
    rw [image_oddSucc_cycleOddStates r a k hr2 ha hk hper]
    exact hb
  obtain ⟨c, hc, rfl⟩ := mem_image.mp hb'
  have hcodd := (cycleOddStates_pos_odd r a k hr2 ha c hc).2
  obtain ⟨_, e, _, he⟩ := oddSucc_spec r c hr2 hcodd
  intro h0
  apply hr3
  have h3 : 3 ∣ oddSucc r c := Nat.dvd_of_mod_eq_zero h0
  have h4 : 3 ∣ 3 * c + r := he ▸ Dvd.dvd.mul_left h3 _
  exact (Nat.dvd_add_right (dvd_mul_right 3 c)).mp h4

/-- The low odd states are candidates. -/
theorem low_states_subset_candidates (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (hr3 : ¬ 3 ∣ r) (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a)
    (L : ℕ) : (cycleOddStates (r : ℤ) a k).filter (· ≤ L) ⊆ candidates L := by
  intro b hb
  obtain ⟨hbS, hbL⟩ := mem_filter.mp hb
  have h1 := cycleOddStates_pos_odd r a k hr2 ha b hbS
  have h2 := cycleOddStates_not_three_dvd r a k hr2 hr3 ha hk hper b hbS
  exact mem_candidates.mpr ⟨h1.1, hbL, h1.2, h2⟩

/-- **The flow inequality** (manuscript line 909: `m - (N - B) ≤ t - m`).  With
`m = |S ∩ [1, L]|`, `t = |S|`, `N = |candidates L|`, `B = |exits r L|`:
`2m + B ≤ t + N`.  A low state that is a forced exit has a distinct successor above `L`. -/
theorem flow_inequality (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (L : ℕ) :
    2 * ((cycleOddStates (r : ℤ) a k).filter (· ≤ L)).card + (exits r L).card
      ≤ (cycleOddStates (r : ℤ) a k).card + (candidates L).card := by
  set S := cycleOddStates (r : ℤ) a k with hS
  set Slow := S.filter (· ≤ L) with hSlow
  set Shigh := S.filter (fun b => ¬ b ≤ L) with hShigh
  set X := Slow.filter (· ∈ exits r L) with hX
  set Y := Slow.filter (fun b => ¬ b ∈ exits r L) with hY
  have hsplit : Slow.card + Shigh.card = S.card := card_filter_add_card_filter_not _
  have hXY : X.card + Y.card = Slow.card := card_filter_add_card_filter_not _
  have hsub := low_states_subset_candidates r a k hr2 hr3 ha hk hper L
  -- exits met inside `S` flow above `L`
  have hXle : X.card ≤ Shigh.card := by
    apply card_le_card_of_injOn (oddSucc r)
    · intro b hb
      have hb' : b ∈ X := hb
      obtain ⟨hbl, hbe⟩ := mem_filter.mp hb'
      have hbS := (mem_filter.mp hbl).1
      have hgt := lt_oddSucc_of_mem_exits hbe
      exact mem_filter.mpr
        ⟨oddSucc_mem_cycleOddStates r a k hr2 ha hk hper b hbS, by omega⟩
    · intro b hb c hc hbc
      have hb' : b ∈ X := hb
      have hc' : c ∈ X := hc
      exact oddSucc_injOn_cycleOddStates r a k hr2 ha hk hper
        (mem_coe.mpr (mem_filter.mp (mem_filter.mp hb').1).1)
        (mem_coe.mpr (mem_filter.mp (mem_filter.mp hc').1).1) hbc
  -- the other low states are candidates outside the exits
  have hYle : Y.card + (exits r L).card ≤ (candidates L).card := by
    rw [← card_union_of_disjoint]
    · apply card_le_card
      intro b hb
      rcases mem_union.mp hb with h | h
      · exact hsub (mem_filter.mp h).1
      · exact exits_subset r L h
    · rw [disjoint_left]
      intro b hb hbe
      exact (mem_filter.mp hb).2 hbe
  omega

/-! ## The two counts -/

/-- `N ≤ L/3 + 1` (manuscript line 909). -/
theorem card_candidates_le (L : ℕ) : (candidates L).card ≤ L / 3 + 1 := by
  have h := card_le_card_of_injOn (s := candidates L) (t := range (L / 3 + 1))
    (fun a => a / 3) ?_ ?_
  · simpa using h
  · intro b hb
    have hb' := mem_candidates.mp hb
    simp only [coe_range, Set.mem_Iio]
    omega
  · intro b hb c hc hbc
    have hb' := mem_candidates.mp (mem_coe.mp hb)
    have hc' := mem_candidates.mp (mem_coe.mp hc)
    simp only at hbc
    omega

/-- A residue class modulo 12 in `(lo, L]` has at least `⌊(L - lo)/12⌋` elements. -/
theorem card_class_twelve_ge (lo L c : ℕ) (hc : c < 12) :
    (L - lo) / 12 ≤ ((Ioc lo L).filter fun a => a % 12 = c).card := by
  have h := card_le_card_of_injOn (s := range ((L - lo) / 12))
    (t := (Ioc lo L).filter fun a => a % 12 = c)
    (fun j => lo + 1 + (c + 12 - (lo + 1) % 12) % 12 + 12 * j) ?_ ?_
  · simpa using h
  · intro j hj
    have hj' : j < (L - lo) / 12 := by simpa using hj
    refine mem_filter.mpr ⟨mem_Ioc.mpr ⟨?_, ?_⟩, ?_⟩ <;> beta_reduce <;> omega
  · intro j _ j' _ hjj
    simp only at hjj
    omega

/-- A residue class modulo 6 in `[1, M]` has at least `⌊M/6⌋` elements. -/
theorem card_class_six_ge (M c : ℕ) (hc : c < 6) :
    M / 6 ≤ ((Icc 1 M).filter fun a => a % 6 = c).card := by
  have h := card_le_card_of_injOn (s := range (M / 6))
    (t := (Icc 1 M).filter fun a => a % 6 = c)
    (fun j => 1 + (c + 6 - 1) % 6 + 6 * j) ?_ ?_
  · simpa using h
  · intro j hj
    have hj' : j < M / 6 := by simpa using hj
    refine mem_filter.mpr ⟨mem_Icc.mpr ⟨?_, ?_⟩, ?_⟩ <;> beta_reduce <;> omega
  · intro j _ j' _ hjj
    simp only at hjj
    omega

/-- `B ≥ (L + r)/18 - 2` for `2L ≥ r` (manuscript line 909), in the integer form
`L + r < 18 B + 36`: two residue classes modulo 12 in `((2L - r)/3, L]`. -/
theorem card_exits_ge (r L : ℕ) (hr2 : r % 2 = 1) (hL : r ≤ 2 * L) :
    L + r < 18 * (exits r L).card + 36 := by
  set lo := (2 * L - r) / 3 with hlo
  -- the two classes modulo 12: `a ≡ r + 2 (mod 4)` and `a ≢ 0 (mod 3)`
  obtain ⟨c₁, c₂, hc₁, hc₂, hne, hcl⟩ : ∃ c₁ c₂ : ℕ, c₁ < 12 ∧ c₂ < 12 ∧ c₁ ≠ c₂ ∧
      ∀ a, a % 12 = c₁ ∨ a % 12 = c₂ →
        a % 2 = 1 ∧ a % 3 ≠ 0 ∧ (3 * a + r) % 4 = 2 := by
    rcases (by omega : r % 4 = 1 ∨ r % 4 = 3) with h | h
    · exact ⟨7, 11, by norm_num, by norm_num, by norm_num, fun a ha => by omega⟩
    · exact ⟨1, 5, by norm_num, by norm_num, by norm_num, fun a ha => by omega⟩
  set E₁ := (Ioc lo L).filter fun a => a % 12 = c₁ with hE₁
  set E₂ := (Ioc lo L).filter fun a => a % 12 = c₂ with hE₂
  have h1 : (L - lo) / 12 ≤ E₁.card := card_class_twelve_ge lo L c₁ hc₁
  have h2 : (L - lo) / 12 ≤ E₂.card := card_class_twelve_ge lo L c₂ hc₂
  have hdisj : Disjoint E₁ E₂ := by
    rw [disjoint_left]
    intro b hb hb'
    have e1 := (mem_filter.mp hb).2
    have e2 := (mem_filter.mp hb').2
    omega
  have hsub : E₁ ∪ E₂ ⊆ exits r L := by
    intro b hb
    have hb' : lo < b ∧ b ≤ L ∧ (b % 12 = c₁ ∨ b % 12 = c₂) := by
      rcases mem_union.mp hb with h | h
      · obtain ⟨hI, hm⟩ := mem_filter.mp h
        exact ⟨(mem_Ioc.mp hI).1, (mem_Ioc.mp hI).2, Or.inl hm⟩
      · obtain ⟨hI, hm⟩ := mem_filter.mp h
        exact ⟨(mem_Ioc.mp hI).1, (mem_Ioc.mp hI).2, Or.inr hm⟩
    obtain ⟨hlob, hbL, hcls⟩ := hb'
    obtain ⟨ho, h3, h4⟩ := hcl b hcls
    refine mem_exits.mpr ⟨mem_candidates.mpr ⟨by omega, hbL, ho, h3⟩, h4, ?_⟩
    omega
  have hcard := card_le_card hsub
  rw [card_union_of_disjoint hdisj] at hcard
  omega

/-- **The rank inequality of the successor-flow refinement** (manuscript line 911):
at any threshold `L` with `2L ≥ r`, `36 m + r ≤ 5L + 18t + 54`, where `m` is the number of
odd states up to `L` and `t` the number of odd states.  At `L = a_i` (the `i`-th smallest odd
state) this is `5 a_i ≥ 36 i - 18 t + r - 54`. -/
theorem successor_flow_threshold (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (L : ℕ)
    (hL : r ≤ 2 * L) :
    36 * ((cycleOddStates (r : ℤ) a k).filter (· ≤ L)).card + r
      ≤ 5 * L + 18 * (cycleOddStates (r : ℤ) a k).card + 54 := by
  have hflow := flow_inequality r a k hr2 hr3 ha hk hper L
  have hN := card_candidates_le L
  have hB := card_exits_ge r L hr2 hL
  omega

/-- The same inequality with `t = cycleOddCount r a k` (the number of odd times in one
period, equal to the number of odd states for a primitive cycle and never smaller). -/
theorem successor_flow_rank (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (b : ℕ)
    (hb : r ≤ 2 * b) (i : ℕ)
    (hi : ((cycleOddStates (r : ℤ) a k).filter (· ≤ b)).card = i) :
    36 * i + r ≤ 5 * b + 18 * cycleOddCount (r : ℤ) a k + 54 := by
  have h := successor_flow_threshold r a k hr2 hr3 ha hk hper b hb
  have ht := card_cycleOddStates_le (r : ℤ) a k
  omega

/-- The elementary rank bound `a_i ≥ 3i - 3` from the candidate count alone. -/
theorem elementary_rank (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (L : ℕ) :
    3 * ((cycleOddStates (r : ℤ) a k).filter (· ≤ L)).card ≤ L + 3 := by
  have h := card_le_card (low_states_subset_candidates r a k hr2 hr3 ha hk hper L)
  have hN := card_candidates_le L
  omega

/-! ## Disjoint successor collisions (the case `d = 1` of manuscript line 915) -/

/-- The odd part ignores a factor four. -/
theorem oddPart_four_mul (n : ℕ) : oddPart (4 * n) = oddPart n := by
  by_cases hn : n = 0
  · subst hn; rfl
  · obtain ⟨h1, h2⟩ := oddPart_spec n hn
    have h4 : 4 * n = 2 ^ (padicValNat 2 n + 2) * oddPart n := by
      rw [pow_add]
      calc 4 * n = 4 * (2 ^ padicValNat 2 n * oddPart n) := by rw [h1]
        _ = 2 ^ padicValNat 2 n * 2 ^ 2 * oddPart n := by ring
    rw [h4]
    exact oddPart_two_pow_mul _ _ h2

/-- `U(4a + r) = U(a)` (manuscript line 915). -/
theorem oddSucc_collision (r a : ℕ) : oddSucc r (4 * a + r) = oddSucc r a := by
  unfold oddSucc
  rw [show 3 * (4 * a + r) + r = 4 * (3 * a + r) by ring]
  exact oddPart_four_mul _

/-- The first endpoints of the collision pairs: candidates `a ≤ (L - r)/4` with
`a ≡ r (mod 3)` (manuscript line 915; their number is `J`). -/
def firsts (r L : ℕ) : Finset ℕ :=
  (candidates ((L - r) / 4)).filter fun a => a % 3 = r % 3

theorem mem_firsts {r L a : ℕ} :
    a ∈ firsts r L ↔ a ∈ candidates ((L - r) / 4) ∧ a % 3 = r % 3 := by
  simp [firsts]

/-- `J ≥ (L - r)/24 - 1` (manuscript line 915 with `g = c = 1`), in the integer form
`L < r + 24 (J + 1)`. -/
theorem card_firsts_ge (r L : ℕ) (hr3 : ¬ 3 ∣ r) : L < r + 24 * ((firsts r L).card + 1) := by
  have hr3' : r % 3 ≠ 0 := fun h => hr3 (Nat.dvd_of_mod_eq_zero h)
  obtain ⟨c, hc, hcl⟩ : ∃ c : ℕ, c < 6 ∧
      ∀ a, a % 6 = c → a % 2 = 1 ∧ a % 3 ≠ 0 ∧ a % 3 = r % 3 := by
    rcases (by omega : r % 3 = 1 ∨ r % 3 = 2) with h | h
    · exact ⟨1, by norm_num, fun a ha => by omega⟩
    · exact ⟨5, by norm_num, fun a ha => by omega⟩
  have h1 := card_class_six_ge ((L - r) / 4) c hc
  have hsub : ((Icc 1 ((L - r) / 4)).filter fun a => a % 6 = c) ⊆ firsts r L := by
    intro b hb
    obtain ⟨hI, hm⟩ := mem_filter.mp hb
    obtain ⟨ho, h3, hr⟩ := hcl b hm
    exact mem_firsts.mpr ⟨mem_candidates.mpr ⟨(mem_Icc.mp hI).1, (mem_Icc.mp hI).2, ho, h3⟩, hr⟩
  have h2 := card_le_card hsub
  omega

/-- **The flow inequality with collisions** (manuscript line 915: `2m ≤ t + N - B - J`,
case `d = 1`).  For each first endpoint `a`, the two candidates `a` and `4a + r` lie outside the
exits and have the same successor, so at most one of them is an odd state of the cycle. -/
theorem flow_inequality_collision (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1)
    (hr3 : ¬ 3 ∣ r) (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a)
    (L : ℕ) :
    2 * ((cycleOddStates (r : ℤ) a k).filter (· ≤ L)).card + (exits r L).card
        + (firsts r L).card
      ≤ (cycleOddStates (r : ℤ) a k).card + (candidates L).card := by
  classical
  have hr3' : r % 3 ≠ 0 := fun h => hr3 (Nat.dvd_of_mod_eq_zero h)
  set S := cycleOddStates (r : ℤ) a k with hS
  set Slow := S.filter (· ≤ L) with hSlow
  set Shigh := S.filter (fun b => ¬ b ≤ L) with hShigh
  set X := Slow.filter (· ∈ exits r L) with hX
  set Y := Slow.filter (fun b => ¬ b ∈ exits r L) with hY
  have hsplit : Slow.card + Shigh.card = S.card := card_filter_add_card_filter_not _
  have hXY : X.card + Y.card = Slow.card := card_filter_add_card_filter_not _
  have hsub := low_states_subset_candidates r a k hr2 hr3 ha hk hper L
  have hXle : X.card ≤ Shigh.card := by
    apply card_le_card_of_injOn (oddSucc r)
    · intro b hb
      have hb' : b ∈ X := hb
      obtain ⟨hbl, hbe⟩ := mem_filter.mp hb'
      have hbS := (mem_filter.mp hbl).1
      have hgt := lt_oddSucc_of_mem_exits hbe
      exact mem_filter.mpr
        ⟨oddSucc_mem_cycleOddStates r a k hr2 ha hk hper b hbS, by omega⟩
    · intro b hb c hc hbc
      have hb' : b ∈ X := hb
      have hc' : c ∈ X := hc
      exact oddSucc_injOn_cycleOddStates r a k hr2 ha hk hper
        (mem_coe.mpr (mem_filter.mp (mem_filter.mp hb').1).1)
        (mem_coe.mpr (mem_filter.mp (mem_filter.mp hc').1).1) hbc
  -- one endpoint of each pair is a non-exit candidate outside `S`
  set φ : ℕ → ℕ := fun b => if b ∈ S then 4 * b + r else b with hφ
  set Z := (firsts r L).image φ with hZ
  have hfacts : ∀ b ∈ firsts r L, 1 ≤ b ∧ 4 * b + r ≤ L ∧ b % 2 = 1 ∧ b % 3 = r % 3 := by
    intro b hb
    obtain ⟨hc, h3⟩ := mem_firsts.mp hb
    obtain ⟨h1, h2, ho, _⟩ := mem_candidates.mp hc
    refine ⟨h1, ?_, ho, h3⟩
    omega
  have hφinj : Set.InjOn φ (↑(firsts r L) : Set ℕ) := by
    intro b hb c hc hbc
    have fb := hfacts b (mem_coe.mp hb)
    have fc := hfacts c (mem_coe.mp hc)
    simp only [hφ] at hbc
    split_ifs at hbc <;> omega
  have hZcard : Z.card = (firsts r L).card := card_image_of_injOn hφinj
  have hZprop : ∀ z ∈ Z, z ∈ candidates L ∧ z ∉ exits r L ∧ z ∉ S := by
    intro z hz
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hz
    have fb := hfacts b hb
    by_cases hbS : b ∈ S
    · have hval : φ b = 4 * b + r := by simp [hφ, hbS]
      rw [hval]
      refine ⟨mem_candidates.mpr ⟨by omega, fb.2.1, by omega, by omega⟩, ?_, ?_⟩
      · intro he
        have := (mem_exits.mp he).2.1
        omega
      · intro h4S
        have hinj := oddSucc_injOn_cycleOddStates r a k hr2 ha hk hper
          (mem_coe.mpr h4S) (mem_coe.mpr hbS) (oddSucc_collision r b)
        omega
    · have hval : φ b = b := by simp [hφ, hbS]
      rw [hval]
      refine ⟨mem_candidates.mpr ⟨fb.1, by omega, fb.2.2.1, by omega⟩, ?_, hbS⟩
      intro he
      have := (mem_exits.mp he).2.2
      omega
  have hYle : Y.card + (exits r L).card + Z.card ≤ (candidates L).card := by
    have hd1 : Disjoint Y (exits r L) := by
      rw [disjoint_left]
      intro b hb hbe
      exact (mem_filter.mp hb).2 hbe
    have hd2 : Disjoint (Y ∪ exits r L) Z := by
      rw [disjoint_left]
      intro b hb hbz
      obtain ⟨_, hne, hnS⟩ := hZprop b hbz
      rcases mem_union.mp hb with h | h
      · exact hnS (mem_filter.mp (mem_filter.mp h).1).1
      · exact hne h
    rw [← card_union_of_disjoint hd1, ← card_union_of_disjoint hd2]
    apply card_le_card
    intro b hb
    rcases mem_union.mp hb with h | h
    · rcases mem_union.mp h with h' | h'
      · exact hsub (mem_filter.mp h').1
      · exact exits_subset r L h'
    · exact (hZprop b h).1
  omega

/-- **The third rank inequality** (manuscript line 917 with `d = 1`, `g = 1`, `ρ = r`):
at any threshold `L ≥ r`, `144 m + r ≤ 17 L + 72 t + 360`.  At `L = a_i` this is
`17 a_i ≥ 144 i - 72 t + r - 360`. -/
theorem collision_flow_threshold (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (L : ℕ)
    (hL : r ≤ L) :
    144 * ((cycleOddStates (r : ℤ) a k).filter (· ≤ L)).card + r
      ≤ 17 * L + 72 * (cycleOddStates (r : ℤ) a k).card + 360 := by
  have hflow := flow_inequality_collision r a k hr2 hr3 ha hk hper L
  have hN := card_candidates_le L
  have hB := card_exits_ge r L hr2 (by omega)
  have hJ := card_firsts_ge r L hr3
  omega

/-- The third rank inequality with `t = cycleOddCount r a k`. -/
theorem collision_flow_rank (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (b : ℕ)
    (hb : r ≤ b) (i : ℕ)
    (hi : ((cycleOddStates (r : ℤ) a k).filter (· ≤ b)).card = i) :
    144 * i + r ≤ 17 * b + 72 * cycleOddCount (r : ℤ) a k + 360 := by
  have h := collision_flow_threshold r a k hr2 hr3 ha hk hper b hb
  have ht := card_cycleOddStates_le (r : ℤ) a k
  omega

/-! ## A concrete cycle -/

/-- Non-vacuity on the `T_5` cycle through 19 (period 5, three odd states
`19, 31, 49`): at `L = 31` there are `N = 11` candidates, `B = 2` forced exits (`23`, `31`)
and `J = 1` collision pair (`5`, `25`); two odd states are at most `L`, and the flow inequality
with collisions reads `2·2 + 2 + 1 ≤ 3 + 11`. -/
theorem flow_instance :
    scalarOrbit 5 19 5 = 19 ∧ cycleOddStates 5 19 5 = {19, 31, 49} ∧
      (candidates 31).card = 11 ∧ exits 5 31 = {23, 31} ∧ firsts 5 31 = {5} := by
  decide

end ColoredCarry.SuccessorFlow
