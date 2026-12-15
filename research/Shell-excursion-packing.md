# Packing low visits with high excursions

15 December 2026. Elementary paper proof and exact finite checks. Extends [Narrow-shell-balance.md](Narrow-shell-balance.md) to scattered visits, under a common lower floor. It does not assume single-even runs or stochastic parity. Neither general scalar problem is resolved.

## 1. A finite count of eligible starts

Use the shortened positive scalar map. Fix an integer L>=1024, put m=bitlength(2L)=ceil(log2(2L+1)), and let B=(1+1/(3L))^m. A window starts in [L,3L], has m steps, and all its m+1 states are >=L. Call endpoint j exceptional if x_j>3L, for 1<=j<=m. For 0<=e<=m, the number of distinct integer starts for such windows with at most e exceptional endpoints is at most

    A_m(e)=4(12m+1) sum_(k=0)^e binom(m,k) 2^k.             (1)

This counts starts, not arbitrary windows from repeated starts, and holds over all positive integer trajectories together.

Write s_j for the prefix odd count. If x_j lies in the shell then the exact positive correction product gives

    x_j=x_0 (3^s_j/2^j) P_j,   1<=P_j<=B,
    L/B <= x_0 3^s_j/2^j <=3L.                             (2)

For each j and each candidate integer s in [0,j], define the closed admissibility interval for the real starting height x_0 by (2). Only at most three such intervals can intersect [L,3L]: their homogeneous multipliers belong to [1/(3B),3], whose endpoint ratio is 9B<27. Partition the real line at the endpoints of all these intervals, including singleton boundary cells. There are at most 12m+1 cells; restricting to [L,3L] does not increase the count. On each cell the admissible prefix counts at each j are fixed.

We have the elementary strict bound B<1+2^(-floor(m/2)). Indeed L>=2^(m-2) and m>=12. Bernoulli gives B-1<=m/(3L+1-m). The inequality m(2^floor(m/2)+1)<3*2^(m-2)+1 holds at m=12,13 by direct calculation, and propagates by increments of two: the left grows by a factor less than 2(m+2)/m<4, and one may use the slightly stronger inequality with the +1 omitted on the right, which also holds at both bases. This establishes the claimed strict bound.

There are at most two admissible prefix counts at a given j, because 3B<9. If there are two, they are consecutive, and for the smaller count s, x_0 3^s/2^j is in [L/B,L]. If another position j+d is ambiguous, the ratio of the two smaller homogeneous heights is 3^k/2^d in [1/B,B]. For 1<=d<=floor(m/2), k<=0 is impossible since B<2. For k>0 the two integer powers are unequal. If 3^k>2^d, the ratio is >=1+2^-d; if 3^k<2^d, the reciprocal is >=1+1/(2^d-1)>1+2^-d. Both contradict the strict bound on B. Thus ambiguous indices are separated by more than floor(m/2), and at most two occur among 1,...,m.

Fix a cell and a set of k<=e exceptional endpoints. Starting from s_0=0, proceed chronologically: at an exceptional endpoint specify the next parity bit (two choices); at a nonexceptional endpoint choose the admissible prefix count, with at most two choices at each of the at most two ambiguous positions. Impossible transitions are simply discarded. This specifies the entire parity word, at a cost of at most 2^(k+2) possibilities. Summing over sets and cells proves the word count (1). The parity cylinder has a unique residue modulo 2^m by Terras/Everett parity coding, so each word has at most one integer start in [L,3L], of width 2L<2^m. This proves (1). The cell encoding is a union bound, not an assumption of independence. It may overcount substantially.

Prior art: the parity residue permutation is classical, see Lagarias, *The 3x+1 problem and its generalizations*, Amer. Math. Monthly 92 (1985), Theorem B, https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf ; the rotation and balanced-word ideas are also used in Narrow-shell-balance.md. Search in this run found related coefficient-stopping-time and Sturmian work (Niu, arXiv:2605.13886, and https://rstation.ai/r/collatz/posts/59); no priority or exhaustive literature claim. The packing statement is not merely the standard parity permutation, because the admissible word list is restricted by the real floor and excursion budget.

## 2. Charge each exceptional endpoint by its actual multiplicity

Take a segment of N distinct positive states, all >=L. Write V for its visits in [L,3L] and H=N-V for visits above 3L. At most m low starts are too close to the end for a full window. Among the other low starts, at most A_m(e) have <=e exceptional endpoints by (1). Every remaining start charges at least e+1 high endpoints. Each high endpoint belongs to at most m such windows (it is a later state, not the starting state). Therefore

    (e+1)(V-m) <= (e+1) A_m(e) + m H.                    (3)

Equivalently H >= (e+1)/(m+e+1) * (N-m-A_m(e)). For a primitive cycle of length N use cyclic windows; no end correction is needed, and (3) holds with V replacing V-m. The multiplicity is at most m even when a cyclic window traverses multiple periods, counting occurrences. The starts are distinct. No overlap is treated as independent.

For fixed e the capacity A_m(e)=O_e(m^(e+1)). For 0<p<=1/2 and e=floor(pm), binomial entropy gives

    A_m(e) <= 4(12m+1) 2^(m(H_2(p)+p)),

where H_2 is binary entropy. Proof: sum_(k<=pm) binom(m,k)<=2^(m H_2(p)) by weighting with Bernoulli p, for which the per-word probability on this lower tail is >=2^(-m H_2(p)); also 2^k<=2^(pm). Thus if N dominates L^(H_2(p)+p) log L, a fraction at least p/(1+p)-o(1) of states must be above 3L. This remains valid with arbitrary upper excursions; the common lower floor is essential. For a hypothetical divergent orbit one can use a future-record minimum L, but (3) does not force it to return to the shell and says nothing about its visits below a chosen floor before that minimum.

## 3. An explicit necessary distribution for primitive cycles

Use the already source-audited external estimates in Ranked-valleys.md and Narrow-shell-balance.md: a nontrivial primitive positive cycle has odd count s>1.375*10^11, using the published verification range, and Lambda=N ln2-s ln3>(2s)^(-14) (Simons--de Weger, Lemma 12, using Rhin and a verified lower bound for the minimum). Hence N>=2^36 and, by the exact cycle correction product Lambda<=s/(3L), L<2^14 N^15. The verified minimum also gives L>=1024. These external results are used as inputs, not recomputed.

Set p=1/512 and e=floor(m/512). Since -ln(1-p)<p/(1-p) and ln2>1/2,

    H_2(p)+p < (9+2+1)/512=3/128.

Let t=ceil(log2 N)>=36. Then m<=16+15t and N>=2^(t-1). We have

    A_m(e)/N <= 8(193+180t) 2^(48/128) 2^(-83t/128)
              < 16(193+180t) 2^(-t/2) < 1/2.

The last expression is below 1/2 at t=36 (16*6673<2^17) and decreases thereafter since successive linear factors grow by a ratio less than sqrt(2). From cyclic (3), using e+1>m/512, we obtain the concrete necessary condition

    H > N/1026.                                           (4)

So more than one in 1026 input states of any nontrivial primitive positive cycle must exceed three times its minimum, conditional on the published bounds. This is a distribution restriction, not a new cycle-length exclusion or a proof of no cycles. The numerical constant is deliberately conservative. No assumption of a uniformly distributed phase or odd frequency is used. In particular (4) is stronger than merely requiring at least one state outside the shell, though it may be much weaker than other cycle statistics.

## 4. Exact checks, failures and limits

Run from repository root:

    node experiments/shell_excursion_packing.js > reproduced.json
    diff -u experiments/shell_excursion_packing_results.json reproduced.json

The final executed BigInt script checked the strict threshold on 61 floors up to 257 bits, 5157 real-cell rational probes (endpoint or midpoint), and 165659 candidate-position checks; maximum observed ambiguity count was one, not a proof that two is impossible. It checked 102056 integer start windows, 13468 surviving the lower floor, 171347 exact prefix count inclusions/range checks and 10013 with a return after a high state. All surviving windows in this sample had at least one high endpoint. A first pass used an even stride for large floors, biasing the scan toward even starts (some floors showed zero survivors); corrected to an odd stride and reran. The sampled counts are not density estimates. No final assertion failure.

On distinct prefixes from seeds 1024..16383, partitioned separately at three floors, checked 11250 maximal floor segments of sufficient length, with 21868 eligible low starts and 215277 high-endpoint window charges; 155204 instances of (3) for different e passed. These are repeated charges across floor choices and not independent data. The finite maximum low fraction was 941/1000 rounded down, consistent with excursions. The exact finite check for the cycle capacity covered 221 integer t values (36..256), bounding the fractional exponential by a rounded-up integer power. The analytic inequality, not these tests, covers all t. A real return example is 1055,1583,2375,3563,5345,8018,4009,6014,3007 at floor 1024, with 3007 inside the shell after several high states. It illustrates why an argument counting only contiguous shell residence cannot control scattered visits.

CI at 4943c31, run 49475010441 job 152304345954, actually re-read: 1062 build jobs, 986 declarations in the axiom audit, lint skipped. No push run on the starting documentation-only head 18f85c3; no Lean/workflow diff against 4943c31. This proof is not kernel verified; no manuscript compilation in this run. Both general scalar problems remain open. Next try an analogous bound with a paid cost for below-floor excursions (which can invalidate the uniform correction bound), or combine several scales with a single charge per transition rather than summing (3) as if independent.
