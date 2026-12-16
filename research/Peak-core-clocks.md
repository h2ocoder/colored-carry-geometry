# Peak core-clock rigidity and prime-support escape on a single orbit

16 December 2026. Follow-up to [Critical zero returns](Critical-zero-returns.md),
[Coherent odd blocks](Coherent-odd-blocks.md), and [Saturated prime escape](Saturated-prime-escape.md).
New paper arguments, finite exact checks, and one explicitly imported theorem.
No literature-priority claim or new Lean verification.

## 1. Shifted peak clocks

Use the positive shortened map T. A peak is the first even state following an
odd input (an even x=2 mod 3 admits such a positive odd predecessor).
At a peak x let h=v2(x)>=1 and v=x/2^h, an odd valley; let d=v2(v+1)>=1.
The next peak y is reached by h even inputs followed by d odd inputs.
Write X=x+1, Y=y+1; both are odd. Directly,

    2^(h+d) Y = 3^d (X+2^h-1).                       (1)

Write core(z)=z/(2^v2(z) 3^v3(z)); define the signature of a peak arc
to be (core(X),core(Y),h+d). Core equality at peaks is precisely
proportionality by an integral power of 3, positive or negative.
No fixed-height, fixed-even-budget or probability assumptions are made.

## 2. Complete collision classification

Suppose distinct peaks X,X' have equal signatures, with respective
endpoints Y,Y', run clocks (h,d),(h',d'), and length L=h+d=h'+d'.
Then X'/X=3^k, Y'/Y=3^j for integers k,j. The correction factors

    F=1+(2^h-1)/X, F'=1+(2^h'-1)/X'

both belong to (1,2), since x>=2^h and X=x+1. By (1),
F'/F=3^(j-k+d-d'), so this ratio is 1. Thus

    (2^h'-1)/(2^h-1)=X'/X=3^k.                     (2)

If h=h', the starts are equal. Otherwise swap the rows so h<h'.
The only solutions of (2) with h<h' are (h,h',k)=(1,2,1),(3,6,2).

Proof of the Mersenne assertion: divisibility of 2^h-1 into 2^h'-1
implies h|h' by the Euclidean gcd identity (also valid for h=1).
Set m=h'/h>=2, B=2^h. If h is even then B=1 mod 3; the lifting
the exponent identity v3((B^m-1)/(B-1))=v3(m) follows by factoring
the geometric sum for exponents prime to 3 and repeatedly cubing.
A pure power of 3 quotient would be <=m, but its m positive summands
1,B,...,B^(m-1) sum to >m. If h is odd, B=-1 mod 3; odd m gives
quotient 1 mod 3, impossible for a nontrivial pure power. For m=2r
factor the quotient as (B+1)*(1+B^2+...+B^(2(r-1))). The second
factor is a pure power of 3 with valuation v3(r) and is >r when r>1.
Thus r=1 and 2^h+1=3^k. For h=1 this gives k=1. For odd h>=3,
reduction mod 8 forces k even. The two factors 3^(k/2)-1 and
3^(k/2)+1 must be powers of 2 differing by 2, hence 2 and 4.
This gives h=3,k=2. This is an all-length elementary proof,
not extrapolation of the finite quotient scan.

Since d'-d=h-h' and j=k+d'-d, the only distinct-start cases are

| h,h' | X'/X | Y'/Y | consequence |
|---|---|---|---|
| 1,2 | 3 | 1 | endpoint merger |
| 3,6 | 9 | 1/3 | strict rank reversal |

In the second case d>=4, d'=d-3, and L>=7. The common divisor of
the two core labels divides 7, by (1) reduced modulo that divisor.
For the first case it is 1. Every signature has at most two distinct
starts (three different h values cannot pairwise satisfy the table).

The rank reversal is sharp: for any d>=4 choose odd u>0 with
2^(d+3)u=1 mod 3, and put X=2^(d+3)u-7, X'=9X.
Both starts X-1,X'-1 are positive even peaks with an odd predecessor.
Their clocks are (3,d),(6,d-3) and endpoints are
Y=3^d u, Y'=3^(d-1)u. The analogous merger family uses
X=2^(d+1)u-1, X'=3X and d>=2 with 2^(d+1)u=1 mod 3.
These are independently realizable rows, not a claim that both
arcs occur on one orbit. Example reversal in unshifted states:
248 -> 242, 2240 -> 80, length 8, shared labels (83,1).

**Three-peak exclusion on one orbit (or distinct nonmerging rows).**
Two distinct starts cannot have the same two consecutive signatures
with distinct endpoints throughout. Indeed the first collision
must be the reversal case, whose endpoint ratio is 1/3. This ratio
at the next pair of starts allows only the merger case (after
swapping rows), incompatible with distinct endpoints.
This holds for overlapping arcs as well; no independent choices
of peak states are used. On a primitive cycle all peaks are distinct
before returning, so no ordered two-signature word repeats at two
different peak positions. The same holds on a nonrepeating orbit.

## 3. Elementary diversity budget

In K consecutive peak arcs on a nonrepeating orbit or a primitive cycle,
write N for their total shortened length and Q for the number of distinct
core labels of all their endpoints. For each ordered core pair with r
arcs, sort their lengths. Since each length >=2 occurs at most twice,
length j is >=2+floor((j-1)/2), and the sum is >=r^2/4+3r/2.
Sum over at most Q^2 pairs and use Cauchy-Schwarz:

    N >= K^2/(4 Q^2) + 3K/2.                       (3)

This uses disjoint actual peak arcs, not overlapping probability costs.
The sharper capacity of one per length 2..6, two at >=7, and the gcd
restriction can improve the finite budget. It forces core diversity
when N/K is bounded but does not force repeated core labels in a
general cycle.

## 4. Nondegenerate trace for arbitrarily long runs

Consider any r>=1 complete consecutive peak arcs, starting at shifted
peak X, ending at shifted peak Y. Their word is E^h1 O^d1 ...
E^hr O^dr, with all h_i,d_i>=1. Let N=sum(h_i+d_i), s=sum d_i,
t_i the starting time of even run i, and s_i=sum_(j>=i) d_j.
Iterating (1) or the shifted affine recurrence gives

    3^s X + sum_i 3^s_i (2^(t_i+h_i)-2^t_i) - 2^N Y = 0.

Move the first negative correction (-3^s, since t_1=0) to the
right and divide by 3^s. The result has exactly m=2r+1 signed
nonzero terms summing to 1, first term X. BEFORE division the
remaining terms have pairwise distinct dyadic valuations:
0 for 3^s X, then t_i+h_i for all positive corrections,
t_i for i>=2, and N for the endpoint term. This uses the peak
hypothesis (X,Y odd) and positive lengths of ALL the runs.
A nonempty subsum has a unique minimum dyadic valuation and
cannot vanish. Division by the odd 3^s preserves this.
Thus the normalized equation is nondegenerate for ALL such arcs,
without a height floor, without deleting any unknown zero subsums,
and without assuming smooth intermediate states.

Import Evertse--Schlickewei--Schmidt, *Linear equations in variables
which lie in a multiplicative group*, Annals of Mathematics 155
(2002), 807--836, Theorem 1.1, pp. 807--808,
https://arxiv.org/pdf/math/0409604 (both page images inspected).
For m nonzero coefficients and variables in a multiplicative subgroup
of (K*)^m of rank b, the number of nondegenerate solutions is at most

    A(m,b)=exp((6m)^(3m)*(b+1)).

Use the algebraic closure of Q as K. If the two shifted endpoint
peaks are S-smooth for a finite set S of primes containing 2,3,
all variables belong to the product of positive rational S-unit
groups. More precisely the two endpoint coordinates may use S;
the other m-2 use only 2,3. Its rank is b=2m+2(|S|-2).
The signs are fixed coefficients +1 or -1. The tuple includes X,
so there are at most A(m,b) distinct starting peaks with such an
r-arc return, over ALL positive heights and ALL intermediate states.
The bound is uniform in the actual primes, not merely for one
preselected set. This is an application of the published theorem,
not a computational or Lean proof of it.

There is a second version: fix exact endpoint core labels q0,q1,
not a prime set. In the first and last term factor out q0,q1 as
fixed coefficients; every variable is then a 2,3-unit. Rank <=2m,
and the variable of the first term determines X when q0 is fixed.
Consequently the cap A(m,2m) is independent of the labels' sizes
and prime factors. This complements the sharp elementary same-clock
collision classification above; its constants are much worse.

## 5. A forced prime-escape theorem

Let B(S,R)=sum_(r=1)^R A(2r+1, 2(2r+1)+2(|S|-2)).
In a sequence of K distinct peaks let V be the number of S-smooth
shifted peaks. Consider successive smooth visits in the actual peak
ordering. Of V-1 gaps, at most K/(R+1) have length >R, since the
sum of these disjoint gaps is <=K-1. Every short gap starts at
one of at most B(S,R) possible distinct peaks by section 4. Hence

    V <= 1 + K/(R+1) + B(S,R).                     (4)

For a primitive cycle use cyclic gaps and omit the 1; their sum is K,
including the wraparound gap. Each start is charged once. The same
argument for a set of Q allowed core labels uses instead
Q^2 sum_(r=1)^R A(2r+1,2(2r+1)) for the short gap cap.
In particular any positive-density subset of peaks on long distinct
paths needs Omega(sqrt(K)) different core labels (constant depends
on density, enormous). Equation (3) gives a much more practical
bound for the full peak sequence if average arc length is bounded.

**Consequence for an individual hypothetical divergent positive orbit.**
Such an orbit is nonrepeating and has infinitely many peaks: a final
all-even tail reaches an odd state, and a final all-odd tail spends
the finite initial v2(x+1). Fix ANY finite S and ANY R. There are only
finitely many possible starts of smooth-to-smooth gaps <=R, so on the
one fixed orbit all sufficiently late S-smooth peaks are separated
by >R peak arcs. Since R was arbitrary, the density of S-smooth
shifted peaks among peak visits tends to zero. This also implies that
for each fixed M, peaks whose part prime to S is <=M have density
zero (enlarge S by the finitely many primes <=M). In particular
largest prime factor of shifted peaks tends to infinity in peak-index
density. This conclusion is forced, not inferred from average
statistics or independently lifted rows. It is NOT a density claim
in ordinary time, because run lengths may be unbounded.

An adaptive version: for any subset of >=alpha K peaks, let S
contain all primes dividing those shifted peaks and include 2,3.
Choose fixed R with 1/(R+1)<=alpha/2. Then (4) forces
alpha K/2-1<=B(S,R), giving |S|>=c_alpha log K-O_alpha(1)
by the explicit bound. This applies even when S is chosen AFTER
observing the segment. No separate prime costs are multiplied.
A fixed prime alphabet cannot carry a positive fraction of the peak
visits of arbitrarily long distinct orbits.

These are necessary arithmetic restrictions, not a proof that every
orbit descends. The constants are gigantic; no effective small-seed
exclusion or forced peak-core collision on an arbitrary cycle follows.
A growing prime support is compatible with hypothetical divergence;
one must still tie it to the prime-size budget, least lift, or coherent
valley bounds. A finite hypothetical cycle can have many prime labels.
The two elementary collision types do not by themselves imply all
cycles have a repeated signature.

## 6. Reproduction and audit

Run python3 experiments/peak_core_clock.py and compare with
experiments/peak_core_clock_results.txt. The final exact run checked
32,640 Mersenne quotients through h=256, 83,334 possible peaks through
500000, 7,089 signature collision pairs (6,944 mergers, 145 reversals),
2,645 constructed witnesses and 357,012 replayed steps.
375 matching continuations of the reversal witnesses merged.
19,999 actual seeds 2..20000 reached 1; across their prefixes were
303,174 peak visits, 33,763 repeated-core visits, zero repeated
one-arc signatures, 263,275 two-signature checks and 19,914 packing
checks. Overlapping orbit tails and repeated visits are not independent
samples. These finite observations do not rule out actual nonmerged
one-signature repeats at other seeds. Also checked 40,000 multi-run
traces (240,000 terms), with 676,000 independently enumerated nonempty
subsum checks. All final assertions passed. An intermediate edit adding
the packing checker failed with an uninitialized packing_checks
counter; fixed and reran the whole script before recording results.

Actual prior CI job 152902375217 was reread: 1,219 build jobs succeeded,
1,517 declarations audited within [propext, Classical.choice, Quot.sound].
No push workflow for starting head 7461bf4b; comparison with bc13ec4d
showed no Lean/workflow changes. Local lean/lake absent and direct git
failed DNS. Preserve the manuscript's critical dimension and complementary
product and existing Lean checkpoint; no edits to either in this pass.
No new result is kernel-verified. Next try forcing a short core collision
via actual low valleys or converting the prime-support diversity bound
to an independent upper bound on allowable prime incidence/size on one
trajectory. Both general scalar questions remain open.
