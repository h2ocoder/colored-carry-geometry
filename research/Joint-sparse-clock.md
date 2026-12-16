# Joint sparse-clock automaton and sharp zero-state thresholds

16 December 2026. Extends [Sparse pair clocks](Sparse-pair-clock.md) to several starts with ONE shared dyadic lift. The classical parity-vector coding is Lagarias (1985), equations (2.4)--(2.6) and Theorem B, pp. 7--8, https://web.williams.edu/Mathematics/sjmiller/public_html/1/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf (page 8 inspected). No literature-priority claim. The following is a paper argument with a finite exact certificate, not Lean-verified.

## 1. Exact correlated automaton

Let r>=2 distinct positive integer starts x_i have fixed differences d_i=x_i-x_0. Write T for shortened Collatz, X_i=T^t(x_i)+1 and a_i for the count of even inputs through t steps on row i. Put

    D_i = 3^a_i X_i - 3^a_0 X_0,  D_0=0.

Initially D_i=d_i, a_i=0. At the next step let u_i=1 for an even input (X_i odd), 0 otherwise. Then

    u_i = u_0 xor (D_i mod 2),
    a'_i = a_i+u_i,
    2D'_i = 3D_i + u_i 3^(a_i+1) - u_0 3^(a_0+1).

Restrict a_i<=E for every row. These transitions are exact: for a chosen prefix the common start x_0 lies in one class modulo 2^t. Adding 2^t to every start adds 3^(t-a_i) to its row's current value. All these increments are odd, so either choice of u_0 is achievable on a single shared dyadic lift, and the other r-1 bits are then determined, not chosen independently. Iterating realizes every finite permitted branch by a positive integer lift. If the fixed offsets occupy at most two classes mod 3, a further lift can also make all starts three-units. This is not needed for the general bound.

Prune if two pairs (D_i,a_i) agree: those two actual rows have merged and remain equal. A terminal has all a_i equal and no merger; its ordered signed differences are D_i/3^a_i. The automaton preserves labels, even if the final order changes.

## 2. The zero-vector criterion for bounded duration

Only all-odd moves leave the total even count unchanged. At a nonzero determinant vector each such move spends one unit of the minimum 2-adic valuation of its nonzero components (each D is multiplied by 3/2). Thus an all-odd chain must end after finitely many steps, unless the entire vector is zero. There are at most rE steps spending even inputs. At a zero vector the all-odd move is a self-loop; all other permitted moves spend even inputs. Therefore removing just those self-loops gives a finite search from every fixed initial state, with no time cutoff. Finite branching plus the bound on spending events and the finite odd runs proves termination. Removing a self-loop preserves reachability of a terminal; its multiplicity is irrelevant to this reachability decision.

Call a zero state live if a nonmerged equal-count terminal is reachable. At a nonmerged zero state all counts are distinct, so reorder them increasingly. Subtract their common minimum m, which scales every determinant by 3^m in the recurrence and does not change the parity rules. The remaining budget is E-m<=E. It therefore suffices to test zero states with distinct sorted counts starting at zero. There are binom(E,r-1) such configurations.

If all such zero states are dead, a valid terminal trajectory never encounters the all-zero vector. Let W=max_i x_i-min_i x_i and M_t=max_i |D_i|. Each correction difference in the recurrence has magnitude <=3^E because a_i+1<=E whenever u_i=1. Hence

    M_t+3^E <= (3/2)^t (W+3^E).

Every h-step simultaneous odd run starting at time t requires 2^h to divide every D_i, at least one nonzero, so

    h <= log_2(W+3^E)+t log_2(3/2).

Put alpha=log_2 3 and c=log_2(W+3^E). One run and the next spending event take the total time to <=alpha*t+c+1. The final run is bounded by alpha*t+c. With <=rE spending events, the duration L obeys

    L < (c+1) sum_(j=0)^(rE) alpha^j.

In particular the duration is O_(r,E)(log(W+1)), independently of absolute starting height. This bound is deliberately conservative; the finite automaton is much stronger at small widths.

Conversely, any live normalized zero state a=(0,a_1,...,a_(r-1)) yields an infinite family of positive three-unit starts with a FIXED relative offset pattern and arbitrarily long equal-count nonmerged trajectories. Let b=max a_i. Choose starts

    x_i=2^(b+k) w-2^a_i,  w>0, 3|w.

Their first b steps are a_i evens then b-a_i odds; the resulting shifted states equal 3^(b-a_i)2^k w. Their next k steps are all odd, leaving 3^(b+k-a_i)w, with determinant vector zero. Take any finite terminal-reaching suffix from a. Varying w modulo successive powers of two chooses one shared suffix parity at a time: each row's initial coefficient of w is odd. A final CRT lift makes w positive and divisible by 3 without affecting the suffix. All starts are positive three-units; their differences are independent of k. Final counts and signed endpoint gaps are independent of k as well, since the suffix follows the same determinant path. This proves the converse, not just finite feasibility. The seed varies with k. None of these constructions is a closed orbit or a divergent trajectory from a fixed seed.

## 3. Exact thresholds for two through five rows

The executable finite reachability certificate enumerates every normalized zero configuration at budget E and E+1, drops only the self-loops described above and prunes mergers. It finds:

| rows | maximal E for bounded duration at all fixed widths | dead configurations at E | live configurations at E+1 |
|---:|---:|---:|---:|
| 2 | 2 | 2 | 2 |
| 3 | 5 | 10 | 4 |
| 4 | 7 | 35 | 8 |
| 5 | 13 | 715 | 16 |

Monotonicity in budget and the preceding criterion make these sharp thresholds. The next-budget live counts and explicit suffix words are recorded in the JSON output. In particular the pair counterfamily at three evens cannot be independently replicated across a third close row; the joint theorem permits up to five evens.

Sharp witnesses at the next budget use a=(0,1), (0,1,3), (0,1,3,5), (0,1,3,5,7) respectively. Sorted initial offsets measured from the smallest start are

    (0,1), (0,6,7), (0,24,30,31), (0,96,120,126,127).

The suffix lengths are 7,10,13,28 respectively and the final even counts are 3,6,8,14. The arbitrarily long full lengths are k+8,k+13,k+18,k+35 respectively. For the triple, for example, the suffix even-indicator words (1 means even input) in descending initial order are

    1000110111
    1101000011
    1100001000

and final differences relative to the first labeled row are 0,1,7. This is an actual reversal of the initial order, not a rank sorting operation. The analogous four- and five-row witness differences are (0,1,7,21) and (0,6,13,63,130).

## 4. Finite rank packing on an actual orbit

For three starts in an interval of width <=32 which admit a common three-unit lift (the offsets occupy at most two residues mod 3), the exact automaton was evaluated for all 375 normalized offset triples. The exact maximum durations with <=2,3,4,5 evens per row and a nonmerged equal-count endpoint are 11,16,22,27, respectively. The maxima are over all absolute positive lifts, no height cap. The complete reachable sets for widths <=10 were independently compared to direct dyadic residue enumeration through length 11. Thus these bounds are not merely scans of small seeds.

Consequently, for any set of R sorted distinct three-unit starts with synchronized length L and equal even count <=5, if L>=28 and their endpoints are pairwise distinct, every three consecutive starts span >=33. It follows by adding nonoverlapping two-gap spans that their width is >=33 floor((R-1)/2). Analogous cutoffs 12,17,23 hold at budgets 2,3,4. The condition holds for phase rows of a hypothetical primitive positive cycle, where nonmerging is automatic and all states are three-units. It also holds on a nonrepeating single orbit whenever the synchronized windows exist. This is a genuine joint packing bound, not a product of pair probabilities. It does NOT force synchronized rows, nearby triples or a sufficient number of sparse windows in an arbitrary orbit.

## 5. Execution and limitations

[Exact script](../experiments/joint_sparse_clock.js) and [recorded results](../experiments/joint_sparse_clock_results.json). The script was executed before committing using BigInt determinant arithmetic; direct small dyadic scans use exact machine integers (all values safely below 2^53). It executed 146,202 memoized nodes, 31,878 cache hits, 135,135 direct dyadic rows and 396 complete terminal-set comparisons. It checked 516 explicit positive three-unit witnesses with k=0..128, replaying 154,542 shortened steps. All assertions passed. Exploratory independent Python recursion gave the same thresholds and width-32 maxima; the committed JS is the reproducible certificate. This proof uses finite reachability computation for the four threshold values, not a closed-form threshold for arbitrary r.

Existing actual CI job 152902375217 was reread: 1,219 build jobs completed and 1,517 declarations passed the allowlist audit. The starting head 844cb14e0b2933a72dba620e2584de237edf9902 returned no push workflow runs, and comparison with bc13ec4d showed no Lean/workflow changes. Local lean/lake were not found and git ls-remote failed DNS. No new Lean or manuscript changes; critical dimension and complementary product retained. Next combine the shared-lift terminal sets across successive allowed clocks with the actual alternating reset residues, rather than Cartesian products of pair bounds. Investigate whether a general zero-state viability obstruction can yield useful rank packing at growing E. Both scalar Collatz questions remain open.
