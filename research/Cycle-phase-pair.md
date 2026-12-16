# Thirty-one possible period pairs in a factor-four band

[Block and entropy lemmas](Cycle-four-band.md) · [Exact checker](../experiments/cycle_phase_pair.py) · [Period list](../experiments/cycle_phase_pair.csv)

Let $m,M$ be the smallest and largest **odd** states of a
positive integer Collatz cycle. Use the shortened map, with
one halving per step, and the least period. Write $N$ for the
number of shortened steps and $s$ for the number of odd inputs.

**Computer-assisted theorem.** If $m\ge2^{71}$, $M\le4m$ and
$s\le2^{130}$, then $(s,N)$ belongs to the list of
[31 pairs](../experiments/cycle_phase_pair.csv). In particular

$$
 s\le62\,301\,922\,036\,380\,477\,739\,112 < 2^{76}.
$$

The third column gives a strict upper bound for $m$ separately
for each pair. These are necessary conditions. The calculation
does not establish the existence of a cycle for any listed pair.

The idea is to work on a short interval of log heights where
the succession of block lengths is fixed. We get a lower bound
on the number of visits to that interval by rotation on a circle,
and an upper bound from pairs of incoming and outgoing words.
The interval can be chosen separately for each period range.

## 1. An upper bound on the minimum

Write $\beta=\log_2(3/2)$ and $p=N-s$. Multiplying the
step ratios gives
$$
 0<p-s\beta
 =\sum_{i=0}^{s-1}\log_2(1+1/(3x_i)),
$$
where $x_i$ runs over the odd states in cyclic order.
We use
$$
 m<\frac{0.348}{p/s-\beta}.                                       \tag{1}
$$
In fact the fractional parts of $\log_2(x_i/m)$ advance by
$\beta$ with an extra positive increment below $2^{-72}$.
In any 665 consecutive visits these phases are an equally
spaced grid, translated and perturbed forward by less than
$10^{-4}$. This follows from
$$
 0<664(\beta-389/665+2^{-72})<10^{-4},\qquad
 \beta>389/665,\qquad \gcd(389,665)=1 .
$$
The cyclic order is unchanged because the perturbation is
less than the grid spacing. The sorted phases, indexed from
zero, are at least $j/665-10^{-4}$ by comparing each with
the first sorted phase. Thus the mean of $m/x_i$ over these
visits is at most
$$
 (1+10^{-4})\left(\frac{1}{2\ln2}+\frac{1}{2\cdot665}\right).
$$
Here $2^t\le 1+t$ for $0\le t\le1$, and the left Riemann
sum for $2^{-x}$ on $[0,1]$ differs from its integral by
at most $(1-1/2)/665$. Averaging cyclically gives the same
bound for the full period. Divide by $3\ln2$ and use
$\ln2>0.693$ to obtain (1).

## 2. A controlled population of block starts

Use the [factor-four block decomposition](Cycle-four-band.md).
There are $p$ distinct block starts $y$ between $2m$ and
$3m$. A block has either one odd decision in length two,
or two odd decisions in length three. At consecutive boundaries
let $\theta_j=\log_2(y_j/(2m))/\beta\in[0,1)$, and put
$\theta=\theta_0$. Write $S_j$ for the number of odd inputs
between starts 0 and $j$, with a negative sign if $j<0$.
Then
$$
 \theta_j=\theta+S_j-j/\beta+\epsilon_j,\qquad
 |\epsilon_j|\le 2|j|/2^{71}.
$$
Indeed each block contributes at most two log corrections
and $2/(3\ln(3/2))<2$. Consequently
$S_j=\lceil j/\beta-\theta-\epsilon_j\rceil$.

As in the [word-counting proof](Cycle-product-band.md), take
$P=643173071355$, $Q=2^{40}$. The exact logarithm bounds
give $P/Q<\beta<(P+1)/Q$. Cut the circle into cells at
$\{iQ/P\}$ for the desired indices $|i|\le128$, including
zero. Trim each cell by $10^6/P$ at both ends. Everywhere in
a remaining interval, all the $S_i$ are given by
$\lceil iQ/P-\theta\rceil$, since
$$
 128\left(\frac{Q}{P(P+1)}+\frac{2}{2^{71}}\right)<10^6/P.
$$
Thus all block lengths in the cell are prescribed. We may also
use a shorter subinterval.

For any half-open interval of width $h>1/50000$ the number
$Z$ of block starts with phase inside satisfies
$$
 Z\ge p(h-1/50000)>s(P/Q)(h-1/50000).                           \tag{2}
$$
Indeed $|1/\beta-190537/111457|<4\cdot10^{-12}$ and the
fraction is reduced. In 111457 consecutive blocks the phases
are within circular distance $10^{-6}$ of a translated
uniform grid. The interval trimmed by this amount on each
side contains at least $111457(h-2\cdot10^{-6})-1$ grid points.
Average this bound over all starting blocks.

Let $m<m_0$, and take an interval of width $h$ with upper
endpoint at most $H$. Its $y$-values have diameter at most
$$
 X=\left\lfloor 0.812\,m_0 h(1+H/2)\right\rfloor,              \tag{3}
$$
since $y=2m(3/2)^\theta$, $2\ln(3/2)<0.812$ and
$(3/2)^\theta\le1+\theta/2$.

## 3. Comparing two visits to this cell

Read the blocks in order $r,v,w$, with $y$ at the boundary
between $v$ and $w$. We use $b+j,a,b$ blocks respectively,
where $j\in\{-2,-1,0,1,2\}$ and $n=a+b$. Use the cell cuts
of §2 at all indices from $-n-j$ through $b$.
For a piece $i$ write $L_i,O_i$ for its shortened length and
odd count, and let $A_i,B_i$ count its blocks of lengths
two and three. Its number of word choices is $2^{A_i}3^{B_i}$.
Denote the three such numbers by $R,V,W$.

Set
$$
 D=\left\lfloor X/2^{L_w}\right\rfloor,\qquad
 U=1+\left\lfloor 2D/3^{O_v}\right\rfloor,\qquad
 T=1+\left\lfloor X/3^{O_v+O_r}\right\rfloor .
$$
Require the separation test
$$
 \left|2^{L_w+L_v}d-3^{O_v+O_r}k\right|>
 E=\left\lfloor\frac{15a}{16}2^{L_v}\right\rfloor
 \quad (1\le d\le D,\ k\in\mathbb Z).                         \tag{4}
$$
To justify this threshold, the two available additive
numerators of a length-two block are 1 and 2, and the three
of a length-three block are 5, 7 and 10. At each block in
$v$ the discrepancy after division is at most $5/8$.
Any following complete-block suffix has slope at most $3/2$
by the boundary heights and nonnegative affine correction.
Thus the difference of the two affine numerators for $v$ is
at most $(15a/16)2^{L_v}$. For a fixed $w$, the starts differ
by $2^{L_w}d$. If also $r$ agrees, subtracting the two
middle equations gives the left side of (4) at most $E$.
Hence $r$ distinguishes the visits with a common $w$.

Here (4) is checked by the Euclidean algorithm. For
$A=2^{L_w+L_v}$ and $B=3^{O_v+O_r}$, start with
$(x,y)=(A,B)$ and $(e,f)=(1,0)$. At each quotient
$u=\lfloor x/y\rfloor$ replace these pairs by $(y,x-uy)$
and $(f,e+uf)$. When $x>E\ge y$, the first positive
denominator $d$ giving error at most $E$ is $f$. Indeed the
two vectors $(e,\pm x),(f,\mp y)$ form a basis of
$\{(d,Ad-Bk):d,k\in\mathbb Z\}$ by unimodular updates.
For $0<d<f$ the coefficient of the first vector must be
nonzero and that of the second must be zero or have opposite
sign. Therefore the error is at least $x$. The checker
requires $D<f$.

The [paired entropy inequality](Cycle-four-band.md) with
$c=4/5$ now reads
$$
 Z^{84} 2^{15A_r}3^{20B_r}
 \ \le\ W^{54}V^{60}R^{54}(UT)^{30}.                            \tag{5}
$$
For clarity, it does not require the two outside pieces to
have equal numbers of blocks. For fixed middle words, $d$
lies in one residue class modulo $3^{O_v}$, giving at most
$U$ choices in the signed range. At fixed $d$ the backward
count through $r$ uses at most $T$ periods. The entropy
saving from the $r$ symbols is
$A_r/2+(2/3)B_r\log_2 3$, since the three length-three
letters have all six nonzero ordered differences distinct
modulo nine. These are the only inputs besides separation
and the three word counts. Multiplying the log inequality
by 30 gives (5).

The function `certified` seeks a cell where (2), with a
specified lower bound on $s$, contradicts (5). All interval
widths and diameters are evaluated using integer ratios.
It can shorten the interval from the right to ensure (4)
or to lower $U$ or $T$, always keeping the original upper
endpoint bound $H$ in (3). Failure to find a certificate
does not exclude a period.

## 4. Sifting the period pairs

Use the successive upper Stern–Brocot bounds $A/B$ for
$\beta$ from `one_sided` in the [band checker](../experiments/cycle_product_band.py).
If the lower neighbor is $C/D$, the determinant is one, so
every strictly intermediate fraction has denominator at
least $B+D$. For $B\le s<B+D$ it follows that $p/s\ge A/B$.
The intervals are consecutive from 1 through the cutoff.
Split them further into integer intervals $[l,t]$ with
$t<2l$.

Write $k=pB-As\ge0$ and use the rational upper approximation
$\beta_+$ from the checker. If $k\ge K$, (1) gives
$$
 m < m_0=1+\left\lfloor
 \frac{348B}{1000(A-B\beta_++K/t)}\right\rfloor .
$$
Test successively $K=0,1,2,4,\ldots,64$ until either
$m_0\le2^{71}$ or the phase-cell count rules out this
entire tail at $s\ge l$. For each $0\le k<K$ the remaining
periods satisfy $s\equiv-kA^{-1}\pmod B$. Enumerate these
inside $[l,t]$, recover $p=(As+k)/B$, and repeat the
height and phase tests with the exact $s,p$.

There are 273 subintervals. Only 26 require a nonzero
cutoff, giving 60 individual tests. Exactly 31 pairs
remain after this sieve. To reproduce the list, run the
following from the project root with assertions enabled.

```bash
set -e -o pipefail
python3 experiments/cycle_phase_pair.py | cmp - experiments/cycle_phase_pair.csv
```
