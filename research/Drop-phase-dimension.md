# Dimension of a first-drop phase profile

[How the profiles arise](Drop-ternary-phases.md) ·
[Application to the drop statistics](Drop-phase-recovery.md)

A jump leaves an open gap in the range of a monotone function.
The sizes of these gaps determine the box dimension here. Their
**order** matters when a cover may use intervals of different sizes.
This note isolates the geometric argument from the first-drop
estimates that supply the jump sizes.

## 1. The statement

Let $\alpha$ be irrational, $h_s=\{s\alpha\}$ for $s\ge1$, and
let $I$ be a nonempty open subinterval of $(0,1)$, possibly $(0,1)$
itself. Suppose $F$ is a strictly monotone function on $I$ with
finite, purely atomic variation at the $h_s$ in $I$. Assume that
for some $c,C>0$, for all sufficiently large $s$ with $h_s\in I$,

$$
 c s^{-\tau}\le a_s:=|F(h_s+)-F(h_s-)|\le C s^{-\tau},
 \qquad \tau=5/2.                                            \tag{1}
$$

Thus the variation between two continuity points is exactly the
sum of intervening jumps. Let $E$ be the closure of the values at
continuity points. This includes both sides of every jump and the
inward limits at the ends of $I$. Finitely many additional jumps
can be handled by splitting $I$ at those points.

Write $q_n$ for the denominators of the regular continued fraction
convergents of $\alpha$, and put

$$
 \nu=\limsup_{n\to\infty}\frac{\log q_{n+1}}{\log q_n}.
$$

**Theorem.** For $1\le\nu<\infty$,

$$
 \boxed{\ \dim_{\rm B}E=\frac25,\qquad
 \frac{1}{1+\tfrac32\nu}\le\dim_{\rm H}E
 \le\frac{2}{1+\sqrt{1+15\nu}}\le\frac25.\ }                 \tag{2}
$$

Consequently $\dim_{\rm H}E=2/5$ **if and only if** $\nu=1$.
At the critical exponent $2/5$ the Hausdorff measure is finite.
It is positive exactly when the continued fraction has bounded
partial quotients. These conclusions hold for a finite union of
such sets for the same rotation, even if the pieces overlap.

For $\alpha=\log_2 3$ the unconditional conclusion is

$$
 0.13936<\frac{1}{1+(3/2)\cdot4.117}
 \le \dim_{\rm H}E\le 0.4 .
$$

The numerical lower bound uses a published Diophantine estimate
described in §6. Neither $\nu=1$ nor bounded partial quotients are
assumed for this rotation.

The proofs below retain the parameter $\tau>1$ to show where
the powers come from. For a general $\tau$ replace $2/5$ by
$1/\tau$, $3/2$ by $\tau-1$ and $15$ by $4\tau(\tau-1)$ in (2).

## 2. One scale gives the box dimension

We use a basic grid estimate throughout. For consecutive convergent
denominators $q,Q$ with numerator $p$ at $q$, one has

$$
 |\alpha-p/q|<1/(qQ),\qquad \gcd(p,q)=1.
$$

In any block of $q$ consecutive positive indices, their phases
are within $1/Q$ on the circle of a translated grid of spacing
$1/q$. Indeed retain the starting translation and replace the
next $q$ multiples of $\alpha$ by multiples of $p/q$. Hence an
open interval of length $t$ contains between $qt-3$ and $qt+3$
points of that block. We will use both the lower count at
$t\ge10/q$ and the bounded count at $t\le 1/q$.

Let $N_E(r)$ be the least number of intervals of length $r$
covering $E$. Remove from $I$ the phases of the first $N$
indices. The closed ranges of the resulting open pieces, or
their convex hulls, cover $E$. There are at most $N+1$ hulls
and their diameters sum to $O(N^{1-\tau})$ by (1). Subdividing
at scale $r=N^{-\tau}$ gives $N_E(r)=O(N)$.

Conversely, fix a convergent denominator larger than $10/|I|$.
Counting its complete blocks in $N<s\le2N$ gives $\gg_I N$
jumps in $I$ of size at least $c(2N)^{-\tau}$. The left endpoints
of the corresponding open gaps in the range belong to $E$ and are
mutually separated by at least that much. This gives the reverse
bound up to fixed scale factors. Varying $N$ gives

$$
 N_E(r)\asymp r^{-1/\tau}\quad (r\downarrow0).
$$

This proves both box dimension bounds and finiteness of
$\mathcal H^{1/\tau}(E)$. Finite unions preserve the estimates
by using one piece for the lower bound and summing the covers
for the upper bound.

## 3. A mass bound for Hausdorff dimension

Let $\lambda$ be the image by $F$ of normalized length on $I$.
The countable set of jump locations has zero length. In particular
$\lambda$ is supported on $E$.

Take a phase interval of small length $t$ and the **first**
convergent denominator $q\ge 10/t$. The block $q<s\le2q$
supplies at least $tq/2$ interior jumps. Their combined size
is at least a constant times $t q^{1-\tau}$. For any $\epsilon>0$
the preceding denominator is below $10/t$, so
$q\ll_\epsilon t^{-(\nu+\epsilon)}$ by the definition of $\nu$.
Hence the diameter of the image of this phase interval is at least

$$
 c_\epsilon t^{1+(\tau-1)(\nu+\epsilon)} .                   \tag{3}
$$

The inverse image of any interval under a monotone function is an
interval up to endpoints. Applying (3) to its interior gives, for
small intervals $J$ in the range,

$$
 \lambda(J)\ll_\epsilon |J|^{1/[1+(\tau-1)(\nu+\epsilon)]}.
$$

Summing over a cover of $E$ and sending $\epsilon$ to zero
proves the lower Hausdorff bound. If the partial quotients are
bounded, the ratios $q_{n+1}/q_n$ are bounded, so directly
$q\ll 1/t$. The same reasoning then gives
$\lambda(J)\ll |J|^{1/\tau}$ and positive critical measure.

## 4. Two scales give a sharper Hausdorff cover

Consider consecutive denominators $q,Q$ along which $Q/q\to\infty$.
Take an integer $L$ with $L/q\to\infty$ and $L/Q\to0$.
Consider the phases for $1\le s\le L$ in circular order.
They form $q$ clusters around the points of the $p/q$ grid.
Indeed, writing $s=r+tq$ with $1\le r\le q$, the phase is
$r p/q+s(\alpha-p/q)$ modulo one. For fixed $r$ the drift
has one direction and its distance from the grid point is
at most $L/(qQ)=o(1/q)$.

Cut the phase circle at these $L$ points and restrict to $I$.
There are two types of open arcs. Throughout, endpoints of the
ranges are included by closing their hulls after the cuts.

- Between clusters there are $O(q)$ arcs. Their image diameters
  sum to $O(L^{1-\tau})$, because only indices after $L$ can
  contribute. For $0<d<1$, concavity bounds their total $d$-cost
  by $O(q^{1-d}L^{d(1-\tau)})$.
- Within clusters each arc has length $|q\alpha-p|<1/Q$.
  Its interior contains no phase with $s\le Q/10$ for large $q$.
  All such phases stay within $1/(10q)$ of their respective
  grid points and those with the same $r$ continue in the same
  order. Each subsequent block of $Q$ consecutive indices has
  $O(1)$ hits by the grid estimate applied to $Q$. Starting the
  blocks just after $\lfloor Q/10\rfloor$ and summing (1) gives
  diameter $O(Q^{-\tau})$ per arc. Their combined $d$-cost is
  $O(LQ^{-\tau d})$.

Restriction to $I$ can split at most a bounded number of arcs
and only reduces the available jump mass. The maximum diameter
tends to zero. At $d=1/\tau$, taking $L=\lfloor\sqrt{qQ}\rfloor$
gives total cost

$$
 O\left((q/L)^{1-1/\tau}+L/Q\right)=o(1).
$$

Thus the critical measure is zero when the partial quotients
are unbounded. This finishes the dichotomy because the recurrence
$q_{n+1}=b_{n+1}q_n+q_{n-1}$ for the continued fraction digits
$b_{n+1}$ makes their boundedness equivalent to bounded ratios.

If $\nu>1$, take $\log Q/\log q\to\nu$. For $d<1/\tau$ choose
$L=\lfloor q^\beta\rfloor$ with

$$
 \frac{1-d}{d(\tau-1)}<\beta<\tau\nu d .
$$

These inequalities imply $1<\beta<\nu$ and make both costs tend
to zero. Such $\beta$ exists precisely when
$\tau(\tau-1)\nu d^2+d>1$. The positive root gives the asserted
upper bound. For $\nu=1$, §§2–3 already agree. $\square$

## 5. Typical phases give exact local exponents

The distribution seen by choosing a uniform phase has two
computable exponents even when (2) gives different bounds.
For $\lambda$-almost every $y$,

$$
 \begin{aligned}
 \liminf_{r\downarrow0}\frac{\log\lambda([y-r,y+r])}{\log r}
   &=\frac{1}{1+(\tau-1)\nu},\\
 \limsup_{r\downarrow0}\frac{\log\lambda([y-r,y+r])}{\log r}
   &=\frac1\tau .
 \end{aligned}                                               \tag{4}
$$

The same statements hold for any finite mixture of the branch
measures with positive weights. These are relevant for empirically
averaging levels. Irrational rotation is equidistributed, so the
level averages of any continuous test of $F(h_s)$, restricted and
normalized to $h_s\in I$, converge to its $\lambda$-average.
Indeed the composed test with the interval indicator is Riemann
integrable. Perturbations tending to zero do not change this limit.

**The upper local exponent.** The grid argument in §3 at $t=10/q$
shows that balls of radius $c_0q^{-\tau}$ have mass $O(1/q)$
for a sufficiently small fixed $c_0>0$ and every large convergent
denominator $q$. This forces the limsup to be at least $1/\tau$.
For the reverse inequality, at scale $r=2^{-k}$ there are
$O(r^{-1/\tau})$ dyadic cells meeting $E$ by §2. Those with mass
below $r^{1/\tau+\epsilon}$ have total mass $O(r^\epsilon)$.
These bounds are summable in $k$. Almost every point therefore
eventually belongs to a cell of mass at least $r^{1/\tau+\epsilon}$,
which is included in the ball of radius $r$ around it. Interpolating
between consecutive dyadic scales and letting $\epsilon\downarrow0$
gives the upper bound.

**The lower local exponent.** Section 3 gives the required lower
bound for the liminf. For $\nu=1$ the upper exponent already agrees.
Otherwise use the same subsequence $q,Q$ as in §4 and fix
$0<\epsilon<\nu-1$. Almost every $x\in I$ is eventually farther
than $2q^{-1-\epsilon}$ from every point of the $p/q$ grid along
this subsequence. The exceptional lengths are $O(q^{-\epsilon})$,
summable because the denominators grow at least geometrically
every two steps. The phase interval of radius $q^{-1-\epsilon}$
about such an $x$ contains no $h_s$ for
$s\le M=\lfloor Qq^{-\epsilon}\rfloor$, by the drift estimate.
It lies inside $I$ for all sufficiently large $q$.

Each block of $q$ indices after $M$ supplies only $O(1)$ hits.
Since $M/q\to\infty$, the image diameter is at most

$$
 C\sum_{j\ge0}(M+jq)^{-\tau}\ll M^{1-\tau}/q .
$$

A ball about $F(x)$ of this last order contains mass
$\gg q^{-1-\epsilon}$. Its logarithmic ratio along this sequence
gives liminf at most
$(1+\epsilon)/[1+(\tau-1)(\nu-\epsilon)]$. Taking $\epsilon$
down to zero along a countable sequence proves (4).
For a finite mixture the uniform bounds sum, the dyadic argument
uses the union cover, and each individual lower mass estimate
retains its branch weight.

## 6. Arithmetic input and comparisons

For $\alpha=\log_2 3$, [Fan, H. Queffélec and M. Queffélec,
Theorem 2.1](https://doi.org/10.4171/LEM/1040) give
$\|k/\alpha\|\gg k^{-4.117}$, with $\|\cdot\|$ denoting distance
to the nearest integer. They cite work of Rhin and of
[Wu and Wang](https://doi.org/10.1016/j.jnt.2014.03.007).
For the nearest integer $m$ to $q\alpha$,

$$
 \|q\alpha\|=\alpha |q-m/\alpha|\ge\alpha\|m/\alpha\|
 \gg q^{-4.117}.
$$

At consecutive convergent denominators $\|q\alpha\|<1/Q$,
giving $\nu\le4.117$. The resulting lower bound holds on each
nondegenerate interval.

Related work on the classical Denjoy construction includes
[Kra and Schmeling (2002)](https://www.impan.pl/shop/en/publication/transaction/download/product/83878)
and [Edwardes, Theorem 1.1](https://arxiv.org/abs/2611.12323).
In particular the positive root in §4 agrees with the single-level
cover bound in Edwardes after substituting $\delta=1/\tau$.
Those papers study circle maps with a two-sided orbit of gaps.
The estimates above are proved directly for the positive-index
phases used here. No exact Hausdorff dimension formula for a
Denjoy minimal set is used.
