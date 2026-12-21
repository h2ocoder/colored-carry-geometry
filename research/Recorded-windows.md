# Arithmetic tensor estimates for recorded windows

21 December 2026 · [Binary carry theorem](Carry-window-tensors.md) · [Rank proof](Adelic-windows.md) · [Cycles](Adelic-cycles.md) · [Expanding line](Expanding-line-rank.md) · [Checker](../experiments/adelic_windows.py)

The [binary carry theorem](Carry-window-tensors.md) uses the estimates below with entries of magnitude at most one. Its proof forces full rank at **every prime** in the nonrepeating case. Here we also study a smaller record, consisting of the states themselves. It has no addition-carry rows. Large entries and prime-specific rank losses then matter.

**A target for the boundedness half of Collatz.** Start at a fixed positive
integer $m$. Take $N$ shortened steps, put $k=\lfloor\sqrt N\rfloor$,
$R=k+1$, and use the matrix $A_{ij}=x_{i+j}$, $0\le i\le N-k$,
$0\le j<R$. Record the delay $j$ at two sites of a unit equilateral
triangle and the vector of observed values at the third to obtain

$$
 W(A)=\sum_{j=0}^{R-1} A_{:j}\otimes e_j\otimes e_j .
$$

The same $x_t$ enters all positions with $i+j=t$. A new label for
each state would lose the linear relations among these overlapping
windows. This changes the [original observation](Tensor-normal-form.md).

Under the cited tensor theorems the minimum aggregate wire cost of this
tensor is

$$
 \begin{cases}
 \log R+O_m(1) &\text{if the orbit repeats},\\
 \tfrac32\log R &\text{if it never repeats, for all sufficiently large }N .
 \end{cases}                                                     \tag{1}
$$

All logs here are binary. The second case also resists modular
approximation. For example, **one proof strategy** is to construct, at
arbitrarily large $N$, integral models of $W(A)$ modulo $2^{2N}$ with
aggregate cost at most $\tfrac32\log(R/2)$. Such models would imply
boundedness of that start. Separate small models at several primes can
also suffice. No construction at this cost for an arbitrary start is
known here. This test would still allow a nontrivial cycle.

## 1. Cost and hypotheses

We use the December 14 [simultaneous comparison, Theorem 1.3,
Definitions 1.1–1.2 and the ordinary sum bound](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L121-L321).
Use its geometric functional $H$ over $\overline{\mathbb Q}$, and one
of its local functionals $P_{v,\lambda}$ at $v\mid p$ and scale
$\lambda>0$, converting nats to bits. Scalar multiplication by $c$
changes the local value by $\lambda\log|c|_v$, with $|p|_v=1/p$.
Integral local maps cannot increase $P$. The inequality $P\le H$
holds for integral tensors, also for rational tensors integral at
$p$ after clearing denominators prime to $p$. On this triangle the
direct-sum constant is $w=3/2$. The preprint is an **external input**.
The [finite scalar rank test](../lean/ColoredCarry/HankelRank.lean) and
the arithmetic bounds on minors do not require it.

As in the [normal form](Tensor-normal-form.md), one product of wires
joining pairs of sites costs the sum $C_i$ of the logarithms of their
dimensions. Allow a restriction by arbitrary linear maps over
$\overline{\mathbb Q}$ separately at the three sites. For a sum of
such restrictions charge

$$
 \mathcal C=w\log\sum_i 2^{C_i/w}.
$$

Indeed the products can first be put in separate blocks at every
site, then folded together locally. Thus $H(Z)\le\mathcal C$ for
a represented tensor $Z$. We compare exact algebraic representations
of the model, regardless of whether the **maps** are integral. The
modular test is on the **resulting entries**. In particular this
cost is different from bit complexity or the length of a program.

**Proof of (1).** The [finite test](Adelic-windows.md) forces full
column rank for a nonrepeating orbit at the indicated width, eventually.
There is then a rational left inverse on the first site, so $W(A)$
and the shared diagonal $D_R$ restrict to each other. The value is
$w\log R$, attained in aggregate by $R$ simple summands. On a bounded
orbit there are at most $c_m$ different columns, using the preperiod
and period. Group identical columns of multiplicities $t_i$ into wires
on the two delay sites. This costs $w\log\sum_i t_i^{1/w}\le
\log R+\tfrac12\log c_m$. Contracting at the first site with the first
coordinate gives a diagonal matrix with nonzero entries, worth $\log R$.

### Column directions and exact costs at finite width

The following refinement uses the block direct-sum rule. It can
distinguish tensors of the **same matrix rank**. For example, two
independent columns give cost $w\log 2$. Repeating the first column
gives $w\log(1+2^{2/3})$.

Work either over $\mathbb Q$ for the exact target, or reduce $A$
modulo a prime $p$ and optimize over integral output tensors
$Z\equiv W(A)\pmod p$. Ignore zero columns. Group the remaining
columns by proportionality in that field. Let $t_i$ be the sizes of
the groups and $t=\sum_i t_i$. Choose any subset $I$ of the groups
whose representatives are linearly independent. For $t>0$,

$$
 \max\left\{\log t,\ w\log\sum_{i\in I}t_i^{2/3}\right\}
 \ \le\ \inf\mathcal C\ \le\ w\log\sum_i t_i^{2/3}.           \tag{1a}
$$

When $t=0$ use cost zero. For the upper bound, put one representative
at the first site and a dimension-$t_i$ wire on the other two sites,
absorbing the nonzero scalar factors at a delay site. In the modular
case choose integer lifts of the representatives and factors. This
is an admissible integral output even if the original columns were
only proportional after reduction.

Flattening at a delay site gives the lower bound $\log t$, since
nonzero columns have disjoint support at the other delay site.
For the other lower bound restrict both labels to the selected groups,
undo the column scalings at one label and send the representatives to
different unit vectors by a left inverse. This gives a direct sum of
wire blocks. The blocks are disjoint at **all three sites**. Its
geometric and local values equal $w\log\sum_{i\in I}t_i^{2/3}$.
In the modular case lift these maps to integer matrices. The result
on $Z$ is the same block sum plus $p$ times an integer tensor. Use
the ordinary-sum argument of Section 2 below with that block sum in
place of the diagonal and let $\lambda$ grow.

Consequently (1a) gives the exact optimum when the different directions
are independent. The [calculator](../experiments/carry_window.py) orders
classes by decreasing size and selects pivot columns in that order.
Every prefix has as many selected representatives as the rank of that
prefix, so the selected weight is maximal among independent sets.
The lists `class_sizes` and `independent_sizes`
determine (1a) exactly.

### A stronger lower bound from nested spans

Let $r$ be the rank of the $t$ nonzero columns. Order a basis of
columns and let $m_i$ count the columns first entering its span
at step $i=1,\ldots,r$. The spans are nested subspaces, called a flag.
For every such flag,

$$
 \inf\mathcal C\ \ge\ w\log\sum_{i=1}^r m_i^{2/3}
 \ \ge\ w\log\big(r-1+(t-r+1)^{2/3}\big).                    \tag{1b}
$$

For the first inequality work in basis coordinates and discard the
other rows. Rescale one label so the last nonzero entry of each
column is one. Give row $i$ weight $-i$ and that label of a column
entering at step $j$ weight $j$. Multiply coordinates by $z$ to
their respective integer powers. On the target all surviving
entries have nonnegative degree. Degree zero is the direct sum $T$
of wire blocks of sizes $m_1,\ldots,m_r$ on separate first-site
vectors. Its value at every scale is $w\log\sum m_i^{2/3}$.

For a modular output $Z$, lift the coordinate changes, projections
and rescalings to integer maps. The scaled $Z$ can have **negative**
degrees, including in off-diagonal entries. Use the same variable $z$
in $\ell$ copies and extract the coefficient of $z^0$ in their tensor
product. The result is integral. It reduces to $T^{\otimes\ell}$ modulo
$p$ because the reduced polynomial has no negative degrees. Therefore
its geometric value is at least $\ell w\log\sum m_i^{2/3}$ by the
ordinary-sum argument of Section 2 with $T^{\otimes\ell}$ in place
of the diagonal. The exact rational case gives $T^{\otimes\ell}$
directly.

This coefficient is a linear combination over $\mathbb Q$ of at most
$2\ell r+1$ evaluations at distinct nonzero rational numbers, by
interpolation after multiplying by $z^{\ell r}$. At each such value
all maps are local. The geometric value of the coefficient is at most
$\ell H(Z)+w\log(2\ell r+1)$ by the ordinary-sum rule. This upper
bound needs no control of denominators of the interpolation maps.
Divide by $\ell$ and let it grow to prove the first inequality.
For the second, the counts are positive and sum to $t$. By concavity
the minimum occurs when $r-1$ of them are one.

For a basis extending the selected independent groups, each of their
sizes contributes to a different $m_i$. Thus the first term of (1b)
dominates the lower bound of (1a), including $\log t$. For instance
columns $(1,0),(0,1),(1,1)$ give $(m_1,m_2)=(1,2)$ over any field.
The bound improves from $\max(\log 3,w\log 2)$ to $w\log(1+2^{2/3})$.

The calculator uses this basis order. `flag_sizes` gives the $m_i$,
and `approx_bits` rounds the improved lower and the original upper
bounds. A value of `false` for `exact` means only that independence
of the directions was inconclusive. This measures sums of wire products
and does not count operations for generating an orbit. The extreme flag
in (1b) occurs in the [closing transport](Closing-transport.md).

## 2. An exact modular restriction at each depth

For an integer matrix $A$ with $R$ columns write $s_1\mid\cdots\mid s_d$
for its nonzero Smith factors. Let $\rho=\rho_{p,h}$ count the factors
with $v_p(s_i)<h$ for $h\ge1$. Then any integer tensor $Z$ of the
same format with $Z\equiv W(A)\pmod{p^h}$ satisfies, for $\rho>0$,

$$
                    \mathcal C(Z)\ \ge\ H(Z)\ \ge\ w\log\rho.       \tag{2}
$$

This also holds if every entry of $Z$ is rational and the difference is
in $p^h\mathbb Z_{(p)}$ entrywise. In particular $Z$ need not have a
diagonal support or come from another orbit.

**Proof.** Pick a $\rho$-rowed minor $B$ attaining
$v_p(\det B)=\sum_{i\le\rho} v_p(s_i)$, using the determinantal
divisor. Keep those rows at the first site and the same chosen columns
at **each** delay site. Every cofactor has valuation at least
$\sum_{i<\rho}v_p(s_i)$. Thus $p^{h-1}B^{-1}$ is integral at $p$.
Applying $B^{-1}$ locally to the restricted $Z$ gives

$$
 Z'=D_\rho+pU,\qquad U\text{ integral at }p.
$$

This argument uses a coordinate selection on the two copied labels.
One cannot put $A$ into Smith form by mixing the two delay sites
jointly. Only the first site gets a general inverse.

If $U=0$ the result is immediate. Otherwise the ordinary sum bound
on $D_\rho=Z'-pU$ gives at every scale

$$
 \rho\le 2^{P_{v,\lambda}(Z')/w}
      +2^{(P_{v,\lambda}(U)-\lambda\log p)/w}
 \le 2^{H(Z')/w}+2^{(H(U)-\lambda\log p)/w}.
$$

Let $\lambda\to\infty$. Finally $H(Z')\le H(Z)$ by geometric
restriction. The inverse may be expensive at $p$. Its precision cost
has already been paid in the depth $h$.

**A simultaneous test.** Suppose $A$ has full column rank. For a finite
family of prime powers $p^h$ allow a different model for each, all of
cost at most $w\log((1-\eta)R)$, $0<\eta<1$. Let $M$ be their least
common multiple. Each layer through the chosen depth has
$\rho_{p,j}\le(1-\eta)R$. By the [minor budget](Adelic-windows.md),
for every nonzero maximal minor $\Delta$ of $A$,

$$
 M^{\lceil\eta R\rceil}\mid\Delta,\qquad
 \eta\log M\le R^{-1}\log|\Delta|\le\log X+\tfrac12\log R,         \tag{3}
$$

where $X$ bounds the absolute entries of that minor. The same proof
allows $Z$ to disagree arbitrarily on at most $t$ of the last-site
labels if the cost threshold is lowered to $w\log((1-\eta)R-t)$
with positive argument. Deleting those columns reduces the dimension
of the image modulo its $p$-multiple by at most $t$: the retained
columns and the $t$ deleted ones together generate the old image.
Apply (2) to the retained submatrix.

For the scalar path $X\le(m+1)(3/2)^N$. Taking $\eta=1/2$ and
$M=2^{2N}$ violates (3) for all sufficiently large $N$, proving the
opening implication. For the same reason any fixed exponent strictly
greater than $2\log(3/2)$ in place of $2$ suffices. Directly storing
the delay at all three sites costs $w\log R$ and fails the proposed test.

## 3. Finite scales

The local comparison can also keep the actual sizes of the Smith
factors. For $A$ of full column rank we get

$$
 P_{v,\lambda}(W(A))\ge w\log\sum_{j=1}^R p^{-\lambda v_p(s_j)/w}.
                                                                    \tag{4}
$$

Here are details since the local functional does not generally permit
column operations on the copied labels. For $A^{\otimes l}$ group
products of the $s_j$ by their multiplicities of each symbol, called
their type. These diagonal entries after unimodular changes have the
same multiset of valuations as the Smith factors at $p$. A type of
size $K$ and common valuation $a$ gives at least $K$ entries of
valuation at most $a$. Apply the minor selection above at size $K$,
this time multiplying the inverse by $p^a$. We get an **integral
local restriction** of $W(A)^{\otimes l}$ to $p^aD_K$. Thus
$lP_{v,\lambda}(W(A))\ge w\log K-\lambda a\log p$. Sum
$Kp^{-\lambda a/w}$ over at most $(l+1)^R$ types. The sum is
$(\sum_j p^{-\lambda v_p(s_j)/w})^l$. Taking logs and dividing by $l$
proves (4) as $l\to\infty$.

Consequently the sum of expected losses over all primes is at most
$\lambda R^{-1}\log|\Delta|$, by arithmetic–geometric mean and (1)
in the full-rank case. This replaces an ambient Frobenius bound with
the size of a chosen nonzero minor. The powers here are copies of the
same finite array. No temporal independence is assumed.

## 4. Small real errors together with divisibility

This section uses [OpenAI, *Arithmetic tensor geometry*, Theorem 1.1,
December 11](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L277),
including its planar supremum $\mathcal P$ over complex functionals.
The truncation and averaging argument is related to
[the offset-sum construction for varying seed labels](https://github.com/antoshashakov/collatz-atg/blob/c0ad8227e27cd793cbccd3b975a06d8e9d5ab195/rigidity/hankel-tensor.md).
Here the target duplicates one time index. We need no integer left
inverse and allow large entries in the original matrix.

Suppose $R\ge2$ and $A$ has an integral nonsingular $R$-rowed minor
with entries bounded by $X\ge1$ in absolute value. Let $T\ge1$ be a
real number. Assume, entrywise for the lattice conditions,

$$
 W(A)=Z+G+E,\quad Z\in 2^{-b}\mathbb Z,\quad G\in 2^q\mathbb Z,
 \qquad \|E\|_F\le\sqrt R/(4T).
$$

Here $b\ge0,q\ge1$ are bit counts, unrelated to a rational orbit's
denominator. For $0<\epsilon\le1/8$ define

$$
 \beta=\min\left\{\tfrac12,\frac{\log(4T/3)}{\log(4RXT/3)}\right\},
 \quad u=\left\lceil\log\frac8{\epsilon^2\beta^2}\right\rceil,\quad
 t=\left\lceil\log\frac{4 R^2 X}{\epsilon}\right\rceil,\quad
 \gamma=\log(1+3\epsilon)+\frac{b+t+u}{b+q}.
$$

For $q>t+u$ and $\gamma<1$,

$$
 \mathcal C(Z)\ \ge\ \mathcal P(Z)\ \ge\
 w\log R-wu-\frac{3\gamma\log R+w\log3}{1-\gamma}.                  \tag{5}
$$

**Proof.** Restrict the first site to the indicated rows, reusing the
letters for the restricted arrays. Set $U=Z+G=W(A)-E$ and let
$B_{ij}=U_{ijj}$. Keep the $s$ singular values of $B$ at least
$1/(4T)$. Then $s\ge\beta R$. Indeed if $s<R/2$, take an orthonormal
right singular basis of $B$. The root mean square of the lengths of
the columns of $A$ in the discarded directions is at most

$$
 (4T)^{-1}+\frac{\|E\|_F}{\sqrt{R-s}}\le\frac{1+\sqrt2}{4T}<\frac3{4T}.
$$

All other lengths are at most $RX$. Hadamard and integrality give
$1\le|\det A|\le(RX)^s(3/(4T))^{R-s}$, as needed.

On the first site take the truncated pseudoinverse $L$ of $B$.
Then $\|L\|_{\rm op}\le4T$ and $LB$ is a rank-$s$ orthogonal projector.
Its entries occupy the equal-label part of $LU$. The remaining part
comes only from the error and has norm at most $\sqrt R$. Consequently

$$
 \langle LU,D_R\rangle=s,\qquad \|LU\|_F^2\le s+R .
$$

Write $J=(R/s)L$. Apply a common uniform permutation of all three
alphabets after putting independent uniform signs $\sigma_i,\tau_i$
on the first two and $\sigma_i\tau_i$ on the third. These local maps
are isometries. The average kills all entries off the shared diagonal
and equalizes the remaining entries. On $JU$ it equals $D_R$.
The mean squared error of averaging $2^u$ independent choices is at
most $2R/(\beta^2 2^u)\le\epsilon^2R/4$. Fix choices attaining this
bound. The averaging is over local maps for a fixed array. No distribution on orbits is used.

Round $J$ to a dyadic matrix of denominator $2^t$. The operator norm
change is at most $R2^{-t}$. Since $\|U\|_F\le 2RX$, the total added
error even after averaging is at most $\epsilon\sqrt R/2$. We have now
written $D_R=Z'+G'+E'$ with $\|E'\|_F\le\epsilon\sqrt R$. The new
denominator and precision bits are $b+t+u$ and $q-t-u$, respectively.
Rounding was charged against $U$, whose norm is controlled even if the
individual terms $Z,G$ are enormous. The direct-sum bound gives
$\mathcal P(Z')\le\mathcal P(Z)+wu$. Every complex functional entering this supremum is bounded by the charge of any given wire representation, by the same block construction as in Section 1. Apply the cited two-error theorem
to the **shared diagonal**, whose array has $R^3$ entries, diameter
one and half-perimeter $w$. This gives (5).

**Scales.** Take $\epsilon=1/\log R$ for large $R$.

* For binary entries use $X=T=1$. When $b+\log R=o(q)$, (5) gives
  $(3/2-o(1))\log R$ even for absolute Frobenius error $\sqrt R/4$.
  The [expanding line](Expanding-line-rank.md) gives a proved family
  with full rank and binary entries. The estimate applies equally to the
  two-step difference in the [carry theorem](Carry-window-tensors.md),
  since its entries are in $\{-1,0,1\}$.
* For a hypothetical nonrepeating positive scalar orbit take
  $X=T=(m+1)(3/2)^N$ and $R=1+\lfloor\sqrt N\rfloor$. Then
  $u=O(\log\log R)$ and $t=O_m(N)$. With $b+N=o(q)$ the same leading
  bound holds, but the allowed error is only $\sqrt R/(4X)$.
  Even a bounded absolute error would need an additional argument at
  this height. With zero real error the simpler integral test (3) uses
  far less precision.

These are conditional applications of the named external results.
The numerical examples check finite matrices, modular maps and arithmetic
inequalities. They do not verify the existence of the spectral functionals
or prove a universal upper bound for Collatz.
