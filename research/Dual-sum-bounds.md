# How long until both carries cover all residues?

This strengthens [the elementary construction](Dual-sum.md), which gives the sharp height threshold and defines $k,s,H,m$ and the independent swap vectors. Here $m>1$ is coprime to 6. We use fair independent choices at the selected swap sites only. The probability space consists of prescribed words, with no randomness assumption on actual Collatz trajectories.

**Claim.** For fixed $H>3$, length $k\ge C_H\log(2m)\log\log(3m)$ suffices for every pair of carries modulo $m$ to occur, provided $k=1+\lfloor s\log_2 3\rfloor$. At $H=9/2$, $k\ge114{,}208{,}327{,}604$ suffices simultaneously as a length bound for all $m\le10^{7100}$ coprime to 6. The word may depend on the modulus and the target pair.

The proof estimates a sum of Fourier coefficients using integer errors in a short recurrence. [Earlier work on the single forward carry](Window-prime-cancellation.md) uses a different fixed-count distribution. Here both carries are retained, even in a thin family of words.

## 1. A recurrence on one window

Use $L$ consecutive eligible swaps, numbered $0,\ldots,L-1$ in their order of appearance. Write their changes as $v_j=(u_j,v'_j)$. Both coordinates are units modulo $m$. Between consecutive swaps the ratios of the coordinates are $r_j$ and $1/r_j$, where $r_j=a_j/b_j=2^{d_j}/3^{t_j}$, $d_j\ge2$ and $1\le t_j<d_j$. Indeed the sites begin with 01, and their separations are bounded in terms of $H$ by the bounded return times in the elementary construction. The possible ratios thus form a fixed finite set.

For a character $\xi=(x,y)\bmod m$, let $z_j$ be the unique integer in $(-m/2,m/2)$ representing $xu_j+yv'_j$. For three successive positions with ratios $r,t$ put
$$
(c_0,c_1,c_2)=
(t-t^{-1},-(rt-(rt)^{-1}),r-r^{-1})
$$
and clear the denominators by a common factor supported on 2 and 3. The row annihilates both $(1,r,rt)$ and $(1,r^{-1},(rt)^{-1})$. Thus
$$
e_j=(c_0 z_j+c_1 z_{j+1}+c_2 z_{j+2})/m
$$
is an integer. For $E=3\max(c_0^2+c_1^2+c_2^2)$, Cauchy–Schwarz and the at most three occurrences of each $z_j$ give
$$
\sum e_j^2\le E\sum(z_j/m)^2.
$$

**Injectivity.** For $L$ sufficiently large of order $\log(2m)$, the error vector identifies the character. Suppose two characters give the same errors. The ordinary integer differences $h_j=z_j-\tilde z_j$ have magnitude less than $m$ and solve the homogeneous recurrence over the rationals. Since $r_j\ne1$, there is a unique decomposition
$$
h_j=P_j+Q_j,\qquad P_{j+1}=r_jP_j,\quad Q_{j+1}=Q_j/r_j.
$$
In fact the first two values specify $P_0,Q_0$ uniquely. The two resulting sequences solve the recurrence and the last coefficient of every row is nonzero. For an adjacent pair with $r_j=a/b$,
$$
P_j=\frac{ab h_{j+1}-b^2 h_j}{a^2-b^2},\qquad
Q_j=\frac{a^2 h_j-ab h_{j+1}}{a^2-b^2}.
$$
Both denominators here are coprime to six. The numerator magnitudes are below $C m$ for a constant depending only on $H$. From 0 to $L-2$ the cumulative ratio is $2^u/3^v$ with $u\ge2(L-2)$ and $v\ge L-2$. By the coprime denominators at $L-2$, $3^v$ divides the displayed numerator of $P_0$ and $2^u$ divides the numerator of $Q_0$. Hence $3^{L-2}>Cm$ forces both zero. All the phases agree, and the generating triples from the elementary proof occur in every sufficiently long window. Therefore the characters agree. This reasoning never divides modulo $m$ by $a^2-b^2$.

## 2. From a window to the whole distribution

For this window the magnitude $F(\xi)$ of the Fourier coefficient of the random sum of swaps is $\prod_j|\cos(\pi z_j/m)|$. This follows by multiplying the averages of the two possible phases at each bit pair. For $|x|\le1/2$, $|\cos(\pi x)|\le\exp(-\pi^2x^2/2)$ by integrating the tangent inequality. Set $\lambda=\pi^2/(2E)$. For a positive integer $p$ the injection gives
$$
\sum_{\xi\ne0} F(\xi)^p
\le \sum_{e\in\mathbb Z^{L-2}\setminus\{0\}}\exp(-p\lambda\|e\|^2)
\le \left(1+\frac{2q}{1-q}\right)^{L-2}-1,\qquad q=\exp(-p\lambda).
$$
The zero character alone has zero errors. For $q\le1/(8L)$ the last expression is below $1/2$, since $2(L-2)/(8L-1)<1/3$ and $\exp(1/3)<3/2$.

Take $p$ disjoint successive windows of length $L$. The remaining swaps contribute magnitudes at most one, and the fixed base word contributes a phase of magnitude one. Hölder's inequality with $p$ equal exponents bounds the sum of all nonprincipal Fourier magnitudes by
$$
\sum_{\xi\ne0}\prod_{j=1}^p F_j(\xi)
\le\prod_{j=1}^p\left(\sum_{\xi\ne0}F_j(\xi)^p\right)^{1/p}<1/2.
$$
Finite Fourier inversion, equivalently summing the two coordinate geometric series for the indicator of a residue pair, now places every probability strictly between $1/(2m^2)$ and $3/(2m^2)$. There are at least a positive constant times $k$ eligible sites for large $k$ by bounded gaps. We need $L=O_H(\log(2m))$ and $p=O_H(\log(2L))$, proving the claim.

## 3. Exact constants for height $9/2$

Let $\alpha=\log_3 2$. The eligible sites are all zeros among the first $k-2$ bits of the base word. Their number is $\lfloor(1-\alpha)(k-2)\rfloor$. The gap between consecutive zeros is 2 or 3 because the number of zeros in the first $j$ bits is $\lfloor(1-\alpha)j\rfloor$ for $j<k$. Any 30 consecutive base bits before the last bit contain at least 11 zeros since $2^{30}<3^{19}$. Thus a run of 11 zeros spaced entirely by 3 is impossible, as a length-30 interval starting at the first of them would contain only ten. A run of three zeros spaced by 2 is impossible because $3^3<2^5$ implies any five such bits contain at most two zeros. Every window of length at least 11 therefore contains both gap types. Their two determinant factors are 7 and $-17$, so all the columns together generate both coordinates modulo every allowed $m$.

For the ratios $4/3$ and $8/9$ the following integer rows work directly. Rows may be checked on the two rational progressions before reduction modulo $m$.

| Gaps | $c_0$ | $c_1$ | $c_2$ |
|---|---:|---:|---:|
| 2, 2 | 12 | −25 | 12 |
| 2, 3 | −204 | −295 | 504 |
| 3, 2 | 504 | −295 | −204 |
| 3, 3 | 72 | −145 | 72 |

This gives $E=1{,}147{,}971$ and $C=153$. Set $L=15000$ and $p=2750000$. The [checker](../experiments/dual_sum.py) verifies the following comparisons with integers and rationals.

* $3^{14998}>153\cdot10^{7100}$, so the error map is injective.
* $p(3.14)^2/(2E)>11.8$ and $(2.7)^{11}(1+0.8+0.8^2/2+0.8^3/6)>120000=8L$, so $q<1/(8L)$.
* Already at $k=114208327604$ the elementary lower bound $\lfloor11(k-2)/30\rfloor=41{,}876{,}386{,}787$ exceeds $pL=41{,}250{,}000{,}000$.

The example length is taken from [the candidate count pairs](Drop-factor-counts.md). For $(k,s)=(114208327604,72057431991)$ positive-series logarithm bounds also give $2^{-100}<k\ln2-s\ln3<\ln2$, certifying the first-contraction count. In particular $D=3^s(\exp(k\ln2-s\ln3)-1)>3^s 2^{-100}$. This is much larger than the modulus range controlled here.

**Scope.** The quantitative conclusion is an analytic statement with checked constants. No enumeration at this huge period was attempted. It describes which pairs of residues are possible under the stated height and count restrictions. A common modulus handles any simultaneous list whose least common multiple is in range. There is no assertion that a single word works for all moduli, nor that additional requirements on integer cycles are met.
