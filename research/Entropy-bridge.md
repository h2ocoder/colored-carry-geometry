# A finite height bound through four million bits of period

Let $n$ be the period of a positive cycle of the shortened Collatz map, $s$ its number of odd inputs, $m$ its minimum and $L=\log_2 n$. For
$$
4096\le L\le4\cdot10^6
$$
we obtain $m<n^{5/2}$. The argument uses a short sequence of rational bounds, with no enumeration of trajectories and no prior verification of Collatz. [Checker](../experiments/entropy_cf.py) · [Output](../experiments/entropy_cf_results.txt).

## Rational bounds at successive scales

Write $p=\log_3 2$. For each row $(j,h-3,h)$ in the output, the checker produces integers $x,y,r,q$ and verifies
$$
|xq-ry|=1,\qquad 2^{h-1}\le y<2^h,\qquad
|p-x/y|<2/y^2,\qquad 2h\le 3j.
$$
The rows cover the specified range without gaps. When $j\le L\le h-3$ we have $4n\le y<n^{3/2}$. The reduced fraction $x/y$ cannot equal $s/n$. Therefore
$$
 np-s=|np-s|\ge |nx/y-s|-2n/y^2\ge1/(2y),
$$
where positivity follows from the product of cycle step ratios. Since $\ln3>1$,
$$
 1/(2y)<n\ln2-s\ln3=\sum_{i:\,x_i\text{ odd}}\ln(1+1/(3x_i))<n/(3m).
$$
This proves the height bound. The continued-fraction search only supplies candidates. All inequalities are checked independently of its success guarantees.

## Enclosing the logarithms

For $d=7,17$ define
$$
 A_d=\sum_{i\ge0}\frac{1}{(2i+1)d^{2i+1}}=\frac12\ln\frac{d+1}{d-1}.
$$
Then $p=(2A_7+A_{17})/(3A_7+2A_{17})$. Sum the first $r=2^{21}$ terms of each series. Each omitted tail is at most $d^{1-2r}/(d^2-1)<10^{-2440000}$ by a geometric series and the power test in the checker.

On a block $[j,j+r)$ use $Q=\prod_i(2i+1)$ and $P_d=\sum_i Qd^{2(j+r-1-i)}/(2i+1)$. The full initial block gives the truncated value $dP_d/(Qd^{2r})$. The eight-term leaves use exact integers. For equal half-blocks, combine by $Q=Q_L Q_R$ and $P_d=P_{d,L}Q_R d^r+P_{d,R}Q_L$. Only nonnegative additions and multiplications occur, so downward and upward decimal rounding give separate enclosures. Divide lower numerators by upper denominators and conversely, adding the tail to the upper endpoint for each series before forming the final ratio. The enclosure has integer numerators $a,b$ over denominator $D=10^{2440000}$.

At smaller scales replace $D$ by $D'=\lfloor D/2^c\rfloor$ and the numerators by $a'=\lfloor a/2^c\rfloor-1$ and $b'=\lfloor b/2^c\rfloor+1$. This still encloses $p$ because $0<a\le b<D$. The final approximation test is the integer inequality
$$
 y\max(xD'-a'y,\ b'y-xD')<2D'.
$$

## Application to an aligned cluster

Use the notation of [Ordered sums, §§2–3](Ordered-sums.md) for $L>4096$. Suppose $N\ge n/8192$ distinct starts are aligned, $M<5m$ and $W\le0.390$. Let $\ell=\lceil2.5L\rceil+12$. The initial $Z$ values are distinct and less than $2^\ell$ by the height bound. Iterating $2Z_{t+1}=3^{c_t}Z_t+3-2e_{t+1}$ shows that the variable digits through $\ell$ determine the initial $Z$ modulo $2^\ell$, because its multiplier is odd.

Put $\beta=1-p$ and $\gamma=39\beta-14\in(0.390,0.394)$. For $z_t=\{z_0+t\beta\}$, each variable time has $z_t\in[0,\gamma)$. The identity
$$
 1_{[0,\gamma)}(z_t)=\gamma+z_{t-39}-z_t
$$
gives at most $0.394\ell+39$ variable positions by telescoping. The checker verifies
$$
 0.394(2.5L+13)+39<L-13
$$
by comparing at $4096$ and checking the slope. Thus there are fewer than $n/8192$ possible digit strings, a contradiction. The height bound itself does not require alignment, primitivity or a range restriction.
