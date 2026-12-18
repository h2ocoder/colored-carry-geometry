# Proof audit: Drop-reset-height §1 (and its use in §§2–6); Cycle-product-band §§3–4

STATUS: complete

Audit date: 18 December 2026. Auditor's scripts are in
`research/audit/scripts/diophantine-3/` (listed at the end).

## Summary

**Coverage.** `research/Drop-reset-height.md` §1 (lines 35–91) line by line; the
introduction (lines 1–34) and §§2–6 (lines 92–352) for how they use §1, with their exponent
arithmetic recomputed; the test machinery of §§2, 4, 5 (taken from `Drop-phase-lock.md`) only
read. `research/Cycle-product-band.md` §3 (lines 137–176) and §4 (lines 178–217) line by line;
§§1–2, 5 read only for the statements they supply. The automaton counting of
Cycle-product-band (§2, the `large`/`small`/`localized` counts) is **outside my scope and was
not checked**. Both repository checkers were run read-only and pass.

**Headline results and verdicts.**

- *Drop-reset-height §1, inequality (1):* for every `j ≥ 1` and every integer `l`,
  `|l ln 2 − j ln 3| ≥ c j^(−10.95)` with an effective absolute `c` (following the proof:
  `c ≈ 5.0·10^(−186)`; the proof in fact gives exponent `σ' = 10.94717`). Integrality,
  nonvanishing, the sign argument and both size estimates are proved for every odd `k`, hence
  for all `j`; I followed every step and re-verified the three numerical inequalities
  independently (exact rational arithmetic; my own adaptive bisection for the maximum).
  **Verdict: proof stands, Conditional only on `lcm(1..d) < 3.025^d`** for all `d = 52k+1`
  (`k` odd, unbounded), quoted from `Drop-elementary-period.md` §3 (not audited here; also
  implied by published Chebyshev bounds I recall, e.g. Hanson's `lcm(1..n) < 3^n`, not
  checked). Numerically verified for `d ≤ 10^7`. Exponent 10.95 is far weaker than the
  published irrationality measures of `log_2 3` (from memory, not checked), so no extra
  caution is needed on that account.
- *Drop-reset-height §§2–6 (counting theorems `O(Q^0.31)`, `O(Q^0.24)`, `O(Q^0.66)`,
  `O(Q^0.64)`, and `0.105`, `0.4` with Bondareva–Luchin–Salikhov):* every use of (1) is inside
  its proved range (`j = 2q, 2⌊i/g⌋, 2q_0, 2|q−q'|`, all positive) and with the proved
  exponent; all exponent comparisons recomputed and true. **Verdict: Conditional** on
  `Drop-phase-lock.md` (tests, modulus (2), intercept estimate (3), order decoder — Not
  checked by me) and, for the second row, on the external theorem. No explicit thresholds
  (all results are asymptotic; with `c ≈ 10^(−186)` any threshold would be enormous).
- *Cycle-product-band §3:* `|n − sρ| > 1/(8230s)` for all `1 ≤ s ≤ 2^16384`, all `n`, hence
  `m < 4115 s²` for **every positive integer cycle** with `s ≤ 2^16384` (identity
  `n − sρ = Σ log_2(1 + 1/(3x_i))`; no band or primitivity hypothesis). Continued fraction
  reproduced independently with different certified series at precision `2^(−33600)`: 9,598
  terms counting `a_0 = 0`, maximum partial quotient 8,228 (at index 4312), first denominator
  above `2^16384` has 16,385 bits. **Verdict: Checked.**
- *Cycle-product-band §4:* `m < 3/(8(n/s − ρ))` (constant `0.75318`, rational bound `0.75637 <
  0.76`, then `0.76/2.07 = 0.36715 < 3/8`) and `s < 2^36 ⇒ m < 2^71` (indeed `m < 2^67.2`) hold
  for **every positive integer cycle**, not only under `M ≤ 4m`. The Stern–Brocot covering is
  complete (205 contiguous half-open intervals from `s = 1` past `2^130`; 163 meet
  `[2^36, 2^130]`, giving the 489 type checks). **Verdict: Checked with repair** (one omitted
  hypothesis, harmless for the conclusion).

**Status counts.** Drop-reset-height: 10 Checked, 10 Conditional, 2 Not checked.
Cycle-product-band (§§3–4 plus the statement B.0): 7 Checked, 3 Checked with repair,
1 Conditional, 2 Not checked. No Gap, no False.

**Repairs (one line each).**
- Cycle-product-band §4, line 184: `11(1/576 + 1/(2m)) < 1/48` holds only for `m ≥ 3169`; state
  the twelve-phase bound for `m ≥ 3169`, and note that for `s < 2^36` the case `m ≤ 3168` is
  trivial (the lower bound `m > 2^35` of §1 is not available there).
  (Affects B.7, B.9, B.10; conclusions unchanged.)

**Thinnest margins.** Drop-reset-height: `log C/log(1/E) = 10.947169 < 10.95` (0.0028; decided
exactly by `146^219·6^20 < 10^490`); `E/(A·max|P|/x^47) = 1.0070` and
`C/(A|P(−r)|/r^47) = 1.0198` (both certified exactly); `x/κ = 0.309634 < 0.31` (3.7·10^(−4));
`(4.12 − 2.074)/5.12 = 0.399609 < 0.4` (3.9·10^(−4)); `(σ−x)/(1+σ) + x/(κ+a) = 0.309416 < 0.31`;
`(10.95 − 3.31)/11.95 = 0.639331 < 0.64`. Cycle-product-band: max partial quotient exactly
8228 against the bound's 8228; `0.75637 < 0.76`; `max m_0 = 2^67.2 < 2^71` (3.8 bits).

**What the conclusions depend on.** Drop-reset-height §1: `Drop-elementary-period.md` §3
(lcm bound) only. §§2–6: additionally `Drop-phase-lock.md` (unaudited) and, for the second row
of the table, Bondareva–Luchin–Salikhov Theorem 1 (external, not checked).
Cycle-product-band §§3–4: nothing outside the note (certified series and exact
arithmetic). The note's main theorem additionally depends on the automaton counts (not
checked here).

**Not checked.** `Drop-phase-lock.md` and everything in Drop-reset-height §§2, 4, 5 that rests
on it (modulus (2), estimate (3), the order decoder beyond the checker's 2,592 examples); the
comparison with `Drop-free-excursions.md`; the external theorem of §6. In
Cycle-product-band: §§1–2, 5 beyond their statements, the automaton counts `A(U,k)`, the 489
small checks and the localized counts (I only ran the checker).

## Note 1: `research/Drop-reset-height.md`

Scope: §1 (lines 35–91) line by line; the introduction (lines 1–34) and §§2–6 (lines 92–352)
for how they use the estimate of §1. The 2-adic/3-adic test machinery of §§2, 4, 5
(valuation tests, the modulus (2), the intercept estimate (3), the order decoder) rests on
`Drop-phase-lock.md`, which I did not audit; those steps are marked "Not checked" below.

### What §1 proves (answer to question 1)

Statement proved: there is an absolute, effectively computable constant `c > 0` such that for
every integer `j ≥ 1` and every integer `l`,

    |l ln 2 − j ln 3| ≥ c · j^(−σ'),   σ' = log C / log(1/E) = 10.947168711…,

hence (1) with `σ = 219/20 = 10.95`. The linear form is `Λ = l ln 2 − j ln 3` (homogeneous,
two logarithms, no constant term). The range is **all** `j ≥ 1`, `l ∈ Z`: the case `j < l < 2j`
is handled by the polynomial argument for every odd `k ≥ 1`, and the other cases are trivial
(`|Λ| ≥ j ln(3/2)` for `l ≤ j`, `|Λ| ≥ j ln(4/3)` for `l ≥ 2j`). Following the proof through gives
the explicit constant `c = 1/(2 · 3.025 · (13/5) · C² · 14^σ') ≈ 5.0·10^(−186)` (my
computation, `exponents_sec2_6.py`); the note writes only `≫`.

In terms of the irrationality measure of `log_2 3` this is `μ ≤ σ + 1 = 11.95`. From memory
(not checked here): published bounds are much stronger (Rhin 1987: about 8.6; Wu–Wang 2014:
about 5.125; Bondareva–Luchin–Salikhov: about 5.116). So the claim does **not** improve on the
literature and needs no extra caution on that ground; the note itself disclaims optimality.

Integrality, nonvanishing and both size estimates are proved for every odd `k` (hence every
`j`), not for a sample. The only input not proved in the note is `lcm(1,…,d) < 3.025^d` for
`d = 52k+1`, `k` odd, **for all such `d`** (an infinite range, since `k` grows like
`log j`). It is quoted from `Drop-elementary-period.md` §3 (claimed there for all real
`y ≥ 1`, via a sieve to `10^6` plus a Chebyshev-type argument), which I did not audit. It is
also implied by published bounds that I recall but did not check here (Hanson 1972:
`lcm(1..n) < 3^n`; Rosser–Schoenfeld: `ψ(x) < 1.03883x`). I verified it numerically: exactly
(`lcm·40^d < 121^d`) for `d ≤ 4000`, and in floating point (`ψ(d) ≤ 1.038821 d`, maximum at
`d = 113`, against `ln 3.025 = 1.106911`) for `d ≤ 10^7`.

Margin `10.9472 < 10.95`: decided exactly. `E^219 C^20 < 1` is equivalent to
`146^219 · 6^20 < 10^490`, an integer inequality, true (my script and the repository checker).
The value of the ratio is `log C/log(1/E) = 10.94716871…`; margin `0.00283` in the exponent.
It depends on (a) the two certified inequalities `A·max|P|/x^47 < E` and `A|P(−r)|/r^47 < C`,
whose own margins are thin but certified: the true values are `A·max = 1.449847·10^(−8)` (ratio
`E/(A·max) = 1.00700`, maximum at `x = 2.25550`) and `A|P(−r)|/r^47 = 5.88338·10^85` (ratio
`1.01982`); and (b) the lcm constant `3.025`, which enters through `A = 3.025^52` (with the true
maxima instead of `E, C` the exponent would be `10.9418`; with lcm base 3 it would be
`10.663`; these alternative numbers are for information only).

### Claim entries, §1

**1.1 (lines 37–43) Inequality (1), `|l ln 2 − j ln 3| ≫ j^(−σ)`, `σ = 219/20`, for positive `j`
and integer `l`.** Kind: proved in the note, with one quoted input (lcm bound) and one
computation (the two maxima). Check: all steps followed below (1.2–1.9). Dependency:
`Drop-elementary-period.md` §3 for `lcm(1..d) < 3.025^d`, all `d ≡ 1 (mod 52)` of the form
`52k+1`, `k` odd. **Status: Conditional** (on the lcm bound only; every other step Checked).

**1.2 (lines 45–46) Reduction to `j < l < 2j`.** If `l ≤ j` then `−Λ ≥ j ln(3/2)`; if `l ≥ 2j`
then `Λ ≥ j ln(4/3)`. Both are `≥ ln(4/3) ≫ j^(−σ)`. **Checked.**

**1.3 (lines 47–50) The polynomial `P`; degree `99k`; alternating coefficients.** Degree
`26+37+24+8+2·2 = 99`. Roots: `2, 3, 4, 12/5` and `(35 ± √73)/12 ≈ 2.2046, 3.6287`
(discriminant `35² − 4·6·48 = 73 > 0`): all real and positive, leading coefficient
`5^8 6^2 > 0`. So `c_i = (sign) (−1)^(99k−i) |c_i|` with every `c_i ≠ 0` (elementary symmetric
functions of positive numbers). Verified by exact expansion for `k = 1, 3, 5`
(`height_sec1.py`, `structure`). **Checked.**

**1.4 (lines 53–55) `d = 47k`, choice of `e`, and `c_{d−e}Λ < 0`.** Sign of `c_{d−e}` is
`(−1)^(99k−47k+e) = (−1)^e` (`52k` even). If `Λ > 0` take `e = 1`: `c_{d−1} < 0`. If `Λ < 0`
(`Λ ≠ 0` since `2^l ≠ 3^j` for `j ≥ 1`) take `e = 0`: `c_d > 0`. Verified also by expansion for
`k = 1,3,5`. **Checked.**

**1.5 (lines 56–61) `I_2 < 0 < I_3`, `S > 0`, and the logarithmic term of `S` is `c_{d−e}Λ`.**
`P` has sign `sgn(x−3)` (only `(x−3)^37` has odd exponent), `k` odd, so the integrand of `I_2` is
negative on `(2,3)` and that of `I_3` positive on `(3,4)`. With `l − 2j < 0 < l − j`, both
summands of `S` are positive. Log term: the integrand is `Σ_i c_i x^(i+e−d−1)`; the exponent
`−1` occurs only at `i = d−e`, giving `c_{d−e}[(l−2j) ln(3/2) + (l−j) ln(4/3)]
= c_{d−e}[l ln 2 − j ln 3]`. Re-derived by hand and by the coefficient identity in
`height_sec1.py`. **Checked.**

**1.6 (lines 61–72) Integrality: `L(S − c_{d−e}Λ)` is a positive integer, `L = lcm(1..52k+1)`.**
Exponents `t = i + e − d` of the antiderivative range over `[−47k+e, 52k+e]`, so `|t| ≤ 52k+1`
and every denominator `t` divides `L`. For `t < 0`, `|t| ≤ 47k − i`; the endpoint powers
`2^t, 3^t, 4^t = 2^(2t)` are cleared by `v_2(c_i) ≥ 94k − 2i ≥ 2|t|` and
`v_3(c_i) ≥ 47k − i ≥ |t|`. These valuations follow from `P(4x) = 2^94 R(x)` and
`P(3x) = 3^47 R'(x)` with integer `R, R'` (contributions `(26,0,48,16,4)` and `(0,37,0,8,2)`,
each re-derived), hence `4^i c_i ≡ 0 mod 2^(94k)`, `3^i c_i ≡ 0 mod 3^(47k)`. Verified by
expansion for `k = 1,3,5`. Positivity: `S − c_{d−e}Λ = S + |c_{d−e}Λ| > 0`. As an independent
test I computed the rational part `R = S − c_{d−e}Λ` exactly for `k = 1, 3` and seven pairs
`(j, l)` each (both signs of `Λ`): `L·R` is an integer and positive in all 14 cases
(`integrality`). **Checked.**

**1.7 (lines 74–76) Constants `A = 3.025^52`, `r = 13/5`, `E = 146·10^(−10)`, `C = 6·10^85`, and
`L ≤ 3.025 A^k`.** `L = lcm(1..52k+1) < 3.025^(52k+1) = 3.025·A^k` given the quoted bound.
Used for every odd `k`, i.e. for infinitely many `d`; numerically verified for `d ≤ 10^7`
only (see above). **Conditional** on `Drop-elementary-period.md` §3 (or on the published
bounds recalled above).

**1.8 (lines 77–84) The three verified inequalities.**
(a) `A max_{[2,4]} |P(x)|/x^47 < E`. I read the checker: `B = 120000` subintervals per unit,
`2B = 240,000` closed subintervals of `[2,4]`; on each, every linear factor is bounded by its
largest absolute endpoint value (correct: `|ax+b|` is convex), the quadratic likewise
(correct because its vertex `35/12` is a grid point, `35·120000/12 = 350000`, so it is
monotone on each subinterval), and `x^47` by the left endpoint. The integer comparison
`u·num < v·j^47` is exactly `A·(bound) < E`. I re-proved it independently by adaptive exact
bisection of `[2, 35/12]` and `[35/12, 4]` (509 boxes, same factor bounds, different
subdivision; `bisect_check`). True maximum `A·max = 1.449847·10^(−8)` at `x = 2.25550`
(the two largest local maxima of `|P|/x^47` are `1.45748·10^(−33)` at `x = 2.25550` and
`1.44046·10^(−33)` at `x = 3.71596`), margin 0.70 %.
(b) `A|P(−r)|/r^47 < C`: exact rational check, value `5.88338·10^85`, margin 1.98 %.
(c) `E^219 C^20 < 1`: exact, see above. **Checked.**

**1.9 (lines 85–90) `LS ≤ 7jE^k`, `L|c_{d−e}| ≤ 3.025 r C^k`, choice of `k`, conclusion.**
`|I_a| ≤ max_{[a,a+1]} x^(e−1) (|P|/x^47)^k ≤ (max_{[2,4]} |P|/x^47)^k` since `x^(e−1) ≤ 1`;
`|l−2j|, |l−j| < j`; so `LS < 2j · 3.025 · (A·max)^k < 6.05 j E^k`. Alternation gives
`|P(−r)|^k = Σ|c_i| r^i ≥ |c_{d−e}| r^(47k−e)`, so `|c_{d−e}| ≤ r^e (|P(−r)|/r^47)^k ≤ r(…)^k`.
Then `1 ≤ L(S − c_{d−e}Λ) = LS + L|c_{d−e}||Λ|`, and for the least odd `k` with `14jE^k < 1`
we get `|Λ| ≥ 1/(2·3.025·r·C^k)`; `k ≤ log(14j)/log(1/E) + 2` (least integer, plus at most one
for parity), so `C^k ≤ C^2 (14j)^σ'`. All re-derived. **Checked.**

**1.10 (lines 37–41, text) "improve the exponent 40 … to σ = 219/20"; "no claim about the best
published irrationality measure".** Comparison with `Drop-free-excursions.md` not audited
(Not checked); the disclaimer is accurate (see literature remark above).

### How §§2–6 and the introduction use (1) (answer to question 2)

(1) is proved for all `j ≥ 1`, all `l`. Every use below applies it with a positive integer `j`
and an integer `l`, so **every use is inside the proved range**. All later results are
asymptotic (`O(·)`, "sufficiently large `Q`/`U`"); because the constant in (1) is about
`10^(−186)` the implicit thresholds are astronomically large, and the note gives none
explicitly. That is not an error, since the statements are asymptotic, but no explicit `Q`
is available.

**2.1 (line 117) `2 < (1−z)m ≤ 3`, `δ ≍ 1/m`.** From `y_0 = m = ⌊z m⌋ + 3` (`λ_0 = z`,
`P_0 = 1`). Re-derived. **Checked.**

**2.2 (line 118) `m ≪ Q^σ` from (1) with `j = 2q`, `l = 3q + n`.** `δ ln 2 = (n+3q) ln 2 − 2q ln 3`
since `g = 2 log_2 3 − 3`. `j = 2q ≥ 2`. In range. **Checked** (given 2.1).

**2.3 (lines 119–146) Slopes, modulus (2) `M_k ≍ 2^(κk)`, intercept estimate (3), choice of
`k`.** These depend on the forward/inverse transition structure of `Drop-phase-lock.md`
§4 and on `8z/9 < P_{2k} ≤ 1`. I checked only the arithmetic of `κ` (34.4601) and `a` (2.8496)
and that `log_2 M_k = 13k + (2Q_{2k} − 10k) log_2 3 = κk + O(1)` with
`κ = 13 + (4/g − 10) log_2 3`, since `Q_{2k} = 2k/g + O(1)`. **Not checked** (2-adic/3-adic structure;
depends on `Drop-phase-lock.md`, unaudited).

**3.1 (lines 150–157) Counts `Q_i` fixed in a band; `O(U^(1/κ))` minima per band.** Uses (1)
in the form `i − g⌊i/g⌋ ≫ i^(−σ)`: with `f = ⌊i/g⌋ ≥ 5` for `i ≥ 1`,
`(i − gf) ln 2 = (i + 3f) ln 2 − 2f ln 3`, `j = 2f`. In range. `Q_i = ⌊i/g⌋` iff
`δ ≤ i − g⌊i/g⌋`, which holds for `i = O(log U)` and large `U` since `δ = O(1/U)`. The count
`2^k` prefixes × `O(1)` integers per residue class uses (2) (Not checked). Use of (1):
**Checked**; the count itself: **Conditional** on (2)/`Drop-phase-lock.md`.

**3.2 (lines 159–161) `x = 10.67`, `x/κ < 0.31`.** `x/κ = 0.309634` (margin `3.7·10^(−4)`); the
checker uses rational bounds `1.58496 < log_2 3 < 1.58497` and lower bounds for `κ`, which is
the right direction. **Checked** (arithmetic).

**3.3 (lines 163–182) Collinearity for `U > Q^x`; `h ≪ (Q^σ/U)^(1/(1+σ))`; total exponent
`< 0.31`; fixed-count exponent `< 0.30`.** Determinant `nq' − n'q = δq' − δ'q = O(Q/U) < 1`
(needs `x > 1`; here `x = 10.67`). The bound `n_0 − q_0 g ≫ q_0^(−σ)` is (1) with
`j = 2q_0 ≥ 2`, in range; `q_0 ≤ Q/h`. Exponents: `(σ−x)/(1+σ) + x/(κ+a) = 0.309416 < 0.31`;
`σ/(κ+a) = 0.293489 < 0.30`; `1+σ = 11.95 < κ+a = 37.31`. The per-pair count
`O(U^(1/(κ+a)))` uses (2) and (3) (Not checked). Use of (1) and arithmetic: **Checked**;
results: **Conditional** on (2), (3) and `Drop-phase-lock.md`.

**4.1 (lines 186–199) Recovering the count pair; `J ≥ 4 log_2 Q`, `4a > σ`.** Uses (1) on the
difference of two count pairs, `j = 2|q − q'| ∈ [2, 2Q]`, in range (sign of the form is
irrelevant). `4a = 11.3985 > 10.95`. The determinism by induction rests on the valuation
tests (Not checked). Use of (1): **Checked**; conclusion: **Conditional** on
`Drop-phase-lock.md`.

**5.1 (lines 207–213) Paired periods `O(Q^0.24)`.** `8.1/κ = 0.235055`,
`(σ − 8.1)/(1+σ) = 0.238494`, both `< 0.24`; `8.1 > 1` so the collinearity of §3 applies;
the lower range needs `0.235 log_2 Q ≤ J = 4 log_2 Q`. Uses of (1) as in 3.1/3.3/4.1, in
range. **Conditional** (on (2), §4 determinism, `Drop-phase-lock.md`); arithmetic Checked.

**5.2 (lines 215–279) All orders, `O(Q^0.66)`.** Arithmetic checked: per-layer contribution
`3 + 3b + log_2 3` is the minimum (the other orders exceed it by `0.585 + 0.170(b−p)`);
`2b + 2 ≤ 10` orders per layer from the formula for `W_b`; `κ_0 = 16.2398`;
`3.2 log_2 10/κ_0 = 0.654575 < 0.66` (margin `5.4·10^(−3)`; the checker bounds
`log_2 10 < 3.322`); `(σ − 3.2)/(1+σ) = 0.648536 < 0.66`; `10 log_2(9/4) = 11.699 > σ`.
(1) is used for count fixing and collinearity, in range. The order decoder (lines 227–245) and
the phase table are from `Drop-phase-lock.md`: Not checked (the repository checker tests the
local decoder on 2,592 examples, which is evidence, not proof). **Conditional.**

**6.1 (lines 281–335) Variable stopping depth, `O(Q^0.64)` (elementary row).** Recomputed:
`W_3 = 1.179969 < 1.181`, `W_4 = 0.975514 < 0.976`; `6 − 1/g = 0.115051 < 0.116`; the number of
threes `6k − Q_k` follows from `Σ b_i = Q_k − 2k`; `W_3^θ W_4^(1−θ) = 0.99711 < 1` at the true
`θ`, and the checker's `1.181^116 · 0.976^884 < 1` is the correct sufficient condition
(`W_3 > 1 > W_4`, `θ < 0.116`). Exponents `3.31·77/400 = 0.637175` and
`(10.95 − 3.31)/11.95 = 0.639331`, both `< 0.64` (thinnest margin of the note: `6.7·10^(−4)`).
Stopping depth `≤ 0.204 log_2 Q + O(1)`, inside `10 log_2 Q`. The weight/stopping argument is
correct as a counting argument given that each stopped prefix admits at most one minimum
(two-prime congruence, Not checked). Here (1) is used with `σ = 10.95` exactly as proved.
**Conditional** (on `Drop-phase-lock.md` and the unchecked modulus claims).

**6.2 (lines 337–349) Second row via Bondareva–Luchin–Salikhov, `σ = 4.12`: `O(Q^0.105)`,
`O(Q^0.4)`.** External theorem not checked by me (cannot consult it; the note says the
checker does not verify it either). Translation "exponent 4.116201 ⇒ (1) with `σ = 4.12`
after absorbing finitely many exceptions" is valid provided the theorem gives
`|l ln 2 − j ln 3| ≥ H^(−4.116201)` for heights `H ≥ H_0` (I could not confirm its exact form;
the constant then becomes ineffective only if `H_0` is). Arithmetic: `2.074d = 0.399245`,
`2.046/5.12 = 0.399609`, `3.59/κ = 0.104179`, `0.53/5.12 = 0.103516` — all as claimed; the
requirements `4a > 4.12`, `10 log_2(9/4) > 4.12`, `2.074 > 1` hold. **Conditional** on the
external theorem and on `Drop-phase-lock.md`.

**I.1 (lines 12–33, introduction).** The bullets are the results 3.3 (`O(Q^0.31)` minima,
`O(Q^0.30)` at fixed counts), 4.1 (one count pair per integer, `J = ⌈4 log_2 Q⌉`), 5.1
(`O(Q^0.24)`), 5.2 (`O(Q^0.66)`), 6.1 (`O(Q^0.64)`), 6.2 (`0.105`, `0.4`). Each is consistent
with the body, and each is **Conditional** as stated above. The application to whole integer
cycles (lines 28–33) and "a complete reset interval every four or five pairs" depend on
`Drop-phase-lock.md`: **Not checked**. The note correctly says these are upper bounds on
survivors and do not exclude a cycle.

**Verdict on question 2.** Yes: every use of (1) in §§2–6 is with `j ≥ 1` (namely `2q`,
`2⌊i/g⌋`, `2q_0`, `2|q−q'|`) and integer `l`, inside the proved range, and with `σ = 10.95`
equal to the proved exponent (`σ' = 10.9472` is even slightly better). No use needs an
explicit constant.

## Note 2: `research/Cycle-product-band.md`

Scope: §3 (lines 137–176) and §4 (lines 178–217) in full depth; §§1–2 and 5 read only for
the statements they supply. **The automaton counting** (`A(U,k)`, the functions `anchored`,
`number`, `large`, `multiplicity_bound`, `localized`, the 489 "small" checks and the bounds
`2A_* < 2^B` / `4·8230A_*² < 3^(k−1)` as numbers) **is outside my scope and was not checked**,
except that I ran the checker and confirmed its outputs match the note.

Notation: `x_i` odd states of a positive integer cycle, `2^(e_i) x_{i+1} = 3x_i + 1`, `s` the
number of odd states (least odd period), `m` the minimum, `n = Σ(e_i − 1)`,
`ρ = log_2(3/2) = 0.5849625007…`.

**B.0 (lines 49–51, §1, statement only) `m ≥ 2^35` in the table's ranges; `e_i ≤ 3`.** The `s`
distinct odd integers lie in `[m, 4m]`, so `s ≤ 1.5m + 1`, giving `m > 2^35` for `s ≥ 2^36`;
`2^(e_i) x_{i+1} = 3x_i + 1 ≤ 3M + 1 < 16m ≤ 16x_{i+1}` gives `e_i ≤ 3`. **Checked** (used
below only as context).

### §3 Arithmetic control of the minimum (question 3)

**B.1 (lines 139–143) `0 < n − sρ = Σ log_2(1 + 1/(3x_i)) < s/(2m)`.** Multiplying the `s`
relations: `2^(Σe_i) = Π(3 + 1/x_i)`, so `Σe_i = s log_2 3 + Σ log_2(1 + 1/(3x_i))`; subtract
`s`. Each term is `< 1/(3x_i ln 2) ≤ (2/(3 ln 2))·1/(2m)` and `2/(3 ln 2) = 0.962 < 1`.
Valid for every positive integer cycle (no band hypothesis, no primitivity needed: the
identity holds for any closed traversal). **Checked.**

**B.2 (lines 145–150) Certified bracketing of `ρ` in the checker.** I read `log_bounds`: with
`N = 2^bits`, term `i` is `⌊N/((2i+1)x^(2i+1))⌋` (the nested floors `⌊⌊N/x^(2i)⌋/((2i+1)x)⌋`
equal this exactly), summed until the first zero term; each retained term loses `< 1` and the
tail is `< 1/(1 − x^(−2)) ≤ 9/8 < 2`, so `[lower, lower + i + 2]` strictly brackets
`2^(bits−1) ln((x+1)/(x−1))`. The bracket for `ρ` is `a/d < ρ < b/c` (lower `ln(3/2)` over upper
`ln 2`, and conversely). Precision: `bits = 2·16384 + 64 = 32832`. The CF loop accepts a
partial quotient only if both endpoints give the same floor, and asserts both remainders
positive; the swap `x,y,z,w = w, z−uw, y, x−uy` correctly maps `[lo, hi]` to
`[1/(hi−u), 1/(lo−u)]`. **Checked.**

**B.3 (lines 152–155) CF through the first denominator above `2^16384`: 9,598 terms including
`a_0 = 0`; maximum partial quotient 8,228; endpoints agree.** Reproduced independently
(`cf_rho.py`) with **different series** (`ln 2 = Σ 1/(k 2^k)`, `ln(3/2) = Σ 1/(k 3^k)`), exact
integer floors at scale `2^33600`, error `< K + 2` units (one per retained term, tail `< 2`),
and the same simultaneous-endpoint expansion. Result: 9,598 partial quotients `a_0,…,a_9597`
(`a_0 = 0` counted, same convention as the checker, whose counter starts with `a_0`),
`q_9596 < 2^16384 < q_9597` (16,384 and 16,385 bits), maximum `a_4312 = 8228` (next largest
4878, 3308, 3095), start `[0; 1, 1, 2, 2, 3, 1, 5, 2, 23, 2, 2, 1, 1, 55, …]`. The repository
checker gives the same (`CF prefix length 9598 largest partial quotient 8228`). **Checked.**

**B.4 (lines 156–161) `|n − sρ| > 1/(8230s)` for `1 ≤ s ≤ 2^16384`, all integers `n`.** Let
`q = q_k ≤ s < q' = q_{k+1}` (exists for `s ≤ 2^16384` by B.3; the repetition `q_0 = q_1 = 1`
is harmless). Write `(s, n) = α(q, p) + β(q', p')` with integers (determinant `±1`). If
`β = 0` it is a multiple; if `β ≥ 1` then `αq = s − βq' < 0`; if `β ≤ −1` then `αq ≥ s + q' > 0`;
and `α = 0` would force `s = βq' ≥ q'`. The errors `qρ − p`, `q'ρ − p'` have opposite signs, so
`|sρ − n| = |α||qρ − p| + |β||q'ρ − p'| ≥ |qρ − p|`. Standard: `|q_kρ − p_k| =
1/(α_{k+1}q_k + q_{k−1}) > 1/(q_k + q_{k+1})` (equivalently `> 1/((a_{k+1}+2)q_k)`), and
`q_{k+1} = a_{k+1}q_k + q_{k−1} ≤ 8229 q_k`. Hence `|sρ − n| > 1/(8230q) ≥ 1/(8230s)`. Every
`a_{k+1}` needed (`k+1 ≤ 9597`) is among the certified terms. Independent sanity check: for
`s ≤ 10^6` the minimum of `s·|n − sρ|` is `1.773·10^(−2)` (at `s = 190537`), far above
`1/8230 = 1.215·10^(−4)` (`sb_twelve.py`). **Checked.**

**B.5 (line 162) `2m < 8230 s²`, i.e. `m < 4115 s²`.** From B.1 and B.4:
`1/(8230s) < n − sρ < s/(2m)`. Cycle identity used: B.1 (product of the `3x+1` relations over
the whole cycle). Applies to **every positive integer cycle with `s ≤ 2^16384`** (not only
narrow-band or primitive ones; `s` is the number of odd states in the cycle). **Checked.**

**B.6 (lines 164–176) `k ≤ 21000`, `s² > 3^(k−1)/8230`, the two word tests, reduction to
`k ≤ 1024`, "at most half the windows avoid".** `3^(k−1) < 2m < 8230 s² ≤ 8230·2^32768 < 3^21000`
(`log_2 3^21000 = 33284.6 > 32781.0`) gives `k ≤ 21000` and `s² > 3^(k−1)/8230`. If
`2A_* < 2^B ≤ s` or `4·8230A_*² < 3^(k−1) < 8230s²` then `s > 2A_*`; with at most one window per
word (§1, `3^k ≥ 2m`) at most `A_* < s/2` windows avoid. The step `k → k + 512` uses the block
submultiplicativity `A_*(k+512) ≤ A_*(k)·A(W,512)` (from §2, not checked) and
`A(W,512)² < 3^512`. Logic: **Checked**; the numerical values of `A_*`: **Not checked** (out of
scope; the checker's `large` passes).

### §4 Covering the smaller periods (question 4)

**B.7 (lines 180–184) Twelve phases on a translated grid of spacing `1/12`, forward errors
`< 1/48`, cyclic order unchanged.** `7/12 < ρ < 337/576` (certified with my bounds), so
`ρ = 7/12 + η`, `0 < η < 1/576`; `7j mod 12` permutes `0..11`. Accumulated error after `j ≤ 11`
steps: `jη + Σ log_2(1 + 1/(3x_i)) < 11(1/576 + 1/(2m))`. **Omission:** this is `< 1/48` only for
`m ≥ 3169` (exact threshold, `sb_twelve.py`). In the band ranges `m > 2^35` (B.0), but the
covering of `s < 2^36` (B.10) cannot use B.0. **Repair:** if `m ≤ 3168` then `m < 2^71` holds
trivially, so the conclusion of B.10 is unaffected; the general inequality B.9 should be
stated for `m ≥ 3169`. Errors `< 1/48 < 1/24` preserve cyclic order. **Checked with repair.**

**B.8 (lines 185–192) Sorted phases `≥ j/12 − 1/48`; mean of `m/x` over twelve positions
`≤ 2^(1/48)/12 · Σ 2^(−j/12) < (64/(63·12)) Σ (17/18)^j < 0.76`.** With phases measured as
`{log_2(x/m)}`: `m/x ≤ 2^(−{log_2(x/m)})` since `x ≥ m`. The `j`th sorted phase differs from the
first by `j/12` plus a difference of two errors in `[0, 1/48)`, hence `≥ j/12 − 1/48`.
Constants (exact rational checks): `2^(1/48) < 64/63` (`64^48 > 2·63^48`),
`2^(−1/12) < 17/18` (`2·17^12 > 18^12`), `(64/63)(1/12)Σ_{j<12}(17/18)^j = 0.756364 < 0.76`. True
constant `2^(1/48)/(24(1 − 2^(−1/12))) = 0.753180`. Margin of the rational bound: `0.0036`. Uses
only `x_i ≥ m`; **no band hypothesis**. **Checked** (for `m ≥ 3169`).

**B.9 (lines 194–195) `m < 3/[8(n/s − ρ)]`.** Each `x_i` lies in exactly 12 cyclic windows, so
`(1/s)Σ m/x_i < 0.76`; `n − sρ < Σ 1/(3x_i ln 2) < 0.76 s/(3·0.69·m)`, and
`0.76/2.07 = 0.36715 < 3/8` (exact; `ln 2 > 0.69` certified). Holds for **every positive
integer cycle with `m ≥ 3169`**. **Checked with repair** (the `m` threshold of B.7).

**B.10 (lines 197–211) Stern–Brocot covering; `s < 2^36 ⇒ m < 2^71`; equivalently `s ≥ 2^36`
automatic when `m ≥ 2^71` (line 18).** Determinant one: every rational strictly between
neighbours `p/q < ρ < a/b` has denominator `≥ q + b`. Since `n/s > ρ` (B.1), for
`b ≤ s < q + b` we get `n/s ≥ a/b` (equality allowed at `s = b`), hence
`m < 3b/(8(a − ρb)) < 3b/(8(a − ρ_+ b)) < m_0` (needs `a/b > ρ_+`, asserted). Covering:
each interval is yielded with the **final** lower neighbour `q` for that upper endpoint, and
the next upper endpoint has denominator `q + b`, so the intervals `[b, q+b)` are contiguous,
start at `b = 1`, are half-open (each `s` in exactly one), and the last one ends beyond
`2^130`. I re-implemented the walk with my own bracket for `ρ` (1200-bit, different series):
205 intervals, contiguous from 1 to beyond `2^130`; 163 of them have end `> 2^36` (so
`163 × 3 = 489` type checks, matching the note); the maximum `m_0` over intervals with
`b < 2^36` is `2^67.197` (at `a/b = 3853041921/6586818670`, interval end `72057431991`), below
`2^71` with a margin of 3.8 bits. The checker asserts the same (`cap < 2^71` for `b < 2^36`).
Conclusion: **for every positive integer cycle** (no band hypothesis `M ≤ 4m` is used),
`s < 2^36` implies `m < 2^71` (indeed `m < 2^67.2`), with the trivial case `m ≤ 3168` handled
as in B.7. For comparison, B.5 alone would only give `m < 4115·2^72 ≈ 2^84`. **Checked with
repair** (only the `m ≥ 3169` remark).

**B.11 (lines 213–217) 489 small checks, all `≤ 0.97 max(b, 2^36)`, largest fraction
`33312730155/34382011328`.** The count 489 is confirmed (B.10). The counts themselves come from
the automaton (§2) and the multiplicity estimate (§1, lines 96–104): **Not checked** (out of
scope). The checker reproduces the stated fraction.

**B.12 (lines 10–45, theorem table and corollaries; §5).** Depend on §§1–2 and 5 (automaton
counts, localization). **Not checked** (out of scope). Within my scope, the inputs that §§3–4
feed into them (`m < 4115s²`, `k ≤ 21000`, `s < 2^36 ⇒ m < 2^71`, the `m_0` caps) are verified.

## Dependencies and consumers

**Drop-reset-height.md uses:** `Drop-elementary-period.md` §3 (`lcm(1..d) < 3.025^d`, used for
all `d = 52k+1`; not audited here, assigned to another auditor); `Drop-phase-lock.md` (tests,
valuation formulas, phase table; unaudited); `Drop-free-excursions.md` §1 (comparison of
exponents only); `Drop-spine-crt.md` (header link only); Bondareva–Luchin–Salikhov,
Theorem 1 (external, §6 second row only).

**Notes that mention `Drop-reset-height`** (text search of `research/*.md`, excluding
`INVENTORY.md` and audit files): `Decode-density`, `Decode-excursions`, `Decode-ternary`,
`Denominator-phase`, `Denominator-switch`, `Drop-factor-bound`, `Drop-first-appearances`,
`Drop-index-returns`, `Drop-index-square`, `Drop-prime-boxes`, `Drop-prime-candidates`,
`Drop-reset-root`, `Drop-stride-chains`, `Gaps-combinatorial`, `Gaps-many`, `Gaps-obstruction`,
`Gaps-signed`, `Overnight-2026-12-16`, `Rank-cyclotomic-converse`, `STATUS`,
`Verification-2026-12-16`. Most use (1) as "the logarithmic bound". The triage records that
some consumers extract the explicit form `‖u log_2 3‖ > 2^(−625) u^(−11)`; I did not audit
that extraction, but it is consistent with the constant I obtain by following §1
(`|Λ| ≥ 5.0·10^(−186) j^(−10.9472)`, i.e. `‖j log_2 3‖ ≥ 2^(−615.02) j^(−10.95)` for `j ≥ 1`
in the main case `j < l < 2j`; the other cases are trivial).

**Cycle-product-band.md uses:** nothing for §§3–4 (the series and the continued fraction are
certified inside the checker); header link to `Product-exceptions.md`.

**Notes that mention `Cycle-product-band`** (same search): `Cycle-arc-extension`,
`Cycle-depth-growth`, `Cycle-excursion-cost`, `Cycle-four-band`, `Cycle-height-exclusion`,
`Cycle-height-packing`, `Cycle-phase-pair`, `Cycle-phase-refine`, `Cycle-prime-closure`,
`Cycle-product-transfer`, `Cycle-self-overlap`, `Cycle-target-position`,
`Cycle-unrestricted-primes`, `Drop-cycle-dichotomy`, `Drop-elementary-period`,
`Drop-escape-packing`, `Drop-paired-excursions`, `Drop-single-rigidity`, `STATUS`. Most import
`m < 4115 s²` (`s ≤ 2^16384`) or `m ≥ 2^71 ⇒ s ≥ 2^36`; both are verified here for every
positive integer cycle (the second with the trivial `m ≤ 3168` case added). Combined with
Barina's verification below `2^71` (an external input of those consumers, not of this note)
this gives `s ≥ 2^36` for any nontrivial cycle; this audit does not assess Barina's
computation.

## Comparison with the triage

Triage entries read after writing the above: `notes-uncited-3.md` (Drop-reset-height) and
`notes-uncited-7.md` (Cycle-product-band).

*Drop-reset-height.* Agreement on §1: the triage also found the argument right given the
three numerical inequalities and the lcm bound, re-derived the same log term, signs and
valuations, and recomputed the same thin margins (`10.9472 < 10.95`, `0.3096 < 0.31`,
`0.3094 < 0.31`, `0.2385 < 0.24`, `0.6393 < 0.64`, `0.39961 < 0.4`). The triage's floating-point
interval bound `1.4516·10^(−8)` is consistent with my true maximum `1.44985·10^(−8)`. Additions
here: integrality confirmed by exact computation of the rational part for `k = 1, 3`;
an independent exact certification of the maximum by adaptive bisection; the explicit
constant `≈ 5·10^(−186)`; numerical check of the lcm bound to `10^7`; an explicit statement that
every use of (1) in §§2–6 is within the proved range. No disagreement. The triage classified
the note "Paper proof, not audited"; my classification of §1 is Conditional (lcm bound
only), and of §§2–6 Conditional on `Drop-phase-lock.md`.

*Cycle-product-band.* Agreement: CF count 9598 and maximum 8228 (the triage used decimal
arithmetic; I used independent certified integer series), twelve-phase constant `0.75318`,
reduction of "avoiding windows ≤ s/2" to the two tests, checker passes. Points of
difference: (i) the triage says the note "does not claim anything for general cycles"; that
is right for the main theorem, but the §§3–4 bounds `m < 4115 s²`, `m < 3/(8(n/s − ρ))` and
`s < 2^36 ⇒ m < 2^71` hold for every positive integer cycle, which is how consumers use them;
(ii) the triage did not record the omitted hypothesis `m ≥ 3169` in the twelve-phase step
(harmless repair); (iii) I additionally reproduced the Stern–Brocot covering (205
intervals, contiguity, 163 intervals meeting `[2^36, 2^130]`, `max m_0 = 2^67.2`).

## Scripts and checkers

Auditor scripts (directory `research/audit/scripts/diophantine-3/`):

- `height_sec1.py` — structure of `P` (degree, real positive roots, strict alternation,
  valuations, `k = 1,3,5`); exact integrality and positivity of `L(S − c_{d−e}Λ)` in 14 cases;
  exact `E^219C^20 < 1` and `A|P(−r)|/r^47 < C`; independent adaptive-bisection certificate of
  `A·max|P|/x^47 < E` (509 boxes); mpmath values of the true maxima and exponents. All pass.
- `lcm_check.py` — `lcm(1..d) < 3.025^d` exactly for `d ≤ 4000`, and `ψ(d)/d ≤ 1.038821 <
  ln 3.025` for `d ≤ 10^7` (floating point, margin 0.068). Pass.
- `exponents_sec2_6.py` — all exponent comparisons of Drop-reset-height §§2–6, `W_3, W_4`,
  per-layer modulus contributions, explicit constant of (1). All as claimed.
- `cf_rho.py` — certified CF of `log_2(3/2)` with independent series at `2^(−33600)`:
  9598 terms, max 8228 at index 4312; writes `cf_terms.txt`.
- `sb_twelve.py` — brute force `s|n − sρ| > 1/8230` for `s ≤ 10^6`; twelve-phase constants
  exactly and the threshold `m ≥ 3169`; Stern–Brocot walk with my own `ρ` bracket (205
  intervals, contiguity, 163 meeting `[2^36, 2^130]`, `max m_0 = 2^67.197` for `b < 2^36`). Pass.
- Run logs: `run_drop_reset_height.txt`, `run_cycle_product_band.txt` (same directory).

Repository checkers (run read-only with `python3 -B`, no bytecode written):

- `experiments/drop_reset_height.py` (1.1 s): passes; prints "all 240000 intervals and the
  219/20 height exponent verified", the count, stopping and period exponent lines, "2592 local
  order reconstructions verified". Covers: the three inequalities of §1 (exactly), the
  exponent arithmetic of §§3–6, the `W_b` bounds, and the local order decoder on examples
  (imports `drop_phase_lock.py`). Does not cover: the lcm bound, the integrality/sign
  argument, the modulus and counting arguments, the external theorem.
- `experiments/cycle_product_band.py` (3.9 s): passes; prints "CF prefix length 9598 largest
  partial quotient 8228", the six `large` lines, "small interval/type checks 489 largest count
  fraction 33312730155/34382011328", and three `localized` lines. Covers: certified `ρ`
  bracket and CF, Stern–Brocot `m_0 < 2^71` for `b < 2^36`, the twelve-phase rational
  constants, and the automaton counts. Does not cover: the lattice argument of §3 and the
  averaging argument of §4 (they are text proofs, checked above), nor the hypothesis
  `m ≥ 3169`.

Note: `git status` showed an untracked file `lean/ColoredCarry/CopyBudget.lean` that was not
created by this audit (no Lean was run or edited here).
