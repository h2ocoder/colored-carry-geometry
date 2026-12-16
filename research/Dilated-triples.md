# The three-term case of prime dilation

This version isolates the parity recurrence. The [four-term extension](Dilated-sums.md) improves both numerical bounds.

Let $n$ be the primitive period of a nontrivial positive integer cycle of the shortened Collatz map, $m$ its minimum, $s$ its odd count and $q=n/\gcd(n,s)$. Call a position high when $x_i>4.39m$. We obtain two necessary conditions.

* If $n>2^{4096}$, **every cyclic interval of $\lfloor q^{.995}/2\rfloor$ consecutive inputs contains a high position**, provided $q\ge2^{10^6}$. With no restriction on $q$ every such interval of length $\lfloor n^{.995}/2\rfloor$ contains a high position.
* For all $n$ the number of high positions is greater than $n^{1/200}$. Only the small-period case uses [the previous finite verification premise](Finite-band.md).

These statements impose no upper bound on the maximum. They do not rule out a cycle with more frequent visits above the threshold. The argument gives a local version of the sum obstruction. A collision of three sums on a low stretch forces a linear recurrence for the true parity bits. Reduction modulo 5 and 7 then reproduces the collision at five and seven times the original offsets. A short power-sum argument contradicts this for separated rows. [Exact checks](../experiments/dilated_triples.py) · [Output](../experiments/dilated_triples_results.txt).

## 1. Choosing the scale

Write $p=\log_3 2$, $\beta=1-p$ and $r=s/\gcd(n,s)$. The product of step ratios gives
$$
 0<p-r/q<1/(3m\ln3).
$$
Hence the rational bounds and the signed Padé estimate apply also to the **reduced** denominator. In particular, if $q\ge 2^{10^6}$ then $m<q^{5.13}/3$ by [Signed Padé, §5](Signed-pade.md). If $4096\le\log_2 q<10^6$, the [rational bound](Entropy-bridge.md) gives $m<q^{2.5}$. For $q<2^{4096}$ use the first approximation of that certificate. Its reduced denominator $y$ has 6025 bits and its error is below $2/y^2$. Since $y>4q$, the distance from $p$ to $r/q$ exceeds $1/(2qy)$. Thus $m<2^{10122}$.

Suppose $n>2^{4096}$. Use the scale $Q=q$ if $q\ge2^{10^6}$ and $Q=n$ otherwise. Put
$$
 L=\log_2 Q,\quad T=\lfloor Q^{.995}/2\rfloor,\quad B=(\log_2 m)/L.
$$
In the first case $B<5.13$. In the second $B<2.5$ because $q\le n$ and $10122<2.5\cdot4096$.

Assume that $x_0,\dots,x_{T-1}$ all lie in $[m,4.39m]$ after a rotation. Distinctness gives $m\ge T/5$. Write $Y_i=2x_i+1$, $Y_*=2m+1$, $v_i=\log_3(Y_i/Y_*)$, $b_i=x_i\bmod2$, $S_i=\sum_{j<i}b_j$. Then
$$
 2Y_{i+1}=3^{b_i}Y_i+1,\quad
 v_i=\xi_i+\rho_i,\quad \xi_i=v_0+S_i-ip,
 \quad 0\le \rho_{i+t}-\rho_i\le t/(2m\ln3),\quad \rho_0=0 .
$$
Partition $v_j$ for $0\le j\le\lfloor T/16\rfloor$ into intervals of width $2^{-30}$ in $[0,2)$. One interval $[a,a+2^{-30})$ contains a set $J$ of at least $2^{.995L-40}$ starts.

## 2. A common frame and the one-row bound

Set $\epsilon=2^{-20}$ and $W=.34655$. Whenever a group of positions $i$ satisfies
$$
 v_{i+t}=A+h_i+S_{i+t}-S_i-tp+u_{i,t},\qquad 0\le u_{i,t}<\epsilon,\quad h_i\in\mathbb Z,
$$
with $h_i$ independent of $t$ and $u_{i,t}-u_{i,0}=\rho_{i+t}-\rho_i$, use $z_t=\{A+\epsilon+t\beta\}$, $r_t=z_t-\epsilon$, $c_t=r_{t+1}-r_t+p\in\{0,1\}$. Then
$$
 e_{i,t}=v_{i+t}-r_t-u_{i,t}\in\{0,1\},
 \qquad Z_{i,t}=3^{1-e_{i,t}}Y_{i+t},
 \qquad 2 Z_{i,t+1}=3^{c_t} Z_{i,t}+3-2e_{i,t+1}.                  \tag{1}
$$
Indeed the level $e$ is integral, $-\epsilon\le r_t+u_{i,t}<1$, and $0\le v_{i+t}<1+W-\epsilon$. A digit 1 requires $z_t\le W$, called a variable time. Since $W<\beta<1/2$ no two variable times are consecutive. The input parity is $b_{i+t}=c_t+e_{i,t+1}-e_{i,t}$.

In any $\ell$ consecutive times at most $.34659\ell+10$ are variable. For the bound, use $W<\gamma=\{7425\beta\}<.34659$ and $1_{[0,\gamma)}(z)=\gamma+\{z-7425\beta\}-z$. Summation telescopes as in [Nine signs, §2](Nine-signs.md). The checker sorts the 7425 breakpoints by rational bounds and verifies that the sawtooth sum has oscillation below 10.

Take $\ell=\lceil BL\rceil+9\le BL+10$. We have $Z<30m$ and $2^\ell>90m$. The digit counts of any fixed number of at most three rows at times $1,\ldots,\ell$ determine the sum of their initial $Z$'s. Indeed (1) determines it modulo $2^\ell$ by the odd multiplier. For $i\in J$ take $A=a$, $h_i=0$ and $u_{i,t}=v_i-a+\rho_{i+t}-\rho_i$ for these times and time zero. This fits the frame because $m\ge T/5$ and $\ell\le5.13L+10$. The initial $e$ is common, so the $Z$'s are distinct. The one-row count gives
$$
 .995L-40\le .34659(BL+10)+10.
$$
For $L>4096$ this excludes $B\le 2.75$. Thus $Q=q$, $L\ge10^6$, and $T/m\le Q^{-1.755}$ for the remaining argument.

## 3. A local collision forces two dilations

Keep the frame $A=a$ on the original starts through $0\le t\le\lfloor3T/4\rfloor+2$. The same hypotheses hold by the stronger bound on $T/m$. Suppose two different unordered triples of indices in $J$, repetitions allowed, give the same initial $Z$ sum. Let $P(X)=\sum_j \sigma_j X^j$ be the polynomial of their multiplicity difference. Thus $\sum\sigma_j=0$ and $\sum |\sigma_j|\le6$.

The difference $D_t=\sum_j\sigma_j Z_{j,t}$ is even because all $Z$ are odd. From $D_0=0$, a first nonzero value would occur at a variable time, with magnitude at most three by (1), and be divisible by four because the next time is forced and $D_{t+1}$ is even. This is impossible. Hence the digit differences also vanish through $\lfloor3T/4\rfloor+1$, including time zero since the initial digit is common. Subtracting consecutive differences gives
$$
 P(E)b_t=0,\qquad 0\le t\le\lfloor3T/4\rfloor,
$$
where $E$ is the unit forward shift.

For $d=5,7$ apply $P(E)^{d-1}$ to this relation. For $0\le t\le\lfloor T/4\rfloor$ every shift used is still valid, since $t+(d-1)\deg P\le T/4+6T/16$. In the field of $d$ elements, $P(X)^d=P(X^d)$. As $|\sum_j\sigma_j b_{dj+t}|\le3<d$, the congruence lifts to an exact identity
$$
 \sum_j\sigma_j b_{dj+t}=0.                                            \tag{2}
$$
This holds for $d=1$ as well.

For each $d\in\{1,5,7\}$ use a new frame on starts $dj$, through $\lfloor T/4\rfloor+1$, by putting
$$
 A_d=v_0+d(a-v_0)-2^{-25},\qquad
 u_{dj,t}=2^{-25}+d(\xi_j-a)+\rho_{dj+t}.
$$
The integer offset $h_{dj}=S_{dj}-dS_j$ in the expression for $v_{dj+t}$ is absorbed into $e_{dj,t}$, leaving (1) unchanged. Here $-T/m\le\xi_j-a\le2^{-30}$, so $0\le u<\epsilon$. The sampled positions all lie inside the low interval. By (2) the digit difference $\sum_j\sigma_j e_{dj,t}$ is constant. It vanishes at a forced time among 0 and 1. Thus (1) and the size bound in §2 give $\sum_j\sigma_j Z_{dj,0}=0$ in each new frame.

Write $w_j=3^{\xi_j-a}$. Factoring a common positive constant out of the last identity gives
$$
 \sum_j\sigma_j w_j^d 3^{\rho_{dj}}=0,
 \qquad
 \left|\sum_j\sigma_j w_j^d\right|\le 100T/m
 \quad(d=1,5,7),                                                       \tag{3}
$$
since $|w_j-1|<2^{-28}$, $\rho_{dj}\ln3\le T/(2m)$ and $e^x-1\le2x$ for $0\le x\le1/2$.

## 4. Power sums separate the rows

For either triple let $y_j=w_j-1$, and let $F=(F_1,F_2,F_3)$ be the elementary symmetric functions of its three $y$ values with multiplicity. Write $M_d(F)=\sum_j(1+y_j)^d$ over that triple. Newton's identities express these as polynomials, with linear part for $(M_1,M_5,M_7)$ given by
$$
 A=\begin{pmatrix}1&0&0\\5&-20&30\\7&-42&105\end{pmatrix}.
$$
Its inverse has maximum absolute row sum 1. The coefficient absolute sum of each polynomial is at most 1488, and its total degree is at most seven. The checker obtains both by $P_k=F_1P_{k-1}-F_2P_{k-2}+F_3P_{k-3}$ for the sums of $y^k$ starting at $P_0=3,P_1=F_1,P_2=F_1^2-2F_2$.

The two triples have $\|F\|_\infty,\|F'\|_\infty<2^{-26}$. By telescoping each monomial of degree at least two, the difference of nonlinear parts is at most $7\cdot1488\cdot2^{-26}\|F-F'\|_\infty<\|F-F'\|_\infty/2$. Equation (3) therefore gives $\|F-F'\|_\infty\le200T/m$. At any root $y$ of $x^3-F_1x^2+F_2x-F_3$, the polynomial for $F'$ has absolute value at most $600T/m$. Hence $y$ is within $(600T/m)^{1/3}$ of a root in the other triple. The same conclusion holds after cancelling any common rows, by padding both residual lists with identical copies of a row from one of them.

Distinct indices in $J$ have $|\xi_i-\xi_j|\ge 1/(2Q)$. Indeed the offsets with $p$ replaced by $r/q$ differ by at least $1/q$ by coprimality, and the change of the difference is at most $T/(3m)<1/(2q)$. Retain a subset separated in $\xi$ by $H=2^{10}(T/m)^{1/3}$, greedily taking the leftmost remaining point. Each choice removes at most $1+2QH$ points. The retained $w$ values are separated by at least $H/2$ by the mean value theorem.

Thus on the retained rows all unordered triples have distinct sums. If cancellation left distinct disjoint lists, pad with a fixed row of the first list and apply the root comparison to an unpadded root of the second. Its distance from the first list is at least $H/2>(600T/m)^{1/3}$. The number $R$ of retained rows satisfies
$$
 \log_2 R\ge
 \min\left\{.995L,\left(\frac{B-.995}{3}-.005\right)L\right\}-52,
$$
using $1+2QH\le2^{12}\max(1,Q^{1+(.995-B)/3})$.

## 5. The contradiction

Index each retained row by its vector of digits in the $V\le.34659(BL+10)+10$ variable positions of the original $\ell$-step window. The sums of three such vectors identify the unordered triples because they determine the initial normalized sum. Thus three independent uniform row draws have vector sum with collision probability at most $6/R^3$.

This probability is at least $(20/64)^V$. Indeed it equals the integral over the $V$-torus of the sixth power of the modulus of the row measure's Fourier transform, by expanding and using orthogonality. It is convex in the row measure because $z\mapsto |z|^6$ is convex and the Fourier transform is linear. Complementing a coordinate preserves equality of two triple sums. Averaging over all coordinate complements can only decrease the probability and gives the uniform cube, for which each coordinate contributes $\sum_{i=0}^3\binom3i^2/64=20/64$.

Consequently
$$
 \min(2.985,B-1.010)L-159
 \le 3\log_2 R-\log_2 6
 \le \log_2(64/20) V
 \le 1.67808\big(.34659(BL+10)+10\big).
$$
At $L=10^6$ each affine branch on the left exceeds the right side by more than 1100 bits throughout $2.75\le B\le5.13$, with increasing margin for larger $L$. This contradiction proves the claimed interval bound.

For $n>2^{4096}$ each high input belongs to exactly $T$ of the $n$ cyclic intervals of length $T$. The high count is at least $n/T\ge 2n^{.005}$. For $n\le2^{4096}$, [Finite band](Finite-band.md) gives $n>2^{36}$ and more than $n/10000>n^{.005}$ visits above $5.251m$ on the stated verification premise.

To reproduce the numerical comparisons run `python3 experiments/dilated_triples.py` alongside [signed_pade.py](../experiments/signed_pade.py). The finite, rational and logarithmic estimates have their own checkers. The [Lean file](../lean/ColoredCarry/OrderedSums.lean) checks the local arithmetic, prime shift identity and lifting. The full argument is a paper proof.
