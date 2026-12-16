# How far ahead must we read to predict a reversal?

16 December 2026 · [Phase law](Drop-phase-lock.md) · [Integer checker](../experiments/drop_phase_lock.py)

On standard paired stretches use 0 for $(1,2)$ and 1 for $(2,1)$.
Let $\lambda$ be the proper unread slope, $v=9/8$, $g=\log_2 v$,
$\phi=\log_v\lambda$, and $d=y-\lambda u$. We predict the sign of
$d-5/2$, the timing decision in [§5](Drop-phase-lock.md#5-a-reversal-clock-on-paired-stretches).
Put
$$
            \mu=3^{10}/2^{13},\qquad \tau=\log_\mu 2
                   \quad(0.35<\tau<0.36).
$$

* Given the phase and the next $k$ placements **in pairs**, the
  uncertain phases occupy at most $2^k$ intervals of total length
  $O((2/\mu)^k)$, uniformly over schedules, even if the choices
  depend on the phase. On $J$ consecutive pair starts, for $J$
  a convergent denominator of $2/g$, reading
  $\lceil\log_\mu J\rceil$ pairs leaves at most $O(J^\tau)$
  decisions open. Each tested start must have the required pairs
  ahead and an unread proper child after them.
* **No constant lookahead suffices** for every phase. For every $k$
  there are arbitrarily large finite proper words with identical
  counts and identical first $k$ pairs giving opposite signs.
  Both admit positive open integer paths, in general with different
  inputs. They can also occur inside nonintegral rational returns.
* The set of limiting phases admitting an infinite paired tail with
  $d=5/2$ has Hausdorff dimension exactly $\tau$. Infinite tails
  here describe intercept limits. No infinite Collatz path, integer
  cycle or exact half-integer finite intercept is inferred.

## 1. Positive jumps and a uniform prediction

Write $a_i$ for the product of left slopes through $i$ layers,
$P_i$ for the product of left and right slopes, $T_i=P_i/a_i$,
and $a_0=P_0=T_0=1$. At fixed placements the $a_i$ do not depend on
the counts. In particular $a_{2j}=\mu^j$ and $a_i\ge (9/4)^i$.
The count law and the recurrence for the shifted intercept $e$
from [the phase proof](Drop-phase-lock.md) give
$$
 P_i=v^{\lfloor i/g+\phi\rfloor}/2^i,\quad
 v^{-1}\le P_i\le v,\qquad
 d=D_h(\lambda)+T_h e_h,
$$
$$
 D_h(\lambda)=5(\lambda-1)
  +\sum_{i=0}^{h-1}\left(\frac{15}4\,\frac{P_i}{a_i}
                            -\frac{20}9\,\frac{\lambda}{a_i}\right).
$$
Here $0<e_h<5$ for a standard finite remainder, and the same
bounds hold for an infinite paired limit by the geometric estimates
in (4) of the phase proof. The limiting series converges uniformly.
For each fixed prefix the linear coefficient of $D_h$ lies in
$[1,5]$ since $\sum 1/a_i\le9/5$. All jumps are **upward**.
There is only one jump for each $i\ge1$ in the infinite sum,
at $\phi_i=\{i(6-1/g)\}$. They are distinct by irrationality.
Use the right-continuous convention at these artificial boundaries.

At $h=2k$ predict positive when $D_h>5/2$, negative when
$D_h+5v\mu^{-k}<5/2$. Otherwise leave the decision open.
Monotonicity with slope at least one puts the undecided set for
one prefix inside a single interval of length $\le5v\mu^{-k}$
in $\lambda$, and at most $5v\mu^{-k}/\ln v$ in $\phi$.
Taking the union over all prefixes proves the length claim.

For a convergent denominator $J$ the $J$ consecutive phases have
spacing $>1/(2J)$ by best approximation and the lower error bound
for the preceding convergent. Equivalently use the gap proof in
[the joint rank note](Drop-joint-rank.md), where for previous
denominator $b$ the two errors $a>a'$ satisfy $Ja+ba'=1$.
Each of the intervals then contains $O(1)$ sampled phases at the
stated $k$. For fixed $k$, on arbitrary increasing lengths the upper
density of uncertainty is $O((2/\mu)^k)$ by the same spacing bound
on disjoint convergent-length windows, taking their length at least
$\mu^k$ and ignoring at most one incomplete window. These are
deterministic bounds. No distribution of placements is assumed.

Covering the limiting equality set by the same $2^k$ intervals
for all $k$ gives the upper dimension bound, since
$2^k(\mu^{-k})^s\to0$ for $s>\tau$.

## 2. Separating two schedules at the same slope

Consider infinite paired schedules. Changing a single pair from 1
to 0 with all other pairs fixed increases the intercept at that
pair by
$$
 \frac{t_{b-2}}8\left(\frac{15}4-\frac{20}9\lambda_{\rm next}\right),
 \qquad t_r=\frac9{32}v^r .
$$
Indeed the product through the pair is unchanged, and only the
second translation is rescaled. Here $b$ is the first count of
that pair and the next slope is one layer later. The increase
lies between $0.049$ and $0.069$. At a common starting slope,
the effect of all later changes at that pair is bounded by
$0.069v/(\mu-1)$ by summing the later pair multipliers. Thus
if schedules first differ at pair $j$ (zero based), their
intercepts differ by more than
$$
              0.03\,\mu^{-j}.                                \tag{1}
$$
We used $T_{2j}\ge v^{-1}\mu^{-j}$. This works at one-sided
limits as well. The sign of the first difference determines the
order. In particular the two infinite schedules are distinguishable
even though the count rotation is identical.

## 3. Enough continuous crossings survive the count jumps

Take the closed slope interval $I=[1.0448,1.0455]$ and fix the first
three pairs to be $110$. The [checker](../experiments/drop_phase_lock.py)
verifies with exact rational arithmetic that no count threshold
through level 29 lies in $I$, and that all such schedules give
$d<5/2$ at the lower endpoint and $d>5/2$ at the upper endpoint.
For the latter two checks it suffices to use two further extremal
pairs and shifted tails 5 and 0. Thus each schedule has a unique
crossing location $r\in I$, allowing a jump over the target.
Formally $d(r-)\le5/2\le d(r)$.

A jump of level $i$ has size at most
$(15/4)(v-1)v\,\mu^{-\lfloor i/2\rfloor}$. All jumps from level
$i$ onward therefore total less than $2\mu^{-\lfloor i/2\rfloor}$.
The limiting function is a linear function plus these summable
steps, so it is continuous away from their locations.

Give the remaining pair choices the fair product measure, purely
to count prefixes. Process levels $i\ge30$ in order. At level $i$
discard still remaining schedules whose crossing is at distance
less than $\mu^{-s}$ from the jump in **slope**, with
$s=\lfloor i/2\rfloor$. Any two discarded at this step have
crossings separated by less than $2\mu^{-s}$. No earlier jump
lies between them, including the endpoints. Such a jump would
be at distance at least $\mu^{-s}$ from each crossing by previous
retention, or would lie outside $I$.

For $r_1\le r_2$ evaluate both functions at $r_1$.
The first differs from the target by at most its jump there,
hence at most $2\mu^{-s}$. The second differs by at most
$5(r_2-r_1)$ plus its jumps in $[r_1,r_2]$, hence at most
$12\mu^{-s}$. This works even for coincident crossings.
Their difference is at most $14\mu^{-s}$. Since $0.03\mu^4>14$, (1) forces agreement on at
least the first $s-3$ pairs. The discarded mass at this level
is at most $2^{6-s}$ given the fixed prefix. The total mass
removed is at most
$$
                2\sum_{s\ge15}2^{6-s}=1/128 .
$$
In particular positive mass remains, all crossings there are
continuous, and each gives exact equality in the infinite series.

## 4. Sharp dimension and the finite counterexamples

If $r_1<r_2$ survive, and there is a first jump by level index $i$
between them, then $\mu^{-\lfloor i/2\rfloor}\le r_2-r_1$.
Thus each schedule changes its value by at most $7(r_2-r_1)$
between the two slopes. The same bound holds when there is no
intervening jump. By (1) any two surviving schedules first
differing at $j$ have roots at distance at least
$(0.03/7)\mu^{-j}$, and cannot have equal roots. Hence the mass of
surviving roots in any interval of small length $l$ is $O(l^\tau)$,
since they share $\log_\mu(1/l)-O(1)$ initial pairs. A cover must
have sum of the $\tau$ powers of its lengths bounded below by a
positive constant. This proves the lower dimension bound in slope,
equivalently in phase since the coordinate change is bi-Lipschitz.

For any fixed $k$, two survivors share $k$ initial pairs and have
distinct crossings. Between the crossings their signs are opposite.
Take an open interval whose closure lies strictly between them. Uniform
contraction makes both signs persist after truncating to a
sufficiently long common **length** of prescribed pairs and appending
any standard remainders with the required slope bounds. The finite
proper slopes $v^{\lceil i/g\rceil}/2^i$ visit that interval for
arbitrarily large $i$, even restricting $i$ to odd numbers, by
irrational rotation. Use the two schedules at the same such $i$,
with count words determined by $i$ and terminal count four.

For either finite word of length $K$ with map $(3^a x+C)/2^K$,
take any positive $x\equiv(2^K-C)3^{-a}\bmod 2^{K+1}$.
This realizes all bits and an odd final endpoint by lifting the
parity equations. These are open integer examples. Alternatively
place that proper block inside a much longer standard upper
convergent construction from [the spacing proof](Drop-spine-spacing.md).
Its inner counts depend only on $i$, and nonintegrality follows by
reserving the last $\lceil 2\log_2 N\rceil$ whole pairs for the
[central gcd argument](Drop-spine-spacing.md#5-comparing-real-distances-and-bounding-denominators).
First choose an arbitrarily large convergent, then choose odd $i$ in
$[n/3,2n/3]$ visiting the fixed open interval, possible by bounded
gaps of the two-step irrational rotation to a fixed open interval. The central
placements are well beyond either sign certificate. No pairwise
spacing claim is needed for these particular rational returns.

Run `python3 experiments/drop_phase_lock.py` for a finite instance
with 3,141 nodes and three common pairs. This obstruction concerns
phase and a bounded prefix alone. An actual integer input determines
the later forward bits, so the result leaves room for using that
additional information.
