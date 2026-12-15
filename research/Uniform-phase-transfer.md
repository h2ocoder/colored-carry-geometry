# A bound using the actual minimum at every period

Consider a primitive nontrivial positive integer cycle of the shortened map, with minimum $m$, period $n$, $s$ odd inputs and $\lambda=n\ln2-s\ln3$. Write $L=\log_2 n$. With the premises of [the spread bound](Cycle-spread.md),
$$
\boxed{\frac{m\lambda}{n}<0.1505.}
$$
Here $m$ is the actual minimum. The [odd density restriction](Odd-density.md) gives a smaller coefficient when one uses the fixed verified floor instead.

The table gives stronger bounds over finite period ranges. In a row use $L\ge T$, $m\le2^C n^A$ and the parameters shown. Sections 1 and 4 of the spread note justify the first four ranges and the phase discrepancy used here. The last two rows assume a quadratic bound separately.

| Applicable range | $T$ | $A$ | $C$ | $\beta$ | $E/n$ exceeds | $m\lambda/n$ below |
|---|---:|---:|---:|---:|---:|---:|
| $L\le256$ | 36 | 2 | 6 | 1 | 0.103 | 0.1432 |
| $125\le L\le256$ | 125 | 2 | 6 | 1 | 0.232 | 0.1324 |
| $256<L\le4096$ | 256 | 2 | 12 | 1 | 0.254 | 0.1306 |
| $L>4096$ | 4096 | 14.3 | 9 | 3 | 0.015 | 0.1505 |
| $L\ge125$ and $m\le n^2$ | 125 | 2 | 0 | 1 | 0.243 | 0.1315 |
| $L\ge256$ and $m\le n^2$ | 256 | 2 | 0 | 1 | 0.265 | 0.1297 |

## A bound that composes over blocks

Use the notation of [the finite phase count](Exact-phase-transfer.md), with $p=\log_3 2$, $\theta_i=\{\log_3(x_i/m)\}$, $h_i=\lfloor\log_3(x_i/m)\rfloor$, $c_i=3^{1-\theta_i}$ and $w_i=(2/3)c_i 1_{h_i>0}$. Put
$$
W=\sum_i w_i,\quad E=\sum_i c_i(1-3^{-h_i}),\quad J=\#\{i:h_i\ge3\}.
$$
We have $E\ge W+8J/27$ and $m\lambda/n<(1.8205-E/n)/12$ by §1 of the odd density proof.

At ideal phase $u$, let $d=1_{u<p}$ and $v=2^{-\beta(2/3)3^{1-u}}$. The weighted continuation from any shell is largest at zero. To see this, start with terminal values all one. If $f$ is the nonincreasing continuation bound for the next step, the new value at $h\ge1$ is
$$
v[f(h-d)+f(h+1-d)].
$$
This decreases weakly with $h$. For $d=0$, the value at zero is $f(0)+f(1)$ and is largest. For $d=1$ we have $v\le2^{-\beta}\le1/2$ since $3^{1-u}\ge3/2$. The value at zero is $f(0)\ge v[f(0)+f(1)]$. The induction also works with common upper weights capped at 1 and, for $d=1$, at $2^{-\beta}$.

For $k=248$ use the 249 angular cells and upper weights from the finite phase count. The [certificate](../experiments/uniform_phase_transfer.py) starts at shell zero and checks every prefix length $1\le t\le k$ for every cell. The total weighted mass is below $2^{ft+1.2}$ and at $t=k$ is below $2^{fk}$, where $f=0.21$ for $\beta=1$ and $f=0.024$ for $\beta=3$. The factors for $\beta=3$ are obtained by cubing the upper weights and rounding upward. The computed masses round upward too. The induction applies to paths with common upper weights before rounding the masses.

Take $\ell=\lceil AL+C\rceil$ and $D=\max(\ell,k)$. Use the partition by $\{jp\}$ for $0\le j\le D$ and append 1. Use a prefix of length $\ell\bmod k$ followed by complete blocks of $k$ steps. For the prefix this partition refines the 249 cells. For every complete block all the cuts pulled back to the initial angle are cuts of the partition as well. Thus common upper weights apply within each cell, and the largest-continuation bound multiplies over the pieces. The sum per starting shell and cell is at most $2^{f\ell+1.2}$.

## The cycle charge

If $m<n/100$ then at most $27m$ inputs are below $27m$, so $E/n\ge(26/27)(1-27/100)>0.29$. Otherwise put $\eta=\ell/(3m)$ and $r=1-\eta$. As in §5 of the finite count, discard starts in shells $0,1,2$ within circular phase distance $\eta/\ln3$ of the cuts. There are at most $B=3(D+1)(18\ell+2)$ such starts. The starting cells have width below $0.0086$, so at each fixed shell below three the input diameter is below $0.256m<2^\ell$. Equal parity words force equal starts there. The retained paths have the exact ideal shell transitions, and actual costs are at least $r$ times ideal costs.

With $W_i$ the sum of actual costs over $\ell$ inputs starting at $i$,
$$
\sum_{\rm retained}2^{-\beta W_i/r}\le3(D+1)2^{f\ell+1.2}=n2^{-\beta b\ell},
\quad b=\frac{1}{\beta}\left(\frac{L-\log_2(3(D+1))-1.2}{\ell}-f\right).
$$
If $F$ starts are retained, $F\ge n-J-B$. Jensen and $F\log_2(F/n)\ge-2(n-F)$ give
$$
E/n\ge r\big[b-(b+2/(\beta\ell))(J+B)/n\big]+8J/(27n).
$$
For $F=0$ use $W\ge0$. Since $b+2/(\beta\ell)\le(1/A-f)/\beta\le0.29<8/27$, the right side is at least $r(b-B/n)$.

For the explicit arithmetic use $v=AL+C+1$ in place of $\ell$ and $\max(v,k)$ in place of $D$ to lower-bound $b$. This lower bound increases with $L$. Indeed the ratio inside the parentheses becomes
$$
1/A-\big((C+1)/A+\log_2(3(\max(v,k)+1))+1.2\big)/v.
$$
The subtracted term decreases on both pieces by differentiation. Likewise the upper bounds for $\eta$ and $B/n$ from $v$ and $m\ge n/100$ decrease for $L\ge T\ge36$, since their positive numerator factors have total logarithmic derivative at most $2/L<\ln2$. At $T$ round $v$ up to an integer to obtain the conservative rational checks in the script, including $\eta<10^{-6}$ and $B/n<10^{-4}$. This proves the table.

Under $m\le n^2$ and $n\to\infty$, the last row has $b\to0.29$ and both error terms vanish. The phase mean tends to $2/\ln3$ by [the discrepancy estimate](Phase-reciprocal-budget.md), giving $\limsup m\lambda/n\le(2/\ln3-0.29)/12$ on such families. For a separate asymptotic result without the quadratic condition see [the three-state bound](Asymptotic-phase-transfer.md). These are paper arguments with finite arithmetic checks. They leave existence and escape open.
