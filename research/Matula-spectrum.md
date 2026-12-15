# Prime indices and the two-point spectrum of Collatz trees

15 December 2026 · [Prime and index](Prime-index-meetings.md) ·
[Prime-start law](Matula-prime-starts.md) · [Edge extremes](Matula-envelope.md) ·
[Prime count along one path](Prime-witness-count.md) ·
[Code](../experiments/matula_orbits.py) · [Samples](../experiments/matula_orbits_results.json)

Write $p_j$ for the $j$th prime, $p_1=2$. The Matula–Göbel tree of 1 is a
single root. At the root of $n$, attach one copy of the tree of $j$ for
each factor $p_j$ of $n$, counting multiplicity. The edge count satisfies

$$
g(1)=0,\qquad g(mn)=g(m)+g(n),\qquad g(p_j)=1+g(j).
$$

Thus $2,3,5$ have $1,2,3$ edges. The trees of 5 and 7 both have three edges.
The tree of 5 extends the tree of 3 and 7 extends that
of $4=2^2$. The latter branches. See [Deutsch](https://arxiv.org/abs/1111.4288)
and [Burgos](https://arxiv.org/abs/1305.5518) for the classical encoding.

Let $T$ halve even inputs and take odd inputs to $(3n+1)/2$.
Fix an irrational $\theta$, put $z=\exp(2\pi i\theta)$ and $f(n)=z^{g(n)}$.
Multiplication now superposes phases by addition of angles. Moving from
an index to its prime always rotates by $z$, since $f(p_n)=zf(n)$.

## The correlation law

There is a set $\mathcal X_\theta$ of integer cutoffs of **upper logarithmic
density one**, meaning $\limsup_{Y\to\infty}(\log Y)^{-1}
\sum_{X\le Y,\ X\in\mathcal X_\theta}1/X=1$. For every fixed $i,h\ge0$,

$$
\lim_{\substack{X\to\infty\\X\in\mathcal X_\theta}}
\frac1X\sum_{n\le X} f(T^{i+h}n)\overline{f(T^i n)}
=\left(\frac{\bar z}{2}\right)^h. \tag{1}
$$

These are ordinary averages over **starting integers** at the indicated
cutoffs. The limsup in the definition matters. We do not prove convergence
through every cutoff, nor do we average along one orbit.

More precisely, condition on any one fixed parity prefix covering the two
observations. If there is an odd input between the two observations
(including time $i$, excluding time $i+h$), their phases converge jointly
to uniform measure on the two-torus. If all those inputs are even, the
second phase is exactly the first times $z^{-h}$. The first phase alone
is uniform in the limit in either case. No higher-order independence is
asserted.

For every length $r$ each binary word determines exactly one class modulo
$2^r$. Indeed, when one more bit is requested, the two lifts of the
current class change $T^r n$ by an odd number. Thus the all-halving
case has frequency $2^{-h}$, proving (1) from the conditional statement.
For $i=0$ the same correlation with $f(p_n)$ in place of $f(n)$ gains
a factor $\bar z$. Here the orbit is run from the **index** $n$.

With the convention $R(h)=\int e^{2\pi i h u}S(u)\,du$ on the unit circle,
the limiting second moments in (1) have the Poisson kernel as density,

$$
S(u)=\frac{1-1/4}{1+1/4-\cos(2\pi(u+\theta))}.
$$

Expand two geometric series or take the Fourier coefficients directly.
In particular the spectrum has no atom. The correlation comes entirely
from uninterrupted halving. These are ensemble second moments.

## Proof of the conditional statement

Use [Klurman, Mangerel and Teräväinen, *On Elliott's conjecture and
applications*](https://arxiv.org/pdf/2304.05344), abbreviated KMT below.
Write

$$
\mathbb D(F,G;x)^2=\sum_{p\le x}(1-\Re(F(p)\overline{G(p)}))/p
$$

and use two endpoints for the corresponding sum over an interval of primes.
All multiplicative functions used below are bounded by one in modulus.

**Common scales.** Let $A(x)=\log\log\log x$ for large $x$. For each
integer $K\ge1$ there are arbitrarily large $x$ with

$$
\min_{1\le k\le K}\ \inf_{q\le 2A(x),\ \chi\bmod q,\ |t|\le 2xA(x)}
\mathbb D(f^k,\chi(n)n^{it};x)\ \ge 2A(x). \tag{2}
$$

Indeed suppose otherwise and put $L=\operatorname{lcm}(1,\ldots,K)$.
Raising each approximation to power $L/k$ increases the distance by at
most $L$ by the chord inequality, also at primes dividing $q$. For every
large $x$ this gives squared distance $O_K(A(x)^2)=o(\log\log x)$ for
$f^L$ with modulus at most $(\log x)^2$ and frequency at most $x^2$.
By KMT Lemma 6.1 with exponent 2, some **fixed** character $\chi$ and
real $t$ then give distance $o(1)$ on $(x^{\eta(x)},x]$ along arbitrarily
large $x$, where $\eta(x)\to0$.

Let $d$ be the order of $\chi$. On those intervals, after raising to $d$,
the sum of $|f(p)^{Ld}-p^{idt}|^2/p$ tends to zero. Fix any integer $b\ge1$.
For $x^{1/3}<p_n\le x^{1/2}$, both $p_n$ and $p_{bn}$ lie in the interval
for large $x$. The prime number theorem gives $p_{bn}/p_n\to b$, so the
two weights are comparable for fixed $b$. The reciprocal prime mass of
this range tends to $\log(3/2)>0$. Comparing the two approximations
in weighted mean square and using $f(p_{bn})/f(p_n)=f(b)$ gives

$$
f(b)^{Ld}=b^{idt}.
$$

Use $b=2,3,5$. Since $g(2),g(3),g(5)=1,2,3$, both $dt\log(3/4)$
and $dt\log(5/8)$ belong to $2\pi\mathbb Z$. Unique factorization rules
out a rational ratio of these logs, so $t=0$, contradicting $z^{Ld}\ne1$.
This is the step that uses the recursion through prime **indices**.

**From the scales to ordinary means.** At the scales (2), any fixed
Dirichlet twist of $f^k$ for $1\le |k|\le K$, with arbitrary modifications
at finitely many primes or higher prime powers, still meets the KMT
Theorem 7.1 threshold with function $A_0(x)=\sqrt{A(x)}$ for large $x$.
Conjugate for negative $k$. Absorb the twist into the test character,
multiplying its modulus by a fixed number, and allow $O(1)$ change in
squared distance. Here and below modifications preserve multiplicativity
and the unit bound.

Specifically, for such a factor $F$, any fixed multiplicative $G$ and
distinct fixed positive shifts $h_1,h_2$, the consequence used is

$$
\frac1{\log x}\sum_{N\le x}\frac1N
\left|\frac1N\sum_{m\le N}F(m+h_1)G(m+h_2)\right|=o(1)
$$

as $x$ tends to infinity through (2). See KMT equation (7.8) in the
proof of Theorem 7.1 and its use in Theorem 1.2. We use the harmonic
outer weight explicitly. Fixed shifts of the summation range change
the inner mean by $O(1/N)$. A single factor is allowed by taking $G=1$.

**Affine forms.** For positive slopes $a,c$ and nonnegative integer
intercepts $b,d$, set $m=c(an+b)$ and $\Delta=ad-bc$. Then
$m+\Delta=a(cn+d)$. If $\Delta\ne0$, the average of
$f(an+b)^k f(cn+d)^\ell$ reduces, up to constant factors, to a shifted
pair at $m,m+\Delta$ with $m\equiv bc\bmod ac$. Negative powers here
mean conjugate powers. The residue restriction is a finite linear
combination of multiplicative functions, each a character away from
finitely many primes. To see this for a class $R\bmod M$, put
$D=\gcd(R,M)$. Require $D\mid m$ and expand $m/D\equiv R/D\bmod M/D$
by character orthogonality. At $p^e\parallel D$ the factor
$\mathbf1_{v\ge e}\chi(p^{v-e})$ (zero below $e$) is a difference of
two bounded local functions taking value 1 at $v=0$. Expand the product.
This also handles zero classes. Multiplication by $f^k$ preserves the
required form. If $k=0$ and $\ell\ne0$, the second factor supplies the
distance hypothesis.

For a single nonzero mode on one affine form, use the same progression
expansion and the constant second factor. The conclusion above transfers
from the mean of length $N$ to lengths $N=qX+b'$ for fixed $q>0$ and
fixed integer $b'$ by positivity of the outer sum, $1/X\ll_q1/N$ for
large $X$, and the negligible harmonic mass between $x$ and $qx+O(1)$.
Hence the absolute ordinary means for the original forms have harmonic
average tending to zero along (2).

**One set of cutoffs.** Enumerate the countably many fixed tests. At
stage $j$ take $K$ large enough for the first $j$ tests and choose $x_j$
in (2) so that their summed harmonic mean is below $j^{-2}$ and
$\log x_{j-1}/\log x_j<1/j$. In $(x_{j-1},x_j]$ retain cutoffs where
each test has magnitude at most $1/j$. Markov's inequality gives upper
logarithmic density one for their union. Every fixed test vanishes along
it. This avoids intersecting arbitrary upper-density-one sets.

Finally on a length-$r$ parity class write $n=2^r m+b$. Both observations
are positive-slope integral affine forms in $m$. Over the intervening
$h$ steps we have $2^h T^{i+h}n=3^s T^i n+C$ with $C>0$ exactly when
$s>0$, by iteration. Thus the forms are nonproportional precisely in the
odd-input case. The affine estimates and Weyl's criterion give the joint
law. For cutoffs $\lfloor (X-b)/2^r\rfloor$ the same harmonic argument
works, since a fixed length is used at most $2^r$ times with comparable
weights. Include these rescaled tests in the enumeration above.

## Finite check

For $\theta=\sqrt2-1$ the table gives magnitudes of average phase
differences $f(T^h n)\overline{f(n)}$ through $10^6$. The fourth
column keeps starts having at least one odd input in the first $h$ steps.
The last column uses all 78,498 prime starts, including 2.

|Lag|Integer prediction|All starts|Including an odd step|Prime starts|
|---:|---:|---:|---:|---:|
|1|0.500000|0.499397|0.001269|0.003299|
|2|0.250000|0.250045|0.000956|0.003859|
|3|0.125000|0.125341|0.001191|0.001833|
|4|0.062500|0.062515|0.002354|0.001568|
|5|0.031250|0.031326|0.001603|0.003855|
|6|0.015625|0.015101|0.001359|0.002220|

The prime column is exploratory. A [separate argument](Matula-prime-starts.md)
gives Gaussian marginals for prime starts at a different normalization.
It does not give the prime two-point spectrum. The arguments here are
paper proofs with external inputs, without a priority claim or Lean verification.
