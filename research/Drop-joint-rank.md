# Locking the slopes forces full joint rank on long paired segments

16 December 2026 · [Exact checker](../experiments/drop_joint_rank.py)
· [Phase law](Drop-phase-lock.md) · [Forward rank](Drop-weighted-rank.md)

One might hope that rescaling the backward endpoints to have the
same multiplier as the forward endpoints would force a short linear
relation between the two sequences. In the paired family the opposite
rank statement holds. We give an explicit length condition under
which the two $L$-column matrices together have rank **$2L$**, even
allowing coefficients of arbitrary height. A nonintegral rational
example has the same rank, so the rank alone does not settle closure.

## 1. The two sequences

Start at any proper cut of a whole integer line as in the
[phase theorem](Drop-phase-lock.md), and count **pairs** from this cut.
Require the levels used here to be standard with placements
$(1,2)$ or $(2,1)$, indicated by $e_j=0,1$. Put $x_j,y_j$ for
the input and output at pair index $j$, $m_*=x_0$, and write
$$
 Q_j=\lfloor j\alpha+\beta\rfloor,\quad
 \alpha=2/g,\quad 0<\beta<1,\quad
 K_j=3Q_j+2j,\quad P_j=9^{Q_j}/2^{K_j},\quad Y_j=P_j y_j.
$$
Here $\beta=\log_{9/8}\lambda_0$ is the starting phase and
$Q_j$ counts tokens exposed in these pairs only, by (3) of the
phase theorem. The normalized difference is
$Y_j-\lambda_0 x_j=P_j d_j$. Its real size stays bounded.
The left recurrence is
$$
 U x_{j+1}=V x_j+71225+5760 e_j,\qquad U=8192,\quad V=59049 .
$$
For the two-layer right map $y_j=r_j y_{j+1}+f_j$,
$$
 U Y_{j+1}=VY_j-V P_j f_j.
$$
The common multiplier coexists with the following rank constraint.

## 2. A carry minor that works for every decoration by units

Let $L\ge2$, and let $b<B$ be consecutive convergent denominators
of $\alpha$ with $b<L\le B$. Let $t$ vary over any $b+B$
consecutive nonnegative indices where all needed entries exist.
For $0\le i<L$ put
$$
 k_i=\lfloor i\alpha\rfloor,\quad
 W_i=9^{k_i}/2^{3k_i+2i},\quad
 c_{ti}=\mathbf1_{\{t\alpha+\beta\}+\{i\alpha\}\ge1}.
$$
Fractional parts appear inside the indicator. Then
$$
                   Y_{t+i}/(P_t W_i)=(9/8)^{c_{ti}} y_{t+i}. \tag{1}
$$
Order columns by their phases $\{i\alpha\}$. Each row of
$c$ is a string of zeros then ones.

**Every length $1,\ldots,L$ of the initial zero string occurs.**
Indeed the smallest circular gap of the column phases is
$a=\|b\alpha\|$ by best approximation with denominators below
$B$, since $b$ itself occurs. For clarity, if $0<k<B$ is not
$b$, its nearest-integer vector is an integral combination of the
two consecutive convergent vectors. A nonzero coefficient of the
second requires opposite signs of the coefficients, so the
errors add in magnitude. Multiples of the first alone also have
error at least $a$.

The largest gap of $b+B$ consecutive row phases is exactly $a$.
Orient the circle so that $b$ steps advance $a$ and $B$ steps
retreat $a'=\|B\alpha\|<a$. On indices $0,\ldots,b+B-1$
successively add $b$ modulo $b+B$. This visits every index once.
The positive advances are $a$ for $B$ indices and $a'$ for $b$
indices. They sum to one by the convergent determinant, proving
the gap claim, unchanged by translation or reflection. Thus every
interval between consecutive column phases, open left and closed
right and using 1 as the final endpoint, contains a threshold
$1-\{t\alpha+\beta\}$. At equality the column has a carry, giving
the stated endpoint convention.

Select one row for each length and order them by increasing length.
Call the resulting matrix on the right of (1) $A$. The decoration
$y_{t+i}$ is a unit at 2 and 3. Modulo three the matrix is lower
triangular with unit diagonal. Multiply all rows except the last
by 8 to get $A'$. Modulo two, row $k<L$ (starting with 1)
then has zeros in the first $k$ columns and units in the others.
The last row is all units. The unique surviving permutation sends
$k<L$ to $k+1$ and $L$ to 1. In particular
$$
 v_3(\det A)=0,\qquad v_2(\det A)=-3(L-1).                   \tag{2}
$$
This holds even when the $y$ values are rational units at both primes.
For the matrix of residuals $Y_{t+i}-\lambda_0 x_{t+i}$ the
same mod-three proof works whenever the unread block has a positive
odd count. Indeed $\lambda_0/(P_tW_i)$ has positive ternary
valuation then. Thus the bounded real residual itself has full
column rank, independently of the decorations by the placements.

## 3. Two separated sets of rows rule out every mixed relation

Let $k=\lceil\log_2 L\rceil$, $R=(6+k)L$, $h=R+(2+k)L$.
Use the row indices
$$
                0,\ldots,R+1,\qquad h,\ldots,h+b+B-1 .
$$
Assume the paired segment includes all needed levels and endpoints,
for instance at least $h+b+B+L$ pairs, and $m_*\le2^{59L}$.
For convergent widths $L=B$, the required length is $O(L\log L)$.

**Theorem.** The matrix with row $t$ given by
$$
 (x_t,\ldots,x_{t+L-1},\ Y_t,\ldots,Y_{t+L-1})
$$
has rational rank $2L$. This remains true after replacing the
second block by the bounded residuals.

Suppose there is a primitive integer kernel vector $(w,v)$.
On the selected late rows divide the relation by $P_t$ and
use (1). The unknowns in the backward part are $W_i v_i$.
After the row multiplications defining $A'$, all right sides
are divisible by $2^{K_h}$ in the rationals with odd denominator:
$x_{t+i}$ are integers and $1/P_t=2^{K_t}/9^{Q_t}$.
By (2), $A'$ has inverse integral at two. Thus
$$
          v_2(v_i)\ \ge\ K_h+3k_i+2i \ \ge K_h
$$
with valuation of zero understood as infinite.

On the early rows, $Y_{t+i}$ has denominator at two of at most
$2^{K_{R+L}}$. Thus $\sum_i w_i x_{t+i}$ vanishes modulo
$2^J$, $J=K_h-K_{R+L}$. Take one difference and apply
$U\,\mathrm{shift}-V$ to these congruences. For $0\le t<R$,
$$
             5760\sum_i w_i(e_{t+i+1}-e_{t+i})
                   \equiv0\pmod{2^J}.                        \tag{3}
$$
By [the forward rank theorem](Drop-weighted-rank.md) the difference
matrix has full column rank. A nonzero $L$-row minor has absolute
value at most $L^{L/2}$ by Hadamard. Its binary valuation is at
most $(L/2)\log_2 L$. But each pair adds at least 32 to $K_j$,
so $J\ge32(1+k)L>7+(L/2)\log_2 L$. Since $v_2(5760)=7$,
the adjugate applied to (3) makes every $w_i$ even. All the $v_i$
were already even. This contradicts primitivity. The assertion
for residuals follows by invertible rational column operations.

The role of integer closure is precise. The early rank theorem
uses ordinary integers and growth. Given an early nonsingular
difference minor directly, the rest only needs integrality at
two and unit backward endpoints at two and three.

## 4. A rational control and a limitation

At any width $L$ we can realize the early minor as an anti-identity
by taking $e_i=0$ for the first $L$ pairs and $e_i=1$ for the
next $L$. Take sufficiently large upper convergent counts and
use the [standard rational construction](Drop-spine-spacing.md).
Place this stretch at a proper cut and keep enough further pairs
for the late minor. The phase formula holds, all the rotated
values are units at three and odd at the cuts, and the central
choices can ensure a reduced denominator greater than one by the gcd argument
of that note. Thus even an arbitrarily large full joint rank can
coexist with failure of integer closure.

For a reproducible case run `python3 experiments/drop_joint_rank.py`.
For $n=1269,q=7468$ it composes an explicit word with a 23,660-bit
reduced denominator. At $L=13$ all 601 available windows of 22
rows meet the threshold condition. It checks the late determinant
at two and three, and independently obtains rank 26 modulo
1,000,003 on the actual orbit. This is an exact finite check of
the mechanism. It does not supply integer closure.

A shared multiplier therefore cannot be used to infer a short
linear dependence. If some further global argument were to force
such a dependence under the theorem's hypotheses, it **would**
contradict integrality. The rank result supplies no such argument.
