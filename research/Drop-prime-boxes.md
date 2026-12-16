# What can the position of a prime predict about the phase?

16 December 2026 · [Whole-line phase](Drop-phase-lock.md) ·
[Elementary logarithmic estimate](Drop-reset-height.md)

Write $P(j)=p_j$ for the $j$th prime, with $P(1)=2$.
Put $g=\log_2(9/8)$. The phase associated with a proper block of
$i$ nodes is $\lceil i/g\rceil-i/g$. We can prescribe open phase
windows at **both** $j$ and $P(j)$, together with fixed congruences
on the two positions. The result concerns the underlying index
sequences. It does not impose the whole-cycle equations.

## 1. A joint occurrence theorem

Fix positive integers $A,B$, residues $a,b$ with $(b,B)=1$, and
nonempty open arcs $I,J$ modulo one. Let $\beta$ be irrational and
let $\gamma$ satisfy $\|r\gamma\|\gg r^{-11}$ for all positive
integers $r$, with $\|\cdot\|$ distance to the nearest integer.
For some fixed $k$, all sufficiently large $X$ have
$\gg X/(\log X)^k$ primes $P(j)\in[X,2X]$ for which
$$
 j\equiv a\pmod A,\quad P(j)\equiv b\pmod B,\quad
 \{\beta j\}\in I,\quad \{\gamma P(j)\}\in J .
$$
All constants may depend on the fixed data. In particular either
frequency can be $g$, $1/g$, or a nonconstant rational affine
transform of either. Indeed [the elementary bound, §1](Drop-reset-height.md)
gives $\|rg\|\gg r^{-11}$, and for the nearest integer $s$ to $r/g$
one has $|r/g-s|=|r-sg|/g$ with $s\asymp r$. Clearing fixed rational
denominators preserves this type bound.

**Choosing the index.** Some fixed $L$ consecutive indices suffice
to hit $j\equiv a\bmod A$, $\{\beta j\}\in I$, regardless of the
starting point. This follows by compactness since the forward
translates of the arc under the irrational rotation $A\beta$ cover
the circle. Hence it suffices to find $L$ consecutive primes, all
in the prime residue and phase window. We need consecutiveness
among *all* primes to make this inference.

Use [Maynard, *Dense clusters of primes in subsets*, Hypothesis 1
and Theorem 3.1](https://arxiv.org/pdf/1405.2593#page=2) with
$\theta=1/500$, coefficient exponent 1, sieve parameter 1,
prime set all primes and density parameter $1/2$. Choose $k$
sufficiently large, fixed, so the theorem gives at least $L$
consecutive primes. Represent $b$ by an integer in $[1,B]$.
Choose a smaller arc $J_0$ with closure inside $J$, and distinct
positive multiples $h_i$ of $k!$ with $\|\gamma B h_i\|$ smaller
than the distance from that closure to the complement of $J$.
They exist by irrational rotation. Take
$$
 \mathcal A=\{t\ge1:\{\gamma(Bt+b)\}\in J_0\},\qquad
 L_i(t)=Bt+b_i,\quad b_i=b+Bh_i\quad(1\le i\le k).
$$
Every prime among these forms on $\mathcal A$ meets both prime
conditions. The forms are admissible. A prime dividing $B$ rules
out no residue of $t$, a prime at most $k$ not dividing $B$ rules
out just one, and a prime above $k$ rules out at most $k$. All
coefficients are fixed, as required for the consecutive clause.

## 2. Verification of the distribution hypotheses

Take $x\le t<2x$ and $H=\lfloor x^{1/500}\rfloor$.
We use the [Erdős–Turán inequality, Theorem 16](https://etheses.whiterose.ac.uk/id/eprint/17431/1/Thesis.pdf#page=37)
in the form that an arc count on $T$ points differs from $T$ times
its length by $O(T/H+\sum_{h=1}^H|S_h|/h)$, for the corresponding
exponential sums $S_h$. For $t\equiv c\bmod q$, $q\le H$, the
sums for the phase defining $\mathcal A$ are
$O(\|hBq\gamma\|^{-1})=O(H^{22})$ by geometric summation.
Thus the count is
$$
 |J_0|x/q+O(1+x/(qH)+H^{22}\log x).
$$
This is uniformly asymptotic to the main term. Summing the errors
over $q\le H$ saves every fixed power of $\log x$ relative to $x$,
also when replacing $|J_0|x$ by the actual count at $q=1$.
This proves parts (1) and (3) of Hypothesis 1.

For the prime condition in one form, $p=Bt+b_i$ runs over the
interval $[Bx+b_i,2Bx+b_i)$ in the class $Bc+b_i\bmod Bq$.
The phase is $\gamma(p-Bh_i)$, with a fixed translation.
For $1\le h,q\le H$ and any integer $v$ put
$\xi=h\gamma+v/(Bq)$. Obtain a reduced approximation $w/r$ by
Dirichlet with $1\le r\le\sqrt{x}$,
$|r\xi-w|\le x^{-1/2}$, so $|\xi-w/r|\le r^{-2}$. Then
$$
 (Bqrh)^{-11}\ll\|Bqrh\gamma\|\le Bq x^{-1/2},
 \qquad r\gg x^{(1/2-1/500)/11-2/500}>x^{0.04}
$$
for sufficiently large $x$, interpreting the last comparison with
the fixed implied constant. The [Vinogradov–Vaughan prime sum
estimate, Lemma 3.13](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.12520)
bounds the log-weighted sum at frequency $\xi$ up to any endpoint
$y\asymp x$ by
$$
 O((x r^{-1/2}+x^{4/5}+\sqrt{xr})(\log x)^4).
$$
Partial summation gives $O(x^{0.985})$ for the unweighted sum over
our interval. Detecting the progression by the average of $Bq$
additive characters preserves this uniform bound. Consequently
the phase restriction changes the prime count from $|J_0|$ times
the unrestricted progression count by at most
$O(x/(qH)+x^{0.985}\log x)$. Again the sum of these errors over
$q\le H$ saves every fixed logarithmic power.

For reduced classes apply the [Bombieri–Vinogradov theorem](https://personal.science.psu.edu/rcv4/Bombieri.pdf)
with moduli $Bq\le BH$. To pass from its maximal bound for
$\psi$ to ordinary prime counts, drop higher prime powers at cost
$O(\sqrt{x}\log^2 x)$ per modulus and apply partial summation on
the interval. Thus the main term for the phase-restricted count in
one class is
$$
 \frac{|J_0|}{\varphi(Bq)}\int_{Bx+b_i}^{2Bx+b_i}\frac{du}{\log u}
$$
with summed maximal error $O_D(x/(\log x)^D)$ for every fixed $D$.
The condition $(L_i(c),q)=1$ suffices since $(b_i,B)=1$.
The required normalization is $\varphi(B)/\varphi(Bq)$ times
the actual count at $q=1$. This replacement keeps the asserted
error by $\sum_{q\le H}\varphi(B)/\varphi(Bq)\ll\log(2H)$,
using $\varphi(Bq)\ge\varphi(B)\varphi(q)$ and
$q/\varphi(q)=\sum_{d\mid q}\mu^2(d)/\varphi(d)$ with $\mu$
the Möbius function. This verifies part (2). At $q=1$ each form
therefore gives $(1+o(1))|J_0|Bx/(\varphi(B)\log x)$ primes, which
verifies the density hypothesis after multiplying by $\varphi(B)/B$.

Maynard's theorem now supplies $\gg x/(\log x)^k$ values of $t$
producing the required runs. Take $x=\lceil X/B\rceil$, dropping
$O(1)$ values at the upper endpoint. Each qualifying prime can
arise from at most $k$ values of $t$, so the same order lower
bound holds for distinct primes. This proves the theorem.

## 3. An application to 23 and 83

Let $q_i=\lceil i/g\rceil$ and $D_i=2^{3q_i+i}-9^{q_i}$.
The identity $2^{12}-3^7=23\cdot83$ and the orders of $2$
modulo these primes, respectively 11 and 82, give
$$
        23\cdot83\mid D_i\quad\Longleftrightarrow\quad
        7i-3q_i\equiv0\pmod{902}
        \quad\Longleftrightarrow\quad q_i\equiv303i\pmod{902}.
$$
Indeed raising to the seventh power is invertible modulo each
prime, and the orders are coprime. For individual tests use the
corresponding modulus 11 or 82 instead of 902.

Even with $j\equiv8\bmod30$ and $P(j)\equiv23\bmod30$, any of
the 16 patterns of divisibility by these two primes at the two
positions occurs with both phases in any prescribed nonempty open
windows. First refine the position residues modulo
$\operatorname{lcm}(902,30)$, keeping the prime class a unit
(for example retain 8 and 23 themselves). Given each position
residue, the two required yes/no answers can be realized by a
choice of $q_i\bmod902$ by the Chinese remainder theorem. For
that choice, restricting $q_i-i/g$ to an open interval in $(0,1)$
amounts to an open arc for $\{i/(902g)\}$, since
$i/(902g)=(q_i-(q_i-i/g))/902$. Apply §1 to those arcs.

This proves occurrence, without asserting joint equidistribution
or independence. The argument does not let us demand that $j$ is
prime or itself a value of $P$, nor does it treat $P(P(j))$ at the
specific Collatz frequency. The determinants here are raw local
ones. Their factors alone do not establish divisibility of a full
return numerator or an integer cycle.
