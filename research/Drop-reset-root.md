# Survival through consecutive resets at prescribed whole-line counts

16 December 2026 · [Exact witness](../experiments/drop_reset_witness.py)
· [Open transfer](Drop-reset-transfer.md) · [Sparsity](Drop-reset-height.md)

**The two valuations can stay compatible for arbitrarily many
consecutive resets after uniqueness, even on a single line with
the total counts fixed first.** This includes every sufficiently
large upper continued-fraction convergent of $g=\log_2(9/8)$.
We count actual integer candidates using the same $m$ at every
cut. No claim is made that any such candidate closes.

The distinction from [the construction with a side child](Drop-convergent-branch.md)
matters. Here the real interval has narrowed to at most one
representative per paired exterior. That integer is **above**
the least positive CRT representative. [The canonical construction](Drop-reset-canonical.md)
chooses the counts later. The simultaneous question stays open.

## 1. Statement

Use $N=3q+n$, $z=2^{-(n-qg)}$, $X=(1-z)^{-1}$.
Take any sequence of admissible whole-line counts with $X\to\infty$,
$0<n-qg<g$. Measure $D$ in **layers**, with two layers per pair. Put
$$
 Q_D=\lfloor(D-(n-qg))/g\rfloor,\quad E=2Q_D,\quad
 W=3Q_D+D,\quad P=3^E/2^W .
$$
Use the [standard paired family](Drop-phase-lock.md), independent
choices $12$ or $21$ from the root. At each cut require the true
forward and inverse equations and
$$
 u\equiv7\bmod8,\quad y\equiv1\bmod9,\quad
                    2<d=y-\lambda u<3.
$$
Start at $u=y=m$ and use the true unread slopes, in particular
$\lambda=z/P$ at depth $D$. Equivalently use the two valuation
predictions, the floor, and boundary checks as in
[the scalar test](Drop-reset-transfer.md). These are necessary
tests of an integer standard paired line down to a nonterminal cut.

Let $D_*$ be the first positive even depth with $2^{W_*}\ge X$.
For a sufficiently small absolute $c>0$ put
$$
 k=\left\lfloor\exp(c\log D_*/\log\log D_*)\right\rfloor .
$$
At **every** even low cut $D_*\le D\le D_*+k$ the number of
different positive integers passing through $D$ is
$$
              \boxed{(1+o(1))\,2^{D/2}\frac{X}{72\,2^W}.}    \tag{1}
$$
The error is uniform. Low means $0<\log_{9/8}(z/P)<2(6-1/g)$.
There are $\gg k$ complete reset intervals. Each passage to the
next low cut retains a fraction $(1+o(1))2^{-145}$ or
$(1+o(1))2^{-182}$ of the preceding candidates according as it
takes four or five pairs. These fractions use the unrestricted masks, by dividing (1) at nested
cuts and using $\Delta W=38\ell-3$ from the open transfer.
Even at the last low cut the number of survivors is
$X^{g/(4\log_2 3)+o(1)}$.

The following refinements hold simultaneously.

* One can fix **every placement pair except** pairs of counts
  $(4,4)$ at distances between $D^{1/3}$ and $D^{2/3}$ pairs
  from the final cut. Replace $2^{D/2}$ by $2^f$ where $f$ is
  the number of remaining free pairs. This permits any prescribed
  placement sequence throughout the post-uniqueness resets.
* At depth $D$ one can require a subinterval $I\subset(2,3)$ for
  $d$ and specific $u\bmod 2^A$, $y\bmod 3^B$ extending the
  boundary conditions, $A\ge3,B\ge2$. Replace $1/72$ by
  $|I|/(2^A3^B)$. This is uniform for
  $A+B+\log_2(1/|I|)=O(k)$ with any fixed implied constant.
  Use a common interval and residues for the free switches, or
  choose them after fixing all the other pairs.

In particular, for fixed $a\ge3,b'\ge2$ the conditional proportion
with $v_2(9u+25)=a$ and $v_3(4y+5)=b'$ at the last cut tends to
$2^{2-a}\cdot 2\cdot3^{1-b'}$. This comes from counting residue
classes in the refinement. It concerns one boundary and does not
assume independence at successive cuts.

All depths in the argument exist. The [two-sided log estimate](Drop-free-excursions.md)
gives $X\ll q^{40}$, so $D_*\asymp\log X=o(n)$.
The counts through $D_*+O(k)$ are the ordinary floors
$\lfloor j/g\rfloor$ for $j>0$, since the distance to a change
of floor is $\gg j^{-40}$, while $n-qg\asymp1/X$.
Thus $W=(3/g+1)D+O(1)$, $D_*=g\log_2 X/(2\log_2 3)+O(1)$.
There is at most one three in four consecutive counts.

## 2. Subtract the moving real target before taking phases

Write the entire left and inverse right flanks as
$$
       u=L(m)=a m+c_0,\qquad y=R^{-1}(m)=a m/P+f_0 .
$$
For fixed pair counts the slopes and lengths of the flanks are
independent of switches. If $M=2^{|L|}3^{o(R)}$ then $aM=3^E$,
where $o$ counts ones. The specified terminal residues give one
integer class $r\bmod JM$, $J=2^A3^B$. Indeed after enforcing
integrality the endpoint increments per $M$ are $3^E,2^W$.
The real solution for target $d$ is
$$
        m_*(d)=\frac{X}{a}(P d-P f_0+z c_0).
$$
For $d\in(2,3)$ it is positive and $\asymp X$, uniformly:
$c_0/a$ includes the opening and is bounded by a geometric sum,
and $-P f_0/a$ is the bounded positive right intercept.
Every such integer with the specified final congruences passes
at all preceding cuts by [band propagation](Drop-reset-transfer.md#3-why-an-entire-reset-can-be-counted-exactly).
One may also recover all the exposed bits by lifting from the
two ends. Different schedules give different integers by forward
valuation extraction.

The target interval in $m/(JM)$ has length
$$
                   L_I=\frac{|I|X}{J\,2^W}\le1/72 .           \tag{2}
$$
This proves uniqueness at these depths. But $m/(JM)\asymp
a X/(J3^E)\to\infty$ here because $a=(59049/8192)^{D/2}$
and $2^W/X=2^{O(k)}$. Thus a lattice translate has to be
selected, not just its least representative.

For each free switch index $i$ from inside out, let $t_i$ be
the number of pairs strictly inside it and $(U_i,V_i)$ the
changes in $u,y$ at fixed $m$ on replacing $12$ by $21$.
Direct composition gives
$$
 U_i=(45/64)\mu^{t_i},\quad \mu=3^{10}/2^{13},\qquad
 V_i=(5598720/3^{14})\prod_{\rm inner}\nu,\quad
 \nu=2^{3S+1}/9^{S-1},
$$
where $S$ is the sum of the two counts in the corresponding
inner pair. Only pairs of fours are switched. Changes add
independently by affinity. Split the normalized CRT change into
its dyadic and triadic components $x_i,y_i$ modulo one. Precisely,
take the unique such components satisfying
$$
 3^{E+B}x_i+U_i/2^A\in\mathbb Z,\qquad
 2^{W+A}y_i+V_i/3^B\in\mathbb Z.                              \tag{3}
$$
Indeed $JM(x_i+y_i)$ is integral since the component denominators
divide $2^{|L|+A}$ and $3^{o(R)+B}$. Substitution gives the
required zero changes modulo $2^A,3^B$ at the boundary. Each
cross term is integral after division by its prescribed modulus.

Take the phase of $r/(JM)-m_*(d_{\rm mid})/(JM)$ modulo one
using the midpoint of $I$. Its switch increments are
$$
       \theta_i=\alpha_i+\beta_i,\qquad
 \alpha_i=x_i-\frac{zX U_i}{J3^E},\qquad
 \beta_i=y_i+\frac{P X V_i}{J3^E}.                            \tag{4}
$$
Hitting the arc centered at zero of length $L_I$ solves the
coupled problem. The real target changes with every switch.
Ignoring that change would count only CRT residues.

## 3. Short windows detect all relevant frequencies

For adjacent switch indices separated by one or two pairs, put
$$
 (a_1,b_1,c_1,d_1)\in
 \{(3^{10},2^{13},2^{25},3^{14}),
   (3^{20},2^{26},2^{47},3^{26})\}
$$
respectively. The intervening nonswitchable pair, when present,
has sum seven. By (3), and since the real corrections in (4)
obey exactly the same relations,
$$
         b_1\alpha_{i+1}=a_1\alpha_i,\qquad
         d_1\beta_{i+1}=c_1\beta_i\pmod1 .
$$
Here restrict to the full set of available free switches in the
indicated distance band. In the unrestricted count simply freeze
every pair outside this set first, then sum over the frozen choices.

Take the product $T$ of the two absolute nonzero determinants
$|a_1d_1-b_1c_1|$. Put
$\eta_0=1/(2\max(a_1+b_1))$ and
$\epsilon=\eta_0/(2T\max(b_1 d_1+b_1 c_1))$.
Two consecutive $\|h\theta_i\|,\|h\theta_{i+1}\|<\epsilon$
give $\|Th\alpha_i\|<\eta_0$ by subtracting
$b_1 c_1 h\theta_i$ from $b_1d_1 h\theta_{i+1}$ and multiplying
by the complementary determinant. Thus on a run the centered
representatives of $Th\alpha_i$ through the penultimate index
expand over the reals by $a_1/b_1>2$ because any integer carry
has magnitude less than one.

Take $s_0=\lceil C_0 k\rceil$, $H=2^{s_0}$, $w=8s_0$ with
a fixed sufficiently large $C_0$ for (2). Starting at a switch
$i$ in the band, take a block of $\lceil F t_i\log D\rceil$
consecutive switches that fits there, with $F$ a large absolute
constant. **Some $w$-window in this block detects all $1\le h\le H$**,
meaning each such frequency has at least one phase of norm
$\ge\epsilon$ after multiplication by $h$.

Suppose otherwise. At each window start $j$, expansion on its
window gives a rational $r_j$ of denominator at most $H$ with
$$
               |e_j|=|T\alpha_j-r_j|\le 2^{-(w-2)} .
$$
Take $0\le x_j<1$ and real lifts as in (4), choosing the integer
part of $r_j$ accordingly. The rational approximants obey the
same consecutive congruence as $T\alpha_j$: a nonzero distance
from an integer would be at least $H^{-2}$, larger than
$(a_1+b_1)2^{-(w-2)}$. Thus the errors obey an exact real
recurrence $e_{j+1}=\mu^{t_{j+1}-t_j}e_j$.

**Remove the real correction.** The quantities
$$
 B_j=T x_j-r_j=e_j+TzXU_j/(J3^E),\qquad
 F_j=J3^E B_j+T U_j
$$
each have the same exact real recurrence as the errors. By (3),
$F_j$ is an integer minus $J3^E r_j$. Thus $v_2(F_j)\ge-s_0$.
Transport this fact from the last window start $l$ back to $i$:
$$
                 v_2(F_i)\ge13(t_l-t_i)-s_0 .                \tag{5}
$$
This is the step that allows the slope to be prescribed in advance.

For completeness the opposing estimate uses
[Yu's valuation bound, Theorem 4 on p. 3](https://pub.math.leidenuniv.nl/~evertsejh/linearforms.pdf),
as in [the side-child argument](Drop-convergent-branch.md).
For nonzero integers $U,V$ and $3^E U+V\ne0$ it gives
$$
 v_2(3^E U+V)\ll \log(2+|U|+|V|)\log(2E).
$$
Remove equal powers of two and apply the theorem to the two
rational bases $3,-U/V$ with exponents $E,1$, dropping a base
equal to 1. Unequal valuations or $U=0$ are immediate.

Multiply $F_i$ by the denominator of $r_i$ and
$2^{A+13(t_i+1)}$. By (3) this clears denominators, giving
$3^E U+V$ with integral $U,V$ of bit size $O(t_i+s_0+A+B)$.
Indeed $X/3^E=O(1)$ and $U_i=(45/64)\mu^{t_i}$.
The term $V$ from $T U_i$ has $v_3(V)\le10t_i+s_0+O(1)<E$
since $t_i\le D^{2/3}$. Thus cancellation to zero is impossible.
It follows that $v_2(F_i)\ll t_i\log D$, contradicting (5)
for sufficiently large $F$. This proves the common-window claim.

## 4. Relative accuracy on a shrinking interval

Since successive $t_i$ differ by at most two, the band from
$D^{1/3}$ through $D^{2/3}$ contains $\gg\log D/\log\log D$
disjoint blocks as above. Use one detecting window per block,
say $R_0$ windows. Give the free masks equal mass. The absolute
Fourier coefficient at $h$ is the product of
$|\cos(\pi h\theta_i)|$. As in [the power-lift estimate](Drop-power-lifts.md),
code the circle by a central bin $\|x\|<\epsilon/4$ and $B_0$
other bins of diameter below $\epsilon$. Within each window
the codes for $0,\ldots,H$ are distinct by subtraction.
Every noncentral letter costs a factor at most
$\rho_0=\cos(\pi\epsilon/4)<1$. Summing the $R_0$th powers
of the window products over nonzero frequencies and using Hölder
over windows gives
$$
       \sum_{h=1}^{H}|\widehat\mu_{\rm masks}(h)|
          \le (1+B_0\rho_0^{R_0})^w-1=o(1).
$$
This holds by choosing $c$ in §1 small enough, independently
of the fixed constant $C_0$. The Fejér kernel of order $H$
therefore smooths the distribution to density $1+o(1)$ uniformly.
Its mass outside distance $H^{-1/2}$ is $O(H^{-1/2})$ by the
bound $1/(4H\|x\|^2)$. Integrating over the target arc enlarged
and shrunk by this radius gives mass $(1+o(1))L_I$ for the
original distribution since $H^{-1/2}=o(L_I)$ for large enough
$C_0$. In detail, points in the target send at least
$1-O(H^{-1/2})$ mass to the enlargement, and points outside
send at most $O(H^{-1/2})$ mass to the shrunken arc. This also
handles open endpoints. Multiplying by the number of masks gives
(1) and its refinements.

## 5. The first incompatible layer can be prescribed

Fix binary placements throughout the last resets and for $O(k)$
further pairs. At the last low cut use a terminal residue for $u$
that enforces that further forward word and the next three bits
111. This costs $O(k)$ bits by parity lifting. At the same cut
with next count $b$ and first binary placement $p$, prescribe
the *other* $p_*=3-p$ on the inverse side. Require $y$ to be
the image under $A^{b-p_*}Z$ of an input $1\bmod9$, i.e. one
class modulo $3^{2(b-p_*)+4}$. This gives $y\equiv1\bmod9$
and $v_3(4y+5)=2(b-p_*)+3$. Both predictions individually give
allowed digits. But the sum in (2) of the [transfer proof](Drop-reset-transfer.md)
misses by $6(p-p_*)$.

Even the real hull can be made to select the binary continuation
for all these extra pairs. Indeed at a pair the two intercept
translations differ by $0.049$ to $0.069$, with common positive
tail multiplier. The influence of all later pairs on the difference
is bounded by $0.069(9/8)/(\mu-1)$, strictly smaller, as in
[the lookahead proof](Drop-phase-lookahead.md#2-separating-two-schedules-at-the-same-slope).
Use finite paired completions with a common fixed end (one extra
unpaired placement if necessary). After the prescribed pairs
take the middle third of the interval between the two extreme
remaining paired offsets. This interval has width bounded below
by an absolute constant, by changing just the next pair.
Map it back through the prescribed $O(k)$ pairs. The image
$I$ has length $2^{-O(k)}$, lies inside $(2,3)$, and the
separated child hulls force the indicated placements. Apply §1
with this interval and the specified terminal residues. The
intercept calculation concerns the convex hull, not membership
in the discrete set of offsets.

This gives arbitrarily many post-uniqueness resets at fixed
counts followed by a purely ternary disagreement even with a
longer binary and real forecast. In particular no rule requiring
failure in every bounded number of such intervals can hold for
these necessary tests. The available run is still only a small
part of a complete word. Once $2^W/X$ is exponentially large
in $D$, the Fourier precision here is insufficient.

## 6. A finite four-pair obstruction with the count ratio fixed

Run `python3 experiments/drop_reset_witness.py`.
The checker generates a particular $n,q$ by Euclidean reduction
and certifies it is an upper convergent by
$0<n-qg<1/(2q)$ and coprimality. Fixed-point logarithms use
binary splitting of the odd reciprocal series for
$\ln((d+1)/(d-1))$. After $L$ terms the tail is below
$3d^{-2L}$. The proposed counts have bit lengths 181,434
and 181,436. No expansion of the full word is needed.

At $D_0=9726$ and $D=9734$ the exposed token counts are 57,237
and 57,284. These are consecutive low cuts. For the specified
mask the CRT class padded with $7\bmod8$ and $1\bmod9$ contains
a single candidate in the floor band already at $D_0$.
The 181,439-bit integer survives all eight intervening tests.
The checker directly verifies the floor and both valuations on
these layers. At cuts 9726, 9728, 9730, 9732 and 9734 the signs of
$d-5/2$ are respectively $-,+,+,+,-$. Integrality through all earlier layers follows by
the two flank equations, with the floor by band propagation.
At $D$ the padded modulus has 167,724 bits. The surviving integer
is not its least positive representative.

The next simple count is $b=3$. The checker certifies
$$
 \begin{gathered}
 2.27660<y-\lambda u<2.27661,\qquad
 u\equiv239\pmod{256},\qquad y\equiv667\pmod{729},\\
 v_2(9u+25)=7,\qquad v_3(4y+5)=5 .
 \end{gathered}
$$
Thus $p=1$ from the left, while $r=1$ forces $p=2$ from the
right. The weighted sum is 29 instead of 35. Both separate
choices are valid individually, including the new boundary
congruences. The paired real hull selects $12$, agreeing with
the left. The hull check uses ten further layers with the shifted
tail enclosed by $[0,5]$, comparing the two extremes of the
$12$ child and the upper extreme of the $21$ child. It does
not establish exact offset membership.

For discovery, the convergent was selected before solving the
mask problem. The innermost 4,864 pair switches were grouped in
256 sets of 19, with baseline $12$, targeting $d=2.272$ and the
two stronger terminal congruences above. Using (4) for the
actual pair changes, each component was rounded on a 190-bit
circle and each group sum rounded to 171 bits. Pairwise list
merges canceled 19 low bits in each of six rounds, then 14 and
43. The last masks were evaluated without these discovery
roundings. Only the mask and the exact reconstruction are needed
to reproduce the certificate.
