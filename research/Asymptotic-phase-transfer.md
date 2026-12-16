# A stronger asymptotic gap from a three-state bound

For a primitive positive integer cycle of the shortened map, let $m$ be its minimum, $n$ its period, $s$ its odd count and $\lambda=n\ln2-s\ln3$. Define the mechanical extremal minimum
$$
 Q=\frac{\sum_{j=0}^{s-1}3^{s-1-j}2^{\lfloor jn/s\rfloor}}{2^n-3^s}.
$$
Along any such family with $n\to\infty$,
$$
 \boxed{\limsup m/Q\le1-0.0335\ln3<0.9632.}
$$
This improves the coefficient in [the weighted excursion note](Weighted-shell-excursions.md) using the same external logarithm bound. It does not exclude cycles with smaller relative minimum, imply an effective period cutoff or address escape.

## Inputs

[Bondareva, Luchin and Salikhov, Theorem 1, p. 18](https://www.mathnet.ru/eng/cheb619) give $|h_1\ln2+h_2\ln3+h|>H^{-4.116201}$ for integer coefficients and sufficiently large $H=\max(|h_1|,|h_2|)$. Take $(n,-s,0)$. Since $0<\lambda<s/(3m)$, eventually $m<n^A$ with $A=5.116201$.

Use the notation of [the finite phase count](Exact-phase-transfer.md), in particular
$$
 h_i=\lfloor\log_3(x_i/m)\rfloor,\quad \theta_i=\{\log_3(x_i/m)\},\quad
 c_i=3^{1-\theta_i},\quad E=\sum_{i<n} c_i(1-3^{-h_i}).
$$
By the reciprocal inequality and asymptotic uniformity of phases,
$$
 \frac{m\lambda}{n}\le\frac{2/\ln3-E/n}{12}+o(1).
$$
Section 2 of the weighted excursion note shows $Q\lambda/n\to1/(6\ln3)$. It suffices to prove $\liminf E/n\ge0.067$.

## A continuation bound

Change the local cost to $w_i=c_i\min(1-3^{-h_i},8/9)$. Write $W=\sum_i w_i$ and $J=\#\{i:h_i\ge3\}$. The unused cost gives
$$
 E\ge W+2J/27.
$$
For the ideal rotation $u\mapsto\{u-p\}$, $p=\log_3 2$, set $\beta=41/20$, $k=2000$. A nonnegative shell path has possible next heights $h-d$ and $h+1-d$, where $d=1_{u<p}$. At height 0 the path weight factor is 1, at height 1 it is $x=2^{-\beta(2/3)3^{1-u}}$, and from height 2 upwards it is $y=2^{-\beta(8/9)3^{1-u}}$.

Partition by the $k+1$ cuts $\{jp\}$, $0\le j\le k$, and append 1. At each time $t<k$ the threshold $d$ is common to the cell. If $j$ indexes its right endpoint, taking $j=0$ for 1, then $3^{1-u_t}\ge 3^{\{(t-j)p\}}$. Thus common upper factors $x,y$ are available from this endpoint.

Work backwards from terminal continuation bounds $(a,b,c)=(1,1,1)$ for heights $0,1,\ge2$. The replacement rule is
$$
 (a,b,c)\longleftarrow
 \begin{cases}
 (a,\ x(a+b),\ y(b+c))&d=1,\\
 (a+b,\ x(b+c),\ 2yc)&d=0.
 \end{cases}
$$
For $d=1$, the two successors from height 2 have total bound $b+c$ and those from higher heights have bound $2c\le b+c$. This justifies compressing all heights at least 2. The order $a\ge b\ge c$ persists since $y\le x\le1$ and $x\le1/2$ when $d=1$. Hence $a$ bounds the sum of all weighted continuations from any initial height.

The [certificate](../experiments/asymptotic_phase_transfer.py) verifies $a<2^{116}$ in every cell. It resolves all cut comparisons by a rational approximation to $p$ with error smaller than $1/(2k)$ times the reciprocal of its denominator. It evaluates the endpoint via $3^{\{Dp\}}=2^D3^{-\lfloor Dp\rfloor}$ for $D=t-j$. Round this down to multiples of $2^{-40}$, use $0.693147<\ln2$ and reciprocate a degree-20 partial exponential sum for upper factors. Round factors and continuations upward to multiples of $2^{-128}$. The order inequalities are verified at every step.

## Charging the windows

Take $\ell=\lceil A\log_2 n\rceil$. If $m<n/100$ then $E/n\ge (26/27)(1-27/100)>0.067$ by distinctness. Otherwise put $\eta=\ell/(3m)=o(1)$ and $r=1-\eta$. As in section 5 of the finite phase count, discard starts in shells $0,1,2$ within circular phase distance $\eta/\ln3$ of the $\ell+1$ cuts. This removes at most $3(\ell+1)(18\ell+2)=o(n)$ starts. On the remaining windows the ideal shell transitions are exact and actual costs dominate $r$ times the ideal costs.

Each starting cell refines the 248-step partition for large $n$. Thus at fixed shell $h\le2$ its input diameter is below $0.256m<2^\ell$. Equal parity words force equal starts there. Partition each $\ell$-window into full $k$-blocks and a final piece shorter than $k$. For each full block all its phase cuts are among those of the window, pulled back to the starting phase. Hence a common upper continuation bound applies to the entire cell. Composing these bounds and allowing $2^k$ continuations for the last piece gives, with $W_i=\sum_{j<\ell}w_{i+j}$,
$$
 \sum_{\rm retained}2^{-\beta W_i/r}
 \le 3(\ell+1)\,2^{116\lfloor\ell/k\rfloor+k}
 =2^{(0.058+o(1))\ell}.
$$
If $M=n-J-o(n)$ starts are retained, Jensen bounds the left side below by $M2^{-\beta\ell W/(rM)}$ when $M>0$. Since $M\log_2(M/n)\ge-2n$, taking logarithms gives
$$
 W\ge \rho(n-J)-o(n),\qquad
 \rho=\frac{1/A-0.058}{\beta}.
$$
This also holds for $M=0$. The certificate checks $0.067<\rho<2/27$, so $E\ge \rho n-o(n)$ as required.

The proof uses the cited theorem and earlier analytical arguments. The finite computation verifies the continuation bounds and constants. No Lean verification or claim of literature priority is made.
