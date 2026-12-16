# Weighted cancellation across changing exterior windows

16 December 2026 · [Exact checks](../experiments/drop_weighted_windows.py)
· [Two-start test](Drop-zero-lifts.md) · [Changing blocks](Drop-imperfect-repetitions.md)

The two-ended test can use several starts at once even when the
placements and the slopes vary. First we give a restriction on
**every** sufficiently long initial line under the capped tree
hypotheses. Then we strengthen it for the paired placements used
to produce [long zero runs](Drop-power-lifts.md).

## 1. Two lists of rational offsets

Assume a nontrivial positive integer cycle with $m>4096$, both
shared-prime avoidance conditions at two and three, and exponents
at most four. Use [the three possible orders](Drop-zero-lifts.md#2-a-joint-spacing-estimate-for-two-repeated-stretches)
while there is a single complex child. The boundaries at depth $i$
are $u_i,y_i$, with $u_0=y_0=m$. One level has maps
$$
 u_{i+1}=(B u_i+C)/A,\qquad y_i=(E y_{i+1}+G)/F
$$
with $A,F$ powers of two and $B,E$ powers of three. The letters
here denote integer affine data, not words.

For $L$ levels starting after depth $i$, concatenate left pieces
in order and right pieces in reverse order. Write
$(A_i,B_i,C_i)$ and $(F_i,E_i,G_i)$ for the resulting **whole
window** data. Set $P_i=C_i/B_i$ and $R_i=G_i/F_i$. Then
$$
 u_i=(A_i/B_i)u_{i+L}-P_i,\qquad
 y_i=(E_i/F_i)y_{i+L}+R_i.                                  \tag{1}
$$
For any integer weights $w_i$, not all zero, the following hold:

* If $\sum w_i P_i=0$ then $\sum w_i u_i$ is divisible by the
  smallest $A_i$ in the support.
* If $\sum w_i R_i=0$ then $\sum w_i y_i$ is divisible by the
  smallest $E_i$ in the support.

Simply clear the odd denominators in the first equation or powers
of two in the second. There is no requirement of equal slopes,
equal counts across windows, or zero sum of weights.

Both boundary lists more than double at each level. For the left
this follows from the opening. For the right the 30 allowed
layers with $0\le b\le4$ satisfy $F>2E$ and
$(F-2E)4096>G$, verified by the checker. Thus with
$w_i\in\{-1,0,1\}$ the last nonzero term dominates all preceding
terms in each list. For largest supported depth $j$, a cancellation
on the left forces $\min A_i<2u_j$, and on the right
$\min E_i<2y_j$. In particular a repeated word is just the
special case of a two-term relation.

## 2. Many offsets with all subset sums distinct

**Theorem.** Let $L\ge32$ and $m\le2^{L/2}$. If the initial
line reaches $4L$ levels, among the $3L+1$ windows starting at
$0,\ldots,3L$ there is a set of at least $\lceil(3L+1)/2\rceil$
windows on which either the $P_i$ or the $R_i$ have **all subset
sums distinct**. More precisely this holds separately on the left
for all windows with $A_i\ge2^{8L}$ and on the right for all with
$E_i\ge2^{8L}$. These two sets cover every start.

Indeed the [exterior count estimate](Drop-zero-lifts.md#2-a-joint-spacing-estimate-for-two-repeated-stretches)
gives, writing $\alpha=\log_2 3$,
$$
 \log_2(A_i E_i)>16.23L-6>16L,\qquad
 \log_2(u_j/m)\le(4-\alpha)j+11/m,\qquad y_j<2u_j .
$$
The first inequality counts just one window and does not require
a repeated placement. Since $\alpha>19/12$,
$2y_{3L}<2^{8L}$ and $2u_{3L}<2^{8L}$. Apply (1) to the
difference of any two subset sums. The conclusion holds for an
arbitrary interior below the line.

There is a version using an ordinary matrix. For each window
make a row of the $L$ successive increments of $P$ (or $R$)
from the empty window to the full one, extending inwards. The
row sum is $P_i$ (or $R_i$). Thus a relation on all columns is
already forbidden. For example, if two windows can be cut and
recombined to give two others, with the same accumulated left
length and odd count at the splice in the original pair, the
left offsets of the two pairs have equal sum. This follows from
$P(LI)=P(L)+(A_L/B_L)P(I)$ in time order. It rules out four
distinct recombined windows in the left set even when none are
equal. On the right use $R(IR)=R(R)+(E_R/F_R)R(I)$.

## 3. A stronger test for the paired binary placements

Take $S$ last throughout and group levels in pairs, allowing
$(p_1,p_2)=(1,2)$ or $(2,1)$ independently of the simple counts
whenever legal. Denote the choice by $e_i=0$ or $1$ for pair $i$
starting at zero. No equality of the right words is assumed.
The [left pair calculation](Drop-switch-lifts.md) gives
$$
 U x_{i+1}=V x_i+C_i,\qquad x_i=u_{2i},\quad
 U=8192,\quad V=59049,\quad C_i=71225+5760e_i .
$$
Put $\lambda=V/U>7$. The differences $d_i=x_{i+1}-x_i$
satisfy $d_{i+1}=\lambda d_i+(C_{i+1}-C_i)/U>7d_i$,
since $d_i>(\lambda-1)4096$ and $5760/U<1$.
Also $C_i<2(V-U)$, so $x_i+2\le\lambda^i(m+2)$.

For windows of $L$ **pairs** starting at indices up to $j$,
suppose
$$
     6(V-U)\frac{\lambda}{\lambda-1}(m+2)\lambda^j<U^L.       \tag{2}
$$
Then no nonzero integer weights $|w_i|\le6$ on these starts
can make
$$
               \sum_i w_i e_{i+t}\quad\text{constant for }
                       0\le t<L.                             \tag{3}
$$
This includes complementary windows, and more generally an
arbitrary constant, not necessarily zero.

To prove it set $Z_t=U\sum_i w_i d_{i+t}$. The last term dominates
since $\sum_{k\ge1}6/7^k=1$ and growth is strict. Condition (3)
implies $U Z_{t+1}=V Z_t$ for $0\le t<L-1$. Hence
$U^{L-1}\mid Z_0$ and, more strongly, $U^L\mid Z_0$ since
$U\mid Z_{L-1}$ and $\gcd(U,V)=1$. But
$U d_i\le(V-U)(m+2)\lambda^i$, contradicting (2).

**Rank consequence.** For $L\ge64$, $m\le2^L$ and an initial
line of at least $5L$ such pairs, use $j=4L-1$. Inequality (2)
follows at $L=64$ by direct comparison and persists because
$\lambda^4<2^{12}$, using $m+2\le2\cdot2^L$. Put $r=4L$ and
form the $r$ rows $(e_{i+t}-e_i)_{1\le t<L}$ for $0\le i<r$.
Their rational rank $q$ satisfies
$$
              (6r+1)^q\ge 7^r,\qquad
              q\ge\frac{r\ln7}{\ln(6r+1)} .
$$
Indeed all sums of the rows with coefficients $0,\ldots,6$ must
differ. Restricting to a basis of columns preserves their
distinctness, and each column sum lies in an integer interval of
length at most $6r$. This is a necessary lower bound on the
complexity of a long continuation. It does not exclude high-rank
schedules.

## 4. Exact example without long matching windows

The checker constructs four consecutive 256-pair words $A,B,C,D$
with $A+B=C+D$ coordinatewise. Each column is chosen from the six
permitted binary quadruples. There is no repeated 64-level
placement window anywhere in the 2048 levels. The checker
independently composes all four left maps and verifies equality
of the two offset sums. With $j=768$, (2) excludes this schedule
for $m\le2^{900}$.

For comparison, at the top of that range the identical-layer
product estimate alone cannot give this exclusion. Every matching
stretch has fewer than 64 levels, at most eight left bits and
eight right ones per level, so its product is below $2^{1800}$,
already less than $2m^2$ at $m=2^{900}-1$. This compares bounds
only, without suggesting that this value is a candidate.
The example does not rule out using other CRT tests.

Run `python3 experiments/drop_weighted_windows.py` from the repository root.
