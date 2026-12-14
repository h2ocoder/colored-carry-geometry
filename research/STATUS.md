# Research status and backlog

Updated December 2026. Work on `research/su3-weight-lattice` only. The main branch is intentionally unchanged.

## Verified Lean checkpoint

[Run 4, 49217280747](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49217280747) at [5b5a467c](https://github.com/h2ocoder/colored-carry-geometry/commit/5b5a467c723fcca0dba711377c6832f53d701571) completed successfully. Actual build and audit logs were retrieved: Lean 4.35.0-rc3 compiled both modules and the root library (8,962 jobs), and axiom-audit checked 122 declarations under ColoredCarry, all within the allowlist propext, Classical.choice, Quot.sound. In particular the logs print these three theorem dependencies with no sorryAx:

- `ColoredCarry.subcritical_eventuallyPeriodic`: integer-power Subcritical hypothesis, integer-pair height dynamics, finite returns imply eventual periodicity.
- `ColoredCarry.expanding_line_not_periodic`: the line a+b=-1 has a strictly growing integer orbit for a>0.
- `ColoredCarry.complementary_one_periodic`: fixed odd-denominator scalar numerator orbits with opposite parity at every step cannot both be nonperiodic.

The original CI failure (run 1) lacked a lake manifest; run 2 after the manifest addition failed at Entropy.lean repeat_persists, and run 3 failed at Symbolic.lean complementary descent. The last two failures were simplifier elaboration mismatches of n+t versus n.add t. Replacing the offending simplifications with definitional `change` statements and exact proofs fixed both. Remaining lint warnings are nonfatal. No statement about all scalar itineraries or all positive integers is assumed or verified. Full p-adic coding, Hausdorff dimension, equivalence of the integer-power Subcritical predicate to the real dimension condition, rational lattice extension, and the S4 classification are still paper proofs, not kernel-verified as whole theorems.

## Manuscript and current mathematical result

[Draft 0.2](../paper/colored_carry_geometry.tex) integrates period locking, critical binary-fiber dimension, rational product descent, the global S4 rationality obstruction, and integral complementary-pair bounds. LaTeX source was revised; a PDF was not built or visually checked in this pass.

New paper proof: among the 24 label permutations of the full four-symbol shift, precisely the six fixing zero preserve all rational-coordinate states of E_2. For each other permutation, use two Weyl-related divergent integer points on the invariant expanding line, such that their images have complementary scalar parity itineraries. The discrete rational product argument proves that at least one of the images is irrational. This is a disjunctive witness, not identification of which particular image is irrational. The global S4 rationality approach fails; the classical positive-scalar-only rationality question remains open.

New paper proof: the only integer pairs with complementary scalar parity forever are (0,-1), (-1,0), (1,2), (2,1). Outside these pairs, for a nonzero integer pair with L complementary steps the exact bound is 6^floor(L/2) <= |xy| 5^floor(L/2). The proof uses the product multiplier |3o+1|/(4|o|) for the odd coordinate o, with equality only at o=1; outside the special pairs at least one of every two steps contracts by at least 5/6. The four special pairs have no other complementary integer predecessors. This bound cannot control arbitrary odd rational denominators.

For a hypothetical nontrivial positive integer cycle (k steps, s odd, minimum m), its parity-complement rational cycle has reduced odd denominator r>=5: direct checks of 1..31 reaching 1 force m>=32, then (3+1/m)^5<2^8 forces s>5k/8. If r<=3, the companion's scalar cycle multiplier identity contradicts 6^3<2^8. This excludes only denominator 1 or 3 for the companion; it does not exclude the original cycle. No theorem here proves the scalar Collatz conjecture.

The classical scalar odd-frequency bound and rationality equivalence are due to earlier work, in particular Monks and Yazinski, *The autoconjugacy of the 3x+1 function*, Discrete Mathematics 275 (2004), 219–236, DOI https://doi.org/10.1016/S0012-365X(03)00125-0, Theorems 2.6–2.7 and their subsequent equivalence proof. See also Alec Edgington, https://arxiv.org/abs/1206.0553. The product proof is a discrete alternative; no novelty claim has been established for the integral-pair result or the higher-rank extension.

## Executed checks

Run `python experiments/complementary_products.py`. Executed in the local Python container with exact integer/Fraction arithmetic. [Results](../experiments/complementary_products_results.json): 33,024 starting opposite-parity integer pairs in [-128,128]^2, 65,580 one-step checks, 32,814 two-step checks, 11,200 fixed-odd-denominator rational step inequalities, and 8,190 marked periodic binary words through length 12. The largest nonspecial complementary prefix in that box was 18 (witness -63,66). 1,347 marked rational cycles with minimum >1 had positive complementary cycles of minimum <1; the maximum observed complementary minimum was 781/1805. All checks passed. Independently directly iterated 1..31 to 1 (maximum 70 shortened steps), and verified 97^5 < 256*32^5 and 6^3 < 256.

## Companion denominator sieve (next iteration)

[Paper reduction and executed finite check](Companion-denominator-sieve.md) strengthen the hypothetical positive-cycle companion bound from r>=5 to **r>10,000**. The companion minimum a/r must obey gcd(a,6r)=1 and (3a+r)^3>256a^3; this reduces any bounded denominator range to a finite set of minima without a period cutoff. Exact standard-library Python enumeration tested 1,512,049 minima across 3,333 denominators. All were excluded: 1,401,702 below their proposed minimum, 96,267 entering a different repeated state, 14,048 failing the frequency test, 32 nonintegral complements. Initial 2,000-step cap left 40 unresolved; the full rerun with 3,000 resolved every seed (max 2,544 steps). Frequency alone is insufficient. See [script](../experiments/companion_denominator_sieve.py) and [summary](../experiments/companion_denominator_sieve_summary.json). This is a paper reduction plus exact finite computation, not a Lean theorem or a solution of the positive cycle problem.

Re-fetched actual CI job 151410539313 logs for successful run 49217280747: 8,962 build jobs and 122 audited declarations. Git comparison between that checkpoint and c79034b showed only manuscript, research status and experiment changes, no Lean changes. No local Lean executable was available, and no new Lean theorem was compiled. Prior art includes Lagarias 1990 (rational cycles), Monks and Yazinski 2004 (parity autoconjugacy), and generalized cycle tabulations of Belaga and Mignotte; novelty not established.

## Backlog in priority order

1. **Lean:** formalize the finite complementary integer-pair classification and two-step contraction, including integer predecessor uniqueness; formalize the scalar coding bridge from eventual periodic code to orbit, and then the full label permutation classification. Keep the successful CI checkpoint intact; use the actual next build and audit results before claiming verification.
2. **Dimension bridge:** prove in Lean the power-deficit equivalence to the lower homogeneous exponent, and separately formalize the exact uniform cylinder measure argument for Hausdorff dimension. The already checked discrete theorem does not verify the analytic bridge.
3. **Divergence:** investigate whether specific positive scalar classes admit a certified rational parity complement, or an alternative arithmetic obstruction to a nonperiodic code. Global rationality preservation is disproved; finite numerical approximants or statistical parity frequencies cannot establish rationality. Any proof of rationality for every positive integer would settle only divergence.
4. **Primitive positive cycles:** formalize the minimum-numerator sieve; investigate genuine denominator divisibility/height restrictions beyond the computed r>10,000 companion bound, using primitive itineraries and the A2 carry geometry. Avoid treating a symmetry-sector index or scalar divisibility reformulation as proof. Test proposed restrictions against known negative cycles and positive off-axis cycles.
5. **Publication:** independently review each theorem, compare against higher-dimensional Collatz and autoconjugacy literature, rerun previous experiments where needed, build and inspect the revised manuscript, confirm authorship and decide which results merit inclusion. No priority or peer-review claim.

Open scalar divergence and primitive positive cycles both remain unresolved. No changes were made to main.
