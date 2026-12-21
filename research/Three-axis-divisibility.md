# What a missing three-way interaction forces

21 December 2026 · [Three-shift proof](Three-shifts.md) · [Parity lattice](E8-parity-cubes.md) · [Rank bound](Cycle-rank-certificate.md) · [Controls](../experiments/cycle_rank_certificate.py)

This is a strengthening of the three-prime argument. The numerical
bound in the manuscript uses only the earlier, narrower statement.
The additional cases below are a paper argument open to review.

Use a positive numerator orbit of least period $n$ as in
[Three shifts](Three-shifts.md#1-three-axes-and-a-rigidity-lemma).
The odd-step count is $s$. Let $h_A,h_B,h_C\ge2$ be pairwise coprime
divisors of $n$. Write $M=h_Ah_Bh_C$ and $g=n/M$. At each time take
the grid of offsets $i n/h_A+j n/h_B+k n/h_C$ modulo $n$.

**Claim.** If $\Delta_A\Delta_B\Delta_C x=0$ on all these grids,
for all choices of levels, then

$$
                    M\mid s.                               \tag{1}
$$

In fact at a suitable block boundary each of the $M$ consecutive
length-$g$ subwords has the same weight. At each time the parity
can vary along **at most one of the odd-sized axes**. If a pair
ever varies, every varying label contains the same even-sized axis,
and its sign in every pair alternates around that axis.

For example, take primes $p,r,t$ dividing $n$ and suppose only that
$p$ divides $B=n/\gcd(n,s)$. Some active order must be divisible by

$$
                 p^{v_p(B)}r^{v_r(n)}t^{v_t(n)} .            \tag{2}
$$

Here and below these three primes are distinct. Take
$h_A=p^{v_p(s)+1}, h_B=r, h_C=t$. Their product does not divide
$s$. An active frequency therefore varies on all three axes by
Fourier inversion, giving (2). Only one of the exponents in this
formula uses $B$. The period-180 rational example has $s=90$, $B=2$.
Formula (2) forces order 90 or 180, whereas the earlier reduced
triple assertion alone is empty. The [check](../experiments/cycle_rank_certificate.py)
finds 90 active and 180 absent.

## 1. What can be reused

Keep the notation and equations of [the block argument](Three-shifts.md#2-the-steps-that-vary-in-two-axes).
Thus $Y=2x+q$, each label is the set of varying axes in its parity
sign, and constant steps are absorbed into the preceding varying
step. A block is a maximal run of a nonempty label, read cyclically.
All three axes must occur. Otherwise changing the omitted coordinate
gives distinct states with identical parities forever. The difference
would be divisible by every power of two. There are at least two
different labels. These observations replace the first use of
$h_I\nmid s$ in that proof.

A pair block $AB$ is **centered at $A$** if its neighbors both contain
$A$. The block statement we need is that every pair block has a center,
its odd count is constant, the partition of the center by its sign
$\sigma$ is fixed throughout the block, and the whole block acts by

$$
                Y\longmapsto mY+d+\sigma(A)G(B),             \tag{3}
$$

using $A$ for the center. The proof when the inactive axis has
[at least three levels](Three-shifts.md#when-the-inactive-axis-has-at-least-three-levels)
uses no divisibility hypothesis once there are distinct labels.
In particular for $h_C=2$, all $AC$ and $BC$ blocks already have
these properties. We finish the block argument for that case next.

Throughout, advancing $g$ time steps translates the grid. On each axis
this translation is by a generator. Indeed the offset representing
$g$ generates the whole subgroup of size $M$, so each projection
has full order. A partition into two nonempty sign classes on an
odd axis cannot be preserved up to exchange by its generator.
The exchange would have to have odd order and hence be trivial.

## 2. When there is a two-level axis

Take $h_C=2$. Both other axes have odd size at least three.
It remains to prove the block statement for $AB$. Assume one
such block occurs.

A direct switch between two different singleton labels suffices.
Start at the switch and use the [time-order induction](Three-shifts.md#when-the-inactive-axis-has-only-two-levels)
from that point. In that proof the count assumption serves to
locate a switch. The induction itself uses only the boundary
conditions. If the new singleton is $C$, adjoining pairs must
stay centered at $C$ until a new switch. Otherwise write $A$ for
the new singleton, interchanging the two larger axes if needed.
The induction passes from $A$ or $AC$ to $AB$ with
$\Delta_B\Delta_C Y=0$ and proves the same condition at exit.
The required form of the vector of $B$ differences is equation
(4a) there.

Now suppose there is no direct switch. Neither a singleton $C$
nor a pair centered at $C$ can occur. Either one would force a
sequence entirely centered at $C$, by the neighbor condition for
$AC,BC$ and the exclusion of $C$ next to $AB$. Some pair containing
$C$ must occur, since the axis is used. Thus each $AC$ is centered
at $A$ and each $BC$ at $B$.

A boundary of an $AC$ block with $\Delta_B\Delta_C Y=0$ also
suffices, and likewise for $BC$ with the other two axes exchanged as
appropriate. In the $AC$ case (3) preserves this zero at the other
end. At exit the differences in $B$ have the form $\sigma(A)U_B$
with $U_B$ injective, by the span relation for $AC$. This is
precisely the other starting condition of (4a) in the induction.
Proceed from there through $A,AC,AB$. The induction shows every
following pair has center $A$ until a switch, which never occurs.
One turn proves the block statement.

It remains to exclude the case in which no such boundary exists.
In that case every $AC$ or $BC$ is flanked on both sides by $AB$.
Indeed a singleton neighbor would give the required zero, and two
different neighboring pairs containing $C$ would have center $C$.

### Preserving both sign partitions

Consider the segment between successive pair blocks containing $C$.
It starts and ends with $AB$ and has no varying $C$ step. For the
unique pair of $C$ levels, the sign of $D=\Delta_C Y$ is preserved
pointwise. At an $AB$ step,
$D=u\sigma(A)+v\tau(B)$ by the span relation. Its values are never
zero, so one coefficient has strictly larger absolute value.
Suppose it is $u$, renaming $A,B$ if necessary. Then the sign
partition on $A$ is fixed throughout the segment. Any intervening
singleton must be $A$, since a singleton $B$ requires $D$ independent
of $A$.

Split the $AB$ steps at changes of the partition on $B$ and at
singleton gaps. At each cut, and at the two ends of a gap, $D$ is a
multiple of $\sigma(A)$ alone. At a change of partition this follows
by intersecting the two spans, and at a singleton it follows from
the vanishing of $\Delta_B\Delta_C Y$. Thus the multiplier is constant
on every internal piece and singleton gap by taking the ratio of
the two boundary magnitudes of $D$. The first and last pieces may
have variable multipliers. On either such piece the multiplier is
a positive function of the product $\sigma(A)\tau(B)$.

If there are no cuts, the $B$ partition already agrees at the ends.
Otherwise choose two $A$ levels having equal $\sigma$. Follow their
difference $E=\Delta_A Y$ at a fixed $C$ level. At an endpoint
neighboring $AC$, this difference is a nonzero constant in $B,C$.
The $AB$ span gives independence of $C$, and the $AC$ span applied
to $\Delta_B Y$ gives independence of $B$ by
[agreement of the partition on $A$](E8-parity-cubes.md#3-what-survives-one-step).
At an endpoint neighboring $BC$, the difference is a nonzero
multiple of the endpoint sign $\tau(B)$. Use the $BC$ span for
$\Delta_A Y$ and the same independence of $C$.

At the first cut, $E$ is a **nonconstant** two-valued function
of the first $\tau(B)$. For a $BC$ neighbor its sign already
varies. For an $AC$ neighbor the first multiplier must vary, since
a constant multiplier would make $D$ a pure $A$ sign also at
the outer boundary, which we excluded. The two chosen levels
follow identical branches within the piece. Varying $B$ tests
both multiplier values at their fixed $A$ sign. Reading the last
piece backwards gives the same assertion at the last cut for
the final $\tau(B)$.

Between these cuts $E$ undergoes a common affine transformation
with positive slope independent of $B$. Internal $AB$ pieces only
scale it because the two $A$ levels have the same sign. The intervening
singleton translations can change it by a constant independent of
$B$. Thus the two $B$ partitions at the ends coincide. This proves
agreement of both endpoint partitions through each segment.

Across an $AC$ block the partition on $A$ persists by (3) and
the transition rule. The $B$ partition of the neighboring $AB$
steps can be read from $\Delta_B D$ at the two boundaries because
it does not vanish identically. Formula (3) multiplies this
difference by a positive constant. Hence the $B$ partition also
persists. The same argument applies to a $BC$ block. Both partitions
at the ends of the segments therefore return after $g$ unchanged
up to sign. This contradicts the generator observation for either
odd axis. The block statement follows in every case.

## 3. A line of differences and translation

A vector on one axis, considered modulo addition of constants,
can be represented by subtracting its value at a base level.
We track its line, so multiplication by a nonzero real scalar
is allowed. Under a translation of that axis the vector is
permuted and the base value is subtracted again.

**Observation.** A line represented by an injective vector on
$h\ge3$ levels cannot be fixed by translation by a generator.
Indeed invariance would give $u(i+d)=a u(i)+b$ for a generator
$d$ and $a\ne0$. A real affine map permuting a finite set of
distinct numbers is increasing or decreasing. Its square fixes
each number, whereas translation by $2d$ is nontrivial.

Give each singleton its own axis as center. Center changes can
only take place at direct switches of singleton labels. We
distinguish whether there is any such change.

### Several centers

Use [the interval calculation](Three-shifts.md#3-passing-through-the-singleton-times).
Every interval of constant center starts and ends with a singleton.
The calculation from equations (5) through (7) is valid without
any count assumption. An interval consisting only of a singleton
block with constant total multiplier is called uniform. All other
intervals have one nonzero mixed interaction at each end. The
interaction is a rank-one matrix of differences from base levels,
on the center and one outside axis. Its factor on the center has
the same level partition at both ends. Its factor on the outside
axis is injective.

Suppose any nonuniform interval occurs. Every axis $I$ of size
at least three must occur as a nonuniform center. Otherwise track
the following line from boundary to boundary of the nonuniform
intervals.

* If the mixed pair contains $I$, use the factor on $I$.
* If it omits $I$, use the vector of $I$ differences. At that
  boundary this vector is independent of the other axes.

In both cases the vector is injective. Through a nonuniform interval
with a different center the line persists by the proportionality of
the outside factors proved at the end of Section 3 of that calculation.
When the mixed pair contains $I$, uniform intervals simply scale
the mixed difference. When it omits $I$, a uniform singleton $I$ is
impossible, since it would require the nonzero mixed difference to
vanish. Thus the vector itself is merely scaled. After $g$ steps
the same line would be fixed by the generator, contradicting the
observation.

There are at least two axes of size at least three, so the
nonuniform centers change. At a change of nonuniform center the
departing center's factor is the new outside factor up to scale
and therefore injective. This persists back through consecutive
nonuniform intervals of that same center since their level partitions
agree. Consequently all these factors are injective.

Choose an odd axis $A$ of size at least five. A nonuniform interval
centered at $A$ cannot contain a pair, by the signed-power lemma
applied to (7) of the earlier calculation. Its multiplier
$\lambda(A)$ is positive and injective. By [the same line
argument](Three-shifts.md#4-pairing-the-counts-on-a-large-axis)
the multiplier $\tilde\lambda$ at the next nonuniform interval
of center $A$ satisfies $1/\tilde\lambda=a\lambda+b$, with $a\ne0$.
The signed-power lemma gives $b=0$. After an even number of these
intervals the multiplier is thus proportional to the initial one.

In $2g$ steps there are an even number of the indicated intervals,
since the labels and uniformity tests repeat after $g$. Therefore the
injective multiplier returns to a positive multiple of itself
translated by twice the generator. Twice a generator is a generator
here because the size of $A$ is odd. This contradicts the observation.
Hence every interval is uniform. In this case there are only singleton
blocks, all with constant odd count.

### One center

Let the center be $A$. There must be both $AB$ and $AC$ since all
axes occur. At the block boundaries we have $\Delta_B\Delta_C Y=0$.
Indeed (3) and singleton $A$ steps simply multiply this difference
by the branch multiplier at each level. After an entire period
the difference would be multiplied by $3^s/2^n\ne1$ yet return to
itself. This argument works even without a singleton.

The vectors $V_B(A),V_C(A)$ of differences therefore satisfy the
same equation (5) as in [the interval calculation](Three-shifts.md#3-passing-through-the-singleton-times).
Combine repeated uses of a pair with only singleton $A$ blocks
between, as there. The intervening multipliers are constant and
the sign partition on $A$ stays the same. In cyclic order the
combined transformations alternate between $AB$ and $AC$.

Write $\sigma_i$ for their center signs and $\lambda_i$ for the
singleton multiplier between transformations $i$ and $i+1$,
using $1$ for an empty gap. Use cyclic indices and put
$f_i=\sigma_{i-1}\sigma_i/\lambda_{i-1}$.
For the vector on the axis changed additively at $i$, the two
adjacent transformations scale it and require a pure sign times
an injective vector at their boundaries. Division by $\sigma_i$
as in (6) gives

$$
                 f_{i+1} U'=(m_i/f_i)U+G_i .               \tag{4}
$$

The entries away from the base level of $U,U'$ are nonzero.
Thus if one $f_i$ is nonconstant, every $f_i$ is nonconstant.
Subtract (4) at two levels with different values to see that
$U,U'$ are proportional. The line of the outside difference
vector then passes unchanged from one use of that axis to the
next, since all other operations just scale it. At least one
outside axis has size at least three, and after $g$ steps this
would give an invariant line represented by an injective vector.
This is impossible.

All $f_i$ are therefore constant. Their signs show that the
partitions of all $\sigma_i$ agree, and their magnitudes show that
every $\lambda_i$ is constant. Thus **all** blocks have constant
odd count. Also translation by the generator preserves a single
nonconstant partition of $A$ up to exchange. It must exchange its
two classes, so $h_A$ is even and the sign alternates around the
axis, as claimed.

## 4. Counting and tests

Start at any block boundary. Since the labels repeat after $g$,
the next $g$ steps consist of whole blocks. In both cases above
the total odd count is the same for every grid point. The offsets
are precisely the multiples of $g$ modulo $n$. Adding over the
grid gives (1). All labels are singletons, or all pairs involve
a common even-sized center. This proves the additional parity
assertion as well.

The [checker](../experiments/cycle_rank_certificate.py) tests all
triples of different prime-power axes dividing the indicated periods.
When $M\nmid s$ it checks that some active order fails to divide
$n/h_i$ for all three indices simultaneously. The tests include
the period-180 example and a period-2520 word with 17 such grids.
The [period-9240 word](Four-shifts.md#5-a-test-that-fails-without-reduction)
gives examples of actual missing interactions. These checks do
not formalize the global argument. The Lean coverage of the local
lemmas is listed in [the audit](FORMALIZATION.md).
