# How many factors force an early drop somewhere?

[Four-prime result](Product-exceptions.md) · [Prime classes](Prime-classes.md) · [Arithmetic checks](../experiments/subproduct_threshold.py)

Use $T(x)=(3x+1)/2$ on odd inputs and $T(x)=x/2$ on even ones.
The first positive time below $x$ is $\tau(x)$. Fix $d\ge2$ and
allow any positive factors $x_i$ with $v_2(x_i+1)=d$. An example
is a collection of odd powers of primes ending in exactly $d$
ones in binary. A subproduct chooses some of the factors, each
at most once. We count choices of indices, even when their
products coincide.

Set
$$
J=\lceil d\log_2 3\rceil,\qquad r=J-d,\qquad N=2^r.
$$

**Sharp threshold.** Among $N-1$ such factors, some product of
an odd number of them must drop at step $J$. This is the earliest
possible drop for any product of an odd number of these factors.
If there are only $N-2$ factors, their odd exponents can be
chosen to avoid **every** such drop through $J$, even with the
prime bases prescribed in advance in this depth class.

| Depth $d$ | First possible step $J$ | Minimum number forcing a drop by $J$ |
|---:|---:|---:|
| 2 | 4 | 3 |
| 3 | 5 | 3 |
| 4 | 7 | 7 |
| 5 | 8 | 7 |
| 6 | 10 | 15 |
| 7 | 12 | 31 |
| 8 | 13 | 31 |
| 9 | 15 | 63 |

The threshold concerns the *first possible step*. It makes no
prediction about the full product when a proper subproduct is the
one that drops.

## 1. Exactly one class drops at the first opportunity

Write $x=2^d u-1$ with $u$ odd. Its first $d$ inputs are odd and
$T^d(x)=3^d u-1$. Even if every next decision is a halving,
the affine slope stays above one through $J-1$. If there is
one more odd decision by $J$, then $3^{d+1}>2^J$ and the
slope stays above one through $J$ as well. Thus a drop at $J$
requires $r$ consecutive even decisions after the opening $d$
odd ones. Equivalently,

$$
u\equiv3^{-d}\pmod{2^r}.
$$

This is also sufficient. Then $T^J(x)=(3^d u-1)/2^r$, and
the required inequality is
$(2^J-3^d)u>2^r-1$. The size estimate in §4 proves this even for
$u=1$. For any single depth the estimate is just an integer
comparison. In particular the examples in the table and the
four-prime result require no logarithmic forms theorem.

## 2. Why the count is sharp

Take $P=2^d-1$. The order of $P$ modulo $2^J$ is $N$, since
$v_2(P^k-1)=d+v_2(k)$ for positive even $k$ and odd powers are
3 modulo 4. Its odd powers fill all residues of depth $d$, by
counting. Write $x_i\equiv P^{a_i}\pmod{2^J}$, $a_i$ odd. The
unique target class in §1 corresponds to one odd label $t\bmod N$.
An odd subproduct has depth $d$ and drops at $J$ exactly when
its labels sum to $t$ modulo $N$.

Start with the set of attainable sums $S=\{0\}$. Each new label
updates $S$ to $S\cup(S+a_i)$. Until $S$ is the entire group
this adds at least one element. Otherwise $S$ would be invariant
under a generator of the group, as $a_i$ is odd. After $N-1$
labels every residue is attained, including $t$. Since $t$ is
odd it must be attained by an odd number of terms.

Conversely, prescribe the label $-t$ to each of $N-2$ factors.
Reaching $t$ requires a subset of size $-1\bmod N$, which is
impossible. Any prescribed prime of depth $d$ realizes this
label by an appropriate positive odd exponent because it
generates the same group.

## 3. More factors and individual prime powers

For $M\ge N-1$ every one of the $2^{M-N+1}$ choices of the
remaining factors can be completed using the first $N-1$ to
hit $t$. In fact the fraction of **odd-size** subsets that drop
at $J$ tends to $2/N$ uniformly over the factors as $M$ grows.
An explicit error bound is

$$
\left|\frac{\#\{S:\tau(\prod_{i\in S}x_i)=J,\ |S|\text{ odd}\}}
{2^{M-1}}-\frac{2}{N}\right|
\le 2(1-1/N)\cos(\pi/N)^M.
$$

To see this, select each term independently with probability
one half. Fourier inversion for the sum modulo $N$ gives the
constant contribution $1/N$ to the probability of $t$.
At frequency $k\ne0$ the absolute value of each factor is
$|(1+\exp(2\pi i k a_i/N))/2|\le\cos(\pi/N)$ since $a_i$
is a unit. Sum the errors and condition on odd size, which
has probability one half and is automatic on hitting $t$.

In particular if an integer has $N-1$ prime factors of this
depth counted with multiplicity, it has a divisor of this
depth dropping at the earliest step. Repeating a single base
$x$ gives the more precise fact that exactly one of
$x,x^3,\ldots,x^{N-1}$ first drops at $J$.

## 4. Closing the numerical size gap for all depths

We give the details because a slope below one must be checked
against the additive term. The desired elementary inequality is

$$
2^J-3^d>2^{J-d}-1,\qquad d\ge2.
$$

For $2\le d<128$ compare the integers directly. For larger
$d$, a failure would imply, using natural logarithms,

$$
0<\Lambda=J\ln2-d\ln3\le-\ln(1-2^{-d})\le2^{1-d}.
$$

For $128\le d<10^{16}$ use the reduced rational
$$
a/b=630118245525664765/397560349370386783,
\qquad
|b\log_2 3-a|<1/(2\cdot10^{16}).
$$
The [exact script](../experiments/subproduct_threshold.py)
checks this approximation by bounding $\ln x$ with the first
90 terms of $2\sum_{j\ge0} z^{2j+1}/(2j+1)$ for
$z=(x-1)/(x+1)$, and bounding the tail by
$2z^{181}/(181(1-z^2))$. Since $d<b$, the nonzero integer
$Jb-da$ has absolute value at least one. Thus
$|J-d\log_2 3|>1/(2b)$ and $\Lambda>1/(4b)>2^{-127}$.

Finally for $d\ge10^{16}$ apply the real linear forms bound of
Matveev as quoted in [Theorem 1 of *Linear forms in logarithms*](https://pub.math.leidenuniv.nl/~evertsejh/linearforms.pdf)
with two rational numbers $2,3$, degree 1, logarithmic height
bounds $1,2$ and coefficient bound $J<2d$. This gives

$$
\ln\Lambda>-3\cdot10^{12}\ln(2ed)>-(d-1)\ln2.
$$

Indeed $4\cdot30^6\cdot3^6<3\cdot10^{12}$, and at $10^{16}$
we have $\ln(2ed)<40$ and $\ln 2>1/2$. The ratio
$\ln(2ed)/(d-1)$ decreases thereafter. This contradicts the
hypothetical upper bound and completes the size check.
