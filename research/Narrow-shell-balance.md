# Narrow height shells force low parity complexity

15 December 2026. Elementary paper proofs and an effective refinement using the published Matveev estimate. No claim of novelty or kernel verification. Both general scalar problems remain open. This is a deterministic restriction on individual segments, with arbitrary even runs, not an average over seed lifts.

## 1. Balance from a height shell

Use the shortened positive scalar map. Suppose x_0,...,x_n lie in [L,U] for positive integers L<=U. Choose any integer m>=1 with U-L<2^m. For a length-k factor, k<=m, of the parity word let s be its odd count and P its positive correction product. Then

    endpoint/start = (3^s/2^k) P,
    1 <= P <= (1+1/(3L))^k.

For any two such factors of the same length, the ratio of the homogeneous multipliers is at most (U/L)^2*(1+1/(3L))^m. Consequently the strict exact inequality

    U^2 (3L+1)^m < 9 L^2 (3L)^m                         (1)

forces all equal-length factors through length m to differ in odd count by at most one. The length-m factors are therefore at most m+1 in number. Here is an elementary proof of this standard balanced-word complexity fact. Write p(k) for the number of distinct length-k factors. For k<m, there is at most one right-special length-k factor (one with both binary continuations). If two were distinct, take their longest common suffix v. The two different symbols preceding v and the two continuations would give factors 0v0 and 1v1, of length <=k+1<=m and counts differing by two. Thus p(k+1)<=p(k)+1 and p(1)<=2.

If n>=2m+1, there are at least m+2 length-m windows. Two have the same parity word. Their initial integers are congruent modulo 2^m by the classical affine parity code. Their distance is less than 2^m, hence they are the same state. In particular a distinct-state segment satisfying (1) has n<=2m. Overlap is permitted: this uses the same residue congruence as the copy budget, not independence or a repeated projective record.

Standard prior art: Lothaire, *Algebraic Combinatorics on Words*, Proposition 2.1.2, https://ii.uni.wroc.pl/~aje/WordEq2017/papers/Lothaire_Algebraic.pdf ; Terras/Lagarias parity coding, Lagarias 1985 survey https://web.williams.edu/Mathematics/sjmiller/public_html/1/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf . The little right-special argument above is included to avoid relying on a finite-word extension theorem. The shell application has not been established as novel.

## 2. At the exact factor-three boundary

No fixed margin below three is needed for a weaker bound. Suppose U<=3L and choose m=max(1,ceil(log_2(U-L+1))). Put d=ceil(m/3). At most d of the distinct states are below L+d. Set A=L+d. In the remaining contiguous core runs the range is still less than 2^m, and

    (1+1/(3A))^m <= 1/(1-m/(3A+1)) < A/L.

The first inequality follows by Bernoulli applied to (1-1/(3A+1))^m; the second uses m A<=3d A<d(3A+1). Hence (U/A)^2*(1+1/(3A))^m <9 L/A<9. Each core run contains at most 2m+1 states by section 1. There are at most d+1 such runs, including the possibility of an empty core. Therefore

    n+1 <= d+(d+1)(2m+1) < (m+3)^2.                     (2)

In particular every distinct positive segment in [L,3L] has O((log L)^2) states. No excursion outside the shell is allowed in this statement; scattered visits cannot be treated as a contiguous segment.

**Effective logarithmic refinement.** For two visits to the bottom d values at lag 1<=r<=4m+3, with all intermediate states in [L,U], let M=3^s/2^r. The correction bound and the endpoint ratios give

    |M-1| <= (d+r)/L <= (5m+4)/L.

Indeed x_j/x_i lies between L/(L+d) and (L+d)/L, and P^(-1)>=(1-r/(3L+1)) by Bernoulli (a negative lower bound causes no problem). If r/(3L+1)<1, multiplying lower bounds and using L/(L+d)>=1-d/L gives the stated lower estimate; otherwise it is trivial. Always M!=1. For s>0, the real rational-field Matveev estimate used in Effective-prefix-gaps.md, with t=2, A_1=1,A_2=2, B=4m+3, implies

    |M-1| > exp(-10^10*(1+log(4m+3))).

The constant 1.4*30^5*2^4.5*2 is below 10^10; s=0 gives |M-1|>=1/2 directly. Hence, whenever

    (5m+4)/L < exp(-10^10*(1+log(4m+3))),                (3)

at most one bottom state occurs in any 4m+4 consecutive states. Such a block would have a core run of at least ceil((4m+3)/2)=2m+2 states, impossible. Thus n+1<=4m+3. Since m<=log_2 L+2 when U<=3L, (3) holds for all sufficiently large L uniformly in U (use the larger m=ceil(log_2 L)+2). This makes the O(log L) upper bound effective, but the threshold from this crude external logarithmic estimate is enormous. No useful small numerical threshold is claimed. No probabilistic assumption or fixed seed restriction is needed.

For any FIXED ratio R<3 there is even a bound independent of L for large L: modulo one, log_3 x_i differs from the irrational rotation log_3 x_0-i*log_3 2 by an error in [0,i/(3L log 3)]. Choose K so the maximum circular gap of the first K+1 rotation points is strictly less than 1-log_3 R, by irrational rotation density. For large L the error at i<=K is too small for all the ideal points to lie in the arc [log_3 L-K/(3L log 3),log_3(RL)] modulo one, as would be necessary if all actual states lay in the shell. This argument is independent of distinctness. It does not give a bound uniform as R tends to three.

## 3. Cycle consequence and the limit of the method

Suppose a nontrivial primitive positive cycle lies in [L,3L]. Its n input states are distinct. Applying (2) to those n states gives n<(log_2 L+5)^2, since m<=log_2 L+2. Use the published cycle estimates already audited in Ranked-valleys.md: s>=1.375*10^11 odd states from Hercher (JIS 26, 2023, Corollary 29), with Bařina's 2025 verified range through 2^71; and the positive log gap Lambda=n log 2-s log 3>(2s)^(-14) from Simons--de Weger (2005), Lemma 12, using the verified minimum. The exact product on the cycle gives Lambda<=s/(3L). Thus L<2^14*n^15 and

    n < (19+15 log_2 n)^2.

This fails for all n>=2^20: at 2^20 the square is 319^2<2^20, and (19+15 log_2 n)/sqrt(n) decreases for n>=2^20 (differentiate, using ln 2>1/2). In particular the published period bound suffices. Hence every nontrivial positive cycle must have maximum/minimum strictly greater than three. This is a modest conditional corollary of the local shell bound plus the published results, not an exclusion of general cycles and not claimed to improve all existing cycle-range results. The external inputs were not recomputed.

Sources checked in this run: https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html (2023, odd-count statement and linked 2026 corrigendum), https://doi.org/10.1007/s11227-025-07337-0 (2025 verification); the precise Rhin use and dependency were audited in Ranked-valleys.md, not independently rederived here. Matveev's real rational-field statement is cited in Effective-prefix-gaps.md. No novelty claim for the individual logarithmic or combinatorial ingredients.

**Counterfamily to a sublogarithmic uniform bound.** For each n choose the parity word greedily, starting with homogeneous multiplier M_0=1 and choosing an odd bit when M_i<2, even otherwise. All M_i belong to [1,3) and M_i<=3-2^(-n) for i<=n. The unique dyadic parity cylinder has a least nonnegative representative r<2^n. Lift to x=r+n*2^n. Since all M_i>=1 and the correction is positive, every state is at least x. Bernoulli gives each prefix or subwindow correction P<=(1-n/(3x+1))^(-1), with n/(3x+1)<2^(-n)/3. Hence all states are strictly below 3x. On every nonempty subwindow, if its homogeneous multiplier is below 1 then it is <=1-2^(-n), so the actual ratio is strictly below 1; if above 1 the actual ratio is above 1. Equality of homogeneous powers is impossible. Therefore all n+1 states are distinct. The seed has n+O(log n) bits, so the O(log L) scale cannot uniformly be improved to o(log L). This family does not come from a fixed small seed; its range ratios approach three. It cannot be used to infer divergence. The wider shell example 3,5,8,4,2 has parity word 1100 and is unbalanced, showing why balance cannot be asserted for arbitrary ranges.

For a hypothetical divergent trajectory, at any future-record minimum L the trajectory must reach a value above 3L within the bound, since it cannot descend below L thereafter. This is only a restriction on residence time; it does not preclude subsequent returns from above 3L or show that the future-record minima grow rapidly. Such excursions are the remaining obstruction, and counting overlapping shell segments as separate independent constraints is invalid.

## 4. Executed checks

Run node experiments/narrow_shell_balance.js > reproduced.json and diff against experiments/narrow_shell_balance_results.json. The JS function was executed with exact BigInt arithmetic for shell comparisons and state replay. Checked all 8190 nonempty binary words through length 12, with 90114 factor-length checks. Scanned distinct prefixes of seeds 1..8192, capped at 256 steps, all contiguous windows of at least one step with U<=3L, plus 64 periodic segments from 1. Observed 1275457 windows (1275394 distinct), 1275411 satisfying (1), 43379 of those with at least m steps, and 3190313 actual factor-length checks; no unbalanced word through the tested m. Core checks covered 1658153 runs; the periodic input yielded 62 forced-repeat checks. These are window charges, not independent trajectories. No assertion failures. The eight explicit legal lifts of lengths 8 through 1024 had distinct states in [x,3x); the longest had a 1035-bit seed, 1036-bit maximum and range ratio between 2.996934 and 2.996935. The finite scan found no unbalanced U<=3L word through the tested m, including the 46 windows failing the sufficient inequality; this does NOT prove unconditional balance at ratio three. The wider example was checked directly. The experiment does not test the huge logarithmic-form cutoff or an unknown divergent trajectory.

CI checked before work: actual run 49475010441 job 152304345954 at 4943c31 completed 1062 build jobs and audited 986 declarations, lint skipped. No push run on the starting head 97ad257, and comparison had no Lean/workflow edits. This note adds no Lean claims; manuscript source will be updated, not claimed compiled. Both scalar problems open. Next: combine the shell constraint with coherent valley propagation or a disjoint charging scheme for returns from higher shells, and formalize the finite right-special and dyadic collision lemmas.
