# The common divisor of a first drop and its starting value

[First-drop words and prime indices](Drop-prime-indices.md)

Use the shortened Collatz map. A bit $1$ takes an odd input to
$(3x+1)/2$ and a bit $0$ halves an even input. Stop at the first
strict drop below the start $x$, even if the destination $d$ is even.
Write $g=x-d$. A word with $s$ odd inputs and $k$ shortened steps
has ordinary length $h=k+s$.

Put $\alpha=\log_2 3$ and $k=\lceil s\alpha\rceil$. For each fixed
$s$ take a uniform positive integer $x\le X$ conditional on a first
drop with these counts. **First let $X\to\infty$, then let
$s\to\infty$.** For every positive integer $r$,
$$
 \boxed{\quad
 \lim_{s\to\infty}\lim_{X\to\infty}
 \Pr\big(\gcd(x,d)=r\mid\text{first drop with counts }s,k\big)
 =
 \begin{cases}
  9/(\pi^2 r^2), & \gcd(r,6)=1,\\
  0, & \gcd(r,6)>1 .
 \end{cases}\quad}
$$
The same divisor is $\gcd(x,g)=\gcd(d,g)$. In particular the
limiting probability of coprimality is $9/\pi^2\approx0.911891$.

The proof first controls the affine offset modulo integers growing
with $s$. It then bounds the contribution from larger prime divisors
to pass from finite congruence tests to the full gcd.

## 1. Which words have positive density?

Let $0\le t_0<\cdots<t_{s-1}<k$ be the positions of the ones.
The affine equations are
$$
 2^k d=3^s x+C,\qquad
 2^k g=Dx-C,\qquad
 C=\sum_{i=0}^{s-1} 2^{t_i}3^{s-1-i},\qquad D=2^k-3^s>0.
$$
A prescribed parity word occupies one class modulo $2^k$.
Indeed, changing a start by $2^j$ preserves its first $j$ bits
and changes the next input by an odd number, so each new bit
selects one of the two lifts of the preceding class.

A prefix of length $j$ with $a$ ones has slope $3^a/2^j$ and
nonnegative offset. If a nonempty proper prefix has slope below
one, only bounded starts can avoid dropping by then. Equality
of the slope to one is impossible. If all such slopes exceed one,
the only remaining requirement within the class is $x>C/D$.
Consequently in the inner limit all the surviving words have equal
weight. Given the word, $x$ is uniform modulo every fixed odd
integer by the Chinese remainder theorem.

The last bit must be zero since an odd step increases its input.
Write $n=k-1=\lfloor s\alpha\rfloor$. On the first $n$ bits give
weight $\alpha-1$ to a one and $-1$ to a zero. The event $\mathcal E$
of exactly $s$ ones and all nonempty partial sums positive specifies
the surviving words after appending the final zero. For large $s$,
take independent bits with probability $\theta=s/n$ of one.
Conditioning on $\mathcal E$ gives precisely the uniform word law.
We have
$$
                 \Pr(\mathcal E)\ge \frac1{n(n+1)}.                \tag{1}
$$
Indeed $s$ is a mode of the binomial count, so it has probability
at least $1/(n+1)$. Conditional on that count the total weight
$s\alpha-n$ is positive. Rotating after the smallest partial sum
among times $0,\ldots,n-1$ yields strictly positive partial sums.
There are no ties since a nonempty segment has nonzero weight.
A uniform rotation preserves the conditional law, giving the
factor $1/n$.

## 2. A uniform estimate for growing moduli

Fix $M>1$ coprime to six. Write
$$
 B=\lfloor n/4\rfloor,\quad L=1+\lceil\log_{16}M\rceil,\quad
 \lambda=1-2\theta^3(1-\theta)(1-\cos(\pi/100)).
$$
For every nonzero frequency $u\bmod M$,
$$
 \left|\mathbb E\left[e^{2\pi i u C/M}\mid\mathcal E\right]\right|
 \le n(n+1)\lambda^{\lfloor B/L\rfloor}.                         \tag{2}
$$
In particular for absolute $c,c'>0$ and all sufficiently large $s$,
uniformly for $\log M\le c\sqrt{s}$ and every residue $b$,
$$
 \Pr(C\equiv b\bmod M\mid\mathcal E)
       =\frac{1+O(e^{-c'\sqrt{s}})}{M}.                          \tag{3}
$$
The restriction on the prime factors is necessary. The first bit
is one, so $C$ is odd, and $C\equiv2^{t_{s-1}}\pmod3$.

**Proof of (2).** Split the first $4B$ bits into disjoint fours.
In each four treat $1110$ and $1101$ as two orientations of one
switch. Both have the same total weight and all their own partial
sums are positive, including the weight $2\alpha-3>0$ at the
third bit of $1101$. Thus $\mathcal E$ is unchanged by switching.
Given which fours are switches and all remaining bits, the
orientations are independent fair choices, also on classes
satisfying $\mathcal E$.

Index the fours by $j=0,\ldots,B-1$ and let $a_j$ count the
ones before four $j$. Switching $1110$ to $1101$ moves only the
last one of this four, increasing $C$ by
$2^{4j+2}3^{s-a_j-3}$. These differences add independently,
since every earlier switch preserves the count of ones.

For **every** four, even before revealing its contents, let $y_j$
be the representative in $(-M/2,M/2]$ of
$$
                    u\,2^{4j+2}3^{s-a_j-3}\pmod M .
$$
Define these representatives on the entire independent bit space,
using inverse powers of three if necessary. All are nonzero,
including for frequencies not coprime to $M$. Averaging over the
orientations on any valid class gives absolute Fourier value
$$
                    F=\prod_{j\ \mathrm{switch}}|\cos(\pi y_j/M)|.
$$
The same product is defined on invalid classes. By the triangle
inequality the left side of (2) is at most
$\mathbb E[F]/\Pr(\mathcal E)$ under the original independent bits.

If four $j$ contains $b_j$ ones, then
$$
                    3^{b_j} y_{j+1}\equiv16y_j\pmod M .
$$
In every run of $L$ consecutive fours some $|y_j|\ge M/100$.
Otherwise each congruence within the run is an equality of integers
because $3^{b_j}+16\le97<100$. Multiplying the relations shows that
$16^{L-1}$ divides the last representative. This is impossible
since $16^{L-1}\ge M$ and that representative is nonzero.

Take disjoint runs of length $L$, ignoring a final incomplete run.
In each run choose the **first** index with $|y_j|\ge M/100$.
Whether a given index is chosen is determined by the bits strictly
before its four. Its conditional probability of being a switch is
therefore $2\theta^3(1-\theta)$. On a switch its factor is at most
$\cos(\pi/100)$, and otherwise the factor is one. Discard all
other factors, each at most one. Conditional on the past at the
start of a run, the mean of its chosen factor is at most $\lambda$.
Iterating conditional expectation over runs gives
$\mathbb E[F]\le\lambda^{\lfloor B/L\rfloor}$. Equation (1) proves (2).

Since $\theta\to1/\alpha\in(0,1)$, (2) is at most
$O(s^2\exp(-c_0s/\log(2M)))$ for some absolute $c_0>0$.
Fourier inversion bounds the relative error in a point probability
by $M-1$ times this bound. Taking $c$ sufficiently small gives (3).

## 3. From residues to common divisors

In the inner limit $x$ is uniform modulo $M$ conditional on every
surviving word. The map
$$
                (x,C)\longmapsto(x,g)=(x,(Dx-C)/2^k)
$$
is invertible modulo $M$ even when $D$ is not a unit. Thus (3)
gives the same relative error for each pair of residues of $(x,g)$,
and hence of $(x,d)$. For every finite set of primes $p\ge5$,
the limiting common valuations are independent, with
$\Pr(v_p(\gcd(x,d))\ge a)=p^{-2a}$ for fixed $a\ge1$.

To control all other primes, observe that
$$
                  \gcd(x,d)=\gcd(x,C)
$$
because $x$ is odd. Thus 2 and 3 never divide the gcd. Conditional
on a word, any prime dividing $C$ divides $x$ with probability
$1/p$ in the inner limit. Also $0<C\le s\,2^k3^s$, so
$\log C=O(s)$ uniformly. For a fixed cutoff $Y\ge5$, (3) gives
$$
 \Pr(\exists\,Y<p\le s^2:\ p\mid\gcd(x,d))
 \le\sum_{Y<p\le s^2}\frac{\Pr(C\equiv0\pmod p\mid\mathcal E)}p
 \le 2\sum_{m>Y}m^{-2}=O(1/Y)
$$
for sufficiently large $s$. Above $s^2$ each word separately gives
$$
            \sum_{\substack{p\mid C\\p>s^2}}1/p
              \le\frac{\log C}{s^2\log2}=O(1/s).
$$
These bounds permit taking the finite set of primes through $Y$
first and then sending $Y$ to infinity. For $\gcd(r,6)=1$ the
resulting mass at $r$ is
$$
 \frac1{r^2}\prod_{p\ge5}(1-p^{-2})
 =\frac1{r^2}\frac{1/\zeta(2)}{(1-2^{-2})(1-3^{-2})}
 =\frac{9}{\pi^2r^2}.
$$
This uses only the stipulated order of limits. It does not assert
that a general starting integer ever drops.
