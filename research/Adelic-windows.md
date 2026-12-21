# When a short recurrence forces a Collatz return

21 December 2026 · [Binary carries](Carry-window-tensors.md) · [Cycles and the three-site tensor](Adelic-cycles.md) · [Expanding-line colors](Expanding-line-rank.md) · [Exact checks](../experiments/adelic_windows.py)

An observation at time $i$ is the **ordered** vector $(x_i,\ldots,x_{i+k})$.
Stack these vectors, shifting one step at a time. A column relation must hold at
every time with the same coefficients. This retains a constraint lost in the
[three-label normal form](Tensor-normal-form.md). We first prove a finite
criterion for such a relation to force a return. We then charge all its modular
versions to the size of one integer minor.

The argument gives a necessary rank growth rate for a divergent orbit and a
sufficient test for boundedness of an individual start. Finding the required
rank defect for all positive starts is open. Boundedness still allows cycles.

## 1. A test on one prefix

Write $2x_{i+1}=3^{a_i}x_i+q a_i$, where $a_i=x_i\bmod 2$, $q$ is a
positive odd integer, and $m=x_0>0$ is integral. Take $q=1$ for ordinary
shortened Collatz. For $N$ steps, including the last output, set

$$
 H_{N,k}(x)=(x_{i+j})_{0\le i\le N-k,\ 0\le j\le k},\qquad
 g=3/2,\qquad B(k)=k(k+3)/2.
$$

**Finite rank test.** Let $1\le k\le N$ and assume

$$
 N\ge B(k),\qquad
 2^{N-2k+2}> k^{k/2}(m+q)^k g^{k(k-1)}.                    \tag{1}
$$

If $H_{N,k}$ has rank at most $k$ over $\mathbb Q$, the actual orbit is
periodic from some index $a<k$ onwards. Its periodic tail has rational
linear recurrence order at most $k-a$.

More precisely, take any nonzero relation, starting at column $a$ and
ending at column $a+d$. Both end coefficients must be nonzero, and $d\ge1$.
The rows give a rational recurrence of order $d$ on the stretch
$x_a,\ldots,x_{N-k+a+d}$. It sees $L=N-k+d$ steps from $x_a$, even
when the relation misses the last column. Extend this stretch by the recurrence
to $y_0,y_1,\ldots$. Take its **least** recurrence order $r\le d$, and set

$$
 A=(y_{i+j})_{0\le i,j<r},\qquad \delta=\det A.
$$

The following generally cheaper conditions suffice in place of (1):

$$
 L\ge B(r),\qquad 2^{L-2r+2}\nmid \delta.                     \tag{2}
$$

All the entries of $A$ are in the observed stretch. The valuation test in (2) matters even when the absolute determinant is large.

**Implementation.** Equivalently take the *first dependent column* $r$, starting at zero, and fit the monic relation with the preceding columns. In this formulation $a=0$ and $L=N-k+r$. The fitted solution has least order $r$ since the preceding columns are independent. Its constant coefficient can be zero, so use (2) for eventual periodicity. For periodicity from a specified offset, trim the zero coefficients as above. The checker reports both the length and determinant. For $m=3,q=1,N=27,k=6$, the first dependence is at six, $\delta=243$, and (2) certifies a return. For $m=4096,N=12,k=1$ the determinant is exactly $2^{12}$. Extending the halving relation would send $1$ to $1/2$, whereas the orbit goes to $2$. The test correctly declines that extension.

### Why every later pair follows a branch

A delay vector of $r$ consecutive $y$'s evolves by a fixed linear map. The
quantity

$$
 F_i=(2y_{i+1}-y_i)(2y_{i+1}-3y_i-q)
$$

is a linear functional of the $r$ linear and $r(r+1)/2$ quadratic monomials
in that vector. These monomials also evolve by a fixed linear map, of size
$B(r)$. By Cayley–Hamilton, the first $B(r)$ zeros imply $F_i=0$ forever.
This is the finite polynomial argument used for a different alphabet in
[imperfect repetitions](Drop-imperfect-repetitions.md). Here the conclusion
still allows the wrong branch at an integer, followed by fractions.

### The cost of choosing a wrong branch

The first $r$ shifts of $y$ are independent by minimality. Every combination
of them satisfies the recurrence, so vanishing in its first $r$ positions
would imply vanishing everywhere. This proves $\delta\ne0$. In particular,
for each $h$ with $y_h,\ldots,y_{h+r-1}$ integral, Cramer's rule gives
integers $b_j(h)$ satisfying

$$
 \delta y_{i+h}=\sum_{j=0}^{r-1} b_j(h)y_{i+j}\quad (i\ge0).     \tag{3}
$$

Solve on the first $r$ rows and extend by the same recurrence. Choose
$h=L-r+1$. If the first noninteger occurs at time $t$, then
$y_{t+j}$ has odd numerator over **exactly** $2^{j+1}$. Indeed both
branch slopes have odd numerator before halving, and the additive
correction contributes an even numerator once the input is fractional.
Set $i=t$ in (3) and multiply by $2^{h+1}$. The left side is $\delta$
times an odd integer. Every term on the right is divisible by
$2^{h-r+1}=2^{L-2r+2}$. This contradicts (2).

Thus all $y_i$ are integral. Since $q$ is odd, exactly one branch yields
an integer output, so this is the original orbit from $a$. To see that it
repeats, choose two delay vectors congruent modulo $2|\delta|$ by the
pigeonhole principle. Equation (3) now applies at *every* $h$, so all
subsequent parities agree at the two starts. [Parity coding](../lean/ColoredCarry/ParityCoding.lean)
makes their difference divisible by every power of two, hence zero.
Finally the original recurrence has nonzero constant coefficient. It
propagates an equality of tails backwards to index zero of $y$.

### A seed-only bound and a converse

We have $x_i+q\le (m+q)g^i$. Factoring $g^i$ from row $i$ and $g^j$ from
column $j$ before using Hadamard gives

$$
 |\delta|\le r^{r/2}(m+q)^r g^{r(a+r-1)}
          \le k^{k/2}(m+q)^k g^{k(k-1)} .
$$

Also $L\ge B(r)$ since $B(k)-B(r)\ge k-r$, and
$L-2r+2\ge N-2k+2$. This proves the test. Conversely if $x_i=x_{i+t}$
for all $i\ge a$ and $t>0$, columns $a$ and $a+t$ agree whenever they
are present. Thus the test eventually succeeds for every bounded positive
orbit if $k$ tends to infinity slowly enough for (1).

### A second seed bound by separating the two types of roots

There is a sharper asymptotic option in (1). Still require $N\ge B(k)$, but one may replace its second condition by

$$
                   2^{N-k+1}>(m+q)3^{k-1}.                       \tag{1'}
$$

Here is the proof, independent of the tensor theorems. Use the trimmed relation and $r,L,a$ above. The branch equations hold forever. It suffices to rule out a first fractional value $y_t$, since the integral case was settled using (3).

Suppose it occurs. The odd integers $u_j=2^{j+1}y_{t+j}$ form a rational linear recurrence sequence. This follows by multiplying a recurrence for $y$ by the corresponding power of two. They are eventually periodic modulo four. Indeed (3), applied to their own least-order recurrence and nonzero leading determinant $\delta'$, clears all shifts of $u$ at once. Two delay vectors congruent modulo $4|\delta'|$ give congruent values modulo four at every later offset.

Write the branches after $t$ as $\epsilon_j\in\{0,1\}$. For $j\ge1$,

$$
 u_{j+1}=3^{\epsilon_j}u_j+2^{j+1}q\epsilon_j
          \equiv3^{\epsilon_j}u_j\pmod4 .
$$

Since $u_j$ is odd, the two residues are distinct. Thus the branches are eventually periodic with some period $h$, with $s$ ones per period. On the tail, $2^h y_{i+h}-3^s y_i$ is periodic of period $h$ because it depends only on the next $h$ branches. Consequently, for the forward shift $S$,

$$
                  (S^h-1)((2S)^h-3^s)y=0.
$$

This holds back to index zero, since the left side satisfies the original trimmed recurrence with nonzero end coefficients. The least monic recurrence polynomial divides the displayed product by division with remainder. The factors are coprime since $2^h\ne3^s$. Up to a nonzero scalar the least polynomial is therefore $f(S)g_0(2S)$, with $f$ a monic divisor of $X^h-1$ and $g_0$ a monic divisor of $X^h-3^s$. Both have integer coefficients by Gauss's lemma. Write $j_0=\deg f$, $b=\deg g_0$, so $j_0+b=r$. We have $b>0$ since otherwise $y$ is periodic, impossible for a tail with doubling denominators.

Put $v_i=(f(S)y)_i$ and $w_i=2^i v_i$. Then $g_0(S)w=0$, with odd constant coefficient. For $0\le i\le L-j_0$, $v_i$ is integral. The last $b$ of these $w_i$ are divisible by $2^{L-r+1}$. Propagate that divisibility backwards using the odd constant coefficient. Since every root of $f$ has modulus one, its coefficients are bounded in absolute value by the corresponding binomial coefficients. For $0\le i<b$,

$$
 |w_i|\le(m+q)g^a\,3^i(1+g)^{j_0}
 \le(m+q)3^{k-1}<2^{N-k+1}\le2^{L-r+1}.
$$

Here $a+j_0+b\le k$. Thus the first $b$ terms of $w$ vanish. This forces $f(S)y=0$, contradicting minimality. This proves (1').

For any fixed nonrepeating start, all $k\le c\sqrt N$ eventually give full column rank for each $c<\sqrt2$. Thus the balanced Hankel matrix with $\lfloor N/2\rfloor+1$ columns has rank at least $(\sqrt2-o(1))\sqrt N$ by the following lemma.

**Shift lemma.** For fixed $N$ the rank of $H_{N,j}$ is nondecreasing
for $0\le j\le\lfloor N/2\rfloor$. Indeed, if $K_j$ is its kernel as
polynomials of degree at most $j$, then $K_j+XK_j\subseteq K_{j+1}$.
If $K_j\ne0$, the latter space has dimension at least $\dim K_j+1$
by considering a polynomial of maximal degree in $K_j$. From then on
the ranks cannot increase. If the rank ever strictly decreased before
the midpoint it could never recover at the transposed width $N-j$,
which has the same rank as at $j$. A first strict decrease from a zero
kernel also produces a nonzero kernel and leads to the same contradiction.

## 2. Simultaneous prime-power measurements

This uses the matrix case of [OpenAI, *Simultaneous adelic comparison
and arithmetic tensor geometry*, December 14, 2026, introduction and
Theorem 1.3](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex).
The matrix inequalities here have elementary proofs. The
[three-site application](Adelic-cycles.md) specifies what uses the full
external preprint. Logs in the rest of this note are binary.

For any nonzero integer matrix $H$ let $s_1\mid\cdots\mid s_R$ be its
positive Smith factors. Put

$$
 \rho_{p,h}(H)=\#\{j:v_p(s_j)<h\},\qquad
 P_{p,\lambda}(H)=\log\sum_{j=1}^R p^{-\lambda v_p(s_j)} .
$$

At distance one, $P$ is the local tensor value and $\log R$ the geometric
one. Reduction modulo $p$ gives rank $\rho_{p,1}$. At larger depth,
$\rho_{p,h}$ is the minimum number of generators of the column image over
$\mathbb Z/p^h$. In Smith coordinates each surviving cyclic summand needs
one generator, as is seen by reducing the **image module** modulo its
multiple by $p$. Reducing the original matrix modulo $p$ instead would
miss deeper layers. A recurrence of order $b$ valid on the observed
interval with unit last coefficient modulo $p^h$ gives $\rho_{p,h}\le b$:
each later column is a combination of its $b$ predecessors.

For any nonzero $R$-rowed square minor $\Delta$ we have

$$
 \begin{aligned}
 \sum_p (\log R-P_{p,\lambda}(H))
 &\le \frac{\lambda}{R}
       \sum_{p,h\ge1}(R-\rho_{p,h}(H))\log p\\
 &=\frac{\lambda}{R}\log(s_1\cdots s_R)
 \le\frac{\lambda}{R}\log|\Delta| .                        \tag{4}
 \end{aligned}
$$

The notation in the double sum means primes $p$ and depths $h\ge1$.
Use arithmetic–geometric mean at each prime, count valuations layer by
layer, then use divisibility of every maximal minor by the determinantal
divisor. The first bound is sharp to first order as $\lambda\downarrow0$.
This is the zero-error regime with integral entries, no denominators
and the same matrix at every prime. No independence or choice of
different words for different primes enters.

For a nonrepeating positive start satisfying (1), $R=k+1$.
Take any nonzero maximal minor of the observed matrix. With
$X=\max_{0\le i\le N} x_i$, its absolute value is at most
$R^{R/2}X^R$. Consequently if $\mathcal B$ is **any** collection of
layers admitting recurrences of order $\le(1-\eta)R$, $0<\eta\le1$,

$$
 \boxed{\quad\eta\sum_{(p,h)\in\mathcal B}\log p
       \le \log X+\tfrac12\log R .\quad}                    \tag{5}
$$

One may use $X\le(m+q)g^N$. Individual recurrences may depend on
the layer. All layers through $h$ count when a relation works modulo
$p^h$. If $X$ is not a priori known, the following version only needs
the initial state and the step count.

**A concrete target for boundedness.** Take $k=\lfloor\sqrt N\rfloor$
at a fixed seed and $q=1$. Suppose for some sufficiently large $N$
satisfying (1) we can produce recurrences of order at most $(k+1)/2$
modulo prime powers with least common multiple $M$ satisfying

$$
 M>(k+1)(m+1)^2(9/4)^N .
$$

Then the orbit repeats. For instance, one could try powers of two and
three with unrelated recurrence coefficients, or many odd primes.
The least common multiple counts a shared layer only once. Every
eventually periodic orbit has such recurrences at all sufficiently large
scales by the column equality above. The missing direction is to force
them from the dynamics **before** assuming a repeat. A recurrence that
varies from row to row does not meet the test.

## 3. The colored lattice

For the unscaled Eisenstein orbit in the [manuscript](../paper/colored_carry_geometry.tex)
use the entries $z_i\in\mathbb Z[\omega]$ themselves and rank over
$\mathbb Q(\omega)$. For a nonzero seed replace $m$ by $|z_0|$, $q$ by
$1$ and $B(r)$ by $\binom{r+4}{4}-1$ in (1) and (2). Replace $F_i$ by

$$
 (2y_{i+1}-y_i)\prod_{u\in\{1,\omega,\omega^2\}}
          (2y_{i+1}-3y_i-u).
$$

The linear evolution now uses monomials of degrees one through four.
The prime $2$ is inert, so a first nonintegral value still has denominator
exactly two and the same argument at (3) works in the ring. A nonzero
Eisenstein integer has modulus at least one. Pigeonholing modulo the
nonzero ideal $(2\delta)$ gives matching future digits since the four
branches have different input classes. Subtracting equal branches shows
the difference of starts is in $2^j\mathbb Z[\omega]$ for every $j$,
hence zero. This proves the colored rank test. A nonzero seed cannot
reach zero: the nonzero corrections are units and cannot cancel a
multiple of three. On the scalar axis the quadratic test remains stronger.

## Scope

[Hankel.lean](../lean/ColoredCarry/Hankel.lean) checks the scalar finite recurrence criterion (2), including the rational continuation and integrality argument. [HankelRank.lean](../lean/ColoredCarry/HankelRank.lean) constructs the first dependence, assuming the length cutoff for $k$ and the valuation check at all nonzero leading determinants of size at most $k$. The height estimates, (1'), asymptotics and the raw Eisenstein extension here are paper proofs. [A different record](Carry-window-tensors.md) removes the height check altogether, also for the colored lattice, with Lean proofs.

This note concerns one time series. The
[Hankel test for basin labels](https://github.com/antoshashakov/collatz-atg/blob/c0ad8227e27cd793cbccd3b975a06d8e9d5ab195/rigidity/hankel-windows.md)
concerns labels at consecutive **different seeds**. Its hypotheses and
rank lower bound do not transfer to these rows. No priority is claimed.
