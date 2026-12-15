# Frequent high positions without a maximum assumption

Let $n$ be the primitive period of a nontrivial positive integer cycle of the shortened Collatz map, $m$ its minimum, $s$ the odd count and $q=n/\gcd(n,s)$. Call a position high when $x_i>4.499999m$. Two necessary conditions follow.

* If $n>2^{4096}$, **every cyclic interval of $\lfloor n^{9/10}/2\rfloor$ consecutive inputs contains a high position**. For $q>2^{3600}$ the same holds at length $\lfloor q^{9/10}/2\rfloor$.
* For all $n$, **more than $n^{1/10}$ positions are high**, using [the finite verification premise](Finite-band.md) only for $n\le2^{4096}$.

These statements impose no upper bound on the maximum. They do not rule out cycles with more frequent visits above the threshold. The argument below is a paper proof with [exact checks](../experiments/dilated_sums.py) and [output](../experiments/dilated_sums_results.txt). The [Lean build and audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49645137935/job/152902375217) verify the weighted pair identity, prime dilation on a finite sumset and the integer lift in [OrderedSums.lean](../lean/ColoredCarry/OrderedSums.lean). The frame, analytic estimates, entropy and complete cycle argument remain on paper. The [open-path application](Escape-time.md) gives a separate bound in terms of the starting height.

The key question is how a collision of sums of several aligned inputs could persist on a long stretch of low states. A collision with up to three summands forces equality of the corresponding digit counts. At four summands a temporary difference can occur, but only in a pair of positions with fixed weights. Working modulo a prime $d$ then reproduces the equality at $d$ times the original offsets. Several such dilations give power sums, which recover the individual inputs to high accuracy. Finally there are too many distinguishable sums for the available digits.

## 1. Choosing the scale

Write $p=\log_3 2$, $\beta=1-p$ and $r=s/\gcd(n,s)$. The product of step ratios gives
$$
 0<p-r/q<1/(3m\ln3).
$$
The rational bounds and the signed Padé estimate therefore apply to the **reduced** denominator. If $q\ge2^{10^6}$ then $m<q^{5.13}/3$ by [Signed Padé, §5](Signed-pade.md). If $4096\le\log_2 q<10^6$, the [rational bound](Entropy-bridge.md) gives $m<q^{2.5}$. For $q<2^{4096}$ use the first approximation of that certificate. Its reduced denominator $y$ has 6025 bits and its error is below $2/y^2$. Since $y>4q$, the distance from $p$ to $r/q$ exceeds $1/(2qy)$. Thus $m<2^{6026}q$.

Suppose $n>2^{4096}$. Set $Q=q$ if $q>2^{3600}$ and $Q=n$ otherwise. Put
$$
 L=\log_2 Q,\quad T=\lfloor Q^{.9}/2\rfloor,\quad B=(\log_2 m)/L.
$$
Then $L>3600$ and $B<5.13$. For $q\le2^{3600}$ we have $B<2.39$ since $6026+3600<2.39\cdot4096$. For $2^{3600}<q<2^{4096}$ we have $B<2.68$ since $6026<1.68\cdot3600$. In particular $B>3.2$ requires $L\ge10^6$.

Assume that $x_0,\dots,x_{T-1}$ all lie in $[m,4.499999m]$ after a rotation. Distinctness gives $m\ge T/5$. Write $Y_i=2x_i+1$, $Y_*=2m+1$, $v_i=\log_3(Y_i/Y_*)$, $b_i=x_i\bmod2$, $S_i=\sum_{j<i}b_j$. Then
$$
 2Y_{i+1}=3^{b_i}Y_i+1,\qquad v_i=\xi_i+\rho_i,\qquad \xi_i=v_0+S_i-ip,
$$
$$
 0\le \rho_{i+t}-\rho_i\le t/(2m\ln3),\qquad \rho_0=0 .
$$
Partition $v_j$ for $0\le j\le\lfloor T/128\rfloor$ into intervals of width $2^{-30}$ in $[0,2)$. One interval $[a,a+2^{-30})$ contains a set $J$ of at least $2^{.9L-40}$ starts.

## 2. A common frame and the one-row bound

Take $\epsilon=2^{-23}$. Suppose a group of positions $i$ satisfies
$$
 v_{i+t}=A+h_i+S_{i+t}-S_i-tp+u_{i,t},\qquad 0\le u_{i,t}<\epsilon,\quad h_i\in\mathbb Z
$$
with $h_i$ independent of $t$ and $u_{i,t}-u_{i,0}=\rho_{i+t}-\rho_i$. Use
$$
 z_t=\{A+\epsilon+t\beta\},\qquad r_t=z_t-\epsilon,\qquad c_t=r_{t+1}-r_t+p\in\{0,1\}.
$$
Then
$$
 e_{i,t}=v_{i+t}-r_t-u_{i,t}\in\{0,1\},\qquad Z_{i,t}=3^{1-e_{i,t}}Y_{i+t},
$$
$$
 2 Z_{i,t+1}=3^{c_t} Z_{i,t}+3-2e_{i,t+1}.                            \tag{1}
$$
Indeed the level $e$ is integral, $-\epsilon\le r_t+u_{i,t}<1$, and $0\le v_{i+t}<1+\beta-\epsilon$ by the ceiling on the low stretch. The input parity equals $c_t+e_{i,t+1}-e_{i,t}$, giving (1). A digit 1 requires $z_t\in[0,\beta)$, called a variable time. At any other time the digit is forced to be zero.

In any $\ell$ consecutive times at most $.36908\ell+1$ are variable, by $\beta<.36908$ and the telescoping identity
$$
 1_{[0,\beta)}(z_t)=\beta+z_{t-1}-z_t .
$$
Set $\ell=\lceil BL\rceil+9\le BL+10$. We have odd $Z<30m$ and $2^\ell>120m$. The digit counts of any fixed number of at most four rows at times $1,\ldots,\ell$ determine the sum of their initial $Z$'s. Indeed (1) determines it modulo $2^\ell$ by the odd multiplier.

For $i\in J$ take $A=a$, $h_i=0$ and $u_{i,t}=v_i-a+\rho_{i+t}-\rho_i$ through time $\ell$. This fits the frame because $m\ge T/5$ and $\ell\le5.13L+10$. The initial $e$ is common, so the initial $Z$'s are distinct. The one-row count gives
$$
 .9L-40\le .36908(BL+10)+1 .
$$
For $L>3600$ this excludes $B\le2.39$. Thus $Q=q$ and $T/m\le Q^{-1.49}$ in the remaining argument. The same frame on $J$ now works through time $\lfloor T/2\rfloor+10$.

## 3. The only possible temporary difference

Use the following number $h$ of summands and set of dilation factors $\mathcal D$.

| Range of $B$ | $h$ | $\mathcal D$ |
|---|---:|---|
| $(2.39,3.2]$ | 2 | $1,5$ |
| $(3.2,4.3]$ | 3 | $1,5,7$ |
| $(4.3,5.13)$ | 4 | $1,29,31,37$ |

Suppose two different unordered lists of $h$ indices in $J$, repetitions allowed, give the same initial $Z$ sum. Let $\sigma_j$ be their multiplicity difference at $j$. Thus $\sum\sigma_j=0$ and $\sum|\sigma_j|\le2h$. The differences
$$
 D_t=\sum_j\sigma_j Z_{j,t},\qquad \delta_t=\sum_j\sigma_j e_{j,t}
$$
satisfy $D_0=\delta_0=0$, $D_t$ even, $|\delta_t|\le h$ and $D_t=3^{c_{t-1}}D_{t-1}/2-\delta_t$ for $t>0$.

In any frame of §2 the next variable time after one at phase $z$ is two or three steps later. In fact set $a_0=1-2\beta$. For $a_0\le z<\beta$ the next phase in $[0,\beta)$ is $z-a_0$ after two steps, and the two multiplier bits sum to one. This new phase lies below $a_0$ since $\beta<2/5$. For $0\le z<a_0$ the next variable phase is $z+3\beta-1$ after three steps, since $1/3<\beta$. Thus a gap of two always has a gap of three on each side whenever those gaps are present. Group every two variable times separated by two into a pair. All other variable times are singletons.

At variable time $t$ with gap $g$ to the next variable time we have $2^g\mid D_t$ by evenness at the end of the $g-1$ forced steps. From a zero difference a fresh nonzero $D_t=-\delta_t$ therefore requires $h=4$, gap two and $|D_t|=4$. At $t+2$ the next difference is
$$
 D_{t+2}=3D_t/4-\delta_{t+2},
$$
of magnitude at most seven and divisible by eight. Hence $D_{t+2}=0$ and $3\delta_t+4\delta_{t+2}=0$. Induction gives the following description through $\lfloor T/2\rfloor$, with ample lookahead inside the frame. For $h\le3$ all digit differences vanish. For $h=4$ their nonzero support consists of disjoint pairs with both entries nonzero and with the indicated weighted sum zero. This describes every pair meeting the stated range, including any second entry just beyond it.

## 4. Dilation preserves the weighted sums

For $d\in\mathcal D$ let $\mathcal S_d$ consist of all sums $s'=j_1+\cdots+j_d$ with $j_k\in J$, and put $\mathcal S_0=\{0\}$. The following formulas give one new frame for **all** starts $s'\in\mathcal S_d$ through time $\lfloor T/8\rfloor+5$.
$$
 A_d=v_0+d(a-v_0)-2^{-25},\qquad
 h_{s'}=S_{s'}-\sum_k S_{j_k},\qquad
 u_{s',t}=2^{-25}+\sum_k(\xi_{j_k}-a)+\rho_{s'+t}.
$$
Here $-T/m\le\xi_j-a\le2^{-30}$, so $0\le u<\epsilon$ even for $d=37$. All positions lie in the low stretch. The frame identity follows by substitution. The sum of the $S_{j_k}$ is independent of the representation of $s'$ because the sums of the $\xi_{j_k}$ differ by integers but vary by less than one. Write $e^{(d)},Z^{(d)}$ for this frame.

Fix $u\in\mathcal S_{d-1}$. Then
$$
 \sum_j\sigma_j e^{(d)}_{u+j,t}=\delta_{u+t}.                         \tag{2}
$$
Indeed the old and new digits at the same physical position differ by a constant independent of $j$. In detail, for any representation $u=\sum_{k=1}^{d-1}j_k$ the new digit minus the old is $r_{u+t}-r^{(d)}_t-2^{-25}-\sum_{k=1}^{d-1}(\xi_{j_k}-a)$, where $r^{(d)}$ is the new frame phase. We have $u+t<T/2$ throughout, by $37/128+1/8<1/2$.

For $h=4$ a nonzero pair on the right of (2) has both positions variable in the new frame, since both digit differences are nonzero. It must therefore be one of the new frame's pairs. This argument allows a change of phase cut. For $3\le t\le\lfloor T/8\rfloor$ define functions on $\mathcal S_d$ as follows.

* For $h\le3$, use $g_t(s')=e^{(d)}_{s',t}$ at every time.
* For $h=4$, use $g_t(s')=e^{(d)}_{s',t}$ at each singleton, and $g_t(s')=3e^{(d)}_{s',t}+4e^{(d)}_{s',t+2}$ at each pair start. No function is needed at the second time of a pair.

Thus for every function used and every $u\in\mathcal S_{d-1}$,
$$
 \sum_j\sigma_j g_t(u+j)=0 .
$$
For the singleton assertion, a possible partner two steps earlier or later is within the range of (2). For a pair, neither of its positions can belong to another pair.

Put $P(X)=\sum_j\sigma_jX^j$. Multiplying the last equality by $\prod_{k=1}^{d-1}\sigma_{j_k}$ with $u=\sum_{k=1}^{d-1}j_k$ and summing over all such tuples gives
$$
 \sum_{s'\in\mathcal S_d}[X^{s'}]P(X)^d\,g_t(s')=0 .
$$
For $d>1$ the chosen $d$ is prime, so $P(X)^d=P(X^d)$ modulo $d$. Hence $\sum_j\sigma_j g_t(dj)$ is divisible by $d$. Its magnitude is at most $h$ for $h\le3$ and at most $4\cdot7=28$ for $h=4$, strictly below $d$ in each case. Consequently
$$
 \sum_j\sigma_j g_t(dj)=0.                                            \tag{3}
$$
This already holds directly for $d=1$.

Choose $t_0$ among $3,4,5$ and $t_1$ among $t_0+\ell,t_0+\ell+1,t_0+\ell+2$ so that $(t_0,t_1]$ contains only whole pairs and singletons among its variable times. Indeed, a cut after time $t$ splits a pair only when $t$ is the pair start or one step later, and pair starts are at least five steps apart. The cuts can depend on $d$.

Sum (1) with coefficients $\sigma_j$ on the rows $dj$ in this frame. On unrolling from $t_0$ to $t_1$, the constant terms cancel. The digit terms from every whole pair cancel by (3) because the propagation factor between the two times is $3/4$. All other digit differences vanish. Thus $2^{t_1-t_0}$ divides $\sum_j\sigma_j Z^{(d)}_{dj,t_0}$, since the multiplier numerator is odd. The size bound gives
$$
 \sum_j\sigma_j Z^{(d)}_{dj,t_0}=0 .
$$

Write $w_j=3^{\xi_j-a}$. Factoring a common positive constant from the equality by the frame definition yields
$$
 \sum_j\sigma_j w_j^d 3^{\rho_{dj+t_0}}=0,
 \qquad
 \left|\sum_j\sigma_j w_j^d\right|\le 100T/m
 \quad(d\in\mathcal D),                                              \tag{4}
$$
since $|w_j-1|<2^{-28}$, $\rho_{dj+t_0}\ln3\le T/(2m)$ and $\exp(x)-1\le2x$ for $0\le x\le1/2$.

## 5. Power sums separate the rows

For either list let $y_j=w_j-1$ and let $F=(F_1,\ldots,F_h)$ be the elementary symmetric functions of the $h$ values $y_j$ with multiplicity. Write $M_d(F)=\sum_j(1+y_j)^d$ over that list. Newton's identities give polynomials for the vector $M=(M_d)_{d\in\mathcal D}$ in increasing order of $d$. In detail, for the power sums $P_k=\sum y_j^k$ put $P_0=h$ and for $k\ge1$ use
$$
 P_k=\sum_{i=1}^{\min(h,k-1)}(-1)^{i-1}F_iP_{k-i}
       +\begin{cases}(-1)^{k-1}kF_k& k\le h,\\0& k>h.\end{cases}
 \qquad M_d=\sum_{k=0}^d\binom dk P_k .
$$
The linear part $A$ of $M$ has entries $A_{d,i}=(-1)^{i-1}i\binom di$. For the three choices in §3, the inverse has maximum absolute row sum 1. For each coordinate of $A^{-1}M$ with coefficients $c_\nu$ indexed by the powers of $F$, the [checker](../experiments/dilated_sums.py) verifies exactly
$$
 \sum_{|\nu|\ge2}|c_\nu|\,|\nu|\, (2^{-26})^{|\nu|-1}<1/40 .
$$
The two lists have $\|F\|_\infty,\|F'\|_\infty<2^{-26}$. Telescoping the factors of each monomial, the difference of the nonlinear parts of $A^{-1}M$ is at most $\|F-F'\|_\infty/40$. Its linear part is the identity. Equation (4) therefore gives $\|F-F'\|_\infty\le200T/m$.

At any root $y$ of $x^h-F_1x^{h-1}+\cdots+(-1)^hF_h$ the polynomial for $F'$ has absolute value at most $800T/m$. Factoring the polynomial shows that $y$ is within $(800T/m)^{1/h}$ of a root in the other list. This argument uses only (4) and remains valid after cancelling common rows and padding both residual lists with identical copies of any chosen row to restore length $h$.

Distinct indices in $J$ have $|\xi_i-\xi_j|\ge 1/(2Q)$. Indeed the offsets with $p$ replaced by $r/q$ differ by at least $1/q$ by coprimality since $0<|i-j|<q=Q$. The error in their difference is at most $T/(3m)<1/(2q)$. Retain a subset separated in $\xi$ by $H=2^{10}(T/m)^{1/h}$, greedily taking the leftmost remaining point. Each choice removes at most $1+2QH$ points including itself. The retained $w$ values are separated by at least $H/2$ by the mean value theorem.

Thus on the retained rows all unordered lists of length $h$ have distinct sums of their initial $Z$'s. Otherwise cancel common rows, pad with a row of the first residual list and apply the root comparison to an unpadded root of the second. Its distance from the first list is at least $H/2>(800T/m)^{1/h}$. The number $R$ of retained rows satisfies
$$
 \log_2 R\ge
 \min\left\{.9,\frac{B-.9}{h}-.1\right\}L-52,
$$
using $1+2QH\le2^{12}\max(1,Q^{1+(.9-B)/h})$.

## 6. The contradiction

Index each retained row by its vector of digits in the $V\le.36908(BL+10)+1$ variable positions of the original $\ell$-step window. The sums of $h$ such vectors identify the unordered lists because they determine the initial normalized sum. Thus $h$ independent uniform row draws have vector sum with collision probability at most $h!/R^h$.

This probability is at least $\left(\binom{2h}{h}/4^h\right)^V$. Indeed it equals the integral over the $V$-torus of the $2h$-th power of the modulus of the row measure's Fourier transform, by expansion and orthogonality. It is convex in the row measure since $z\mapsto |z|^{2h}$ is convex and the Fourier transform is linear. Complementing a coordinate preserves equality of two sums of $h$ rows. Averaging over all coordinate complements can only decrease the probability and gives the uniform cube, for which each coordinate contributes $\sum_{i=0}^h\binom hi^2/4^h=\binom{2h}{h}/4^h$.

Consequently
$$
 \min(.9h,B-.9-.1h)L-52h-5
 \le h\log_2 R-\log_2(h!)
 \le \log_2\left(4^h/\binom{2h}{h}\right)V
 \le C_h\big(.36908(BL+10)+1\big).
$$
But the leftmost expression exceeds the rightmost one throughout each range, as follows.

| $h$ | $C_h$ | Minimum $L$ used | Excess in bits |
|---|---:|---:|---:|
| 2 | 1.41504 | 3600 | $>34$ |
| 3 | 1.67808 | $10^6$ | $>17924$ |
| 4 | 1.87072 | $10^6$ | $>30863$ |

The checker evaluates both endpoints of each $B$ range in §3 and checks increasing margin in $L$. Endpoints suffice because the difference is concave in $B$. This contradiction proves the interval bound.

For $n>2^{4096}$ each high input belongs to exactly $T$ of the $n$ cyclic intervals of length $T$. The high count is at least $n/T\ge 2n^{.1}$. For $n\le2^{4096}$, [Finite band](Finite-band.md) gives $n>2^{36}$ and more than $n/10000>n^{.1}$ visits above $5.251m$ on the stated verification premise.

To reproduce the numerical comparisons run the Python checker alongside [signed_pade.py](../experiments/signed_pade.py). The finite, rational and logarithmic estimates have their own checkers.
