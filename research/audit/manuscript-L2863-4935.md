# Audit inventory: `paper/colored_carry_geometry.tex`, lines 2863–4935

## Summary

- **Scope.** Ten sections from "Prime observations of individual branches" to "Conclusions and open problems". All 36 theorem/lemma/corollary environments (26 theorems, 8 corollaries, 2 lemmas; three are split into two entries each) and the substantive running-text claims are covered: **86 entries**. Lean was read, not run (running Lean/lake was not permitted), so "Verified" means "the Lean statement as read in source matches the claim"; kernel and axiom status must come from the coordinator's build.
- **Status counts.** Verified 4 · Partial 12 · Paper-only 45 · Conditional 25 · Gap 0 · False 0.
- **Gap / False findings.** None. No counterexample turned up in about 20 independent stdlib-Python checks (brute force over words, orbits and walks; exact recomputation of every numerical example I could reach), and I found no unjustified step in the proofs I read line by line.
- **The abstract's bound `O(H^{α−0.000055})` on distinct visits** is `cor:mixedlate` (4193–4213). It is **Conditional** on Evertse 1984, Theorem 2 (two-term S-unit inequality, ineffective constant). Chain: `cor:mixedlate` ← high-path case of `thm:mixedseeds` (η = 10⁻⁶, M = 1) ← `lem:mixedmass` ← {supermartingale `eq:mixedmart`; digit-energy bound; `lem:mixedseparation` ← Evertse Thm 2; Fejér kernel; parity coding}, plus the auxiliary halving iteration recalled from the proof of `thm:threetargets` (1736–1743), plus `|D_H(t)| ≤ (t+1)|R_H(t)|` and nestedness of return images. Lean covers two finite ingredients only (`MixedDigits.telescope/recover` for `3^B ∣ t`; `MixedDigits.step/local_energy/energy` for the `169·Σρ²` support bound) and parity coding. The abstract does not say the constant is ineffective and depends on `Q`; line 4060 does.
- **Main manuscript-vs-Lean discrepancies.**
  1. `PrimeCuts.affine` proves a positive carry with `c + 2^t ≤ 3^t`, but not the multiplier `3^s` nor the lower bound `2^d − 1` of `eq:gapcarry`.
  2. `TraceRecovery.fiber_card` is only the upper bound `≤ 2^b` for `Q = 1` in the box `m·2^d`; `thm:blindtrace` claims exactly `2^{b_M}` for every odd `Q`.
  3. `WindowDivisors.equal_counts/unequal_counts` are abstract divisibility lemmas; nothing in Lean defines `G_i`, rotation representatives or the budget `eq:cancelbudget` of `thm:cancelpack`.
  4. `RotationGap.rotation_identity` is an identity over arbitrary integers; the word-level statement `2H(rot w) = 3^{a}H(w) + aD` and gcd invariance are not stated for `ResonantClosure.C`.
  5. `CarryFrequency` and `MixedDigits` take the digit recurrences as hypotheses; the derivation of those digits from the Fourier phases, and all analytic steps, are paper-only.
  6. Nothing in Lean touches the narrow-shell, mechanical-word, edit-budget, shell-joint-law, tensor, sharp-exponent (beyond `first_conflict`), `thm:neighbors`, `thm:two_branch` or `thm:interlace` results; the manuscript's own status sentences (3038, 3221, 4272, 4327, 4899–4904) say so and are accurate. The modules `RuleQueries`, `OrbitFingerprint`, `MergedEndpoint`, `EvenCharge`, `DropSum`, `DualSum`, `QuarterShift`, `OrderedSums`, `InverseLift`, `TraceRatio`, `PrefixGap` formalize research-note material with no theorem environment in this range.
- **Citation issues (not mathematical gaps).** Matveev's theorem (used at 3336–3339) and "Rhin's estimate" (3353) have no bibliography entry; `N ≥ 2^36` (3454) is used without derivation from the cited Hercher/Barina inputs; `[arithtensor]` is an unrefereed external preprint I could not check; Knight 2026, arXiv:2607.24844 and rStation preprints are cited inline only.
- **Top 5 unformalized elementary lemmas by leverage.**
  1. Word-level carry calculus for `ResonantClosure.C`: `C(uv) = 3^{s(v)}C(u) + 2^{|u|}C(v)`, parity of `C` = first bit, `0 ≤ C(w) ≤ 2^{n−s}(3^s − 2^s)`, "length, count and carry determine the word", one-letter rotation identity and gcd invariance. Unlocks `thm:cancelpack`, `thm:two_branch`, `thm:interlace`, the near-mechanical and anchored denominator theorems, the balanced-word obstruction, and steps of `thm:gcdlaw` and `thm:primepoisson`.
  2. Exact gap carry `2^d z_j = 3^s z_i + Q·C_ij` with `2^d − 1 ≤ C_ij ≤ 3^d − 2^d` and the blind-count bound. Unlocks `eq:gapcarry` in full and the engines of `thm:primesupport`, `thm:exclusive`, `thm:dominantprime`, `thm:sharp_trace`.
  3. Exact blind-trace count (upgrade `fiber_card` from `≤` to `=`, any odd `Q`, with the CRT lift). Unlocks `thm:blindtrace`, the entropy identities and the tensor-section label count.
  4. One abstract factor-charging lemma `(e+1)(V − ℓ + 1 − P) ≤ ℓ·cost` for starts with pairwise distinct length-ℓ factors, plus balanced-word complexity `p(k) ≤ k+1`. Instantiates the shell-packing, two-sided, mechanical-factor and edit-capacity inequalities and the residence theorem.
  5. The phase-digit bridge for Section `sec:mixed`: integrality `D_j ∈ {−6..6}` from `eq:mixedphase`, the scalar bound `1 − q·sin²(πh) ≤ exp(−8qρ²)`, and `lem:mixedseparation` stated with Evertse's inequality as an explicit hypothesis. This would make the abstract's bound machine-checked conditional on one named external inequality.
- **Coverage.** All of 2863–4935 was read. Lighter pass (logic followed, constants not all re-derived): `thm:mixedlimit`; the experiment counts quoted from `.js` scripts (not re-run; only `experiments/interlace.py` was re-run); the `n = 154` seed counts at 4272 (needs a compiled enumerator); the content of external references.

## Conventions

- Status **Partial** is used when a Lean theorem proves part of the statement or a named step of its proof; for the analytic theorems this is always a finite algebraic ingredient, stated in the entry.
- Status **Conditional** is used for dependence on a named non-elementary external result. Textbook inputs (Mertens, Chebyshev-type prime bounds, method of moments, Chernoff, Fejér kernel) are listed under Dependencies and do not change the status.
- Lean paths are relative to `lean/ColoredCarry/`. Line numbers are as read on 2026-12-18.
- "Checked numerically" means an independent stdlib-Python computation by the auditor. It is evidence, never proof.
- Nothing here settles, or is claimed to settle, the Collatz conjecture; the manuscript says the same throughout this range.

---

## A. Prime observations of individual branches (2863–3076)

### thm:blindtrace — compatible words for a residue trace (2870–2875)
- **Statement:** For odd `M` and a realized trace `(x_i mod M)_{0≤i≤n}` of `T_Q` with `b_M` blind positions (`M ∣ 2x_i + Q`), exactly `2^{b_M}` parity words are compatible, each from one class mod `M·2^n`; adding the trace at a prime `q ∤ M` resolves exactly `b_M − b_{Mq}` further bits.
- **Hypotheses that matter:** `M` odd (2 invertible; CRT with `2^n`); `Q` odd; full trace including the endpoint.
- **Dependencies:** parity coding (word ↔ class mod `2^n`); CRT.
- **Paper proof strategy:** The next residue separates the two branches unless `M ∣ z_i`; blind choices are free and independent; CRT combines the residue with the dyadic class.
- **Proof check:** Correct. Brute force over `M ∈ {3,5,7,9,15,21}`, `n ≤ 5`, `Q ∈ {1,5,7}`: exactly `2^b` words per trace, one class each, also when `3 ∣ M` or `gcd(M,Q) > 1`.
- **Lean:** `PrimeCuts.same_outputs` (`PrimeCuts.lean:13`): `(3x+q) % m = x % m ↔ m ∣ 2x+q`. `TraceRecovery.fiber_card` (`TraceRecovery.lean:72`): for odd `m`, `Q = 1`, any set of starts in `(0, m·2^d]` sharing the trace of `z` through step `d` has at most `2^{#blind}` elements. Upper bound only, `Q = 1` only; existence of all `2^b` words and the "resolves exactly" clause are not formalized.
- **Status:** Partial
- **Unlocks / leverage:** Entropy identities at 2879; label count in Section G; input to `thm:primepoisson`'s "in particular".

### unlabeled example near line 2877 — blind counts for 192751
- **Statement:** The first 108 steps from 192751 leave 20, 4, 0 blind positions for `M = 5, 35, 385`; the initial residue alone leaves all `2^n` words possible.
- **Hypotheses that matter:** `Q = 1`.
- **Dependencies:** `thm:blindtrace`.
- **Paper proof strategy:** Direct computation.
- **Proof check:** Recomputed: 20, 4, 0. States are distinct.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Illustration only.

### unlabeled claims near line 2879 — counting model for blind bits
- **Statement:** With uniform initial residue, independent bits of weight `p` and `gcd(M,6) = 1`: blindness has chance `1/M` at each step conditional on earlier bits; mean remaining entropy is `n·H_2(p)/M`; `Σ_traces 2^{b_M} = 2^n` from each fixed residue; trace entropy is `log_2 M + n·H_2(p)(1 − 1/M)`; the mean formula can fail at 3.
- **Hypotheses that matter:** `gcd(M,6) = 1` so both branches permute residues.
- **Dependencies:** `thm:blindtrace`.
- **Paper proof strategy:** Each `X_i` is a permutation of the uniform start given the bits; blind bits keep product weights given the trace.
- **Proof check:** Correct. Exact enumeration for `(M,n,p)` = (5,6,.3), (7,7,.5), (11,6,.2), (35,5,.4) matches the entropy formula to 6 decimals; at `M = 3` it fails (5.0870 vs 5.1101), as the text says it can.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Context for `thm:primepoisson`.

### thm:primepoisson — Poisson law for blind visits, with eq:resolvent (2885–2913)
- **Statement:** On `Z/M`, `gcd(M,6Q) = 1`, uniform start, independent bits of fixed weight `p`: if `n/M → τ` then the number `B_n` of blind visits converges to Poisson(τ); if `n/M → ∞` then `B_n/(n/M) → 1` in probability. Hence full recovery has probability `→ e^{−τ}`, resp. `→ 0`.
- **Hypotheses that matter:** Ensemble statement (random start and bits); `Q` invertible mod `M`; `0 < p < 1` fixed.
- **Dependencies:** `eq:gapcarry`; parity coding; method of moments (textbook).
- **Paper proof strategy:** Resolvent bound `‖(I−P)^{-1}‖ ≪ (log M)^2` on mean-zero functions from generating all translations by words of length `O(log M)`; return probabilities vanish for `j ≤ log_3 M` and the row `P^d(b,·)` has small atoms; factorial moments converge to `τ^k/k!`.
- **Proof check:** Followed in full; no flaw. Checked: `(O∘E)∘(E∘O)^{-1}` is translation by `Q/4`; `E^{-1}T_aE = T_{2a}`; Horner word length `O(log M)`; average of `‖f − f∘T_a‖²` equals `2‖f‖²`; `C_{0d} = 2C + 2^d − 3^s`; variance by Abel summation; simplex volume.
- **Lean:** none for the residue-ring statement. (`PrimeCuts.common_bound` is the integer-orbit analogue of `u_j = 0`.)
- **Status:** Paper-only
- **Unlocks / leverage:** Abstract's "averaged Poisson law"; `eq:resolvent` is reusable for any cumulative mixing claim on `Z/M`.

### unlabeled paragraph near line 2915 — starting primes and the order of limits (2915–2920)
- **Statement:** The same limits hold for an initial law `ν` with `(log M)^2‖ν − π‖_2 = o(1)`; in particular for prime starts with `X → ∞` first; for `M(y) = ∏_{5≤q≤y, q∤Q} q` recovery probability tends to 0 at `y = (1−ε)log n` and to 1 at `y = (1+ε)log n`.
- **Hypotheses that matter:** `X → ∞` before `M, n`; no uniformity in growing progressions.
- **Dependencies:** `eq:resolvent`; prime number theorem in fixed arithmetic progressions (Davenport); `θ(y) ∼ y`.
- **Paper proof strategy:** Resolvent bound controls the first-visit factor; primes are uniform on units mod `M·2^n`; `φ(M) ≥ √M` for odd `M`.
- **Proof check:** Correct. `φ(p^a) ≥ p^{a/2}` for `p ≥ 3` checked.
- **Lean:** none found.
- **Status:** Conditional (PNT in arithmetic progressions; textbook, not in repo)
- **Unlocks / leverage:** Interpretive; no downstream theorem.

### eq:gapcarry — gap carry and blind spacing (2924–2930)
- **Statement:** `2z_{i+1} = 3^{a_i}z_i + Q`; for `i < j`, `2^d z_j = 3^s z_i + Q·C_ij` with `2^d − 1 ≤ C_ij ≤ 3^d − 2^d`; so `gcd(z_i,z_j) ∣ Q·C_ij`, a modulus blind twice satisfies `M ≤ Q(3^d − 2^d)`, and `b_M ≤ 1 + n·log 3/log(M/Q)` for `M > Q`.
- **Hypotheses that matter:** `Q` positive odd; `M` odd.
- **Dependencies:** none.
- **Paper proof strategy:** Induction `C_{i,j+1} = 3^{a_j}C_ij + 2^{j−i}`.
- **Proof check:** Correct (extremes: all halving gives `2^d − 1`, all odd gives `3^d − 2^d`).
- **Lean:** `PrimeCuts.gap_step` (`:18`) is the one-step identity. `PrimeCuts.affine` (`:43`): `∃ a c, 2^t·gap(orbit x t) = a·gap x + q·c ∧ 0 ≤ c ∧ (0 < t → 0 < c) ∧ c + 2^t ≤ 3^t`; the multiplier is not identified as `3^s` and the lower bound `2^d − 1` is absent. `PrimeCuts.common_bound` (`:65`): `m ∣ mark i`, `m ∣ mark j`, `i < j` ⟹ `m ≤ q·(3^{j−i} − 2^{j−i})`, which is the blind-twice bound. The count bound on `b_M` is not formalized.
- **Status:** Partial
- **Unlocks / leverage:** High. Engine of `eq:reuse`, `thm:primesupport`, `thm:exclusive`, `thm:dominantprime`, `thm:primepoisson`, `thm:sharp_trace`.

### unlabeled inequality near line 2932 — `m ≤ 2D + b_M` (2932–2936)
- **Statement:** For two length-`n` stretches with `m` parity differences and `D` residue differences among the `n+1` states, `m ≤ 2D + b_M`; hence in `cor:absolutelag` there are linearly many unequal residues for every large odd `M`.
- **Hypotheses that matter:** Blindness measured on the first stretch.
- **Dependencies:** `cor:absolutelag` (outside range) for the consequence.
- **Paper proof strategy:** A parity disagreement at equal residues gives different next residues or is blind; each unequal residue is charged at most twice.
- **Proof check:** Correct.
- **Lean:** `PrimeCuts.hidden` (`:25`): `x%2 ≠ y%2`, `m ∣ x−y`, `m ∣ step x − step y` ⟹ `m ∣ gap q x`. The counting inequality is not formalized.
- **Status:** Partial
- **Unlocks / leverage:** Transfers mismatch bounds to residue traces.

### eq:reuse — weighted reuse budget (2938–2944)
- **Statement:** For a finite set `S` of primes (or pairwise coprime moduli) on `L` consecutive inputs, `Σ_{q∈S} b_q·log q ≤ Σ_{q∈S} log q + Σ_{d=1}^{L−1}(L−d)·log(Q(3^d − 2^d))`.
- **Hypotheses that matter:** Pairwise coprimality; `Q` positive odd.
- **Dependencies:** `eq:gapcarry`.
- **Paper proof strategy:** One free occurrence per prime; later ones charged to pairs of times, where the common part divides `Q·C_ij`.
- **Proof check:** Correct.
- **Lean:** `PrimeCuts.budget` (`:146`): for odd `q > 0`, any integer `x`, pairwise coprime positive `s`: `∏_{p∈s} p^{hits p n} ≤ (∏_{p∈s} p)·∏_{j<n}∏_{i<j} q·(3^{j−i} − 2^{j−i})`. This is the exponentiated form of the display. Supporting: `charge` (`:119`), `charge_prod` (`:133`), `joint_dvd` (`:91`).
- **Status:** Verified
- **Unlocks / leverage:** Used unweighted in `thm:primesupport`.

### thm:primesupport — few positions are supported on a small prime set (2946–2959)
- **Statement:** For `n` distinct positive states and any set `S` of `s = o((log n)^{3/2}/log log n)` primes, after removing all `S`-powers from each `z_i`, at most `o(n)` positions have remainder in any given set of `≤ n^{1−ε}` integers. In particular almost all `z_i` have a prime factor above `B` when `B = o((log n)^{3/2})`. The same holds for `x_i` on odd positions.
- **Hypotheses that matter:** Distinct states; no height cap; `S` may depend on the segment.
- **Dependencies:** `eq:gapcarry`; unweighted `eq:reuse`; elementary `π(B) ≪ B/log B`.
- **Paper proof strategy:** Blocks of length `L ≈ (s·log 2s)^{1/3}` bound incidences; Markov bounds positions with many `S`-factors; exponents `≥ (log n)^3` are rare by spacing; count specifications.
- **Proof check:** Correct. Re-derived: incidence total `O(n·s^{2/3}/(log 2s)^{1/3} + s)`; `(1 + sE)^k ≤ n^{ε/2}` with `k = ⌊ε·log n/(12·log log n)⌋` (exponent `≈ 0.375ε`).
- **Lean:** only the pair bound `PrimeCuts.common_bound` and the charging lemma `PrimeCuts.charge`. No asymptotic statement.
- **Status:** Partial
- **Unlocks / leverage:** `cor:primerank`.

### thm:exclusive — an exclusive prime at every position of most windows (2965–2990)
- **Statement:** With `L = ⌊c_Q(log n·log log n)^{1/3}⌋`, all but `o(n)` length-`L` windows among `n` distinct positive states have an exclusive prime `> L^2` at every position. For `x_i ≤ n^A` and `L = ⌊(log n)^β⌋`, `β < (1 + 1/A)/2`, the same holds at every such position.
- **Hypotheses that matter:** Distinct states; `c_Q` small; in part two only the distinguished position is height-capped.
- **Dependencies:** `eq:gapcarry`; Rankin's trick; elementary prime bounds.
- **Paper proof strategy:** A missing exclusive prime forces `z_i` to be supported on a list of `O(L^2/log L)` primes fixed by word and position; count such values after discarding high prime powers.
- **Proof check:** Correct. Checked `L·2^{L−1}·exp(O(L^3/log L)) = n^{O(c^3)}`; in part two a valid `σ` exists because `(A+1)/(2A) ≤ A/(2(A−1))`, and `β < 1` makes `2^L = n^{o(1)}`.
- **Lean:** only `PrimeCuts.common_bound` (shared primes divide `Q·C_ij`).
- **Status:** Partial
- **Unlocks / leverage:** Abstract's "prime divisor absent from the other positions"; list construction reused in `thm:primelifts`.

### unlabeled claim near line 2992 — three-position windows without an exclusive prime
- **Statement:** For `Q = 1`, `x_0 > 0`, a three-position window has no exclusive prime at the first position exactly when `z_0` is a power of 3 or an odd power of 5; e.g. `x_0 = 62` gives gaps 125, 63, 95.
- **Hypotheses that matter:** `Q = 1`.
- **Dependencies:** `eq:gapcarry` (`C_02 ∈ {3,5}`).
- **Paper proof strategy:** Consecutive gaps are coprime; reduce the prime power mod 8.
- **Proof check:** Exhaustive check for `x_0 < 200000`: no mismatch. Example confirmed.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Shows the exceptional set in `thm:exclusive` is nonempty.

### cor:primerank — multiplicative rank grows (2998–3004)
- **Statement:** On `n` distinct consecutive positive states the multiplicative rank of the `z_i` is `≫_Q (log n)^{3/2}/log log n`, also on any fixed positive fraction of positions.
- **Hypotheses that matter:** Distinct states.
- **Dependencies:** proof of `thm:primesupport` with `ε = 1/2`.
- **Paper proof strategy:** A row basis `S` of small size would separate all selected values, contradicting the `n^{1/4}` specification count.
- **Proof check:** Correct; relies on `S` being allowed to depend on the segment.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** None downstream in this range.

### thm:dominantprime — dominant primes give full rank (3006–3018)
- **Statement:** If `z_i > ∏_{j≠i} gcd(z_i,z_j)` for every `i` in a window, each position has its own prime `q_i` with `v_{q_i}(z_i) > Σ_{j≠i} v_{q_i}(z_j)`, so the window has full multiplicative rank; `min z_i > Q^{L−1}·3^{L(L−1)/2}` suffices. At most `L·Q^{L−1}·3^{L(L−1)/2}` windows fail, which is `o(n)` for `L = ⌊c√log n⌋`, `c < √(2/log 3)`.
- **Hypotheses that matter:** Distinct states for the count.
- **Dependencies:** `eq:gapcarry` for the sufficient condition.
- **Paper proof strategy:** Truncation of valuations; strict diagonal dominance.
- **Proof check:** Correct.
- **Lean:** only `PrimeCuts.common_bound` for the sufficient condition. The valuation argument is not formalized.
- **Status:** Partial
- **Unlocks / leverage:** Elementary and self-contained; a good formalization target.

### unlabeled numerics near line 3018 — rank examples
- **Statement:** In (125, 63, 95) the prime 5 is shared but `5^2` occurs only at the first position; the 108 inputs from 192751 have rank 108 on 147 prime rows; the first 70 inputs from 27 have rank 47.
- **Hypotheses that matter:** `Q = 1`.
- **Dependencies:** none.
- **Paper proof strategy:** Exact integer elimination.
- **Proof check:** Recomputed: rank 108 on 147 primes; rank 47 (47 primes) for 27.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Illustration.

### thm:primelifts — every word has a lift with exclusive primes (3022–3036)
- **Statement:** For large `n` every binary word of length `n` is realized by a positive start of bit length `≤ n + O_Q((log n)^2)` whose `n+1` gaps each have an exclusive prime `> (n+1)^2`. Some extra precision is necessary (all-zero word).
- **Hypotheses that matter:** `n` large; constant depends on `Q`.
- **Dependencies:** parity coding; prime list of `thm:exclusive` with `L = n+1`; Rankin's trick.
- **Paper proof strategy:** Lifts `x_0 = r + 2^n·u`, `K ≤ u < 2K`; a smooth `Y_i` has a listed factor `> K^{1/4}` or a listed-smooth divisor in `[K^{1/4}, K^{1/2}]`; union bound.
- **Proof check:** Correct. Checked that `Σ_{q∈P} q^{−1+δ} = O(log n)` uses monotonicity of `x^{−1+δ}` with `q_j ≥ j+1`, so large listed primes cause no loss.
- **Lean:** none for the theorem (parity coding `ParityCoding.scalar_parity_prefix_dvd` (`:46`) is generic).
- **Status:** Paper-only
- **Unlocks / leverage:** `thm:denseprimelifts`.

### thm:denseprimelifts — sharper precision for dense words (3042–3076)
- **Statement:** If the word has `s ≥ εn` ones the bit bound improves to `n + 3·log_2 n + 3·log_2 log n + O_{Q,ε}(1)`; for `Q = 1` some words need `n + 2·log_2 n − O(1)` bits, even at `s = ⌊n·log_3 2⌋`.
- **Hypotheses that matter:** Positive density of ones for the upper bound.
- **Dependencies:** `thm:primelifts` setup; `eq:gapcarry`; Mertens' estimate (textbook).
- **Paper proof strategy:** `K = ⌈n^3(log n)^3⌉`; first and second moments of the listed-prime logarithmic mass `V_i` against `log Y_i ≫ n`; one exceptional index handled by the first moment (`≤ 2/3 + o(1)`).
- **Proof check:** Correct. Re-derived `n^3(log K)^2/K = O(1/log n)`, the at-most-one-exception argument (`3^{s/2} ≤ Q·3^{s/4}`), and the lower-bound family `0^{n−s−1}1^s0` with final gap `3^s(2u+1)`.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** None downstream.

---

## B. Prime cancellation in scalar windows (3078–3281)

### unlabeled identity near line 3086 — `G(w) = gcd(x_{i+n} − x_i, |D|)` (3080–3088)
- **Statement:** With `G(w) = gcd(H(w), |D|)`, `D = 2^n − 3^s`: `D` is odd, coprime to 6 when `s > 0`, and for an actual `Q = 1` segment `G(w) = gcd(x_{i+n} − x_i, |D|)`.
- **Hypotheses that matter:** `Q = 1`; the segment realizes `w`; `n ≥ 1`.
- **Dependencies:** affine formula `2^n(x_{i+n} − x_i) = H(w) − D·x_i`.
- **Paper proof strategy:** Subtract `D·x_i` and remove the unit `2^n`.
- **Proof check:** Correct.
- **Lean:** `EndpointDefect.carry_displacement_gcd` (`EndpointDefect.lean:92`): for `k > 0` and `x` realizing `w` for `k` steps, `gcd(|D w k|, |C w k|) = gcd(|D w k|, |O^k x − x|)`. Also `carry_displacement` (`:7`), `denominator_odd` (`:47`), `carry_dvd_iff_displacement` (`:65`). The remark `3 ∤ D` for `s > 0` is not a separate Lean lemma (trivial).
- **Status:** Verified
- **Unlocks / leverage:** Links cancellation to endpoint agreement.

### unlabeled claim near line 3092 — rotation leaves `G_i` unchanged
- **Statement:** `2H(rot w) = 3^{a}H(w) + a·D` for first bit `a`; so sliding one step with `a_i = a_{i+n}` leaves `G_i` unchanged, and all indices with `a_i ≠ a_{i+n}` can serve together as representatives.
- **Hypotheses that matter:** `D` odd, and `3 ∤ D` when `a = 1`.
- **Dependencies:** carry definition `eq:weights`.
- **Paper proof strategy:** Direct from the carry sum.
- **Proof check:** Identity and invariance checked for all words with `n ≤ 11`.
- **Lean:** `RotationGap.rotation_identity` (`RotationGap.lean:11`): `B((ac+Bd) − (Ad+bc)) = (B−A)(ac+Bd) − (Bb−Aa)c` for arbitrary integers, and `gap_iff` (`:56`) with Bézout witnesses. This is the algebra of rotating a split `UV → VU`, but it is not instantiated for `ResonantClosure.C`; no Lean statement mentions a rotated word or `G`.
- **Status:** Partial
- **Unlocks / leverage:** Needed by `thm:cancelpack`, the balanced-word obstruction and both denominator theorems.

### thm:cancelpack — packing of large cancellations (3094–3112)
- **Statement:** For representatives `i < j`, `r = j − i ≤ n`: `gcd(G_i,G_j) < 3^r`. For representatives `I` of diameter `≤ n`: `∏ G_i ≤ lcm|D_i|·∏_{i<j} gcd(G_i,G_j) ≤ lcm|D_i|·3^{Σ(j−i)}`. Among `N` successive starts with `B` odd counts, `O_θ(B(1 + N/n))` representatives have `G_i ≥ 3^{θn}`. Coprimality at distances 1 and 2; `011000110` has width-six cancellations 5, 1, 1, 5.
- **Hypotheses that matter:** Representatives (a mismatch intervenes between them).
- **Dependencies:** rotation invariance; concatenation formula; "length, count, carry determine the word".
- **Paper proof strategy:** Write `w_i = uP`, `w_j = Pv`; equal counts give a common divisor of `H(u) − H(v) ≠ 0`; unequal counts give a divisor of `3^δ − 1`; exponent covering for the budget; block pigeonhole for the count.
- **Proof check:** Correct, including the final count (`k = ⌈2/θ⌉` same-count representatives in a block would give product `≥ 3^{2n}` against a bound `< 3^{2n}`). Tests: 103,885 random and 135,320 exhaustive (`n ≤ 6`) pairs, no violation of `gcd < 3^r` or of coprimality at distances 1, 2; example confirmed.
- **Lean:** `WindowDivisors.equal_counts` (`WindowDivisors.lean:20`): `m` odd, `m ∣ 3^t p + 2^k a`, `m ∣ 3^t p + 2^k b`, `a ≠ b < 3^r` ⟹ `m < 3^r`. `unequal_counts` (`:29`): `3 ∤ m`, `m ∣ 2^n − 3^{k+a}`, `m ∣ 2^n − 3^{k+b}`, `a ≠ b ≤ r` ⟹ `m < 3^r`. These are the two arithmetic cores only. No `G_i`, no representatives, no `eq:cancelbudget`, no count.
- **Status:** Partial
- **Unlocks / leverage:** `cor:typicalmismatch`.

### cor:typicalmismatch — typical reduced denominators of subwords (3114–3124)
- **Statement:** If the one-frequency of an infinite sequence tends to `p ∈ (0,1)`, then for all but `o(N^2)` of the `(2p(1−p) + o(1))N^2/16` pairs `i < N/4`, `3N/4 ≤ j < N` with `a_i ≠ a_j`, the reduced denominator of `a_i…a_{j−1}` has `log q/(j−i) = max(log 2, p·log 3) + o(1)`.
- **Hypotheses that matter:** Mismatch `a_i ≠ a_j`; no independence or height hypothesis.
- **Dependencies:** `thm:cancelpack`; irrationality of `log_3 2` at `p = log_3 2`.
- **Paper proof strategy:** `B = o(N)` counts per lag, so few representatives have `G ≥ 3^{θn}`; `|D|` is of full size outside `o(N)` lags.
- **Proof check:** Correct. `|D| ≫ 2^n/N` when `‖n·log_3 2‖ ≥ 1/N` verified in both sign cases.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** None downstream.

### thm:carrymix — equidistribution of the carry at a fixed count, eq:pointmix (3130–3179)
- **Statement:** For `w` uniform among words with `s` ones, `εn ≤ s ≤ (1−ε)n`, and `M > 1` coprime to 6: `|M·Pr(H(w) ≡ a mod M) − 1| ≤ (n+1)[(1 + 12e^{−cR/2})^L − 1]` with `L = ⌈log_4 M⌉`, `R = ⌊⌊n/4⌋/(L+1)⌋`, `c = −log(1 − 2ε(1−ε)sin²(π/13))`. Relative error `O(e^{−c'√n})` for `M ≤ e^{√n}`, and `O(n^{−A})` for `M ≤ exp(c_{ε,A}·n/log n)`.
- **Hypotheses that matter:** Fixed-count ensemble of words (not one seed); `gcd(M,6) = 1`.
- **Dependencies:** concatenation formula; Hölder; Fourier inversion.
- **Paper proof strategy:** Pair bits from the end; mixed pairs average to `|cos(πh_j/M)|`; a supermartingale turns large frequencies into decay; base-4 digits of the frequency recurrence are injective over `L` steps; Hölder over `R` blocks; Cauchy–Schwarz over two halves.
- **Proof check:** Followed in full; no flaw. Checked the conditional factor `(1 − 2p(1−p)sin²(π/13))e^c ≤ 1`, digit range, injectivity (`4^L` divides a difference `< M ≤ 4^L`), the `R = 0` case, and both ranges.
- **Lean:** `CarryFrequency.digit_bound` (`CarryFrequency.lean:60`), `large_neighbor` (`:76`), `support` (`:92`: nonzero digits `≤ 2·#Large`), `recover` (`:21`), `unique_start` (`:46`), `zero_digits` (`:54`). These prove the finite digit core for an abstract path `4h_{i+1} = 3^{b_i}h_i + M·d_i`. The Fourier setup, supermartingale, Hölder step and `eq:pointmix` are not formalized.
- **Status:** Partial
- **Unlocks / leverage:** `thm:gcdlaw`, `thm:barriercuts`, `cor:minbarrier`.

### thm:gcdlaw — joint cancellation law (3183–3211)
- **Statement:** For `1 ≤ D_0 ≤ e^{Kn}` coprime to 6, `G = gcd(aH + b, D_0)` with `gcd(a,D_0) = 1`, and `G_* = gcd(U,D_0)` for uniform `U`: `Σ_{g∣D_0} g^β|Pr(G = g) − Pr(G_* = g)| ≪ e^{−c_0√n}`. In particular the reduced denominator has total variation `O(e^{−c_0√n})` from `Pr(q_* = d) = φ(d)/D_0`.
- **Hypotheses that matter:** Fixed-count ensemble; additive (not relative) error at each atom.
- **Dependencies:** `thm:carrymix`; Möbius inversion; `eq:rankinwindows`; suffix uniqueness.
- **Paper proof strategy:** Bound `Δ(m) = |Pr(m ∣ aH+b) − 1/m|` in three ranges of `m` and sum with Rankin weights.
- **Proof check:** Correct. Re-derived `λ = min{1, −log(1−ε)/max(K, log 3)}` and each range's cost.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** `thm:barriercuts`; the `E log G` formula.

### unlabeled claims near line 3213 — mean cancellation and primitive words (3213–3219)
- **Statement:** `E log G = Σ_{p^a ∥ D_0}(1 − p^{−a})·log p/(p−1) + O(e^{−c_0√n}) = O_ε(log n)`; the law and the mean persist for primitive words and for words up to rotation.
- **Hypotheses that matter:** As in `thm:gcdlaw`.
- **Dependencies:** `thm:gcdlaw`; binomial entropy bounds.
- **Paper proof strategy:** `log g ≪ g^β`; split primes at `n`; non-primitive fraction `≤ (n+1)·exp(−(n−d)h(s/n))`.
- **Proof check:** Correct.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** None downstream.

### unlabeled remark near line 3221 — the integral atom is not controlled
- **Statement:** At `(n,s) = (5,3)` all ten words have `q = 5` while the comparison law gives mass `1/5` to `q = 1`; when `C(n,s)/|D| → 0` no relative asymptotic at `q = 1` is possible.
- **Hypotheses that matter:** none.
- **Dependencies:** none.
- **Paper proof strategy:** Enumeration.
- **Proof check:** Recomputed: all ten words have `q = 5`.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** States the limit of the method honestly.

### thm:barriercuts — conditioning on a prefix profile (3227–3266)
- **Statement:** Under the hypotheses of `thm:gcdlaw`, for an event `E = {l_j ≤ S_j ≤ u_j ∀j}` with `Pr(E) ≥ e^{−z}`, `z = n^{1/10}`: (1) for `1 < M ≤ e^z` coprime to 6, `max_v|M·Pr(H ≡ v | E) − 1| = O(e^{−c_1 z})`; (2) `G` conditioned on `E` is within `O(e^{−c_1 z})` of `G_*` in total variation.
- **Hypotheses that matter:** Deterministic bounds; `Pr(E) ≥ e^{−z}`.
- **Dependencies:** `thm:carrymix`, `thm:gcdlaw`; Stirling atom bound; Chernoff.
- **Paper proof strategy:** Inclusion–exclusion over `⌊z⌋` freed intervals of length `n^{1/4}`; the error event forces `S_a` into `2ℓ` values at each interval; `thm:carrymix` inside one freed interval.
- **Proof check:** Followed in full; no flaw. Checked the inclusion–exclusion identity, `(C·ℓ·√(k/n))^k = e^{−c z log n}`, and the three ranges of `m`.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** `cor:minbarrier`; used by `thm:mixedlimit`'s last sentence.

### cor:minbarrier — the minimum-cycle prefix test does not bias residues (3268–3279)
- **Statement:** Both conclusions of `thm:barriercuts` hold after imposing `3^{S_j}/2^j ≥ min(1, 3^s/2^n)` for all `j`. For `D > 0` this is necessary at the minimum of a positive cycle. For `D < 0` they also hold for words whose least positive representatives do not descend below their starts.
- **Hypotheses that matter:** As in `thm:barriercuts`.
- **Dependencies:** `thm:barriercuts`; cycle lemma; Baker–Wüstholz for the `D < 0` clause.
- **Paper proof strategy:** A rotation satisfies `S_j ≥ js/n`, so `Pr(E) ≥ 1/n`; the correction product gives necessity; a linear-form bound limits extra no-descent starts to `x = O(n^{C+1})`.
- **Proof check:** Correct.
- **Lean:** none found.
- **Status:** Conditional (Baker–Wüstholz 1993, for the `D < 0` no-descent clause; the rest is an unconditional paper proof)
- **Unlocks / leverage:** Shows a prefix-count sieve with modest moduli cannot isolate the integral atom.

### unlabeled numerics near line 3281 — `n = 108`, `s = 68` modulo 385
- **Statement:** The maximum relative discrepancy mod 385 is below `3.45·10^{-9}` before the minimum-cycle test and below `4.31·10^{-9}` after it, by exact counts.
- **Hypotheses that matter:** none.
- **Dependencies:** none.
- **Paper proof strategy:** Exact integer dynamic programming.
- **Proof check:** Recomputed exactly: `3.4431·10^{-9}` over all `C(108,68)` words, `4.3079·10^{-9}` over the 6,600,364,781,178,559,566,294,401,077 words passing the test.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Illustration.

---

## C. Parity complexity of a narrow height shell (3283–4026)

### unlabeled argument near line 3286 — balance and factor complexity (3286–3305)
- **Statement:** If states lie in `[L,U]` with `U − L < 2^m` and `U^2(3L+1)^m < 9L^2(3L)^m`, equal-length factors up to length `m` have odd counts differing by at most one, so `p(k+1) ≤ p(k) + 1`; if `n ≥ 2m+1` two states coincide.
- **Hypotheses that matter:** Positive integer states; `Q = 1`.
- **Dependencies:** balanced-word complexity (Lothaire, Prop. 2.1.2); parity coding.
- **Paper proof strategy:** Endpoint ratios `(3^s/2^k)P` with `1 ≤ P ≤ (1 + 1/(3L))^k`; pigeonhole on at most `m+1` factors.
- **Proof check:** Correct. The example 3, 5, 8, 4, 2 (word 1100, ratio 4) is confirmed unbalanced.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Residence theorem; elementary and formalizable.

### unlabeled thm near line 3307 — residence in a factor-three shell, first bound (3307–3331)
- **Statement:** For `n+1` distinct states in `[L,U]`, `U ≤ 3L`, `m = max(1, ⌈log_2(U−L+1)⌉)`, `d = ⌈m/3⌉`: `n+1 ≤ d + (d+1)(2m+1) < (m+3)^2`.
- **Hypotheses that matter:** Distinct states; `U ≤ 3L`.
- **Dependencies:** preceding balance argument.
- **Paper proof strategy:** At most `d` states lie below `A = L + d`; on each remaining run the balance condition holds with floor `A`.
- **Proof check:** Correct, including `(1 + 1/(3A))^m < A/L` and `d + (d+1)(2m+1) < (m+3)^2`.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Cycle exclusion for `max ≤ 3·min`.

### unlabeled thm near line 3307 — residence, second bound (3314–3345)
- **Statement:** If `(5m+4)/L < exp[−10^{10}(1 + log(4m+3))]` then `n+1 ≤ 4m+3`; this holds for all sufficiently large `L`.
- **Hypotheses that matter:** `L` astronomically large.
- **Dependencies:** Matveev's lower bound for two logarithms.
- **Paper proof strategy:** Two bottom states at distance `r ≤ 4m+3` force `|3^s/2^r − 1| ≤ (5m+4)/L`, contradicting the linear-form bound.
- **Proof check:** Logic correct. The constant is consistent with Matveev's `1.4·30^5·2^{4.5}·A_1A_2(1 + log B)` with `A_1A_2 = 2` (about `1.5·10^9`). Matveev is not in the bibliography.
- **Lean:** none found.
- **Status:** Conditional (Matveev 2000; uncited)
- **Unlocks / leverage:** None in practice (threshold far beyond any computation).

### unlabeled claim near line 3347 — no nontrivial cycle with maximum at most three times its minimum (3347–3359)
- **Statement:** A nontrivial primitive positive cycle cannot have `max ≤ 3·min`: `n < (log_2 L + 5)^2`, `L < 2^{14}n^{15}`, so `n < (19 + 15·log_2 n)^2`, false for `n ≥ 2^{20}`, while published bounds give period `> 2^{20}`.
- **Hypotheses that matter:** `Q = 1`.
- **Dependencies:** first residence bound; Rhin's estimate `(2s)^{-14} < n·log 2 − s·log 3` (Simons–de Weger Lemma 12); Hercher's bound with Bařina's verified range.
- **Paper proof strategy:** Combine the residence bound with the cycle product identity and the linear-form lower bound.
- **Proof check:** Arithmetic correct (`319^2 = 101761 < 2^{20}`). "Rhin's estimate" has no bibliography entry; the constant is weaker than S–dW Lemma 12, so it is valid given that lemma.
- **Lean:** none found.
- **Status:** Conditional (Rhin / Simons–de Weger; Hercher 2023; Bařina 2025)
- **Unlocks / leverage:** A narrow class exclusion only; the text says no general exclusion follows.

### unlabeled construction near line 3361 — the logarithmic scale is sharp (3361–3376)
- **Statement:** Greedy bits keeping the prefix multiplier in `[1,3)`, lifted to `x = r + n·2^n`, give `n+1` distinct states in `[x, 3x)`.
- **Hypotheses that matter:** Seeds have `n + O(log n)` bits.
- **Dependencies:** parity coding.
- **Paper proof strategy:** The correction product is at most `(1 − n/(3x+1))^{-1}` with `n/(3x+1) < 2^{-n}/3`.
- **Proof check:** Correct. Construction run for `n = 1..199`: every state lies in `[x, 3x)` and all are distinct.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Shows the first residence bound has the right order.

### unlabeled thm near line 3395 — packing shell windows with few high endpoints (3388–3435)
- **Statement:** For integral `L ≥ 1024`, `m = ⌈log_2(2L+1)⌉`: the number of distinct starts in `[L,3L]` of `m`-step windows with all states `≥ L` and at most `e` endpoints above `3L` is at most `A_m(e) = 4(12m+1)·Σ_{k≤e} C(m,k)·2^k`.
- **Hypotheses that matter:** Common floor `L` on the window.
- **Dependencies:** parity coding.
- **Paper proof strategy:** Partition start heights into `≤ 12m+1` cells; at most two admissible counts per time and at most two ambiguous positions per cell; choose exceptional endpoints and their bits.
- **Proof check:** Correct. `m(2^{⌊m/2⌋} + 1) < 3·2^{m−2}` verified at `m = 12, 13` and propagated.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Charging inequality; `liminf h ≥ 1/141`.

### unlabeled inequality near line 3444 — shell charging inequality (3437–3451)
- **Statement:** For `N` distinct states all `≥ L`, with `V` in `[L,3L]` and `H = N − V`: `(e+1)(V − m) ≤ (e+1)A_m(e) + mH`; cyclic version without the end loss; `A_m(⌊pm⌋) ≤ 4(12m+1)·2^{m(H_2(p)+p)}` for `p ≤ 1/2`.
- **Hypotheses that matter:** Distinct states; common floor.
- **Dependencies:** preceding theorem.
- **Paper proof strategy:** Each bad start charges `e+1` high endpoints, each lying in at most `m` windows.
- **Proof check:** Correct.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Abstractable as leverage lemma 4.

### unlabeled claim near line 3453 — more than 1 in 1026 cycle states exceed three times the minimum (3453–3467)
- **Statement:** For a nontrivial primitive positive cycle, `H > N/1026`.
- **Hypotheses that matter:** Published inputs `N ≥ 2^{36}` and `L < 2^{14}N^{15}`.
- **Dependencies:** charging inequality with `p = 1/512`; Hercher/Bařina; Rhin / S–dW.
- **Paper proof strategy:** `A_m(e)/N < 16(193 + 180t)·2^{-t/2} < 1/2` for `t = ⌈log_2 N⌉ ≥ 36`.
- **Proof check:** Arithmetic correct (`H_2(1/512) + 1/512 = 0.02235 < 3/128`; value `0.407` at `t = 36`). `N ≥ 2^{36}` is not derived in the text; it is consistent with published period lower bounds above `10^{11}` (recalled from the literature, not re-checked here).
- **Lean:** none found.
- **Status:** Conditional (Hercher 2023, Bařina 2025, Rhin / S–dW)
- **Unlocks / leverage:** A necessary distribution condition only.

### unlabeled thm near line 3501 — two-sided shell packing (3477–3516)
- **Statement:** For `e ≤ ⌊m/8⌋`, at most `A_m(e)` distinct starts in `[L,3L]` have at most `e` endpoints outside the shell in the next `m` steps; `(e+1)(V − m) ≤ (e+1)A_m(e) + mH` for any `N` distinct positive states, with no common floor.
- **Hypotheses that matter:** `L ≥ 1024`; `e ≤ ⌊m/8⌋`.
- **Dependencies:** one-sided packing proof with `B_e = (1 + 2^e/(3L))^m`.
- **Paper proof strategy:** States stay above `L/2^e`, so `B_e − 1 < 2^{-⌊m/2⌋}` and the cell argument applies unchanged.
- **Proof check:** Correct. `m·2^e(2^{⌊m/2⌋} + 1) < 3·2^{m−2}` verified for `m = 12..19` and propagated (growth `< 160/3` against 256).
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Adaptive dispersion theorem.

### unlabeled thm near line 3525 — disjoint adaptive height dispersion (3518–3556)
- **Statement:** For `q ≥ 8` and `N` distinct positive states with `V` visits in `[Y,X]`, `Y ≥ 1280`: there are disjoint time blocks carrying `F ≥ (6/(13q))(V − M − E_q(M))` distinct charged endpoints, each at multiplicative distance `> 6/5` from its block start and lag `log_2 Y/(2q) < d ≤ M`.
- **Hypotheses that matter:** Distinct states.
- **Dependencies:** two-sided packing; central bands `5L/4 ≤ x < 5L/2`.
- **Paper proof strategy:** Greedy disjoint blocks at good starts; discard the first `⌊m/(2q)⌋` positions.
- **Proof check:** Correct (`m/(2q) ≥ 6(m+1)/(13q)` for `m ≥ 12`).
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Logarithmic-lag corollary.

### unlabeled cor near line 3558 — logarithmic-lag displacement (3558–3593)
- **Statement:** If at least `cN` of `N` distinct positive states are `≤ N^A`, there are `Ω(N)` charged endpoints with relative displacement `> 6/5` at lags `Θ(log N)`, and a single lag of that order with `Ω(N)` such starts.
- **Hypotheses that matter:** Positive density of polynomially low visits (not known on any orbit).
- **Dependencies:** preceding theorem; entropy bound.
- **Paper proof strategy:** Choose `q` with `A(H_2(1/q) + 1/q) < 1`; pigeonhole over `M` lags.
- **Proof check:** Correct.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Dispersion only, not drift.

### unlabeled bound near line 3612 — deterministic phase discrepancy (3595–3627)
- **Statement:** For the phases `θ_i = {log_3(x_i/L)}` of a legal positive segment, `D_N ≤ 2/q + 2q|p − a/q| + 2qC/(N·log 3) + q/N`; for distinct positive integer inputs `C ≤ (1 + log N)/3`, so `D_N = o(1)` uniformly; the fraction of inputs in bands `[3^kL, c·3^kL]` is at most `log_3 c + o(1)`.
- **Hypotheses that matter:** Distinct positive integer inputs for the uniform statement.
- **Dependencies:** continued fractions of `log_3 2`.
- **Paper proof strategy:** Blocks of `q` states lie near a shifted `q`-grid.
- **Proof check:** Correct.
- **Lean:** none found (`Precision.reciprocal_bound` is a different reciprocal estimate).
- **Status:** Paper-only
- **Unlocks / leverage:** Reciprocal budget; refined envelope; related to `thm:shelljoint` step 1.

### unlabeled boxed inequality near line 3643 — reciprocal budget (3629–3646)
- **Statement:** If all `N` inputs are `≥ L`, with `H` inputs `≥ 3L`: `LR/N ≤ 2/(3·log 3) + 2D_N/3 − 2H/(9N)` and `LC/N ≤ 1/(6·log 3) + D_N/6 − H/(18N) − LB/(4N)`.
- **Hypotheses that matter:** Common floor `L`.
- **Dependencies:** phase discrepancy; reciprocal telescope `O ≤ 3(R − B)/4`; `C ≤ O/3`.
- **Paper proof strategy:** Integrate the discrepancy against the envelope `3^{-θ}`.
- **Proof check:** All identities re-derived; correct.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Cycle inequality below; edit corollary.

### unlabeled numerics near line 3652 — cycle consequence `< 0.15176`
- **Statement:** On a cycle with `L ≥ 2^{40}`: `L(log 2 − (s/N)·log 3) + H/(18N) < 0.15176`, using `a/q = 79335/125743`.
- **Hypotheses that matter:** `L ≥ 2^{40}`.
- **Dependencies:** reciprocal budget.
- **Paper proof strategy:** Insert `D_N < 36·10^{-6}` and `2/(3·log 3) < 0.607`.
- **Proof check:** Recomputed: the fraction is coprime and below `log_3 2`; `D_N ≤ 2.265·10^{-5}`; `2/(3·log 3) = 0.606826`; total `0.151756`.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Necessary condition only.

### unlabeled claim near line 3658 — rational mechanical cycles meet the real constraints (3658–3670)
- **Statement:** For a reduced convergent `a/q < p` the mechanical word has a positive rational cycle with denominator `2^q − 3^a`, `U/L < 3`, and `L ≥ 1/[3(e^C − 1)] → ∞`.
- **Hypotheses that matter:** Rational (non-integral) cycles.
- **Dependencies:** mechanical words.
- **Paper proof strategy:** Factor counts deviate by `< 1`; prefix product from the minimum.
- **Proof check:** Correct.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Explains why an arithmetic condition is needed.

### unlabeled claim near line 3672 — balanced cyclic words have `gcd(H, D) = 1` (3672–3698)
- **Statement:** For a primitive nonconstant cyclic balanced word, `gcd(s,n) = 1` and `gcd(H(w), |D|) = 1`; a positive integral cycle of this type needs `D = 1`, impossible for `n ≥ 3`. A primitive state cycle has a primitive parity word.
- **Hypotheses that matter:** Cyclic balance (not forced on a general cycle).
- **Dependencies:** rotation identity; adjacent swap changes the carry by `±2^j3^k`. Classical (Knight 2026, cited inline; no novelty claimed).
- **Paper proof strategy:** The `n` intercept words are rotations and adjacent intercepts differ by one swap, so the common gcd divides `2^j3^k`.
- **Proof check:** Correct. Exhaustive check over the 862 such words with `n ≤ 16`: gcd always 1 and `gcd(s,n) = 1`.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Base case `r = 0` of the near-mechanical theorem.

### unlabeled thm near line 3732 — near-mechanical denominator bound (3713–3768)
- **Statement:** For a primitive word with `D > 0`, `0 < s < n`, at Hamming distance `r` from a mechanical word of the same clocks: `log_2 Q > n/(2r+2) − 1 − log_2(s/δ) − (b−1)·log_2 3` with `b ≤ 1 + r/2`; `2r+2` may be replaced by `2r` if `gcd(n,s) > 1`.
- **Hypotheses that matter:** Primitive; `D > 0`.
- **Dependencies:** rotation identity; carries distinct with parity `w_i`; all `H_i ∈ (0, s·2^n·3^{b−1}]`.
- **Paper proof strategy:** Rotate by the mechanical lag; a long agreement run of length `ℓ` gives `G·2^ℓ ≤ |H_{i+d} − H_i| < A`.
- **Proof check:** Correct. Tested on all primitive positive-clock words with `n ≤ 14` and all intercepts (341,311 cases): no violation, minimum slack 2.0.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Asymptotic defect bounds below.

### unlabeled consequences near line 3770 — sparse defects force nonintegrality (3770–3786)
- **Statement:** `δ ≥ c·n^{-C}`; if `Q = 1` then `n < (2r+2)[1 + log_2(s/δ) + (b−1)·log_2 3]`; so integral cycles need `r = Ω(√n)`, or `r = Ω(n/log n)` at bounded discrepancy width.
- **Hypotheses that matter:** Unbounded family of primitive integral cycles.
- **Dependencies:** near-mechanical theorem; Baker–Wüstholz.
- **Paper proof strategy:** Insert `log_2(s/δ) = O(log n)`.
- **Proof check:** Correct.
- **Lean:** none found.
- **Status:** Conditional (Baker–Wüstholz 1993)
- **Unlocks / leverage:** Necessary condition on cycles.

### unlabeled example near line 3788 — partial cancellation under a two-bit defect
- **Statement:** `w = 011000` against `v = 001001` has `D = 55`, `G = 5`, `Q = 11`.
- **Hypotheses that matter:** none.
- **Dependencies:** none.
- **Paper proof strategy:** Direct computation.
- **Proof check:** Recomputed: `H(w) = 10`, `G = 5`, `Q = 11`. Note `v` is mechanical but not primitive.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Shows balanced coprimality does not extend naively.

### unlabeled thm near line 3824 — anchored denominator and displacement bound, finite part (3804–3862)
- **Statement:** With centered-minimum alignment, `j_k ≤ t_k`, `m = #{k : j_k < t_k}`: `F − H(w) ≥ (m/4)·3^{s−1}`. If `s − 2m ≥ 2` and `ℓ = ⌊(s − 2m − 2)/M⌋` then `G·2^ℓ < s·2^n` and `Q > (δ/s)·2^ℓ`; in all cases `m > (s − 2 − 2L_0)/(2 + 4L_0)` with `L_0 = 1 + log_2(sQ/δ)`.
- **Hypotheses that matter:** Primitive positive-clock word.
- **Dependencies:** rotation identity; anchors have `0 < H_i ≤ s·2^n`.
- **Paper proof strategy:** Some pair of anchors at the mechanical lag agrees for `ℓ` steps.
- **Proof check:** Correct. Tested for `n ≤ 15` (60,328 cases): `j_k ≤ t_k`, the loss bound, `r ≤ 2m`, `M ≤ 2r + R`, `G·2^ℓ < s·2^n`, `Q > (δ/s)2^ℓ`, the displacement bound and anchor caps all hold.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Asymptotic displacement bound; cyclic factor budget.

### unlabeled thm near line 3824 — anchored bound, asymptotic part (3837–3875)
- **Statement:** For unbounded families of primitive positive integral cycles, `m = Ω(n/log n)`; if `δ ≤ 1/2` the minimum is at most `(F/D)(1 − m/(8s))`; if `m ≤ s/4` then `r = Ω(n/log n)`.
- **Hypotheses that matter:** Hypothetical integral cycles.
- **Dependencies:** finite part; Baker–Wüstholz; `s ≥ n/2`.
- **Paper proof strategy:** `Q = 1` gives `L_0 = O(log n)`.
- **Proof check:** Correct.
- **Lean:** none found.
- **Status:** Conditional (Baker–Wüstholz 1993)
- **Unlocks / leverage:** Superseded in strength by the factor-budget bound below.

### unlabeled inequality near line 3896 — mechanical reference packing (3893–3898)
- **Statement:** For distinct positive inputs with parity word at Hamming distance `r` from a rotation of an upper mechanical word, `V = #{x_i ≤ H} ≥ 4`, `k = ⌈2n/V⌉ − 1`, `L = ⌈log_2 H⌉`: `V^2 ≤ 2n(2r + 2k + 2)L`.
- **Hypotheses that matter:** Distinct inputs; open path (boundary charge needed).
- **Dependencies:** parity coding.
- **Paper proof strategy:** Cauchy's inequality selects one lag with many common low starts and few reference mismatches; a surviving pair agrees for `ℓ` steps.
- **Proof check:** Correct. Tested on real orbits (210,276 cases): no violation, minimum slack 80.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Superseded by the factor budget.

### unlabeled consequences near line 3900 — reference distance and prefix excess
- **Statement:** Positive-density polynomial-height visits force `r = Ω(n/log n)`; for subcritical reference clocks, `x_i^2 ≤ 9x_0^2·3^{2·max(0,b_i)}(n+1)`.
- **Hypotheses that matter:** Low-visit density is assumed, not proved.
- **Dependencies:** preceding inequality; `(1 + 1/(3x))^2 ≤ 1 + 1/x`.
- **Paper proof strategy:** Substitute; bound the squared correction product by `n+1` using distinctness.
- **Proof check:** Both derivations are correct. Seed 3 does have parity word `110001`; that it refutes dropping the boundary charge was not re-derived.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** None downstream.

### unlabeled inequality near line 3921 — mechanical factor budget (3902–3932)
- **Statement:** For distinct positive inputs at Hamming distance `r` from any mechanical factor, `ℓ = ⌈log_2 H⌉ ≤ n`, `P_ℓ(e) = (ℓ+1)·Σ_{k≤e} C(ℓ,k)`: `(e+1)(V − ℓ + 1 − P_ℓ(e)) ≤ ℓr`. If `H ≤ n^A`, `V ≥ cn` then `liminf r/n ≥ pc` for `p` with `A·H_2(p) < 1`.
- **Hypotheses that matter:** Distinct inputs; low-visit density assumed.
- **Dependencies:** parity coding; at most `ℓ+1` mechanical factors of length `ℓ` per reference.
- **Paper proof strategy:** Low starts have distinct factors; those with at most `e` mismatches number at most `P_ℓ(e)`; the rest charge `e+1` mismatches each.
- **Proof check:** Correct. Tested on orbits (110,070 cases; weak test because `P_ℓ` is large).
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** High as a pattern (leverage lemma 4); cyclic version below.

### unlabeled claim near line 3944 — cyclic factor budget and `liminf m/s ≥ 1/257` (3934–3961)
- **Statement:** For a primitive positive-clock rational word, `(e+1)(s − m − P_ℓ(e)) ≤ ℓr ≤ 2ℓm` with `ℓ` the bit length of `⌊sQ/δ⌋`; on any unbounded family of primitive positive integer cycles, `liminf m/s ≥ 1/257`.
- **Hypotheses that matter:** Hypothetical integer cycles (`Q = 1`).
- **Dependencies:** factor budget; anchors; Lagarias 2009 Lemma 2.2(i) (`δ ≥ (log 3)·n^{-13.3}/2400`).
- **Paper proof strategy:** `ℓ ≤ 14.3·log_2 n + O(1)`, `p = 1/128`, `14.3·H_2(1/128) < 1`.
- **Proof check:** Arithmetic correct (`14.3·H_2(1/128) = 0.9426`; `(e+1)/ℓ > 1/128` gives `m/s ≥ 1/257`).
- **Lean:** none found.
- **Status:** Conditional (Lagarias 2009, Lemma 2.2, resting on Rhin's irrationality measure)
- **Unlocks / leverage:** Necessary condition on cycles.

### unlabeled claim near line 3970 — mechanical extremum limit and `liminf h ≥ 1/141` (3963–3996)
- **Statement:** `F/D = W_f/(3(e^τ − 1))` with `W_f → 1/(2·log 2)`; on unbounded families of positive integer cycles `(C/n)(F/D) → 1/(6·log 3)`; and `liminf h ≥ 1/141` for `h = #{x_i > 3L}/n`.
- **Hypotheses that matter:** Hypothetical integer cycles.
- **Dependencies:** weighted equidistribution of `{kn/s}`; shell charging inequality with `p_s = 1/140`; Lagarias Lemma 2.2 (`L ≤ 400·n^{14.3}/log 3`).
- **Paper proof strategy:** Suffix discrepancy with geometric weights; shell capacity is `o(n)`.
- **Proof check:** Arithmetic correct (`14.3(H_2(1/140) + 1/140) = 0.9772 < 1`).
- **Lean:** none found.
- **Status:** Conditional (Lagarias 2009, Lemma 2.2)
- **Unlocks / leverage:** Input to the uniform deficit.

### unlabeled claim near line 4014 — uniform relative deficit below the mechanical extremum (3998–4025)
- **Statement:** `LC/n ≤ 1/(6·log 3) − (3^h − 1)/(18·log 3) + (5/18)D_n`, hence `limsup L/(F/D) ≤ 1 − (3^{1/141} − 1)/3 ≈ 0.99739266` on unbounded families of primitive positive integer cycles.
- **Hypotheses that matter:** Hypothetical integer cycles.
- **Dependencies:** preceding entry; phase discrepancy; reciprocal telescope.
- **Paper proof strategy:** Layer-cake integration of the selected envelope.
- **Proof check:** Arithmetic re-derived; the constant is `0.997392…`.
- **Lean:** none found.
- **Status:** Conditional (Lagarias 2009, Lemma 2.2)
- **Unlocks / leverage:** Asymptotic necessary condition; not a period exclusion.

---

## D. A height restriction past the parity coding length (4027–4272)

### thm:mixedvisits — return images below the entropy exponent (4036–4043; proof 4181–4189)
- **Statement:** For `k ≥ 18J`, `J = ⌈log_2 H⌉`: `|R_H(k)| ≪_Q H^{α−0.000034}` and `|D_H(k)| ≪_Q H^{α−0.000033}`, with `α = H_2(log_3 2)`. The latter bounds distinct visits to the box on any one trajectory and the union of periodic numerators in the box.
- **Hypotheses that matter:** `Q` fixed positive odd; `J` sufficiently large with an ineffective threshold.
- **Dependencies:** `thm:mixedseeds` (`M = 1`); auxiliary halving iteration from the proof of `thm:threetargets` (1736–1743); definitions of `R_H`, `D_H` (Sections `sec:visitpacking`, `sec:paired`); Evertse Thm 2 through `lem:mixedseparation`.
- **Paper proof strategy:** Paths staying above `2^{(1−η)J}` are counted by `thm:mixedseeds`; the others enter a smaller box with at least `16L` steps left and are counted by the auxiliary iteration; `|D_H(t)| ≤ (t+1)|R_H(t)|`.
- **Proof check:** Followed in full; no flaw. Constants re-derived: `0.949η − 0.051/2^{16} = 0.0000372 > 0.000034` at `η = 0.00004`; `(α + e)(1 − 0.6e) ≤ α + e/2`; `0.6λp < 1/2`.
- **Lean:** no statement of the theorem. Ingredients only: parity coding (`ParityCoding.scalar_parity_prefix_dvd`, `:46`), and the `MixedDigits` lemmas listed under `lem:mixedseparation` and `eq:mixedmart`.
- **Status:** Conditional (Evertse 1984, Theorem 2; ineffective)
- **Unlocks / leverage:** Superseded numerically by `cor:mixedlate`.

### thm:mixedseeds — restricted seeds with prescribed residues (4050–4058; proof 4157–4179)
- **Statement:** With `d = ⌈J/800⌉`, `n = J + d`, `M ≤ 2^{d/64}`, `gcd(M,6Q) = 1` and prescribed `x ≡ a`, `T_Q^n x ≡ b (mod M)`: the number of `1 ≤ x ≤ H` with `T_Q^i x ≥ x` for `1 ≤ i ≤ n` is `≪_Q M^{-2}H^{α−0.000054}`; the number of `|x| ≤ H` with `|T_Q^i x| ≥ 2^{(1−0.00004)J}` for `0 ≤ i ≤ n` is `≪_Q M^{-2}H^{α−0.000034}`.
- **Hypotheses that matter:** Upper bounds only; large `J`; ineffective constants.
- **Dependencies:** `lem:mixedmass`; Fejér kernel; Bernoulli word weights.
- **Paper proof strategy:** A Fejér-type majorant localizes `z/2^n`; the character expansion of the carry residue costs `1/M`; `lem:mixedmass` bounds the Bernoulli mass at each count `s ≥ 0.62n`; the height condition forces `s ≥ pn − pηJ − O(1)`.
- **Proof check:** Followed in full; no flaw. Re-derived: `e^{8·0.46·350/169} = 2041 > 1900`; penalty `< 0.0000066J`; height saving `(1−α)d ≥ 0.0000625J`; net `0.0000354 > 0.000034` (`η = 0.00004`) and `0.0000559 > 0.000054` (`η = 0`).
- **Lean:** none for the theorem; see ingredients below.
- **Status:** Conditional (Evertse 1984, Theorem 2)
- **Unlocks / leverage:** Core of `thm:mixedvisits`, `cor:mixedlate`, `cor:mixedpair`.

### eq:mixedphase — phase for the starting integer and its digits (4062–4085)
- **Statement:** With `z = (r − a)M^{-1} mod 2^n`, swapping a mixed pair `10 → 01` at `j` changes the argument of `e(kz/2^n + l·C(w)/M)` by the phase `h_j` of `eq:mixedphase`; along disjoint pairs `D_j = 4h_j − 3^{b_j}h_{j+2} ∈ {−6,…,6}`.
- **Hypotheses that matter:** Centered representatives; `gcd(M,6Q) = 1`.
- **Dependencies:** `r = −Q·3^{-s}C(w) mod 2^n`; the swap adds `2^j3^{s−S_j−1}` to the carry.
- **Paper proof strategy:** Direct computation; integrality from the modular inverses.
- **Proof check:** Correct.
- **Lean:** none. `MixedDigits.Path` (`MixedDigits.lean`) takes the cleared recurrence `4h_i = 3^{b_i}h_{i+1} + P·d_i` as a hypothesis; the derivation from `eq:mixedphase` and the digit range are not formalized.
- **Status:** Paper-only
- **Unlocks / leverage:** High: the missing bridge between `MixedDigits` and the analytic argument (leverage lemma 5).

### lem:mixedseparation — digits determine the frequency pair (4087–4107)
- **Statement:** For large `J`, the internal digits of a block determine `(k,l)` among `|k| ≤ M·2^d`, `l mod M`, provided the transitions contain at least `0.68d` ones and the first position `j` has `n − j ≥ 2d`.
- **Hypotheses that matter:** `J` large (ineffective); `M ≤ 2^{d/64}`.
- **Dependencies:** Evertse 1984, Theorem 2 (13)–(14) over `Q` with places `∞, 2, 3`, exponent `10^{-6}`.
- **Paper proof strategy:** Equal digit records give `3^B ∣ t` with `|t| < M·2^{n−j}`; if `Δk ≠ 0`, the integers `U = M·3^{S_j+1}t` and `V = −QMΔk − U` violate the two-term inequality.
- **Proof check:** Followed in full; no flaw. Re-derived `0.68·log_2 3 = 1.0778 > 1.07` and `1.07 − 17/16 = 0.0075 > 4·801·10^{-6}`. The form used, `R(U)R(V)|U+V| ≥ c·W^{1−ε}` for nonzero integers with `U + V ≠ 0`, follows from the standard statement after removing common factors. I did not fetch the paper to confirm the equation numbers.
- **Lean:** `MixedDigits.telescope` (`:14`) and `MixedDigits.recover` (`:26`): equal digit records on a path give `3^{Σb} ∣ h_0 − g_0`. This is the `3^B ∣ t` step only.
- **Status:** Conditional (Evertse 1984, Theorem 2)
- **Unlocks / leverage:** The single external input of the whole section.

### eq:mixedmart — supermartingale and digit energy (4109–4125)
- **Statement:** `E[Z^2·exp(8q·Σρ_j^2)] ≤ 1` for `Z = ∏|cos(πh_j)|^{1[b_j=1]}`, `q = 2p(1−p)`, `ρ_j = min(|h_j|, 1/4)`; each nonzero digit has `1 ≤ 4ρ_j + 9ρ_{j+2}`, so `1[D_j ≠ 0] ≤ 52ρ_j^2 + 117ρ_{j+2}^2` and the digit support is at most `169·Σρ_j^2`.
- **Hypotheses that matter:** Independent Bernoulli-`p` bits before any count constraint.
- **Dependencies:** `1 − q·sin²(πh) ≤ exp(−8qρ^2)`.
- **Paper proof strategy:** `h_j` is known before `b_j` is read; chord bound for sine; Cauchy–Schwarz.
- **Proof check:** Correct.
- **Lean:** `MixedDigits.step` (`:44`): `d ≠ 0` ⟹ `4P ≤ 4·clip h + 9·clip g`. `local_energy` (`:59`): `[d ≠ 0]·16P^2 ≤ 52·clip(h)^2 + 117·clip(g)^2`. `energy` (`:75`): `Σ[d_i ≠ 0]·16P^2 ≤ 169·Σclip^2`. These prove the digit-energy part in cleared integer form. The supermartingale inequality is not formalized.
- **Status:** Partial
- **Unlocks / leverage:** `lem:mixedmass`.

### lem:mixedmass — total character mass at a fixed count (4127–4153)
- **Statement:** For independent Bernoulli-`p` bits and every `s ≥ 0.62n`: `Σ_{|k|≤M2^d}Σ_{l mod M}|E[1_{S_n=s}·e(kz/2^n + l·C(w)/M)]| ≤ n(1 + 12e^{−8qR/169})^{n/(4R)}`, `R = 350`, for large `J`.
- **Hypotheses that matter:** `J` large.
- **Dependencies:** `eq:mixedmart`; `lem:mixedseparation`; Hölder; `C(uv) = 3^{s(v)}C(u) + 2^{|u|}C(v)`.
- **Paper proof strategy:** Split after the `⌊s/2⌋`-th one; on each part form `R` disjoint blocks with `≥ 0.68d` ones; Hölder over the frequency rectangle with digit injectivity.
- **Proof check:** Followed in full; no flaw (`350(0.68d + 4) + 2d + O(1) < 0.31n`).
- **Lean:** none for the lemma.
- **Status:** Conditional (Evertse 1984, Theorem 2, through `lem:mixedseparation`)
- **Unlocks / leverage:** `thm:mixedseeds`.

### cor:mixedlate — the abstract's bound `O(H^{α−0.000055})` (4193–4213)
- **Statement:** For `k ≥ 81J`, `|R_H(k)|` and `|D_H(k)|` are `O_Q(H^β)`, `β = α − 0.000055`; the same holds for distinct visits of one orbit to the box and for the union of periodic states in the box.
- **Hypotheses that matter:** `Q` fixed; implied constant ineffective.
- **Dependencies:** high-path case of `thm:mixedseeds` (`η = 10^{-6}`, `M = 1`); the auxiliary iteration from `thm:threetargets`; `|D_H(t)| ≤ (t+1)|R_H(t)|`.
- **Paper proof strategy:** Recursion `|R_{2^L}(k)| ≤ C·2^{(α−0.0000552)L} + Σ_{i≤n_L}|R_{2^{L'}}(k−i)|` over 64 levels, then the auxiliary estimate at the leaves.
- **Proof check:** Followed in full; no flaw. Re-derived `0.0000625 − 0.0000066 − 0.8·0.64·10^{-6} = 0.00005539 > 0.0000552`; `(α + 0.051·2^{-16})(1 − 10^{-6})^{64} < α − 0.0000552`; time budget `64·n_J + 16J ≤ 81J`; `O(J^{64})` terms absorbed by `0.0000002J`.
- **Lean:** none for the corollary. Dependency chain in Lean: `MixedDigits.telescope/recover/step/local_energy/energy` and parity coding only.
- **Status:** Conditional (Evertse 1984, Theorem 2)
- **Unlocks / leverage:** Headline quantitative claim of the abstract.

### cor:mixedpair — residue-pair restrictions at one lag (4215–4238)
- **Statement:** For one trajectory or all periodic numerators, `V` the distinct states with `|x| ≤ H`, lag `n = J + ⌈J/800⌉`, allowed `M`, and a set `B` of residue pairs with `θ = |B|/M^2`: `#{x ∈ V : (x mod M, T_Q^n x mod M) ∈ B} ≪_Q H^β·θ^{0.65}`.
- **Hypotheses that matter:** As above.
- **Dependencies:** `thm:mixedseeds` with `η = 10^{-6} + 0.7u`; `cor:mixedlate`.
- **Paper proof strategy:** Sum the seed bound over allowed pairs; charge starts with a lower visit once, using injectivity of forward shifts.
- **Proof check:** Correct (`1 − 0.5·0.7 = 0.65`; `0.7β > 0.65`; `θ ≥ 2^{-2d/64}`).
- **Lean:** none found.
- **Status:** Conditional (Evertse 1984, Theorem 2)
- **Unlocks / leverage:** None downstream.

### thm:mixedlimit — joint limit for start and endpoint (4244–4270)
- **Statement:** For a uniform word with `s = ⌊pn⌋` or `⌈pn⌉` ones conditioned on `E = {S_j − pj ≥ min(0, s − pn) ∀j}`, with representative `x ∈ [1, 2^n]` and `y = T_Q^n x`: `Pr(x/2^n ∈ I, x ≡ a, y ≡ b mod M | E) → |I|/M^2` for fixed `M` coprime to `6Q`. In the ceiling case `E` may be replaced by actual no descent.
- **Hypotheses that matter:** Fixed `M` and `I`; a limit, no rate.
- **Dependencies:** `lem:mixedseparation` (Evertse with a smaller exponent); `eq:mixedmart`; `cor:minbarrier`'s proof (Baker–Wüstholz) for the last sentence.
- **Paper proof strategy:** Free a central interval; bound `Pr(E' \ E)`; inside, the digit record is nonzero on `A` blocks so `E Z ≤ e^{−cA} + o(1)`; character criterion.
- **Proof check:** Lighter pass. The outline is coherent and I found no error, but the stopping-time bound and the adaptation of `lem:mixedseparation` to fixed `M, k` were not re-derived in detail.
- **Lean:** none found.
- **Status:** Conditional (Evertse 1984, Theorem 2; Baker–Wüstholz for the no-descent clause)
- **Unlocks / leverage:** None downstream.

### unlabeled finite test near line 4272 — endpoint agreement modulo 385
- **Statement:** For `n = 22k`, `s = 14k`, `385 ∣ 3^s − 2^n`; for `n = 154` the prefix test and count leave 19,341 starts below `2^{32}`, of which 46 agree mod 385, and all 385 differences occur.
- **Hypotheses that matter:** `Q = 1`.
- **Dependencies:** `experiments/seed_endpoint.py` with a compiled enumerator.
- **Paper proof strategy:** Exact enumeration.
- **Proof check:** `3^{14} − 2^{22} = 588665 = 385·1529` confirmed. The counts 19,341 and 46 were not reproduced (the script needs a compiled executable).
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Illustration.

---

## E. Edit-robust factor budgets and joint congruences (4274–4327)

### unlabeled bound near line 4279 — size of the edit-and-cut language (4275–4283)
- **Statement:** Factors of cost `≤ e` (edits plus piece boundaries) against concatenations of mechanical words number at most `P_l(e) = (2e+1)(Σ_{j≤e}C(l+e,j))·4^{e+1}·⌈1 + (l+e)/(e+1)⌉^{3(e+1)}·(Σ_{j≤e}C(2l+e,j)2^j)`; the sum of costs of all nonwrapping length-`l` factors is at most `lE`.
- **Hypotheses that matter:** none.
- **Dependencies:** at most `4(k+1)^3` mechanical factors of length `k` (coarse form of the classical finite Sturmian count); AM–GM; Vandermonde.
- **Paper proof strategy:** Count lengths, cut positions, pieces and edit scripts separately.
- **Proof check:** Correct (deliberate overcount).
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Edit capacity theorem.

### unlabeled thm near line 4285 — edit and cut capacity (4285–4300)
- **Statement:** For `n` distinct positive inputs, `V` of them `≤ H`, `l = ⌈log_2 H⌉ ≤ n`, `0 ≤ e ≤ l`: `(e+1)(V − l + 1 − P_l(e)) ≤ lE`. If `V ≥ cn` and `H ≤ n^A` then `E = Ω(n)`.
- **Hypotheses that matter:** Distinct inputs; low-visit density assumed.
- **Dependencies:** parity coding; entropy bound `log_2 P_l(⌊pl⌋)/l ≤ f(p) + o(1)`.
- **Paper proof strategy:** Same charging as the mechanical factor budget.
- **Proof check:** Correct. `f(p)` re-derived term by term (`2p + p = 3p`).
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Edit corollary; instance of leverage lemma 4.

### unlabeled inequality near line 4308 — joint congruence budget (4302–4310)
- **Statement:** `x_u ≡ x_v (mod m)` is the congruence `Aa + B ≡ 0` with `A = 2^u3^{S_v} − 2^v3^{S_u}`, `B = Q(2^uC_v − 2^vC_u)`; the joint admissible count is `M/lcm_j d_j` or 0; if `H ≤ M·2^l` then `(e+1)(V_R − Σ_{f∈B_l(e)} b(f)) ≤ lE`. Example: `f = 000` mod 5 at offsets 2, 3 has joint fraction `1/5`, realized by 40, 20, 10, 5.
- **Hypotheses that matter:** Odd moduli.
- **Dependencies:** affine prefix equations; CRT.
- **Paper proof strategy:** Linear congruences in the starting residue; same charging.
- **Proof check:** Correct; example confirmed.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** None downstream.

### unlabeled cor near line 4312 — relative extremal minimum under edits (4312–4326)
- **Statement:** For an unbounded family of primitive positive integer cycles, `limsup L/(F/D) ≤ 3072·limsup E/n`.
- **Hypotheses that matter:** Hypothetical cycles.
- **Dependencies:** `F/D ≥ 1/[6(e^τ − 1)]`; `e^τ − 1 ≤ O/(3s)`; `4O ≤ 3R`; edit capacity with `p = 1/1024`; Lagarias 2009 Lemma 2.2(i).
- **Paper proof strategy:** `L/(F/D) ≤ 3(V(KL)/n + 1/K)` and `V(KL)/n ≤ 1024·E/n + o(1)`.
- **Proof check:** Correct. `f(1/1024) = 0.055566 < 62/1024 = 0.060547` and `15f = 0.8335 < 1` recomputed; `4O ≤ 3R` re-derived from the reciprocal increments.
- **Lean:** none found.
- **Status:** Conditional (Lagarias 2009, Lemma 2.2)
- **Unlocks / leverage:** Necessary condition only.

---

## F. Shell crossings and the joint distribution of phase and residues (4329–4495)

### unlabeled identities near line 4340 — shell-exit rule and phase recursion (4331–4345)
- **Statement:** For `h ≤ x < 3h` the even step leaves the shell iff `x < 2h` and the odd step iff `x ≥ 2h`; hence `X = Σ|a_i − b(θ_i)|`, `θ_{i+1} = Rθ_i + ε_i`, and `Σε_i ≤ (1 + ln n)/(3·ln 3)` for distinct positive inputs.
- **Hypotheses that matter:** `Q = 1`; distinct inputs for the last bound.
- **Dependencies:** none.
- **Paper proof strategy:** Integer thresholds; harmonic sum.
- **Proof check:** Correct.
- **Lean:** `ShellCrossing.crosses_iff` (`ShellCrossing.lean:18`): for `h ≤ x < 3h`, `crosses h x ↔ x%2 ≠ (if x < 2h then 1 else 0)`, for any integer `h`. The formula for `X`, the phase recursion and the harmonic bound are not formalized.
- **Status:** Partial
- **Unlocks / leverage:** Setup of `thm:shelljoint`.

### thm:shelljoint — quantitative joint law of phase and residue (4347–4462)
- **Statement:** For `m ≥ 2` coprime to 6 and `ρ = X/n + n^{-1/40}` small, uniformly in the start, the modulus and the arc `I`: `Σ_r|#{i<n : θ_i ∈ I, x_i ≡ r}/n − |I|/m| ≪ √m·exp(−c·log log(1/ρ)/m^2) + 1/log(1/ρ)`.
- **Hypotheses that matter:** Few shell crossings (`X` small relative to `n`); not established on any orbit.
- **Dependencies:** Lagarias 2009 Lemma 2.2 (`q' ≤ 1200·q^{13.3}`); dyadic martingale differences.
- **Paper proof strategy:** Smooth the empirical measure; approximate skew-product invariance `eq:skewres`; at each convergent scale two adjacent arcs carry words differing by one swap, which translates residues by a unit and gives `‖v‖ ≤ m‖P_+v − P_−v‖`; a weighted recursion over `K ≫ log log(1/ρ)` scales.
- **Proof check:** Followed in full; no flaw. Checked: the swap at an interior cut flips bits `(i−1, i)`; spacing `> 1/(2q)` and gaps `≤ 9/q` after omitting end cuts; `|U|/|B| ≤ 512`; the telescoped sum `(λ−1)S − H_1 + λ^{-K}H_{K+1}`; `q_iρ ≤ 2^{i−K+1}`.
- **Lean:** none beyond `ShellCrossing.crosses_iff`.
- **Status:** Conditional (Lagarias 2009, Lemma 2.2)
- **Unlocks / leverage:** `cor:mixedatoms`.

### cor:mixedatoms — atoms modulo `2^a3^b` (4464–4495)
- **Statement:** If `X = o(n)`, then for fixed `a ≥ 0`, `b ≥ 1`, `h = ⌈b/p⌉`, the limiting law mod `2^a3^b` has exactly `a + h` atoms, given by the arcs with cuts `{jp}`, `1 − h ≤ j ≤ a`, with masses the arc lengths; conditional on an atom each fixed modulus coprime to 6 is uniform.
- **Hypotheses that matter:** `X = o(n)`.
- **Dependencies:** `thm:shelljoint`; rotation code has no `00`.
- **Paper proof strategy:** The next `a` bits fix the dyadic residue; the previous `h` bits fix the ternary residue; conversely the residue pair determines the `h − 1 + a` bits.
- **Proof check:** Correct. The combinatorial part was tested for `a ≤ 4`, `b ≤ 4`: exactly `a + h` residue pairs, in bijection with the code words.
- **Lean:** none found.
- **Status:** Conditional (through `thm:shelljoint`)
- **Unlocks / leverage:** None downstream.

---

## G. Arithmetic tensor geometry of orbit observations (4497–4565)

### unlabeled claims near line 4500 — three observations and the label count (4499–4510)
- **Statement:** For `V` distinct inputs `≤ H`, length-`l` future words and past words with at least `⌈log_3 H⌉` ones are each injective; a complete trace mod `m` with `b` blind positions has at most `2^b` compatible future words, so at least `V/2^B` trace labels occur.
- **Hypotheses that matter:** `Q = 1`; both windows exist; `m` coprime to 6.
- **Dependencies:** parity coding; ternary endpoint divisibility; `thm:blindtrace`.
- **Paper proof strategy:** Divisibility of differences by `2^l` and by `3^{⌈log_3 H⌉}`.
- **Proof check:** Correct.
- **Lean:** ingredients exist: `ParityCoding.scalar_parity_prefix_dvd` (`:46`), `PairedWindows.incoming` (`PairedWindows.lean:165`: identical incoming word ⟹ `3^{visits} ∣ O y b − O x b`), `TraceRecovery.fiber_card` (`:72`). The injectivity conclusions and the count `M ≥ V/2^B` are not assembled. `ShellCrossing.common_gap` (`:79`) and `ambiguous_spacing` (`:91`) are the blind-spacing bound of the companion research note.
- **Status:** Partial
- **Unlocks / leverage:** Input to the tensor application.

### unlabeled bound near line 4524 — wire-cost lower bound from the planar tensor theorem (4512–4536)
- **Statement:** The observation tensor restricts to the diagonal `D_M`, on which the planar spectral functionals take value `(3/2)·log_2 M`; for `D_M = Z + G + E` with the stated error structure, `W ≥ (3/2)log_2 M − (3/2)log_2 K − (3γ·log_2 M + (3/2)log_2 3)/(1 − γ)`.
- **Hypotheses that matter:** Requires an independently forced low-cost representation, which the text says it does not supply.
- **Dependencies:** `[arithtensor]`: "OpenAI, Arithmetic tensor geometry, December 11, 2026 edition", an unrefereed preprint.
- **Paper proof strategy:** Quote the external two-error bound with `M^3` entries and half-perimeter `3/2`.
- **Proof check:** The substitution is formally consistent. I could not check the external theorem or that its hypotheses are met; the manuscript says the application is not independently verified.
- **Lean:** none found.
- **Status:** Conditional (external preprint `[arithtensor]`, unverified)
- **Unlocks / leverage:** None; no contradiction is derived.

### unlabeled remark near line 4538 — weighted shell excursions note
- **Statement:** `research/Weighted-shell-excursions.md` proves an asymptotic restriction on the minimum of hypothetical primitive positive cycles using the 2018 Bondareva–Luchin–Salikhov linear-form estimate.
- **Hypotheses that matter:** Stated in the note, not in the manuscript.
- **Dependencies:** external estimate; the research note.
- **Paper proof strategy:** Not given in the manuscript.
- **Proof check:** Not audited; the proof lies outside the manuscript.
- **Lean:** none found.
- **Status:** Conditional (Bondareva–Luchin–Salikhov 2018; proof in a research note)
- **Unlocks / leverage:** None in this range.

### unlabeled formula near line 4549 — normal form after relabelling (4544–4565)
- **Statement:** Up to local permutations the tensor is `Σ_wΣ_{j≤r_w} e_{w,j}⊗e_{w,j}⊗e_w`, with unit-triangle value `(3/2)·log_2 Σ_w r_w^{2/3} = log_2 V + (1/2)H_{2/3}((r_w/V)_w)`; only the multiplicities matter.
- **Hypotheses that matter:** The two injective labels above.
- **Dependencies:** compatible spectral functionals of `[arithtensor]`.
- **Paper proof strategy:** Block direct sums; additivity of the exponentiated functional.
- **Proof check:** The algebraic identity is correct. The value of the functional depends on the external preprint.
- **Lean:** none found.
- **Status:** Conditional (external preprint `[arithtensor]`)
- **Unlocks / leverage:** Shows the tensor carries no information beyond multiplicities.

---

## H. A sharp exponent for complete traces (4567–4672)

### thm:sharp_trace — upper bounds (4569–4650)
- **Statement:** For positive starts `x, y ≤ H`, `l = ⌈log_2 H⌉`, whose complete traces through time `l` agree mod `m ≥ 5` coprime to 6 while `x_l ≠ y_l`: `m = O(H^{1/(1+p)})`; with exactly two parity disagreements `m = O_ε(H^{1/(3p)+ε})`; with at least three `m = O_ε(H^{2/(2+3p)+ε})`.
- **Hypotheses that matter:** `Q = 1`; constants ineffective; no cap on later states.
- **Dependencies:** Subspace Theorem in the form of Evertse 1984, Theorem 4; gap carry bounds.
- **Paper proof strategy:** One disagreement is elementary: `m·2^l < 3^{t+1}(H+1) ≤ 3(H+1)(H/m)^{1/p}`. For two or more, the triple `(U,V,R)` with linear forms at `∞, 3, 2` has small product; a fixed relation forces `F:G = L:M`; a second two-dimensional application contradicts `v_2(P/Q) = d → ∞`.
- **Proof check:** Followed in full; no flaw. Checked: the linear forms are independent; `Π ≪ H^{1/p}/m^3` and `H^2/m^{2+3p}`; determinant `3(L − M)`; `v_2(P/Q) = d`; both refined exponents are below `1/(1+p)`.
- **Lean:** `TraceRecovery.first_conflict` (`TraceRecovery.lean:36`): for odd `m`, `0 < x, y ≤ m·2^d`, same trace through `d`, `x ≠ y`: there is a first parity disagreement `k < d` with `x − y = m·2^k·t`, `t` odd, and `m ∣ Z(O x k)`, `m ∣ Z(O y k)`. This is the opening step only. No exponent bound is formalized.
- **Status:** Conditional (Subspace Theorem, Evertse 1984, Theorem 4)
- **Unlocks / leverage:** Self-contained result; the one-disagreement case is elementary and formalizable.

### thm:sharp_trace — lower-bound construction (4652–4665)
- **Statement:** For `t ≥ 2`, `q = 3^t`, suitable `D = 2^d` and odd `m ∈ [q/2, 2q)` with `mD ≡ −1 (mod q)`, the starts `2^tA' − 1`, `2^tB' − 1` at height `H = 2^tD` agree mod `m` along the whole trace with different outputs, and `m ≍ H^{1/(1+p)}`.
- **Hypotheses that matter:** Composite `m` allowed; infinitely many `H`, not all.
- **Dependencies:** none.
- **Paper proof strategy:** Explicit construction with one parity disagreement after `t` odd steps.
- **Proof check:** Implemented for `t = 2..24`: all constraints hold (`m` odd in range, `0 < B' < A' ≤ D`, starts `≤ H`, traces agree for `l = t + d` steps, outputs differ); `m/H^{1/(1+p)} ∈ [0.05, 0.31]`.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Shows the first exponent is sharp.

### unlabeled example near line 4669 — 559 and 427 modulo 11
- **Statement:** 559 and 427 agree mod 11 through ten steps with outputs 3590 and 917.
- **Hypotheses that matter:** none.
- **Dependencies:** none.
- **Paper proof strategy:** Direct iteration.
- **Proof check:** Confirmed (single parity disagreement at step 2).
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Illustration.

---

## I. Transition tensors and closed modular walks (4674–4904)

### unlabeled claims near line 4685 — alternating congruences (4676–4691)
- **Statement:** An alternating pair through a common output multiplies `2r + 1` by three; comparing the blocks `01` and `10` gives `3r + 2 ≡ 3v + 1 (mod m)`; every closed alternating walk of `k` such pairs forces `m ∣ k`, with the converse on unrestricted support.
- **Hypotheses that matter:** `m` coprime to 6; `Q = 1`.
- **Dependencies:** none.
- **Paper proof strategy:** Direct congruences.
- **Proof check:** Correct.
- **Lean:** `Transition.gap_edge` (`Transition.lean:52`): `Edge m x y → m ∣ 3·Z x − Z y`; `walk` (`:57`); `edge_iff` (`:33`); `swap_walk` (`:142`): `m ∣ 3x_0 + k − 3x_k`; `swap_cycle` (`:156`): closed ⟹ `m ∣ k`; `swap_cycle_iff` (`:214`): for `m` odd, `3 ∤ m`, a closed alternating walk of `k` pairs from any class exists iff `m ∣ k`. These match the claims.
- **Status:** Verified
- **Unlocks / leverage:** Low; relations among transitions, not time iteration.

### unlabeled formula near line 4696 — determinant of the transition pencil (4693–4706)
- **Statement:** Up to sign, `det(sE + tO) = ∏_U(s^{|U|}∏_{r∈U}e_r + (−1)^{|U|−1}t^{|U|}∏_{r∈U}o_r)` over orbits `U` of `F(r) = 3r+1`; two lawful tensors with equal input and output counts have odd-count difference constant on each `U`, and equal maximal contraction ranks.
- **Hypotheses that matter:** `m` coprime to 6.
- **Dependencies:** none.
- **Paper proof strategy:** After indexing columns by `f_0(r)`, `E` is diagonal and `O` follows `F`; a permutation in the expansion is the identity or `F` on each orbit.
- **Proof check:** Correct; both determinants of `thm:neighbors` reproduce from this formula.
- **Lean:** none found (the "determinant lemma" named in the Conclusions is a different lemma in `Valley.lean`).
- **Status:** Paper-only
- **Unlocks / leverage:** `thm:neighbors`.

### thm:neighbors — two adjacent windows with equal marginals (4708–4747)
- **Statement:** For `m = 5` the first and second 16-step windows from 2954041617 have equal input and output vectors (3,4,4,3,2), parity totals (8,8) and squared Frobenius norm 38, but complex tensor ranks 6 and 5; modulo two the maximal contraction ranks of the `N`th tensor powers are `2^N` and `4^N`. Both words return residue 2 to itself.
- **Hypotheses that matter:** none.
- **Dependencies:** determinant formula; pencil theory for `2 × 5 × 5` tensors.
- **Paper proof strategy:** Explicit counts; rank 5 iff the pencil is diagonalizable; the first pencil has root multiplicity 4 with corank 1; a rank-one correction gives the upper bound 6.
- **Proof check:** Recomputed: states 295737722 and 29607167; `(e_r), (o_r)` as tabulated; vectors, totals and norm; determinants `−64s^4t` and `−4s^5 + 48st^4`; the corrected determinant `−64s^4t + 8t^5` (the added entry is the lawful odd edge at residue 4, since `f_1(4) = 4`); residue 2 returns. Rank arguments and the mod-2 claim (active rows multiply; product contractions attain) checked by reasoning.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Counterexample to monotonicity of a local score; nothing downstream.

### thm:two_branch — few branching residues on short closed walks (4755–4825)
- **Statement:** For a closed modular walk with `W = n − s + s·log_2 3`, `L = log_2 m`: `2W ≤ 3L` implies `b ≤ 2`; `3W + 2 ≤ 4L` implies `b ≤ 1`; the complex tensor rank lies between `V` and `V + b`.
- **Hypotheses that matter:** `m ≥ 5` coprime to 6; labels are free (not tied to residue parity).
- **Dependencies:** `C_{PQ} = 3^{s_Q}C_P + 2^{|P|}C_Q`; `0 ≤ C_P ≤ 2^{|P|−s_P}(3^{s_P} − 2^{s_P})`; parity of `C_P` is the first bit.
- **Paper proof strategy:** A shared-suffix test for two loops at one vertex and a joining-path test for loops at two vertices; case analysis of the 2-in 2-out multigraph on three (or two) marked vertices.
- **Proof check:** Every case re-derived; the list of five cases is complete for connected pairs of permutations of three points; both expansions of `J` agree. Brute force over all `m < 900` coprime to 6 and all closed walks with `2W ≤ 3L` (647,785 walks): `b ≤ 2` always, and `b ≤ 1` when `3W + 2 ≤ 4L`.
- **Lean:** none for the theorem. `AgreementBudget.scaled_carry` (`AgreementBudget.lean:23`) is the orbit-level form of the carry bound; `ResonantClosure.carry_sign` (`:43`) gives `0 ≤ C`.
- **Status:** Paper-only
- **Unlocks / leverage:** `thm:interlace`; formalizable once leverage lemma 1 exists.

### unlabeled claim near line 4827 — closure at the resonant modulus (4827–4834)
- **Statement:** When `m = D = 2^n − 3^s > 1` and `s > 0`, a closed modular walk with these counts exists exactly when a positive integer cycle realizes them, allowing repetition; every modular initial class then closes for the same word.
- **Hypotheses that matter:** `D > 0`, `s > 0`.
- **Dependencies:** `D ∣ C_w` and dyadic coding.
- **Paper proof strategy:** Closure gives `D ∣ C_w` and `x = C_w/D` has the word; conversely reduce a cycle.
- **Proof check:** Correct.
- **Lean:** `ResonantClosure.closed_iff_cycle` (`ResonantClosure.lean:167`): for `0 < oddCount w n` and `0 < D w n`, `Closed (D w n) w n ↔ ∃ x > 0, Realizes w x n`. Also `closed_iff_dvd` (`:162`), `closed_dvd` (`:67`), `quotient_realizes` (`:132`), `realizes_closed` (`:151`). The equivalence is proved per word, which implies the per-count statement. `Walk` puts no parity restriction on representatives, as in the manuscript. The side remark "every initial class closes" is not a Lean statement (immediate from `D ∣ C_w`).
- **Status:** Verified
- **Unlocks / leverage:** Restates the cycle problem; no reduction in difficulty.

### thm:interlace — labelled counts determine the word up to rotation (4837–4890)
- **Statement:** If `s/n ≤ 631/1000` and `m ≥ 3·2^{127n/128}`, the labelled integer transition counts of a single closed modular walk determine its parity word up to cyclic rotation.
- **Hypotheses that matter:** Very large modulus relative to the walk length.
- **Dependencies:** `thm:two_branch`; the three-word carry formula; the integer certificate `experiments/interlace.py`.
- **Paper proof strategy:** An interlaced pair `u, v, u, v` with opposite bits gives four nonzero differences divisible by `m`; a weighted average over the `6^4` selections shows one is below `3·2^{127n/128}`; then the excursion structure is forced.
- **Proof check:** Logic checked. I re-ran `experiments/interlace.py` (output: 1296 certificates) and confirmed its coefficient pairs and inequality match the proof. Independent brute force for `n ≤ 12` (25,621 tensor groups): no two non-rotation words share a tensor under the hypotheses.
- **Lean:** none found; the manuscript says the certificate is not formalized.
- **Status:** Paper-only
- **Unlocks / leverage:** None downstream.

### unlabeled example near line 4893 — 151 and 291 modulo 5
- **Statement:** The first eight steps from 151 and 291 have identical transition tensors mod 5 and both close, yet the words 11100000 and 11000010 are not rotations; neither closes over the integers.
- **Hypotheses that matter:** none.
- **Dependencies:** none.
- **Paper proof strategy:** Direct iteration.
- **Proof check:** Confirmed.
- **Lean:** none found.
- **Status:** Paper-only
- **Unlocks / leverage:** Shows the large-modulus hypothesis in `thm:interlace` is needed.

---

## J. Conclusions and open problems (4906–4911)

### unlabeled summary near line 4909 — conclusions
- **Statement:** The scalar no-cycle problem still requires `D ∤ H` for every relevant word; the companion-denominator bound, strengthened to `r > 10000` by a finite sieve and to `r > 272405660377` with external inputs, does not exclude primitive positive cycles; neither open problem is settled.
- **Hypotheses that matter:** Restates results of earlier sections.
- **Dependencies:** `thm:s4`, `eq:complementdenom`, `thm:ranked` (all outside this range); external verification inputs.
- **Paper proof strategy:** Summary; no new argument.
- **Proof check:** No new mathematical claim. The statements about this range (nothing here excludes cycles or divergence) agree with my reading. The quoted numerical thresholds belong to earlier sections and were not re-audited here.
- **Lean:** not applicable.
- **Status:** Conditional (restates earlier results that use external inputs)
- **Unlocks / leverage:** None.

---

## Formalization-status sentences in the range (checked against the Lean source; not counted above)

| Lines | Manuscript says | Finding |
|---|---|---|
| 3038 | `PrimeCuts` checks the blind split, hidden mismatch, a positive carry with upper bound, common divisibility bounds, the multiplicative form of `eq:reuse`; trace count, Poisson law and asymptotics are paper proofs | Accurate: `same_outputs`, `hidden`, `affine`, `common_bound`, `joint_dvd`, `budget`. |
| 3221 | Finite digit and two common-divisor arguments are in `CarryFrequency` and `WindowDivisors`; analytic estimates are paper proofs | Accurate. |
| 3382, 3474, 3590, 3708, 3801, 3889, 3900, 4024 | The narrow-shell and mechanical results are not kernel-verified | Accurate: no Lean counterpart found. |
| 4272 | `MixedDigits` verifies the finite ternary recovery and energy inequalities; Diophantine and probabilistic results are paper proofs | Accurate. |
| 4327 | Edit-budget arguments are paper proofs | Accurate. |
| 4535 | The tensor application is not independently kernel verified | Accurate. |
| 4899–4904 | `TraceRecovery` and `Transition` verify finite recovery and alternating congruences; the rest are paper proofs; the `thm:interlace` certificate is not formalized | Accurate. |
| 4911 | General reproducibility paragraph | Its claims concern earlier sections; consistent with this range, not re-audited. |

Experiment counts quoted from `.js` scripts (3378, 3469, 3587, 3700, 3791, 3880, 4020, 4327) were not re-run; the scripts exist in `experiments/`.
