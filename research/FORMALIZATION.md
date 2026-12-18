# Formalization and proof-audit sprint

### 18 December (tenth entry) — `TwoCopies` extended: one circuit per copy

Verified by local `lake build` and `lake env lean Audit.lean` at `cbc2891` (3,610 jobs; 7,166 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. No new module; `TwoCopies` has 139 declarations (23 new). Exact statements and limits: INVENTORY §3.41; mathematics and searches: [One-circuit-case.md](One-circuit-case.md). None of these statements is a manuscript environment. Notation: `w, w'` are words with sum `S` and length `r`, `c = carry w`, `c' = carry w'`, `v` the contraction length, `a = S + v`, `β = S + r + 2v`, `F = 2^β c' − 3^a c`, `Δ = h·2^β − k·3^a`. A "configuration" is the conclusion of `one_circuit_two_copies_exist` in existential form: integers `y₀, z₀, y₁, z₁, y₂` with `Circuit w v y₀ z₀ y₁`, `Circuit w' v y₁ z₁ y₂`, equal `valleyCoord` and `peakCoord`, and `y₁ ≠ y₀`.

| Exact statement (namespace ColoredCarry.TwoCopies) | Proof source / dependencies | Status |
|---|---|---|
| two consecutive `Circuit`s with equal paired coordinates and `y₁ ≠ y₀`: `F ∣ c²`, `y₀·F = 3^v c²`, `y₁·F = 3^v·(c·c')` | note §1, Theorem 1 (necessity); `one_circuit_two_copies` | V: `one_circuit_dvd` |
| `w, w'` nonempty with labels `≥ 2`, equal sum and length, `v ≥ 1`, `w ≠ w'`, `F ∣ c²`: a configuration exists | note §1, Theorem 1 (sufficiency); `one_circuit_two_copies_exist`, `SparseCarry.carry_injective`, `carry_gcd_six` | V: `one_circuit_two_copies_of_dvd` |
| under the same hypotheses on the words: a configuration exists `↔ F ∣ c²` | the two rows above | V: `one_circuit_iff_dvd` |
| `w'` nonempty with labels `≥ 2`, of the clocks of `w`; `h, k > 0`; `c' = h·Δ·t₀`: `(3^v k·\|t₀\| − 1)·\|Δ\| < 2^β` | note §2, Theorem 3; `PairedContent.shift_bounds` for `w'` | V: `one_circuit_quality` |
| two consecutive `Circuit`s with equal paired coordinates and `y₁ ≠ y₀`: coprime `h, k ≥ 5` and `t₀ ≠ 0` with `k·c' = h·c`, `y₀ = 3^v k² t₀`, `t₀ ≥ 5` if `y₀ > 0`, and `(3^v k·\|t₀\| − 1)·\|h·2^β − k·3^a\| < 2^β` | note §2, Theorem 3; `one_circuit_two_copies`, `one_circuit_quality` | V: `one_circuit_quality_of_two_copies` |
| `m, m'` of equal length and sum: `carry (s ++ m ++ t) − carry (s ++ m' ++ t) = 3^{sum t}·2^{sum s + length s}·(carry m − carry m')` | note §3, Theorem 5; `SparseCarry.carry_append` | V: `carry_sandwich_sub` |
| in addition `g` prime to 2 and to 3 dividing both carries: `g ∣ carry m − carry m'` | note §3 | V: `dvd_middle_sub` |
| `s ++ m ++ t` nonempty with labels `≥ 2`, carries `k·Δ·t₀` and `h·Δ·t₀`: `Δ·t₀ ∣ carry m − carry m'` | note §3, Theorem 5; `SparseCarry.carry_gcd_six` | V: `one_circuit_scale_dvd_middle` |
| `p, q ≥ 1`: `carry [p, q+d] − carry [p+d, q] = 2^{p−1}·3^{q−1}·(3^d − 2^d)`; a common divisor of these two carries that is prime to 2 and to 3 divides `3^d − 2^d` | note §3, two labels; `SparseCarry.carry_pair` (`carry [p, q] = 3^{p+q−1} − 2^{p+q} + 3^{q−1}·2^{p−1}`) | V: `carry_pair_sub`, `two_label_gcd_dvd` |

Limitations. No pair of words satisfying `F ∣ c²` is known, and no pair of `Circuit`s satisfying the hypotheses of `one_circuit_dvd` is known: the equivalence is kernel-checked, neither of its sides has a kernel-checked instance, and the question whether one exists is open. Not formalized: the passage from the approximation inequality to the size of a partial quotient (note §2, Corollary 4; it needs the identity `|q_n θ − p_n| = 1/(q_n ζ_{n+1} + q_{n−1})` for Mathlib's `Real.convergent`); the lower bound for `v`; Proposition 2 of the note (`F` determines the words); Corollary 6 (adjacent transfers) as a statement about configurations; the remark on the outer labels as valuations of `F + 3^{a+S−1}` and `F + 2^{β+S+r−2}`; everything that rests on a search (Computed), on the random model (Heuristic) or on Ridout's theorem and the literature on `(3/2)^n` (not checked against sources).

### 18 December (ninth entry) — exploratory module `TwoCopies`: two consecutive copies of a paired window

Verified by local `lake build` and `lake env lean Audit.lean` at `2ea21ca` (3,610 jobs; 7,143 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. New module since the entry below: `TwoCopies` (116 declarations; it imports Mathlib's `NumberTheory.DiophantineApproximation.Basic` for Legendre's theorem). Exact statements and limits: INVENTORY §3.40; mathematics and searches: [Two-consecutive-copies.md](Two-consecutive-copies.md). None of these statements is a manuscript environment. Notation: a window is `b` consecutive `SparseCarry.Circuit`s with clocks `S_i = (w i).sum`, `K_i = S_i + (w i).length`, contraction lengths `v_i`, carries `c_i`; `P = winP = ∏ 3^{S_i+v_i}`, `Q = winQ = ∏ 2^{K_i+2v_i}`, `C = winC = Σ_i c_i 3^{v_i+Σ_{j>i}(S_j+v_j)} 2^{Σ_{j<i}(K_j+2v_j)}`. "Two consecutive copies" is the hypothesis of `PairedContent.consecutive_copies_content` with `L = 2`: `2b` circuits, equal paired coordinates for circuits `i` and `i + b`, and `y_b ≠ y_0`.

| Exact statement (namespace ColoredCarry.TwoCopies) | Proof source / dependencies | Status |
|---|---|---|
| `runMap (p+q−1) x = runMap q (4/3 · runMap p x)` for `p, q ≥ 1`; `12·carry (u ++ (p+q−1) :: v) = 4·3^{sum (q::v)}·carry (u ++ [p]) + 3·2^{…}·carry (q :: v)` | note §4 (merge identity); `SparseCarry.carry_append`, `carry_cons` | V: `runMap_merge`, `carry_merge` |
| if `k·c(u') = h·c(u)`, `k·c(v') = h·c(v)` with matching clocks, then `k·c(u' ++ v') = h·c(u ++ v)`; the same for merged words | note §4 (closure) | V: `ratio_append`, `ratio_merge`; the instance `67/61` by `decide` |
| `Q·y_b = P·y_0 + C` along `b` circuits | note §1.1 | V: `window_affine` |
| two consecutive copies of a window of `b ≥ 1` circuits: there are coprime `h, k ≥ 5`, prime to six, `h < 3k`, `k < 3h`, and an integer `t` with equal clocks and `k c_{i+b} = h c_i` (`i < b`), `k y_{i+b} = h y_i` (`i ≤ b`), `y_0 = k²t`, `y_b = hkt`, `y_{2b} = h²t`, `C = k(hQ − kP)t`, second window carry `h(hQ − kP)t`, `t` odd, `t = 3^{v_{b−1}} t₀` with `t₀ % 3 = 2` | note §1.2, Theorem 1; `PairedContent.paired_window_content`, `window_affine`, `three_dvd_peak_add_one` | V: `two_copies_determinant` |
| in that situation, for `i < b`: `3^{v_i} k ∣ y_{i+1}`, `3^{v_i} h ∣ y_{i+1+b}`, `3^{v_i} k ≤ |y_{i+1}|` | note §1.2, size conditions | V: `two_copies_valley_dvd`, `two_copies_size` |
| one circuit per copy (`b = 1`): `c = kΔt₀`, `c' = hΔt₀` with `Δ = h·2^{S+r+2v} − k·3^{S+v}`, the five endpoints `3^v k² t₀, 4^v hk t₀, 3^v hk t₀, 4^v h² t₀, 3^v h² t₀`, `t₀` odd, `t₀ % 3 = 2` | note §3.1; [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md) §2, now without a sign assumption | V: `one_circuit_two_copies` |
| `b = 1`: `2k·|Δ| < 2^{S+r+2v}` | note §3.3, Theorem 3; `PairedContent.shift_bounds` for both carries | V: `one_circuit_approx` |
| `b = 1`: `c'/c` equals a convergent `(3^{S+v}/2^{S+r+2v}).convergent n` of the real number `3^{S+v}/2^{S+r+2v}` | Legendre's theorem, Mathlib `Real.exists_rat_eq_convergent` | V: `one_circuit_convergent` |
| converse for `b = 1`: two words of one clock class (labels `≥ 2`, nonempty), `v ≥ 1`, `h ≠ k`, carries `kΔt₀` and `hΔt₀`: the five endpoints form two `Circuit`s with equal paired coordinates and different first valleys | note §2, Proposition 2 for `b = 1` | V: `one_circuit_two_copies_exist` |

Limitations. The hypotheses of every theorem except the last are not known to be satisfiable (no instance of two consecutive copies is known), so these are necessary conditions without a kernel-checked instance; the hypotheses of the last one are not known to be satisfiable either. Not formalized: the converse for `b ≥ 2` (2-adic descent, Paper-only in the note); uniqueness of the contraction length for each sign; the reduced recursion; everything that rests on a search (Computed) or on Ridout's theorem (Conditional, statement not checked against a source). The model is `Circuit` (INVENTORY §3.24); conditions outside the window are not part of it.

### 18 December (eighth entry) — paired-window carry content; packing bound for one paired record

Verified by local `lake build` and `lake env lean Audit.lean` at `f75c75d` (3,608 jobs; 7,027 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. New module since the entry below: `PairedContent` (52 declarations). Exact statements, encodings and limits: INVENTORY §3.39. A window is a sequence of `b` consecutive `SparseCarry.Circuit`s; `c_i`, `y_i`, `z_i` are its carries, valleys and peaks; `N = 3^S`, `D = 2^{S+r}` for a word of `r` labels with sum `S`.

| Exact statement (namespace ColoredCarry.PairedContent) | Proof source / dependencies | Status |
|---|---|---|
| for a word with all labels `≥ 2`: `c ≤ N − D ≤ 3c`, and `N − D < 3c` if the word is nonempty; then `c > 0` | "shift `p = c/(N − D) ∈ (1/3, 1]`" (1951); induction on the composition law | V: `shift_bounds`, `carry_pos` |
| two windows of `b ≥ 1` circuits with the same paired record: there are coprime `h, k > 0`, prime to six, `h < 3k`, `k < 3h`, with `k y'_i = h y_i` (`i ≤ b`), `k z'_i = h z_i`, `k c'_i = h c_i` (`i < b`); `k ∣ gcd_i c_i`, `h ∣ gcd_i c'_i`; `h = k = 1` or `h, k ≥ 5` | "Paired-window carry content", first part (1971–1979, 1988–1996); `Circuit.scale` along the window | V: `paired_window_content`, `scale_chain`, `five_le_of_differ` |
| if moreover `gcd_i c_i = 1`: the two windows have the same valleys, peaks, words and contraction lengths | "a window with carry content one cannot have a distinct integral realization" (1978) | V: `content_one_unique` |
| `L·b` consecutive circuits (`b ≥ 1`, `L ≥ 2`) whose record has period `b`: coprime `h, k > 0` prime to six with `k^j c_{i+jb} = h^j c_i`, `k^j y_{jb} = h^j y_0` (`j < L`, `i < b`); `k^{L−1} ∣ g_0`, `h^{L−1} ∣ g_{L−1}`; if `y_b ≠ y_0`: `h, k ≥ 5` and `g_0, g_{L−1} ≥ 5^{L−1}` | second part (1980–1986, 1997–2004) | V: `consecutive_copies_content` |
| a finite set of integers with the two-child property, congruent modulo `3^e` and pairwise incongruent modulo `3^{e+m}`, has at most `2^m` elements | tree count behind 2274–2279 | V: `two_child_card_le` |
| the valleys of circuits with one pair of projective coordinates have the two-child property | "the possible initial valleys inherit the two-child ternary property" (2271–2272); `SparseCarry.two_child` | V: `valleys_twoChild` |
| such valleys, all divisible by `3^u`, in a half-open interval of natural width `L`: at most `2^{clog₃ L − u}`; `L ≤ 3^{u+m} ↔ clog₃ L − u ≤ m` | packing bound (2273–2278) | V: `valley_packing`, `valley_packing_clog`, `le_pow_iff_clog` |

Limitations: the hypotheses are the explicit model `Circuit` of the manuscript's informal "fully flanked maximal expanding stretches" (INVENTORY §3.24, §3.39). The clause `g_0, g_{L−1} ≥ 5^{L−1}` is vacuous for `L ≥ 3` by `SparseCarry.no_three_consecutive_copies` and has no known instance for `L = 2`. Not formalized: the exact-clocks table (1955–1969) and the minimal cyclic period sentence (2007–2009).

### 18 December (seventh entry) — eq:entropycount with an explicit absolute constant

Verified by local `lake build` and `lake env lean Audit.lean` at `a2ea350` (3,607 jobs; 6,975 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. New module since the entry below: `EntropyTail` (121 declarations; it imports Mathlib's Stirling sequence, which accounts for the larger job count). Exact statements, encodings and limits: INVENTORY §3.38. Here `ρ = log₃ 2`, `α = −ρ log₂ ρ − (1−ρ) log₂ (1−ρ)` (`EntropyTail.alpha`), `tail j σ = ∑_{σ<v≤j} C(j,v)` and `threshold j = ⌊ρ(j−2)⌋`.

| Exact statement (namespace ColoredCarry.EntropyTail) | Proof source / dependencies | Status |
|---|---|---|
| `n! ≤ e·√n·(n/e)^n` for `n ≥ 1`; `C(k+m,k)·k^k·m^m ≤ (e/(2π))·√((k+m)/(km))·(k+m)^{k+m}` for `k, m ≥ 1` | Mathlib `Stirling.stirlingSeq'_antitone`, `Stirling.le_factorial_stirling` | V: `factorial_le`, `choose_mul_le` |
| `p^k (1−p)^m (k+m)^{k+m} ≤ k^k m^m` and `C(k+m,k)·p^k·(1−p)^m ≤ (e/(2π))·√((k+m)/(km))` for `0 < p < 1`, `k, m ≥ 1` | Gibbs' inequality from `log x ≤ x − 1` | V: `gibbs_pow`, `choose_pmf_le` |
| if `s + d = j` and `4d ≤ 3(s+1)` then `∑_{v=s}^{j} C(j,v) ≤ 4·C(j,s)` | "ratios of consecutive terms … bounded above by a fixed number less than one" (603–604) | V: `sum_Icc_choose_le` |
| `3·threshold j ≤ 2(j−2)`; for `j ≥ 12`: `4j ≤ 7(threshold j + 1) + 3` | integer comparisons `8 ≤ 9`, `3^44 ≤ 2^70` | V: `three_mul_threshold_le`, `four_mul_le_threshold` |
| `1/2 < ρ ≤ 3/4`; `α·log 2 = binEntropy ρ`; `1/2 < α` | Mathlib `Real.binEntropy` | V: `rho_gt_half`, `rho_le_three_quarters`, `alpha_mul_log_two`, `alpha_gt_half` |
| `tail j (threshold j) ≤ A·2^{αj}/√j` for every `j ≥ 1`, `A = tailConst` explicit | "Stirling's bounds at the first term … give `O(2^{αj}/√j)`" (605–606) | V: `tail_le` (`tail_le_large` for `j ≥ 12`, `tail_le_two_pow` below) |
| `f(i) ≤ r·f(i+1)` for `f(i) = 2^{αi}/√i`, `r = √2·2^{−α} < 1`; `∑_{i=1}^{j} f(i) ≤ f(j)/(1−r)` | "the successive majorants grow geometrically" (607–608) | V: `f_step`, `ratio_lt_one`, `sum_f_le` |
| for odd `q`, `|q| ≤ Q`, `x_0, …, x_{n−1}` pairwise distinct, every `j ≥ 0`: `#{i < n : |x_i| < Q 2^j} ≤ C·Q·2^{αj}/√(j+1)`, `C = entropyConst` | `eq:entropycount` (593–595), distinct segment | V: `entropycount_segment` |
| for odd `q`, `|q| ≤ Q` and an orbit with no repeated state: the set of times with `|x_i| < Q 2^j` is finite with at most `C·Q·2^{αj}/√(j+1)` elements | `eq:entropycount`, nonrepeating orbit | V: `entropycount_orbit_set` (`entropycount_orbit` for every horizon) |
| for odd `q`, `|q| ≤ Q`: the set of periodic points of `T_q` of magnitude below `Q 2^j` is finite with at most `C·Q·2^{αj}/√(j+1)` elements | `eq:entropycount`, union of all periodic points | V: `entropycount_periodic` (`entropycount_invariant` for a finite invariant set; `exists_common_period`) |

Limitations: `entropyConst = 4 + 3·tailConst·√2/(1 − r)` with `tailConst = 4(e/(2π))√6·e^κ + 2^12·√12` is explicit and not optimized; neither it nor `α ≃ 0.949956` is evaluated numerically in Lean. Not formalized: `eq:bridge` (610–664), the corollary "Summability at the entropy exponent" (667–685) and the display at 687–691.

### 18 December (sixth entry) — copy budgets, the upper-fiber theorem, the factor bound and the local bound

Verified by local `lake build` and `lake env lean Audit.lean` at `9c8eeea` (3,485 jobs; 6,854 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. New modules since the entry below: `CopyBudget`, `UpperFiber`, `FactorCount`. Exact statements, encodings and limits: INVENTORY §3.35–§3.37. In this table a grammar is a term (`GrammarHeight.Gram`) with `g` distinct subterms, `a` of them terminals, and `E = g − a + 1`.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| a word generated by a well-formed grammar is a concatenation of `a` literals and `c` copies with `a + c ≤ E`; a copy is a block that also occurs at an earlier position (overlap allowed) | chronological traversal (2763–2768) | V: CopyBudget `grammar_chain` (the manuscript says "exactly `E` events"; equality is not formalized) |
| for odd `q` and two identical parity factors of length `L` at times `i`, `j` with `s` odd inputs: `2^L (x_{j+L} − x_{i+L}) = 3^s (x_j − x_i)`; hence `2^L ∣ x_j − x_i` and `3^s ∣ x_{j+L} − x_{i+L}` | copy identity (2753–2759) | V: `copy_identity`, `copy_start_dvd`, `copy_end_dvd` |
| for odd `q`, `x_0, …, x_{n−1}` pairwise distinct and a grammar of the parity word of the first `n` steps: `∑_{i<n} 1/H_i ≤ E` and `n ≤ a + (E − a) H_{n−1}`, `H_i = max(1, ⌊log₂ R_i⌋)`, `R_i` the range of `x_0..x_i` | forward copy budget (2769–2778) | V: `forward_budget`, `forward_length` |
| for odd `q`, `x_1, …, x_n` pairwise distinct: `∑_{i<n} b_i/K_i ≤ E`, `K_i = max(1, ⌊log₃ B_i⌋)`, `B_i` the range of `x_{i+1}..x_n`, `b_i` the odd indicator | reverse copy budget (2780–2788); mirror grammar | V: `reverse_budget` |
| on the cycle `1, 2` with the grammar `1·0`: `E = 2`, forward cost 2, reverse cost 1 | manuscript 2790–2792 | V: `cycle_one_two_costs` (kernel evaluation) |
| for odd `q > 0`, `x_0 > 0`, distinct states, `h = log₂(x_0 + q)`, `r = log₂(3/2)`: `n ≤ (h/r)((1 + r)^E − 1)`; if `log₂ x_i ≤ C + βi` (`C ≥ 1`, `β ≥ 0`): `C + βn ≤ C(1 + β)^E` | strengthened bound (2796–2803); potential argument | V: `grammar_height_strong_display`, `potential_bound` |
| for odd `q > 0`, `x > 0`, injective orbit, `α = limsup log₂(x_i)/i`, and every real `c` with `α = 0` or `c < 1/log₂(1 + α)`: eventually in `n`, every grammar of the `n`-step parity prefix has `c·log₂ n ≤ E` (and `E ≤ g`) | "Upper fiber exponent and grammar complexity" (2805–2829) | V: UpperFiber `upper_fiber_exponent`, `events_le_card` |
| for `q = 1`, `x > 0`, injective orbit, odd frequency `→ log₃ 2`, and every real `c`: eventually `c·log₂ n ≤ E` | last sentence of that theorem; `collatz_upper_bound` | V: `grammar_growth_of_critical_frequency` |
| any grammar `k` (no well-formedness needed), `m ≥ 2`: a set of factors of length `m` of its word has at most `(g − a)(m − 1)` elements | factor bound (2729–2733) | V: FactorCount `factor_count`, `factor_count_rules` |
| `W_k` (all `k`-bit words in lexicographic order, `0 ↦ 1110`, `1 ↦ 1101`) has length `4k·2^k` and `2^k` distinct factors of length `4k`; every grammar for it has `2^k ≤ (g − a)(4k − 1)` (`k ≥ 1`) | manuscript 2724–2734 | V: `W_length`, `W_factor_card`, `W_grammar_lower` |
| for odd `q`, `m ≥ 2`, a set `S` of times with `i + m ≤ n` and pairwise distinct states in a cell `[c, c + 2^m)`: `#S ≤ (g − a)(m − 1)`; for times `< n` with distinct states in `(0, 2^m]`: `#S ≤ E(m − 1)`; if all states before `n` are distinct and in `(0, 2^m]`: `n ≤ mE` | local bound (2836–2848) and the height-cap remark (2833), finite forms | V: `local_bound`, `low_visits_bound`, `forward_budget_cap` |
| for `q = 1`, distinct states: `log₂ n − log₂ log₂(x_0 + 1) ≤ g` | manuscript 2721–2723 | V: `grammar_size_log` |

Limitations: grammars are terms; the passage from an acyclic graph of rules to a term is prose (as for the fifth entry). The `liminf` of the upper-fiber theorem is expressed as an eventual inequality for every constant below the bound, and the minimum grammar size by quantifying over all grammars. The `Ω(n/log n)` and `log₂ n − O(1)` sentences exist only as the finite inequalities above. Not formalized in this section of the manuscript: the realization of `W_k` on integer lifts (2737–2745), `limsup s_i log₂3/i = 1 + α` (2830), the doubled-word sentence for a primitive cycle (2847–2849), the experiment counts.

### 18 December (fifth entry) — thm:cancelpack, thm:overlapcode and the grammar-height bound complete; narrow shell; companion refinements for actual cycles; entropy recurrence

Verified by local `lake build` and `lake env lean Audit.lean` at `935b94f` (3,482 jobs; 6,517 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. New modules since the entry below: `NarrowShell`, `FactorCharge`, `CancelBudget`, `EntropyCount`, `CompanionDivisor`, `SuccessorFlow`, `OverlapEntropy`, `GrammarHeight`. Exact statements, encodings and limits: INVENTORY §3.27–§3.34.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| for `q > 0` and states `L ≤ x_i ≤ U` (`i ≤ n`) with `U² (3L+q)^m < 9 L² (3L)^m`: two parity factors of equal length `k ≤ m` lying inside the segment have odd counts differing by at most one; then at most `k + 1` factors of length `k`; with `q` odd, distinct states and `U − L < 2^m`: `n ≤ 2m` | manuscript 3289–3305; right-special factor argument | V: NarrowShell `narrow_shell_balanced`, `balanced_factorSet_card_le`, `narrow_shell_length` |
| for `scalarOrbit 1`, distinct states in `[L, U]`, `U ≤ 3L`, `m = max 1 ⌈log₂(U−L+1)⌉`: `n + 1 < (m+3)²` | "Residence in a factor-three shell", first bound (3307–3313) | V: `factor_three_shell`, `factor_three_shell_clog` |
| `(e+1)(#F − #B) ≤ ∑ c` for an injective labelling whose cheap labels lie in `B`; for odd `q`, distinct states, `l ≥ 1`, `H ≤ 2^l`: `(e+1)(V − l + 1 − #Lang) ≤ l ∑ κ` | "Edit and cut capacity" with the language as a parameter (4276–4292) | V: FactorCharge `charge_count`, `factor_injOn_low`, `edit_capacity` (the language count `P_l(e)` is not formalized) |
| for representatives `I` of diameter `≤ n`: `∏ G_i ≤ lcm |D_i| · ∏_{i<j} gcd(G_i,G_j) ≤ lcm |D_i| · 3^{∑_{i<j}(j−i)}`; the first as a divisibility for every finite `I` | `eq:cancelbudget` (3099–3104) | V: CancelBudget `cancelbudget`, `cancelbudget_dvd` |
| for `θ > 0`, `k = ⌈2/θ⌉`: the representatives with `G_i ≥ 3^{θn}` among `N` successive starts number at most `(k−1)·C(k,2)·B·(1 + N/n)`, `B` the number of different odd counts | counting assertion of thm:cancelpack (3105, 3111) | V: `cancelpack_count_real`; `cancelpack_full` states the whole theorem |
| for odd `q`, `|q| ≤ Q`, `j ≥ 2`, `3^σ ≤ 2^(j−2)`: `N_j ≤ N_{j−1} + j + 2Q ∑_{σ<v≤j} C(j,v)` on a distinct segment; without `+ j` on a nonrepeating orbit or a finite invariant set; `N_1 ≤ 4Q`; summed forms; `⌊m log₃ 2⌋ = Nat.log 3 (2^m)` | recurrence behind `eq:entropycount` (598–601) | V: EntropyCount `entropy_step`, `segment_step`, `segment_count`, `orbit_count`, `invariant_count`, `natFloor_logb_eq` (the bound `O(q 2^{αj}/√j)` is not formalized) |
| positive `T_r`-cycle with `k` distinct states, `d ∣ r`, `8t < 3k`, `r φ(d) ≤ 9du`: `2^(k+16φ(d)) < (r+3)^(8φ(d)) 2^(8u)`; the same with `g = |⟨2,3⟩ ≤ (ℤ/d)ˣ|` in place of `φ(d)` | divisor-sensitive and coset refinements (892–903); residue-class ranking, coset count | V: CompanionDivisor `companion_divisor_period_power_bound`, `companion_coset_period_power_bound` |
| `g = 11, 23, 253` for `d = 23, 47, 1081` | manuscript 903 | V: `twoThreeOrder_23`, `twoThreeOrder_47`, `twoThreeOrder_1081` |
| if moreover `84·137500000000 < 53k`: `r > 306·10⁹` when `5 ∣ r` (likewise 286, 357, 512, 500, 1040 billion for `7`, `35`, `23`, `47`, `1081`) | numerical corollaries (895, 903) | V as implications: `companion_cycle_denominator_gt_306b_of_five_dvd` and five others. The manuscript claims stay **Conditional**: the premise comes from the published cycle-length bound, taken as hypothesis `hHercher` in `companion_premises_of_integer_cycle` |
| on a positive `T_r`-cycle the odd successor permutes the odd states `S`; `2m + B ≤ t + N` at every threshold; `36i + r ≤ 5b + 18t + 54` for `2b ≥ r`; `144i + r ≤ 17b + 72t + 360` for `b ≥ r` | successor flow and collisions (909–917), case `d = 1` | V: SuccessorFlow `oddSucc_bijOn_cycleOddStates`, `flow_inequality`, `successor_flow_rank`, `flow_inequality_collision`, `collision_flow_rank` |
| for odd `Q > 0`, `x > 0`, `d, L ≥ 1`, `V` times `t` with `t + L ≤ N` and distinct states `≤ 2^(d+L)`: `V(log₂ V − d) ≤ V L H₂(E/(VL)) ≤ L N H₂(m/N)` | thm:overlapcode (2521–2534); weight bound of `Overlap`, Gibbs' inequality | V: OverlapEntropy `overlap_code`, `overlap_code_manuscript` |
| for odd `q` and an orbit whose parities repeat with period `ℓ` over `t` blocks, with `N = 3^s`, `D = 2^ℓ`, `c` the block carry: `D^t((N−D)x_{tℓ} + qc) = N^t((N−D)y + qc)`, `D^t ∣ (N−D)y + qc`, and this integer is zero iff `x_ℓ = y`; if `q > 0`, `y ≥ 0`, `x_ℓ ≠ y`: `2^(tℓ) ≤ 3^ℓ (y + q)` | periodic-shadow divisibility (2660–2675) | V: GrammarHeight `power_identity`, `power_dvd`, `shadow_eq_zero_iff`, `repetition_bound` |
| for odd `q > 0`, `x > 0`, `x_0, …, x_{n−1}` pairwise distinct, and a run-length grammar (term with powers of exponent `≥ 1`; `g` distinct subterms) expanding to the parity word of the first `n` steps: `2^n ≤ (x + q)^(2^g − 1)`; for `q = 1`: `n ≤ (2^g − 1) log₂(x + 1)`; the same for a scoped list of `g` rules with back-references | "Arithmetic grammar-height bound" (2677–2720); depth-first traversal as an induction over the term with the set of completed rules | V: `grammar_height`, `grammar_height_log`, `grammar_height_cycle`, `grammar_height_of_rules`, `grammar_height_rules`; counterexample without distinctness: `grammar_distinct_needed` |

Limitations: the companion theorems assume a positive periodic orbit of `scalarStep r` with pairwise distinct states; the construction of that orbit from the complementary word of an integer cycle is not formalized, and the `liminf` sentences exist only as finite linear inequalities. `SuccessorFlow` has no coset version (`d > 1`), no chain capacity and none of the block-product certificates, so none of the bounds `r > 6k/5`, `r > 261500000000`, … is a Lean theorem. `EntropyCount` stops at the recurrence. The second (Matveev-conditional) bound of the factor-three shell theorem is not formalized. `GrammarHeight` models a grammar as a term or as a list of rules; that an arbitrary acyclic graph of rules has such a presentation is a prose argument, and the rest of that section (the family `W_k`, the factor bound, the copy budgets, the upper-fiber theorem) is not formalized.

### 18 December (fourth entry) — thm:fiberdim, thm:dominantprime, tab:counts, sparse carry and ternary tree, carry calculus, lem:pairedmass

Verified by local `lake build` and `lake env lean Audit.lean` at `e53936b` (3,474 jobs; 5,578 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. New modules since the entry below: `DominantPrime`, `FastCounts`, `FiberDimension`, `ExclusivePrimes`, `SparseCarry`, `CarryCalculus`, `PairedMass`. Exact statements, encodings and limits: INVENTORY §3.20–§3.26.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `dimH (binaryFiber w) = ENNReal.ofReal (lowerExponent w)` for every `w : ℕ → Bool`, where `binaryFiber w = {z : ℤ_[2] × ℤ_[2] \| ∀ n, padicCode z n ≠ .zero ↔ w n = true}` | thm:fiberdim; upper bound by cylinder covers, lower bound by a Hölder map onto a Cantor set (not the manuscript's mass-distribution argument) | V: dimH_binaryFiber, dimH_binaryFiber_eq_liminf |
| for positive `z i` with `∏ j ≠ i, gcd (z i) (z j) < z i` for all `i`: distinct primes `q i` with `∑ j ≠ i, v_{q i}(z j) < v_{q i}(z i)`; the valuation columns are linearly independent over `ℚ`; `∏ (z i)^(e i) = 1 → e = 0` | thm:dominantprime; diagonal dominance | V: dominant_prime_theorem |
| for odd `q > 0`: a window of `L` marks all above `q^(L-1) * 3^(L(L-1)/2)` satisfies the hypothesis above; among `n` distinct positive states at most `L * q^(L-1) * 3^(L(L-1)/2)` windows fail | manuscript 3019; `gcd (z_i, z_j) ≤ q (3^d − 2^d)` | V: window_dominant_of_large, small_windows_card_le |
| `cellCount 1 1`, `2 1`, `3 2`, `5 3`, `8 5`, `11 7` at `n = 1, 2, 3` equal the entries of `tab:counts`; `cellCount k s n = fastCount …` | tab:counts; verified dynamic-programming counter, kernel evaluation (`decide +kernel`) | V: cellCount_1_1 … cellCount_11_7, cellCount_eq_fastCount |
| for a prime set `S` and `i < j`: `(#{p ∈ S : p ∣ z_i ∧ p ∣ z_j} + 1)! ≤ q (3^(j−i) − 2^(j−i))`; every prime of `z_{a+i}` that is not exclusive in the window divides `windowCarry`, and `windowCarry ≤ q^(L−1) 3^(L(L−1)/2)` | finite parts of thm:primesupport, thm:exclusive | V: common_primes_factorial, prime_dvd_windowCarry_of_not_exclusive, windowCarry_le, no_exclusive_above |
| for `Q = 1`, `x > 0`: every prime of `z_0` divides `z_1` or `z_2` iff `z_0 = 3^a` (`a > 0`) or `z_0 = 5^a` (`a` odd) | remark at manuscript 2992 | V: three_window_no_exclusive_iff |
| for a word of run labels `≥ 1`: `carry w = 3^(S−1) − 2^(K−2) + ∑ 2^(…) 3^(…)`; for two words with equal length and sum, common suffix `t` and different preceding labels `a ≠ a'`: `v_3(c_w − c_w') = sum t + min a a' − 1` | sparse carry identity and valuation, manuscript 2214–2231 | V: SparseCarry.sparse_carry, carry_sub_padicVal |
| each occupied residue modulo `3^e` has at most two occupied lifts; no three same-clock carries in arithmetic progression; none in geometric progression for labels `≥ 2` | ternary carry tree, manuscript 2233–2247 | V: SparseCarry.two_child, no_three_term_ap, no_three_term_gp |
| `3b` consecutive circuits of a positive `scalarOrbit 1` trajectory whose paired records have period `b` have equal starting valleys | "No three consecutive distinct paired copies", manuscript 2249–2264; explicit model of the informal hypotheses (INVENTORY §3.24) | V: SparseCarry.no_three_consecutive_copies_scalar |
| `C w (m + k) = 3^(oddCount (shift w m) k) * C w m + 2^m * C (shift w m) k`; `C w n % 2 = digit (w 0)` for `n > 0`; `0 ≤ C w n ≤ 2^(n−s) (3^s − 2^s)`; equal length, odd count and carry imply equal words; `G (rot n k w) n = G w n` | carry calculus for `ResonantClosure.C`, manuscript 3092, 3109, 3200, 4764–4768 | V: CarryCalculus.C_add, C_emod_two, C_le, word_eq_of_carry_eq, G_rot |
| for windows `i < j` of one binary sequence, `j − i ≤ n`, with a mismatch `a t ≠ a (t + n)` for some `i ≤ t < j`: `gcd (G_i, G_j) < 3^(j−i)`; `= 1` at distances one and two | thm:cancelpack, first display | V: CarryCalculus.cancelpack, cancelpack_adjacent, cancelpack_distance_two |
| mechanical word of coprime clocks `0 < s < n`: `G = 1`; for `n ≥ 3` no positive integer realizes it as a cycle | balanced-word obstruction, manuscript 3672–3698, for mechanical words | V: CarryCalculus.G_mech, mech_no_cycle |
| two loops `AS`, `BS` at one residue with different first letters, `m` coprime to 3: `abs m < 2^(w_A) 2^(w_S) 2^(w_B)`; loops `A`, `B` joined by a path `P` starting differently from `A`: `abs m < 2 · 2^(w_A) 2^(w_P) 2^(w_B)` | the two tests in the proof of thm:two_branch | V: CarryCalculus.shared_suffix_bound_loops, joining_path_test |
| for odd `q`: `2^t * scalarOrbit q x t = 3^(s_t) * x + q * wordCarry v` with `0 ≤ wordCarry v ≤ 3^t − 2^t` and `wordCarry v ≤ 3^(s_t) (2^t − 1)` | manuscript 1514–1519 | V: PairedMass.carry_formula_word, wordCarry_bounds |
| for odd `q`, odd strides `r`, `s`, `0 < p < 1`: `∑ i < 2^b, √(π(u_i) π(v_i)) γ^(−m_i) = 1`; for `1/2 ≤ p < 1` at most `2^(α b + λ L) γ^h` indices have both odd counts `≥ p b − L` and distance `≥ h` | lem:pairedmass; binary splitting of index classes | V: PairedMass.paired_mass, paired_count, paired_mass_log32 |

Limitations: the fiber of thm:fiberdim lives in the model `ℤ_[2] × ℤ_[2]` of `E₂`. The no-three-copies theorem is proved for one explicit reading of "fully flanked paired projective window"; the reading is documented in the docstrings of `SparseCarry.Circuit` and in INVENTORY §3.24. Only the first display of thm:cancelpack, the two tests of thm:two_branch and the mechanical-word case of the balanced-word obstruction are proved; the remaining parts of those results are paper proofs. The `o(n)` sentences after thm:dominantprime, thm:primesupport and thm:exclusive are not formalized.

### 18 December (third entry) — E₂ coding, thm:s4 on E₂, thm:growthdistortion, cor:criticalscarcity, cor:uniform, eq:gapcarry, thm:blindtrace, companion rank bound

Verified by local `lake build` and `lake env lean Audit.lean` at `0b98c66` (3,273 jobs; 4,398 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. New modules since the entry below: `CompanionRank`, `ParityTwoSided`, `E2Coding`, `LabelPermutationsE2`, `GrowthDistortion`, `CriticalScarcity`, `UniformLimit`, `GapCarry`. Exact statements, encodings and limits: INVENTORY §3.11, §3.14–§3.19.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `Function.Bijective padicCode ∧ (∀ z z', e2Dist z z' = prefixDist (padicCode z) (padicCode z')) ∧ Function.Semiconj padicCode padicStep codeShift` on `ℤ_[2] × ℤ_[2]` | manuscript 191–195; cylinder lemma `padicCode_prefix_eq_iff`, inverse branches, completeness | V: padicCode_isometric_conjugacy |
| `Set.BijOn (padicBranch u) Set.univ {z \| padicColor z = u}`; `e2Dist (padicBranch u y) (padicBranch u y') = e2Dist y y' / 2` | manuscript 193, inverse branches `g_u` | V: padicBranch_bijOn, e2Dist_padicBranch |
| `(∀ z, IsRationalPoint z → IsRationalPoint (labelPermAct σ z)) ↔ σ .zero = .zero`; `σ .zero ≠ .zero → ∃ P : Point, ¬ IsRationalPoint (labelPermAct σ (intToE2 P))`; 18 permutations move zero | thm:s4; the rational form transported through `padicCodeEquiv` | V: labelPermAct_preserves_rational_iff, labelPermAct_moves_integer_point, label_permutation_classification_E2 |
| for odd `q > 0`, first `N` numerator states distinct, all `N + 1` nonzero: `abs (log (R_N / R_0) - log (3^s_N / 2^N)) ≤ 2 * √2 * q * √N + B * log (3 * q)` and `B ≤ (2 * q - 1)^2 - 1` | thm:growthdistortion; step bounds, local log discrepancies, packing of lattice points | V: growth_distortion, lowRadiusCount_le |
| for `OddDen₂ z` with no repeated state: `liminf (log (max (abs z_N.1) (abs z_N.2)) / N) = (lowerExponent (ratCode z) - 1) * log 2` | thm:growthdistortion, "in particular"; `liminf_log_multiplier` | V: rational_point_liminf_log_norm, rational_point_limsup_log_norm |
| for `x > 0` with `x_0, …, x_N` distinct and `i ≤ N`: `x * M_i ≤ x_i ≤ (64/27) * x * M_i * (i+1)^(1/9)`; `∃ i ≤ N, (N+1)^(8/9) / ((64/27) * x) ≤ M_i`; `#{i ≤ N : M_i ≤ A} ≤ (64/27) * x * A * (N+1)^(1/9)` | cor:criticalscarcity; product formula, Bernoulli inequality, telescoping | V: collatz_two_sided_bound, collatz_max_multiplier, collatz_low_multiplier_count |
| for `x > 0` with no repeated state and `β < 8/9`: the indices with `s_i * logb 2 3 - i ≤ β * logb 2 (i+1)` have density zero | cor:criticalscarcity, last sentence | V: collatz_low_surplus_density_zero |
| for odd `q` and `¬ ScalarEventuallyPeriodic q x`: `∃ L > 0, Tendsto (fun n => abs x_n / (3^s_n / 2^n)) atTop (𝓝 L)` | cor:uniform, last sentence; `reciprocal_bound`, summable log errors | V: scalar_normalized_limit_div |
| for odd `q`, `i ≤ j`: `2^(j-i) * gap q x_j = 3^(s_j - s_i) * gap q x_i + q * gapCarry q x_i (j-i)`; `2^d - 1 ≤ gapCarry q x d ≤ 3^d - 2^d` | eq:gapcarry | V: gap_carry_between, gapCarry_lower, gapCarry_upper |
| `M ∣ z_i → M ∣ z_j → i < j → M ≤ q * (3^(j-i) - 2^(j-i))`; for `M > q`: `b_M ≤ 1 + n * log 3 / log (M / q)` | eq:gapcarry, consequences | V: blind_twice, blind_count_log |
| `#{i < n : parities differ} ≤ 2 * #{i ≤ n : residues mod M differ} + b_M` | manuscript 2932–2936 | V: parity_mismatch_bound |
| for odd `q`, odd `M`: `Nat.card {w : Fin n → Bool // Compatible q M z n w} = 2 ^ (blindSet M q z n).card`; equal trace and equal word imply congruence modulo `M * 2^n`, and conversely; a coprime odd `M'` divides the count by `2^(b_M - b_(M M'))` | thm:blindtrace; `sameTrace_iff`, parity coding, CRT | V: compatible_card, compatible_class_unique, sameTrace_of_class, compatible_card_resolve |
| `(blindSet 5 1 192751 108).card = 20`, `35 ↦ 4`, `385 ↦ 0` | example at line 2877; kernel `decide` | V: blind_192751_five, blind_192751_thirtyFive, blind_192751_threeEightyFive |
| `scalarOrbit r a k = a → 2^k * ∏ i ∈ range k, x_i = ∏ i ∈ range k, (if x_i % 2 = 0 then x_i else 3 * x_i + r)`; for odd `r` with `¬ 3 ∣ r`, `a > 0` and a cycle of `k` distinct states with `t` odd states: `2^k ≤ (r + 3) * 2^(2 * t + 2 * ((r + 8) / 9 - 1))`; if moreover `8 * t < 3 * k`: `2^k < (r + 3)^4 * 2^(8 * ((r + 8) / 9 - 1))` | eq:companionrank, eq:companionperiod (manuscript 875–886); cycle multiplier identity, ranking of integers coprime to 6, binomial bound; the product estimate is proved, not assumed | V: cycle_multiplier_identity, companion_rank_two_pow_bound, companion_cycle_period_power_bound |
| `r > 245·10⁹` for the companion denominator of an integer cycle | manuscript 888; needs the external bound on the number of odd steps (Hercher) as the explicit hypothesis `hHercher` | Conditional: companion_denominator_gt_245b_of_integer_cycle |
| first `n` parities of two numerators over odd `q` agree iff `2^n ∣ x − y`; the parity word map is a bijection from residues modulo `2^n`; finite certification variant | manuscript 778; two-sided parity coding | V: scalar_parity_prefix_iff, parityWord_residue_bijective, complement_certificate_iff |

Limitations: `E₂` is the type `ℤ_[2] × ℤ_[2]` with the max-norm distance; the ring `ℤ₂[ω]` is not constructed, and the common-prefix metric is normalized as `2^{-n}` at first disagreement `n`. The finite inequality of thm:growthdistortion is stated for numerators over a fixed odd denominator. The density statement of cor:criticalscarcity has a hypothesis that no known orbit satisfies. thm:blindtrace is stated for integer witnesses, with `compatible_pos_witness` giving positive ones. The row marked Conditional is not a verified manuscript claim: its external input is a hypothesis.

### 18 December (second entry) — lem:cert, thm:lifts, thm:periodlock, thm:order, thm:sparse, thm:precision; thm:s4 in rational form

Verified by local `lake build` and `lake env lean Audit.lean` at `3d6b0ad` (3,263 jobs; 3,781 declarations within [propext, Classical.choice, Quot.sound]); per-commit numbers in [INVENTORY.md](INVENTORY.md) §1. New modules since the entry below: `HeightBound`, `Examples`, `LabelPermutations`, `PeriodOrder`, `PeriodicTail`, `WeylOrbits`, `Lifts`. Exact statements, encodings and limits: INVENTORY §3.3, §3.8–§3.13.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `(2:ℤ)^w.length ∣ v * colorScale w - 1 → ((∃ y, coloredFollows w x y) ↔ (2:ℤ)^w.length ∣ x.1 + v * (colorCarry w).1 ∧ (2:ℤ)^w.length ∣ x.2 + v * (colorCarry w).2)` | lem:cert, residue sentence; `colored_affine_iff`, coprimality of `2^k` and `3^s` | V: exists_coloredFollows_iff_residue |
| `colorItinerary k x' = colorItinerary k x ↔ (2:ℤ)^k ∣ x'.1 - x.1 ∧ (2:ℤ)^k ∣ x'.2 - x.2`; `(residueBox k).image (colorItinerary k) = colorWordsOfLength k` | cylinder ↔ residue class modulo `2^k E`; all `4^k` words occur | V: colorItinerary_eq_iff, image_colorItinerary_residueBox |
| `(2:ℤ)^k ∣ v * 3^s - 1 → ((∀ i < k, colorOf (orbit (a, n - a) i) ≠ .omegaSq) ↔ ∃ S ⊆ range s, (2:ℤ)^k ∣ a + v * ∑ i ∈ S, maskWeight (scalarParityWord k n) i)` with `s = colorMaskCount (scalarParityWord k n)` | thm:lifts; residue form of lem:cert, two-color words ↔ subsets of odd positions | V: split_lifts_iff_residue |
| `S ≠ S' → ¬ (2:ℤ)^b.length ∣ (∑ i ∈ S, maskWeight b i) - ∑ i ∈ S', maskWeight b i` for `S, S' ⊆ range (colorMaskCount b)`; exactly `2^s` residues in `[0, 2^k)` lift | thm:lifts, distinct residues; uniqueness of the colored coding | V: maskWeight_subsetSum_ne, split_lifts_card |
| lifting for `k` steps with both coordinates positive for all `i ≤ k` ↔ `1 ≤ a ≤ n - 1` and the residue condition | thm:lifts, last sentence | V: split_positive_lift_iff |
| of the splits `1 ≤ a ≤ 26` of 27 exactly `13, 14` avoid `ω²` for 24 steps, none for 25; `scalarOrbit 1 27 i ≥ 27` for `i < 59`, `scalarOrbit 1 27 59 = 23` | manuscript line 189; kernel `decide` | V: split27_survivors_24, split27_survivors_25, scalarOrbit27_ge, scalarOrbit27_drop |
| `0 < p → orbit z p = z → (IsLeast {r \| 0 < r ∧ orbit z r = z} n ↔ IsLeast {r \| 0 < r ∧ ∀ i, code z (i + r) = code z i} n)` | thm:periodlock; strict order preserved along a common binary branch | V: period_lock_isLeast, period_lock_minimalPeriod |
| `0 < d → integralReturnPoints (List.replicate d b).flatten = integralReturnPoints b` | line 203, first sentence | V: integralReturnPoints_replicate |
| `OffAxis z → g ≠ h → orbit (weylAct g z) n ≠ orbit (weylAct h z) m`; six pairwise disjoint cycles of equal minimal period for a periodic off-axis point | line 203, second part; sign invariance of `a`, `b`, `a − b` | V: weylAct_orbit_ne, weyl_six_cycles |
| for `OddDen₂ z`, `q` least with `qz` integral, `z` periodic with binary period `k`: `ratStep^[e * k] z = z ↔ (q:ℤ) ∣ (2^k)^e - (3^s)^e`; if `k` is the least binary period and `u * 2^k = 3^s` in `ZMod q` then the least period is `k * orderOf u` | thm:order; block identity, integer gap argument, lowest terms | V: rat_block_return, rat_least_period_orderOf, rat_ratio_unit_existsUnique |
| least return time 2 and least binary period 1 for the numerator `(-3, -2)` over denominator 5 | example `−(3+2ω)/5` | V: rationalExample_period_lock_fails |
| `q % 2 = 1 → q.natAbs ≤ Q → (∀ x ∈ s, ScalarPeriodic q x) → ∑ x ∈ s.filter (fun x => (Q:ℤ) ≤ abs x), 1 / abs (x:ℚ) ≤ 1824` | thm:sparse eq. (tail) for periodic points; iterates are injective on periodic points | V: periodic_reciprocal_bound_abs |
| under the hypotheses of thm:precision: `(4/3)^(m-1) / (heightB q (m-1) * heightB r (m-1)) ≤ abs (x*y)` and `m - 1 < 60 * max (max (abs x) (abs y)) (max q r)` | thm:precision; signed ranking lemma, binomial bound | V: precision_height_bound |
| `(∀ z, OddDen₂ z → RationalRealizes (fun n => σ (ratColorCode z n))) ↔ σ .zero = .zero`; `σ .zero ≠ .zero → ∃ P : Point, ¬ RationalRealizes (fun n => σ (colorOf (orbit P n)))`; 18 permutations move zero | thm:s4 without `E₂`; thm:product on an axis, Weyl images of the expanding line | V (rational form): label_perm_preserves_rational_iff, label_perm_moves_integer_point, card_perm_moving_zero |
| `(cubicPolarity z : ℝ) = 2 * ((toEis z)^3).re`; counts for the words `110` and `11101010`; cells `(1,1)`, `(2,1)`, `(3,2)`, `(5,3)` of tab:counts | manuscript 121–175; kernel `decide` | V: cubicPolarity_eq_two_re_cube, word110_returns, word11101010_returns_eq, tab_counts_5_3 |

Limitations: thm:s4 is stated through rational realizability of relabeled codes; the identification with the manuscript's statement on `E₂` needs the coding bijection `Q`, which is not a Lean theorem. thm:order and thm:periodlock concern purely periodic points; counts are of marked returns. Cells `(8,5)` and `(11,7)` of tab:counts are not kernel-checked. The asymptotic sentence after thm:precision is not formalized.

### 18 December — local verification; exact counts, carry triangle, critical exponent, rational transport

Verified by local `lake build` and `lake env lean Audit.lean` at `8cdcf89` (3,256 jobs; 2,956 declarations within [propext, Classical.choice, Quot.sound]). This supersedes the "queued" paragraph below; the four candidates of `8f390c1` are V since the baseline build at `1616d4d`. Full record, encodings and limits: [INVENTORY.md](INVENTORY.md). Per-claim audit of the manuscript: [audit/](audit/).

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `0 < colorMaskCount b → (returnPointsWithSupport b 1).card = if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then 3 else 0` | cor:count, vertices; monochromatic words, `colorMonoWord_return_iff` | V: integralVertexPoints_card |
| `0 < colorMaskCount b → (returnPointsWithSupport b 2).card = if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then 3 * (maskZeroCount b - 2) else 0` | cor:count, open edges; three relabeled edges pairwise disjoint; index-subset count `edgeZeroResidueChoices_card` | V: integralEdgePoints_card |
| `(integralInteriorPoints b).card = (interiorPartitions b).card` and `6 ∣ (returnPointsWithSupport b 3).card` | cor:count, interior; ordered triples of index sets ↔ three-color words | V: integralInteriorPoints_card_partitions, integralInteriorClass_six_dvd |
| `b ≠ [] → (x ∈ integralReturnPoints b ↔ orbit x b.length = x ∧ (List.range b.length).map (code x) = b)` | the counted set is the set of k-step returns of the actual map | V: mem_integralReturnPoints_iff_orbit |
| `0 < colorOddCount w → coloredRealCandidate w ∈ carryTriangle w`, and membership of the candidate in a vertex / open edge / interior ↔ one / two / three colors used | thm:triangle; barycentric coordinates `(A/H, B/H, G/H)`, convex hull in `ℝ × ℝ`, transfer to `ℂ` | V: coloredRealCandidate_mem_carryTriangle, coloredRealCandidate_eq_vertex_iff', coloredRealCandidate_mem_openSegment_iff, coloredRealCandidate_mem_interior_iff |
| `0 < colorOddCount w → coloredFollows w x x → ((x.1 : ℝ), (x.2 : ℝ)) ∈ frontier (carryTriangle w) → colorDenom w ∣ colorWeightSum w`; under the same hypotheses a return on an axis is the corresponding vertex | thm:triangle, last two clauses | V: return_frontier_dvd, return_axis_eq_vertex |
| `Subcritical w ↔ lowerExponent w < 1` with `lowerExponent w = liminf (oddCount w n / n) * logb 2 3` | manuscript 300–305 | V: subcritical_iff_lowerExponent_lt_one |
| `OddDen₂ z → lowerExponent (fun n => ratBinaryOdd (ratStep^[n] z)) < 1 → ∃ i j, i < j ∧ ratStep^[i] z = ratStep^[j] z` | thm:subcritical for rational points with odd denominators | V: rational_point_lowerExponent_repeat |
| `liminf (log (3^(oddCount w n) / 2^n) / n) = (lowerExponent w - 1) * log 2` | thm:fiberdim, growth-rate sentence only | V: liminf_log_multiplier |
| `OddDen x → OddDen y → (∀ n, ratParity (ratT^[n] x) ≠ ratParity (ratT^[n] y)) → (∃ i j, i < j ∧ ratT^[i] x = ratT^[j] x) ∧ (∃ i j, i < j ∧ ratT^[i] y = ratT^[j] y)` | thm:product over ℚ ∩ ℤ₂ | V: complementary_rational_both_periodic |
| `step (mulOmega z) = mulOmega (step z)`, `step (conjPoint z) = conjPoint (step z)`, `step (n, 0) = (scalarStep 1 n, 0)` | symmetries and axes of eq:pair | V: step_mulOmega, step_conjPoint, step_axis_one |
| `coloredFollows w x y ↔ 3^(colorOddCount w) * toEis x + toEis (colorCarry w) = 2^w.length * toEis y` | lem:cert in the complex plane, `toEis (a, b) = a + b·exp(2πi/3)` | V: coloredFollows_iff_toEis |

Limitations: `Point = ℤ × ℤ` and `ℚ × ℚ` encodings; `ℤ[ω]`, `𝔽₄`, `E₂`, the coding `Q`, the fibers `X_w` and Hausdorff dimension are not constructed, so the dimension statement of thm:fiberdim is paper-only. `s > 0` is retained wherever the manuscript needs it and is necessary. Counts are of returning starting points for a fixed binary word, not of primitive cycles. A non-integral rational candidate is only the solution of the closing equation; that it follows the colored itinerary under the extended map is not proved in Lean.


Candidate source [8f390c1f81b4437d2fc15059ae8ae49247dff7da](https://github.com/h2ocoder/colored-carry-geometry/commit/8f390c1f81b4437d2fc15059ae8ae49247dff7da), exact push [job 154840670451](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50206656297/job/154840670451): queued; actual raw log request returned 404 BlobNotFound. Four new theorems remain C. Comparison reports 89 added Entropy lines and audit additions only, no deletions. Check exact job before further source edits. Prior V baseline 2,082 audited declarations at e95a7738768a4bf1cde5d931b04b6877c066e5a0.

### 17 December — edge relabeling verified; distinct relabeled edge points candidate

Actual [job 154814406633](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50198747133/job/154814406633) raw logs confirm checkout `e95a7738768a4bf1cde5d931b04b6877c066e5a0`, 1,222 successful build jobs, 2,082 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. V at that exact source commit: colorMem_map_equiv_iff [propext, Quot.sound], colorMap_equiv_cancel [Quot.sound], mem_integralRelabeledEdgeWords_iff, integralRelabeledEdgeWords_card, integralRelabeledEdgeWords_card_zeroResidue [all three allowed]. Supersedes C rows below; +7 includes auxiliary declarations. Tests, lint and independent replay were not established. Starting head `45963409413be7a68b7b44a3b7dae40940ba12d8` differs only in the two audit documents; no push workflow for that documentation head.

This source candidate transfers relabeled marked words to distinct returning points and proves a sufficient pairwise disjointness condition (a forbidden color on one edge is required on the other). The zero-fixing premise is retained, and the exact count retains positive odd count. Disjointness uses uniqueness of a returning word at a point with a fixed binary mask, not just distinct word sets. No new claims of verification until exact source CI passes. Still need concrete representatives, three-edge disjoint union and exhaustive support classification, indexed subset bijection, signed modulus bridge, and real geometry. The manuscript cor:count proof was revisited (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9), together with root imports, backlog, status, inventory and Entropy. Screened Parity, Sparsity, Precision, Contraction, Period, HeightOperator, Overlap, Shear, PrimeCuts and CarryFrequency for obvious source admissions; none detected by this limited scan. Local Lean/lake absent; direct GitHub DNS failed. Full corpus semantic audit and analytic formalization remain incomplete. Discovery paused; manuscript and main untouched.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `e .zero = .zero → (x ∈ integralRelabeledEdgePoints v e ↔ ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧ e CarryColor.omegaSq ∉ w ∧ e CarryColor.one ∈ w ∧ e CarryColor.omega ∈ w ∧ coloredFollows w x x)` | cor:count; relabeled-word membership, colorReturnPoint_follows, colored_return_unique | C: mem_integralRelabeledEdgePoints_iff |
| `e .zero = .zero → (integralRelabeledEdgePoints v e).card = (integralRelabeledEdgeWords v e).card` | fixed-mask scale and length equality, colored_return_word_unique, Finset.card_image_iff | C: integralRelabeledEdgePoints_card |
| `e .zero = .zero → 0 < colorMaskCount (colorBinaryMask v) → (integralRelabeledEdgePoints v e).card = if colorDenom v ∣ colorWeightSum v then (edgeZeroResidueChoices v).card - 2 else 0` | preceding cardinality and integralRelabeledEdgeWords_card_zeroResidue | C: integralRelabeledEdgePoints_card_zeroResidue |
| `e .zero = .zero → f .zero = .zero → (e CarryColor.omegaSq = f CarryColor.one ∨ e CarryColor.omegaSq = f CarryColor.omega) → Disjoint (integralRelabeledEdgePoints v e) (integralRelabeledEdgePoints v f)` | both point-membership theorems, fixed-mask return word uniqueness, incompatible support | C: integralRelabeledEdgePoints_disjoint |

Limitations: zero-fixing required for mask/return transport (swap zero and one on [zero] changes mask). Empty mask has coincident endpoints, so positive odd-count remains necessary for endpoint subtraction. Disjointness does not follow for identical permutations: mask 110 has six integral edge points across the three edges, two on each. This is not a count of primitive cycles. The disjointness hypothesis is explicit; its instantiation for all distinct missing nonzero colors is a separate obligation.

Candidate source [e95a7738768a4bf1cde5d931b04b6877c066e5a0](https://github.com/h2ocoder/colored-carry-geometry/commit/e95a7738768a4bf1cde5d931b04b6877c066e5a0), exact push [job 154814406633](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50198747133/job/154814406633): in progress, raw logs returned 404 BlobNotFound. All five candidates remain C. Compare to starting head reports 92 added Entropy lines and documentation additions only, no deletions. Local Lean/lake absent and direct GitHub DNS failed on this run. Check exact job before further source edits.

### 17 December — ordered subset weights verified; edge relabeling candidate

Actual [job 154781891738](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50189219583/job/154781891738) raw logs confirm checkout `8c1c38b010b4b031b2e266a6df9127032792243d`, 1,222 successful build jobs, and 2,075 declarations under ColoredCarry audited within [propext, Classical.choice, Quot.sound]. V at that exact commit: edgeMaskWeights_length (propext), edgeSelectedSum_edgeMaskWeights and mem_edgeZeroResidueChoices_iff_weighted (all three allowed axioms). Supersedes C rows below; +29 includes auxiliary declarations. Independent nanoda replay skipped. Starting head 6b3abeb9f1455b101351bfaa20f8e7cae8ecfa36 differs from source only in two audit documents.

This source commit appends a candidate finite relabeling image family and five lemmas for cor:count. The membership theorem explicitly requires a zero-fixing permutation; cardinality of the image itself only requires bijectivity. The positive odd-count premise remains for endpoint subtraction. These are marked-word counts, not yet all three edges, point counts for the relabeled edges, real geometry or indexed subset cardinality. No candidates are V until exact-commit CI logs pass. See inventory for exact statements. Re-read status, backlog, inventory, root imports, Entropy, manuscript cor:count (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9); screened Symbolic, Rational, CompanionBound, ParityCoding, IntegralComplement, DenominatorClock, GlobalClock, TotientBound, SuccessorCapacity and FiniteHeight for obvious admission tokens, none detected by limited screening. Complete semantic audit, independent replay and analytic formalization remain open. Main and manuscript untouched; discovery paused.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `e c ∈ w.map e ↔ c ∈ w` | List.mem_map, equivalence injectivity | C: colorMem_map_equiv_iff |
| `(w.map e).map e.symm = w` | list induction, inverse law | C: colorMap_equiv_cancel |
| `e .zero = .zero → (w ∈ integralRelabeledEdgeWords v e ↔ colorBinaryMask w = colorBinaryMask v ∧ e CarryColor.omegaSq ∉ w ∧ e CarryColor.one ∈ w ∧ e CarryColor.omega ∈ w ∧ (∃ x : Point, coloredFollows w x x))` | cor:count; fixed-edge membership, relabeling invariance of mask and return existence, preceding two lemmas | C: mem_integralRelabeledEdgeWords_iff |
| `(integralRelabeledEdgeWords v e).card = (integralFixedEdgeWords v).card` | image cardinality, inverse law | C: integralRelabeledEdgeWords_card |
| `0 < colorMaskCount (colorBinaryMask v) → (integralRelabeledEdgeWords v e).card = if colorDenom v ∣ colorWeightSum v then (edgeZeroResidueChoices v).card - 2 else 0` | fixed-edge endpoint formula, preceding cardinality | C: integralRelabeledEdgeWords_card_zeroResidue |

Limitations: moving zero can change the binary mask, e.g. swap zero and one on [zero]. For a geometric edge the permutation must fix zero. Arbitrary bijections still preserve cardinality of the image, not its interpretation as an edge. At s=0 the two endpoints coincide. All new statements are candidate only; no local build in this run.


### 17 December — fixed-edge point correspondence verified; ordered subset weights candidate

Candidate source [8c1c38b010b4b031b2e266a6df9127032792243d](https://github.com/h2ocoder/colored-carry-geometry/commit/8c1c38b010b4b031b2e266a6df9127032792243d), exact push [job 154781891738](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50189219583/job/154781891738): in progress, raw log request returned 404 BlobNotFound. All three new declarations remain C. Source compare confirms 64 added Entropy lines and audit additions only, no deletions. Check this exact job before additional source edits.

Actual [job 154748338343](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50179498876/job/154748338343) raw logs on source commit [0c4e00ea96fc179b363a45ed5a8f77167aa5be98](https://github.com/h2ocoder/colored-carry-geometry/commit/0c4e00ea96fc179b363a45ed5a8f77167aa5be98) report 1,222 successful build jobs (including the repeat build before the audit), 2,046 declarations under ColoredCarry audited, all within [propext, Classical.choice, Quot.sound]. Explicit axiom prints at Entropy.lean:2143–2145 show the same allowlist for mem_integralFixedEdgePoints_iff, integralFixedEdgePoints_card and integralFixedEdgePoints_card_zeroResidue. **V at that exact source commit**; supersedes the C rows below. Increase of five includes auxiliaries, not five research theorems. Comparison to starting head 5da23a8fcfc906df9abc39608afa2bdd8f6651bf shows only two audit documents changed. No workflow runs for the documentation-only head.

Three new candidates implement the ordered positive-position weight list and Boolean selection sum, a prerequisite for the explicit indexed subset count in manuscript cor:count. No verification claimed for these additions until exact source CI. The weights are generated in increasing binary-position order, skipping zero positions, using the suffix odd count as the exponent of 3. The earlier colorIndexedTerms_get_ordinal lemma gives the corresponding per-position exponent; the formal ordinal-index bijection and full finite-subset cardinality remain separate. Signed D is retained; conversion to modulus |D| is another explicit bridge. The length condition is necessary for a correspondence to subsets of the prescribed ordinal set (extra choices would otherwise be ignored). Main and manuscript untouched, discovery paused.

Root imports, backlog, status, inventory, Entropy and manuscript cor:count revisited. Nine further imported modules (TraceRatio, MergedEndpoint, EvenCharge, DropSum, DualSum, QuarterShift, OrderedSums, EndpointDefect, InverseLift) fetched and screened for obvious source admissions; none detected by this limited scan. This is not a full semantic corpus audit. Local Lean/lake absent; direct GitHub DNS failed. No independent local kernel replay or manuscript recompilation. Other-edge transport, real convex geometry, analytic bridges and complete corpus audit remain open.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `(edgeMaskWeights j b).length = colorMaskCount b` | mask induction, length recursion | C: edgeMaskWeights_length |
| `t.length = colorMaskCount b → edgeSelectedSum (edgeMaskWeights j b) t = (2:ℤ)^j * colorMass .one (colorEdgeWord b t)` | mask/choice induction, colorScale_eq, colorMaskCount_binary, colorEdgeWord_mask, ring arithmetic | C: edgeSelectedSum_edgeMaskWeights |
| `t ∈ edgeZeroResidueChoices v ↔ t.length = colorMaskCount (colorBinaryMask v) ∧ colorDenom v ∣ edgeSelectedSum (edgeMaskWeights 0 (colorBinaryMask v)) t` | preceding mass equality, mem_edgeZeroResidueChoices_iff | C: mem_edgeZeroResidueChoices_iff_weighted |


### 17 December — endpoint subtraction verified; fixed-edge point correspondence candidate

Candidate source [`0c4e00ea96fc179b363a45ed5a8f77167aa5be98`](https://github.com/h2ocoder/colored-carry-geometry/commit/0c4e00ea96fc179b363a45ed5a8f77167aa5be98), exact push [CI job 154748338343](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50179498876/job/154748338343): queued at lookup; raw logs returned 404 BlobNotFound. All three remain C. Compare to prior head confirms 55 appended Entropy lines and audit-document additions only; no deletions. Check exact job before further Lean edits.

Actual [job 154717387908](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50170623317/job/154717387908) raw logs confirm checkout `a568de1fe428d880566cae00be7889b262a26205`, 1,222 successful build jobs and 2,041 audited declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. **V at this exact commit**: mem_edgeZeroResidueChoices_iff, edgeZeroResidueChoices_endpoints, edgeZeroResidueChoices_eq_insert, edgeProperResidueChoices_card, integralFixedEdgeWords_card_zeroResidue (all three allowed axioms), and edgeBool_eq_replicate_of_absent (propext). The +11 includes auxiliaries. The subsequent head `032151491d640287215f5f8773522854e0ea32ed` differs only in the two audit documents and has no separate push workflow. No CI status inferred for new source.

New source in this commit appends three candidate theorems to Entropy.lean; C until exact push build and audit logs pass. Proof source is cor:count, using the established interior point correspondence pattern.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `x ∈ integralFixedEdgePoints v ↔ ∃ w : List CarryColor, colorBinaryMask w = colorBinaryMask v ∧ CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ coloredFollows w x x` | finite image, mem_integralFixedEdgeWords_iff, colorReturnPoint_follows, colored_return_unique | C: mem_integralFixedEdgePoints_iff |
| `(integralFixedEdgePoints v).card = (integralFixedEdgeWords v).card` | finite image injectivity, equal mask implies equal length/scale, colored_return_word_unique | C: integralFixedEdgePoints_card |
| `0 < colorMaskCount (colorBinaryMask v) → (integralFixedEdgePoints v).card = if colorDenom v ∣ colorWeightSum v then (edgeZeroResidueChoices v).card - 2 else 0` | preceding cardinality equality and verified integralFixedEdgeWords_card_zeroResidue | C: integralFixedEdgePoints_card_zeroResidue |

Full two-color support guarantees nonempty words, required for unique returning point (empty word returns at every point). Fixed mask is essential to the stated injectivity argument. The positive odd count ensures distinct endpoints; s=0 invalidates the two-endpoint additive identity. This remains a fixed-edge count in terms of Boolean residue choices, not yet the indexed subset sum, all three edges, real relative interior or primitive cycles. No changes to earlier premises or statements. Re-read root (48 imports), Entropy, status, backlog, inventory and manuscript cor:count/thm:triangle (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; thm:product and critical-dimension labels intact). Retrieved and screened 15 modules (HeightOperator, Overlap, Shear, PrimeCuts, CarryFrequency, WindowDivisors, MixedDigits, ShellCrossing, TraceRecovery, Transition, ResonantClosure, PrefixGap, RotationGap, OrbitFingerprint, RuleQueries); no obvious source admission tokens detected outside excluded comment/print lines, not a semantic audit or assertion of new coverage. Local Lean/lake absent and direct GitHub DNS failed in this run. No independent replay, full corpus audit or manuscript compilation performed. Discovery paused; main and manuscript untouched.

### 17 December — residue-family count verified; endpoint subtraction candidate

Candidate source commit [`a568de1fe428d880566cae00be7889b262a26205`](https://github.com/h2ocoder/colored-carry-geometry/commit/a568de1fe428d880566cae00be7889b262a26205), exact push [CI job 154717387908](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50170623317/job/154717387908): in progress at lookup; raw logs 404 BlobNotFound. All six candidates remain C. The source comparison shows 132 appended Entropy lines and audit-document additions only; no deletions.

Actual [job 154677174238](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50159187274/job/154677174238) raw logs confirm exact checkout `04402550d1ec3e63452d2c92ec399d7a9417b54f`, 1,222 successful build jobs, and 2,030 declarations under ColoredCarry audited against [propext, Classical.choice, Quot.sound] with no exceptions. All four lemmas in the preceding entry are **V at this exact commit**: mem_edgeBoolWordsOfLength_iff, mem_edgeProperResidueChoices_iff, mem_integralFixedEdgeWords_iff, integralFixedEdgeWords_card (all three allowed axioms). The +20 includes auxiliary declarations. Independent nanoda replay was skipped. Comparison to starting head `cc6505a62adb3103540a27602a0b123ff3ec3128` showed only STATUS and FORMALIZATION additions after that source commit.

New candidate proofs in Entropy.lean (this commit) for cor:count, no claims of verification until exact CI logs are retrieved:

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `t ∈ edgeZeroResidueChoices v ↔ t.length = colorMaskCount (colorBinaryMask v) ∧ colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t)` | length enumeration, filter | C: mem_edgeZeroResidueChoices_iff |
| `(!q) ∉ t → t = List.replicate t.length q` | Boolean list induction | C: edgeBool_eq_replicate_of_absent |
| `colorDenom v ∣ colorWeightSum v → List.replicate (colorMaskCount (colorBinaryMask v)) true ∈ edgeZeroResidueChoices v ∧ List.replicate (colorMaskCount (colorBinaryMask v)) false ∈ edgeZeroResidueChoices v` | inverse choice encoding, absent-color mass zero, total mass, fixed-mask invariance | C: edgeZeroResidueChoices_endpoints |
| `colorDenom v ∣ colorWeightSum v → edgeZeroResidueChoices v = insert (List.replicate (colorMaskCount (colorBinaryMask v)) true) (insert (List.replicate (colorMaskCount (colorBinaryMask v)) false) (edgeProperResidueChoices v))` | endpoint membership, constant Boolean lists, filter | C: edgeZeroResidueChoices_eq_insert |
| `0 < colorMaskCount (colorBinaryMask v) → colorDenom v ∣ colorWeightSum v → (edgeProperResidueChoices v).card + 2 = (edgeZeroResidueChoices v).card` | endpoint set equality, distinct endpoints, neither proper, insertion cardinalities | C: edgeProperResidueChoices_card |
| `0 < colorMaskCount (colorBinaryMask v) → (integralFixedEdgeWords v).card = if colorDenom v ∣ colorWeightSum v then (edgeZeroResidueChoices v).card - 2 else 0` | verified fixed-edge count, candidate endpoint subtraction, natural arithmetic | C: integralFixedEdgeWords_card_zeroResidue |

Limitations: when s=0 the endpoints are identical (one empty list), so the additive two-cardinality identity is false. The manuscript explicitly assumes s>0 before thm:triangle and cor:count. When D does not divide H, the all-true endpoint need not belong to the residue family (e.g. mask of [one,zero,zero]: D=5, H=1). The count remains for marked words, and is not yet identified with the manuscript's indexed subsets, all three edges or distinct points. No changes to hypotheses or prior theorem statements. Local Lean/lake absent and direct GitHub DNS failed. Re-read root imports, Entropy, manuscript thm:triangle/cor:count, status, backlog and inventory; retrieved and screened 24 further imported modules for obvious source admissions, not a full semantic audit. Remaining modules batch hit tool call limit. Independent proof review and whole corpus claim audit incomplete. Manuscript unchanged (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; thm:product and critical dimension preserved). Discovery paused. Check exact candidate CI before additional source edits.

### 17 December — support and return criteria verified; finite fixed-edge residue families candidate

Actual [job 154634805080](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50147167564/job/154634805080) raw logs confirm checkout `a18b073286b584a5f007077f3a0a56c1e74386f6`, 1,222 successful build jobs, root axiom audit 2,010 declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. **V at this exact commit**: colorEdgeChoices_true_mem and colorEdgeChoices_false_mem (propext), colorEdgeWord_proper_iff and colorEdgeWord_return_iff (all three allowed axioms). This supersedes C in the historical entry below. Independent nanoda replay, lint and standalone tests skipped. Comparison to starting branch showed only the two research audit documents changed since the built source.

New [candidate source 04402550d1ec3e63452d2c92ec399d7a9417b54f](https://github.com/h2ocoder/colored-carry-geometry/commit/04402550d1ec3e63452d2c92ec399d7a9417b54f) appends finite Boolean choice enumeration, zero-residue and proper-residue filters, and the fixed-reference-edge word family, with four candidate lemmas. Exact push [job 154677174238](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50159187274/job/154677174238) subsequently appeared; in_progress, raw logs returned 404 BlobNotFound. No candidate verification claimed. No changes to prior statements, admissions or new axioms.

The finite family counts marked words, not primitive cycles or arbitrary real triangle points. The mass divisibility predicate has not yet been connected to the explicit indexed subset sum in the manuscript; exclusion of exactly two distinct endpoints needs positive odd count and D dividing H. The other two edges and transfer to distinct points remain separate. Re-read status, backlog, inventory, 48 root imports, Entropy, Symbolic, Rational and manuscript thm:triangle and cor:count (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; critical dimension and complementary product labels present). Full module rescan and corpus proof audit, local Lean build, independent replay and manuscript compilation remain incomplete. Discovery paused; main and manuscript untouched. Check exact candidate CI before any further Lean edits.

| Exact statement (namespace ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `t ∈ edgeBoolWordsOfLength n ↔ t.length = n` | induction, explicit Boolean alphabet, finite image and union membership | C: mem_edgeBoolWordsOfLength_iff |
| `t ∈ edgeProperResidueChoices v ↔ t.length = colorMaskCount (colorBinaryMask v) ∧ colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t) ∧ true ∈ t ∧ false ∈ t` | two nested filters, membership in length enumeration | C: mem_edgeProperResidueChoices_iff |
| `w ∈ integralFixedEdgeWords v ↔ colorBinaryMask w = colorBinaryMask v ∧ CarryColor.omegaSq ∉ w ∧ CarryColor.one ∈ w ∧ CarryColor.omega ∈ w ∧ (∃ x : Point, coloredFollows w x x)` | exact mask, two inverse laws, verified proper/return equivalences; manuscript cor:count | C: mem_integralFixedEdgeWords_iff |
| `(integralFixedEdgeWords v).card = if colorDenom v ∣ colorWeightSum v then (edgeProperResidueChoices v).card else 0` | image injectivity on correct-length Boolean choices via roundtrip; empty case | C: integralFixedEdgeWords_card |


### 17 December — fixed-edge encoding verified; support and return criteria candidate

Actual [job 154587835997](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50133800200/job/154587835997) raw logs show checkout `dd86063abe352ec45bc99146899db8612813bbf1`, 1,222 successful build jobs and root axiom audit of 2,006 declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. **V at this exact commit** for colorMaskCount_binary, colorEdgeChoices_length, colorEdgeWord_no_omegaSq and colorEdgeWord_roundtrip (propext), colorEdgeWord_mask (no axioms), colorEdgeChoices_roundtrip (all three allowed axioms). This supersedes the pending labels in the preceding chronological entry; +49 includes generated definitions/auxiliaries, not 49 research claims. Independent nanoda replay, lint and standalone tests not performed. Comparison to starting head 6da0ab40cd779eaa9262c3354af7ee3b23c2e4cc showed only FORMALIZATION and STATUS changes.

New [source a18b073286b584a5f007077f3a0a56c1e74386f6](https://github.com/h2ocoder/colored-carry-geometry/commit/a18b073286b584a5f007077f3a0a56c1e74386f6) appends four candidates to Entropy.lean, preserving all prior statements. [Exact source job 154634805080](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50147167564/job/154634805080) queued at lookup; no build/audit verification yet. All four remain C. Comparison to starting head reports only 53 appended lines in Entropy.lean. Main and manuscript not modified; discovery remains paused.

| Exact statement (Lean names in ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `true ∈ colorEdgeChoices w ↔ CarryColor.one ∈ w` | encoder recursion and constructor induction | C: colorEdgeChoices_true_mem |
| `CarryColor.omegaSq ∉ w → (false ∈ colorEdgeChoices w ↔ CarryColor.omega ∈ w)` | encoder recursion and constructor induction; absent-color premise excludes loss of omegaSq | C: colorEdgeChoices_false_mem |
| `t.length = colorMaskCount b → ((CarryColor.one ∈ colorEdgeWord b t ∧ CarryColor.omega ∈ colorEdgeWord b t) ↔ true ∈ t ∧ false ∈ t)` | verified inverse, decoder absence, preceding membership lemmas; manuscript cor:count | C: colorEdgeWord_proper_iff |
| `(∃ x : Point, coloredFollows (colorEdgeWord (colorBinaryMask v) t) x x) ↔ (colorDenom v ∣ colorMass .one (colorEdgeWord (colorBinaryMask v) t) ∧ colorDenom v ∣ colorWeightSum v)` | colored_edge_return_iff, colorMass_zero_iff, decoder mask and absence, fixed-mask H/D invariance | C: colorEdgeWord_return_iff |

The return criterion holds even for a total decoder with malformed choice length; the proper-subset equivalence needs exact length (e.g. b=[] and t=[true,false] is a counterexample without it). False-choice membership needs absent omegaSq (w=[omegaSq] is a counterexample). Positive odd count is still necessary for excluding two distinct monochromatic endpoints in the finite count. Residue-filter cardinality, selected indexed weight sum, transport to other edges, geometric point correspondence and analytic bridges remain open. No claim that arbitrary affine triangle points return, or that marked words count primitive cycles.

Re-read STATUS, Backlog, FORMALIZATION, 48 root imports, Entropy source and relevant Rational and Symbolic declarations, manuscript cor:count from blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Attempted whole-root module retrieval exceeded the tool call limit; no completed source rescan or corpus claim audit, local Lean build, independent replay or manuscript compilation claimed. Critical dimension and complementary product untouched. Check exact candidate CI before any further Lean changes; repair failures first.


### 17 December — affine face criteria verified; fixed-edge subset encoding candidate

Actual [job 154548776879](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50122695072/job/154548776879) raw logs confirm checkout `9880030f62cdefbb297e7191beb44bb70af6d14b`, 1,222 successful build jobs, successful root axiom audit of 1,957 declarations under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. **V at this exact commit** for colorDenom_eq_of_mask_eq and colorWeightSum_eq_of_mask_eq (propext, Quot.sound), colored_return_mass_coordinates, colored_return_full_support_iff_strict and mem_integralInteriorPoints_iff_strict (all three permitted axioms). This supersedes the pending labels in the preceding entry; +16 includes definitions/auxiliaries, not 16 independent claims. Independent nanoda replay, lint and standalone tests skipped. Comparison to starting head 82bfb28a7ef4f5c79570c76c893c93fe478c6033 showed only FORMALIZATION and STATUS changes.

New candidate [dd86063abe352ec45bc99146899db8612813bbf1](https://github.com/h2ocoder/colored-carry-geometry/commit/dd86063abe352ec45bc99146899db8612813bbf1) adds a Boolean choice encoding in Entropy.lean for the existing manuscript cor:count, restricting to the fixed edge with absent omegaSq. Exact push [job 154587835997](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50133800200/job/154587835997) in progress; raw logs returned 404 BlobNotFound at check. All six new declarations remain C until exact build and root audit pass. No changed previous statements, admissions or new axioms. Main and manuscript untouched; discovery paused.

| Exact statement (Lean names in ColoredCarry) | Proof source / dependencies | Status |
|---|---|---|
| `colorMaskCount (colorBinaryMask w) = colorOddCount w` | colorOddCount recursion, mask definition, induction on w | C: colorMaskCount_binary |
| `(colorEdgeChoices w).length = colorOddCount w` | recursive encoding, constructor cases | C: colorEdgeChoices_length |
| `colorBinaryMask (colorEdgeWord b t) = b` | decoder recursion on b; even entries do not consume choices, odd entries use one choice | C: colorEdgeWord_mask |
| `CarryColor.omegaSq ∉ colorEdgeWord b t` | decoder branches, induction | C: colorEdgeWord_no_omegaSq |
| `CarryColor.omegaSq ∉ w → colorEdgeWord (colorBinaryMask w) (colorEdgeChoices w) = w` | induction on w with the absent-color premise | C: colorEdgeWord_roundtrip |
| `t.length = colorMaskCount b → colorEdgeChoices (colorEdgeWord b t) = t` | induction on mask, length equality ensures enough choices at each odd entry and no unused tail | C: colorEdgeChoices_roundtrip |

The Boolean list chooses which of the s odd positions receive color one (true) versus omega (false); the decoder is total but arbitrary-length choice lists need not round-trip. E.g. b=[] and t=[true] lose the extra choice. Encoding omegaSq as false is deliberately lossy outside the absent-color premise (e.g. w=[omegaSq] decodes as [omega]). No support or integrality premise is dropped. The manuscript's cor:count is valid at the paper level for s>0: H>0 and D≠0; a proper nonempty subset is exactly two-color support; when D divides H the empty and full subsets are distinct and admissible. If D does not divide H the verified boundary criterion forbids returns. The exact residue-filter cardinality, Boolean choice mass = indexed subset sum, exclusion of monochromatic endpoints, and transport to the other two edges and distinct integral points are separate obligations. For s=0 there is only one subset and the three vertices coincide, so the 3(Z_w−2) expression must not be asserted. Fixed marked words are not primitive cycles. The verified strict affine criterion likewise still presupposes return existence and is not a real-topological interior theorem.

Re-read STATUS, Backlog, FORMALIZATION, 48 root imports, relevant Entropy, Rational and Symbolic sources, and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 (thm:triangle, cor:count, critical-dimension discussion). Full imported-module rescan and corpus proof audit incomplete; no independent local Lean replay or manuscript compilation performed. No analytic conclusions promoted. Next check actual exact candidate CI before adding any more Lean code; repair failures first. Critical dimension and complementary product statements remain unchanged.


### 17 December — discrete interior point count verified; affine face criteria candidate

Actual [job 154504517903](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50110111861/job/154504517903) raw logs confirm checkout `f8cb87f07910fbccf47fc4a7fed38c688d12f1ec`, 1,222 successful build jobs, 1,941 declarations under ColoredCarry all within [propext, Classical.choice, Quot.sound]. All five point-correspondence declarations printed only permitted axioms: colorScale_eq_of_mask_eq (propext, Quot.sound), colorReturnPoint_follows, mem_integralInteriorPoints_iff, integralInteriorPoints_card, integralInteriorPoints_six_dvd (all three permitted axioms). **V at this exact commit**, superseding the candidate labels in the preceding chronological entry. Increase of nine declarations includes definitions/auxiliaries. Independent nanoda replay, lint and tests skipped. Comparison to starting head a9d0a2a87b835ee4a280468dc1d326090d5a030e shows only FORMALIZATION and STATUS changes. No primitive-cycle count or real-topological conclusion established.

New candidate [9880030](https://github.com/h2ocoder/colored-carry-geometry/commit/9880030f62cdefbb297e7191beb44bb70af6d14b) adds five fixed-mask affine criteria in Entropy.lean without altering existing statements. [Exact source job 154548776879](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50122695072/job/154548776879) in_progress; raw log retrieval returned 404 BlobNotFound; no build/audit verification yet. All five remain C until actual exact build and audit logs pass. Re-read status, backlog, inventory, 48 root imports, Entropy, Symbolic, Rational declarations, manuscript thm:triangle and cor:count from blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; dimension and product labels present. No complete module rescan or full corpus proof audit performed. Main and manuscript untouched, discovery paused.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For w,v with equal colorBinaryMask, D(w)=D(v) | thm:triangle fixed itinerary; mask length and colorScale_eq_of_mask_eq | C: ColoredCarry.colorDenom_eq_of_mask_eq |
| Same premise implies H(w)=H(v) | colorWeightSum recursion; mask-head cases, suffix scale equality and induction | C: ColoredCarry.colorWeightSum_eq_of_mask_eq |
| For any integral return x=(a,b) following w, write U=D(w)a, V=D(w)b. Then 3A=H+2U−V, 3B=H+2V−U, 3G=H−U−V | thm:triangle barycentric arithmetic; colored_return_iff, colorCarry_partition, colorMass_total, integer linear arithmetic | C: ColoredCarry.colored_return_mass_coordinates |
| Under same return premise, every nonzero color occurs iff H+2U−V>0, H+2V−U>0, H−U−V>0 | previous identity, colorMass_nonneg, colorMass_zero_iff; cases on colors | C: ColoredCarry.colored_return_full_support_iff_strict |
| For any reference v and x, x∈integralInteriorPoints(mask v) iff there exists a returning w with mask w=mask v and the three strict inequalities hold at x using H(v),D(v) | mem_integralInteriorPoints_iff, fixed-mask invariance and preceding strict criterion | C: ColoredCarry.mem_integralInteriorPoints_iff_strict |

The expressions are signed-denominator affine numerators, not inequalities obtained by multiplying by a presumed positive D. Both signs of D are covered. For geometric interpretation require positive odd count (H>0) and hence a nonempty word with D≠0. For all-even itineraries H=0 and all three strict inequalities cannot simultaneously hold, so the discrete empty-family result is not a claim of a nondegenerate triangle. The real convex hull/interior bridge (including affine independence over R), exact edge/vertex counting and analytic dependencies remain open. No assertion that arbitrary lattice points satisfying inequalities are periodic: the existential returning-word condition is retained.


### 17 December — fixed-mask word enumeration verified; integral point correspondence candidate

Actual [repair job 154456944418](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50096636676/job/154456944418) completed: raw logs show exact checkout `8a0ae709e133d6f3c98ffe148b246ffc40d58e83`, 1,222 successful build jobs, 1,932 declarations under ColoredCarry audited within propext, Classical.choice, Quot.sound. All four names mem_colorWordsOfLength_iff, mem_integralInteriorWords_iff, integralInteriorWords_closed, integralInteriorWords_six_dvd printed only those permitted axioms. **V at this exact commit**; prior failure/pending entries are historical. Count increase 14 includes generated and auxiliary declarations, not fourteen separate research claims. Comparison to starting research branch shows only the two audit/status documents changed since that source.

New source [f8cb87f07910fbccf47fc4a7fed38c688d12f1ec](https://github.com/h2ocoder/colored-carry-geometry/commit/f8cb87f07910fbccf47fc4a7fed38c688d12f1ec) adds five candidate lemmas transferring the marked-word count to distinct integral returning points. Exact push [job 154504517903](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50110111861/job/154504517903) subsequently appeared, in progress at check; raw log retrieval returned 404 BlobNotFound. No candidate verification claimed. No new axioms/admissions or altered hypotheses in existing statements. Full real triangle/relative interior and exact edge count remain separate obligations. Full corpus proof audit and module rescan incomplete; root imports (48), Entropy, Symbolic, backlog, status and inventory consulted; cor:count read from manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9, dimension/product labels present. No independent local kernel replay or manuscript compilation claimed. Main and manuscript untouched; discovery paused.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For any colored lists w,v with colorBinaryMask w = colorBinaryMask v, colorScale w = colorScale v | cor:count fixed itinerary; induction, head zero/nonzero cases | C: ColoredCarry.colorScale_eq_of_mask_eq |
| If ∃ x:Point, coloredFollows w x x, the chosen representative colorReturnPoint w follows w back to itself | Classical.choose_spec, dependent if; total fallback (0,0) unused for returning words | C: ColoredCarry.colorReturnPoint_follows |
| For any binary list b and x:Point, x∈integralInteriorPoints b iff ∃w, mask(w)=b, every nonzero color occurs in w, and coloredFollows w x x | cor:count; image membership, mem_integralInteriorWords_iff, colorReturnPoint_follows, colored_return_unique; full support implies nonempty | C: ColoredCarry.mem_integralInteriorPoints_iff |
| For all b, card(integralInteriorPoints b)=card(integralInteriorWords b) | Finset.card_image_iff, colored_return_word_unique, mask length and scale equality | C: ColoredCarry.integralInteriorPoints_card |
| For all b, 6 divides card(integralInteriorPoints b) | preceding exact equality and verified integralInteriorWords_six_dvd | C: ColoredCarry.integralInteriorPoints_six_dvd |

The point family is defined as the image of the complete finite marked-word family under the representative function; the exact membership theorem excludes reliance on a search bound. Distinctness is at fixed itinerary, not across arbitrary lengths or masks. Empty words return at every point, so colored_return_unique needs nonempty words; full support supplies this here. No claim yet that this discrete family equals the real open-interior points of the manuscript triangle, nor a count of primitive cycles. The noncomputable representative function is not an enumerator. Check exact CI before any further Lean edits.


### 17 December — fixed-mask enumeration CI failure; explicit alphabet repair

Actual [job 154412596772](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50084175245/job/154412596772) for d9b25054c17bf3feb837c6cbdf75bf64804402f3 failed at Entropy.lean:1411:12: failed to synthesize Fintype CarryColor. All four new printed theorems depend on sorryAx from compiler error recovery; the root axiom audit was skipped. They are failed-build candidates, not verified. Last verified exact source c7e9a1540b22d92dfc0fcea495af51a027ee7527: [actual job 154371973271](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50072655961/job/154371973271), re-read this run, 1,222 successful build jobs, 1,918 declarations within propext, Classical.choice, Quot.sound.

[Repair 8a0ae709e133d6f3c98ffe148b246ffc40d58e83](https://github.com/h2ocoder/colored-carry-geometry/commit/8a0ae709e133d6f3c98ffe148b246ffc40d58e83) replaces Finset.univ with the explicit four-constructor alphabet {zero, one, omega, omegaSq} and proves membership by constructor cases and decide. This preserves the exact enumeration and all four statements/hypotheses; no new axioms, admissions or instances. Exact push workflow lookup initially returned no runs; [branch Actions](https://github.com/h2ocoder/colored-carry-geometry/actions?query=branch%3Aresearch%2Fsu3-weight-lattice). Do not promote any of the four candidates until actual build and root audit pass for the repair. Exact repair [CI job 154456944418](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50096636676/job/154456944418) subsequently appeared and was in progress; raw logs returned 404 BlobNotFound at this check. See preceding fixed-mask table for exact statements/dependencies. The complete point-count correspondence still requires a nonempty itinerary (empty word returns at every point), whereas the fully supported marked-word family is empty for an empty mask. Edge counts, real geometry and analytic bridges remain open. Re-read status, backlog, inventory, root imports, Entropy, Symbolic, manuscript cor:count (blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; dimension/product labels present). Full module rescan and corpus proof audit not completed. No discovery work; main and manuscript untouched.

Started 16 December 2026, at the user's explicit request. **Discovery mode is paused.**
The task is to audit and formalize the existing mathematical work before continuing
Collatz research. Do not introduce new conjecture attacks. Work on
`research/su3-weight-lattice` only; preserve main, the manuscript, and prior work.
The hourly automation now performs formalization and audit, not discovery.

## Acceptance gate

- Every mathematical claim must have a source, exact statement and hypotheses,
  dependency list, and specific Lean declaration(s), or an explicit gap/exception.
- A successful executable check or a paper proof is not a Lean proof. Do not
  silently replace the claim by a weaker theorem or use an external result as
  a new axiom. If an external result is not formalized, label its downstream
  conclusion conditional, even if its implication is checked by Lean.
- No sorry/admit, new axioms, or disabling the audit. Require the normal
  `lean-research.yml` build and root axiom audit on the exact source commit.
- Distinguish primitive cycles, arbitrary returns, rational closures, finite
  witnesses and asymptotic families. Open scalar Collatz goals remain OPEN.
- On CI failure stop adding math and repair/revert the candidate only.
- Do not resume research automatically after completion.

## Reproducible baseline and current candidate

Pre-sprint successful source checkpoint:
[bc13ec4d0c99f0d2a5a9aace9c8fc0a9f948948f](https://github.com/h2ocoder/colored-carry-geometry/commit/bc13ec4d0c99f0d2a5a9aace9c8fc0a9f948948f),
[actual CI job log](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49645137935/job/152902375217).
The logs were retrieved again in this sprint: 1219 build jobs succeeded;
1517 declarations under ColoredCarry passed the allowlist
(propext, Classical.choice, Quot.sound). This is a declaration count, NOT a count
of separately verified research claims. Lint is not a substitute for the axiom
audit. At the verified pre-sprint head `170929d76889713b5aa38062424c3356d73ebbd3`, the branch was 104 commits ahead of the checkpoint with no reported changes to lean/, paper/, or .github/. Local Lean/lake unavailable in the scratch environment; rely on actual GitHub Actions.

Verified pre-sprint HEAD: `170929d76889713b5aa38062424c3356d73ebbd3`.
New successful checkpoint [95642b62f471568c143860b75f7f628bb2d672ec](https://github.com/h2ocoder/colored-carry-geometry/commit/95642b62f471568c143860b75f7f628bb2d672ec):
five declarations in `lean/ColoredCarry/EvenCharge.lean` (see below).
[CI run 49814655607](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49814655607)
completed successfully. [Actual job log](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49814655607/job/153480595780) confirms 1219 build jobs, 1530 audited declarations, and all five named declarations below depend only on propext, Classical.choice, Quot.sound. **VERIFIED** at this exact commit. Subsequent documentation-only commits do not change Lean sources. Next patch may proceed in the next formalization run.


### Source coverage check

At candidate commit `95642b62f471568c143860b75f7f628bb2d672ec` the Lean directory inventory contains exactly 48 .lean files; all 48 are directly imported by ColoredCarry.lean, no missing/orphan modules. All 48 source files were fetched and scanned for explicit axiom/constant declarations and sorry/admit text. The only three hits were explanatory comments in CompanionBound, ParityCoding and TotientBound. This lexical scan is not a kernel check (macros/generated declarations can evade lexical checks). The baseline actual axiom audit is authoritative; candidate CI initially returned 404 for logs mid-run, then completed successfully and actual logs were retrieved.


### 16 December 2026 — closing-displacement audit

Re-read actual job 153480595780: 1,219 successful build jobs and 1,530
declarations audited under ColoredCarry, allowlist propext, Classical.choice,
Quot.sound. The five shifted-carry declarations print only allowed axioms.
Comparison from 95642b62f471568c143860b75f7f628bb2d672ec to starting head
d59f3d316f8647857b1096ad3433fc92cca643dd reports only the two research
status files changed. Lint and standalone kernel rechecker were skipped.

New candidate [e44fd66faca74ebe61e5147b37e9211495a69855](https://github.com/h2ocoder/colored-carry-geometry/commit/e44fd66faca74ebe61e5147b37e9211495a69855),
[CI run 49815988138, job 153485295674](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49815988138/job/153485295674).
**VERIFIED** at this exact commit. Actual logs checked 16 December 2026: checkout matches e44fd66faca74ebe61e5147b37e9211495a69855, 1,219 successful build jobs, 1,538 declarations audited within propext, Classical.choice, Quot.sound. All three new names print only allowed axioms (the first two require propext and Quot.sound; the gcd also uses Classical.choice). Lint and independent rechecker skipped; no local Lean/lake executable. Next batch may proceed after this checkpoint.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For every word w and length k>0, D(w,k) mod 2 = 1 | Affine-closing-clocks §1; D=2^k-3^s, elementary parity induction | V (e44fd66): `ColoredCarry.ResonantClosure.denominator_odd` |
| For a realized integer arc x to y=T^k(x), k>0, every integer m dividing D satisfies m divides C iff m divides y-x | Affine-closing-clocks §3; carry_displacement, oddness of m, private remove_twos | V (e44fd66): `ColoredCarry.ResonantClosure.carry_dvd_iff_displacement` |
| Under the same arc hypotheses, gcd(|D|,|C|)=gcd(|D|,|y-x|) | Affine-closing-clocks §3; previous lemma, gcd divisibility in both directions | V (e44fd66): `ColoredCarry.ResonantClosure.carry_displacement_gcd` |
| For D>0 the reduced denominator q=D/gcd(D,C)=D/gcd(D,y-x) and for y≠x, q≥D/|y-x| | Same §3; gcd equality plus elementary positive division; inequality still paper-only | V (e44fd66) for gcd; P for quotient inequality |

**Correction to source:** the assertion D coprime to six in §1 was missing
s>0. All-even words of even length give 3|D (n=2 gives D=3).
The affine order/spectrum proof works for every odd D>1 including p=3:
the binomial estimate uses v_p(j)≤j−2 for odd p and j≥2, not p≥5.
[Correction commit](https://github.com/h2ocoder/colored-carry-geometry/commit/eff38d7fcc062b8b1be14043a1a0842260104431)
retains the full theorem, rather than restricting its hypotheses. At k=0,
D=C=0 and the oddness argument is inapplicable. Neither actual positive
cycle exclusion nor fixed-seed descent follows from the gcd theorem.

### Manuscript theorem-level audit: period, dimension, complementary pairs

These entries refer to the unchanged manuscript blob
6a5dda3983e111a7a380df35ef5b1765ce3db3e9 and the successful Lean checkpoint
95642b62f471568c143860b75f7f628bb2d672ec. V refers to precisely the listed
Lean statement, not the entire manuscript theorem when only a bridge is proved.

| Manuscript label / statement | Verified declarations and exact scope | Remaining dependency / status |
|---|---|---|
| thm:periodlock: integer periodic F-point has least full period equal to least binary period | Period.rational_period_lock (namespace ColoredCarry): for q odd positive, return at d*k (d>0), binary k-periodic, return at k iff q divides D times each numerator coordinate; q=1 suffices | V for block criterion; P for explicit least-period wrapper and integer F representation |
| thm:order: periodic rational z with binary k-block, s ones, reduced denominator q; for e≥1, F^(ek)z=z iff q divides 2^(ek)-3^(es); least full period k ord_q(3^s/2^k) if k least binary period | `ColoredCarry.rational_period_lock` handles coordinate divisibility for one block under periodicity | P for least common reduced denominator, repeated counts and order/least-period bridge. Need coprimality from periodicity, not arbitrary rational state |
| thm:fiberdim: for every infinite binary w, dim_H X_w = liminf (s_k/k) log_2 3; lower homogeneous log growth=(dim−1)log 2 | Entropy.adjusted_eq establishes finite integer-power product, no Hausdorff theory | P for both analytic limits, p-adic full coding, covers and mass distribution; do not mark dimension theorem V |
| thm:subcritical: d_w<1 implies every rational point in fiber eventually periodic | `ColoredCarry.subcritical_eventuallyPeriodic` for integer pairs and `ColoredCarry.rational_subcritical_repeat` for fixed odd numerator denominator, under Subcritical(w): ∃K>0, ∀C N, ∃n≥N, C*(K+1)^n*3^s_n < (2K)^n | V for discrete implication; P for equivalence with d_w<1 and rational-coordinate representation |
| thm:growthdistortion: fixed positive odd q, N distinct input states, all N+1 nonzero, R_i=max numerator absolute coordinates, B=#input R_i<q: absolute log distortion ≤2√2 q√N+B log(3q), B≤(2q−1)^2−1; normalized lower/upper limit identity on nonperiodic paths | `ColoredCarry.numerator_equations`, `ColoredCarry.numerator_height` supply one-step cleared equations and upper bound | P for lower distortion, radius packing, logarithmic summation and limit; fixed point −1 invalidates dropping distinctness |
| thm:product: complementary infinite parity rational scalars x,y in Q∩Z_2 both eventually periodic | `ColoredCarry.complementary_product_drop` for odd denominators q,r and numerator magnitudes exceeding respective |q|,|r|; `ColoredCarry.complementary_one_periodic`, `ColoredCarry.complementary_both_periodic` with opposite numerator parity at every index | V for discrete theorem with odd fixed denominator; P for explicit Q∩Z_2 coordinate transport. Does not assert existence of rational complement |
| thm:s4: permutations preserving all rational-coordinate points exactly those fixing zero; each other permutation sends an actual Eisenstein integer to a nonrational coordinate | `ColoredCarry.expanding_line_not_periodic` for (a,−1−a), a>0; complementary_both_periodic | P for full four-symbol coding, Weyl actions and coordinate transport; global result is disjunctive, not positive scalar irrationality |
| thm:pairinteger: infinite opposite parity integer pairs exactly (0,−1),(−1,0),(1,2),(2,1) | `ColoredCarry.integral_complementary_iff` with all-index opposite parity iff SpecialPair | V at exact checkpoint (definition of SpecialPair gives list) |
| thm:pairinteger finite clause: nonspecial nonzero x,y with L opposite-parity steps, j=floor(L/2), 6^j ≤ |xy|5^j | `ColoredCarry.special_predecessor`, `ColoredCarry.integral_complement_two_step` prove two-step product contraction and prevent entry into special set | V (483af5e) for exact finite exponent inequality wrapper; infinite classification already V. Nonzero premise essential |

The latter table is a first mapping of exact manuscript claims, not an
independent certification of the p-adic/analytic proofs. No manuscript
content was removed or modified.



### 16 December 2026 — finite complementary-prefix obstruction and manuscript coverage

Re-read actual [job 153485295674](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49815988138/job/153485295674): 1,219 successful build jobs, 1,538 declarations under the root within propext, Classical.choice, Quot.sound; all three closing-displacement declarations printed permitted axioms. Comparison from e44fd66 to starting head 071d9513370a4baaa8d792d463655c428c5c590a shows only three research Markdown files changed; no Lean, workflow or manuscript changes. The local scratch container in this run does not retain the interactive Lean installation: lean/lake absent, git ls-remote failed DNS resolution. No local check claimed.

[Candidate 483af5ed88e00103be67fa3a1db6e878cb8a3723](https://github.com/h2ocoder/colored-carry-geometry/commit/483af5ed88e00103be67fa3a1db6e878cb8a3723), [CI run 49828621895](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49828621895), **VERIFIED**. Actual job 153530266219 retrieved 16 December 2026; checkout matches 483af5ed88e00103be67fa3a1db6e878cb8a3723, 1,219 successful build jobs, 1,549 audited declarations under ColoredCarry within propext, Classical.choice, Quot.sound. Both printed declarations depend only on these allowed axioms. Lint and standalone rechecker skipped.

| Exact statement / source | Dependencies and status |
|---|---|
| For integers x,y nonzero and not SpecialPair, opposite parity at indices i<2j implies 6^j ≤ (abs x abs y)5^j | V (483af5e): ColoredCarry.integral_complement_prefix_product; special_predecessor, integral_complement_two_step, orbit_ne_zero, induction and Nat inequalities |
| Same hypotheses with opposite parity at indices i<L imply 6^(L/2) ≤ (abs x abs y)5^(L/2), division in Nat | V (483af5e): ColoredCarry.integral_complement_finite_prefix; exact finite clause of manuscript thm:pairinteger, previous candidate; no parity at the last endpoint required |

Additional manuscript statement coverage (read the theorem and proof, matched finite declarations at e44fd66; no new certification of unformalized claims):

| Manuscript label / exact scope | Lean coverage and remaining dependencies |
|---|---|
| thm:triangle: fixed binary word with s>0, each coloring has distinct rational periodic candidate ((A-G)+(B-G)ω)/D, in convex hull of (H/D) times 1,ω,ω²; integral iff A≡B≡G mod abs D; vertex/edge/interior corresponds to 1/2/3 colors; boundary integrality implies D divides H; axis periodic point is vertex | P; Entropy.step_equations provides only bounded local coordinate errors, not exact labeled vector carry or its converse. Need F4 parity coding, first-differing valuation, convex geometry, integral certificate, axis transport. |
| thm:pol: signs of (2a-b)(a-2b)(a+b) preserved when nonzero; nonzero neutral point eventually negative; three axes a=0,b=0,a=b completely invariant | V (ae580bf) for strict polarity and complete axis invariance, via step_axes_iff, step_polarity_factors, step_polarity. V (cefc04b) for neutral-line halving termination (actual CI 49854325369). Origin exception essential. |
| thm:lifts: scalar prefix of k steps, s odd, no-third-color splits a exactly residues −3^(−s) sum of selected weights mod 2^k, 2^s distinct residues, positive splits 1≤a≤n−1 | P; scalar PrefixGap not a colored lift theorem. Need vector endpoint realization, exact scalar projection, subset-sum valuation injectivity, invertibility of 3 mod 2^k and positivity. |
| thm:sparse first clause: q positive odd, Q≥q, finite integer S in abs x<Q32^h with T_q^(5h) injective on S, card S≤4Q27^h+2Q29^h | V: ColoredCarry.scalar_sparse, exact finite set statement, actually stronger signed odd q with abs q≤Q. |
| thm:sparse second clause: sum of reciprocal abs x over abs x≥Q in any finite distinct-input segment or finite set of periodic points ≤1824 | V for ColoredCarry.reciprocal_bound with ShiftBound and all abs x≥Q, ShiftBound.subset and segment_shift for distinct segments. P for explicit periodic-set ShiftBound wrapper and full filtered-sum theorem as printed. The bound does not require an invariant finite set of all orbit points. |
| thm:precision: a>0, q,r positive odd, first L bits of two numerator orbits match line U^i(a) and its complement; 1≤m≤L and 2^(L−m)>U^m(a)−a; n=m−1; B_q(n)=product_{j=1}^n(1+q/(3(2ceil(j/2)−1))); abs(xy)≥(4/3)^n/(B_q(n)B_r(n)), n<60 max(abs x,abs y,q,r) | V for ColoredCarry.line_prefix_no_repeat (finite parity obstruction), and scalar numerator one-step bounds. P for distinct signed odd-magnitude ranking, corrected product, binomial estimate and final explicit 60 bound; no full theorem name. Positive a and strict precision inequality essential. |

Review note: the finite complementary inequality uses the product at time 2 floor(L/2), not a required parity at time L. The verified declarations preserve the exact manuscript hypotheses. Manuscript and main remain unchanged; no discovery research.


### 16 December 2026 — lattice polarity and complete axis invariance

Confirmed actual [job 153530266219](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49828621895/job/153530266219) for 483af5ed88e00103be67fa3a1db6e878cb8a3723: 1,219 build jobs, 1,549 audited declarations; both finite complementary-prefix theorems printed only propext, Classical.choice, Quot.sound. The source comparison to starting head c29c600f0b48df55c962d2fa3922b638bcecc113 shows only FORMALIZATION.md and STATUS.md changed. Local lean/lake absent, direct git ls-remote fails DNS; no local build asserted.

New [candidate ae580bf901dba126b835b1215afea4745e74b35c](https://github.com/h2ocoder/colored-carry-geometry/commit/ae580bf901dba126b835b1215afea4745e74b35c), [CI run 49843138064](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49843138064), **VERIFIED** at this exact commit. Actual [job 153581840382](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49843138064/job/153581840382) checked 16 December: checkout ae580bf901dba126b835b1215afea4745e74b35c, 1,219 successful build jobs, 1,561 audited declarations; all three named theorems print only propext, Classical.choice, Quot.sound. Lint and standalone rechecker skipped. Three theorem candidates and one definition appended to the existing root-imported Entropy.lean, preserving old declarations. Source: manuscript thm:pol, integer coordinates, unchanged manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9.

| Exact statement | Dependencies / status |
|---|---|
| For z=(a,b), F(z)=(a',b'), a'=0 iff a=0, b'=0 iff b=0, a'=b' iff a=b | V (ae580bf): ColoredCarry.step_axes_iff; four parity cases of ColoredCarry.step, integer division and mod two |
| For each L=2a-b, a-2b, a+b, L(z)>0 implies L(F(z))>0 and L(z)<0 implies L(F(z))<0 | V (ae580bf): ColoredCarry.step_polarity_factors; same parity cases, integer discreteness; not a reverse implication |
| P=(2a-b)(a-2b)(a+b), P(z)>0 implies P(F(z))>0 and P(z)<0 implies P(F(z))<0 | V (ae580bf): ColoredCarry.step_polarity, cubicPolarity; previous lemma and sign-of-product identities |
| Nonzero neutral point eventually enters negative polarity | V (cefc04b): neutral_eventually_negative, neutral_odd_step, neutral_even_step; see next checkpoint |

Scope check: (2,1) is neutral and maps to (3,2), whose cubic polarity is -20; the sign implications must not be made biconditionals. (0,0) stays neutral. Axis equivalences are genuinely two-sided, unlike the strict negative polarity implication. No discovery or manuscript changes. Check the actual CI before any further Lean edits.

### 16 December 2026 — neutral-line exit and further manuscript mapping

Verified prior checkpoint ae580bf901dba126b835b1215afea4745e74b35c from actual job 153581840382 (1,219 jobs, 1,561 declarations, no unauthorized axioms). Compare to starting head ae3fadb21673f6a89b303d02de30f6851523cb34: only FORMALIZATION and STATUS Markdown changes, no Lean/workflow/manuscript changes. Manuscript blob remains 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Local lean/lake absent, GitHub DNS resolution failed. Source-level audit, not local kernel verification.

New [candidate cefc04b486509890948f5331817f403d99a08ab4](https://github.com/h2ocoder/colored-carry-geometry/commit/cefc04b486509890948f5331817f403d99a08ab4), [CI run 49854325369](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49854325369), **VERIFIED** at this exact commit (16 December 2026): actual job [153621843844](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49854325369/job/153621843844) confirms exact checkout, 1,219 successful build jobs and 1,600 declarations audited within propext, Classical.choice, Quot.sound. All three printed neutral-line declarations use only those axioms. Lint and standalone rechecker skipped. Three public theorems and a private orbit-shift helper appended to Entropy.lean. No new imports or changes to previous definitions.

| Exact statement | Source / dependencies / status |
|---|---|
| For integer pair z, cubicPolarity z = 0 and not both coordinates even imply cubicPolarity (step z) < 0 | V (cefc04b): ColoredCarry.neutral_odd_step; thm:pol, product-zero cases, parity and sign arithmetic. The odd input cases force respectively a=2b, b=2a, a+b=0; direct proof avoids relying on unformalized rotation equivariance. |
| For z ≠ (0,0), cubicPolarity z = 0 and both coordinates even, the step stays neutral, is nonzero, and height(step z)<height(z) | V (cefc04b): ColoredCarry.neutral_even_step; step_axes_iff, step_height, height≥2 for nonzero even pair; halving. |
| For z ≠ (0,0), cubicPolarity z=0 implies ∃ n:ℕ, cubicPolarity (orbit z n)<0 | V (cefc04b): ColoredCarry.neutral_eventually_negative; previous two lemmas, induction on strict height bound, private polarity_orbit_from_step. This is the remaining clause of thm:pol. Origin exclusion essential; origin is fixed. |

Additional manuscript mappings at verified checkpoint ae580bf (source statements read; these are coverage assessments, not certifications of the complete paper proofs):

| Manuscript claim | Verified pieces and outstanding proof obligations |
|---|---|
| thm:ranked: conditional on published verification below X=2^71 and logarithmic lower bound Simons–de Weger Lemma 12, N=b+Σ_even_runs ceil((e−1)/18)≥165 for nontrivial positive integer cycles; b≥165 in single-even-run class and b≥706 in dimer restriction | V for Valley.pair_chain, endpoints, raw_floor, valley_residue, extra_halvings, propagate_next, arc_bound, many_arcs, bracket; ValleyTrace.complete_run, expansion_bounds, carry_compose. P/E for cyclic parsing, counting U>s/6, log correction budget, marked-output partition, exact five-row log brackets, dimer specialization and external hypotheses. Note raw_floor is ≥ on normalized y, strict on unshifted y only via y−1. |
| thm:common: J=ceil(log₂ H)≥2, L=ceil(log_(5/4)(J+1)), ρ=log₃2, α=H₂(ρ), B_J=2^(αJ)J^(−3/2): abs R_H(k) ≪ B_J for k≥JL, abs D_H(k) ≪ B_J for k≥2JL | V for VisitPacking.row_injective, shift_packing, prefix_unique, high_prefix, scalar_lower and capped_prefix (finite shifts and parity barriers). P for curved-boundary martingale stopping estimate, word counting, multiscale recurrence and uniform constants; no independence assumed along actual trajectories. |
| thm:alltargets: 1≤X≤H, q=3^h, class c, A=Xq^(−2/3): U_(q,c)(X,H)=X F_(q,c)(H/X)+O(B_J+(1+A)^(32/33)log²(2X)), and U≪X(1+log q)/q+B_J | V for HeightOperator.finite_bound, strict_factor, contract and ResonantClosure.realize_endpoint at Q=1. P for exact CRT cylinders, identification with operator, measure-theoretic convergence and tail, all-time counting using thm:common; no general all-time union theorem in Lean. |
| thm:paired: fixed positive odd Q, J=ceil(log₂H)≥2, k≥8,000,000 J, abs R_H(k)≪_Q H^(α−11·10^(−9)), abs D_H(k)≪_Q H^(α−10^(−8)) | V for PairedWindows.lift_bits, stride_mass, pooled_mass, incoming, carry_bound, suffix_gap at Q=1; P/E for extension to Q, large-height separation, Diophantine input, entropy and global recurrence. Exact statement is signed numerator-box version and allows arbitrary excursions in D. |

No manuscript edits; no new discovery. Next verify actual CI at cefc04b before any further Lean edit. A green build alone does not establish completeness of manuscript coverage.

### 16 December 2026 — complete integer polarity and colored affine realization

Confirmed actual [job 153621843844](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49854325369/job/153621843844) at cefc04b486509890948f5331817f403d99a08ab4: 1,219 build jobs; 1,600 audited declarations (increase of 39, not 39 new theorems); standard allowlist only. All three neutral theorems printed allowed axioms. The exact integer-coordinate polarity theorem now has all its main clauses represented in Lean; the optional iterated sign/axis wrappers are elementary induction, and the geometric sector interpretation is separate. Compared this source checkpoint to starting head a7ec69ed06761af988f2680640aa2ac34c0af1a4: only FORMALIZATION and STATUS Markdown changed. No local Lean/lake; GitHub DNS fails in the scratch container. No local verification asserted.

New candidate [80f39ead8646ff783601aa815f4ef1b82c3c7acd](https://github.com/h2ocoder/colored-carry-geometry/commit/80f39ead8646ff783601aa815f4ef1b82c3c7acd), [CI run 49867775275](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49867775275), **VERIFIED** at this exact commit. Actual [job 153669504397](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49867775275/job/153669504397) confirms checkout 80f39ead8646ff783601aa815f4ef1b82c3c7acd, 1,219 successful build jobs, 1,709 audited declarations within propext, Classical.choice, Quot.sound. Five public theorems, a private algebra helper and definitions appended to root-imported Entropy.lean, without changing old definitions/imports. All five printed declarations have only allowed axioms (endpoint lemma has none).

| Exact statement | Source / dependencies / status |
|---|---|
| For c in the four representative colors and x,y integer pairs, the two equations m_c x_j+d_c,j=2 y_j (j=1,2) hold iff colorOf x=c and step x=y | V (80f39ead): ColoredCarry.colored_branch_iff; manuscript eq:pair and lem:cert, four residue cases; colorCorrection maps to (0,0),(1,0),(0,1),(-1,-1); no axis assumption |
| For any finite list w of colors, colorScale(w)=3^colorOddCount(w) and colorScale(w) mod 2=1 | V (80f39ead): ColoredCarry.colorScale_eq, ColoredCarry.colorScale_odd; recursive multiplier and count, parity |
| For any finite list w (including empty), x,y integer pairs, scale(w)x+carry(w)=2^length(w)y in both coordinates iff coloredFollows(w,x,y) | V (80f39ead): ColoredCarry.colored_affine_iff; exact recursive carry C(c::w)=scale(w)d_c+2C(w), scale odd, colored_branch_iff, private colored_affine_strip proving existence of integral intermediate coordinate and division by 2, list induction |
| coloredFollows(w,x,y) implies orbit x length(w)=y | V (80f39ead): ColoredCarry.colored_follows_endpoint; list induction and existing polarity_orbit_from_step |
| lem:cert additional starting residue class uniquely determined modulo 2^k by -3^(-s)C, with every such residue realizing the word | P: need explicit coordinate divisibility/coprime inverse (and converse); candidate covers exact integer-coordinate affine realization but not this congruence corollary |
| lem:cert carry closed sum of 2^j 3^(number of later nonzero symbols) times selected representatives | P: recursive carry defined in candidate; need explicit index-sum equivalence before marking entire manuscript lemma verified |
| thm:triangle distinctness of all colorings of the same binary word | P: earliest differing nonzero color contributes an odd multiple of a nonzero mod-2 pair; later corrections divisible by higher powers of two. Requires explicit shared-binary-weight/carry argument; not implied by just unique endpoint for a fixed word |
| thm:triangle boundary, congruences, and scalar projection | P: need D nonzero for k>0,s>0 (oddness suffices), equality with A-G,B-G, boundary divisibility of H, disjoint-subset uniqueness and barycentric geometry, then exact scalar projection and positivity; no claims about nonexistence of all cycles |
| cor:count edge count 3(Z_w-2) when abs(D) divides H, otherwise 0; 3 integral vertices or none; interior multiple of six | P: distinctness and free label action on nonempty ordered partitions, finite subset enumeration; counts marked words, not primitive cycles |

No manuscript edit. No discovery work. Exact build and audit now confirmed. The subsequent candidate below supersedes the pending status, not the mathematical scope. The analytic/critical-dimension proof remains outstanding.


### 16 December 2026 — carry triangle arithmetic and distinctness

Actual previous CI job 153669504397 retrieved, exact checkout and full audit
confirmed as above. The increase from 1,600 to 1,709 is 109 declarations,
including definitions and generated declarations, not 109 new theorems.
Comparison of 80f39ead to starting head 9f069573952477e63dd9b7a2f9decf51a97be1ab
shows only the two research Markdown files changed. Manuscript blob unchanged.
Local Lean/lake not installed in this execution environment; direct git
ls-remote failed DNS resolution. No local build or standalone replay claimed.

New candidate [350d86c5c14c457dec9fbbada7ad208a864db0d3](https://github.com/h2ocoder/colored-carry-geometry/commit/350d86c5c14c457dec9fbbada7ad208a864db0d3),
[CI run 49880214038](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49880214038), **FAILED** (see repair entry below). Seven public theorem candidates,
one private helper and two definitions appended to root-imported Entropy.lean.
No changes to prior definitions/imports.

| Exact statement | Proof source, dependencies, status |
|---|---|
| For every color c and finite list w, colorMass c w≥0, where M_c([])=0 and M_c(d::w)=[d=c] scale(w)+2M_c(w) | V (6d156f5): ColoredCarry.colorMass_nonneg; positive scale from colorScale_eq and induction. Manuscript weights eq:weights; explicit indexed-sum bridge still P. |
| For any finite colored word, C₁=M_one−M_omegaSq and C₂=M_omega−M_omegaSq | V (6d156f5): ColoredCarry.colorCarry_partition; recursive carry and recursive masses, four-color cases. Eq:colored. |
| For any w,v of equal length and equal scale, equality of their two-coordinate carries implies w=v | V (6d156f5): ColoredCarry.colorCarry_inj; private color_head_unique distinguishes the four residue pairs using odd suffix scales; cancel common head multiplier and induct. Fixed binary word implies equal length and scale, but explicit binary projection bridge still P. |
| For nonempty w, D=2^length(w)−scale(w)≠0 | V (6d156f5): ColoredCarry.colorDenom_ne_zero; even first term, odd second. Empty word has D=0 and excluded from rational candidate uniqueness. |
| For every w and integer pair x, coloredFollows w x x iff D*x₁=C₁ and D*x₂=C₂ | V (6d156f5): ColoredCarry.colored_return_iff; verified colored_affine_iff, algebra. No least-period assertion. |
| For every w, existence of integer return iff D divides C₁ and D divides C₂ | V (6d156f5): ColoredCarry.colored_integral_return_iff; extract and construct coordinate divisibility witnesses. Includes empty word. |
| For every w, existence of integer return iff D divides M_one−M_omegaSq and M_omega−M_omegaSq | V (6d156f5): ColoredCarry.colored_partition_return_iff; previous lemma and partition equation. Signed divisibility equivalent to modulus abs D. |
| thm:triangle: unique rational candidate, convex hull and face classification, boundary D divides H, axis point implies vertex | P for rational quotient uniqueness and injectivity of candidate map from carry injection, indexed weights and positive mass iff color occurs, total mass H, boundary divisibility, disjoint-subset uniqueness and geometry. Candidate checks only arithmetic portions listed above. |
| thm:lifts: prescribed scalar prefix of k steps with s odds, allowable splits a modulo 2^k exactly the residues −3^(−s) Σ_{i∈S}h_i for 2^s distinct subsets S; positive splits precisely those with 1≤a≤n−1 | P; dependencies are scalar/colored itinerary projection, affine realization (V), dyadic unit inverse and subset residue injection, positive coordinates preserved. Carry injection candidate alone proves neither residue injection of the sums nor existence of a positive split. The manuscript n=27 example disproves survival of a positive split until first drop (paper/computation, not Lean). |
| cor:projection: two-color integral return projects to scalar H/D with same itinerary; D>0 implies nontrivial positive cycle | P; rotation of colors, scalar sum-step identity and strict positivity, exact return and mass identity. A marked return need not be primitive. No converse and no exclusion of arbitrary cycles. |

First-pass proof review: distinctness only uses the first distinct color
modulo two after recursively canceling equal head scales; it does not rely
on real triangle geometry or assumed scalar convergence. The three-color
congruence criterion is bidirectional via actual integer realization, not
merely a rational candidate test. The boundary implication and split
count need additional hypotheses and are not promoted to verified.
Check the actual CI result before further Lean changes. Discovery paused;
main and manuscript unchanged.

### 16 December 2026 — carry triangle CI repair

The actual [job 153713474588](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49880214038/job/153713474588) for source commit [350d86c5c14c457dec9fbbada7ad208a864db0d3](https://github.com/h2ocoder/colored-carry-geometry/commit/350d86c5c14c457dec9fbbada7ad208a864db0d3) **FAILED**. Entropy.lean:597:16 left the goal `True ∧ True` in the four cons cases of `colorCarry_partition` after arithmetic normalization. The failed elaboration caused `sorryAx` to appear in that theorem and its dependent `colored_partition_return_iff`; this was not an explicit admission. The root axiom audit was skipped. The other five new printed declarations reported only permitted axioms, but none of the seven is promoted to V at a failed source checkpoint.

Repair [6d156f5df6bf0cbe938a837ad1e06873aa01f8a7](https://github.com/h2ocoder/colored-carry-geometry/commit/6d156f5df6bf0cbe938a837ad1e06873aa01f8a7) splits the conjunction with `constructor` before simplifying and normalizing each coordinate equality. No statement, hypothesis, import, or axiom policy changes. All seven rows in the preceding table were C pending the [repair CI run 49892736776](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49892736776), queued at first check. Last confirmed successful source remains [80f39ead8646ff783601aa815f4ef1b82c3c7acd](https://github.com/h2ocoder/colored-carry-geometry/commit/80f39ead8646ff783601aa815f4ef1b82c3c7acd): actual [job 153669504397](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49867775275/job/153669504397) reread, 1219 build jobs and 1709 declarations audited within propext, Classical.choice, Quot.sound. The failed candidate has no completed root audit count.

Re-read the manuscript thm:triangle, cor:count and cor:projection at unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Exact count obligations remain paper-only: for s>0 and M=|D|, Z_w counts subsets with weight sum divisible by M. There are 3 integral vertices iff M divides H, otherwise 0; open-edge count is 3(Z_w−2) iff M divides H, otherwise 0. Interior count counts ordered partitions into three nonempty subsets with congruent sums modulo M and is divisible by 6. Dependencies: weight formula and total mass, distinctness, exact face classification, boundary divisibility, finite subset/complement bijections and free label-permutation action. Marked words/points, not primitive cycles. The current repair proves no additional count or geometric theorem.

Comparison from failed source to repair plus documentation shows only the two research Markdown files and the two-line proof replacement in Entropy.lean. Root imports unchanged. Local lean/lake absent and git ls-remote failed DNS resolution; no local build, lint, or standalone replay claimed. Do not add new mathematics until actual repair build and root audit logs are checked.

### 16 December 2026 — repaired partition verified; mass support and boundary batch

Actual [job 153757773299](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49892736776/job/153757773299) for [6d156f5df6bf0cbe938a837ad1e06873aa01f8a7](https://github.com/h2ocoder/colored-carry-geometry/commit/6d156f5df6bf0cbe938a837ad1e06873aa01f8a7) **PASSED**. Retrieved raw log: git log -1 matches that exact SHA; 1219 build jobs succeeded, 1739 declarations under ColoredCarry passed the root audit (propext, Classical.choice, Quot.sound). All seven printed theorems in the preceding carry arithmetic table depend only on the allowlisted axioms; the failed 350d86c5 checkpoint remains failed, superseded by the repair. Lint and standalone leanchecker disabled; local lean/lake absent, direct GitHub DNS resolution failed. Comparison from repair to starting head showed only FORMALIZATION.md and STATUS.md changes. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 and root imports unchanged.

New candidate [897134af518a5e728978188f9098c67da31c2858](https://github.com/h2ocoder/colored-carry-geometry/commit/897134af518a5e728978188f9098c67da31c2858), [CI run 49904708140](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49904708140), **VERIFIED** at this exact commit: [actual job 153801180920](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49904708140/job/153801180920), raw log retrieved 16 December 2026, exact checkout confirmed; 1219 successful build jobs and 1766 declarations under ColoredCarry audited within propext, Classical.choice, Quot.sound. All five named theorems printed only allowed axioms. Appended five theorems and one definition to Entropy.lean only; no existing statement, import, or audit policy changed.

| Exact statement | Proof source / dependencies / status |
|---|---|
| For every color c and list w, colorMass c w=0 iff c does not occur in w | V (897134af): ColoredCarry.colorMass_zero_iff; manuscript thm:triangle positivity/face proof; colorMass_nonneg, colorScale_eq and positive suffix scale. Combined with nonnegativity yields positive mass iff occurrence, including the zero color if desired. |
| A+B+G=colorWeightSum(w), where H([])=0 and H(c::w)=(if c=zero then 0 else colorScale(w))+2H(w) | V (897134af): ColoredCarry.colorMass_total; manuscript eq:weights and eq:colored, four-color recursion. Explicit bridge to the indexed binary weights h_i remains P. |
| For distinct colors a,b, equal masses imply both masses zero | V (897134af): ColoredCarry.colorMass_equal_zero; manuscript thm:triangle disjoint-subset argument; odd suffix scales and induction. Equality cannot hold if the head belongs to exactly one color. |
| If D divides A−G and B−G and at least one of A,B,G vanishes, D divides colorWeightSum(w) | V (897134af): ColoredCarry.colorPartition_boundary_dvd; thm:triangle boundary implication, total mass and integer divisibility witnesses. Does not assert a geometric face classification. |
| For every actual integer return x, x₂=0 implies B=G=0; x₁=0 implies A=G=0; x₁=x₂ implies A=B=0 | V (897134af): ColoredCarry.colored_return_axis_mass_zero; thm:triangle axis clause; colored_return_iff, colorCarry_partition and disjoint-mass lemma. All-even origin allowed; s>0 needed for a nondegenerate vertex interpretation. |

Read manuscript lem:cert, thm:triangle, cor:count, cor:projection, thm:lifts and relevant existing Entropy, Parity and Symbolic source; the earlier exact claim mapping remains valid. The new batch deliberately handles only finite arithmetic in the existing proof, not rational candidate uniqueness, indexed-weight bridge, barycentric uniqueness, geometric face classification, exact edge/interior counts, or two-color projection and split-lift wrappers. A scalar axis is a line, not a ray; the zero-mass implication includes both signs of D. No assumption of primitive period or scalar convergence was added. No new discovery work. Check actual CI and root audit before further Lean changes.


### 16 December 2026 — two-color projection in normalized orientation

Confirmed [897134af518a5e728978188f9098c67da31c2858](https://github.com/h2ocoder/colored-carry-geometry/commit/897134af518a5e728978188f9098c67da31c2858) from [actual CI job 153801180920](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49904708140/job/153801180920): 1219 build jobs, 1766 declarations, only the standard allowlist. The prior repair at 6d156f5 also independently rechecked (1739 declarations). The comparison to starting head 130d180533f6ac35cffd51ca1d25a720fa6bd3b2 showed only STATUS and FORMALIZATION changes. Root imports and manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 unchanged. Local lean/lake absent and git ls-remote failed DNS; no local check, lint or standalone rechecker.

New [candidate 961579e34f88340eb4e10d64d28c7b51fc89548d](https://github.com/h2ocoder/colored-carry-geometry/commit/961579e34f88340eb4e10d64d28c7b51fc89548d) in Symbolic.lean, [CI run 49906043668](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49906043668) **VERIFIED** at this exact commit. Actual [job 153805986111](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49906043668/job/153805986111) raw log confirms exact checkout, 1,219 successful build jobs, 1,794 declarations audited within propext, Classical.choice, Quot.sound. All seven named declarations print only permitted axioms (scalarColorFollows_endpoint is axiom-free). Lint and standalone Nanoda rechecker skipped. Seven public theorem candidates and a recursive scalar parity predicate; no changes to existing statements or imports. Source: manuscript cor:projection, equations eq:pair and eq:point. Write pi(a,b)=a+b; use T=scalarStep 1. The normalized word excludes omegaSq, as in the proof after rotation.

| Exact statement | Proof dependencies / status |
|---|---|
| For z with colorOf z not omegaSq, T(pi z)=pi(step z), and pi(z) mod 2 equals 0 iff colorOf z is zero (otherwise 1) | V (961579e): ColoredCarry.twoColor_step_projection; three permitted parity branches, integer halving |
| Under the same color restriction, if both coordinates of z are positive, both coordinates of step z are positive | V (961579e): ColoredCarry.twoColor_step_positive; same three branches |
| If coloredFollows w x y and omegaSq is absent from w, then scalarColorFollows w (pi x) (pi y), where the latter recursively specifies the scalar parity bit at every position and the exact endpoint | V (961579e): ColoredCarry.twoColor_follows_projection; twoColor_step_projection and induction |
| scalarColorFollows w a b implies scalarOrbit 1 a w.length=b | V (961579e): ColoredCarry.scalarColorFollows_endpoint; recursive definition and shift identity |
| For an actual two-color segment with omegaSq absent and both initial coordinates positive, every projected scalar state at indices 0≤i≤length w is >1 | V (961579e): ColoredCarry.twoColor_follows_lower; step projection, positivity preservation, scalar shift, induction |
| For an actual integer return x following w with omegaSq absent, scalarColorFollows w (pi x) (pi x), scalarOrbit 1 (pi x) length(w)=pi x, and D*pi x=H | V (961579e): ColoredCarry.twoColor_return_projection; twoColor_follows_projection, scalarColorFollows_endpoint, colorMass_zero_iff, colored_return_iff, colorCarry_partition, colorMass_total. The H/D form needs D≠0, supplied by nonempty word. No sign assumption on D. |
| Under the return hypotheses, if one and omega both occur and D>0, then for each i≤length(w), scalarOrbit 1 (pi x) i>1 | V (961579e): ColoredCarry.twoColor_positive_return_nontrivial; positive masses via colorMass_nonneg and colorMass_zero_iff, closing equations, twoColor_follows_lower. Together with the preceding return this excludes the trivial scalar cycle in this normalized orientation. |

Limitations: third color exclusion is essential to the projection (e.g. z=(1,1) has pi=2 and pi(F(z))=2, but T(2)=1). Both colors occurring is essential to strict positivity of both initial coordinates. The D>0 premise cannot be dropped for the positive nontrivial conclusion (negative returns are allowed). The arbitrary-color-pair rotation wrapper, indexed parity/weight bridge, complete geometric classification and exact edge/interior counts remain paper-only. The scalar convergence problem remains open.

Re-read manuscript thm:periodlock, thm:order, thm:fiberdim, thm:subcritical, thm:growthdistortion and corresponding Period, Rational and ParityCoding modules. Existing inventory correctly identifies the block criterion as verified but the least-period wrapper and reduced-denominator group-order formula as paper-only. In thm:order the existence of a returning multiple implies q divides B^d−A^d and hence gcd(q,A)=1 (since q odd); this is not true of arbitrary rational states. In thm:fiberdim the finite count alone does not establish a Hausdorff lower bound; cylinder measures must be constructed and a mass-distribution argument supplied. The discrete Subcritical hypothesis is not a replacement for the printed analytic condition; its equivalence remains unformalized. No changes to either main or manuscript. Check actual CI before any additional Lean patch.


### 16 December 2026 — rotation equivariance and word transport

Re-read actual job 153805986111 at verified source 961579e34f88340eb4e10d64d28c7b51fc89548d: 1,219 build jobs, 1,794 audited declarations, allowed axioms only. The comparison to starting head 0406c5e915ff9d2041d942c70b14fcd245c5ec31 reports only the two status Markdown files changed. Root imports re-read; manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 re-read, especially cor:projection and lattice-map equivariance. Local lean/lake absent and direct git DNS failed; no local build.

New [candidate 898727b7154fb849f3fd060dd0efd57585663815](https://github.com/h2ocoder/colored-carry-geometry/commit/898727b7154fb849f3fd060dd0efd57585663815), [actual CI job 153812067593](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49907727733/job/153812067593) **VERIFIED** at this exact commit: raw job logs retrieved 16 December 2026, checkout matches 898727b7154fb849f3fd060dd0efd57585663815, 1,219 successful build jobs, 1,822 declarations audited under ColoredCarry, all within propext, Classical.choice, Quot.sound. All seven named declarations printed only allowed axioms. Lint and standalone leanchecker skipped. Seven public theorems and two definitions appended to Symbolic.lean; all prior declarations unchanged. R(a,b)=(-b,a-b) is multiplication by omega in the integer basis, and r cycles one→omega→omegaSq→one while fixing zero.

| Exact statement | Source, dependencies and status |
|---|---|
| For every integer point z, R(R(R(z)))=z | V (898727b): ColoredCarry.carryRotate_point_cube; omega^3=1, coordinate arithmetic |
| If colorOf x=c and step x=y, then colorOf(Rx)=r(c) and step(Rx)=Ry | V (898727b): ColoredCarry.carryRotate_branch; manuscript lattice map equivariance, colored_branch_iff in both directions, four correction-vector cases and linear arithmetic |
| For every x, step(Rx)=R(step x) | V (898727b): ColoredCarry.carryRotate_step; carryRotate_branch with actual color and successor |
| If coloredFollows w x y, then coloredFollows (map r w) (R x) (R y) | V (898727b): ColoredCarry.carryRotate_follows; exact branch transport and list induction |
| For every word w, colorScale(map r w)=colorScale(w) | V (898727b): ColoredCarry.carryRotate_scale; r fixes zero and preserves colorMul, induction |
| For every word w, colorDenom(map r w)=colorDenom(w) | V (898727b): ColoredCarry.carryRotate_denom; scale invariance and length_map |
| For every word w, colorWeightSum(map r w)=colorWeightSum(w) | V (898727b): ColoredCarry.carryRotate_weight; scale invariance, r fixes zero, recursive sum induction |

These are the finite rotation bridge for cor:projection; they do not yet assert the arbitrary-two-color existential normalization or identical original binary itinerary after rotation. Need to prove membership transport, binary word invariance, and combine the normalized return lemma with the three missing-color cases. No primitive-period assertion. No discovery work, no manuscript edit. Check actual job output and repair any failing declaration before further source changes.


### 16 December 2026 — arbitrary two-color projection and original binary itinerary

Confirmed the successful rotation checkpoint above from the actual job logs. Comparison of 898727b7154fb849f3fd060dd0efd57585663815 to starting head 3276aaee91a4264387c0ac684a32140a32bcf79b reports only FORMALIZATION.md and STATUS.md changes. Re-read root imports, the current Entropy and Symbolic modules, status/backlog and manuscript (especially cor:projection, thm:triangle, thm:lifts). Local lean/lake absent, direct git ls-remote failed DNS resolution, so no local build claimed.

New [candidate 3e1e331d7474b7496086e240b30879232a4d7a84](https://github.com/h2ocoder/colored-carry-geometry/commit/3e1e331d7474b7496086e240b30879232a4d7a84) appends four theorems to Symbolic.lean; no prior declaration or manuscript changed. **VERIFIED at this exact source commit.** Actual [job 153820559598](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49910073040/job/153820559598) completed: checkout SHA confirmed in raw log, 1219 build jobs, 1833 declarations audited under ColoredCarry within propext, Classical.choice, Quot.sound. All four named declarations printed only allowed axioms.

| Exact statement | Source, dependencies and status |
|---|---|
| carryRotateColor is injective on all four CarryColor constructors | V (3e1e331): ColoredCarry.carryRotate_color_injective; four-color rotation, finite constructor cases |
| For every c,w, r(c) is in map r w iff c is in w | V (3e1e331): ColoredCarry.carryRotate_mem; previous lemma, List.mem_map |
| For every w and integers a,b, scalarColorFollows (map r w) a b iff scalarColorFollows w a b | V (3e1e331): ColoredCarry.scalarColorFollows_rotate_iff; r fixes zero and permutes nonzero colors, induction over the word |
| If coloredFollows w x x and exactly two of one, omega, omegaSq occur, there exists integer m with scalarColorFollows w m m, scalarOrbit 1 m w.length=m, colorDenom w*m=colorWeightSum w, and if D>0 then for every i≤w.length, scalarOrbit 1 m i>1 | V (3e1e331): ColoredCarry.twoColor_return_projection_any; manuscript cor:projection, twoColor_return_projection, twoColor_positive_return_nontrivial, rotation of words/points, membership and binary predicate transport. One rotation for missing omega, two for missing one, none for missing omegaSq. |

The cleared equality D*m=H determines the rational value H/D when D is nonzero (nonempty word is forced by the two-color hypothesis and colorDenom_ne_zero). The recursive scalarColorFollows predicate is the exact original ordered zero/nonzero itinerary, not just matching the odd count. The theorem asserts a returning block, not equality of primitive periods; the trivial 1,2 cycle is excluded when D>0. This is an integer-point corollary, not an assertion for rational two-color cycles. Indexed scalar weights versus recursive H, rational/2-adic realization and geometry, explicit periodic-block extension, and finite split-lift residue enumeration still need their own audit and proofs. No discovery or new conjecture attack. Actual CI verified; see next entry.

### 16 December 2026 — finite triangle nondegeneracy and integral uniqueness

Re-read actual [job 153820559598](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49910073040/job/153820559598) at 3e1e331d7474b7496086e240b30879232a4d7a84: 1219 build jobs, 1833 audited declarations (+11 including generated declarations), all allowed axioms. Compared verified source to starting head e58e77d1af81bb4226dd93a45e155fff65493c0f: only STATUS and FORMALIZATION changed. Read root imports, Entropy, Symbolic, Parity, Rational, ResonantClosure, status/backlog and manuscript thm:triangle and cor:projection, unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Local lean/lake absent and direct GitHub DNS failed; no local build or standalone replay claimed.

New [candidate f5354408e41f4900aa9b99d6de8afeaab9cee805](https://github.com/h2ocoder/colored-carry-geometry/commit/f5354408e41f4900aa9b99d6de8afeaab9cee805) appends three elementary theorems to Entropy.lean. [CI run 49916677899](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49916677899) in_progress at first query. **VERIFIED** at f5354408e41f4900aa9b99d6de8afeaab9cee805: [actual job 153844125585](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49916677899/job/153844125585) confirms the exact checkout, 1219 build jobs and 1839 declarations audited under ColoredCarry, all within propext, Classical.choice, Quot.sound. All three named theorems printed only allowed axioms. Lint skipped; standalone replay not performed.

| Exact statement | Source, dependencies and status |
|---|---|
| For every w, colorOddCount w>0 implies colorWeightSum w>0 | V (f535440): ColoredCarry.colorWeightSum_pos; manuscript eq:weights and thm:triangle nondegenerate total mass, colorMass_nonneg, colorMass_total, positive suffix scale, induction. No positivity for all-even words. |
| For every nonempty w, coloredFollows w x x and coloredFollows w y y imply x=y | V (f535440): ColoredCarry.colored_return_unique; thm:triangle, colored_return_iff and colorDenom_ne_zero, integer cancellation. Empty word returns every point; not a rational existence proof. |
| If w,v have equal length and scale and both return the same integer point x, then w=v | V (f535440): ColoredCarry.colored_return_word_unique; thm:triangle, equality of denominators, colored_return_iff, colorCarry_inj. This is the integral specialization, not yet rational candidate injectivity. |

Remaining triangle gaps: explicit indexed weights, rational quotient candidate uniqueness/distinctness, geometric barycentric and face identification, exact edge/interior counts. The two-color integer projection is verified in the recursive word formulation, with indexed H/D identification and infinite periodic block wrapper separate. No manuscript edits, no discovery. Check actual new build and audit before further Lean edits.


### 16 December 2026 — rational affine candidate uniqueness

Actual CI job [153844125585](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49916677899/job/153844125585) checked for f5354408e41f4900aa9b99d6de8afeaab9cee805: 1219 successful build jobs and 1839 audited declarations (+6, not six separate research theorems); all three names allowed. Comparison to starting head 6dea85584a3dc7f5beae26570bff7516fee69a42 shows only inventory/status changes. Root imports, Entropy, Rational, Symbolic, status/backlog and manuscript thm:triangle reviewed; manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 unchanged. Local lean/lake absent; actual git ls-remote failed DNS. No local compilation.

New [candidate 16830e9b55c25bc06f8aae8526a783a70895e64a](https://github.com/h2ocoder/colored-carry-geometry/commit/16830e9b55c25bc06f8aae8526a783a70895e64a) in root-imported Rational.lean. **VERIFIED** at this exact SHA. Retrieved actual [CI run 49928334287, job 153884948181](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49928334287/job/153884948181): exact checkout, 1219 successful build jobs and 1851 declarations audited under ColoredCarry, all within propext, Classical.choice, Quot.sound. All three names printed only those axioms.

| Exact statement | Source, dependencies and status |
|---|---|
| Define q(w) in ℚ² by (C₁/D,C₂/D); for w nonempty, D q₁=C₁ and D q₂=C₂ | V (16830e9): ColoredCarry.coloredRationalCandidate_closes; thm:triangle eq:point, colorDenom_ne_zero, integer-to-rational cast and field cancellation. D can have either sign. |
| For nonempty w and x in ℚ², x=q(w) iff D x₁=C₁ and D x₂=C₂ | V (16830e9): ColoredCarry.coloredRationalCandidate_iff; previous lemma, cancellation by nonzero D. Equations are exactly the affine closing equations; this is not a separately constructed rational dynamical system. |
| If w nonempty, length(w)=length(v), scale(w)=scale(v), q(w)=q(v), then w=v | V (16830e9): ColoredCarry.coloredRationalCandidate_inj; equal denominator, preceding closing theorem, injectivity of integer casts, colorCarry_inj. A fixed nonempty binary itinerary supplies equal length and scale; indexed weight and explicit binary projection wrappers remain outstanding. |

Empty word excluded: D=0, C=0, so every rational coordinate pair solves the closing equations; division by zero in Lean does not recover this uniqueness. No assumptions of positivity of D, lattice integrality or convergence added. Rational coordinate representation does not yet establish the real convex hull or face classification. Next dependency: explicit indexed weights and barycentric formula with H>0, then exact geometric and counting clauses. Critical dimension and complementary product unchanged. Discovery paused; no main/manuscript changes.


### 16 December 2026 — rational barycentric coordinates

Prior rational candidate checkpoint 16830e9b55c25bc06f8aae8526a783a70895e64a: actual checkout and build/axiom log checked (1219 jobs, 1851 declarations, +12 declarations rather than 12 research theorems). Comparison to starting head 7ea8a749cfd61be4fc68a96f64852cef3ef3f33f shows only STATUS and FORMALIZATION Markdown changes. Manuscript thm:triangle, root imports, Entropy and Rational sources re-read; manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 unchanged. Local lean/lake absent and git ls-remote failed DNS in this run; no local compilation.

New [candidate c81d047170383a0dc5e11462f055686e34feea7f](https://github.com/h2ocoder/colored-carry-geometry/commit/c81d047170383a0dc5e11462f055686e34feea7f) in root-imported Rational.lean; [actual CI](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49937826186/job/153917805128) **VERIFIED** at this exact source commit: actual checkout and logs retrieved; 1,219 build jobs and 1,864 declarations audited under ColoredCarry within propext, Classical.choice, Quot.sound. All four named declarations print only these axioms. Lint and independent rechecker skipped.

Let H=colorWeightSum w, D=colorDenom w, A/B/G the three recursive masses, and define lambda(c)=colorMass c w / H in ℚ. All four statements below assume s=colorOddCount w>0, exactly as manuscript thm:triangle, with H>0 and D≠0; no D>0 restriction.

| Exact claim | Source, dependencies and status |
|---|---|
| For each c, 0≤lambda(c) | V (c81d047): ColoredCarry.colorBarycentric_nonneg; thm:triangle proof, colorMass_nonneg, colorWeightSum_pos, div_nonneg. |
| For each c, lambda(c)=0 iff c does not occur in w | V (c81d047): ColoredCarry.colorBarycentric_zero_iff; colorMass_zero_iff, H>0 and rational cancellation. In particular this applies to each of the three nonzero colors. |
| lambda(one)+lambda(omega)+lambda(omegaSq)=1 | V (c81d047): ColoredCarry.colorBarycentric_total; colorMass_total, H>0, division distributivity. |
| q(w)=((lambda(one)−lambda(omegaSq))H/D,(lambda(omega)−lambda(omegaSq))H/D) | V (c81d047): ColoredCarry.coloredRationalCandidate_barycentric; colorCarry_partition, colorDenom_ne_zero, positive H, field algebra. Exact coordinate convex combination of (H/D,0),(0,H/D),(−H/D,−H/D). |

Scope: excludes s=0 because H=0 and the triangle degenerates, even for nonempty all-even words. The affine coefficients are not restricted by the sign of D. Remaining P: identify recursive masses with indexed weights h_i, explicit affine independence and real convex hull/relative interior/vertex equivalences, exact enumeration (including free S3 action), full p-adic and analytic bridges. These verified declarations are algebraic components of the face theorem, not its full topological formalization. No manuscript or main edits; discovery paused.

### 16 December 2026 — uniqueness and strict support of rational affine coordinates

Re-read actual [job 153917805128](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49937826186/job/153917805128) at c81d047170383a0dc5e11462f055686e34feea7f: exact checkout, 1,219 successful build jobs, 1,864 audited declarations (+13, not 13 separate research claims); all four barycentric names passed within the standard allowlist. The compare to starting head 2dd2cdb0f7a53fbec9d15b4c73f5d4fe9c856213 lists only FORMALIZATION.md and STATUS.md changes. Manuscript thm:triangle and cor:count, root imports, Rational, Entropy, Symbolic and ParityCoding sources re-read, as well as the backlog/status. Manuscript blob remains 6a5dda3983e111a7a380df35ef5b1765ce3db3e9. Local lean/lake absent; direct git ls-remote failed DNS.

New [candidate f3444f348fba9e6bfe2304df4627712d6410b9e9](https://github.com/h2ocoder/colored-carry-geometry/commit/f3444f348fba9e6bfe2304df4627712d6410b9e9) in Rational.lean with a Linarith import. [Actual job 153950791195](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49947506044/job/153950791195) in_progress at check; raw log download returned 404 BlobNotFound while running. Neither theorem was verified at that earlier check. **VERIFIED** at f3444f348fba9e6bfe2304df4627712d6410b9e9: raw job 153950791195 retrieved 16 December (UTC 17 December 01:08), exact checkout, 1,219 successful build jobs and 1,866 audited declarations (+2); both printed names use only propext, Classical.choice, Quot.sound. Standalone leanchecker and lint were skipped; ordinary build emitted linter warnings. Let H=colorWeightSum w, D=colorDenom w, s=colorOddCount w>0, R=H/D in Q, q=coloredRationalCandidate w, and lambda(c)=colorBarycentric c w.

| Exact statement | Source, dependencies, status |
|---|---|
| For each color c, lambda(c)>0 iff c occurs in w | V (f3444f3): ColoredCarry.colorBarycentric_pos_iff; thm:triangle face proof, colorBarycentric_zero_iff, colorBarycentric_nonneg, order trichotomy. Face interpretation only for the three nonzero colors. |
| For arbitrary rational a,b,g with a+b+g=1 and q=((a-g)R,(b-g)R), necessarily (a,b,g)=(lambda(one),lambda(omega),lambda(omegaSq)) | V (f3444f3): ColoredCarry.coloredRationalCandidate_barycentric_unique; thm:triangle, colorWeightSum_pos, colorDenom_ne_zero, coloredRationalCandidate_barycentric, colorBarycentric_total, nonzero scale cancellation and linear arithmetic. No positivity hypothesis on proposed coefficients, no D>0 restriction. |

These formalize the algebraic uniqueness and support step of the existing face classification, not yet real convex hull, relative interior or vertex equivalences. For s=0, H=0, so the three vertices coincide and affine coordinates are not unique. Explicit indexed weights, real convex/face bridges, exact enumeration and analytic/p-adic consequences remain P or E as appropriate. No new discovery, no manuscript or main edit. Actual candidate CI checked and passed before further Lean edits.

### 16 December 2026 — indexed weights for the carry triangle

Read the actual successful [job 153950791195](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49947506044/job/153950791195) at f3444f348fba9e6bfe2304df4627712d6410b9e9 before editing; comparison to starting head b3e4a6afe9f966a10df467d58674e04a55825c35 reports only STATUS and FORMALIZATION changes. Re-read manuscript eq:weights, thm:triangle, cor:count, root imports, Rational, Entropy, Symbolic, Parity, ParityCoding, workflow and audit sources, backlog and status. Local lean/lake absent; direct git ls-remote failed DNS. The full manuscript and research corpus are not independently re-audited in this pass.

New [source candidate 9591b1016240c2fed8aa78149a597633237e73ec](https://github.com/h2ocoder/colored-carry-geometry/commit/9591b1016240c2fed8aa78149a597633237e73ec) adds a list of positional weighted terms to Entropy.lean. [CI job 153983017048](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49957131269/job/153983017048) completed successfully. Actual raw logs retrieved 16 December 2026 (17 December UTC): checkout exactly 9591b1016240c2fed8aa78149a597633237e73ec; 1219 successful build jobs; 1877 declarations audited under ColoredCarry within propext, Classical.choice, Quot.sound. All three named statements below print only allowed axioms. Lint and independent replay skipped. Let L(c,j,w)=colorIndexedTerms c j w, c a color, j a natural offset, w a finite colored word, and i a zero-based position.

| Exact statement | Source, dependencies, status |
|---|---|
| sum L(c,j,w)=2^j colorMass c w | V (9591b10): ColoredCarry.colorIndexedTerms_sum; manuscript eq:weights, recursive colorMass and colorScale, list sum induction, pow_succ, ring arithmetic. |
| L(c,j,w)[i]? = w[i]?.map(d ↦ if d=c then 2^(j+i) 3^colorOddCount(w.drop(i+1)) else 0) | V (9591b10): ColoredCarry.colorIndexedTerms_get; eq:weights, colorScale_eq, list induction and index/drop arithmetic. Out of range gives none. At each odd position j_i the suffix odd count is s-1-i in the manuscript's odd-position numbering. |
| sum L(c,0,w)=colorMass c w | V (9591b10): ColoredCarry.colorMass_indexed; preceding sum identity at offset zero. |

These statements cover all finite words, including the empty word, and all colors; for manuscript partition sums use the three nonzero colors, not the zero symbol. They link the recursive masses to the explicit weights at each word position. The separate conversion from suffix odd count to ordinal among nonzero positions, finite subset enumeration, geometric convex hull and relative interior, and analytic/p-adic bridges are not counted as verified by this batch. Critical dimension and complementary product manuscript statements unchanged. Check actual candidate CI before further Lean edits; repair any failure first.


### 16 December 2026 — odd-position ordinal conversion

Verified source checkpoint [9591b1016240c2fed8aa78149a597633237e73ec](https://github.com/h2ocoder/colored-carry-geometry/commit/9591b1016240c2fed8aa78149a597633237e73ec), [actual job 153983017048](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49957131269/job/153983017048): 1219 build jobs, 1877 audited declarations within the existing allowlist, all three indexed-weight declarations passed. Comparison to starting head 0e3164f5a416e1c84239d17a10a9d8ab11d4e329 shows only two documentation files changed. This declaration count includes generated declarations and is not a research theorem count.

New [candidate dc78528c47d2c2280fd1fc349490ec14afde8294](https://github.com/h2ocoder/colored-carry-geometry/commit/dc78528c47d2c2280fd1fc349490ec14afde8294) adds two theorems in Entropy.lean. [Actual CI job 154011604587](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49965738517/job/154011604587) is in progress. Raw log fetch during execution failed: NOT_FOUND: Error code: NOT_FOUND; Error: GitHub API error 404: ﻿<?xml version="1.0" encoding="utf-8"?><Error><Code>BlobNotFound</Code><Message>The specified blob does not exist.
RequestId:f39625f4-001e-00e2-0fd4-8d3f2b000000
Time:2026-12-17T03:13:53.2115052Z</Message></Error> Check exact commit's push workflow before another Lean edit. No new verification claimed.

| Exact statement | Source, dependencies, status |
|---|---|
| If w[i]? = some d and d ≠ zero, then colorOddCount(w) = colorOddCount(w.take i) + 1 + colorOddCount(w.drop(i+1)) | C: ColoredCarry.colorOddCount_at_nonzero; manuscript eq:weights, induction on word and position, recursive odd count, natural arithmetic. |
| If w[i]? = some c and c ≠ zero, then L(c,j,w)[i]? = some(2^(j+i) * 3^(colorOddCount(w)-1-colorOddCount(w.take i))) | C: ColoredCarry.colorIndexedTerms_get_ordinal; preceding identity, colorIndexedTerms_get, natural arithmetic. At j=0 this is the manuscript h_r with r the number of preceding nonzero symbols. |

The nonzero-occurrence hypothesis is essential for the extra unit in the count decomposition; e.g. w=[zero] has total odd count zero, not one. Out-of-range positions do not satisfy the occurrence premise. No condition on the closing denominator is introduced. This is the ordinal exponent identity, not a proof of the full subset-count bijection. Real convex face equivalences, finite subset enumeration, residue coding, and analytic/p-adic bridges remain outstanding. Re-read the relevant manuscript section, root imports and relevant modules; full corpus re-audit incomplete. Local lean/lake absent; direct git DNS failed. Main and manuscript unchanged; no discovery work.


### 16 December 2026 — verified ordinal weights; per-word boundary count criteria

Re-read [actual job 154011604587](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49965738517/job/154011604587) for exact source checkout `dc78528c47d2c2280fd1fc349490ec14afde8294`: completed successfully, 1,219 build jobs, 1,882 declarations audited under ColoredCarry, all within propext, Classical.choice, Quot.sound. Both named ordinal theorems printed only these axioms. Lint, tests and standalone nanoda replay skipped. Comparison to starting head ea5e7570e67fb15ba287370569e72c0b63d7f425 shows only FORMALIZATION and STATUS changes, no Lean/workflow/manuscript changes. Declaration count includes auxiliary/generated declarations, not the number of research claims. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9, cor:count and thm:lifts reread, root imports and relevant modules reviewed. Local lean/lake unavailable; direct git failed DNS. Full corpus audit incomplete.

| Exact statement | Source, dependencies, status |
|---|---|
| w[i]? = some d, d nonzero imply s = oddCount(w.take i) + 1 + oddCount(w.drop(i+1)) | V (dc78528): ColoredCarry.colorOddCount_at_nonzero; eq:weights; list induction, Nat arithmetic. |
| w[i]? = some c, c nonzero imply L(c,j,w)[i]? = some(2^(j+i) 3^(s-1-oddCount(w.take i))) | V (dc78528): ColoredCarry.colorIndexedTerms_get_ordinal; previous identity and colorIndexedTerms_get. |
| For any word w with G=0, an integral return following w exists iff D divides A and D divides H | C: ColoredCarry.colored_edge_return_iff; cor:count; colored_partition_return_iff, colorMass_total, explicit divisibility witnesses. Includes endpoints; actual open edge needs A,B>0. |
| If at least two of A,B,G are zero, an integral return following w exists iff D divides H | C: ColoredCarry.colored_vertex_return_iff; cor:count; colored_partition_return_iff, colorMass_total, signed divisibility. Positive odd count required for three distinct vertices, not for this per-word equivalence. |

New [candidate b59e27a4a8b452698aba9c7968faff4185312e4d](https://github.com/h2ocoder/colored-carry-geometry/commit/b59e27a4a8b452698aba9c7968faff4185312e4d), [CI run 49973884466](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49973884466) (in_progress); [job 154038496246](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49973884466/job/154038496246) running, raw logs returned 404 BlobNotFound mid-run. No verification claimed for either new declaration. No hypotheses in the manuscript or earlier statements weakened. The per-word edge lemma is for G=0; other edges via color permutations, finite subset/word bijections and exact cardinality 3(Z_w-2), free six-label action on interior partitions, real convex geometry, p-adic coding and analytic bridges remain outstanding. For s=0, H=0, all vertices coincide, so the count three cannot be claimed; manuscript's s>0 context essential. Next run must retrieve actual build and audit for the new exact commit before further Lean edits. Main, manuscript, critical dimension and complementary product unchanged; discovery paused.


### 16 December 2026 — verified edge/vertex criteria; all-boundary and support separation candidates

Actual [job 154038496246](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49973884466/job/154038496246) retrieved in full: checkout b59e27a4a8b452698aba9c7968faff4185312e4d, 1,219 successful build jobs, 1,889 declarations under ColoredCarry audited within propext, Classical.choice, Quot.sound. Both named declarations printed only allowed axioms. Lint, tests and standalone nanoda replay skipped. Comparison from the verified source to starting head 12c2bcab9ca30041245d00f08937d6154bf1c6c6 shows only FORMALIZATION and STATUS changed. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 remains unchanged. Reread cor:count, thm:triangle proof, root imports, Entropy, Symbolic, Rational, Parity and relevant inventory/backlog sections; not an independent audit of all modules or the entire manuscript.

| Exact statement | Source, dependencies, status |
|---|---|
| For any word with G=0, integral return exists iff D divides A and H | V (b59e27a): ColoredCarry.colored_edge_return_iff; cor:count, colored_partition_return_iff, colorMass_total. |
| If at least two masses vanish, integral return exists iff D divides H | V (b59e27a): ColoredCarry.colored_vertex_return_iff; same source/dependencies. |
| If any of A,B,G vanishes, an integral return following w exists iff D divides A, B and G individually | V (cb8096a): ColoredCarry.colored_boundary_return_all_dvd_iff; thm:triangle and cor:count, colored_partition_return_iff, explicit signed divisibility witnesses and dvd_sub. Covers all three edges and endpoints, even the degenerate all-even case. Missing-color premise needed: manuscript word 11101010 with masses (129,90,64), D=13, has integral return but none of the masses is divisible by 13. |
| For distinct colors a,b and a occurring in w, mass(a,w) differs from mass(b,w) | V (cb8096a): ColoredCarry.colorMass_ne_of_mem; thm:triangle disjoint subset sums, colorMass_equal_zero and colorMass_zero_iff. Applies in particular to any pair in a three-color assignment; if both colors are absent their masses coincide at zero. |

New [candidate cb8096a5c2b36e279ad0137024d0668fd2d8d80d](https://github.com/h2ocoder/colored-carry-geometry/commit/cb8096a5c2b36e279ad0137024d0668fd2d8d80d). [CI run 49981812359](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49981812359) status in_progress, conclusion pending. [Job 154064416762](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49981812359/job/154064416762). No verification claimed for new declarations. The mass inequality is not the free-action/cardinality proof. Remaining: finite subset/word bijections, exact edge and interior enumeration, permutation transport for all six label permutations, real convex faces, p-adic coding, analytic bridges and full corpus audit. No new discovery or manuscript changes.


### 17 December 2026 — boundary verification and permutation transport

Exact source checkpoint [cb8096a5c2b36e279ad0137024d0668fd2d8d80d](https://github.com/h2ocoder/colored-carry-geometry/commit/cb8096a5c2b36e279ad0137024d0668fd2d8d80d) passed [actual job 154064416762](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49981812359/job/154064416762). The raw log confirms checkout of the exact SHA, 1,219 successful build jobs, 1,893 declarations under ColoredCarry within propext, Classical.choice, Quot.sound, and successful axiom-audit. Both colored_boundary_return_all_dvd_iff and colorMass_ne_of_mem explicitly print only permitted axioms. The declaration count is not a count of independent theorems. The four intervening commits to da0c8f877de0d90d0a1a475141927416b153d202 changed only research/FORMALIZATION.md and research/STATUS.md. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 is unchanged; re-read cor:count and its proof. Root imports unchanged. The full source rescan was not completed in this pass; prior audited source baseline and actual build remain the evidence. Local lean/lake unavailable and direct GitHub DNS failed. No independent local kernel replay, lint or standalone tests claimed.

New candidate [7ee1286a65fec2f37e3335d897dae7b74ed4da4d](https://github.com/h2ocoder/colored-carry-geometry/commit/7ee1286a65fec2f37e3335d897dae7b74ed4da4d), [actual job 154091645481](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49990171891/job/154091645481) in progress when checked. The four declarations below are C (candidate), not verified. They transport masses under any permutation fixing zero, a prerequisite for the six-label free-action counting argument.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For e : CarryColor ≃ CarryColor, e(zero)=zero, every finite word w: colorOddCount(map e w)=colorOddCount(w) | cor:count, zero preservation and injectivity; list induction | C: ColoredCarry.colorOddCount_map_equiv |
| Under the same premises colorScale(map e w)=colorScale(w) | cor:count, colorScale_eq and previous candidate | C: ColoredCarry.colorScale_map_equiv |
| Under the same premises colorDenom(map e w)=colorDenom(w) | cor:count, length_map and previous candidate | C: ColoredCarry.colorDenom_map_equiv |
| Under the same premises for every color c (including zero), colorMass(e(c),map e w)=colorMass(c,w) | cor:count, recursive colorMass, scale transport, equivalence injectivity and list induction | C: ColoredCarry.colorMass_map_equiv |

Zero preservation is essential: a one-letter word [zero] has scale 1 and its relabeling to [one] has scale 3. The empty word is included in the transport statements. The existing cor:count assumes s>0 from thm:triangle; at s=0 all vertices coincide and the three-vertex count is not applicable. Still paper-only: congruence invariance under all permutations, full free action and orbit-cardinality divisibility by six, subset/word bijections and exact vertex/edge counts, and group-ring coefficient counts. Real convex geometry, p-adic coding, analytic dependencies and full corpus audit remain incomplete. Main and manuscript untouched; discovery remains paused.


**17 December CI repair (supersedes the pending state above).** Actual [failed job 154091645481](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49990171891/job/154091645481) for `7ee1286a65fec2f37e3335d897dae7b74ed4da4d` was retrieved: lake build failed at Entropy.lean:1080:36, where bare Equiv.injective did not elaborate as the fixed-argument equality implication. The failed build printed sorryAx for colorMass_map_equiv as a compiler error-recovery artifact; the source contained no explicit sorry/admit, and the separate axiom audit was skipped, not passed. The other three names printed permitted axioms but the batch is not verified. Last passing exact checkpoint remains `cb8096a5c2b36e279ad0137024d0668fd2d8d80d` (raw logs re-read: 1219 build jobs, 1893 audited declarations, all within allowlist). Repair candidate [80a3ed604da4231dce6b127fe60492e39383e6ab](https://github.com/h2ocoder/colored-carry-geometry/commit/80a3ed604da4231dce6b127fe60492e39383e6ab) replaces the equality iff proof with explicit constructor/intro and applications of e.injective and congrArg e. All four statements, dependencies, and zero-fixing hypothesis are unchanged. No new theorem added. [Repair job 154117726400](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49998161906/job/154117726400) in progress, raw log returned 404 BlobNotFound when checked. All four remain C until exact-commit successful build and audit are retrieved. Compared against prior successful checkpoint: only Entropy.lean and the two inventory/status files changed. Root imports read again; manuscript cor:count re-read, blob unchanged (6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Backlog read; full corpus and module rescan incomplete; local lean/lake unavailable, direct GitHub DNS resolution unavailable. Independent replay/lint not verified. Next run must check repair CI before any additional mathematics. No changes to main or manuscript, discovery paused.

### 17 December — permutation repair verified; pairwise congruence and stabilizer candidates

Actual [repair job 154117726400](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49998161906/job/154117726400) completed successfully; raw logs retrieved, exact checkout `80a3ed604da4231dce6b127fe60492e39383e6ab`, 1,219 build jobs, 1,897 declarations under ColoredCarry audited within [propext, Classical.choice, Quot.sound]. All four permutation transport declarations in the preceding table are now V at 80a3ed6; each prints only propext and Quot.sound. Tests, lint and independent nanoda replay skipped. Compared repair to starting HEAD: only FORMALIZATION.md and STATUS.md differed. All 48 root-imported modules were fetched and lexically scanned in this run; three hits were explanatory comments in CompanionBound, ParityCoding and TotientBound, no explicit sorry/admit or axiom/constant declarations detected. This is not a substitute for the actual kernel build and transitive axiom audit. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 and cor:count re-read; Backlog and root imports read. No full proof-level corpus audit claimed.

New source [candidate 0256919ded417db5959da8a9508c16741318563b](https://github.com/h2ocoder/colored-carry-geometry/commit/0256919ded417db5959da8a9508c16741318563b) adds three declarations in Entropy.lean. Initial push-run lookup empty; subsequent [actual job 154147993898](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50007341261/job/154147993898) is in progress (raw logs returned 404 BlobNotFound). **C, not verified**. Check exact source commit's actual build and axiom audit before further Lean edits.

| Exact statement | Source / dependencies | Status / declaration |
|---|---|---|
| For any finite w, existence of x:Point with coloredFollows w x x iff for every a,b:CarryColor distinct from zero individually, D(w) divides M_a(w)-M_b(w) | cor:count, eq:congruence; colored_partition_return_iff, pairwise subtraction of divisibilities, cases on four labels | V (0256919): ColoredCarry.colored_partition_return_pairwise_iff |
| For every equivalence e of CarryColor fixing zero and finite word w, existence of an integral return for map e w iff existence for w | cor:count; preceding pairwise criterion, colorDenom_map_equiv, colorMass_map_equiv, injectivity/surjectivity | V (0256919): ColoredCarry.colored_partition_return_map_equiv |
| For every zero-fixing equivalence e, finite word w with map e w=w, and c∈w, e(c)=c | cor:count; colorMass_map_equiv, colorMass_ne_of_mem | V (0256919): ColoredCarry.colorMap_stabilizer_fixes_mem |

The last statement implies trivial stabilizers when all three nonzero labels occur, with zero fixed by hypothesis. Without full support an unused pair of labels can be swapped: w=[one] is fixed by swapping omega and omegaSq. The pairwise criterion excludes the zero letter, whose mass is not part of eq:congruence; the empty word is allowed by these arithmetic statements, not by the nondegenerate triangle theorem. These candidates do not count six permutations, construct the orbit partition, prove cardinal divisibility, or establish the subset/word bijection and exact edge count. The real convex geometry and analytic/p-adic bridges remain paper-only or partially mapped; full corpus audit remains incomplete. No discovery, main or manuscript changes.


### 17 December — pairwise congruence and stabilizer verified; full-support orbit candidates

Actual [job 154147993898](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50007341261/job/154147993898) checked: exact checkout `0256919ded417db5959da8a9508c16741318563b`, 1,219 successful build jobs, 1,900 declarations under ColoredCarry within [propext, Classical.choice, Quot.sound]. The three preceding declarations each print exactly those permitted axioms; tests, lint and independent nanoda replay skipped. Compared source checkpoint to starting head c0ca9949995363297f777b163634fd5a99ac7831: only FORMALIZATION.md and STATUS.md changed. Manuscript blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9 unchanged; re-read cor:count. Root imports, Backlog and Entropy.lean read. Full imported-module rescan attempted but connector call limit interrupted it; previous complete scan remains the prior checkpoint, not a new complete scan. Local lean/lake absent; direct GitHub DNS failed.

New [source candidate 4dd12ee](https://github.com/h2ocoder/colored-carry-geometry/commit/4dd12ee7ce734c063591d7842bf2ac2c0409942c) adds the following two declarations. **C, not verified.** [Exact job 154178713554](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50016455279/job/154178713554) in_progress/pending. Raw logs unavailable: NOT_FOUND: Error code: NOT_FOUND; Error: GitHub API error 404: ﻿<?xml version="1.0" encoding="utf-8"?><Error><Code>BlobNotFound</Code><Message>The specified blob does not exist.
RequestId:7e96552a-301e-002b-3405-8e672d000000
Time:2026-12-17T09:04:48.

| Exact statement | Source / dependencies | Status / declaration |
|---|---|---|
| For each zero-fixing equivalence e and finite w containing every nonzero CarryColor, every nonzero color occurs in map e w | cor:count, free label action; surjectivity, e(0)=0, List.mem_map | C: ColoredCarry.colorMap_full_support |
| For finite w containing every nonzero color, zero-fixing equivalences e,f, if map e w = map f w then e=f | cor:count; structural induction on list map equality, Equiv.ext, zero fixed by both | C: ColoredCarry.colorMap_injective_of_support |

These are the support and orbit injection prerequisites only. With w=[one], swapping omega and omegaSq fixes w; full support is sufficient, and not claimed necessary. The previous congruence invariance ensures integral return membership is preserved. Still needed: preservation of a fixed binary itinerary (not just length and count), the six-element permutation set, actual finite orbit partition and cardinal divisibility, subset/word bijections, edge count, real convex geometry and analytic/p-adic bridges. Full proof-level corpus audit incomplete. No manuscript, main, or discovery changes.


### 17 December — orbit injection verified; exact local orbit size candidate

Actual [job 154178713554](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50016455279/job/154178713554) checked: checkout 4dd12ee7ce734c063591d7842bf2ac2c0409942c, 1,219 successful build jobs, 1,902 declarations under ColoredCarry within [propext, Classical.choice, Quot.sound]. Both `ColoredCarry.colorMap_full_support` and `ColoredCarry.colorMap_injective_of_support` print only propext and Quot.sound; **V at 4dd12ee7ce734c063591d7842bf2ac2c0409942c**. Tests/lint/nanoda skipped. Comparison from that commit to the starting research head showed only FORMALIZATION.md and STATUS.md changed. Re-read STATUS, Backlog, inventory, root imports, Entropy and Symbolic, manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Full module rescan and corpus proof audit not completed this run. Local Lean/lake absent; direct GitHub DNS failed.

New [source candidate 28fe4c5](https://github.com/h2ocoder/colored-carry-geometry/commit/28fe4c5815eae276f320d9b3ce6799f491558bf3) adds the binary mask and the finite set of zero-fixing permutations, with the following four statements. **C, not verified.** [Exact job 154217122697](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50027707203/job/154217122697) in progress; raw logs returned 404 BlobNotFound. New import Mathlib.Data.Fintype.Perm (public API documentation checked; pinned version still needs CI).

| Exact statement | Source / dependencies | Status / declaration |
|---|---|---|
| For e fixing zero and every finite w, map (c ↦ decide(c ≠ zero)) (map e w) equals map (c ↦ decide(c ≠ zero)) w | cor:count fixed itinerary; list induction, injectivity, zero fixation | C: ColoredCarry.colorBinaryMask_map_equiv |
| e belongs to colorPerms = permsOfFinset {one, omega, omegaSq} iff e(zero)=zero | cor:count six label permutations; mathlib mem_perms_of_finset_iff, cases on CarryColor | C: ColoredCarry.mem_colorPerms_iff |
| colorPerms.card = 6 | cor:count; mathlib card_perms_of_finset, finite 3! computation | C: ColoredCarry.colorPerms_card |
| For w containing every nonzero color, (colorPerms.image (e ↦ map e w)).card = 6 | cor:count; colorMap_injective_of_support, mem_colorPerms_iff, Finset.card_image_iff, colorPerms_card | C: ColoredCarry.colorMap_orbit_card |

The binary mask is positionwise, not a mere count (e.g. [one,zero] and [zero,one] have equal length and odd count but different masks). The orbit cardinality is for one word, not for all integral interior words. Full support suffices; an all-zero word has orbit size one, and a one-color word has size three. To finish cor:count, construct the finite fixed-mask/full-support/integral-return set, show it is partitioned by these six-element orbits, transfer to distinct integral candidates, and prove the exact edge subset formula. Real convex geometry and analytic/p-adic bridges remain unverified or partial. Main and manuscript untouched; discovery paused.


### 17 December — local orbit build failed; proof/elaboration repair pending

Actual [job 154217122697](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50027707203/job/154217122697) for `28fe4c5815eae276f320d9b3ce6799f491558bf3` failed during lake build. Entropy.lean:1226 did not simplify the negated zero comparison under decide; lines 1258–1259 inferred a function type instead of Equiv.Perm for the Finset.image argument, leaving the orbit declaration unavailable at line 1270. The compiler's recovery printed sorryAx for colorBinaryMask_map_equiv (not a source admission). The independent root axiom audit was skipped. The other two permutation declarations printed only allowed axioms but are not promoted because the whole build failed.

[Repair source 1a76b53](https://github.com/h2ocoder/colored-carry-geometry/commit/1a76b53b4ebebd39deb4c079d17ff992fe52ba76) uses an explicit change to a cons equality, rewrites the tail by induction, and splits on c=zero using the established equivalence; explicitly annotates the permutation binder in both Finset.image expressions. No mathematical statement or hypothesis changes. All four rows immediately above remain C (candidate). [Exact repair job 154254455183](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50038563352/job/154254455183) in progress; raw log retrieval returned 404 BlobNotFound. No new verified count. Last successful exact commit 4dd12ee7ce734c063591d7842bf2ac2c0409942c, [actual job 154178713554](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50016455279/job/154178713554) re-read: 1219 build jobs, 1902 declarations within propext, Classical.choice, Quot.sound. Independent replay/lint/tests not established.

Re-read root imports (48), Entropy, fetched Symbolic, STATUS/Backlog/inventory and manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Full source rescan and corpus audit not completed; local Lean/lake absent and GitHub DNS did not resolve. No new theorem work until repair passes. Remaining exact global orbit partition, edge subset count, real geometry and analytic bridges as above. Main, manuscript and discovery untouched.

### 17 December — second binary-mask CI repair, exact audit pending

[Actual repair job 154254455183](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50038563352/job/154254455183) for `1a76b53b4ebebd39deb4c079d17ff992fe52ba76` failed at Entropy.lean:1230:4. In the positive case c=zero, simp [hc, hec] rewrote c before using hec and left precisely e CarryColor.zero = CarryColor.zero, already the hypothesis he. Compiler recovery printed sorryAx for colorBinaryMask_map_equiv, not an explicit admission. The three other candidate declarations (mem_colorPerms_iff, colorPerms_card, colorMap_orbit_card) printed only allowed axioms, but build failed and root axiom audit was skipped; all four remain candidates.

[Proof-only repair 2875565](https://github.com/h2ocoder/colored-carry-geometry/commit/2875565d9f239f074fb2d57314f56bbebc11414e) replaces the positive case by simp [hc, he]. No changes to statements, premises, imports or the other three proofs. [Exact source job 154293897298](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50050056986/job/154293897298) in progress at check; raw logs returned 404 BlobNotFound. Last verified exact source 4dd12ee7ce734c063591d7842bf2ac2c0409942c: [actual logs re-read](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50016455279/job/154178713554), 1219 build jobs and 1902 declarations within propext, Classical.choice, Quot.sound. Independent kernel replay, lint and tests not established.

Re-read STATUS, Backlog, inventory, 48 root imports, Entropy and Symbolic, and manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Full module rescan and corpus proof audit incomplete. Next check exact source CI first; no new theorem work before successful build and root audit. Global orbit partition/divisibility, edge subset bijection, real geometry and analytic bridges remain open. Main and manuscript unchanged; discovery paused.

### 17 December — exact six-element orbit repair verified; orbit-class candidates

[Exact source 2875565d9f239f074fb2d57314f56bbebc11414e](https://github.com/h2ocoder/colored-carry-geometry/commit/2875565d9f239f074fb2d57314f56bbebc11414e) passed [actual job 154293897298](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50050056986/job/154293897298): logs show exact checkout, 1222 successful build jobs (including the root rebuild), and 1909 declarations audited under ColoredCarry within propext, Classical.choice, Quot.sound. All four named declarations colorBinaryMask_map_equiv, mem_colorPerms_iff, colorPerms_card, colorMap_orbit_card printed only allowed axioms; V at this exact commit. The declaration count is not a count of paper claims. Nanoda replay skipped; no independent lint/test certification. Comparison from exact source to starting branch showed only STATUS and FORMALIZATION changes. Manuscript cor:count reread; blob remains 6a5dda3983e111a7a380df35ef5b1765ce3db3e9.

New [candidate c808be619941f6a9952a5415dc009bad049b8544](https://github.com/h2ocoder/colored-carry-geometry/commit/c808be619941f6a9952a5415dc009bad049b8544) defines O(w) as the image of colorPerms under e ↦ w.map e. [Exact push job 154330950083](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50060848099/job/154330950083) in progress; raw logs 404 BlobNotFound. No verification claimed. All five new statements are candidates.

| Exact statement | Proof source and dependencies | Status / declaration |
|---|---|---|
| w ∈ O(w) for every finite colored word w | cor:count, identity permutation in colorPerms via mem_colorPerms_iff, list induction | C: ColoredCarry.colorOrbit_self_mem |
| For e fixing zero, O(w.map e) ⊆ O(w) | cor:count; compose e with f fixing zero, mem_colorPerms_iff, Finset.mem_image, List.map_map | C: ColoredCarry.colorOrbit_map_subset |
| For e fixing zero, O(w.map e)=O(w) | inverse permutation fixes zero, list cancellation, previous subset lemma in both directions | C: ColoredCarry.colorOrbit_map_eq |
| v ∈ O(w) implies O(v)=O(w) | previous equality, Finset.mem_image | C: ColoredCarry.colorOrbit_eq_of_mem |
| v ∈ O(w), all nonzero colors occur in w ⇒ equal binary masks, all nonzero colors occur in v, and (∃x, coloredFollows v x x) ↔ (∃x, coloredFollows w x x) | colorBinaryMask_map_equiv, colorMap_full_support, colored_partition_return_map_equiv, membership criterion | C: ColoredCarry.colorOrbit_mem_invariants |

These statements concern marked words, not primitive cycles; full support is required for the existing six-element cardinality theorem, not orbit equality (e.g. all-zero word has singleton orbit). Global finite orbit partition/count and edge subset bijection remain unproved. Re-read STATUS, Backlog, inventory, root imports, Entropy and Symbolic, and manuscript cor:count; full module rescan and mathematical corpus audit not completed this run. No analytic bridge, critical-dimension or complementary-product manuscript edit, main edit or discovery work. Next verify exact candidate build and audit before further theorem work.

### 17 December — orbit equivalence verified; finite family cardinality candidates

Actual [job 154330950083](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50060848099/job/154330950083) passed for exact checkout `c808be619941f6a9952a5415dc009bad049b8544`: 1,222 successful build jobs, 1,915 declarations audited under ColoredCarry, all within [propext, Classical.choice, Quot.sound]. Each of colorOrbit_self_mem, colorOrbit_map_subset, colorOrbit_map_eq, colorOrbit_eq_of_mem and colorOrbit_mem_invariants printed only those axioms; all five preceding entries are V at that exact source commit. The preceding candidate record is historical. Comparison to starting head `8ebec5d54e2cc2f59cede5c93ca249d0ca131f1c` reports only FORMALIZATION and STATUS documentation changes. The count is of declarations, not independent paper claims.

New candidate [c7e9a1540b22d92dfc0fcea495af51a027ee7527](https://github.com/h2ocoder/colored-carry-geometry/commit/c7e9a1540b22d92dfc0fcea495af51a027ee7527), [push CI 50072655961](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50072655961) queued at first check; [job 154371973271](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50072655961/job/154371973271) subsequently in progress, raw logs returned 404 BlobNotFound; no new verification claimed.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For any finite family S closed under O(v) for all v∈S, and w∈S, {v∈S : O(v)=O(w)}=O(w) | manuscript cor:count free-action proof; colorOrbit_self_mem, colorOrbit_eq_of_mem, Finset.mem_filter | C: ColoredCarry.colorOrbit_filter_eq |
| Under the same closure hypothesis and full nonzero support for every member of S, card S = 6 card (image O S) | previous fiber equality, colorMap_orbit_card, Finset.card_eq_sum_card_fiberwise and sum_congr | C: ColoredCarry.colorOrbit_family_card |
| Under the same two hypotheses, 6 divides card S | previous exact cardinality identity | C: ColoredCarry.colorOrbit_family_six_dvd |

This is a generic finite family theorem, not yet the complete fixed-mask integral interior count: construct the finite family of all matching marked words, prove its exact membership characterization and closure by colorOrbit_mem_invariants, and identify it with the manuscript's interior candidates (including geometric/real bridge). Full support is indispensable: the singleton all-zero family is closed but its cardinality is one. Arbitrarily deleting relabelings from a fully supported family would violate closure. Edge subset count and analytic bridges remain unformalized. Read STATUS/Backlog/inventory, root imports, Entropy, Symbolic, and manuscript cor:count (unchanged blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9). Full module rescan and corpus audit not completed; no independent local replay or manuscript compilation claimed. Main and manuscript untouched; no discovery work. Verify exact CI before any further mathematics.


### 17 December — finite family cardinality verified; complete fixed-mask family candidates

Actual [job 154371973271](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50072655961/job/154371973271) for exact checkout `c7e9a1540b22d92dfc0fcea495af51a027ee7527` passed: 1,222 successful build jobs, 1,918 declarations under ColoredCarry audited within [propext, Classical.choice, Quot.sound]. All three printed declarations colorOrbit_filter_eq, colorOrbit_family_card, colorOrbit_family_six_dvd depend only on these axioms; the preceding three entries are V at this exact commit. Test and lint steps skipped; no independent local kernel replay claimed. Comparison to starting head 0466e043d6108632e8cb9a627f96dd103f714093 shows only research/FORMALIZATION.md and research/STATUS.md changed.

New candidate [d9b25054c17bf3feb837c6cbdf75bf64804402f3](https://github.com/h2ocoder/colored-carry-geometry/commit/d9b25054c17bf3feb837c6cbdf75bf64804402f3), [exact push job 154412596772](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/50084175245/job/154412596772) queued, raw log retrieval 404 BlobNotFound. No new verification claimed. Define W(n) recursively by prepending all four colors to every length-(n−1) word, with W(0)={[]}. Define I(b) by filtering W(length b) for binary mask b, full nonzero support and an integral return. The filter is noncomputable (classical decidability); it is an exact finite set, not an executable enumerator.

| Exact statement | Proof source / dependencies | Status / declaration |
|---|---|---|
| For n∈ℕ and colored list w, w∈W(n) iff length w=n | cor:count finite marked-word universe; induction on n, Finset.mem_biUnion, Finset.mem_image | C: ColoredCarry.mem_colorWordsOfLength_iff |
| For any binary list b and colored list w, w∈I(b) iff colorBinaryMask w=b, every nonzero color occurs in w, and ∃x:Point, coloredFollows w x x | cor:count; previous enumeration lemma, mask length preservation, Finset.mem_filter | C: ColoredCarry.mem_integralInteriorWords_iff |
| For w∈I(b), O(w)⊆I(b) | previous characterization and colorOrbit_mem_invariants | C: ColoredCarry.integralInteriorWords_closed |
| For every binary list b, 6 divides card I(b) | previous two lemmas, verified colorOrbit_family_six_dvd | C: ColoredCarry.integralInteriorWords_six_dvd |

No extra hypotheses on b (empty or short masks give no fully supported words). The family counts marked words, not primitive cycles; no quotient by cyclic rotations. Full support is not dispensable (all-zero singleton). Real geometric interior correspondence and point-count bijection still require explicit audit/formalization; exact edge subset cardinality and analytic bridges remain outstanding. Re-read STATUS, Backlog, inventory, 48 root imports, Entropy, Symbolic, and manuscript cor:count from blob 6a5dda3983e111a7a380df35ef5b1765ce3db3e9; full module rescan and corpus audit incomplete. Local lean/lake unavailable. Main and manuscript untouched; no discovery research. Check exact candidate CI first next run.

## Claim/dependency audit: first batch

Status codes: V = module checked at the verified checkpoint (only the named
declaration, not surrounding paper claims); P = paper proof; C = candidate,
CI pending; E = external analytic theorem dependency; U = unreviewed.

| Claim / exact scope | Source | Dependencies / caveat | Status / declaration |
|---|---|---|---|
| Scalar parity coding injectivity with a fixed odd denominator | ParityCoding | fixed denominator, not rationality of complement | V: see module |
| Opposite parities force product contraction above numerator-height thresholds; two complementary fixed-odd-denominator orbits cannot both be nonperiodic | Symbolic | complementary parity at every step; does not prove every integer has rational complement | V: `complementary_product_drop`, `complementary_one_periodic` |
| A closed modular walk at its own positive D iff there is a positive integral return with prescribed word | ResonantClosure | positive odd count; specified length need not be least period | V: `closed_iff_cycle`, `closed_iff_dvd`, `quotient_realizes` |
| Exact carry displacement C=D*x+2^n(y-x) for a realized parity word | EndpointDefect | actual parity realization | V: `carry_displacement` |
| Shifted carry E=C+D and its cycle equation | EvenCharge | actual return for cycle statement | V: `evenCharge_eq`, `cycle_evenCharge` |
| E>=0, E+2^n<=3^n, E>0 given an even-input witness | Ordinary-time-prime-spacing §1 | all-odd arcs have E=0 | V (new checkpoint): `evenCharge_nonneg`, `evenCharge_bound`, `evenCharge_pos` |
| 2^n(y+1)=3^s(x+1)+E for an actual realized arc | Ordinary-time-prime-spacing §1 | verified prefix numerator and E=C+D | V (new checkpoint): `evenCharge_endpoint` |
| Common divisor m of x+1 and y+1 is <=3^n-2^n when at least one even input | Ordinary-time-prime-spacing §1 | previous candidates and Int.le_of_dvd; no pure-odd assertion | V (new checkpoint): `evenCharge_common_bound` |
| Marked gap N>delta log2(X)/(log2 3+delta), disjoint-gap density and short-tail bound | Ordinary-time-prime-spacing §§1–3 | common divisor bound, log monotonicity, X_j>=X_i/2^N, marked gap accounting, separate cyclic/open endpoints | P, finite arithmetic reviewed; not kernel verified |
| T=A/n tends to infinity | Global-peak-novelty §1 | fixed-R Evertse estimate from Peak-rough-separation; order of limits essential | E; not formalized |
| Height-weighted adaptive prime mass, exact Mersenne overlap, novelty limit | Global-peak-novelty §§2–3 | spacing, finite layer integration, exact h/d peak equation, T->infty for limit | P/E; finite algebra reviewed; no new Lean proof |
| Normalized carry B_ij<2^E 3^(O-d_last); exclusive product L/L2 and quadratic cut cost | Growing-peak-overlap §§1–2 | pairwise valuations and actual peak arcs; must not double count overlapping windows | P; reviewed finite identities; build valuation framework next |
| r=o(sqrt T) exclusive mass | Growing-peak-overlap §3 | previous exact budget and external clock-derived T->infty | P/E |
| Large-prime totient loss <=8n/(J-1) plus O(log n) open boundary | Totient-order-budget §1 | cyclic prime spacing, binomial bin bound, actual fixed seed for boundary | P; elementary proof reviewed |
| Low-order layers gcd(q,M_L); joint signed short relation modulus and grid injectivity | Totient-order-budget §§2–3 | pairwise coprime exclusive factors; higher valuation layers refer to ORIGINAL exponent | P; elementary proof reviewed |
| Exact repeated affine zero return clocks | Totient-order-budget §4 | odd prime LTE; only actually repeated modular block; zero starting residue | P; reviewed, formalize LTE dependency |
| Affine order D^(k-1)*q and residue period D^k/gcd(D^k,C-Dz) | Affine-closing-clocks §§1–2 | D>1 odd (coprime six if s>0); p-adic LTE and CRT; equivalent closure test, not independent incompatibility | P; reviewed; use mathlib LTE and modular group API |
| q=D/gcd(D,y-x) for true integer arc | Affine-closing-clocks §3 | EndpointDefect.carry_displacement, odd D for n>0 | V (e44fd66): carry_displacement_gcd; quotient bound P |
| Primitive packed rational word counterfamily | Affine-closing-clocks §4 | prime s, chosen n, nonintegral rational closure; no actual positive cycle witness | P; reviewed |
| Evertse fixed-window roughness budget | Peak-rough-separation §1 | published theorem with nondegeneracy, finite prime places, ordinary max height; verify cited statement independently before formalizing, no new axioms | E; pending source-level audit |

First-pass reviews above check local algebra, signs, divisibility,
scope and limit dependencies; they are not completed independent
claim-by-claim proof certifications. Nothing on the list is promoted
to V merely because it has been tested. Unverified analytic theorem dependencies
may require substantial mathlib development. Neither scalar problem is solved.

## Order of work

1. Check candidate CI and repair if necessary. Formalize actual-arc displacement
   divisor equivalence via EndpointDefect.remove_twos; prove the gcd formulation
   with exact hypotheses. Confirm elementary shifted arc bounds.
2. Formalize peak arc clocks, normalized even carry, shared rough gcd and
   prime-power valuation layers; finite list/window counting and CRT before logs.
3. Formalize totient tail and Mersenne/relation lcm facts; affine spectrum via
   existing mathlib LTE and ZMod units, proving every required bridge.
4. Audit external S-unit results, standard log bounds, asymptotic and
   averaging steps, exact certificates and counterexamples. Mark conditional
   theorems explicitly until all prerequisites are proved.
5. Older 171-note corpus and manuscript: map every theorem statement to its
   exact formalization, not just its closest module. Resolve gaps transparently.
   Critical fiber dimension and complementary-product manuscript statements
   must not be silently strengthened or removed. Final completion requires
   full coverage and a fresh successful audit, not just a green build.

## Baseline module import inventory (48, checked at baseline)

- `ColoredCarry.Entropy`
- `ColoredCarry.Symbolic`
- `ColoredCarry.CompanionBound`
- `ColoredCarry.ParityCoding`
- `ColoredCarry.IntegralComplement`
- `ColoredCarry.DenominatorClock`
- `ColoredCarry.GlobalClock`
- `ColoredCarry.TotientBound`
- `ColoredCarry.SuccessorCapacity`
- `ColoredCarry.FiniteHeight`
- `ColoredCarry.Parity`
- `ColoredCarry.Rational`
- `ColoredCarry.Sparsity`
- `ColoredCarry.Precision`
- `ColoredCarry.Contraction`
- `ColoredCarry.Period`
- `ColoredCarry.Valley`
- `ColoredCarry.ValleyTrace`
- `ColoredCarry.ResidueOperator`
- `ColoredCarry.VisitPacking`
- `ColoredCarry.HeightOperator`
- `ColoredCarry.PairedWindows`
- `ColoredCarry.ThreeWindows`
- `ColoredCarry.WindowCertificate`
- `ColoredCarry.AgreementBudget`
- `ColoredCarry.Overlap`
- `ColoredCarry.Shear`
- `ColoredCarry.PrimeCuts`
- `ColoredCarry.CarryFrequency`
- `ColoredCarry.WindowDivisors`
- `ColoredCarry.MixedDigits`
- `ColoredCarry.ShellCrossing`
- `ColoredCarry.TraceRecovery`
- `ColoredCarry.Transition`
- `ColoredCarry.ResonantClosure`
- `ColoredCarry.PrefixGap`
- `ColoredCarry.TraceRatio`
- `ColoredCarry.RotationGap`
- `ColoredCarry.OrbitFingerprint`
- `ColoredCarry.MergedEndpoint`
- `ColoredCarry.RuleQueries`
- `ColoredCarry.EvenCharge`
- `ColoredCarry.DropSum`
- `ColoredCarry.DualSum`
- `ColoredCarry.QuarterShift`
- `ColoredCarry.OrderedSums`
- `ColoredCarry.EndpointDefect`
- `ColoredCarry.InverseLift`

## Explicit declarations printed by the baseline log (109)

The full audit covered 1517 declarations; the following are the unique
explicit print-axiom names in the build log, not an exhaustive declaration list.

- `ColoredCarry.subcritical_eventuallyPeriodic`
- `ColoredCarry.expanding_line_not_periodic`
- `ColoredCarry.complementary_one_periodic`
- `ColoredCarry.rank_factor_bound`
- `ColoredCarry.companion_period_power_bound`
- `ColoredCarry.companion_period_bit_bound`
- `ColoredCarry.companion_denominator_gt_245b`
- `ColoredCarry.scalar_parity_prefix_dvd`
- `ColoredCarry.scalar_parity_injective`
- `ColoredCarry.complement_repeat_of_repeat`
- `ColoredCarry.complementary_both_periodic`
- `ColoredCarry.special_predecessor`
- `ColoredCarry.integral_complement_two_step`
- `ColoredCarry.integral_complementary_iff`
- `ColoredCarry.inverse_odd_numerator`
- `ColoredCarry.inverse_odd_preserves_three_unit`
- `ColoredCarry.forward_odd_clock`
- `ColoredCarry.forward_odd_preserves_three_unit`
- `ColoredCarry.global_three_clock`
- `ColoredCarry.positive_even_later`
- `ColoredCarry.power_three_companion_reaches_trivial`
- `ColoredCarry.divisor_rank_factor`
- `ColoredCarry.divisor_period_power_bound`
- `ColoredCarry.successor_distinct_capacity`
- `ColoredCarry.successor_region_capacity`
- `ColoredCarry.scalar_parity_prefix_eq_of_small_diff`
- `ColoredCarry.complementary_repeat_transfers_in_window`
- `ColoredCarry.finite_height_budget`
- `ColoredCarry.distinct_odd_rank_square`
- `ColoredCarry.line_prefix_no_repeat`
- `ColoredCarry.line_pair_obstruction`
- `ColoredCarry.numerator_equations`
- `ColoredCarry.rational_subcritical_repeat`
- `ColoredCarry.scalar_sparse`
- `ColoredCarry.segment_shift`
- `ColoredCarry.reciprocal_bound`
- `ColoredCarry.scalar_distortion`
- `ColoredCarry.uniform_complement`
- `ColoredCarry.scalar_escape_multiplier`
- `ColoredCarry.line_uniform`
- `ColoredCarry.rational_period_lock`
- `ColoredCarry.Valley.pair_chain`
- `ColoredCarry.Valley.valley_residue`
- `ColoredCarry.Valley.propagate_next`
- `ColoredCarry.Valley.many_arcs`
- `ColoredCarry.Valley.bracket`
- `ColoredCarry.Valley.complete_run`
- `ColoredCarry.Valley.expansion_bounds`
- `ColoredCarry.Valley.trace_eq`
- `ColoredCarry.Valley.separated_sum`
- `ColoredCarry.Residue.exact_contrast`
- `ColoredCarry.Residue.no_three_after_odd`
- `ColoredCarry.Residue.incompatible`
- `ColoredCarry.VisitPacking.row_injective`
- `ColoredCarry.VisitPacking.shift_packing`
- `ColoredCarry.VisitPacking.prefix_unique`
- `ColoredCarry.VisitPacking.high_prefix`
- `ColoredCarry.VisitPacking.capped_prefix`
- `ColoredCarry.PairedWindows.pooled_mass`
- `ColoredCarry.PairedWindows.stride_mass`
- `ColoredCarry.PairedWindows.incoming`
- `ColoredCarry.PairedWindows.translate_mass`
- `ColoredCarry.PairedWindows.suffix_gap`
- `ColoredCarry.ThreeWindows.three_forms`
- `ColoredCarry.ThreeWindows.exclude_plane`
- `ColoredCarry.ThreeWindows.three_mass`
- `ColoredCarry.ThreeWindows.short_vector_64`
- `ColoredCarry.ThreeWindows.address_64`
- `ColoredCarry.ThreeWindows.carry_floor`
- `ColoredCarry.ThreeWindows.unique_orbit_64`
- `ColoredCarry.ThreeWindows.witness_64`
- `ColoredCarry.AgreementBudget.scaled_carry`
- `ColoredCarry.AgreementBudget.line_cost`
- `ColoredCarry.AgreementBudget.total_gain`
- `ColoredCarry.TraceRatio.ratio_step`
- `ColoredCarry.TraceRatio.ratio_path`
- `ColoredCarry.TraceRatio.modulus_at_anchor`
- `ColoredCarry.merged_endpoint_window`
- `ColoredCarry.merged_endpoint_card`
- `ColoredCarry.ResonantClosure.evenCharge_eq`
- `ColoredCarry.ResonantClosure.evenCharge_prefix`
- `ColoredCarry.ResonantClosure.cycle_evenCharge`
- `ColoredCarry.DropSum.fullSum_eq`
- `ColoredCarry.DropSum.fullSum_gap`
- `ColoredCarry.DropSum.stride_inj`
- `ColoredCarry.DualSum.product_mod`
- `ColoredCarry.DualSum.reverse_sum_eq`
- `ColoredCarry.QuarterShift.step`
- `ColoredCarry.QuarterShift.telescope`
- `ColoredCarry.ResonantClosure.carry_displacement`
- `ColoredCarry.ResonantClosure.displacement_unique`
- `ColoredCarry.InverseLift.digit_unique`
- `ColoredCarry.InverseLift.odd_family`
- `ColoredCarry.ResonantClosure.bounded_displacement_realizes`
- `ColoredCarry.OrderedSums.adjacent_three_reset`
- `ColoredCarry.OrderedSums.reverse_four_bounds`
- `ColoredCarry.OrderedSums.minimum_exposure`
- `ColoredCarry.OrderedSums.reverse_power`
- `ColoredCarry.OrderedSums.no_split`
- `ColoredCarry.OrderedSums.keep_order`
- `ColoredCarry.OrderedSums.four_reset`
- `ColoredCarry.OrderedSums.seven_reset`
- `ColoredCarry.OrderedSums.isolated_three_reset`
- `ColoredCarry.OrderedSums.prime_shift`
- `ColoredCarry.OrderedSums.lift_count`
- `ColoredCarry.OrderedSums.weighted_pair`
- `ColoredCarry.OrderedSums.shiftSum_vanish`
- `ColoredCarry.OrderedSums.shiftSum_frobenius`
- `ColoredCarry.OrderedSums.prime_shift_on_sumset`

## Research note inventory (171 files at sprint start)

This is file-level coverage tracking, NOT completed theorem-level audit.
Every U entry must be split into claims, prerequisites, precise names and
status; even partly formalized material remains U here until reviewed.
No inference from a filename is made.

| File | First-pass status |
|---|---|
| [Adaptive-period.md](Adaptive-period.md) | U — not independently audited in this sprint |
| [Affine-closing-clocks.md](Affine-closing-clocks.md) | Affine order/spectrum proof reviewed; open-path displacement identity already verified, new order and spectra paper only. |
| [Agreement-budget.md](Agreement-budget.md) | U — not independently audited in this sprint |
| [Arithmetic-copy-budgets.md](Arithmetic-copy-budgets.md) | U — not independently audited in this sprint |
| [Arithmetic-tensor-observations.md](Arithmetic-tensor-observations.md) | U — not independently audited in this sprint |
| [Asymptotic-phase-transfer.md](Asymptotic-phase-transfer.md) | U — not independently audited in this sprint |
| [Backlog.md](Backlog.md) | Priority log, not a theorem. |
| [Band-capacity.md](Band-capacity.md) | U — not independently audited in this sprint |
| [Bidirectional-dimer-bound.md](Bidirectional-dimer-bound.md) | U — not independently audited in this sprint |
| [Block-clock.md](Block-clock.md) | U — not independently audited in this sprint |
| [Block-dilations.md](Block-dilations.md) | U — not independently audited in this sprint |
| [Branch-nullity.md](Branch-nullity.md) | U — not independently audited in this sprint |
| [Carry-partition-fourier.md](Carry-partition-fourier.md) | U — not independently audited in this sprint |
| [Clock-join.md](Clock-join.md) | U — not independently audited in this sprint |
| [Clock-resultants.md](Clock-resultants.md) | U — not independently audited in this sprint |
| [Coarse-CRT.md](Coarse-CRT.md) | U — not independently audited in this sprint |
| [Coherent-odd-blocks.md](Coherent-odd-blocks.md) | U — not independently audited in this sprint |
| [Coherent-single-even-clusters.md](Coherent-single-even-clusters.md) | U — not independently audited in this sprint |
| [Coherent-valley-propagation.md](Coherent-valley-propagation.md) | U — not independently audited in this sprint |
| [Collatz-questions.md](Collatz-questions.md) | U — not independently audited in this sprint |
| [Common-residue-cost.md](Common-residue-cost.md) | U — not independently audited in this sprint |
| [Companion-chain-capacity.md](Companion-chain-capacity.md) | U — not independently audited in this sprint |
| [Companion-coset-collision.md](Companion-coset-collision.md) | U — not independently audited in this sprint |
| [Companion-denominator-clock.md](Companion-denominator-clock.md) | U — not independently audited in this sprint |
| [Companion-denominator-sieve.md](Companion-denominator-sieve.md) | U — not independently audited in this sprint |
| [Companion-exit-tree-packing.md](Companion-exit-tree-packing.md) | U — not independently audited in this sprint |
| [Companion-multistep-capacity.md](Companion-multistep-capacity.md) | U — not independently audited in this sprint |
| [Companion-period-bound.md](Companion-period-bound.md) | U — not independently audited in this sprint |
| [Companion-real-window.md](Companion-real-window.md) | U — not independently audited in this sprint |
| [Companion-subgroup-bound.md](Companion-subgroup-bound.md) | U — not independently audited in this sprint |
| [Companion-successor-bound.md](Companion-successor-bound.md) | U — not independently audited in this sprint |
| [Complementary-cut-prime-sieve.md](Complementary-cut-prime-sieve.md) | U — not independently audited in this sprint |
| [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md) | U — not independently audited in this sprint |
| [Context-order.md](Context-order.md) | U — not independently audited in this sprint |
| [Critical-growth-distortion.md](Critical-growth-distortion.md) | U — not independently audited in this sprint |
| [Critical-zero-returns.md](Critical-zero-returns.md) | U — not independently audited in this sprint |
| [Cycle-spread.md](Cycle-spread.md) | U — not independently audited in this sprint |
| [Cyclic-weights.md](Cyclic-weights.md) | U — not independently audited in this sprint |
| [Dilated-sums.md](Dilated-sums.md) | U — not independently audited in this sprint |
| [Dilated-triples.md](Dilated-triples.md) | U — not independently audited in this sprint |
| [Distinct-lifts.md](Distinct-lifts.md) | U — not independently audited in this sprint |
| [Drop-factor-counts.md](Drop-factor-counts.md) | U — not independently audited in this sprint |
| [Drop-sum-decoder.md](Drop-sum-decoder.md) | U — not independently audited in this sprint |
| [Dual-sum-bounds.md](Dual-sum-bounds.md) | U — not independently audited in this sprint |
| [Dual-sum.md](Dual-sum.md) | U — not independently audited in this sprint |
| [Edit-factor-packing.md](Edit-factor-packing.md) | U — not independently audited in this sprint |
| [Effective-compressed-recurrence.md](Effective-compressed-recurrence.md) | U — not independently audited in this sprint |
| [Effective-prefix-gaps.md](Effective-prefix-gaps.md) | U — not independently audited in this sprint |
| [Endpoint-defect.md](Endpoint-defect.md) | U — not independently audited in this sprint |
| [Endpoint-suffix-extension.md](Endpoint-suffix-extension.md) | U — not independently audited in this sprint |
| [Entropy-bridge.md](Entropy-bridge.md) | U — not independently audited in this sprint |
| [Entropy-height-and-arithmetic-clocks.md](Entropy-height-and-arithmetic-clocks.md) | U — not independently audited in this sprint |
| [Escape-time.md](Escape-time.md) | U — not independently audited in this sprint |
| [Exact-phase-transfer.md](Exact-phase-transfer.md) | U — not independently audited in this sprint |
| [Finite-band.md](Finite-band.md) | U — not independently audited in this sprint |
| [Finite-certification-and-group-counterfamily.md](Finite-certification-and-group-counterfamily.md) | U — not independently audited in this sprint |
| [Finite-companion-height.md](Finite-companion-height.md) | U — not independently audited in this sprint |
| [Finite-prime-avoidance.md](Finite-prime-avoidance.md) | U — not independently audited in this sprint |
| [First-drop-counts.md](First-drop-counts.md) | U — not independently audited in this sprint |
| [Fixed-depth-counterfamily.md](Fixed-depth-counterfamily.md) | U — not independently audited in this sprint |
| [Floor-conditioned-budget.md](Floor-conditioned-budget.md) | U — not independently audited in this sprint |
| [Gap-decoder.md](Gap-decoder.md) | U — not independently audited in this sprint |
| [Gap-lattice.md](Gap-lattice.md) | U — not independently audited in this sprint |
| [Geometric-crossing-codes.md](Geometric-crossing-codes.md) | U — not independently audited in this sprint |
| [Global-peak-novelty.md](Global-peak-novelty.md) | Finite spacing/overlap algebra reviewed; external fixed-window S-unit clock premise not formalized. |
| [Grammar-height.md](Grammar-height.md) | U — not independently audited in this sprint |
| [Growing-peak-overlap.md](Growing-peak-overlap.md) | Finite carry/valuation and cut-count argument reviewed; asymptotic relies on Global-peak-novelty. |
| [Height-and-return-images.md](Height-and-return-images.md) | U — not independently audited in this sprint |
| [Heterogeneous-motif-position-bounds.md](Heterogeneous-motif-position-bounds.md) | U — not independently audited in this sprint |
| [Interlacing.md](Interlacing.md) | U — not independently audited in this sprint |
| [Intermediate-prime-budget.md](Intermediate-prime-budget.md) | U — not independently audited in this sprint |
| [Inverse-layers.md](Inverse-layers.md) | U — not independently audited in this sprint |
| [Inverse-rules.md](Inverse-rules.md) | U — not independently audited in this sprint |
| [Joint-shift-anchors.md](Joint-shift-anchors.md) | U — not independently audited in this sprint |
| [Joint-sparse-clock.md](Joint-sparse-clock.md) | U — not independently audited in this sprint |
| [Logarithmic-projective-gap.md](Logarithmic-projective-gap.md) | U — not independently audited in this sprint |
| [Mechanical-extremum-stability.md](Mechanical-extremum-stability.md) | U — not independently audited in this sprint |
| [Mechanical-factor-budgets.md](Mechanical-factor-budgets.md) | U — not independently audited in this sprint |
| [Merged-endpoint-budget.md](Merged-endpoint-budget.md) | U — not independently audited in this sprint |
| [Mixed-blocks.md](Mixed-blocks.md) | U — not independently audited in this sprint |
| [Mixed-center-budget.md](Mixed-center-budget.md) | U — not independently audited in this sprint |
| [Mixed-height-frequencies.md](Mixed-height-frequencies.md) | U — not independently audited in this sprint |
| [Multi-conflict.md](Multi-conflict.md) | U — not independently audited in this sprint |
| [Multirun-matching-sieve.md](Multirun-matching-sieve.md) | U — not independently audited in this sprint |
| [Narrow-shell-balance.md](Narrow-shell-balance.md) | U — not independently audited in this sprint |
| [Near-mechanical-denominators.md](Near-mechanical-denominators.md) | U — not independently audited in this sprint |
| [Near-prime.md](Near-prime.md) | U — not independently audited in this sprint |
| [Nine-signs.md](Nine-signs.md) | U — not independently audited in this sprint |
| [Noncontiguous-carry-partitions.md](Noncontiguous-carry-partitions.md) | U — not independently audited in this sprint |
| [Odd-density.md](Odd-density.md) | U — not independently audited in this sprint |
| [One-branch.md](One-branch.md) | U — not independently audited in this sprint |
| [Open-mechanical-packing.md](Open-mechanical-packing.md) | U — not independently audited in this sprint |
| [Open-prefix.md](Open-prefix.md) | U — not independently audited in this sprint |
| [Open-stretches.md](Open-stretches.md) | U — not independently audited in this sprint |
| [Open-window-charge.md](Open-window-charge.md) | U — not independently audited in this sprint |
| [Orbit-fingerprint.md](Orbit-fingerprint.md) | U — not independently audited in this sprint |
| [Ordered-sums.md](Ordered-sums.md) | U — not independently audited in this sprint |
| [Ordinary-time-prime-spacing.md](Ordinary-time-prime-spacing.md) | First-pass elementary arithmetic reviewed; five Lean declarations passed build and axiom audit; density proof not formalized. |
| [Overlapping-mismatches.md](Overlapping-mismatches.md) | U — not independently audited in this sprint |
| [Pade-height-cap.md](Pade-height-cap.md) | U — not independently audited in this sprint |
| [Pair-entropy-gap.md](Pair-entropy-gap.md) | U — not independently audited in this sprint |
| [Paired-windows.md](Paired-windows.md) | U — not independently audited in this sprint |
| [Parity-mismatch-certificates.md](Parity-mismatch-certificates.md) | U — not independently audited in this sprint |
| [Peak-clock-amortization.md](Peak-clock-amortization.md) | U — not independently audited in this sprint |
| [Peak-core-clocks.md](Peak-core-clocks.md) | U — not independently audited in this sprint |
| [Peak-rough-separation.md](Peak-rough-separation.md) | External Evertse theorem dependency identified; no full formalization or new source-level audit. |
| [Period-locking-and-Weyl-twists.md](Period-locking-and-Weyl-twists.md) | U — not independently audited in this sprint |
| [Period-thinning.md](Period-thinning.md) | U — not independently audited in this sprint |
| [Phase-reciprocal-budget.md](Phase-reciprocal-budget.md) | U — not independently audited in this sprint |
| [Pooled-anchor-packing.md](Pooled-anchor-packing.md) | U — not independently audited in this sprint |
| [Pooled-lifts.md](Pooled-lifts.md) | U — not independently audited in this sprint |
| [Precision-budget.md](Precision-budget.md) | U — not independently audited in this sprint |
| [Prime-cuts.md](Prime-cuts.md) | U — not independently audited in this sprint |
| [Prime-fragments.md](Prime-fragments.md) | U — not independently audited in this sprint |
| [Primitive-sums.md](Primitive-sums.md) | U — not independently audited in this sprint |
| [Projective-window-rigidity.md](Projective-window-rigidity.md) | U — not independently audited in this sprint |
| [Rank-gap-resets.md](Rank-gap-resets.md) | U — not independently audited in this sprint |
| [Ranked-valleys.md](Ranked-valleys.md) | U — not independently audited in this sprint |
| [Reciprocal-prime-mass.md](Reciprocal-prime-mass.md) | U — not independently audited in this sprint |
| [Reduced-shift-anchors.md](Reduced-shift-anchors.md) | U — not independently audited in this sprint |
| [Renyi-bound.md](Renyi-bound.md) | U — not independently audited in this sprint |
| [Repeat-compressed-projective-windows.md](Repeat-compressed-projective-windows.md) | U — not independently audited in this sprint |
| [Repeated-expansion-blocks.md](Repeated-expansion-blocks.md) | U — not independently audited in this sprint |
| [Residue-operators-and-visits.md](Residue-operators-and-visits.md) | U — not independently audited in this sprint |
| [Resonant-flow.md](Resonant-flow.md) | U — not independently audited in this sprint |
| [Reverse-addresses.md](Reverse-addresses.md) | U — not independently audited in this sprint |
| [Reverse-anchor.md](Reverse-anchor.md) | U — not independently audited in this sprint |
| [Rotation-gap.md](Rotation-gap.md) | U — not independently audited in this sprint |
| [Run-signature-integrality.md](Run-signature-integrality.md) | U — not independently audited in this sprint |
| [STATUS.md](STATUS.md) | Progress log, not a theorem. |
| [SU3-weight-lattice.md](SU3-weight-lattice.md) | U — not independently audited in this sprint |
| [Saturated-prime-escape.md](Saturated-prime-escape.md) | U — not independently audited in this sprint |
| [Seven-adic-rule.md](Seven-adic-rule.md) | U — not independently audited in this sprint |
| [Shared-lifts.md](Shared-lifts.md) | U — not independently audited in this sprint |
| [Shared-targets.md](Shared-targets.md) | U — not independently audited in this sprint |
| [Sharp-trace-exponent.md](Sharp-trace-exponent.md) | U — not independently audited in this sprint |
| [Shell-excursion-packing.md](Shell-excursion-packing.md) | U — not independently audited in this sprint |
| [Shell-residue-law.md](Shell-residue-law.md) | U — not independently audited in this sprint |
| [Shift-counts-and-periods.md](Shift-counts-and-periods.md) | U — not independently audited in this sprint |
| [Shift-floor.md](Shift-floor.md) | U — not independently audited in this sprint |
| [Short-clock-order.md](Short-clock-order.md) | U — not independently audited in this sprint |
| [Signed-pade.md](Signed-pade.md) | U — not independently audited in this sprint |
| [Sparse-expansion-defects.md](Sparse-expansion-defects.md) | U — not independently audited in this sprint |
| [Sparse-gap-CRT.md](Sparse-gap-CRT.md) | U — not independently audited in this sprint |
| [Sparse-pair-clock.md](Sparse-pair-clock.md) | U — not independently audited in this sprint |
| [Sparse-sampled-traces.md](Sparse-sampled-traces.md) | U — not independently audited in this sprint |
| [Tensor-normal-form.md](Tensor-normal-form.md) | U — not independently audited in this sprint |
| [Ternary-carry-trees.md](Ternary-carry-trees.md) | U — not independently audited in this sprint |
| [Ternary-height-operator.md](Ternary-height-operator.md) | U — not independently audited in this sprint |
| [Three-sum-barrier.md](Three-sum-barrier.md) | U — not independently audited in this sprint |
| [Three-windows.md](Three-windows.md) | U — not independently audited in this sprint |
| [Totient-companion-bound.md](Totient-companion-bound.md) | U — not independently audited in this sprint |
| [Totient-order-budget.md](Totient-order-budget.md) | Finite order layers, dyadic tail count, and affine clock proof reviewed; no new Lean declarations for these. |
| [Trace-injectivity.md](Trace-injectivity.md) | U — not independently audited in this sprint |
| [Trace-period-height.md](Trace-period-height.md) | U — not independently audited in this sprint |
| [Trace-period-lattice.md](Trace-period-lattice.md) | U — not independently audited in this sprint |
| [Transition-tensor.md](Transition-tensor.md) | U — not independently audited in this sprint |
| [Transition-witnesses.md](Transition-witnesses.md) | U — not independently audited in this sprint |
| [Two-sided-shell-packing.md](Two-sided-shell-packing.md) | U — not independently audited in this sprint |
| [Two-sum-barrier.md](Two-sum-barrier.md) | U — not independently audited in this sprint |
| [Uniform-phase-transfer.md](Uniform-phase-transfer.md) | U — not independently audited in this sprint |
| [Valley-price.md](Valley-price.md) | U — not independently audited in this sprint |
| [Valley-residue-cost.md](Valley-residue-cost.md) | U — not independently audited in this sprint |
| [Valley-windows.md](Valley-windows.md) | U — not independently audited in this sprint |
| [Variable-shift-packing.md](Variable-shift-packing.md) | U — not independently audited in this sprint |
| [Weighted-pair-entropy.md](Weighted-pair-entropy.md) | U — not independently audited in this sprint |
| [Weighted-shell-excursions.md](Weighted-shell-excursions.md) | U — not independently audited in this sprint |
| [Window-prime-cancellation.md](Window-prime-cancellation.md) | U — not independently audited in this sprint |
| [interior_records.md](interior_records.md) | U — not independently audited in this sprint |
| [rec_entropy.md](rec_entropy.md) | U — not independently audited in this sprint |
| [return_complexity.md](return_complexity.md) | U — not independently audited in this sprint |

## Manuscript coverage index

The manuscript blob was fetched (size 396869 characters). No full
manuscript claim audit or recompilation performed in this pass. The
following section inventory is a tracking aid, not a verification statement.

- Introduction
- The lattice map and its affine certificates
- The colored-carry triangle theorem
- Sector polarity and the obstruction to off-axis merging
- Exact examples and finite enumeration
- Finite two-color lifts and their limits
- Period locking and critical fiber dimension
- Complementary trajectories and limits of symbolic symmetry
- Counting low valleys and controlling long contraction windows
- Averaging residues and excluding individual visits
- Common sets of possible targets at bounded height
- A power saving from paired parity windows
- Three correlated parity windows
- Parity mismatches without a height floor
- Rigidity of paired projective windows
- Overlapping comparisons on one trajectory
- Arithmetic height and reusable parity grammars
- Prime observations of individual branches
- Prime cancellation in scalar windows
- Parity complexity of a narrow height shell
- A height restriction past the parity coding length
- Edit-robust factor budgets and joint congruences
- Shell crossings and the joint distribution of phase and residues
- Arithmetic tensor geometry of orbit observations
- A sharp exponent for complete traces
- Transition tensors and closed modular walks
- Conclusions and open problems
