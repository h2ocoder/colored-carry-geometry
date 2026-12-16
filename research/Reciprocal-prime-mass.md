# Reciprocal-weighted prime mass and coherent closure-supporting arcs

16 December 2026. Follow-up to [Ordinary-time prime spacing](Ordinary-time-prime-spacing.md), [Peak clock amortization](Peak-clock-amortization.md), and [coherent valley windows](Valley-windows.md). Elementary paper proof; no new S-unit or independence assumption. The point is to control the actual logarithmic correction budget even when rare long odd runs occupy a large fraction of ordinary time. No priority claim.

## 1. Charge a whole odd group at most once

Use the shortened positive integer map T, X_i=x_i+1, and a genuine segment of n input states with floor m>=1 (not necessarily attained). Write H=floor(log2(m+1))>=1, ell=log2(3), and s for its odd count. Define

    w_i = m log(1+1/(3x_i)) if x_i is odd, else 0.

On each maximal group connected by odd-input steps (including its terminal even state, if observed), the sum of w_i is at most m/v<=1, where v is the first odd input of the group. Indeed, its odd states grow at least geometrically by 3/2, so their reciprocal sum is <3/v. Equivalently the exact logarithmic correction on d odd steps v->z telescopes to log[(1+1/v)/(1+1/z)]. This is the classical reciprocal estimate, e.g. Hercher (2023), Remark 7, p.4, https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.pdf (page image inspected). No external cycle bound needed. Each w_i<=1/3.

For any prime p, even one selected after observing the trajectory, write

    a_(p,i) = v_p(X_i) log_2(p) / log_2(X_i),    0<=a_(p,i)<=1.

Fix 0<delta<=1 and retain groups containing a marked odd input a_(p,i)>=delta. Select the last such input in each retained group. Distinct selected groups have an even input between their representatives. The exact shifted carry bound from Ordinary-time-prime-spacing gives consecutive representative gaps

    gap > delta H/(ell+delta).

The gaps are disjoint, so the number of retained groups is at most

    b + n(ell/delta+1)/H,                         (1)

where b=1 for a finite path, and b=0 for a cycle (include the cyclic final gap, even if there is just one selected group). The same argument applies to marks of terminal even states alone. No distinctness, height cap, or fixed upper bound on p is needed. Positive cycles have at least one even input.

By the per-group weight bound,

    sum_(i: a_(p,i)>=delta) w_i <= b+n(ell/delta+1)/H.   (2)

Crucially the right side does not contain the length of any odd run. This is how we avoid transferring peak-index density to ordinary-time density.

## 2. Explicit adaptive-prime budget

Put J=max(1,ceil(log2 H)), Q=2^J. For any a in [0,1], dyadic upper integration gives

    a <= 1/Q + sum_(j=1)^J 2^(-j) 1_(a>=2^(-j)).

Multiply by w_i and sum. Each term on the right uses (2) with delta=2^(-j), and sum_i w_i<=s/3. Therefore

    sum_i w_i a_(p,i)
      <= b(1-1/Q) + (n/H)(ell J+1-1/Q) + s/(3Q)
      <= b + (n/H)(ell J+4/3).                    (3)

Let S be ANY finite set of k distinct primes, chosen even after the whole segment is seen. Let R_S(X) be the factor of X supported outside S and F_S(X)=1-log R_S(X)/log X. The exact prime factorization gives F_S(X_i)=sum_(p in S) a_(p,i), without counting any exponent twice. Sum (3):

    sum_i w_i F_S(X_i) <= k [b + (n/H)(ell J+4/3)].       (4)

This is uniform in the sizes and choices of primes. In particular the normalized sum divided by n tends to zero when m->infinity, k=o(H/log H), and for open segments also k=o(n). For a fixed prime alphabet no growing-dimensional number-theoretic constant is hidden here.

A sharper bound for a fixed poor threshold 0<=theta<1 follows by marking at delta=(1-theta)/k: if R_S(X_i)<=X_i^theta, at least one prime in S has a_(p,i)>=delta. Using (2) and a union bound on actual odd inputs,

    sum_(poor i) w_i <= k[b+n(ell*k/(1-theta)+1)/H].      (5)

Alternatively (4) divided by 1-theta also bounds this sum, and is better at large k. For fixed k, (5) is O(n/H+k) without the extra logarithm. The identical group count bounds the number of poor terminal even inputs.

For even inputs without reciprocal weighting, at most one terminal even input belongs to any group, so (2) holds with weight 1 at even inputs and 0 elsewhere. The same dyadic integration, now using total weight <=n, proves

    sum_(even i) F_S(X_i) <= k[b+(n/H)(ell J+2)].          (6)

This extends the preceding fixed-alphabet ordinary-time result to an adaptive alphabet of size o(H/log H). For any high positive cycle, the even count exceeds (1-log_3 2)n. If all shifted even states were supported on S then (6) forces k >= (1-log_3 2) H/(ell J+2). This is a height-dependent explicit necessary condition, not an improvement claim over all previous rank theorems.

## 3. Implications for cycle closure and bounded-clock synchrony

For a positive cycle of n steps and minimum m, write

    Lambda = n log 2 - s log 3 = sum_(odd i) log(1+1/(3x_i)),
    B = m Lambda/n > 0.

Equation (4), now b=0, says the Lambda-weighted mean of F_S is at most

    k (ell J+4/3)/(H B).                           (7)

In particular any subset carrying fraction rho of Lambda and supported wholly on S needs k >= rho B H/(ell J+4/3). This holds for adaptive S. If B is bounded below along high cycles, essentially all logarithmic mass supporting closure lies outside every alphabet of size o(H/log H). WITHOUT a lower bound on B, (7) need not tend to zero; we only have the absolute normalization n/m. The same distinction is essential for fixed divergent tails.

If P is the ordinary-time fraction of poor ODD inputs, (5) and w_i<=1/3 give

    B <= (s/n-P)/3 + k(ell*k/(1-theta)+1)/H.       (8)

Thus poor odd inputs may occupy large time but cannot provide a comparable normalized correction. For fixed S, theta, the error tends to zero as m grows. This is an explicit density-versus-closure tradeoff, not a lower bound on B.

There is a coherent arc consequence more useful for synchronization. Partition the cycle into complete peak arcs: h>=1 even steps followed by d>=1 odd steps, starting at an even peak X-1, passing through an odd valley v and ending at the next even peak Y-1. Each arc's correction is <=1/v; its normalized correction <=m/v<=1. There are at most n/2 arcs. Fix A>=1, integer D>=3, S containing 2,3, theta<1, and let G count arcs satisfying ALL of:

* valley v<=A*m;
* full clock h+d<D;
* both shifted peaks have R_S(Z)>Z^theta.

Arcs with high valley contribute at most n/(2A) to m Lambda. Arcs of length >=D contribute at most n/D, since the complete arcs are disjoint and each normalized correction <=1. Every poor peak can spoil at most two arcs. By the terminal even version of (1) and the pigeonhole threshold, their total normalized correction is at most 2k n(ell*k/(1-theta)+1)/H. Thus

    G/n >= B - 1/(2A) - 1/D - 2k(ell*k/(1-theta)+1)/H.     (9)

No independence or double charging of the same correction is assumed: this is an upper bound on a union of rejected arcs, and every good arc has weight <=1. Every good arc has all states in [m,2^D(A*m+1)], with its valley also rough because R_S(v+1)=R_S(Y) during the odd run and Y>=v+1. If B has a positive uniform lower bound, choose A,D large enough and then m sufficiently large; linearly many actual bounded-clock rough arcs exist in this fixed multiplicative band. There are at most (D-1)(D-2)/2 possible clocks (h,d), so some clock contains linearly many actual distinct phase rows of a primitive cycle. The dyadic and ternary spacing of those rows can then be applied jointly. This does NOT force fixed-width triples: the band width is of order m, which may be much larger than n. Nor does this show B is bounded below. It gives a concrete, fully coherent sufficient input for the earlier synchronization approach, rather than assuming repeated clock templates.

## 4. Limits and counterchecks

A single genuine long smooth odd run can dominate ordinary time even with a true incoming peak. For every odd d>=3 put v=2^d-1, x=2v. Then x is an even peak with positive odd predecessor (2x-1)/3. The next state is v, followed by d odd steps ending at 3^d-1. All d+1 shifted values from v through that peak are supported on {2,3}. In the d+2 observed input states, m=v and the normalized correction across all odd inputs is <=1; its time average is <=1/(d+2). The smooth time fraction is at least (d+1)/(d+2). Seeds vary; no fixed divergent orbit or closure established.

The log H factor in (3) cannot simply be discarded using only the threshold spacing information. Synthetic cyclic weights with H=2^J and n=H, a_i=2^v2(i)/H for i=1..H, have every dyadic threshold delta=2^k/H spaced exactly H delta apart. They satisfy the abstract spacing inequality, but sum a_i=1+J/2. Taking equal weight 1/3 preserves the group-capacity condition and gives mean (1+J/2)/(3H). These are not asserted to be realizable Collatz valuations; they identify the missing extra dynamical constraint for a sharper universal bound.

## 5. Execution and verification

[Exact checker](../experiments/reciprocal_prime_mass.js), [observed output](../experiments/reciprocal_prime_mass_results.json). Executed in V8 with BigInt before committing, 2200 small starts, 80 deterministic 192-bit starts, nine incoming-peak smooth-run witnesses through d=1025, and one repeated trivial-cycle test. 2290 paths, 138754 states, 69848 group-weight checks, 14135 prime layers and weighted layer checks, 35956 gaps, 11450 weighted mass checks, 2290 poor aggregate checks. Each path chooses its five primes after seeing the actual states, by frequency from a pool of fifteen. For computation replace ell by 8/5 (3^5<2^8), and bound m log(1+1/(3x)) by m/(3x); round those rational weights upward on a 2^48 grid with explicit error at most one unit per odd input. All assertions passed. No evaluation of logarithms or inferred asymptotics. The analytic arc-count corollary (9), synthetic example and even version (6) are paper arguments, not claims of additional executed tests. The cyclic test uses the known trivial orbit only.

Actual CI job 152902375217 logs (15 December 2026) fetched: build completed successfully (1219 jobs), 1517 declarations audited under [propext, Classical.choice, Quot.sound]. Starting head fa255c7b7b551a81b24b558c570daaf593021ba2 returned no push runs; compare to bc13ec4d showed no Lean/workflow changes. Local lean/lake absent; git ls-remote failed DNS. No new Lean verification or manuscript edits; critical dimension and complementary product remain untouched. Both scalar problems remain open. Next seek independent lower bound on B or a way to use the coherent arcs of (9) at widths growing with m; alternatively exploit the full integer closure to rule out the low-B regime instead of assuming it away.
