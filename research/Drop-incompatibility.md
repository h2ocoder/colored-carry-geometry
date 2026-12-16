# What would make a first-drop incompatibility unavoidable?

[Exact checks](../experiments/drop_incompatibility.py) ·
[Counting overlaps](Drop-landing-tree.md) ·
[Local prime conflicts](Drop-nested-compatibility.md) ·
[The return equation](Drop-return-cost.md)

Start a strict first-drop test at each odd visit. Two tests share
a landing if they end at the same occurrence. We want to know
whether the arithmetic of those overlaps must prevent every
nontrivial positive integer cycle. **The universal exclusion remains
open.** This note proves an exclusion for an infinite family that
avoids both of the smallest primes. It also bounds how rare shared
even distances can be on a general cycle.

Write $s$ for the number of odd inputs and $N$ for the number
of halvings in a least period. A shortened step halves an even
input and sends an odd input $x$ to $(3x+1)/2$. An exponent $e$
counts the halvings from one odd input through to the next. Write
$m$ for the minimum and $B$ for the number of distinct **odd**
landings shared by at least two odd starts. An odd landing is
exactly what makes all its incoming distances even.

## Results at a glance

* **An infinite family excluded.** There are genuine positive rational
  cycles with arbitrarily large minimum for which no landing receives
  two distances divisible by 2 or two divisible by 3. Section 1 proves
  that the entire recursive family from
  [the avoidance construction](Drop-overlap-avoidance.md#5-a-rational-family-avoiding-both-primes)
  fails integer closure. More than 41% of its odd inputs give shared
  first-drop distances with reduced denominator greater than $2^{3N/5}$.
* **A bound for all periods.** Put
  $\Omega=3m(N\ln2-s\ln3)/s$. Sections 2–4 prove that $B=o(s)$
  implies $\Omega=o(1)$ and give a rate. Hence a positive lower bound
  on $\Omega$ forces a positive fraction of distinct shared odd
  landings, even with arbitrarily high excursions. At $m\ge 2^{71}$,
  a cycle avoiding all such landings must have **at least
  890,638,885,193 odd visits** by (6). For
  $(s,N)=j(209585477303,332185122221)$ with $j\ge1$ and $m\ge2^{71}$,
  we obtain $B>s/100000$. At $j=1$ that forces at least 2,095,855.
* **Beyond parity.** At $(s,N)=j(72057431991,114208327604)$
  and $m\ge2^{71}$ the [narrow-band proof](Drop-weighted-prime.md)
  forces more than $s/15000$ distinct landings with two distances
  divisible by **four**. The two numerical statements are necessary
  conditions on proposed periods.
* **A test of the whole denominator.** In every positive rational
  candidate of minimum at least 32, each prime power missing from
  integer closure is visible in shared distances at more than $2s/15$
  odd starts, with its full deficit. The
  [determinant proof](Drop-determinant-obstruction.md) also recovers
  the whole reduced denominator from one suitably chosen difference
  between two incoming distances. This detects a failure if it exists.

## 1. Turning the simultaneous avoidance of 2 and 3 into an exclusion

We first distinguish two uses of a prime. It can divide the distances
at a shared landing. It can also survive in the reduced denominator of
a rational solution to the return equation. They are different tests.

### The family

For a rational of odd denominator use the parity of its numerator.
Write $\alpha=\log_2 3$. Use exponent lists, in chronological order.
Define
$$
 \begin{aligned}
 W_0&=(1,2),& g_0&=2\alpha-3,& b&=7-4\alpha,\\
 C(W,r)&=(1,1)\ W^r\ (1,4),&
 t_i&=\lceil b/g_i\rceil,\\
 W_{i+1}&=C(W_i,t_i),&g_{i+1}&=t_i g_i-b,\\
 R_j&=C(W_j,t_j-1),&&j\ge1.
 \end{aligned}
$$
Here $g_i$ is the log slope of $W_i$. The
[construction and proof](Drop-overlap-avoidance.md#5-a-rational-family-avoiding-both-primes)
give $g_i\downarrow0$, $t_0=4$, $t_1=34$ and $t_j\to\infty$.
The return $R_j$ has a unique minimum $m$ at its start. All
shared landings are even. Exactly one incoming distance at each
shared landing is divisible by 3. For instance $R_1$ has 400 odd
inputs, 634 shortened steps, 33 fivefold landings and one landing
with 34 starts. It attains the single-landing bound of
[the tree theorem](Drop-landing-tree.md) with 200 singles.

Let $h$ be the reduced denominator of the minimum. Every state has
this denominator. Indeed the full equation is $(2^N-3^s)m=C_*$ with
integer offset $C_*$. Thus $h$ is coprime to six, and the prescribed
steps preserve it. We prove
$$
 \boxed{\qquad \log_2 h>0.62 N,\qquad
            \frac{\log_2 h}{N}\longrightarrow1.\qquad}          \tag{1}
$$

### The incompatible sizes

In $R_j$, let $d,k$ be the number of odd inputs and halvings in
$W_j$, and $r=t_j-1\ge33$. Then $s=4+rd\ge400$ and $N=7+rk$.
The $r$ successive copies have strictly increasing boundary values
$z_0,\ldots,z_r$. Both ends are forced by the opening and closing
exponents,
$$
               z_0=\frac{9m+5}{4},\qquad
               z_r=\frac{32m-5}{9}.
$$
In particular $0<z_1-z_0<2m$. But the first two boundary starts
have $r-1$ identical copies ahead of them. Subtraction gives
$$
          2^{(r-1)k}h(z_r-z_{r-1})=3^{(r-1)d}h(z_1-z_0).
$$
Both scaled differences are integers. Hence $2^{(r-1)k}$ divides
the positive integer $h(z_1-z_0)$. We obtain
$$
             \log_2 h>(r-1)k-1-\log_2 m .                      \tag{2}
$$

The [elementary period bound](Drop-elementary-period.md) gives
$m<s^{20}$. Its proof uses the log product of the step ratios and
the two integer counts $s,N$. Those arguments apply verbatim to
the rational return here. For $s\ge400$, $s^{20}<2^{s/2}$ by
checking 400 and the successive ratios. Since $N>\alpha s>3s/2$,
$$
 \log_2 h>\frac{32}{33}(N-7)-1-N/3>0.62 N
 \qquad(N\ge634).
$$
For the limit, use (2) with $(r-1)k=(1-1/r)(N-7)$,
$\log_2 m<20\log_2 s$ and $h\le 2^N-3^s<2^N$. This proves (1).
For $R_1$ the interior is 33 copies of the same 19-bit word.
Its first two starts share $32\cdot19=608$ shortened steps.
If they were integers their positive difference would be at
least $2^{608}$, yet the entire span is less than $2m<3656$.

The same size obstruction works for any increasing repeated
interior between these fixed opening and closing exponents at the
minimum. The recursive construction supplies the avoidance of 2
and 3, and enough repeats.

### Seeing the failure in actual overlapping distances

Each bottom copy $W_1=(1,1)(1,2)^4(1,4)$ gives five starts
landing together at the penultimate shortened state of that copy.
Their drops, in increasing order of length, use $(1,2)^i$ followed
by the first four shortened bits $1100$ of the closing $(1,4)$,
for $0\le i\le4$. Between consecutive starts the map is
$x\mapsto(9x+5)/8$. Thus the difference of their incoming gaps
is $(x+5)/8$ and has denominator exactly $h$.

For a gap using $l$ halvings and $u$ odd inputs its denominator
is $h/\gcd(h,2^l-3^u)$ by
[the subtraction identity](Drop-determinant-obstruction.md#1-the-determinant-of-two-complementary-arcs).
Here the five defects $2^{3i+4}-3^{2i+2}$ are
$$
                        7,\quad47,\quad295,\quad1631,\quad6487 .
$$
So **each** gap has denominator at least $h/6487>2^{3N/5}$ by
(1) and $6487^{50}<2^{634}$.

Let $c$ count the bottom copies. Every higher node has at least
33 children. Counting edges shows that the number of higher nodes
is at most $(c-1)/32$. Each adds only four odd inputs. Therefore
$s\le12c+4(c-1)/32<97c/8$. The $5c$ indicated starts are distinct,
giving more than $0.41s$ such gaps. For $R_1$ the checker obtains
a 628-bit denominator and verifies all 165 indicated gaps.

## 2. A decomposition that tolerates some shared even distances

Now consider any nontrivial positive **integer** cycle, taking
$m\ge64$. For the limiting result this costs nothing since distinct
least periods cannot have the same minimum. Write $T$ for the
shortened map. We use the
[previous-smaller construction](Drop-overlap-avoidance.md#1-the-block-attached-to-a-single-odd-landing)
with a change allowing exceptions.

Cut at the minimum and retain both copies. Call an odd visit with
incoming exponent at least two a valley. Each valley receives an
odd first drop by the [first-drop tree](Drop-landing-tree.md).
The shared valleys are exactly the $B$ destinations counted above.
Set aside these valleys and every valley receiving just one odd
start that is itself a shared valley. There are at most $2B$ set
aside, since each start drops at most once.

For any remaining valley $y$, let $z$ be the last smaller state
preceding it, using the initial minimum when $y$ is the final
minimum. Let $x$ be its unique odd child. The successive backward
record minima before $y$ and after $z$ are exactly $2y,x$.
In particular $x\le T(z)$ and $2y\le T(x)$. Put $a=(3+1/m)/2$.
The child $x$ cannot be a valley. By construction it would then
be single, giving $x\le(a^2/2)z$ by the same record argument
at $x$, whereas $x\ge2z/a$ and $a^3<4$. Thus $x=T(z)$.

Attach the interval from $z$ to $y$, including the edge out of
$z$ and excluding the edge out of $y$. Its log gain is nonnegative.
Every interior state after $x$ and before $2y$ exceeds $2y$.
If the incoming exponent of $y$ is two, the interval is $(1,2)$.
Otherwise it begins with $(1,1)$ and closes with an exponent
at least three. In fact an exponent of at least two at $x$ would
give its own first drop immediately at $(3x+1)/4$, forcing the
simple case.

These intervals are disjoint or nested. A crossing is impossible
because each interval's intermediate states exceed its endpoint
and its start is at most its endpoint. Distinct intervals cannot
share a start since $T(z)$ has a unique first drop. Also a nested
interval cannot start at $x$. Its endpoint would be at most
$(a^2/2)x<2y$, a contradiction. Thus when one interval contains
another, the inner endpoint exceeds twice the outer endpoint.

Call an interval **clean** if it contains no set-aside valley in
its interior. Each remaining interval that is not clean contains
at least one such valley. At any threshold $2^t m$ with $t\ge0$,
the number of these latter intervals ending below or at the
threshold is at most $2B(1+\lfloor t\rfloor)$. Indeed for a
given set-aside valley the enclosing intervals form a chain,
and their endpoint values more than double toward the inside.

Replace each maximal clean interval by one item and retain
every uncovered exponent one as a separate rising item. Delete
each other uncovered edge. Its endpoint is either a set-aside
valley or ends an interval that is not clean. We now have lists
of consecutive items which are increasing in value, allowing
equality only at the whole-period root. The number of lists
starting at or below $2^t m$, and also the number of deleted
edges with **input** at or below that threshold, are each at most
$$
                     1+(4+2\lfloor t\rfloor)B .                 \tag{3}
$$
For the first count include the initial minimum and the outputs
of deleted edges. For the second use that each deleted edge
decreases.

Inside a clean complex interval omit its opening $(1,1)$ and
its last exponent. What remains is a list of the same kind with
no deletions. All enclosed valleys have their own intervals
strictly inside, so all leftover edges are rises. The list is
nonempty, since $(1,1,e)$ with $e\ge3$ would end at most at
$(27z+19)/32<z$. The first item begins at $T^2(z)=(9z+5)/4$. All subsequent items begin
at least as high. Write $\rho=9/4$. Number the outer lists
depth zero. Each item at depth $j$ starts at least at $\rho^j m$.
Each item accounts directly for at most three odd inputs, its
start, possibly $T(z)$, and possibly the closing input of a
complex interval. This last input is at least $(8z-1)/3>2.6z$.
All remaining inputs are counted by deeper items or by deletions.

## 3. Explicit bounds at finite periods

Write $\gamma=\log_2\rho$. Use the normalized coordinate
$t=\log_2(z/m)-j\gamma$ for an item beginning at $z$ at depth
$j$. For $t\ge0$ let $F_j(t)$ count items of depth $j$ up to
that coordinate, divided by $s$. Start with
$$
          F_{-1}(t)=\frac{1+(4+2\lfloor t\rfloor)B}{s}.
$$
Extend all functions by zero for negative arguments. At every
$j\ge0$ and $t\ge0$, for any $P/Q>\alpha+1/(2m)$ with positive
integers $P,Q$, we have
$$
 F_j(t)\le F_{j-1}(t)+Q\int_0^t F_{j-1}(u)\,du+(P-Q\alpha).
                                                                  \tag{4}
$$
Indeed the log gain of an item of $d$ odd steps and $k$ halvings
is $g=d\alpha-k+\delta\ge0$, with $0<\delta<d/(2m)$.
So $1\le Pd-Qk\le Qg+(P-Q\alpha)d$. In each list count items
up to the threshold, allowing one for the last included item.
The gains of the preceding items telescope to at most $t-r$,
where $r$ is the parent's coordinate or the starting coordinate
of the outer list. Summing $t-r$ gives the integral term, using
(3) at the outside. Same-depth items are disjoint, giving
$\sum d\le s$. This proves (4).

Put $W=s^{-1}\sum_{x\ {\rm odd}}m/x$. The product equation gives
$\Omega<W$. At $m\ge2^{71}$ the checker yields the following.

| Lower bound on $s$ | Upper bound on $B/s$ | Upper bound on $W$ |
|---:|---:|---:|
| 209,585,477,303 | $10^{-5}$ | 0.212 |
| 72,057,431,991 | $10^{-6}$ | 0.169 |
| 72,057,431,991 | $10^{-8}$ | 0.120 |

For reproducibility the mesh is $1/256$ through log height six.
Apply (4) with a right-endpoint sum and take the minimum of the
bounds for $Q=1,3,5,41,306,15601,190537$, $P=\lceil Q\alpha\rceil$.
Each satisfies the required strict inequality by rational log
enclosures. Cap at one after each step. At mesh position $i$,
an upper bound for the fraction of odd inputs below or at that
height is
$$
 \min\left(1,F_{-1}(i/256)+
 \sum_{j=0}^5\ \sum_{v\in\{0,149,352\}}
          F_j((i-299j-v)/256)\right).                           \tag{5}
$$
The three shifts for the depth, second input and third input
are rounded down from $\log_2(9/4),\log_2(3/2),\log_2(2.6)$ in
mesh units. Depth six starts above this mesh. The first term
covers deleted edges. Take successive differences of these
nondecreasing cumulative upper bounds from zero and charge that
mass the reciprocal at the **lower** edge of its bin. Charge
any remainder $2^{-6}$. This bounds $W$ by summation by parts,
since the reciprocal decreases. All rounding is outward.

For $(s,N)=j(209585477303,332185122221)$, $j\ge1$, we have
$\Omega>0.21662$ by rational logarithm bounds at $m=2^{71}$.
The first row above excludes $B\le s/100000$.

### A forbidden range when there are no shared even distances

At $B=0$ the outermost list is exactly the root. The sharper
[seven height bounds](Drop-overlap-avoidance.md#3-few-visits-near-the-minimum)
therefore apply under the sole numerical assumption $m\ge2^{71}$.
The same summation by parts yields
$$
 \Omega<W<
 0.000005+\frac{0.003195}{5}+\frac{0.0003}{8}
 +\frac{0.0515}{10}+\frac{0.055}{16}+\frac{0.05}{20}
 +\frac{0.24}{25}+\frac{0.60}{32}=0.040119 .
$$
The two fractions below have cross determinant one. Consequently
$$
 \frac{1193652440098}{753110839881}<\alpha<\frac Ns
 <\alpha+\frac{0.040119}{3\cdot2^{71}\ln 2}
 <\frac{217976794617}{137528045312}.
$$
The outer inequalities are certified in the checker. For endpoints
$a/b<c/d$ with $bc-ad=1$, we have
$s=d(bN-as)+b(cs-dN)\ge b+d$. This proves the following
alternative for **every** period, with no bound on excursions,
$$
  \boxed{m\ge2^{71}\quad\Longrightarrow\quad
          B\ge1\ \text{ or }\ s\ge890638885193.}                \tag{6}
$$
This is a bound for avoiding common even distances. Cycles with
such distances are not ruled out.

For $s<890638885193$ the count improves if the minimum
is larger. The determinant argument forces
$N/s\ge217976794617/137528045312$ since $N/s>\alpha$.
Consequently $\Omega>0.04628\,m/2^{71}$. Also
$s\ge72057431991$ by the first pair of neighboring fractions
in [the tree count](Drop-overlap-avoidance.md#3-few-visits-near-the-minimum).
The additional profile bound $W<0.086$ for $B/s\le10^{-10}$
and the second row of the table yield

| Assumed minimum | Required number of distinct shared odd landings if $s<890638885193$ |
|---:|---:|
| $2^{71}$ or higher | $\ge1$ |
| $2^{72}$ or higher | $>s/10^{10}$ |
| $2^{73}$ or higher | $>s/10^6$ |

The hypotheses are explicit. [Bařina (2025)](https://doi.org/10.1007/s11227-025-07337-0)
reports convergence below $2^{71}$. [Göransson (8 December 2026)](https://collatz.talonsystems.no/)
reports a first pass through the next two ranges and an independent
rerun in progress. No external search computation was rerun for this
note. At $m\ge2^{73}$ the two example period ratios in the overview
already force $\Omega>0.72136$, violating $\Omega<W<0.72136$ from the
[phase estimate](Drop-landing-tree.md#5-from-the-cycle-product-to-even-distances).
The ratio $217976794617/137528045312$ is still allowed by that bound.

## 4. An asymptotic rate with no upper limit on the period

The same decomposition gives
$$
 \boxed{\quad
  \Omega<W\ll \left(1+\ln\frac{s}{B+1}\right)^{-\kappa},
   \qquad \kappa=\frac{\ln(9/4)}{\ln(5.117)}>0.496 .
       \quad}                                                   \tag{7}
$$
The implicit constant is absolute. The numerical estimates above
do not use this asymptotic result. We only need $m\ge64$ here.

Use the [Diophantine bound of Fan, H. Queffélec and M. Queffélec,
Theorem 2.1](https://doi.org/10.4171/LEM/1040), in the
[reciprocal form](Drop-phase-dimension.md#6-arithmetic-input-and-comparisons)
$\lvert d\alpha-k\rvert\gg d^{-\nu}$ with $\nu=4.117$.
At depth $j$ give an item starting at $z$ the scaled weight
$w=\rho^j m/z\le1$. Let $U_j$ be the sum of these weights
divided by $s$. List-start weights sum to at most $sU_{j-1}$
for $j>0$ by the height factor. For $j=0$ their sum is at most
$1+6B$. Indeed set-aside endpoints contribute at most $2B$,
and the other deleted endpoints form enclosing chains with
total weight at most two per set-aside valley, by doubling.
Deleted inputs have no greater weight than their endpoints.
Write $U_{-1}=(1+6B)/s$.

In each list a log gain $g$ reduces the weight from $w$ to
$2^{-g}w$. We have $0\le g\le1$ for any item, so $g\le2(1-2^{-g})$.
Thus $\sum wg\le2sU_{j-1}$ at this depth. The correction terms
$\delta$ sum to $O(1+\ln s)$ since the items are disjoint at
one depth and the $s$ odd inputs are distinct positive integers.
For each item $d^{-\nu}\ll g+\delta$, including when its
uncorrected gain is negative. Hölder's inequality gives, with
$\theta=1/(1+\nu)$,
$$
 \begin{aligned}
 sU_j&=\sum w
 \le\left(\sum w d^{-\nu}\right)^\theta
     \left(\sum w d\right)^{1-\theta},\\
 U_j&\ll \left(U_{j-1}+(1+\ln s)/s\right)^\theta .
 \end{aligned}
$$
In the second line we used $\sum wd\le s$.

If $E=(1+6B+1+\ln s)/s<1$, iteration gives
$U_j\ll E^{\theta^{j+1}}$ with a uniform constant because the
successive powers of the implied constants have summable exponents.
Each item owns at most three inputs. Therefore
$$
 W\le U_{-1}+3\sum_{j\ge0}\rho^{-j} U_j
 \ll E+\sum_{j\ge0}\rho^{-j}\exp(-L\theta^{j+1}),
 \qquad L=\ln(1/E).
$$
For $L>1$ split at $J=\lfloor\log_{1/\theta} L\rfloor$.
The tail is $O(\rho^{-J})$. At $j=J-i$ the earlier terms are
bounded by $\rho^{-J}\rho^i\exp(-\theta^{1-i})$, summable over
$i\ge1$. Thus the result is $O(L^{-\kappa})$. Since
$E\ll\sqrt{(B+1)/s}$, this proves (7) whenever $s/(B+1)$ is
large. In the remaining range use $W\le1$.

In particular if shared odd landings have density tending to zero,
then the proportion of odd visits below any fixed multiple $Rm$
tends to zero, since it is at most $RW$. This conclusion allows
the number of such landings to grow with the period.

## 5. What is still needed

A fixed binary word can make two prescribed prime requirements
incompatible. Closure alone assigns one value to the lift, so
a conflict between optional requirements does not force a
contradiction. A possible route is to prove that the integer
size bound or the placement of low visits forces many long copies
at nearby starts, as it does in §1 for the recursive family.
The estimates here do not supply that repetition in a general word.

Two further results help distinguish the remaining issues.

* [Rigidity of single landings](Drop-single-rigidity.md) bounds
  how many two-, three- and four-way landings are possible near
  equality in the tree count. It explains why five-way landings
  appear even in the avoidance family.
* [Rational control periods](Drop-control-periods.md) can pass
  a growing set of local prime tests and track an integer path
  on both sides of the minimum. This is a separate construction.
  Its shared distances may have a common factor of two.

The exact checks for this note use only Python 3.10+ and the
project's first-drop tree checker. Run the accompanying checkers
for the cited estimates and constructions as well.

~~~bash
python3 experiments/drop_incompatibility.py
~~~
