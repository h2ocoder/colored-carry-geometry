# Canonical zero lifts at prescribed convergent counts

16 December 2026 · [Exact checker](../experiments/drop_convergent_branch.py)
· [Offset intervals](Drop-offset-support.md) · [Earlier switches](Drop-power-lifts.md)

## Theorem

Put $g=\log_2(9/8)$. **For every sufficiently large upper continued
fraction convergent** $n/q$ of $g$, fix
$$
 s=2q,\quad N=3q+n,\quad \delta=n-qg,\quad z=2^{-\delta},\quad X=(1-z)^{-1}.
$$
There is an exterior with just one branching node (the root),
using halving counts $1,2,4$, and a positive integer $m\asymp X$
with the following properties.

* After reading the root and one whole side child, leave a single
  line unread. For $k$ further consecutive layers along that line
  the least positive two-ended CRT representative stays equal to $m$.
  This holds with or without the extra opening $O$ and closing $H$.
  At all $k+1$ cuts it is the unique CRT point passing the relaxed
  real interval. It also passes the **finite convex hull** of
  offsets with the remaining standard placements.
* One can take $k=\lfloor\exp(c\log a/\log\log a)\rfloor$ with
  an absolute sufficiently small $c>0$ and $a\asymp\log q$ the size
  of the side child. At the following layer the CRT and the hull
  can each allow exactly one placement, **different** from each
  other. Thus the first joint failure can be delayed arbitrarily.
* Exponentially many distinct positive rational returns with these
  counts have the specified exterior, minimum $m'$ congruent to $m$
  modulo the final padded modulus and
  $0<|m'-m|<2^{-\Omega(n)}$. They obey both shared-landing tests at
  two and three and have reduced denominator of $N-O(\sqrt{N\log N})$
  bits. In particular $q\ll m\ll q^{40}$.

Here a layer is a pair of flanks around the remaining complex child.
Only the root has two complex children. The exponent in the length
bound is very weak. We do not impose the [five-prime and pairwise
spacing conditions](Drop-prime-completions.md) simultaneously here.
These examples refute an absolute local lift bound even at prescribed
counts. They give no integer cycle.

## 1. A side child supplies many bits at bounded real gain

Use $O=11,A=110,H=1000,Z=11000$, with the usual shortened maps.
For $0\le i<n$ let $q_i=\lceil i/g\rceil$, $b_i=q_i-q_{i-1}-2$
for $i>0$. Use independent copies of
$$
 V_1=OA^4 Z,\qquad V_i=OA^p V_{i-1} A^{b_i-p}Z,\qquad 0\le p\le b_i.
$$
Each $b_i$ is 3 or 4. The slope of $V_i$ is
$\lambda_i=2^{q_i g-i}$, strictly between 1 and $9z/8$ by
[best approximation](Drop-spine-spacing.md#2-an-infinite-family-with-a-single-line-of-nested-blocks).
Indeed $i-(q_i-1)g>\delta$. The same reference gives $\delta<1/q$,
and the [two-sided estimate](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
with $j=2q,l=N$ gives $\delta\gg q^{-40}$.

Choose $a$ least positive with $2^{2+3q_a+a}\ge100 X$.
Thus $a\asymp\log X\asymp\log q$ and this power is $O(X)$
since consecutive exponents differ by at most 19. Set
$$
 d=n-1-a,\quad b=q-2-q_a-q_d,\qquad W=O\,V_a\,V_d\,A^b Z .
$$
Here $b\in\{2,3\}$ since it equals $(1-\delta)/g-2$ minus two
ceiling errors in $(0,1)$. This gives exactly the desired counts.
For the first $k$ levels of $V_d$ use $p=1$. Write $L_j,R_j$ for
the words to the left and right of $V_{d-j}$, $0\le j\le k$.
With $|L|$ the bit length and $o(R)$ the ones count, put
$M_j=2^{|L_j|}3^{o(R_j)}$. Then
$$
 M_0=2^{2+3q_a+a}3^{2(b+1)}\asymp X,\qquad M_k/M_0\le 209952^k .
$$
The padded cut uses $L_j O,H R_j$ and modulus $12M_j$.

Every completion has a positive rational fixed point. The
[rotation and landing proof](Drop-spine-spacing.md#3-the-geometry-and-the-first-drops)
applies also to this root. The raw denominator $2^N-3^s$ is a unit
at two and three. The sum of log corrections is $\delta$, so the
gain on every proper complex block is strictly between 1 and $9/8$.
For input $u$ and output $y$, all boundaries from $(9u+5)/4$ to
$(32y-5)/9$ increase strictly between $2y$ and $4y$. Both root
children increase, the only change needed in that induction.
These boundaries first drop to $2y$, are odd, and only the first
matches $2y$ modulo three, by the incoming tokens. All other
landings apart from recursive groups are single. The root start
is the unique minimum, so the period is least.

## 2. Separate the next real and modular decisions

For a map $\lambda(x+B)$ use $C=B-5+5/\lambda$. Recall the
[recursion and hull](Drop-offset-support.md)
$$
 C=\alpha_i+t_p C_{\rm child},\qquad
 \alpha_i=15/(4\lambda_i)-20/9,\qquad t_p=(4/9)(8/9)^p.
$$
Here $10/9\le\alpha_i\le2$, $10/9\le C\le18/5$,
and the lower and upper endpoints use all maximal placements
and all zeros respectively. At cut $k$ let $C_-$ be the true lower
endpoint and $b_*=b_{d-k}$. The strip
$$
               C_-+1/100<C<C_-+2/100                         \tag{1}
$$
is in the hull for $p=b_*$ alone. Every other lower endpoint is
higher by at least $(t_3-t_4)10/9>0.038$. The chosen interval has
enough width since the child hull has width at least
$(t_0-t_3)10/9$ and $t_4(t_0-t_3)10/9>0.04$.

In contrast, prescribe one more layer with $p=0$ on the modular
side only. Use the words
$$
       L=L_k O\,O1,\qquad R=Z\,A^{b_*} Z R_k ,
       \qquad M=2^{|L|}3^{o(R)} .
$$
This reads through the next child's first three bits and final $Z$.
At any positive placement the bits after the current $O$ begin
$110$ rather than $111$. So even the ordinary padded next cut
admits only zero for this integer. Both tests at cut $k$ itself
use just the common exterior. The extra modular specification
costs a bounded factor over $M_k$.

Write $L_j(x)=A_j x+c_j$, $R_j(x)=D_j x+f_j$. The target at
cut $j$ for a proposed minimum $v$ is
$$
 C_j^*(v)=(R_j^{-1}(v)+5)A_j D_j/z-L_j(v)-5,\qquad
 (C_j^*)'=A_j/(zX).
$$
We have $1<A_j\le3^{j+1}$ by the bounded gain of the whole
side child and the choice $p=1$. Throughout the deepest hull
the corresponding $v$ is between $X/3$ and $10X$. To see this,
the full normalized offset $B_W$ is affine in the remaining
offset and $v=zXB_W$. For any completion, in shifted coordinates
the root has
$$
 C_W=15/(4z)-20/9+(4/9)(C_a+C_d/\lambda_a).
$$
This follows by composing the two children in order. Thus
$5/9\le B_W<10$ for large $q$, using the opening for the lower
bound. Convex interpolation preserves both bounds.

Freeze the first $10(k+1)$ side levels. Moving deeper placements
changes $C_a$ by at most $(18/5)(4/9)^{10(k+1)}$. Hence at fixed
$v$, $C_k^*$ moves by at most $3^{k+1}(4/9)(18/5)(4/9)^{10(k+1)}$
by the preceding affine formulas. For large $k$ this is below
$1/1000$. Use the central half of (1) for the baseline side word.
There is therefore a **common interval** of $v/M$ inside $(0,M_0/M)$
of length $\ge\exp(-C_0(k+1))$ for some absolute $C_0$, on which
(1) holds for every remaining switch choice. We must hit it with
the least normalized residue for those very words.

## 3. Two dyadic shifts from each side switch

Group nonterminal side levels in pairs from outside inward. Start
each with placements $(1,2)$, using 1 at any leftover level.
In the range after the freeze and through depth $\lfloor a/2\rfloor$
allow swaps to $(2,1)$ on every pair of fours. Consecutive switches
are separated by one or two pairs since four consecutive counts here
include at most one three. There are $\asymp a$ switches.

Both changing flanks now belong to **the same left word**.
Number switches from outside inward. Let $E=o(L)+o(R)$.
For either changing piece, let $P$ count its bits plus all following
bits of $L$, and $e$ count the ones strictly following it in $L$.
If its integer numerator offset changes by $\Delta$, the change
in the normalized CRT point in $\mathbb R/\mathbb Z$ is
$$
      \frac{[-\Delta\,3^e(3^E)^{-1}]_{2^P}}{2^P}.            \tag{2}
$$
Indeed the earlier bits supply $2^{|L|-P}$ and following ones
supply $3^e$ in the numerator change, then use
[the two-ended formula](Drop-switch-lifts.md#1-a-common-modulus-and-independent-switches).
The right word does not change. All shifts add independently
because the two flank sizes and counts stay fixed.

Write $x_i,y_i$ for (2) on the opening and closing flanks of pair
$i$, with $\Delta=5760,-5598720$ respectively by direct composition.
Set $\theta_i=x_i+y_i$. For consecutive switches,
$$
 A x_{i+1}=B x_i,\qquad C y_{i+1}=D y_i \pmod1 .
$$

| gap in pairs | $A$ | $B$ | $C$ | $D$ |
|---|---:|---:|---:|---:|
| 1 | $3^{10}$ | $2^{13}$ | $2^{25}$ | $3^{14}$ |
| 2 | $3^{20}$ | $2^{26}$ | $2^{47}$ | $3^{26}$ |

In fact the opening flank loses 13 following bits and 10 ones per
pair. For the closing flank, now using $P_i,e_i$ for that piece,
$2^{P_{i+1}-P_i}=C$ and $3^{e_{i+1}-e_i}=D$. An intervening pair
with one three adds 22 bits and 12 ones there. In particular
$P_i\asymp k+i$ and $E-e_i\asymp a$ throughout this range.

## 4. Why many frequencies cannot hide on each short window

Both real ratios $B/A,D/C$ are below $1/2$. Thus the expansion
argument starting from a small dyadic denominator in the earlier
[single-line proof](Drop-power-lifts.md) does not apply in this
direction. We replace it by a bound on how far a congruence can lift.

We use the following consequence of Yu's theorem, as stated in
[Linear forms in logarithms, Theorem 4, p. 3](https://pub.math.leidenuniv.nl/~evertsejh/linearforms.pdf).
For integers $U,V$ with $V\ne0$, $r\ge2$, $3^r U\ne V$,
$$
 v_2(3^r U-V)\ll \log(2+|U|+|V|)\log(2r).                  \tag{3}
$$
For zero $U$ or unequal valuations this is immediate. Otherwise
remove the common two-part and use the theorem over the rationals
on $3^r(U/V)-1$ with exponents $r,1$ and prime two, adding back
$v_2(V)$. The second logarithmic height is at most the first log
on the right. If $U/V=1$ drop that argument.

Let $T$ be the product of the absolute nonzero determinants $AD-BC$
from the table. Take $\eta=1/(2\max(C+D))$ and
$\epsilon=\eta/(2T\max(AC+BC))$. If both
$\|h\theta_i\|,\|h\theta_{i+1}\|<\epsilon$, then $\|Th y_i\|<\eta$.
Subtract $BC$ times the first phase from $AC$ times the second
to isolate $(AD-BC)h y_i$. On any run of small phases the centered
values of $Th y_i$ through the penultimate index thus satisfy
$C v_{i+1}=D v_i$ over the reals, since the integer error is
smaller than one. They shrink by more than a factor two per step.

Put $s_0=\lceil K_0(k+1)\rceil$, $H_0=2^{s_0}$, $w=8s_0$,
where $K_0$ is a sufficiently large fixed constant. In every
available switch interval
$$
        [i,l],\qquad i\ge 2w,\qquad l=\lceil F i\log a\rceil
$$
for sufficiently large absolute $F$, **one common window of $w$
switches separates all frequencies**. That is, each $1\le h\le H_0$
has $\|h\theta_j\|\ge\epsilon$ somewhere in this window.

Suppose otherwise. For every $j=i+w-2,\ldots,l-1$ use a frequency
small on the window ending at $j+1$. Contraction gives a rational
$r_j$ modulo one of denominator at most $H_0$ with
$\|Ty_j-r_j\|\le 2^{-(w-2)}$. Neighboring approximants satisfy
$C r_{j+1}=D r_j$ modulo one since a nonzero error would be at
least $H_0^{-2}$, greater than $(C+D)2^{-(w-2)}$. The centered
errors $u_j=Ty_j-r_j$ therefore obey the real equality
$C u_{j+1}=D u_j$.

Let $f=i+w-2$, $t=l-1$, $h_0$ the denominator of $r_f$, and
$U=h_0 2^{P_f}u_f\in\mathbb Z$. Propagation gives
$$
 h_0 2^{P_t} u_t=3^{e_t-e_f} U .
$$
In particular the left side is integral. The term
$h_0 2^{P_t}r_t$ has valuation at least $P_t-s_0$, even though
its denominator before scaling need not equal $h_0$. Substitution
of (2) at $t$ now gives
$$
      3^{E-e_f}U\equiv -h_0 T\Delta\pmod{2^{P_t-s_0}},
                \qquad \Delta=-5598720.                     \tag{4}
$$
This cannot be equality in the integers since $E-e_f\asymp a$
whereas $v_3(h_0 T\Delta)=O(s_0+1)=o(a)$. Also
$|U|\le 2^{P_f+s_0}$. Applying (3) to (4) forces
$P_t-s_0\ll(P_f+s_0+1)\log a\ll i\log a$.
But $P_t\ge25(t-1)$, impossible for sufficiently large $F$.
This proves the common-window claim, including the possibility
of exact zero errors.

## 5. Hitting the interval, then completing the real target

Start with $i=2w$ and replace $i$ by $l+1$ until no full interval
fits. There are $J\gg\log a/\log\log a$ disjoint windows as above,
since the growth factor is at most $2F\log a$ and $w=a^{o(1)}$.
For independent fair switches the absolute Fourier coefficient of
the normalized representative distribution is
$\prod_i|\cos(\pi h\theta_i)|$. On each selected window record the
bins of $h\theta_i$ using a central bin $\|x\|<\epsilon/4$ and a
fixed number $B_0$ of other bins of diameter below $\epsilon$.
The codes for $0\le h\le H_0$ are distinct by subtraction.
The all-central code is taken by zero. Each noncentral entry
costs a factor at most $\rho=\cos(\pi\epsilon/4)<1$. Thus by
summing the $J$th power of each window product over positive
frequencies and applying Hölder across windows as in
[the power-length proof](Drop-power-lifts.md#2-paying-for-all-frequencies-simultaneously),
$$
 \sum_{h=1}^{H_0}|\widehat\mu(h)|\le(1+B_0\rho^J)^w-1=o(1)
$$
by taking $c$ sufficiently small in the definition of $k$.
The constants in the lower bound for $J$ can be taken independent
of $c$ for $0<c\le1$. The Fejér kernel of order $H_0$ centered
at the midpoint of our interval has expectation $1+o(1)$ by
expansion, but is at most $1/4$ at distances at least $H_0^{-1/2}$
by the geometric sum. Choose $K_0$ so this radius fits in the
common interval. Some switch vector therefore works.

The resulting integer $m<M_0$ is canonical at every cut by nesting.
The offset at each earlier cut lies in its hull by the recursion.
The [relaxed bounds](Drop-middle-interval.md) hold throughout each
hull by linearity from the actual endpoints, and the spacing
$A_j M_j/X>3$ gives uniqueness. Formal boundary gains also lie in
$(1,9/8)$ since a positive interpolated middle offset contributes
a correction factor at most $1/z$ to the formal return, just as
for the true words. At the next cut the prescribed $p=0$ residue
and the forced $p=b_*$ real choice disagree. Any integer realization
of this standard exterior and remaining line at these counts would
have to use $m$, hence is impossible.

Finally take the real choice and follow the [overlapping intervals](Drop-offset-support.md#3-two-other-choices-of-alphabet)
for $\lfloor(d-k)/2\rfloor$ levels. This is possible because
adjacent images overlap whenever at least five child levels remain.
Every completion then has error in $C_k$ at most
$(18/5)(4/9)^{\lfloor(d-k)/2\rfloor}$, hence error in the minimum
at most $X$ times this, exponentially small in $n$. The common
parity words give congruence modulo $12M_k$ by the same affine
equations over rationals with denominator prime to six. The next
binary bits differ, so equality is excluded. Independent binary
choices deeper down give exponentially many distinct words by
token parsing. The [central variation argument](Drop-spine-spacing.md)
applies unchanged. Freeze all but the last $\lceil2\log_2 N\rceil$
nonterminal binary choices. Their central offsets are distinct
integers of polynomial size. Pairwise gcds of cancellation factors
against $2^N-3^s$ are polynomially bounded since the outside
multipliers are units there. For $J'$ such choices the sum of log
cancellations is at most $N+O((J')^2\log N)$ by the lcm bound.
Taking $J'=\lfloor\sqrt{N/\log N}\rfloor$ excludes all but fewer
than $J'$ exceptional choices above a sufficiently large multiple
of $\sqrt{N\log N}$. The raw denominator has $N-O(\log N)$ bits.
This proves the denominator claim.

## 6. Two finite certificates

Run `python3 experiments/drop_convergent_branch.py`.
The checker uses 10,300 fractional bits to bound the two logarithms
by the series $2\sum_{j\ {\rm odd}>0}1/(j d^j)$ for $d=3,17$.
Each included term loses less than one unit by rounding down and
the omitted tail is below one unit by geometric summation. It
extracts only common continued fraction quotients of the enclosing
endpoints. For $t<(n-qg)\ln 2<T$ it uses $1-T<z<1-t+T^2/2$.
Thus there is no need to form the exponentially long unread word.
Six known levels and the remainder bound $18/5$ suffice to enclose
each extremal offset. The displayed thousandths are for inspection
only. All decisions use integer or rational arithmetic.

Both examples use the same certified upper convergent, with
4,745-bit $n$, 4,747-bit $q$, side size 254 and 97 possible switches.
They use convenient finite parameters independent of the asymptotic
thresholds. Both minima have 4,751 bits. Cuts start just after the root.

* The first mask keeps the same integer at cuts 0, 1 and 2 with
  both paddings and in the finite hulls. The next bit after $O$
  is zero and the backward value immediately before $H$ is zero
  modulo three. Either excludes the required continuation.
* The second mask passes both tests at cuts 0 and 1. At cut 2
  only $p=1$ passes padded CRT, even when extended to $O1,Z$.
  The target at cut 1 lies strictly above its lower endpoint but
  below the first possible point for $p=3$, forcing $p=4$ in
  the hull. Along the modular choice the loose interval still
  passes at cut 2, while the finite hull fails. This is a finite
  variant of the split in §2 with a different modular placement.

Masks index switches from the outside, low bit first. For discovery
use the 72 switches starting at zero-based index 10 in four groups
of 18. Approximate the shifts in units of $2^{-53}$ and add the
baseline minus a target to the first group. Pair subset lists
requiring zero in the bottom 18 bits of the sum, then seek opposite
sums modulo $2^{53}$ across the two resulting lists. The checker
reconstructs the masks by direct CRT as well as by adding their
shifts. No inference about the frequency of such hits is needed.

The conditional [weighted rank test](Drop-weighted-rank.md) concerns
a different regime. The side child in this construction has far
fewer pairs than needed for that test at the scale of $m$.
