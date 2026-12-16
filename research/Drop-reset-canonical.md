# A prescribed ternary failure after canonical resets

16 December 2026 · [Fixed-count theorem](Drop-reset-root.md)
· [Earlier polynomial counts](Drop-polynomial-line.md)
· [Power-length CRT lifts](Drop-power-lifts.md)

In the [prescribed-count theorem](Drop-reset-root.md) the integer
is unique in its real interval but far above the least positive
CRT representative. If the counts can be chosen **after** the
exterior, even the least representative can have all the following
properties. There is an absolute $\tau>0$ and an unbounded sequence
of examples with $m<q<m^{13/12}$.

* The same integer $m$ passes the two valuation tests through
  $\gg(\log m)^\tau$ complete paired resets after becoming
  canonical. The final cut $D$ is low. The placements in these
  resets can be prescribed arbitrarily.
* The forward bits and the paired real hull decoder still agree for
  another $\gg(\log m)^\tau$ pairs, also prescribed in advance.
  Yet at $D$ itself the ternary test demands the other placement.
  Both predictions separately are valid. Their weighted sum misses
  $6b+17$ by exactly six in absolute value.
* If all standard placements are allowed after that extra paired
  forecast, there are positive nonintegral rational returns of
  these counts within $2^{-\Omega(q)}$ of $m$.

This strengthens the binary mismatch in the earlier construction
by separating the two arithmetic tests while keeping a much longer
real and forward match. It leaves open the simultaneous requirement
of canonical lifts and prescribed convergents on one line.

## 1. Terminal data and the size of the integer

Initially take $Q_j=\lfloor j/g\rfloor$ and
$b_j=Q_j-Q_{j-1}-2$, with $g=\log_2(9/8)$.
Use even depths $D$ with $\{D/g\}$ in a compact subinterval
of $(0,2(6-1/g))$. There are bounded gaps between these depths
by irrational rotation. Write $a=(59049/8192)^{D/2}=\mu^{D/2}$
and $M_D=2^{13D/2}3^{2Q_D-5D}$.

Put $s_0=\lfloor D^\tau\rfloor$, $H=2^{s_0}$ and
$h=\lfloor s_0/200\rfloor$. Specify the next $h$ pairs on the
forward side, including three bits 111 at the following boundary.
This fixes $u_D$ modulo $2^A$, $A=13h+3$. If the first of these
placements is $p$, take $p_*=3-p$ and specify the inverse side
as in [the mismatch proof](Drop-reset-root.md#5-the-first-incompatible-layer-can-be-prescribed),
with $B=2(b_{D+1}-p_*)+4$. Thus $y_D$ is fixed modulo $3^B$.
These independent terminal data extend $7\bmod8$ and $1\bmod9$
and cost the factor $J=2^A3^B$. They are intentionally incompatible
one layer deeper.

Fix all pairs except the pairs of fours with distance $t_i$ from
the cut between $D^{1/3}$ and $D^{2/3}$ pairs, as in the
[fixed-count argument](Drop-reset-root.md). For some switch mask
the least positive representative satisfies
$$
                H^{-1/2}<m/(JM_D)<3H^{-1/2}.                  \tag{1}
$$
Here is a direct verification that the [power-length proof](Drop-power-lifts.md)
still works with the extra terminal bits. The CRT phases are just
$x_i+y_i$ in (3) of the fixed-count argument, with **no real
correction**. The same two recurrences and two determinants apply.
The order of $x_i$ is
$2^{A+6+13t_i}$ by $U_i=(45/64)\mu^{t_i}$ and the odd multiplier
in that congruence.

In a block of $\lceil 40 t_i\rceil$ consecutive switches inside
the band there must be a common detecting window of length $8s_0$.
Otherwise, exactly as in the common-window argument, $T x_j$
at every window start has a rational approximant of denominator
at most $H$ and the centered errors expand exactly by a factor
greater than two per step. At the first index $i$ the error is
nonzero by the displayed order and $t_i\gg s_0$, and has magnitude
at least $1/(H2^{A+6+13t_i})$. Expansion to the last window
start makes it greater than one. Here take $\tau<1/3$.
There are $\gg\log D$ disjoint such blocks since gaps between
switches are at most two pairs. With $\tau$ small enough the
same bin count and Hölder bound give a sum of absolute Fourier
coefficients $o(1)$ up to $H$. The Fejér kernel at $2H^{-1/2}$
has mean $1+o(1)$ and is at most $1/4$ outside radius $H^{-1/2}$,
proving (1).

In particular $m<M_{D-2h}$ eventually. Indeed each layer costs
at most 209952 in the plain modulus and
$13h+2h\log_2(209952)<s_0/2-O(1)$ for large $D$.
At all cuts from $D-2h$ to $D$ the plain and padded classes
therefore give this very same least integer. The last $h$ pairs
are far outside the switch band. The spacing for a unit change
of plain class in the intercept is $2^{3Q_j+j}(1-z)$, which
will exceed three throughout this run since $M_j>m$,
$(1-z)m\asymp1$ and the left slope grows exponentially.

## 2. Choose the drift without spoiling the additional forecast

Let $P_j=9^{Q_j}/2^{3Q_j+j}$, $z=2^{-\delta}$ and
$\lambda_j=z/P_j$. For the moment allow $z$ to vary in a
neighborhood of 1 of size $O(1/m)$, including 1. All the
proper slopes used through depth $D+2h+10$ stay strictly between
1 and $9/8$ by the two-sided log bound in
[the polynomial proof](Drop-polynomial-line.md). The current
integer requires $d_D^*(z)=y_D-z u_D/P_D$.

At depth $D+2h$ one can place an interval of constant positive
width entirely inside the paired hull, with both endpoints affine
in $z$ and of bounded derivative. To see this, use two trial
choices of five pairs differing in the first pair only. The first
translation difference is greater than $0.049$ by
[the lookahead proof](Drop-phase-lookahead.md). Use an arbitrary
common shifted tail between 0 and 5 after those five pairs.
Its effect has width at most $5(9/8)\mu^{-5}<0.001$.
Thus the interval between the upper bound of the lower trial
and the lower bound of the upper trial has positive width even
before choosing the rest of the counts. Take its middle third.
Affineness follows from (4) of [the phase proof](Drop-phase-lock.md)
because all $P_j$ are fixed.

Pull this interval out through the $h$ prescribed pairs by the
intercept recursion. Its two endpoints at $D$ remain affine with
bounded derivatives, since the coefficients of $z$ in individual
translations are bounded and the tail multipliers are below $1/2$
per layer. The width is $\asymp\mu^{-h}$ by telescoping their
product, which is $P_{D+2h}/(P_D\mu^h)$. This is an interval of
the paired hull selecting the required pairs successively by the
gap between the child hulls. Use a fixed common innermost order
if there is a leftover layer before the terminal node.

At $z=1$ the required $d_D^*$ is $-\Theta(a)$, since
$u_D=a m+c$, $P_D y_D=a(m-f)$ for $c/a$ bounded above and
below by positive constants and bounded nonnegative right
intercept $f$. Its derivative is $-u_D/P_D=-\Theta(am)$.
Solving for the crossing of the two affine endpoints therefore
gives an open drift interval of width
$$
                   w\asymp (am\mu^h)^{-1},
           \qquad \delta\asymp1/m .
$$
This is the only change in the count selection. In particular,
with $c_M=13/2+(2/g-5)\log_2 3$ and
$c_a=(10\log_2 3-13)/2$ we have
$\log_2 m=c_M D-\Theta(s_0)$,
$\log_2(1/w)=(c_M+c_a)D-\Theta(s_0)$ by (1) and $h\le s_0/200$.
Indeed the positive contribution of $13h+h\log_2\mu$ is below
$0.08s_0$.

Given any sufficiently large convergent denominator $Q$ of $g$,
take the largest eligible even $D$ with
$2^{(c_M+c_a)D}<Q$. Bounded gaps give
$\log_2 Q=(c_M+c_a)D+O(1)$, hence $Q>8/w$ eventually.
The [grid construction](Drop-polynomial-line.md#3-choose-actual-integer-counts-at-polynomial-cost)
then supplies $Q\le q<2Q$ and $n$ with $n-qg$ in this interval.
Thus $\log q/\log m\to1+c_a/c_M<13/12$. Irrationality bounds
preserve the original floors through $D+2h+10$. The compact
low-phase choice at $D$ also persists.

## 3. Which tests pass

The arithmetic congruences at $D$ and the real interval give the
whole prefix by [band propagation](Drop-reset-transfer.md).
All prescribed real choices remain in the finite paired hulls
through the next $h$ pairs, but only the left integer path is
required there. At $D$ the inverse prediction disagrees by
construction. Every complete reset preceding $D$ in the final
$2h$ layers has passed both tests.

For nearby rational returns, keep the additional $h$ pairs and
then allow all standard placements. The target at their end lies
in the full standard hull. Apply the overlapping child argument
through half the remaining line and then complete as in
[§§4–5 of the polynomial proof](Drop-polynomial-line.md).
The remaining depth is $\Theta(q)$, with $m<q<m^{13/12}$, so
the distance to the actual rational minimum is $<2^{-\Omega(q)}$.
All proper actual gains and the two landing tests follow there
under the same count and slope bounds. Equality with $m$ is
excluded since the chosen next right flank would require
$v_3(4y_D+5)=2(b_{D+1}-p)+3$, contrary to the specified residue.
The actual rational return agrees with $m$ modulo $72M_D$
and on the longer forward bits, not on the deliberately incorrect
extra inverse digits. No integer cycle follows.
