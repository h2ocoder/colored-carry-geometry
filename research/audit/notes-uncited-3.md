# Triage of uncited research notes, batch 3 (`Drop-free-excursions` to `Drop-return-cost`)

## Summary

1. **What this is.** A triage: one careful reading of each note, to classify it and decide what deserves a real audit. It is not a proof audit. Nothing in these 44 notes proves the Collatz conjecture or excludes all cycles or divergence; almost every note says so itself.
2. **Coverage.** All 44 notes of the batch (12,450 lines) have an entry below, in the order of the batch list. All 44 were read in full; none was only skimmed. Reading in full is not verifying: unless an entry says a step was followed, its proofs are "not checked in detail".
3. **Proofs actually followed step by step (no error found):** the whole of `Drop-rational-cycles.md` including its appendix; §1 of `Drop-reset-height.md`; §1 of `Drop-reset-transfer.md`; Theorem 1 of `Drop-landing-tree.md`; §2 of `Drop-prime-ambiguity.md` except its last paragraph and bound (3); the short proofs of §§2–5 of `Drop-prime-indices.md`; §§1–3 of `Drop-return-cost.md` and the arithmetic of its §6. Everything else is unaudited.
4. **Triage classes.** Paper proof, not audited: 34. Conditional: 8. Heuristic or exploratory: 2. Lean-backed: 0. Computation log: 0. Superseded: 0. Index or plan: 0.
5. **The 8 conditional notes.** `Drop-imperfect-repetitions.md` (on the internal, unaudited `Drop-elementary-period.md`); `Drop-phase-dimension.md` (Fan–Queffélec–Queffélec); `Drop-phase-moduli.md` and `Drop-reset-root.md` (Yu's p-adic bound for linear forms in logarithms); `Drop-prime-boxes.md`, `Drop-prime-candidates.md`, `Drop-prime-common-landing.md`, `Drop-prime-tree.md` (Maynard's dense-clusters theorem, with Vinogradov–Vaughan and Bombieri–Vinogradov). Several "paper proof" notes also have conditional parts, named in their entries.
6. **Lean and manuscript.** No note of the batch is named in any Lean module or in `paper/colored_carry_geometry.tex`, and no claim of the batch has a Lean counterpart. Lean contains only ingredients (parity lifting in `ParityCoding.lean` and `ParityTwoSided.lean`, an integer prefix-gap lemma in `PrefixGap.lean`) and one `n = 27` first-drop example in `Lifts.lean`.
7. **Checks run.** 34 repository checkers were re-run without writing to the repository; all exit with status 0 and print the numbers quoted in the notes. `drop_index_returns.cpp` was compiled in scratch and run. `drop_nested_figure.py` was not run (it always writes a PNG). 15 independent scratch scripts recomputed tables, examples and constants; they agree with the notes in every case except the wording issue in item 8.
8. **Red flag, confirmed (minor, wording):** `Drop-prime-ambiguity.md` line 24 says of six distances "Every pair has exact gcd 12"; `gcd(1655556, 912156) = 84`. The sentence is true for the pair in each table row, false for one of the 15 pairs among all six. No mathematical consequence.
9. **Unconfirmed concerns (steps I could not verify; not shown to be errors).** `Drop-free-excursions.md`: order of exposure and conditioning in §§3, 5–6. `Drop-incompatibility.md`: the combinatorial §2 (lines 173–241) on which (6), (7) rest. `Drop-landing-tree.md`: §3 lines 200–223 and the inequalities of §4. `Drop-overlap-avoidance.md`: the mod-3 case analysis of §4 (lines 233–285). `Drop-joint-rank.md`: integer hypotheses of §3 against the rational control of §4. `Drop-prime-completions.md`: fresh-bit counts and exposure order in the union bound of §2. `Drop-return-cost.md`: estimate (7), an adaptation of `Cycle-excursion-cost.md` to an arc, on which §6 depends with a margin of about 0.0005 S. `Drop-phase-moduli.md`, `Drop-reset-root.md`: the form of Yu's bound, quoted from secondary lecture notes. `Drop-prime-boxes.md`, `Drop-prime-common-landing.md`: the verification of Maynard's Hypothesis 1 and the exact clauses of his Theorem 3.1. `Drop-phase-dimension.md`: citations not checked, including one arXiv identifier. `Drop-pruned-lifts.md`: the exhaustive enumeration rests on the repository's own program.
10. **Thin but true numerical margins (recomputed).** `Drop-reset-height.md`: `log C / log(1/E) = 10.9472 < 10.95` and five exponent comparisons within 0.001. `Drop-polynomial-line.md`, `Drop-prime-candidates.md`: `1.0827 < 13/12`, `5.4134 < 65/12`. `Drop-free-excursions.md`: `0.09994 < 0.1`. `Drop-return-cost.md` and `Drop-landing-cap.md`: `Omega/S = 0.541744` against the quoted `0.54174`.
11. **High priority for a full audit (4):** `Drop-incompatibility.md`, `Drop-landing-tree.md`, `Drop-overlap-avoidance.md` (structural statements about every hypothetical integer cycle, cited by many notes) and `Drop-reset-height.md` (an unconditional elementary bound `|l ln 2 - j ln 3| >> j^(-10.95)` that at least six notes cite, plus counting theorems).
12. **Medium priority (11):** `Drop-free-excursions.md`, `Drop-imperfect-repetitions.md`, `Drop-landing-cap.md`, `Drop-nested-compatibility.md`, `Drop-paired-excursions.md`, `Drop-phase-recovery.md`, `Drop-pruned-lifts.md`, `Drop-rational-cycles.md`, `Drop-reset-root.md`, `Drop-reset-transfer.md`, `Drop-return-cost.md`. The other 29 are low.
13. **Load-bearing notes outside this batch.** `Drop-elementary-period.md` (`m < s^20` for every positive integer cycle, and `lcm(1..d) < 3.025^d`) is used by `Drop-free-excursions`, `Drop-imperfect-repetitions`, `Drop-incompatibility` §1, `Drop-paired-excursions`, `Drop-local-survival`, `Drop-middle-interval`, `Drop-polynomial-line`, `Drop-polynomial-primes`, `Drop-reset-height` and `Drop-return-cost`; I read it in full but did not audit it, and it should be audited before any of them. Also: `Cycle-excursion-cost.md` (for `Drop-return-cost` §§5–6), `Drop-spine-crt.md` and `Drop-branch-weight.md` (for `Drop-pruned-lifts`, `Drop-phase-lock`, `Drop-middle-interval`), and `Drop-spine-spacing.md`, `Drop-switch-lifts.md`, `Drop-stride-chains.md`, `Drop-close-completions.md` (for the constructions).
14. **Shape of the batch.** Most notes are constructions of rational cycles, open integer paths or integer candidates that pass a stated list of necessary tests; they show that those tests cannot by themselves give a contradiction, and they make no positive claim about integer cycles. The notes that do assert something about hypothetical integer cycles, always under stated hypotheses, are `Drop-incompatibility`, `Drop-landing-tree`, `Drop-overlap-avoidance`, `Drop-landing-cap`, `Drop-imperfect-repetitions`, `Drop-paired-excursions`, `Drop-middle-interval`, `Drop-phase-lock`, `Drop-pruned-lifts`, `Drop-reset-height` and `Drop-return-cost`.

## Conventions used in the entries

"Script re-run" means I ran the note's checker with `python3 -B experiments/<name>.py` from the project
root on 18 December 2026 (with `PYTHONDONTWRITEBYTECODE=1`, no file written to the repository) and it
exited with status 0; the script's own assertions are then the evidence, not my reading of its code,
unless I say I read the code. Scratch tests and the saved checker outputs are in
`/tmp/claude-0/s/201949378022/scratchpad/notes/notes-uncited-3/` (outputs under `runs/`). Lean searches
were made with Grep over `lean/ColoredCarry/*.lean`; no Lean was run. "Not checked in detail" means
exactly that. Line numbers refer to the note being described.

---

### Drop-free-excursions.md (440 lines)
- **Kind:** proof note (asymptotic existence theorem by a probabilistic construction) plus one finite witness checked by a script. Read in full.
- **Subject:** Positive *rational* Collatz cycles (odd denominator, explicitly not integral) with very high excursions in which every pair of states satisfies the spacing inequality `|x-y| >= s^(1/20) 2^(v2) 3^(v3)`; meant as a counter-family showing that pairwise spacing tests plus local integrality cannot by themselves exclude cycles.
- **Main claims:**
  1. Elementary two-sided bound `|j*alpha - l| >> j^(-40)` for `alpha = log_2 3` (§1), a variant of the one-sided lemma of `Drop-elementary-period.md` [sketch; relies on that note's estimates].
  2. Tile family (`S 1^7 0^4` rising, `S 1^7 0^5` falling, `S` in {1101,1110}) has a unique minimum and `O(1+log R)` states below `R m` [proved in note].
  3. Random switches give, with positive probability, the spacing bound (1) for all pairs, cancellation of all primes `5 <= p <= X ~ sqrt(ln s lnln s)` with prescribed residues of the minimum, and reduced denominator `> 2^(s/25)` (§§3–6) [proved in note; probabilistic details not checked in detail].
  4. A genuine integer trajectory shadows the cycle for `>> ln s` steps both ways around the minimum (§5) [proved in note; not checked in detail].
  5. Finite witness `s=306, N=485`, 117,370 pairs, least ratio between 3.77 and 3.78, prime 929 cancels [computational; script re-run, passes].
- **External inputs:** none published. Internal: `Drop-elementary-period.md` (lcm bound `lcm(1..d) < 3.025^d`, the integral construction) and `Drop-control-periods.md` (elementary prime count, lifting the exponent); both unaudited and outside this batch.
- **Lean:** none corresponding. Only the ingredient "common parity prefix of length k gives a factor 2^k in the difference" exists for integers (denominator 1): `ResonantClosure.prefix_gap` in `PrefixGap.lean`, `scalar_parity_prefix_dvd` in `ParityCoding.lean`. Nothing about the 3-adic common past, the family, or the bound (2).
- **Manuscript:** not in the manuscript (the manuscript uses the published Rhin bound, lines 1016–1052, 3353, not this elementary one).
- **Red flags:** none seen on a triage reading. Tested: the constants `A*4.023e-9 < 1/10` (0.09994, tight), `AC < 10^19`, `max |P|/x^d = 4.0229e-9`, signs `c_d < 0 < c_(d-1)` for k = 1, 3, 5, tile heights, the exponents `6^(L/32) = q^0.0808` and `2048 log_2 6 = 5294 < 5500` (scratch `freeexc_consts.py`). The claim is stated for rational cycles only and the note says so (lines 40–41, 436–439). Unconfirmed concern, not an error: the pair estimate (5) and the exposure order in §§3 and 5–6 (counts chosen after exposing the ends, then a union bound "for the original sequences") are intricate and I did not verify that the conditioning is consistent.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — a strong existence theorem with a long probabilistic proof, but about rational cycles and used only as a counter-family; it depends on `Drop-elementary-period.md`, which should be audited first.

### Drop-gap-distribution.md (193 lines)
- **Kind:** proof note. Read in full.
- **Subject:** Limit law of `gcd(x, d)` where `d` is the first-drop destination of `x`, conditional on a first drop with `s` odd steps and `k = ceil(s log_2 3)` shortened steps, in the order of limits `X -> infinity` first, then `s -> infinity`.
- **Main claims:**
  1. `lim_s lim_X Pr(gcd(x,d) = r | counts s,k) = 9/(pi^2 r^2)` for `gcd(r,6)=1`, and 0 otherwise [proved in note].
  2. In the inner limit all surviving words (positive partial sums) have equal weight; `Pr(E) >= 1/(n(n+1))` by a cycle-lemma rotation [proved in note].
  3. Fourier bound (2) and equidistribution (3) of the offset `C` modulo `M` coprime to 6, uniformly for `log M <= c sqrt(s)`, using the switch `1110 <-> 1101` [proved in note].
  4. `gcd(x,d) = gcd(x,C)` and tail bounds for primes above a cutoff [proved in note].
- **External inputs:** none (uses `zeta(2) = pi^2/6`).
- **Lean:** none found (searched "gcd", "first drop", "fullSum"; `DropSum.lean` is about sums along a prefix, a different statement).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. I followed the run argument in §2 (`3^b y_(j+1) = 16 y_j`, `81+16 < 100`, `16^(L-1) >= M`) and the Euler product `prod_(p>=5)(1-p^-2) = 9/pi^2`. Numerical test (scratch `gapdist.py`, 400,000 random 200-bit odd starts): `Pr(gcd=1)` is 0.906–0.913 for `s >= 8` (predicted 0.9119), `Pr(gcd=5)` 0.037–0.040 (predicted 0.0365), and `k = ceil(s alpha)` in every sample. The note is careful about the order of limits and says it does not assert that every start drops (lines 191–192).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — self-contained distributional statement, numerically consistent, nothing depends on it.

### Drop-imperfect-repetitions.md (317 lines)
- **Kind:** proof note with a checker. Read in full.
- **Subject:** A 2-adic/3-adic separation bound for `r` consecutive blocks of equal counts whose parity words are not identical (two alternative words in any order, or one adjacent swap moving regularly), and its use to show that certain modified "returns" of a recursive rational family have denominator > 1.
- **Main claims:**
  1. Weighted combination lemma (1): if integer weights kill the constants over `L` shifts then `h W >= 2 V^L / sum|w_i|` [proved in note; followed].
  2. Theorem (2): with at most two constants and `(L+1)(L+2)/2 <= r`, `h W >= 2^q V^L / ((q+1) q^(q/2))` for some `q <= L+1`; general alphabet version with `binom(L+M,M) <= r` [proved in note; the rank argument via a linear recurrence and Hadamard's inequality was followed and looks right, not checked line by line].
  3. Moving swap (5): `h W > 3^((r-2)d - b)` [proved in note; followed].
  4. Exclusion (§4): the period `11 A_0 ... A_(r-1) 11000` with `d >= 64, r >= 33` or `(d,k,r) = (12,19,33)` and at most two words (or moving edits) has reduced denominator `h > 1` [proved in note, conditional on `m < s^20` from `Drop-elementary-period.md`].
  5. Two explicit examples with `s = 59,744`, `N = 94,692` and 94,678- / 94,681-bit denominators [computational; script re-run, passes].
- **External inputs:** none published. Internal: `m < s^20` of `Drop-elementary-period.md` applied to *rational* cycles (the note argues at lines 240–245 that the proof uses only the log product and the integer counts; I read that note's §§1–4 and this is so: its inputs are `Lambda < s/(3m)` and facts about the integers `s, N`), and the return equation of `Drop-return-cost.md`.
- **Lean:** none corresponding; ingredient `ResonantClosure.prefix_gap` (`PrefixGap.lean`) is the equal-block, integer case of (1).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked by hand: `x_0 = (9X+5)/4`, `x_r = (32X-5)/9`, `W < x_0`, `(V/U)^r < 128/81`, the numerical inequality at `(d,L) = (64,6)` (288 − 1 − 240 > 0), `3^12 > 2^19`, `412 log_2 3 > 653`, and `m < 2^14` for `s=400, N=634`. Scope is stated correctly ("stated structural classes", "leave general cycle closure open", lines 315–316).
- **Triage class:** Conditional (on `Drop-elementary-period.md`, an unaudited internal note; no published input).
- **Priority for a full audit:** medium — unconditional-looking exclusion for a structural class; correctness hinges on the elementary period bound.

### Drop-incompatibility.md (449 lines)
- **Kind:** mixture: proof note (several results) + numerical tables from a checker + a programme statement ("What is still needed"). Read in full.
- **Subject:** Whether the arithmetic of first drops that share a landing can obstruct integer cycles. Proves non-integrality of one recursive rational family, and for a hypothetical integer cycle bounds `Omega = 3m(N ln 2 - s ln 3)/s` in terms of the number `B` of shared odd landings. States at line 11–12 that the universal exclusion remains open.
- **Main claims:**
  1. For every return `R_j` of the recursive avoidance family, the reduced denominator satisfies `log_2 h > 0.62 N` and `log_2 h / N -> 1` (§1) [proved in note, conditional on `m < s^20` of `Drop-elementary-period.md`].
  2. Decomposition of a positive integer cycle with `m >= 64` into nested "clean" intervals with at most `1+(4+2 floor t)B` lists/deletions below height `2^t m` (§2, eq. 3) [proved in note; not checked in detail — this is the load-bearing combinatorial step].
  3. Recursion (4) for the height profile and the table of bounds on `W` at `m >= 2^71` (§3) [proved in note + computational; script re-run, passes and prints the table values].
  4. Eq. (6): for every positive integer cycle, `m >= 2^71` implies `B >= 1` or `s >= 890,638,885,193` [proved in note + computational, uses "seven height bounds" of `Drop-overlap-avoidance.md` §3].
  5. Eq. (7): `Omega < W << (1 + ln(s/(B+1)))^(-kappa)`, `kappa = ln(9/4)/ln(5.117) > 0.496`, absolute constant [proved in note, conditional on a published Diophantine bound].
- **External inputs:** Fan–Queffélec–Queffélec, Theorem 2.1 (`|d alpha - k| >> d^(-4.117)`) for (7); the hypothesis `m >= 2^71` is explicit and the note attributes it to Bařina (2025), with Göransson (2026) mentioned as unconfirmed; the note says no search computation was rerun (lines 347–351). Internal: `Drop-elementary-period.md`, `Drop-overlap-avoidance.md`, `Drop-landing-tree.md`, `Drop-weighted-prime.md`, `Drop-determinant-obstruction.md`.
- **Lean:** none found for any of the five claims (searched "landing", "valley", "first drop", "Omega"; `Valley.lean`/`ValleyTrace.lean` concern the manuscript's valleys of a different construction). Ingredient only: `ResonantClosure.prefix_gap` for the 2-power divisibility used in (2) of §1, integers only.
- **Manuscript:** not in the manuscript. (The manuscript's cycle bounds use Rhin and Simons–de Weger, lines 1016–1052; the first-drop landing material is absent.)
- **Red flags:** none confirmed. Tested (scratch `incompat_nums.py`, 80-digit decimals): cross determinant of `1193652440098/753110839881` and `217976794617/137528045312` is 1 and `b+d = 890638885193`; `alpha + 0.040119/(3*2^71 ln 2) < 217976794617/137528045312` holds with margin `1.26e-24` against a gap of `9.43e-24`; `Omega = 0.216629` at `(209585477303, 332185122221, 2^71)`; `0.04628 m/2^71` reproduced; the eight-term sum is 0.040119; `400^20 < 2^200`; `6487^50 < 2^634`; defects 7, 47, 295, 1631, 6487. Unconfirmed concerns: (a) §2 (lines 173–241) is a dense combinatorial argument on which (6) and (7) rest and I could not verify it on this reading; it cannot be tested on an integer cycle because none is known, though the checker reports "forest checks on rotated rational words". (b) Eq. (6) is boxed as holding "for every period"; it is a necessary condition under `m >= 2^71`, and the note says so in the next sentence (lines 329–330) — wording acceptable. (c) The second and fourth "results at a glance" depend on notes outside this batch.
- **Triage class:** Paper proof, not audited (claim 1 conditional on the internal elementary period bound; claim 5 conditional on Fan–Queffélec–Queffélec; claim 4 has the explicit hypothesis `m >= 2^71`).
- **Priority for a full audit:** high — states quantitative necessary conditions on every positive integer cycle and is the hub that the other landing notes point to.

### Drop-index-returns.md (189 lines)
- **Kind:** mixture: computation log (exact census) + sketched asymptotic arguments. Read in full.
- **Subject:** Loops made of one prime-index arrow `n -> p_n` followed by first-drop arrows back to `n` ("return indices"). Recreational arithmetic; line 11 says it supplies no Collatz cycle.
- **Main claims:**
  1. 35 return indices in `2 <= n <= 5*10^7`; the prime ones are 2, 5, 19, 23, 61, 227, 19997, 308951, 1323577; only 3, 7, 27 reach `P(n)` before their first drop; commuting squares only at the listed values [computational].
  2. Location formula `n = (e^(R+1)/R)(1 + 1/R + O(R^-2))`, `R = 2^k/3^s`, for returns with `k <= sqrt n` [sketch, uses the prime number theorem with error term].
  3. Exact criterion for `s = 2`: `2^k n - 9p - 3 = 2^r`, `1 <= r <= k-2` [proved in note].
  4. In `[X, 2X]` all returns of length `k <= c (log X)^(1/11)` share one `(k,s)`; if `n` and `P(n)` are both return indices one return is longer than `c'(log n/loglog n)^(1/11)` [sketch].
  5. The number of return indices up to `X` is `<= X^(H_2(log_3 2)+o(1)) = O(X^0.95)` [sketch, conditional].
- **External inputs:** prime number theorem with explicit error term (arXiv 2206.12557, as linked); Guth–Maynard, Corollary 1.3 (via `Prime-index-meetings.md`) for claim 5; the internal two-logarithm bound of `Drop-reset-height.md` (exponent written as 11) for claim 4.
- **Lean:** none found (searched "prime", "Nat.nth", "index"; `PrimeCuts.lean`, `ExclusivePrimes.lean`, `DominantPrime.lean` are about primes dividing denominators, unrelated).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested: I compiled `drop_index_returns.cpp` to the scratch directory and ran it (11 s): it prints "35 returns, 9 prime indices", the listed prime indices, the `(k,s)` table entries and "double squares: 3 71 394 1817". An independent Python check (scratch `index_returns.py`) up to `n = 1.8*10^6` gives the same 28 return indices in that range and the same nine primes; two-term values 19,996.7 and 307,234.7; `H_2(log_3 2) = 0.94996`. The asymptotic claims 2, 4, 5 are sketches whose error terms I did not check.
- **Triage class:** Heuristic or exploratory (exact census plus sketched asymptotics; no bearing on cycles or divergence).
- **Priority for a full audit:** low — side topic, nothing depends on it.

### Drop-index-square.md (163 lines)
- **Kind:** mixture: finite certificate + short proofs + one asymptotic sketch. Read in full.
- **Subject:** The coincidence `T^5(P(23)) = P(T^5(23)) = T^5(27) = 71` and the two index returns `T^59(83) = 23`, `T^59(71) = 20`; uniqueness of these among returns with counts (59, 36); an asymptotic obstruction to "synchronized squares". Line 161–162: no nontrivial Collatz cycle follows.
- **Main claims:**
  1. The five-step table and the ten "smallest start of its first-drop length" states on the descent of 27 [computational].
  2. For `x ≡ 11 (mod 16)`, `T^4(x) = T^4(3x+2) = (27x+23)/16`; the lifted family `x = 27 + 2^59 t`, etc. [proved in note].
  3. `P(n) <= 4n` implies `n <= 606`; in that window the up-links are exactly `n = 3, 7, 27` and the returns exactly `2, 4, 5, 10, 14, 19, 20, 23`; hence the (59,36) returns are only 20 and 23 [proved in note + computational].
  4. If `m = T^k(n)` and `P(m) = T^k(P(n))` then `k >= (2/3) log_2(n log n) - O(1)` and (1) holds [sketch].
- **External inputs:** Dirichlet's theorem (only for a remark); prime number theorem with error `O(t/log^16 t)` (arXiv 2206.12557 as linked) and the internal two-log bound of `Drop-reset-height.md` for claim 4.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested: script re-run passes; scratch `index_returns.py` confirms the table rows, `T^59(83) = 23`, `T^59(71) = 20`, `T^14(27) = 103 = P(27)`, the two window lists (returns with `n <= 606` outside the window `P(n) <= 4n`, namely 46, 61, 94, 227, 235, 466, are correctly not listed), and `2^59/3^36 = 3.84 < 4`. Checked by hand `pi(z) <= 48z/210 + 52 => n <= 606` and the `x ≡ 11 (mod 16)` merger. Claim 4 not checked in detail.
- **Triage class:** Heuristic or exploratory (a finite certificate of a curiosity plus a sketch).
- **Priority for a full audit:** low — side topic.

### Drop-internal-sampling.md (498 lines)
- **Kind:** proof note (probability on parity words). Read in full; §6 (insertion estimate) read but not followed step by step.
- **Subject:** How to sample occurrences of a fixed first-drop word class inside one long orbit so that the labels "distance divisible by 3" are exactly i.i.d. Bernoulli(`T_s`) in two word models, and how many samples an orbit segment supplies.
- **Main claims:**
  1. Sampling lemma: marked occurrences `1 W`, `W` in `W_s`, are disjoint and, conditional on positions and exterior, independent and uniform on `W_s` [proved in note; followed].
  2. Rule (2): `3 | u - v` iff the trailing-zero count `J` is odd [proved in note; checked by hand, and on the example 11010/11100].
  3. Sample-size bounds (5), (6) and transfer from independent bits to a uniform large family at cost of a constant [proved in note; relies on walk estimates of `Drop-wedge-estimate.md` and `Drop-ternary-phases.md`].
  4. Transfer to actual integers with explicit exceptional sets (7), (8) [proved in note].
  5. Poisson limit for rare hits and an `m^5 log(1/delta)` lower bound for label-only decoding (§§6–7) [sketch].
- **External inputs:** none published (Hoeffding, Kolmogorov's maximal inequality, Stirling). Internal: `Drop-ternary-phases.md`, `Drop-length-decoder.md`, `Drop-suffix-decoder.md`, `Drop-phase-recovery.md`, `Drop-wedge-estimate.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked `lambda = alpha(log 2 + p log p + q log q) = 0.05498`. The note states its scope correctly (lines 301–305 and 494–497: abstract word experiment, no typicality claim for a hypothetical cycle).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — statistical statements about typical starts; no arithmetic conclusion about cycles rests on it.

### Drop-joint-rank.md (175 lines)
- **Kind:** proof note with a checker. Read in full; I could not follow §§2–3 independently because they use the notation and results of `Drop-phase-lock.md` (this batch) and `Drop-weighted-rank.md` (outside it).
- **Subject:** In the "paired family" of rational lines, the matrix of `L` consecutive forward endpoints together with `L` rescaled backward endpoints has rank `2L` on a segment of `O(L log L)` pairs; a nonintegral rational example has the same rank, so rank does not decide integer closure.
- **Main claims:**
  1. Carry-pattern lemma: among `b+B` consecutive rows every initial-zero length `1..L` occurs (three-gap argument with consecutive convergent denominators `b < L <= B`) [proved in note; not checked in detail].
  2. `v_3(det A) = 0`, `v_2(det A) = -3(L-1)` for any decoration by units at 2 and 3 [proved in note; not checked in detail].
  3. Theorem: rank `2L` under `m_* <= 2^(59L)` and enough pairs [proved in note, relies on the forward rank theorem of `Drop-weighted-rank.md`].
  4. Rational control: full joint rank coexists with a reduced denominator > 1 (`n=1269, q=7468`, 23,660-bit denominator, rank 26 at `L=13`) [computational; script re-run, passes].
- **External inputs:** none published (Hadamard's inequality, continued-fraction best approximation). Internal: `Drop-phase-lock.md`, `Drop-weighted-rank.md`, `Drop-spine-spacing.md`.
- **Lean:** none found (searched "rank", "det"; `CompanionRank.lean` is the manuscript's companion-rank theorem, unrelated).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note states that the result gives no closure argument (lines 169–174). Not checked: whether "integer closure" hypotheses in §3 ("whole integer line", `x_(t+i)` integers) are used consistently with the rational control of §4, where the same rank is only verified numerically modulo 1,000,003.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a negative/structural result inside one constructed family; audit only together with `Drop-phase-lock.md`.

### Drop-landing-cap.md (264 lines)
- **Kind:** proof note with a checker (the registry's keyword counts 0/0/0/0 are misleading: it contains complete short proofs). Read in full.
- **Subject:** Upper bound on the number `K` of odd starts in a positive integer cycle whose first strict drop ends at one given visit, from rational approximations of `log_2 3`; numerical consequences for one hypothetical pair `(S,N)` with `m >= 2^71`.
- **Main claims:**
  1. General bound (1): if `P/Q > alpha + 1/(3 m ln 2)` then `K <= Q + PS - QN - 1` [proved in note; followed and agrees].
  2. Convergent bound (2): `K + 1 <= S/q + q(1+Delta)` for `|p - q alpha| < 1/q` [proved in note; followed].
  3. `K << S^(nu/(1+nu))`, `nu = 4.117` [proved in note, conditional on a published irrationality measure].
  4. For `S = 72,057,431,991`, `N = 114,208,327,604`, `m >= 2^71`: `K <= 197,242`, an even landing has at most 193,382 odd starts, and the table of landing-height restrictions [proved in note + computational; script re-run, prints the same table].
- **External inputs:** Fan–Queffélec–Queffélec irrationality measure (via `Drop-phase-dimension.md` §6) for claim 3; `Delta < 0.072` from `Cycle-visit-count.md` (internal) for the sublinearity remark; the hypothesis `m >= 2^71` is explicit in claim 4.
- **Lean:** none found for these bounds. (`SuccessorCapacity.lean`, `VisitPacking.lean` treat different counting statements of the manuscript.)
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (scratch, 70-digit decimals): `PS - QN = 6706`, `PD - QT = 1`, `Q + PS - QN - 1 = 197242`, `P/Q - alpha - 1/(3*2^71 ln 2) = 4.9e-13 > 0`, `S*eps = 6706.0000015`, `1/eps < D + 56Q`, `3B ln2 Delta/S = 0.541744`, `665 alpha - 1054 = 6.3e-5`, grid constant 0.72176, `sum l_i = 263065` exactly. The table is stated as necessary conditions for a period not known to exist (lines 52–54).
- **Triage class:** Paper proof, not audited (claim 3 conditional on Fan–Queffélec–Queffélec; claim 4 has the explicit hypothesis `m >= 2^71`).
- **Priority for a full audit:** medium — claim 1 is a clean general statement about integer cycles that other landing notes reuse; the proof is short and I found no problem in it.

### Drop-landing-law.md (368 lines)
- **Kind:** proof note (probability on parity bits) with a certified numerical table. Read in full.
- **Subject:** The joint law of `K` (number of odd first drops ending at a given time) and `M` (how many of those distances are divisible by 3) for the initial segment of the trajectory of a random large integer, and inside/at the end of a random long first-drop family.
- **Main claims:**
  1. Renewal ("ladder") formula (2): `Pr(K >= k) = q <mu^(*k)>`, `E K = theta` [proved in note; followed].
  2. Complete law (3) of `(K, M, y mod 3)` in terms of the signed ladder measures [proved in note; not checked in detail].
  3. The nine-digit table (e.g. `Pr(K=2) = 0.097118304`, `Pr(M=2 | K=2) = 0.384755342`) with truncation error `< 3.68e-16` [computational, certified by the checker; script re-run prints the same digits].
  4. Convergence of empirical frequencies along one trajectory in total variation, for a uniform integer (`theta = 1/2`) and a uniform family (`theta = 1/alpha`) [proved in note; relies on walk estimates in `Drop-wedge-estimate.md`, `Drop-ternary-phases.md`, `Drop-internal-sampling.md`].
  5. Exact law (7) at the outer landing and non-convergence of that law along levels (the 19/21 oscillation) [proved in note + computational table through level 10].
- **External inputs:** none published (bounded differences inequality). Internal notes as listed.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Independent Monte Carlo test (scratch `landing_law_mc.py`, 150 random 6000-bit integers, 420,000 sampled times, stack-based next-smaller computation on the actual integers): mean `K` 0.5005 (predicted 1/2); `Pr(K>=1,2,3)` = 0.3569, 0.1196, 0.0226 (table 0.3568, 0.1195, 0.0224); `Pr(K=2)` 0.0970 (0.0971); `Pr(M=2 | K=2)` 0.3856 (0.3848). The note says none of these probabilities describes a hypothetical cycle (line 39–40).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — distributional result about typical starts, numerically confirmed; no arithmetic conclusion depends on it.

### Drop-landing-tree.md (363 lines)
- **Kind:** proof note with a checker. Read in full; Theorem 1 followed step by step, §§3–4 of Theorem 2 read but not verified.
- **Subject:** Combinatorics of first drops on a hypothetical nontrivial positive integer cycle: the "next strictly smaller value" tree, exact counts of occupied and shared landings, and a lower bound for shared low odd landings in terms of the cycle product.
- **Main claims:**
  1. Theorem 1, eq. (1): on any nontrivial positive integer cycle with `s` odd and `N` shortened steps, `#{y : K_y > 0} = N - s`, `sum (K_y - 1)_+ = 2s - N - 1`, `#{y : K_y = 1} <= floor(s/2)` [proved in note; I followed the local identity (4) and the "no odd input given out twice" argument, including one case the text leaves implicit, and found no gap].
  2. Eq. (2): at least `N - s - floor(s/2) > (log_2 3 - 3/2) s` distinct shared landings; no period or height cutoff [proved in note; follows from 1 and `N > s log_2 3`].
  3. Sharpness on the rational family of `Drop-rational-cycles.md`; finite-segment version for one completed first drop [proved in note + computational].
  4. Theorem 2, eq. (3): for `m >= 2^37`, `5.651 max(1,B) > 6m(N ln 2 - s ln 3) - 0.85736 s`, `B` = shared landings below `2m` [proved in note with 31 machine-checked inequalities; the piece decomposition in §3 not checked in detail].
  5. For `(s,N) = j(72,057,431,991, 114,208,327,604)` and `m >= 2^71`: more than `s/25` distinct odd landings with two even distances (conditional on that hypothetical period) [proved in note + computational].
- **External inputs:** none published. Explicit hypotheses `m >= 2^37` (Theorem 2) and `m >= 2^71` (claim 5); "3 and 5 reach 1" for `m >= 7`.
- **Lean:** none found (searched "landing", "first drop", "next smaller", "stopping", "record"; the only first-drop statement in Lean is the example `scalarOrbit27_drop` / `split27_no_lift_to_first_drop` in `Lifts.lean`, unrelated).
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Tested: script re-run passes ("31 potential inequalities", 9,997 finite drops, 528 + 231 rational cycles). Independent brute force (scratch `landing_tree_test.py`): for all odd `7 <= X <= 60000`, the completed first drop has exactly `b` occupied landings, `sum K = s`, at least `b - 1 - floor(s/2)` shared landings, and every single landing satisfies (6) `4y <= 3x + 1`; 0 violations in 29,997 starts. Arithmetic of claim 5 checked: `0.54174*2 - 0.85736 = 0.22612 > 5.651/25 = 0.22604` (tight margin, holds). Unconfirmed concern: §3 lines 200–223 ("every later piece has length at most two") and the 24+7 inequalities of §4 were not verified by me beyond the script passing. Wording is careful: "We do not assume that such a cycle exists"; "do not force a shared odd prime on every hypothetical cycle".
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high — Theorem 1 is a strong unconditional statement about every hypothetical cycle and `Drop-incompatibility.md`, `Drop-overlap-avoidance.md`, `Drop-landing-cap.md` build on it. It is short enough to formalize.

### Drop-length-decoder.md (193 lines)
- **Kind:** proof note (finite-level theorem with a machine-checked induction base) depending on `Drop-phase-recovery.md`. Read in full.
- **Subject:** The limiting probability `C_s` that two consecutive level-`s` first drops both have distance divisible by 3 determines the two spacings between the three preceding entries of the list of first-drop lengths 3, 6, 8, 11, 13, 16, ...
- **Main claims:**
  1. Theorem: for every `s >= 8`, thresholds 16.951% and 17.2% on `C_s` decode `(L_(s-2) - L_(s-3), L_(s-1) - L_(s-2))`; the rule fails at `s = 7` (`C_7 = 229/1350`) [proved in note for `s >= 14` by a monotone averaging argument from a time-20 computation, using §§2–4 of `Drop-phase-recovery.md`; exact fractions for `8 <= s <= 13`].
  2. Asymptotic extension: `C_s` to accuracy `a_1 m^(-5/2)` determines the previous `m <= a_0 s^(2/5)` spacings, constants not explicit [proved in note, conditional on Theorems 1–2 of `Drop-phase-recovery.md`].
- **External inputs:** none published. Internal: `Drop-phase-recovery.md`, `Drop-ternary-phases.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Independent recomputation (scratch `length_decoder.py`, dynamic programming over admissible words plus a brute-force check on integers at `s = 5`): `C_7 = 229/1350`, `C_8 = 3697/21675`, `C_9 = 16165/89787`, `C_10 = 57605/339864`, `C_11 = 497941/2770563`, `C_12 = 1788205/10549656`, `C_13 = 33025717/194166075`, all identical to the note, and the threshold rule is right for `s = 8..13` (smallest margin about `6e-6` at `s = 10, 12`). The checker (`drop_phase_recovery.py`, run without `--plot`) passes. The induction for `s >= 14` was read, not verified. Scope statement at lines 176–180 is accurate.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a curiosity about the length dictionary, verified numerically at small levels; nothing depends on it.

### Drop-local-survival.md (186 lines)
- **Kind:** proof note (one proposition) + exact finite certificate. Read in full; the proof uses definitions from `Drop-middle-interval.md` and `Drop-spine-crt.md` and was not followed independently.
- **Subject:** In the "single-line" lift scheme (words built from `O = 11`, `A = 110`, `Z = 11000`), the necessary exterior tests (CRT congruences and the relaxed middle-interval test) can continue to pass with one fixed candidate minimum `m` for arbitrarily many levels after uniqueness; passing the tests is not the same as having a legal interior.
- **Main claims:**
  1. Proposition: for large `J` and `D = J + floor(J/14)` levels with arbitrary placements there is an integer `m` and infinitely many `(n,q)` passing all exterior congruences and interval tests through level `D`, with `m` unique from level `J` on [proved in note; not checked in detail; uses the bound `>> D^(-40)` of `Drop-free-excursions.md` §1].
  2. Explicit 152-bit `m` that is the least CRT representative after nine, ten and eleven levels (two zero lift digits) [computational; script re-run, passes].
  3. That representative fails on the very next parity bit (`u_11` begins `110`) [computational].
- **External inputs:** none published. Internal: `Drop-middle-interval.md`, `Drop-spine-crt.md`, `Drop-free-excursions.md` §1 (hence `Drop-elementary-period.md`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. `(81/32)^14 = 442,000 > 209,952` checked by hand. The note states that the "discrete interpolation problem remains" (lines 127–129).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a negative result about a test inside one construction; audit only as part of the spine/lift group.

### Drop-middle-interval.md (198 lines)
- **Kind:** proof note with a checker. Read in full.
- **Subject:** For a hypothetical integer cycle cut at its minimum with an exposed prefix `L` and suffix `R`, the normalized offset `B` of the unread middle lies on a lattice with spacing `3^E (1-z)` independent of the block arrangement; under the restrictive "tree hypotheses" of `Drop-spine-crt.md` this leaves at most one candidate minimum per exterior.
- **Main claims:**
  1. Identity (1) `zB = a(1-z)m - af - zc` and lattice (2) with spacing `3^E(1-z)`, no hypothesis on the middle [proved in note; re-derived by hand, agrees].
  2. Under the tree hypotheses, `5z/9 < zB < K_0 W`, `K = 5 - 4(8/9)^5 < 2.781` in the single-line case [proved in note; not checked in detail; uses "15 words" verified by the checker].
  3. Test (4): at most one integer minimum per exterior once `3^E(1-z) >= K - 5z/9` [proved in note from 1–2].
  4. Example `s = 14936, N = 23673`: five of eight one-level orders pass, none of the 80 two-level orders [computational; script re-run prints `[27883, 30799, 31471, 31471, 33391]` and `[]`].
  5. Under single-line hypotheses the number of integer cycles at given counts is `O(delta^(-gamma))`, `gamma <= 0.17609` [proved in note, using the `J^(-40)` bound of `Drop-free-excursions.md` §1].
- **External inputs:** none published. Internal: `Drop-spine-crt.md` (tree hypotheses and forced counts), `Drop-spine-spacing.md`, `Drop-free-excursions.md` §1 → `Drop-elementary-period.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked by hand: the composition giving (1), `aM = 3^E`, `gamma = 0.17609` for `(c_3,c_4) = (8,10)`, `n_3 = 6J - Q_J`. The results are for a hypothetical cycle in a restricted class, and line 188–191 says no universal exclusion follows.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — conditional on hypotheses that define a narrow class (single line of complex blocks); medium only if the spine programme is pursued.

### Drop-nested-compatibility.md (518 lines)
- **Kind:** proof note with a checker (three theorems about finite segments). Read in full; §4 (realization theorem) read but its construction not verified step by step.
- **Subject:** Inside one first-drop word, arrows from odd states to their first lower state are grouped by landing; the note determines which lists of gcds of distances at different landings can occur on lifts of a fixed word, shows conflicts that need `p` landings to detect, and shows that with a free word any nested pattern of gcds is realizable.
- **Main claims:**
  1. Single landing law (1): `G_j(t) = gcd(H, c + dt) = J_j gcd(R_j, t - tau_j)` on the lifts `x_0 = X + 2^N t` [proved in note; followed].
  2. Joint test and density formula (2) `prod_p (p - c_p)/p^(E+1)`; a failure at `p` has a witness of at most `p` landings [proved in note; not checked in detail].
  3. Theorem §3: for every prime `p >= 5` a word `A^p B^p` with `p` strictly nested landings, exactly one of whose gcds is divisible by `p`, every proper sublist of exact gcds realizable and the full list not [proved in note; not checked in detail].
  4. Realization theorem §4: any finite rooted tree of marked landings with arbitrary pairwise gcds `M_v` (and extra prime exponents under two necessary conditions) occurs in one first-drop word [proved in note; long construction, not checked in detail].
  5. Explicit conflicts at 7 (`1111111000010`, `2431 + 8192 t`) and 23, and the 5-fold example `1^5 W^5 0` [computational].
- **External inputs:** none (Bézout, CRT, Fermat's little theorem, irrational rotation). Internal: switches and ternary tails from `Drop-prime-ambiguity.md` (this batch).
- **Lean:** none found (the lift parametrization `X + 2^N t` corresponds to `ParityTwoSided.parityWord_residue_bijective` / `ParityCoding.scalar_parity_prefix_dvd`, an ingredient only).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Independent test (scratch `nested_test.py`, recomputing the arrow groups with a next-smaller stack on actual integers): for the word at 7 over `3 * 7 * 2198` lifts the groups are `{2,3} -> x_10`, `{0,11} -> x_13` and the gcds equal `gcd(7, t-2)` and `gcd(2198, t-59)`, always coprime; both displayed lifts (18,815 and 27,007) reproduce; the word at 23 over 40,000 lifts matches `3 gcd(23, t-4)` and `gcd(86388, t-22137)`; the `W = 1111101000` example matches `3 gcd(5, t-3)`; 0 mismatches. Script re-run passes. Scope (lines 514–517): finite segments, no closing equation, no cycle excluded.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — clean, self-contained theorems; they matter as the reason given elsewhere for why local gcd tests cannot yield an obstruction without extra hypotheses.

### Drop-offset-support.md (189 lines)
- **Kind:** proof note with a checker. Read in full.
- **Subject:** In the same single-line block scheme, the real normalized offset of the missing middle determines (or rejects) every placement choice when only two placements are allowed, because the two candidate intervals are separated by a gap; with all placements the support is an interval.
- **Main claims:**
  1. Recursion (1) `C = a + t_p C_inner` in shifted coordinates `w = v + 5` [proved in note; the three maps of `O, A, Z` re-derived by hand, agree].
  2. Two-choice gap `> 1/80` and width `< 0.224`; linear-time exact decoder [proved in note; constants recomputed by hand: 0.2237 and 0.01286].
  3. Infinite support is a Cantor set of Hausdorff dimension `D` with `r^D + t^D = 1`, `D ≈ 0.702714` [proved in note (standard mass-distribution argument); `D` checked numerically].
  4. Variants: `p in {2,3,4}` still separated (gap `> 1/600`); all `0 <= p <= b` gives an interval [proved in note; not checked in detail].
  5. At `(s,N) = (14936, 23673)` the five one-level candidates fail by real offsets alone (`C < 1.531` vs `C > 1.576`) [computational; script re-run, passes].
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The gap constant `1/80 = 0.0125` is met with little room (0.01286). Line 182–183: "does not exclude all cycles".
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — internal tool of the spine/lift constructions.

### Drop-overlap-avoidance.md (393 lines)
- **Kind:** proof note with a checker (three theorems). Read in full; §§1–2 followed, §§3–4 read with spot checks, not verified line by line.
- **Subject:** What a positive integer cycle would have to look like if no odd landing received two first drops (i.e. no two even distances at a common landing), and additionally if no landing received two distances divisible by 3; plus a recursive family of rational cycles that avoids both.
- **Main claims:**
  1. Under the avoidance hypothesis each valley has exactly one odd child, that child follows `p(y)` immediately, and the period decomposes into an ordered tree of blocks `(1,2)` or `(1,1) B_1 ... B_t (e)`, `e >= 3`, with a factor `9/4` in height per depth (§§1–2) [proved in note; followed, relies on the tree identity of `Drop-landing-tree.md`].
  2. Theorem 1: for a positive integer cycle with `m >= 2^71`, either two odd starts share an odd landing or the listed fractions of odd inputs lie above `5m, 8m, ..., 32m` (e.g. more than 99.9995% above `5m`); and the fraction above `Rm` tends to 1 along any avoiding sequence [proved in note via recursion (3) + computational certificate].
  3. Theorem 2: with `m >= 64` and no pair at a common landing sharing 2 or 3, either some exponent is `>= 5` or all exponents lie in `{1,2,4}`, `s = 2L + 4C`, `N = 3L + 7C`, `s` even [proved in note; not checked in detail].
  4. Theorem 3 / §5: the recursive words `R_j` give positive rational cycles (denominator coprime to 6, unique minimum, `m -> infinity`) avoiding both primes with exponents in `{1,2,4}`; `R_1` has `s = 400`, `N = 634`, `1827 < m < 1828`, multiplicities 200×1, 33×5, 1×34 [proved in note + computational].
- **External inputs:** none published. The hypothesis `m >= 2^71` in Theorem 1 is explicit. Internal: `Drop-landing-tree.md` §1, `Drop-cycle-dichotomy.md` §3, and `Drop-incompatibility.md` §1 for the statement that the family is nonintegral.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Independent check (scratch `avoidance_R1.py`, exact fractions, my own next-smaller computation): `R_1` has `s = 400`, `N = 634`, `1827 < m < 1828`, a 628-bit reduced denominator coprime to 6, a unique minimum, 399 odd first drops with multiplicities `{1: 200, 5: 33, 34: 1}`, no landing with two even distances or two distances divisible by 3, exactly one distance divisible by 3 at each of the 34 shared landings, `N - s = 234` occupied landings and 200 = `s/2` singles (consistent with Theorem 1 of `Drop-landing-tree.md`). Certificate fractions: cross determinant 1, denominators sum to 72,057,431,991, `alpha + 2^-72 < 10439860591/6586818670`, and all four `eta > P - Q alpha` hold. Script re-run prints bounds consistent with the table (e.g. 0.0000047 at `R = 5`, 0.397 at `R = 32`). Unconfirmed concern: §4 (lines 233–285) is a delicate case analysis on residues mod 3 that I read but did not verify; it is exercised only on rational examples. Wording: line 45–46 says the construction and bounds "leave open the existence of an integer cycle" — appropriate.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high — Theorems 1–2 are strong structural statements about hypothetical integer cycles, and `Drop-incompatibility.md`, `Drop-middle-interval.md`, `Drop-return-cost.md` and the spine notes are built on this block tree.

### Drop-paired-excursions.md (387 lines)
- **Kind:** proof note with a checker. Read in full; §§1–4 followed with the arithmetic rechecked, §5 read.
- **Subject:** Hypothetical positive integer cycles whose whole shortened word is a concatenation of blocks `D_j = (110)^j 0` (a restricted word class): how many first drops share a landing with distances divisible by 3, a lower bound on `s`, and a rational comparison family showing that pairing alone does not force long repetitions.
- **Main claims:**
  1. For an integer cycle of form (1): all block boundaries lie in one class modulo `72^r` (`r = min j_i`), so every distance counted in `c_y` is divisible by `72^r` [proved in note; followed and rechecked: class `11 mod 72` for `r = 1`].
  2. `E = #{i : j_i >= 6} - 1` [proved in note; followed] and `E >= 1`, with the quantitative bound (6) [proved in note, conditional on `m < s^20` of `Drop-elementary-period.md` and on "every odd integer below 2^17 descends" checked by the script].
  3. `3 m Lambda < W < (80/3) m^(1/4)` by a prefix-free coding (Kraft) argument, no bound on the maximum [proved in note; followed].
  4. If `m >= 2^71` then `s >= 2,849,242,656,677,982`, and no multiple of the test counts `(72,057,431,991, 114,208,327,604)` is possible for this word class [proved in note + computational].
  5. Comparison theorem: perfectly paired *rational* cycles of type (1) with large minimum, excursion `> 2^(s/11000) m`, no 40th power and longest repeated factor `O(log s)` (Thue–Morse and de Bruijn bits) [proved in note; not checked in detail].
- **External inputs:** none published. Explicit hypothesis `m >= 2^71` in claim 4. Internal: `Drop-elementary-period.md` (claim 2), `Drop-landing-tree.md`, `Drop-single-rigidity.md`, `Cycle-product-band.md` (a remark).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (scratch, 80-digit decimals): `PV - QU = 1`; `F(P,Q) = 1.22e-15 > 0`; `F(U,V) = -2.23e-16 < 0`; `F(P+U, Q+V) = 9.99e-16 > (80/9) 2^(-213/4) = 8.30e-16`; `2(Q + 2V) = 2,849,242,656,677,982`; `gamma = 0.2476 < 1/4`; `3 * 2^71 * Lambda_0 = 3.9e10 > (80/3) 2^18`; determinants of the two small fraction pairs are 1 with denominator sums 94 and 971; `2^(15 + 9*971/40) > 2 * 971^20`. Script re-run passes. The theorem is correctly labelled as depending on the word hypothesis (lines 40–42: "Perfect pairing alone has not been shown to imply it").
- **Triage class:** Paper proof, not audited (claim 2 conditional on the internal elementary period bound).
- **Priority for a full audit:** medium — complete-looking exclusion statements for a restricted word class; correctness of `E >= 1` rests on `Drop-elementary-period.md`.

### Drop-phase-dimension.md (285 lines)
- **Kind:** proof note (real analysis / Diophantine approximation; no Collatz content beyond the choice `alpha = log_2 3`). Read in full; §§4–5 not verified step by step.
- **Subject:** Box and Hausdorff dimension of the closure of the range of a strictly monotone pure-jump function whose jumps sit at the rotation orbit `{s alpha}` and have size `≍ s^(-5/2)`; isolates the geometric part of `Drop-phase-recovery.md`.
- **Main claims:**
  1. `dim_B E = 2/5` [proved in note].
  2. `1/(1 + (3/2) nu) <= dim_H E <= 2/(1 + sqrt(1 + 15 nu)) <= 2/5`, where `nu = limsup log q_(n+1)/log q_n`; equality `2/5` iff `nu = 1`; critical Hausdorff measure positive iff bounded partial quotients [proved in note; not checked in detail].
  3. For `alpha = log_2 3`: `0.13936 < dim_H E <= 0.4` [proved in note, conditional on a published irrationality measure].
  4. Exact almost-sure local exponents (4) of the image measure [proved in note; not checked in detail].
- **External inputs:** Fan–Queffélec–Queffélec, Theorem 2.1 (`||k/alpha|| >> k^(-4.117)`, citing Rhin and Wu–Wang), giving `nu <= 4.117`; comparisons with Kra–Schmeling (2002) and "Edwardes, Theorem 1.1, arXiv:2611.12323" are remarks, not inputs. I did not verify any of these citations (no network use); the arXiv identifier of the last one should be checked by the auditor.
- **Lean:** none found (searched "Hausdorff", "dimH", "box"; `CriticalDimension.lean` and `FiberDimension.lean` are about a different, combinatorial "dimension" in the manuscript).
- **Manuscript:** not in the manuscript. The manuscript uses a different published form of the same kind of input (Lagarias 2009, Lemma 2.2(i), exponent 13.3, lines 3946–3949), not the 4.117 exponent.
- **Red flags:** none seen on a triage reading. Arithmetic checked: `1/(1 + 1.5 * 4.117) = 0.139363`; the positive root of `tau(tau-1) nu d^2 + d = 1` at `tau = 5/2` is `2/(1 + sqrt(1 + 15 nu))`. The hypothesis (1) on jump sizes is an assumption here; whether the first-drop profiles satisfy it is the business of `Drop-phase-recovery.md`.
- **Triage class:** Conditional (Fan–Queffélec–Queffélec for the numerical lower bound; the general theorem itself is a paper proof with no external input).
- **Priority for a full audit:** low — self-contained analysis, peripheral to the arithmetic questions; its §6 is cited by several notes only as the source of the exponent 4.117.

### Drop-phase-lock.md (331 lines)
- **Kind:** proof note with a checker, inside the "whole-line case" of `Drop-spine-crt.md`. Read in full; the arguments depend on bounds imported from `Drop-spine-crt.md` and `Drop-middle-interval.md` and were not verified independently.
- **Subject:** For a hypothetical least nontrivial integer cycle satisfying the tree hypotheses with a single line of complex blocks: the output of every unread block is predicted from its input and slope by `y = 2 floor(lambda u / 2) + 3`, the simple counts follow a rotation, integer closure of a specified word is equivalent to a list of scalar tests, and there is a "reversal clock" on paired stretches.
- **Main claims:**
  1. Counts: `q_i = ceil(i/g)`, every simple count is 3 or 4, phase recursion (3) `phi_(j+1) = {phi_j - eta}` [proved in note, using `m > 4096`, `delta < 11/m` from `Drop-spine-crt.md`].
  2. `1 < d_j < 3` at every cut, hence (1) `y = 2 floor(lambda u/2) + 3`; `y = floor(lambda u) + 3` on a wholly standard line [proved in note + finite rational certificate in the checker].
  3. Scalar tests (5) (and (6) for standard orders) plus forward conditions are necessary and sufficient for the specified word to close integrally [proved in note; not checked in detail].
  4. Reversal clock: one transition every four or five pairs; timing ambiguity of one pair; second crossing with return gaps 26, 148, 122 (and 26, 174, 148) layers [proved in note + computational].
- **External inputs:** none published. Internal: `Drop-spine-crt.md` (tree hypotheses, `m > 4096`), `Drop-middle-interval.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Script re-run passes. The note is explicit that these are necessary conditions inside a hypothetical family and that "a proof that some test must always fail is still missing" (lines 18–19, 325–328). Not checked: the many numerical brackets (2.01 < d < 2.994, 2.474, 2.517, 1.1202, 1.1213, ...), which rest on the checker.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — conditional structure theory for a narrow hypothetical family; audit only with the spine group (`Drop-spine-crt.md` first).

### Drop-phase-lookahead.md (197 lines)
- **Kind:** proof note (continuation of `Drop-phase-lock.md` §5); shares that note's checker. Read in full; proofs not verified independently.
- **Subject:** How many future placement pairs must be read to decide the sign of `d - 5/2` (the "reversal" timing) on standard paired stretches of the hypothetical whole-line family.
- **Main claims:**
  1. After reading `k` pairs the undecided phases lie in at most `2^k` intervals of total length `O((2/mu)^k)`, `mu = 3^10/2^13`; on `J` consecutive pair starts (`J` a convergent denominator) `O(J^tau)` decisions stay open, `tau = log_mu 2` [proved in note; not checked in detail].
  2. No constant lookahead suffices: for every `k`, arbitrarily long finite proper words with equal counts and equal first `k` pairs have opposite signs; both admit open integer paths [proved in note via a Cantor-type construction; not checked in detail].
  3. The set of limiting phases with an infinite paired tail having `d = 5/2` has Hausdorff dimension exactly `tau` [proved in note; not checked in detail].
  4. Finite instance with 3,141 nodes and three common pairs [computational; `drop_phase_lock.py` re-run, passes].
- **External inputs:** none published. Internal: `Drop-phase-lock.md`, `Drop-joint-rank.md` (gap lemma), `Drop-spine-spacing.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. `0.35 < tau < 0.36` checked (`tau = 0.3509`). The note says plainly that "no infinite Collatz path, integer cycle or exact half-integer finite intercept is inferred" (lines 30–31).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a limitation result about one prediction scheme in a hypothetical family.

### Drop-phase-moduli.md (264 lines)
- **Kind:** proof note with a checker. Read in full; §§2–4 not verified independently (§4 modifies the proof of `Drop-polynomial-line.md`).
- **Subject:** On a paired segment of the whole-line family, switching pairs between `(1,2)` and `(2,1)` moves the two inner endpoints through all residue pairs modulo any `M` coprime to 6; consequently *rational* near-returns can match a prescribed integer `m` modulo every integer up to `N^gamma` while still having a huge reduced denominator.
- **Main claims:**
  1. Joint equidistribution of the two endpoint changes modulo `M` (`(M,6) = 1`), relative frequency `(1+o(1))/M^2` when `log(2M) loglog(4M) = o(J)` [proved in note (Fourier + a two-determinant argument); not checked in detail].
  2. Hence `C ≡ D m (mod 5M)` can be arranged for any `m` with `5 | Dm` [proved in note].
  3. For each `gamma < 1/2`, polynomial-count near returns with `m' = C/D ≡ m` modulo every integer `<= N^gamma` coprime to 6 (all `<= N^(1/3)` without coprimality), reduced denominator of `N - o(N)` bits, full joint rank, `0 < |m' - m| < 2^(-Omega(q))` [proved in note, conditional on a published p-adic estimate and on `Drop-polynomial-line.md`].
  4. Finite check: `n = 1269, q = 7468`, all 148,225 reduced pairs modulo 385 reached after 21 switches; mask `0x1eee73` gives `m' ≡ 5 (mod 1925)` with a 23,660-bit denominator [computational; script re-run, passes].
- **External inputs:** Yu's p-adic valuation bound for `2^N 3^(-s) - 1` (quoted from Evertse's lecture notes, "Theorem 4, p. 3") — used only to bound `log M` in claim 3. Internal: `Drop-phase-lock.md`, `Drop-polynomial-line.md`, `Drop-joint-rank.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked by hand: `Delta_h = 3^(2h+8) - 2^(3h+14)`, `Delta_8 - 8 Delta_7 = 3^22`, `3 ∤ Delta_7`, so the two determinants are coprime. Unconfirmed concern: the form in which Yu's bound is used (`v_p(D) << p log N / log p` uniformly in `p >= 5`) is quoted from secondary lecture notes; the exact dependence on `p` should be checked against a primary source. The note states its limits (lines 31–34, 259–263): these are congruences at the minimum of rational objects, and the near returns "deliberately fail a binary test".
- **Triage class:** Conditional (Yu's p-adic linear-forms bound for claim 3; claims 1–2 are paper proofs).
- **Priority for a full audit:** low — a counter-family construction; relevant only if the spine/whole-line programme is audited.

### Drop-phase-recovery.md (561 lines)
- **Kind:** proof note (probability/analysis) with an integer certificate. Read in full; §§3 and 5 (the Pascal comparison and the jump coefficients) read but not verified step by step.
- **Subject:** For two consecutive first drops of the same level `s`, the limiting probability `C_s` that 3 divides both distances determines, as `s -> infinity`, the fractional part `h_s = {s log_2 3}`; the set of limiting probabilities is a Cantor-like set whose gap structure is computed.
- **Main claims:**
  1. Theorem 1: the limit profile `C(h)` is strictly increasing on each of four phase intervals with disjoint closed ranges (apart from the identified endpoint), so `C_(s_j)` convergent implies `h_(s_j)` convergent [proved in note + certified rational enclosures of `T(h_s ±)`, `s <= 6`].
  2. Theorem 2: jumps `|Delta f(h_s)| = s^(-5/2)(kappa_f(h_s) + o(1))` for `f = R, T, C`; cluster sets have box dimension exactly 2/5 and Hausdorff dimension between `1/7.1755` and `2/5` [proved in note, relying on `Drop-wedge-estimate.md`, `Drop-ternary-phases.md`, `Drop-phase-dimension.md`].
  3. Pascal comparison (3) between the odd-run statistic and the halving statistic for all `m >= 10`, by a finite base and an averaging induction [proved in note + computational base].
  4. Gap-counting law (11) `N_f(t) ~ I_f t^(-2/5)` and Minkowski content (12) [proved in note; not checked in detail].
- **External inputs:** Fan–Queffélec–Queffélec (through `Drop-phase-dimension.md`) for the Hausdorff lower bound only. Literature on walks in cones is cited for context, not used.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested: the checker (run without `--plot`) passes and prints the same minors and brackets as the tables at lines 200–208 and 311–313; my independent enumeration (scratch `length_decoder.py`) gives `T_3 = 1/2`, `T_4 = 2/3`, `T_5 = 3/7`, `T_6 = 2/3` as in the table at lines 311–316, and for `s = 10..13` the finite values lie on the side of the certified limits that §3 predicts (`U_s > U(h_s)`). The scope paragraph (lines 535–539, 550–551) is accurate: conditional probabilities over many starts, no cycle contradiction, "formal proof verification remain[s] open".
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — the longest proof in the "phase" group and the source for `Drop-length-decoder.md` and `Drop-internal-sampling.md`; but purely distributional, with no arithmetic consequence for cycles.

### Drop-polynomial-line.md (327 lines)
- **Kind:** proof note (construction of a counter-family) with a compressed finite witness. Read in full; the proof chains through four other notes and was not verified independently.
- **Subject:** Single-line exteriors (exponents at most four) for which a canonical CRT integer `m` passes all exterior congruences and real-interval tests over a long run of "zero lifts", with total counts polynomial in `m` (`m < q < m^(13/12)` on a subsequence, `q < m^44` in general), and nearby nonintegral *rational* returns with `0 < |m' - m| < 2^(-Omega(q))`.
- **Main claims:**
  1. Existence of the exteriors with `>> (log m)^sigma` consecutive canonical zero lifts and drift `delta ≍ 1/m` [proved in note, relying on `Drop-power-lifts.md` / `Drop-switch-lifts.md`].
  2. Counts chosen by a continued-fraction grid at polynomial cost: `q < m^44` always, `q < m^(13/12)` along a subsequence [proved in note, using the elementary bound `||k g|| >> k^(-40)` from `Drop-free-excursions.md` §1].
  3. At the next layer the real hull forces a placement that the integer's forward bits exclude (so the integer does not continue) [proved in note].
  4. Exponentially many rational returns with the same counts, congruent to `m` modulo the padded modulus, exponentially close to `m`, obeying the avoidance tests at 2 and 3, most with denominator of `N - O(sqrt(N log N))` bits [proved in note; not checked in detail].
  5. Finite witness: 670 levels, 11,471-bit `m`, 12,439-bit `q`; cuts 666–670 share one representative; next real placement 0 vs actual bits 100 [computational; script re-run, passes, prints these values].
- **External inputs:** none published. Internal: `Drop-power-lifts.md`, `Drop-switch-lifts.md`, `Drop-offset-support.md`, `Drop-middle-interval.md`, `Drop-spine-spacing.md`, `Drop-free-excursions.md` §1 (→ `Drop-elementary-period.md`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Constants checked: `c_M = 17.2300`, `c_a = 1.4248`, `c_M - 12 c_a = 0.132 > 0` and `1 + c_a/c_M = 1.08269 < 13/12 = 1.08333` (both hold, with small margins); `(18/5)(4/9)^12 = 0.0002 < 1/1000`; the three separation constants exceed 18/1000. The note says the cycles are rational and that the result "cannot exclude a different integer realization elsewhere" (lines 42–43, 277–279).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a counter-family showing a set of necessary tests is insufficient; no positive claim about integer cycles.

### Drop-polynomial-primes.md (160 lines)
- **Kind:** proof note of the "change the parameters in an earlier proof" type, with a finite checker. Read in full; it cannot be verified without `Drop-prime-switches.md` and `Drop-prime-completions.md` (both in this batch) and was not.
- **Subject:** The five-prime / all-pair-spacing rational construction of `Drop-prime-completions.md` can be carried out with total counts polynomial in the minimum (`m < q < m^201`) at the price of a weaker proximity `0 < |m' - m| < 1/m`.
- **Main claims:**
  1. Theorem: zero-lift, real-interval, five-prime avoidance and all-pair spacing conclusions hold with `m < q < m^201` and `0 < |m' - m| < m^(-1)`; `m^(-A)` with `q < m^(C(A))` [sketch: lists which inequalities of the earlier proof survive the rescaling `T = ceil(2 log_2 M)`, `R = ceil(T^1.01)`].
  2. Exponentially many distinct rational returns at these counts [sketch].
  3. Finite certificate: 1001-level five-prime exterior, 17,158-bit `m`, 18,651-bit `q`, matches at 2, 3, 5, 7, 11 equal to 0, 1001, 990, 417, 444 with at most one per landing [computational; script re-run (40 s), passes, prints these values].
- **External inputs:** none published. Internal: `Drop-prime-switches.md`, `Drop-prime-completions.md`, `Drop-polynomial-line.md` §3, `Drop-free-excursions.md` §1.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading, but this note is a delta against a probabilistic proof elsewhere ("the proof is unchanged", line 70); its claim 1 is only as good as that proof. `40(1 + 2*2) + 1 = 201` checked. The note says the checker "does not expand the full tail or test every pair" (lines 148–149).
- **Triage class:** Paper proof, not audited (in effect a sketch conditional on `Drop-prime-completions.md`).
- **Priority for a full audit:** low — rational counter-family; audit only after `Drop-prime-completions.md`.

### Drop-power-lifts.md (129 lines)
- **Kind:** proof note (Fourier-analytic existence argument), no script of its own. Read in full; relies on §§1–2 of `Drop-switch-lifts.md`, not verified independently.
- **Subject:** Improves the length of a run of "canonical zero lifts" (the same least CRT representative serving consecutive depths of a capped binary exterior) from logarithmic to a small power `D^sigma` of the depth.
- **Main claims:**
  1. Theorem: for an absolute `sigma > 0` and every large even depth `D`, some capped binary exterior has `>> D^sigma` consecutive canonical zero lifts, with `m/M = 2^(-D^sigma/2 + O(1))` [proved in note; not checked in detail].
  2. Common-window lemma: in each index interval `[i, 30i]` one window of `8s` indices separates all frequencies `1 <= h <= 2^s` [proved in note; I followed the rational-approximation step (`(a+b) xi < H^(-2)`) and the Hölder step, which look right].
  3. The constructed cycle is rational and fails integer continuation [stated, from `Drop-close-completions.md`].
- **External inputs:** none (Hölder's inequality).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. `rho^J <= D^(-2 sigma)` with `sigma = epsilon^2/128` and `J >= ln D / 8` checked. The note itself stresses that `sigma` is extremely small and that no saving `m < M^(1-c)` follows (lines 21–24).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — technical input to `Drop-polynomial-line.md` only.

### Drop-prime-ambiguity.md (364 lines)
- **Kind:** proof note with worked integer examples; no script of its own. Read in full; I followed the proof of the boundary theorem (§2) step by step except the "one orbit" CRT paragraph and the probability bound (3), which were read but not checked in detail.
- **Subject:** Which residues modulo `M = 2^u 3^v B` (`gcd(B,6)=1`) the successive first-drop landings `x_0 -> x_1 -> ... -> x_t` of an integer orbit can take, and hence what the divisibility of individual first-drop distances `g_i = x_{i-1} - x_i` can or cannot reveal.
- **Main claims:**
  1. Boundary theorem: once all levels satisfy `s_i >= u+3m+v` and `k_i - s_i >= u+m+7v` with `m = O(log^2 2B)`, a residue list is realized by infinitely many starts iff the `2^u` parts are "positive prefixes" and `z_i` is prime to 3 for `i >= 1` [proved in note; the terminal-word, four-bit-switch, subset-sum and Fourier steps check out on my reading].
  2. Conditional-probability lower bound (3), uniform in the levels [proved in note, using the walk estimate `W_j ≍ (pq^A)^(-j) j^(-3/2)` of `Drop-ternary-phases.md` §4; not checked].
  3. Consequences: any gap pattern modulo `B`, any 3-adic valuation pattern below `v`, any constant 2-adic valuation `a >= 2` are realizable; so no fixed finite list of prime tests identifies the preceding spacing pair on individual orbits [proved in note from 1].
  4. A surviving binary obstruction: the 2-adic valuation pattern 3, 2, 3 is impossible for four consecutive odd-start drops of ordinary length at least eight [proved in note; I followed the argument and brute-forced all 454 qualifying chains with start below 400,000: no occurrence].
  5. Two different parity words at level 10 give identical lists of integer distances under repetition (`C_B' = C_A + 4D`) [proved in note; the offsets 83245 and 109193, `D = 6487` and the table rows were recomputed and match].
- **External inputs:** none published (finite Fourier inversion on `Z/B`). Internal: `Drop-ternary-phases.md` §4, `Drop-gap-distribution.md`, `Drop-length-decoder.md`.
- **Lean:** none found. (`parityWord_residue_bijective` in `ParityTwoSided.lean` is the parity-lift ingredient only.)
- **Manuscript:** not in the manuscript.
- **Red flags:** one small wording issue, confirmed by computation. Line 24 says of the six distances in the §1 table "Every pair has exact gcd 12". The two distances in each row do have gcd 12, and 14 of the 15 pairs among all six do, but `gcd(1655556, 912156) = 84` (both divisible by 7). So the sentence is true only if "pair" means the pair in a row. Everything else in the table (words, landings, lengths 21/24/26, residues 60 mod 72, valuations) was recomputed and is as stated. The note's closing sentence correctly says none of this can exclude a cycle.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary, self-contained statement about integer orbits, limited in scope (an obstruction to a decoding idea); fix the wording at line 24.

### Drop-prime-boxes.md (163 lines)
- **Kind:** analytic-number-theory proof note; no script of its own (the related congruence facts are checked by `drop_prime_phase.py`). Read in full; the verification of the hypotheses of the cited theorem was read, not checked in detail.
- **Subject:** For the prime-index map `P(j) = p_j`, joint occurrence of prescribed congruence classes and prescribed phase windows at both `j` and `P(j)`; application to the divisibility of `D_i = 2^(3q_i+i) - 9^(q_i)` by 23 and 83. The note says it concerns index sequences only and "does not impose the whole-cycle equations".
- **Main claims:**
  1. Joint occurrence theorem: `>> X/(log X)^k` primes `P(j)` in `[X,2X]` with `j ≡ a (A)`, `P(j) ≡ b (B)`, `{beta j}` in `I`, `{gamma P(j)}` in `J`, for irrational `beta` and `gamma` of type `||r gamma|| >> r^(-11)` [proved in note, conditional on the published theorems below; not checked in detail].
  2. `23*83 | D_i` iff `7i - 3q_i ≡ 0 (mod 902)` iff `q_i ≡ 303 i (mod 902)` [proved in note; I checked the orders 11 and 82, `2^12 - 3^7 = 1909`, and the equivalence for all `i < 40000` (no mismatch, 44 hits)].
  3. All 16 divisibility patterns by the two primes at the two positions occur with both phases in prescribed windows [proved in note from 1 and 2].
- **External inputs:** Maynard, "Dense clusters of primes in subsets", Hypothesis 1 and Theorem 3.1 including its consecutive-primes clause (arXiv 1405.2593); the Erdős–Turán inequality (quoted from a thesis); a Vinogradov–Vaughan prime exponential sum estimate (quoted as Lemma 3.13 of a PLMS paper); the Bombieri–Vinogradov theorem. Internal: `||r g|| >> r^(-11)` from `Drop-reset-height.md` §1 (which proves exponent 219/20 = 10.95, so "11" is consistent).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Unconfirmed concern: the note verifies Maynard's Hypothesis 1 in about sixty lines (§2) and relies on the exact form of the consecutive-primes clause of his Theorem 3.1 and on a lemma cited by number from a secondary source; I did not check the cited statements against the sources. The exponent arithmetic in §2 (`(1/2 - 1/500)/11 - 2/500 = 0.0413 > 0.04`, `H^22 = x^0.044`, `x^0.98 log^4 x = O(x^0.985)`) is right.
- **Triage class:** Conditional (Maynard's dense-clusters theorem 3.1; Vinogradov–Vaughan and Bombieri–Vinogradov estimates).
- **Priority for a full audit:** low — a statement about primes and rotations, not about cycles; audit only if `Drop-prime-candidates.md` option 3 is to be kept.

### Drop-prime-candidates.md (237 lines)
- **Kind:** proof note (construction of a counter-family), assembled from six other notes; the script it names (`drop_prime_phase.py`) checks only two residue classes of one example. Read in full; not verifiable without the cited notes and not verified.
- **Subject:** In the single-line paired model, the "23 and 83" phase predictions can be imposed on one integer `m` at every exposed cut while `m` is the least positive CRT representative; so these local predictions cannot force an early incompatibility. The constructed integer fails at the next layer.
- **Main claims:**
  1. Existence of `m` and paired exteriors with `h ≍ (log m)^tau` last pairs canonical, both valuation tests passing on all `D` layers, prescribed `y - u mod p` at every low cut for `p` in {23, 83}, and a prescribed disagreement at the next layer [proved in note by reference to `Drop-reset-canonical.md`, `Drop-prime-returns.md` (14- and 17-pair steering), `Drop-reset-transfer.md`, `Drop-reset-root.md`; not checked].
  2. Counts with `m < q < m^(13/12)` [proved in note, same grid argument as `Drop-reset-canonical.md` §2].
  3. Counts with `i` prime and `m < q < m^(65/12)` [proved in note, conditional on a Vinogradov–Vaughan prime exponential-sum bound and the prime number theorem in progressions; I followed the Dirichlet-approximation step and the exponents, which are consistent].
  4. Linked choices `i = j` and `i = P(j)` for the same `m` and exterior, with no polynomial bound [proved in note, conditional on `Drop-prime-boxes.md`].
- **External inputs:** Vinogradov–Vaughan estimate (cited as Lemma 3.13 of a PLMS paper); Erdős–Turán; prime number theorem in progressions; through `Drop-prime-boxes.md`, Maynard's Theorem 3.1. Internal: the notes listed in claim 1 and `Drop-reset-height.md` §1.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Constants checked: `c_M = 17.230`, `a = c_M + (10 log_2 3 - 13)/2 = 2 log_2(3)/g = 18.655`, `a/c_M = 1.0827 < 13/12`, `5a/c_M = 5.4134 < 65/12 = 5.4167` (true, margin 0.003), `rho = 2(6 - 1/g) = 0.2301`. The checker run passes. The note says the counts are chosen after the integer and that the question for prescribed convergents and for integer cycles is open (lines 47–52).
- **Triage class:** Conditional (Vinogradov–Vaughan bound; Maynard's theorem via `Drop-prime-boxes.md`; and the unaudited internal constructions `Drop-reset-canonical.md`, `Drop-prime-returns.md`).
- **Priority for a full audit:** low — top of a long chain of unaudited constructions; a counter-family, no claim about integer cycles.

### Drop-prime-common-landing.md (279 lines)
- **Kind:** proof note (word construction plus a sieve-theoretic existence step) with a geometry checker. Read in full; the word construction (§2) was followed, the application of the analytic theorem (§§3–4) was not checked in detail.
- **Subject:** For any product `M` of distinct primes above 3 and any `r`, finite integer trajectory segments containing at least `r` primes that all have their first strict drop at one common value `Y`, with `M` dividing every drop distance and every stride `2^(k_i) - 3^(s_i)`, and `gcd(s_i, k_i)` equal to the lattice gcd `g`.
- **Main claims:**
  1. A parity word `W^(m-1) H` every large lift of which has `m` increasing odd block starts with the same first landing, the prescribed congruences and `gcd(t + js, u + jk) = g` [proved in note; I checked the slope bookkeeping of the template `1 (110|101)^b 1^c (10)^d (100)^e`; the density argument for (1) relies on `Drop-stride-chains.md` and was not checked].
  2. Infinitely many lifts make at least `r` of the `m` starts prime simultaneously [conditional on Maynard's Theorem 3.1].
  3. Phase and prime-index refinements, exact gap valuations (§§4–5) [proved in note, conditional on the same theorem and on the verification in `Drop-prime-boxes.md`; not checked].
  4. Finite examples: primes 71707, 80671, 82891, 93253 on one orbit all first drop to 69940 with primitive counts; primes 9347903, 10659871 first drop to 8537527 with gaps and strides divisible by 7 and counts (22,35), (8,13); a geometry-only certificate for `M = 1909` [computational; checker re-run passes; I recomputed the first two examples independently and they are as stated].
- **External inputs:** Maynard, "Dense clusters of primes in subsets", Theorem 3.1 (arXiv 1405.2593); Bombieri–Vinogradov. Internal: `Drop-stride-chains.md` (lattice density, large-gcd tail), `Drop-prime-indices.md` (switch argument), `Drop-prime-boxes.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Unconfirmed concern: the admissibility and Hypothesis-1 verification for `m` forms with different, exponentially large leading coefficients `A_i` is given in a few lines (lines 166–174, 217–236) and I did not check it against the cited theorem. The note states that these are prime starts on open paths, that avoidance fails at another landing of this construction, and that "there is no cycle conclusion" (lines 55–57, 187–193).
- **Triage class:** Conditional (Maynard's dense-clusters theorem 3.1).
- **Priority for a full audit:** low — statement about primes on open integer paths; no bearing on cycles.

### Drop-prime-completions.md (225 lines)
- **Kind:** proof note (probabilistic-method completion of the theorem stated in `Drop-prime-switches.md`), no script. Read in full; not verified, and not verifiable without `Drop-prime-switches.md`, `Drop-spine-spacing.md` and `Drop-close-completions.md`.
- **Subject:** Completing the five-prime exterior of `Drop-prime-switches.md` to exponentially many positive rational cycles that keep real proximity to the integer candidate (`|m' - m| < 2^(-T)`, `T = floor(M^(1/41))`), avoidance at 2, 3, 5, 7, 11, and a uniform pairwise spacing bound.
- **Main claims:**
  1. Spacing events hold with the reserved bits left free: failure probability at most `2^(-u/4)` uniformly over reserved choices [proved in note; not checked in detail].
  2. Outer bits can be chosen before the counts are known, for a pool of `exp(O(T ln T))` count pairs [proved in note; not checked].
  3. Counts in the pool exist with `|m' - m| < 2^(-T)` [proved in note, using `||l g|| >> l^(-40)` from `Drop-free-excursions.md` §1; not checked].
  4. Uniform spacing `|x - y| >= c m' 2^(v_2) 3^(v_3)` and reduced denominator of `N - O(sqrt(N log N))` bits; none of the cycles realizes the integer `m` [proved in note, by reference to `Drop-spine-spacing.md` §§3–5].
- **External inputs:** none published. Internal: as listed, plus `Drop-prime-switches.md` §3.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Arithmetic checked: `3 - u/2 + 11000u/250000 + 16 <= -u/4` holds for `u >= 93` (the note assumes `u >= 100`); the sum over pairs in §3 is far below 1/4; `(9/32)(9/8)^4 = 0.4505 < 1/2`; `K = 5 - 4(8/9)^5 = 2.780`; `41/40 > 1.02`. Unconfirmed concern: the argument is a union bound whose validity depends on the order of exposure and on which bits each "necessary event" depends on (§2, lines 60–101); I did not verify the fresh-bit counts.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — rational cycles only ("Their denominators exceed one, so none realizes the integer m"); audit together with `Drop-prime-switches.md` if at all.

### Drop-prime-indices.md (360 lines)
- **Kind:** expository proof note with an exhaustive checker and a CSV table. Read in full; the short proofs in §§2–5 were followed.
- **Subject:** First-drop families (all starts with the same first-drop parity word) of the ordinary Collatz map: their arithmetic progressions, a common reduced ratio across families, which positions in the ordered list of starts of one length can be prime, and gap residues modulo the stride `D = 2^k - 3^s`.
- **Main claims:**
  1. `U d = V x + C`, `U g = D x - C`; each infinite family is the progression `(a, a-b, b) + t(U, V, D)`; the common parity prefix length of two starts is `v_2(x - x')` [proved in note].
  2. Theorem (§3): in each infinite family the largest `gcd(x, d)` is `C`, and the reduced pairs at the maximum are the same for all families (`U b = V a + 1`) [proved in note; I followed it].
  3. Length 19: `D = 23 * 83`; exactly one of the 30 families (slot 8, start `1087 + 4096t`) has gap divisible by 23, none by 83; hence no prime-numbered position has a drop divisible by either [computational + proved; I recomputed the 30 initial gaps, which equal the list in the note].
  4. Repetition formula (4): the number of consecutive copies of the same first-drop word is `1 + floor(v_2(g)/k)` [proved in note; I tested it on all starts below 200,000, no violation].
  5. For every `M` coprime to 6, at infinitely many lengths every residue modulo `M` is the gap residue of a whole infinite family (§5) [proved in note; the five-row table is computational]. Limiting uniformity of `(x, g)` modulo `M` (§6) [sketch here, detailed in `Drop-gap-distribution.md`].
- **External inputs:** prime number theorem in arithmetic progressions for fixed moduli (§§4, 6). The definitions are attributed to two viXra papers and a web page by another author; nothing is taken from them beyond terminology.
- **Lean:** none found (`parityWord_residue_bijective` in `ParityTwoSided.lean` and `scalar_parity_prefix_dvd` in `ParityCoding.lean` cover only the parity-lift fact behind claim 1).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Recomputed and confirmed: family counts 1, 1, 1, 2, 3, 7, 12, 30, 85, 173, 476, 961, 2652, 8045 (checker; total 12,449); `1087 = P(181)`, `181 = P(42)`; 28319 and 28327 both drop by 2802; positions 52, 44, 37 of the length-8 list hold 823, 695, 587; `x_j = 16j - 5` on odd ranks; 1643 has rank 103 and drops 256 then 216; `299 -> 253`, `247 -> 209`. The note says the limiting statements "neither force a first drop for every start nor establish independence along a single trajectory" (lines 335–337).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary and exhaustively checked; a source of definitions for the other "prime" notes.

### Drop-prime-phase.md (269 lines)
- **Kind:** proof note with exact checker and sample tables. Read in full; §2 followed in outline, §§4–5 not checked in detail.
- **Subject:** In the count law of standard paired words (`q_i = ceil(i/g)`): which primes are insensitive to the placements of one whole reset, when the reversal timing can change without changing the numerator modulo 23, and how prime node counts or prime reset labels interact with the 23 and 83 slope tests.
- **Main claims:**
  1. The gcd of all differences of the offset `C_i` over a reset's placements, away from 2 and 3, is 5 times a product of qualifying primes among 23, 311, 131, 8059 (table in §2), using `3^24 - 2^38 = 23 * 311 * 131 * 8059` squarefree [proved in note + computational; I checked the factorization and that 8059 is prime; the checker verifies the table].
  2. For every prime `p >= 7` dividing `t 2^K - 3^s` (`t = 1, 2`) some switch changes `C_i mod p`, so at most half of the schedules give a specified residue; the same at a cycle root with four standard paired first pairs [proved in note; not checked in detail].
  3. Timing window `0 < phi_i < 9 eta - 1` where the reversal shifts by one pair; if `r ≡ 2 (mod 11)` every choice leaves `C_i mod 23` unchanged (table for 18, 19, 113, 114 nodes) [proved in note from `Drop-phase-lock.md` + computational; checker output equals the table].
  4. Limiting frequencies for prime node counts and prime reset labels; "No prime label gives both hits" [proved in note, the limits conditional on Vinogradov's equidistribution theorem for primes; I checked the finite facts: label 11 at indices 96, 97 gives remainders 43, 32 modulo 82; `i = P(1578) = 13291` is a low joint hit with label 1529].
  5. Two cuts on one word (`j = 312949`, `P(j) = 4454293`, labels 36005, 512470) and all 16 patterns [conditional on `Drop-prime-boxes.md`, hence on Maynard's theorem; the numerical instance is confirmed].
- **External inputs:** Vinogradov's theorem on `{alpha p}`; prime number theorem in progressions; via `Drop-prime-boxes.md`, Maynard's Theorem 3.1. Internal: `Drop-phase-lock.md`, `Drop-phase-moduli.md`, `Drop-prime-returns.md`, `Drop-spine-crt.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The sample tables are labelled as samples ("Only the first two rows have limiting laws proved here", line 219). The note restricts itself to the count law and standard paired words and says neither the common integer at the root nor the least CRT representative is supplied (lines 17–21, 259–262).
- **Triage class:** Paper proof, not audited (§§4–5 conditional on Vinogradov's theorem and, through `Drop-prime-boxes.md`, on Maynard's theorem).
- **Priority for a full audit:** low — local arithmetic of the count law; no claim on cycles beyond "at most half the root placements" (claim 2), which is the only part worth a second look.

### Drop-prime-returns.md (230 lines)
- **Kind:** computer-assisted finite proof note with exact checker. Read in full.
- **Subject:** On a standard paired line with counts `q_i = ceil(i/g)`: at which low cuts 23, 83 or both divide the unread slope difference `2^K - 3^s`, and how many pairs of placements are needed to steer the affine offset numerator `C_i` to any residue modulo 1909.
- **Main claims:**
  1. Hit criterion `T_i = 7i - 3q_i ≡ 0` modulo 11, 82, 902 and the complete first-return list: 23 returns after 11 resets (47 or 48 pairs); 83 after 70, 192 or 122 resets; both after 682, 1276 or 594 resets [proved in note + computational; the checker prints exactly this list, and my own walk down two count sequences from `i = 300001, 300000` found exactly these (resets, pairs) values and no others].
  2. Finite steering theorem: 15 pairs at a low 23-hit, 16 at a low 83-hit, 17 at an arbitrary proper pair start reach every residue of `C_i` mod 1909, and these lengths are sharp [computational, exhaustive over the legal count words; checker re-run prints the table of the note (656, 88 and 31570 cases)].
  3. Simultaneous prescriptions at all low hits with at least 14 pairs remaining; 13 pairs are not enough at `i = 2201` (1887 of 1909 residues) [proved in note from 1 and 2 + computational; checker prints "1887 of 1909"; I confirmed `i = 2201`, `q_i = 12953` is a joint low hit].
- **External inputs:** none. Internal: `Drop-phase-lock.md` (paired placements), `Drop-phase-moduli.md` (flank composition), `Drop-reset-transfer.md` (offset composition).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note says these are assertions about counts, offsets and open paths: "We do not show an integer return" (line 17), and that endpoint differences of unread blocks need not be first-drop gaps (lines 224–227).
- **Triage class:** Paper proof, not audited (finite parts are a computation log reproduced here).
- **Priority for a full audit:** low — finite, reproducible, used only by the counter-family notes.

### Drop-prime-switches.md (227 lines)
- **Kind:** theorem statement plus the first half of its proof, with an exact finite witness; the proof is completed in `Drop-prime-completions.md`. Read in full; not verified.
- **Subject:** With all standard placements allowed, an integer candidate `m ≡ 1 (mod 385)` that is the least simultaneous CRT representative at `>> D^sigma` consecutive exterior cuts and agrees, at all five primes 2, 3, 5, 7, 11 and in the real interval test, with exponentially many genuine positive rational cycles whose minima are within `2^(-floor(m^(1/41)))` of `m`.
- **Main claims:**
  1. The theorem as stated (three bullet points: canonical zero lifts; rational cycles with `m' ≡ m (mod 385 M)`, denominator prime to 2·3·5·7·11, no shared landing with two distances divisible by the same one of the five primes, exponents at most four; uniform spacing and large reduced denominator) [proof split between this note and `Drop-prime-completions.md`; not checked].
  2. Reusable binary choices on groups of 12 transitions preserving the checkpoint triples (`26635 (4*108 + 1) < 4^12`) [proved in note, relying on the checkpoint automaton of `Drop-spine-primes.md`; the inequality is right: 11,532,955 < 16,777,216].
  3. Circle relations for sparse reserved switches and the power bound `H_*^(-1/2) < m/(385 M) < 3 H_*^(-1/2)` [sketch: lists the changes to `Drop-power-lifts.md`].
  4. Finite witness: depth 1001, a 17,158-bit integer `≡ 1 (mod 385)`, floors 65, 1362052, 200842839758 at cuts 999–1001, 69 neighbouring pairs with unequal flank counts, matches at 2, 3, 5, 7, 11 equal to 0, 1001, 990, 417, 444 [computational; `drop_prime_switches.py` re-run passes and prints these; `drop_spine_primes.py` re-run passes].
- **External inputs:** none published. Internal: `Drop-spine-primes.md`, `Drop-switch-lifts.md`, `Drop-power-lifts.md`, `Drop-prime-completions.md`, `Drop-spine-spacing.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked: with `n ≡ 1`, `q ≡ 3 (mod 60)` one has `2^N - 9^q ≡ 2^10 - 9^3 = 295` modulo 25, 7, 11, and `59/4 ≡ 1 (mod 5)`; `250000 * 192 - 5000 > 4*10^7` and `250000 * 1836 < 5*10^8`. The note says: "It gives no example of integer closure, no conclusion about all primes, and no fractional saving in the exponent of M" (lines 46–48), and that the checker "checks a finite exterior, not the full asymptotic completion" (line 224).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a counter-family about rational cycles and necessary tests; long dependency chain.

### Drop-prime-tree.md (240 lines)
- **Kind:** proof note (word construction plus the sieve step of `Drop-prime-common-landing.md`) with exact path checker. Read in full; §1 and the counts were followed, the density and sieve steps were not checked.
- **Subject:** Strengthening of `Drop-prime-common-landing.md`: arbitrarily many primes on one finite integer path with one common first landing, now with both landing-avoidance conditions (factor 2 and factor 3) at every landing of the segment and odd-to-odd halving counts in {1, 2, 4}.
- **Main claims:**
  1. Expanding blocks `V_i` (and the variant `V_i'` with terminal `O A^3 1 A 1000`) whose large integer lifts satisfy both avoidance conditions at all internal landings [proved in note; I checked that `V_1` and `V_1'` have the same counts (12 ones, 19 bits) and that the switch `11011000 -> 11101000` changes the offset by `85 -> 73`, i.e. by -12; the first-drop geometry was read, not checked].
  2. A terminal part `H = U^Q V_l B` acting as `x -> x - G (mod Q)` with slope one modulo `M` [proved in note; not checked in detail].
  3. Repetition `W = V_j^(Q_*)` preserving the exact gcd `g` of the count pairs [proved in note, relying on the large-gcd tail bound of `Drop-stride-chains.md`].
  4. At least `r` of the block boundaries are simultaneously prime for infinitely many lifts [conditional on Maynard's Theorem 3.1, "apply verbatim"].
  5. Integer checks: 32 short paths; sixteen `V_18` blocks plus `11100` traced from a 5388-bit start for five translations, every odd first drop recorded, no forbidden overlap, 290 multiple landings at zero translation [computational; checker re-run passes and prints 289–293 shared landings and 5388 bits].
- **External inputs:** Maynard's Theorem 3.1 (through `Drop-prime-common-landing.md`). Internal: `Drop-spine-spacing.md` (nested words), `Drop-stride-chains.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. `d_B = 4 - 2 alpha = 0.830` and `5 - 3 alpha = 0.245` are both in (0.2, 1) as claimed. The note says the paths are open, with "neither equality of the two exterior endpoints of a cycle nor a least representative" (lines 40–46), and that no primality claim is made for the large finite witnesses.
- **Triage class:** Conditional (Maynard's dense-clusters theorem 3.1).
- **Priority for a full audit:** low — open integer paths; shows insufficiency of the landing conditions on open paths, nothing about cycles.

### Drop-pruned-lifts.md (144 lines)
- **Kind:** computer-assisted proof note (exhaustive enumeration plus a continued-fraction conversion). Read in full; the enumeration was re-run with the repository checker only, and the analytic conversion (§2) was not checked in detail.
- **Subject:** For a nontrivial positive integer cycle under the two tree hypotheses (no two incoming distances at a common first-drop landing share the factor 2 or share the factor 3; no odd-to-odd halving count above four): if each of the first `J` complex nodes below the root has exactly one complex child, lower bounds on the minimum `m` and the number `s` of odd visits.
- **Main claims:**
  1. Table: `J = 9`, any permitted order: `m > 2^120`, `s > 2^66` (`2^120` if the whole tree is a line); `J = 12`, `S` last: `2^178`, `2^99`, `2^176`; `J = 24`, `S` last and `p` in {1,2}: `2^380`, `2^225`, `2^378` [computational + proved in note, conditional on the hypotheses; checker re-run (24 s) prints survivor counts 1595655, 88, 0 / 6250000, 8644, 0 / 1950380, 8, 0 and binary exponents 66/120, 99/176, 225/378, as in the note].
  2. Forced outer counts through 24 levels (`j - floor(j/g) g > 12/4096`) [computational; I recomputed the minimum 0.0075 at `j = 17` and the count string, two threes among the first nine levels, consistent with 640,000,000 = 8^2 * 10^7 orders].
  3. Pruning rule: a whole subtree is discarded once its least CRT representative exceeds the cap [proved in note, relying on the two residue constraints of `Drop-spine-crt.md` §3].
  4. Conversion of a cap on `m` into a period bound through `0 < (n - qg) ln 2 < (K + 2q eta/3)/R` and the branching-weight bound `281 u^(-0.567)` [proved in note, relying on `Drop-middle-interval.md` §2 and `Drop-branch-weight.md`; I checked only `(5K/9) * 170 * (8/7)^0.433 = 278.2 < 281`].
- **External inputs:** none published. Internal: `Drop-spine-crt.md` (tree description, forced counts, residue constraints, determinant argument), `Drop-middle-interval.md`, `Drop-branch-weight.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The statement is explicitly conditional: "The whole argument is conditional on the indicated initial chain and the two assumptions" (lines 136–137); it does not bound the time for a class to disappear above the tested caps (lines 77–79). I did not write an independent enumerator, so the survivor counts rest on the repository's own code.
- **Triage class:** Paper proof, not audited (computer-assisted; conditional on the two tree hypotheses and the chain shape, which are hypotheses of the statement).
- **Priority for a full audit:** medium — a quantitative statement about integer cycles (under strong hypotheses) that rests on three unaudited notes and one enumeration program.

### Drop-rank-sieve.md (124 lines)
- **Kind:** finite proof note with exact checker. Read in full.
- **Subject:** For first drops of ordinary length 19 (30 families, stride `D = 23 * 83`): when the same word repeats on consecutive drops, how many consecutive starts can have prime positions in the ordered list, and prime values as well.
- **Main claims:**
  1. No 23 successive copies can all have prime positions (the positions move by a nonzero constant step modulo 23) [proved in note; I followed it: only slot 8 has `23 | b_i`, and it is not coprime to 30].
  2. For positions alone, runs of 22 are locally admissible in each of the eight eligible slots [proved in note; not checked in detail].
  3. With prime starts as well, the maximal locally admissible lengths per slot are 11, 20, 19, 14, 22, 11, 5, 12 [computational, exhaustive over primes up to 46; checker re-run prints exactly these].
  4. An actual triple in slot 11 (word `111101101000`) with all three starts and all three positions prime [computational; I verified independently the three drops, the positions `11 + 30t` (also by direct counting for the third), and primality of all six numbers by a deterministic Miller–Rabin test].
  5. Limiting fraction `(23 - r)(83 - r)/(22 * 82)` among prime initial positions [conditional on the prime number theorem in progressions].
- **External inputs:** prime number theorem in fixed progressions (claim 5 only). Internal: `Drop-prime-indices.md` §4.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked: slot 23 has `a = 2975`, `b = 1386`, `F = 1909*23 - 30*1386 = 2327`, `C = 2219 = 7 * 317`. The note asserts no existence at the larger local bounds (line 17).
- **Triage class:** Paper proof, not audited (finite and reproduced).
- **Priority for a full audit:** low — recreational side result about prime positions; no bearing on cycles.

### Drop-rational-cycles.md (329 lines)
- **Kind:** complete proof note with exact checker. Read in full and followed step by step, including the appendix; all numerical statements recomputed independently.
- **Subject:** An explicit family of positive rational `3x+1` cycles (denominator coprime to 6, parity word `(110)^p ((110)^4 1100)^b`, `n = 5b + p`, `b > n log_2(9/8)`) in which many odd starts share first-drop destinations but no destination receives two distances divisible by three; and a proof that no member of the family is an integer cycle.
- **Main claims:**
  1. The return map has the fixed value given by (1); all prescribed parity decisions occur; the minimum is attained once (least period) [proved in note; I re-derived `D(x) = (59049x + 131405)/65536`, both identities in (1), and rebuilt the cycles for `(n, b)` = (11,2), (16,3), (17,3), (47,8), (94,16), (153,26), (306,52) in exact rational arithmetic: parities, periodicity and unique minimum hold].
  2. No destination receives two distances divisible by 3; the `2n - 1` odd drops have `n + b` destinations, i.e. `n - b - 1 = 2s - N - 1` excess starts [proved in note; confirmed on the seven cycles above: zero bad destinations, excess 8, 12, 13, 38, 77, 126, 253].
  3. Minima are unbounded; compressed example with `0 < b - n rho < 2^(-72)`, `gcd(2n, 3n+b) = 1`, so `m > 2^72` [proved in note; I confirmed `b - n rho = 1.28e-22 > 0` and the gcd with 80-digit arithmetic].
  4. Integrality would force `Delta | 5(9^p - 8^p)`; this is impossible for every admissible `(n, b)` [proved in note; I followed the three cases: `n >= 10^6` by the appendix bound `Lambda > 2^(-1-19n/16)`, `20 <= n < 10^6` by the adjacent fractions `883627/5200100 < rho < 32377/190537 - 10^(-13)` (cross determinant 1, denominators sum 5,390,637, both inequalities confirmed), and `n < 20` by the three pairs (11,2), (16,3), (17,3), each checked].
  5. Appendix: `lcm(1..y) < 3.1^y` for `y >= 10^5` by a Chebyshev argument, and the two-integral construction [proved in note; I checked `c = 0.9213 < 0.922`, `1.114 < 1.13 < ln 3.1`, the 2- and 3-adic divisibility of `3^k c_j`, the identity for the logarithmic part, `3 * 3.1^3 * 0.011 = 0.9831`, `3 * 3.1^3 * 3600 = 321743 < 2^19`, and the bounds on `g` (max 0.01086 on [2,3], 0.00330 on [3,4], min 0.01047 on [2.3,2.4])].
- **External inputs:** none (everything, including the lcm bound, is proved in the note).
- **Lean:** none found. No Lean module treats rational cycles of this family.
- **Manuscript:** not in the manuscript.
- **Red flags:** none found, on a reading that followed every step. The section 1 table (denominator 2,978,678,759, minimum numerator 148,402,657,405, five starts at positions 19, 22, 25, 28, 31 with residues 2, 1, 1, 1, 1) was reproduced exactly. The note is explicit that "None of the cycles in the family is integral" and that "The integer question remains open" (lines 16, 20).
- **Triage class:** Paper proof, not audited (I found no gap, but this was a single reading inside a triage, not a formal audit).
- **Priority for a full audit:** medium — a self-contained unconditional theorem that `Drop-landing-tree.md`, `Drop-imperfect-repetitions.md` and `Drop-incompatibility.md` cite as the standard rational counterexample; short enough to formalize.

### Drop-reset-canonical.md (179 lines)
- **Kind:** proof note (construction), no script; written as a modification of `Drop-reset-root.md`, `Drop-power-lifts.md` and `Drop-polynomial-line.md`. Read in full; not verified.
- **Subject:** If the total counts may be chosen after the exterior, the least positive CRT representative `m` itself can pass both valuation tests through `>> (log m)^tau` complete paired resets, then fail by a prescribed purely ternary disagreement, with `m < q < m^(13/12)`; nearby positive nonintegral rational returns exist.
- **Main claims:**
  1. A switch mask exists with `H^(-1/2) < m/(J M_D) < 3 H^(-1/2)` (least representative in a prescribed window) [sketch: "the same two recurrences and two determinants apply"; relies on `Drop-power-lifts.md` and `Drop-reset-root.md` §3].
  2. An open drift interval of width `w ≍ (a m mu^h)^(-1)` keeps the additional real forecast; counts with `log q / log m -> 1 + c_a/c_M < 13/12` [proved in note, using the grid construction of `Drop-polynomial-line.md` §3; not checked in detail].
  3. Rational returns of these counts within `2^(-Omega(q))` of `m`, not equal to `m` [sketch, by reference to `Drop-polynomial-line.md` §§4–5].
- **External inputs:** none stated here; its base note `Drop-reset-root.md` uses Yu's p-adic bound, but this note says the CRT phases need "no real correction", so that input may not be needed here (not checked).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Arithmetic checked: `209952 = 2^5 3^8`; `13h + 2h log_2(209952) = 48.4 h < s_0/2` for `h <= s_0/200`; `(13 + log_2 mu)/200 = 0.0793 < 0.08`; `5(9/8) mu^(-5) = 0.00029 < 0.001`; `1 + c_a/c_M = 1.0827 < 13/12`. The note ends "No integer cycle follows" and says the simultaneous requirement of canonical lifts and prescribed convergents stays open.
- **Triage class:** Paper proof, not audited (sketch level in §§1 and 3).
- **Priority for a full audit:** low — counter-family; audit only after `Drop-reset-root.md` and `Drop-power-lifts.md`.

### Drop-reset-height.md (353 lines)
- **Kind:** proof note with integer-arithmetic checker. Read in full. I followed §1 step by step; §§2–6 were read and their exponent arithmetic recomputed, but the modulus and counting arguments were not checked in detail.
- **Subject:** (a) An elementary lower bound `|l ln 2 - j ln 3| >> j^(-sigma)` with `sigma = 219/20`; (b) in the whole-line paired model, upper bounds for the number of integer minima and of count pairs `(n, q)`, `q <= Q`, that pass the forward and ternary tests through a logarithmic number of layers.
- **Main claims:**
  1. Bound (1) with `sigma = 10.95`, by an explicit auxiliary polynomial of degree 99 [proved in note; on my reading the argument is right given three numerical inequalities and the bound `lcm(1..d) < 3.025^d` taken from `Drop-elementary-period.md`. I re-derived the logarithmic term of `S`, the sign claims, and the 2- and 3-adic valuations of the coefficients (also checked for `k = 1` by expanding the polynomial); recomputed `A|P(-r)|/r^47 = 5.883e85 < 6e85` exactly and `E^219 C^20 < 1` exactly; my own interval bound on 240,000 subintervals gives `A max|P|/x^47 <= 1.4516e-8 < 1.46e-8` in floating point (the checker does it in exact arithmetic)].
  2. After `ceil(0.31 log_2 Q)` pairs at most `O(Q^0.31)` integer minima pass, over all `q <= Q` [proved in note; not checked in detail].
  3. After `ceil(4 log_2 Q)` pairs each surviving integer determines its count pair; `O(Q^0.24)` possible periods in the paired case, `O(Q^0.64)` for all orders after `ceil(10 log_2 Q)` layers [proved in note; not checked in detail].
  4. With the Bondareva–Luchin–Salikhov exponent 4.116201 the two exponents become 0.105 and 0.4 [conditional on that theorem].
  5. Local order decoder (§5) checked on 2,592 examples [computational; checker re-run passes].
- **External inputs:** claim 4 only: Bondareva, Luchin, Salikhov, Theorem 1 (Chebyshevskii Sbornik). Internal: `Drop-elementary-period.md` (lcm estimate), `Drop-phase-lock.md` §4 (the tests).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. (The manuscript uses Rhin's published bound for a similar purpose, lines 1016–1052; it does not use this elementary one.)
- **Red flags:** none confirmed. Two remarks. (i) The margins are thin by design: `log C / log(1/E) = 10.9472 < 10.95`, and several exponent comparisons hold by less than 0.001 (`0.3096 < 0.31`, `0.3094 < 0.31`, `0.2385 < 0.24`, `0.6393 < 0.64`, `0.39961 < 0.4`); all were recomputed and hold. (ii) The counting theorems are upper bounds within the whole-line hypotheses; the note says "A single exceptional cycle would be consistent with them" (line 33) and "No exclusion of all large periods follows" (lines 202–203).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high — §1 is an unconditional Diophantine bound that at least `Drop-index-returns.md`, `Drop-index-square.md`, `Drop-prime-boxes.md`, `Drop-prime-candidates.md` and the reset notes cite as "the logarithmic bound", and §§3–6 are unconditional counting theorems (under the model hypotheses) with thin numerical margins.

### Drop-reset-root.md (362 lines)
- **Kind:** proof note (asymptotic count by Fourier analysis on the CRT circle) plus a large exact witness. Read in full; §§3–4 not checked in detail.
- **Subject:** In the whole-line paired model with the total counts fixed first, the exact asymptotic number of positive integers that pass the necessary tests (forward and inverse equations, boundary residues, floor band) at each low cut for a growing number `k` of resets after real/CRT uniqueness; and a prescribed first incompatible layer.
- **Main claims:**
  1. Count formula (1): `(1 + o(1)) 2^(D/2) X / (72 * 2^W)` survivors at every even low cut `D_* <= D <= D_* + k`, `k = exp(c log D_* / log log D_*)`; fractions `2^(-145)`, `2^(-182)` per reset [proved in note, conditional on Yu's bound; not checked in detail].
  2. Refinements: all pairs fixed except a band of (4,4) pairs; prescribed terminal residues and subinterval [proved in note; not checked].
  3. Common-window claim (§3), the step that lets the slope be prescribed in advance [proved in note, using Yu's p-adic valuation bound].
  4. A prescribed purely ternary disagreement after arbitrarily many post-uniqueness resets (§5) [proved in note; not checked].
  5. Witness: counts of 181,434 and 181,436 bits (an upper convergent), a 181,439-bit integer surviving eight tests between cuts 9726 and 9734, then `v_2(9u+25) = 7`, `v_3(4y+5) = 5`, so left predicts `p = 1` and right `p = 2`, weighted sum 29 instead of 35 [computational; `drop_reset_witness.py` re-run passes and prints these values; I checked `9*239+25 = 2^7 * 17` and `4*667+5 = 3^5 * 11`].
- **External inputs:** Yu's p-adic bound for linear forms in logarithms, quoted as "Theorem 4 on p. 3" of Evertse's lecture notes. Internal: `Drop-reset-transfer.md` §3 (band propagation), `Drop-free-excursions.md` §1 (`X << q^40`), `Drop-power-lifts.md`, `Drop-phase-lookahead.md`, `Drop-convergent-branch.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Unconfirmed concern: the form `v_2(3^E U + V) << log(2+|U|+|V|) log(2E)` of Yu's bound is taken from secondary notes and was not checked against the source (same concern as for `Drop-phase-moduli.md`). The note states "No claim is made that any such candidate closes" (line 11) and that the run covered is a small part of a complete word (lines 308–310).
- **Triage class:** Conditional (Yu's p-adic bound for linear forms in logarithms).
- **Priority for a full audit:** medium — base of `Drop-reset-canonical.md` and `Drop-prime-candidates.md`; an exact asymptotic with an external input; it shows insufficiency of tests, not a positive result on cycles.

### Drop-reset-transfer.md (205 lines)
- **Kind:** proof note of exact algebraic identities with checker. Read in full; §1 followed step by step, §3 band table not checked beyond the checker.
- **Subject:** In the standard paired whole-line model, one integer `W = 2^(K-2)(4y+5) - 3^(s-2)(9u+25)` whose 2- and 3-adic orders decide the two placement tests; exact survival fraction of open inputs over a complete phase reset.
- **Main claims:**
  1. Identities (1) and the valuations `v_2(W) = 3p+4`, `v_3(W) = 2r+3`, `2a + 3c = 6b + 17` [proved in note; I re-derived both identities from the block maps `O: (9u+5)/4`, `A: (9x+5)/8`, `Z: (9x+5)/32` and the boundary residues; they are right].
  2. Successful extraction down to the terminal with terminal equality is an exact closure criterion for a proposed standard line [proved in note; not checked in detail].
  3. The eligible open inputs at a cut are exactly a set `C_K` of `2^K/72 + O(1)` numerators; offset composition (3) [proved in note; not checked in detail].
  4. Floor band propagates through all layers (table in §3) and the surviving fraction over a reset of 4 or 5 pairs is `2^(3 - 37 l)(1 + O(2^-(K - ΔK)))`, i.e. `2^(-145)` or `2^(-182)`, as a count with no independence assumption [proved in note + computational endpoint checks; checker re-run passes: 16 and 32 schedules, 48 and 96 endpoint checks; I checked `ΔK = 38 l - 3 = 149, 187` and the exponents].
  5. At the root, exactly one residue class modulo `72 (2^N - 3^(2q))` per mask [proved in note; not checked].
- **External inputs:** none. Internal: `Drop-phase-lock.md` (order of blocks, §4 bound).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note limits itself: the criterion "tests closure, not least period or the first-drop tree of an arbitrary word" (lines 72–73) and "The examples are open paths" (line 203).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — exact identities that every reset note uses; cheap to audit or formalize.

### Drop-return-cost.md (423 lines)
- **Kind:** proof note with exact checker. Read in full; §§1–2 followed and tested on the examples, §3 followed, §§4–6 arithmetic recomputed, §5 (which imports a finite table from another note) not checked.
- **Subject:** For a positive integer cycle containing a stretch `P^(K-1) Q 0` whose `K` block starts all first drop to one value: (a) the exact residue the rest of the orbit must hit for closure with a prescribed common divisor `M` of the drop distances; (b) a lower bound on the height of the stretch and the cost of climbing back to it from the minimum, giving an excluded family at one test period pair.
- **Main claims:**
  1. Return test (2): closure with all `K` distances divisible by `M` is equivalent to `C_R ≡ A_* (mod M T)`, `T = 2^N - 3^S` [proved in note; I reproduced `H = 6989884`, `j_* = 449230`, `X_*`, `Y_*`, checked on four lifts that the progression gives genuine integer paths with the three block starts first dropping to `y` and gcd of distances a multiple of 506, and reproduced `C_R = 176105`, `A_*`, `T ≡ 115`, `C_R - A_* ≡ 23 (mod 529)`].
  2. Several landings in one return; the 7-adic example with 330 words, 55 passing, counts 10, 7, 7, 4, 10, 11, 6 [proved in note + computational; reproduced independently].
  3. Equidistribution bound (4) for the offset of rearranged return words modulo `L` [proved in note; followed, no gap seen].
  4. Climb and product inequalities (5), size bound (6), and `limsup Kd/S <= beta/(alpha+beta) < 0.270` [proved in note, the last using `m < S^20` from `Drop-elementary-period.md`; `beta/(alpha+beta) = 0.2696`].
  5. Excluded family (§6): at `(S, N) = (72057431991, 114208327604)` with `m >= 2^71`, no stretch of this form with `K >= 64` contains 5% of the odd inputs [proved in note, conditional on estimate (7), which imports the "665-phase table" constants 0.19224 and 0.723 from `Cycle-excursion-cost.md` §§1–3; I recomputed the chain `2.6248 > 2.624`, `-127.5 > -128`, `0.8188`, `a >= 26.5/42`, `0.6603 l + 207.1 < 0.661 l + 208`, and the final contradiction with `Omega > 0.54174 S`; `K d = 3,602,874,752 > S/20 = 3,602,871,599.55` and `h = 0.0112 < 1/64` for the finite example].
- **External inputs:** none published inside the statements; `m >= 2^71` is a hypothesis (it would come from Bařina's verification). Internal: `Drop-common-landing.md` (word construction, gcd calculation), `Drop-nested-compatibility.md`, `Cycle-excursion-cost.md` §§1–3, `Drop-elementary-period.md`.
- **Lean:** none found. `ResonantClosure.prefix_gap` (PrefixGap.lean) and `DropSum.lean` treat different statements.
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Unconfirmed concern: estimate (7) adapts a whole-cycle argument of `Cycle-excursion-cost.md` to an arbitrary arc by a list of "boundary changes" (lines 327–383); I could not check this without that note, and the final contradiction in §6 has a margin of about 0.0005 S, so it depends on those imported constants. The lower bound `Omega > 0.54174 S` agrees with the value 0.541744 I computed for the same pair in other notes of this batch (margin 4e-6). The note says "Neither excludes all cycles" (line 25).
- **Triage class:** Paper proof, not audited (§§5–6 conditional on the finite estimates of `Cycle-excursion-cost.md` and on the hypothesis `m >= 2^71`).
- **Priority for a full audit:** medium — a statement about integer cycles, cited by `Drop-landing-tree.md`, `Drop-imperfect-repetitions.md` and `Drop-incompatibility.md`; §2 is exact and cheap to formalize, §§5–6 need the excursion note audited first.
