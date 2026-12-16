# Rank-gap resets in synchronized integer clocks

15 December 2026. Paper proof plus exact finite certificates.
Follow-up to [Short-clock order](Short-clock-order.md) and
[Block clocks](Block-clock.md). The elementary affine parity lift is
classical: Lagarias, *The 3x+1 problem and its generalizations* (1985),
p. 7, equations (2.4)-(2.6) and Theorem B (actual page inspected),
https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf .
No novelty or kernel-verification claim.

## 1. Exact adjacency classification

Use shortened T and the length-l odd count s. Call a clock allowed
if l<=6, s<=1, or e=l-s<=2. This includes all sufficient good fibers
in the preceding note: for s,e>=3 the stated carry inequality cannot
hold, and for s=2,e>=4 it cannot hold either. Indeed its rearrangement
is (2/3)^s > (2^e-2)/(2^(e+1)-1), whose right side increases with e.
The previous order theorem says all allowed clocks are nondecreasing
except (6,2), whose only inversions on three-unit starts are x,x+1
with x=112 mod 192.

Consider adjacent positive integer starts x,x+1, both coprime to 3,
having the same allowed clock and distinct outputs. The following
table is COMPLETE; m denotes the smaller output. In each row
x=a+3*2^l*j with integer j>=0, and m=m0+3^(s+1)*j. The sign in
the last column is T^l(x+1)-T^l(x), not just its magnitude.

| l | s | a | m0 | signed gap |
|---|---|---|---|---|
| 2 | 1 | 1 | 1 | 1 |
| 4 | 2 | 1 | 1 | 1 |
| 5 | 2 | 67 | 19 | 1 |
| 6 | 3 | 1 | 1 | 1 |
| 6 | 2 | 112 | 16 | -1 |
| 6 | 4 | 187 | 238 | 4 |
| 7 | 5 | 379 | 722 | 6 |
| 8 | 6 | 763 | 2177 | 9 |

For l<=8 this is a finite certificate: directly iterate x=1 mod 3
in [0,3*2^l), keep equal counts and nonidentical outputs, then use
T^l(x+3*2^l*j)=T^l(x)+3^(s+1)*j. This lift is exact on each parity
class. The checker independently re-enumerates all short inversions
using the carry diameter H=(2^(l-s)-1)(3^s-2^s) and H>=2^l+3^s*d
for an inversion at input separation d.

For s=0 and l>=1 adjacent starts cannot have the same all-even word.
For s=1, write 2^l T^l(x)=3x+2^i with i the sole odd position.
When x is even and x+1 odd, the output difference is at most
2/2^l. When x is odd and x+1 even, it is at most
(2+2^(l-1))/2^l, strictly less than one for l>=3. Monotonicity of
this count fiber (previous note) therefore forces a merge if
l>=3. Only (2,1) can preserve adjacency without merging.

For ALL l>=9 with at most two evens in each path, the first nine
steps already give the following complete finite table of survivors.
The two even counts and outputs refer only to those first nine steps;
a is x mod 512 (no three-unit restriction here).

| a | even counts | outputs at a,a+1 |
|---|---|---|
| 54 | 2,2 | 242,242 |
| 206 | 2,2 | 890,890 |
| 254 | 2,1 | 1093,3280 |
| 318 | 2,2 | 1367,1367 |
| 338 | 2,2 | 1457,1457 |
| 382 | 2,2 | 1640,1640 |
| 478 | 2,2 | 2051,2051 |
| 508 | 2,2 | 2186,2186 |
| 509 | 2,1 | 2186,6560 |
| 510 | 1,0 | 6560,19682 |

The seven equal-count rows merge for every dyadic lift, since their
output affine slopes agree. In the other three rows put X=lower-input
path's current state+1 and Y=upper-input path's current state+1.
The exact lift gives Y=3X-1 for a=254 and Y=3X for a=509,510.
The shifted odd rule is X->3X/2 and the shifted even rule is
X->(X+1)/2.

If Y=3X, the two unshifted parities are identical, so simultaneous
odd steps retain the relation. A simultaneous even changes it to
Y'=3X'-1. At a=509 the first path has already used both evens and
the second only one: it cannot catch up before exceeding the budget.
At a=510 the first simultaneous even gives the same budget pattern
as a=254, namely (2,1) and Y=3X-1. With this relation, the next
first-path step must be odd (its evens are exhausted); the other
step is even and its shifted output equals the first's shifted
output, so they merge. If instead the first path is even it exceeds
the budget. Stopping before any catch-up leaves unequal counts.
Thus no nonmerged adjacent equal-count pair exists at l>=9 with
e<=2. This is an all-length proof, not extrapolation from the scan.

The last three rows of the first table are the ONLY allowed clocks
that can grow an adjacent pair into a nonadjacent pair. Call them
growth resets R={(6,4),(7,5),(8,6)}.

## 2. A reverse ternary separation theorem

A count fiber with exactly two even steps and s>=3 odd steps has
NO adjacent integer outputs (not just no adjacent outputs from
adjacent starts). To prove this, put Y=output+1 and r=3/2 interpreted
as a residue modulo 3^s, which is legitimate since 2 is a unit.
If the two even steps have respectively u,v odd steps remaining,
u>=v>=0, the shifted affine equation gives

    4Y = r^u+2r^v mod 3^s.

Every output with s>0 is coprime to three. If two outputs are adjacent,
the smaller is 1 mod 3, hence its shifted value Y is 2 mod 3 and the
larger shifted value is 0 mod 3. Reducing the formula mod 3 forces
v=0,u>=1 for the smaller. For the larger either u'=v'=0 or v'>=1.

In the first case the difference equation is r^u+3=0 mod 3^s.
Modulo 9 it requires u=1, but r+3=9/2 is nonzero modulo 27.
In the second case it is r^u'+2r^v'-r^u-6=0 mod 3^s.
Modulo 9, r=6 and all powers >=2 vanish; checking the three
possibilities u'=v'=1, v'=1<u', or v'>=2 forces only
u=v'=1,u'>=2. The remaining expression is r^u'-9/2,
nonzero mod 27 whether u'=2 or u'>=3. Contradiction for s>=3.

With one even and s>=2 the analogous equation is 2Y=r^u mod 3^s.
An adjacent pair would require the lower u=0 and upper r^u'=3
mod 3^s with u'>=1, impossible already modulo 9. With zero evens
and s>=1 the outputs all have shifted residue 0 modulo 3^s.
These reverse facts hold irrespective of l and of input size.

In particular every growth reset outputs a set with no adjacent
states at all. A longer sparse clock can also erase adjacency in
its output, but cannot accept a nonmerged adjacent pair in the
first place. This is a genuinely restrictive reverse compatibility
condition when aligned on actual integer states.

## 3. Deterministic rank-boundary obstruction in a primitive cycle

Consider r>=2 repeats of a common template of b allowed clocks
(l_h,s_h) on a hypothetical primitive NONTRIVIAL positive integer
cycle, without assuming the internal words repeat. Let X_h be the
r distinct phase states in sorted order, with X_b=X_0 as sets.
Every state is a three-unit and >2. Define boundary j (1<=j<r)
to be adjacent when consecutive sorted states differ by one.
The adjacent boundaries form a matching: two such boundaries
cannot share a rank, since three consecutive integers include
a multiple of three.

An allowed phase is rank preserving except possibly disjoint
adjacent swaps at (6,2). If its input boundary j is adjacent,
the two corresponding outputs occupy those SAME two ranks
(up to their own possible swap): no other swap can involve
either of the two ranks. By the table, unless the phase is in R,
this adjacency persists and the lower value strictly decreases.
At a growth reset every adjacent boundary grows to its specified
gap 4,6 or 9 and the ENTIRE output phase has no adjacent states,
by Section 2. No merging is possible in a primitive cycle.

Every rank boundary must be swapped at least once, since the
composition of rank maps advances copies in a single r-cycle.
If a boundary is swapped, follow it forward: until a growth
reset it stays adjacent, with strictly decreasing lower value.
If no reset occurs, it cannot return to the original phase.
Hence a reset is necessary. Cut the circular template just
after each reset. Between resets the set of adjacent boundaries
is monotonically increasing, and every swapped boundary persists
until the next reset. The product of swaps in one such interval
is a single matching of adjacent transpositions (count each
boundary modulo two). Its support is a subset of the adjacency
matching entering the closing reset.

Let G_h count adjacent boundaries entering a growth reset,
and zero otherwise; W_h=max X_h-min X_h. Necessarily

    sum_h G_h >= r-1,
    G_h <= floor(r/2).

Indeed each boundary must occur in an effective matching at
least once (otherwise it separates an invariant initial rank
segment), and every such occurrence is charged once to its
closing reset. No product of marginal probabilities is used.
For G_h>0 at a reset of clock (l,s) with output gap d in {4,6,9},
the table gives the additional simultaneous width bounds

    W_h >= (G_h-1)*3*2^l+1,
    W_(h+1) >= (G_h-1)*3^(s+1)+d.

Thus r>=3 requires >=2 reset phases as well as >=2 inversion
phases. If exactly two reset phases occur, their entering
adjacency matchings must be the two alternating matchings of
the rank path, with every boundary occurring in exactly one.
Proof: their union covers all r-1 boundaries, and a shared
edge would block both of its neighboring edges from either
matching (at an endpoint there is still a neighbor since r>=3).
A two-coloring of the connected rank path by matchings is
necessarily alternating. Each boundary must then have odd
swap parity in its unique interval, or it could not be crossed
effectively at all. The overall rank permutation is therefore
the product of these two alternating matchings.

Every interval with nonempty effective swaps must contain an
adjacency-creation phase before its first inversion: it begins
with no adjacencies and inversion itself requires adjacency in
its INPUT. Such creation and inversion phases are distinct,
and neither is the closing reset. For r>=3, at least two
intervals have effective swaps, so at least SIX blocks are
required in the repeated template (three for r=2). In particular
we exclude all repeated allowed-clock templates without a
growth reset, EVEN if (6,2) occurs arbitrarily many times.
For templates of blocks <=6 only (6,4) can serve as a reset.

This is an integer-order and shared-rank obstruction, not
a proof that arbitrary parity words admit such templates.
A primitive cycle with a nonrepeating count skeleton or with
additional nonmonotone clocks can evade it.

## 4. Fixed-pair open-path consequence and barrier

Take two three-unit positive states on the same or different
paths, with a common allowed-clock list and nonmerged outputs.
If they begin adjacent, and no growth reset intervenes, they
stay adjacent at the block boundaries. For the minimum m_i of
the two, every non-growing row of the table satisfies

    2^l*(m_next-1) <= 3^s*(m_i-1),   2s<=l.

Thus after N shortened steps (complete matched blocks),

    4^N*(m_end-1)^2 <= 3^N*(m_start-1)^2.

If neither trajectory enters the trivial cycle, m_end>=4,
so N<=log((m_start-1)/3)/log(2/sqrt(3)). This bounds a
synchronized adjacency episode on a FIXED pair of starts.
A lagged comparison on a single hypothetical divergent orbit
would need a growth reset within this budget, if the same
allowed-clock synchronization continues. It does not force
the initial adjacency or future synchronized clocks.

There is no uniform length bound independent of the initial
height. More specifically arbitrary finite strings of consecutive
six-step inversions are compatible with actual integer pairs.
At inversion class x=112+192t the lower output is
(9x+16)/64=16+27t. If k inversion blocks have been constructed,
increasing the initial x by 3*64^k*j preserves all first k
input classes and increases the kth lower output by 3*9^k*j.
This increment has gcd 3 with 192, so some j in [0,64)
makes the kth lower output 112 mod 192 again. Induct to
arbitrarily large k. The seed changes with k. The example
for k=3 starts at 743536, ends at lower value 2068; it
certifies a finite compatible PAIR, not a single closed orbit.
The contraction inequality forces the initial seed to grow.

## 5. Executed checks, limitations and priorities

[Rank-gap checker](../experiments/rank_gap_resets.js) and
[observed output](../experiments/rank_gap_resets_results.json):
510 three-unit adjacency residue rows, 512 nine-step rows
(10 survivors), 70 short inversion candidates, 72 exact lift
checks (including >127-bit shifts), 49 reset residue checks,
125542 independent sparse-word rows through length 90,
4634 sampled local distinct-image phase sets, 12058820 state
pairs, 12609 adjacent-boundary checks, 1073 reset growths,
129 rank swaps and 20 explicit contraction checks. All passed.
The phase sets are not a sample of actual cycles, and the seeded
generator is not a statistical claim.

[Independent ternary and CRT checker](../experiments/sparse_clock_adjacency.js)
and [output](../experiments/sparse_clock_adjacency_results.json):
161696 symbolic residue rows, 157032 separation comparisons
through s=96, and 8256 directly replayed inversion blocks across
128 witnesses. Largest witness 767 bits; all checks passed.
The all-length arguments above do not depend on finite scans
beyond their specified small residue certificates.

CI: actual job 152902375217 (run 49645137935 at bc13ec4d) logs
re-read, build completed 1219 jobs and audit accepted 1517
declarations within propext, Classical.choice, Quot.sound.
Leanchecker skipped. Starting head e312532 had no push run;
comparison to bc13ec4d showed no Lean/workflow changes.
Local lean/lake absent. No new Lean or manuscript changes.
Critical dimension and complementary product retained.

Next: combine alternating reset matchings with joint width
transport between phases (rather than just separate rank
budgets), and seek a reason for count synchrony/adjacent
states on one actual orbit. Extend rank/adjacency analysis
to other nonmonotone clocks only with complete residue
certificates. Neither general cycle exclusion nor universal
descent has been obtained.
