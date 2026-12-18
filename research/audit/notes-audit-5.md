# Proof audit 5: Trace-injectivity.md and Multi-conflict.md

STATUS: complete

## Summary

**Coverage.** Every line of `research/Trace-injectivity.md` (120 lines) and `research/Multi-conflict.md` (117 lines) was read, and each displayed or numbered statement and each assertion in running text has a claim entry below. Every elementary step was re-derived by hand. Every quoted constant was recomputed at 60 digits. All finite inequalities were also tested by brute force with my own scripts. Those tests cover every height 2 ≤ H ≤ 700, not only powers of two, and every modulus 5 ≤ m < H coprime to six. The sharpness construction was rebuilt from the note's own selection rule for 2 ≤ t ≤ 400. I compared the Lean modules `TraceRecovery.lean`, `GapCarry.lean`, `PrimeCuts.lean`, `ShellCrossing.lean`, `PairedWindows.lean` (the `lift_bits` lemma) and `TraceRatio.lean` with the notes, by reading the source only. I also compared the manuscript's `thm:blindtrace` (lines 2870–2877, with eq. `gapcarry` at 2924–2930) and `thm:sharp_trace` (lines 4569–4664).

**Headline results and verdicts.**

| Note | Headline result | Verdict |
| --- | --- | --- |
| Trace-injectivity | §1: at most (J+3)H/m starts lie in nonsingleton trace fibers, so V−M = O((H/m)(1+log(H/m))) even with mergers | **Proof stands** (Checked) |
| Trace-injectivity | §2: the exact blind-gap graph g(m) > log₃ m, the clipped fiber bound, and the two-alternative recovery criterion under nonmerger | **Proof stands** (Checked) |
| Trace-injectivity | §2: one mismatch forces m = O(H^{1/(1+p)}) ≈ H^{0.6132}; two or more force m = O(H^{1/(1+p²)}) ≈ H^{0.7153} | **Proof stands** (Checked) |
| Trace-injectivity | §3: bounded-window bounds m^{3−p} < 4W^{2−p}, m² ≤ ℓW(2U+1)/(2L+1), m²2^{ℓ−1} ≤ W² | **Proof stands** (Checked). Nonmerger is used but is left implicit in line 15. |
| Trace-injectivity | §4: the signed carry count of colliding pairs and its O-bound | **Proof stands** (Checked) |
| Trace-injectivity | §5: the one-mismatch exponent 1/(1+p) is attained up to constants on a subsequence of heights | **Proof stands** (Checked), including all parameter inequalities |
| Trace-injectivity | Line 114: the companion note proves the uniform O(H^{1/(1+p)}) bound for all nonmerging cases | **Conditional** on `Sharp-trace-exponent.md` (not audited) |
| Multi-conflict | §1–§2: first-conflict lemma, fiber injection, forced disagreements in every d-window, (2)–(4), and the effective two-path test m^{2+c} < 4H^{1+c} | **Proof stands** (Checked) |
| Multi-conflict | (1): one-path bound m^{g+1} ≪ H^{1+ε}2^{cT}, and the count of blind times | **Conditional** on Evertse's theorem in the form (5). Every other step is checked. |
| Multi-conflict | Two-path thresholds α_g → c/(1+c) ≈ 0.2696, primitive-cycle phases | **Conditional** on (5). Arithmetic and constants are checked. |
| Multi-conflict | (6): shell version, so that any positive fixed exponent suffices on a bounded-ratio shell | **Conditional** on (5). The carry-ratio input is checked. |

**Status counts.** Trace-injectivity: 32 Checked, 1 Conditional. Multi-conflict: 15 Checked, 9 Conditional, 3 Not checked. There are no Gap or False entries and no "Checked with repair" entries. Three Conditional entries (MC-3, MC-19, MC-23) carry a one-line edge-case repair that would be needed even after (5) is granted.

**Gaps, False claims and repairs (one line each).**

- None False. None Gap.
- MC-3, MC-19 and MC-23 (Multi-conflict lines 14, 92 and 109): the step "apply (1) to one more position than the claimed bound" needs g ≥ 1. If the claimed bound ⌊(1+cC)/α⌋ (or ⌊1/α⌋) is 0, then α > 1. In that case m ≥ H^α > 2H+1 for large H, so no state ≤ H is blind, because m | 2x+1 ≤ 2H+1. The claim still holds, but this case is not covered as written.
- TI-4 (Trace-injectivity line 15): the three bounded-window inequalities use a nonzero post-mismatch difference, so they need distinct synchronized outputs. Line 15 does not repeat this hypothesis. It is in force from line 45, and line 11 warns about it.
- TI-20 and MC-21: the cited "floor-sensitive bound" in `ShellCrossing.lean` is formally `common_gap` (or `gap_carry`) instantiated with lower bound 2L+1. It is not `ambiguous_spacing`, whose displayed inequality has the same shape but whose hypotheses are shell-crossing predicates. I re-derived the needed inequality by hand.

**Thinnest margins.**

- The rounding claims in Multi-conflict are correct but tight at the last printed digit. The cycle threshold 0.26957728970 exceeds c/(1+c) = 0.2695772896908… by 9.2·10⁻¹². The rounded-up α_g exceed the true values by 3.7·10⁻⁷ (g=2), 7.8·10⁻⁷ (g=3), 9.6·10⁻⁸ (g=5) and 6.4·10⁻⁷ (g=10).
- In the sharpness construction the condition B > 0 needs u > 9m, and the note has u > 16m. The ratio m/H^{1/(1+p)} for 2 ≤ t ≤ 400 lies in [0.041, 0.345].
- The elementary inequalities are far from tight on all tested data:
  - the count bound of §1 is used to at most 47.6% of its value;
  - m²2^{ℓ−1}/W² ≤ 0.20 on single-mismatch pairs;
  - log(4W^{2−p}) − log(m^{3−p}) ≥ 1.98 on multiple-mismatch pairs;
  - log(4H^{1+c}) − log(m^{2+c}) ≥ 1.45 on two-path consecutive gaps.

**What the conclusions depend on.** Trace-injectivity is self-contained apart from one remark (line 114) that points to `Sharp-trace-exponent.md`. Its use of `ShellCrossing.lean` was re-derived by hand. Multi-conflict §3–§4 depend on one external theorem: Evertse, Compositio Math. 53 (1984), Theorem 2, in the form (5). I could not open the paper. My recollection is that Evertse's theorem bounds from below the S-free part of a sum of integers with no vanishing subsum. It takes the form ∏ᵢ(∏_{v∈S}|xᵢ|_v)·∏_{v∈S}|Σxᵢ|_v ≫ max|xᵢ|^{1−ε} for coprime xᵢ. If so, then (5) follows from it, because |Σ|_∞ ≤ (g+1)max and |Σ|₃ ≤ 1. The normalization "v₀ odd" then suffices, as explained in MC-15. This recollection, the page number and the equation number (14) were **not checked**.

**Not checked.**

- The Lean build: I did not run Lean or lake, and the CI link in Multi-conflict line 30 names commit 14aaa5d, which is absent from the local clone.
- The tensor application in Multi-conflict line 20, which depends on `Arithmetic-tensor-observations.md`.
- The longer-window claim attributed to `Sharp-trace-exponent.md` §5 (Multi-conflict line 22).
- The companion upper bound (Trace-injectivity line 114).
- The comparison claim "sharpens the trace-fiber estimate" (Trace-injectivity line 3). Only the cited passage, line 15 of `Arithmetic-tensor-observations.md`, was read. It gives the weaker bound 2^{b(w)} with blind positions over all ℓ steps, so the sharpening claim is consistent with what I read.

Neither note proves the Collatz conjecture, excludes cycles or excludes divergent orbits. Both notes say so (Trace-injectivity line 120, Multi-conflict line 24), and nothing here suggests otherwise.

---

## Note 1: `research/Trace-injectivity.md`

Conventions, as in the note: T(x) = (3^a x + a)/2 with a = x mod 2; H ≥ 2; ℓ = ⌈log₂ H⌉; m ≥ 5 with gcd(m,6) = 1; p = log₃ 2 = 0.630929753…; starts lie in [1,H]. The note's quantity J = ⌊log₂((H−1)/m)⌋ is defined for m < H.

**TI-1 (lines 3, 7–11). Setup and nonmerger conventions.**
- *Kind:* definitions and assertions.
- *Check:* The map agrees with Lean `scalarStep 1`, which is n/2 or (3n+1)/2. A nonrepeating orbit, or distinct rotations of a primitive cycle, gives distinct synchronized terminal states: T is a bijection on a cycle, and a nonrepeating orbit has no equal states at different times. The remark "discard the single possible window ending at that output" is correct. On a segment x₀,…,x_N whose only possible repetition is x_N = x_k (k < N), two windows can share a terminal state only if their terminal times are {k, N}. Discarding the window that ends at N removes every such case.
- *Status:* **Checked.**

**TI-2 (line 13). V − M = O((H/m)(1+log(H/m))) for m < H, even with mergers.**
- *Kind:* consequence of §1.
- *Check:* V − M = Σ_fibers(f−1), which is at most the number of starts in nonsingleton fibers. That number is below (J+3)H/m (TI-9), and J ≤ log₂(H/m).
- *Status:* **Checked.**

**TI-3 (line 14). Nonmerging exponents.**
- *Statement:* With no mergers all labels are distinct for m ≫ H^{1/(1+p²)}, about H^{0.7153}. One mismatch requires m = O(H^{1/(1+p)}), about H^{0.6132}.
- *Kind:* consequence of §2 (TI-16).
- *Check:* 1/(1+p) = 0.6131471927… and 1/(1+p²) = 0.7152705632… (`constants.py`). The derivations are in TI-16. Explicit constants follow there: m < 4.5^{p/(1+p)}H^{1/(1+p)} in the one-mismatch case, and similarly in the multiple case, using H+1 ≤ 1.5H.
- *Status:* **Checked.**

**TI-4 (line 15). Bounded-window bounds.**
- *Statement:* If all states including outputs lie in [L,U] and W = U−L, then multiple mismatches need m^{3−p} < 4W^{2−p} and m² ≤ ℓW(2U+1)/(2L+1), and a single mismatch needs m²2^{ℓ−1} ≤ W². For U = O(H) and U/L = O(1), m ≫ √(H log H) suffices.
- *Kind:* consequence of §3.
- *Check:* See TI-18 to TI-20. In the regime U = O(H), U/L = O(1):
  - the multiple case gives m² = O(H log H);
  - the single case gives m² ≤ 2W²/2^ℓ ≤ 2W²/H = O(H);
  - the bound m^{3−p} < 4W^{2−p} gives only m = O(H^{0.5779}), weaker than O(√(H log H)) and not needed.
  The starts are still taken in [1,H] (line 7), so a zero-mismatch collision is impossible (TI-7). Nonmerger is needed and is in force from line 45, though line 15 does not restate it.
- *Status:* **Checked.** The hypothesis is implicit.

**TI-5 (line 16). There is a finite modulus-sensitive test, and §4 gives a signed carry count.**
- *Kind:* pointer.
- *Check:* See TI-15 and TI-21 to TI-24.
- *Status:* **Checked.**

**TI-6 (line 18). The one-mismatch exponent is optimal for unrestricted positive pairs.**
- *Kind:* consequence of §5.
- *Check:* See TI-25 to TI-28.
- *Status:* **Checked.**

**TI-7 (lines 22–24). First mismatch and divisibility.**
- *Statement:* If x ≠ y share a trace, the first parity mismatch is at some t < ℓ, and m2^t | x−y with m2^t ≤ H−1.
- *Kind:* proved.
- *Check:*
  - Equal parity words of length n are equivalent to x ≡ y mod 2^n (the standard dyadic coding; Lean `parityWord_eq_iff`, `lift_bits`). Since |x−y| ≤ H−1 < 2^ℓ, all ℓ parities equal would force x = y.
  - Agreement of the first t bits gives 2^t | x−y.
  - Since m | x−y and m is odd, m2^t | x−y, and the difference is nonzero, so m2^t ≤ H−1.
- *Status:* **Checked.**

**TI-8 (line 26). Blindness at a mismatch, the case m ≥ H, and the fiber bound 2^b over blind positions 0..J.**
- *Kind:* proved.
- *Check:*
  - Orient x_t odd and y_t even. Then 2(x_{t+1}−y_{t+1}) = (2x_t+1) + (x_t−y_t), so m | 2x_t+1, and also m | 2y_t+1 = (2x_t+1) − 2(x_t−y_t). Blindness depends only on the residue x_t mod m, so it is a property of the trace.
  - If m ≥ H, then 0 < |x−y| < m, so the initial residues separate the starts.
  - For any start in the fiber, its first mismatch with another member is at t ≤ J and is blind. So the map from a start to its parity bits at the blind positions in 0..J is injective on the fiber. Also J ≤ ℓ−3, since (H−1)/m < H/5.
  - Lean `TraceRecovery.fiber_card` with d = J+1 proves exactly this. Its hypothesis x ≤ m2^{J+1} holds because m2^{J+1} > H−1.
- *Status:* **Checked.**

**TI-9 (line 28–30). Fewer than (J+3)H/m starts lie in nonsingleton fibers.**
- *Kind:* proved.
- *Check:*
  - With a fixed t-prefix, 2^t x_t = 3^s x + c.
  - The condition m | 2x_t+1 is equivalent to m | 2·3^s x + 2c + 2^t. This is one class mod m, because gcd(2·3^s, m) = 1. **This step uses 3 ∤ m.**
  - Combined with the class mod 2^t, it gives one class mod m2^t, which has at most ⌊(H−1)/(m2^t)⌋ + 1 members in [1,H].
  - Summing over 2^t prefixes and t ≤ J gives at most Σ_t (2^t + (H−1)/m) = 2^{J+1} − 1 + (J+1)(H−1)/m.
  - Since 2^J ≤ (H−1)/m, this is at most (J+3)(H−1)/m − 1 < (J+3)H/m.
  - Each member of a nonsingleton fiber is counted at its first mismatch with some partner (TI-8).
  - Brute force (`brute.py`, all H ≤ 700): the largest ratio (count)·m/((J+3)H) observed was 0.476.
- *Status:* **Checked.**

**TI-10 (line 32). The bound applies to every subset of starts, and a positive-density subset has M/V → 1 when m/log H → ∞.**
- *Kind:* proved.
- *Check:* Fibers of a subset are subsets of fibers of [1,H]. With V ≥ δH, (V−M)/V ≤ (log₂H + 3)/(δm) → 0. The remark about sparse orbits is a caveat, not a claim.
- *Status:* **Checked.**

**TI-11 (line 36). The coordinate z_i = 2x_i+1, the graph g(m), and g(m) as the exact shortest blind gap for unrestricted seeds.**
- *Kind:* proved.
- *Check:*
  - 2z_{i+1} = 3^{a_i}z_i + 1 in both branches. In the even branch 2(x+1) = z+1; in the odd branch 2(3x+2) = 3z+1.
  - The even edge z ↦ (z+1)/2 is a bijection of ℤ/m, so 0 returns to 0.
  - Lower bound: two blind times of an actual orbit trace a closed walk from 0 of length j−i.
  - Realizability: for a closed word w of length d, the CRT combination of x ≡ −1/2 (mod m) with the dyadic class of w (mod 2^d) has a positive representative. Its z-trajectory mod m follows w, so it is blind at times 0 and d.
  - Breadth-first search on m vertices and 2m edges takes O(m) operations.
- *Status:* **Checked.**

**TI-12 (lines 38–43). Gap carry and its consequences.**
- *Statement:* 2^d z_{i+d} = 3^S z_i + C with C = Σ_u 2^u 3^{Σ_{v=u+1}^{d−1} a_{i+v}}, m | C, 0 < C ≤ 3^d − 2^d, g(m) > log₃ m, fiber size ≤ 2^{1+⌊J/g⌋}, and M ≥ V/H^{o(1)}.
- *Kind:* proved.
- *Check:*
  - The recursion C_{d+1} = 3^{a_{i+d}}C_d + 2^d with C_1 = 1 unrolls to the stated sum (same as Lean `gapCarry`, `gap_carry_exact`).
  - Each exponent is at most d−1−u, so C ≤ Σ2^u 3^{d−1−u} = 3^d − 2^d (Lean `gapCarry_upper`).
  - Blindness at both ends gives m | C (Lean `blind_twice`), so m < 3^d.
  - Blind positions on one trajectory are at least g apart, so there are at most 1 + ⌊J/g⌋ of them in 0..J.
  - Then 2^{J/g} ≤ H^{ln 3/ln m} = H^{o(1)} as m → ∞.
- *Status:* **Checked.**

**TI-13 (lines 45–47). m2^{d−1} | x_{t+1} − y_{t+1} ≠ 0.**
- *Kind:* proved.
- *Check:* The d−1 bits at positions t+1..t+d−1 agree, which gives 2^{d−1} | difference. The trace gives m | difference, and nonmerger gives a nonzero difference. If there is no second mismatch, d−1 = ℓ−t−1 bits agree.
- *Status:* **Checked.**

**TI-14 (line 49). Height growth.**
- *Statement:* U_{j+1} = ⌊(3U_j+1)/2⌋ bounds the states, and U_j + 1 ≤ (3/2)^j(H+1).
- *Kind:* proved.
- *Check:* T(x) ≤ (3x+1)/2 ≤ (3U+1)/2 and T(x) is an integer. Also U_{j+1} + 1 ≤ 3(U_j+1)/2. Both checked in `brute.py`.
- *Status:* **Checked.**

**TI-15 (lines 49–54). The two-alternative criterion.**
- *Statement:* Some t ≤ J satisfies m2^{ℓ−t−1} ≤ U_{t+1}−1, or else t+g < ℓ and m2^{g−1} ≤ U_{t+1}−1. Failure of both for every t certifies that no nonmerging collision occurs, and a lower bound for g may be substituted.
- *Kind:* proved.
- *Check:*
  - Both states at time t+1 lie in [1, U_{t+1}], so 0 < |difference| ≤ U_{t+1} − 1.
  - If there is a second mismatch at t+d < ℓ, both mismatch positions are blind (the residues at t+d and t+d+1 ≤ ℓ agree), so d ≥ g.
  - "Singleton traces" here means no two starts with distinct terminal outputs share a trace.
  - Verified on every pair in `brute.py`.
- *Status:* **Checked.**

**TI-16 (lines 56–58). The two exponent inequalities.**
- *Statement:* One mismatch gives m2^ℓ < 3^{t+1}(H+1) ≤ 3(H+1)(H/m)^{1/p}. Two or more give m^{1+p} < 3(H+1)(H/m)^r with r = log₂(3/2) = 1/p − 1.
- *Kind:* proved.
- *Check:*
  - From TI-14, m2^{ℓ−t−1} < (3/2)^{t+1}(H+1).
  - 3^t = (2^t)^{1/p} < (H/m)^{1/p}.
  - In the multiple case 2^d > m^p because d > log₃ m, so m^{1+p}/2 < m2^{d−1} < (3/2)^{t+1}(H+1), and (3/2)^t < (H/m)^r.
  - Solving gives exponents 1/(1+p) and (1/p)/(p+1/p) = 1/(1+p²).
  - r = 0.5849625007… = 1/p − 1 (`constants.py`).
  - All three inequalities were asserted on every nonmerging pair in `brute.py`.
- *Status:* **Checked.**

**TI-17 (line 60). Merger family.**
- *Statement:* x = (m−1)/2 and y = (3m−1)/2 with m ≡ 3 (mod 4) merge in one step and differ by m.
- *Kind:* example.
- *Check:* x is odd and y is even, and T(x) = T(y) = (3m−1)/4. Checked for all m < 2000 in `sharp.py`. Since y ≤ H forces only m ≤ (2H+1)/3, this rules out a uniform sublinear threshold when mergers are allowed.
- *Status:* **Checked.**

**TI-18 (lines 64–67). Bounded trajectories: single mismatch and the difference identity.**
- *Statement:* m²2^{ℓ−1} ≤ W² in the single case. In the multiple case, x_{t+1}−y_{t+1} = m2^{d−1}b and x_{t+d}−y_{t+d} = m3^s b.
- *Kind:* proved.
- *Check:* The two divisibilities m2^t | x−y and m2^{ℓ−t−1} | x_{t+1} − y_{t+1} have nonzero sides of size at most W. Along d−1 agreeing bits each even step halves the difference and each odd step multiplies it by 3/2. Here b need not be odd, which is harmless.
- *Status:* **Checked.**

**TI-19 (lines 69–72). Maximal carry and the m^{3−p} bound.**
- *Statement:* C is maximal when the interior ones come last. Then m ≤ C ≤ 2^{d−s+1}3^s − 3^s − 2^d < 4·2^{d−1}(3/2)^s ≤ 4(W/m)^{2−p}.
- *Kind:* proved.
- *Check:*
  - The suffix exponent of term u counts interior ones after u, so it is at most min(s, d−1−u), and all of these bounds are attained together.
  - Summing gives 3^s(2^{d−s}−1) + (2^{d−s}3^s − 2^d), which is the stated value.
  - (3/2)^s = (3^s)^{1−p} ≤ (W/m)^{1−p}.
  - Asserted exactly in `brute.py`.
- *Status:* **Checked.**

**TI-20 (line 74). Floor-sensitive bound.**
- *Statement:* 2m(2L+1) ≤ d2^d(2U+1), hence m² ≤ dW(2U+1)/(2L+1).
- *Kind:* cites Lean.
- *Check:*
  - Re-derived by hand. Let c_d be the carry from t. With b = 3^{a}, 2c_{d+1}L′ = b·2c_dL′ + 2^{d+1}L′ ≤ b·d2^d z_d + 2^{d+1}z_{d+1} ≤ (d+1)2^{d+1}z_{d+1}. This uses bz_d ≤ 2z_{d+1} and L′ ≤ z_{d+1}, where L′ = 2L+1 is a lower bound for z at times t+1..t+d. With m ≤ c_d this gives 2mL′ ≤ d2^d z_{t+d} ≤ d2^d(2U+1).
  - This is Lean `ShellCrossing.common_gap` with L := 2L+1. It is not `ambiguous_spacing`: that theorem displays the same inequality but assumes the shell-crossing predicate `ambiguous`.
  - Combining with 2^d ≤ 2W/m and d ≤ ℓ gives the stated bound.
  - The remarks "only the multiple case needs intervening bounds" and "keep m2^t < H" are correct.
  - Both inequalities were asserted on every pair in `brute.py`.
- *Status:* **Checked.**

**TI-21 (lines 78–80). Exact equation A(3x−y) + 2c + 2^t = m2^{t+d}b.**
- *Kind:* proved.
- *Check:* 2^{t+1}(x_{t+1} − y_{t+1}) = 2^t(3x_t + 1 − y_t) = 3(3^s x + c) + 2^t − (3^s y + c). Asserted in `brute.py`.
- *Status:* **Checked.**

**TI-22 (line 82). Carry residue, carry range and uniqueness of the starts.**
- *Statement:* c is fixed mod 3^s, 0 ≤ c ≤ 2^{t−s}3^s − 2^t, so at most 2^{t−s} values of c remain, and (c,k) determine (x,y).
- *Kind:* proved.
- *Check:*
  - 2c is determined mod 3^s by the equation.
  - c = Σ 2^{j_i}3^{s−1−i} with j_i ≤ t−s+i, giving the maximum 2^{t−s}(3^s − 2^s).
  - An interval of length below 2^{t−s}·3^s contains at most 2^{t−s} terms of one class mod 3^s.
  - x = ((3x−y) + (y−x))/2.
- *Status:* **Checked.**

**TI-23 (lines 84–89). Ranges of k and b and the pair count.**
- *Statement:* |k| ≤ K_t, |b| ≤ B_{tsd}, and the count is at most Σ 4K_tB_{tsd}2^{t−s} over t ≤ J, d ∈ D_t and s ≤ t.
- *Kind:* proved.
- *Check:* |3x−y| < 3H. Also 2c + 2^t < 2^{t−s+1}3^s ≤ 2·3^s·2^t < 3^s H, since 2^{t+1} < 2H/m ≤ H. The note lists these ingredients without the last comparison. So |m2^{t+d}b| < 4H3^s. The map from a pair to (t,s,d,b,c,k) is injective because the orientation is unique. The ranges were asserted per pair in `brute.py`, and the repository checker also reconstructs (x,y).
- *Status:* **Checked.**

**TI-24 (lines 89–94). Simplified O-bound.**
- *Statement:* The count is O(H²m^{−2}((3/2)^J/2^ℓ + 2^{−g})), an extra factor (3/4)^{t₀} is available, a fiber of size f costs at least f−1 pairs, and the result can be combined with §1.
- *Kind:* proved.
- *Check:*
  - Each summand is at most 16H²m^{−2}2^{−t−d}(3/2)^s.
  - Σ_{s≤t}(3/2)^s = 3(3/2)^t − 2.
  - The term d = ℓ−t gives 48H²m^{−2}(3/2)^t/2^ℓ, and Σ_{t≤J}(3/2)^t < 3(3/2)^J.
  - The terms d ≥ g give Σ_d 2^{−d} ≤ 2^{1−g} and Σ_t(3/4)^t ≤ 4, or 4(3/4)^{t₀} from t₀ on.
  - A fiber has f(f−1)/2 ≥ f−1 pairs.
- *Status:* **Checked.**

**TI-25 (lines 98–102). Choice of d and m.**
- *Statement:* For d = ⌈log₂ q⌉+4 or +5 there is an odd m ∈ [q/2, 2q) with mD ≡ −1 (mod q), automatically coprime to six.
- *Kind:* proved.
- *Check:*
  - q is odd, so exactly one of r and r+q is odd.
  - If m₀ < q/2, then 2·(m₀+q)/2 ≡ m₀, and (m₀+q)/2 ∈ (q/2, 3q/4). Adding q gives a value in (3q/2, 7q/4).
  - mD ≡ −1 (mod 3^t) forces 3 ∤ m, and m ≥ 5 at t = 2.
  - Rebuilt literally from the note's rule for 2 ≤ t ≤ 400 in `sharp.py`. The repository checker computes −(2D)^{−1} mod q directly, which is the same value.
- *Status:* **Checked.**

**TI-26 (lines 104–108). The numbers u, j, A, B.**
- *Statement:* u is odd, j ∈ {1,3} exists, A is even, B is odd, and 0 < B < A ≤ D.
- *Kind:* proved.
- *Check:*
  - 1 + mD is odd.
  - u − m and u − 3m differ by 2m ≡ 2 (mod 4), so exactly one is divisible by 4.
  - B = A − jm.
  - D ≥ 16q gives u > mD/q ≥ 16m > 9m ≥ 3jm, so B > 0.
  - A < u/2 = (1+mD)/(2q) ≤ D − (D−1)/(2q) < D, using m ≤ 2q−1.
- *Status:* **Checked.**

**TI-27 (lines 108–112). The trajectories of x = 2^tA − 1 and y = 2^tB − 1.**
- *Statement:* Both start with t odd bits, the differences are 3^i2^{t−i}jm, x_t is odd and y_t even, x_{t+1} − y_{t+1} = m2^{d−1}, and the traces coincide with exactly one mismatch.
- *Kind:* proved.
- *Check:*
  - T(2^k a − 1) = 3·2^{k−1}a − 1, so x_t = qA − 1, which is odd, and y_t = qB − 1, which is even.
  - x_{t+1} − y_{t+1} = (q(3A−B) − 1)/2 with 3A − B = u, so the difference is mD/2.
  - H = 2^{t+d}, so ℓ = t+d exactly.
  - m ≍ q, and H = 2^tD ∈ [16·q^{1+p}, 64·q^{1+p}).
  - Iterated directly for every t ≤ 400 (`sharp.py`).
  - The first witness is H = 1024, m = 11, x = 559, y = 427, with j = 3, A = 140, B = 107. The outputs are 3590 and 917, and the common trace is (9,3,5,8,7,9,3,7,0,6,4).
- *Status:* **Checked.**

**TI-28a (line 114, first three sentences). Consequences and scope of §5.**
- *Statement:* No threshold O(H^α) with α < 1/(1+p) exists. The construction allows independent seeds and composite moduli, and the note lists what it does not assert.
- *Kind:* consequence and scope.
- *Check:* This follows from TI-25 to TI-27.
- *Status:* **Checked.**

**TI-28b (line 114, last sentence). The companion proves the matching uniform upper bound for all nonmerging cases.**
- *Kind:* cites `Sharp-trace-exponent.md`.
- *Check:* I read only its §1 statement. It claims exponents 1/(3p) ≈ 0.5283 for exactly two disagreements and 2/(2+3p) ≈ 0.5138 for three or more, via the Subspace Theorem, which I recomputed. This note itself proves only 0.7153 for multiple mismatches.
- *Status:* **Conditional** on `Sharp-trace-exponent.md` (not audited).

**TI-29 (line 118). Checker counts.**
- *Kind:* computation.
- *Check:* I ran `python3 experiments/trace_injectivity.py`. It reproduced every count:
  - 556 cases, 501,632 rows and 7,595 nonsingleton rows;
  - pairs: 2,912 merged, 631 single and 1,862 multiple, total 5,405;
  - 406 certificates, 83 of them from breadth-first search;
  - 511 witnesses, the first being (10, 11, 559, 427).
  The checker covers only H a power of two and m < 400. My `brute.py` extends the same per-pair assertions to every H ≤ 700, including non-powers of two, and found no failure. These are finite checks only.
- *Status:* **Checked** (as a computation).

**TI-30 (line 120). Example and scope.**
- *Statement:* 127 and 27 have the same eight-state trace mod 25 at H = 128, remain unmerged, and have their only mismatch at position 2. The finite bounds do not rule out escape or cycles.
- *Kind:* example and scope.
- *Check:* `sharp.py` confirms this; the outputs are 2186 and 161. Also 25 > √128.
- *Status:* **Checked.**

**TI-31 (line 3). The note needs no prime distribution and applies to composite moduli.**
- *Kind:* scope assertion.
- *Check:* True of the proofs above. Only gcd(m,6) = 1 is used, and only in TI-9 and TI-25 is the factor 3 relevant.
- *Status:* **Checked.**

**TI-32 (line 18, second sentence; line 32, last sentence). Remarks that heights concern states, and that sparse orbits may escape the regime.**
- *Kind:* caveats.
- *Status:* **Checked** (no mathematical content to dispute).

### Lean and manuscript correspondence for Trace-injectivity

- **`TraceRecovery.fiber_card`** proves the fiber bound of TI-8 with d = J+1. It is slightly more general: it needs only m odd (`m%2 = 1`), so multiples of 3 are allowed, and blindness is measured on an arbitrary reference integer z with the same trace. It does not contain:
  - the count (J+3)H/m (TI-9), which also needs 3 ∤ m;
  - the graph g(m);
  - the inequalities of §2–§4;
  - the §5 construction.
- **`GapCarry`** formalizes the exact gap carry (`gap_carry_exact`, `gap_carry_between`, with the odd count including the initial bit, as S in the note), the bounds 2^d − 1 ≤ C ≤ 3^d − 2^d, and M ≤ 3^d − 2^d for a modulus blind twice (`blind_twice`, `blind_twice_coprime`). The refined bound C ≤ 2^{d−s+1}3^s − 3^s − 2^d with s the interior count (TI-19) is **not** in Lean.
- **`ShellCrossing.common_gap` / `gap_carry`** give the floor-sensitive inequality of TI-20 after instantiating the lower bound with 2L+1. As noted, the citation is to the file, and the matching theorem is `common_gap`, not `ambiguous_spacing`.
- **`PrimeCuts.hidden`** is the blindness-at-mismatch step, with no hypothesis on m.
- **`TraceRatio.lean`** (`ratio_step`, `ratio_path`, `modulus_at_anchor`) is not used by either note.
- **Manuscript `thm:blindtrace`** (lines 2870–2877) assumes M odd and Q odd. It states that **exactly** 2^{b_M} parity words are compatible, with b_M counted over **all n input positions**, each word from one class mod M2^n. Lean has these as `compatible_card`, `compatible_class_unique`, `sameTrace_of_class` and `fiber_card_eq`.
  - The note's §1 is an **upper bound** on **integers in [1,H]**, with blind positions counted only up to J ≤ ℓ−3. In the height box this is stronger than what `thm:blindtrace` gives directly.
  - The note needs gcd(m,6) = 1 for its counting step, whereas `thm:blindtrace` needs only odd M.
  - The third sentence of `thm:blindtrace` (resolution by a second prime) is not used by the notes.
- **Manuscript `thm:sharp_trace`** (lines 4569–4664) has the same hypotheses as the note: positive starts at most H ≥ 2, m ≥ 5 coprime to six, agreement through ℓ, and x_ℓ ≠ y_ℓ. It differs in three ways:
  - Its conclusion m = O(H^{1/(1+p)}) for **all** nonmerging pairs is **stronger** than what Trace-injectivity proves. The note proves 1/(1+p) only for one mismatch and 1/(1+p²) for several. The manuscript's multiple-disagreement exponents 1/(3p) and 2/(2+3p) come from the Subspace Theorem ([evertse, Theorem 4]), which this note does not contain.
  - Its lower-bound paragraph is the note's §5 with A′ and B′. It asserts 0 < B′ < A′ ≤ D, the parities and coprimality without the justification the note gives (u > 16m from D ≥ 16q, and m < 2q). The facts are true (TI-25, TI-26).
  - The quoted example "559, 427 agree modulo 11 through ten steps with different outputs 3590, 917" is correct.

---

## Note 2: `research/Multi-conflict.md`

Conventions: the same map; p = log₃ 2; c = 1 − p = 0.3690702464…; m is positive and odd, and **multiples of 3 are allowed**; z_j = 2x_j + 1; time j is blind when m | z_j. I checked that no step of §1–§4 uses 3 ∤ m.

**MC-1 (line 3, line 30 last sentence). The finite lemmas are in TraceRecovery.lean, verified in CI at commit 14aaa5d.**
- *Kind:* provenance.
- *Check:* The commit is not in the local clone (`git cat-file` fails), and I cannot open the CI page. The current `TraceRecovery.lean` contains `first_conflict` and `fiber_card` with no `sorry`, and its imported lemmas `PrimeCuts.hidden` and `PairedWindows.lift_bits` have no `sorry` either. I did not build them.
- *Status:* **Not checked** (build and CI claim).

**MC-2 (line 7). Setup and blindness definition.**
- *Check:* Consistent with Lean `scalarOrbit 1` and `PrimeCuts.gap 1`.
- *Status:* **Checked.**

**MC-3 (lines 9–14). One-path bound (1) and the count of blind times.**
- *Statement:* For fixed g ≥ 1, C and ε, if g+1 blind times span T ≤ C log₂ H steps with first and last states ≤ H, then m^{g+1} ≪ H^{1+ε}2^{cT}. Hence at most ⌊(1+cC)/α⌋ blind times at states ≤ H occur when m ≥ H^α.
- *Kind:* proved from (5).
- *Check:* See MC-15 to MC-19.
- *Repair:* the corollary "one more position than the bound" needs g ≥ 1. When ⌊(1+cC)/α⌋ = 0 we have α > 1+cC ≥ 1, so m ≥ H^α > 2H+1 ≥ z for large H, and no state ≤ H is blind. The statement is therefore correct.
- *Status:* **Conditional** on Evertse (5), with that edge-case repair.

**MC-4 (lines 15–19). Two-path thresholds.**
- *Statement:* α_g = (1+gc)/(1+g(1+c)), decreasing to c/(1+c) = 0.26957728969…, gives trace injectivity in (g+1)d steps.
- *Kind:* proved from (1).
- *Check:* The derivation is in MC-20. α_g is decreasing because the numerator of its g-derivative is −1. c/(1+c) = 0.2695772896908… (`constants.py`).
- *Status:* **Conditional** on (5). Constants **Checked**.

**MC-5 (line 19). For m ≥ H the initial residue separates starts in [1,H].**
- *Check:* 0 < |x−y| < H ≤ m.
- *Status:* **Checked.**

**MC-6a (line 20, first three sentences). Primitive cycles.**
- *Statement:* Two phases of a primitive cycle with maximum H never merge and satisfy all caps, and for α > 0.26957728970 the trace distinguishes all phases for large H.
- *Kind:* consequence.
- *Check:* T is a bijection on the cycle, so distinct phases stay distinct, and every state is ≤ H. The two-path result is uniform over pairs, so it applies to all phases at once. The numeric threshold exceeds c/(1+c) by 9.2·10⁻¹².
- *Status:* **Conditional** on (5).

**MC-6b (line 20, last two sentences). Application to the three-observation tensor.**
- *Kind:* cites `Arithmetic-tensor-observations.md`.
- *Status:* **Not checked** (that note was not audited).

**MC-7 (line 22). Two-path recovery at every fixed positive exponent without later caps, from `Sharp-trace-exponent.md` §5.**
- *Kind:* citation.
- *Status:* **Not checked.** I read only line 109 of that note, which sketches this claim via `Agreement-budget.md`.

**MC-8 (line 24). Scope: no forcing of repeated traces, no exclusion of cycles or escape, no optimality claim.**
- *Status:* **Checked** (correct description).

**MC-9 (line 28). First disagreement.**
- *Statement:* For distinct x, y ∈ [1, m2^d] with x − y = m2^k u and u odd, k < d, the first parity disagreement is exactly at k, and agreement through d forces m | 2x_k+1 and m | 2y_k+1.
- *Kind:* proved.
- *Check:*
  - |x−y| < m2^d.
  - Equal parities send the difference to (x−y)/2 or 3(x−y)/2, which lowers the 2-adic valuation by one and keeps the odd cofactor odd.
  - The blindness step is as in TI-8, with no hypothesis on m beyond oddness.
  - This is exactly Lean `TraceRecovery.first_conflict`. Lean needs `m%2 = 1`, which also admits negative odd m, where the hypotheses are vacuous. Lean concludes the agreement before k, the disagreement at k, x − y = m2^k t with t odd, and blindness on both paths.
- *Status:* **Checked.**

**MC-10 (line 30). Compatible starts inject into subsets of blind positions before d, and later observations cannot increase the count.**
- *Kind:* proved.
- *Check:* The injection records the parities at blind positions, as in TI-8. This is exactly Lean `fiber_card`, whose `oddAt` records "where the unseen parity is one". The cap is needed only on the starts, as stated.
- *Status:* **Checked.**

**MC-11 (line 32). Every d-step subwindow contains a blind disagreement, and restarting gives g+1 disagreements in (g+1)d steps with gaps ≤ d.**
- *Kind:* proved.
- *Check:*
  - Apply MC-9 to the shifted starts x_τ ≠ y_τ, which are distinct by determinism and the distinct outputs. They lie in [1,H] ⊆ [1, m2^d] because m2^d ≥ H.
  - The restart point τ_j ≤ jd, so the window needed ends at τ_g + d ≤ (g+1)d, which is within the trace.
  - The caps are needed at the shifted starts, as stated.
  - Lean does not contain this shifted version. It follows from `first_conflict` applied to `O x τ` and `O y τ` together with orbit composition.
  - Brute-force tested in `mc_brute.py` for all H < 260, all odd 3 ≤ m < H and g = 1, 2, and also by the repository checker ("forced_windows").
- *Status:* **Checked.**

**MC-12 (lines 34–39). Equation (2) for consecutive disagreements, and 2^{t−1}, 3^s < B = H/m.**
- *Kind:* proved.
- *Check:* v₂(x_{i+1} − y_{i+1}) = t−1 exactly, by MC-9 applied from i+1. Then m divides the difference, the quotient u is odd, and t−1 agreeing steps multiply it by 3^s/2^{t−1}. For t = 1, s = 0. With capped states, |difference| ≤ H−1. Asserted in `mc_brute.py`.
- *Status:* **Checked.**

**MC-13 (lines 43–55). Equations (3) and (4).**
- *Statement:* 2^t y′ = 3^A y + r with mr = C_{ij}, and C_{ij} ≤ 2^{t−s+1}3^s − 3^s − 2^t < 2^{t+1}3^{cs}, attained when the interior ones come last.
- *Kind:* proved.
- *Check:*
  - This is the identity of TI-12 with A = s + a_i, divided by m.
  - y and y′ are odd because z is odd and m is odd.
  - r is a positive integer because C > 0 and m | C.
  - The bound is as in TI-19, and 2^{t+1}(3/2)^s = 2^{t+1}3^{cs}.
  - Asserted exactly in `mc_brute.py` on over 10⁶ chains, with m including 3, 9, 15, 27.
- *Status:* **Checked.**

**MC-14 (lines 57–61). m < 4B^{1+c}, i.e. m^{2+c} < 4H^{1+c}, as an effective test in 2d steps, with exponent (1+c)/(2+c) = 0.57789347888… = α₁.**
- *Kind:* proved.
- *Check:*
  - m ≤ C < 4·2^{t−1}(3^s)^c < 4B·B^c.
  - Two consecutive disagreements exist within 2d steps by MC-11 with g = 1.
  - (1+c)/(2+c) = 0.5778934788837…, which is also (2−p)/(3−p). This is the same inequality as Trace-injectivity's m^{3−p} < 4W^{2−p} with W replaced by H.
  - Asserted on all consecutive gaps in `mc_brute.py`, with smallest log-margin 1.45.
- *Status:* **Checked.**

**MC-15 (lines 65–72). External input (5).**
- *Statement:* Evertse 1984, Theorem 2, inequality (14), with K = ℚ, S = {∞,2,3} and place subset {2}: for positive integers v₀,…,v_g with v₀ odd, (∏v_i|v_i|₂|v_i|₃)·|Σv_i|₂ ≫_{g,η} (max v_i)^{−η}.
- *Kind:* quoted from a published source.
- *Check:*
  - I could not consult the paper.
  - What I checked: if the inequality holds for vectors with gcd 1, it holds for vectors with odd gcd G. Write v = Gw with G odd. Then the left side is multiplied by (G|G|₃)^{g+1} ≥ 1, and max v ≥ max w makes the right side smaller. A factor 2 in the gcd would break the inequality, and v₀ odd excludes it.
  - Positivity excludes vanishing subsums.
  - As noted in the Summary, (5) follows from the version with all of S on the sum, which is the form I recall.
  - The remark that the v_i need not be units is consistent with that form.
  - My recollection of the exact statement, the page and the inequality number was **not checked**.
- *Status:* **Conditional** (external theorem).

**MC-16 (lines 74–81). Telescoping identity.**
- *Statement:* v₀ = 3^{P_g}y₀, v_{j+1} = 2^{D_j}3^{P_g − P_{j+1}}r_j, and Σv_i = 2^T y_g.
- *Kind:* proved.
- *Check:* By induction, 2^{D_{j+1}}y_{j+1} = 3^{P_{j+1}}y₀ + Σ_{i≤j}2^{D_i}3^{P_{j+1}−P_{i+1}}r_i. v₀ is odd and every v is positive. Asserted exactly on over 10⁶ chains (`mc_brute.py`) and by the repository checker.
- *Status:* **Checked.**

**MC-17 (lines 82–86). The left side of (5) is at most y₀∏r_j/2^{t_j} ≤ y₀(2/m)^g 3^{cΣs_j}.**
- *Kind:* proved.
- *Check:* Removing the 2- and 3-parts gives at most y₀∏r_j. Also |2^T y_g|₂ = 2^{−T} because y_g is odd. Then (4) applies. Asserted with exact rationals and logarithms in `mc_brute.py`.
- *Status:* **Checked.**

**MC-18 (lines 87–91). Endpoint telescope.**
- *Statement:* 3^{Σs}y₀ ≤ 2^T y_g and y₀3^{cΣs} ≤ 2^{cT}y₀^{1−c}y_g^c ≤ 2^{cT}(2H+1)/m.
- *Kind:* proved.
- *Check:* Positivity of the summands gives the first inequality. The second is y₀^{1−c}(y₀3^{Σs})^c, and y ≤ (2H+1)/m at states ≤ H.
- *Status:* **Checked.**

**MC-19 (line 92). Assembly of (1).**
- *Statement:* max v ≤ 3H^{C+1}, η = ε/(C+1), uniformity in m, seed and positions, no practical onset, and the count of blind positions.
- *Kind:* proved from (5).
- *Check:*
  - y_g ≤ 2H+1 ≤ 3H and 2^T ≤ H^C.
  - Combining gives m^{g+1} ≤ K·2^g(2H+1)2^{cT}(3H^{C+1})^η ≪ H^{1+ε}2^{cT}.
  - The constants depend on g, C and ε only, because S is fixed.
  - The count statement needs the same g = 0 repair as MC-3.
- *Status:* **Conditional** on (5). The arithmetic is checked.

**MC-20 (lines 94–98). Two-path assembly.**
- *Statement:* T ≤ gd, 2^d < 2H/m, T ≤ 2g log₂H, and m^{1+g(1+c)} ≪ H^{1+gc+ε}. The choice of ε is given, and g = 2, 3, 5, 10 give 0.464975, 0.412596, 0.362680, 0.319298.
- *Kind:* proved from (1).
- *Check:*
  - d < log₂(H/m) + 1 ≤ 2log₂H for H ≥ 2.
  - The first and last disagreement states are capped inputs, and they are blind on the x path.
  - 2^{cT} < (2H/m)^{cg}.
  - True values: 0.46497463…, 0.41259522…, 0.36267990…, 0.31929736…. All four printed values are upper bounds, within 10⁻⁶.
- *Status:* **Conditional** on (5). Arithmetic and numbers **Checked**.

**MC-21 (lines 102–105). Carry ratio and (6).**
- *Statement:* r_j/2^{t_j} ≤ t_jR/(2m) from the floor-sensitive inequality, and hence (6): m^{g+1} ≪ H^{1+ε}R^g.
- *Kind:* proved from (5).
- *Check:*
  - The ratio bound is `ShellCrossing.gap_carry`: 2C·L ≤ t2^t z_j with L = min z on (i, j]. Then C/2^t ≤ tz_j/(2L) ≤ tR/2. I re-derived it by hand as in TI-20 and asserted it on over 10⁶ chains.
  - Substituting gives m^{g+1} ≪ (2H+1)(C log₂H)^g R^g (3H^{C+1})^η. The logarithm powers are absorbed into H^ε.
  - Endpoint states ≤ H are needed "as in (1)".
- *Status:* **Conditional** on (5). The ratio bound is **Checked**.

**MC-22 (line 107). Consequences of (6).**
- *Statement:* With R ≤ H^δ and m ≥ H^α, α > δ ≥ 0, a fixed g with (g+1)α > 1 + gδ rules out g+1 blind positions. On one shell any fixed positive exponent works. With ratio ≤ 3, m ≥ H^{1/10} and 11d steps suffice.
- *Kind:* proved from (6).
- *Check:*
  - α + g(α−δ) → ∞, so such a g exists.
  - On a shell [h, 3h) the z-ratio is below 3.
  - For two capped nonmerging paths, MC-11 supplies g+1 blind disagreements in (g+1)d steps with T ≤ 2g log₂H.
  - With g = 10: 11/10 > 1.
- *Status:* **Conditional** on (5).

**MC-23 (line 109). On a single shell, at most ⌊1/α⌋ blind positions in a window of length C log₂H for large H, and the §1 fiber bound survives mergers.**
- *Kind:* proved from (6).
- *Check:* g+1 = ⌊1/α⌋+1 > 1/α. The g = 0 case (α > 1) needs the same repair as MC-3. The final sentence is MC-10.
- *Status:* **Conditional** on (5), with the edge-case repair.

**MC-24 (line 113). Checker counts.**
- *Kind:* computation.
- *Check:* I ran `python3 experiments/multi_conflict.py`. It reproduced every count: 258,785 chains (max_g = 24), 42,008 forced windows, 122,226 paired gaps, 26,280 middle congruences, 234,216 nonmerged comparisons with conflicts and 6,658 merged. The checker tests only the identities. It uses the per-pair maximum as its cap H and cannot test (5).
- *Status:* **Checked** (as a computation).

**MC-25 (line 115). Interior congruence r ≡ 3^{s+s₀+1}u₀ (mod 2^t).**
- *Kind:* proved.
- *Check:*
  - μ − ν = 2(x_j − y_j)/m = 2·3^{s₀}u₀.
  - 3μ − ν = (3z^x − z^y)/m = 4(x_{j+1} − y_{j+1})/m = 2^{t+1}u.
  - So μ = 2^t u − 3^{s₀}u₀.
  - With A = s+1 on the odd path, r = 2^t y′ − 3^{s+1}μ ≡ 3^{s+s₀+1}u₀ (mod 2^t).
  - r is the same on both paths because the first bit is absent from the carry.
- *Status:* **Checked.**

**MC-26 (line 117). Merging examples.**
- *Statement:* 1 and 4 merge and are congruent mod 3. In general x odd and 3x+1 merge after one step, with difference 2x+1 = m.
- *Kind:* example.
- *Check:* T(x) = T(3x+1) = (3x+1)/2, checked in `sharp.py` for x < 10⁴. In this note m may be a multiple of 3; in Trace-injectivity the analogous family (TI-17) is coprime to six.
- *Status:* **Checked.**

### Lean and manuscript correspondence for Multi-conflict

- **`first_conflict`** has the same content as line 28 (MC-9). Its hypotheses are m odd, starts in (0, m2^d], residues equal through d, and x ≠ y. It is marginally more general, since it does not require m > 0.
- **`fiber_card`** has the same content as line 30 (MC-10).
- Lean does not contain:
  - the shifted-window restart (MC-11);
  - equation (2);
  - the refined carry bound (4);
  - the telescoping (MC-16);
  - anything in §3–§4.
- `GapCarry.gap_carry_between` gives (3) with A = the odd count on [i, j), as in the note, but only the coarse bound C ≤ 3^t − 2^t. `ShellCrossing.gap_carry` gives the inequality behind §4.
- The manuscript's `thm:blindtrace` and eq. (`gapcarry`) relate as described under Trace-injectivity. Multi-conflict's §1 bound counts blind positions only before d = ⌈log₂(H/m)⌉ and allows multiples of 3, matching `fiber_card`.
- The manuscript's `thm:sharp_trace` uses a different Subspace-Theorem argument (Evertse, Theorem 4, in dimensions 3 and 2) for complete traces of length ℓ, with no later caps. Multi-conflict instead uses Theorem 2 in dimension g+1, with caps on all inputs and longer traces of length (g+1)d. The two sets of hypotheses differ, and neither result implies the other as stated.

---

## Dependencies and consumers

**Dependencies.**

- *Trace-injectivity:*
  - `ShellCrossing.lean`: statement and proof read, and the needed inequality re-derived;
  - `Sharp-trace-exponent.md`: only §1 and line 109 read; used only for the remark in line 114;
  - `Arithmetic-tensor-observations.md`: only line 15 read; used only for the comparison in line 3.
- *Multi-conflict:*
  - `TraceRecovery.lean` and `ShellCrossing.lean` (read);
  - Evertse 1984, Theorem 2 (external, not consulted);
  - `Arithmetic-tensor-observations.md` (not audited; line 20 only);
  - `Sharp-trace-exponent.md` §5 (not audited; line 22 only).
- Neither note uses the other.

**Consumers**, from a text search of `research/*.md`:

- `Trace-injectivity.md` is cited by:
  - `Sharp-trace-exponent.md` (lines 3 and 32), for the elementary bounds and the §5 construction, both Checked here;
  - `STATUS.md` (line 578);
  - `FORMALIZATION.md` (line 1230, marked "not independently audited");
  - `INVENTORY.md`.
- `Multi-conflict.md` is cited by:
  - `Sparse-sampled-traces.md` (line 3), which strengthens it and uses the same Evertse input;
  - `Sharp-trace-exponent.md` (line 109), for the one-path estimate, which is Conditional here;
  - `STATUS.md` (line 578);
  - `FORMALIZATION.md` (line 1159);
  - `INVENTORY.md`.
- The manuscript does not cite either note by file name. Its `thm:sharp_trace` reproduces the §5 construction and the 559/427 example.

## Comparison with the triage

I read the triage entries only after the audit above was written: `notes-uncited-6.md` for Trace-injectivity (line 923 ff.) and `notes-uncited-5.md` for Multi-conflict (line 379 ff.).

**Agreements.**
- Both triage entries find no red flags. I also find no Gap or False.
- Both identify the Lean coverage as `first_conflict` and `fiber_card` (the §1 fiber bound). Both say that the (J+3)H/m count, the exponents, §3–§4 and the sharpness family are not in Lean. I agree.
- The triage marks Multi-conflict §3–§4 Conditional on Evertse 1984, Theorem 2, as I do.
- The triage notes that the uniform upper bound of `thm:sharp_trace` comes from `Sharp-trace-exponent.md`, not from Trace-injectivity. I agree: Trace-injectivity proves only H^{1/(1+p²)} for several mismatches.
- The reproduced checker counts agree.

**Differences.**
- The triage left the exponent claims of Trace-injectivity "not checked in detail" and called the (2)–(4) chain of Multi-conflict "re-derived by hand". This audit upgrades all the elementary claims of both notes to Checked, by full re-derivation and brute force over all heights up to 700.
- The triage mentions 127/27 mismatches "at positions 2 and 7". Position 7 is the parity of the final observed state, outside the seven decisions, so it is consistent with the note's "only mismatch at position two". I agree with the triage's own resolution.
- The triage did not mention the three small points recorded here:
  - the g = 0 edge case in the blind-count corollaries (MC-3, MC-19, MC-23);
  - the implicit nonmerger hypothesis in Trace-injectivity line 15;
  - which `ShellCrossing` theorem actually applies (`common_gap` / `gap_carry`, not `ambiguous_spacing`).
- The triage did not discuss the gcd normalization in (5). I add the argument that an odd gcd is harmless, so "v₀ odd" suffices once the coprime form of Evertse's theorem is granted.
- The triage did not mention that the manuscript's sharpness paragraph omits the justification of 0 < B′ < A′ ≤ D. The facts hold.

## Scripts and checkers

All scripts are in `research/audit/scripts/notes-audit-5/` and use the Python 3 standard library plus mpmath.

- `constants.py`: recomputes p, c, 1/(1+p), 1/(1+p²), r, (1+c)/(2+c), α_g for g = 1, 2, 3, 5, 10, c/(1+c), 1/(3p) and 2/(2+3p) at 60 digits, and checks every rounding claim.
- `sharp.py`: rebuilds the §5 sharpness construction from the note's literal rule for 2 ≤ t ≤ 400 and iterates every witness. It also checks the examples 127/27 mod 25 and 559/427 mod 11, and both merger families.
- `brute.py`: for every 2 ≤ H ≤ 700 and every 5 ≤ m < H coprime to six, enumerates all trace fibers and asserts every finite inequality of Trace-injectivity §1–§4 on every colliding pair: 228,587 pairs (149,624 merged, 14,018 single, 64,945 multiple). No failure.
- `mc_brute.py`: two-path tests of Multi-conflict §1–§2 for all H < 260 and odd 3 ≤ m < H, g = 1, 2, with capped inputs. It also runs exact single-path chain tests of the elementary inequalities of §3–§4 (MC-16 to MC-18, MC-21) on 1,083,674 chains for m ∈ {3,5,7,9,11,13,15,25,27,35,77}. No failure.

Repository checkers, run read-only:

- `python3 experiments/trace_injectivity.py`: all assertions passed, and the output matches line 118.
- `python3 experiments/multi_conflict.py`: all assertions passed, and the output matches line 113.
