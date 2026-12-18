# Triage of uncited research notes, batch 5 (`Index-derivative-tower` to `Prime-tree-geometry`)

**Written 18 December 2026.** This file is a **triage**, not a proof audit: one careful first
reading of each note, a classification, a search of the Lean source and of the manuscript for
the same material, and cheap numerical spot checks where a claim could be tested in a few lines
of standard-library Python. No proof was followed line by line unless an entry says so. "Not
checked in detail" means exactly that. Nothing in these notes, and nothing below, proves the
Collatz conjecture or excludes cycles or divergence.

## Coordinator's note (in place of the reader's summary)

The reader of this batch was interrupted (usage limit) before writing a summary. This file is **partial**:
44 of the 60 notes of the batch have an entry below. The 16 notes without an entry here
are covered in [`notes-uncited-9.md`](notes-uncited-9.md): `Period-locking-and-Weyl-twists.md`, `Period-thinning.md`, `Pooled-lifts.md`, `Power-descent-fourier.md`, `Power-orbit-frequencies.md`, `Prime-chain-transfers.md`, `Prime-classes.md`, `Prime-cuts.md`, `Prime-fragments.md`, `Prime-index-carries.md`, `Prime-index-meetings.md`, `Prime-parent-modes.md`, `Prime-power-bits.md`, `Prime-tree-edges.md`, `Prime-tree-fibers.md`, `Prime-tree-geometry.md`.

Triage classes of the 44 entries, counted mechanically from the "Triage class" lines: Paper proof, not audited 19, Conditional 16, Lean-backed in part 4, Computation log 2, Heuristic or exploratory 1, Lean-backed 1, Index or plan 1.
The entries are the reader's; the coordinator spot-checked only the items listed in
`research/INVENTORY.md` §10.4. This is a triage (one first reading per note), not a proof audit.

Scratch scripts for the spot checks: `/tmp/claude-0/s/201949378022/scratchpad/notes/notes-uncited-5/`
(session-local, not part of the repository).

Conventions in the entries. `T` is the shortened map `x/2`, `(3x+1)/2`; `P(n)` the `n`th prime,
`π(p)` the index of a prime; "manuscript" is `paper/colored_carry_geometry.tex`; Lean names are
relative to `lean/ColoredCarry/`. Searches of Lean and of the manuscript were textual (`grep` for
the note's name and for its key terms); "none found" is the result of such a search, not a proof
of absence.

## Entries

### Index-derivative-tower.md (706 lines)
- **Kind:** mixture (short proved algebra, large census, one predeclared statistical test).
- **Subject:** The "prime-index" functions `R(n)=∏π(p)^e`, `Df=R∘f∘P`; elementary identities for `R^k` and for the successor; counts of "soft squares" `R(T_c^j(P(n)))=T_c^j(n)`; iteration of the auxiliary maps `DT_c`, `D²T_c`; a permutation test for dependence. Read in full (tables skimmed).
- **Main claims:**
  1. Prop. 1–2: `R^k` completely multiplicative, `R^k(n)=1 ⇔ h(n)≤k`, `R²(p)=1 ⇔ p=P(2^i)`, `T_c(x)=½R(P(3x+c))` for odd `x` [proved in note; each step is a one-line computation, followed on this reading].
  2. Prop. 3 and "the budget adds no constraint": for additive `f` the displacement sum telescopes; on a cycle every instance is the image of the classical cycle equation `∏(3+c/x_i)=2^N` [proved in note; followed].
  3. Soft-square census `n≤10^7`, `j≤40`: 14 338 (`c=+1`) and 15 017 (`c=−1`); translated control `|d|≤12` does not separate `d=0` from translations of the same residue class mod 3 [computational].
  4. Every start `n≤10^7` of `DT_c`, `D²T_c` reaches one of 5/8/2/3 listed cycles [computational]; Prop. 4 `DT_c(n)>n` when `(3P(n)+c)/2` is prime [proved in note; followed]; boundedness of `DT_c` orbits [open, stated as open].
  5. Predeclared mutual-information test: null for both signs, with an unexplained deficit below the permutation distribution [computational; explanation heuristic and said to be incomplete].
- **External inputs:** explicit prime-counting bounds "(D)" of `Index-ladders.md` §3.2 (Dusart-type; used to reject 50 pairs for `d=0`, 1 201 over all translations); Dickson's conjecture is mentioned only as an unproved prediction.
- **Lean:** none found (no Lean module mentions prime indices, `R`, Matula numbers or this note; `Nat.nth` occurs only in `FiberDimension.lean` for an unrelated purpose).
- **Manuscript:** not in the manuscript (no occurrence of "prime index", "Matula" or the note name).
- **Red flags:** none seen on a triage reading. The note says explicitly that no statement concerns termination of Collatz orbits, that the budget "is not a new obstruction to cycles", that the comparator range of §6 was widened after looking at data (l. 373–376), and that the §8 explanation is not confirmed. Spot check (script `t01.py`): the first twelve values of `DT_±`, `D²T_±` (l. 400–403), the cycles `15→…→21`, `27↔33`, `210`, `4592↔6607`, `3↔4`, `57→66→72`, `270`, `41643`, the one-step soft squares for `n≤1.1·10^5` (l. 286–288) and the list `n=2,5,14,124,399,4552,15898` (l. 452) all reproduce.
- **Triage class:** Computation log (with a few elementary proved identities; the censuses rest on a C++ helper and on the external bounds (D)).
- **Priority for a full audit:** low — nothing in the manuscript or Lean depends on it; claims are modest and correctly labelled.

### Index-ladders.md (622 lines)
- **Kind:** mixture (a conditional classification theorem about primes, plus a large census).
- **Subject:** "Squares" `T_c^j(P(n)) = P(T_c^j(n))` (the prime lookup commuting with `j` steps of `3x±1`), their complete lists for small `j`, and a census to `j≤40`. Read in full (lists and tables skimmed).
- **Main claims:**
  1. Theorem 1: for `n≥2`, `T^5(P(n))=P(T^5(n))` iff `n∈{3,23,97}`; no solution for `3x−1` [proved in note *given* the Dusart bounds (D) for `n≥815 865`, plus an exact census below; §3.4 case analysis read, not checked in detail].
  2. Theorems 2–3: complete lists of squares for `j≤21`, and of squares with `Δ≤0` for `j≤29` [same status; thresholds `N_j` come from a 40-digit script, census to `n≤2·10^8` from a C++ program].
  3. Lemma §3.1 `2^j T_c^j(x)=3^a x+cC`, `0≤C≤2^{j−a}(3^a−2^a)` [proved in note; the bound was re-derived on this reading].
  4. Exactly one ladder holds on three consecutive levels in range (`2554→10` under `T^35`); translated lookups do not single out `d=0` [computational, bounded].
  5. "No evidence of a link" between squares and the proportional-drop pairs beyond shared labels 23, 29 [computational, stated as absence of evidence].
- **External inputs:** Dusart's bounds on the `k`th prime as recorded by Axler (1.10)–(1.11), `u(k)−0.1/ln k ≤ P(k)/k ≤ u(k)` for `k≥688 383` — not re-derived; a sieve of all primes below `2^32`; deterministic Miller–Rabin (never reached).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Theorems 1–3 are consistently labelled "Proved, using (D)" (l. 36–38, 226–239, 574) — i.e. they are conditional on a published estimate and on an unverified-by-kernel census, and §9 says so. Spot checks (script `t02.py`, independent sieve to 1.15·10^8): the `j=5` census for every `2≤n<815 865` gives exactly `{3,23,97}` for `c=+1` and nothing for `c=−1`; the lists for `j∈{1,2,3,4,6,7,8,10}` with `n≤2·10^5` agree with §4; `N_5` arithmetic (`27/32·(N−76/27)≥688 383 ⇔ N≥815 865`) re-derived by hand.
- **Triage class:** Conditional (Dusart's explicit bounds on `p_k`, and an exact prime table to `2^32`).
- **Priority for a full audit:** medium — a precise theorem whose analytic half (§3.4, the monotonicity "each list then holds for every `n≥N`") was only read, not verified; nothing in the manuscript or Lean depends on it.

### Index-shift-conjugates.md (959 lines)
- **Kind:** mixture (elementary propositions about a relabelling, censuses, a calculus section, a literature check).
- **Subject:** The completely multiplicative prime shift `S_k(P(i))=P(i+k)` and the maps `L_k∘U_c∘S_k` it conjugates `3x±1` to; what a relabelling can and cannot show. Read in full (tables skimmed; §8 calculus read but not re-derived).
- **Main claims:**
  1. Prop. 1–3: `S_1` conjugates `Ũ_1` on all positive integers to the odd-to-odd map `U_c` on odd integers; `U_c` maps the integers coprime to 6 onto themselves, so `Ũ_2` is a conjugate surjection [proved in note; short arguments followed].
  2. Prop. 4: for `k≥3` the image of `S_k` is not invariant; kept share `∏_{i=3}^k (P(i)−2)/(P(i)−1)` [proved in note; followed; exact counts reproduced].
  3. Prop. 5: residues mod `m` (coprime to 6) along odd-to-odd orbits form a stationary Markov chain with independent geometric halving counts, in natural density; exact return laws `8/15`, `2/7`, `128/4095` [proved in note; the three constants re-derived by hand]. Prop. 6 (mean log-step `ln 3/4` in all three coordinates) [sketch: the tail estimate is only sketched, as the note says].
  4. Prop. 7 and "what fails": under the reflect convention `R_k` has a rank-`k` kernel and `T_c` does not descend for `k≥2` [proved in note; followed].
  5. Shift-square census `x≤10^7`, `j≤20`; first-drop and average comparisons over `n≤10^6` [computational]; constants `C_k` and equidistribution of `S_2(n)` mod 5 [heuristic, stated as such].
- **External inputs:** Mertens' theorem (asymptotic constant only); OEIS entries read from a GitHub mirror (A003961, A064989, A341515/6, A007097, …; `T_12…T_23` quoted from A007097, not recomputed); Matthews–Watts 1985 and Leigh 1986 cited for the residue chain; Sorenson–Webster 2017 for the helper's primality tests. One arXiv preprint is cited by title only and marked "not checked" (l. 901–904).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note states at l. 26–37 that a conjugacy preserves the orbit graph and nothing else, that "the Collatz conjecture in level-1 or level-2 coordinates is the same conjecture", and that nothing is claimed new. Spot checks (script `t03.py`): the 24-row table of `Ũ_1`, `Ũ_2` for both signs (l. 165–190), the images of the long `3x−1` cycle (l. 224), the kept shares 3/4, 5/8, 9/16, 33/64 for both signs, and `A_1(1..12)` (l. 673) all reproduce.
- **Triage class:** Paper proof, not audited (elementary; the censuses and the literature check are additional).
- **Priority for a full audit:** low — a relabelling study with correct self-limits; nothing downstream.

### Index-translation-null.md (613 lines)
- **Kind:** mixture (five short lemmas, then heuristic null models tested against exact censuses).
- **Subject:** What an "index-preserving return" (`the first orbit value ≤ n of P(n) equals n`) is worth as evidence: exact congruence constraints, measured "hub weights", and a comparison of the true lookup `P(n)` with 24 translated lookups `P(n+d)`. Read in full (tables skimmed).
- **Main claims:**
  1. Lemmas 0–4 and the band inequality `0 < −c(ln(p/n) − ln R) < s/(3n)`: gate at `2n`, no multiple of 3 is a return index, `3∤n` is the only congruence obstruction [proved in note; each followed on this reading].
  2. Mean share of starts returning to `n` is `κ/n`, `κ=1/E[H]=1.990499` [heuristic; matched by exact counts to 0.03 %]. Existence of the density `h_c(n)` is explicitly "not proved" (l. 154–160).
  3. Through `n=5·10^7` the true lookup gives 29 (`c=+1`) and 24 (`c=−1`) returns with `n≥20`, inside the range of the translated lookups: "the true lookup is not distinguishable from a translated one" [computational].
  4. The double return at 23 has model expectation 0.23 for `n≥20` [heuristic; the note declines to call this a probability that the discovery was accidental].
  5. Smooth location of return clusters via `li^{-1}(n)=Rn` with a Riemann-type correction, within 0.4 % [heuristic, fitted against census].
- **External inputs:** none for the lemmas; the censuses rest on a C++ checker (starts to `2^28`, indices to `5·10^7`); first-drop defined for `x≤10^9` by computation (l. 55–57).
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. One unexplained excess (45 returns for `P(n+3)`, l. 352–356) is reported as unexplained. Spot checks (script `t04.py`): the `c=−1` list of return indices up to 52 769 (l. 328–329) reproduces exactly; no return index below 6·10^4 is a multiple of 3 for either sign; twelve of the primes `P(11..35)` return to 23 under `c=+1` and exactly 31 and 83 under `c=−1` (l. 402–405); the `c=+1` returns 17452, 19996, 19997 of the table at l. 444–445 appear.
- **Triage class:** Heuristic or exploratory (a null-model study; its proved part is five elementary lemmas).
- **Priority for a full audit:** low — its conclusion is negative ("not distinguishable"), and nothing depends on it.

### interior_records.md (76 lines)
- **Kind:** proof note (with a finite enumeration as a cross-check).
- **Subject:** The record `W_{k,L}(x)` of the low `k` bits of `L` successive unsigned changes `|T^{i+1}x − T^i x|`, and a local height condition under which it is injective. Read in full.
- **Main claims:**
  1. Theorem: with `K=k+L≥6`, `R=2^{K−2}`, the record is injective on starts `x>2` that have a trajectory `x_{−b},…,x_f` inside `[1,H]` with no multiple of 3, for the three rows `(K even, b=1, f=4, H=4R+3)`, `(K odd, 1, 5, 6R+1)`, `(K odd, 2, 5, 15R/2+1)` [proved in note; the case analysis is dense and was read, not verified line by line].
  2. Corollaries: on one orbit equal records at admitted positions mean the same state; on a nontrivial positive cycle of maximum ≤ `H` all records differ; a counting bound `e ≤ (b+f+1)E` [proved in note, conditional on the theorem].
  3. Each cap is sharp at `H+1` in the uniform sense stated (three witness rows) [computational].
- **External inputs:** none.
- **Lean:** none found for this theorem. `OrbitFingerprint.lean` (`gap`, `two_gaps`, `least_gap`) treats the same unsigned change but proves a different statement (two adjacent full gaps, no low-bit truncation); it is not a formalization of this note.
- **Manuscript:** not in the manuscript (no occurrence of "low-bit" or "record" in this sense).
- **Red flags:** none seen on a triage reading. The note says "No bound on the maximum of a hypothetical cycle follows from the theorem." Test (script `t05.py`, independent brute force, my reading of "admitted"): injectivity holds for every `(k,L)` with `6≤K≤13` in all three rows (113 348 records); collisions appear at `H+1` for `K=7` (34 and 97; 98 and 161) and `K=8` (4 and 260), reproducing the three witness rows. For `K=6`, `K=12` and the `(K=11, b=2)` row my search found no collision at `H+1`; this does not contradict the note, which claims sharpness only "across all parameter choices in the row".
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — self-contained, small-case brute force agrees, nothing downstream.

### Interlacing.md (67 lines)
- **Kind:** proof note with a finite integer certificate.
- **Subject:** For a closed labelled residue walk modulo `m` (coprime to 6), a large modulus forbids an interlaced pair of branching residues, so the labelled transition counts determine the parity word up to rotation. Read in full.
- **Main claims:**
  1. Theorem: if `s/n ≤ 631/1000` and `m ≥ 3·2^{127n/128}`, two residues cannot occur in alternating order `u,v,u,v` with different outgoing labels at both marks of each; hence the connected balanced transition tensor determines the cyclic parity word [proved in note, using the branching theorem of `Resonant-flow.md` and a 1 296-case integer certificate `experiments/interlace.py`; logic read, the certificate not re-run by me].
  2. Small-modulus failure: the 8-step words from 151 and 291 have equal labelled counts modulo 5 and are not rotations [computational example].
  3. Specialization to `m = D = 2^n − 3^s` for a *hypothetical* family of cycles with `log_2 D = n − o(n)`; "does not exclude cycles" [stated as a conditional remark].
- **External inputs:** none (depends on the note `Resonant-flow.md` and on `experiments/interlace.py`).
- **Lean:** none found. `Transition.lean` (`walk`, `cycle`, `swap_cycle_iff`, …) and `TraceRecovery.lean` formalize neighbouring congruences only; the manuscript itself says the certificate "has not been formalized".
- **Manuscript:** this is `thm:interlace`, lines 4836–4890, with the same hypotheses, the same coefficient table and the same example modulo 5 (4892–4897); status sentence at 4899–4904. The manuscript cites the script, not the note, which is why the note counts as "uncited". The manuscript version was audited (`audit/manuscript-L2863-4935.md`, entry `thm:interlace`: logic checked, script re-run, brute force for `n≤12`; INVENTORY row 92, Paper-only).
- **Red flags:** none seen on a triage reading. The note states that the result "does not exclude cycles" and that the two example trajectories are not integer cycles.
- **Triage class:** Paper proof, not audited (the note); its manuscript counterpart has a manuscript-level audit.
- **Priority for a full audit:** medium — it is the source of a manuscript theorem that is paper-only; the manuscript audit already covers the argument, so a note-level audit would mainly confirm that note and manuscript agree.

### Intermediate-prime-budget.md (277 lines)
- **Kind:** proof note (ineffective, built on an external theorem) with an exact-arithmetic checker.
- **Subject:** For a genuine arc made of at most `r` chunks (powers of words from a fixed finite dictionary), a joint bound on the 2-adic, 3-adic and selected `p`-adic valuations of the "cleared prefix observations" `F_j = 3^s X + Σ_{i<j} C_i`, allowing intermediate chunk boundaries to be charged. Extends `Mixed-center-budget.md`. Read in full.
- **Main claims:**
  1. Statement (2): for every `δ>0` there are *ineffective* `H_0, K` (depending on dictionary, `r`, the fixed prime set `S`, `δ`) such that, when all chunk boundaries exceed `H_0`, `2^{D_2} 3^{D_3} ∏_{p∈S∖{2,3}} p^{Σ_{j∈I_p} v_p(Z_j)} ≤ X^{1+δ}` for the three admissible selection rules [proved in note given the p-adic Subspace Theorem; the argument was read and its bookkeeping (product formula, height bound `A ≤ C X^a`) followed, not verified in detail].
  2. §2 local-product lemma: `A ∏_p ∏_j |L_{p,j}(A,C)|_p ≥ A^{−η}` for forms with `A`-coefficient 1 and small `S`-unit corrections, by induction on the number of corrections, eliminating exceptional subspaces [proved in note; this induction is the new step and deserves a real check].
  3. §4: a naive product over all observed valuations is false (pure `1^k` chunk, same value seen twice); two *distinct* prefixes can both have valuation exactly `h` at 5 (word `1 0^b 1`, `b=4·5^{h−1}`) [proved in note; the identities `F_first=9(x+1)`, `F_last=9(x+1)+6(2^b−1)` and `v_5(2^b−1)=h` re-derived by hand].
  4. §5: consequences for saturated arcs; "there is no unconditional cycle exclusion or divergence proof here" [stated limits].
- **External inputs:** the p-adic Subspace Theorem in the form of Evertse, *Diophantine Approximation* ch. 9, Theorem 9.2 (ineffective); the composition identity of `Mixed-center-budget.md`.
- **Lean:** none found (no Lean module mentions the Subspace Theorem, `S`-units, or chunk dictionaries; `MixedDigits.lean` concerns a different "mixed" object).
- **Manuscript:** not in the manuscript. The manuscript uses Evertse/Subspace arguments of the same family at 1119–1147 (`lem:window`), 1282 and 1663 ff., but not this multi-observation budget. The note says "No Lean or manuscript changes".
- **Red flags:** unconfirmed concern only: the induction of §2 (l. 104–140) relies on the claim that after eliminating one correction coordinate "every selected evaluated value is preserved exactly … the distinctness and valuation gap conditions survive" and that thresholds can be taken uniformly over finitely many subspaces and menus; I found no error, but this is exactly the kind of step that needs a line-by-line audit, and the note corrects an index typo of its predecessor (l. 150–153), which shows the formulas have already needed repair once. No wording suggests a cycle or divergence result.
- **Triage class:** Conditional (p-adic Subspace Theorem; ineffective).
- **Priority for a full audit:** medium — a strong-looking ineffective theorem with a delicate new induction; nothing in the manuscript or Lean depends on it.

### Inverse-ballot-compatibility.md (179 lines)
- **Kind:** proof note (classical ballot/random-walk counting applied to prefix filters), with exact counts.
- **Subject:** The number of binary words of length `q` all of whose prefixes satisfy `S_i − p·i > −c` (`p = log_3 2`) is `Θ_c(2^{αq}/q^{3/2})`; consequences for the number of incoming paths at a would-be cycle minimum and for the number of integers passing a local minimum test. Read in full.
- **Main claims:**
  1. (1): `|L_q(c)| = Θ_c(2^{αq} q^{−3/2})`, `α = H_2(log_3 2)` [proved in note; upper bound by a three-piece split with a survival estimate (2), lower bound by a cycle-lemma rotation; read, not checked in detail].
  2. (3): for a fixed target `m`, the number of depth-`d` incoming paths with `r` odd inversions, all predecessors `>m` and units mod 3, with `0 < p·d − r ≤ C_0`, is `O(d^α/(log d)^{3/2})` [proved in note, using (1) and the interval bound of `Inverse-layers.md`].
  3. (4): the number of `m ≤ H` passing the first-`⌊log_2 m⌋`-step minimum test is `O(H^α/(log H)^{3/2})`; this bounds possible minima of primitive cycles with period `> ⌊log_2 H⌋` [proved in note; the inequality `S_i − p·i > −j/(3·2^j ln 3)` re-derived].
  4. Sharpness: the local `q`-step language itself has `Ω(2^{αq}/q^{3/2})` realizable words, so "a stronger bound on the same barrier alone cannot suffice" [proved in note].
- **External inputs:** none (ballot estimates are proved in the note; Stirling).
- **Lean:** none found (no ballot/prefix-language count in Lean; `PrefixGap.lean` is attached to `Reverse-addresses.md` and proves an integer gap, not this count).
- **Manuscript:** not in the manuscript (no "ballot", no `q^{3/2}` saving). The manuscript's shell and prefix counts (≈ l. 436–460) use endpoint/prefix tests computed exactly, not this asymptotic.
- **Red flags:** none seen on a triage reading. The note says the result is "not a cycle exclusion", that the Bernoulli measure is "NOT an assumption that Collatz parities are independent", and that novelty is not established. Test (script `t06.py`, exact DP with integer comparisons `3^S > 2^i`): `|L_q(0)|·q^{3/2}/2^{αq}` = 5.3, 7.0, 8.6, 9.6, 9.7, 10.1 at `q` = 32…1024 (bounded, consistent with `Θ`), and the full-prefix/endpoint-only ratios 4.136 %, 1.644 %, 0.828 % at `q` = 128, 512, 1024 reproduce the note's figures (l. 170–171).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary and numerically consistent; only a logarithmic saving; nothing downstream.

### Inverse-layers.md (139 lines)
- **Kind:** proof note with finite tables (expository in tone).
- **Subject:** The inverse tree of the shortened map: the exact congruence for a reverse word, an explicit interval containing all proper incoming ancestors of a would-be cycle minimum, and finite counts of locally admissible incoming words for one example period. Read in full.
- **Main claims:**
  1. (1): a reverse word with O-positions `e_j` gives ancestor `x=(2^d y − B)/3^r`, `B=Σ3^{j−1}2^{d−e_j}`, legal iff `y ≡ B·2^{−d} (mod 3^r)` [proved in note; classical; example `DDOOODO` at 47 re-computed].
  2. (2): at a minimum `y`, proper incoming ancestors lie in an explicit interval, so at most `1+⌊(B_max−B_min)/3^r⌋` paths per target, independent of `y` [proved in note; read].
  3. "Uniform growth": with `r=⌊pd⌋` the number of paths to a fixed target is `O(d^{H_2(p)}/√log d)` [sketch-level proof; superseded by the `(log d)^{3/2}` bound of `Inverse-ballot-compatibility.md`].
  4. Finite counts for the example `(period 512, 323 odd)`: fewer than `2.2·10^69` incoming words can qualify; all-`r` version below `3.74·10^133`, a fraction `<10^{−20}` of the prefix-admissible words [computational, exact integers; "gives no exclusion of the period as a whole"].
  5. Repetition test: a reverse word repeats `t` times from `y` iff `Q^t | Δ`, forward `u` times iff `P^u | Δ` [proved in note; read].
- **External inputs:** none needed; Applegate–Lagarias and Lagarias cited for the classical inverse tree and rational cycles. The example period comes from `Reverse-anchor.md`/`Reverse-addresses.md` (other batch).
- **Lean:** none found for this note. `InverseLift.lean` (`digit_unique`, `odd_family`) is attached to `Precision-budget.md`, and `PrefixGap.lean` to `Reverse-addresses.md`; neither states (1) or (2).
- **Manuscript:** not in the manuscript as such.
- **Red flags:** none seen on a triage reading. "Thus no positive integer cycle contains a multiple of three" (l. 16) is the classical fact, correctly derived. The note says the open step "is to eliminate all admissible histories for all possible periods" and that excluding cycles "would still leave the question of escaping orbits". Spot checks (script `t08.py`): the ancestor tables for targets 3 and 5 (l. 20–23) and the two 9-step ancestors 1462, 1463 of 695 with `695→…→587` reproduce.
- **Triage class:** Paper proof, not audited (claim 3 superseded by `Inverse-ballot-compatibility.md`).
- **Priority for a full audit:** low.

### Inverse-residue-depth.md (200 lines)
- **Kind:** proof note with finite checks.
- **Subject:** How many odd inverse steps `G_e(x)=(2^e x−1)/3` are needed from a target `y` (coprime to 6) to reach every residue class modulo `m` (coprime to 6), keeping all ancestors units mod 3; plus a Fourier/mixing statement for a specific uniform measure on inverse choices. Read in full.
- **Main claims:**
  1. Theorem: at each exact odd depth `r ≥ b+3+⌈log_3 m⌉` (`b=1+v_3(ord_m 2)`), every class mod `m` occurs among the ancestors, with any prescribed unit class mod `3^b`, all exponents in `[3, L+2]` [proved in note; construction read, digit-representation induction not verified line by line].
  2. §3: under the uniform measure on the `H` admissible exponents per step, the residue process mod `m` after the first `b` steps is an independent affine walk with explicit Fourier coefficients (2); for `m=5`, `y=557`: `q_i = 1/5 + (3/10)(−1/4)^{i−1}` [proved in note; first four values re-computed].
  3. §4: uniform mixing bound (3) for composite `m` [proved in note; the digit-transition argument was read only].
- **External inputs:** Monks–Monks–Monks–Monks (arXiv:1204.3904), Theorem 4.1 and Lemma 4.3, cited as prior reachability results; not used in the proof.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note states that the construction "deliberately increases backwards, so it cannot supply a smaller ancestor for a least-counterexample argument". Test (script `t07.py`, exhaustive over all exponent choices in `[3,L+2]`, residues tracked modulo `m·3^k`): for `m` = 5, 7, 11, 13, 17, 19, 23, 25, 35 and `y` = 1, 5, 7, 11, 557, every pair (class mod `m`, unit class mod `3^b`) is reached at depths `r_0` and `r_0+1`, and exactly `H` exponents are admissible at every step. (`m=49, 55` were not finished; my run was stopped for time.) The values `q_1..q_4 = 1/2, 1/8, 7/32, 25/128` were not re-printed because of the stop; they follow from the stated recursion `q_{i+1}=(1−q_i)/4`, which I checked by hand from `q_1=1/2`.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a constructive reachability statement of a known type; nothing downstream.

### Inverse-rules.md (122 lines)
- **Kind:** proof note with exhaustive finite census.
- **Subject:** Classification of the arithmetic predicate "the reverse word `w` gives an integral, 3-unit path at target `m`" by a ternary address; minimal conflicts between such predicates; what groups of paths can be simultaneously maximal. Read in full.
- **Main claims:**
  1. (1): a word with `r` odd inversions is realized at `m` iff `m ≡ a (mod 3^r)` and `m ≢ a (mod 3^{r+1})` for its address `a`; every unit address occurs; `2·3^r` distinct predicates at level `r>0` [proved in note; read].
  2. Minimal conflicts between individual path predicates have size 2 or 3 only, also with floors and a common cap [proved in note; read; the three-word example re-computed].
  3. §3: any nonempty set of leaves can be the exact maximizer set of a *selected* group; any finite downward-closed compatibility pattern is realizable [proved in note, constructive; read only].
  4. §4: for *complete* first-O groups, a pairwise test fails at depth 10 (`m ≡ 4 mod 9`, groups `e=2,6,8`); census through depth 27: minimal conflicts of size 2 (1 654 063) and 3 (1 900), none larger [computational]. Whether size ≤ 3 always holds is stated as an open question.
- **External inputs:** none; Applegate–Lagarias cited for pruned inverse trees.
- **Lean:** `RuleQueries.lean` (`determines_iff_lookup`, `segment_iff`, `unique_ancestor`, `admission_does_not_determine_return`, …) is attached to the linked `Collatz-questions.md`; it formalizes the logical point that admission of a path does not determine closure, which is an ingredient of this note's framing, not its classification theorems. Nothing in Lean states (1), the conflict classification or the census.
- **Manuscript:** not in the manuscript (the manuscript's grammar/rule material at l. 2679–2807 is a different object).
- **Red flags:** none seen on a triage reading. The note says "No bound on the number of alternatives alone forces an orbit to close or excludes a nontrivial cycle." Spot checks (script `t08.py`): `DODDDD`, `DDDODD`, `DDDDDO` are realized exactly for `m ≡ {1,4}`, `{1,7}`, `{4,7} (mod 9)` (so they forbid 7, 4, 1 as stated); the simultaneous counts at `m = 31, 1219, 1615` for groups `e=2,6,8` at depth 10 are (7,4,3), (10,2,3), (10,4,1), as in the table at l. 82–86.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low.

### Joint-sparse-clock.md (83 lines)
- **Kind:** proof note with a finite reachability certificate (JavaScript, BigInt).
- **Subject:** Several positive starts with fixed differences followed on one shared dyadic lift, in the coordinate `X=T^t(x)+1` with a budget `E` of even inputs per row; when can synchronized, non-merged, equal-count trajectories be arbitrarily long? Read in full.
- **Main claims:**
  1. §1: the determinant recurrence `2D'_i = 3D_i + u_i 3^{a_i+1} − u_0 3^{a_0+1}`, `u_i = u_0 xor (D_i mod 2)`, is exact and every permitted branch is realized by a positive lift [proved in note; the recurrence re-derived by hand].
  2. §2: if every normalized zero state is "dead", the duration is `O_{r,E}(log(W+1))` independent of height; conversely a live zero state gives arbitrarily long equal-count non-merged trajectories with fixed offsets [proved in note; read].
  3. §3: sharp thresholds: bounded duration holds up to `E = 2, 5, 7, 13` for `r = 2, 3, 4, 5` rows, with explicit witnesses at `E+1` [computational: finite reachability search, not a closed form].
  4. §4: for three 3-unit starts within width ≤ 32 the exact maximal durations at budgets 2..5 are 11, 16, 22, 27; hence a packing bound "width ≥ 33⌊(R−1)/2⌋" for `R` synchronized rows of length ≥ 28 with ≤ 5 evens [computational + short argument]. "It does NOT force synchronized rows" on an arbitrary orbit.
- **External inputs:** none (Lagarias 1985 cited for classical parity coding).
- **Lean:** none found for the automaton or the thresholds. (`SparseCarry.lean` is the manuscript's "sparse carry identity / ternary carry tree", a different object.)
- **Manuscript:** not in the manuscript (no "sparse clock"; the note says "No new Lean or manuscript changes").
- **Red flags:** none seen on a triage reading. Test (script `t09.py`, direct scan, not the automaton): for pairs `(x, x+d)`, `d ∈ {1,2,3,5,7}`, the longest synchronized equal-count non-merged duration with ≤ 2 evens per row is the same (8–11) for `x < 2^12, 2^16, 2^20`, while with ≤ 3 evens it grows with the range for `d = 1, 2, 3` (13, 17, 21), and the family `x = 2^{k+1}w − 2`, `x+1` reaches length ≥ `k+8`. This agrees with the threshold `E=2` for two rows; the thresholds for 3–5 rows were not tested by me.
- **Triage class:** Paper proof, not audited (thresholds depend on an unverified-by-kernel finite search).
- **Priority for a full audit:** low.

### Matula-envelope.md (253 lines)
- **Kind:** proof note with one finite certificate.
- **Subject:** The Matula–Göbel edge count `g` (`g(p_i)=1+g(i)`, additive): the sharp bound `g(n) ≤ ⌊log_a n⌋` with `a=5^{1/3}`, the integers attaining it, and how often it can be attained along distinct consecutive states of the shortened map. Read in full.
- **Main claims:**
  1. §1: `g(n) ≤ log_a n` with equality exactly at powers of 5; on integers coprime to 6, `g(n)=⌊log_a n⌋ ⇔ n=5^k u`, `u∈{1,7,11,13,23,121}` [proved in note; read; confirmed numerically to 2·10^6].
  2. §2: every finite odd itinerary can have an integer peak at any chosen position, with a gap `≥ c log k − O(1)` to the other positions [proved in note; uses Rosser–Schoenfeld `p_i > i log i`; read, not checked in detail].
  3. §3: the pairs `x→U(x)` coprime to 6 with peaks at both ends are exactly `1→1, 5→1, 7→11, 13→5, 23→35` [proved in note by a case analysis mod 4, 8, 13; confirmed numerically to 2·10^6].
  4. §4: `Σ_{5∤u} R(u)^{−4} ≤ 400` [finite integer certificate plus analytic tail; the induction on `S_X` read, not checked in detail].
  5. §5: among `N` distinct consecutive states, `#{R(n_t) ≤ Z} ≪ √N·Z²`, so only `O(√N)` peaks; mean deficit `≥ ¼ log_a N − O(1)` [proved in note from 4; read]. "They do not bound the magnitude of the states or imply convergence."
- **External inputs:** Rosser–Schoenfeld (3.12), `p_i > i log i`; the finite product over `i < 100 000` computed by `experiments/matula_orbits.py`.
- **Lean:** none found (no Matula or prime-index material in Lean).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tests (script `t10.py`): for all `n ≤ 2·10^6`, `5^{g(n)} ≤ n³` with equality only at powers of 5; the integer peaks coprime to 6 are exactly the `5^k u` with `u` in the stated list; the consecutive-peak pairs are exactly the five listed.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a self-contained statistic of prime-index trees; nothing downstream.

### Matula-prime-starts.md (218 lines)
- **Kind:** proof note, conditional on external theorems (analytic number theory).
- **Subject:** A Gaussian limit for the Matula edge count `g(T^h p)` at a fixed time `h` after a uniformly chosen prime start `p ≤ X`. Read in full; the sieve bookkeeping of §§2–4 was read but not checked.
- **Main claims:**
  1. For each fixed `h ≥ 0`, `(g(T^h p) − C log X)/√(D log X) ⇒ N(0,1)` over primes `p ≤ X`; for `h ≥ 1` also conditioned on a fixed odd-start parity prefix [proved in note *subject to* a December 2026 preprint; sketch-level in places].
  2. Reduction: `g(T^h p) = g(3^s p + b) − h` on each parity class, so the claim is a limit law for an additive function at shifted primes `ap+b` in a progression [proved in note; elementary].
  3. Explicit non-claims: no joint law, no statement about a single prime orbit [stated].
- **External inputs:** de la Bretèche–Tenenbaum (Ann. Inst. Fourier, Theorems 1.2–1.4) for the integer Gaussian law; **S. D. Hughes, "Two-point Chowla and multiplicative functions at shifted primes", arXiv:2612.15815v1 (9 Dec 2026), Theorem 3** — the note itself says "Treat that recent preprint as an external hypothesis"; Bombieri–Vinogradov; Mertens.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** (i) unconfirmed concern: the whole `h ≥ 1` case rests on a nine-day-old unrefereed preprint whose existence and Theorem 3 I did not check (not opened from here); the note is explicit about this dependence (l. 23–27). (ii) unconfirmed concern: equation (1) applies the preprint's theorem to `f_X`, which depends on `X`; the note asserts the theorem "permits dependence on X" (l. 68–69) — this must be checked against the actual statement. Nothing here concerns Collatz termination.
- **Triage class:** Conditional (Hughes preprint arXiv:2612.15815v1, Theorem 3; de la Bretèche–Tenenbaum; Bombieri–Vinogradov).
- **Priority for a full audit:** low — conditional on an unverified preprint, about a tree statistic, with no downstream use; an audit would have to start with the preprint.

### Matula-spectrum.md (198 lines)
- **Kind:** proof note, conditional on an external theorem, with a small numerical table.
- **Subject:** Two-point correlations of the phase `f(n)=z^{g(n)}` (`g` the Matula edge count, `z=e^{2πiθ}`, `θ` irrational) along the shortened map, averaged over starting integers. Read in full; the transfer from logarithmic to ordinary averages was read, not checked.
- **Main claims:**
  1. (1): along a set of cutoffs of upper logarithmic density one, `(1/X)Σ_{n≤X} f(T^{i+h}n)·conj f(T^i n) → (z̄/2)^h` [proved in note given Klurman–Mangerel–Teräväinen; ensemble averages over starts, not along one orbit, and not through every cutoff — the note says so].
  2. The non-pretentiousness step: `f^k` cannot pretend to `χ(n)n^{it}`, using `f(p_{bn})/f(p_n)=f(b)` and `g(2),g(3),g(5)=1,2,3` [proved in note; read].
  3. Limiting second moments have a Poisson-kernel spectral density (no atom) [follows from 1].
  4. Finite check for `θ=√2−1`, `n ≤ 10^6` [computational].
- **External inputs:** Klurman, Mangerel, Teräväinen, "On Elliott's conjecture and applications" (arXiv:2304.05344), Lemma 6.1 and Theorem 7.1/(7.8); the prime number theorem.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading; the scope limits (upper logarithmic density, ensemble not orbit) are stated at l. 37–39. Test (script `t11.py`): the table rows for lags 1 and 2 reproduce to six decimals (0.499397 / 0.001269 and 0.250045 / 0.000956).
- **Triage class:** Conditional (Klurman–Mangerel–Teräväinen two-point Elliott results).
- **Priority for a full audit:** low.

### Mechanical-extremum-stability.md (87 lines)
- **Kind:** proof note with exhaustive finite tests; asymptotic part uses an external estimate.
- **Subject:** For a primitive parity word with positive clock `D=2^n−3^s`, an "indexed displacement" count `m` from the upper mechanical word, a local carry cap at unmoved ("anchor") positions, a denominator certificate from an anchored agreement run, and consequences for hypothetical integer cycles. Read in full.
- **Main claims:**
  1. (1): `F − H_0 ≥ (m/4)·3^{s−1}`, so the minimum rational state is at most `F/D − m·3^{s−1}/(4D)` [proved in note].
  2. (2)–(3): at every anchor `0 < H_i ≤ s·2^n`; if `s−2m ≥ 2` and `ℓ=⌊(s−2m−2)/M⌋` then `G·2^ℓ < s·2^n` and `Q > (δ/s)2^ℓ` [proved in note; uses the agreement-run step of `Near-mechanical-denominators.md`].
  3. (4): `m > (s−2−2L_0)/(2+4L_0)`, `L_0=1+log_2(sQ/δ)` [proved in note].
  4. (5): for any unbounded family of hypothetical primitive positive integer cycles, `m = Ω(n/log n)`; relative gap `Ω(1/log n)` below the mechanical extremum when `δ ≤ 1/2` [conditional on a two-logarithm lower bound for `δ`].
- **External inputs:** a Baker-type two-logarithm bound (`δ ≥ c n^{−C}`), cited via the earlier note; the classical mechanical extremum (Halbeisen–Hungerbühler 1997; arXiv:2607.24844 "abstract reviewed"; rstation.ai papers) — cited for context, not used in the proof.
- **Lean:** `CarryCalculus.lean` `rot_agreement_two_le` (l. 2264) is the agreement-run ingredient; anchors, the displacement count and the theorem itself are not formalized (INVENTORY rows 75–76 say the same).
- **Manuscript:** this is the subsection "Stability of the mechanical extremum via anchored agreements", lines 3804–3888, including the theorem "Anchored denominator and extremal stability" (3824–3841), the same counterexample `r=2, m=s−1`, and the same test counts (13 723 words, 58 139 caps, 17 046 divisibilities, 2 084, 41, 1 468). The manuscript cites the script, not the note. Manuscript-level audit: `audit/manuscript-L2863-4935.md` entries "unlabeled thm near line 3824" (finite part: "Correct", tested `n ≤ 15`; asymptotic part: Conditional on Baker–Wüstholz 1993).
- **Red flags:** one wording issue, confirmed by reading: l. 67 calls (5) "an unconditional asymptotic bound", although it depends on the external two-logarithm estimate announced in the header (l. 3) and used at l. 63; the manuscript audit classes the same statement Conditional. Otherwise none; the note says "No result forces a general cycle to attain the forbidden region" and "Neither scalar problem is solved."
- **Triage class:** Paper proof, not audited (the note); the identical manuscript theorem has a manuscript-level audit (Paper-only for the finite part, Conditional for the asymptotic part).
- **Priority for a full audit:** medium — source of a manuscript theorem; the argument has already been checked once at manuscript level, so the note audit would mainly confirm agreement and correct the word "unconditional".

### Merged-endpoint-budget.md (48 lines)
- **Kind:** proof note with an exact rational computation.
- **Subject:** Counting each endpoint once when several parity prefixes lead to the same odd return ("merged endpoints"), to sharpen the manuscript's effective reciprocal bound for odd inputs above `L=3·2^123`. Read in full.
- **Main claims:**
  1. Deterministic incompatibility: `305+128t` and `307+128t` have 7-bit words `1010001`, `1100100` and the same endpoint `65+27t`, so no set on which the odd-return map is injective contains both [proved in note; verified numerically for `t<200`].
  2. Key lemma: at a cut `h`, the pair `(b, y mod 3^{b+1}2^{k+1−h})` determines the endpoint for `L < x ≤ X` (no wrap), hence the start on an injective set [proved in note; the no-wrap and image-cardinality steps are in Lean, the application to the odd-return map and the enumeration are paper arguments, as the note says].
  3. Numerical result: total bound `0.014166939431 < 0.014167` (cut `h=20`), a 13.6 % reduction from the previous certificate; consequence "homogeneous factor at most 1/1.0144 suffices for a strict drop" on a distinct segment with all odd inputs above `L` and coprime to 3 [computational, exact rationals rounded up; "The numerical theorem has no kernel certificate"].
  4. Limit: a fixed cut cannot gain an exponential factor in `k` [proved in note; read].
- **External inputs:** none (Barina cited for context); the hypothetical "specified clock" figure comes from `Reverse-anchor.md`.
- **Lean:** `MergedEndpoint.lean`: `merged_endpoint_window` and `merged_endpoint_card` — exactly the no-wrap step and the finite-image cardinality under explicit hypotheses (`L < x ≤ X`, `c x < m·L`, injectivity of `x ↦ m·x + c x`). They are ingredients; the dynamical injectivity, the enumeration and the numerical bound are not in Lean.
- **Manuscript:** paragraph "An effective bound for high positive inputs", lines 414–465 (the constant `0.014166564541` at 456 and the script `merged_budget.py` at 455). The manuscript does not name the note. Manuscript-level audit: `audit/manuscript-L0034-0763.md`, entry "unlabeled bound near line 420" (argument followed step by step, arithmetic re-derived, script re-run; status Conditional on the computation); that audit lists this note's internals as "not audited in depth" (its item 8).
- **Red flags:** none seen on a triage reading. The note states that neither the hypothesis nor a conflicting pair is forced, and claims no new verification range or asymptotic exponent.
- **Triage class:** Lean-backed in part (`merged_endpoint_window`, `merged_endpoint_card` cover the no-wrap/cardinality step only); the bound itself is Conditional on the computation `experiments/merged_budget.py`.
- **Priority for a full audit:** high — the manuscript's effective bound (414–465) and a Lean module rest on this note's counting argument, and the manuscript audit explicitly left the note's internals unaudited.

### Minimum-anchored-inverse-compatibility.md (91 lines)
- **Kind:** proof note with exact checks (a finite decision procedure for partially specified cycle words).
- **Subject:** For a hypothetical primitive positive cycle with clocks `(n,s)` whose word is `P·G·S` read from the cycle minimum `m` (known prefix `P`, known suffix `S`, unknown gap `G`): an explicit interval for `m`, two congruence clocks (mod `2^{|P|}` and mod `3·3^{|S|_1}`), a carry envelope for the gap, and a unique decoding of the gap. Read in full.
- **Main claims:**
  1. `1 ≤ m ≤ ⌊(q s 2^n − 1)/(3D)⌋`, plus prefix upper bounds and suffix lower bounds from minimality [proved in note; elementary].
  2. Joint CRT classes mod `3·A_S·B_P`; an empty intersection with the interval excludes all middle words [proved in note].
  3. "Exact completion theorem": the finite construction returns precisely all completions; each anchor has at most one completion [proved in note; the carry decoding by parity is standard; read, not checked in detail].
  4. Example: `(n,s)=(2593,1636)`, `P=111101101101`, `S=100011110000`: no positive primitive cycle has these minimum-anchored windows and clocks [computational, exact; reproduced by me].
- **External inputs:** none (the note stresses that no external cycle-length estimate is used).
- **Lean:** none found for the anchor interval, the joint clocks or the completion theorem. (The two-sided run-signature CRT it builds on belongs to the cited note `Run-signature-integrality.md`.)
- **Manuscript:** not in the manuscript as such (the manuscript's run-signature and finite-certification paragraphs at ≈ 974–1004 are the ingredients it cites).
- **Red flags:** none seen on a triage reading. The header says "not a proof of Collatz"; the example is "conditional on those fixed windows, not exclusion of the entire (2593,1636) cell"; 1 141 capped patterns are reported as not excluded. Test (script `t12.py`, independent implementation of §1): for the `(2593,1636)` example I get `I=[1,583560]`, clocks `3183 mod 4096` and `572, 86 mod 729`, joint classes `1105007, 2100335 mod 2985984`, and no joint anchor — exactly the note's figures; the three `(27,17)` examples give 0, 1 (anchor 11) and 4 joint anchors, as stated.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — conditional on prescribed windows; nothing downstream.

### Mixed-341.md (336 lines)
- **Kind:** proof note with a finite potential certificate (and a sharpness analysis in a modular model).
- **Subject:** For cycles (and open stretches) of the odd-to-odd `3x±1` map, a joint bound on the number `u` of visits to multiples of `341=11·31` and `v` of visits to multiples of `341²`. Read in full (the envelope and other-multiplier sections more quickly).
- **Main claims:**
  1. `163(u+v) ≤ 11N + 23s` on every cycle of positive odd integers (`N` halvings, `s` odd states), hence `u+v < s/4` [proved in note by a potential function on residues mod `341²`; finite certificate; reproduced by me].
  2. Open stretch of `s` odd steps: `163(u+v) ≤ 11N + 23s + 292`; hence every positive integer orbit of either map has `limsup (u+v)/s < 1/4`, "whether or not it ever repeats" [proved in note; uses `N/s ≤ log_2 3 + o(1)` on a non-repeating orbit, which is correct because such an orbit is unbounded below only in the sense `x_s ≥ 1`].
  3. The line is sharp in the modular model (words `W_1`, `W_2`), attained by positive *rational* cycles; "Sharpness for integer cycles is unknown" [proved in note; the `W_2` cycle reproduced].
  4. Exact modular envelope with 16 vertices; fixed-price piecewise bound; analogues for `5x+1` (`128(u+v) ≤ 9N+12s`) and `7x+1` (`128(u+v) ≤ 4N+31s`) [computational certificates; the balance certificates for 5 and 7 reproduced].
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note says the theorem "gives no reason that a hypothetical cycle must meet either modulus". Test (script `t14.py`, independent implementation of the "direct balances" procedure of the last section on all `2·116281` edges): for `a = 3, 5, 7` the scan stabilizes after 34, 29, 29 passes, both inequalities hold at every residue, the balances lie in `[0, K]` with `K = 292, 235, 221`, and the numbers of equality edges are 78 295, 110 102, 74 287 — all as in the note's table. The `W_2` plus-sign cycle has denominator 30 581 and the seven listed numerators. The example `(1000,1585,180,80)` passes the two separate tests and fails the joint one (42 380 > 40 435).
- **Triage class:** Paper proof, not audited (with a finite certificate that I re-computed independently for the three central bounds).
- **Priority for a full audit:** low — correct on the evidence available, and of no use against cycles by its own account.

### Mixed-blocks.md (125 lines)
- **Kind:** proof note with numerical certificates for one specific clock pair.
- **Subject:** Necessary conditions on a primitive positive rational cycle: starts below `2^k` have distinct next-`k`-bit factors; consequences when the cyclic word is cut into two block types with free internal patterns; a denominator bound for two fixed layouts. Read in full.
- **Main claims:**
  1. (1)–(2): `λ < QS/x_*`, and all starts with `Q·S·M_j·e^λ/λ ≤ 2^k` have pairwise distinct next `k` bits; factor-complexity bound `p(k) ≥ min(n, 1+f+r)` [proved in note; read].
  2. For the 38-digit pair `(n,s)` (a convergent-type pair), any positive integer cycle has 2 179 consecutive starts with distinct next 1 054 bits [proved in note with rational enclosures; constants re-computed by me].
  3. §2: with a cut into blocks of types `U` (1054 bits, 665 ones) and `V` (485 bits, 306 ones): the first 6 715 125 `U`-blocks from the boundary minimum differ; 24 identical initial layouts force `Q > 2^{23625}` [proved in note; the three numerical inequalities re-computed].
  4. §3, (3): for two fixed layouts, `λ < h(R+v−1)/(aLb)` with `h=gcd(QW,D)` [proved in note; read, not checked in detail].
- **External inputs:** none (enclosures of `log 2`, `log 3` by explicit series).
- **Lean:** none found for these statements; the note itself says they are "separate from the Lean closure theorem" (`ResonantClosure.lean`).
- **Manuscript:** not in the manuscript (the pair `(n,s)` and the gap `8653·10^{−42}` appear only in notes; `Merged-endpoint-budget.md` and `Inverse-layers.md` reuse the same "specified clock").
- **Red flags:** none seen on a triage reading. The note says "There is no assertion that a nontrivial integer cycle exists there", "A forced cut of the form in section 2 has not been proved", and that the arguments "say nothing about nonperiodic escape". Tests (script `t13.py`, 150-digit decimals and exact integers): `λ·10^{42} = 8653.52…`; `gcd(n,s)=1`; `u, v` as stated and consistent with `(n,s)`; `log_2(s e^λ/(3λ)) = 249.66 < 250`; `3^{1374} < 2^{2178}`; `K·L/B + λ = 422.92·log 2 < 423 log 2`; `(A/B)^{23}(a/b) = 0.99998 < 1−λ`; `log_2((u·2^{389}+v·2^{179})/λ) = 630.84 < 631`.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low.

### Mixed-center-budget.md (191 lines)
- **Kind:** proof note (ineffective, built on an external theorem) with exact checks.
- **Subject:** For a genuine arc made of at most `r` chunks from a fixed finite dictionary of words, with shifted heights `X, Y` relative to the words' rational fixed points: a single joint budget for the dyadic length, the 3-adic valuation and the larger endpoint valuation at each fixed extra prime. Read in full.
- **Main claims:**
  1. (1): `2^{k+v_2(Y)} 3^{v_3(X)} ∏_{p∈S∖{2,3}} p^{max(v_p X, v_p Y)} ≤ C X^{1+δ}` with `C` depending on `r`, dictionary, `S`, `δ` [proved in note given Evertse 1984 Theorem 2; the trace identity, the removal of zero subsums and the place selection were followed on this reading; ineffective constant].
  2. Sharpness of the coefficient 1 (`x=2^k−1`, `y=3^k−1`) [checked by hand].
  3. (2): `n ≤ C_λ λ^N (1+log_2 m)` for a primitive cycle of period `n`, minimum `m`, `N` dictionary chunks; hence `N/log n → ∞` along any unbounded family of primitive cycles, over any fixed finite dictionary [conditional on Evertse and on a Baker-type bound (Simons–de Weger 2005) for `m` against `n`].
  4. Localized form for high arcs; explicit non-claims ("not a forced prime incompatibility or general scalar descent theorem").
- **External inputs:** Evertse, "On sums of S-units and linear recurrences" (1984), Theorem 2 (ineffective); Simons–de Weger 2005, Lemma 12 and Corollary 13, for claim 3.
- **Lean:** none found.
- **Manuscript:** not in the manuscript in this generality. The manuscript's `lem:window` (1121–1147) and the theorem `N/log s → ∞` (1149–1158) are the same Evertse argument for "nodes" with a single centre; this note generalizes to arbitrary fixed dictionaries with changing centres and extra primes. The note says "No new Lean or manuscript change". `Intermediate-prime-budget.md` extends it (and records that an index in this note's composition identity was corrected).
- **Red flags:** none seen on a triage reading. The note states that the result "does not rule out one nontrivial cycle, primitive words of high dictionary complexity, or arbitrary varying dictionaries".
- **Triage class:** Conditional (Evertse 1984 Theorem 2, ineffective; Simons–de Weger for the cycle corollary).
- **Priority for a full audit:** medium — generalizes a Conditional manuscript lemma; `Intermediate-prime-budget.md` depends on its trace identity.

### Mixed-cycle-sieve.md (110 lines)
- **Kind:** computation log with a short asymptotic argument.
- **Subject:** For `s=181`, `N=287` and all exponent words whose cumulative sums stay within 1 of the floor line: every rational cycle in the family has a reduced denominator with a prime factor ≥ 30 567 337; then a bound "across periods" for the same strip. Read in full.
- **Main claims:**
  1. The strip family has exactly 5 876 196 495 … 515 273 marked words [computational; reproduced by me].
  2. `5² ∥ D = 2^287 − 3^181`, and `D/25` has least prime factor 30 567 337 [computational; reproduced by me]. Hence the reduced denominator is 1, 5, 25 or has a prime factor ≥ 30 567 337.
  3. `q ∈ {1,5,25}` is excluded by separate tests modulo `2^a` and `3^b` on the numerator ranges [computational; not reproduced by me].
  4. Across periods: in the strip with `N=⌈sα⌉`, `qM ≫ (s/log s)^{7/5}` and `q ≫ Δ s^{2/5}/(log s)^{7/5}` [sketch; relies on a computed constant `B` with `B^7 < 3^{480}`; read only].
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note limits itself: "This finite claim concerns a specific family"; "Neither gap is closed by these calculations." Tests (script `t15.py`): `D>0`, `D ≡ 0 (mod 25)`, `D ≡ 100 (mod 125)`, trial division of `D/25` by every odd number below 30 567 337 finds no divisor, and 30 567 337 divides it; a direct dynamic count of the strip words gives exactly the 61-digit number in the note.
- **Triage class:** Computation log.
- **Priority for a full audit:** low.

### Mixed-height-frequencies.md (82 lines)
- **Kind:** mixture (summary and "proof audit" of a manuscript section, plus exact experiments). The proofs are in the manuscript, not in the note.
- **Subject:** What the mixed (dyadic × odd-modulus) Fourier estimate of manuscript §21 gives: an exponent `β = α − 0.000055` for distinct visits to a box, a prime-pair test, seed counts, and a joint limit law; with an outline of the proof steps and three exact censuses. Read in full.
- **Main claims:**
  1. One trajectory: the number of distinct states of absolute value ≤ `H` over all time is `O_Q(H^β)`; a segment of `N` distinct states has peak `≫ N^{1/β}` [conditional: manuscript proof using Evertse's two-term inequality; ineffective, "No feasible crossover height is known"].
  2. Prescribed residue-pair test: `O_Q(H^β (|B|/M²)^{0.65})` for `M ≤ 2^{d/64}` [same status]; the note records that a first proof (per-pair bound) was insufficient and was repaired by charging the union once (l. 17).
  3. Seeds with a prescribed pair: `O_Q(H^{α−0.000054}/M²)` [same status].
  4. Joint limit of (scaled start, residue pair) to the uniform law at the critical counts, fixed `M` and fixed interval [same status; "supplies no relative law for an exponentially shrinking fraction"].
  5. Seed census `(n,s)=(22k,14k)`, `2≤k≤7`, endpoint agreements mod 385 close to `count/385`; mixed-digit checks; joint-law census [computational].
- **External inputs:** Evertse 1984, Theorem 2 (13)–(14), ineffective; classical dyadic coding (Terras; Bernstein–Lagarias).
- **Lean:** `MixedDigits.lean`: `telescope`, `recover` (equal digits recover a power of three), `step`, `local_energy`, `energy` (clipped energy bound and its sum). These are the finite integer ingredients only, as the note says (l. 76); "Neither the exponential sum argument nor the asymptotic bounds are Lean-verified."
- **Manuscript:** §"A height restriction past the parity coding length" (`sec:mixed`), lines 4027–4273: `thm:mixedvisits`, `thm:mixedseeds`, `lem:mixedseparation`, `lem:mixedmass`, `cor:mixedlate`; the abstract's `O(H^{α−0.000055})` (line 25); the seed census at 4272. INVENTORY rows 77–81 class all of them Conditional (Evertse 1984). The note is not cited by name in the manuscript.
- **Red flags:** none seen on a triage reading of the note. It records two corrected errors of its own history (the per-pair bound, l. 17; a failed assertion for `Q=3`, l. 54) and states that both scalar questions remain open. I did not re-run the censuses.
- **Triage class:** Lean-backed in part (`MixedDigits.telescope`, `recover`, `step`, `local_energy`, `energy` — ingredients only); the stated bounds are Conditional (Evertse 1984 Theorem 2) and proved in the manuscript.
- **Priority for a full audit:** medium — it is the companion of manuscript §21, whose theorems carry the abstract's headline exponent; the manuscript section has been audited, the note mainly adds the proof outline and experiments.

### Multi-conflict.md (119 lines)
- **Kind:** proof note (finite part formalized; asymptotic part on an external theorem), with exact checks.
- **Subject:** Recovering a capped path from its trace of residues modulo an odd `m`: the first-conflict and fibre lemmas, an effective two-conflict bound, and an ineffective bound on the number of "blind" times (`m | 2x_j+1`) in a logarithmic window. Read in full.
- **Main claims:**
  1. §1: two distinct starts in `[1, m2^d]` with equal traces through `d` first disagree in parity at a blind position `k<d`; at most `2^{b_d}` starts share a trace [proved; this is what Lean verifies].
  2. §2: one pair of consecutive disagreements gives `m^{2+c} < 4H^{1+c}` (`c = 1 − log_3 2`), an *effective* injectivity test in `2d` steps [proved in note; the chain (2)–(4) re-derived by hand].
  3. (1): `g+1` blind times in a span `T ≤ C log_2 H` with endpoint states ≤ `H` force `m^{g+1} ≪ H^{1+ε}2^{cT}` [conditional on Evertse 1984 Theorem 2; ineffective; the vector `v_0,…,v_g` and the content computation were read, not checked in detail].
  4. Two paths: traces through `(g+1)d` steps differ once `m ≥ H^α`, `α > α_g = (1+gc)/(1+g(1+c))`, thresholds decreasing to `c/(1+c) = 0.2696…`; applies to all phases of a primitive cycle of maximum `H` [conditional, same input].
  5. (6): single-shell version `m^{g+1} ≪ H^{1+ε}R^g` using the floor-sensitive carry inequality [conditional].
- **External inputs:** Evertse 1984, Theorem 2, inequality (14), places `{∞,2,3}`, ineffective.
- **Lean:** `TraceRecovery.lean`: `split_dyadic`, `first_conflict` (hypotheses `0<x,y ≤ m·2^d`, `Same m x y d`, `x≠y`; conclusion: a first parity disagreement at `k<d`, `x−y = m·2^k·t` with `t` odd, and `m | 2x_k+1`, `m | 2y_k+1`), `fiber_card` (at most `2^{#blind}` starts) — these are claim 1 exactly, for `q=1`. Claims 2–5 are not in Lean. §4 cites `ShellCrossing.lean` for the carry inequality (not checked by me).
- **Manuscript:** related but not identical statements: `thm:blindtrace` (2870–2875) and the two-blind-times bound at 2930; `thm:sharp_trace` (4569–4665), which treats complete traces of length `⌈log_2 H⌉`. The many-conflict thresholds `α_g` of this note are not in the manuscript. The cited note `Sharp-trace-exponent.md` (manuscript line 4670) depends on this note, and INVENTORY §10 lists `Multi-conflict.md` among the unaudited dependencies of that batch.
- **Red flags:** none seen on a triage reading. The note says the results "do not force repeated traces, bound the maximum by a polynomial in period, exclude a cycle, or exclude escape", and gives the merging counterexample (`x` odd and `3x+1`, `m=2x+1`) that shows the non-merging hypothesis is needed.
- **Triage class:** Lean-backed in part (`TraceRecovery.first_conflict`, `fiber_card` = §1 only); §§3–4 Conditional (Evertse 1984 Theorem 2).
- **Priority for a full audit:** high — a Lean module is built on it and a manuscript-cited note (`Sharp-trace-exponent.md`) depends on it; INVENTORY already lists it as an unaudited dependency.

### Multiplicative-rank.md (514 lines)
- **Kind:** proof note (long, self-contained, with a small finite illustration).
- **Subject:** A lower bound on the multiplicative rank of the odd values met along a trajectory segment: `s` distinct odd values among `N ≤ C_0 s` consecutive inputs lying in `D` cosets of a rank-`r` subgroup of `Q_{>0}^×` satisfy `s ≤ D·exp(C√(r log(2+r)))`. Read in full; §§1, 2, 4, 5, 6 followed step by step, §3 (selection lemma) and §7 (uniformity in `N/s`) only read.
- **Main claims:**
  1. (1): `s ≤ D exp(C(C_0)√(r log(2+r)))`; hence `r ≫ (log s)²/log log s` when `D ≤ s^{1−ε}` [proved in note; unconditional].
  2. For a cycle of least odd period `s` (`D=1`, `C_0=2`): the rank of the group generated by its odd states is `≫ (log s)²/log log s` [proved in note, as a corollary].
  3. (11): uniform version `s ≤ D exp(C_*√((N/s) r log(2+r)))` with `C_*` absolute [proved in note; only read].
  4. §2: an `ℓ_1` Lewis-weight representation of the difference space; §3: at most `224B` coordinates can be chosen to make a weight-`B` set contribute at most a quarter of the norm (barrier-potential selection) [proved in note; §2 re-derived by me, §3 not checked in detail].
- **External inputs:** none for the theorem. It compares itself to an external preprint (lyapunov_weaver, "Prime-power returns and multiplicative complexity of Collatz orbits", v1, 13 November 2026), whose bounds it says it strengthens "in the corresponding regimes"; I did not consult that preprint.
- **Lean:** none for this theorem ("It has not been formalized in Lean", l. 494). `DominantPrime.lean` `full_multiplicative_rank` / `diag_dominant_trivial` is a different statement (full rank of a short window under a dominance hypothesis, manuscript `thm:dominantprime`).
- **Manuscript:** not in the manuscript. The manuscript has only the weaker `cor:primerank` (2998–3004): rank `≫ (log n)^{3/2}/log log n` (INVENTORY row 58, Paper-only). The exponent 2 of this note is not stated there.
- **Red flags:** none found in the steps I followed. Checks by hand: the rare-prime reduction and the counts `s/16`, `s/8`, `13s/16` in §1; the stationarity identity giving (3)–(4); (6), (7); the window count `s/8` and (8)–(10) in §5; the three estimates on `V`, the bound `14Bt` and the final Cauchy–Schwarz step in §6 — all consistent as written. Not checked: the trace identity and averaging step in §3, and the changed parameters in §7. Test (script `t16.py`): from 6171 there are 97 odd states through 1; `106913 = 17·19·331`; grouping by cosets of `⟨106913/5, 13/5⟩` leaves exactly three labels with more than one member, `{106913, 5}`, `{125, 325}`, `{91, 35}`, as in "Finite checks". The note says it "does not exclude nontrivial cycles or establish convergence" and "makes no priority claim". Unconfirmed concern only in the sense that a 500-line argument with unspecified constants has had one reading.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** high — a strong unconditional theorem, strictly stronger than the manuscript's `cor:primerank`, with a long proof (Lewis weights, barrier selection, overlap counting) that no audit has covered; five other notes link to it.

### Near-prime.md (123 lines)
- **Kind:** proof note (an explicit asymptotic construction; a limitation result) with a scaled finite check.
- **Subject:** Builds primitive words whose rational cycles pass every prime-power test in a prescribed finite list (primes ≥ 5), with reduced denominator `Q>1` of `Θ(n^{501/502})` bits, large heights, and all short factors distinct; and shows that the interval-matching test of `Valley-price.md` cannot exclude them. Read in full; the cell encoding (l. 43–59) was read but its many numerical ranges were not checked one by one.
- **Main claims:**
  1. Infinitely many primitive words with: every listed `p^e | D`, the whole `p`-part of `D` dividing `d = gcd(C,D)`; `λ = Θ(n^{−249/251})`; `log_2 Q = Θ(n^{501/502})` [proved in note].
  2. `x_i = Θ(n^{500/251})` uniformly; all cyclic factors of length `L < 1.9 log_2 n` are distinct [proved in note via an explicit position code].
  3. For copies of one repeated factor of length ≥ 2, the fixed-position suffix-interval assignment succeeds even at modulus `D` [proved in note].
  4. Scaled checks (`T=4`, `K=6462`, `S=4077`) of the encoding and arithmetic identities [computational; not re-run].
- **External inputs:** none (the Diophantine choice of `K, S` is by pigeonhole).
- **Lean:** none found.
- **Manuscript:** not in the manuscript (nor is `Valley-price.md`).
- **Red flags:** none seen on a triage reading. Checks by hand: the exponent bookkeeping `n = Θ(K^{251/250})`, `λ = Θ(K^{−249/250}) = Θ(n^{−249/251})`, `log_2 Q = Θ(K^{501/500}) = Θ(n^{501/502})`, `x = Θ(K²) = Θ(n^{500/251})`; and the congruences `B ≡ 4`, `A ≡ 3`, `B^{h_i} ≡ A^{h_i} ≡ 1 (mod p^e)`, which give `p^e | D` and `p ∤ 2(B−A)(B^{h_1}+A^{h_1})(B^{h_2}+A^{h_2})`. The note is explicit that the family "does not exhibit a nontrivial positive integer cycle or address nonperiodic escape" and that the interval representatives need not be actual carries.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a negative (limitation) statement about a test; nothing rests on it.

### Nine-signs.md (207 lines)
- **Kind:** proof note with exact finite computations; the top of a chain of notes.
- **Subject:** Claims that every nontrivial positive integer cycle of the shortened map has `max/min > 4.501`, and the matching exclusion for words whose proper prefix multipliers stay in `(1, 4.501]`; strengthens the seven-term bound of `Ordered-sums.md`. Read in full; the entropy and collision estimates of §§5–6 were read, not checked in detail.
- **Main claims:**
  1. `M > 4.501 m` for any nontrivial positive integer cycle [paper argument "subject to review" (l. 13); conditional on the finite verification premise and on four sibling notes].
  2. A word with final multiplier < 1 and proper prefix multipliers in `(1, 4.501]` has a positive integer return only for `10` [same status].
  3. §2: reverse bounds 34, 32, 40, 48 for four-term differences; all three-term sums distinct at any start [proved in note; the table arithmetic is in Lean].
  4. Finite lemma: a collection of nine-bit histories passing the signed four-term test has at most 12 members [computational: Python and independent C++ search; not re-run by me].
  5. §§5–6: both alternatives (≥ 13 frequent histories; ≤ 12) contradict counting bounds for `L = log_2 n > 4·10^6` [sketch-level for a triage reader; depends on `Renyi-bound.md`].
- **External inputs:** Bařina's reported verification below `2^71` (used through `Finite-band.md` for `L ≤ 4096`). Internal dependencies, all "not yet audited" in the notes registry: `Ordered-sums.md` (§§2–3), `Finite-band.md`, `Entropy-bridge.md` (certificate for `4096 < L ≤ 4·10^6`), `Signed-pade.md` §5 (`m < n^{5.13}/3`), `Renyi-bound.md`.
- **Lean:** `OrderedSums.lean`: `adjacent_three_reset` (three-term reset), `reverse_four_bounds` (the four reverse-bound rows), `minimum_exposure` (`D_{A−2} ≡ 4 mod 8`). These are local integer lemmas proved by `omega` — ingredients only. The note says so: "The passage from cycle geometry to these hypotheses, the enumeration, the logarithmic estimates and the information bounds are outside Lean."
- **Manuscript:** not in the manuscript (no `4.501`, no reference to this note, `Ordered-sums.md`, `Finite-band.md` or `Signed-pade.md`).
- **Red flags:** none confirmed. Unconfirmed concern: the headline is a statement about all cycles that rests on a five-note chain with many hand-tuned constants (2000 intervals, `2^{18}`, `.0011`, `h = 144313/70000`, margins of 19 000 and 46 000 bits), on one reported external verification, and on a computer search; none of this is audited and the note itself says "subject to review". Tests (script `t17.py`): `{11847β}`, `{6325β}`, `{3414β}` lie in the three stated intervals; `|log_3 2 − 65470613321/103768467013| < 1/q²`; for `z_A ∈ (.00002, .000031)` the variable lags are exactly `2,5,8,10,13,16,18,21,24,27`; the nine centres lie between `.0474` and `.3568`; the return table (`d`, `k`) and the four reverse bounds `2^d⌊(B_next+4)/3^k⌋` re-derived by hand; the five-count example reproduces line by line and ends in the empty set. The note claims no "exclusion of wider cycles or resolution of divergence".
- **Triage class:** Conditional (Bařina's verification below `2^71`; also rests on the unaudited notes named above). The Lean lemmas are ingredients only.
- **Priority for a full audit:** high — a strong statement about every cycle, a Lean module (`OrderedSums.lean`) was written for it, and the chain it closes has never been audited.

### Noncontiguous-carry-partitions.md (194 lines)
- **Kind:** proof note with an exact checker (plain-text layout).
- **Subject:** A completeness statement for one divisibility test: splitting the cleared carry summands `c_i = 2^i 3^{s−S_{i+1}}` into two positive subsets (not necessarily arcs) detects an uncancelled prime-power factor of the reduced denominator; sufficient sizes via Chowla's sumset theorem. Read in full.
- **Main claims:**
  1. If a subset sum `A ≡ 0 (mod p^{g+1})`, the complementary sum has valuation `g`, which certifies the factor `p^{d−g}` of `q` [proved in note; ultrametric rule].
  2. Block coverage theorem: disjoint blocks with local carries `H_j < p` and `1 + Σ(2^{r_j}−1) ≥ p^{g+1}` give a detecting partition [proved in note, given Chowla's theorem; followed by hand].
  3. Word-independent test (3); at `g=0`, detection for `p ≤ n^{1/(1−log_3 2)−η}` (exponent ≈ 2.7095) [proved in note].
  4. Contracting words: detection for uncancelled `p ≤ n^{E−η}`, `E = (2−c)/(1−c) = 3.7095…` [proved in note; asymptotic, constants unspecified; (4) re-derived by hand].
  5. Validation on 2 508 words, 4 937 components [computational; not re-run].
- **External inputs:** Chowla's sumset theorem in `Z/M` (classical, 1935). The note cites it through a December 2026 preprint (Yujie Wang, "A restricted sumset analogue of Chowla's theorem", Theorem 1.1, hosted at an unusual address) and says the classical statement is quoted there.
- **Lean:** none ("No priority claim or Lean verification", l. 5).
- **Manuscript:** not in the manuscript (no mention of this note, of Chowla, or of `Complementary-cut-prime-sieve.md`).
- **Red flags:** none seen on a triage reading. Unconfirmed concern (citation only): the classical theorem is cited via a recent preprint at a non-standard URL rather than a standard reference; the statement used is the usual one. Checks by hand: the example `00011` (`c=(9,18,36,24,16)`, `D=23`, `C=103`, `I={0,2,3}` gives `69 = 3·23` and `34`; all 20 proper cyclic arcs of summands are nonzero mod 23); identity (4); the exponents 2.7095 and 3.7095. The note is emphatic: "NOT a proof that any such factor must exist for a nontrivial cycle"; "Do not interpret a completeness threshold as exclusion of nontrivial integer cycles."
- **Triage class:** Conditional (Chowla's sumset theorem, classical).
- **Priority for a full audit:** low.

### Odd-density.md (160 lines)
- **Kind:** proof note with an exact arithmetic certificate; an intermediate step of `Cyclic-weights.md`.
- **Subject:** For a hypothetical nontrivial positive integer cycle with period `n`, `s` odd inputs, and the verified floor `M=2^71`: `0 < Mλ/n < 0.128`, hence the rule `14i < 15j` on the coefficients of `(n,s)` in two convergent vectors, and a census of surviving period lengths. Read in full; the transfer count of §3 only read.
- **Main claims:**
  1. `0 < Q := Mλ/n < 0.128` [conditional on the floor `2^71` and on the rational certificate (3) of `experiments/odd_density.py`; certificate not re-run].
  2. `(n,s) = i(B,A) + j(D,C)` with positive integers `i, j` and `14i < 15j`; for `n < 1 723 564 774 651` only nonnegative combinations of `(B+D, A+C)` and `(D,C)` [follows from 1; arithmetic reproduced].
  3. Census: 34 → 30 periods up to `2^40`, 141 → 120 up to `2^41`; four removed periods listed [computational; reproduced by me].
  4. §5: at the smallest surviving pair, `m < 2384·2^60`; verification below that would give `n ≥ 217 976 794 617` [conditional; "It has not been verified here"].
- **External inputs:** Bařina's verification below `2^71` (and the 2025 paper). Internal: `Cycle-spread.md` §4 (phase discrepancy ≤ `10^{−6}`), `Phase-reciprocal-budget.md`, the routine of `Exact-phase-transfer.md`.
- **Lean:** none ("without Lean verification", l. 160).
- **Manuscript:** not in the manuscript (no `0.128`, no reference to this note or to `Cyclic-weights.md`).
- **Red flags:** none seen on a triage reading. Tests (script `t18.py`, 80-digit decimals): `BC − AD = 1` and `A/B < log_3 2 < C/D`; `Q(1,1) = 0.113934… < 0.128`, `Q(6,5) = 0.15299 > 0.15176`, `Q(13,12) = 0.13038 > 0.1303`, `Q(14,13) = 0.12913 > 0.129`, `Q(15,14) = 0.12805 > 0.128`; the six period thresholds; the census counts 34/30/4 and 141/120/21 with the four listed periods. By hand: the reciprocal identity `O < 3R/4`, `λ < R/4`, (1), the table of `b` in §4 and the three resulting bounds. The note says "No priority or improved published minimum period is claimed" and that infinitely many count pairs remain.
- **Triage class:** Conditional (Bařina's verification below `2^71`). Its coefficient is superseded as a result by `Cyclic-weights.md` (0.127), which uses it as a step.
- **Priority for a full audit:** low to medium — nothing in the manuscript or Lean relies on it; the unreproduced part is the 68-step transfer certificate.

### One-branch.md (73 lines)
- **Kind:** proof note (asymptotic, ineffective) with a finite check of identities.
- **Subject:** For closed labelled residue walks of length `n → ∞` at moduli `m` coprime to 6 with `log_2 m ≥ n − o(n)` and `s ≤ n log_3 2`: eventually at most one branching residue; exact tensor rank `V` or `V+1` when there is at most one branch. Read in full.
- **Main claims:**
  1. Two distinct branching residues are eventually impossible [proved in note given Evertse's Corollary 1; ineffective, "no claimed effective cutoff"].
  2. The four maximal minors of the 4×3 path matrix are odd multiples of `m`; bounds `w_i < 0.370n`, `w_i > 0.26n`, `Σh_i < 0.11n` [proved in note; inequalities re-derived by hand].
  3. With `b ≤ 1`, the transition tensor has rank `V` (no branch, or the two labels share an output) and `V+1` otherwise, over R or C [proved in note; read, not checked in detail].
  4. Finite checks of the minors and nullvector identities on 7 313 examples [computational; not re-run].
- **External inputs:** Evertse, "On sums of S-units and linear recurrences" (1984), Corollary 1 (finiteness; ineffective).
- **Lean:** none for this statement. `CarryCalculus.lean` `shared_suffix_bound_loops`, `joining_path_test` belong to the manuscript's effective `thm:two_branch`, not to this asymptotic claim.
- **Manuscript:** not in the manuscript. `thm:two_branch` (4755–4825) proves `b ≤ 2` when `2W ≤ 3L` and `b ≤ 1` when `3W+2 ≤ 4L`, and the rank bounds `V ≤ rank ≤ V+b`; the note's regime (`W` up to `1.37n`, `L ≈ n`) lies outside the second effective condition, and its exact-rank statement is sharper than the manuscript's interval.
- **Red flags:** none seen on a triage reading. Checked by hand: `W < 1.37n`; the derivation of the four displayed bounds; the product bound `H·2^{−0.05n} ≤ H^{0.98}` (needs only `H ≤ 2^{2.5n}`); parity of the minors; pair cancellation. The note says "No contradiction with a general positive cycle or a nonrepeating path has been derived" and that the asymptotic argument "is subject to independent mathematical review".
- **Triage class:** Conditional (Evertse 1984, Corollary 1; ineffective).
- **Priority for a full audit:** medium — extends a manuscript theorem (`thm:two_branch`) whose graph case analysis is itself Paper-only.

### Open-stretches.md (63 lines)
- **Kind:** proof note (asymptotic), written as a list of modifications to two other notes.
- **Subject:** Any stretch of `T` distinct positive integer inputs lying in `[m, Rm]`, `3 < R < 9/2`, closed or not, has `T ≤ m^{θ(R)+o(1)}` with `θ(R) = (log_2(16/5)/3)·log_3(R/3)`; proved by counting all triple-sum collisions. Read in full, but the proof cannot be followed without `Block-dilations.md` §§1–5 and `Dilated-triples.md` §§4–5, which are outside this batch.
- **Main claims:**
  1. `T ≤ m^{θ(R)+o(1)}`; `T ≤ m^{.194}` at `R=4.39` for large `m` [proved in note relative to the two cited notes; not checked in detail].
  2. `E_3 = O(T^3)` for the number of ordered sextuples with equal triple sums, in the two-slope case (§2) and the repeated-slope case (§3) [proved in note; the exponent inequality of §3 re-derived by hand].
  3. Preliminary `m ≥ T^{4.4}` [proved in note, by the entropy estimate with constant 1.812].
- **External inputs:** the two-sided estimate `|n ln 2 − s ln 3| > n^{−4.13}` from `Period-thinning.md` §5, which that note derives from explicit Padé-type integrals and a rational logarithm routine (see that entry), not from Collatz verification. "It does not require a computational floor for cycles."
- **Lean:** none found.
- **Manuscript:** not in the manuscript (no reference to this note, `Escape-time.md`, `Block-dilations.md` or `Dilated-triples.md`).
- **Red flags:** none seen on a triage reading. Arithmetic checked: `θ(4.39) = 0.19384 < .194`; `1.812·.36908·4.4 = 2.943 < 3`; the two branches of the exponent bound in §3. The note says `Escape-time.md` already gives a stronger length bound, so the new content is only the collision count; and "It does not assert that any given orbit must eventually drop below its starting value."
- **Triage class:** Paper proof, not audited (depends on `Block-dilations.md`, `Dilated-triples.md`, `Period-thinning.md` §5).
- **Priority for a full audit:** low — its length bound is, by its own statement, weaker than `Escape-time.md`.

### Open-window-charge.md (39 lines)
- **Kind:** proof note with regression checks; a checkpoint.
- **Subject:** An exact parity-independent identity `2(4T(x)+1) = 3^a(4x+2)` and, from it, a conditional descent criterion on one open trajectory segment with a floor: for `N ≥ 114 208 327 604` distinct inputs ≥ `m`, `2^71 ≤ m < 2376·2^60`, none divisible by three, non-descent forces `mλ/N < 0.130316`. Read in full.
- **Main claims:**
  1. `log((4x_N+1)/(4x_0+1)) = −λ + Σ log(1+1/(4x_i+1)) < −λ + R/4` on any positive orbit segment [proved in note; verified by hand].
  2. The boundary accounting for open windows (`≤ 345` and `F ≥ N−J−B_0−(K−1)`) [proved in note; read].
  3. `mλ/N < 0.130316` under non-descent [conditional on the hypotheses in the statement and on the transfer mass `< 2^{17.48}` reused from `Shared-lifts.md` ("not a fresh transfer run")].
- **External inputs:** none as a logical premise (the floor is a hypothesis on the segment; the note says the result "assumes a floor, not convergence below it"). Internal: `Shared-lifts.md`, `Cycle-spread.md` §4.
- **Lean:** none ("no new Lean claim").
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Arithmetic checked by hand: `b = 19.25/74.9 = 385/1498`, `c = 415/1498 < 80/81 − 0.62`; the final constant evaluates to `0.1303156…`, below `0.130316` by a margin of about `4·10^{−7}` (thin, but it holds with the stated `N_0`, `q`, `B_0`). The note states that it "neither improves the prior period census nor excludes escape".
- **Triage class:** Paper proof, not audited (depends on the stored transfer mass of `Shared-lifts.md`).
- **Priority for a full audit:** low.

### Orbit-fingerprint.md (41 lines)
- **Kind:** proof note, formalized.
- **Subject:** Unsigned numerator changes `d = |x'−x|` on a fixed odd denominator: the least change on a positive cycle determines the cycle minimum (hence the cycle), and two consecutive changes determine a positive state up to the two phases of the trivial cycle. Read in full.
- **Main claims:**
  1. `δ = min(m/q, (m/q+1)/2)` and `m/q = δ` if `δ ≤ 1`, `2δ−1` otherwise [proved; in Lean].
  2. Two consecutive unsigned changes determine the start, except `x = q, 2q` [proved; in Lean].
  3. Examples (`11000` → `5/23`, `10100` → `7/23`; 27 and 28) and a self-test over 54 242 rooted words [computational; examples checked by hand, self-test not re-run].
- **External inputs:** none.
- **Lean:** `OrbitFingerprint.lean`: `gap_abs` (`gap = |step − x|`), `two_gaps` (positive `x, y` with equal gaps at two consecutive steps satisfy `x=y` or `{x,y}={q,2q}`; this is claim 2 as stated), `least_gap` (on a forward-invariant set with minimum `m>0` and a predecessor of `m`, the least gap `d` exists and `m = d` if `d ≤ q`, else `2d−q`; this is claim 1 in numerator form). The Lean statements are the note's claims; that every positive periodic orbit supplies the hypotheses of `least_gap` is a remark in a docstring, not a theorem.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. The note says "No implication of universal recurrence is assumed" and that the formula "does not certify that an arbitrary proposed rational fingerprint is realized".
- **Triage class:** Lean-backed (`OrbitFingerprint.gap_abs`, `two_gaps`, `least_gap`).
- **Priority for a full audit:** low — elementary and formalized.

### Ordered-sums.md (176 lines)
- **Kind:** proof note with exact constant checks; predecessor of `Nine-signs.md`.
- **Subject:** For a nontrivial primitive positive integer cycle: `M > 4.19 m` (seven-term sums), a homogeneous version at any cut for `n > 2^{4096}`, and a conditional four-term version approaching `9/2`. Read in full; §§3–5 followed with the constants re-computed.
- **Main claims:**
  1. `M > 4.19 m` [conditional on the finite verification premise (through `Finite-band.md`, for `n ≤ 2^{4096}`) and on `m < 3n^{9.35}` from `Pade-height-cap.md` §1].
  2. For `n > 2^{4096}`: `max Q_i/min Q_i > 4.19` at any cut, "with no Collatz verification premise" [conditional on `Pade-height-cap.md`, which uses Broadbent et al., Corollary 15.1].
  3. Distinct-sum lemma: in a cluster, all `h`-subsets (`h = 7` or 4) have distinct sums [proved in note; the difference tables are in Lean; return-time inequalities re-derived by hand].
  4. Four-term row with `H = 9/2 − n^{−1/100}` [conditional on an unverified December 2026 preprint (Sadeghi, Ma, Pasumarthi, Theorem 1.2); the note says its proof "has not been independently verified here" and that it is not needed for claim 1].
  5. `liminf M/m ≥ 9/2` along families of unbounded period [conditional on Bondareva–Luchin–Salikhov, Theorem 1; ineffective].
- **External inputs:** Bařina's verification below `2^71`; Broadbent, Kadiri, Lumley, Ng, Wilk (arXiv 2002.11068), Corollary 15.1 (through `Pade-height-cap.md`); Bondareva–Luchin–Salikhov (§6); the preprint named in claim 4.
- **Lean:** `OrderedSums.lean`: `reverse_power`, `no_split`, `keep_order`, `four_reset`, `seven_reset` — integer lemmas (mostly `omega`) for the forced-step divisibility, the tie exclusion, order preservation and the two difference tables. Ingredients only; the note says "The geometric argument, subset count, entropy inequalities, logarithm estimates and combination across period ranges are not formalized."
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Unconfirmed concerns: (i) claim 4 rests on a preprint that the note itself has not verified (clearly labelled and separated); (ii) the main contradiction closes with a margin of only 8.558 bits at `L = 4096`, so it is sensitive to every constant upstream (`A = 9.35`, the bin count, `osc F_307 < 4`). Tests (script `t19.py`): `307β − 113 = 0.3045657 ∈ (0.304501, 0.304566)`; `log_3 4.19 − 1 + 1/2500 = 0.3045004`; binomial entropies `2.446640` and `2.030639`; `osc F_307 = 3.894 < 4`; margins `8.558` and `107.25` bits at `L = 4096` with slopes `6.967 < 7` and `3.923 < 3.96`. The seven-term table (7, 10, 16, 25 / 4, 8, 8, 32 / 4, 8, 16, 0) re-derived by hand. The note claims no "exclusion of cycles of unrestricted range".
- **Triage class:** Conditional (Bařina's verification below `2^71`; Broadbent et al. via `Pade-height-cap.md`). Lean lemmas are ingredients only. As a bound it is superseded by `Nine-signs.md` (4.501), which reuses its §§2–3.
- **Priority for a full audit:** high — same reason as `Nine-signs.md`: a statement about every cycle, a dedicated Lean module, an unaudited chain, and a thin numerical margin.

### Ordinary-time-prime-spacing.md (221 lines)
- **Kind:** proof note with an exact checker (plain-text layout).
- **Subject:** In the coordinate `X = x+1` on a genuine trajectory: two states whose `p`-part is at least `X^δ` for the same prime `p`, with an even input between them, are at least `δH_i/(log_2 3+δ)` steps apart; consequences for the density of states with small rough part among even inputs and among "short-tail" states of odd runs. Read in full.
- **Main claims:**
  1. (1): `N > δH_i/(ℓ+δ)` for two same-prime marks separated by an even input [proved in note; elementary; re-derived by hand].
  2. (2)–(3): the number, and on a cycle the proportion, of poor even inputs is `≤ k(ℓ+δ)/(δ(1−log_3 2)H_min)` [proved in note; followed].
  3. (4)–(5): the density of poor short-tail states is `≤ k(η+1/H_min)(ℓ+δ)/δ` on a cycle, with an explicit limsup on a divergent orbit [proved in note; read, not checked in detail].
  4. §4: arcs starting at `S`-smooth peaks occupy zero ordinary-time density [conditional on Evertse 1984 through `Peak-rough-separation.md` (4); ineffective].
  5. The family `x = 2^d−1` shows the even-input condition cannot be dropped [verified by hand: `X_i = 2^{d−i}3^i`].
- **External inputs:** none for §§1–3; Evertse 1984 (through `Peak-rough-separation.md`) for §4.
- **Lean:** `EvenCharge.lean` (written later, "Formalization sprint: the elementary shifted-carry bounds used in Ordinary-time-prime-spacing"): `evenCharge_nonneg`, `evenCharge_bound` (`C + 2^n ≤ 3^n`), `evenCharge_pos` (an even input gives `C>0`), `evenCharge_endpoint` (`2^n(x_n+1) = 3^s(x+1)+C`), `evenCharge_common_bound` (a common divisor of `x+1` and `x_n+1` is `≤ 3^n − 2^n` when an even input occurs). These are the arithmetic premise of (1) only; the logarithmic inequality (1) and all density statements are not in Lean. The note itself still says "No new Lean verification".
- **Manuscript:** not in the manuscript ("no manuscript changes").
- **Red flags:** none seen on a triage reading. Minor stale statement: the note's "No new Lean verification" (l. 213) predates `EvenCharge.lean`. The note says "Both scalar problems remain open" and that converting rarity of long odd runs into a bound on their duration "is still unresolved".
- **Triage class:** Paper proof, not audited (the finite premise of §1 is Lean-backed: `EvenCharge.evenCharge_common_bound` and its four lemmas; §4 is Conditional on Evertse 1984).
- **Priority for a full audit:** low — elementary and bounded in scope; the only formalized part is the easy premise.

### Overlapping-mismatches.md (93 lines)
- **Kind:** mixture (reader's summary of manuscript §16 with "proof checks", falsification attempts and exact experiments). The proofs are in the manuscript.
- **Subject:** How often two positions at a fixed lag on one trajectory disagree in parity, counted once per absolute position; a reversible "flip" comparison of probability weights; and counter-families showing a growing mismatch count alone gives only a sublinear gain. Read in full.
- **Main claims:**
  1. "Corollary 16.3": `n` distinct consecutive positive states with `≥ cn` of them `≤ n^A` have `Ω(n)` mismatches and `Ω(n)` agreements at every lag `≤ C log_2 n` [conditional; manuscript `cor:absolutelag`; ineffective].
  2. "Theorem 16.2" (local form): all but `2^{ηJ}` low times see more than `δJ` mismatches in a window, for every lag `≤ CJ` [conditional; manuscript `thm:localperiod`; "The threshold is ineffective"].
  3. The identity `√(P·Q_f) = R·γ^M` and `R/P = 2^{−M}p^{−U}(1−p)^{U−M}` [proved; pointwise identities; integer-weight forms in Lean].
  4. "Theorem 16.4": `≫ 2^{H_2(p)n}n^{−3/2}` words with `M ≥ n/16` at all lags `≤ n/2` and fitted gain `≤ 5 log_2 n` [paper proof in the manuscript, `thm:flipobstruction`].
  5. Experiments, including seed 192751 and the windows from 837799 [computational; two of them reproduced by me].
- **External inputs:** the p-adic Subspace Theorem in the form Evertse 1984, Theorem 4, (17) (for claims 1–2).
- **Lean:** `Overlap.lean`: `prod_cap`, `tree`, `box_separates`, `lag_mass`, `charge`, `prod_charge`, `overlap_bound`; `Shear.lean` (`affinity` etc.). INVENTORY describes these as "integer-weight forms" of the entropy statements; the note agrees: "Real logarithms, the exact irrational tilt, the external theorem, asymptotic recovery and the counterfamily argument are outside Lean." Ingredients only.
- **Manuscript:** §"Overlapping comparisons on one trajectory" (`sec:overlap`, from line 2515): `thm:overlapcode` (2522–2534, INVENTORY row 48, Partial), `thm:localperiod` (2539–2590, row 49, Conditional), `cor:absolutelag` (2592–2602, row 50, Conditional), `eq:shearaffinity` (2607), `eq:placement` (2627), `thm:flipobstruction` (2640–2650, row 51, Paper-only). The note's numbering "16.2–16.4, (25)" is that of an earlier build.
- **Red flags:** none seen on a triage reading. The note records a changed numerical test ("The numerical 3/5 test was changed after the failed assertion", l. 49) and a refuted finite rule (l. 47), both disclosed. Tests (script `t20.py`): seed 192751 reaches 495 598 at step 108 with exactly 69 odd inputs, all states distinct and above the seed, first descent at step 116 to 156 811; from 837 799 with `J=31`, `d=1` there are 300 complete windows, 4 488 mismatch occurrences, 162 absolute mismatches, maximum multiplicity 30 — all as stated. "Both scalar problems remain open."
- **Triage class:** Conditional (p-adic Subspace Theorem, Evertse 1984 Theorem 4) for its headline statements, which are manuscript theorems; Lean covers integer-weight ingredients only.
- **Priority for a full audit:** medium — it is the companion of manuscript §16 and of two Lean modules; the manuscript section has its own audit, and the note adds no new theorem.

### Overnight-2026-12-16.md (570 lines)
- **Kind:** index or plan (a dated research log). Skimmed only: I read lines 1–78, the "Morning synthesis" (207–252), the closing handoff (565–570), and searched the rest for scope statements; the 17 dated sections in between were not read line by line.
- **Subject:** A chronological log of one night's work on "overlapping strict first drops" (the `Drop-*.md` family), prime-index experiments and later checkpoints; each paragraph points to a separate note for statements and proofs.
- **Main claims:** none of its own; it reports results of linked notes, e.g. "640 million possible orders at nine levels" eliminated for minimum `≤ 2^{120}` under stated restrictions (`Drop-pruned-lifts.md`) [computational, as reported]; constructions showing that the local tests cannot suffice (`Drop-local-survival.md`, `Drop-power-lifts.md`) [as reported]; "The replay at 55292a6f passed 79 Python programs and four C++ programs" [computational, as reported].
- **External inputs:** none stated in the parts read.
- **Lean:** none found (the log does not mention Lean).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen in the parts read. The scope statements are repeated throughout: "The general positive-integer cycle problem remains open" (l. 43), "These examples therefore do not supply integer cycles", "It remains to prove that in an actual positive integer cycle the remaining discrete offset cannot equal the target exactly", "A general excess of prime-index matches remains unproved".
- **Triage class:** Index or plan.
- **Priority for a full audit:** low — a log; audit the linked notes instead.

### Pade-height-cap.md (114 lines)
- **Kind:** proof note with exact numerical checks; an input to `Ordered-sums.md` (and through it to `Nine-signs.md`).
- **Subject:** An explicit one-sided lower bound `λ = n ln 2 − s ln 3 > n^{−8.35}` for `n > 2^{4096}`, `0 ≤ s < n log_3 2`, from two Padé-type integrals; hence `m < 3n^{9.35}` on a cycle and both range ratios (`max x_i/m` and `max Q_j/min Q_j`) exceed 3.372 for periods above `2^{4096}`. Read in full; §1 followed step by step.
- **Main claims:**
  1. `λ > n^{−8.35}` for `n > 2^{4096}` [proved in note, given the bound on `ψ(d)`; signs, divisibility by `12^N`, and the three exponent computations re-derived by hand; numerical bounds re-computed].
  2. `m < 3n^{9.35}` for a primitive positive cycle of period `n > 2^{4096}` [follows from 1 and `λ < n/(3m)`].
  3. Both range ratios exceed 3.372 for `n > 2^{4096}` [proved in note by a packing/Jensen count; final inequality re-computed; the phase-discrepancy step read only].
  4. Rows with `A = 5.235` (3.697) and `A = 5.054323765` (3.724) [conditional on two December 2026 preprints "which we have not independently verified"].
  5. With `Finite-band.md`: no integral closure at any length for first-contraction words with prefix ceiling 3.372 except `10` [conditional on that note's verification premise].
- **External inputs:** Broadbent, Kadiri, Lumley, Ng, Wilk, Corollary 15.1 (A.30) for `ψ(d) ≤ 1.007d`, `d ≥ 20000`; for claim 4 the two preprints (Sadeghi–Ma–Pasumarthi Theorem 1.2; "Explicit all-height bounds" Theorem 1.6); for claim 5 Bařina's verification through `Finite-band.md`.
- **Lean:** none ("No formal verification or priority claim is made").
- **Manuscript:** not in the manuscript.
- **Red flags:** none confirmed. Unconfirmed concern: claim 4 rests on preprints hosted at non-standard addresses that the note has not verified; it is clearly separated from the main row. Tests (script `t21.py`): on a grid of 200 001 points, `sup_{[2,4]} |P(x)|/x^{34} ≈ 3.368·10^{−24} < 34·10^{−25}` (margin about 1 %; a grid value, not a rigorous enclosure); `ln(|P(−13/5)|/(13/5)^{34}) = 101.548 < 139 − 37·1.007 = 101.741`; `ln(34·10^{−25}) + 37·1.007 = −16.779 < −16.77`; `max ψ(d)/d = 1.00649 < 1.007` for `6200 ≤ d < 20000`; the closing inequality at `Y = 4096` holds with margins 2.82, 0.52 and 4.12 for the three rows, and each slope is below 1. By hand: `deg P = 71`; `12^{34} | P(12X)`; sign of `A` versus sign of `I`; `|I| < 1/2`; `139r + 4 < 8.35 ln n` for `ln n > 2838`. The note says it leaves "cycle existence open".
- **Triage class:** Conditional (Broadbent et al., Corollary 15.1, for the lcm bound).
- **Priority for a full audit:** medium to high — nothing in the manuscript uses it, but `Ordered-sums.md` and hence the `OrderedSums.lean` chain take `A = 9.35` from here.

### Pair-entropy-gap.md (79 lines)
- **Kind:** proof note with an exact rational checker (plain-text layout); a constant improvement to `Weighted-pair-entropy.md`.
- **Subject:** For four independent rows of binary pairs with totals `A, B` and `S = 3A + 4B`: `H(S) ≤ 2H(Bin(4,1/2)) − 1/320`, replacing an earlier gap `2^{−21}`; consequence for the residence exponent of the four-pool argument. Read in full; the argument followed step by step.
- **Main claims:**
  1. `H(S) ≤ 2H_4 − 1/320` [proved in note, given Shepp–Olkin concavity; both cases re-derived by hand and numerically confirmed].
  2. Residence exponent `θ(R) = (H_4 W − max(0, W−a)/320)/4`, limit below 0.18728 as `R → 9/2` [conditional on the hypotheses and "two-sided logarithm premise" of `Weighted-pair-entropy.md`; arithmetic reproduced].
- **External inputs:** Hillion and Johnson, "A proof of the Shepp–Olkin entropy concavity conjecture", Bernoulli 23 (2017).
- **Lean:** none ("outside Lean").
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tests (script `t21.py`, floating point): tangent values at `t_0 = 253/500` give a deficit `0.0034146729…` (the note's figure); the true maximum of `H(Ber(3/7)+Bin(3,t))` is `2.02705 < H_4 − 1/320 = 2.02751`; collision loss `2p^8/ln 2 = 0.0032839 > 1/320`; limiting exponent `0.18727835638605…`. The collision fibres of `3a+4b` on `{0..4}²` are exactly the two listed. The note says "No improvement to the effective finite deadline is asserted" and that there is "no proof forcing a lower rather than an upper exit".
- **Triage class:** Conditional (Hillion–Johnson theorem; and, for claim 2, the premises of `Weighted-pair-entropy.md`).
- **Priority for a full audit:** low.

### Paired-powers.md (296 lines)
- **Kind:** proof note with a finite table of seeds and exact checks.
- **Subject:** For bases `p, q ≡ 3 (mod 4)`: which exponents `m` make both `p^m` and `q^m` stay above their starting values for `⌊log_2 m⌋` steps ("late for both"); a classification for equal 2-adic depths `d = v_2(p+1) = v_2(q+1)` and a counting lower bound `≥ c·2^{0.64K}` per dyadic block. Read in full; the stream-counting argument of the last section read, not checked in detail.
- **Main claims:**
  1. Equal depths: the only obstructions are (`p ≢ q mod 32`, `d ∈ {2,3}`) and (`d = 4`, `q ≡ 7p+6 mod 256`); then one power drops by step 8 for every `m` [proved in note with a nine-row seed table; consistent with my tests].
  2. In every other equal-depth case, and for `d ≥ 3, e ≥ 6`; `d = 2, e ≥ 7`; and the pair 7, 11: at least `c_{p,q}2^{0.64K}` late exponents in `[2^K, 2^{K+1})` for large `K` [proved in note; asymptotic, "The constant produced by the following block argument is small"].
  3. The mismatch rule: the two choices of the next exponent bit give opposite next mismatches exactly when `z' = 1` [proved in note; read].
  4. Unresolved relative classes for unequal depths have proportion `≤ (15/16)^{⌊n/4⌋}` [proved in note; "makes no assertion about every fixed pair of integers"].
- **External inputs:** none.
- **Lean:** none found.
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tests (script `t22.py`, exact integers, `m < 1500` or blocks `K = 4..11`): for the obstructed pairs (15,111), (15,367), (271,111), (3,11), (3,19), (7,23), (7,55), (11,19) one of the two powers always drops within 8 steps (within 5 for `d ≤ 3`); the words for `7^m`, `11^m` at `m ≡ 5 (mod 32)` are `11101101` and `1101111`; block counts of late exponents grow for (7,11): 4, 4, 8, 12, 12, 24, 32, 64, and for unobstructed (7,39), (3,35), (15,47), and vanish from `K = 5` for (7,23) and from `K = 8` for (15,111). These agree with the classification but do not test the exponent 0.64. The note says the construction "does not assert that the infinite bit string is the expansion of a positive integer".
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a self-contained combinatorial statement about powers; nothing rests on it.

### Parity-mismatch-certificates.md (37 lines)
- **Kind:** proof note with finite checks (elementary; classical background).
- **Subject:** For numerator trajectories on odd denominators: the first index where two parity itineraries differ is exactly `v_2(rx − qy)`; a finite certificate that rejects an eventually periodic "complementary" candidate; and the consequence that two forever-complementary rational orbits both repeat. Read in full.
- **Main claims:**
  1. First disagreement index `= v_2(rx − qy)`; first `N` digits agree iff `2^N | rx − qy` [proved in note; one direction in Lean for a common denominator; reproduced numerically].
  2. Distinct rationals of height ≤ `H` share at most `⌊log_2(2H²)⌋` digits [proved in note; immediate from 1].
  3. Certificate: if `Y_a = Y_b` and `d = X_b − X_a ≠ 0`, the first `b + v_2(d) + 1` digits cannot all be complementary [proved in note; argument followed].
  4. Two forever-complementary fixed-odd-denominator orbits are both eventually periodic [proved; in Lean].
- **External inputs:** none needed; Bernstein–Lagarias 1996 is cited as the classical source of parity conjugacy.
- **Lean:** `ParityCoding.lean`: `scalar_parity_prefix_dvd` (agreement of `n` digits on one odd denominator gives `2^n | x−y`: the "only if" half of claim 1, single denominator), `scalar_parity_injective`, `complement_repeat_of_repeat`, `complementary_both_periodic` (claim 4). Not in Lean, as the note says: the converse valuation identity, the cross-denominator version, claim 2 and the certificate (claim 3). The note's sentence "CI for the module must be checked before claiming kernel verification" is a status remark of its date.
- **Manuscript:** claim 4 is the manuscript's `thm:product` ("Complementary rational product descent", line 768 ff.), where both orbits are stated to be eventually periodic; claims 1–3 are not in the manuscript.
- **Red flags:** none seen on a triage reading. Test (script `t23.py`): over denominators 1..15 and numerators −20..20, 106 956 unequal pairs, the first disagreement index equals `v_2(rx−qy)` in every case, largest agreement 8 digits (the note reports 107 584 pairs of which 628 equal, i.e. the same 106 956, and the same maximum). The note says "no novelty claim and no solution of Collatz".
- **Triage class:** Lean-backed in part (`ParityCoding.scalar_parity_prefix_dvd`, `scalar_parity_injective`, `complement_repeat_of_repeat`, `complementary_both_periodic`); the certificate and the exact-valuation converse are paper proofs.
- **Priority for a full audit:** low — elementary; the manuscript-relevant part is formalized.

### Peak-clock-amortization.md (247 lines)
- **Kind:** proof note (ineffective, on an external theorem) with exact checks (plain-text layout).
- **Subject:** On successive even peaks `x_i` of a hypothetical divergent orbit (or a cycle of large minimum), with `X_i = x_i+1`, arc lengths `L_i` and bit lengths `H_i`: the mean of `L_i/H_i` tends to zero, and consequently rough parts, gcds and lcms of consecutive shifted peaks behave maximally in peak-index density. Read in full.
- **Main claims:**
  1. (A): `(1/K)Σ L_i/H_i → 0` on a divergent orbit; cyclic form `≤ 5 ln 5/R` for every `R` once the minimum is large [conditional on bound (4) of `Peak-rough-separation.md`; the amortization lemma (2) is elementary and was re-derived by hand].
  2. (B): `log R_S(X_i)/log X_i → 1` in peak-index density, for every fixed finite `S` [conditional, same input].
  3. (C), (D): `log gcd(X_i, X_{i+r})/log X_i → 0`; symmetric prime-exponent difference of normalized size 2; lcm of `r+1` consecutive shifted peaks of normalized size `r+1` [conditional; (4) `gcd | C`, `0 < C < 6^N` is elementary].
  4. §4: explicit expanding finite witnesses with maximal novelty, showing the constraints "do not imply descent by themselves" [proved in note by CRT; read].
- **External inputs:** Evertse 1984, Theorem 2 (through `Peak-rough-separation.md` (4)); ineffective thresholds.
- **Lean:** none ("no new kernel theorem").
- **Manuscript:** not in the manuscript ("no manuscript or main change").
- **Red flags:** none seen on a triage reading. Checked by hand: `H_b ≤ H_j + A_j`, `A_j + H_b ≤ 5H_j`, the telescoping bound `Σ L_j/H_j ≤ 5 ln 5 + 5 ln(H_a/H_b)`, and the order of limits (tail first, then `R → ∞`, so no growing `R` enters the ineffective estimate). The statement is about hypothetical objects: "not a claim such cycles exist"; "No claim is made about ordinary-time density"; "Both general scalar questions remain open."
- **Triage class:** Conditional (Evertse 1984 Theorem 2, via `Peak-rough-separation.md`; ineffective).
- **Priority for a full audit:** low to medium — depends entirely on `Peak-rough-separation.md` (4); nothing in the manuscript or Lean uses it.

### Peak-core-clocks.md (239 lines)
- **Kind:** proof note with exact checks (plain-text layout); elementary part plus one imported counting theorem.
- **Subject:** Peak arcs in the shifted coordinate `X = x+1`: `2^{h+d}Y = 3^d(X + 2^h − 1)`; classification of two distinct peaks with the same signature `(core X, core Y, h+d)`; a diversity budget; and bounds on the number of `S`-smooth shifted peaks from a uniform count of solutions of unit equations. Read in full.
- **Main claims:**
  1. Equal signatures at distinct starts force `(2^{h'}−1)/(2^h−1) = 3^k`, whose only solutions with `h < h'` are `(1,2,1)` and `(3,6,2)`; hence at most two starts per signature, of two explicit types (merger, rank reversal) [proved in note; elementary; reproduced by scan].
  2. Two distinct starts cannot share two consecutive signatures with distinct endpoints; on a primitive cycle or nonrepeating orbit no ordered two-signature word repeats [proved in note; followed].
  3. (3): `N ≥ K²/(4Q²) + 3K/2` for `K` arcs with `Q` distinct core labels [proved in note; read].
  4. §4: the `(2r+1)`-term trace is nondegenerate; at most `A(m,b) = exp((6m)^{3m}(b+1))` starting peaks have an `r`-arc return between `S`-smooth shifted peaks [conditional on Evertse–Schlickewei–Schmidt].
  5. (4): `V ≤ 1 + K/(R+1) + B(S,R)`; on a divergent orbit, `S`-smooth shifted peaks have peak-index density zero; an adaptive prime set needs `≥ c_α log K` primes [conditional, same input; constants "gigantic"].
- **External inputs:** Evertse, Schlickewei, Schmidt, "Linear equations in variables which lie in a multiplicative group", Annals of Math. 155 (2002), Theorem 1.1.
- **Lean:** none ("No new result is kernel-verified").
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Tests: a scan of `h < 200`, `h' < 400` finds only `(1,2)` and `(3,6)` with `(2^{h'}−1)/(2^h−1)` a power of 3; the example `248 → 242`, `2240 → 80` (length 8, labels `(83,1)`) verified by hand, as was identity (1) and the rank count `b = 2m + 2(|S|−2)`. The note discloses a failed intermediate run of its checker (uninitialized counter, fixed and rerun). It says "These are necessary arithmetic restrictions, not a proof that every orbit descends."
- **Triage class:** Conditional (Evertse–Schlickewei–Schmidt 2002, Theorem 1.1) for §§4–5; §§2–3 are an elementary paper proof, not audited.
- **Priority for a full audit:** low to medium — `Peak-rough-separation.md` and `Peak-clock-amortization.md` reuse its trace identity.

### Peak-rough-separation.md (264 lines)
- **Kind:** proof note (ineffective, on an external theorem) with an explicit sharpness construction and exact checks (plain-text layout).
- **Subject:** For `r` complete peak arcs from shifted peak `X` to `Y` and a finite prime set `S ∋ 2,3`: a joint lower bound on the rough parts `q = R_S(X)`, `w = R_S(Y)`, a clock budget `2^N ≤ C·q·X^ε`, a sharp threshold `θ_* = 1/(1+√(log_2 3))` for both endpoints being poor, and a lower bound `X^{1/3−δ}` for the symmetric prime-exponent difference. Read in full; §§1–3 followed step by step.
- **Main claims:**
  1. (2)–(4): `q w ≥ c X^{−ε} max(3^{s−d_r}X, 2^N Y/3^{d_r})`, hence `2^N·(Y/(3^{d_r}w)) ≤ c^{−1} q X^ε` [proved in note given Evertse's Theorem 2; ineffective `c = c_{r,S,ε}`].
  2. For `θ < θ_* = 0.44268…`, only finitely many starting peaks have both `q ≤ X^θ` and `w ≤ Y^θ`; poor peaks have peak-index density zero on a divergent orbit [conditional; exponent algebra re-derived].
  3. Sharpness of `θ_*` for adjacent-peak repulsion by an explicit CRT family [proved in note; the construction re-derived by hand].
  4. (8)–(9): `a³b ≥ c X^{1−δ}4^{d_r}3^B(4/3)^D`, hence `P ≥ c X^{1/3−δ}` [conditional; second application of Evertse to a two-term sum; chain (6)–(8) re-derived by hand].
- **External inputs:** Evertse 1984, Theorem 2, (13)–(14) (ineffective).
- **Lean:** none ("No new kernel verification").
- **Manuscript:** not in the manuscript in this form; the same theorem is used for the manuscript's `lem:window` (1121–1147), a single-centre analogue of (4).
- **Red flags:** none seen on a triage reading. Checked by hand: the trace (1) and the valuations used at the places `∞` and 3; (5); `2θ + αθ² = 1` exactly at `θ_*`; the limits `log q/log X → θ_*` and `log u/log Y → θ_*` in the sharpness family; `U/V = ΠF_i` and `1 − V/U < r/v`; the substitution `qw = (a/b)w²`. The note is explicit that the constants are not uniform in `r`, that the exponent `1/3` is not shown sharp, and that "Both general scalar questions remain open".
- **Triage class:** Conditional (Evertse 1984 Theorem 2; ineffective).
- **Priority for a full audit:** medium — `Peak-clock-amortization.md` and §4 of `Ordinary-time-prime-spacing.md` rest on its inequality (4).

