# Exact obstructions to cancellation in the return fraction

16 December 2026 · [Integer checker](../experiments/successor_cancellation.py)
· [Logarithmic estimate](Drop-free-excursions.md#1-an-elementary-two-sided-bound)

Write $a_0,\ldots,a_{s-1}\ge1$ for the odd-step halving counts,
$A_j=\sum_{i<j}a_i$, $N=A_s$ and
$$
 D=2^N-3^s>0,\qquad C=\sum_{j=0}^{s-1}3^{s-1-j}2^{A_j}.
$$
The minimum need not be the chosen starting index. Put
$G=\gcd(D,C)$. Complete cancellation $G=D$ is necessary for an
integer cycle. The reduced denominator is $D/G$. The identity
$2^{a_i}C_{i+1}=3C_i+D$ for cyclically rotated numerators, and
$\gcd(D,6)=1$, make $G$ independent of rotation.

## 1. A shift determined by the total counts

Assume $\alpha=\log_2 3<N/s<2$. Every nontrivial positive integer
cycle lies in this range by multiplying the step ratios.
Let $g=\gcd(N,s)$ and choose any $0<\ell<s$ with
$$
 \ell N\equiv g\pmod s.
$$
There are $g$ choices, the lifts of the inverse of $N/g$ modulo
$s/g$.
Extend $A_{j+s}=A_j+N$ and record the discrepancies
$$
 d_j=A_{j+\ell}-A_j-\lfloor\ell N/s\rfloor,\qquad
 k=\#\{j\bmod s:d_j\ne0\}.
$$
They sum to $g$. Let $L$ be the largest cyclic distance between
successive nonzero positions, using $L=s$ for one position.
Thus $L\ge\lceil s/k\rceil$. Write
$b_j=A_j-jN/s$, $B=\max b_j-\min b_j$.

**Theorem.** For $k<s$,
$$
 G\le k\,2^{(s-L)N/s+B+g/s}
     \le k\,2^{(s-L)N/s+k+g}.                                   \tag{1}
$$
When $k=1$ the sharper conclusion is $G\mid 2^g-1$.

**Proof.** Take the first nonzero position after a gap of length
$L$. Start one step before it, where $d_j=0$. Compare this rotation
with the one $\ell$ steps ahead. Their partial halving sums $U_t,V_t$
differ by $V_t-U_t=d_{j+t}$, so all the discrepancies are within
$1\le t\le s-L+1$. The two offsets differ by
$$
 \sum_t 3^{s-1-t}(2^{V_t}-2^{U_t}).
$$
Remove the common factor $3^{L-2}2^v$, $v=\min(U_1,V_1)$.
The result is odd by strict increase of both sequences. It is
nonzero and still divisible by $G$. If $k=1$ this gives the
sharper assertion immediately. Otherwise
$$
 \max(U_t,V_t)-v\le(t-1)N/s+B+g/s
$$
by writing each sum in terms of $b$, since
$b_{j+\ell}-b_j=-g/s$. Each of the $k$ remaining terms therefore
has magnitude at most $3^{s-L+1-t}2^{(t-1)N/s+B+g/s}$, giving
the first bound.

Put $e_j=A_j-\lfloor jN/s\rfloor$. Traversing the indices by
$\ell$ partitions them into circuits. Along each circuit $e$ changes
only at a discrepancy or when adding $g$ to the residue $jN\bmod s$
wraps round $s$. There are exactly $g$ such wraps in total, at
least one in each circuit. The number of distinct values on a
nonconstant circuit is at most the number of changes. Charge each
constant circuit to one of its wraps. Thus $e$ takes at most $k+g$
distinct values. In the original time order it
decreases by at most one per step, so it visits every intermediate
integer. Its range is at most $k+g-1$, giving $B\le k+g-g/s$.
This proves (1).

**Consequences.** Put $\Delta=-\log_2(1-3^s/2^N)$.
Exact cancellation requires
$$
       L N/s\le B+g/s+\log_2 k+\Delta
              \le k+g+\log_2 k+\Delta .                         \tag{2}
$$
For $k=s$ the second bound on $L N/s$ is automatic.
The [elementary two-sided logarithmic estimate](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
gives $\Delta=O(\log s)$ uniformly. Thus

* For coprime counts an integer cycle must have
  $k\ge\sqrt{\alpha s}-O(\log s)$.
* If $B=O(1)$, then $k\gg s/\log s$ even without coprimality.
* With $a_i\le4$ one has $k\ge((4\alpha/3)^{1/3}-o(1))s^{1/3}$
  without a coprimality assumption. Indeed $|d_{j+1}-d_j|\le3$.
  A nonzero run of length $r$ bounded by zeros contributes at most
  $3\lfloor(r+1)^2/4\rfloor$ to the absolute sum by counting from
  the nearer end. Summing gives $g\le3(k+1)^2/4$ for $k<s$
  (the triangular sums are superadditive). Substitute in (2) and
  use $L\ge s/k$.

**Average over all shifts.** Even with arbitrary common factors
and unbounded exponents the mean discrepancy count satisfies
$$
 \bar k=\frac1g\sum_\ell k_\ell
 \ge \sqrt{N}-O(\log s)
$$
under complete cancellation. To see this, group the indices by
phase $jN\bmod s$. Each phase has $g$ representatives. In each
group assign the labels $1,\ldots,g$ bijectively, and walk from
each index to the like-labeled index in the next phase (adding $g$
modulo $s$). For any such step from $j$ to $j'$ the associated
discrepancy is $e_{j'}-e_j$ plus one for a wrap. Thus each of the
$g$ circuits has discrepancy sum one and at least one mismatch.
Average over every assignment of labels. Each source has each of
the $g$ possible destinations equally often, precisely those reached
by the allowed shifts. Consequently $\bar k\ge g$.

There is a sharper bound on $B$ from the same averaging. Suppose
the initial phase zero has $R$ distinct values of $e$. At the wrap,
each source can match at most $g-R+1$ of its $g$ possible targets,
so the average number of wrap mismatches is at least $R-1$.
At all other steps each distinct value of $e$ first seen on entering
that phase forces at least one mismatch, for every labeling.
Thus the total number of distinct values is at most $1+\bar k$.
The unit bound on decreases in time order gives
$B+g/s\le 1+\bar k$. For a shift attaining the minimum $k<s$,
the first bound in (2) now yields
$N\le k(1+\bar k+\log_2 k+\Delta)\le\bar k(\bar k+O(\log s))$,
as claimed. The case $k=s$ for all shifts is immediate.

These are necessary growth conditions. They do not limit all
possible discrepancy schedules from above.

**A fully resolved class.** For any primitive mechanical word
$a_j=\lfloor (j+1)N/s+t\rfloor-\lfloor jN/s+t\rfloor$ with
$s>1$, the counts are coprime, since otherwise the word repeats.
Assume its entries are positive and $D>0$. Adding $\ell N/s$
has a fractional excess of $1/s$ and the $s$ fractional phases
are equally spaced. Exactly one discrepancy occurs, so $G=1$.
The one-discrepancy proof itself works for $N/s\ge2$ as well.
For $s=1$ the numerator is one. Hence integer closure would require
$2^N-3^s=1$, impossible modulo eight for $N\ge3$.
The only positive integer cycle in this class is the fixed point
with exponent two. A repeated word has the same affine fixed point
as its primitive root, so allowing repetition adds no other case.

For example start with $s=41,N=65,t=0$ and interchange the first
two exponents $1,2$. The new word has $\ell=12$, discrepancies at
$1,29,30$ in zero-based time and $L=28$. Equation (1) still
prevents full cancellation. The checker also gives $G=1$ exactly.

## 2. A cyclotomic test allowing unequal block counts

Split a word into $r\ge2$ nonempty blocks, where $N=rn,s=rh$.
Set $P=2^n,Q=3^h$ and
$$
 W=(P^r-Q^r)/(P-Q)=\prod_{d\mid r,\ d>1}\Phi_d(P,Q).
$$
Here $\Phi_d$ is the homogeneous cyclotomic polynomial. For block
$j$ use counts $(n_j,h_j)$ and offset $c_j$ from the ordinary
composition rule $2^{n_j}x_{j+1}=3^{h_j}x_j+c_j$, with boundary
states $x_j$. Let $T_j,S_j$ be the preceding cumulative halving
and odd counts. Take a common factor $K$, a product of twos and
threes, clearing all negative powers in
$$
 u_j=K2^{T_j-jn}3^{jh-S_j}x_j,\qquad
 f_j=K2^{T_j-jn}3^{(j+1)h-S_{j+1}}c_j.
$$
Then $P u_{j+1}=Q u_j+f_j$ and $u_r=u_0$. The combined offset
is $KC=\sum_j f_jP^j Q^{r-1-j}$ by composition.

**Theorem.** Suppose the $f_j$ are not constant. Put
$B_*=\gcd_j(f_j-f_0)>0$ and $b=\gcd(B_*,W)$. Then
$$
            \gcd(W,C)\le
            W\,\frac{b}{P+Q}\,\frac{\max f_j-\min f_j}{B_*}.     \tag{3}
$$
In particular complete cancellation requires the product of $b$
and the normalized range to be at least $P+Q$.

**Proof.** Let $J=\gcd(W,C)$, $z_j=(f_j-f_0)/B_*$ and
$T=\sum_j z_j P^jQ^{r-1-j}$. Then $J\mid B_* T$ as
$J\mid f_0 W$. Hence $J\mid bT$, so $a=bT/J$ is integral.
The nonzero integer polynomial
$$
            \sum_{j=0}^{r-1}((W/J)b z_j-a) X^j
$$
vanishes at $P/Q$. By coprimality it equals $(QX-P)F(X)$
for an integer polynomial $F$. Its coefficient range is at least
$P+Q$. Indeed orient $F$ with first nonzero coefficient positive.
The product's first nonzero coefficient is at most $-P$.
Immediately after the first positive run of $F$, the product has
a coefficient at least $Q$, using a trailing zero if needed.
This proves (3).

**Examples and limits.**

* Arbitrary mixtures of the equal-count blocks $(1,2,2)$ and
  $(2,1,2)$ have offsets 23 and 29. If both appear,
  $b=\gcd(6,W)=1$ and the normalized range is one, below
  $P+Q=59$ at every length.
* Allow arbitrary concatenations of the two-block piece
  $(1,2,1)(3,1,2)$ and the one-block piece $(2,1,2)$, using the
  indicated triples as blocks. With $K=2$, the scaled offsets are
  respectively $46,49$ and $58$. Whenever the two-block piece
  occurs, the normalized range is at most four, with $b=1$.
  Neither the first nor the second triple in that piece has
  the mean halving count.
* For $(1,1,1,1,2,1,1)(1,3,2,1,3,3,3)$ the scaled offsets are
  $35504,16655$ with minimal $K$, $W=P+Q=6283$ and $G=6283$.
  The whole tested factor cancels at equality. The denominator
  $D/G=1909$ remains. Thus this obstruction alone cannot decide
  arbitrary words.

The two tests act on the integer offset. No conclusion uses a
frequency heuristic or presumes that a rational return is integral.
