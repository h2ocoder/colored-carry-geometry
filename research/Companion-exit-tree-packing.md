# Exit-tree packing and weighted path capacity

December 14, 2026. Paper proofs and executed exact finite experiments. The numerical large-period bound in Companion-chain-capacity.md is unchanged; this is a stronger finite-graph obstruction, not a proof of Collatz. New abstract Lean declarations are candidates until actual build and audit results.

## 1. From one-step capacity to entire paths

Use the preceding note's relaxed region A=A(L): the positive odd three-units up to L in one coset C of <2,3> modulo d|r, where gcd(r,6)=1. Write U(a)=(3a+r)/2^v2(3a+r). The finite directed graph on A has the edge a->U(a) whenever U(a) belongs to A. Each vertex has at most one outgoing edge; each missing edge is an exit to an odd state above L (U preserves the three-unit and coset conditions). Call an exit source a root. Every a in A either reaches exactly one root after finitely many steps, or never exits and eventually reaches a cycle contained entirely in A. The exit-reaching components are disjoint directed trees, with every edge pointing towards the root. For a root j define h_j as the maximum number of vertices in a directed path ending at that root, including the root. Sort the heights h_1>=...>=h_b, where b is the number of exit roots.

Theorem (exact relaxed exit-tree capacity). Suppose U permutes the t odd states of a single primitive cycle S, with m=|S intersect A|<t and q=t-m>0. Then

    m <= H(q) = sum_(j=1)^min(q,b) h_j.                (1)

Proof. Every selected low state must eventually exit A, since a single cycle containing a high state cannot remain in A forever. The low states form disjoint runs, each a forward-closed path within A ending at an exit root. Injectivity of U on S means that at a selected vertex at most one of its predecessors can be selected; in any one exit tree the selected vertices form at most one such path. Indeed two selected vertices in that tree have forward paths ending at the same root, and if neither is on the other's path, the first merger gives two distinct selected predecessors, contradiction. There are at most q roots selected, because their successors are distinct high states. Each selected path length is at most its tree height; taking the q largest heights proves (1). If m=t this argument does not apply: the entire actual cycle can be contained in A. At an ascending rank threshold L=A_i with i<t, the hypothesis m<t is automatic.

There is also an exact converse **for the relaxed low-state problem**, not for actual cycles. Define feasible B subset A by: every b in B eventually exits; if U(b) in A then U(b) in B; U is injective on B; at most q selected vertices exit. A root's longest path contains an ending segment of each length 0 through h_j. Distinct exit trees are disjoint, and distinct roots have distinct outside successors by the preceding chain theorem (all exiting fibers are singletons). Therefore choosing ending segments from up to q trees realizes every integer cardinality m from 0 through H(q). This proves exactness of the relaxed capacity. It does not construct a cycle or guarantee that high states connect the paths.

For a fixed hypothetical t, the strongest cardinality bound from (1) is the largest integer 0<=m<t with m<=H(t-m). This bound is never weaker than the old exact one-step test m<=D=|U(A)| and 2m<=t+I, I=|U(A) intersect A|. To see this for an arbitrary feasible B of size m, use injectivity for the first inequality, and note that at most q=t-m of the m distinct images lie outside A, so at least 2m-t are in U(A) intersect A. Thus every m allowed by the new relaxed test satisfies both old inequalities, even when no t-cycle exists.

Example (not an asserted cycle): r=25,d=5,C=1*<2,3>,L=550,t=100. Exact enumeration gives N=146,D=125,I=99, so the old m<t capacity was 99. There are 26 exit roots, 63 exit-reaching vertices, and the sum of all root heights is 58. The packing test permits at most 58 low states. This demonstrates that longer paths and internal closed components materially improve the finite test.

## 2. Exact weighted relaxation

The cycle multiplier is 2^k=product_(a in S)(3+r/a). Fix L>0 and define beta=3+r/L, w(a)=(3+r/a)/beta>=1 for a in A. For high states a>L, their factors are <beta. If m<t and q=t-m, the low-state set is feasible as above, hence

    2^k <= beta^t * P(m,q),                           (2)

where P(m,q) is the maximum product of w(a) over all feasible B of exactly m vertices using at most q roots. When no feasible B exists, that (m,q) is excluded outright.

For each root j, let p_j(0)=1; for 1<=ell<=h_j let p_j(ell) be the largest product of w(a) among paths of length ell ending at that root. Every such path is determined by its starting vertex and can be evaluated by a reverse traversal of the exit tree; exact rational multiplication and comparison suffice. The global optimum is the maximum of product_j p_j(ell_j) over choices sum ell_j=m and #{j:ell_j>0}<=q. It is a finite dynamic program with state (processed roots, total length, number of nonempty paths). Initially (0,0) has product 1; for each root choose 0<=ell<=h_j and multiply by p_j(ell). The optimal value is the maximum over the final states with total length m and root count <=q. Each choice is realizable by the relaxed path set, and all relaxed path sets appear in the choices, proving exactness. In-place updates in descending total length ensure a root is not used twice.

This dominates the simple product bound from the m smallest eligible low candidates: the DP maximizes over a subset of all size-m subsets of A. In the small actual cycle r=7, odd states 5,11, shortened period k=4, use L=5,m=q=1. The smallest eligible low candidate 1 has normalized weight 25/11, but its successor is 5, so choosing only 1 is not forward-closed. The exact feasible maximum is 1 (choose 5). This is a concrete cycle example of improvement.

The dynamic program is a finite necessary test; its graph can grow linearly in L, so it cannot simply be run at the enormous hypothetical period scale. No new all-period asymptotic estimate is claimed. A useful future analytical question is whether the height profile H(q), or weighted path profiles, admit coset-uniform interval estimates strong enough to improve the all-period certificate or constrain original integrality.

## 3. General consecutive-state bound

For a finite closed set S on which f is injective and a region A, define P_0(A)=A and P_(n+1)(A)=A intersect f(P_n(A)). These are possible endpoints of n+1 consecutive visits to A. Put B=S intersect A, m=|B|, t=|S|. Every P_n(B) lies in S, and injectivity gives |f(P_n(B))|=|P_n(B)|. Inclusion-exclusion yields

    |P_(n+1)(B)| >= m+|P_n(B)|-t.

By induction, monotonicity under B subset A gives

    (n+1)m <= n*t+|P_n(A)| for every n>=0.             (3)

In particular n=1 recovers the one-step flow bound, n=2 gives the triple-low-state bound, and n arbitrarily large counts entire paths. In exit trees all P_n eventually become empty; in general closed components may persist, so (1) additionally uses m<t to remove them and enforces the per-root packing restriction. The new Lean candidate SuccessorCapacity.lean formalizes the general finite-set region recurrence and distinct-image/iterated capacity inequalities, not the Collatz-specific forest or weighted DP proofs.

## 4. Executed checks

Run from repository root:

    node experiments/companion_exit_tree_packing.js

The deterministic exact JavaScript computation checked 685 finite coset graphs, 36,411 candidate vertex occurrences (28,494 exit-reaching, 7,917 in nonexit components), maximum exit-tree height 58. Across 34,537 hypothetical t-capacity comparisons, the new bound was strictly stronger in 26,628 (maximum improvement 41, example above), never weaker.

For 72 small graphs, exhaustively enumerated all 130,848 subsets, checked the local feasibility rules (1,714 feasible subsets), and independently compared 3,132 exact weighted DP values and 3,132 packing-feasibility decisions with the brute-force optima. All passed.

Separate small-r scan: 2,059 eligible seeds a<=r for r<=200, no capped trajectories; encountered 139 reduced primitive cycles, 133 with more than one odd state, longest encountered odd length 80. This is not completeness for all cycles. On 1,533 actual partial-rank thresholds (L<=1000), all capacity assertions passed and 923 strict improvements over the old bound occurred. 1,161 thresholds had nonexit components. On 761 smaller thresholds, exact weighted multiplier bounds and comparison to unconstrained smallest-candidate product passed; 684 were strictly improved. No empirical check is substituted for the combinatorial proof.

## 5. Verification and scope

A concurrent branch update already established the full-chain count with the stronger numerical constant 1223/1000. An independent fixed arithmetic check of the weaker 611/500 version and direct four-member chain enumeration succeeded in this iteration but was not committed as a duplicate; the stronger branch result is preserved. Latest observed successful earlier Lean job 151594180120 (run 49272521997) built 8968 jobs and audited 282 declarations with standard axioms; the new candidate needs actual CI. Local Lean/lake unavailable. The updated manuscript is uncompiled. Prior art: Belaga 2003, Acta Arith. 106, 197-206 on the generalized odd frame and valuation signatures; Lagarias 1990 and generalized inverse tree literature. The graph packing and knapsack arguments are elementary, and novelty of the specific application is unestablished. Neither scalar divergence nor positive primitive cycle exclusion follows.
