# Nearly full rank is necessary for paired placements

16 December 2026 · [Exact checks](../experiments/drop_weighted_rank.py)
· [Earlier weighted windows](Drop-weighted-windows.md)

## The restriction

Use successive pairs of levels with $S$ last and placements
$(1,2)$ or $(2,1)$ encoded by $e_i=0$ or $1$. The simple counts
may change. Only integrality of the forward boundary values will
be needed. Any consecutive segment of $R+L$ pairs with starting
value $m\ge1$ gives an $R$ by $L$ integer matrix
$$
                  D_{t,i}=e_{t+i+1}-e_{t+i},
               \qquad 0\le t<R,\quad 0\le i<L .
$$
This has the same rational rank as the matrix of
$e_{t+i+1}-e_t$ by triangular column sums.

**Theorem.** For $m\le2^{59L}$, $R=5L$,
$$
 \operatorname{rank}_{\mathbb Q}D
 \ \ge\ \frac{L\log(2^L+1)}{\log(L2^L+1)}
 \ >\ L-\log_2 L\qquad(L>1).
$$
At $L=64$ this requires at least 59 of the 64 dimensions.
With $R=6L$ at this same $L$ it requires full rank. More generally
$R=O(L\log(2L))$ suffices for full rank. This strengthens the
earlier order $L/\log L$ bound with a modest increase in length.
It does not exclude arbitrary high-rank placements or apply directly
when pairs have changing left slopes.

## Two inequalities for arbitrary integer weights

By [composition](Drop-weighted-windows.md#3-a-stronger-test-for-the-paired-binary-placements)
the starts satisfy
$$
 U x_{i+1}=V x_i+71225+5760e_i,\quad
 U=8192,\quad V=59049,\quad 7<\lambda=V/U<8 .
$$
Here $x_0=m$. Write $d_i=x_{i+1}-x_i$, $f_i=e_{i+1}-e_i$.
Then
$$
 U d_{i+1}-Vd_i=5760f_i,\qquad
 6m\lambda^i<d_i<8(m+2)\lambda^i.
$$
Indeed $m\lambda^i\le x_i$ and $x_i+2\le(m+2)\lambda^i$ since
$76985<2(V-U)$. For any $H\ge1$ assume
$$
 8LH(m+2)\lambda^{L-1}<U^R,\qquad
 6m\lambda^R>LH U^{L-1}.                                   \tag{1}
$$
**No nonzero integer vector of sup norm at most $H$ is in the
kernel of $D$.** This permits exponentially large weights of both
signs. A dominance argument on the last nonzero weight no longer works.

Suppose otherwise and choose a kernel polynomial
$W(X)=\sum_{i=0}^{L-1}w_i X^i$ of least degree among such vectors.
For $Z_t=\sum_i w_i d_{t+i}$ the equations give $UZ_{t+1}=VZ_t$
for $0\le t<R$. Since $Z_R$ is integral and $U,V$ are coprime,
$U^R\mid Z_0$. The first inequality in (1) gives $Z_0=0$ and then
every $Z_t=0$ through $R$.

Now $W(\lambda)\ne0$. Otherwise by primitivity
$W=(UX-V)P$ with $P$ integral. The coefficients of $P$ have
absolute value at most $H/(V-U)$ by comparing at an index where
their magnitude is largest. Applying $W$ to $d$ at each $t<R$
gives $0=5760\sum_i P_i f_{t+i}$, where $P_i$ are the coefficients.
This puts the nonzero shorter $P$ in the same kernel, a contradiction.
The step removes the possible exceptional root exactly.

Finally there is a common real amplitude
$$
 \beta=d_0+(5760/U)\sum_{j=0}^{R+L-2} f_j\lambda^{-j-1}
$$
with $|d_i-\beta\lambda^i|\le(5760/U)/(\lambda-1)<1$ up to the
last difference. At that last index there is equality
$d_{R+L-1}=\beta\lambda^{R+L-1}$, so $\beta>6m$.
Thus $Z_R=0$ gives $\beta\lambda^R |W(\lambda)|<LH$.
Since the evaluation is nonzero its magnitude is at least
$U^{-(L-1)}$. This contradicts the second inequality of (1).
The two ends of the recurrence supply different constraints.

## Rank and finite example

For $H=2^L$ and $R=5L$ both inequalities hold. The first follows
from $m+2\le 3\cdot2^{59L}$, $\lambda<8$ and $3L<2^{2L}$ with $U=2^{13}$.
For the second use $7^5>2U$ and, to absorb $L$ for unbounded
lengths, $\lambda>36/5$ so $\lambda^5/(2U)>7/6$ and
$(7/6)^L\ge L/6$. If the rank is $r$, project onto $r$ independent
rows. The $(H+1)^L$ input vectors with coordinates in $0,\ldots,H$
must give distinct projected outputs by the kernel result. Each row
ranges over at most $LH+1$ integers. Hence
$(LH+1)^r\ge(H+1)^L$, proving the claim.

For full rank take $H=L^{L/2}$ in (1). A deficient matrix has
a nonzero integer relation among a minimal dependent set of columns.
Use signed maximal minors of independent rows on that set, bounded by
$L^{L/2}$ by Hadamard (use a unit vector for a zero column).
This contradicts the kernel result. For instance
$R=6L+L\lceil\log_2 L\rceil$ suffices by the same estimates.
At $L=64$ the checker verifies (1) directly already at $R=384$.

The checker interleaves two binary periodic streams of periods
13 and 17 on even and odd indices. Their placement word has no
repeated 64-level window in 896 levels. Yet its first differences
have an annihilator of degree 57,
$$
 \frac{(X^{26}-1)(X^{34}-1)}{(X^2-1)(X-1)} .
$$
Indeed the lcm of the two binomials annihilates the word, and
taking differences removes $X-1$. The shifted relations give
rank at most 57. Elimination modulo 101 proves the matching
lower bound already at 384 pairs. This is a prescribed schedule,
not an integer trajectory. It fails the rank test for $m\le2^{3776}$.
Other weighted tests may also exclude it.
