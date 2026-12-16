# Counting the two sides of a cycle visit simultaneously

[Integer certificate](../experiments/cycle_four_band.py) · [Both-end packing](Cycle-height-packing.md) · [A minimum that absorbs a drop](Cycle-minimum-return.md) · [Earlier two-window method](Paired-windows.md)

Write $x_i$ for the odd states on a positive integer cycle of least
odd period $s$, and $2^{e_i}x_{i+1}=3x_i+1$. Put $m=\min x_i$,
$M=\max x_i$ and $H_4=\#\{i:x_i>4m\}$.

**Computer-assisted theorem.** Suppose $m\ge2^{71}$ and either
$s\le2^{16384}$ or $m\le2^{32781}$. Each applicable row holds.

| Further condition | Conclusion |
|---|---|
| $s\ge2^{128}$ | $M>4m$ |
| $s\ge2^{150}$ | $H_4>s/6000$ |
| $s\ge2^{400}$ | $H_4>s/1000$ |

Combining the first row with the [shorter period sieve](Cycle-phase-pair.md)
restricts $M\le4m$ to [31 pairs of counts](../experiments/cycle_phase_pair.csv)
in this range. Each one also requires more than $s/4000$ odd
visits above $3.65m$ by [both-end packing](Cycle-height-packing.md).

The lower bound on $m$ is an explicit hypothesis. For nontrivial
cycles it follows from [Barina's verification](https://doi.org/10.1007/s11227-025-07337-0).
The estimates on $s$ in this table refer to odd visits, not the
number of shortened steps. The argument neither exhausts all
periods nor excludes cycles with sufficiently many high visits.

The key is to pair states whose **future** parity instructions
agree. Their difference must contain a large power of two.
The **past** gives a different test. In a three-step block of
the form below there are three choices, but a nonzero difference
modulo nine identifies both choices, in order. This costs
information every time the two pasts differ. Too many different
points cannot fit into the available range.

## 1. Why blocks of two and three appear

Use $T(x)=(3x+1)/2$ for odd inputs and $T(x)=x/2$ otherwise.
Put $\alpha=\log_2 3$ and $\beta=\alpha-1$. Unwrap the cycle
on an infinite time axis, with odd steps at times $t_i$ and
$t_{i+1}-t_i=e_i$. Write
$$
 \log_2(x_i/m)=z_i+\phi_i,\quad z_i\in\mathbb Z_{\ge0},
 \quad 0\le\phi_i<1,\quad q_i=t_i+z_i .
$$
With $\delta_i=\log_2(1+1/(3x_i))<1/(2m)$ we have
$$
 q_{i+1}-q_i=\lfloor\phi_i+\alpha+\delta_i\rfloor\in\{1,2\}.
$$
Consecutive increments of one are impossible since $2\alpha>3$.
Moreover $\phi_i+\delta_i<1$, since the integer $x_i$
is strictly below $2^{z_i+1}m$ and adding $1/3$ cannot reach
that integer. At each index with $q_i-q_{i-1}=2$, therefore,
$\phi_i<\beta$.

Begin a block at time $q_i-1$ at each such index. Its nominal
odd visits are those from $i$ through the index before the next
block begins in this indexing. The lengths and nominal counts are

| Successive increments from $q_i$ | Length | Nominal count | Allowed parities with this count |
|---|---:|---:|---|
| 2 | 2 | 1 | 10, 01 |
| 1, 2 | 3 | 2 | 110, 101, 011 |

If $x_i\le4m$, then $z_i\in\{0,1\}$ by oddness.
Its actual time $t_i$ is one of $q_i-1,q_i$, within its
nominal block. Each higher visit can leave its nominal block
and enter another one. Thus at most $2H_4$ blocks per period
have the wrong count. Call them exceptional. At each exceptional
block record its exact decision word. There are at most five
possibilities outside the allowed list at either length.

Let $N=\sum_i e_i$. Summing the increments gives $N-s$
blocks and $N-s>\beta s$ by the product of the step ratios.
Call a boundary usable if its first nominal odd state $x_i$
is low, meaning $x_i\le4m$. In that case $t_{i-1}<q_i-1\le t_i$.
The actual input at the boundary is
$$
 y=2^{1-z_i}x_i=2m\,2^{\phi_i}\in[2m,3m).
$$
In particular between any two usable boundaries the total
number of odd decisions agrees with the nominal count.
All such $y$ in one period are distinct because the shortened
cycle also has least period $N$.

## 2. The list of lengths is almost a rotation

At successive block boundaries define $\theta_j=\phi_i/\beta$
using the associated nominal index $i$, even for an unusable
boundary. Count nominal odd visits forward from one reference
boundary, using signed counts $S_j$ for earlier ones.
Since a block has length one more than its nominal count,
telescoping gives
$$
 \theta_j=\theta_0+S_j-j/\beta+\epsilon_j,\qquad
 |\epsilon_j|\le |j|/(m\beta).
$$
Here the errors are sums of at most $2|j|$ of the $\delta_i$
divided by $\beta$. Consequently
$S_j=\lceil j/\beta-\theta_0-\epsilon_j\rceil$.

For a string of $l\le20000$ blocks containing the reference
boundary, the checker verifies that every $k/\beta$,
$1\le k\le20000$, is more than $10^{-8}$ away from an
integer. This separates all the ceiling thresholds, including
zero. The errors are below $10^{-12}$. Thus a single
$\theta\in[0,1)$ within $10^{-12}$ of $\theta_0$ gives
$S_j=\lceil j/\beta-\theta\rceil$ throughout the string.
Indeed at most one threshold is close enough to change, and
one can put $\theta$ on the required side of that threshold.
The threshold at zero for $S_0$ never needs a change.

Partition $[0,1)$ at the thresholds and into $H$ equal intervals.
There are at most $H+l$ cells, each fixing all block lengths.
If $H\le10^6$ and the reference boundary is usable, the
possible values of $y$ in one cell have diameter at most
$1.23m/H$, since $3\ln(3/2)(1/H+2\cdot10^{-12})<1.23/H$.
Any $j$ consecutive blocks in the string have one of the two
nominal counts $o(j),o(j)+1$ and one of the two lengths
$L(j),L(j)+1$, where
$$
 o(j)=\lfloor j/\beta\rfloor,\qquad L(j)=j+o(j).
$$

## 3. A pair count with one common future

Split a length pattern into three consecutive strings $r,v,w$.
The reference boundary is between $v$ and $w$. The outer
strings need not have the same block count in this section.
Require all four cuts to be usable, including the two ends.
Group reference values by their cell and the locations and
decisions of every exceptional block. Work in one group
of $P$ reference values in an interval of diameter at most $X$.

For a string $u$ let $L_u,O_u$ be its length and odd count.
For each ordinary block with $k$ choices put $k=2$ or 3
as in the table. For an exceptional block put $k=1$ since
its word is fixed. Denote the products of the $k$'s over
$r,v,w$ by $R,V,W$ respectively. A particular decision word
$u$ acts by
$$
 T^{L_u}(x)=(3^{O_u}x+C_u)/2^{L_u}.
$$
We abuse notation slightly by using $u$ for a string and its
particular word. All counts and lengths are fixed within the
group. On a realized $v$, $0\le C_v/2^{L_v}\le O_v$.
Indeed the relative correction is a product of factors
$1+1/(3x_i)$, and $1-\exp(-t)\le t$ applied at the endpoint
$y<3m$ proves this bound.

**Separation test.** Suppose distinct $y,y'$ share the word
$w$. Then $y'-y=2^{L_w}D$ for an integer $D\ne0$, since each
common decision removes one factor of two from a difference.
If they also share the word $r$, the inputs to $v,v'$ differ
by a multiple of $3^{O_r}$. Subtracting the two middle
relations gives
$$
 A D-B K=C_{v'}-C_v,\quad
 A=2^{L_w+L_v},\quad B=3^{O_r+O_v},\quad K\in\mathbb Z.
$$
To exclude this, it suffices to find coprime $p,q$, $q>0$,
with $D_0=\lfloor X/2^{L_w}\rfloor$ such that
$$
 q>2D_0,\quad 2D_0|qA-pB|<B,\quad
 2q\,O_v2^{L_v}<B.                                           \tag{1}
$$
In fact $pD-qK\ne0$, so $B\le q|AD-BK|+|D||qA-pB|<B$.
Whenever this separation holds, $r$ distinguishes the states
within each fixed $w$.

**Weighted count.** For an ordered pair in the group with common
$w$, give it weight $\omega$, the product of $k$ over the
blocks of $r$ where the two words differ. Include diagonal
pairs. Then
$$
 \sum\omega\le V^2 R\,D_* T_*,
 \quad D_* =1+\left\lfloor\frac{2X}{2^{L_w}3^{O_v}}\right\rfloor,
 \quad T_* =1+\left\lfloor\frac{X}{3^{O_v+O_r}}\right\rfloor .
                                                               \tag{2}
$$
To prove it fix $v,v'$ but pool all choices of the common
future. They determine $D$ modulo $3^{O_v}$ and $y$ modulo
$3^{O_v}$, by the affine relations and invertibility of two.
This gives at most $D_*$ choices of $D$. At fixed $D$, as
$y$ increases by $3^{O_v}$, both inputs to $v,v'$ increase by
$2^{L_v}$. We need at most $T_*$ full runs of $3^{O_r}$
consecutive indices to cover all $y$. A pair of values
determines its forward path, so pooling introduces no
additional factor $W$.

Read $r$ backwards. For a block of length $j$ with $u$ odd
inputs, the endpoint residue is $2^{-j}C\bmod 3^u$. For the
two ordinary lengths the available $C$ values are
$$
 \{1,2\}\pmod3,\qquad\{5,7,10\}\pmod9.
$$
In each list **all ordered nonzero differences are distinct**.
For the current fixed difference of endpoints, a zero residue
difference leaves $k$ equal choices of weight one, and any
nonzero difference leaves at most one choice of weight $k$.
Each choice takes one index class modulo $3^u$. For an
exceptional block a fixed word takes at most one class,
also when $u=0$. Restricting to one class and inverting the
block gives equal strides again, multiplied by $2^j$,
still units modulo three. Induction over a full run now
gives total weight at most $R$, proving (2).

## 4. How much information different pasts require

All entropies below are in bits. For a distribution $p$ on
$k=2,3$ symbols let $h(p)=-\sum p_i\log_2 p_i$. We use
$$
 \log_2 k\left(1-\sum_i p_i^2\right)
 \ge(1-1/k)\log_2 k-\tfrac45(\log_2 k-h(p)).                  \tag{3}
$$
Equivalently
$\ln k\sum(p_i-1/k)^2\le\tfrac45\sum p_i\ln(kp_i)$.
For $k=2$ the divergence on the right before its factor is
at least $2(p_1-1/2)^2$ by the second derivative, and
$\ln2<4/5$. For $k=3$ it suffices to prove
$$
 \sum p_i\ln(3p_i)\ge 2\ln2\sum(p_i-1/3)^2
$$
since $3^5<2^8$. A minimum of the difference is interior,
because moving mass $t$ into a zero coordinate changes it by
$t\ln t+O(t)$. At an interior extremum the positive coordinates
take at most two distinct values, by strict concavity of
$\ln x-4x\ln2$. Write them as $t,(1-t)/2,(1-t)/2$.
The difference becomes
$$
 t\ln(3t)+(1-t)\ln(3(1-t)/2)-3\ln2(t-1/3)^2 .
$$
Its derivative vanishes at $1/3,1/2,2/3$ and nowhere else,
since the second derivative $1/(t(1-t))-6\ln2$ has just two
zeros. Both minima, at $1/3$ and $2/3$, are zero. This proves
(3), which also holds trivially for a fixed symbol.

Take $Y$ uniform on the $P$ values, and $Y'$ an independent
uniform choice within the same future word conditional on
that word. Writing $h(w)$ for its entropy, the pair entropy is
$2\log_2 P-h(w)$ by the chain rule. The entropy of the pair
plus $\mathbb E\log_2\omega$ is at most the logarithm of (2).
This follows from concavity of the logarithm applied to
$\omega$ divided by the pair probability.

Let $A_r=\sum_{i\in r}(1-1/k_i)\log_2 k_i$.
By (3) applied conditionally on $w$ at each block of $r$,
$$
 \mathbb E\log_2\omega\ge A_r-\tfrac45
       (\log_2 R-\log_2 P+h(w)).
$$
Indeed the sum of the conditional symbol entropies is at least
$h(r\mid w)=\log_2 P-h(w)$ by separation. Combining and
using $h(w)\le\log_2 W$ gives the pair bound
$$
 \boxed{P^{14}\le W^9 V^{10} R^9 2^{-5A_r}(D_*T_*)^5.}        \tag{4}
$$
One may replace each exceptional block by the ordinary number
of choices for its length in the right side, since its
contribution then increases. This replacement is made after
the count, with $L_u,O_u$ unchanged.

## 5. Uniform parameters and rare high visits

Use $b,a,b$ blocks for $r,v,w$, put $n=a+b$, $l=n+b$
and suppose $m\le C$. Take $H=\lceil4C/2^{L(n)}\rceil$.
The group diameter is then at most
$X=\lfloor0.31\cdot2^{L(n)}\rfloor$ in integer differences.
We have $D_*=T_*=1$. Indeed
$3^{O_v}/2^{L_v}>2/3$ and the same holds for $rv$,
by $O_u\ge\lfloor j/\beta\rfloor$ for $j$ consecutive blocks.
Both $L_w+L_v$ and $L_v+L_r$ are at least $L(n)$.

The certificate checks (1) for all four combinations
$A=2^{L(n)+i}$, $B=3^{o(n)+j}$, $i,j\in\{0,1\}$, with
$D_0=X\operatorname{div}2^{L(b)}$ rounded down and
$O_v2^{L_v}$ replaced by $2a\cdot 2^{L(a)+1}$.
The search for a rational witness uses batched Euclidean
steps. Only the verified determinant argument in (1) is needed.

Write $B_j=o(j)+1-j$ for the maximum number of length-three
blocks among $j$ consecutive blocks, and set
$W_j=2^{j-B_j}3^{B_j}$. After replacing exceptional contributions,
$WV\le W_n$ and $W\ge 2W_b/3$. In (4) raised to the sixth
power, a length-two block in $r$ contributes $2^{39}$ and
a length-three one contributes $3^{34}$. Therefore every
group has size at most an integer $U$ computed by rounding
up the 84th root of
$$
 \frac{W_n^{60}\,2^{39(b-B_b)}3^{34B_b}}{(2W_b/3)^6}.
                                                               \tag{5}
$$

For a row with positive $K$, assume $H_4\le s/K$. For $K=0$
assume $H_4=0$, interpreting terms with $1/K$ as zero.
At least $zs$ reference boundaries qualify, where
$z=0.5849-4/K$ since each of four cuts can reject at most
$H_4$ positions. Among these boundaries the mean number of
exceptional blocks in the string is at most $2l/(Kz)$ by
counting incidences around the period.

For positive $K$ and any positive integer $d$, assign each
exceptional pattern weight $2^{-dt}$ for $t$ exceptional
blocks. Their total weight is at most $(1+5\cdot2^{-d})^l$.
The number of values per pattern is at most $(H+l)U$ by
§2 and (5). Jensen's inequality for $2^{-dt}$ thus gives
$$
 s\le \frac{(H+l)U}{z}
 2^{\,l(7.5\cdot2^{-d}+2d/(Kz))}.                              \tag{6}
$$
Here $\ln2>2/3$ suffices. For $K=0$ omit the exponential
factor. The checker rounds the exponent up to an integer.

## 6. Closing the finite inequalities

As in [the period estimates](Cycle-product-band.md), §§3–4,
$2m<8230s^2$ for $s\le2^{16384}$, giving $C=2^{32781}$ to
start. Alternatively, start directly with $m\le 2^{32781}$.
The first use of (6) needs no period bound. Under failure of
the applicable conclusion it gives $s<2^{16384}$ in each of
the three cases, before any update using $s$ to bound $m$.
Given $C$, the checker selects a few $n$ near
$(\log_2 C-\log_2\log_2 C+3)/2.7095$ and searches for a
suitable $b$. It verifies all parameter conditions. Each
successful choice gives an upper bound $S$ on $s$ by (6).
The least bound is used. If $S$ is below the claimed period
threshold we are done. Otherwise replace $C$ by $4115 S^2$,
or use the sharper small-period bound below. Each step
strictly lowers $C$ and is checked. The parameter search
is only a way to choose valid inequalities.

For $S$ of at most 700 bits take adjacent fractions
$p/q<\beta<u/v$ with $q+v>S$. Their determinant is one,
so $(N-s)/s\ge u/v$ when $s\le S$. The twelve-phase estimate
of the same reference gives $m<3/[8(u/v-\beta)]$.
Use a rational upper bound on $\beta$ in this expression,
then round down. The estimates use only the global minimum.

| $K$ | Period threshold | Iterations | Last $(n,b,H)$ |
|---:|---:|---:|---|
| 0 | $2^{128}$ | 90 | $(94,49,29)$ |
| 6,000 | $2^{150}$ | 103 | $(109,57,176)$ |
| 1,000 | $2^{400}$ | 241 | $(293,149,372)$ |

Run the checker from the repository root with assertions enabled.

```bash
python3 experiments/cycle_four_band.py
```

The script imports the integer logarithm and continued-fraction
routines of the band checker. It verifies separation of
thresholds, the ordered differences, all rational witnesses,
and the shrinking bounds. The period range is covered by
inequalities, without enumerating individual cycles.

## 7. A restriction without an explicit period cutoff

There is also an asymptotic version. Along any sequence of
distinct positive integer cycles satisfying one of the following
conditions, the indicated upper bound on the limit superior of
$\log s/\log m$ holds.

| Condition | Upper bound | Necessary for all sufficiently large $s$ |
|---|---:|---|
| $H_4=0$ | $0.463267$ | $0<N/s-\log_2 3<s^{-2.15}$ |
| $H_4\le s/6000$ | $0.468071$ | $0<N/s-\log_2 3<s^{-2.13}$ |
| $H_4\le s/1000$ | $0.486382$ | $0<N/s-\log_2 3<s^{-2.05}$ |

In each case $N/s$ in lowest terms must eventually be a
continued-fraction convergent by Legendre's criterion, since
the error is below $1/(2s^2)$. The argument gives no explicit
starting point. It does not bridge the range between the
effective bounds in §6 and this asymptotic conclusion.

### Length patterns

Distinct cycles have distinct integer minima, so $m$ tends to
infinity. Write $J=\log_2 m$, $\lambda=\alpha/\beta$. Fix
$0<\eta<1/4$ and take
$$
 n=\lceil(J+4)/\lambda\rceil,\qquad
 b=\lceil(1/2+\eta)n\rceil,\qquad a=n-b.
$$
Take $X=m$ and group by the whole length pattern, then by
exceptional blocks as in §5. The count of length patterns is
$2^{o(J)}$. To see this, fix a positive integer $p$ and break
the $l=n+b$ blocks into pieces of at most $p$ blocks each.
Apply the ceiling formula in §2 relative to the start of each
piece. For fixed $p$, the $p+1$ thresholds of $j/\beta$ modulo
one for $0\le j\le p$ have positive minimum separation, since
$\beta$ is irrational. The $O(p/m)$ errors eventually allow
the same single adjustment of phase as in §2, so each piece
has at most $p+1$ possible patterns. The bound
$(p+1)^{\lceil l/p\rceil}$ gives the result by letting $p$
tend to infinity after taking the limit superior in $J$.

The telescoping identity itself gives nominal odd count
$j/\beta+O(1)$ and length $\lambda j+O(1)$ over any $j$
consecutive blocks of our string. At the four usable cuts
these are actual counts as well. Thus $D_*T_*=O(1)$ in (2).

### Separation for large minima

Suppose distinct reference values have both $r$ and $w$ in
common, within the same group. Use the notation in §3 for
$AD-BK=C_{v'}-C_v$. Then
$$
 A\asymp B\asymp 2^J,\quad
 0<|D|\ll 2^{(1/2-\eta)J},\quad
 |AD-BK|\ll J2^{(1/2-\eta)J}.
$$
In particular $K\ne0$ for large $J$, and $AD-BK\ne0$ since
otherwise $B\mid D$. Put $U=AD$, $V=-BK$,
$Z=\max(|U|,|V|)\ll 2^{2J}$. For nonzero integers $z$ put
$R(z)=|z|/(2^{v_2(z)}3^{v_3(z)})$.

Apply [Evertse, On sums of S-units and linear recurrences,
Theorem 2, (13)–(14), p. 228](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf)
over the rationals to the two integers $U,V$, with places
$\{\infty,2,3\}$ and distinguished set $\{\infty\}$.
The nonzero subsum condition was just checked. As in the
[earlier separation argument](Paired-windows.md), this yields
for every fixed $\epsilon>0$
$$
 Z^{-\epsilon}\ll_\epsilon
 R(U)R(V)\frac{|U+V|}{Z}
 \le |D|\frac{|AD-BK|}{B}
 \ll J2^{-2\eta J}.
$$
Here $R(U)\le|D|$, $R(V)\le|K|$ and $Z\ge B|K|$.
Taking $\epsilon=\eta/2$ contradicts this inequality for
all sufficiently large $J$. This proves separation.

### The exponents

In $n$ blocks the numbers of length-two and length-three
blocks are respectively $A_0J+O(1)$ and $B_0J+O(1)$, with
$$
 A_0=(2\alpha-3)/\alpha,\qquad B_0=(2-\alpha)/\alpha,
 \qquad h_0=A_0+\alpha B_0 .
$$
Apply (4) raised to the sixth power, with $O(1)$ in place of
the unit factor from $D_*T_*$. The exponent from $W^{54}V^{60}$
per $J$ tends to $57h_0$ as $\eta$ tends to zero, and that
from the past tends to $(39A_0+34\alpha B_0)/2$.
The factor from length patterns has zero limiting rate.
For $H_4=0$ we therefore obtain
$$
 \limsup\frac{\log s}{\log m}\le
 c=\frac{57h_0+(39A_0+34\alpha B_0)/2}{84}.
$$
For $H_4\le s/K$ add the cost from (6) with $l/J$ tending
to $3\beta/(2\alpha)$ as $\eta$ tends to zero, namely
$$
 \frac{3\beta}{2\alpha}
 \left(7.5\cdot 2^{-d}+\frac{2d}{0.5849K-4}\right).
$$
Take $(K,d)=(6000,12),(1000,10)$. The rational bounds on
$\beta$ in the checker suffice for the table. Finally
$0<N/s-\alpha<1/(2m)$ by the product identity, and the
entries in the last column use exponents strictly below
the reciprocals of the corresponding upper bounds.
