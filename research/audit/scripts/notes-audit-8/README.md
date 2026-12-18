# Scripts of the independent review of `One-circuit-case.md`

Written by the reviewer of [`../../notes-audit-8.md`](../../notes-audit-8.md).
Own implementations (words from combinations, carries by left-to-right composition of the run
maps, `F = 2^β c' − 3^a c` from the definition, own Euclid loop); nothing is imported from
`experiments/`. Plain Python 3, standard library, exact integers and `fractions.Fraction`;
floats only for `log10` in printed values and where an output key says `(floats)`.
Run from the repository root. Scripts that compare with the saved outputs read
`experiments/one_circuit_case_results.json` and `experiments/one_circuit_case_runs.txt`.

| Script | What it checks | Saved output | Time |
|---|---|---|---|
| `check1_criterion.py N` | §4 `criterion`: all ordered pairs, `S ≤ N`, every `v ≤ 3S + 5`; `F ∣ c²` tested directly whenever `|F| ≤ c²`; counts, least `|F|/gcd²` (overall, by level, where attained), largest gcd, least height | `check1_criterion_14.out`, `check1_criterion_18.out` | 0.4 s, 10 s |
| `check2_theorem1.py` | Theorem 1 where it is not vacuous: (A) rational form on real carries, `S ≤ 11`, `v ≤ 6` (circuit equations, equal coordinates, uniqueness); (B) definition of a configuration against `F ∣ c²` on synthetic odd `c, c'` (395 accidental and 2,378 forced configurations, no disagreement) | `check2_theorem1.out` | 2 s |
| `check3_quotients.py A` | partial quotients of `3^a/2^β` for all admissible pairs, `3 ≤ a ≤ A`: statement `Q`, largest quotient, block gaps; comparison with the remainder inequality of the previous note; for `a ≤ 40` the floor recursion, the identity `|q_n θ − p_n| = 1/(q_n ζ_{n+1} + q_{n−1})`, `q_{n−1} ≤ q_n`, last quotient `≥ 2` | `check3_quotients_600.out`, `check3_quotients_2000.out` | 1 s, 40 s |
| `check3_quotients.py LO HI` | lean mode for the saved runs `quotients LO HI` | `check3_quotients_2001_4000.out`, `check3_quotients_4001_6000.out` | 15 s, 45 s |
| `check4_paper_proofs.py` | Proposition 2 (both cases, congruences, failure outside configurations); the eight size-admissible data of the previous note and their `|F|`; Theorem 3 and Corollary 4 on synthetic data; consequences of Theorem 5 (`S ≤ 14`); Corollary 6 and two-label divisibility (`S ≤ 16`); `3^d − 2^d`; closed form and valuations (`S ≤ 18`) | `check4_paper_proofs.out` | 5 s |
| `check5_constants.py` | `0.1699`, `3.19` (integer comparisons, and directly for every `a ≤ 20001`); bits of the requirement at `a = 20001` and `a = 6000`; `0.58^n ↔ ε`; threshold for `ε = 0.169`; counts and totals of the saved runs | `check5_constants.out` | 2 s |
| `check6_twolabel_relaxed_weight.py twolabel N [M]` | two-label words, `S ≤ N`, four contraction lengths at the sign change; every `v ≤ 3S + 5` for `S ≤ M` (default 40) | `check6_twolabel_100.out`, `check6_twolabel_250.out` | 5 s, 3 min |
| `check6_twolabel_relaxed_weight.py relaxed N` | relaxed model, labels `≥ 1`, `v ≥ 0`, five numbers as fractions | `check6_relaxed_10.out`, `check6_relaxed_11.out` | 6 s, 32 s |
| `check6_twolabel_relaxed_weight.py weight N` | heuristic weight with exact rationals; `M` against the number of words; exact choice of `v` against the float formula | `check6_weight_200.out` | 1 s |
| `check7_extras.py [N]` | contraction length at which the per-level minimum of §4 is attained, and the minimum restricted to the two contraction lengths at the sign change of `F` (`S ≤ N`, default 18); instances of the hypotheses of `one_circuit_quality` among real carries (`S ≤ 12`, `v ≤ 12`); the remark "outer labels as valuations" | `check7_extras.out` | 13 s |

Every `agreement_with_saved_run` line in the outputs is `true` in all fields.

Also done, without a script of its own: the default mode of `experiments/one_circuit_case.py` and
its six larger commands (`criterion 18`, `relaxed 11`, `twolabel 250`, `quotients 2001 4000`,
`quotients 4001 6000`, `weight 200`) were re-run; the outputs are identical to
`experiments/one_circuit_case_results.json` and to the lines of
`experiments/one_circuit_case_runs.txt`.

These are checks by an independent reader. They are not kernel-checked and prove nothing by
themselves.
