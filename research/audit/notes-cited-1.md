# Audit of research notes cited by manuscript lines 471–1214 (batch 1, 19 notes)

Independent audit, 18 December 2026. Nothing audited here proves the Collatz conjecture, excludes all nontrivial cycles, or excludes divergent trajectories; every note in this batch says so itself, and nothing below should be read otherwise.

## Summary

1. **Coverage.** All 19 notes of the batch were read in full and audited, together with the manuscript passages that cite them (lines 471, 528, 546, 561, 583, 913, 921, 925, 931, 940, 974, 979, 987, 997, 1004, 1018, 1038, 1057, 1192, 1214, each in context). 121 numbered claims are recorded.
2. **Status counts.** Verified 9; Partial 13; Paper-only 42; Conditional 37; Heuristic 20; **Gap 0; False 0.**
3. **Gap / False findings.** None. I found no incorrect step, missing case or false statement in any of the 19 notes; every proof was followed line by line and all arithmetic I could reach was recomputed.
4. **What "Conditional" rests on.** (a) External results, none checked against their sources: Bařina's verification below $2^{71}$ (and the dashboard value $2075\cdot2^{60}$), Hercher Cor. 29 ($s\ge137500000000$, equivalently $53k>11550000000000$), Rhin's bound via Simons–de Weger Lemma 12 (whose derivation uses a verified minimum via their Lemma 8), Rozier–Terracol Cor. 5.4, Applegate–Lagarias Table 3. (b) Exact computations that are not kernel-checked. (c) Notes outside the batch that were not audited (Odd-density, Cyclic-weights, Cycle-spread, Open-window-charge, Ranked-valleys, Companion-period-bound, the denominator clock).
5. **Re-runs.** 20 repository scripts (Python stdlib / `node`) were re-run; all outputs are byte-identical to the stored results. Not re-run (C++ not permitted): `endpoint_excursions.cpp`, `defect_primes.cpp`, `inverse_cover.cpp`. These carry Endpoint-defect claims 1, 2, 4 and Precision-budget claims 5, 6, which are therefore audited on paper only (code of the first read; only partial re-check of the trial division).
6. **Independently reproduced with my own exact scripts:** the block-product certificates $Q<2^{2998}$, $Q<2^{9996}$ (496 improved blocks, fails without collisions), $Q<2^{99990}$ (7,372 improved blocks) and all three conditional tables; the ordering-theorem constants of Open-prefix §1; the one- and two-cluster enumerations (survivors $(3,5),(5,8),(10,16)$ and $(10,16),(17,27),(29,46),(41,65)$; 6 and 156 seeds); the constants for $b\ge72$ and $b\ge371$; both determinant brackets and every entry of the Sparse-expansion-defects and Repeated-expansion-blocks tables; the exit-tree example; the 837799 and seed-27 examples; the run-signature and matching examples; the first fixed-depth example.
7. **Re-run but not independently re-implemented:** the weighted mass computation of `shared_lifts.py` (carries Shared-lifts and Open-prefix §§2–4, hence the manuscript's 0.1243, 0.12207, $x<120.23\cdot2^{60}$, displacement $<1.12\cdot10^9$) and the depth-2/3 envelope computation of `companion_multistep.py` (carries $\rho/k>5/4$ and the 272.4-billion bound). I read both scripts and checked their logic against the proofs.
8. **Thin but valid margins worth knowing:** first determinant bracket in Sparse-expansion-defects ($1.793271\cdot10^{-18}$ against cap $1.791475\cdot10^{-18}$); $h=249g$ in Companion-multistep-capacity ($4\cdot249=996\ge994$); $Q<2^{2998}$ holds but $Q<2^{2997}$ fails.
9. **Lean.** Lean statements exist only for abstract or elementary pieces: `SuccessorCapacity.lean` (abstract capacity inequalities), `FiniteHeight.lean` (parity transfer, abstract budget, one rank factor), `EvenCharge`, `PrefixGap`, `QuarterShift`, `EndpointDefect`, `InverseLift`, `Valley`/`ValleyTrace` (valley residue $5\cdot3^u\le y$, raw run identity, shift bounds in raw coordinates, bracket lemma). No numerical certificate, no table, no Collatz-specific counting bound and none of the companion-denominator bounds above 245 billion is formalized. Lean was not run by me.
10. **Disagreements between notes and manuscript.** No mathematical disagreement. Editorial points: (i) manuscript line 940 says "the preceding 266.52-billion lower bound remains the strongest one in this manuscript", but line 931 already states the stronger conditional $r>272405660377$; (ii) line 940 calls the Lean module "candidate" while line 931 calls the same inequality "kernel-verified"; (iii) lines 488–490: "requires $m<2343\cdot2^{60}$" is the note's separate row-three result, not a consequence of the displayed 0.1243 (which alone gives about $2234\cdot2^{60}$); (iv) line 1018 quotes Rhin's bound for the one-cluster exclusion without the caveat (given at the end of the next paragraph) that Simons–de Weger's Lemma 12 uses a verified minimum; (v) inside Companion-coset-collision.md the table lists $n_0=12000$ for $d=1081$ where $9000$ already works (harmless).
11. **Scope reminder.** Every result here is a necessary condition, a restricted-class exclusion, or a limitation (counterfamily) statement. Rational candidates, symbolic words and relaxations are kept distinct from integer orbits in all 19 notes; none claims, and nothing here supports, a proof of the Collatz conjecture.

## Conventions used in this file

* **Status words.** *Verified* = a Lean declaration with the same statement exists in `lean/ColoredCarry/` (I read the source; I did **not** run Lean or `lake`, as instructed, so "kernel-checked" rests on the repository's CI claim). *Partial* = Lean covers only part of the claim (the missing part is named). *Paper-only* = a complete elementary proof is in the note, I followed every step, no Lean and no external or machine input beyond small arithmetic that I re-did. *Conditional* = the claim depends on a named external theorem/verification, on a computation that is not kernel-checked, or on a note outside this batch whose proof I did not audit. *Heuristic* = remark, programme, or evidence, not a theorem.
* **Re-runs.** Twenty repository scripts were re-run (Python 3 standard library or `node` only, each under 2 minutes) and every output was byte-identical to the stored `experiments/*_results.txt`. Three C++ programs were **not** re-run (C++ was outside the permitted tools): `endpoint_excursions.cpp`, `defect_primes.cpp`, `inverse_cover.cpp`.
* **Independent checks.** Separate exact-arithmetic scripts written for this audit are in `/tmp/claude-0/s/201949378022/scratchpad/notes/notes-cited-1/` (`first_four.py`, `companion_certs.py`, `clusters.py`, `sparse.py`, `examples.py`, `runs.py`). "Independently reproduced" below means reproduced by those scripts, not by the repository's own script.
* **Not audited.** Notes outside the batch that the batch relies on were read only as far as needed for statements (Odd-density, Open-window-charge) or not at all (Cyclic-weights, Cycle-spread, Finite-band, Shift-floor, Dual-sum-bounds, Endpoint-suffix-extension, Inverse-layers, Ranked-valleys, Companion-period-bound, the denominator-clock note). External theorems (Bařina's verification, Hercher, Rhin via Simons–de Weger Lemma 12, Rozier–Terracol Cor. 5.4, Applegate–Lagarias Table 3) were not checked against their sources.

---

## Shared-lifts.md (62 lines)

- **What the note is:** mixture: a paper proof (weighted counting of cycle windows with a shared arithmetic progression for all suffixes of a parity prefix) whose numerical content is an exact-rational computer certificate, plus a short report on an unrelated Lean file.
- **Cited by:** manuscript line 471 (paragraph 467–492). The manuscript attributes to the note and to `shared_lifts.py`: for a nontrivial primitive positive cycle of $T_1$ with minimum $m\ge2^{71}$ (external premise), $0<2^{71}(n\ln2-s\ln3)/n<0.1243$; the count pair $(114208327604,72057431991)$ is still admitted and needs $m<2343\cdot2^{60}$; "The calculation has no Lean certificate."
- **Claims:**
  1. *Charge identity.* With shells $h_i$, phases and $c_i=3^{1-\theta_i}\in(1,3]$ from Odd-density §§1–4, $\gamma=(0,2/3,8/9,26/27,0.62)$, $G=(0,2,6,10,0)$, $w_i=\gamma(h_i)c_i$, $W=\sum w_i$, $J=\#\{h_i\ge4\}$, $r=1-K/(3m)$, $K=70$ and $\beta\in\{0.86,1.07\}$: (a) $E\ge W+(80/81-0.62)J$; (b) every summand of $V_i=G(h_i)+\sum_{t<K}(\beta w_{i+t}/r-G(h_{i+t})/K)$ is nonnegative; (c) $\sum_iV_i=K\beta W/r$ over a cycle.
     - kind: proved in the note (given the Odd-density definitions).
     - proof check: followed. (a) for $h\ge4$ the Odd-density weight is $(1-3^{-h})c\ge(80/81)c\ge0.62c+(80/81-0.62)$ because $c\ge1$; for $h\le3$ equality. (b) $\beta\gamma(h)c/r\ge0.86\gamma(h)$ and $0.86\cdot2/3>2/70$, $0.86\cdot8/9>6/70$, $0.86\cdot26/27>10/70$; $h=0$ and $h\ge4$ have $G=0$. (c) the $G$ terms cancel after summing over rotations; this uses periodicity, as the note says.
     - computation relied on: none.
     - Lean: none found (Grep of `lean/ColoredCarry/*.lean` for the weighted count, `shell`, `Jensen`; `ShellCrossing.lean` concerns a different statement).
     - status: Paper-only (relative to the Odd-density framework, whose own proof was not audited here).
  2. *One prefix, one progression.* For a fixed starting shell $h_0$, phase cell $[l,v)$ and length-$T$ parity word ($T=56$) with odd count $a$, all cycle inputs with that prefix lie in $x_0+2^Tq$, $0\le q<U=1+\lfloor RM3^{h_0}(3^v-3^l)/2^T\rfloor$ (given $m<RM$); one residue class of $q$ mod 3 is forbidden (no cycle input is divisible by 3); the time-$T$ states are $y_0+3^aq$ with the **same** $q$.
     - kind: proved in the note.
     - proof check: followed. Same parity prefix of length $T$ ⇒ same residue mod $2^T$ and common affine map; the real interval of admissible starts has length $<RM3^{h_0}(3^v-3^l)$; $2^T$ is a unit mod 3 so exactly one class of $q$ gives a multiple of 3.
     - computation relied on: none.
     - Lean: `ColoredCarry.PrefixGap.prefix_gap` (`lean/ColoredCarry/PrefixGap.lean:27`) proves the common-spacing part (two inputs with the same length-$k$ parity prefix differ by $2^kt$ and their images by $3^{\text{oddCount}}t$ for one integer $t$). The capacity $U$ and the forbidden class are not in Lean.
     - status: Partial (Lean: common spacing only; capacity bound and mod-3 exclusion are paper).
  3. *Suffix table and sliding maximum.* With $f_h(z)$ the upper weight of the last $d=14$ steps from shell $h$ and residue $z$ mod $2^d$ (recursion $2u\mapsto u$, $2u+1\mapsto3u+2$), the suffix contribution of a prefix ending at shell $h<4$ is at most $\max_{z,e}\sum_{0\le q<U,\ q\not\equiv e\ (3)}f_h(z+3^aq)$; for $h\ge4$ at most $(U-\lfloor U/3\rfloor)\max f_h$; with $j$ steps left all rows at heights $\ge4+j$ coincide.
     - kind: proved in the note (the weights themselves are a computation).
     - proof check: followed. The maximum over $(z,e)$ is taken once per prefix, which is a valid relaxation because the true $(z,e)$ is one of the candidates; odd stride ⇒ $q\mapsto z+3^aq$ is a bijection mod $2^d$, so every $z$ starts a length-$U$ window. The recursion is the shortened map on residues ($T(2u)=u$, $T(2u+1)=3u+2$).
     - computation relied on: `experiments/shared_lifts.py` (exists). Re-run: yes (47 s), output identical to `shared_lifts_results.txt`, including "direct suffix checks: 1272".
     - Lean: none found.
     - status: Paper-only for the inequality; its numerical evaluation is item 5.
  4. *Jensen step.* If $\sum_{\rm retained}2^{-V_i}<2^A$ and $n\ge n_0>2^L$, then with $b=(L-A)/(K\beta)$, $c=b+3/(2K\beta)$, $B_0=4(K+1)(54K+2)=1074088$ and $c<80/81-0.62$: $E/n\ge(1-10^{-12})(b-cB_0/n_0)$.
     - kind: proved in the note.
     - proof check: followed; $F\log_2(F/n)\ge-\tfrac32(n-F)$ is $x\log_2x\ge-1.5(1-x)$ on $(0,1]$, checked numerically on a grid and true by convexity ($x\log_2 x$ is convex, tangent at 1 has slope $1/\ln2<1.5$). $B_0=1074088$ re-computed. $1-10^{-12}\le r$ needs $K/(3m)<10^{-12}$, true for $m\ge2^{71}$.
     - computation relied on: none beyond item 5.
     - Lean: none found.
     - status: Paper-only (given Odd-density's cut allowance $B_0$ and discrepancy bound, not audited here).
  5. *Mass table.* Upper masses $2^{21.12}$ for $(R,\beta)=(1.023,0.86)$ and $2^{17.48}$ for $(2376/2048,1.07)$, and the re-run of the 65-step Cyclic-weights proof at $R=1.23$ with mass below $2^{21.55}$.
     - kind: computational result (exact integers/rationals, rounded up at scale $2^{256}$).
     - proof check: I read the script's structure (prefix propagation per starting shell, 14-bit suffix tables, sliding maximum with the mod-3 deletion) and found it consistent with items 2–3; I did not re-implement it.
     - computation relied on: `shared_lifts.py` (imports `cyclic_weights.py`, `odd_density.py`; all exist). Re-run: yes, identical output.
     - Lean: none found.
     - status: Conditional (non-kernel-checked computation `shared_lifts.py`; re-run identical, not independently re-implemented).
  6. *Main bound.* For every nontrivial primitive positive cycle of the shortened map, with $M=2^{71}$: $0<Q=M\lambda/n<0.1243$.
     - kind: proved in the note, conditional.
     - proof check: the deduction chain was re-derived: $Q\ge0.1243$ and $Q(1,1)=0.11393<0.1243$ force $i>j$; the Cyclic-weights bound gives $n\ge17B+16D$; $m/M<0.15176/0.1243=1.2209<1.23$; re-run at $R=1.23$ gives $m/M<1.023$; row 1 gives $Q<0.1249<Q(19,18)=0.124927$, so $18i<19j$, hence $j\ge19$, $i\ge20$, $n\ge20B+19D$; row 2 gives $Q<0.1243$, contradiction. I recomputed $Q(19,18)$, $Q(20,19)=0.124351$, $Q(21,20)=0.123833$, $\log_2(17B+16D)=40.7411>40.74$, $\log_2(20B+19D)=40.9877>40.98$, $\log_2(B+D)=36.7329>36.73$ with 60-digit logarithms, and $BC-AD=1$. The note's warning that the fixed-floor 0.127 cannot be substituted for an actual-minimum bound is correct and is respected by the chain.
     - computation relied on: item 5.
     - Lean: none found (the manuscript says the same).
     - status: Conditional (Bařina's verification below $2^{71}$; non-kernel-checked `shared_lifts.py`; the unaudited notes Odd-density §§1–4, Cyclic-weights and the phase-discrepancy estimate).
  7. *Coordinate consequences and census.* In $(n,s)=i(B,A)+j(D,C)$: $19i<20j$; hence $i\le j$ for $n<21B+20D=2{,}294{,}606{,}412{,}671$; 115 candidate lengths through $2^{41}$ (119 with the earlier bound; the four new exclusions are 1837773102255, 1951981429859, 2066189757463, 2180398085067); all 30 survivors through $2^{40}$ remain.
     - kind: proved from item 6 plus a computational census.
     - proof check: $Q<0.1243<Q(20,19)$ and monotonicity in $i/j$ give $19i<20j$; if $i>j$ then $19(j+1)\le19i<20j$ gives $j\ge20$, $i\ge21$. $21B+20D=2294606412671$ recomputed. Census numbers are from the re-run script (identical); I did not recount them independently.
     - computation relied on: `shared_lifts.py` census lines (re-run identical).
     - Lean: none found.
     - status: Conditional (as item 6).
  8. *First surviving fraction.* At $(i,j)=(1,1)$, i.e. counts $(114208327604,72057431991)$, the minimum satisfies $m<2343\cdot2^{60}$; hypothetically, verification below that target would imply period at least $B+2D=217{,}976{,}794{,}617$.
     - kind: proved in the note, conditional; the last sentence is explicitly hypothetical ("No extension of its computation is claimed").
     - proof check: row 3 ($R=2376/2048$, i.e. $m<2376\cdot2^{60}$ from Cyclic-weights) gives an actual-minimum bound for $m\lambda/n$ which is divided by $Q(1,1)$; script prints "first fraction requires m < 2343 * 2^60". Note that this is *not* $0.1243/Q(1,1)$, which would be $2234.3\cdot2^{60}$ (recomputed); the 2343 comes from the third table row with $n_0=B+D$. $B+2D=217976794617$ recomputed.
     - computation relied on: `shared_lifts.py` (re-run identical).
     - Lean: none found.
     - status: Conditional (as item 6).
  9. *Even-charge identities.* $A_0=0$, $A_{j+1}=3A_j$ (odd), $A_j+2^j$ (even): $A_n=C_n+2^n-3^{s_n}$; $A_j/3^{s_j}$ is monotone; $A_n=(2^n-3^{s_n})(x+1)$ on exact return.
     - kind: proved (Lean).
     - proof check: statements compared with the source.
     - computation relied on: none.
     - Lean: `ColoredCarry.ResonantClosure.evenCharge_eq` (`lean/ColoredCarry/EvenCharge.lean:12`), `evenCharge_prefix` (:21, cross-multiplied monotonicity), `cycle_evenCharge` (:31, under `Realizes`). Statements agree with the note. The CI job counts in the note (1,081 jobs, 1,327 declarations) are a report I could not check.
     - status: Verified (not compiled by me).
  10. *Limits.* "The same odd fraction survives at all common multiples under the scalar Q test … No collision is forced for every cycle … It gives no fixed-seed escape exclusion."
     - kind: scope statement / next step.
     - proof check: consistent with the argument (rotation cancellation needs periodicity).
     - computation relied on: none. Lean: none found.
     - status: Heuristic (programme remark; the limitation itself is accurate).
- **Manuscript versus note:** the displayed inequality, the premise $m\ge2^{71}$ and the "no Lean certificate" statement agree with the note. One presentational point: the manuscript's "requires $m<2343\cdot2^{60}$ for that pair" follows the displayed $0.1243$ but is not derived from it (0.1243 alone would give about $2234\cdot2^{60}$); it is the note's separate row-three statement. It is correct as a statement of the note, merely not a consequence of the displayed line. The manuscript does not mention the dependence on the earlier Cyclic-weights run or the $B_0$ allowance, which is acceptable for a summary.
- **Verdict for the note:** no Gap or False item found. Everything of substance is Conditional on Bařina's external verification, on an exact but non-kernel-checked computation that I re-ran but did not re-implement, and on three earlier notes not audited in this batch.

## Open-prefix.md (95 lines)

- **What the note is:** proof note with exact numerical checks: an ordering theorem for pairs of states above $X=28\cdot10^{18}$, and weighted bounds on a first coefficient contraction that fails to drop.
- **Cited by:** manuscript lines 528 and 546. Line 528: "The weighted argument in `Open-prefix.md` further restricts the displacement there to $[0,1120000000)$. It also gives $2^{71}(n\ln2-s\ln3)/n<0.12207$ on any nonempty segment staying at or above $2075\cdot2^{60}$ and ending at least as high as it started", with the lap-removal argument for repeated inputs. Line 546: "the explicit bound in `Open-prefix.md` gives $x<120.23\cdot2^{60}$".
- **Claims:**
  1. *Ordering theorem.* In any path of the shortened map with all states $\ge X$, any two states at positive separation $<B=10439860591$ differ by more than $2{,}680{,}000{,}000$, and the sign of the difference agrees with the homogeneous multiplier of the subpath. No external orbit computation is used.
     - kind: proved in the note.
     - proof check: followed and re-derived. Quarter shift: $\ln\frac{z+1/4}{y+1/4}=-g+H$, $0<H<k/(4X)$; $|z-y|\ge X|{-g}+H|$ (mean value, both states $\ge X$). $L=(v,u)$, $U=(B-v,A-u)=(9809721694,6189245291)$, $\det=1$ (recomputed), slopes bracket $\log_32$. A lattice vector strictly inside the cone is $aL+bU$ with $a,b\ge1$, so has length $\ge B$; below $B$ a contracting vector is $aL-bU$ ($a\ge1,b\ge0$) and an expanding one $aU-bL$. Recomputed with 60-digit logarithms: $l=2963617676$, $h=2680170167$, $l-v/4=2806082952$, $2l-B/4=3317270204$; minimum $>2.68\cdot10^9$. For $a\ge2$: $g\ge2(v\ln2-u\ln3)$ when $b=0$ and larger when $b>0$ (subtracting $U$, which has negative gap, increases $g$), and $H<B/(4X)$. Expanding: $-g\ge$ gap of $U$ in absolute value and $H>0$. All three cases closed.
     - computation relied on: `experiments/open_prefix.py` (exists; re-run, identical; prints "spacing >2680000000"). Independent recomputation in `first_four.py`.
     - Lean: `ColoredCarry.QuarterShift.step` (`lean/ColoredCarry/QuarterShift.lean:8`), `factors` (:12), `telescope` (:16) give the exact identity $2(4T(x)+1)=3^a(4x+2)$ and its cleared product. The lattice argument, the logarithm enclosures and the conclusion are not in Lean.
     - status: Partial (Lean: quarter-shift identity only; the theorem itself is a complete paper proof that I verified).
  2. *First failing contraction.* A first coefficient contraction that fails to drop from $x_0\ge X$ needs at least $B$ steps; every proper prefix expands and stays above the start; at length $B$ only counts $(B,A)$ can fail. With Rozier–Terracol Cor. 5.4 (equality of stopping and coefficient stopping times through $X$) the same length obstruction holds for every start above one.
     - kind: proved in the note; the extension to all starts is conditional on the external computation.
     - proof check: followed. For $n<B$: a contracting word has $x_n<x_0$ by item 1 (so it drops); proper prefixes of a first contraction expand, so by item 1 they are above the start. At $n=B$ the only vector with separation exactly $B$ not covered by the three cases is $L+U=(B,A)$; "outside the cone the same bounds still hold at $B$" is right because the case analysis only used the decomposition, not $k<B$, except through $H<B/(4X)$ and $k\le v$. The note correctly says it does not extend to paths that descend below $X$.
     - computation relied on: as item 1.
     - Lean: none found for this consequence.
     - status: Paper-only (for starts $\ge X$, which is what the manuscript cites; the extension to every start above one is additionally conditional on Rozier–Terracol Cor. 5.4, an external finite computation that I did not check).
  3. *Estimate with an arbitrary floor.* For distinct $x_0,\dots,x_{n-1}$, all of $x_0,\dots,x_n\ge m\ge X$, $n\ge n_0\ge B$, a Shared-lifts row $(\beta,m_*,a)$, $K=70$, $n_0>2^T$, $d=\lceil m/m_*\rceil\le2^f$, $b=(T-a-f)/(K\beta)$, $c=b+1.5/(K\beta)$, $L_*=(1-10^{-12})[b-(c(1074088+K+6)+345/(K\beta))/n_0]$: if $0<b<c<80/81-0.62$ and $L_*>0$ then $mH/n<(1.8205+2\cdot16785921/n_0-L_*)/12$.
     - kind: asserted with a proof sketch that leans on Open-window-charge.
     - proof check: the parts specific to this note were checked: $1+\lfloor dz\rfloor\le d(1+\lfloor z\rfloor)$ for integer $d\ge1$, $z\ge0$ (true: $\lfloor dz\rfloor\le dz<d(\lfloor z\rfloor+1)$, integers); a smaller floor only shrinks the interval; multiples of three occur only in the initial halving run and its terminating odd input, and those below $81m$ lie in one doubling chain inside $[m,81m)$, so at most 7 ($2^7>81$); $K-1+7=K+6$ discarded windows matches the formula. The constants 345, 16785921 and 1.8205 are imported from Open-window-charge (read, 38 lines; its proof not audited). The corrected "seven-start allowance" is the version in the formula.
     - computation relied on: `open_prefix.py` (re-run identical).
     - Lean: none found.
     - status: Conditional (Shared-lifts mass computation; notes Open-window-charge and Odd-density not audited).
  4. *First possible exceptional endpoint.* If $x\ge X$ and the first contraction at $B$ does not drop, then $x<120.23\cdot2^{60}$ and $0\le x_B-x<1{,}120{,}000{,}000$; the endpoints are the unique closest pair; $e=0$ is excluded by the external verification below $2^{71}$; positive $e$ is not excluded.
     - kind: proved in the note, conditional on item 3.
     - proof check: recomputed: $X\lambda/B=0.0271505>0.02715$; the bound $m\lambda/B<0.13441$ gives $m<(0.13441/0.0271505)X=120.2297\cdot2^{60}<2376\cdot2^{60}$, so the clipped $m$ equals $x$; with $e=1.12\cdot10^9$, $Xe/(X+e+1/4)=1119999999.955>B(0.13441-0.02715)=1119779446.99$, and the left side is increasing in $e$ and in $x\ge X$ (for the latter, $x\ln(1+e/(x+1/4))$ is increasing in $x$), so $e<1.12\cdot10^9$. $e\ge0$ is the hypothesis "fails to drop". $2^{33.28}=10429854638<B$ so $T=33.28$ is admissible. The number 0.13441 itself comes from (1) via the script.
     - computation relied on: `open_prefix.py` (re-run identical; "x<120.23·2^60, displacement<1120000000").
     - Lean: none found.
     - status: Conditional (item 3's inputs; Bařina only for $e\ne0$).
  5. *Every high segment.* For any positive-length segment with all states (both endpoints included) $\ge m$ and $x_n\ge x_0$: $M\lambda/n<0.12412$ if $m=M=2^{71}$ and $<0.12207$ if $m=P=2075\cdot2^{60}$; repeated inputs are allowed. Consequences: $19i<20j$, resp. $24i<25j$ (so $i\le j$ below $2{,}865{,}648{,}050{,}691$); census table (115/462/1853, 115/462/1852, 115/457/1822).
     - kind: proved in the note, conditional.
     - proof check: lap removal: for a least-length violation with $x_i=x_j$, both the lap $i..j$ (closed, so $x_j\ge x_i$, same floor) and the path with the lap deleted (states still consecutive because $x_i=x_j$) are shorter and nonempty; $\lambda$ and $n$ add, so the ratio is a weighted mean; correct. For the distinct witness: $\lambda>0$ holds simply because a violation has $M\lambda/n\ge0.122>0$; and $x_n\ge x_0$ gives $0\le\ln\frac{x_n+1/4}{x_0+1/4}=-\lambda+H$, so $\lambda\le H<n/(4m)$, which is the note's "$M\lambda/n<M/(4m)\le1/4$ by §1" (it uses only the quarter-shift identity of §1, not the ordering theorem, so no length restriction is needed). Then $0<M\lambda/n<1/4<Q(1,0)=2.2895$ and $\lambda(D,C)<0$ (recomputed) place $s/n$ strictly between $A/B$ and $C/D$, so $i,j\ge1$ by $BC-AD=1$; $Q(1,1)=0.1139$ below both thresholds forces $i>j$; rows $t=1..t_*$ handled by the script. I recomputed $Q(25,24)=0.122189>0.12207>Q(26,25)=0.121860$ and $26B+25D=2865648050691$.
     - computation relied on: `open_prefix.py` (re-run identical: caps 0.12412 and 0.12207, census [115,115,115], [462,462,457], [1853,1852,1822]).
     - Lean: none found.
     - status: Conditional (Shared-lifts mass computation and unaudited Open-window-charge/Odd-density; the application to *all cycles* additionally needs Bařina's dashboard value $2075\cdot2^{60}$, an external premise).
  6. *Lean for the quarter shift.* "QuarterShift.lean proves the branch identity and cleared product for every finite compatible input word."
     - kind: proved (Lean). Lean: `QuarterShift.step` :8, `factors` :12, `telescope` :16; agrees with the note's description. CI counts not checkable by me.
     - computation relied on: none.
     - status: Verified (not compiled by me).
- **Manuscript versus note:** agreement on all constants ($B$, $L+U$, $[0,1120000000)$, $0.12207$ at floor $2075\cdot2^{60}$, $x<120.23\cdot2^{60}$, lap removal). The manuscript states the 0.12207 bound for a segment "staying at or above $2075\cdot2^{60}$ and ending at least as high as it started", the same hypotheses as the note. The manuscript presents the ordering consequence ("requires at least $B$ shortened steps") without external premises, as does the note.
- **Verdict for the note:** no Gap or False item. §1 is a self-contained, correct paper proof; §§2–4 are Conditional on the Shared-lifts computation and on Open-window-charge/Odd-density, which this audit did not verify.

## Endpoint-defect.md (95 lines)

- **What the note is:** mixture: a computer-assisted finite obstruction (forced excursions above $5x$), a Lean-backed carry identity, a trial-division result, and a paper construction showing that the residue tests cannot by themselves certify a displacement.
- **Cited by:** manuscript line 561 (paragraph 549–563): "The converse fails. The construction in `Endpoint-defect.md` satisfies the carry equation modulo $P^32^{245}3^{43}$ and the required frequency of high excursions in the homogeneous multipliers." The preceding manuscript lines (542–560) also use, without naming the note, the 246-state excursion statement, $P=79\cdot1153\cdot5821007$, "each prime divides $D$ exactly once", and recovery of $(e,x)$ from $C$ mod $P^3$.
- **Claims:**
  1. *Band obstruction.* If 246 successive states of the shortened map are all units modulo 3 and their minimum $a$ lies in $[X,605\cdot2^{60})$, then their maximum exceeds $5a$.
     - kind: computational result with a paper reduction.
     - proof check: the reduction was followed: a minimum of a 246-state block has $\ge121$ following or $\ge125$ preceding steps ($120+1+124=245$); forward from a minimum the homogeneous ratio is $>1$ (Open-prefix §1, separation $<B$) and $\le5$ (positive carry); backward the ratio $2^t/3^b$ is $>1$ and $\le5(1+1/(3X))^t<5.00001$ for $t\le69$; so the word filters are necessary conditions and the relaxed band $[a,5.00001a]$ only enlarges the search. I read `endpoint_excursions.cpp` (class recursion with shared parameter $q$, parity split forward, unique class mod 3 backward, leaf depths 67/69, direct extension) and found it consistent with the description. I could not re-run it, so exhaustiveness and the absence of overflow are not confirmed by me; the note itself says the Python cross-checks "alone do not certify exhaustiveness".
     - computation relied on: `experiments/endpoint_excursions.cpp` (exists; **not re-run**, C++); stored output: forward 191,102,976 words / 867,001,163 lifts / longest 120; backward 573,308,928 / 779,552,323 / 124. `experiments/defect_gate.py` (exists; re-run, identical) recomputes both leaf counts by a separate recurrence and replays the two longest witnesses (120, 124).
     - Lean: none found.
     - status: Conditional (non-kernel-checked C++ enumeration `endpoint_excursions.cpp`, not re-run; uses Open-prefix §1, which I verified).
  2. *Main restriction.* If $x\ge X$ and the first homogeneous contraction at $n=10439860591$ fails to drop, then every 246 consecutive states among $x_1,\dots,x_n$ contain one strictly above $5x$; at least 42,438,457 indices exceed $5x$.
     - kind: proved from item 1 and Open-prefix §3.
     - proof check: states $x_1..x_n$ are units mod 3 (after one odd step) and $\ge x\ge X$; a block entirely $\le5x$ has minimum in $[X,5\cdot120.23\cdot2^{60})\subset[X,605\cdot2^{60})$ and maximum $\le5x\le5a$, contradicting item 1. $\lfloor n/246\rfloor=42438457$ recomputed.
     - computation relied on: as item 1; Open-prefix §3 for $x<120.23\cdot2^{60}$.
     - Lean: none found.
     - status: Conditional (item 1's enumeration; Open-prefix §3, itself conditional on the Shared-lifts computation).
  3. *Carry identity and displacement uniqueness.* $C=Dx+2^ne$ for the whole word; the displacement is unique given $C$ modulo any odd divisor of $D$ wider than the displacement interval.
     - kind: proved (Lean).
     - proof check: source read.
     - computation relied on: none.
     - Lean: `carry_displacement` (`lean/ColoredCarry/EndpointDefect.lean:7`: for a word followed by $x$ for $k$ steps, `C w k = D w k * x + 2^k * (scalarOrbit 1 x k - x)`), `displacement_unique` (:27: $m$ odd, $m\mid d$, $m\mid(dx+2^ke)-(dy+2^kf)$, $|e-f|<m$ ⇒ $e=f$), also `denominator_odd` :47, `carry_dvd_iff_displacement` :65, `carry_displacement_gcd` :92. These match the note's statement.
     - status: Verified (not compiled by me).
  4. *Prime divisors of $D$ below $E$.* Among the 56,622,753 primes below $E=1.12\cdot10^9$ the only divisors of $D=2^n-3^s$ are 79, 1153, 5821007, each to exponent one; hence for $0<e<E$, $\gcd(D,e)\in\{1,79,1153,91087,5821007,459859553\}$.
     - kind: computational result.
     - proof check: I verified independently (modular exponentiation): 79, 1153 and 5821007 are prime, each divides $D$, none of their squares does; and a full trial division of $D$ by all primes below $2\cdot10^6$ finds exactly $[79,1153]$. The range from $2\cdot10^6$ to $E$ was not re-checked by me (apart from 5821007). The list of gcd values is the set of products of the three primes that are $<E$: $79\cdot1153=91087$, $79\cdot5821007=459859553$, while $1153\cdot5821007\approx6.7\cdot10^9>E$; correct given the trial division.
     - computation relied on: `experiments/defect_primes.cpp` (exists; **not re-run**); `defect_gate.py` re-run prints the same gcd list and $P=530218064609$.
     - Lean: none found.
     - status: Conditional (non-kernel-checked C++ trial division, only partly re-checked).
  5. *Recovery.* One residue of $C$ modulo $P^3$ (117 bits) determines a proposed pair: $e\equiv C2^{-n}\pmod P$ (with $0\le e<E<P$), then $x\equiv((C-2^ne)/P)(D/P)^{-1}\pmod{P^2}$ with $P^2>605\cdot2^{60}$. This is uniqueness given the exact equation, not realization.
     - kind: proved in the note.
     - proof check: followed; needs $P\,\|\,D$ exactly (so $D/P$ is a unit mod $P^2$), which is item 4's three verified valuations; $P>E$, $P^2>605\cdot2^{60}$ and "$P^3$ has 117 bits" recomputed.
     - computation relied on: three modular exponentiations (independently reproduced).
     - Lean: `displacement_unique` covers the first step abstractly; the two-stage recovery mod $P^3$ is not in Lean.
     - status: Partial (Lean: uniqueness of $e$ only; second stage paper; uses only the three valuations I re-verified).
  6. *Limitation construction.* There are symbolic words with the exact counts $(n,s)$ that decode to $x=2^{66}-1$, $y=x+1$ modulo $P^3$, agree with the true path of $x$ for 245 bits, end with 105 genuine bits into $y$ with 43 odd steps (so the cleared equation holds modulo $P^32^{245}3^{43}$, 430 bits), have a prefix multiplier $>5$ in every 246 consecutive positions, and yet the actual orbit of $x$ drops at step 246.
     - kind: proved in the note (counting/Fourier argument) with machine-checked parameters.
     - proof check: followed. (i) $a_j=\lceil js/n\rceil=\lceil j\log_32\rceil$ for $0<j<n$: from $0<n(n\ln2-s\ln3)<\ln3$ (recomputed: $B\lambda<\ln 3$) and $\gcd(n,s)=1$. (ii) The true orbit of $2^{66}-1$: 245 steps all above $x$ and expanding, 155 odd, step 246 even with $x_{246}<x$; reproduced directly. (iii) chunk count $57{,}999{,}223$, bridge 86 ones + 15 zeros, tail 105 bits/43 ones: lengths and odd counts sum to $n$ and $s$ (checked by `defect_gate.py`, and the totals re-added by me). (iv) swap $01\to10$ at position $i$ changes $C$ by $-2^i3^{s-S_i-1}$; consecutive sites at spacing 2 or 3 give ratios $4/3$, $8/9$. (v) Fourier lemma: if all 60 centered residues were $<m/17$ in absolute value, then $|3z'-4z|<7m/17<m$ and $|9z'-8z|<m$, so the relations hold in $\mathbb Z$; chaining 59 relations forces $2^{118}\mid z_{\rm last}$ with $0<|z_{\rm last}|<m<2^{118}$ ($m=P^3<2^{117}$), a contradiction (increments are units mod $m$ and the frequency is nonzero mod $m$; strictly, $z$ could be $0$ only if $m$ divides frequency × unit, which is excluded for a nonzero frequency). $|\cos(\pi z/m)|\le1-2/289$ for $|z|\ge m/17$. $m(287/289)^{20000}<1/2$ recomputed ($2P^3(287/289)^{20000}<1$). Fourier inversion then gives every residue with positive probability.
     - computation relied on: `experiments/defect_gate.py` (exists; re-run identical: "true first contraction and drop at 246", reverse 105 steps/43 ones, chunks 57999223).
     - Lean: none found (the note says the Fourier proof and numerical conclusions are outside Lean).
     - status: Paper-only (existence statement; the finite parameter checks were re-run and partly reproduced; the words are not exhibited, only shown to exist by counting).
  7. *Scope.* "The argument has not excluded every positive displacement or addressed arbitrary escaping trajectories."
     - kind: scope statement. status: Heuristic (accurate limitation; nothing to prove).
- **Manuscript versus note:** the manuscript sentence at 561 matches item 6 (modulus $P^32^{245}3^{43}$, excursion frequency). The manuscript's "each prime divides $D$ exactly once" is the part of item 4 that I re-verified; the manuscript does not there repeat the stronger "only prime divisors below $E$" claim. The manuscript's 246-state statement (lines 543–553) matches items 1–2, including the figures 120 forward, 124 backward, 245 states and 42,438,457 indices, and it names `endpoint_excursions.cpp` as the source, so the computational dependence is disclosed; it inherits the fact that this enumeration was not re-run in this audit.
- **Verdict for the note:** no Gap or False item. Items 1, 2 and 4 rest on C++ computations that were not re-run in this audit (Conditional); item 3 is Lean-backed; item 6 is a correct existence argument.

## Precision-budget.md (87 lines)

- **What the note is:** proof note with a computational cover: precision bookkeeping for a word whose two ends are realized, a sufficient test, and a symbolic counterexample showing a long genuine suffix is not enough.
- **Cited by:** manuscript line 583 (paragraph 564–586): "The paper argument in `Precision-budget.md` gives the target filter and a false match with 7,316,841,831 genuine inverse steps using a finite residue cover. The general implication from bounded congruence to realization is formalized in `InverseLift.lean`." Lines 578–582 state $2^{86}K<P^3$, the product bound $2^d/3^b\le(z/y)/(1-n/(3X))$ and "$z\le5y$ and $n-k-d\le83$ suffice".
- **Claims:**
  1. *End precision.* For an $n$-bit word with $s$ ones, $F=3^sx+C-2^ny$: if the first $k$ bits are realized from $x$ and the last $d$ bits are realized into $y$ with $b$ ones (overlap allowed), then $2^k3^b\mid F$. If the next forward bit exists and is wrong, $v_2(F)=k$ exactly; if the next inverse step fails by nonintegrality, $v_3(F)=b$ exactly.
     - kind: proved in the note.
     - proof check: followed: $F=2^k\cdot(\text{numerator after }k\text{ true steps, propagated})$; at the first wrong bit the propagated quantity becomes odd and stays odd (odd multipliers, even additions). At the other end, subtracting $2^{n-d}$ times the true suffix equation leaves a multiple of $3^b$; the residual term $2^{n-d-1}(1-2z)$ at a failed odd inverse is a unit mod 3. The two divisibilities are independent because $\gcd(2,3)=1$, so overlap is harmless.
     - computation relied on: `experiments/precision_budget.py` (exists; re-run identical) tests both valuations on 36,846 word/endpoint combinations through length 11, 867 overlapping (4094 words).
     - Lean: none found for the two-ended divisibility (`PrefixGap.prefix_numerator` at `lean/ColoredCarry/PrefixGap.lean:11` gives the forward cleared numerator only).
     - status: Paper-only.
  2. *Target filter.* For an atom word (every nonempty proper prefix expands, full word contracts) at the counts $n=10439860591$, $s=6586818670$: $C/2^n<C/3^s\le s/3-(2s-n-1)/9=K=(n+s+1)/9=5675559754/3$; and for a genuine failure with $x\ge X$, $e\ge0$: $(Dx+2^ne)/2^n\le(x+1/4)H/(1-H)<K$.
     - kind: proved in the note; the second half is conditional on Open-prefix §3.
     - proof check: re-derived. Each term $1/(3Q_i)\le1/3$ since $Q_i\ge1$ on prefixes of an atom; a one preceded by a one has $Q_i\ge3/2$, term $\le2/9$; the number of such ones is $s-\#\text{runs}\ge2s-n-1$. $K=5675559754/3$ and $2s-n-1=2733776748$ recomputed. Identity $e+x(1-e^{-\lambda})=(x+1/4)e^{-\lambda}(e^H-1)-(1-e^{-\lambda})/4$ re-derived from the quarter shift; with $xH/n<0.13441$ the bound is about $1.403\cdot10^9<K\approx1.892\cdot10^9$.
     - computation relied on: `precision_budget.py` (re-run identical).
     - Lean: none found.
     - status: Conditional (the genuine-failure half depends on Open-prefix §3 and through it on the non-kernel-checked Shared-lifts computation; the word bound $C/2^n<K$ alone is an unconditional paper proof).
  3. *Sufficient test.* If additionally $M=P^3$ divides $F$ and $2^k3^b\ge2^{n-86}$, then $F=0$, which forces all parities and the exact endpoint.
     - kind: proved in the note.
     - proof check: $|F|<2^nK$ from item 2 (both $C$ and $Dx+2^ne$ lie in $[0,2^nK)$); $M2^k3^b\mid F$ by coprimality; $2^{86}K<M$ recomputed ($2^{86}K<P^3<2^{87}K$). $F=0$ ⇒ realization: this is the content of the Lean theorem below.
     - computation relied on: one integer comparison (independently reproduced).
     - Lean: `bounded_displacement_realizes` (`lean/ColoredCarry/InverseLift.lean:53`): if $0\le C<m$, $0\le Dx+2^ne<m$ and $m\mid C-(Dx+2^ne)$, then the word is followed by $x$ and $x_n=x+e$. This is the general "bounded congruence ⇒ realization" step; the specific modulus $M2^k3^b$, the constant $K$ and the 86-bit budget are not in Lean.
     - status: Partial (Lean: abstract implication; the numerical filter and divisibility bookkeeping are paper).
  4. *Height form.* If $z$ is the earliest state of the genuine suffix, all suffix states $\ge X$, $g=n-k-d$: every false match passing the filters has $2^gz/y>2^{86}(1-n/(3X))$; hence $z\le5y$ and $g\le83$ suffice for exact realization; with touching pieces a mismatch needs $z>2^{150}$.
     - kind: proved in the note.
     - proof check: $2^d/3^b=(z/y)\prod(1+1/(3u))\le(z/y)/(1-n/(3X))$; then $2^k3^b\ge2^{n-g}(y/z)(1-n/(3X))$ and item 3. $5\cdot2^{83}<2^{86}(1-n/(3X))$ recomputed; $2^{86}X(1-\dots)>2^{150}$ since $X>2^{64.6}$.
     - computation relied on: none beyond item 3.
     - Lean: none found.
     - status: Paper-only (given item 2's filter).
  5. *Residue cover.* From any positive unit modulo 3 there is an inverse block with $1\le j\le28$ odd inverse steps, at most $\lfloor31j/28\rfloor$ doublings, all states units; certified by 26,948,336 disjoint classes covering all $2\cdot3^{28}$ units modulo $3^{29}$ (reproducing the 28/59 row of Applegate–Lagarias Table 3).
     - kind: computational result.
     - proof check: not re-run. `precision_budget.py` only reads the stored totals (cover leaves 26948336; covered $45753584909922=2\cdot3^{28}$, which I recomputed as a number).
     - computation relied on: `experiments/inverse_cover.cpp` (exists; **not re-run**).
     - Lean: `digit_unique` (`InverseLift.lean:13`) and `odd_family` (:31) give the single-step ternary digit and odd-inverse family; the cover is not in Lean.
     - status: Conditional (non-kernel-checked C++ cover `inverse_cover.cpp`, not re-run; agreement with Applegate–Lagarias not checked against the source).
  6. *Long false match.* There is a symbolic word at the counts $(n,s)$ with $x=2^{66}-1$, $y=2^{66}$, $k=245$, a genuine inverse suffix of $d=b+3845841831=7{,}316{,}841{,}831$ steps with $b=3{,}471{,}000{,}000$ odd steps, passing the carry congruence modulo $M2^{245}3^b$ ($\ge5{,}501{,}405{,}202$ bits), the target filter and the fivefold-excursion frequency, whose first wrong bit is step 246.
     - kind: proved in the note (existence by counting and Fourier inversion), conditional on item 5.
     - proof check: followed. Suffix construction: 64 initial doublings, certified blocks padded to $\lfloor31j/28\rfloor\ge j$ doublings, last $\le28$ odd steps one at a time with $\le3$ doublings (any window of four consecutive doublings of a unit mod 9 meets a residue $\equiv2\pmod 3$ whose odd predecessor is a unit; checked: residues mod 9 cycle through all six units), total doublings $\le64+31b/28+84<3845841831$ (recomputed). Filling: run lengths $32,48,\dots,384$, 621,467 runs of 520 and the rest of 519, 1,200,000 pairs: the counts sum exactly to $n$ and $s$ (recomputed). Fourier step as in Endpoint-defect item 6 with ratio $4/3$ only; $2M(287/289)^{20000}<1$ recomputed. Step 246 is the first wrong bit because the true orbit's bit 246 is 0 (reproduced). I did not independently check every height inequality in "Every run followed by a zero gains homogeneous height … more than pays for the $(3/4)^{1200000}$ loss"; `precision_budget.py` checks these inequalities and was re-run with identical output.
     - computation relied on: `precision_budget.py` (re-run identical), `inverse_cover.cpp` (not re-run).
     - Lean: none found.
     - status: Conditional (the cover of item 5; otherwise a paper existence argument).
  7. *Scope.* "Neither a coherent nontrivial cycle nor a divergent trajectory has been constructed or ruled out."
     - kind: scope statement. status: Heuristic (accurate limitation).
- **Manuscript versus note:** agreement: $2^{86}K<P^3$, the product bound, "$z\le5y$ and $n-k-d\le83$ suffice", "No such cut has been forced", the false match with 7,316,841,831 genuine inverse steps, and the correct description of `InverseLift.lean` as formalizing only the general implication. The manuscript does not state that the false match depends on a C++ cover that is outside Lean, but it calls the whole thing a "paper argument … using a finite residue cover", which is fair.
- **Verdict for the note:** no Gap or False item. Items 1, 3, 4 are sound paper arguments (item 3's last step is Lean-backed); items 5–6 are Conditional on an un-re-run C++ cover; item 2's genuine-failure half is Conditional on Open-prefix §3.

## Companion-successor-bound.md (100 lines)

- **What the note is:** proof note with an exact finite arithmetic certificate and an experiment log. Subject: a rank inequality for the odd numerators of a positive cycle of the generalized map $T_r$ obtained from injectivity of the accelerated odd successor, and a resulting lower bound $r>6k/5$ for low odd frequency.
- **Cited by:** manuscript line 913 (paragraph "Successor-flow refinement"). Attributed: "a fixed rational block-product estimate proves $r>6k/5$ whenever $100t\le37k$ and $k\ge6000000$", via blocks of $n=\lceil k/3000\rceil$ ranks, $r\le3600n$, $t\le1110n$, $2^k\le(r+3)Q^n$, exact $Q<2^{2998}$, $r+3\le2^{2n-2999}$ for $n\ge2000$; then, with $3001^{63}<2^{100}1000^{63}$, seeds $1..1000$ and the imported period premise, $r>261500000000$ for the companion of any hypothetical nontrivial positive integer cycle; experiment on 18,034 words and 481 cycles.
- **Claims:**
  1. *Flow inequality.* For a positive cycle of $T_r$, $\gcd(r,6)=1$, minimal period $k$, $t$ odd entries forming the set $S$, and any positive integer $L$, with $m=|S\cap[1,L]|$, $N(L)$ = number of positive odd three-units $\le L$, $B(L)$ = number of those with $3a+r\equiv2\pmod4$ and $3a+r>2L$: $2m\le t+N(L)-B(L)$.
     - kind: proved in the note.
     - proof check: followed. All cycle entries are units mod 3; the $t$ odd states are distinct (minimal period); $U_r$ permutes $S$; a selected candidate counted by $B$ has $v_2=1$ and successor $>L$; at least $m-(N-B)$ selected low states are forced exits with distinct successors among the $t-m$ high states.
     - computation relied on: `experiments/companion_successor_bound.py` (exists; re-run, output identical) checks residue counts in 7802 $(r,L)$ cases and the lemma on sampled cycles.
     - Lean: abstract finite-set step only: `successor_region_capacity` (`lean/ColoredCarry/SuccessorCapacity.lean:81`) with $n=1$ gives $2|S\cap A|\le|S|+|A\cap f(A)|$ for $f$ injective on $S$ and $S$ closed under $f$; the identification $|A\cap U(A)|\le N-B$ is not in Lean. Supporting facts in `lean/ColoredCarry/CompanionRank.lean`: `cycle_states_distinct_of_least_period` :531, `cycle_odd_state_coprime_six` :403.
     - status: Partial (Lean: abstract inequality; the Collatz-specific counting is paper, and correct).
  2. *Rank inequality.* $N(L)\le L/3+1$; if $2L\ge r$ then $B(L)\ge(L+r)/18-2$; hence for the sorted odd states $A_1<\dots<A_t$: $5A_i\ge36i-18t+r-54$ whenever $2A_i\ge r$.
     - kind: proved in the note.
     - proof check: re-derived. $N\le\lfloor(L+5)/6\rfloor+\lfloor(L+1)/6\rfloor\le L/3+1$. $3a+r\equiv2\pmod4$ fixes one odd class mod 4; with $3\nmid a$ that is two classes mod 12; each occurs at least $\ell/12-1$ times in a half-open interval of length $\ell=(L+r)/3$ whose lower end $(2L-r)/3\ge0$. $N-B\le(5L-r)/18+3$; put $L=A_i$, $m=i$.
     - computation relied on: as item 1.
     - Lean: `coprime_six_rank` (`CompanionRank.lean:435`, $3i\le a+2$) formalizes only the older bound $A_i\ge3i-2$; inequality (2) is not in Lean.
     - status: Paper-only.
  3. *Theorem.* For every positive primitive-period (minimal return time) $T_r$-cycle with $\gcd(r,6)=1$, $100t\le37k$ and $k\ge6{,}000{,}000$: $5r>6k$.
     - kind: proved in the note, modulo one fixed exact arithmetic comparison.
     - proof check: every step re-derived: with $5r\le6k$, $M=3000$, $R=3600=9U$, $T=1110$, $U=400$, $n=\lceil k/M\rceil\ge2000$: $r\le Rn$, $t\le Tn$, $k\ge Mn-M+1$. First block: $\prod_{i\le n}(3+r/A_i)\le(r+3)3^{n-1}\binom{n-1+Un}{n-1}\le(r+3)[3(U+1)^{U+1}/U^U]^n$. Blocks $1\le j<T$: $A_i\ge3jn+1$; for $j\ge750$, $2A_i\ge6jn\ge4500n>r$ and (2) gives $5A_i\ge(36j-18T-1)n+r$ ($n\ge18$), with $d_j=36j-19981>0$ (true for $j\ge556$); $r/A_i\le5R/(d_j+R)$ by monotonicity. Padding with factors $\ge1$ is legitimate. $2^k\le(r+3)Q^n<2^{2n-M+1}2^{(M-2)n}=2^{Mn-M+1}\le2^k$.
     - computation relied on: `companion_successor_bound.py` verifies $Q<2^{2998}$ (re-run identical). **Independently reproduced** in `companion_certs.py` with exact fractions: $Q<2^{2998}$ true (and $Q<2^{2997}$ false, so the slack is under one bit of the two available); $3600\cdot2000+3\le2^{1001}$ trivially.
     - Lean: `cycle_odd_multiplier_identity` (`CompanionRank.lean:214`) formalizes the multiplier identity; `companion_rank_choose_bound` :556 formalizes the older binomial bound. The theorem $5r>6k$ and the certificate are not in Lean ("No new Lean theorem in this pass").
     - status: Conditional (non-kernel-checked exact computation $Q<2^{2998}$; re-run and independently reproduced; otherwise a complete paper proof).
  4. *Frequency of a hypothetical integer cycle.* A nontrivial positive integer cycle of the shortened map has minimum $>1000$ and odd count $s$ with $100s>63k$; its companion has $100t<37k$.
     - kind: proved in the note (small computation).
     - proof check: $2^k=\prod_{\rm odd}(3+1/x)\le(3+1/m)^s$; if $100s\le63k$ then $2^{100k}\le(3001/1000)^{63k}<2^{100k}$. $3001^{63}<2^{100}1000^{63}$ recomputed; seeds $1..1000$ reach 1 (script; trivially true). The passage from $s$ to $t=k-s$ for the companion uses the companion framework (complementary parity), which is Lean-backed: `complementary_cycleOddCount` (`CompanionRank.lean:728`).
     - computation relied on: `companion_successor_bound.py` (re-run identical; "maximum 113 shortened steps").
     - Lean: `integer_cycle_frequency` (`CompanionRank.lean:780`) proves only the weaker $5k<8s$ under minimum $\ge32$; the $63/100$ refinement is not in Lean.
     - status: Partial (Lean has the complement count and a weaker frequency; the $63/100$ step is an elementary paper argument that I verified).
  5. *Application.* Under the external premise $53k>11550000000000$ (Hercher's Corollary 29 with Bařina's verification, as imported in Companion-period-bound), any hypothetical nontrivial positive integer cycle has reduced companion denominator $r>261{,}500{,}000{,}000$.
     - kind: proved in the note, conditional.
     - proof check: premise gives $k>2.17\cdot10^{11}\ge6\cdot10^6$; $r>6k/5>6\cdot11550000000000/(5\cdot53)=261{,}509{,}433{,}962.3$ (recomputed). Requires that the companion is a positive primitive-period $T_r$-cycle with $\gcd(r,6)=1$ and the same period; this comes from the companion framework (partly Lean: `cycle_odd_state_coprime_six`, `companion_denominator_gt_245b_of_integer_cycle` at `CompanionRank.lean:836` for the older 245-billion bound with Hercher as an explicit hypothesis), not from this note.
     - computation relied on: one integer comparison (reproduced).
     - Lean: none found for the 261.5-billion bound.
     - status: Conditional (Hercher Cor. 29 + Bařina, not checked; the certificate of item 3; the companion framework of Companion-period-bound, not audited here).
  6. *Experiment log.* 18,034 primitive-period returns among marked words of length 3..16, 77,611 successor checks, 25,442 flow checks, 481 encountered cycles for $r\le500$, etc.
     - kind: computational result. Re-run: identical output. The note correctly says these samples "do not empirically test the long-period theorem".
     - Lean: none. status: Heuristic (supporting evidence only).
  7. *Next step / prior art.* Coset-sensitive flow, two-step exits, novelty not established.
     - kind: open question / remark. status: Heuristic.
- **Manuscript versus note:** the manuscript statement at 913 matches the note in hypotheses ($100t\le37k$, $k\ge6000000$, primitive period), constants ($n=\lceil k/3000\rceil$, $3600n$, $1110n$, $Q<2^{2998}$, $n\ge2000$, "remaining 1,109 block factors") and conclusion; it correctly labels the result "a paper proof plus a fixed finite arithmetic check" and the 261.5-billion figure as depending on "the same imported external period premise". No difference found.
- **Verdict for the note:** no Gap or False item. The theorem is a correct paper proof resting on one exact inequality that I reproduced independently; the numerical application is Conditional on Hercher/Bařina and on the companion framework.

## Companion-coset-collision.md (112 lines)

- **What the note is:** proof note with an exact finite certificate and an experiment log: coset-restricted version of the flow inequality plus a second obstruction from pairs $a,\,4a+r$ with equal accelerated successor.
- **Cited by:** manuscript line 921 (paragraph "Coset flow and disjoint successor collisions"). Attributed: the counts $N\le cL/3+2g$, $B\ge c(L+r)/18-2g$, $J\ge c(L-r)/24-g$, the inequality $2m\le t+N-B-J$, the three rank inequalities, and "a fixed rational block-product certificate in `Companion-coset-collision.md` now proves $\rho/k>243/200$ for sufficiently large primitive periods with $10000t\le3693k$", with $Q<2^{9996}$, $(r+3)^{3g}\le2^{4n-9999}$, and the conditional bounds $r>264778301886$ (no divisor), $553627358490$ ($23\mid r$), $541068703855$ ($47\mid r$), $1131325471698$ ($1081\mid r$).
- **Claims:**
  1. *Coset counts and flow.* For a positive rational cycle with minimal period $k$, reduced denominator $r$ coprime to 6, $t>0$ odd numerators, $d\mid r$, $G=\langle2,3\rangle\le(\mathbb Z/d)^\times$, $g=|G|$ ($g=1$ for $d=1$), all numerators in one coset $C$; with $N,B$ counted inside $C$: $N\le gL/(3d)+2g$; $B\ge g(L+r)/(18d)-2g$ if $2L\ge r$; $2m\le t+N-B$; hence with $c=g/d$, $\rho=cr$, $b_i=cA_i$: $b_i\ge3i-6g$ and $5b_i\ge36i-18t+\rho-72g$ when $2A_i\ge r$.
     - kind: proved in the note.
     - proof check: re-derived. $d\mid r$ is coprime to 6, so CRT gives $2g$ classes mod $6d$ (odd, $3\nmid a$, $a\in C$) and $2g$ classes mod $12d$ with the extra condition; counts over $[1,L]$ and over a half-open interval of length $(L+r)/3$ give the two bounds. Coset invariance: $T_r$ multiplies by $2^{-1}$ or $3\cdot2^{-1}$ modulo $d$ since $d\mid r$. Algebra for both rank inequalities checked.
     - computation relied on: `experiments/companion_coset_collision.js` (exists; re-run with `node`, output identical): 1,720 threshold/coset cases checked against the CRT formulas.
     - Lean: abstract step only (`successor_region_capacity`, `SuccessorCapacity.lean:81`, $n=1$); no Lean for cosets, CRT counts or these rank bounds (Grep for `coset`, `subgroup`, `collision` in `lean/ColoredCarry/*.lean` finds nothing relevant).
     - status: Paper-only.
  2. *Collision pairs.* $U(4a+r)=U(a)$ for positive odd $a$. For $L\ge r$, the pairs $\{a,4a+r\}$ with $a\equiv r\pmod3$, $a\in C$ odd, $a\le(L-r)/4$ are disjoint, both endpoints are non-forced candidates $\le L$, their number is $J\ge g(L-r)/(24d)-g$, and $2m\le t+N-B-J$; consequently $N-B-J\le g(17L-r)/(72d)+5g$ and $17b_i\ge144i-72t+\rho-360g$ when $A_i\ge r$.
     - kind: proved in the note.
     - proof check: re-derived. $3(4a+r)+r=4(3a+r)$. $4a+r$ is odd, $\equiv2r\pmod3$ (unit, and different from the residue $r$ of first endpoints, so no number plays both roles), lies in $C$ because $4\in G$ and $d\mid r$, and is $\le L$. $3a+r\le(3L+r)/4\le L$ so $a\notin B$; $3(4a+r)+r\equiv0\pmod4$ so $4a+r\notin B$. At most one endpoint per pair is in $S$ (injectivity of $U$ on $S$). The three bounds add to $c(17L-r)/72+5g$. Example $U_{23}(5)=U_{23}(43)=19$ checked.
     - computation relied on: `companion_coset_collision.js` (re-run identical; 6,623 disjoint pairs checked).
     - Lean: none found.
     - status: Paper-only.
  3. *Theorem.* For each fixed $d$ (with $g$ as above) and every primitive period $k\ge M(n_0-1)+1$ with $10000t\le3693k$: $\rho/k>243/200$; here $M=10000$, $h=3g$, $K=\lceil12150d/g\rceil$ and $n_0\ge2h$ is any integer with $4n_0-M+1\ge0$ and $(Kn_0+3)^h\le2^{4n_0-M+1}$. Corollary: $\liminf r/k\ge243d/(200g)$ along unbounded periods with the frequency condition and the fixed divisor.
     - kind: proved in the note, modulo one fixed exact comparison.
     - proof check: every step re-derived ($T=3693$, $R=12150=9U$, $U=1350$): first $h$ factors $\le r+3$; $b_{h+l}\ge3l+3g\ge3l$; block 0 by the binomial bound; block $j$: $b_i\ge3jn$; if $6j\ge R$ then $2A_i\ge r$ and $5b_i\ge(36j-18T)n+\rho$ (the $+108g+36-72g$ slack is nonnegative); if $D_j=36j-18T\ge4R$ then $b_i\ge\rho$ and $17b_i\ge4D_jn+\rho$ ($432g-360g+144\ge0$). Induction on $n$: $((K(n+1)+3)/(Kn+3))^h\le(1+1/n)^h\le e^{1/2}<2$ for $n\ge2h$ while the right side grows by 16. Final chain $2^k\le(r+3)^hQ^n<2^{Mn-M+1}\le2^k$.
     - computation relied on: `companion_coset_collision.js` verifies $Q<2^{9996}$ with BigInt (re-run identical). **Independently reproduced** in `companion_certs.py`: $Q<2^{9996}$ true; 496 block factors lowered by the collision bound; $Q_{\rm without}>2^{9996}$ true.
     - Lean: none found.
     - status: Conditional (non-kernel-checked exact computation $Q<2^{9996}$; re-run and independently reproduced; otherwise a complete paper proof).
  4. *Conditional table.* With $3001^{6307}<2^{10000}1000^{6307}$ (so $10000t<3693k$ for the companion of an integer cycle with minimum $>1000$) and the external premise $53k>11550000000000$: $r>\lfloor243d\cdot11550000000000/(200g\cdot53)\rfloor$, i.e. excluded $r\le$ 264778301886 ($d=1$), 330972877358 (5), 308908018867 (7), 553627358490 (23), 541068703855 (47), 536911556603 (73), 1131325471698 (1081), the last six only under $d\mid r$.
     - kind: proved in the note, conditional.
     - proof check: power comparison recomputed; group orders $g=1,4,6,11,23,36,253$ recomputed; all seven table values recomputed; thresholds $k\ge M(n_0-1)+1\le1.2\cdot10^8$ are far below the premise $k>2.17\cdot10^{11}$. Minor: for $d=1081$ the note lists $n_0=12000$; my search finds $n_0=9000$ already satisfies the inequality; any valid $n_0$ is acceptable, so this is harmless.
     - computation relied on: `companion_coset_collision.js` (re-run identical); table independently reproduced.
     - Lean: none found.
     - status: Conditional (Hercher Cor. 29 + Bařina; certificate of item 3; companion framework; rows $d>1$ additionally assume $d\mid r$, which nothing proves).
  5. *Experiment log.* 2,800 sampled words → 2,601 qualifying primitive marked cycles, 51,617 comparisons, no individual rank improved numerically; "496-block improvement is a fixed arithmetic comparison".
     - kind: computational result; re-run identical. status: Heuristic (evidence; the note states its limits accurately).
  6. *Next steps.* Collision chains, Lean formalization, "subgroup restriction imposed by full original integrality remains unknown".
     - kind: open question. status: Heuristic.
- **Manuscript versus note:** all formulas and constants agree. The manuscript's phrase "$r>264778301886$ unconditionally in the divisor" means "without assuming a divisor"; it is still conditional on the external period premise, which the same sentence says ("Using the previous external premise"). The manuscript says "for sufficiently large primitive periods … beyond an explicit divisor-dependent threshold", consistent with item 3. No difference found.
- **Verdict for the note:** no Gap or False item. Correct paper proofs plus one exact comparison that I reproduced; numerical bounds Conditional on Hercher/Bařina and, for $d>1$, on an unproved divisibility hypothesis that the note and manuscript both flag.

## Companion-chain-capacity.md (152 lines)

- **What the note is:** proof note with an exact finite certificate and experiment log: complete description of the fibres of the accelerated odd successor on a coset candidate set, exact image counts, piecewise-linear envelopes, and a block-product bound $\rho/k>1223/1000$.
- **Cited by:** manuscript line 925 (the paragraph "Full successor-chain capacity" at 923 states the exact identities; line 925 attributes to the note the majorants $\rho G_*(L/r)+4g$ and $\rho F_*(L/r)+8g$, the certificate $2^k\le(r+3)^{4g}Q^n$ with $M=100000$, exact $Q<2^{99990}$, the theorem $\rho/k>1223/1000$ for $10000t\le3693k$ beyond a threshold ($k\ge1099900001$ at $d=1$), "the $v=2$ class improves 7,372 block factors", and conditional bounds $r>266521698113$, $557272641509$ ($23\mid r$), $544631296144$ ($47\mid r$), $1138774528301$ ($1081\mid r$)).
- **Claims:**
  1. *Collision classes.* For $r>0$ coprime to 6, $d\mid r$, coset $C$ of $G=\langle2,3\rangle$ mod $d$, $A_L=\{1\le a\le L:\gcd(a,6)=1,\ a\bmod d\in C\}$, $f(a)=4a+r$: for $a<b$ in $A_L$, $U(a)=U(b)$ iff $b=f^j(a)$ for some $j\ge1$; adjacent admissible members of a class are exactly $a\to4a+r$ ($a\equiv r\bmod3$, $4a+r\le L$) and $a\to16a+5r$ ($a\equiv2r\bmod3$, $16a+5r\le L$); with $E_1,E_2$ the numbers of such edges, $|U(A_L)|=N-E_1-E_2$.
     - kind: proved in the note.
     - proof check: re-derived. $3b+r=2^e(3a+r)$, $e>0$; mod 3 gives $2^e\equiv1$, $e=2j$, $b=4^ja+(4^j-1)r/3=f^j(a)$. $f(a)\equiv a+r\pmod3$, so exactly one of three consecutive iterates is divisible by 3; $f^2(a)=16a+5r$. Iterates stay odd and in $C$ ($4\in G$, $d\mid r$). Paths are increasing, so no intermediate member can exceed $L$; classes = paths; vertices minus edges gives the count. $E_1$ ($E_2$) is the count of $g$ classes mod $6d$ in $(0,(L-r)/4]$ (resp. $(0,(L-5r)/16]$). Example chain $1,5,21,85,341$ for $r=1$ checked.
     - computation relied on: `experiments/companion_chain_capacity.js` (exists; re-run with `node`, 3 s, output identical): 2,914 threshold/coset cases, identities (1)–(2) against brute force.
     - Lean: `successor_distinct_capacity` (`lean/ColoredCarry/SuccessorCapacity.lean:56`) is only the abstract consequence $|S\cap A|\le|f(A)|$; the fibre description and identity (1) are not in Lean.
     - status: Paper-only.
  2. *Internal image and flow.* With $B_v$ = number of $a\in A_L$ with $v_2(3a+r)=v$ and $U(a)>L$ (the count of $2g$ classes mod $3\cdot2^{v+1}d$ in $(\max(0,(2^vL-r)/3),L]$) and $B=\sum_vB_v$: every exiting candidate is a singleton class, $|U(A_L)\cap[1,L]|=N-E_1-E_2-B$, and for a positive rational cycle with reduced denominator $r$, primitive period, $t$ odd states, $m=|S\cap[1,L]|$: $m\le N-E_1-E_2$ and $2m\le t+N-E_1-E_2-B$.
     - kind: proved in the note.
     - proof check: re-derived. A class with two members in $A_L$ has a lower member with $4a+r\le L$, so $U(a)\le(3a+r)/2\le(3L+r)/8<L$. The $m$ successors of selected low states are distinct elements of $U(A_L)$, at most $t-m$ of them above $L$.
     - computation relied on: as item 1 (re-run identical); 995 sampled primitive marked cycles, 14,672 thresholds.
     - Lean: `successor_region_capacity` (`SuccessorCapacity.lean:81`) with $n=1$ gives the abstract $2|S\cap A|\le|S|+|A\cap f(A)|$; the exact counts are not in Lean.
     - status: Partial (Lean: abstract inequalities only; exact counts are a correct paper proof).
  3. *Envelopes.* $N\le cL/3+2g$, $E_1\ge c\max(L-r,0)/24-g$, $E_2\ge c\max(L-5r,0)/96-g$, $B_v\ge\frac{c}{3\cdot2^v}\min(L,\max(0,(r+(3-2^v)L)/3))-2g$; with the stated piecewise-linear $G_*,F_*$ and $x=L/r$: $N-E_1-E_2\le\rho G_*(x)+4g$ and $N-E_1-E_2-B\le\rho F_*(x)+8g$; hence $i\le\rho G_*(x_i)+4g$, $2i\le t+\rho F_*(x_i)+8g$.
     - kind: proved in the note.
     - proof check: all eight branches re-derived by hand: $G_*$: $x/3$; $x/3-(x-1)/24=(7x+1)/24$; minus $(x-5)/96$ gives $(27x+9)/96$. $B_1$ contributes $x/6$ ($x\le1/2$) or $(1+x)/18$; $B_2$ contributes $x/12$ ($x\le1/4$), $(1-x)/36$ ($1/4\le x\le1$), $0$ ($x\ge1$); subtracting gives $x/12$, $(7x-1)/36$, $(11x-3)/36$, $(17x-1)/72$, $(65x+11)/288$. Error terms $2g+g+g=4g$ and $+2g+2g=8g$. Continuity at breakpoints and inverse round-trips confirmed numerically in `companion_certs.py`.
     - computation relied on: none needed; sampled checks in the script (re-run identical).
     - Lean: none found.
     - status: Paper-only.
  4. *Theorem.* For fixed $d,g$: if $10000t\le3693k$ and the primitive period $k\ge M(n_0-1)+1$ ($M=100000$, $h=4g$, $K=\lceil122300d/g\rceil$, $n_0\ge2h$ with $(Kn_0+3)^h\le2^{10n_0-M+1}$), then $\rho/k=rg/(kd)>1223/1000$. For $d=1$: $k\ge1{,}099{,}900{,}001$.
     - kind: proved in the note, modulo one fixed exact comparison.
     - proof check: re-derived: $\rho\le Rn\le9Un$ ($R=122300$, $9U=122301$), $t\le Tn$ ($T=36930$); $cA_{h+l}\ge3l+6g$; for rank $i\ge h+jn+1$: $\rho G_*(x_i)\ge i-4g\ge jn+1$ so $G_*(x_i)\ge j/R$; $\rho F_*(x_i)\ge2i-t-8g\ge(2j-T)n$ so $F_*(x_i)\ge\max(0,2j-T)/R$; monotone inverses give $x_i\ge x_j^*$. Final chain with $Q<2^{M-10}$ and $(r+3)^h\le2^{10n-M+1}$. $M(11000-1)+1=1099900001$.
     - computation relied on: `companion_chain_capacity.js` verifies $Q<2^{99990}$ with BigInt (re-run identical). **Independently reproduced** in `companion_certs.py`: $Q<2^{99990}$ true; 7,372 block ratios improved by the $v=2$ term; largest $x_j^*=1.3377\le5$ (so the $E_2$ branch and the $x\ge5$ branches are indeed unused); the $v=1$-only envelope gives a product $>2^{99990}$; $n_0=11000$ ($22000$ for $d=1081$).
     - Lean: none found.
     - status: Conditional (non-kernel-checked exact computation $Q<2^{99990}$; re-run and independently reproduced; otherwise complete paper proof).
  5. *Conditional table.* Under $10000t<3693k$ (from $3001^{6307}<2^{10000}1000^{6307}$ and seeds $\le1000$) and the external premise $53k>11550000000000$: excluded $r\le\lfloor1223d\cdot11550000000000/(1000g\cdot53)\rfloor$ = 266521698113 ($d=1$), 333152122641 (5), 310941981132 (7), 557272641509 (23), 544631296144 (47), 540446776729 (73), 1138774528301 (1081); rows $d>1$ require $d\mid r$.
     - kind: proved, conditional. proof check: all seven values recomputed; thresholds below the premise.
     - computation relied on: re-run identical; independently reproduced.
     - Lean: none found.
     - status: Conditional (Hercher Cor. 29 + Bařina; item 4's certificate; companion framework; $d\mid r$ unproved for rows $d>1$).
  6. *Experiment log and proposal.* 2,914 threshold cases; 1,050 words → 995 qualifying cycles; "whether the entire induced directed graph … yields stronger multi-step capacity bounds … is a proposal".
     - kind: computational result / open question; re-run identical. status: Heuristic.
- **Manuscript versus note:** identical statements (fibres, edges, both identities, $B_v$ classes, envelopes, constants, table values, the remark that the chain edges "do not enter the evaluated block lower ratios above the $L/r=5$ breakpoint"). The manuscript adds "These identities count candidate images, not realizable cycles", matching the note. No difference found.
- **Verdict for the note:** no Gap or False item. The combinatorial identities and envelopes are correct; the theorem rests on one exact comparison that I reproduced; numerical bounds are Conditional on Hercher/Bařina.

## Companion-multistep-capacity.md (137 lines)

- **What the note is:** proof note with an exact computed certificate: scale-uniform bound on the $n$-step successor region $P_n$ by inverse-word intervals and residues, a large-valuation tail, and a block-product bound $\rho/k>5/4$.
- **Cited by:** manuscript line 931 (paragraph "Scale-uniform multi-step endpoint capacity"). Attributed: the inverse-word characterization, the bound $|P_n|\le\rho(D_{n,V}(X)+n(3X+1)/(3\cdot2^{V+1}))+g(M_{n,V}(X)+2n)$, and "exact envelopes at depths two and three, cutoff eight, on the 300-point rational grid improve the block-product certificate to $Q<2^{19990}$ for block scale $M=20000$ and the contrary assumption $\rho\le5k/4$", giving $\rho/k>5/4$ for large primitive periods with $10000t\le3693k$ ($k\ge87980001$ at $d=1$), 1551 improved blocks, and $r>272405660377$ generally, $569575471698$ ($23\mid r$), $1163915094339$ ($1081\mid r$).
- **Claims:**
  1. *Exact truncated regions.* For the region $A(X)$ (positive odd $a\le rX$, $3\nmid a$, $a\bmod d\in C$), depth $n\ge1$ and valuation cutoff $V\ge1$: an endpoint $y$ lies in $P_n^{(V)}$ iff for some reverse word $(v_1,\dots,v_n)\in[1,V]^n$, with $A_j=2^{v_j}A_{j-1}$, $B_j=2^{v_j}B_{j-1}+3^{j-1}$: $y/r\in I_w=(\max(0,B_j/A_j),\ \min(X,(B_j+3^jX)/A_j)]$ and $A_nz-B_n\equiv3^nu\pmod{3^{n+1}}$ for $u\in\{1,2\}$, $z=yr^{-1}$; consequently $|P_n^{(V)}|\le\rho D_{n,V}(X)+gM_{n,V}(X)$ after merging intervals per residue $z$.
     - kind: proved in the note.
     - proof check: re-derived: $x_1=(2^{v_1}x-1)/3$ and the recursion for $(A_j,B_j)$; $B_n-(A_n/A_j)B_j=\sum_{i>j}(A_n/A_i)3^{i-1}\equiv0\pmod{3^j}$ gives intermediate integrality; $A_jy-rB_j$ is odd ($A_j$ even, $B_j$ odd, $r$ odd), so predecessors are odd and the prescribed valuations are exact; intermediate three-unit property from $2^va-r=3a'$; coset preserved; one odd class mod $2\cdot3^{n+1}d$ per (residue $z$, coset residue), each contributing at most $r\,\mathrm{len}/(2qd)+1$ per merged interval.
     - computation relied on: `experiments/companion_multistep.py` (exists; re-run, 20 s, output identical): `direct_checks` compares the predicted set and the exact CRT count with brute-force endpoint sets (810 depth checks at each of the cutoffs 8 and 2).
     - Lean: none found for the inverse-word lemma (the note says so).
     - status: Paper-only.
  2. *Tail.* $|P_n|\le\rho C_{n,V}(X)+gE_{n,V}(X)$ with $C_{n,V}=D_{n,V}+n(3X+1)/(3\cdot2^{V+1})$, $E_{n,V}=M_{n,V}+2n$.
     - kind: proved in the note.
     - proof check: a step with valuation $>V$ lands at a state $\le r(3X+1)/2^{V+1}$; for a fixed position that state determines the endpoint; the coset count of such states is $\le\rho(3X+1)/(3\cdot2^{V+1})+2g$; union over $n$ positions. Correct.
     - computation relied on: as item 1 (584 cases with strict tails at cutoff 2 exercise the bound).
     - Lean: none found.
     - status: Paper-only.
  3. *Capacity inequality.* For a primitive positive rational cycle, $(n+1)m\le nt+|P_n|$ with $m$ the number of odd numerators in $A(X)$.
     - kind: proved (Lean, abstract form).
     - proof check: source read: `successorRegion` (`lean/ColoredCarry/SuccessorCapacity.lean:13`), `successor_region_capacity` (:81): for a finite set $S$, a map $f$ injective on $S$ with $f(S)\subseteq S$, and any finite $A$: $(n+1)|S\cap A|\le n|S|+|\mathrm{successorRegion}\,f\,A\,n|$. This is exactly the abstract statement; instantiating $f=U$, $S$ = odd numerators is immediate but is not itself a Lean theorem.
     - computation relied on: none.
     - Lean: as above.
     - status: Verified (abstract finite-set statement; not compiled by me).
  4. *Theorem.* Fix $d,g$. For primitive period $k\ge M(N_0-1)+1$ with $10000t\le3693k$: $\rho/k>5/4$ ($M=20000$, $T=7386$, $R=25000$, $V=8$, $U=2778$, $h=249g$, grid $X\in\{1/100,\dots,300/100\}$, depths 2 and 3; $N_0\ge2h$ with $(KN_0+3)^h\le2^{10N_0-M+1}$, $K=\lceil Rd/g\rceil$). For $d=1$, $k\ge87{,}980{,}001$.
     - kind: proved in the note, modulo a computed certificate.
     - proof check: re-derived: if $x_i\le X$ then $m\ge i$ in $A(X)$ and $(n+1)i\le nTN+RN\,C_{n,8}(X)+gE_{n,8}(X)$; with $i\ge h+jN+1$ and $(n+1)h\ge gE$ this forces $C_{n,8}(X)>((n+1)j-nT)/R$; so a grid point with $C_{n,8}(X)<((n+1)j-nT)/R$ is a strict lower bound for $x_i$. I read `companion_multistep.py` line by line: `envelope` returns exactly $(C_{n,V},E_{n,V})$; the "maximum errors 130 and 994" are the values of $E$ (not $M$), so $h_0=\max(4,\lceil E/(n+1)\rceil)=249$ gives $3\cdot249\ge130$ and $4\cdot249=996\ge994$ (tight but valid); the grid values are asserted nondecreasing; `bisect_left` selects the largest grid point with **strict** inequality; the script asserts $Q<2^{19990}$ and $Q_{\rm old}>2^{20000}$ with integer arithmetic. $N_0=4400$ for $d=1$ gives $20000\cdot4399+1=87980001$.
     - computation relied on: `companion_multistep.py` (re-run identical: errors 130/994, 1551 improved blocks, 1170 by depth 3). I did **not** re-implement the interval-union envelope computation independently; I verified the script's logic against the proof and its small-case brute-force comparison.
     - Lean: abstract step only (item 3).
     - status: Conditional (non-kernel-checked exact computation of the depth-2/3 envelopes and of $Q<2^{19990}$; re-run identical, not independently re-implemented).
  5. *Conditional table.* Excluded $r\le\lfloor5d\cdot11550000000000/(4g\cdot53)\rfloor$: 272405660377 ($d=1$, $k\ge87980001$), 340507075471 (5), 317806603773 (7), 569575471698 (23), 556655045118 (47), 552378144654 (73), 1163915094339 (1081).
     - kind: proved, conditional. proof check: the $d=1$, 23 and 1081 values recomputed by hand from the formula with $g=1,11,253$; the other rows are from the re-run script.
     - computation relied on: `companion_multistep.py` (re-run identical).
     - Lean: none found.
     - status: Conditional (Hercher Cor. 29 + Bařina; item 4; companion framework; $d\mid r$ for rows $d>1$).
  6. *Experiment log / next direction.* 270 regions × 3 depths × 2 cutoffs; "The principal outstanding problem is not a better lower-bound constant".
     - kind: computational result / remark; re-run identical. status: Heuristic.
- **Manuscript versus note:** agreement on the formula, parameters, threshold, improvement counts and values. The manuscript's "is now kernel-verified in `SuccessorCapacity.lean`" refers correctly to the abstract inequality only and says "The arithmetic interval and product proofs remain unformalized." No difference found.
- **Verdict for the note:** no Gap or False item. Items 1–2 are correct paper proofs; the theorem is Conditional on a computed certificate that I re-ran and whose code I checked against the proof, but did not re-implement.

## Companion-exit-tree-packing.md (61 lines)

- **What the note is:** proof note with executed finite experiments: a path-packing bound on the number of low states of a cycle in the functional graph of the accelerated successor, a weighted dynamic-programming version, and the general $n$-step capacity inequality.
- **Cited by:** manuscript line 940 (paragraph "Exit-tree packing and weighted capacity", 933–940). Attributed: $m\le\sum_{j\le\min(q,b)}h_j$ for $m<t$, exactness for the relaxed problem, the example $r=25,d=5,L=550,t=100$ (old capacity 99, packing 58), the weighted inequality $2^k\le\beta^tP(m,q)$, the inequality $(n+1)m\le nt+|P_n(A)|$, experiments over 685 graphs, 130,848 subsets and 1,533 thresholds, and "No new uniform asymptotic bound is asserted".
- **Claims:**
  1. *Exit-tree capacity.* For the region $A=A(L)$ and the graph $a\to U(a)$ on $A$, with exit-tree heights $h_1\ge\dots\ge h_b$: if $U$ permutes the $t$ odd states of a single primitive cycle $S$ and $m=|S\cap A|<t$, $q=t-m$, then $m\le H(q)=\sum_{j\le\min(q,b)}h_j$.
     - kind: proved in the note.
     - proof check: followed. Every selected low state exits (single cycle with a high state); selected vertices in one exit tree lie on one path (two incomparable selected vertices would merge at a vertex with two selected predecessors, contradicting injectivity) and that path is forward-closed down to the root; at most $q$ roots because their successors are distinct high states. The hypothesis $m<t$ is used and necessary, as the note says.
     - computation relied on: `experiments/companion_exit_tree_packing.js` (exists; re-run with `node`, output identical): 685 graphs, 34,537 comparisons, 1,533 actual thresholds.
     - Lean: none found for the forest argument.
     - status: Paper-only.
  2. *Exactness for the relaxed problem and dominance.* Every cardinality $0\le m\le H(q)$ is realized by a set that is forward-closed in $A$, eventually exiting, $U$-injective and uses at most $q$ roots; the packing test implies both older tests $m\le|U(A)|$ and $2m\le t+|U(A)\cap A|$.
     - kind: proved in the note.
     - proof check: ending segments of longest paths in distinct trees; distinct roots have distinct outside successors because exiting fibres are singletons (Companion-chain-capacity item 2, verified above). Dominance: at most $q$ of the $m$ distinct images are outside $A$. Correct. This is a statement about the relaxation, not about cycles.
     - computation relied on: script (130,848 subsets of 72 small graphs, brute force; re-run identical).
     - Lean: none found.
     - status: Paper-only.
  3. *Example.* $r=25$, $d=5$, $L=550$, $t=100$: $N=146$, $D=125$, $I=99$, 26 exit roots, 63 exit-reaching vertices, heights summing to 58; old capacity 99, packing capacity 58.
     - kind: computational result.
     - proof check: **independently reproduced** in `examples.py`: $N=146$, $D=125$, $I=99$, 26 roots, 63 exit-reaching vertices, height sum 58 (maximum height 12), old capacity 99, packing capacity 58.
     - computation relied on: repository script (re-run identical) and my own enumeration.
     - Lean: none.
     - status: Conditional (non-kernel-checked small enumeration; independently reproduced).
  4. *Weighted relaxation.* With $\beta=3+r/L$, $w(a)=(3+r/a)/\beta$: if $m<t$, $2^k\le\beta^tP(m,q)$ where $P(m,q)$ is the maximum weight product over relaxed feasible sets, computed exactly by a knapsack-type dynamic program over roots; it is never weaker than the unconstrained smallest-candidate product. Example $r=7$, cycle $5\to11$, $L=5$: $w(1)=25/11$ but $\{1\}$ is not forward-closed; the feasible maximum is 1.
     - kind: proved in the note.
     - proof check: followed: high states have factor $<\beta$, low states $w\ge1$; feasible sets are exactly unions, over at most $q$ roots, of one directed path ending at each chosen root; for a given root and length the DP keeps the best product over paths of that length ending at the root, so it optimizes over all relaxed sets. $r=7$ example recomputed ($T_7$: $5\to11\to20\to10\to5$, $k=4$; $U_7(1)=5$; $w(1)=10/(22/5)=25/11$).
     - computation relied on: script (3,132 DP values against brute force; re-run identical).
     - Lean: none found.
     - status: Paper-only.
  5. *General consecutive-state bound.* For a finite closed set $S$ with $f$ injective on $S$ and any region $A$: $(n+1)m\le nt+|P_n(A)|$ for every $n\ge0$.
     - kind: proved (Lean).
     - proof check: paper induction $|P_{n+1}(B)|\ge m+|P_n(B)|-t$ followed; Lean source read.
     - computation relied on: none.
     - Lean: `successor_region_capacity` (`lean/ColoredCarry/SuccessorCapacity.lean:81`), with `successor_region_mono` (:30) and `successor_distinct_capacity` (:56). Same statement. The note calls the module a "candidate" pending CI; later notes report the CI result, which I cannot check.
     - status: Verified (not compiled by me).
  6. *Scope.* "No new all-period asymptotic estimate is claimed"; question whether $H(q)$ admits coset-uniform estimates.
     - kind: open question. status: Heuristic.
- **Manuscript versus note:** the mathematical statements agree. **Wording disagreement inside the manuscript:** line 940 ends "the preceding 266.52-billion lower bound remains the strongest one in this manuscript", but the paragraph at line 931, which precedes it, states the stronger conditional bound $r>272405660377$ (Companion-multistep-capacity). The exit-tree note itself only says the Companion-chain-capacity bound "is unchanged", which was accurate when written. The manuscript sentence should refer to the 272.4-billion bound (Finite-companion-height.md does: "the 272.4-billion result"). This is an editorial inconsistency, not a mathematical error. Also, line 940 calls the Lean module "candidate" while line 931 calls the same inequality "kernel-verified".
- **Verdict for the note:** no Gap or False item. All four combinatorial statements are correct; the example was reproduced independently.

## Finite-companion-height.md (127 lines)

- **What the note is:** proof note with executed finite checks: transfer of distinctness from an integer trajectory to a complementary-parity rational candidate, a height budget, a uniform exclusion test, and a group-order lower bound for companion cycles.
- **Cited by:** manuscript line 974 (paragraph 968–974, "Finite complementary height budgets and full-modulus group capacity"). Attributed: the distinctness transfer with $L\ge N-1+b$, $2^b>W$; $2s-N\le H_q(a_0)+E_{\rm small}$ and $2s-N\le H_q(a_0)+(q/d)|G_d|$; $2^{2N}\le x_0^23^{2s}(s+1)$ and the comparison test; the 837799 example; the necessity of the suffix ($2^m-1$); $|G_r|\ge k-2t$, $|G_r|\ge2(k-2t)$ if $-1\in G_r$; conditional $|G_r|>56965471698$ (resp. $113930943396$); "The abstract budget and finite parity transfer have candidate Lean formalizations; the full argument is not yet kernel-verified."
- **Claims:**
  1. *Distinctness transfer.* If $x_0,\dots,x_{N-1}$ (positive integer trajectory of $T_1$) are distinct, $W_N$ their width, $2^{b_N}>W_N$, and a numerator trajectory $a_i=T_q^i(a_0)$ ($q$ positive odd) has complementary parity for $i<L$ with $L\ge N-1+b_N$, then $a_0,\dots,a_{N-1}$ are distinct. Sufficient: $L\ge2N+\lceil\log_2x_0\rceil$. The suffix cannot be dropped ($x_0=2^m-1$, $a_0=0$, $q=1$).
     - kind: proved in the note.
     - proof check: followed: $a_i=a_j$ ($i<j<N$) gives equal parity tails, hence $x_i,x_j$ agree in $L-j\ge b_N$ parity digits, so $2^{b_N}\mid x_i-x_j$, contradicting $0<|x_i-x_j|\le W_N<2^{b_N}$. $x_i\le2^ix_0$ gives $b_N\le N-1+b$. Counterexample: $x_i+1=3^i2^{m-i}$, first $m$ states odd and distinct; $T_1(0)=0$.
     - computation relied on: `experiments/finite_companion_height.js` (exists; re-run with `node`, output identical).
     - Lean: `complementary_repeat_transfers_in_window` (`lean/ColoredCarry/FiniteHeight.lean:55`) and `scalar_parity_prefix_eq_of_small_diff` (:22). The Lean theorem is the same implication in contrapositive, window form (a repeat of the companion at $i\le j$ with $j+n\le L$ and $|x_i-x_j|<2^n$ forces $x_i=x_j$); the packaging with $W_N$ and "first $N$ distinct" is a trivial corollary not stated in Lean.
     - status: Verified (core implication; not compiled by me; the corollary form is a one-line paper step).
  2. *Height budget.* With $H_q(a)=\min\{h\ge0:|a|\le2^hq\}$: $H_q(a/2)=\max(0,H_q(a)-1)$; $H_q(T_q(a))\le H_q(a)+1$ at odd steps; hence over $N$ complementary steps with $s$ odd original states: $2s-N\le H_q(a_0)+E_{\rm small}$; with distinct companions $E_{\rm small}\le q$; if $\gcd(a_0,q)=1$, $d\mid q$, $\gcd(d,6)=1$: $2s-N\le H_q(a_0)+(q/d)|G_d|$.
     - kind: proved in the note.
     - proof check: re-derived: $|(3a+q)/2|\le2\max(q,|a|)$; even steps from height $\ge1$ lower the height by exactly one; summing gives $E_{\rm large}\le N-s+H_q(a_0)$. There are exactly $q$ even integers in $[-q,q]$, forming a complete residue system mod $q$; each class mod $d$ occurs $q/d$ times; the trajectory stays in the coset $a_0G_d$ because $d\mid q$.
     - computation relied on: script: 12,816 local height checks, 8,283 coset-box counts (re-run identical).
     - Lean: `finite_height_budget` (`FiniteHeight.lean:83`) proves only the abstract summation from an assumed local inequality $H(i+1)+1\le H(i)+2O(i)+B(i)$; the definition of $H_q$, the local inequalities, the box count and the coset count are not in Lean (the note says exactly this).
     - status: Partial (Lean: abstract summation only).
  3. *Clock variant.* If $q=3^er$ reduced, $\gcd(r,6)=1$, and $\tau$ is the index just after the $e$-th original even step, then for any distinct original segment of $N$ states starting at $\tau$ with $s_\tau$ odd states and a sufficient complementary suffix: $|G_r|\ge2s_\tau-N-H_q(a_0)-e$.
     - kind: asserted with a proof sketch relying on the denominator-clock result.
     - proof check: given the clock statement (reduced denominator equals $r$ at $\tau$), the height in the reduced normalization equals the unreduced one and has risen by at most $e$; then item 2 with $d=q=r$. The clock statement is in a note outside this batch (Lean file `DenominatorClock.lean` exists with step lemmas at lines 17–37; I did not audit whether they amount to the full clock claim).
     - computation relied on: script (2,013,264 clock steps; re-run identical).
     - Lean: partial ingredients only (`DenominatorClock.lean:17–37`).
     - status: Conditional (the exact denominator-clock theorem from a note not audited here).
  4. *Rank product.* For a positive integer trajectory whose first $N$ states are distinct with $s$ odd states: $2^{2N}\le x_0^2\,3^{2s}(s+1)$.
     - kind: proved in the note.
     - proof check: $x_N\ge1$ gives $2^N\le x_0\prod(3+1/u_i)$, $u_i\ge2i-1$; $((6j+4)/(6j+3))^2\le(j+2)/(j+1)$ because the difference of cross products is $24j^2+17j+2$ (re-expanded by hand); telescoping.
     - computation relied on: script: 10,000 rank-factor comparisons.
     - Lean: `distinct_odd_rank_square` (`FiniteHeight.lean:95`): $(j+1)(6j+4)^2\le(j+2)(6j+3)^2$. The product inequality itself is not in Lean.
     - status: Partial (Lean: the single-factor inequality only).
  5. *Uniform exclusion and growth form.* If $H_q(a_0)\le H$ and $C\le Q$, then $s\le S=\min(N,\lfloor(N+Q+H)/2\rfloor)$ and the comparison $2^{2N}>x_0^23^{2S}(S+1)$ excludes every such candidate (given a distinct prefix and sufficient suffix); and $7N\le34b+17c+27(H_q(a_0)+C)$ with $b=\lceil\log_2x_0\rceil$, $c=\lceil\log_2(N+1)\rceil$.
     - kind: proved in the note.
     - proof check: monotonicity in $s$; $3^{17}=129140163<2^{27}=134217728$; $34N\le34b+54s+17c$ and $2s\le N+H+C$.
     - computation relied on: none beyond arithmetic.
     - Lean: none found for (5)–(6).
     - status: Paper-only.
  6. *Examples.* (a) $x_0=837799$: first 320 states distinct, min 23, max 1487492288, 193 odd; $b_N=31$; 350 digits suffice; $H_q(a_0)+C\ge66$; all odd $q\le65$ with $|a_0/q|\le1$ excluded. (b) seed 27: (5) with $Q=1,H=0$ holds at $N=34$, $L=73$ suffices; with $Q=101,H=10$ it first holds at $N=464$ (conditional on such a distinct prefix).
     - kind: computational result.
     - proof check: **independently reproduced** in `examples.py`: all the 837799 numbers ($2s-N=66$); in addition a direct check of all 2,211 pairs ($q$ odd $\le65$, $|a|\le q$) shows the longest complementary prefix is 11 digits, so the exclusion is true with a large margin. Seed 27: first $N$ satisfying (5) for $(Q,H)=(1,0)$ is 34 (and $2\cdot34+5=73$); for $(101,10)$ it is 464. Note (5) is not monotone in $N$ (it fails again at $N=35$ for $Q=1$); the note only claims "holds at $N=34$" and "first holds at 464", both true.
     - computation relied on: `experiments/full_modulus_capacity.js` and `finite_companion_height.js` (exist; re-run identical).
     - Lean: none.
     - status: Conditional (non-kernel-checked small computation; independently reproduced).
  7. *Group-order obstruction.* For a positive primitive-period rational cycle with $k$ steps, $t$ odd states, reduced denominator $r$ coprime to 6, $g=|G_r|$: $k-2t\le C_+\le g$; if $r>1$ and $-1\in G_r$ then $g\ge2(k-2t)$; for $r=1$, $k>2t$ is impossible.
     - kind: proved in the note.
     - proof check: re-derived: heights return, so at most $t$ even steps have $a>r$; the other $\ge k-2t$ even states are distinct integers in $(0,r]$, units mod $r$ in one coset; $a\mapsto r-a$ is a fixed-point-free parity-reversing involution of the coset representatives when $-1\in G_r$.
     - computation relied on: `full_modulus_capacity.js` (481 encountered cycles; re-run identical).
     - Lean: none found (the note says the subgroup count is not formalized).
     - status: Paper-only.
  8. *Conditional numbers.* For the companion of a hypothetical nontrivial positive integer cycle: $|G_r|>56965471698$, and $>113930943396$ if $-1\in G_r$.
     - kind: proved, conditional. proof check: $k-2t>0.2614k$ from $10000t<3693k$; $2614\cdot11550000000000/(10000\cdot53)=56965471698.1$; both numbers recomputed.
     - computation relied on: arithmetic only.
     - Lean: none found.
     - status: Conditional (Hercher Cor. 29 + Bařina; frequency bound; companion framework).
  9. *Scope.* "It does not prove existence or nonexistence of a rational complement in general"; "Without a bound on those initial quantities, no unconditional finite exclusion … follows."
     - kind: scope statement. status: Heuristic.
- **Manuscript versus note:** agreement on every formula and number. The manuscript's Lean sentence ("candidate Lean formalizations; the full argument is not yet kernel-verified") matches the Lean source: only the abstract budget, the parity transfer and the single rank-factor inequality are present.
- **Verdict for the note:** no Gap or False item. Item 3 is Conditional on the denominator-clock result from outside the batch; the rest is correct and mostly elementary.

## Finite-certification-and-group-counterfamily.md (74 lines)

- **What the note is:** proof note with executed checks: an explicit finite number of parity digits that certifies a rational parity complement, and a family of nonintegral rational cycles showing that no linear upper bound on $|G_r|$ follows from the relaxed hypotheses.
- **Cited by:** manuscript line 979 (paragraph 976–979). Attributed: with $N=8b+6(h+C)+64$, $L=2N+\max(b,h+c_q)+1$, complementary parity for $L$ digits certifies $a/q=\Omega(x)$ and an aligned repeat before $N$; every false candidate has first mismatch index $<L$; and the counterfamily ($1/(4M)<2^k/3^s-1<1/(2M)$, minimum in $(M,4M)$, nonintegral, $r\ge2^{k-2t}>2^{k/4}$, $|G_r|\ge(\lfloor k/8\rfloor+1)(\lfloor k/16\rfloor+1)\ge k^2/128$).
- **Claims:**
  1. *Uniform certification.* Let $x\ge1$ be an integer, $a/q$ reduced with $q$ positive odd, $b=\lceil\log_2x\rceil$, $h=H_q(a)$, $c_q=\lceil\log_2q\rceil$, $C=(q/d)|G_d|$ for some $d\mid q$ with $\gcd(d,6)=1$ ($C=q$ allowed), $N=8b+6(h+C)+64$, $L=2N+\max(b,h+c_q)+1$. If the first $L$ parity digits of $x$ and $a/q$ are complementary, then $a/q=\Omega(x)$ and both trajectories repeat at the same indices $i<j<N$. Equivalently every false candidate mismatches before index $L$.
     - kind: proved in the note.
     - proof check: every step followed. If the first $N$ original states were distinct, $L\ge2N+b$ gives distinct companions and Finite-companion-height (6): $7N\le34b+17\lceil\log_2(N+1)\rceil+27(h+C)$; for $N\ge64$, $\lceil\log_2(N+1)\rceil\le\lfloor N/8\rfloor$ ($8m+8\le2^m$ for $m\ge8$); so $(39/8)N\le34b+27(h+C)$, but $(39/8)N=39b+29.25(h+C)+312$: contradiction. So $x_i=x_j$ for some $i<j<N$; $|a_l|\le2^{l+h}q$ gives $|a_i-a_j|<2^{N+h}q\le2^{N+h+c_q}$; at least $L-j\ge N+h+c_q+1$ matching digits remain, so $a_i=a_j$; determinism and injectivity of parity coding on $\mathbb Z_2$ finish.
     - computation relied on: `experiments/finite_certification_and_group_counterfamily.js` (exists; re-run with `node`, output identical): 60,130 candidates (79 true, 60,051 false).
     - Lean: `scalar_parity_prefix_eq_of_small_diff` (`lean/ColoredCarry/FiniteHeight.lean:22`, for any odd $q$) is the "small difference + matching digits ⇒ equal" step; `finite_height_budget` :83 and `distinct_odd_rank_square` :95 are abstract ingredients. The theorem itself (the choice of $N,L$ and the certification statement) is not in Lean; the note says "not kernel-verified".
     - status: Partial (Lean: ingredients only; the theorem is a complete paper proof that depends on Finite-companion-height items 1, 2, 4, 5).
  2. *Counterfamily.* For every integer $M\ge1$ there are positive rational cycles of arbitrarily large primitive period $k$ (word $1^s0^t$, $k=\lceil s\log_23\rceil$, $1/(4M)<2^k/3^s-1<1/(2M)$) with real minimum $m=(3^s-2^s)/(2^k-3^s)\in(M,4M)$, nonintegral, complementary odd count $t=k-s$ with $10000t<3693k$, and companion reduced denominator $r\ge2^{k-2t}>2^{k/4}$ with $|G_r|\ge(\lfloor k/8\rfloor+1)(\lfloor k/16\rfloor+1)\ge k^2/128$.
     - kind: proved in the note.
     - proof check: every step followed: density of $\{s\log_23\}$ gives infinitely many $s$; the periodic-point formula re-derived from $T^s(m)+1=(3/2)^s(m+1)$; $m=(1-(2/3)^s)/\varepsilon$ with $\varepsilon\in(1/(4M),1/(2M))$ and $(2/3)^s<1/2$; integrality would force $2^s\mid m+1$; single odd run ⇒ primitive word; companion point $(3^t-2^t)/(2^k-3^t)$, $r\ge D/H>2^k/3^t-1>2^{k-2t}-1$; $t<3k/8$ gives $k-2t>k/4$; $2^i3^j\le2^{k/8}3^{k/16}<2^{0.225k}<r$ are distinct residues in $G_r$. The statement is about nonintegral originals only, as the note stresses.
     - computation relied on: same script (12 explicit pairs through $s=9616$; re-run identical). Not needed for the proof.
     - Lean: none found (Grep for `counterfamily` in `lean/ColoredCarry/*.lean`: no match).
     - status: Paper-only.
  3. *Interpretation.* "no uniform linear upper bound $|G_r|=O(k)$ follows merely from positivity, a large original minimum, primitive period and the necessary odd-frequency restriction."
     - kind: consequence of item 2; correct as a statement about strategies. status: Paper-only.
- **Manuscript versus note:** exact agreement in constants and hypotheses; the manuscript repeats the caveats ("This family consists of nonintegral originals and does not refute a theorem using integrality"; "the new statements are not kernel-verified").
- **Verdict for the note:** no Gap or False item. Both theorems are correct elementary proofs.

## Run-signature-integrality.md (103 lines)

- **What the note is:** proof note with an experiment log: local congruence classes for the local minima of a cycle of $T_q$ determined by the two neighbouring run pairs, and a necessary product inequality ("sieve") using distinctness of minima.
- **Cited by:** manuscript line 987 (paragraph 981–987, "Two-sided run signatures and integrality"). Attributed: the chain equations $m_i=2^au_i-q$, $3^au_i-q=2^bm_{i+1}$; one forward class mod $F=2^{a+b+1}$; one class mod $F3^A$; two refined classes mod $J=F3^{A+1}$; the multiplier $2^k/3^s=\prod(1+q(1-(2/3)^{a_i})/m_i)$; the rank inequality; the sample result (840 words, $\ell=1001$: 436 under the ordinary product, 223 under the refined rank product, all nonintegral); "The new sieve is not kernel-verified, and no upper bound on the companion denominator or group order is obtained."
- **Claims:**
  1. *Run equations and forward class.* For a positive primitive-period cycle of $T_q$, $q$ positive and coprime to 6, with local minima $m_i$ followed by maximal odd/even runs of lengths $a_i,b_i\ge1$: $m_i=2^au_i-q$ with $u_i$ odd, $3^au_i-q=2^bm_{i+1}$, $u_i\equiv(2^b+q)3^{-a}\pmod{2^{b+1}}$, hence $m_i\equiv f\pmod{F}$, $F=2^{a+b+1}$. All cycle states are units mod 3 and the minima are distinct.
     - kind: proved in the note (classical; Simons–de Weger's chain equation generalized to $q$).
     - proof check: re-derived: $T_q^j(m)+q=(3/2)^j(m+q)$ on the odd run; the state after $j<a$ steps is $3^j2^{a-j}u-q$, odd; after $a$ steps it is $3^au-q$, even iff $u$ odd; $v_2(3^au-q)=b$ exactly iff $3^au\equiv q+2^b\pmod{2^{b+1}}$.
     - computation relied on: `experiments/run_signature_sieve.js` (exists; re-run with `node`, output identical): 1,312 CRT checks on 99 encountered generalized cycles. **Independently reproduced**: `runs.py` checks membership of every actual minimum in the forward, two-sided and refined classes on 105 generalized cycles found for $q\le150$.
     - Lean: none found (Grep `signature` in `lean/ColoredCarry/*.lean`: no match; `ValleyTrace.lean` `odd_chain` :16 and `complete_run` :28 formalize the run identity for $q=1$ in a different normalization but not these congruence classes).
     - status: Paper-only.
  2. *Two-sided and refined classes.* With $(A,B)$ the preceding run pair: $m_i\equiv-q2^{-B}\pmod{3^A}$, giving one class mod $F3^A$; and since the preceding minimum is a three-unit, $u_{i-1}\not\equiv q2^{-A}\pmod3$, giving exactly two classes mod $J=F3^{A+1}$, $m_i\equiv(3^Aj-q)2^{-B}\pmod{3^{A+1}}$ for the two allowed $j$. Necessary, not sufficient.
     - kind: proved in the note.
     - proof check: re-derived from $2^Bm_i+q=3^Au_{i-1}$ and $m_{i-1}=2^Au_{i-1}-q\not\equiv0\pmod3$. (One of the two allowed $j$ may be $0$; that is consistent with the formula.)
     - computation relied on: as item 1 (re-run identical; independently reproduced).
     - Lean: none found.
     - status: Paper-only.
  3. *Run multiplier.* $2^k/3^s=\prod_i[1+q(1-(2/3)^{a_i})/m_i]$.
     - kind: proved in the note.
     - proof check: $2^{a+b}m_{i+1}=3^am_i+q(3^a-2^a)$ from the two run equations; product around the cycle. Verified exactly on 105 actual cycles in `runs.py`.
     - computation relied on: repository script (198 identities) and my check.
     - Lean: `ValleyTrace.lean` `trace_eq` (:82) is an affine trace identity for legal block words in the $q=1$ valley normalization; not this statement. None found for the multiplier in this form.
     - status: Paper-only.
  4. *Rank test.* Grouping runs by signature $(A,B,a,b)$, with $v_1<\dots<v_p$ the $p$ smallest distinct integers $\ge\ell$ in the two refined classes of a group of size $p$: $2^k\prod3^av_j\le3^s\prod[3^av_j+q(3^a-2^a)]$ is necessary for a cycle with all minima $\ge\ell$; the five nested stages 0–4 have non-increasing upper products.
     - kind: proved in the note.
     - proof check: sorted distinct minima of a group dominate the $v_j$ componentwise; the factor is decreasing in $m$ and identical within a group; ignoring collisions between groups only weakens the test. Nesting of stages is immediate (each stage restricts the candidate set). Verified on actual cycles (`runs.py`: chain of inequalities stage 1 ≥ 2 ≥ 3 ≥ 4 ≥ target on all 105 cycles for $\ell=1$ and $\ell=$ actual minimum).
     - computation relied on: repository script (re-run identical).
     - Lean: none found.
     - status: Paper-only.
  5. *Explicit examples.* (a) $q=1$, runs $[(2,1),(1,1)]$, $k=5$, $s=3$: forward bounds 11 and 1, product $416/297>32/27$; two-sided bounds 43 and 49, product $1184/1161<32/27$. (b) runs $[(3,1),(1,1),(1,1),(1,1)]$, $k=10$, $s=6$: signature $(1,1,1,1)$ has classes 1 and 49 mod 72; refined bounds $[103,121,1,1]$, ranked $[103,121,1,49]$; products $16307200/9085527$ and $12313600/9085527$; only the latter is below $1024/729$.
     - kind: computational result (exact fractions).
     - proof check: (a) re-derived by hand; (a) and (b) **independently reproduced** exactly in `runs.py`.
     - computation relied on: repository script and my own.
     - Lean: none.
     - status: Conditional (non-kernel-checked exact arithmetic; independently reproduced).
  6. *Sample counts.* 6,717 primitive marked words of lengths 2..14 (one integral: the trivial cycle); stage survivors 1887, 383, 94, 91, 76 at $\ell=1$; 840 targeted words in six $(k,s)$ cells: table rows (840,474,362,356,342), (712,416,312,309,297), (436,310,244,232,223); zero integral originals.
     - kind: computational result.
     - proof check: re-run only (output identical); not independently recounted. The note correctly describes this as a selected sample.
     - computation relied on: `run_signature_sieve.js`.
     - Lean: none.
     - status: Heuristic (sample evidence; shows the sieve is not sufficient, which the note states).
  7. *Companion signature and next step.* The companion's signature at the start of an original even run is $(b_{i-1},a_i,b_i,a_{i+1})$; proposed joint sieve "not claimed to have been tested".
     - kind: remark / open question. status: Heuristic.
- **Manuscript versus note:** agreement (formulas, $F$, $J$, the two refined classes, the multiplier, the inequality, the counts 840/436/223, the classical attribution to Simons–de Weger). The manuscript says "A positive primitive numerator cycle … has distinct local minima", as in the note.
- **Verdict for the note:** no Gap or False item. Elementary and correct; it is only a necessary prefilter, as both note and manuscript say.

## Multirun-matching-sieve.md (77 lines)

- **What the note is:** proof note with an experiment log, extending the previous note to windows of $h$ run pairs on each side and replacing the per-signature rank by an exact optimum of a distinct-value relaxation (transversal-matroid greedy).
- **Cited by:** manuscript line 997 (paragraph 989–997, "Multirun windows and a matching refinement"). Attributed: the two window congruences mod $2^{K_++1}$ and $3^{S_-+1}$; nesting in depth; grouping by current odd-run length $a$; the truncation to the first $p$ admissible values; the greedy rule and its optimality; dominance over the identical-signature bound; the finite tests (4,368 graphs, 99 cycles; 420-word sample at floor 1001: 109, 44, 19 survivors).
- **Claims:**
  1. *Window congruences.* For a window of $h$ complete run pairs with $K=\sum(a+b)$, $S=\sum a$ and carry $H$ ($H_{\rm new}=3^aH_{\rm old}+2^{K_{\rm old}}(3^a-2^a)$): $2^Km_{\rm end}=3^Sm_{\rm start}+qH$; hence $m_i\equiv(2^{K_+}-qH_+)3^{-S_+}\pmod{2^{K_++1}}$ and $m_i\equiv(qH_-+j3^{S_-})2^{-K_-}\pmod{3^{S_-+1}}$, $j\in\{1,2\}$: exactly two classes mod $J$.
     - kind: proved in the note.
     - proof check: the carry recursion follows from composing $2^{a+b}m'=3^am+q(3^a-2^a)$; the future endpoint is odd and the past start is a three-unit. Verified on 105 actual generalized cycles at depths 1–4 (2,549 membership checks in `runs.py`).
     - computation relied on: `experiments/multirun_matching_sieve.js` (exists; re-run with `node`, 13 s, output identical): 3,936 CRT checks.
     - Lean: none found (Grep `matching`, `sieve`: no match). `ValleyTrace.lean` `carry_compose` (:57) and `trace_eq` (:82) are related composition lemmas in another normalization, not these congruences.
     - status: Paper-only.
  2. *Nesting and $h=1$.* The admissible sets $A_i(h)$ are nested in $h$, and at $h=1$ they equal the refined two-sided signature classes.
     - kind: proved in the note.
     - proof check: future: a longer prescribed parity word refines the class; past: in $\mathbb Z_{(3)}$ each complete run pair maps a 3-integral start to a three-unit because the pair's carry $3^a-2^a$ is a unit mod 3 and $q$ is a unit, so the longer congruence implies the shorter. $h=1$: $H_-=3^A-2^A$, and the condition "$m_{i-1}$ is a three-unit" is the previous note's condition on $u_{i-1}$. Both facts confirmed numerically (`runs.py`: class sets equal at $h=1$; each depth-$h$ class reduces to a depth-$(h-1)$ class, on all 105 cycles).
     - computation relied on: as item 1.
     - Lean: none found.
     - status: Paper-only.
  3. *Exact optimum of the relaxation.* Grouping indices by the same $a$ and requiring distinct values $v_i\in A_i(h)$ within a group of size $p$: (i) restricting each index to its first $p$ admissible values loses nothing; (ii) scanning values in increasing order and accepting a value iff the accepted set stays matchable yields sorted values componentwise no larger than any admissible distinct assignment; hence the product of the decreasing factors is maximized, and $2^k\prod3^av_j\le3^s\prod(3^av_j+q(3^a-2^a))$ is necessary.
     - kind: proved in the note, using the classical transversal-matroid greedy theorem (Edmonds–Fulkerson).
     - proof check: (i) exchange argument correct (a value outside the first $p$ has $p$ smaller alternatives, at most $p-1$ occupied). (ii) for every threshold the accepted values form a basis of the transversal matroid restricted to that prefix, so the $j$-th accepted value is the least threshold at which the matching rank reaches $j$; any distinct assignment has at least $j$ matchable values below its own $j$-th smallest value. Correct. The matroid property itself is a standard external theorem, elementary enough that I regard the argument as complete.
     - computation relied on: script: all 4,368 bipartite graphs with $\le3$ indices and 4 values; re-run identical. My own implementation (`runs.py`, augmenting-path greedy) reproduces the note's small example (item 5).
     - Lean: none found.
     - status: Paper-only.
  4. *Dominance and monotonicity.* At depth one the matching bound dominates the identical-signature rank bound; it is non-increasing in depth; distinctness across different $a$ stays relaxed.
     - kind: proved in the note.
     - proof check: same-$a$ groups merge signature groups, so the feasible set shrinks; nesting gives monotonicity. Confirmed on all 105 cycles (rank ≥ depth 1 ≥ depth 2 ≥ depth 3 ≥ target).
     - computation relied on: script (3,936 domination checks).
     - Lean: none found.
     - status: Paper-only.
  5. *Experiment results.* Words of length 2..12: 1,626 primitive, at $\ell=1$ signature sieve leaves 4, depth 1 leaves 4, depths 2 and 3 leave only the trivial word; 420-word sample table (163,163,73,36), (147,147,60,22), (109,109,44,19); example $[(3,1),(1,1),(1,1)]$, $k=8$, $s=5$ passes the signature sieve and depth 1 at $\ell=1$ but fails depth 2.
     - kind: computational result.
     - proof check: the explicit example **independently reproduced** (`runs.py`: rank passes, depth 1 passes, depth 2 fails). The sample tables were only re-run (identical), not recounted independently.
     - computation relied on: `multirun_matching_sieve.js`.
     - Lean: none.
     - status: Heuristic (sample evidence; the surviving nonintegral words show insufficiency, as the note says).
  6. *Next step.* "whether rational counterfamilies evade every fixed-depth filter" (answered affirmatively for this relaxation in the next note).
     - kind: open question. status: Heuristic.
- **Manuscript versus note:** agreement, including the caveats "allowing collisions only across different $a$ groups and dropping successor consistency", "Depth is capped at the number of run pairs", and the sample numbers 109/44/19.
- **Verdict for the note:** no Gap or False item. Correct necessary condition; no exclusion of cycles follows.

## Fixed-depth-counterfamily.md (76 lines)

- **What the note is:** proof note (limitation theorem) with exact checks of four explicit members: a family of nonintegral rational cycles that pass the depth-$h$ CRT/matching test of the previous note.
- **Cited by:** manuscript line 1004 (paragraph 999–1004, "A limitation of bounded-depth matching"). Attributed: the word $B^vA^u$ with $A=10$, $B=110$; $u=\lceil v\log(9/8)/\log(4/3)\rceil$ with $1/(2M)<1-\lambda<1/M$; minimum $y=1+6(\lambda-(3/4)^u)/(1-\lambda)\in(M,12M+1)$; nonintegrality via $3^u\mid y-1$; $n=u-2h+1$ minima sharing the class 1 mod $J=6\cdot12^h$; the bound $\log\prod(1+1/(3m_j))\ge\frac1{4J}\log\frac{j_0+n+1}{j_0+1}$; uniformity for $h\le(1-\varepsilon)\log_{12}\log k$; exact examples through depth four.
- **Claims:**
  1. *Family.* For integers $M\ge\max(5,\ell)$ there are arbitrarily large $v$, with $u=\lceil v\log(9/8)/\log(4/3)\rceil$ and $\lambda=(3/4)^u(9/8)^v$ satisfying $1/(2M)<1-\lambda<1/M$, such that the cyclic word $B^vA^u$ ($k=3v+2u$, $s=2v+u$, $t=u+v$) has a positive rational periodic point $y=(1+5\lambda-6a)/(1-\lambda)$, $a=(3/4)^u$, at the start of $B^v$; $M<y<12M+1$; $y$ is the global real minimum; the orbit is not integral; the word is primitive; $10000t<3693k$ eventually.
     - kind: proved in the note.
     - proof check: re-derived: $A(x)=(3x+1)/4$, $B(x)=(9x+5)/8$, fixed points $1$ and $-5$; $A^u(B^v(y))=y$ gives the formula; with $a<1/4$, $\lambda>4/5$: $3.3M<y-1<12M$; block starts increase along $B$ and decrease along $A$, other states in a run pair exceed its start; integrality would give $4^u(y-1)=3^u(z-1)$ with $z$ integral, so $3^u\mid y-1<12M<3^u$; irrationality of $\log(9/8)/\log(4/3)$ by unique factorization; bounded $\log\lambda$ gives $s/k\to\log_32$.
     - computation relied on: `experiments/fixed_depth_counterfamily.js` (exists; re-run with `node`, output identical). **Independently reproduced** for the first example ($u=165$, $v=403$, $M=1000$, $k=1539$): $\lfloor y\rfloor=6129$, $M<y<12M+1$, $y-1<3^u$, nonintegral, frequency condition, $1/(2M)<1-\lambda<1/M$, and the full parity itinerary of the rational point follows $B^vA^u$ and returns (`runs.py`).
     - Lean: none found (Grep `counterfamily`: no match).
     - status: Paper-only.
  2. *Passing the relaxation.* For every floor $\ell\ge1$ and depth $h\ge1$, for all large members of the family the depth-$h$ test with $q=1$ passes, even with distinctness enforced across all odd-run lengths: the $n=u-2h+1$ interior $A$-minima all admit the class $1$ mod $J=6\cdot12^h$; assigning $m_j=1+J(j_0+j)$, $j_0=\lceil(\ell-1)/J\rceil$, gives $\log P\ge\frac1{4J}\log\frac{j_0+n+1}{j_0+1}\to\infty$, while the target $2^k/3^s=1/\lambda<M/(M-1)$ is bounded.
     - kind: proved in the note.
     - proof check: $J=2^{2h+1}3^{h+1}=6\cdot12^h$ for $h$ past and $h$ future $(1,1)$ pairs; the fixed point 1 satisfies both window congruences (confirmed for $h\le5$ with my window code); positions $p\in[h,u-h]$ give $n=u-2h+1$; $\log(1+1/(3x))\ge1/(3x+1)\ge1/(4x)$ for $x\ge1$; harmonic sum bounded below by the logarithm; remaining positions have infinite admissible sets, so a globally distinct extension exists with factors $>1$. Correct. The conclusion concerns the *relaxation* (upper-product test), not exact realizability.
     - computation relied on: script checks $N(3m_{\max}+n)>3Dm_{\max}$ for the four examples (re-run identical).
     - Lean: none found.
     - status: Paper-only.
  3. *Variable depth.* For fixed $0<\varepsilon<1$ the family passes for all $1\le h\le(1-\varepsilon)\log_{12}\log k$ once $k$ is large.
     - kind: proved in the note.
     - proof check: $J\le6(\log k)^{1-\varepsilon}$, $n\asymp k$, $j_0\le\ell$; the lower bound is $\gtrsim(\log k)^{\varepsilon}/24\to\infty$. Correct (an asymptotic statement; no explicit threshold is claimed).
     - computation relied on: none.
     - Lean: none found.
     - status: Paper-only.
  4. *Table of four examples.* (depth, $M$, $u$, $v$, $k$, $\lfloor$min$\rfloor$) = (1,1000,165,403,1539,6129), (2,10000,2538,6199,23673,97008), (3,100000,26962,65854,251486,818614), (4,1000000,259016,632640,2415952,11626552).
     - kind: computational result.
     - proof check: first row reproduced independently; $k=3v+2u$ checked by hand for all four rows (1539, 23673, 251486, 2415952); the other three rows are from the re-run script.
     - computation relied on: `fixed_depth_counterfamily.js` (re-run identical).
     - Lean: none.
     - status: Conditional (non-kernel-checked exact arithmetic; first row independently reproduced).
- **Manuscript versus note:** agreement on the family, bounds, class, product estimate and the scope sentence ("a counterfamily to the relaxation, not to a condition enforcing coherent affine successors"). The manuscript requires $M\ge\max(5,\ell)$ as in the note.
- **Verdict for the note:** no Gap or False item. A correct limitation theorem about a relaxation; it says nothing about integer cycles.

## Coherent-single-even-clusters.md (75 lines)

- **What the note is:** proof note using an external transcendence bound and a small exact enumeration: positive integer cycles of the shortened map whose cyclic even runs all have length one must contain at least two separated maximal stretches of the run pair $A=10$.
- **Cited by:** manuscript line 1018 (paragraph 1006–1018, "Coherent contraction clusters with single even runs"). Attributed: the normalization $n=6x+1$, $F_a$, $p_a\in(0,1]$, the convex-combination shift lemma, $3^u\mid y$, the cluster product and $0<\Lambda<\sum3^{-u_i}$, the bound $u_i<\log_3(b(2s)^{14})$ from Rhin (Simons–de Weger Lemma 12), and the complete $b=1$ exclusion ($s<600$; survivors $(3,5),(5,8),(10,16)$; minima $19,37,55,73,91,109$). "The proof uses a published transcendence bound and an executed finite certificate, not Lean verification."
- **Claims:**
  1. *Normalization and run map.* In a positive integer cycle with all cyclic even runs of length one, every local minimum is $n=6x+1$ with integer $x\ge0$ ($x>0$ if nontrivial); the run pair $C_a=1^a0$ acts by $F_a(x)=(3^ax+3^{a-1}-2^{a-1})/2^{a+1}$; $F_1(x)=3x/4$; for $a\ge2$, $F_a(x)=r_ax+(r_a-1)p_a$ with $r_a=3^a/2^{a+1}>1$, $0<p_a\le1$.
     - kind: proved in the note.
     - proof check: re-derived: $n=(3m+1)/4$ with $m$ odd gives $n\equiv1\pmod 3$ and $n$ odd; $F_a$ from $T^a(n)+1=(3/2)^a(n+1)$; $(3^a-2^{a+1})-c_a=2\cdot3^{a-1}-3\cdot2^{a-1}\ge0$ for $a\ge2$ (equality at $a=2$). Verified numerically on actual runs ($a<12$, $x<200$) and $0<p_a\le1$ for $a<40$ (`clusters.py`).
     - computation relied on: `experiments/single_even_cluster.js` (exists; re-run with `node`, identical): 5,001 run equations.
     - Lean: `ColoredCarry.Valley.complete_run` (`lean/ColoredCarry/ValleyTrace.lean:28`) proves the raw run identity $2^{a+1}n'=3^an+(3^a-2^a)$; `expansion_bounds` (:38) proves, for $a\ge2$, $2^{a+1}<3^a$ and $3^a-2^{a+1}\le3^a-2^a\le5(3^a-2^{a+1})$, which is $1/3\le p_a\le1$ after the substitution $n=6x+1$ (raw shift $\sigma\in[1,5]$, $p_a=(1+\sigma)/6$). The normalized statement itself is not in Lean.
     - status: Partial (Lean: equivalent raw-coordinate identities; the change of coordinates is a one-line paper step).
  2. *Shift lemma.* Any nonempty composition $W$ of runs $C_a$, $a\ge2$, has normalized map $Rx+(R-1)p$ with $R>1$, $0<p\le1$.
     - kind: proved in the note.
     - proof check: composition of $(r,p)$ then $(t,q)$ has shift $[t(r-1)p+(t-1)q]/(tr-1)$, weights summing to 1; induction.
     - computation relied on: script: 1,364 expanding words (illustrative).
     - Lean: `carry_compose` (`ValleyTrace.lean:57`) proves that composition preserves the raw two-sided carry bounds $p-q\le c\le5(p-q)$; equivalent content in raw coordinates.
     - status: Partial (as item 1).
  3. *Contraction endpoint.* A stretch $A^u$ from $z$ to $y$ (normalized integers) satisfies $4^uy=3^uz$, so $3^u\mid y$ and $y\ge3^u$ for $y>0$.
     - kind: proved (Lean).
     - proof check: immediate.
     - computation relied on: none.
     - Lean: `Valley.pair_chain` (`lean/ColoredCarry/Valley.lean:18`: $4^u(x_{2u}-1)=3^u(x-1)$ on $u$ pairs $10$, in the raw displacement $n-1=6x$), `Valley.endpoints` (:31), `Valley.raw_floor` (:40: $4^uy=3^uz$, $y>0$ ⇒ $3^u\le y$). Same statement.
     - status: Verified (not compiled by me).
  4. *Cluster product.* For a mixed cyclic word with $b$ expanding stretches $W_i$ preceded by $A^{u_i}$ and valleys $y_i$: $2^k/3^s=\prod_i(1+p_i(1-R_i^{-1})/y_i)$ and $0<\Lambda=k\log2-s\log3<\sum_i1/y_i\le\sum_i3^{-u_i}$. All-$A$ cycles return only at $x=0$; all-expanding words strictly increase.
     - kind: proved in the note.
     - proof check: re-derived: the product of homogeneous slopes of all runs is $3^s/2^k$; each stretch contributes $R_iy_i(1+p_i(1-1/R_i)/y_i)$; $\log(1+t)<t$.
     - computation relied on: none.
     - Lean: `ValleyTrace.lean` `trace_eq` (:82) is a general affine trace identity for legal block words; the cluster product and the bound on $\Lambda$ are not stated in Lean. None found for this statement.
     - status: Paper-only.
  5. *One-cluster exclusion.* No nontrivial positive integer cycle has cyclic itinerary $WA^u$ with $u\ge1$ and $W$ a nonempty concatenation of $C_a$, $a\ge2$; hence (with item 4's trivial cases) every nontrivial positive integer cycle with single even runs has at least two separated maximal $A$ stretches.
     - kind: proved in the note, conditional on an external theorem and a finite enumeration.
     - proof check: re-derived: $Ey/N=p(1-1/R)<1$, $3^u\mid y$, so $E3^u<N$; $s\ge u+2v$, $k=s+u+v$ give $u\ge2k-3s$; $k>19s/12$ from $3^{12}>2^{19}$ gives $u>s/6$; $s\ge3$, $s+2\le k<2s$. Rhin via Simons–de Weger Lemma 12: $\Lambda>\exp(-13.3(0.46057+\log s))>(2s)^{-14}$ (the second inequality checked: $13.3\cdot0.46057=6.13<14\log2=9.70$). Then $3^{s/6}<(2s)^{14}$; $3^{100}>1200^{14}$ recomputed and the derivative $\log3/6-14/s>0$ for $s\ge600$. Finite part: **independently reproduced** in `clusters.py`: for $3\le s<600$, $s+2\le k<2s$, $E>0$, $E3^{\max(1,2k-3s)}<3^s$ the survivors are exactly $(3,5,1,5)$, $(5,8,1,18)$, $(10,16,2,9)$; the multiples of $3^{u_{\min}}$ up to the upper bound give the six seeds $19,37,55,73,91,109$ ($1+6+1=8$ pair-associated endpoints), all of which reach 1.
     - computation relied on: `single_even_cluster.js` (re-run identical: 178,503 pairs, 74,282 with $E>0$, three survivors).
     - Lean: none found for the exclusion (Grep `Rhin|rhin|cluster`: no match).
     - status: Conditional (Rhin's bound as stated in Simons–de Weger 2005, Lemma 12, not checked against the source; the companion note records that the derivation of that lemma itself uses a verified minimum via their Lemma 8; plus a non-kernel-checked finite enumeration, independently reproduced).
  6. *Scope remarks.* "It does NOT force every $u_i$ to be short, or exclude mixed cycles with $b\ge2$"; novelty not established.
     - kind: scope statement. status: Heuristic.
- **Manuscript versus note:** statements and constants agree. One difference of emphasis: at line 1018 the manuscript presents Rhin's inequality "as stated in Simons–de Weger … Lemma 12" without the caveat, given only twenty lines later (end of the two-cluster paragraph), that the proof of that lemma in the source uses a verified minimum via Lemma 8. The one-cluster exclusion therefore carries the same external dependence, which the manuscript paragraph at 1018 does not spell out. Not an error, but the conditionality should be read into line 1018 as well.
- **Verdict for the note:** no Gap or False item. The exclusion is correct given Rhin/Simons–de Weger Lemma 12; the finite part was reproduced independently.

## Coherent-valley-propagation.md (112 lines)

- **What the note is:** proof note with exact finite checks and imported published bounds: a sharpened valley floor $y_i\ge5\cdot3^{u_i}$, its propagation around the cycle, an effective period bound for each fixed number $b$ of contraction clusters, a complete two-cluster exclusion, and $b\ge72$ under the Hercher/Bařina input.
- **Cited by:** manuscript line 1038 (paragraphs 1020–1038, "Coherent propagation of valley floors"). Attributed: $q_i\equiv5\pmod6$, $v_3(y_i)=u_i$, $y_i\ge5\cdot3^{u_i}$; $y_{i+1}>r^{u_{i+1}}y_i$; $U\le C_bt$, $y_{\min}\ge5\cdot3^{U/C_b}$, $0<\Lambda<b/(5\cdot3^{U/C_b})$; $s\log3/(6C_b)<14\log(2s)+\log(b/5)$; $b\ge(\log s-\log\log s-O(1))/\log\alpha$; the two-cluster exclusion ($s<1800$; four surviving pairs; 156 minima); and "at least 72 maximal contracting stretches, using the stated external premises".
- **Claims:**
  1. *Sharpened valley condition.* At a maximal $A^{u_i}$ stretch flanked by expanding runs, with normalized peak $z_i$ and valley $y_i$: $z_i=4^{u_i}q_i$, $y_i=3^{u_i}q_i$, $q_i\equiv5\pmod6$; hence $v_3(y_i)=u_i$ and $y_i\ge5\cdot3^{u_i}$.
     - kind: proved (Lean for the core).
     - proof check: outputs of $C_a$, $a\ge2$, are $\equiv2\pmod3$ ($2^{a+1}x'\equiv-2^{a-1}$); inputs of $C_a$, $a\ge2$, are odd ($9x+2$ must be odd); then $q$ odd and $q\equiv2\pmod3$.
     - computation relied on: `experiments/coherent_valley_propagation.js` (exists; re-run with `node`, identical): 4,166 maximal contraction endpoints.
     - Lean: `Valley.valley_residue` (`lean/ColoredCarry/Valley.lean:47`): $4^uy=3^uz$, $z\bmod3=2$, $y$ odd ⇒ $\exists t$, $y=3^ut$, $z=4^ut$, $t\bmod6=5$, and $5\cdot3^u\le y$. The two residue hypotheses are supplied by `prev_residue` (`ValleyTrace.lean:8`) and `next_residue` (:12) in raw coordinates. Same statement.
     - status: Verified (not compiled by me).
  2. *Propagation.* $y_{i+1}=r^{u_{i+1}}(R_iy_i+(R_i-1)p_i)>r^{u_{i+1}}y_i$ ($r=3/4$); for any target valley $j$, with $t=\log_3(y_j/5)$, $\alpha=\log_34$: $U=\sum u_i\le C_bt$, $C_b=\sum_{h<b}\alpha^h$; hence $y_{\min}\ge5\cdot3^{U/C_b}$, and this concerns the actual original minimum $6y_{\min}+1$.
     - kind: proved in the note.
     - proof check: re-derived: going backwards from $j$, with $P$ the sum of lengths already met, $y_j\ge5\cdot3^{u}r^{P}$ gives $u\le t+(\alpha-1)P$, so $P_{\rm new}\le\alpha P+t$; induction from $P=0$.
     - computation relied on: script (483 propagated floor comparisons; 19,607 short compositions with a weaker integer-power version).
     - Lean: `Valley.propagate` (`Valley.lean:60`), `propagate_next` (:66) give the multiplicative propagation step; `arc_bound` (:86) is the abstract induction $P_{i+1}\le aP_i+T\Rightarrow P_n\le\mathrm{geo}(a,n)T$. The real-exponent statement $y_{\min}\ge5\cdot3^{U/C_b}$ is not in Lean.
     - status: Partial (Lean: abstract ingredients; the logarithmic conclusion is paper).
  3. *General necessary inequality.* For a nontrivial positive integer cycle with single even runs and $b$ contraction clusters: $0<\Lambda<b/(5\cdot3^{U/C_b})$, $U\ge2k-3s>s/6$, and (Rhin) $s\log3/(6C_b)<14\log(2s)+\log(b/5)$. Consequently $s$ is effectively bounded for fixed $b$, and $b\ge(\log s-\log\log s-O(1))/\log\alpha$.
     - kind: proved in the note, conditional on Rhin.
     - proof check: re-derived from item 2, the cluster product and $(2s)^{-14}<\Lambda$. The asymptotic statement follows from $C_b<\alpha^b/(\alpha-1)$ and $b\le s$; it is asymptotic only (no explicit constant claimed).
     - computation relied on: none.
     - Lean: none found.
     - status: Conditional (Rhin via Simons–de Weger Lemma 12).
  4. *Two-cluster exclusion.* No nontrivial positive integer cycle with all even runs of length one has exactly two maximal contracting stretches; together with the previous note, $b\ge3$ without the Hercher input.
     - kind: proved in the note, conditional on Rhin and a finite enumeration.
     - proof check: re-derived: both valleys $\ge5\cdot3^{u_L}(3/4)^{u_S}\ge5(3/2)^U$; $\Lambda<(2/5)(2/3)^{s/6}$; with Rhin, $s<1800$ ($5\cdot3^{300}>2\cdot2^{300}3600^{14}$ recomputed; derivative positive); $s\ge6$, $s+4\le k\le2s-2$; $y_{\min}\ge L=\lceil5(3/2)^{\max(2,2k-3s)}\rceil$ and $Ey_{\min}^2<N(2y_{\min}+1)$ from $D/N<(1+1/y_{\min})^2$. **Independently reproduced** in `clusters.py`: the surviving pairs are exactly $(10,16)$, $(17,27)$, $(29,46)$, $(41,65)$ with intervals $[12,18]$, $[17,51]$, $[38,79]$, $[86,173]$; 156 distinct seeds $6y+1$, all reaching 1 (maximum 113 shortened steps).
     - computation relied on: `coherent_valley_propagation.js` (re-run identical: 1,610,115 pairs, 669,288 positive deficits).
     - Lean: none found for the exclusion.
     - status: Conditional (Rhin via Simons–de Weger Lemma 12, whose derivation uses a verified minimum via their Lemma 8, as the note states; non-kernel-checked enumeration, independently reproduced).
  5. *At least 72 clusters.* Using Hercher (2023, Cor. 29) and Bařina (2025): $s\ge s_0=137500000000$; then every nontrivial positive integer cycle with single even runs has $b\ge72$.
     - kind: proved in the note, conditional on three external inputs.
     - proof check: recomputed: $4^{80}<3^{101}$; $\sum_{h\le70}(101/80)^h=58654201.6<59000000$; $s_0/(6C)=388.42>385.2$; $14\cdot39\cdot0.7+3=385.2$ with $2s_0<2^{39}$, $\log2<0.7$, $\log(71/5)<3$ (strict); derivative positive since $s_0>84C$. With exact values the method excludes $b=71$ but not $b=72$, so 72 is what this argument gives.
     - computation relied on: script checks the rational constants (re-run identical).
     - Lean: none found (the premise $137500000000$ appears only as an explicit hypothesis in `CompanionRank.lean:844`).
     - status: Conditional (Hercher Cor. 29; Bařina's verification below $2^{71}$; Rhin via Simons–de Weger Lemma 12).
  6. *Integrality is essential.* The rational cycle with itinerary $BA$ has minimum $23/5$, normalized $y=3/5$, $u=1$, violating the floor; numerators with denominator 5: $23,37,58,29,46,23$.
     - kind: computational example. proof check: reproduced by hand and in `clusters.py`.
     - Lean: none. status: Conditional (trivial non-kernel-checked arithmetic, reproduced).
  7. *Limits.* "The lower bound grows only logarithmically in period and does not rule out increasing cluster complexity."
     - kind: scope statement. status: Heuristic.
- **Manuscript versus note:** agreement on all statements and numbers. The manuscript explicitly notes "The proof of Lemma 12 in [sdw] itself uses a verified minimum via Lemma 8" and "using the stated external premises" for $b\ge72$, as the note does.
- **Verdict for the note:** no Gap or False item. Everything beyond the elementary floor and propagation is Conditional on Rhin (via Simons–de Weger) and, for $b\ge72$, on Hercher/Bařina.

## Bidirectional-dimer-bound.md (75 lines)

- **What the note is:** restricted proof note with exact arithmetic: in the "dimer" class (single even runs, odd runs of length 1 or 2) the number $b$ of circuits $B^{v}A^{u}$ satisfies $b\ge371$ under Rhin and the Hercher/Bařina input.
- **Cited by:** manuscript line 1057 (paragraph 1040–1057, "Bidirectional bound in the dimer restriction"). Attributed: the cluster product and $\Lambda<\min(b/y_{\min},V\log(9/8)/15)$; $U/V<18/41$, $V>41s/100$; $8^{v_i}\mid y_i+1$, $3^{u_{i+1}}\mid y_{i+1}$; the height inequalities (credited to prior work); $V\log8\le W_b\log(y_{\min}+1)$; the inequality $41s\log8/(100W_b)<13.3(0.46057+\log s)+\log(16b/15)$; $W_b<325200000$ for $b\le370$; the numerical comparison at $s_0$; "Thus $b\ge371$ in the dimer class with the published inputs".
- **Claims:**
  1. *Cluster product and ratio.* With $y_i\ge15$, $R_i=(9/8)^{v_i}$: $\Lambda=U\log(4/3)-V\log(9/8)=\sum_i\log(1+(1-1/R_i)/y_i)>0$; $\Lambda<b/y_{\min}$; $\Lambda<(V/15)\log(9/8)$; $U/V<(16/15)\log(9/8)/\log(4/3)<18/41$; $V>41s/100$.
     - kind: proved in the note.
     - proof check: re-derived: $k=2U+3V$, $s=U+2V$; $B$ has fixed point $-1$ ($p_2=1$); $1-e^{-w}<w$; $U\log(4/3)=V\log(9/8)+\Lambda<(16/15)V\log(9/8)$; the power inequality $9^{656}3^{270}<8^{656}4^{270}$ recomputed; $s<(18/41+2)V$.
     - computation relied on: `experiments/dimer_bidirectional_bound.js` (exists; re-run with `node`, identical).
     - Lean: `Valley.valley_residue` (`lean/ColoredCarry/Valley.lean:47`) for $y_i\ge5\cdot3^{u_i}\ge15$; nothing for the product or the ratio.
     - status: Paper-only (given the floor $y_i\ge15$, which is Lean-backed).
  2. *Bidirectional height chain (credited by the note to fourier_wren / cassian_mahler).* $8^{v_i}\mid y_i+1$, $3^{u_{i+1}}\mid y_{i+1}$; $y_{i+1}+1<(y_i+1)^{\mu}$, $y_i+1<(y_{i+1}+1)^{\nu}$ with $\mu=\log_89$, $\nu=\log_34$; with the least valley first, $h_i\le\min(\mu^{i-1},\nu^{b+1-i})h_1$ and $V\log8\le W_b\log(y_{\min}+1)$.
     - kind: proved in the note (reproduction of a cited argument).
     - proof check: re-derived: $8^v(z+1)=9^v(y+1)$; $(9/8)^v=8^{v(\mu-1)}\le(y+1)^{\mu-1}$; $z>y_i+1$ because $(y_i+1)/8\ge2$; $(4/3)^u=3^{u(\nu-1)}\le y^{\nu-1}$; cyclic chaining both ways; $v_i\log8\le h_i$.
     - computation relied on: script: 1,986 actual complete circuits (re-run identical).
     - Lean: none found (Grep `dimer`, `8^v`: no match).
     - status: Paper-only.
  3. *Necessary inequality.* $41s\log8/(100W_b)<13.3(0.46057+\log s)+\log(16b/15)$.
     - kind: proved, conditional on Rhin.
     - proof check: $\log(y_{\min}+1)\ge V\log8/W_b>41s\log8/(100W_b)$; $\Lambda<b/y_{\min}\le(16b/15)/(y_{\min}+1)$; Rhin's lower bound.
     - computation relied on: none. Lean: none found.
     - status: Conditional (Rhin via Simons–de Weger Lemma 12).
  4. *Bound $b\ge371$.* For the dimer class, using $s\ge s_0=137500000000$.
     - kind: proved, conditional on external inputs and exact arithmetic.
     - proof check: recomputed in `clusters.py`: $9^{300}<8^{317}$, $4^{500}<3^{631}$; $W_b$ is nondecreasing in $b$; the rational upper sum for $b=370$ has floor $325099228<325200000$; left side at $s_0$: $41\cdot207\,s_0/(10^4\cdot325200000)=358.84>357.9313$; right side $<13.3(0.461+26)+6=357.9313$ with $\log s_0=25.65<26$ and $\log(16\cdot370/15)=5.98<6$; derivative positive since $41\cdot207s_0>133000C$. With exact values the method excludes $b=370$ and not $b=371$.
     - computation relied on: `dimer_bidirectional_bound.js` (re-run identical); constants independently reproduced.
     - Lean: none found.
     - status: Conditional (Hercher Cor. 29 + Bařina; Rhin via Simons–de Weger Lemma 12; non-kernel-checked exact arithmetic, independently reproduced).
  5. *Comparison with prior work.* "improves … the reported $b\ge352$ in rStation collatz_71 v2 Corollary 4"; "not a new height-chain method"; novelty not established.
     - kind: attribution remark; I could not check the cited non-journal source. status: Heuristic.
- **Manuscript versus note:** agreement on formulas and constants. The manuscript writes the height inequalities as $y_{i+1}+1<z+1\le(y_i+1)^\mu$ and $y_i+1<z\le y_{i+1}^\nu$, as in the note, and credits them to the same prior source. The manuscript says "with the published inputs", matching the note's conditionality.
- **Verdict for the note:** no Gap or False item. Correct, restricted to the dimer class, Conditional on Rhin and Hercher/Bařina.

## Sparse-expansion-defects.md (103 lines)

- **What the note is:** proof note with an exact certificate: extension of the dimer height chain to single-even-run cycles containing at most $d$ tokens $C_a$ with $a\ge3$ (arbitrary $a$), giving a table of lower bounds on the number $b$ of contraction clusters.
- **Cited by:** manuscript line 1192 (subsection "A joint bound with sparse higher odd runs", 1176–1192). Attributed: the three height clocks, the envelope $G_dw_iH_*$, $V\log8\le G_d(W_b+dM_b)H_*$, $Q\log2\le G_ddM_bH_*$, $s<5V/2+3Q$, $s<K(b,d)H_*$ with $K=G_d(\frac54W_b+\frac{23}4dM_b)$; the two determinant brackets and the Rhin contradiction for $b\le705$, $K<4\cdot10^{15}$; and the values $b\ge706,706,699,656,588,459,210$ for at most $d=0,1,2,5,10,20,40$ higher tokens.
- **Claims:**
  1. *Local height clocks.* With $H(x)=\log(6(x+1))$, $\mu=\log_89$, $\nu=\log_34$, $\eta=\log_23$: (a) a maximal $B$ chain of length $v$ from $x$ to $z$: $8^v\mid x+1$, $v\log8\le H(x)$, $H(z)\le\mu H(x)$; (b) a token $C_a$, $a\ge3$: $2^a\mid6x+2$, $a\log2\le H(x)$, $z+1\le r_a(x+1)$, $H(z)\le\eta H(x)$; (c) $A^u$ from $z$ to $y$: $3^u\mid y$, $H(z)\le\nu H(y)$.
     - kind: proved in the note.
     - proof check: re-derived each: (a) $\log(9/8)=(\mu-1)\log8$; (b) $v_2(n+1)=a$ from $T^j(n)+1=(3/2)^j(n+1)$; $z+1\le r_a(x+1)$ from $p_a\le1$; $H(z)\le H(x)+a\log(3/2)-\log2\le\eta H(x)$; (c) $z+1\le(4/3)^u(y+1)$ and $u\log3\le\log y\le H(y)$.
     - computation relied on: `experiments/sparse_expansion_defects.js` (exists; re-run with `node`, identical): 5,020 higher-token, 4,366 $B$-chain, 7,475 contraction checks.
     - Lean: none found for these clocks (Grep `higher|defect|8^v`: no match); `Valley.raw_floor` (`Valley.lean:40`) covers $3^u\le y$ only; `ValleyTrace.odd_chain` (:16) gives the odd-run identity.
     - status: Paper-only.
  2. *Envelope and charges.* With the minimum valley indexed first and $G_d=\mu(\mu\eta)^d$, $w_i=\min(\mu^{i-1},\nu^{b+1-i})$: every start of a $B$ chain or higher token in $W_i$ has height $\le G_dw_iH_*$; $V\log8\le G_d(W_b+dM_b)H_*$; $Q\log2\le G_ddM_bH_*$.
     - kind: proved in the note.
     - proof check: an expanding stretch with $d_i$ higher tokens has at most $d_i+1$ maximal $B$ chains, so at most $i+d$ chains and $d$ tokens precede an event of $W_i$ on the forward path; backward path crosses $b+1-i$ contractions; expansions are free backwards and contractions free forwards because $H$ is increasing in $x$; one primary chain per stretch and at most $d$ extra chains. Correct.
     - computation relied on: script: 7,483 block-count checks.
     - Lean: none found.
     - status: Paper-only.
  3. *Odd-count bound.* $0<\Lambda<\min(b/y_{\min},L/15)$ with $L=V\log(9/8)+Q\log(3/2)-d\log2$; $U\log(4/3)=L+\Lambda$; $U<V/2+2Q$; $s<5V/2+3Q$; hence $s<K(b,d)H_*$, $K(b,d)=G_d(\frac54W_b+\frac{23}4dM_b)$.
     - kind: proved in the note.
     - proof check: re-derived; the two coefficient comparisons are $(9/8)^{32}<(4/3)^{15}$ and $(3/2)^{16}<(4/3)^{30}$ (both verified exactly in `sparse.py`); $\log8>2$, $\log2>2/3$; $\frac52\cdot\frac12=\frac54$ and $\frac54+3\cdot\frac32=\frac{23}4$.
     - computation relied on: exact power comparisons (independently reproduced).
     - Lean: none found.
     - status: Paper-only (given the floor $y_i\ge15$ and the cluster product from the earlier notes).
  4. *Bracket lemma.* For positive pairs $(p,q),(r,t)$ with $pt-rq=1$ and $r\log2-t\log3<0<p\log2-q\log3$: $0<\Lambda=k\log2-s\log3<p\log2-q\log3$ implies $s\ge q+t$.
     - kind: proved (Lean).
     - proof check: $(k,s)=a(p,q)+c(r,t)$, $a=kt-rs\ge1$, and $c\le0$ would give $\Lambda\ge$ the bracket. Correct.
     - computation relied on: none.
     - Lean: `Valley.bracket` (`lean/ColoredCarry/Valley.lean:137`): for an ordered field, $A>0$, integers with $t,q,s>0$, $pt-rq=1$, $rA-tB<0$, $0<kA-sB<pA-qB$ ⇒ $q+t\le s$. Same statement (abstract $A,B$ in place of $\log2,\log3$).
     - status: Verified (not compiled by me).
  5. *Exclusion certificate and table.* In a nontrivial positive integer cycle with single even runs, using verification below $2^{71}$ and Rhin's bound $\Lambda>(2s)^{-14}$: $b\le705$ and $K(b,d)<C=4\cdot10^{15}$ is impossible. With rational upper bases $\mu<317/300$, $\nu<631/500$, $\eta<8/5$ this gives, for at most $d$ higher tokens, $b\ge$ 706, 706, 699, 684, 656, 588, 522, 459, 333, 210 for $d=0,1,2,3,5,10,15,20,30,40$ (and only $b\ge88$ for $d=50$, nothing for $d=60$).
     - kind: proved in the note, conditional on external inputs and exact arithmetic.
     - proof check: re-derived the chain: $H_*>s/C$; all states $\ge X=2^{71}$ gives $\Lambda<6b/(X-1)\le6\cdot705/(X-1)$; first bracket ⇒ $s\ge S_0=397560349370386783$; $S_0/C=99.39>80\log3=87.89$; $y_{\min}\ge e^{H_*}/12$; $\Lambda<12\cdot705/3^{80}<6\cdot164/(3^{70}-1)$; second bracket ⇒ $s\ge7941964418702608664581>10^{21}$; then $(2s)^{-14}<8460e^{-s/C}$ fails at $s=10^{21}$ ($s/C=250000$ against $14\log(2s)+\log8460=695.7$) and beyond ($s>14C$). **Independently reproduced** in `sparse.py` (150-digit logarithms, exact rationals): both determinants equal 1; $p\log2-q\log3=1.793271\cdot10^{-18}>$ cap $1.791475\cdot10^{-18}$ (a margin of about $0.1\%$, true but tight) and $r\log2-t\log3<0$ for the first bracket; $8.90\cdot10^{-23}>3.93\cdot10^{-31}$ for the second; $q+t$ sums as stated; and the whole table, including $d=50$ (largest excluded $b=87$) and $d=60$ (none). $K$ is monotone in $b$ and $d$, so "at most $d$" is justified.
     - computation relied on: `sparse_expansion_defects.js` (re-run identical); table and brackets independently reproduced. My reproduction of the bracket inequalities uses decimal high-precision logarithms, not interval arithmetic; with 150 digits the stated margins are far above rounding error.
     - Lean: abstract bracket lemma only (item 4); numeric brackets, logarithm enclosures, table: none found.
     - status: Conditional (Bařina's verification below $2^{71}$; Rhin's bound via Simons–de Weger Lemma 12 / the Ranked-valleys source audit, not audited here; non-kernel-checked exact arithmetic, independently reproduced).
  6. *Remarks.* "The result for $d=0$ reproduces the already stronger concurrent dimer checkpoint"; "The general earlier $b\ge165$ bound is stronger … for sufficiently many defects"; "becomes ineffective as $d$ grows".
     - kind: scope statements referring to Ranked-valleys.md (not in this batch, not audited). status: Heuristic.
- **Manuscript versus note:** agreement on the definitions (in particular $d$ counts individual higher tokens), all inequalities, both brackets, constants and the seven quoted table values. The manuscript says the brackets "use the published verification range and logarithmic lower bound from the preceding theorem", matching the note's conditionality.
- **Verdict for the note:** no Gap or False item. The height argument is correct; the numerical conclusions are Conditional on Bařina and Rhin and on exact arithmetic that I reproduced (first bracket margin is thin but real).

## Repeated-expansion-blocks.md (98 lines)

- **What the note is:** proof note with exact certificates: replaces the per-token penalty of the previous note by a per-block penalty for maximal blocks $C_a^t$ of one higher label, using the repeated-affine-block divisibility $D^t\mid Lx+c$.
- **Cited by:** manuscript line 1214 (subsection "Charging repeated higher-label blocks rather than tokens", 1196–1214). Attributed: $D^t(Lz+c)=N^t(Lx+c)$, $D^t\mid Lx+c$; $(t-\eta)a\log2\le H(x)$; the pairs $(q,h)=(15/7,16/7)$, $(5/4,7/4)$, $(1,8/5)$; the two counterexamples ($C_6^2$ at $x=245$, $C_{14}^2$ at $x=849237$); $K=G(\frac54W_b+(\frac54+\frac92q)dM_b)$; the table for $d=1,2,5,10,15,20$; 1,104 blocks / 13,800 runs checked.
- **Claims:**
  1. *Block identity and clock.* For $a\ge3$, $N=3^a$, $D=2^{a+1}$, $L=N-D$, $c=3^{a-1}-2^{a-1}$: if $t$ copies of $C_a$ take a positive integral normalized $x$ to a positive integral $z$, then $D^t(Lz+c)=N^t(Lx+c)$, $D^t\mid Lx+c$, $2^{(a+1)t}\le Lx+c\le3^a(x+1)$, hence $(t-\eta)a\log2\le H(x)$; also $2^a\mid6x+2$ and $a\log2\le H(x)$. (The note credits the identity to prior work, rStation paper 161.)
     - kind: proved in the note.
     - proof check: $L F_a(x)+c=N(Lx+c)/D$ because $L+D=N$; iterate; $\gcd(N,D)=1$; $(a+1)t\log2\le a\log3+\log(x+1)$ gives the clock.
     - computation relied on: `experiments/repeated_expansion_blocks.js` (exists; re-run with `node`, identical): 1,104 blocks, 13,800 complete runs. Independent check of identity, legality and both inequalities on 36 blocks ($a=3..11$, $t=1..4$) in `sparse.py`.
     - Lean: none found (Grep `D ^ t *`, `block` identity: no match; `ValleyTrace.lean` `trace_eq` :82 is the generic affine trace, not this divisibility).
     - status: Paper-only.
  2. *Uniform rational pairs.* With $Q=at$: $Q\log2\le qH(x)$ and $H(z)\le hH(x)$ for $(q,h)=(1,8/5)$ if $t=1$; $(15/7,16/7)$ for every $t\ge1$; $(5/4,7/4)$ if $t\ge8$.
     - kind: proved in the note.
     - proof check: $t=2$: $Q\log2\le2H$; $t\ge3$: $t/(t-\eta)$ decreasing and $<3/(3-8/5)=15/7$; $t\ge8$: $<8/(8-8/5)=5/4$; $H(z)\le H(x)+(\eta-1)Q\log2\le(1+\frac35q)H(x)$ with $1+\frac35\cdot\frac{15}7=\frac{16}7$, $1+\frac35\cdot\frac54=\frac74$, $1+\frac35=\frac85$ (using $\eta<8/5$, i.e. $3^5<2^8$).
     - computation relied on: arithmetic (reproduced).
     - Lean: none found.
     - status: Paper-only.
  3. *Counterexamples to the naive clocks.* $x=245$, $a=6$, $t=2$, $z=7958$ is a legal block with $2^{12}>6(x+1)$; $x=849237$, $a=14$, $t=2$, $z=18093573146$ has $(6(z+1))^5>(6(x+1))^8$.
     - kind: computational result.
     - proof check: **independently reproduced** by iterating the shortened map (`sparse.py`): both blocks are legal with the stated endpoints and both inequalities hold. (The first was also checked by hand: $n=1471\to\dots$, $2^{12}=4096>1476$.)
     - computation relied on: repository script and my own.
     - Lean: none.
     - status: Conditional (non-kernel-checked small computation, independently reproduced).
  4. *Legality of the test segments.* The congruence $Lx+c\equiv0\pmod{D^t}$ has one residue class, and it already forces every intermediate normalized value to be integral, positive, and each of the $t$ runs to consist of exactly $a$ odd steps and one even step.
     - kind: proved in the note.
     - proof check: $X_j=N^j(Lx+c)/D^j\equiv c\pmod L$ since $N\equiv D$ and $D$ is invertible mod $L$ ($L$ odd); $3^a(n_j+1)=2^a(2n_{j+1}+1)$ re-derived, so $v_2(n_j+1)=a$. Confirmed on the 36 blocks above.
     - computation relied on: as item 1.
     - Lean: none found.
     - status: Paper-only.
  5. *Cycle inequality by blocks.* For a nontrivial positive integer cycle with single even runs, $d$ = number of maximal same-label higher blocks (cyclic count), all blocks satisfying one pair $(q,h)$, $G=\mu(\mu h)^d$: $V\log8\le G(W_b+dM_b)H_*$, $Q\log2\le qGdM_bH_*$, $s<5V/2+3Q$, hence $s<KH_*$ with $K=G(\frac54W_b+(\frac54+\frac92q)dM_b)$.
     - kind: proved in the note.
     - proof check: same argument as Sparse-expansion-defects items 2–3 with blocks as single height events; $P\le V\log(9/8)+Q\log(3/2)$ still holds token by token; $\frac52\cdot\frac12=\frac54$, $3\cdot\frac32q=\frac92q$. For $q=1$ this is the previous $\frac{23}4$.
     - computation relied on: none.
     - Lean: none found.
     - status: Paper-only (given the earlier floor and product).
  6. *Table.* Using verification below $2^{71}$ and Rhin: for at most $d$ blocks, minimum $b$ = 706, 704, 678, 654, 608, 498, 391, 286, 81, 1 (arbitrary multiplicities), 706, 706, 694, 677, 644, 566, 489, 415, 270, 125 (every multiplicity $\ge8$), and the singleton column of the previous note, for $d=0,1,2,3,5,10,15,20,30,40$.
     - kind: proved, conditional on external inputs and exact arithmetic.
     - proof check: the exclusion mechanism is that of Sparse-expansion-defects item 5 (here with $K\le4\cdot10^{15}$, which still gives $H_*>s/C$ from the strict $s<KH_*$). **Independently reproduced** in `sparse.py`: all three columns agree with the note. (The entry "1" at $d=40$ means the certificate excludes nothing there; the note says so indirectly by pointing to the general $b\ge165$ bound of Ranked-valleys.md, which is outside this batch.)
     - computation relied on: `repeated_expansion_blocks.js` (re-run identical); independently reproduced.
     - Lean: abstract bracket lemma only (`Valley.bracket`, `Valley.lean:137`).
     - status: Conditional (Bařina below $2^{71}$; Rhin via Simons–de Weger Lemma 12; non-kernel-checked exact arithmetic, independently reproduced).
  7. *Scope / next target.* "still does not exclude unbounded block count"; proposals for motifs.
     - kind: scope statement / open question. status: Heuristic.
- **Manuscript versus note:** agreement on identities, clocks, pairs, counterexamples, $K$, the condition $K\le4\cdot10^{15}$ and all twelve quoted table values. Both say the identity is prior art and that the result depends on "the same external verification and transcendence inputs".
- **Verdict for the note:** no Gap or False item. Correct elementary block clock; numerical conclusions Conditional on Bařina and Rhin.
