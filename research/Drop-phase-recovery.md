# Recovering a first-drop phase from one probability

[The two-spacing rule](Drop-length-decoder.md) ·
[Proof checks](../experiments/drop_phase_recovery.py) ·
[Walk estimate](Drop-wedge-estimate.md) ·
[Dimension bounds](Drop-phase-dimension.md) ·
[Definitions and first results](Drop-ternary-phases.md)

Start at $x$ and stop at the first value $y<x$. Restart the same
test at $y$ to obtain $z<y$. How much does the probability that
$3$ divides **both** distances $x-y$ and $y-z$ tell us about the
two drops?

If the two drops have the same prescribed counts and those counts
grow, the limiting probability determines the limiting fractional
part of $s\log_2 3$ on the circle, where $s$ counts odd inputs per
drop. It even distinguishes the two sides of each interior jump.
This conclusion uses a probability over many starts. A single
yes/no observation along a trajectory cannot identify the phase.

![The four phase intervals and the ordering by common divisibility](drop-phase-recovery.png)

## 1. Results and interpretation

Use a 1 for $(3x+1)/2$ on odd inputs, a 0 for $x/2$ on even inputs.
Define

$$
 \alpha=\log_2 3,\quad A=\alpha-1,\quad
 n_s=\lfloor s\alpha\rfloor,\quad h_s=s\alpha-n_s,\quad
 p=1/\alpha,\quad q=1-p.
$$

Each drop at level $s$ has $s$ ones in $n_s+1$ bits, or $s+n_s+1$
ordinary operations. Sample a positive start uniformly through $X$
conditional on these counts for both drops, and take $X\to\infty$
first. The two admissible words are then independent and uniform.
Each word is one infinite family. Bounded exceptional families
have zero limiting weight. See [the earlier proof](Drop-ternary-phases.md).

Let $T_s$ be the fraction landing at 2 modulo 3 and $R_s$ the
fraction ending with at least four halvings. Put

$$
 C_s=\Pr(3\mid\gcd(x-y,y-z))=\frac{T_s^2+(1-T_s)^2}{3}.
$$

Write $T,R$ for the limiting profiles of the earlier proof and
$C(h)=[T(h)^2+(1-T(h))^2]/3$. Thus $C_s=C(h_s)+o(1)$.
Each profile is evaluated at its left limit at interior jumps.
Right limits are denoted by $f(h+)$ and $\Delta f(h)=f(h+)-f(h)$.
The three principal cuts come from the first three levels.

| Ordinary length | Cut | Approximate phase |
|---:|---|---:|
| 6 | $b=h_2$ | 0.169925 |
| 3 | $A=h_1$ | 0.584963 |
| 8 | $c=h_3$ | 0.754888 |

**Theorem 1.** Within each of the following intervals $C$ is
strictly increasing. The rows are in order of **increasing
probability**. Within each row take both one-sided values at
interior jumps and take the indicated inward limits at the ends.

| Rank | Phase interval | From | To |
|---:|---|---|---|
| 1 | $(c,1)$ | $C(c+)$ | $C(1-)$ |
| 2 | $(0,b)$ | $C(0+)$ | $C(b-)$ |
| 3 | $(A,c)$ | $C(A+)$ | $C(c-)$ |
| 4 | $(b,A)$ | $C(b+)$ | $C(A-)$ |

Consecutive rows have disjoint closed ranges except for
$C(1-)=C(0+)$, which represents one phase on the circle.
There are infinitely many holes inside each row. Neither the rows
nor their convex hulls assert that all intermediate values occur.

Consequently if $s_j\to\infty$ and $C_{s_j}$ converges, then
$h_{s_j}$ converges modulo one. Indeed any subsequence has a
further subsequence approaching a point from one side. The
one-sided limits distinguish all phases except the identified
endpoints. Conversely every such limit is realized by density
of the irrational rotation. At an interior jump, convergence
of phases alone does not specify a unique limiting probability.

**Theorem 2.** For $f=R,T,C$ there is a bounded positive
Riemann-integrable function $\kappa_f$ bounded away from zero
(up to arbitrary conventions at finitely many cuts) with

$$
 |\Delta f(h_s)|=s^{-5/2}\big(\kappa_f(h_s)+o(1)\big).
                                                               \tag{1}
$$

The cluster set $K_f$ of the corresponding finite probabilities
has box dimension **exactly $2/5$**, and its Hausdorff dimension
is between $1/7.1755$ and $2/5$. In particular each set is
uncountable, perfect, nowhere dense and of Lebesgue measure zero.
Section 6 gives an exact asymptotic for the length of its
neighborhoods. [The dimension note](Drop-phase-dimension.md)
explains the additional arithmetic issue for Hausdorff dimension.

The [distance law](Drop-distance-law.md) makes the limiting
probability of coprimality an affine function
$9(1-C(h))/(2\pi^2)$. It has the same phase recovery and dimensions.

## 2. The positive walk and its two readings

Remove the last compulsory 0. The word becomes a positive path
of $n_s$ steps $+A,-1$ ending at $h_s$. Give the steps probabilities
$p,q$. Let $u_n(v)$ be the probability of a positive path to $v$
at time $n$, $u_0(0)=1$, and set

$$
 H(x)=\sum_{n\ge0}\sum_{0\le v<x}u_n(v),\qquad
 w_s=u_{n_s}(h_s).
$$

Here and below a positive path stays strictly above zero after
time zero. By [the walk estimate in §4](Drop-ternary-phases.md),
$w_s\asymp s^{-3/2}$ and $H$ is harmonic for the reversed steps,

$$
 H(x)=qH(x+1)+pH(x-A)\quad(x>0),\qquad H(x)=0\quad(x\le0).
$$

Let $\mu$ be the mean first strict ascending record height of
the forward walk. The record heights have independent increments
in $(0,A]$. Counting them up to the first one at least $x$ and
using Wald's identity gives $x\le\mu H(x)\le x+A$ for $x>0$.
The details are also in [the walk proof](Drop-wedge-estimate.md).

Starting at $h=h_s$, read the stripped word backwards with signs
reversed. Call the steps $U=+1$ and $D=-A$ and let $J$ count the
initial up steps before the first down. The following two readings
use the same reversed steps. Only the bridge has a fixed endpoint.

- The **finite bridge** is uniform on paths first reaching zero
  at time $n_s$ while positive beforehand. Then
  $T_s=\Pr(J\text{ odd})$ and $R_s=\Pr(J\ge2)$.
- The **positive walk** takes up and down steps from $x$ with
  probabilities $qH(x+1)/H(x)$ and $pH(x-A)/H(x)$. Its
  corresponding probabilities are $T(h)$ and $R(h)$. Indeed
  $\Pr(J\ge j)=q^j H(h+j)/H(h)$ by telescoping.

For either statistic $f$, the jump is

$$
 \Delta f(h_s)=\frac{w_s}{H(h_s)+w_s}\big(f_s-f(h_s)\big).
                                                               \tag{2}
$$

This follows by restoring terminal zeros to the contributing
walks, as in [the first phase note, §§2–3](Drop-ternary-phases.md).
Both profiles have purely atomic variation, supported on the
$h_s$. For $T$, this follows also from the bounded quotient of
two sums of atoms in formula (5) there. The same holds for $C$,
a Lipschitz function of $T$.

For $0<h<A$, the first step must be up. Remove it and put
$x=h+1$, $N=n_s-1$ for the finite bridge. This complements the
probability of odd $J$ and changes the halving test to at least
**one** initial up. For $A<h<1$ put $x=h$, $N=n_s$ and keep the
two tests as they are. In either case $A<x<\alpha$ and
$x+N=s\alpha$. The case $h=A$ is handled separately.

## 3. Comparing parity with the first two steps

We prove that, after the possible removal above, the positive
walk has a larger probability of an odd initial run than the
finite bridge for every $s\ge7$. The difference is comparable to
the difference for the halving test. This step is needed because
the parity of a run is not a monotone function of its length.

Count length-$m$ prefixes from $x$ with $k$ down steps and
positive heights. Allow a zero endpoint only at the final
bridge time $m=N$. For $k\ge1$ let $L_k,O_k,B_{1,k},B_{2,k}$
count all such paths, those with an odd initial up run, and
those with at least one or two initial ups, respectively.
Suppress $m$ from the notation. Put $r_k=O_k/L_k$ and
$v_{i,k}=B_{i,k}/L_k$ for available $k$.

**Pascal comparison.** For every $m\ge10$ up to $N$, all
adjacent available $k,k+1$ with $k\ge2$, and $i=1,2$,

$$
 \frac{v_{i,k}-v_{i,k+1}}{200}
 \le r_k-r_{k+1}\le v_{i,k}-v_{i,k+1},
 \qquad v_{i,k}-v_{i,k+1}\ge0 .                                \tag{3}
$$

Here are the finite base and the induction. For a column $F$
write $D_F(k)=F_k L_{k+1}-F_{k+1}L_k$. At $m=10$ the possible
thresholds for $x$ are $A+\{(j-1)\alpha\}$, in order
$j=1,3,5,7,2,4,6$. They come from the tests
$x+t-k\alpha>0$ through time 10. Evaluate each cell just to
the right of its left threshold. The only possible equality
when $s\ge7$, $N\ge10$ is $s=7$ at the final time 10, where
the right cell correctly allows equality.

| Left threshold index | $D_O(k)$ from $k=2$ onwards |
|---:|---|
| 1 | 44, 190, 184, 69 |
| 3 | 40, 152, 101, 25 |
| 5 | 40, 152, 114, 39 |
| 7 | 40, 152, 114, 39, 1 |
| 2 | 130, 599, 864, 432, 45 |
| 4 | 130, 630, 985, 523, 57 |
| 6 | 130, 630, 985, 631, 93 |

For both $B_i$ columns these cells give
$D_O\le D_{B_i}\le200D_O$. The [integer checker](../experiments/drop_phase_recovery.py)
reproduces every comparison. Generate a row by adding columns
at $k-1,k$ in the preceding row, dropping any forbidden endpoint.
For $k=0$ the sole all-up path is counted using its current run
length, which gives the correct transfer at its first down.

For $k\ge3$ each new proportion is a weighted average of the
old proportions at $k-1,k$. The weights are independent of the
statistic. The averages for $k,k+1$ share only their middle
entry, so preserve decreasing order for each of
$v_i,\,200r-v_i,\,v_i-r$. The available indices form an initial
segment, and an absent parent has weight zero. It remains to
check $k=2$ for every row.

Write $m=2t+z$, $z\in\{0,1\}$,
$a=1_{\{x\le2A\}}$, $b'=1_{\{x\le3\alpha-4\}}$. Then $b'\le a$
and the two low columns are

$$
 \begin{aligned}
 L_2&=\binom m2-a,& O_2&=t(t-1+z),\\
 L_3&=\binom m3-a(m-2)-(1-a)-2b',&
 O_3&=t(t-1)(4t-5+6z)/6-b',\\
 B_{1,2}&=\binom{m-1}2,& B_{1,3}&=\binom{m-1}3-b',\\
 B_{2,2}&=\binom{m-2}2,& B_{2,3}&=\binom{m-2}3 .
 \end{aligned}
$$

Indeed the first down is allowed. Two initial downs are
forbidden when $a=1$, three initial downs always fail, and
three downs by step four fail when $b'=1$. After excluding
initial $DD$, the extra forbidden four-step strings in the
last case are $UDDD,DUDD$. Only the former has odd initial
run. The unrestricted odd counts sum $\binom{m-j-1}{k-1}$
over odd $j$. This gives the formulas.

Substitution gives (3) at $k=2$ and also

$$
 3D_O(2)\ge\binom m3,\qquad t L_3-m O_3\ge0,\qquad
 L_3-2O_3\ge0.                                                 \tag{4}
$$

For a short exact polynomial check, take the six choices of
$(a,b',z)$. Each of the three differences in (4) and the four
$D_{B_i}-D_O,\,200D_O-D_{B_i}$ has degree at most five in $t$.
Their forward differences through order five at $t=5$ are all
nonnegative. This certifies all integer $t\ge5$ by the Newton
expansion. The checker evaluates just these finite differences.
This completes the induction.

**Return to the two readings.** At time $N$, the finite bridge
has $k=s$. The positive walk is a mixture over $k<s$ with
weights

$$
 L_k p^k q^{N-k} H(x+N-k\alpha)/H(x).
$$

Its conditional law at each such endpoint is uniform by
telescoping. At $k=0$ the run has not ended, so its final parity
probability is between zero and one. At $k=1$ the odd fraction
is $\lfloor N/2\rfloor/N\ge r_3$ by (4) at $m=N$. For
$2\le k<s$ all odd fractions are at least $r_s$. The gain from
$k=2$ alone, divided by the mass at $k=0$, is at least

$$
 (p/q)^2 L_2(r_2-r_3)\frac{H((s-2)\alpha)}{H(s\alpha)}
 \ge (p/q)^2\,\frac13\,\frac{(s-2)\alpha}{s\alpha+A}
 >\frac12 .
$$

Here $s\ge7$, $A<3/5$, and $L_2(r_2-r_3)=D_O(2)/L_3$.
The possible loss at $k=0$ in these units is at most
$r_s\le r_3\le1/2$. Thus the comparison is strict.

Moreover the total weight of $k=0,1$ is $O(N^2 q^{N-1})$
since $H(x)\ge1$ and $H$ grows linearly. Summing (3) along
the row and averaging over $k\ge2$ shows that the odd-run
advantage is between $1/200$ and one times the halving-test
advantage, up to this exponentially small additive error.
By [the two-walk estimate](Drop-wedge-estimate.md) and (2)
the halving advantage is $\asymp1/s$. Hence

$$
 |T_s-T(h_s)|\asymp1/s,\qquad
 |\Delta T(h_s)|\asymp s^{-5/2}.                              \tag{5}
$$

Undoing the initial complement gives positive jumps below $A$
and negative jumps above $A$ for every $s\ge7$.

## 4. Certifying the order and the inverse

Here are rigorous rational enclosures for one-sided values of $T$.
The brackets refer to the limiting profile at the indicated cut,
not the observed fractions at these small levels.

| $s$ | $T(h_s-)$ | $T(h_s+)$ | $T_s$ |
|---:|---:|---:|---:|
| 1 | [0.61942, 0.61946] | [0.43450, 0.43453] | 0 |
| 2 | [0.56146, 0.56149] | [0.61446, 0.61450] | 1 |
| 3 | [0.43420, 0.43423] | [0.43921, 0.43924] | $1/2$ |
| 4 | [0.61510, 0.61517] | [0.61756, 0.61765] | $2/3$ |
| 5 | [0.43910, 0.43914] | [0.43872, 0.43876] | $3/7$ |
| 6 | [0.61803, 0.61809] | [0.61930, 0.61936] | $2/3$ |

**How to verify the bounds.** Use the positive walk from §2,
starting at $h_s$ without deleting any initial step. Run the
integer prefix counts to $m=384$. For each $k$ the terminal
height is $y_k=h_s+m-k\alpha$. Use strict positivity for the left
limit and allow equality for the right limit at every prefix.
These are the one-sided conditions for the finite collection
of path tests. The endpoint weight involves the corresponding
one-sided value $H(y_k\pm)$.

For a rational target $a_0$, the sign of $T(h_s\pm)-a_0$
is the sign of

$$
 \sum_k (O_k-a_0 L_k) A^{k_{\max}-k}\,\mu H(y_k\pm),          \tag{6}
$$

where $k_{\max}$ is the largest available count. Indeed the
step weight is $p^k q^{m-k}$ times a telescoping ratio and
$q/p=A$. Use $0\le O_0\le1$ for the single unfinished run.
Enclose the last factor by $[y_k,y_k+A]$ including the
right limit at zero. With signs handled term by term, each
lower target in the table gives a positive lower bound in (6)
and each upper target gives a negative upper bound.

The [certificate](../experiments/drop_phase_recovery.py) brackets
$A$ between consecutive multiples of $10^{-30}$ using a rational
series for logarithms. It checks the margin of every height
decision, rounds powers outwards and uses only integers for
the sign tests. It does not replace infinite continuations by
zero. The bounds on $H$ enclose all of them.

**Ordering.** The table and §3 show that $T$ is strictly
increasing on $(0,A)$ and strictly decreasing on $(A,c)$
and $(c,1)$. Indeed all the jumps in each open piece have
the requisite sign, are dense, and account for all variation.
There is a downward jump at $A$ and an upward jump at $c$.
As shown by the alternating tail series in
[the first phase note, §2](Drop-ternary-phases.md),

$$
                 T(0+)=1-T(1-).                              \tag{7}
$$

For clarity, $H(0+)=1$, $qH(1)=1$ and $H$ has no atoms
at positive integers. The alternating series for $H T$ at
$0+$ is therefore $qH(1)-qH(1)T(1-)$, proving (7).

We have $T(1-)<T(c+)<0.44$, so $T(0+)>0.56$.
On all branches $|2T-1|$ is bounded away from zero. Thus
the function $U=\max(T,1-T)$ is strictly increasing within
each row in §1, and so is $C=[U^2+(1-U)^2]/3$.
The first two rows join by (7). The other two separations
amount exactly to

$$
 T(b-)+T(A+)<1,\qquad T(c-)+T(b+)>1.
$$

The table bounds the first sum by $0.56149+0.43453=0.99602$
from above and the second by $0.43420+0.61446=1.04866$
from below. This proves Theorem 1. In particular, applying a
symmetric function of $T$ to forget the two residue labels
has preserved the phase.

**Precision.** Let $Q$ be a large convergent denominator of
$\alpha$. Two limiting probabilities within $c_0 Q^{-5/2}$
of one another, for a sufficiently small fixed $c_0>0$,
have phases within $O(1/Q)$ in circular distance. Within
one branch the two phases cannot straddle any of the first
$Q$ jump sites, by (5), the nonzero derivative of the
collision function on that branch, and the finite checks.
The first $Q$ sites have mesh at most $3/Q$ by comparison
with the convergent grid. Across the common endpoint of rows
1 and 2, apply this argument on both sides. Other row pairs
stay a positive distance apart. This is an asymptotic precision
statement. The unknown absolute constant is not a calibrated
error bar for a particular sample.

## 5. Leading coefficients of the jumps

Here we supply the extra detail needed for the exact asymptotic
of the neighborhoods in §6. The two-sided bounds for dimension
already follow from (5) and [the two-walk proof](Drop-wedge-estimate.md).

Write $D_m(x,y)=u_m(x)H(y)-u_m(y)H(x)$ for $0<x<y$ with
$y-x$ a positive multiple of $\alpha$. From the two-walk proof
we have

$$
 0\le D_m(x,y)\le C_0 (1+y)^4 m^{-5/2},\qquad
 m^{5/2}D_m(x,y)=L(x,y)+o(1),\qquad
 L(x,y)=\frac{V(x,y)}{2A\mu^2\sqrt{2\pi pq}}.                 \tag{8}
$$

The asymptotic is uniform on bounded pairs compatible with
time $m$, meaning $m+x\in\alpha\mathbb Z$.
The function $V$ is regulated along each fixed-gap line
and $0<V(x,y)\ll(1+y)^4$.

At $h=h_s$, let $n=n_s$ and let $P_j(h)$ and $P_{s,j}$ be
the probabilities of at least $j$ initial up steps in the
positive walk and finite bridge. For $1\le j<n$ let $\mathcal P_j(h)$
consist of length-$j$ paths positive from $h$, excluding the
all-up path. For $\pi$ in this set, $x_\pi$ denotes its endpoint
and $b_\pi$ its unconditioned Bernoulli weight. Conditioning
on the first $j$ steps in the two readings gives exactly

$$
 w_s(P_j(h)-P_{s,j}) =
 \frac{q^j}{H(h)}\sum_{\pi\in\mathcal P_j(h)}
                    b_\pi D_{n-j}(x_\pi,h+j).                \tag{9}
$$

In fact the two terms for the all-up path cancel. Every remaining
pair has gap equal to $\alpha$ times the number of down steps
in $\pi$, and both endpoints are compatible with time $n-j$.

For $j\le n/2$, the right side times $n^{5/2}$ is bounded by
$C_1 q^j(2+j)^4$. For $j>n/2$, the sum of the absolute
left sides is exponentially small. Indeed
$P_j(h)\ll (1+j)q^j$, $w_sP_{s,j}\le q^j$ by fixing the
first $j$ steps, and $P_{s,j}=0$ for $j>n$. Thus one can
first sum finitely many terms using (8), then let the cutoff
increase. Alternating the tails gives

$$
 n^{5/2}w_s(T(h)-T_s)=\frac{\Phi(h)}{H(h)}+o(1),
$$

$$
 \Phi(h)=\sum_{j\ge1}(-1)^{j+1}q^j
       \sum_{\pi\in\mathcal P_j(h)} b_\pi L(x_\pi,h+j).
$$

This series converges uniformly by the polynomial bound.
Each finite term is left continuous with one-sided limits
because of the strict path tests and the regularity of $V$.
Use (2), $n/s\to\alpha$, $H(h)\ge1$ and $w_s\to0$ to obtain

$$
 \kappa_T(h)=\frac{|\Phi(h)|}{\alpha^{5/2}H(h)^2},\qquad
 \kappa_C(h)=\frac{2|2T(h)-1|}{3}\,\kappa_T(h).               \tag{10}
$$

The second identity uses the derivative of the quadratic
collision formula. Equation (5) forces a positive uniform
lower bound on $\kappa_T(h_s)$ at large $s$. Left continuity
and density extend that bound to every $h\in(0,1)$, and the
same holds for $\kappa_C$ by §4. The analogous formula for
$\kappa_R$ is [equation (17)](Drop-wedge-estimate.md).
All three coefficients are bounded and regulated, hence
Riemann integrable. This completes (1).

## 6. How much space the limiting probabilities occupy

Let $K_f$ contain all subsequential limits of the finite
probabilities at levels $s\to\infty$. Each is the union of
the closed ranges on finitely many monotone branches, using
both one-sided limits. Each branch is perfect by strict
monotonicity and density of the phases. It has zero length
because its jumps exhaust its variation. The branch ranges
for $C$ are disjoint except at the identified endpoint.
For $T$ the two right-hand branches are also disjoint because
$T(1-)=1-T(0+)>1-T(b-)>T(A+)$. The left branch is above
$1/2$ and both right branches are below it.

Write $N_f(t)$ for the number of gaps of length greater than
$t$ in the convex hull of $K_f$. Except for finitely many
boundary gaps these lengths are precisely $|\Delta f(h_s)|$.
Then

$$
 N_f(t)\sim I_f t^{-2/5},\qquad
 I_f=\int_0^1\kappa_f(h)^{2/5}\,dh.                           \tag{11}
$$

To see this, put $M=t^{-2/5}$. The points $(s/M,h_s)$ for
$1\le s\le BM$ with mass $1/M$ each become uniformly distributed
on $[0,B]\times[0,1]$ for any fixed $B$. For rectangles this
is subtraction of two irrational-rotation counts. Use a large
$B$ since (1) excludes larger indices. The test for a gap
exceeding $t$ is $s/M<(\kappa_f(h_s)+o(1))^{2/5}$.
Sandwich the coefficient by adding and subtracting a fixed
small error outside finitely many indices, use Riemann
integrability of the two subgraphs, then let that error vanish.

The length of the $\epsilon$-neighborhood in the real line
is $2\epsilon$ plus the sum over the gaps of the smaller of
their length and $2\epsilon$. Integrating (11) gives

$$
 \boxed{\left|\{x:\operatorname{dist}(x,K_f)<\epsilon\}\right|
 \sim \frac53 I_f (2\epsilon)^{3/5}.}                         \tag{12}
$$

Thus each set has finite, positive Minkowski content in this
normalization. The [dimension proof](Drop-phase-dimension.md)
gives the box and Hausdorff bounds in Theorem 2, including
the dependence on the continued fraction of $\log_2 3$.

**Unequal levels.** If $s,t$ can both tend independently to
infinity the common-three probability has cluster set exactly

$$
 \{(uv+(1-u)(1-v))/3:\ u,v\in K_T\}.
$$

Every pair of limits can be attained by choosing the two sequences
independently. Conversely extract convergent subsequences in
both coordinates. This polynomial is Lipschitz on the unit square.
The product of two covers by $O(\epsilon^{-2/5})$ intervals gives
upper box dimension at most $4/5$, hence a nowhere dense set of
zero length. The diagonal supplies a lower box bound of $2/5$.
No phase recovery from a single probability is asserted here.

## 7. Scope and literature

The new issue examined here is inversion of a **conditional
probability**. The full Collatz problem would require controlling
individual trajectories, including ones with no drop. These
theorems do not force a cycle contradiction or identify an
exceptional chain of prime indices.

There is an extensive literature on walks in cones, including
[Denisov and Wachtel](https://arxiv.org/abs/1110.1254) and
[König and Schmid](https://arxiv.org/abs/0911.0631) on ordered
walks in Weyl chambers. Our proof uses a direct calculation for
the two dependent endpoint tests, including compatibility with
the moving arithmetic lattice. See also the arithmetic and
Denjoy comparisons in [the dimension note](Drop-phase-dimension.md)
and the related Collatz results cited in
[the first phase note](Drop-ternary-phases.md). This is a
research derivation supported by finite exact checks. Publication
priority and formal proof verification remain open.

Run the tests with the following command from the repository root.

~~~bash
python3 experiments/drop_phase_recovery.py
~~~

To regenerate the plot install Matplotlib and append
`--plot research/drop-phase-recovery.png` to the command.
