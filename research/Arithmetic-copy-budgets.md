# Arithmetic copy budgets and the upper fiber exponent

December 14, 2026. Elementary paper proofs, exact finite checks. Extends [Grammar-height.md](Grammar-height.md) and [Critical-growth-distortion.md](Critical-growth-distortion.md). No paired-window or single-even-run assumptions. Both scalar problems remain open.

## 1. An exact resource for each copied phrase

Use T(x)=x/2 on even x and (3x+1)/2 on odd x. A segment x_0,...,x_n has distinct positive states, or is a primitive positive cycle (x_n=x_0, all n inputs distinct). Its parity word is produced by a run-length straight-line grammar as in Grammar-height.md: terminals, binary concatenation and arbitrary powers U^t (t>=2), with g reachable rules and a terminal rules. Do not charge exponent size. Put E=g-a+1.

For any two different starting indices i,j having identical legal words of length l>0 with s odd inputs, the affine formula gives

    2^l (x_(j+l)-x_(i+l)) = 3^s (x_j-x_i).

The two pairs are distinct: the start indices are in [0,n-1], and the endpoints are in [1,n], so both assertions hold even for a primitive cycle. Coprimality therefore implies

    2^l <= |x_j-x_i|,     3^s <= |x_(j+l)-x_(i+l)|.       (1)

More precisely these respective powers divide the differences. Overlap of the two occurrences causes no problem.

Use the first-use chronological traversal from Grammar-height.md. At the first visit to a rule, recurse through its children (one base copy for a power); later visits skip the word, using the earlier completed occurrence as a source. At first power closure skip the remaining t-1 copies as ONE copied phrase, with source starting at the beginning of the power. Its source may overlap its destination, but the words are identical. Terminal visits consume a literal bit. Acyclicity ensures no unfinished rule is reused. Every outgoing grammar edge is processed once; there are g-1 discovery edges and c-a+1 reuse edges, where c is the number of binary concatenations. Thus there are exactly E=c+p+1 events, of which a are literals and E-a copies, where p counts power rules. This is also a left-to-right overlapping copy parse, without any optimality assumption.

Define the running range R_i=max_(0<=j<=i) x_j-min_(0<=j<=i) x_j. Set H_i=max(1,floor(log_2 R_i)), with H_i=1 if R_i=0. Then H_i is nondecreasing. At a copy event starting at i, its earlier source starts at j<i and its length l obeys l<=H_i by (1). A literal has length 1<=H_i. Thus each event contributes at most one to the sum of reciprocal heights, and

    sum_(i=0)^(n-1) 1/H_i <= E = g-a+1.                 (2)

In particular n<=a+(E-a) H_(n-1). This uses the running range of the ACTUAL trajectory, not the worst-case affine growth or the total period. The source may be much higher than the current value, so replacing R_i by x_i is not justified.

A reverse traversal is equally valid: read the reversed grammar, reversing child order at concatenation, visiting the base once at powers. Its copied words, when restored to forward orientation, have distinct endpoints both in the suffix already reached. Define B_i=max_(i+1<=j<=n) x_j-min_(i+1<=j<=n) x_j, K_i=max(1,floor(log_3 B_i)) (one if B_i=0). The reverse traversal consumes indices in decreasing order. On a copied phrase ending at i+1, the odd count s<=K_i by (1); as it traverses leftwards K only increases. Literal events cost at most one. Writing b_i=1 if x_i odd and zero otherwise gives the independent companion bound

    sum_(i=0)^(n-1) b_i/K_i <= E.                       (3)

Do not charge the reverse total length in place of s, and do not ADD (2) and (3) with the same E on the right: they are different traversals of the same rules. The primitive word 10 at x=1 already has forward cost 2, reverse cost 1, E=2, contradicting that addition. The word 0^64 at x=2^64 has a reverse copied phrase of length 63 with endpoints 2 and 1, but zero odd inputs. This refutes a reverse dyadic-length analogue. A nonprimitive repeated 10 at x=1 also refutes omission of distinctness.

## 2. The exact growth coefficient improves the universal bound

Put h=log_2(x_0+1)>=1 and r=log_2(3/2). Each step satisfies x_(i+1)+1<=(3/2)(x_i+1). Consequently H_i<=h+ri. At an event starting after P steps, the next prefix length is at most P+h+rP. The potential h+rP grows by a factor at most 1+r, and starts at h. There are E events, so

    n <= (h/r)*((1+r)^E-1),    1+r=log_2 3.             (4)

This improves the previous 2^g bound (using E<=g), with the same hypotheses and no restrictions on the power exponents. The coefficient can also be replaced by the rational upper bound r<3/5 (equivalently 3^5<2^8), giving an exact integer-power version using h<=bit_length(x_0).

## 3. Direct connection to the colored fiber exponent

Let x_0 be fixed and suppose the positive scalar orbit never repeats. Write g(n) for the minimum reachable grammar rule count of its n-step parity prefix. Let

    alpha=limsup_(i->infinity) log_2(x_i)/i.

It lies in [0,r]. For every beta>alpha there exists C>=1 with H_i<=C+beta*i at every i, since the range is bounded by the running maximum and finitely many early values can be absorbed. Applying the argument of (4) with C,beta yields

    C+beta*n <= C*(1+beta)^(g(n)),
    liminf_(n->infinity) g(n)/log_2 n >= 1/log_2(1+alpha),   (5)

with right side interpreted as infinity if alpha=0. Take n to infinity for each fixed beta>alpha, then decrease beta to alpha. In particular, even a subsequence of prefixes with g(n)<=K log_2 n for fixed K>0 implies alpha>=2^(1/K)-1.

By the scalar product identity and distinct-state packing of Critical-growth-distortion.md,

    log_2 x_i = log_2 x_0 + s_i log_2 3 - i + O(log(i+1)),

where s_i counts odd inputs through time i. Thus alpha=limsup_i (s_i log_2 3/i)-1, the excess of the UPPER finite-depth colored fiber exponent over one. If the odd frequency CONVERGES to log_3 2, equivalently the upper and lower fiber exponents are both one, then alpha=0 and

    g(n)/log_2 n -> infinity.                           (6)

This is stronger than the previous logarithmic lower bound, and connects descriptive complexity directly to criticality. Hausdorff dimension one alone only controls the liminf exponent; it does NOT imply alpha=0. A positive limsup is not excluded. We do not use the fixed program that computes Collatz to infer a small reusable grammar (the counterfamily in Grammar-height.md refutes that inference in general).

For a stronger height hypothesis, if x_i<=C(i+1)^A uniformly for constants A>0,C, then (2) gives g(n)=Omega(n/log n). For example, the existing product estimate (4) of Critical-growth-distortion.md implies this whenever the homogeneous multiplier 3^s_i/2^i has a uniform polynomial upper bound. That hypothesis is substantially stronger than alpha=0.

## 4. Low-height visits with no bound on excursions

Let m>=2 be an integer. Select V starts i<=n-m for which x_i lie in one half-open interval of width 2^m. By (1) the length-m parity factors at these starts are pairwise distinct. A grammar's distinct length-m factors are bounded by (g-a)(m-1): descend each occurrence until it crosses a concatenation or a power boundary, as in Grammar-height.md. Each binary rule contributes at most m-1 starting offsets across its join; a power with base length >=m contributes at most m-1 phases, and one with shorter base contributes at most its base length. Terminals contribute none. Hence

    V <= (g-a)(m-1).                                  (7)

If at least cn of the n inputs are at most n^A for fixed A,c>0, take m=ceil(A log_2 n) (at least 2 for large n) and the cell (0,2^m]. At most m-1 starts are lost at the end, and

    g(n) >= a + (cn-m+1)/(m-1) = Omega(n/log n).

The cell written (0,2^m] is half-open in the opposite orientation; its integer diameter is 2^m-1. There is no bound at all on the other states. For a primitive cycle use the grammar for w^2, adding at most one rule, to accommodate wrapping windows; the n original starts are distinct, so (7) holds with g-a+1 and no end loss for m<=n+1. This gives a necessary cycle complexity bound under a low-visit hypothesis, not an unconditional polynomial bound on the maximum or a positive fraction of low visits. The polynomial bound on a cycle minimum does not imply the latter.

## 5. Reproducibility, sources and remaining gap

Run:
    
    node experiments/grammar_copy_budget.js > reproduced.json
    diff -u experiments/grammar_copy_budget_results.json reproduced.json

Executed 1,983 legal segments, 97,541 shortened steps, 41,580 forward and 41,580 reverse copy congruences/range inequalities (6,522 overlapping copies), and 45,435 events in each traversal. Checked 21,040 low-visit instances covering 324,085 selected windows, using only REACHABLE nonterminal rules. Tested the rational-coefficient version of (4) with exact integer powers; for reciprocal budgets sum the integer floors of 2^24/H_i or 2^24/K_i, a conservative dyadic lower approximation rather than a floating-point proof of (2),(3). Every assertion passed. Explicit tests of the two failed reverse/double-charge shortcuts and the nonprimitive exception passed. Max duration 2,048 and max copied length 2,044. The repeated expanding word (1110)^512 has a legal distinct positive lift with six grammar rules and a 2,049-bit seed. It illustrates why (5),(6) concern a FIXED seed and long continuations, not arbitrary finite words with growing seeds.

Classical inputs: Bernstein and Lagarias, *The 3x+1 Conjugacy Map*, Canadian J. Math. 48 (1996), 1154--1169, https://doi.org/10.4153/CJM-1996-060-x ; Navarro, Olivares, Urbina, *Generalized Straight-Line Programs*, https://arxiv.org/abs/2404.07057 ; Navarro, Ochoa, Prezza, *On the Approximation Ratio of Ordered Parsings*, https://arxiv.org/abs/1803.09517 . The common-prefix congruence and substring-complexity bound are standard; novelty of the trajectory-specific copy budgets and exponent inequality is not established.

The earlier CI job 152227164367 (run 49451903350, commit 574747d) was re-read: 1059 jobs and 907 audited declarations passed, lint skipped. No workflow runs were returned for the starting documentation-only head 8974ea0, and the comparison to 574747d contained no Lean/workflow changes. No new Lean verification or manuscript compilation. The critical dimension and complementary rational product are already integrated. Next seek a genuine arithmetic upper bound or a different incompatible observable; a short unrestricted program is insufficient. In particular (6) and (7) remain necessary restrictions, not contradictions. Both scalar problems are still open.
