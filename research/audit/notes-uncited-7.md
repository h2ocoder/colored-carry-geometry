# Triage of uncited research notes, batch 7 (17 notes left unread by batches 1 and 2)

## Summary

- **Coverage:** 17 of 17 notes have entries; all 17 were read in full (every statement and proof sentence). Proof depth varies and is stated per entry. Only `Drop-elementary-period.md` was followed step by step throughout; the others were checked at triage depth, with spot re-derivations and tests.
- **Classes:** Paper proof, not audited: 13 (`Drop-elementary-period`, `Cycle-prime-growth`, `Cycle-prime-multiscale`, `Cycle-product-band`, `Cycle-product-transfer`, `Cycle-rank-obstruction`, `Drop-factor-bound`, `Drop-factor-counts`, `Drop-factor-ladder`, `Drop-factor-mergers`, `Drop-factor-prefix`, `Drop-first-appearances`, `Drop-first-gap`). Conditional: 1 (`Drop-escape-packing`: Barina `2^71`, the avoidance hypothesis, `Drop-overlap-avoidance.md`). Computation log: 3 (`Drop-factor-pairs`, `Drop-factor-swaps`, `Drop-factor-triangle`). Lean-backed: 0. None of these notes is in the manuscript, and no Lean declaration states any of their claims.
- **Drop-elementary-period.md (load-bearing):** it claims `m < s^20` for the minimum `m` of every positive integer `3x+1` cycle with `s ≥ 2` odd states, with no period cutoff and no computer-verification input. It also claims `lcm(1..d) < 3.025^d` for all `d ≥ 1` and `Λ = N ln2 − s ln3 > 1/(2·10^{949k/50})` (`k` the least odd integer with `10^k ≥ 2s`). The proof uses a Rhin/Beukers-type integral with `P = (x−2)^{7k}(x−3)^{11k}(x−4)^{4k}` (no published bound), a Chebyshev-weight argument for the lcm, and a certified continued fraction of `log₂3` for `s ≤ 2^8192`. I followed every step and re-derived the integrality, sign and size estimates. Every numerical constant was recomputed independently, and the repository checker passes. No error was found, but the margins are very thin (0.06%, 0.003%, 0.02%). Section 5 also depends on `Drop-rational-cycles.md`, which I did not read. This is still not a formal audit.
- **Confirmed errors:** none. Most numerical claims were re-tested: tables, witnesses, constants, the checkers of 8 notes run read-only, and independent scripts. All matched.
- **Unconfirmed concerns:**
  - `Drop-factor-bound` depends on an unaudited elementary two-log bound (`≫ S^{−11}`) in `Drop-reset-height.md`; `Drop-first-appearances` uses the same bound.
  - `Drop-factor-mergers` uses Inselmann (arXiv 2402.03276) Theorem 3.1 in a form I did not check against the paper.
  - `Drop-first-gap` links its prime-number-theorem-in-progressions citation to a Brun–Titchmarsh page (minor).
  - `Drop-factor-ladder` records its own earlier error (`8 ∤ e` corrected to `4 ∤ e`); the corrected statement agrees with my re-derivation.
  - `Cycle-prime-growth` §2 is compressed (sketch).
- **High priority for a full audit:**
  - `Drop-elementary-period.md`: a strong unconditional theorem used by many Drop-* notes.
  - `Cycle-product-band.md`: its `m < 4115 s²` for `s ≤ 2^16384`, and `s < 2^36 ⇒ m < 2^71`, are inputs to about 18 notes. Its automaton-counting code was not read.
- **Medium priority:** `Cycle-prime-growth.md`, `Drop-first-appearances.md` (strong asymptotic theorems with compressed proofs).
- **Low priority:** the other 13 notes.
- No note in this batch claims to prove the Collatz conjecture or to exclude cycles or divergence; each one that bounds hypothetical cycles says it leaves them open. **This file is a triage, not a proof audit.**

This file is a **triage**, not a proof audit. Each entry records one careful first reading: what the note
is, what it claims, what it depends on, and whether anything looked wrong. "Not checked in detail" means
the argument was read but not verified step by step. Quick numerical tests, where made, are named in the
entry; scratch scripts are in `/tmp/claude-0/s/201949378022/scratchpad/notes/notes-uncited-7/` (not part
of the repository). Nothing in these notes proves the Collatz conjecture, and no entry should be read as
saying so. No Lean or lake was run; Lean statements were read in the source only.

Conventions. `T` is the shortened Collatz map; a "cycle" is a hypothetical nontrivial positive integer
cycle of `T` unless an entry says otherwise; `N` (or `n`, `k`) its period, `s` its number of odd states,
`m` its minimum, `Λ = N ln 2 − s ln 3`.

## Entries

### Drop-elementary-period.md (270 lines)
- **Kind:** proof note with an exact checker (`experiments/drop_elementary_period.py`, 161 lines).
- **Subject:** An elementary (Baker-free, verification-free) lower bound for `Λ = N ln2 − s ln3`, and from it an explicit upper bound for the minimum of any positive integer Collatz cycle in terms of its odd count; plus an application to the "avoidance family" of `Drop-rational-cycles.md`.
- **Main claims:**
  1. Theorem (l. 17–20): every positive integer cycle of `T` (one step per halving) with `s ≥ 2` odd states has minimum `m < s^20`. No hypothesis on period, no computer-verification input. (`s ≥ 2` is exactly "nontrivial": `s = 1` forces `x = 1/(2^N−3)`, i.e. the cycle {1,2}.) [proved in note + exact finite checks]
  2. Separation lemma (l. 48–55): for all positive integers `s, N` with `2^N > 3^s`, with `k` the least odd integer with `10^k ≥ 2s`, `Λ > 1/(2·10^{949k/50})`; hence `Λ > 1/(2(200s)^{18.98})`. [proved in note + exact numeric checks]
  3. (l. 146–202) `lcm(1,…,d) < 3.025^d` for every `d ≥ 1` (more precisely `ψ(y) < y ln 3.025` for real `y ≥ 1`). [proved in note: sieve check to 10^6, Chebyshev-type argument beyond]
  4. (l. 204–235) For `2 ≤ s ≤ 2^8192`: `|N − s log₂3| > 1/(8230 s)`, hence `m < 4115 s²`. [proved in note + certified continued-fraction computation: 4748 partial quotients of `log₂3`, maximum 8228]
  5. (l. 237–261) The integer members of the avoidance family (`s = 2n`, `N = 3n+b`, `Δ | 5(9^p − 8^p)`) do not exist. [proved in note, given the divisibility condition taken from `Drop-rational-cycles.md`, which I did not read]
- **External inputs:** none beyond classical facts: Chebyshev's weight function `f(t)=⌊t⌋−⌊t/2⌋−⌊t/3⌋−⌊t/5⌋+⌊t/30⌋` (values 0/1, period 30), elementary Stirling bounds for `ln ⌊u⌋!`, the standard continued-fraction facts (best approximation, `|q_nα − p_n| > 1/(q_n + q_{n+1})`), and the atanh series for logarithms. The method (an integral `∫ P(x)/x^{d+1}` with `P=(x−2)^{7k}(x−3)^{11k}(x−4)^{4k}` producing a small linear form in `ln(3/2)`, `ln(4/3)`) is of Rhin / Beukers type but no published bound is used. Section 5 uses the divisibility condition from `Drop-rational-cycles.md` (uncited note, not read here). The note mentions but explicitly does not use `Cycle-odd-range.md` (Baker-type theorem) or `Cycle-product-band.md`.
- **What I followed step by step** (this is the one note in the batch read at proof-audit depth; still not a formal audit):
  - (1): `2^N = 3^s Π(1 + 1/(3x_i))` over the odd states, so `0 < Λ < s/(3m)`. Followed.
  - Identity `(N−2s)ln(3/2) + (N−s)ln(4/3) = N ln2 − s ln3`: verified by expansion. Case `N > 2s`: `Λ > s ln(4/3) > s/4`, trivially stronger than (2). Followed.
  - Signs: `I_2 < 0 < I_3` (on `(2,3)` only `(x−3)^{11k}` is negative, `11k` odd); coefficients of `P` alternate, `c_d < 0` since `d = 11k` is odd. Followed.
  - Integrality: for `j < d` each term of `c_j` comes from omitting `j` constants among `7k` twos, `11k` threes, `4k` fours, so `v₂(2^{7k}c_j) ≥ 7k + 15k − 2j = 2(d−j)` and `v₃(c_j) ≥ 11k − j = d − j`; these clear the endpoint powers `2^{d−j}, 3^{d−j}, 4^{d−j}`, and `lcm(1..d)` clears `1/(j−d)`. So `L(S − c_dΛ) = L·(rational part) ∈ ℤ`, and it is `> 0` because `S > 0` (as `N − 2s ≤ 0`, `I_2 < 0`, `N − s > 0`, `I_3 > 0`) and `−c_dΛ > 0`. Followed.
  - Size: `|P(x)|/x^{d+1} = g(x)^k/x`, so `|I_a| < (max g)^k`; `|N−2s| + |N−s| = s` when `s < N ≤ 2s`; `L < (128·3.025^{11})^k = A^k`; `|c_d| 3^d ≤ |P(−3)|` since all terms of `P(−3)` have one sign. Then `LS < s(A·4.023·10^{-9})^k < s/10^k ≤ 1/2`, hence `L|c_d|Λ > 1/2`. Followed.
  - `k` least odd with `10^k ≥ 2s` gives `10^k < 200s` (also for `k = 1`); then (3) and `2^{145}s^{19.98} < s^{20}` for `s > 2^{7250}`. Followed.
  - Section 3: `ψ(y) − ψ(y/6) ≤ G(y)`; the bounds `H(u) − ln(u+1) ≤ ln⌊u⌋! ≤ H(u) + 1 + ln(u+1)` (re-derived, including `0 < u < 1`); the cancellation of `y ln y` and the constant `c = (7/15)ln2 + (3/10)ln3 + (1/6)ln5`; the telescoping over `y/6^i` with at most `1 + ln y/ln 6 < ln y` terms each costing `< 6 ln y`. Followed.
  - Section 4: Lagrange best-approximation and `q' ≤ 8229q`, then `Λ = ln2·|N − sα| > (2/3)/(8230 s)` and `m < 4115 s²`. Followed (the partial-quotient maximum is a computation, see tests).
  - Section 5 arithmetic (`Λ < 5·9^{−4n/5} < 2^{3−12n/5}` vs `Λ > 1/(2(400n)^{19})`, crossover at `n = 128`): followed; the divisibility hypothesis itself was not checked.
- **Tests (stdlib, `elem_period.py` in the scratch directory, independent of the repository checker):** `max_{[2,4]} g = 4.02290·10^{-9}` at `x ≈ 3.74684` (< 4.023·10^{-9}, margin 0.003%); `A·4.023·10^{-9} = 0.09994 < 0.1` (margin 0.06%); `50 log₁₀(AC) = 948.985 < 949`; `log₂((2/3)·200^{18.98}) = 144.50 < 145`; `c = 0.921292`, `1.2c + 6·196/10^6 = 1.106726 < ln 3.025 = 1.106911`; `max_{y ≤ 10^6} ψ(y)/y = 1.0388 < ln 3` (float); Chebyshev `f` on 0..29 takes only 0/1 and is 1 on 1..5; the continued fraction of `log₂3` computed with 5200-digit `decimal` gives 4748 terms through the first denominator above `2^8192`, maximum partial quotient 8228, matching the note. I also ran the repository checker (read-only, 0.2 s): all assertions pass. I read the checker: the bracket bound for `max g` is sound because `g` vanishes at 2, 3, 4 and has a unique critical point in each of `(2,3)`, `(3,4)`; the integer log bounds are valid because `⌊⌊a⌋/m⌋ = ⌊a/m⌋`, so each scaled term has error below 1.
- **Lean:** none found. Searched `lean/ColoredCarry/*.lean` for `lcm`, `3.025`, `separation`, `elementary`, `Real.log 3`, cycle-minimum statements; the hits (`CriticalDimension.lean`, `CancelBudget.lean`, etc.) are unrelated.
- **Manuscript:** not in the manuscript. The manuscript uses instead Rhin's bound as quoted from Simons–de Weger (`Λ > (2s)^{-14}`, lines 1016, 1030–1036, 1052, 3353) and Baker–Wüstholz (lines 1897, 3278). `grep` finds no `s^{20}`, `3.025`, `4115` in the tex file. 13 research notes link to this note.
- **Red flags:** none seen on this reading. Remarks (not errors): (a) the numerical margins are very thin (0.06% in `A·PEAK < 1/10`, 0.003% in the bound on `max g`, ~0.02% in Section 3), so any later reuse with altered constants must be re-certified; (b) the result is far weaker than what is known with published inputs (Rhin, Simons–de Weger, verification to `2^71`), which the note itself says ("leaves substantial room for a hypothetical cycle", l. 33–34); it bounds the minimum of a hypothetical cycle, it does not exclude cycles; (c) Section 5 excludes only one special rational family and says so (l. 258–261).
- **Triage class:** Paper proof, not audited (with exact checker; no external theorem).
- **Priority for a full audit:** high — it states a strong unconditional theorem used by many Drop-* notes. On this reading every step was followed and every numeric constant re-checked independently, so a full audit should be quick; it would mainly need a formal second check of Section 3 and of `Drop-rational-cycles.md` for Section 5.

### Cycle-prime-growth.md (398 lines)
- **Kind:** proof note (asymptotic arguments) with a small checker (`experiments/cycle_prime_growth.py`, not run or read).
- **Subject:** Lower bounds on how many primes dividing the product `P` of the odd states of a hypothetical positive cycle of `x ↦ (ax ± 1)/2^e` (odd `a ≥ 3`) are absent from a given state or small integer `z`; a "witness" version for copies of the cycle word over `R` turns; a linear bound when a binary word repeats.
- **Main claims:**
  1. Theorem 1 (l. 16–28): with `K_a = 2/ln(a²/2)`, `0 ≤ λ < K_a`, `0 ≤ η < K_a − λ`, for large `M = max x_i`: `ln W(P, supp(z) ∪ S) ≥ cB²` (`B = ln M`) for all `z ≤ M^λ`, `|S| ≤ ηB/ln B`; hence `#{p | P, p ∤ z} ≥ (K_a − λ − o(1)) ln M/ln ln M`. [sketch — §2's low/high power split and the "integrating this count" step (l. 88–98) are compressed]
  2. (4), l. 143–158: `ln W(P_J, S) ≥ ln h! − C√(hNr ln(2+r))` with `r` the rank of the valuation matrix. [sketch; relies on the "uniform coset estimate" of `Multiplicative-rank.md` §7, not read]
  3. §4 (l. 199–217): for `R = ⌊c√ln s⌋`, `c < √(2δζ(2)/ln 3)`, each target has `≫ (ln s)²/ln ln s` prime-power witnesses failing on all `R` turns; and an alternative "huge order or many prime witnesses for most targets". [sketch]
  4. §5: if `ln H_R < c_0 B²` then `> ηB/ln B` witness primes absent from `z`, in particular for `R ≤ c_3 B/√s`. [sketch, follows from claim 1]
  5. (6), l. 336–338: if a word of `h` odd steps repeats `L` times on a positive trajectory with `y_0 ≠ y_1`, then `ω(y_0⋯y_L) ≥ L/4 − 3 − ½ ln L`, uniformly. [proved in note; I followed (7), (8), the gcd-constancy and the per-prime mark-cost bound and the final division; the bound `Σ 1/(p−1) ≤ 1 + ln L` over fewer than `L` odd primes was not checked]
- **External inputs:** none published; internally `Multiplicative-rank.md` §7 (for (4) and all of §§3–4), `Cycle-unrestricted-primes.md` (context only). Lifting-the-exponent for odd `p` (standard). Mentions Barina's `m ≥ 2^71` only for an optional choice `δ = 0.415` (l. 221).
- **Tests:** `K_3 = 1.32972`, `K_5 = 0.79185`, `K_7 = 0.62526`, `1 − ½ ln(9/2) = 0.24796` match the note; the `3x−1` cycle `17→25→37→55→41→61→91→17` was re-iterated (`s = 7`, `N = 11`, `v_5(P) = 3`) and the orders of `3^7·2^{−11}` modulo 5, 25, 125 are 2, 10, 50 as stated (`cpg.py`). Also re-derived: the identity `A^j(T^{jN}X − X) = −D_j(X − z)` (l. 190), the "exactly when" characterization of `𝓑_R` (l. 192–194), and `W(U,F)/gcd(W(U,F), zH_R) | ℓ(U,z)` (l. 274) by LTE.
- **Lean:** none found for the note's claims. `ExclusivePrimes.lean` / `DominantPrime.lean` (e.g. `common_primes_factorial`, `gcd_mark_le`, `dominant_prime_theorem`) formalize the analogous pairwise-gcd/factorial technique for the gaps `2x_i + Q` of the manuscript's rational map, not for cycle states; they are at most a related ingredient.
- **Manuscript:** not in the manuscript (no `K_a`, `1.3297`, witnesses or `ζ(2)` statement). The related manuscript material is `thm:primesupport` / `thm:exclusive` (around lines 2946–2992, for trajectories, not cycles). Cited by `Cycle-prime-multiscale.md`, `Cycle-actual-primes.md`, `Cycle-generalization.md`, `Cycle-rational-control.md`, `Sign-mirror.md`.
- **Red flags:** none seen on a triage reading. Unconfirmed concern: l. 168–170 combine `ω(P) ≥ (K_3 − o(1))B/ln B` with `ω(z) ≤ (1+o(1))B/ln B` to get a "fixed fraction `1 − 1/K_3`" absent from each state; this is fine as stated but only as an asymptotic statement for `M → ∞`, and the note never says the cycle exists. All statements are necessary conditions on a hypothetical cycle (the note says so, l. 301–303).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — strong-looking unconditional asymptotic theorems, but §2 is a sketch and nothing in the manuscript or Lean uses them; several notes cite it.

### Cycle-prime-multiscale.md (211 lines)
- **Kind:** proof note (asymptotic, no checker).
- **Subject:** Improves the constant of Theorem 1 of `Cycle-prime-growth.md` by a multiscale (fixed number `k` of levels) bookkeeping of local mean halving counts.
- **Main claims:**
  1. Theorem (l. 5–12): Theorem 1 of `Cycle-prime-growth.md` holds with `K_a = (2/A)(1 − (b/A)^{A/l})`, `A = ln a`, `l = ln 2`, `b = A − l`; numerically 1.44545, 0.90669, 0.72927 for `a = 3, 5, 7`, either sign. [sketch, but structured; see below]
  2. Key inequality (1): `C_I(B) ≤ (1 − ρ)LB` for prime sets of size `≤ uB/ln B`, `u < K_a`. [sketch]
  3. §5: for `3x ± 1`, every state misses at least a fraction `1 − 1/K_3 − o(1) = 0.30817… − o(1)` of the primes used by the cycle; combined with the repetition bound (6) of `Cycle-prime-growth.md`. [sketch, follows from 1]
- **External inputs:** none published; `Cycle-prime-growth.md` §§1–2 and §7.
- **What I checked:** the constants (`K_3 = 1.445445`, `1 − 1/K_3 = 0.308172`); the ODE solution `S(x) = (y^{b/A} − y)/l` (differentiated; uses `l + b = A`) and the equivalence `bS < y ⟺ y > (b/A)^{A/l}`, which gives exactly `u < K_a` at `x = 1/2`; the induction inequality (7): both endpoint equalities at `x = 0` and `x_* = (1 − F_j)/S_j` re-derived, the convexity claim is right (on `[0, x_*]` the `min` is linear and `max(A, l+x)` convex), and the slope condition beyond `x_*` reduces to `uδb ≤ 1 − F_j`; the gap estimate `t ≤ dA + ln d + max_j(E_j l − jA)` and the mark count (2); the order of the error terms in (4), (5). Not checked in detail: the Euler-scheme convergence claim (l. 173–177) and the uniformity of all `o(LB)` errors over the prime sets.
- **Lean:** none found (searched `multiscale`, `primeFactors`, `ω`; the prime modules `ExclusivePrimes.lean`, `DominantPrime.lean` concern the manuscript's gaps `2x_i + Q`).
- **Manuscript:** not in the manuscript (the manuscript's "multiscale" subsection at line 3477 is about excursions, unrelated; no 1.4454 or 0.3081). Cited by `Cycle-generalization.md`; it supersedes the constant of `Cycle-prime-growth.md` Theorem 1.
- **Red flags:** none seen on a triage reading. Note: for `a = 5, 7` the new `K_a < 1`, so the §5-type "fixed fraction of the support" conclusion is available only for `a = 3` (the note states it only for `3x ± 1`, correctly).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a constant improvement of an unused asymptotic theorem; the delicate part (recurrence/ODE) checked out on this reading.

### Cycle-product-band.md (257 lines)
- **Kind:** mixture: computer-assisted proof note with an exact checker (`experiments/cycle_product_band.py`, 233 lines).
- **Subject:** For a hypothetical positive `3x+1` cycle whose odd states lie in a narrow band (`M ≤ 4m` or `M ≤ (9/2)m`), counts of states in the residue classes 27, 11, 19 mod 32 via counting of exponent words with bounded log-height spread; along the way the arithmetic bound `2m < 8230 s²` for `s ≤ 2^16384` and the twelve-phase bound `m < 3/(8(n/s − ρ))`.
- **Main claims:**
  1. Computer-assisted theorem (l. 10–20): if `M ≤ 4m` and `2^36 ≤ s ≤ 2^16384`, or `M ≤ 4.5m` and `2^350 ≤ s ≤ 2^16384`, then each of the classes 27, 11, 19 mod 32 contains at least `s/10^6` odd states; for `M ≤ 4m`, `2^512 ≤ s ≤ 2^16384` the same with height cutoffs `2^{1/2}m, 2^{7/8}m, 2^{5/4}m`. [computational + proof]
  2. §3: `|n − sρ| > 1/(8230 s)` for `s ≤ 2^16384` (`ρ = log₂(3/2)`), hence `2m < 8230 s²`, i.e. `m < 4115 s²`. [proved in note + certified continued fraction: 9598 terms, maximum partial quotient 8228]
  3. §4: `m < 3/(8(n/s − ρ))` (twelve-phase averaging), and via Stern–Brocot intervals: `s < 2^36` forces `m < 2^71`. [proved in note + computation]
  4. Word-uniqueness lemma: two windows with the same `k`-letter exponent word have final values differing by a nonzero multiple of `2·3^k`; at most one such window when `3^k ≥ 2m`. [proved in note]
  5. The note states explicitly (l. 43–45) that these are congruence consequences and do not rule out such a cycle. [n/a]
- **External inputs:** none published (all logarithm and continued-fraction digits certified by integer series). The remark "`s ≥ 2^36` is automatic if `m ≥ 2^71`" (l. 18–19) is how Barina's verification enters downstream notes, but this note does not assume it.
- **Tests:** ran the repository checker (read-only, 3.7 s): all assertions pass, prints 9598 CF terms, maximum 8228, 489 small-interval checks, largest certified avoidance fraction `33312730155/34382011328 ≈ 0.9689 < 0.97`. Independently (`cf16384.py`, 10,200-digit `decimal`): the continued fraction of `log₂(3/2)` through the first denominator above `2^16384` has 9598 terms including the initial 0 and maximum partial quotient 8228 — matches. Parity words 27→11011, 11→11010, 19→11001, 3→11000 and `27²·11 ≡ 19 (mod 32)` confirmed; the twelve-phase constant is `0.75318 < 0.76`. Re-derived: `e_i ≤ 3` from `3M+1 < 16m`; `m ≥ 2^35` from distinct odd states in the band; error bound `2k(2^{-40} + 2^{-36}) < 2^{-20}` for `k ≤ 21000`; the window-counting step (`H ≥ 0.03s/(k+1) > s/10^6`); the reduction of "avoiding windows ≤ s/2" to `2A_* < 2^B` or `4·8230A_*² < 3^{k−1}`; the CF lower bound argument. The automaton word counts (`anchored`, `number`, `localized`) were not read in detail.
- **Lean:** none found (searched `8230`, `4115`, product-band terms in `lean/ColoredCarry/*.lean`).
- **Manuscript:** not in the manuscript (no `4115`, `8230`, `uvw` congruence). Heavily used by other notes: 18 research notes link to it, including the batch-1 notes that take `m < 4115 s²` (`s ≤ 2^16384`) from §§3–4; `Drop-elementary-period.md` §4 repeats §3 for the range `s ≤ 2^8192`.
- **Red flags:** none seen on a triage reading. Note the theorem is restricted to narrow-band cycles (`M ≤ 4m` or `4.5m`), which is a strong hypothesis; the note does not claim anything for general cycles.
- **Triage class:** Paper proof, not audited (computer-assisted; checker passes).
- **Priority for a full audit:** high — §§3–4 (`m < 4115 s²` for `s ≤ 2^16384`, and `s < 2^36 ⇒ m < 2^71`) are inputs to many other notes; the automaton counting code is the unverified part.

### Cycle-product-transfer.md (160 lines)
- **Kind:** mixture: short combinatorial proof plus exact checker (`experiments/cycle_product_transfer.py`, imports `cycle_product_band.py`).
- **Subject:** Extends `Cycle-product-band.md` from congruences mod 32 to mod 96 and mod 192 (adding one backward parity bit, i.e. the residue mod 3, and one more binary digit) for narrow-band hypothetical cycles.
- **Main claims:**
  1. Theorem (l. 15–22): in the ranges of `Cycle-product-band.md` (`M ≤ 4m`, `2^36 ≤ s ≤ 2^16384`; `M ≤ 4.5m`, `2^350 ≤ s ≤ 2^16384`) there are four distinct odd states with `u ≡ v ≡ 27`, `w ≡ 11`, `z ≡ 19 (mod 32)` and `uvw ≡ z (mod 96)`, and four (possibly other) with `uvw ≡ z (mod 192)` (`u, v` both 27 or both 11). [computational + proof]
  2. (l. 24–26) For `M ≤ 4m`, `2^458 ≤ s ≤ 2^16384`: the mod-192 match holds with `u, v ≡ 27` for every `w ≡ 11`, `z ≡ 19`. [computational + proof]
  3. Reduction (l. 62–102): failure of the matches restricts the frequent code sets `A, B, C ⊆ F_2²` to one of exactly 20 configurations. [proved in note]
  4. `2m < 57 s²` for `2^36 ≤ s ≤ 2^64` (max partial quotient 55 up to `2^64`). [computational, standard]
- **External inputs:** none published; `Cycle-product-band.md` (its theorem, `e_i ≤ 3`, word counting, `2m < 8230 s²`).
- **Tests:** ran the checker (read-only, 1.6 s): passes; prints the 20 obstructions with largest 128-step counts of bit length 80 and 85 and the 768-step counts 591, 596, 579, all as stated. Exponent table (l. 56–60) confirmed by sampling random integers in each class mod 64 (`cpt.py`). Re-derived: `x_i ≡ (−1)^{e_{i−1}} (mod 3)`; `27²·11 ≡ 19`, `11³ ≡ 51 (mod 64)`; the translation to `0 ∈ A+A+B+C` / `1 ∈ B+B+B+C`; the case analysis giving 4 + 16 = 20 configurations (including that `A` must be a coset of `{0,h}`); `T^4(P_0) − T^4(z) = 9(P_0 − z)/16 ≡ 0 (mod 108)`; the arbitrary-target argument (`|A| ≥ 3` ⇒ `A + A` is the whole group).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note states correctly that the product `uvw` need not be a cycle state and that nothing forces a drop below `m` (l. 39–40).
- **Triage class:** Paper proof, not audited (computer-assisted; checker passes).
- **Priority for a full audit:** low — a congruence curiosity under a narrow-band hypothesis; the combinatorial step checked out; only the shared automaton code of `Cycle-product-band.md` remains unverified.

### Cycle-rank-obstruction.md (156 lines)
- **Kind:** proof note with exact checker (`experiments/cycle_rank_obstruction.py`).
- **Subject:** For a hypothetical cycle, a shift `d` and halving total `n`: positions where the next `d` odd steps use exactly `n` halvings for `L+1` consecutive starts force `3^L`-divisibility of a state difference, hence a large log discrepancy; since total discrepancy is bounded, many offsets `k_i ≠ 0` are needed.
- **Main claims:**
  1. Theorem (1), l. 21–32: `(L+1)J ≥ 3m(sμ − B/C_L)` with `C_L = 6·3^L/(1 + 2·3^L/m)`, `B = s|dN/s − n| ln2 + 2d(s−d)μ` (sharper `B = (dN − sn) ln2` if `d ln3 ≥ n ln2`). Unconditional for every positive cycle with `s > 1`. [proved in note]
  2. §2: specializations `G = gcd(s,N) > 1` and `G = 1` (the latter uses the rank order of `Cycle-order-extension.md`, not read): at least `(J−1)/2` states exceed `2m`. [sketch, depends on another note]
  3. §3: for two specific candidate pairs `(s, N)` from `experiments/cycle_phase_pair.csv` and `m ≥ 2^71`: `J/s > 0.0203` resp. `> 0.0207`, `H_2 > s/100`, and `m < 3.13·10^21`. [computational, conditional on Barina's `2^71`]
- **External inputs:** Barina's verification (`m ≥ 2^71`) for §3 only; `Cycle-order-extension.md` §7 for §2's second bullet and §3's timing comparison.
- **What I checked:** the proof of (1) step by step: the identity for `D_i`, the extremal (chord) bound `Σ|P_i − dμ| ≤ 2d(s−d)μ` for values in `[0, sμ]` with mean `dμ`, the positive case giving exactly `(dN − sn) ln2`, the subtraction identity forcing `2·3^L | x_{i+d} − x_i` after `L+1` aligned offsets, `ln(1+u) ≥ u/(1+u)`, and the final counting. The `G > 1` formula re-derived. Ran the checker (read-only): prints certified `m` bounds `3129311401266712583713` and `3129004184155932257476` and rates `> 203/10000`, `> 207/10000`, as stated. The two `(s, N)` pairs have `N/s = log₂3` to double precision and `gcd = 1, 2` respectively, consistent with the text. The §3 size estimate (l. 129–147) was not checked in detail.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Cited by `Cycle-forced-cuts.md`, `Cycle-single-return.md`.
- **Red flags:** none seen on a triage reading. The §3 statements concern hypothetical cycles with two specific candidate `(s, N)` pairs; the note says the test "leaves open a cycle with enough offsets" and does not make the period list exhaustive (l. 149–152).
- **Triage class:** Paper proof, not audited (§3 conditional on Barina `2^71`).
- **Priority for a full audit:** low — short, the main inequality checked out on this reading; nothing downstream in the manuscript or Lean.

### Drop-escape-packing.md (368 lines)
- **Kind:** proof note (description-length / counting argument) with exact checker (`experiments/drop_escape_packing.py`).
- **Subject:** For a hypothetical cycle with `m ≥ 2^71` in which no odd destination is shared by two odd first drops (the "avoidance" hypothesis of the Drop-* series), encodes the exponent sequence by a stack generator over the ordered tree of `Drop-overlap-avoidance.md`, and uses distinctness of low windows' exponent words to force either many long divisions or many high visits.
- **Main claims:**
  1. Theorem (1), l. 18–36: `(1 − 2H_R/s) log s < kh + D log b + 4` with `k = ⌈log₃(Rm)⌉`, `D = ⌊log_{9/4} R⌋`, and `(h, b) = (0.667 + 21G/s, 2)`; `(0.661, 2)` if all `e_i ≤ 3`; `(0.549, 5)` under a further residue condition. [proved in note, given the tree structure of `Drop-overlap-avoidance.md`]
  2. (2), l. 44–56: if `s ≥ 2^256` and `m ≤ 4115 s²`: `G > s/1000` or `H_{s^{1/20}} > s/100` (variants with `s^{2/25}`, `s^{1/10}`). [proved in note + numeric check]
  3. (6), l. 266–284: `(1 − 2H_R/s) log s < k(0.746 + 24X/s) + D log 7 + 5`, `X = #{e_i ≥ 4}`; hence for `s ≥ 2^1024`, `m ≤ 4115s²`: `X > s/1000` or `H_{s^{1/200}} > s/1000`. [proved in note, given the tree; weights checked by script]
  4. Word-distinctness: windows of `k` odd steps with both endpoints `≤ Rm` have distinct exponent words (l. 219–231). [proved in note]
- **External inputs:** Barina's verification (hypothesis `m ≥ 2^71`, presumably used through the tree structure of `Drop-overlap-avoidance.md`); `m ≤ 4115 s²` from `Cycle-product-band.md` (valid only for `s ≤ 2^16384`; the note says so, l. 53–56); `Drop-overlap-avoidance.md` §§2–4 (tree decomposition, boundary residue test) — not read.
- **What I checked:** the counting identities (3) (`s = A + 2L + 3C`, `N = A + 3L + 5C + G`, `C = vs + A − 2G`, `U = (1−v)s/2 + G`) re-derived; the cost identity (4) re-derived, including the coefficient 5 of `A` and `(21 − τ)G`; the numerical coefficients `0.666769 < 0.667` (margin 2·10⁻⁴), `1 − 2v = 0.66015 < 0.661`, and the row-3 value `0.548650 < 0.549`; the child-ratio bounds `32/27 ≈ 1.185 > 1.17` and `< 4/3 < 1.34` for closing 3; the stack-depth bound `d ≤ D`; the Gibbs/AM-GM step of §4 and the final `−p log p ≤ 1/(e ln 2)`. Ran the checker (read-only): "All child, cost and height inequalities passed. Tree bookkeeping checked on 149 formal examples." Not checked: the §3 and §5 generators in detail, and the tree structure imported from `Drop-overlap-avoidance.md`.
- **Lean:** none found (no Lean file mentions any Drop-* note; searched tree/first-drop terms).
- **Manuscript:** not in the manuscript (the manuscript has no "first drop" avoidance hypothesis; line 189 uses "first drop" only for a two-color lift example). Cited by `Drop-branch-weight.md`, `Drop-spine-spacing.md`.
- **Red flags:** none seen on a triage reading. The result applies only under the special avoidance hypothesis; the note says it does not exclude any range of excursions (l. 62–64).
- **Triage class:** Conditional (Barina `2^71`; the avoidance hypothesis; `Drop-overlap-avoidance.md`; `Cycle-product-band.md` for (2)).
- **Priority for a full audit:** low — conditional on a special hypothesis, not used by the manuscript or Lean; the arithmetic checked out.

### Drop-factor-bound.md (157 lines)
- **Kind:** mixture: asymptotic proof sketch plus exact finite minima (checkers `experiments/drop_factor_pairs.py`, `experiments/drop_factor_swaps.py`).
- **Subject:** If replacing a prime factor `p` by `q = P(p)` (the `p`-th prime) commutes with the first drop `D` (`D(pa) = pb`, `D(qa) = qb`, `a` odd), how many odd steps must the drops have? No matching of lengths or counts is assumed.
- **Main claims:**
  1. `S ≥ (6 ln 2 − o(1)) ln p` as `p → ∞`, uniformly in `a, b` (l. 18, §§1–2). [sketch; depends on a two-logarithm lower bound `≫ S^{-11}` from `Drop-reset-height.md` §1, not read here]
  2. Pair carry `D(p²a) = p²b`, `D(qa) = qb`: matching counts or `S ≫ (qa)^{1/12}`; with matching counts `S ≥ (6 ln 2 − o(1))p²/q`. [sketch]
  3. Exact minima (table l. 106–110): larger odd count 16 / 20 / 21 and larger ordinary length 42 / 52 / 55 for `r² → P(r)` (at 49 ↔ 17), `r → P(r)` (at 29 → 109), and `23 → 83`. [computational + short proof reducing to a finite search via `|i ln3 − j ln2| > 1/75` for `|i| ≤ 21`]
  4. §4: among primes `p ≤ X`, at most `O(X^{0.94})` admit a swap with `S ≤ 4.28 ln p`. [sketch: weighted word count with Catalan run shapes]
- **External inputs:** prime number theorem (`P(p) ~ p ln p`); equidistribution of `tα mod 1` (irrational rotation); `Drop-reset-height.md` §1 (claimed elementary bound with exponent `219/20`); census `Drop-factor-pairs.md`.
- **Tests:** `min |i ln3 − j ln2| = 0.013551 > 1/75` for `1 ≤ i ≤ 21` (attained at `12 ln3 − 19 ln2`), confirming the §3 lemma; `ln(5/2 − √2) = 0.08230` and `b = 0.9328 < 0.94` (§4, natural logs); `5/2 − √2 = 1 + ½ Σ C_l 8^{−l}` from the Catalan generating function. I re-derived the offset formula `C/3^s = (1/3)Σ 2^{j_t − tα}` and its two bounds, the ratio `C_q/C_p = q/p` under equal counts, and the per-run weight `8^{−l}/2` in §4. Ran `drop_factor_pairs.py` (read-only): it prints the three witness parity words; I reconstructed the starts from them and verified by direct iteration: `a = 42979087` gives `D(17a) = 17·27568769`, `D(49a) = 49·27568769` (16 odd steps, 26 bits); `a = 3073883595` for 29/109 (20, 32); `a = 2208772057` for 23/83 (21, 34). So the minima are attained as stated; their minimality is the checker's claim and was not re-verified (a naive search over odd `a ≤ 4·10^5` finds no example at all, consistent with the large witnesses).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Linked from `Drop-factor-ladder.md`, `Drop-factor-pairs.md`, `Drop-factor-swaps.md`, `Drop-factor-triangle.md` and the 16 December status notes.
- **Red flags:** none seen on a triage reading. Unconfirmed concern: claim 1 depends on an unaudited elementary irrationality-measure estimate in another note (`Drop-reset-height.md` §1, exponent 10.95); any exponent would do for claim 1, so the dependence is mild.
- **Triage class:** Paper proof, not audited (asymptotic parts sketched; finite minima computational).
- **Priority for a full audit:** low — a self-contained curiosity about first drops; not used by the manuscript or Lean.

### Drop-factor-counts.md (131 lines)
- **Kind:** proof note (combinatorics on parity words) with exact checker (`experiments/drop_factor_counts.py`, not run; my own tests below).
- **Subject:** Words ending at a "cut" (strict record minimum of `R_j = 3^{S_j}/2^j`) factor uniquely into "atoms" (first contractions); which numbers `r` of atoms are possible at given `(n, s)`, primitive/unbordered variants, what an actual first drop adds, and a Möbius-inversion count of primitive circular classes.
- **Main claims:**
  1. (1), l. 15–20: for `0 ≤ s < np` (`p = log₃2`), the attainable numbers of cuts are exactly the integers in `[n − ⌊s log₂3⌋, min_{C/D > p}(Cn − Ds)]`; with primitive or unbordered words the same, except `s = 0` and `(n, s) = (2r, r)` for `r ≥ 2`. [proved in note]
  2. §4: an atom is an actual first drop for all lifts except possibly its least positive representative, since `H = B/(2^k − 3^t) ≤ 2^{k−2}` (equality only for `10`). [proved in note; uses a checked finite range `k < 128` and, beyond, Lagarias, "Ternary expansions of powers of 2", Lemma 2.2(i) (a Rhin-type bound `λ ≥ (ln 3)k^{−13.3}/1200`)]
  3. §5: the word of a primitive positive integer cycle started at its minimum ends at a cut and its cuts are intrinsic; for 115 count pairs `(n, s)` through `2^41` (from `Shared-lifts.md`) one cut is allowed, the maximum upper limit is 19, and exactly three pairs force a single cut (table l. 99–103). [proved in note + computational]
  4. §6: generating-function identity `−log(1 − A) = Σ c(n,s)/n zⁿuˢ` and a Möbius formula for primitive circular classes with `r` cuts. [proved in note]
- **External inputs:** Lagarias (arXiv math/0512006) Lemma 2.2(i), only for `k ≥ 128` in §4; `Shared-lifts.md` (source of the 115 pairs; not read). The note correctly calls the "no failure at the least representative" statement Terras's coefficient stopping time conjecture (open), l. 91.
- **Tests (`dfc.py`, `dfc2.py`, `dfc3.py`):** for every `n ≤ 14` and every `s` with `3^s < 2^n`, the set of attainable cut counts over all words equals the interval (1) (upper end computed by the note's Stern–Brocot procedure), and the primitive and the unbordered subsets equal it minus exactly the two stated exceptions — 0 mismatches. `(15, 9)`: 173 / 260 / 92 ordered lists with 1 / 2 / 3 cuts, as in the table. The three example words have least representatives 5631, 5695, 823 with cut values and first-drop times exactly as tabulated. `4t·3^t ≤ 3(2^k − 3^t)2^k` holds for all contracting `(k, t)` with `k < 128`, with equality only at `(2, 1)`. For the three periods in the §5 table, lower and upper ends of (1) are both 1 (single cut forced), computed exactly. I did not check the count 115 or the "largest upper limit 19".
- **Lean:** none found. (`DropSum.lean` concerns full-map sums along a prefix — the `Drop-sum-decoder.md` material — not atoms or cuts; `FactorCharge.lean` is the manuscript's factor-charging pattern.) `research/FORMALIZATION.md` l. 1116 lists the note as "U — not independently audited".
- **Manuscript:** not in the manuscript (no atoms/cuts in this sense; Terras is cited at l. 4915 for other purposes). Linked from `research/STATUS.md` l. 453, `First-drop-counts.md`, `Drop-sum-decoder.md`, `Dual-sum*.md`.
- **Red flags:** none seen on a triage reading. §5 is correctly presented as a necessary integrality test (l. 105: "leaves the existence question open").
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary and well supported by exhaustive small checks; not used by the manuscript or Lean.

### Drop-factor-pairs.md (169 lines)
- **Kind:** mixture: computation log with exhaustive-search argument and short proofs (checker `experiments/drop_factor_pairs.py`).
- **Subject:** Pairs `F(pt) = pu`, `F(qt) = qu` of first drops replacing one prime factor (`q = P(p)` or `p = r²`, `q = P(r)`) with equal length and odd count; least examples, a binary necessary condition, and composition of such templates over many successive drops.
- **Main claims:**
  1. Least ordinary lengths 42, 52, 55 for `49 ↔ 17`, `29 → 109`, `23 → 83` with explicit `t, u, c` (table l. 26–30). [computational; exhaustiveness argued in §3]
  2. §2: both words start with 11; the first unequal bit is exactly at `v₂(q − p)` (so `p ≡ q mod 4` is necessary); an explicit upper bound for `q/p` in terms of that position. [proved in note; the extremal-placement bound is a sketch]
  3. §3: exhaustiveness: for `s ≤ 21` slope crossings are strict drops above 108; `C_max/C_min < 26/5`; all `r ≥ 3000` (resp. `r ≥ 256` for squares) excluded by elementary prime counting; 18-bit matching search. [proved in note + computational]
  4. §4: any finite sequence of templates can be realized on one integer class; for 23/83 there are `≥ 2^{⌊n/2⌋}` schedules of `n` drops avoiding the primes. The note says explicitly this gives no infinite descending orbit or cycle (l. 166–167). [proved in note]
- **External inputs:** none beyond elementary prime counting (inclusion–exclusion over primes ≤ 17; central-binomial Chebyshev bound).
- **Tests:** ran the checker (read-only, 0.2 s): it prints exactly the normalized offsets of the §3 table and the three witness words; I reconstructed `t` from the witness words and verified by direct iteration `F(23·2208772057) = 23·1344860989`, `F(83·2208772057) = 83·1344860989` (21 odd steps, 34 shortened bits, 55 ordinary), and likewise the 17/49 and 29/109 rows. Re-checked: `s ≤ 21` for `h ≤ 55`; `Π_{ℓ≤17}(1 − 1/ℓ) = 0.1805`, so `135 + (26/5)(0.1805)r < r` for `r ≥ 3000` (indeed for `r > 2200`); the `r ≥ 256` square argument; the mod-23 maps `4t+11`, `4t+9` have forbidden residues 3 and 15 with successors 21 and 2.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Linked from the other Drop-factor-* notes, `Index-ladders.md`, and the 16 December status notes.
- **Red flags:** none seen on a triage reading. Minor wording: the introduction says the replacement "can persist across arbitrarily many successive first drops" (l. 16–17); §4 makes clear this means arbitrarily long finite segments, not an infinite orbit.
- **Triage class:** Computation log (with supporting proofs).
- **Priority for a full audit:** low — curiosity about first drops, independent of the manuscript and Lean.

### Drop-factor-ladder.md (239 lines)
- **Kind:** mixture: constructive proof note with exact checker (`experiments/drop_factor_ladder.py`), with one conditional sieve section.
- **Subject:** For `p = 23`, `q = P(23) = 83`: which odd counts and lists of counts admit simultaneous first drops `F(23a) = 23b`, `F(83a) = 83b` on consecutive drops; prime-power cofactors; residue control modulo `M` coprime to 6; exact gcds; many prime cofactors via Maynard.
- **Main claims:**
  1. Equal odd count `s` is possible exactly for `s ≥ 21`, and any finite list of counts `≥ 21` occurs at successive first drops (§1). [proved in note + certificates: 21 base words `s = 21…41` and the concatenation rule (2) `c_{s+21} = 3^s d + 2^{32}c_s`; lower bound from `Drop-factor-bound.md`]
  2. With `a = ℓ^e` (ℓ odd prime): every nonempty list is attainable iff `4 ∤ e` (§2; corrected on 17 December from `8 ∤ e`). [proved in note; uses `Drop-prime-boxes.md` (Dirichlet-type "joint occurrence theorem", not read) for choosing the prime]
  3. §3: every residue `c mod M` is reachable for `s ≥ 21M`; for `M = 1909 = 23·83 = 2^12 − 3^7`, ten blocks suffice (`s ≥ 231`). [proved in note + computation]
  4. §4: alternating templates give adjacent records with gcd exactly 23 resp. 83 for arbitrarily many steps; and for any `L`, at least `L` stages with prime cofactors on one pair of paths. [first part proved in note + checker; second conditional on Maynard's theorem on prime values of admissible linear forms, via `Drop-prime-common-landing.md`]
  5. Explicit example: `a = 689403539417`, `b = 419758989109`, both prime (l. 16–18). [computational; not re-checked]
- **External inputs:** Maynard's theorem (dense clusters of primes in admissible systems of linear forms; precise reference is in `Drop-prime-common-landing.md`, not read) for §4 second part; `Drop-prime-boxes.md` for prime selection in residue classes; `Drop-factor-pairs.md`, `Drop-factor-bound.md`.
- **Tests:** ran the checker (read-only): "21 base certificates + 43 extensions passed", "18 alternating drops, exact adjacent gcds", "all 1909 residues and mixed chain in bits 11429", and the exponent class `248894161` for template `B` as stated in l. 136. Independently (`dfl.py`): `C − B = 3·2^24`; the set sizes `3, 9, 27, 78, 223, 549, 1148, 1722, 1903, 1909` reproduce exactly; with `k = ⌈s log₂3⌉`, the counts `s ≤ 5981` with `1909 | 2^k − 3^s` are `7, 998, 1996, 2994, 3992, 4983, 5981`, and `5981` is the first after 7 with `gcd(s, k) = 1` (`4983` has gcd 11), as stated. Re-derived the power-map image `1 mod 2^{min(N, v+2)}`, the `4 | e` obstruction (`83a ≡ 3 mod 16` drops by `1100` to `(9·83a+5)/16`, never divisible by 83), `23·89 = 2^11 − 1`, `23² ≡ 83⁴ ≡ 17 (mod 32)`, and the three initial residues 9 mod 16.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Linked from `Drop-factor-swaps.md`, `Drop-factor-triangle.md`, `Prime-tree-edges.md`, `Sign-mirror.md`, `Successor-edits.md` and status notes.
- **Red flags:** none seen on a triage reading. The note itself records a corrected error (`8 ∤ e` → `4 ∤ e`, l. 115–120); the corrected criterion agrees with my re-derivation. It states that everything concerns finite segments (l. 40–41).
- **Triage class:** Paper proof, not audited (§4 second part conditional on Maynard).
- **Priority for a full audit:** low — not used by the manuscript or Lean; checker passes; a previously corrected error suggests the §2-type residue arguments deserve a second look if the series is ever used.

### Drop-factor-mergers.md (145 lines)
- **Kind:** mixture: short proofs, a small data table and a conditional density statement (checker `experiments/drop_factor_mergers.py`, not run; my own tests below).
- **Subject:** Replacing a prime factor `p` of a start by `P(p)` (the `p`-th prime): effect on the first drop, when two such paths can meet or share a record.
- **Main claims:**
  1. §1: `D(mp) < D(mP(p))` for every prime `p` and cofactor `m` whenever both drops exist. [proved in note; elementary: `P(p) > 2p` for `p ≥ 5`, case analysis for `p = 2, 3`]
  2. §3, (1): if `a/b ∉ ⟨2, 3⟩` and the paths from `am`, `bm` meet after `k`, `l` steps with minimum `z` up to the meeting: `z ≤ 2 max(a,b) K 2^d` (elementary) and `z ≪_{a,b} K(1+d)^{C(a,b)}` (via Matveev). The ratio condition holds for all distinct prime-index substitutions. [proved in note]
  3. §4: for fixed record numbers `i, j`, at most `X^{H₂(log₃2)+o(1)} = O(X^{0.95})` cofactors `m ≤ X` have `D^i(am) = D^j(bm)`. [sketch, elementary]
  4. §4: outside `O(X^{1−δ})` cofactors, no common record reaches `m^ε`. [conditional on Inselmann, arXiv 2402.03276, Definition 2.6 and Theorem 3.1, and Matveev]
  5. Data table for the seven substitutions in 345 = 3·5·23 (l. 38–46). [computational]
- **External inputs:** Matveev's lower bound for linear forms in logarithms (Theorem 1, as presented in Evertse's notes, linked); Inselmann (arXiv 2402.03276) Theorem 3.1 — a Tao-type "almost all orbits attain small values in `O(log m)` steps" statement, not checked against the source.
- **Tests (`dfm.py`):** the whole §2 table reproduced exactly (first drops, first meeting values, step counts, first common records), together with `D(345) = 259`, `T^{10}(345) = 83`; `D²(9) = D²(15) = 5`, `D²(27) = 20 > 17 = D²(45)`; the merger family `2m`, `3m` with `m = 23 + 64u` meets at `10 + 27u` for `u = 0…5` with the stated record lists; `H₂(log₃2) = 0.94996`. Re-derived §1 (including `π(2p) ≤ p − 1` for `p ≥ 5`) and the elementary half of (1).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Linked from `Drop-factor-swaps.md` and status notes.
- **Red flags:** none seen on a triage reading. Unconfirmed concern: the precise form of Inselmann's Theorem 3.1 used in claim 4 (the note's wording "at `λ = 0` with tolerance `ε/2`") was not checked against the paper. The note's last line correctly disclaims any exclusion of cycles or high excursions.
- **Triage class:** Paper proof, not audited (claim 4 conditional on Inselmann and Matveev).
- **Priority for a full audit:** low — elementary core verified numerically; the conditional claim is peripheral and unused.

### Drop-factor-prefix.md (60 lines)
- **Kind:** proof note with finite certificate (`experiments/drop_factor_prefix.py`).
- **Subject:** For odd `p, q`: when can a common odd multiplier `a` keep both `pa` and `qa` above their starts for `N` shortened steps, for arbitrarily large `N`?
- **Main claims:**
  1. Equivalence (l. 5–11): `p ≡ q (mod 4)` ⟺ for arbitrarily large `N` some odd `a` keeps both paths strictly above their starts through step `N`; moreover with equal cumulative odd counts at checkpoints (first within 17 bits, then every ≤ 12 bits), for a whole residue class of `a`. [proved in note + finite certificate]
  2. A prime multiplier with prescribed index residue is available (l. 16–18). [conditional on `Prime-index-meetings.md` "index congruence theorem", not read]
- **External inputs:** none published; `Prime-index-meetings.md` for claim 2 only.
- **What I checked:** necessity (one of `pa`, `qa` is `1 mod 4` and drops at step 2); the block bookkeeping (choosing `x` freely and `rx + c` for the second path mod `2^L`); that an `A_L` first block followed by `B_L` blocks keeps every cumulative prefix slope `> 4·(1/4) = 1` and each final slope `> 4`, so positive offsets give strict inequalities. Ran the checker (read-only): it reproduces the table (sizes 88/485/1691 with 14/12/0 uncovered for `L = 12, 15, 17`; 80/279/440 with 19/3/0 for `L = 9, 11, 12`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Linked from `Drop-factor-swaps.md`, `Drop-factor-triangle.md`, `Sign-mirror.md` and status notes.
- **Red flags:** none seen on a triage reading. The note says explicitly that no infinite survival is asserted (l. 19–20).
- **Triage class:** Paper proof, not audited (with finite certificate; checker passes).
- **Priority for a full audit:** low — short and essentially verified on this reading; unused downstream in the manuscript or Lean.

### Drop-factor-swaps.md (148 lines)
- **Kind:** computation log with short proofs (checker `experiments/drop_factor_swaps.py`, not run; own tests below).
- **Subject:** Examples of what happens to the first drop of 345 = 3·5·23 when one prime factor is replaced (by its prime-index successor or otherwise); a line of swaps preserving the gap; gcd survival via the offset; exponent-controlled words (`15p^{32}`).
- **Main claims:**
  1. The §1 table of seven starts with `h`, landing, gap, gcd. [computational]
  2. Line `p = 3 + 20n`, `q = 5 + 32n`: `F(15p) = 34 + 225n` (h = 3), `F(15q) = 64 + 405n` (h = 8), equal gaps `11 + 75n`; prime pairs at `n = 0, 1, 13, 19, 22`. [proved in note + computational]
  3. `v₂(Ap^e − Aq^e)` formula (LTE) = number of shared shortened decisions. [proved in note]
  4. `15p^{32}` has first word `1111000`, `h = 11`, landing `(81·15p^{32} + 65)/128`, odd iff `p ≡ 3, 5 (mod 8)`; `r` consecutive copies need `705p^{32} ≡ 65 (mod 128^r)`; least odd primes for 2 and 3 copies are 587 and 243787. [proved in note + computational]
  5. `F(23a) = 23b`, `F(83a) = 83b` for `a = 5·24493571269`, `b = 74567333410` (55 operations). [computational]
- **External inputs:** none (inclusion–exclusion prime counting; LTE).
- **Tests (`dfs.py`):** all seven §1 table rows reproduced exactly; the line formulas hold for `n < 200`; the five prime pairs, their one-based indices and common gaps are correct; `1111000` and the landing formula hold for `p = 3, 5, 7, 11, 13, 23, 29, 83`, with landing odd exactly for `p ≡ 3, 5 (mod 8)`; least primes 587 and 243787 for `705p^{32} ≡ 65 (mod 128^r)`, `r = 2, 3`, and two consecutive copies verified by direct iteration at `p = 587`; claim 5 verified by iteration (55 operations on both paths; 24493571269 is prime); `(3645·23 + 1157)/1024 = 83`, `(15·83 − 1)/4 = 311 = P(64)`, `2^12 − 3^7 = 23·83`, `3^12 − 2^19 = 23·311`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Linked from `Drop-factor-ladder.md`, `Drop-factor-triangle.md`, `Prime-tree-edges.md`, `Successor-edits.md`, status notes.
- **Red flags:** none seen on a triage reading. The note itself says the numerical coincidences around 23 do not establish a correlation (l. 82–83) and that infinitely many prime pairs on the line are not proved (l. 51–52).
- **Triage class:** Computation log.
- **Priority for a full audit:** low — exploratory examples, all re-verified.

### Drop-factor-triangle.md (175 lines)
- **Kind:** mixture: computation log with an elementary obstruction proof (checker `experiments/drop_factor_triangle.py`, not run; own tests below).
- **Subject:** The prime-index chain `23 → 83 → 431`: each pair "matches" (proportional first drops) for arbitrarily many successive drops, but no single odd cofactor makes all three factors divide their own first landings.
- **Main claims:**
  1. Minimal counts for the three pairs: `(s, k, h) = (21, 34, 55)`, `(32, 51, 83)`, `(99, 157, 256)` with stated offsets; explicit 83/431 witness. [computational, minimality via the search of §3]
  2. Each pair matches for any finite number of repetitions on a fixed unit class (§1, via the composition rule of `Drop-factor-pairs.md`). [proved in note]
  3. Five-bit obstruction (§2 table): for every odd `a`, one of `23a, 83a, 431a` has a first-drop word of length ≤ 5 whose offset is not divisible by the corresponding prime; works for any primes in the classes 23, 19, 15 mod 32. [proved in note]
  4. For primes `5 ≤ p ≤ 113`, a match with `P(p)` exists exactly when `p ≡ P(p) (mod 4)` (table §4). [computational; necessity proved]
- **External inputs:** none published; `Drop-factor-bound.md` (separate-clock reduction), `Drop-factor-pairs.md`, `Drop-prime-boxes.md` (prime cofactor with prescribed index class).
- **Tests (`dft.py`):** the §2 table: for 200 random `a` in each listed class the first-drop word of `ra` is the stated word and `r ∤ F(ra)`; the six classes cover all odd residues mod 32; direct search finds no odd `a < 2·10^5` with all three of `23, 83, 431` dividing their own first landings (consistent with the proof). The witness `a = 2165466678383989` gives `F(83a) = 83·1781976110373881` and `F(431a) = 431·1781976110373881`, each in 83 ordinary operations, as stated. The primes `5 ≤ p ≤ 113` with `p ≡ P(p) (mod 4)` are exactly the 17 primes in the §4 table. Minimality claims (rows 2–3 of §1, all `h` values in §4) were not re-verified.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Linked from `Drop-factor-ladder.md`, `Drop-factor-swaps.md`, `Index-ladders.md`, `Prime-tree-edges.md`, `Sign-mirror.md`, status notes.
- **Red flags:** none seen on a triage reading. The note says the obstruction does not force anything about cycles (l. 97–98).
- **Triage class:** Computation log (with an elementary proof of the obstruction).
- **Priority for a full audit:** low — exploratory; the main obstruction is verified above.

### Drop-first-appearances.md (349 lines)
- **Kind:** mixture: analytic proof sketch (equidistribution of first members of first-drop families), a sieve corollary, a PNT corollary, and computation logs (checker `experiments/drop_first_appearances.py`, not run; own tests below).
- **Subject:** For the "families" of starts sharing one admissible first-drop word with `s` ones and `k = ⌈s log₂3⌉` bits, the joint law of the first member `a` (normalized by `2^k`) and the residues of `a` and its landing `d` modulo `M` coprime to 6, as `s → ∞`; consequences for prime first members; exact first appearances of ordinary stopping lengths.
- **Main claims:**
  1. (1), l. 13–31: `(a/U, a mod M, d mod M)` tends to the product of uniform laws, with error `O(B^{−8})`, `B = exp(c log k/log log k)`, uniformly in `M ≤ B`. [sketch: a two-block switching argument (`11101` ↔ `11011`), a uniform lower bound on the mark probability via random-walk ballot estimates, a 3-adic valuation bound, and Erdős–Turán]
  2. §4: `Pr(a + jU prime) ≪ log log k/log k` uniformly in `j`; hence the first `o(log k/log log k)` members are composite with probability → 1. [sketch, Selberg-type sieve from (1)]
  3. §7: normalized first members at iterated prime positions `P^d(j)` are asymptotically uniform for `d ≤ (1−ε) log R/log log R`, and no such positions beyond `(1+ε) log R/log log R`. [sketch; PNT with error term]
  4. §§5–6: exact first appearances (`A_91 = 31`, `B_91 = 11`, `A_96 = 27`, `B_96 = 2785`, four first-prime starts of lengths 114/109/104/99 landing at 20098, the persisting family `x_j + 9^j 2^{70−3j}u`), and for `s = 13`: 1175 of 8045 families start with a prime, 4349 start with at least four composites. [computational; the family persistence is proved in note]
- **External inputs:** Yu's `p`-adic lower bound for linear forms in logarithms (cited as "Theorem 4" of Evertse's lecture notes) at `p = 3`; the Erdős–Turán inequality (via `Drop-prime-boxes.md`); the prime number theorem with error term (Bombieri's notes linked); Dirichlet's theorem; the elementary two-logarithm bound `(U − V)/V ≫ s^{−11}` of `Drop-reset-height.md` (unaudited); `Drop-prime-indices.md` (110/101 construction); `Prime-index-meetings.md` for §6's prime-index statement.
- **Tests (`dfa.py`):** scanning `2 ≤ x ≤ 40000`: `A_91 = 31`, `B_91 = 11`, `A_96 = 27`, first prime of length 96 is 25243 = `P(2785)`, first two starts of length 96 are 27 and 19903; the §6 table (first start, first prime start, its index, class rank, landing 20098) reproduced for all four lengths; `8x_{j+1} − 9x_j = 5, 1, 5`; first primes of lengths 44 and 39 are 251 and 283, both landing at 244; 27 and 31 both land at 23. Enumerating all admissible words with `s = 13`, `k = 21`: 8045 families, 1175 with prime first member, 4349 whose first four members are composite — all as stated.
- **What I checked in the proofs:** only at triage depth. The admissibility characterization, `C/V ≤ s/3`, and the switch increment `D_j = 2^{5j+2}3^{s−t_j−3}` (from the two blocks' contributions) are plausible and consistent; the claim that switches are "independent fair choices conditional on the marked word" (l. 82–84) and the martingale bound (l. 175–184) are standard in shape but were not checked in detail; the valuation step (3) relies on Yu's theorem with heights `O(j + 1 + log k)` — not checked.
- **Lean:** none found.
- **Manuscript:** not in the manuscript (the manuscript's own equidistribution results concern other objects; no first-member families). Linked from `Drop-first-gap.md`, `Drop-index-square.md`, `Drop-prime-common-landing.md`, status notes.
- **Red flags:** none seen on a triage reading. The note is explicit that constants are ineffective and that it says nothing about rank one or about primality at the thin prime positions (l. 31–32, 44, 326–328), and that §6 gives no infinitude of simultaneous prime quadruples (l. 306–307).
- **Triage class:** Paper proof, not audited (relies on Yu's p-adic bound and an unaudited two-log estimate).
- **Priority for a full audit:** medium — a strong unconditional asymptotic equidistribution theorem whose proof is compressed (mark-probability and character-sum steps); nothing downstream in the manuscript or Lean depends on it.

### Drop-first-gap.md (222 lines)
- **Kind:** mixture: proof note on limiting prime densities plus a census log (checker `experiments/drop_first_gap.py`, not run; the `--large` census was not reproduced).
- **Subject:** `A(z)` = least odd `x > 1` whose first strict drop is to `x − z`; for prime `z = P(j)`, the limiting proportion of `j` for which `A(P(j))` has ordinary length 19, and the general rule that the winner is the eligible family with the smallest slope `2^k/(2^k − 3^s)`.
- **Main claims:**
  1. `2z < A(z) ≤ 4z + 1` (l. 13–15). [proved in note]
  2. §2: for primes `z`, the winning family is eventually determined by a periodic rule (smallest slope among families whose unit class mod `D = 2^k − 3^s` contains `z`), and the limiting law of `A(P(j))/P(j)` is atomic on the competing slopes; tail control via a Chernoff survival bound (`λ = 0.967`) and Brun–Titchmarsh. [proved in note, sketch level for the tail]
  3. Headline (l. 19–27): the limiting proportion of `j` with length-19 winner lies strictly between 1.596% and 1.600%; in each of the 29 eligible classes mod 1909 the win rate is between 99.3% and 99.5%; the 29 classes' rates differ by `< 2·10^{−13}`. [computational + proof; conditional on the checker's summation through `k = 1700`]
  4. §4: conditional win rates across lifts mod `1909²` differ by `< 10^{−53}`; §5: phase relation `Dφ(A(z)) − Uφ(z) ≡ ηC (mod 1)`, uniform along it (via Vinogradov's theorem on primes in Bohr sets / irrational rotations). [sketch]
  5. Census to `X = 1.5·10^7`: 970,704 prime distances, 15,663 eligible, 15,578 length-19 wins, 25 doubly prime-index cases; first false positive 124753. [computational, not reproduced]
- **External inputs:** prime number theorem in arithmetic progressions; Brun–Titchmarsh; Vinogradov's equidistribution of `{ηp}` over primes (§5); `Drop-prime-indices.md` (30 families of length 19, affine formula), `Drop-prime-phase.md` (η).
- **Tests (`dfg.py`):** `P(28) = 107`, `A(107) = 231 → 124`, `P(231) = 1453`, `A(1453) = 3119 → 1666` reproduced; `φ(517135) = 406464` and `2034/406464 > 0.005`; `29/1804 × [0.993, 0.995] = [1.5963%, 1.5995%]`, inside the stated bounds; Chernoff constant `1.35·1.7^{−29/46} = 0.96616 < 0.967`; among faster levels (`2^k/E < 4096/1909`, `k = ⌈s log₂3⌉`) the first with `83 | E` is `(460, 730)`, the first with `23 | E` is `(518, 822)`, the first with `23²` or `83²` dividing `E` is `(2790, 4423)` with `23² | E` — all as stated. Re-derived the bounds on `A(z)`, the uniqueness `x_w(z) = (Uz + C)/D`, the "contracting prefix forces a real drop" step (`C < 3^n < x`), and `D/φ(D) ≤ k + 1`. The upper bound 0.007 on the loss (summation to `k = 1700`) was not recomputed.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Linked from status notes only.
- **Red flags:** none seen on a triage reading. Minor: the link given for the prime number theorem in progressions (l. 82) points to an encyclopedia page on Brun–Titchmarsh. The note is explicit that its bounds are asymptotic with no finite-sample claim (l. 187–188) and that it implies nothing about cycle closure (l. 217–219).
- **Triage class:** Paper proof, not audited (limiting densities rely on standard analytic number theory and on the checker's numerical summation).
- **Priority for a full audit:** low — a self-contained curiosity; key constants re-checked; not used downstream.
