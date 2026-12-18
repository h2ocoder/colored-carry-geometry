# Line-by-line proof audit 4: heterogeneous motif bounds and projective window rigidity

STATUS: complete

Audited notes (every line read):

- `research/Heterogeneous-motif-position-bounds.md` (90 lines), corresponding to manuscript lines 1216–1246.
- `research/Projective-window-rigidity.md` (72 lines), corresponding to manuscript lines 1947–2022.

## Summary

**Coverage.** Every line of both notes was read. Every identity and inequality was re-derived by hand; every quoted constant and every table entry was recomputed by independent scripts (exact integers, `fractions`, or 80-digit interval arithmetic). The two repository checkers were rerun read-only and reproduced their saved JSON outputs exactly. The manuscript passages and the Lean module `lean/ColoredCarry/SparseCarry.lean` were compared (Lean read, not run).

**Headline results and verdicts.**

*Heterogeneous-motif-position-bounds.md*

1. Whole-motif clock (Section 1): for any nonempty word M of expanding runs repeated t ≥ 2 times between positive integral endpoints, `Q log2 ≤ q H(x)` and `H(z) ≤ h H(x)` with (q,h) = (5,4) for t ≥ 2, (15/7,16/7) for t ≥ 3, (5/4,7/4) for t ≥ 8. **The proof stands (Checked).**
2. Position-sensitive inequality `s < K_pos(b,d;q,h) H_*` for a hypothetical positive cycle with single even runs (Section 2). **The proof stands**, every step re-derived; it imports the hypothesis `y_min ≥ 15` from the earlier notes ("as before"), which in the final application follows from the external verification bound. Status **Conditional** only on that import.
3. Table of minimum b (Section 3). **All 36 entries reproduced exactly** by an independent dynamic program in exact integer arithmetic, with both boundary tests (excluded at b_min−1, not excluded at b_min) confirmed. The exclusion they express is **Conditional** on the external inputs reused from `Sparse-expansion-defects.md` (the published verification below 2^71, Rhin's bound as quoted by Simons–de Weger); all determinant-bracket and tail arithmetic was recomputed and holds.

*Projective-window-rigidity.md*

4. Exact arithmetic clocks at fully flanked maximal interfaces (Section 1): valley `v3(a)=u, v2(a+b)=K`; peak `v3(a)=S, v2(a+b)=2v`. **Checked.**
5. Paired-window scale and carry-content rigidity (Section 2): common scale λ = h/k, h,k prime to six, k | content of the first window, h | content of the second, h,k ≥ 5 if λ ≠ 1, content one implies injectivity. **Checked.**
6. Exponential content cost of L ≥ 2 consecutive copies (Section 3): `k^(L-1) | g_0`, `h^(L-1) | g_(L-1)`, `min ≥ 5^(L-1)`; minimal cyclic period b for a primitive cycle; no eventually periodic record for a divergent orbit. **Checked with repair** (wording: "nonperiodic orbit" must be read as "orbit with no repeated state", i.e. not eventually periodic).
7. Explicit paired collision C_3C_2 / C_2C_3 (Section 4). **Checked** (all numbers recomputed from the seeds).

**Status counts.** Heterogeneous note: 20 Checked, 4 Conditional, 2 Not checked (26 entries, plus one line of plans with no claim). Projective note: 18 Checked, 1 Checked with repair, 1 Conditional (20 entries, plus one line of plans with no claim). No Gap, no False.

**Gaps / False / repairs (one line each).**

- Repair (Projective note line 42, and manuscript line 1981): "If the underlying orbit is nonperiodic" must mean "never repeats a state" (not eventually periodic). An orbit that is eventually periodic but not purely periodic could contain two consecutive copies starting at the same state, with λ = 1. With that reading (which `CriticalScarcity.lean` also uses for "nonperiodic orbit") the argument is complete.
- Remark, not an error (Projective note line 50): "any primitive cycle containing two consecutive copies" implicitly requires the copies to start at distinct states, which holds automatically when the record has fewer than b circuits.
- Remark, not an error (Heterogeneous note line 31): positivity of the least residue x uses that c is odd (so x = 0 is not a solution). The note does not say this, but it is true; I proved it from the composition law.

**Thinnest margins** (all decided exactly or with rigorous intervals, so none of them threatens a conclusion):

- Upper base for μ = log_8 9 = 1.0566417: 317/300 exceeds it by 2.50·10^-5 (exact comparison 9^300 < 8^317). For ν = log_3 4 = 1.2618595: 631/500 exceeds it by 1.40·10^-4.
- First determinant bracket: p log2 − q log3 exceeds the cap 6·705/(2^71−1) by a factor of only 1.0010 (interval-checked).
- K_pos thresholds: at the excluded boundary b = b_min−1, C/K_pos is 1.00097 for (d=2, t≥2), 1.0014 for (d=15, t≥8), 1.0023 for (d=10, singleton), 1.0027 for (d=15, t≥2). The d=1, t≥2 entry (the sentence "one motif with two copies permits no b ≤ 705") has margin 1.0075 at b=705.
- Tail: at s = 10^21, s/C = 250000 against 14 log(2s) + log 8460 < 695.71.

**What the conclusions depend on.** The Section 1 clocks of both notes and the Section 2–4 algebra of the projective note are self-contained and elementary. The cycle bound of the heterogeneous note additionally uses: `y_min ≥ 15` (imported); for the table, the published verification of convergence below 2^71 (Bařina), Rhin's lower bound for |k log2 − s log3| in the form `(2s)^-14` quoted via Simons–de Weger, and the bracket lemma from `Sparse-expansion-defects.md` (whose logic I re-derived); for the "max with 165" remark, `Ranked-valleys.md` (not audited).

**What I did not check.** The external theorems themselves (the verification below 2^71, Rhin's bound and the exact form quoted by Simons–de Weger; my recollection is that the Simons–de Weger form is roughly `exp(-13.3(0.46057 + log k))`, which implies `(2s)^-14` for large s, but this recollection was not checked against the sources). The general bound b ≥ 165 of `Ranked-valleys.md`. Prior-art statements about rStation papers (no web access). The CI/build statements in line 87 of the heterogeneous note. The statement of the manuscript's later three-copies theorem (lines 2249–2264) was read but not audited.

None of these results proves the Collatz conjecture or excludes all cycles; both notes say so, and nothing here suggests otherwise. The cycle results concern only hypothetical cycles with every even run of length one.

---

## Note 1: Heterogeneous-motif-position-bounds.md

Notation check (my own derivation). With n = 6x+1 and the shortened map, a complete run C_a = 1^a0 sends x to F_a(x) = (3^a x + 3^(a−1) − 2^(a−1))/2^(a+1). Indeed T^j(n)+1 = (3/2)^j(n+1), and for an a-run followed by exactly one halving to n' one gets 3^a(n+1) = 2^a(2n'+1). Writing n = 6x+1 and n' = 6y+1 gives the formula. Here F_1(x) = 3x/4 (A) and F_2(x) = (9x+1)/8 (B). Every output n' is ≡ 1 mod 3 because 3 | 2n'+1, and it is odd because the even run is single. So every state of a single-even-run cycle has the form 6x+1 with x > 0 when the cycle is nontrivial.

**H1 (l.3) Scope.** Extends the two earlier notes under the single-even-run restriction; no novelty or kernel claim. Kind: statement of scope. Status: **Checked** (consistent with the content).

**H2 (l.7–9) Affine form.** For a word M of complete runs C_a (a ≥ 2) with odd count S and shortened length k (k = S + number of runs), `F_M(x) = (Nx+c)/D`, N = 3^S, D = 2^k, L = N − D > 0. Kind: proved (by composition). Check: composition of the F_a gives this form with integer c (the recursion `c ← 3^a c + (3^(a−1)−2^(a−1)) D_prefix`). L > 0 because N/D = Π 3^a/2^(a+1) and each factor is ≥ 9/8 for a ≥ 2. Status: **Checked**.

**H3 (l.9–11) 0 < c ≤ L.** Kind: proved by the convex-combination formula. Check: with F_a(x) = r_a x + (r_a − 1)p_a I computed p_a = (3^(a−1)−2^(a−1))/(3^a−2^(a+1)) ∈ (1/3, 1] for a ≥ 2 (p_a ≤ 1 ⇔ (3/2)^(a−2) ≥ 1; p_a > 1/3 ⇔ 3·2^(a−1) < 4·2^(a−1)). Composing two maps gives (R−1)p = r_2(r_1−1)p_1 + (r_2−1)p_2 with positive weights summing to r_1r_2 − 1, so p remains in (1/3,1]; and c = Lp. Recomputed on 1080 words (`motif_clock_check.py`): 0 < c ≤ L, 3c > L, gcd(c,6) = 1. Status: **Checked**.

**H4 (l.13) `D^t(Lz+c) = N^t(Lx+c)`, `D^t | Lx+c`.** Kind: proved. Check: F_M(x) + p = (N/D)(x + p); iterate t times and multiply by L. Since Lz + c is an integer and gcd(D,N) = 1, D^t divides Lx + c. Status: **Checked**.

**H5 (l.14) `2^(tk) ≤ Lx+c ≤ 3^S(x+1)`.** Check: Lx + c > 0 and divisible by D^t; Lx + c ≤ L(x+1) < N(x+1). Status: **Checked**.

**H6 (l.18) `(t−η)S log2 ≤ H(x)`.** Check: from H5, tk log2 ≤ S log3 + log(x+1) ≤ S log3 + H(x); use k ≥ S (in fact k > S). η = log_2 3 < 8/5 because 3^5 < 2^8. Status: **Checked**.

**H7 (l.19) `H(z) ≤ H(x) + t log(N/D) ≤ H(x) + (η−1)Q log2`.** Check: z + 1 = R^t(x+p) + 1 − p ≤ R^t(x+1) since R > 1 and p ≤ 1; t log R = t(S log3 − k log2) ≤ tS(log3 − log2). Status: **Checked**.

**H8 (l.21) Motif-specific charge `q = t/(tk/S − η)`.** Check: from tk log2 − S log3 ≤ H(x), multiply by t/(tk/S − η); valid because tk/S > t ≥ 2 > η. Status: **Checked**.

**H9 (l.23–27) Table of (q,h).** Check: q = t/(t − 8/5) at t = 2, 3, 8 gives exactly 5, 15/7, 5/4, and t/(t−η) decreases in t, so each value is valid for all larger t; h = 1 + (3/5)q gives 4, 16/7, 7/4 (using η − 1 < 3/5). Verified with exact fractions. Status: **Checked**.

**H10 (l.29) Remarks on scope.** The t ≥ 3 and t ≥ 8 pairs equal those of `Repeated-expansion-blocks.md` (read: its table lines 32–36): **true**. For t = 2 the first-token clock does not bound S for a heterogeneous motif, so the pair (15/7,16/7) is not claimed: a correct statement of what is not proved. For t = 1, t − η < 0: correct. The finite sample claim was reproduced by rerunning the checker; my own 200 least-residue probes at t = 2 also found no violation of (15/7,16/7). This is exploration only and proves nothing. Status: **Checked**.

**H11 (l.31) Reproduction recipe and legality.** Claims: the least positive solution of Lx + c ≡ 0 mod D^t gives an integral endpoint; every complete-run prefix is integral; each run has v2(n+1) = a and exactly one even step. Check: (i) L is odd, so the congruence has one class. Positivity of x needs c odd, which holds because the first run contributes an odd carry and each later step adds an even multiple of D_prefix; the note omits this. (ii) The endpoint numerator ν over D^t satisfies Lν/D^t = N^t(Lx+c)/D^t − c ∈ ℤ with gcd(L,D) = 1, so D^t | ν. (iii) The full numerator is N_s·P + c_s·D_p (P the prefix numerator), so D_p | N_s P, hence D_p | P. (iv) 3^a(n+1) = 2^a(2n'+1) with 2n'+1 odd gives v2(n+1) = a, so T^j(n) is odd for j < a, T^a(n) = 2n' is even, and n' is odd. My script iterated the actual map on 2,800 blocks (50,400 runs) and confirmed every label and single even step. Status: **Checked** (the omitted "c odd" step is supplied above).

**H12 (l.35) Cycle setup.** A hypothetical nontrivial positive cycle with all even runs single, b expanding stretches W_i alternating with maximal A stretches, minimum valley first; each W_i is partitioned into B chains and at most d exceptional blocks M^t, with empty B slots inserted so that a stretch with d_i blocks has d_i + 1 slots. Check: b ≥ 1 because all-expanding cycles strictly increase x and all-A cycles strictly decrease it. A minimum of x on the cycle is a valley. The slot convention is consistent. Hidden hypothesis made explicit: every C_a with a ≥ 3 must lie inside some exceptional block (otherwise the decomposition does not exist). Status: **Checked**.

**H13 (l.37) Local clocks μ, ν.** B chain of v tokens: z+1 = (9/8)^v(x+1) and 8^v | x+1, so v log8 ≤ H(x) and H(z) ≤ H(x) + v log(9/8) ≤ μH(x). Contraction A^u from z to y: z = (4/3)^u y, 3^u | y, so H(z) ≤ H(y) + u log(4/3) ≤ νH(y). Expansions increase x and contractions decrease it. All re-derived. Status: **Checked**.

**H14 (l.39–41) f(i,p).** Check: the slots preceding slot (i,p) are the d_j + 1 slots of each earlier stretch plus the slots before the p_i earlier blocks of W_i. That makes (i−1) + Σ_{j<i} d_j + p_i = i − 1 + p of them. Forward from y_1 the height is multiplied by at most μ per slot and h per block, with contractions free, giving μ^(i−1+p)h^p. Backward from y_1 across the cyclic boundary one crosses the contractions after W_b, …, W_i (b+1−i of them, factor ν each), and backward expansion steps only lower the height. Status: **Checked**.

**H15 (l.43–45) g(i,p).** The block after slot (i,p) starts at the slot's end: one more μ forward, the same backward cap. Status: **Checked**.

**H16 (l.47–51) Cycle-product relations, `s < 5V/2 + 3Q`.** Check: per circuit z_i/y_i = R_i(1 + p_i(1−1/R_i)/y_i) exactly, so U log(4/3) = P + Λ with Λ = Σ log(1 + p_i(1−1/R_i)/y_i) = k log2 − s log3 > 0. Each term is < 1/y_min, and < (1 − 1/R_i)/15 < log R_i/15 when y_i ≥ 15. P ≤ V log(9/8) + Q log(3/2), since each block token C_a has log r_a = a log(3/2) − log2. Then U < (16/15)(V log(9/8) + Q log(3/2))/log(4/3), and the coefficients 0.43672 < 1/2 and 1.50338 < 2 follow from the exact comparisons 9^32·3^15 < 8^32·4^15 and 3^46 < 2^16·4^30 (both verified). Then s = U + 2V + Q. Dependency: `y_min ≥ 15` is imported ("as before") from `Sparse-expansion-defects.md`/`Ranked-valleys.md`. In the final application it follows from the verification bound (all states ≥ 2^71). Status: **Conditional** (on that import); the algebra is checked.

**H17 (l.53) Per-slot and per-block charges.** A slot with v tokens: v ≤ fH_*/log8 < fH_*/2, so 5v/2 < (5/4)fH_*. A block: Q_blk ≤ qgH_*/log2 < (3/2)qgH_*, so 3Q_blk < (9/2)qgH_*. Uses log8 > 2 and log2 > 2/3 (interval-checked). Status: **Checked**.

**H18 (l.55–57) Grid path and `s < K_pos(b,d;q,h) H_*`.** Check: each decomposition maps injectively to a monotone path from (1,0) to (b,d'), whose node and edge weights are exactly the charges of H17. So s is below the path weight times H_*, which is at most the maximum. Status: **Conditional** only through H16 (`y_min ≥ 15`); the combinatorial reduction is checked.

**H19 (l.59) Padding to d, monotonicity in b, exact DP.** Padding the last row adds nodes and edges of nonnegative weight and leaves earlier (i,p) unchanged. Appending a row raises every cap ν^(b+1−i) (ν > 1) and leaves forward factors unchanged. Both arguments also hold with the rational upper bases. The DP (max of the vertical and horizontal predecessor) is correct. My independent exact DP agreed with brute-force enumeration of all allocations on 100 grids (b ≤ 5, d ≤ 4, four (q,h) types). Monotonicity in b and d was spot-checked exactly. Status: **Checked**.

**H20 (l.63) Reuse of the determinant/transcendence implication.** "b ≤ 705 and s < KH_*, K ≤ 4·10^15, is impossible." Kind: quoted from `Sparse-expansion-defects.md` (I read lines 78–93 of that note), resting on external results. Check of everything checkable: I re-derived the bracket lemma (if pt − rq = 1, r log2 − t log3 < 0 < α = p log2 − q log3 and 0 < Λ < α, then a = kt − rs ≥ 1 and c = ps − qk ≥ 1, so s ≥ q + t). With 80-digit intervals (`brackets_check.py`) I confirmed both determinants equal 1, the signs, α_1 > 6·705/(2^71−1) (ratio 1.0010), α_2 > 6·164/(3^70−1) (ratio 2.26·10^8), q+t = 397560349370386783 and 7941964418702608664581, S0/C = 99.39 > 80 log3 = 87.89, 12·705/3^80 < 6·164/(3^70−1), and at s = 10^21 that s/C = 250000 > 14 log(2s) + log 8460 (< 695.71), with s > 14C for monotonicity. Also e^(H_*) = 6(y+1) ≤ 12y for y ≥ 1. Not checked: the verification below 2^71 and Rhin's bound (see Summary). Status: **Conditional** (external theorems; arithmetic checked).

**H21 (l.63) Exact rational evaluation.** Upper bases 317/300 > μ and 631/500 > ν (exact: 9^300 < 8^317, 4^500 < 3^631), common denominator 1500^b(300 h_den)^d and weight scale 4 q_den. I read the script's DP and confirmed that its integer scaling represents (5/4)f and (9/2)qg exactly, with divisibility asserted at each step. Because min and max are monotone, the result is a rigorous upper bound for K_pos. Status: **Checked**.

**H22 (l.65–77) Table of minimum b.** Check: my own exact DP (`kpos_check.py`, independent code, scaling by mu_den^(b+d)·nu_den^b·h_den^d) reproduced all 36 entries. For each entry it confirmed K_pos < C at b_min − 1 (when b_min > 1) and K_pos ≥ C at b_min (when b_min ≤ 705). With b-monotonicity this proves that every b < b_min is excluded and that the certificate does not reach b_min. Margins are listed in the Summary. As a side observation, with the true μ, ν (30-digit floats, informational only) four entries would improve by one (470→471, 620→621, 541→542, 128→129). The table is therefore conservative, as it should be. Status: **Checked** as a computation; its meaning as a cycle exclusion is Conditional through H20 (and H16).

**H23 (l.79) Combination with 165 and comparisons.** The earlier values b ≥ 286 (constant label, arbitrary multiplicity, d = 20) and b ≥ 415 (t ≥ 8, d = 20) match `Repeated-expansion-blocks.md` lines 77–86. The new values 412 and 509 match the table. "One exceptional repeated heterogeneous motif, even with only two copies, permits no b ≤ 705" is the d = 1, t ≥ 2 entry (706, margin 1.0075). The bound 165 is from `Ranked-valleys.md`, not audited. Status: **Conditional** (on the 165 bound and H20); the comparisons themselves are checked.

**H24 (l.83) Executed checks.** Reran `node experiments/motif_position_bound.js`: output identical to the saved JSON. Counts verified independently: 4^2 + 4^3 + 4^4 − 12 = 324 heterogeneous words plus 7 extra gives 331; 331·9 = 2979 blocks; 331·3 = 993 with t ≥ 8; 4·5·6 = 120 small grids. Coverage of the checker: it checks the affine identity, the clocks and the (q,h) inequalities on least-residue blocks, actual parity steps, and DP versus enumeration on small grids, and it recomputes the brackets and tail. It does not check the cycle argument of Section 2 or the external theorems. Status: **Checked**.

**H25 (l.85) Prior art.** Kind: bibliographic claim about rStation paper 161 and earlier notes. Not verifiable here (no web access). Status: **Not checked**.

**H26 (l.87) CI and branch status.** Kind: claims about CI runs and Lean declarations. Not in scope; no Lean or lake run. Status: **Not checked**.

(l.89, plans: no claim. The sentence "the uniform table above does not prove the strongest possible allocation bound" is a correct caveat.)

### Comparison with the manuscript (lines 1216–1246)

- Statements of the clock (1217–1225) agree with Section 1, including the same three (q,h) pairs and the same caveat for t = 2. The manuscript writes `Q_0 = tS`. It omits the motif-specific charge (note l.21) and the reproduction recipe (l.31).
- f, g, K_pos and the padding and monotonicity arguments (1227–1234) agree with Section 2. The manuscript does not restate `y_min ≥ 15` or the cycle-product relations here; it refers to "the preceding product argument" (subsection at lines ~1183, 1201).
- Table (1238–1244): rows t ≥ 2, t ≥ 3, t ≥ 8 for d = 1, 2, 5, 10, 15, 20 coincide exactly with the note. The manuscript omits the d = 0, 30, 40 rows and the singleton column. The manuscript says "K_pos ≤ 4·10^15"; the script uses the strict K_pos < C, which is harmless.
- Lean: no formalization of the motif clock, of K_pos or of the table. `SparseCarry.lean` contains only supporting definitions: `carry` with the composition law `carry_append`, `wordMap_eq` (the word's affine map), `carry_of_scalar_runs` (affine relation from actual runs), `carry_odd`, `carry_gcd_six`. Nothing is formalized about 0 < c ≤ L or the repeated-block divisibility.

---

## Note 2: Projective-window-rigidity.md

**P1 (l.3) Scope.** Refinement of `Variable-shift-packing.md`, not a cycle exclusion; single-even-run segments with maximality hypotheses. Status: **Checked** (consistent with the content).

**P2 (l.7) `1/3 < p ≤ 1`; c, m, q prime to six.** Check: p ∈ (1/3,1] by the convexity argument of H3. c is odd (H11) and c ≡ e·D_prefix ≢ 0 mod 3 (each single-run carry 3^(a−1) − 2^(a−1) is prime to 3 for a ≥ 2). N − D is odd and prime to 3, so m | c and q | N − D are prime to six. Verified on all words of length ≤ 4 over labels 2..6. Status: **Checked**.

**P3 (l.11) Peak before A^u is ≢ 0 mod 3; valley before an expanding run is odd; v3(y) = u, v2(z) = 2v.** Check: the normalized output y' of C_j, j ≥ 2, satisfies 2^(j+1)y' ≡ −2^(j−1) mod 3, so y' ≡ 2 mod 3 (also verified numerically). A run of length ≥ 2 from 6x+1 needs v2(6x+2) ≥ 2, i.e. x odd. Then y = 3^u w/4^u with 3 ∤ w, and z = 4^v y'/3^v with y' odd. Status: **Checked**.

**P4 (l.11–13) `v2(qy+m) = K`, `v3(qz+m) = S`.** Check: D(z+p) = N(y+p), times q. qy + m is prime to 3 (3 | y because u ≥ 1, and 3 ∤ m); qz + m is odd (z even, m odd). Status: **Checked**.

**P5 (l.15–18) Exact clocks after reduction.** Check: r_y = qy/m reduces by g = gcd(y,m), which is prime to six, so v3(a) = v3(y) = u and v2(a+b) = v2(qy+m) = K. r_z = −(qz+m)/m reduces by gcd(z,m), so v3(a) = S and a + b = −qz/g', giving v2 = 2v. My Python scan of actual trajectories from seeds 1..2·10^5 (`projective_check.py`, independent of the repository code) asserted these valuations at 18,125 flanked interface visits without failure. Status: **Checked**.

**P6 (l.20) One-sided conditions; collisions fix (u,K) or (S,v); remark on the earlier B/C3 collision.** The valley clock needs only a maximal preceding contraction with expansion before it, and A after the word. The peak clock needs A before the word and a maximal following contraction. Both are correct as derived in P3–P4. For the B/C3 remark I checked the numbers in `Variable-shift-packing.md` line 60: 495/1 = 225·11/5 = 495; the preceding states 660 and 300 give 3·660/4 = 495 and 3·300/4 = 225, with 660 ≡ 0 mod 3, so that contraction is not maximal; the successors are 557 and 380. So it is not a counterexample to the maximal clocks. Status: **Checked**.

**P7 (l.24) Equal records give equal S, K and equal contraction lengths.** Also −r_z/(r_y+1) = (qz+m)/(qy+m) = N/D. Status: **Checked**.

**P8 (l.26–28) Number of words with given S,K is `binom(E+ℓ−1, ℓ−1)`, ℓ = K − S, E = 3S − 2K.** Check: ℓ is the number of runs and E = S − 2ℓ, so these are weak compositions. Enumeration agreed for all ℓ ≤ 6, S < 25. All-B (E = 0) and one-token (ℓ = 1) words are unique. Status: **Checked**.

**P9 (l.30) Common scale λ on all endpoints; c'_i = λc_i, p'_i = λp_i.** Check: z/y = (−r_z − 1)/r_y and the contraction ratio (3/4)^v are fixed by the record, so all endpoint ratios agree. Then c = Dz − Ny with N, D fixed, and p = c/(N − D). The corresponding words need not be equal (only S, K are). Status: **Checked**.

**P10 (l.32–34) h, k prime to six; k | gcd c_i; h | gcd c'_i; 1/3 < λ < 3.** Check: k c' = h c with gcd(h,k) = 1, and c, c' are prime to six. λ = p'/p with p, p' ∈ (1/3,1]. Status: **Checked**.

**P11 (l.36) λ ≠ 1 implies h,k ≥ 5; content one implies injective; a unique word forces λ = 1; scales are j/g.** Check: if k = 1 then λ = h < 3 with h prime to six, so h = 1; symmetrically for h. If a corresponding word is equal in both windows, its carry is equal and nonzero, so λ = 1. And λ = (hg/k)/g with hg/k prime to six and g/3 < j < 3g. Status: **Checked**.

**P12 (l.40) Consecutive copies scale by λ^j.** The last peak clock fixes the last contraction, so the record fixes the ratio of successive initial valleys; apply P9 between successive copies. Status: **Checked**.

**P13 (l.42) λ ≠ 1 for a nonperiodic orbit or distinct starting states in a primitive cycle.** Check: λ = 1 means copy 1 starts at the same normalized state as copy 0, i.e. a repeated state. This contradicts the hypothesis only if "nonperiodic" means "never repeats a state" (not eventually periodic). Under the weaker reading "not purely periodic", an eventually periodic orbit whose copies lie in its periodic part would have λ = 1. Repair: read the hypothesis as "no repeated state". The repository's Lean module `CriticalScarcity.lean` (docstring line 49) uses exactly this convention. In the positive single-even setting such an orbit would itself contain a nontrivial cycle, so this is a matter of definition, not of substance. Status: **Checked with repair**.

**P14 (l.44–48) `k^(L−1) | g_0`, `h^(L−1) | g_(L−1)`, `min ≥ 5^(L−1)`.** Check: k^(L−1) c^(L−1)_i = h^(L−1) c^(0)_i with coprime h, k. The contents are positive multiples of k^(L−1) ≥ 5^(L−1) and h^(L−1) ≥ 5^(L−1). Status: **Checked**.

**P15 (l.50) `1/3 < λ^(L−1) < 3`; a primitive cycle with two consecutive copies pays a divisor ≥ 5 in each copy; a copy of content one or a unique motif cannot repeat at distinct states.** Check: apply P10 to copies 0 and L−1, then P11 with L = 2. The proviso "at distinct states" (line 42) is needed and holds automatically for records of fewer than b circuits. Context: the manuscript's later theorem (lines 2249–2264, formalized as `no_three_consecutive_copies` in `SparseCarry.lean`, which I read but did not audit) excludes three consecutive copies at distinct states outright. So for L ≥ 3 the hypotheses of P14 can never be met, and only L = 2 has content; the manuscript says this at lines 2266–2268. This does not affect correctness. Status: **Checked**.

**P16 (l.52) Minimal cyclic period b; no eventually periodic record for an eventually single-even divergent orbit.** Check: a period d | b, d < b, gives b/d consecutive copies with a constant scale λ and λ^(b/d) = 1 on return, so λ = 1 and the valley after d circuits equals the first, contradicting primitivity. For the divergent case, y = p r_y ≤ r_y, so finitely many coordinate values give finitely many valley values; a repeated valley makes the orbit eventually periodic, hence bounded. Both use the standing single-even and flanking hypotheses (in a single-even cycle every stretch is fully flanked). Status: **Checked**.

**P17 (l.56–61) Explicit collision.** Recomputed from the seeds by direct iteration: labels (2,1,3,2,1,2) and (3,1,2,3,1,3), all even runs of length one; carries 61 and 67, N = 243, D = 128, shifts 61/115 and 67/115; valleys 9209841 and 10115727; peaks 17484308 and 19204076; r_y = 17362815 and r_z = −32962221 for both; scale 67/61 on valleys and peaks. The central words are flanked by A on both sides, and those A runs by expanding runs. Status: **Checked**.

**P18 (l.65) Million-seed scan.** Reran `node experiments/projective_orbit_collisions.js 1000000`: output identical to the saved JSON (21,789,169 runs, 116,775 visits, 233,550 valuation assertions, 3,152 classes, orbit-collision seeds 0, one global collision pair). I verified the global pair: peaks 52460 (C_3C_2) and 57620 (C_2C_3) both give r_z = −98901, scale 67/61 again. My own Python scan covers seeds up to 2·10^5 only. Status: **Checked** (as a finite observation, which the note says it is).

**P19 (l.67) Paired-edge scan.** Same rerun: 14,475 paired visits, 530 classes, 0 distinct-value paired collisions. My scan to 2·10^5 found 2,128 visits, 99 classes and 0 collisions. The note correctly says that the content inequality was not exercised on actual repeated windows. Status: **Checked**.

**P20 (l.69) Lagarias reference.** Lagarias, "The set of rational cycles for the 3x+1 problem", Acta Arith. 56 (1990) 33–53. This matches my recollection, which was not checked against the source. Status: **Conditional** (quotation from memory).

(l.71, plans: no claim. The statement "a purely local paired-coordinate injection is insufficient" is supported by P17.)

### Comparison with the manuscript (lines 1947–2022) and Lean

- Clocks (1949–1969): identical hypotheses and table. The manuscript gives the same one-line justifications. It does not separate the one-sided conditions (note l.20) or mention the alternative N/D ratio.
- Theorem "Paired-window carry content" (1971–2005): same content as note Sections 2–3. The manuscript omits the binomial word count, the j/g description of scales, and `1/3 < λ^(L−1) < 3`. It uses the same phrase "nonperiodic orbit", so the repair of P13 applies there too. Its proof says "Distinct initial states imply λ ≠ 1", which is the correct hypothesis.
- Minimal period (2007–2010): identical. The note's divergent-orbit statement (l.52) is not in the manuscript.
- Explicit collision and finite search (2011–2022): identical numbers. The manuscript omits the paired-edge counts (14,475 / 530) and adds, beyond the note, a family showing unbounded carry content (2023–2029), which belongs to `Consecutive-pair-determinant.md` and was not audited here.
- Lean (`SparseCarry.lean`, read): `Circuit.scale` proves the one-stretch core. Two fully flanked circuits with equal (r_y, r_z) have equal S, run count and v, and their valley, peak and next valley are proportional to the carries. It is slightly stronger in hypotheses than the note: it does not need 3 | y, recovering N/D from the coordinate ratio as in the note's "alternatively". The multi-stretch common scale appears only inside `no_three_consecutive_copies`. The clocks table, h,k ≥ 5, the content divisibilities, `k^(L−1) | g_0` and the minimal-period corollary are **not** formalized; the module docstring says so (lines 69–72). The Lean `valleyCoord`/`peakCoord` examples confirm the collision numbers.

---

## Dependencies and consumers

**Heterogeneous-motif-position-bounds.md uses:** `Repeated-expansion-blocks.md` (read in full: the constant-label constants and the comparison values 286, 415; not audited), `Sparse-expansion-defects.md` (read in full; its determinant-gap/transcendence implication, the cluster product, `y_min ≥ 15`; I re-derived the bracket logic and recomputed its arithmetic, but did not audit the note as a whole), `Ranked-valleys.md` (b ≥ 165 and the original brackets; not read, not audited), and the external results named above.

**Projective-window-rigidity.md uses:** `Variable-shift-packing.md` (only the B/C3 example at line 60 was read and checked); otherwise self-contained.

**Consumers** (text search of `research/*.md`, excluding `INVENTORY.md`, which I did not read before writing my audit): `Heterogeneous-motif-position-bounds.md` is cited by `Reduced-shift-anchors.md`, `Backlog.md`, `STATUS.md`, `FORMALIZATION.md` (marked "not independently audited"). `Projective-window-rigidity.md` is cited by `Consecutive-pair-determinant.md`, `Ternary-carry-trees.md`, `Backlog.md`, `STATUS.md`, `FORMALIZATION.md`. The manuscript carries both (lines 1216–1246 and 1947–2022).

## Comparison with the triage

I read the triage entries only after the sections above were written: `notes-uncited-4.md` (lines 584–593) for the heterogeneous note and `notes-uncited-6.md` (lines 112–126) for the projective note.

*Heterogeneous-motif-position-bounds.md.*

- Agreements: the same main claims and the same identification with manuscript lines 1216–1246. No Lean formalization (I also found none beyond the supporting carry definitions in `SparseCarry.lean`). The same constants and margins (317/300 margin 2.5·10^-5; coefficients 0.4367 and 1.5034). The rerun of `motif_position_bound.js` reproduces the table and the counts. The triage class (Conditional on the determinant-gap implication, i.e. the 2^71 verification and Rhin's bound) agrees with my verdict for the table.
- Additions beyond the triage: I checked what the triage left open, namely the grid-path reduction, padding, monotonicity in b and the DP (by an independent exact DP plus brute force). I reproduced the table with independent code, including both boundary tests, and recomputed the bracket and tail arithmetic with interval bounds (first-bracket margin 1.0010). I also supplied the omitted "c odd" step for positivity of the least residue.
- Minor difference: the triage attributes `y_min ≥ 15` to `Repeated-expansion-blocks.md`. That note itself refers back to `Sparse-expansion-defects.md` ("by the previously proved exact cluster product and y_i ≥ 15"), and neither note proves it locally. I treat it as an imported hypothesis that in the final application follows from the 2^71 verification.

*Projective-window-rigidity.md.*

- Agreements: the same claims, no external inputs, the same manuscript correspondence (lines 1947–2022), and the same re-derived example numbers. No red flags of substance.
- Disagreement on Lean: the triage says there is no Lean statement about r_y, r_z or the scale λ. In the current tree, `lean/ColoredCarry/SparseCarry.lean` defines `valleyCoord` and `peakCoord`, proves `Circuit.scale` (the one-stretch common scale, with equal S, run count and v), checks the C_3C_2 / C_2C_3 example, and proves the related three-copies theorem `no_three_consecutive_copies`. The content theorem (h,k ≥ 5, divisibilities, 5^(L−1)) and the clock table are still not formalized. The module may postdate the triage.
- Additions beyond the triage: the triage did not check the divergent-orbit sentence (l. 52); I checked it (y = p r_y ≤ r_y). The triage did not rerun the search; I reran it (identical output) and ran an independent scan to 2·10^5. I found one wording repair the triage did not raise: "nonperiodic orbit" must mean "no repeated state" (P13), and the same phrase appears in the manuscript theorem.

## Scripts and checkers

Scripts (in `research/audit/scripts/notes-audit-4/`):

- `motif_clock_check.py`: single-run shifts p_a ∈ (1/3,1]; the (q,h) constants from η < 8/5; 0 < c ≤ L, 3c > L, gcd(c,6) = 1 on 1080 words; 2,800 least-residue repeated heterogeneous blocks iterated with the actual map (50,400 runs) checking the identity, divisibility, clocks and (q,h) bounds exactly; 200 exploratory t = 2 probes of (15/7,16/7). All passed.
- `kpos_check.py`: independent exact-integer DP for K_pos, compared against brute-force allocation enumeration (100 grids); monotonicity spot checks; all 36 table entries confirmed at both boundary values; margins; informational thresholds with the true μ, ν. All passed (about 27 s).
- `brackets_check.py`: 80-digit interval verification of both determinant brackets, S0, S1, the 80 log3 step, the 3^70 cap, the tail at 10^21, the upper bases, the coefficient comparisons, log8 > 2 and log2 > 2/3. All passed.
- `projective_check.py`: output residue 2 mod 3 and expanding-start parity; c, m, q prime to six and p ∈ (1/3,1]; weak-composition count; the explicit collision from the seeds; the −98901 peak collision; an independent scan of seeds 1..2·10^5 asserting the exact clocks at 18,125 interfaces and the scale/content statements at any paired collision (none occurred). All passed.

Repository checkers run (read-only, output to the scratch directory):

- `node experiments/motif_position_bound.js`: completed in 8.7 s; JSON identical to `experiments/motif_position_bound_results.json`.
- `node experiments/projective_orbit_collisions.js 1000000`: completed in 3.5 s; JSON identical to `experiments/projective_orbit_collisions_results.json`.
