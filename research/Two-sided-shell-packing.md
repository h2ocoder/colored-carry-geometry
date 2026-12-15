# Two-sided shell packing and disjoint adaptive height observations

15 December 2026. Elementary paper proof, extending [Shell-excursion-packing.md](Shell-excursion-packing.md). The common floor is removed for windows with a paid number of below-shell endpoints. A single disjoint selection of windows works across height scales. No random parity model, prime independence, or single-even restriction. Neither scalar problem is resolved.

## 1. Paying for the lower excursions

Use the positive shortened map T(x)=x/2 if x is even, (3x+1)/2 otherwise. For an integer L>=1024 put m=bitlength(2L)=ceil(log2(2L+1)), and let 0<=e<=floor(m/8). Consider the m-step window starting at x_0 in [L,3L]. Call an endpoint j in 1,...,m exceptional if x_j lies OUTSIDE [L,3L], on either side. If there are at most e exceptional endpoints, then

    x_j >= L/2^e  (0<=j<=m).

Indeed, for an endpoint below L, take the last preceding state at least L. Every intermediate endpoint is below L and hence exceptional; there are at most e. Each step is at least half its input. The bound also holds for endpoints at or above L.

Let s_j be the prefix odd count and P_j the exact product of the positive corrections (1+1/(3x_i)) over odd inputs before j. Then

    x_j=x_0 * 3^s_j / 2^j * P_j,
    1<=P_j<=B_e=(1+2^e/(3L))^m.

The new floor is essential: for L=1024, the seed 1024 descends to 1 within ten steps and P_11=4/3, violating the old common-floor bound. The window is not a qualifying low-exception window.

We have the strict uniform estimate

    B_e-1 < 2^(-floor(m/2)).                                      (1)

For m>=12, L>=2^(m-2). Put q=2^e. The elementary inequality
m q (2^floor(m/2)+1)<3*2^(m-2)
holds for e=floor(m/8) at m=12,...,19 by exact integer comparisons. Advancing m by eight increases the left side by a factor less than ((m+8)/m)*2*16<=160/3, while the right grows by 256. It holds for all smaller e as well. Since mq<3L, the binomial bound binom(m,k)<=m^k and the infinite geometric series give
B_e-1<=mq/(3L-mq)<2^(-floor(m/2)), proving (1).

## 2. The robust finite capacity

**Theorem.** Among distinct integer starts in [L,3L], at most

    A_m(e)=4(12m+1) sum_(k=0)^e binom(m,k) 2^k                   (2)

have at most e exceptional endpoints, now including both sides of the shell. No assumption on the global minimum or on states outside the window is made.

Proof. For each nonexceptional endpoint the candidate homogeneous height lies in [L/B_e,3L]. Thus at each time j the candidate odd counts s in [0,j] define closed starting-height intervals. At most three intervals meet [L,3L] because candidate multipliers lie in [1/(3B_e),3], an endpoint ratio 9B_e<27. Partition at the at most 6m interval boundaries, retaining singleton cells, then restrict to the initial shell. At most 12m+1 cells remain. On each, all admissible count sets are fixed. Each count set has at most two elements (3B_e<9). If two, they are consecutive and the smaller homogeneous height belongs to [L/B_e,L]. Two ambiguous positions separated by d<=floor(m/2) would force a ratio 3^k/2^d in [1/B_e,B_e] for an integer k>0. The powers differ, so either the ratio or its reciprocal is at least 1+2^-d, contradicting (1). At most two positions are ambiguous in the window.

Given the cell and the k exceptional positions, at each exceptional position specify the next parity bit; at each other position specify its admissible odd count if ambiguous. Starting from count zero these determine the word, with at most 2^(k+2) possibilities (discard inconsistent ones). Sum over exception sets and cells. The classical Terras/Everett parity-cylinder permutation gives at most one start per word since the shell width 2L<2^m. This proves (2), using exactly the earlier cell encoding with the new paid correction. The same proof permits using a larger e for the uniform correction while counting words with a smaller k<=e.

For any N distinct consecutive positive states, let V be the number in [L,3L] and H=N-V (both sides). The previous multiplicity argument now gives

    (e+1)(V-m) <= (e+1)A_m(e)+mH.                               (3)

Indeed at most m low starts lack a full window, at most A_m(e) qualify, and each remaining start charges at least e+1 outside endpoints. Each endpoint belongs to at most m windows. For a primitive cycle one can use cyclic windows and omit the boundary m. This counts multiplicities, not independent observations. No claim for e>m/8 without a new correction argument.

## 3. One multiscale budget, with no double charge

For an integer x>=1280 select its unique dyadic L=2^k, k>=10, with

    5L/4 <= x < 5L/2.

These half-open central bands partition all real heights >=1280. Each is contained in [L,3L]. An endpoint outside that shell has multiplicative distance from x strictly greater than 6/5 (below L gives distance >5/4). The central bands avoid counting a tiny crossing of an arbitrary grid boundary as a substantial displacement.

Fix an integer q>=8, set p=1/q, and let beta=H_2(p)+p. On N distinct states, count V visits in an arbitrary height range [Y,X], with 1280<=Y<=X integral. Write M=bitlength(2X) and

    E_q(M)=sum_(m=12)^M A_m(floor(m/q)).

For each eligible start choose the central band, its horizon m=k+2=bitlength(2L)<=M, and e=floor(m/q). At most M starts are too close to the end. By (2), at most E_q(M) of the other eligible starts have <=e exceptional endpoints: for each m there is a single dyadic shell, and starts are distinct. No assumption on heights outside [Y,X]. Call the remaining starts good.

Greedily choose the earliest good start not covered by a previously chosen block [t,t+m], including both endpoints of the block. All selected blocks are disjoint in absolute time and cover every good start. A good block has >m/q exceptional endpoints; discarding the first floor(m/(2q)) times leaves >m/(2q) endpoints at lag d>m/(2q), d<=m. Each is displaced by a factor >6/5. Since m>=12,

    m/(2q) >= (6/(13q))*(m+1).

If F counts these charged endpoints over selected blocks, then

    F >= (6/(13q))*(V-M-E_q(M)).                                (4)

In particular each endpoint is charged at most once across ALL scales, and no window is reused. Comparisons inside one selected block share their starting state, and no statistical independence or disjointness of those comparisons is claimed. The covered time blocks, not independent probability factors, are the accounting object. A negative right side is simply vacuous.

For a fixed q the elementary entropy estimate from the earlier note gives

    E_q(M) <= 4(12M+1) 2^(beta M)/(1-2^(-beta))
           = O_q(X^beta log X).

All horizons exceed log_2 x, because x<5L/2<4L=2^m. Hence when Y is large, every selected charged comparison has lag d>log_2(Y)/(2q) and d<=M.

**Corollary (mesoscopic height dispersion).** Fix A,c>0. On any N distinct consecutive states, suppose at least cN are <=N^A. Choose a fixed q>=8 so A*(H_2(1/q)+1/q)<1. Set Y=max(1280,ceil(N^(1/2))) and X=floor(N^A). For large N, excluding states below Y loses at most Y distinct visits, so V>=cN-o(N); if the hypotheses are impossible due to distinctness the implication is vacuous. M=O_A(log N) and E_q(M)=o(N). Thus (4) supplies Omega_(A,c)(N) distinct charged endpoints in disjoint adaptive blocks, at lags between (log_2 N)/(4q) and O_A(log N), with multiplicative displacement >6/5. No lower floor or global height cap between low visits is needed.

There is also a fixed-lag consequence, independent of the greedy selection. For each good start count ALL its qualifying long-lag comparisons; there are >m/(2q) >= log_2(Y)/(2q) each. This gives Omega_(A,c)(N log N) distinct (start,lag) pairs. There are only M=O_A(log N) lags, so some single lag d in the same logarithmic range has Omega_(A,c)(N) such pairs. At that fixed lag both start and endpoint time indices are injective, so no endpoint is counted twice. We do NOT multiply separate lag counts as independent savings. This is a paper consequence of the same local bound, not a new probabilistic estimate or a claim about any particular fixed lag chosen in advance.

## 4. Scope and obstruction

The new theorem controls scattered visits both before and after downward excursions, and the adaptive bound has no repeated endpoint charge across scales. For an infinite nonrepeating positive trajectory, it applies to any finite segment satisfying the visit hypothesis; for a primitive positive cycle, apply it to one period with a boundary loss of at most M. It does not force such polynomially low visits, does not force the displacement to be downward, and does not bound the largest excursions. A divergent trajectory growing steadily is compatible with the dispersion requirement. On a cycle, a global zero logarithmic sum at a fixed lag cannot be transferred to a sum over adaptively selected starts. This is a genuine gap, not a cancellation we may assume.

A potential next target is a directional imbalance estimate, perhaps on the cyclic full-lag sum with the exact corrections and an independent restriction on large compensating displacements. Merely summing (3) over shells and treating each as a new independent restriction is invalid. The earlier prime-cancellation and small-seed backlog remains open. The standard parity cylinder (Terras 1976, Everett; also Lagarias, *The 3x+1 problem and its generalizations*, 1985) and entropy counting are prior art. Literature search revisited Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum Math. Pi 10 (2022), e12, https://doi.org/10.1017/fmp.2022.8 : that is a logarithmic-density theorem, not the fixed-orbit implication needed here. Novelty of these specialized capacity and packing bounds has not been established.

## 5. Executed exact tests

Run from the repository root:

    node experiments/two_sided_shell_packing.js > reproduced.json
    diff -u experiments/two_sided_shell_packing_results.json reproduced.json

The BigInt function executed in this run verified 289 integer threshold comparisons (m=12..300), 38 exact powered correction thresholds at floors through 257 bits, 157655 sampled actual windows and 2199 constructed parity-lift windows. Among these, 364 windows qualified, including 216 with a below-floor endpoint and 100 with both kinds of excursion. Checked 16896 exact prefix inequalities and 34 sampled capacity inequalities. Maximum observed ambiguity count was one; no claim that two is impossible. The first down-and-return witness is 2038,1019,1529,2294,1147,1721,2582,1291,1937,2906,1453,2180,1090 at L=1024, m=12, e=1. The older floor estimate was explicitly falsified for the unrestricted descent from 1024. The analytic proof, not the finite tests, covers all heights. The prior rational-cell sweep is not repeated for the new correction; actual prefix counts and ambiguity spacing were checked.

For the disjoint multiscale selection, tested 8979 segments (each internally distinct), 536434 states, 26934 scans with different parameters, 492162 good starts, 51 exceptional-capacity starts, 56480 selected blocks, and 523656 endpoint charges (distinct within each scan, not across scans), with 107736 aggregate packing checks. The script checks relative displacement, lag threshold, endpoint uniqueness, shell capacities, full coverage of good starts and (4). It tests the stronger bound replacing M+E with actual observed short and bad counts. No assertion failures. Some capacity bounds are vacuous at the tested sizes; the small-seed samples do not establish an asymptotic law. The fixed-lag pigeonhole consequence is proved on paper, not separately measured here. The constructed long critical words (up to 512 steps) have growing seeds and are not counterexamples to Collatz.

CI at 4943c31, run 49475010441 job 152304345954, actually reread: 1062 build jobs and 986 declarations audited within the allowlist, lint skipped. The starting branch head bb4ae9c has no push run, and the comparison to 4943c31 showed no Lean/workflow changes. New theorem not kernel-verified. No Lean files edited or manuscript compilation in this run. Both scalar problems remain open.
