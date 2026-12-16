# A rational return extremely close to the canonical integer

16 December 2026 · [Switch theorem](Drop-switch-lifts.md)
· [Offset decoder](Drop-offset-support.md) · [Tree geometry](Drop-spine-spacing.md)

**Theorem.** Take the exteriors and integers $m$ of the switch
theorem for sufficiently large even $D$. One can choose total counts
$s=2q$, $N=3q+n$, $\delta=n-qg>0$ and a complete single-line
**positive rational** Collatz cycle with minimum $m'$ such that

* its first $D$ layers are the selected exterior, every nonterminal
  placement is 1 or 2, all halving counts are at most four and no
  two distances at a shared first-drop landing are both divisible
  by two or both divisible by three,
* $0<|m'-m|<2^{-\lfloor m^{1/41}\rfloor}$, and $m'$ agrees with
  $m$ modulo the full two-ended modulus, interpreted by inverting
  its denominator,
* $m$ passes the [real intervals](Drop-middle-interval.md) and the
  two-choice offset hulls through depth $D$, with uniqueness
  throughout the final run of $\gg\log D$ zero lifts. The real
  decoder agrees with the exterior through $D$.

One pair of counts works at every cut in an example. **The counts
are chosen after the exterior** and can be very large. This does
not exhibit an integer cycle or matching through a positive fraction
of its depth. Indeed we arrange a parity disagreement just beyond
the exposed region. No claim of the stronger pairwise spacing or
five-prime properties is made.

## 1. A long formal extension

Let $T=\lfloor m^{1/41}\rfloor$. Extend the chosen placements to
depth $T$ with the same $Q_j=\lfloor j/g\rfloor$ and
$b_j=Q_j-Q_{j-1}-2$ as before. At level $D+1$ choose a placement
that disagrees with the actual binary future from the integer
$u_D$ after the first $D$ left pieces. This is possible since
the next bits start $OA111$ for placement 1 and $OA110$ for
placement 2, using the next opening and its following 1.
Use both placements among levels $D+2,D+3$, then choose freely.
Only through $D$ do we require integer exterior agreement.

At cut $j$ let the accumulated left and right maps have slopes
$a_j,c_j$, respectively. Write $u_j=L_j(m)$ and $y_j=R_j^{-1}(m)$
even when these are just formal affine evaluations. Put
$$
 h_j=j-Q_jg,\qquad a_j c_j=2^{-h_j},\qquad
 z=2^{-\delta},\qquad B_j^*=2^{\delta-h_j}y_j-u_j .
$$
Thus the missing map of slope $\lambda_j=2^{h_j-\delta}$ and
normalized offset $B_j^*$ would take $u_j$ to $y_j$.
The right piece at one level has slope at most
$(9/32)(9/8)^3<1/2$ and bounded positive intercept. Hence the
accumulated right intercept is $O(1)$ and $c_j y_j=m-O(1)>0$.
The normalized left offset is bounded by a geometric sum since
each left slope is at least $81/32$. In particular
$u_T\asymp a_T m$ and $a_T$ grows exponentially in $T$.

Choose the open interval of $\delta$ defined by
$1<B_T^*<2$. The interval is positive because at zero
$2^{-h_T}y_T<a_T m<u_T$. Its length is exactly
$\log_2((u_T+2)/(u_T+1))=\exp(-O(T))$, using $\log m=o(T)$.

For a left and right piece at level $j$ with normalized offsets
$P_j,V_j$ and left slope $l_j$, affine composition gives
$$
 B_{j-1}^*=P_j+l_j^{-1}(B_j^*+V_j/\lambda_j).
$$
By the [bare-word bound](Drop-middle-interval.md),
$P_j+V_j/l_j\le5K/9$ with $K=5-4(8/9)^5$.
Multiply by $z$ and use $z/\lambda_j=2^{-h_j}\le1$.
Induction gives $5z/9<zB_j^*<K$ all the way to the root,
where $zB_0^*=(1-z)m$. Consequently $\delta\asymp 1/m$
uniformly on the interval, as in [local survival](Drop-local-survival.md).

## 2. Choosing attainable counts and keeping every gain in range

Use the [elementary two-sided bound](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
$\|kg\|\gg k^{-40}$ for positive integers $k$. This follows by
using $2k$ in the bound for $\log_2 3$. An interval of width $w$
in $(0,1)$ contains some $n-qg$ with $1\le q\ll w^{-41}$:
pigeonhole gives $1\le k\ll1/w$ with
$0<\|kg\|<w/2$, then take at most $1+1/\|kg\|$ multiples of the
step in its given direction. Apply this to the preceding interval.
We obtain
$$
       m^{1/40}\ll q,\qquad n\asymp q,\qquad \log n=O(T).
$$
The lower bound uses $\delta\asymp1/m$ and the same two-sided
inequality. In particular $n/T\to\infty$.

Set $\widehat Q_0=0$ and
$\widehat Q_j=\lfloor(j-\delta)/g\rfloor$ for $1\le j\le n$.
Through $T$ nothing changes: for $1\le j\le T$ both $h_j$ and
$g-h_j$ are $\gg T^{-40}\gg m^{-1}$ with the ratio to $m^{-1}$
tending to infinity, by applying the bound to $Q_j,Q_j+1$.
At $n$ we have $\widehat Q_n=q$. All increments are five or six.
Use the corresponding simple counts (increments minus two),
ending with $OA^{b_n}Z$ without a further child. Continue the
binary choices arbitrarily after $T$. This word has the stated
counts and slope $z<1$. Its positive fixed point $m'$ and the
rotated fixed points have denominators dividing $2^N-3^s$,
coprime to six. Reduction of the rotated numerator modulo two
shows each prescribed bit is genuine.

At every proper cut $1\le j<n$ the missing slope is
$$
 \lambda_j=2^{j-\delta-\widehat Q_j g}\in(1,9/8).
$$
The lower equality would imply $(q-\widehat Q_j)g=n-j$.
The upper gap in log slope is $\gg n^{-40}$ by using
$q-\widehat Q_j-1>0$ in the two-sided inequality.

Let $B_j'$ denote the actual normalized offset of the remaining
word. It is bounded by $K$ at every cut including the root:
start with the terminal bare word and use the recursion above
with inner slopes greater than one. At $T$ both offsets are
bounded and inward slopes agree. Propagating their difference
back to zero gives
$$
 (2^\delta-1)|m'-m|=|B_0'-B_0^*|
       =|B_T'-B_T^*|/a_T\le K(32/81)^T .
$$
Since $2^\delta-1\asymp1/m$, this proves the claimed upper
bound. Equality $m'=m$ is impossible by the deliberate parity
disagreement. In particular $m'$ is nonintegral. Equation (1)
of the [switch proof](Drop-switch-lifts.md) applies modulo the
same powers at $m'$ by denominator inversion and the shared
exterior including $O,H$, giving the congruence.

We must still check actual block gains, not just slopes. The input
to the block at $j$ exceeds $(81/32)^j m'$, so its additional log
gain is $O((32/81)^j/m')$. For $j\le T$ this is smaller than the
upper gap by the preceding $T^{-40}$ estimate. For $T<j\le C T$
with any fixed $C$, use the same estimate with $CT$ instead of
$T$, still unchanged floors. For $j>CT$ choose $C$ large enough
that $(32/81)^{CT}=o(n^{-40})$, possible since $\log n=O(T)$.
Thus every proper actual block gain is strictly between 1 and
$9/8$ as a ratio. The [first-drop argument](Drop-spine-spacing.md#3-the-geometry-and-the-first-drops)
now applies directly. Each block's inner boundaries increase
between $2y$ and $4y$ for endpoint $y$, landing together at
$2y$. They are odd, the first alone matches $2y$ modulo three,
and the other odd drops are single landings. This also proves
that $m'$ is the true minimum and the word is a least return.

## 3. What the integer tests see

For $1\le j\le D$, $y_j/u_j=\lambda_j(1+B_j^*/u_j)$ lies in
$(1,9/8)$ by the same early margin, since $u_j\ge m$.
At each cut in the zero run the lattice spacing is
$a_j M_j(1-z)\gg a_j$ because $M_j>m$ and $(1-z)m\asymp1$.
It exceeds the interval width. Thus even the unique point passes.

For the [binary hull decoder](Drop-offset-support.md), changing
$B$ to $C=B-5+5/\lambda$ preserves differences. At depth $D$
the formal and actual offsets differ by at most
$K(32/81)^{T-D}$. The actual offset is uniformly inside the
chosen child interval there: the next two placements after
$D+1$ contain both digits. Compared with either extreme tail
there is a different digit within those two places. The gap
$1/80$ at that digit is transported by at most two preceding
contractions, each at least $256/729$, giving a distance at
least $(256/729)^2/80$ from either endpoint of the chosen
interval. Hence the formal offset is inside too. Applying the
same positive affine recursions outwards preserves membership
in the specified hulls through the root. The decoder accepts
the exterior and even selects the deliberately incompatible
next placement.

The construction leaves a discrete question. For an integer
return one needs exact membership down to the terminal offset,
with parity and backward integrality at every depth. The examples
show why a uniform bound on local zero runs, even supplemented
by extreme real proximity and agreement of the two placement
decoders through the exposed layers, cannot replace that step.
