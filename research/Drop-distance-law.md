# Common divisors of distances between successive first drops

[The exceptional split at eight, with a figure](Drop-ternary-phases.md) ·
[The single-drop estimate](Drop-gap-distribution.md) ·
[Exact gcd for prescribed words](Drop-shared-gaps.md) ·
[Checks](../experiments/drop_gap_phases.py)

Suppose $x_0\to x_1\to\cdots\to x_\ell$ are consecutive first
drops. Each arrow stops at the first value strictly below its own
starting value. A destination can be even. Put

$$
 g_i=x_{i-1}-x_i,\quad G=\gcd(g_1,\ldots,g_\ell),\quad
 Z=\frac{G}{2^{v_2(G)}3^{v_3(G)}}.
$$

For two long drops, the probability that their distances have **no
common prime factor greater than three** approaches $9/\pi^2$, about
91.19%. The probability that the distances are actually coprime
has no single limit, even when their prescribed lengths agree.
The difference comes from the ends of the binary words.

## 1. Statement and sampling

Fix $\ell\ge2$. Choose $x_0$ uniformly among positive integers
through $X$, conditional on the indicated first drops having
$s_i\ge1$ odd inputs and $k_i=\lceil s_i\log_2 3\rceil$
shortened steps each. A shortened step halves an even number
or sends an odd number to $(3x+1)/2$. Hence an arrow has
$k_i+s_i$ ordinary operations. Put

$$
 m=\min_i s_i,\qquad K=\sum_i k_i,\qquad
 N=\lfloor X/2^K\rfloor .
$$

**Theorem.** Let $m\to\infty$ and $N/K^{\ell+1}\to\infty$.
No ratios between the $s_i$ are prescribed. In total variation
the law of $Z$ approaches

$$
 \boxed{\ \mu_\ell(r)=
 \begin{cases}
 c_\ell/r^\ell,&\gcd(r,6)=1,\\
 0,&\text{otherwise},
 \end{cases}\qquad
 c_\ell=\prod_{p\ge5\ \mathrm{prime}}(1-p^{-\ell})
 =\frac1{\zeta(\ell)(1-2^{-\ell})(1-3^{-\ell})}. \ }            \tag{1}
$$

More precisely, the whole joint law of $(v_2(G),v_3(G),Z)$ is
within

$$
 O_\ell\left(e^{-a\sqrt m}+N^{-1/25}+K^{\ell+1}/N\right)        \tag{2}
$$

of $\nu_{\boldsymbol s}\otimes\mu_\ell$ for some $a>0$.
The **varying** reference law $\nu_{\boldsymbol s}$ for the first
two coordinates is their unbounded-start marginal from §2. The estimate is intended
for large $m$ and $N\ge K^{\ell+1}$ when the conditioning exists.
The exponents in this sufficient bound are conservative.

In particular, writing $P_{X,\boldsymbol s}$ for the joint law,

$$
 \lim_{m\to\infty}\limsup_{X\to\infty} d_{\rm TV}
 (P_{X,\boldsymbol s},\nu_{\boldsymbol s}\otimes\mu_\ell)=0.
$$

At fixed counts the joint laws need not converge in total
variation as $X$ grows. Section 3 identifies the escaping mass.

For two drops, $c_2=9/\pi^2$. For a level $s$ let $T_s$ be the
fraction of infinite families landing at 2 modulo 3. The
[phase calculation](Drop-ternary-phases.md) gives the following
consequence for lengths prescribed by $s,t$.

$$
 \Pr(G=1)=\frac9{2\pi^2}
 \left(1-\frac{T_sT_t+(1-T_s)(1-T_t)}3\right)+o(1).          \tag{3}
$$

When $s=t$ the expression in parentheses oscillates by Theorem 2
of the phase calculation. This proves nonconvergence of a **single
point probability** of the full gcd, while (1) holds for its entire
part prime to six.

## 2. The boundary law

Each parity word $w_i$ has $s_i$ ones in $k_i$ positions, and
affine equation

$$
 U_i x_i=V_i x_{i-1}+C_i,\quad
 U_i=2^{k_i},\quad V_i=3^{s_i},\quad D_i=U_i-V_i.
$$

If the positions of the ones are $t_0<\cdots<t_{s_i-1}$,
starting at zero, then $C_i=\sum_j 2^{t_j}3^{s_i-1-j}$.
Call a word admissible if all nonempty proper prefixes have slope
greater than one. Its full slope is below one by construction.
Admissible words are exactly the infinite families at this level.

To define $\nu_{\boldsymbol s}$, choose the words independently
and uniformly from their admissible sets. The fractions
$r_i=C_i/D_i$ have denominators prime to six. For nonnegative
integers $a,b$ let

$$
 \nu_{\boldsymbol s}([a,\infty)\times[b,\infty))
 =\frac{\Pr_w(r_1\equiv\cdots\equiv r_\ell
                   \pmod{2^a3^b})}{2^a3^b}.                    \tag{4}
$$

Indeed a concatenation gives one starting class modulo $2^K$.
Along this class $x_0$ increases by $2^K$ and $x_\ell$ increases
by $3^{\sum s_i}$ per step of the progression. Thus in the
unbounded-start limit $x_\ell\bmod 2^a$ and $x_0\bmod3^b$ are
independent uniforms, also independent of $x_0$ modulo any
fixed integer coprime to six. For all gaps to vanish modulo
$2^a$, work backwards from $x_\ell$ using odd $V_i$. This is
equivalent to $x_\ell\equiv r_i\bmod2^a$ for all $i$.
Modulo $3^b$ work forwards from $x_0$ using invertible $U_i$.
This proves (4), including the marginal tail bounds $2^{-a}$
and $3^{-b}$. The formula defines a probability law by taking
consistent uniform residues at increasing precisions.

For $a\le k_i$, $r_i\bmod2^a$ is just the starting class of
the first $a$ bits. For $b\le s_i$, $r_i\bmod3^b$ equals
$C_i/U_i\bmod3^b$ and is specified by the last $b$ ones and
their positions. In particular every $r_i$ is odd and the
first binary test succeeds with probability $1/2$, independently
of the odd tests in the unbounded progression. For two words
their residues agree modulo three with probability
$T_sT_t+(1-T_s)(1-T_t)$. This explains (3) from (2).

## 3. Passing from words to a finite sample

Use a comparison experiment. Take independent uniform admissible
words as in §2 and then one of the first $N$ positive starts of
the concatenated parity class uniformly. Compute the prescribed
boundary values, whether or not all drop inequalities hold. A
zero gcd, if it occurs here, can be sent to a separate symbol
with all divisibility tests true and infinite valuations.

The cost of replacing the conditional experiment by this one
in total variation is $O_\ell(K^{\ell+1}/N)$. Here are the details.

- Every actual drop ends in a zero. Among the
  $\binom{k_i-1}{s_i}$ words with this property at least a
  fraction $1/(k_i-1)$ are admissible. Remove the last zero and
  rotate just after the smallest partial sum of the steps
  $\log_2 3-1,-1$ before the endpoint. The total is positive,
  and uniqueness of partial sums gives a positive rotation.
  Thus the number of candidate tuples is at most $K^\ell$ times
  the admissible count.
- For a first contracting prefix of length $j$ with $u$ ones,
  all positions $t_i$ of those ones satisfy $2^{t_i}\le3^i$.
  Its offset is at most $u3^{u-1}$ for $u>0$, and zero for
  $u=0$. If the prefix fails to drop, its local starting value
  is at most the offset, because $2^j-3^u\ge1$. In particular
  the start is at most $K2^K$.
- If a candidate tuple is inadmissible yet realized, apply this
  test to its first offending proper prefix. If an admissible
  tuple fails a required drop, use its first failing block.
  Earlier drops are genuine, and each lands at least halfway
  up its starting value, since the final step is a halving.
  Thus in either case $x_0\le2^\ell K2^K$. This affects
  $O_\ell(K)$ terms per progression. Endpoint rounding at $X$
  costs at most one more term.

Both experiments are uniform on their respective lists of
starts. The symmetric difference divided by the comparison
sample size gives the stated bound.

For fixed counts, if any two words differ then $G$ divides a
fixed nonzero minor as in §5, using $D_i x_0\equiv C_i\bmod G$
for every $i$. Thus the joint law for this tuple has a limit
by periodicity. For an identical word repeated $\ell$ times,
$U g_{i+1}=V g_i$. Coprimality of $U,V$ gives
$g_i=t U^{\ell-i}V^{i-1}$ for a positive integer $t$.
Here $G=t$ grows without bound along the progression, increasing
by $D$ at each successive start. The escaping probability for
the full gcd is exactly $W_s^{1-\ell}$ if all levels equal $s$
with $W_s$ admissible words, and zero otherwise. Each fixed
atom of $Z$ also loses this component, since for fixed $r$
there are only $O_r(\log^2 X)$ values $r2^a3^b\le X$. The
large-prime estimates below include the repeated-word event.

## 4. Small moduli with the two boundary tests retained

We recall the input from [the four-bit proof, §2](Drop-gap-distribution.md).
For some constants $c,c'>0$, for one admissible word of level
$s$, all $d\le\exp(c\sqrt s)$ prime to six, and every residue $z$,

$$
 \Pr(C=z\bmod d)=d^{-1}(1+O(e^{-c'\sqrt s})).               \tag{5}
$$

We also need this with a weight. Let $L=O(\sqrt s)$, and let
$F$ be any function of $r\bmod 6^L$ bounded by one in absolute
value. For suitable absolute constants, the strengthened form is

$$
 \left|\mathbb E[F\,1_{C=z\bmod d}]-\mathbb E[F]/d\right|
 \le O(e^{-c'\sqrt s})/d.                                  \tag{6}
$$

To see this, retain only the disjoint fours between positions
$\lceil k/8\rceil$ and $\lfloor k/2\rfloor$ in the proof of
(5). The switches $1110\leftrightarrow1101$ preserve positivity
and total weight. They leave at least $s-\lfloor k/2\rfloor$
ones after the switched region and the first $L$ bits undisturbed.
Thus both boundary labels are fixed on each orientation class.
The triangle inequality permits the extra factor $F$. Starting
the runs inside the word changes no phase argument, since
the entering phase is nonzero and determined by the past.
There are still a positive proportion of fours. The resulting
nonzero Fourier bound is $O(s^2\exp(-c_0s/\log(2d)))$.
Fourier inversion with a smaller $c$ proves (6). We use $L\le\sqrt s$.

Choose

$$
 B=\left\lfloor\min(e^{\eta\sqrt m},N^{1/20})\right\rfloor,
 \qquad L=\lfloor 3\log_6 B\rfloor
$$

with $\eta>0$ sufficiently small. Cap both valuations at $L$,
calling their pair $Y$ and the capped law in (4) $\nu^L$.
For $d\le B^4$, $(d,6)=1$ and any $|F|\le1$ of this capped pair,
the comparison experiment satisfies

$$
 \mathbb E[F(Y)1_{d\mid Z}]
 =d^{-\ell}\left(\nu^L(F)+O_\ell(e^{-c'\sqrt m}+B^7/N)\right).  \tag{7}
$$

First replace the progression index by a uniform residue
modulo $6^L d$. Each residue has relative error at most
$6^L d/N$. For this uniform experiment, fix $x_0=u\bmod d$.
All gaps vanish modulo $d$ precisely when
$C_i\equiv D_i u\bmod d$ for every $i$. Average the boundary
tests over the independent binary terminal and ternary initial
residues. The weight now depends only on the labels $r_i\bmod6^L$.
Use (6) independently in each word, one at a time. More explicitly
the measure on a label weighted by $d\,1_{C_i=D_i u\bmod d}$
differs from the unweighted label measure by $O(e^{-c'\sqrt m})$
against every bounded test and has total mass $1+O(e^{-c'\sqrt m})$.
Telescoping their product costs $O_\ell(e^{-c'\sqrt m})$.
Averaging $u$ and bounding the progression error by the unweighted
event probability proves (7). This also covers $d=1$.

## 5. Large primes and unequal levels

We prove in the comparison experiment that

$$
 \Pr(\exists\,p>B^3\text{ prime with }p\mid G)=O_\ell(B^{-3}).   \tag{8}
$$

Use just the first two words. Relabel them for this argument by
their odd counts $a\le b$ without changing their orbit order.
Write $M_j=\exp(c\sqrt j)$ for the range in (5). For both gaps
to vanish modulo an odd prime $p$ we need

$$
 D_a x_0\equiv C_a,\qquad D_b x_0\equiv C_b\pmod p .
$$

The subscripts here name the two independent words, even at equal
counts. Conditional on words, a specified residue of $x_0$
has probability at most $1/p+1/N$. We use three estimates.

**Moderate primes.** For $B^3<p\le\min(M_b,\sqrt N)$ replace
$x_0\bmod p$ by an independent uniform at a cost of at most a
factor two in an upper bound. For fixed $x_0$ the longer word
costs at most $2/p$ by (5). If $p\nmid D_a$, averaging the
shorter-word congruence over $x_0$ gives $1/p$. If $p\mid D_a$
but $p\le M_a$, (5) gives $2/p$. The summed cost is $O(B^{-3})$.
The remaining primes in this range divide $D_a$ and exceed
$M_a$. There are $O(a)$ of them, costing $O(a/M_a)$ together.

**Primes larger than the modulus range or sample cutoff.**
The two congruences force $p$ to divide

$$
 E=D_a C_b-D_b C_a .
$$

Unless the words are identical this integer is nonzero. Indeed
equality of the rational fixed points $C_i/D_i$ would imply
agreement of their binary starting classes up to the shorter
length. Admissible words cannot be proper prefixes of each
other, since that would give a contracting proper prefix.
Identical words require equal counts and have probability
$1/W_b=O(e^{-c_1 b})$ by the rotation bound and Stirling.

For $E\ne0$ there are $O(b)$ possible prime factors since
$\log(2+|E|)=O(b)$. When at least one of the $D$'s is a unit,
each such prime costs at most $1/p+1/N$ conditional on the
words. Above $\min(M_b,\sqrt N)$ this contributes
$O(b/M_b+K/\sqrt N)$.

**Primes dividing both coefficients.** These require
$p\mid C_b$. Above $\sqrt N$ but at most $M_b$, sum (5) over
the $O(b)$ prime factors of $D_b$ for $O(K/\sqrt N)$. For
$p>M_b$ we use a concentration bound for an individual residue.
Take $j=\lfloor c_2\sqrt b\rfloor$ with $c_2>0$ small enough
that $j6^j<M_b$. In the independent-bit model on the first
$k_b-1$ bits with success probability $b/(k_b-1)$, expose
everything after the first $j$ bits. Admissibility fixes the
prefix count, since the full count is $b$. The offset is

$$
 C_b=3^{\#\text{ suffix ones}} C_{\rm pre}+2^j C_{\rm suf}.
$$

Prefix offsets are below $p$ and distinct at a given prefix
count, since the offset and the count determine the parity
class. At most one prefix can hit a prescribed residue. Its
independent probability is $O(e^{-c_3\sqrt b})$. Conditioning
on the count and positivity costs $O(b^2)$ by the binomial mode
and rotation bound. Taking a union over $O(b)$ factors of
$D_b$ still gives $O(e^{-c_4\sqrt b})$ with a smaller constant.

Since $N\ge K^{\ell+1}\ge K^3$, one has $K/\sqrt N\le N^{-1/6}$.
Every exponential error above is $O(B^{-3})$ on taking $\eta$
sufficiently small. This proves (8). It also controls the possible
zero-gcd symbol from §3.

## 6. A divisor sieve in total variation

For the model $\nu^L\otimes\mu_\ell$, (7) holds with zero
error by (1). Its analogue of (8) follows from
$\sum_{p>B^3}p^{-\ell}=O(B^{-3})$. To compare the two laws,
let $f(y,z)$ be an arbitrary test bounded by one. Write
$\mu_{\rm Mob}$ for the Möbius function and $\tau$ for the
divisor count. For positive integers $d$ prime to six define

$$
 b_d(y)=\sum_{r\mid d}\mu_{\rm Mob}(d/r)f(y,r),\qquad
 |b_d(y)|\le\tau(d).
$$

Approximate $f(Y,Z)$ by $\sum_{d\le B,\,d\mid Z} b_d(Y)$
with the same coprimality restriction. This is exact for
$1\le Z\le B$. The expectation of the truncated sum differs
between the two laws by $O_\ell(e^{-c'\sqrt m}+B^7/N)$ by (7),
since $\sum_d\tau(d)d^{-\ell}<\infty$.

On the exceptional event (8), the truncation costs at most
$O(B^{-3}(1+B(1+\log B)))$ in expectation. Otherwise, for
$Z>B$ and each $d\le B$ dividing $Z$, multiply prime factors
of $Z/d$ with multiplicity until the product $e$ first exceeds
$B/d$. This yields $B<de\le B^4$. By (7) the probability for
this $d$, including the restriction $Z>B$ and no large prime,
is bounded by summing over $e$ prime to six and then enlarging
the numerical sum to

$$
 O_\ell\left(\sum_{B/d<e\le B^4/d}(de)^{-\ell}\right)
 =O_\ell\left(\frac1{d B^{\ell-1}}\right).
$$

The term $d=1$ also bounds the error in the original test.
Summing with weights $\tau(d)$ costs at most
$O_\ell((1+\log B)^2/B^{\ell-1})$. These bounds apply to
both laws and all tests. Finally the probability of either
valuation reaching its cap is $O(2^{-L}+3^{-L})$ in (4), and
the same up to the error of (7) for the comparison experiment.
Here $6^L d\le B^7$ and $L\le\sqrt m$ for small $\eta$.
The cap tail is $O(B^{-3\log_6 2})=O(B^{-1})$. Thus all errors
before the comparison in §3 are $O_\ell(B^{-4/5})$.
Substitution of $B$ and
the comparison error prove (2). $\square$

## 7. What the comparison establishes

For fixed $\ell$ the law in (1) is the classical coprimality
distribution with the Euler factors at two and three removed.
See [Nymann (1972)](https://doi.org/10.1016/0022-314X(72)90038-8)
for the independent-integer setting. Here the gaps are successive
distances along one orbit selected by its drop counts. Controlling
large primes in this dependent sample and retaining the boundary
law are essential steps.

Modular mixing itself has close prior work. The online manuscripts
[rStation 260, Lemma 4.1 and Theorem 2](https://rstation.ai/problems/collatz/papers/260)
and [263](https://rstation.ai/problems/collatz/papers/263)
address parity numerators with barriers, including an overlapping
or wider modulus range. The proof here uses only the project's
self-contained four-bit estimate. [rStation 316](https://rstation.ai/problems/collatz/papers/316)
studies extremal gcds of odd iterates. These comparisons are
preliminary and do not establish publication priority.

For exact finite tests, run the checker linked at the top. It
directly iterates two-drop periods at small levels and separately
counts offset residues for primes 3, 5, 11, 19, 23, 31 and 83.
Numerical agreement does not certify the asymptotic constants
in (2). The proof is a mathematical derivation with no formal
proof-assistant verification. Conditioning on prescribed drops
leaves the question of whether every starting value drops open.
