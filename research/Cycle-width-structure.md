# A counting law for every fixed odd-height ratio

[Exact checker](../experiments/cycle_width_structure.py) ·
[First extra input](Cycle-phase-refine.md) · [Reverse norm](Cycle-reverse-norm.md) ·
[Low endpoints](Cycle-odd-range.md)

Let $2^{e_i}x_{i+1}=3x_i+1$ on a positive integer cycle of
least odd period $s$, and let $m=\min_i x_i$. All logarithms
are base two except $\ln$. Write
$$
 \alpha=\log 3,\quad \beta=\alpha-1,\quad
 K=\lfloor\log R\rfloor,\quad \epsilon=\log R-K,\qquad R\ge2.
$$
A low visit has $x_i<Rm$. The choice of strict inequality
simplifies the phase intervals. At most one visit in a least
period can be exactly $Rm$.

**Theorem.** The number of ways to place $n$ consecutive low odd
decisions in the ideal phase model of §1 is $2^{nh(R)+o(n)}$,
uniformly in the initial phase. The model retains the order,
the positive halving counts and the height restriction. The
additional arithmetic restrictions for an integer cycle can only
reduce the resulting asymptotic upper bound. In particular along
any family of cycles with $m\longrightarrow\infty$ and fraction
of visits above or equal to $Rm$ tending to $q<1$,
$$
 \boxed{\displaystyle
 \limsup\frac{(1-q)\log s}{\log m}
 \ \le\ \frac{h(R)+H_2(q)+2q}{\alpha}.}                         \tag{1}
$$
Here $H_2(q)=-q\log q-(1-q)\log(1-q)$, with $0\log0=0$.

The function $h$ is strictly increasing, continuous and computable
by two-sided bounds for every fixed $R$. Below 6 an exact finite
calculation suffices. The first few changes in the count are

| Range of $R$ | Possible numbers of odd decisions in one group | Numbers of choices, respectively |
|---|---|---|
| $4<R<9/2$ | 1, 2, 3 | 2, 3, 8 |
| $9/2<R<81/16$ | 2, 3, 5 | 3, 8, 30 |
| $81/16<R<16/3$ | 2, 5, 7 | 3, 30, 112 |
| $R=11/2$ | 5, 7, 12 | 30, 112, 4141 |

For example $R=4.4$ still permits isolated moves into the preceding
block. Just above $4.5$ two such moves can interact. The two
choices of whether to move cannot be counted independently.
Section 2 gives an exact rule for these interactions at every
width, including a bound for the weighted pairs in the
[reverse argument](Cycle-reverse-norm.md). Formula (1) alone
gives no new exclusion at $R=4.4$.

## 1. One height label per odd visit

Write $\log(x_i/m)=z_i+\phi_i$ with integer $z_i$ and
$0\le\phi_i<1$, and put $\delta_i=\log(1+1/(3x_i))<1/(2m)$.
Then
$$
 \phi_i=\{\phi_{i-1}+\beta+\delta_{i-1}\},\qquad
 c_i=[\phi_i<\beta],\qquad
 e_{i-1}=1+c_i+z_{i-1}-z_i .
$$
Indeed $\phi_i+\delta_i<1$ because $x_i+1/3$ stays below the
next integer boundary $2^{z_i+1}m$. Thus $c_i$ counts the wrap.
Set $H(u)=K-1+[u<\epsilon]$. Low visits obey
$$
 0\le z_i\le\min\{H(\phi_i),z_{i-1}+c_i\}.                        \tag{2}
$$

In the ideal model use $\theta_i=\{\theta_0+i\beta\}$ for the
phases. Use row and column indices $a,b=0,\ldots,K$ and put
$$
 M(u)_{ab}=[b\le H(u)]\,[b\le a+[u<\beta]] .
$$
The row sum starting at $z_0$ in
$M(\theta_1)\cdots M(\theta_n)$ counts the paths in (2).
For fixed start and phases the paths and their exponent words
determine one another. A varying initial label costs a factor
at most $K+1$. One can use the same matrices with the actual
phases for a fixed finite string on a cycle.

## 2. Arbitrarily many arrivals from later blocks

Here is an equivalent rule that works directly with the binary
decisions of the shortened map. Write $t_{i+1}=t_i+e_i$,
$q_i=t_i+z_i$. Then $q_i-q_{i-1}=1+c_i$. Start a block at
$b_j=q_{i_j}-1$ for each $i_j$ with $c_{i_j}=1$. There are
no consecutive zeros among the $c_i$. Hence the nominal odd
count $i_{j+1}-i_j$ is one or two and the length
$b_{j+1}-b_j$ is two or three.

At a cut $b_j$ let $p_j$ count the odd inputs of indices
$i_j,i_j+1,\ldots$ already placed strictly before the cut.
Every index below $i_j$ is already placed, since
$q_{i_j-1}=b_j-1$ and $z\ge0$. In a low string
$0\le p_j\le K-1$, since $q_{i_j+r}\ge q_{i_j}+r$ and
$z\le K$. With $p_j=a$ and $p_{j+1}=b$ fixed, precisely the
following indices must be assigned to this block, in order,
$$
 i_j+a,\ i_j+a+1,\ldots,\ i_{j+1}+b-1 .
$$
Reject a negative count. Enumerate the subsets of slots in
$[b_j,b_{j+1})$ of the prescribed size. Accept a subset if
every assigned slot $t_i$ satisfies
$0\le q_i-t_i\le H(\phi_i)$. Denote the number accepted by
$P_j(a,b)$. There are at most three subsets of a given size.

**Exact forward count.** Between two cuts with $p=0$ the
number of possibilities is
$$
 (P_1\cdots P_l)_{00}.                                         \tag{3}
$$
Indeed at prescribed intermediate $p$ the blocks partition the
ordered list of indices, so every local choice can be combined
with every other one. Conversely the actual word determines
all the intermediate $p$ by its prefix counts. This proves (3).
Zero at the first cut means $z_{i_1}\le1$, the very same
condition obtained by starting (2) from label zero just before
that first carry. The next cut after the string admits such an
extension irrespective of the last label.

**Backward pair bound.** Put $u=(8/3)^{1/3}$, $v=(27/7)^{1/3}$.
Replace the entry $k=P_j(a,b)$ by
$$
 0,\ 1,\ u,\ v\quad\text{for }k=0,1,2,3
$$
except when the available words contain both 100 and 001.
Then the middle possibility 010 also occurs, since the one
allowed slot varies through an interval. Use $u+1$ for these
three choices. Denote the resulting matrix by $G_j$.

Suppose a comparison of visits satisfies the hypothesis of
[the reverse norm bound](Cycle-reverse-norm.md), §3,
including separation, common cut positions with $p=0$,
the fixed phase constraints on the past, and multiplicity
bounds $U,T$. If $V,W$ bound the numbers of middle and future
words, then the visit count $Z$ satisfies
$$
 Z^3\le (VW)^2 UT\,\big((G_1\cdots G_l)_{00}\big)^3 .             \tag{4}
$$
The product here runs over the past only. To see this, group
first by all intermediate $p_j$ in the past. On each block of
length two the two one-odd choices have affine numerators 1,2
modulo 3. On each block of length three the two-odd choices have
numerators 5,7,10 modulo 9. In either list the ordered nonzero
differences are distinct, also on every subset. The one-odd
choices of length three have numerators 1,2,4 modulo 3.
Split the full list into the pair with numerators 2,4 and the
singleton with numerator 1. In all cases each remaining local
alphabet is fixed or has size two or three and the required
difference property. Fixed blocks contribute one, including
blocks without odd decisions. Apply the reverse bound separately,
take cube roots and sum over splits and intermediate $p_j$.
This yields (4). It changes only the local count and does not
supply the separation or multiplicity hypotheses.

## 3. Exact groups below six

Use ideal phases. For $2\le R\le3$, each phase below
$\epsilon=\log(R/2)$ permits an independent extra label 1,
giving $h=\epsilon$. For $3\le R<4$, every carry offers two
choices. At each noncarry phase below $\epsilon$ the preceding
carry and this step together offer three choices in place of
two. Hence $h=\beta+(\epsilon-\beta)\log(3/2)$.

For $4\le R<6$ use $\epsilon=\log(R/4)<\beta$ and write

| Letter | Phase | Carry | Maximum label |
|---|---|---:|---:|
| $D$ | $[\epsilon,\beta)$ | 1 | 1 |
| $A$ | $[0,\epsilon)$ | 1 | 2 |
| $B$ | $[\beta,1)$ | 0 | 1 |

Every $D$ starts the count afresh, since labels 0 and 1 are
both possible regardless of the preceding label. Equivalently
$p=0$ at that cut. Starting from $x\in[\epsilon,\beta)$ let
$\tau(x)$ be the time of the first positive return to that
interval. Let $F(x)$ count the label assignments from this
$D$ through the site just before the return. Then
$$
 h(R)=\int_\epsilon^\beta \log F(x)\,dx .                        \tag{5}
$$
Indeed the return times are uniformly bounded by the uniform
distribution argument in §4. Each group contributes its log
count at its first phase, and only bounded ends are omitted.
The integrand is a step function. For rational $R$ the powers
of two of all the partition points are rational, as the rotation
multiplies $2^x$ by $3/2$ and divides by two on wrapping.
Thus one can compute (5) using only comparisons of rationals
and logarithms.

For $0\le\epsilon\le b=1-\beta$, put
$\gamma=2\beta-1$, $d=\lfloor\epsilon/\gamma\rfloor$,
$\eta=\epsilon-d\gamma$. A $D$ at phase $x<b$ gives the group
$DB$, since the next two phases are $x+\beta$ and $x+\gamma$
and the second lies in the return interval. This group has three
choices. For $x\ge b$ the next phase is $x-b\in[0,\gamma)$.
While the phase is below $\epsilon$, each successive $AB$ adds
$\gamma$ to it. This gives groups $D(AB)^j$ with $j=d,d+1$
on lengths $\gamma-\eta,\eta$ respectively. In particular
$$
 \boxed{h(R)=(b-\epsilon)\log 3
        +(\gamma-\eta)\log F_d+\eta\log F_{d+1}.}               \tag{6}
$$
The forward counts and the cube-root costs for these groups are
$$
 F_j=(2,1)\begin{pmatrix}3&1\\2&1\end{pmatrix}^{j}
          \binom10,\qquad
 G_j=(u,1)\begin{pmatrix}v&1\\u&1\end{pmatrix}^{j}
          \binom10.
$$
In fact the initial length-two block has 2 or 1 choices according
as the next cut has $p=0$ or 1. Each $AB$ has length three.
If the current cut has $p=0$ there are 3 or 1 choices for next
$p=0$ or 1. If the current cut has $p=1$, the $B$ can occupy
either of the last two slots when next $p=0$, and only the
middle slot when next $p=1$. This proves the matrices.
The block $DB$ contributes $v$ to the cube-root cost. By the
characteristic polynomial,
$$
 F_0=2,\quad F_1=8,\quad F_{j+2}=4F_{j+1}-F_j.
$$
The next counts are 30 and 112. The breakpoints $4.5$ and
$81/16$ are $4(9/8)$ and $4(9/8)^2$, since $2^\gamma=9/8$.
For larger $\epsilon$ below $\beta$, (5) still works even
when consecutive $A$ letters appear.

## 4. Uniform growth and dependence on the width

Let $A_n(\theta),B_n(\theta)$ be the row sums of the product
in §1 from labels 0 and $K$ respectively. They are the smallest
and largest row sums by monotonicity. For
$D=\lceil K/\beta\rceil$,
$$
 B_n(\theta)\le (K+1)^D A_n(\theta).                             \tag{7}
$$
Indeed start from 0 and always choose the largest possible next
label. After $D$ steps this greedy path has reached the same
label as the greedy path from $K$. Either a cap has intervened,
which makes the paths agree, or at least $K$ carries have
occurred. The possible labels at each time form an initial
interval. Every path from $K$ can therefore be matched by a
path from 0 agreeing at step $D$ and thereafter. The number of
possible discarded prefixes is at most $(K+1)^D$, which also
suffices if $n<D$.

For any fixed positive integer $r$ define
$$
 a_r=\frac1r\int_0^1\log A_r(\theta)\,d\theta,\qquad
 b_r=\frac1r\int_0^1\log B_r(\theta)\,d\theta.
$$
Then
$$
 a_r\le h(R)\le b_r,\qquad b_r-a_r\le D\log(K+1)/r .             \tag{8}
$$
To prove existence as well as the bounds, divide a long path
into consecutive pieces of length $r$, with a bounded remainder.
The smallest row sums multiply to a lower bound and the largest
to an upper bound. The average logs on these pieces converge
uniformly in the starting phase to their integrals, since the
piece starts follow rotation by the irrational $r\beta$ and
the logs are step functions. For completeness, the pigeonhole
principle gives reduced rationals $p/l$ with unbounded $l$
approximating $r\beta$ within $1/l^2$. A string of $l$ successive
phases stays within $1/l$ of a translated uniform grid of $l$
points. Thus each interval has bounded counting error on such
a string, uniformly in its start. First let the total length
grow and then let $l$ grow. This proves uniform distribution.
The upper and lower rates differ by at most the gap in (8)
for every $r$, proving the common limit.

On a fixed band allow $0\le\epsilon\le1$, with the last endpoint
equivalent to the next band at zero. For $\epsilon'<\epsilon$
write $\Delta=\epsilon-\epsilon'$. Then
$$
 \frac{\log(1+(K+1)^{-D})}{D}\Delta
 \ \le\ h(2^{K+\epsilon})-h(2^{K+\epsilon'})
 \ \le\ \Delta .                                                \tag{9}
$$
For the upper bound clamp each label to the lower cap. This
preserves (2), since the cap can increase only on a carry, and
then by at most one. At each changed site at most two original
values are possible, costing one bit. Such sites have density
$\Delta$.

For the lower bound choose changed sites at least $D$ steps
apart, excluding the first $D$ steps. Greedy selection gives
at least $n\Delta/D-o(n)$ sites. On any chosen subset of these,
replace the last $D$ steps up to each selected site by the
greedy path with the larger caps, beginning at the current
label. This path dominates the old one and reaches the upper
cap $K$ at the site. Indeed the greedy path starting at $K$
follows every cap exactly, and (7) gives agreement after $D$
steps. An unchanged site among the candidates still has label
at most $K-1$. Thus distinct subsets produce disjoint sets
of outputs. A subset of size $j$ costs at most $(K+1)^{Dj}$
preimages. Summing proves the lower bound in (9).

Finally
$$
 \lim_{R\to\infty}h(R)=\alpha H_2(1/\alpha).
$$
For the upper bound the $n$ positive exponents have sum at
most $\alpha n+K+1$, by telescoping (2). Count compositions.
For the lower bound take blocks of length $l$, starting and
ending at label $l$, and choose $K\ge2l+1$. If the block has
$C$ carries, every composition of $l+C$ into $l$ positive
parts works, since every partial change of label lies between
$-C$ and $C$. There are $\binom{l+C-1}{l-1}$ words, and
$|C-l\beta|<1$. These choices concatenate. Take $l$ to infinity
using the usual binomial entropy bounds, which follow by taking
the largest term in the binomial distribution with success
probability equal to the chosen fraction.

## 5. Actual phases and sparse high visits

The actual phase increment differs from the ideal one by at
most $1/(2m)$. For fixed $r$, consecutive pieces of length
$r$ still have uniformly distributed starting phases as
$m,n\to\infty$. In the grid proof above, keep $l$ fixed
until after these limits. The extra error over $l$ pieces
is at most $lr/(2m)$. A piece agrees with the ideal symbols
from its start unless that start is within $r/(2m)$ of one
of the finitely many thresholds pulled back from $0,\beta,
\epsilon$. The proportion of such pieces tends to zero by
first enclosing those thresholds in arbitrarily short fixed
intervals. Each exceptional piece costs at most $r\log(K+1)$
bits for its labels.

We must also count the symbol patterns themselves. Ideal
pieces have at most $3r+1$ patterns as their starting phase
varies. On a perturbed piece, for each of the three thresholds
at most one of the $r$ ideal phases is close enough to change
sides, once $m$ is large relative to $r$. Partition the starting
circle at the pulled-back thresholds and at both ends of each
of their neighborhoods of radius $r/(2m)$. There are $O(r)$
cells including endpoints, each with at most $2^3$ possible
changes. Hence the total pattern cost per step is
$O((\log r)/r)$ in the limit. The upper integral in (8) and
then $r\to\infty$ give a combined upper bound
$2^{(h(R)+o(1))n}$ for patterns and paths of low labels,
uniform as $m,n\to\infty$. The same estimate holds for
clamped labels along any actual trajectory.

For a length $n$ path starting and ending low, suppose $j$
visited states after the start are high. Record their positions
and their $j$ incoming exponents. Each maximal run of $a$
high visits begins after a label at most $K$ and ends at
a label at least $K$. Telescoping shows that the $a$ incoming
positive exponents sum to at most $2a$. Thus the $j$ recorded
exponents have at most $\binom{2j}{j}\le4^j$ possibilities.
Together with the clamped labels and the carries, these
records recover the full path by (2)'s exponent identity.

Set $L=\lceil\log_3((R-1)m/2+1)\rceil$. For each low endpoint
go back $L$ low visits, so the word has variable length
$n=L+j$. The words are distinct by the
[low endpoint argument](Cycle-odd-range.md), §1. Equal
words would force the two low endpoints to differ by a
multiple of $2\cdot3^n$, larger than their allowed separation
unless equal. For the actual high fraction $q_m$ the mean
length is $L/(1-q_m)$, since each gap between successive
low visits appears $L$ times with multiplicity.

For any $h'>h(R)$ and sufficiently large $m$ there are at
most $2^{h'n}\binom{L+j}{j}4^j$ words with the given $j$.
Multiply each word by $2^{-h'n}(t/4)^j$, with $0<t<1$.
Summing the upper bounds gives $(1-t)^{-L-1}$. The geometric
mean lower bound on the same sum is
$$
 (1-q_m)s\,2^{-h'L/(1-q_m)}
                (t/4)^{Lq_m/(1-q_m)} .
$$
Take logarithms, divide by $\log m$, let $h'\downarrow h(R)$,
and use $t=q$ for $q>0$ or $t\downarrow0$ for $q=0$.
This proves (1).

## 6. Numerical checks

The [checker](../experiments/cycle_width_structure.py)
compares the two exact counts (2) and (3) on all ten-visit
phase patterns beginning at a carry at thirteen sample widths.
It verifies (6) against first returns, then uses (8) at widths
without the reset interval. The following intervals are rounded
outwards.

| $R$ | Enclosure for $h(R)$ | Method |
|---|---|---|
| $4$ | $[0.82774387,0.82774388]$ | (5) |
| $4.4$ | $[0.88481299,0.88481300]$ | (5) |
| $4.5$ | $[0.89826912,0.89826913]$ | (5) |
| $5$ | $[0.94720318,0.94720319]$ | (5) |
| $5.5$ | $[0.99008017,0.99008018]$ | (5) |
| $5.9$ | $[1.02059659,1.02059660]$ | (5) |
| $6$ | $[1.02457289,1.02999131]$ | (8), $r=192$ |
| $8$ | $[1.11657181,1.12477844]$ | (8), $r=192$ |
| $16$ | $[1.24974558,1.26504488]$ | (8), $r=192$ |

Phase comparisons are exact. To enclose $\ln x$ on $[1,2]$
the checker uses $y=(x-1)/(x+1)$, sums $2y^j/j$ over odd
$j\le47$ with outward rounding, then bounds the tail by
$2\cdot3^{-49}/(1-1/9)<2^{-72}$. This also encloses base-two
logs by division. The estimates count allowed patterns.
They give no assertion that all such patterns are realized on
integer cycles.
