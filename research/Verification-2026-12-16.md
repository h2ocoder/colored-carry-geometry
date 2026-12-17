# Verification record and guide to the notes

**16 December 2026** · [Research inventory](Research-inventory-2026-12-16.md) · [Nine questions](Research-questions-2026-12-16.md) · [Full output](../experiments/inventory_results_2026_12_16.txt)

## What passed

The GitHub comparison from [acef2744](https://github.com/h2ocoder/colored-carry-geometry/commit/acef27442f2b02407d6d8c8b34b921a09c899bab) through [55292a6f](https://github.com/h2ocoder/colored-carry-geometry/commit/55292a6f256b1c6d90fcadd9aaef405822a433dd) spans 19 commits on the inverse-orbit research line. The comparison lists 78 topic notes, the [overnight log](Overnight-2026-12-16.md), 67 Python programs, four C++ programs, an [explorer](../experiments/prime_shape_explorer.html) and a [figure](../media/prime-index-branches.svg). This is a focused inventory of that work with selected earlier foundations.

**All 67 Python programs and four C++ programs in that comparison ran successfully, as did 12 earlier supporting programs.** The full preset ran sequentially with Python 3.12.16, g++ 14.2.0 and GMP. It includes the large 15-million distance test, the 50-million-index census, the two-billion successor sieve and the full large-integer denominator calculation. The [runner](../experiments/verify_inventory.py) lists the programs explicitly. The new runner itself is outside these totals.

### Reproduce

Run from a full checkout containing this inventory. The first command needs only Python 3.10 or later with assertions on. The second also needs g++ with C++17 and the GMP development libraries. It compiles into a temporary directory. The unrestricted sieve alone stores about 400 MB of primes.

~~~bash
python3 experiments/verify_inventory.py
python3 -u experiments/verify_inventory.py --full > inventory-replay.txt
~~~

The quick test uses separate direct implementations of the shortened map, sieve, tree recurrence and polynomial arithmetic. It checks the 23/83 square, the bounded return witnesses, the length-19 slots, the 345 swaps, the three 55-operation offsets, the triple obstruction, the three successor polynomials and a rational cycle with 41 odd steps. The full run also compares stored JSON for the original colored-carry experiment, prime-index carries, meetings and parent covers. The Matula comparison checks the integer data and the prime-start histograms while omitting floating-point phase comparisons.

### What the verification means

* A witness proves existence when its equations and inequalities are checked. A finite search proves completeness only in the stated domain. Some global conclusions have a proved reduction to a finite domain, including the two $(59,36)$ returns and the 83 rational cycles.
* An asymptotic claim, a uniform estimate or an induction also needs the linked mathematical argument. Selected arguments were reread, especially the prime identities, the restrictions on the polynomial classification, and the signed phase estimates. A successful script run does not validate every line of every paper or every external analytic theorem.
* No new Lean replay, external peer review or novelty determination is claimed. Refer to the [earlier status](STATUS.md) for the separate formalization record. Prime-index statistics used exploratory choices and dependent controls. No statistical test here establishes a cause.
* Some tests are intended to find a failure. For instance the 79,335-step finite example in [Gaps-combinatorial](Gaps-combinatorial.md) fails binary spacing at $(0,21)$. The all-pair existence statement has its own asymptotic argument. The finite example does not certify that statement.

### Results to compare on a rerun

| Check | Reproduced output | Interpretation |
|---|---|---|
| First-drop families | 12,449 families through ordinary length 34 including the even family, with 30 at length 19 | Exact small table, no extrapolation |
| Index returns | 35 record returns, nine prime targets through 50 million | Finite census |
| Prime distances | 15,578 length-19 winners among 970,704 prime gaps through 15 million | The limiting interval has a separate proof |
| Proportional swaps | 21 base certificates for the induction, 17 eligible links matched through parent 113, all 16 odd classes obstruct the triple | The general endpoint sufficiency question is open |
| Three-term displacement | 349,999 parameters in the bounded part of the restricted proof. In the unrestricted sieve 3,889,244 factor pairs leave three symbolic hits | The unrestricted cutoff is on $n+1$ |
| Denominator 1909 | 2,545 scaled minima, 83 cycles, no integer one | Complete under the stated mean and denominator condition |
| Adjacent block swap | Reduced denominator changes from 2,596,328 to 47,203,839 bits | A constructed rational example, with 23 and 83 chosen as periods |
| Two-ended test | The example has 80 two-level possibilities and none survives | A specified pair of counts and class |
| Signed histories | 53,474 signed reconstructions. A separate check found 16,552 negative matches among 33,104 matched positions | Finite ingredient checks |
| Truncated decoder | 12 local sign ambiguities resolved on the perturbed 306-step word | Genuine rational shift, not an integer cycle |
| Collision count | 82 phase starts per row at length 40. Each maximum is below $3^{40}$ | Transfer to large cycles requires the stated bounds |

## Source map

The tables link every topic note in the comparison to the programs it references. A program can check an auxiliary example rather than the main theorem. Rows with no direct program link may build on earlier computations. For time order use the [overnight log](Overnight-2026-12-16.md).

### Prime returns, first appearances and phase

| Source note | Linked programs in the replay |
|---|---|
| [Where a first-drop family first appears](Drop-first-appearances.md) | [drop_first_appearances.py](../experiments/drop_first_appearances.py) |
| [The first place on the number line where a prime distance occurs](Drop-first-gap.md) | [drop_first_gap.py](../experiments/drop_first_gap.py) |
| [When a prime drops back to its own index](Drop-index-returns.md) | [drop_index_returns.cpp](../experiments/drop_index_returns.cpp) |
| [The five-step square at 23](Drop-index-square.md) | [drop_index_square.py](../experiments/drop_index_square.py) |
| [What can the position of a prime predict about the phase?](Drop-prime-boxes.md) | Written argument, no direct program link |
| [Both stride primes at the least positive CRT representative](Drop-prime-candidates.md) | [drop_prime_phase.py](../experiments/drop_prime_phase.py) |
| [Arbitrarily many prime starts with one first landing](Drop-prime-common-landing.md) | [drop_prime_common_landing.py](../experiments/drop_prime_common_landing.py) |
| [What prime indices predict about phase reversals](Drop-prime-phase.md) | [drop_prime_phase.py](../experiments/drop_prime_phase.py) |
| [The return times of 23 and 83, and the offset at each hit](Drop-prime-returns.md) | [drop_prime_returns.py](../experiments/drop_prime_returns.py) |
| [Arbitrarily many primes at one landing, with avoidance throughout](Drop-prime-tree.md) | [drop_prime_tree.py](../experiments/drop_prime_tree.py) |
| [Prime positions during repeated first drops](Drop-rank-sieve.md) | [drop_rank_sieve.py](../experiments/drop_rank_sieve.py) |
| [Prime chains in a first-drop stride](Drop-stride-chains.md) | [drop_stride_chains.py](../experiments/drop_stride_chains.py) |

### Swapping factors and growing trees

| Source note | Linked programs in the replay |
|---|---|
| [How soon can a prime factor change commute with a first drop?](Drop-factor-bound.md) | [drop_factor_pairs.py](../experiments/drop_factor_pairs.py) · [drop_factor_swaps.py](../experiments/drop_factor_swaps.py) |
| [The 23rd prime and a factor that survives each first drop](Drop-factor-ladder.md) | [drop_factor_ladder.py](../experiments/drop_factor_ladder.py) |
| [Replacing one prime factor by its prime-index successor](Drop-factor-mergers.md) | [drop_factor_mergers.py](../experiments/drop_factor_mergers.py) |
| [Replacing one prime factor through successive first drops](Drop-factor-pairs.md) | [drop_factor_pairs.py](../experiments/drop_factor_pairs.py) |
| [Universal synchronization before the first drop](Drop-factor-prefix.md) | [drop_factor_prefix.py](../experiments/drop_factor_prefix.py) |
| [What changes when one prime factor of 345 changes?](Drop-factor-swaps.md) | [drop_factor_swaps.py](../experiments/drop_factor_swaps.py) |
| [Each pair works, but the three prime factors cannot agree](Drop-factor-triangle.md) | [drop_factor_triangle.py](../experiments/drop_factor_triangle.py) |
| [The shape of a first-drop edge](Prime-tree-edges.md) | [prime_tree_edges.py](../experiments/prime_tree_edges.py) |
| [The same lattice point can have every finite Collatz word](Prime-tree-fibers.md) | [prime_tree_geometry.py](../experiments/prime_tree_geometry.py) |
| [An integer as a shape, a prime index as a move](Prime-tree-geometry.md) | [prime_tree_geometry.py](../experiments/prime_tree_geometry.py) |

### Successor polynomials and index products

| Source note | Linked programs in the replay |
|---|---|
| [Rational returns with uniformly high prime-index products](Successor-balanced.md) | [successor_balanced.py](../experiments/successor_balanced.py) |
| [Exact obstructions to cancellation in the return fraction](Successor-cancellation.md) | [successor_cancellation.py](../experiments/successor_cancellation.py) |
| [How far does adding one move a prime-index tree?](Successor-edits.md) | [successor_edits.py](../experiments/successor_edits.py) |
| [How often does the entire contracted tree agree?](Successor-equality.md) | Written argument, no direct program link |
| [Adding one on the projected Eisenstein lattice](Successor-lattice.md) | [successor_lattice.py](../experiments/successor_lattice.py) |
| [When does adding one to a doubled input double the first landing?](Successor-phase.md) | [successor_phase.py](../experiments/successor_phase.py) |
| [How much can the prime indices shrink at both ends of a step?](Successor-rank-loss.md) | [successor_rank_loss.py](../experiments/successor_rank_loss.py) |
| [Successors have disjoint branches and large common forests](Successor-ranks.md) | [successor_ranks.py](../experiments/successor_ranks.py) |
| [What changes when we add one?](Successor-steps.md) | [successor_steps.py](../experiments/successor_steps.py) · [successor_prime_steps.cpp](../experiments/successor_prime_steps.cpp) · [successor_unrestricted.cpp](../experiments/successor_unrestricted.cpp) |
| [How wide can neighboring trees be at the same time?](Successor-width.md) | [successor_width.py](../experiments/successor_width.py) |

### Denominators, phase gaps and ternary decoding

| Source note | Linked programs in the replay |
|---|---|
| [Counting pairs of histories with the same ternary residue](Decode-collisions.md) | [decode_collisions.py](../experiments/decode_collisions.py) |
| [A positive density of phase mismatches or mostly very large states](Decode-density.md) | [decode_density.py](../experiments/decode_density.py) |
| [One symbol per exception and a backwards ternary decoder](Decode-entropy.md) | [decode_entropy.py](../experiments/decode_entropy.py) |
| [Sparse phase mismatches force exponentially high excursions](Decode-excursions.md) | [decode_excursions.py](../experiments/decode_excursions.py) |
| [Ternary decoding of several aligned phases](Decode-neighbors.md) | [decode_neighbors.py](../experiments/decode_neighbors.py) |
| [Ternary information and the missing shift constraint](Decode-ternary.md) | [decode_ternary.py](../experiments/decode_ternary.py) |
| [Exactly 83 rational cycles on the 23 → 83 stride](Denominator-83.md) | [denominator_83.py](../experiments/denominator_83.py) |
| [Counting mismatched phases with both exterior maps](Denominator-phase.md) | [denominator_phase.py](../experiments/denominator_phase.py) |
| [One adjacent swap changes almost all denominator bits](Denominator-switch.md) | [denominator_switch.py](../experiments/denominator_switch.py) · [denominator_full.cpp](../experiments/denominator_full.cpp) |
| [The square-root mismatch scale survives all pairwise spacing tests](Gaps-combinatorial.md) | [gaps_combinatorial.py](../experiments/gaps_combinatorial.py) |
| [When every phase comparison fails by one](Gaps-dense.md) | [gaps_dense.py](../experiments/gaps_dense.py) |
| [A fixed number of mismatches cannot cover a long arc](Gaps-many.md) | [gaps_many.py](../experiments/gaps_many.py) |
| [Dense phase mismatches can pass both signed spacing tests](Gaps-obstruction.md) | [gaps_obstruction.py](../experiments/gaps_obstruction.py) |
| [Simultaneous signed tests at a phase mismatch](Gaps-signed.md) | [gaps_signed.py](../experiments/gaps_signed.py) |
| [Which denominator factors must survive a primitive block pattern?](Rank-cyclotomic-converse.md) | [rank_cyclotomic_converse.py](../experiments/rank_cyclotomic_converse.py) |
| [Primitive words cancelling every intermediate cyclotomic factor](Rank-cyclotomic-mask.md) | [rank_cyclotomic_mask.py](../experiments/rank_cyclotomic_mask.py) |
| [Long zero lifts with high rank at every exposed odd integer](Rank-loss-exteriors.md) | [rank_exterior_checks.py](../experiments/rank_exterior_checks.py) |
| [Four large rank losses must be far apart](Rank-loss-spacing.md) | [rank_loss_spacing.py](../experiments/rank_loss_spacing.py) · [four_witness.py](../experiments/four_witness.py) |
| [Prescribing cancellation in the return fraction](Rank-packet.md) | [rank_packet.py](../experiments/rank_packet.py) |
| [Bounded rational excursions without the prime powers needed for large rank losses](Rank-rational-balanced.md) | [rank_rational_bridges.py](../experiments/rank_rational_bridges.py) |

### First-drop trees, changing blocks and exterior tests

| Source note | Linked programs in the replay |
|---|---|
| [A drift bound independent of branching](Drop-branch-budget.md) | [drop_branch_budget.py](../experiments/drop_branch_budget.py) |
| [A power bound on the weight of a branching middle](Drop-branch-weight.md) | [drop_branch_weight.py](../experiments/drop_branch_weight.py) |
| [A rational return extremely close to the canonical integer](Drop-close-completions.md) | Written argument, no direct program link |
| [Canonical zero lifts at prescribed convergent counts](Drop-convergent-branch.md) | [drop_convergent_branch.py](../experiments/drop_convergent_branch.py) |
| [Locking the slopes forces full joint rank on long paired segments](Drop-joint-rank.md) | [drop_joint_rank.py](../experiments/drop_joint_rank.py) |
| [A unique minimum can survive arbitrarily many more exterior levels](Drop-local-survival.md) | [drop_local_survival.py](../experiments/drop_local_survival.py) · [drop_middle_interval.py](../experiments/drop_middle_interval.py) |
| [How much can the missing middle change the minimum?](Drop-middle-interval.md) | [drop_middle_interval.py](../experiments/drop_middle_interval.py) |
| [Decoding a missing middle from its affine offset](Drop-offset-support.md) | [drop_offset_support.py](../experiments/drop_offset_support.py) |
| [Predicting the backward endpoint and the timing of phase changes](Drop-phase-lock.md) | [drop_phase_lock.py](../experiments/drop_phase_lock.py) |
| [How far ahead must we read to predict a reversal?](Drop-phase-lookahead.md) | [drop_phase_lock.py](../experiments/drop_phase_lock.py) |
| [Joint control of the two endpoints modulo auxiliary integers](Drop-phase-moduli.md) | [drop_phase_moduli.py](../experiments/drop_phase_moduli.py) |
| [Single-line zero lifts with polynomial total counts](Drop-polynomial-line.md) | [drop_polynomial_line.py](../experiments/drop_polynomial_line.py) |
| [Five-prime and pairwise spacing tests with polynomial counts](Drop-polynomial-primes.md) | [drop_polynomial_primes.py](../experiments/drop_polynomial_primes.py) |
| [Power-length runs of canonical zero lifts](Drop-power-lifts.md) | Written argument, no direct program link |
| [Keeping real proximity, prime avoidance and pairwise spacing together](Drop-prime-completions.md) | Written argument, no direct program link |
| [Canonical zero lifts with all five prime tests](Drop-prime-switches.md) | [drop_prime_switches.py](../experiments/drop_prime_switches.py) |
| [When the last small candidate disappears](Drop-pruned-lifts.md) | [drop_pruned_lifts.py](../experiments/drop_pruned_lifts.py) · [drop_spine_crt.py](../experiments/drop_spine_crt.py) |
| [A prescribed ternary failure after canonical resets](Drop-reset-canonical.md) | Written argument, no direct program link |
| [How many minima can pass a logarithmic number of resets?](Drop-reset-height.md) | [drop_reset_height.py](../experiments/drop_reset_height.py) |
| [Survival through consecutive resets at prescribed whole-line counts](Drop-reset-root.md) | [drop_reset_witness.py](../experiments/drop_reset_witness.py) |
| [Exact arithmetic across phase resets](Drop-reset-transfer.md) | [drop_reset_transfer.py](../experiments/drop_reset_transfer.py) |
| [Canonical zero lifts of unbounded length in the capped binary family](Drop-switch-lifts.md) | [drop_switch_lifts.py](../experiments/drop_switch_lifts.py) |
| [Arbitrarily many zero lifts in a relaxed exterior test](Drop-uncapped-lifts.md) | [drop_uncapped_lifts.py](../experiments/drop_uncapped_lifts.py) |
| [Nearly full rank is necessary for paired placements](Drop-weighted-rank.md) | [drop_weighted_rank.py](../experiments/drop_weighted_rank.py) |
| [Weighted cancellation across changing exterior windows](Drop-weighted-windows.md) | [drop_weighted_windows.py](../experiments/drop_weighted_windows.py) |
| [After the minimum stops changing](Drop-zero-lifts.md) | Written argument, no direct program link |

### Earlier foundations included in the replay

[Colored carries](../README.md) · [Matula spectrum](Matula-spectrum.md) · [Prime starts](Matula-prime-starts.md) · [Matula envelope](Matula-envelope.md) · [Index carries](Prime-index-carries.md) · [Index meetings](Prime-index-meetings.md) · [Parent covers](Prime-parent-modes.md) · [First-drop numbering](Drop-prime-indices.md) · [Period bound](Drop-elementary-period.md) · [Landing tree](Drop-landing-tree.md) · [Overlap avoidance](Drop-overlap-avoidance.md) · [Two-ended residues](Drop-spine-crt.md) · [Spacing](Drop-spine-spacing.md) · [Five primes](Drop-spine-primes.md)
