# Counting first drops past the number of exponent bits

[Main results](Exceptional-power-descent.md) · [Earlier counting argument](Power-orbit-frequencies.md) · [Binary decisions](Prime-power-bits.md)

For positive integers use $T(x)=x/2$ on even inputs and
$T(x)=(3x+1)/2$ on odd inputs. Write $\tau(x)$ for the first
$j\ge1$ with $T^j(x)<x$, or infinity if there is no such $j$.
All logarithms below are to base 2 unless explicitly indicated.

Fix an odd base $p>1$ and a positive odd cofactor $A$.
The implied constants are independent of $A$. Put

$$
 t=1/\log_2 3,\quad h=-t\log_2 t-(1-t)\log_2(1-t),\quad
 \gamma=\tfrac14+\tfrac h2,\quad
 D=1-h+\gamma=\tfrac54-\tfrac h2,\quad
 \beta=\gamma/D.
$$

Numerically $h=0.9499555271\ldots$, $1/D=1.2902855595\ldots$,
and $\beta=0.9354283393\ldots$.

## Theorems

**Upper bound.** In any interval of $X$ consecutive positive
exponents, at most

$$
\boxed{O_p\left(\frac{X^\beta}{(\log X)^{\beta+1/2}}\right)}
$$

have $\tau(Ap^m)>\lfloor(\log X-\log\log X)/D\rfloor$.
This holds for large $X$ and bounds in particular the number for
which $\tau$ is infinite. The earlier argument at the shorter
deadline gave only $O_p(X^h)$.

**How the exceptions thin out.** Assume $A=1$ and $p\equiv3\pmod4$.
Write $F_p(K,L)$ for the number of exponents $2^K\le m<2^{K+1}$
with $\tau(p^m)>L$. For any fixed $1\le c<1/D$, uniformly for
$K\le L\le cK$,

$$
 F_p(K,L)\asymp_p \frac{2^{K-(1-h)L}}{L^{3/2}}.                    \tag{1}
$$

In particular $F_p(K,K)\asymp_p 2^{hK}/K^{3/2}$. Even within
this exceptional set, the fraction still above the start at
all times through $K+w$ is comparable to $2^{-(1-h)w}$ for
$0\le w\le0.28K$. It tends to zero whenever $w$ tends to infinity
in this range. This concerns finite windows of each trajectory.

## 1. Turn the orbit test into a set of residues

A word records input parities, 1 for odd. Two starts share $L$
decisions precisely when equal modulo $2^L$. Indeed each shared
decision divides their difference by 2 and possibly multiplies it
by 3. This gives a bijection from residues to words by counting.

Write $S_i$ for the number of ones through time $i$ (among the
first $i$ decisions). The exact identity
$2^i T^i(x)=3^{S_i}x+C_i$ has $C_0=0$ and
$0\le C_i\le 3^i-2^i$. On a one, replace $C_i$ by $3C_i+2^i$,
and on a zero leave it alone. In particular for $m\ge L$ the
start $Ap^m$ exceeds every $C_i$ for $i\le L$. Thus

$$
\tau(Ap^m)>L\quad\Longleftrightarrow\quad
 S_i-ti>0\quad(1\le i\le L).
$$

Let $W_L$ denote this set of words, also regarded as residues
in the odd unit group $G_L=(\mathbb Z/2^L\mathbb Z)^\times$.
The first decision of a surviving word must be odd.

## 2. Counting paths with a specified middle height

We need two estimates. Put $Y_i=S_i-ti$.
For $L/4\le j\le L/2+1$,

$$
 |W_L|\asymp 2^{hL}L^{-3/2},\qquad
 \sum_{w\in W_L}(1+Y_j^2/L)\ll 2^{hL} L^{-3/2}.               \tag{2}
$$

For the lower bound take all words with exactly $\lceil tL\rceil$
ones. In every class of cyclic rotations, cutting just after the
smallest partial height produces a surviving word. Heights at
different positions cannot tie because $t$ is irrational. There
are at least $\binom{L}{\lceil tL\rceil}/L$ surviving words,
giving the lower bound by Stirling's estimate.

For the upper bound use independent bits with probability $t$ of
one. This is a counting device. The walk $Y_i$ now has mean-zero
increments bounded by 1 and variance $\sigma^2=t(1-t)$. Each word
ending at height $x$ has probability $2^{-hL}(t/(1-t))^x$.

Here are two elementary random walk estimates, also valid with
the increments negated. The chance of staying strictly positive
for $n$ steps starting from $y\ge0$ is $O((y+1)/\sqrt n)$.
To see this take $H=\sqrt n$, handle $y\ge H$ trivially, and
stop at the first exit from $(0,H)$ after at least one step or at
time $n$, whichever occurs first. Let $Z$ be the stopped height.
By conditioning on each increment before stopping, $\mathbb E Z=y$
and $\mathbb E(Z-y)^2=\sigma^2\mathbb E[\text{stopping time}]$.
We have $-1\le Z\le H+1$, whence
$Z^2\le H Z+H+1$. The probability of exiting at the top is
at most $(y+1)/(H+1)$ and the probability of lasting until $n$
is at most $(Hy+H+1)/(n\sigma^2)$. This proves the claim.
Also, starting at zero and stopping only at the first nonpositive
height or time $j$, the second-moment identity and summation of
the preceding tail bound give
$\mathbb E[Y_j^2\,;\,W_j]\ll\sqrt j$.

Split the word into the first $j$ bits, a middle part, and the
last $\lfloor L/4\rfloor$ bits. All lengths are comparable to $L$
for large $L$. For an endpoint $x>0$ the first part must survive,
costing $O(L^{-1/2})$ in probability even with the factor
$1+Y_j^2/L$. Read the last part in reverse with negated increments
starting at $x$. It must survive too, costing $O((x+1)L^{-1/2})$.
After these two independent parts are fixed the middle needs an
exact sum, with probability $O(L^{-1/2})$ by the largest binomial
point mass. We can ignore all other restrictions on the middle.
Multiply the estimates and sum over possible positive $x$, spaced
by one, with weight $2^{hL}((1-t)/t)^x$. The geometric sum with
factor $x+1$ is bounded. This gives (2).

## 3. A cancellation estimate for the surviving words

A character here is a multiplicative homomorphism from $G_L$ to
the unit circle. For a nonprincipal character $\chi$ let $2^l$
be the smallest modulus through which it factors. Take
$j=\lceil l/2\rceil$ and $Q=2^{l-j}$. On the subgroup of elements
$1+2^j z$ modulo $2^l$, multiplication adds the parameters modulo
$Q$. Consequently

$$
 \chi(1+2^j z)=\exp(2\pi i c z/Q)
$$

for an odd $c$. Even $c$ would make the character trivial on the
kernel of reduction to modulus $2^{l-1}$.

Split a word at $j$. For a given number $s$ of ones in the first
part, take all surviving prefixes $u$ with that count and all
suffixes $v$ that work from height $s-tj$. Let the two set sizes
be $A_s,B_s$. **Every such prefix may be paired with every such
suffix**, because the remaining tests use only that height.

For each prefix let $a_u=-3^{-s} C_j(u)\bmod 2^l$.
It is odd and distinct modulo $2^j$ across the prefixes.
Let $b_v$ be the residue modulo $Q$ for the first $l-j$ decisions
of the suffix. The residue for the whole word satisfies

$$
 n\equiv a_u+2^j3^{-s}b_v\pmod{2^l}.
$$

This follows by solving $2^j T^j(n)=3^s n+C_j(u)$.
Its character value is therefore

$$
 \chi(a_u)\exp\left(2\pi i\, c\,3^{-s}a_u^{-1}b_v/Q\right).
$$

The row frequency $c3^{-s}a_u^{-1}\bmod Q$ has multiplicity at
most $2^{2j-l}$. The column $b_v$ has multiplicity at most
$2^{L-l}$. Grouping equal rows and columns, their respective
squared Euclidean norms are bounded by $2^{2j-l} A_s$ and
$2^{L-l} B_s$ by Cauchy–Schwarz. The matrix of additive characters
modulo $Q$ has norm $\sqrt Q$ by orthogonality. Thus

$$
 \left|\sum_{n\in W_L}\chi(n)\right|
 \le 2^{(j+L-l)/2}\sum_s\sqrt{A_s B_s}.                        \tag{3}
$$

For $l\ge L/2$, weighted Cauchy–Schwarz and (2) give

$$
 \sum_s\sqrt{A_sB_s}
 \le \left(\sum_s\frac{1}{1+(s-tj)^2/L}\right)^{1/2}
 \left(\sum_s(1+(s-tj)^2/L)A_sB_s\right)^{1/2}
 \ll 2^{hL/2}L^{-1/2}.
$$

The first sum is $O(\sqrt L)$, by comparison with an integral.
For $l<L/2$ the unweighted bound $\sqrt{(L+1)|W_L|}$ suffices.

## 4. Count powers in an interval of exponents

For an exponent interval $I$ of length $X$ define $M(I)$ as the
number of $m\in I$ with $Ap^m\bmod 2^L$ in $W_L$.
Let $R_l$ denote the order of $p$ modulo $2^l$. For fixed odd
$p>1$, $R_L\asymp_p 2^L$ by successive squaring. Put

$$
 \mu_L=\frac{|W_L\cap A\langle p\rangle|}{R_L}.
$$

We prove, with absolute constants in the error terms,

$$
 \lfloor X/2\rfloor\mu_L-O(2^{\gamma L}/\sqrt L)
 \ \le M(I)\le\ 2X\mu_L+O(2^{\gamma L}/\sqrt L).               \tag{4}
$$

For the upper bound majorize the interval $[a,a+X-1]$ by the
weighted multiset $a+u-v$ with $0\le u<2X$, $0\le v<X$,
weight $1/X$ for each pair. Each exponent in the interval has
weight one. Outside it interpret negative powers using the inverse
modulo $2^L$. For the lower bound put $H=\lfloor X/2\rfloor$,
take $a+H-1+u-v$ with $0\le u,v<H$ and weight $1/H$.
This is supported inside the interval with weights at most one.
We can assume $X\ge2$.

Expand the indicator of $W_L$ by the character orthogonality
identity on $G_L$. Characters with $\chi(p)=1$ contribute exactly
the mass of the multiset times $\mu_L$. Averaging over a full
period in $m$ retains precisely these characters. The other terms
involve (3) times a normalized weighted geometric sum.

For clarity, among all characters factoring modulo $2^l$ the
values $\chi(p)$ run uniformly over the $R_l$th roots of unity.
This follows by orthogonality applied to powers of $p$.
For either multiset let $u,v$ range over lengths $U,V$ with
$U\le2V$ and weight $1/V$. For $z=\chi(p)\ne1$, reduce both lengths
modulo $R_l$ to $U',V'$ without changing the geometric sums.
By Cauchy–Schwarz and orthogonality over the roots of unity,

$$
 \frac1{|G_L|V}\!
 \sum_{\substack{\chi\ \mathrm{mod}\ 2^l\\\chi(p)\ne1}}
 \left|\sum_{u<U}z^u\right|\left|\sum_{v<V}z^{-v}\right|
 \le\frac{|G_l|}{|G_L|}\frac{\sqrt{U'V'}}{V}
 \le \sqrt2\,2^{l-L}.
$$

This also bounds the sum for exact conductor $2^l$.
Multiply (3) by this last bound. The factor outside the sum over
$s$ is $O(2^{L/4}2^{-3(L-l)/4})$. Summing over $l\ge L/2$ gives
$O(2^{\gamma L} L^{-1/2})$. The smaller conductors are exponentially
suppressed, even with the weaker unweighted bound. This proves (4).

## 5. The new deadline and its limits

Always $\mu_L\ll_p 2^{-(1-h)L} L^{-3/2}$ by (2). If $A=1$ and
$p\equiv3\pmod4$, put $d=v_2(p+1)$. Odd powers fill exactly
the class $p\bmod 2^{d+1}$ at every higher precision since
$v_2(p^2-1)=d+1$. The forced parity prefix is $1^d0$ (here $1^d$
means $d$ ones). It has positive height at every positive position
because $d\ge2$. Appending any surviving word yields
$\mu_L\gg_p 2^{-(1-h)L}L^{-3/2}$. This proves (1) by (4),
since the error divided by the scale of the main term is
$O_p(L 2^{DL-K})$. The same comparison works up to
$L\le(K-\log K-C_p)/D$ for a sufficiently large constant $C_p$.

For the general upper bound take $K=\log X$ and
$L=\lfloor(K-\log K)/D\rfloor$. Each term on the right of (4)
is $O_p(X^\beta K^{-\beta-1/2})$. The at most $L$ small exponents
excluded in §1 are absorbed in this bound.

In particular, for $A=1$ and $p\equiv3\pmod4$, of the exponents
missing the original deadline in a dyadic block, at most a fraction
$O_p(2^{-(h-\beta)K} K^{1-\beta})$ miss the longer deadline too.
The bound goes to zero, but the number it allows goes to infinity.
The estimates alone cannot exclude every exponent.
