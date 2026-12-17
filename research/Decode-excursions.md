# Sparse phase mismatches force exponentially high excursions

16 December 2026 · [Integer checker](../experiments/decode_excursions.py)
· [Signed states](Gaps-dense.md) · [Global variation argument](Decode-density.md)

Let $x_i=y_i/h$ be a primitive positive rational Collatz return
of least odd period $s>1$, with common reduced denominator $h$,
$2^{a_i}y_{i+1}=3y_i+h$, $a_i\ge1$, $m=\min x_i$. Let
$A_{j+1}-A_j=a_j$ on the periodic extension. For **any** shift
$0<\ell<s$ and **any** integer $P$ put
$$
 d_i=A_{i+\ell}-A_i-P,\qquad p=\Pr(d_i\ne0).
$$
Probabilities are uniform around the period. Use binary logs.

**Theorem.** For every real $R\ge1$, with
$L=\max(640,\lceil16\log(hR)\rceil)$, we have the finite inequality
$$
         \boxed{1\ \le\ (L+768)p+\frac{32}{7}\Pr(x_i>Rm).}       \tag{1}
$$
No assumptions on total drift, orientation, peak, exponent cap,
coprimality of counts or the ordering of the exponents are needed.
In particular $p>0$, by taking $R$ to cover the whole orbit.

* In an **integer** cycle, if $p\le1/8192$, then
  $$
                \Pr\!\left(x_i>2^{1/(64p)}m\right)>1/8 .        \tag{2}
  $$
  Indeed $(L+768)p\le1409p+1/4<3/7$ at this choice of $R$.
  At $p=1/8192$ the factor is already $2^{128}$.
* For $h=1$ and all heights at most $2^{40}m$, every comparison
  has $p\ge1/1408$. More generally (1) also handles outliers.
  For rational cycles a large $h$ weakens the conclusion.
* The estimate is compatible with large excursions. It does not
  supply the reverse implication that would rule them out.

The idea is to start **at a match** and choose a time interval
from the actual size of the integer difference there. A small
difference forces a mismatch soon. A large one makes the real
logarithms separate many consecutive signed values. The ternary
recurrence cannot describe all those distinct values with few
mismatches and many low endpoints.

## 1. Signed differences in a local interval

Use $d^\pm=\max(\pm d,0)$ and
$$
 z_j=2^{d_j^+}y_{j+\ell}-2^{d_j^-}y_j,\quad
 T_j=a_j+d_j^- -d_{j+1}^-,\quad
 E_j=2^{d_j^+}-2^{d_j^-}.
$$
Subtracting the odd equations gives
$$
             2^{T_j} z_{j+1}=3z_j+hE_j.                          \tag{3}
$$
Here $T_j\ge1$ by differencing $\min(A_j,A_{j+\ell}-P)$.
The $y_j$ are odd and $h$ prime to six by the rotated return
formula. No $z_j$ vanishes, by oddness for $d_j\ne0$ and
primitivity otherwise.

Call an index high if either of its two heights exceeds $Rm$.
Fix a match $d_i=0$ which is not high. Put
$Q=|z_i|=|y_{i+\ell}-y_i|$, $n=\lfloor\log Q\rfloor$.
If $n<L$, an ensuing run of $r$ matches starting there forces
$2^r\mid z_i$ by (3). Thus some mismatch lies in the next
$L$ positions.

Now take $n\ge L$. Set $B=2^{\lfloor n/14\rfloor}$. In particular
$hR\le Q^{1/16}$, $m\ge Q/(hR)>1$, and $n\le B/16$.
Write
$$
 e_j=d_j+\log(y_{j+\ell}/y_j),\qquad
 c_j=\log(1+1/(3x_j)).
$$
Since $e_{j+1}-e_j=c_{j+\ell}-c_j$ and $0<c_j\le1/(3m\ln2)$,
the mean value theorem gives
$$
 \frac{Q}{hRm\ln2}\le |e_i|\le\frac{Q}{hm\ln2},\qquad
 |e_j-e_i|\le \frac{B}{3m\ln2}\le |e_i|/2
                       \quad(i\le j\le i+B).                    \tag{4}
$$
In the last inequality use $BhR\le Q$. At any such $j$ the
larger scaled numerator is at least $2^{|d_j|}hm$, so
$$
 |z_j|\ \ge\ 2^{|d_j|}hm(1-2^{-|e_j|})
        \ \ge\ 2^{|d_j|} Q/(4R).
$$
Indeed $1-\exp(-u)\ge u/2$ for $0\le u\le1$ applied to
$u=Q/(2hRm)$ suffices. Conversely at a match which is not
high, $|z_j|\le hRm(\ln2)|e_j|\le2RQ$. Crucially, **the lower
bound applies even to intermediate high states**.

## 2. All signed values are distinct on this interval

Put $\alpha=\log 3$. By (3) and the lower bound,
$$
 |\log |z_{j+1}|-\log |z_j|-\alpha+T_j|\le 8hR/Q,
$$
using $|hE_j/(3z_j)|\le4hR/(3Q)<1/2$.
If magnitudes repeat at a distance $1\le u\le B$, then
$\|u\alpha\|\le8BhR/Q$, where the norm measures distance
to an integer. Two previously certified bounds suffice.

* For $640\le n<8192$ we have $B\le2^{8192}$. The
  [continued fraction certificate](Drop-elementary-period.md)
  gives $\|u\alpha\|>1/(8230u)$ in this range, whereas
  $8\cdot8230 B^2hR<Q$.
* For $n\ge8192$, $\|u\alpha\|>2^{-625}u^{-11}$, whereas
  $8 B^{12}hR/Q\le8Q^{-9/112}<2^{-625}$.

For the explicit constant in the second case use the
[auxiliary polynomial proof](Drop-reset-height.md#1-a-sharper-elementary-height-estimate).
There $C=6\cdot10^{85}$ and the chosen odd $k$ satisfies
$C^k\le C^2(14u)^{11}$. Its integer estimate gives
$1\le LS+L|c_{d-e}||\Lambda|$ with $LS<1/2$ and
$L|c_{d-e}|<8C^k$ in that proof's notation. Thus
$|\Lambda|>1/(16C^2(14u)^{11})$ and
$16 C^2 14^{11}<2^{625}$. For $u=1$ one may check directly.
Dividing by $\ln2$ only improves the bound.
This proves distinctness even if the interval would wrap
around a period. In particular such a large $Q$ requires $s>B$.

## 3. Count only the nonzero terms

Consider terminal positions $i+n\le j<i+B$ where **both**
$j-n$ and $j$ are matches and neither is high. At either row
the halving sum on $[j-n,j)$ is at most $2n+\log R\le3n$. Indeed
each real gain before dividing by two is $3+1/x_v\le4$,
and the starting height is at most $R$ times the ending height.
The $T$ sum equals the first row sum by the matched endpoints.
Also $\sum_{v=j-n}^{j-1}|d_{v+1}-d_v|\le6n$.

Suppose there are $r$ mismatches inside the window. Iterating
(3) gives
$$
 z_j\equiv h\sum_{v=j-n}^{j-1}
       3^{j-1-v} E_v\,2^{-\sum_{w=v}^{j-1}T_w}\pmod{3^n}.
$$
This determines the signed integer uniquely since $|z_j|\le2RQ$
and $3^n>4RQ$. There are at most
$$
                  {n\choose r}{3n\choose r}2^r{7n\choose r}    \tag{5}
$$
possibilities. Choose the mismatch positions and the distinct
suffix sums of $T$ there, which are strictly ordered. Starting
from zero, the successive nonzero discrepancies are described
by signed increments of total absolute value at most $6n$,
giving at most $2^r{6n+r\choose r}$ choices. This handles
unbounded individual discrepancies and exponents.

For $1\le r\le n/640$ expression (5) is at most
$(2\cdot3\cdot7\cdot27(n/r)^3)^r$ by the binomial bound.
This majorant increases up to $n/640$, and there it is below
$2^{39n/640}$. Including $r=0$ and using
$1+\lfloor n/640\rfloor\le2^{n/640}$, the total is at most
$2^{n/16}\le B/16$. By distinctness this bounds the **number
of terminal positions** with these properties.

## 4. Charge each interval once

Let $W,H$ count mismatches and high indices respectively in
$[i,i+B)$. Among the $B-n$ terminal positions, at most $2W+2H$
fail the two endpoint requirements. At most $B/16$ pass with
$r\le n/640$. At most $640W$ have more mismatches, since each
mismatch belongs to at most $n$ windows. Hence
$$
    (7/8)B\le642W+2H,\qquad B\le768W+(16/7)H.                  \tag{6}
$$

Traverse the periodic extension in disjoint pieces. At a
mismatch or a high index take a single position. At any other
index with $n<L$ take a single position and charge it to the
next mismatch within distance $L$. Each mismatch receives at
most $L$ such charges. Otherwise take the entire $B$-interval
and use (6). For this fixed cycle all piece lengths are bounded.
Dividing by total length and letting the number of pieces grow
removes endpoint effects, so
$1\le(L+768)p+(16/7)\Pr(\text{high})$. Each height appears
twice in the comparisons. The union bound proves (1).

The checker reuses both separation certificates and checks the
numeric margins, the signed suffix reconstruction with either
sign and the small-difference charging rule on finite rational
cycles. The large-interval argument is a proof, not an
enumeration of a hypothetical long integer cycle.
