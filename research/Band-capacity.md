# How many distinct starts can fit a moving interval?

Work with the shortened positive map $2x_{i+1}=3^{a_i}x_i+a_i$ and $a_i=x_i\bmod2$. This extends the counting approach in [Two-sided-shell-packing.md](Two-sided-shell-packing.md). The interval may be fitted separately at every start. There is also a version with an explicit cost for moving it. All conclusions are restrictions on distinct segments.

## A window bound

Let $3\le W\le6$, $0\le\delta\le1/10$, $0<z\le1$. Put
$$
 p=\log_3 2,\quad \alpha=1-p,\quad \tau=\log_2 3,\quad b=\log_3 W-1,
$$
$$
 h(W)=b-(2-\tau)\max(0,b-\alpha),\qquad
 P(z,\delta)=\log_2(1+z+z^2)-\delta\log_2 z.
$$

Let $E_m$ be the set of positive integers $x_0\le 2^m$ for which some interval $[L,WL]$ contains $x_0$ and all but at most $\lfloor\delta m\rfloor$ of $x_1,\ldots,x_m$. Then
$$
 \#E_m \le 2^{(h(W)+P(z,\delta)+o(1))m}. \tag{1}
$$
For zero misses one can let $z$ tend to zero after taking the limit superior.

**Controlling the additive correction.** Write $S_j=\sum_{i<j}a_i$ and fix any sufficiently small $\epsilon>0$. Set aside starts at most $2^{(\delta+\epsilon)m}$. In any remaining qualifying window every value is at least $2^{\epsilon m}/W$. Indeed, at a hit the height is at least $x_0/W$, and every intervening miss costs at most a factor of two. Consequently
$$
 \widehat x_j=x_0 3^{S_j}/2^j,\qquad
 1\le x_j/\widehat x_j=\prod_{i<j}(1+1/(3x_i))^{a_i}
 \le B=(1+(W/3)2^{-\epsilon m})^m=1+o(1).
$$
Mark a position good when $\widehat x_j$ belongs to $[L/B,WL]$. Every actual hit is good. Position zero is good. There are at most $\delta m$ bad positions. The mask refers to these multiplicative heights in the enlarged interval.

**Counting possible levels at good positions.** Write $w=\log_3(WB)=1+b'$ and $\xi=\log_3(Bx_0/L)\in[0,w]$. Good positions have
$$
 y_j=\xi+S_j-pj\in[0,w].
$$
For large $m$, $w<2$. As $\xi$ varies, the allowed integer sets for $S_j$ change only at $pj-l$ or $w+pj-l$ for integers $l$. Split into at most $8m+3$ cells including individual cut points. In each cell use any one representative. The sets at all $1\le j\le m$ stay fixed.

The unrestricted integer levels for a good position have two options precisely when $\phi_j=\{\xi-pj\}\in[0,b']$. Otherwise there is one. The number of double positions is $(b+o(1))m$ uniformly in $\xi$. This follows from irrational rotation. For any fixed nonzero integer frequency $l$, the geometric sum of exponentials has magnitude at most $2/|1-e^{2\pi i lp}|$ independent of the shift. Squeeze fixed arc indicators by continuous functions and use trigonometric approximation. The varying endpoints converge, so a second squeeze handles them.

When $j<m$ and $0\le\phi_j\le b'-\alpha$, both positions $j,j+1$ are double. These pairs are disjoint for large $m$ since $b'<2\alpha$ and $\phi_{j+1}=\phi_j+\alpha$. The lower level at $j$ cannot lead to the upper level at $j+1$, since the greatest possible increase is $\alpha$. Thus there are at most three assignments per pair, including when one or both members are missing. The number of pairs is $(\max(0,b-\alpha)+o(1))m$. For any mask the number of good-level assignments is bounded by $2^{(h(W)+o(1))m}$.

**The cost of a bad run.** Given a previous height in $[0,w]$, at least one of $y-p$ and $y+\alpha$ stays inside, since $w\ge1$. Conditional on a bad next position there is at most one exit. This forced choice concerns the comparison heights. At a good next position its assigned $S_j$ already determines the step. Only a bad-to-bad step can have two choices. A mask with $e$ bad sites in $r$ runs therefore costs at most $2^{e-r}$. Weighting misses by $z$ gives
$$
 (1,0)\begin{pmatrix}1&z\\1&2z\end{pmatrix}^m\binom11
 \le \rho^m,\qquad
 \rho=(1+2z+\sqrt{1+4z^2})/2\le1+z+z^2.
$$
The positive right eigenvector $(1,(\rho-1)/z)$ dominates the all-ones vector. Multiply by $z^{-\delta m}$ to bound the unweighted cost. Equal parity words imply equal seeds in $[1,2^m]$, since subtracting the affine equations gives divisibility of their difference by $2^m$. The cell count costs only $2^{o(m)}$. Finally $P\ge\delta$ by considering $z\le1/2$ and $z>1/2$ separately, so letting $\epsilon$ decrease to zero accounts for the set-aside starts. This proves (1).

## A finite estimate

For $W=3$, $\delta=z=1/10$ and $m\ge256$,
$$
 \#E_m\le 2^{m/3}+256(8m+3)2^{0.483m}.
$$
Set aside $x_0\le 2^{m/3}$ and use $B=(1+2^{-7m/30})^m$. We have $B-1\le 2m2^{-7m/30}<2^{-\lceil m/8\rceil}$ by $4m<2^{13m/120}$, true at 256 and preserved thereafter. In any block of $\lceil m/8\rceil$ consecutive indices, two double positions at distance $d>0$ would give $3^a/2^d\in[1/B,B]$ for an integer $a$, necessarily nonnegative. Distinct integer powers differ by at least one, a contradiction. There are at most eight doubles. Apply the mask bound and $(111/100)^{1000}10^{100}<2^{483}$.

## Moving targets

Consider $N$ distinct consecutive inputs. Fix $A,C>0$, $m=\lceil\log_2(C N^A)\rceil$ and assume $h(W)+P(z,\delta)<1/A$. Set $I_i=[u_i,v_i]\subset (0,C N^A]$. Suppose that on every $m+1$ consecutive indices the union of the targets fits a common interval of ratio $W$. Then
$$
 \#\{i<N:x_i\notin I_i\}
 \ \ge\ \frac{\delta m}{m+1}(N-\#E_m-m)\ \ge\ \delta N-o(N).
$$
Scan from the left. Skip one index on a miss or an exceptional start. At every other complete start take the whole block of $m+1$ indices. It must have more than $\delta m$ misses from its common interval and hence at least as many individual misses. There are at most $\#E_m=o(N)$ exceptional starts, and at most $m$ indices left over. This proof allows the targets to depend on the segment.

More generally, suppose $v_i/u_i\le W_0<W$, put $\eta=\ln(W/W_0)$ and $V=\sum_{i<N-1}|\ln u_{i+1}-\ln u_i|$. Discard a selected block when its internal variation exceeds $\eta$. There are at most $V/\eta$ such blocks by disjointness. All others fit a common interval. Subtract $(m+1)V/\eta$ inside the parentheses above. In particular $V=o(N/\log N)$ preserves the asymptotic conclusion. An alternative is to allow $o(N/m)$ arbitrary jumps between stretches obeying the common-interval assumption, losing at most one block per jump.

For a quadratic cap ($A=2$) take $z=\delta$. Strict slack allows increasing $W$ slightly for the variation argument. Thus the displayed ratio may itself serve as $W_0$.

| Target ratio | Asymptotic minimum fraction outside, up to $o(1)$ | Upper bound on exponent in (1) before $o(1)$ |
| --- | ---: | ---: |
| 3 | 1/10 | 0.482753 |
| 4 | 1/27 | 0.492341 |
| 4.5 | 1/56 | 0.498761 |
| 5 | 9/1000 | 0.499375 |
| 5.5 | 1/500 | 0.496739 |
| 5.75 | 1/50000 | 0.499929 |

For example, suppose $x_i$ never repeats and $x_i/(i+1)^2$ has positive finite lower limit $c$ and finite upper limit $C'$. Then
$$
 C'/c\ge3^{1+b_*},\qquad b_*=\alpha+(p-1/2)/(\tau-1),
 \qquad 5.7544<3^{1+b_*}<5.7545 .
$$
Otherwise enclose the tail between two positive multiples of $(i+1)^2$ whose ratio is below this root of $h(W)=1/2$. Enlarge the ratio slightly to at least 3 while staying below the root. For sufficiently small positive $z=\delta$ the strict inequality holds and the variation is $O(\log N)$. A positive fraction must miss, contradicting eventual inclusion.

[Exact checks](../experiments/band_capacity.py) use rational log enclosures, all masks through length 13 and 2,418 fitted windows. For $x_0=2^m-1$ the first $m$ steps give $x_j=2^{m-j}3^j-1$. For large $m$ only two of the next $m$ values can share a ratio-three interval with the start. This family has a different seed at each length. The estimates leave open escape with large fluctuations or few polynomially low visits. They do not establish recurrence.
