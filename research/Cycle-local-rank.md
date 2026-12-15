# How far can local prime tests distinguish an integer Collatz cycle?

15 December 2026 · Research draft · [Rank lower bound](Multiplicative-rank.md) ·
[Exact checker](../experiments/cycle_local_rank.py) · [Results](../experiments/cycle_local_rank_results.json)

The [prime-support bound](Prime-witness-count.md) raises a concrete question.
Could closing a cycle force so few primes that the lower bound becomes
impossible? The elementary integer upper bounds below leave room. There
is also a reason a proof using local divisibility alone is difficult.

**A rational cycle can have full multiplicative rank and have no
denominator prime anywhere up to its largest value.** In fact the
cutoff can exceed that value by an unbounded factor. Here a rational
number is integral at $p$ if its reduced denominator is prime to $p$.
This test says nothing about its size as a residue modulo $p$.

For example, start the odd map at $26938570025/425525537$ and take
the division exponents $2112212121221212212122$. This returns to the
start. The 22 odd states lie between 47 and 120. Their common reduced
denominator has no prime divisor through 10,000. No nonempty subset
of the 22 states has a product that is a rational square.

The result concerns **rational** periodic points. It does not imply
the existence of an integer cycle, or preclude using residues together
with bounds on the integer they must represent.

## 1. The two sides of the comparison

Write $x_0,\ldots,x_{s-1}$ for the odd states of a positive cycle of
least odd period $s$, with indices modulo $s$. Use natural logs except
where indicated. Put

$$
2^{e_i}x_{i+1}=3x_i+1,\quad N=\sum_i e_i,\quad
D=2^N-3^s,\quad \Delta=N\log 2-s\log 3.
$$

For odd-denominator rationals, odd means that the reduced numerator
is odd. Write $m=\min x_i$ and $M=\max x_i$. Multiplication gives

$$
0<\Delta=\sum_i\log(1+1/(3x_i))\le s/(3m).
$$

For integer states let $d$ be the number of primes dividing their
product and $r$ their multiplicative rank. Rotating to $x_0=m$, we have
$x_i+1\le(3/2)^i(m+1)$. By unique factorization,

$$
r\le d\le\pi(M),\qquad
\log((d+1)!)\le\sum_i\log x_i
\le s\log(1+s/(3\Delta))+\binom{s}{2}\log(3/2). \tag{1}
$$

In particular $d\ll s^2/\log s$ since $D\ge1$ implies
$\Delta\ge\log(1+3^{-s})$. There is a large gap down to
$r\gg(\log s)^2/\log\log s$ from the companion draft. The
upper bound $r\le\pi(M)$ for a given $M$ need not contradict
that lower bound.

**Theorem.** Fix $0\le\beta\le1$. For infinitely many $s$, there are $\exp(\Omega(s))$
distinct positive rational cycles of least odd period $s$ such that

* $N=\lceil s\log_2 3\rceil$, all $e_i\in\{1,2\}$, and
  $x_i\asymp s(\log s)^\beta$ uniformly in $i$.
* Every state is integral at every prime $p\le c s(\log s)^{1-\beta}$,
  where $c>0$ is absolute. The common reduced denominator exceeds
  $\exp(c' s)$ for an absolute $c'>0$.
* The $s$ states are independent in
  $\mathbb Q_{>0}^{\times}/(\mathbb Q_{>0}^{\times})^2$. Their reduced
  numerators separately have the same independence property.

The last point implies multiplicative rank $s$. In a putative nonzero
integer-exponent relation, divide the exponents by their common power
of two and reduce modulo squares. At least one exponent is then odd.
It also follows that the **reduced numerators** use at least $s$
distinct primes. Indeed, their valuation vectors modulo two have dimension $s$.

For $\beta=0$ all states have size comparable to $s$ and the cutoff
is at least $c s\log s$. For $0<\beta<1/2$ the cutoff still exceeds
the maximum by an unbounded factor and $\Delta\to0$. For any fixed
$\beta<1$ an integer cycle at this height would have rank at most
$\pi(M)\ll s/(\log s)^{1-\beta}=o(s)$. Thus the examples separate
two tests, integrality at each prime up to $M$ and actual realization
by integers of size at most $M$. We make no claim that the examples
pass all tests on possible integer cycles.

## 2. Finding clocks with a small part to cancel

Let $a/b$ run through upper continued-fraction convergents of
$\alpha=\log_2 3$, and $a'/b'$ be the immediately preceding lower
convergent. Then $ab'-ba'=1$, $0<a-b\alpha<1/b$ and
$1/(2b)< b'\alpha-a'<1/b$. These follow from the continued-fraction
recursion, or the formula for the error at the preceding convergent
with next complete quotient. Put

$$
K=\lfloor b/(8(\log b)^\beta)\rfloor,\qquad P=\eta K^2\log K,
$$

where $\eta>0$ is a sufficiently small absolute constant.
Use all coprime pairs $(k,l)$ in $[2K,3K]\times[K/2,K]$ and set
$(N,s)=k(a,b)-l(a',b')$. There are $\gg K^2$ pairs. For example,
the proportion removed by a common divisor is at most
$\sum_{j\ge2}j^{-2}+O((\log K)/K)<1$ for large $K$ by counting
multiples in both intervals. We have $\gcd(N,s)=1$,
$bK\le s\le 3bK$, and
$K/(4b)<N-s\alpha<4K/b\le1/2$. Thus
$P\asymp s(\log s)^{1-\beta}$ and $N$ is
the ceiling claimed in the theorem for large $b$.

We select a pair for which the full small-prime part of $D$ satisfies

$$
B=\prod_{p\le P}p^{v_p(D)},\qquad
\log B\ll P^{3/4}\le s^{0.77} \quad\text{for large }s. \tag{2}
$$

Here and below constants in asymptotic inequalities are fixed.
For a prime $5\le p\le P$, delete the single pair with largest
$v_p(D)$, breaking ties arbitrarily. Do this using the original list
for every prime. Since $\pi(P)\ll P/\log P\ll\eta K^2$ for large
$K$, choosing $\eta$ small leaves a positive proportion. The primes 2 and 3 never divide $D$.

For this $p$ consider two original pairs with $v_p(D)\log p\ge t>0$.
Modulo $p^h$ for $h=\lceil t/\log p\rceil$, both $(N,s)$ and
$(\widetilde N,\widetilde s)$ lie in the kernel of
$(u,v)\mapsto 2^u3^{-v}$. Its index is the order of the subgroup
generated by 2 and 3. This order divides the absolute determinant of
the two vectors, which equals $|k\widetilde l-\widetilde k l|$.
It is at least $H_p=\operatorname{ord}_p(2)$ and also $\gg t^2$,
since all distinct integers $2^i3^j<p^h$ for $i,j\ge0$ give distinct
group elements, including a square of side comparable with $t$ for
large $t$. Thus the slopes $k/l$ in a bounded interval are distinct
and separated by $\gg\max(t^2,H_p)/K^2$.

There are at most $1+O(K^2/\max(t^2,H_p))$ such pairs. Deleting the
maximum for this prime removes the 1 whenever the count is positive.
Integrating the remaining count over $t>0$ bounds the sum of costs
$v_p(D)\log p$ by $O(K^2/\sqrt{H_p})$. At most $O(T^2)$ primes
have $H_p\le T$ since they divide $\prod_{j\le T}(2^j-1)$. Sorting
by order therefore gives $\sum_{5\le p\le P}H_p^{-1/2}\ll P^{3/4}$,
with the sum over primes. Average over surviving pairs to obtain (2).

## 3. Independent changes to an exponent word

Start with $e_i=\lfloor(i+1)N/s\rfloor-\lfloor iN/s\rfloor$.
For large $s$, $3/2<N/s<5/3$. The ones are isolated and successive
ones are two or three positions apart, also across the boundary.
Indeed the number of ones in an interval of length $h$ differs from
$h(2-N/s)$ by less than 1. The word starts with 1 and ends with 2.
At each disjoint pair $12$ independently retain $12$ or use $21$
with equal probability. There are $2s-N\asymp s$ fair bits.

For a word beginning at any slot $i$, let $A_{i,j}$ be the total
exponent in its first $j$ steps, with $A_{i,0}=0$. Define

$$
C_i=\sum_{j=0}^{s-1} 3^{s-1-j}2^{A_{i,j}},\qquad x_i=C_i/D. \tag{3}
$$

This is the classical rational-cycle formula, see [Lagarias,
Theorem 2.1](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf).
Direct rotation gives $2^{e_i}C_{i+1}=3C_i+D$. Every $C_i$ and $D$
is odd, so the exact division exponents are as prescribed.
All $\gcd(C_i,D)$ are equal since $\gcd(6,D)=1$. The common reduced
denominator is $Q=D/\gcd(C_0,D)$. The odd period is exactly $s$,
since repeating a shorter word would give a common divisor of $s,N$.

At most two switched pairs straddle the ends of an interval, so
$|A_{i,j}-jN/s|\le3$. Each term in (3) is comparable to $3^{s-1}$
because $0\le j\Delta/s\le\Delta=O(1)$. As
$D=3^s(e^\Delta-1)$, all $x_i\asymp s/\Delta\asymp s(\log s)^\beta$.

For a pair starting at offset $j$ in (3), wholly inside the word,
switching it increases $C_i$ by $w_j=2^{A_{i,j}+1}3^{s-2-j}$.
The coefficient is independent of all other complete switches.
Fix any switch cut by the starting boundary. In order, consecutive
complete switch coefficients then satisfy

$$
3^d w_{j+d}=2^a w_j,\qquad d\in\{2,3\},\quad a\in\{3,5\}, \tag{4}
$$

since between successive pair starts the original pattern is $12$
or $122$. Each coefficient is a unit modulo every modulus prime to 6.

## 4. A uniform residue estimate

For $n$ consecutive independent switches as in (4), fix everything
else. For a modulus $m_0\ge2$ prime to 6 the distribution of $C_i$
has point probabilities $(1+E)/m_0$, with $E$ depending on the point.
For absolute constants $c_1,C_1>0$, whenever $n\ge C_1\log(2m_0)$,

$$
|E|\le \exp\!\left(C_1\log(2m_0)
\exp(-c_1 n/\log(2m_0))\right)-1. \tag{5}
$$

Here is the proof, including the uniformity in composite moduli.
For frequency $h\bmod m_0$, use signed representatives $y_j$ of
$h w_j$ in $(-m_0/2,m_0/2]$. Each switch contributes a Fourier
factor of magnitude $|\cos(\pi y_j/m_0)|$. Take blocks of
$L=2+\lceil\log_3 m_0\rceil$ consecutive switches. In a block record
the $L-1$ integers

$$
(2^a y_j-3^d y_{j+d})/m_0.
$$

They are bounded in absolute value by 30. This record determines $h$.
Indeed for two identical records, iterating the homogeneous difference
equations makes the difference of the first representatives divisible
by $3^{\sum d}>m_0$. The representatives coincide and the first
coefficient is a unit. The all-zero record belongs only to $h=0$.

Every nonzero recorded integer requires at least one adjacent
$|y_j|\ge m_0/60$. A representative serves at most two such integers.
With $\rho=\cos(\pi/60)<1$, the product $F(h)$ of magnitudes on this
block is at most $\rho^{u/2}$ for $u$ nonzero entries. Hence for
$q=\lfloor n/L\rfloor\ge1$,

$$
\sum_{h\ne0}F(h)^q\le(1+60\rho^{q/2})^{L-1}-1.
$$

Apply Hölder to the product over the $q$ blocks with exponent $q$
for each. The same upper bound holds for the sum of the absolute
nonzero Fourier coefficients of the entire distribution, since
leftover factors are at most one. Fourier inversion gives (5).

Condition on $\mathcal E=\{B\mid C_0\}$, equivalent to $B\mid C_i$
for every $i$. By (2) and (5) this has probability $(1+o(1))/B$,
also valid when $B=1$. It ensures local integrality for all $p\le P$.
For any fixed $i$ and $d$ prime to $6D$ with $\log d\le s^{0.92}$,
apply (5) modulo $Bd$ and $B$, fixing a boundary switch if needed.
The Chinese remainder theorem gives, uniformly in $i,d$ and $a$,

$$
\Pr(x_i\equiv a\pmod d\mid\mathcal E)
=\frac{1+O(s^{-20})}{d}. \tag{6}
$$

The same conclusion holds for $C_i$ because $D$ is a unit modulo $d$.
It uses $n\gg s$ and $\log(Bd)=O(s^{0.92})$.

## 5. The denominator after small primes have been cancelled

In fact $\gcd(C_0,D)=B$ with probability $1-o(1)$ given $\mathcal E$.
Every prime $p\mid D/B$ exceeds $P$. For $\log p\le s^{0.9}$ use
(5) modulo $Bp$. Although $D$ is not invertible there, the event
$p\mid C_0$ is a condition on the numerator itself and has conditional
probability at most $2/p$. There are $O(s/\log P)$ primes dividing
$D/B$ since $\log D=O(s)$. The sum of these bounds is $o(1)$.

For a larger prime fix all but $\lfloor s^{0.8}\rfloor$ consecutive
switches. Their enclosing exponent segment has length $O(s^{0.8})$
with fixed total exponent. Its additive constants, defined as in
(3) just for the segment, are distinct. Indeed, if two exponent words
differ first at slot $t$ with common preceding sum $a$, that slot cannot
be the last since the total sums agree. In the difference of constants
the term at $t+1$ has exact 2-adic valuation $a+1$, while all subsequent
terms are divisible by $2^{a+2}$. Earlier terms cancel.

These constants are at most $\exp(O(s^{0.8}))<p$ for large $s$ and
enter $C_0$ with a common coefficient that is a unit modulo $p$.
Thus at most one switch assignment hits zero. The unconditional
probability is at most $2^{-\lfloor s^{0.8}\rfloor}$. Even after
multiplication by $O(B)$ to condition on $\mathcal E$ and summation
over primes of $D/B$, this is $o(1)$ by (2). This proves the claim.
In particular $Q=D/B=\exp((\log 3+o(1))s)$ on this event.

## 6. Private prime factors at almost every position

From now on probabilities are conditional on $\mathcal E$ only.
Let $\mathcal L$ be the primes $s^4<p\le z=\exp(s^{0.9})$
not dividing $D$. A hit at $i$ means $p\mid C_i$. For each fixed $i$,

$$
\Pr(\text{no hit at }i)\ll (\log s)/s^{0.9}. \tag{7}
$$

Here are details of the sieve. Let $H=\sum_{p\in\mathcal L}1/p$.
The elementary estimate $\sum_{p\le y}1/p=\log\log y+O(1)$ gives
$H=0.9\log s-\log\log s+O(1)$, as omission of primes of $D$
costs $O(s/s^4)$. For completeness, the Euler product through $y$
dominates the harmonic sum through $y$. For its upper bound, changing
the exponent 1 to $1+1/\log y$ changes its logarithm by at most
$\sum_{p\le y}(\log p)/(p-1)/\log y=O(1)$ by the Chebyshev bound
$\pi(y)\ll y/\log y$ and partial summation. The changed product is
at most $1+\log y$ by integral comparison. Taking logs gives the estimate.

Truncate inclusion-exclusion at the first even integer $J\ge20\log s$.
This gives an upper bound. Every product of at most $J$ tested primes
has logarithm $\le J s^{0.9}\le s^{0.92}$ for sufficiently large $s$.
By (6), joint hit probabilities equal the product of the reciprocals
up to relative error $O(s^{-20})$. Summed absolute errors are
$O(s^{-20}e^H)$. Extending the independent expansion to the full
product costs at most $\sum_{j>J}H^j/j!\ll s^{-10}$ by
$j!\ge(j/e)^j$ and $H\le\log s$ for large $s$. The product is at
most $e^{-H}$, proving (7).

With probability $1-o(1)$ every hit is to exponent one, and no hit
prime occurs at two slots. For the first assertion, sum $2/p^2$ over
the $s$ slots and $p\in\mathcal L$ using (6) with $d=p^2$.
For the second, fix two distinct slots and take the shorter cyclic
arc between them. Condition on every switch touching that arc,
including its boundary pairs. The affine equation along it is

$$
2^A x_j=3^h x_i+C_{ij},\qquad 0<C_{ij}\le\exp(O(s)).
$$

A double hit requires $p\mid C_{ij}$. At most $O(s/\log s)$ primes
above $s^4$ qualify. The complementary arc still contains $\gg s$
consecutive free switches. Thus (5) modulo $Bp$ and $B$ bounds each
conditional hit probability by $2/p$, uniformly even after fixing
the arc. The double-hit probability per pair is $O(s^{-3}/\log s)$.
Summation over pairs proves the assertion.

By (7) and Markov's inequality, with probability $1-o(1)$ at most
$s^{0.15}$ slots lack a hit. At every other slot there is a prime
of valuation exactly one there and zero at all other slots. This
holds for both $x_i$ and $Y_i=C_i/B$, since $p\nmid D$. Any subset
whose product is a square, for either family, must therefore be
supported on at most $s^{0.15}$ slots.

## 7. Eliminating small square products

We bound the chance of a square for **each fixed subset**, without
conditioning on the exceptional slots of §6. Take $j$ slots with
$1\le j\le s^{0.15}$. A largest gap between successive marked
slots contains at least $s/j$ steps. Keep the complete switches
inside this gap free and fix all others, including switches straddling
an endpoint. There are $\gg s^{0.85}$ consecutive free switches.
Rotate to the first marked slot after this gap. All $j$ observations
are now fixed positive-slope affine forms in that first value $X$,
with power-of-two denominators. The first form is $X$ itself.

Choose $L=\lceil20j\log s\rceil$ distinct primes in $[s^3,s^4]$
avoiding $D$ and the positive additive constants between all pairs
of marked slots in this linear order. The excluded product has log
$O(s j^2+s)$, so there are ample primes by the prime number theorem.
These choices use only the fixed data. At each such prime the forms
have nonzero slopes and distinct roots, since a common root would
annul the intervening additive constant. Their product is a squarefree
polynomial of degree $j$. The product for $Y_i$ differs by a nonzero
factor $(D/B)^j$ and has the same property.

For a uniform $X$ modulo such a prime $p$, either polynomial takes a
square value, allowing zero, with probability at most

$$
\frac12+\frac{j}{2p}+\frac{j-1}{2\sqrt p}<\frac35
$$

for large $s$. This is the [Weil bound for multiplicative characters,
Lemma 2](https://personales.unican.es/gomezd/Articles/Winterhof/dicksonchar.pdf)
applied to the quadratic character, with at most $j$ zeros counted
separately. A rational square with denominator a unit at $p$ must
pass this test.

The product of the $L$ primes times $B$ has logarithm at most
$O(s^{0.77}+j(\log s)^2)$. Hence (5) on the free gap, followed by
conditioning on $\mathcal E$, gives every residue vector of $X$
modulo these primes probability at most twice its uniform probability.
The estimate is uniform in the fixed data. The chance that either
product is a square is at most $4(3/5)^L$. Summing over at most $s^j$
subsets of each size $j$ gives $o(1)$. Together with §6 this proves
independence modulo squares for both families with probability
$1-o(1)$ given $\mathcal E$.

By §5 the $Y_i$ are the reduced numerators with conditional probability
$1-o(1)$. There are $2^{2s-N}$ distinct switched words, and
$\Pr(\mathcal E)=(1+o(1))/B=\exp(-o(s))$. Each cycle accounts for
at most $s$ choices of starting odd slot. This proves the theorem. $\square$

## 8. An integer obstruction for every word in the construction

There is also a deterministic way to distinguish these words from
integer cycles. It uses how many short patterns occur around the
cycle, without the rank calculation. Let $L_h$ count distinct cyclic
blocks of $h$ exponents and let $A_h$ be their minimum exponent sum.
Write $u_i=Q x_i$ for the reduced numerators. Two equal blocks give

$$
2^A (u_{i+h}-u_{j+h})=3^h(u_i-u_j)
$$

with $A\ge A_h$. Hence $2^{A_h}\mid u_i-u_j$. The $s$ numerators
are distinct positive integers, so

$$
s\le L_h(1+QM/2^{A_h}). \tag{8}
$$

In our family $A_h\ge hN/s-3$ by §3. A block before switching is
determined by the initial fractional part of $iN/s$. The floor
functions for the next $h$ positions have at most $h$ breakpoints,
so there are at most $h+1$ such blocks. To allow switches examine
a block extended by one slot at each end. It contains at most
$(2-N/s)(h+2)+1$ ones, and every switch affecting the original
block begins at one of these. Thus $L_h\ll(h+3)2^{(2-N/s)h}$.

Taking $h=\lceil\log_2(QM)/(N/s)\rceil$ in (8) yields

$$
s\ll (1+\log(QM))(QM)^{(2-\alpha)/\alpha},\qquad
\alpha=\log_2 3.
$$

If $h>s$, the same inequality holds directly from $QM>2^N$.
Consequently $QM\gg(s/\log s)^{\alpha/(2-\alpha)}$ for large $s$,
by separating the case $QM>s^4$. The exponent is about 3.82.
Since $M\ll s\log s$, **no sufficiently long word in this family
can represent an integer cycle**. This includes exceptional switch
assignments excluded from the probabilistic proof. For unrestricted
integer cycles (8) still holds with $Q=1$, but the needed bound on
$L_h$ is missing.

## 9. A ten-bit certificate for 75 independent switches

For $s=181$ and $N=287$, form the floor word of §3 and allow each
of its 75 disjoint $12$ pairs to switch independently. For every
assignment the starting value is

$$
x_0=\frac{C_{\rm base}+\sum_j\epsilon_j w_j}{D},
\qquad \epsilon_j\in\{0,1\}.
$$

All weights are positive. Rounding the minimum up and the maximum
down gives the **integer interval $[517,688]$**. Since $D$ is odd,
the same formula determines $x_0$ modulo $2^{10}$ even for the
rational solutions. Only the pairs at offsets 0, 2 and 4 have
weights nonzero modulo $2^{10}$. The eight possible residues are

$$
107,\ 121,\ 235,\ 777,\ 891,\ 905,\ 1017,\ 1019.
$$

None lies in the interval. **All $2^{75}$ marked words in this
family are excluded for integers**, including the 181-state rational
example below. This uses just the range and three switches.
It illustrates how a size test can use information a denominator
test misses. It is not a search over all words of this period or
an improvement to general period records.

## 10. Exact examples and limits

Run `python3 experiments/cycle_local_rank.py`. The program tests
1,176 pairs of primitive clock parameters for the determinant step.
For a separate finite test it takes the full part of $D$ at primes
through 10,000. Every accepted assignment cancels that entire part.
It checks the reduced orbit, all rotations of (3), and the rank of
the quadratic-character matrix over $\mathbb F_2$. Each row uses a
prime avoiding every numerator and the denominator. A square subset
would lie in its kernel. The linked JSON includes a set of row primes
for the first full-rank example in each family.

|Odd period|Shortened period|Part to cancel|Assignments tested|Cancelled|Full rank among cancelled|
|---:|---:|---:|---:|---:|---:|
|22|35|7|512|74|74|
|43|69|115|131,072|1,139|1,139|
|181|287|25|16|1|1|

The first two rows exhaust their switch families. The last stops at
the first certificate and includes a prime square in the cancellation.
Counts refer to marked words, without identifying rotations. As a
second certificate, removing every factor shared with another reduced
numerator leaves a nonsquare at each slot of every accepted example.

**What remains.** The examples with $\beta<1/2$ pass the
denominator test for every prime below their size for large $s$. Other tests distinguish them. For
instance a prime above the size of a positive integer cannot divide it,
whereas §6 supplies exactly such numerator primes on most rational
slots. For an integer cycle one needs $D\mid C_0$, so the untested
large-prime part matters. No upper bound here contradicts the rank
lower bound for all possible integer cycles. This is a paper argument
with finite checks, without Lean verification or a priority claim.
