# The edge count at a fixed time after a prime start

15 December 2026 · [Two-point spectrum and definitions](Matula-spectrum.md) ·
[Edge extremes](Matula-envelope.md) · [Samples](../experiments/matula_orbits_results.json)

Let $g$ count the edges of the Matula–Göbel tree. Let $C,D>0$ be its
integer mean and variance coefficients from [de la Bretèche and Tenenbaum,
Theorems 1.2–1.4 and (1.22)](https://www.numdam.org/item/10.5802/aif.1797.pdf).
For a uniform integer $n\le X$,

$$
\frac{g(n)-C\log X}{\sqrt{D\log X}}\ \Longrightarrow\ \mathcal N(0,1).
$$

Their centering uses $C\log n$. The average of $\log(X/n)$ is bounded,
so the change is negligible. The function $g$ is in their class by
$g(p_j)=1+g(j)$ and complete additivity. It is not a multiple of $\log$.

**Prime-start claim.** Choose a prime $p\le X$ uniformly. At every fixed time
$h\ge0$ under the shortened Collatz map $T$, the same Gaussian limit holds for

$$
\frac{g(T^h p)-C\log X}{\sqrt{D\log X}} .
$$

For $h\ge1$ we may also condition on any fixed parity prefix beginning odd.
This is a marginal statement at each time. The proof below for $h\ge1$
uses [S. D. Hughes, *Two-point Chowla and multiplicative functions at
shifted primes*, Theorem 3, v1, 9 December 2026](https://arxiv.org/pdf/2612.15815v1).
Treat that recent preprint as an external hypothesis here. No joint
Gaussian law, fixed-frequency cancellation over primes, or statement
about a single prime orbit follows from the marginal result.

## Reduction to affine forms

An odd-start prefix specifies one odd class modulo a power of two. Extend
it to time $h$ if necessary, splitting into finitely many classes.
For $h\ge1$ in each class,
$2^hT^h p=3^s p+b$ with $b>0$. Thus $g(T^h p)=g(3^s p+b)-h$.
We prove the limit for $g(ap+b)$ on primes $p\equiv c\bmod Q$, for
fixed $a,b\ge1$ and $(c,Q)=1$. The adjustment by $h$ is negligible.

For $h=0$, $g(p_j)=g(j)+1$ suffices for unconditioned primes.
For a residue restriction at time zero this alone gives no independence
of $j$ and $p_j\bmod Q$. We therefore state the time-zero conclusion
**only for unrestricted primes**. All times $h\ge1$ allow the prefix
restriction. In the unrestricted case $\log\pi(X)=\log X+O(\log\log X)$,
and the single even prime contributes negligible mass.

## 1. Compare primes with sifted integers

Write $L=\log X$. For fixed real $t$ put

$$
f_X(m)=\exp(itg(m)/\sqrt{DL}),\qquad
\gamma_X(t)=\exp(itCL/\sqrt{DL}-t^2/2).
$$

We seek the mean $\gamma_X(t)+o(1)$, sufficient by the continuity
theorem for characteristic functions. Put $w=L^B$ with fixed $B$ larger
than the exponent in Hughes's theorem and let

$$
\Lambda_w(n)=P_w\mathbf1_{(n,\prod_{q\le w}q)=1},\qquad
P_w=\prod_{q\le w}(1-1/q)^{-1}\ll\log w
$$

with $q$ prime. Theorem 3 gives

$$
\sum_{\substack{p\le X\\ p\equiv c\bmod Q}}(\log p)f_X(ap+b)
=\sum_{\substack{n\le X\\ n\equiv c\bmod Q}}\Lambda_w(n)f_X(an+b)+o(X).
\tag{1}
$$

Indeed the restriction is $m\equiv ac+b\bmod aQ$ on the argument
$m=an+b$. Its indicator is a finite linear combination of unit-bounded
multiplicative functions by the progression expansion in
[the spectrum proof](Matula-spectrum.md). Multiply each by $f_X$ before
applying Theorem 3, which permits dependence on $X$. This also works
for $t=0$. It suffices to show that the right side equals the same
sum at $t=0$ times $\gamma_X(t)$, up to $o(X)$. We use classical
Mertens estimates and the Bombieri–Vinogradov theorem in the remaining
steps.

## 2. Mark an intermediate prime divisor

Take $U=\exp(L^{1/10})$, $V=\exp(L^{3/10})$ and put

$$
H=\sum_{U<\ell\le V}\frac1\ell\sim\tfrac15\log L,\qquad
J(m)=\sum_{\substack{U<\ell\le V\\ \ell\mid m}}1
$$

where $\ell$ runs over primes. With the nonnegative measure in the
right side of (1), of total mass $X/\varphi(Q)+o(X)$, we have

$$
\sum_{\substack{n\le X\\n\equiv c\bmod Q}}
 \Lambda_w(n)\big(J(an+b)-H\big)^2=O(XH).
\tag{2}
$$

Here are details of the uniform error estimates. Set
$K=\lceil\log L\rceil$. For $d=1$, $\ell$, or $\ell\ell'$ with distinct
primes in the marked interval, the extra condition $d\mid an+b$ fixes
one class modulo $d$ coprime in modulus to $aQ$ and every sifting prime.
Apply the two adjacent Bonferroni bounds at depths $K,K+1$ to exclude
$q\mid n$ for $q\le w$, $q\nmid Q$. CRT gives main term
$X/(\varphi(Q)d)$. The discarded product tail before multiplying by
$P_w$ is at most $(e\,O(\log\log w)/K)^K$, smaller than $L^{-A}$ for
any fixed $A$. This follows by bounding the elementary symmetric sum
by the corresponding power of the reciprocal sum divided by $K!$.
The accumulated counting error per $d$ is $O(P_w w^{K+1})$.
Even multiplied by $O(V^2(1+H)^2)$ this is $X^{o(1)}$.
The product-tail errors retain their $X/d$ factor and sum to $o(X)$
on choosing $A$ large. Expanding the square now gives (2), with diagonal
variance at most $H$ after normalization.

By Cauchy–Schwarz insert $J(an+b)/H$ in (1) for a cost $o(X)$.
In each summand factor $an+b=\ell r$. Complete additivity and
$g(\ell)\ll\log\ell$ from [the edge bound](Matula-envelope.md) give
$f_X(\ell)=1+O_t(L^{-1/5})$ uniformly. Removing that factor costs
$o(X)$, using (2) for the total mass with the inserted weight.

## 3. Average the marked prime at fixed cofactor

Set $Y_r=\min(V,(aX+b)/r)$. Keep only $r$ with $Y_r>U$.
For large $X$ every $\ell>U$ exceeds the fixed lower endpoint
needed for $(\ell r-b)/a\ge1$ when integral.
The remaining sum is

$$
\frac1H\sum_r f_X(r)
\sum_{\substack{U<\ell\le Y_r\\\ell r\equiv ac+b\bmod aQ}}
\Lambda_w((\ell r-b)/a).
\tag{3}
$$

Let $S$ be the finite set of primes dividing $2aQb$ and
$M=aQ\prod_{q\in S}q$. Among units $u\bmod M$ let $\alpha(r)$ be the
fraction satisfying
$ur\equiv ac+b\bmod aQ$ and $ur\not\equiv b\bmod aq$ for every $q\in S$.
It depends only on $\gcd(r,M)$ because the units act transitively on
residues with the same gcd. For $q\le w$ outside $S$, if $q\mid r$
the sieve condition is automatic. Otherwise it excludes just one unit
class for $\ell\bmod q$. Define

$$
W_w(r)=\alpha(r)\prod_{q\in S}\frac q{q-1}
\prod_{\substack{q\le w\\q\notin S}}\left(1-\frac1{(q-1)^2}\right)
\prod_{\substack{q\le w\\q\notin S,\ q\mid r}}
\left(1+\frac1{q-2}\right).
$$

For large $X$ the inner sum in (3) equals
$W_w(r)\int_U^{Y_r}du/\log u$ up to errors whose sum over $r$ is $o(X)$.
To justify this, apply the same two Bonferroni bounds to the nonnegative
inner count **before** multiplying by $f_X(r)$. For each allowed class
modulo $M$ and squarefree product $d$ of at most $K+1$ excluded primes
outside $S$ not dividing $r$, divisibility specifies one reduced class
modulo $Md$. The main terms have the displayed local factors, with
product-tail bound as in §2 using $\sum 1/(q-1)=O(\log\log w)$.

For clarity the classical Bombieri–Vinogradov input used here is

$$
\sum_{m\le Y^{1/3}}\max_{(a',m)=1}\max_{2\le y\le Y}
\left|\pi(y;m,a')-\operatorname{li}(y)/\varphi(m)\right|
\ll_A Y/(\log Y)^A
$$

for every fixed $A$. All moduli above are at most $Mw^{K+1}<U^{1/3}$.
For each $r$ use $Y=Y_r$, taking differences at $Y_r$ and $U$.
The cost including $P_w$ is $O_{A,M}(P_wY_r/(\log Y_r)^A)$ because
$d\mapsto Md$ is injective and the number of fixed classes is bounded.
Since $\log Y_r\ge L^{1/10}$ and $\sum_rY_r\ll X L$, taking $A=40$
suffices. The product tails also sum to $o(X)$.

## 4. Recover the integer distribution

After interchanging the integral and sum, (3) becomes

$$
\frac1H\int_U^V \sum_{r\le(aX+b)/u} W_w(r) f_X(r)\,\frac{du}{\log u}
+o(X).
$$

Write $W_w(r)=\sum_{d\mid r} h_w(d)$. The factor involving $\gcd(r,M)$
has a finite divisor expansion by Möbius inversion. The constant product
is bounded and the variable factors outside $S$ have divisor coefficients
$1/(q-2)$ on single primes with only squarefree products. Thus
$\sum_d \sup_w |h_w(d)|/d<\infty$ for large $w$, by
$\prod_{q>2}(1+1/[q(q-2)])<\infty$.
Truncate at any fixed $d\le D_0$. The discarded contribution divided by
$X$ is uniformly bounded by a constant times the corresponding tail
since $\int_U^V du/(u\log u)\sim H$.

For fixed $d$, the integer limit theorem gives uniformly for $U<u<V$

$$
\sum_{j\le (aX+b)/(ud)} f_X(dj)
=\frac{aX+b}{ud}\big(\gamma_X(t)+o(1)\big).
$$

Indeed $f_X(d)\to1$ and the logarithm of this cutoff is
$L+O_d(L^{3/10})$. Changing the centering is $o(1)$ on the scale
$\sqrt L$, and the scale ratio tends to one, uniformly along every
sequence of such cutoffs. Now let $D_0$ tend to infinity. This proves
the desired comparison with $t=0$.

Finally $\sum_{p\le X}(L-\log p)=O(X/L)$ by the prime number theorem
and partial summation, so replacing all prime weights by $L$ costs
$o(X)$. Divide by the mass in the fixed reduced class and remove the
centering phase to obtain the Gaussian characteristic function.
This finishes the reduction, subject to the cited preprint. It is a
paper argument without Lean verification or a claim of priority.
