# Counting mismatched phases with both exterior maps

16 December 2026 · [Exact checker](../experiments/denominator_phase.py)
· [Single-gap bound](Successor-cancellation.md)
· [Equal-count blocks](Rank-cyclotomic-converse.md#5-each-block-determines-both-integer-boundaries)

Suppose a **primitive** positive rational return has $s>1$ odd
steps, $N$ halvings, $\alpha=\log_2 3<N/s<2$, and reduced
denominator $h$. Write $D=2^N-3^s$, $\Delta=N-\log_2 D$,
$g=\gcd(N,s)$. For every shift $0<\ell<s$ with
$\ell N\equiv g\bmod s$, count cyclic windows of length $\ell$
whose halving sum differs from $\lfloor\ell N/s\rfloor$.
Let $\bar k$ be the average count over these $g$ shifts.

**Theorem.** With $H=\log_2(sh)+\Delta$,
$$
 s\le \left(\frac1\alpha-\frac1{2\alpha^2}\right)\bar k^2
             +(2+1/\alpha+H)\bar k.                              \tag{1}
$$
If every exponent is at most $A$, then also
$$
 s\le \frac{\bar k^2}{2\alpha}+
        \left(2+\frac{H+A}{\alpha}\right)\bar k.                  \tag{2}
$$
Consequently any nontrivial positive integer cycle of least odd
period $s$ must have
$$
 \bar k\ge \alpha\sqrt{\frac{2s}{2\alpha-1}}-O(\log s),
 \qquad
 \bar k\ge\sqrt{2\alpha s}-O_A(\log s)
       \quad\text{under a fixed exponent cap}.
$$
Use $h=1$ and the [logarithmic estimate](Drop-reset-height.md#1-a-sharper-elementary-height-estimate)
to bound $\Delta=O(\log s)$. The coefficients of $\sqrt s$ are
greater than 1.52 and 1.78 respectively. With coprime counts this
is a constraint on a single shift. No assumption on common factors
or a decomposition into blocks enters the theorem.

## 1. A weighted count of the levels reached by mismatches

Use cumulative halving counts $A_j$, extended by $A_{j+s}=A_j+N$.
Put
$$
 e_j=A_j-\lfloor jN/s\rfloor,\quad
 f_j=e_j-\min e,\quad R=\max f,\quad
 d_j^{(\ell)}=A_{j+\ell}-A_j-\lfloor\ell N/s\rfloor .
$$
Every level $0,\ldots,R$ occurs since $f$ decreases by at most
one at a time. For any nonnegative increasing weight $w$ on
these levels, including non-strictly increasing weights,
$$
 \frac1g\sum_\ell\sum_{j:d_j^{(\ell)}\ne0} w(f_{j+\ell})
       \ \ge\ \sum_{u=0}^R w(u)-w(R).                            \tag{3}
$$
In particular $R\le\bar k$ by taking $w=1$.

To prove (3), group indices by phase $jN\bmod s$ in order
$0,g,\ldots,s-g$. Each group has $g$ members. The allowed
shifts take a source once to each member of the next group.
The discrepancy equals the target level minus the source
level, plus one on wrap. At each group after the first,
a new level seen for the first time costs its full weight
in the average, since all sources mismatch that target.
In the initial group choose one target for each distinct level
there. For any source at the wrap at most one chosen target
can match. The cost averaged over shifts therefore loses at
most $w(R)$ from the total of those chosen weights. This
accounts for every level.

## 2. Length available after an individual mismatch

Let $y_i=h x_i$ be the positive odd integer numerator at position
$i$. All $y_i$ are distinct by primitivity. The exact return sum
at $i$ gives
$$
 y_i=\frac{h\sum_{t=0}^{s-1}2^{A_{i+t}-A_i}/3^t}
             {3(2^{N-\alpha s}-1)}
          < 2^{R-f_i+H}.                                        \tag{4}
$$
Indeed $A_{i+t}-A_i\le tN/s+1+R-f_i$, and the geometric
factor $2^{t(N/s-\alpha)}$ is at most $2^{N-\alpha s}$.

Fix a shift, suppress its superscript and let $L$ be the distance
from a nonzero $d_j$ to the next nonzero discrepancy. Such positions
exist since the discrepancies sum to $g$. Write $u=f_{j+\ell}$.
If $L\ge2$ the two paths starting at $j+1,j+\ell+1$ agree in
their next $L-2$ exponents, because
$d_{i+1}-d_i=a_{i+\ell}-a_i$. On the scaled states the map
is $2^{a_i}y_{i+1}=3y_i+h$. Subtract along the common segment.

* At the beginning the nonzero difference is divisible by
  $2^{1+\text{sum of shared exponents}}$, at least $2^{L-1}$.
  Both starting levels are at least $u-1$ since the target
  decreased by at most one and the zero discrepancy makes the
  source level equal or one higher. By (4), $L\le 2+H+R-u$.
* At the end the difference is divisible by $2\cdot3^{L-2}$.
  Thus $L\le 2+(H+R)/\alpha$. With the exponent cap, the
  target level at the end is at least $u-(A-1)$ since the
  next increment raises the level by at most $A-1$.
  The source there is again no lower. Thus
  $L\le 2+(H+R-u+A-1)/\alpha$.

All bounds hold trivially for $L=1$. Combining the uncapped
bounds and relaxing the $H$ term gives
$$
  L\le 2+H+R/\alpha-
       \big(u-(1-1/\alpha)R\big)_+ .
$$
This is where the two exterior maps enter. A mismatch arriving
at a high level leaves less room for a long run of zeros.

## 3. Sum over every gap

The gaps of each shift sum to $s$. Apply (3) to the positive
part above. Its sum on the levels is at least its integral
on $[0,R]$, namely $R^2/(2\alpha^2)$, and its maximum is
$R/\alpha$. Hence
$$
 s\le \bar k(2+H+R/\alpha)-R^2/(2\alpha^2)+R/\alpha .
$$
The right hand side increases for $0\le R\le\bar k$, giving (1).
Under the cap use the last ternary bound and (3) with $w(u)=u$,
which gives a penalty at least $R(R-1)/(2\alpha)$. Again maximize
at $R=\bar k$ to get (2), rounding the linear coefficient up.

The argument also gives a lower bound on $\log_2 h$ by isolating
it in (1) or (2). No upper bound forcing $\bar k$ below either
threshold has been proved. Dense mismatches remain possible.

Run python3 experiments/denominator_phase.py from the repository root.
It checks the gap divisibilities, both local bounds, (3) for the
basis of upper tails, and the final estimates with the relaxed
rational constant $19/12<\alpha$ and $H$ rounded up. This covers
9,339 primitive words through 18 halvings up to rotation, with
13,158 tested shifts, plus three larger perturbed words.
