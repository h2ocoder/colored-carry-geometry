# Audit of research notes cited by manuscript lines 3383–4834 (batch 3, 17 notes)

Independent audit, 18 December 2026. Nothing audited here proves the Collatz conjecture, excludes all nontrivial cycles, or excludes divergent trajectories. Every result below is a finite statement, a statement conditional on an external theorem, or a restriction on a special class of words, windows or modular walks, and nothing below should be read otherwise.

## Summary

1. **Coverage.** All 17 notes of the batch were read in full and audited, together with the manuscript passages that cite them (lines 3383, 3473, 3591, 3706, 3800, 3900, 4020, 4327, 4533, 4538–4542, 4563, 4564, 4670, 4671, 4745, 4747, 4834, each in context). 118 numbered claims are recorded. No note was skipped or audited only in part.
2. **Status counts.** Paper-only 62; Verified 26; Conditional 23; Partial 7; **Gap 0; False 0**; Heuristic 0. A claim whose status line names two statuses is counted under the first.
3. **What "Verified" means here.** 5 claims are covered by a Lean theorem whose statement matches (Lean source read, not compiled by me); 20 are finite computations that I reproduced and that prove nothing beyond the tested range; 1 is an elementary identity checked by hand.
4. **Gap / False findings.** None. I found no incorrect statement and no missing proof step in any of the 17 notes. Each proof was followed step by step, and the arithmetic I could reach was recomputed.
5. **Note versus manuscript.** No mathematical disagreement in any of the 17 notes. One wording difference: `Mechanical-factor-budgets.md` line 47 calls its result (4) "unconditional" although it depends on a published irrationality measure for `log_3 2`; manuscript line 3946 words it correctly. Two notational differences only: the manuscript writes `E` where `Arithmetic-tensor-observations.md` writes `L`, and `J` where `Resonant-flow.md` writes `N`.
6. **One external citation could not be checked.** The main constant `0.9645` of `Weighted-shell-excursions.md` rests on Theorem 1 of Bondareva–Luchin–Salikhov (2018). I confirmed only that the paper exists with the headline bound `μ(ln 3) ≤ 5.116201`; the sites hosting it were not reachable from this session, so the exact inequality used by the note was not compared with the source. The note's fallback through Lagarias (2009) gives `0.9908`. The manuscript names this paper, Matveev and Rhin inline without bibliography entries.
7. **Conditional on an unrefereed preprint.** The tensor-functional statements of `Arithmetic-tensor-observations.md`, `Tensor-normal-form.md` and `Coarse-CRT.md` quote an external preprint of 11 December 2026 that I could not read. The notes say themselves that it is not independently established and that no contradiction and no bound on any orbit follows.
8. **Conditional on published theorems, not re-checked against their sources.** Matveev; Rhin through Simons–de Weger; Hercher; Bařina; Baker–Wüstholz; Lagarias 2009; Evertse 1984 (Subspace Theorem, with ineffective constants or onset). The Subspace Theorem carries 5 of the 7 claims of `Sharp-trace-exponent.md` and both theorems of `Sparse-sampled-traces.md`.
9. **Lean.** Matching declarations exist only for the blind-fiber bound (`TraceRecovery.fiber_card`), the spacing bound (`ShellCrossing.common_gap`), the first-conflict step (`TraceRecovery.first_conflict`), the alternating and two-bit swap congruences (`Transition.lean`), and the word-level resonance equivalence (`ResonantClosure.closed_iff_cycle`). The shell-packing, mechanical-word, edit-budget, tensor-rank, Subspace-Theorem and branching results have no Lean counterpart; the 7 Partial items are cases where Lean has only an ingredient.
10. **Computations.** All 19 scripts the notes rely on exist in `experiments/`; each was re-run (under 10 s each) and reproduces the stored results file or the note's numbers. My own stdlib scripts (`t1.py`–`t8.py` in `/tmp/claude-0/s/201949378022/scratchpad/notes/notes-cited-3/`) tested the main inequalities independently and found 0 violations.
11. **Dependencies on notes outside this batch, not audited here.** `Ranked-valleys.md`, `Effective-prefix-gaps.md`, `Mechanical-extremum-stability.md` (the three facts used from them were re-derived by hand); `Trace-injectivity.md`, `Agreement-budget.md`, `Multi-conflict.md`, `Geometric-crossing-codes.md`, `Prime-cuts.md`, `Shell-residue-law.md` (claims resting on these are marked Conditional or Partial).
12. **Largest unconditional results in the batch, all Paper-only.** The two-sided shell packing and the phase–reciprocal budget (`Two-sided-shell-packing.md`, `Phase-reciprocal-budget.md`), the open mechanical packing and edit-budget inequalities, and the branching theorem of `Resonant-flow.md` (`2W ≤ 3L ⟹ b ≤ 2`, `3W + 2 ≤ 4L ⟹ b ≤ 1` for closed modular walks), which I also tested on 721,001 closed walks with no violation.

## Narrow-shell-balance.md (68 lines)

- **What the note is:** proof note with an attached computation log. Subject: a contiguous segment of the shortened Collatz map whose states stay in a height shell `[L,U]` has a balanced parity word, hence few distinct factors, hence (by the dyadic parity code) a short length.
- **Cited by:** manuscript line 3383 ("See `Narrow-shell-balance.md` for the precise checks and limitations"), closing the subsection that contains the narrow-shell theorem and its proof (ending near line 3344), the cycle corollary (3346–3358), the greedy counterfamily (3360–3375) and the script counts (3377–3381). The manuscript attributes to the note the finite checks and the limitations; the theorem itself is proved in the manuscript and repeated in the note.
- **Claims:**
  1. **Balance and the `2m` bound.** Hypotheses: `x_0,…,x_n` consecutive states of the shortened map, all in `[L,U]`, `1 ≤ L ≤ U` integers, `m ≥ 1` an integer with `U−L < 2^m`, and the strict inequality (1) `U²(3L+1)^m < 9L²(3L)^m`. Conclusion: any two factors of equal length `k ≤ m` of the parity word differ in odd count by at most one; the number of distinct length-`m` factors is at most `m+1`; if the states are distinct then `n ≤ 2m`.
     - Kind: proved in the note.
     - Proof check: followed every step. The endpoint ratio is `(3^s/2^k)P` with `1 ≤ P ≤ (1+1/(3L))^k`, so two length-`k` factors whose odd counts differ by two would give `9 ≤ (U/L)²(1+1/(3L))^m`, contradicting (1). The right-special argument (two distinct right-special factors of length `k<m` with longest common suffix `v` give `0v0` and `1v1` of length `≤ k+1 ≤ m`) is correct and gives `p(k+1) ≤ p(k)+1`, `p(m) ≤ m+1`. With `n ≥ 2m+1` there are `n−m+1 ≥ m+2` windows, two share a parity word, their starts agree modulo `2^m` and differ by less than `2^m`. The only implicit point is that distinctness is used for the window starts `x_0,…,x_{n−m}`, which the hypothesis covers. Numeric test: my script `t1.py` checked the consequence `n+1 ≤ d+(d+1)(2m+1)` on 1,218,089 shell windows from seeds below 6000 with no violation.
     - Computation relied on: `experiments/narrow_shell_balance.js` (exists; re-ran in under 10 s; output identical to `experiments/narrow_shell_balance_results.json`).
     - Lean: none found (searched `lean/ColoredCarry/*.lean` for `balanced`, `shell`, `factor`, `right-special`; `Precision.shell_count` and `CriticalDimension` mechanical words are unrelated statements). The note itself says it adds no Lean claims.
     - Status: **Paper-only**.
  2. **Factor-three bound (2).** Hypotheses: distinct consecutive states `x_0,…,x_n` in `[L,U]` with `U ≤ 3L`, `m = max(1,⌈log₂(U−L+1)⌉)`, `d = ⌈m/3⌉`. Conclusion: `n+1 ≤ d+(d+1)(2m+1) < (m+3)²`; in particular `O((log L)²)` states.
     - Kind: proved in the note.
     - Proof check: followed every step. At most `d` states lie below `A = L+d`; on core runs `(1+1/(3A))^m ≤ 1/(1−m/(3A+1)) < A/L` because `mA ≤ 3dA < d(3A+1)`; hence `(U/A)²(1+1/(3A))^m < 9L/A < 9`, which is (1) for the shell `[A,U]`, and each of at most `d+1` core runs has at most `2m+1` states. I re-derived `d+(d+1)(2m+1) ≤ (2m²+12m+7)/3 < (m+3)²` and checked it numerically for all `m < 5000`.
     - Computation relied on: same script (1,658,153 core-run checks reported; reproduced).
     - Lean: none found.
     - Status: **Paper-only**.
  3. **Effective `4m+3` bound.** Hypotheses as in claim 2, plus (3) `(5m+4)/L < exp(−10^{10}(1+log(4m+3)))`. Conclusion: `n+1 ≤ 4m+3`; (3) holds for all sufficiently large `L` uniformly in `U ≤ 3L`.
     - Kind: proved in the note from an external theorem (Matveev's lower bound for a linear form in two logarithms, in the real rational-field form quoted in `Effective-prefix-gaps.md`).
     - Proof check: followed every step. `|3^s/2^r−1| ≤ (d+r)/L ≤ (5m+4)/L` for two bottom states at lag `r ≤ 4m+3` is correct (`d ≤ m+1`). The constant `1.4·30⁵·2^{4.5}·2 ≈ 1.54·10⁹ < 10^{10}` is right for `A_1=1, A_2=2`, degree one. The counting step (a block of `4m+4` states with at most one bottom state has a core run of at least `2m+2` states) is correct. The note states that no usable numerical threshold results; that is accurate. I did not check Matveev's theorem itself; the manuscript has no bibliography entry for it (already recorded in the earlier manuscript audit).
     - Computation relied on: none (the note says the cutoff is not tested).
     - Lean: none found.
     - Status: **Conditional** (Matveev).
  4. **Fixed ratio `R<3`.** For fixed `R<3` there is `K(R)` such that for all sufficiently large `L` no segment of more than `K` steps stays in `[L,RL]`; not uniform as `R→3`; distinctness not needed.
     - Kind: asserted with a proof sketch.
     - Proof check: the sketch is complete enough to follow: `log_3 x_i ≡ log_3 x_0 − i·log_3 2 + ε_i (mod 1)` with `0 ≤ ε_i ≤ i/(3L ln 3)`, and `K+1` points of an irrational rotation with maximal circular gap below `1−log_3 R` cannot lie in an arc of length `log_3 R + o(1)`. No effective `K` or threshold for `L` is given.
     - Lean: none found.
     - Status: **Paper-only**.
  5. **Cycle corollary.** Every nontrivial primitive positive cycle has maximum strictly greater than three times its minimum.
     - Kind: proved in the note from published inputs: Hercher 2023 (at least `1.375·10^{11}` odd states, with Bařina's verified range to `2^{71}`), and `Λ = n log 2 − s log 3 > (2s)^{−14}` from Simons–de Weger 2005, Lemma 12 (Rhin).
     - Proof check: followed every step. Claim 2 gives `n < (log₂L+5)²`; the cycle product gives `Λ ≤ s/(3L)`, so `L < 2^{14}n^{15}` and `n < (19+15 log₂ n)²`; at `n = 2^{20}`, `319² = 101761 < 2^{20}`, and `(19+15log₂n)/√n` is decreasing there. The external inputs were not recomputed by the note or by me.
     - Lean: none found.
     - Status: **Conditional** (Hercher, Bařina, Simons–de Weger/Rhin). It is a necessary condition on a hypothetical cycle and excludes no general cycle.
  6. **Counterfamily.** For each `n` the greedy parity word (odd bit when the homogeneous multiplier is below 2), lifted to `x = r + n·2^n`, gives `n+1` distinct states in `[x,3x)`; the seed has `n+O(log n)` bits, so the `O(log L)` scale cannot be improved uniformly to `o(log L)`.
     - Kind: proved in the note.
     - Proof check: followed; `n/(3x+1) < 2^{−n}/3` and the gap `2^{−n}` of dyadic-over-ternary multipliers from 1 and from 3 give the two-sided separation. `t1.py` built the family for all `n < 160`: all states in `[x,3x)` and distinct.
     - Computation relied on: the script's eight explicit lifts (lengths 8 to 1024; reproduced).
     - Lean: none found.
     - Status: **Paper-only**.
  7. **Executed checks.** 8190 binary words, 1,275,457 shell windows, 46 windows failing the sufficient inequality yet still balanced, eight lifts.
     - Kind: computational result.
     - Check: re-ran; all quoted counts match the stored JSON and my re-run. The note correctly says the 46 windows do not prove unconditional balance at ratio three.
     - Status: **Verified** as a finite computation only (script re-run reproduces the stored output); it proves nothing beyond the tested range.
- **Manuscript versus note:** no disagreement found. The manuscript's theorem, corollary, counterfamily and counts (8190 words, 1275457 windows, eight lifts, example `3,5,8,4,2` with word `1100`) agree with the note. Both say the proof is not kernel-verified.
- **Verdict for the note:** the arguments are correct as written; the two results that go beyond elementary counting (claims 3 and 5) rest on external published estimates. No Gap or False item.

## Shell-excursion-packing.md (72 lines)

- **What the note is:** proof note with a computation log. Subject: a count of integer starts in `[L,3L]` whose next `m` states stay above the floor `L` and rarely exceed `3L`, and a charging argument that turns the count into a lower bound for the number of states above `3L`.
- **Cited by:** manuscript line 3473 ("See the proof note `Shell-excursion-packing.md` for the finite results and the corrected sampling stride. No kernel verification of this new theorem is claimed."). The manuscript states the theorem and proof itself (subsection starting at line 3388) and attributes the finite results to the note.
- **Claims:**
  1. **Start count (1).** Hypotheses: integer `L ≥ 1024`, `m = ⌈log₂(2L+1)⌉`, windows of `m` steps of the shortened map whose start lies in `[L,3L]` and all of whose `m+1` states are `≥ L`; endpoint `j` (`1 ≤ j ≤ m`) is exceptional if `x_j > 3L`. Conclusion: for `0 ≤ e ≤ m`, the number of distinct integer starts with at most `e` exceptional endpoints is at most `A_m(e) = 4(12m+1) Σ_{k≤e} C(m,k) 2^k`.
     - Kind: proved in the note.
     - Proof check: followed every step. (a) At most three candidate counts per position meet `[L,3L]` (multiplier range ratio `9B < 27`), so at most `6m` interval endpoints and `12m+1` cells. (b) `B = (1+1/(3L))^m < 1+2^{−⌊m/2⌋}` from `B−1 ≤ m/(3L+1−m)`, `L ≥ 2^{m−2}`, `m ≥ 12`; I checked `m(2^{⌊m/2⌋}+1) < 3·2^{m−2}` for `m = 12,…,399` (`t2.py`) and the induction step (left side grows by a factor below 4 per increment of two) is right. (c) At most two admissible counts per position (`3B < 9`), and two ambiguous positions are more than `⌊m/2⌋` apart because `|3^k/2^d − 1| ≥ 2^{−d}` in the form used; hence at most two ambiguous positions. (d) The chronological encoding costs at most `2^{k+2}` per cell and exceptional set; each word has at most one start in an interval of `2L+1 ≤ 2^m` integers. Numeric test: `t2.py` enumerated all starts for `L = 1024, 1500, 2048, 5000`; the counts are far below `A_m(e)` for every `e`, and at most one ambiguous position was ever observed.
     - Computation relied on: `experiments/shell_excursion_packing.js` (exists; re-ran in under 10 s; identical to `shell_excursion_packing_results.json`).
     - Lean: none found (searched for `shell`, `excursion`, `packing`; `VisitPacking.lean` proves an abstract return-time packing lemma `shift_packing` for histories of a map, a different statement, and its header says the entropy estimates are on paper).
     - Status: **Paper-only**.
  2. **Charging inequality (3).** Hypotheses: a segment of `N` distinct positive states, all `≥ L`, `V` of them in `[L,3L]`, `H = N−V`. Conclusion: `(e+1)(V−m) ≤ (e+1)A_m(e) + mH`; for a primitive cycle with cyclic windows, the same with `V` in place of `V−m`.
     - Kind: proved in the note.
     - Proof check: followed; each start not counted by claim 1 has at least `e+1` exceptional endpoints, and each high state is an endpoint of at most `m` windows. The cyclic version counts occurrences, as the note says.
     - Computation relied on: same script (155,204 instances of (3) reported; reproduced).
     - Lean: none found.
     - Status: **Paper-only**.
  3. **Entropy form.** For `0 < p ≤ 1/2` and `e = ⌊pm⌋`: `A_m(e) ≤ 4(12m+1)·2^{m(H_2(p)+p)}`; consequently, if `N` dominates `L^{H_2(p)+p} log L`, a fraction at least `p/(1+p) − o(1)` of the states is above `3L`.
     - Kind: proved in the note (standard binomial tail bound).
     - Proof check: followed; correct.
     - Status: **Paper-only**.
  4. **Cycle distribution bound (4).** For a nontrivial primitive positive cycle with `N` states and minimum `L`: more than `N/1026` states exceed `3L`.
     - Kind: proved in the note from published inputs (Hercher 2023 with Bařina 2025; Simons–de Weger 2005 Lemma 12 / Rhin).
     - Proof check: re-derived all arithmetic. `s > 1.375·10^{11} > 2^{37}` gives `N ≥ 2^{36}`; `L < 2^{14}N^{15}`; with `p = 1/512`, `H_2(p)+p < 12/512`; `m ≤ 16+15t`, `N ≥ 2^{t−1}` give `A_m(e)/N ≤ 8(193+180t)2^{48/128}2^{−83t/128} < 16(193+180t)2^{−t/2}`, which is `106768/2^{18} < 1/2` at `t = 36` and decreasing; then `H ≥ (e+1)/(m+e+1)·(N−A) > N/1026` using `e+1 > m/512`. The earlier manuscript audit said `N ≥ 2^{36}` was underived in the manuscript; the note derives it from the odd-count bound.
     - Lean: none found.
     - Status: **Conditional** (Hercher, Bařina, Simons–de Weger/Rhin). A necessary distribution condition only.
  5. **Executed checks.** 61 floors, 5157 cell probes, 102,056 start windows, 13,468 surviving, the corrected odd stride, the return example `1055,…,3007`.
     - Kind: computational result.
     - Check: re-ran; counts match the stored JSON. The note reports its own first-pass sampling error (even stride) and the correction.
     - Status: **Verified** as a finite computation only.
- **Manuscript versus note:** no disagreement found. Line 3465 gives `H > N/1026` "conditional on the cited published estimates", as in the note.
- **Verdict for the note:** correct as written; the cycle statement is conditional on external published bounds. No Gap or False item.

## Two-sided-shell-packing.md (99 lines)

- **What the note is:** proof note with a computation log. Subject: the start count of the previous note without a common lower floor (endpoints below the shell are paid for as exceptions), and a multiscale selection of disjoint time blocks that charges each endpoint once.
- **Cited by:** manuscript line 3591 ("The new proofs are not kernel-verified. See `Two-sided-shell-packing.md` for the proof audit, observed counts, counterexample to the unpaid floor estimate, and limitations."). The manuscript states the theorem, the multiscale bound and the dispersion corollary itself (lines ~3476–3582).
- **Claims:**
  1. **Paid floor.** Hypotheses: integer `L ≥ 1024`, `m = ⌈log₂(2L+1)⌉`, `0 ≤ e ≤ ⌊m/8⌋`, an `m`-step window from `x_0 ∈ [L,3L]` with at most `e` endpoints outside `[L,3L]` (either side). Conclusion: `x_j ≥ L/2^e` for `0 ≤ j ≤ m`, and the correction product satisfies `1 ≤ P_j ≤ B_e = (1+2^e/(3L))^m` with `B_e − 1 < 2^{−⌊m/2⌋}`.
     - Kind: proved in the note.
     - Proof check: followed every step. All endpoints between the last state `≥ L` and a state below `L` are exceptional, so there are at most `e` halvings. `B_e − 1 ≤ mq/(3L−mq)` with `q = 2^e` (binomial coefficients bounded by `m^k`, geometric series, needs `mq < 3L`). I checked `m·2^{⌊m/8⌋}(2^{⌊m/2⌋}+1) < 3·2^{m−2}` for `m = 12,…,399` (`t2.py`); the eight-step induction factor `160/3 < 256` is right.
     - Lean: none found.
     - Status: **Paper-only**.
  2. **Two-sided capacity (2).** Same hypotheses. Conclusion: among distinct integer starts in `[L,3L]`, at most `A_m(e) = 4(12m+1)Σ_{k≤e}C(m,k)2^k` have at most `e` exceptional endpoints; nothing is assumed about states outside the window.
     - Kind: proved in the note.
     - Proof check: followed; identical to the one-sided proof with `B_e` in place of `B` (three candidate counts per position, `12m+1` cells, at most two ambiguous positions because of claim 1, at most `2^{k+2}` words per cell and exception set, one start per word). Numeric test: `t2.py` enumerated all starts for four values of `L` with two-sided exceptions; the counts are far below `A_m(e)`.
     - Computation relied on: `experiments/two_sided_shell_packing.js` (exists; re-ran in under 10 s; identical to `two_sided_shell_packing_results.json`).
     - Lean: none found.
     - Status: **Paper-only**.
  3. **Charging (3).** For `N` distinct consecutive positive states with `V` in `[L,3L]` and `H = N−V`: `(e+1)(V−m) ≤ (e+1)A_m(e)+mH`; cyclic version without the boundary `m`. Valid only for `e ≤ ⌊m/8⌋`.
     - Kind: proved in the note. Proof check: followed; correct.
     - Status: **Paper-only**.
  4. **Multiscale budget (4).** Hypotheses: integer `q ≥ 8`, `N` distinct consecutive states, `V` of them in `[Y,X]` with integers `1280 ≤ Y ≤ X`, `M = bitlength(2X)`, `E_q(M) = Σ_{m=12}^{M} A_m(⌊m/q⌋)`. Conclusion: there are disjoint time blocks, one per selected start, and a set of `F ≥ (6/(13q))(V − M − E_q(M))` endpoints, each inside one selected block at lag `d` with `m/(2q) < d ≤ m`, each differing from its block's start by a factor greater than `6/5`; also `E_q(M) ≤ 4(12M+1)2^{βM}/(1−2^{−β})` with `β = H_2(1/q)+1/q`.
     - Kind: proved in the note.
     - Proof check: followed every step: the bands `[5L/4,5L/2)`, `L = 2^k`, partition `[1280,∞)` and lie in `[L,3L]`; leaving the shell moves the height by more than `6/5`; `m = k+2 ≤ M`; the greedy blocks are disjoint and cover all good starts; a good block has more than `m/(2q)` exceptional endpoints at lag above `m/(2q)`; `m/(2q) ≥ (6/(13q))(m+1)` is `m ≥ 12`.
     - Computation relied on: same script (56,480 selected blocks over 26,934 scans; reproduced).
     - Lean: none found.
     - Status: **Paper-only**.
  5. **Dispersion corollary and fixed-lag consequence.** Fix `A,c > 0`; on `N` distinct consecutive states of which at least `cN` are `≤ N^A`, for large `N` there are `Ω_{A,c}(N)` distinct charged endpoints in disjoint blocks at lags between `(log₂N)/(4q)` and `O_A(log N)` with displacement factor above `6/5`; and some single lag in that range carries `Ω_{A,c}(N)` (start, endpoint) pairs.
     - Kind: proved in the note (asymptotic, constants not computed).
     - Proof check: followed; `Y = max(1280,⌈√N⌉)` loses `O(√N)` visits, `E_q(M) = O(N^{Aβ}log N) = o(N)`, and the pigeonhole over `O(log N)` lags is correct. The note states that this neither forces low visits nor gives a direction of displacement.
     - Status: **Paper-only**.
  6. **Counterexample to the unpaid floor estimate.** For `L = 1024`, seed 1024 reaches 1 in ten steps and `P_{11} = 4/3`, exceeding the common-floor bound.
     - Kind: computational result. Check: verified by hand (`1 → 2` contributes `1+1/3`).
     - Status: **Verified** as a finite computation.
  7. **Executed checks.** 364 qualifying windows (216 with a below-floor endpoint), 8979 segments, 26,934 scans, 56,480 blocks.
     - Kind: computational result. Check: re-ran; matches the stored JSON.
     - Status: **Verified** as a finite computation only.
- **Manuscript versus note:** no disagreement found (lines 3587–3590 quote 216 windows, 56480 blocks, 26934 scans, as in the note).
- **Verdict for the note:** correct as written and unconditional (no external theorem used); it restricts the distribution of visits and settles neither scalar problem. No Gap or False item.

## Phase-reciprocal-budget.md (134 lines)

- **What the note is:** proof note with two computation logs. Subject: the base-3 logarithmic phase of a trajectory is a perturbed irrational rotation, which gives a discrepancy bound, a phase-weighted bound on the reciprocal sum, a family of rational (non-integer) cycles showing the limits of the method, and an elementary proof that cyclically balanced parity words carry no nontrivial integer cycle.
- **Cited by:** manuscript line 3706 ("See `Phase-reciprocal-budget.md` for hypotheses, exact logarithm enclosures, prior art and limits. Neither argument is kernel-verified."), after the phase theorem, the reciprocal budget and the balanced-word paragraph ending at line 3698, and the script counts at lines 3700–3705.
- **Claims:**
  1. **Discrepancy bounds (1), (2).** Hypotheses: a legal segment `x_0,…,x_N` of the shortened map on positive integers (or odd-denominator rationals), `p = log_3 2`, `c_i = a_i log(1+1/(3x_i))`, `C = Σ c_i`, any `L > 0`, `θ_i = {log_3(x_i/L)}`, coprime `a,q` with `q ≥ 1`. Conclusion: `D_N ≤ 2/q + 2q|p−a/q| + 2qC/(N log 3) + q/N` for an open segment, and the same without `q/N` for an exact cycle.
     - Kind: proved in the note.
     - Proof check: followed every step. `θ_{i+1} = θ_i − p + c_i/log 3 (mod 1)` holds on both branches; a `q`-block is within `ε_t = q|p−a/q| + Σ c_i/log 3` of a `q`-point grid; the count in an arc is at most `q(|I|+2ε_t)+2` (the sharp constant is `+1`, so `+2` is safe); summing over disjoint blocks (open case) or over all `N` cyclic blocks with multiplicities `q` and `q−1` (cyclic case) gives the two bounds. Numeric test: `t4.py` computed `D_N` exactly on 113 segments and compared with the bounds used in (3) and (4); minimum slack 0.073, no violation.
     - Computation relied on: `experiments/phase_reciprocal_budget.js` (exists; re-ran in under 10 s; identical to `phase_reciprocal_budget_results.json`).
     - Lean: none found (searched `discrepancy`, `phase`, `Benford`, `reciprocal`; `GrowthDistortion` and `Weyl` contain unrelated statements).
     - Status: **Paper-only**.
  2. **Uniform phase law.** If the `N` inputs are distinct positive integers then `C ≤ (1+log N)/3` and `D_N = o(1)` uniformly over all such segments and all `L`; hence at most `N(log_3 c + o(1))` inputs lie in `[L,cL]` (or in the union of the bands `[3^kL, c3^kL]`) for `1 < c < 3`.
     - Kind: proved in the note (asymptotic; no rate stated).
     - Proof check: followed; harmonic bound from distinctness, then fixed convergent `a/q` with `|p−a/q| < 1/q²`, `N → ∞`, then `q → ∞`. Uses only the irrationality of `log_3 2`. The note states the relation to Benford-law results and makes no novelty claim.
     - Status: **Paper-only**.
  3. **Envelope bound (3).** Hypotheses: `x_i ≥ L > 0` for `0 ≤ i < N`, `H = #{i : x_i ≥ 3L}`, `R = Σ 1/x_i`. Conclusion: `LR/N ≤ 2/(3 log 3) + (2/3)D_N − 2H/(9N)`.
     - Kind: proved in the note. Proof check: re-derived the layer-cake integral: `(1/N)Σ3^{−θ_i} ≤ 1/3 + ∫_0^1 (log 3)3^{−u}(u + D_N)du = 2/(3 log 3) + (2/3)D_N`; the penalty `2/9` per state at or above `3L` is right.
     - Status: **Paper-only**.
  4. **Reciprocal budget (4), (5).** Same hypotheses, `O` the reciprocal sum over odd inputs, `B = 1/x_N − 1/x_0`. Conclusion: `B = R − (4/3)O − Σ_odd 2/(3x_i(3x_i+1))`, hence `LC/N ≤ 1/(6 log 3) + D_N/6 − H/(18N) − LB/(4N)`; for a cycle (`B = 0`, `C = N log 2 − s log 3`): `L(log 2 − (s/N)log 3) + H/(18N) ≤ 1/(6 log 3) + D_N/6`.
     - Kind: proved in the note. Proof check: re-derived the telescope (even step `+1/x`, odd step `−(x+1)/(x(3x+1))`) and the combination with (3). `t4.py` tested (3) and (4) with exact `D_N`; no violation.
     - Status: **Paper-only**.
  5. **Numerical version (6).** For any positive cycle with minimum `L ≥ 2^{40}`: `L(log 2 − (s/N)log 3) + H/(18N) < 0.15176`.
     - Kind: proved in the note with a certified approximant `79335/125743`.
     - Proof check: `t1.py` confirmed `gcd(79335,125743) = 1`, `79335/125743 < log_3 2`, `|p − a/q|q² ≈ 0.419 < 1`, `2/(3 log 3) = 0.606826 < 0.607`; then `D_N < 4/q + 2q/(3L) < 36·10^{−6}` and the right side is below `0.151756`. Correct. This is a necessary condition on a hypothetical cycle, not a period bound.
     - Status: **Paper-only** (finite arithmetic re-computed).
  6. **Rational mechanical cycles.** For coprime `0 < a < q` with `a/q < p`, the mechanical word `w_j = ⌊(j+1)a/q⌋ − ⌊ja/q⌋` has a positive rational periodic orbit with `U/L < 3e^{C}`, `C = q log 2 − a log 3`, minimum `L ≥ 1/(3(e^C−1))`; for convergents `C < (log 3)/q` and `U/L < 3`. The two examples (periods 65, 485) have minima with integer parts 867 and 72058, reduced denominators of 59 and 476 bits, range ratios below 2.951 and 2.994.
     - Kind: proved in the note; the examples are computational.
     - Proof check: followed. `t3.py` recomputed both examples exactly: floors 867 and 72058, denominator bit lengths 59 and 476, ratios 2.9506 and 2.9932, minima odd. These are rational cycles, not integer cycles; the note says so.
     - Status: **Paper-only**.
  7. **Balanced words have full denominator.** Hypothesis: `w` a primitive nonconstant cyclic balanced binary word of length `n` with `s` ones, `D = 2^n − 3^s`, `H(w)` its carry. Conclusion: `gcd(s,n) = 1`, `w` is a rotation of a mechanical word, and `gcd(H(w),|D|) = 1`; consequently a nontrivial primitive positive integer cycle cannot have a cyclically balanced parity word.
     - Kind: proved in the note (the note calls it an independent proof of a known class exclusion and cites Halbeisen–Hungerbühler 1997, Knight 2026, Reutenauer 2018).
     - Proof check: followed every step: the classification through `b_j = nS_j − sj`; successive intercepts differ by one adjacent swap; rotation identity `2H(w') = 3^bH(w) + bD` keeps `gcd(H,|D|)` because `gcd(D,6) = 1`; a swap changes `H` by `±2^j3^k`; hence the gcd is 1, `D = 1`, and `2^n − 3^s = 1` with `n ≥ 3` is impossible modulo 8. `t3.py` checked all 862 primitive nonconstant cyclically balanced words with `n ≤ 16`: `gcd(H,|D|) = 1` and `gcd(s,n) = 1` in every case, and the rotation identity on 2000 random words.
     - Computation relied on: `experiments/mechanical_denominator.js` (exists; re-ran; identical to `mechanical_denominator_results.json`; 105,388 rotations, 103,423 swaps).
     - Lean: `ColoredCarry.RotationGap.rotation_identity` (`lean/ColoredCarry/RotationGap.lean:11`) is a ring identity `B((ac+Bd)−(Ad+bc)) = (B−A)(ac+Bd) − (Bb−Aa)c` in arbitrary integers; with `U` a single letter it specialises to `2H' = 3^bH + bD`, but Lean does not connect it to carries of words, and the gcd statement is not formalized. The note says neither proof nor tests are in Lean.
     - Status: **Paper-only**.
  8. **Executed checks.** 91,724 inputs, 428,400 arc checks, 1965 clock pairs, 450 balanced words through `n = 12`.
     - Kind: computational result. Check: both scripts re-run; outputs match the stored JSON files.
     - Status: **Verified** as finite computations only.
- **Manuscript versus note:** no disagreement found. The counts at lines 3700–3705 equal the note's.
- **Verdict for the note:** correct as written and unconditional. The balanced-word exclusion concerns one special class of parity words; the phase law holds equally for the rational counterfamily, as the note itself stresses. No Gap or False item.

## Near-mechanical-denominators.md (86 lines)

- **What the note is:** proof note with a computation log. Subject: a lower bound for the reduced denominator of the rational periodic point of a primitive parity word, in terms of the longest self-agreement at a lag, and its consequence for words close to a mechanical (balanced) word.
- **Cited by:** manuscript line 3800 ("See `Near-mechanical-denominators.md` for proof audit, prior art and reproduction. The new proof is not kernel-verified and does not address scalar divergence."), after the near-mechanical theorem and the counts at lines 3791–3797.
- **Claims:**
  1. **Carries are distinct and bounded.** Hypotheses: `w` primitive binary word of length `n` with `0 < s < n` ones, `D = 2^n − 3^s > 0`, `H_i` the carry of the rotation starting at `i`, `G = gcd(H_0,D)`, `B` the cyclic discrepancy width `(max_j(nS_j − sj) − min_j(nS_j − sj))/n`, `b = ⌈B⌉`. Conclusion: `gcd(H_i,D) = G` for all `i`; the `H_i` are positive and pairwise distinct; `0 < H_i ≤ A := s·2^n·3^{b−1}`.
     - Kind: proved in the note.
     - Proof check: followed every step. `2H_{i+1} = 3^{w_i}H_i + w_iD` and `gcd(D,6) = 1` give the constant gcd; the parity of `H_i` is `w_i`, so equal carries would propagate and make the word periodic; each monomial `2^j3^{s−1−S_j} ≤ 3^{B−1}2^j(3^s)^{1−j/n} ≤ 3^{B−1}2^n` because `3^s < 2^n`. `t3.py` checked the cap `H_i ≤ A` and `b ≤ 1+r/2` on all primitive positive-clock words with `n ≤ 13`.
     - Lean: the rotation identity is the single-letter case of `ColoredCarry.RotationGap.rotation_identity` (`lean/ColoredCarry/RotationGap.lean:11`, a ring identity not tied to words); the distinctness and the cap are not formalized.
     - Status: **Paper-only**.
  2. **Agreement bound (1).** Same hypotheses, `Q = D/G`, `δ = D/2^n`; a nonzero cyclic lag `d < n` and a run of `ℓ` equal comparisons `w_{i+t} = w_{i+d+t}` containing `k` common ones. Conclusion: `G·2^ℓ ≤ |H_{i+d} − H_i| < A`, `G·3^k ≤ |H_{i+d+ℓ} − H_{i+ℓ}| < A`, and `Q > (δ/s)2^ℓ3^{1−b}`.
     - Kind: proved in the note.
     - Proof check: followed; `2^ℓ(H_{i+d+ℓ} − H_{i+ℓ}) = 3^k(H_{i+d} − H_i)` because the additive terms depend only on the common bits; `G` is odd and prime to 3 and divides every carry, and the differences are nonzero by claim 1.
     - Computation relied on: `experiments/near_mechanical_denominator.js` (exists; re-ran in under 10 s; identical to `near_mechanical_denominator_results.json`; 86,194 agreement runs).
     - Lean: none found.
     - Status: **Paper-only**.
  3. **Mechanical reference bounds (2), (3).** Hypotheses: as above, any mechanical reference `v_j = ⌊((j+1)s+h)/n⌋ − ⌊(js+h)/n⌋` with integer `0 ≤ h < n`, `r = Hamming(w,v)`. Conclusion: `b ≤ 1 + r/2`; `log₂Q > n/(2r+2) − 1 − log₂(s/δ) − (b−1)log₂3` (with `2r` in place of `2r+2` when `gcd(s,n) > 1`); hence a primitive positive integer cycle (`Q = 1`) needs `n < (2r+2)[1 + log₂(s/δ) + (b−1)log₂3]`.
     - Kind: proved in the note.
     - Proof check: followed every step: the reference has deviation width below one; the lag `d` with `sd ≡ 1 (mod n)` shifts the intercept by one and changes two adjacent positions, so the self-mismatch count is `1 ≤ M ≤ 2r+2`; `M(ℓ+1) ≥ n`; apply claim 2. Numeric test: `t3.py` evaluated (2) on 161,967 (word, intercept) cases with `n ≤ 13`; minimum slack 2.5, no violation.
     - Lean: none found.
     - Status: **Paper-only**.
  4. **Asymptotic consequences.** For unbounded `n`: with `r` fixed, `Q` grows exponentially; in a family of integral cycles with bounded `b`, `r = Ω(n/log n)`; without that assumption `r = Ω(√n)`; a family with `(r+1)(log n + b) = o(n)` eventually has `Q > 1`.
     - Kind: proved in the note from an external theorem (Baker–Wüstholz 1993, giving `n log 2 − s log 3 ≥ c·n^{−C}` and hence `log₂(s/δ) = O(log n)`).
     - Proof check: the deductions from (3) are correct. No constants are computed, so no finite word is excluded by these statements; the note says this. External theorem not checked.
     - Status: **Conditional** (Baker–Wüstholz).
  5. **Partial cancellation example.** `w = 011000` (`n = 6, s = 2`): `D = 55`, `H = 10`, `G = 5`, `Q = 11`, Hamming distance 2 from the mechanical word `001001`; so `G = 1` cannot be asserted for all near-mechanical words.
     - Kind: computational result. Check: recomputed by hand and in `t3.py`; correct.
     - Status: **Verified** as a finite computation.
  6. **Executed checks.** 13,641 primitive positive-clock words (2,606 noncoprime clocks), 264,361 rotation checks, 2,635 words excluded by the exact inequality.
     - Kind: computational result. Check: re-ran; matches the stored JSON.
     - Status: **Verified** as a finite computation only.
- **Manuscript versus note:** no disagreement found; the counts at lines 3791–3797 are the note's, and the manuscript repeats that the checks do not verify the external logarithmic estimate.
- **Verdict for the note:** the exact inequalities are correct and unconditional; the asymptotic statements are conditional on Baker–Wüstholz and carry no explicit constants. Nothing forces a hypothetical cycle to be near a mechanical word. No Gap or False item.

## Open-mechanical-packing.md (40 lines)

- **What the note is:** proof note with a computation log. Subject: on an actual (open) trajectory, many low visits together with closeness of the parity word to a mechanical word force two low states to share a long parity prefix, which bounds the number of low visits.
- **Cited by:** manuscript line 3900 ("The proof and exact experiments are recorded in `research/Open-mechanical-packing.md`. In particular the observed word `110001` from seed 3 refutes dropping the open boundary charge. The new proof is not kernel verified and neither scalar conjecture follows."). The same paragraph states the packing theorem's consequences and the prefix-height bound.
- **Claims:**
  1. **Packing theorem.** Hypotheses: `x_0,…,x_{n−1}` distinct positive integer states on one path of the shortened map, `w` its `n` parity bits; `v` any rotation of the upper mechanical word of length `n` with `s` ones, `0 < s < n` (`s` need not be the odd count of `w`); `r = Hamming(w,v)`; integer `H`, `V = #{i : x_i ≤ H} ≥ 4`; `k = ⌈2n/V⌉ − 1`; `L = ⌈log₂H⌉`. Conclusion: `V² ≤ 2n(2r+2k+2)L`.
     - Kind: proved in the note.
     - Proof check: followed every step. (a) `k+1` translations whose phases `s·t mod n` are at most `k` exist (sorted residues `g⌊j/g⌋ ≤ j`), and for a difference `d` of two of them the reference self-mismatch is `R_d ≤ 2k` (two boundary strips, also for `gcd(s,n) > 1`). (b) Cauchy–Schwarz on the `k+1` translates of the low set gives a nonzero lag with `B = |A ∩ (A−d)| ≥ ((k+1)V²/n − V)/k ≥ V²/(2n)`; I re-derived the last step from `(k+1)V ≥ 2n`, and `1 ≤ k < n` holds because `4 ≤ V ≤ n`. (c) `M_d ≤ 2r + 2k`; with `ℓ = ⌊(B−1)/(M_d+2)⌋`, at most `ℓM_d + 2ℓ < B` starts are spoiled by a mismatch or by the end of the linear word, so two distinct low states agree on `ℓ` actual parity bits and `2^ℓ ≤ |x_i − x_j| < H`, giving `ℓ ≤ L−1` and `B ≤ (M_d+2)L`. Numeric test: `t4.py` checked the inequality on 39,771 (segment, reference, height) cases; no violation.
     - Computation relied on: `experiments/mechanical_open.py` (exists; re-ran in under 10 s; identical to `mechanical_open_results.json`).
     - Lean: none found (searched `mechanical`, `Hamming`, `packing`; `CriticalDimension` mechanical words and `VisitPacking.shift_packing` are different statements).
     - Status: **Paper-only**.
  2. **Low-visit fraction.** With `ρ = V/n`: `ρ ≤ max(√(8(r+1)L/n), (16L/n)^{1/3})` for `V ≥ 4`; hence a positive fraction of states of height `≤ n^A` forces `r = Ω(n/log n)` for every such reference, and `r = o(n/log n)` forces the fraction of visits below `n^A` to tend to zero.
     - Kind: proved in the note. Proof check: re-derived from claim 1 with `k ≤ 2/ρ`; correct.
     - Status: **Paper-only**.
  3. **Prefix-height bound.** For a subcritical reference (`3^s ≤ 2^n`) with `b_i` the excess of the actual over the reference prefix count: `x_i² ≤ 9x_0²·3^{2max(0,b_i)}(n+1)`; with fixed seed, `r = o(√n)` is impossible for such references.
     - Kind: proved in the note. Proof check: `(1+1/(3x))² ≤ 1+1/x` for `x ≥ 1`, distinctness gives `Π(1+1/x_j) ≤ n+1`, and the reference prefix count is at most `is/n + 1`; correct. The note says the `√n` scale is weaker than existing Sturmian results and claims no novelty.
     - Status: **Paper-only**.
  4. **Boundary counterexample.** Seed 3 (`3,5,8,4,2,1`, word `110001`): at `i = 5`, `j = 0` the circular words agree for two bits but `x_0 − x_5 = 2` is not divisible by 4, so the `2ℓ` boundary reservation cannot be dropped.
     - Kind: computational result. Check: verified by hand.
     - Status: **Verified** as a finite computation.
  5. **Executed checks.** 1496 instances, 89,825 states, 198,930 shift pairs, 5,559 lag certificates, 106,125 divisibility checks, 87,346 prefix-height checks, 2,359 with `ℓ ≥ 1`, 572 noncoprime clocks.
     - Kind: computational result. Check: re-ran; matches the stored JSON.
     - Status: **Verified** as a finite computation only.
- **Manuscript versus note:** no disagreement found. The manuscript paragraph repeats the consequences, the prefix bound and the seed-3 example, and states that novelty is unestablished.
- **Verdict for the note:** correct as written and unconditional; it is a tradeoff between low visits and distance to a mechanical word, and proves nothing about whether a trajectory is near such a word. No Gap or False item.

## Mechanical-factor-budgets.md (105 lines)

- **What the note is:** proof note with a computation log. Subject: because a mechanical word has at most `ℓ+1` factors of length `ℓ` while distinct low states have distinct length-`ℓ` parity factors, low visits must pay Hamming distance to every mechanical reference; applied to hypothetical cycles this gives a linear displacement bound and an asymptotic relative gap below the classical mechanical extremum.
- **Cited by:** manuscript line 4020 ("The calculations and limitations are in `research/Mechanical-factor-budgets.md`"), after the factor-budget inequality, the bound `liminf m/s ≥ 1/257` (line 3954), the weighted identity for `F/D` (3966–3984) and the display `limsup L/(F/D) ≤ 1 − (3^{1/141}−1)/3 ≈ 0.99739266` (4013–4016), followed by the script counts (4020–4023).
- **Claims:**
  1. **Factor budget (1).** Hypotheses: `x_0,…,x_{n−1}` distinct positive integer states of the shortened map with parity bits `w`; `v` any length-`n` factor of a mechanical word (any slope in `[0,1]`, any intercept); `r = d_H(w,v)`; integer `H ≥ 2`, `V = #{i : x_i ≤ H}`, `ℓ = ⌈log₂H⌉ ≤ n`; integer `0 ≤ e ≤ ℓ`; `P_ℓ(e) = (ℓ+1)Σ_{k≤e}C(ℓ,k)`. Conclusion: `(e+1)[V − ℓ + 1 − P_ℓ(e)] ≤ ℓ·r`.
     - Kind: proved in the note.
     - Proof check: followed every step: eligible low starts have pairwise different length-`ℓ` factors (difference below `H ≤ 2^ℓ`); a mechanical word has at most `ℓ+1` factors of length `ℓ` (phase cells); words within distance `e` of a reference factor number at most `P_ℓ(e)`; every other eligible start contains at least `e+1` mismatch positions and each mismatch lies in at most `ℓ` windows. Numeric test: `t4.py` checked the inequality on 24,824 cases and the complexity bound on sampled mechanical words; no violation.
     - Computation relied on: `experiments/mechanical_factor_budget.py` (exists; re-ran in under 10 s; identical to `mechanical_factor_budget_results.json`).
     - Lean: none found (searched `mechanical`, `factor`, `Hamming`, `complexity`).
     - Status: **Paper-only**.
  2. **Linear Hamming distance (2).** If `V ≥ cn` and `H ≤ n^A` with `c, A > 0` fixed and `n → ∞`, then for fixed `0 < p ≤ 1/2` with `A·H_2(p) < 1`: `r ≥ pV − o(n)`, so `liminf r/n ≥ pc`, for every mechanical reference.
     - Kind: proved in the note (asymptotic). Proof check: follows from claim 1 with `e = ⌊pℓ⌋`; correct.
     - Status: **Paper-only**.
  3. **Cyclic anchor budget (3).** Hypotheses: `w` primitive word of length `n` with `s` ones, `D = 2^n − 3^s > 0`, `Q = D/gcd(H_i,D)`, `δ = D/2^n`; `w` rotated to a minimum of the centered prefix sum; `v` the upper mechanical word; `j_k ≤ t_k = ⌊kn/s⌋` the indexed odd positions, `m = #{k : j_k < t_k}`; `ℓ = bitlength(⌊sQ/δ⌋)`. Conclusion: `(e+1)[s − m − P_ℓ(e)] ≤ ℓ·r ≤ 2ℓm`.
     - Kind: proved in the note, using three facts quoted from `Mechanical-extremum-stability.md` (not in this batch): `j_k ≤ t_k`, `r ≤ 2m`, and the cap `H_i ≤ s·2^n` at unmoved indexed positions.
     - Proof check: I re-derived the three quoted facts from the definitions in that note (they are short: prefix domination gives `j_k ≤ t_k`; matched indexed ones are shared ones; at an anchor the centered deviation is in `[0,s/n)`, so every prefix count of that rotation exceeds `sj/n − 1` and each carry monomial is below `2^n`). With `y_i = H_i/G ≤ sQ/δ < 2^ℓ` distinct and `2y_{i+1} = 3^{w_i}y_i + Qw_i`, the anchors have distinct cyclic length-`ℓ` factors, and the charging of claim 1 applies (a mismatch position lies in at most `ℓ` cyclic windows even when `ℓ > n`).
     - Computation relied on: same script (49,143 anchors, 103,175 cyclic budget tests; reproduced).
     - Lean: none found.
     - Status: **Paper-only**.
  4. **Displacement bound (4).** For any unbounded family of primitive positive integer cycles: `liminf m/s ≥ 1/257`; more generally, with `s/n` bounded below, `m = o(n)` forces `Q` to grow faster than every polynomial in `n`.
     - Kind: proved in the note from an external published inequality (Lagarias 2009, Lemma 2.2(i), based on Rhin: `|log_3 2 − p/q| ≥ 1/(1200 q^{14.3})`).
     - Proof check: re-derived: `C ≥ (ln 3/1200)n^{−13.3}`, `δ ≥ min(C/2,1/2)`, `ℓ ≤ 14.3 log₂n + O(1)` for `Q = 1`; `p = 1/128`, `H_2(p) < 8.5p`, `14.3·8.5/128 = 0.9496 < 1`, so `P_ℓ(e) = o(n)`; `s ≥ n/2`; then (3) gives `m ≥ ps/(2+p) − o(n)`. Correct. **Wording:** line 47 of the note calls this "an unconditional LINEAR indexed-displacement lower bound". It has no hypothesis on the cycle, but it depends on the cited irrationality measure, which neither the note nor I verified. The note's header does say "one standard irrationality-measure input", and the manuscript (line 3946) says "The published irrationality measure".
     - Status: **Conditional** (Lagarias 2009 Lemma 2.2(i) / Rhin). Asymptotic, no explicit cutoff.
  5. **Weighted identity and limit (5).** `F/D = W_f/[3(e^τ−1)]` with `τ = C/s`, `W_f` the average of `2^{−{kn/s}}` with weights `e^{kτ}`; as `s → ∞`, `τ → 0`: `W_f → 1/(2 ln 2)`; on an unbounded family of distinct primitive positive integer cycles `(C/n)(F/D) → 1/(6 ln 3)`.
     - Kind: proved in the note. The extremum `F/D` itself is cited as classical (Halbeisen–Hungerbühler 1997).
     - Proof check: re-derived the identity from `2^{n/s} = 3e^τ`; the weighted discrepancy bound `d_q + q·w_{s−1}/W` follows from Abel summation over suffixes; `(1−e^{−τ})/(1−e^{−C}) ≤ τ + 1/s` (checked analytically and numerically in `t4.py`); the limit uses `τ ≤ 1/(3L) → 0`. No external estimate is used here.
     - Computation relied on: same script (500 weighted discrepancy checks, 445 nonvacuous; reproduced).
     - Status: **Paper-only**.
  6. **High-visit density (6).** On such a family, with `h = #{i : x_i > 3L}/n`: `liminf h ≥ 1/141`.
     - Kind: proved in the note from Shell-excursion-packing (claim 2 there) and the same external irrationality measure (`L ≤ 400n^{14.3}/ln 3`).
     - Proof check: re-derived `H_2(1/140) + 1/140 < 9.75/140` and `14.3·9.75/140 = 0.9959 < 1`; capacity `o(n)`; ratio `p_s/(1+p_s) = 1/141`. Correct but with very little room (0.9959).
     - Status: **Conditional** (Lagarias 2009 / Rhin).
  7. **Relative deficit (7).** On such a family: `limsup L/(F/D) ≤ 1 − (3^{1/141}−1)/3 ≈ 0.9973927`.
     - Kind: proved in the note from claims 5, 6 and the phase law of Phase-reciprocal-budget.
     - Proof check: re-derived the quantile bound `∫_{1−h}^1 3^{−u}du − (2/3)D_n = (3^h−1)/(3 ln 3) − (2/3)D_n` and `LC/n ≤ 1/(6 ln 3) − (3^h−1)/(18 ln 3) + (5/18)D_n`; the constant evaluates to `0.9973927`. Correct. It is an asymptotic gap below a rational extremum; the note states it is not a period exclusion and gives no finite cutoff.
     - Status: **Conditional** (through claim 6).
  8. **Executed checks.** 13,674 words, 103,175 cyclic tests, 13,782 open cases, 41,966 open budget checks, 500 weighted checks.
     - Kind: computational result. Check: re-ran; matches the stored JSON.
     - Status: **Verified** as a finite computation only.
- **Manuscript versus note:** the mathematics agrees (1/257, 1/141, 0.99739266 and all counts). One wording difference: the note calls claim 4 "unconditional", while the manuscript presents it as a consequence of "the published irrationality measure"; the manuscript's wording is the accurate one.
- **Verdict for the note:** the arguments are correct; claims 4, 6 and 7 depend on a published irrationality measure and are asymptotic. The word "unconditional" on line 47 should be read as "without an extra hypothesis on the cycle". No Gap or False item.

## Edit-factor-packing.md (90 lines)

- **What the note is:** proof note with a computation log. Subject: the factor-budget argument with a wider reference model (concatenations of mechanical words, compared to the parity word by insertions, deletions and substitutions), a joint treatment of several congruence observations by the generalized Chinese remainder theorem, and a consequence for hypothetical cycles.
- **Cited by:** manuscript line 4327 ("The new arguments are paper proofs, not Lean-verified; see `research/Edit-factor-packing.md`"), after the edit-capacity inequality, the joint CRT budget, the cycle consequence (line 4325: `V(KL)/n ≤ 1024E/n + o(1)`, limsup bound with constant 3072) and the counts of `experiments/edit_factor_budget.js`.
- **Claims:**
  1. **Language count (1).** `B_ℓ(e)` = set of `ℓ`-bit words obtainable from at most `e+1` mechanical pieces (any slopes, intercepts, lengths) by edits, with boundaries plus edits `≤ e`. Conclusion: `|B_ℓ(e)| ≤ P_ℓ(e) = (2e+1)[Σ_{j≤e}C(ℓ+e,j)]·4^{e+1}⌈1+(ℓ+e)/(e+1)⌉^{3(e+1)}·[Σ_{j≤e}C(2ℓ+e,j)2^j]`.
     - Kind: proved in the note, using the classical bound "at most `4(k+1)³` mechanical words of length `k` over all slopes and intercepts" (cited to the finite Sturmian count of Lipatov and Mignosi; a coarse derivation is sketched).
     - Proof check: followed. Reference lengths `ℓ−e,…,ℓ+e`; at most `e` boundaries; product of cubic bounds `≤ 4^t(1+k/t)^{3t}` by AM–GM, increasing in `t`; edit scripts counted by Vandermonde. The cubic bound is consistent with the exact count: the known formula `1+Σ_{i≤k}(k−i+1)φ(i)` gives 136 at `k = 10`, which is the number the script reports. The count overcounts heavily, which is harmless.
     - Computation relied on: `experiments/edit_factor_budget.js` (exists; re-ran in under 10 s; identical to `edit_factor_budget_results.json`; 136 words at length 10).
     - Lean: none found (no occurrence of `edit`, `Sturmian`, `mechanical` language counts; `SuccessorCapacity.lean` says explicitly that CRT estimates are not formalized).
     - Status: **Paper-only**.
  2. **Edit capacity (2).** Hypotheses: `n` distinct positive integer inputs of `T_Q` (fixed positive odd `Q`) with parity word `w`; any alignment of `w` to a concatenation of mechanical words, with `E` = insertions + deletions + substitutions + piece boundaries; integer `H ≥ 2`, `V = #{i : x_i ≤ H}`, `ℓ = ⌈log₂H⌉ ≤ n`, `0 ≤ e`. Conclusion: `(e+1)(V − ℓ + 1 − P_ℓ(e)) ≤ ℓE`; hence, if `V ≥ cn` and `H ≤ n^A`, `liminf E/n ≥ pc` for any `p` with `A·f(p) < 1`, where `f(p) = (1+p)H_2(p/(1+p)) + (2+p)H_2(p/(2+p)) + 3p + 3p log₂(2+(1+p)/p)`.
     - Kind: proved in the note.
     - Proof check: followed: assigning each alignment column to the next produced bit gives window costs `c_i` with `Σc_i ≤ ℓE`; a window of cost `c_i` lies in `B_ℓ(c_i)`; low starts have distinct factors. I re-derived the exponent `f(p)` from the three factors of (1).
     - Status: **Paper-only**.
  3. **Joint congruence budget (3).** For a factor `f` of length `ℓ` and observations `x_u ≡ x_v (mod m_j)` (odd moduli), the admissible start residues modulo `M = lcm(m_j)` number `b(f)` (zero if inconsistent, otherwise `M/lcm(d_j)`), computed by the generalized CRT; if `H ≤ M·2^ℓ` then `(e+1)(V_R − Σ_{f∈B_ℓ(e)} b(f)) ≤ ℓE`, where `V_R` counts eligible low starts satisfying the joint observation.
     - Kind: proved in the note.
     - Proof check: re-derived `A·a + B ≡ 0 (mod m)` with `A = 2^u3^{S_v} − 2^v3^{S_u}`, `B = Q(2^uC_v − 2^vC_u)`; a pair (factor, residue mod `M`) determines a low start because differences are divisible by `M·2^ℓ`. Correct.
     - Computation relied on: same script (2,520 joint CRT systems checked against direct enumeration; reproduced).
     - Status: **Paper-only**.
  4. **Marginals do not multiply.** `f = 000`, modulus 5, conditions `x_2 ≡ x_0` and `x_3 ≡ x_0`: each alone means `x_0 ≡ 0 (mod 5)`, so the joint fraction is `1/5`, not `1/25`; `40,20,10,5` is an example.
     - Kind: computational result. Check: verified by hand.
     - Status: **Verified** as a finite computation.
  5. **Cycle inequality (4).** For a primitive positive integer cycle with period `n`, `s` odd steps, minimum `L`, upper mechanical carry `F`, `D = 2^n − 3^s`, and any integer `K ≥ 1`: `L/(F/D) ≤ 2LO/s ≤ 3LR/(2s) ≤ 3[V(KL)/n + 1/K]`.
     - Kind: proved in the note.
     - Proof check: re-derived `F/D ≥ 1/[6(e^τ−1)]` (each indexed term is at least `3^{s−1}e^{kτ}/2`), `e^τ − 1 ≤ O/(3s)` (AM–GM on the correction product), `4O ≤ 3R`, `LR ≤ V(KL) + n/K`, `s ≥ n/2`. Correct and free of external estimates.
     - Status: **Paper-only**.
  6. **Cycle corollary.** For any unbounded family of primitive positive integer cycles: `limsup L/(F/D) ≤ 3072·limsup E/n`.
     - Kind: proved in the note from an external published inequality (Lagarias 2009, Lemma 2.2(i), based on Rhin).
     - Proof check: `KL ≤ n^{15}` eventually; with `p = 1/1024` I computed `f(p) ≈ 56.9p < 62p` and `15·62/1024 = 0.908 < 1`, so `P_ℓ(e) = o(n)` and `V(KL) ≤ 1024E + o(n)`; then claim 5 and `K → ∞`. Correct. Asymptotic; no finite cutoff.
     - Status: **Conditional** (Lagarias 2009 / Rhin).
  7. **Executed checks.** 136 words at length 10, 2,520 CRT systems (206 above and 733 below the product of marginals), 160 lifted prefixes, 1,496 small-seed cases, 4,488 budget inequalities of which none had `V_R` above the exact language capacity, the phase-slip example with Hamming distance 65.
     - Kind: computational result. Check: re-ran; matches the stored JSON. The note states plainly that all 4,488 tested budgets are vacuous, so the experiment checks the coding and not the strength of the bound.
     - Status: **Verified** as a finite computation only.
- **Manuscript versus note:** no disagreement found. The manuscript repeats that none of the 4488 tested budgets exceeded capacity.
- **Verdict for the note:** correct as written; the cycle corollary is conditional on a published irrationality measure and asymptotic. Nothing forces a small edit budget on any orbit or cycle. No Gap or False item.

## Arithmetic-tensor-observations.md (66 lines)

- **What the note is:** mixture: a short proof note about three injective observations of low states, a statement of what an external preprint ("Arithmetic tensor geometry", 11 December 2026) would give for the resulting tensor, and a finite spacing bound that is formalized in Lean. It also lists what is missing for any application.
- **Cited by:** manuscript line 4533 ("See `research/Arithmetic-tensor-observations.md` for the finite blind-position spacing bound, exact tests, and further discussion. The arithmetic tensor theorem is an external preprint result and this application is not independently kernel verified."), after the manuscript's own statement of the observation tensor and the conditional wire-cost inequality (lines ~4497–4532).
- **Claims:**
  1. **Two injective observations.** Hypotheses: distinct positive integer inputs `x_0,…,x_{n−1}` of the shortened map; a set `I` of `V` indices with `x_i ≤ H` (integer `H ≥ 2`); future window length `ℓ = ⌈log₂H⌉`, past window length `d`, both inside the segment; every chosen past window has at least `s = ⌈log_3H⌉` odd steps. Conclusion: the future parity word `u_i` and the past parity word `v_i` are each injective on `I`.
     - Kind: proved in the note.
     - Proof check: followed: equal future words give `2^ℓ | x_i − x_j`; equal past words give `2^d(x_i − x_j) = 3^S(x_{i−d} − x_{j−d})` with `S ≥ s`, so `3^s | x_i − x_j`; and `|x_i − x_j| < H ≤ min(2^ℓ,3^s)`.
     - Computation relied on: `experiments/tensor_observations.py` (exists; re-ran in under 10 s; stdout matches the note: 4,300 paths, 81,890 instances, 1,259,165 rows, 1,254,028 fibers, largest diagonal 83, 400,201 gap bounds).
     - Lean: none found for the injectivity of `u` and `v` as stated (the dyadic half is the standard parity code).
     - Status: **Paper-only**.
  2. **Blind-fiber bound.** For `m ≥ 5` coprime to 6 and a fixed residue trace `w = (x_i,…,x_{i+ℓ}) mod m` with `b(w)` positions where `m | 2x_j+1`: at most `2^{b(w)}` selected indices share the trace; hence at least `⌈V/2^B⌉` distinct traces if `b(w) ≤ B` throughout.
     - Kind: proved in the note.
     - Proof check: followed; a residue pair fixes the parity bit unless `m | 2x_j+1`, and the parity word of length `ℓ` fixes a state `≤ H ≤ 2^ℓ`.
     - Lean: `ColoredCarry.TraceRecovery.fiber_card` (`lean/ColoredCarry/TraceRecovery.lean:72`): for odd `m`, any finite set of integers `x` with `0 < x ≤ m·2^d` whose orbits agree with that of `z` modulo `m` at all times `i ≤ d` has at most `2^{#{i<d : m | 2·O z i + 1}}` elements. The Lean box `x ≤ m·2^d` contains the note's box `x ≤ H ≤ 2^ℓ`, and `m` only needs to be odd, so the Lean hypotheses are weaker and the conclusion is the same. The single-step fact is `ColoredCarry.PrimeCuts.hidden` (`PrimeCuts.lean:25`). I read the Lean source but did not compile it.
     - Status: **Verified** (by the cited Lean theorem, on the reading of the source; compilation not re-run by me).
  3. **Restriction to a diagonal.** With `M` the number of distinct traces among the selected indices, coordinate maps on the three factors restrict `𝒯_I = Σ_{i∈I} e_{u_i}⊗e_{v_i}⊗e_{w_i}` to `D_M = Σ_{j≤M} e_j⊗e_j⊗e_j`.
     - Kind: proved in the note. Proof check: correct, because `u` is injective on `I`, so keeping the `u`-labels of one chosen index per trace removes every other index.
     - Status: **Paper-only**.
  4. **Spectral value and two-error bound.** Every compatible planar spectral functional has value `(3/2)log₂M` on `D_M`; if `D_M = Z + G + L` with `Z ∈ 2^{−b}ℤ^{M×M×M}` a sum of `K` restrictions of wire products of cost at most `W`, `G ∈ 2^qℤ^{M×M×M}`, `α = log₂(1+3‖L‖_F/√M)`, `β = b/(b+q)`, `γ = α+β < 1`, then `W ≥ (3/2)log₂M − (3γ log₂M + (3/2)log₂3)/(1−γ) − (3/2)log₂K`.
     - Kind: asserted as a consequence of an external preprint theorem; no proof in the note.
     - Proof check: not checkable here. The preprint is dated one week before this audit, is not refereed, and I did not have it; I could only confirm that the note and the manuscript quote the same inequality. The note itself says it does not establish the preprint's theorems.
     - Lean: none found (no occurrence of `tensor`, `spectral`, `subrank`).
     - Status: **Conditional** (external unrefereed preprint; statement not verified against the source).
  5. **Finite spacing bound.** With `z_j = 2x_j+1`: if `m | z_i`, `m | z_{i+t}` and `z_{i+1},…,z_{i+t} ≥ F > 0`, then `2mF ≤ t·2^t·z_{i+t}`.
     - Kind: proved in the note and formalized.
     - Proof check: followed: `2z_{j+1} = 3^{a_j}z_j + 1`, so `2^tz_{i+t} = 3^Sz_i + C` with `m | C`, `C > 0`, and each carry term divided by `2^tz_{i+t}` is at most `1/(2z_{i+j})`.
     - Lean: `ColoredCarry.ShellCrossing.common_gap` (`lean/ColoredCarry/ShellCrossing.lean:79`): `(hd : 0 < d) (hL : 0 ≤ L) (hf : ∀ i, 0 < i → i ≤ d → L ≤ Z (O x i)) (h0 : m ∣ Z x) (h1 : m ∣ Z (O x d)) : 2*m*L ≤ d*2^d*Z (O x d)`, for arbitrary integers `m, x, L`. Same statement with slightly weaker hypotheses (`L ≥ 0`). The "integral shell rule" mentioned in the note is `ShellCrossing.crosses_iff` (line 18). Source read, not compiled by me.
     - Status: **Verified**.
  6. **Blind-position count.** In a length-`ℓ` window with `z_max/z_min ≤ R`, if `g = log₂m − log₂(ℓR/2) > 0` then blind positions are at least `g` steps apart and `b(w) ≤ 1 + ⌊(ℓ−1)/g⌋`; a common shell `[h,3h)` gives `R < 3`; with `U` upward shell crossings one may take `R ≤ 3^{1+U}` for the terminal gap relative to the minimum.
     - Kind: proved in the note from claim 5 (the last sentence is a sketch).
     - Proof check: the deduction from claim 5 is correct. The `3^{1+U}` statement is only sketched; it holds because one step multiplies the state by less than 2, so each upward crossing raises the shell index by one.
     - Lean: the deduction is not formalized (`ShellCrossing.ambiguous_spacing`, line 91, is a related consequence for "ambiguous" inputs, not this count).
     - Status: **Partial** (the underlying inequality is in Lean; the counting consequence is paper-only).
  7. **Executed checks.** Counts as in claim 1.
     - Kind: computational result. Check: re-ran; matches.
     - Status: **Verified** as a finite computation only.
- **Manuscript versus note:** no mathematical disagreement. Notation differs (the manuscript writes `E` for the Euclidean error that the note calls `L`). Both state that the external theorem is not independently established and that no low-cost representation, hence no contradiction, is available.
- **Verdict for the note:** the elementary parts are correct and two of them are backed by Lean theorems; the tensor-functional statements are quotations of an unrefereed external preprint and must be treated as conditional. The note proves no bound on any orbit. No Gap or False item.

## Weighted-shell-excursions.md (205 lines)

- **What the note is:** proof note with a small rational-arithmetic certificate. Subject: an asymptotic upper bound for the minimum of a hypothetical primitive positive integer cycle relative to the classical mechanical extremum `F/D`, obtained by counting short parity windows weighted by their excursions above the first ternary shell.
- **Cited by:** manuscript lines 4538–4542: "The separate note `research/Weighted-shell-excursions.md` proves an asymptotic restriction on the minimum in hypothetical primitive positive integer cycles using the published 2018 Bondareva–Luchin–Salikhov linear form estimate and a weighted parity-word count. Neither scalar problem is resolved." The manuscript does not restate the bound or its constant.
- **Claims:**
  1. **Main result.** Hypotheses: a family of primitive positive integer cycles with periods `n → ∞`, minimum `L`, `s` odd inputs, `D = 2^n − 3^s`, `F = Σ_{k<s} 3^{s−1−k}2^{⌊kn/s⌋}`. Conclusion: `limsup L/(F/D) ≤ 1 − 97 ln 3/3000 < 0.9645`.
     - Kind: proved in the note from an external estimate (claim 2) and claims 3–7.
     - Proof check: I followed every internal step (claims 3–7 below) and found no error. The result is asymptotic: no period cutoff, no excluded cycle, as the note says.
     - Computation relied on: `experiments/cycle_weight.py` (exists; re-ran in under 10 s; prints "run counts passed for 2050 cases" and the three certified rows, identical to the note's table).
     - Lean: none found for the result.
     - Status: **Conditional** (on claim 2; see there). If the external estimate of claim 2 is not available in the form quoted, only the weaker row of claim 8 remains.
  2. **Clock size from a published linear form.** The note quotes Bondareva, Luchin and Salikhov, Chebyshevskii Sb. 19:1 (2018), 15–25, Theorem 1, as `|h_1 ln 2 + h_2 ln 3 + h| > H^{−4.116201}` for integers with `H = max(|h_1|,|h_2|)` sufficiently large, applies it to `(n,−s,0)`, and concludes `L < n^{5.116201}/3` eventually, so `limsup log L/log n ≤ A = 5.116201`.
     - Kind: external theorem, quoted.
     - Proof check: the deduction `C = n ln 2 − s ln 3 ≤ s/(3L)` plus the quoted bound gives the stated exponent. **I could not verify the quotation.** The two hosts carrying the paper (mathnet.ru and geodesic.mathdoc.fr) are not reachable from this session, and web search only confirmed that the paper exists and that its headline result is the irrationality measure `μ(ln 3) ≤ 5.116201`. The note explicitly says that it uses the paper's three-term "linear form theorem" and that "their scalar corollary about the irrationality measure of ln 3 alone would be insufficient"; that distinction is correct mathematically (an irrationality measure of `ln 3` alone says nothing about `n ln 2 − s ln 3`), and the exponents are consistent (`5.116201 = 1 + 4.116201`), but whether Theorem 1 of the paper really is a statement about `1, ln 2, ln 3` remains unchecked by me. The threshold "sufficiently large `H`" is not made explicit, which is harmless for an asymptotic statement. The manuscript has no bibliography entry for this paper.
     - Status: **Conditional** (external, citation not verified).
  3. **Limit (1).** `(C/n)(F/D) → 1/(6 ln 3)` along the family.
     - Kind: proved in the note. Proof check: the identity for `F/D` is the one checked under Mechanical-factor-budgets; the Fourier bound in the note is a valid (slightly weaker than necessary) estimate, since the normalized coefficient equals `(e^τ−1)/|e^{τ+2πi dn/s}−1|`. Uses only `L → ∞`.
     - Status: **Paper-only**.
  4. **Shell rule (2).** With `h_i = ⌊log_3(x_i/L)⌋`, `θ_i = {log_3(x_i/L)}`, `m_i = 1_{θ_i<p}`, `p = log_3 2`: `h_{i+1} − h_i = a_i − m_i`.
     - Kind: proved in the note. Proof check: re-derived from integrality (`x_i < 2L3^{h}` odd gives `(3x_i+1)/2 < L3^{h+1}`); `t5.py` checked 199,490 random integer cases with no violation.
     - Lean: `ColoredCarry.ShellCrossing.crosses_iff` (`lean/ColoredCarry/ShellCrossing.lean:18`) proves, for integers `h ≤ x < 3h`, that the step leaves `[h,3h)` exactly when the parity of `x` differs from the indicator of `x < 2h`. This is the rule for one shell with an integer lower edge; the signed form with the shell index is not stated in Lean.
     - Status: **Partial**.
  5. **Loss inequality (3).** With `c_i = 3^{1−θ_i}`, `W = Σ_i c_i 1_{h_i>0}`, `J = #{i : h_i ≥ 2}`: `L/(F/D) ≤ 1 − (ln 3/(3n))(W + J/3) + o(1)`.
     - Kind: proved in the note. Proof check: re-derived: `LR/n ≤ 2/(3 ln 3) − (2/(9n))(W + J/3) + o(1)` from the per-shell losses `2c_i/9` and `8c_i/27`, the uniform phase limit, `C ≤ R/4`, and claim 3.
     - Status: **Paper-only**.
  6. **Weighted window count (4), (5).** With `ℓ = ⌈log₂(9L)⌉`, window weight `W_i = Σ_{j<ℓ} c_{i+j}1_{h_{i+j}>0}` and `0 < z < 1/2`: `Σ_{i : h_i ≤ 1} z^{W_i} ≤ 2^{ℓ(P(z)+o(1))}`, where `P(z) = (1/(ln 2·ln 3))∫_2^3 ln(1+B_z(u)) du/u` and `B_z(u) = z^u + (1+4z/(1−2z))z^{3u}` on `(2,9/4)`, `z^u + z^{5u/3} + (2z/(1−2z))z^{19u/9}` on `(9/4,3)`.
     - Kind: proved in the note (asymptotic; the `o(ℓ)` terms are argued, not quantified).
     - Proof check: followed. Starts in `[L,9L)` have distinct length-`ℓ` words. I re-derived the entry data: at an ordinary run start `u ∈ (2,3)`, next cost `2u/3`, threshold bits `(1,0,1)` with third cost `4u/3` for `u < 9/4` and `(1,1,0)` with third cost `4u/9` for `u > 9/4`; the run counts `1,0,1` and `1,1,0` at lengths 1–3 and the bounds `2^{k−2}`, `2^{k−3}` for `k ≥ 4`; the sums giving `B_z(u)`; the entry measure `du/(u ln 3)`. `t5.py` enumerated all runs through length 10 for both prefixes and confirmed the table. The treatment of exceptional positions, end fragments and codes at total cost `2^{o(ℓ)}` is argued in words; I found it sound, with every high position costing at least `z` because `c_i > 1`.
     - Computation relied on: `cycle_weight.py` checks the run table for 2,050 prefix/extension combinations through length 12 and bounds the integral by rational arithmetic.
     - Status: **Paper-only**.
  7. **Charging (6).** If `0 < r ≤ 1/3` and `A[P(z) + r log₂(1/z)] < 1`, then `W + J/3 ≥ rn − o(n)`, hence `limsup L/(F/D) ≤ 1 − r ln 3/3`.
     - Kind: proved in the note. Proof check: re-derived (Markov-type count of starts with `W_i ≤ rℓ`, cyclic sum `Σ_i W_i = ℓW`, and `r ≤ 1/3` to absorb `J`).
     - Status: **Paper-only**.
  8. **Certified constants.** `A = 5.116201, z = 0.35, r = 0.097`: `P(z) ≤ 0.047942440`, left side of (6) `≤ 0.996922654`, bound `0.964478203`. `A = 14.3` (Lagarias 2009, Lemma 2.2(i)), `z = 0.22, r = 0.025`: `P ≤ 0.014464226`, `0.987770215`, bound `0.990844898`. `A = 3` ("conditional" illustration): `0.928590202`.
     - Kind: computational result plus, for the second row, a second external input.
     - Check: re-ran the certificate; all nine numbers match. My floating-point evaluation in `t5.py` gave `P(0.35) = 0.047855`, `P(0.22) = 0.014436`, `P(0.40) = 0.074047`, each below the certified upper bound, and I recomputed the products `0.99692` and `0.98777` and the constants `1 − 97 ln 3/3000 = 0.964478`, `1 − 0.025 ln 3/3 = 0.990845`. The first row has little room (`0.9969 < 1`); the largest admissible `r` for `A = 5.116201` is about `0.0975`.
     - Status: **Verified** as a finite computation; the second row is **Conditional** on Lagarias 2009 / Rhin and gives `limsup L/(F/D) ≤ 0.990844898`; the third row is an illustration under an unproved hypothesis (`limsup log L/log n ≤ 3`) and is labelled as such in the note.
- **Manuscript versus note:** the manuscript's one-sentence attribution matches the note. The only issue is the unverified external citation, which the manuscript calls "the published 2018 Bondareva–Luchin–Salikhov linear form estimate" without a bibliography entry.
- **Verdict for the note:** the counting argument is correct as far as I could check, and the constants reproduce. The headline constant `0.9645` depends on a 2018 theorem whose statement I could not read; until that is confirmed, the safely supported value is the Lagarias-based `0.9908`. No Gap or False item; one unverified external citation.

## Tensor-normal-form.md (143 lines)

- **What the note is:** proof note with a computation log, partly resting on an external preprint. Subject: when two of the three observation labels identify every selected input, the observation tensor is determined up to relabelling by the trace-fiber sizes; the note computes its "spectral" value (from the external preprint), gives matching constructions, a stability bound, asymptotic rates, and an explicit count of eligible inputs. Its own conclusion is negative: this tensor carries no arithmetic information beyond the multiplicities.
- **Cited by:** manuscript line 4563 ("See `research/Tensor-normal-form.md` for exact and smoothed cost formulas"), after the manuscript's statement (lines 4544–4562) that `H(T) = log₂V + ½H_{2/3}((r_w/V)_w)` and that an arbitrary lookup table with the same multiplicities gives the same tensor up to relabelling.
- **Claims:**
  1. **Normal form.** If the labels at two sites are injective on the `V` selected inputs and `r_w` inputs have trace `w` (`M` nonempty fibers), then after separate coordinate relabelling `T = ⊕_w (D_{AB}(r_w) ⊗ e_w)`, and the multiset `{r_w}` is recovered from the support.
     - Kind: proved in the note. Proof check: immediate and correct.
     - Lean: none found (no occurrence of `tensor`, `flattening`, `subrank`, `Behrend`).
     - Status: **Paper-only**.
  2. **Spectral value.** Every compatible planar spectral functional of the external preprint has value `H(T) = (3/2)log₂ Σ_w r_w^{2/3} = log₂V + ½H_{2/3}(p)` on `T`, and the minimum aggregate cost `𝒞 = (3/2)log₂Σ_j 2^{2W_j/3}` over representations equals `H(T)`.
     - Kind: asserted from the external preprint (additivity on block sums, multiplicativity on products, value `log₂ r` on a wire, monotonicity).
     - Proof check: given those properties, the computation is correct; the properties themselves come from the unrefereed preprint, which I could not check.
     - Status: **Conditional** (external preprint).
  3. **Elementary bounds.** If `r_w ≤ 2^B` for all `w`: `max{log₂V, (3/2)log₂M, (3/2)log₂V − B/2} ≤ (3/2)log₂Σ_w r_w^{2/3} ≤ log₂V + ½log₂M`; example sizes `(1,1,1,5)` and `(2,2,2,2)` share `V`, `M` and the cut ranks but give `(3/2)log₂(3+5^{2/3})` and `4`.
     - Kind: proved in the note. Proof check: re-derived all four inequalities (subadditivity of `x^{2/3}`, `r_w ≥ 1`, `r_w^{2/3} ≥ 2^{−B/3}r_w`, Jensen) and the example. These are inequalities about the number `Σ r_w^{2/3}` and need no external input.
     - Status: **Paper-only**.
  4. **Single-product lower bound.** A single triangle wire product representing `T` has total cost `W ≥ log₂V + ½log₂M`.
     - Kind: proved in the note. Proof check: the three flattening ranks are `V, V, M`; summing the three cut bounds gives the claim. Elementary.
     - Status: **Paper-only**.
  5. **Matching constructions.** A diagonal `D_{ABC}(R)` is a coordinate restriction of a triangle of wires of total cost `(3/2)log₂R + O(√log 2R)` (via a set without three-term progressions, Behrend 1946); with chunks of size `⌈V/M⌉`, `T` is a restriction of one triangle product of cost `log₂V + ½log₂M + O(√log 2M)`.
     - Kind: proved in the note. Proof check: followed: the three site conditions force `y−x = z−y = (z−x)/2 ∈ S_0`, each site recovers `(x,s)`; the number of chunks is at most `2M`. Behrend's theorem is classical and was not re-proved by me beyond reading the sketch.
     - Computation relied on: `experiments/tensor_normal_form.py` (exists; re-ran in under 10 s; stdout matches the note: 7,337 partitions, 6,057 trims, 3,256 diagonal entries, 584 types, 55,154 eligibility bounds of which 3,414 positive, 504,380 rows).
     - Status: **Paper-only**.
  6. **Finite stability bound.** If `T = Z + G + L` with `Z ∈ 2^{−b}ℤ`, `G ∈ 2^qℤ` entrywise, `‖L‖_F ≤ ε√V`, `τ > ε`, `δ = (ε/τ)²`, `S_δ` the least `Σ_{w∈U} r_w^{2/3}` over sets `U` of fibers of mass at least `(1−δ)V`, `J = 1+⌊log₂ max r_w⌋`, `γ = log₂(1+3τ) + b/(b+q) < 1/3`, then `𝒞 ≥ ((1−3γ)/(1−γ))((3/2)log₂S_δ − 1 − (3/2)log₂J) − 3log₂3/(2(1−γ))`.
     - Kind: proved in the note from the external two-error theorem.
     - Proof check: the trimming and bucketing steps are correct (at most `δV` rows discarded, a bucket with `kt^{2/3} ≥ S_δ/(2^{2/3}J)`, restricted error at most `τ√(kt)`), and the algebra from the quoted inequality `(1−γ)(h − 𝒫(Z')) ≤ 2γh + (3/2)log₂3` is right. It is consistent with the special case quoted in Arithmetic-tensor-observations. The quoted inequality is external.
     - Status: **Conditional** (external preprint).
  7. **Asymptotic rates.** For tensor powers of a fixed `T` with vanishing relative errors, the optimal aggregate and single-product rates per copy are `max_{D(u‖p)≤η}{(3/2)H_1(u) + R(u)}` and `log₂V + ½max_{D(u‖p)≤η}H_1(u)`; both equal `log₂V + ½H_1(p)` at `η = 0`; integral modular errors alone do not lower the exact bounds.
     - Kind: proved in the note (method of types) with the external inequality for the lower bounds.
     - Proof check: I followed the type counting and the upper constructions; I did not verify the lower bounds beyond their reduction to the external inequality. The note says powers are copies of one array and assert nothing about independence along an orbit.
     - Status: **Conditional** (external preprint).
  8. **Eligible inputs.** If `V_0` of `n` distinct positive inputs are `≤ H` (`H ≥ 2`), `ℓ = ⌈log₂H⌉`, `s = ⌈log_3H⌉`, `a = ℓ+2s`, then for any past length `d ≥ a` at least `V_0 − d − ℓ − a⌈n/(d+1)⌉` low inputs have both full windows and at least `s` past odd steps; the loss can be replaced by `min{n−V_0, a⌊(n−V_0)/(d−a+1)⌋}` if smaller.
     - Kind: proved in the note. Proof check: re-derived: a low input at distance `j ∈ [a,d]` after the first low input of its chunk satisfies `1 ≤ x_i ≤ H·2^{2S−j}`, forcing `S ≥ s`. The refinement by charging high runs is correct.
     - Status: **Paper-only**.
  9. **Blind positions.** For `m` coprime to 6, a length-`ℓ` trace has at most `1 + ℓ/log_3 m` blind positions, because `2^jz_{i+j} = 3^Sz_i + C_j` with `0 < C_j ≤ 3^j − 2^j` and two blind positions force `m | C_j`; hence `r_w ≤ 2^B`.
     - Kind: proved in the note.
     - Lean: the carry statement is `ColoredCarry.PrimeCuts.affine` (`lean/ColoredCarry/PrimeCuts.lean:43`): `∃ a c, 2^t·gap q (scalarOrbit q x t) = a·gap q x + q·c ∧ 0 ≤ c ∧ (0 < t → 0 < c) ∧ c + 2^t ≤ 3^t` for odd `q`. The counting consequence is not formalized.
     - Status: **Partial**.
  10. **Cost for low inputs.** If `V_0 ≥ cn` and `H ≤ n^A`, the selected inputs give a tensor whose single-product cost is `(3/2+o(1))log₂n` for any modulus `m → ∞` coprime to 6; the same is asserted for the aggregate cost and for approximations with vanishing relative error.
     - Kind: the single-product statement follows from claims 4, 5, 8, 9 (elementary); the aggregate and approximate statements use claims 2 and 6.
     - Status: **Paper-only** for the single-product cost; **Conditional** (external preprint) for the aggregate and approximate versions.
- **Manuscript versus note:** no disagreement; the manuscript's formula for `H(T)` and its remark that multiplicities alone suffice are the note's claims 1–2.
- **Verdict for the note:** the elementary parts are correct; everything phrased in terms of "spectral functionals" or the two-error bound is conditional on an unrefereed external preprint. The note's own conclusion is that this construction yields no contradiction and no arithmetic information. No Gap or False item.

## Coarse-CRT.md (108 lines)

- **What the note is:** proof note with a computation log. Subject: a three-label tensor in which each label is a residue modulo one of three pairwise coprime moduli (so labels may repeat but any two identify the input), a reduction of its support to pieces with a fixed integer sum, a lower bound for induced diagonals, an entropy upper bound for the asymptotic subrank, and one worked example on the path from 7.
- **Cited by:** manuscript line 4564 ("and `research/Coarse-CRT.md` for a construction using three shorter residue labels"). The manuscript attributes nothing more specific to the note and states none of its results.
- **Claims:**
  1. **Pairwise injectivity.** Hypotheses: pairwise coprime `A,B,C ≥ 2`, `P = ABC`, `D = max(A,B,C)`, `I ⊂ [1,H]` a set of `V` distinct positive integers with `H ≤ P/D`. Conclusion: any two of the three residues determine `x ∈ I`; two different support triples share at most one coordinate.
     - Kind: proved in the note. Proof check: CRT; differences are smaller than each pair product. Correct.
     - Lean: none found (no occurrence of `subrank`, `tensor`, `induced`; `SuccessorCapacity.lean` states that CRT estimates are not formalized).
     - Status: **Paper-only**.
  2. **Fixed-sum cells.** After the injective relabelling `i_m = (x−1)(P/m)^{−1} mod m`, `U_m = ⌊D·i_m/m⌋`, the three labels satisfy `U+V'+W ∈ {Dt−1, Dt}` for an integer `t`; partitioning each alphabet by `(⌊4u/D⌋, u mod 2)` gives at most `512` products of cells, on each of which every support triple has the same integer sum; one product keeps at least `V/512` triples.
     - Kind: proved in the note. Proof check: re-derived: `Σ i_m/m = t + (x−1)/P`, `0 ≤ D(x−1)/P < 1`, at most two fractional parts are lost, sums within a product of cells vary by less than `3D/4 ≤ D−1`, and parity separates `Dt−1` from `Dt`.
     - Computation relied on: `experiments/coarse_crt.py` (exists; re-ran in under 10 s; stdout matches the note: 102,998 rows, 2,277 occupied cells, 8,600 hash trials with 31 survivors and 19 isolated).
     - Status: **Paper-only**.
  3. **Induced diagonal.** With `Δ` the largest number of selected triples at one label, `T_E` contains an induced diagonal (induced matching) of size at least `(V/Δ)·2^{−c√log₂(2Δ)}` for an absolute `c > 0`.
     - Kind: proved in the note (random hashing with a progression-free set; Behrend's construction is cited).
     - Proof check: followed every step: hashes `a = λU+α`, `b = λV'+β`, `c' = λ(h−W)+α+β` satisfy `a+b = c'`; survival forces a three-term progression `s_A + s_B = 2s_C` in `S ⊂ [0,Q/3)`, hence equal centers; survival probability `|S|/(64Q²)` independent of `λ`; a neighbour survives with probability at most `1/(4Q)`; at most `3(Δ−1)` neighbours, so isolation has conditional probability at least `5/8` with `Q = max(8,2Δ)`; isolated survivors form an induced set. No absolute constant is computed. The 8,600 discrete trials in the script exercise the construction only (31 survivors), as the note says.
     - Status: **Paper-only**.
  4. **Entropy bounds for powers.** With `μ(F) = max_π min_j H_1(π_j)` and `Q_N(F)` the subrank of `T_F^{⊗N}`: `lim N^{−1}log₂Q_N(F) ≤ μ(F)` for every finite support, with equality for tight supports (attributed to Strassen; Christandl–Vrana–Zuiddam), and `μ(E) − log₂K ≤ lim ≤ μ(E)` for the coarse CRT support with `K ≤ 512`; a cover of the support by label sets `U_A,U_B,U_C` with `δ = (1/3)Σ|U_j|/d_j < 1/3` gives `μ(F) ≤ (1/3)Σ log₂d_j − D_bin(1/3‖δ)`.
     - Kind: proved in the note (the tight case is also a cited theorem).
     - Proof check: the slice-count upper bound (a diagonal of size `R` needs at least `R` slices; each joint type is a sum of at most `2^{N min_j H_1(π_j)}` slices) is the standard argument and I followed it. I followed the lower-bound reductions (type classes, vector hashing, `H_1(π_j|J) ≥ H_1(π_j) − H_1(J)`) but did not re-derive every asymptotic estimate; they rest on claim 3 in its vector form. The cover bound follows from the log-sum inequality as stated. Powers are copies of one array; no time independence is asserted.
     - Status: **Paper-only** (external theorem cited for the tight case; the note also gives a direct argument).
  5. **Spectral consequence.** An induced diagonal of size `R` gives spectral value at least `(3/2)log₂R` and makes the two-error bound applicable.
     - Kind: asserted from the external arithmetic tensor preprint.
     - Status: **Conditional** (external unrefereed preprint, not checked).
  6. **Example on the path from 7.** With `A = 8, B = 9, C = 7, H = 56` and the selections `I = (7,11,20,4,2)`, `J = (11,17,20,10,2)` from the prefix `7,11,17,26,13,20,10,5,8,4,2,1`: both have the same sorted multiplicities at all three sites; `I` has subrank 3 (induced diagonal from `7,4,2`); `J` has subrank 2 (every row has `B`-label 2 or `C`-label 3, and `11,17` give an induced diagonal), and `μ(E_J) < log₂3`.
     - Kind: computational result with a short proof.
     - Check: recomputed all residues by hand: `I` gives triples `(7,7,0),(3,2,4),(4,2,6),(4,4,4),(2,2,2)` and `J` gives `(3,2,4),(1,8,3),(4,2,6),(2,1,3),(2,2,2)`; multiplicities, the two induced diagonals and the two-slice cover are as stated; `h_2(3/8)+5/8 ≈ 1.579` and `h_2(3/8)+(3/8)log₂3 ≈ 1.549` are both below `log₂3 ≈ 1.585`.
     - Status: **Verified** as a finite computation.
- **Manuscript versus note:** no disagreement; the manuscript only points to the note for the construction.
- **Verdict for the note:** correct as far as checked; the combinatorial results are unconditional, the link to "spectral values" is conditional on the external preprint, and the note claims no restriction on cycles or long trajectories. No Gap or False item.

## Sharp-trace-exponent.md (114 lines)

- **What the note is:** proof note. Subject: two positive starts `x,y ≤ H` whose residues modulo `m` agree along `ℓ = ⌈log₂H⌉` steps but whose outputs differ force `m = O(H^θ)`, `θ = log_6 3 ≈ 0.6131`, with bounds by the number of parity disagreements; the multi-disagreement cases use the Subspace Theorem.
- **Cited by:** manuscript line 4670 ("See `research/Sharp-trace-exponent.md` for simultaneous prime bounds"), at the end of the subsection containing the theorem labelled `thm:sharp_trace`, its proof (line 4615 cites Evertse's Theorem 4) and the sharpness construction (lines 4652–4664), and the example `559, 427` modulo 11 (line 4669). The manuscript attributes to the note only the simultaneous prime bounds (the note's section 5); the theorem itself is proved in the manuscript and repeated in the note.
- **Claims:**
  1. **First disagreement.** Hypotheses: `H ≥ 2`, `ℓ = ⌈log₂H⌉`, positive `x,y ≤ H`, integer `m ≥ 5` coprime to 6, equal traces `(T^jx mod m)_{0≤j≤ℓ} = (T^jy mod m)_{0≤j≤ℓ}`, different outputs `T^ℓx ≠ T^ℓy`. Conclusion: there is a first parity disagreement `t < ℓ`, `m·2^t | x−y`, `2^t < H/m`, and at every disagreement `m | 2x_i+1` and `m | 2y_i+1`.
     - Kind: proved in the note.
     - Proof check: followed; correct.
     - Lean: `ColoredCarry.TraceRecovery.first_conflict` (`lean/ColoredCarry/TraceRecovery.lean:36`): for odd `m`, `0 < x,y ≤ m·2^d`, traces equal modulo `m` at all `i ≤ d`, `x ≠ y`: there is `k < d` with equal parities before `k`, different parities at `k`, `x−y = m·2^k·t` with `t` odd, and `m | 2·O x k + 1`, `m | 2·O y k + 1`. The Lean box `m·2^d` contains the note's box and `m` only needs to be odd; the Lean theorem assumes `x ≠ y` instead of different outputs (weaker). The statement at later disagreements is `PrimeCuts.hidden` (`PrimeCuts.lean:25`). Source read, not compiled by me.
     - Status: **Verified** (for this step only).
  2. **One disagreement.** Same hypotheses with exactly one parity disagreement among the `ℓ` steps. Conclusion: `m·2^ℓ < 3^{t+1}(H+1) ≤ 3(H+1)(H/m)^{1/p}`, `p = log_3 2`, hence `m = O(H^{1/(1+p)})` with an explicit constant.
     - Kind: proved in the note.
     - Proof check: re-derived: `m·2^{ℓ−t−1}` divides the nonzero difference at time `t+1`, which is below `(3/2)^{t+1}(H+1)`; with `2^t < H/m` and `2^ℓ ≥ H` this gives `m^{1+1/p} < 3(1+1/H)H^{1/p}`.
     - Lean: the first-conflict step only (claim 1); the exponent bound is not formalized.
     - Status: **Partial**.
  3. **Two disagreements.** Same hypotheses with exactly two disagreements: `m = O_ε(H^{1/(3p)+ε})` for every fixed `ε > 0` (`1/(3p) ≈ 0.5283`).
     - Kind: proved in the note from an external theorem (Schlickewei's Subspace Theorem in the form of Evertse 1984, Theorem 4).
     - Proof check: re-derived every identity. With `a = (2x_t+1)/m`, `c = (2y_t+1)/m`, `A = 3^s`, block carry `C` (independent of the first bit, odd, divisible by `m`, `C ≤ 3^d − 2^d`, `C < 2^{d−s+1}3^s`), `R = C/m`, `(U,V) = (Aa,Ac)`: `F = 3U+R` and `G = V+R` have 2-adic valuation exactly `d`; `2^{d+b+1}` divides `3F−G` or `3G−F`; `3^{s_0} | a−c`; `a,c ≪ 3^{s_0}H/(m2^t)`. The three lists of forms are independent (determinants 1, −1, and −3 or 9). The product of nine local absolute values is `≪ (H²/m³)(3/4)^{t+d}2^{−b}`, which is `≪ H^{1/p}/m³` when `t+d+b = ℓ`. The exceptional line `F:G = L:M` is removed by a second application with `P = 3a−c = (L−M)F/(AL)`, `Q = Lc−3Ma = (M−L)R/A` (I re-derived both identities and the determinants `3(L−M)` and `−2`), product `≪ H/(m²2^{t+s})`, and `v_2(P/Q) = d → ∞`. I found no error. The constant is ineffective. The note records that a sign error in the identity for `Q` was found by its tests and corrected; the corrected form is the one I verified.
     - Computation relied on: `experiments/trace_subspace.py` (exists; re-ran in under 10 s; stdout gives the trace `(9,3,5,8,7,9,3,7,0,6,4)`, outputs 3590 and 917, and 4,563 pairs with at least two disagreements including 565 with `b = 1`, as in the note). The script checks coordinates and valuations, not the Subspace Theorem step.
     - Lean: none found for this bound (`AgreementBudget.lean` and `ThreeWindows.lean` state in their headers that the Subspace Theorem applications are paper arguments).
     - Status: **Conditional** (Subspace Theorem; ineffective).
  4. **Three or more disagreements.** `m = O_ε(H^{2/(2+3p)+ε})` (`≈ 0.5138`).
     - Kind: as claim 3. Proof check: the extra input is `d, b > log_3 m` (from `m | C ≤ 3^d − 2^d`), giving product `≪ H²/m^{2+3p}`; re-derived.
     - Status: **Conditional** (Subspace Theorem; ineffective).
  5. **Theorem.** `m = O(H^θ)` with `θ = 1/(1+p) = log_6 3`, and for infinitely many `H` there are pairs with `m ≍ H^θ`.
     - Kind: upper bound from claims 2–4; the lower bound is attributed to section 5 of `Trace-injectivity.md` (not in this batch) and is also written out in the manuscript at lines 4652–4664.
     - Proof check: the upper bound follows because both multi-disagreement exponents are below `θ`. For the lower bound I ran the manuscript's construction for `t = 2,…,39` (`t6.py`): in every case one parity disagreement, full trace agreement, distinct outputs, `m` coprime to 6 and `m/H^θ ∈ [0.09, 0.31]`. The example `559, 427` modulo 11 at `H = 1024` was recomputed and is correct. The lower bound is for composite moduli and independent starts on a subsequence of heights, as the note says.
     - Status: **Conditional** (the upper bound needs the Subspace Theorem for the multi-disagreement cases; the constant is absolute but ineffective). The lower-bound construction is elementary and numerically confirmed on a finite range.
  6. **Simultaneous prime bound.** For fixed `α > 1/(3p)` and `H` large, among `V` starts `≤ H` with pairwise distinct synchronized outputs, every trace fiber modulo `m ≥ H^α` has size at most two, and `Σ_{q prime, q ≥ H^α}(V − M_q) ≤ ½V log₂V`, where `M_q` is the number of distinct traces modulo `q`.
     - Kind: proved in the note from claims 3–4 and the edge bound for induced subgraphs of the hypercube.
     - Proof check: followed: only one-disagreement collisions survive for large `H`; three binary words cannot be pairwise at distance one; a pair collides for at most one prime because two such primes would have product above `H` dividing `x−y`; the hypercube edge bound is classical.
     - Status: **Conditional** (Subspace Theorem; "sufficiently large `H`" is ineffective).
  7. **Longer traces.** For fixed `α > 0` and `m ≥ H^α`, `⌈5 log₂(H+1)⌉` steps force full recovery of starts with pairwise distinct synchronized outputs for large `H`.
     - Kind: asserted with a proof sketch that quotes "the mismatch theorem" of `Agreement-budget.md` (not in this batch).
     - Proof check: not checked beyond the arithmetic `5(1−log₂(3/2)) > 2`; the quoted theorem is outside this batch and, according to the header of `AgreementBudget.lean`, also uses the Subspace Theorem on paper.
     - Status: **Conditional** (depends on a result not audited here).
- **Manuscript versus note:** no disagreement found; the manuscript's theorem, table of exponents, example and the remark that the construction gives no prime-only sharpness agree with the note.
- **Verdict for the note:** the algebra is correct; the one-disagreement bound is elementary, and everything about two or more disagreements is conditional on the Subspace Theorem and ineffective. No Gap or False item.

## Sparse-sampled-traces.md (134 lines)

- **What the note is:** proof note with a small computation log. Subject: two height-capped trajectories that agree modulo `m` at `N+1` sample times spaced `k ≈ κ log₂H` apart must have merged; the proof ends with Evertse's inequality for sums of `S`-integers.
- **Cited by:** manuscript line 4671 ("and `research/Sparse-sampled-traces.md` for a bounded number of samples under additional path hypotheses"). The manuscript states neither the theorem nor its constants; it attributes to the note a bounded-sample statement with extra hypotheses, which is accurate.
- **Claims:**
  1. **Theorem.** Hypotheses: fixed `0 < α < 1`; `p = log_3 2`, `c = 1−p`; integer `m` with `H^α ≤ m < H` (composite and even moduli allowed); either (case 1) `α > c/(1+c) ≈ 0.2696` and all states `≤ H`, or (case 2) all states in `[H^{1−δ}, H]` for a fixed `0 ≤ δ < α`. Conclusion: there are `κ > 0` and an integer `N` depending only on the exponents such that, for all sufficiently large `H`, with `k = ⌊κ log₂H⌋`, any two positive integer trajectories `x, y` capped as specified at times `0,…,Nk` and satisfying `x_{jk} ≡ y_{jk} (mod m)` for `0 ≤ j ≤ N` have `x_{Nk} = y_{Nk}`.
     - Kind: proved in the note from an external theorem (Evertse 1984, Theorem 2, inequality (14), over `ℚ` with places `∞, 2, 3`).
     - Proof check: I followed every step and found no error.
       - Section 1: at a mismatching block the two affine block maps have different slopes (equal slopes would give `m | W−W'` with `|W−W'| < 3^k < m`, hence equal affine data and equal words), giving `(b,a)` with `1 ≤ b < 3^k`, `|a| < 3^k`, `m | bx_i+a`, `m | by_i+a`; any `⌈d/k⌉` consecutive blocks contain a mismatch, also for even `m` (the differences are `2^lw` and `3^sw` and `m | w`).
       - Section 2: the ratio bound `y ≤ 4^{gk}x`, the floor `x ≥ L = m4^{−gk}2^{−k}`, the recurrence `2^{t_j}b_jY_{j+1} = P_jb_{j+1}Y_j + r_j` with `m r_j = b_jb_{j+1}W_j + 2^{t_j}b_ja_{j+1} − P_jb_{j+1}a_j` (re-derived), and `|e_j| ≪ (t_j + M)/L`.
       - Section 3: `W_j/2^{t_j} ≤ 2·3^{c(s+k)}` and `P_j/2^{t_j} ≤ 3^{c(s+k)}` (re-derived the two geometric series), `3^s < H/m`, hence `|r_j|/2^{t_j} ≤ 4M^{2+c}(H/m)^c/m`; case 2 similarly; `Δ = α − c(1−α) > 0` is exactly `α > c/(1+c)`.
       - Section 4: a zero carry means the intersection point `u_j = −a_j/b_j` is transported exactly; the common output of two different block maps has even reduced denominator; each later step doubles the 2-part; three consecutive zeros would give a denominator `≥ 2^{1+2k} > 3^k`, contradiction. So at least `g/3` of the `r_j` are nonzero.
       - Section 5: I re-derived the telescoping identity `Σ_{j≤g} v_j = 2^T(U/b_g)Y_g` and `v_{j+1}/v_0 = e_jΠ_{h<j}(1+e_h)`; the product bound `(H/m)M^{g²+1}Π_{r_j≠0}|r_j|/2^{t_j}`; and the choice of `g`, then `κ`, then `ε`.
       The conclusion holds only for `H` beyond an ineffective threshold. I did not check the exact wording of Evertse's Theorem 2; the manuscript cites the same theorem at line 4099.
     - Computation relied on: `experiments/sparse_samples.py` (exists; re-ran in under 1 s; output: 141,664 intersections, 12,697 mismatch blocks, 500 chains, 521 nonzero carries, 1 zero carry, 1 negative quotient, longest chain 3 gaps, all as in the note). It checks the identities, not the Diophantine step.
     - Lean: none found (the only occurrence of "sample" in `lean/ColoredCarry` is a comment in `Transition.lean`); the note says it is not Lean-verified.
     - Status: **Conditional** (Evertse 1984 Theorem 2; ineffective onset).
  2. **Consequence for one orbit.** On a nonrepeating trajectory, or on the phases of a primitive cycle with maximum `H`, `N+1` sampled residues distinguish starting positions (under the same hypotheses).
     - Kind: corollary of claim 1. Proof check: correct, since distinct starting positions on such an orbit have distinct final states. The note states that this excludes no cycle and no escape, and that each sample may carry about `log H` bits.
     - Status: **Conditional**.
  3. **Merging example.** An odd `x` and `3x+1` merge after one step and are congruent modulo `2x+1`, so the conclusion "the paths merge" cannot be replaced by "the starts are equal".
     - Kind: computational remark. Check: `T(x) = T(3x+1) = (3x+1)/2`; correct.
     - Status: **Verified** as an elementary identity.
- **Manuscript versus note:** no disagreement; the manuscript's phrase "under additional path hypotheses" covers the height caps and the exponent condition.
- **Verdict for the note:** the reduction is correct as far as I could check; the theorem is conditional on Evertse's inequality and has an ineffective onset. No Gap or False item.

## Transition-witnesses.md (78 lines)

- **What the note is:** proof note built around explicit finite examples. Subject: for the modulus 5, two consecutive 16-step windows of one genuine trajectory (and one genuine/synthetic pair of 9-step walks) have the same one-index counts but different complex tensor rank and different behaviour of a norm-minimisation invariant `K(T) = inf ‖gT‖²` over `SL_2×SL_5×SL_5`. It states that this is a finite calculation with no long-time consequence.
- **Cited by:** manuscript line 4745 ("See `research/Transition-witnesses.md` for the exact determinant-one scaling capacities"), right after the theorem labelled `thm:neighbors` (lines 4709–4740), which states the window data and the ranks 6 and 5. The manuscript attributes to the note only the capacities `K`; ranks and determinants are proved in the manuscript as well.
- **Claims:**
  1. **Window data.** From `2954041617` the states at steps 16 and 32 are `295737722` and `29607167`; both windows go from residue 2 to residue 2 modulo 5, with bit words `1010010010001111` and `0100111010100101`, parity totals `(8,8)`, input and output counts `(3,4,4,3,2)`, even/odd counts `(2,2,0,2,2)/(1,2,4,1,0)` and `(1,1,4,1,1)/(2,3,0,2,1)`, flattening ranks `(2,5,5)`, squared norm 38, and `det(sA+tB) = −64s⁴t` and `−4s(s⁴−12t⁴)`.
     - Kind: computational result.
     - Check: recomputed everything independently in `t7.py` (orbit, bit words, counts, norms, flattening ranks over `ℚ`, determinants by full permutation expansion); all values agree. Also derived the two determinants by hand from the orbit structure of `r ↦ 3r+1` modulo 5 (a four-cycle `0,1,4,3` and the fixed point 2).
     - Computation relied on: `experiments/transition_pencils.py` (exists; re-ran in under 1 s; prints the same determinants, norm 38, capacities and "All exact transition checks passed").
     - Lean: none found for these finite facts (searched `pencil`, `det`, `rank`, `capacity`).
     - Status: **Verified** as a finite computation.
  2. **Tensor ranks.** Over `ℂ` the first window's tensor has rank 6 and the second has rank 5; the genuine 9-step walk from 58 has rank 6 and its synthetic rewiring rank 5.
     - Kind: proved in the note.
     - Proof check: followed every step. A nonzero determinant gives flattening rank 5, so rank `≥ 5`. Five distinct projective roots give a diagonalisable pencil and rank 5 (second window: roots of `s(s⁴−12t⁴)`; synthetic walk: roots of `s(s⁴−t⁴)`). A rank-5 decomposition of a regular `2×5×5` pencil forces simultaneous diagonalisation, so each root multiplicity equals the corank there; the first window and the genuine walk have a root of multiplicity four at `s = 0` where the odd slice has corank one, so rank `≥ 6`. Rank `≤ 6`: adding one entry at `(1,4,4)` gives `−64s⁴t+8t⁵`, and adding 2 at `(1,0,3)` gives `−(s+t)(s⁴−2t⁴)`, both with simple roots (recomputed in `t7.py`).
     - Status: **Paper-only** (finite, fully checked by hand and by script for the determinants).
  3. **Capacity zero.** For the two rank-6 tensors `K = 0`: diagonal one-parameter subgroups with the tabulated integer weights (each weight vector summing to zero) have strictly positive total weight on every occupied cell.
     - Kind: proved in the note by explicit weights.
     - Check: evaluated the weights on all occupied cells by hand and in `t7.py`: minimum total weight 1 in both examples, sums of each weight vector zero. Hence the orbit closure contains 0.
     - Status: **Verified** as a finite computation (the implication "positive weights ⇒ infimum 0" is elementary).
  4. **Positive capacities.** For the two rank-5 tensors `K = (√5·(40/3)²·Πa_i)^{2/5}/q` with `q⁴ = (25/9)Π_{i∈S}(a_i/b_i)`, giving `K ≈ 27.50679` (second window, `(Πa_i, q⁴) = (4, 25/108)`) and `K ≈ 8.48830` (synthetic walk, `(1, 25/9)`).
     - Kind: proved in the note.
     - Proof check: re-derived the scaling (bit factors `q^{∓1/2}`, output factors with ratios `√(5/3)·a_i/(q b_i)` whose product around the four-cycle is 1, row factors of product one exactly when `L⁵(3/40)²/√5 = q^{−5/2}Πa_i`), the resulting squared weights `3/40, 1/8, 1/5` with all three marginals uniform, and the minimality argument (uniform marginals persist under unitaries; any further determinant-one map acts as positive diagonal factors of product one; weighted AM–GM). Recomputed both numbers: `27.5067907` and `8.4882979`.
     - Status: **Paper-only**.
  5. **Concatenation.** Every finite concatenation of the two displayed 16-bit words occurs for some positive integer seed with the same window residues.
     - Kind: proved in the note (dyadic coding of parity words plus CRT for the residue 2 modulo 5). Proof check: standard and correct; the seed depends on the word, as the note says.
     - Status: **Paper-only**.
  6. **Control from 58.** The walk `58,29,44,22,11,17,26,13,20,10` has bits `010011010` and residues `3,4,4,2,1,2,1,3,0,0`; exchanging the residues at times 6 and 8 keeps the ordered bits, the endpoints and the per-parity input and output counts, gives determinants `−s⁴(s+t)` (genuine) and `s(s⁴−t⁴)` (synthetic), flattening ranks `(2,5,5)` and squared norm 9, and the synthetic walk violates the affine rule.
     - Kind: computational result. Check: recomputed in `t7.py`; all as stated (the synthetic walk is unlawful; both slices are partial permutations).
     - Status: **Verified** as a finite computation.
  7. **Length 16 is the first possible.** Among closed walks modulo 5 that obey the affine rule, visit all residues, and share input counts and parity totals, two different count tensors need length `n ≥ 11d+4 ≥ 15`; at `n = 15` the two tensors are equivalent under invertible local maps; so 16 is the first length at which inequivalent tensors of this kind occur.
     - Kind: proved in the note.
     - Proof check: re-derived the balance relations `a_1 = a_3 = a_4`, `b_0 = b_3`, `a_1+b_1 = a_2+b_2`, the form of the difference (`+d` on the four-cycle, `−4d` at the fixed class), the inequalities `a_0 ≥ d`, `w ≥ 4d`, `q ≥ 1`, `h ≥ d+1`, and the equivalence at 15 (after exchanging the bit labels both pencils are an identity plus one nilpotent Jordan block of size four, plus a one-dimensional block). Independent exhaustive check in `t7.py` over all `5·2^n` lawful closed walks for `n ≤ 16`: no pair of different tables below `n = 15`, exactly one pair at `n = 15`, namely `((1,2,0,2,2),(1,2,4,1,0))` and `((0,1,4,1,1),(2,3,0,2,1))`, which is the pair the argument predicts.
     - Status: **Paper-only** (the counting part is confirmed exhaustively by my script).
- **Manuscript versus note:** no disagreement. The manuscript's theorem repeats claims 1–2 and the concatenation remark, and cites the note for claim 4.
- **Verdict for the note:** all statements are finite and check out. They concern one modulus and two short windows; the note says they give no long-time bound. No Gap or False item.

## Transition-tensor.md (93 lines)

- **What the note is:** mixture of proof note and computation log. Subject: the tensor of transition counts `(parity, residue, next residue)` modulo `m`; the "alternating walk" relation between odd and even edges with a common output, the resulting determinant factorisation, how much freedom the one-index counts leave, explicit examples, the adjacent-swap relation, and a reformulation of the cycle question at the modulus `D = 2^n − 3^s`.
- **Cited by:** manuscript line 4747 ("and `research/Transition-tensor.md` for overlapping observations"). The manuscript's section starting at line 4674 itself states the alternating relations, the determinant formula and the count-freedom argument; it attributes to the note only the overlapping (two-step) observations.
- **Claims:**
  1. **Alternating relation.** For `m ≥ 5` coprime to 6: an odd transition from `r` and an even transition from `v` have a common output modulo `m` exactly when `v ≡ 3r+1`; one alternating pair multiplies `2r+1` by 3; a closed alternating walk of `j` pairs forces `m | (3^j−1)(2r+1)`; for prime `m` every nonconstant cycle has pair length divisible by `ord_m(3)`.
     - Kind: proved in the note and formalized.
     - Proof check: immediate.
     - Lean (`lean/ColoredCarry/Transition.lean`, source read, not compiled by me): `common_output` (line 18: `u` odd, `v` even, `m ∣ T u − T v ⟹ m ∣ 3u+1−v`), `edge_iff` (line 33: for odd `m`, `Edge m x y ↔ m ∣ 3x+1−y`, with `Edge` defined through arbitrary integer lifts), `gap_edge` (52), `walk` (57: `m ∣ 3^k·Z(x_0) − Z(x_k)`), `cycle` (71: `m ∣ (3^k−1)·Z(x_0)` for any integer `m`), `prime_cycle` (79), `blind_walk` (89), `nonconstant_cycle` (103: for prime `p`, a return that visits a second class forces `p ∣ 3^k−1`). These match the note's statements; the Lean hypotheses are weaker where they differ (`cycle` needs no coprimality). The count "one fixed point and `(m−1)/ord_m(3)` other cycles" is not in Lean.
     - Computation relied on: `experiments/transition_check.py` (exists; re-ran in under 1 s; "single edges 65536 swap edges 43861 full swaps 171", as in the note). My `t7.py` rechecked the single-step equivalence for all odd `m < 200` prime to 3.
     - Status: **Verified**.
  2. **Determinant factorisation.** With `E, O` the even and odd slices and columns indexed by `r/2`: up to sign, `det(sE+tO) = Π_U (s^{|U|}Π_{r∈U}e_r + (−1)^{|U|−1}t^{|U|}Π_{r∈U}o_r)` over the orbits `U` of `F(r) = 3r+1`.
     - Kind: proved in the note. Proof check: correct (block structure by orbits; a permutation term on a cycle uses all even or all odd edges). `t7.py` compared the formula with a full permutation expansion on 300 random count tables for `m = 5, 7`: no mismatch. The script reports 200 such expansions.
     - Lean: none found.
     - Status: **Paper-only**.
  3. **Freedom left by the counts.** For two lawful tables with the same input counts `I_r = e_r+o_r` and output counts `J_{r/2} = e_r+o_{F^{−1}(r)}`, the odd-count difference is a constant `d_U` on each orbit and the even-count difference is `−d_U`; conversely such changes are admissible iff `−min_U o ≤ d_U ≤ min_U e`, and preserving the odd total needs `Σ|U|d_U = 0`. If 3 is a primitive root modulo a prime `m`, changing the table with all three margins fixed needs at least `m−1` visits to the fixed class.
     - Kind: proved in the note. Proof check: re-derived; correct. The two windows of claim 5 have exactly four visits to the fixed class 2 modulo 5.
     - Status: **Paper-only**.
  4. **One score cannot separate them.** Any two lawful nonnegative tables with the same `I, J` have the same maximal complex rank among contractions `sE+tO`.
     - Kind: proved in the note. Proof check: on each changed orbit one table has a full even permutation and the other a full odd one; correct.
     - Status: **Paper-only**.
  5. **Genuine windows.** The data of Transition-witnesses claim 1; complex tensor ranks 6 and 5; over `𝔽_2`, with `R_N` the largest matrix rank after contracting the parity site of the `N`-th tensor power by any linear functional, `R_N = 2^N` for the first window and `4^N` for the second.
     - Kind: computational result plus short proofs (ranks proved in the companion note).
     - Check: `t7.py` recomputed the reductions modulo 2: the first window keeps only the odd entries `0→3` and `3→0` (two active rows, odd slice of rank 2), the second keeps four active rows matched by the even slice (rank 4). The upper bound by active rows and the lower bound by tensoring one slice are correct for every `N`.
     - Status: **Verified** as finite computations for the data; the statement for all `N` is **Paper-only** and elementary.
  6. **Control from 45.** For `45,68,34,17,26,13,20` (bits `100101`), fixing the bits, both endpoint residues and the per-parity input and output counts leaves exactly four residue lists among `5⁵`; only the original is lawful; the table of `R_1` (4, 5, 5, 4) and two-step flattening ranks `(3,5,5)`, `(3,5,4)`, `(3,4,4)`, `(3,4,5)`; determinants `s²t³` and `s³t²` for the first two rewirings; the last rewiring is a relabelling of the original at the one-step sites.
     - Kind: computational result.
     - Check: `t7.py` enumerated all `5⁵` lists and found exactly the four stated; `R_1`, the two-step ranks and the determinants agree; I exhibited the relabelling for the last list by hand.
     - Computation relied on: `experiments/transition_tensor.py` (exists; re-ran in 4 s; output lists the same four tables and ranks).
     - Status: **Verified** as a finite computation.
  7. **Contraction ranks of powers.** For the original 45-path tensor `R_N = Σ_{a+b+c=N} (N!/(a!b!c!))·2^{c+min(a,b)}` over `ℂ` (values 4, 18, 82, 378 for `N = 1..4`) and `lim R_N^{1/N} = 2+2√2`; for the first rewiring `R_N = 5^N`.
     - Kind: proved in the note; values also computed.
     - Proof check: the support splits into a 2-by-1 star, a 1-by-2 star and two single edges (verified), blocks of a power are `2^a × 2^b` with entries on distinct parity words, so generic coefficients give full rectangular rank; the upper and lower exponential rates follow as stated. `t7.py` evaluated the formula (4, 18, 82, 378, 1754) and computed the generic contraction rank of the actual tensor with a random functional modulo a large prime for `N = 1, 2, 3`: 4, 18, 82. The script reports 378 and 625 at `N = 4`.
     - Status: **Paper-only** (finite values confirmed).
  8. **Adjacent swaps.** For the two-bit words `01` and `10`: a shared output gives `3y ≡ 3x+1 (mod m)`; a closed alternating walk of `j` pairs forces `m | j`; with full support and `gcd(m,6) = 1` the alternating permutation is a single `m`-cycle. More generally, for `u01v` versus `u10v` with `|u| = i` and `h` ones in `u`, the relation is translation by `2^i3^{−(h+1)}`, and then input counts, output counts and word totals determine the two-slice table.
     - Kind: proved in the note; the two-bit case is formalized.
     - Lean (`Transition.lean`): `swap_output` (line 125), `swap_edge` (135), `swap_walk` (142: `m ∣ 3x_0 + k − 3x_k`), `swap_cycle` (156: `m ∣ k`, no primality or coprimality assumed), `no_short_swap_cycle` (166), `swap_edge_iff` (174, odd `m`), `swap_cycle_iff` (214: for `m` odd and not divisible by 3, a closed walk of `k` pairs from any class exists iff `m ∣ k`). These are the note's two-bit statements. The extension to `u01v`/`u10v` and the "counts determine the table" statement are paper proofs, as the note says.
     - Check: `t7.py` tested the general translation on 610,138 (modulus, words, residues) cases: no violation.
     - Status: **Verified** for the two-bit statements; **Paper-only** for the general word extension.
  9. **Cycle reformulation.** For `1 ≤ s`, `D = 2^n − 3^s > 0`: a connected balanced nonnegative integer flow on the two legal slices modulo `D` with mass `n` and odd mass `s` exists exactly when some positive integer cycle (possibly a repetition of a shorter one) has these clocks.
     - Kind: proved in the note; the word-level step is formalized.
     - Lean: `ColoredCarry.ResonantClosure.closed_iff_cycle` (`lean/ColoredCarry/ResonantClosure.lean:167`): for a word `w` of length `n` with at least one odd letter and `D w n > 0`, a closed labelled walk with word `w` modulo `D w n` exists iff some positive integer follows `w` for `n` steps and returns; also `closed_iff_dvd` (line 162) and `quotient_realizes` (line 132). Lean does not contain the passage from a flow to a closed walk (Euler circuit), so the flow statement itself is not formalized.
     - Check: the script reports 54,242 words with `s > 0, D > 0` through length 15, of which 14 close; `t8.py` found 54,240 with `D > 1` and 12 integral, plus the two words `10`, `01` with `D = 1`; consistent, and all 14 are rotations and repetitions of the trivial cycle. This is a reformulation of the cycle question, not a restriction on cycles; the note says so.
     - Status: **Partial**.
- **Manuscript versus note:** no disagreement. The manuscript says the alternating walks "are relations among transitions, not time iteration of the integer dynamics", as does the note.
- **Verdict for the note:** correct; the congruence statements are backed by Lean, the tensor statements are finite or elementary paper proofs, and section 6 restates the cycle problem without constraining it. No Gap or False item.

## Resonant-flow.md (70 lines)

- **What the note is:** proof note with a computation log. Subject: for a closed labelled walk in the two-branch residue graph modulo `m`, a size condition comparing the walk's weight `W = n − s + s·log₂3` with `L = log₂m` bounds the number `b` of residues where both labels are used; consequences for the support and rank of the transition tensor; and the special modulus `m = D = 2^n − 3^s`, where closed walks correspond to integer cycles. The note states that it does not exclude general cycles.
- **Cited by:** manuscript line 4834 ("See `research/Resonant-flow.md` for support estimates"), after the theorem labelled `thm:two_branch` and its proof (lines 4755–4825) and the resonance paragraph (4827–4834). The manuscript proves the branching theorem and the rank bounds itself and attributes to the note the further support estimates (the note's sections 2–3).
- **Claims:**
  1. **Carry facts.** For a word `P` of length `p` with `s_P` ones: `2^pF_P(r) = 3^{s_P}r + C_P` modulo `m`, `C_{PQ} = 3^{s_Q}C_P + 2^pC_Q`, `0 ≤ C_P ≤ 2^{p−s_P}(3^{s_P}−2^{s_P}) < 2^{w_P}`, and the parity of `C_P` is the first bit of `P`.
     - Kind: proved in the note. Check: re-derived; `t8.py` verified the bound and the parity for all words of length `≤ 12` and the concatenation rule on 2000 random pairs.
     - Lean: `ColoredCarry.ResonantClosure.C` (definition, line 16), `numerator_step` (36), `carry_sign` (43: `0 ≤ C` and `C > 0` if a one occurs), `walk_numerator` (52: `m ∣ 3^{s}f_0 + C − 2^nf_n` along a labelled walk; the walk predicate puts no parity restriction on representatives and no coprimality condition on `m`). The upper bound `C_P ≤ 2^{p−s}(3^s−2^s)` and the parity statement are not in this module; `PrimeCuts.affine` (line 43) has the related bound `c + 2^t ≤ 3^t` for the gap carry.
     - Status: **Partial**.
  2. **Two tests.** (a) If loops `AS` and `BS` at the same residue have nonempty `A, B` with different first bits, then `m | C_{ASB} − C_{BSA} ≠ 0`, hence `w_A + w_S + w_B > L`. (b) If a loop `A` at `u` and a loop `B` at `v` are joined by a nonempty path `P` from `u` to `v` whose first bit differs from that of `A`, then `m | N` with `N = (3^{s_P}C_A + C_PD_A)D_B − 2^pC_BD_A = −C_{APB} + 2^{|B|}C_{AP} + 3^{s_A}C_{PB} − 3^{s_A}2^{|B|}C_P`, `N` odd, hence `w_A + w_B + w_P > L − 1`.
     - Kind: proved in the note.
     - Proof check: re-derived both: in (a) the two concatenations have the same length and odd count, so their carries are congruent modulo `m`, differ by `3^{s_S}(C_{ASB} − C_{BSA})`, and the bracket is odd; in (b) I expanded the second expression and matched the coefficients of `C_A`, `C_P`, `C_B` with the first (`3^{s_P}D_B`, `D_AD_B`, `−2^pD_A`), and `N ≡ C_A + C_P ≡ 1 (mod 2)`. `t8.py` tested (a) on 465 and (b) on 501 randomly found configurations, including the identity for `N`, its oddness and divisibility: no violation.
     - Lean: none found.
     - Status: **Paper-only**.
  3. **Branching theorem.** Hypotheses: `m > 1` coprime to 6; a nonempty closed labelled walk of length `n` with `s` one-edges in the graph `r → (3^ar + a)/2` on residues modulo `m`; `b` = number of residues at which both labels are used; `W = n − s + s·log₂3`, `L = log₂m`. Conclusion: if `2W ≤ 3L` (that is, `(2^{n−s}3^s)² ≤ m³`) then `b ≤ 2`; if `3W + 2 ≤ 4L` then `b ≤ 1`. Valid for composite `m`.
     - Kind: proved in the note.
     - Proof check: followed every step. Cutting the cyclic walk at one mark per label at three branching residues gives six arrows with in- and out-degree two; the arrow matrix is a sum of two permutation matrices; I enumerated the unordered pairs of permutations of three points up to conjugation and confirmed that exactly five give a connected graph, as listed. In each case I re-derived the inequality: (1) `W > 2L`; (2) `2W > 3L`; (3) `2W ≥ W + 2F > 3L`; (4) `(c+d+f) + 2(t+min(c,d)) ≤ 2W` and `> 3L`; (5) `2W − P > 3L − 3` with `P ≥ 3`. For two branching residues the two configurations give `3W > 4L` and `3W > 4L − 2`. Numeric test: `t8.py` enumerated all 721,001 closed labelled walks of lengths 1–12 for the 86 moduli coprime to 6 between 5 and 259: 44,426 satisfy the first size condition (1,918 of them branch) and 16,176 the second (122 branch); no violation; the largest `b` observed under either condition was 1, so the range tested is consistent with the theorem but contains no case with `b = 2`.
     - Computation relied on: `experiments/resonant_flow.py` (exists; re-ran in under 1 s; output matches the note: 95,067 walks, 51,645 branching, 2,666 under the first condition with 137 branching, 1,190 under the stricter test, 2,829 transfer identities, 3,108 resonant words, 8 integral).
     - Lean: none found (searched `branch`, `Euler`, `walk`; the `Walk`/`Closed` predicates of `ResonantClosure.lean` are used only for claim 6).
     - Status: **Paper-only**.
  4. **Tensor support and rank.** For the count tensor of such a walk with `V` occupied residues: the number of occupied entries is `V + b`; both state flattenings have rank `V`; `V ≤ rank ≤ V + b`; exactly `b` output residues have two incoming labelled entries; deleting branching input and output coordinates removes at most `4b` entries and leaves a partial matching.
     - Kind: proved in the note. Proof check: correct (each `F_a` is a bijection of the residues).
     - Status: **Paper-only**.
  5. **Support weight.** If `b > 0`, the total weight `W_*` of the distinct labelled entries exceeds `L`; hence `n − E < W − L` and `V > n − W + L − b`. If `b = 0` the support is one directed cycle and a primitive word forces `V = n`.
     - Kind: proved in the note. Proof check: followed (a simple cycle through a branching vertex and a simple path starting with the other label until it meets the cycle give loops `AS`, `BS` with disjoint labelled edges; test (a) applies; every repeated occurrence costs at least one). `t8.py` checked `W_* > L` and `V > n − W + L − b` on all 202,021 branching walks and `V = n` on all 487,091 non-branching walks with primitive word: no violation.
     - Status: **Paper-only**.
  6. **Resonant modulus.** For `s ≥ 1` and `m = D = 2^n − 3^s > 1`: a closed flow with these clocks exists exactly when a positive integer cycle with these clocks exists (repetitions allowed); when `D | C_w` every initial residue closes with the word `w`; the integer `C_w/D` need not reduce to the chosen residue; example `1010` gives the vertex-simple circuit `4,3,5,1,4` modulo 7 while its integer realisation is the doubled trivial cycle.
     - Kind: proved in the note; the word-level equivalence is formalized.
     - Lean: `ColoredCarry.ResonantClosure.closed_iff_cycle` (`lean/ColoredCarry/ResonantClosure.lean:167`): for `0 < oddCount w n` and `0 < D w n`, `Closed (D w n) w n ↔ ∃ x > 0, Realizes w x n`; `closed_iff_dvd` (line 162), `closed_dvd` (67), `quotient_realizes` (132), `realizes_closed` (151). Lean allows `D = 1`. It does not contain the passage between flows and closed walks, nor "every initial residue closes". Source read, not compiled by me.
     - Check: `t8.py` recomputed the example (`C_{1010} = 7`, `D = 7`, circuit `4,3,5,1,4`) and found 12 integral words among the 54,240 words of length `≤ 15` with `s > 0`, `D > 1` (each realised by a positive integer, all on the trivial cycle); for the eight of them with `D < 2000` it confirmed that every residue closes.
     - Status: **Partial** (word-level equivalence in Lean; flow formulation on paper). This is a restatement of the cycle question.
  7. **Asymptotic remarks.** For a hypothetical unbounded family of primitive positive cycles with `log₂D = n − o(n)` the size test holds eventually, so `b ≤ 2`, `V ≥ pn − o(n)` for every modular lift (`p = log_3 2`) and the rank is determined up to two; a polynomial bound on the minimum suffices for `log₂D = n − o(n)` because `2^n/D ≤ 1 + 3x_min`; such a bound is said to follow from an external two-logarithm estimate recorded in `Geometric-crossing-codes.md` (not in this batch).
     - Kind: proved in the note given the hypothesis; the hypothesis is referred to another note and an external estimate.
     - Proof check: re-derived `W/n < 2 − p < 3/2`, `V > n − W + L − b ≥ pn − o(n)`, and `C_w ≥ 3^{s−1}` at a minimum (which is odd). The polynomial bound on the minimum was not checked here.
     - Status: **Conditional** (external two-logarithm estimate via a note outside this batch).
  8. **Collision estimate.** If `D² ≥ 2^W` every state of the actual integer cycle is below `D`, so its states are distinct modulo `D`; for a primitive word the proportion of the `D` closed lifts having any collision is at most `C(n,2)·2^W/D²`.
     - Kind: proved in the note. Proof check: followed: a collision at distance `d` with `k` intervening ones has either no solution or `g = gcd(D, 2^d − 3^k)` solutions, `g` divides the actual nonzero state difference, which is below `2^W/D`. Not testable non-vacuously, since no nontrivial integer cycle is available.
     - Status: **Paper-only** (statement about hypothetical cycles).
- **Manuscript versus note:** no disagreement. The manuscript writes `J` for the integer the note calls `N` in the second test. The manuscript's theorem adds the rank bound `V ≤ rank ≤ V + b` to the statement, which is the note's claim 4; the proofs coincide step by step.
- **Verdict for the note:** correct as written; the branching theorem is an unconditional finite statement about closed modular walks, and the note itself says that small branching does not exclude long simple cycles and that no proof of either scalar problem follows. No Gap or False item.

