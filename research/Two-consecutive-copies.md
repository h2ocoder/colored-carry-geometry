# Two consecutive copies of one paired record

18 December 2026. Exploratory work on one question; it continues [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md), [Logarithmic-projective-gap.md](Logarithmic-projective-gap.md) and [Repeat-compressed-projective-windows.md](Repeat-compressed-projective-windows.md). The question is not settled here. No statement about cycles or divergence of the Collatz map is made.

**Question.** Under the single-even-run hypotheses, three consecutive copies of one paired projective record at three different starting valleys are impossible (`SparseCarry.no_three_consecutive_copies`). Can a record occur *twice* in a row at different starting valleys? No example is known and no proof of impossibility is known.

**Status labels** used below. As in [INVENTORY.md](INVENTORY.md) §2: *Verified* (a Lean theorem of this repository, named), *Paper-only* (a complete elementary proof written here, not in Lean), *Conditional* (depends on an external theorem that was not checked against its source). Two further labels are used only in this note: *Computed* (an exact finite computation by a script of this repository, not kernel-checked; evidence for the stated finite range only; in the classes of the inventory this is Conditional on the computation) and *Heuristic* (no proof).

## 0. Results

| # | Statement | Status |
|---|---|---|
| 1 | For a window of `b ≥ 1` circuits, two consecutive copies at different valleys force `Δ ∣ G` for an explicit determinant `Δ = hQ − kP`; the first valleys of the copies are `k²t, hkt, h²t`, `t = G/Δ` (§1) | Verified: `TwoCopies.two_copies_determinant` |
| 2 | Converse: if `Δ ∣ G` the configuration exists (§2) | Verified for `b = 1` (`one_circuit_two_copies_exist`); Paper-only for `b ≥ 2` |
| 3 | One circuit per copy: `c'/c` is a convergent of the continued fraction of `3^{S+v}/2^{S+r+2v}`, for orbits of positive and of negative integers (§3.3) | Verified: `TwoCopies.one_circuit_convergent` |
| 4 | One circuit per copy: no configuration exists with `S ≤ 8300`, in positive or negative integers (§3.4) | Computed (uses 1, 3 and the Paper-only bound `v < 1.4095·S + 1.63` of §3.3) |
| 5 | One circuit per copy: only finitely many configurations exist at all (§3.5) | Conditional on Ridout's theorem; ineffective |
| 6 | Pairs of words with one carry ratio are closed under concatenation and under merging of adjacent labels; the merge identity `C_{p+q−1} = C_q A⁻¹ C_p` (§4) | Verified: `runMap_merge`, `carry_merge`, `ratio_append`, `ratio_merge` |
| 7 | For `S ≤ 16`, 38 of the 39 carry ratios shared by several pairs of words are generated from one pair by these two operations; the remaining one is explained by a second identity (§4) | Computed |
| 8 | Windows of two, three or four circuits in the ranges of §5.3: no configuration, and no window there passes the size conditions of §1.2 | Computed (uses 1, 11 and the Paper-only range of total contraction of §5.1) |
| 9 | All but finitely many configurations, with any number of circuits, contain a valley of size at most `4bhk(2hQ)^ε` (§5.2) | Conditional on Ridout's theorem; ineffective |
| 10 | Long windows can pass every size condition: explicit windows of 38 circuits (negative integers) and of 73 and 89 circuits (positive integers) fail only the divisibility `Δ ∣ G` (§5.4) | Computed (three examples) |
| 11 | Size conditions: the valley after circuit `i < b` is a nonzero multiple of `3^{v_i} k` (§1.2) | Verified: `TwoCopies.two_copies_valley_dvd`, `two_copies_size` |
| 12 | Reduced form of a configuration (§1.2); `h/k` is a convergent of `P/Q` whenever `|t| > 2Ω(0)` (§5.1) | Paper-only |
| 13 | A general exclusion is a twisted form of the cycle equation, with the same kind of difficulty (§1.3, §5.4) | Heuristic |

Item 1 for `b = 1` is Section 2 of [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md), now a Lean theorem and extended to negative integers. The extension to several circuits per copy, the convergent criterion (3), the merge identity (6) and the size conditions (11) are new here. Item 4 replaces the exhaustive check `S ≤ 20` of that note. Item 5 removes the bounded-budget hypothesis of [Repeat-compressed-projective-windows.md](Repeat-compressed-projective-windows.md) §3 in the case of one circuit per copy.

## 1. The determinant criterion for a window of circuits

### 1.1 Setting

Normalized coordinates `x = (n − 1)/6`. A complete run of `a` odd steps and one even step is `C_a(x) = (3^a x + 3^{a−1} − 2^{a−1})/2^{a+1}`; `A = C_1`, `A(x) = 3x/4`. An expanding word `w` (labels `≥ 2`) with `S` odd steps and `r` labels has the map `(Nx + c)/D`, `N = 3^S`, `D = 2^K`, `K = S + r`, with `c` odd, prime to three, `c ≡ −D (mod 3)` and `(N − D)/3 < c ≤ N − D`.

A *circuit* is an expanding word followed by a maximal contraction `A^v`, `v ≥ 1`: valley `y`, peak `z`, next valley `y'`, with `Dz = Ny + c` and `4^v y' = 3^v z`. The Lean model is `SparseCarry.Circuit` (fields: the word is nonempty with labels `≥ 2`, `v ≥ 1`, `y ≠ 0`, `y'` odd, and the two equations). Integers of either sign are allowed. The paired record of a circuit is the pair `(valleyCoord, peakCoord) = (y(N − D)/c, −z(N − D)/c − 1)`.

A *window* is a sequence of `b ≥ 1` consecutive circuits with data `(S_i, K_i, c_i, v_i)`, `i < b`. Put

    P = ∏ 3^(S_i + v_i),      Q = ∏ 2^(K_i + 2 v_i),
    C = Σ_i c_i · 3^(v_i + Σ_{j>i} (S_j + v_j)) · 2^(Σ_{j<i} (K_j + 2 v_j)).

The valleys satisfy `Q y_b = P y_0 + C` (Verified: `TwoCopies.window_affine`; `P, Q, C` are `winP, winQ, winC`).

*Two consecutive copies* means `2b` consecutive circuits such that circuit `i` and circuit `i + b` have the same paired record for all `i < b`, and `y_b ≠ y_0`.

### 1.2 Theorem

**Theorem 1 (Verified: `TwoCopies.two_copies_determinant`).** In a configuration of two consecutive copies of a window of `b` circuits there are coprime integers `h, k ≥ 5`, prime to six, with `1/3 < h/k < 3`, and an integer `t`, such that with `Δ = hQ − kP`:

1. circuits `i` and `i + b` have the same clocks `S_i, r_i, v_i`, and `k c_{i+b} = h c_i`, `k y_{i+b} = h y_i`;
2. `y_0 = k² t`, `y_b = hk t`, `y_{2b} = h² t`;
3. `C = kΔt`, and the window carry of the second copy is `hΔt`;
4. `t` is odd and `t = 3^{v_{b−1}} t₀` with `t₀ ≡ 2 (mod 3)`.

Proof (as formalized). Part 1 is `PairedContent.paired_window_content` with the common scale `λ = h/k`. The second copy has the same `P` and `Q`, and carry `λC`. From `Q y_b = P y_0 + C` and `k y_b = h y_0`: `Δ y_0 = kC`. Each `c_i` is divisible by `k`, so `C = kG` and `Δ y_0 = k²G`. `Δ` is prime to `k` because `Q` is a power of two and `gcd(h, k) = 1`; `Δ ≠ 0` because `C > 0`. Hence `Δ ∣ G`, `t = G/Δ`, `y_0 = k²t`; then `y_b = λy_0` and `y_{2b} = λy_b`. The last valley is odd, so `t` is odd. The last peak `z` satisfies `4^v h² t = 3^v z` with `v = v_{b−1}` and `z ≡ 2 (mod 3)` (`three_dvd_peak_add_one`: the last label of an expanding word is at least two), which gives part 4. ∎

Remarks (Paper-only, each one line, except where a Lean name is given).

* `gcd(Δ, 6hk) = 1`: `hQ` is prime to `3` and to `k`, `kP` is odd and prime to `h`.
* The sign of `Δ` is the sign of the valleys: `C > 0` and `C = kΔt`. For orbits of positive integers `Δ > 0` and `t₀ ≥ 5` (`t₀` is odd and `≡ 2 mod 3`, so `t₀ ≡ 5 mod 6`). For orbits of negative integers `Δ < 0` and `t₀ ≤ −1`.
* *Reduced form.* The valley after a contraction of length `v` is divisible by `3^v` (from `4^v y' = 3^v z`), and `k ∣ y_i` for `i ≤ b`. So `y_i = 3^{v_{i−1}} k u_i` and `y_{i+b} = 3^{v_{i−1}} h u_i` for `0 < i ≤ b`, with integers `u_i ≠ 0` (Verified: `TwoCopies.two_copies_valley_dvd`, `two_copies_size`). Put `u_0 = k t₀`, `u_b = h t₀`, `v_{−1} = v_{b−1}` and `g_i = c_i/k`. Dividing the expansion equations by `k`:

      2^(K_i + 2 v_i) · u_{i+1} = 3^(S_i + v_{i−1}) · u_i + g_i        (0 ≤ i < b),        u_b / u_0 = h/k.

  For `b = 1` this is `g = Δt₀`.
* *Size conditions.* Consequently `|y_i| ≥ 3^{v_{i−1}} k` for `0 < i < b` (Verified: `two_copies_size`) and, by part 4 of Theorem 1, `|y_0| ≥ t_min · 3^{v_{b−1}} k²`, with `t_min = 5` for positive and `1` for negative orbits. For given words and contraction lengths the point `y_0 = k²G/Δ` and its orbit are determined as rational numbers; these inequalities are necessary conditions on them, and `Δ ∣ G` is the remaining condition (§2).
* The three starting valleys are in geometric progression, `y_0 y_{2b} = y_b²`.
* The hypotheses of Theorem 1 are not known to be satisfiable. The theorem is a necessary condition.

### 1.3 A twisted cycle equation

Let `Ω(x) = (Px + C)/Q` be the map of the first copy and `S_λ(x) = λx`. A pair of words `(w, w')` of one clock class has carry ratio `λ` exactly when the map of `w'` is `S_λ ∘ M_w ∘ S_λ⁻¹`, and `S_λ` commutes with `A`. So the map of the second copy is `S_λ Ω S_λ⁻¹`, and a configuration is a point with

    Ω(y_0) = λ y_0,

a fixed point of `S_λ⁻¹ ∘ Ω`, whose `Ω`-orbit consists of multiples of `k`. Explicitly `y_0 = k²G/(hQ − kP)`. For `λ = 1` this is the cycle equation `y_0 = C/(Q − P)` of the window. The two-copy question is the same equation with the slope `P/Q` compared to a rational `λ ≠ 1` of unbounded height instead of `1`, and with the additional requirement that the words with carries `λc_i` exist.

## 2. The converse

**Proposition 2.** Let two sequences of expanding words `w_i, w'_i` (`i < b`) have the same clocks, `k c'_i = h c_i` with coprime `h ≠ k`, and let `v_i ≥ 1`. If `Δ = hQ − kP` divides `G = C/k`, then with `t = G/Δ` the valley `y_0 = k²t` starts `2b` circuits (words `w_0, …, w_{b−1}, w'_0, …, w'_{b−1}`, contractions `v_i` twice) that satisfy all conditions of the model, and circuits `i`, `i + b` have the same paired record.

Status: Verified for `b = 1` (`TwoCopies.one_circuit_two_copies_exist`, with the explicit endpoints of §3.1; the Lean hypothesis is `c = kΔt₀`, `c' = hΔt₀`, which is `Δ ∣ G` because `G = 3^v c/k` and `Δ` is prime to three). Paper-only for `b ≥ 2`:

Proof. `h` and `k` are odd because they divide odd carries; so `Δ` is odd, in particular nonzero, and `t ≠ 0` because `G > 0`. By the fixed-point equation `y_b = hkt` and then `y_{2b} = h²t`, both integers, and `y_b ≠ y_0` because `h ≠ k`. All intermediate valleys and peaks are rationals whose denominators are powers of two, since `y_0` is an integer. If a valley `y = m/2^e` had `e ≥ 1`, the next peak `(Nm + c2^e)/(2^e D)` would have an odd numerator, and a contraction only multiplies the denominator by a power of two; by induction every later point would be a non-integer. As `y_b` and `y_{2b}` are integers, every valley and peak is an integer. (The same descent inside a word gives every complete run.) A valley that starts an expansion is odd because `Ny + c` is even and `c` is odd; the last valley `h²t` is odd because `G ≡ g_0 (mod 2)` is odd and `Δ` and `h` are odd. So every valley is odd, in particular nonzero, which are the two remaining conditions of the model. The records agree because the second copy is `λ` times the first. ∎

So in the model the criterion `Δ ∣ G` is exact: a search that tests it decides the question in its range. The model does not include the conditions outside the window (the first valley must be preceded by a contraction; this holds automatically, since `3^{v_{b−1}} ∣ t ∣ y_0`).

## 3. One circuit per copy

### 3.1 Formulas

For `b = 1` write `S, r, v` for the clocks, `c = kg`, `c' = hg`, `a = S + v`, `β = S + r + 2v`, `Δ = h2^β − k3^a`. Theorem 1 becomes (Verified: `TwoCopies.one_circuit_two_copies`):

    c = kΔt₀,   c' = hΔt₀,
    valleys 3^v k² t₀, 3^v hk t₀, 3^v h² t₀;   peaks 4^v hk t₀, 4^v h² t₀,

`t₀` odd, `t₀ ≡ 2 (mod 3)`. This is Section 2 of [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md) (there `g = Δt`, `0 < Δ ≤ g/5` for positive integers), now also for negative integers, where the condition is `Δ < 0`, `|Δ| ≤ g`.

### 3.2 At most one contraction length for each sign (Paper-only)

For an ordered pair of carries put `Δ(v) = 4^v Dh − 3^v Nk`. Then `Δ(v + 1) = 3Δ(v) + 4^v Dh`, so the sign changes once, from negative to positive, at the least `v*` with `Δ(v*) > 0`.

* Positive integers: only `v = v*` can have `Δ ≤ g` (previous note: for `v > v*`, `Δ(v) > 4^{v−1}Dh > 3^{v−1}Nk ≥ N > g`).
* Negative integers: only `v = v* − 1` can have `|Δ| ≤ g`. Indeed if `Δ(v + 1) < 0` then `4^v Dh < (3/4)·3^v Nk`, so `|Δ(v)| > 3^v Nk/4 ≥ 15N/4 > g`.

### 3.3 Legendre's criterion

**Theorem 3 (Verified: `TwoCopies.one_circuit_approx`, `one_circuit_convergent`).** In a configuration with one circuit per copy, `2k|Δ| < 2^β`, that is

    | 3^a / 2^β − h/k | < 1/(2k²),

and therefore `h/k = c'/c` is a convergent of the continued fraction of `3^a/2^β` (Legendre's theorem, `Real.exists_rat_eq_convergent` in Mathlib). No sign assumption.

Proof (as formalized). `k|Δ| ≤ k|Δ||t₀| = c ≤ N − D < N` and likewise `h|Δ| < N`. If `Δ > 0` then `k·3^v N ≤ h·2^β`, so `h·2k|Δ| < 2kN ≤ k·3^v N ≤ h·2^β`. If `Δ < 0` then `h·2^β = k·3^v N − |Δ| > 3kN − N ≥ 2kN > h·2k|Δ|`. ∎

Sharper form (Paper-only; superseded by the Verified inequality `(3^v k|t₀| − 1)|Δ| < 2^β`, `TwoCopies.one_circuit_quality`, see [One-circuit-case.md](One-circuit-case.md) §2): with `θ = 3^a/2^β`, from `max(h, k)·|Δ|·|t₀| ≤ N − D < 2^β θ/3^v`,

    |θ − h/k| < θ / (3^v · max(h, k) · k · |t₀|).

If `h/k = p_n/q_n` then `|θ − p_n/q_n| > 1/(q_n(q_{n+1} + q_n))`, so the next partial quotient satisfies `a_{n+1} > 3^v|t₀|/3.02 − 2` (use `θ < 3.02` and `max(h, k) ≥ k`).

The contraction length is large (Paper-only). Labels `≥ 2` give `S ≥ 2r`, so `N/D ≥ (9/8)^{S/2}`; and `3^a/2^β = (N/D)(3/4)^v < 3 + 1/50`. Hence

    v > 0.2047·S − 3.85,      and also      v < 1.4095·S + 1.63

(the second from `N/D ≤ (3/2)^S/2` and `θ > 1/3 − 1/50`). So a configuration needs a partial quotient of `3^a/2^β` of size at least about `3^{0.2S}`, at a convergent with denominator below `3^S`. For given `a` there are at most four exponents `β` with `1/4 < 3^a/2^β < 4`, and `v ≥ max(1, 2β − 3a)`.

### 3.4 Exact search (Computed)

`experiments/two_copies_one_circuit.py`. Exact integers.

*All pairs, `S ≤ 20`.* 10,945 expanding words, 6,325,776 ordered pairs of distinct carries of one class (the counts of the previous note). At the only possible `v` for each sign: no positive determinant with `Δ ≤ g` and no negative one with `|Δ| ≤ g`. The smallest values of `|Δ|/g` are 3,809 (positive, `(3,2)/(2,3)`, `v = 2`) and 10,165 (negative, same pair, `v = 1`). The negative case is new.

*Continued fractions, `a = S + v ≤ 20000`.* For every `a` and every `β` with `1/4 < 3^a/2^β < 4` the script runs Euclid's algorithm on `(3^a, 2^β)`. For the convergent `p_n/q_n` the remainders satisfy `q_n 3^a − p_n 2^β = (−1)^n r_{n+2}` and `q_n r_{n+1} + q_{n−1} r_{n+2} = 2^β`, so `|Δ| = r_{n+2}` and `k > 2^β/(2r_{n+1})` are known without computing the convergent; a configuration needs `2^β r_{n+2} < 2·3^{a − v_lo} r_{n+1}`. Convergents passing this test are computed and tested exactly: `h, k ≥ 5` prime to six, `1/3 < h/k < 3`, then for each admissible `v` the size condition `max(h, k)|Δ|·t_min ≤ N − D` (`t_min = 5` if `Δ > 0`, `1` if `Δ < 0`), then for each `t₀ ≡ 5 (mod 6)` in range the two numbers `k|Δ||t₀|`, `h|Δ||t₀|` are decoded as carries of the class `(S, r)` (the decoder recovers the first label from `v_2(3^{S−1} − c)`; it is tested against all words with `S ≤ 14`).

| range of `a` | fractions | Euclid steps | pass remainder test | admissible `h/k` | pass size test | first number is a carry | configurations |
|---|---|---|---|---|---|---|---|
| 3 – 3000 | 11,986 | 16,684,589 | 1,218 | 119 | 17 | 0 | 0 |
| 3001 – 13900 | 43,600 | 341,183,659 | 0 | 0 | 0 | 0 | 0 |
| 13901 – 17500 | 14,400 | 209,347,289 | 0 | 0 | 0 | 0 | 0 |
| 17501 – 20000 | 10,000 | 173,586,186 | 0 | 0 | 0 | 0 | 0 |

The column "pass remainder test" counts Euclid steps and includes degenerate ones (the first two steps and the terminal step with `Δ = 0`), which the next column removes. The 17 triples `(h/k, S, v)` that pass the size test all have `a ≤ 28`; for six of them some `t₀` is in range (eight values in all) and they are rejected only because the number `k|Δ||t₀|` is not a carry of the class; one has `Δ > 0` (`a = 19`, `β = 29`, `S = 18`, `r = 9`, `v = 1`, `h/k = 22407617/10350509`, `Δ = 1`; the only admissible `t₀` is 11 and `k·11` is not a carry). For `29 ≤ a ≤ 20000` no convergent passes the size test. The coarser remainder test is still passed by 486 convergents with `29 ≤ a ≤ 75` (42 of them with admissible `h/k`, the last at `a = 55`) and by none with `76 ≤ a ≤ 20000`; there it fails by a margin that grows with `a`: at least 9 bits for `101 ≤ a ≤ 150`, 85 bits for `401 ≤ a ≤ 3000` and 781 bits for `a > 3000` (the margin is a difference of bit lengths, so the inequality fails by a factor of about `2^margin`).

Cross-check without continued fractions: for `a ≤ 18`, every denominator `k < 3^{a − v_lo}` with the nearest numerator gives the same two triples that pass the size test (`a = 10` and `a = 18`); the default run repeats this for `a ≤ 13`.

*Conclusion (Computed, using Theorems 1 and 3 and the Paper-only bound for `v`).* Every configuration with one circuit per copy has `S + v > 20000`, hence `S > 8300` by the upper bound `v < 1.4095·S + 1.63` of §3.3. **No pair of expanding words with `S ≤ 8300` gives two consecutive copies of a one-circuit record, in positive or in negative integers.**

### 3.5 Finiteness (Conditional)

**External input (not checked against the source).** Ridout's theorem in its usual form: for a real algebraic number `α`, a finite set `T` of primes and `ε > 0`, the inequality

    |α − p/q| · ∏_{ℓ ∈ T} |p|_ℓ |q|_ℓ < max(|p|, |q|)^(−2−ε)

has only finitely many solutions in coprime integers `p, q`. References to be checked: D. Ridout, *Rational approximations to algebraic numbers*, Mathematika 4 (1957), 125–131, and *The p-adic generalization of the Thue–Siegel–Roth theorem*, Mathematika 5 (1958), 40–48; it is also a case of the p-adic Subspace Theorem (H. P. Schlickewei, 1977), see Yu. Bilu, *The many faces of the Subspace Theorem*, Séminaire Bourbaki 967 (2006/07). The statement above was written from memory of the standard formulation. The theorem is ineffective.

**Proposition 4 (Conditional on this statement).** There are only finitely many configurations with one circuit per copy (all words, all `v`, both signs).

Proof. Take `α = 1`, `T = {2, 3}`, `p = k3^a`, `q = h2^β`; they are coprime. Then `|1 − p/q| = |Δ|/(h2^β)` and `|p|_3 |q|_2 = 3^{−a}2^{−β}`, so the left side is `|Δ|/(h·2^{2β}·3^a) < 3^{−v} q^{−2}`, using `h|Δ| < N = 3^{a−v}`. By Theorem 3, `max(p, q) < 1.06·q`, and `q = h2^β < 3^{2S + v + 1.06}`. With `ε = 1/20` the inequality of the theorem holds as soon as `0.95·v > 0.1·S + 0.17`, which follows from `v > 0.2047·S − 3.85` for `S ≥ 41`. So only finitely many `(p, q)`, hence finitely many `(h, k, a, β)`, occur with `S ≥ 41`. For each of them, and for each of the finitely many clock classes with `S ≤ 40`, there are finitely many `v` and `t₀` (`|t₀| < 3^S`), and the two words are determined by their carries (`SparseCarry.carry_injective`). ∎

This does not bound the size of a configuration; the search of §3.4 does not combine with it into a proof that none exists.

For a *fixed* ratio `h/k` an effective bound is available in principle from lower bounds for linear forms in the three logarithms `log 2, log 3, log(h/k)`; this has not been carried out.

## 4. Carry ratios shared by several pairs of words

A window with different word pairs in different circuits needs pairs with the same ratio `c'/c`.

**Merge identity (Verified: `TwoCopies.runMap_merge`, `carry_merge`).** `C_{p+q−1} = C_q ∘ A⁻¹ ∘ C_p` for `p, q ≥ 1`. For words `U = u·[p]`, `V = [q]·v` let `U ⋄ V = u·[p + q − 1]·v`. Then

    12 c(U ⋄ V) = 4 N_V c_U + 3 D_U c_V,

beside the composition law `c(UV) = N_V c_U + D_U c_V`.

**Closure (Verified: `ratio_append`, `ratio_merge`).** If `(U, U')` and `(V, V')` are pairs of words with the same clocks and `k c_{U'} = h c_U`, `k c_{V'} = h c_V`, then `(UV, U'V')` and `(U ⋄ V, U' ⋄ V')` have the same property. In the language of §1.3 the pairs with ratio `λ` are those conjugated by `S_λ`, and `S_λ` commutes with `A⁻¹`.

**Census (Computed, `experiments/two_copies_windows.py`).** For `S ≤ 16` there are 75,886 unordered pairs of distinct carries of one class and 75,802 distinct reduced ratios. 39 ratios occur for at least two pairs (34 for three pairs, 3 for four, 1 for seven, 1 for two). For 38 of them exactly one pair is not a concatenation or a merge of two pairs with the same ratio. The shared ratio of least height is `67/61`, generated by `(C_3C_2, C_2C_3)`: its seven pairs are `(3,2)/(2,3)`, `(3,4,2)/(2,4,3)`, `(3,2,3,2)/(2,3,2,3)`, `(3,4,4,2)/(2,4,4,3)`, `(3,4,2,3,2)/(2,4,3,2,3)`, `(3,2,3,4,2)/(2,3,2,4,3)`, `(3,2,3,2,3,2)/(2,3,2,3,2,3)`.

The remaining ratio `34147/31555` has the two pairs `(U⋄U·U, U·U⋄U)` for `U = (3,2)` and `U = (2,3)`. Explanation (Paper-only): for any word `U` with coefficients `N, D`, `c(U⋄U) = (N/3 + D/4)c_U`, hence

    c(U·U⋄U) / c(U⋄U·U) = (4N² + 4ND + 3D²) / (4N² + 3ND + 3D²),

which depends only on the clock class of `U`. For `N = 243`, `D = 128` this is `34147/31555`.

No other source of shared ratios was seen for `S ≤ 16`. Whether shared ratios always arise in these two ways is not known.

## 5. Windows of several circuits

### 5.1 Distortion and the admissible total contraction (Paper-only)

Each circuit multiplies the valley by `θ_i(1 + c_i/(N_i y_i))`, `θ_i = 3^{S_i+v_i}/2^{K_i+2v_i}`. With `θ = P/Q`:

    λ/θ = ∏_{i<b} (1 + c_i/(N_i y_i)),      0 < c_i/N_i < 1.

Hence `|1 − θ/λ| < Σ_i 1/|y_i|` for positive valleys, and `|1 − θ/λ| ≤ 2Σ_i 1/|y_i|` for negative valleys when the sum is at most `1/2`. With the crude bounds `|y_0| ≥ 3k² ≥ 75` and `|y_i| ≥ k ≥ 5`:

    positive:  1 > θ/λ > [ (76/75)·(6/5)^(b−1) ]⁻¹,       negative:  1 > λ/θ > (74/75)·(4/5)^(b−1).

`Δ` depends only on the total `V = Σ v_i`, and `θ` is multiplied by `3/4` when `V` increases by one. If `V*` is the least `V` with `Δ > 0`, a positive configuration has `V ∈ {V*}` for `b = 2` and `V ∈ {V*, V* + 1}` for `b = 3, 4`; a negative one has `V = V* − 1` for `b = 2`, `V ∈ {V* − 1, V* − 2}` for `b = 3` and `V ∈ {V* − 1, V* − 2, V* − 3}` for `b = 4`. The search tests these values of `V` (and more) with all compositions of `V` into `b` parts. The crude bounds are weaker than the size conditions of §1.2 (`|y_i| ≥ 3k ≥ 15`, and `|y_0| ≥ 375` for positive valleys); with those, a positive configuration has `V = V*` for `b ≤ 5` and a negative one `V = V* − 1` for `b ≤ 4`. The larger range is kept in the script.

Legendre's criterion extends only to windows without a deep valley. Write `Ω(x) = θx + τ`, `τ = Ω(0) = C/Q = Σ_i (c_i/N_i)·∏_{j ≥ i} θ_j`. The fixed-point equation gives `|λ − θ| = τ/(k²|t|)`. So if `|t| > 2τ` then `|P/Q − h/k| < 1/(2k²)` and `h/k` is a convergent of `P/Q`, as in Theorem 3 (for `b = 1` the hypothesis always holds). `τ` is large exactly when the window ends with a strongly expanding stretch, that is, when it climbs to `y_b` from a much smaller valley. In general `|θ − λ|` is only of size `λ·Σ 1/|y_i|`, and by the size conditions an intermediate valley can be as small as `3k`.

### 5.2 A small valley is necessary (Conditional)

**Proposition 5 (Conditional on the statement of §3.5).** For every `ε > 0`, all but finitely many configurations (any `b`, both signs) satisfy

    Σ_{i<b} 1/|y_i| ≥ (4hk)⁻¹ (2hQ)^(−ε),      hence      min_{i<b} |y_i| ≤ 4bhk·(2hQ)^ε.

Proof. Apply the theorem to `p = kP`, `q = hQ`, `α = 1`, `T = {2, 3}`: `|1 − θ/λ| = |Δ|/(hQ)` and `|p|_3|q|_2 = 1/(PQ)`. Outside a finite set of `(h, k, P, Q)` therefore `|1 − θ/λ| ≥ PQ·max(kP, hQ)^{−2−ε} = min(θ/λ, λ/θ)·(hk)⁻¹·max(kP, hQ)^{−ε}`. If `Σ 1/|y_i| > 1/2` there is nothing to prove. Otherwise `min(θ/λ, λ/θ) ≥ 1/2`, `max(kP, hQ) ≤ 2hQ`, and §5.1 gives the bound. For given `(h, k, P, Q)` there are finitely many windows with these totals, the second words are determined by their carries, and `t = G/Δ` is determined. ∎

For `b = 1` this is Proposition 4, because `|y_0| = 3^v k²|t₀|` and `3^v` grows like a power of `Q`. For `b ≥ 2` it is only a constraint: the window must come down to a valley `y_i = k u_i` with `|u_i| ≤ 4bh(2hQ)^ε`, while it starts at `k²t`. Compare [Repeat-compressed-projective-windows.md](Repeat-compressed-projective-windows.md) §4, which obtains finiteness of the initial states under a bounded repeat-compressed budget; here no budget is assumed and the conclusion is weaker.

### 5.3 Bounded searches (Computed)

`experiments/two_copies_windows.py`. A *type* is `(S, K, g)` for an ordered pair of carries `(kg, hg)`. `same`: every circuit of the window uses the same ordered pair of words (all ordered pairs with `S ≤ S_max`). `mixed`: the circuits use pairs with one shared ratio (table of §4 for `S ≤ S_max`), not all equal; both orientations `h/k` and `k/h`. For every sequence of types and every admissible `(v_0, …, v_{b−1})` the script computes `Δ` and `G` and tests `Δ ∣ G`. It also counts three necessary conditions on the rational fixed point: (a) `|Δ| ≤ G`, that is `|t| ≥ 1`; (b) among the windows passing (a), those whose rational valleys all have absolute value at least `k`; (c) the size conditions of §1.2, which imply (a) and (b). The range of `V` is the one of §5.1, which is proved necessary for a configuration, not for (a) or (b): the counts (a) and (b) refer to the tested range.

| search | sequences of types | windows `(types, v)` | (a) | (b) | (c) | `Δ ∣ G` | smallest `|Δ|/G` |
|---|---|---|---|---|---|---|---|
| same, `b = 2`, `S ≤ 18` | 977,562 | 89,946,020 | 0 | 0 | 0 | 0 | 12.90 |
| same, `b = 3`, `S ≤ 14` | 23,616 | 32,542,272 | 0 | 0 | 0 | 0 | 8.29 |
| same, `b = 4`, `S ≤ 12` | 3,654 | 77,720,965 | 0 | 0 | 0 | 0 | 5.68 |
| mixed, `b = 2`, `S ≤ 16` | 568 | 33,904 | 0 | 0 | 0 | 0 | 7.84 |
| mixed, `b = 3`, `S ≤ 18` | 9,504 | 13,486,272 | 1,173 | 0 | 0 | 0 | 0.225 |
| mixed, `b = 3`, `S ≤ 20` | 25,356 | 45,045,360 | 3,332 | 0 | 0 | 0 | 0.225 |
| mixed, `b = 4`, `S ≤ 14` | 4,480 | 60,868,570 | 4,628 | 42 | 0 | 0 | 0.153 |
| mixed, `b = 4`, `S ≤ 16` | 11,632 | 254,046,700 | 13,394 | 59 | 0 | 0 | 0.076 |

No configuration was found, and no window in these ranges passes the size conditions (c). (`S ≤ S_max` bounds each circuit, not the window.) Coverage: `mixed` skips the windows that use one pair of words in every circuit; those are covered only by the `same` rows, that is for `S ≤ 18`, `14`, `12` when `b = 2`, `3`, `4`. The algebra of the criterion is checked on 3,000 random rational windows (fixed point, proportionality of the second copy, distortion product), and the merge identity on 2,916 pairs of words.

### 5.4 What the searches show, and what they do not

* *One circuit per copy.* For `S ≤ 20` the determinant is never within a factor 3,800 of the bound, and for `29 ≤ S + v ≤ 20000` no convergent passes the size test (from `S + v = 76` on, not even the coarse remainder test). In that range the obstruction is archimedean (Theorem 3); for `S + v ≤ 28` six approximations are of the right size and are excluded only by the decoding of the carries (§3.4).
* *Short windows.* For three and four circuits some windows satisfy `|Δ| ≤ G`: in the `mixed` searches, for three circuits from `S ≤ 15` on (none for `S ≤ 14`; three for `S ≤ 15`, the closest with types `(8, 10, 5)`, `(15, 18, 12215)`, `(15, 18, 12215)`, ratio `451/415`, `v = (32, 1, 1)`, `|Δ|/G = 0.58`), and for four circuits from `S ≤ 11` on (none for `S ≤ 10`; one for `S ≤ 11`: types `(6, 8, 1)` and three times `(11, 14, 307)`, ratio `233/203`, `v = (25, 1, 1, 1)`, `|Δ|/G = 0.97`). For four circuits, 42 windows with `S ≤ 14` (59 with `S ≤ 16`) also have all rational valleys of absolute value at least `k`. The 42 have ratio `67/61`, and in each of them the valley after a contraction of length 16 to 20 lies between `k` and `1.3k`, where the size conditions require a multiple of `3^{16} k`. In every range of the table the size conditions (c) already exclude a configuration.
* *Long windows.* The size conditions do not exclude in general. `long_windows` in the script verifies exactly three windows built from the single pair of words `(3,2)`, `(2,3)` (carries 61 and 67), whose rational fixed points satisfy every size condition:

  | circuits `b` | total contraction `V` | `λ` | sign of the valleys | least size margin | bits of `Δ` | `Δ ∣ G` |
  |---|---|---|---|---|---|---|
  | 38 | 85 | 61/67 | negative | 2.88 | 427 | no |
  | 73 | 163 | 61/67 | positive | 1.56 | 835 | no |
  | 89 | 198 | 67/61 | positive | 1.50 | 1,017 | no |

  (the margin is the least of `|y_0|/(t_min 3^{v_{b−1}} k²)` and `|y_i|/(3^{v_{i−1}} k)`; the first window has the contraction lengths spread evenly, the other two were found by a local search over the contraction lengths and are listed in the script). The first exists because `67·3^275` and `61·2^436` agree to a relative `2.7·10⁻⁵`; for the other two `|λ/θ − 1| = 3.1·10⁻³`. So for long windows nothing is left but the divisibility `Δ ∣ G`, and that fails in the three examples.
* *Heuristic.* A window of `b` circuits of one type with total contraction `V` has fewer than `2^V` arrangements of the contraction lengths, each with its own `G`, and one modulus `Δ` with `|Δ| = kP·|λ/θ − 1|` (`P = 3^{5b + V}` for the pair above). In the three examples there are fewer than `2^85`, `2^163`, `2^198` arrangements against moduli of 427, 835 and 1,017 bits; if `G mod Δ` behaved like a random residue, the expected number of configurations among all arrangements would be below `2^{−340}`. This is the counting heuristic for the cycle equation (`λ = 1`), restricted to single-even-run orbits and to pairs of words of one ratio. For these three families it predicts no configuration. It is not a proof, and it is not a prediction for all windows either (that would need a lower bound for `|λ/θ − 1|` and a sum over all pairs of words): there is no approach here to a general exclusion that does not also bear on cycles of this restricted type.

## 6. Reproduction

From the repository root:

    python3 experiments/two_copies_one_circuit.py > reproduced.json
    diff -u experiments/two_copies_one_circuit_results.json reproduced.json
    python3 experiments/two_copies_windows.py > reproduced.json
    diff -u experiments/two_copies_windows_results.json reproduced.json

(each under a minute). The larger runs are listed with their commands and outputs in `experiments/two_copies_scan_results.txt`. Lean: `lake build` and `lake env lean Audit.lean` in `lean/`; module `ColoredCarry.TwoCopies`.

## 7. Open

1. Decide the case of one circuit per copy. Proposition 4 leaves a finite, unbounded set. An effective argument would need more than the size of `h/k`: for instance the dyadic and ternary structure of the two numbers `kΔt₀`, `hΔt₀` as carries of one class. Continued in [One-circuit-case.md](One-circuit-case.md): a criterion without valleys (`F = 2^β c' − 3^a c` divides `c²`), a sharper approximation inequality, first restrictions from the arithmetic of the carries, and an assessment of why sizes alone do not decide the case. Still open.
2. Check the statement of Ridout's theorem used in §3.5 and §5.2 against a source.
3. Formalize Proposition 2 for `b ≥ 2` (the 2-adic descent).
4. Prove or refute: every ratio shared by two pairs of words arises from the two mechanisms of §4.
5. Windows of several circuits: an obstruction to `Δ ∣ G` that uses the small valley of Proposition 5, the reduced form of §1.2, or the fact that all circuits share one ratio. The size conditions alone are not such an obstruction (§5.4).
