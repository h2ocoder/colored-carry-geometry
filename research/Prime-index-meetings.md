# A prime and its index on the Collatz graph

15 December 2026. Write $p_n$ for the $n$th prime, starting with $p_1=2$.
Use $T(x)=x/2$ at even inputs and $T(x)=(3x+1)/2$ at odd inputs.
All logs are natural unless a base is shown.

[Exact experiment](../experiments/prime_index_meetings.py) ·
[Counts](../experiments/prime_index_meetings_results.json) ·
[Prime parents](Prime-parent-modes.md) ·
[Inverse depth](Inverse-residue-depth.md) ·
[Tree spectrum](Matula-spectrum.md) · [Prime support along one path](Prime-witness-count.md)

## A local freedom and a long separation

We can prescribe any fixed finite parity prefix of $n$ and, independently,
any fixed finite odd-start parity prefix of $p_n$. Infinitely many pairs
realize both. Even so, a common value of the two orbits typically requires
long paths. Here are the precise quantifiers.

**Finite prefixes.** For any $d,q\ge 1$, any index class $a\bmod d$ and any
unit class $b\bmod q$, infinitely many $n$ have $n\equiv a\bmod d$ and
$p_n\equiv b\bmod q$. For $q\ge3$ use [Shiu's theorem on strings of
congruent primes](https://doi.org/10.1112/S0024610799007863). Arbitrarily
long strings in the prescribed class contain arbitrarily many positions
in the desired index class. Smaller moduli are immediate. Finite parity
coding gives the prefix statement by taking powers of two. Indeed each
word of length $k$ fixes one class modulo $2^k$ by its affine formula,
and the first bit specifies its parity. A compatible odd-modulus condition
on either number may be added by CRT, keeping the prime class reduced.
This proves existence. No uniform limiting law conditional on an index
class is needed. Primality of the index is a different restriction.

**Separation theorem.** Fix $0<c<c_* = 2/\log(4/3)$. For some $\eta,\kappa>0$
depending on $c$, all but $O_c(X^{1-\kappa})$ indices $X\le n<2X$ satisfy

$$
 \min_{0\le i,j\le \lfloor c\log n\rfloor}
 \left|\log\frac{T^i(n)}{T^j(p_n)}\right| > X^{-\eta}.
$$

The clocks can be different. In particular, the two sets of states are
disjoint through these horizons for a density-one set of indices. The same
conclusion holds for a relative density-one set of *prime indices*, by
the prime number theorem. The proof below also applies to any fixed number
of iterations of the operation $n\mapsto p_n$.

## Why the prime's index appears in the Fourier phase

Write $s_i(x)$ for the number of odd inputs before step $i$. Exactly,

$$
 \log T^i(x)=\log x-i\log 2+s_i(x)\log 3+E_i(x),\qquad
 E_i(x)=\sum_{\substack{0\le r<i\\T^r(x)\ \mathrm{odd}}}
 \log\left(1+\frac{1}{3T^r(x)}\right).
$$

If the preceding states are at least $L$, then $0\le E_i\le i/(3L)$.
For the character $f_k(x)=\exp(2\pi i k\log_3 x)$, $k$ an integer, the
odd count disappears. At equal times both orbits undergo the same
rotation, leaving

$$
 f_k(T^i(p_n))\overline{f_k(T^i(n))}
 = f_k(p_n/n)\exp(2\pi i k(E_i(p_n)-E_i(n))/\log 3).
$$

Thus on a high segment their relative phase is almost constant.
By the prime number theorem $f_k(p_n/n)=f_k(\log n)+o(1)$ for fixed $k$.
The starting phase varies with the scale. Its approximation by
$f_k(\log n)$ is too coarse for the quantitative separation proof.
See also [the one-orbit phase identity](Phase-reciprocal-budget.md).

## Proof of the separation theorem

**High segments.** Set $\lambda=\log(2/\sqrt3)$, so $c_*=1/\lambda$,
and put $\delta=(1-c\lambda)/2>0$.
[Inselmann, Definition 2.6 and Theorem 2.18](https://arxiv.org/pdf/2402.03276)
give, with $O(Y^{1-D})$ exceptions among integers $m\le Y$ for some $D>0$,
the simultaneous lower bound

$$
 T^i(m)\ge m^{1-\delta}(\sqrt3/2)^i,\qquad 0\le i\le c_*\log m.
$$

The power saving is essential when restricting to prime values.
Both $m=n$ and $m=p_n$ lie in $[X,O(X\log X)]$ and are injective functions
of $n$. Thus outside $O(X^{1-D/2})$ indices both paths stay above
$X^\delta$ through $\lfloor c\log n\rfloor$. The errors $E_i$ are
$O_c(X^{-\delta}\log X)$ there.

**Spacing of the starting ratios.** Write $F(t)=\log(t/\pi(t))$ for
$t>2$, using the prime counting function. At a prime $p_n$ this is
exactly $\log(p_n/n)$. In the range $t\asymp Y$, for $u<v$ with
$h=v-u\ge Y^{7/10}$, we claim

$$
 F(v)-F(u)\gg \frac{h}{Y\log Y}. \tag{1}
$$

By the prime number theorem with error term (for example
[Fiori, Kadiri and Swidinsky](https://arxiv.org/abs/2206.12557)),
$\pi(u)\ge u/\log u +u/(2\log^2 u)$ for large $u$.
Partition $(u,v]$ into equal pieces of length comparable to $Y^{0.65}$
(up to integer rounding). At each left endpoint $t\asymp Y$ these lengths
lie between $t^{17/30+0.04}$ and $t^{0.99}$ for large $Y$.
[Guth and Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552)
then yields

$$
 \pi(v)-\pi(u)\le h/\log u+O(h/\log^3 u).
$$

Consequently $(\pi(v)-\pi(u))/\pi(u)\le(h/u)(1-c_0/\log u)$
with an absolute $c_0>0$. Compare the logarithms of one plus this
quantity and one plus $h/u$, using $h/u=O(1)$, to obtain (1).
No monotonicity on shorter intervals is assumed.

For any interval of width $w$, the primes $p_n$ whose $F(p_n)$ lies
inside it have diameter $O(Y^{7/10}+wY\log Y)$ by applying (1) to
the extreme pair. Here $Y=X\log X$. Counting even all integers in this
diameter gives an upper bound for the number of indices.

**Meeting constraint.** Take $\eta=\delta/2$. If some pair of states is
within $X^{-\eta}$ in logarithm on the high segments, the exact identity forces

$$
 \left|F(p_n)-(j-i)\log2-(s_i(n)-s_j(p_n))\log3\right|
 \le 2X^{-\eta}
$$

for large $X$. There are $O_c(\log^2 X)$ possible pairs of integer
coefficients. Apply the spacing bound to every interval of width
$4X^{-\eta}$. The number of exceptional indices is at most

$$
 O_c\big(X^{1-D/2}+\log^2 X\,[Y^{7/10}+X^{-\eta}Y\log Y]\big),
$$

which is $O_c(X^{1-\kappa})$ for some $\kappa>0$. Dyadic summation
gives natural density one. Dividing by the prime count gives the claim
when the index is itself prime.

**Iteration.** Put $P_0(n)=n$, $P_{a+1}(n)=p_{P_a(n)}$. For any fixed
$r$, the first $\lfloor c\log n\rfloor+1$ states from each of
$P_0(n),\ldots,P_r(n)$ form pairwise disjoint sets outside a power-saving
exceptional set. The same lower bound on log separation holds. For a
pair $a<b$ the log ratio is $\sum_{l=a+1}^b F(P_l(n))$.
On the dyadic range $P_l(n)\asymp X\log^l X$ and all these sequences
are strictly increasing with integer increments at least one.
When two indices differ by at least $X^{0.8}$, each summand increases
by (1), by at least a constant times the index difference divided
by $X\log^{r+1} X$. Hence a width-$w$ interval contains at most
$O_r(X^{0.8}+wX\log^{r+1}X)$ possible indices. Use the same union bound
and the same injective transfer of Inselmann's estimate up to
$O_r(X\log^r X)$. There are only finitely many pairs. The statement
concerns different starts, with no claim of distinctness within a path.

**Growing number of iterates.** In fact for some $a=a(c)>0$ the same
pairwise conclusion holds simultaneously up to
$r=\lfloor a\log X/\log\log X\rfloor$. To see this choose
$0<\epsilon<\min(1/10,D/4,\eta/2)$, and take $a=\epsilon/4$.
For large $X$ all iterates under consideration are at most $X^{1+\epsilon}$.
Indeed, up to this ceiling each multiplication factor $p_t/t$ is at most
$C\log X$ by the prime number theorem, and
$2X(C\log X)^r<X^{1+\epsilon}$. The exceptional count for the high
segments is at most $(r+1)O(X^{(1+\epsilon)(1-D)})$ by injectivity.

For any $X\le u<v\le X^{1+\epsilon}$ separated by at least $X^{0.8}$,
(1) gives $F(v)-F(u)\gg(v-u)/(X^{1+\epsilon}\log X)$ if $v\le2u$.
For $v>2u$, split $[u,v]$ at a geometric progression with
$\lceil\log_2(v/u)\rceil$ equal log increments. Each ratio lies in
$[\sqrt2,2]$, so (1) applies to each piece with uniform constants.
Adding gives the same bound. The index separation of $X^{0.8}$ is
preserved by every increasing integer iterate. Thus the interval count
for any pair is now $O(X^{0.8}+w X^{1+\epsilon}\log X)$, enough for
the same power saving with a possibly smaller $\kappa$ even after the
$O(r^2\log^2 X)$ union. This proof gives no useful numerical onset.

## Finite measurements

For $p_{157}=919$ the first shared state, minimizing the larger of the
two clocks, is 20, at times 19 and 77. The index itself is $p_{37}$,
and $37=p_{12}$. For $p_{102}=557$ the first shared state is 29,
at times 5 and 17. Small coincidences also occur, e.g. $T(3)=p_3=5$.

Let $d=\lfloor\log_2 n\rfloor$. Each column counts pairs with any common
value, including time zero, by the indicated horizon on **both** paths.

|Index range|Pairs|$d$|$2d$|$3d$|$4d$|
|---|---:|---:|---:|---:|---:|
|1,000–1,999|1,000|3|43|149|288|
|10,000–19,999|10,000|7|134|863|2,371|
|100,000–199,999|100,000|13|535|5,615|19,466|
|500,000–999,999|500,000|22|1,261|20,931|85,652|

The script also tests the [four-prime obstruction](Prime-parent-modes.md)
on the first million prime targets. There are 13,851 covered targets,
including 6,800 at even indices and 7,051 at odd indices. Of the 78,498
prime indices, 1,122 are covered. The census alone cannot justify an
asymptotic bias. The separation theorem allows many finite exceptions
and supplies no upper bound on meeting times. Whether every such pair
eventually meets is itself a global question. This is a paper argument
with external inputs and reproducible finite tests. Priority is unassessed
and the proofs have not been formalized in Lean.
