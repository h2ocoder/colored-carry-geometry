# Proof audit 8: `One-circuit-case.md`

STATUS: complete

Independent review of the exploratory note [`../One-circuit-case.md`](../One-circuit-case.md)
on 18 December 2026, by a reader who did not write the note, the script or the Lean file. The
reviewer's report is reproduced below; under each finding the coordinator records what was
changed. The reviewer's own scripts are in [`scripts/notes-audit-8/`](scripts/notes-audit-8/)
(see its `README.md`).

This is a report by an independent reader, not a kernel-checked statement. The note does not
settle its question, and nothing here says that it does.

After the review the coordinator changed the following, none of which the reviewer has read:
the resolutions below; in `lean/ColoredCarry/TwoCopies.lean` the removal of the duplicate lemma
`carry_pair` and one docstring (finding 6 and 10; rebuilt and audited, `INVENTORY.md` §1); in
`experiments/one_circuit_case.py` one further statistic of `criterion` (finding 4) and two
docstrings (finding 10), with the saved outputs regenerated (all earlier keys unchanged, one
key added). The reviewer's scripts were written against the outputs saved before these changes.

## Summary

**Version reviewed.** The note changed twice while it was being reviewed. This report refers to
the file with SHA-256 `35345bb435e9…` (24,138 bytes, 20:55 UTC), sections 0–7, including the
remark "outer labels as valuations" that was added during the review. Companions as read:
`lean/ColoredCarry/TwoCopies.lean` `f4bc00f15f3a…` (commit `c0ecbf7`),
`experiments/one_circuit_case.py` `15dc4ed98368…`, the saved JSON and runs file.

**Coverage.** (1) Every "Verified" statement was compared with the Lean statement (hypotheses,
quantifiers, direction of the divisibility, exponents); the proofs of the new theorems were read.
(2) Every Paper-only argument was re-derived by hand and tested numerically. (3) Every number of
§0 and §4 was traced to a saved output; the default mode and all six larger commands of the
repository script were re-run (outputs identical to the saved files); and all of them were
recomputed with my own implementations over the **full** ranges (`criterion 18`, partial quotients
for `3 ≤ a ≤ 6000`, `twolabel 250`, `relaxed 11`, `weight 200`), with complete agreement.
(4) The logic of the status table and of §5, and the internal arithmetic of §5.

**Verdict.** I found no error in the Verified statements as worded in the note, none in the
Paper-only proofs (Proposition 2, the new remark, Corollary 4, the Reduction, the consequences of
Theorem 5, Corollary 6, the case `d = 3`), and no wrong or untraceable number. Two errors that
were in the text when the review started have been corrected in the reviewed version (findings 1
and 2). What remains is one sentence that states a comparison the wrong way round (finding 3), one
table whose values are attained where they say nothing about configurations (finding 4), and
wording, labelling and cross-reference points (findings 5–12). Nothing computed, heuristic or
conditional is presented as established; the note is open about the question being undecided.

## Findings

**1. §5, "Conjectural" — error, corrected during the review.** First version: "An explicit form
of the conjecture with exponent `7/4` would only give `v < 2.5·S`". The same sentence states
`v < 2εS + O(1)` for exponent `1 + ε`; with `ε = 3/4` this is `v < 1.5·S + O(1)`. The value `2.5`
comes from the cruder chain `3^{S+v} ≤ max < (6·9^S)^{7/4}`, which does not use the size of
`h2^β` relative to `hk|Δ|`. The current text (`1.5·S + O(1)`, weaker than `v < 1.4095·S + 1.63`)
is correct. A step is still left to the reader: `v < 2εS + O(1)` needs Theorem 3,
`h2^β > (3^v k|t₀| − 1)·h|Δ|`, so that `3^v·hk|Δ| ≲ K(6hk|Δ|)^{1+ε}` and `hk|Δ| < 9^S` enters
only with the exponent `ε`.

*Resolution:* the corrected sentence was kept; the missing step was added to the note's §5 in
the reviewer's form (Theorem 3 gives `h2^β > (3^v k − 1)·h|Δ|`).

**2. §1, after Proposition 2 — error, corrected during the review.** First version: "integers
`F` with `|F| ≤ g² < 9^S`, far below the two moduli `2^β` and `3^a`". `9^S < 3^a = 3^{S+v}`
only if `v > S`, while the note allows `v` down to `0.2047·S − 3.85`. Sizes do not put `|F|`
itself below the moduli either: among the eight size-admissible data of the previous note
(§3.4; convergents, not carries) the one with `a = 24`, `β = 37`, `S = 22`, `r = 11`, `v = 2`,
`h/k = 187/91`, `Δ = −3,520,507`, `t₀ = −25` has `|F| = Δ²|t₀| ≈ 3.1·10^14 = 1097·3^24 > 2^37`
(`check4`, part a2). By Theorem 3, `|F|/2^β < |Δ||t₀|/(3^v k|t₀| − 1)`, so `|F| < 2^β` holds when
`|Δ| ≤ 3^v k − 1`, in particular when `k² ≥ 3^{S−v}`. The current sentence ("when `g` is small …;
in general … `g²` need not be below the moduli") is correct.

*Resolution:* the corrected sentence was kept. The reviewer's example was not added to the
note; it is recorded here.

**3. §4, last sentence of "Partial quotients" — wording, wrong direction.** "The scan of the
previous note tests a slightly different, sharper inequality on remainders". That inequality is
`2^β r_{n+2} < 2·3^{a−v_lo} r_{n+1}`, i.e. `ζ_{n+1} > 3^{v_lo}/(2θ)`. For `θ > 1/2` this asks for
less than `a_{n+1} ≥ 3^{v_lo} − 2`, so more convergents pass it; the script of the previous note
applies it on bit lengths, with a margin on the safe side. Computed for `3 ≤ a ≤ 2000`
(`check3`): 509 steps pass both tests, 202 pass only the old inequality (all with `θ > 0.76`),
7 pass only the new requirement (six with requirement `1` at `a ≤ 9`, one with `θ = 0.40`). The
old inequality is last passed at `a = 75` (as the previous note reports), the new requirement at
`a = 51`. The previous note itself calls it "the coarser remainder test". What is sharper in the
previous scan is the exact size test applied afterwards, not the inequality on remainders.

*Resolution:* sentence rewritten: the scan of the previous note uses a coarser inequality on
remainders as a first filter (last passed at `a = 75`) and then an exact size test.

**4. §4, table "Least value by level" and "The minimum does not grow in this range" —
overstatement of what the table shows.** The numbers are right. But for every `S ≥ 8` the minimum
over `v` is attained at `v = 1`, far from the sign change of `F` (`check7`):

| `S` | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| note (`log₁₀ min`, all `v`) | 3.58 | 5.25 | 5.75 | 6.10 | 4.35 | 4.24 | 5.48 | 5.43 | 4.40 | 4.33 | 4.29 | 5.51 | 4.42 | 4.36 |
| attained at `v` | 2 | 3 | 2 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| least `v` with `F > 0` for that pair | 2 | 4 | 3 | 7 | 6 | 5 | 8 | 7 | 9 | 8 | 7 | 13 | 12 | 11 |
| `log₁₀ min` over the two `v` at the sign change | 3.58 | 5.25 | 5.75 | 7.26 | 4.98 | 4.46 | 5.98 | 5.48 | 5.81 | 5.29 | 4.79 | 8.01 | 8.40 | 7.87 |

For `v ≤ v* − 2` (`v*` the least `v` with `F > 0`) the inequality `|F| ≤ g²` is impossible for
every pair: `F(v+1) = 4F(v) + 3^v Nc`, so `F(v+1) < 0` gives `|F(v)| > 3^v Nc/4 > g²`
(`g ≤ |c − c'| < 3N/4`); this is §3.2 of the previous note. At `v = 1` the tabulated value is
of the order of `3·k²·N/c` for a pair of small height (`k = 67` or `233`; `451` at `S = 8`) with a
large `g`; it is a constant of such a family and says nothing about how close a pair comes to a
configuration. At the
two contraction lengths where a configuration is possible the minimum is larger, by `10^4` at
`S = 17`. The sentence is literally true ("attained by pairs of small height, where the common
divisor is large"), but the row should be the restricted one, or the text should say where the
minimum is attained.

*Resolution:* confirmed. The script's function `criterion` now also reports the least value
over the two contraction lengths at the sign change of `F`
(`log10_least_abs_F_over_g_squared_at_the_sign_change_by_S`); its values for `S ≤ 18` agree with
the reviewer's row to the two decimals shown. The note's table has both rows, says that only the
second measures closeness to a configuration, gives the one-line argument for the other `v`, and
no longer says that the minimum "does not grow"; it says that the second row shows no trend and
that its least value is the one at `S = 5`.

**5. Preamble, "Status labels. As in INVENTORY.md §2 … *Candidate* (a statement proposed without
proof)" — wording.** INVENTORY §2 defines *Candidate* as "Lean source exists but has not passed
the full build and axiom audit". Item 13 uses the note's own meaning (a conjecture). The two
meanings should not share one name; "Open" would do.

*Resolution:* the note now uses the label *Open* for item 13 and says why the word Candidate
is not used; the research logs were changed in the same way.

**6. §1, closed form `12c = 4·3^S − 3·2^{S+r} + Σ…`: "(Computed …; a proof by induction … is
routine and is not written out)" — status label too weak.** The identity is already a Lean
theorem of the repository, `SparseCarry.twelve_carry` with `cutSum_eq_sum` (labels `≥ 1`); the
inventory lists it as Verified. Likewise `TwoCopies.carry_pair` (§3) restates the existing
`SparseCarry.carry_pair`.

*Resolution:* the note now cites `SparseCarry.twelve_carry` and `cutSum_eq_sum` for the
closed form (Verified, labels `≥ 1`) and `SparseCarry.carry_pair` for two-label words. The
duplicate `TwoCopies.carry_pair` was removed from the Lean file; `carry_pair_sub` is proved from
the existing lemma. Build and audit were repeated (`INVENTORY.md` §1).

**7. §0, items 6 and 4 — wording.** Item 6: "In a configuration the integer `F` determines both
words" omits "for given clocks `(S, r, v)`", which Proposition 2 has and needs (the residues are
taken modulo `2^β` and `3^a`). Item 4: "`Δt₀ = ±gcd(c, c')`": the sign is always `+`, because
`c = kΔt₀ > 0` and `k > 0`.

*Resolution:* both changed in §0; §3 now says `Δt₀ = gcd(c, c')` with the reason for the
sign.

**8. §5, "Ineffective": "By the identity in the proof of Corollary 4 the partial quotients of
`3^a/2^β` are then at most about `3^{2εa}`, so `Q(a₀)` holds for some `a₀`" — gap (inside a
Conditional paragraph).** Proposition 4 of the previous note applies Ridout's statement to
`p = k3^a`, `q = h2^β` with `h, k` prime to six. `Q` concerns every convergent `p_n/q_n`; `q_n`
may be even and `p_n` divisible by three, so `q_n 3^a` and `p_n 2^β` need not be coprime, and the
"finitely many exceptions" are pairs `(p, q)`, not triples `(a, β, n)`. I checked that both points
go through: after cancelling `2^e ∥ q_n` and `3^f ∥ p_n` the statement gives
`q_n|Δ_n| ≳ 2^β (p_n 2^β)^{−ε}`, which is the same bound; and a fixed exceptional `p/q ≠ 1` forces
`|θ − p_n/q_n| = θ|1 − q/p|`, hence bounded `q_n` and finitely many `(a, β)`. The conclusion
stands (conditionally), but the argument is in neither note.

*Resolution:* the two steps were added to the paragraph, re-derived by the coordinator: for a
convergent `p_n/q_n` the reduced form of `q_n 3^a/(p_n 2^β)` has `Π|·|_ℓ ≤ 3^{−(a−f)}2^{−(β−e)}`
with `2^e ∥ q_n`, `3^f ∥ p_n`, which gives `p_n|Δ_n| ≥ 3^a (p_n 2^β)^{−ε}`; an exceptional value
of that fraction fixes `|θ − p_n/q_n|/θ`, hence bounds `q_n` and `p_n` and leaves finitely many
`θ`. (For `θ < 1` the convergent `p_0/q_0 = 0/1` is not covered by this; the partial quotient
that follows it is `⌊1/θ⌋ ≤ 3`.) The paragraph remains Conditional on Ridout's theorem.

**9. §5, "Effective": "(Baker and Coates; Beukers; Dubickas; Habsieger; Zudilin), obtained by
Padé approximation, give … `> 0.58^n`" — literature, not checked against sources by the author;
one point looks wrong.** A web search summary of the abstract and introduction of W. Zudilin,
*A new lower bound for `‖(3/2)^k‖`*, J. Théor. Nombres Bordeaux 19 (2007), 311–323
([journal page](https://jtnb.centre-mersenne.org/articles/10.5802/jtnb.588/),
[Numdam](https://www.numdam.org/articles/10.5802/jtnb.588/)) gives `0.5803^k` for `k` above an
effectively computable bound, and describes Baker–Coates (1975) as the first non-trivial
effective estimate, obtained from p-adic linear forms in logarithms, with the constant
`2^{−(1−10^{−64})}`. So `0.58` is Zudilin's value; Baker–Coates is neither a Padé result nor of
that strength. I did not open the papers; the constants of Beukers, Dubickas and Habsieger were
not confirmed. The arithmetic is right (`0.58^n = 2^{−εn}` with `0.78 < ε < 0.79`), and the
section says plainly that it is from memory.

*Resolution:* paragraph rewritten. A second search summary obtained by the coordinator agrees:
`0.5803^k` for `k` above an effectively computable bound is Zudilin's theorem, by Padé
approximation, and the constants `0.5769` and `0.5770` preceded it. The note now attributes
`0.5803` to Zudilin only, describes Baker and Coates as the first effective estimate by p-adic
linear forms in logarithms, and says that the papers were not opened and that the attribution of
the earlier constants was not confirmed.

**10. Cross-references in the companions — wording.** The docstring of
`one_circuit_quality_of_two_copies` refers to "note …, Section 3" for the partial-quotient
consequence; it is §2 (Corollary 4). In the script, `quotients` says "(note, Section 3)" (it is
§2 and §4) and `weight` says "(note, Section 6)" (it is §4).

*Resolution:* the three references were corrected (Lean docstring: Section 2, Corollary 4;
script: Sections 2 and 4, and Section 4).

**11. §4, descriptions of two searches — wording.** Relaxed model: words whose carry is zero (the
words `(1,…,1)`, 11 of them for `S ≤ 11`) are left out of the 248,906 pairs; and in this model
`|F| ≤ gcd²` is not a necessary condition (carries may be divisible by three, and integrality of
the five numbers gives only `Δ ∣ g·gcd(3^v, h)`), so "the size condition" of item 10 is only a
count. The divisibility is tested for all 9,442,698 values of `F`, as stated. Two labels: "four
contraction lengths … each" — one pair has three (tests `20,091,967 = 4·5,022,992 − 1`).

*Resolution:* §4 and item 10 of §0 now say that words with carry zero are left out of the
relaxed model, that `|F| ≤ gcd²` is not a necessary condition there and the number 166 is only a
count, and that one two-label pair has three contraction lengths (20,091,967 tests).

**12. §1, remark "outer labels as valuations" — wording.** "In a configuration
`v_2(F + 3^{a+S−1}) = a_1 − 1`, `v_3(F + 2^{β+S+r−2}) = a'_r − 1`": the proof uses nothing about
configurations, and the two equalities hold for every ordered pair of words of one class and every
`v ≥ 0` (87,120 triples, `check7`). Only the smallness of `F` is special to a configuration. The
last sentence of the remark ("was not read by the reviewer") is out of date: I read and checked it
(see below).

*Resolution:* the remark is now stated for every ordered pair of words of one class and
every `v ≥ 0`, with the sentence that only the size of `F` is special to a configuration; its
last sentence now says that the reviewer read and checked it.

## Checked and found correct

*Lean statements against the note.*
- `one_circuit_iff_dvd`: words nonempty, labels `≥ 2`, equal sum and length, `v ≥ 1`, `w ≠ w'`;
  `(∃ y₀ z₀ y₁ z₁ y₂, Circuit w v y₀ z₀ y₁ ∧ Circuit w' v y₁ z₁ y₂ ∧ equal valleyCoord ∧ equal
  peakCoord ∧ y₁ ≠ y₀) ↔ (2^{S+r+2v}·c' − 3^{S+v}·c) ∣ c²`, with `c` the carry of the first word.
  This is Theorem 1 as worded. `one_circuit_dvd`: `y₀·F = 3^v c²`, `y₁·F = 3^v c c'`.
- `one_circuit_quality_of_two_copies`: coprime `h, k ≥ 5`, `k c' = h c`, `y₀ = 3^v k² t₀`,
  `t₀ ≠ 0`, `0 < y₀ → 5 ≤ t₀`, `(3^v k|t₀| − 1)·|h2^β − k3^a| < 2^β`. This is Theorem 3. The standalone
  `one_circuit_quality` uses only the bound `c' ≤ N − D`, as its docstring says.
- `carry_sandwich_sub`, `dvd_middle_sub`, `one_circuit_scale_dvd_middle`, `carry_pair`,
  `carry_pair_sub`, `two_label_gcd_dvd`: as stated in §3. Exponents `p − 1`, `q − 1`, `p + q − 1`
  are guarded by `1 ≤ p`, `1 ≤ q`; no other natural subtraction occurs in the new statements.
- Earlier theorems `one_circuit_two_copies`, `one_circuit_approx`, `one_circuit_convergent`,
  `one_circuit_two_copies_exist`: used as the note says; `F ≠ 0` is part of `F ∣ c²` in `ℤ`.
- Vacuity. The hypotheses of `one_circuit_iff_dvd` are satisfiable, neither side has a known
  instance, and the note says so. `one_circuit_dvd` and `…_of_two_copies` assume a configuration.
  The hypotheses of the standalone `one_circuit_quality` have no instance among real carries with
  `S ≤ 12`, `v ≤ 12` (`check7`); that is expected and is not a defect of the statement.

*Theorem 1 where it is not vacuous* (`check2`). Real carries, `S ≤ 11`, `v ≤ 6`, 8,556 triples:
`y₀ = 3^v c²/F`, `y₁ = 3^v cc'/F` satisfy both circuit equations and both coordinate equalities as
rationals, `y₁ ≠ y₀`, `y₀` is the unique solution, and the five numbers of the relaxed model are
the five endpoints. Synthetic odd `c ≠ c'` with `c'` prime to three: the definition of a
configuration (five integer endpoints, `y₀ ≠ 0`, `y₁, y₂` odd) agrees with `F ∣ c²` in 68,651
cases, 2,773 of them configurations; there `F = Δ²t₀`, `|F| ≤ g²`, `sign F = sign y₀`.

*Paper-only arguments.*
- Remarks after Theorem 1: `F = gΔ`, condition `Δ ∣ g`, `|F| ≤ g²`; `F` is prime to three, which
  the second remark uses silently; `c'²/c = h²Δt₀/k`.
- Proposition 2: both cases re-derived. `F > 0`: `2^β > 3^v c` in all 862,770 cases with
  `S ≤ 14`. `F < 0`: holds on synthetic data with `|Δ| ≤ g`; for real carries `c ≥ 2^β` does occur
  (17,375 cases), never with `|Δ| ≤ g`, so "in a configuration" is needed. Congruences checked.
- New remark: both factorizations and both valuations re-derived (they hold also for `r = 1`);
  `F = −1` for coprime carries; `v_2(3^n − 1) = 1` or `v_2(n) + 2`, `v_3(2^m − 1) = v_3(m) + 1`
  for even `m`.
- Corollary 4: `Real.convergent` is the floor recursion; for rational `θ` it is constant `= θ`
  after termination, so `h/k ≠ θ` puts `n` below the last index; `n ≥ 1` because `q_0 = 1 < 5 ≤ k`;
  the last Euclidean quotient is `≥ 2`, so `ζ_{n+1} > 1`. The identity
  `|q_nθ − p_n| = 1/(q_nζ_{n+1} + q_{n−1})` was verified exactly for all `0 ≤ n < m` of all
  admissible fractions with `a ≤ 40` (3,110 cases, including `n = 0` with `q_{−1} = 0` and the last
  proper convergent). The step to `a_{n+1} ≥ 3^v|t₀| − 2` is correct, and `−2` is attained in the
  synthetic analogue (109 of 6,715 convergents), so the argument gives no more.
- Constants: `2log₂3 − 3 = 0.169925… > 0.1699` (`9^10000 > 2^31699`), `2log₂3.02 < 3.19`
  (`302^200 < 2^319·100^200`), and `2β − 3a > 0.1699a − 3.19` directly for every `a ≤ 20001`.
- Reduction: at most four `β` for each `a`; exponents of a configuration are admissible;
  `Q(a₀)` implies `S + v ≤ a₀`. At `a = 20001` the requirement has 5,381 to 5,391 bits.
- §3: consequences of Theorem 5 for all 23,616 ordered pairs with `S ≤ 14`; Corollary 6 for all
  2,984 unit moves with `S ≤ 16` (gcd 1) and `gcd ∣ 3^d − 2^d` for 6,672 two-label middle parts;
  `3³ − 2³ = 19` has no divisor `≡ 5 (mod 6)`.

*Numbers.* 4,180 words; 977,562 pairs; 55,769,652 values of `F`; none with `|F| ≤ gcd²`, none with
`F ∣ c²` (tested directly whenever `|F| ≤ c²`); least ratio 3,809 at `(3,2),(2,3)`, `v = 2`; the
table by level; largest gcd 2,896,979 with `67` and `61`; least height 67 (also at `S = 5`).
23,986 fractions; 66,696,459 partial quotients; largest 25,200,457 at `(2683, 4254)`; 79 admissible
pairs violate `Q`, the last is `(51, 80)`, `v_lo = 7`, quotient 2,826; the eleven block values;
slope `0.269` bits per unit of `a`; at `a = 6000` the requirement has at least 1,611 bits.
5,022,992 two-label pairs, none with `|F| ≤ (3^d − 2^d)²` (also for every `v ≤ 3S + 5` when
`S ≤ 40`). Relaxed model: 248,906 pairs, 9,442,698 values, 166, least ratio 0.132, no solution.
Weights `−5.30`, `−17.56`, `−84.39`, `−167.57`, total `−5.237` (exact rationals); slope `−0.832`.

*Logic of §0 and §4.* "`Q` holds on `52 ≤ a ≤ 6000`" is exactly what the script tests: its
selection of `β` is the definition of an admissible pair, it takes every partial quotient `a_j`,
`j ≥ 1`, including the last, and `top > 3^{v_lo} − 3` is the negation of `a_j < 3^{v_lo} − 2`.
The `criterion` search uses neither the restriction to two values of `v` nor continued fractions;
it shares the functions `carry` and `words` with the earlier script, and my own implementation
agrees with it. The relaxed model and the weight are described as the code computes them (the
float choice of `v` equals the exact one in every class with `S ≤ 200`). Items 7–11 are labelled
Computed or Heuristic, item 12 an assessment, item 13 unproved.

*§5 arithmetic.* `ε = 0.169` suffices from `a ≈ 4474` on with the stated constants; Ridout's
statement of the previous note gives the bound up to `k^ε`; `0.58^n ↔ ε ≈ 0.79`; abc with
`1 + ε` gives `v < 2εS + O(1)` (with the step named in finding 1), contradiction for `ε < 0.1`.

## Not checked

- Lean was not built and no proof was replayed; statements and proofs were read in the source.
  The inventory records a build and audit at `c0ecbf7`; I did not verify that record.
- The literature of §5 (Ridout, Mahler, the effective bounds, abc) was not consulted, apart from
  the one search summary quoted in finding 9.
- Results of the previous note were taken as stated, except `θ < 3 + 1/50`, the one-line argument
  of its §3.2 and its eight size-admissible data, which I re-derived. Its scan to `a = 20000` was
  not re-run. `SparseCarry.no_three_consecutive_copies` and `no_three_term_gp` were not re-read
  beyond their statements.
- The modelling assumptions of the heuristic weight were not assessed, only its arithmetic.
- The synthetic tests of Proposition 2 (63 cases) and Theorem 3 (127 cases) are small; these two
  rest on the hand derivation and, for Theorem 3, on the Lean theorem.
