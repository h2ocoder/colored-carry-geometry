# The size of each jump in the four-halving probability

[First-drop families and terminal phases](Drop-ternary-phases.md)

Order the first-drop levels by $h_s=\{s\log_2 3\}$. The limiting
probability $R$ of ending in at least four consecutive halvings
jumps down at every $h_s$. We determine the scale of these jumps
and their leading coefficients. In the notation below,

$$
 \boxed{R(h_s)-R(h_s+)
    =s^{-5/2}\big(\kappa_R(h_s)+o(1)\big),\qquad
       0<\inf\kappa_R\le\sup\kappa_R<\infty.}                 \tag{1}
$$

The coefficient in (17) is regulated, meaning that it has finite
one-sided limits everywhere. The estimate holds along the full
sequence, including phases arbitrarily close to older jumps.

The essential cancellation occurs when two walks meet. Exchanging
their remaining steps cancels the two orders of arrival. For paths
that never meet we obtain a sharp estimate in the region $0<x<y$.

## 1. The walk and the estimate

Put $\alpha=\log_2 3$, $A=\alpha-1$, $p=1/\alpha$ and $q=1-p$.
The forward walk $S$ starts at zero and has independent steps
$+A,-1$ with probabilities $p,q$. It has mean zero and variance
$A=\alpha^2pq$ per step. Use the endpoint masses

$$
 b_m(z)=\Pr(S_m=z),\qquad
 u_m(z)=\Pr(S_m=z,\ S_i>0\text{ for }1\le i\le m)
$$

with $u_0(0)=1$. Define

$$
 H(t)=\sum_{m\ge0}\sum_{0\le z<t}u_m(z),\qquad
 D_m(x,y)=u_m(x)H(y)-u_m(y)H(x).
$$

A pair in this note satisfies $0<x<y$ and $y-x\in\alpha\mathbb Z$.
Call it compatible with time $m$ if $x+m\in\alpha\mathbb Z$,
which gives the same condition for $y$. At incompatible times
$D_m=0$. For a bounded pair the compatibility condition places
both endpoints in the support of $S_m$ for all sufficiently large
compatible times.

Write $\mu$ for the mean height of the first strict upper record
of $S$ after time zero. We construct a function $V$ in §3.
For every pair and $m\ge1$,

$$
             0\le D_m(x,y)\le C(1+y)^4m^{-5/2}.              \tag{2}
$$

Uniformly on compatible pairs $0<x<y\le B$ for each fixed $B$,

$$
 \boxed{m^{5/2}D_m(x,y)
      =\frac{V(x,y)}{2A\mu^2\sqrt{2\pi pq}}+o_B(1).}          \tag{3}
$$

Here $V$ is strictly positive. On any fixed line $y-x=k\alpha$,
$k\ge1$ an integer, it has one-sided limits on bounded intervals
of $x>0$.

## 2. Upper records and the reversed walk

Reversing a positive path makes its endpoint a strict upper
record, and conversely. Thus $H(t)$ counts the expected number
of strict upper records below $t$, including the initial height
zero. The walk reaches every positive threshold almost surely.
Indeed it exits $(-L,t)$ almost surely by a long enough run of
equal steps, and mean zero at exit gives an upper-exit probability
at least $L/(L+t+A)$. Let $L$ grow. Reflection gives the analogous
conclusion below zero. The bounded stopped walk justifies taking
expectations in each finite interval.

The successive increases of record height are independent copies
of a variable in $(0,A]$ of mean $\mu>0$, by independence after
each record time. Reaching $t>0$ takes, on average, $H(t)$ such
increases. Summing their means up to the first crossing gives

$$
             t\le\mu H(t)\le t+A\qquad(t>0).                  \tag{4}
$$

For this mean calculation the event that the $j$th increase
is needed depends only on the previous increases. Hence summing
nonnegative terms is valid even before proving finiteness.
We use $H(t)=0$ at $t\le0$.

A reversed walk has increments $-A,+1$ with probabilities $p,q$.
It has $H$ as a positive harmonic function when killed at
nonpositive heights. Indeed $qH(1)=1$ by summing the probabilities
of the first failure of positivity in the forward walk. Failure
is almost sure and occurs on a $-1$ step from height in $[0,1]$.
The forward walk cannot reach exactly 1. Splitting positive paths
by their last step therefore gives

$$
 H(t)=1+pH(t-A)+q\big(H(t+1)-H(1)\big)
     =pH(t-A)+qH(t+1),\qquad t>0.                            \tag{5}
$$

We also need a local upper bound. If $\sigma$ is the first time
$i\ge1$ with $S_i\le0$, then
$\mathbb E[S_j\,1_{\sigma>j}]\le1$ by stopping at $\sigma\wedge j$.
Write $F_j=\Pr(\sigma>j)$. For fixed $0<\delta<1$ and
$j\ge\delta^{-2}$, splitting according to whether
$S_j\ge\delta\sqrt j$ gives

$$
 F_j\le(\delta\sqrt j)^{-1}
             +C\delta F_{\lfloor j/2\rfloor}.
$$

For the second term, condition at $\lfloor j/2\rfloor$ and use
the binomial maximal mass bound $C/\sqrt j$ on the remaining
steps, summing over an interval of length $\delta\sqrt j$.
Choose $\delta$ small and induct to obtain $F_j=O(j^{-1/2})$.
The same split at the midpoint, now with one prescribed endpoint,
gives

$$
                     \sup_z u_j(z)\le C/j,\qquad j\ge1.     \tag{6}
$$

## 3. Two walks that stay ordered

Let $X,Y$ be independent reversed walks starting at $x,y$.
Write $Z_r=(X_r,Y_r)$, and let $\tau$ be the first time the
pair leaves $0<X_r<Y_r$. The difference changes by $0,\pm\alpha$
and starts at a positive multiple of $\alpha$, so the walks
must meet before reversing order. We write $\mathbb E[U\,1_E]$
for the expectation of $U$ restricted to the event $E$.

The mass $u_m(x)$ is also the probability that a reversed walk
from $x$ hits zero at time $m$ while staying strictly positive
beforehand. By (5), a second independent walk from $y$ staying
positive through time $m$, weighted at its endpoint by $H$, has
total mass $H(y)$. Subtract the product with $x,y$ interchanged.
Swap the two tails at the first meeting, preserving their joint
probability and the weight at the positive terminal point.
Every path pair with the higher start finishing at zero must
meet. The uncancelled part is

$$
 D_m(x,y)=
 \mathbb E\!\left[H(Y_m)\,1_{\{\tau>m-1,\ X_m=0,\ Y_m>0\}}\right].
                                                                    \tag{7}
$$

In particular $D_m\ge0$. For $0\le r<m$, conditioning in (7) gives

$$
             D_m(x,y)=
     \mathbb E[D_{m-r}(X_r,Y_r)\,1_{\tau>r}].                  \tag{8}
$$

**Polynomial bounds.** Put

$$
 v(x,y)=xy(y-x)(x+y-1+A),\qquad
 v_+(x,y)=v(x+A,y+A).
$$

Both polynomials are harmonic for the unrestricted pair. To check
this, a reversed increment has mean zero, second moment $A$ and
third moment $A(1-A)$. The mean one-step changes of $xy^3-x^3y$
and $xy^2-x^2y$ are respectively $A(1-A)(x-y)$ and $A(x-y)$.
Translation preserves harmonicity.

On allowed interior pairs $v>0$. At a first exit either $X=Y$ or
$-A\le X\le0$ with $Y-X\ge\alpha$. In the latter case $Y\ge1$
and $X+Y\ge1-A$. Hence $v\le0\le v_+$ at exit. Stopping at
$r\wedge\tau$ gives

$$
 v(x,y)\le\mathbb E[v(Z_r)1_{\tau>r}]
 \le\mathbb E[v_+(Z_r)1_{\tau>r}]\le v_+(x,y).             \tag{9}
$$

The two middle quantities are respectively nondecreasing and
nonincreasing in $r$ by the same exit signs.

**Survival probability.** Write $P_r=\Pr(\tau>r)$. When both
$X_r$ and $Y_r-X_r$ are at least $\delta\sqrt r$, the shifted
polynomial is at least $c\delta^4r^2$. To bound the complementary
event on survival, expose the positions at $\lfloor r/2\rfloor$.
The remaining increments put either coordinate or their difference
into an interval of length $\delta\sqrt r$ with probability at
most $C\delta$ for $r\ge\delta^{-2}$. For the difference, condition
also on the later increments of one coordinate. The estimate
then follows from the same binomial bound used in §2. Thus

$$
 P_r\le C\delta^{-4}(1+y)^4r^{-2}
          +C\delta P_{\lfloor r/2\rfloor}.
$$

Choosing $\delta$ sufficiently small and inducting gives

$$
                        P_r\le C(1+y)^4r^{-2}.              \tag{10}
$$

**Moments.** With $M_r=(\mathbb E[Y_r^6\,1_{\tau>r}])^{1/6}$
and $i=\lfloor r/2\rfloor$, the triangle inequality in $L^6$
and independence of $Y_r-Y_i$ from the past give

$$
 M_r\le M_i+C\sqrt r\,P_i^{1/6}
       \le M_i+C(1+y)^{2/3}r^{1/6}\qquad(r\ge2).
$$

Here a sum of $r-i$ independent bounded centered increments has
sixth moment $O(r^3)$ by expansion. Summing over halvings,

$$
               M_r\le C\big(1+y+(1+y)^{2/3}r^{1/6}\big).
$$

For $y\le C_0\sqrt r$, Hölder's inequality together with (10)
therefore yields, for $0\le k\le6$,

$$
 \mathbb E[(1+Y_r)^k\,1_{\tau>r}]
     \le C_{C_0}(1+y)^4 r^{k/2-2}.                          \tag{11}
$$

**The limiting function.** Define

$$
 V(x,y)=\lim_{r\to\infty}\mathbb E[v(Z_r)1_{\tau>r}].
$$

By (9) it lies between $v$ and $v_+$. On surviving pairs the
difference between these two polynomials is $O((1+Y_r)^3)$,
and so is the difference from the homogeneous polynomial
$v_0(X_r,Y_r)=X_rY_r(Y_r^2-X_r^2)$. By (11) the two expectations
in (9) converge to the same limit, with

$$
       \mathbb E[v_0(Z_r)1_{\tau>r}]=V(x,y)+O_B(r^{-1/2})
                        \qquad(y\le B).                    \tag{12}
$$

At each fixed horizon and fixed gap the expectation is piecewise
polynomial in the starting height, with finitely many cuts.
It is left continuous because survival uses strict positivity.
Uniform convergence on bounded pairs gives the claimed one-sided
limits of $V$ and left continuity in the interior.

**Proof of (2).** By (4), (6) and nonnegativity,
$D_m(x,y)\le C(1+y)/m$. This suffices when $y\ge\sqrt m$ or
$m=1$. Otherwise apply this bound inside (8) at $r=\lfloor m/2\rfloor$
and then (11) with $k=1$. This gives (2).

## 4. A rotation estimate away from the starting point

For every fixed $C_0$ and compatible $0<z\le C_0\sqrt m$ we claim

$$
 u_m(z)=
 \frac{z\,e^{-z^2/(2Am)}}{\mu\sqrt{2\pi pq}\,m^{3/2}}
                  +o_{C_0}(m^{-1}),                        \tag{13}
$$

uniformly in $z$. The absolute error is sufficient here because
we will use (13) after the two walks have already run for a
positive fraction of their time.

For a word with endpoint $z>0$ count the $m$ possible cyclic cuts
by their positions, and let $N$ be the number producing strictly
positive partial sums. Some cut succeeds by rotating at a minimum.
Take any successful rotation and write its partial sums as $s_i$.
In this positive word the cut after $i$, $0\le i<m$, succeeds
exactly when $s_i<s_j$ for all $j>i$. Indeed this implies $s_i<z$,
so the part that wraps around is also positive. In the reversed
word these successes are precisely the strict upper records at
times $m-i$, excluding time zero. The reversed word ends at a
record of height $z$. Thus its first $N$ record increases sum
to $z$.

The choice of a successful rotation is dependent on the path.
To handle this, consider **every** reversed rotation under the
unconditioned independent-step law. Extend each by fresh independent
steps. Each individual extension has independent record increases
in $(0,A]$ of mean $\mu$. With probability $1-O(m^{-5})$,
simultaneously for all $m$ rotations and every $1\le j\le m$,
their first $j$ increases sum to

$$
                   j\mu+O(\sqrt j\log m).
$$

This follows from the bounded independent-sum inequality of
Hoeffding and a union bound. On this event, for an endpoint
$0<z\le C_0\sqrt m$, one has $|z-\mu N|\le C\sqrt N\log m$,
which first gives $N=O_{C_0}(\sqrt m+\log^2m)$ and then
$N=z/\mu+o_{C_0}(\sqrt m)$.

By rotational invariance of the word probabilities,
$m u_m(z)=\mathbb E[N\,1_{\{S_m=z\}}]$. Use $N\le m$ on the
exceptional event and $b_m(z)=O(m^{-1/2})$ elsewhere to get
$m u_m(z)=z b_m(z)/\mu+o_{C_0}(1)$. Stirling's formula at the
binomial count $(m+z)/\alpha$ gives
$b_m(z)=(2\pi pqm)^{-1/2}e^{-z^2/(2Am)}+o_{C_0}(m^{-1/2})$.
This proves (13).

## 5. Computing the leading coefficient

Fix $0<\varepsilon<1/2$. Set $r=\lfloor\varepsilon m\rfloor$
and $l=m-r$. For compatible starts, the surviving coordinates
at time $r$ are compatible with the remaining time $l$.
Equations (4) and (13), on $0<a<b\le C_0\sqrt l$, give

$$
 D_l(a,b)=
 \frac{ab}{\mu^2\sqrt{2\pi pq}\,l^{3/2}}
       \left(e^{-a^2/(2Al)}-e^{-b^2/(2Al)}\right)
                  +o_{C_0}(l^{-1/2}).                       \tag{14}
$$

Use (14) inside (8). On $Y_r\le C_0\sqrt l$ the expected error
is $o_{B,\varepsilon,C_0}(m^{-5/2})$ by (10). Outside this region,
the absolute value of $D_l$ is at most $C(1+Y_r)/l$ by (6)
and (4). The same bound holds for the displayed main term in
(14) because $a e^{-a^2/(2Al)}=O(\sqrt l)$ and $b>a$. Thus
(11) with $k=6$ bounds the combined discarded expectation by

$$
                O_B\!\left(\frac{r}{l(C_0\sqrt l)^5}\right).
$$

Letting $m$ increase and then $C_0$ increase proves that for
fixed $\varepsilon$ the full expectation may use the main term
in (14) with error $o_{B,\varepsilon}(m^{-5/2})$.

Next use $|e^{-t}-1+t|\le t^2/2$ for $t\ge0$. After multiplication
by $ab$, the difference of exponentials in (14) becomes
$v_0(a,b)/(2Al)+O(b^6/l^2)$. The error in the expectation
is $O_B(r/l^{7/2})$ by (11), uniformly for
$0<\varepsilon<1/2$ once $r$ is sufficiently large. Hence

$$
 D_m(x,y)=
 \frac{\mathbb E[v_0(Z_r)1_{\tau>r}]}{2A\mu^2\sqrt{2\pi pq}\,l^{5/2}}
      +O_B(r/l^{7/2})+o_{B,\varepsilon}(m^{-5/2}).           \tag{15}
$$

Substitute (12), multiply by $m^{5/2}$, and let $m\to\infty$
at fixed $\varepsilon$. The factor $(m/l)^{5/2}$ tends to
$(1-\varepsilon)^{-5/2}$ and the scaled Taylor error is
$O_B(\varepsilon)$. Letting $\varepsilon\downarrow0$ proves
(3) with the stated uniformity.

## 6. Applying the estimate to the last four halvings

For clarity, a shortened odd step includes one halving.
At level $s$ a first-drop word has $s$ odd steps and
$n_s+1$ shortened steps, $n_s=\lfloor\alpha s\rfloor$.
Delete the final compulsory zero. As in the
[phase calculation](Drop-ternary-phases.md), the infinite
families correspond to positive words ending at $h_s=\alpha s-n_s$.
Each has the same independent-step weight. Let $J$ count trailing
zeros after deletion. The fraction with at least four final
halvings is $R_s=\Pr_s(J\ge2)$, and its profile is
$R(h)=q^2H(h+2)/H(h)$ for $0<h<1$.

Set

$$
 x(h)=h+1-A,\qquad y(h)=h+2,\qquad
 a(h)=pq\big(1+1_{\{h>A\}}\big).
$$

Read the last two steps in reverse, with signs reversed.
Two up steps have weight $q^2$ and reach $y(h)$. One of each
type reaches $x(h)$. The up step first is always legal, and
the down step first is legal exactly when $h>A$. Two down
steps cannot stay positive since $2A>1$. Consequently for
$s\ge2$, $h=h_s$, $n=n_s$, $m=n-2$ and $w_s=u_n(h)$,

$$
 \begin{aligned}
 H(h)&=q^2 H(y(h))+a(h)H(x(h)),\\
 w_s&=q^2 u_m(y(h))+a(h)u_m(x(h)),\\
 R_s&=q^2u_m(y(h))/w_s.
 \end{aligned}
$$

At $h_s$, the jump in $H(h)$ is $w_s$ and that in $q^2H(h+2)$
is $w_sR_s$. Indeed restoring two zeros gives exactly the
words with $J\ge2$. The irrationality of $\alpha$ makes the
time at each such height unique. Therefore

$$
 \begin{aligned}
 R(h_s)-R_s
   &=\frac{q^2a(h) D_m(x(h),y(h))}{H(h)w_s},\\
 R(h_s)-R(h_s+)
   &=\frac{q^2a(h) D_m(x(h),y(h))}{H(h)(H(h)+w_s)} .
 \end{aligned}                                             \tag{16}
$$

Here $y(h)-x(h)=\alpha$ and $x(h)+m=\alpha(s-1)$.
Also $w_s=O(1/n)$ by (6), $H(h)\ge1$ and
$m/s\to\alpha$. Substitution of (3) in (16) proves (1) with

$$
 \boxed{\displaystyle
 \kappa_R(h)=
 \frac{q^2 a(h)V(h+1-A,h+2)}
      {2A\mu^2\sqrt{2\pi pq}\,\alpha^{5/2} H(h)^2}.}         \tag{17}
$$

The coefficient is bounded and bounded away from zero by
(4), (9) and $x(h)\ge1-A>0$. The uniform limit in §3 and
monotonicity of $H$ make it regulated on the phase interval,
including one-sided limits at 0 and 1. In particular, the
$O(s^{-2})$ bound from the first phase argument sharpens to
two-sided bounds of order $s^{-5/2}$.

The uniform bounded-height estimate for $u_n(h)$ in
[§4 of the phase calculation](Drop-ternary-phases.md) also
gives the corresponding approach to the profile,

$$
 R(h_s)-R_s=
 \frac{q^2 a(h_s)V(h_s+1-A,h_s+2)}
      {2A\mu^2\alpha H(h_s)^2}\,\frac1s+o(s^{-1}).
$$

All these statements concern the distribution over the infinite
families of prescribed first-drop levels. They require no
assumption about first drops from arbitrary starting integers.
