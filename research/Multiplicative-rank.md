# Multiplicative rank and cosets along a Collatz path

15 December 2026 · Research draft · [Earlier prime-support argument](Prime-witness-count.md) · [Cycle tests](Cycle-local-rank.md)

Use the shortened map $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$
for odd $x$. All logarithms are natural. The rank of a multiplicative
group of positive rationals is the dimension over $\mathbb Q$ of the
span of its prime-valuation vectors.

## Theorem

Fix $C_0\ge1$. Select $s\ge1$ distinct odd values among $N\le C_0s$
consecutive inputs of any positive integer trajectory. Suppose they
belong to the union of $D\ge1$ cosets of one multiplicative group
$\Gamma\subset\mathbb Q_{>0}^{\times}$ of finite rank $r$. Then

$$
\boxed{\quad s\le D\exp\!\left(C(C_0)\sqrt{r\log(2+r)}\right).\quad} \tag{1}
$$

Section 7 gives the uniform choice $C(C_0)=C_*\sqrt{C_0}$ with
$C_*$ absolute, even when the selected density tends to zero.
The group and cosets may depend on the entire segment. In particular,
if $D\le s^{1-\varepsilon}$ for fixed $\varepsilon>0$ and $s$ is large,

$$
r\gg_{C_0,\varepsilon}\frac{(\log s)^2}{\log\log s}.
$$

Indeed, either $r>(\log s)^2$ or $\log(2+r)=O(\log\log s)$.
For a divisor formulation, choose any factorization $x_i=c_i y_i$
of each selected value into positive integers. One can use the rank
of the $y_i$ in (1) and take $D$ equal to the number of distinct $c_i$,
regardless of their sizes.

For a cycle of least odd period $s$, take its $s$ odd states and
$D=1$. Over a full shortened period of length $N$ the step ratios
give $2^N=\prod_{x\ \mathrm{odd}}(3+1/x)\le4^s$, so $C_0=2$ suffices.
For a fixed positive source $n$ and $h$ odd inputs in $N$ steps,
$1\le T^N(n)\le n4^h/2^N$. Thus the theorem also applies to any
fixed positive fraction of the odd states of long distinct prefixes.

Theorems 2 and 3 of [lyapunov_weaver, *Prime-power returns and
multiplicative complexity of Collatz orbits*, v1, 13 November 2026](https://rstation.ai/problems/collatz/papers/138)
give a dense-sample rank bound of order $(\log s)^{3/2}/\log\log s$
for fixed-source prefixes and a cycle bound $\log s\ll(r\log r)^{2/3}$.
Equation (1) strengthens those asymptotic orders in the corresponding
regimes. This draft makes no priority claim. It does not exclude
nontrivial cycles or establish convergence.

**Idea.** Within each coset the *differences* of logarithmic valuation
vectors occupy at most $r$ dimensions. We first remove a small number
of positions so that only polynomially many prime coordinates can vary
within cosets. We then weight these coordinates by their contribution
to the dimension. A short list of exact valuations controls the effect
of exceptionally large coordinates on a difference. Finally, repeated
prime powers in one parity word force congruences on the same integer.
Too many different windows with the same description would have more
common congruences than their pivot differences allow.

## 1. Reduction to polynomially many coordinates

Write $x_i=T^i(n)$ for $0\le i<N$ and let $I$ be the selected times.
For $u<v$ with $x_u$ odd,

$$
2^{v-u}x_v=3^{b_{uv}}x_u+C_{uv},\qquad
0<C_{uv}\le3^{v-u}-2^{v-u}. \tag{2}
$$

Here $b_{uv}$ counts odd inputs from $u$ through $v-1$. Starting
from zero, the constant stays unchanged at an even step and becomes
$3C+2^j$ at an odd step of offset $j$ from $u$. The all-odd word
maximizes it. In particular the parity word determines $C_{uv}$, and
$\gcd(x_u,x_v)\mid C_{uv}$.

Assign each selected time one coset label $h(i)$ containing its value.
For every prime $p$ let $a_{ip}=v_p(x_i)\log p$, and write $a_i$
for the vector of these entries. We can restrict to the finite union of
prime supports. All differences $a_i-a_j$ within a label have real
span of dimension at most $r$. This follows from $x_i/x_j\in\Gamma$
and scaling each valuation coordinate by $\log p$. If $r=0$, values
of one label are equal and $s\le D$. Henceforth $r\ge1$.

Call a prime *rare* if it occurs at fewer than $s/(16r)$ selected
times. Choose one reference time per used label and subtract its row
from every row of that label in the valuation matrix. Among the rare
columns of this difference matrix, take a basis of their span. It has
at most $r$ columns. Remove all selected times whose original values
are divisible by any basis prime, costing at most $s/16$ times.
At two remaining times of one label, the entries of every basis
column agree, since the original entries are both zero and the
reference row is the same. Linear combination shows that *every*
rare valuation agrees within that label. The reference times need
not survive.

The other primes form a set $P$ of size $O_{C_0}(r^3)$. To see this
assume $s\ge64r$, as smaller $s$ already satisfies (1). Partition the
$N$ inputs into consecutive blocks of length $R=\lceil64 C_0r\rceil$,
allowing a shorter last block. There are at most $s/(32r)$ blocks.
Count all original selected times, including any just removed.
Each $p\in P$ occurs in at least $s/(16r)$ positions, so it divides
both entries of at least $s/(32r)$ same-block pairs. This uses
$\binom{k}{2}\ge k-1$ for $k$ occurrences in a block. By (2),

$$
\frac{s}{32r}\sum_{p\in P}\log p
\le\sum_{\substack{u<v\ \mathrm{selected}\\\mathrm{same\ block}}}
\log\gcd(x_u,x_v)
\le NR^2(\log3)/2 .
$$

Thus $|P|\le A r^3$ for some $A=A(C_0)\ge1$.
Assume also $s\ge16Ar^3$ since otherwise (1) follows directly.
Set $H=16AC_0(\log3)r^4$. For a fixed $p\in P$, positions with
$a_{ip}\ge H$ are more than $H/\log3$ steps apart by (2).
Remove all such positions over $p\in P$. Their count is at most

$$
Ar^3(1+N\log3/H)\le s/8 .
$$

At least $13s/16$ selected times remain. Write $Q\subset P$ for
the primes that still vary within at least one label. All coordinates
outside $Q$ agree within each label among survivors. If $Q$ is empty
then $13s/16\le D$, giving (1). Otherwise each label has at most
$(1+H/\log2)^{Ar^3}$ surviving values. This proves (1) for any
bounded range of positive $r$, including $r=1$, by enlarging $C(C_0)$.
We may work with sufficiently large $r$ throughout the rest of the proof.

## 2. A weighted representation of differences

On coordinates in $Q$, let $W$ be the real span of differences
between surviving rows of the same label. Write $k=\dim W$, so
$1\le k\le r$. There exist positive weights $\sigma_p$ and unit
vectors $u_p\in\mathbb R^k$ with

$$
\sum_{p\in Q}\sigma_p u_pu_p^{\mathsf T}=I_k,\qquad
\sum_{p\in Q}\sigma_p=k,\qquad 0<\sigma_p\le1 . \tag{3}
$$

Every difference $d\in W$ has the form $d_p=\sigma_p\langle u_p,w\rangle$
for some $w\in\mathbb R^k$. Consequently

$$
\sum_{p\in Q}d_p^2/\sigma_p=\|w\|_2^2 . \tag{4}
$$

For a proof, write $W$ as the image of a full column rank matrix with
nonzero rows $b_p^{\mathsf T}$. Over positive definite symmetric $X$
maximize

$$
\log\det X-2\sum_{p\in Q}\sqrt{b_p^{\mathsf T}X b_p}.
$$

A maximum exists. Since the rows span $\mathbb R^k$, the sum of
square roots is at least a positive constant times
$\sqrt{\lambda_{\max}(X)}$ by considering a top unit eigenvector.
This dominates $k\log\lambda_{\max}(X)$ at infinity. With the largest
eigenvalue bounded, approaching a singular matrix sends the log
determinant to minus infinity. At a maximum differentiation gives

$$
X^{-1}=\sum_{p\in Q}\frac{b_p b_p^{\mathsf T}}
{\sqrt{b_p^{\mathsf T}X b_p}} .
$$

Take $\sigma_p=\sqrt{b_p^{\mathsf T}X b_p}$ and
$u_p=X^{1/2}b_p/\sigma_p$. Conjugation by $X^{1/2}$ gives (3),
using the trace for the sum and the individual positive terms for the
upper bound. If $d_p=b_p^{\mathsf T}z$ take $w=X^{-1/2}z$.
This is the $\ell_1$ Lewis weight representation. Only differences
within a label need this representation.

## 3. Controlling a set of small total weight

**Lemma.** Let $B\ge1$ be an integer. For $E\subset Q$ with
$\sum_{p\in E}\sigma_p\le B$, one can select at most $224B$ primes
$S\subset E$ such that

$$
\sum_{p\in E}\sigma_p\langle u_p,w\rangle^2
\le\tfrac14\|w\|_2^2
\quad\text{whenever }w\perp u_p\text{ for every }p\in S. \tag{5}
$$

**Proof.** Initially the matrix $M=\sum_{p\in E}\sigma_p u_pu_p^{\mathsf T}$
has norm at most 1 by (3) and trace at most $B$. On the space
perpendicular to all rows selected so far, let $A$ be the compression
of $M$, meaning its quadratic form restricted to that space.
If $\Pi$ denotes orthogonal projection onto the space then
$A=\sum_{p\in E}z_pz_p^{\mathsf T}$ there, with
$z_p=\sqrt{\sigma_p}\Pi u_p$.

Start at $b=2$, and maintain, for the eigenvalues $\lambda$ of $A$,

$$
b>\lambda_{\max}(A),\qquad
\Phi_b(A)=b\sum_\lambda\frac{\lambda}{b-\lambda}\le2B .
$$

The initial inequalities follow from the norm and trace bounds.
If $A=0$ we are done. Otherwise decrease $b$ by
$\delta=1/(128B)$ at each step until $b=1/4$. Put $x=b-\delta$.
Since $b-\lambda\ge b^2/(b+2B)\ge1/(64B)$, we have $x>\lambda$
and $\psi_x=\sum_\lambda\lambda/(x-\lambda)\le 4B/b\le16B$.

Let $R_x=(xI-A)^{-1}$ and let $A_p$ be the compression to
$z_p^\perp$ for a nonzero $z_p$. Then

$$
\Phi_x(A)-\Phi_x(A_p)
=x^2\frac{z_p^{\mathsf T}R_x^2 z_p}{z_p^{\mathsf T}R_x z_p}-x .
$$

Indeed, the inverse on the smaller space, extended by zero in the
removed direction, equals
$R_x-R_xz_p z_p^{\mathsf T} R_x/(z_p^{\mathsf T}R_x z_p)$.
This follows by multiplying by $xI-A$ and projecting back to
$z_p^\perp$. Take traces and use
$\Phi_x(A)=x^2\operatorname{tr}R_x-x\dim(A)$, where $\dim(A)$
is the current space dimension.

Average the drop with weights $z_p^{\mathsf T}R_xz_p$ of sum
$\operatorname{tr}(R_x A)=\psi_x>0$. The mean drop is

$$
\frac{x}{\psi_x}\sum_\lambda\frac{\lambda^2}{(x-\lambda)^2}
\ge\delta\sum_\lambda\frac{\lambda^2}{(x-\lambda)(b-\lambda)}
=\Phi_x(A)-\Phi_b(A),
$$

since $x/\psi_x\ge1/(64B)$. Some $p$ therefore gives
$\Phi_x(A_p)\le2B$, and compression cannot increase the maximum
eigenvalue. Select this $p$ and continue. After at most
$(2-1/4)/\delta=224B$ selections the remaining norm is at most
$1/4$, proving (5). $\square$

## 4. A short description of the largest coordinates

Set $L=\log r$, $t_0=L/4$, $B=\lceil K\sqrt{r/L}\rceil$ and
$m=\lceil32 C_0r/B\rceil$. Here $K$ is a large fixed constant
depending only on $C_0$, chosen in §5. Call $p\in Q$ large if
$p\ge r^{1/4}$ and write $Q_+$ for these primes. They exceed 3
for sufficiently large $r$. The remaining primes in $Q$ number
at most $r^{1/4}<B$.

We count descriptions on one fixed segment and one fixed grouping.
The set $Q$, weights and vectors are the same for all positions.
A prime in $Q$ can be specified by its index among $O_{C_0}(r^3)$
primes. A surviving exponent is at most $H/\log2$. Each such choice
therefore takes $O_{C_0}(\log r)$ bits.

For a surviving position $i$ and a set $E_i\subset Q_+$ of weight
at most $B$, record the following data.

* The label $h(i)$ and all exponents on $Q\setminus Q_+$.
* A list $S_i$ selected for $E_i$ by (5), and the exponents there.

These data have at most $D\exp(O_{C_0}(BL))$ possibilities.
We do not need to specify $E_i$ itself. If two descriptions agree,
then $d=a_i-a_j$ vanishes outside $Q$ and on the recorded coordinates.
In (4), $w$ is perpendicular to every vector of the common list.
Applying (5) to both sets gives

$$
\sum_{p\in E_i\cup E_j}d_p^2/\sigma_p\le\tfrac12\|w\|_2^2 . \tag{6}
$$

First consider positions with total weight less than $B$ on their
active large primes, those $p\in Q_+$ for which $a_{ip}>0$.
Use that active set as $E_i$. For equal descriptions $d$ vanishes
outside $E_i\cup E_j$, so (4) and (6) force $w=0$ and hence
$x_i=x_j$. Distinctness now gives (1) if there are at least $s/4$
such positions. Otherwise at least $s/2$ survivors have active large
weight at least $B$. Call those positions eligible.

For each eligible position define

$$
F_i(t)=\sum_{p\in Q_+}\min(a_{ip},\sigma_p t).
$$

Let $t_i$ be the largest member of $t_0,2t_0,4t_0,\ldots$ with
$F_i(t_i)\ge Bt_i$. The first scale works since every active large
prime has $a_{ip}\ge t_0$ and $\sigma_p\le1$. Since $F_i(t)\le |Q|H$
there are only $O_{C_0}(\log r)$ possible scales. The ratio
$F_i(t)/t$ is nonincreasing, so $F_i(t)\ge Bt$ for all
$0<t\le t_i$, while $F_i(2t_i)<2Bt_i$.

Use $E_i=\{p\in Q_+: a_{ip}>2\sigma_p t_i\}$, of weight less
than $B$. Add $t_i$ to the description. If two eligible descriptions
agree at scale $t=t_i=t_j$, then

$$
\|a_i-a_j\|_1\le12Bt . \tag{7}
$$

To prove this, outside $E_i\cup E_j$ on large primes the sum of
$a_{ip}$ is at most $F_i(2t)<2Bt$, and the sum of $a_{ip}^2/\sigma_p$
is at most $2t F_i(2t)<4Bt^2$. The same holds for $j$. Small
coordinates in $Q$ agree, so the contribution to (4) from outside
the union is at most $16Bt^2$ by $(a-b)^2\le2(a^2+b^2)$. By (6),
$\|w\|_2^2\le32Bt^2$. Cauchy–Schwarz bounds the sum of $|d_p|$
on the union by $\sqrt{2B}\|w\|_2\le8Bt$. Outside it the sum is
at most $4Bt$. This proves (7).

## 5. Repetitions inside a fixed parity word

Assume $s\ge16m$ since otherwise (1) follows directly. At least
$s/8$ length-$m$ windows contain at least $m/(4C_0)$ eligible
positions. Indeed at most $2m$ eligible positions are near an end
and all others occur in $m$ windows each, giving at least $3sm/8$
incidences. Windows below threshold account for at most
$Nm/(4C_0)\le sm/4$, and any window contributes at most $m$.

In each qualifying window take as pivot the earliest eligible
position of minimum scale. Group windows by their $m$ parity bits,
pivot offset and pivot description from §4, including its label
and scale $t$. There are at most

$$
D\exp(O_{C_0}(m+BL))=D\exp(O_{C_0}(\sqrt{rL}))
$$

groups. In one group label the relative slots $0,\ldots,m-1$.
For $p\in Q_+$ and integers $a\ge1$ give level $(p,a)$ weight

$$
\lambda_{p,a}=\min\{\log p,\ \max(0,\sigma_p t-(a-1)\log p)\}.
$$

The weights for one prime sum to $\sigma_p t$, and through exponent
$v$ they sum to $\min(v\log p,\sigma_p t)$. For each window mark
level $(p,a)$ at every eligible slot where $p^a$ divides the input.
If $n_{p,a}$ counts its marks, then

$$
\sum_{p,a}\lambda_{p,a}n_{p,a}
=\sum_{j\ \mathrm{eligible\ in\ window}} F_j(t)
\ge \frac{m}{4C_0}Bt\ge8rt . \tag{8}
$$

We used minimality of the pivot scale and the bound in §4.
All levels together have weight at most $rt$ by (3).
Hence levels marked at least twice account for at least $7rt$
of the weighted marks in (8).

Form a common list of coordinates $(u,v,p,a)$ for pairs of odd
slots $u<v$ with $p^a\mid C_{uv}$ and $\lambda_{p,a}>0$. Here
$C_{uv}$ is computed inside the common word by (2). Each pair of
actual marks on a level occurs in the list. Its total weight obeys

$$
M\le\sum_{u<v\ \mathrm{odd\ slots}}\log C_{uv}
\le(\log3)(m^3-m)/6. \tag{9}
$$

Indeed for one pair the level weights are bounded by the corresponding
prime-power contributions to $\log C_{uv}$. Since $m\le33 C_0r/B$
for sufficiently large $r$, choose $K$ so that

$$
\frac{MB}{r^2t}\le\frac{4(\log3)(33 C_0)^3}{6K^2}<\frac1{100}. \tag{10}
$$

This uses $t\ge L/4$ and $B^2\ge K^2r/L$.

## 6. Counting overlaps

Use the list with inner product weighted by $\lambda_{p,a}$.
For each window put $V_{u,v,p,a}=1/n_{p,a}$ if both slots are
marked on that level, and zero otherwise. For the all-ones vector
$\mathbf1$ we have

$$
\langle V,\mathbf1\rangle\ge rt,\qquad
\|V\|^2\le rt/2,\qquad \|\mathbf1\|^2=M .
$$

The first two estimates use $\binom n2/n\ge n/4$ and
$\binom n2/n^2\le1/2$ for $n\ge2$, together with (8) and the bound
on the sum of level weights.

Take two different windows of the same group, with pivots $i,j$.
Their pivot values differ by distinctness and the common offset.
A common nonzero coordinate gives divisibility by $p^a$ at the
same relative slot $u$ in both windows. Subtraction of (2) between
that slot and the pivot shows that $p^a\mid x_i-x_j$, since 2 and 3
are units modulo $p^a$. This works in either order of the slots,
and is immediate if $u$ is the pivot. On a common level with $n,n'$
marks there are at most $\min(n,n')^2/2$ shared pairs. Thus the
inner product on that level is at most $\lambda_{p,a}/2$.

Put $g=\gcd(x_i,x_j)$. Summing through the highest common exponent
per prime and separating the contribution of $g$ gives

$$
\begin{aligned}
2\langle V,V'\rangle
&\le\sum_{p\in Q_+}\min(\sigma_p t,v_p(|x_i-x_j|)\log p)\\
&\le F_i(t)+\log|x_i/g-x_j/g|\\
&\le 2Bt+\|a_i-a_j\|_1\le14Bt .
\end{aligned}
$$

For the second inequality use $g\mid x_i$ and charge all remaining
prime powers to the nonzero integer $(x_i-x_j)/g$. For the last line
each of $\log(x_i/g)$ and $\log(x_j/g)$ is bounded by the sum of
absolute differences of logarithmic valuations over all primes.
This is where equality on rare coordinates and (7) both matter.

If the group contains $J>0$ windows, Cauchy–Schwarz yields

$$
(Jrt)^2\le M\left\|\sum V\right\|^2
\le M(Jrt/2+7J^2Bt).
$$

By (10) the last term contributes less than $7/100$ of the left
side. Therefore $J\le M/(rt)$, polynomial in $r$ by (9) and
$t\ge L/4$. Multiply by the number of groups in §5 and use the
lower bound $s/8$ for qualifying windows. This proves (1). $\square$

## 7. Dependence on the density

There is an absolute constant $C_*$ such that for any $s$ distinct
odd values among $N$ consecutive inputs, in the same notation,

$$
\boxed{\quad s\le D\exp\left(C_*\sqrt{(N/s)\,r\log(2+r)}\right).\quad}
\tag{11}
$$

For example, taking $D=1$ and any fixed rank, the number of distinct
odd values from the group in $N$ inputs is $O_r(N/(\log N)^2)$.
Indeed, either $s<\sqrt N$ or $\log s\ge(\log N)/2$. This example
illustrates the dependence on $N/s$. For fixed rank there are stronger
power savings under the hypotheses of [Theorem 1 of the earlier
preprint](https://rstation.ai/problems/collatz/papers/138).

Here are the changes that ensure uniformity. Let $C=N/s$, $r\ge1$,
and $L=\log(2+r)$. In §1 take $A=A_0 C^3$ with $A_0$ an absolute
constant by the bound $NR^2$ there. Thus $H=O(C^4r^4)$.
If $s<64r$ or $s<16Ar^3$, (11) follows from
$\log(2Cr)\ll\sqrt{CrL}$. Otherwise the surviving rows in each
label lie in an affine subspace of dimension at most $r$ on $Q$.
Projection onto some at most $r$ coordinates is injective on it,
by choosing independent rows of a basis matrix. Consequently

$$
\log(s/D)\le \log(16/13)+r\log(1+H/\log 2)\ll r\log(2Cr).
$$

This proves (11) for bounded $r$. It also suffices whenever
$C\ge c r L$ for a fixed positive $c$, with a constant depending
only on $c$. To see this write $C=c r L u$ with $u\ge1$ and use
$\log(2Cr)\ll_c L+\log u\ll_c L\sqrt u$.

Now set $B=\lceil K\sqrt{Cr/L}\rceil$ for a sufficiently large
**absolute** $K$. If $B\ge r$ and $r\ge2$ then $C\ge rL/(4K^2)$,
already covered. In the remaining case $C=O(r L)$, all coordinate
and exponent descriptions in §4 cost $O(L)$ bits each. Take
$t_0=(\log r)/4$ as before. For large $r$, $r^{1/4}<B$ and
$t_0\ge L/8$. Sections 2–4 are unchanged apart from these parameters.

In §5 take $q=\lceil8r/B\rceil$ and $m=\lceil8Cq\rceil$. We may
assume $s\ge16q$. In increasing time order group the eligible positions
into disjoint successive groups of $q$, dropping the last unfinished
group. There are at least $s/(2q)-1$ groups, and at most $N/m$
have span greater than $m$, counting both endpoints. Hence at least
$s/(4q)$ groups fit in $m$ slots. Use the exact interval from first
to last selected position of each such group as a window. Record its
length, parity word and the $q$ offsets as a bit mask, all in $O(m)$
bits, together with the pivot offset and description. This gives
at most $D\exp(O(m+BL))=D\exp(O(\sqrt{CrL}))$ descriptions.

Count marks only at those $q$ slots. There are at least $qBt\ge8rt$
weighted marks. The candidate list also uses only pairs of recorded
slots, so its total weight now satisfies

$$
M\le (\log3)q^2m/2,\qquad
\frac{MB}{r^2t}\ll\frac{Cr}{B^2 L}\le K^{-2}.
$$

The implicit constant is absolute since $q\le9r/B$, $m\le9Cq$.
Choosing $K$ large gives (10). The overlap argument in §6 works
word for word, with $M/(rt)$ polynomial in $r$ because $C=O(rL)$.
The factor $4q$ from counting windows is also polynomial. This proves
(11), including $r=0$ by the direct argument in §1. $\square$

The argument is a paper proof. It has not been formalized in Lean.

## Finite checks

The [standard-library Python checker](../experiments/rank_compression.py)
prints [these results](../experiments/rank_compression_results.json).
Starting at 6171 it groups the 97 odd states through 1 by cosets of
$\langle106913/5,13/5\rangle$. The two nonzero rare difference columns,
for 19 and 331, coincide. Selecting 19 removes just 106913. The
remaining pairs within labels are $(125,325)$ and $(91,35)$, with
only 5 and 13 varying and difference rank one.

Separately, a rational example of (3) uses nine rows in three
dimensions. For $B=1$ the checker exhausts all 117 sets of weight
at most one, verifies the average potential inequality over 390
candidate projections in 156 steps, and checks (6) as a quadratic-form
bound for 472 pairs sharing a list, including pairs of identical sets.
It uses exact fractions and principal minors. These finite tests
illustrate the reductions. They do not verify the asymptotic theorem.
