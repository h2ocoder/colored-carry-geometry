# Four pieces of the past and a bound with no fixed period cutoff

[Exact constants](../experiments/cycle_fourth_moment.py) ·
[Finite version](Cycle-arc-extension.md) · [Phase construction](Cycle-four-band.md)

Use the shortened map $T(x)=x/2$ on even inputs and $(3x+1)/2$ on
odd inputs. In a positive integer cycle let $s$ count odd inputs in a
least period of $N$ steps. Write $m,M$ for the smallest and largest
odd inputs and $H_R$ for the number of odd inputs above $Rm$.
All logs below are base two unless marked $\ln$. Put
$\alpha=\log 3$, $\beta=\alpha-1$, $\gamma=2\beta-1$.

## Conclusions

**Theorem 1.** For all sufficiently large $m$, at least one of
the following holds.

* $H_5>s/10^6$.
* $m>s^{2.001}$, in which case
  $0<N/s-\alpha<1/(2s^{2.001})$.

Thus if a cycle avoids a positive frequency of visits above $5m$,
its **own two period counts** must approximate $\log 3$ unusually
well. No irrationality estimate is assumed for this dichotomy.
The second alternative is open.

**Theorem 2, using a recent preprint.** Taking the irrationality
exponent bound $\mu(\log 3)\le3$ of
[G. V. Chudnovsky, Theorem 11.1, arXiv:2610.28079](https://arxiv.org/abs/2610.28079)
as input, along every sequence of such cycles with $m\to\infty$,
$$
 \liminf M/m\ \ge\
 2^{1+\beta+(\alpha-\beta\log 6)/\log(5/2)}
 =3.116822978\ldots .
$$
Here the ratio in the cited result uses natural logarithms of
the multiplicatively independent positive rationals 3 and 2.
The following bounds hold for all sufficiently large $m$ with
that same input.

| $R$ | $H_R/s$ is greater than |
|---:|---:|
| 2.9 | $1/1000$ |
| 3 | $1/2000$ |
| 3.1 | $1/20000$ |
| 3.11 | $1/50000$ |
| 3.116 | $1/500000$ |

Both thresholds in $m$ are ineffective. In particular these results
do not fill any gap between explicit finite tests and the asymptotic
range. The proof below separates the counting theorem from its
Diophantine inputs.

## 1. The counting inequality

For $2\le R\le4$, put $u=\log(R/2)$ and define
$$
 V_R=\min(u,\beta)\log 6+(u-\beta)_+\log(5/2).
$$
For $R=5$ put $e=\log(5/4)$, $w=1-\beta-e$, $h=2\gamma-e$ and
$$
 V_5=h\log 2900+(w-h)\log 398562100+(\gamma-2w+h)\log 7554 .
$$
If $H_R\le qs$ along a sequence with $m\to\infty$, define $(d,L)$
to be $(4q,3)$ for $2\le R\le4$ and $0\le q\le 1/100$, or
$(16q,8)$ for $R=5$ and $0\le q\le 1/1000$. With $H_2^*(d)$ the
binary entropy function (zero at zero), we claim
$$
 \boxed{\displaystyle
 \limsup\frac{\log s}{\log m}
 \le\frac{V_R+4\beta\big(H_2^*(d)+Ld\big)}{3\alpha}.}       \tag{1}
$$

The idea is to count the incoming parity words whose endpoint
residues land in one short interval. Four successive pieces of a
word each contribute a trigonometric polynomial. Hölder's inequality
turns the average of the product into four fourth moments. A fourth
moment counts ways two sums of two affine numerators coincide.

## 2. A window with four usable pieces

Recall the [block construction](Cycle-four-band.md), §§1–2.
At an odd input $x_i$ at time $t_i$ write $\log(x_i/m)=z_i+\phi_i$
with $z_i$ integral and $0\le\phi_i<1$. The increments of
$t_i+z_i$ are one or two. Start a nominal block one time slot before
$t_i+z_i$ at each increment of two into $i$. There are
$p=N-s=(\beta+O(1/m))s$ blocks. They have the following two types.

* $A$ has length two and one nominal odd input.
* $B$ has length three and two nominal odd inputs.

At a block boundary write $t=\phi_i\in[0,\beta)$, using the first
nominal odd input. A boundary with $x_i\le4m$ is usable. Its actual
integer input equals $2m\,2^t\in[2m,3m)$. Between two usable cuts
the number of odd decisions is exactly the nominal count. This
follows from $z_i\le1$ at the cuts and strict time ordering.

The boundary phase moves by $\gamma$ modulo $\beta$ up to an
additive $O(1/m)$ per block, by telescoping the odd-step relation.
The next block is $A$ when $t\ge1-\beta$ and $B$ otherwise, up
to $O(1/m)$ at the threshold. A second input in $B$ has fractional
log height $t+\beta+O(1/m)$. At any $j$ successive blocks the nominal
odd count is $j/\beta+O(1+j/m)$.

We use uniform distribution for windows of $j\to\infty$ with
$j=O(\log m)$. The phase error from the ideal rotation is $O(j/m)$
on the circle. For a fixed nonzero Fourier mode the geometric sum
for the ideal rotation is bounded independently of the starting
point, since $\gamma/\beta$ is irrational. Approximation of interval
indicators from above and below by continuous functions and then
trigonometric polynomials gives an $o(j)$ counting error, uniformly
in the start. In particular a shrinking neighborhood of any fixed
threshold contains $o(j)$ terms. The same phase proportions hold
over the full period by averaging cyclic windows, even with repeated
turns. A specified interval of length $a$ in $[0,\beta)$ therefore
contains $(a+o(1))s$ reference boundaries.

Choose
$$
 n=\frac{\beta}{3\alpha}\log m+O(1),\qquad
 \operatorname{dist}(n\gamma,\beta\mathbb Z)<0.005 .
$$
This is possible because the irrational rotation visits this fixed
open arc with bounded gaps. Indeed the inverse translates cover the
circle by density and have a finite subcover. Take $4n$ blocks before
each reference, with cuts at offsets $0,-n,-2n,-3n,-4n$. For $R=5$
restrict the reference phase to $[0.36,0.54)$. All five cut phases
then exceed $e$ and stay below $\beta$ for large $m$. For $R\le4$
use every phase. Reject references where a cut's first nominal odd
input exceeds $Rm$. This costs at most $5qs$ references and makes
all five cuts usable. Each of the four pieces has binary length and
odd count times $\alpha$ equal to $(\log m)/3+O(1)$.

## 3. The local alphabets and the damage allowance

Call an odd input above $Rm$ an outlier. For $R\le4$ use one block
per unit. For $R=5$, mark a boundary when $t\le e$. A marked boundary
begins a $B$. Attach each marked $B$ to the preceding block, repeating
if necessary. These marks cannot cross a cut. A run of marked $B$'s
has length at most two and follows an $A$.
Indeed on an actual $B$ the new phase is
$t+\gamma+\delta$ with $\delta>0$ bounded by $1/m$, and on an $A$
it is $t+\gamma-\beta+\delta$. An unmarked $B$ therefore cannot
precede a mark. Since $e<2\gamma$, a run cannot exceed two.
The weak inequality at $e$ includes a possible odd input $5m$.

A nonoutlier stays within its unit. For $R=5$ a first odd input
with $z_i=2$ can move one slot before its block only at a mark.
The second odd input in $B$, if a nonoutlier, has $z_i\le1$. All other nonoutliers
have $z_i\le1$ as well. Thus a unit containing no nominal or actual
outlier has exactly its nominal count. In a unit containing a
nominal or actual outlier, record the entire actual parity word.
At most $L$ bits are required for each such unit. The units are
assigned using the actual boundary phases, before grouping the
references.

With $k=4n$ the sum of the numbers of recorded units over all
retained references is at most $2kqs$. Each outlier can be nominal
in $k$ windows and actual in at most $k$, since the two usable ends
enclose precisely the nominal inputs of the window in their original
order. Multiplicities are counted if a window wraps. Hence at most
$s/2$ references for $R\le4$ or $s/8$ for $R=5$ have more than
$dk$ recorded units, with the zero-outlier case immediate.
A positive constant times $s$ references remain in either case.
Specifying the unit locations and contents uses at most
$$
 2^{k(H_2^*(d)+Ld)+o(k)}
$$
groups, by the binomial sum over at most $k$ units.

We also group by the block types, unit types and permitted slots
for nonoutliers. This costs $2^{o(k)}$ groups. To see this, bin
the reference phase into $k$ equal arcs. In each bin the ideal
rotations fix every comparison except within $O(1/k+k/m)$ of the
finitely many phase thresholds, including zero. Only $o(k)$
locations are ambiguous uniformly, each with boundedly many
labels. This applies to the slots of the second odd input as well.

In a fixed group, a recorded unit has one word. For all other units
use all allowed words independently, thereby including every actual
possibility. Total lengths and odd counts are fixed in each piece.

## 4. Counting fourfold coincidences

For a word $v$ of length $\ell$ with $a$ odd decisions write
$2^\ell T^\ell(y)=3^a y+C_v$. If its odd slots start at zero-based
positions $b_1<\cdots<b_a$, then
$C_v=\sum_{i=1}^a 3^{a-i}2^{b_i}$. For one alphabet define
$$
 E=\#\{(v_1,v_2,v_3,v_4):\
 C_{v_1}+C_{v_2}-C_{v_3}-C_{v_4}\equiv0\pmod{3^a}\}.
$$
At every other target residue the count is at most $E$, by
Cauchy–Schwarz on the counts of pair sums and their translate.
The same bound holds over the integers. For a concatenation
$C_{uv}=3^{a_v}C_u+2^{\ell_u}C_v$. Therefore the count of *exact*
integer coincidences in a piece is at most the product of modular
energies of its successive subwords. Work from the right, imposing
the required residue on each subword and then dividing by its
power of three. A fixed recorded unit has energy one.

For $2\le R\le4$ a nominal odd slot can have $z_i=1$ only if
$\phi_i\le u$. At block phase above $u$ all slots are forced.
At phase below $u$ the choices are $10,01$ for $A$ and $101,011$
for $B$ with forced second slot. Each list has energy six. A $B$
with both inputs free also allows $110$, giving energy 15.
These last blocks have phase below $u-\beta$ up to $O(1/m)$.
Per nominal odd visit the first freedom occurs with frequency
$\min(u,\beta)$ and the extra freedom with frequency $(u-\beta)_+$.
This gives log energy at most $V_R$ per nominal odd visit on average,
up to $o(1)$.

For $R=5$ write $A_j$ for $A$ with $j$ attached $B$'s. For $A$
use slots 0 or 1, then for each attached $B$ starting at offset $b$
use $b-1,b,b+1$ for its first odd decision and $b+1,b+2$ for its
second. Keep strictly increasing slot choices. There are 8 and 30
words for $A_1,A_2$, respectively. Every $A$ is followed by a mark.
The frequencies per nominal odd visit of free $B$, $A_1$ and $A_2$
are $w,h,\gamma-h$ respectively. Indeed $A$ has frequency $\gamma$
and there are $e$ marks per odd visit in the limit.

One extra grouping matters. For a free $B$ starting at $t$, put
$t_*=e+\beta-3\gamma$. Iterating the rotation gives the following
units, ignoring a vanishing fraction near thresholds.

| Phase of free $B$ | Subword beginning there | Frequency per odd visit | Energy |
|---|---|---:|---:|
| $(t_*,1-\beta)$ | $B A_1$ | $h$ | 2,900 |
| $(e,t_*]$ | $B A_2 A_2$ | $w-h$ | 398,562,100 |
| Remaining $A_2$ | $A_2$ | $\gamma-2w+h$ | 7,554 |

The checker verifies the successive phases by affine inequalities
at both ends, then enumerates words and squares the multiplicities
of pair differences modulo $3^a$. The indicated subwords are disjoint
since the only free $B$ in each is its first block. At piece ends
and ambiguous phases one can use the individual units, at a total
cost $2^{o(k)}$.

For the table to apply with damage, group an indicated subword
**only if all its units are unrecorded**. If one is recorded, the
product of the remaining individual energies is at most the listed
energy. Indeed $E(B)=15$, $E(A_1)=258$ and $E(A_2)=7554$.
This also works if the recorded unit has a different actual odd
count. Hence the product of the four exact coincidence bounds
is at most
$$
 2^{(4n/\beta)V_R+o(n)} .                                      \tag{2}
$$

## 5. Spacing without a bound on the period

Fix $0<\epsilon<1/6$ and $H=\lfloor m^{1/3-\epsilon}\rfloor$.
Let $A$ be a power of two and $B$ a power of three, each between
$m^{1/3+o(1)}$ and $m^{4/3+o(1)}$. The points
$$
 j(A^{-1}\bmod B)/B\bmod 1,\qquad 0\le j<H,
$$
have circular spacing at least $m^{-1/3-\epsilon}$ for all
sufficiently large $m$.

Indeed, a failure gives $0<j<H$ and $0<|v|\le Bm^{-1/3-\epsilon}$
with $Av\equiv j\bmod B$. Nonzero $v$ follows from $j<B$.
Put $X=Av$, $Y=X-j$. Then $|X|\ge A$, $B\mid Y$, and $Y/X\to1$.
Use the two linear forms $X,X-Y$ at infinity and $X,Y$ at both
2 and 3. Their absolute-value product is at most
$$
 |X|j/(AB)\le m^{-2\epsilon}.
$$
Since $\|(X,Y)\|_\infty\le m^3$ eventually, the product is at
most $\|(X,Y)\|_\infty^{-\epsilon/2}$. Dividing out a common
factor cannot increase the product by the product formula and
only weakens this upper-bound requirement. The
[$p$-adic Subspace Theorem, Evertse's notes, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)
places the resulting primitive pairs in finitely many rational
lines. Their slopes cannot tend to one while always differing
from one. This contradiction proves the spacing assertion, uniformly
over the four pieces and all groups.

## 6. Applying the fourth moments

For a fixed group, let the pieces have lengths $\ell_i$, odd counts
$a_i$, and numerators $C_i$ for $1\le i\le4$ in time order. Write
$$
 B_i=3^{a_1+\cdots+a_i},\quad A_i=2^{\ell_i+\cdots+\ell_4},
 \quad \lambda_i=(A_i^{-1}\bmod B_i)/B_i.
$$
The affine iteration formula reduced modulo $B_4$ gives the final
integer input $y$ in the form
$$
 y/B_4\equiv \sum_i\lambda_i C_i\pmod1 .
$$
In particular each full incoming word accounts for at most one
$y\in[2m,3m)$, as $B_4=m^{4/3+o(1)}>m$. The actual cycle visits
are distinct by least period.

Put $P_i(t)=\sum_{v}\exp(2\pi\mathrm i C_v t)$ over the allowed
words in piece $i$, with multiplicity. The span of its frequencies
is $O(n3^{a_i})$. To see this, take any realized word in the group.
At a slot $b$ of its piece, with $r$ odd inputs strictly before it,
the state there is the start times
$3^r 2^{-b}\prod(1+1/(3x_j))$. The state is at least $m$, the
start is below $3m$ and the product is $1+o(1)$. Thus
$2^b3^{-r}=O(1)$. In every allowed word the earlier odd count
at the same slot changes by at most eight, since all unit counts
are fixed and lengths are at most eight. Each numerator summand
is therefore $O(3^{a_i})$. This bound also covers unattained words.

The normalized Fejér kernel
$$
 K(t)=H^{-2}\left|\sum_{j=0}^{H-1}\exp(2\pi\mathrm i jt)\right|^2
$$
is at least $1/2$ throughout the target interval after centering,
since $Hm/B_4=o(1)$. Its Fourier coefficients are nonnegative
and at most $1/H$, supported on $|j|<H$. Expanding, taking
absolute values and applying Hölder bounds the group's population
by
$$
 4\prod_{i=1}^4
 \left(\frac1H\sum_{j=0}^{H-1}|P_i(j\lambda_i)|^4\right)^{1/4}.
$$

Here is the sampling estimate in detail. For a trigonometric
polynomial $P$ of frequency span $D$ and $\delta$-separated
sample points on the circle,
$$
 \sum_j |P(t_j)|^4
 \le (\delta^{-1}+8\pi D)\int_0^1 |P(t)|^4\,dt .
$$
On each disjoint interval of length $\delta$ centered at a point,
bound the value by the interval mean plus the integral of the
absolute derivative. For $F=P^2$ shifted in frequency to $[0,2D]$,
that derivative has integral at most $2\|F\|_2\|F'\|_2$ over the
circle, at most $8\pi D\|F\|_2^2$ by Parseval. This proves the estimate.
Section 5 applies to $A_i,B_i$, and $D=m^{1/3+o(1)}$ is an upper
bound on the span. Hence each normalized sample moment is bounded
by $m^{2\epsilon+o(1)}$ times the integral. By orthogonality the
integral is precisely the number of integer coincidences in §4.

Use (2), take fourth roots and sum over the groups of §3.
A positive fraction of $s$ visits were counted, so
$$
 \log s\le 2\epsilon\log m+(n/\beta)V_R
       +4n(H_2^*(d)+Ld)+o(\log m).
$$
First pass to the limsup, then let $\epsilon$ decrease to zero.
This proves (1).

## 7. Translating the rate into excursions

The cycle product gives
$$
 0<N/s-\alpha
 =s^{-1}\sum_i\log(1+1/(3x_i))
 \le1/(3m\ln 2)<1/(2m).
$$
The denominators $s$ tend to infinity with $m$, by irrationality.
At $R=5$, $q=10^{-6}$, the right side of (1) is below $0.49975$,
whose product with $2.001$ is less than one. This proves Theorem 1.

More generally an upper bound $\mu$ on the irrationality exponent
of $\alpha$ implies $\liminf\log s/\log m\ge 1/\mu$ by this same
display. Reducing $N/s$ can only strengthen the rational approximation
lower bound in terms of $s$. With $\mu=3$, every row of Theorem 2
has right side in (1) strictly below $1/3$. At $q=0$, solving
$V_R=\alpha$ in $[3,4]$ gives the stated limiting ratio, by taking
$R$ arbitrarily close from below. The preprint input is used only
in this last application.

Run the finite checks with Python 3.10 or later, assertions enabled.

~~~bash
python3 experiments/cycle_fourth_moment.py
~~~

These checks cover the phase inequalities, modular counts and
numerical comparisons. The analytic steps and the external theorems
are separate from the code.
