# Triage of uncited research notes, batch 2 (`Cycle-rare-band` … `Drop-first-gap`)

## Coordinator's note (in place of the reader's summary)

The reader of this batch was interrupted (usage limit) before writing a summary. This file is **partial**:
40 of the 52 notes of the batch have an entry below. The 12 notes without an entry here
are covered in [`notes-uncited-7.md`](notes-uncited-7.md): `Drop-elementary-period.md`, `Drop-escape-packing.md`, `Drop-factor-bound.md`, `Drop-factor-counts.md`, `Drop-factor-ladder.md`, `Drop-factor-mergers.md`, `Drop-factor-pairs.md`, `Drop-factor-prefix.md`, `Drop-factor-swaps.md`, `Drop-factor-triangle.md`, `Drop-first-appearances.md`, `Drop-first-gap.md`.

Triage classes of the 40 entries, counted mechanically from the "Triage class" lines: Paper proof, not audited 24, Conditional 12, Index or plan 1, Heuristic or exploratory 1, Computation log 1, Superseded 1.
The entries are the reader's; the coordinator spot-checked only the items listed in
`research/INVENTORY.md` §10.4. This is a triage (one first reading per note), not a proof audit.

**This is a triage, not a proof audit.** Each note was read once by one reader on 18 December
2026. "Followed" means the reader reproduced the step mentally or with a short stdlib-Python test;
"not checked in detail" means the step was read but not re-derived. No Lean was run. Checker
scripts were run only where that took seconds; a script that passes shows that the note's
arithmetic is reproducible, not that the note's argument is sound.

Conventions used in the entries: all notes of this batch concern the ordinary (scalar) `3x+1`
map and *hypothetical* nontrivial positive integer cycles, or first-drop ("stopping time")
families of ordinary trajectories. None of them is cited by the manuscript, and no Lean module
names any of them (checked with `grep` over `lean/ColoredCarry/*.lean` for every note name of the
batch: no hit). "Lean: ingredient" below means that a Lean declaration proves an identity the note
uses, never the note's theorem. `m ≥ 2^71` always refers to the published verification limit
(Barina 2025, the manuscript's `\cite{barina}`), which the repository does not re-verify.

---

## Entries

### Cycle-rare-band.md (83 lines)
- **Kind:** computation log with a short proof sketch (computer-assisted claim).
- **Subject:** For a hypothetical nontrivial cycle with minimum `m`, odd period `s` and `H_4` odd states above `4m`: a long period forces more than `s/1000` such states.
- **Main claims:**
  1. If `m ≥ 2^71` and (`s ≤ 2^16384` or `m ≤ 2^32781`), then `s ≥ 2^105 ⟹ H_4 > s/1000`. [computational, on top of the block/phase construction of `Cycle-four-band.md` §§1–6 and inequality (3) of `Cycle-reverse-norm.md`]
  2. Window count: at least `N − s − (l+1)H_4 > zs` reference positions keep nominal odd counts (lines 21–41). [sketch]
  3. Per-cell bound `U^3 ≥ W_n^2 (8/3)^{b−B_b}(27/7)^{B_b}` and `s ≤ ⌊(H+l)U/z⌋`; iteration 42 with `(n,b,H)=(75,40,340)` gives `s < 2^105`. [computational]
- **External inputs:** verification limit `m ≥ 2^71` (hypothesis); the continued-fraction expansion of `log_2 3` to 9,598 partial quotients (largest 8,228), which is where `2m < 8230 s^2` and the range restriction on `s` or `m` come from (computed in `cycle_four_band.py`, not an external theorem).
- **Lean:** none found (searched `H_4`, "four", "band", "rare", note name).
- **Manuscript:** not in the manuscript (no "factor four"/`4m`-band statement; the `4m+3` at lines 3317–3341 is unrelated).
- **Red flags:** none seen on a triage reading. Depth: the argument is three paragraphs that lean entirely on `Cycle-four-band.md` (not in this batch; not read). I ran `cycle_rare_band.py` (0.2 s): it reproduces `(298,152,256)` at iteration 1 and `s ≤ 40442403527327083367954063664555` at iteration 42. The symbol `U` is a multiplicity in `Cycle-reverse-norm.md` and a visit bound here (naming clash only).
- **Triage class:** Conditional (verification limit `2^71`; unaudited note `Cycle-four-band.md`; unverified-by-kernel Python certificate).
- **Priority for a full audit:** medium. Audit only together with `Cycle-four-band.md`, on which everything rests; nothing in the manuscript or Lean depends on it.

### Cycle-rational-control.md (176 lines)
- **Kind:** proof note with exact computation (a control family, i.e. a limitation result).
- **Subject:** Explicit positive *rational* cycles of `x ↦ (3x+1)/2^e` that share many numerical features of a hypothetical integer cycle (product law, many prime divisors, distinct windows, visits above `5.1m`) and are certified non-integral by the prime 5.
- **Main claims:**
  1. For a word of positive exponents, `x_0 = C/R`, `R = 2^N − 3^s`; reduced denominator `D = R/gcd(C,R)` is the same at all rotations; integer cycle iff `R ∣ C` (§1). [proved in note; standard]
  2. The tile construction (20 exponents per bit of a binary counter, convergent `p/q` of `log_2(3/2)`) gives `s = 20kq`, `N = 20k(p+q)`, `C − R ≡ 3^{s−20} ≡ 1 (mod 5)`, hence `5 ∣ D` (§2). [proved in note, nine local tile checks computational]
  3. Least odd period is `s`; at least `s/20` odd visits exceed `(243/32)m` (§2). [proved in note]
  4. For `q ≥ 2^40`: `max x_i < 128 m`, `q^2/512 < m < 1/(2(p/q−β))`, `min X_i > 2^{31h−7}`, and at least `r` distinct primes among `r` successive numerators when `r(r−1) < 31h−7` (§3). [proved in note; sketch-level in places]
  5. Two worked instances: `(p,q)=(179,306)` fully expanded (`s=55,080`, `D=(2^87300−3^55080)/11`), and a 13-digit convergent treated by formula. [computational]
- **External inputs:** none.
- **Lean:** none for the construction. Ingredient only: `DominantPrime.window_dominant_of_large` / `dominant_prime_theorem` formalize the "a prime with strictly maximal exponent at each position of a window" principle used in §3 lines 145–158, for integer orbits of `scalarStep q`, not for this rational family.
- **Manuscript:** not in the manuscript. Related limitation paragraphs with different constructions: lines 979 (group-order counterfamily) and 3658–3670 ("Why a denominator condition is still needed").
- **Red flags:** wording only. Line 32 "Both fail the integer condition at the single prime **5**" reads as if 5 were the only obstruction; the note's own table gives `D=(2^87300−3^55080)/11` (87,294 bits) and `D>2^1024`, so 5 is the prime that *certifies* failure, not the only prime of `D`. Confirmed from the table and by running `cycle_rational_control.py` (2.5 s; prints `gcd 11`, `denominator bits 87294`, 31,277 visits above `5.1m`, 1,007 primes, window lengths 172/272, all as in the note). I re-derived §1, the congruence in §2, the arithmetic `31·36−7=1109`, `33·32<1109<34·33`, and the gcd bound `C_{i,d}<4^d`; the tile table and the height-spread bound `6+2Δ<7` were not checked in detail.
- **Triage class:** Paper proof, not audited (with a reproducible exact check of the two instances).
- **Priority for a full audit:** low. A cautionary construction; nothing depends on it; it explicitly says it refutes no integer-cycle theorem (lines 34–36).

### Cycle-residue-arc.md (170 lines)
- **Kind:** computation log with proof sketch (computer-assisted claim).
- **Subject:** Final step of a three-note chain (`Cycle-four-band` → `Cycle-phase-pair` → this note) claiming that a nontrivial cycle in a stated range has largest odd state `M > 4m`.
- **Main claims:**
  1. If `m ≥ 2^71` and (`s ≤ 2^16384` or `m ≤ 2^32781`), then `M > 4m`. [computational; needs the two earlier notes]
  2. Under `M ≤ 4m` the earlier notes leave 31 triples `(s,N,m_0)`; each is excluded here (§§1–3). [computational]
  3. Block equations `2^{t+1}x' = 3^t x + C`, `C ∈ {1,2}` or `{5,7,10}`, and the residue formula (2) modulo `3^{Σt}` for a boundary state in terms of its `n` preceding blocks. [proved in note; I re-derived both]
  4. Counting inequality (3): `Z ≤ K·∏_{j∉I}(t_j+1)` where `K` bounds how many partial sums fall in any arc of diameter `X<q`. [proved in note; followed]
  5. Integer grid certificate with `G=2^31` and arc length `⌊GX/q⌋+|I|` (§3). [proved in note; rounding argument followed]
- **External inputs:** verification limit `m ≥ 2^71` (hypothesis); continued-fraction data for `log_2 3` (range restriction).
- **Lean:** none found (searched "arc", "residue", `M > 4`, note name). The residue formula is the same affine composition as `PrefixGap.prefix_numerator` (ingredient, different purpose).
- **Manuscript:** not in the manuscript. (The circular-arc discrepancy at line 3609 is a different argument.)
- **Red flags:** none seen in this note's own steps. Unconfirmed concern about depth, not an error: the population bound `Z > s(50000(h−l)−P)/(50000Q)` and the diameter `X` in (1) are imported from `Cycle-phase-pair.md` §§1–2 and `Cycle-four-band.md`, which I did not read; the whole theorem stands or falls with them. I ran `cycle_four_band.py` (12 s) and `cycle_residue_arc.py` (0.8 s with NumPy): "Excluded all 31 rows", and rows 1 and 30 print the bounds quoted at lines 143–148. The last paragraph (lines 165–169) correctly limits the scope ("excludes the bounded-height case within the specified range. It allows larger excursions").
- **Triage class:** Conditional (verification limit `2^71`; unaudited notes `Cycle-four-band.md`, `Cycle-phase-pair.md`; Python/NumPy certificate not kernel-checked).
- **Priority for a full audit:** medium–high. It is the strongest-sounding statement of this batch about cycles (a boxed `M>4m`), though range-limited and conditional; if the owner wants to quote it, the three notes must be audited as one unit. Nothing in the manuscript or Lean relies on it.

### Cycle-return-divisors.md (206 lines)
- **Kind:** proof note with a small exact checker.
- **Subject:** On a hypothetical nontrivial cycle, how many odd states `x_i` can divide a power of the "return coefficient" `D_g = 2^{N/g} − 3^{s/g}`; plus a conditional count for two specific period pairs.
- **Main claims:**
  1. For any divisor `g` of `gcd(N,s)` with `N/g`, `s/g` not both even and any `K ≥ 1`: `#{i : x_i ∤ D_g^K} ≥ (2s−N)/(1+1.806·sqrt(K·log_2 D_g))`; no size or period cutoff (§1, §3). [proved in note, given the Jacobi-character lemma of `Cycle-actual-primes.md` §1, which is outside this batch]
  2. Run estimate: among the starting states of `L` consecutive odd steps with all `e_i = 1`, fewer than `1.806·sqrt(log_2 A)` divide a given integer `A` (§2; no cycle needed). [proved in note; I followed every step and checked the constants numerically: `(1+β/2)k − 1/k = 1.78051 > sqrt(2α) = 1.78043`, a margin of `8·10^-5`]
  3. Height inequality (3) and `s^{-1}Σ m/x_i > 3mμ`, `μ = (N/s)ln 2 − ln 3` (§4). [proved in note; the lower bound re-derived, the two-list assignment not checked in detail]
  4. For `(s_0,N_0)=(72057431991,114208327604)` and its double, with `m ≥ 2^71`: more than 12.8% of visits have a prime of odd multiplicity outside `2^{N_0}−3^{s_0}` (§5). [computational, conditional on the specific period pair]
- **External inputs:** `m ≥ 2^71` for claim 4 only. Claim 1 is unconditional about a hypothetical cycle.
- **Lean:** none found for the statement (searched "Jacobi", "return", "divisor", `D_g`). Loosely related modules (`PrimeCuts`, `ExclusivePrimes`, `WindowDivisors`) treat common divisors of *several* positions, not divisibility of a state into `D^K`.
- **Manuscript:** not in the manuscript. The nearest manuscript material is §"Prime cancellation in scalar windows" (3078–3282), which bounds cancellation between windows rather than divisors of `2^N−3^s`.
- **Red flags:** none seen on a triage reading. Tests: decimal arithmetic at 80 digits gives `3·2^71·μ = 0.541743…` and the right side of the §5 display `0.540354` (both period pairs), so `0.54035 < 0.541 < 0.54174` as claimed; "exactly the first four terms positive on `[0,r]`" confirmed; `0.128·s_0 = 9,223,351,294.8`, matching the stated 9,223,351,295; `cycle_return_divisors.py` runs in 0.1 s and prints the same counts. The closing caveat (lines 202–205) correctly says (1)–(3) do not force a missing divisor.
- **Triage class:** Paper proof, not audited (claim 4: Conditional on `2^71`).
- **Priority for a full audit:** medium. Claim 1 is an unconditional structural statement resting on a lemma in another unaudited note (`Cycle-actual-primes.md`); the margin in the constant 1.806 is thin.

### Cycle-reverse-norm.md (109 lines)
- **Kind:** proof note (an inequality used by other notes).
- **Subject:** A sharp bilinear inequality for the block-mismatch weight matrix, used to strengthen the pair count of `Cycle-four-band.md`/`Cycle-phase-pair.md`.
- **Main claims:**
  1. For the `k×k` matrix `K` (diagonal 1, off-diagonal `k`, `k=2,3`) and nonnegative `x,y`: `xᵀKy ≥ c_k F(x)F(y)`, `F(x) = (Σ x_i^{2/3})^{3/2}`, `c_2 = 3/4`, `c_3 = 7/9`, constants sharp (§1). [proved in note; I verified the reduction to `x=y`, the Lagrange step and both polynomial factorizations by hand]
  2. Tensorized form (2) over all past blocks, by induction on slices (§2). [proved in note; followed]
  3. `Z^3 ≤ W^2 V^2 (8/3)^{A_r}(27/7)^{B_r} U T` for the visits in one phase interval, given the separation test and the "backward count" bound `V^2RUT` (§3). [proved in note *given* `Cycle-four-band.md` §3, not read]
  4. Variant with at most `h` visits per pair `(r,w)`: multiply the right side by `h`. [sketch, two lines]
- **External inputs:** none.
- **Lean:** none found (searched "norm", `7/9`, `27/7`, note name).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Claims 1–2 are self-contained and checked; claim 3 inherits whatever status the backward count has.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium (only as part of the `Cycle-four-band` chain: `Cycle-rare-band.md` uses (3)).

### Cycle-self-overlap.md (188 lines)
- **Kind:** proof note with an exact sanity checker.
- **Subject:** How much a hypothetical cycle's exponent word or shortened parity word can agree with a nontrivial cyclic shift of itself, at arbitrary height.
- **Main claims:**
  1. Two distinct odd starts sharing `L` exponents of sum `E`: `E + βL < β(s−1) + c − 1`, `c = log_2(m+1)`; hence `L < 0.370 s + (c−1)/α`. [proved in note; followed]
  2. A square of a length-`q` exponent word starting at the minimum needs `(1−β)q < c−1`; ending at the minimum needs `2(2α−1)q < βs + 2(c−1)` (general `r`-th powers in §2). [proved in note; algebra re-derived]
  3. If `s ≥ 1000` and `c ≤ s/200`: every nonidentity shift changes at least 4 places of the exponent word and at least 6 places of the parity word (§§3–4). [proved in note; I re-derived the recursions, `2−α^{-1}−α^{-2}=0.971`, and the final inequality `(2β+β^2)s + (4+2β)c + … < αs − 4`]
  4. The hypotheses of 3 hold for `m ≥ 2^71`, `s ≤ 2^16384` via `m < 4115 s^2` (§5). [computational: continued-fraction certificate shared with `Cycle-product-band.md`]
  5. Any parse of the exponent word into single digits and earlier-copied phrases needs at least `log_α(1+βs/(c−1))` phrases. [proved in note; followed]
- **External inputs:** `m ≥ 2^71` only for claim 4.
- **Lean:** ingredient only. `PrefixGap.prefix_gap` (`x−y = 2^k t` and `O x k − O y k = 3^{oddCount} t` for two integers following the same parity prefix) is the difference identity of §1; `AgreementBudget.same_carry` is the companion carry statement. The overlap bounds themselves are not formalized.
- **Manuscript:** related but different. Corollary `cor:rotations` (lines 1890–1897) proves, asymptotically and using Baker–Wüstholz, that the Hamming distance to any nonidentity rotation divided by `log n` tends to infinity; the note's explicit "four/six places" and square bounds are elementary and are not in the manuscript. Asymptotically the manuscript statement supersedes claim 3.
- **Red flags:** none seen on a triage reading. `cycle_self_overlap.py` runs (0.4 s) and tests the identities on ordinary trajectories only. The note states its own limits (lines 33–35).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low–medium. Elementary and apparently sound on this reading; superseded asymptotically by `cor:rotations`.

### Cycle-single-residue.md (353 lines)
- **Kind:** proof note (asymptotic theorem + a rational counter-family + a short embedded Python check).
- **Subject:** On one hypothetical cycle, the starts that stay at or above themselves for `j` shortened steps ("survivors") must occupy many residue classes modulo `2^j` at some horizon; a family of rational cycles shows that parity and order alone cannot give this.
- **Main claims:**
  1. Theorem: every sufficiently large positive integer cycle has a horizon `⌊½ log_2 L⌋ ≤ j ≤ L` (`L` = bit length of the maximum) with `B_j > 7j/5` distinct survivor residues mod `2^j`. [proved in note, ineffective; uses Matveev]
  2. Consequently there are disjoint equal-size sets `I,J` of positions with `∏_I x_i ≡ ∏_J x_i (mod 2^j)`, `|I| = |J| ≤ 7j/25` (pigeonhole on `C(5k,k) > 2^j`). [proved in note; followed, `5^35 > 2^81` checked]
  3. Case `m ≤ 2^{L/16}` (§1): suffix minima from the minimum to the maximum give `B_j ≥ (5/3)(j − log_2 m)`. [proved in note; followed, `50/33 < 2^{3/5}` checked, margin `6·10^-4`]
  4. Case `m > 2^{L/16}` (§2): a block-parsing encoding gives `log_2 N ≤ bL + o(L)`, and `log_2 m ≤ (3·10^12+1) log_2(eN)` then forces `b > 10^-14`. [proved in note; followed in outline, the composition count not checked in detail]
  5. §3: for record-low denominators `N` of `1/log_2 3`, the mechanical word with `s = ⌊N/log_2 3⌋` ones gives a positive rational cycle with reduced denominator exactly `2^N − 3^s`, minimum → ∞, and exactly one survivor residue at every horizon. [proved in note; the `N=65, s=41` table reproduced exactly by running the embedded snippet]
- **External inputs:** Matveev's lower bound for linear forms in two logarithms, quoted as `ln Λ > −3·10^12 ln(eN)` via Evertse's lecture notes (constant not re-derived here; the manuscript uses `10^10` for the same form at lines 3317–3341).
- **Lean:** none found for the theorem (searched "surviv", "mechanical", "suffix"). The fact "equal parity prefix of length `j` ⇔ equal residue mod `2^j`" is `scalar_parity_prefix_dvd` / `VisitPacking.prefix_unique` (ingredient).
- **Manuscript:** not in the manuscript as a theorem. The rational mechanical family of §3 is the same family as the paragraph "Why a denominator condition is still needed" (lines 3658–3670) and §"Near-mechanical words and uncancelled denominators" (3713 ff.); the survivor-residue theorem is not there.
- **Red flags:** none seen on a triage reading. Two cautions: "sufficiently large" in claim 1 is astronomically ineffective in case §2 (it needs `2^{10^-14 j} > 7j/5` with `j ≥ ½log_2 L`), which the note does say ("the tiny exponent only serves to give an asymptotic contradiction", lines 78–79); and the note is explicit (lines 31–34) that the product congruence does not put the products on the cycle. No overclaim.
- **Triage class:** Conditional (Matveev's theorem with the quoted constant).
- **Priority for a full audit:** medium. An unconditional-in-form (but ineffective) theorem about hypothetical cycles; nothing else in the repository appears to rely on it.

### Cycle-single-return.md (116 lines)
- **Kind:** index or plan (an overview of the `Cycle-*` family with pointers and a run list).
- **Subject:** Explains the return equation `D x_0 = C`, why a contradiction needs a factor of `D` missing from `C`, and summarizes what ten other notes restrict.
- **Main claims:** (all are summaries of other notes, none proved here)
  1. A word closes on integers iff `D ∣ C`; a prime of `x_0` missing from `D` is allowed. [standard]
  2. Blocks with at most `L` odd steps and at least `E` halvings, `2^E > 3^L`, cannot repeat in a partition of a least period (`Cycle-block-rigidity.md`). [quoted]
  3. For `s=144114863982`, `N=228416655208`, `m ≥ 2^71`: at least 211,300,000 unordered pairs of opposite visits below `2m` with identical half counts (`Cycle-forced-cuts.md`); more than 2% of positions have unequal half totals (`Cycle-rank-obstruction.md`); `m < 2.964·10^21` (`Cycle-excursion-cost.md`). [quoted, computational]
  4. Finite lists of primes cannot decide integrality (`Cycle-finite-primes.md`, `Cycle-rational-control.md`). [quoted]
- **External inputs:** `m ≥ 2^71` in the quoted results.
- **Lean:** none found (overview note).
- **Manuscript:** not in the manuscript.
- **Red flags:** none. The note states twice that nothing here rules out nontrivial cycles (lines 22–23, 89–94). The example `823 → 695 → 587` with exponents `(1,1,3)` twice and `823 − 695 = 128` was checked.
- **Triage class:** Index or plan.
- **Priority for a full audit:** low. Useful as a reading order for the `Cycle-*` notes; contains no proof of its own.

### Cycle-spread.md (144 lines)
- **Kind:** proof note with exact arithmetic certificate (dated 15 December).
- **Subject:** Lower bounds on the proportion `u(W)` of shortened-map states of a hypothetical cycle that exceed `W` times the minimum, in four period ranges (19 inequalities).
- **Main claims:**
  1. Under `m ≥ 2^71`: for all periods `u(3) > 1/125`, …, `u(3.238) > 1/200000`; for `n ≤ 2^4096` e.g. `u(4) > 1/80`; for `2^125 ≤ n ≤ 2^4096` e.g. `u(5.25) > 1/10000`; four bounds for one 38-digit pair. [computational on top of a paper proof]
  2. §1: `log_2 m ≤ A·L + C` with `(A,C)` = (2,6), (2,12), (14.3,9) by range; `n > 2^36`. [proved in note + certificate; the Farey step `n = b(cn−ds) + d(bs−an) ≥ b+d` re-derived]
  3. §2: within a cell of `log_3(x/m)` of width `2^-k`, actual low starts have distinct length-`J` parity words. [proved in note; followed]
  4. §§3–4: weighted binary-tree bound (1) and the averaged necessary inequality (2) with phase discrepancy `Δ = 10^-6`. [proved in note; not checked in detail]
- **External inputs:** Barina's verification to `2^71`; Lagarias, "Ternary expansions of powers of 2", Lemma 2.2(i) (`|log_3 2 − s/n| ≥ n^{-14.3}/1200`, itself resting on Rhin's irrationality measure) for the all-period row only.
- **Lean:** none found for the result. Loosely related ingredients: `Precision.shell_count`, `ShellCrossing.*` (shell arithmetic for the manuscript's shell sections), `scalar_parity_prefix_dvd` (claim 3).
- **Manuscript:** the asymptotic counterpart is at lines 3984–3996 (`liminf #{x_i > 3L}/n ≥ 1/141`, same Lagarias exponent 14.3); the explicit 19 bounds are not in the manuscript. The note cites the manuscript-cited notes `Shell-excursion-packing.md` and `Phase-reciprocal-budget.md` as its sources. `research/FORMALIZATION.md` line 1067 lists this note as "not independently audited"; `research/STATUS.md` line 461 quotes its bounds; `Finite-band.md`, `Odd-density.md`, `Open-window-charge.md` and `Drop-factor-counts.md` build on it.
- **Red flags:** none seen on a triage reading. `cycle_spread.py` runs in 0.4 s and prints all 19 rows with positive slack (smallest: `W=4`, `u>1/80`, 3,726 millionths of a bit). Note that `u(W)` counts even shortened states too, so `u(4) > 0` does not by itself give "largest odd state `> 4m`" (that is the separate claim of `Cycle-residue-arc.md`). The note's scope statement (line 29, line 143) is accurate.
- **Triage class:** Conditional (Barina `2^71`; Lagarias Lemma 2.2(i) for the all-period row).
- **Priority for a full audit:** high. Not for a red flag, but because at least four other notes and `STATUS.md` build on it and §§3–4 (the weighted count and the averaging step) were not checked here.

### Cycle-target-position.md (280 lines)
- **Kind:** mixture (an elementary lemma, then a computer-assisted congruence statement).
- **Subject:** Which cycle states can drop to the minimum in four shortened steps, and which residues modulo 96/192/`2^J 3^K` are products of "survivor" states of a hypothetical bounded-height cycle.
- **Main claims:**
  1. §1 (no cutoff): for every odd cycle state `m ≤ y < 3m/2` with `y ≡ 2 (mod 9)`, either `z = (16y−5)/9` is on the cycle with `z ≡ 19 (mod 32)` and `F^2(z) = y`, or one of the two preceding odd states is at least `(64y−11)/9`. [proved in note; I re-derived every step]
  2. §2: assuming `m ≥ 2^71`, `s ≤ 2^16384` and at most `s/100000` odd visits above `9m/2`, each listed target is congruent modulo 96 to a product of 2–5 distinct survivors. [computational; depends on `Cycle-product-band.md`, `Cycle-product-transfer.md`, `Cycle-height-exclusion.md`, none in this batch]
  3. Every unit modulo 192 is a product of six or seven survivors; every unit modulo `2^J 3^K` is a product of survivors (distinct if `φ(2^J3^K) ≤ s/10^6 − 2`). [group-theoretic argument in §6 + certificate; argument read, not checked in detail]
  4. `T^4(P_0) − T^4(z) = 9(P_0 − z)/16` for a matching triple product. [proved in note; immediate]
- **External inputs:** `m ≥ 2^71` and the continued-fraction range (claims 2–3).
- **Lean:** none found (searched "target", "predecessor", `19`, "survivor").
- **Manuscript:** not in the manuscript.
- **Red flags:** one minor omission, confirmed. Lines 211–213 say "The residues 3 and 19 drop by step four, and 23 by step five, so only 7,15,27,31 mod 32 remain"; residue 11 mod 32 is not mentioned. A brute-force test (all `r + 32k`, `k < 400`) shows 11 mod 32 also first drops at step five, so the stated conclusion is right and only the sentence is incomplete. The residue arithmetic in §5 (`7·25 ≡ 15`, `7·13 ≡ 27`, `7·9 ≡ 31`, `11·25 ≡ 27·9 ≡ 19`, `9·29 ≡ 5`, `9·13 ≡ 21` mod 32) was checked. `cycle_target_position.py` runs in 3.9 s ("signatures 118", "small-period intervals 162", fraction `49441909465/68764022656`, "verified all 256 lifts"). The note itself warns that these are congruences and that the product "can land far above `m`" (lines 93–100); what the congruences are *for* is not stated, so claims 2–3 have no consequence drawn from them.
- **Triage class:** Conditional (verification limit `2^71`; three unaudited notes; Python certificate).
- **Priority for a full audit:** low. §1 is elementary and checked here; §§2–6 are an intricate conditional computation with no stated use.

### Cycle-ternary-extension.md (273 lines)
- **Kind:** mixture (group-theoretic lifting argument, a limitation statement, and a computer-assisted existence count).
- **Subject:** On a hypothetical cycle with few states above `Rm`, a power `u^j` of one actual state (or a product of distinct states) can be made congruent to an actual dropping state `z` modulo every `2^a 3^b`; why such finite matching cannot by itself exclude anything.
- **Main claims:**
  1. Theorem (§1): under `m ≥ 2^71`, `s ≤ 2^16384` and a row of the table (e.g. `H_4 ≤ s/6000`), there are a "good" state `u ≡ 11 (mod 16)`, `u ≢ ±1 (mod 9)` and a target `z ≡ 19 (mod 32)` with `u ≡ z (mod 3)`; then for every `q = 2^a 3^b`, `a ≥ 5`, `b ≥ 2`, exactly one class `j mod q/12` has `u^j ≡ z (mod q)`, with `j ≡ 3 (mod 4)`. [the lifting part (§2) proved in note and re-derived here; the existence of `u, z` is computational (§5) and depends on `Cycle-height-exclusion.md` and `Cycle-product-transfer.md`]
  2. For every `y ≡ 3 (mod 16)` prime to 3: `u^j v w ≡ y (mod q)` for distinct good states; and `q/24 − 1` distinct good states with product `≡ y (mod q)` when `2(q/24−1) ≤ s/D` (§3). [proved in note given §5; subgroup-growth argument read, not checked in detail]
  3. §4: powers of an actual good state reproduce any finite stretch of incoming and outgoing exponents of a dropping state (`P_i = x_i + 3^i 2^{-E_i}(P_0 − z)`), so finite matching excludes nothing; closing a full turn would need `2^{N+1} ∣ P_0 − z`. [proved in note; followed]
  4. `v_3(32 F^2(U)F^2(V)F^2(W) − 25 F^2(z)) = 2` for `U,V,W ≡ 11 (mod 16)` prime to 3 with `UVW ≡ z (mod 3)`. [proved in note; I re-derived it: 16× the expression is `≡ 225(U+V+W−z)` mod 81 and the sign sum minus the sign product is `±2`]
- **External inputs:** `m ≥ 2^71`; continued-fraction range `s ≤ 2^16384`.
- **Lean:** none found (searched "ternary", "good", `11`, note name).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. `cycle_ternary_extension.py` runs in 11 s and prints the fraction `105478232715/137528045312` and the three minimum period exponents 350/1000/1200 of the table. The note says plainly "These are congruences, not equalities of positive integers" (line 58) and "The conclusions are conditional restrictions on a hypothetical positive integer cycle" (lines 271–272).
- **Triage class:** Conditional (verification limit `2^71`; unaudited notes `Cycle-height-exclusion.md`, `Cycle-product-transfer.md`; Python certificate).
- **Priority for a full audit:** low. Mostly a limitation result (§4); no other note in this batch depends on it.

### Cycle-unrestricted-primes.md (240 lines)
- **Kind:** proof note (no script).
- **Subject:** Prime-power frequencies on a hypothetical cycle with no bound on period or maximum, and constructed integers `X` (products of cycle states) that share a long parity prefix with an actual state but fail to return modulo several prime powers.
- **Main claims:**
  1. Assuming `m ≥ 2^71`, `s ≥ 256`: for every prime `p ≥ 5` and `k ≥ 1`, the fraction of odd visits divisible by `p^k` is at most `min(1/2, 2.35/(k log_2 p))`. [proved in note; I re-derived the gap inequality `tρ ≤ (1−ρ)α + 0.586 + ρ log_2(1/ρ) < 2.35` and the constants]
  2. At least nine distinct primes divide the product of all odd states. [proved in note; `71/8.7305 = 8.13 > 8` checked]
  3. Inequality (2): `(1/s) log_2 W(P',S) ≥ (a/s)B − |S|F(B)` for the part of a product of `a` distinct states outside a prime set `S`. [proved in note; followed]
  4. With `A` = states `≡ 3 (mod 4)`: a multiple `X` of `P_A` with `X ≡ z (mod 2^L)`, `z ∉ A`; if `L ≥ 6N` then at each `r ≤ 6` at least three primes `p ∣ P_A` have `T^{rN}(X) ≢ X (mod p^{v_p(P_A)})` (four at `r=1`). [proved in note; numerical inequalities at `B=71` checked: `11.985 > 10.373`, `3.245 > 2.448`]
  5. Same with `2^L 3^K` and eight primes, `r ≤ 5`, omitting at most four exceptional states. [proved in note; `9.82 > 9.652` checked, the margin is small; the generation argument in §5 read, not checked in detail]
- **External inputs:** `m ≥ 2^71` (hypothesis, gives `B ≥ 71`). The lower bound `s ≥ 256` is attributed to `Cycle-product-band.md` but is far weaker than published bounds.
- **Lean:** ingredient only. `gcd(x_i, x_{i+d}) ∣ C_{i,d}` is the scalar analogue of `ExclusivePrimes.dvd_pairCarry` / `DominantPrime.gcd_mark_le` (stated there for the marks `2x+q`), and `PrefixGap.prefix_gap` gives identity (1). The frequency bound and the witness counts are not formalized.
- **Manuscript:** related, not the same. §"A bound on repeated prime divisors" (lines 2922–2960, `eq:gapcarry`, Theorem `thm:primesupport`) uses the same gcd-divides-carry principle for `z_i = 2x_i + Q` on segments, asymptotically; the cycle-specific bound `2.35/(k log_2 p)` and the constructed `X` are not in the manuscript.
- **Red flags:** none seen on a triage reading. §6 ("Why a nonreturn is possible") correctly explains that the non-return of the constructed `X` contradicts nothing. Claim 2 is weak information (nine primes among at least `2^29` distinct states).
- **Triage class:** Conditional (verification limit `2^71`); the argument itself is a paper proof, not audited.
- **Priority for a full audit:** low. Self-contained, constants verified here, no downstream use found.

### Cycle-variable-blocks.md (132 lines)
- **Kind:** proof note with a small exact checker.
- **Subject:** If one least period of a hypothetical cycle is partitioned into blocks of consecutive odd steps, each strictly contracting (`2^f > 3^h`, `h ≤ L`), then the block-boundary values span less than `2^{⌈L log_2 3⌉−1}`.
- **Main claims:**
  1. Theorem: `max b_j − min b_j < U/2`, `U = 2^{⌈L log_2 3⌉}`; same bound for the rise between boundaries on an open path with distinct block starts. [proved in note, given inequality (2) from `Cycle-block-rigidity.md` §2, which is outside this batch]
  2. Consequently distinct boundaries cannot agree on their first `E−1` shortened parity decisions, so no block with `f ≥ E−1` repeats. [proved in note; one line]
  3. §1: for `L ≥ 100` at most one pair `(h,f)` has slope gap `δ < η = 1/(4·3^{L/2})`; all other blocks cannot increase `(b−T)_+`. [proved in note; I re-derived (1), `T < U/8`, and the uniqueness of the exceptional pair]
  4. §2: the exceptional pair contributes at most `S_h/U_h` per pass; closing inequality `(2/3)C(E−1,L−1) > T` via `F(19/12) > (27/25)(3√3/2)` and `(27/25)^L > 8(2L+1)`. [proved in note; numerics checked: `F(19/12) = 2.8349 > 2.8059`, `1.08^100 = 2199.8 > 1608`]
  5. §3: `L < 100` by 99 integer inequalities. [computational]
- **External inputs:** none.
- **Lean:** none found (searched "block", "boundary", "rigid"). `PrefixGap.prefix_gap` gives the divisibility of a difference of two starts of the same word (ingredient).
- **Manuscript:** not in the manuscript in this form. The manuscript's contraction-stretch sections (1059–1323, "Counting low valleys and controlling long contraction windows") treat a different block model (runs of the pattern words `A=10`, `B=110`) with external inputs; this theorem is elementary and unconditional but assumes the strictly-contracting partition exists.
- **Red flags:** none seen on a triage reading. `cycle_variable_blocks.py` runs instantly ("Checked 99 fixed-point bounds and 9453 words"). The hypothesis is restrictive: nothing says a cycle admits such a partition (the overview `Cycle-single-return.md`, line 63, notes of one candidate period pair that it "admits no division into two strictly contracting words"), so the theorem excludes a class of words, not cycles.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium. Unconditional and short, but it rests on an inequality proved in `Cycle-block-rigidity.md`; audit the two together.

### Cycle-visit-count.md (301 lines)
- **Kind:** mixture (computer-assisted effective theorem, plus an elementary asymptotic count).
- **Subject:** A bound for the total "drift" `Δ_C = N_C ln 2 − s_C ln 3` summed over **all** positive integer cycles with minimum at least `2^71`, and an elementary `O(Y^h/(ln Y)^{3/2})` count for any `T`-invariant set on which `T` is injective (`h` = binary entropy of `log_3 2 ≈ 0.94996`).
- **Main claims:**
  1. `Σ_{C: m_C ≥ 2^71} Δ_C < 0.049835 < 1/20`. The note says this uses no verification of the conjecture below the cutoff. [computational: paper reduction (§§1–2) + integer certificate (§3)]
  2. Hence for any single cycle with `m ≥ 2^71`: `N = ⌈s log_2 3⌉` and `0 < N − s log_2 3 < 0.072`. [follows from 1]
  3. Reduction inequality (7): `(3 − 0.473·0.631·(4+10^-12)) W_o/3 ≤ A`, via stationarity of the reciprocal sum (3), the partition-of-unity weights (4) and the injectivity of `(x,L) ↦ (T^{L−j}(x), S_{L−j})` (6). [proved in note; I re-derived (3), (4), (5), (6), (7) and the weight total 0.473]
  4. Upper bound `A < 0.090008228364971 + tail` by a dynamic program over parity words of length 67–640. [computational; DP logic read, not re-derived]
  5. `#{x ∈ E : x ≤ Y} ≪ Y^h/(ln Y)^{3/2}` for any `E` with `T(E) ⊆ E` and `T` injective on `E`; hence `Σ_{m_C ≥ m} Δ_C ≪ m^{h−1}/(ln m)^{3/2}` (§4). [proved in note, given the fixed-barrier estimate of `Power-descent-fourier.md` §2 (not in this batch); charging argument followed, barrier estimate (8) not checked in detail]
- **External inputs:** none stated for claim 1 (the cutoff `2^71` is a restriction on which cycles are summed, not a use of Barina's verification). Combined with Barina's result the statement would cover every nontrivial cycle; the note does not say so explicitly.
- **Lean:** not this statement. The weaker constant-free analogue is formalized: `Sparsity.scalar_sparse` (manuscript Theorem `thm:sparse`) and `PeriodicTail.periodic_reciprocal_bound` (`Σ 1/|x| ≤ 1824` over periodic points with `|x| ≥ Q`). The constant 0.049835, the weights `λ_j` and the certificate are not in Lean.
- **Manuscript:** closely related. Theorem `thm:sparse` and `eq:tail` (lines 351–361) give the reciprocal bound 1824; the paragraph "An effective bound for high positive inputs" (lines 414–466) proves `Σ log(1+1/(3x)) < 0.014167` for inputs above `3·2^123` with certificate `merged_budget.py`. This note is the same kind of statement at the lower cutoff `2^71`, with a different test-function proof and a different script; it is **not** in the manuscript. Claim 5 is weaker than the manuscript's power-saving visit bounds (§`sec:paired`, and the abstract's `O(H^{α−0.000055})`), as the note itself says (lines 61–65).
- **Red flags:** none found, but this is the claim in the batch that most needs independent checking. `cycle_visit_count.py` runs in 3 s and prints `9767 251083 471228 472756`, `90008228364971` and `49835`, as in the note. Arithmetic checked: `0.0900082/1.80615 = 0.049834`; `0.072·0.693 > 0.049835`; `ln(256/243) = 0.05212 > 13/256`. The note states "This result does not exclude all cycles" (lines 40–41). Unconfirmed concern (not an error): the certificate's correctness depends on the claim that the prefix tests and the cap/rounding in the DP only *increase* `B` (lines 213–221); I did not verify the script against that description.
- **Triage class:** Computation log is too weak a label; class: Paper proof, not audited (with an unverified-by-kernel Python certificate for the constant).
- **Priority for a full audit:** high. It states a strong unconditional computer-assisted theorem about all cycles above `2^71` (in particular `N = ⌈s log_2 3⌉`), sharper than the manuscript's own paragraph at `3·2^123`.

### Cycle-width-structure.md (405 lines)
- **Kind:** proof note (asymptotic counting law) with a numerical checker.
- **Subject:** Entropy rate `h(R)` of the "ideal phase model" for runs of consecutive odd visits below `R` times the minimum, and the resulting asymptotic period bound for a hypothetical family of cycles with minima tending to infinity.
- **Main claims:**
  1. The number of ways to place `n` consecutive low odd decisions in the ideal phase model is `2^{n h(R)+o(n)}`, uniformly in the initial phase; `h` is continuous and strictly increasing. [proved in note; existence of the limit and (7)–(9) read, not checked in detail]
  2. Along any family of cycles with `m → ∞` and high-visit fraction tending to `q < 1`: `limsup (1−q) log s / log m ≤ (h(R)+H_2(q)+2q)/log_2 3`. [proved in note; uses `Cycle-odd-range.md` §1 for distinctness of words, outside this batch; final averaging step followed in outline]
  3. Exact formula (6) for `4 ≤ R ≤ 4·2^{1−β}`: `h(R) = (b−ε)log 3 + (γ−η)log F_d + η log F_{d+1}`, `F_{j+2} = 4F_{j+1} − F_j`, `F_0=2`, `F_1=8`. [proved in note; I checked the recurrence and evaluated (6) at `R=4` (0.82775) and `R=4.5` (0.89827), matching the table]
  4. Backward pair bound (4): `Z^3 ≤ (VW)^2 UT ((G_1⋯G_l)_{00})^3` under the hypotheses of `Cycle-reverse-norm.md` §3. [sketch; "apply the reverse bound separately, take cube roots and sum" was not checked]
  5. `lim_{R→∞} h(R) = α H_2(1/α)`. [proved in note; plausible, not checked]
- **External inputs:** none.
- **Lean:** none found (searched "width", "phase model", "label").
- **Manuscript:** not in the manuscript. The manuscript's §"Parity complexity of a narrow height shell" (3283–3475) counts parity words in a shell by a different (packing) argument and gives explicit rather than entropy-rate statements.
- **Red flags:** none seen on a triage reading. The checker runs in 0.5 s and reproduces every enclosure in the §6 table and the group counts `(2,3),(3,8),(5,30),(7,112),(12,4141)`. The theorem is about an ideal model and an asymptotic family; the note says so ("Formula (1) alone gives no new exclusion at `R=4.4`", lines 49–50; "They give no assertion that all such patterns are realized", lines 402–404). Note for a later auditor: for `R=4`, (1) gives `s ≤ m^{0.522+o(1)}`, which is compatible with the continued-fraction lower bound `s ≳ m^{1/2}`, so no contradiction is available from it alone.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low–medium. Long and technical; asymptotic only; used (by reference) in the `Cycle-four-band` chain only through claim 4.

### Cycle-window-products.md (368 lines)
- **Kind:** proof note (with one embedded exact check).
- **Subject:** Exact multiplicative relations `∏_{i∈I} x_i = ∏_{j∈J} x_j` among the odd states in a window of a hypothetical cycle of length about `log_3 m`.
- **Main claims:**
  1. For `m ≥ 2^64` and a window of `k = ⌊L − 5 log_3 L⌋` (`L = log_3 m`) odd states from the minimum, or the odd states among any `k` consecutive shortened inputs: two different subsets of the same size have different products. [proved in note; I re-derived §1 (two-sided expansion, valuations (1)) and §3 (vanishing of both linear-form coefficients, first moment, 3-adic leading term)]
  2. For subsets of different sizes there is at most one relation per size difference after cancellation; more than `0.992·2^n` (minimum window) or `0.96·2^n` (arbitrary window) distinct subset products. [proved in note; counting in §5 followed, `2^-7 + Σ_{D≥2} 2^{-6.4D} = 0.00795 < 0.008` checked]
  3. All relations disappear on removing at most `1+⌊log_3 n⌋` consecutive positions; at half length at most one relation remains (§4). [proved in note; valuation argument read, the second-moment step not checked in detail]
  4. No relation at all on any window of `⌊2 sqrt(log_2 m)⌋` shortened inputs (§6). [proved in note; followed]
  5. The size conditions (2)–(3) hold for all `m ≥ 2^64` (§7). [finite exact check for `2^64 ≤ m ≤ 2^{10^18}`, Matveev beyond]
- **External inputs:** Matveev's two-logarithm bound with constant `4·30^6·3^6 < 3·10^12`, used only for `log_2 m ≥ 10^18`. No verification limit is used (`2^64` is a size threshold).
- **Lean:** not this statement. Related and formalized for a different object: `DominantPrime.window_full_rank_of_large` and `full_multiplicative_rank` (manuscript Theorem `thm:dominantprime`) give *no multiplicative relation with any integer exponents* among the marks `2x+q` of a window whose entries exceed `q^{L−1}3^{L(L−1)/2}`, i.e. windows of length about `sqrt(2 log_3 m)`. The note treats the states themselves, much longer windows, and only exponents in `{−1,0,1}`.
- **Manuscript:** related material at lines 2994–3019 (`cor:primerank`, `thm:dominantprime`); the long-window subset-product theorem is not in the manuscript.
- **Red flags:** none seen on a triage reading. The embedded Python check (lines 326–343) runs in under a second and passes; the §7 inequalities `52.3 < 64`, `3.8·10^14 < 6.9·10^17`, `4·30^6·3^6 = 2.13·10^12` were recomputed. The note states "These results do not exclude a cycle" (line 54) and warns that congruences modulo 32 are a different condition.
- **Triage class:** Conditional (Matveev's theorem, for `m ≥ 2^{10^18}` only); otherwise a paper proof, not audited.
- **Priority for a full audit:** medium. A clean unconditional-in-form statement that could be cited next to `thm:dominantprime`; apparently sound on this reading.

### Cyclic-weights.md (82 lines)
- **Kind:** proof note with exact certificate (dated 15 December).
- **Subject:** A necessary condition on the period pair `(n,s)` of a nontrivial cycle from a redistributed window cost: `0 < 2^71 (n ln 2 − s ln 3)/n < 0.127`.
- **Main claims:**
  1. Under Barina's verification below `2^71`: `0 < Q = 2^71(n ln 2 − s ln 3)/n < 0.127`. [computational on top of the paper argument of `Odd-density.md` §§1–4, which is outside this batch]
  2. In coordinates `(n,s) = i(B,A) + j(D,C)` this forces `15i < 16j`; hence `i ≤ j` for `n < 17B+16D = 1837773102255`. [proved in note given 1; the two-pass bootstrap in §3 followed]
  3. Period census: 30 admissible periods below `2^40`, 119 below `2^41`; period 1,723,564,774,651 excluded; smallest survivor 114,208,327,604; at that period `m < 2376·2^60`. [computational]
  4. The cyclic identity `Σ_i V_i = kW/r` for the redistributed cost. [proved in note; immediate]
- **External inputs:** Barina's verification below `2^71`. The statement about `2376·2^60` is explicitly a target "not verified here".
- **Lean:** none for this bound. `EvenCharge.lean` formalizes the separate cleared-carry identities mentioned in the same manuscript paragraph, not the weighted count.
- **Manuscript:** the manuscript states the stronger `0 < 2^71(n ln 2 − s ln 3)/n < 0.1243` at lines 467–474, citing `Shared-lifts.md` (and `0.12207` on segments at line 530, citing `Open-prefix.md`). `Shared-lifts.md` line 54 uses "the earlier cyclic result" (this note's `15i<16j`, i.e. the lower period `16B+15D`) as its first step. So this note is superseded in strength by `Shared-lifts.md` but is a link in the proof the manuscript cites.
- **Red flags:** none seen on a triage reading. `cyclic_weights.py` runs in 0.4 s and prints "Verified scaled gap cap 127/1000 given the base lemma", `m < 2376 * 2^60`, and the census 34→30 and 141→119. Its own output says "given the base lemma": the base lemma is `Odd-density.md`, not audited here.
- **Triage class:** Conditional (Barina `2^71`; unaudited note `Odd-density.md`; Python certificate). Superseded in strength by `Shared-lifts.md` (0.1243).
- **Priority for a full audit:** high. The manuscript's line 467–474 claim cites `Shared-lifts.md`, whose proof starts from this note's result; the chain `Odd-density` → `Cyclic-weights` → `Shared-lifts` should be audited as one unit.

### Decode-collisions.md (208 lines)
- **Kind:** proof note (asymptotic entropy argument) with an exact integer certificate for one finite count.
- **Subject:** For a primitive positive *rational* return (integer cycles are the case `h=1`) compared with a shift of itself by `ℓ` odd steps: a count of pairs of block histories with the same ternary residue forces a positive proportion of high states or of "discrepancies" `d_i = A_{i+ℓ} − A_i − P` of a given type.
- **Main claims:**
  1. If `Γ = h(1 + max(1,|ℓN−Ps|)/(sδ)) ≤ s^{1/200}`, then for all sufficiently large `s` more than `10^-6 s` indices have (`x_i > 6m` or `d_i = 0`); same with (`> 9m` or `d_i` even) and (`> 9.5m` or `|d_i| ≠ 1`). [proved in note, asymptotic and ineffective; finite block bound computational]
  2. Block collision bound: for `B = 40` and every clock, the number `E_C` of ordered pairs of admissible level words with equal residue mod `3^B` satisfies `log_2 E_C ≤ Bα − 3/4` (table of three maxima). [computational; `decode_collisions.py` reproduces `5217860516251301664` and `7018389423902396400` against `3^40 = 12157665459056928801`]
  3. `H(r) + 2H(U|r) ≤ log E_C` (why counting pairs suffices, §4). [proved in note; followed]
  4. Preliminary: `δ < s^{-1/100}` eventually under the hypothesis (§1). [proved in note; `1.016·1.53 < (1−p)α` checked]
- **External inputs:** none (uses the entropy conventions of `Decode-entropy.md` and the signed-size bound of `Gaps-dense.md`, both unaudited; `Gaps-dense.md` is outside this batch).
- **Lean:** none found (searched "discrepan", "collision", "clock", "signed"; the hits are unrelated uses of the words in `EndpointDefect`, `Entropy`, `OrbitFingerprint`, etc.).
- **Manuscript:** not in the manuscript. Same circle of ideas as the "Near-mechanical denominator bound" (lines 3731–3760), which compares a word with its inverse rotation `sd ≡ 1 (mod n)` and counts parity mismatches; the Decode notes work in exponent coordinates and use entropy counts.
- **Red flags:** none seen on a triage reading. Depth: read in full, the entropy bookkeeping of §§2–4 not re-derived. The hypothesis `Γ ≤ s^{1/200}` is a regime assumption (for an integer cycle it needs roughly `sδ ≥ s^{-1/200}`), and "sufficiently large `s`" has no stated onset (the note says so, lines 206–207). The note says the alternatives "do not exclude a cycle that realizes them often" (lines 33–34).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Asymptotic, ineffective, regime-conditional; no downstream use outside the Decode family.

### Decode-density.md (197 lines)
- **Kind:** proof note (asymptotic), with integer tests of identities.
- **Subject:** In the inverse-shift comparison of a rational return with itself, a vanishing fraction of nonzero discrepancies forces almost all numerators to be superpolynomially large.
- **Main claims:**
  1. For `ℓN − Ps = 1` with `3^ℓ > 2^P`: if `p = Pr(d_i ≠ 0) → 0` then `Pr(y_i ≤ s^D) → 0` for each fixed `D`. [proved in note, asymptotic]
  2. Numerical version: if `sδ ≤ 1` and `h(max x/min x)(1+1/(sδ)) = s^{o(1)}`, then for large `s` more than `0.004 s` positions have `d_i ≠ 0`. [proved in note; I checked `Ψ(1/250) ≈ 0.1205 < α/(σ+1) = 0.1326`]
  3. Total-variation bound (2) for `log z_{i+1} − log z_i − α + T_i`, and the entropy lower bound (3) `H(Z_i) ≥ (ρν/(σ+1) − o(1)) log s`. [proved in note; (3) depends on the separation estimate `‖jα‖ ≫ j^{-σ}`, `σ = 219/20`]
  4. Encoding bound (4) via the ternary expansion (5) of `z_i/h`. [proved in note; read, not re-derived]
  5. §4: the orientation condition can be dropped when `t = ℓN−Ps = o(s)` and `sδ/t` is bounded. [sketch-level; half a page]
- **External inputs:** none published; it relies on the "elementary separation estimate" of `Drop-reset-height.md` §1 (an irrationality-type bound for `log_2 3` with exponent `219/20`, proved in that unaudited note, outside this batch).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Comparable in spirit to `cor:absolutelag` (lines 2593–2600: many polynomially bounded visits force `≫ n` parity mismatches at every lag up to `C log n`), but here the lag is the inverse shift, of size comparable to `s`.
- **Red flags:** none seen on a triage reading. The note states its own limits ("It does not prove that many heights are small", line 29; "gives no finite onset", line 171). Unconfirmed concern: everything quantitative depends on the exponent `σ = 219/20` from `Drop-reset-height.md`; if that elementary estimate has a gap the note falls back to published irrationality measures (Rhin), which would also suffice for the qualitative claims but change the constants.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low (medium only if `Drop-reset-height.md` is audited and the Decode family is to be quoted).

### Decode-entropy.md (379 lines)
- **Kind:** proof note (asymptotic entropy inequalities) with an exact checker for constants and block counts.
- **Subject:** Forward and backward "decoders" that recover the starting index of a rational return from its signed-difference recurrence, and the lower bounds on exceptional steps that follow from `H ≥ log s`.
- **Main claims:**
  1. If `L_* = h(M/m)(1+|t|/(sδ)) ≤ s^{1/50}` then for large `s` more than `s/1000` steps are "bad" (`|d_{i+1}| ≠ 1` or `a_i` even); `0.00174 s` if `L_* = s^{o(1)}`. [proved in note; I recomputed the right side of (3) at `λ=1/50`, `p=0.001`: `1.58491 < α = 1.58496`, a margin of `5·10^-5`]
  2. If all `a_i ∈ {1,3}`, `t` odd, `L_* = s^{o(1)}`: `Pr(a_i ≠ b_i) > 0.1433` and `Pr(|d_i| > |d_{i+1}|) > 0.01755`. [proved in note; (9) at `p = 0.1433` evaluates to `1.58479 < α`, checked]
  3. Finite inequality (5): `log s ≤ H(d_i) + L·A + (J−L)·B_q` for any number `q` of ternary digits. [proved in note; followed]
  4. Trit identities (7) and the consequence (8) for all-odd exponents. [proved in note; not checked in detail]
  5. §6: if `h(1+1/(sδ)) = s^{o(1)}`, more than `10^-11 s` indices have `x_i > Rm` or `a_i ∉ 𝒜`, for four alphabets (e.g. all positive exponents, `R = 3.83`). [proved in note given the certified block counts `2^j B_k^2 ≤ 3^k`; computational part reproduced: `decode_entropy.py` (9 s) prints the savings 17, 9, 5 for the last three rows]
- **External inputs:** none.
- **Lean:** none found. (`Entropy.lean` is the manuscript's binary-entropy bound for parity words, not these decoders.)
- **Manuscript:** not in the manuscript; see the remark under `Decode-collisions.md`.
- **Red flags:** none seen on a triage reading. All statements are asymptotic with no onset ("These finite tests do not give an onset threshold", lines 279–280) and are conditional on `L_*` or `h(1+1/(sδ))` being small, which is not known for a hypothetical cycle. The margins in claims 1–2 are thin (fifth decimal of `log_2 3`) but are certified by rational intervals in the script according to the note; I did not read the script.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low–medium. Foundational for the other Decode notes (its §1 conventions are reused), otherwise no downstream use.

### Decode-excursions.md (186 lines)
- **Kind:** proof note stating a *finite* inequality, with an integer checker for the margins.
- **Subject:** For any primitive positive rational return and any shift `ℓ` and integer `P`: few nonzero discrepancies force a definite fraction of very high states.
- **Main claims:**
  1. For every real `R ≥ 1`, with `L = max(640, ⌈16 log_2(hR)⌉)`: `1 ≤ (L+768)·p + (32/7)·Pr(x_i > Rm)`, where `p = Pr(d_i ≠ 0)`; no assumption on drift, orientation, exponent cap or coprimality. [proved in note; I re-derived the charging inequality (6), the small-difference case, and the corollaries below; §§2–3 followed but not re-derived]
  2. Integer cycles: if `p ≤ 1/8192` then `Pr(x_i > 2^{1/(64p)} m) > 1/8`. [follows from 1; arithmetic `1409p + 1/4 < 3/7` checked]
  3. For `h = 1` and all heights at most `2^40 m`: every comparison has `p ≥ 1/1408`. [follows from 1]
  4. On a suitable interval of length `B = 2^{⌊n/14⌋}` after a low match with `|z_i| = Q`, all signed values `z_j` are distinct (§2). [proved in note, using two separation bounds for `‖u·log_2 3‖`]
- **External inputs:** none published. Internal inputs: the continued-fraction certificate `‖uα‖ > 1/(8230u)` for `u ≤ 2^8192` (`Drop-elementary-period.md`, in this batch, and the shared script) and the explicit bound `‖uα‖ > 2^-625 u^-11` extracted from the "auxiliary polynomial proof" of `Drop-reset-height.md` §1 (outside this batch, unaudited).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. It is an effective counterpart of the "Near-mechanical denominator bound" (lines 3731–3760): for the mechanical rational family (`p = 1/s`, denominator `≈ 2^N`) inequality (1) holds only because `L ≈ 16N`, which I checked is consistent.
- **Red flags:** none found. Unconfirmed concern (not an error): case `n ≥ 8192` of §2 rests entirely on the constant `2^-625 u^-11`, i.e. on an elementary irrationality estimate for `log_2 3` proved in `Drop-reset-height.md`; the note re-derives the constant in four lines (112–119) from that proof's notation, which I could not check without that note. `decode_excursions.py` runs in 2 s ("all interval, separation and counting margins certified"). The note says the estimate "does not supply the reverse implication" (lines 34–35).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high. It is the only Decode result that is finite, effective and assumption-free (a strong unconditional statement about every rational return), and its proof depends on an unaudited elementary Diophantine estimate.

### Decode-neighbors.md (238 lines)
- **Kind:** proof note (construction + asymptotic counting inequality) with a small checker.
- **Subject:** Backward ternary decoding of several aligned rows of a rational return: two rows are always locally ambiguous, three rows can be inconsistent, and a global count charges the ambiguities.
- **Main claims:**
  1. With exponents in `{1,2}`: every finite path of the simultaneous inverse tree is realized by positive integer rows; for two rows every branch extends to any depth. [proved in note; realizability argument read, plausible, not checked in detail]
  2. Three rows can have no common three-step history although every pair has arbitrary finite histories: `h=1`, labels `(0,0,1)`, differences `(0,6,15)`. [proved in note; I recomputed the tree by hand: predecessors `(0,8,19)` and `(0,4,10)`, then `(0,5,13)`, all as stated, each meeting three classes mod 3]
  3. At most `2^{rL}` of the `3^{(r−1)L}` difference tuples mod `3^L` admit an `L`-step past (fraction `≤ (8/9)^L` for three rows). [proved in note; one-line count]
  4. Theorem: if `Λ = h(M/m)(1+max(1,k)/(sδ)) ≤ s^{1/50}` then for large `s`, `p + w > 0.005`; with exponents in `{1,2}`, `p > 0.007` (and `> 0.0097` if `Λ = s^{o(1)}`). [proved in note; I recomputed the three constants from the final inequality with `q=r=1/500` and `q=1/50, r=0`: thresholds `0.00507`, `0.00710`, `0.00975`; the weighted-tree proof of (4) was read, not re-derived]
- **External inputs:** none (uses `Gaps-dense.md` for the signed size bound).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. `decode_neighbors.py` runs in 0.6 s ("feasible triple residues 21219 of 59049", "strict transfer inequalities passed"). The note is explicit that "the argument does not force any upper bound on `E, J, w`" (line 234).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Asymptotic and regime-conditional; the three-row example is a nice sanity fact, verified here.

### Decode-ternary.md (414 lines)
- **Kind:** mixture (counter-constructions showing what local ternary information cannot decide, plus a positive recovery statement for genuine returns).
- **Subject:** The signed-difference recurrence `2^T z' = 3z + E(d)` for two odd paths; whether the exponents can be decoded from signed states and ternary digits before the two rows are identified as shifts of one cycle.
- **Main claims:**
  1. Identity (1) for the signed state `z = 2^{d^+}y − 2^{d^-}x`. [proved in note; I re-derived it]
  2. Lifting lemma: every finite string of local choices lifts to two paths of positive odd integers with prescribed ternary precision of the starts (§1). [proved in note; read, plausible]
  3. An eight-step "switch" (two word pairs with the same composite map `z' = (3^8 z + 3449)/2^14`) gives at least `2^{2⌊(s−1)/32⌋}` paired paths with identical signed endpoints, exponents at most 3 (§2). [proved in note + checker]
  4. Closed signed integer loops (A, B, C of 78, 366, 129 steps) concatenate to pairs of positive rational cycles with integer signed differences `1 ≤ z_i ≤ 8725` at every position, equal exponent histograms, and denominators `2^{Ω(s)}`; they violate the scalar test (3) `U > 1/(3δ)` that a genuine shift must satisfy (§§3–4). [proved in note + checker; (3) follows from Jensen, I checked the final convexity comparison]
  5. §5: in a genuine inverse-shift comparison with `δ < 1/ℓ`, two adjacent signed numerators recover `T_i` and `d_i` at all but `O((s/ℓ) log 2ℓ)` positions, and at all positions if `δ ≤ 1/(ℓ+2s)`. [proved in note; uses the `κ ≫ ℓ^{-11}` estimate of `Drop-reset-height.md`; read, not checked in detail]
- **External inputs:** none (internal: `Gaps-dense.md`, `Gaps-obstruction.md`, `Drop-reset-height.md`, `Denominator-83.md` for the return formula).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note says "Neither construction gives a nontrivial integer cycle" (line 38). `decode_ternary.py` runs in 0.15 s; its last lines show the `(306,485)` test with 12 sign ambiguities at shift 15, as the note states (lines 408–413).
- **Triage class:** Heuristic or exploratory (a map of what a decoding strategy can and cannot use; the individual constructions are proved, but no theorem about cycles is drawn).
- **Priority for a full audit:** low.

### Denominator-83.md (168 lines)
- **Kind:** computation log with a short proof (an enumeration theorem), motivated by a numerical coincidence.
- **Subject:** All positive rational cycles of the odd-step map with mean halving count `12/7` whose reduced denominator divides `2^12 − 3^7 = 1909 = 23·83`; there are exactly 83.
- **Main claims:**
  1. Exactly 83 such cycles up to rotation (least periods 7, 14, 21, 28, 42, 84 with 66, 8, 5, 2, 1, 1 cycles); all keep the factor 83, three cancel 23; minima `109/83`, `157/83`, `65/83`; the longest has minimum `139/1909`. [computational, exhaustive; **independently reproduced here** with a 30-line script: stop counts 2299/159/4/83, longest trace 101, the same period/denominator table and the same three minima]
  2. Finite-search justification: the least scaled state satisfies `m < 4·1909`, leaving 2,545 candidates (§2). [proved in note; `(13/4)^7 < 2^12` checked]
  3. Theorem: for all counts with `log_2 3 < N/s < 2` and every divisor `Q ∣ D = 2^N − 3^s` with `Q^3 ≤ D^2`, the number `B(N,s)` of cycles with denominator dividing `D` is at least `Q`, with equality only at `(12,7,83)`. [proved in note: necklace count for `N ≥ 50` (followed), finite check of 20 pairs for `N < 50` (computational, not reproduced)]
  4. Prime-index corollary (`p·P(p) ∣ D ⟹ B ≥ P(p)`, equality only for `p = 23`). [proved in note given 3 and an elementary prime-counting bound from `Successor-rank-loss.md`]
- **External inputs:** none (Lagarias 1990 is cited for background on rational cycles only).
- **Lean:** none found (searched "1909", "necklace"). The return formula `C/D` is the scalar case of the manuscript's rational periodic point (`Rational.lean`), an ingredient only.
- **Manuscript:** not in the manuscript. (The manuscript cites Lagarias's rational-cycle correspondence at line 1257 for a different census.)
- **Red flags:** none. The match "83 cycles ↔ 83 = 23rd prime" is a coincidence, and the note says so itself ("The counting rule was selected after observing the match", line 158; "no structural correspondence", lines 18–20). `denominator_83.py` runs in 1.5 s ("all periods 83 cap four 67").
- **Triage class:** Computation log.
- **Priority for a full audit:** low. Finite, reproduced, and of curiosity value only.

### Denominator-phase.md (136 lines)
- **Kind:** proof note with a finite checker.
- **Subject:** For a primitive positive rational return, a lower bound on the number `k̄` of length-`ℓ` windows (averaged over the shifts with `ℓN ≡ gcd(N,s) mod s`) whose halving sum differs from `⌊ℓN/s⌋`, in terms of `s` and the reduced denominator.
- **Main claims:**
  1. `s ≤ (1/α − 1/(2α^2)) k̄^2 + (2 + 1/α + H) k̄`, `H = log_2(sh) + Δ`, `Δ = N − log_2(2^N − 3^s)`. [proved in note; (4) re-derived here; the weighted level count (3) and the gap bounds read, not re-derived]
  2. With an exponent cap `A`: `s ≤ k̄^2/(2α) + (2 + (H+A)/α) k̄`. [proved in note; not checked]
  3. Hence every nontrivial positive integer cycle has `k̄ ≥ α·sqrt(2s/(2α−1)) − O(log s)` (coefficient `> 1.52`), given `Δ = O(log s)`. [follows from 1 and a logarithmic estimate]
- **External inputs:** for claim 3, a bound `Δ = O(log s)`, i.e. a polynomial lower bound for `|N log 2 − s log 3|`; the note takes it from `Drop-reset-height.md` §1 (unaudited, outside this batch), but any published two-logarithm bound (Rhin; Baker–Wüstholz) gives the same `O(log s)`.
- **Lean:** none found (searched "phase", "window sum").
- **Manuscript:** not in the manuscript, but it is the exponent-coordinate analogue of the "Near-mechanical denominator bound" (lines 3731–3760: `log_2 Q > n/(2r+2) − 1 − log_2(s/δ) − (b−1)log_2 3`), which also yields a mismatch count of order `sqrt(n)` for `Q = 1`. The note's constant is explicit and its counting of levels is different.
- **Red flags:** none seen on a triage reading. `denominator_phase.py` runs in 0.3 s (no failures; it tests 9,339 primitive words). The note says "No upper bound forcing `k̄` below either threshold has been proved. Dense mismatches remain possible" (lines 127–128).
- **Triage class:** Paper proof, not audited (claim 3: Conditional on a two-logarithm lower bound).
- **Priority for a full audit:** medium. A short unconditional inequality with a clear statement about integer cycles; the proof of (3) is terse and deserves a careful reading.

### Denominator-switch.md (221 lines)
- **Kind:** proof note (explicit construction) with a Python certificate and an optional C++/GMP check.
- **Subject:** Pairs of primitive rational returns with exponents in `{1,2}`, differing by one adjacent swap `12 → 21`, whose reduced denominators have about `sqrt(N)` bits and about `N` bits respectively, while both minima are exponentially close to the same integer.
- **Main claims:**
  1. Exact identity: with `k = ∏p_i` blocks and swaps placed at multiples of each `p_i`, `TC/D = B/H` and `h = TH/gcd(B,T)`; every prime of composite order cancels (§1). [proved in note; I re-derived the geometric-sum identity and `gcd(C,D) = J·gcd(B,T)`]
  2. After one extra swap `C' − C` is a unit mod `D`, so `gcd(C',D)` is coprime to `gcd(C,D)` and `h' ≥ J`. [proved in note; followed]
  3. Theorem: for infinitely many counts with `N − s log_2 3 → 0^+`: `log_2 h = N^{1/2+o(1)}`, `log_2 h' = N − O(sqrt N (log N)^5)` (§2). [proved in note; uses the `ε ≫ b^{-219/20}` estimate of `Drop-reset-height.md`; size estimates read, not re-derived]
  4. Both minima lie within `2^{-Ω(sqrt N)}` of one integer `m`, and `≫ log N` odd steps on either side agree with the integer orbit of `m` (§3). [sketch-level in places; not checked]
  5. Examples with slot periods (5,7) and (23,83): table of bit lengths. [computational; the Python certificate was run (3.7 s) and gives bounds `D ≥ 2^47203827`, `h < 2^2596331`, `h' > 2^44607496`, consistent with the table; the exact bit counts in the table come from the C++/GMP program, which I did not compile or run]
- **External inputs:** none published; internal `Drop-reset-height.md`, `Successor-balanced.md`, `Successor-rank-loss.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. It complements the manuscript's statement at lines 3713–3803 that denominators of near-mechanical words do not cancel: here cancellation is shown to be unpredictable from drift and local data.
- **Red flags:** none seen on a triage reading. The note is a limitation result and says "Both rational cycles have nontrivial denominators" and "It does not establish that either example passes every known necessary condition for an integer cycle" (lines 34–38). The clause about "prime-index products" (line 31) belongs to the exploratory prime-index thread of the `Drop-factor-*`/`Successor-*` notes and has no arithmetic consequence here.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low.

### Dilated-sums.md (194 lines)
- **Kind:** proof note with an exact-arithmetic checker and Lean-checked local lemmas.
- **Subject:** For a nontrivial positive integer cycle of the shortened map with period `n`, minimum `m` and reduced period `q = n/gcd(n,s)`: long stretches of states in `[m, 4.499999m]` are impossible, via collisions of sums of up to four aligned states and dilation of the collision by primes.
- **Main claims:**
  1. If `n > 2^4096`, every cyclic interval of `⌊n^{9/10}/2⌋` consecutive inputs contains a state `> 4.499999m` (length `⌊q^{9/10}/2⌋` if `q > 2^3600`). No verification premise. [proved in note; steps 2–5 below]
  2. One-row count: on a low stretch the digit vectors are distinct, which excludes `log_2 m ≤ 2.39·log_2 Q` (§2). [proved in note; inequality `0.9L − 40 ≤ 0.36908(BL+10)+1` re-evaluated here, margin 19.7 bits at `L = 3600`]
  3. Collisions of `h ≤ 3` sums force equal digits; for `h = 4` the only temporary difference is a pair two steps apart with weights `3, 4` (§3). [proved in note; followed step by step; the phase-gap pattern 2/3 and `3δ_t + 4δ_{t+2} = 0` re-derived]
  4. Prime dilation (`P(X)^d ≡ P(X^d)` mod `d`, lift because the count is `< d`) reproduces the collision at `d` times the offsets, `d ∈ {5}, {5,7}, {29,31,37}` (§4). [proved in note; the new common frame for all starts in the `d`-fold sumset was read, not re-derived]
  5. Power sums at the dilation factors separate rows; a Fourier/convexity lower bound on the collision probability gives the contradiction (§§5–6). [proved in note; I checked the convexity argument and all six endpoint inequalities of the final table (margins 34.8, 17,930 and 30,860 bits at the tight ends); the Newton-identity Lipschitz bound `< 1/40` is checker-only]
  6. For all `n`, more than `n^{1/10}` positions are high. [conditional: for `n ≤ 2^4096` it uses `Finite-band.md`, which assumes the 2^71 verification]
- **External inputs:** none published for claim 1, but three unaudited internal notes: `Signed-pade.md` §5 (`m < q^{5.13}/3` for `q ≥ 2^{10^6}`, an explicit Padé bound for `|n ln 2 − s ln 3|` with a Chebyshev-type estimate from Broadbent–Kadiri–Lumley–Ng–Wilk), `Entropy-bridge.md` (`m < q^{5/2}` for `4096 ≤ log_2 q < 10^6`, from a continued-fraction certificate), and for claim 6 `Finite-band.md` (Barina 2^71).
- **Lean:** `ColoredCarry.OrderedSums` holds the local arithmetic only: `weighted_pair` (the `3u + 4v = 0` step of §3), `four_reset`, `isolated_three_reset`, `prime_shift_on_sumset`, `shiftSum_frobenius`, `shiftSum_vanish` (the Frobenius dilation of §4 for an arbitrary additive functional), `lift_count` (the lift for counts up to 28). These are ingredients. The frame, the size estimates, the power-sum separation, the Fourier bound and the theorem itself are not formalized, as the note says (line 8).
- **Manuscript:** not in the manuscript. The nearest manuscript statement is the asymptotic count `liminf #{x_i > 3L}/n ≥ 1/141` (lines 3984–3996), which has a different proof and a different range.
- **Red flags:** none confirmed. Two points for an audit. (a) The whole theorem rests on `Signed-pade.md`; I read that note (129 lines) because an "elementary" exponent 4.13 looked too strong. Its asymptotic exponent `11.714/2.814 ≈ 4.16` is in line with the published symmetric-kernel measures it cites (Salikhov; Bouchelaghem–He–Li–Wu), its integer identities check (`2·28·30·35·35·40·42 = 70^2·840^2`), and `signed_pade.py` passes (0.9 s), so the concern is withdrawn at triage level; the note still needs a real audit, and the preprint it credits (hosted at hexagonmath.org) could not be checked. (b) §4's frame for the sumset (line 98, independence of the representation of `s'`) and §5's root comparison are the least routine steps and were not verified here. `dilated_sums.py` passes (0.3 s).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high. A strong unconditional statement about every cycle with `n > 2^4096`, partly Lean-backed, resting on an unaudited Diophantine note.

### Dilated-triples.md (125 lines)
- **Kind:** proof note with checker; the three-summand precursor of `Dilated-sums.md`.
- **Subject:** Same setting with threshold `4.39m`, sums of three aligned states and dilation by 5 and 7.
- **Main claims:**
  1. If `n > 2^4096`, every cyclic interval of `⌊n^{0.995}/2⌋` consecutive inputs contains a state `> 4.39m` (length `⌊q^{0.995}/2⌋` when `q ≥ 2^{10^6}`). [proved in note; read in full, followed §§2–3, constants of §5 spot-checked: `1.67808·0.34659 = 0.5816`, `B − 1.010 − 0.5816B > 0` at `B = 2.75`]
  2. A three-sum collision on a low stretch forces the linear recurrence `P(E) b_t = 0` for the true parity bits, hence the same relation at 5 and 7 times the offsets (§3). [proved in note; followed]
  3. More than `n^{1/200}` high positions for all `n`. [conditional on `Finite-band.md` (2^71) for `n ≤ 2^4096`]
- **External inputs:** as for `Dilated-sums.md` (`Signed-pade.md`, `Entropy-bridge.md`, `Finite-band.md`); also `Nine-signs.md` §2 for a telescoping bound.
- **Lean:** `ColoredCarry.OrderedSums`: `isolated_three_reset` (first nonzero difference impossible for three sums), `shiftDifference`, `prime_shift` (dilation of a six-term shift relation), `lift_count`. Ingredients only.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen. `dilated_triples.py` passes (0.05 s).
- **Triage class:** Superseded (by `Dilated-sums.md`, which the note itself says "improves both numerical bounds"; the threshold 4.39 and exponent 0.995 are both weaker).
- **Priority for a full audit:** low on its own; read it first when auditing `Dilated-sums.md`, since it isolates the parity recurrence.

### Distinct-lifts.md (62 lines)
- **Kind:** proof note (dense) with a brute-force checker.
- **Subject:** For a primitive cyclic parity word `w` and a common divisor `m` of `D_w = 2^n − 3^s` and the carry `C_w`: how many of the `m` closed modular walks are non-simple (visit a residue twice).
- **Main claims:**
  1. Every common prefix `R` of two distinct rotations has weight `w_R < W − log_2 m`. [proved in note; followed]
  2. Under the one-branch hypothesis and unit arc denominators, the number of non-simple lifts equals the number of opposite-label position pairs with both complementary arcs primitive; it lies between `s(n−s) − n·Σ_{j≤n/2} 1/j` and `s(n−s)`. [proved in note, conditional on the one-branch property of `One-branch.md`; not checked in detail]
  3. Composite-modulus formula `P − Σ_{h≥2}(h−1)B_h`. [proved in note under the same hypothesis; not checked in detail; matched by the checker on 6,802 lifts]
  4. For genuine integer cycles with `m = D`, `n → ∞`: at most `2^{n/4+o(n)}` non-simple lifts, `2^{o(n)}` if `gcd(n,s) = 1`. [conditional, ineffective]
- **External inputs:** Corvaja–Zannier (gcd bound for S-units, Corollary 1, (1.3); ineffective, rests on the Subspace Theorem) for claim 4; internal `One-branch.md` (hypothesis of 2–3) and `Resonant-flow.md` (carry bound; polynomial minimum bound).
- **Lean:** none for the note's claims. `ColoredCarry.ResonantClosure` (`closed_dvd`, `closed_iff_dvd`, `closed_iff_cycle`) formalizes the underlying closed-walk dictionary only.
- **Manuscript:** not in the manuscript. The setting is that of the closed-modular-walk section (Theorem `thm:two_branch` at line 4755, `thm:interlace` at 4835–4890, which cites `Resonant-flow.md` at line 4834).
- **Red flags:** none seen on a triage reading. `distinct_lifts_test.py` reproduces every count quoted in the last section (6802 lifts, 6295 simple, 435, 72, 5165 excluded, 10 passed, 4 composite, 5 unit, 1317 prefix tests; 2.5 s). Note the weight of the evidence: 5,165 of 5,175 word/modulus instances fail the branching hypothesis, so the exact formula is tested on ten instances only. The note says "These are modular examples, not nontrivial integer cycles."
- **Triage class:** Conditional (Corvaja–Zannier for claim 4; the unaudited one-branch hypothesis for claims 2–3).
- **Priority for a full audit:** low.

**Convention for the `Drop-*` notes that follow.** A "first drop" joins an odd input of an orbit to the first later value strictly below it; several odd inputs can "land" on the same occurrence. I searched `lean/ColoredCarry/*.lean` for "first drop", "landing", "stopping" and the note names: the only hit is `Lifts.split27_no_lift_to_first_drop`, a different subject (the colored lift of 27), and `DropSum.lean`, which belongs to `Drop-sum-decoder.md` (outside this batch). The manuscript has no first-drop section (the phrase "stopping time" occurs once, at line 639, in an unrelated optional-stopping argument). So unless an entry says otherwise, "Lean: none found" and "not in the manuscript" below rest on those searches.

### Drop-branch-budget.md (164 lines)
- **Kind:** proof note with exact certificate; one link in a long chain of first-drop "tree" notes.
- **Subject:** For a least nontrivial integer cycle with `m > 4096` in which no shared first-drop landing receives two even distances (and, in the capped row, none receives two distances divisible by three and all exponents are at most four): a geometric bound on the drift carried by states above `2^h`.
- **Main claims:**
  1. `Σ_{x odd, x ≥ 2^h} log_2(1+1/(3x)) < C(2t)^{-h}` for every `h ≥ 1`, with `(t, C) = (0.741, 958)` capped and `(0.562, 2735)` uncapped; hence `δ = N − s log_2 3 < C(2t)^{-h}` when `m ≥ 2^h`. [proved in note, conditional on the avoidance hypothesis; fragment counting read, not re-derived; I re-evaluated `t^3 + 2t^7b^4/(1−b) = 0.42005 < b = 0.4201` (margin 5·10^-5), `log_2(2t) = 0.5675, 0.1687`, and the last step from the fragment count `F` to `C`]
  2. Finite improvement of three bounds of `Drop-pruned-lifts.md` from `2^66, 2^99, 2^225` to `2^67, 2^105, 2^227`. [computational; the certificate reproduces "bits floor 67 / 105 / 227" (0.1 s)]
- **External inputs:** none published. Internal: `Drop-overlap-avoidance.md` (the ordered tree), `Drop-middle-interval.md`, `Drop-pruned-lifts.md`, `Drop-spine-crt.md`, `Drop-branch-weight.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The hypothesis (no landing with two even distances) is not known to hold for a putative cycle; the result is a conditional case analysis, and the note says of the application "This does not exclude a last point" (lines 42–43).
- **Triage class:** Paper proof, not audited (conditional on an unproved avoidance hypothesis and on four unaudited notes).
- **Priority for a full audit:** low. Nothing in the manuscript or in Lean depends on it; audit only together with the tree notes it rests on.

### Drop-branch-weight.md (229 lines)
- **Kind:** proof note with exact checks.
- **Subject:** Under the same tree hypotheses (no landing with two even or two divisible-by-three distances, exponents at most four, `m ≥ 64`): a power bound on the number of "complex starts" below `Y` and on the weighted node count `W` of the first-drop tree.
- **Main claims:**
  1. Fewer than `25·Y^{0.433}` complex starts at or below `Y` in one period (generating-series bound at `t = 0.741`). [proved in note; read in full, series inequalities not re-derived; checker passes]
  2. `W < 170·v^{0.433}`; for the whole cycle `m^{0.567} < 264/(1−z)` (improvable to 69), `z = 3^s/2^N`. [proved in note, uses `K_0 < 1.55` from `Drop-middle-interval.md`]
  3. At fixed counts there are fewer than `54(1−z)^{-0.433}` such cycles. [proved in note; not checked]
- **External inputs:** none published. Internal: `Drop-middle-interval.md`, `Drop-overlap-avoidance.md`, `Drop-escape-packing.md` (in this batch).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen. I checked `1/0.741 < 2^{0.433}` (1.3495 < 1.3500, thin) and `25(1−q)/(1−q(16/3)^{0.433}) = 168.4 < 170` with `q = 4/9`, `25·1.55/0.567 = 68.3 < 69` and `25·1.55^{0.433}/0.567 = 53.3 < 54`. `drop_branch_weight.py` passes.
- **Triage class:** Paper proof, not audited (conditional on the avoidance hypotheses).
- **Priority for a full audit:** low.

### Drop-branching-excursions.md (335 lines)
- **Kind:** proof note (probabilistic construction of rational cycles) with exact finite checks.
- **Subject:** Positive *rational* cycles whose shared first-drop landings avoid common factors 2 and 3, with large excursions, while every pair of states passes the size test `|x−y| ≥ sqrt(s)·2^{v_2}3^{v_3}`.
- **Main claims:**
  1. For infinitely many `s` there are more than `2^{s/18}` least positive rational cycles with properties 1–4 of the theorem (exponents in {1,2,4}; at most one even and one divisible-by-three distance per landing; the pairwise size test; `m ≫ s`, maximum `< s^{1300}`; reduced denominator `> 2^{s/36}`). [proved in note; §§1–2 followed; the probabilistic valuation bound (6) and §5 read, not re-derived; I checked the final count `s^{20}·2^{s/18} = o(2^H)` from `β/3 = 0.0566 > 1/18`]
  2. The construction is a limitation statement: "The rational denominator remains an obstruction to integer closure. The theorem makes no claim that a nontrivial positive integer cycle exists." [stated in note, lines 49–50]
- **External inputs:** none published. Internal: `Drop-elementary-period.md` (for `m < s^{20}`; in this batch), `Drop-free-excursions.md` (two-arc calculation; `|jα − k| ≫ j^{-40}`), `Drop-overlap-avoidance.md`, `Drop-incompatibility.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none. The checker (0.5 s) reproduces the landing-multiplicity table of §6 at seed 0 (141, 12, 12, 6, 4, 2, 2; total 305 odd first drops) and the large model `s = 381074`, `N = 603988`, 21585 switches. The asymptotic theorem itself is not tested by the checker, as the note says.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low (a construction of rational examples; nothing depends on it).

### Drop-close-completions.md (175 lines)
- **Kind:** proof note (construction), no script.
- **Subject:** A positive rational cycle whose minimum `m'` is within `2^{-⌊m^{1/41}⌋}` of the integer `m` produced by the "switch theorem", agrees with it modulo the two-ended modulus and passes the real-interval and offset-hull tests through the exposed depth, yet is not integral.
- **Main claims:**
  1. The theorem as stated in lines 6–21. [proved in note; read in full but **not followed**: every step invokes one of `Drop-switch-lifts.md`, `Drop-offset-support.md`, `Drop-spine-spacing.md`, `Drop-middle-interval.md`, `Drop-local-survival.md`, `Drop-free-excursions.md`, none of which is in this batch]
  2. Consequence: bounded zero runs plus real proximity plus agreement of both placement decoders cannot replace exact integrality at every depth. [the note's own conclusion; a limitation statement]
- **External inputs:** none published; six unaudited internal notes (above).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen; not checkable in isolation. The note says "This does not exhibit an integer cycle" (line 25).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low.

### Drop-common-landing.md (400 lines)
- **Kind:** proof note (self-contained construction on finite orbit segments) with integer checks.
- **Subject:** For `ax ± 1` maps: finite orbit segments in which exactly `K` odd inputs first drop to the same occurrence of a value, with the gcd of the `K` distances prescribed.
- **Main claims:**
  1. For every `K ≥ 2` and `M ≥ 1` there are infinitely many starts `X` with exactly `K` odd inputs landing together and `gcd(x_i − y) = M`. [proved in note; §3 followed step by step, identity (5) re-derived; §4 read]
  2. Exact law on a fixed word: `gcd_i(x_i − y) = gcd(H, t − t_0)`, `H = |DC + EF|`. [proved in note; followed]
  3. For prime multipliers, pairwise gcd `M` with prescribed prime powers on each normalized distance (§5). [proved in note; read, not checked in detail]
  4. Examples: 379/427/481 → 361 (gcd 6); a 34-bit word with gcd 506; the same word with `17^2, 59, 277`. [computational; **all three reproduced independently here** by direct iteration: landing steps 13/8/3 and 55/37/19, quotients pairwise coprime, valuations as stated]
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** one typo, confirmed. Line 263 gives the endpoint of the §5 example as `6,918,679,610,956,421`; the actual value is `6,918,679,610,956,096,421` (a three-digit group is missing). The table rows and all stated factor properties are correct. The "prime-index chain" (17 → 59 → 277) is decoration: the theorem prescribes *any* odd primes, so the chain carries no information, which the note in effect says (line 276: "even this much binary data leaves the chain undetermined").
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Elementary and self-contained, about finite segments rather than cycles; "the 506 example does not exhibit a cycle" (line 384).

### Drop-control-periods.md (314 lines)
- **Kind:** proof note (explicit rational family `1^a(10)^b`) with integer checks.
- **Subject:** For the two-parameter family of rational cycles with parity word `1^a(10)^b`: which primes divide both distances at a shared first-drop landing, which primes survive in the denominator, and how close the minimum can be to an integer in real and p-adic terms.
- **Main claims:**
  1. Closed form `m + 1 = 2^{a+1}G/D`, `m − 1 = 2·3^bF/D`, reduced denominator `D/gcd(F,G)`; exactly `a − 1` shared landings. [proved in note; (1) verified here by exact iteration for (48,68) and (24,36)]
  2. Four-case table relating `v_p(F), v_p(G), v_p(D)` to local closure and shared primes. [proved in note; followed; example table for `a=48, b=68` at 5, 7, 13, 17 reproduced exactly, including 11 and 2 shared landings, and `(f,g,t) = (1,1,2)` at 7 for `(24,36)`]
  3. Theorem §3: a sequence with all primes `5 ≤ p ≤ X ≍ sqrt(ln s·ln ln s)` locally integral to high order, no shared odd prime `≤ X`, `|m − n| < s^{2θ−1+ε}` for an integer `n`, yet reduced denominator `> 3^{βs}/s`. [proved in note; read, not re-derived]
  4. Corollary §4: an integer trajectory through `n` shadows the rational period for `≫ ln s` odd steps each way. [proved in note; not checked]
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none. Checker passes (1.1 s; 835 short periods, three compressed constructions, a 47-step integer window). The note is a limitation result and says the linear-depth tests "exclude integer realizations of these examples" (line 299).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low.

### Drop-convergent-branch.md (365 lines)
- **Kind:** proof note (construction of rational examples, with a Fourier/large-sieve style argument) and two finite certificates.
- **Subject:** At counts `s = 2q, N = 3q + n` given by an upper convergent `n/q` of `log_2(9/8)`: an exterior with one branching node and an integer `m` that stays the canonical two-ended CRT representative through `k` further layers and passes the real-interval and offset-hull tests, after which the CRT test and the hull test force different placements.
- **Main claims:**
  1. The theorem of lines 8–34, with `k = ⌊exp(c·log a/log log a)⌋`. [proved in note; read in full, **not followed in detail**: §§1–3 depend on `Drop-offset-support.md`, `Drop-spine-spacing.md`, `Drop-switch-lifts.md`, `Drop-power-lifts.md`, `Drop-middle-interval.md`, `Drop-free-excursions.md`]
  2. Exponentially many rational returns with these counts have minimum within `2^{-Ω(n)}` of `m`, obey both shared-landing tests and have reduced denominator of `N − O(sqrt(N log N))` bits. [proved in note; not checked]
  3. Two explicit finite examples at a 4,745-bit convergent. [computational; the checker (2.3 s) prints "bits n q m M 4745 4747 4751 4793 switches 97", cuts 0–2 for both masks and "next placement by CRT [1] by hull [4]", matching §6]
- **External inputs:** Yu's theorem on p-adic linear forms in logarithms (in the form quoted from Evertse's notes, Theorem 4), used in §4 for `v_2(3^r U − V) ≪ log(2+|U|+|V|)·log(2r)`; six unaudited internal notes.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen; the argument is too dependent on outside notes to assess here. The note is a limitation result: "These examples refute an absolute local lift bound even at prescribed counts. They give no integer cycle." (lines 40–41).
- **Triage class:** Conditional (Yu's p-adic theorem).
- **Priority for a full audit:** low.

### Drop-cycle-dichotomy.md (473 lines)
- **Kind:** computer-assisted proof note (counting argument with dynamic-programming word counts).
- **Subject:** In a least positive integer cycle with `m ≥ 2^71` and `m ≤ 4115 s^2`: a positive proportion of odd visits is either high (above `16m`, or above `Rm` for `R ∈ {4, 4.1, 4.5}`) or starts a short first drop whose distance is divisible by three / a pair of overlapping first drops to one destination.
- **Main claims:**
  1. `B > s/150`, where `B` counts visits above `16m` or starting one of six short drops with `3 ∣ g` (§§1–4). [computational + proved in note; I followed §§1–4 step by step and re-evaluated every closed-form inequality: `305·0.001048 < 1/3`, `23·305·(√3/2)^96 = 0.0071 < 1/50`, `(3/2)(1+215t)t^{-1/148} = 1.6197 < 1.62` (thin), `23·305·(1.62/√3)^136 = 0.786 < 74/75`, the binomial bounds 21, 56, 1351; the word counts `A_j` come from the checker, which reproduces all five table values]
  2. `B_4 > s/700` for `s ≥ 2^208`, `B_{4.1} > s/900` for `s ≥ 2^296` (visits above `Rm` or starting `11011010` / `11011100`, each containing two first drops to one destination) (§5). [computational; checker confirms both rows; argument read, not re-derived]
  3. Five rows forcing either height or an actual pair of overlapping drops sharing the prime 3 (§6). [computational; checker confirms all five rows]
  4. The size hypothesis `m ≤ 4115 s^2` holds for `s ≤ 2^16384`, `m ≥ 2^71`. [imported from `Cycle-product-band.md` §§3–4, a continued-fraction certificate; unaudited, outside this batch]
- **External inputs:** the 2^71 verification (Barina); internal `Cycle-product-band.md` and its scripts `cycle_product_band.py`, `cycle_product_transfer.py`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none. Worked examples checked by hand: `35 → 53 → 80 → 40 → 20` (distance 15), `379 → … → 361`, `475 → … → 452`, `731, 1235 → 695` (distances 36 and 540). `drop_cycle_dichotomy.py` passes in 14 s. The note says "The theorem leaves open whether such a cycle exists. It does not force two consecutive drops to share a divisor."
- **Triage class:** Conditional (2^71 verification; the `Cycle-product-band` certificate).
- **Priority for a full audit:** medium. A clean, checkable computer-assisted statement about every cycle in a stated range; the dynamic programs (suffix automaton plus spread bound) are the part to audit.

### Drop-determinant-obstruction.md (350 lines)
- **Kind:** proof note (elementary combinatorics of the first-drop forest) with exact checks.
- **Subject:** For a candidate parity word with return equation `Tx = C` and reduced denominator `h = T/gcd(T,C)`: how the missing prime powers of `h` appear in the distances of overlapping first drops of the rational orbit.
- **Main claims:**
  1. `T(x_i − x_j) = D_A C_B − D_B C_A` and `den(x_i − x_j) = h/gcd(h, D_A)`. [proved in note; both identities re-derived here]
  2. The sibling intervals at shared landings form a non-crossing forest with `2s − N − 1` intervals; a subtree with `d` odd inputs in `k` steps has size `2d − k`. [proved in note; followed]
  3. Leaves have bits `1` or `110` and defect `−1`, so one difference of two distances has denominator exactly `h`. [proved in note; followed]
  4. Theorem: if the rational orbit has minimum ≥ 32 and the word is a least period, then for each `p^a ∥ T` with `v_p(C) < a` more than `2s/15` odd starts have shared distances carrying the full missing power. Hence "if at most `2s/15` odd starts have nonintegral shared distances, the whole cycle is integral." [proved in note; §§4–5 counting read, not re-derived]
  5. Two rational examples where particular pairs hide the prime 5. [computational; **both reproduced independently here**: `T = h = 1337216809815415`, displacements with denominator `h/5`, defects −588665, −46075, 7; and `T = 264157676153700583101605`, both distances at the landing with denominator `h/5`]
- **External inputs:** none.
- **Lean:** none found for these claims. (`ResonantClosure.closed_iff_dvd` / `closed_iff_cycle` formalize the scalar criterion "`D ∣ C` iff an integer cycle realizes the word", an ingredient only.)
- **Manuscript:** not in the manuscript.
- **Red flags:** none. Checker passes (0.2 s; 1,144 necklaces, 6,864 sibling intervals). The note says the result "does not prove that a prime power is missing on every candidate word" (lines 36–37).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium. Self-contained, elementary, and it states an unconditional structural criterion for integrality; a careful reader could verify it in an afternoon, and it would be a natural Lean target.

### Drop-distance-law.md (405 lines)
- **Kind:** proof note (probabilistic limit theorem) with finite checks.
- **Subject:** For starts chosen uniformly below `X` conditional on `ℓ` consecutive first drops with prescribed odd counts: the limiting law of the part prime to 6 of the gcd of the `ℓ` distances.
- **Main claims:**
  1. The part `Z` of the gcd prime to 6 converges in total variation to `c_ℓ/r^ℓ` on integers prime to 6, `c_ℓ = 1/(ζ(ℓ)(1−2^{-ℓ})(1−3^{-ℓ}))`, with the explicit error (2). [proved in note; read in full, analytic steps (§§4–6) **not checked in detail**]
  2. For two drops, `Pr(no common prime > 3) → 9/π^2`; `Pr(G = 1)` has no single limit (formula (3)). [follows from 1 and `Drop-ternary-phases.md`; I checked `c_2 = 9/π^2` and that (3) equals `(1/2)·(1 − Pr(3 ∣ both))·c_2`]
  3. Boundary law (4) for the valuations at 2 and 3. [proved in note; followed]
- **External inputs:** none published is *used*; the equidistribution input (5) is the "four-bit" estimate of `Drop-gap-distribution.md` §2 (unaudited, outside this batch). Nymann (1972) is cited for the classical law. The note also cites three online manuscripts ("rStation 260, 263, 316") as close prior work on modular mixing; I could not check those sources, and the note itself says "These comparisons are preliminary and do not establish publication priority."
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen. `drop_gap_phases.py` (run without `--plot`, so it writes nothing; 0.4 s) passes and prints `p^2·Pr(p divides both) = 1.0000000000` for p = 5, 11, 19, 23, 31, 83 at level 128 and 1.5225 at p = 3. As the note says, "Numerical agreement does not certify the asymptotic constants."
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low for this project (a statistical statement about typical starts, not about cycles); medium if it is ever to be published, because the priority question is open.

### Drop-distance-recovery.md (442 lines)
- **Kind:** proof note with embedded rational checks; mixture of exact identities, constructions and one conditional consequence.
- **Subject:** What the two distances `g, h` of two successive first drops with equal counts determine: the level (odd count), the words, the start.
- **Main claims:**
  1. `h/a_s − g = B_w − B_v` and `|(h/g)/a_s − 1| ≤ M_s/g`, sharp. [proved in note; followed; example `12,755,135 → 10,215,631 → 8,181,734` reproduced, including the embedded level test returning `[8]`]
  2. Ambiguity: infinitely many levels with two different word sequences and starts 8 apart having identical distance lists. [proved in note; followed; the example pair (starts 4,104,285,855 and …863) and all four coefficient rows `(s,k,D,C)` reproduced by direct iteration]
  3. Conditional uniqueness at the hypothetical counts `S = 72,057,431,991`, `N = 114,208,327,604`, `m ≥ 2^71`: for equal odd counts `s < 190,537` the pair of distances identifies at most one starting visit. [proved in note, conditional on that hypothetical cycle; spacing bound (1) re-derived; all embedded assertions re-run and pass (margin 9,700,876,551 > 9,700,000,000)]
  4. Corollary §5: for starts `≥ 2^71` and `s < 10,781,274` the ratio `h/g` determines the level, with no cycle hypothesis. [proved in note; embedded assertions pass]
- **External inputs:** none (claim 3 assumes `m ≥ 2^71` as a hypothesis, not as a cited result).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none. The note says of claim 3: "It neither asserts existence nor rules out that period."
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low.

