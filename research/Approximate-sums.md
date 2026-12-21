# Delay sums with simultaneous real and divisibility errors

21 December 2026 · [Exact modular cost](Sums-of-delays.md) · [Carry criterion](Carry-window-tensors.md) · [Copied labels](Recorded-windows.md#4-small-real-errors-together-with-divisibility) · [Numerical check](../experiments/check_approximate_sums.py)

The [planar comparison, Theorem 1.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L277)
treats two errors on a product of shared indices. Here is a
transfer to an open piece of a Collatz orbit. It allows **absolute
Frobenius error linear in the number of delays** on a tensor with
one input record at each sum. Even the two error arrays can change
between different ways of writing the same sum.

A difficulty with this transfer is that the observation is a table
of *ordinary* sums, with unequal multiplicities. An inverse of an
integer minor can be very large. We select a well-conditioned part
using the actual multiplicities, then keep only a correlation with
a diagonal. All rounding is charged to the bounded sum of the two
potentially large terms.

## 1. A sufficient target for one positive start

Let $d_t$ be the [bits and incoming carries](Carry-window-tensors.md#1-the-record-and-its-local-equations)
of one integer orbit, padded to its observed width. Use $v_t=d_{t+2}-d_t$.
For $m\ge2$ take

$$
 n=2m-1,\quad k=n-1,\quad N\ge B(k+2),\quad B(t)=t(t+3)/2.
$$

The three sites of a unit equilateral triangle see

$$
        T_{(i,u),j,l}=v_{i+j+l,u},
 \qquad 0\le i\le N-k-2,\quad 0\le j,l<m.                     \tag{1}
$$

The first index stores a time origin and a record coordinate. The
other two are independent delays. There is no wrap in time.
Take integers $b\ge0,q\ge1$, allowed to depend on $m$, and ask for

$$
 T=Z+G+E,\qquad Z\in2^{-b}\mathbb Z,\quad G\in2^q\mathbb Z
 \quad\text{entrywise},\qquad \|E\|_F\le\sqrt{mn}/8.           \tag{2}
$$

If the orbit never repeats and $b+\log_2 m=o(q)$, the
[aggregate cost](Recorded-windows.md#1-cost-and-hypotheses) satisfies

$$
               \mathcal C(Z)\ \ge\ (3/2-o(1))\log_2 m.        \tag{3}
$$

Thus models of cost at most $1.49\log_2 m$ on unbounded widths
would imply boundedness of that start. Conversely, once an orbit is
known to repeat, even the **exact** costs of (1) stay bounded.
On the periodic tail use a sum of exponential sequences by Fourier
inversion. Corrections on a fixed number of initial times use only
a bounded number of triples of time indices. This test allows all
periods. One still needs a separate cycle obstruction.

The statement is conditional on the named external preprint for
the two-error inequality. The finite rank input was proved in Lean.
The analytic transfer below is a paper proof.

## 2. A finite estimate for an integer matrix

Write $\log$ for $\log_2$ and $w=3/2$. More generally take any
integer matrix $A$ of $n$ columns with a nonsingular $n$-row minor
of entries bounded by $X\ge1$ in absolute value. Put $T_{:,j,l}=
A_{:,j+l}$ for $0\le j,l<m$. For (1) the [finite return test](Carry-window-tensors.md)
supplies this hypothesis with $X=1$ if $x_k$ is outside every cycle.
Use (2), $0<\epsilon\le1/8$ and

$$
 \begin{aligned}
 \beta&=\min\left(\tfrac12,\frac{\log(3/2)}{\log(3nX)}\right),
      &D&=128\beta^{-3/2},\\
 u&=\left\lceil\log\frac{2048}{\epsilon^2\beta^3}\right\rceil,
      &t&=\left\lceil\log\frac{32Dn^2X}{\epsilon}\right\rceil,\\
 a&=3t+u,&
 \gamma&=\log(1+3\epsilon)+\frac{b+a}{b+q}.
 \end{aligned}
$$

For $q>a$ and $\gamma<1$ we claim, with $\mathcal P$ the planar
supremum in that preprint in bits,

$$
 \mathcal C(Z)\ \ge\ \mathcal P(Z)\ \ge\
 w\log n-wu-\frac{3\gamma\log n+w\log 3}{1-\gamma}.            \tag{4}
$$

At fixed $X$ take $\epsilon=1/\log n$ for all sufficiently large
$n$. Then $u=O(\log\log n)$, $t=O(\log n)$, giving (3).
The constants in (4) target the limiting coefficient. The right
side can be negative for small examples.

## 3. Using the multiplicities

Restrict the first site to the chosen rows. This cannot increase
the geometric functional or the real error norm, and preserves
the divisibility condition. Put $U=Z+G=T-E$.
For each sum $s$ put $l_s=\min(s+1,n-s)$. These are the
multiplicities $1,2,\ldots,m,\ldots,2,1$. Define

$$
 \bar U_{:s}=l_s^{-1}\sum_{j+l=s}U_{:,j,l},\qquad
 W=\operatorname{diag}\sqrt{l_s/m},\qquad F=\bar U W .
$$

The averages are used only to **choose** a linear map on the first
site. No joint operation on the two delay sites is used as a tensor
restriction. Orthogonal projection onto arrays constant for each
sum gives

$$
 \|AW-F\|_F\le\sqrt n/8,\qquad
 \sum_{j,l}\|U_{:,j,l}-\bar U_{:,j+l}\|^2\le mn/64.            \tag{5}
$$

The integral minor gives $|\det A|\ge1$. Also
$\prod_s l_s=(m!)^2/m$. Using
$\ln(m!)\ge m\ln m-m+1$ gives $|\det W|\ge e^{-n/2}>2^{-n}$.

Keep the $r$ singular values of $F$ at least $1/8$.
Then $r\ge\beta n$. Indeed if $r<n/2$, take the right singular
basis. On the discarded directions the root mean square of the
lengths under $AW$ is at most
$(1+\sqrt{n/(n-r)})/8<1/3$ by (5). The other lengths are at most
$nX$. Hadamard's inequality gives
$2^{-n}<(nX)^r3^{-(n-r)}$, as asserted.

Put $J=F_{\rm kept}^+/\sqrt m$, where $+$ denotes the truncated
pseudoinverse. Its norm is at most $8/\sqrt m$. For the orthogonal
projector $P$ onto the retained right singular space,

$$
       J\bar U_{:s}=P_{:s}/\sqrt{l_s},\qquad
       \|JU\|_F^2\le r+n\le2n.                                \tag{6}
$$

The first part of the norm is the sum over the repeated means,
$\sum_s\|P_{:s}\|^2=r$. The second part follows from (5) and is
orthogonal to the first.

## 4. Getting a real diagonal correlation

Let $D_n=\sum_s e_s^{\otimes3}$. Use the unitary Fourier matrix of
length $n$, with a negative sign in the exponent at the first site,
positive at the other two. At each delay site keep only the first
$m$ input columns, giving a map from $m$ to $n$ coordinates.
Call this three-site map $L$. Summing the diagonal entries and using
$0\le j+l<n$ gives

$$
 \begin{aligned}
   \langle D_n,L(JU)\rangle
     &= n^{-1/2}\sum_{j,l}(JU)_{j+l,j,l}\\
     &= \sum_s\sqrt{l_s/n}\ P_{ss}\ \ge\
                                  \beta^{3/2} n/4 .
 \end{aligned}                                               \tag{7}
$$

Indeed the diagonal entries of the projector are between zero and
one and sum to $r$. Fewer than $r/2$ positions have $l_s<r/4$.
The sum in (7) uses all remaining positions.

Take the real part. Expanding the three Fourier matrices into real
and imaginary parts gives four signed products of real local maps,
each factor of norm at most one. One signed product has correlation
at least $\beta^{3/2} n/16$. Absorb the sign into its first map
and rescale that map so the correlation is exactly $n$.
Including $J$ in that factor gives three real maps of norms at most
$D,1,1$. Their product sends $U$ to a tensor $V$ satisfying

$$
      \langle D_n,V\rangle=n,\qquad \|V\|_F^2\le512n/\beta^3.
$$

## 5. Rounding and the two-error inequality

Apply independent random signs $\sigma_i,\tau_i$ on the first and
second sites and $\sigma_i\tau_i$ on the third. Follow by a uniform
common permutation. The expectation kills all entries off the shared
diagonal and makes each diagonal entry one. The result is an isometry
for every choice of the signs and permutation before averaging.
Thus an average of $2^u$ such choices has expected squared error
at most $512n/(\beta^3 2^u)\le\epsilon^2 n/4$ from $D_n$.
Fix a list attaining this. The randomness is entirely in selecting
local maps, with the orbit and its errors fixed.

Round the three real maps, prior to those isometries, to dyadic
entries of denominator $2^t$. Each changes by operator norm at
most $\delta=n2^{-t}\le1$. Telescoping the product bounds its
change by
$\delta(1+(D+1)+2(D+1))\le7D\delta$.
Since $\|U\|_F\le 2Xm\sqrt n$, the rounding adds at most
$\epsilon\sqrt n/2$ in norm. It is crucial to round on $U$,
which is bounded even when $Z$ and $G$ are individually large.

The same rounded and averaged maps applied separately to $Z,G$
therefore give $Z',G'$ with

$$
 D_n=Z'+G'+E',\quad
 Z'\in2^{-(b+a)}\mathbb Z,\quad G'\in2^{q-a}\mathbb Z,\quad
 \|E'\|_F\le\epsilon\sqrt n .
$$

Any compatible ordinary functional on $Z'$ is at most its value on
$Z$ plus $wu$, by the direct sum of the $2^u$ restrictions.
This holds also for the supremum. Apply the cited diagonal
comparison with $n^3$ entries, diameter one and half-perimeter
$w$ to obtain (4).

### Scale and limitations

For a general integral minor the linear order of the admissible
norm is sharp up to constants. With $A=I_n$ the entire sum tensor
has norm $m$, so at that error level taking the zero model always
works. In a long carry table one can also divide the first-site
origins into $J_0$ disjoint full windows and use the least squared
error among them, increasing the allowance by $\sqrt{J_0}$ for
nonrepeating paths.

### Reproduction

Run the optional [numerical test](../experiments/check_approximate_sums.py)
from the repository root with NumPy installed.

```bash
python3 experiments/check_approximate_sums.py
```

It checks the multiplicities, projector identities, real Fourier
correlation, dyadic rounding and the exact sign mask on eleven
matrices. In the sample run it retained 8 of 9 directions on seed
27 and 29 of 31 on the expanding line. A third example erased two
complete sums at cost $\|E\|_F=\sqrt3$, leaving 29 directions out
of 31. The determinant and mask checks are exact. The linear
algebra uses floating point and the small examples do not test
the external preprint.
An independent upper construction for the fixed integer orbit is
still missing.
