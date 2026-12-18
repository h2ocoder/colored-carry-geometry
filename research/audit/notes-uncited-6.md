# Triage of uncited research notes, batch 6 (`Prime-witness-count` to `Window-prime-cancellation`)

## Coordinator's note (in place of the reader's summary)

The reader of this batch was interrupted (usage limit) before writing a summary. This file is **partial**:
58 of the 69 notes of the batch have an entry below. The 11 notes without an entry here
are covered in [`notes-uncited-9.md`](notes-uncited-9.md): `Trace-period-height.md`, `Trace-period-lattice.md`, `Triple-game.md`, `Two-clock-cycle-packing.md`, `Uniform-phase-transfer.md`, `Valley-price.md`, `Valley-residue-cost.md`, `Valley-windows.md`, `Verification-2026-12-16.md`, `Weighted-pair-entropy.md`, `Window-prime-cancellation.md`.

Triage classes of the 58 entries, counted mechanically from the "Triage class" lines: Paper proof, not audited 42, Conditional 8, Lean-backed 3, Index or plan 2, Heuristic or exploratory 1, Superseded 1, Computation log 1.
The entries are the reader's; the coordinator spot-checked only the items listed in
`research/INVENTORY.md` §10.4. This is a triage (one first reading per note), not a proof audit.

**This is a triage (a careful first reading that classifies each note), not a proof audit.**
Nothing in these notes proves the Collatz conjecture, and no entry below should be read as saying so.

## Entries

### Prime-witness-count.md (267 lines)
- **Kind:** proof note (with a finite example and a description of a checker).
- **Subject:** For `s` distinct odd values taken among `N ≤ C₀·s` consecutive states of a positive trajectory of `T` (in particular the odd elements of a hypothetical cycle, `C₀ = 2`), a lower bound for the number `d` of distinct primes dividing at least one of those values. Read in full.
- **Main claims:**
  - (1) `log s ≪_{C₀} sqrt(d·log 2d)`, hence `d ≫ (log s)²/log log s`; largest prime used `≫ (log s)²` [proved in note; a five-page counting argument with pivots, weighted levels and Cauchy–Schwarz].
  - Local identity (2): `2^{v−u}x_v = 3^{b}x_u + C_{uv}`, `0 < C_{uv} ≤ 3^{v−u} − 2^{v−u}` for odd `x_u`; common prime powers divide `C_{uv}` [proved in note; standard].
  - A cycle with `s` odd elements satisfies the hypothesis with `C₀ = 2` (`2^N = Π(3+1/x) ≤ 4^s`) [proved in note].
  - §5 example: the starts with parity word `1110011011`, `5 | T¹,T⁵,T⁸`, `7 | T⁶,T⁹` are exactly `n ≡ 5303 (mod 35840)` [computational; reproduced here].
  - Density `1/24` among primes with that word; prescribed prime index by Shiu's theorem [sketch, conditional on the cited theorems; existence only].
- **External inputs:** Rosser–Schoenfeld lower bound for the `d`-th prime (only for the "largest prime" corollary); prime number theorem in arithmetic progressions and Shiu's theorem (only for the remarks in §5). The comparison with "lyapunov_weaver, Prime-power returns…" (an online preprint) is context, not an input.
- **Lean:** none for the claim. Ingredients only: `PrimeCuts.affine`, `PrimeCuts.common_bound` (affine carry formula and bound on a common divisor of two gaps `2x+q`, i.e. the manuscript's eq. `gapcarry`, not the note's (2) for the states themselves); `ExclusivePrimes.incidences_le`. Nothing formalizes the counting argument of §§2–4.
- **Manuscript:** not in the manuscript. The nearest material is `thm:primesupport` and `cor:primerank` (lines 2946–3004), which give the weaker `(log n)^{3/2}/log log n` for prime support and multiplicative rank of the gaps `z_i = 2x_i+Q`. The note itself says `Multiplicative-rank.md` now obtains (1) with rank in place of `d` (a strengthening, in another batch).
- **Red flags:** none seen on a triage reading. I followed the inequalities (4)–(7) and the final Cauchy–Schwarz step once and found the constants consistent (kept weight `8dt − dt − dt = 6dt`; `⟨V,1⟩ ≥ dt`, `⟨V,V⟩ ≤ dt/2`, `⟨V,V'⟩ < Bt`), but the window-selection step of §3 and the bit-count of the "fixed data" were not checked in detail. Tested: the two table rows and the residue class `5303 mod 35840` (unique solution; script `t01.py`). The note states explicitly (l. 226–228) that it does not exclude cycles.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high — a strong unconditional theorem about cycles and trajectories (stronger than the manuscript's `thm:primesupport`), with a long proof read only once here.

### Primitive-sums.md (81 lines)
- **Kind:** proof note.
- **Subject:** For the positive rational loop of a primitive binary word of length `n` with `D = 2ⁿ − 3ˢ > 0`, which sums of the loop values retain the full reduced denominator `d`. No integer cycle is assumed. Read in full.
- **Main claims:**
  - For every lag `0<k<n`, the lcm of the denominators of three neighbouring window sums `R_i,R_{i+1},R_{i+2}` at a mismatch `a_i ≠ a_{i+k}` is exactly `d`; two sums can lose it (examples `00111`, `00010011101`) [proved in note; examples are exact].
  - Classification: `d_* = d` (denominator of `P(ζ_n)` in the power basis) for every primitive word exactly when `n` is a prime power, a product of two distinct primes, or `9b` with `b ≥ 5` prime [proved in note: positive cases by an additive-matrix argument over `F_p`, negative cases by explicit constructions].
  - Constructions hiding a prime for `n = mab`, `m ≥ 4` (`p | 2^m − 9`), for `n = 4b`, and the single word at `n = 18` [proved in note / computational for `n = 18`].
- **External inputs:** none.
- **Lean:** none found (searched `cyclotomic`, `Phi`, `primitive` sums; no Lean module mentions cyclotomic polynomials).
- **Manuscript:** not in the manuscript (no occurrence of "cyclotomic").
- **Red flags:** none seen on a triage reading. Tested the classification by brute force over all primitive words with `D>0` for `2 ≤ n ≤ 16` (script `t02.py`): `d_* = d` for every word except at `n = 12`, where `101011010100` has `d = 91`, `d_* = 13`; this agrees with the claim (12 is the only length ≤ 16 outside the three families). The positive proofs for `m = 1` and `m = 3` (the "two corners" argument) were read but not checked in detail; the case split by `m` does exhaust all lengths.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — self-contained side result about rational loops, not used by the manuscript or Lean; numerics agree.

### Product-differences.md (231 lines)
- **Kind:** mixture (constructive proof plus exact finite tables).
- **Subject:** First-drop times `τ` of the ordinary map `T` on products `3^a5^b`: two prescribed translates in the exponent grid can both be delayed past any deadline, while some triples cannot survive eight steps. Read in full.
- **Main claims:**
  - For `U ≡ V ≡ 3 (mod 4)`, `G ≡ 5 (mod 8)` and every `r`, some class `m mod 2^r` gives positive margins through step `r+2` for both `UG^m` and `VG^m` [proved in note, by a bit-steering argument that refers to `Paired-powers.md` for the two control rules].
  - At least `c·2^{0.64r}` such classes [sketch: the count is delegated entirely to `Paired-powers.md`, "its constants are uniform here"].
  - `W_L/W_L = {u ≡ 1 (mod 4)}` for the set `W_L` of residues with positive margins through `L` [proved in note; checked here for `3 ≤ L ≤ 10`].
  - Both first drops can be made finite and `> L` (`≤ f(f(L))`) [proved in note].
  - Five-step and eight-step tables: `τ(3^a5^b) > 5 ⇔ 3a+b ∈ {0,1,2,4} (mod 8)`; set `R` of 19 labels mod 64; the table of `x mod 256` for seven triples [computational; all reproduced here].
- **External inputs:** none (depends on the sibling notes `Paired-powers.md`, `Prime-classes.md`).
- **Lean:** none found (no Lean module treats first-drop times of products; `DropSum.lean` is about sums along a prefix, a different subject).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (script `t03.py`): first drops `3,15,27,135 → 4,7,59,7`; `15,75,135 → 7,5,7`; `227·{1,5,9,45} → 4,13,18,10`; `91·{1,5,125} → 45,8,18`; `63·{1,25,625} → 54,8,13`; the set `R`; all seven rows of the `mod 256` table; `W_L/W_L` for `L ≤ 10`. The steering proof was read, not checked line by line; the `2^{0.64r}` count was not checked at all (it lives in another note). The note ends by saying it produces no integer that stays up forever.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — side topic (first drops of special products), outside the manuscript and Lean; finite parts reproduce.

### Product-exceptions.md (271 lines)
- **Kind:** mixture (constructive proofs, computer-assisted finite game, tables).
- **Subject:** How many of the eight odd-size products of `3^a, 7^b, 11^c, 19^d` can have first drop later than a deadline `L`, with independent or with equal exponents; a threshold table for bases of equal 2-adic depth. Read in full.
- **Main claims:**
  - Independent exponents: at most seven survive step 4 (`ACD ≡ 3 (mod 16)` if `A,C,D ≡ 11`), and seven survive any finite `L` [proved in note; steering argument for `X, Y, YX²`].
  - Equal exponents: at most three survive step 8; the complete list of `m mod 64` with three survivors [computational; reproduced here].
  - Each of the three triples admits arbitrarily long simultaneous delays, with `≥ c·2^{ηK}` exponents, `η = 1 − 11/(7 log₂3)` [computational + sketch: relies on the seeds in the table and on the computer-assisted "three-path game" of `Triple-game.md`].
  - Counting bounds `c·2^{1.80K}` and `c'·2^{(3h−1)K}K^{−9/2}` for independent tuples [sketch: delegated to `Three-product-control.md` and `Product-mixing.md`].
  - §5 threshold table by depth (2 or 3 → 2 factors; 4 or 5 → 6; ≥ 6 → between 6 and `2^{⌈d log₂3⌉−d} − 2`) [sketch: upper bound from `Subproduct-threshold.md`, lower bound from seeds for `4 ≤ d ≤ 23` checked by script and from `Triple-game.md`].
- **External inputs:** none; depends on sibling notes (`Triple-game`, `Three-product-control`, `Subproduct-threshold`, `Product-mixing`, `Paired-powers`, `Prime-classes`) and on `experiments/four_primes.py`, `triple_game.cpp`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (`t03.py`): the `m mod 64` table (exactly rows 5, 37, 39, 47, 55, and no residue with four survivors at step 8); four survivors at step 7 for `m = 7`; both columns of the first-drop table in §4 with exact integers; the three seeds (odd counts `43,42,43 / 35,37,35 / 36,35,35`, positive margins at every prefix, final margins > 10). The "attainable for every finite L" entries rest on a C++ game search that I did not run. The note ends with "these results do not prove descent of every Collatz start".
- **Triage class:** Paper proof, not audited (with computer-assisted parts that are not kernel-checked).
- **Priority for a full audit:** low — side topic; outside the manuscript and Lean.

### Product-interval-bound.md (378 lines)
- **Kind:** proof note (analytic: lattice of multiplicative relations mod `2^l`, character sums).
- **Subject:** Counts `N_L` of exponent pairs `(a,b)` in a box of side `X = 2^K` with first drop `τ(A·p^a·q^b) > L`, for two fixed odd primes. Read in full.
- **Main claims:**
  - (1) For `3^a5^b`, on infinitely many scale ranges (`0.41s ≤ K ≤ 0.50s`, positive lower density), `N_L = (1+o(1))·X²|W_L|/2^{L−1}` uniformly for `K ≤ L ≤ 2.5K` [sketch: relies on the character-sum estimate of the sibling note `Power-descent-fourier.md` §3; the density statement relies on Yu's theorem].
  - (2) For any two distinct odd primes on such ranges, `N_L ≪ (X²)^β K^{−β−1/2}` at `L = ⌊(2K − log K)/D⌋`, with a matching lower bound for `A = 1` and a prime `≡ 3 (mod 4)` [sketch, same dependence].
  - (3) At every large `K`: `N_L ≪ X^{1+β}K^{−3/2}` at `L = ⌊K/D⌋` [sketch, same dependence; elementary otherwise].
  - (4) Power saving `X^{1+β−η}` at every scale [conditional on Yu's 2-adic linear-forms bound `v₂(p^u q^v − 1) ≤ C log max(3,|u|,|v|)`].
  - Lattice facts (5)–(7): `λ_l ≥ l/log(pq)`, `λ_l ≤ λ_{l+1} ≤ 2λ_l`, balanced precisions `λ_s ≍ 2^{s/2}` infinitely often [proved in note].
- **External inputs:** Kunrui Yu's theorem on linear forms in p-adic logarithms (as quoted in Evertse's lecture notes, Theorem 4), for (4) and for §6. The bounds `|W_L| ≍ 2^{hL}L^{−3/2}` and the splitting estimate come from `Power-descent-fourier.md` (another unaudited note).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked the numerical constants (`α ≈ 0.0500445`, `D ≈ 0.7750222`, `β ≈ 0.9354283`), the inequality `(1 − 3/(2D))·0.41 + 3/8 < 0` (value −0.0085, a thin margin) and the exponent comparison in §3 (`(3D − 2.5) < 0`). The Fourier estimates were not checked. The note says (l. 87–89) that none of the bounds forces the set of never-dropping pairs to be empty.
- **Triage class:** Conditional (Yu's theorem for (4) and the density statement; everything else also depends on the unaudited note `Power-descent-fourier.md`).
- **Priority for a full audit:** low — side topic, outside the manuscript and Lean; an audit would have to start with `Power-descent-fourier.md`.

### Product-mixing.md (369 lines)
- **Kind:** proof note (analytic counting with characters mod `2^L`).
- **Subject:** For the set `W_L` of residues mod `2^L` passing the positive-slope test, the number of triples in `W_L³` with `x₁^{c₁}x₂^{c₂}x₃^{c₃} ≡ u (mod 2^L)` is of the average order for every admissible `u`. Read in full.
- **Main claims:**
  - Theorem (1): for all `L ≥ 2`, odd `c_i`, `u ≡ 3 (mod 4)`: the count is `≍ |W_L|³/2^{L−2}` with absolute constants [proved in note, using `|W_m| ≍ 2^{hm}(1+m)^{−3/2}` and a "stopped-walk estimate" and a character factorisation from `Power-descent-fourier.md`].
  - Third-moment decay (5): `Σ_{cond χ = 2^l}|P̂_L(χ)|³ ≪ (1+l)^8·2^{−δl}`, `δ ≈ 0.1065` [proved in note, same dependence].
  - Lower bound (7): at least `c·2^{1.80k}` triples at precision `k` by an explicit block scheme (60,000-symbol blocks) [proved in note; multinomial sizes computational].
  - §5: sharp orders `≍ 2^{((m+1)h−1)K}K^{−3(m+1)/2}` and `≍ 2^{(3h−1)K}K^{−9/2}` for the passing cases of `Three-product-control.md` [sketch: depends on that note and on a "version with fixed initial decisions" argued briefly].
  - Sharpness of "three": two entries with `c = (1,−1)`, `u = 1` give `|W_L|` representations [proved in note].
- **External inputs:** none published; depends on `Power-descent-fourier.md`, `Three-product-control.md`, `Prime-classes.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked: `q = 0.5342852`, `δ = 0.106477`, `σ = 0.049866`, `4h − 3.79 = 0.0098`; block arithmetic (`26,790 + 3·11,070 = 60,000 = 3·18,930 + 3,210`; 37,860 ones per path; `37860·log₂3 − 60000 = 6.68 > 0`); multinomial sizes `2^{112116}` and `2^{108051}`, both above `2^{108000}` (the second by only 52 bits). The proof hinges on the strict gap `δ > σ` (0.106 versus 0.050), which holds with the stated constants. Upper-bound step (2) and the conductor argument were read, not checked in detail. The note says (l. 265–267) the counts do not imply survival of the product or absence of a first drop.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — side topic; depends on the unaudited `Power-descent-fourier.md`.

### Projective-window-rigidity.md (72 lines)
- **Kind:** proof note with an executed finite check.
- **Subject:** For normalized single-even-run segments (contraction `A(x) = 3x/4`, expanding words `M(x) = (Nx+c)/D`), the "projective coordinates" `r_y = y/p`, `r_z = −z/p − 1` at fully flanked maximal interfaces determine the arithmetic clocks, and two windows with the same paired record differ by one rational scale. Read in full.
- **Main claims:**
  - Exact clocks: valley `v₃(a) = u`, `v₂(a+b) = K`; peak `v₃(a) = S`, `v₂(a+b) = 2v` [proved in note].
  - Two integral realizations of one paired record differ by a common scale `λ = h/k`, `1/3 < λ < 3`, `k | gcd c_i`, `h | gcd c'_i`; if `λ ≠ 1` then `h,k ≥ 5`; carry content one implies injectivity [proved in note].
  - `L ≥ 2` consecutive copies at distinct states: `k^{L−1} | g₀`, `h^{L−1} | g_{L−1}`, `min ≥ 5^{L−1}`; a primitive cycle of `b` circuits has paired record of minimal cyclic period `b` [proved in note].
  - An eventually single-even divergent orbit cannot have an eventually periodic paired record [sketch, one sentence, l. 52].
  - Example `C₃C₂` / `C₂C₃` (carries 61, 67; seeds 65492203, 47956039; common pair `(17362815, −32962221)`), and a search of seeds `1..10⁶` (116,775 visits, 3,152 classes, one cross-seed collision) [computational].
- **External inputs:** none (Lagarias 1990 is cited as context).
- **Lean:** none for the claims. Ingredients in raw coordinates only: `Valley.valley_residue`, `Valley.endpoints`, `ValleyTrace.complete_run`, `ValleyTrace.expansion_bounds`, `ValleyTrace.carry_compose` (as already recorded in `manuscript-L1633-2862.md`). No statement about `r_y`, `r_z`, the clock table or the scale `λ`.
- **Manuscript:** this note is the source of Section "Rigidity of paired projective windows", lines 1947–2022 (clock table 1947–1969, theorem "Paired-window carry content" 1971–2005, minimal period and the `C₃C₂/C₂C₃` example 2007–2022), although the manuscript does not cite it by name. Those manuscript passages were audited in `manuscript-L1633-2862.md` (Paper-only, no flaw found, example reproduced) and `notes-cited-2.md` item 19 lists this note as an unaudited dependency of the notes cited at 2065–2511.
- **Red flags:** none seen on a triage reading. Re-derived by hand: `C₃C₂ = (243x+61)/128`, `C₂C₃ = (243x+67)/128`, `9209841/61 = 10115727/67 = 150981`, peak `17484308 = (243·9209841+61)/128`, pair `(17362815, −32962221)`. The JavaScript search was not re-run. The sentence on divergent orbits (l. 52) is not in the manuscript and was not checked; the note says explicitly that neither scalar problem is resolved.
- **Triage class:** Paper proof, not audited (the manuscript's copy of the same statements has been audited; the note itself has not).
- **Priority for a full audit:** high — manuscript lines 1947–2022 and the cited notes of Section 15 depend on it; the remaining work is small because the manuscript version was already re-derived.

### Pure-power-transfers.md (242 lines)
- **Kind:** proof note with integer certificates.
- **Subject:** For the accelerated map `U(x) = (ax+b)/2^{v₂}` started at a prime power `p^m`, choosing the exponent `m` so that prescribed primes divide prescribed consecutive odd states to prescribed exact powers ("transfers" along a prime-index chain). Read in full.
- **Main claims:**
  - Certificate lemma (§1): if `m₀, L` pass three finite tests (`q_i |` slot `i` at `m₀`; `v_{q_i}(p^L−1) = 1`; `v₂(p^L−1) = E+1`), then for any `k_i` an arithmetic progression of `m` gives `q_i^{k_i} ∥ x_i` [proved in note].
  - `31 | U(11^m)` and `127 | U²(11^m)` iff `m ≡ 388 (mod 630)` [proved in note; reproduced].
  - Nine-link certificate for `11^m` with the next nine primes of the prime-index chain `31, 127, …, 3657500101` [computational; reproduced here except for the prime-index claim].
  - Theorem (§2): for any odd prime `p`, odd `a ≥ 3`, `b = ±1`, odd `M` coprime to `a`, residue `r` and finite halving list, an arithmetic progression of `m` makes the orbit of `p^m` reach `r mod M` and then execute the list [proved in note].
  - §3: for `3x+1` and `p ≡ 3 (mod 4)` the finite path can also stay above `p^m` [sketch].
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (`t08.py`): order of 11 mod 31 is 30, `11^28 ≡ 10`; the only `m ≤ 1260` with both divisibilities are 388 and 1018; at `m = 388` halvings `(2,4)` and exact first powers; for the nine-link data, `11^L ≡ 1 + 2^157 (mod 2^158)`, the residue column of the table, the halving word `(2,14,17,6,59,35,20,3)` and "each `q_i` divides its own slot exactly once and no other slot". Not tested: that the `q_i` are the iterated prime indices (they agree with the well-known sequence 31, 127, 709, 5381, 52711, 648391, 9737333, 174440041, 3657500101), and the `631^m` certificate. The note says (l. 239–241) the results imply neither an escaping orbit nor a cycle.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary CRT/lifting constructions on a side topic; certificates reproduce.

### Rank-cyclotomic-converse.md (383 lines)
- **Kind:** proof note (with a script of exact checks).
- **Subject:** Rational cycles whose exponent word splits into `k` blocks with the same counts `(q, p)`: which cyclotomic factors of `D = X^k − Y^k` (`X = 2^p`, `Y = 3^q`) must survive in the reduced denominator `D_*`, and elementary necessary conditions for such a block pattern to close on integers. Read in full.
- **Main claims:**
  - Theorem (1): `lcm` of active levels is `k`; active dimension `M ≥ m(k)`; `(Y·sqrt(M/E))^M / gcd(t,D) ≤ D_*/B₀ ≤ Π_{d∈S} Φ_d(X,Y) ≤ (X+Y)^M` [proved in note].
  - §3: the bound `m(k)` is attained by explicit primitive words with exponents ≤ 3 (and a binary alternative) [sketch: construction described, padding "possible for `q` sufficiently large relative to `r`"].
  - §4: `g·D_*·W ≥ X + Y` (`2X + Y` for `k ≥ 3`) and the energy inequality (3); in particular a two-map block alphabet needs `gcd(t,D) ≥ X+Y` for integer closure [proved in note].
  - §5: in a primitive positive integer cycle tiled by equal-count blocks, every block boundary satisfies `0 < x_i < 3^q` and each block determines its input and output; so `k` is at most the alphabet size [proved in note, given inequality (5) `2^q(2^p − 3^q) > 2^p`].
  - §6: with contracting incoming arcs of at most `Q` odd steps at every marked position, every marked value is `≤ R_Q < 3^Q`, and `R_Q ≪ (3/2)^Q Q^{11}` [proved in note for `R_Q < 3^Q`; the `Q^{11}` bound is conditional on the estimate quoted below].
- **External inputs:** no published theorem is cited. For `q ≥ 1024` inequality (5) is taken from the "elementary estimate" (1) of `Drop-reset-height.md` (`|l ln 2 − j ln 3| ≫ j^{−219/20}`, constants `C₀ = 6·10^{85}`, a Padé-type argument with a checker), an unaudited note of another batch. The inequality actually needed is exponentially weak and also follows from published linear-forms bounds (Rhin 1987), but the note does not use them.
- **Lean:** none found (no Lean module mentions cyclotomic polynomials; `Period.lean`/`PeriodOrder.lean` treat block returns `q | B^e − A^e` but not this theorem).
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Unconfirmed concern: §5 (l. 311–328) and the `Q^{11}` bound of §6 rest on the self-contained irrationality-type estimate of `Drop-reset-height.md`, which this triage did not audit; that estimate is a strong claim in its own right. Tested: inequality (5) at the least `p` for every `2 ≤ q < 4000` (holds); the block-word constants `157 + 54c`; re-ran `experiments/rank_cyclotomic_converse.py` (0.1 s, assertions pass, 18 examples). The Parseval/AM–GM chain of §2 and the jump argument of §4 were read, not checked in detail. The note's "Limitation" paragraph (l. 207–211) states that general integer cycles are not excluded.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — unconditional-looking statements about integer cycles tiled by equal-count blocks (§§4–5), with a dependency on an unaudited effective estimate; not used by the manuscript or Lean.

### Rank-cyclotomic-mask.md (283 lines)
- **Kind:** proof note (construction) with exact checks.
- **Subject:** Explicit primitive block words (`k` blocks of counts `(q,p)`, exponents ≤ 3, or only 1 and 2 for suitable `k`) whose rational cycle has reduced denominator exactly `Φ_k(X,Y)·(X−Y)/gcd(X−Y,B)`: every intermediate cyclotomic factor cancels simultaneously. Read in full.
- **Main claims:**
  - Formula (1) for `D_*`, by a prime-by-prime valuation analysis in four cases [proved in note].
  - Every prime of order exactly `k` for `X/Y` survives at full multiplicity; such primes exist at every level `d > 1` when `Y > k` [proved in note].
  - States lie between fixed multiples of `q/ε`; for `k` a primorial, `log D_*/log D → 0` [sketch for the size bounds, proved for the ratio given (1)].
  - §4: no three equal-count words on `{1,2}` have constants in arithmetic progression; a four-word construction realizes (1) on `{1,2}` when `k` has at least two distinct prime factors, each 2 or ≥ 29 [proved in note].
  - Finite examples (`k = 30`: 7590 odd steps, minimum 6588, denominator 12027 → 3601 bits; `k = 58`: 2378 steps, minimum 413, 1879 bits) [computational; reproduced by re-running the repository script].
- **External inputs:** none (irreducibility of cyclotomic polynomials is re-proved in the note).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested: the word constants `103, 157, 211` and the four length-seven constants `4173 ± 58·8`, `4173 ± 58·17` (all correct, halving sums 7 and 10); `experiments/rank_cyclotomic_mask.py` re-run (0.2 s) reproduces the quoted figures for `k = 30` and `k = 58`. The note states (l. 30–33, 142) that the examples are non-integral and are no counterexample to anything about integer cycles. The existence of `p, q` in prescribed residue classes with prescribed drift ("irrational rotation") was read, not checked.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — constructions of rational cycles; outside the manuscript and Lean; finite checks reproduce.

### Rank-gap-resets.md (285 lines)
- **Kind:** mixture (finite certificates, short proofs, a combinatorial argument about cycles, a CI log paragraph).
- **Subject:** Adjacent integer starts `x, x+1` (both prime to 3) run through the same "allowed clock" `(l, s)` (length `l`, `s` odd steps; allowed if `l ≤ 6`, `s ≤ 1` or `l − s ≤ 2`): complete list of cases where they stay unmerged, and a rank-boundary obstruction for primitive cycles made of repeated templates of allowed clocks. Read in full.
- **Main claims:**
  - The eight-row table of unmerged adjacent pairs is complete (finite for `l ≤ 8`; an all-length argument for `l ≥ 9`, `e ≤ 2`, via the ten-row nine-step table and the relations `Y = 3X`, `Y = 3X − 1`) [proved in note + computational; tables reproduced here].
  - Reverse ternary separation: a count fibre with exactly two even steps and `s ≥ 3` has no adjacent integer outputs; likewise one even step and `s ≥ 2` [proved in note; checked here for `s ≤ 40`].
  - §3: on a hypothetical primitive nontrivial cycle made of `r ≥ 2` repeats of a template of `b` allowed clocks, `Σ G_h ≥ r − 1`, `G_h ≤ ⌊r/2⌋`; templates without a growth reset `(6,4), (7,5), (8,6)` are excluded; at least six blocks for `r ≥ 3` [sketch: a rank-permutation argument relying on the order theorem of `Short-clock-order.md`].
  - §4: a synchronized adjacency episode on a fixed pair lasts at most `log((m_start − 1)/3)/log(2/√3)` steps; arbitrarily long chains of six-step inversions exist (seed grows with `k`; `k = 3` example from 743536) [proved in note; example reproduced].
- **External inputs:** none (Lagarias 1985 for the classical affine parity lift). Depends on `Short-clock-order.md` (same batch) and `Block-clock.md`.
- **Lean:** none found (searched `adjacent`, `inversion`, `clock`; `GlobalClock`/`DenominatorClock` concern denominator valuations, a different subject). The note's last section itself records "No new Lean or manuscript changes".
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tested (`t11.py`): the first table is exactly the set of unmerged equal-clock adjacent three-unit pairs for all allowed clocks with `l ≤ 12` (including `a`, `m₀` and the signed gaps); the ten nine-step survivors mod 512 with their even counts and outputs; no two residues `(r^u + 2r^v)/4 mod 3^s` differ by one for `3 ≤ s ≤ 40`, and the one-even analogue for `2 ≤ s ≤ 40`; the chain `743536 → … → 2068` through three inversion blocks. The cycle argument of §3 (l. 132–210) was read once and not checked in detail; its conclusion is restricted to cycles whose whole count skeleton is a repeated template of allowed clocks, and the note says (l. 207–210, 283–284) that general cycles are not excluded. Lines 270–276 are a stale CI log (1,517 declarations), not mathematics.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a restricted combinatorial obstruction outside the manuscript and Lean; finite parts reproduce.

### Rank-loss-exteriors.md (272 lines)
- **Kind:** proof note written as a list of changes to constructions in other notes.
- **Subject:** In the "five-prime construction" of `Drop-polynomial-primes.md` (integer exteriors around a candidate minimum plus rational completions), one can additionally require that no exposed odd integer has a large prime-index loss (`R(z) ≤ z^{9/10}`), by adding a residue test at an interior slot before the integer representative is chosen. Read in full, but the argument cannot be followed without the notes it modifies.
- **Main claims:**
  - (1) `min_z log R(z)/log z ≥ 1 − O((log D)²/D^σ)` over the minimum and every odd input in both exteriors, with all conclusions of the five-prime construction retained [sketch: delta on `Drop-prime-switches.md` §§1–3, `Drop-prime-completions.md`, `Drop-power-lifts.md`].
  - Joint probability of a tested residue at a slot is at most `(385+o(1))/Q` (2) [sketch, same dependence; Fejér-kernel sandwich argued in the note].
  - Exponentially many non-integral rational returns obey the five shared-landing tests, and their reduced numerators can avoid large powers of any fixed finite set of primes (§4) [sketch].
- **External inputs:** none published; depends on at least five unaudited notes of other batches (`Drop-polynomial-primes`, `Drop-prime-switches`, `Drop-prime-completions`, `Drop-power-lifts`, `Successor-rank-loss`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading, but depth is shallow: the constants (`2^{40000000 i}`, ranges `[i, 10⁹ i]`, `σ = ε²/1000`) and the "no other change is needed" statements (l. 106–125) were not checked, and could not be without the parent notes. The note is about the existence of examples that pass certain local tests (an obstruction to an obstruction); its "Scope" paragraph says the exact integer offset is left unsolved.
- **Triage class:** Heuristic or exploratory (a proof sketch that is not self-contained; it should be audited, if at all, together with the `Drop-prime-*` family).
- **Priority for a full audit:** low — depends on a chain of unaudited notes; not used by the manuscript or Lean.

### Rank-loss-spacing.md (342 lines)
- **Kind:** proof note (asymptotic, ineffective) with exact finite examples.
- **Subject:** "Marked" odd states (`R(z) ≤ z^{9/10}`, `R` the product of prime indices): on a trajectory `2^{a_i}x_{i+1} = 3x_i + 1` four marks must be far apart, and on hypothetical cycles the total log-size of marks is bounded. Read in full.
- **Main claims:**
  - Valuation bound (1): for a fixed number of positions and a fixed finite set `S` of primes ≥ 5, `Σ_j log[x_{i_j}]_S ≤ log x + c·d + o(log x + d)` [conditional on the p-adic Subspace Theorem; ineffective].
  - Four marks need `A > 0.448 log m` halvings; `d > 0.137 log m` odd steps if all `a_i ≤ 4`; `d/log m → ∞` if the marked values are `≤ m^θ`, `θ < 1.0778`; from a cycle minimum the fourth mark needs `> 0.767 log m` odd steps [conditional, same input].
  - For hypothetical cycles with minimum `m → ∞`: `Σ_marked log x_i ≤ (c/b + o(1))·s`, number of marks `≤ (1.3332 + o(1))·s/log m`; refinement with `s₁` (§5) [conditional, same input; "no effective numerical onset"].
  - §6–7: every integer whose prime factors are `≤ 2^{50}` is marked; an explicit five-state path of primes `> 2^{60}` is unmarked; four consecutive marked states of 467–468 bits [computational, with Dusart's bound (as quoted by Axler) for `2^{14} ≤ j ≤ 2^{45}`; scripts re-run here].
  - §8: an elementary effective bound `Σ_marked log x_i ≤ J·s·(20J(2 log 2 + c) + 2 log 2)`, `J = #{primes in [5, 2^{256}]}`, for every nontrivial positive integer cycle [proved in note].
- **External inputs:** the p-adic Subspace Theorem (Schlickewei), in the form recalled in `Successor-width.md` §1 (ineffective); Dusart's lower bound for the `j`-th prime as quoted by Axler (1.11), for §6.
- **Lean:** none found.
- **Manuscript:** not in the manuscript (the manuscript uses the Subspace Theorem elsewhere, e.g. for `Three-windows`, but has no prime-index "marks").
- **Red flags:** none confirmed. Unconfirmed concern: the application of the Subspace Theorem in §1 (l. 79–131) chooses the linear forms at each `p ∈ S` after passing to subsequences and argues independence from 2-adic orders; this is the step a full audit must check, and I did not. Tested: the constants `b = 0.3041249`, `0.4488`, `0.1379`, `1.07778`, `1.333219`, `0.7673`; `λ₁₁` is the largest `λ_p` among primes ≥ 5 (checked through 127 by hand, and the asymptotic maximum of `log log p/log p` is near `p ≈ 15`); the five primes of §6 (Miller–Rabin) and the local minimum `1152921504619638631`; `experiments/four_witness.py` and `rank_loss_spacing.py` re-run (pass). For the 467-bit witness I confirmed that the certificate only passes because the cofactors happen to have extra prime factors below `2^{20}` (gains 43.5–47.7 bits versus 46.6–46.8 needed, plus 4.7–4.8 from the cofactor bound), which is what the note describes. The note says (l. 41–42) it has no lower bound forcing even one mark.
- **Triage class:** Conditional (p-adic Subspace Theorem; ineffective), except §8 which is an elementary paper proof.
- **Priority for a full audit:** medium — asymptotic statements about hypothetical cycles resting on a delicate Subspace-Theorem argument; not used by the manuscript or Lean.

### Rank-packet.md (256 lines)
- **Kind:** proof note (probabilistic existence argument) with one exact certificate.
- **Subject:** For the rational cycles of the "balanced construction" (`Successor-balanced.md`: exponents 1 and 2, `p = ⌈q·log₂3⌉`), one can prescribe the cancelled factor `G = gcd(C, D)` of the return fraction and a residue of the reduced numerator, within size limits. Read in full.
- **Main claims:**
  - Theorem: `gcd(C,D) = G` and `C/G ≡ u₀ (mod M)` can be prescribed when `log(GM) ≤ W = 10^{−8}q/log q` (part 1), or with `G` allowed to contain any divisor of `F = 2^s − 3^r` on the subsequence `q = 100r` (part 2) [sketch: relies on §§1–2 of `Successor-balanced.md` for the counts, exterior and greedy choices].
  - Relative mixing (1): a variable containing `≥ q/1000` independent fair choices with coefficients `v(8/9)^j` is equidistributed mod `P` up to `O(q^{−25})` for `log P ≤ 10W` [proved in note].
  - All reduced numerators are coprime to `D/G` and have `log R(n_i)/log n_i = 1 − o(1)` [sketch, uses `Successor-rank-loss.md`].
  - Necessary limit: `D/G ≫ 3^b/m` with `b > 0.47q` (part 1) or `b > 0.09q` (part 2) [proved in note].
  - Exact example `q = 61200`, `p = 97000`, `G = 5F/41` (959 bits), reduced denominator 96,040 bits, `n₀ ≡ 23 (mod 287)`, `|m' − m| < 2^{−254}` [computational; reproduced by re-running the repository script].
- **External inputs:** none published; depends on `Successor-balanced.md` (same batch) and `Successor-rank-loss.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Re-ran `experiments/rank_packet.py` (4 s): bit lengths 96998 / 962 / 959 / 96040, `n mod 287 = 23`, error below `2^{−254}`, "exact arithmetic checks passed". The mixing lemma and the inclusion–exclusion of §3 were read, not checked in detail. The note states (l. 70–72) that these are rational cycles and give no integer return, and (l. 246–247) that cancellation of arbitrary exponentially large divisors is open.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a construction of non-integral rational cycles (a limit on what local tests can prove); outside the manuscript and Lean.

### Rank-rational-balanced.md (346 lines)
- **Kind:** proof note (construction) with an exact small example.
- **Subject:** Non-integral rational odd cycles with exponents in `{1,2}`, bounded max/min ratio, minimum tending to infinity, a fixed prime dividing every reduced denominator, and bounded valuations at any prescribed finite set `S` of primes ≥ 5; plus a version whose minimum is arbitrarily close to a compatible integer. Read in full.
- **Main claims:**
  - Theorem: for every finite `S` there are `K` and such a sequence of rational cycles with `0 ≤ v_p(z) < K` at every state for `p ∈ S`, and a prime `q ∉ S` in every denominator [proved in note: two "bridge" words by a Fourier mixing bound and a union bound, then a balanced arrangement of blocks].
  - Mixing: for `n ≥ 200B(B+1)` pairs the endpoint probability is between `1/(2M)` and `2/M` [proved in note].
  - §3: the minimum can be within any `ξ` of an integer `m` that follows the same `l` steps forward and backward and has the same residues mod `p^K` [sketch: switches, padding and tuning described in prose].
  - Consequence drawn by the note: rational closure, the exponent cap and local integrality at any fixed finite set of primes cannot force a large prime-index loss [interpretation; the note says it does not answer the integer question].
- **External inputs:** none (uses the prime-index estimate of `Successor-rank-loss.md`).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Re-ran `experiments/rank_rational_bridges.py` (6 s, completes without assertion failure; prints three examples, the largest with 63,327 steps and a 100,367-bit reduced denominator). In the printed examples the max/min ratio is about `1.4·10⁵`; this is consistent with "bounded" only as a constant depending on `S`, which is what the note claims. §3 was read, not checked. No wording suggests an integer cycle.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a construction of rational (non-integral) cycles; outside the manuscript and Lean.

### Ranked-valleys.md (107 lines)
- **Kind:** mixture (an "adversarial audit" of two cited notes, a theorem with proof, an exact rational certificate).
- **Subject:** For a nontrivial positive integer cycle parsed into complete runs `C_a = 1^a0` and extra halvings, the node count `N = b + Σ⌈(e−1)/18⌉` is at least 165; in the dimer restriction at least 706 circuits. Read in full.
- **Main claims:**
  - Theorem: `N ≥ 165` [conditional on Bařina's verification below `2^{71}` and on Simons–de Weger Lemma 12 (Rhin): `Λ > (2s)^{−14}`; the five-row determinant certificate is computational].
  - Node inequalities `y > 3^w`, `y ≥ (3/4)^w z`; total weight `U ≥ 2k − 3s > s/6`; gap bound `0 < Λ < 6Σ(y_i − 1)^{−1}`; arc bound `s < 6T(C_{N−j+1} + j − 1)` [proved in note].
  - Dimer corollary: at least 706 circuits when only `A, C₂` occur [conditional, same inputs plus the height chain of `Bidirectional-dimer-bound.md`].
  - Source statements checked by the note's author: Lemma 12 of Simons–de Weger depends on a verified minimum through their Lemma 8; Hercher's Corollary 29 gives the odd count `s > 1.375·10^{11}`; "the 72 bound survives" for the older argument [author's report; not re-checked here].
- **External inputs:** Bařina (verification below `2^{71}`); Simons–de Weger Lemma 12 (Rhin's linear-form bound); Hercher Corollary 29 only for the older `b ≤ 71` argument. None checked against the sources in this triage.
- **Lean:** ingredients only, namespace `ColoredCarry.Valley`: `pair_step`, `pair_chain`, `endpoints`, `raw_floor`, `valley_residue`, `propagate`, `propagate_next`, `extra_halvings`, `geo`, `arc_bound`, `geo_mono`, `merge_arcs`, `many_arcs`, `bracket`. `bracket` is the abstract determinant-gap lemma and is never instantiated with the five rows; the cycle theorem is not in Lean (the note says so itself, l. 92).
- **Manuscript:** this note is the source of `thm:ranked` and its proof, lines 1061–1115 (and is referred to at 1190 as "the ranked-valley argument"), without being cited by file name. The manuscript version was audited in `manuscript-L0764-1632.md` (every step followed, certificate recomputed digit for digit; status Conditional). `notes-cited-1.md` and `notes-cited-3.md` list this note as an unaudited dependency.
- **Red flags:** none seen on a triage reading. Re-ran `experiments/valley_audit.py` (0.1 s; output ends with `excluded_through: 705`, `W_ceiling: 990364246999458`). Checked `2k − 3s > s/6` from `3^{12} > 2^{19}`. The bound is on the number of nodes of a hypothetical cycle, conditional on two external results; the first line of the note says neither result proves nonexistence of cycles.
- **Triage class:** Conditional (Bařina `2^{71}`; Simons–de Weger Lemma 12 / Rhin).
- **Priority for a full audit:** high — the manuscript theorem `thm:ranked` (1061–1115) and three cited notes rely on it; the manuscript's copy has been audited, so the remaining work is to compare the note with it and to check the "audit of the handoff" paragraphs.

### rec_entropy.md (173 lines)
- **Kind:** proof note (counting and ergodic-style limits) with finite checks.
- **Subject:** For `N` distinct consecutive inputs of the shortened map, windows of `J ≈ A·log₂N` parity bits starting at inputs `≤ N^A` cannot be compressed by a fixed-size machine plus a fixed-size phase partition, except at `O(N^{1−ε}·polylog)` starts; consequences for prediction errors, shell crossings and stationary limits. Read in full.
- **Main claims:**
  - Finite count (1): the number of starts in an interval of diameter `< 2^J` admitting fitted entropy `≤ v` is at most `JB + U·t^{2Rt+1}(J+1)^{2Rt}2^{Jv}` [proved in note].
  - (2)–(3): on logarithmic windows, all but `O(N^{1−ε}(log N)^{O(1)})` low starts have fitted entropy `> (1−ε)/A`; a fixed machine makes `≥ H₂^{-1}(1/A)·V_A − o(N)` errors (`A ≥ 1`) [proved in note].
  - (4): the number `X` of changes of `⌊log₃x_i⌋` satisfies `X ≥ c·V_A − o(N)` when `F_p(c) < 1/A` [proved in note; table of coefficients computational].
  - (5), (7): for any subsequential stationary limit, entropy rate `h ≥ sup_A ρ([0,A])/A`, and `∫min(a,A)h(a)dρ ≥ ρ([0,A])` [sketch: limit arguments (stationarity, martingale convergence, weighting) stated briefly].
  - Conditional pointwise version under an extra regularity hypothesis (l. 128–135) [sketch; hypothesis explicit].
- **External inputs:** none.
- **Lean:** none found for these statements (searched `entropy`, `fitted`, `phase`; `Entropy.lean` and `ShellCrossing.lean` concern other statements: the colored return criterion and the crossing identity). The crossing identity `X = Σ|a_i − b(θ_i)|` used in §3 is the one stated at manuscript 4331–4344.
- **Manuscript:** not in the manuscript as stated. Related but different results: Section "Shell crossings…" (4329 ff.) and the `14.3` thresholds at 3950–3994. The table row `A = 14.3` here corresponds to that exponent.
- **Red flags:** none seen on a triage reading. Checked by hand: the separation bound `|kp − m| ≥ 2^{−k−1}/ln 3`, the phase-correction bound, and two table rows (`H₂^{-1}(1/2) ≈ 0.1100`; `F_p(0.112) ≈ 0.4992 < 1/2`). Re-ran `experiments/rec_entropy.py` (1 s, passes). The limit statements of §§4–5 were read, not checked. The note says (l. 139) that nothing here forces low visits and that recurrence and cycle exclusion remain unresolved.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — self-contained unconditional counting statements about arbitrary distinct segments (hence about hypothetical cycles and orbits), not in the manuscript or Lean.

### Reciprocal-prime-mass.md (105 lines)
- **Kind:** proof note (elementary) with an executed check and a stale CI paragraph.
- **Subject:** On a segment of the shortened map with floor `m`, the reciprocal-weighted mass `Σ w_i·a_{p,i}` of the part of the shifted states `X_i = x_i+1` supported on any `k` primes (chosen after seeing the segment) is small; consequences for cycles in terms of `B = mΛ/n`. Read in full.
- **Main claims:**
  - Per odd group the weights `w_i = m·log(1+1/(3x_i))` sum to at most `m/v ≤ 1` [proved in note; re-derived here].
  - (1)–(2): the number of groups containing a mark `a_{p,i} ≥ δ` is at most `b + n(ℓ/δ + 1)/H` [sketch: uses the "exact shifted carry bound" of `Ordinary-time-prime-spacing.md`, another unaudited note].
  - (3)–(6): `Σ_i w_i·F_S(X_i) ≤ k[b + (n/H)(ℓJ + 4/3)]` for any `k` primes; variants for "poor" inputs and for even inputs [proved in note given (2); dyadic integration re-derived here].
  - (7)–(9): for a cycle, the Λ-weighted mean of `F_S` is `≤ k(ℓJ+4/3)/(HB)`; lower bound (9) for the number of bounded-clock rough arcs in terms of `B` [proved in note given (2); the note stresses that no lower bound on `B` is known].
  - §4: smooth-run example `v = 2^d − 1` and a synthetic sequence showing the `log H` factor cannot be removed from spacing information alone [proved in note / illustrative].
- **External inputs:** none needed (Hercher 2023, Remark 7 is cited for the classical reciprocal estimate). Depends on `Ordinary-time-prime-spacing.md`.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Re-derived the group telescoping `Σ log(1+1/(3x_i)) = log[(1+1/v)/(1+1/z)]` and the arithmetic of (3). The JavaScript checker was not re-run. All cycle consequences are conditional on a lower bound for `B` that the note explicitly does not have ("Both scalar problems remain open"). Lines 104–105 are a stale CI log (1,517 declarations), not mathematics.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary, outside the manuscript and Lean, and its cycle corollaries are conditional on an unproved lower bound.

### Record-rank.md (210 lines)
- **Kind:** proof note (elementary) with a small exact example.
- **Subject:** Along the accelerated map `2^{e_i}x_{i+1} = 3x_i+1`, the `k = ⌊L/(20·sqrt(log L))⌋` odd states immediately before a record `M` (`L = log M`) have high multiplicative rank. Read in full, and the main argument was followed step by step.
- **Main claims:**
  - (1): for `M` large and `t ≥ k`, every selection of `l` of those `k` states has multiplicative rank `r ≥ l/2 − 3`; the same before a maximum of a positive integer cycle [proved in note].
  - Finite criterion (2)–(3): if `H < 3^{d(d+1)/2}` and `X > kHT(3^kT)^d` then `(H+1)^l ≤ (1+kHW)^{r+3}` [proved in note: pigeonhole relation, vanishing moments by size, 3-adic valuation of a Vandermonde-type polynomial].
  - Corollaries: at most `2q+6` of the `k` states are supported on any pool of `q` primes; all but `o(k)` have a prime factor above `y = o(L·sqrt(log L))`; a cycle's odd period is at least `k/2 − 3` in terms of its maximum [proved in note given (1)].
  - Example: the 128 odd states from `2^{4096} − 1` have rank at least 117 [computational; snippet re-run here].
- **External inputs:** none (Chebyshev-type prime bound proved in the note).
- **Lean:** none for the claim. `DominantPrime.full_multiplicative_rank` and `valuation_columns_linearIndependent` are about a different sufficient condition (dominant primes of the gaps `z_i`), not this record-window theorem.
- **Manuscript:** not in the manuscript. Related: `cor:primerank` (2998–3004) and `thm:dominantprime` (3006–3017) on multiplicative rank of the gaps `z_i = 2x_i+Q`.
- **Red flags:** none seen. I re-derived the three steps of §1 (the relation `Π x_i^{c_i} = 1` with `Σc_i = Σ i·c_i = Σ E_i·c_i = 0`; `|S_j| < 3^{−kj}` forcing `S_j = 0` for `j ≤ d`; `v₃(P(B_h)) = −dh` against `≥ −dh + d(d+1)/2` forcing `3^{d(d+1)/2} | c_h`) and the parameter choice of §2 (`(9/2)·log 3 > 2`; `3·log 12/20 ≈ 0.373 < 1`; `1 + kHW < (H+1)²`), and found them consistent. This is still a single reading, not an audit. The note says the result does not force any prime to recur.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — a clean unconditional theorem with a short elementary proof (a good candidate for formalization), not used by the manuscript.

### Renyi-bound.md (58 lines)
- **Kind:** proof note (information inequality) with an exact checker.
- **Subject:** An entropy bound for `V` counts `C_t = Σ_{i≤4} f_{ti}(X_i)` of four dependent inputs with total correlation `K`. Read in full.
- **Main claims:**
  - `H(C_1,…,C_V) ≤ hV + (4−h)K/δ` with `δ = 0.0011`, `h = 144313/70000` [proved in note].
  - For four independent Bernoulli bits the Rényi entropy of order `0.93` of the count is at most that of `Bin(4,1/2)`, which is `< 2.047` bits [proved in note; rational enclosures by script].
  - Numerical consequence: for `K ≤ 60`, `L ≥ 4·10⁶`, `V ≤ 0.37521(5.13L+13)+1000` the bound is below `4L − 19000` [computational].
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript (no "total correlation" or Rényi entropy there). Used by other notes (`Nine-signs.md`, `Escape-time.md`, outside this batch).
- **Red flags:** none seen. Re-derived `H(P) ≤ H_α(Q) + (α/(1−α))·D(P‖Q)` and the total-correlation drop identity. Tested numerically: `H_{0.93}(Bin(4,1/2)) = 2.04620`; a random and grid search over four biases never exceeds it; `h = 2.0616143`; `(4−h)·60/δ = 105730.1`; at `L = 4·10⁶` the bound is 15,980,807.6 against `4L − 19000 = 15,981,000` (true, with a margin of only 192 bits, so the numerical corollary is tight but correct at that point). Re-ran `experiments/renyi_bound.py` (passes).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a short self-contained inequality; relevant only through the notes that use it.

### Research-inventory-2026-12-16.md (248 lines)
- **Kind:** index or plan (a guide to the "prime-index" and cycle investigations of 15–16 December, with summary tables).
- **Subject:** Summarises some sixty other notes (`Drop-*`, `Decode-*`, `Successor-*`, `Prime-tree-*`, `Matula-*`, `Denominator-*`, `Gaps-*`): the "23 → 83" coincidences under the prime-index map `P`, tree encodings of integers, factor swaps that preserve first drops, successor identities, and a table of necessary conditions for an integer cycle. Read in full.
- **Main claims (all reported from other notes; none proved here):**
  - `T⁵(P(23)) = P(T⁵(23)) = T⁵(27) = 71`, `2^{12} − 3^7 = 1909 = 23·83`, `3^{12} − 2^{19} = 23·311`, table of edits of 345 [computational; reproduced here].
  - Exactly 83 rational cycles of mean halving count `12/7` with reduced denominator dividing 1909, none integral [computational, from `Denominator-83.md`].
  - Table "Necessary conditions for an integer cycle": e.g. minimum `m < s^{20}` (from `Drop-elementary-period.md`), mismatch/height trade-offs (`Decode-*`), an ineffective statement on mismatch counts (`Gaps-many.md`) [reported; each is a paper proof or sketch in another unaudited note].
  - Section "What has already failed as a universal strategy": four proposed shortcuts and the constructions that defeat them [reported].
  - Control example: the word `1^{17}2^{24}` has rational minimum `m+1 < 176` [computational; value 175.30 reproduced].
- **External inputs:** none named here (the linked notes use several: an external theorem on prime clusters among admissible forms, Subspace-type results, explicit prime estimates).
- **Lean:** none found; the note does not claim any.
- **Manuscript:** not in the manuscript (the manuscript has no prime-index material).
- **Red flags:** none seen on a triage reading. The note defines its terms carefully (l. 8: "proof" means a written argument in a linked note; "The existence of a nontrivial positive integer Collatz cycle remains open") and separates censuses, examples and proofs. Tested: the identities listed above, the four first-landing rows for 345, 575, 759, 1245, and `experiments/verify_inventory.py` (0.1 s, six lines of confirmations). Because it is a summary, its table entries inherit whatever errors the source notes have; in particular the `m < s^{20}` row and the "(corrected 17 December 2026 from `8 ∤ e`)" remark at l. 108 point to notes that deserve their own reading.
- **Triage class:** Index or plan.
- **Priority for a full audit:** low — a guide; audit the notes it summarises instead (it is useful as a map of which of them make strong claims).

### Research-questions-2026-12-16.md (125 lines)
- **Kind:** index or plan.
- **Subject:** Nine research questions (Q1–Q9) for follow-up sessions, each with starting notes, a suggested method and a required deliverable. Read in full.
- **Main claims:** none of its own. It restates as known: the three solutions `22, 166, 15766` of `M(n+1) − M(n) = Y + Y² − XY` through `2·10⁹` [computational, from `Successor-steps.md`]; the 66 + 17 = 83 cycles at denominator 1909 [computational]; the excursion inequality "if `p ≤ 1/8192` then more than `s/8` odd states exceed `2^{1/(64p)}m`" [reported from `Decode-excursions.md`]. Everything else is posed as open.
- **External inputs:** none.
- **Lean:** none.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen. The instructions explicitly ask investigators to separate infinite claims from bounded searches and integer returns from rational examples, and to avoid turning a permutation fraction into a probability.
- **Triage class:** Index or plan.
- **Priority for a full audit:** low — a work plan with no theorems.


### Return-lifting.md (314 lines)
- **Kind:** mixture (proof note with exact finite tables). Read in full.
- **Subject:** For maps `2^e x' = a x + b` (`a` odd, `b = ±1`), how soon an orbit that starts at a multiple of a modulus `m` can return to a multiple of `m`, and how such "returns" lift from `m` to powers of `m`; the running example is `m = 341 = 11·31`.
- **Main claims:**
  1. The shortest return to a multiple of `341^r` takes exactly four odd steps for `a = 3, 5, 7` and every `r ≥ 1` (exhaustive residue search for `r = 1`, lifting for larger `r`). [proved in note + computational]
  2. Lifting theorem: for `m = ∏ p^{r_p}` with `r_p ≥ v_p(2^h − 1)` (`h` the order of 2), the set of feasible return lengths is the same as for the base modulus. [proved in note]
  3. With the extra condition that the orbit stays above its start, the minimum for 341 under `3x ± 1` is ten odd steps; table for 55, 275, 341, 8525 and for `5x+1`, `7x+1`. [computational]
  4. A cycle with `s` odd steps has at most `⌊s/4⌋` odd states divisible by 341; weighted versions `56·h_341 ≤ N + 10 s`, `22·h_{341²} ≤ N + s`. [proved in note from the tables]
  5. Overlapping prime conditions can be satisfied all the way round a rational periodic orbit (§5). [proved in note]
  The note states that it does not show a cycle must contain a multiple of 341.
- **External inputs:** none.
- **Lean:** none found (searched `lean/ColoredCarry` for "return", "341", "lifting"; `InverseLift.lean` is about dyadic inverse digits, a different statement).
- **Manuscript:** not in the manuscript.
- **Checks run:** my script `t23.py` reproduces the reachable-set sizes (1, 10, 85; fourth-step sets 320/310/340 with the zero class first appearing at step four for `a = 3, 5, 7`), the three exponent witnesses and their carries modulo 341, the lift with `341² | C`, the explicit five-state path from 759246389, the ten-step path from 11155815, and the minimum-exponent table of §2. `python3 experiments/return_lifting.py` gives output identical to `experiments/return_lifting_results.json`. The inequalities of §6 were re-derived by hand from the table. The lifting proof of §3 was read, not checked line by line.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Self-contained side result, not used by the manuscript or by Lean.

### return_complexity.md (140 lines)
- **Kind:** proof note. Read in full.
- **Subject:** For an orbit of `2x' = 3^b x + q b` that never repeats a state, lower bounds for the factor complexity `p(m)` of its parity word and of the word of unsigned changes modulo `2^a`.
- **Main claims (all under the hypothesis that the orbit never repeats a state):**
  1. If `p(m) ≤ C m` along a sequence with `C < 1 + 1/r = 2.7095` (`r = log_2 3 − 1`), the states grow exponentially, with `liminf log_2 x_t / t ≥ max(0, (1+1/r)/C − 1)`. [proved in note]
  2. The unsigned-change complexity satisfies `C_a > 1/r = 1.7095` for every `a ≥ 1`. [proved in note]
  3. An improved constant `B = 1 + 1/(r(1+r)) = 2.0786` when arbitrarily long constant runs occur, and a dichotomy with the constant 2.096028. [proved in note; §§3–4 not checked in detail]
  The note says no upper bound on complexity is proved and nothing is claimed about every orbit reaching a cycle.
- **External inputs:** none published. Depends on two other notes: the prefix argument of `Arithmetic-copy-budgets.md` (cited by the manuscript at l. 2859) and the unsigned decoder of `Gap-decoder.md`.
- **Lean:** `VisitPacking.prefix_unique` and `OrbitFingerprint.two_gaps`, `gap_abs`, `least_gap` are ingredients (uniqueness of a state given a long enough parity prefix; the two-gap fingerprint). The complexity bounds and all asymptotics are not formalized; the note says so.
- **Manuscript:** not in the manuscript (searched "factor complexity", "unsigned", 1.7095, 2.0785, 2.7095).
- **Checks run:** the constants (`1/r = 1.70951`, `B = 2.07858`, `(1+√(1−r²))/r − 1 = 2.09603`) and the algebraic identity for the dichotomy constant; inequality (1) re-derived; `experiments/return_complexity.py` completes and prints the counts quoted in the note (145,704 windows, 18,213 starts, 775 segments).
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium. Unconditional statements about every non-repeating orbit, resting on two other unaudited notes; not used by the manuscript.

### Reverse-addresses.md (56 lines)
- **Kind:** mixture (short proof plus one exact count). Read in full.
- **Subject:** For a hypothetical primitive cycle at one specific 38-digit period ("clock" `n`, odd count `s`, fixed in `Reverse-anchor.md`), counts how many "ternary addresses" modulo `3^157` of an incoming inverse word are compatible with the state being the cycle minimum.
- **Main claims:**
  1. Fewer than 1.36 per million of the unit addresses modulo `3^157` can occur at a cycle minimum at this clock (bound `X + (u − ⌊u/3⌋) B_f` with `u = 73`, `f = 243`, `X = 2^20`). [proved in note + computational]
  2. Every unit class is locally realizable by some inverse word (so the restriction is not a congruence obstruction). [proved in note]
- **External inputs:** none published. Conditional on the cap `m < 4·3^156` of `Reverse-anchor.md`, hence on `Phase-reciprocal-budget.md` §3 (cited by the manuscript at l. 3706), and specific to one hypothetical period.
- **Lean:** the note links `PrefixGap.lean` for the parity coding; that module proves an integer gap between states sharing a prefix, an ingredient only, not the count.
- **Manuscript:** not in the manuscript (the word "address" occurs there only in an unrelated sentence, l. 1466).
- **Checks run:** `experiments/reverse_addresses.py` (0.2 s) prints "Parts per billion rounded up 1360" and tests all 6,558 unit addresses through `r = 7`, matching the note.
- **Red flags:** none seen on a triage reading. The statement is a count of residue classes at one hypothetical period; the note makes no probability claim.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Illustration at a single hypothetical period.

### Reverse-anchor.md (56 lines)
- **Kind:** mixture (short proof plus a certificate table). Read in full.
- **Subject:** A local test for whether a given partial inverse history `V` (with `r` odd steps) and forward word `U` can sit at the minimum of a cycle: the minimum is pinned by congruences modulo `3^r` and `2^f`, and if the allowed interval is shorter than `2^f 3^r` at most one integer remains.
- **Main claims:**
  1. Congruence test (1) and uniqueness of the target when the interval is shorter than `J = 2^f 3^r`. [proved in note]
  2. At the clock `n = 58747876685935641174643852319853461199`, `s = 37065783360303743706198517700062797662`, a cycle minimum `m ≥ 2^40` satisfies `m < 4·3^156`, so any incoming word with 156 odd steps determines at most one candidate minimum. [proved in note, conditional on `Phase-reciprocal-budget.md` §3 (6)]
  3. Table of three tested histories `(d, r) = (252,156), (248,156), (227,143)` with candidate counts 1, 1, 1,522,591 and every candidate rejected (invalid lift or an early first drop). [computational]
  The note says the method does not show that a hypothetical cycle must have such a history.
- **External inputs:** none published; `Phase-reciprocal-budget.md` §3 (in another batch; cited by the manuscript at l. 3706).
- **Lean:** none found for this test (`InverseLift.lean` proves uniqueness of dyadic inverse digits, a related but different statement).
- **Manuscript:** not in the manuscript.
- **Checks run:** with 120-digit decimal arithmetic, `λ = n ln 2 − s ln 3 = 8.65352…·10^{-39}`, inside the note's bracket; `0.15176·n/λ ≈ 1.0303·10^75 < 4·3^156 ≈ 1.0789·10^75`; `gcd(n, s) = 1`. `experiments/reverse_anchor.py` (1.7 s) reproduces the three table rows.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. A test at one hypothetical period with three sample histories.

### Rotation-gap.md (79 lines)
- **Kind:** mixture (proof note, Lean link, one computed example). Read in full.
- **Subject:** For two cyclic rotations of a parity word with affine numerators `X_i`, `X_j`, the identity `B(X_i − X_j) = H_ij X_i − D c` and its consequence that the additive order of `X_i − X_j` modulo `D` is `Q / gcd(Q, H_ij)`, where `Q` is the reduced denominator.
- **Main claims:**
  1. Identity (1) for a split `UV` of the word. [Lean: `RotationGap.rotation_identity`]
  2. Modulo any `m` dividing the cycle denominator, with `B` and `B − A` units, `m` divides the rotation gap exactly when it divides the numerator; also for every scale `t`. [Lean: `RotationGap.scaled_gap`, `scaled_gap_iff`, `gap_iff`]
  3. Order formula (2) and the combined formula `L_E = Q / gcd(Q, H_E)`; at context length one a primitive word of length above two has an equal adjacent pair with `H = ±1`, so the first level already recovers `Q`. [proved in note; the order formula is a restatement of item 2 for all `t`, the combinatorial step is not in Lean]
  4. Example: a 65-bit word with 41 ones, `D = 420491770248316829`, `Q = 763142958708379`, `gcd(D, C) = 551`; all 11,554,258,485,616 completions of a rooted family are excluded. [computational]
- **External inputs:** none.
- **Lean:** `lean/ColoredCarry/RotationGap.lean`: `rotation_identity` (a `ring` identity in six integer variables), `scaled_gap`, `scaled_gap_iff`, `gap_iff` (divisibility equivalences with explicit Bézout witnesses for `B` and `B − A`). I read the statements: they are the note's identity (1) and the divisibility form of (2), for arbitrary integer data, so they are stronger in generality and equal in content for those two items. The words, the cycle interpretation, the order formula as stated with `Q`, the "equal adjacent pair" step and the example are not in Lean. The batch list shows no Lean module naming this note; the module exists but does not cite the note by file name.
- **Manuscript:** not in the manuscript as such. `cor:rotations` (l. 1889–1896) is a different statement (Hamming distance to a cyclic shift, by Baker–Wüstholz). The identity `2H(rot w) = 3^{a_i} H(w) + a_i D` at l. 3092 is the one-step case of the same computation.
- **Checks run:** `experiments/rotation_gap.py` (0.5 s) reproduces `D`, `C`, `Q`, the gcd 551, the detected orders at `k = 7, 8, 9` and the count 11,554,258,485,616 with 0 valid suffixes.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Lean-backed (`RotationGap.rotation_identity`, `scaled_gap`, `scaled_gap_iff`, `gap_iff`) for items 1 and 2; items 3 and 4 are a paper proof and a computation, not audited.
- **Priority for a full audit:** low. The algebraic core is machine-checked; the remainder is a short deduction and one example. `notes-uncited-1.md` records another note that uses this identity.

### Saturated-prime-escape.md (227 lines)
- **Kind:** mixture (paper proof plus exact constructions). Read in full.
- **Subject:** Integer arcs (not closed cycles) made of at most `r` "waves" `1^a 0^b` that nearly return to their start. The note shows that the shifted start `X = x + 1` must carry most of its size in primes outside any fixed finite set, and builds explicit arcs showing the bounds are sharp.
- **Main claims:**
  1. Rough-part lower bound `log_2 R_S(X) ≥ n − a_0 − δH` for arcs with high boundary states, and `≥ c n − δH − O(1)` with `c = 1 − 1/log_2 3` when the endpoint ratio is bounded. [proved in note, conditional on the "intermediate-prime theorem" of `Intermediate-prime-budget.md`, which is in another batch and unaudited]
  2. Excursion cost: `P_max/x ≥ (3/2)^{s/r}`, hence `liminf log_2(P_max/x)/H ≥ c/r` under the stated near-return assumptions. [proved in note; elementary]
  3. For every `r` and every odd `M` coprime to 3 there are genuine integer arcs with word `(1^k 0^b)^r`, all wave boundaries ≡ 1 mod `M`, a local minimum at the start, `y/x → 1` from above, and equality in both bounds. [proved in note + computational]
  4. Consequently a budget that charges all prime factors of `X` uniformly is false (§4). [proved in note]
  The note states that these are arcs, that the return is never exact, and that no statement about cycles follows.
- **External inputs:** none published; the theorem of `Intermediate-prime-budget.md`.
- **Lean:** none found (searched for "rough", "wave", "saturat"; nothing corresponds).
- **Manuscript:** not in the manuscript.
- **Checks run:** `experiments/saturated_prime_escape.py` (3.6 s) reports 24 arcs, 1,297,320 compressed parity steps, 97,600 replayed steps, and the last row quoted in the note (`n = 505920`, height 505,934 bits, rough part 466,034 bits, excursion exponent 0.0461326). By hand: the wave map `y = λ(x+1) − 2^{-b}`, `log_2 λ = L{αK}`, the predecessor `p = (4x−1)/3`, and the congruences modulo `M` at wave boundaries.
- **Red flags:** none seen on a triage reading. Claim 1 was not followed back into the note it depends on.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Statements about arcs only, not used by the manuscript; the dependency `Intermediate-prime-budget.md` is the thing to audit first.

### Seven-adic-rule.md (61 lines)
- **Kind:** proof note. Read in full.
- **Subject:** A 7-adic obstruction: if every row of a backward table of odd-to-odd gaps acts modulo 7 as the same nonzero translation, and rows with equal starting residues modulo `7^k` have equal gap vectors modulo `3·7^{k+1}` (condition (F)) for all `k < v_7(h)`, the table of `h` rows cannot close, even modulo `7^{v_7(h)+1}`.
- **Main claims:**
  1. The theorem above. [proved in note]
  2. Dropping the last level of (F) allows closure at any finite precision (explicit family). [proved in note + computational]
  3. Of the 81 four-gap classes modulo three, 22 act as nonzero translations. [computational]
  The note says there is no proof that cycles must follow such templates.
- **External inputs:** none.
- **Lean:** none found (searched for "seven", "7^", "translation").
- **Manuscript:** not in the manuscript.
- **Checks run:** the proof was followed step by step on this reading: `(32z − 65)/81 ≡ z + 3 (mod 7)`, `8^{7^k} ≡ 1 + 7^{k+1} (mod 7^{k+2})`, the induction (1) and the geometric sum `≡ 7 (mod 49)`; I found no gap. `experiments/seven_adic_rule.py` (0.6 s) prints 22 templates, 61,600 modular states, 1,372 steps, 20 closures, as in the note.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Short, elementary, conditional on a template that cycles are not known to follow.

### Shared-targets.md (102 lines)
- **Kind:** proof note with exact finite checks. Read in full.
- **Subject:** (a) A small sharp example where two inverse branches must share a ternary digit. (b) An elementary counting bound on the sum, over all cycles with minimum above `L = 3·2^123`, of the logarithmic gaps `λ_C = n_C ln 2 − s_C ln 3`.
- **Main claims:**
  1. For targets `m ≡ 23 (mod 36)` the number of eight-step unit ancestors is at most 10, not 11, and 10 is attained at `m = 167` (which is not a cycle minimum). [proved in note + computational]
  2. `Σ_{C: min C > L} λ_C < 0.018747`, with no restriction on period, odd count or height. [proved in note; unconditional]
  3. Hence the number `K(n,s)` of distinct cycles with a given pair satisfies `K(n,s)·λ < 0.018747` when `λ ≤ 1/(3L+1)`; at the 38-digit example pair `K < 2.17·10^36`. [proved in note]
  The note says the bound cannot exclude even one cycle, because a single small `λ` fits easily.
- **External inputs:** none (no verification limit is used; the threshold `L` is a hypothesis on the cycles counted).
- **Lean:** none found (searched for "permut", "disjoint", "0.0187"; `VisitPacking.lean` proves that a parity prefix determines a residue class, an ingredient of step (1) only).
- **Manuscript:** not in the manuscript (no match for 0.018747 or the argument).
- **Checks run:** I followed the proof of the interval bound (1) and the summation step by step and found no gap: the injectivity of `F^j` on the union of cycles, `3.0001^6309 < 2^10000` (verified in integers), the parity-word count with two unit representatives below `X_k`, and the Chernoff tail (`< 4·10^{-7}`). My script `t30.py` gives the finite sum through `k = 512` as 0.01874574 `< 0.0187458`, the ten ancestors of 167 exactly as listed, a maximum of 10 over `m ≡ 23 (mod 36)` up to 108,000, and `T^29(167) = 122`. `experiments/shared_targets.py` passes.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high, only because it states an unconditional theorem about all cycles above a threshold (claim 2). The argument is short and I found it consistent; it is a natural candidate for formalization. It does not bound the number of cycles to zero.

### Shell-residue-law.md (123 lines)
- **Kind:** proof note with exact finite tables. Read in full.
- **Subject:** For segments of `n → ∞` distinct positive inputs whose number `X` of changes of `⌊log_3 x_i⌋` ("shell crossings") is `o(n)`, the joint limiting law of the phase `{log_3 x_i}` and the residue of `x_i` modulo any fixed integer.
- **Main claims (all under the hypothesis `X = o(n)`; the note does not claim any orbit satisfies it):**
  1. For every fixed `m` coprime to 6 the joint empirical law of (phase, residue mod `m`) tends to Lebesgue times uniform. [proved in note; a limiting argument with weak limits and an adjacent-swap step]
  2. Modulo `2^a 3^b` exactly `a + ⌈b/p⌉` classes carry positive limiting frequency, each tied to a phase arc. [proved in note]
  3. Finite inequality `‖ν_{n,m} − u_m‖_TV ≤ D_m(k) + (kX + 3H_k + k)/n` with a computable `D_m(k)`; table for `m = 5, 7, 25, 35`. [proved in note + computational]
- **External inputs:** none needed (Gutkin–Veech via Beck–Chen–Yang Theorem E is cited as context only; the note says its proof does not use it). Uses the shell rule of `Geometric-crossing-codes.md` (another batch).
- **Lean:** `ShellCrossing.lean` (`crosses_iff`, `ambiguous_dvd`, `gap_carry`, `common_gap`, `ambiguous_spacing`) formalizes the shell-crossing test and a spacing fact; these are ingredients of the set-up only. No limiting law is in Lean; the note says so.
- **Manuscript:** the same material appears in strengthened form at l. 4329–4496: `thm:shelljoint` (l. 4347–4360) is a quantitative version of claim 1, and `cor:mixedatoms` (l. 4464–4490) is claim 2 with the same proof. Claim 3 and its table are not in the manuscript. The manuscript audit `notes-cited-3.md` names this note as an unaudited dependency.
- **Checks run:** on this reading I followed the adjacent-swap inequality of §2 (`A_0A_1(r) = (3r+1)/4`, `A_1A_0(r) = (3r+2)/4`, the triangle inequality at l. 58–61, and `d(θ) ≤ m‖f − τ_v f‖`) and found no gap; the measure-theoretic passage to weak limits in §1 and the mismatch-density step of §3 were read, not checked in detail. `experiments/shell_origami.py` (1.5 s) reproduces the whole table and the three check counts.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited. (For claims 1 and 2 the manuscript's quantitative theorem supersedes the qualitative statement.)
- **Priority for a full audit:** medium. A manuscript section rests on the same argument and an earlier audit lists this note as an unaudited dependency; the hypothesis `X = o(n)` is never established, so nothing unconditional about orbits follows.

### Shift-counts-and-periods.md (178 lines)
- **Kind:** survey (a dated summary of results whose proofs are in the manuscript, with a reproducibility section). Read in full.
- **Subject:** Summarizes the scalar sparsity bound, the convergent series `Σ M_n^{-α}` with `α = H_2(log_3 2) ≈ 0.949956`, a "critical code" example, the block-return order for rational periodic points, and a table of heuristic alignment models for the `(19,12)` joint count.
- **Main claims:**
  1. At most `4Q·27^h + 2Q·29^h` starts below `Q·32^h` have distinct `5h`-step endpoints. [Lean: `Sparsity.scalar_sparse`, same statement]
  2. `W_q(x_n) ≤ 2^{3652q+1} W_q(x_0) M_n` on distinct segments; `M_n → ∞` on a nonrepeating orbit. [the first is a manuscript paper proof, l. 390; the second is in Lean as the eventual inequality `C·2^n < 3^{visits}` in `Contraction.lean` l. 164, as the note says]
  3. `Σ_n M_n^{-α} < ∞` on a nonrepeating orbit and the analogous sum over cycles. [stated as a paper proof located in the manuscript, l. 590 ff.; not proved in the note]
  4. Block-return criterion for rational periodic points. [Lean: `Period.rational_period_lock` proves the two coordinate divisibilities for a possibly unreduced denominator; the passage to least denominators is a paper proof, as the note says]
  5. Alignment models predict about 511 or 613 marked hits against 1,482 observed for `(19,12)`. [heuristic; the note says none of the models is a proved law or a significance test]
- **External inputs:** none.
- **Lean:** `Sparsity.scalar_sparse`, `Period.rational_period_lock`, `Contraction.lean` (eventual multiplier inequality). I read the first two statements; they match items 1 and 4 as described. The analytic claims (items 2 first half, 3) are not in Lean.
- **Manuscript:** this note is a summary of manuscript material: l. 390 (`2^{3652q+1}`), l. 590 (`α`), l. 705–760 (critical code, `2^{4073}`), l. 169 and 267 (the 13,608 and 1,482 counts).
- **Checks run:** none beyond locating the statements; the five scripts were not run. The Lean build figures in the last section ("17 modules", "477 declarations") are a dated snapshot; the directory now holds 78 modules.
- **Red flags:** none seen on a triage reading. The module count is stale, which is an editorial matter.
- **Triage class:** Superseded (by the manuscript sections it points to, l. 380–770, which contain the proofs; the note proves nothing itself).
- **Priority for a full audit:** low. Audit the manuscript sections, not this summary.

### Shift-floor.md (106 lines)
- **Kind:** mixture (short proof plus one exact finite exclusion). Read in full.
- **Subject:** An exact identity expressing `E·x` (`E = 2^N/3^S − 1`) for any state `x` of a cycle as `1 − t^S` plus a nonnegative charge for every even input (`t = 2/3`), and the prefix inequality (2) it gives; applied to exclude a narrow interval of states at the 38-digit pair `(N, S)`.
- **Main claims:**
  1. Identity (1) and prefix inequality (2) for every state of a positive cycle. [proved in note; re-derived on this reading]
  2. A state in interval (3) has its first `A` inputs odd, and later prefixes satisfy the ballot bound (4) and the charge bound `C_r < 3/2`. [proved in note; (4) not checked in detail]
  3. At `(N, S)` as displayed and `A = 68`: of the 623,237 candidates in `[B, H)` congruent to −1 mod `2^68`, 207,745 are multiples of three and 415,492 violate (2) within 309 steps, so every state of a cycle with these counts is at least `H`. [computational, with certified rational enclosures]
  The note says this excludes a relative interval of width about `1.6·10^{-12}` and leaves existence open.
- **External inputs:** none.
- **Lean:** `EvenCharge.lean` (`evenCharge_eq`, `evenCharge_prefix`, `cycle_evenCharge`, `evenCharge_nonneg`) formalizes the even-charge identity cleared of denominators and its nonnegativity, which is identity (1); the tail-subtracted inequality (2) and the finite exclusion are not formalized (`research/Backlog.md` l. 183 lists (2) as still to do). I did not compare the Lean statement of `cycle_evenCharge` with (1) term by term.
- **Manuscript:** not found in the manuscript (searched for the interval endpoints and counts). `notes-cited-1.md` lists the note as a dependency of a cited note that it did not read.
- **Checks run:** I re-derived `E x = Σ t^{i−1} 2^{h_i}/3`, identity (1), inequality (2) and the forced-prefix argument for (3). `experiments/shift_floor.py` (0.4 s) reproduces `B`, `H`, the width, and the counts 126,743 / 26,856 / 623,237 / 207,745 / 415,492 / 309.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited (identity (1) is Lean-backed as an ingredient by `EvenCharge.lean`).
- **Priority for a full audit:** medium. Named as an unaudited dependency by an earlier audit; the identity is simple and the exclusion is a finite computation at one hypothetical pair.

### Short-clock-order.md (207 lines)
- **Kind:** mixture (paper proof and an exact finite certificate). Read in full.
- **Subject:** When two positive integers have the same odd count `s` over `l` shortened steps, whether their order is preserved; and what order preservation forbids for a cycle that repeats a pattern of block lengths and odd counts.
- **Main claims:**
  1. An order inversion needs `H ≥ B + A(y − x)` with `H = (2^e − 1)(3^s − 2^s)`; hence fibers with `s ≤ 1`, `e ≤ 1` or `H < B + A` are nondecreasing; so are all fibers with `e = 2`. In particular every count fiber with `l ≤ 5` is nondecreasing. [proved in note]
  2. At `l = 6` the only inversion is `s = 2`, `x ≡ 48 (mod 64)`, `y = x + 1` (on cycles: `x ≡ 112 (mod 192)`). [computational, exhaustive by the lift argument]
  3. A primitive positive integer cycle is not `r ≥ 2` consecutive copies of a common "clock skeleton" all of whose blocks are good fibers; in particular the aligned sequence of odd counts in blocks of length `l ≤ 5` has full period `n/l`. [proved in note]
  4. With six-step blocks allowed, the number of exceptional adjacent pairs obeys `Σ_h I_h ≥ r − 1` and `I_h ≤ min(⌊r/2⌋, 1 + ⌊(W_h − 1)/192⌋)`. [proved in note; not checked in detail]
  5. The rational analogue is false (word `0110`, denominator 7). [computational]
- **External inputs:** none.
- **Lean:** none found (searched for "monotone", "inversion", "skeleton", "rank").
- **Manuscript:** not in the manuscript.
- **Checks run:** I followed claim 1 (carry range, the cases `l = 5, s = 2` with `35 < 41`, and the `l = 6` bounds `d ≤ 1, 2`) and the rank argument of claim 3, and replayed `48 → 8` and `49 → 7` by hand; the `e = 2` case analysis (l. 28–57) was read, not checked line by line. `experiments/short_clock_order.py` (1 s) prints the counts quoted in §5 and the single inversion class `(2, 48, 1, 8, 7)`.
- **Red flags:** none mathematical. Editorial: l. 194–206 are a pasted CI and tooling log from the day of writing ("Local Lean/lake absent, git DNS failed"), which says nothing about the note's content.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium. Claim 3 is an unconditional (if narrow) statement about integer cycles; the argument is short and elementary and would formalize easily.

### Signed-pade.md (129 lines)
- **Kind:** proof note with an exact checker. Read in full.
- **Subject:** An explicit lower bound for the linear form `λ = n ln 2 − s ln 3` by a symmetric Padé-type integral, and the resulting polynomial cap on the minimum of a long cycle.
- **Main claims:**
  1. For `n > 2^4096` and `0 ≤ s < n log_3 2`: `λ > n^{-4.18}`. [proved in note, with one published prime-counting estimate]
  2. For `n ≥ 2^{10^6}`: `λ > n^{-4.13}`. [proved in note, same input]
  3. Hence a positive cycle of period `n` in these ranges has minimum `m < n^{5.18}/3`, respectively `m < n^{5.13}/3`. No verification of the Collatz map is used. [proved in note from 1 and 2]
- **External inputs:** Broadbent–Kadiri–Lumley–Ng–Wilk, Corollary 15.1 (A.30), for `ψ(d) < 1.0101 d` when `d ≥ 10000` (below that the script computes the lcm exactly). I did not check that corollary against its source. The kernel is credited to a preprint by Sadeghi, Ma and Pasumarthi (link at l. 16) and through it to Salikhov and to Bouchelaghem, He, Li and Wu; the note says it does not use the preprint's theorems. I did not verify the citation.
- **Lean:** none found (searched for "Pade", "lcm", "irrational"; nothing corresponds).
- **Manuscript:** not in the manuscript. Other notes depend on it: `notes-uncited-4.md` records an "unconfirmed concern" for a note whose large-period case rests on claim 2; `research/STATUS.md` l. 405 lists it with `Nine-signs.md`, `Entropy-bridge.md` and `Renyi-bound.md`.
- **Checks run (this is more than a skim, less than an audit):** I followed the whole argument once. Verified by hand: the decomposition `λ = (2n−3s) ln(4/3) + (n−2s) ln(9/8)`; the roots `28, 30, 35, 35, 40, 42` and `2∏r = 70²·840²`; the values `1, 4/3, 3/2` of `x/(70−x)` at the endpoints; the integrality `70·2^k A_ℓ/840^{ℓ−1} ∈ ℤ` from the substitution `x = 840w`; the residue formula of §3 and the positivity of the half-integer binomials; `3675·3650·3626/2450² = 8103` exactly; the maximum 0.0039745 of the kernel near `y = 10.635`; the exponents `−2.8146` and `11.7133` per unit of `k`; and the final arithmetic `4.1777 < 4.18`. My script `t36.py` confirms for `k = 1,…,5` that `T·A_1` is an integer, `0 < A_1 < 53·8103^k`, `J_- < 0 < J_+`, and (to floating-point accuracy, meaningful for `k = 1, 2`) that `T(J_- − A_1 ln(4/3))` and `T(J_+ − A_1 ln(9/8))` are integers. `experiments/signed_pade.py` (1 s) passes. Not checked: §5 beyond its arithmetic, the lcm computation for `2000 ≤ d < 10000`, and the external corollary.
- **Red flags:** none found. Unconfirmed concern, by nature rather than by evidence: the claim is an effective irrationality-type bound for `log_2 3` with exponent near 5.13, close to the best published non-effective-constant results for this kernel; a result of that strength with fully explicit constants deserves an independent line-by-line audit before anything is built on it.
- **Triage class:** Conditional (Broadbent–Kadiri–Lumley–Ng–Wilk Corollary 15.1 for the lcm bound); otherwise a paper proof, not audited.
- **Priority for a full audit:** high. A strong unconditional-looking theorem that other notes rely on (see `notes-uncited-4.md`), with no Lean counterpart.

### Sign-mirror.md (494 lines)
- **Kind:** mixture (short proofs, exact finite checks and censuses; each statement is labelled "proved" or "census" by the note). Read in full.
- **Subject:** A control study: the stride, cycle-count and factor-swap findings of `Research-inventory-2026-12-16.md` (number coincidences around 23, 83 and prime ranks) are redone for the map `3x − 1`, recording for each whether it mirrors, changes or breaks.
- **Main claims:**
  1. `T_-(−x) = −T_+(x)`; residue statements transfer, order and prime-rank statements do not (Lemmas 1–2). [proved in note]
  2. The 30 length-19 first-drop families of `3x − 1` are those of `3x + 1` in reversed order; the one family with gap divisible by 23 sits at positions `23 + 30t`, so the inventory's "no prime-numbered position drops by a multiple of 23" fails for `3x − 1`. [proved in note + computational]
  3. Theorem 4: for `3/2 ≤ N/s < 2` and `Q | |2^N − 3^s|` with `Q³ ≤ q²`, the number `B(N,s)` of rational cycles is at least `Q`, except for eight listed triples, all at `N/s = 3/2`. [proved in note, computer-assisted for `N < 60`; three of the exceptional counts come from the C++ helper alone, as the note says]
  4. On the companion sequence `E_s = 3^s − 2^{k_s − 1}` no prime-index pair among 5,131 parents has equal debuts. [census]
  5. The swap minima 55 and 52 mirror exactly; several other rows change (table of §6). The identity `139 = P(34)` is tested against a pre-fixed population and stays a single instance (§7). [computational / census]
- **External inputs:** none (Dirichlet's theorem is mentioned for "infinitely many prime positions", which is not needed for the two explicit instances).
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Belongs to the prime-index inventory thread, which is outside the manuscript.
- **Checks run:** `python3 experiments/sign_mirror.py` (compiles the C++ helper to a temporary directory; about 100 s) exits 0 and its output is byte-identical to `experiments/sign_mirror_results.json`. By hand: slot 1 of the table (`33 → 17` with word `111110011000`) and the two sufficiency inequalities of Theorem 4(ii) at `N = 60`. The rest was read, not recomputed.
- **Red flags:** none seen on a triage reading. Worth recording as a lead: l. 377–382 report that the criterion "`8 ∤ e`" in `Drop-factor-ladder.md` and in the inventory was wrong and was corrected to "`4 ∤ e`" on 17 December 2026; `Drop-factor-ladder.md` l. 31 and 106 now read `4 ∤ e`.
- **Triage class:** Paper proof, not audited (with census parts marked as such by the note).
- **Priority for a full audit:** low. A control for number coincidences that are outside the manuscript and outside Lean; nothing depends on it.

### Small-prime-dichotomy.md (187 lines)
- **Kind:** proof note. Read in full.
- **Subject:** For a nontrivial integer cycle of the accelerated map whose halving exponents are all 1 or 2, what the absence of the primes 5, 7 and 11 among the odd states forces on the exponent word.
- **Main claims (all under the hypothesis that every `e_i` is 1 or 2):**
  1. If 5 never divides an odd state, every run of 1s has even length and `N` is even. [proved in note]
  2. If 5 and 7 never divide an odd state, the word has form A (blocks `C = (1,1,2)`, `D = (2,2)`) or form B (blocks `F = (1,1)`, `D`); in either case `max > 4·min`. [proved in note; the excursion argument, l. 139–181, not checked in detail]
  3. If 5, 7 and 11 are absent, only form B survives; so an odd `s` forces a hit to 5, 7 or 11, or a step with at least three halvings. [proved in note]
- **External inputs:** none (the bound `m ≥ 33` is obtained from fifteen explicit first drops, not from a verification limit).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Checks run:** my script `t38.py` reproduces the modulo 7 table, the residue paths modulo 35 (`11,17,26,11`; `11,26,11`; `6,27,6`; `6,31,6`), the modulo 11 table, the fifteen first-drop counts for odd starts 3 to 31, `(100/33)^5 < 2^8`, and the numerator differences 70 and 210 for `FD/DF` and `CD/DC`. By hand: the modulo 5 analysis, the recurrent component `{2,4,5,6,10}` with return words `DC`, `CDD`, `D^5`, and the final step `Q | 35 ⇒ Q = 7 ⇒` contradiction.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Elementary, restricted to cycles with halving exponents at most 2 (none are known to exist or to be forced), not used elsewhere.

### Sparse-gap-CRT.md (73 lines)
- **Kind:** mixture (paper proof and exact finite censuses). Read in full.
- **Subject:** For the map `2x_{t+1} = 3^{b_t} x_t + q b_t`, observing the unsigned gaps `|x_{t+1} − x_t|` modulo `2^k` at every time and modulo chosen odd moduli `m_t` at some times: an exact count of the records that have two input classes.
- **Main claims:**
  1. Every realized record has one or two input classes modulo `N·M`; exactly `4M/K_0 + 4M/K_1` records have two, with `K_0`, `K_1` the stated overlap costs. [proved in note, relying on the eight-pair classification of `Gap-decoder.md`]
  2. Two adjacent samples modulo `M` give `K_0 = K_1 = M` (eight ambiguous records, the minimum); unique identification on `[1, H]` apart from 1, 2 when `H < R·min(K_0, K_1)`. [proved in note]
  3. Examples with `M = 65` (8, 264, 56 pairs). [computational]
  The note says more observations are not restrictions on an unknown seed and nothing forces a return.
- **External inputs:** none needed (Bernstein–Lagarias 1996 cited as background). Depends on `Gap-decoder.md` (another batch, unaudited).
- **Lean:** `OrbitFingerprint.lean` (`gap`, `gap_abs`, `two_gaps`, `least_gap`) is the Lean counterpart of the dyadic gap decoder, an ingredient; the CRT count is not formalized (the note says so).
- **Manuscript:** not in the manuscript.
- **Checks run:** `node experiments/sparse_gap_crt.js` (8 s) and `node experiments/sparse_gap_variable_moduli.js` (0.7 s) complete without a failed assertion; the last printed fields (`large: 77632`, `zeroOverlap: 12`) match the note. The proof was read, not checked in detail.
- **Red flags:** none mathematical. Editorial: l. 70 is a pasted CI log paragraph.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Exact bookkeeping of an observation scheme; nothing depends on it.

### Sparse-pair-clock.md (310 lines)
- **Kind:** mixture (paper proofs and exact finite certificates). Read in full.
- **Subject:** Pairs of starts `x < y = x + d` that share a "clock" (same length, same number of even inputs) with at most two even inputs: an exact terminating automaton for the possible (length, output gap) pairs, a counterexample family at three even inputs, and consequences for the alternating-reset templates of `Rank-gap-resets.md`.
- **Main claims:**
  1. With at most two evens, a nonmerged equal-count pair has length `l < 16(log_2(d + 9) + 1)`; exact maxima for small `d` (for `d ≤ 12`: length 13, output gap 229; for `d ≤ 10000`: length 29). [proved in note + computational]
  2. With three evens both the bound and monotonicity fail: an explicit family of adjacent starts with signed output gap −4 for every `k`. [proved in note]
  3. Transport inequality `|B q' − A q| ≤ H` for sorted gaps, and lower bounds on the prefix clocks of a template with exactly two growth resets (table; template length at least 77). [proved in note, built on the reset theorem of `Rank-gap-resets.md`; not checked in detail]
  4. At least two (for block lengths up to 8, three) separate expansive phases are needed in each prefix. [proved in note + computational]
  The note says no forced repeated skeleton exists and nothing is excluded for unbounded reset counts.
- **External inputs:** none needed (Lagarias 1985 cited for the parity-vector formula).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Checks run:** I replayed the three-even family at `k = 0` by hand (`760 → 728`, `761 → 724`, words `0 00 11111` and `1 01 10110`, gap −4). `experiments/sparse_pair_clock.py` (0.5 s) ends with `all_assertions_passed: true`; the stored results give the length-29 witness gap 5632 and the caps `45, 243` and `90, 750` quoted in §4.
- **Red flags:** none mathematical. Editorial: l. 291–298 are a pasted CI and tooling log.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Conditional on a template structure that cycles are not known to have; depends on two other notes of this batch (`Rank-gap-resets.md`, `Short-clock-order.md`).

### Sparse-products.md (186 lines)
- **Kind:** computation log with a covering argument (the note calls its result a computer-assisted theorem). Read in full.
- **Subject:** Sharp upper bounds for the first-drop time `τ(3^a 5^b)` when the exponents have small total signed binary weight `w(a) + w(b) ≤ W`.
- **Main claims:**
  1. Sharp maxima `J = 7, 96, 233, 379, 601, 788` for `W = 2, …, 7`, for all positive `a, b` of that weight. [computational, with a proof that the finite search covers unbounded exponents]
  2. The same bounds when the weight test is applied to the least positive residues of the exponents modulo `2^{J−2}`; e.g. weight at most 7 modulo `2^786` implies `τ ≤ 788`. [proved in note from 1]
  3. The bounds persist under multiplication by cofactors ≡ 1 modulo `2^J`. [proved in note]
  The note says this concerns first drops only and gives no convergence claim.
- **External inputs:** none. Uses the signed-digit normalization of `Exceptional-power-descent.md` (another batch).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Checks run:** `python3 experiments/check_sparse_products.py` (0.4 s) prints "Checked 21 witnesses and 6 upper bounds" (it recomputes the bounds only through weight four, as the note says). The main C++ search (2.3·10^9 prefixes, OpenMP and GMP) was not rerun. `v_2(3^{2^h} − 1) = v_2(5^{2^h} − 1) = h + 2` checked by hand.
- **Red flags:** none seen on a triage reading. The bounds for `W = 5, 6, 7` rest on a single C++ program whose run I did not reproduce.
- **Triage class:** Computation log (computer-assisted theorem; covering argument is a paper proof, not audited).
- **Priority for a full audit:** low. Side result on first drops of special integers; nothing depends on it.

### SU3-weight-lattice.md (96 lines)
- **Kind:** mixture (elementary identities with proofs, exact finite counts, and a dictionary to Lie-theoretic language). Read in full.
- **Subject:** Rewrites the colored map on Eisenstein integers in terms of the A2 weight lattice: two Weyl-invariant polynomials `N`, `P`, a quotient recurrence for them, an invariant form of the carry divisibility test, and a decomposition of the admissible colorings as a representation of `S_3`.
- **Main claims:**
  1. `Σ L_i² = 6N`, `Σ L_i³ = 3P`, characteristic polynomial `X³ − 3NX − P`, discriminant `729 a² b² (a − b)²`; quotient rule `4N' = 9N + 3t + 1`, `8P' = 27P + 27t² − 54N + 9t + 2`. [proved in note; elementary]
  2. `M | u` and `M | v` iff `M² | N(c)` and `M³ | P(c)` (for `gcd(M, 6) = 1`); at primes ≡ 2 mod 3 the norm alone suffices. [proved in note]
  3. Every carry has nonzero charge modulo 3, so no nonzero periodic point lies in the root lattice. [proved in note]
  4. Weyl-sector statement: the admissible colorings form `q` three-element orbits plus free six-element orbits, so `mult(trivial) − mult(sign) = 1_{D | H}`. The note states that this is equivalent to the scalar divisibility obstruction, not a vanishing theorem. [proved in note]
  5. Exact counts, e.g. `(19,12)`: 50,638,971 hits modulo 23, 271,890 modulo 311, 1,482 jointly, against about 511 under independence. [computational; the comparison is explicitly not a significance test]
- **External inputs:** none (web pages on A2 weights are cited as background).
- **Lean:** `WeylOrbits.lean` (`weylAct_orbit_ne`, `weylAct_eq_e_of_weylOrder_eq`, `offAxis_orbit_iff`) proves that the six Weyl conjugates of an off-axis point are distinct and that this persists along orbits, which is the ingredient behind "trivial stabilizer" in claim 4. The invariants `N`, `P`, the quotient rule, the divisibility criterion and the multiplicity formula are not in Lean.
- **Manuscript:** partly. The orbit count "(3^s − 3)/6 free orbits" is at l. 254 and the remark at l. 203; the count 1,482 at l. 267. The invariants `N`, `P` and the Lie-theoretic dictionary are not in the manuscript.
- **Checks run:** `Σ L_i² = 6N` and the example `(15, 7)` (`N = 169`, `P = 506`) by hand. `python experiments/su3_weights.py` (2 s) gives output equal as JSON to `experiments/su3_results.json` (the two files differ only in the order of two keys), including the `(19,12)` counts above.
- **Red flags:** none seen on a triage reading. The note is careful to say that the SU(3) language is a dictionary and that nothing about scalar cycles is proved.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Reformulation and finite counts; the parts that matter are already in the manuscript.

### Subproduct-threshold.md (155 lines)
- **Kind:** proof note. Read in full.
- **Subject:** For odd factors `x_i` with `v_2(x_i + 1) = d` exactly, how many are needed so that some product of an odd number of them has its first drop at the earliest possible step `J = ⌈d log_2 3⌉`.
- **Main claims:**
  1. A product of depth `d` drops at step `J` iff `u ≡ 3^{-d} (mod 2^{J−d})` where `x = 2^d u − 1`. [proved in note; needs the size inequality of claim 4]
  2. Sharp threshold: `2^{J−d} − 1` factors force such a subproduct; `2^{J−d} − 2` do not, even with prescribed prime bases. [proved in note; followed on this reading]
  3. For more factors, the fraction of odd-size subsets dropping at `J` is `2/N` up to an explicit error `2(1 − 1/N) cos(π/N)^M`. [proved in note; not checked in detail]
  4. `2^J − 3^d > 2^{J−d} − 1` for all `d ≥ 2`: by direct comparison for `d < 128`, by one explicit convergent for `d < 10^16`, and by Matveev's theorem beyond. [proved in note with one external theorem]
- **External inputs:** Matveev's lower bound for linear forms in logarithms, as quoted in Evertse's lecture notes (Theorem 1 there), used only for `d ≥ 10^16`. I did not check the quoted constant against the source; the margin in the final comparison is large (about `1.2·10^14` against `6.9·10^15`). The note writes `ln(2ed)` where the usual form of the theorem would give `ln(4ed)` with the coefficient bound `J < 2d`; the margin absorbs this, so I report it as an unconfirmed minor imprecision, not an error.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Checks run:** the table (all eight rows) and the subset-sum argument of §2 by hand, including `v_2(P^k − 1) = d + v_2(k)`; the deduction `Λ > 1/(4b) > 2^{-127}` from the convergent. `experiments/subproduct_threshold.py` runs (0.03 s) and prints the table rows.
- **Red flags:** none confirmed; the minor point about `ln(2ed)` above is unconfirmed and harmless if real.
- **Triage class:** Conditional (Matveev's theorem, for depths `d ≥ 10^16` only; for smaller depths the proof is elementary and computer-checked).
- **Priority for a full audit:** low. Side result on first drops; nothing depends on it.

### Successor-balanced.md (172 lines)
- **Kind:** proof note (terse asymptotic existence argument) with one finite certificate. Read in full.
- **Subject:** Constructs rational cycles of the accelerated map (denominator `D = 2^p − 3^q`) whose minimum is exponentially close to an integer `m`, whose first and last `h` steps are genuine integer trajectories, and all of whose reduced numerators have prime-index product `R(n)` with `log R(n)/log n → 1`.
- **Main claims:**
  1. Existence of such cycles with `20m ≤ q ≤ 21m` and `0 < |m' − m| < 14(8/9)^{⌊m/2⌋}`. [sketch: CRT, a greedy fit, and a Fourier/inclusion–exclusion argument giving `gcd(C, D) = 1` with probability `≫ 1/q`]
  2. Uniformly high rank `r = 1 − o(1)` on the exposed integers and on all numerators. [sketch, using `Successor-rank-loss.md`]
  3. Finite certificate: `h = 2`, `m = 379`, `q = 7588`, `p = 12027`; all 7,588 numerators have `r > 3/4`. [computational]
  The note says this gives no integer cycle and no bounded integer return defect.
- **External inputs:** none named; the prime number theorem is used implicitly through `log π(ℓ)/log ℓ → 1`, and an explicit Chebyshev-type bound is derived in §4.
- **Lean:** none found.
- **Manuscript:** not in the manuscript (prime-index material is outside it).
- **Checks run:** `python3 experiments/successor_balanced.py` (1 s) prints "all numerator rank exponents exceed 3/4". The asymptotic argument of §§1–3 was read, not checked; several steps are stated in one line each.
- **Red flags:** none seen on a triage reading. The asymptotic claims are at sketch level.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. An existence statement about rational cycles in the prime-index thread; nothing depends on it.

### Successor-cancellation.md (213 lines)
- **Kind:** proof note. Read in full.
- **Subject:** Upper bounds for `G = gcd(D, C)` (the cancellation between the cycle denominator `D = 2^N − 3^s` and the offset `C` of a word of halving counts), obtained by comparing the word with a shifted copy of itself, and a second test for words cut into blocks.
- **Main claims:**
  1. For a shift `ℓ` with `ℓN ≡ g (mod s)` and `k < s` discrepancy positions with largest gap `L`: `G ≤ k·2^{(s−L)N/s + B + g/s} ≤ k·2^{(s−L)N/s + k + g}`; for `k = 1`, `G | 2^g − 1`. [proved in note; the first part of the proof followed on this reading]
  2. Hence an integer cycle with coprime counts needs `k ≥ √(αs) − O(log s)`; with `a_i ≤ 4`, `k ≫ s^{1/3}`; the mean of `k` over shifts is at least `√N − O(log s)`. [proved in note, conditional on `Δ = O(log s)`; the averaging argument was not checked in detail]
  3. Primitive mechanical words have exactly one discrepancy, so `G = 1`; the only positive integer cycle in that class is the fixed point. [proved in note]
  4. Cyclotomic block test (3): `gcd(W, C) ≤ W·(b/(P+Q))·(max f_j − min f_j)/B_*`. [proved in note; not checked in detail]
  The note says these are necessary conditions and do not limit all discrepancy schedules.
- **External inputs:** none published is named. Claim 2 needs `Δ = −log_2(1 − 3^s/2^N) = O(log s)`, i.e. a lower bound for `|N ln 2 − s ln 3|`; the note takes it from the in-house "elementary two-sided bound" of `Drop-free-excursions.md` §1 (another batch, unaudited). The manuscript obtains the same kind of bound from Baker–Wüstholz.
- **Lean:** none found for these statements. (`PrimeCuts.lean` and `RotationGap.lean` formalize related gap identities; a new untracked file `CancelBudget.lean` was being written by another agent during this triage and concerns a different manuscript theorem, `thm:cancelpack`.)
- **Manuscript:** closely parallel material at l. 3684–3698 (balanced words have gcd one; the only integral case is the trivial cycle) and l. 3713–3790 (near-mechanical denominator bound, `r = Ω(√n)`), in shortened-map coordinates and with Hamming distance to a mechanical reference in place of the shift discrepancy count. The note's statements are not copied there; claim 4 is not in the manuscript.
- **Checks run:** I followed the proof of claim 1 through the oddness step and the case `k = 1`, and claim 3 from it. `experiments/successor_cancellation.py` (0.4 s) prints the perturbed-word data `(12, [1, 29, 30], 28, 1)` and the boundary case `([35504, 16655], 6283, …, 1909)` quoted in the note, plus 7,779 shift and 69,111 block-cut checks.
- **Red flags:** none confirmed. Unconfirmed concern: the asymptotic consequences in claim 2 rest on an in-house effective bound for the linear form (see `Signed-pade.md` above and `Drop-free-excursions.md`); with Baker–Wüstholz in its place they would be Conditional on a published theorem.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium. Unconditional-looking necessary conditions on integer cycles, parallel to a manuscript theorem; the dependency on the in-house logarithmic estimate should be resolved.

### Successor-edits.md (182 lines)
- **Kind:** proof note (combinatorics of rooted trees) with small exact checks. Read in full.
- **Subject:** A leaf-edit distance `d(n, m)` between the Matula (prime-index) trees of two integers, its invariance properties, and how far apart the trees of `n` and `n + 1`, or of a start and its first drop, can be.
- **Main claims:**
  1. `d(ca, cb) = d(a, b)`, `d(P(a), P(b)) = d(a, b)`, `d(a^r, b^r) = r·d(a, b)`. [proved in note; not checked in detail]
  2. `d(P^i(9), P^j(9)) = 4 + j − i`; in particular `d(23, 83) = 5`. [proved in note]
  3. For coprime `a, b`: `d(a, b) ≥ max(Ω(a), Ω(b))`; along `x = (4^j − 1)/3 → 4^{j−1}` the normalized distance tends to one. [proved in note]
  4. Every infinite odd first-drop family contains starts landing on powers of two, with normalized distance tending to one on subsequences. [proved in note]
  The note says the metric gives no descent rule and no conclusion on cycles.
- **External inputs:** none (Matula's numbering is cited).
- **Lean:** none found.
- **Manuscript:** not in the manuscript (prime-index thread).
- **Checks run:** `experiments/successor_edits.py` (0.9 s) completes and prints the residue classes of `t` for four words. `P(9) = 23`, `P(23) = 83`, `P(83) = 431` confirmed.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Descriptive combinatorics outside the manuscript; nothing depends on it.

### Successor-equality.md (145 lines)
- **Kind:** proof note (probabilistic number theory, moment method). Read in full; no script.
- **Subject:** How often the prime-index product `R(n)` is exactly preserved by `n → n + 1`, by `n → 3n + 1`, by `m` shortened Collatz steps, or by the first drop, in the sense of natural density.
- **Main claims:**
  1. For nonproportional affine forms, `(f(an+b) − f(cn+d))/√(6 log log X)` tends to a standard Gaussian, where `f(n) = v_2(R(n))`; hence exact ties have density zero. [proved in note; a standard Erdős–Kac moment argument, not checked in detail]
  2. `R(n) = R(n+1)` and `R(n) = R(3n+1)` have density zero. [proved in note from 1]
  3. `R(n) = R(C^m(n))` has density exactly `2^{-m}`. [proved in note from 1]
  4. Among odd inputs, `R(n) = R(F(n))` has relative density zero. [proved in note from 1]
  The note says individual exceptional inputs and cycles are left untouched.
- **External inputs:** Mertens' formula; the moment method as in Granville–Soundararajan, "Sieving and the Erdős–Kac theorem" (cited for background, the note gives its own proof).
- **Lean:** none found.
- **Manuscript:** not in the manuscript (prime-index thread).
- **Checks run:** `c_1 = 1`, `c_2 = 3`, variance `6 log log X` by hand. Nothing else.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Density-zero statements, which say nothing about individual orbits.

### Successor-lattice.md (223 lines)
- **Kind:** proof note (multiplicative number theory) with small exact checks. Read in full.
- **Subject:** The completely multiplicative map `E` from positive integers to the Eisenstein lattice defined by `E(2) = 1`, `E(P(j)) = E(j) + ω`; which values occur at consecutive integers and with what natural density.
- **Main claims:**
  1. Every lattice point occurs infinitely often with both neighbours mapping to zero. [proved in note, using the fiber construction of `Prime-tree-fibers.md`]
  2. The primes mapping to zero have convergent reciprocal sum, while primes mapping to nonzero nonunits have reciprocal sum `≫ log log x`. [proved in note with Chebyshev and Mertens; not checked in detail]
  3. Every 1543 consecutive integers contain a zero of `E`; every zero/nonzero pattern of length at most 1542 has positive density; densities are given by the Euler products `δ`, `ρ` and formula (4). [proved in note]
  4. Only the value zero has positive density individually; quantitative error terms `O(X (log X)^{-α})`. [proved in note; not checked in detail]
- **External inputs:** Chebyshev's estimates and Mertens' product formula (lecture notes are linked).
- **Lean:** none found.
- **Manuscript:** not in the manuscript (prime-index thread; unrelated to the manuscript's Eisenstein-integer map, despite the shared lattice).
- **Checks run:** my script `t50.py` confirms that the zero primes below 5000 are 1543, 3467, 4127; `P(243) = 1543`, `P(486) = 3467`; `E(243) = E(486) = −ω`; `E(25) = −3`; the four multiplicative orders `(1542, 1733)` and `(771, 3466)`; and that the longest run of nonzero values below 40,000 has length exactly 1542. `experiments/successor_lattice.py` (0.1 s) passes.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Density statements about an auxiliary multiplicative function; no bearing on the manuscript or Lean.

### Successor-phase.md (159 lines)
- **Kind:** mixture (proof note with an exact counting recurrence). Read in full.
- **Subject:** For odd `x`, how often the first value below the start satisfies `F(2x + 1) = 2F(x)`.
- **Main claims:**
  1. If `C^m(2x+1) = 2 C^m(x)` before either drop, the two paths coincide one step apart afterwards, and the landing identity holds iff the first `X_J ≤ 2x` is even and below `2x`. [proved in note]
  2. The natural relative density among odd `x` of `F(2x+1) = 2F(x)` exists and lies strictly between 12.522% and 12.534%; the "early alignment" classes contribute exactly 1/8. [proved in note + computational: exact residue counts to depth 46]
  3. Example of a later alignment at `x = 17407`. [computational]
  The note says this is a density over odd integers and gives nothing on primes or cycles.
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Checks run:** the first table row by hand (`11 → 10`, `23 → 20`). `experiments/successor_phase.py` (2.8 s) reproduces the depth-32 and depth-46 rows; from the depth-46 row the bounds are `0.125230` and `0.125335`, inside the stated interval.
- **Red flags:** none seen on a triage reading. The passage from finite depth to density (§2) was read, not checked in detail.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. A density computation; nothing depends on it.

### Successor-rank-loss.md (194 lines)
- **Kind:** proof note, conditional on valuation bounds from another note. Read in full.
- **Subject:** With `R(n)` the product of the prime indices of `n` and `r(n) = log R(n)/log n`, the exact asymptotic lower limit of `max(r(n), r(n+1))` and of `max(r(x), r(y))` for consecutive odd Collatz states.
- **Main claims:**
  1. `liminf max{r(n), r(n+1)} = log 3 / log(9/2) = 0.730422…`. [proved in note, conditional on the valuation bounds of `Successor-width.md`]
  2. `liminf max{r(x), r(y)} = 1 − 1/(κ_11 + κ_5) = 0.838498…` for consecutive odd Collatz states, also under `v_2(3x+1) = 2`. [same status]
  3. Exact region (1) for the simultaneous losses over a fixed number of steps. [same status; sufficiency by CRT]
  4. For any fixed window length, above a threshold depending on it, at most three states of the window have `R(z) ≤ z^{9/10}`; in any family of cycles with minima tending to infinity the fraction of such states tends to zero. [same status; ineffective]
- **External inputs:** the p-adic Subspace Theorem (Schlickewei), through `Successor-width.md`; ineffective, so no numerical threshold. The elementary Chebyshev-type bound `π(t) ≥ t/(3 log_2 t)` is derived in the note.
- **Lean:** none found (`SuccessorCapacity.lean` concerns the manuscript's successor-chain capacity, a different statement).
- **Manuscript:** not in the manuscript. (The marked-state condition `R(z) ≤ z^{9/10}` is the one used by several notes of this batch, e.g. `Rank-loss-spacing.md`.)
- **Checks run:** the two constants (`1 − 1/(1 + 2.7095) = 0.73042`, `κ_11 = 3.0412`, `κ_5 = 3.1507`, giving `0.83850`). `experiments/successor_rank_loss.py` (0.4 s) prints the constant 0.838498924969554 and two CRT examples (3,712 and 4,569 bits).
- **Red flags:** none seen on a triage reading. Unconfirmed concern carried over from `Successor-width.md`: every lower bound here depends on how the Subspace Theorem is applied there.
- **Triage class:** Conditional (p-adic Subspace Theorem, via `Successor-width.md`).
- **Priority for a full audit:** low. Prime-index thread, ineffective, not used by the manuscript; audit `Successor-width.md` first if this thread is ever needed.

### Successor-ranks.md (178 lines)
- **Kind:** proof note (probabilistic number theory) with small exact checks. Read in full.
- **Subject:** After contracting the root of a Matula tree (equivalently, passing to the prime-index product `R(n)`), how much the trees of `n`, `n + 1` and the first Collatz iterates have in common for almost all `n`.
- **Main claims:**
  1. First nontrivial `R(n) = R(n+1)` at `n = 1881`; complete list of odd `1 < x < 2000` with `R(x) = R(3x+1)` (seven rows). [computational]
  2. For any fixed `D` and finite list of affine forms, `D` divides every `R(a_i n + b_i)` for a density-one set of `n`. [proved in note; uses `P(j) ~ j log j`]
  3. For `m ≤ exp(L^δ)` with `L = log log X`: outside `o(X)` inputs, the gcd of all `R(n+i)`, `R(C^i(n))`, `0 ≤ i ≤ m`, has logarithm at least `(1 − δ − o(1)) L log L`. [proved in note by a moment bound; not checked in detail]
  The note says this gives no equality of trees and no exclusion of cycles.
- **External inputs:** the prime number theorem (for `P(j) ~ j log j`) and Mertens' estimates (lecture notes linked).
- **Lean:** none found.
- **Manuscript:** not in the manuscript (prime-index thread).
- **Checks run:** my script `t53.py` confirms `R(1881) = R(1882) = 160`, `R(345) = 54`, `R(346) = 40`, `R(259) = 48`, that 1881 is the first `n ≥ 3` with `R(n) = R(n+1)`, and the seven-row table exactly. `experiments/successor_ranks.py` passes.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Almost-all statements in the prime-index thread.

### Successor-steps.md (215 lines)
- **Kind:** mixture (proof note with explicit prime bounds and a finite sieve). Read in full.
- **Subject:** With the Matula–Liu forest polynomial `M`, the pairs `n, n+1` whose polynomial displacement `M(n+1) − M(n)` equals `D = Y + Y² − XY`, the displacement of `22 → 23`.
- **Main claims:**
  1. `Δ(n) = D` forces `n = 2P(r)`, `n + 1 = P(P(2u)P(2v))` with the polynomial identity (3). [proved in note; followed in outline]
  2. In the restricted family (`r` prime, equivalently `3 | k`), the solutions are exactly `n = 22, 166, 15766`. [proved in note: Dusart-type bounds for `v ≥ 350000`, a segmented sieve below]
  3. For all `n + 1 ≤ 2·10^9` only these three rows occur. [computational, C++]
  4. Scale law `Σ Δ(k) = Δ(n)` over `[P^j(n), P^j(n+1))`. [proved in note]
  The note says the unrestricted classification is open.
- **External inputs:** Dusart's bounds for the `m`-th prime as recorded by Axler, (1.10)–(1.11), valid for `m ≥ 688383`. I did not check them against the source.
- **Lean:** none found.
- **Manuscript:** not in the manuscript (prime-index thread).
- **Checks run:** I re-derived the tail inequality of §3 from the quoted bounds (`b − a < 0.4478`, `s − w > 0.6585`, final margin `0.01 t`) and found the arithmetic consistent. My script `t53.py` checks all `v ≤ 20000`: exactly the three hits `(1, 22, 23)`, `(3, 166, 167)`, `(56, 15766, 15767)`, and the last `v` with `B(v) < A(v)` is 316, as in the note's program output. `experiments/successor_steps.py` passes. The two C++ sieves were not run.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Conditional (Dusart's explicit bounds for the `m`-th prime, as recorded by Axler).
- **Priority for a full audit:** low. A classification inside the prime-index thread; nothing depends on it.

### Successor-width.md (184 lines)
- **Kind:** proof note, conditional on the p-adic Subspace Theorem. Read in full.
- **Subject:** How many prime factors (with multiplicity) consecutive integers, or consecutive odd Collatz states, can have at the same time, measured against `log x`; the valuation estimate (3) proved here is the tool used by `Successor-rank-loss.md` and `Rank-loss-spacing.md`.
- **Main claims:**
  1. Valuation estimate (3): `B_h ∏_i [x_i]_S ≤ x^{1+o(1)}` and `min(v_p(x_i), v_p(x_j)) = o(log x)` for a fixed finite set of primes and a fixed number of steps. [proved in note from the Subspace Theorem; ineffective; the odd-step case (l. 77–116) not checked in detail]
  2. The limit sets of `Ω(x+i)/log x` and of `(Ω(x_i)/log x, a_j/log x)` are exactly the regions (1) and (2); e.g. the limsup of the smaller width at `x, x+1` is `1/log 6`, and `1/log 35` for two odd Collatz states. [proved in note from 1, with CRT for sufficiency]
  3. First appearances: `N ≤ e^T` (neighbours), `N ≤ 6e^T` (odd steps), `log N = T + o(T)`. [upper bounds by CRT, unconditional; the asymptotic lower bound from 1]
  4. No nonzero polynomial relation holds among `M(x_0), …, M(x_h)`; in any family of cycles with minima tending to infinity the mean of `Ω(x_i)/log x_i` tends to zero. [proved in note from 1 and 2]
- **External inputs:** the p-adic Subspace Theorem (Schlickewei), in the form of Evertse's lecture notes, Theorem 1.1; ineffective. Bugeaud–Evertse–Győry on S-parts is cited for comparison.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. (The manuscript's window lemma at l. 1117–1158 uses Evertse's S-unit theorem for a different statement.)
- **Checks run:** the neighbour case of (3) was followed (it is the classical Ridout-type application in dimension two). `experiments/successor_width.py` (0.6 s) passes (5,769 small CRT cases and one large word).
- **Red flags:** none confirmed. Unconfirmed concern: in the odd-step case the vectors `(x, b)` contain powers of two that vary with the sequence, and the argument passes to subsequences and uses "no recurring relation" to exclude the finitely many subspaces; I did not verify that every degenerate subspace is handled. Three other notes of this thread inherit whatever is found there.
- **Triage class:** Conditional (p-adic Subspace Theorem, Schlickewei; ineffective).
- **Priority for a full audit:** medium. It is the single analytic input of several notes (`Successor-rank-loss.md`, `Rank-loss-spacing.md`, `Successor-balanced.md` indirectly); none of them is used by the manuscript or Lean.

### Three-product-control.md (322 lines)
- **Kind:** proof note with a finite seed table checked by script. Read in full.
- **Subject:** For prime-power factors `x_i = p_i^{a_i}` with exponents chosen independently in a dyadic block, when the factors and their product (or `x`, `y`, `x·y^{2^r}`) can all postpone their first drop past an arbitrarily late deadline, and how many exponent tuples do so.
- **Main claims:**
  1. For `k ≥ 3` factors and their full product: arbitrarily long joint delays exist iff `∏ R(d_i) mod 32 ∈ {7, 15, 27, 31}` (with all `p_i ≡ 3 mod 4`, exponents odd, `k` odd); otherwise some start drops by step five. [proved in note; constructive direction not checked in detail]
  2. When the test passes, at least `c·2^{(2.79 + 0.949(k−3))K}` exponent tuples survive together in every large block. [proved in note; counting by block permutations]
  3. For `x, y, x·y^{2^r}`: a complete table of obstructed classes (`r = 1, e = 2`; `r = 1, e = 3`; `r = 2, e = 2`), with at least `c·2^{1.80K}` surviving pairs otherwise; in particular `x, y, xy^8` always admit long joint delays. [proved in note + computational seed table]
  The note says different exponent tuples are used at increasing precisions; no single integer is claimed to stay above its start.
- **External inputs:** none. Relies on `Prime-classes.md` (five-step test, residues of odd powers) and `Paired-powers.md` (two-path rule), both in other batches.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Checks run:** `27³ ≡ 3` and `27²·7 ≡ 15 (mod 32)`; `3^37860 > 2^60000` was checked for an earlier note of this batch (`Product-mixing.md`). `python3 experiments/three_product_control.py` (0.5 s) prints "Checked all seed rows, finite obstructions, and five block counts".
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. First-drop combinatorics of special integers; nothing depends on it.

### Three-sum-barrier.md (100 lines)
- **Kind:** proof note (a sharp limitation of another note's local argument) with an exact construction. Read in full.
- **Subject:** The "three-term reset" used in `Nine-signs.md` works for phase widths `β ≤ W < W_* = 4β − 1` (geometric scale `3^{1+W_*} = 81/16`); the note shows that for every `H > 81/16` the local mechanism fails, by building six genuine integer trajectory fragments with equal three-sums at both ends and height ratio below `H`.
- **Main claims:**
  1. Below the boundary the reset persists (return-map table and divisibility bounds `2, 4, 0`). [proved in note; not checked in detail]
  2. For any `W` slightly above `W_*` a nonzero normalized difference can be started, maintained at 8 or 12, carried through an exposed minimum and closed. [proved in note; tables followed in outline only]
  3. The level pattern lifts to six distinct positive integer fragments, coprime to 3, with all stated order and height properties. [proved in note + computational]
  The note says the six rows are separate fragments, not shifts of one orbit, and that this limits the local proof only.
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. `Nine-signs.md`, whose mechanism this bounds, is in another batch.
- **Checks run:** `3^{1+W_*} = 81/16` by hand. `python3 experiments/three_sum_barrier.py` prints the ratio 5.067678 quoted in §4; `experiments/nine_bounds.py` passes.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low for this note; relevant only if `Nine-signs.md` is audited, where it marks the range in which the reset argument may be used.

### Two-sum-barrier.md (35 lines)
- **Kind:** proof note with one explicit example. Read in full.
- **Subject:** The two-row analogue of `Three-sum-barrier.md`: for phase width `W < log_3 2` a pair difference that starts and ends at zero forces matching counts at every variable position; at `W = log_3 2` (scale 6) this fails.
- **Main claims:**
  1. Backward test: `D_{t+d} = 0` forces `3 | δ_{t+d}`, hence `δ = 0` and `D_t = 0`. [proved in note; followed]
  2. Explicit failure at the boundary: four fragments starting at `49171, 60673` and `53278, 56566`. [computational]
  3. With padding, the height ratio approaches 6 from below. [proved in note; not checked in detail]
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Checks run:** my script `t56.py` replays the example: both pair sums are 109,844 at the start and 69,513 seven steps later, the minimum is 25,597, the maximum 134,864, all 32 visited values are distinct and coprime to 3. `experiments/two_sum_barrier.py` passes.
- **Red flags:** none seen on a triage reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. A supplement to the note above.

### Totient-companion-bound.md (67 lines)
- **Kind:** proof note with a sampled exact check and a Lean core. Read in full.
- **Subject:** For a primitive positive rational cycle with period `k`, `t < 3k/8` odd steps and reduced denominator `r` coprime to 6 (the "companion" of a hypothetical integer cycle), an upper bound on `k` that improves when `r` has a known divisor `d`.
- **Main claims:**
  1. `2^{k+8h} < (r+3)^{4h}·2^{8u}` with `h = 2φ(d)`, `u = ⌈rφ(d)/(9d)⌉`, for every divisor `d` of `r ≥ 5`. [proved in note; followed step by step on this reading]
  2. Hence `liminf r/k ≥ 9d/(8φ(d))` along cycles with `d | r` and `k → ∞`. [proved in note]
  3. Conditional exclusions: `r ≤ 306·10^9` if `5 | r`, `286·10^9` if `7 | r`, `357·10^9` if `35 | r`. [conditional on the external premise `53k > 1.155·10^13`]
  The note says no divisibility of `r` is guaranteed.
- **External inputs:** for claim 3 only: Hercher's Corollary 29 with Bařina's verification below `2^71` (through `Companion-period-bound.md`). Claim 1 also uses, for the application to integer cycles, "the original cycle's minimum exceeds 31, so its odd count exceeds `5k/8`" from `Companion-period-bound.md`, not re-checked here. Belaga 2003 and Kaneda 2015 are cited for the framework.
- **Lean:** `TotientBound.lean`: `divisor_rank_factor` (from `r·h ≤ 3·B·u` and `B·j ≤ h·a` conclude `(3a + r)·j ≤ 3a·(j + u)`; with `B = 6d` this is the note's rank inequality for one factor) and `divisor_period_power_bound` (from `8(h+v) < 3k` and the product bound `2^k ≤ (r+3)^h·2^{2v+2u}` conclude the displayed power inequality). I read both statements. They are ingredients: the count of residues coprime to `6d`, the product estimate with the binomial coefficient, the short case `t < h` and the cycle multiplier identity are not formalized (the module header and the note both say so).
- **Manuscript:** the same statement and proof are in the manuscript at l. 892–896 ("Divisor-sensitive refinement"), which does not name this note; that passage was audited in `manuscript-L0764-1632.md` (entry near l. 156).
- **Checks run:** the chain `a_i ≥ 6d⌊(i−1)/h⌋ + 1 ⇒ h·a_{h+j} ≥ 6dj ⇒ 3 + r/a_{h+j} ≤ 3(1 + u/j) ⇒ 2^k ≤ (r+3)^h·4^{t−h+u}` and the final rearrangement were re-derived. `python experiments/totient_period_bound.py` (0.5 s) completes.
- **Red flags:** none seen on a triage reading. Editorial: §5 contains a pasted CI log from an old run ("Verify CI before claiming kernel checking").
- **Triage class:** Lean-backed (`TotientBound.divisor_rank_factor`, `TotientBound.divisor_period_power_bound`) for the two arithmetic steps only; the theorem as stated is a paper proof, and claim 3 is Conditional (Hercher Corollary 29 with Bařina's `2^71`).
- **Priority for a full audit:** high by the brief's rule, because a manuscript passage and a Lean module rest on it. In practice the manuscript copy has already been audited and I re-derived the argument without finding a gap, so little work remains.

### Totient-order-budget.md (198 lines)
- **Kind:** proof note (several short elementary results) with a checker that needs SymPy. Read in full.
- **Subject:** For the shifted peak values `X_i = x_i + 1` of a path or cycle: a bound on the total "totient loss" from large primes, a budget for prime-power layers of small multiplicative order, a budget for layers admitting a short multiplicative relation between 2 and 3, and exact zero-return times of a repeated affine block modulo a prime power.
- **Main claims:**
  1. Two marked peaks divisible by the same prime `p` are more than `log_3 p` steps apart; the total loss `Σ log_2(p/(p−1))` over primes above `2^J` is at most `8n/(J−1)` on a cycle. [proved in note; the binning estimate re-derived]
  2. `log_2 lcm_{h ≤ L}(2^h − 1) ≤ L(L+1)/2`, so the exclusive factors of one block of peaks carry at most that much mass in layers of order at most `L`. [proved in note, relying on `Growing-peak-overlap.md` for the exclusive factors]
  3. Layers not dividing the relation lcm `M_R^*` have `|⟨2,3⟩| ≥ (R+1)²`; cost `O(bR³)`. [proved in note]
  4. Zero-return clock of a repeated block: multiples of `ord_{p^m}(P/Q)`, or of `p^m` when `p | P − Q`. [proved in note by lifting the exponent]
  The asymptotic "almost all mass" statements depend on earlier notes (`Growing-peak-overlap.md`, `Global-peak-novelty.md`), in other batches. The note says these are necessary constraints, not a drift potential.
- **External inputs:** none (the Mersenne lcm is cited to the OEIS; a Chebyshev-type prime count is proved inline).
- **Lean:** none found for these statements (`ExclusivePrimes.lean` and `PrimeCuts.lean` formalize related exclusive-prime bookkeeping for the manuscript's prime-cut section, not this note).
- **Manuscript:** not in the manuscript as stated; the manuscript's prime-cut section (l. 2863–3076) has related exclusive-prime statements.
- **Checks run:** claim 1's arithmetic (`(2n/j)·(2/2^j)·(2^{j+1}/j) = 8n/j²`) and claim 2's bound by hand. `experiments/totient_order_budget.py` could not be run: it imports SymPy, which is not installed here and is outside the stdlib-only rule of this triage.
- **Red flags:** none mathematical. Editorial: l. 173–179 are a pasted CI and tooling log.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low. Elementary bookkeeping; the conclusions that matter depend on other unaudited notes.

### Trace-injectivity.md (121 lines)
- **Kind:** proof note with exhaustive small-range checks. Read in full.
- **Subject:** For starts `x ≤ H` observed through the complete trace `(x, T(x), …, T^ℓ(x)) mod m` with `ℓ = ⌈log_2 H⌉` and `m` coprime to 6: how large `m` must be for the trace to determine the start.
- **Main claims:**
  1. Two starts with the same trace first differ in parity at a "blind" position (`m | 2x_t + 1`) with `m·2^t ≤ H − 1`; a trace with `b` blind positions has at most `2^b` starts; the number of starts in nonsingleton fibers is below `(J + 3)H/m`. [proved in note; the local statement is in Lean, see below]
  2. Without mergers, traces are injective for `m ≫ H^{1/(1+p²)}` (`p = log_3 2`, exponent 0.7153); a pair with a single parity mismatch needs `m = O(H^{1/(1+p)})` (exponent 0.6132). [proved in note; not checked in detail]
  3. Bounded-trajectory versions (`m^{3−p} < 4W^{2−p}`, `m² ≤ ℓW(2U+1)/(2L+1)`, sufficient threshold `m ≫ √(H log H)`). [proved in note; uses the floor-sensitive bound of `ShellCrossing.lean`]
  4. The one-mismatch exponent is attained: explicit family with `m ≍ H^{1/(1+p)}`. [proved in note + computational]
- **External inputs:** none.
- **Lean:** `TraceRecovery.lean`: `first_conflict` (two distinct starts in `(0, m·2^d]` with the same trace through `d` have a first parity conflict at some `k < d`, with `x − y = m·2^k·t`, `t` odd, and `m` dividing the gap `Z` at both states) and `fiber_card` (the set of starts with a given trace has at most `2^{#blind}` elements). I read both statements; they are the first half of claim 1 in the note's own form, under the height hypothesis `x ≤ m·2^d`. The counting bound `(J+3)H/m`, the exponents of claims 2–3 and the sharpness family are not in Lean. `ShellCrossing.gap_carry`/`common_gap` is the ingredient cited in §3.
- **Manuscript:** the sharpness construction of §5 is reproduced in the proof of `thm:sharp_trace` (l. 4567–4673, same witness `559, 427` modulo 11), which cites the later note `Sharp-trace-exponent.md` for the matching upper bound; the manuscript's verification paragraph (l. 4899–4903) says `TraceRecovery` verifies finite recovery and that the sharp exponent is a paper proof. `notes-cited-3.md` lists this note as an unaudited dependency.
- **Checks run:** my script `t60.py` confirms that 127 and 27 have the same eight-state trace modulo 25 with parity mismatches at positions 2 and 7 and different outputs, that 559 and 427 agree modulo 11 through ten steps with mismatches at positions 2 and 10, the merger family `x = (m−1)/2`, `y = (3m−1)/2`, and the two exponents. `experiments/trace_injectivity.py` (1.1 s) reproduces the counts of §6 (556 cases, 501,632 rows, 7,595 nonsingleton rows, pair counts 2,912 / 631 / 1,862, 406 certified recoveries).
- **Red flags:** none seen on a triage reading. (For the pair 127, 27 the note says the only parity mismatch is at position two. My replay agrees for the seven decisions inside the window; the two final observed states also differ in parity, which is outside the window and does not contradict the note.)
- **Triage class:** Lean-backed (`TraceRecovery.first_conflict`, `TraceRecovery.fiber_card`) for the blind-position fiber bound; the exponent bounds are a paper proof, not audited, and for the uniform upper bound the note is superseded by `Sharp-trace-exponent.md`.
- **Priority for a full audit:** high. A manuscript theorem and a Lean module both rest on this material, and an earlier audit lists it as an unaudited dependency.
