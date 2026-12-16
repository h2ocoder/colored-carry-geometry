# A stronger count of pairs with the same future

Use the notation of the [phase-cell proof](Cycle-phase-pair.md),
§3. A phase interval contains $Z$ visits to block boundaries.
Each visit supplies a past $r$, a middle word $v$, and a
future $w$. There are $R,V,W$ possible words in these three
pieces before any arithmetic restrictions. Write $A_r,B_r$
for the counts of length-two and length-three blocks in $r$.
Thus $R=2^{A_r}3^{B_r}$.

For two pasts $r,r'$ assign a factor of one at each agreeing
block and a factor of $k$ at each differing block with $k$
possible symbols. Let $\omega(r,r')$ be their product. The
[backward count](Cycle-four-band.md), §3, bounds the sum of
these weights over ordered pairs of visits sharing the same
future by $V^2RUT$, including diagonal pairs. We give a
stronger lower bound using only the sets of pasts in each
future class.

## 1. One block

Let $K$ be the $k$ by $k$ matrix with diagonal entries one
and off-diagonal entries $k$, for $k=2,3$. For nonnegative
vectors $x,y$ let $F(x)=(\sum_i x_i^{2/3})^{3/2}$. Then

$$
 x^\mathsf{T} K y\ \ge\ c_k F(x)F(y),\qquad
 c_2=3/4,\quad c_3=7/9 .                                      \tag{1}
$$

Zero vectors are immediate. To reduce the other cases to
$x=y$, normalize the vectors separately to coordinate sum
one. Then
$$
 x^\mathsf{T} K y
 = k-(k-1)\sum_i x_i y_i
 \ge \tfrac12(x^\mathsf{T}Kx+y^\mathsf{T}Ky)
 \ge \sqrt{(x^\mathsf{T}Kx)(y^\mathsf{T}Ky)} .
$$
Homogeneity removes the normalization.

For the diagonal inequality put $x_i=z_i^3$, $z_i\ge0$.
We must show
$$
 G(z)= k\left(\sum_i z_i^3\right)^2-(k-1)\sum_i z_i^6
 \ \ge\ c_k\left(\sum_i z_i^2\right)^3.
$$
Minimize $G$ on the nonnegative unit sphere. Every minimizer
has positive coordinates. Changing a zero coordinate to
$\epsilon>0$ and then normalizing would change $G$ to
$(G+O(\epsilon^3))/(1+\epsilon^2)^3<G$ since $G>0$.
Writing $S=\sum_i z_i^3$, the multiplier equations give
$kSz_i-(k-1)z_i^4$ constant across $i$. Strict concavity
on the positive axis gives at most two distinct coordinates.
Up to rescaling and permutation, it remains to test $(t,1)$
and $(t,1,1)$ respectively. The factorizations are

$$
 \begin{aligned}
 4G(t,1)-3(t^2+1)^3
   &=(t-1)^4(t^2+4t+1),\\
 9G(t,1,1)-7(t^2+2)^3
   &=2(t-1)^2(t-2)^2(t^2+6t+2).
 \end{aligned}
$$

This proves (1). Constant vectors attain equality, so
neither constant can be increased.

## 2. Many blocks

For any two nonnegative arrays $x,y$ indexed by past words,

$$
 \sum_{r,r'}x_r y_{r'}\omega(r,r')
 \ \ge\ (3/4)^{A_r}(7/9)^{B_r} F(x)F(y).                     \tag{2}
$$

Indeed slice both arrays by their first symbol $i$. Apply
the bound for the remaining blocks to each pair of slices,
then apply (1) to the vectors of slice values $F(x_i)$ and
$F(y_i)$. The resulting factor on the first array is
$F((F(x_i))_i)=F(x)$, and likewise for the second. This
proves (2) by induction, including the case of an empty
past with a single empty word.

## 3. The phase interval bound

Suppose the separation test of the phase-cell proof holds.
For each fixed future word $w$, the $n_w$ visits in this
class all have different pasts. Take both arrays in (2)
to be the indicator of these pasts. Their contribution is
at least $(3/4)^{A_r}(7/9)^{B_r} n_w^3$. By convexity
$\sum_w n_w^3\ge Z^3/W^2$, including unused futures.
Comparing with the backward count gives

$$
 \boxed{\displaystyle
 Z^3\le W^2V^2(8/3)^{A_r}(27/7)^{B_r}UT .}                  \tag{3}
$$

This replaces the entropy estimate without changing the
separation test, the ceiling formulas or the multiplicity
bounds $U,T$. If separation is weakened to at most $h$
visits per fixed pair $(r,w)$, the right side of (3)
may instead be multiplied by $h$. Use the actual counts
$x_r=y_r\le h$ in one future class and
$\sum_r x_r^{2/3}\ge h^{-1/3}n_w$ in (2).
