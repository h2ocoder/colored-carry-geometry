# Redistributing a cost around a Collatz cycle

15 December 2026. This refinement uses the [68-step construction rule](Odd-density.md) and the same external premise, [Bařina's verification below $2^{71}$](https://pcbarina.fit.vut.cz/). It gives the following necessary condition on the shortened period $n$ and odd count $s$ of any hypothetical nontrivial primitive positive integer cycle.

$$
\boxed{0<Q=\frac{2^{71}}{n}(n\ln2-s\ln3)<0.127.}
$$

This uses the fixed floor $M=2^{71}$. For the distinct question with the actual minimum $m$ in the numerator see [the uniform bound](Uniform-phase-transfer.md).

The unique positive integer coordinates
$$
(n,s)=i(B,A)+j(D,C),
\qquad (B,A)=(10439860591,6586818670),\quad
(D,C)=(103768467013,65470613321)
$$
must satisfy **$15i<16j$**. Hence $i\le j$ below period $17B+16D=1837773102255$. The comparison with the [earlier phase test](Phase-reciprocal-budget.md) at the same verified floor counts distinct period lengths, with no assumptions on the order of the odd and even steps.

| Upper limit on $n$ | Pass $0<Q<0.15176$ | Pass $0<Q<0.128$ | Pass $0<Q<0.127$ |
|---|---:|---:|---:|
| $2^{40}$ | 34 | 30 | 30 |
| $2^{41}$ | 141 | 120 | 119 |

The last refinement excludes period 1,723,564,774,651. The smallest survivor is still 114,208,327,604. We also find that a cycle at that period would have $m<2376\cdot2^{60}$. Passing a test does not imply that a cycle exists.

## 1. What stays invariant

Use the same notation and phase calculation as [§§1–4 of the base proof](Odd-density.md). In particular $h_i=\lfloor\log_3(x_i/m)\rfloor$, $w_i=\gamma(h_i)3^{1-\theta_i}$ with $\theta_i=\{\log_3(x_i/m)\}$, $\gamma(h)=1-3^{-h}$ for $h\le3$ and $2/3$ thereafter. Write $W=\sum_i w_i$. As before $E\ge W+26J/81$ for $J$ starts in shells at least four. Here $i$ indexes cycle positions when it appears as a subscript.

Choose $k=65$, $r=1-k/(3m)$ and a function on shells with
$$
G(0)=0,\quad G(1)=2,\quad G(2)=6,\quad G(3)=10,\qquad G(h)=0\quad(h\ge4).
$$
These integers are a choice of weights. No orbit property is assumed in choosing them. Give a window the cost
$$
V_i=G(h_i)+\sum_{t=0}^{k-1}
\left(\frac{w_{i+t}}r-\frac{G(h_{i+t})}k\right).
$$
Each term is nonnegative because $10/65<2/3$ and $G(0)=0$. On the periodic extension every position occurs in exactly $k$ windows. Thus
$$
\boxed{\sum_{i=0}^{n-1}V_i=kW/r.}
$$
The redistributed part cancels exactly. This permits a smaller initial mass for the high starting shells that admit more integers per word. The subtraction in the step cost pays for that reduction. Nonnegativity lets us bound the cost on retained windows by the full sum.

## 2. Exact transfer

Use the [base proof's](Odd-density.md) 66 angular cells for $k=65$ and allowance $B_0=4(k+1)(54k+2)$ for discarded starts. Suppose $m<R M$. In a cell $[l,v)$ and shell $h\le3$ start with mass
$$
2^{-G(h)}(U_h-\lfloor U_h/3\rfloor),\qquad
U_h=1+\left\lfloor\frac{R M 3^h(3^v-3^l)}{2^k}\right\rfloor .
$$
As in the base proof, $U_h$ bounds the number of integers in one residue class modulo $2^k$ and at least one in each complete group of three consecutive lifts is ineligible. At time $t$ let $b_t=3^{\{(t-j)p\}}$, $p=\log_3 2$, with $j$ the right endpoint index of the cell. The weight at shell $h$ is bounded above by
$$
2^{-\gamma(h)b_t+G(h)/k}.
$$
Indeed $w_{i+t}/r\ge\gamma(h)b_t$ on retained paths. Use the same successor rule. The [rational checker](../experiments/cyclic_weights.py) replaces $b_t$ by $(1-10^{-36})b_t$, checks positivity of each adjusted exponent for positive heights, uses $0.693147<\ln2$, reciprocates the degree-12 partial exponential sum and rounds upward at scale $2^{256}$. It checks the following upper bounds by raising to integer powers.

| Assumed $R$ | $a$ such that $\sum_{\rm retained}2^{-V_i}<2^a$ |
|---:|---:|
| $6/5$ | 21.50 |
| $101/100$ | 21.35 |
| $2384/2048$ | 21.47 |

If $n\ge n_0>2^T$, set $b=(T-a)/k$. For $F$ retained starts the convexity argument in the base proof now uses $\sum_{\rm retained}V_i\le kW/r$ and $F\log_2(F/n)\ge-3(n-F)/2$ since $\ln2>2/3$. As $b+3/(2k)<26/81$ in all three applications, we get
$$
\frac En\ge r\left[b-\left(b+\frac3{2k}\right)\frac{B_0}{n_0}\right].
$$
The right side uses $r>1-10^{-12}$. In particular each row gives a bound on the actual $m\lambda/n$ by (1) of the base proof, where $\lambda=n\ln2-s\ln3$.

## 3. Closing the inequality and testing the first survivor

Suppose $Q\ge0.127$. Since $Q(1,1)<0.127$ and $Q$ increases in $i/j$, we must have $i>j$. By the 68-step result, $n\ge n_0=16B+15D=1723564774651>2^{40.64}$. The earlier $m\lambda/n<0.15176$ gives $m/M<0.15176/0.127<6/5$. Use $T=40.64$ in both passes.

1. With $R=6/5$ the cost estimate gives $m\lambda/n<0.128$. Hence $m/M<0.128/0.127<1.01$.
2. With $R=1.01$ the same estimate gives $m\lambda/n<0.127$, contradicting $m\ge M$ and the assumed $Q$.

Since $Q(16,15)>0.127$, this proves $15i<16j$. For $i>j$ it requires $j\ge16$ and $i\ge17$, proving the stated range.

Finally, for $(i,j)=(1,1)$ or any common multiple, [the base proof](Odd-density.md) gives $m/M<2384/2048$. Use the third row with $n_0=B+D=114208327604>2^{36.73}$ and $T=36.73$. Dividing the resulting actual-minimum bound by $Q(1,1)$ gives $m/M<2376/2048$. Thus **verification of convergence below $2376\cdot 2^{60}$ would imply period at least $217976794617$**. The only smaller surviving pair has just been covered. The [project dashboard](https://pcbarina.fit.vut.cz/) reported $2075\cdot2^{60}$ when checked on 15 December 2026. This sufficient target has not been verified here.

Run `python3 experiments/odd_density.py` followed by `python3 experiments/cyclic_weights.py`. The [recorded output](../experiments/cycle_restriction_results.txt) includes the eliminated lengths. This is a proof on paper with exact checks of its numerical inequalities. No Lean verification, literature priority or exclusion of all cycles is claimed.
