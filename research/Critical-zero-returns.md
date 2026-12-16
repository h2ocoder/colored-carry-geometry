# Critical synchronized zero-return blocks: a counterfamily and fixed-seed descent

16 December 2026. Follow-up to [joint sparse clocks](Joint-sparse-clock.md).
Paper proof with exact finite certificates. No new Lean or priority claim.

## 1. A different zero-state question

The previous joint automaton uses shifted coordinates X_i=x_i+1,
counts a_i of even inputs, and D_i=3^a_i X_i-3^a_0 X_0.
Here we seek a NONEMPTY equal-increment return: D=0 initially
with distinct counts a_i, D=0 finally with counts a_i+e, e>0.
The counts do not yet synchronize. Unlike the previous terminal
problem, this permits repetition of the same joint return.

For a parity word w use bit 1 for an EVEN input and 0 for an odd
input. Write

    2^l X_end = 3^(l-e) X_start + A(w).

Its shifted carry A is computed by A->3A on bit 0 and A->A+2^j
on bit 1 at zero-based position j. An integer start and an integer
endpoint satisfying this equation realize the word: reduce modulo
2 to get the first bit, then divide out the first step and induct.
This is the usual affine realization in the shifted coordinate;
see Lagarias (1985), (2.4)--(2.6), and the manuscript.

If b=max a_i and d_i=3^(b-a_i), a zero state has X_i=d_i w.
A collection of return words of equal length l and even count e
preserves these proportions iff A_i=d_i A_base. Indeed whenever
the base word is realized at w (the row a_i=b), all proposed
endpoints are d_i times the base endpoint, hence integers, and
the realization lemma applies. This gives an exact common lift,
not independent choices of row words.

Two explicit positive carries give such returns:

| a | l | e | row words in increasing a order | carries |
|---|---:|---:|---|---|
| (0,1) | 12 | 8 | 101111111000; 111000101111 | 13797; 4599 |
| (0,1,3) | 28 | 12 | 1000110111111000110100000000; 1101000011010010111011000000; 1100001000000000100110111111 | 11714803281; 3904934427; 433881603 |

Each return contracts homogeneously, with R=3^(l-e)/2^l<1.
Both are exact proportional returns, not scalar periodic orbits.
The finite zero search, now with target counts a_i+e' for any
common 1<=e'<=E, exhausts every path with per-row increment <=E.
Prune mergers and remove all-odd self-loops at D=0. The remaining
search terminates: at most rE spending steps, and between them a
nonzero D has only finitely many simultaneous odd moves by v2(D).
Dropping self-loops does not change reachability. It certifies
no positive equal-increment return at E=7 for a=(0,1) or at E=11
for a=(0,1,3). Thus 8 and 12 are the minimum budgets for THESE
specified normalized zero configurations; no all-configuration
threshold or shortest-length claim.

## 2. Fix both endpoint widths at critical even density

Start from x_i=2^b w-2^a_i. The initial b-bit word P_i is
1^a_i 0^(b-a_i), and its shifted endpoint is d_i w. Finish at
any zero boundary with the equal-count terminal suffix S_i
from the previous joint automaton:

    a=(0,1):    S=(1001001,1100000), E0=3, L0=8;
    a=(0,1,3):  S=(1000110111,1101000011,1100001000),
                E0=6, L0=13.

The suffix length is ell=L0-b. It spends E0-a_i evens in row i,
so its homogeneous contribution from d_i w is independent of i.
Its carries are (217,729) and (1121,2145,8289), respectively.
They are congruent modulo 2^ell; hence realizing the base suffix
realizes every row by affine realization. The signed endpoint
gaps relative to row zero are (0,4) and (0,1,7), independent of w.

Let t>=1 be the number of proportional returns, and put

    beta = log_3(3/2) = 1-log_3 2,
    E = E0 + e*t,
    L = floor(E/beta),
    K = L-L0-l*t,
    k_j = floor(jK/t)-floor((j-1)K/t), 1<=j<=t.

Here L is equivalently the largest integer satisfying
3^(L-E)<2^L; E/beta is never integral. K>=0 follows from
H=3^(L0-E0)/2^L0<1 and R<1 at the unpadded length.
Insert k_j simultaneous odd steps BEFORE return j. All-odd
steps preserve the proportions. The complete words are

    P_i (0^k_1 W_i) ... (0^k_t W_i) S_i.

They have length L and precisely E=ceil(beta L) evens, i.e.
the smallest integer even count compatible with strict homogeneous
contraction at this length. Their common multiplier satisfies

    2/3 < lambda=3^(L-E)/2^L < 1.

The base row's entire word after the prelude fixes a single
class of w modulo 2^(L-b). Every other row then realizes its
whole word by the proportional and terminal identities above.
The class admits arbitrarily large positive representatives
with w=0 mod 3 (and any prescribed compatible residue mod any
fixed odd modulus, by CRT). All starts are therefore three-units,
and every subsequent positive state is a three-unit as well.
Initial sorted offsets are (0,1) and (0,6,7); final sorted
offsets are (0,4) and (0,1,7).

Since E=E0+et and e/beta is irrational, the fractional parts
of E/beta are dense. Along a subsequence t->infinity, lambda->1
from below, while E/L->beta. This density statement is about
the deterministic padded clocks, not random Collatz trajectories.

## 3. Uniform real band and fully distinct rows

Let Q_i(u) be the homogeneous multiplier of the first u bits
in the full word. We bound all Q_i(u), uniformly in t, between
positive rational constants c,C. At the end of return j the
multiplier is

    q_i F^(j/t) (3/2)^(floor(jK/t)-jK/t),
    q_i=3^(b-a_i)/2^b, F=R^t(3/2)^K=lambda/H.

Thus F lies in (2/(3H),1/H). Bound F^(j/t) between
lo=min(1,2/(3H)) and hi=max(1,1/H), and the rounding factor
between 2/3 and 1. At the start of a return after its padding
the corresponding multiplier is exactly the end multiplier
divided by R. During padding the multiplier increases. Include
all prefixes of the prelude, return and suffix. If ps,rs,ss
denote their lists of prefix multipliers including 1, lower
bounds are min(ps), (2/3)q_i lo, (2/3)q_i lo min(rs)/R,
(2/3)q_i min(ss)/H. Upper bounds are max(ps),
q_i hi max(rs)/R, q_i max(ss)/H. Taking the minima and maxima
over rows gives the exact checked constants

| rows | c | C | C/c below |
|---:|---:|---:|---:|
| 2 | 64/729 | 524288/6561 | 911 |
| 3 | 16/243 | 17179869184/129140163 | 2021 |

The exact shifted affine recurrence now gives for ANY integer
realization of these words

    Q_i(u) X_i(0) <= X_i(u) <= Q_i(u)(X_i(0)+L/(2c)).       (1)

For the constructed common lifts choose X_min>=L^2/c and
initial width <=X_min/L. The ratio of largest to smallest
UNSHIFTED state over every time and every row is then at most

    (C/c)(1+3/(2L))/(1-1/L^2).

L>=20, so the factor after C/c is at most 430/399. The
entire pair stays in a common multiplicative band of ratio
<1000, and the triple in a band of ratio <2200, independently
of t. These are not claims for much narrower bands. Along the
near-resonant subsequence, (1) also gives x_end/x_start->1
in every row by choosing the indicated large lifts.

In fact all row states may be made mutually distinct, including
comparisons at DIFFERENT times. At time u each shifted state
differs from Q_i(u)*2^b w by at most B=C(2^b+L/(2c)).
At different times u,v, the two Q's are unequal by their
distinct reduced powers-of-two denominators. Their difference
in magnitude is >=2^(-L). Choose 2^b w>2^(L+1) B. Then
different-time states are unequal. At the same time any equality
would persist to the endpoints, whose gaps are nonzero.
All these conditions are obtained by increasing one common CRT
representative. They do not assert that different rows belong
to a single forward orbit, or that any return is exact.

Consequently local equal-clock packing at the CRITICAL density,
even with fixed start AND end widths, nonrepetition, a common
bounded real band, and asymptotically equal relative endpoints,
cannot generally force exclusion of close pairs or triples
when absolute starting height is unrestricted. The sharp
sparse-clock bounds remain true at fixed even budgets.
This negative result does not refute one-orbit constraints,
narrower-band estimates, or a global density argument using them.

## 4. Positive result: every such balanced word with t>=3 drops
on a single distinct orbit

There is a fixed-seed restriction, much stronger than merely
saying the preceding lifts vary. It applies to ANY ONE of the
specified full row words, without assuming the other rows occur.

The padding instructions k_j form a finite mechanical sequence
of slope K/t. For any length h, at most h+1 different factors
occur: their partial sums are floor(m K/t+theta) for
m=0,...,h and a single theta in [0,1); the h possible cuts
partition this interval into at most h+1 pieces. Take
h=floor((t-1)/2). There are t-h+1 factors, more than h+1.
Two equal instruction factors therefore give identical ordinary
parity words of length at least d=h(l+floor(K/t)) at two
different macro-start positions of the same row. If these
states are distinct, their difference is nonzero and divisible
by 2^d by the usual dyadic parity code. There is no need to
assume independent windows, and overlap is allowed.

Writing X0 for the row's shifted starting height, (1) implies

    2^d <= C(X0+L/(2c)),
    X0 >= 2^d/C - L/(2c).                                  (2)

This is exponential in t, since L grows linearly. A fixed
nonrepeating seed cannot realize arbitrarily long such
balanced words. Furthermore combining (1) at u=L and (2)
gives strict descent if

    2^d(1-lambda) > C L/(2c).                              (3)

For BOTH explicit families (3) holds at every t>=3. The
checker verifies it exactly for 3<=t<=512 (only t<=39 is
needed for the proof). For t>=40 use the published general
irrationality bound of Lagarias, Ternary Expansions of Powers
of 2, JLMS 79 (2009), Lemma 2.2(i), Eq. (2.4),
https://arxiv.org/pdf/math/0512006 (preprint page 10 inspected).
It states |log_3 2-p/q| >= 1/(1200 q^14.3) for q>=1.
Here q=L, p=L-E; log(1/lambda)>=ln(3)/(1200 L^13.3).
Since lambda>2/3, 1-lambda>=lambda log(1/lambda)>
1/(1800 L^14). We have C/c<2100, L<=50t and
d>=6(t-2) (both return lengths >=12).
The L bound follows at length 50t since
3^(50-E0-e)>2^50 and 3^(50-e)>2^50.
Thus (3) follows from

    2^(6(t-2)) > 1890000*(50t)^15.

The checker proves this at t=40 by integer powers;
2^6*40^15>41^15 makes the ratio increase thereafter.
No use of a cycle-specific logarithm bound or heuristic.

Hence any actual positive trajectory realizing one of these
full row words with t>=3, with distinct macro-start states,
strictly drops below its own starting value. In particular
such a word cannot start at the minimum of a primitive cycle
if the full window has length at most its period. A full
primitive cycle with this word is excluded. This is a
restricted deterministic statement, not a forced pattern
or a proof that every orbit contains such a window. The
mechanical factor argument is related to the earlier
[mechanical-factor budgets](Mechanical-factor-budgets.md);
the new combination is the exact near-critical zero-return
construction and all-t>=3 drop test.

## 5. Executed checks, limits, next direction

Run python3 experiments/zero_return_critical.py.
[Exact output](../experiments/zero_return_critical_results.txt).
The two dead-budget searches visited 1515 and 248176 states.
139 explicit common CRT lifts; 513992 direct shortened steps;
297379 direct distinct-state insertions for t<=64 (longer
lifts use the exact disjointness inequality); 7245 proportional
boundary checks; 135 mechanical factor checks; 1020 exact drop
tests through 512. All assertions passed on the final run.
Largest replay 16663 steps per row, largest starting height
16689 bits. The triple with 371 return blocks has L=12079,
E=4458, homogeneous defect about 0.000541897 and observed
common band ratio about 1859.67. These displayed decimals
are summaries only; comparisons are exact. The earlier
exploratory carry enumeration through length 23 found only
pairs, not triples; direct joint reachability then found the
28-step triple. A broader search at a=(0,2,4) timed out
after completing budget 12; no conclusion at larger budgets.
The broader searches are not used as proof.

Actual prior GitHub Actions job 152902375217 was reread:
1219 successful build jobs and 1517 declarations audited under
propext, Classical.choice, Quot.sound. Comparison against
bc13ec4d showed no Lean/workflow changes at the starting
head c684f13e; no push workflow was returned for that head.
Local lean/lake unavailable and direct Git DNS failed; the
connector commits are confined to research/su3-weight-lattice.
The script and results blobs match their executed local files.
No new kernel verification or manuscript modification. The
critical dimension and complementary product remain intact.

The main forcing gap is sharper now: near-critical same-count
packing alone is insufficient for small fixed clusters even
with a bounded (large) real band. Focus on a SINGLE orbit:
if several of its states meet a joint zero configuration,
their shifted values share exactly the same prime-to-six
part (proportions are powers of three). This is a concrete
source of repeated prime incidences, but the common part may
be small and the intervening time arcs are unconstrained.
Combine the shared-prime budget with coherent valleys, or
derive a narrow-band/restricted-zero theorem forcing short
mechanical return patterns on actual low states. Neither
general cycle exclusion nor divergence is established.
