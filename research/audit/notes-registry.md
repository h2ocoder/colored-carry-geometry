# Registry of research notes

Generated mechanically on 18 December 2026 from the working tree (script logic: file size, first
heading, first commit date, textual citations). It lists every Markdown note in `research/` except the
four log files (`STATUS.md`, `FORMALIZATION.md`, `Backlog.md`, `INVENTORY.md`) and the files in
`research/audit/`. It is a map for auditing, **not** an audit: no column here says that a note's
claims are correct. Audit results, where they exist, are in the files named in the last column.

Totals: 385 notes, 80,134 lines. 53 notes (5,429 lines) are cited by name in the manuscript `paper/colored_carry_geometry.tex`; 332 notes (74,705 lines) are not.

Column meanings. *Manuscript lines*: lines of the `.tex` file that name the note. *Lean*: modules whose
source mentions the note's name. *Experiments*: scripts under `experiments/` named in the note.
*T/P/O/C*: counts of words in the note matching theorem-like terms / proof terms / open-or-conjecture
terms / computation terms (a crude indicator of what kind of note it is). *Audit*: where an independent
reading is recorded.

## 1. Notes cited by the manuscript

| Note | Lines | Added | Manuscript lines | Lean | Experiments | T/P/O/C | Audit |
|---|---|---|---|---|---|---|---|
| [`Shared-lifts`](../Shared-lifts.md) | 63 | 2026-12-16 | 471 | — | 1 | 0/5/0/3 | not yet audited |
| [`Open-prefix`](../Open-prefix.md) | 96 | 2026-12-16 | 528, 546 | — | 2 | 3/7/0/3 | not yet audited |
| [`Endpoint-defect`](../Endpoint-defect.md) | 96 | 2026-12-16 | 561 | — | 3 | 1/3/0/8 | not yet audited |
| [`Precision-budget`](../Precision-budget.md) | 88 | 2026-12-16 | 583 | — | 2 | 0/1/1/3 | not yet audited |
| [`Companion-successor-bound`](../Companion-successor-bound.md) | 101 | 2026-12-15 | 913 | — | 1 | 7/7/0/7 | not yet audited |
| [`Companion-coset-collision`](../Companion-coset-collision.md) | 113 | 2026-12-15 | 921 | — | 1 | 4/2/2/6 | not yet audited |
| [`Companion-chain-capacity`](../Companion-chain-capacity.md) | 153 | 2026-12-15 | 925 | — | 1 | 4/3/1/6 | not yet audited |
| [`Companion-multistep-capacity`](../Companion-multistep-capacity.md) | 138 | 2026-12-15 | 931 | — | 1 | 6/4/0/7 | not yet audited |
| [`Companion-exit-tree-packing`](../Companion-exit-tree-packing.md) | 62 | 2026-12-15 | 940 | — | 1 | 2/5/0/7 | not yet audited |
| [`Finite-companion-height`](../Finite-companion-height.md) | 128 | 2026-12-15 | 974 | — | 2 | 0/5/0/3 | not yet audited |
| [`Finite-certification-and-group-counterfamily`](../Finite-certification-and-group-counterfamily.md) | 75 | 2026-12-15 | 979 | — | 1 | 3/5/0/6 | not yet audited |
| [`Run-signature-integrality`](../Run-signature-integrality.md) | 104 | 2026-12-15 | 987 | — | 1 | 0/2/1/6 | not yet audited |
| [`Multirun-matching-sieve`](../Multirun-matching-sieve.md) | 78 | 2026-12-15 | 997 | — | 1 | 1/3/2/5 | not yet audited |
| [`Fixed-depth-counterfamily`](../Fixed-depth-counterfamily.md) | 77 | 2026-12-15 | 1004 | — | 1 | 3/5/1/4 | not yet audited |
| [`Coherent-single-even-clusters`](../Coherent-single-even-clusters.md) | 76 | 2026-12-15 | 1018 | — | 1 | 5/3/0/3 | not yet audited |
| [`Coherent-valley-propagation`](../Coherent-valley-propagation.md) | 113 | 2026-12-15 | 1038 | — | 1 | 6/3/0/9 | not yet audited |
| [`Bidirectional-dimer-bound`](../Bidirectional-dimer-bound.md) | 76 | 2026-12-15 | 1057 | — | 1 | 8/4/0/2 | not yet audited |
| [`Sparse-expansion-defects`](../Sparse-expansion-defects.md) | 104 | 2026-12-15 | 1192 | — | 1 | 1/5/0/4 | not yet audited |
| [`Repeated-expansion-blocks`](../Repeated-expansion-blocks.md) | 99 | 2026-12-15 | 1214 | — | 1 | 1/3/0/2 | not yet audited |
| [`Reduced-shift-anchors`](../Reduced-shift-anchors.md) | 102 | 2026-12-15 | 1275 | — | 3 | 3/4/0/3 | not yet audited |
| [`Joint-shift-anchors`](../Joint-shift-anchors.md) | 78 | 2026-12-15 | 1289 | — | 1 | 17/4/0/1 | not yet audited |
| [`Pooled-anchor-packing`](../Pooled-anchor-packing.md) | 71 | 2026-12-15 | 1306 | — | 2 | 9/5/1/6 | not yet audited |
| [`Variable-shift-packing`](../Variable-shift-packing.md) | 69 | 2026-12-15 | 1323 | — | 1 | 3/3/0/2 | not yet audited |
| [`Residue-operators-and-visits`](../Residue-operators-and-visits.md) | 104 | 2026-12-15 | 1373 | — | 6 | 3/7/1/2 | not yet audited |
| [`Height-and-return-images`](../Height-and-return-images.md) | 186 | 2026-12-15 | 1443 | — | 6 | 6/5/1/2 | not yet audited |
| [`Ternary-height-operator`](../Ternary-height-operator.md) | 128 | 2026-12-15 | 1499 | — | 3 | 4/6/0/4 | not yet audited |
| [`Paired-windows`](../Paired-windows.md) | 218 | 2026-12-15 | 1631 | — | 7 | 10/11/1/4 | not yet audited |
| [`Three-windows`](../Three-windows.md) | 178 | 2026-12-15 | 1801 | — | 8 | 11/6/0/10 | not yet audited |
| [`Agreement-budget`](../Agreement-budget.md) | 106 | 2026-12-15 | 1945 | — | 4 | 11/5/0/3 | not yet audited |
| [`Consecutive-pair-determinant`](../Consecutive-pair-determinant.md) | 77 | 2026-12-15 | 2065 | — | 2 | 0/1/1/0 | not yet audited |
| [`Logarithmic-projective-gap`](../Logarithmic-projective-gap.md) | 82 | 2026-12-15 | 2115 | — | 2 | 3/4/1/8 | not yet audited |
| [`Repeat-compressed-projective-windows`](../Repeat-compressed-projective-windows.md) | 115 | 2026-12-15 | 2208 | — | 2 | 7/3/0/4 | not yet audited |
| [`Ternary-carry-trees`](../Ternary-carry-trees.md) | 63 | 2026-12-15 | 2293 | — | 2 | 9/6/1/4 | not yet audited |
| [`Effective-prefix-gaps`](../Effective-prefix-gaps.md) | 104 | 2026-12-15 | 2405 | — | 2 | 7/4/0/8 | not yet audited |
| [`Effective-compressed-recurrence`](../Effective-compressed-recurrence.md) | 96 | 2026-12-15 | 2511 | — | 2 | 4/7/1/4 | not yet audited |
| [`Arithmetic-copy-budgets`](../Arithmetic-copy-budgets.md) | 90 | 2026-12-15 | 2859 | — | 2 | 0/1/0/1 | not yet audited |
| [`Narrow-shell-balance`](../Narrow-shell-balance.md) | 69 | 2026-12-15 | 3383 | — | 2 | 5/2/0/4 | not yet audited |
| [`Shell-excursion-packing`](../Shell-excursion-packing.md) | 73 | 2026-12-15 | 3473 | — | 2 | 2/7/0/5 | not yet audited |
| [`Two-sided-shell-packing`](../Two-sided-shell-packing.md) | 100 | 2026-12-15 | 3591 | — | 2 | 5/6/0/3 | not yet audited |
| [`Phase-reciprocal-budget`](../Phase-reciprocal-budget.md) | 135 | 2026-12-15 | 3706 | — | 4 | 3/12/0/4 | not yet audited |
| [`Near-mechanical-denominators`](../Near-mechanical-denominators.md) | 87 | 2026-12-15 | 3800 | — | 2 | 3/3/0/3 | not yet audited |
| [`Open-mechanical-packing`](../Open-mechanical-packing.md) | 41 | 2026-12-15 | 3900 | — | 2 | 6/5/0/0 | not yet audited |
| [`Mechanical-factor-budgets`](../Mechanical-factor-budgets.md) | 106 | 2026-12-15 | 4020 | — | 2 | 6/3/0/0 | not yet audited |
| [`Edit-factor-packing`](../Edit-factor-packing.md) | 91 | 2026-12-15 | 4327 | — | 2 | 3/8/0/4 | not yet audited |
| [`Arithmetic-tensor-observations`](../Arithmetic-tensor-observations.md) | 67 | 2026-12-15 | 4533 | — | 1 | 9/4/0/0 | not yet audited |
| [`Weighted-shell-excursions`](../Weighted-shell-excursions.md) | 206 | 2026-12-15 | 4538 | — | 1 | 4/3/0/0 | not yet audited |
| [`Tensor-normal-form`](../Tensor-normal-form.md) | 144 | 2026-12-15 | 4563 | — | 1 | 5/4/0/1 | not yet audited |
| [`Coarse-CRT`](../Coarse-CRT.md) | 109 | 2026-12-15 | 4564 | — | 1 | 6/5/0/0 | not yet audited |
| [`Sharp-trace-exponent`](../Sharp-trace-exponent.md) | 115 | 2026-12-15 | 4670 | — | 1 | 9/4/1/1 | not yet audited |
| [`Sparse-sampled-traces`](../Sparse-sampled-traces.md) | 135 | 2026-12-15 | 4671 | — | 1 | 3/1/0/0 | not yet audited |
| [`Transition-witnesses`](../Transition-witnesses.md) | 79 | 2026-12-15 | 4745 | — | 1 | 0/4/0/0 | not yet audited |
| [`Transition-tensor`](../Transition-tensor.md) | 94 | 2026-12-15 | 4747 | — | 2 | 0/2/0/0 | not yet audited |
| [`Resonant-flow`](../Resonant-flow.md) | 71 | 2026-12-15 | 4834 | — | 1 | 4/4/0/0 | not yet audited |

## 2. Notes not cited by the manuscript, by family

| Family (name prefix) | Notes | Lines |
|---|---|---|
| Drop | 84 | 23,794 |
| Cycle | 52 | 12,586 |
| Index | 7 | 6,408 |
| Prime | 12 | 2,180 |
| Rank | 7 | 2,167 |
| Successor | 10 | 1,865 |
| Decode | 6 | 1,622 |
| Gaps | 5 | 1,582 |
| Product | 4 | 1,249 |
| Mixed | 5 | 844 |
| Peak | 3 | 750 |
| Matula | 3 | 669 |
| Inverse | 4 | 640 |
| Overnight | 1 | 570 |
| Sparse | 3 | 569 |
| Denominator | 3 | 525 |
| Multiplicative | 1 | 514 |
| Sign | 1 | 494 |
| Power | 2 | 448 |
| Forced | 1 | 427 |
| Three | 2 | 422 |
| Critical | 2 | 387 |
| Research | 2 | 373 |
| Valley | 3 | 373 |
| Block | 2 | 367 |
| Avoiding | 1 | 359 |
| Companion | 5 | 335 |
| Dilated | 2 | 319 |
| Return | 1 | 314 |
| Trace | 3 | 309 |
| Global | 2 | 299 |
| Paired | 1 | 296 |
| Shift | 2 | 284 |
| Intermediate | 1 | 277 |
| Base | 1 | 274 |
| Totient | 2 | 265 |
| Exceptional | 1 | 261 |
| Triple | 1 | 257 |
| Pure | 1 | 242 |
| Complementary | 1 | 241 |
| Saturated | 1 | 227 |
| Ordinary | 1 | 221 |
| Coherent | 1 | 216 |
| Record | 1 | 210 |
| Nine | 1 | 207 |
| Short | 1 | 207 |
| Noncontiguous | 1 | 194 |
| Gap | 2 | 190 |
| Small | 1 | 187 |
| Dual | 2 | 185 |
| Carry | 1 | 184 |
| Growing | 1 | 183 |
| Period | 2 | 183 |
| Ordered | 1 | 176 |
| rec | 1 | 173 |
| Affine | 1 | 165 |
| Clock | 2 | 164 |
| Finite | 2 | 161 |
| Odd | 1 | 160 |
| Entropy | 2 | 156 |
| Subproduct | 1 | 155 |
| Verification | 1 | 155 |
| Exact | 1 | 149 |
| Binary | 1 | 145 |
| Common | 1 | 143 |
| Collatz | 1 | 142 |
| return | 1 | 140 |
| Signed | 1 | 129 |
| Two | 2 | 127 |
| Near | 1 | 123 |
| Shell | 1 | 123 |
| Multi | 1 | 119 |
| Pade | 1 | 114 |
| Reverse | 2 | 112 |
| Ranked | 1 | 107 |
| Reciprocal | 1 | 105 |
| Open | 2 | 102 |
| Shared | 1 | 102 |
| Pooled | 1 | 96 |
| SU3 | 1 | 96 |
| Endpoint | 1 | 94 |
| Overlapping | 1 | 93 |
| Minimum | 1 | 91 |
| Heterogeneous | 1 | 90 |
| Geometric | 1 | 88 |
| Mechanical | 1 | 87 |
| Band | 1 | 86 |
| Joint | 1 | 83 |
| Cyclic | 1 | 82 |
| Primitive | 1 | 81 |
| Window | 1 | 80 |
| Pair | 1 | 79 |
| Rotation | 1 | 79 |
| interior | 1 | 76 |
| Escape | 1 | 73 |
| First | 1 | 73 |
| One | 1 | 73 |
| Projective | 1 | 72 |
| Weighted | 1 | 70 |
| Asymptotic | 1 | 68 |
| Grammar | 1 | 68 |
| Interlacing.md | 1 | 67 |
| Floor | 1 | 65 |
| Distinct | 1 | 62 |
| Seven | 1 | 61 |
| Uniform | 1 | 60 |
| Renyi | 1 | 58 |
| Adaptive | 1 | 51 |
| Context | 1 | 51 |
| Merged | 1 | 48 |
| Orbit | 1 | 41 |
| Parity | 1 | 37 |
| Branch | 1 | 28 |

| Note | Lines | Added | Lean | Experiments | T/P/O/C | Audit |
|---|---|---|---|---|---|---|
| [`Drop-branch-budget`](../Drop-branch-budget.md) | 164 | 2026-12-16 | — | 1 | 0/2/0/1 | not yet audited |
| [`Drop-branch-weight`](../Drop-branch-weight.md) | 229 | 2026-12-16 | — | 1 | 1/2/0/0 | not yet audited |
| [`Drop-branching-excursions`](../Drop-branching-excursions.md) | 335 | 2026-12-16 | — | 1 | 2/3/0/0 | not yet audited |
| [`Drop-close-completions`](../Drop-close-completions.md) | 175 | 2026-12-16 | — | 0 | 3/3/0/0 | not yet audited |
| [`Drop-common-landing`](../Drop-common-landing.md) | 400 | 2026-12-15 | — | 2 | 10/7/0/0 | not yet audited |
| [`Drop-control-periods`](../Drop-control-periods.md) | 314 | 2026-12-16 | — | 1 | 5/8/0/0 | not yet audited |
| [`Drop-convergent-branch`](../Drop-convergent-branch.md) | 365 | 2026-12-16 | — | 1 | 4/5/0/0 | not yet audited |
| [`Drop-cycle-dichotomy`](../Drop-cycle-dichotomy.md) | 473 | 2026-12-15 | — | 3 | 6/4/0/1 | not yet audited |
| [`Drop-determinant-obstruction`](../Drop-determinant-obstruction.md) | 350 | 2026-12-16 | — | 1 | 3/7/0/2 | not yet audited |
| [`Drop-distance-law`](../Drop-distance-law.md) | 405 | 2026-12-15 | — | 1 | 4/12/0/0 | not yet audited |
| [`Drop-distance-recovery`](../Drop-distance-recovery.md) | 442 | 2026-12-15 | — | 0 | 2/4/0/0 | not yet audited |
| [`Drop-elementary-period`](../Drop-elementary-period.md) | 271 | 2026-12-16 | — | 1 | 4/5/1/0 | not yet audited |
| [`Drop-escape-packing`](../Drop-escape-packing.md) | 369 | 2026-12-16 | — | 1 | 1/3/0/0 | not yet audited |
| [`Drop-factor-bound`](../Drop-factor-bound.md) | 158 | 2026-12-16 | — | 2 | 1/1/0/1 | not yet audited |
| [`Drop-factor-counts`](../Drop-factor-counts.md) | 132 | 2026-12-16 | — | 1 | 4/3/1/1 | not yet audited |
| [`Drop-factor-ladder`](../Drop-factor-ladder.md) | 240 | 2026-12-16 | — | 1 | 3/2/0/2 | not yet audited |
| [`Drop-factor-mergers`](../Drop-factor-mergers.md) | 146 | 2026-12-16 | — | 1 | 2/3/0/0 | not yet audited |
| [`Drop-factor-pairs`](../Drop-factor-pairs.md) | 170 | 2026-12-16 | — | 1 | 0/1/0/4 | not yet audited |
| [`Drop-factor-prefix`](../Drop-factor-prefix.md) | 61 | 2026-12-16 | — | 1 | 1/1/0/0 | not yet audited |
| [`Drop-factor-swaps`](../Drop-factor-swaps.md) | 149 | 2026-12-16 | — | 1 | 4/2/0/0 | not yet audited |
| [`Drop-factor-triangle`](../Drop-factor-triangle.md) | 176 | 2026-12-16 | — | 1 | 2/1/0/2 | not yet audited |
| [`Drop-first-appearances`](../Drop-first-appearances.md) | 350 | 2026-12-16 | — | 1 | 6/4/1/2 | not yet audited |
| [`Drop-first-gap`](../Drop-first-gap.md) | 223 | 2026-12-16 | — | 1 | 3/1/0/1 | not yet audited |
| [`Drop-free-excursions`](../Drop-free-excursions.md) | 440 | 2026-12-16 | — | 1 | 6/10/0/0 | not yet audited |
| [`Drop-gap-distribution`](../Drop-gap-distribution.md) | 193 | 2026-12-15 | — | 0 | 1/3/0/0 | not yet audited |
| [`Drop-imperfect-repetitions`](../Drop-imperfect-repetitions.md) | 317 | 2026-12-16 | — | 1 | 1/7/0/0 | not yet audited |
| [`Drop-incompatibility`](../Drop-incompatibility.md) | 449 | 2026-12-16 | — | 1 | 2/13/0/2 | not yet audited |
| [`Drop-index-returns`](../Drop-index-returns.md) | 189 | 2026-12-16 | — | 1 | 2/4/0/1 | not yet audited |
| [`Drop-index-square`](../Drop-index-square.md) | 163 | 2026-12-16 | — | 1 | 2/3/0/0 | not yet audited |
| [`Drop-internal-sampling`](../Drop-internal-sampling.md) | 498 | 2026-12-15 | — | 0 | 2/6/0/0 | not yet audited |
| [`Drop-joint-rank`](../Drop-joint-rank.md) | 175 | 2026-12-16 | — | 1 | 6/1/0/0 | not yet audited |
| [`Drop-landing-cap`](../Drop-landing-cap.md) | 264 | 2026-12-16 | — | 1 | 0/0/0/0 | not yet audited |
| [`Drop-landing-law`](../Drop-landing-law.md) | 368 | 2026-12-16 | — | 1 | 0/5/0/1 | not yet audited |
| [`Drop-landing-tree`](../Drop-landing-tree.md) | 363 | 2026-12-16 | — | 1 | 3/9/0/3 | not yet audited |
| [`Drop-length-decoder`](../Drop-length-decoder.md) | 193 | 2026-12-15 | — | 1 | 4/9/0/1 | not yet audited |
| [`Drop-local-survival`](../Drop-local-survival.md) | 186 | 2026-12-16 | — | 2 | 2/3/0/0 | not yet audited |
| [`Drop-middle-interval`](../Drop-middle-interval.md) | 198 | 2026-12-16 | — | 1 | 0/3/0/1 | not yet audited |
| [`Drop-nested-compatibility`](../Drop-nested-compatibility.md) | 518 | 2026-12-16 | — | 2 | 8/10/0/1 | not yet audited |
| [`Drop-offset-support`](../Drop-offset-support.md) | 189 | 2026-12-16 | — | 1 | 0/1/0/0 | not yet audited |
| [`Drop-overlap-avoidance`](../Drop-overlap-avoidance.md) | 393 | 2026-12-16 | — | 1 | 6/6/0/0 | not yet audited |
| [`Drop-paired-excursions`](../Drop-paired-excursions.md) | 387 | 2026-12-16 | — | 1 | 2/5/0/0 | not yet audited |
| [`Drop-phase-dimension`](../Drop-phase-dimension.md) | 285 | 2026-12-15 | — | 0 | 3/4/0/0 | not yet audited |
| [`Drop-phase-lock`](../Drop-phase-lock.md) | 331 | 2026-12-16 | — | 1 | 2/6/0/0 | not yet audited |
| [`Drop-phase-lookahead`](../Drop-phase-lookahead.md) | 197 | 2026-12-16 | — | 1 | 0/6/0/0 | not yet audited |
| [`Drop-phase-moduli`](../Drop-phase-moduli.md) | 264 | 2026-12-16 | — | 1 | 2/10/0/0 | not yet audited |
| [`Drop-phase-recovery`](../Drop-phase-recovery.md) | 561 | 2026-12-15 | — | 1 | 4/11/0/0 | not yet audited |
| [`Drop-polynomial-line`](../Drop-polynomial-line.md) | 327 | 2026-12-16 | — | 1 | 3/6/0/0 | not yet audited |
| [`Drop-polynomial-primes`](../Drop-polynomial-primes.md) | 160 | 2026-12-16 | — | 1 | 7/7/0/0 | not yet audited |
| [`Drop-power-lifts`](../Drop-power-lifts.md) | 129 | 2026-12-16 | — | 0 | 2/6/0/0 | not yet audited |
| [`Drop-prime-ambiguity`](../Drop-prime-ambiguity.md) | 364 | 2026-12-15 | — | 0 | 5/6/0/0 | not yet audited |
| [`Drop-prime-boxes`](../Drop-prime-boxes.md) | 163 | 2026-12-16 | — | 0 | 9/3/0/0 | not yet audited |
| [`Drop-prime-candidates`](../Drop-prime-candidates.md) | 237 | 2026-12-16 | — | 1 | 4/7/0/0 | not yet audited |
| [`Drop-prime-common-landing`](../Drop-prime-common-landing.md) | 279 | 2026-12-16 | — | 1 | 5/3/0/0 | not yet audited |
| [`Drop-prime-completions`](../Drop-prime-completions.md) | 225 | 2026-12-16 | — | 0 | 2/5/0/0 | not yet audited |
| [`Drop-prime-indices`](../Drop-prime-indices.md) | 360 | 2026-12-15 | — | 1 | 5/3/0/3 | not yet audited |
| [`Drop-prime-phase`](../Drop-prime-phase.md) | 269 | 2026-12-16 | — | 1 | 4/4/0/0 | not yet audited |
| [`Drop-prime-returns`](../Drop-prime-returns.md) | 230 | 2026-12-16 | — | 1 | 1/4/0/1 | not yet audited |
| [`Drop-prime-switches`](../Drop-prime-switches.md) | 227 | 2026-12-16 | — | 2 | 1/4/0/0 | not yet audited |
| [`Drop-prime-tree`](../Drop-prime-tree.md) | 240 | 2026-12-16 | — | 1 | 2/5/0/0 | not yet audited |
| [`Drop-pruned-lifts`](../Drop-pruned-lifts.md) | 144 | 2026-12-16 | — | 2 | 0/1/0/2 | not yet audited |
| [`Drop-rank-sieve`](../Drop-rank-sieve.md) | 124 | 2026-12-16 | — | 1 | 1/2/1/1 | not yet audited |
| [`Drop-rational-cycles`](../Drop-rational-cycles.md) | 329 | 2026-12-16 | — | 1 | 1/6/0/1 | not yet audited |
| [`Drop-reset-canonical`](../Drop-reset-canonical.md) | 179 | 2026-12-16 | — | 0 | 2/6/0/0 | not yet audited |
| [`Drop-reset-height`](../Drop-reset-height.md) | 353 | 2026-12-16 | — | 1 | 3/4/1/0 | not yet audited |
| [`Drop-reset-root`](../Drop-reset-root.md) | 362 | 2026-12-16 | — | 1 | 2/4/0/0 | not yet audited |
| [`Drop-reset-transfer`](../Drop-reset-transfer.md) | 205 | 2026-12-16 | — | 1 | 3/3/0/1 | not yet audited |
| [`Drop-return-cost`](../Drop-return-cost.md) | 423 | 2026-12-16 | — | 1 | 0/6/0/1 | not yet audited |
| [`Drop-shared-gaps`](../Drop-shared-gaps.md) | 476 | 2026-12-15 | — | 3 | 4/9/0/1 | not yet audited |
| [`Drop-single-rigidity`](../Drop-single-rigidity.md) | 431 | 2026-12-16 | — | 1 | 2/6/0/0 | not yet audited |
| [`Drop-spine-crt`](../Drop-spine-crt.md) | 205 | 2026-12-16 | — | 1 | 2/0/0/3 | not yet audited |
| [`Drop-spine-primes`](../Drop-spine-primes.md) | 430 | 2026-12-16 | — | 1 | 3/12/0/0 | not yet audited |
| [`Drop-spine-spacing`](../Drop-spine-spacing.md) | 428 | 2026-12-16 | — | 2 | 5/8/0/1 | not yet audited |
| [`Drop-stride-chains`](../Drop-stride-chains.md) | 287 | 2026-12-16 | — | 1 | 5/1/0/0 | not yet audited |
| [`Drop-suffix-decoder`](../Drop-suffix-decoder.md) | 602 | 2026-12-15 | — | 2 | 2/9/0/0 | not yet audited |
| [`Drop-sum-decoder`](../Drop-sum-decoder.md) | 89 | 2026-12-16 | — | 1 | 1/3/0/1 | not yet audited |
| [`Drop-switch-lifts`](../Drop-switch-lifts.md) | 193 | 2026-12-16 | — | 1 | 0/2/0/0 | not yet audited |
| [`Drop-ternary-phases`](../Drop-ternary-phases.md) | 502 | 2026-12-15 | — | 1 | 6/13/0/1 | not yet audited |
| [`Drop-uncapped-lifts`](../Drop-uncapped-lifts.md) | 118 | 2026-12-16 | — | 1 | 0/0/1/0 | not yet audited |
| [`Drop-wedge-estimate`](../Drop-wedge-estimate.md) | 441 | 2026-12-15 | — | 0 | 0/5/0/0 | not yet audited |
| [`Drop-weighted-prime`](../Drop-weighted-prime.md) | 289 | 2026-12-16 | — | 1 | 1/5/0/1 | not yet audited |
| [`Drop-weighted-rank`](../Drop-weighted-rank.md) | 117 | 2026-12-16 | — | 1 | 1/1/0/0 | not yet audited |
| [`Drop-weighted-windows`](../Drop-weighted-windows.md) | 161 | 2026-12-16 | — | 1 | 1/1/0/0 | not yet audited |
| [`Drop-word-insertion`](../Drop-word-insertion.md) | 241 | 2026-12-15 | — | 1 | 5/4/0/0 | not yet audited |
| [`Drop-zero-lifts`](../Drop-zero-lifts.md) | 237 | 2026-12-16 | — | 0 | 1/1/0/0 | not yet audited |
| [`Cycle-actual-primes`](../Cycle-actual-primes.md) | 181 | 2026-12-15 | — | 1 | 1/2/0/0 | not yet audited |
| [`Cycle-arc-extension`](../Cycle-arc-extension.md) | 318 | 2026-12-15 | — | 1 | 2/1/0/3 | not yet audited |
| [`Cycle-block-rigidity`](../Cycle-block-rigidity.md) | 227 | 2026-12-15 | — | 1 | 1/2/0/1 | not yet audited |
| [`Cycle-bridge-results`](../Cycle-bridge-results.md) | 178 | 2026-12-15 | — | 8 | 5/1/0/1 | not yet audited |
| [`Cycle-closure-results`](../Cycle-closure-results.md) | 123 | 2026-12-15 | — | 9 | 1/3/0/3 | not yet audited |
| [`Cycle-depth-eight`](../Cycle-depth-eight.md) | 186 | 2026-12-15 | — | 2 | 4/1/0/0 | not yet audited |
| [`Cycle-depth-growth`](../Cycle-depth-growth.md) | 464 | 2026-12-15 | — | 3 | 3/9/0/2 | not yet audited |
| [`Cycle-depth-nine`](../Cycle-depth-nine.md) | 158 | 2026-12-15 | — | 1 | 4/4/0/0 | not yet audited |
| [`Cycle-depth-ten`](../Cycle-depth-ten.md) | 105 | 2026-12-15 | — | 1 | 3/2/0/0 | not yet audited |
| [`Cycle-drop-bridge`](../Cycle-drop-bridge.md) | 297 | 2026-12-15 | — | 4 | 4/6/0/0 | not yet audited |
| [`Cycle-energy-average`](../Cycle-energy-average.md) | 150 | 2026-12-15 | — | 1 | 2/1/1/0 | not yet audited |
| [`Cycle-excursion-cost`](../Cycle-excursion-cost.md) | 228 | 2026-12-15 | — | 2 | 2/0/0/0 | not yet audited |
| [`Cycle-expanded-difference`](../Cycle-expanded-difference.md) | 239 | 2026-12-15 | — | 2 | 1/1/0/1 | not yet audited |
| [`Cycle-finite-primes`](../Cycle-finite-primes.md) | 157 | 2026-12-15 | — | 1 | 4/1/0/1 | not yet audited |
| [`Cycle-forced-cuts`](../Cycle-forced-cuts.md) | 143 | 2026-12-15 | — | 1 | 1/0/0/0 | not yet audited |
| [`Cycle-four-band`](../Cycle-four-band.md) | 465 | 2026-12-15 | — | 1 | 2/5/0/5 | not yet audited |
| [`Cycle-fourth-moment`](../Cycle-fourth-moment.md) | 378 | 2026-12-15 | — | 1 | 8/5/0/1 | not yet audited |
| [`Cycle-general-pairs`](../Cycle-general-pairs.md) | 160 | 2026-12-15 | — | 2 | 2/9/0/5 | not yet audited |
| [`Cycle-generalization`](../Cycle-generalization.md) | 135 | 2026-12-15 | — | 9 | 3/4/0/1 | not yet audited |
| [`Cycle-height-exclusion`](../Cycle-height-exclusion.md) | 270 | 2026-12-15 | — | 4 | 3/9/0/0 | not yet audited |
| [`Cycle-height-improve`](../Cycle-height-improve.md) | 226 | 2026-12-15 | — | 1 | 1/0/0/2 | not yet audited |
| [`Cycle-height-packing`](../Cycle-height-packing.md) | 271 | 2026-12-15 | — | 1 | 2/3/1/1 | not yet audited |
| [`Cycle-local-rank`](../Cycle-local-rank.md) | 481 | 2026-12-15 | — | 2 | 7/7/0/1 | not yet audited |
| [`Cycle-minimum-extension`](../Cycle-minimum-extension.md) | 239 | 2026-12-15 | — | 2 | 1/0/0/0 | not yet audited |
| [`Cycle-minimum-return`](../Cycle-minimum-return.md) | 260 | 2026-12-15 | — | 1 | 1/0/0/0 | not yet audited |
| [`Cycle-odd-range`](../Cycle-odd-range.md) | 397 | 2026-12-15 | — | 0 | 3/6/0/0 | not yet audited |
| [`Cycle-order-extension`](../Cycle-order-extension.md) | 323 | 2026-12-15 | — | 1 | 1/2/0/1 | not yet audited |
| [`Cycle-period-divisors`](../Cycle-period-divisors.md) | 285 | 2026-12-15 | — | 1 | 1/3/0/0 | not yet audited |
| [`Cycle-phase-pair`](../Cycle-phase-pair.md) | 222 | 2026-12-15 | — | 2 | 1/1/0/2 | not yet audited |
| [`Cycle-phase-refine`](../Cycle-phase-refine.md) | 294 | 2026-12-15 | — | 2 | 1/8/0/0 | not yet audited |
| [`Cycle-prime-closure`](../Cycle-prime-closure.md) | 295 | 2026-12-15 | — | 1 | 1/6/0/0 | not yet audited |
| [`Cycle-prime-growth`](../Cycle-prime-growth.md) | 399 | 2026-12-15 | — | 1 | 1/4/0/0 | not yet audited |
| [`Cycle-prime-multiscale`](../Cycle-prime-multiscale.md) | 212 | 2026-12-15 | — | 0 | 2/5/0/0 | not yet audited |
| [`Cycle-product-band`](../Cycle-product-band.md) | 258 | 2026-12-15 | — | 1 | 2/1/0/0 | not yet audited |
| [`Cycle-product-transfer`](../Cycle-product-transfer.md) | 161 | 2026-12-15 | — | 1 | 2/1/0/0 | not yet audited |
| [`Cycle-rank-obstruction`](../Cycle-rank-obstruction.md) | 157 | 2026-12-15 | — | 1 | 1/2/0/1 | not yet audited |
| [`Cycle-rare-band`](../Cycle-rare-band.md) | 83 | 2026-12-15 | — | 2 | 1/0/0/0 | not yet audited |
| [`Cycle-rational-control`](../Cycle-rational-control.md) | 176 | 2026-12-15 | — | 1 | 1/2/0/0 | not yet audited |
| [`Cycle-residue-arc`](../Cycle-residue-arc.md) | 170 | 2026-12-15 | — | 3 | 1/1/0/0 | not yet audited |
| [`Cycle-return-divisors`](../Cycle-return-divisors.md) | 206 | 2026-12-15 | — | 1 | 0/3/0/0 | not yet audited |
| [`Cycle-reverse-norm`](../Cycle-reverse-norm.md) | 109 | 2026-12-15 | — | 0 | 0/4/0/0 | not yet audited |
| [`Cycle-self-overlap`](../Cycle-self-overlap.md) | 188 | 2026-12-15 | — | 1 | 0/0/0/0 | not yet audited |
| [`Cycle-single-residue`](../Cycle-single-residue.md) | 353 | 2026-12-15 | — | 0 | 4/4/0/2 | not yet audited |
| [`Cycle-single-return`](../Cycle-single-return.md) | 116 | 2026-12-15 | — | 10 | 2/2/0/1 | not yet audited |
| [`Cycle-spread`](../Cycle-spread.md) | 144 | 2026-12-16 | — | 1 | 1/4/0/2 | not yet audited |
| [`Cycle-target-position`](../Cycle-target-position.md) | 280 | 2026-12-15 | — | 1 | 1/4/0/0 | not yet audited |
| [`Cycle-ternary-extension`](../Cycle-ternary-extension.md) | 273 | 2026-12-15 | — | 1 | 2/9/0/0 | not yet audited |
| [`Cycle-unrestricted-primes`](../Cycle-unrestricted-primes.md) | 240 | 2026-12-15 | — | 0 | 0/3/0/0 | not yet audited |
| [`Cycle-variable-blocks`](../Cycle-variable-blocks.md) | 132 | 2026-12-15 | — | 1 | 1/2/0/2 | not yet audited |
| [`Cycle-visit-count`](../Cycle-visit-count.md) | 301 | 2026-12-15 | — | 1 | 1/7/1/1 | not yet audited |
| [`Cycle-width-structure`](../Cycle-width-structure.md) | 405 | 2026-12-15 | — | 1 | 1/7/0/1 | not yet audited |
| [`Cycle-window-products`](../Cycle-window-products.md) | 368 | 2026-12-15 | — | 0 | 3/6/1/0 | not yet audited |
| [`Index-derivative-census`](../Index-derivative-census.md) | 989 | 2026-12-17 | — | 3 | 37/38/11/11 | not yet audited |
| [`Index-derivative-family`](../Index-derivative-family.md) | 1586 | 2026-12-17 | — | 3 | 69/42/55/21 | not yet audited |
| [`Index-derivative-orbits`](../Index-derivative-orbits.md) | 933 | 2026-12-17 | — | 3 | 17/31/18/4 | not yet audited |
| [`Index-derivative-tower`](../Index-derivative-tower.md) | 706 | 2026-12-17 | — | 3 | 12/24/15/2 | not yet audited |
| [`Index-ladders`](../Index-ladders.md) | 622 | 2026-12-17 | — | 3 | 10/7/5/1 | not yet audited |
| [`Index-shift-conjugates`](../Index-shift-conjugates.md) | 959 | 2026-12-17 | — | 3 | 15/48/10/8 | not yet audited |
| [`Index-translation-null`](../Index-translation-null.md) | 613 | 2026-12-17 | — | 3 | 7/9/11/1 | not yet audited |
| [`Prime-chain-transfers`](../Prime-chain-transfers.md) | 207 | 2026-12-15 | — | 2 | 0/2/0/0 | not yet audited |
| [`Prime-classes`](../Prime-classes.md) | 305 | 2026-12-15 | — | 6 | 0/11/0/2 | not yet audited |
| [`Prime-cuts`](../Prime-cuts.md) | 83 | 2026-12-15 | — | 11 | 8/2/2/2 | not yet audited |
| [`Prime-fragments`](../Prime-fragments.md) | 39 | 2026-12-16 | — | 1 | 3/2/0/0 | not yet audited |
| [`Prime-index-carries`](../Prime-index-carries.md) | 98 | 2026-12-15 | — | 2 | 0/1/0/0 | not yet audited |
| [`Prime-index-meetings`](../Prime-index-meetings.md) | 205 | 2026-12-15 | — | 2 | 10/5/0/0 | not yet audited |
| [`Prime-parent-modes`](../Prime-parent-modes.md) | 138 | 2026-12-15 | — | 2 | 4/1/0/2 | not yet audited |
| [`Prime-power-bits`](../Prime-power-bits.md) | 245 | 2026-12-15 | — | 2 | 0/6/0/0 | not yet audited |
| [`Prime-tree-edges`](../Prime-tree-edges.md) | 177 | 2026-12-16 | — | 1 | 2/2/0/1 | not yet audited |
| [`Prime-tree-fibers`](../Prime-tree-fibers.md) | 196 | 2026-12-16 | — | 1 | 3/1/0/1 | not yet audited |
| [`Prime-tree-geometry`](../Prime-tree-geometry.md) | 220 | 2026-12-16 | — | 2 | 4/2/0/0 | not yet audited |
| [`Prime-witness-count`](../Prime-witness-count.md) | 267 | 2026-12-15 | — | 2 | 2/3/0/0 | not yet audited |
| [`Rank-cyclotomic-converse`](../Rank-cyclotomic-converse.md) | 383 | 2026-12-16 | — | 1 | 2/8/0/0 | not yet audited |
| [`Rank-cyclotomic-mask`](../Rank-cyclotomic-mask.md) | 283 | 2026-12-16 | — | 1 | 0/4/0/0 | not yet audited |
| [`Rank-gap-resets`](../Rank-gap-resets.md) | 285 | 2026-12-16 | — | 4 | 3/5/0/1 | not yet audited |
| [`Rank-loss-exteriors`](../Rank-loss-exteriors.md) | 272 | 2026-12-16 | — | 1 | 0/6/0/0 | not yet audited |
| [`Rank-loss-spacing`](../Rank-loss-spacing.md) | 342 | 2026-12-16 | — | 2 | 3/7/0/1 | not yet audited |
| [`Rank-packet`](../Rank-packet.md) | 256 | 2026-12-16 | — | 1 | 2/1/0/0 | not yet audited |
| [`Rank-rational-balanced`](../Rank-rational-balanced.md) | 346 | 2026-12-16 | — | 1 | 2/5/0/0 | not yet audited |
| [`Successor-balanced`](../Successor-balanced.md) | 172 | 2026-12-16 | — | 1 | 0/1/0/0 | not yet audited |
| [`Successor-cancellation`](../Successor-cancellation.md) | 213 | 2026-12-16 | — | 1 | 2/5/1/0 | not yet audited |
| [`Successor-edits`](../Successor-edits.md) | 182 | 2026-12-16 | — | 1 | 1/2/0/0 | not yet audited |
| [`Successor-equality`](../Successor-equality.md) | 145 | 2026-12-16 | — | 0 | 1/3/1/0 | not yet audited |
| [`Successor-lattice`](../Successor-lattice.md) | 223 | 2026-12-16 | — | 1 | 1/4/0/1 | not yet audited |
| [`Successor-phase`](../Successor-phase.md) | 159 | 2026-12-16 | — | 1 | 1/2/2/0 | not yet audited |
| [`Successor-rank-loss`](../Successor-rank-loss.md) | 194 | 2026-12-16 | — | 1 | 2/4/0/0 | not yet audited |
| [`Successor-ranks`](../Successor-ranks.md) | 178 | 2026-12-16 | — | 1 | 3/3/0/0 | not yet audited |
| [`Successor-steps`](../Successor-steps.md) | 215 | 2026-12-16 | — | 3 | 0/2/0/3 | not yet audited |
| [`Successor-width`](../Successor-width.md) | 184 | 2026-12-16 | — | 1 | 3/5/0/0 | not yet audited |
| [`Decode-collisions`](../Decode-collisions.md) | 208 | 2026-12-16 | — | 1 | 2/0/0/0 | not yet audited |
| [`Decode-density`](../Decode-density.md) | 197 | 2026-12-16 | — | 1 | 0/5/0/0 | not yet audited |
| [`Decode-entropy`](../Decode-entropy.md) | 379 | 2026-12-16 | — | 1 | 0/3/0/0 | not yet audited |
| [`Decode-excursions`](../Decode-excursions.md) | 186 | 2026-12-16 | — | 1 | 2/5/0/1 | not yet audited |
| [`Decode-neighbors`](../Decode-neighbors.md) | 238 | 2026-12-16 | — | 1 | 1/2/0/1 | not yet audited |
| [`Decode-ternary`](../Decode-ternary.md) | 414 | 2026-12-16 | — | 1 | 1/4/0/1 | not yet audited |
| [`Gaps-combinatorial`](../Gaps-combinatorial.md) | 323 | 2026-12-16 | — | 1 | 2/3/0/0 | not yet audited |
| [`Gaps-dense`](../Gaps-dense.md) | 278 | 2026-12-16 | — | 1 | 2/2/0/0 | not yet audited |
| [`Gaps-many`](../Gaps-many.md) | 284 | 2026-12-16 | — | 1 | 5/5/0/0 | not yet audited |
| [`Gaps-obstruction`](../Gaps-obstruction.md) | 476 | 2026-12-16 | — | 1 | 4/3/1/0 | not yet audited |
| [`Gaps-signed`](../Gaps-signed.md) | 221 | 2026-12-16 | — | 1 | 4/2/0/0 | not yet audited |
| [`Product-differences`](../Product-differences.md) | 231 | 2026-12-15 | — | 0 | 0/5/0/0 | not yet audited |
| [`Product-exceptions`](../Product-exceptions.md) | 271 | 2026-12-15 | — | 4 | 1/5/0/0 | not yet audited |
| [`Product-interval-bound`](../Product-interval-bound.md) | 378 | 2026-12-15 | — | 0 | 3/5/0/0 | not yet audited |
| [`Product-mixing`](../Product-mixing.md) | 369 | 2026-12-15 | — | 1 | 1/5/0/0 | not yet audited |
| [`Mixed-341`](../Mixed-341.md) | 336 | 2026-12-15 | — | 2 | 2/3/0/1 | not yet audited |
| [`Mixed-blocks`](../Mixed-blocks.md) | 125 | 2026-12-15 | — | 1 | 3/5/0/0 | not yet audited |
| [`Mixed-center-budget`](../Mixed-center-budget.md) | 191 | 2026-12-16 | — | 1 | 7/2/0/1 | not yet audited |
| [`Mixed-cycle-sieve`](../Mixed-cycle-sieve.md) | 110 | 2026-12-15 | — | 2 | 0/1/0/0 | not yet audited |
| [`Mixed-height-frequencies`](../Mixed-height-frequencies.md) | 82 | 2026-12-15 | — | 7 | 1/5/0/5 | not yet audited |
| [`Peak-clock-amortization`](../Peak-clock-amortization.md) | 247 | 2026-12-16 | — | 2 | 4/7/0/0 | not yet audited |
| [`Peak-core-clocks`](../Peak-core-clocks.md) | 239 | 2026-12-16 | — | 1 | 4/4/0/4 | not yet audited |
| [`Peak-rough-separation`](../Peak-rough-separation.md) | 264 | 2026-12-16 | — | 2 | 6/2/0/3 | not yet audited |
| [`Matula-envelope`](../Matula-envelope.md) | 253 | 2026-12-15 | — | 2 | 1/5/0/1 | not yet audited |
| [`Matula-prime-starts`](../Matula-prime-starts.md) | 218 | 2026-12-15 | — | 1 | 8/4/0/0 | not yet audited |
| [`Matula-spectrum`](../Matula-spectrum.md) | 198 | 2026-12-15 | — | 2 | 5/3/1/2 | not yet audited |
| [`Inverse-ballot-compatibility`](../Inverse-ballot-compatibility.md) | 179 | 2026-12-15 | — | 2 | 0/6/0/1 | not yet audited |
| [`Inverse-layers`](../Inverse-layers.md) | 139 | 2026-12-15 | — | 1 | 0/1/0/1 | not yet audited |
| [`Inverse-residue-depth`](../Inverse-residue-depth.md) | 200 | 2026-12-15 | — | 2 | 5/3/0/2 | not yet audited |
| [`Inverse-rules`](../Inverse-rules.md) | 122 | 2026-12-16 | — | 3 | 0/4/1/2 | not yet audited |
| [`Overnight-2026-12-16`](../Overnight-2026-12-16.md) | 570 | 2026-12-16 | — | 21 | 9/15/5/2 | not yet audited |
| [`Sparse-gap-CRT`](../Sparse-gap-CRT.md) | 73 | 2026-12-15 | — | 2 | 0/6/0/4 | not yet audited |
| [`Sparse-pair-clock`](../Sparse-pair-clock.md) | 310 | 2026-12-16 | — | 2 | 6/2/1/2 | not yet audited |
| [`Sparse-products`](../Sparse-products.md) | 186 | 2026-12-15 | — | 3 | 2/0/1/2 | not yet audited |
| [`Denominator-83`](../Denominator-83.md) | 168 | 2026-12-16 | — | 1 | 7/9/0/5 | not yet audited |
| [`Denominator-phase`](../Denominator-phase.md) | 136 | 2026-12-16 | — | 1 | 2/2/0/0 | not yet audited |
| [`Denominator-switch`](../Denominator-switch.md) | 221 | 2026-12-16 | — | 2 | 1/3/0/0 | not yet audited |
| [`Multiplicative-rank`](../Multiplicative-rank.md) | 514 | 2026-12-15 | — | 2 | 5/10/0/0 | not yet audited |
| [`Sign-mirror`](../Sign-mirror.md) | 494 | 2026-12-17 | — | 3 | 12/20/1/6 | not yet audited |
| [`Power-descent-fourier`](../Power-descent-fourier.md) | 267 | 2026-12-15 | — | 0 | 0/4/0/0 | not yet audited |
| [`Power-orbit-frequencies`](../Power-orbit-frequencies.md) | 181 | 2026-12-15 | — | 0 | 3/5/0/0 | not yet audited |
| [`Forced-prime-visits`](../Forced-prime-visits.md) | 427 | 2026-12-15 | — | 4 | 3/6/1/3 | not yet audited |
| [`Three-product-control`](../Three-product-control.md) | 322 | 2026-12-15 | — | 2 | 2/5/0/1 | not yet audited |
| [`Three-sum-barrier`](../Three-sum-barrier.md) | 100 | 2026-12-16 | — | 2 | 0/3/0/1 | not yet audited |
| [`Critical-growth-distortion`](../Critical-growth-distortion.md) | 101 | 2026-12-15 | — | 2 | 4/4/0/2 | not yet audited |
| [`Critical-zero-returns`](../Critical-zero-returns.md) | 286 | 2026-12-16 | — | 1 | 3/5/1/5 | not yet audited |
| [`Research-inventory-2026-12-16`](../Research-inventory-2026-12-16.md) | 248 | 2026-12-16 | — | 2 | 8/6/3/2 | not yet audited |
| [`Research-questions-2026-12-16`](../Research-questions-2026-12-16.md) | 125 | 2026-12-16 | — | 4 | 6/6/2/7 | not yet audited |
| [`Valley-price`](../Valley-price.md) | 96 | 2026-12-15 | — | 1 | 1/4/0/1 | not yet audited |
| [`Valley-residue-cost`](../Valley-residue-cost.md) | 163 | 2026-12-16 | — | 1 | 1/4/0/1 | not yet audited |
| [`Valley-windows`](../Valley-windows.md) | 114 | 2026-12-15 | — | 2 | 7/5/0/3 | not yet audited |
| [`Block-clock`](../Block-clock.md) | 237 | 2026-12-15 | — | 1 | 5/10/0/0 | not yet audited |
| [`Block-dilations`](../Block-dilations.md) | 130 | 2026-12-16 | — | 1 | 0/4/0/0 | not yet audited |
| [`Avoiding-341`](../Avoiding-341.md) | 359 | 2026-12-15 | — | 2 | 0/3/0/1 | not yet audited |
| [`Companion-denominator-clock`](../Companion-denominator-clock.md) | 50 | 2026-12-15 | — | 1 | 2/4/2/2 | not yet audited |
| [`Companion-denominator-sieve`](../Companion-denominator-sieve.md) | 71 | 2026-12-15 | — | 1 | 3/2/4/10 | not yet audited |
| [`Companion-period-bound`](../Companion-period-bound.md) | 75 | 2026-12-15 | — | 3 | 8/10/2/7 | not yet audited |
| [`Companion-real-window`](../Companion-real-window.md) | 43 | 2026-12-15 | — | 1 | 0/0/1/1 | not yet audited |
| [`Companion-subgroup-bound`](../Companion-subgroup-bound.md) | 96 | 2026-12-15 | — | 1 | 6/5/1/5 | not yet audited |
| [`Dilated-sums`](../Dilated-sums.md) | 194 | 2026-12-16 | — | 2 | 1/2/0/0 | not yet audited |
| [`Dilated-triples`](../Dilated-triples.md) | 125 | 2026-12-16 | — | 2 | 1/2/0/0 | not yet audited |
| [`Return-lifting`](../Return-lifting.md) | 314 | 2026-12-15 | — | 4 | 2/4/0/1 | not yet audited |
| [`Trace-injectivity`](../Trace-injectivity.md) | 121 | 2026-12-15 | — | 1 | 1/1/1/5 | not yet audited |
| [`Trace-period-height`](../Trace-period-height.md) | 89 | 2026-12-15 | — | 2 | 1/3/0/1 | not yet audited |
| [`Trace-period-lattice`](../Trace-period-lattice.md) | 99 | 2026-12-15 | — | 1 | 4/2/0/3 | not yet audited |
| [`Global-peak-novelty`](../Global-peak-novelty.md) | 51 | 2026-12-16 | — | 1 | 2/3/0/0 | not yet audited |
| [`Global-return-cost`](../Global-return-cost.md) | 248 | 2026-12-15 | — | 2 | 3/5/0/1 | not yet audited |
| [`Paired-powers`](../Paired-powers.md) | 296 | 2026-12-15 | — | 2 | 0/1/1/2 | not yet audited |
| [`Shift-counts-and-periods`](../Shift-counts-and-periods.md) | 178 | 2026-12-15 | — | 5 | 1/7/0/4 | not yet audited |
| [`Shift-floor`](../Shift-floor.md) | 106 | 2026-12-16 | — | 1 | 0/0/0/0 | not yet audited |
| [`Intermediate-prime-budget`](../Intermediate-prime-budget.md) | 277 | 2026-12-16 | — | 1 | 14/7/1/0 | not yet audited |
| [`Base-interval-bound`](../Base-interval-bound.md) | 274 | 2026-12-15 | — | 0 | 0/9/0/0 | not yet audited |
| [`Totient-companion-bound`](../Totient-companion-bound.md) | 67 | 2026-12-15 | — | 1 | 1/4/1/3 | not yet audited |
| [`Totient-order-budget`](../Totient-order-budget.md) | 198 | 2026-12-16 | — | 1 | 2/3/0/1 | not yet audited |
| [`Exceptional-power-descent`](../Exceptional-power-descent.md) | 261 | 2026-12-15 | — | 5 | 1/4/1/3 | not yet audited |
| [`Triple-game`](../Triple-game.md) | 257 | 2026-12-15 | — | 2 | 2/1/0/1 | not yet audited |
| [`Pure-power-transfers`](../Pure-power-transfers.md) | 242 | 2026-12-15 | — | 2 | 4/4/0/1 | not yet audited |
| [`Complementary-cut-prime-sieve`](../Complementary-cut-prime-sieve.md) | 241 | 2026-12-16 | — | 1 | 1/5/0/2 | not yet audited |
| [`Saturated-prime-escape`](../Saturated-prime-escape.md) | 227 | 2026-12-16 | — | 1 | 3/2/0/1 | not yet audited |
| [`Ordinary-time-prime-spacing`](../Ordinary-time-prime-spacing.md) | 221 | 2026-12-16 | `EvenCharge` | 1 | 4/2/1/1 | not yet audited |
| [`Coherent-odd-blocks`](../Coherent-odd-blocks.md) | 216 | 2026-12-16 | — | 1 | 5/3/0/1 | not yet audited |
| [`Record-rank`](../Record-rank.md) | 210 | 2026-12-15 | — | 0 | 0/3/0/0 | not yet audited |
| [`Nine-signs`](../Nine-signs.md) | 207 | 2026-12-16 | — | 7 | 4/4/0/4 | not yet audited |
| [`Short-clock-order`](../Short-clock-order.md) | 207 | 2026-12-16 | — | 1 | 2/6/1/5 | not yet audited |
| [`Noncontiguous-carry-partitions`](../Noncontiguous-carry-partitions.md) | 194 | 2026-12-16 | — | 1 | 9/3/1/1 | not yet audited |
| [`Gap-decoder`](../Gap-decoder.md) | 126 | 2026-12-15 | — | 3 | 0/4/0/2 | not yet audited |
| [`Gap-lattice`](../Gap-lattice.md) | 64 | 2026-12-15 | — | 3 | 0/1/0/1 | not yet audited |
| [`Small-prime-dichotomy`](../Small-prime-dichotomy.md) | 187 | 2026-12-15 | — | 0 | 0/1/0/2 | not yet audited |
| [`Dual-sum-bounds`](../Dual-sum-bounds.md) | 77 | 2026-12-16 | — | 1 | 0/2/0/3 | not yet audited |
| [`Dual-sum`](../Dual-sum.md) | 108 | 2026-12-16 | — | 1 | 5/5/0/0 | not yet audited |
| [`Carry-partition-fourier`](../Carry-partition-fourier.md) | 184 | 2026-12-16 | — | 2 | 2/4/0/0 | not yet audited |
| [`Growing-peak-overlap`](../Growing-peak-overlap.md) | 183 | 2026-12-16 | `EvenCharge` | 1 | 5/2/0/0 | not yet audited |
| [`Period-locking-and-Weyl-twists`](../Period-locking-and-Weyl-twists.md) | 81 | 2026-12-15 | — | 1 | 12/5/2/6 | not yet audited |
| [`Period-thinning`](../Period-thinning.md) | 102 | 2026-12-16 | — | 2 | 0/5/0/3 | not yet audited |
| [`Ordered-sums`](../Ordered-sums.md) | 176 | 2026-12-16 | — | 4 | 3/9/0/1 | not yet audited |
| [`rec_entropy`](../rec_entropy.md) | 173 | 2026-12-15 | — | 1 | 0/8/1/0 | not yet audited |
| [`Affine-closing-clocks`](../Affine-closing-clocks.md) | 165 | 2026-12-16 | — | 1 | 0/3/0/2 | not yet audited |
| [`Clock-join`](../Clock-join.md) | 53 | 2026-12-15 | — | 2 | 0/0/0/0 | not yet audited |
| [`Clock-resultants`](../Clock-resultants.md) | 111 | 2026-12-16 | — | 1 | 1/3/0/0 | not yet audited |
| [`Finite-band`](../Finite-band.md) | 76 | 2026-12-16 | — | 2 | 0/4/0/2 | not yet audited |
| [`Finite-prime-avoidance`](../Finite-prime-avoidance.md) | 85 | 2026-12-16 | — | 1 | 0/1/0/1 | not yet audited |
| [`Odd-density`](../Odd-density.md) | 160 | 2026-12-16 | — | 1 | 0/6/0/3 | not yet audited |
| [`Entropy-bridge`](../Entropy-bridge.md) | 54 | 2026-12-16 | — | 1 | 0/1/0/3 | not yet audited |
| [`Entropy-height-and-arithmetic-clocks`](../Entropy-height-and-arithmetic-clocks.md) | 102 | 2026-12-15 | — | 1 | 9/8/1/2 | not yet audited |
| [`Subproduct-threshold`](../Subproduct-threshold.md) | 155 | 2026-12-15 | — | 1 | 2/1/0/1 | not yet audited |
| [`Verification-2026-12-16`](../Verification-2026-12-16.md) | 155 | 2026-12-16 | — | 74 | 2/5/0/3 | not yet audited |
| [`Exact-phase-transfer`](../Exact-phase-transfer.md) | 149 | 2026-12-16 | — | 1 | 0/4/0/0 | not yet audited |
| [`Binary-prime-balance`](../Binary-prime-balance.md) | 145 | 2026-12-15 | — | 2 | 0/3/0/2 | not yet audited |
| [`Common-residue-cost`](../Common-residue-cost.md) | 143 | 2026-12-16 | — | 1 | 1/2/0/0 | not yet audited |
| [`Collatz-questions`](../Collatz-questions.md) | 142 | 2026-12-16 | — | 1 | 6/7/1/3 | not yet audited |
| [`return_complexity`](../return_complexity.md) | 140 | 2026-12-15 | — | 1 | 0/5/0/0 | not yet audited |
| [`Signed-pade`](../Signed-pade.md) | 129 | 2026-12-16 | — | 1 | 2/4/0/0 | not yet audited |
| [`Two-clock-cycle-packing`](../Two-clock-cycle-packing.md) | 92 | 2026-12-15 | — | 2 | 1/5/0/5 | not yet audited |
| [`Two-sum-barrier`](../Two-sum-barrier.md) | 35 | 2026-12-16 | — | 1 | 0/1/0/0 | not yet audited |
| [`Near-prime`](../Near-prime.md) | 123 | 2026-12-15 | — | 1 | 1/6/0/1 | not yet audited |
| [`Shell-residue-law`](../Shell-residue-law.md) | 123 | 2026-12-15 | — | 1 | 3/5/0/1 | not yet audited |
| [`Multi-conflict`](../Multi-conflict.md) | 119 | 2026-12-15 | — | 1 | 2/3/0/1 | not yet audited |
| [`Pade-height-cap`](../Pade-height-cap.md) | 114 | 2026-12-16 | — | 1 | 3/1/0/0 | not yet audited |
| [`Reverse-addresses`](../Reverse-addresses.md) | 56 | 2026-12-15 | — | 2 | 1/1/0/0 | not yet audited |
| [`Reverse-anchor`](../Reverse-anchor.md) | 56 | 2026-12-15 | — | 1 | 2/1/0/0 | not yet audited |
| [`Ranked-valleys`](../Ranked-valleys.md) | 107 | 2026-12-15 | — | 2 | 13/4/0/6 | not yet audited |
| [`Reciprocal-prime-mass`](../Reciprocal-prime-mass.md) | 105 | 2026-12-16 | — | 2 | 1/2/0/1 | not yet audited |
| [`Open-stretches`](../Open-stretches.md) | 63 | 2026-12-16 | — | 0 | 1/7/0/1 | not yet audited |
| [`Open-window-charge`](../Open-window-charge.md) | 39 | 2026-12-16 | — | 1 | 1/3/0/0 | not yet audited |
| [`Shared-targets`](../Shared-targets.md) | 102 | 2026-12-16 | — | 1 | 0/4/1/2 | not yet audited |
| [`Pooled-lifts`](../Pooled-lifts.md) | 96 | 2026-12-15 | — | 1 | 0/3/0/1 | not yet audited |
| [`SU3-weight-lattice`](../SU3-weight-lattice.md) | 96 | 2026-12-15 | — | 2 | 4/10/0/5 | not yet audited |
| [`Endpoint-suffix-extension`](../Endpoint-suffix-extension.md) | 94 | 2026-12-16 | — | 1 | 2/2/0/2 | not yet audited |
| [`Overlapping-mismatches`](../Overlapping-mismatches.md) | 93 | 2026-12-15 | — | 6 | 7/2/0/3 | not yet audited |
| [`Minimum-anchored-inverse-compatibility`](../Minimum-anchored-inverse-compatibility.md) | 91 | 2026-12-15 | — | 1 | 4/2/0/4 | not yet audited |
| [`Heterogeneous-motif-position-bounds`](../Heterogeneous-motif-position-bounds.md) | 90 | 2026-12-15 | — | 1 | 1/9/1/3 | not yet audited |
| [`Geometric-crossing-codes`](../Geometric-crossing-codes.md) | 88 | 2026-12-15 | — | 1 | 4/1/0/0 | not yet audited |
| [`Mechanical-extremum-stability`](../Mechanical-extremum-stability.md) | 87 | 2026-12-15 | — | 2 | 2/2/0/2 | not yet audited |
| [`Band-capacity`](../Band-capacity.md) | 86 | 2026-12-15 | — | 1 | 0/2/0/0 | not yet audited |
| [`Joint-sparse-clock`](../Joint-sparse-clock.md) | 83 | 2026-12-16 | — | 2 | 2/3/0/5 | not yet audited |
| [`Cyclic-weights`](../Cyclic-weights.md) | 82 | 2026-12-16 | — | 2 | 0/8/0/1 | not yet audited |
| [`Primitive-sums`](../Primitive-sums.md) | 81 | 2026-12-16 | — | 1 | 0/3/0/0 | not yet audited |
| [`Window-prime-cancellation`](../Window-prime-cancellation.md) | 80 | 2026-12-15 | — | 10 | 2/4/0/3 | not yet audited |
| [`Pair-entropy-gap`](../Pair-entropy-gap.md) | 79 | 2026-12-16 | — | 1 | 1/5/1/1 | not yet audited |
| [`Rotation-gap`](../Rotation-gap.md) | 79 | 2026-12-15 | — | 1 | 1/2/0/1 | not yet audited |
| [`interior_records`](../interior_records.md) | 76 | 2026-12-15 | — | 1 | 3/3/0/1 | not yet audited |
| [`Escape-time`](../Escape-time.md) | 73 | 2026-12-16 | — | 1 | 0/3/0/1 | not yet audited |
| [`First-drop-counts`](../First-drop-counts.md) | 73 | 2026-12-16 | — | 1 | 3/7/2/1 | not yet audited |
| [`One-branch`](../One-branch.md) | 73 | 2026-12-15 | — | 1 | 3/1/0/0 | not yet audited |
| [`Projective-window-rigidity`](../Projective-window-rigidity.md) | 72 | 2026-12-15 | — | 2 | 0/0/0/0 | not yet audited |
| [`Weighted-pair-entropy`](../Weighted-pair-entropy.md) | 70 | 2026-12-16 | — | 1 | 3/7/0/2 | not yet audited |
| [`Asymptotic-phase-transfer`](../Asymptotic-phase-transfer.md) | 68 | 2026-12-16 | — | 1 | 2/2/0/1 | not yet audited |
| [`Grammar-height`](../Grammar-height.md) | 68 | 2026-12-15 | — | 2 | 8/7/0/2 | not yet audited |
| [`Interlacing`](../Interlacing.md) | 67 | 2026-12-15 | — | 1 | 3/3/0/2 | not yet audited |
| [`Floor-conditioned-budget`](../Floor-conditioned-budget.md) | 65 | 2026-12-16 | — | 1 | 2/2/0/3 | not yet audited |
| [`Distinct-lifts`](../Distinct-lifts.md) | 62 | 2026-12-15 | — | 1 | 2/1/0/1 | not yet audited |
| [`Seven-adic-rule`](../Seven-adic-rule.md) | 61 | 2026-12-16 | — | 1 | 2/4/0/0 | not yet audited |
| [`Uniform-phase-transfer`](../Uniform-phase-transfer.md) | 60 | 2026-12-16 | — | 1 | 0/2/0/0 | not yet audited |
| [`Renyi-bound`](../Renyi-bound.md) | 58 | 2026-12-16 | — | 1 | 0/3/0/0 | not yet audited |
| [`Adaptive-period`](../Adaptive-period.md) | 51 | 2026-12-16 | — | 1 | 0/1/0/2 | not yet audited |
| [`Context-order`](../Context-order.md) | 51 | 2026-12-15 | — | 2 | 3/0/0/2 | not yet audited |
| [`Merged-endpoint-budget`](../Merged-endpoint-budget.md) | 48 | 2026-12-16 | — | 1 | 1/1/0/1 | not yet audited |
| [`Orbit-fingerprint`](../Orbit-fingerprint.md) | 41 | 2026-12-15 | — | 1 | 0/2/0/0 | not yet audited |
| [`Parity-mismatch-certificates`](../Parity-mismatch-certificates.md) | 37 | 2026-12-15 | — | 1 | 3/8/0/6 | not yet audited |
| [`Branch-nullity`](../Branch-nullity.md) | 28 | 2026-12-15 | — | 1 | 0/2/0/0 | not yet audited |
