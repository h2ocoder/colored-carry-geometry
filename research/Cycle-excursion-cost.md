# A single orbit must pay for its height distribution

[Exact checker](../experiments/cycle_excursion_cost.py) ·
[Phase bound](Cycle-phase-pair.md) · [Low endpoints](Cycle-odd-range.md) ·
[Width counts](Cycle-width-structure.md)

Consider a positive integer cycle with distinct odd states
$2^{e_i}x_{i+1}=3x_i+1$, least odd period $s$, minimum $m$ and
$N=\sum_i e_i$. Put $H_R=\#\{i:x_i>Rm\}$. Logs are base two
except $\ln$, and $\alpha=\log 3$, $\beta=\alpha-1$.

**Computer-assisted theorem.** If $m\ge2^{71}$ and $m<4115s^2$, then
$$
 \boxed{\quad
 \frac1s\sum_i\frac m{x_i}<0.679,\qquad
 0<m(N/s-\alpha)<0.327 .
 \quad}                                                        \tag{1}
$$
In addition, the following strict lower bounds hold simultaneously
on that same cycle.

| $R$ | $H_R/s$ exceeds |
|---:|---:|
| 2 | 10.5% |
| 2.1 | 8.1% |
| 2.2 | 5.9% |
| 2.25 | 5% |
| 2.3 | 4.1% |
| 2.35 | 3.2% |
| 2.4 | 2.4% |
| 2.45 | 1.6% |
| 2.5 | 0.9% |

The size hypothesis $m<4115s^2$ follows for $s\le2^{16384}$
from the [continued fraction estimate](Cycle-product-band.md),
§§3–4. If $m\le2^{32781}$ and $s>2^{16384}$ the same conclusions hold
by the direct estimate in §2.
There is no restriction on the largest state. The theorem
rules out $0.327\le m(N/s-\alpha)<0.348$, which the earlier
phase bound alone allowed.

The reason for the improvement is that a large average reciprocal
would force the orbit to spend most of its time close to the
lowest available height at each phase. There would then be too
few distinct incoming words to distinguish all the low visits.
Counting a word from each such visit makes this a constraint on
the distribution of the entire orbit, including unbounded
excursions.

## 1. A variable length description with a fixed stopping rule

Write $\log(x_i/m)=z_i+\phi_i$, with $z_i$ integral and
$0\le\phi_i<1$. As in the [width count](Cycle-width-structure.md),
$$
 \phi_i=\phi_{i-1}+\beta+\delta_{i-1}-c_i,\quad
 0<\delta_{i-1}<2^{-72},\quad c_i=[\phi_i<\beta],\quad
 e_{i-1}=1+c_i+z_{i-1}-z_i .
$$
The carry test is exact since $x_i+1/3$ stays below the next
integer boundary $2^{z_i+1}m$. Call a visit low when $z_i\le1$,
and let $f$ be the fraction of low visits. Set
$$
 n=\lceil\log_3(m/80)\rceil\ge41,\qquad J=2^{20}.
$$
For every low endpoint go back exactly $n$ low visits and
describe the forward path from there. Allow repetitions around
the cycle. It stops on reaching the $n$th new low visit.
The number $T$ of transitions may vary. Over these $fs$ paths
every transition of the original cycle occurs exactly $n$ times,
because the gaps between consecutive low visits are each used
$n$ times.

Describe the starting label $z_0\in\{0,1\}$. Divide the path into
pieces of $J$ transitions except possibly the last. At the start
of each piece give the bin containing the current phase among
128 equal half-open bins. At every step give the pair $(c_i,z_i)$.
This is a tree of possible descriptions. The pairs determine
all exponents and when to stop. No complete description is a
proper prefix of another.

**Different endpoints have different descriptions.** Suppose two
descriptions coincide. Their last pieces start in the same bin
and have identical carries. Hence their final phases differ,
as ordinary real numbers, by at most
$$
 1/128+J2^{-72}<d=1/125.
$$
Their last labels are equal and at most one. The endpoints
therefore differ by less than $4m(\ln2)d<m/40$. Yet for an
identical exponent word the difference is a multiple of
$2\cdot3^T\ge 2\cdot3^n\ge m/40$, by subtracting the iterated
equations and using oddness. Thus the endpoints coincide.

## 2. Probabilities that charge for excursions

We give probabilities to the branches of this tree. The initial
label costs one bit, and each phase bin costs seven bits. At
step $i$ predict the arriving phase by advancing the last
reported bin by the ideal rotation, enlarged in the forward
direction by the elapsed number of steps times $2^{-72}$.
This circular arc $I_i$ contains $\phi_i$ and has width below
$d$. Offer each possible carry on $I_i$ equal probability.
This costs one bit only if both carries are possible.

Choose one of the following penalties $P_i$ on actual visits,
and its lower estimate $p_i(y)$ at a proposed arriving label
$y$, using only the prediction arc.
$$
 \begin{array}{ll}
 P_i=2^{-\phi_i}(1-2^{-z_i}), &
 p_i(y)=(1-2^{-y})\inf_{v\in I_i}2^{-v},\\[2mm]
 P_i=[x_i>Rm], &
 p_i(y)= [\,2^{y+v}>R\ \text{for every }v\in I_i\,].
 \end{array}
$$
The second rule is used only for $2\le R\le2.5$. In either
case $p_i(z_i)\le P_i$.

For the current label $x=z_{i-1}$ and given carry $c$, assign
to $y=0,\ldots,x+c$ probabilities proportional to
$$
 b^{y-x}2^{-\lambda p_i(y)+0.8[y\ge2]},\qquad b>1 .
$$
Let $C_i$ be the sum of these weights, and $A_i$ the sum of
$\log C_i$ and the carry cost. These quantities may depend
on where the description began. The next section supplies
upper bounds depending only on the actual arrival phase,
of cycle mean at most $U-7/J$. Consequently, the total cost
of describing all paths, in negative log probabilities, is at most
$$
 8fs+ns\left(U+\lambda\overline P-0.8(1-f)\right),              \tag{2}
$$
where $\overline P=s^{-1}\sum_i P_i$. Indeed the bin cost on
one path is at most $7+7T/J$, and the terms
$(z_{i-1}-z_i)\log b$ cancel over the cycle. Every transition
is used $n$ times. In particular the bonus for a high arrival
is counted on the same orbit as the penalty.

Distinct complete descriptions have probabilities summing
to at most one. The arithmetic-geometric mean inequality
gives a lower bound $fs\log(fs)$ on their total cost. Hence
$$
 \lambda\overline P\ \ge\
 f\frac{\log s-8}{n}+\frac{f\log f}{n}+0.8(1-f)-U
 \ >\ 0.7-8/41-U.                                               \tag{3}
$$
Indeed $\log s>0.7n$ follows from
$4115s^2>m>80\cdot3^{n-1}$ by checking $n=41$ and $3>2^{1.4}$.
In the alternative range $m\le2^{32781}$ and $s>2^{16384}$,
we have $n\le21000$ and $0.7n<16384<\log s$ directly.
Also $f\log f\ge-(1-f)/\ln2$ and $1/(41\ln2)<0.1$.
This is why unbounded excursions do not require a separate
assumption on $f$.

## 3. Finite estimates for the probabilities

The [phase estimate](Cycle-phase-pair.md), §1, puts the sorted
phases of any 665 consecutive visits into the intervals
$$
 [l_j,h_j]=[j/665-10^{-4},(j+1)/665+10^{-4}]\cap[0,1],
 \qquad 0\le j<665.
$$
Indeed the grid of step $389/665$ is perturbed forward by
less than $10^{-4}$, so its cyclic order is unchanged. Compare
to the first sorted point for the lower bound and the last
for the upper. Average over cyclic starts to pass from these
665 estimates to a full period.

At each interval allow a carry cost of one if the interval
comes within $d$ of $0,\beta,1$. Allow either carry where
the interval can meet both sides of $\beta$. For the first
penalty use the lower estimate
$(1-2^{-y})2^{-v}$ where $v=\min(1,h_j+d)$, taking $v=1$ if
$l_j\le d$ to allow wrapping. For the second penalty charge
every $y\ge2$ and charge $y=1$ only when $h_j+d<1$ and
$2^{1+\max(0,l_j-d)}>R$.

Let $w_y$ denote the weight $2^{-\lambda p_i(y)+0.8[y\ge2]}$
with these lower estimates. With $r_{-1}=0$ form
$r_y=r_{y-1}/b+w_y$. For carry $c$ the sum at starting label
$x$ is bounded by $b^c r_{x+c}$. Iterate through $y=10$.
For later $y$ the weights are at most $w_{10}$, so a bound on
all subsequent $r_y$ is $\max(r_{10},bw_{10}/(b-1))$. This
handles every possible label.

The following upper bounds $U$ include the carry and bin costs
specified above.

| Penalty | $\lambda$ | $b$ | $U$ |
|---|---:|---:|---:|
| Reciprocal loss | 7 | 1.4 | 0.19224 |
| $R=2$ | 3 | 1.4 | 0.18887 |
| $2.1$ | 3 | 1.4 | 0.26170 |
| $2.2$ | 4 | 1.3 | 0.26851 |
| $2.25$ | 4 | 1.3 | 0.30453 |
| $2.3$ | 4 | 1.3 | 0.33891 |
| $2.35$ | 4 | 1.3 | 0.37330 |
| $2.4$ | 4 | 1.3 | 0.40605 |
| $2.45$ | 4 | 1.3 | 0.43880 |
| $2.5$ | 5 | 1.3 | 0.45580 |

The checker uses integer square roots to enclose $2^{1/4096}$
and successive products rounded outwards at scale $10^{14}$.
It rounds penalties down and bonuses up to multiples of
$1/4096$, then rounds the row sums up. To bound a log it
finds the first lower bound on $2^{j/4096}$ reaching the
upper bound on the row sum. The estimates for $\beta$ and
$\ln2$ use the [earlier series](../experiments/cycle_product_band.py).

## 4. Returning to the exact product

Equation (3) gives the table of visit fractions and, for the
first penalty,
$$
 \frac1s\sum_i(2^{-\phi_i}-m/x_i)>0.044 .
$$
The grid bound gives
$\overline{2^{-\phi}}\le(1+10^{-4})(1/(2\ln2)+1/1330)<0.723$.
Subtract to obtain the first inequality of (1). Finally
$$
 m(N/s-\alpha)=\frac ms\sum_i\log(1+1/(3x_i))
 <\frac{0.679}{3\ln2}<0.327.
$$
For any proposed period pair this also bounds the minimum by
$0.327/(N/s-\alpha)$. It leaves open pairs for which the
normalized discrepancy is smaller. The probability assignment
is a counting device and requires no randomness assumption.
