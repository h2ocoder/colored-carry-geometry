# Proof audit: `Drop-elementary-period.md` (elementary period bound `m < s^20`)

STATUS: complete

## Summary

**Coverage.** Every line (1–270) of `research/Drop-elementary-period.md` was read and every
displayed statement and numerical assertion is entered below. The repository checker
`experiments/drop_elementary_period.py` (161 lines) was read in full and run (it passes, 0.3 s).
For §5, `research/Drop-rational-cycles.md` was read from line 1 to line 210 (§§1–5, up to the
end of its own small-`n` exclusion); its Appendix (lines 212–328) was not read and is not used
by §5. Six independent scripts were written (list at the end); they use different series,
different bookkeeping and, where useful, interval arithmetic.

**Headline results and verdicts.**

| Result (line) | Verdict |
|---|---|
| Theorem: every positive integer cycle of the shortened map with `s ≥ 2` odd states has minimum `m < s^20` (l. 17–19) | **Proved by the text.** Every step re-derived; every constant recomputed and decided exactly. |
| (1) `0 < Λ = N ln2 − s ln3 < s/(3m)` (l. 41–43) | Checked |
| Separation lemma (2) `Λ > 1/(2·10^{949k/50})`, `k` least odd with `10^k ≥ 2s`, all `N,s ≥ 1` with `2^N > 3^s` (l. 48–55, §2) | Checked |
| `lcm(1..d) < 3.025^d` for all `d ≥ 1` (§3, (5)) | Checked (finite part by the repository sieve, re-verified independently by direct computation to `d = 10^7`) |
| (3) `m < 2^145 s^19.98`, hence `m < s^20` for `s > 2^7250` (l. 57–63) | Checked |
| §4: certified CF of `log_2 3`, 4748 terms, maximal partial quotient 8228, `m < 4115 s^2` for `2 ≤ s ≤ 2^8192` | Checked (reproduced with different series and precision) |
| §5: the integer avoidance family of `Drop-rational-cycles.md` has no integer member | Checked, conditional only on lines 64–107 and 160–172 of `Drop-rational-cycles.md`, which I re-derived as far as §5 uses them (the fixed-point formula and the divisibility `Δ | 5(9^p − 8^p)`). |

**Status counts** (43 entries): Checked 41, Checked with repair 0, Conditional 2 (the two
intro comparisons with other notes, l. 26–34, which are not used in the proof and were not
audited), Gap 0, False 0, Not checked 0.

**Gaps / False / repairs.** None. Minor presentation remarks (not errors): (i) l. 225–228 omit
the one-line reason that the first basis coefficient is non-zero (if it were zero, `s` would be
a non-zero multiple of `q'`, impossible for `0 < s < q'`); (ii) the checker line
`assert 1 - F(3, 4) > F(1, 2 * 10**18)` is a vacuous stand-in for the case `N > 2s` (the case is
trivially true, see entry 2.1); (iii) the checker's `a + b > 3/2` assertion is not used by the
text. None of these affects validity.

**Thinnest margins** (all decided with exact rationals in the checker and re-decided by me with
exact rationals or outward-rounded interval arithmetic; rounding cannot change any verdict):

| Inequality | Exact situation | Relative margin |
|---|---|---|
| `max_{[2,4]} g < 4.023·10^{-9}` (l. 118) | true maximum `4.0228968…·10^{-9}` at `x = 3.7468384…`; the checker's cruder exact bound on the bracket is `4.0229722·10^{-9}` | 2.6·10^{-5} (0.0026 %) for the true max; 6.9·10^{-6} for the checker's bound |
| `A·4.023·10^{-9} < 1/10`, `A = 128·3.025^{11}` (l. 139) | `0.09993996…` | 6.0·10^{-4} (0.06 %) |
| `(AC)^{50} < 10^{949}` (l. 139) | `50 log10(AC) = 948.98506…` | 0.0149 in `log10` of `10^{949}` (factor 1.035); per unit of `k`: `AC = 10^{18.97970}` vs `10^{18.98}`, factor `1.00069` (0.07 %) |
| `ln 3.025 > 1.1068` (l. 198) | `ln 3.025 = 1.1069110915…` | 1.0·10^{-4} (0.01 %) |
| `(6/5)(0.9213) + 6·14²/10^6 = 1.106736 < 1.1068` (l. 197) | exact rationals | 5.8·10^{-5} (0.006 %) |
| `c < 0.9213` (l. 189) | `c = 0.9212920229…` | 8.7·10^{-6} relative |
| `(2/3)·200^{18.98} < 2^{145}` (l. 59–60) | `log2 = 144.4954` | 0.50 in `log2` (comfortable) |

The first reader's "0.06 %" is the `A·4.023·10^{-9}` test, "0.003 %" is the bound
`g < 4.023·10^{-9}`, and "0.02 %" is the §3 chain measured with the true `c`:
`(6/5)c + 6·14²/10^6 = 1.106726` against `ln 3.025 = 1.106911`, relative margin
`1.67·10^{-4}` (0.017 %); in the note's written chain the intermediate rational `1.1068` splits
this into the two margins 0.006 % and 0.010 % listed above. All are decided exactly and hold.

**What the conclusion depends on.** Only on: elementary calculus (signs of a rational function's
logarithmic derivative, Stirling-type bounds for `ln n!` from integral comparison), Chebyshev's
classical weight `f(t) = ⌊t⌋ − ⌊t/2⌋ − ⌊t/3⌋ − ⌊t/5⌋ + ⌊t/30⌋`, the integral
construction of §2, two finite exact computations (a sieve to `10^6` and a certified continued
fraction through `2^8192`), and standard continued-fraction facts proved in the text. No
external Diophantine theorem (Baker, Matveev, Rhin, Laurent) is used, and no Collatz
verification is used. The §4 range `s ≤ 2^8192` overlaps the §§1–3 range `s > 2^7250`, so every
`s ≥ 2` is covered.

**Literature caution (from memory, not checked).** The result is not stronger than what I
recall to be published: Rhin's 1987 integral method gives lower bounds for
`|x_0 + x_1 ln 2 + x_2 ln 3|` with exponent about 7.6, and the irrationality measure of
`log 3/log 2` is known to be at most about 5.12 (Wu–Wang). The lemma here amounts to an
exponent about 19 for the homogeneous form, i.e. weaker, obtained by a simpler version of the
same integral method. So there is no reason for extra suspicion on these grounds. The novelty is
only that the argument is self-contained and fully explicit.

**Not checked.** The integrality claim for general `k` was proved by hand (entry 2.5) and
checked by machine only for `k = 1, 3, 5, 7`; the asymptotic tail of §3 is a hand proof (no
machine check is needed beyond the constants, which I decided exactly). The appendix of
`Drop-rational-cycles.md` and the notes `Cycle-product-band.md` and `Cycle-odd-range.md` (only
named in the introduction, not used) were not audited.

## Section-by-section claim entries for `research/Drop-elementary-period.md`

### Introduction (l. 1–34)

**0.1 (l. 13–15) Conventions.** One shortened step per halving; an odd step `x ↦ (3x+1)/2`
combines the multiplication with its first halving; `s` odd inputs in a least period of `N`
steps; `m` the minimum. *Kind:* definition. *Check:* with `e_i ≥ 1` the number of halvings after
the `i`-th odd input, the period has `Σ e_i = N` shortened steps. The minimum of a cycle is odd
(an even state has a smaller successor), so `m` is the least odd state and all `x_i ≥ m`.
**Checked.**

**0.2 (l. 17–24) Theorem `m < s^20` for `s ≥ 2`.** *Kind:* theorem, proved in §§1–4.
*Check:* see entries 1.1–4.4 and the coverage entry 4.5. The case `s = 1` (the cycle 1 → 2 → 1)
is excluded by hypothesis, correctly. The description "elementary inequalities and finite
integer checks", "no period cutoff, no Collatz verification" is accurate: the only finite
computations are the sieve to `10^6` (§3) and the continued fraction (§4). **Checked.**

**0.3 (l. 26–30) Comparison: `Cycle-product-band.md` §3 gives `m < 4115 s^2` through
`s = 2^{16384}`.** *Kind:* quotation of another note; not used in the proof. *Check:* not
audited. As a side remark, my certified continued fraction (script `s4_cf.py` at 36000 bits)
shows that the largest partial quotient up to the first convergent denominator above
`2^{16384}` (9598 terms) is still 8228, which is consistent with that claim. **Conditional**
(on the unaudited note; irrelevant to the theorem).

**0.4 (l. 30–32) Comparison: `Cycle-odd-range.md` §3 obtains `m ≪ s^{5.116201}` from an external
theorem.** *Kind:* quotation; not used. **Conditional** (not audited; not used).

**0.5 (l. 32–34) Independence statement.** Checked against the proof: neither the external
estimate nor the earlier calculation is an input (§4 repeats the continued-fraction argument
with its own certificate). **Checked.**

### §1 (l. 36–63)

**1.1 (l. 38–43) Identity and bound (1).** *Kind:* proved. *Check:* multiplying
`2^{e_i} x_{i+1} = 3x_i + 1` over the period gives `2^N = Π (3 + 1/x_i)`, hence
`N ln 2 − s ln 3 = Σ ln(1 + 1/(3x_i))`, which is `> 0`, and `< Σ 1/(3x_i) ≤ s/(3m)` by
`ln(1+u) < u` and `x_i ≥ m`. Valid for every positive integer cycle, any `s ≥ 1`.
**Checked.**

**1.2 (l. 48–55) Separation lemma (2).** *Kind:* proved in §2 (entries 2.1–2.12). Statement
quantifies over all positive integers `s, N` with `2^N > 3^s`; the proof covers exactly this
range (case `N > 2s` and case `s < N ≤ 2s`; `N ≤ s` is impossible since `N > s log_2 3`).
The consequence `2^N − 3^s = 3^s(e^Λ − 1) > 3^s Λ` is correct. **Checked.**

**1.3 (l. 57) `10^k < 200 s`.** *Check:* if `k ≥ 3`, minimality gives `10^{k−2} < 2s`; if
`k = 1`, `10 < 200 s` for `s ≥ 1`. **Checked.**

**1.4 (l. 58–60) (3): `m < (2s/3)(200s)^{18.98} < 2^{145} s^{19.98}`.** *Check:* from (1),
`m < s/(3Λ) < (2s/3)·10^{18.98 k} < (2s/3)(200 s)^{18.98}`. Then
`log2((2/3)·200^{18.98}) = 144.4954 < 145` (interval arithmetic, `s2_margins.py`); the checker
verifies the stronger exact `(2/3)·200^{19} < 2^{145}`. **Checked.**

**1.5 (l. 62–63) `2^{145} s^{19.98} < s^{20}` for `s > 2^{8192}`.** *Check:* equivalent to
`s^{0.02} > 2^{145}`, i.e. `s > 2^{7250}`; `7250 < 8192`. In fact (3) already gives `m < s^{20}`
for all `s > 2^{7250}`. **Checked.**

**Answer to question 1.** The passage from (2) to the bound on `m` is correct, with the right
constants, and applies to every positive integer cycle with any `s ≥ 1` (for small `s` it simply
gives a weaker bound, which is why §4 is needed). Nothing about the cycle besides (1) is used.

### §2 (l. 65–144)

**2.0 (l. 67–71) Identity `(N−2s) ln(3/2) + (N−s) ln(4/3) = Λ`.** *Check:* the coefficient of
`ln 3` is `(N−2s) − (N−s) = −s`, of `ln 2` is `−(N−2s) + 2(N−s) = N`. **Checked.**

**2.1 (l. 75) Case `N > 2s`.** `Λ ≥ (2s+1) ln 2 − s ln 3 = s ln(4/3) + ln 2 > s/4`, since
`ln(4/3) = 0.2877 > 1/4`; this exceeds the right side of (2) trivially. Otherwise
`s < N ≤ 2s` because `2^N > 3^s > 2^s`. **Checked.**

**2.2 (l. 77–85) Definitions.** `d = 11k`, `P = (x−2)^{7k}(x−3)^{11k}(x−4)^{4k}` of degree
`22k = 2d`, `I_a = ∫_a^{a+1} P(x) x^{−d−1} dx` (`a = 2, 3`), `L = 2^{7k} lcm(1..d)`.
Consistent. **Checked.**

**2.3 (l. 86) `I_2 < 0 < I_3`.** On `(2,3)`: `(x−3)^{11k}` has odd exponent (since `k` odd) and
negative base; the other factors are positive. On `(3,4)` all factors are positive. Confirmed
numerically for `k = 1,3,5,7` (`s1_integrals.py`). **Checked.**

**2.4 (l. 86–87) Alternating coefficients, `c_d < 0`.** `P` is a product of `(x − r)` with
`r > 0`, so `sign(c_j) = (−1)^{2d−j} = (−1)^j`; `d = 11k` is odd. Verified exactly for
`k = 1,3,5,7` (all `c_j` non-zero with sign `(−1)^j`). **Checked.**

**2.5 (l. 89–102) Termwise integration and integrality after multiplication by `L`.**
*Check:* `∫ x^{j−d−1} = x^{j−d}/(j−d)` for `j ≠ d`, `ln x` for `j = d`, giving the stated
formula. For `j ≠ d`, `1 ≤ |j−d| ≤ d`, so `lcm(1..d)/(j−d)` is an integer. For `j > d` the
endpoint powers are integers. For `j < d` one needs `a^{d−j} | 2^{7k} c_j` for
`a ∈ {2, 3, 4}`. Expanding, `c_j` is a sum of terms
`C(7k,i_1)C(11k,i_2)C(4k,i_3)(−2)^{7k−i_1}(−3)^{11k−i_2}(−4)^{4k−i_3}` with
`i_1+i_2+i_3 = j`. The power of 2 in each term, after the factor `2^{7k}`, is at least
`7k + (7k−i_1) + 2(4k−i_3) = 22k − i_1 − 2i_3 ≥ 22k − 2j = 2(d−j)`; the power of 3 is at least
`11k − i_2 ≥ 11k − j = d − j`. So `2^{2(d−j)}` and `3^{d−j}` divide `2^{7k} c_j`, covering the
endpoints 2, 3 and 4. This is exactly the note's "15k factors of two, at most 2j removed"
argument, which is correct. So `L(I_a − c_d ln((a+1)/a)) ∈ ℤ` with `lcm(1..d)`, `d = 11k`.
Machine check: all valuations verified for `k = 1,3,5,7`; the 2-adic slack is 0 for some `j`,
so the factor `2^{7k}` is exactly what is needed (not more). Each rational part times `L`
verified to be an integer exactly, and the closed form agreed with numerical quadrature to
>100 digits. The checker covers `k = 1, 3` only; the general case rests on the hand argument,
which is complete. **Checked.**

**2.6 (l. 104–108) (4): `L(S − c_d Λ) ∈ ℤ_{>0}`.** *Check:* by 2.0 and 2.5,
`L·S − L c_d Λ = (N−2s)·[integer] + (N−s)·[integer]`. Positivity: `N − 2s ≤ 0` and `I_2 < 0`
give `(N−2s) I_2 ≥ 0`; `N − s > 0` and `I_3 > 0`; so `S > 0`; and `−c_d Λ > 0`. Hence the
integer is at least 1. This holds for **every** odd `k` and every admissible `(N, s)`, not
generically: non-vanishing comes from signs, not from a numerical evaluation. Numerical
confirmation for `k = 1` at `(N,s) = (2,1), (8,5), (16,10), (65,41)`; at `(19,12)`, where
`Λ < 0`, the integer is negative, as expected, which shows the hypothesis `2^N > 3^s` is used.
**Checked.**

**2.7 (l. 114–116) `L < A^k`, `A = 128·3.025^{11}`.** From (5) with `y = d = 11k ≥ 11`.
**Checked** (given §3).

**2.8 (l. 117–130) `g < 4.023·10^{-9}` on `[2,4]`, `|I_a| < (4.023·10^{-9})^k`.** *Check:*
`x g'/g = 7x/(x−2) + 11x/(x−3) + 4x/(x−4) − 11 = 11 + 14/(x−2) + 33/(x−3) + 16/(x−4)`, a sum of
decreasing functions on each of `(2,3)`, `(3,4)`, tending to `+∞` at the left end and `−∞` at
the right end; so `g` has a unique interior maximum on each interval, at the zero. The checker
verifies the sign change exactly on `[2.304911, 2.304912]` and `[3.746838, 3.746839]` and
bounds `g` there by `(hi−2)^7 · max|x−3|^{11} · (4−lo)^4 / lo^{11}` (monotone factors, so this
is a valid upper bound). I recomputed: critical points `2.30491131…` and `3.74683842…`, with
`g = 3.7951634…·10^{-9}` and `4.0228968…·10^{-9}`; interval enclosures on the brackets are
`[3.79508, 3.79525]·10^{-9}` and `[4.022821, 4.022972]·10^{-9}`, both below `4.023·10^{-9}`
(relative margin 7·10^{-6} on the bracket bound, 2.6·10^{-5} for the true maximum). The
integrand satisfies `|P(x)|/x^{d+1} = g(x)^k/x`, so
`|I_a| ≤ max g^k · ln((a+1)/a) < (4.023·10^{-9})^k`. **Checked.**

**2.9 (l. 131–135) `|c_d| ≤ C^k`, `C = 5^7 6^{11} 7^4/3^{11}`.** `P(−3) = (5^7 6^{11} 7^4)^k`
(the sign `(−1)^{22k} = 1`), and every term `c_j(−3)^j = |c_j| 3^j ≥ 0` by 2.4. So
`|c_d| 3^d ≤ P(−3)`. Verified exactly for `k = 1,3,5,7` (ratios `|c_d|/C^k` = 0.167, 0.094,
0.071, 0.058). **Checked.**

**2.10 (l. 137–139) `A(4.023·10^{-9}) < 1/10` and `(AC)^{50} < 10^{949}`.** Decided with exact
rationals (checker, and my `s2_margins.py`): `A·4.023·10^{-9} = 0.0999399…`;
`50 log10(AC) = 948.98506…`. Margins in the summary. **Checked.**

**2.11 (l. 141–143) `0 < LS < s/10^k ≤ 1/2` and `L|c_d| < 10^{949k/50}`.** The coefficients
have absolute values `2s − N` and `N − s`, summing to `s`; so
`S < s (4.023·10^{-9})^k`, `LS < s (A·4.023·10^{-9})^k < s·10^{-k} ≤ 1/2`. And
`L|c_d| < (AC)^k < 10^{949k/50}`. All bounds are `k`-th powers of fixed constants, hence uniform
in `k`. **Checked.**

**2.12 (l. 143–144) Conclusion (2).** Integer `= LS + L|c_d| Λ ≥ 1` with `LS < 1/2` gives
`L|c_d|Λ > 1/2`, so `Λ > 1/(2 L|c_d|) > 1/(2·10^{949k/50})`. Sanity test: for the pairs
`(N,s)` near convergents of `log_2 3` up to `s ≈ 10^{30}`, (2) holds with at least 18 orders of
magnitude to spare at `s = 5` and more elsewhere (it is very far from sharp). **Checked.**

**Answer to question 2.** Yes: after multiplication by `L = 2^{7k} lcm(1..11k)`, each `I_a` is
an integer plus `L c_d ln((a+1)/a)`; the two logarithms used are `ln(3/2)` and `ln(4/3)`, which
receive the *same* coefficient `L c_d`, so there is no constant term or unwanted logarithm to
eliminate: the combination `(N−2s)I_2 + (N−s)I_3` produces exactly `L c_d Λ` plus an integer.
The integer is provably positive for every odd `k` and every `(N,s)` with `s < N ≤ 2s` and
`2^N > 3^s`, by signs. Both size estimates are rigorous for all `k` because they are `k`-th
powers of constants decided exactly.

### §3 (l. 146–202)

**3.1 (l. 148–153) Statement (5): `ψ(y) < y ln 3.025` for real `y ≥ 1`.** Proved in 3.2–3.8. **Checked.**

**3.2 (l. 155–161) Range `1 ≤ y ≤ 10^6`.** *Kind:* finite computation. The weight `w_p` (least
integer with `3^{w_p} ≥ p^{10}`) is placed on every prime power `p^a ≤ 10^6`; if the weights up
to `y` sum to at most `10y` then `lcm(1..y)^{10} = Π_{p^a ≤ y} p^{10} ≤ 3^{10y}`, i.e.
`lcm(1..y) ≤ 3^y < 3.025^y`. The checker's `small_lcm` performs exactly this check for every
integer `y ≤ 10^6` (I read the sieve: correct prime sieve, `w_p` computed by comparing exact
integer powers, each prime power marked once). It passed. Real `y` reduces to `⌊y⌋`.
*Independent check* (`s3_lcm.py`): exact integer comparison `lcm(1..d)·40^d < 121^d` for every
`d ≤ 20000`, and for every `d ≤ 10^7` a comparison of `ψ(d)` (sum of correctly rounded
40-digit decimal logarithms at all prime powers; `ψ` jumps only there and `d ln 3.025` is
increasing) with `d ln 3.025`. Maximum of `ψ(d)/d` is `1.03882` at `d = 113`, well below
`ln 3 = 1.09861` and `ln 3.025 = 1.10691`. **Checked.**

**3.3 (l. 163–175) Chebyshev's weight.** Legendre's formula and `⌊⌊y⌋/m⌋ = ⌊y/m⌋` give
`G(y) = Σ_{p^a} f(y/p^a) ln p`; `f` depends only on `⌊t⌋`, has period 30 (since
`30 − 15 − 10 − 6 + 1 = 0`), takes values in `{0,1}` and equals 1 on `[1,6)` (checked on
`0..29` by the checker and by me). Hence `G(y) ≥ Σ_{y/6 < p^a ≤ y} ln p = ψ(y) − ψ(y/6)`.
**Checked.**

**3.4 (l. 177–184) `H(u) − ln(u+1) ≤ F(u) ≤ H(u) + 1 + ln(u+1)`, `u > 0`.** For `u ≥ 1`,
`n = ⌊u⌋`: `ln n! ≥ ∫_1^n ln t = H(n) + 1` and `H(u) − H(n) ≤ (u−n) ln u < ln(u+1)`;
`ln n! ≤ ∫_1^{n+1} ln t = H(n+1) + 1` and `H(n+1) − H(u) ≤ ln(n+1) ≤ ln(u+1)`. For `0 < u < 1`,
`F = 0` and `−1 ≤ H(u) < 0`. **Checked.**

**3.5 (l. 185–190) `G(y) ≤ cy + 2 + 5 ln(y+1)`,
`c = (7/15) ln 2 + (3/10) ln 3 + (1/6) ln 5 < 0.9213`.** The `y ln y` and `y` terms cancel
because `1 − 1/2 − 1/3 − 1/5 + 1/30 = 0`; the remaining coefficients of `ln 2, ln 3, ln 5`
are `1/2 − 1/30 = 7/15`, `1/3 − 1/30 = 3/10`, `1/5 − 1/30 = 1/6`. Error terms: `1 + ln(y+1)`
(upper bound for `F(y)`), `1 + ln(y/30+1)` (for `F(y/30)`), and `ln(y/a+1)` for `a = 2,3,5`,
total `≤ 2 + 5 ln(y+1)`. `c = 0.92129202293…` (interval), `< 0.9213`. **Checked.**

**3.6 (l. 192–198) Tail argument for `y ≥ 10^6`.** Telescoping
`ψ(y) = Σ_{i ≥ 0, 6^i ≤ y} [ψ(y/6^i) − ψ(y/6^{i+1})] ≤ Σ G(y/6^i)`, with the bound 3.5 valid
for every argument `> 0`. Number of terms `⌊log_6 y⌋ + 1 ≤ 1 + ln y/ln 6 < ln y` (holds for
`ln y > 1/(1 − 1/ln 6) ≈ 2.26`); `2 + 5 ln(y+1) < 6 ln y` (holds once `ln y > 2 + 5 ln(1+1/y)`,
so for all `y ≥ 10^6`); hence `ψ(y) ≤ (6/5)cy + 6 (ln y)^2`. `(ln y)^2/y` decreases for
`y > e^2`, and `ln 10^6 = 13.8155 < 14`. So `ψ(y)/y < (6/5)(0.9213) + 6·196/10^6 = 1.106736
< 1.1068 < ln 3.025 = 1.10691`. The exact value of the middle bound with the true `c` is
`1.106696`. All decided by exact rationals (checker) and by intervals (mine). **Checked.**

**3.7 (l. 200–202) Logarithm bounds by the `atanh` series with 80 terms and remainder
`2v^{161}/(161(1−v^2))`.** The remainder bound is the geometric majorant of
`Σ_{j ≥ 80} 2v^{2j+1}/(2j+1)`. Correct; the checker implements it with exact fractions.
**Checked.**

**3.8 Transition.** The finite range covers real `y ∈ [1, 10^6]` (via `⌊y⌋ ≤ 10^6`) and the
analytic part covers `y ≥ 10^6`; they overlap, no gap. **Checked.**

**Answer to question 3.** Yes. This is not a "polynomial method" but Chebyshev's classical
`30`-weight argument: the identity `G = Σ f(y/p^a) ln p` (Legendre), `f ∈ {0,1}`, `f = 1` on
`[1,6)`, and Stirling-type integral bounds, with the explicit tail threshold `10^6`. The
integrality used is that `G` is a combination of `ln n!`, i.e. Legendre's formula. The
"sup-norm" constant is `c = 0.921292…`, recomputed with interval arithmetic; `(6/5)c = 1.10555`.
The finite range `y ≤ 10^6` is covered completely by the checker's sieve (every integer `y`),
and I verified the inequality independently by direct computation for every `d ≤ 10^7`
(exactly for `d ≤ 20000`). The bound `lcm(1..d) < 3.025^d` for all `d ≥ 1` is proved.

### §4 (l. 204–235)

**4.1 (l. 210–212) 4748 continued-fraction terms through the first convergent denominator
above `2^{8192}`; largest partial quotient 8228.** *Kind:* certified computation. The checker
(read in full) bounds `2^{16512} ln 3` and `2^{16512} ln 2` by integer `atanh` series
(nested floors give each scaled term's floor exactly; error `< 1` per term plus a geometric tail
`< 4/3 < 2`), then expands the continued fraction of the interval `[lo, hi]` for
`α = ln 3/ln 2`, requiring identical digits and strictly positive remainders at every step. I
checked the update `x,y,z,w = w, z − digit·w, y, x − digit·y` (reciprocal of an interval swaps
its ends). *Independent reproduction* (`s4_cf.py`): different series
(`ln 2 = Σ 1/(k 2^k)`, `ln 3 = ln 2 + 2 atanh(1/5)`), precision `2^{-20000}`; 5774 digits
certified (last certified denominator about `2^{9992}`); the first denominator above
`2^{8192}` is the 4748th term; maximum partial quotient in this range 8228 (at index 4312),
next largest 4878, 3308, 3095, 2436; maximal ratio `q_{n+1}/q_n = 8228.02`. The digits begin
`[1; 1, 1, 2, 2, 3, 1, 5, 2, 23, 2, 2, 1, 1, 55, …]`. **Checked.**

**4.2 (l. 213–219) Description of the certificate.** Matches the code (`v = 1/2` gives `ln 3`,
`v = 1/3` gives `ln 2`, ratios `1/4` and `1/9`, "number of previous terms plus two").
**Checked.**

**4.3 (l. 221–232) `|N − sα| ≥ |qα − a| > 1/(q+q') ≥ 1/(8230 s)` for `2 ≤ s ≤ 2^{8192}`.**
*Check:* consecutive convergents `a/q, a'/q'` with `q ≤ s < q'` exist (for `s ≥ 2` the
denominators from `q_2 = 2` on are strictly increasing and the last one exceeds `2^{8192}`).
Write `(N, s) = u(a, q) + v(a', q')` with `u, v ∈ ℤ` (unimodular basis). If `v ≠ 0` then `u, v`
have opposite signs, and `u ≠ 0` (otherwise `|s| ≥ q'`); if `v = 0` then `u = s/q ≥ 1`. As
`qα − a` and `q'α − a'` have opposite signs, the two contributions to `N − sα` have the same
sign, so `|N − sα| ≥ |u| |qα − a| ≥ |qα − a|`. The determinant identity with opposite signs gives
`1 = q'|qα − a| + q|q'α − a'| < (q + q')|qα − a|`. Finally `q' = a_{n+1} q + q_{n−1} ≤ 8229 q`.
The note omits the remark `u ≠ 0` (presentation only). *Independent direct check*
(`s5_direct.py`): `s·‖sα‖ ≥ 0.01773` for all `2 ≤ s ≤ 10^6`, far above `1/8230`. **Checked.**

**4.4 (l. 233–234) `m < 4115 s^2 < s^{20}` for `s ≥ 2`.** `Λ = ln 2 · |N − sα| >
(2/3)/(8230 s)` (`ln 2 > 2/3` decided by the checker's rational bound and my interval), and (1)
gives `m < s/(3Λ) < 8230 s^2·3/(3·2) = 4115 s^2`; `4115 < 2^{18} ≤ s^{18}`. **Checked.**

**4.5 (l. 234–235) Coverage.** §4 covers `2 ≤ s ≤ 2^{8192}`; (3) covers `s > 2^{7250}`. The
ranges overlap on `(2^{7250}, 2^{8192}]`; no gap. **Checked.**

**Answer to question 4.** Reproduced with certified integer arithmetic at precision `2^{-20000}`
(5774 certified digits), with series different from the note's. The maximal partial quotient
through the first denominator above `2^{8192}` is 8228, so `q' ≤ 8229q` and the separation
bound `|N − sα| > 1/(8230 s)` holds; the step to `m < 4115 s^2` is correct.

**Answer to question 5.** §§2–3 give `m < 2^{145} s^{19.98} < s^{20}` for `s > 2^{7250}`, and
§4 gives `m < 4115 s^2 < s^{20}` for `2 ≤ s ≤ 2^{8192}`. Every `s ≥ 2` is covered with an
overlap; `m < s^{20}` holds for every `s ≥ 2`. The thin margins are listed in the summary; each
is decided by exact rational arithmetic in the checker and independently by exact rationals or
outward-rounded intervals in my scripts. Rounding cannot change any verdict (the smallest
relative margin, `6.9·10^{-6}` for the checker's bracket bound on `g`, is still many orders of
magnitude above the precision used).

### §5 (l. 237–261)

**5.1 (l. 239–241) Family parameters and `p < n/5`.** `n = 5b + p`, `s = 2n`, `N = 3n + b`
(matches `Drop-rational-cycles.md` l. 74–86). `2^N > 3^s ⇔ b > n log_2(9/8) = 0.16993 n`, and
`log_2(9/8) > 4/25 ⇔ 9^{25} > 2^{79}` (exact). Then `p = n − 5b < n/5`. **Checked.**

**5.2 (l. 242–245) Integer cycle requires `Δ = 2^N − 3^s | 5(9^p − 8^p)`.** *Kind:* imported
from `Drop-rational-cycles.md` (1) and (2). *Check (re-derived):* with `A(x) = (9x+5)/8`
(`A(x)+5 = (9/8)(x+5)`), `B(x) = (9x+5)/16`, `D = B∘A^4`, I recomputed
`D(x) = (59049x + 131405)/65536 = z + u(x − z)` with `6487 z = 131405`, `u = 9^5/2^{16}`;
the word has `2p + 10b = 2n` odd states and `3p + 16b = 3n + b` steps; the fixed point of
`D^b ∘ A^p` satisfies `m − z = (z+5) U(9^p − 8^p)/Δ` with `U = 9^{5b}`, `V = 2^{16b}`,
`Δ = V 8^p − U 9^p = 2^{3n+b} − 9^n`. Since `6487(z+5) = 163840 = 5·8^5`, integrality of `m`
gives `(6487m − 131405)Δ = 5·8^5 U(9^p − 8^p)`, and `gcd(Δ, 6) = 1` gives `Δ | 5(9^p − 8^p)`.
(The parity-consistency argument of that note, l. 98–107, is not needed for this implication:
any integer cycle with this parity word has its minimum at the fixed point.) **Checked**
(as far as used).

**5.3 (l. 246–250) `Λ = ln(1 + Δ/9^n) < 5·9^{−4n/5} < 2^{3 − 12n/5}`.** `0 < Δ ≤
5(9^p − 8^p) < 5·9^p` (divisibility of a positive number), `p − n < −4n/5`,
`5 < 2^3` and `(4/5) log_2 9 = 2.5359 > 12/5`. **Checked.**

**5.4 (l. 251–254) Incompatibility for `n ≥ 128`.** (2) with `10^k < 200s = 400n` gives
`Λ > 1/(2(400n)^{18.98}) ≥ 1/(2(400n)^{19})`. At `n = 128`:
`log_2(2·51200^{19}) = 298.23 < 300` and `3 − 12·128/5 = −1521/5 = −304.2 < −300`. For
`n → n+1` the lower bound shrinks by at most `(129/128)^{19} = 1.159 < 2`, the upper bound by
exactly `2^{12/5} > 2`. **Checked.**

**5.5 (l. 254–256) 231 admissible pairs with `n < 128`, each with `Δ > 5(9^p − 8^p)`.**
Reproduced independently (`s6_family.py`): 231 pairs, no failure; additionally checked directly
that the divisibility fails, and (redundantly) that `Δ > 5(9^p − 8^p)` for all 59748 admissible
pairs with `128 ≤ n ≤ 2000`. **Checked.**

**5.6 (l. 258–261) Remarks.** Accurate: a general cycle need not satisfy the family's
divisibility condition, and §5 does not claim otherwise. **Checked.**

**How far `Drop-rational-cycles.md` was read.** Lines 1–210: the theorem statement, the
construction (§2), the avoidance argument (§3), the unbounded minima (§4) and the integer
obstruction with its own small-`n` argument (§5). Only l. 64–96 (construction and fixed-point
formula) and l. 165–172 (divisibility) are used by §5 here; I re-derived those. Lines 212–328
(its appendix) were not read.

### Reproduction section (l. 263–270)

**6.1** The command runs and passes in 0.3 s with Python 3.13. **Checked.**

## Answer to question 6: is the result proved?

Yes. After this audit I consider the theorem `m < s^{20}` (every positive integer cycle of the
shortened map with `s ≥ 2` odd states), the separation lemma (2), the estimate
`lcm(1..d) < 3.025^d` for all `d ≥ 1`, the bound `m < 4115 s^2` for `2 ≤ s ≤ 2^{8192}`, and the
§5 exclusion of the integer avoidance family proved by the text together with its exact
checker. No step failed and no repair was needed. The result is not as strong as it may look:
the lemma is a weaker, self-contained version of the classical integral method (Rhin type), and
the exponent 20 is far from what published inputs give; it bounds the minimum of a hypothetical
cycle and excludes no cycle. What a reader still takes on trust: (a) that the two finite exact
computations ran as written (the sieve to `10^6` and the certified continued fraction); both
are short, read-only, take 0.3 s, and I reproduced both independently, the first by a direct
computation to `10^7` and the second with other series and precision; (b) standard facts
(Legendre's formula, the integral comparison for `ln n!`, the determinant identity of
consecutive convergents), all re-derived here; (c) for §5 only, lines 64–96 and 165–172 of
`Drop-rational-cycles.md`, which I re-derived. The constants have thin relative margins (down
to `2.6·10^{-5}`), so any reuse with changed constants must be re-certified.

## Comparison with the triage

The triage entry is in `research/audit/notes-uncited-7.md` (l. 7 and l. 35–60); I read it only
after writing the entries above. *Agreements:* every claim, step and constant agrees: the
integrality argument (same valuation count), signs and positivity, the size estimates,
`max g = 4.02290·10^{-9}`, `A·PEAK = 0.09994`, `50 log10(AC) = 948.985`, `c = 0.921292`, the
§3 chain `1.106726 < 1.106911`, the continued-fraction count 4748 and maximum 8228, and the
crossover at `n = 128` in §5. The three thin margins it reports (0.06 %, 0.003 %, 0.02 %) are
confirmed exactly (see the summary for which inequality each one is). *Differences:* (i) the
triage did not read `Drop-rational-cycles.md`; I re-derived the fixed-point formula and the
divisibility `Δ | 5(9^p − 8^p)` from it, so §5 is now Checked as far as it is used; (ii) its
`ψ(y)/y` check to `10^6` was in floating point; mine is exact to `d = 20000` and uses correctly
rounded decimal logarithms to `d = 10^7`; (iii) its continued fraction used 5200-digit decimal
arithmetic without a stated error certificate; mine uses certified integer bounds from
different series and confirms the result also through `2^{16384}`; (iv) the triage counts 13
(elsewhere 18) linking notes; my text search of `research/*.md` finds 11 research notes plus 4
inventory/status files. The triage's description of §3 as a "Chebyshev-type argument" is
accurate; the task's description as a "polynomial method" is not what the note does.

## The repository checker: what it covers

`experiments/drop_elementary_period.py` (run read-only, passes: "Continued-fraction terms:
4748, maximum coefficient: 8228", "Admissible avoidance-family pairs below n = 128: 231").
Covered: the sieve for §3 up to `10^6`; the rational constant checks of §3 (`c`, the final
`1.1068` chain, `ln 10^6 < 14`); the bracket signs and the bound on `g`; the tests
`A·PEAK < 1/10`, `(AC)^{50} < 10^{949}`, `(2/3)200^{19} < 2^{145}`; integrality and
`|c_d| < C^k` for `k = 1, 3` only; the certified continued fraction; the §5 enumeration.
Not covered (hand proofs in the text, which I checked): integrality for general `k`, the sign
and positivity argument, the monotonicity of `x g'/g`, Chebyshev's weight identity beyond its
30 values, the Stirling bounds and the telescoping tail, the best-approximation argument of §4,
and the derivation of `Δ | 5(9^p − 8^p)` in the other note.

## Dependencies and consumers

*Uses:* `Drop-rational-cycles.md` (only in §5, (1)–(2) of that note, re-derived here).
`Cycle-product-band.md` and `Cycle-odd-range.md` are named in the introduction for comparison
only and are not inputs.

*Used by* (text search of `research/*.md` for the file name): `Decode-excursions.md` (l. 105,
the continued-fraction certificate; its checker imports `small_lcm`, `large_lcm`,
`continued_fractions` from this note's checker), `Drop-branching-excursions.md` (l. 228),
`Drop-free-excursions.md` (l. 5, 62; "§§2–3"), `Drop-imperfect-repetitions.md` (l. 241),
`Drop-incompatibility.md` (l. 116), `Drop-landing-tree.md` (l. 9),
`Drop-paired-excursions.md` (l. 6, 136; `m < s^{20}`), `Drop-rational-cycles.md` (l. 162),
`Drop-reset-height.md` (l. 75, the lcm estimate), `Drop-return-cost.md` (l. 297),
`Drop-zero-lifts.md` (l. 216), and the inventories `INVENTORY.md`,
`Research-inventory-2026-12-16.md` (l. 206), `STATUS.md`, `Verification-2026-12-16.md`.
Whether those notes use the results within their proved range was not audited.

## Scripts (scratch directory `research/audit/scripts/diophantine-2/`)

- `s1_integrals.py`: exact expansion of `P` for `k = 1,3,5,7`; signs; 2- and 3-adic
  valuations; `P(−3)` and `|c_d| < C^k`; exact integrality of `L × rational part`; quadrature
  vs closed form; check of (2) near convergents; integer identity (4) for `k = 1`. All pass.
- `s2_margins.py`: exact and interval decisions of every numerical inequality of §§1–3, 5 with
  margins; true maximum of `g`. All pass.
- `s3_lcm.py`: `lcm(1..d) < 3.025^d` exactly for `d ≤ 20000`, via correctly rounded decimal
  logarithms at all prime powers for `d ≤ 10^7`; Chebyshev's `f`. All pass (30 s).
- `s4_cf.py`: certified continued fraction of `log_2 3` with independent series (20000 and
  36000 bits). Reproduces 4748 terms, maximum 8228 (also through `2^{16384}`: 9598 terms,
  maximum 8228).
- `s5_direct.py`: `s·‖s log_2 3‖ > 1/8230` directly for `2 ≤ s ≤ 10^6` (min 0.01773).
- `s6_family.py`: §5 enumeration (231 pairs) and a redundant extension to `n ≤ 2000`.

Repository checker run: `python3 experiments/drop_elementary_period.py` — passes.
