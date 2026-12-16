# Two-term collisions and the factor 3

This supplements the [three-term barrier](Three-sum-barrier.md) in the same notation. For pairs of rows, if the phase width satisfies $W< p=\log_3 2$, a difference starting and ending at zero forces the counts to match at every variable position after the starting time. At $W=p$ even this implication fails. The corresponding geometric scale is $3^{1+p}=6$. It is the **phase** bound, including the room needed for alignment, that enters this test.

## 1. A backward test

For two rows per side write $D$ for the difference of sums of $Z$ (right minus left) and $\delta$ for the difference of level counts (left minus right). Suppose $D_l=D_r=0$. Every variable time $t$ has $z_t\le W<p$, hence the very next multiplier bit $c_t$ equals 1. Before the next variable time $t+d$, the count corrections vanish. Thus
$$
 D_{t+d}=3^k D_t/2^d+\delta_{t+d},\qquad k\ge1.
$$
If $D_{t+d}=0$, then $3\mid\delta_{t+d}$. Since $|\delta_{t+d}|\le2$, both $\delta_{t+d}$ and $D_t$ are zero. The last variable position at or before $r$ has zero difference by running back through the forced steps. This proves the assertion by induction for all but possibly the first variable position. The starting value $D_l=0$ gives zero correction at the first variable time strictly after $l$ as well. An exposed minimum after the start would give a lone correction and is therefore impossible.

There is no assumption on how long the gaps are. It is the *first* multiplier in each gap that supplies the required factor of 3.

## 2. An exact failure at the boundary

Choose $z_t=\{t\beta\}$, $\beta=1-p$, and assign levels to four rows as follows. All unlisted positions have level zero. The counts and normalized differences follow by the same update used for triples.

| Time | Left levels | Right levels | $D_t$ |
|---:|:---:|:---:|---:|
| $-5$ | 11 | 00 | 2 |
| $-4$ | 10 | 00 | 4 |
| $-3$ | 00 | 00 | 6 |
| $-2$ | 00 | 10 | 2 |
| $-1$ | 00 | 10 | 2 |
| $0$ | 10 | 11 | 0 |

At time $-1$ we have $z_{-1}=p$, so the step into the exposed minimum has multiplier bit zero. The backward factor of 3 disappears exactly here.

For a small example, start at time $-6$ from the left pair $49171,60673$ and the right pair $53278,56566$. The initial sums are both $109844$. Seven steps later the pairs are $31117,38396$ and $33716,35797$, both summing to $69513$. The actual minimum is $25597$ at time zero on the second left row. The maximum is $134864$. All 32 visited inputs are distinct and coprime to 3. These six columns of levels are a local comparison frame. No assertion is made that the rows are rotations of a common cycle.

For arbitrarily much zero-level padding use the balanced integer lift of the [three-term construction](Three-sum-barrier.md), now with slopes $(0,3,1,2)$. All four rows have the same number of odd steps since the endpoint levels vanish. The two pair sums match at both ends. As the common multiple tends to infinity the unique largest leading coefficient occurs on the first right row at time $-1$. On that row $x_{-1}=2x_0$, and $Z_0=2x_0+1$ is strictly below $3(2m+1)$, where $m$ is the second left row at time zero. Thus $x_0\le3m$, with equality excluded by coprimality to 3. Consequently the overall ratio approaches 6 from below. This is consistent with §1 because the phase comparison uses $W=p$.

[Exact integer construction](../experiments/two_sum_barrier.py) · [Output](../experiments/two_sum_barrier_results.txt). Run with assertions enabled alongside the three-term checker.
