# Proof audit 6: `Drop-phase-lock.md` and `Pade-height-cap.md`

STATUS: complete

## Summary

**Coverage.** `research/Drop-phase-lock.md`, all 331 lines (43 entries DPL1–DPL43), and
`research/Pade-height-cap.md`, all 114 lines (23 entries PHC1–PHC23). Both repository checkers
(`experiments/drop_phase_lock.py`, `experiments/pade_height_cap.py`) were read and re-run
(both pass). Every constant of both notes was recomputed by my own scripts with exact
rationals or interval arithmetic. To judge imported steps I read, without auditing,
`Drop-spine-crt.md` §§1–4, `Drop-middle-interval.md` §§1–3, `Finite-band.md`, the first part
of `Cycle-spread.md` and the definition in `Dual-sum.md` l. 53.

**Headline results and verdicts.**
- `Drop-phase-lock.md`, prediction (1) `y = 2 floor(lambda u/2) + 3` at every cut of a whole
  line, and `y = floor(lambda u) + 3` at nonterminal cuts of a wholly standard line: **the proof
  stands** for words with the stated slope conditions (every bound recomputed, most of them over
  all placements rather than only the extremal ones). Its application to a hypothetical
  cycle is **Conditional**, beyond the note's own stated tree hypothesis, on facts imported from
  unaudited notes: `m > 4096` and `delta < 11/m` (`Drop-spine-crt.md` §2; I re-derived the
  latter from the tree facts and recomputed the former), and `zB < K` on a line
  (`Drop-middle-interval.md` (3)); these are used to get `z > .99` and `lambda_j > 1`.
- `Drop-phase-lock.md`, closure tests (5) and (6) "necessary and sufficient": **stand**
  (Checked with one repair in the sufficiency proof: why `w` follows the bits of `R_j`).
- `Drop-phase-lock.md`, reversal clock (every four or five pairs, one pair of uncertainty) and
  the lockstep identity: **stand** (Checked with a repair for boundary phases).
- `Drop-phase-lock.md`, second crossing (`2,2,1`; thresholds `1.1202`, `1.1213`; return gaps
  26, 148, 122 and 26, 174, 148): **stands** (Checked).
- `Pade-height-cap.md` §1, `lambda > n^(-8.35)` for `n > 2^4096`, `0 <= s < n log_3 2`: **the proof
  stands**, Conditional only on the quoted explicit Chebyshev bound `psi(d) <= 1.007 d` for
  `d >= 20000` (Broadbent–Kadiri–Lumley–Ng–Wilk, "Corollary 15.1, (A.30)", not verifiable here),
  which is needed only when `ln n > 9053.8`. For `4096 ln 2 < ln n <= 9053.8` the proof is
  complete and Checked.
- `Pade-height-cap.md` §2, both range ratios exceed `3.372` for a primitive positive cycle with
  `n > 2^4096`, and the word consequence: **the proof stands** (Conditional as §1).
- `Pade-height-cap.md` §3 rows 2–3 (`3.697`, `3.724`): Conditional on two preprints that I
  cannot see; the note says so. Row 3 would correspond to an irrationality exponent of about
  `5.054` for `log_2 3`, below the published value I recall (`5.125`, Wu–Wang); my
  recollection is unchecked, but this is a reason for extra caution about that source.
  The all-length combination with `Finite-band.md` is Conditional on that note and its
  verification premise.

**Status counts.** `Drop-phase-lock.md`: Checked 33, Checked with repair 3, Conditional 6,
Not checked 1, Gap 0, False 0. `Pade-height-cap.md`: Checked 16, Conditional 6, Not checked 1,
Gap 0, False 0.

**Gaps / False / repairs (one line each).** No Gap. No False.
- DPL23 (l. 150–152): the `7 mod 9` endpoint residue is justified only for `H` after a child;
  in row 2 and in `OA^(b-1)SAH`, `H` follows `A`, whose output is `4 mod 9`, also `1 mod 3`.
- DPL25 (l. 162–163): "odd by the first odd bit of `R_j`" needs the step: integrality of
  `R_j(w) = F_j` puts `w` in the unique class mod `2^k` that follows the bits of `R_j`.
- DPL33 (l. 240–246): the clock argument must exclude phases exactly at `rho` or `2rho`; this
  holds since `lambda = G_4^2` or `G_4^4` would mean a block of 2 or 4 nodes, while six are
  required below the cut.

**Thinnest margins.**
- `Drop-phase-lock.md`: `e > 2.008` at pair starts (true minimum `2.00801376`, margin
  `1.4e-5`); `2,2,1` thresholds (`2.00003981 > 2`, `1.99993225 < 2`, margins `4.0e-5`,
  `6.8e-5`); `d < 2.994` (`2.99366609`, margin `3.3e-4`); table bound `2.474`
  (`2.47368126`, `3.2e-4`). All decided in exact rational arithmetic.
- `Pade-height-cap.md`: `sup |P|/x^34 = 3.36755e-24` against `3.4e-24` (relative `1.0%`,
  rigorous enclosure below `3.39990e-24`); `psi(d)/d <= 1.0064876` on `[6200, 20000)` against
  `1.007` (`5.1e-4`); per-`r` exponent `-16.77927` against `-16.77` (`0.0093`); final exponent
  `8.344817` against `8.35` (`0.0052`); packing at `Y = 4096`: `4093.18 < 4096`, i.e. the
  headline `3.372` against a largest passing value `3.37227` (margin `2.7e-4`); row 2
  `4095.48 < 4096` (largest passing `H = 3.697098`, margin `1e-4`).

**What the conclusions depend on.** `Drop-phase-lock.md`: its stated hypothesis (whole-line
tree theorem, `Drop-overlap-avoidance.md`, not read) and the imported facts of
`Drop-spine-crt.md` §2 and `Drop-middle-interval.md` (3) (read, not audited).
`Pade-height-cap.md`: the explicit Chebyshev bound for `d >= 20000`; for the §3 table rows the
two preprints; for the all-length statement `Finite-band.md` and the verification of
starts below `2^71` that it assumes.

**Not checked.** The tree theorem and the notes named above; `Drop-phase-lookahead.md`
(DPL37); the preprints of PHC21 and the exact form/numbering of the cited Chebyshev corollary;
the literature comparison (from memory only). No Lean exists for these notes (none run).
Consumers of the notes were identified but not audited.

## 1. `research/Drop-phase-lock.md` (331 lines)

Read in full, every line. Conventions below: shortened map, bit 1 is `x -> (3x+1)/2`, bit 0 is
`x -> x/2`; affine data of a word are written `x -> slope*x + intercept`. All exact
computations use `fractions.Fraction`; scripts are listed at the end.

The note is stated under a hypothesis: the whole-line case of the tree theorem
(`Drop-overlap-avoidance.md`, via `Drop-spine-crt.md` §1) for a least nontrivial positive
integer cycle. That hypothesis is an assumption of every result, not a dependency to be
discharged. In addition the proof **imports** facts proved in other unaudited notes: from
`Drop-spine-crt.md` §2 (`m > 4096`, `delta < 11/m`, `b <= 4`) and from
`Drop-middle-interval.md` §2 (bound (3), `zB < K` on a line), and the tree facts behind them
(every block gains at least one, every proper child gains strictly, `2y < T^2(u)` for a
block from `u` to `y`, a complex child starts above `9/4` times its parent's start). I read
`Drop-spine-crt.md` §§1–2 and `Drop-middle-interval.md` §§1–2 in full to judge these steps,
re-derived the two estimates used here from the tree facts (below), but did not audit those
notes and did not read `Drop-overlap-avoidance.md`. Entries that use the imported facts are
marked Conditional on them.

**DPL1 (l. 6–19, introduction).** Formula (1) `y = 2 floor(lambda u/2) + 3` for any allowed
order in an integer cycle; `y = floor(lambda u) + 3` at nonterminal cuts of a wholly standard
line; a reversal every four or five pairs with at most one pair of timing uncertainty; "no
proof that a loss must occur in every line".
- kind: summary of §§2–6.
- check: each statement matches the body (DPL22, DPL33). The last sentence is an accurate
  disclaimer; nothing in the note excludes a cycle.
- status: **Conditional** (as the body: on the imported facts of DPL6–DPL10).

**DPL2 (l. 21–37, hypotheses and flank table).** Halving cap four, the two avoidance
conditions, one complex child per nonterminal node; `O=11, A=110, S=1, H=1000, Z=SH`; flanks
`L = OA^p, R = A^(b-p) Z` (S last), `L = OA^p, R = A^(b-p-1) S A H` (S before the last simple
child), `L = OA^b S, R = H` (S immediately before the final complex child); terminal words
`OA^b Z`, `OA^(b-1) S A H`.
- kind: definitions, taken from the tree theorem.
- check: with the tree theorem's description (one `S` in last or next-to-last place among the
  children, `Drop-spine-crt.md` l. 30–32) the three rows are exactly the possible positions of
  `S` relative to the unique complex child and the last simple child; the terminal words are
  rows 1 and 2 with no child. Consistent with the regrouped table of `Drop-spine-crt.md` §3
  (which attaches the child's `O`/`H` to the parent's pieces). Affine maps recomputed:
  `O: (9x+5)/4`, `A: (9x+5)/8`, `Z: (9x+5)/32`, `H: (3x+1)/16`.
- status: **Checked** (as definitions; the structure itself is the stated hypothesis).

**DPL3 (l. 38–39).** `s = 2q`, `N = 3q + n`, `delta = n - qg`, `z = 2^(-delta)`.
- check: a node with `b` simple children has `4 + 2b` ones and `7 + 3b` bits, so `s = 4n + 2l`,
  `q = 2n + l`, `N = 7n + 3l = 3q + n`; `N - s log_2 3 = n - q(2 log_2 3 - 3) = n - qg`.
- status: **Checked**.

**DPL4 (l. 41–49).** Recurrences `u_{j+1} = l_j u_j + c_j`, `y_j = r_j y_{j+1} + f_j`,
`P_{j+1} = P_j l_j r_j`, `lambda_j = z/P_j`; `V_{j+1} = l_j (V_j - P_j f_j)`,
`V_j - z u_j = P_j d_j`.
- check: the root block is the whole cycle word read from `m`, slope `z`, so the unread word at
  depth `j` has slope `z/P_j`. Both identities re-derived by substitution.
- status: **Checked**.

**DPL5 (l. 53–55, eq. (2)).** `d_j = r_j d_{j+1} + r_j lambda_{j+1} c_j + f_j`.
- check: substitute `y_{j+1} = d_{j+1} + lambda_{j+1}(l_j u_j + c_j)` into `y_j = r_j y_{j+1} + f_j`
  and use `r_j l_j lambda_{j+1} = lambda_j`.
- status: **Checked**.

**DPL6 (l. 62–63).** `m > 4096`, `delta < 11/m`, hence `z > .99`.
- kind: imported from `Drop-spine-crt.md` §2.
- check: `m > 4096`: I verified (script `drop4096.py`) that every odd `3 <= x <= 4095` reaches
  a value below `x`; a nontrivial cycle has odd minimum `> 1`. `delta < 11/m`: re-derived from
  the tree facts (each level owns at most `4 + 2b <= 12` odd inputs, all at least its start;
  starts grow by `>= 9/4` per depth): `delta < (12/(3m ln 2)) sum (4/9)^i = 10.39/m`.
  `z > 2^(-11/4096) = 0.998140`.
- status: **Conditional** on the tree facts (`Drop-overlap-avoidance.md`, not read) as used
  in `Drop-spine-crt.md` §2 (read, not audited).

**DPL7 (l. 63–67).** Every block gains at least one and its corrections multiply to at most
`1/z`, so `lambda_j >= z`; the upper gain `(9u+5)/(8u)` contains the opening correction, so
`lambda_j < 9/8`.
- check: `y_j/u_j = lambda_j * prod(1 + 1/(3x))` over the odd inputs of the block; the product
  is at most the product over the whole cycle, `1/z`, and at least the opening factor
  `1 + 5/(9u)`; with `u <= y < (9u+5)/8` both bounds follow.
- status: **Conditional** on the tree facts `u <= y` and `2y < T^2(u)`.

**DPL8 (l. 67–68).** `0 < d_j < (9/8)(5 - 4(8/9)^5)/.99 < 4`.
- kind: imported from `Drop-middle-interval.md` (3).
- check: `d_j = lambda_j B` with `B` the normalized offset of the block; for a line
  `zB < K_0 W < K = 5 - 4(8/9)^5 = 2.780284`. I re-read the proof of (3) and recomputed its
  constant: the largest offset among `O A^p S A^(b-p) H`, `0 <= p <= b <= 4`, is that of
  `OA^4SH`, `1.5446023 = K_0` (`middle_offsets.py`). `(9/8)K/.99 = 3.159414 < 4`.
- status: **Conditional** on `Drop-middle-interval.md` (3) (read, proof looked sound given the
  tree facts, not audited) and on the tree facts it uses.

**DPL9 (l. 70–72).** A proper block starts with `111`, so `u_j = 7 mod 8`; `y_j = 3, 7, 5 mod 8`
according as the parent's right flank begins `110, 111, 100`.
- check: `O` is followed by `A`, a complex child (begins `11`) or `S`; in all cases the block
  begins `111`. Right flanks begin with `A` or `Z` (`110`), with `SAH` (`111`, row 2 with
  `b - p = 1`) or with `H` (`100`). Residue classes recomputed by brute force: 7, 3, 7, 5.
- status: **Checked**.

**DPL10 (l. 73–75).** `y_j - u_j >= 4`, so `d_j < 4` forces `lambda_j > 1` at every proper cut.
- check: strict gain of a proper child gives `y_j > u_j`; the residues give
  `y_j - u_j = 4, 6, 0 mod 8`, hence `>= 4`; then `lambda_j u_j > y_j - 4 >= u_j`.
- status: **Conditional** (strict gain of children is a tree fact; uses DPL8).

**DPL11 (l. 77–82).** `G_b = v^(b+2)/2`; a block with `i` complex nodes and `q_i` tokens has
slope `v^(q_i)/2^i`; `q_i = ceil(i/g)` (`1 <= i < n`), `q_n = q = floor(n/g)`.
- check: a node's bare slope is `(9/4)(3/2)(3/16) v^b = v^(b+2)/2` (also checked by direct
  composition for every order, `phase_check.py`). With `1 < lambda < v` the exponent gives
  `i/g < q_i < i/g + 1`; at the root `q = (n - delta)/g` with `0 < delta < g`.
- status: **Checked** (given DPL7, DPL10).

**DPL12 (l. 83–84).** `Q_j = q - q_{n-j} = floor((j - delta)/g)`.
- check: `q - ceil((n-j)/g) = floor(q - (n-j)/g) = floor((j - delta)/g)`.
- status: **Checked**.

**DPL13 (l. 85).** Every simple count is 3 or 4 since `G_2 v < .99` and `b <= 4`.
- check: `lambda_j = G_b lambda_{j+1}` with `lambda_{j+1} < v` (or `lambda_j = G_b` at the
  terminal); `b <= 2` would give `lambda_j < G_2 v = 0.9010 < .99 < z`. `b <= 4` is quoted from
  `Drop-spine-crt.md` §2; it also follows from DPL10 alone: `G_b < lambda_j < v` forces
  `v^(b+1) < 2`, `b <= 4`.
- status: **Checked** (given DPL7, DPL10; the alternative derivation removes the reference).

**DPL14 (l. 86–87).** The root is not terminal.
- check: `n = 1` needs `0 < 1 - qg < 11/4096`; the best integer is `q = 5`, `1 - 5g = 0.1504`.
- status: **Checked**.

**DPL15 (l. 88).** Terminal slope in `(1, v)`, so terminal count 4.
- check: `G_3 = 0.9010 < 1 < G_4 = 1.01364 < v`.
- status: **Checked**.

**DPL16 (l. 89–98, eq. (3)).** `phi_{j+1} = {phi_j - eta}`, `b_{j+1} = 3 <=> phi_j < eta`,
`eta = 6 - 1/g = 0.1150508`; the threshold is never attained; the law holds for any stretch
with the strict slope bounds.
- check: `log_v G_b = b + 2 - 1/g`, so `phi_{j+1} = phi_j - eta + [b = 3]`; both `phi_j` and
  `phi_{j+1}` in `(0,1)` force the stated choice. Valid for cuts `1 <= j <= n-2` (both cuts
  proper), which is what "proper nonterminal cuts" means.
- status: **Checked**.

**DPL17 (l. 102–106).** Lower bound `d_j > 1`: deleting the complex child lowers the intercept,
and every bare word with `b = 3, 4` (all orders, both terminal orders) has intercept `> 1`.
- check: with child `x -> l_c x + d_c`, the change is `r c_L (l_c - 1) + r d_c > 0`. Bare
  intercepts recomputed exactly: minimum `1.2059` (`b = 3`), `1.5188` (`b = 4`).
- status: **Checked** (the child slope `> 1` is DPL10).

**DPL18 (l. 108–113).** Moving each `S` to the place just before `H` raises the intercept;
passing `S` across `x -> lambda x + d` raises it by `(1 + d - lambda)/2`.
- check: `I` then `S` gives intercept `(3d+1)/2`, `S` then `I` gives `lambda/2 + d`;
  difference `(1 + d - lambda)/2`, positive for `A` (`1/2`) and for a complex child
  (`d > 1`, `lambda < 9/8`); outer layers scale the change by positive factors. As an
  independent check, the exact maximum over **all** order combinations in the five-level
  certificate (level-wise optimisation, exact rationals) is `2.993666`, equal to the
  standard-order maximum.
- status: **Checked**.

**DPL19 (l. 115–126, eq. (4)).** `X = u + 5`, `Y = y + 5`, `e = d - 5(lambda - 1)`;
`e = 15/4 - (20/9) lambda + t_(b-p) e_child`, `t_k = (9/32) v^k`, `lambda_child = lambda/G_b`;
shifted intercepts in `(0,5)`; `p = b` minimizes, `p = 0` maximizes.
- check: in shifted coordinates `A` is `X -> vX`, `O` is `X -> (9/4)X - 5`, `Z` is
  `X -> (9/32)X + 15/4`; composing gives (4). Verified also by direct composition of the actual
  words with several rational children (`phase_check.py`). Induction: for slopes in `[.99, v]`,
  `e >= 15/4 - 5/2 = 1.25 > 0` and `e <= 15/4 - (20/9)(.99) + 5 t_4 = 3.80 < 5`.
- status: **Checked**.

**DPL20 (l. 128–135).** Six count words of length five have a nonempty slope interval inside
`[.99, v]`; with tails 0 and 5 and the extremal orders, `2.01 < d < 2.994`.
- check: recomputed independently over **all** `prod (b_i + 1)` standard placements (not only
  the two extremes) and both tail values at both slope endpoints: the six words are the five
  with a single 3 and `(4,4,4,4,4)`; `d` in `[2.01340580, 2.99366609]`. Margins `0.0034` and
  `0.00033`. Affinity in the outer slope: `e` is affine in `lambda` since every inner slope is
  `lambda/F_i`.
- status: **Checked**.

**DPL21 (l. 135–138).** With two to five nodes all counts are 4 (`G_4^5/v < .99`, `G_4^5 < v`)
and `2 < d < 3`; a single terminal node has `1 < d < 2`.
- check: inequalities verified exactly. Over all standard placements and both terminal
  orders: `k = 2`: `[2.01207, 2.27871]`; `k = 3`: `[2.17029, 2.60772]`; `k = 4`:
  `[2.23455, 2.76384]`; `k = 5`: `[2.27265, 2.84218]`. Terminal intercepts `1.56568`
  (`OA^4Z`), `1.51880` (`OA^3SAH`).
- status: **Checked**.

**DPL22 (l. 138–142).** Conclusion (1) by oddness; sharper `y = floor(lambda u) + 3` for a
wholly standard line at nonterminal cuts; the bounds apply to rational words with these
slopes.
- check: `y` is odd (it begins a right flank, or is `m`), and `1 < d < 3` gives
  `lambda u in (y-3, y-1)`, `floor(lambda u/2) = (y-3)/2`. With `2 < d < 3`,
  `floor(lambda u) = y - 3`. The root is covered: it has at least six nodes (all-four counts
  would give slope `> 1`), and its slope `z` lies in `[.99, 1)`.
- status: the bounds for words with the stated slope conditions are **Checked**; the
  application to an integer cycle is **Conditional** through DPL6–DPL10.

**DPL23 (l. 146–152).** `F_j` from (1) are odd; a block endpoint is `1 mod 9` if `S` is last,
`7 mod 9` otherwise ("`H` applied to a child endpoint `1 mod 3`").
- check: `Z` gives `5/32 = 1 mod 9`; `H` of an input `= 1 mod 3` gives `4/16 = 7 mod 9`.
  Omitted case: in row 2 and in the terminal word `OA^(b-1)SAH`, `H` follows `A`, not a child;
  `A` outputs `5/8 = 4 mod 9`, which is `1 mod 3`, so the conclusion stands. (Recomputed by
  brute force over inputs.)
- status: **Checked with repair** (add "or the output of `A`, which is `4 mod 9`").

**DPL24 (l. 154–158, test (5)).** Necessity of `F_0 = m`, `F_j = h_j mod 9`, terminal
exactness and `2^k F_j - C = 3^a h_{j+1} mod 3^(a+2)`.
- check: in a cycle `F_j = y_j` by (1), `2^k y_j - C = 3^a y_{j+1}` and `y_{j+1} = h_{j+1} mod 9`.
- status: **Checked** (as a consequence of (1); Conditional for actual cycles as DPL22).

**DPL25 (l. 160–171).** Sufficiency: `w = R_j^{-1}(F_j)` is an odd integer, `w = F_{j+1} mod 18`,
`|w - F_{j+1}| < 2/r_j + 2 <= 2/(3/16) + 2 < 18`, so every right equality holds and the word
closes.
- check: (5) makes `w` an integer `= h_{j+1} mod 9`. Oddness: the note says "by the first odd
  bit of `R_j`"; the missing reason is that `R_j(w) = F_j` integral means
  `3^a w + C = 0 mod 2^k`, a single class mod `2^k`, which is exactly the class of inputs that
  follow the bits of `R_j`; so `w` follows `R_j` and is odd. The comparison: with the formal
  unread maps `U_j`, `U_j(u_j) = R_j(U_{j+1}(u_{j+1}))`, `|U_j(u_j) - F_j| < 2` (formal
  intercept in `(1,3)` by §3 applied to the proposed slopes, predicted intercept in `(1,3]`),
  so `|w - U_{j+1}(u_{j+1})| < 2/r_j`. Minimum right-flank slope `3/16` (`H`); `12.67 < 18`.
  Downward induction from the terminal gives `U_0(m) = F_0 = m`; bit validity of every right
  flank follows by the same class argument.
- status: **Checked with repair** (the class argument for the bits of `R_j`).

**DPL26 (l. 172–173).** The test concerns the specified word only. Accurate. **Checked**.

**DPL27 (l. 175–188, test (6)).** `X' = 9^p(9u+25)/2^(3p+2)`, `Y' = 8^(r+1)(4y+5)/9^(r+1)`,
`v_2(X) = 2`, `v_3(Y) = 1`, `p = (v_2(9u+25) - 4)/3`, `r = (v_3(4F+5) - 3)/2`,
`2 v_2(9u+25) + 3 v_3(4F+5) = 6b + 17`.
- check: re-derived from the shifted maps; `u' = 7 mod 8` gives `v_2(u'+5) = 2`; `y' = 1 mod 9`
  gives `v_3(y'+5) = 1`; `2(3p+4) + 3(2r+3) = 6b + 17`. The `v_2` condition is implied by the
  forward checks, so the content is the ternary condition.
- status: **Checked**.

**DPL28 (l. 189–195).** (6) with forward checks, root equality and an integral terminal output
`1 mod 9` replaces (5); `w` integral with `v_3(w+5) = 1`; the next `F'` is `1 mod 9`;
`w - F' = 0` or `-3 mod 9`.
- check: `v_3(4F+5) = 2r+3` gives `9^(r+1) | 4F+5` and `v_3(Y') = 1`, so `w = 1` or `7 mod 9`;
  `27 | 4F'+5` forces `F' = 19 mod 27` (checked by enumeration: only residue 1 mod 9).
- status: **Checked**.

**DPL29 (l. 197–209).** `d = D + t_r d'`; for `b = 3, 4`, `0 <= p <= b` and both endpoints of
`[.99, v] ∩ G_b[.99, v]`, `0 < (2-D)/t_r < (3-D)/t_r < 6`; hence `0 < w - lambda'u' < 6`,
`-3 < w - F' < 5`, so `w = F'`.
- check: the decomposition re-derived from (4) and verified by direct composition; the
  certificate recomputed exactly (all ten cases at both endpoints pass). With
  `F - lambda u in (2, 3]`, `w - lambda'u' = (F - lambda u - D)/t_r in (0, 6)`; with
  `F' - lambda'u' in (1, 3]` (in fact `(2,3]`, or the terminal `(1,2)`), `w - F' in (-3, 5)`;
  the only multiple of 9 shifted by `0` or `-3` in that open range is `0`. Parity of `F'` is not
  needed and not used.
- status: **Checked**.

**DPL30 (l. 213–220).** Paired standard placements; `rho = 2 eta`, `1/5 < rho < 1/4` by
`G_4^8 < v < G_4^9`; the phase advances by `-rho` per pair; the sign of `d - 5/2` decides the
nearer integer.
- check: `rho = 0.2301016`; `G_4^8 < v < G_4^9` exact; it even gives `rho > 2/9`.
- status: **Checked**.

**DPL31 (l. 222–228, table).** `0 < phi < rho`: `d < 2.474`; `2rho < phi < 1`: `d > 2.517`;
`rho < phi < 3rho/2` with first pair `(1,2)`: `d > 2.511`, with `(2,1)`: `d < 2.488`.
- check: independent exact computation over all count words in the slope range (inner slopes
  in `[1, v]`), **all** eight sequences of three pairs, tails 0 and 5, both endpoints:
  `2.47368126`, `2.51785134`, `2.51188059`, `2.48757992`. Margins `3.2e-4`, `8.5e-4`, `8.8e-4`,
  `4.2e-4`. For the middle row the range is `[2.44525, 2.59666]`, which indeed straddles
  `5/2`.
- status: **Checked**.

**DPL32 (l. 230–238).** Verification method; the two-level tail multiplier is the same for
`(1,2)` and `(2,1)`; a tie at `5/2` is impossible.
- check: the multiplier is `t_(b1-p1) t_(b2-p2)` with `p1 + p2 = 3`; the second translation
  `15/4 - (20/9)lambda_2 >= 5/4 > 0`. Tie: a word beginning with 1 has intercept
  `c/2^k` with `c` odd (each 1-step keeps `c` odd once the denominator is even), so `c/2^k = 5/2`
  is impossible for `k >= 2`.
- status: **Checked**.

**DPL33 (l. 240–249).** Visits to `(0, rho)` are followed by a jump to `(1-rho, 1)`, separated by
four or five pairs; between jumps one visit to `(rho, 2rho)`; one forced negative-to-positive
crossing and one positive-to-negative crossing that can shift by one pair.
- check: after the wrap the phase is in `(1-rho, 1)`; `(1-rho)/rho = 3.346`, `1/rho = 4.346`, so
  the next visit comes after 4 or 5 pairs; `1 - rho > 2rho` since `rho < 1/3`. Omitted step: the
  phase never sits exactly at `rho` or `2rho` (where the table is silent). Repair: that would
  mean `lambda = G_4^2` or `G_4^4`, i.e. by unique factorization a block with exactly 2 or 4
  nodes, while the clock requires at least six nodes below the cut. The argument also needs
  the paired stretch (with six paired layers ahead) to persist through the whole interval, as
  "complete interval" implies.
- status: **Checked with repair** (boundary phases).

**DPL34 (l. 246–249).** Counts alone cannot remove the ambiguity; at 113 nodes the checker
produces both timings with the same counts; these are offsets, not cycles.
- check: rows 4–5 of the table give opposite signs at the same slope range (same counts);
  the repository checker's `check_examples` ran and printed two different sign strings.
- status: **Checked** (as a computation; correctly labelled as not an integer cycle).

**DPL35 (l. 251–260).** With the preceding layer standard and `p in {1,2}`:
`u = 111 mod 128`, `u = 4 mod 9`, `y = 59 mod 64`, `y = 19 mod 81`; `u = 751 mod 1152`,
`y = 3259 mod 5184`.
- check: `u` begins `O A 11` (current `p >= 1`) and follows `A` (`5/8 = 4 mod 9`); `y` follows
  `AZ` (`85/256 = 19 mod 81`) and begins `110110` (the parent's right flank is `A^r Z` with
  `r >= 1`; if `r = 1`, `AZ` begins `110110` too). Residues and CRT recomputed by brute force.
- status: **Checked**.

**DPL36 (l. 261–274).** `3259 - B = d = lambda (T - 751)`; simultaneous crossing of `3256.5`
and `751 + 2.5/lambda`.
- check: `y - lambda u = d in (2,3)`, `3259 - B in (-1925, 3259]` differs from `d` by a multiple of
  5184, hence equals `d`; `y/lambda = u + d/lambda` with `d/lambda in (1.78, 3)`, so
  `T = 751 + d/lambda`. The warning about arbitrary rational endpoints is correct.
- status: **Checked**.

**DPL37 (l. 276–278).** Lookahead theorem (other note). **Not checked** (not assigned).

**DPL38 (l. 282–285).** `y = 19 mod 72` at proper cuts of a wholly standard line; sign of
`lambda(u+5) - (y+3)` is the sign of `2 - e`.
- check: `y = 1 mod 9` (`Z`), `y = 3 mod 8` (`110`); `lambda X - (Y - 2) = 2 - e`.
- status: **Checked**.

**DPL39 (l. 287–295).** With seven pairs ahead, `2.008 < e < 2.389` at pair starts; at second
layers `1.983 < e < 2.420`; `round(lambda(u+5)) = y + 3 = 22 mod 72`; a positive crossing
needs placements `2,2,1` (initial 1 gives `e > 2.075`, `2,1,2` gives `e > 2.004`).
- check: recomputed over all `2^7` pair sequences (not only extremes), all count words, tails 0
  and 5: pair start `(2.00801376, 2.38872030)`; prefix `(1)`: `(2.07518299, 2.41943566)`;
  prefix `(2)`: `(1.98349599, 2.31357919)`; prefix `(2,1,2)`: `(2.00435317, 2.31357840)`.
  Thinnest margin `1.4e-5` (`2.008`). "At least 17 paired layers" is what the `(2,1,2)`
  prefix needs (3 + 14); 15 suffice for the plain second-layer window.
- status: **Checked**.

**DPL40 (l. 296–300).** For `2,2,1`: `lambda <= 1.1202` rules out the crossing,
`lambda >= 1.1213` forces it.
- check: exact: `min e = 2.00003981` on `[1, 1.1202]`, `max e = 1.99993225` on `[1.1213, v]`.
  Margins `4.0e-5`, `6.8e-5` (exact rationals, so decisive).
- status: **Checked**.

**DPL41 (l. 301–309).** First returns of the second-layer clock to `(1.1202, v)`: 26, 148, 122
layers; to `(1.1213, v)`: 26, 174, 148.
- check: independent rotation computation (`returns_only.py`, 50-digit arithmetic; the
  smallest separation between breakpoints is `1.0e-4`, far above the precision): pieces of the
  phase window `(0.9636977, 1)`: 26 on `(0.96370, 0.99132)`, 148 on `(0.99132, 0.99990)`, 122
  on `(0.99990, 1)`; for `(0.9720307, 1)`: 26, 174, 148. The repository checker reproduces the
  same lists with exact rationals.
- status: **Checked**.

**DPL42 (l. 310–318).** The intersection with `(a G_4^k/v^i, v G_4^k/v^i)` is exactly the return
condition; endpoint equalities impossible.
- check: the window has log-length `< 1`, so at most one `i` puts the rotated slope in it, and
  that `i` is the true number of threes. `1.1202 = 5601/5000` is not of the form `3^a/2^b`;
  equality at the upper endpoint would mean a slope equal to `v`.
- status: **Checked**.

**DPL43 (l. 320–330, scope).** Checker contents; 2,000 open integer paths; equivalence of the
scalar tests with exact closure; no proof that a test must fail.
- check: `orders(4)` gives 10 orders, `10^3 * 2 = 2000` fragments; the checker ran and passed.
  The equivalence claim is DPL25/DPL29.
- status: **Checked**.

**Summary for this note.** No Gap, no False. The analytic and arithmetic content (§§3–6:
intercept bounds, the closure tests (5) and (6), the clock, the shifted crossing) is correct and
every constant was recomputed exactly, in most cases over all placements rather than the
extremal ones the note uses. The application to a hypothetical cycle rests, beyond the stated
tree hypothesis, on `delta < 11/m`, `m > 4096` (`Drop-spine-crt.md` §2) and the middle bound
`zB < K` (`Drop-middle-interval.md` (3)), used only to obtain `z > .99` and `lambda_j > 1` at
proper cuts. Three small repairs (DPL23, DPL25, DPL33).

## 2. `research/Pade-height-cap.md` (114 lines)

Read in full, every line. The note has no hypotheses beyond the integer-cycle setting; its
only external analytic input in §1 is an explicit bound for the Chebyshev function `psi`.
Notation: `lambda = n ln 2 - s ln 3`, `p = log_3 2`.

**PHC1 (l. 3–8, headline).** For a primitive positive integer cycle of the shortened map with
period `n > 2^4096`: `max x_i/m > 3.372` and `max_{j<n} Q_j / min_{j<n} Q_j > 3.372`, for any
starting point.
- kind: theorem, proved in §§1–2.
- check: follows from PHC4 and PHC15–PHC20.
- status: **Conditional** on the quoted Chebyshev bound for `d >= 20000` (PHC11), which is
  needed only when `ln n > 9053.8` (see PHC11). For `2^4096 < n` with `ln n <= 9053.8` the proof
  is complete and Checked.

**PHC2 (l. 10).** No first-contraction word of length `n > 2^4096` with all proper prefix
multipliers at most `3.372` closes integrally; `Q_0 = 1` included, `Q_n` omitted.
- check: if `x_0 = B/(2^n - 3^s)` is a positive integer, the orbit returns; every proper
  prefix has `Q_j > 1`, so the period is primitive (a proper period `d | n` would make the word
  a power, and the root would already contract at length `d`, line 113) and `x_0` is the
  minimum of the homogeneous range: `min_{j<n} Q_j = Q_0 = 1`, `max <= 3.372`, contradicting
  PHC1. (The definition of first contraction is that of `Dual-sum.md` l. 53: `Q_j > 1` for
  `0 < j < n`, `Q_n < 1`.)
- status: **Conditional** (as PHC1).

**PHC3 (l. 12).** The note's own Padé estimate uses a published Chebyshev bound and is weaker
than two preprint estimates; no priority claim.
- kind: description and literature comparison.
- status: **Not checked** (literature; I cannot open the preprints). See PHC21 for the
  comparison with what I recall.

**PHC4 (l. 16–19).** For integers `n > 2^4096`, `0 <= s < n log_3 2`: `lambda > n^(-8.35)`.
- check: assembled from PHC5–PHC14.
- status: **Conditional** on PHC11 (only for `ln n > 9053.8`).

**PHC5 (l. 21).** Case `s <= n/2`: `lambda >= n ln(2/sqrt 3) > 0.14n`. **Checked**.

**PHC6 (l. 22–26).** `lambda = (n - 2s) ln(3/2) + (n - s) ln(4/3)`, first coefficient negative,
second positive (for `s > n/2`).
- check: expand. `n - s > n(1 - log_3 2) > 0`.
- status: **Checked**.

**PHC7 (l. 28–37).** `P = (X-2)^18 (X-3)^26 (X-4)^17 (5X-12)^6 (6X^2-35X+48)^2`, degree 71;
`r = ceil((ln n + 2)/16.77)`, `F = (X-3)P^r`, `N = 34r`, `d = 37r + 1`; all coefficients of `F`
nonzero and alternating; sign of `A = [X^N]F` is `(-1)^(37r+1)`.
- check: `18+26+17+6+4 = 71`. Each factor has full support and alternating signs with positive
  leading coefficient, so `(-1)^deg G(-X)` has all coefficients positive for each factor and for
  the product; hence full support and `sign c_j = (-1)^(71r+1-j)`, giving `(-1)^(37r+1)` at
  `j = 34r`. Verified exactly for `P` and for `F` with `r = 1, 2, 3` (`pade_check.py`).
- status: **Checked**.

**PHC8 (l. 39–43).** `I_{u,v} = L_d A ln(v/u) + z_{u,v}` with `z_{u,v}` an integer;
`0 < |j - N| <= d`; for `j < N` the coefficient must be divisible by `12^(N-j)`; `12^34` divides
every coefficient of `P(12X)` (powers of two `18,0,34,12,4`, of three `0,26,0,6,2`).
- check: `j - N` ranges over `[-34r, 37r+1]`, so `|j - N| <= 37r + 1 = d`. Term
  `c_j L_d (v^(j-N) - u^(j-N))/(j - N)`: `L_d/(j-N)` is an integer, and for `j < N` the
  denominators `u^(N-j)`, `v^(N-j)` divide `12^(N-j)`. The factor contents: `12X-2 = 2(6X-1)`,
  `12X-3 = 3(4X-1)`, `12X-4 = 4(3X-1)`, `60X-12 = 12(5X-1)`, `864X^2-420X+48 = 12(72X^2-35X+4)`;
  totals `2^68 3^34 = 12^34`. `12^N | c_j 12^j` for all `j` is equivalent to the needed
  divisibility. Verified exactly: `12^34 | P(12X)`, `12^N | F(12X)` and integrality of
  `z_{2,3}`, `z_{3,4}` computed as exact rationals with the true `L_d`, for `r = 1, 2, 3`.
- status: **Checked**.

**PHC9 (l. 45).** `I = (n-2s) I_{2,3} + (n-s) I_{3,4}` has sign `(-1)^(17r) = (-1)^r`, opposite to
`A`; so `I - L_d A lambda` is a nonzero integer.
- check: on `(2,3)`: `(x-4)^17 < 0`, so `P < 0`, `F` has sign `(-1)^(r+1)`, times `n - 2s < 0`
  gives `(-1)^r`; on `(3,4)`: `P < 0`, `x - 3 > 0`, sign `(-1)^r`, times `n - s > 0`. The integrand
  vanishes only at finitely many points, so `I != 0`. `I - L_d A lambda = (n-2s) z_{2,3} +
  (n-s) z_{3,4}` is an integer; `I` and `-L_d A lambda` are nonzero of the same sign, so
  `|I| + L_d |A| lambda >= 1`. Signs confirmed by 30-digit quadrature for `r = 1, 2, 3`.
- status: **Checked**.

**PHC10 (l. 47–51, numerical bounds).** (a) `ln L_d <= 1.007 d`; (b)
`sup_{[2,4]} |P(x)|/x^34 < 34 * 10^-25`; (c) `|P(-13/5)|/(13/5)^34 < exp(139 - 37 * 1.007)`.
- check (b): the true maximum is `3.36755e-24` at `x = 2.151533` (`ln = -54.04786`), so the
  bound has a relative margin of `1.0%`. Independent rigorous enclosure (interval arithmetic
  on an adaptive bisection of `[2,4]`, 2201 pieces, factor-wise absolute values, the quadratic
  enclosed in two forms) stays below `3.39990e-24 < 3.4e-24`. The repository checker's
  `2^-16` grid enclosure (endpoint bounds for monotone/convex factors, vertex for the
  quadratic) is also correct by inspection. (c): exact rational value, `ln = 101.548014`
  against `101.741`; margin `0.193`.
- status: (b), (c) **Checked**; (a) see PHC11.

**PHC11 (l. 53).** `d >= 6200`; for `6200 <= d < 20000` the checker sums upper bounds for `ln p`
over prime powers; for `d >= 20000`, `ln L_d = psi(d)` and Broadbent–Kadiri–Lumley–Ng–Wilk,
Corollary 15.1, (A.30), with `b = ln 20000` give relative error at most
`max(0.94/sqrt(20000), 1.93378e-8) < 0.007`.
- check: `ln n > 4096 ln 2 = 2839.13` gives `r >= 170`, `d >= 6291`. Finite range: the checker
  bounds `log_2 p` by `bitlen(p^256 - 1)/256` (valid: `>= 256 log_2 p`, with equality only for
  `p = 2`) and `ln 2 < 0.693148`; correct. My own computation: `max psi(d)/d` on
  `[6200, 20000)` is `1.0064876` at `d = 6379`, **margin `5.1e-4`** below `1.007`. Beyond
  20000: `0.94/sqrt(20000) = 0.006647 < 0.007` (arithmetic correct). The quoted corollary I
  cannot open; its `0.94 sqrt(x)` part matches what I recall as Büthe's bound
  `|psi(x) - x| <= 0.94 sqrt x` for `11 < x <= 10^19`, and the inequality actually needed,
  `psi(x) < 1.007x` for `x >= 20000`, is far from tight (my float sieve to `2 * 10^6` gives
  `max psi(d)/d = 1.00457`, evidence only). `d >= 20000` occurs exactly when `r >= 541`, i.e.
  `ln n > 540 * 16.77 - 2 = 9053.8`. This matches the same citation's treatment in
  `research/audit/notes-diophantine-1.md`, entry S15 (there with `b = ln 10^4`), which also
  left the corollary number and the constant `1.93378e-8` unverified.
- status: finite range **Checked**; `d >= 20000` **Conditional** on the quoted published
  bound (citation unverified).

**PHC12 (l. 55–57).** `|I| < n exp(1.007 - 16.77 r) < 1/2`.
- check: `|I| <= n L_d sup(|P|/x^34)^r int_2^4 |x-3| dx/x` and `int_2^4 |x-3|/x dx < ln 2 < 1`;
  `exp(1.007(37r+1)) (34e-25)^r = exp(1.007 + r(37.259 + ln 34e-25))` and
  `37.259 + ln(34e-25) = -16.77927 < -16.77` (**margin `0.0093` per unit of `r`**); then
  `16.77 r >= ln n + 2` gives `|I| < e^(-0.993) = 0.3705 < 1/2`.
- status: **Checked** (given PHC10(a)).

**PHC13 (l. 59).** `L_d |A| <= L_d |F(-13/5)|/(13/5)^N < exp(139 r + 3)`.
- check: alternating coefficients give `|F(-t)| = sum |c_j| t^j >= |A| t^N`;
  `|F(-t)| = (t+3)|P(-t)|^r`; `ln 5.6 + 1.007 = 2.7298 < 3`, `101.548 + 37.259 = 138.807 < 139`.
- status: **Checked** (given PHC10(a)).

**PHC14 (l. 61–63).** `lambda > exp(-139 r - 4) > n^(-8.35)` using `r < (ln n + 2)/16.77 + 1`
and `ln n > 2838`.
- check: from PHC9, `L_d|A| lambda > 1/2`, so `lambda > exp(-139r - 3 - ln 2)`. Then
  `139 r + 4 < (139/16.77) ln n + 139(1 + 2/16.77) + 4`, below `8.35 ln n` iff
  `ln n > 2599.43`. At `ln n = 2839.13` the exponent is `8.344817`: **margin `0.0052`**.
- status: **Checked** (given PHC10(a)).

**PHC15 (l. 67–71).** `0 < lambda = sum ln(1 + 1/(3x_i)) < n/(3m)`, so `m < 3n^A`, `A = 9.35`.
- check: product of step ratios over one period equals 1. `m < n/(3 lambda) < n^9.35/3`,
  stronger than stated. Uses `s < n log_3 2` (from `lambda > 0`) so PHC4 applies.
- status: **Checked** (given PHC4).

**PHC16 (l. 73–77).** With `H < 4`, `beta = log_3 H - 1`, `Y = log_2 n`, `l = ceil(AY) + 6`: all
states are below `2^l`; homogeneous identity `x_j = Q_j x_0 + (1/3) sum Q_j/Q_i`;
`m >= x_0/H`, `x_j <= H^2 m + Hn/3 < 64 n^A`; length-`l` words at starts `0..n-1-l` are
distinct.
- check: identity re-derived (`S_{i+1} = S_i + 1` at odd `x_i`). Range ratio `<= H` gives
  `Q_j/Q_i <= H` and `1/H <= Q_j <= H`, so `x_0 <= Hm` and `x_j <= H^2 m + sH/3`;
  `48 + 4/3 < 64`; `2^l >= 64 n^A`. Equal parity words of length `l` give equal residues mod
  `2^l`; both states `< 2^l` and the states of a primitive cycle are distinct.
- status: **Checked**.

**PHC17 (l. 79–86).** `0 <= u_i <= 1 + beta`; `u_{i+t} = u_i + S_{i+t} - S_i - tp + eps`;
homogeneous errors vanish; in the actual case `m >= n/4` and
`0 <= eps <= 4l/(3n ln 3) < 10^-6`; `y_{i,t} in [0, 1 + beta + eta]`.
- check: `n` distinct integers in `[m, Hm]` give `m >= (n-1)/(H-1) > (n-1)/3 >= n/4` for
  `n >= 4`. `eps <= t/(3m ln 3)`. Indices stay below `n` because `i < M = n - l`, `t <= l`.
  `4l/(3n ln 3) < 5e-1229` at `Y = 4096`.
- status: **Checked**.

**PHC18 (l. 88–91).** Two integer parts are allowed only if `{theta_i - tp} in [0, beta+eta]`;
at most `4(l+1)` pieces; each piece allows at most `2^(D_i)` words; `sum 2^(-D_i) <= 4(l+1)`.
- check: `beta + eta < 1` so at most two integer parts. Writing `k_t` for the integer part of
  `y_{i,t}`, `S_{i+t} - S_i = k_t - k_0 - floor(theta_i - tp)`, so the word is determined by the
  piece and the `k`-vector, and the double positions (including `t = 0`) are fixed on the
  piece. Cut points `2(l+1)`, pieces at most `4(l+1)` with singletons. Distinctness (PHC16)
  bounds the starts in a piece by `2^D`.
- status: **Checked**.

**PHC19 (l. 93).** Every arc of length `a` contains at most `n(a + 10^-6)` phases;
`b = 10590737`, `q = 16785921`, `|p - b/q| < 1/q^2`; error `4/q + 8q/(3n ln 3) + q/n < 10^-6`.
- check: `gcd(b,q) = 1`; `q^2 (p - b/q) = -0.79911` (interval arithmetic); `b/q` is a convergent
  of `log_3 2`. Grid argument re-derived: a block of `q` consecutive phases lies within
  `1/q + 4q/(3n ln 3)` of `{c - j/q}` (drift is one-signed in the actual case); a closed arc of
  length `a + 2 delta` contains at most `q(a + 2 delta) + 1` grid points, i.e. `3/q` rather than
  the note's `4/q` (the note is conservative). Total `2.383e-7 < 1e-6`. The extension of the
  phase sequence beyond index `n-1` is not actually needed (blocks can be taken inside
  `0..n-1`) but harmless.
- status: **Checked**.

**PHC20 (l. 95–99).** `sum D_i <= (l+1) n (beta + 2e-6)`; Jensen gives
`Y <= 0.001 + log_2(4(AY+8)) + (AY+8)(beta + 5e-6)`; the right side over `Y` decreases for
`Y >= 4096` and is `< 1` there.
- check: `sum_i D_i = sum_t #{i : theta_i in arc_t}`, arcs of length `beta + eta`. Jensen:
  `M 2^(-avg D) <= sum 2^(-D_i)`. `l + 1 <= AY + 8`; `M/n > 1 - 1e-8`,
  `-log_2(1 - 1e-8) < 0.001`, `(beta + 2e-6)/(1 - 1e-8) < beta + 5e-6` for `0 < beta < 1`.
  Interval evaluation at `Y = 4096`, `A = 9.35`, `H = 3.372`: `beta = 0.10640128`, right side
  `4093.1826 < 4096` (**margin `2.82`**); the largest `H` that passes at this `A` is
  `3.37227`, so the headline constant has **margin `2.7e-4`**. Each term of right side/`Y` is
  decreasing for `Y >= 4096` (spot values `0.99931, 0.99857, 0.99684, 0.99492` at `Y = 4096,
  5000, 10^4, 10^6`).
- status: **Checked**.

**PHC21 (l. 103–111, table rows 2–3).** With Sadeghi–Ma–Pasumarthi Theorem 1.2 (`A = 5.235`)
the ratios exceed `3.697`; with "Explicit all-height bounds", Theorem 1.6
(`A = 5.054323765`) they exceed `3.724`; conversions `K = s, L = n-s`,
`exp(4.235 * 0.46057) < 9` (`s >= 2`), `k = n, m = s`, `ln(4/3) > 1/9`.
- check: arithmetic only: `4.235 * 0.46057 = 1.95051 < 2 ln 3 = 2.19722`;
  `ln(4/3) = 0.28768 > 1/9`. Packing inequality at these `(A, H)`: right sides `4095.4823`
  (**margin `0.518`**, largest passing `H = 3.697098`, margin `1e-4`) and `4091.8784` (margin
  `4.12`, largest `H = 3.72481`). I cannot see the sources, so the derivations of
  `m < 3n^A` from them are not verifiable. The note itself labels both rows conditional.
  Literature caution (my recollection, not checked): row 3 corresponds to
  `lambda > c n^(-4.0543)` for `n > 2^4096`, an effective irrationality exponent of about
  `5.054` for `log_2 3`; this would be below the value `5.125` that I recall from Wu and Wang
  (2014) as the best published irrationality measure, which is a reason for extra caution
  about that preprint. Row 2 (about `5.235`) would not improve on it.
- status: **Conditional** on the two preprints (unverified); arithmetic Checked.

**PHC22 (l. 111).** If `s <= 1` the elementary gap suffices.
- check: `lambda >= n ln 2 - ln 3` is huge, so `m < n/(3 lambda) < 1`; no cycle.
- status: **Checked**.

**PHC23 (l. 113).** All rows concern `n > 2^4096`; combined with `Finite-band.md` (under its
premise) integral closure is excluded at every length for first-contraction words with
`s > 0` and prefix ceiling `3.372`, except `10`; such a word is not a nontrivial power.
- check: `Finite-band.md` (read, not audited) states for `n <= 2^4096` the exclusion of words
  with `1 < Q_j <= 5.25`, except `10`, assuming the verification below `2^71`; `3.372 < 5.25`, so
  the two ranges combine. Primitivity argument correct (`Q(w) = Q(v)^k < 1` forces
  `Q(v) < 1` at the proper prefix `v`).
- status: **Conditional** on `Finite-band.md` and its external verification premise, and on
  PHC11.

**Summary for this note.** No Gap, no False. §1 is a complete and correct proof of
`lambda > n^(-8.35)` for `n > 2^4096`, Conditional only on the quoted explicit Chebyshev bound
for `d >= 20000` (only needed for `ln n > 9053.8`); every identity, integrality and sign claim
was re-derived and checked exactly for small `r`, and every constant recomputed with rigorous
arithmetic. §2 is a complete and correct packing argument; the headline `3.372` has margin
`2.7e-4` in `H`. §3 rows 2–3 rest on unverified preprints, as the note says.

## 3. Dependencies and consumers

**`Drop-phase-lock.md` uses:** the whole-line case of the tree theorem
(`Drop-overlap-avoidance.md` through `Drop-spine-crt.md` §1; stated hypothesis);
`Drop-spine-crt.md` §2 (`m > 4096`, `delta < 11/m`, `b <= 4`; the last is re-derivable inside
the note, DPL13); `Drop-middle-interval.md` (3) (`zB < K` on a line); links for context only:
`Drop-phase-lookahead.md`, `Drop-joint-rank.md`, `Drop-phase-moduli.md`. No published input.
**Used by** (text search of `research/*.md`): `Drop-joint-rank.md`, `Drop-phase-lookahead.md`,
`Drop-phase-moduli.md`, `Drop-prime-boxes.md`, `Drop-prime-phase.md`, `Drop-prime-returns.md`,
`Drop-reset-canonical.md`, `Drop-reset-height.md`, `Drop-reset-root.md`,
`Drop-reset-transfer.md`, and the inventory/status files `INVENTORY.md`, `STATUS.md`,
`Overnight-2026-12-16.md`, `Research-inventory-2026-12-16.md`, `Verification-2026-12-16.md`.
For `Drop-reset-height.md` §§2–6, which `research/audit/notes-diophantine-3.md` left
Conditional on this note (its entries 5.2, 6.1, 6.2, I.1: "tests, valuation formulas, phase
table"): the closure tests (5)/(6) and valuation formula (6) are DPL24–DPL29 (Checked, two
small repairs), the phase law (3) is DPL16 (Checked), formula (4) is DPL19 (Checked) and the
phase table is DPL31 (Checked). What those consumers inherit is the Conditional status of
DPL6–DPL10 (imported facts from `Drop-spine-crt.md` §2 and `Drop-middle-interval.md`, and the
tree hypothesis). I did not check the order decoder or modulus claims of
`Drop-reset-height.md` itself.

**`Pade-height-cap.md` uses:** Broadbent–Kadiri–Lumley–Ng–Wilk (arXiv 2002.11068) for
`psi(d) <= 1.007d`, `d >= 20000`; `Cycle-spread.md` (idea only, no result used);
`Dual-sum.md` (definition of first contraction); for §3, two preprints (rows 2–3) and
`Finite-band.md` (all-length statement, under Bařina's verification premise).
**Used by:** `Ordered-sums.md` (l. 31: `m < 3n^9.35` from §1); `Signed-pade.md` (comparison
only; `research/audit/notes-diophantine-1.md` entry S4 confirms no logical dependence);
`FORMALIZATION.md` (listed as unaudited), `STATUS.md`, `INVENTORY.md`. No Lean module
mentions it (text search of `lean/ColoredCarry`).

## 4. Comparison with the triage

Triage entries read after the audit above was written: `research/audit/notes-uncited-3.md`
(`Drop-phase-lock.md`) and `research/audit/notes-uncited-5.md` (`Pade-height-cap.md`).

`Drop-phase-lock.md`. **Agreements:** subject and main claims as summarized; dependence on
bounds imported from `Drop-spine-crt.md` and `Drop-middle-interval.md`; no published input; no
red flags; the note is explicit that it gives necessary conditions only. **Differences:** the
triage left the scalar tests "not checked in detail" and all numerical brackets resting on the
checker; here every step of (5) and (6) was followed (two minor omitted steps found and
repaired, DPL23, DPL25) and every bracket was recomputed independently, mostly over all
placements. The triage did not mention the boundary-phase step of the clock (DPL33). The
triage's class "paper proof, not audited" and low priority are now superseded by: proof
stands; Conditional on the imported facts.

`Pade-height-cap.md`. **Agreements:** same reading of claims 1–5 and of the external inputs;
same values (`sup ~ 3.368e-24`, `101.548`, `-16.779`, `max psi(d)/d = 1.00649`, packing
margins `2.82, 0.52, 4.12`); same class Conditional on the Chebyshev corollary. **Refinements:**
the triage's supremum was a grid value; here it is a rigorous adaptive interval enclosure
(`< 3.39990e-24`). The triage read the phase-discrepancy step only; here PHC19 re-derives it
(and finds the note's `4/q` conservative, `3/q` suffices). I add that the Chebyshev input is
needed only for `ln n > 9053.8`, that the headline `3.372` has a margin of only `2.7e-4` in `H`,
and the literature caution on row 3.

## 5. Scripts and checkers

Scripts (copied by the coordinator to `research/audit/scripts/notes-audit-6/`):
- `pade_check.py` — exact structure of `P` and `F` (degree, alternation, `12^N` divisibility,
  integrality of `z_{u,v}` with the true `L_d`, signs by quadrature) for `r = 1, 2, 3`;
  numerical maximum and rigorous adaptive interval enclosure of `|P|/x^34` on `[2,4]`;
  the constants of PHC10–PHC14; `psi(d)/d` on `[6200, 20000)` and (float evidence) to
  `2 * 10^6`.
- `pade_packing.py` — interval check of `|p - b/q| < 1/q^2`, convergent test, arc error, and the
  packing inequality for the three `(A, H)` rows with the largest passing `H`.
- `phase_check.py` — exact rationals: bare-word slopes and intercepts, formula (4) and
  `d = D + t_r d'` by direct composition, five-level certificate over all standard placements
  and (level-wise exact optimisation) all orders, two-to-five-node lines, D certificate,
  residues and CRT, clock table over all pair sequences, shifted windows and `2,2,1`
  thresholds over all pair sequences; output in `phase_check_out.txt`.
- `returns_only.py` — return times of the second-layer clock by rotation (50-digit arithmetic).
- `middle_offsets.py` — maximum offset of the 15 bare words of `Drop-middle-interval.md` §2.
- `drop4096.py` — every odd `3 <= x <= 4095` drops below itself.

Repository checkers (read, run read-only from the repository root):
- `python3 experiments/drop_phase_lock.py` — passes (all printed lines as expected: long-line
  `d in (2.01, 2.994)`, clock, lookahead example on 3141 nodes, shifted windows
  `[26, 148, 122] [26, 174, 148]`, 2000 integer fragments, two 113-node sign strings). It covers
  the numerical certificates and small integer fragments; it does not cover the general
  arguments (S-moving, sufficiency of the tests, the clock combinatorics), which I followed by
  hand.
- `python3 experiments/pade_height_cap.py` — passes (`psi` range, integral constants, packing
  totals `4093.183`, `4095.483`, `4091.879`). It covers the numerical inequalities, not the
  algebraic steps (alternation, divisibility, signs) nor the cited corollary.
