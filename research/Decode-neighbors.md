# Ternary decoding of several aligned phases

16 December 2026 · [Exact checker](../experiments/decode_neighbors.py)
· [Signed differences](Gaps-dense.md) · [Many-gap estimate](Gaps-many.md)

Two rows have a sharp ambiguity. Under a halving cap of two,
the signed state and discrepancy give either one or two predecessor
exponent pairs. **Both choices, when available, survive any finite
depth of backward tests on that pair.** A third row can eliminate
one or both. In the global problem we can charge these ambiguous
choices by counting ternary histories. Section 3 gives a necessary
frequency of exceptions, with no cap on exponents.

## 1. The simultaneous inverse tree

Write $2^a y'=3y+h$ with $h>0$ prime to six. At a given time use
$r$ odd positive rows $y_j$ with labels $b_j\ge0$, $\min b_j=0$,
and put
$$
     X_j=2^{b_j}y_j,\qquad \Delta_j=X_j-X_0.
$$
For example $y_j$ can be states spaced by the inverse shift
$\ell$ with labels obtained by subtracting the smallest of
$A_{i+j\ell}-jP$ from each such value. We consider the inverse
problem given just the labels and simultaneous differences.
Assume the current binary conditions are possible, meaning some
integer $X_0$ has $v_2(X_0+\Delta_j)=b_j$ for every $j$.
For the remainder of this section restrict exponents to one or two.

To step backwards choose $v=X_0/h\bmod3$ such that
$v+\Delta_j/h\ne0\bmod3$ for every $j$. The number of choices
is three minus the number of distinct differences modulo three,
including $\Delta_0=0$. For each choice recover the unique
exponents $a_j\in\{1,2\}$ and earlier normalized data by
$$
 \begin{aligned}
 v+\Delta_j/h &\equiv (-1)^{b_j+a_j}\pmod3,\\
 T&=\max_j(a_j-b_j),\qquad c_j=b_j-a_j+T,\\
 \Delta^{\rm old}_j
 &=\big(2^T\Delta_j-h(2^{c_j}-2^{c_0})\big)/3.                   \tag{1}
 \end{aligned}
$$
Indeed $2^T X_j=3X_j^{\rm old}+h2^{c_j}$. The labels $c_j$
are nonnegative with minimum zero. Each actual predecessor
$(2^{a_j} y_j-h)/3$ is an odd integer, so the new binary
conditions remain possible.

Every finite path of this tree is realizable by positive integer
rows satisfying the equations along that path. A prescribed
sequence of $L$ choices selects one residue of $X_0$ modulo
$3^L$. After the first $k$ choices a change of $3^k u$ in
$X_0$ changes the reconstructed earlier origin by
$2^{T_1+\cdots+T_k}u$, so each next digit can be prescribed.
Use CRT with the original binary class and choose the origin
sufficiently large for positivity throughout. If the earliest
predecessors must also be units at three, require one additional
choice before stopping. No cyclic identification of the rows is
imposed by this construction.

For two rows the differences meet at most two classes modulo
three, so every branch extends indefinitely in the finite-depth
sense. For three rows take $h=1$ and
$$
  b=(0,0,1),\qquad \Delta=(0,6,15).
$$
The initial binary class is $X_0\equiv3\bmod4$. Both choices
survive the first step. The two earlier difference lists are
$(0,8,19)$ and $(0,4,10)$. The first meets three classes modulo
three and stops. The remaining choice gives $(0,5,13)$ up to
the calculation in (1), again meeting three classes, and stops.
Thus there is no common three-step history, despite arbitrary
finite histories on every pair.

There is a useful exact count bound for any fixed labels and
$L\ge1$. At most $2^{rL}$ of the $3^{(r-1)L}$ tuples of
differences modulo $3^L$ admit an $L$-step past. Each row's
$L$ exponents determine its current $y_j\bmod3^L$ by forward
composition, since the initial value drops out. For three rows
the allowed fraction is at most $(8/9)^L$. This count does not
assume uniformity of differences in an actual cycle.

## 2. What the pair decoder learns for free

On a primitive positive rational cycle take the notation of
[Gaps-dense](Gaps-dense.md) with one generalization. The odd
period $s$ and halving count $N$ need not be coprime. Choose any
$0<\ell<s$ and either $P=\lfloor\ell N/s\rfloor$ or
$P=\lceil\ell N/s\rceil$. Write
$$
 d_i=A_{i+\ell}-A_i-P,\qquad
 z_i=2^{d_i^+}y_{i+\ell}-2^{d_i^-}y_i,\qquad d^\pm=\max(\pm d,0).
$$
Here $A_i$ are cumulative halving counts with $A_{i+s}=A_i+N$.
The common reduced denominator is $h$, with
$y_i=h x_i$ the scaled odd inputs. Set
$a=a_i$, $b=a_{i+\ell}$, $d=d_i$, $d'=d_{i+1}$.
The exact inverse equations are
$$
 d=d'+a-b,\qquad
 z_i=\big(2^{a+d^- -(d')^-} z_{i+1}-h(2^{d^+}-2^{d^-})\big)/3.
                                                                    \tag{2}
$$
Both scaled outputs are units at three. In particular
$$
  z_{i+1}/h\equiv(-1)^{(d')^++b}-(-1)^{(d')^-+a}\pmod3.
$$
If this is nonzero it determines both signs and hence both
exponent parities. If it is zero the signs agree, so one parity
bit determines both. This latter case is equivalent to **$d$
even**, regardless of $d'$. Thus the full exponent pair requires
only the two nonnegative lifts
$u(a)=\lfloor(a-1)/2\rfloor$, $u(b)=\lfloor(b-1)/2\rfloor$
and at most one bit.

## 3. A global cost for the ambiguities

Use $\alpha=\log_2 3<N/s<2$, $\delta=N-\alpha s\le1$,
$m=\min x_i$ and $M=\max x_i$. Put
$$
 k=|\ell N-Ps|,\qquad
 \Lambda=h\frac M m\left(1+\frac{\max(1,k)}{s\delta}\right).
$$
For a given odd $d'$ choose a preferred parity of $a$ when $d$
is even. The predictor can be an arbitrary function of $d'$
and any **fixed** number of following exponent pairs, chosen
once per cycle and shift. Define
$$
 \begin{aligned}
 E&=\#\{i:d_i,d_{i+1}\text{ both even}\},\\
 J&=\#\{i:d_i\text{ even},\ d_{i+1}\text{ odd},
             \ a_i\text{ has nonpreferred parity}\},\\
 p&=(E+J)/s,\qquad w=\frac2s\sum_i\left\lfloor\frac{a_i-1}2\right\rfloor .
 \end{aligned}
$$

**Theorem.** If $\Lambda\le s^{1/50}$ then, for all sufficiently
large $s$, every such comparison satisfies
$$
                       p+w>0.005.                               \tag{3}
$$
When every exponent is one or two, $p>0.007$.
In this cap-two case, if $|d_i|\le1$ at all positions then
**more than $0.007s$ consecutive pairs of discrepancies are
both zero**. Indeed at a transition from even to odd the previous
discrepancy must be zero, so $d'=b-a$ determines the preferred
parity without error. More generally choose the majority parity
for each observed context. This charges only its minority
occurrences in $J$. Under $\Lambda=s^{o(1)}$ the cap-two
conclusion sharpens to $p>0.0097$ for large $s$.

An effective counting inequality underlies these statements.
Hold $\xi\ge0$ fixed and suppose $\Lambda\le s^\xi$. Write
$$
 L=\lceil\log_3(1+2s^{1+\xi})\rceil,\qquad
 K=\lceil\log_3(1+2s^{2+\xi})\rceil.
$$
By multiplying the odd-step ratios as in [the signed size
bound](Gaps-dense.md#1-the-denominator-survives-the-signed-difference-intact),
$m\le s/(3\delta\ln2)$ and
$|z_i|\le hM(2^{\delta+k/s}-1)$.
The bound $2^t-1\le2t$ for $0\le t\le2$ gives
$|z_i|<s\Lambda$ and $y_i\le hM<s^2\Lambda$.
Also $|d_i|\le 2+\log_2(M/m)$.
Consequently $L$ ternary digits identify $z_i$ including
its sign, while $K$ digits identify $y_i$.

Take $0<q\le1/2$, $0<r<1$ and
$\rho=1+q+\sqrt{3+q^2}$. Then
$$
 s q^{Kp} r^{Kw}\ \le s^{o(1)}\rho^L(1+q)^{\lceil(K-L)/2\rceil}(1-r)^{-2K}.          \tag{4}
$$
For a cap of two one may set $r=0$ and omit $r^{Kw}$. The
$s^{o(1)}$ accounts for starting labels, any fixed predictor
context and a constant for matrix growth.

**Proof.** From each of the $s$ starts read $K$ pairs backwards.
Weight each transition by $r^{u(a)+u(b)}$ times $q$ if it counts
in $E$ or $J$, otherwise by $r^{u(a)+u(b)}$ alone.
The geometric mean of the $s$ resulting weights is
$q^{Kp}r^{Kw}$ by cyclic counting. Arithmetic-geometric means
give the left side of (4) as a lower bound on their sum.

At the start record $d_i$ and the predictor's required future
context. The number of possibilities is a power of $O(\log s)$
with fixed exponent, since $2^{a_i}\le3M/m+1/m\le6M/m$.
Here $m\ge 3^{s-1}/(2^N-3^s)\ge1/3$ by the offset formula.
Read the first $L$ pairs without any restriction other than
the specified weights, updating $d$ by (2). With odd and even
in that order, the matrix of total weights from the current
parity of $d'$ to the preceding parity of $d$ is
$$
 (1-r)^{-2}
 \begin{pmatrix}
  2&1+q\\
  2&2q
 \end{pmatrix}.
$$
There are two parity pairs in each entry. The two lift sums
produce the factor $(1-r)^{-2}$. The matrix without that factor
has larger eigenvalue $\rho$, so these prefixes have total
weight $O(\rho^L(1-r)^{-2L})$.

After $L$ pairs, the original $z_i\bmod3^L$ is known by
forward substitution of (2) with the initial unknown multiplied
by $3^L$ times a unit. Thus $z_i$ itself is determined, and (2)
gives the exact signed value at the end of the prefix.
For every remaining step the ternary test in §2 makes the
local sum of weights, apart from the lift factor, at most one
when the signed value is a unit at three. When it is divisible
by three the local sum is at most $2q\le1$ for even $d'$, or
$1+q$ for odd $d'$. The last possibility forces even $d$,
so it cannot recur immediately. The total weight of all
continuations is therefore at most
$(1+q)^{\lceil(K-L)/2\rceil}(1-r)^{-2(K-L)}$.
For instance divide each edge weight by the local sum at its
parent. Products of the resulting probabilities at the leaves
sum to at most one, and along any path the discarded local
factors have the displayed bound.

Finally all $K$ pairs determine $y_i\bmod3^K$ on the first row,
giving its actual value. Primitivity makes the starting position
unique. Hence the enumeration upper bounds the original sum
without multiplicities from different positions. This proves (4).
Taking logs and dividing by $\log_3 s$ gives
$$
 \log3\le(1+\xi)\log\rho+\tfrac12\log(1+q)
       +(2+\xi)\big(-2\log(1-r)-p\log q-w\log r\big)+o(1).
$$
Use $q=r=1/500$ and $\xi=1/50$ for (3), or $q=1/50,r=0$
for the cap-two claims. For $\Lambda=s^{o(1)}$ let $\xi$ tend
to zero after taking limits. The checker verifies the strict
constant comparisons by integer powers.

The argument does not force any upper bound on $E,J,w$.
In particular common even stretches can consume the entire
budget. The triple test in §1 gives a way to prune candidate
histories where the single comparison is inconclusive.
