# An elementary sign choice for a symmetric Padé kernel

For integers $n>2^{4096}$ and $0\le s<n\log_3 2$, write $\lambda=n\ln 2-s\ln 3$. We prove

$$
 \lambda>n^{-4.18},\qquad n\ge 2^{10^6}\implies \lambda>n^{-4.13}.
$$

For a positive cycle of the shortened Collatz map, $s$ is the odd count and $m$ the minimum. Multiplication of the step ratios gives
$$
 0<\lambda=\sum_{i:\,x_i\ {\rm odd}}\ln(1+1/(3x_i))<n/(3m),
 \qquad \boxed{m<n^{5.18}/3}.
$$
For $n\ge 2^{10^6}$ the stronger estimate gives $m<n^{5.13}/3$. This strengthens the long-period estimate in [Padé height cap](Pade-height-cap.md). It uses no finite verification of Collatz. It only concerns positive gaps above the stated cutoff.

The symmetric kernel and the power-series scaling idea come from [Sadeghi, Ma and Pasumarthi, §§2–3](https://hexagonmath.org/pdf/2612.01142v1), who trace the kernel to Salikhov and Bouchelaghem, He, Li and Wu. Here we add one factor chosen by parity, use a single scaling by 840 and estimate the logarithm coefficient directly by positive binomial coefficients. The proof below does not assume the preprint's theorems. Its analytic number theory input is the Chebyshev estimate specified in §4. See [the exact checker](../experiments/signed_pade.py) and [output](../experiments/signed_pade_results.txt).

## 1. Two opposite signs

If $s\le n/2$, then $\lambda\ge (n/2)\ln(4/3)>1$. Otherwise $n/2<s<2n/3$ since $8<9$. In particular
$$
 \lambda=(2n-3s)\ln(4/3)+(n-2s)\ln(9/8)
$$
has a positive first coefficient and a negative second coefficient.

Put
$$
 k=\left\lceil\frac{\ln n+5}{2.814}\right\rceil,\quad
 c=\begin{cases}25 & k\text{ even},\\49 & k\text{ odd},\end{cases}
 \quad y=(x-35)^2,\quad z=1225-y=x(70-x).
$$
Define
$$
 F(x)=(y-c)\frac{\big[y(y-25)(y-49)\big]^k}{z^{2k+1}},
 \qquad J_-=\int_{35}^{40} F(x)\,dx,\quad J_+=\int_{40}^{42} F(x)\,dx .
$$
On $0<y<25$ the cubic product in brackets is positive and $y-c<0$. On $25<y<49$ the product is negative and $y-c$ has sign $(-1)^k$. Thus $J_-<0<J_+$.

## 2. A common integer denominator

Write $d=2k+1$, $L_d=\operatorname{lcm}(1,\ldots,d)$ and $T=70\cdot 2^k L_d$. By symmetry and partial fractions,
$$
 F(x)=P(x)+\sum_{\ell=1}^{d} A_\ell\left(x^{-\ell}+(70-x)^{-\ell}\right).
$$
Here $P\in\mathbb Z[x]$ has degree at most $2k$. Indeed, dividing the numerator as an integer polynomial in $z$ by $z^d$ leaves polynomial part of degree at most $k$ in $z$, and each remaining negative power of $z$ is proper in $x$.

Set $R=(28,30,35,35,40,42)$. We have $y(y-25)(y-49)=\prod_{r\in R}(x-r)$ and $2\prod_{r\in R}r=70^2\cdot840^2$. At $x=840w$,
$$
 x^d F(x)=\frac{840^{2k}}{70\cdot2^k}
 \left((840w-35)^2-c\right)
 \frac{\prod_{r\in R}(1-(840/r)w)^k}{(1-12w)^d}.
$$
The series after the constant factor has integer coefficients. Extracting the coefficient of $w^{d-\ell}$ gives
$$
 \frac{70\cdot2^k A_\ell}{840^{\ell-1}}\in\mathbb Z .
$$
Every endpoint $35,40,42$ and its reflection in 35 divides 840. For $\ell\ge2$ integration introduces only powers $\ell-1$ of those endpoints in the denominator and a factor $\ell-1$ dividing $L_d$. Integrating the polynomial part requires denominators at most $2k+1$. The $\ell=1$ primitive is $A_1\ln(x/(70-x))$. Its log argument takes the values $1,4/3,3/2$ at the three endpoints. Therefore
$$
 T A_1\in\mathbb Z,\qquad
 T(J_--A_1\ln(4/3))\in\mathbb Z,\quad
 T(J_+-A_1\ln(9/8))\in\mathbb Z .
$$

## 3. Positive coefficient without a contour estimate

The coefficient $A_1$ is the coefficient of $x^{-1}\,dx$ in $F(x)\,dx$. Substitute $t=(y-1225)/1225$, so $x=35-35\sqrt{1+t}$ near zero. The coefficient of $t^{-1}\,dt$ is unchanged. Indeed, for $j\ne-1$, $x^j\,dx$ is an exact derivative and contributes zero, while $dx/x=dt/t$ plus a regular series. Substitution gives
$$
 A_1=\frac{[t^{2k}]}{70\cdot1225^k}
 (1+t)^{k-1/2}
 (1200+1225t)^k(1176+1225t)^k(1225-c+1225t).
$$

Each linear factor has the form $a(1+t)+(1225-a)t$ with $0<a<1225$. Distribute the product. If $j$ factors supply the second term, the remaining power of $1+t$ has exponent $3k+1/2-j$. For $0\le j\le2k$, the coefficient
$$
 \binom{3k+1/2-j}{2k-j}
$$
is positive and at most $\binom{3k+1-j}{2k-j}$ by the falling product formula. Terms with $j=2k+1$ do not contribute. This proves strict positivity by the $j=0$ term and bounds $A_1$ from above by replacing $k-1/2$ with $k$ in the extraction. That polynomial has positive coefficients. Its value at 2 divided by $2^{2k}$ bounds the requested coefficient. Hence
$$
 0<A_1\le\frac{3675-c}{70}
 \left(\frac{3675\cdot3650\cdot3626}{2450^2}\right)^k
 <53\cdot8103^k .
$$

## 4. Numerical margins

We use $\ln L_d=\psi(d)<1.0101d$ for $d\ge2000$. For $2000\le d<10000$ the checker computes each lcm as an integer and bounds its log from the bit length of its fourth power. For $d\ge10000$, [Broadbent, Kadiri, Lumley, Ng and Wilk, Corollary 15.1, (A.30)](https://arxiv.org/pdf/2002.11068) with $b=\ln 10000$ bounds the relative error by $\max(0.94/100,1.93378\cdot10^{-8})<0.0101$. We have $d\ge2000$ since $\ln n>2838$.

On $0\le y\le49$,
$$
 \frac{|y(y-25)(y-49)|}{(1225-y)^2}<0.00397448 .
$$
Indeed, the numerator of the derivative before taking the absolute value, with denominator $(1225-y)^3$, is $-y^3+3675y^2-180075y+1500625$. Its three roots lie in $(10.63479338,10.63479339)$, $(38.92081,38.92082)$ and $(1225,10000)$ by sign changes. Direct interval bounds suffice on the first two. The endpoints and $y=25$ have value zero.

Set $I=T((2n-3s)J_-+(n-2s)J_+)$. By §1 this is negative. The two coefficients have magnitude at most $n$. The total integration length is 7, $|y-c|\le49$, and $z\ge1176$. Thus
$$
 |I|\le nT\frac{7\cdot49}{1176}\,(0.00397448)^k
 < n\exp(4.1-2.814k)<1/2,\qquad
 0<TA_1<\exp(9.3+11.714k).
$$
By §2 the quantity $I-TA_1\lambda$ is an integer. Its sign is strictly negative, so $TA_1\lambda\ge1+I>1/2$. Finally
$$
 \lambda>\exp(-10-11.714k)>n^{-4.18},
$$
where the last step uses $k<(\ln n+5)/2.814+1$ and
$$
 \frac{11.714}{2.814}+\frac{10+11.714(1+5/2.814)}{2838}<4.18.
$$

The checker verifies these inequalities by exact rational arithmetic. Its separate small-order test compares the two expansions for $1\le k\le12$. The symbolic identities for all $k$ are proved above.

## 5. Sharper estimate beyond one million bits of period

When $n\ge 2^{10^6}$, choose $k=\lceil(\ln n+5)/2.832\rceil$ instead. We have $\ln n>693147$ and $d\ge488000$. Apply the same Corollary 15.1 with $b=\ln 488000$. Both $0.94/\sqrt{488000}$ and $1.93378\cdot10^{-8}$ are below $0.00135$, so $\ln L_d<1.00135d$. Also evaluate the coefficient majorant of §3 at $t=2400/1225$ instead of 2, dividing by $t^{2k}$ as before. It gives
$$
 0<A_1\le\frac{3625-c}{70}
 \left(\frac{3625\cdot3600\cdot3576}{2400^2}\right)^k
 <53\cdot(8101.875)^k .
$$
With the same integral bound $0.00397448$, these estimates give
$$
 |I|<n\exp(4.1-2.832k)<1/2,\qquad
 0<TA_1<\exp(9.3+11.6958k).
$$
The same negative integer argument now gives $\lambda>\exp(-10-11.6958k)>n^{-4.13}$ since
$$
 \frac{11.6958}{2.832}+\frac{10+11.6958(1+5/2.832)}{693147}<4.13 .
$$
Thus every positive cycle in this range satisfies $\boxed{m<n^{5.13}/3}$.
