# Exactly 83 rational cycles on the 23 → 83 stride

16 December 2026 · [Exhaustive integer certificate](../experiments/denominator_83.py)
· [Prime-index strides](Drop-stride-chains.md) · [Cancellation tests](Successor-cancellation.md)

The old prime-index edge is $P(23)=83$, where $P(j)$ is prime
number $j$. It first reaches a common stride at
$$
                2^{12}-3^7=1909=23\cdot83.
$$
There are exactly **83** distinct positive rational Collatz cycles
of mean halving count $12/7$ whose reduced denominator divides 1909.
Every one retains 83 in the denominator. Only three cancel 23.
The count includes *all* least periods, up to cyclic rotation.

This is an enumeration theorem. We also prove that the equality
with the upper prime is unique even among **all divisors**
$Q\le D^{2/3}$ in the count range below. The count alone supplies no structural
correspondence with the 83 primes through 431 or evidence that
the index map causes this particular count.

## 1. The family, and why it tests cancellation

Use odd steps $x\mapsto(3x+1)/2^a$ on positive rationals with
odd numerator and denominator. Require the result to be odd,
so the exponent is forced. A word of $s$ steps, $N$ halvings,
prefix sums $A_j$ and positive $D=2^N-3^s$ has fixed point
$$
       C/D,\qquad C=\sum_{j=0}^{s-1}3^{s-1-j}2^{A_j}.
$$
Rotation gives the same denominator in lowest terms. Indeed
$2^{a_i}C_{i+1}=3C_i+D$ and $D$ is a unit at two and three.
Each $C_i$ is odd and prime to three by its first and last terms.
This proves that the prescribed exponents really occur.
For background see [Lagarias on rational cycles and the corresponding
integer maps](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf#page=2).

For least counts $s=7k$, $N=12k$, put
$$
 W_k=\frac{4096^k-2187^k}{4096-2187}.
$$
Requiring the reduced denominator to divide 1909 is **equivalent**
to $W_k\mid C$. It asks for cancellation of every factor added
on passing from the base counts to the multiple, including the
required multiplicities even at shared primes. Integer closure
asks in addition that $1909\mid C/W_k$.

| $k$ | Least odd period | Denominator 1 | 23 | 83 | 1909 |
|---:|---:|---:|---:|---:|---:|
| 1 | 7 | 0 | 0 | 2 | 64 |
| 2 | 14 | 0 | 0 | 1 | 7 |
| 3 | 21 | 0 | 0 | 0 | 5 |
| 4 | 28 | 0 | 0 | 0 | 2 |
| 6 | 42 | 0 | 0 | 0 | 1 |
| 12 | 84 | 0 | 0 | 0 | 1 |
| All other $k$ | | 0 | 0 | 0 | 0 |

The longest has minimum $139/1909$. The three minima of
denominator 83 are $109/83,157/83$ at period seven and $65/83$
at period fourteen. With an exponent cap of four, 67 cycles remain.
At $k=1$ the count of 66 also follows from
$\binom{12}{7}/12$ since 7 and 12 are coprime. The additional 17
cycles come from longer least periods.

## 2. Finite proof with no period cutoff

Scale every state by 1909 to get an odd integer $z$. The exact
map is now $z\mapsto(3z+1909)/2^{v_2(3z+1909)}$.
It includes states sharing factors with 1909. If $m$ is the
least scaled odd state on a cycle of the indicated mean, then
$$
  2^{12/7}
   =\left(\prod_{i=0}^{s-1}(3+1909/z_i)\right)^{1/s}
   \le 3+1909/m.
$$
Since $(13/4)^7<2^{12}$, we have $m<4\cdot1909$.
Every odd state is prime to three. This leaves 2,545 possible
minima. Run from each until a strictly smaller state or a repeat
appears. The former excludes a minimum. A repeat strictly above
the start excludes a cycle through the start by determinism.
The first return to the start gives the least period, and we test
$7N=12s$ with integers. The [checker](../experiments/denominator_83.py)
finishes every such path, with the following results.

| Stop | Count |
|---|---:|
| Drops below start | 2299 |
| Repeats above start | 159 |
| Returns with a different mean | 4 |
| Returns with mean $12/7$ | 83 |

The longest trace uses 101 odd steps. That is an observed maximum
after termination. The checker includes no time cutoff. It
reconstructs each return fraction, repeats the enumeration in
lowest terms separately for $1,23,83,1909$, and independently
enumerates all positive exponent compositions at $k=1,2$.
The other periods are covered by the minimum argument. In
particular $W_k\nmid C$ for every primitive word at every
$k\notin\{1,2,3,4,6,12\}$.

## 3. Uniqueness without imposing prime indexing

For positive integer counts $\log_2 3<N/s<2$, put $D=2^N-3^s$.
Let $B(N,s)$ count positive rational cycles up to rotation with
mean $N/s$ and reduced denominator dividing **this** $D$.
When the same ratio is written with different counts the allowed
denominator changes. The count is finite by the minimum argument
with upper bound $D/(2^{N/s}-3)$.

**Theorem.** For every positive divisor $Q\mid D$ with
$Q^3\le D^2$ we have
$$
                   B(N,s)\ge Q
$$
with equality exactly at $(N,s,Q)=(12,7,83)$.

**Prime-index corollary.** If $p$ is prime and $pP(p)\mid D$,
then $B(N,s)\ge P(p)$ with equality exactly at
$(N,s,p)=(12,7,23)$.

**Proof.** Each length-$N$ binary parity necklace with $s$ ones
gives one such rational cycle. Start at a one and record the
positive spacings of successive ones, including the wrap, as the
halving counts. The offset formula proves existence, and the
forced exponents imply that two different necklaces at this same
length cannot give the same cycle, even when words repeat.
Therefore $B(N,s)\ge\binom Ns/N$.

For $N\ge50$, $u=s/N$ lies between $1/2$ and $2/3$.
The binary entropy $H(u)$ is at least
$H(2/3)=\log_2 3-2/3>9/10$. At parameter $u$ the binomial mass
at $s$ is maximal by the ratio of successive masses, hence
at least $1/(N+1)$. Consequently
$$
 \binom Ns/N\ge \frac{2^{NH(u)}}{N(N+1)}
     >2^{2N/3}>D^{2/3}.
$$
The middle strict bound holds at 50 and persists since
$2^{7/30}>(N+2)/N$ there and afterwards.

For $2\le N<50$ discard all count pairs already satisfying
$\big(\binom Ns\big)^3>N^3 D^2$, where the cube is of the binomial coefficient.
The checker leaves just 20 pairs, all with $N\le20$. For each,
enumerate both divisors in every factorization by trial division
through $\lfloor\sqrt D\rfloor$. The only triple with $Q^3\le D^2$
and $NQ\ge\binom Ns$ is $(12,7,83)$. Section 2 proves equality
there. This establishes the theorem.

**Proof of the corollary.** For $p\ge2$ we have $P(p)<p^2$. For $p<32$ use the sieve in the
checker. For larger $p$, the elementary central-binomial estimate
$\pi(t)\ge t/(3\log_2 t)$ for integer $t\ge3$
([proof](Successor-rank-loss.md#3-why-the-first-four-primes-by-cost-are-2-3-11-and-5))
suffices at $t=p^2$, since $p>6\log_2 p$ there. Hence
$P(p)<(pP(p))^{2/3}\le D^{2/3}$.

At equality $P(p)=83$ forces $p=23$. This proves the corollary.

The counting rule was selected after observing the match.
The stronger theorem uses no prime indexing at all. Even the
sole candidate for equality is isolated by the necklace bound
and ordinary divisibility. Determining that the extra 17 cycles
bring the total exactly to 83 does require more information.
At the exceptional counts the slope gap alone already bounds any integer
minimum by four. This finite classification is not an exclusion
at near-critical count ratios. The separate
[23- and 83-period switch](Denominator-switch.md) uses those
numbers as design parameters and works with any two distinct prime periods for sufficiently large blocks.
