# A positive density of phase mismatches or mostly very large states

16 December 2026 · [Integer tests](../experiments/decode_density.py)
· [Earlier many-gap bound](Gaps-many.md) · [Decoding adjacent states](Decode-ternary.md)

Take positive rational returns of least odd period $s\to\infty$,
$2^{a_i}y_{i+1}=3y_i+h$, $x_i=y_i/h$, with common reduced
denominator $h$ prime to six. Integer cycles have $h=1$.
Use binary logarithms, $\alpha=\log 3$, $N=\sum a_i$ and
$0<\delta=N-s\alpha\le1$. Let $A_{i+1}-A_i=a_i$ on the periodic
extension. Fix $0<\ell<s$, $P$ integral and put
$$
 \eta=\ell\alpha-P,\quad d_i=A_{i+\ell}-A_i-P,\quad
 p=\Pr(d_i\ne0),\quad
 z_i=2^{d_i^+}y_{i+\ell}-2^{d_i^-}y_i,
 \qquad d^\pm=\max(\pm d,0).
$$
Probabilities use a uniform index in one period.

**Main consequence.** For the inverse comparison $\ell N-Ps=1$
with $3^\ell>2^P$, if $p\to0$, then for **each** fixed $D>0$
$$
                \Pr(y_i\le s^D)\longrightarrow0.                \tag{1}
$$
Thus a positive fraction of polynomially bounded numerators forces
a positive fraction of mismatches, with no restriction on the
other heights or any halving count. This is conditional on the
orientation of the shift. It applies in particular if $s\delta\le1$.
It does not prove that many heights are small.

**A numerical version.** In the inverse comparison, if
$s\delta\le1$ and
$h(\max x_i/\min x_i)(1+1/(s\delta))=s^{o(1)}$, then for
sufficiently large $s$, more than $0.004s$ windows disagree.
The same bound holds if just $z_i\le s^{1+o(1)}$ on a proportion
$1-o(1)$ of positions under $s\delta\le1$.

## 1. Slow variation at the real place

The argument works with $0<\eta\le1$. Put
$$
 c_i=\log(1+1/(3x_i)),\quad e_i=\eta+\sum_{j=i}^{i+\ell-1}c_j.
$$
The odd equations imply $\sum c_i=\delta$ and
$e_i=d_i+\log(y_{i+\ell}/y_i)$. Thus $z_i>0$. Set
$F(v)=\log(2^v-1)$ for $v>0$ and $T_i=a_i+d_i^- -d_{i+1}^-$.
These are positive integer exponents by differencing
$\min(A_i,A_{i+\ell}-P)$, with sum $N$. We have
$$
 \log z_{i+1}-\log z_i=\alpha-T_i+u_i,\qquad
 u_i=c_i+F(e_{i+1})-F(e_i),
$$
by writing $z_i=2^{d_i^-}y_i(2^{e_i}-1)$. The total error obeys
$$
 V=\sum |u_i|\le \delta+
       2\lceil s/\ell\rceil\big(F(\eta+\delta)-F(\eta)\big).      \tag{2}
$$
In any block $[a,b)$ of length at most $\ell$, the positive part
of $F(e_i)-F(e_{i+1})$ is bounded by $F(e_i)-F(e_i-c_i)$.
Since $F$ is increasing and concave and
$e_i-c_i\ge\eta+\sum_{j=i+1}^{b-1}c_j$, replacing the latter
argument by this lower bound, with the same increment $c_i$,
only increases the difference. The bounds telescope in the block.
Total variation over the period is twice the total decrease.
Alternatively $V\le\delta+2\delta F'(\eta)$ by summing
$|e_{i+1}-e_i|\le c_i+c_{i+\ell}$.

Use the [elementary separation estimate](Drop-reset-height.md#1-a-sharper-elementary-height-estimate)
$\|j\alpha\|\gg j^{-\sigma}$ with $\sigma=219/20$, where the
norm denotes distance to an integer. Then $\eta\gg\ell^{-\sigma}$
and the bracket in (2) is $O(\log(2\ell))$. In the inverse
comparison $\eta=(1-\ell\delta)/s\le1/s$, so $\ell\gg s^{1/\sigma}$.
In particular $V\le s^{1-\nu+o(1)}$ with $\nu=1/\sigma$.
If $s\delta\le1$ take **$\nu=1$**. Indeed for $\ell\ge s/2$
use (2), and otherwise $\eta\ge1/(2s)$ and the derivative
bound gives $O(1)$.

## 2. How many distinct signed values are needed?

Suppose $V\le s^{1-\nu+o(1)}$ with fixed $0<\nu\le1$. For any
fixed $C>0$ put $\rho=\Pr(z_i\le s^C)$ and $Z_i=z_i$ on this
event and zero otherwise. Using Shannon entropy in bits,
$$
             H(Z_i)\ \ge\
       \left(\rho\,\frac{\nu}{\sigma+1}-o(1)\right)\log s.       \tag{3}
$$
Indeed partition into blocks of $B=\lfloor s^\kappa\rfloor$
for any $0<\kappa<\nu/(\sigma+1)$. If a signed value repeats in
one block, summing the log identity between the two occurrences
gives total absolute error at least $cB^{-\sigma}$ for a fixed
$c>0$. All such blocks together cover at most
$O(V B^{\sigma+1})=o(s)$ positions. Ignore also the last partial
block. In each remaining block the positive retained values are
distinct. Conditional on the block, each retained value has mass
$1/B$ and contributes $(\log B)/B$ bits. Conditioning only lowers
entropy. This proves (3) by taking $\kappa$ up to the stated limit.

## 3. Encoding only changes and gap sums at three

Let $H_2$ denote binary entropy and $\mathrm e$ Euler's number.
Define $\Psi(0)=0$ and
$$
 \Psi(p)=H_2(p)+p\left[
 \log(\mathrm e\alpha/p)+1+
 \log\big(\mathrm e(1+2(\alpha-1)/p)\big)\right].
$$
The second half of the estimate is
$$
                 \rho\,\frac{\nu}{\sigma+1}
              \le \frac{C}{\alpha}\Psi(p)+o(1).                 \tag{4}
$$
We give the details because using an arbitrary $\log s$ bits
per nonzero discrepancy would lose the conclusion.

For $L=\lceil\log_3(s^C+1)\rceil$ the signed recurrence
$2^{T_j}z_{j+1}=3z_j+h(2^{d_j^+}-2^{d_j^-})$ gives
$$
 \frac{z_i}h\equiv
 \sum_{r=1}^L 3^{r-1}(2^{d_{i-r}^+}-2^{d_{i-r}^-})
              2^{-\sum_{k=i-r}^{i-1}T_k}\pmod{3^L}.             \tag{5}
$$
At a match send a blank. At every nonzero $d_j$ let $j'>j$ be
the next nonzero position on the periodic extension and send
$$
                \left(\sum_{k=j}^{j'-1}T_k,\ d_{j'}-d_j\right).
$$
A nonzero position exists since $\sum d_i=s\eta+\ell\delta>0$.
These disjoint gaps have total first coordinate $N$. The total
absolute second coordinate is bounded by
$\sum_j |d_{j+1}-d_j|\le2(N-s)$ since $d_{j+1}-d_j=a_{j+\ell}-a_j$.
A positive integer of mean $v$ costs at most $\log(\mathrm e v)$
bits by geometric comparison. Apply this to the first coordinate
and to one plus the absolute second coordinate, with a sign bit,
conditionally on a nonblank. Including the blank indicator costs
at most $\Psi(p)+o(1)$ per position since $N/s=\alpha+O(1/s)$.

Send $L$ such symbols for $[i-L,i)$, a retention bit, and, only
when retained and a nonblank exists, the last nonzero discrepancy
$d_j$ there and the partial sum $\sum_{k=j}^{i-1} T_k$.
Working backwards now recovers all nonzero terms of (5), hence
$Z_i$ exactly. A window of blanks has empty sum. The endpoint
data cost $O(\log\log s)$ bits in expectation. In detail, on the
retained event both
$$
   2^{d_i^-} y_i=z_i/(2^{e_i}-1),\qquad
   2^{d_i^+} y_{i+\ell}=z_i/(1-2^{-e_i})
$$
are $O(s^{C+\sigma})$ since $e_i\ge\eta\gg s^{-\sigma}$.
So $|d_i|=O(\log s)$. The partial sum and $|d_j-d_i|$ are
bounded by the full window sums of $T$ and $|\Delta d|$,
respectively, of unconditional means $O(L)$. Assign zero to
unsent data and apply the same geometric bound. Thus by
subadditivity $H(Z_i)\le L(\Psi(p)+o(1))+O(\log\log s)$.
Combining with (3) proves (4).

For (1), when $d_i=0$ we have $z_i\le3y_i$ since $e_i\le2$.
Use $C=D+1$ and $\Psi(p)\to0$. For the numerical version the
[usual size bound](Decode-entropy.md#1-signed-states-and-cost-convention)
gives $z_i\le s^{1+o(1)}$ under the displayed height hypothesis.
Take $C$ down to 1. On $0<p\le1/250$, use
$H_2(p)\le p\log(\mathrm e/p)$, $\mathrm e<3$ and $\alpha<8/5$.
The resulting terms increase up to $p=1/250$, where the upper
bound is
$\log(750\cdot1200\cdot2\cdot903)/250<31/250<
(19/12)/(\sigma+1)<\alpha/(\sigma+1)$.
The strict margin proves the claim.

This count uses actual return heights and ternary congruences.
No randomness of residues, bounded exponent alphabet or
independence of successive gaps is assumed. It permits a positive
density of mismatches and gives no finite onset for the bounds.


## 4. Removing the orientation condition at bounded scaled drift

The conclusion (1) extends to comparisons with
$t=\ell N-Ps>0$, $t=o(s)$ and $s\delta/t\le C_0$ for fixed
$C_0$. This includes $t=\gcd(N,s)$ at bounded scaled drift,
since $N/s\to\alpha$ irrational makes the reduced denominator
tend to infinity. The original $\ell\alpha-P$ may be negative.

Choose a fixed integer $r>C_0+1$ and write
$\ell'=r\ell-bs$ with $0\le\ell'<s$, $P'=rP-bN$.
Then $\ell'N-P's=rt$ with $0<rt<s$ eventually, so $\ell'>0$.
The new discrepancies are sums of $r$ consecutive old ones
in shift order, hence their nonzero fraction is at most $rp$.
Now
$$
   t/s\le\ell'\alpha-P'=(rt-\ell'\delta)/s\le rt/s=o(1).
$$
The derivative bound in §1 gives $V=O(1)$ for this comparison
since $\delta\le C_0t/s$. Apply (4) with $\nu=1$ to the new
shift and again use $z_i\le3y_i$ at its matches. This proves
(1) without any peak control or restriction on the denominator.
For arbitrary drift the [local argument](Decode-excursions.md)
gives a different, finite lower bound on the high fraction.
