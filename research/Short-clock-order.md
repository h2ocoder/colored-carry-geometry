# Order transport on a single integer orbit at fixed short clocks

15 December 2026. Paper proof and finite exact certificate. This changes
direction from [carry partition coverage](Carry-partition-fourier.md):
arbitrary swap choices are not orbit choices. Instead compare the
actual ordered states at each phase of a periodic block-count skeleton.
The restriction is deterministic, and includes arbitrary internal
parity layouts. No priority claim. Related equal-clock width bounds
are in [Block-clock](Block-clock.md); the new argument is order
transport rather than width or a modular distribution.

## 1. A monotone count fiber

Use shortened T, and write f_l(x)=T^l(x), s_l(x) for its odd count.
For two positive integers x<y with the same count s in l steps,
put e=l-s, A=3^s, B=2^l. The possible ordinary carries lie between
3^s-2^s and 2^e(3^s-2^s): moving an odd bit to the right increases
the carry. Thus the exact carry diameter is H=(2^e-1)(3^s-2^s).

If f_l(x)>f_l(y), their integer output gap is at least 1, hence

    H >= B + A(y-x).                                     (1)

Consequently H<B+A suffices for the entire count fiber to be
nondecreasing. This includes s<=1, for every l, and e<=1.
We now prove it also holds whenever e=2, regardless of l.

Since H<3A, an inversion requires y-x<=2. For a gap of 2 the
two starting parities agree. If both even, the next gap is 1
and the residual even count is 1, where the elementary carry
bound rules out inversion. If both odd, the next gap is 3
and the residual even count is 2; its carry diameter is less
than three times its odd multiplier, ruling out inversion.

For a gap of 1, use X=x+1. Odd steps are homogeneous in X,
while an even step adds one before division by two. If the
two even positions have a,b odd predecessors, 0<=a<=b<=s,
the normalized correction (after dividing the carry by A) is

    V=(2/3)^a+2(2/3)^b.

When x is odd and y=x+1 even, V_x<=2 and V_y>1, so
B*(T^l(y)-T^l(x))/A=1+V_y-V_x>0.

When x is even and y=x+1 odd, after their first steps the
shifted values satisfy Y=3X. They have the same parity (in
the unshifted coordinates) and continue through an identical
odd run, with Y=3X, until the first simultaneous even step.
This step must occur within the window because x needs its
second even step. At that point x has used both evens, y only
one. At least one step remains since y needs another even.
After this simultaneous even step the shifted relation is
Y'=3X'-1. The next x input must be odd (its evens are exhausted);
therefore X' is even and the next y input is even. The following
shifted outputs are exactly equal: 3X'/2=(Y'+1)/2.
They merge, so cannot invert. This completes the all-length
two-even theorem.

In particular EVERY count fiber at l<=5 is nondecreasing:
the only case not covered by s<=1 or e<=2 is l=5,s=2,
where H=35<32+9. Equal output is allowed, but distinct
states of a primitive cycle cannot merge.

## 2. The exact first obstruction, at six steps

For a fixed l, the pair (s_l(x),f_l(x)) on x mod B determines
all integer lifts: f_l(x+tB)=f_l(x)+tA with the same count.
Use (1) to bound possible positive inversion gap d, then
enumerate x in [0,B) and 1<=d<=floor((H-B)/A).
For l=6 the only possible counts are s=2,3, with d<=1,2
respectively; other counts are already good (or ruled out
by (1)). The exact enumeration returns only

    s=2, x=48 mod 64, y=x+1,
    T^6(48+64j)=8+9j, T^6(49+64j)=7+9j.

The checker also includes every inversion candidate allowed
by (1), even in counts proved good. In a positive integer
cycle containing an odd step no input is divisible by 3:
an odd step outputs a three-unit, and all later steps preserve
this property. For an inversion pair both starts must therefore
be units modulo 3, which requires j=1 mod 3. The exact cycle
inversion class is x=112 mod 192. At j=1, the open paths
112 and 113 are both three-units and return in reverse order
to 17 and 16; the local bound cannot be extended to length 6
without additional hypotheses.

## 3. Primitive skeleton and rank-flow theorem

Suppose a proposed primitive positive integer cycle is cut
into r>=2 consecutive copies of a common *clock skeleton*,
a list (l_h,s_h), h=0,...,b-1, of block lengths and odd counts.
The actual binary layouts may vary between copies without
restriction. The total template length is L=sum l_h and
the full period is rL. Let X_h be the r states at phase h,
one in each copy. They are distinct, as are their images.

If every phase is a good count fiber from Section 1, the
map between the sorted X_h and sorted X_(h+1) preserves ranks
strictly. At the end of the template it is a strictly increasing
permutation of the same set X_0, hence identity. But actual
time advancement shifts the copies in a single r-cycle.
Contradiction.

Thus, in particular, a primitive integer cycle's aligned
length-l odd-count sequence has full period n/l for any
l<=5 dividing n. More generally no repeated variable-length
template of good fibers is possible. This is an exclusion of
an entire family of actual integer cycles, not an exclusion
of rational candidates or a condition on mean odd density.

Now allow blocks of length <=6. The six-step exception is
the ONLY possible inversion. It exchanges adjacent ranks,
since its input values are consecutive integers; any two such
pairs are disjoint. At each exceptional phase h let I_h
count the pairs of states x,x+1 with x=112 mod 192.
The map of ranks is exactly the product of these disjoint
adjacent transpositions. Every one of the r-1 rank boundaries
must be crossed in at least one phase: otherwise the initial
segment of ranks separated by that boundary is preserved by
the whole template permutation, contradicting transitivity
of the r-cycle. Consequently

    sum_h I_h >= r-1,                                     (2)
    I_h <= min(floor(r/2), 1+floor((W_h-1)/192)),          (3)

where W_h=max X_h-min X_h, and I_h=0 except for length-six
count-two phases. For (3), the smaller inputs of different
inversions differ by at least 192, and their upper neighbors
are inside the same interval. Each rank exchange is counted
once at its actual phase; no probabilistic assumption.
There must be at least two exceptional phases if r>=3.
With only one exceptional phase, r=2 is the only possible
repeat count, and that phase must contain an adjacent pair
in the stated residue class.

More generally the same rank-transport proof applies if
other lengths are allowed only with a proven good fiber.
It makes no assumption on the sizes of the orbit states,
nor does it force an arbitrary parity word to have a
repeating count skeleton. Prime period can evade the test.

## 4. One open orbit and a rational barrier

On a single nonmerged positive integer path, compare two
successive copies of a fixed good clock template. At each
phase their order propagates, because both have that count.
If the endpoint after the first template is smaller than
the start, the boundary subsequence stays strictly decreasing
as long as the clock template keeps recurring without a
merge. If larger, it stays strictly increasing. For an
infinite eventually periodic good template with contracting
homogeneous multiplier, the affine upper bound using the
finite maximal template carry makes the boundary subsequence
bounded. It must therefore repeat, and the resulting cycle
has period dividing L. This is not a proof that a general
escaping trajectory has such a template or a subcritical
clock. Even without the subcritical condition, a decreasing
nonrepeating boundary subsequence cannot continue forever.

The rational analogue is false: the word 0110 has D=7 and
carry 10, yielding the positive rational cycle with
numerators 10,5,11,20 over denominator 7. Its two pairs have
odd count one and its boundary numerators exchange 10 and
11. Integer output gaps in (1) and the integer input spacing
are essential.

## 5. Execution and review

[Exact checker](../experiments/short_clock_order.py).
Executed 131070 residue rows for lengths 1..16, 986
monotonicity comparisons for the proven good classes,
131070 dyadic lift checks, 70 bounded six-step inversion
candidates, 1000 explicit inversion lifts, and 2000 finite
three-unit phase sets with distinct outputs (2022813 pairs,
401 rank inversions). The predicted and observed inversion
sets agreed exactly. The rational counterexample was replayed.
All final assertions passed. These sets are local phase sets,
not a census of genuine long cycles.

A preliminary exploratory scan mistakenly used (3x+b)/2
for even steps, which spuriously showed no inversions. It
was corrected to x/2 for the even branch and all reported
results use the corrected rule. The local six-step finite
certificate is exact by the lift argument, not empirical.

Literature search: classical parity-cylinder lift and carry
identities (e.g. Terras, and the related adjacent merge census
https://oeis.org/A398792; this is not an assertion of priority).
The equal-block and rotation-gap notes were checked to avoid
duplicating their carry width and gcd arguments. No proof of
the general conjecture.

Actual CI logs at
https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49645137935/job/152902375217
were retrieved: 1219 jobs succeeded, 1517 declarations passed
the allowlist (propext, Classical.choice, Quot.sound);
lint/leanchecker skipped. Starting head 3f46aa9c had no
returned push run; comparison with bc13ec4d showed no Lean or
workflow changes. Local Lean/lake absent, git DNS failed.
No new Lean or manuscript edits: preserve the existing
critical dimension and complementary product, and avoid
untested formal code. Next use the rank exchange budget
with actual phase width and backward residue constraints,
or search for a forced low-clock period/forbidden rank cut
without assuming that one exists.
