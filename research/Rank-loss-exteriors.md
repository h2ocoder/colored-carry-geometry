# Long zero lifts with high rank at every exposed odd integer

16 December 2026 · [Switch checks](../experiments/rank_exterior_checks.py)
· [Four marked positions](Rank-loss-spacing.md)
· [Five-prime polynomial counts](Drop-polynomial-primes.md)

## Result

The first-drop, real and congruence conditions in the
[five-prime construction](Drop-polynomial-primes.md) are compatible
with **zero** large prime-index losses on the entire exposed
integer arc. Here a large loss means $R(z)\le z^{9/10}$,
where $R$ multiplies the one-based prime indices with multiplicity.

More precisely one may retain all the conclusions there and require
$$
       \min_z\frac{\log R(z)}{\log z}
          \ge 1-O((\log D)^2/D^\sigma),                          \tag{1}
$$
where $D$ is the final exposed depth, $\log m=\Theta(D)$,
$\sigma>0$ is a small absolute constant, and $z$ ranges over
the minimum and every odd input bit in both integer exteriors,
including the extra opening and closing. This controls
$\Theta(\log m)$ consecutive odd visits around the minimum.
Counts satisfy $m<q<m^{201}$, $s=2q$, $N=3q+n$ and
$n-q\log_2(9/8)\asymp1/m$.

There are still $\gg D^\sigma$ consecutive zero lifts of the
unique integer candidate in the relaxed interval. Exponentially
many **nonintegral** rational returns obey the five shared-landing
tests, the pairwise spacing bound, the exponent cap of four and
$0<|m'-m|<1/m$. They may also be required to avoid large fixed-prime
powers throughout their entire orbits in the sense of §4.
We do not evaluate the integer rank map at a rational input.

The new point is that a residue test on a state **inside** an
exterior can be added before the integer representative is selected.
Choosing an arbitrary bigger lift would destroy the height test.

## 1. A third modulus at an arbitrary slot

We give the changes to [the switch construction, §§1–3](Drop-prime-switches.md).
The unreserved bits have already been fixed as in
[the spacing argument](Drop-prime-completions.md#3-choosing-the-outer-bits-without-knowing-the-counts).
Only the reserved binary choices are random. Each choice substitutes
a pair of flanks, preserving both lengths and odd counts separately.
Use $M=2^K3^F$ for the padded modulus, with $K$ forward bits
and $F$ backward odd decisions. For now omit the condition
$m\equiv1\bmod385$.

Index a slot by flank, group and bit offset. Freeze the choice
in its group if necessary, so the partial word and the parity
within that group are fixed. For $Q$ coprime to six prescribe
that state's residue $t_0\bmod Q$. The induced class of $m$ is

* $(2^k t_0-C)/3^l$ from the prefix through the point just before
  a forward slot, with action $(3^l m+C)/2^k$,
* $(3^f t_0+V)/2^r$ from a backward slot with remaining suffix
  action $(3^f z+V)/2^r=m$.

All divisions here are by units modulo $Q$. Together with the two
original congruences this determines a representative modulo $MQ$.
Its normalized value on the circle is an affine sum of independent
switch bits. In CRT coordinates, the old binary and ternary shifts
are multiplied by the inverses of $Q$ on their respective groups.
The new component is the change of the induced class times
$M^{-1}\bmod Q$, divided by $Q$.

Write $x_i,y_i$ for the new binary and ternary shifts, counting
reserved groups from inside out. Absorb the additional component
into $x_i$ for a forward slot and $y_i$ for a backward slot.
On the inner side of that slot the added component is zero.
On the outer side it satisfies the very same integer relation
as the component it joins. Indeed the prefix through the slot
is obtained by omitting a common inner continuation. For any two
outer switches the offset changes in the full left word equal
those in the truncated word multiplied by the same power of three.
On the right the corresponding common factor is a power of two.
The inverses in the two induced classes are independent of the
switches. Thus the relations
$$
     b x_{i+1}=a x_i,\qquad d y_{i+1}=c y_i
$$
with exactly the signed tuples of the switch proof hold on each
side. The comparison can be made after clearing denominators.
In particular it never requires the offset changes themselves
to be units modulo $Q$.

For the first input of the padded closing we may separately test
divisibility by $3^j$. Its value is $(2^U m-V_{\rm full})/3^F$,
where $U$ is the full suffix length. Extend the ternary modulus
to $3^{F+j}$ with the same numerator condition. This changes
neither relation. Every other odd slot is already a unit at
three, as the output after at least one odd decision and possibly
some halvings. The minimum has the returning suffix.

## 2. Local probability on a short interval

Set $t=\lfloor D^\sigma\rfloor$, $H=2^t$ as in the five-prime
switch proof, and $X=H^{1/4}$. Work uniformly for $Q\le X$
and for the separate ternary extensions $3^j\le X$.
The binary part of the order of $x_i$ is unchanged because the
added component has odd order. Its full order lies between
$2^{40000000 i}$ and $X\,2^{500000000 i}$.

The [common-window argument](Drop-power-lifts.md) now applies
with the constants from [the variable-group proof](Drop-prime-switches.md#3-carrying-over-the-power-bound).
Discard the geometric range intersecting the frozen group or
crossing the change of rule. This costs at most one of the
disjoint ranges $[i,10^9 i]$. There are still at least
$(\log D)/50$ usable ranges for large $D$, taking the starting
indices in geometric progression of ratio $10^9+1$ above
$32(t+\lceil\log_2 T_0\rceil+1)$, where $T_0$ is the fixed
determinant product. In the rational-separation argument the
initial nonzero error is now at least
$2^{-500000000i}/(XH)$. Doubling through $10^9i-i-8t$ transitions
still gives a contradiction. No other change is needed to the
separation, bin coding or Hölder steps. Hence for the normalized
representative distribution $\mu$,
$$
  \sum_{h=1}^H|\widehat\mu(h)|
     \le(1+O(D^{-\epsilon^2/400}))^{8t}-1=o(1)
$$
with $\sigma=\epsilon^2/1000$ as there. The same estimate holds
for the ordinary CRT and the original additional class at 385.

For clarity this implies $\mu(J)=(1+o(1))|J|$ uniformly on arcs
of length at least $H^{-1/2}$. Square the Fejér kernel of order
$\lfloor H/2\rfloor$ and normalize to integral one. Its degree
is at most $H$, its normalizer before division is $\asymp H$
by the triangular Fourier coefficients, and its mass outside
distance $H^{-3/4}$ is $O(H^{-3/4})$ by integrating
$O(H^{-3}\|x\|^{-4})$. Convolution with $\mu$ has uniform density
$1+o(1)$ by the displayed sum. Enlarge or erode $J$ at both ends
by $H^{-3/4}$ and use the tail estimate to sandwich $\mu(J)$.

Let $I=[1/X,2/X]$. Requiring the ordinary least representative
to have $m/M\in I$ and the slot to meet its residue is exactly
the event that the enlarged normalized representative belongs
to $I/Q$. This arc has length at least $H^{-1/2}$. Therefore the
joint probability is $(1+o(1))|I|/Q$. Freezing the containing bit
and averaging the bounds preserves the upper estimate, also
when that slot is odd in only one choice. For the unmarked
minimum condition $m\equiv1\bmod385$ the joint probability with
$I$ is $(1+o(1))|I|/385$. Consequently after imposing this last
condition and $I$, the chance of any particular tested residue
at any one slot is at most
$$
                      (385+o(1))/Q.                              \tag{2}
$$
Here we dropped the 385 condition in the numerator, so shared
prime factors with 385 cause no problem. The separate ternary
test has the same bound with $3^j$ in place of $Q$.

## 3. Simultaneous control of all the exposed ranks

Write $Y=\exp(\log X/(100\log D))$. If the part of an odd slot
supported on primes in $[5,Y]$ is at least $X$, it has a divisor
$Q\in[X/Y,X]$ supported there. Take successive prime factors
until reaching $X/Y$. With $\alpha=1/\log Y$,
$$
 \sum_Q Q^{-1}
  \le e D^{-100}\prod_{5\le p\le Y}(1-p^{\alpha-1})^{-1}
  \le e D^{-100}(1+\log Y)^{2e^2}.
$$
Indeed $p^\alpha\le e$, $-\log(1-e/p)\le 2e/p$ for $p\ge5$,
and $\sum_{p\le Y}1/p\le e\log\zeta(1+1/\log Y)
\le e\log(1+\log Y)$ by the Euler product and integral bound.
By (2) the union over all $O(D)$ slots costs $o(1)$. For the
possible extra factor of three at the padded closing, exclude
divisibility by the largest power of three at most $X$, also
at cost $o(1)$.

All the exposed values have $\log z=\Theta(D)$. This follows
from $m=M^{1-o(1)}$, the expanding forward levels and inverse
levels, and the bounded number of steps per level. Small primes
contribute at most $2\log X$ to $\log(z/R(z))$. For larger ones
$\log(p/\pi(p))/\log p=O(\log\log Y/\log Y)$ uniformly by
[the elementary prime estimate](Successor-rank-loss.md).
These give (1).

The new interval still puts $m$ below the plain modulus
$\lfloor t/200\rfloor$ levels before the padded cut since
$12(2^{14}3^{10})^{t/200}2/X\to0$. The unreserved bits were
chosen to preserve spacing for every reserved choice. Once these
reserved bits have been chosen, the entire count selection and
completion in [the polynomial proof](Drop-polynomial-primes.md)
therefore apply. Only $m=M^{1-o(1)}$, its residue, and its
position below those moduli were needed from the switch step.

## 4. Even the missing rational states can avoid large prime powers

Fix a finite set $S$ of primes at least five. For the same
examples one can additionally require at **every** odd rational
state $z'=n'/h'$ in lowest terms
$$
       \sum_{p\in S} v_p(n')\log p=o(\log z')
$$
uniformly as $D\to\infty$. In fact every reduced numerator has
$\log R(n')/\log n'=1-o(1)$ uniformly. The denominator is still
exponentially large. These are statements about numerators,
without asserting local integrality at primes dividing $h'$.

Here is the argument for the free tail after count selection,
before imposing spacing or denominator success. Use the independent
group choices from the [spacing proof](Drop-prime-completions.md).
Index a position by group depth $j$ from outside and offset in
its flank, including the fixed center at maximum depth. There
are $O(1)$ positions at each depth and $\log z'\gg D+j$ by
level growth. Put $t_j=\lceil1024\log_2(D+j)\rceil$. There are
far more than $2t_j$ free innermost groups since the total is
$\Theta(q)$ and the fixed outer stretch is polynomial in $D$.

Select one of the first two disjoint batches of $t_j$ groups
starting from the innermost free group, avoiding the group of
the position. Freeze all other choices. The raw numerator of
the cyclic rotation has the form
$$
                    C_0+U L+V R
$$
where $L,R$ are the integer offsets of the complete left and
right batch flanks. The queried position cuts neither flank.
The multipliers $U,V$ are products of powers of two and three,
independent of the selected choices. This follows by composing
the rotated affine maps with their fixed lengths and odd counts.
Both offsets lie in $[0,2^{5000t_j})$ by the group size bounds.

For a prime $p\ge5$ use the smallest power $p^a>2^{10000t_j+2}$.
All pairs $(L,R)$ giving divisibility by $p^a$ lie on a single
real line if there are at least two distinct pairs. Indeed each
three-point determinant vanishes modulo $p^a$ since $U,V$ are
units there. Its absolute value is at most $2\cdot2^{10000t_j}$.
So it vanishes over the integers.

To bound the preimage of **any** such line, keep every 32nd
choice in the batch and freeze the rest. Write $r=\lfloor t_j/32\rfloor$.
The changes of $L$ for these choices have strictly increasing
2-adic orders in outside-to-inside order, and those of $R$ have
strictly decreasing orders. Indeed the contribution is the
local change times two to the number of preceding flank bits
and an odd multiplier. Preceding bit counts change by at least
$32\cdot192$ between retained groups, while nonzero local
changes have orders below 5000. For a line $aL+bR=c$ with
integer coefficients, compare the two orders after multiplying
by $a,b$. When both are nonzero they can tie at most once.
On one side of that crossing at least $(r-1)/2$ choices have
distinct orders of the combined change, since the smaller order
wins strictly. A zero coefficient makes this easier. Subset sums
on those choices are distinct by the term of least order in a
difference. Thus the fraction on the line is at most
$2^{-(r-1)/2}$. A singleton is covered by the same bound.

For every prime $5\le p\le\sqrt{D+j}$ and all slots at depth $j$,
the union of failure probabilities summed over all $j$ is
$O(\sum_{j\ge0}(D+j)^{1/2-16})=o(1)$. Reduction cannot increase
a numerator valuation. These small primes contribute at most
$O(\sqrt{D+j}\log(D+j))$ to the log loss. The remaining primes
give relative loss $o(1)$ by the same elementary estimate.
The raw numerator for an odd rotation is coprime to six,
and $\log n'\ge\log z'$. This proves both assertions. The
spacing test retained more than half the tails and the denominator
test lost a vanishing fraction, so the new requirements can be
imposed simultaneously.

## Scope

The integer exterior and rational completion are different paths
with compatible local data. Even this simultaneous control leaves
the exact integer offset unsolved. Two complementary constructions
give [bounded rational excursions with prescribed local integrality](Rank-rational-balanced.md)
and [linear periods with no denominator cancellation](Successor-balanced.md).
