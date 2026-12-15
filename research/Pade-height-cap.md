# An explicit logarithmic gap and a height restriction for long cycles

For the shortened map, let a primitive positive integer cycle have period $n>2^{4096}$, odd count $s$, distinct states $x_i$ and minimum $m$. Choose **any** starting point on it. Write $S_j$ for the number of odd steps before position $j$ and $Q_j=3^{S_j}/2^j$. Then

$$
 \frac{\max_i x_i}{m}>3.372,\qquad
 \frac{\max_{0\le j<n} Q_j}{\min_{0\le j<n} Q_j}>3.372.
$$

In particular, at this length no [first-contraction word](Dual-sum.md) with all proper prefix multipliers at most 3.372 can close integrally. The second inequality includes $Q_0=1$ and omits $Q_n$. The two ranges differ because of the additive terms. This is a restriction on the shape of a cycle, leaving cycle existence open.

The argument supplies its own one-sided Padé estimate for the logarithmic gap, using a published bound on the Chebyshev function. It is weaker than two recent preprint estimates. Section 3 shows what follows from each of them separately. [Exact checks](../experiments/pade_height_cap.py) verify the numerical inequalities. No formal verification or priority claim is made.

## 1. Two short integrals

Put $\lambda=n\ln 2-s\ln 3$. For any integers $n>2^{4096}$ and $0\le s<n\log_3 2$, we show

$$
 \lambda>n^{-8.35}.
$$

When $s\le n/2$ this follows immediately from $2>\sqrt 3$. Otherwise write
$$
 \lambda=(n-2s)\ln(3/2)+(n-s)\ln(4/3).
$$
Here the first coefficient is negative and the second is positive. We choose integrals with opposite signs on the adjacent intervals, so the integer produced by clearing denominators cannot vanish.

Define
$$
 P(X)=(X-2)^{18}(X-3)^{26}(X-4)^{17}(5X-12)^6
      (6X^2-35X+48)^2,\qquad
 r=\left\lceil\frac{\ln n+2}{16.77}\right\rceil,
$$
$$
 F(X)=(X-3)P(X)^r,\qquad N=34r,\qquad d=37r+1,\qquad L_d=\mathrm{lcm}(1,\dots,d).
$$
Let $A=[X^N]F$. The degree of $P$ is 71. All coefficients of $F$ are nonzero and alternate in sign since all factors have this property with positive leading coefficients. Thus the sign of $A$ is $(-1)^{37r+1}$.

For either interval $[u,v]=[2,3]$ or $[3,4]$, define
$$
 I_{u,v}=L_d\int_u^v F(x)x^{-N-1}\,dx.
$$
We have $I_{u,v}=L_d A\ln(v/u)+z_{u,v}$ for some integer $z_{u,v}$. For a coefficient at exponent $j\ne N$, the power integral divides by $j-N$ with $0<|j-N|\le d$. For $j<N$ we also need the coefficient to be divisible by $12^{N-j}$, since all endpoints divide 12. Indeed the integer polynomial $P(12X)$ has all coefficients divisible by $12^{34}$. The five powered factors contribute at least $18,0,34,12,4$ powers of two, and $0,26,0,6,2$ powers of three. Thus $12^N$ divides every coefficient of $F(12X)$ as required.

The combination $I=(n-2s)I_{2,3}+(n-s)I_{3,4}$ has sign $(-1)^{17r}$ by evaluating the factors on each open interval away from their finitely many roots. This opposes the sign of $A$. Therefore $I-L_d A\lambda$ is a nonzero integer.

For clarity, the numerical bounds used here are
$$
 \ln L_d\le1.007d,\qquad
 \sup_{2\le x\le4}\frac{|P(x)|}{x^{34}}<34\cdot10^{-25},\qquad
 \frac{|P(-13/5)|}{(13/5)^{34}}<\exp(139-37\cdot1.007).
$$
For the first one $d\ge6200$. The checker handles $6200\le d<20000$ by summing upper bounds for $\ln p$ at every prime power. Above this, $\ln L_d=\psi(d)$ and [Broadbent, Kadiri, Lumley, Ng and Wilk, Corollary 15.1, (A.30), p. 25](https://arxiv.org/pdf/2002.11068) with $b=\ln 20000$ give relative error bounded by $\max(0.94/\sqrt{20000},1.93378\cdot10^{-8})<0.007$. For the supremum the checker encloses each linear and quadratic factor on intervals of width $2^{-16}$ using the endpoints and, for the quadratic, its vertex.

Since $|x-3|\le1$ and $\int_2^4 dx/x<1$, these bounds give
$$
 |I|< n\exp(1.007-16.77r)<1/2.
$$
Evaluating the alternating coefficients at $-13/5$ gives $L_d|A|\le L_d|F(-13/5)|/(13/5)^N<\exp(139r+3)$. Consequently
$$
 \lambda>\exp(-139r-4)>n^{-8.35}.
$$
The last inequality uses $r<(\ln n+2)/16.77+1$ and $\ln n>2838$.

## 2. Packing actual and homogeneous heights

For a positive integer cycle the product of the step ratios gives
$$
 0<\lambda=\sum_{i:x_i\,{\rm odd}}\ln(1+1/(3x_i))<n/(3m).
$$
Thus $m<3n^A$ with $A=9.35$. We prove the two range bounds whenever $m<3n^A$ and the parameters $A,H$ pass the final numerical check. We take $H<4$ throughout. The counting uses the angular averaging idea of [Cycle spread](Cycle-spread.md), with a separate estimate for the exact homogeneous prefix heights.

Suppose either range ratio is at most $H$. Write $p=\log_3 2$, $\beta=\log_3 H-1$, $Y=\log_2 n$ and $\ell=\lceil AY\rceil+6$. All states are below $2^\ell$. For actual heights this is immediate. In the homogeneous case $1/H\le Q_i\le H$ since $Q_0=1$. The exact identity
$$
 x_j=Q_j x_0+\frac13\sum_{0\le i<j:\,x_i\,{\rm odd}}Q_j/Q_i
$$
shows $m\ge x_0/H$ and $x_j\le H^2m+Hn/3<64 n^A$. It follows that all the length-$\ell$ words at the $M=n-\ell$ starts from $0$ through $n-1-\ell$ are distinct. Equal parities would force initial differences divisible by $2^\ell$ by subtracting the affine equations.

Let $u_i$ equal $\log_3(x_i/m)$ for the first case and $\log_3(Q_i/\min_{j<n}Q_j)$ for the second. In both cases $0\le u_i\le1+\beta$. For $0\le t\le\ell$,
$$
 u_{i+t}=u_i+S_{i+t}-S_i-tp+\epsilon_{i,t}.
$$
The homogeneous errors vanish. In the actual case, $n$ distinct positive integers in the range $[m,Hm]$ imply $m\ge n/4$, giving $0\le\epsilon_{i,t}\le4\ell/(3n\ln3)<\eta=10^{-6}$. Thus
$$
 y_{i,t}=u_i+\eta+S_{i+t}-S_i-tp\in[0,1+\beta+\eta].
$$

Set $\theta_i=\{u_i+\eta\}$. At time $t$ the fractional part of $y_{i,t}$ is $\{\theta_i-tp\}$. There are two allowed integer parts only if this fraction is in $[0,\beta+\eta]$. Let $D_i$ count those times including $t=0$. Partition the circle at $\{tp\}$ and $\{tp+\beta+\eta\}$, $0\le t\le\ell$, keeping singleton cuts. On each of at most $4(\ell+1)$ pieces, the double positions and all values $\lfloor\theta_i-tp\rfloor$ are fixed. Choosing the allowed integer part at each time determines the whole word by consecutive differences, even when $u_i+\eta$ exceeds 1. Hence each piece allows at most $2^{D_i}$ words. Distinctness gives
$$
 \sum_{i<M}2^{-D_i}\le4(\ell+1).
$$

For either phase sequence, among the $n$ starts every arc of length $a$ contains at most $n(a+10^{-6})$ phases. Take the coprime $b=10590737$, $q=16785921$ with $|p-b/q|<1/q^2$. In the homogeneous case extend $\theta_i$ by its rotation law after index $n-1$. In the actual case extend cyclically. Each block of $q$ consecutive phases stays within $1/q+4q/(3n\ln3)$ of a translated uniform grid. Enlarging the arc at each end and allowing two endpoints costs at most $4/q+8q/(3n\ln3)$ in proportion. Partition into disjoint full blocks, allowing a final remainder costing at most $q/n$. The combined error is smaller than $10^{-6}$.

It follows that $\sum_{i<M}D_i\le(\ell+1)n(\beta+2\cdot10^{-6})$. Since $M/n>1-10^{-8}$, Jensen's inequality yields
$$
 Y\le0.001+\log_2(4(AY+8))+(AY+8)(\beta+5\cdot10^{-6}).
$$
The right side divided by $Y$ decreases for $Y\ge4096$. At $4096$ it is strictly less than one by the certificate, a contradiction.

## 3. Two optional substitutions

The same calculation applies to the following input choices. Each row is independent.

| Source for the gap | $A$ | Both range ratios exceed |
|---|---:|---:|
| Section 1 | 9.35 | 3.372 |
| [Sadeghi, Ma and Pasumarthi, Theorem 1.2](https://hexagonmath.org/pdf/2612.01142v1) | 5.235 | 3.697 |
| [Explicit all-height bounds, Theorem 1.6](https://aixiv.online/pdf/2612.00003) | 5.054323765 | 3.724 |

The last two lines are conditional on the stated results of those preprints, which we have not independently verified. The second uses $K=s,L=n-s$ and $\exp(4.235\cdot0.46057)<9$ when $s\ge2$. The third uses $k=n,m=s$ in the source's notation and $\ln(4/3)>1/9$. Both imply $m<3n^A$ in our notation. If $s\le1$ the elementary gap is already sufficient.

All three rows concern lengths above $2^{4096}$. Combining the first row with [the finite-band result](Finite-band.md), under its separate verification premise, rules out integral closure at **every** length for first-contraction words with $s>0$ and proper prefix ceiling 3.372 except the trivial 10. Such a word cannot be a nontrivial power because a contracting root would already contract at an earlier prefix. Under either corresponding preprint premise the ceiling can be replaced by the number in that row.
