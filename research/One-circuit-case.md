# Two consecutive copies with one circuit per copy

18 December 2026. Exploratory work; it continues §3 of [Two-consecutive-copies.md](Two-consecutive-copies.md) and uses its notation. The question is not settled here. No statement about cycles or divergence of the Collatz map is made.

**Question.** Can two consecutive circuits (an expanding word followed by a maximal contraction) have the same paired projective record at different starting valleys? Three in a row are impossible (`SparseCarry.no_three_consecutive_copies`). No example is known and no proof of impossibility is known.

**Status labels.** As in [INVENTORY.md](INVENTORY.md) §2: *Verified* (a Lean theorem of this repository, named), *Paper-only* (a complete elementary proof written here, not in Lean), *Conditional* (depends on an external theorem that was not checked against its source). A statement that is proposed without proof is labelled *Open*; the inventory uses the word Candidate for something else (Lean source that has not passed the build), so it is not used here. Two further labels are used only for evidence: *Computed* (an exact finite computation by a script of this repository; it proves nothing beyond its stated range) and *Heuristic* (a probabilistic estimate; not a claim).

## 0. Results

| # | Statement | Status |
|---|---|---|
| 1 | For words `w ≠ w'` of one clock class and `v ≥ 1`: a configuration exists if and only if `F = 2^β c' − 3^a c` divides `c²`; then `y₀ = 3^v c²/F`, `y₁ = 3^v cc'/F` (§1) | Verified: `TwoCopies.one_circuit_iff_dvd`, `one_circuit_dvd` |
| 2 | In a configuration `(3^v k\|t₀\| − 1)·\|Δ\| < 2^β`, with `\|t₀\| ≥ 5` for positive valleys (§2) | Verified: `TwoCopies.one_circuit_quality`, `one_circuit_quality_of_two_copies` |
| 3 | Hence the partial quotient of `3^a/2^β` that follows the convergent `h/k` is at least `3^v\|t₀\| − 2`, and `v > 0.1699·a − 3.19` (§2) | Paper-only (standard continued-fraction identity; uses 2 and `one_circuit_convergent`) |
| 4 | The scale `Δt₀ = gcd(c, c')` divides the carry difference of the parts of `w, w'` between their common prefix and common suffix; for two-label parts it divides `3^d − 2^d` (§3) | Verified: `one_circuit_scale_dvd_middle`, `dvd_middle_sub`, `two_label_gcd_dvd` |
| 5 | Words that differ by moving one unit between two adjacent labels have coprime carries and give no configuration in positive integers (§3) | Paper-only (from 4) |
| 6 | In a configuration with given clocks `(S, r, v)` the integer `F` determines both words (§1) | Paper-only |
| 7 | No pair of words with `S ≤ 18` has even `\|F\| ≤ gcd(c, c')²`, for any `v ≤ 3S + 5`; the least value of `\|F\|/gcd²` is 3,809 (§4) | Computed |
| 8 | For `52 ≤ a ≤ 6000` no partial quotient of `3^a/2^β` reaches the size required by 3; the largest one found has 25 bits, the requirement at `a = 6000` has more than 1,400 bits more (§4) | Computed |
| 9 | Two-label words with `S ≤ 250`: no ordered pair has `\|F\| ≤ (3^d − 2^d)²` (§4) | Computed |
| 10 | A relaxed model (labels `≥ 1`, `v ≥ 0`, no parity conditions), `S ≤ 11`: `\|F\| ≤ gcd²` occurs 166 times, the divisibility never (§4) | Computed |
| 11 | The expected number of configurations in a random model is about `10^{−5.2}` in all, and about `10^{−0.83·S}` at level `S` (§4) | Heuristic |
| 12 | Excluding the remaining cases by size alone needs an effective form of Ridout's theorem for the pair of primes 2, 3, at a strength beyond the effective results I know of (§5) | Assessment, not a mathematical claim; the literature statements were not checked against sources |
| 13 | No configuration with one circuit per copy exists | Open: proposed, not proved |

Items 1, 2, 4 are new Lean theorems. Item 3 improves the Paper-only bound `a_{n+1} > 3^v|t₀|/3.02 − 2` of the previous note. Items 7–10 are new searches; the search of the previous note (no configuration with `S ≤ 8300`) is not repeated here and remains the strongest computed range. The question stays open: items 1–6 restate and sharpen it, items 7–11 are evidence, item 12 explains why the method of sizes stops where it does.

## 1. The criterion without valleys

Notation: `w, w'` expanding words (labels `≥ 2`) of one clock class, `S` their sum, `r` their length, `N = 3^S`, `D = 2^{S+r}`, `c, c'` their carries, `v ≥ 1` the contraction length, `a = S + v`, `β = S + r + 2v`. Put

    F = 2^β c' − 3^a c = 4^v D c' − 3^v N c.

A *configuration* is a pair of consecutive circuits `(w, v)`, `(w', v)` with the same paired record and `y₁ ≠ y₀` (Lean: two `Circuit`s with equal `valleyCoord` and `peakCoord`). By `one_circuit_two_copies` two consecutive circuits with the same record necessarily have the same clocks `S, r, v`, so nothing is lost by fixing them.

**Theorem 1 (Verified: `TwoCopies.one_circuit_iff_dvd`).** Let `w ≠ w'` be expanding words of one clock class and `v ≥ 1`. A configuration with these words and this contraction length exists if and only if `F` divides `c²`. In a configuration (Verified: `one_circuit_dvd`)

    y₀ · F = 3^v c²,      y₁ · F = 3^v c c'.

Proof (as formalized). Necessity: `one_circuit_two_copies` gives `c = kΔt₀`, `c' = hΔt₀` with `Δ = h2^β − k3^a`, so `F = Δ²t₀` and `c² = F·k²t₀`. Sufficiency: let `g = gcd(c, c')`, `c = kg`, `c' = hg`; then `F = gΔ`. From `gΔ ∣ k²g²` follows `Δ ∣ k²g`; `Δ` is prime to `k` because `k` is odd and prime to `h`; so `g = Δt₀`, and `one_circuit_two_copies_exist` applies (`h ≠ k` by `carry_injective`). ∎

Remarks.

* `F ≠ 0` is part of the divisibility, because `c ≠ 0`. With `g = gcd(c, c')`: `F = gΔ`, the condition is `Δ ∣ g`, and then `t₀ = g/Δ`, `F = Δ²t₀`, so `|F| ≤ g²`. The sign of `F` is the sign of the valleys.
* The condition says that the affine map `y ↦ (3^a y + 3^v c)/2^β` of the circuit `(w, v)` sends some integer `y₀` to `(c'/c)·y₀`. The triple `(c, c', F)` satisfies `2^β c' = 3^a c + F`, the same shape as the circuit equation `2^β y₁ = 3^a y₀ + 3^v c`, and `(y₀, y₁, 3^v c) = (3^v c/F)·(c, c', F)`.
* Three copies would give three carries `c, c', c'²/c` of one class in geometric progression, which is impossible (`SparseCarry.no_three_term_gp`). With two copies only two carries are constrained; the third term `c'²/c = h²Δt₀/k` need not be an integer. This is why the proof for three copies does not apply.

**Proposition 2 (Paper-only): `F` determines the words.** In a configuration with clocks `(S, r, v)`, `c` is the least positive residue of `−F·3^{−a}` modulo `2^β` and `c'` is the least positive residue of `F·2^{−β}` modulo `3^a`.

Proof. The congruences are the definition of `F`. `0 < c' ≤ N − D < 3^S < 3^a`. For `c < 2^β`: if `F > 0` then `2^β > 3^a c/c' > 3^v c ≥ 3c`, using `c' ≤ N − D < N`. If `F < 0` then `|Δ| ≤ g = c/k` and `h·2^β = k·3^a − |Δ|`, so `2^β ≥ (k/h)·3^v N − c/(hk) > 3^v c − c/25 > c`, using `k/h = c/c' > c/N` and `h, k ≥ 5`. The words are determined by their carries (`SparseCarry.carry_injective`). ∎

So for given clocks the configurations correspond to certain integers `F` with `|F| ≤ g²`, where `g = gcd(c, c')`. When `g` is small (the second regime of §3) `F` is far below the two moduli `2^β` and `3^a`; in general only `g ≤ c/5 < 3^S/5` is known, and `g²` need not be below the moduli.

**Remark (Paper-only): the outer labels as valuations.** Let `a_1` be the first label of `w` and `a'_r` the last label of `w'`. For every ordered pair of expanding words of one clock class and every `v ≥ 0`, with `F = 2^β c' − 3^a c`,

    v_2(F + 3^{a+S−1}) = a_1 − 1,        v_3(F + 2^{β+S+r−2}) = a'_r − 1.

Proof. For a word `w = a_1 u` the definition of the carry gives `3^{S−1} − c = 2^{a_1−1}·(3^{S−a_1} − 4c_u)`, with an odd second factor. For a word `w' = u' a'_r`, `carry_append` gives `4c' + D = 3^{a'_r−1}·(12c_{u'} + 2^{S−a'_r+r+1})`, with a second factor prime to three. Now `F + 3^{a+S−1} = 3^a(3^{S−1} − c) + 2^β c'` and `4F + 2^{β+S+r} = 2^β(4c' + D) − 4·3^a c`, and `β > a_1 − 1`, `a > a'_r − 1`. ∎

The two factorizations were also checked for all 4,180 words with `S ≤ 18` (Computed; function `identities` of the script). Nothing here is special to a configuration except the size of `F`: in a configuration `|F| ≤ g²`. So a small integer `F` would have to produce the first label of one word 2-adically and the last label of the other word 3-adically; for instance coprime carries force `F = −1` (Corollary 6 below describes this case), and then `a_1 − 1 = v_2(3^{a+S−1} − 1)` and `a'_r − 1 = v_3(2^{β+S+r−2} − 1)`, which are `1` or `v_2(a + S − 1) + 2`, and `v_3(β + S + r − 2) + 1` with `β + S + r` even. This remark was added while the independent review was in progress; the reviewer read and checked it ([audit/notes-audit-8.md](audit/notes-audit-8.md), finding 12).

The closed form behind the first factorization is

    12 c = 4·3^S − 3·2^{S+r} + Σ_{i=1}^{r−1} 3^{S − A_i} · 2^{A_i + i},      A_i = a_1 + … + a_i

(Verified for labels `≥ 1`: `SparseCarry.twelve_carry` with `SparseCarry.cutSum_eq_sum`; also Computed for all 4,180 words with `S ≤ 18`). It is not used in the proofs of this note; the script checks it, the two valuations and the two factorizations in its function `identities`, and does not use them otherwise.

## 2. The quality of the approximation

**Theorem 3 (Verified: `TwoCopies.one_circuit_quality`, `one_circuit_quality_of_two_copies`).** In a configuration, with `h/k = c'/c` in lowest terms, `Δ = h2^β − k3^a` and `t₀ = g/Δ`:

    (3^v · k · |t₀| − 1) · |Δ| < 2^β,       i.e.       | 3^a/2^β − h/k | < 1 / (k · (3^v k |t₀| − 1)).

`t₀ ≠ 0`, and `t₀ ≥ 5` if the first valley is positive.

Proof (as formalized). `h|Δ||t₀| = c' ≤ N − D`. Multiply by `3^v k` and use `k·3^v N = h·2^β − Δ`: `3^v k·h|Δ||t₀| ≤ h·2^β − Δ − 3^v kD`. Since `−Δ ≤ |Δ| ≤ h|Δ|` and `3^v kD > 0`: `h·(3^v k|t₀| − 1)|Δ| < h·2^β`. The bound for `t₀`: it is odd and `≡ 2 (mod 3)`. ∎

This replaces `2k|Δ| < 2^β` (`one_circuit_approx`) and the Paper-only sharper form of the previous note; the constant is better by the factor `3.02`.

**Corollary 4 (Paper-only).** In a configuration let `h/k = p_n/q_n` be the convergent of `θ = 3^a/2^β` given by `one_circuit_convergent`. Then the next partial quotient of the Euclidean continued fraction of `θ` exists and

    a_{n+1} ≥ 3^v |t₀| − 2,       where       v ≥ max(1, 2β − 3a) > 0.1699·a − 3.19.

Proof. `θ ≠ h/k` because `Δ ≠ 0`, so the complete quotient `ζ = ζ_{n+1} > 1` exists, and the standard identity `|q_n θ − p_n| = 1/(q_n ζ + q_{n−1})` (with `q_{−1} = 0`) gives `kζ + q_{n−1} = 2^β/|Δ|`. Since `q_{n−1} ≤ q_n = k`, Theorem 3 gives `ζ ≥ 2^β/(k|Δ|) − 1 > 3^v|t₀| − 1 − 1/k`, and `a_{n+1} = ⌊ζ⌋ > 3^v|t₀| − 2 − 1/k`; both sides of the claim are integers. For `v`: `S ≥ 2r` with `S = a − v`, `r = β − a − v` is `v ≥ 2β − 3a`; and `θ < 3 + 1/50` (previous note, §3.3) gives `β > a·log₂3 − log₂ 3.02`, so `2β − 3a > (2 log₂3 − 3)·a − 3.19`. ∎

The identity is in terms of Euclid's algorithm on `(3^a, 2^β)` the relation `q_n r_{n+1} + q_{n−1} r_{n+2} = 2^β` used by the scan of the previous note, with `|Δ| = r_{n+2}` and `a_{n+1} = ⌊r_{n+1}/r_{n+2}⌋`.

**Reduction (Paper-only, from Corollary 4).** Call a pair of exponents `(a, β)` *admissible* if `1/4 < 3^a/2^β < 4`, `v_lo := max(1, 2β − 3a) ≤ β − a − 1` and `a − v_lo ≥ 2`; for each `a` there are at most four such `β`. The exponents of a configuration are admissible (`1/3 − 1/50 < θ < 3 + 1/50`; `v ≥ v_lo`; `r = β − a − v ≥ 1`; `S = a − v ≥ 2`). Let `Q(a₀)` be the statement: *for every admissible pair with `a > a₀`, every partial quotient `a_j`, `j ≥ 1`, of `3^a/2^β` is smaller than `3^{v_lo} − 2`.* If `Q(a₀)` holds, every configuration has `S + v ≤ a₀`.

`Q` is a statement about continued fractions of the numbers `3^a/2^β` only. With the search of the previous note (Computed: no configuration with `S + v ≤ 20000`), `Q(20000)` would imply that no configuration exists. For orientation: at `a = 20001` the required partial quotient has more than 5,300 bits. §4 records what is observed; §5 what is known.

## 3. Where the arithmetic of carries enters

In a configuration `c = kΔt₀`, `c' = hΔt₀` with `gcd(h, k) = 1`, so `Δt₀ = gcd(c, c')` (it is positive because `c = kΔt₀ > 0` and `k > 0`): the configuration needs a common divisor of the two carries that is at least `|Δ|`, and at least `5|Δ|` in positive integers.

**Theorem 5 (Verified: `TwoCopies.one_circuit_scale_dvd_middle`; the underlying identity is `carry_sandwich_sub`).** Write `w = s m t`, `w' = s m' t` with a common prefix `s` and a common suffix `t`, where `m, m'` have the same length and the same sum. Then

    c − c' = 3^{S_t} · 2^{K_s} · (c_m − c_{m'}),       and       Δ t₀ ∣ c_m − c_{m'}.

More generally every common divisor of `c` and `c'` that is prime to six divides `c_m − c_{m'}` (`dvd_middle_sub`).

Consequences (Paper-only). Take `s, t` maximal. Then `m ≠ m'`, so `c_m ≠ c_{m'}` (`carry_injective`) and

    |Δ| · |t₀| ≤ |c_m − c_{m'}| < 3^{S_m},       k = c/|Δt₀| > (N − D)/3^{S_m + 1}.

Words that agree outside a short part therefore have an almost reduced carry ratio: the denominator `k` is large and the scale is small.

**Two labels (Verified: `SparseCarry.carry_pair`, `TwoCopies.carry_pair_sub`, `two_label_gcd_dvd`).** `c_{(p,q)} = 3^{p+q−1} − 2^{p+q} + 2^{p−1}3^{q−1}`, and `c_{(p,q+d)} − c_{(p+d,q)} = 2^{p−1}3^{q−1}(3^d − 2^d)`. A common divisor of these two carries that is prime to six divides `3^d − 2^d`.

**Corollary 6 (Paper-only).** If `w'` arises from `w` by moving one unit from a label to an adjacent label, then `gcd(c, c') = 1`, and the pair gives no configuration in positive integers. In negative integers such a pair would need `Δ = t₀ = −1`.

Proof. Theorem 5 with a two-label middle part and `d = 1` (`dvd_middle_sub` and `carry_pair_sub`; the gcd is prime to six by `carry_gcd_six`): the gcd divides `3 − 2 = 1`. In positive integers `Δt₀ ≥ 5`. In negative integers `Δ < 0`, `t₀ < 0` and `Δt₀ = 1`. ∎

More generally, if the middle parts are `(p, q + d)` and `(p + d, q)` then `Δt₀ ∣ 3^d − 2^d`; for instance `d = 3` is impossible in positive integers, because `19` has no divisor `t₀ ≡ 5 (mod 6)`.

**Observation (Computed, `S ≤ 18`).** The largest common divisor of two carries of one class is `2,896,979`, for `(2,3,2,4,4,3)` and `(3,2,3,4,4,2)`, whose carries are `67` and `61` times this number; no ratio of two different carries of one class has height `max(h, k)` below 67. Large common divisors occur for the pairs with a ratio of small height, which the previous note (§4) generates from `(3,2)/(2,3)` by concatenation and merging.

So there are two regimes, and neither is closed.

* *Small height, large scale.* If `max(h, k)` is small then `3^a/2^β` has to approximate one of few rationals to within `1/(3^v k²)`. A lower bound for the linear form `β log 2 − a log 3 + log(h/k)` excludes this for heights below an explicit function of `v`; this is the remark at the end of §3.5 of the previous note. It is Conditional on such a bound and has not been carried out; the constants of the known bounds are large.
* *Large height, small scale.* Then `|Δ| ≤ gcd(c, c')` is small compared with `2^β/k`, which is the situation of Corollary 4 with no further structure that I can use. This is the part discussed in §5.

## 4. Evidence

Script `experiments/one_circuit_case.py`, exact integers; default output `experiments/one_circuit_case_results.json`, larger runs with their commands in `experiments/one_circuit_case_runs.txt`.

**All pairs, `S ≤ 18`, every `v` from 1 to `3S + 5` (Computed; command `criterion 18`).** 977,562 ordered pairs of words with different carries, 55,769,652 values of `F`. None satisfies `|F| ≤ gcd(c, c')²`; a fortiori none satisfies Theorem 1. The least value of `|F|/gcd²` is 3,809 (words `(3,2)`, `(2,3)`, `v = 2`). Least value by level, as `log₁₀`, over all `v` and over the two contraction lengths at the sign change of `F` (the least `v` with `F > 0` and the one before it):

| `S` | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `log₁₀ min`, all `v` | 3.58 | 5.25 | 5.75 | 6.10 | 4.35 | 4.24 | 5.48 | 5.43 | 4.40 | 4.33 | 4.29 | 5.51 | 4.42 | 4.36 |
| `log₁₀ min`, sign change | 3.58 | 5.25 | 5.75 | 7.26 | 4.98 | 4.46 | 5.98 | 5.48 | 5.81 | 5.29 | 4.79 | 8.01 | 8.40 | 7.87 |

Only the second row says how close a pair comes to a configuration. For every other `v` the inequality `|F| ≤ gcd²` is impossible for every pair (previous note, §3.2: `F(v + 1) = 4F(v) + 3^v N c`, so `F(v + 1) < 0` gives `|F(v)| > 3^v N c/4` and `F(v) > 0` gives `F(v + 1) > 3^v N c`, while `gcd² ≤ cc'/2 < Nc/2`), and from `S = 8` on the minimum of the first row is attained at `v = 1`, far from the sign change (which lies between `v = 5` and `v = 13` for those pairs), by a pair of small height with a large common divisor (reviewer's computation, `audit/scripts/notes-audit-8/check7_extras.py`); there the value reflects the size of the common divisor and not closeness to a configuration. The second row shows no trend in this range; its least value is the one at `S = 5`.

This search does not use the restriction to two values of `v` nor continued fractions, so in this range it is a second method beside the two of the previous note (which reach `S ≤ 20` and `S ≤ 8300`); it shares the functions that enumerate words and compute carries with the earlier script.

**Partial quotients (Computed; default run and commands `quotients 2001 4000`, `quotients 4001 6000`).** For `3 ≤ a ≤ 6000` and the exponents `β` of the scan of the previous note (23,986 fractions, 66,696,459 partial quotients): the largest partial quotient is 25,200,457 (25 bits; `a = 2683`, `β = 4254`). The last fraction that has a partial quotient above `3^{v_lo} − 3`, `v_lo = max(1, 2β − 3a)`, is `a = 51`, `β = 80`, `v_lo = 7` (partial quotient 2,826). By blocks of 500 values of `a`, the least difference between the bit length of the requirement and the bit length of the largest partial quotient of the fraction:

| `a` | 501–1000 | 1001–1500 | 1501–2000 | 2001–2500 | 2501–3000 | 3001–3500 | 3501–4000 | 4001–4500 | 4501–5000 | 5001–5500 | 5501–6000 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| bits missing | 118 | 252 | 385 | 516 | 655 | 787 | 920 | 1059 | 1191 | 1327 | 1461 |

So `Q` holds on `52 ≤ a ≤ 6000` (Computed), with a deficit that grows like `0.27·a` bits, while the partial quotients themselves stay below 26 bits. The scan of the previous note reaches `a = 20000`; its first filter is a coarser inequality on remainders (`ζ_{n+1} > 3^{v_lo}/(2θ)`, last passed at `a = 75`), and what is sharper there is the exact size test applied to the steps that pass the filter.

**Two-label words, `S ≤ 250` (Computed; command `twolabel 250`).** 5,022,992 ordered pairs `(p, S − p)`, `(p', S − p')`, four contraction lengths around the sign change of `F` each (three for one pair; 20,091,967 tests). None has `|F| ≤ (3^d − 2^d)²`, `d = |p − p'|`, which a configuration needs by Theorem 5. No continued fractions are used; this confirms the scan of the previous note for one family in a range far beyond its cross-check (`a ≤ 18`).

**A relaxed model, `S ≤ 11` (Computed; command `relaxed 11`).** Words with labels `≥ 1` (contractions allowed inside the words), `v ≥ 0`, no parity conditions: the test is that the five numbers `3^v c²/F`, `3^v cc'/F`, `3^v c'²/F`, `4^v cc'/F`, `4^v c'²/F` are integers. 248,906 ordered pairs of words with different nonzero carries (the words `(1, …, 1)` have carry zero and are left out), 9,442,698 values of `F`. Here carries have large common divisors and `|F| ≤ gcd²` occurs 166 times (least ratio 0.13); in this model that inequality is not a necessary condition (carries may be divisible by three), so the number 166 is only a count. The divisibility is tested for all values of `F`: the five numbers are never all integers. So in this range not even the algebraic relaxation has a solution; the absence of configurations at small size is not an effect of the parity conditions alone.

**A random model (Heuristic; command `weight 200`).** For a class with `M` words and a contraction length `v`, the `M(M − 1)` values of `F` are spread over an interval of length about `3^{2S+v}`, and for given `c` the admissible values `Δ²t₀` with `Δt₀ ∣ c` are few. Counting one admissible value for each pair gives the weight `W(S) = Σ_r Σ_v M(M − 1)·3^{−(2S+v)}` (two values of `v` for each `r`): `10^{−5.3}` at `S = 5`, `10^{−17.6}` at `S = 20`, `10^{−84.4}` at `S = 100`, `10^{−167.6}` at `S = 200`, and `10^{−5.24}` in total. The model ignores the pairs of small height, which share one value of `Δ`; it is recorded only to say that the searches found what a random model predicts.

## 5. What is known about `Q`, and why the method of sizes stops here

This section is an assessment. The statements about the literature are from memory; an attempt to check them failed because the sources are outside the network available to this work (MathWorld, Wikipedia, arXiv). A web search summary agreed with the reference D. Ridout, *The p-adic generalization of the Thue–Siegel–Roth theorem*, Mathematika 5 (1958), 40–48, but gave no statement that could be quoted. Item 5 of the previous note and everything below remain Conditional on Ridout's theorem as stated there (§3.5).

* **What is needed.** A configuration has `k|Δ| ≤ c < 3^S = 3^{a−v}` with `v > 0.1699·a − 3.19`, and `2^β > 3^a/3.02`. So it is excluded by any bound of the form `k·|h2^β − k3^a| > 2^{(1−ε)β}` with `ε = 0.169`, valid for coprime `h, k < 3^a` and large `a`.
* **Ineffective.** Ridout's theorem with `α = 1` and the primes 2, 3 gives such a bound for every `ε > 0`, up to a factor `k^ε` and for all but finitely many `(h, k, a, β)` (proof of Proposition 4 of the previous note). By the identity in the proof of Corollary 4 the partial quotients of `3^a/2^β` are then at most about `3^{2εa}`, so `Q(a₀)` holds for some `a₀`, which the theorem does not provide. Two steps are needed for this passage and are not in the previous note, which treats only `h, k` prime to six: a convergent `p_n/q_n` may have `q_n` even or `p_n` divisible by three, and after cancelling the powers of two and three common to `p_n 2^β` and `q_n 3^a` the statement gives the same bound; and the finitely many exceptions of the theorem are values of the fraction `q_n 3^a/(p_n 2^β) ≠ 1`, each of which fixes `|θ − p_n/q_n|/θ`, hence bounds `q_n` and `p_n`, hence leaves finitely many `θ = 3^a/2^β`. Both steps were pointed out and checked by the reviewer (finding 8) and re-derived by me; like the rest of this paragraph they are Conditional on Ridout's theorem.
* **Effective.** Mahler's theorem on the fractional parts of `(3/2)^n` (K. Mahler, 1957; ineffective, a consequence of Ridout's theorem) is the instance `k = 1`, `β = a = n` of the same inequality: `|h2^n − 3^n| > 2^{(1−ε)n}` for `n > n₀(ε)`. The strongest effective result I know of for that instance is the bound `> 0.5803^n` for the distance from `(3/2)^n` to the nearest integer, `n` above an effectively computable bound (W. Zudilin, *A new lower bound for `‖(3/2)^k‖`*, J. Théor. Nombres Bordeaux 19 (2007), 311–323, by Padé approximation; the value `0.5803` and the reference were confirmed by two search summaries of the paper's abstract and first page, the paper itself was not opened). That is `ε ≈ 0.79`, and only for `k = 1`. Earlier effective bounds are weaker: according to the same summaries, the constants `0.5769` and `0.5770` preceded it, and the first effective estimate (Baker and Coates 1975, by p-adic linear forms in logarithms) has a constant very close to `1/2`. Which author obtained which constant was not confirmed. Here `ε = 0.169` is needed for all `k < 3^S`. Lower bounds for linear forms in logarithms give an effective statement only when the height of `h/k` is small compared with `v` (§3).
* **Conjectural.** The abc conjecture with exponent `1 + ε`, applied to `h2^β = k3^a + Δ` with radical at most `6hk|Δ| < 6·9^S`, gives `v < 2εS + O(1)` (by Theorem 3, `h2^β > (3^v k − 1)·h|Δ|`, so `3^v·hk|Δ|` is at most about `K_ε(6hk|Δ|)^{1+ε}` and `hk|Δ| < 9^S` enters with the exponent `ε` only); this contradicts `v > 0.2047·S − 3.85` for large `S` when `ε < 0.1`. An explicit form of the conjecture with exponent `7/4` (that is `ε = 3/4`) would only give `v < 1.5·S + O(1)`, which is weaker than the bound `v < 1.4095·S + 1.63` of the previous note and so is no restriction.

So a proof that no configuration exists, if it uses only the sizes of `c, c'` and the convergent property, has to contain an effective bound of the above kind. An argument that avoids this has to use the arithmetic of the two carries: by Proposition 2 the question is whether an integer `F = Δ²t₀` with `|F| ≤ g²` can have residues modulo `2^β` and modulo `3^a` that are both carries of the class. Theorem 5 and Corollary 6 are first steps of this kind; they exclude only special pairs.

## 6. Reproduction

    python3 experiments/one_circuit_case.py > reproduced.json        # under a minute
    diff -u experiments/one_circuit_case_results.json reproduced.json
    python3 experiments/one_circuit_case.py criterion 18
    python3 experiments/one_circuit_case.py relaxed 11
    python3 experiments/one_circuit_case.py twolabel 250
    python3 experiments/one_circuit_case.py quotients 2001 4000
    python3 experiments/one_circuit_case.py quotients 4001 6000
    python3 experiments/one_circuit_case.py weight 200

Lean: `lean/ColoredCarry/TwoCopies.lean`, sections "One circuit per copy: the criterion without valleys", "One circuit per copy: the quality of the approximation", "The common divisor of two carries of one class". Build and audit commands as in [FORMALIZATION.md](FORMALIZATION.md).

Independent review: [audit/notes-audit-8.md](audit/notes-audit-8.md) (twelve findings, all resolved in this text; the reviewer recomputed every number of §0 and §4 with own scripts, did not build Lean and did not consult the literature of §5 beyond one search summary).

## 7. Open

1. Decide the question (item 13). By Theorem 1 it is: are there words `w ≠ w'` of one class and `v ≥ 1` with `2^β c' − 3^a c ∣ c²`?
2. Check Ridout's theorem and the cited results on `(3/2)^n` against sources.
3. Formalize Corollary 4 (it needs the identity `|q_n θ − p_n| = 1/(q_n ζ_{n+1} + q_{n−1})` for `Real.convergent`).
4. Carry out the small-height regime of §3 with an explicit bound for linear forms in logarithms, and determine the height below which it applies.
5. Two-label words: the condition is `F ∣ (3^d − 2^d)²` with all quantities explicit. Decide this family; it is the smallest case in which the arithmetic of §3 is completely explicit.
6. Find a property of the residues of Proposition 2 that excludes more than Corollary 6. The remark after Proposition 2 (outer labels as valuations of `F + 3^{a+S−1}` and `F + 2^{β+S+r−2}`) is a starting point; it is not in Lean.
