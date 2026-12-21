# Linear rank growth for the colors on the expanding line

21 December 2026 · [Three-site test](Recorded-windows.md) · [Integer checker](../experiments/adelic_windows.py)

The invariant line $(a,-1-a)$ in the Eisenstein lattice supplies a
nonrepeating example with an exactly known slope. Start at $y_0=m\ge1$
and set

$$
 b_i=y_i\bmod 2,\qquad 2y_{i+1}=3y_i+b_i .
$$

The [existing Lean proof](../lean/ColoredCarry/Symbolic.lean) identifies
$y_i$ as the first coordinate on this line. The two corrections are
$\omega$ and $1$, encoded here by $0$ and $1$. Every point is off the
scalar axis and the binary **nonzero-branch** code is constant one.
It is the changing *color*, not that constant code, being observed.

**Claim.** Form the matrix $A=(b_{i+j})_{0\le i<L,\ 0\le j<k}$ from
$N=L+k-1$ digits. For every fixed $m$ and every
$0<c<\log_3(3/2)$, at all sufficiently large $N$ this matrix has
full column rank over $\mathbb Q$ for $1\le k\le cN$. In particular
the rank of a balanced Hankel matrix of colors is at least
$(\log_3(3/2)-o(1))N$ by the [shift lemma](Adelic-windows.md).
The same holds for complementary colors, since replacing $b$ by
$1-b$ changes ranks by at most one, and the shift argument below
absorbs that one column.

## 1. A box of independent choices

Put $g=3/2$. Choose an integer $B\ge1$ satisfying

$$
 2^L \ge 2B(m+1)g^k,\qquad m g^L > k B\,2^{k-1}.             \tag{1}
$$

We show $A$ has no nonzero integer nullvector with entries bounded by
$B$ in absolute value. Suppose otherwise. Take such a vector of
smallest degree as a polynomial $f(X)=\sum_{j=0}^d c_j X^j$,
$d<k$. For $z_i=\sum_j c_j y_{i+j}$ the color relation gives
$2z_{i+1}=3z_i$ for $0\le i<L$. Then $2^L\mid z_0$. On the other hand
$y_j\le(m+1)g^j$, so

$$
 |z_0|\le B(m+1)\sum_{j=0}^{k-1}g^j<2B(m+1)g^k .
$$

Thus $z_i=0$ through $i=L$. Both ends of the *same* relation are
important. Put $Y=g^{-d}y_{L+d}$. Summing the correction terms backwards
gives

$$
 Y\ge y_L\ge mg^L,\qquad
 0\le g^jY-y_{L+j}\le\tfrac12\sum_{a=1}^{d-j}g^{-a}<1 .
$$

The identity $z_L=0$ implies $|f(g)|Y\le kB$. If $f(g)\ne0$ then
$|f(g)|\ge2^{-d}$ by clearing the denominator. This contradicts (1).

It remains possible that $f(g)=0$. By Gauss's lemma
$f=(2X-3)h$ with $h\in\mathbb Z[X]$. Its coefficients satisfy
$3h_j=2h_{j-1}-c_j$, starting with $h_{-1}=0$, so all are still
bounded by $B$. With $S$ the forward shift,

$$
 0=z_i=(h(S)(2S-3)y)_i=(h(S)b)_i\qquad(0\le i<L).
$$

This contradicts minimality. Neglecting this exact factor would leave
a hole even when the start is very large.

Consequently the map $v\mapsto Av$ is injective on
$\{0,\ldots,B\}^k$. If $A$ has rank $r$, some $r$ output coordinates
determine all the others, and each is integral between $0$ and $kB$.
Therefore

$$
                  (kB+1)^r\ge(B+1)^k .                        \tag{2}
$$

## 2. From near-full to full rank

For $k=\lfloor cN\rfloor$ as in the claim, choose
$c<c'<\log_3(3/2)$ and $K=\lfloor c'N\rfloor$, $L'=N-K+1$.
Both $L'-K\log_2 g$ and $L'\log_2 g-K$ exceed a fixed positive
multiple of $N$ eventually. Hence (1) at width $K$ permits
$B=\lfloor2^{\epsilon N}\rfloor$ for some fixed $\epsilon>0$.
By (2) the rank there is at least $K-O(\log N)>k$.
Any nonzero relation at width $k$ could be padded and shifted
$0,\ldots,K-k$ places on the shorter set of rows. Those polynomials
are independent by their distinct leading degrees, forcing rank at
most $k-1$ at width $K$. This proves the claim, including all smaller
widths. A loss of one at width $K$ for complementary colors also
leaves the strict inequality for large $N$.

For instance $m=1,N=459$ gives full rank at width 100.
Use the larger width $106$ on the same digits, with 354 rows.
The finite checker takes the largest integer $B$ allowed by (1)
and compares integer powers in (2). It also computes rank independently
by exact elimination.

## 3. Consequence at finite places

For the full-rank widths just proved, the entries are bounded by one.
Thus for any nonzero maximal minor $\Delta$, $|\Delta|\le k^{k/2}$.
If the order of a monic recurrence on the whole digit interval modulo
$p^h$ is at most $(1-\eta)k$, arbitrarily different recurrences are
allowed at different layers. By the [matrix estimate](Adelic-windows.md)
their common least multiple satisfies

$$
                \log_2\operatorname{lcm}(p^h)\le
                        \frac{\log_2 k}{2\eta}.
$$

The same inequality applies to the **modular tensor models** of
[the recorded window](Recorded-windows.md) with aggregate cost at most
$\tfrac32\log_2((1-\eta)k)$ under the external comparison theorem.
That note also proves a two-error bound for this binary matrix.

The scalar map has a varying multiplier. For it the same combination
of states would give
$2z_{i+1}=3z_i-2\sum_{j:\,a_{i+j}=0} c_j x_{i+j}$
when the scalar parity combination vanishes. The extra sum need not
vanish. The linear rank conclusion does not transfer to ordinary
scalar parities, nor does it decide which complementary scalar code
on the expanding line is irrational. The rank argument above is on
paper. No priority claim is made.
