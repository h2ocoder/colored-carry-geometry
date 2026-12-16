# Single-line zero lifts with polynomial total counts

16 December 2026 · [Exact compressed witness](../experiments/drop_polynomial_line.py)
· [Power-length zero runs](Drop-power-lifts.md)
· [Prescribed convergents with a branch](Drop-convergent-branch.md)

## Theorem

The side child can be removed if we allow a polynomial budget on
the total counts instead of prescribing the reduced count ratio
to be a continued fraction convergent.

There are arbitrarily large positive integers $m$ and entirely
single-line exteriors with the following properties.

* All odd-to-odd exponents are at most four. For the chosen
  $s=2q$, $N=3q+n$ and $g=\log_2(9/8)$ the drift is
  $\delta=n-qg>0$, with $\delta\asymp 1/m$. We can choose counts
  with $m<q<m^{13/12}$ on an unbounded sequence of examples.
* For a positive absolute $\sigma$ there are $\gg(\log m)^\sigma$
  consecutive canonical zero lifts after uniqueness. Both the
  ordinary cut and the cut padded by the next $O,H$ give the
  same integer, and it passes the real hull of the missing
  standard placements at every cut in the run.
* At the very next layer the real hull forces either the smallest
  or the largest standard placement, while the forward bits
  of the integer exclude that placement.
* Exponentially many distinct nonintegral positive rational
  returns of these same counts have the exposed words and
  minima $m'$ with $m'\equiv m\bmod M$, where $M$ is the final
  padded modulus, and $0<|m'-m|<2^{-\Omega(q)}$. Every such
  rational return obeys the shared-landing avoidance tests
  at two and three. All but a vanishing fraction of suitable
  choices can also have reduced denominator of
  $N-O(\sqrt{N\log N})$ bits.

For every sufficiently large even exterior depth (rather than
a subsequence), the proof gives $q<m^{44}$.
The same integer example need not meet the five-prime and global
pairwise spacing tests. The whole line here allows all standard
placements after the exposed pairs. The counts are chosen after
the exterior. No assertion is made that $n/q$ is itself a convergent,
and the cycles in this result are rational.

## 1. Expose paired switches before choosing the drift

Use $O=11,A=110,H=1000,Z=11000$ and the shortened map.
Number levels from outside inward, write
$Q_j=\lfloor j/g\rfloor$, $Q_0=0$, $b_j=Q_j-Q_{j-1}-2$.
The [power theorem](Drop-power-lifts.md) supplies even depths $D$
with paired placements $(1,2)$ or $(2,1)$ at each pair (one three
in a pair can be left unswitched). The exterior words are
$$
 L_j=\prod_{i=1}^j OA^{p_i},\qquad
 R_j=\prod_{i=j}^{1}A^{b_i-p_i}Z
$$
in the indicated order. Put $M_j=2^{|L_j|}3^{o(R_j)}$, with
$o$ counting ones, and $M=12M_D$.
For every sufficiently large even $D$ the switch theorem gives
a least positive representative $m$ for $L_D O,H R_D$, with
$$
 \log_2 m=\log_2 M-\Theta(D^\sigma),\qquad \sigma>0,
$$
and $m<M_j$ through a final run of $\gg D^\sigma$ layers.
All earlier exposed boundaries are integral by the affine
equations. Their actual first-drop geometry will follow after
the drift choice.

At the deepest cut let the exterior slopes be $a,c$, the
boundary values be $u=L_D(m),y=R_D^{-1}(m)$, and $P=ac$.
The full prefix has $13D/2$ bits and $5D$ ones, so
$$
 a=(59049/8192)^{D/2},\qquad
 \log_2 M = \left(\frac{13}{2}+
                  (2/g-5)\log_2 3\right)D+O(1)=c_M D+O(1).
$$
Write $c_a=(10\log_2 3-13)/2$. These constants satisfy
$12c_a<c_M$. For example use $\log_2 3<317/200$ and $g<17/100$,
which give $c_M-12c_a>84.5+(200/17-65)(317/200)>0$.
In particular
$$
             a<m^{1/12}\quad\text{for all sufficiently large }D.
                                                               \tag{1}
$$
The point of the fixed paired count is to control the cost of
the real interval as well as the CRT modulus.

## 2. Select a narrow interval of attainable drifts

For the moment allow $z=2^{-\delta}$ to vary. The shifted
normalized offset $C=B-5+5/\lambda$ of the missing middle has
target
$$
 C_D^*(z)=P(y+5)/z-u-5 .
$$
For the next few levels continue the floor counts $Q_j$,
independent of $z$. Denote their products of exterior slopes by
$P_i=2^{Q_i g-i}$. Along these levels the shifted recursion is
$$
 C_i=15P_i/(4z)-20/9+t_{p_{i+1}}C_{i+1},
 \qquad t_p=(4/9)(8/9)^p.
$$
This is [the offset formula](Drop-offset-support.md#1-a-coordinate-in-which-a-placement-only-rescales-the-tail).
The extrema use all zeros or all maximal allowed placements.
Compute the first twelve translations along either extreme,
giving a function of the form $A_0/z-B_0$. Here $A_0,B_0=O(1)$
because each $P_i\in(8/9,1)$ and every $t_p\le4/9$.

Choose which extreme as follows. Directly evaluate the next
three binary steps of the integer from the input immediately
after the next opening $O$. If these three bits equal 111,
prescribe the largest placement $p_*=b_{D+1}$ in the real test.
Otherwise prescribe $p_*=0$. The opening $O$ is available by the
padded CRT condition. A zero placement must start the next child
with 111 (its $O$ and its following 1). Every positive placement
has a simple block $A=110$ immediately after the opening. Thus
the selected placement is impossible for the integer.

For the lower extreme choose the interval of $z$ on which
$$
 C_D^*(z)-(A_0/z-B_0)\in(12/1000,17/1000).
$$
For the upper extreme choose instead $(-17/1000,-12/1000)$.
The first strict inequality at $z=1$ on the lower side follows
from the unshifted affine identity: $C_D^*(1)= -af-c_L+5(P-1)$,
where $f$ and $c_L$ are the exterior intercepts. In fact
$C_D^*(1)-A_0+B_0=-\Theta(a)$, since $P\le1$, $f=O(1)$ and
$c_L/a$ is bounded above and below by positive constants (the
opening contributes $5/9$, all growth factors exceed two).
The rational function to be put in the chosen strip is
$(P(y+5)-A_0)/z-u-5+B_0$ with positive numerator
$\Theta(am)$. Indeed $c y=m-f$ and $u=am+c_L$.
Solving the two linear equations in $1/z$ therefore gives an
open interval of $z$ with
$$
            0<1-z\asymp 1/m,\qquad |I_z|\asymp (am)^{-1}.
$$
Under $\delta=-\log_2 z$ this gives an interval $I_\delta$ of
width $w\asymp (am)^{-1}$ at distance $\asymp 1/m$ above zero.
No arithmetic irrationality is needed for these estimates.

## 3. Choose actual integer counts at polynomial cost

For any convergent $p/Q$ of $g$ with $Q>8/w$, use a grid of
multiples of $1/Q$ to hit $I_\delta$. Pick $j/Q$ within $1/Q$
of its midpoint, and choose $q$ in $[Q,2Q)$ satisfying
$$
             qp\equiv-j\pmod Q,\qquad n=(qp+j)/Q .
$$
Then
$$
 |n-qg-j/Q|=q|p/Q-g|<2/Q .
$$
This is strictly inside $I_\delta$. Such counts are obtainable
without trying an exponentially large range of $q$.

Use the [elementary two-sided estimate](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
$\|kg\|\gg k^{-40}$ (here and below the constants are absolute).
For the first convergent denominator $Q>8/w$, its predecessor
$Q_-$ has $Q_-\le8/w$ and approximation error
$\|Q_-g\|<1/Q$. Thus $Q=O(w^{-40})$. By (1) we have $q<m^{44}$
eventually; also $q\gg 1/w\gg m$.

**Better bound on an unbounded sequence.** Given any sufficiently
large convergent denominator $Q$, choose the largest even $D$
with $K 2^{(c_M+c_a)D}<Q$, for an absolute constant $K$ large
enough to ensure $8/w<Q$. The estimates in §§1–2 are uniform
over the chosen switch words, and $am=O(2^{(c_M+c_a)D})$.
Then $\log_2 q=(c_M+c_a)D+O(1)$, while
$\log_2 m=c_M D-o(D)$. So
$$
 \frac{\log q}{\log m}=1+c_a/c_M+o(1)<13/12 .
$$
The selection is legitimate even if huge partial quotients occur.
We begin with a convergent denominator and choose the depth for it,
rather than assuming every successive convergent denominator has
a bounded ratio. The constructed $q$ in general differs from $Q$.

## 4. Complete the counts and preserve the local tests

Now fix $n,q,z$ at the selected values and put
$\widehat Q_j=\lfloor(j-\delta)/g\rfloor$ for $1\le j\le n$,
$\widehat Q_0=0$. We have $\widehat Q_n=q$. Through $D+12$ the
floors remain the original ones since both distances from $j$ to
adjacent multiples of $g$ exceed a constant times $(D+12)^{-40}$,
whereas $\delta=O(1/m)$. Every increment of $\widehat Q$ is five
or six, so the simple counts are three or four throughout.
The final level is $OA^b Z$.

At every proper cut $j<n$ the remaining slope is
$\lambda_j=2^{j-\delta-g\widehat Q_j}\in(1,9/8)$, since the
remaining block has positive token count and the logarithm is
irrational. The root slope is $z>9/10$ eventually. Each translation
in the shifted recursion for the actual finite line lies in
$[10/9,2]$, and each finite shifted offset lies in $[10/9,18/5]$.
The remainder beyond the twelve terms in §2 is less than
$(18/5)(4/9)^{12}<1/1000$.

Accordingly $C_D^*$ lies within $18/1000$ of the corresponding
hull endpoint and strictly inside the extreme child interval.
Only that placement is allowed. Indeed the distance to the
next competing extreme is at least
$(t_3-t_4)10/9>18/1000$ at the lower end, or
$(t_0-t_1)10/9>18/1000$ at the upper end. The width of the
extreme child's image is at least
$t_4(t_0-t_3)10/9>18/1000$ for a remaining child of at least
two levels. These estimates are independent of the placements.
At all earlier cuts the formal offset is inside the finite hull
by composition, using the already prescribed outer choices.

To verify actual geometry of the hull endpoints and completions,
take any completion of the exposed words with these counts.
Its full normalized offset $B$ satisfies $1/2<B<5$ for large
$m$, from the shifted-coordinate bounds. Hence the unique
positive rational fixed point $m'=zB/(1-z)$ satisfies $m'\asymp m$.
Each odd denominator divides $2^N-3^s$, a unit at both two and
three, and rotation gives a genuine shortened rational orbit
as in [the earlier proof](Drop-spine-spacing.md#2-an-infinite-family-with-a-single-line-of-nested-blocks).

At depth $j$, the input strictly exceeds $(9/4)^j m'$ by
positivity of the opening and simple block gains. The normalized
offset $B_j$ is bounded by five, so the additional log gain is
$O((4/9)^j/m')$. Up to $R=\lceil C_1\log_2 m\rceil$ the same
floor calculation gives a gap $\gg R^{-40}$ to the uncorrected
upper log gain $g$, much larger than the correction. Beyond $R$
the gap is $\gg q^{-40}$ by the same elementary estimate on the
remaining counts. Take $C_1$ sufficiently large that
$(4/9)^R/m'=o(q^{-40})$ using $q<m^{44}$. Every proper block
therefore increases strictly by a factor below $9/8$, and the
full block returns to its start. The [tree geometry](Drop-spine-spacing.md#3-the-geometry-and-the-first-drops)
then proves the unique minimum, least period, and both shared
distance tests at two and three for every completion.

The [relaxed real bounds](Drop-middle-interval.md) follow for
every point in the hull by convexity of the normalized offset.
They also give the strict global upper bound for the selected
minimum. Through the final zero run the spacing
$a_j M_j(1-z)$ grows beyond three uniformly since $M_j>m$,
$m(1-z)\asymp1$, and $a_j$ grows exponentially in $j$.
Thus the sole surviving candidate meets the return interval
as well as both congruences. The next real choice is excluded
by its forward bits regardless of the backward test.

## 5. Exact failure can be exponentially close at these same counts

After taking the forced extreme real choice, use the overlap
of adjacent child intervals for all $0\le p\le b$ from
[the offset support proof](Drop-offset-support.md#3-two-other-choices-of-alphabet).
We can repeatedly invert a containing interval through half
the remaining line ($\lfloor(n-D)/2\rfloor$ levels), leaving
an interval of width at most $18/5$. Every subsequent completion
then has error at most $(18/5)(4/9)^{\lfloor(n-D)/2\rfloor}$ at
cut $D$ in the shifted offset. The complete normalized offset
error is this divided by $a$, giving
$$
 0<|m'-m|\le
 \frac{18}{5a(2^\delta-1)}(4/9)^{\lfloor(n-D)/2\rfloor}
 <2^{-\Omega(q)} .
$$
The forced next choice has different binary bits from the
integer, so equality is excluded. Exterior parity and ternary
inverse equations imply congruence modulo $M$ by inverting the
rational denominator. All the remaining choices can be binary,
giving exponentially many distinct rational words, with the
minimum as the unique starting position. The central-offset
gcd argument of [Drop-spine-spacing](Drop-spine-spacing.md#5-comparing-real-distances-and-bounding-denominators)
applies unchanged with the outer choices frozen. In particular
vary the last $\lceil2\log_2 N\rceil$ nonterminal placements:
their distinct integer offsets have size $2^{O(\log N)}$ and
the pairwise gcds of their cancellation factors against
$2^N-3^s$ are $2^{O(\log N)}$. Bounding the product by the lcm
times the pairwise gcds excludes all but a vanishing fraction
with more than $O(\sqrt{N\log N})$ canceled bits.
 
The return equation can therefore be missed by exponentially
little at polynomial counts, with a canonical CRT representative
already fixed. This is stronger than just occupying a point in
a loose interval. It cannot exclude a different integer realization
elsewhere in the parameter space.

## 6. Why the prescribed-convergent and joint-rank targets remain

Without a side child, at canonical scale $M\asymp m$ up to
subexponential factors in $D$, the normalized CRT target for a
fixed drift has width of order $1/a$ times $m/M$, exponentially
small in $D$. The earlier switch Fourier bound reaches intervals
only of width $\exp(-\Theta(D^\sigma))$. Selecting the drift
after the switches repairs this scale mismatch and §3 limits the
count cost, but does not place the count ratio among the convergents.

The paired forward recurrence has constant slope and affine
numerator $71225+5760e_i$. The backward slope depends on the
two simple counts, being $2^{3(b_1+b_2)+1}/3^{2(b_1+b_2-1)}$
for this paired family (equivalently $2^{3(b_1+b_2)+1}/9^{b_1+b_2-1}$).
Hence the constant-coefficient forward rank proof cannot simply be
applied to the backward values using the same shift polynomial:
the right coefficients do not commute with shifts. One can cancel
weighted offsets over windows with matching coefficients as in the
[weighted tests](Drop-weighted-windows.md), but this requires a
dependence that the high-rank schedules need not possess.
The polynomial-count examples continue to satisfy both exterior
maps through the stated runs, so neither a rank restriction that
holds there nor a polynomial count budget alone supplies the
missing universal contradiction.

## 7. Exact compressed certificate

Run `python3 experiments/drop_polynomial_line.py`.
It reconstructs the published 670-level mask from the prior switch
checker, calculates both exteriors and the twelve-term strip,
and obtains actual $n,q$ by a continued-fraction grid.
The logarithms are enclosed by fixed-point rational bounds and
the inequalities on drift are verified with integer cross products;
the enormous full word is never expanded.

The witness has 11,471-bit $m$, 12,439-bit $q$ and 12,436-bit $n$.
In this specific example $m<q<m^{12/11}$ (the stronger asymptotic
subsequence exponent need not hold at this particular depth).
Cuts 666 through 670 give exactly the same least simultaneous
representative with both paddings, with strict real intervals and
lattice spacings above three. At cut 670 the real hull requires
placement zero, which would give 111 after the opening.
Direct binary simulation of the integer gives 100 there.
The checker verifies the actual counts and the precise inequalities
for this finite exterior. Full exponential-size rational completions
are supplied by the proof, not expanded or numerically tested.
