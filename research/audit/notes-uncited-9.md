# Triage of uncited research notes, batch 9 (27 notes not reached by batches 5 and 6)

**Written 18 December 2026.** This file is a **triage**, not a proof audit: one careful first
reading of each note, a classification, a textual search of the Lean source
(`lean/ColoredCarry/*.lean`) and of the manuscript (`paper/colored_carry_geometry.tex`) for the
same material, and cheap standard-library spot checks where a claim could be tested in a few
lines. No proof was followed line by line unless an entry says so; "not checked in detail" means
exactly that. No Lean or lake was run; Lean statements were read in the source only, and whether
they currently compile was not checked here. Nothing in these notes, and nothing below, proves the
Collatz conjecture or excludes nontrivial cycles or divergent orbits.

## Summary

- **Coverage:** 27 of 27 notes in the batch have entries. All 27 were read in full; in a few, long data tables were skimmed rather than read row by row, as the entries say. This is a **triage, not a proof audit**; no proof is endorsed as correct.
- **Classes (primary class of each entry; several entries also name a secondary aspect):**
  - Paper proof, not audited: 13 — Pooled-lifts, Power-descent-fourier, Power-orbit-frequencies, Prime-chain-transfers, Prime-classes, Prime-parent-modes, Prime-power-bits, Prime-tree-edges, Prime-tree-fibers, Prime-tree-geometry, Two-clock-cycle-packing, Valley-price, Window-prime-cancellation.
  - Conditional: 6 — Period-thinning (the 2^71 verification), Prime-fragments (Green–Tao), Prime-index-meetings (Inselmann, Guth–Maynard, Shiu), Uniform-phase-transfer (2^71 and a linear-form bound), Valley-residue-cost (Evertse), Valley-windows (Evertse; Simons–de Weger/Rhin).
  - Lean-backed, partly: 3 — Period-locking-and-Weyl-twists (`PeriodOrder.*`, `WeylOrbits.*`), Prime-cuts (`PrimeCuts.*` ingredients), Trace-period-height (`TraceRatio.ratio_path`, `modulus_at_anchor`; the asymptotics are conditional on Lagarias 2009). In each case Lean covers only part of the note.
  - Superseded: 2 — Trace-period-lattice (by Trace-period-height), Weighted-pair-entropy (by Pair-entropy-gap).
  - Computation log: 1 — Triple-game. Heuristic or exploratory: 1 — Prime-index-carries. Index or plan: 1 — Verification-2026-12-16.
- **Red flags:**
  - None confirmed.
  - One unconfirmed concern, in Prime-index-meetings: the spacing estimate appears to need a short-interval prime count with error o(h/log²u). Whether the cited Guth–Maynard corollary supplies that quantitatively could not be confirmed offline.
  - Further unverified items, not flags:
    - CI and build claims in Prime-cuts, Valley-residue-cost and Window-prime-cancellation (they point to GitHub Actions runs);
    - one entry of Verification-2026-12-16's results table (the "12 sign ambiguities") not located verbatim in its stored log;
    - a notational clash in Prime-tree-edges (it uses `F` for a scalar map).
- **Numerical spot checks:** every one reproduced the notes' figures; no discrepancy was found. Numerical agreement is not proof.
- **Verification-2026-12-16:**
  - The commit range, the 19 commits, and the 67 Python + 4 C++ + 12 earlier program counts match the repository.
  - The stored log ends in a full-pass line, and many table values occur in it.
  - Only the runner's quick mode was re-run, and it passed; the full replay was not re-run. The note claims no Lean verification.
- **High priority:** none.
- **Medium priority (9):** Period-locking-and-Weyl-twists, Period-thinning, Power-descent-fourier, Prime-index-meetings, Trace-period-height, Uniform-phase-transfer, Valley-residue-cost, Valley-windows, Window-prime-cancellation. The remaining 18 are low.
- Nothing in these notes or in this triage proves the Collatz conjecture.

Scratch scripts for the spot checks: `/tmp/claude-0/s/201949378022/scratchpad/notes/notes-uncited-9/`
(session-local, not part of the repository).

Conventions. `F` is the manuscript's map on `E = Z[ω]` in pair coordinates `(a,b)`; `T` the
shortened scalar map; `A = 3^s`, `B = 2^k`, `D = B − A`; Lean names are relative to
`lean/ColoredCarry/`. "None found" for Lean or the manuscript is the result of a textual search,
not a proof of absence.

## Entries

### Period-locking-and-Weyl-twists.md (80 lines)
- **Kind:** proof note (with a pointer to an exact finite check).
- **Subject:** Period locking for integer periodic points of `F` (least period = least period of the binary itinerary), its consequences for repeated binary words and for infinite periodic binary tails; absence of Weyl-twisted returns `F^k z = g z` and the resulting rotation congruences; an explicit symmetric/alternating pairing via `Δ = ab(a−b)`. Read in full.
- **Main claims:**
  1. Strict order separation along a common binary branch, and period locking for nonzero integer periodic points (l. 9–13) [proved in note; followed, short].
  2. For a repeated word `v^d`, `Σ A^{d−1−i}B^i C_i ≡ 0 mod (B^d−A^d)E` iff all `C_i` equal and `(B−A) | C` (l. 15–19) [proved in note; sufficiency followed, necessity via the affine certificate not checked in detail].
  3. An orbit whose binary itinerary is eventually a repeated contractive word (`A<B`) is eventually periodic; for an expansive word the orbit is periodic or escapes in norm; crude bound `d ≤ 2⌊max(‖z_0‖, H/(B−A))⌋` for finite prefixes (l. 25–33) [proved in note; sketch-level for the expansive case, l. 31].
  4. `F^k z = g z` (`g` in the Weyl group `S_3`) forces `F^k z = z` and `g z = z`; hence six Weyl-conjugate cycles for every off-axis cycle, and the exact rotation exclusions `M ∤ Bu+Av`, `M ∤ Au+Bv`, `M = A²+AB+B²`, for every colored word with an odd step (l. 39–56) [proved in note].
  5. Multiplication by `Δ` maps invariant to alternating functions on the integral candidates `X_w`, with kernel of dimension 1 if `(B−A)|H` and 0 otherwise (l. 60–66) [proved in note; short, followed at triage level].
- **External inputs:** none (the exact finite check `experiments/weyl_twists.py`, words of length ≤ 9, is described as supplementary; not re-run here).
- **Lean:** `PeriodOrder.lean`: `orbit_return_iff_code_periodic`, `period_lock_isLeast`, `period_lock_exists`, `period_lock_minimalPeriod` — these are claim 1 (for every integer periodic point, slightly more general than the note's "nonzero"); `return_replicate_iff`, `integralReturnPoints_replicate`, `integralReturnWords_replicate_card` — the "no new integral returns for `v^d`" consequence of claim 2, not the carry congruence itself. `WeylOrbits.lean`: `weylAct_no_time_shift`, `weylAct_orbit_ne`, `weyl_six_cycles`, `offAxis_iff_weylAct_injective` — the **off-axis** case of claim 4 (with `n=0,m=k`, `weylAct g z ≠ orbit z k` for `g ≠ e`); the on-axis case of the twisted-return theorem, the rotation congruences (claim 4, second half), the tail corollary (claim 3) and the `Δ` pairing (claim 5): none found (searched for twist, antisymmetric, `Δ`, contractive, eventually periodic).
- **Manuscript:** Thm `thm:periodlock` and its proof, l. 197–202 (same argument); the repeated-word sentence and the six Weyl-conjugate cycles, l. 203. The tail corollary, rotation congruences and `Δ` pairing are not in the manuscript.
- **Red flags:** none seen on a triage reading. The divisibility criterion for `Bω−A` (l. 51) was re-derived by hand: `(u+vω)/(−A+Bω) = [(−(A+B)u+Bv) + (−Bu−Av)ω]/M`, and `A((A+B)u−Bv) ≡ Mu` modulo `M` when `M | Bu+Av`, as claimed; `gcd(B−A, M) = 1` via `M ≡ 3A² mod (B−A)` re-derived. The note itself says (l. 33, 56, 66, 80) that nothing here excludes primitive scalar cycles or divergence.
- **Triage class:** Lean-backed (`period_lock_minimalPeriod`, `return_replicate_iff`, `weyl_six_cycles`, `weylAct_no_time_shift`) for claim 1 and the off-axis part of claim 4; the rest is paper proof, not audited.
- **Priority for a full audit:** medium — the core is already in the manuscript and Lean; the unformalized tail corollary (claim 3) and rotation congruences are clean and short, and the note recommends the tail corollary for the manuscript (l. 80).

### Period-thinning.md (101 lines)
- **Kind:** proof note (paper argument plus an exact checker).
- **Subject:** A shared "budget" `Σ_C λ_C`, `λ_C = n ln2 − s ln3`, over all positive cycles of `T`, used to show that distinct cycle periods (count pairs `(n,s)`) are sparse: spacing rules, a per-window count, and a lattice-geometry bound on pairs off one arithmetic line. Read in full; §5 (Padé variant) read but not followed.
- **Main claims:**
  1. Inequality (1) `A(c2^k) ≤ A(c3^j) + (c−⌊c/3⌋)Σ_{w>j} C(k−1,w−1)` for the odd inputs of any union of cycles; hence `A(X) = O(X^α)`, `α = H_2(log_3 2)`, and `Σ_C λ_C^β < ∞`, `β = .94997` (l. 18–29) [proved in note; read, not checked in detail].
  2. Assuming no nontrivial cycle below `2^71`: `Σ λ_C < .08651` over nontrivial cycles (l. 34–45) [computational: exact summation by `experiments/period_thinning.py`, not re-run].
  3. Under the same premise: two nontrivial periods cannot differ by 1–7, at most one pair differs by 8, fewer than 434,000 distinct periods in any window of `10^12` consecutive lengths (l. 5, 49–59) [proved in note given claim 2].
  4. Unconditionally: in any `N` consecutive lengths all but `o(N^{0.4872})` realized pairs lie on one predetermined line, and the total is `o(N^{0.668})` (l. 6, 61–83) [proved in note; the off-line part uses only irrationality; the total uses claim 5].
  5. `|n ln2 − s ln3| > n^{−4.13}` for `n ≥ 2^{10^6}`, both signs, by modifying the kernel of `Signed-pade.md` (l. 85–101) [sketch; the note itself says the kernel and lcm estimates "should be checked there as well"].
- **External inputs:** the reported verification of the Collatz conjecture below `2^71` (Bařina's project) for claims 2–3; the Padé construction and the bound `ln lcm(1..d) < 1.00135 d` (`d ≥ 488000`) taken from `Signed-pade.md` for claim 5 and hence for the `o(N^{0.668})` total.
- **Lean:** none found (searched `lean/ColoredCarry/` for the note name, Padé/pade, budget terms; `FORMALIZATION.md` l. 1162 lists the note as "U — not independently audited").
- **Manuscript:** not in the manuscript (no "trillion", "434", "distinct period" match; l. 905 "1.04 trillion" is unrelated). Finite bounds sharpened by `Adaptive-period.md` (336,000 per trillion, spacing ≥ 19), as the note says (l. 8); `STATUS.md` l. 401 summarises both.
- **Red flags:** none seen on a triage reading. Spot check (`t01_period_thinning.py`, 60-digit `Decimal`): `α = 0.949956 < .94996`; `b_d > B` for `d = 1..7` (smallest `b_3 = 0.1178`) and `b_8 = 0.0521 < B < 2b_8`; `gcd(a,q)=1` and `q²|p−a/q| = 0.129 < 1`; `(R−3)(R−2) ln3/(2q) = 0.086678 > .08651` (tight); `κβ/(1+β+κβ) = 0.667997 < .668` (tight) and the §5 exponent check `4.1299915 < 4.13` (tight) all reproduce. The new negative-sign Padé argument (claim 5) is the only nontrivial unverified step; it affects only the `o(N^{0.668})` total, not the finite bounds. The note states clearly (l. 8) that nothing excludes a single cycle.
- **Triage class:** Conditional (verification below `2^71`; the signed Padé estimate of `Signed-pade.md`).
- **Priority for a full audit:** medium — a precise unconditional sparsity theorem (claim 4) with a sketched Diophantine input; nothing in the manuscript or Lean depends on it, and the finite part is superseded in strength by `Adaptive-period.md`.

### Pooled-lifts.md (95 lines)
- **Kind:** mixture (short proofs about modular walks, an invariant-theory computation, exact examples).
- **Subject:** For a parity word `w` and `m | D = 2^n − 3^s`, the labelled modular walks `r ↦ (3^a r + a)/2 mod m` from all seeds: closure test, a rank gap, the pooled transition tensor (rank and `SL`-capacity), and the shape of typical individual transition tables. Read in full; the capacity proof (§2, l. 49–60) read but not checked in detail.
- **Main claims:**
  1. Return map `r_n(x) = x + 2^{−n}C_w mod m`; all seeds close iff `m | C_w`; at `m = D` closure ⇔ an integer cycle with this word (possibly a repetition); an adjacent `10→01` swap changes the carry by a unit (l. 9–15) [proved in note; followed].
  2. `Δ = I − U_n` has rank `m − gcd(m, C_w)`, a restatement of the carry congruence giving "no independent lower bound" (l. 19–23) [proved in note; followed].
  3. The pooled tensor `A e_0⊗P_0 + B e_1⊗P_1` has complex rank exactly `m` and normalized capacity `min_r (∏_O(1−r^{ℓ_O}))^{2/m}/(1−r²) = 1 − m^{−2} + O(m^{−3})` (l. 27–60) [proved in note; not checked in detail].
  4. Exceptional seeds (repeated input or output residue) number at most `(C(n+1,2)−1)√Q` with `Q = 2^{n−s}3^s`; all other seeds have the same rank-`n` normal form (l. 64–77) [proved in note; the bound `g < min(...) ≤ √Q` and `g | 2^{n−d} − 3^{s−k}` re-derived on this reading].
  5. Examples: `(10)^5` vs `01(10)^4` at `m = 781`; `(100)^k` closes modulo `D/5`; the primitive 38-bit word with `C_w = D/77` and rational start `1/77` passes the one-branch test even at `m = D` (l. 81–91) [computational, `experiments/pooled_lifts.py`].
- **External inputs:** none.
- **Lean:** none found for this note (searched pool, tensor, capacity; `PairedWindows.lean` `pooled_mass` is an unrelated pooled mass bound for paired windows; `FORMALIZATION.md` l. 1165 lists the note as "U").
- **Manuscript:** not in the manuscript. The manuscript's tensor material (`thm:neighbors`, l. 4708–4716, ranks of individual window tensors) is related in spirit but different. Follow-ups: `Branch-nullity.md`, `Distinct-lifts.md`, `Clock-join.md` (which reuses the 38-bit example).
- **Red flags:** none seen on a triage reading. Spot check (`t02_pooled.py`): carries 781 and 862 for the two 10-bit words, return shift `862·2^{−10} ≡ 521 mod 781`, cycle type of `r ↦ 3r+1 mod 781` = one 1, two 5, twenty-two 35; for the 38-bit word `s = 16`, `D = 274834860223`, `C_w = 3569283899 = D/77`, the word is primitive, numerators from `1/77` follow it, the 38 values are distinct and the next is 1; `(100)^3` has `C_w = D/5`. Exceptional-seed counts and the capacity bracket were not re-checked. The note says plainly (l. 23, 95) that a rational closure at a proper divisor gives no integer cycle and that the rank gap is only a restatement.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — negative/limiting results about an invariant approach, with nothing in the manuscript or Lean depending on them.

### Power-descent-fourier.md (266 lines)
- **Kind:** proof note (analytic number theory / random-walk counting).
- **Subject:** For `x = A p^m` (`p > 1` odd, `A` odd), counts the exponents `m` in an interval for which the first drop time `τ(x)` exceeds about `log X / D`, via a residue description of "surviving" parity words, a ballot-type path count, a bilinear character-sum bound over `(Z/2^L)^×`, and a smoothed count of powers in an exponent interval. Read in full; the steps of §§1–5 were followed at the level of exponents and bookkeeping, not every constant.
- **Main claims:**
  1. For `m ≥ L`: `τ(Ap^m) > L ⇔ S_i − t i > 0` for `1 ≤ i ≤ L`, `t = 1/log_2 3` (l. 59–69) [proved in note; followed: `C_i ≤ 3^i − 2^i < Ap^m`].
  2. `|W_L| ≍ 2^{hL}L^{−3/2}` and the weighted second-moment bound (2) (l. 78–125) [proved in note; the cyclic-rotation lower bound followed, the random-walk upper bound read as a sketch].
  3. Character-sum bound (3) `|Σ_{n∈W_L} χ(n)| ≤ 2^{(j+L−l)/2} Σ_s √(A_sB_s)` for conductor `2^l` (l. 129–187) [proved in note; multiplicities `2^{2j−l}`, `2^{L−l}` and the resulting exponent re-derived].
  4. Upper bound: at most `O_p(X^β/(log X)^{β+1/2})`, `β = 0.93543`, exponents in any interval of length `X` have `τ(Ap^m) > ⌊(log X − log log X)/D⌋` (l. 25–35, 257–260) [proved in note].
  5. For `A = 1`, `p ≡ 3 mod 4`: `F_p(K,L) ≍ 2^{K−(1−h)L}L^{−3/2}` uniformly for `K ≤ L ≤ cK`, `c < 1/D` (l. 37–50, 246–255) [proved in note; the forced prefix `1^d 0` with `d = v_2(p+1) ≥ 2` re-derived].
- **External inputs:** none beyond standard facts (Stirling, character orthogonality, structure of `(Z/2^l)^×`).
- **Lean:** none found (searched for first drop, stopping time, power descent; the only "first drop" hit, `Lifts.lean` `split27_no_lift_to_first_drop`, concerns the manuscript's `n = 27` lift example, unrelated).
- **Manuscript:** not in the manuscript (no first-drop-of-powers material; l. 189 discusses first drops of two-color lifts, a different question). Parent/summary note: `Exceptional-power-descent.md`; it supersedes the earlier `O_p(X^h)` deadline of `Power-orbit-frequencies.md`; reused by `Base-interval-bound.md`, `Product-interval-bound.md`, `Cycle-visit-count.md`.
- **Red flags:** none seen on a triage reading. Constants re-computed: `h = 0.9499555`, `1/D = 1.2902856`, `β = 0.9354283` (l. 20–21); the exponent bookkeeping `X μ_L` and `2^{γL}/√L` both `≍ X^β K^{−β−1/2}` at `L = (K − log K)/D`, and the fraction `2^{−(h−β)K}K^{1−β}` (l. 264), were re-derived. The note is explicit (l. 50, 265–266) that the results concern finite windows and cannot exclude any exponent. The random-walk tail estimate (l. 97–112) is compressed and was not checked in detail.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — a clean unconditional theorem with a real analytic argument, reused by at least three other notes; nothing in the manuscript or Lean depends on it.

### Power-orbit-frequencies.md (180 lines)
- **Kind:** proof note.
- **Subject:** Statistics of the first `K = ⌊log_2 m⌋` steps of `T` (general `ax+b`, `a ≥ 3` odd, `b = ±1`) started at `p^m` or `Ap^m`, in density over the exponent `m`: equidistribution of residues and parity words, prime-valuation frequencies at odd states, a typical size decrease, and a uniform count of non-dropping exponents. Read in full.
- **Main claims:**
  1. For fixed odd `M` coprime to `a`, residue `r` and word `w` of length `l`, the frequency of window positions with input `≡ r mod M` followed by `w` tends in density to `1/(M 2^l)` (l. 12–25) [proved in note; reduction to uniform bits and the Doeblin-type mixing bound read, followed at triage level].
  2. Valuation frequencies `∏(q_i−1)/q_i^{k_i+1}` in designated odd slots, and rate `1/P(r)` for `P(r) | U(x)` given `r | x` (`P(r)` the `r`th prime, defined in `Pure-power-transfers.md`) (l. 29–59) [proved in note, as a corollary of 1].
  3. For `3x+1`: `log(T^K(p^m)/p^m)/log m → −(1 − ½ log_2 3) ≈ −0.2075` in density; almost every exponent drops by time `K` (l. 111–130) [proved in note].
  4. In any `2^K` consecutive exponents `m ≥ K`, at most `min{2^K, 2^{d−1}2^{K H(t)}}` starts `Ap^m` fail to drop by time `K`, `d = v_2(p²−1)`; a multi-prime version uniform in the number of primes; hence `O_p(X^{H(t)})` non-dropping exponents `m ≤ X` (l. 132–178) [proved in note; followed: order of `p` mod `2^K` is `2^{K−d+1}`, failure to drop forces `S ≥ tK`].
- **External inputs:** none.
- **Lean:** none found (searched first drop, stopping time, power-descent terms; no Lean module treats powers `p^m` or density in exponents).
- **Manuscript:** not in the manuscript. The `O_p(X^{H(t)})` bound (claim 4) is superseded by `Power-descent-fourier.md` (`O_p(X^β/(log X)^{β+1/2})` at a longer deadline), as that note says (l. 34–35 there); summary in `Exceptional-power-descent.md`.
- **Red flags:** none seen on a triage reading. Claim 4's counting (entropy bound for words with `S ≥ tK`, multiplicity `2^{d−1}` of residues) was re-derived. The note says explicitly (l. 55–57, 178) that the statements concern a growing window over a family of powers, allow an infinite exceptional set, and say nothing about a single infinite trajectory.
- **Triage class:** Paper proof, not audited (claim 4 partly superseded by `Power-descent-fourier.md`).
- **Priority for a full audit:** low — elementary density statements, correctly scoped; nothing in the manuscript or Lean depends on them.

### Prime-chain-transfers.md (206 lines)
- **Kind:** mixture (short proofs of divisibility identities, density statements, a checker).
- **Subject:** For odd-to-odd maps `U(n) = (an+b)/2^{v_2}` (`a ∈ {3,5,7}` in examples, `b = ±1`) and the "prime-index chains" `p, P(p), P(P(p)), …` (`P(i)` the `i`th prime) with carried tuple `V_C(n) = Σ_j 2^j v_{p_j}(n)`: when a factor returns after two odd steps, gcd formulas for carry differences, the rate at which a factor "moves to the next index", sign symmetry of local frequencies, and density-zero equality of output tuples. Read in full.
- **Main claims:**
  1. For odd `m | n`: `m | U²(n) ⇔ 2^e ≡ −a mod m`; more generally `gcd(n, U^k(n)) = gcd(n, Σ a^{k−1−i} 2^{E_i})` (l. 26–73) [proved in note; followed — one-line identity].
  2. For `x = p²t`, `y = qt`, `q = P(p)`: first division counts agree below `d = v_2(p²−q)` with split frequency `2^{1−d}`; `gcd(U(x),U(y)) = gcd(ap²t+b, H)` (l. 81–118) [proved in note; followed].
  3. `Pr(v_q(U(n)) ≥ j | v_p(n) ≥ r, e) = q^{−j}` in natural density over odd inputs; an inclusion–exclusion frequency for a finite chain segment (l. 122–151) [proved in note + computational check].
  4. Local divisibility densities along a fixed odd-step clock are identical for `b = +1` and `b = −1` (l. 153–161) [proved in note; short].
  5. For fixed distinct odd coefficients, `V(U(ut)) = V(U(vt))` holds for a density-zero set of `t` (l. 163–195) [proved in note; a probabilistic-counting sketch using `P(p_j) ≫ j(log j)²`, not checked in detail].
- **External inputs:** classical prime estimate `p_j ≍ j log j` (Chebyshev-level); divergence of `Σ 1/p`.
- **Lean:** none found (no Lean module mentions prime indices, `Nat.nth` over primes, or prime chains; `Nat.nth` occurs only in `FiberDimension.lean` for an unrelated digit index).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Spot check (`t03_chain.py`): the paths `800085→293→55`, `101035→37→55`, `6345→347→1215`, `45→17→13`, `45→67→25` (l. 59, 65, 76–77); the identity `gcd(n,U²(n)) = gcd(n,a+2^e)` for all odd `n < 20000`, `a ∈ {3,5,7}`, `b = ±1` (no failure); every row of the return table (l. 43–55); the `|p²−q|`, split-frequency and `H` columns (l. 107–112); and the predicted chain frequencies 13.845/13.845/15.452/22.065 % with counts 27,683/27,690/30,906/44,126 in the first 200,000 odd inputs (l. 147–150) all reproduce exactly. The note says (l. 65–66, 204–206) that these are divisibility returns and frequency laws, not cycles or a convergence proof.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary and correctly scoped; numerical claims reproduce; nothing depends on it.

### Prime-classes.md (304 lines)
- **Kind:** mixture (short proofs about low binary digits, a stopping-time calculation, a summary of a large C++ survey, pointers to companion proofs).
- **Subject:** First-drop times `τ(p^m)` of prime powers under `T`: an exact five-step residue test, a 2-adic relabeling between bases of equal "depth" `d = v_2(p+1)`, the effect of `d` on delays, and a finite survey (primes `< 10^4`, exponents of signed binary weight `≤ 6`). Read in full (reproduction commands skimmed).
- **Main claims:**
  1. `τ(x) > 5 ⇔ x mod 32 ∈ {7,15,27,31}` for odd `x > 1`, giving the table of exponent classes `m mod 8`; among bases 3, 7, 11, 19 only 7 and 11 can both survive five steps (`m ≡ 5 mod 8`) (l. 9–67) [proved in note; followed].
  2. Exact relabeling: for bases of equal depth there is a unique odd `u_r mod 2^r` with `q ≡ p^{u_r} mod 2^{d+r}`, so first-drop distributions up to time `K` coincide; the limiting 2-adic unit is irrational for distinct primes (l. 94–144) [proved in note; followed].
  3. `#{2^K ≤ m < 2^{K+1}: τ(7^m) > K, τ(11^m) > K} ≥ c 2^{0.64K}` (l. 13–18) [stated here, proof in `Paired-powers.md`, not in this note].
  4. In the limiting law `1^d 0` + fair bits, `a(d−1)/(2−a) < E J_d < (a(d−1)+2)/(2−a)`, `a = log_2 3`; survival probability nondecreasing in `d` (l. 146–181) [proved in note; optional-stopping argument followed].
  5. For every prime `< 10^4` and every exponent that is a sum of at most six signed powers of two (indeed: whose low 840 bits are), the first drop occurs by step 842, attained at `p = 5279` (l. 211–262) [computational: C++/GMP survey `experiments/sparse_primes.cpp`, 5.86·10^9 signed prefixes, plus the recursion proof of `Exceptional-power-descent.md`; not re-run].
- **External inputs:** none for claims 1, 2, 4; claim 5 rests on an unreproduced C++ run at 1,280-bit precision and on `Exceptional-power-descent.md` §2; claim 3 and the "relative density one" statement (l. 203–208) are imported from `Paired-powers.md` and `Base-interval-bound.md`.
- **Lean:** none found (no Lean module treats prime powers, first-drop times or prime indices).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Spot check (`t04_classes.py`): the residue set `{7,15,27,31}` (by direct iteration of 49 lifts per class), all eight rows of the `m mod 8` table for the 16 listed bases, `τ(3^m), τ(7^m), τ(11^m), τ(19^m)` = `4,10,27,4` at `m = 5` and `4,23,20,4` at `m = 1637`, `11 ≡ 3^7`, `19 ≡ 3^5 mod 32`, depths `2,5,7,1` along `11→31→127→709`, `a/(2−a) = 3.81884`, and — from `5279^m mod 2^1000` with the stated `m` — first slope crossing exactly at step 842. The note ends (l. 300–304) by saying a first drop is not convergence and no exceptional exponent proves non-dropping.
- **Triage class:** Paper proof, not audited (claim 5 is a computation log resting on a C++ survey).
- **Priority for a full audit:** low — elementary proofs that reproduce; the strongest statement is computational and correctly labelled; nothing in the manuscript or Lean depends on it.

### Prime-cuts.md (82 lines)
- **Kind:** survey / summary of a manuscript section (with an experiment table).
- **Subject:** Observing a scalar trajectory of `T_Q` modulo an odd `M`: "blind" positions `M | z_i = 2x_i + Q` where the two branches give the same residue, the exact count `2^{b_M}` of compatible words, an averaged Poisson law for blind positions, repeated-prime and exclusive-prime bounds on one trajectory, and counterexamples. Read in full. Proofs are delegated to manuscript §18 (l. 3); the note contains only "checks on the proof" sketches.
- **Main claims:**
  1. A full residue trace modulo `M` leaves exactly `2^{b_M}` compatible parity words; `B_{Mq} = B_M ∩ B_q` (l. 7–22) [proved in manuscript `thm:blindtrace`; computational example from 192751].
  2. Averaged over uniform residues and i.i.d. bits, the number of blind positions is asymptotically Poisson(`τ`) when `n/M → τ`; recovery threshold at `log M ≈ log n` for primorial moduli; the same for prime starts with limits in the stated order (l. 28–38) [sketch here; manuscript proof].
  3. `gcd(z_i, z_j) | Q C_{ij}` with `0 < C_{ij} ≤ 3^{j−i} − 2^{j−i}`; a prime power blind twice is at most `Q(3^{j−i} − 2^{j−i})`; `m ≤ 2D + b_M` for mismatches (l. 42–44) [proved; Lean-backed in part].
  4. Multiplicative rank `≫_Q (log n)^{3/2}/log log n`; exclusive primes in almost all windows of length `c_Q(log n log log n)^{1/3}`; diagonal dominance in windows up to `c√log n` (l. 46–50) [sketch here; manuscript Theorems 18.3 ff.].
  5. Every finite parity word is realized by a seed of bit length `n + O_Q((log n)²)` with exclusive primes at every position (l. 55) [sketch here; manuscript `thm` in §"Exclusive primes are compatible with every word"].
- **External inputs:** prime number theorem (and in fixed progressions) for claims 2 and 4.
- **Lean:** `PrimeCuts.lean`: `same_outputs` (branch test `(3x+q) ≡ x mod m ⇔ m | gap`), `hidden` (hidden mismatch ⇒ blind), `affine` (positive affine carry with `c + 2^t ≤ 3^t`), `common_bound` (`m | z_i, z_j ⇒ m ≤ q(3^{j−i} − 2^{j−i})`), `joint_dvd`, `charge`, `charge_prod`, `budget` (multiplicative reuse bound). These are the deterministic ingredients of claim 3 and of the reuse inequality, not the trace count (claim 1), the Poisson law, or the asymptotic rank/exclusive-prime theorems — as the note itself says (l. 82). `PrimeCuts` is imported by `lean/ColoredCarry.lean` (l. 28); it does not appear by name in `lean/Audit.lean`.
- **Manuscript:** §"Prime observations of individual branches", l. 2863 ff.: `thm:blindtrace` l. 2870–2877 (same 192751 example), averaged threshold l. 2881–2920, repeated divisors l. 2922–2936, exclusive primes l. 2961–3036, Lean scope sentence l. 3038. The note is a companion summary of that section, not a separate source.
- **Red flags:** none seen on a triage reading. Spot check (`t05_primecuts_fragments.py`): blind counts 108, 20, 4, 0 for `M = 1, 5, 35, 385` on the first 108 steps from 192751, the four positions 36, 42, 54, 58, and the gaps 125, 63, 95 of `62, 31, 47` reproduce. The CI claim (GitHub Actions run, "938 declarations", l. 82) could not be checked from the repository and is recorded as unverified. The note says (l. 3, 56) both scalar questions remain open and that the observations permit arbitrary finite growth.
- **Triage class:** Lean-backed for the deterministic ingredients (`PrimeCuts.common_bound`, `PrimeCuts.hidden`, `PrimeCuts.affine`, `PrimeCuts.budget`); the probabilistic and asymptotic parts are paper proofs in the manuscript (audited separately under `manuscript-L*.md`), so this note adds no independent content.
- **Priority for a full audit:** low — a summary of manuscript §18, whose audit belongs to the manuscript audit; the Lean scope statement matches the source.

### Prime-fragments.md (38 lines)
- **Kind:** proof note (short, conditional on a published theorem) with an exact instance.
- **Subject:** Six distinct primes in a fixed unit class whose three-sum fragments satisfy the conditions of the `Three-sum-barrier.md` construction, showing that primality and a common unit class at the starting cut do not rescue a local reset argument. Read in full.
- **Main claims:**
  1. For `H > 81/16`, odd `M` and unit `a mod M`, there exist six distinct prime starts `≡ a mod M` with the three-sum properties, fragments arbitrarily long and starts arbitrarily close in relative size (l. 3) [proved in note, conditional on Green–Tao; the reduction to `Three-sum-barrier.md` not re-read].
  2. Local admissibility of the six affine forms `x_i = r_i + P u_i` (`i ≤ 5`), `x_6 = x_1+x_2+x_3−x_4−x_5` (l. 107–112) [proved in note; followed].
  3. An explicit instance with six 34-digit primes `≡ 1 mod 15015`, equal triple sums at step 0 and step 68, 414 distinct visited states, max/min ratio `< 5.191` (l. 89–101) [computational, with Pratt-type certificates in `experiments/prime_fragments.py`].
- **External inputs:** Green–Tao, *Linear equations in primes* (Ann. of Math. 2010), the unconditional finite-complexity case (note cites Corollary 1.7); this system has complexity 1 (checked by hand on this reading: each form avoids the span of each class in a two-class partition of the others), so the unconditional range suffices.
- **Lean:** none found (no Lean module for the three-sum construction or for primes in linear forms).
- **Manuscript:** not in the manuscript (no "three-sum", "81/16" or Green–Tao citation).
- **Red flags:** none seen on a triage reading. Spot check (`t05_primecuts_fragments.py`): all six numbers pass a 16-base Miller–Rabin test (a probable-prime test, not a certificate), all are `≡ 1 mod 15015`, both triple sums equal `3568923458367490537780818835523043` initially and `3969277676543340800527451889212772` after 68 steps, all 414 states are distinct, max/min `= 5.1907`, relative spread of the starts `6.9·10^{−5}` (< 0.01 %). The note is explicit (l. 87) that this is a negative result about one argument and makes no assertion about later states.
- **Triage class:** Conditional (Green–Tao, linear equations in primes, finite complexity).
- **Priority for a full audit:** low — a short negative result with a verified instance; nothing depends on it.

### Prime-index-carries.md (97 lines)
- **Kind:** mixture (two elementary propositions, a descriptive computation).
- **Subject:** The prime-index array `P^e(i)`; two "carry" rules on factorizations (literal `p^e ↦ P^{e−1}(p)` and pair `p² ↦ P(p)`) with a chain invariant `V = Σ 2^j a_j`; a test whether `p²q` and `q²` (`q = P(p)`) meet early under the odd Collatz map; a size restriction on meetings of starts sharing a factor. Read in full.
- **Main claims:**
  1. The pair rule terminates and its squarefree result is order-independent, determined chainwise by the binary expansion of `V` (l. 32–49) [proved in note; followed].
  2. Among the first 10,000 odd primes `p`, `p²q` and `q²` have both times to the first common odd value `≤ 10` in 2 cases, `≤ 100` in 64, median of the larger time 228; controls with neighbouring primes give 0/49/228 and 0/55/228 (l. 66–70) [computational].
  3. If odd `x, y` share a divisor `q > 1` coprime to 6, `x/y ∉ 2^Z 3^Z`, and their paths meet after `a, b` steps with `k, l` odd inputs, then `q < 3^{max(a,b) − min(k,l)}` (l. 78–93) [proved in note; followed].
- **External inputs:** none.
- **Lean:** none found (no Lean module on prime indices or meeting times; the affine carry bound `c + 2^t ≤ 3^t` used in claim 3 has a Lean analogue for the gap sequence in `PrimeCuts.affine`, but nothing for this meeting statement).
- **Manuscript:** not in the manuscript. Follow-up of `Prime-index-meetings.md`.
- **Red flags:** none seen on a triage reading. Spot check (`t06_index_carries.py`, own sieve): the array rows, `45 ↦ V = 8 ↦ 11`, `27 ↦ 11` (literal) vs `15` (pair), the paths `45→17`, `25→19→29→11→17`, `275→413→155`, `121→91→137→103→155`, the common values 5 (`p = 7`) and 1 (`p = 11`), the `−135` of the example, and the whole table (2/64/228, 9,999 controls with 0/49/228 and 0/55/228) reproduce exactly. The note says (l. 72–74) the data are descriptive and that all sampled paths reached 1 without any assumption on other paths.
- **Triage class:** Heuristic or exploratory (with two small proved statements).
- **Priority for a full audit:** low — elementary, modest and reproduced.

### Prime-index-meetings.md (204 lines)
- **Kind:** mixture (a conditional analytic theorem with external inputs, plus a census).
- **Subject:** Whether the `T`-orbits of an index `n` and of the `n`th prime `p_n` share states early: prescribing parity prefixes of both, a separation theorem on logarithmic horizons, its extension to iterates `n ↦ p_n`, and finite counts. Read in full; the analytic proof was followed at the level of exponents, not checked in detail.
- **Main claims:**
  1. Any finite parity prefix of `n` and any odd-start prefix of `p_n` occur together infinitely often (l. 20–31) [proved in note, using Shiu's theorem].
  2. Separation: for `0 < c < 2/log(4/3)` there are `η, κ > 0` such that all but `O_c(X^{1−κ})` indices `X ≤ n < 2X` have `min_{i,j ≤ c log n} |log(T^i(n)/T^j(p_n))| > X^{−η}`; also for a relative density-one set of prime indices (l. 33–45, 73–141) [proved in note, conditional on the external inputs; not checked in detail].
  3. The same for any fixed number of iterates `P_r(n)`, and even for `r ≤ a log X/log log X` (l. 143–177) [proved in note; sketch-level].
  4. For `p_157 = 919` the first shared state is 20 at times 19 and 77; `p_102 = 557` meets at 29 at times 5 and 17; meeting counts by horizons `d…4d` in four index ranges (l. 181–194) [computational].
  5. Four-prime obstruction census on the first million prime targets: 13,851 covered, 1,122 of 78,498 prime indices (l. 196–199) [computational; not re-checked].
- **External inputs:** Shiu (strings of congruent primes, JLMS 2000); Inselmann (arXiv 2402.03276), Def. 2.6 / Thm 2.18, a power-saving count of integers whose `T`-orbit stays above `m^{1−δ}(√3/2)^i` up to `c_* log m`; the prime number theorem with a second-order lower bound `π(u) ≥ u/log u + u/(2 log² u)` (Fiori–Kadiri–Swidinsky); Guth–Maynard, Cor. 1.3 (primes in intervals of length `x^{17/30+ε}`).
- **Lean:** none found (no Lean module on `p_n`, prime counting or Inselmann-type lower bounds; the note says so, l. 204).
- **Manuscript:** not in the manuscript (no citation of Inselmann, Guth–Maynard, Shiu or Fiori et al.).
- **Red flags:** one unconfirmed concern. L. 106–113: the spacing estimate (1) needs `π(v) − π(u) ≤ h/log u + O(h/log³ u)` on intervals of length about `Y^{0.65}`, i.e. a short-interval prime count with relative error `o(1/log² u)`, not just an asymptotic `∼`. Such an error is standard from zero-density estimates combined with the Vinogradov–Korobov zero-free region, but whether Guth–Maynard Cor. 1.3 is stated in that quantitative form could not be checked offline; the dependence on Inselmann's Theorem 2.18 (exact hypotheses and exceptional-set size) was likewise not checked. Spot check (`t07_index_meetings.py`, own sieve to `1.6·10^7`): `p_157 = 919`, `p_37 = 157`, `p_12 = 37`, `p_102 = 557`, the first shared states `(20; 19, 77)` and `(29; 5, 17)`, and all 16 entries of the table (l. 191–194) reproduce exactly. The note says (l. 199–204) that the theorem allows many finite exceptions, gives no bound on meeting times, and that eventual meeting is a global question.
- **Triage class:** Conditional (Inselmann's power-saving lower bound for orbits; Guth–Maynard short-interval primes; Shiu).
- **Priority for a full audit:** medium — a strong-looking unconditional-in-form theorem resting on three recent external results whose exact statements should be matched; nothing in the manuscript or Lean depends on it.

### Prime-parent-modes.md (137 lines)
- **Kind:** proof note (elementary covering-system argument) with a character computation.
- **Subject:** Fixed finite sets of primes dividing every odd parent `G_e(y) = (2^e y − 1)/3` of a target `y` under the odd Collatz map: minimal size of such a cover, the unique four-prime cover `{3,5,7,13}`, the Fourier coefficients of its target set modulo 4095, and failure one level farther back. Read in full.
- **Main claims:**
  1. At least four primes are needed and the only four-prime cover is `S = {3,5,7,13}`, which works on exactly 24 odd classes modulo 8190 (least representative 361) (l. 44–77) [proved in note; case analysis followed at triage level].
  2. Infinitely many composite targets (`361 + 8190·19t`) have least prime-ancestor depth exactly two, by Dirichlet's theorem (l. 36–40) [proved in note].
  3. The covered set is `361H ∪ 743H`, `H = ⟨2⟩ ≤ (Z/4095)^×`; 1,584 of 1,728 Fourier coefficients vanish, 48 have size `1/72`, 96 size `1/144`; limiting proportion `1/72` among prime targets; energy table by number of nontrivial components (l. 81–116) [proved in note + exact computation].
  4. No set of at most four fixed primes covers all odd grandparents of any `y` coprime to 3 (l. 120–126) [proved in note; followed: `w = 64z + 21 ≡ 1 − z mod 5`].
  5. For `S`, between 4 and 14 of the 16 two-step endpoints avoid `S` for every target class modulo 24,570 (l. 128–135) [computational, not re-checked].
- **External inputs:** Dirichlet's theorem; the prime number theorem in arithmetic progressions (for the `1/72` proportion). An external preprint ("freelan_lab", Prop. 3.1, l. 15) is cited only for comparison.
- **Lean:** none found (the note says so, l. 137; no Lean module on inverse-tree covers).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Spot check (`t08_parent.py`): `U(63317) = 371`, `U(371) = 557`, `U(641) = 481`, `U(481) = 361`, `63317 = p_6344`, `557 = p_102`; the divisor table for `G_e(557)` (each listed prime divides; for `e ≡ 3, 7` a second prime also divides); exactly 24 odd classes modulo 8190 covered by `S`, least 361; a brute-force search over odd `y < 30000` coprime to 3 and primes `3 ≤ q < 60` (first 60 legal exponents) found no cover by at most three primes and no four-prime cover other than `S`. The character counts were checked by hand (`|G| = 1728`, `|H| = 12`, `24/1728 = 1/72`, energies sum to 288, `148/284 = 37/71`). The note states (l. 12–13, 134–135) that a cover proves compositeness only for parents exceeding the divisor and that existence of prime ancestors does not follow.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary, finite, and reproduced; nothing depends on it.

### Prime-power-bits.md (244 lines)
- **Kind:** proof note (elementary 2-adic valuations) with small examples.
- **Subject:** How many initial parity decisions `mA^t` and `mB^t` share (`A, B` odd; motivating case `A = p²`, `B = P(p)`), a binary tree of all `h`-bit continuations inside one carried product, prescribed finite pasts, when fixed prime-index invariants allow all low bits, forced descents for high `2^h`-th powers, and a family of tests on a hypothetical cycle minimum. Read in full.
- **Main claims:**
  1. `D(t) = v_2(A−B)` for odd `t`, `v_2(A²−B²) + v_2(t) − 1` for even `t`, for every map `x/2`, `(ax+b)/2` (`a ≥ 3` odd, `b = ±1`); product version with exact depth iff the number of minima is odd (l. 36–84) [proved in note; followed].
  2. `v_2(x_{2i} − x_{2j}) = d + v_2(i−j)` for `x_j = mA^{N−j}B^j`, so `2^h` such starts realize every `h`-bit continuation after a common prefix; variants with fixed `Ω` and with a prescribed finite past (l. 88–145) [proved in note; followed at triage level].
  3. Mod-8 criteria for all odd residues mod `2^k` to occur among representatives with fixed `W` (and `Ω`), with sizes in `[X,(1+ε)X]` (l. 147–195) [proved in note; not checked in detail].
  4. Initial run of two-halving steps of `U` has length `⌊(v_2(x−1)−1)/2⌋`; for `x = u^{2^h}` at least `⌊(h+1)/2⌋` forced consecutive descents (l. 197–215) [proved in note; followed].
  5. `n ≡ A_h mod 2^{h+2}` with `A_h = ∏ p^{v_p(n) mod 2^h}`; if `A_h < n` and `T^j(A_h) ≤ A_h` for some `j ≤ h+2` then `T^j(n) < n`, a necessary test for a cycle minimum or least counterexample (l. 219–239) [proved in note; followed].
- **External inputs:** none.
- **Lean:** none found (no Lean module on `v_2(A^t − B^t)` for parity agreement or on prime-index carries).
- **Manuscript:** not in the manuscript. Companion: `Binary-prime-balance.md` (cycle consequence), `Exceptional-power-descent.md`.
- **Red flags:** none seen on a triage reading. Spot check (`t09_powerbits.py`): the formula `D(t)` matched the directly computed agreement length in 12,000 random cases (`A, B < 10^4`, `t ≤ 40`, four maps) with no failure; the table `7, 8, 9, 10, 17` for `13^{2t}` vs `41^t`, `45/25 → 2`, `25/11 → 1`, `31^4/127^2 → 7`, and the four inputs `13^16, …, 13^4 41^6` sharing 8 decisions and realizing all four next pairs reproduce. The note says (l. 238–244) the cycle tests are not independent and nothing settles convergence.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary and numerically confirmed; nothing depends on it.

### Prime-tree-edges.md (176 lines)
- **Kind:** proof note (Eisenstein-integer bookkeeping for scalar first-drop edges) with exact tables.
- **Subject:** Encoding a scalar first strict drop `x → d` as `z = x + dω ∈ Z[ω]` with norm `x² − xd + d²`: rays and factor replacements, splitting of rational primes, a bound on common norm divisors for a fixed pair of words, a sharp computation for the multipliers 23, 83, 431, and prescribing split-prime valuations of one edge norm. Read in full.
- **Main claims:**
  1. `F(pa) = pb, F(qa) = qb` for some integer `b` ⇔ `N(z(pa))/p² = N(z(qa))/q²`; `v_ℓ(N(z)) = 2 min(v_ℓ(x), v_ℓ(C))` at inert `ℓ` (l. 19–64) [proved in note; followed].
  2. For a fixed pair of words, `gcd(N(z(pa)), N(z(qa))) | N(H_+)N(H_−)` with constants `H_±`; `H_− ≠ 0`, and `H_+ = 0` iff the two normalized affine maps coincide (l. 68–100) [proved in note; the norm-congruence step re-derived on this reading].
  3. For `r ∈ {23, 83, 431}`, `a ≡ 3 mod 4`: `16 N = 13r²a² + 2ra + 1`, and the maximal `gcd(M_p, M_q)` is the odd part of `13(p+q)² − 4pq` (2163, 164991, 51429), attained at prime cofactors (l. 104–151) [proved in note + exact witnesses].
  4. For any finite list of split primes `ℓ ∤ mC`, the valuations of `N(z(mP(j)))` can be prescribed together with `j` modulo any integer (l. 155–176) [proved in note, conditional on the "index theorem" of `Drop-prime-boxes.md`].
- **External inputs:** the ring structure of `Z[ω]/ℓ` (standard; a reference is given); for claim 4 and the "prime cofactor with prescribed index" remark (l. 141–143), the joint occurrence theorem of `Drop-prime-boxes.md` (not read here).
- **Lean:** none found for this note. `EisensteinComplex.lean` identifies `ℤ × ℤ` with `ℤ[ω] ⊂ ℂ` for the manuscript's lattice map, but there is no Lean statement about scalar first-drop edges, `z = x + dω`, or norm gcds.
- **Manuscript:** not in the manuscript. Note that `z(x)` here is a coordinate choice for scalar edges, not a point of the manuscript's lattice dynamics `F` on `E`; the note uses `F` for the scalar first-drop map, a different meaning from the manuscript's `F` (a notational clash, not an error).
- **Red flags:** none seen on a triage reading. Spot check (`t10_edges.py`): `575 → 410` with `N = 5²·67·157`; landings 259, 934, 4849 and norms 96751, 1259551, 33960241 with the stated factorizations (1259551 prime); the identity `16N = 13x² + 2x + 1` asserted on each evaluation; for each pair the odd part of `13(p+q)² − 4pq` equals 2163, 164991, 51429, the gcd at the witness `a` equals it, the witnesses 3943, 1370359, 687403 are prime, and a scan of `a ≡ 3 mod 4`, `a < 2·10^5`, never exceeds the stated maximum. The note says (l. 174–176) that prescribed projections do not force later landings or close an integer cycle.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — short algebra that reproduces; nothing depends on it.

### Prime-tree-fibers.md (195 lines)
- **Kind:** proof note (constructive number theory on a Matula-type tree encoding) with exact checks.
- **Subject:** The multiplicative "lattice evaluation" `E(n) = M(n)(1, ω)` of the rooted-tree polynomial (`M(2) = X`, `M(P(j)) = M(j) + Y`) and how little it constrains Collatz behaviour: every lattice point with every residue class, silent projected paths for every parity word, and large families sharing many tree statistics while covering all units modulo `2^k3^l`. Read in full.
- **Main claims:**
  1. For every `z ∈ Z[ω]`, `k, l ≥ 0` and `b mod 2^k3^l`, infinitely many `n` have `E(n) = z`, `n ≡ b` (l. 14–55) [proved in note; followed: `E(7)=E(19)=E(53)=E(131)=1+ω`, a unit of order 6, and the residue/sign bookkeeping for `A, B, C` re-derived].
  2. Every finite parity word is realized by a start whose whole projected path is 0 (l. 59–73) [proved in note; CRT, followed].
  3. For fixed `k, l` a finite family coprime to 6 covers every unit modulo `2^k3^l` while sharing prime support, `Ω`, sum and product of prime indices, level counts, the full distance histogram and `M(X,Y) mod (X³−1)³` (l. 77–163) [proved in note; the move polynomial `W(t) = (2−t)(1−t³)³` and the distance table re-derived].
  4. The family can be placed in `[X, (1+ε)X]` for all large `X` (l. 167–187) [proved in note; density argument followed at triage level].
- **External inputs:** none.
- **Lean:** none found (no Lean module for Matula-type trees, prime indices, or `E(n)`).
- **Manuscript:** not in the manuscript. Companion to `Prime-tree-geometry.md` (definitions) and `Drop-spine-crt.md`.
- **Red flags:** none seen on a triage reading. Spot check (`t11_fibers.py`): `P(2^i) = 3, 7, 19, 53, 131` for `i = 1..5`; `(r_2, r_4, r_5) ≡ (11, 41, 37) mod 72` and `D ≡ 13 mod 72`; the `4L` products `D^j r_2^b r_4^c` cover exactly 24, 288, 6,912 units at moduli 72, 864, 20,736. The note is explicit (l. 189–195) that there is no uniform threshold and that nothing eliminates a candidate cycle.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — negative (non-obstruction) results with elementary proofs that reproduce; nothing depends on them.

### Prime-tree-geometry.md (219 lines)
- **Kind:** mixture (exposition with a literature dictionary, short proofs, one algebraic-independence theorem).
- **Subject:** Matula's bijection between positive integers and rooted trees, Liu's two-variable polynomial, the multiplicative encoding `M(n)` and its Eisenstein evaluation `E(n)`; how a prime-index move `p ↦ P(p)` acts; the odd fiber of `R(n) = ∏ π(p)^a` at 54; and the absence of any polynomial relation between the encodings of `5^m` and of its first drop. Read in full.
- **Main claims:**
  1. `M` is injective (from Liu's theorem); each prime polynomial is irreducible by Eisenstein's criterion at `(Y)`; `M(aP(p)) − M(ap) = Y M(a)`; `j = [X^0Y^1]M(n)` recovers the prime-index chain length (l. 62–113) [proved in note, using Liu, Thm 2.8; the irreducibility step re-derived at triage level].
  2. The odd fiber `R^{−1}(54) = {251, 299, 305, 309, 325, 345, 375}` with first drops and operation counts; `299 ↔ 305` preserve `R` and `M(1,Y)` but drop differently (l. 117–150) [computational + short proof].
  3. `E(P^j(9)) = (j+1)ω`, `E(15P^j(9)) = −(j+1)(1+2ω)` (l. 159–167) [proved in note].
  4. No nonzero `H ∈ Q(X,Y)[A,B]` vanishes on all `(M(5^m), M(F(5^m)))` (l. 181–216) [proved in note; followed: reduction modulo `D = X + 2Y` and unbounded `X`-adic valuation of the reduced outputs].
- **External inputs:** Matula's correspondence; Liu (arXiv 1904.03332), Def. 2.1 / Lemma 2.6 / Thm 2.8 (the polynomial is a complete invariant of rooted trees). Other references in the table (Eisenbud–Harris, Brevig, Lagarias–Sun, a shtuka reference) are background only.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. The note says (l. 176–177) the evaluation `E` does not change the manuscript's colored map; its `ω`-lattice here is a labelling device unrelated to the manuscript's dynamics.
- **Red flags:** none seen on a triage reading. Spot check (`t12_geometry.py`): the seven members of the odd fiber at 54 and their first drops/operation counts `(244,44), (253,8), (229,3), (232,3), (244,3), (259,3), (317,8)`; `P(9), P(23), P(83), P(431) = 23, 83, 431, 3001`; first-drop operation counts `3, 3, 3, 8` for `345, 1245, 6465, 45015`; `3001 = N(61 + 16ω)`. The background dictionary (§1) uses heavy terminology (sections, fibers, shtukas) but explicitly disclaims any structure beyond a labelling (l. 45–52).
- **Triage class:** Paper proof, not audited (largely expository).
- **Priority for a full audit:** low — expository with one clean algebraic statement; nothing depends on it.

### Trace-period-height.md (88 lines)
- **Kind:** proof note (with an exact experiment).
- **Subject:** For numerator orbits `2x_{i+1} = 3^{a_i}x_i + q a_i`, a ratio inequality for shifted coordinates `z = 2x+q` charged only to directed parity mismatches, and its use to bound the residue content `G(d)` of a proper cyclic shift of a primitive (rational or hypothetical integer) cycle by about `3^{√(n/2)}`, improving `Trace-period-lattice.md`; an analogous bound for order reversals on open paths. Read in full.
- **Main claims:**
  1. `w_N/z_N ≤ 3^u max(1, w_0/z_0)` with `u` the number of directed `0→1` mismatches (l. 7–23) [proved in note; followed].
  2. For a primitive positive numerator cycle (denominator `q` coprime to 6, minimum `L`): `2G(d) ≤ (2L+q)(3^{r_d/2} − 1)` and `G(d) ≤ 3^{⌊n/r_d⌋} − 2^{⌊n/r_d⌋}`, hence `log_3 G(d) < (A + √(A² + 2n))/2`, `A = log_3(L + q/2)` (l. 27–48) [proved in note; followed].
  3. For hypothetical integer cycles (`q = 1`), with Lagarias' two-log bound `L ≤ 400 n^{14.3}`: `log_3 G(d) < √(n/2) + O(log n)`, `log_2 B = O(√n log n/log log n)` and the full-period part `F` of `D = 2^n − 3^s` has `log_2 F ≥ n − O(√n log n/log log n)` (l. 50–67) [proved in note, conditional on the external linear-form bound].
  4. On open integer paths with a common trace modulo `m` across an order reversal: `log_3 m < (A+1+√((A+1)²+4N))/2` (l. 71–80) [proved in note; followed at triage level].
  5. Control family: one odd bit in a word of length `2d` gives `q = 2^{2d} − 3`, numerators the powers of two, `G(d) = 2^d − 1` with two conflicts; a length-1026 example with `r = 2` and 513-bit `G` (l. 84) [computational].
- **External inputs:** Lagarias, *Ternary expansions of powers of 2* (JLMS 2009), Lemma 2.2(i), `|log_3 2 − s/n| ≥ 1/(1200 n^{14.3})` (a Rhin-type linear-form bound), used only for claim 3.
- **Lean:** `TraceRatio.lean`: `ratio_step` and `ratio_path` are claim 1 (in cleared-denominator form `a·y_n ≤ gain·b·x_n` with `gain = 3^{#0→1 mismatches}`), and `modulus_at_anchor` (`m | y−x`, `2y+q ≤ K(2x+q)` ⇒ `2m ≤ (K−1)(2x+q)`) is the anchor step of claim 2. These are ingredients; the cyclic counting, the square-root bound and claims 3–4 are not in Lean. `TraceRatio` is imported by `lean/ColoredCarry.lean` (l. 37). The note itself only says "candidate Lean module … consult actual CI" (l. 23).
- **Manuscript:** not in the manuscript (no "trace period", "conflict" or `G(d)` material found). Supersedes the asymptotic error term of `Trace-period-lattice.md`.
- **Red flags:** none seen on a triage reading. Spot check (`t13_trace.py`): for `d = 3, 5, 7` the control words give `q = 2^{2d} − 3`, numerators exactly `{1, 2, …, 2^{2d−1}}`, `G(d) = 2^d − 1`, two conflicts; the 1026-step word `0U1U` gives `s = 647`, `q` of 1025 bits, minimum of 1027 bits, `G(513)` of 513 bits, `r = 2`, `1 < 2^n/3^s < 9` — all as stated. The note says (l. 3, 67) that no contradiction to an integer cycle follows.
- **Triage class:** Lean-backed for the ratio inequality and anchor step (`TraceRatio.ratio_path`, `TraceRatio.modulus_at_anchor`); the asymptotic consequences are conditional (Lagarias 2009, Lemma 2.2(i)).
- **Priority for a full audit:** medium — a precise asymptotic statement about hypothetical cycles (claim 3) relying on an external bound and on unformalized counting; nothing in the manuscript depends on it.

### Trace-period-lattice.md (98 lines)
- **Kind:** proof note (with an exact experiment and a counterexample).
- **Subject:** Exact gcd identities for lagged differences `Δ_i = x_{i+d} − x_i` of numerator orbits, the lattice of eventual/cyclic trace periods, bounds on the contents `G(d)` of a primitive cycle, and a near-full-mass statement for full-period prime-power components of `D = 2^n − 3^s` along hypothetical integer cycles. Read in full.
- **Main claims:**
  1. `G = gcd(Δ_0, {z_i : a_i ≠ a_{i+d}})_{(6')}` exactly; `G | C(word between conflicts)`, `G ≤ 3^d − 2^d`; a comparison of distinct inputs must meet a conflict within `bitlength(|Δ_0|)` steps (l. 99–113) [proved in note; followed].
  2. `G_∞(gcd(d,e)) = gcd(G_∞(d), G_∞(e))` on a nonrepeating orbit; on a primitive cycle `G(gcd(d,e)) = gcd(G(d), G(e))`, and `p^a` (`p ≥ 5`) has proper trace period iff `p^a | B` (l. 115–133) [proved in note; followed].
  3. `G(d) ≤ 3^{⌊n/r_d⌋} − 2^{⌊n/r_d⌋}` and `G(d) < 2^{d+1}(3/2)^u` (l. 135–143) [proved in note; second bound not checked in detail].
  4. For hypothetical integer cycles: `r_d ≥ log_2 n − O(log log n)` for every proper shift, `log_2 B = O(n/log log n)`, `log_2 F ≥ n − O(n/log log n)` (l. 145–176) [proved in note, conditional on Lagarias 2009; the run-length/height argument l. 155–163 is a sketch].
  5. `gcd(D, B) = 1` is false for reduced rational cycles: word `1000100110001101` has `D = 63349`, `q = 5759`, `G(8) = B = 55`, `gcd(D,B) = 11` (l. 186) [computational].
- **External inputs:** Lagarias, *Ternary expansions of powers of 2* (JLMS 2009), Lemma 2.2(i) (claim 4); the "arithmetic tensor" lower bound of `Arithmetic-tensor-observations.md` is mentioned (l. 178) but not used for any claim.
- **Lean:** none corresponding to claims 1–4 as stated. Related ingredients only: `TraceRecovery.first_conflict` (for `m` odd and both starts in `(0, m2^d]` with the same trace, the first parity conflict exists before `d` and `m` divides both gap values there) is a bounded-height variant of the "a comparison meets a conflict" step; `PrimeCuts.affine`/`common_bound` give the positive carry `0 < C ≤ 3^t − 2^t` and `G ≤ q(3^{j−i} − 2^{j−i})`. The note says "Paper proof, not a Lean theorem" (l. 91).
- **Manuscript:** not in the manuscript. Its asymptotic error `O(n/log log n)` is superseded by `Trace-period-height.md` (`O(√n log n/log log n)`).
- **Red flags:** none seen on a triage reading. Spot check (`t13_trace.py`): the counterexample (`D = 63349`, `q = 5759`, `G(8) = 55`, `B = 55`, `gcd(D,B) = 11`) reproduces exactly. The derivation `L ≤ n/(3Γ) ≤ 400 n^{14.3}` from the cited bound was re-derived (`1/Γ ≤ 1200 n^{13.3}/ln 3`). The note says (l. 119, 176–178, 186) that eventual-period constraints do not imply eventual periodicity, that full-period components are not a contradiction to integrality, and that no cycle or divergent orbit is excluded.
- **Triage class:** Superseded (asymptotic part, by `Trace-period-height.md`); the exact identities are paper proofs, not audited.
- **Priority for a full audit:** low — its strongest claim is superseded; the exact identities are short and the counterexample reproduces.

### Triple-game.md (256 lines)
- **Kind:** mixture (computer-assisted theorem: a reduction to a finite game proved on paper, plus a C++ certificate).
- **Subject:** Choosing successive bits of a common exponent `m` (or of an odd variable `x`) so that three starts `U_jG_j^m` (or `U_jx^{k_j}`) all keep positive `T`-margins, via a finite controller on 65,536 states with credits; resulting lower count `c 2^{ηK}` of simultaneous delays and explicit seeds in the product grid `3^a5^b`. Read in full (C++ procedure read, not run).
- **Main claims:**
  1. Reduction: at every node the three current states are congruent mod 64 to affine functions of the free bit parameter with odd slopes; the finite state `(A, B mod 32; b, c mod 16)` with adversarial lifts captures the arithmetic (l. 43–116) [proved in note; the update formulas were followed at triage level].
  2. The credit game (gain 4 on odd, lose 7 on even, cap 63, start 32) has an admissible set in every state containing `(32,32,32)` and `(63,63,63)` (l. 118–137, 148–168) [computational: `experiments/triple_game.cpp`, stabilised at round 720; not re-run].
  3. Hence each path has at least `(7n−32)/11` odd inputs in the next `n` decisions, margins stay positive given initial margins `> 5`, and the number of exponents in `[2^K, 2^{K+1})` with simultaneous delay through `K` is `≥ c 2^{ηK}`, `η = 1 − 11/(7 log_2 3) = 0.00853895…` (l. 12–33, 177–201) [proved in note given claim 2].
  4. Automatic seeds: `G_j ≡ −1 mod 2^16` with `U_j = 1`; multipliers agreeing mod 512; triples in one row `3^a5^{b+k_j}` (l. 204–226) [proved in note; short].
  5. In the rectangle `x, 5x, 9x, 45x` (`x = 3^a5^b`, `a` odd) the triple `x, 5x, 9x` forces a drop by step 5 and each other triple admits arbitrarily long joint delays; on a row `x, 5x, 25x` admits delays while `x, 5x, 125x` forces a drop by step 8 (l. 230–255) [proved in note given claim 2, with explicit seeds].
- **External inputs:** none beyond the unreproduced C++ certificate (claim 2).
- **Lean:** none found (no Lean module for exponent steering, credits or the product grid).
- **Manuscript:** not in the manuscript. Related: `Paired-powers.md` (two-sequence version), `Product-differences.md`, `Prime-classes.md` (which quotes the two-sequence count).
- **Red flags:** none seen on a triage reading. Spot check (`t14_triple.py`): `3^7 > 2^11`, `3^32 < 2^55`, `η = 0.0085390`; for all four seed rows of the table (l. 241–244) the residues are `3 mod 4`, the odd counts `14,14,14 / 24,23,23 / 14,15,14 / 24,24,24` reproduce, every prefix has `3^s > 2^i` and the end has `3^s > 2^{j+5}`; the five-step survival set is `{7,15,27,31} mod 32` and no `x ≡ 3 mod 4` has `x, 5x, 9x` all surviving five steps; no `x ≡ 3 mod 4` has `x, 5x, 125x` all surviving eight steps (slope criterion, i.e. for starts large enough that the slope decides), while `x, 5x, 25x` has a surviving class. The note says (l. 199–201) the limiting bit choices need not be digits of any positive integer, i.e. nothing here produces a non-dropping integer.
- **Triage class:** Computation log (a computer-assisted theorem whose decisive step is an unreproduced C++ certificate; the reduction is a paper proof).
- **Priority for a full audit:** low — a self-contained finite-game statement about finite delays, correctly scoped; independent re-implementation of the 65,536-state certificate would be the only substantive check.

### Two-clock-cycle-packing.md (91 lines)
- **Kind:** mixture (short proofs of necessary conditions, exact matching computations).
- **Subject:** Necessary conditions on a hypothetical primitive positive cycle of `T` from injectivity of `T^k` and of the accelerated map `F^j` on the cycle: a bipartite matching bound on the number of odd cycle states in `[m, z]`, "inverse shadows" that a cycle must omit, and a resulting product inequality (J) for cells `(n, s)`. Read in full.
- **Main claims:**
  1. Joint-clock packing: the cycle's odd states in `[m, z]` form a matching in the graph with edges `T^k(x) — F^j(x)`, so `#(C_odd ∩ [m,z]) ≤ R(z) ≤ I(z)`; ranks are monotone in both depths (l. 15–23) [proved in note; followed].
  2. Shadows `3x+1` and `4x+1` / `16x+5` of each odd cycle state are not on the cycle, giving `#(C ∩ [m,16H+5]) + 2#(C_odd ∩ [m,H]) ≤ U(m,16H+5)`; motif `x ≡ 7 mod 32` with `T^5(x) = T^5(3x+2) = 81t + 20` (l. 27–43) [proved in note; followed].
  3. Inequality (J) `2^n ∏(3r_i) ≤ 3^s ∏(3r_i+1)` is necessary for a cycle with minimum `≥ m` (l. 47–55) [proved in note].
  4. Examples: at `m=7, H=101, k=5, j=1` rank 24 vs 25; at `m=1001, H=4004, k=12, j=3` joint 271 vs separate 277, rejecting the cells `(661,417)` and `(1043,658)` at that floor; forced anchors from 31 lower rank 104 → 103 (l. 59–70) [computational].
  5. Limitation: no fixed finite collection of clocks at a fixed floor can exclude all cycles via (J), because near-resonant `(n,s)` pass (l. 87–89) [proved in note; followed].
- **External inputs:** none (cells are "arithmetic test cells", not tied to a verification range).
- **Lean:** none found (no Lean module on matchings, shadows or the accelerated map's injectivity on cycles).
- **Manuscript:** not in the manuscript (no "two-clock", "shadow" or joint-clock material).
- **Red flags:** none seen on a triage reading. Spot check (`t15_twoclock.py`, own augmenting-path matching): `(m,H,k,j) = (7,101,5,1)`: 28 eligible labels, 25/25 distinct endpoints, maximum matching 24; `(1001,4004,12,3)`: separate capacity 277, joint 271; `(31,500,7,2)`: joint rank 104; the motif identity for 2,000 values of `t`; and the eight odd inputs from 31 all reproduce. The (J) multipliers in the table (l. 65–66) were not recomputed. The note is careful (l. 68, 87–91) that rejecting two cells is not a new verification range and that the method cannot by itself give a universal exclusion.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — short necessary conditions whose numbers reproduce; the note itself documents the method's limit.

### Uniform-phase-transfer.md (59 lines)
- **Kind:** proof note with an arithmetic certificate (dense, relies heavily on companion notes).
- **Subject:** For a hypothetical primitive nontrivial positive cycle (minimum `m`, period `n`, `s` odd, `λ = n ln2 − s ln3`), an upper bound on `mλ/n` using the actual minimum, via a weighted phase-transfer count over blocks of 248 steps. Read in full; the argument was read but not checked in detail (it imports definitions and inequalities from `Exact-phase-transfer.md`, `Odd-density.md`, `Cycle-spread.md`, `Phase-reciprocal-budget.md`).
- **Main claims:**
  1. `mλ/n < 0.1505` for every nontrivial cycle, under the premises of `Cycle-spread.md` (l. 3–6) [proved in note, conditional; not checked in detail].
  2. Sharper bounds `0.1432, 0.1324, 0.1306` on period ranges `L = log_2 n ≤ 256`, `125 ≤ L ≤ 256`, `256 < L ≤ 4096`, and `0.1315, 0.1297` if additionally `m ≤ n²` (l. 8–17) [proved in note given the certificate and premises].
  3. Weighted continuation is maximal from shell zero, and the 249-cell certificate bounds the total mass by `2^{ft+1.2}` (`f = 0.21` for `β=1`, `0.024` for `β=3`) (l. 21–35) [computational: `experiments/uniform_phase_transfer.py`, not re-run].
  4. Under `m ≤ n²`, `limsup mλ/n ≤ (2/ln3 − 0.29)/12` (l. 58) [sketch].
- **External inputs:** via `Cycle-spread.md`: the verified Collatz range below `2^71` and an explicit linear-form bound (the row `L > 4096` uses `A = 14.3`, i.e. a Rhin/Lagarias-type bound `m ≤ 2^9 n^{14.3}`); the inequality `mλ/n < (1.8205 − E/n)/12` from `Odd-density.md` §1.
- **Lean:** none found (`FORMALIZATION.md` l. 1235 lists the note as "U"); no Lean module on phase transfer.
- **Manuscript:** not in the manuscript (no `mλ/n` or 0.1505 found). `STATUS.md` l. 474 summarises it.
- **Red flags:** none seen on a triage reading. Arithmetic check: the last column equals `(1.8205 − E/n)/12` rounded up in every row (e.g. `(1.8205 − 0.015)/12 = 0.15046 < 0.1505`), and `(26/27)(1 − 27/100) = 0.703 > 0.29` (l. 47). The bound concerns hypothetical cycles only and the note ends "They leave existence and escape open" (l. 59).
- **Triage class:** Conditional (verification below `2^71` and the explicit linear-form bound, through `Cycle-spread.md`; certificate `uniform_phase_transfer.py`).
- **Priority for a full audit:** medium — a quantitative cycle restriction resting on a chain of four unaudited companion notes and an unreproduced certificate; nothing in the manuscript or Lean depends on it.

### Valley-price.md (95 lines)
- **Kind:** proof note with exact examples and an experiment.
- **Subject:** For a periodic numerator trajectory (reduced odd denominator `Q`) containing `m ≥ 2` occurrences of a common cyclic factor `R`, a "shape cost" inequality tying the factor's position relative to the minimum `M` to the period counts, and an interval-assignment test on suffix carries modulo divisors of `D = 2^n − 3^s`. Read in full.
- **Main claims:**
  1. Shape inequality (1): `(M + j3^k) 2^{P(C_i)} ≤ M 2^{n−s−e}` for each chosen copy, where `j` counts copies with smaller start (l. 16–34) [proved in note; followed at triage level].
  2. Sorted capacities satisfy `T_(j) ≥ j`; `M ≤ sQ/(3δ) < sQ2^n/(3D)`; for disjoint copies `P(C_i) = P(R) + (m−2) min(gk, e)` (l. 36–48) [proved in note].
  3. For the counts `(n, s)` of `Mixed-blocks.md` (38-digit `n`), two disjoint copies of any `R` of length `⌊n/4⌋` with `k ≤ 0.64ℓ` and small deficit are impossible in an integer cycle (l. 58–64) [proved in note + rational certificate].
  4. All suffix carries of the rotations `RU_i` lie in the single residue class `ρ = −3^{s−k}H(R)2^{−ℓ} mod d` for `d | D/Q`; a greedy assignment of distinct values to the carry intervals is an exact feasibility test (l. 68–80) [proved in note; exchange argument followed].
  5. Examples: `n = 8, s = 4` with pattern 0101 (only value 74 modulo 175); two larger rows `(46,29)` and `(38,16)` where both intervals force the same single value, excluding all 170,544 / 3,108,105 completions as primitive integer returns (l. 82–91) [computational].
- **External inputs:** none.
- **Lean:** `PrefixGap.lean` (namespace `ResonantClosure`): `prefix_gap` (a common parity prefix of length `k` gives `x − y = 2^k t` and `T^k x − T^k y = 3^{#odd} t`) and `prefix_interval` — the `Q = 1` endpoint-gap ingredient of the affine identity at l. 25 and its interval corollary, exactly as the note says (l. 3). The shape inequality, capacities and interval matching are not in Lean.
- **Manuscript:** not in the manuscript (the manuscript's "valley" material, l. 1020–1059 ff., concerns contraction stretches, not this shape cost).
- **Red flags:** none seen on a triage reading. Spot checks (`t16_valleyprice.py`, `t17_vp_example.py`): for `n=8, s=4` the intervals `[38,98]`, `[47,92]`, `D = 175`, `ρ = 74`; for `(46,29)` the intervals `[557875145, 698728457216]` and `[1137263561, 1965850923008]` with single eligible value 606462137479, and for `(38,16)` `[577265, 211997393920]`, `[17550065, 323355934720]` with single value 128827761240 — all reproduce exactly (with the "first `t` free slots" filling); `δ = 8.6535·10^{−39}` lies in the stated bracket, `log_2(s/(3δ)) = 249.66 < 250`, and `1.8 − (2−τ)·0.64 = 1.53438 ≥ 1.53376`, `1 + (τ−1)·0.64 = 1.37438 ≤ 1.3744` with both comparisons to `n − s` holding. The note says (l. 80, 95) that a successful assignment is only necessary and that nothing forces a repeat.
- **Triage class:** Paper proof, not audited (with a Lean-backed `Q = 1` ingredient, `PrefixGap.prefix_gap`).
- **Priority for a full audit:** low — a method for excluding classes of completions within fixed counts; claims reproduce; nothing depends on it.

### Valley-residue-cost.md (162 lines)
- **Kind:** proof note (ineffective, via Evertse's S-unit inequality) with an exact finite minimization.
- **Subject:** For one complete odd block `x → y` of the accelerated map (`x + 1 = 2^d u`, `y = (3^d u − 1)/2^a`), the largest common odd divisor `M` of `x+1` and `y+1`: an exact description, a lower bound on the cofactor `t = u/M` from Evertse's theorem, a sharp exponent `1/(2+1/α) ≈ 0.26957` for nondecreasing blocks, and an application to hypothetical cycles. Read in full.
- **Main claims:**
  1. `M | u`, `M | 2^a − 1`, `2^a | 3^d t + k` (with `u = Mt`, `2^a − 1 = Mk`), and the maximal `M` is `gcd(u, 2^a − 1)` (l. 10–28) [proved in note; followed].
  2. For each `ε > 0`: `t ≥ c_ε M X^{−εL}` and `X^{1+εL} ≥ c_ε 2^d M²`, `L = log_2 3`, uniformly over blocks (l. 32–60) [proved in note, conditional on Evertse 1984, Thm 2 (13)–(14); ineffective constant].
  3. `X^{1+1/α+εL} ≥ c_ε M^{2+1/α} y^{1/α}`; for `y ≥ x`, `M ≤ C_η X^{1/(2+1/α)+η}`, and this exponent is optimal (explicit witnesses with `M = 2^h − 1`) so `log_2(F(h)+1)/h → 2 + 1/α = 3.7095…` (l. 64–100) [proved in note given claim 2; the derivation of (3) from (2) was re-derived].
  4. For a positive odd cycle with `g = gcd(e_i − 1)` and `L_0 = (2^g−1)/gcd(2^g−1, D)`: `(m+1)^{1+ε log_2 3} ≥ c'_ε L_0² 2^{g/α}` (l. 104–121) [proved in note, conditional; the note says it is decisive for nothing when `g = 1` or `L_0` small].
  5. Exact minimization of `F(h)` for 255 Mersenne moduli; table of minimal bit lengths for `h = 2, 4, …, 256` (l. 125–146) [computational].
- **External inputs:** Evertse, *On sums of S-units and linear recurrences*, Compositio Math. 53 (1984), Thm 2 (13)–(14), with `S = {∞, 2, 3}`, `T = {2}` — the same input and the same parameter choice as manuscript l. 1134, so it is covered by the manuscript audit of that citation; the "previous note" `Common-residue-cost.md` for the existence part of the `F(h)` limit.
- **Lean:** none found. `Valley.lean` and `ValleyTrace.lean`, despite the name, formalize different valley arithmetic (`pair_chain`: `4^u(T^{2u}x − 1) = 3^u(x − 1)`; `odd_chain`: `2^a(T^a x + 1) = 3^a(x + 1)` for a run of odd steps; block carries). `ValleyTrace.odd_chain` is the identity behind the first `d` steps of this note's block (`x+1 = 2^d u ↦ 3^d u`), i.e. only an ingredient; claims 1–5 are not in Lean, and the note says so (l. 153–154).
- **Manuscript:** not in the manuscript as such (the manuscript applies the same Evertse theorem elsewhere, l. 1119–1134, 1564).
- **Red flags:** none seen on a triage reading. Spot check (`t18_valleyres.py`): the explicit witnesses for `h = 2, 4, 8, 16, 32, 64` have exactly `d = b(h)`, `a = h`, `y > x`, `gcd(u, 2^a − 1) = M_h`, and bit lengths 9, 16, 31, 61, 117, 238 — equal to the "minimum bits" column of the table (l. 138–143); brute force gives `F(2) = 335` (9 bits) and `F(4) = 55679` (16 bits); `1/(2+1/α) = 0.26958`, `1 − 1/L = 0.36907`, `2 + 1/α = 3.70951`. The CI log sentence (l. 150–152) could not be checked from the repository. The note is explicit (l. 99–100, 118–121, 161–162) that the constant is ineffective and nothing decisive follows for cycles.
- **Triage class:** Conditional (Evertse 1984, Theorem 2; ineffective).
- **Priority for a full audit:** medium — a sharp-exponent theorem whose sharpness claim (`lim = 2 + 1/α`) depends on correctly matching Evertse's statement; nothing in the manuscript or Lean depends on it.

### Valley-windows.md (113 lines)
- **Kind:** proof note (ineffective, via Evertse's theorem) with a finite consistency experiment.
- **Subject:** A "window lemma" bounding the total contraction weight on an arc of at most `d` nodes by `(1+ε) log_3 y + O_{d,ε}(1)`, obtained from one cleared affine equation per arc and Evertse's S-unit inequality; consequences `N/log s → ∞` for hypothetical primitive cycles, a node-count condition on low-growth prefixes of a nonrepeating orbit, and exclusion of an explicit critical family of itineraries. Read in full.
- **Main claims:**
  1. Window lemma (W): `U ≤ (1+ε) log_3 y + O_{d,ε}(1)` on an arc with at most `d` nodes, all raw states `> 1 + 4d·2^{18}` (l. 11–65) [proved in note, conditional on Evertse 1984 Thm 2 (13)–(14); ineffective].
  2. For nontrivial primitive positive cycles, `U ≤ B_λ λ^N (1 + log y_min)` for every `λ > 1`, hence `N/log s → ∞` along any sequence with `s → ∞` (l. 67–83) [proved in note, conditional on (W) and on `y_min < 1 + 6N(2s)^{14}` from the "log gap bound and Lemma 12" (Simons–de Weger / Rhin)].
  3. On a nonrepeating positive orbit, along any subsequence with `log n_k = o(k)`, `N_k / log(k/(1 + log n_k)) → ∞` (l. 87–99) [proved in note, conditional on (W)].
  4. A critical family of itineraries (stages of fillers `C_2/C_3` followed by `A^m C_2 A^m`) with frequency `→ log_3 2` and summable inverse slopes cannot be realized by a positive integer (l. 101–109) [proved in note given (W); the arithmetic `2m ≤ 15m/8 + O(1)` re-derived].
- **External inputs:** Evertse, *On sums of S-units and linear recurrences* (Compositio 1984), Thm 2 (13)–(14), over `Q` with places `{∞,2,3}`, distinguished set `{2}`; the linear-form lower bound behind `Λ > (2s)^{−14}` (Simons–de Weger Lemma 12 / Rhin) for claim 2; definitions of nodes and weights from `Ranked-valleys.md`. The rStation preprints (l. 9) are cited as motivation only.
- **Lean:** ingredients only, as the note says (l. 113). `Valley.lean`: `pair_step`, `pair_chain` (the `A^v` row `(3^v, 4^v, 0)` in displaced coordinates), `extra_halvings` (`h ≤ 18` halvings charged as 44 pairs). `ValleyTrace.lean`: `complete_run` (raw carry `3^a − 2^a` of a complete odd run), `expansion_bounds` and `carry_compose` (carry bounds stated for raw carries as `p − q ≤ c ≤ 5(p − q)`, from which the note's displaced bounds `2(P−Q) ≤ c ≤ 6(P−Q)` follow — the normalizations were reconciled by hand for a single run, not in general), `trace_eq` (the cleared affine equation `denominator·y = numerator·x + Σ carries`), `separated_sum` (no cancellation when one term is not divisible by `D` and the rest are). Evertse's inequality, the height estimates, (W) itself and claims 2–4 are not in Lean.
- **Manuscript:** the same material is the manuscript's `lem:window` (l. 1121–1147), the theorem `N/log s → ∞` (l. 1149–1155), its corollary (l. 1157–1164) and the paragraph "An obstruction on the divergent side" (l. 1166–1171), almost verbatim (the note keeps an extra harmless `7^d` factor in the height bound). These are audited in `research/audit/manuscript-L0764-1632.md` (l. 13, 390 ff.) as Conditional and ineffective.
- **Red flags:** none seen on a triage reading. The note is explicit (l. 83, 99, 109) that the cycle result gives no explicit rate and no contradiction, that the prefix condition has no force at linear growth, and that escaping orbits need not contain the excluded arcs. The experiment `valley_windows.py` was not re-run.
- **Triage class:** Conditional (Evertse 1984, Theorem 2; Simons–de Weger/Rhin linear-form bound).
- **Priority for a full audit:** medium — it is the source of a manuscript lemma and theorem, but the manuscript contains the full argument and that has its own claim audit; a separate audit of the note would mainly check that the two versions agree.

### Verification-2026-12-16.md (154 lines)
- **Kind:** index or plan (a computation-replay record plus a source map of 78 notes).
- **Subject:** A record that the programs added in one commit range of the "inverse-orbit" research line were re-run successfully, an explanation of what such a run does and does not establish, a table of headline outputs to compare on a rerun, and a map from each of the 78 topic notes to the programs it links. Read in full.
- **What it says was verified, and by what means:**
  1. "All 67 Python programs and four C++ programs" in the GitHub comparison `acef2744…55292a6f` (19 commits), plus 12 earlier supporting programs, "ran successfully" — run sequentially with Python 3.12.16, g++ 14.2.0 and GMP, via the runner `experiments/verify_inventory.py --full`; the full output is stored as `experiments/inventory_results_2026_12_16.txt` (l. 7–9, 15–18).
  2. The runner's quick mode re-checks a handful of examples with independent implementations (23/83 square, return witnesses, length-19 slots, 345 swaps, 55-operation offsets, triple obstruction, successor polynomials, a 41-odd-step rational cycle); the full mode also compares stored JSON for `colored_carry_experiments`, `prime_index_carries`, `prime_index_meetings`, `prime_parent_modes` and `matula_orbits` (floating-point phase samples omitted) (l. 20).
  3. Scope statements (l. 24–27): a passing script proves an existence witness or a completeness claim only in its stated domain; asymptotic or uniform claims need the linked paper argument; "no new Lean replay, external peer review or novelty determination is claimed".
- **Checked against the repository (read-only):** the two commits exist; `git log` counts 19 commits in the range; the range adds or changes exactly 67 `experiments/*.py`, 4 `experiments/*.cpp` and 79 `research/*.md` files (78 topic notes plus the overnight log), one HTML explorer and one SVG figure — matching l. 7. The runner pins exactly 67 + 12 Python programs and 4 C++ programs, all present on disk. The stored log has 79 `Running` lines, four `Compiling and running` sections, and ends with "Full replay passed for 67 branch Python programs, 12 earlier ones and 4 C++ programs"; it contains no traceback. Several entries of the "results to compare" table were found verbatim in the log (`Total families: 12449`; `35 returns, 9 prime indices`; `primes 970704 eligible 15663 won 15578`; `checked 349999`, `pairs 3889244`; scaled-minima counter summing to 2,545 with 83 hits; residual bits `2596328` → `47203839`; `33104 53474 16552`; 82 clocks at length 40 with maxima below `3^40 = 12157665459056928801`). I ran the runner's **quick mode only** (`python3 -I experiments/verify_inventory.py`, from a scratch directory): it exited 0 and printed the same six lines as the start of the stored log. The full replay (about 400 MB of primes, a two-billion sieve, C++/GMP builds) was **not** re-run, so the claim that every program passes is supported only by the stored log, which is itself an artifact of the claimed run.
- **Main claims (as a note):** the replay statement above [computational log]; no mathematical claims of its own.
- **External inputs:** none.
- **Lean:** none — the note claims no Lean verification (l. 26). `lean/Audit.lean` is the generic axiom audit over all `ColoredCarry` modules (allowed axioms `propext`, `Classical.choice`, `Quot.sound`) and is unrelated to this replay; it was read, not run.
- **Manuscript:** not in the manuscript. Linked from `Overnight-2026-12-16.md`, `Research-inventory-2026-12-16.md` and `Research-questions-2026-12-16.md`.
- **Red flags:** none seen on a triage reading. The note is careful to separate "a program ran" from "a theorem is proved" (l. 24–27). One item of the results table, "12 local sign ambiguities resolved on the perturbed 306-step word" (l. 42), was not located verbatim in the stored log (the log has `perturbed 306 485 …` lines whose format I did not decode); recorded as not cross-checked, not as an error.
- **Triage class:** Index or plan (computation-replay record).
- **Priority for a full audit:** low — no mathematics of its own; the repository state matches its counts; an independent full replay would be the only further check.

### Weighted-pair-entropy.md (69 lines)
- **Kind:** paper proof (refinement of an earlier note), with an exact-arithmetic checker. Read in full.
- **Subject:** An improvement by a tiny explicit amount (δ = 2^-21 per active pair) of the exponent θ(R) in Escape-time.md's bound on how long the shortened map can stay in [m, Rm], 3 < R < 9/2. Each digit pair is recorded through the weighted count 3A+4B rather than through (A, B).
- **Main claims:**
  1. Information lemma: for four independent rows, each an arbitrary pair of binary variables, H(3A+4B) ≤ 2H_4 − δ [proved in note]. The argument has four steps: a marginal entropy cutoff; a Hellinger lower bound on relative entropy; every cell bounded below; and the collision (4,0) ~ (0,3) at S = 12.
  2. Stretch-length bound m^{θ(R)+o(1)}, θ(R) = (H_4 W_0 − δ max(0, W_0 − a))/4 [proved in note, relying on the four-pool injection and the "uniform rotation counting" of Escape-time.md and the pair grouping of Dilated-sums.md, which are not re-proved here].
  3. Limiting coefficients ≈ .187362114776 (old) vs .187362101996 (new), separated by .18736211 [computational, exact rationals].
- **External inputs:** none new (l. 3). The dependence on Escape-time.md's "two-sided logarithmic estimate" is inherited; I did not trace whether that estimate is itself conditional.
- **Spot checks:** `weighted_pair_entropy.py` was run (stdlib, ~1 s). Its output matches l. 62–65 verbatim, with exit 0. A floating check of the constants gives θ limits 0.1873621148 and 0.1873621020, a = 0.26186, 3^{1+a} = 4, H_4 = 2.03064. The only solutions of 3A+4B = 12 in {0..4}² are (0,3) and (4,0). The marginal-cutoff step is tight but holds: h_2(1/256) + 2·255/256 ≈ 2.0290 < H_4 − δ ≈ 2.0306. I re-read the chain of inequalities in §1; I found no gap but did not check every step formally.
- **Lean:** none for this content (l. 67: "remain outside Lean"). The names `Entropy`, `EntropyCount` and `OverlapEntropy` in `lean/ColoredCarry/` are about carry-colour word counts, not Shannon entropy; no declaration corresponds.
- **Manuscript:** not cited there. Linked from STATUS.md, FORMALIZATION.md, Backlog.md and Pair-entropy-gap.md. The last of these, per its own header, "strengthens" this note with a larger explicit gap, using Hillion–Johnson (Shepp–Olkin concavity).
- **Red flags:** none found. The note says explicitly that it gives no boundedness and no cycle exclusion.
- **Triage class:** Superseded (by Pair-entropy-gap.md, as far as the size of the gap is concerned). Its information lemma is a self-contained paper proof, not audited.
- **Priority for a full audit:** low — the improvement is about 10^-8 in an exponent, has been superseded, and nothing in the manuscript or Lean relies on it.

### Window-prime-cancellation.md (79 lines)
- **Kind:** companion to a manuscript section: scope, attempted counterexamples and reproducible checks. Read in full.
- **Subject:** The note covers how much of the closing denominator D = 2^n − 3^s, for a window of the scalar map, cancels against the carry. It treats four topics:
  - endpoint gcds G_i along a single path;
  - equidistribution of carries modulo M for uniform fixed-count words, including the gcd law and prefix barriers;
  - seed size for exclusive-prime lifts;
  - small-seed tests.
- **Main claims:**
  1. A common prime-power factor of two non-identical windows at shift r is < 3^r [proved in note; Lean core]. At most O_θ(B(1+N/n)) representatives cancel a factor ≥ 3^{θn}, and there is a reduced-denominator growth statement for one infinite sequence with limiting odd frequency p [sketch here; the note says the full proofs are in the manuscript].
  2. For uniform words of fixed length and count, residues mod M equidistribute with stretched-exponential relative error up to M = exp(√n) [proved in the manuscript, not in the note]. The gcd law of the carry against D_0 ≤ e^{Kn} holds in total variation O(e^{−c√n}), with expected log of the cancelled part O(log n) [same]. All of this persists under prefix barriers of mass ≥ exp(−n^{1/10}) [same]. Replacing the multiplier test by actual no-descent uses Baker–Wüstholz [external].
  3. Exclusive-prime lifts need at most n + 3log₂n + 3log₂log n + O(1) bits, with a lower bound of n + 2log₂n − O(1) for the family 0^{n−s−1}1^s0 [paper proof in manuscript]. The gap between the exponents 2 and 3 is stated as [open].
  4. Five experiment tables [computational].
  5. The note states that neither the cycle question nor the divergence question is decided by these results (§5) [open].
- **External inputs:** Baker–Wüstholz (two fixed logarithms) for the no-descent replacement. The Tao Syracuse paper is mentioned only for comparison.
- **Spot checks:** I reran `window_divisors.py`, `small_seed_cuts.py` and `dense_prime_lifts.py`. They needed `python3 -B` without `-I`, because of sibling imports, and none writes files. Each took a few seconds, and each output is byte-identical to its stored JSON. Figures I found in the stored outputs:
  - 736421 + 163211 = 899,632 pairs; 4,581 shared; 936 at distance three; 221 integer endpoint checks;
  - 41 no-descent starts, 41 multiplier survivors, 39 distinct residues, 2 colliding pairs;
  - dense lifts: 9,728 cases, 8,863 first-lift successes, maximum shift 3, and the lift counts 5,941 and 18,625.

  `fixed_count_cuts.py` and `prefix_barrier_cuts.py` were not rerun. The small examples were checked by hand: 10101010 has width-four cancellation 7 since 2^4 − 3^2 = 7; at (5,3), 2^5 − 3^3 = 5.
- **Lean:**
  - Lean has the finite combinatorial cores: `WindowDivisors.difference`, `WindowDivisors.equal_counts` and `WindowDivisors.unequal_counts`. These are the common-divisor bounds m < 3^r for equal and unequal counts; they are an ingredient of claim 1, not the representative count or the infinite-sequence statement.
  - `CarryFrequency.recover`, `unique_start`, `zero_digits`, `digit_bound`, `large_neighbor` and `support` cover the digit recovery behind claim 2's Fourier step. They are an ingredient only; the analytic estimates are not in Lean.
  - Both modules are imported in `lean/ColoredCarry.lean`. The note says this itself at l. 141.
  - The claim of a CI build and audit at 4943c31 (976 and 986 audited declarations; 1,062 jobs) points to GitHub Actions run URLs and was not verified (offline, and Lean is not run here).
- **Manuscript:** this note covers manuscript §"Prime cancellation in scalar windows" (`sec:windowcuts`, from l. 3078), including `thm:gcdlaw` (l. 3183) and `thm:barriercuts` (l. 3227). It also covers `thm:denseprimelifts` (l. 3042) in §`sec:primecuts`. The manuscript remark at l. 3221 matches the note's Lean scope statement and its (5,3) example. The note's "Theorem 18.8 and §19" was not matched against compiled numbering.
- **Red flags:** none confirmed. Unverified items:
  - the CI and run-count claim;
  - the asymptotic theorems, which are paper proofs in the manuscript and not audited here.
- **Triage class:** Paper proof, not audited (the proofs are in the manuscript). Lean ingredients: `WindowDivisors.*`, `CarryFrequency.*`. One step is conditional on Baker–Wüstholz.
- **Priority for a full audit:** medium. The manuscript relies on this material, but through its own §19 proofs, so the audit belongs to the manuscript section rather than to the note. The note states strong unconditional analytic theorems (gcd law, barrier cuts).

