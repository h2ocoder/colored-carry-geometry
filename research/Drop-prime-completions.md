# Keeping real proximity, prime avoidance and pairwise spacing together

16 December 2026 · Continuation of the [five-prime switch theorem](Drop-prime-switches.md)

We construct the completions claimed there. Two dependencies need
care. The counts will depend on the exterior, and achieving the
small integer representative can be a very rare event. We first
protect the spacing tests against **every** assignment of the sparse
reserved bits. We never assume independence after selecting the
integer.

## 1. Scales and admissible counts

Use the notation of the switch theorem. Work with $G$ outer groups,
the resulting depth $D$ and binary-ternary modulus $M$ including
the extra $O,H$. All are fixed before choosing switch bits. Put
$$
 T=\lfloor M^{1/41}\rfloor,\qquad R=\lceil T^{1.01}\rceil .
$$
The canonical choice gives $m=T^{41-o(1)}<M$. Consider in advance
all count pairs in the pool
$$
 n\equiv1,\ q\equiv3\bmod60,\quad 0<n-qg<T^{-40.8},\quad
 T^{1.02}<n<\exp(T\ln T).
$$
There are at most $\exp(O(T\ln T))$ such pairs. Through $300R$
levels the forced outer counts agree for this whole pool. Indeed
the [two-sided bound](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
gives $j-g\lfloor j/g\rfloor\gg R^{-40}\gg T^{-40.8}$ for this
range, and likewise for the gap to $g$. Thus one can preselect
the same first $R$ **groups** for every member, with room to spare
for the checkpoint lookahead. Equivalently generate these groups
directly from the infinite floor sequence, starting at the root
triple. The later count selection below proves attainability.

## 2. Spacing events with the reserved bits left free

Use the [token decoding argument](Drop-spine-spacing.md#4-bounding-simultaneous-coincidences)
on the circle of group flanks, with one fixed central block and
the fixed terminal three included in the outermost group. Each
block has at most 2400 bits and at least 128 ones: a noncentral
flank covers 96 to 109 levels, and the center covers 16 to 115.
Each noncentral group bit occurs in two reflected blocks. Block
lengths, numbers of ones and marker counts are fixed under each
choice. Number the group pairs by depth from 0 outside, and give
the center the next index. A position is a block index and a bit
offset in that block. There are at most 4800 positions per depth.

At a given anchor with its block known, $2400(v+2)$ binary digits
determine the next $v$ blocks, and as many ternary digits determine
the preceding $v$. The tokens have two ones followed by zero, one
or three zeros. Backward decoding at a boundary uses the distinct
residues $5/2^e\bmod9$ for $e=2,3,5$. Fixed lengths delimit the
blocks, and either flank determines its group bit. Conversely the
current and next $40v$ blocks in the decoding direction determine
at least $128\cdot40v$ digits for $v\ge1$, counting only the
complete neighboring blocks. These are facts about formal rational
returns and require no height ordering.

For two fixed distinct positions, $p=2,3$ and $u\ge100$, suppose the circle has
more than $30000u$ blocks. With all group bits initially fair,
the probability that $v_p(x-y)\ge20\,000\,000u$ is at most
$2^{3-u/2}$. More precisely a necessary event with this bound
depends only on the anchors and windows specified below.

* If their circular distance in blocks is at most $2600u$, expose
  the short forward arc including both anchors (orient by offsets
  in a single block). This fixes $2^k y=3^d x+C$. A common residue
  is unique since $2^k-3^d$ is a unit at both primes when $d>0$.
  For $d=0$ the same holds at two, and at three a run of at most
  three zeros gives valuation at most one. Decode $7500u$ blocks
  forward from the end at two, or backward from the start at three.
  These force at least $(7500u-1)/2-(2600u+1)$ fresh bits.
* Otherwise take $v=u$ when the first anchor is more than $44u$
  from the reflection of the second, and $v=64u$ otherwise.
  Expose both anchors and the $40v$ blocks from the second in the
  decoding direction. Agreement forces $v$ blocks from the first.
  The direct windows miss each other and the reflected exposed
  window points the other way. It misses in the first case and
  intersects in at most $44u+1$ blocks in the second. Removing
  the anchors and center and counting any remaining reflected
  copies just once leaves at least $u/2-3$ fresh bits.

Here the fresh-bit counts before allowing reservations refer to
the experiment with **all** bits fair. To make the probability
statement precise, use that experiment first: conditional on the
exposure, the forced assignments have probability at most
$2^{3-u/2}$. A fixed reserved assignment does not itself have to
obey that bound. Instead project the necessary event onto the
unreserved bits. The involved windows consist of at most four arcs
of total length at most $11000u$ blocks, including the anchors.
On either flank the reserved bits occur every 250000 groups in a
single range. Splitting at the center and the outer join shows
there are at most $11000u/250000+16$ distinct reserved bits involved.
Projection costs at most two per such bit. Thus the probability
of a possible failure **for some reserved choices** is at most
$$
                  2^{3-u/2+11000u/250000+16}\le 2^{-u/4}.
$$
The assertion used below is this last bound, uniformly over all
deterministic choices of the group alternatives.

## 3. Choosing the outer bits without knowing the counts

For pairs with maximum group depth $d\le R/2$, take
$u=200+\lceil24\log_2(d+2)\rceil$. Their necessary events just
described lie wholly in the first $R$ groups for large $T$ and
are the same for all count pairs. Indeed the shorter arc in the
near case lives on the outer portion of the circle, and the
windows use $O(\log R)$ additional blocks. Only those local
words and offsets are used to decide the necessary events. Summing
over both primes and at most $4800^2(d+1)^2$ ordered pairs per
$d$ gives a failure probability below $1/4$.

For all pairs take $u=\lceil T(\ln T)^2\rceil$. Use common
unreserved bits through $R$ and independent fair continuations for
each pool member. Even summing over the pool and all positions
costs only $\exp(O(T\ln T))$, so the probability of any possible
failure is $o(1)$. In particular there are unreserved outer bits
passing the first test for which, for **each** pool member, more
than half the tail choices pass the second for all reserved bits.
To see this, condition on the outer bits. The expected sum over
the pool of conditional failure probabilities is $o(1)$, so the
probability that this sum reaches $1/2$ is $o(1)$.

Fix such outer bits and now choose the reserved ones by the
[switch argument](Drop-prime-switches.md#3-carrying-over-the-power-bound).
It supplies the same $m$ at every cut in the stated run.

## 4. Return equation and choice of counts

Use the first $T$ levels of the resulting outer word (not just
the $D$ required to agree integrally). Write $a_j,c_j$ for the
left and right slopes, $u_j=L_j(m)$, $y_j=R_j^{-1}(m)$ and
$h_j=j-g\lfloor j/g\rfloor$. The formal missing offset at cut $j$
is $B_j^*=2^{\delta-h_j}y_j-u_j$.
The [interval proof](Drop-close-completions.md#1-a-long-formal-extension)
works for all standard placements: the left slope per layer is
at least $9/4$, the right at most $(9/32)(9/8)^4<1/2$, and the
same bare offset bound applies. Thus $1<B_T^*<2$ selects an open
interval of width $\exp(-O(T))$ with $\delta\asymp1/m$.
Explicitly $u_T\asymp a_Tm$, the width is
$\log_2((u_T+2)/(u_T+1))$, and the recursion gives
$5z/9<zB_j^*<K$ for $z=2^{-\delta}$,
$K=5-4(8/9)^5$, including $zB_0^*=(1-z)m$.

For the congruence restrictions write
$\delta=1-3g+60(v-kg)$ with $q=3+60k,n=1+60v$.
After translating and dividing the target interval by 60, the
same small-step rotation argument used in the
[completion proof](Drop-close-completions.md#2-choosing-attainable-counts-and-keeping-every-gain-in-range)
gives $k\le\exp(O(T))$. In detail a width $w$ admits a step
$1\le l\ll1/w$ with $w^{40}\ll\|lg\|<w/2$, whose first
$1+1/\|lg\|$ multiples hit the target arc in the needed direction.
Also $q\gg m^{1/40}=T^{41/40-o(1)}$ by the two-sided bound.
This gives a member of the pool. Fix those counts for all tails.

At proper cuts the remaining slopes are
$2^{j-\delta-g\lfloor(j-\delta)/g\rfloor}\in(1,9/8)$.
The actual offsets $B_j'$ are bounded by $K$ by the bare recursion.
Subtracting the formal and actual root equations therefore gives
$$
 (2^\delta-1)|m'-m|=|B_T'-B_T^*|/a_T
                    \le K(4/9)^T .
$$
This gives $|m'-m|<2^{-T}$ eventually and $T\ge\lfloor m^{1/41}\rfloor$.
The slope margin at depths up to $R$ is $\gg R^{-40}$,
larger than the $O(1/m')$ correction. Deeper down the margin
is $\gg n^{-40}$ by the nonzero linear form at the remaining
counts, while corrections are $O((4/9)^R/m')=o(n^{-40})$.
Thus all proper block gains are between 1 and $9/8$.
The [tree geometry](Drop-spine-spacing.md#3-the-geometry-and-the-first-drops)
proves least return, true minimum and the tests at two and three.
The checkpoint path supplies the other primes. Shared exterior
words with the extra opening and closing give the congruence at $M$,
and the two root residues are both 1 modulo 385.
The formal boundary ratios through $D$ obey the same strict bounds.
On the zero run the lattice spacing $a_j M_j(1-z)\gg a_j$ with
$M_j$ the plain modulus exceeds the relaxed interval width.

## 5. Spacing and denominators

Let $X$ be the larger state in a pair of maximum group depth $d$.
The level growth gives $X\ge m'(9/4)^d$. At $d\le R/2$ the
valuation product is $O((d+2)^A)$ for a fixed absolute $A$ by
the first probability bound. There is an arc along the outer
levels joining the positions in one direction of length $O(d+1)$.
The log ratio on it is $l\log_2 3-k$ plus a correction bounded
by $\delta$, where $l,k$ count ones and bits on the arc.
The absolute uncorrected value is $\gg(d+2)^{-40}$ even if $l=0$,
and $\delta=o(R^{-40})$. Consequently
$$
 \frac{|x-y|}{2^{v_2(x-y)}3^{v_3(x-y)}}
      \gg X(d+2)^{-40-A}\gg m'.
$$
The final constant exists because exponential growth dominates
the polynomial, uniformly over all depths.

For deeper pairs the valuation product is $\exp(o(R))$ by the
global test. If the smaller state exceeds $X/2$, take the arc
between them avoiding levels shallower than either, through the
center if necessary. Every state there is at least $X/32$ since
a level's states are between its input and 16 times that input.
The correction is $O(s/X)=o(s^{-40})$. The log ratio has
absolute value $\gg s^{-40}$, giving $|x-y|\gg Xs^{-40}$.
The same bound holds trivially for a smaller state at most $X/2$.
Since $\log s=O(T)=o(R)$ this proves the uniform spacing.

Finally use the [central gcd argument](Drop-spine-spacing.md#5-comparing-real-distances-and-bounding-denominators).
Freeze all but the innermost $\lceil2\log_2 N\rceil$ full groups.
The center varies over distinct words with fixed counts and
$O(\log N)$ bits. Any two full offsets differ by a power of two
times a power of three times a nonzero central difference of
$O(\log N)$ bits. Thus their gcds with $\mathcal D$ have pairwise
gcd at most $2^{O(\log N)}$. For any $J$ choices the sum of their
gcd logarithms is at most $N+O(J^2\log N)$ by bounding their lcm
by $\mathcal D$. Taking $J=\lfloor\sqrt{N/\log N}\rfloor$ shows
only a vanishing fraction can lose more than $C\sqrt{N\log N}$
bits for a sufficiently large constant $C$. Also
$\log_2\mathcal D=N-O(\log N)$ since $\delta\gg q^{-40}$.
This estimate is uniform in all frozen choices and leaves a
positive fraction of the exponentially many tails after spacing.
They have distinct token parses at their unique minima. Their
denominators exceed one, so none realizes the integer $m$.
