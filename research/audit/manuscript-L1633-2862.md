# Audit inventory — manuscript lines 1633–2862

**Summary (independent audit of `paper/colored_carry_geometry.tex`, Sections "Three correlated parity windows", "Parity mismatches without a height floor", "Rigidity of paired projective windows", "Overlapping comparisons on one trajectory", "Arithmetic height and reusable parity grammars").**

1. **Coverage:** 68 inventory entries; the whole range was read (statement and proof) and compared with the Lean sources. Status counts: **Verified 4, Partial 8, Paper-only 27, Conditional 29, Gap 0, False 0.**
2. Of the 4 Verified entries only 2 are mathematical: the effective `J=64` three-window instance (`ThreeWindows.unique_orbit_64` + `witness_64`) and the carry bound eq:scaledcarry (`AgreementBudget.scaled_carry`, word-level via the `Q=1` encoding); the other 2 are the manuscript's own sentences describing what Lean proves (lines 1900, 2655), which are accurate.
3. **None of the 20 theorem/lemma/corollary environments in the range is a Lean theorem.** 14 are Conditional (thm:threeprefix, lem:threeincoming, thm:threetargets, thm:lag, thm:mismatch, cor:nofloor, cor:adaptivelag, cor:rotations, thm:drift, thm:localperiod, cor:absolutelag, the compressed finiteness theorem, both effective theorems), 2 Partial (thm:overlapcode, upper-fiber theorem), 4 Paper-only (carry-content theorem, no-three-copies theorem, thm:flipobstruction, grammar-height theorem).
4. **External inputs actually used:** Schlickewei's p-adic Subspace Theorem (Evertse 1984, Thm 4 (17)) for Sections 13, 14, 16; Evertse's S-unit inequality for the compressed finiteness theorem; Baker–Wüstholz for cor:rotations; Lagarias 2009 Lemma 2.2(i) (Rhin-type measure for `log_3 2`) for the logarithmic-gap exclusions; Matveev's theorem for the two effective theorems. None is formalized; Lean contains only finite/algebraic ingredients (forms identities, exceptional-plane exclusion, carry bounds, cut summation, Kraft-type masses).
5. **Main manuscript-vs-Lean discrepancies:** (a) the Lean modules `ThreeWindows`, `WindowCertificate`, `AgreementBudget`, `PairedWindows`, `Shear`, `PrefixGap` are for `Q=1` only, while the theorems are stated for any fixed odd `Q>0` (only `Overlap`, `Sparsity`, `Contraction` are for general odd `q`); (b) thm:overlapcode and eq:shearaffinity exist in Lean only as exponentiated integer-weight inequalities/identities (`Overlap.overlap_bound`, `Shear.affinity`, `Shear.mass_sum`), not as the entropy/real-weight statements; (c) Section 15 (projective windows: clocks table, carry content, determinant, ternary carry tree, three-copy exclusion, all finiteness/effective bounds) has **no** Lean counterpart beyond raw valley lemmas (`Valley.valley_residue`, `complete_run`, `carry_compose`); (d) Section 17 has only the carry bound and the copy congruence (`PairedWindows.carry_bound`, `ResonantClosure.prefix_gap`/`prefix_interval`) — no grammar notion exists in Lean.
6. The manuscript's own scope disclaimers inside the range (lines 1792, 1900, 2117, 2212, 2293, 2407, 2512, 2655, 2749, 2860) were each checked against the Lean sources and do **not** overstate; `research/FORMALIZATION.md` lists the relevant notes as "U — not independently audited".
7. **Gap / False findings: none.** Every proof in the range was re-derived step by step and every explicit constant/exponent recomputed (e.g. `−.000296`, `−.011796`, `−.001476`, Hoeffding saving `3.0001e−6`, `N^{1/12}`, Matveev constants `5.7e11<1e12` and `8.6e11<2e12`, cutoffs `(57+4b)d²`, `(61+4b)d²`, `S≥1100`); all hold. Tightest margin: `3^ℓ≥2^{.6784J}` in thm:threetargets needs `.68−.001/p=.678415`.
8. **Caveats on coverage:** (i) the external theorems' exact wording (Evertse, Lagarias, Matveev as quoted in INTEGERS A84) could not be checked against the sources (no network access to them); (ii) lemmas imported from `sec:paired` (lines <1633: lem:pairedmass, Bernoulli counts, lem:onerank) were used as given; (iii) four JavaScript computations were not re-run (their quoted counts match the recorded `*_results.json` files); all Python-reproducible computations were reproduced independently (J=64 witness, 26-/30-bit lattice searches, J=13 warning, seed 192751, determinant check on 6,325,776 pairs, trie counts 63,935 / 192,495 / 3,162,888, certificate 202,109 groups, two-label sweeps 1,890 and 304,192 pairs).
9. Minor observations (not errors): the proviso `S≥6` at line 2457 is unnecessary (`S_i≥2` suffices); `α` denotes two different constants (entropy constant vs. growth exponent in the upper-fiber theorem); a comment in `experiments/repeated_prefix_gap.py` says `27(2/3)^a` where code and manuscript use `9`/`18`; the large-first-label certificate excludes `S≥61` only, leaving multi-label pairs with `21≤S≤60` in that class undecided (as the manuscript's wording implies).
10. **Top 5 highest-leverage unformalized elementary lemmas:** (1) the sparse carry identity `c_w=3^{S−1}−2^{K−2}+Σ2^{P_i+i−2}3^{S−P_i−1}` with `v_3(c_w−c_{w'})=T+min(a,a')−1` — unlocks the two-child tree, AP/GP-freeness, the unconditional no-three-copies theorem, the packing bound, `gcd(c,6)=1`, and the truncations used in both effective theorems; (2) the normalized run/clock lemma (`C_a`, shift in `(1/3,1]`, `D(qz+m)=N(qy+m)`, common scale `λ`) — unlocks the clocks table, carry-content theorem, determinant identity `Δy=A_0k²g`, and feeds every later result of Section 15; (3) the periodic-shadow identity `D^t((N−D)z+c)=N^t((N−D)x+c)` with `tℓ≤log2(x+1)+ℓlog2 3` — unlocks the grammar-height theorem, power-closure copies, and the `D_U^t | qx+m` step of the finiteness theorem; (4) general-`Q`, signed-state versions of the carry lemmas (`carry_floor`, `same_carry`, `incoming`, `line_cost`) — would make the finite parts of thm:threeprefix, lem:threeincoming, thm:lag, thm:mismatch, thm:drift, thm:localperiod match the stated generality; (5) the grammar traversal/copy-budget lemma (`E=g−a+1` events, each copy length ≤ `H_i` via `prefix_interval`) — unlocks the grammar-height bound, `n≤(h/r)[(1+r)^E−1]`, the upper-fiber theorem and the `Ω(n/log n)` bounds. (Cheap extra: specialising `Overlap.overlap_bound` to `a=N−m, b=m` and taking logarithms would turn thm:overlapcode from Partial into Verified.)

**Conventions.** Status definitions as in the audit brief (Verified = the claim as stated is a Lean theorem; Partial = some components are Lean theorems; Paper-only = written argument, no flaw found, nothing substantive in Lean; Conditional = depends on an external theorem or on a computation not verified here; Gap; False). For claims depending on an external theorem the status is Conditional even when Lean proves finite ingredients; those ingredients are listed in the **Lean** field. Finite computations that I reproduced independently in Python are marked Paper-only with an explicit note (they are not kernel-checked). Lean statements were read from the sources in `lean/ColoredCarry/*.lean` (file:line given); no Lean, lake or git command was run and no existing file was modified. `O` denotes `scalarOrbit 1`. Scratch scripts used for the numerical re-checks are in `/tmp/claude-0/s/201949378022/scratchpad/aud3/` (`t1.py`–`t10.py`, `t26.py`); they are not part of the repository.

---

## Section 13 — "Three correlated parity windows" (lines 1633–1801)

Constants (recomputed): `p=log_3 2=0.630930`, `α=H_2(p)=0.9499555`, `λ=log2(p/(1−p))=0.773584`, `λp=0.488077`, `γ=2√(p(1−p))=0.965106`. Parameters of the section: `d=4·10^{-6}`, `(c_0,c_1,c_2)=(4,20,80)·10^{-6}`, `E=2^{.0001J}`, `B=⌈.3335J⌉`, floor `h=2^{(1−d)J}`. `R_H(k)=T^k(S_H)`, `D_H(k)=P_H^k(S_H)` are defined at line 1379 (outside this range).

### thm:threeprefix — two counts and three prefixes determine the last state (lines 1638–1674)
- **Statement:** `Y_i=T_Q^{iJ}Y_0` (`i=0,1,2`), odd counts `n,m` in the two blocks, `|Y_i|≤2^{(1+c_i)J}`, every state from `Y_0` through `Y_2` of magnitude ≥ `h`. For all sufficiently large `J`, `(n,m)` and the three residues `Y_i mod 2^B` determine `Y_2`. More generally with prefix lengths `B_0,B_1,B_2` if `B_1,B_2≥.001J` and `B_0+B_1+B_2≥1.0005J`. (Consequence stated after the theorem: each occupied path in the depth-`J` parity tree of the current state has one child at levels `B..J−1`.)
- **Hypotheses that matter:** the floor `h` on *all* intermediate states (drives the carry bound); the three caps; fixed `Q`; "sufficiently large `J`" is ineffective.
- **Dependencies:** normalized carry bound (next entry); elementary bound `|v|/3^s≤|u|/2^l+Q`; EXTERNAL: Schlickewei's p-adic Subspace Theorem as stated in Evertse, Compositio Math. 53 (1984), Theorem 4, (17), p. 231, over `ℚ` with `S={∞,2,3}`.
- **Paper proof strategy:** For two histories with the same data put `X_0=3^{n+m}D_0, X_1=2^J3^mD_1, X_2=2^{2J}D_2`; forms `X_0, X_1−X_0, X_2−X_1` at ∞ and coordinate forms at 2 and 3. The product of the nine absolute values is ≤ `|D_0|E^2 2^{−ΣB_i}`, exponentially small, so the vectors lie in finitely many proper subspaces; on each, the last nonzero coefficient `a_i` gives `3^{s_i}|a_iD_i` and `2^{B_i}≤2|a_i|(2^{c_{i−1}J}+Q)`, false for large `J`.
- **Proof check:** Recomputed: `|X_1−X_0|≤3^m2^JE`, `|X_2−X_1|≤2^{2J}E`; product exponent `1+(1+c_0+.0002−1.0005)J=1−.000296J` (matches). Norm ≤ `2^{6J}` so (17) holds with exponent `10^{-5}` (`.000296/6>10^{-5}`). Last coefficient cannot be `a_0` (`X_0≠0`). `|D_i|/3^{s_i}≤2(2^{c_{i−1}J}+Q)` from the elementary bound with `l=J`; needs `B_i>c_{i−1}J+O(1)`, satisfied by `B_i≥.001J`. All differences nonzero by determinism. No flaw found. The exact text of Evertse's Theorem 4 could not be consulted in this audit.
- **Lean:** finite ingredients only, `Q=1`: `ThreeWindows.carry_difference` (`ThreeWindows.lean:13`: equal counts ⇒ `2^J(O y J−O x J)−3^visits(y−x)=carry y J−carry x J`); `ThreeWindows.three_forms` (`:22`: the two algebraic identities `2^J3^m e−3^{n+m}d=3^m(2^Je−3^nd)`, `2^{2J}f−2^J3^me=2^J(2^Jf−3^me)`); `ThreeWindows.last_coefficient` (`:30`: `c,d≠0`, `2^b|d`, `3^n|2^k·c·d` ⇒ `2^b3^n≤|c||d|`); `ThreeWindows.exclude_plane` (`:46`: a relation `A·3^{n+m}d+B·2^J3^me+C·2^{2J}f=0` with `|B||e|<2^b3^n`, `|C||f|<2^r3^m`, `2^b|e`, `2^r|f`, `d,e,f≠0` forces `A=B=C=0`). Not in Lean: the Subspace Theorem, the carry bound for signed states/general `Q`, and the asymptotic statement.
- **Status:** Conditional (Subspace Theorem; Lean has the finite forms and the exceptional-plane exclusion only).
- **Unlocks / leverage:** lem:threeincoming, thm:threetargets; template for thm:lag, thm:drift, thm:localperiod.

### unlabeled claims near lines 1651–1655 — normalized carry bound and elementary block bound
- **Statement:** (a) For a segment of length `l≤2J` ending at `z` with all states of magnitude ≥ `h`: `0≤QC/2^l≪_Q l|z|/h`; for segments ending at an observation the bound is ≤ `E`. (b) For any block of length `l` and odd count `s` from `u` to `v`: `|v|/3^s≤|u|/2^l+Q`.
- **Hypotheses that matter:** (a) floor on every state; signed states allowed.
- **Dependencies:** carry formula.
- **Paper proof strategy:** Each odd step contributes `Q/2` times the slope of the remaining suffix, which is ≤ `|z|`/(magnitude after the step) times `(1−Q/(3h))^{−l}`.
- **Proof check:** (a) correct; `l(1−Q/3h)^{−l}` is `l(1+o(1))`; at an observation `2J·2^{(c_2+d)J}=2J·2^{.000084J}≤E` for large `J`. (b) follows from `C<2^l(3/2)^s`. Correct.
- **Lean:** (a) only for `Q=1` and positive floor: `ThreeWindows.carry_floor` (`WindowCertificate.lean:70`): `(∀i<t, h≤O x i) ∧ 0≤h ⇒ 3·h·carry x t ≤ t·2^t·O x t`. (b) for every odd `q` and integer `x`: `scalar_affine_bound` (`Sparsity.lean:99`): `2^k|x_k|+|q| ≤ 3^{visits}(|x|+2^k|q|)`, which gives (b).
- **Status:** Partial ((b) verified; (a) verified only for `Q=1`, positive states).
- **Unlocks / leverage:** every Subspace-Theorem application in Sections 13, 14, 16 (thm:threeprefix, thm:lag, thm:drift, thm:localperiod).

### lem:threeincoming — one prefix suffices with a shared incoming word (lines 1676–1683)
- **Statement:** If additionally the two histories share an incoming word ending at `Y_0` with `ℓ` odd bits, `3^ℓ≥2^{.6784J}`, then for fixed `n,m` any one of the three length-`B` prefixes determines the last state.
- **Hypotheses that matter:** as in thm:threeprefix; the shared incoming word.
- **Dependencies:** thm:threeprefix's method; incoming divisibility `3^ℓ|D_0`; Subspace Theorem.
- **Paper proof strategy:** Row 0: `2^B3^ℓ>|D_0|`. Rows 1,2: two coordinates `3^sD_0, 2^{iJ}D_i`; product ≤ `|D_0|E/(3^ℓ2^B)`.
- **Proof check:** Row 0: `2^{(.3335+.6784)J}=2^{1.0119J}>2^{1+(1+c_0)J}`. Rows 1,2: exponent `1+(1+c_0+.0001−.6784−.3335)J=1−.011796J` (matches); the segment from `Y_0` to `Y_i` has length ≤ `2J`, so its normalized carry is ≤ `E`; last-coefficient step uses `|Y_0|/2^{iJ}≤2^{c_0J}`. Correct.
- **Lean:** `PairedWindows.incoming` (`PairedWindows.lean:165`): for a shared word of `b` steps (`Q=1`), `3^{visits} | O y b − O x b` — the divisibility `3^ℓ|D_0`. Nothing else.
- **Status:** Conditional (Subspace Theorem).
- **Unlocks / leverage:** thm:threetargets (injectivity of each prefix in large groups).

### thm:threetargets — improved exponents for late images (lines 1686–1744)
- **Statement:** For arbitrary `H≥2`, `J=⌈log2 H⌉`, `k≥20J`: `|R_H(k)|≪_Q H^{α−1.2·10^{-6}}` and `|D_H(k)|≪_Q H^{α−10^{-6}}`; in particular the latter applies to all distinct visits of a single orbit and to the union of all periodic states in the box. Constants ineffective.
- **Hypotheses that matter:** `k≥20J`; ineffective threshold.
- **Dependencies:** thm:threeprefix, lem:threeincoming (hence Subspace Theorem); from Section `sec:paired` (outside this range, taken as given): Bernoulli/full-word counts with bounded multiplicity, lem:pairedmass, the visit-index shift and nested return images; Hoeffding's inequality; entropy subadditivity.
- **Paper proof strategy:** For paths staying above `h` through `4J`: discard cap violations and words with too few ones in the incoming part; group remaining labels by `(w,n,m)`; in large groups each prefix is injective, so two random labels differ in ≥ `.42J` prefix bits with fixed probability; pooled over `(ℓ,n,m)` the pairs inject into a product of three translated parity trees of mass one, each pair having mass ≥ `2^{−3αB−.0001J}γ^{−.42J}`; compare with Cauchy–Schwarz. Paths dropping below `h` are handled by an auxiliary iteration.
- **Proof check:** All numerical conditions recomputed: cap margins `.45(c'−c)−c = 1.8e−6, 3.2e−6, 7.0e−6 > η=1.2e−6`; `λp=.488>.45`; Hoeffding saving `2(.001−d)²/.32−.8d=3.0001e−6>η`; `3^ℓ` exponent `.68−.001/p=.678415≥.6784` (tight to the 5th decimal); small groups `.32α−.0008−η=.30318>.302` (needs `α>.949`; true `α=.949956`); `E M≥3(B/2−.7(B−.302J))=.4341J>.43J`; `.8Σ(c_i+d)=9.28e−5<10^{-4}`; `γ^{−.42J}=2^{.0215J}≥2^{.021J}`; final exponent `.051(.32)+.0024+c_0+.0002+.0005+.0001−.021=−.001476<−2η` (uses `1−α<.051`; with exact constants ≈ −.0024). Low visits: `.949d−.051/2^{16}=3.018e−6>η`. Structure of the counting (choices of `D_0`: `O(2^{(.32+.0016+c_0)J})`, `O(E²)` carry choices, second label determined by `D_2`) checked. No flaw found within the range; the imported counting lemmas of `sec:paired` were not re-audited here.
- **Lean:** `ThreeWindows.three_mass` (`ThreeWindows.lean:83`): for an injective `code : ι→ℕ×ℕ×ℕ` into `range(2^b)^3`, nonnegative `u,v`, the sum over labels of the product of three translated `weight`s is ≤ `(2(u+v))^{3b}` ("product mass conditional on an injection"); `PairedWindows.translate_mass` (`PairedWindows.lean:93`), `stride_mass` (`:77`), `pooled_mass` (`:134`). All `Q=1`. Not in Lean: every asymptotic/entropy step and the theorem.
- **Status:** Conditional (Subspace Theorem via thm:threeprefix/lem:threeincoming; also depends on paper-only counting results of `sec:paired`).
- **Unlocks / leverage:** strengthens thm:paired; superseded later in the manuscript (line 4039) by larger savings.

### unlabeled claims near lines 1707–1713 — entropy/disagreement inequality
- **Statement:** `2q(1−q) ≥ 1/2 − (ln 2)(1−H_2(q))` for `q∈[0,1]`; hence for two independent uniform labels of a set injected into `B`-bit prefixes with `ΣH_2(q_j)≥.302J`, the expected total Hamming distance over three prefixes is ≥ `3(B/2−.7(B−.302J))>.43J`; since `M≤3B` a fixed fraction of ordered pairs has `M≥.42J`.
- **Hypotheses that matter:** group size ≥ `2^{.302J}` and injectivity of each prefix.
- **Dependencies:** `H_2''(q)≤−4/ln 2`; entropy subadditivity.
- **Paper proof strategy:** Second-order comparison at `q=1/2`.
- **Proof check:** `f(q)=2q(1−q)−1/2+ln2·(1−H_2(q))` has `f(1/2)=f'(1/2)=0`, `f''=−4+1/(q(1−q))≥0`: correct. `ln 2<.7`; `.16675−.7·.0315=.1447`, times 3 = `.4341`. Markov-type step: `P(M≥.42J)≥(.434−.42)/(1.0005−.42)>0`. Correct.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** thm:threetargets only.

### unlabeled claim near lines 1736–1741 — auxiliary iteration for low visits
- **Statement:** For fixed `r≥0`, `L≥1`, at time `k≥rL`: `|R_{2^L}(k)|≪_{Q,r}2^{(α+e_r)L}`, `e_r=(1−α)2^{−r}`.
- **Hypotheses that matter:** uses the full-word count with bounded multiplicity from `sec:paired`.
- **Dependencies:** Bernoulli count of `sec:paired`.
- **Paper proof strategy:** Induction on `r`: split after `L` steps at magnitude `2^{(1−.6e_r)L}`.
- **Proof check:** Higher outputs: exponent `α+.6λp·e_r`, `.6λp=.2928<.5`. Lower outputs: `(α+e_r)(1−.6e_r)≤α+e_r(1−.6α)`, `.6α=.570>.5`. Both ≤ `α+e_r/2=α+e_{r+1}`. Correct (given the imported count).
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** thm:threetargets only.

### thm:lag — long parity agreements in a fixed height range (lines 1750–1775)
- **Statement:** Fix `A≥1`, `Q`. Let `J→∞`, `N/J→∞`; `x_t`, `x'_t` distinct from one another for `0≤t<N` with magnitudes in `[2^J/A, A·2^J]`. Then `(1/NJ)Σ_{t<N}v_2(x'_t−x_t)→0`. In particular for two such stretches of one nonrepeating orbit at any lag; for fixed `δ>0` only `o(N)` positions begin identical parity strings of length `⌈δJ⌉`.
- **Hypotheses that matter:** both paths confined to a fixed multiplicative height range for `N≫J` steps (the remark shows `N/J→∞` is needed); ineffective.
- **Dependencies:** normalized carry bound; elementary block bound; Subspace Theorem (Evertse Theorem 4, (17)).
- **Paper proof strategy:** For `K` rows `J` apart, group rows by the difference of cumulative odd counts (≤ `D_A` groups); in a group show `ΣP_i≤(1+o(1))J` using `X_j=2^{(i_j−i_1)J}3^{s(j,r)}d_j` with successive differences at ∞; average over residues mod `J`; let `K→∞` last.
- **Proof check:** Group count `D_A=2⌈4log_3A+1⌉+1` is sufficient (count difference lies within `±(4log_3A+o(1))`). Product bound `|d_1|·O(J^{r−1})·2^{−ΣP}` with `|d_1|≤2A2^J`; exceptional relation forces `3^{s(j−1,j)}|a_jd_j` and `|d_j|/3^{s}≤2(A+Q)` since the gap is ≥ `J`. Limsup `D_A/K`. Correct. No flaw found.
- **Lean:** none for the theorem; ingredients as for thm:threeprefix (`carry_difference`, `last_coefficient`, `carry_floor` for `Q=1`; `scalar_affine_bound`).
- **Status:** Conditional (Subspace Theorem).
- **Unlocks / leverage:** thm:drift; the mismatch consequence below.

### unlabeled claim near line 1777 — mismatch consequence of thm:lag
- **Statement:** If `m` positions disagree in parity, the ≤ `m+1` runs of agreement contribute ≥ `(N−m)²/(2(m+1))` to the sum; hence `mJ/N→∞` under the hypotheses of thm:lag.
- **Hypotheses that matter:** those of thm:lag.
- **Dependencies:** thm:lag; parity coding.
- **Paper proof strategy:** Cauchy–Schwarz over run lengths.
- **Proof check:** A run of length `a` contributes ≥ `a(a+1)/2`; `Σa_i²≥(N−m)²/(m+1)`. Correct.
- **Lean:** none found.
- **Status:** Conditional (via thm:lag).
- **Unlocks / leverage:** motivation for Section 14.

### unlabeled remark near lines 1779–1781 — single-orbit obstruction at one window
- **Statement:** For `Q=1` and `q` with `0<s−pq<1/q`, `J=q²`, `H=2^J`, the word with cumulative counts `s_i=⌈is/q⌉` started in `[H,2H)` stays in `[H,20H]`, satisfies `x_{t+q}>x_t` and agrees in parity with its `q`-shift for `0≤t<N=J−q`; so the normalized sum has liminf ≥ 1/2 although `N/J→1`.
- **Hypotheses that matter:** finite family; the word need not continue past `J`.
- **Dependencies:** continued-fraction convergents of `p`; carry formula.
- **Paper proof strategy:** Direct estimates `0≤s_i−pi<2`, slopes in `[1,9)`, `C_i/3^{s_i}≤i/3`.
- **Proof check:** All inequalities re-derived; states ≤ `18H+3J<20H`. Numerically confirmed for `(q,s)=(3,2),(19,12),(84,53)`: all states in `[H,20H]`, strict increase at lag `q`, full parity agreement, normalized sums `0.50, 0.478, 0.494` (Python).
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** shows the duration hypothesis of thm:lag is necessary.

### unlabeled claim near lines 1784–1792 — effective instance `J=64` (and Lean scope sentence)
- **Statement:** For `Q=1`, `J=64`: if three successive rows are positive and ≤ `2^64`, every input in the two blocks is ≥ `2^58`, the counts are `40,41` and the residues mod `2^30` are `(170298243, 984804295, 1042741851)`, then exactly one triple qualifies: `(8780560539440286595, 5786989679856511943, 11442065482382244443)`. "WindowCertificate verifies existence and uniqueness…; ThreeWindows checks the finite forms, exceptional plane calculation and product mass conditional on an injection."
- **Hypotheses that matter:** as stated.
- **Dependencies:** none external.
- **Paper proof strategy:** Three integer linear forms (lattice reduction) exclude a short difference vector.
- **Proof check:** Independently re-verified in Python: the orbit of the first value gives the other two, counts 40 and 41, all inputs ≥ `2^58`, rows ≤ `2^64`, residues as stated.
- **Lean:** `ThreeWindows.unique_orbit_64` (`WindowCertificate.lean:100`): for integer `x` with `x≤2^64`, `O x 64≤2^64`, `O(O x 64)64≤2^64`, all 64 inputs of each block ≥ `2^58`, `visits=40`, `41`, and the three residues ⇒ the triple equals the displayed one. `ThreeWindows.witness_64` (`:116`, by `decide +kernel`): the displayed triple satisfies every hypothesis. Supporting: `short_vector_64` (`:16`), `address_64` (`:42`), `carry_floor` (`:70`), `strip_64` (`:89`). Statement matches the manuscript exactly (positivity follows from the floor). The scope sentence is accurate (`three_forms`, `exclude_plane`, `three_mass`).
- **Status:** Verified.
- **Unlocks / leverage:** an effective instance only; no asymptotic content.

### unlabeled computation near lines 1794–1799 — 30-bit and 26-bit exhaustive searches
- **Statement:** In the `J=64` example the two earlier 30-bit observations alone suffice. With only 26 bits at each earlier row (same counts and height conditions) there are six possible last values; agreement with the displayed last value modulo 2, 4, 8 leaves four, two, one.
- **Hypotheses that matter:** `Q=1`; same floors/caps/counts.
- **Dependencies:** finite computation (lattice enumeration + direct iteration; `experiments/window_history.cpp`).
- **Paper proof strategy:** Enumerate lattice points `(1408u, 3^40u−2^64v)` in the square of radius `1408·2^38`, test by iteration.
- **Proof check:** Reproduced with an independent pure-Python enumeration (`/tmp/claude-0/s/201949378022/scratchpad/aud3/t26.py`): 30 bits: 22,178 lattice points, exactly 1 history; 26 bits: 5,677,058 points, 145 first-row matches, exactly 6 histories with 6 distinct last values; mod 2/4/8 leaves 4/2/1. Agrees with `experiments/window_history_results.txt`.
- **Lean:** none (only the 30-bit three-row statement above is in Lean).
- **Status:** Paper-only (finite computation, independently reproduced; not kernel-checked).
- **Unlocks / leverage:** none.

### unlabeled computation near line 1801 — finite warning at `J=13`
- **Statement:** At `J=13`, starts `5385, 6185` give middle values `4315, 4955` and last values `3458, 3970`; both counts are eight in both histories and all three five-bit observations agree.
- **Hypotheses that matter:** `Q=1`.
- **Dependencies:** direct iteration.
- **Paper proof strategy:** computation.
- **Proof check:** Reproduced in Python: values and counts as stated; residues mod 32 agree `(9, 27, 2)`.
- **Lean:** none found.
- **Status:** Paper-only (finite computation, reproduced).
- **Unlocks / leverage:** shows the asymptotic threshold in thm:threeprefix is not small.

---

## Section 14 — "Parity mismatches without a height floor" (lines 1803–1945)

Notation: `x_t=T_Q^t x`, `y_t=T_Q^t y`, `m_N` = number of parity mismatches in `[0,N)`, `s_N` = number of common odd steps, `r=log2(3/2)=0.58496`, `p=log_3 2`.

### thm:mismatch — bounded-mismatch height inequality (lines 1812–1849)
- **Statement:** For fixed positive odd `Q`, every fixed `M` and `ε>0`: if `x,y` are positive, `x_N≠y_N` and `m_N≤M`, then `N − r·s_N ≤ log2(xy) + εN + O_{Q,M,ε}(1)`. No height condition after time 0; constant ineffective.
- **Hypotheses that matter:** positivity of both trajectories and of `Q` (used for `b_j≥1` and nonnegative carries); non-merging `x_N≠y_N` (used for `b_j=2` on blocks with `k_j→∞`); `M` fixed (finitely many block types after extraction).
- **Dependencies:** eq:scaledcarry; shared carry on common blocks; EXTERNAL: Schlickewei's p-adic Subspace Theorem in the form Evertse, Compositio Math. 53 (1984), Theorem 4, (17), with `S={∞,2,3}`.
- **Paper proof strategy:** By contradiction along `N→∞`. Cut the common history at mismatches and at isolated odd bits so that the block list is fixed; use integer coordinates `3^{s_N}x, 3^{s_N}y, Z_j=2^{t_j}3^{u_{j+1}}QC_j`. On a minimal rational subspace `V` choose an "early" coordinate basis for the places ∞,3 and a "late" greedy basis (including the boundary forms `X_j,Y_j`) for the place 2; a cut-by-cut rank count gives a 2-adic surplus `Σ b_j l_j` with `b_j=2` on blocks with unbounded odd count, and the Subspace Theorem contradicts minimality of `V`.
- **Proof check:** Re-derived every step. (i) `X_{j+1}=X_j+Z_j` on common blocks and `U↦3U+Z_j` on the odd side of a mismatch: correct. (ii) Cut count: for `t_j<t≤t_j+l_j`, early basis has `dim V−dim W` elements of time ≥ t, the late candidates of time ≥ t map onto `V*/W` and meet `W` in a space containing `X_{j+1},Y_{j+1}`; summing over integer cuts gives late−early ≥ `Σ b_j l_j`: correct. (iii) `b_j=2` when `k_j→∞`: from `a x'+b y'=0`, `3^{k_j}|x'−y'` and `v_3(x')=v_3(Q)` (since `C_j ≡ 2^{pos} mod 3`) one gets `3^{k_j−v_3(Q)} | a+b`, hence `a+b=0`, hence merging: correct. (iv) Product bound `≪ xy·2^{−N+r s_N}`: unbounded blocks cost `l_j+r k_j` against `2l_j`, zero runs cost 0 against `l_j`, single odd bits and mismatches cost `O_Q(1)` each with a fixed number of blocks: correct. (v) Reduction "failure ⇒ sequence with `N→∞` and `xy≤2^N`": correct because the excess is at most `N`. (vi) Norm `2^{O_Q(N)}`: correct. Dimension-one case of the Subspace step reduces to the product formula. No flaw found. I could not consult Evertse's paper (no network access to it), so the exact wording/normalisation of "Theorem 4, (17)" is unverified; the form needed is the standard one (integer points, independent rational forms at each place of a finite set `S`, product `<|x|^{-δ}` ⇒ finitely many proper rational subspaces).
- **Lean:** Only finite algebraic ingredients, all for `Q=1` (`O = scalarOrbit 1`): `AgreementBudget.same_carry` (`AgreementBudget.lean:12`: equal parities for `i<t` ⇒ equal `visits` and equal `carry`); `AgreementBudget.scaled_carry` (`:23`); `AgreementBudget.unit_output` (`:38`: after an odd step no state is divisible by 3) and `AgreementBudget.line_cost` (`:57`: common word of `t` steps with ≥1 odd step, different outputs, `A·O x t + B·O y t = 0`, `(A,B)≠0` ⇒ `3^visits ≤ |A+B|`) — this is step (iii) for `Q=1`; `AgreementBudget.cuts` (`:87`) and `AgreementBudget.total_gain` (`:107`: if for every cut `t<N` one has `#{i∈s: t<w_i}+g_t ≤ #{i∈r: t<v_i}` then `Σw+Σg ≤ Σv`) — step (ii)'s summation with the per-cut rank inequalities as explicit hypotheses. Not in Lean: the block decomposition, the linear forms, the rank count itself (`b_j`), general `Q` (incl. `v_3(Q)>0`), the Subspace Theorem and the limiting argument.
- **Status:** Conditional (on the p-adic Subspace Theorem; Lean proves only finite `Q=1` ingredients).
- **Unlocks / leverage:** eq:shortlag, cor:nofloor, cor:adaptivelag, the uniform form, cor:rotations, and the `n^{-ω(1)}` affinity statement in Section 16.

### eq:scaledcarry — carry size bound (lines 1823–1827)
- **Statement:** For the carry `C` of any word with length `l` and `k` ones (map `u↦(3^k u+QC)/2^l`): `C + 2^l ≤ 2^l (3/2)^k`.
- **Hypotheses that matter:** none (word-level; `C` does not depend on `Q`).
- **Dependencies:** recursion "append 0: `C` unchanged; append 1: `C↦3C+2^l`".
- **Paper proof strategy:** Induction on the word.
- **Proof check:** Verified by hand: zero step uses `(3/2)^k≥1`, one step is an equality of the two sides scaled by 3. Correct.
- **Lean:** `AgreementBudget.scaled_carry` (`AgreementBudget.lean:23`): `2^visits 1 x t * (carry x t + 2^t) ≤ 2^t * 3^visits 1 x t` for every integer `x` and `t`, where `PairedWindows.carry x t = 2^t·O x t − 3^visits·x` (`PairedWindows.lean:198`) is the carry of the `Q=1` parity word of `x`. Since every finite word is the `Q=1` parity prefix of some integer and the carry depends only on the word, this is the manuscript inequality (cleared of denominators). The accompanying sentence "on a common block the two maps have the same carry" is `AgreementBudget.same_carry` (`:12`), `Q=1` only.
- **Status:** Verified (inequality itself; the general-`Q` affine form of the block map that surrounds it is used only on paper).
- **Unlocks / leverage:** thm:mismatch, thm:localperiod (final carry bound).

### eq:shortlag — short intervals (lines 1852–1856)
- **Statement:** With `h_t=log2(max(x_t,y_t)+Q)` (so `h_t≥1`, `|h_{t+1}−h_t|≤1`): for each fixed `M`, all sufficiently long intervals `[a,b)` with distinct terminal states and at most `M` mismatches satisfy `b−a ≤ 5h_a`.
- **Hypotheses that matter:** threshold depends on `M` (and `Q`), ineffective.
- **Dependencies:** thm:mismatch.
- **Paper proof strategy:** Apply thm:mismatch from time `a` with `s≤b−a`, `log2(x_a y_a)≤2h_a`, and `2/(1−r)<5`.
- **Proof check:** `2/(1−r)=4.8188<5` (recomputed). If `b−a>5h_a` then `(b−a)(0.415−ε−0.4)<C`, bounding `b−a`; so the claim holds beyond a threshold. `|h_{t+1}−h_t|≤1` checked for both branches. Correct.
- **Lean:** none found.
- **Status:** Conditional (via thm:mismatch).
- **Unlocks / leverage:** cor:nofloor, cor:adaptivelag, uniform form.

### cor:nofloor — mismatch density under a height cap (lines 1858–1863)
- **Statement:** If `x_t,y_t≤2^J` for `t<N`, `x_N≠y_N`, `J→∞`, `N/J→∞`, then `m_N·J/N→∞`.
- **Hypotheses that matter:** positivity only; no lower bound on heights.
- **Dependencies:** eq:shortlag.
- **Paper proof strategy:** Each complete interval of `6J` steps has more than `M` mismatches for large `J`.
- **Proof check:** `h_a ≤ J+o(1)` so `6J>5h_a` for large `J`; gives `m_N ≥ (M+1)⌊N/6J⌋`. Correct.
- **Lean:** none found.
- **Status:** Conditional (via thm:mismatch).
- **Unlocks / leverage:** uniform statement for polynomially bounded heights (line 1887).

### cor:adaptivelag — mismatches against the reciprocal height sum (lines 1865–1879)
- **Statement:** For two fixed non-merging positive trajectories with `h_t→∞`: `m_N / Σ_{t<N} 1/h_t → ∞`. Hence `m_N/log N→∞` at each fixed nonzero lag on a nonrepeating positive trajectory, and `m_N log N/N→∞` under polynomial height growth.
- **Hypotheses that matter:** `h_t→∞` (automatic for a nonrepeating positive trajectory); fixed trajectories.
- **Dependencies:** eq:shortlag.
- **Paper proof strategy:** Split into ≤ `m_N/M+1` pieces with ≤ `M` mismatches; on each piece every suffix obeys `b−t≤5h_t`, so `1/h_t ≤ 11/(h_b+b−t)` and the piece contributes ≤ `11(log 11+log h_a−log h_b)`; telescope.
- **Proof check:** Verified each inequality (`h_b≤6h_t`, `h_b+b−t≤11h_t`, `1+(b−a)/h_b ≤ 11h_a/h_b`). The telescoped height term is ≤ `11 log h_{start}`, a constant; so `liminf m_N/Σ ≥ M/(11 ln 11)` for every `M`. Divergence of `Σ1/h_t` from `h_t≤h_0+t`. Correct.
- **Lean:** none found.
- **Status:** Conditional (via thm:mismatch).
- **Unlocks / leverage:** `γ^M=n^{-ω(1)}` remark in Section 16.

### unlabeled claims near lines 1881–1887 — uniform form for varying starts; periodic edits
- **Statement:** (a) If `N/h_0→∞` and `x_N≠y_N` then `m_N/log(N/h_0)→∞`. (b) On a fixed nonrepeating positive orbit compared with its shift by `1≤ℓ=o(N)`: `m_N/log(N/ℓ)→∞`. (c) Making the length-`(N+ℓ)` word `ℓ`-periodic by `d` bit edits forces `m_N≤2d`; so no period `ℓ≤N^{1−δ}` fits with `O(log N)` edits. (d) For polynomially bounded heights, `m_N log N/N→∞` uniformly for `1≤ℓ≤N`.
- **Hypotheses that matter:** (a) uniform over starts (uses uniformity of the constant in thm:mismatch in `x,y`).
- **Dependencies:** eq:shortlag, cor:nofloor.
- **Paper proof strategy:** Successive intervals `[a,12a)` from `a=max(⌈h_0⌉,a_M)`; each has length `11a>5h_a` because `h_a≤h_0+a≤2a`.
- **Proof check:** (a) number of complete intervals is `log_12(N/h_0)−O_M(1)`: correct. (b) `h_0=O_{x,Q}(1+ℓ)`: correct. (c) each edited bit enters at most two comparisons: correct. (d) needs heights polynomially bounded on `[0,2N)`; follows from cor:nofloor with `J=O(log N)`. Correct.
- **Lean:** none found.
- **Status:** Conditional (via thm:mismatch).
- **Unlocks / leverage:** cor:rotations.

### cor:rotations — rotation distance of primitive cycles (lines 1889–1898)
- **Statement:** For any family of primitive positive cycles of fixed `Q` with periods `n→∞`, the minimum Hamming distance between the parity word and a nonidentity cyclic shift, divided by `log n`, tends to infinity (shift may depend on the cycle).
- **Hypotheses that matter:** primitive (distinct states, so no merging); positive; fixed `Q`.
- **Dependencies:** uniform form (a) above (hence thm:mismatch, hence Subspace Theorem); EXTERNAL: Baker–Wüstholz (1993) lower bound for the nonzero linear form `n log 2 − s log 3` (any bound `≥ n^{-C}` suffices).
- **Paper proof strategy:** Cycle product gives `0<n log2−s log3≤Qn/(3u)`, so Baker gives least state `u≤n^{O_Q(1)}`. If some shift had `m_n=O(log n)`, start the comparison where the shifted/unshifted ratio is ≤1, follow to the least state: odd counts differ by ≤ `m_n/2`, log-corrections are ≤ `Q(1+log n)/3` by distinctness, so `h_0=O_Q(log n)` and the uniform form contradicts `m_n=O(log n)`.
- **Proof check:** Cycle identity and bound `Σ log(1+Q/(3x_i)) ≤ Qn/(3u)`: correct. Equal numbers of the two mismatch orientations over a period (same number of ones): correct. Harmonic bound over ≤ n distinct positive integers: correct. `N=n`, `N/h_0→∞`, `log(N/h_0)∼log n`: correct. No flaw found.
- **Lean:** none for the corollary. `TraceRatio.ratio_step`/`ratio_path` (`TraceRatio.lean:17,45`) prove a related but different finite fact (the ratio of the shifted coordinates `2x+q` grows by a factor ≤3 only at a directed mismatch); the manuscript proof does not use it. `RotationGap.*` concerns rotation numerators of split words and is not this corollary. The polynomial bound on `|n log 2 − s log 3|` is not formalized.
- **Status:** Conditional (Subspace Theorem and Baker–Wüstholz).
- **Unlocks / leverage:** none downstream in this range.

### unlabeled claim near line 1900 — scope of the Lean module `AgreementBudget`
- **Statement:** "The Lean module AgreementBudget proves the shared carry and its size bound, the rational-line obstruction for `Q=1` and the sum over cuts conditional on the individual cut bounds. The dimension count and the asymptotic arguments are paper proofs."
- **Hypotheses that matter:** —
- **Dependencies:** —
- **Paper proof strategy:** —
- **Proof check:** Compared with the Lean source: accurate. Precision: *all* statements in the module (not only the line obstruction) are for `Q=1` (`local notation "O" => scalarOrbit 1`).
- **Lean:** `same_carry`, `scaled_carry`, `unit_output`, `line_cost`, `cuts`, `total_gain` in `AgreementBudget.lean` (statements above).
- **Status:** Verified (the description of what Lean proves is accurate).
- **Unlocks / leverage:** —

### thm:drift — mean agreement under slowly changing heights (lines 1906–1943)
- **Statement:** Let `1≤x_t,y_t≤2^J` for `0≤t<N`, states distinct within each path, `x_t≠y_t` at each comparison, `J→∞`, `N/J→∞`. If for each `δ>0` only `o(N)` starts `t<N−J` have `max_{z=x,y} osc_{[t,t+J]} log2 z_i > δJ`, then `Σ_{t<N} v_2(y_t−x_t)=o(NJ)`.
- **Hypotheses that matter:** the oscillation hypothesis (without it the proof fails — acknowledged at line 1945); distinctness within each path (harmonic bound for log corrections); `x_t≠y_t`.
- **Dependencies:** thm:lag (successive-difference forms); positive normalized carry bound `QC/2^a ≤ Q·a·z_end/(3·min z)`; EXTERNAL: Subspace Theorem (Evertse 1984, Theorem 4).
- **Paper proof strategy:** For `K` rows spaced `2J` apart on a segment with oscillation `o(J)`, show `ΣP_i≤(2+o(1))J`. Varying exponent gaps `e_i=s_i−s_i'` are absorbed by duplicating coordinates over additive classes `A⊂B` with `|B|≤(1+η/2)|A|`; the Subspace Theorem gives a fixed relation, whose first occupied row yields `ux+vy=0` with `|u|,|v|≤2^{o(J)}`, and the agreement forces `u+v=0`, contradicting `x≠y`. Averaging over lists gives `2/K`.
- **Proof check:** Re-derived: pigeonhole on levels (`(1+η/2)^L>(L+1)^l`), injectivity of `a↦b_i(a)`; 2-adic form `X_{ia}−3^{a+e_i−b_i(a)}Y_{i,b_i(a)}=2^{t_i−t_1}3^{R+a+s_i}(x_i^*−y_i^*)`; product exponent `(|A|+|B|)J−|A|ΣP_i+o(J) ≤ −|A|ηJ/2`; first-row reduction modulo `2^{2J}` and equality by size; `u≠0` or `v≠0` by unbounded separation of class representatives; `v_2(x_i^*)=o(J)`; list averaging with `o(N)` bad list starts (union bound over `2K` windows) and `O(KJ)` discarded positions. The carry bound was re-derived (each odd input contributes `(Q/2)`·suffix slope ≤ `(Q/3) z_end/min z`). No flaw found.
- **Lean:** none for the theorem. Ingredients only: `ThreeWindows.carry_floor` (`WindowCertificate.lean:70`: `3·h·carry x t ≤ t·2^t·O x t` when `h ≤ O x i` for `i<t`), which is the normalized carry bound for `Q=1`; `scalar_distortion` (`Contraction.lean:111`: for an injective segment, `2^n·W(x_n) ≤ 3^visits·W(x)·2^{3652|q|+1}`), a length-uniform form of the "log multiplier vs. actual growth" estimate (stronger than the `O_Q(log)` used on paper).
- **Status:** Conditional (Subspace Theorem; Lean has two elementary ingredients only).
- **Unlocks / leverage:** none downstream in this range.

### unlabeled example near line 1945 — `log2 x_t = t^θ(1+o(1))`
- **Statement:** For a hypothetical trajectory with `log2 x_t=t^θ(1+o(1))`, `0<θ<1`, the oscillation hypothesis of thm:drift holds on `[N,2N]` against any shift ≤ `N` with `J=⌈2(3N)^θ⌉`.
- **Hypotheses that matter:** existence of such a trajectory is not asserted.
- **Dependencies:** thm:drift.
- **Paper proof strategy:** Stated without proof.
- **Proof check:** States up to time `3N` have `log2 ≤ (3N)^θ(1+o(1)) ≤ J`; oscillation on a window of length `J` is `o(N^θ)+O(N^{2θ−1})=o(J)`; `N/J→∞`. Correct.
- **Lean:** none found.
- **Status:** Paper-only (elementary verification of a hypothesis; any conclusion drawn from it is Conditional via thm:drift).
- **Unlocks / leverage:** none.

---

## Section 15 — "Rigidity of paired projective windows" (lines 1947–2513)

Setting (from the earlier single-even-run section): raw odd state `n=6x+1`; complete run `C_a: z=(3^a x+3^{a−1}−2^{a−1})/2^{a+1}`; contraction `A=C_1: z=3x/4`; an expanding word is a concatenation of runs with all labels `a_i≥2`, map `M(x)=(Nx+c)/D`, `N=3^S`, `D=2^K`, `K=S+r`, shift `p=c/(N−D)=m/q`. Lean searches for this section: I grepped every module of `lean/ColoredCarry` for `projective`, `paired`, `content`, `valley`, `peak`, `grammar`, `padicVal`, `progression`, `geometric`, `repeat`, `copy`, `Matveev`, `unit`; apart from the raw-coordinate valley lemmas cited below, nothing in this section has a Lean counterpart.

### unlabeled claims near lines 1949–1969 — shift range, coprimality, and the exact clocks table
- **Statement:** For a maximal expanding word: `p∈(1/3,1]`, and `c,m,q` are prime to six. With valley `y` after `A^u`, peak `z=M(y)` before `A^v` (maximal contractions flanked by expanding runs), `r_y=y/p`, `r_z=−z/p−1` written `a/b` in lowest terms: `v_3(a)=u, v_2(a+b)=K` for `r_y` and `v_3(a)=S, v_2(a+b)=2v` for `r_z`.
- **Hypotheses that matter:** fully flanked: the contraction input is `2 mod 3` and its output is odd; `u,v≥1`.
- **Dependencies:** `D(qz+m)=N(qy+m)`; sparse carry identity (for `gcd(c,6)=1`).
- **Paper proof strategy:** `v_3(y)=u`, `v_2(z)=2v` from the flanking residues; the identity transfers the other two valuations; reduction of fractions loses no factor 2 or 3.
- **Proof check:** Shift of `C_a` is `(3^{a−1}−2^{a−1})/(3^a−2^{a+1})∈(1/3,1]` and the shift of a concatenation is a convex combination of the shifts: correct. `c≡−D (mod 3)` and `c` odd from the sparse identity; `N−D` prime to six: correct. Clock table re-derived (`qy+m` prime to 3 because `3|y`; `qz+m` odd because `z` even): correct.
- **Lean:** raw-coordinate ingredients only (namespace `ColoredCarry.Valley`): `valley_residue` (`Valley.lean:47`): `4^u·y=3^u·z`, `z%3=2`, `y%2=1` ⇒ `∃t, y=3^u t ∧ z=4^u t ∧ t%6=5`, and `5·3^u≤y` (gives `v_3(y)=u`, `v_2(z)=2u` for one contraction); `endpoints` (`:31`); `complete_run` (`ValleyTrace.lean:28`): `2^{a+1}·O x (a+1)=3^a x+3^a−2^a` (raw form of `C_a`); `expansion_bounds` (`:38`) and `carry_compose` (`:57`): the raw shift bound `N−D ≤ c ≤ 5(N−D)` is preserved under composition (equivalent to `p∈[1/3,1]` in normalized coordinates; the strict lower bound is not stated). No Lean statement about `r_y, r_z`, the clock table, or `gcd(c,6)=1`.
- **Status:** Partial.
- **Unlocks / leverage:** every later claim of the section (carry content, determinant, three-copy exclusion, packing bound).

### unlabeled thm near line 1971 — Paired-window carry content (lines 1971–2005)
- **Statement:** Two integral windows of consecutive fully flanked maximal expanding stretches with the same sequence of paired coordinates differ on normalized endpoints and carries by a common positive rational `λ=h/k` (lowest terms). If the endpoints differ then `h,k≥5`, both prime to six, `k` divides the gcd of the carries of the first window and `h` that of the second; a window with carry content one has no distinct integral realization. If a nonempty record occurs `L≥2` consecutive times (nonperiodic orbit, or distinct starts on a primitive cycle): `k^{L−1}|g_0`, `h^{L−1}|g_{L−1}`, `min(g_0,g_{L−1})≥5^{L−1}`.
- **Hypotheses that matter:** fully flanked single-even hypotheses; identical paired coordinates; distinct states.
- **Dependencies:** exact clocks; shift range `(1/3,1]`; `gcd(c,6)=1`.
- **Paper proof strategy:** Clocks fix `S,K,v`; endpoint ratios `z/y=(−r_z−1)/r_y` and contraction ratios are fixed, so corresponding endpoints, carries `Dz−Ny` and shifts scale by one `λ`; `λ∈(1/3,3)` and coprimality to 6 give `h,k≥5`.
- **Proof check:** If `k=1` then `λ=h≥5>3`; if `h=1` then `λ≤1/5<1/3`: correct. For `L` copies the carries are `λ^j c`; integrality with `gcd(h,k)=1` gives the divisibilities. Correct. No flaw found.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** determinant analysis, finiteness theorem, three-copy theorem.

### unlabeled claims near lines 2007–2018 — minimal cyclic period; coordinate non-injectivity example
- **Statement:** (a) A primitive cycle of `b` expansion/contraction circuits has a paired record of minimal cyclic period `b`. (b) `C_3C_2` and `C_2C_3` (carries `61, 67`, `N=243`, `D=128`) have fully flanked integral realizations with valleys `9209841, 10115727`, peaks `17484308, 19204076`, both giving the pair `(17362815, −32962221)`; scalar seeds `65492203`, `47956039` with run labels `(2,1,3,2,1,2)`, `(3,1,2,3,1,3)`, all even runs of length one.
- **Hypotheses that matter:** —
- **Dependencies:** carry content theorem for (a).
- **Paper proof strategy:** A smaller period gives `λ^{b/d}=1`, `λ>0`, so identical states.
- **Proof check:** (a) correct. (b) reproduced in Python: carries 61 and 67, the stated valleys/peaks, common pair `(17362815, −32962221)`, clocks `v_3=1, v_2=7, v_3=5, v_2=2`, and both seeds have exactly the stated run labels with single even steps.
- **Lean:** none found.
- **Status:** Paper-only (example independently reproduced).
- **Unlocks / leverage:** shows individual projective coordinates are not injective.

### unlabeled computation near lines 2018–2022 — BigInt collision search
- **Statement:** A search of seeds `1..10^6` found no distinct-value coordinate collision within a single seed's orbit among 116775 qualifying visits, and one cross-seed peak collision among 3152 classes.
- **Hypotheses that matter:** —
- **Dependencies:** repository script `experiments/projective_orbit_collisions.js`.
- **Paper proof strategy:** computation.
- **Proof check:** Not re-run in this audit (JavaScript; I restricted myself to Python). The two numbers match the recorded output `experiments/projective_orbit_collisions_results.json` (`interfaces: 116775`, `globalClasses: 3152`). The manuscript itself says these observations exclude nothing.
- **Lean:** none.
- **Status:** Conditional (on a repository computation not re-run in this audit).
- **Unlocks / leverage:** none.

### unlabeled claims near lines 2023–2039 — unbounded carry content of adjacent heterogeneous expansions
- **Statement:** For `j=m+1`, `k=2m+1` the carries of `C_jC_k` and `C_kC_j` have gcd exactly `3^m−2^m` (each is a multiple, their difference is `±3^{j−1}2^{j−1}(3^{k−j}−2^{k−j})`, both prime to six). The label sequence `(2,1,j,k,1,k,j,1,2)` is realizable (unique residue modulo the total dyadic denominator; integrality of the final endpoint implies that of earlier ones; `3^{a−1}(3x+1)=2^{a−1}(4z+1)` certifies exact run lengths), and a second residue modulo `3^m−2^m` makes the central valley and all later central endpoints divisible by `3^m−2^m`.
- **Hypotheses that matter:** adjacent stretches only, not repeated records.
- **Dependencies:** composition law `c_{UV}=N_Vc_U+D_Uc_V`.
- **Paper proof strategy:** Direct algebra and CRT.
- **Proof check:** Algebra checked; gcd and difference formula verified numerically for `m=1..8`. Realizability verified numerically for `m=1..6` (Python `t9.py`): the constructed seed `6x+1` has exactly the run labels `(2,1,j,k,1,k,j,1,2)` with single even steps, and the central valley, peak, next valley and next peak are all divisible by `3^m−2^m`. Integrality-propagation argument is correct (`D_1 | N_r(N_1x+c_1)` with `N_r` odd).
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** shows no height-independent bound on carry content exists; motivates the determinant analysis.

### unlabeled claims near lines 2041–2060 — determinant of two consecutive distinct realizations
- **Statement:** For two consecutive distinct realizations of one paired record with `c=kg`, `c'=hg`, `g=gcd(c,c')`, `N=3^S`, `D=2^K`, `A_0=3^v`, `B_0=4^v`: `Δ=B_0Dh−A_0Nk>0`, `Δy=A_0k²g`, `gcd(Δ,6hk)=1`, so `Δ|g`; with `t=g/Δ` the five endpoints are `(A_0k²t, B_0hkt, A_0hkt, B_0h²t, A_0h²t)`; `t` is prime to six and `≡2 mod 3`, so `t≥5`, `Δ≤g/5`, and the gcd of the endpoints is `t`. Only the least `v` with `Δ>0` can qualify because `Δ(v+1)=3Δ(v)+4^vDh>N>g`.
- **Hypotheses that matter:** single-stretch record; fully flanked (second peak `≡2 mod 3`).
- **Dependencies:** carry content theorem; `c<N`.
- **Paper proof strategy:** Eliminate between `z=(Ny+c)/D` and `y'=A_0z/B_0=(h/k)y`.
- **Proof check:** `A_0k(Ny+c)=B_0Dhy` gives `Δy=A_0k²g`; reduction mod 2, 3 and primes of `h`, `k` gives coprimality; endpoints follow from scaling by `h/k`; `B_0h²t≡t (mod 3)` so `t≡2`; `4^vDh>3^vNk≥N>c≥g`. Correct.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** logarithmic separation; effective theorems; the exhaustive check.

### unlabeled computation near lines 2060–2067 — exhaustive determinant check for `S≤20`
- **Statement:** Among `10945` expanding words with `S≤20`, `6325776` ordered pairs of distinct carries with common clocks were compared; no positive determinant was even ≤ `g`. Hence no consecutive distinct copies of a single paired record of that complexity, at any height.
- **Hypotheses that matter:** single-stretch records with `S≤20` only.
- **Dependencies:** determinant criterion `Δ≤g/5` (least `v`).
- **Paper proof strategy:** exact enumeration.
- **Proof check:** Reproduced independently in Python (`t4.py`): 10,945 words, 100 clock classes, 6,325,776 ordered pairs, no duplicate carries in a class, least positive `Δ` never ≤ `g` (minimum `Δ/g=3809` at `S=5`, carries 61, 67, `v=2`).
- **Lean:** none.
- **Status:** Paper-only (finite computation, independently reproduced; not kernel-checked).
- **Unlocks / leverage:** none beyond the stated exclusion.

### unlabeled claims near lines 2069–2084 — logarithmic separation of consecutive records
- **Statement:** With `λ=h/k=c'/c`, `R=A_0N/(B_0D)`, `e=|λ−1|`, `d=Δ/(A_0Nk)`: `0<d≤g²/(5A_0Nc)≤e²/(5A_0)`, `λ=R(1+d)`; `d<1/5`, `R>1/4`, `v<2S+5`, `K+2v<12S`; for `e≤1/2`, `|log R|≤3e` and `|R−1|≤2e`; by Lagarias (2009) Lemma 2.2(i), `|log R|>1/(1200(12S)^{14})`; hence `e>1/(3600(12S)^{14})`.
- **Hypotheses that matter:** determinant condition of the previous entry.
- **Dependencies:** EXTERNAL: an explicit irrationality measure for `log_3 2` (Lagarias, J. London Math. Soc. 79 (2009), Lemma 2.2(i), which rests on Rhin's bound) applied to the linear form `(S+v)log 3−(K+2v)log 2` with coefficients `<12S`.
- **Paper proof strategy:** Elementary inequalities plus the external measure.
- **Proof check:** All elementary steps re-derived: `g≤|c'−c|`, `c<N`; `R=λ/(1+d)>5/18>1/4`; `(4/3)^v<4(3/2)^S<(4/3)^{2S+5}`; `K<1.585S` so `K+2v<12S` for `S≥2`; `|log R|≤1.42e`, `|R−1|≤e+d≤2e`. Correct. I could not consult Lagarias's paper (arxiv.org unreachable from this environment), so the exact constants `1200` and exponent `14` of Lemma 2.2(i) and their conversion to this linear form are unverified by me.
- **Lean:** none found.
- **Status:** Conditional (Lagarias Lemma 2.2(i) / Rhin's irrationality measure).
- **Unlocks / leverage:** shared-prefix bound, the `S≥1100` exclusion, two-label exclusion.

### unlabeled claims near lines 2086–2091 — shared expanding prefix
- **Statement:** If the two words share an expanding prefix of slope `P` (full slope `W=N/D`), their normalized carries differ by ≤ `(2/3)(1/P−1/W)`, so `e≤2/P`; consequently `P<7200(12S)^{14}` and the shared prefix has `O(log S)` odd steps.
- **Hypotheses that matter:** as above.
- **Dependencies:** composition law; suffix shifts in `(1/3,1]`; previous entry for the conclusion.
- **Paper proof strategy:** `c/N=c_U/N_U+(1/P)·p_V(1−P/W)`.
- **Proof check:** Difference is `(1/P−1/W)|p_V−p_V'|<(2/3)(1/P−1/W)`; `c/N>(1−1/W)/3`; `e≤2(1/P−1/W)/(1−1/W)≤2/P` since `P≥1`. Every run has slope ≥ `1.06^a`, giving `O(log S)` odd steps. Correct.
- **Lean:** none found.
- **Status:** Conditional (the inequality `e≤2/P` is elementary paper-only; the conclusion uses the external measure).
- **Unlocks / leverage:** restricts consecutive records to pairs of words that diverge early.

### unlabeled claims near lines 2093–2103 — large first labels: exclusion for `S≥1100` and finite certificate
- **Statement:** If both first labels are ≥ `a≥4` then `e≤9(2/3)^a`. With `a=⌈S/3⌉` every `S≥1100` is excluded (exact comparisons at `1100,1101,1102` and induction in steps of 3). For `24≤S<1100` the necessary `|R−1|≤18(2/3)^a` is checked at the two contraction lengths straddling `R=1` for every admissible label count; the certificate checks `202109` clock groups and the largest surviving `S` is 60.
- **Hypotheses that matter:** both first labels ≥ `⌈S/3⌉` (a restricted class of pairs).
- **Dependencies:** logarithmic separation (external measure); finite computation.
- **Paper proof strategy:** Shift formula for a first label of slope `R_a=3^a/2^{a+1}` plus the suffix shift bound.
- **Proof check:** `e≤9(2/3)^a` re-derived (needs first-label slope ≥ 2, i.e. `a≥4`). `9(2/3)^{⌈S/3⌉}<1/(3600(12S)^{14})` holds for all `S` in `[1054,5000)` (Python), and the step-3 induction is valid (`(2/3)·((S+3)/S)^{14}<1` for `S≥1100`). The straddling test is a correct existence test because `R` is monotone in `v`. Certificate reproduced independently (`t9.py`): exactly 202,109 `(S,r)` groups, largest surviving `S=60`. Note what this does and does not give: for pairs with both first labels ≥ `⌈S/3⌉` it excludes `S≥61`; multi-label pairs with `21≤S≤60` in this class are not excluded by this step (and `S≤20` single-stretch records are covered by the exhaustive determinant check). (Minor: a comment in `repeated_prefix_gap.py` says `27(2/3)^a` where code and manuscript use `9`/`18`; harmless.)
- **Lean:** none found.
- **Status:** Conditional (Lagarias/Rhin measure; finite certificate reproduced but not kernel-checked).
- **Unlocks / leverage:** two-label exclusion.

### unlabeled claims near lines 2105–2119 — two-label words
- **Statement:** For words `(j,S−j)` the carry is `3^{S−1}−2^S+3^{S−j−1}2^{j−1}`; for `S≥6` and both first labels ≥ `a`, `e≤(2/3)^a`. With the sharper slope test only 21 finite groups need determinant checks (1890 ordered pairs); none has `0<5Δ≤g`. Hence no consecutive distinct paired-record repetitions for two-label motifs with both first labels ≥ `⌈S/3⌉`, at any scale; in particular the reversal family above has no such recurrence.
- **Hypotheses that matter:** two labels, both first labels ≥ `⌈S/3⌉`.
- **Dependencies:** sparse carry identity; logarithmic separation (external); finite computation.
- **Paper proof strategy:** explicit carry, slope test, determinant test at the least `v`.
- **Proof check:** Carry formula is the `r=2` case of the sparse identity. `e≤(2/3)^a` confirmed (holds already for `S≥5`). With the two-label bound the analytic cutoff is `S≥1036`. The surviving `S` values are `5..22, 24, 26, 29` (21 groups) and `Σ n(n−1)` over them, `n=S−1−max(2,⌈S/3⌉)`, is 1890 (hand-summed), matching the manuscript; my independent determinant sweep over these groups (and a wider one with a different grouping, 2,248 ordered pairs) finds no pair with `5Δ≤g`. The reversal family has `S=3m+2` and first labels `m+1, 2m+1 ≥ ⌈S/3⌉`: covered.
- **Lean:** none found (the manuscript says so: "not Lean").
- **Status:** Conditional (external Diophantine bound plus an executed finite check).
- **Unlocks / leverage:** none further.

### unlabeled claims near lines 2121–2159 — S-unit expansion of compressed carries and the lower bound
- **Statement:** For a same-clock pair `M,M'` with repeat-compressed presentations of combined budget `J`, `P=∏N_j`, `Q=∏(N_j−D_j)` (`0<Q<P≤N²`): `Qc=Σ_j (Q/(N_j−D_j))c_j(E_{j−1}−E_j)` is a sum of `{2,3}`-units with a number of terms bounded by `J` and exactly one odd term `PN/3`. For `X` a positive power of 3 and `Y` a positive power of 2: `|Yc'−Xc|≥C_{J,ε}(XN)^{1−ε}N^{−2ε}`. For a consecutive distinct record (`X=3^vN`, `Y=4^vD`): `v>S/6−4` and `(Yc'−Xc)/gcd(c,c')²≥C_JN^{1/12}` (with `ε=1/50`); so only finitely many clock sizes meet `Δ≤g/5` at fixed budget.
- **Hypotheses that matter:** fixed budget `J` (constants ineffective and not uniform in `J`).
- **Dependencies:** EXTERNAL: Evertse's S-unit inequality (Compositio Math. 53 (1984), Theorem 2): a nondegenerate sum of a bounded number of integer `{2,3}`-units is ≥ `C·(largest term)^{1−ε}`.
- **Paper proof strategy:** Geometric-series formula for power blocks; parity isolates one odd monomial, which survives deletion of vanishing subsums.
- **Proof check:** Block formula verified (`c_{U^t}=c_U(N_U^t−D_U^t)/(N_U−D_U)`, `E_0=N`, `E_r=D`). Unique odd term: the odd monomial `N_j/3` of a base carry, the choice `N_i` in every binomial, and `E_0=N` (only for the first block): correct. A vanishing subsum cannot contain the unique odd term. Bound: `|Q(Yc'−Xc)|≥C(XNP/3)^{1−ε}`, divide by `Q<P≤N²`: correct. `(4/3)^v>(N/D)/3>(4/3)^{S/6}/3` since `K≤3S/2`; exponent `0.98/6−4/50=1/12` exactly. Correct. Exact numbering/wording of Evertse's theorem not checked against the source.
- **Lean:** none found.
- **Status:** Conditional (Evertse's S-unit theorem; ineffective).
- **Unlocks / leverage:** finiteness theorem.

### unlabeled thm near line 2161 — Finiteness for repeated compressed windows (lines 2161–2204)
- **Statement:** For each fixed `J`, among consecutive distinct copies of identical paired projective windows (fully flanked single-even hypotheses) whose total repeat-compressed budget is ≤ `J`, only finitely many integer initial states realize such a repetition.
- **Hypotheses that matter:** fixed budget; ineffective.
- **Dependencies:** S-unit lower bound (previous entry); periodic-shadow divisibility `D_U^t | qx+m`; carry content theorem.
- **Paper proof strategy:** Upper bound `H≤C'X^{4ε}` for the minimal valley from the distortion `λ/(X/Y)−1≤(2^b−1)/H` and the S-unit bound; lower bound `H≥X^δ/8` by tracking logarithmic height `L(x)=log2(6x+2)` through at most `J` compressed blocks and `J` contraction clusters (`T≤C_J^*L(H)`); choose `ε=δ/8`.
- **Proof check:** `F_i=Yc_i'−Xc_i=Xc_i(λY/X−1)`; `H≤(2^b/C)(XN_i)^εN_i^{2ε}≤C'X^{4ε}`. Height tracking: `a≤L(x)`, `L(x')≤3L(x)`, `S_U≤3^ℓL(x)`, `tS_U≤(2·3^ℓ+1)L(x)`, end height ≤ `(1+2F_ℓ)L(x)`, `v≤L(z)/2`, hence `T≤J(F_J+1)G_J^JL(H)`; `log2X≤1.585C^*L(H)` gives `6H+2≥X^δ` and `H≥X^δ/8`. Then `X^{δ/2}≤8C'`. Uniqueness of the start from the affine relation since `λ≠X/Y`. The rotated window does not split a compressed block (valleys are stretch boundaries). No flaw found.
- **Lean:** none found.
- **Status:** Conditional (Evertse's S-unit theorem; ineffective).
- **Unlocks / leverage:** made effective by the two Matveev-based theorems below.

### unlabeled computation near lines 2208–2212 — two-label sweep through `S=100`
- **Statement:** An explicit two-label sweep through `S=100` covers `304192` ordered pairs with no qualifying determinants.
- **Hypotheses that matter:** —
- **Dependencies:** determinant criterion.
- **Paper proof strategy:** computation.
- **Proof check:** Reproduced in Python (`t10.py`): `Σ_{S=4}^{100}(S−3)(S−4)=304,192` ordered pairs; none has `5Δ≤g` at the least positive-determinant `v`.
- **Lean:** none.
- **Status:** Paper-only (finite computation, independently reproduced).
- **Unlocks / leverage:** none.

### unlabeled claims near lines 2214–2231 — sparse carry identity and ternary valuation of carry differences
- **Statement:** For the clock class `(S,r)`, `K=S+r`, `P_i=Σ_{j≤i}a_j`: `c_w=3^{S−1}−2^{K−2}+Σ_{i=1}^{r−1}2^{P_i+i−2}3^{S−P_i−1}`. If distinct same-clock words share a longest suffix of odd count `T` and the preceding unequal labels are `a,a'`, then `v_3(c_w−c_{w'})=T+min(a,a')−1`.
- **Hypotheses that matter:** same `(S,r)`; labels ≥ 2.
- **Dependencies:** composition law for carries.
- **Paper proof strategy:** Telescoping composition; the cut before the unequal labels gives the unique term of least valuation.
- **Proof check:** Identity re-derived by telescoping `Σ_i(G_{i−1}−(3/4)G_i)` with `G_i=2^{P_i+i}3^{S−P_i−1}`. Valuation formula: later cuts coincide, the cut before the unequal labels is internal in both words (same `S` and same `r`), earlier cuts have strictly larger valuation. Correct. Numerically: identity on all 10,945 words with `S≤20`, valuation formula on 192,495 pairs through `S=17`.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** HIGH — two-child property, AP/GP-freeness, three-copy theorem, packing bound, sparse-prefix truncations, S-unit expansion.

### unlabeled claims near lines 2233–2247 — two-child ternary tree; no 3-term AP or GP of same-clock carries
- **Statement:** No three distinct same-clock carries have all three pairwise difference valuations equal; equivalently each occupied residue mod `3^e` has at most two occupied lifts mod `3^{e+1}`. The carries contain no nonconstant three-term arithmetic progression and no nonconstant three-term geometric progression.
- **Hypotheses that matter:** fixed clock class `(S,r)`.
- **Dependencies:** valuation formula; `c≡−D (mod 3)`.
- **Paper proof strategy:** Case analysis on the three labels preceding the common suffix; AP differences `d,d,2d`; GP differences `c(λ−1), cλ(λ−1), c(λ−1)(λ+1)` with `λ≡1 (mod 3)`.
- **Proof check:** Both cases of the label analysis verified; `c≡−D (mod 3)` from the identity; in a GP all three differences have valuation `v_3(λ−1)`. Correct. Numerically: max 2 children through `S=20`; 3,162,888 increasing pairs with no AP/GP third member.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** three-copy theorem; packing bound.

### unlabeled thm near line 2249 — No three consecutive distinct paired copies (lines 2249–2264)
- **Statement:** Under the fully flanked single-even hypotheses a positive scalar trajectory cannot contain three consecutive copies of the same nonempty paired projective window at three distinct starting states (no bound on the number or lengths of words or contractions).
- **Hypotheses that matter:** fully flanked single-even-run hypotheses; identical paired record in all three copies; distinct starts.
- **Dependencies:** carry content theorem (common scale `λ≠1`); GP-freeness.
- **Paper proof strategy:** Corresponding carries in the three copies are `c, λc, λ²c` with the same clocks: a nonconstant GP of same-clock carries.
- **Proof check:** Clocks fix `(S,K)` hence the class `(S,r)`; carries scale with endpoints; `λ≠1` by distinctness. Correct. Unconditional and elementary.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** supersedes the exponential content restriction for `L≥3`; a self-contained elementary theorem that would be a natural formalization target.

### unlabeled claim near lines 2266–2284 — packing bound for realizations of one record
- **Statement:** The initial valleys of realizations (even nonconsecutive) of a fixed paired record inherit the two-child ternary property; with incoming contraction clock `u`, any half-open interval of width `L≥1` contains at most `2^{max(0,⌈log_3(L/3^u)⌉)}` such valleys.
- **Hypotheses that matter:** per-record bound only.
- **Dependencies:** two-child property; `y=r_y·c/(N−D)`; `v_3(y)=u`.
- **Paper proof strategy:** After division by `3^u`, integers in the interval are distinct modulo `3^e`, `e=⌈log_3(L/3^u)⌉`, and a two-child tree has ≤ `2^e` nodes at depth `e`.
- **Proof check:** Scaling by the fixed rational `r_y/(N−D)` shifts all 3-adic valuations uniformly, so the property transfers. Correct.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none further in this range.

### unlabeled computation near lines 2286–2295 — finite checks of the carry tree; raw counterexample
- **Statement:** `ternary_carry_trie.py` checked 10945 words through `S=20`, 63935 occupied trie vertices, 192495 pair valuations through `S=17`, 3162888 increasing pairs for an arithmetic or geometric third member, no failures. The raw binary carries of `01100, 10001, 00101` are `10, 19, 28` (an AP, all with two odd steps).
- **Hypotheses that matter:** —
- **Dependencies:** —
- **Paper proof strategy:** computation.
- **Proof check:** All five numbers reproduced independently in Python (`t5.py`, `t10.py`), including 63,935 vertices (convention: residues mod `3^t`, `t<S`, summed over classes). Raw carries 10, 19, 28 confirmed.
- **Lean:** none.
- **Status:** Paper-only (finite computation, independently reproduced).
- **Unlocks / leverage:** none.

### unlabeled claims near lines 2297–2340 — sparse-prefix truncations and the Matveev step
- **Statement:** `f_w=c_w/3^S=1/3−2^{S+r}/(4·3^S)+Σ2^{P_i+i−2}/3^{P_i+1}`. For consecutive entries `T<u` of the ordered union of cut counts and the truncation `f_w(T)`: `1/3≤f_w(T)<1`, `|f_w−f_w(T)|≤q_0^u` (`q_0=√(8/9)`), `|λ_T−λ|<12q_0^u`, `|v_3(λ_T)|≤T`, `h(λ_T)≤(T+1)log 3`, `λ_T≠3^a/2^d` for `a>T`. Matveev gives `log|λ_T2^d3^{−a}−1|>−10^{12}(T+1)(1+log B)`. For a consecutive single-motif pair `|λ_T/R−1|<65exp(−u/20)`, so `u+1<10^{14}(T+1)(1+log(12S))` and `S+1≤[10^{14}(1+log(12S))]^{2r−1}`.
- **Hypotheses that matter:** consecutive single-motif pair (determinant condition).
- **Dependencies:** sparse carry identity; determinant bounds; EXTERNAL: Matveev's theorem (real case, three rational numbers), as quoted in García Lomelí–Hernández Hernández, INTEGERS 18 (2018) A84, Theorem 4.
- **Paper proof strategy:** Truncate the sparse expansion, compare `λ_T` with `R`, and iterate the Matveev inequality across the ≤ `2r−1` cut intervals.
- **Proof check:** Omitted positive terms ≤ `q_0^{P_i}/12` with spacing ≥ 2 sum to ≤ `0.75q_0^u`; terminal term ≤ `q_0^S/4`; opposite signs give `≤q_0^u`. `|λ_T−λ|≤3q_0^u+9q_0^u`. Matveev constant: `1.4·30^6·3^{4.5}=1.432·10^{11}`, times `A_1A_2A_3=1·2·2(T+1)` gives `5.73·10^{11}(T+1)<10^{12}(T+1)`: correct for the standard statement. `48q_0^u+(1/5)·81·3^{−u/6}<65e^{−u/20}`: correct. Iteration and the count `2r−1` of intervals: correct. I could not open the INTEGERS paper, so the quoted form of Matveev's theorem is taken from memory of the standard statement.
- **Lean:** none found.
- **Status:** Conditional (Matveev's theorem).
- **Unlocks / leverage:** effective expanded-complexity theorem.

### unlabeled thm near line 2342 — Effective expanded-complexity bound (lines 2342–2394)
- **Statement:** If two consecutive copies of an identical nonempty paired window occur at distinct states (fully flanked single-even hypotheses), with `b` expanding stretches per copy, total odd count `S` and maximal expanded label count `r` per stretch, then `1+S/b≤[10^{14}4^b(1+log(16S))]^{2r−1}`; with `d=2r−1`, `S<(10^{17}4^b(b+1)²d²)^d`.
- **Hypotheses that matter:** as stated; effective.
- **Dependencies:** previous entry (Matveev); contraction outputs ≥ `5·3^v`; carry content theorem.
- **Paper proof strategy:** Bound the total distortion `δ=λ/R−1` by following the rotated window from the minimal valley (`U≤C_b log_3(λH/5)`, `C_b<2^b`), then apply the truncation/Matveev iteration to a stretch with `S_i≥S/b`.
- **Proof check:** `1/(3·2^b)<R<3`; `S/6−4<U<2S+5+3b`; exponents `<16S` (`S≥2`); recursion `P_new≤(log_34)P+log_3(λH/5)`, `C_b=Σ_{j<b}(log_34)^j<2^b` (checked for all `b`); `H>(5/3)3^{U/2^b}`; `δ<6·2^b e^{−S/(6·2^b)}`; `|λ_T/R−1|<(36+6)·2^b e^{−u/(20·2^b)}`; nonvanishing by `v_3`; `u+1<L_b(T+1)`. Cutoff: `1+log(16S_0)<(57+4b)d²` and `1000(b+1)²≥b(57+4b)` give `S_0^{1/d}>bL_b(S_0)`; monotonicity of `S^{1/d}/(1+log16S)` beyond `S_0`. All constants confirmed. No flaw found.
- **Lean:** only `Valley.valley_residue` (`Valley.lean:47`) for "every contraction output is ≥ `5·3^v`". Nothing else.
- **Status:** Conditional (Matveev's theorem).
- **Unlocks / leverage:** `r=Ω(log S/log log S)` at fixed `b`; effective finite search (not enumerated).

### unlabeled claims near lines 2395–2408 — consequences of the expanded-complexity bound
- **Statement:** For fixed `b`, `r=Ω(log S/log log S)` along unbounded scales; with `b` varying the total expanded label count is `Ω(√log S)`; at fixed `b,r` there is an effective finite search, with at most one starting valley per presentation; the residual range has not been enumerated.
- **Hypotheses that matter:** —
- **Dependencies:** previous theorem.
- **Paper proof strategy:** Take logarithms.
- **Proof check:** `log S<d(39.2+1.39b+2log(b+1)+2log d)`: gives both asymptotic statements (total label count ≥ `max(b,r)`). Correct.
- **Lean:** none found.
- **Status:** Conditional (via Matveev).
- **Unlocks / leverage:** none.

### unlabeled claims near lines 2410–2457 — compressed approximations
- **Statement:** With `f_W=c_W/N_W`, `ρ_W=D_W/N_W`, `p_W=f_W/(1−ρ_W)`: `f_{UV}=f_U+ρ_Uf_V`, `ρ_{UV}=ρ_Uρ_V`, `f_{U^t}=p_U(1−ρ_U^t)`, `ρ_W≤q_0^{S_W}`. A compressed presentation of budget `j` has ≤ `2j` marked intervals. For consecutive marked positions `T<u` of two same-clock words the approximations `f̂_W` (sparse truncation inside a first copy; infinite geometric sum `f_P+ρ_Pp_U` after it) satisfy `1/3≤f̂_W≤1`, `f̂_W=n/d` with `0<n≤d≤3^{T+1}`, `|f̂_W−f_W|≤2q_0^u`; hence `|λ_T−λ|≤24q_0^u`, `h(λ_T)≤2(T+1)log 3`, `|v_3(λ_T)|≤2(T+1)`, and `λ_T` cannot equal the total window slope when `T<S_i/3` (`S≥6`).
- **Hypotheses that matter:** labels ≥ 2.
- **Dependencies:** sparse carry identity; composition law.
- **Paper proof strategy:** Case split on whether `T` lies in the first copy of the current base.
- **Proof check:** Both cases re-derived: `f̂` is a convex combination of quantities in `[1/3,1]`; denominators `3^{S_P}3^{m+1}` and `3^{S_P}(N_U−D_U)≤3^T`; errors `q_0^u+q_0^u` and `ρ_Pρ_U^t≤q_0^u`. `24=3·2+9·2`. Non-vanishing: `2(T+1)≤2(S_i+2)/3<S_i+1≤S+U` already for `S_i≥2` (the stated proviso `S≥6` is sufficient, not necessary). Correct.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** effective compressed recurrence theorem.

### unlabeled thm near line 2459 — Effective compressed recurrence bound (lines 2459–2497)
- **Statement:** Under the hypotheses of the expanded-complexity theorem, with `J` the combined repeat-compressed budget of both copies: `1+S/(3b)≤[10^{15}4^b(1+log(16S))]^{2J}`; with `d=2J`, `S<(10^{18}4^b(b+1)²d²)^d`.
- **Hypotheses that matter:** as stated; effective.
- **Dependencies:** compressed approximations; rotated-window distortion bound; Matveev's theorem.
- **Paper proof strategy:** Same iteration with the compressed approximations, stopped at the first marked position `u≥S_i/3`.
- **Proof check:** `|λ_T/R−1|<(72+6)·2^b e^{−u/(20·2^b)}`; Matveev with heights `1,2,3(T+1)` gives constant `8.6·10^{11}(T+1)<2·10^{12}(T+1)`; `u+1<L_b(T+1)` with `L_b=10^{15}4^b(1+log16S)`; ≤ `2J_i` intervals; `1+S_i/3≤L_b^{2J_i}`; cutoff: `1+log(16S_0)<(61+4b)d²`, `3b(61+4b)<1000(b+1)²`. All confirmed. No flaw found.
- **Lean:** none found.
- **Status:** Conditional (Matveev's theorem).
- **Unlocks / leverage:** makes the qualitative finiteness theorem effective.

### unlabeled claims near lines 2499–2513 — consequences and test counts
- **Statement:** The finiteness theorem becomes effective (`b≤J/2`, bounded total contraction length, at most one first valley per pair of presentations); at fixed `b`, `J=Ω(log S/log log S)`; in general `J=Ω(√log S)`. The tests in `effective_compressed_prefix.js` check 182 pairs, 2752 union intervals and 5504 approximation inequalities.
- **Hypotheses that matter:** —
- **Dependencies:** previous theorem; repository script for the counts.
- **Paper proof strategy:** logarithms; computation.
- **Proof check:** Asymptotic consequences correct (`J≥2b`). The JavaScript test counts were not re-run in this audit (the recorded `experiments/effective_compressed_prefix_results.json` does show `pairs: 182`).
- **Lean:** none ("not kernel-verified" is accurate).
- **Status:** Conditional (Matveev for the consequences; repository computation not re-run for the counts).
- **Unlocks / leverage:** none.

---

## Section 16 — "Overlapping comparisons on one trajectory" (lines 2515–2655)

Notation: `a_i=x_i mod 2`, `e_j=a_j xor a_{j+d}`, `m=Σ_{j<N}e_j`; `γ=2√(p(1−p))=0.965106`, `−log2 γ=0.0512407`.

### thm:overlapcode — finite code for distinct visits (lines 2521–2534)
- **Statement:** `d,L≥1`, `J=d+L`; `S` = set of `V>0` times `0≤t≤N−L` with distinct `x_t≤2^J`; `c_j=#{t∈S: t≤j<t+L}`, `E=Σ_{j<N}c_je_j`. Then `V(log2 V−d) ≤ VL·H_2(E/(VL)) ≤ LN·H_2(m/N)`.
- **Hypotheses that matter:** distinct positive states in the box `[1,2^J]` (distinct `J`-bit words); the first `d` bits are paid in full.
- **Dependencies:** parity coding (distinct states in `[1,2^J]` have distinct `J`-bit words); AM–GM.
- **Paper proof strategy:** Encode each word by `d` fair bits and `L` error bits with weights `1−q,q`; masses of distinct words sum to ≤1; AM–GM; optimise `q=E/(VL)`; for the second inequality use `c_j≤L` and `q=m/N`.
- **Proof check:** Verified: `Σ_t E_t=E`, `Σ_j c_j=VL`, `c_j≤L`, cost at any `q` is ≤ `L`×(cost on absolute indices), and the minimum over `q` is ≤ the value at `q=m/N`. Endpoint conventions fine. Correct.
- **Lean:** `Overlap.overlap_bound` (`Overlap.lean:184`), for any odd `q` and integer `x`: for a finset `s` of times with `t+L≤N`, `#s≤N`, `1≤x_t≤2^(d+L)`, orbit injective on `s`, `0<d`, and any naturals `a,b`: `#s^#s·(∏_{j<N} score_j)^L ≤ (2^d)^#s·((a+b)^N)^L`, where `score_j=a` on agreement at lag `d` and `b` on mismatch. With `a=N−m, b=m` this is exactly the exponentiated outer inequality `V(log2V−d) ≤ LN·H_2(m/N)`. The inner inequality is available only implicitly: `Overlap.lag_mass` (`:115`: `Σ_{t∈s}∏_{i<L}score(t+i) ≤ 2^d(a+b)^L`) combined with `Overlap.prod_cap` (`:11`, integer AM–GM) gives `V^V·a^{VL−E}b^E ≤ 2^{dV}(a+b)^{VL}`. Supporting: `Overlap.tree` (`:52`), `Overlap.box_separates` (`:97`), `Overlap.charge`/`prod_charge` (`:148,163`). Missing in Lean: the identification `∏score=a^{N−m}b^m`, the specialisation of `a,b`, the passage to logarithms/entropy, and the middle term `VL·H_2(E/(VL))` as a stated theorem.
- **Status:** Partial (integer-weight exponentiated form verified; the entropy inequalities as stated are not).
- **Unlocks / leverage:** the `H_2(m/N)≥1/A−o(1)` consequence.

### unlabeled claim near line 2535 — entropy lower bound for short lags
- **Statement:** For `J∼A log2 N`, `V=N−O(J)` and any `d=o(log N)`: `H_2(m/N) ≥ 1/A − o(1)`.
- **Hypotheses that matter:** essentially all `N` states distinct and ≤ `2^J=N^A` (a hypothesis, not a proved property of any orbit).
- **Dependencies:** thm:overlapcode.
- **Paper proof strategy:** Divide the outer inequality by `LN`.
- **Proof check:** `V(log2V−d)/(LN) → 1/A`. Correct.
- **Lean:** none (not derived from `overlap_bound`).
- **Status:** Paper-only.
- **Unlocks / leverage:** none.

### thm:localperiod — local approximate periods (lines 2539–2590)
- **Statement:** Fix integer `C≥1`, `0<η<1`. There are an integer `w` and `δ>0` such that for all large `J`: on any segment of `n` distinct positive states, with `W=wJ`, among times `W≤t≤n−W` with `x_t≤2^J` at most `2^{ηJ}` admit some lag `1≤d≤CJ` with at most `δJ` mismatches between positions `j,j+d` both in `[t−W,t+W)`. The lag may depend on the time.
- **Hypotheses that matter:** distinct positive states on the whole segment (harmonic log-corrections; uniqueness of `t` from the recovered endpoint); fixed `Q`; threshold in `J` ineffective.
- **Dependencies:** parity coding; normalized carry bound; elementary carry bound `C<2^L(3/2)^s`; successive-difference forms as in thm:threeprefix; EXTERNAL: Subspace Theorem (Evertse 1984, Theorem 4, (17)).
- **Paper proof strategy:** Lags `d≤B=⌈βJ⌉` are handled by the direct code (prefix + sparse error array). For `d>B` pass to the multiple `L=kd∈[2J,(2+C)J]`; use `2R` blocks around the low visit to choose a phase where `K` rows `L` apart have log heights within `θJ`; show via the Subspace Theorem that `K` prefixes of `B` bits and the `K−1` odd counts determine the last state; count the data.
- **Proof check:** Recomputed the parameter chain: `k≤F`; window size `(R+3)(C+2)J` suffices; `|g_0|≤J/R+(R+1)D/2`; `J/R+(R+K+1)D≤θJ` using `3Fδ≤θ/(4R)` and `K+1≤R`; `E_0`; product exponent `(1+Kθ+3K(K−1)θ)J−KB ≤ 1.125J−3J<−J`; relation step `3^{s_i}|b_iD_i` and `2^B ≤ 2|b_i|(2^{(1+Kθ)J−L}+Q)` (the factor 2 is slack) which fails for large `J`; counting `J^{O(1)}2^{B+βJ}≤2^{ηJ}`; `(K−1)B≤4J`. "All differences nonzero" follows from determinism. No flaw found.
- **Lean:** none for the theorem. Ingredients: `Overlap.lag_mass`/`Overlap.tree` (Kraft-type bound behind the short-lag case, with integer weights), `ThreeWindows.carry_floor` (`Q=1` normalized carry bound), `AgreementBudget.scaled_carry`, `scalar_distortion`. The phase selection, the recovery claim and the counting are not formalized.
- **Status:** Conditional (Subspace Theorem; ineffective).
- **Unlocks / leverage:** cor:absolutelag and the affinity statements.

### cor:absolutelag — linearly many mismatches and agreements at logarithmic lags (lines 2592–2602)
- **Statement:** With `V` = number of visits to `[1,2^J]` in the distinct segment and any choice of lags `1≤d_t≤CJ`, the set `𝒰` of later positions of mismatches in the chosen windows at interior visits satisfies `|𝒰| ≥ (δ/2w)(V−2W−2^{ηJ})`. Hence a segment of `n` distinct states with ≥ `cn` visits below `n^A` has `≫_{A,c,C,Q} n` mismatches, and also `≫ n` agreements, at every lag `1≤d≤C log2 n` (large `n`). Same for a period of a primitive cycle with the visit hypothesis.
- **Hypotheses that matter:** the positive-fraction low-visit hypothesis is assumed, not proved for any orbit.
- **Dependencies:** thm:localperiod.
- **Paper proof strategy:** Double counting: each later position lies in ≤ `2W` windows. Agreements: a mismatch at distance `2d` contains an agreement on one of its two links.
- **Proof check:** Double count gives `δJ(V−2W−2^{ηJ})/(2W)`: correct. `J=⌈A log2 n⌉`, `ηA<1`, lag constant enlarged to `⌈2C/A⌉` for the agreement statement: correct. Cyclic wraparound only increases counts: correct.
- **Lean:** none found.
- **Status:** Conditional (via thm:localperiod).
- **Unlocks / leverage:** `γ^{Ω(n)}` statement below.

### eq:shearaffinity — pathwise affinity identity (lines 2606–2612)
- **Statement:** `P` = product law with weight `p` on 1, `1−p` on 0; causal flip rule `f_i=a_{i−1−d} xor a_{i−1}` (`f_i=0` for `i≤d`); `b_i=a_i xor f_i` is a permutation of words; `Q_f(a)=P(b)`, `M=Σf_i`, `R` = law using the original weights where `f_i=0` and fair weights where `f_i=1`. Then `√(P(a)Q_f(a))=R(a)γ^M` and `R(a)/P(a)=2^{−M}/(p^U(1−p)^{M−U})`, `U=Σf_ia_i`. Valid for any rule choosing a flip from the past.
- **Hypotheses that matter:** causality of `f` (a retrospective best-lag choice is not covered — stated).
- **Dependencies:** none.
- **Paper proof strategy:** Bit-by-bit: unflipped bits contribute their weight, flipped bits contribute `√(p(1−p))=γ/2`.
- **Proof check:** Verified both identities by direct bitwise computation. Correct.
- **Lean:** `Shear.lag_causal` (`Shear.lean:17`): the lag rule is causal. `Shear.mass_sum` (`:43`): for any causal `f` and naturals `u,v`, `Σ_{i<2^k} mass fair u v f (x+i) k = (2(u+v))^k` (normalisation of `P`, `Q_f` and `R` over a full residue system, weights `u:v`). `Shear.affinity` (`:65`): for natural `r,s`: `mass false r² s² (no flips)·mass false r² s² f·((r²+s²)^flips)² = (mass true r² s² f)²·((2rs)^flips)²`, i.e. the square of the first identity with `γ=2rs/(r²+s²)` for weights in ratio `r²:s²`. All for `Q=1` words of integers. Missing: the second identity (`R/P`), real weights (the actual `p=log_3 2` is irrational, so the Lean statement never applies literally to `P`), and the square-root form.
- **Status:** Partial (integer square-weight algebraic identity and normalisation verified; real-weight statement and `R/P` formula not).
- **Unlocks / leverage:** all affinity statements of §16.3; thm:flipobstruction ("`R/P` exponentially small").

### unlabeled claims near line 2614 — consequences for the affinity
- **Statement:** (a) For a fixed lag `M` omits at most the last mismatch. (b) On any collection of words meeting the polynomial visit condition of cor:absolutelag, `Σ√(PQ_f) ≤ γ^{Ω(n)}`. (c) On a fixed nonrepeating orbit, `γ^M=n^{−ω(1)}` at each fixed lag. (d) Replacing `R` by `Pγ^{−M}` gives total mass >1 whenever a flip is possible.
- **Hypotheses that matter:** (b) lag `≤C log2 n` and the visit hypothesis; (c) fixed lag.
- **Dependencies:** eq:shearaffinity; (b) cor:absolutelag; (c) cor:adaptivelag.
- **Paper proof strategy:** `Σ Rγ^M ≤ γ^{min M}`.
- **Proof check:** (a) index bookkeeping checked (the comparison with later position `n−1` is omitted). (b),(c),(d) immediate. Correct.
- **Lean:** none found.
- **Status:** Conditional ((b),(c) via the Subspace-Theorem results; (a),(d) are elementary).
- **Unlocks / leverage:** none.

### unlabeled claim near lines 2616–2620 — total affinity bound without arithmetic
- **Statement:** `Σ_a √(P(a)Q_f(a)) ≤ (1−(1−p)(1−γ))^{n−d−1}` for `n>d`.
- **Hypotheses that matter:** fixed lag `d`; sum over all `2^n` words.
- **Dependencies:** eq:shearaffinity.
- **Paper proof strategy:** Under `R`, conditionally on the past, `a_j≠a_{j−d}` with probability ≥ `1−p`; condition successively.
- **Proof check:** `E_R[γ^M]` with `M=Σ_{j=d}^{n−2}[a_j≠a_{j−d}]` (`n−d−1` terms); conditional probability of a mismatch is ≥ `min(p,1−p,1/2)=1−p`; each conditioning step contributes ≤ `1−(1−p)(1−γ)=0.98712`. Correct.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none.

### eq:placement — saving from the placement of errors (lines 2623–2631)
- **Statement:** For `V` distinct visits to `[1,2^J]` with `J` bits available, `d+1<J`, the rule `f` restarted in each word, and `S_*,M_*,U_*` the totals of ones, selected positions and selected ones: `log2 V ≤ αJ − λ(S_*/V−pJ) − (M_*/V)·D_2(U_*/M_*‖p)` (last term 0 if `M_*=0`).
- **Hypotheses that matter:** one common `q` for all words (a per-word `q` would invalidate the argument — stated).
- **Dependencies:** parity coding; AM–GM.
- **Paper proof strategy:** Use the single law that gives selected bits probability `q=U_*/M_*` of being one and `p` elsewhere; AM–GM over the `V` distinct words.
- **Proof check:** Recomputed: `−(1/V)Σlog2 P = αJ−λ(S_*/V−pJ)` and the likelihood gain is `2^{M_*D_2(q‖p)}`. Edge cases `q∈{0,1}` fine. Correct.
- **Lean:** none for real weights. `Shear.mass_sum` gives the normalisation of flipped/fair laws only; a "selected bits get weight `q`" law is not defined in Lean.
- **Status:** Paper-only.
- **Unlocks / leverage:** the example bound; thm:flipobstruction shows its limits.

### unlabeled example near lines 2633–2638 — whole-segment form
- **Statement:** If `J=O(log n)` caps the bit lengths of `n` distinct consecutive states and all `V=n−J+1` words are used, then `(log2 n)/J ≤ α − (1−(d+1)/J)(M/n)·D_2(U/M‖p) + o(1)`; in particular if `d=o(J)`, `M≥n/5`, `U≤M/2` the bound is `α+(1/5)log2 γ+o(1)`.
- **Hypotheses that matter:** the condition `U≤M/2` is extra and not supplied by mismatch counting (stated).
- **Dependencies:** eq:placement; log-product with distinctness (odd frequency `p+O((J+log n)/n)`).
- **Paper proof strategy:** Each position is eligible in `J−d−1` words up to `O(J)` boundary indices; continuity of `m·D_2(u/m‖p)`.
- **Proof check:** Boundary errors are `O(J/n)` after division by `VJ`; `D_2(q‖p)≥D_2(1/2‖p)=−log2 γ` for `q≤1/2<p` (numerically 0.0512407 both ways); `α+(1/5)log2γ=0.939707`. Correct.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** none.

### thm:flipobstruction — words defeating the optimized gain (lines 2640–2650)
- **Statement:** For all large `n` there are `≫2^{αn}n^{−3/2}` different words with `⌈pn⌉` ones, realized by positive nonrepeating length-`n` stretches staying at or above their initial height and ending strictly higher, such that simultaneously for all `1≤d≤n/2`: `M≥n/16` and `M·D_2(U/M‖p)≤5log2 n`; consequently `R/P` is exponentially small.
- **Hypotheses that matter:** starting bit length `n+O(log n)` (large seeds; says nothing about long histories from a small seed — stated).
- **Dependencies:** cycle-lemma count as in lem:onerank (outside this range); eq:shearaffinity; parity-cylinder bijection.
- **Paper proof strategy:** Start from ≥ `C(n,⌈pn⌉)/n` words with nonnegative prefix sums; discard words with few flips at some lag (`≤2^{d+1+nH_2(1/16)}` each) and words where some law in an `O(n^3)` list beats `P` by more than `n^5` (Markov); realize survivors by a lift avoiding the ≤ `C(n+1,2)` coincidences.
- **Proof check:** `H_2(1/16)=0.33729<0.34`, `α=0.94996>0.94`, so the small-`M` loss `Σ_d 2^{d+1+0.34n}=o(2^{αn}n^{−3/2})`; each counted word has `P`-mass ≥ `2^{−αn}`; Markov loss `O(n^{−2})`; `log2(p^7(1−p)^5)=−11.841>−12` and on `[3/5,16/25]` the minimum is `−11.877` at `16/25`, giving `R/P≤2^{−cM}`; slopes `3^{s_i}/2^i` distinct by unique factorisation; nonnegative prefix sums give `x_j≥x_0` and the final carry is positive. Correct.
- **Lean:** none found (no declaration about prefix-sum words, relative entropy or these laws).
- **Status:** Paper-only.
- **Unlocks / leverage:** delimits what eq:placement can prove.

### unlabeled computation near lines 2652–2653 — small-seed check `192751`
- **Statement:** For `Q=1`, seed `192751` (18 bits) stays strictly above its start for the next 108 steps, ending at `495598`, with 69 odd inputs; each of the 54 lags `d≤54` gives `M≥23` and `M·D_2(U/M‖p)≤2` bits; first descent below the seed at step 116, to `156811`.
- **Hypotheses that matter:** —
- **Dependencies:** finite computation (`experiments/overlap_selection.py`).
- **Paper proof strategy:** Direct iteration; likelihood denominators bounded using `p∈[0.6309,0.6310]` and log-concavity.
- **Proof check:** Reproduced independently in Python (`/tmp/claude-0/s/201949378022/scratchpad/aud3/t7.py`): all stated numbers match; minimum `M` is exactly 23; maximum `M·D_2` is 1.447; the rational endpoint inequality `q^U(1−q)^{M−U} ≤ 4·min_{endpoints} p^U(1−p)^{M−U}` holds exactly for all 54 lags; `3^6309<2^10000<3^6310` checked exactly.
- **Lean:** none found.
- **Status:** Paper-only (finite computation, independently reproduced; not kernel-checked).
- **Unlocks / leverage:** none.

### unlabeled claim near line 2655 — scope of Lean for this section
- **Statement:** "Lean checks the finite integer overlap inequality and the normalized split and squared affinity identities for integer weights… The local period theorem, eq:placement, estimates on real weights and asymptotic conclusions are paper arguments."
- **Hypotheses that matter:** —
- **Dependencies:** —
- **Paper proof strategy:** —
- **Proof check:** Compared with `Overlap.lean` and `Shear.lean`: accurate (`overlap_bound`; `mass_sum`; `affinity`). Precision: the Shear identities are for `Q=1` and for square integer weights only.
- **Lean:** as listed under thm:overlapcode and eq:shearaffinity.
- **Status:** Verified (the description of what Lean proves is accurate).
- **Unlocks / leverage:** —

---

## Section 17 — "Arithmetic height and reusable parity grammars" (lines 2657–2861)

This section is for the scalar shortened map with `Q=1` (the step bound `F(x)+1≤(3/2)(x+1)` is stated for that map). `F_U(x)=(Nx+c)/D`, `N=3^s`, `D=2^ℓ`.

### unlabeled claim near lines 2660–2675 — periodic-shadow divisibility
- **Statement:** (a) `c ≤ 3^ℓ−2^ℓ`. (b) If a positive integer segment legally follows `U^t` from `x` to `z` then `D^t((N−D)z+c)=N^t((N−D)x+c)`, hence `D^t | (N−D)x+c`. (c) Unless the base returns to its starting state this integer is nonzero and `tℓ ≤ log2(x+1)+ℓ·log2 3`.
- **Hypotheses that matter:** positive integer states; base word does not fix `x` (true on distinct-state segments).
- **Dependencies:** step bound `F(x)+1≤(3/2)(x+1)` for both branches.
- **Paper proof strategy:** Conjugate `F_U` to multiplication by `N/D` around its fixed point `−c/(N−D)`; coprimality of `N,D`.
- **Proof check:** (a) iterate the step bound from `x=0`. (b) `z−x^*=(N/D)^t(x−x^*)`, multiply by `(N−D)D^t`. (c) `(N−D)x+c=0` iff `F_U(x)=x`; `|(N−D)x+c| < 3^ℓ(x+1)` in both cases `N>D`, `N<D`. Correct. Sanity-tested on 4,000 random instances (Python), no violation.
- **Lean:** `PairedWindows.carry_bound` (`PairedWindows.lean:210`): `0 ≤ carry x t ∧ carry x t + 2^t ≤ 3^t` — this is (a). No Lean declaration for the power identity (b) or the bound (c) was found (searched all modules for iterate/periodic/power-of-block statements; `Period.rational_period_lock` and `ResonantClosure.closed_iff_dvd` concern exact returns/closed walks, not the `U^t` shadow of a non-returning segment).
- **Status:** Partial (only (a) is a Lean theorem).
- **Unlocks / leverage:** grammar-height theorem; power-closure copies in the copy budgets; (same identity underlies the repeated-motif clocks of the earlier single-even-run section).

### unlabeled thm near line 2686 — Arithmetic grammar-height bound (lines 2677–2720)
- **Statement:** For a legal positive scalar segment of `n≥1` steps with distinct states starting at `x_0`, every run-length straight-line grammar (terminals, binary concatenations, powers `U^t`, `t≥2`; `g` reachable rules, exponents not charged) for its parity word satisfies `n ≤ (2^g−1)·log2(x_0+1)`. Same for a whole primitive positive cycle.
- **Hypotheses that matter:** distinct states (no base returns to its start); `x_0≥1` so `h=log2(x_0+1)≥1`.
- **Dependencies:** periodic-shadow bound (c); growth bound `log2(x_P+1)≤h+P·log2(3/2)`.
- **Paper proof strategy:** Chronological depth-first traversal with three event types (terminal, reuse of a completed rule, first closure of a power); each at most doubles `h+P`; the number of events is `g−a+1≤g`.
- **Proof check:** Terminal: `h+P+1≤2(h+P)` since `h≥1`. Reuse: expansion length ≤ `P`. Power closure: `tℓ≤h+P_0+2ℓ` so new prefix ≤ `h+2P`. Event count `a+(2c+p−(g−1))+p=g−a+1` with `g=a+c+p`: correct. Primitive cycle: base length ≤ `n/2<n`. No flaw found.
- **Lean:** none found (no grammar/straight-line-program notion anywhere in `lean/ColoredCarry`).
- **Status:** Paper-only.
- **Unlocks / leverage:** the fixed-seed corollary `g ≥ log2 n − O(1)` (line 2722); superseded quantitatively by the copy-budget bound below.

### unlabeled example near lines 2722–2747 — `W_k`: short programs without small grammars
- **Statement:** (a) For a fixed seed a nonrepeating infinite positive trajectory needs grammar size ≥ `log2 n−O(1)`. (b) `W_k` (all `k`-bit words in lexicographic order, `0↦1110`, `1↦1101`) has length `4k·2^k` and ≥ `2^k` distinct factors of length `4k`. (c) A grammar with `g` rules has ≤ `g(m−1)` distinct length-`m` factors (`m≥2`); hence `g(W_k)≥2^k/(4k−1)`. (d) Each `W_k` is realized by infinitely many positive lifts, all but finitely many without repeated states, and every realized segment stays above its seed.
- **Hypotheses that matter:** (d) seeds are large and change with `k` (finite family, not an orbit — stated).
- **Dependencies:** grammar-height theorem for (a); parity-cylinder bijection for (d).
- **Paper proof strategy:** Assign each factor occurrence to the lowest rule where it crosses a child boundary; for a power with base shorter than `m` count phases.
- **Proof check:** (b) checked by enumeration for `k=2..5`. (c) concatenation and long-base power rules contribute ≤ `m−1` boundary-crossing factors; short-base powers contribute ≤ `|U|≤m−1`: correct (terminals contribute none, so in fact ≤ `(g−a)(m−1)`). (d) prefix slopes of `1110`: `3/2,9/4,27/8,27/16`; of `1101`: `3/2,9/4,9/8,27/16`, all >1: correct.
- **Lean:** none found.
- **Status:** Paper-only.
- **Unlocks / leverage:** the local bound `V≤(g−a)(m−1)` reuses (c).

### unlabeled computation near lines 2747–2750 — `grammar_height.js` counts
- **Statement:** The experiments replay 2,827 legal segments and 10,637 nonzero power divisibilities.
- **Hypotheses that matter:** —
- **Dependencies:** repository script `experiments/grammar_height.js`.
- **Paper proof strategy:** computation.
- **Proof check:** Not re-run (I restricted myself to Python as instructed). The counts match the recorded output `experiments/grammar_height_results.json` (`segments: 2827`, `power_checks: 10637`). Supporting evidence only; no theorem depends on it.
- **Lean:** none.
- **Status:** Conditional (on a repository computation not re-run in this audit).
- **Unlocks / leverage:** none.

### unlabeled claims near lines 2752–2795 — copy identity and the two copy budgets
- **Statement:** (a) Two identical legal parity factors of length `ℓ` with `s` odd inputs satisfy `2^ℓ(x_{j+ℓ}−x_{i+ℓ})=3^s(x_j−x_i)`; both differences are nonzero on a distinct-state segment. (b) With `a` terminal rules and `E=g−a+1`, the traversal has exactly `E` events (literals, copies of completed rules, copies of the remaining `t−1` bases at power closures). With `R_i` the range of `x_0..x_i` and `H_i=max(1,⌊log2 R_i⌋)`: each copy starting at `i` has length ≤ `H_i`, so `Σ_{i<n}1/H_i ≤ E` and `n ≤ a+(E−a)H_{n−1}`. (c) Reversed: with `B_i` the range of `x_{i+1}..x_n`, `K_i=max(1,⌊log_3 B_i⌋)` and `b_i` the odd indicator, `Σ_{i<n} b_i/K_i ≤ E`. (d) The budgets are independent (cycle `1,2`: costs 2 and 1 with `E=2`).
- **Hypotheses that matter:** distinct states (or primitive cycle); overlapping source/destination allowed.
- **Dependencies:** parity coding (same word ⇒ same affine map).
- **Paper proof strategy:** Divisibility of start differences by `2^ℓ` and end differences by `3^s`; monotonicity of `H_i`, `K_i` along each copied phrase.
- **Proof check:** (b) a copy of length `L` at `i` has `2^L | x_i−x_{i'}≠0` with `i'<i`, so `L≤⌊log2 R_i⌋`; over the phrase `Σ1/H_j≤L/H_i≤1`. Exactly `a` events are literals. (c) end indices of destination and source both lie in `[i_1,n]`, so `3^s≤B_{i_1−1}` and `K_j≥K_{i_1−1}≥s` on the phrase. (d) verified by hand: `H_0=H_1=1` (cost 2), `K_0=1,b=(1,0)` (cost 1), grammar `g=3,a=2,E=2`. Correct.
- **Lean:** `ResonantClosure.prefix_gap` (`PrefixGap.lean:27`): if `x,y` both follow the word `w` for `k` steps (`Q=1`) then `∃t, x−y=2^k·t ∧ O x k−O y k=3^{oddCount w k}·t` — exactly (a). `ResonantClosure.prefix_interval` (`:56`): if the two starts lie in an interval of diameter `<2^k`, or the two ends in an interval of diameter `<3^{oddCount}`, then `x=y` — the contrapositive of both per-copy length bounds. Not in Lean: grammars, the event count `E`, the summed budgets (b),(c), the example (d).
- **Status:** Partial (identity and per-copy bounds verified for `Q=1`; budgets are paper-only).
- **Unlocks / leverage:** strengthened universal bound; upper fiber exponent theorem; `Ω(n/log n)` bounds.

### unlabeled claim near lines 2796–2803 — strengthened universal grammar bound
- **Statement:** With `h=log2(x_0+1)`, `r=log2(3/2)`: `H_i≤h+ri`, and `n ≤ (h/r)[(1+r)^{g−a+1}−1]`.
- **Hypotheses that matter:** distinct states; `x_0≥1`.
- **Dependencies:** copy budget (b); step bound `x_{i+1}+1≤(3/2)(x_i+1)`.
- **Paper proof strategy:** Potential `h+rP` grows by a factor ≤ `1+r` per event.
- **Proof check:** Copy of length `L≤H_P≤h+rP` gives `h+r(P+L)≤(1+r)(h+rP)`; literal uses `1≤h`. Correct.
- **Lean:** none found (the step bound is implicit in `PairedWindows.carry_bound`).
- **Status:** Paper-only.
- **Unlocks / leverage:** upper fiber exponent theorem.

### unlabeled thm near line 2805 — Upper fiber exponent and grammar complexity (lines 2805–2834)
- **Statement:** For a fixed positive seed with nonrepeating orbit, `g(n)` = minimum grammar size of the `n`-step parity prefix, `α=limsup log2(x_i)/i`: `liminf g(n)/log2 n ≥ 1/log2(1+α)` (infinite if `α=0`). In particular if the odd frequency converges to `log_3 2` then `g(n)/log2 n→∞`. Also: upper fiber exponent `limsup s_i log2(3)/i=1+α`; under a uniform polynomial height bound `g(n)=Ω(n/log n)`.
- **Hypotheses that matter:** nonrepeating orbit (distinct states). (Here `α` is the growth exponent, not the entropy constant `α=H_2(p)` used elsewhere in the manuscript — notation clash only.)
- **Dependencies:** copy budget (b); scalar growth distortion `log2 x_i=log2 x_0+s_i log2 3−i+O(log(i+1))`.
- **Paper proof strategy:** For `β>α`, `H_i≤C+βi`; the potential `C+βP` grows by ≤ `1+β` per event, so `C+βn≤C(1+β)^{g(n)}`.
- **Proof check:** Verified the potential step (needs `C≥1` for literals) and the limit `β↓α`. Distortion formula gives `α=0` when `s_i/i→log_3 2`. `Σ1/H_i≤E≤g` with `H_i≤A log2 n` gives `Ω(n/log n)`. Correct.
- **Lean:** none for the theorem. Ingredients: `ResonantClosure.prefix_gap`/`prefix_interval` (per-copy bound, `Q=1`); `scalar_distortion` (`Contraction.lean:111`): for an orbit injective on `range n`, `2^n·W(x_n) ≤ 3^{visits}·W(x)·2^{3652|q|+1}` (a length-uniform upper distortion bound, stronger than the `O(log)` term quoted).
- **Status:** Partial (only the per-copy congruence and the distortion ingredient are Lean theorems; the grammar argument and the limit statement are paper-only).
- **Unlocks / leverage:** none downstream; it is a necessary-condition statement only.

### unlabeled claim near lines 2836–2852 — local bound without a height cap
- **Statement:** For `m≥2`, if `V` starts with `m` bits available have distinct integer states in a half-open cell of width `2^m`, then `V ≤ (g−a)(m−1)`. If `cn` inputs are ≤ `n^A`, then `g(n)=Ω(n/log n)`. For a primitive cycle use the doubled word with one extra rule.
- **Hypotheses that matter:** the positive fraction of low visits is assumed ("No unconditional positive fraction of low visits is proved").
- **Dependencies:** factor-count bound (c) of the `W_k` example; starting-state congruence.
- **Paper proof strategy:** Distinct states in a cell of width `2^m` have distinct `m`-bit parity factors; count factors.
- **Proof check:** Correct; `m=⌈A log2 n⌉`, lose ≤ `m−1` end positions.
- **Lean:** the congruence step is `scalar_parity_prefix_dvd` (`ParityCoding.lean:46`) / `ResonantClosure.prefix_interval` (`PrefixGap.lean:56`) / `Overlap.box_separates` (`Overlap.lean:97`, for the cell `[1,2^J]`, any odd `q`). The factor-count bound and the conclusion are not in Lean.
- **Status:** Partial (congruence step only).
- **Unlocks / leverage:** none.

### unlabeled computation near lines 2854–2861 — `grammar_copy_budget.js` counts
- **Statement:** The tests replay 1,983 segments and 97,541 steps, verifying 83,160 copy congruences and 21,040 low-visit instances; "these elementary paper arguments are not newly kernel-verified".
- **Hypotheses that matter:** —
- **Dependencies:** repository script `experiments/grammar_copy_budget.js`.
- **Paper proof strategy:** computation.
- **Proof check:** Not re-run in this audit; the counts match the recorded output `experiments/grammar_copy_budget_results.json` (`segments: 1983`, `steps: 97541`, `range_checks: 83160`, `low_visit_checks: 21040`). The disclaimer about kernel verification is accurate (and slightly conservative: the copy congruence itself *is* in Lean as `prefix_gap`).
- **Lean:** none for the counts.
- **Status:** Conditional (on a repository computation not re-run in this audit).
- **Unlocks / leverage:** none.
