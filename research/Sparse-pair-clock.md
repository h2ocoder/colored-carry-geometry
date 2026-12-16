# Sparse equal-clock pair automaton and alternating-reset width transport

15 December 2026. Paper proofs and exact finite certificates, extending
[Rank-gap resets](Rank-gap-resets.md) and [Short-clock order](Short-clock-order.md).
The dyadic lift is the classical parity-vector formula (Lagarias,
*The 3x+1 problem and its generalizations*, 1985, equations 2.4--2.6
and Theorem B; https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf).
The present result concerns pairs with a fixed starting difference and
sparse even counts, not an average over independent parity words.
No claim of literature priority or kernel verification.

## 1. A terminating exact pair automaton at most two evens

Use the shortened map, starts x<y=x+d (d>0), shifted current
values X=T^t(x)+1, Y=T^t(y)+1, and a,b the respective counts of
EVEN inputs through t steps. Define the integer

    D_t = 3^b Y - 3^a X,    D_0=d.

The shifted odd rule is X -> 3X/2, the shifted even rule is
X -> (X+1)/2. Let u,v be 0 for odd, 1 for even. Then

    2D_(t+1) = 3D_t + v*3^(b+1) - u*3^(a+1),
    a'=a+u, b'=b+v, v = u xor (D_t mod 2).                 (1)

Restrict both cumulative even counts to <=2. This state loses no
pairwise parity feasibility: at a prefix of length t the initial
x lies in a single class modulo 2^t. Adding 2^t to x and y
adds the odd integers 3^(t-a),3^(t-b) to their current values,
flipping both parities. Thus either permitted u is achievable on
one of the two lifts to modulus 2^(t+1), with v determined by
(1). Iterate. Every finite allowed branch path has a positive
integer lift. It can also have both starts coprime to three by
choosing a further dyadic lift using CRT (at most two classes
modulo three excluded). No choice of a new lift after selecting
the complete finite word is needed.

**Zero determinant barrier.** If a=b and D_t=0 the pair has
merged. If a>b and D_t=0, write Y=3^(a-b)X; the other case is
symmetric. Both shifted parities agree. Simultaneous odd steps
retain the relation. To equalize the even counts a simultaneous
even step must first occur (they cannot mismatch while the
relation holds). If a=2, that step exceeds the budget. The
remaining possibility is a=1,b=0. The simultaneous even produces
a=2,b=1 and Y'=3X'-1. The next first-path input must be odd
since its evens are exhausted. This means X' is even, so the
second input is even and the following shifted states coincide:
3X'/2=(Y'+1)/2. Otherwise the first path exceeds its budget.
Stopping earlier leaves unequal counts. Consequently no prefix
of any nonmerged equal-count pair with at most two evens has
D_t=0. This reasoning is valid for any initial gap d, not just
adjacent states.

We can therefore prune zero exactly, and use states (D,a,b).
A terminal with a=b has output difference D/3^a. The previous
two-even order theorem ensures this is positive for a nonmerged
pair. Each transition with u=v=0 decreases v2(D) by one;
each other transition spends at least one of the four available
even-input events. Hence the search tree is finite at every d.
Memoization gives an exact algorithm for the entire set of
(length, even count, positive output gap) triples, including the
zero-length pair as a harmless terminal. This is not a fixed
time cutoff or probabilistic calculation.

**Uniform bound.** On every surviving path,
|D_t|+9 <= (3/2)^t(d+9), since each even correction in (1) is
at most 9 in absolute value. A run of h simultaneous odd
steps starting at t needs 2^h | D_t, so

    h <= log_2(d+9) + t*log_2(3/2).

Put c=log_2(d+9), alpha=log_2(3). After an odd run and its
following even event the new clock is <=alpha*t+c+1.
There are at most four such events followed by one final
odd run. Since alpha<8/5 (3^5<2^8) and
sum_(i=0)^4 (8/5)^i <16, the total length l satisfies

    l < 16*(log_2(d+9)+1).                                (2)

Thus for any fixed gap there is a finite ceiling on the
duration of a common <=2-even clock with distinct outputs,
regardless of starting height. Equivalently every pair in such
a count fiber has separation d>2^(l/16-1)-9. For r distinct
nonmerged synchronized starts, the input width is therefore
greater than (r-1)*(2^(l/16-1)-9), when the bound is positive.
This is a height-sensitive obstruction for actual states,
including two positions of a single orbit, not a uniform
contraction theorem for arbitrary clocks.

The exact automaton is much stronger for small d: e.g. input
gap 4 or 6 or 9 has maximum length 13,12,11 respectively and
maximum output gap 81 in each case. For ANY 1<=d<=12 the
maximum length is 13 and the maximum output gap is 229.
For d<=10000 the largest possible length is 29 (a witness gap
5632); in particular length >=30 requires d>10000. These
finite maxima use complete terminating trees, not samples.

## 2. Sharp failure with three evens

For every k>=0 choose a positive odd u divisible by three
satisfying 3^k*u=-3 mod 128 (CRT), and put

    x = 2^(k+1)*u-2,   y=x+1.

Both starts are positive three-units. The two parity words of
length k+8 are

    0 1^k 00 11111
    1 1^k 01 10110.

They each have exactly three even inputs, but the final
signed gap is T^(k+8)(y)-T^(k+8)(x)=-4.

Proof: after the first step the shifted states are
2^k*u and 3*2^k*u. After k simultaneous odds they are
V=3^k*u and 3V, both odd. A simultaneous even and then
even/odd yields X=(V+3)/4 and Y=9X-6. Since 32|X,
the first path now takes five odds. On the second path
the affine relation evolves through
Y=9X-9, 3X-4, 3X-6, 3X-9, X-4 (using the new X
each time). These are precisely the indicated five parity
choices. This proves nonmerging and inversion for arbitrary k.
The initial seed grows with k. It refutes any extension of
(2) to three evens, and also refutes general monotonicity
of three-even count fibers. This is not a divergent orbit,
a positive integer cycle or a counterexample to Collatz.

## 3. Joint width transport between alternating rank matchings

Retain the allowed-clock family of Rank-gap resets:
l<=6, s<=1 or e=l-s<=2. Suppose a primitive nontrivial positive
integer cycle has r>=5 repeats of one such template and
exactly two growth reset phases. The earlier theorem
forces alternating rank matchings at the resets and odd
swap parity on every boundary in its unique interval.
Write the two reset clocks as (l,s,d) and (L,S,g), where the
possible triples are (6,4,4), (7,5,6), (8,6,9); the third
coordinate is the output gap of an adjacent input.

In five consecutive ranks, reflect if necessary so the
first matching contains edges 1-2,3-4 and the second
contains 2-3,4-5. Select the two boundaries 2-3 and 3-4.
Immediately AFTER the first reset their gaps are respectively

    at least b=3^(s+1)-d, and exactly d.

Immediately BEFORE the next reset they are respectively
1 and at least c=3*2^L-1. These simultaneous bounds use the
fixed residue of each reset's adjacent inputs and the fixed
ternary spacing of its adjacent-pair outputs. The argument
works in both directions by reflection of the five ranks.

Here is a general transport lemma that accounts for all
correlations, even when some ranks swap. For any clock with
A=3^s, B=2^l and carry diameter H=(2^(l-s)-1)(3^s-2^s),
each sorted output of rank j lies between A/B times the
same-ranked sorted input plus the minimum carry/B and
plus the maximum carry/B. This follows by monotonicity of
order statistics under coordinatewise inequalities; it does
not require that the actual time map preserves ranks.
Therefore for EVERY sorted gap q at the input and the
corresponding rank gap q' at the output,

    |B*q' - A*q| <= H.                                   (3)

The same inequality applies across a concatenation of
phases, using its total l,s, because every row traverses
the same total clock. It applies to two neighboring gaps
simultaneously; no multiplication of marginal probabilities
or separate selection of phase states.

Consider the FIRST phase boundary after the initial reset
at which edge 2-3 becomes adjacent. Its gap then persists
until the closing reset. Every remaining nonreset clock
must be one of the five non-growing rows
(2,1),(4,2),(5,2),(6,3),(6,2). This suffix contains at
least one (6,2) inversion on that edge, because the unique
effective matching swaps it and no inversion is possible
before it becomes adjacent. The entire suffix has slope
<=9/64; in each row H/(B-A)<=K=133/37 (exact maximum).
By (3), any corresponding sorted gap satisfies

    q'-K <= (A/B)*(q-K).

Compose along the suffix. The neighboring edge 3-4 has
gap >=c>K just before the reset; hence at the first
adjacency creation its gap must be at least

    C=ceil(K+(64/9)*(c-K)).

This equals 1337,2702,5433 for L=6,7,8 respectively.
The chosen two gaps have thus changed jointly from
(>=b,d) to (1,>=C) during the prefix BEFORE this
adjacency-preserving suffix. Write o,e for the total
odd/even counts in this prefix and use A=3^o,B=2^(o+e),
H=(2^e-1)(3^o-2^o). Equation (3) gives

    B*C <= A*d+H,      A*b <= B+H.                         (4)

In particular o>0, b<2^e, and elimination of A gives

    H/B >= (b*C-d)/(b+d),     H/B < (3/2)^o-1.

Exact power comparisons yield the following lower bounds
on the prefix clocks; these are necessary only.

| initial reset length | ending reset length | min even | min odd | min prefix | min interval including inversion |
| --- | --- | --- | --- | --- | --- |
| 6 | 6 | 8 | 18 | 26 | 32 |
| 6 | 7 | 8 | 20 | 28 | 34 |
| 6 | 8 | 8 | 22 | 30 | 36 |
| 7 | 6 | 10 | 18 | 28 | 34 |
| 7 | 7 | 10 | 20 | 30 | 36 |
| 7 | 8 | 10 | 22 | 32 | 38 |
| 8 | 6 | 12 | 18 | 30 | 36 |
| 8 | 7 | 12 | 20 | 32 | 38 |
| 8 | 8 | 12 | 22 | 34 | 40 |

The finite checker also exhausts (4) through the first
possible length in each cell. Equality at the numerical
lower bound for (4) does not mean an actual path exists.
Including both resets a template has length >=76;
equality requires two length-six resets, two 26-step
prefixes and two inversion blocks, hence at least 48
odd steps. Since 3^48>2^76, it is not a contracting
positive cycle clock. Thus length >=77 is necessary.
For blocks of length <=6, each interval requires at
least five prefix blocks, one inversion and its ending
reset, giving at least 14 blocks in the repeated template.

## 4. Number of separate expansions required

For any contracting allowed clock, H/(B-A)<=57/5<12.
For s<=1 the bound <=1 is immediate (all-even H=0,
one-odd H=2^(l-1)-1<=2^l-3 for l>=2).
The remaining contracting sparse clocks with e<=2
have l<=5. The short finite check through l=6
therefore suffices. By (3), such a phase cannot
increase a gap beyond max(q,12).

All expansive allowed clocks have at most two evens,
are order preserving, and have no adjacent outputs
(the preceding reverse ternary separation theorem).
Starting from d in {4,6,9}, the neighboring gap
cannot exceed 12 until an expansive phase. The exact
automaton of Section 1 bounds it by 229 after any
one expansive phase, even if that phase is arbitrarily
long and any number of contractions surround it.
But adjacency creation needs the simultaneous gap
>=1337 by Section 3. Thus at least TWO separate
nonreset expansive phases must occur in EACH prefix.
They cannot themselves be the adjacency-creating
phase, so with two resets at least ten blocks are
necessary (two expansions, creation, inversion, reset
in each interval).

For a cap of 6 on all block lengths, the maximum
upper gap cap after one and two expansions with
arbitrary intervening contractions is 45 and 243.
For a cap of 8 they are 90 and 750. These are safe
upper envelopes computed by taking the maximum over
ALL gaps up to the preceding cap, not asserted to be
jointly attainable. Either cap is still below 1337:
at least THREE nonreset expansions in each prefix
are required for templates with block lengths <=8.
The length-six 14-block lower bound remains stronger
than the count-of-phases bound. No claim of impossibility
for an arbitrarily long interval.

## 5. Execution, verification, limits

[Checker](../experiments/sparse_pair_clock.py);
[observed output](../experiments/sparse_pair_clock_results.json).
Executed with standard-library Python, exact integer and
Fraction arithmetic. 131056 independently enumerated dyadic
pair rows for lengths 0..12 and gaps 1..16; all 208 complete
sets agreed. Reconstructed every surviving branch for gaps
1..512 (31401 nodes, five zero-determinant prunes, 17137
positive three-unit terminal replays, 228702 replayed steps).
Exact terminating bounds for every d<=10000, 4479 switch
clock comparisons, and 261 three-even family witnesses
through k=4096 with 85328 replayed steps. All assertions
passed. The first exploratory recursion counted unmatched
terminal lengths too; the final bounds explicitly discard
states with no equal-count termination and agree with the
full terminal sets. Verified committed code and results have
the same Git blob hashes as the executed files:
3c04d122fa42789b0c470f4af873e3631b823c4b and
ddd51ee0fa3e513ba508b15a2cdc451dff8fc625.

Actual GitHub Actions job 152902375217, run 49645137935
at bc13ec4d, re-read in this run: 1219 jobs built and
1517 declarations passed the axiom allowlist. The starting
head deb40702 had no push run, and comparison to the
built checkpoint had only notes and experiments. Local
Lean/lake absent; git DNS resolution failed. No new Lean
verification or manuscript changes. The critical dimension
and complementary product sections remain intact.

Next: extend the exact determinant state to multiple
consecutive rank gaps with one shared dyadic lift, rather
than iterate independent gap envelopes; seek a genuine
obstruction to alternating matchings with arbitrary long
expansion phases or a forced synchronized pair on one
orbit. The three-even counterfamily rules out simply
extending the sparse-clock monotonicity and finite-duration
theorems. No forced repeated skeleton, no exclusion for
unbounded reset count, and neither general scalar
conjecture is solved.
