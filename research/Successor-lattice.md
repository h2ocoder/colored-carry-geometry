# Adding one on the projected Eisenstein lattice

16 December 2026 · [Exact checks](../experiments/successor_lattice.py)
· [Prime trees](Prime-tree-geometry.md) · [Earlier fibers](Prime-tree-fibers.md)

Take the completely multiplicative map $E(n)=M(n)(1,\omega)$
with $\omega=(-1+i\sqrt3)/2$. Thus $E(1)=E(2)=1$ and
$E(P(j))=E(j)+\omega$ for $j\ge2$. We study consecutive
**integers**, using the one-based prime index $j$ as a second
copy of the line. A zero means precisely $E(n)=0$.

* Every lattice point $z$ occurs infinitely many times with
  **both neighbors zero**. The middle integer can be odd or even.
* Every 1543 consecutive integers contain a zero. Every pattern
  of zeros and nonzeros of length at most **1542** occurs with
  positive natural density, including a run of 1542 nonzeros.
* Only zero has positive density as an individual lattice value.
  There is nevertheless a positive density of nonzero values
  collectively. Among consecutive pairs the only individual pair
  of positive density is $(0,0)$.
* On the prime sequence $E(P(j))$ these conclusions translate
  by $\omega$. In particular, the only individual value with
  positive relative density among primes is $\omega$.

## 1. Every point can be next to zero on either side

The first two zero primes are $r=1543=P(243)$ and $s=3467=P(486)$.
Indeed $E(243)=E(486)=(1+\omega)^5=-\omega$, and the checker
enumerates the earlier primes. The set $\mathcal Z$ of zero primes
is infinite by using $P(243\cdot2^t)$ for all $t\ge0$.

Put $A=7^5\cdot19$ and $B=7^5\cdot311$. Both project to 1
because $7,19,311$ have indices $4,8,64$. The multiplicative
orders of $A,B$ modulo $(r,s)$ are respectively $(1542,1733)$
and $(771,3466)$. Hence $A^{1733}$ generates the units at $r$
and equals 1 at $s$, while $B^{771}$ does the converse.

Choose any positive representative of $z\ne0$ using the
[fiber construction](Prime-tree-fibers.md). It must be coprime
to $rs$. Remove all twos and insert any desired power of two.
Multiplying by powers of the two odd generators now makes the
result $n$ equal to $1\bmod r$ and $-1\bmod s$, preserving
both $E(n)$ and its input's two-adic valuation. Then
$E(n-1)=E(n+1)=0$. Full periods supply infinitely many choices.
For $z=0$ use CRT directly, assigning three distinct zero primes
to the three consecutive inputs and fixing the middle valuation
at 2 separately.

Consequently every point is reachable from every other point
in at most two edges of the **projected graph**, where an edge
means there is some consecutive pair witnessing it. The two edges
may use different representatives of zero. This does not prove
that any prescribed nonzero pair occurs at distance two on the
integer line.

## 2. Why the product giving the density is positive

Write $\mathcal W$ for primes whose images are nonzero nonunits
and $\mathcal U=\mathcal Z\cup\mathcal W$. Write $Z(x),W(x),U(x)$
for the sums of $1/p$ over the respective sets up to $x$.
The key analytic statement is
$$
      Z(\infty)<\infty,\qquad W(x)\gg\log\log x .
$$

We need just [Chebyshev's estimates, §11.2](https://math.ksu.edu/~cochrane/m706/m706s19/m706s19notes.pdf#page=102)
and [Mertens' product formula, Theorem 1.1](https://math.colgate.edu/~integers/graham17/graham17.pdf#page=1).
For any set of primes $\mathcal A$ put
$S(x)=\sum_{p\le x,\,p\in\mathcal A}1/p$. Uniformly in $\mathcal A$,
the harmonic mass of integers avoiding it satisfies
$$
 H_{\mathcal A}(x)=
 \sum_{\substack{j\le x\\p\mid j\Rightarrow p\notin\mathcal A}}1/j
 \asymp (\log x)e^{-S(x)}\qquad(x\ge2).                      \tag{1}
$$
Indeed the product over $\mathcal A$ through $x$ of $(1-1/p)^{-1}$
is $\asymp e^{S(x)}$ by the convergent sum of $O(1/p^2)$ errors.
The complementary Euler product bounds $H_{\mathcal A}$ above.
Multiplying $H_{\mathcal A}$ by the first product bounds the
entire harmonic sum from above, giving the reverse inequality.

Fix a sufficiently large constant $D$ and take $y=x^D$. Write
$\Delta Z=Z(y)-Z(x)$ and likewise for $W$. A zero prime $P(j)$
requires $E(j)=-\omega$, a unit. Hence $j$ avoids $\mathcal U$.
For $x<P(j)\le y$, Chebyshev gives $1/P(j)\ll1/(j\log x)$.
By (1),
$$
              \Delta Z\ll D e^{-Z(y)-W(y)}.                  \tag{2}
$$
On the other hand $E(25)=(1+2\omega)^2=-3$. Whenever $j$ avoids
$\mathcal Z$, $|-3E(j)+\omega|\ge2$. Thus $P(25j)\in\mathcal W$.
For $x<j\le\sqrt y$ these are distinct primes in $(x,y]$ for
large $x$, with reciprocal $\gg1/(j\log y)$ by Chebyshev. Hence
$$
 \Delta W\gg
     \frac{H_{\mathcal Z}(\sqrt y)-H_{\mathcal Z}(x)}{\log y}. \tag{3}
$$
Because $Z$ is monotone it either converges, giving
$\Delta Z=o(1)$, or tends to infinity, giving the same conclusion
by (2). The right side of (3) is at least
$c e^{-Z(y)}/2-(C/D)e^{-Z(x)}$ for the absolute lower and upper
constants $c,C$ of (1). Choosing $D>4C/c$ once and for all gives
$\Delta W\gg e^{-Z(y)}$ for sufficiently large $x$. Combine with (2)
to obtain
$$
            \Delta Z\ll_D e^{-W(y)}\Delta W
                  \ll_D \int_{W(x)}^{W(y)}e^{-v}\,dv .
$$
Here both bounds allow a fixed constant. Sum over
$x,x^D,x^{D^2},\ldots$. The integral telescopes to a bounded
quantity, proving convergence. Now (3) gives a positive lower
bound on each increment of $W$, proving the other assertion.

## 3. Transition probabilities and finite patterns

Put
$$
  \delta=\prod_{p\in\mathcal Z}(1-1/p),\qquad
  \rho=\prod_{p\in\mathcal Z}(1-2/p).
$$
Both lie strictly between 0 and 1 by §2. The densities for
$E(n),E(n+1)$ are

| First | Second | Natural density |
|---|---|---:|
| nonzero | nonzero | $\rho$ |
| nonzero | zero | $\delta-\rho$ |
| zero | nonzero | $\delta-\rho$ |
| zero | zero | $1-2\delta+\rho$ |

Indeed $E(m)\ne0$ exactly when $m$ avoids $\mathcal Z$.
For a nonempty finite set $H$ of nonnegative shifts the density
of simultaneous nonzero values is
$$
      D(H)=\prod_{p\in\mathcal Z}\left(1-\frac{|H\bmod p|}{p}\right).
                                                                    \tag{4}
$$
For finitely many primes this follows by CRT. The proportion
of $n\le X$ missed by truncating at $T$ is bounded by
$|H|(1+\max H/X)\sum_{p>T,p\in\mathcal Z}1/p$ by counting
multiples up to $X+\max H$. This proves (4). Take $D(\varnothing)=1$.

For disjoint finite sets $H,J$ requiring nonzeros on $H$ and
zeros on $J$, use $\sum_{L\subseteq J}(-1)^{|L|}D(H\cup L)$.
The density is positive exactly when $H$ occupies fewer than
$p$ classes modulo each $p\in\mathcal Z$. For sufficiency assign
one distinct zero prime larger than every shift to each member
of $J$, forcing the corresponding input to vanish while avoiding
all of $H$. This replaces only finitely many factors of (4)
by positive ones. The sharp limit for consecutive nonzeros now
follows from $\min\mathcal Z=1543$.

## 4. What happens to the other points?

A nonzero value in any fixed bounded region requires a bounded
number of prime factors from $\mathcal W$, since each contributes
norm at least 3. For any finite subset of $\mathcal W$ the
number of its distinct prime divisors in an integer has, in
natural density, mean $\mu=\sum1/p$ and variance at most $\mu$
by CRT. As $\mu$ can be arbitrarily large by §2, Chebyshev's
inequality gives density zero for the bounded nonzero region.
This proves the individual-value and pair assertions.

Also $E(P(j))$ is a nonzero nonunit whenever $|E(j)|>2$, and
is a unit when $E(j)=0$. The leftover bounded nonzero cases
have density zero. Thus $\mathcal W$ has relative density
$\delta$ among primes. By partial summation and Mertens,
$W(x)=(\delta+o(1))\log\log x$.

**Quantitative bounds.** For any $0<\alpha<\delta$, (2) summed
over the same powers gives
$\sum_{p>x,\,p\in\mathcal Z}1/p\ll_\alpha(\log x)^{-\alpha}$.
For a fixed bounded nonzero region the count up to $X$ is
$O_\alpha(X(\log X)^{-\alpha})$, with the constant also
depending on the region. Indeed let $g$ be completely
multiplicative, taking a small fixed $t>0$ below 1 on
$\mathcal W$ and 1 elsewhere on primes. On the counted inputs
$g$ is bounded below by a positive constant. Chebyshev's
$\sum_{p^k\le y}\log p\ll y$ gives
$$
 \sum_{n\le X}g(n)\log n
 \le\sum_{m\le X}g(m)\sum_{p^k\le X/m}\log p
 \ll X\sum_{m\le X}g(m)/m
 \ll X\log X\ e^{-(1-t)W(X)}
$$
by the Euler product. Separate $n\le\sqrt X$, then choose
$(1-t)\delta>\alpha$.

For each fixed pattern, the error in its count versus density
times $X$ is also $O_\alpha(X(\log X)^{-\alpha})$.
Here are details for (4). Let $h=|H|\ge1$ and use the prime
tail estimate above with an exponent strictly between $\alpha$
and $\delta$. Partial summation gives
$\sum_{p\in\mathcal Z}(\log p)^\alpha/p<\infty$.
Over squarefree $d$ supported on $\mathcal Z$, with $\nu(d)$
distinct prime factors, it follows that
$$
     \sum_d h^{\nu(d)}(1+(\log d)^\alpha)/d<\infty
$$
by Euler products and subadditivity of $u^\alpha$.

Use a prime cutoff $T=X^{1/4}$. The omitted prime events have
total count $O_{H,\alpha}(X(\log X)^{-\alpha})$ by the same
tail estimate. Let $B_p$ indicate $p\mid\prod_{i\in H}(n+i)$.
Expand $\prod_{p\le T,\,p\in\mathcal Z}(1-B_p)$ recursively by
taking the first occurring prime event in the identity
$\prod_p(1-B_p)=1-\sum_p B_p\prod_{q<p}(1-B_q)$.
Stop each branch as soon as the product $d$ of selected primes
exceeds $T$. This includes every ordinary inclusion-exclusion
term through $d\le T$. Each remainder is bounded by the event
$d\mid\prod_{i\in H}(n+i)$ for a distinct $T<d\le T^2$, since
the selected primes decrease strictly.

Each such divisibility test uses at most $h^{\nu(d)}$ classes
modulo $d$ by CRT. The total rounding error for all terms and
remainder bounds is $O_H(T^2)$ by the displayed summability.
The main-term tail beyond $T$, including the remainder bounds,
is $O_{H,\alpha}(X(\log T)^{-\alpha})$ by the same moment.
This proves the estimate. The convergence arguments do not
give numerical values for $\delta,\rho$ from a finite cutoff.
Nor do they give a general existence test for transitions
between two specified nonzero lattice points.
