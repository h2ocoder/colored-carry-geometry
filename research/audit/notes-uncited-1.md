# Triage of uncited research notes, batch 1 (`Adaptive-period.md` … `Cycle-rank-obstruction.md`)

## Coordinator's note (in place of the reader's summary)

The reader of this batch was interrupted (usage limit) before writing a summary. This file is **partial**:
56 of the 61 notes of the batch have an entry below. The 5 notes without an entry here
are covered in [`notes-uncited-7.md`](notes-uncited-7.md): `Cycle-prime-growth.md`, `Cycle-prime-multiscale.md`, `Cycle-product-band.md`, `Cycle-product-transfer.md`, `Cycle-rank-obstruction.md`.

Triage classes of the 56 entries, counted mechanically from the "Triage class" lines: Conditional 22, Paper proof, not audited 18, Superseded 8, Lean-backed 3, Index or plan 3, Heuristic or exploratory 1, Computation log 1.
The entries are the reader's; the coordinator spot-checked only the items listed in
`research/INVENTORY.md` §10.4. This is a triage (one first reading per note), not a proof audit.

This file is a **triage**, not a proof audit. Each entry records a first careful reading: what the note
is, what it claims, what it depends on, and whether anything looked wrong. "Not checked in detail" means
the argument was read but not verified step by step. Quick numerical tests, where made, are named in the
entry; the scratch scripts are in `/tmp/claude-0/s/201949378022/scratchpad/notes/notes-uncited-1/`
(not part of the repository). Nothing in these notes proves the Collatz conjecture, and no entry below
should be read as saying so.

Conventions used in the entries. "T" is the shortened Collatz map (`x/2`, `(3x+1)/2`); a "cycle" is a
hypothetical nontrivial positive integer cycle of `T` unless the entry says otherwise; `n` (or `k`) is
its period, `s` its number of odd states, `D = 2^n − 3^s`, `λ = n ln 2 − s ln 3`. "Barina" is the
published verification of convergence below `2^71` cited by the manuscript as `\cite{barina}`.

## Entries

### Adaptive-period.md (51 lines)
- **Kind:** mixture (short paper argument plus an exact computer integration).
- **Subject:** Sharpens `Period-thinning.md`: a bound on the total logarithmic defect `Σ_C λ_C` over all distinct hypothetical nontrivial cycles, and coexistence consequences for their least periods.
- **Main claims:**
  1. Cutoff identity: for odd `x`, with `F^j x = T^d x`, `F^j x ≥ f·3^j ⟺ x ≥ f·2^d` (lines 13–18). [proved in note; uses the image bound `0 ≤ T^d r < 3^j` from Period-thinning §1]
  2. Counting bound `A(X) ≤ A(f3^j) + Σ_d [a_{d,j}(r_d − ⌊r_d/3⌋) + b_{d,j}⌊r_d/3⌋]` for the number of odd cycle elements below `X` (lines 22–42). [sketch; the prefix tests and the bookkeeping are implemented in the checker]
  3. Under verification below `L = 2^71`: `Σ_C λ_C < 51902191/10^9 < 0.05191` (lines 3–6, 44–48). [computational, conditional]
  4. Hence distinct nontrivial least periods cannot differ by 1…18; at most three pairs differ by 19; fewer than 336,000 distinct nontrivial least periods in any 10^12 consecutive lengths (line 7). [conditional on 3 and on Period-thinning §3]
- **External inputs:** Barina's verification below `2^71` (the note links the project page, not the paper); `Period-thinning.md` §§1–3 and `Merged-endpoint-budget.md` (other uncited notes).
- **Lean:** none found (searched `lean/ColoredCarry` for `Adaptive`, `thinning`, `least period`; `Period.lean` and `PeriodOrder.lean` concern periods of one orbit, not coexistence of cycles).
- **Manuscript:** not in the manuscript (no occurrence of 0.0519, "thinning", 336,000 or a spacing-19 statement; the manuscript uses `2^71` only in other corollaries, e.g. lines 470–473, 888, 1068).
- **Red flags:** none seen on a triage reading. Tested: `min_e |d ln2 − e ln3| > 0.05191` for every `1 ≤ d ≤ 18` (smallest is `8 ln2 − 5 ln3 = 0.052116`, margin only `2·10^-4` over the computed bound), and `|19 ln2 − 12 ln3| = 0.01355`, which gives "at most three pairs" from the sum bound. The whole content therefore rests on the numerical bound 0.05191, which comes from an 8,962-interval integration by `experiments/adaptive_period.py` that I did not run or read. The note says explicitly that a single nontrivial cycle is allowed.
- **Triage class:** Conditional (Barina `2^71`; unaudited checker; unaudited note `Period-thinning.md`).
- **Priority for a full audit:** medium — a sharp numerical statement with a margin of 0.4% that depends entirely on an unaudited script and an unaudited predecessor note; nothing downstream in the manuscript or Lean uses it.

### Affine-closing-clocks.md (165 lines)
- **Kind:** proof note with an exact checker.
- **Subject:** For a binary word with `Q y = P x + C`, `D = Q − P > 1`, `q = D/gcd(D,C)`: the affine permutation `F(z) = (Pz + C)/Q` modulo `D^k` has order `D^{k−1} q`, against multiplier order `D^{k−1}`; complete cycle-length spectra; the note stresses this is equivalent to the divisibility test `D | C`, not a new obstruction.
- **Main claims:**
  1. `per_{D^k}(z) = D^k / gcd(D^k, C − Dz)` for every residue `z` (eq. (1), lines 22–32). [proved in note, by odd-prime lifting-the-exponent]
  2. Order of `F` modulo `D^k` is `D^{k−1} q` (eq. (2)); `F^L` with `L = D^{k−1}` is the translation by `L·(C/Q mod D)` (eq. (3)). [proved in note]
  3. Complete spectrum at each `p^{kd}` (§2). [proved in note]
  4. For a genuine integer arc `x → y`: `C − Dx = Q(y − x)`, so `q = D/gcd(D, y − x)` (§3). [proved in note]
  5. Counterfamily (§4): packed words `1^s 0^{n−s}`, `s ≥ 5` prime, `n = bitlength(3^s) + 1`, have `q > 2^{s−1}`; the rational closing value is positive and non-integral. [proved in note; the consequence about the short-relation modulus `M_R*` relies on `Totient-order-budget.md`]
- **External inputs:** none (lifting-the-exponent lemma, CRT).
- **Lean:** `EndpointDefect.lean` (namespace `ResonantClosure`): `denominator_odd` (`D w k % 2 = 1` for `k > 0`), `carry_displacement` (`C = D·x + 2^k (T^k x − x)`), `carry_dvd_iff_displacement`, `carry_displacement_gcd` (`gcd(|D|,|C|) = gcd(|D|,|T^k x − x|)`). These are claim 4 and the parity remark of §1 only. Claims 1–3 and 5 (orders, spectra, counterfamily) are not formalized; `FORMALIZATION.md` rows 827–829 agree ("P").
- **Manuscript:** not in the manuscript by name. The displacement identity is the manuscript's endpoint-defect material (around line 561, `Endpoint-defect.md`).
- **Red flags:** none seen on a triage reading. Re-derived (1) and (2) by hand: `F^r(z) − z = ((C − Dz)/Q)(1 + A + … + A^{r−1})`, the geometric sum has `p`-valuation `v_p(r)` because `v_p(A − 1) = v_p(D) ≥ 1` and `p` is odd; the lcm over `z` is `Π p^{kd − min(c,d)} = D^{k−1} q`. Re-derived the §4 gcd: `gcd(2^n − 3^s, 3^s − 2^s) = gcd(2^{n−s} − 1, 3^s − 2^s) < 2^{n−s}`, and `D > 2^{n−1}`, so `q > 2^{s−1}`. The spectrum counts of §2 and the `M_R*` statement were not checked in detail. The last paragraph quotes old CI declaration counts (1,517), which are stale relative to `INVENTORY.md`.
- **Triage class:** Paper proof, not audited (with a Lean-backed ingredient: `carry_displacement_gcd`).
- **Priority for a full audit:** low — elementary, self-declared as equivalent to the known closure test, not used by the manuscript.

### Asymptotic-phase-transfer.md (68 lines)
- **Kind:** proof note (asymptotic) with a finite certificate.
- **Subject:** For primitive positive integer cycles with `n → ∞`, an upper bound on the ratio of the cycle minimum `m` to the "mechanical" extremal minimum `Q`.
- **Main claims:**
  1. `limsup m/Q ≤ 1 − 0.0335 ln 3 < 0.9632` along any family of primitive positive cycles with `n → ∞` (lines 3–8). [sketch, conditional: reduces to `liminf E/n ≥ 0.067` using inequalities imported from `Exact-phase-transfer.md` and `Weighted-shell-excursions.md`]
  2. Three-state continuation bound: the weighted number of shell continuations over `k = 2000` steps is `< 2^116` in every cell (lines 24–37). [computational: certificate `experiments/asymptotic_phase_transfer.py`]
  3. `W ≥ ρ(n − J) − o(n)` with `ρ = (1/A − 0.058)/β`, `0.067 < ρ < 2/27` (lines 39–51). [sketch]
- **External inputs:** Bondareva–Luchin–Salikhov, Theorem 1 (`|h_1 ln2 + h_2 ln3 + h| > H^{-4.116201}` for large `H`), which is ineffective in "sufficiently large"; the notes `Weighted-shell-excursions.md` (cited by the manuscript, line 4538) and `Exact-phase-transfer.md`.
- **Lean:** none found (searched for `phase`, `mechanical`, `Salikhov`, `shell`; `ShellCrossing.lean` is a different, elementary statement).
- **Manuscript:** the manuscript mentions only the predecessor (`Weighted-shell-excursions.md`, lines 4538–4542: "an asymptotic restriction on the minimum … Neither scalar problem is resolved"). The constant 0.9632 does not appear. This note improves that note's coefficient.
- **Red flags:** none seen on a triage reading; arithmetic tested: `1 − 0.0335 ln 3 = 0.963196`; `ρ = 0.067052`, `2/27 = 0.074074`; `m < n^{5.116201}` follows from `n^{-4.116201} < λ < s/(3m)`. Unconfirmed concern (not an error): the statement is purely asymptotic (`limsup`, `o(1)` terms, "sufficiently large `H`"), so it gives no bound for any particular cycle; the note says so (line 9). The steps "by the reciprocal inequality and asymptotic uniformity of phases" (line 21) and "as in section 5 of the finite phase count" (line 42) are imported and were not checked.
- **Triage class:** Conditional (Bondareva–Luchin–Salikhov linear-form bound; unaudited certificate).
- **Priority for a full audit:** medium — depends on a manuscript-cited note and an external theorem; should be audited together with `Weighted-shell-excursions.md`.

### Avoiding-341.md (359 lines)
- **Kind:** mixture (explicit construction with proofs, plus computer-assisted bounds).
- **Subject:** For the accelerated map `2^e x' = 3x + 1`, how narrow a band `[X, R·X]` an odd orbit can stay in while never meeting a multiple of 11 or 31. Shows by construction that no fixed finite window forces such a prime hit, and brackets the critical ratio.
- **Main claims:**
  1. Infinitely many positive rational cycles (odd numerator and denominator, denominators divisible by 7) with all states coprime to 341, every step using one or two halvings, max/min `< 5/2`, minima → ∞ (lines 14–23, proof 39–146). [proved in note; block data checked by script]
  2. For every `L` there is an odd integer `y_0 < 1364·3^L` whose next `L` odd steps use one or two halvings, avoid 11 and 31, and stay in `(y_0, 5y_0/2)` (lines 25–33, proof 148–186). [proved in note]
  3. `2.453355 ≤ 𝓡 ≤ 2.453365` for the infimum ratio `𝓡` allowing arbitrarily long avoiding paths (line 217–227). [computational: a finite reachability recurrence over (layer, halving count, residue mod 341) whose first empty layer is 95,596, plus two reconstructed words of lengths 31,867 and 15,601]
  4. For every odd `X > 1`, within 95,596 odd steps the orbit drops below `X`, exceeds `2.453355·X`, or meets a multiple of 11 or 31; hence a nontrivial positive integer cycle either has max/min above that ratio or contains a multiple of 11 or 31 (lines 229–241). [computational]
- **External inputs:** none; the bounds in 3–4 depend on `experiments/avoiding_341.py` (not run by me).
- **Lean:** none found (searched for `341`, `Avoiding`).
- **Manuscript:** not in the manuscript (the only "341" hit, line 4272, is the unrelated count 19,341). Companion note `Mixed-341.md` gives the "joint upper bound" this note shows cannot be forced.
- **Red flags:** none seen on a triage reading. Tested with `check_341.py`: both words A (53 steps, 84 halvings) and B (41, 65) return 263 → 263 modulo 341 with every intermediate residue coprime to 341; extreme prefix multipliers are at the stated prefixes; affine actions modulo 11, 31, 7 equal the table; `53·65 − 41·84 = 1`, `31867·24727 − 15601·50508 = 1`; `3^33/2^51 = 2.4687 < 2.47`; odd starts 3…999 have maximal first exit time 8; start 96485827655 exits at step 28; the two displayed integer starts do stay above the start, below 5/2 times it and coprime to 341 for 20 and 93 odd steps. Not checked: the 95,596-layer recurrence and the two long words (claims 3–4). Claim 4 is a disjunction and the note says so; it does not exclude cycles.
- **Triage class:** Paper proof, not audited (claims 1–2); claims 3–4 are computation.
- **Priority for a full audit:** medium — a clean negative result (a "no fixed window forces a prime hit" counterfamily) with a strong computer-assisted disjunction for all cycles (claim 4) that nobody has re-run.

### Band-capacity.md (86 lines)
- **Kind:** proof note (counting argument) with a finite estimate.
- **Subject:** Upper bound on the number of starts `x_0 ≤ 2^m` whose first `m` iterates (all but a fraction `δ`) fit in a single multiplicative interval `[L, WL]`, `3 ≤ W ≤ 6`; consequences for orbits tracked by a slowly moving target interval. Extends `Two-sided-shell-packing.md` (manuscript-cited).
- **Main claims:**
  1. `#E_m ≤ 2^{(h(W) + P(z,δ) + o(1)) m}` with `h(W) = b − (2 − τ) max(0, b − α)`, `b = log_3 W − 1` (eq. (1), lines 5–36). [sketch: the equidistribution step "follows from irrational rotation … squeeze" (line 28) and the uniformity in the cell parameter are asserted briefly]
  2. Finite version for `W = 3`, `δ = z = 1/10`, `m ≥ 256`: `#E_m ≤ 2^{m/3} + 256(8m+3)·2^{0.483m}` (lines 38–43). [proved in note; not checked in detail]
  3. Moving targets: with a polynomial cap `C N^A` and `h(W) + P < 1/A`, at least `δN − o(N)` of `N` consecutive inputs miss their target intervals (lines 45–55). [proved in note, given 1]
  4. A non-repeating orbit with `x_i/(i+1)^2` between positive finite limits `c ≤ C'` must have `C'/c ≥ 3^{1+b_*} ≈ 5.7544` (lines 68–73). [sketch, given 1 and 3]
- **External inputs:** none.
- **Lean:** none found for these statements (searched `band`, `moving`, `capacity`; `SuccessorCapacity.lean` and `VisitPacking.lean` are about other packing bounds; the injectivity "equal parity words imply equal seeds in `[1, 2^m]`" is the standard prefix-coding fact, available in `ParityCoding.lean`).
- **Manuscript:** not in the manuscript. The predecessor `Two-sided-shell-packing.md` is cited at line 3591.
- **Red flags:** none seen on a triage reading. Tested (`check2.py`): all six table entries of `h(W) + P(δ,δ)` agree to six decimals; `3^{1+b_*} = 5.75446`; `(111/100)^{1000}·10^{100} < 2^{483}` (log₂ = 482.75). Unconfirmed concern: claim 1 has an `o(1)` whose uniformity over the `8m+3` cells and over masks rests on a two-line equidistribution argument; claim 4 additionally needs that the "exceptional starts" count transfers to one orbit, which the note handles only by the scan argument of lines 49–51. The note states that it does not establish recurrence and leaves escape open.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — exploratory restriction on distinct segments, nothing depends on it.

### Base-interval-bound.md (274 lines)
- **Kind:** proof note (analytic number theory).
- **Subject:** First-drop ("stopping time") results for prime powers `p^m` with the base `p` varying: outside a sparse exceptional set of primes, every exponent `m ≤ p^δ` gives a drop below `p^m` within about `(K − log K)/D` steps, `K = ⌊log₂ p⌋`.
- **Main claims:**
  1. Elementary bound (1): the number of odd `p ∈ [2^K, 2^{K+1})` for which some exponent `m` in a set `R` of residues modulo `2^K` has no drop by time `K` is `≪ |R|·2^{hK} K^{-3/2}` (§1). [proved in note, given `|W_L| ≪ 2^{hL} L^{-3/2}` from `Power-descent-fourier.md`]
  2. All exponents with few signed binary digits or few runs of ones, of any size, drop simultaneously outside `O(2^K K^{-3/2})` bases (§2). [proved in note, given 1]
  3. Fourier bound (2): for fixed odd `m ≥ 3`, `#{p : τ(p^m) > L} ≪ 2^{v_2(m−1)/2} X^β K^{-β-1/2}` (§3). [proved in note; uses the weighted path count of `Power-descent-fourier.md` §§2–3; not checked in detail]
  4. Simultaneous statement (4) and the headline: outside `O(X/(log X)^{β+1/2})` primes up to `X`, every `1 ≤ m ≤ p^δ`, `δ = 0.0645716606…`, drops by the stated time (§4). [proved in note, given 1 and 3]
- **External inputs:** none beyond Chebyshev's elementary lower bound for `π(Y)` (proved in the note); depends on the uncited note `Power-descent-fourier.md`.
- **Lean:** none found (searched `descent`, `prime`, `Fourier`, `stopping`; `DropSum.lean` is about a different sum identity).
- **Manuscript:** not in the manuscript (no statement about prime powers or first-drop density).
- **Red flags:** none seen on a triage reading. Tested (`check2.py`): `h = 0.949956`, `γ = 0.724978`, `D = 0.775022`, `β = 0.935428`, `δ = 0.0645716606`; `h + H(1/210) + 1/210 = 0.9983 < 1`, `h + H(1/180) = 0.9996 < 1`; `log₂3/D = 2.045 < 3`. Re-derived by hand: "failure through `L` ⟺ `p^m mod 2^L ∈ W_L`" (needs `p^m > 3^L`, which holds) and "even exponents drop by step two". The character-sum section (kernel bound, operator-norm step, summation over `l`) was read but not verified. The note is explicit that it proves a first drop only, not convergence.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a density statement about first drops; independent of the manuscript and of cycles.

### Binary-prime-balance.md (145 lines)
- **Kind:** proof note with an exact enumeration.
- **Subject:** For the accelerated map `2^{e_i} x_{i+1} = 3x_i + 1`: a symbolic telescoping inequality `N + 2H ≥ 2s`, where `H` counts states congruent to 17 or 23 modulo 24, and its reading as a parity constraint on exponents of primes in the classes 13, 17, 19, 23 modulo 24.
- **Main claims:**
  1. `(−1)^{Σ_{q∈𝒫} v_q(x_i)} = (−1)^{e_{i−1}} χ(x_i)` for every odd state with a predecessor (§1). [proved in note]
  2. `N + 2H ≥ 2s` on every cycle of halving-count words (§2), with equality on the symbolic word `1,1,2`. [proved in note]
  3. In a nontrivial positive integer cycle `H/s > 1/5` (uses only minimum ≥ 33, checked directly); on an infinite non-repeating path the lower density of marked states is at least `1 − ½ log₂ 3` (§2). [proved in note]
  4. For one fixed divisor `m` at a time (`q²`, `q³`, `q⁵` with `q ∈ 𝒫`; `q⁴`, `q⁶` any odd prime; 709), a lower bound `U/s > 1/20, 1/10, 1/8` on the density of marked slots not divisible by `m` (§3). [computational: enumeration of 23 / 126 / 700 cheap return constants, plus the paper inequality]
- **External inputs:** none (claim 3 needs only that 3…31 reach a smaller value).
- **Lean:** none found (searched `24`, `Jacobi`, `legendre`, `balance`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (`check3.py`): `c_i ≥ 0` for all `(p,e,f) ∈ [1,11]^3` with minimum 0; the local indicator "marked ⟺ `p` odd and (`e = 2` or `e = f = 1`)" and the parity formula of claim 1 on all odd starts coprime to 3 below 20,000; `3 + 1/33 < 2^{8/5}`; the arithmetic of the table (`U/s > (0.4λ − 0.6)/(2λ)`). Ran `experiments/binary_prime_balance.py` (prints only): it reproduces 23, 126, 700 constants, largest values, valuations and "none divisible by 709". The completeness of that enumeration (termination argument, lines 113–119) was read, not independently re-implemented. The note says these are necessary conditions on one divisor at a time and do not contradict all cycles.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — short, self-contained, checks pass; not used elsewhere.

### Block-clock.md (237 lines)
- **Kind:** proof note.
- **Subject:** Primitive positive cycles of the shortened map whose parity word cuts into `r ≥ 2` blocks of the same length `k` and the same odd count `s` (layouts free). Lower bounds on the reduced denominator `Q` of the rational cycle, and a statement about integral cycles in this restricted class.
- **Main claims:**
  1. Width and divisibility proposition (2): `gS ≥ D_0 L + 2A`, `L ≥ (r/gcd(r,t) − 1) h_t` (§1); exact formula (3) for `Q` when `r = 2`; integrality impossible if all layouts agree outside a window of length `l` with `b` ones and `l + b log₂(3/2) ≤ k`. [proved in note]
  2. Resultant theorem (4)–(5): `F_h(B,A)/gcd(F_h(B,A), G·J) | Q` with `J = |Res(F,W)| ≤ (rS/(2√ν))^ν` (§2). [proved in note]
  3. Corollary (6): if `r ≥ 3` and `Q = 1` then `S > δB^ρ/18` (§3). [proved in note; the chain of inequalities at lines 187–194 not checked in detail]
  4. Proposition (§4): in the integral case every cyclic length-`k` factor occurs at most once; hence an integral cycle in this class with only two layouts needs `r = 2`. [proved in note for `k ≥ 1024` on paper, `k < 1024` by script]
- **External inputs:** Lagarias, *Ternary expansions of powers of 2*, Lemma 2.2(1) (`|log_3 2 − s/k| ≥ 1/(1200 k^{14.3})`, itself derived from Rhin's linear-form bound) — used only for the explicit forms (8) and the `k`-dependence, and through (8) in the Proposition for `k ≥ 1024`.
- **Lean:** none found for these statements (searched `cyclotomic`, `resultant`, `block`). `STATUS.md` lists the note next to the "Lean closure theorem" `ResonantClosure.lean`, which is a different statement (closure of a resonant word), not this note.
- **Manuscript:** not in the manuscript (no cyclotomic/resultant block statement; Lagarias is not used this way).
- **Red flags:** none seen on a triage reading. Tested (`check3.py`): carries 331, 1202 and 1927, 5576; `gcd(871, D) = 871`, `gcd(871, R_6) = 67`, bound 551; `3649 | R_4`, `7D_0 + 2A = 3523`, `B^4 + A^4 = 17·81290656721`. Re-derived (7) and the `k ≥ 1024` step. Unconfirmed concern: claim 4 for `k ≥ 1024` uses the external bound through `δ ≥ 1/(2400 k^{13.3})`, so the Proposition is conditional on that published estimate, which the note's summary (lines 9, 219) does not flag. All results are for the restricted block class; the note says so at the top.
- **Triage class:** Conditional (Lagarias Lemma 2.2 / Rhin, for the Proposition and (8)); the rest is a paper proof, not audited.
- **Priority for a full audit:** medium — several exact divisibility theorems with full proofs; `Backlog.md` treats it as a tool; restricted class only.

### Block-dilations.md (130 lines)
- **Kind:** proof note (dense), with a checker for the numerical comparisons.
- **Subject:** A bound on the length `T` of a single visit of an orbit of the shortened map to a multiplicative band `[m, 4.26m]`, with no cycle hypothesis and no assumption on what happens outside the visit.
- **Main claims:**
  1. If `x_0,…,x_{T−1}` are distinct consecutive inputs with `m ≤ x_i ≤ 4.26m` and `T ≥ 2^{1024}`, then `log₂ T ≤ 0.193884·log₂ m + 350` (lines 5–9). [proved in note; very compressed]
  2. Intrinsic form: there are three disjoint pools of starts, each of size `≥ T/2^{42}`, such that the mixed sums `x_i + x_j + x_k` (one index per pool) are pairwise distinct (lines 10, §§1–4). [proved in note; very compressed]
  3. Mechanism: a collision of ≤3-term sums supported in a thin phase set gives a shift recurrence `P(E) b_t = 0` on the parity sequence (eq. (1)), which dilates by primes `ℓ ≥ 5` (`P(E^{sℓ}) b ≡ (P(E^s))^ℓ b mod ℓ`, values in `[−3,3]`), giving a common annihilating polynomial whose roots are excluded case by case (§§2–4). [proved in note]
  4. Entropy step: the triple is determined by the level-digit counts at `J' = ⌈log₂ m⌉ + 10` times, each of entropy `≤ H(Bin(3,½)) < 1.812` bits at variable times, of which there are `≤ 0.321 J' + 494` (§5). [proved in note]
- **External inputs:** none (the rational approximation `A/B` of `log_3 2` is explicit).
- **Lean:** `OrderedSums.lean` has the local algebra of the dilation step: `prime_shift`, `shiftSum_frobenius`, `prime_shift_on_sumset`, `lift_count` (and the reset lemmas for `Ordered-sums.md`). These are ingredients (Frobenius on shift polynomials), not the note's theorem; `Backlog.md` line 126 says "the existing Lean verification covers local algebra only".
- **Manuscript:** not in the manuscript (no band `4.26`, no dilation statement). Related notes: `Dilated-sums.md`, `Ordered-sums.md`, `Escape-time.md`, `Open-stretches.md` (all uncited).
- **Red flags:** unconfirmed concern (not an error): this is a strong, explicit, unconditional statement about every orbit segment, proved in 130 dense lines where many steps are single sentences (e.g. the frame construction for six values of `r` at lines 44–52, the degree control of the gcd at line 62, the "single strict sign" argument at lines 104–106). I could not follow these step by step on a triage reading. Tested (`check4.py`): `A/B` is reduced and `|p − A/B|·B² = 0.0199 < 1`; `min_{k ≤ 1000} ‖k·log_3 2‖ = 0.00093` at `k = 485` (margin over the stated 0.0009 is 3%); `{494β} = 0.32070`; `log_3 4.26 = 1.319182 < 1.31919`; `H(Bin(3,½)) = 1.81128`; `1.812·0.321/3 = 0.193884` and the additive constant comes to 342.6 ≤ 350. The Frobenius dilation step (claim 3) is correct as stated.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high — a strong unconditional quantitative theorem about all orbits whose proof is too compressed to be trusted without a line-by-line audit.

### Branch-nullity.md (28 lines)
- **Kind:** proof note (short) with small examples.
- **Subject:** A linear-algebra necessary condition for a parity word to close modulo a divisor `m | D`: the visit-count matrices `S_a` must have nullity at least `c_b(m) − 1`, where `c_b` counts cycles of the other branch permutation. Notation from `Pooled-lifts.md`.
- **Main claims:**
  1. If the word closes, `nullity_ℂ S_a ≥ c_b(m) − 1` for distinct bits `a, b`, for every rotation (lines 5–15). [proved in note, briefly]
  2. Exact form: `rank(S_a|_{E_{a,b}}) = c_b(m) − c_b(g)`, `g = gcd(m, C_w)`; the right side vanishes exactly at closure (lines 19–23). [sketch]
  3. The dimension test is weak: examples `000111` (`m = 37`) and `00011011` (`D = 175`, `m = 25`) where it does not reject a non-closing word on some or all rotations (lines 25–26). [computational]
- **External inputs:** none.
- **Lean:** none found (searched `nullity`, `branch`, `Pooled`).
- **Manuscript:** not in the manuscript; the neighbouring resonant-tensor material is at lines 4745–4834 (`Transition-tensor.md`, `Resonant-flow.md`).
- **Red flags:** none seen on a triage reading; nothing tested (the examples need the matrices of `Pooled-lifts.md`). The note itself says the test is weaker and more expensive than the carry congruence.
- **Triage class:** Heuristic or exploratory.
- **Priority for a full audit:** low — a negative/diagnostic remark, superseded in usefulness by the carry congruence.

### Carry-partition-fourier.md (184 lines)
- **Kind:** proof note with exact finite checks.
- **Subject:** For one fixed binary word, the subset sums of its (all-step, shifted) carry weights cover every residue modulo any `M` coprime to 6 once the word is long enough (`n ≳ log M · log log M`), also with prescribed cardinality. A Fourier/Hölder argument on centered digits; the randomness is over auxiliary subset choices, not over orbits.
- **Main claims:**
  1. Digit lemma: for units with `a·u_{j+1} = 3^{e_j} u_j (mod M)`, the centered lifts give digits `|d_j| ≤ J`, the `L`-digit word determines the character, and a nonzero digit has an adjacent frequency `≥ M/(a+b)` (§1). [proved in note]
  2. `Σ_{k≠0} F_B(k)^K ≤ (1 + 2Jρ^{K/2})^L − 1`, hence pointwise `|M·Pr(Y=z) − 1| ≤` the same, for any `K` disjoint blocks (eqs. (1)–(2)). [proved in note]
  3. Coverage thresholds (3) (`t = 1`) and (4) (`t = 2`, any prescribed cardinality `h`); simultaneous coverage for all `M ≤ exp(cn/log n)` (§2). [proved in note; the asymptotic constant `c = 1/1000` not checked]
  4. Consequence (§3): if `p^{d−g}` is uncancelled, a partition exposing the valuation mismatch exists. The note states that this neither forces an uncancelled component nor proves descent. [proved in note, as a conditional completeness statement]
- **External inputs:** none.
- **Lean:** `CarryFrequency.lean`: `recover`, `unique_start`, `zero_digits`, `digit_bound`, `large_neighbor`, `support` — the integer part of claim 1 for `t = 2` (constant 13 = `a+b`). The Fourier/Hölder estimate (claim 2), the `t = 1` case and the partition application are not formalized (the note says the same).
- **Manuscript:** the ensemble version (averaging over parity words of fixed count, `Window-prime-cancellation.md`) is at lines 3149–3164. This fixed-word version is not in the manuscript.
- **Red flags:** none seen on a triage reading. Re-derived by hand: `|d_j| ≤ (a+b−1)/2`; the large-neighbour claim; `cos(πx) ≤ 1 − 4x²` on `|x| ≤ ½` at the endpoints; `(21/25)^4 = 0.4979 < ½`, `(165/169)^{30} = 0.487 < ½`, which give `2JLρ^{K/2} ≤ ½` for the stated `K_1`, `K_2`; the pair identity `c_{2j+1} − c_{2j} = (2 − 3^{w_{2j+1}}) v_j`. The Hölder step is standard. The closing paragraph quotes stale CI figures (1,517 declarations).
- **Triage class:** Paper proof, not audited (Lean-backed ingredient: `CarryFrequency.recover`, `digit_bound`, `large_neighbor`, `support`).
- **Priority for a full audit:** low — a completeness ("coverage") result that explicitly gives no obstruction; elementary and checks pass.

### Clock-join.md (53 lines)
- **Kind:** computation log with a short framing argument.
- **Subject:** Exact counts `N_m(n,s)` of marked parity words of length `n` with `s` ones whose carry is divisible by a divisor `m | D`, by a meet-in-the-middle split; two benchmark cells; a Möbius formula for primitive closures and a trace formula.
- **Main claims:**
  1. For `(n,s) = (38,16)`: `N_D = 0`, minimum reduced denominator 77, attained by the 38 rotations of one primitive word; for `(46,29)`: `N_D = 0`, minimum `Q = 39,409` attained by 40,204 words (table, lines 14–21). [computational]
  2. `P(n,s) = Σ_{d | gcd(n,s)} μ(d) T(n/d, s/d)` counts primitive closures and is a multiple of `n`; a uniform bound `P(n,s) < n` for `n > 2` would exclude nontrivial positive cycles — stated as a target, "no such general estimate established here" (lines 23–29). [proved in note for the identity; the bound is open]
  3. `T(n,s) = (1/D)·[z^s] tr((P_0 + zP_1)^n)` (lines 31–35). [proved in note]
- **External inputs:** none.
- **Lean:** `ResonantClosure.lean`: `closed_iff_dvd`, `closed_iff_cycle` (closure of a word ⟺ `D | C` ⟺ an integer return) — this is the "closure equivalence" the note links, which makes `N_D` a count of integer returns. The counts themselves are not kernel-checked.
- **Manuscript:** not in the manuscript by name; the manuscript's count of integral candidates per word is `cor:count` (lines 92–105), a different statement. No occurrence of 39,409 or the (38,16) cell.
- **Red flags:** none seen on a triage reading. Tested (`check5.py`): `2^38 − 3^16 = 274,834,860,223 = 7·11·48259·73961`; the displayed 38-bit word has 16 ones and carry exactly `D/77`; `2^46 − 3^29 = 39409·44110909`. The table counts were not recomputed (the C++ program needs 128-bit integers and was not run). The sentence about `P(n,s) < n` is correctly worded as an equivalent target, not a result.
- **Triage class:** Computation log.
- **Priority for a full audit:** low — two finite benchmark cells; `Backlog.md` uses them as controls only.

### Clock-resultants.md (111 lines)
- **Kind:** proof note with exact finite checks.
- **Subject:** For a word with a unique minimum of the centered height `h_i = K S_i − S i` and heights in `(0, 2K)`, a determinant `R_{a,b}` (a block Sylvester resultant of a height polynomial `F` and a binomial `P`) is divisible by `G = gcd(D, B)`, hence `D/gcd(D, R_{a,b})` divides the reduced denominator `Q`.
- **Main claims:**
  1. `G | F(t, ω)` modulo `D`, where `F` encodes the positions above the lowest centered level (§2). [proved in note]
  2. `G | R_{a,b}` and `R_{a,b} ≠ 0`; therefore `D/gcd(D, R_{a,b}) | Q` (§3). [proved in note]
  3. Size bound (1): `G² ≤ [(4^a + 9^b)^L N^d]^g`, `N ≤ g(L+1)`, for any `a, b ≥ 1` with `d = |bK − aS| > 0` (Hadamard). [proved in note]
  4. For families with `L log(2k) = o(K)`: `log₂ G = o(k)`, `log₂ Q = k − o(k)` (§5). [proved in note; asymptotic]
  5. Three explicit huge `(k, s)` with every word in a stated prefix-multiplier band having `log₂ Q/k > 0.61, 0.60, 0.80`; so these restricted families contain no integer cycle (§6). [computational inequalities, conditional on the rational logarithm bounds in the checker]
- **External inputs:** none.
- **Lean:** none found for the determinant statement (searched `resultant`, `Sylvester`, `Hadamard`, `determinant` in the Lean tree: the determinant brackets in the manuscript's ranked-valley argument are different objects). `DualSum.lean` formalizes parts of the companion note `Dual-sum.md`, not this one.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (`check5.py` and by hand): for `1101101100`, `D = 295`, `B = 1085`, `Q = 59`, heights `0,2,4,1,3,5,2,4,6,3`; `16·F(3/4, 1) = 25`, `16·F(3/4, −1) = 1`, so `59 | Q` as claimed. The Hadamard step gives exactly (1). Not checked in detail: the index bookkeeping of §2 (the second index `q`), the non-vanishing argument via algebraic integers, the three large cases. The note says it gives no general cycle exclusion and does not improve `Cycle-spread.md`.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — a genuinely new exact divisibility test with a complete-looking proof and explicit excluded families; restricted to words with a unique minimum and narrow height band.

### Coherent-odd-blocks.md (216 lines)
- **Kind:** proof note (one external theorem applied once) with exact finite checks.
- **Subject:** For `r + 1` consecutive complete odd-block endpoints `x_i` of the accelerated map, with `x_i + 1 = 2^{d_i} u_i` and `M = gcd(u_0,…,u_r)`: a joint bound on the common odd divisor and the dyadic orders; a sharp asymptotic seed cost for keeping the residue `−1 mod 2^h − 1` through `r` blocks.
- **Main claims:**
  1. `M = gcd(u_0, 2^{a_0} − 1, …, 2^{a_{r−1}} − 1)` (§1). [proved in note]
  2. For fixed `r` and every `δ > 0`: `M^{r+1}·2^{d_0+…+d_r} ≤ C_{r,δ}·X_0^{1+δ}` with an ineffective constant (eq. (1)). [conditional on Evertse's theorem; the height bound `H ≤ X_0^B` is proved in the note]
  3. `lim_{h→∞} log₂(F_r(h) + 1)/h = r + 1 + r/log₂(3/2)` for the least seed keeping `−1 mod 2^h − 1` through `r` blocks without ending lower (eq. (2)). [lower bound conditional on 2; upper bound by an explicit lift, proved in note]
  4. Cycle/divergence corollaries (§3): `(r+1)(log₂ M + mean d_i) ≤ (1+δ)·mean log₂ X_i + log₂ C_{r,δ}`; no arbitrarily late windows with all dyadic orders `≥ θ log₂ X_i` if `(r+1)θ > 1`. [conditional on 2; the note says no mechanism forces such windows]
- **External inputs:** Evertse, *On sums of S-units and linear recurrences*, Compositio Math. 53 (1984), Theorem 2, (13)–(14) (ineffective; rests on the p-adic Subspace Theorem). The manuscript uses the same theorem and reference at lines 1119–1134 and 1564.
- **Lean:** none found for the theorem (no S-unit statement is formalized; `PairedWindows.lean` says "the arithmetic separation lemma stops before the external S-unit estimate"). Nothing for the block identities either (searched `Mersenne`, `odd block`).
- **Manuscript:** not this statement. The same Evertse inequality is applied to a different window (valley windows / heterogeneous expansions) at lines 1119–1140; this note is the odd-run analogue and is not cited.
- **Red flags:** none seen on a triage reading. Checked by hand: the shifted block equation `2^{a_i + d_{i+1}} u_{i+1} = 3^{d_i} u_i + 2^{a_i} − 1`; claim 1; `X_{i+1} ≤ 3^{d_i} u_i ≤ X_i^{log₂ 3}`; no prime `≥ 5` divides all summands `A_j` after dividing by `M`; `2 + 1/α = 3.709511`, `3 + 2/α = 6.419023`. Unconfirmed concern: I did not compare the exact normalisation of Evertse's (13)–(14) (choice of `S`, `T`, non-vanishing subsums, primitivity of the vector — the summands can share a factor 3, which is an `S`-unit) with the way it is applied at lines 44–58; this should be audited together with the manuscript's use of the same theorem. The constant is ineffective and depends on `r`; the note says so.
- **Triage class:** Conditional (Evertse 1984, Theorem 2).
- **Priority for a full audit:** medium — same external input and same style of application as manuscript Section 9, so an audit of one transfers to the other.

### Collatz-questions.md (142 lines)
- **Kind:** mixture (design note for a query model/SQLite example, with one formalized logical statement).
- **Subject:** Presents Collatz data as a relational database and uses the pair of inverse words `DO`, `DOD` to show that the set of admitted targets of a path does not determine whether the path can return to its input; links to the Lean module `RuleQueries.lean`.
- **Main claims:**
  1. `DO` has the integer fixed point `y = 1`; `DOD` (`y ↦ (8y − 2)/3`) has none, and acts as `y ↦ y + 1` modulo 5 (lines 55–64). [proved in note]
  2. If `x = (Py − B)/Q`, `gcd(m,6) = 1`, `P ≡ Q`, `B ≢ 0 (mod m)` then `x ≢ y (mod m)`; inserting `D⁴` or `O²` in `DOD` preserves the obstruction modulo 5 (line 68). [proved in note]
  3. "Admission does not determine return"; the key `(P − Q, B)` does (lines 107–116). [Lean-backed]
  4. Sample statistics (204 starts, 4,806 visits, 2,047 words, 813 codes, nine mixed groups). [computational]
- **External inputs:** none.
- **Lean:** `RuleQueries.lean`: `Determines`, `determines_iff_lookup`, `Pattern`, `Segment`, `Admits`, `HasReturn`, `returnKey_determines_return`, `admission_does_not_determine_return` — these are the note's claim 3 as stated (the two theorem signatures quoted in the note exist verbatim at lines 86 and 151 of the module).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (`check6.py`): 27 is at 1,822 after 40 shortened steps and first reaches 1 after 70; `DOD` arithmetic by hand. "ancestors(target=3, depth=7) = 384" is a single number (`3·2^7`), correct because multiples of 3 have only doubling preimages.
- **Triage class:** Lean-backed (`RuleQueries.admission_does_not_determine_return`, `returnKey_determines_return`, `determines_iff_lookup`).
- **Priority for a full audit:** low — expository; the only mathematical statements are trivial or already kernel-checked.

### Common-residue-cost.md (143 lines)
- **Kind:** proof note (elementary) with exact checks.
- **Subject:** For the accelerated odd map: the exact gcd of the odd parts of `x_i + 1` over a window, and the minimum seed needed to keep the residue `−1 mod 2^h − 1` through the first block without dropping below the seed.
- **Main claims:**
  1. `gcd_i odd(x_i + 1) = gcd(odd(x_0 + 1), 2^g − 1)`, `g = gcd(e_i − 1)` (§1). [proved in note]
  2. A nontrivial positive cycle with all odd states in one residue class `r` modulo an odd `M > 1` has `r ≡ −1` (§1, last paragraph). [proved in note]
  3. If `x_0 ≡ −1 mod M = 2^h − 1`, `x_0 + 1 = M·2^d·u`, and the `d`-th output keeps the residue and is `≥ x_0`, then `3^d > 2^{h+d}`, so `x_0 ≥ (2^h − 1)·2^{b(h)} − 1`; sharp in `d` (§2). [proved in note]
  4. Conditional cycle statement: if `g ≥ 2` and `gcd(D, 2^g − 1) = 1`, every state is `−1 mod 2^g − 1` and `min x ≥ (2^g − 1)·2^{b(g)} − 1` (§3). [proved in note under the stated coprimality hypothesis]
- **External inputs:** none. (The note records a literature check: the adjacent-swap exclusion is already in an external preprint, and is deliberately not claimed.)
- **Lean:** none found (searched `Mersenne`, `residue cost`, `odd (x+1)`; `Valley.lean`/`ValleyTrace.lean` concern the valley endpoints of the neighbouring notes, not this identity).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (`check6.py`): claim 1 on 20,000 random windows (no failure); `b(h)` for `h = 2…12` equals the note's table; for `h = 2…6` no seed `≡ −1 mod M` below the threshold keeps the residue and stays `≥` seed through its `d`-th odd step. One terse step: line 58 writes the inequality `M u (2^{h+d} − 3^d) ≤ 2^h − 1` as if `e − 1 = h`; for `e − 1 = jh`, `j ≥ 2`, I checked that `3^d > 2^{h+d}` still follows, so the conclusion stands.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary and numerically confirmed; conditional corollary only.

### Companion-denominator-clock.md (50 lines)
- **Kind:** proof note with exact finite checks.
- **Subject:** For the classical parity-complement map `Ω` on `ℤ_2`: how the reduced denominator of a rational companion `Ω(x_i)` evolves along an integer orbit (the 3-part decreases with even steps, the prime-to-6 part is invariant), and what this says in the trivial basin.
- **Main claims:**
  1. Clock: if `Ω(n) = a/(3^e r)` reduced with `gcd(r,6) = 1`, the reduced denominator after `i` steps is `3^{max(0, e − E_i)}·r`, `E_i` = number of even original steps (§1). [proved in note]
  2. For positive `n`: `n` reaches `{1,2}` ⟺ `Ω(n)` is rational with denominator a power of 3 (§1). [proved in note, using the integral-pair classification]
  3. In the trivial basin the denominator of `Ω(n)` is exactly `3^E`; `Ω(n) ≤ −1/9` outside `{1,2,4}`; `Ω(2^m) = 2^m/3^{m−1} − 1`, so no bound `C n^α` with `α < log₂ 3` on the denominator (§2). [proved in note]
  4. A nontrivial cycle's invariant `r_0` exceeds 245 billion (line 22). [conditional, imported from `Companion-period-bound.md`]
- **External inputs:** Monks–Yazinski (2004) and Edgington for the autoconjugacy `Ω`; claim 4 uses Hercher Cor. 29 + Barina.
- **Lean:** `GlobalClock.lean`: `global_three_clock` (forward clock in numerator form), `companion_odd_count_unbounded`, `power_three_companion_reaches_trivial` (forward direction of claim 2, with the complementary numerator orbit as a hypothesis); `DenominatorClock.lean`: `inverse_odd_numerator`, `inverse_even_numerator`, `forward_odd_clock` and the three-unit lemmas (single steps); `IntegralComplement.lean`: `integral_complementary_iff`. `Ω` itself, reduced denominators, the converse of claim 2 and claim 3 are not in Lean.
- **Manuscript:** restated at line 945 ("Exact denominator clock"), although the note is not named there. That paragraph was audited in `manuscript-L0764-1632.md` (status Partial; re-derived and brute-force checked for `n ≤ 50,000`).
- **Red flags:** none seen on a triage reading; I relied on the manuscript audit's brute-force check of the same statements and did not repeat it. The note says explicitly that `r_0 = 1` is a reformulation of convergence and cannot prove it.
- **Triage class:** Superseded (by manuscript line 945, already audited; Lean partial: `GlobalClock.global_three_clock`, `power_three_companion_reaches_trivial`).
- **Priority for a full audit:** low — same content as an audited manuscript paragraph.

### Companion-denominator-sieve.md (71 lines)
- **Kind:** mixture (finite reduction proved on paper, then an exhaustive computation).
- **Subject:** The complement of a hypothetical nontrivial positive cycle is a positive rational cycle with reduced denominator `r`; for each `r` only finitely many minimal numerators are possible, and an exhaustive run excludes all `r ≤ 10,000`.
- **Main claims:**
  1. `s/k > 5/8` for a nontrivial positive cycle (from minimum ≥ 32); the complementary cycle is positive, primitive of the same period, with constant reduced denominator `r` coprime to 6 and minimum numerator `a` with `gcd(a, 6r) = 1` (lines 5–15). [proved in note]
  2. `(3a + r)^3 > 256 a^3`, hence `a < r` (lines 17–23). [proved in note]
  3. Exhaustive check for `r ≤ 10,000`: 1,512,049 candidates, none survives; so `r > 10,000` (lines 39–55). [computational]
- **External inputs:** none for the bound itself (prior art: Monks–Yazinski, Lagarias 1990, Belaga–Mignotte, acknowledged).
- **Lean:** `CompanionRank.lean`: `integer_cycle_frequency` (`5k < 8s` for an integer cycle with all states ≥ 32), `complementary_cycleOddCount`, `cycle_den_dvd`, `cycle_den_not_three_dvd`, `cycle_odd_state_not_three_dvd` — ingredients of claim 1. The existence/positivity of the companion cycle, claim 2 as stated and the enumeration are not in Lean.
- **Manuscript:** restated at lines 869–873 (and `eq:complementdenom`, 859–867); audited in `manuscript-L0764-1632.md`, where the enumeration was independently re-implemented (1,512,049 candidates, 0 unresolved; breakdown of rejections differs from the note's table only in how the two companions of the known negative cycles are classified).
- **Red flags:** none seen on a triage reading; not re-run by me. The note labels the result a computational corollary and says it is superseded in strength by the analytic bound.
- **Triage class:** Superseded (by `Companion-period-bound.md` and manuscript lines 869–888, already audited and independently recomputed).
- **Priority for a full audit:** low — weaker than the next note's bound and already reproduced by the manuscript auditor.

### Companion-period-bound.md (75 lines)
- **Kind:** proof note with exact finite checks and a conditional numerical corollary.
- **Subject:** For a primitive positive cycle of `T_r(n) = (3n + r)/2 | n/2` with `8t < 3k`: an upper bound on the period `k` that is linear in `r`, obtained by ranking the distinct odd numerators (the `i`-th is `≥ 3i − 2`).
- **Main claims:**
  1. `2^k ≤ (r+3)·3^{t−1}·C(t−1+u, t−1) ≤ (r+3)·4^{t−1+u}`, `u = ⌈r/9⌉` (eq. (1)). [proved in note; Lean-backed]
  2. `2^k < (r+3)^4·2^{8(u−1)}`, i.e. `k < 8u + 4 log₂(r+3) − 8` when `8t < 3k` (eqs. (2)–(4)). [proved in note; Lean-backed]
  3. Corollary: the companion denominator of any nontrivial positive integer cycle exceeds 245,000,000,000 (§2). [conditional]
  4. The stronger claim `r ≥ 2k` is false in general (`T_5`: `1 → 4 → 2 → 1`) (§3). [proved in note]
- **External inputs:** Hercher, J. Integer Seq. 26 (2023) 23.3.5, Corollary 29 (with its 2026 corrigendum) and Barina's verification below `2^71` — only for claim 3. Belaga (2003) is cited as prior art for the minimum-numerator bound.
- **Lean:** `CompanionRank.lean`: `companion_rank_choose_bound` (claim 1, first inequality, for a `T_r`-cycle with pairwise distinct states), `companion_rank_two_pow_bound`, `companion_cycle_period_power_bound` and `companion_cycle_period_bit_bound` (claim 2, with `8t < 3k` as hypothesis `hfreq`), `companion_rank_fails_nonprimitive`, `coprime_six_rank`, `cycle_odd_multiplier_identity`; `companion_denominator_gt_245b_of_integer_cycle` (claim 3 with Hercher's bound as the explicit hypothesis `hHercher`, and with the companion cycle's existence, positivity and primitivity assumed). So claims 1–2 are the Lean statements; claim 3 is an implication from named hypotheses. The older `CompanionBound.lean` took the product bound as a hypothesis.
- **Manuscript:** restated at lines 875–888 (`eq:companionrank`, `eq:companionperiod`); audited (`manuscript-L0764-1632.md`; `INVENTORY.md` §3.14: Verified for the displayed inequalities, Conditional for line 888).
- **Red flags:** none seen on a triage reading. The note's last section says the ranking bridge is "not formalized"; that sentence is out of date (it is now `companion_rank_choose_bound`).
- **Triage class:** Lean-backed (`CompanionRank.companion_rank_choose_bound`, `companion_cycle_period_power_bound`, `companion_cycle_period_bit_bound`); claim 3 is Conditional (Hercher Cor. 29 + Barina).
- **Priority for a full audit:** low — formalized and already audited through the manuscript; only the external premise is unverified.

### Companion-real-window.md (43 lines)
- **Kind:** proof note with exact finite checks.
- **Subject:** Real values of rational companions `Ω(n)` on the trivial basin: exact description of the integers with `−1 < Ω(n) < 0`, and a family showing `Ω` is unbounded below on the basin.
- **Main claims:**
  1. `{n ∈ B : −1 < Ω(n) < 0} = {2^m : m ≥ 3} ∪ {3·2^m} ∪ {5·2^m}` for the actual trivial basin `B` (§1). [proved in note]
  2. `n_j = 2^j(2^{3^{j−1}} + 1)/3^j − 1` lies in `B` with `Ω(n_j) = 2^j(2^m/3^{m−1} − 1) < −2^{j−1}` for `j ≥ 3` (§2). [proved in note]
- **External inputs:** Monks–Yazinski, Edgington (framework only).
- **Lean:** none found for these statements (`GlobalClock.lean` is the different three-primary clock, as the note says).
- **Manuscript:** restated at lines 947–963; audited in `manuscript-L0764-1632.md` (Paper-only; brute force: the window has exactly 42 integers up to 50,000 and equals the stated set; `n_j` checked for `j ≤ 7`).
- **Red flags:** none seen on a triage reading. Restricted to the trivial basin, and the note says so.
- **Triage class:** Superseded (by manuscript lines 947–963, already audited).
- **Priority for a full audit:** low.

### Companion-subgroup-bound.md (96 lines)
- **Kind:** proof note with exact finite checks, a conditional table, and a counterexample to a tempting implication.
- **Subject:** Refinement of the companion-period bound when a divisor `d | r` is known: all numerators lie in one coset of `⟨2,3⟩ ≤ (ℤ/d)^×`, which shrinks the set of admissible residues from `2φ(d)` to `2g` per block of `6d`.
- **Main claims:**
  1. Coset invariance and the count `h = 2g` admissible classes modulo `6d` (§1). [proved in note]
  2. `2^{k+8h} < (r+3)^{4h}·2^{8u}`, `u = ⌈rg/(9d)⌉`; hence `liminf r/k ≥ 9d/(8g)` for fixed `d | r` (§2). [proved in note]
  3. Conditional table: if `23 | r` then `r > 512·10^9`, etc. (§3). [conditional]
  4. Local carry cancellation at a common prime of `D(w)` and `D(1−w)` does not transfer to the complement: two explicit primitive rational examples, `(k,s,p) = (70,44,7)` and `(297,187,23)` (§4). [computational counterexamples]
- **External inputs:** Hercher Cor. 29 + Barina for claim 3 only.
- **Lean:** `TotientBound.lean`: `divisor_rank_factor`, `divisor_period_power_bound` — the arithmetic core (parametric in `h, u`), as the note says. Coset invariance, the CRT count and the cycle-product bridge are not formalized.
- **Manuscript:** restated at lines 898–907 ("Multiplicative-coset refinement"); audited in `manuscript-L0764-1632.md` (Partial; group orders 11, 23, 253 recomputed).
- **Red flags:** none seen on a triage reading. Recomputed one table row by hand: `d = 23`, `g = 11`, `h = 22`, `L = 39`, `u = 27,207,729,469` gives `k < 217,661,839,008`, as stated. The Lean build log quoted in §5 (282 declarations) is historical.
- **Triage class:** Superseded (by manuscript lines 898–907, already audited; Lean ingredient `TotientBound.divisor_period_power_bound`).
- **Priority for a full audit:** low.

### Complementary-cut-prime-sieve.md (241 lines)
- **Kind:** proof note with exact computations.
- **Subject:** In the coordinate `Z = 2x + 1` (positive carry at every step), cutting a closed word at two positions gives `C = P'A + QB'`, `D = QQ' − PP'`; a `p`-adic valuation mismatch between the two arc carries certifies the exact uncancelled `p`-component of the reduced denominator. A counting argument gives a threshold on the number of cuts that guarantees detection.
- **Main claims:**
  1. If `min(v_p(A), d) ≠ min(v_p(B'), d)` for `p^d ∥ D`, then `v_p(gcd(D,C)) = min(v_p(A), v_p(B'))` (eq. (2)), with a factorization-free implementation (§1). [proved in note]
  2. Threshold (3): any pool of more than `φ(p^{g+1})` cuts contains a pair exposing the full `p^{d−g}` component; for `g = 0` even `n = p − 1` cuts suffice (§2). [proved in note]
  3. Balanced version: the detecting pair can be chosen with both arcs of length `≥ ⌊n/(φ(M)+1)⌋` (§3). [proved in note]
  4. `Δ_k = D(Z_k − Z_0)` and `q = D/gcd(D, Δ_k, Δ_{k+1})` for adjacent proper cuts (eqs. (4)–(5)); identities (6)–(7) for integer cycles (§4). [proved in note; (5) is described as an exact reformulation of closure]
- **External inputs:** none.
- **Lean:** `RotationGap.lean`: `rotation_identity`, `scaled_gap`, `gap_iff` — the rotation-gap identity that eq. (4) re-expresses (ingredient). `PrimeCuts.lean`: `gap_step`, `affine` — the `2x + q` coordinate with a positive carry at every step (ingredient; the module's `budget` theorem belongs to another note). The mismatch criterion (2), the threshold (3) and (5)–(7) are not formalized.
- **Manuscript:** not in the manuscript (line 907 concerns the different "local cancellation does not transfer to the complement" examples).
- **Red flags:** none seen on a triage reading. Checked by hand: `C = 2B + D`; the valuation argument for (2); the "no full coset" ordering argument behind (3); examples `001` (`D = 5`, `B = 4`, `C = 13`). The `g = 0`, `n = p − 1` boundary argument and (7) were read but not verified. The note states that every actual integer cycle passes these tests by definition, i.e. this is a detector of non-integral candidates, not an obstruction.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a completeness statement for a necessary test; no claim about cycles.

### Context-order.md (51 lines)
- **Kind:** proof note (finite graph enumeration plus a short argument).
- **Subject:** For a primitive cyclic word with a repeated three-bit factor: comparing the full rotation carries at starts with the same next three bits recovers the reduced denominator `Q` up to at most one factor 5.
- **Main claims:**
  1. `L = Q/gcd(Q, H)` where `H = gcd(D, {2^a − 3^b})` over pairs of equal three-bit contexts (from the rotation identity). [proved in note, via `Rotation-gap.md`]
  2. Theorem: `H ∈ {1, 5}`; `H = 5` only for cyclic concatenations using both `001` and `00111`, and then `Q ∤ 5`. Hence `L = 1` ⟺ the word gives a positive integer return; exact recovery when `s/n ≥ 3/5` (lines 11–17). [proved in note; the circuit enumeration (19 simple circuits, 142 intersecting pairs) is computational]
  3. Example `00100111`: `D = Q = 175`, `L = 35` (the loss can occur). [computational]
- **External inputs:** none.
- **Lean:** `RotationGap.lean`: `rotation_identity`, `scaled_gap`, `scaled_gap_iff`, `gap_iff` — the algebraic step behind claim 1 (ingredient). The graph enumeration and the exceptional-case argument are not formalized (the note says so).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (`check_context.py`): for all 26,138 primitive words of length 3–14 with `D > 0` and a repeated three-bit factor, `H ∈ {1,5}`, `L = Q/gcd(Q,H)`, `L = 1 ⟺ Q = 1`; in the 46 cases with `H = 5`, `Q ∤ 5` and `s/n < 3/5`; `00100111` gives `D = Q = 175`. The connectedness argument (lines 21–37) that reduces all words to pairs of intersecting simple circuits was read, not verified. The note states that this is a test for a proposed word and proves no non-vanishing for all nontrivial words.
- **Triage class:** Paper proof, not audited (Lean-backed ingredient: `RotationGap.gap_iff`).
- **Priority for a full audit:** low — small exact statement, confirmed exhaustively to length 14.

### Critical-growth-distortion.md (101 lines)
- **Kind:** proof note with executed finite checks.
- **Subject:** (a) For a fixed-denominator lattice orbit with distinct nonzero states, the real size `R_N` differs from the homogeneous multiplier `3^{s_N}/2^N` by a factor `exp(O_q(√N))`; (b) for a positive integer orbit with distinct states, `x_0 M_N ≤ x_N ≤ (64/27) x_0 M_N (N+1)^{1/9}` and counting consequences for low-multiplier times.
- **Main claims:**
  1. `|log(R_N/R_0) − log M_N| ≤ 2√2·q·√N + B·log(3q)` (eq. (1)). [proved in note; Lean-backed]
  2. For non-eventually-periodic rational lattice orbits the lower/upper exponential growth rates equal the homogeneous rates (corollary of §1). [proved in note; Lean-backed]
  3. `x_0 M_N ≤ x_N ≤ C x_0 M_N (N+1)^{1/9}`, `C = 64/27` (eq. (4)). [proved in note; Lean-backed]
  4. `max_{i ≤ N} M_i ≥ (N+1)^{8/9}/(C x_0)`; `#{i ≤ N : M_i ≤ A} ≤ C x_0 A (N+1)^{1/9}`; density-zero statement (eqs. (5)–(7)). [proved in note; Lean-backed]
- **External inputs:** none.
- **Lean:** `GrowthDistortion.lean`: `growth_distortion` (claim 1 with the same constants), `lowRadiusCount_le`, `sum_inv_height_le`, `rational_point_liminf_log_norm`, `rational_point_limsup_log_norm` (claim 2). `CriticalScarcity.lean`: `collatz_two_sided_bound` (claim 3), `collatz_max_multiplier`, `collatz_low_multiplier_count`, `collatz_low_surplus_density_zero` (claim 4). These are the note's statements (checked against the source of both modules and `INVENTORY.md` §§3.16–3.17). The note's own last section ("NO new Lean declarations") predates the formalization.
- **Manuscript:** `thm:growthdistortion` (lines 307–324) and `cor:criticalscarcity` (lines 326–340); both audited and classed Verified.
- **Red flags:** none new. The wording "on a hypothetical nonperiodic positive integer orbit" (line 68) must be read as "an orbit with no repeated state", exactly as `INVENTORY.md` (table row for line 339) records for the manuscript; in the note the standing hypothesis "x_0,…,x_N are all distinct" makes this clear. The note says the result does not rule out a critical or supercritical divergent orbit.
- **Triage class:** Lean-backed (`GrowthDistortion.growth_distortion`, `rational_point_liminf_log_norm`; `CriticalScarcity.collatz_two_sided_bound`, `collatz_max_multiplier`, `collatz_low_multiplier_count`, `collatz_low_surplus_density_zero`).
- **Priority for a full audit:** low — already kernel-checked and audited through the manuscript.

### Critical-zero-returns.md (286 lines)
- **Kind:** mixture (explicit counterfamily with exact certificates; one restricted positive result).
- **Subject:** Pairs and triples of integer trajectories whose shifted values stay in fixed proportions (`X_i = 3^{b−a_i} w`) through arbitrarily many "proportional return" blocks at the critical even density. Shows that equal-clock packing arguments cannot exclude such close clusters when the starting height is free; and that any single orbit realizing one of the constructed row words with `t ≥ 3` return blocks must drop below its start.
- **Main claims:**
  1. Two explicit proportional returns: `a = (0,1)`, `l = 12`, `e = 8`, carries 13797, 4599; `a = (0,1,3)`, `l = 28`, `e = 12`, carries in ratio 27 : 9 : 1; minimal budgets 8 and 12 for these configurations by exhaustive search (§1). [proved in note for the examples; minimality computational]
  2. Counterfamily: for every `t` there are common integer lifts of the padded words of length `L` with exactly `E = ⌈βL⌉` evens, all rows in a common multiplicative band of ratio `< 1000` (pair) / `< 2200` (triple), all states distinct (§§2–3). [proved in note; band constants from the checker]
  3. For any one of these row words with `t ≥ 3`, realized by a positive trajectory with distinct macro-start states, the trajectory drops strictly below its starting value; in particular no primitive cycle has such a word starting at its minimum (§4). [conditional for `t ≥ 40`; exact check for `3 ≤ t ≤ 39`]
- **External inputs:** Lagarias, *Ternary expansions of powers of 2*, Lemma 2.2(i), eq. (2.4) (`|log_3 2 − p/q| ≥ 1/(1200 q^{14.3})`), used for claim 3 when `t ≥ 40`. Lagarias (1985) for the affine realization lemma.
- **Lean:** none found for this note (searched `zero return`, `proportional`, `Joint-sparse`; `SparseCarry.lean` and `MergedEndpoint.lean` concern other notes of the sparse-clock series). The affine realization in an unshifted coordinate is `ResonantClosure.realize_endpoint`.
- **Manuscript:** not in the manuscript. The same Lagarias bound is used for mechanical-factor budgets at lines 4325 and 4367.
- **Red flags:** none seen on a triage reading. Tested: the five return words have the stated lengths, even counts and carries (13797 = 3·4599; 433881603·27 = 11714803281, ·9 = 3904934427); suffix carries (217, 729) and (1121, 2145, 8289); `2^{228} > 1890000·2000^{15}` and `2^6·40^{15} > 41^{15}`; the chain `1 − λ ≥ λ log(1/λ) > 1/(1800 L^{14})` by hand. Not checked: the dead-budget searches, the band constants `c, C`, inequality (1). Wording to watch: line 239 "A full primitive cycle with this word is excluded" is a statement about these specific constructed words only; the note says so in the next sentence.
- **Triage class:** Conditional (Lagarias Lemma 2.2(i) for claim 3 at `t ≥ 40`); claims 1–2 are a paper proof with computed certificates.
- **Priority for a full audit:** medium — the counterfamily is a useful negative result that limits a whole line of argument (packing at critical density); worth one careful reading.

### Cycle-actual-primes.md (181 lines)
- **Kind:** proof note (elementary, quadratic characters) with arithmetic checks.
- **Subject:** On a nontrivial positive integer cycle of the odd map `2^{e_i} x_{i+1} = 3x_i + 1`: a Jacobi-symbol character `χ_c` (`c ∈ {2,3,6}` chosen from the parities of `N, s` after removing common powers of two) is read off the neighbouring exponents; states with `χ_c = −1` carry a prime of odd multiplicity that cannot divide `D_0 = 2^n − 3^t`.
- **Main claims:**
  1. Character formulas (2) for `χ_3(x_i)`, `χ_2(x_i)` in terms of `e_{i−1}, e_i, e_{i+1}`. [proved in note]
  2. Theorem: at least `⌈log_α(1 + (α−1)q/log₂(m+1))⌉` distinct states have `χ_c = −1` (`q = 2s − N`, `α = log₂ 3`); one of them is `M` or one of the two odd states before it (§§1–2). [proved in note]
  3. Each such state has a prime `p` of odd multiplicity with `χ_c(p) = −1`, and `p ∤ D_0`; if `N` or `s` is odd, `p ∤ D`; if both are even, `p | D` only through the factor `F_j`, `j = v_2(p − 1) ≤ h` (§3). [proved in note]
  4. Refinement when both counts are even using `χ_{−c}` (§4). [proved in note; not checked in detail]
- **External inputs:** none (quadratic reciprocity, Euler's criterion).
- **Lean:** none found (no Jacobi/Legendre symbol is used anywhere in `lean/ColoredCarry`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked by hand: both formulas of (2) against residues modulo 12 and 8; `q > 0` from `2^N = Π(3 + 1/x_i) < 4^s`; "the minimum starts a run". Not checked: the geometric-series count behind (1) and the peak-neighbourhood case analysis. The note states that the tests construct or exclude no cycle, and that primes are counted with possible repetition across states.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — self-contained and elementary; nothing depends on it.

### Cycle-arc-extension.md (318 lines)
- **Kind:** computer-assisted proof note.
- **Subject:** One of the two overlapping arguments behind the headline of the "Cycle" series: a hypothetical cycle with minimum `m ≥ 2^71` must have more than `s/100000` odd states above `R·m`, for `R` from 4.42 to 5.05, when `s` is above a stated threshold. Method: split each incoming path into four pieces, apply Hölder to a Fejér-kernel count of words landing in a short interval, and bound fourth moments by "energies" of numerator differences and continued-fraction spacing.
- **Main claims:**
  1. Theorem (table, lines 15–23): if `m ≥ 2^71` and (`s ≤ 2^16384` or `m ≤ 2^32781`), then `H_R > s/100000` for `R = 4.42` (`s ≥ 2^110`), 4.50 (`2^250`), 4.60 (`2^350`), 4.70 (`2^600`), 4.80 (`2^1400`), 5.00 (`2^3000`), 5.05 (`2^8192`). [computational, resting on paper steps from four other notes]
  2. Population bound (1) for the number `Z` of surviving references in a phase cell. [sketch; imported from `Cycle-phase-refine.md` §4]
  3. Hölder inequality (3) `(289/400) Z ≤ Π U_j^{1/4}` and the fourth-moment expansions (4)–(5). [proved in note; not checked in detail]
  4. Energy recursion for long subwords (§3) and the refined kernel bound (§5). [proved in note / implemented in the checker]
- **External inputs:** Barina (`m ≥ 2^71`); internally `Cycle-four-band.md` §§1–2, `Cycle-phase-pair.md` §§2, 4, `Cycle-phase-refine.md` §4, `Cycle-product-band.md` (the bound `m ≤ 4115 s²` for `s ≤ 2^16384`, which itself needs the continued fraction of `log₂ 3` to that height).
- **Lean:** none found (no module names any `Cycle-*` note; searched `H_R`, `fourth moment`, `Hölder`).
- **Manuscript:** not in the manuscript (no statement about the ratio of the largest odd state to the minimum at these thresholds).
- **Red flags:** unconfirmed concern (not an error): the theorem is an explicit quantitative statement about all cycles in an astronomically large range, and its proof is a chain "paper lemma → integer checker" across five unaudited notes; the checker (`experiments/cycle_arc_extension.py`) was not run or read. Tested only: `P/2^40 < log₂(3/2) < (P+1)/2^40` for `P = 643173071355`, and the displayed error inequality of §1 (`5.3·10^-8 < 1.55·10^-6`).
- **Triage class:** Conditional (Barina `2^71`; unaudited checker and predecessor notes).
- **Priority for a full audit:** high — carries the long-period half of the series' headline claim (`H_{4.42} > s/100000`).

### Cycle-block-rigidity.md (227 lines)
- **Kind:** proof note with exact checks.
- **Subject:** If one least positive integer cycle of the odd map is cut into consecutive blocks, each with at most `L` odd inputs and at least `E` halvings, `2^E > 3^L`, then the block boundary states have range `< 2^{E−1}`; consequently no block word occurs twice in the partition. Further exact divisibility tests when all blocks have equal counts.
- **Main claims:**
  1. Theorem: `max b_j − min b_j < 2^{E−1}`; each block occurs only once (lines 11–19, proof §§1–2). [proved in note]
  2. Open-path version: along any finite path of such blocks with distinct starts, every later boundary is less than `2^{E−1}` above every earlier one (§3). [proved in note]
  3. For `k ≥ 2` exact blocks: `max C_i − min C_i ≥ (U+V)·H`; for two blocks `C_0 − C_1 = (U+V)(b_1 − b_0)` (§4). [proved in note]
  4. Half-turn identities `C_0 ± 2^d C_1 = (U ∓ V)(u ± v)` when `s = 2L`, `N = 2E` (§5). [proved in note]
- **External inputs:** none.
- **Lean:** none found (searched `block`, `rigidity`; `Overlap.lean` is the neighbouring `Cycle-self-overlap` material, not this theorem).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked by hand: the generating-function recursion for `P_j`, the example `L = 3`, `E = 5` (`S = 188`, `2A − 1 + S/U = 9.375`), the path `823 → … → 587` (exponents `1,1,3,1,1,3`, starts differ by 128), `(1,3)`/`(3,1)` constants 5 and 11. Tested claim 2 on all odd starts below 20,000 for twelve pairs `(L,E)` (`check_rigidity2.py`): no violation, but the test is weak — on real trajectories every admissible block path was strictly decreasing, so the bound was never approached. Unconfirmed concern: inequality (1) ("the possible words give a finite sum, and integrality limits the number of times that sum can be used") is the heart of the proof and I did not verify the accounting of rises step by step.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — a clean unconditional structural theorem about cycles (no size hypothesis), short enough to audit fully.

### Cycle-bridge-results.md (178 lines)
- **Kind:** index or plan (summary of the first group of "Cycle" notes), with one corollary proved in place.
- **Subject:** Summarizes what the power-transfer arguments (`Cycle-depth-growth`, `Cycle-minimum-return`, `Cycle-target-position`, `Cycle-ternary-extension`, `Cycle-four-band`, `Cycle-phase-pair`, `Cycle-height-packing`) give for a cycle with `M ≤ 4m`, and explains why a persistent prime-power disagreement between a powered integer and a cycle state does not contradict closure.
- **Main claims:**
  1. Corollary: if `M ≤ 4m` and (`s ≤ 2^16384` or `m ≤ 2^32781`), there are cycle states `u, z` and a prime power `p^e | u`, `p ≥ 5`, such that for all `L ≥ 5`, `K ≥ 2` some odd power `u^j ≡ z (mod 2^L 3^K)` while `T^i(u^j) ≢ T^i(z) (mod p^e)` for `0 ≤ i ≤ L` (lines 50–88). [proved in note, given `Cycle-four-band.md` and `Cycle-ternary-extension.md`]
  2. "Why closure remains open": `T^N(u^j) − z = (3^s/2^N)(u^j − z)`, so the mismatch is compatible with exact closure (lines 113–121). [proved in note]
  3. Under `m ≥ 2^71` and the size range, a cycle with `M ≤ 4m` leaves 31 candidate pairs `(s,N)`, all with `s < 2^76`, and needs more than `s/4000` odd visits above `3.65m` (lines 123–141). [summary of other notes; computational]
- **External inputs:** Barina (`m ≥ 2^71`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested: the two-row example (275 → 413 → 620 → 310 → 155 → 233 → 350 → 175 → 263), `155^15 ≡ 275 ≡ 83 (mod 192)`, differences modulo 31 equal `4,6,9,20,10`, and 155 first drops below itself at step 40 (value 122). The corollary's arithmetic (`24g ≤ |u − z| ≤ 3m` ⇒ both quotients ≥ 11 ⇒ a prime with `v_p(u) > v_p(z)`) checked by hand. The note is careful that the surviving 31 pairs are "specific to these tests" with "no existence assertion", and is later overtaken by `Cycle-closure-results.md` (which reports all 31 excluded).
- **Triage class:** Index or plan (superseded as a status summary by `Cycle-closure-results.md` and `Cycle-generalization.md`).
- **Priority for a full audit:** low — a summary; audit the notes it points to instead.

### Cycle-depth-eight.md (186 lines)
- **Kind:** computer-assisted proof note (extension of `Cycle-drop-bridge.md`).
- **Subject:** Extends the "power split" theorem of `Cycle-drop-bridge.md` from minimum depth `D = v_2(m+1) ≤ 7` to `D ≤ 8`, by bounding the odd count of a shortest depth-eight block through a count of repeated parity prefixes below a given height.
- **Main claims:**
  1. If depth eight occurs and all lower depths are uniform, a shortest depth-eight block starting at `y` ends with a true first drop, with explicit bounds on its odd count in three ranges of `y` (table, lines 17–22). [computational with paper argument]
  2. `k_8 ≤ 1530·(9 − h)·H_h` with prefix counts `H_5, H_6` from a profile recurrence (lines 97–134). [proved in note; counts from the certificate]
  3. Consequence: avoiding the power split forces `m ≡ −1 (mod 512)` (lines 24–35). [conditional on 1 and on `Cycle-drop-bridge.md`]
- **External inputs:** Barina (`m ≥ 2^71`, stated as a hypothesis).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading; the bookkeeping of the parse tree (charging odd inputs to nodes, the "subset estimate") was read, not verified, and the certificate was not run. The note states that the argument "does not rule out the cycle itself".
- **Triage class:** Superseded (by `Cycle-depth-nine.md`, `Cycle-depth-ten.md` and, in its size range, `Cycle-depth-growth.md`; still used by them for notation and the depth-eight bound).
- **Priority for a full audit:** low — an intermediate step; audit only together with `Cycle-drop-bridge.md` if that chain is audited.

### Cycle-depth-nine.md (158 lines)
- **Kind:** computer-assisted proof note (extension).
- **Subject:** Same as depth eight, for `D ≤ 9`; new device: count odd inputs only up to the first possible escape from the interval `[y, 41y)`.
- **Main claims:**
  1. If depth nine occurs and all lower depths are uniform, a shortest depth-nine block gives a true first drop; the same holds for every integer start `≥ 2^120` sharing the block's decisions (lines 13–17). [computational with paper argument]
  2. Universal time bound `t ≤ 1.68·10^39` for a first split at depth nine (line 23). [computational]
  3. Avoiding the split forces `m ≡ −1 (mod 1024)`; "this conclusion still permits a cycle" (lines 26–34). [conditional on 1]
- **External inputs:** Barina (`m ≥ 2^71`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading; not checked in detail (tables of `H_j`, the bounds `K`, and the "distinctness for copied words" paragraph at lines 142–158).
- **Triage class:** Superseded (by `Cycle-depth-ten.md`; subsumed in its size range by `Cycle-depth-growth.md`).
- **Priority for a full audit:** low.

### Cycle-depth-ten.md (105 lines)
- **Kind:** computer-assisted proof note (extension).
- **Subject:** Same, for `D ≤ 10`, bounding only the starting values of the high-depth nodes that are counted (interval `[y, 8y)`).
- **Main claims:**
  1. If depth ten occurs and every lower depth is uniform, a shortest depth-ten block gives a true first drop, also for all starts `≥ 2^120` sharing its word; its length is `< 2^242` (lines 5–9). [computational with paper argument]
  2. Hence the power split holds whenever `v_2(m+1) ≤ 10`, with `t < 2^242`; avoiding it requires `m ≡ −1 (mod 2048)` (lines 11–20). [conditional on 1]
- **External inputs:** Barina (`m ≥ 2^71`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading; not checked in detail. No period cutoff is used here, which is the stated advantage over `Cycle-depth-growth.md`.
- **Triage class:** Conditional (Barina `2^71`; unaudited certificates of the depth chain).
- **Priority for a full audit:** low — final step of the depth chain; its conclusion (a dichotomy "power relation or `m ≡ −1 mod 2048`") excludes nothing.

### Cycle-depth-growth.md (464 lines)
- **Kind:** computer-assisted proof note.
- **Subject:** The "power split" at arbitrary depth of the minimum, in a bounded size range: counting prefixes of block words within one fixed profile (bound `(99/80)^l` independent of depth), converting them into a bound on the number of small inputs in a block, and hence showing a shortest block gives a true drop.
- **Main claims:**
  1. Theorem (lines 9–20): if `m ≥ 2^71` and (`s ≤ 2^16384` or `m < 2^16500`), the cycle has two distinct odd states `x, y` at the same depth `2 ≤ d ≤ d(m)` and an odd `u`, `3 ≤ u < 2^{t−d}`, `t < N`, with `x^u ≡ y (mod 2^t)`, `x ≢ y`, `τ(x) > t`, `τ(y) = τ(x^u) = t`. [computational with paper argument]
  2. Recursive bounds (2) on the numbers `A_i, B_i, H_i` of block words and child lists, valid at all sizes by induction from a finite check to `2K = 800` (§2). [proved in note; base cases computational]
  3. Prefix bound `R^l`, `R = 99/80`, for any profile and depth (§3); visit bound (3) `C_l ≤ 6P(l)R^l` (§4). [proved in note; not checked in detail]
  4. A block of at most `2^16384` odd inputs read at any start `≥ 2^71` gives a true first drop (§5), using `δ(k) > 1/(8230k)` for `k ≤ 2^16384`. [computational: continued fraction of `log₂ 3` to that height, from `Cycle-product-band.md`]
- **External inputs:** Barina (`m ≥ 2^71`); internally `Cycle-drop-bridge.md` §2, `Cycle-product-band.md` (continued-fraction certificate), `Cycle-visit-count.md` (drift bound, for the range `m < 2^16500`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading; this is the longest and most intricate note of the depth chain and was read once, not verified (in particular the three-case induction for (2) at lines 107–129 and the prefix tables of §4). The note states plainly that `x^u` need not be on the cycle and that the theorem does not exclude a cycle; the case `s > 2^16384` and `m ≥ 2^16500` is declared open.
- **Triage class:** Conditional (Barina `2^71`; unaudited checker and predecessor notes).
- **Priority for a full audit:** medium — a long inductive counting argument whose finite base is a script; used by `Cycle-bridge-results.md`, `Cycle-minimum-return.md`; its conclusion is a weak structural statement.

### Cycle-drop-bridge.md (297 lines)
- **Kind:** computer-assisted proof note (base of the depth chain).
- **Subject:** For a cycle with `m ≥ 2^71`: blocks ending at the first negative "margin" `kα − t`; if every depth `≤ D = v_2(m+1)` were uniform (same block length at all starts of that depth) the minimum would drop; so some depth is non-uniform, which yields two cycle states of equal depth with different first-drop times and an odd power of one congruent to the other modulo `2^t`.
- **Main claims:**
  1. Theorem (§1): if `D ≤ 10` there are distinct odd cycle states `x, y` of the same depth `2 ≤ d ≤ D`, odd `u` and `t < 2^242` with `x^u ≡ y`, `x ≢ y (mod 2^t)`, `τ(x) > t`, `τ(y) = τ(x^u) = t`; otherwise `m ≡ −1 (mod 2048)` and `(M+1)/(m+1) ≥ (3/2)^{10}`. [proved here for `D ≤ 7` with a certificate; `D = 8, 9, 10` in the three extension notes]
  2. Shortest-block decomposition into lower-depth children (§2) and the finite list recurrence with maximal odd counts 3, 10, 41, 1,477, 259,232, 3,523,136,465 (§3). [proved in note; lists counted by the certificate]
  3. Every `1 ≤ k ≤ 2^36` has `n(k)/k ≥ 10439860591/6586818670 > α + 2^{-72}`, so a first negative margin is a true drop for starts `≥ 2^71` (§4). [proved in note]
  4. If no two states of equal depth have different actual first-drop times, the first peak after the minimum is the global peak and `M + 1 = (3/2)^{D−1}(m+1)` (§5). [proved in note; not checked in detail]
- **External inputs:** Barina (`m ≥ 2^71`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested: `103768467013/65470613321 < α < 10439860591/6586818670`, cross determinant `−1`, denominator sum `> 2^36`, gap above `α` exceeds `2^{-72}`; `n(3) = 5`, `n(5) = 8`, `n(41) = 65`, `n(1277) = 2024`, `n(126803) = 200978`; `⌊β/(200978/126803 − α)⌋ = 3,522,877,232`; the depth-two example (`11^3 ≡ 3 mod 16`); the odd-power identity `v_2(x^a − 1) = d + v_2(a)`. One small discrepancy with the table of §3: I get `min_{i ≤ 1477} n(i)/i = 1539/971`, not `2024/1277` (1539/971 = 1.584964 is smaller than 2024/1277 = 1.584965); the table's column is labelled "at any positive depth so far", i.e. a minimum over the counts that actually occur as child sizes, so this is probably a difference of definition, not an error — unconfirmed. The note's §6 explains why the result gives no contradiction.
- **Triage class:** Conditional (Barina `2^71`; unaudited certificates).
- **Priority for a full audit:** medium — base of a six-note chain; elementary enough to audit; conclusion is explicitly not an exclusion.


### Cycle-closure-results.md (122 lines)
- **Kind:** index or plan (a status summary of the `Cycle-*` series, with a reproduction command list).
- **Subject:** Summarises the computer-assisted necessary conditions for a positive integer cycle with minimum `m >= 2^71` in a bounded size range, as they stood before `Cycle-generalization.md`.
- **Main claims:**
  1. If `m >= 2^71` and (`s <= 2^16384` or `m <= 2^32781`) then `H_4 > s/1000`, `H_4.1 > s/100000`, and for `s >= 2^800` (resp. `2^2100`) `H_4.2` (resp. `H_4.25`) `> s/100000`; "in particular `M > 4.1m`" (lines 11-27). [computational; proofs are in Cycle-height-improve, Cycle-rare-band, Cycle-minimum-extension, Cycle-phase-refine, Cycle-reverse-norm, not here]
  2. All 31 candidate `(s,N)` pairs of `cycle_phase_pair.csv` for cycles confined to `[m,4m]` are excluded by a residue count (lines 29-41; proof in Cycle-residue-arc, outside this batch). [computational]
  3. For `m >= 2^71`, `s >= 256`, every prime `p >= 5`, `k >= 1`: the fraction of states divisible by `p^k` is at most `min(1/2, 2.35/(k log2 p))` (lines 66-73; proof in Cycle-unrestricted-primes, outside this batch). [sketch here]
  4. `gcd(s,N) = 1` whenever `M < 9m+2`, `m > 1`, with no size cutoff (lines 94-98; proof in Cycle-period-divisors). [sketch here]
- **External inputs:** Barina's verification below `2^71` (linked, line 12); everything else is internal notes and checkers.
- **Lean:** none found (no Lean module names any `Cycle-*` note; Grep for excursion / height-count terms in `lean/ColoredCarry/*.lean` found nothing relevant).
- **Manuscript:** not in the manuscript (Grep for `4.1m`, `H_4`, the 31-pair list found nothing). Superseded as a headline summary by `Cycle-generalization.md` (threshold 4.42 instead of 4.1), but it is the only summary of rows 4m / 4.1m / 4.2m / 4.25m.
- **Red flags:** none seen on a triage reading. The note is explicit (lines 119-122) that the arguments are not formalized or peer reviewed and that cycles are not excluded. I ran none of the nine listed checkers.
- **Triage class:** Index or plan.
- **Priority for a full audit:** low as a document; the claims it summarises inherit the priority of their source notes (Cycle-height-improve, Cycle-minimum-extension, Cycle-phase-refine in this batch; Cycle-rare-band, Cycle-residue-arc, Cycle-reverse-norm outside it).

### Cycle-energy-average.md (149 lines)
- **Kind:** proof note (modification of sections 2-4 of Cycle-fourth-moment) with an exact checker.
- **Subject:** An ineffective asymptotic theorem: a cycle with very few visits above `5m` (or `5.1m`) must have a minimum larger than a power of `s` slightly above 2, hence an exceptionally good approximation `N/s` to `log2 3`.
- **Main claims:**
  1. For all sufficiently large `m` (threshold ineffective): `H_5 <= s/10^6` implies `m > s^2.02` and `0 < N/s - log2 3 < 1/(2 s^2.02)`; `H_5.1 <= s/10^6` implies the same with exponent `2.001` (lines 7-20). [sketch: depends on sections 5-7 of Cycle-fourth-moment and on the p-adic Subspace Theorem there]
  2. Units are a free `B` or `A_j` (`j = 1,2,3`), longest length 11, with 3, 8, 30, 112 words (lines 38-48). [proved in note, short]
  3. Energy recursion `F(Pu,r)` and `E(P) = F(P,0)` (lines 72-86). [proved in note]
  4. `limsup log s / log m <= (V + 4 beta (H_2*(d) + d(11 + D/4)))/(3 alpha)` with upper rates `0.49466591` (R=5) and `0.49959923` (R=5.1) (lines 117-145). [computational, from `experiments/cycle_energy_average.py`]
- **External inputs:** the p-adic Subspace Theorem (via Cycle-fourth-moment; ineffective); uniform distribution of an irrational rotation. No verification limit is used.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Quoted in `Cycle-generalization.md` lines 76-83.
- **Red flags:** none confirmed. Tested: `log2(5/4) = 0.3219` and `log2(5.1/4) = 0.3505` are below `0.36`; `beta = 0.58496 > 0.58`; `e < 1 - beta` and `e < 3 gamma`; `130741008065886800 < 398562100^2`; `0.49466591 * 2.02 = 0.99923 < 1` and `0.49959923 * 2.001 = 0.99970 < 1`. The margins in the last two products are 8e-4 and 3e-4, so the theorem's exponents depend on the last digits of a computed integral that I did not recompute (checker not run). Unconfirmed concern: section 3 (lines 106-116) handles phase perturbation and uniform distribution in three sentences; not checked in detail.
- **Triage class:** Conditional (p-adic Subspace Theorem, through the unaudited Cycle-fourth-moment; ineffective).
- **Priority for a full audit:** medium. Asymptotic, ineffective, not used by manuscript or Lean; thin numerical margins and a dependence on another unaudited note.

### Cycle-excursion-cost.md (227 lines)
- **Kind:** proof note with an exact checker (computer-assisted).
- **Subject:** A prefix-code (Kraft inequality) counting argument over one cycle: too large an average of `m/x_i` would leave too few distinct incoming words for the low visits. Gives an upper bound on the mean reciprocal height and lower bounds on the fraction of odd states above `Rm` for `R` between 2 and 2.5.
- **Main claims:**
  1. If `m >= 2^71` and `m < 4115 s^2` then `(1/s) sum m/x_i < 0.679` and `0 < m(N/s - log2 3) < 0.327` (lines 12-18). [computational: paper argument plus `experiments/cycle_excursion_cost.py`]
  2. Under the same hypotheses `H_R/s` exceeds 10.5%, 8.1%, 5.9%, 5%, 4.1%, 3.2%, 2.4%, 1.6%, 0.9% for `R = 2, 2.1, 2.2, 2.25, 2.3, 2.35, 2.4, 2.45, 2.5` (lines 22-32). [computational]
  3. The size hypothesis `m < 4115 s^2` holds for `s <= 2^16384` by Cycle-product-band sections 3-4; for `m <= 2^32781`, `s > 2^16384` the conclusions hold directly (lines 34-37, 149-150). [sketch; relies on Cycle-product-band]
  4. Distinct low endpoints have distinct descriptions (lines 81-92). [proved in note]
- **External inputs:** Barina's verification below `2^71` (through the hypothesis `m >= 2^71`); internal: Cycle-phase-pair section 1 (the 665-point grid), Cycle-product-band sections 3-4, Cycle-width-structure (outside this batch).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Tested by hand and by script: `1/128 + 2^20 * 2^-72 < 1/125`; `4 ln2 /125 = 0.0222 < 1/40`; `n >= 41` from `m >= 2^71`; `log s > 0.7 n` from `4115 s^2 > 80 * 3^(n-1)` for `n >= 41`; the reduction of (3) to `0.7 - 8/41 - U`; all ten table rows `(0.7 - 8/41 - U)/lambda` (0.04466, 0.1053, 0.0811, 0.0591, 0.0501, 0.0415, 0.0329, 0.0247, 0.0165, 0.0098) exceed the stated fractions; `(1+1e-4)(1/(2 ln 2) + 1/1330) = 0.7222 < 0.723`; `0.679/(3 ln 2) = 0.3265 < 0.327`. Not checked: the ten `U` values (checker not run) and the claim (line 127-128) that the per-step bounds depend only on the actual arrival phase.
- **Triage class:** Conditional (Barina's `2^71`; also the unaudited checker and Cycle-phase-pair / Cycle-product-band).
- **Priority for a full audit:** medium. Self-contained and checkable; not used by manuscript or Lean.

### Cycle-generalization.md (134 lines)
- **Kind:** index or plan (the current headline summary of the `Cycle-*` series).
- **Subject:** States the strongest effective necessary condition of the series and lists the asymptotic and structural results, each with a pointer to its proof note.
- **Main claims:**
  1. If `m >= 2^71` and (`s <= 2^16384` or `m <= 2^32781`) then `H_4.42 > s/100000`; higher thresholds up to `5.05m` for `s >= 2^250 ... 2^8192` (lines 11-29). [computational; proofs in Cycle-expanded-difference (`s <= 2^111`) and Cycle-arc-extension (`s >= 2^110`)]
  2. For sufficiently large `m` (ineffective): `H_5.1 > s/10^6` or `m > s^2.001` with `0 < N/s - log2 3 < 1/(2 s^2.001)` (lines 76-83; proof in Cycle-energy-average). [sketch here]
  3. `liminf M/m >= 3.116822978...` as `m -> infinity` (lines 84-87). [sketch here; conditional on a 2026 preprint, see External inputs]
  4. For `3x +- 1`, each state misses at least `30.817...% - o(1)` of the distinct primes used on the cycle as `M -> infinity` (lines 89-93; proofs in Cycle-prime-growth, Cycle-prime-multiscale). [sketch here]
  5. Reconstruction: `s`, `N` and the ranks and layers of visits above `4m` determine the successor permutation (lines 63-72; proof in Cycle-order-extension). [sketch here]
- **External inputs:** Barina's verification below `2^71`; the p-adic Subspace Theorem (ineffective); "Chudnovsky's recent preprint, Theorem 11.1" cited as arXiv:2610.28079 (line 84-85) for claim 3.
- **Lean:** none found.
- **Manuscript:** not in the manuscript (Grep for `4.42`, `Chudnovsky`, `H_4`, `H_5` found nothing).
- **Red flags:** (a) line 84-86: claim 3 rests on an arXiv preprint dated October 2026 that I could not inspect; its existence, the statement of Theorem 11.1 and whether it is refereed are unverified here (see the Cycle-fourth-moment entry). Unconfirmed concern. (b) The headline claim 1 is a chain of two long computer-assisted notes plus their predecessors, none audited, and I ran neither checker. Not an error, but it is the single strongest statement in this batch. (c) Line 7-9 states plainly that the existence of a nontrivial cycle is left open; no overclaim seen.
- **Triage class:** Index or plan.
- **Priority for a full audit:** medium as a document (it is where an outside reader would start); the audit effort belongs to Cycle-expanded-difference and Cycle-arc-extension (both high).

### Cycle-expanded-difference.md (238 lines)
- **Kind:** proof note with a certificate (computer-assisted; Python arc checker plus C++ difference checker).
- **Subject:** The short-period half of the headline bound of the series: if too few odd states exceed `4.42m`, two visits in a short height interval share a past word, their difference is `3^o k` for a bounded `k`, and no such difference survives every allowed future.
- **Main claims:**
  1. For `m >= 2^71` and `s <= 2^111`: `H_4.42 > s/100000` (lines 12-15). [computational: sections 1-4 plus a C++ enumeration of 2,724,511,872 initial differences over 141 period ranges]
  2. Marked cuts are never adjacent because `min(Q mod P, P - Q mod P) > 0.29 P`, so each unit is one block or a 2,3 pair, and the eight-word list of length 5 covers both block orders and the shifted decision (lines 66-117). [proved in note; uses Cycle-four-band sections 1-2 and Cycle-phase-refine section 1]
  3. Under `H_4.42 <= s/K` the surviving reference population in the arc exceeds `s((50000w - P)/(50000Q) - B/K)`, forcing two references with the same past word and difference `d = 3^o k`, `1 <= k <=` an explicit bound (lines 119-149). [sketch: imports the arc population and diameter bounds of Cycle-phase-pair section 2 and the determinant ranges of Cycle-height-improve section 4]
  4. The separation test needs `R < 4.5` (lines 82-88). [proved in note, one line]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-four-band, Cycle-phase-pair, Cycle-phase-refine, Cycle-height-improve (all in this batch, none audited).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Quoted as the `s <= 2^111` half of the headline in `Cycle-generalization.md` lines 34-38.
- **Red flags:** none confirmed. Tested: `(221/200)^10000 < 2^1441` exactly (`log2(221/200) = 0.144046`, margin 5e-5); `min(Q mod P, P - Q mod P)/P = 0.290489 > 0.29` (margin 5e-4); the error bound `(f+1)(Q/(P(P+1)) + 2^-70) = 1.8e-9 < U/P = 1.6e-5`; all thirteen `(word, C)` pairs of the table at lines 102-106 recomputed exactly; `2 - 1/beta = 0.29049` gives `R < 4.5`. Not run: either checker (the certificate counts in section 5 are taken on trust). Unconfirmed concern: section 4's bit-level argument (lines 194-217: 64-bit centres, biased 128-bit masks, low-51-bit quotient) is the kind of reasoning where an implementation slip would silently drop candidates; it needs to be read against the 170-line C++ source, which I did not do.
- **Triage class:** Conditional (Barina's `2^71`; plus an unaudited C++ certificate and four unaudited predecessor notes).
- **Priority for a full audit:** high. Carries the `s <= 2^111` half of the series' strongest effective statement (`H_4.42 > s/100000`), which is otherwise unchecked.

### Cycle-finite-primes.md (156 lines)
- **Kind:** proof note (explicit construction) with one worked example and a checker.
- **Subject:** A limitation result: for any fixed finite set of primes `p >= 5` there are positive rational cycles with arbitrarily long period that are `p`-adically integral at every chosen prime, hit prescribed residues, and yet are not integer cycles. So no fixed finite list of local integrality tests can exclude cycles.
- **Main claims:**
  1. Theorem (lines 14-30): for finite `S`, exponents `k_p, a_p`, residues `z_p`, and a prime `r >= 5` outside `S`, there are rational cycles with `s -> infinity`, `v_p(C) >= v_p(D) >= k_p`, `x_0 = z_p mod p^{a_p}`, `r | D` but `C = 1 mod r`, `max < 64 m`, at least `s/20` visits above `(243/32) m`, all `e_i` in {1,2}, and distinct cyclic windows of length `20(3 ceil(log2(s/20)) + 2)`. [proved in note]
  2. Subset sums of any `M-1` units modulo `M` cover all residues (lines 105-110). [proved in note; standard]
  3. For all 16 tile types `-1/2 < j beta - w < 7/2` (line 123). [computational, tiny]
  4. Example `s = 1,353,420`, `N = 2,145,120`, switches 2,3,9,11,12,16: `D = 59675`, `C = 26775 mod 67375` (lines 131-152). [computational]
- **External inputs:** none (Euler's theorem, Chinese remainder theorem, equidistribution of an irrational rotation).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Related earlier note `Cycle-rational-control.md` is outside this batch.
- **Red flags:** none seen on a triage reading. Tested independently (my own script, not the repository checker): built the 67,671 tiles from the description at lines 69-88 with the six switches on and recomputed `D mod M = 59675`, `C mod M = 26775`, `C mod 11 = 1`; `11n < N-s < 12n`; window length 1060; `Delta = 0.05227 < 0.053`; `s/(256 * 0.053) = 99,750 > 99,000`; `j beta - w` ranges over `(-0.301, 3.435)` on all 16 tile types. The general theorem (the equidistribution step at lines 49-52 and the least-period argument at lines 89-97) was read but not checked in detail.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. A negative result about the method's limits; nothing depends on it.

### Cycle-forced-cuts.md (142 lines)
- **Kind:** proof note with a checker; the theorem concerns two specific `(s,N)` pairs only.
- **Subject:** For the candidate pairs `(s,N) = (W,T)` and `(2W,2T)` with `W = 72,057,431,991`, `T = 114,208,327,604`, a weight inequality forces a positive fraction of cut pairs `(x_i, x_{i+h})` to have matching halving counts, both below `2m`, and a small nonzero difference.
- **Main claims:**
  1. For a cycle with `m >= 2^71` and the first (second) pair, at least 211,300,000 (422,600,000) oriented positions satisfy `sum e = n`, `x_i, x_{i+h} < 2m`, `0 < |x_i - x_{i+h}| < Q` with `Q = 6.1e10` (`3.3e10`) (lines 12-24). [computational: inequality (2) plus certified constants]
  2. Counting inequality `R/s > 4(3 m mu - ((1 + e^B/2)/2) Pbar)` (lines 57-72). [proved in note]
  3. For each counted pair at least one of the preceding 22 exponents differs, since `2 * 3^22 > Q` (lines 26-28). [proved in note]
  4. In the second row there are at least 211,300,000 unordered pairs with `C_i - C_{i+h} = (U+V)(x_{i+h} - x_i)` (lines 117-130). [proved in note]
- **External inputs:** Barina's verification below `2^71`; internal: Cycle-excursion-cost (for `m < 0.327 ln2/mu`), Cycle-rank-obstruction (the complementary 2% statement).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested with 80-digit decimal arithmetic: `gcd(W,T) = 1`; `hT = 1 mod W` and `n = (hT-1)/W`; `3 m mu = 0.54174375828 > 0.541743758` at `m = 2^71`; second quantity `0.5410106404 < 0.541010642` for both rows; `R/s > 0.00293247`, giving 211,306,371 and 422,612,742 positions; `m < 2.9637e21`; gap bounds `6.0003e10 < 6.1e10` and `3.2665e10 < 3.3e10`; `2 * 3^22 = 62,762,119,218`; `W(T - W log2 3) = 0.573 < 1`; `s mu/ln 2 < 2/W`. I re-derived inequality (2) case by case. The margin in claim 1 is 7e-4 out of 0.54, so it depends on `m >= 2^71` exactly and on the `0.327` constant imported from Cycle-excursion-cost.
- **Triage class:** Conditional (Barina's `2^71`; also Cycle-excursion-cost).
- **Priority for a full audit:** low. Two specific candidate pairs; the note says neither is asserted to be realized; nothing depends on it.

### Cycle-four-band.md (464 lines)
- **Kind:** proof note with an integer certificate (computer-assisted); the foundation note of the `Cycle-*` series (linked from 14 other notes).
- **Subject:** Introduces the nominal blocks of length 2 and 3, the near-rotation of block lengths, and a weighted pair count over a common future and differing pasts; uses them to force visits above `4m` for long periods, with an asymptotic variant through an S-unit theorem.
- **Main claims:**
  1. If `m >= 2^71` and (`s <= 2^16384` or `m <= 2^32781`): `s >= 2^128` implies `M > 4m`; `s >= 2^150` implies `H_4 > s/6000`; `s >= 2^400` implies `H_4 > s/1000` (lines 9-16). [computational: sections 1-6 plus `experiments/cycle_four_band.py`]
  2. Block structure: `q_{i+1} - q_i` is 1 or 2, no two consecutive 1s, so blocks have length 2 or 3 with one or two nominal odd visits; at most `2 H_4` blocks per period are exceptional; `N - s > beta s` (lines 37-85). [proved in note]
  3. Pair bound (4): `P^14 <= W^9 V^10 R^9 2^(-5 A_r) (D_* T_*)^5` for a group of `P` reference values, given the separation test (1) (lines 126-262). [proved in note; the weighted count (2), lines 172-207, is compressed]
  4. Asymptotic: along distinct cycles with `H_4 = 0` (resp. `<= s/6000`, `<= s/1000`), `limsup log s/log m <= 0.463267` (resp. `0.468071`, `0.486382`), so `0 < N/s - log2 3 < s^-2.15` (resp. `-2.13`, `-2.05`) eventually and `N/s` is a convergent (lines 358-464). [sketch; ineffective]
  5. With Cycle-phase-pair, `M <= 4m` is restricted to 31 `(s,N)` pairs in the range (lines 18-21). [computational, proof elsewhere]
- **External inputs:** Barina's verification below `2^71`; Evertse 1984, "On sums of S-units and linear recurrences", Theorem 2, (13)-(14), p. 228 (for claim 4 only; ineffective); Legendre's criterion for convergents. Internal: Cycle-product-band sections 3-4 (`2m < 8230 s^2`, twelve-phase bound), Paired-windows (outside this batch).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. The table of claim 1 is superseded in strength by Cycle-closure-results / Cycle-generalization (`H_4 > s/1000` for every `s` in the range), but sections 1-4 remain the common basis of the later notes.
- **Red flags:** none confirmed. Tested: ran `experiments/cycle_four_band.py` read-only (10 s, assertions on): it reproduces the three rows of the table at lines 340-344 (iterations 90 / 103 / 241, final `(n,b,H)` = (94,49,29), (109,57,176), (293,149,372); final bound on `s` for `K = 0` is 2.2e38 < 2^128). By hand: re-derived (4) from the entropy inequalities; the per-block factors `2^39` and `3^34` in (5); the proof of the separation test (1); the scalar inequality (3) at the three critical points; `min_k dist(k/beta, Z) = 1.8e-5 > 1e-8` for `k <= 20000` (60-digit decimals); the constants `c = 0.4632666`, `0.4680706`, `0.4863816` and their reciprocals `2.1586`, `2.1364`, `2.0560`. Not checked in detail: the weighted count (2) (the induction "over a full run", lines 192-207); the passage from the mean number of exceptional blocks to (6) by Jensen. Unconfirmed concern: the form in which Evertse's Theorem 2 is applied (lines 419-434) was not compared with the source; the reduction `R(U) R(V) |U+V|/Z <= |D| |AD-BK|/B` itself checks.
- **Triage class:** Conditional (Barina's `2^71` for claim 1; Evertse 1984 Theorem 2 for claim 4).
- **Priority for a full audit:** high. Not used by manuscript or Lean, but every later `Cycle-*` height result (including both halves of `H_4.42 > s/100000`) builds on sections 1-4 of this note.

### Cycle-fourth-moment.md (377 lines)
- **Kind:** proof note (asymptotic, ineffective) with an exact-constant checker.
- **Subject:** Splits the incoming parity word at a low visit into four pieces, bounds the number of words landing in a short interval by four fourth moments (Fejer kernel, Holder, a sampling inequality), and controls the sample spacing by the p-adic Subspace Theorem; converts the resulting rate into excursion statements.
- **Main claims:**
  1. Theorem 1 (lines 15-25): for all sufficiently large `m` (ineffective), `H_5 > s/10^6` or (`m > s^2.001` and `0 < N/s - log2 3 < 1/(2 s^2.001)`). [sketch: sections 2-7; many `o(.)` steps]
  2. Counting inequality (1): if `H_R <= q s` along `m -> infinity` then `limsup log s/log m <= (V_R + 4 beta (H_2*(d) + L d))/(3 alpha)` (lines 56-72). [sketch]
  3. Spacing lemma (section 5): the points `j (A^-1 mod B)/B`, `0 <= j < H = m^(1/3 - eps)`, are `m^(-1/3-eps)`-separated for large `m` (lines 250-277). [proved in note, given the Subspace Theorem]
  4. Modular energies 6, 6, 15 and `E(A_1) = 258`, `E(A_2) = 7554`, `E(B A_1) = 2900`, `E(B A_2 A_2) = 398,562,100` (lines 202-242). [computational]
  5. Theorem 2 (lines 27-47): assuming the irrationality exponent bound `mu(log 3/log 2) <= 3`, `liminf M/m >= 3.116822978...` and `H_R/s` exceeds 1/1000 ... 1/500000 for `R = 2.9 ... 3.116`, for large `m`. [sketch; conditional on a preprint]
- **External inputs:** the p-adic Subspace Theorem in two variables (cited from Evertse's 2011 lecture notes, Theorem 1.1; ineffective); for Theorem 2 only, "G. V. Chudnovsky, Theorem 11.1, arXiv:2610.28079", an irrationality exponent bound `<= 3` for `log 3/log 2`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript (Grep for `Chudnovsky`, `2610.28079`, "fourth moment" found nothing). Refined by Cycle-energy-average (exponent 2.02 at `5m`, 2.001 at `5.1m`); finite analogue in Cycle-arc-extension.
- **Red flags:** (a) Lines 27-29, 363-367: Theorem 2 depends on a preprint with an October 2026 arXiv number. I could not inspect it: `arxiv.org` is not reachable from this session, and the repository holds no copy or bibliography entry (only this note and Cycle-generalization cite it). A bound `mu <= 3` would be far stronger than the published bound the rest of this repository uses for the same quantity (the Bondareva-Luchin-Salikhov exponent 5.116201 in Cycle-odd-range and Asymptotic-phase-transfer; Lagarias's Lemma 2.2 with 14.3). Unconfirmed concern: the existence, statement and status of the input are unverified; the note does label the theorem as conditional on it. (b) Thin margins: at `R = 5`, `q = 10^-6` I get rate `0.4997350`, so `rate * 2.001 = 0.99997 < 1`; Theorem 2 row `R = 3.116` gives `0.333312 < 1/3`. Not errors, but any slip in the `o(1)` bookkeeping matters. (c) Not checked in detail: the uniform-distribution paragraph (lines 105-116), the `2^(o(k))` grouping claim (lines 171-177) and the sampling inequality (lines 322-337).
  Tested (my own script): all seven energies above by enumeration from the slot rules (including 2,700 words for `B A_2 A_2`); word counts 8, 30 (and 112 for `A_3`); `V_5 = 2.37523`; `gamma - 2w + h = 0.00163 > 0`; the five Theorem 2 rows are below 1/3; the constant `3.1168229781...`; the product bound `|X| j/(AB) <= m^(-2 eps)` in section 5 by hand.
- **Triage class:** Conditional (p-adic Subspace Theorem for Theorem 1; an unverified 2026 preprint for Theorem 2).
- **Priority for a full audit:** high, because of red flag (a) and because Theorem 1 is a strong (if ineffective) statement resting on a compressed analytic argument with a margin of 3e-5. Nothing in the manuscript or Lean depends on it.

### Cycle-general-pairs.md (159 lines)
- **Kind:** proof note with two certificates (a C++ simplex subdivision and a Python period iteration).
- **Subject:** A local "reverse" inequality for the eight merged five-step words, two of which share a residue modulo 27; improves a constant in the pair count of Cycle-phase-refine and lowers the period threshold for the `4.25m` statement.
- **Main claims:**
  1. Local lemma (lines 41-46): for the eight merged words, with the certified 7x7 weight matrix, every difference class has total weight at most 1 and `x^T W y >= (219/5000) F(x) F(y)` for nonnegative `x, y`. [computational: reduction to (2) proved in note; (2) certified on 34,467,279 simplices in integer arithmetic]
  2. Inequality (3): `Z^3 <= (VW)^2 U T (8/3)^A (27/7)^B (16/9)^h ((5000/219)(7/72))^g` (lines 105-135). [sketch: imports the tensorisation of Cycle-reverse-norm section 2 and the backward argument of Cycle-four-band section 3]
  3. Application (lines 13-18, 137-150): if `m >= 2^71`, (`s <= 2^16384` or `m <= 2^32781`) and `s >= 2^214`, then more than `s/100000` odd visits exceed `4.25m`. [computational]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-phase-refine sections 4-5 (in this batch), Cycle-reverse-norm (outside this batch), Cycle-four-band section 3.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. The application is weaker than the later `H_4.42 > s/100000` for the whole range (Cycle-generalization), so claim 3 is superseded; the local lemma is not.
- **Red flags:** none seen on a triage reading. Tested: the residues of the eight `C` values modulo 27 are 2, 10, 22, 11, 19, 23, 4, 4, so exactly the last two collide (line 28); `(72/7)(1.638)^3 = 45.2 > 5000/219 = 22.8`; compiled `experiments/cycle_pair_matrix.cpp` into the scratch directory and ran it (7 s): it reports constant 4380/100000, 34,467,279 simplices, maximum depth 46, as in line 102; ran `experiments/cycle_general_pairs.py` read-only (7 s): 142 updates and exactly the final bound printed at line 148, which is below `2^214`. Not checked: that the C++ test is the inequality (2) with the overflow bounds of lines 97-101, and the tensorisation step.
- **Triage class:** Conditional (Barina's `2^71`; plus unaudited Cycle-phase-refine and Cycle-reverse-norm).
- **Priority for a full audit:** low. The application is superseded and nothing depends on the local constant.

### Cycle-height-exclusion.md (269 lines)
- **Kind:** proof note with an arithmetic certificate (computer-assisted); linked from 8 other notes.
- **Subject:** First unconditional-on-height result of the series: counts windows of the cycle that stay in a band, allowing a few marked exceptional positions, to force visits above `7m/2`, and to force a multiplicative relation modulo 192 among low states when visits above `4m` are rare.
- **Main claims:**
  1. If `m >= 2^71` and `s <= 2^16384`: `H_{7/2} > s/2000`; in particular no cycle is confined to `[m, 7m/2]` at its odd states (lines 11-16). [computational: sections 1-4 plus `experiments/cycle_height_exclusion.py`]
  2. Under the same hypotheses, if `H_4 <= s/6000` there are four distinct odd states `u,v,w,z <= 4m` with `uvw = z mod 192` and `F^2(u)F^2(v)F^2(w) = -F^2(z) mod 3` (lines 17-26, section 5). [computational; uses Cycle-product-transfer]
  3. Windows with at most `k/1024` marked interior positions number at most `2^(4 + (789/1024)k) < s/4`, hence `H > (3/4)s/1026` (lines 163-214). [proved in note, given the checked `A_i^4 <= 2^(16+3i)`]
  4. Refined backward slot bound `n_0 - floor(n_0/3)` for a fixed word (lines 121-161). [proved in note]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-product-band sections 1-4 (`2m < 8230 s^2`, twelve-phase estimate, Stern-Brocot intervals), Cycle-product-transfer.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Claim 1 is implied by the later `H_4 > s/1000` (Cycle-closure-results) on the same range, so it is superseded in strength; claim 2 is not restated later.
- **Red flags:** none seen on a triage reading. Tested: ran `experiments/cycle_height_exclusion.py` read-only (9 s, assertions on): prints 162 small intervals, 26 refinements and the ratio `33317624215/34382011328` of line 158 (= 0.96904 < 0.97). By hand or one-liner: `7^400 < 2^1123`; `(h+1) alpha + 2 + tiny < 5h+1` for `h >= 1`; the exponent bookkeeping `2^(4+3k/4+9t)`; the middle inequality at line 203 via `(1+1/1024)^1024 < 4`; the last inequality at `k = 1025` (1604.6 < 1623.0 in bits) with `2^(1578/1024) = 2.91 < 3`; `(3/4)/1026 > 1/2000`, `(4/5)/1025 > 1/2000`; the three numerical inequalities in section 5; `T^4(z) = (9z+5)/16` and `F(x) = (-1)^e(x) mod 3`. Not checked: the count `A_j` by splitting at the minimum (lines 83-89) and the 26 refined cases.
- **Triage class:** Conditional (Barina's `2^71`).
- **Priority for a full audit:** medium. A hub for later notes and the checker reproduces; its headline is superseded and neither manuscript nor Lean uses it.

### Cycle-height-improve.md (225 lines)
- **Kind:** proof note with an exact checker (computer-assisted).
- **Subject:** Short-period proof that more than one odd state in a thousand lies above `4m`: two visits in a short arc share a past word, so their difference is `3^o k` with `k` in an explicit list, and every such difference is eliminated by following both futures (equal-length blocks, or a 2,3 / 3,2 swap of total length five).
- **Main claims:**
  1. If `m >= 2^71` and `s <= 2^120` then `H_4 > s/1000` (lines 10-14). [computational: sections 1-4 plus `experiments/cycle_height_improve.py`, 4,143,086 initial differences over 155 period ranges]
  2. `H_4 > s/1000` implies `M > 4.00277 m`, with no period bound (section 5, lines 203-218). [proved in note, with two checked constants]
  3. Period coverage: for Stern-Brocot neighbours `u/v < beta < a/b`, `b <= s < b+v` forces `(N-s)/s >= a/b`, hence `m < C_0` from the reciprocal bound `m < 0.348/((N-s)/s - beta)` of Cycle-phase-pair section 1 (lines 174-190). [proved in note, given Cycle-phase-pair]
  4. When two futures disagree in block length at a common cut, the next lengths are swapped, so a five-step update `d' = (27 d + C_ij - C_ji)/32` continues the comparison (lines 143-162). [proved in note; the swap is also checked on the generated lists]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-four-band sections 1-2, Cycle-phase-pair sections 1-2; the complementary range `s >= 2^105` is in Cycle-rare-band (outside this batch).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Its method is extended by Cycle-expanded-difference (threshold 4.42, fraction 1/100000), which does not supersede the 1/1000 fraction at `4m`.
- **Red flags:** none seen on a triage reading. Tested: ran `experiments/cycle_height_improve.py` read-only (13 s, assertions on): prints 155 intervals, 4,143,086 differences, largest count 782,380, maximum layer 100, as in the table at lines 192-197. With 60-digit decimals: `31421748/53715833` is reduced and within `9.4e-17 < 1e-16` of `beta`; the proportion in section 5 is `0.00099931 < 1/1000` (margin 7e-7); `2e < iQ mod P < P - 2e` for `1 <= i <= 256` (minimum distance 1.6e9); `128(Q/(P(P+1)) + 2^-70) = 3.4e-10 < e/P`. By hand: `C_23 = {29,37,49,38,46,58}` and `C_32 = {23,31,29,37,38,46}`. Not checked: the survivor count in section 2 (the claim that each unusable cut destroys at most `B` reference positions) and the checker's bit-mask logic.
- **Triage class:** Conditional (Barina's `2^71`; plus the unaudited checker and Cycle-phase-pair).
- **Priority for a full audit:** medium. One of the two halves of `H_4 > s/1000`; simpler than Cycle-expanded-difference and a good place to audit the shared-past method first.

### Cycle-height-packing.md (270 lines)
- **Kind:** proof note with an exact checker (computer-assisted).
- **Subject:** Raises the excluded band from `7m/2` to `3.65m` by constraining both ends of a repeated exponent word at once: the first state modulo powers of three (past) and the last state modulo powers of two (future) must admit the same list of displacements.
- **Main claims:**
  1. If `m >= 2^71` and `s <= 2^16384` then `#{i : x_i > 3.65 m} > s/4000` (lines 9-14). [computational: sections 1-5 plus `experiments/cycle_height_packing.py`]
  2. Two occurrences of an `i`-digit word of sum `E` have `Delta x_first = 2^(E+1) q`, `Delta x_last = 2 * 3^i q` with the same integer `q` (lines 21-33). [proved in note]
  3. Slot bound `N - floor(N/3)` and its refinement by prepending or appending a digit, then the simultaneous slot test with residues modulo `3^7` and `2^11` (sections 3-4). [proved in note; not checked in detail]
  4. Large periods: for `k > 1024` the window count is below `2^(5 + 0.777 k) < s/4`, hence `H > 3s/(4 * 2050)` (lines 221-254). [proved in note, given the checked `A_i <= 2^(5 + 0.765 i)`]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-product-band sections 3-4 (`s > 2^36`, `2m < 8230 s^2`, twelve-phase bound `m < 3/(8(n/s - rho))`), Cycle-height-exclusion (path counting).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. The stated theorem is implied by the later `H_4 > s/1000` on a larger range (Cycle-closure-results, proved in Cycle-height-improve and Cycle-rare-band), so the headline is superseded; the both-end packing method is not reused there.
- **Red flags:** none seen on a triage reading. Tested: ran `experiments/cycle_height_packing.py` read-only (31 s, assertions on): it completes and reports 467 intervals, 41 mask checks, 1 retry, worst packing fraction `9236218023/9823431808` (0.940); the note prints no certificate table to compare with. By one-liner: `log2(3.65) + 2 eta = 1.867898 < 1.868`; `21000(1/Q + 2^-72) = 1.9e-8 < 2^-20`; `0.765 + 23/2048 = 0.77623 < 0.777`; `2^1.554 = 2.936 < 3`; the last inequality at `k = 1025` (1619.9 < 1623.0 bits); `3/(4 * 2050) > 1/4000`. By hand: claim 2 and inequality (1).
- **Triage class:** Superseded (headline implied by `H_4 > s/1000` of Cycle-height-improve with Cycle-rare-band, as summarised in Cycle-closure-results; those are themselves unaudited).
- **Priority for a full audit:** low. Superseded headline; nothing depends on it.

### Cycle-local-rank.md (480 lines)
- **Kind:** proof note (probabilistic construction, dated 15 December 2026, "research draft") with exact finite examples and a checker.
- **Subject:** A limitation result: rational cycles can have full multiplicative rank and be integral at every prime up to (and beyond) their largest state, so local divisibility tests plus a rank lower bound cannot by themselves exclude integer cycles. Also gives an elementary upper bound on the number of primes of an integer cycle and a deterministic integer obstruction for the constructed family.
- **Main claims:**
  1. Theorem (lines 61-71): for fixed `0 <= beta <= 1` and infinitely many `s` there are `exp(Omega(s))` positive rational cycles with `N = ceil(s log2 3)`, `e_i` in {1,2}, `x_i` of order `s (log s)^beta`, integral at every prime `p <= c s (log s)^(1-beta)`, with states (and reduced numerators) independent modulo squares. [proved in note as a paper argument: sections 2-7; long, with many implied constants; not checked in detail]
  2. Uniform residue estimate (5) for `n` consecutive independent switches modulo any `m_0` prime to 6 (lines 188-230). [proved in note]
  3. Elementary bound (1): `r <= d <= pi(M)` and `log((d+1)!) <= s log(1 + s/(3 Delta)) + C(s,2) log(3/2)` for integer cycles (lines 45-59). [proved in note, one line]
  4. Deterministic obstruction (8): `s <= L_h (1 + QM/2^(A_h))`; hence no sufficiently long word of the family is an integer cycle (lines 378-419). [proved in note]
  5. Exact examples: the 22-state rational cycle at lines 17-21; for `s = 181`, `N = 287` all `2^75` switched words are excluded for integers by a ten-bit residue test (lines 421-447); the table at lines 461-465. [computational]
- **External inputs:** Lagarias, Theorem 2.1 (rational cycle formula; elementary); the Weil bound for multiplicative character sums (cited from a Winterhof et al. paper, Lemma 2); Chebyshev and Mertens estimates; the prime number theorem (for "ample primes" at line 343).
- **Lean:** none found (Grep for the note name, its script and its companions `Multiplicative-rank`, `Prime-witness-count` in `lean/ColoredCarry/*.lean` found nothing).
- **Manuscript:** not in the manuscript. The manuscript's multiplicative-rank lower bound (lines 2996-3012, from the companion note `Multiplicative-rank.md`) is the result this note is commenting on; the construction here is not restated. The registry lists it as "not yet audited".
- **Red flags:** none seen on a triage reading. Tested (my own script): the example at lines 17-21 returns to its start under the exponent word, has `s = 22`, `N = 35 = ceil(22 log2 3)`, states between 47.73 and 119.34, exact division exponents, `D = 7 * 425525537` with reduced denominator the prime 425525537 (so no prime factor through 10,000, and "part to cancel" 7 as in the table), and GF(2) rank 22 for both the states and their numerators; for `s = 181` the floor word has 75 isolated ones each followed by a 2, the `x_0` range rounds to `[517, 688]`, only offsets 0, 2, 4 have weights nonzero modulo `2^10`, and the eight residues are exactly 107, 121, 235, 777, 891, 905, 1017, 1019; `alpha/(2-alpha) = 3.819`. Not checked: any step of the asymptotic proof beyond a read (in particular the deletion argument for (2), lines 120-143, and the sieve (7)); the checker and the JSON results were not run or compared.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium. A recent, long, unaudited asymptotic argument; it bears on how the manuscript's rank lower bound should be interpreted, though nothing formally depends on it.

### Cycle-minimum-extension.md (238 lines)
- **Kind:** proof note with a Python checker and a C++ helper (computer-assisted).
- **Subject:** A Fourier (Fejer kernel) bound on how many incoming-word residues modulo a power of three can fall in one short arc; applied to force visits above `4.1m` for short periods.
- **Main claims:**
  1. If `m >= 2^71` and `s <= 2^88` then `H_4.1 > s/100000` (lines 10-13). [computational: sections 1-5 plus the checker over 108 period intervals]
  2. Under the earlier restriction `M <= 4m`, all 31 candidate pairs of `cycle_phase_pair.csv` are excluded (lines 14-17). [computational corollary]
  3. An arc of length `X/B` holding mass `Z/V` forces `(289/400) H Z/V <= 1 + 2 sum_{h<H} |mu^(h)|` with `H = ceil(17V/(10Z))`, `5HX <= 3B` (lines 162-184). [proved in note]
  4. Word lists at width 4.1: a state with `z_i = 2` is the first nominal visit of a flagged block, giving the two extra joined words 11010, 11001 (lines 87-130). [proved in note]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-four-band sections 1-2, Cycle-phase-pair sections 1, 2, 4 (reciprocal bound `m < 0.348/((N-s)/s - beta)`, grid and diameter bounds).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. The theorem is implied by `H_4.42 > s/100000` for `s <= 2^111` (Cycle-expanded-difference); its Fourier method is developed further in Cycle-arc-extension.
- **Red flags:** none seen on a triage reading. Tested: compiled the C++ helper into the scratch directory and ran `experiments/cycle_minimum_extension.py` with it (3 s, assertions on): prints 108 intervals, largest `H` 26,304,950, total `H` 42,573,075, largest Fourier sum bound 709e-6, as at lines 219-223. One-liners: `log2(41/40) = 0.035624 < 0.061 beta = 0.035683` (margin 6e-5); `(289/400)(17/10) = 1.228 > 1 + 2 * 0.000709`. By hand: the kernel lower bound `17H/20` from `pi^2 < 10`, `H|t| <= 3/10`. Not checked: the bin-rounding argument of section 5 against the C++ source.
- **Triage class:** Superseded (by Cycle-expanded-difference, which gives the stronger `H_4.42 > s/100000` on the larger range `s <= 2^111`; that note is itself unaudited).
- **Priority for a full audit:** low. Superseded; useful mainly as the simplest instance of the Fourier counting used in Cycle-arc-extension.

### Cycle-minimum-return.md (259 lines)
- **Kind:** proof note (elementary) with exact examples and a checker.
- **Subject:** Shows that the product-mismatch configuration of Cycle-height-exclusion can sit exactly at a cycle minimum: congruence conditions on `m` force either a large excursion or a specific predecessor chain, and integer segments (copied from rational cycles) realise every local test of the configuration without closing.
- **Main claims:**
  1. For an integer cycle with minimum `m > 1`, `m = 2 mod 9`: either `M >= (64m-11)/9` or `z = (16m-5)/9` is an odd state of the cycle with `F^2(z) = m`; no period hypothesis (lines 12-20, 86-92). [proved in note]
  2. General predecessor chain: with `cm - 1 = 3^r v`, either `M >= (16cm-1)/3` or `x_{-j} = 1 + (4/3)^j (cm-1)` for `1 <= j <= r` and `v = 1 mod 3` (lines 62-84). [proved in note]
  3. If also `m = 20 mod 27` and `m = 3 mod 8`, then for all `L >= 4`, `K >= 1` there is a positive odd `a` with `m^a = z mod 2^L 3^K` (lines 107-123). [proved in note]
  4. There are arbitrarily long integer segments with unique minimum `m`, maximum `(8m-1)/3`, `T^4(z) = m`, and `m w u = m^7 = z mod 192` with the sign reversal modulo 3 (sections 3-4). [proved in note; examples `s = 41, 94, 306` computational]
  5. `gcd(m,z)` divides 5 (resp. 31) on the two forced branches; in the first branch a prime `p = 3 mod 4` of `m` obstructs any product containing `m` from matching `z` modulo `p` (lines 125-149). [proved in note]
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested: ran `experiments/cycle_minimum_return.py` read-only (under 1 s): completes for `s = 41, 94, 306` with integer sizes 148, 317, 994 bits. One-liners: `59 * 43 * 91 = 59^7 = 83 mod 192`; the outgoing digit lists at lines 204-207 force residues 19, 59, 43, 27 modulo 64 (brute force over odd starts); by hand: `P_1(P_3(m)) = (16m-5)/9`, `P_3(P_3(m)) = (64m-11)/9`, `(32m-1)/3 > (64m-11)/9`, `x_{-3} = (32 x_0 - 19)/27` forces `x_0 = 20 mod 27`, `m = 2 mod 27` makes `z` divisible by 3, `17 rho + 1/32 = 9.976 < 10`. Not checked in detail: the height comparisons of section 3 (lines 166-176) for general `s`.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Elementary and self-contained; shows a limit of the product test rather than a new restriction; nothing depends on it.

### Cycle-odd-range.md (396 lines)
- **Kind:** mixture: an asymptotic proof note (sections 1-4) plus two elementary side results (sections 5-6). No script.
- **Subject:** Lower bounds on how often an integer cycle must exceed `Rm` for `2 <= R < 2.479`, from a weighted count of inverse words that distinguish low states, combined with a published linear-form bound; also a first-drop deadline bound and a product-relation sign test.
- **Main claims:**
  1. Along cycles with `m -> infinity`: `liminf M/m >= 2 * 3^(1/5.116201) = 2.4790594...` (lines 14-18). [sketch; conditional on Bondareva-Luchin-Salikhov; ineffective]
  2. Frequency bound (1) for `q_R`, with table values 6.08%, 4.38%, 2.22%, 0.58%, 0.17%, 0.04% at `R = 2 ... 2.47` (lines 19-35). [sketch; same condition]
  3. Elementary finite version (section 4): explicit inequality with `Gamma` and `C`, needing no logarithmic-form bound. [sketch]
  4. First-drop deadline (5): `H_L/s >= (rho_L - N/s)/(rho_L - 1)`, sharp for positive rational cycles (lines 219-299). [proved in note]
  5. Product relation (7): a relation (6) modulo `2^(d+2)` among depth-`d` states forces `x_{h+d} = (-1)^((k-1)/2 + b) prod x_{i_j + d} mod 3`; for `M <= 27m/8`, a fraction at least `(5 - 3 log2 3)/4 > 0.061` of slots are "good" (lines 301-396). [proved in note]
- **External inputs:** Bondareva, Luchin, Salikhov, Theorem 1, quoted as a lower bound `max(N,s)^-4.116201` for `|N ln 2 - s ln 3|` with large coefficients (claims 1-2 only). The same quotation is recorded as unverifiable in `research/audit/notes-cited-3.md` (the hosting sites were not reachable); I did not verify it either.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Claim 1 is weaker than later statements of the project (`M > 4.1m` and `H_4.42 > s/100000` in the effective range, Cycle-generalization; a Bondareva-Luchin-Salikhov-conditional `liminf M/m >= 9/2` is recorded for `Ordered-sums.md` in `notes-uncited-5.md`), so the headline is superseded if those hold; claims 4-5 are not restated elsewhere that I found.
- **Red flags:** none confirmed. Tested: `2 * 3^(1/5.116201) = 2.47905942`; all six table rows of (1) recomputed (0.06087, 0.04386, 0.02229, 0.00581, 0.00175, 0.00045); the five rows of the deadline table (`rho_L` = 2, 5/3, 8/5, 27/17, 46/29 and bounds 41.50%, 12.25%, 2.50%, 0.556%, 0.212%); `(5 - 3 alpha)/4 = 0.06128`; by hand: the sign identity for sums of `k` odd signs modulo 4, the counts `#ones = 2s - N + B` and `G >= (5s - 3N)/4`, and the weight identities `1 + t sum b^k = b^u`. Not checked in detail: the uniformity of the `o(1)` terms in (3)-(4) over variable word lengths (lines 113-174). Unconfirmed concern: the exact form of the cited linear-form theorem (it must cover the form `N ln 2 - s ln 3` with zero constant term, not only rational approximations to `ln 3`).
- **Triage class:** Conditional (Bondareva-Luchin-Salikhov linear-form bound, for the headline; sections 5-6 are unconditional paper proofs).
- **Priority for a full audit:** low. Headline superseded by stronger claims elsewhere; the elementary sections are short.

### Cycle-order-extension.md (322 lines)
- **Kind:** proof note (combinatorial; unconditional main theorem) with a checker on synthetic systems.
- **Subject:** After scaling the odd states of a cycle into `[2m,4m)` by powers of two and sorting, the data `s`, `N` and the ranks and layers of the states above `4m` determine the successor permutation and all fractional parts; at most one integer gap is free. Also a timing criterion that certifies the simple rotation order for most of the 31 candidate pairs.
- **Main claims:**
  1. Theorem (lines 22-40): `s`, `N` and the labels `L_j` determine the rank permutation of the odd step and all `{Y_j}`; at most one additional integer recovers every state; for fixed data, distinct cycles have minima differing by at least `s/(2G)`, `G = gcd(s,N)`. No bound on `M`. [proved in note; sections 1-5; not checked in detail]
  2. Sorting rule: process sorted outputs left to right and take the first unused input with `l_j <= w_k` (lines 42-81). [proved in note]
  3. Gap recursion (5) and the "at most one free class" argument via the single-cycle property (sections 3-4). [proved in note]
  4. Timing dichotomy (section 6): either every residue class of cuts has a mark (`C >= G+1`) or `b+1-G <= E_i <= b` with each value taken `s/G` times. [proved in note]
  5. Criterion (6); for `m >= 2^71` it certifies 28 of the 31 pairs of `cycle_phase_pair.csv` at arbitrary height (20 coprime pairs with no size hypothesis); the other three allow only disjoint swaps of adjacent ranks (lines 226-308). [proved in note plus computational]
- **External inputs:** none for claims 1-4; Barina's `2^71` for the part of claim 5 that needs a size hypothesis.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Extends Cycle-period-divisors (in this batch) from `M < 9m+2` to arbitrary height.
- **Red flags:** none seen on a triage reading. Tested: ran `experiments/cycle_order_extension.py` read-only (under 1 s; it only reads `cycle_phase_pair.csv`): reports 28 pairs passing (6) and 3 remaining, 500 synthetic grid systems, 5,039 transitive permutations, 2,912 displaced inputs, and the fixed point 1. With 70-digit decimals, for the three listed pairs: `gcd(s,N) = 1`; `s^2 Lambda` = 1.94, 2.49, 1.93 (all `< 3`); `s (2t mod s) Lambda` = 0.61, 1.82, 0.70 (all `< 2`); `s t Lambda` = 1.27, 2.16, 1.32 (so (6) indeed fails for them). By hand: the reversal inequalities (2). Not checked: the proofs of claims 1, 3, 4 beyond a read; the synthetic tests do not exercise an actual nontrivial cycle (none is known), which the note says.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium. An unconditional structural theorem with a delicate proof and no independent check; nothing in the manuscript or Lean depends on it.

### Cycle-period-divisors.md (284 lines)
- **Kind:** proof note (elementary, unconditional main theorem) with an arithmetic checker for the application.
- **Subject:** Comparing states a fixed number of odd steps apart shows that the fractional log heights of a cycle of bounded ratio occur in exact rotation order; this gives a coprimality theorem, a bound on `gcd(s,N)` by the number of very high states, and a one-integer reconstruction of any cycle with `M <= 4m`.
- **Main claims:**
  1. If `M < 9m+2` (any `m > 1`, any period) then `gcd(s,N) = 1`, and the fractional parts of `log2(x_i/m)` occur in the order of `iN mod s` (lines 15-18, sections 1-2). [proved in note]
  2. At every height and period, `gcd(s,N) - 1 <= H_8 + H_32 + H_128 + ...`; if `M <= 16m` then `H_9 >= G-1` and `H_6 >= 2(G-1)` (lines 19-24, 70-104). [proved in note]
  3. For `M <= 4m` the last gap `g = 4m - y_{s-1}` determines the whole cycle through `d_j = floor((2^{a_j} d_{j+h} + 1)/3)`; `0 < g < (4m ln 2 + r(s-r))/s`; `g` lies in at most `7^b 3^(k-2b)` classes modulo `3^k` (sections 3-4). [proved in note]
  4. Eight of the 31 candidate pairs have `gcd(s,N) > 1` and are eliminated under `M <= 4m`; for each of the other 23 the number of admissible seeds is below `s/3` (lines 26-34, section 6). [computational]
  5. Reconstruction for `4m < M <= 8m` from the last gap and the set of ranks above `4m` (section 5). [proved in note]
- **External inputs:** none for claims 1-3 and 5. Claim 4 uses the 31-pair list and its bounds on `m` (Cycle-four-band, Cycle-phase-pair, hence Barina's `2^71`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Generalised to arbitrary height by Cycle-order-extension; quoted in Cycle-closure-results lines 94-98.
- **Red flags:** none seen on a triage reading. Tested: I re-derived section 1 in full: identity (1), the impossibility of a sign change for `k_i` in {0,1,2} (the vanishing case `x_i = 4 x_{i+d} + 1` would make two distinct states share a successor), the configuration `x = 2^k y + a`, the case `x = 8y+1` with successors `6y+1`, `9y+2`, the product `2^(dN - sn)`, and the charging argument (`k` and `k+1` cannot both be used). The eight listed gcds are 2, 2, 3, 4, 2, 2, 2, 2 as stated. Ran `experiments/cycle_period_divisors.py` read-only (under 1 s): completes and prints seed-count bounds for the remaining rows. Not checked in detail: sections 3-5 (the rounding rule (4), the bound (5), the count of classes modulo `3^k`).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium. Claim 1 is an unconditional theorem with no cutoff and a short proof that survived a line-by-line reading; a natural candidate for formalization. Sections 3-6 are unchecked.

### Cycle-phase-pair.md (221 lines)
- **Kind:** proof note with an exact checker and a data file (computer-assisted); linked from 12 other notes.
- **Subject:** For cycles confined to `[m,4m]` at odd states, fixes the block-length pattern on a short phase cell, bounds the population of the cell from below by rotation and from above by the pair-entropy inequality of Cycle-four-band, and sieves all periods up to `2^130` down to a list of 31 `(s,N)` pairs. Its sections 1-2 supply the reciprocal bound, the arc population bound and the diameter bound used by most later notes.
- **Main claims:**
  1. If `m >= 2^71`, `M <= 4m` and `s <= 2^130`, then `(s,N)` is one of the 31 pairs in `experiments/cycle_phase_pair.csv`; in particular `s < 2^76` (lines 10-16). [computational: sections 1-4 plus `experiments/cycle_phase_pair.py`]
  2. Reciprocal bound (1): `m < 0.348/((N-s)/s - beta)`, from a 665-point grid of phases; uses only `m >= 2^71`, not the height restriction (lines 28-62). [proved in note]
  3. Population bound (2): a half-open phase interval of width `h > 1/50000` contains more than `s (P/Q)(h - 1/50000)` block starts (lines 95-105). [proved in note]
  4. Diameter bound (3) and the separation test (4), certified by a Euclidean-algorithm argument (lines 107-161). [proved in note]
  5. Inequality (5): `Z^84 2^(15 A_r) 3^(20 B_r) <= W^54 V^60 R^54 (UT)^30` (lines 163-179). [proved in note, given Cycle-four-band (4)]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-four-band (blocks, entropy inequality), Cycle-product-band (logarithm enclosures, Stern-Brocot routine).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. The 31 pairs are all excluded later under the same height restriction (Cycle-residue-arc; Cycle-minimum-extension), and the later notes prove `M > 4.1m` in the range, so claim 1 is superseded as a statement; sections 1-2 remain in use.
- **Red flags:** none seen on a triage reading. Tested: re-ran `experiments/cycle_phase_pair.py` read-only (15 s) with output to the scratch directory; the output is byte-identical to `experiments/cycle_phase_pair.csv` (header plus 31 rows). With 50-digit decimals: `664(beta - 389/665 + 2^-72) = 6.3e-5 < 1e-4`, `gcd(389,665) = 1`; `|1/beta - 190537/111457| = 1.4e-12 < 4e-12`, fraction reduced; `(1+1e-4)(1/(2 ln 2) + 1/1330)/(3 * 0.693) = 0.34736 < 0.348`; `2 ln(3/2) = 0.8109 < 0.812`. By hand: claim 2 holds at any height because `m/x_i <= 2^(-phi_i)`; claim 3 from `111457 (4e-12 + 2^-70) < 1e-6` and `2e-6 + 1/111457 < 1/50000`; the exponents of (5) from the sixth power of Cycle-four-band (4). Not checked in detail: the Euclidean justification of (4) (lines 150-161) and the sieve logic of section 4 (the `K` cutoffs and residue enumeration).
- **Triage class:** Conditional (Barina's `2^71`; plus Cycle-four-band).
- **Priority for a full audit:** medium. The headline is superseded, but claims 2-4 are inputs to both halves of `H_4.42 > s/100000` and to Cycle-excursion-cost; they are short and passed a hand check here.

### Cycle-phase-refine.md (293 lines)
- **Kind:** proof note with an exact checker (computer-assisted).
- **Subject:** Extends the pair count of Cycle-four-band / Cycle-phase-pair beyond the factor-four band: an odd state just above `4m` can move one decision into the preceding block, so affected 2,3 block pairs are merged into five-step units with eight possible words, two of which collide modulo 27.
- **Main claims:**
  1. If `m >= 2^71` and (`s <= 2^16384` or `m <= 2^32781`): `H_4.10 > s/100000` for `s >= 2^81` (in fact `s > 1829681940631246031879579`), `H_4.20 > s/100000` for `s >= 2^800`, `H_4.25 > s/100000` for `s >= 2^2100` (lines 12-23). [computational: sections 1-5 plus `experiments/cycle_phase_refine.py`]
  2. Shifted decision table (lines 55-82): an odd input in `(4m, Rm]` is the first nominal input of a block preceded by a length-two block; the joint word is 11 followed by 001 or 010. [proved in note]
  3. Inequality (1): `Z^3 <= (VW)^2 (8/3)^A (27/7)^B (16/9)^h (1.638)^(3g) U T` (lines 105-131). [sketch: uses Cycle-reverse-norm equation (3), outside this batch]
  4. Long-period estimate (2) and the single-cell bounds (3) (sections 3-4). [proved in note, given earlier notes]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-four-band sections 1-3, 5-6; Cycle-phase-pair sections 1-3; Cycle-reverse-norm (outside this batch); Cycle-product-band (`2m < 8230 s^2`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. All three rows are implied by the later `H_4.42 > s/100000` on the whole range (Cycle-generalization), if that holds; section 1's table is still used by Cycle-expanded-difference and sections 4-5 by Cycle-general-pairs.
- **Red flags:** none seen on a triage reading. Tested: ran `experiments/cycle_phase_refine.py` read-only (21 s, assertions on): prints 470, 160, 57 updates for `R = 4.25, 4.20, 4.10` and 45 focused steps with last bound 1829681940631246031879579, exactly as in the table at lines 277-282; that bound is below `2^81`. One-liners: `log_{3/2}(R/4)` = 0.060899, 0.120331, 0.149519, each below `E - 1e-4` (0.0610, 0.1204, 0.1496); `1 + (7/27)^(1/3) = 1.63764 < 1.638`. By hand: the numerators 4 and 2 of 001 and 010, the spread `35/32 <= 2 * 5/8`, the Jensen exponents `48/2^20` and `40/(Kz)`. Not checked: inequality (1) (its proof is mostly in Cycle-reverse-norm) and the damaged-unit accounting in section 3.
- **Triage class:** Conditional (Barina's `2^71`; plus the unaudited Cycle-reverse-norm, Cycle-four-band, Cycle-phase-pair).
- **Priority for a full audit:** medium. Its table is superseded, but its local decision table feeds Cycle-expanded-difference and its framework feeds Cycle-general-pairs.

### Cycle-prime-closure.md (294 lines)
- **Kind:** proof note with an arithmetic certificate; conditional statements about an auxiliary integer copied from the cycle.
- **Subject:** Under a hypothesis of few high visits, builds a product (or power) of low "survivor" states that matches a low "target" state to any binary and ternary precision, and counts the primes at which the copied path must disagree with the cycle and fail to return. Explains why this does not contradict closure.
- **Main claims:**
  1. Under `m >= 2^71`, `s <= 2^16384` and one row of the table (`H_4 <= s/6000`; or `H_R <= s/100000` for `R = 9/2, 19/4, 24/5` with `s >= 2^350, 2^1000, 2^1200`): there is a low target `z` with more than `3s/(8B)` low survivors `u` such that `u^j = z mod 2^L 3^K` for suitable odd `j`, and some prime `p >= 5` divides `u`, misses `z`, and separates the two paths at every shared step (lines 28-38). [computational plus paper argument; relies on Cycle-ternary-extension]
  2. Many factors (lines 40-70): a product `X = P g^(4h)` of all but at most five low survivors matches any low target; at least 14 primes of `P` miss `z`; `T^N(X)` fails to return modulo at least 23 prime powers; the return order `r_0 > 18`, and either seven primes of `P` divide neither `z` nor `D`, or `r_0 > 2^(N/10)`. [same status]
  3. Identity (1): `2^(rN)(T^(rN)(Y) - Y) = -D_r (Y - z)` for `Y = z mod 2^L`, `rN <= L` (lines 79-101). [proved in note]
  4. `v_p(D_r) = v_p(D) + v_p(r)` for odd `p | D` (lines 178-185). [proved in note; standard lifting-the-exponent]
  5. Smooth-number counts (2) for restricted prime supports (section 4). [computational for `s <= 2^130`; proved in note for larger `s`]
- **External inputs:** Barina's verification below `2^71`. Internal: Cycle-ternary-extension (outside this batch; tests T0, M0, M1 and the lifting proof), Cycle-height-exclusion (162 intervals), Cycle-product-band (`m < 4115 s^2`, `s >= 2^36`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Per Cycle-closure-results (lines 89-92) the first row's hypothesis `H_4 <= s/6000` is now excluded in the effective range; by Cycle-generalization the `9/2` row is also excluded and the `19/4`, `24/5` rows survive only for `s < 2^1400`. So the theorem is largely vacuous if the later notes hold.
- **Red flags:** none seen on a triage reading. The note itself states (lines 285-294) that neither the delay nor the disagreements imply that `z` fails to return. Tested: ran `experiments/cycle_prime_closure.py` read-only (4 s, assertions on): 162 intervals; largest smooth/generator ratio 0.2315 (< 1/4); least outside log cost 1.125 N (> 1.1 N); least survivor/support ratio 1.19 (> 1). One-liners and hand checks: identity (1); the product of the 16 primes 5..61 is `2^74.05 > 2^74`; `U^(1/4) * 64 * (3/2)^j <= 2^(0.7J + 21.75)` for `j <= J/3 + 20` (111.8 <= 112.75 at `J = 130`); `0.7J + 21.75 < J - 17` for `J >= 130` and `< J - 20` for `J >= 350`; `2 - 1.585 - 1/6000 > 0.4147`; the count of `e_i = 1`. Not checked: the deletion argument of section 2 (signs modulo 3 and residues modulo 16) and the convexity step at lines 229-232.
- **Triage class:** Conditional (Barina's `2^71`, a few-high-visits hypothesis, and the unaudited Cycle-ternary-extension).
- **Priority for a full audit:** low. Conditional on hypotheses that later notes mostly exclude; explicitly not an obstruction.
