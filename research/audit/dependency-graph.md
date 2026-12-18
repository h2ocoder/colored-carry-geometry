# Dependency graph of the manuscript environments

Generated on 18 December 2026 from the *Dependencies* fields of the four manuscript audits
(`manuscript-L*.md` in this directory) and the status column of [`../INVENTORY.md`](../INVENTORY.md) §5.
The dependencies are those an auditor recorded after reading each proof; they were extracted
mechanically (labels of the form `thm:…`, `lem:…`, `cor:…`, `eq:…` and the names of external
theorems), so an unlabeled dependency described only in words appears in the last column but not
in the parsed columns. This file records structure; it proves nothing.

Reading the table. *Uses*: labeled manuscript results the proof uses directly. *External (direct)*:
external theorems named in the proof. *External (through dependencies)*: external theorems reached
through the chain of labeled dependencies; a result with a non-empty entry here cannot become an
unconditional Lean theorem by formalizing only the manuscript's own arguments.

## 1. All 89 environments (92 rows)

| # | Environment | Status | Uses | External (direct) | External (through dependencies) | Auditor's dependency note |
|---|---|---|---|---|---|---|
| 1 | lem:cert — Affine realization (lines 55–64) | **Verified** | `eq:pair` | — | — | eq:pair; `3` is a unit mod `2`. |
| 2 | thm:triangle — Carry triangle and exact face classification (lines 71–90) | **Verified** | `lem:cert` | — | — | lem:cert; positivity of the weights; 2-adic valuations of the weights are strictly increasing. |
| 3 | cor:count — Exact edge count (lines 92–105) | **Verified** | `thm:triangle` | — | — | thm:triangle (distinctness, face classification). |
| 4 | cor:projection — Projection of a two-color cycle (lines 112–118) | Verified | `eq:pair`, `eq:point` | — | — | eq:pair, eq:point, rotation equivariance. |
| 5 | thm:pol — Cubic polarity and invariant axes (lines 126–134) | Verified | `eq:pair` | — | — | eq:pair. |
| 6 | thm:lifts — Finite split lifts (lines 179–188) | **Verified** | `cor:projection`, `lem:cert` | — | — | lem:cert (residue form), cor:projection, 2-adic valuations of the weights. |
| 7 | thm:periodlock — Period locking (lines 197–202) | **Verified** | `eq:pair` | — | — | eq:pair. |
| 8 | thm:order — Rational block returns (lines 211–235) | **Verified** | `lem:cert`, `thm:periodlock` | — | — | block affine identity (lem:cert over `E_2`), the integer-gap argument of thm:periodlock. |
| 9 | thm:fiberdim — Binary fiber dimension (lines 274–283) | **Verified** | — | — | — | the coding of lines 193–195; mass distribution principle (standard). |
| 10 | thm:subcritical — Subcritical fibers have only eventually periodic rational states (lines 285–297) | **Verified** | — | — | — | affine expansion; finiteness of bounded subsets of `q^{-1}E`. |
| 11 | thm:growthdistortion — Actual growth on distinct rational lattice trajectories (lines 307–324) | **Verified** | `thm:fiberdim` | — | — | thm:fiberdim only through the liminf identity. |
| 12 | cor:criticalscarcity — Scarcity of low-surplus scalar prefixes (lines 326–340) | **Verified** | — | — | — | product formula `x_i = x_0 M_i Π(1+1/(3x_j))`; Bernoulli's inequality. |
| 13 | thm:sparse — Counting by shifted endpoints (lines 351–384) | **Verified** | — | — | — | affine bound `2^k\|T_q^k x\| + q ≤ 3^s(\|x\| + 2^k q)`. |
| 14 | cor:uniform — Uniform scalar distortion (lines 386–412) | **Verified** | `eq:tail`, `thm:sparse` | — | — | thm:sparse eq:tail. |
| 15 | unlabeled corollary near line 667 — Summability at the entropy exponent (lines 667–687) | Paper-only | `cor:uniform`, `eq:bridge` | — | — | eq:bridge; cor:uniform; cycle product identity. |
| 16 | thm:product — Complementary rational product descent (lines 768–777) | **Verified** | — | — | — | scalar parity bijection/injectivity (classical; used for "periodic word ⇒ periodic state" and to transfer a repeat to the complement); finiteness of a fixed-denominator lattice in a bounded interval. No external theorem. |
| 17 | thm:s4 — Global rationality-preserving label permutations (lines 780–786) | **Verified** | `thm:product` | — | — | injectivity/surjectivity of Q (earlier sections, outside this range); Weyl symmetry; thm:product; invariance of the line b=−1−a. |
| 18 | thm:precision — Simultaneous height bound (lines 788–832) | **Verified** | — | — | — | parity coding (difference multiplied by 3/2 along agreeing steps); no external input. |
| 19 | thm:pairinteger — Integral complementary pairs and finite-prefix obstruction (lines 844–857) | Verified | — | — | — | none external. |
| 20 | thm:ranked — N ≥ 165 nodes; dimer b ≥ 706 (lines 1061–1115) | Conditional | — | Rhin; Simons–de Weger; Hercher; Bařina (verified convergence range) | — | **External:** (i) Barina (`barina`): every positive integer below 2^71 converges — used as "every state of a nontrivial cycle is ≥ X = 2^71"; (ii) Simons–de Weger Lemma 12 (`sdw`, Rhin's linear-form bound): Λ = k·log2 − s·log3 > exp(−13.3(0.46057+log s)) — use… |
| 21 | lem:window — Window lemma (Evertse) (lines 1117–1147) | Conditional | — | Evertse 1984, Theorem 2 | — | **External:** Evertse, "On sums of S-units and linear recurrences" (1984) Theorem 2, (13)–(14) (`evertse`), over ℚ with S = {∞,2,3}, distinguished set {2}, dimension ≤ 2d+1: a lower bound c_{d,η}H^{−η} for (∏rough(X_i))·\|ΣX_i\|₂/max\|X_i\|₂ when no subsum vanishe… |
| 22 | unlabeled theorem near line 1149 — N/log s → ∞ (lines 1149–1158) | Conditional | `eq:nodegap`, `lem:window` | Evertse 1984, Theorem 2; Rhin; Simons–de Weger | — | lem:window (Evertse); eq:nodegap, which uses Λ > (2s)^{−14} (**External:** SdW Lemma 12/Rhin); N ≤ k < 2s. |
| 23 | unlabeled corollary near line 1160 — Node count on nonrepeating trajectories (lines 1160–1168) | Conditional | `lem:window` | Evertse 1984, Theorem 2 | — | lem:window (Evertse); "uniform distortion" (earlier section, outside this range) for existence of subsequences. |
| 24 | unlabeled theorem near line 1344 — Exact averaged identity (lines 1337–1359) | Partial | `lem:cert` | — | — | Lemma `lem:cert` + CRT for the interpretation as an average over lifts (outside this range); order of 2 mod 3^m. |
| 25 | thm:common — Common target sets (lines 1383–1429) | Partial | `eq:bridge` | — | — | parity coding (one representative per word in [1,2^i]); the constant-boundary ballot estimate "in the proof of eq:bridge" (earlier section, outside this range); optional stopping / Wald identities for Bernoulli(ρ) walks. |
| 26 | cor:peak — Peak of a segment of distinct states (lines 1431–1441) | Paper-only | `thm:common` | — | — | the proof machinery of thm:common (ordinary-clock estimate on U_{J−D}); random-walk exit estimate. |
| 27 | lem:heightcontract — Contraction of the height operator (lines 1448–1467) | Partial | — | — | — | Haar measure change of variables on ℤ₃. |
| 28 | thm:alltargets — Union over all times (lines 1475–1495) | Paper-only | `lem:heightcontract`, `thm:common` | — | — | thm:common (for late visits); lem:heightcontract at p=3/2 and p=1; parity coding. |
| 29 | thm:paired — Power saving for common images (statement lines 1505–1512; proof lines 1575–1612) | Conditional | `lem:pairedmass`, `lem:pairedsep` | Evertse 1984, Theorem 2 | — | lem:pairedsep (**External:** Evertse 1984 Thm 2), lem:pairedmass, Hoeffding's inequality, entropy bound for Hamming balls, parity coding; numerical inequalities .630<p<.631, α>.94, .75<λ<.8, −log₂γ>.05, ¾H₂(4/75)<.23 (script `paired_windows.py`). |
| 30 | lem:onerank — One window cannot give a power saving (lines 1521–1526) | Paper-only | — | — | — | cycle lemma; Stirling. |
| 31 | lem:pairedmass — Paired mass identity (lines 1528–1543) | **Verified** | — | — | — | parity coding (adding 2^j·odd keeps j bits and flips the next). |
| 32 | lem:pairedsep — Separation at the join (lines 1545–1571) | Conditional | — | Evertse 1984, Theorem 2 | — | **External:** Evertse 1984 Theorem 2, (13)–(14) (`evertse`) over ℚ, n=1 (two-term sums A+B), S = {∞,2,3}, distinguished set {∞}, ε = 1/20: c·M^{−1/20} ≤ rough(A)·rough(B)·\|A+B\|/M. Internal: carry formula; incoming divisibility. |
| 33 | unlabeled corollary near line 1614 — Orbit visits and periodic points (lines 1614–1619) | Conditional | `cor:uniform`, `thm:paired` | — | Evertse 1984, Theorem 2 | thm:paired; Corollary `cor:uniform` and the Section 7 sums (outside this range). |
| 34 | thm:threeprefix — two counts and three prefixes determine the last state (lines 1638–1674) | Conditional | — | Evertse 1984, Theorem 2; p-adic Subspace Theorem | — | normalized carry bound (next entry); elementary bound `\|v\|/3^s≤\|u\|/2^l+Q`; EXTERNAL: Schlickewei's p-adic Subspace Theorem as stated in Evertse, Compositio Math. 53 (1984), Theorem 4, (17), p. 231, over `ℚ` with `S={∞,2,3}`. |
| 35 | lem:threeincoming — one prefix suffices with a shared incoming word (lines 1676–1683) | Conditional | `thm:threeprefix` | p-adic Subspace Theorem | Evertse 1984, Theorem 2 | thm:threeprefix's method; incoming divisibility `3^ℓ\|D_0`; Subspace Theorem. |
| 36 | thm:threetargets — improved exponents for late images (lines 1686–1744) | Conditional | `lem:pairedmass`, `lem:threeincoming`, `thm:threeprefix` | p-adic Subspace Theorem | Evertse 1984, Theorem 2 | thm:threeprefix, lem:threeincoming (hence Subspace Theorem); from Section `sec:paired` (outside this range, taken as given): Bernoulli/full-word counts with bounded multiplicity, lem:pairedmass, the visit-index shift and nested return images; Hoeffding's inequ… |
| 37 | thm:lag — long parity agreements in a fixed height range (lines 1750–1775) | Conditional | — | Evertse 1984, Theorem 2; p-adic Subspace Theorem | — | normalized carry bound; elementary block bound; Subspace Theorem (Evertse Theorem 4, (17)). |
| 38 | thm:mismatch — bounded-mismatch height inequality (lines 1812–1849) | Conditional | `eq:scaledcarry` | Evertse 1984, Theorem 2; p-adic Subspace Theorem | — | eq:scaledcarry; shared carry on common blocks; EXTERNAL: Schlickewei's p-adic Subspace Theorem in the form Evertse, Compositio Math. 53 (1984), Theorem 4, (17), with `S={∞,2,3}`. |
| 39 | cor:nofloor — mismatch density under a height cap (lines 1858–1863) | Conditional | `eq:shortlag` | — | Evertse 1984, Theorem 2; p-adic Subspace Theorem | eq:shortlag. |
| 40 | cor:adaptivelag — mismatches against the reciprocal height sum (lines 1865–1879) | Conditional | `eq:shortlag` | — | Evertse 1984, Theorem 2; p-adic Subspace Theorem | eq:shortlag. |
| 41 | cor:rotations — rotation distance of primitive cycles (lines 1889–1898) | Conditional | `thm:mismatch` | p-adic Subspace Theorem; Baker–Wüstholz / Matveev (linear forms in logarithms) | Evertse 1984, Theorem 2 | uniform form (a) above (hence thm:mismatch, hence Subspace Theorem); EXTERNAL: Baker–Wüstholz (1993) lower bound for the nonzero linear form `n log 2 − s log 3` (any bound `≥ n^{-C}` suffices). |
| 42 | thm:drift — mean agreement under slowly changing heights (lines 1906–1943) | Conditional | `thm:lag` | Evertse 1984, Theorem 2; p-adic Subspace Theorem | — | thm:lag (successive-difference forms); positive normalized carry bound `QC/2^a ≤ Q·a·z_end/(3·min z)`; EXTERNAL: Subspace Theorem (Evertse 1984, Theorem 4). |
| 43 | unlabeled thm near line 1971 — Paired-window carry content (lines 1971–2005) | **Verified** | — | — | — | exact clocks; shift range `(1/3,1]`; `gcd(c,6)=1`. |
| 44 | unlabeled thm near line 2161 — Finiteness for repeated compressed windows (lines 2161–2204) | Conditional | — | Evertse's S-unit theorem; ineffective (unlabeled dependency; from INVENTORY §5) | — | S-unit lower bound (previous entry); periodic-shadow divisibility `D_U^t \| qx+m`; carry content theorem. |
| 45 | unlabeled thm near line 2249 — No three consecutive distinct paired copies (lines 2249–2264) | **Verified** | — | — | — | carry content theorem (common scale `λ≠1`); GP-freeness. |
| 46 | unlabeled thm near line 2342 — Effective expanded-complexity bound (lines 2342–2394) | Conditional | — | Baker–Wüstholz / Matveev (linear forms in logarithms) | — | previous entry (Matveev); contraction outputs ≥ `5·3^v`; carry content theorem. |
| 47 | unlabeled thm near line 2459 — Effective compressed recurrence bound (lines 2459–2497) | Conditional | — | Baker–Wüstholz / Matveev (linear forms in logarithms) | — | compressed approximations; rotated-window distortion bound; Matveev's theorem. |
| 48 | thm:overlapcode — finite code for distinct visits (lines 2521–2534) | **Verified** | — | — | — | parity coding (distinct states in `[1,2^J]` have distinct `J`-bit words); AM–GM. |
| 49 | thm:localperiod — local approximate periods (lines 2539–2590) | Conditional | `thm:threeprefix` | Evertse 1984, Theorem 2; p-adic Subspace Theorem | — | parity coding; normalized carry bound; elementary carry bound `C<2^L(3/2)^s`; successive-difference forms as in thm:threeprefix; EXTERNAL: Subspace Theorem (Evertse 1984, Theorem 4, (17)). |
| 50 | cor:absolutelag — linearly many mismatches and agreements at logarithmic lags (lines 2592–2602) | Conditional | `thm:localperiod` | — | Evertse 1984, Theorem 2; p-adic Subspace Theorem | thm:localperiod. |
| 51 | thm:flipobstruction — words defeating the optimized gain (lines 2640–2650) | Paper-only | `eq:shearaffinity`, `lem:onerank` | — | — | cycle-lemma count as in lem:onerank (outside this range); eq:shearaffinity; parity-cylinder bijection. |
| 52 | unlabeled thm near line 2686 — Arithmetic grammar-height bound (lines 2677–2720) | **Verified** | — | — | — | periodic-shadow bound (c); growth bound `log2(x_P+1)≤h+P·log2(3/2)`. |
| 53 | unlabeled thm near line 2805 — Upper fiber exponent and grammar complexity (lines 2805–2834) | **Verified** | — | — | — | copy budget (b); scalar growth distortion `log2 x_i=log2 x_0+s_i log2 3−i+O(log(i+1))`. |
| 54 | thm:blindtrace — compatible words for a residue trace (2870–2875) | **Verified** | — | — | — | parity coding (word ↔ class mod `2^n`); CRT. |
| 55 | thm:primepoisson — Poisson law for blind visits, with eq:resolvent (2885–2913) | Paper-only | `eq:gapcarry` | — | — | `eq:gapcarry`; parity coding; method of moments (textbook). |
| 56 | thm:primesupport — few positions are supported on a small prime set (2946–2959) | Partial | `eq:gapcarry`, `eq:reuse` | — | — | `eq:gapcarry`; unweighted `eq:reuse`; elementary `π(B) ≪ B/log B`. |
| 57 | thm:exclusive — an exclusive prime at every position of most windows (2965–2990) | Partial | `eq:gapcarry` | — | — | `eq:gapcarry`; Rankin's trick; elementary prime bounds. |
| 58 | cor:primerank — multiplicative rank grows (2998–3004) | Paper-only | `thm:primesupport` | — | — | proof of `thm:primesupport` with `ε = 1/2`. |
| 59 | thm:dominantprime — dominant primes give full rank (3006–3018) | **Verified** | `eq:gapcarry` | — | — | `eq:gapcarry` for the sufficient condition. |
| 60 | thm:primelifts — every word has a lift with exclusive primes (3022–3036) | Paper-only | `thm:exclusive` | — | — | parity coding; prime list of `thm:exclusive` with `L = n+1`; Rankin's trick. |
| 61 | thm:denseprimelifts — sharper precision for dense words (3042–3076) | Paper-only | `eq:gapcarry`, `thm:primelifts` | — | — | `thm:primelifts` setup; `eq:gapcarry`; Mertens' estimate (textbook). |
| 62 | thm:cancelpack — packing of large cancellations (3094–3112) | **Verified** | — | — | — | rotation invariance; concatenation formula; "length, count, carry determine the word". |
| 63 | cor:typicalmismatch — typical reduced denominators of subwords (3114–3124) | Paper-only | `thm:cancelpack` | — | — | `thm:cancelpack`; irrationality of `log_3 2` at `p = log_3 2`. |
| 64 | thm:carrymix — equidistribution of the carry at a fixed count, eq:pointmix (3130–3179) | Partial | — | — | — | concatenation formula; Hölder; Fourier inversion. |
| 65 | thm:gcdlaw — joint cancellation law (3183–3211) | Paper-only | `eq:rankinwindows`, `thm:carrymix` | — | — | `thm:carrymix`; Möbius inversion; `eq:rankinwindows`; suffix uniqueness. |
| 66 | thm:barriercuts — conditioning on a prefix profile (3227–3266) | Paper-only | `thm:carrymix`, `thm:gcdlaw` | — | — | `thm:carrymix`, `thm:gcdlaw`; Stirling atom bound; Chernoff. |
| 67 | cor:minbarrier — the minimum-cycle prefix test does not bias residues (3268–3279) | Conditional | `thm:barriercuts` | Baker–Wüstholz / Matveev (linear forms in logarithms) | — | `thm:barriercuts`; cycle lemma; Baker–Wüstholz for the `D < 0` clause. |
| 68 | unlabeled thm near line 3307 — residence in a factor-three shell, first bound (3307–3331) | **Verified** | — | — | — | preceding balance argument. |
| 69 | unlabeled thm near line 3307 — residence, second bound (3314–3345) | Conditional | — | Baker–Wüstholz / Matveev (linear forms in logarithms) | — | Matveev's lower bound for two logarithms. |
| 70 | unlabeled thm near line 3395 — packing shell windows with few high endpoints (3388–3435) | Paper-only | — | — | — | parity coding. |
| 71 | unlabeled thm near line 3501 — two-sided shell packing (3477–3516) | Paper-only | — | — | — | one-sided packing proof with `B_e = (1 + 2^e/(3L))^m`. |
| 72 | unlabeled thm near line 3525 — disjoint adaptive height dispersion (3518–3556) | Paper-only | — | — | — | two-sided packing; central bands `5L/4 ≤ x < 5L/2`. |
| 73 | unlabeled cor near line 3558 — logarithmic-lag displacement (3558–3593) | Paper-only | — | — | — | preceding theorem; entropy bound. |
| 74 | unlabeled thm near line 3732 — near-mechanical denominator bound (3713–3768) | Partial | — | — | — | rotation identity; carries distinct with parity `w_i`; all `H_i ∈ (0, s·2^n·3^{b−1}]`. |
| 75 | unlabeled thm near line 3824 — anchored denominator and displacement bound, finite part (3804–3862) | Paper-only | — | — | — | rotation identity; anchors have `0 < H_i ≤ s·2^n`. |
| 76 | unlabeled thm near line 3824 — anchored bound, asymptotic part (3837–3875) | Conditional | — | Baker–Wüstholz / Matveev (linear forms in logarithms) | — | finite part; Baker–Wüstholz; `s ≥ n/2`. |
| 77 | thm:mixedvisits — return images below the entropy exponent (4036–4043; proof 4181–4189) | Conditional | `lem:mixedseparation`, `thm:mixedseeds`, `thm:threetargets` | Evertse 1984, Theorem 2 | p-adic Subspace Theorem | `thm:mixedseeds` (`M = 1`); auxiliary halving iteration from the proof of `thm:threetargets` (1736–1743); definitions of `R_H`, `D_H` (Sections `sec:visitpacking`, `sec:paired`); Evertse Thm 2 through `lem:mixedseparation`. |
| 78 | thm:mixedseeds — restricted seeds with prescribed residues (4050–4058; proof 4157–4179) | Conditional | `lem:mixedmass` | — | Evertse 1984, Theorem 2 | `lem:mixedmass`; Fejér kernel; Bernoulli word weights. |
| 79 | lem:mixedseparation — digits determine the frequency pair (4087–4107) | Conditional | — | Evertse 1984, Theorem 2 | — | Evertse 1984, Theorem 2 (13)–(14) over `Q` with places `∞, 2, 3`, exponent `10^{-6}`. |
| 80 | lem:mixedmass — total character mass at a fixed count (4127–4153) | Conditional | `eq:mixedmart`, `lem:mixedseparation` | — | Evertse 1984, Theorem 2 | `eq:mixedmart`; `lem:mixedseparation`; Hölder; `C(uv) = 3^{s(v)}C(u) + 2^{\|u\|}C(v)`. |
| 81 | cor:mixedlate — the abstract's bound `O(H^{α−0.000055})` (4193–4213) | Conditional | `thm:mixedseeds`, `thm:threetargets` | — | Evertse 1984, Theorem 2; p-adic Subspace Theorem | high-path case of `thm:mixedseeds` (`η = 10^{-6}`, `M = 1`); the auxiliary iteration from `thm:threetargets`; `\|D_H(t)\| ≤ (t+1)\|R_H(t)\|`. |
| 82 | cor:mixedpair — residue-pair restrictions at one lag (4215–4238) | Conditional | `cor:mixedlate`, `thm:mixedseeds` | — | Evertse 1984, Theorem 2; p-adic Subspace Theorem | `thm:mixedseeds` with `η = 10^{-6} + 0.7u`; `cor:mixedlate`. |
| 83 | thm:mixedlimit — joint limit for start and endpoint (4244–4270) | Conditional | `cor:minbarrier`, `eq:mixedmart`, `lem:mixedseparation` | Evertse 1984, Theorem 2; Baker–Wüstholz / Matveev (linear forms in logarithms) | — | `lem:mixedseparation` (Evertse with a smaller exponent); `eq:mixedmart`; `cor:minbarrier`'s proof (Baker–Wüstholz) for the last sentence. |
| 84 | unlabeled thm near line 4285 — edit and cut capacity (4285–4300) | Partial | — | — | — | parity coding; entropy bound `log_2 P_l(⌊pl⌋)/l ≤ f(p) + o(1)`. |
| 85 | unlabeled cor near line 4312 — relative extremal minimum under edits (4312–4326) | Conditional | — | Lagarias, Lemma 2.2 | — | `F/D ≥ 1/[6(e^τ − 1)]`; `e^τ − 1 ≤ O/(3s)`; `4O ≤ 3R`; edit capacity with `p = 1/1024`; Lagarias 2009 Lemma 2.2(i). |
| 86 | thm:shelljoint — quantitative joint law of phase and residue (4347–4462) | Conditional | — | Lagarias, Lemma 2.2 | — | Lagarias 2009 Lemma 2.2 (`q' ≤ 1200·q^{13.3}`); dyadic martingale differences. |
| 87 | cor:mixedatoms — atoms modulo `2^a3^b` (4464–4495) | Conditional | `thm:shelljoint` | — | Lagarias, Lemma 2.2 | `thm:shelljoint`; rotation code has no `00`. |
| 88 | thm:sharp_trace — upper bounds (4569–4650) | Conditional | — | Evertse 1984, Theorem 2; p-adic Subspace Theorem | — | Subspace Theorem in the form of Evertse 1984, Theorem 4; gap carry bounds. |
| 89 | thm:sharp_trace — lower-bound construction (4652–4665) | Paper-only | — | — | — | none. |
| 90 | thm:neighbors — two adjacent windows with equal marginals (4708–4747) | Paper-only | — | — | — | determinant formula; pencil theory for `2 × 5 × 5` tensors. |
| 91 | thm:two_branch — few branching residues on short closed walks (4755–4825) | Partial | — | — | — | `C_{PQ} = 3^{s_Q}C_P + 2^{\|P\|}C_Q`; `0 ≤ C_P ≤ 2^{\|P\|−s_P}(3^{s_P} − 2^{s_P})`; parity of `C_P` is the first bit. |
| 92 | thm:interlace — labelled counts determine the word up to rotation (4837–4890) | Paper-only | `thm:two_branch` | — | — | `thm:two_branch`; the three-word carry formula; the integer certificate `experiments/interlace.py`. |

Of the 92 rows, 35 depend on at least one external theorem directly or through
labeled dependencies, and 57 do not (by this extraction).

## 2. Most-used results

Labeled results used by at least two audited claims (all 271 claims, not only environments).

| Result | Used by (count) | Dependents |
|---|---|---|
| `eq:gapcarry` | 7 | eq:reuse; thm:denseprimelifts; thm:dominantprime; thm:exclusive; thm:primepoisson; thm:primesupport; unlabeled claim near line 2992 |
| `cor:uniform` | 5 | unlabeled claim near line 708; unlabeled claim near line 736; unlabeled claims near line 688; unlabeled corollary near line 1614; unlabeled corollary near line 667 |
| `eq:pair` | 5 | cor:projection; lem:cert; tab:counts; thm:periodlock; thm:pol |
| `lem:cert` | 5 | eq:local; thm:lifts; thm:order; thm:triangle; unlabeled theorem near line 1344 |
| `thm:ranked` | 5 | unlabeled claim near line 1175; unlabeled claim near line 1194; unlabeled claim near line 1216; unlabeled claim near line 1247; unlabeled summary near line 4909 |
| `thm:triangle` | 4 | cor:count; eq:local; unlabeled example near line 137; unlabeled example near line 139 and fig:triangle |
| `eq:bridge` | 3 | thm:common; unlabeled claims near line 688; unlabeled corollary near line 667 |
| `eq:shearaffinity` | 3 | thm:flipobstruction; unlabeled claim near lines 2616–2620; unlabeled claims near line 2614 |
| `eq:shortlag` | 3 | cor:adaptivelag; cor:nofloor; unlabeled claims near lines 1881–1887 |
| `lem:heightcontract` | 3 | thm:alltargets; unlabeled claim near line 1469; unlabeled claim near line 1499 |
| `lem:mixedseparation` | 3 | lem:mixedmass; thm:mixedlimit; thm:mixedvisits |
| `lem:window` | 3 | unlabeled claim near line 1170; unlabeled corollary near line 1160; unlabeled theorem near line 1149 |
| `thm:alltargets` | 3 | unlabeled claim near line 1497; unlabeled claim near line 1623; unlabeled remarks near line 1621 |
| `thm:blindtrace` | 3 | unlabeled claims near line 2879; unlabeled claims near line 4500; unlabeled example near line 2877 |
| `thm:common` | 3 | cor:peak; thm:alltargets; unlabeled claim near line 1623 |
| `thm:mixedseeds` | 3 | cor:mixedlate; cor:mixedpair; thm:mixedvisits |
| `thm:paired` | 3 | unlabeled claim near line 1623; unlabeled corollary near line 1614; unlabeled remarks near line 1621 |
| `thm:threeprefix` | 3 | lem:threeincoming; thm:localperiod; thm:threetargets |
| `cor:absolutelag` | 2 | unlabeled claims near line 2614; unlabeled inequality near line 2932 |
| `cor:count` | 2 | unlabeled example near line 139 and fig:triangle; unlabeled running text near line 106 |
| `cor:projection` | 2 | thm:lifts; unlabeled example near line 137 |
| `eq:complementdenom` | 2 | unlabeled claim near line 869; unlabeled summary near line 4909 |
| `eq:congruence` | 2 | tab:counts; unlabeled running text near line 106 |
| `eq:mixedmart` | 2 | lem:mixedmass; thm:mixedlimit |
| `eq:point` | 2 | cor:projection; unlabeled example near line 207 |
| `lem:pairedmass` | 2 | thm:paired; thm:threetargets |
| `thm:carrymix` | 2 | thm:barriercuts; thm:gcdlaw |
| `thm:gcdlaw` | 2 | thm:barriercuts; unlabeled claims near line 3213 |
| `thm:lag` | 2 | thm:drift; unlabeled claim near line 1777 |
| `thm:mismatch` | 2 | cor:rotations; eq:shortlag |
| `thm:pairinteger` | 2 | eq:complementdenom; unlabeled claim near line 945 |
| `thm:periodlock` | 2 | thm:order; unlabeled claim near line 203 (first sentence) |
| `thm:product` | 2 | thm:s4; unlabeled claim near line 778 |
| `thm:sparse` | 2 | cor:uniform; eq:entropycount |
| `thm:threetargets` | 2 | cor:mixedlate; thm:mixedvisits |

## 3. External inputs and the claims that name them directly

- **Evertse 1984, Theorem 2** — 17 claims: lem:window; unlabeled theorem near line 1149; unlabeled corollary near line 1160; unlabeled claim near line 1170; unlabeled claim near line 1277; thm:paired; lem:pairedsep; thm:threeprefix; thm:lag; thm:mismatch; thm:drift; unlabeled claims near lines 2121–2159; thm:localperiod; thm:mixedvisits; lem:mixedseparation; thm:mixedlimit; thm:sharp_trace.
- **p-adic Subspace Theorem** — 10 claims: unlabeled claim near line 1277; thm:threeprefix; lem:threeincoming; thm:threetargets; thm:lag; thm:mismatch; cor:rotations; thm:drift; thm:localperiod; thm:sharp_trace.
- **Baker–Wüstholz / Matveev (linear forms in logarithms)** — 9 claims: cor:rotations; unlabeled claims near lines 2297–2340; unlabeled thm near line 2342; unlabeled thm near line 2459; cor:minbarrier; unlabeled thm near line 3307; unlabeled consequences near line 3770; unlabeled thm near line 3824; thm:mixedlimit.
- **Rhin; Simons–de Weger** — 15 claims: unlabeled claim near line 981; unlabeled claim near line 1006; unlabeled claim near line 1020; unlabeled claim near line 1036; unlabeled claim near line 1038; unlabeled claim near line 1040; thm:ranked; unlabeled theorem near line 1149; unlabeled claim near line 1175; unlabeled claim near line 1194; unlabeled claim near line 1216; unlabeled claim near line 1247; unlabeled claims near lines 2069–2084; unlabeled claim near line 3347; unlabeled claim near line 3453.
- **Hercher; Bařina (verified convergence range)** — 9 claims: unlabeled bound near line 473; unlabeled claim near line 888; thm:ranked; unlabeled claim near line 1175; unlabeled claim near line 1194; unlabeled claim near line 1216; unlabeled claim near line 1247; unlabeled claim near line 3347; unlabeled claim near line 3453.
- **Lagarias, Lemma 2.2** — 6 claims: unlabeled claim near line 1247; unlabeled claims near lines 2069–2084; unlabeled claim near line 3944; unlabeled claim near line 3970; unlabeled cor near line 4312; thm:shelljoint.
- **[arithtensor] preprint** — 2 claims: unlabeled bound near line 4524; unlabeled formula near line 4549.

## 4. Claims that rest on a computation

26 of the 271 audited claims name a script or an enumeration among their dependencies:

unlabeled example near line 139 and fig:triangle; tab:counts; unlabeled claim near line 189; unlabeled paragraph near line 259; unlabeled bound near line 420; unlabeled bound near line 473; unlabeled claims near line 525; unlabeled claim near line 543; unlabeled claim near line 568; unlabeled claim near line 749; unlabeled claim near line 869; unlabeled claim near line 909; unlabeled claim near line 1006; thm:ranked; unlabeled claim near line 1291; unlabeled claim near line 1330; thm:paired; unlabeled computation near lines 1794–1799; unlabeled computation near lines 2018–2022; unlabeled claims near lines 2093–2103; unlabeled claims near lines 2105–2119; unlabeled computation near lines 2652–2653; unlabeled computation near lines 2747–2750; unlabeled computation near lines 2854–2861; unlabeled finite test near line 4272; thm:interlace.
