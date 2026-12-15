# How an exponent moves a binary decision

[Interactive experiment](https://prime-returns.boomingnote6.chatgpt.site/#powers) · [Exact tests](../experiments/prime_power_bits.py) · [Results](../experiments/prime_power_bits_results.json) · [Cycle consequence for all primes](Binary-prime-balance.md)

Let $P(i)$ be the $i$th prime, counting 2 first. For any odd prime $p$
compare $p^2$ with $q=P(p)$. Replacing a pair by the next prime is a
[prime-index carry](Prime-index-carries.md). It is a separate operation
from moving along a Collatz orbit.

For example, $13^2=169$ and $P(13)=41$. The difference is exactly
$128=2^7$. Their binary representations end in the same seven digits.
They make the same first seven odd/even decisions. Squaring both
numbers extends that agreement by one decision.

| Pairs replaced | Left start | Right start | Shared decisions | First different decision, counting from 1 |
|---:|---:|---:|---:|---:|
| 1 | $13^2$ | $41$ | 7 | 8 |
| 2 | $13^4$ | $41^2$ | 8 | 9 |
| 4 | $13^8$ | $41^4$ | 9 | 10 |
| 8 | $13^{16}$ | $41^8$ | 10 | 11 |
| 1,024 | $13^{2048}$ | $41^{1024}$ | 17 | 18 |

The input $45=3^2\cdot5$ fits the same picture. The first carry
compares 45 and 25. Their difference has exactly two factors of 2.
The second carry compares 25 and 11, which share just one decision.

## 1. A formula for every prime

Use one division per decision. At an even input take $x/2$ and at
an odd input take $(ax+b)/2$, with $a$ odd, $a\ge3$, and $b=\pm1$.
A decision is the parity of the input. The same decision counts
work for $3x+1,3x-1,5x+1,7x+1$. The actual sequences of decisions
can change between rules. Write $v_2(z)$ for the number of factors
of 2 in $|z|$.

For **any** distinct positive odd integers $A,B$, common odd factor
$m$, and positive exponent $t$, start at $mA^t$ and $mB^t$. The
exact number of shared initial decisions is

$$
D(t)=
\begin{cases}
v_2(A-B),& t\text{ odd},\\
v_2(A^2-B^2)+v_2(t)-1,&t\text{ even}.
\end{cases}
$$

**Proof.** As long as parities match, the difference is multiplied
by either $1/2$ or $a/2$. It loses exactly one factor of two. When
the difference becomes odd the decisions differ. Initially the
valuation is $v_2(A^t-B^t)$. An odd exponent contributes an odd
geometric sum after factoring out $A-B$. The first squaring also
contributes $v_2(A+B)$. At each subsequent squaring the two odd
squares are both 1 modulo 8, so their sum contributes exactly one.
This proves the formula.

Taking $A=p^2,B=P(p)$ connects two representatives of the same
prime-index weight. Taking $A=p,B=1$ instead compares a prime
power with 1. The calculation itself uses only oddness. The
special feature of the prime index is that the two representatives
can be exchanged without changing the carried product. The prime
2 is handled separately by stripping powers of two at the start.
In the pair $4^t,3^t$ the first parities already differ.

**Size of an exponent versus its binary form.** Replacing 1 pair
or 1,001 pairs gives the same agreement length. Replacing 1,024
pairs or 3,072 pairs gives the same longer length. Once $t$ is even,
doubling $t$ adds exactly one shared decision. The first doubling
can add several, for example $31^2$ versus $127$ jumps from 1 to 7.

### Many powers at once

Let $A=\prod p_i^{2a_i}$ and $B=\prod P(p_i)^{a_i}$ for distinct
odd primes and positive exponents. The largest $P(p_i)$ exceeds
every original $p_i$, so $A\ne B$. The same formula applies with
these two products. Overlaps between adjacent pairs cause no problem.

More generally let $D_i$ be the individual agreement lengths for
any pairs of odd inputs $(X_i,Y_i)$. Put $d=\min_i D_i$.
The products agree for at least $d$ decisions, and **exactly** $d$
if and only if the number attaining the minimum is odd. Expand the
difference of products by changing one factor at a time. Divide by
$2^d$. Every term from a minimum is odd and every other term is even.
When the minima cancel, the product formula finds the actual depth.

## 2. A whole binary tree inside a single carried product

Choose $N$ pairs and form
$x_j=m A^{N-j}B^j$ for $0\le j\le N$. With $A=p^2$ and $B=P(p)$
these are all ways to perform $j$ copies of that carry. Write
$d=v_2(A^2-B^2)$. For distinct $i,j$,

$$
v_2(x_{2i}-x_{2j})=d+v_2(i-j).
$$

Factor out their common odd factors and apply §1. This means
the lowest differing bit of the carry counter $i$ predicts
**exactly which orbit decision will differ**.

Take $0\le i<2^h$ and $N\ge2(2^h-1)$. These starts have identical
first $d$ decisions, followed by **every one of the $2^h$ possible
strings of length $h$, once each**. Indeed any two split before
$d+h$ decisions, so counting suffices. The same proof gives all
binary input suffixes consistent with the shared $d$ bits. The
parity strings are generally a permutation of these suffixes.
One can choose a desired path one bit at a time, by trying the two
options for the next bit of $i$.

For $13\to41$, $N=8$ and $i=0,1,2,3$, the inputs are
$13^{16},13^{12}41^2,13^8 41^4,13^4 41^6$. They share 8 decisions
and realize all four possible next pairs. Using a larger $N$ and
a common factor $m$ makes every prime exponent as large as desired.

The result also holds if we require the total number of prime
factors, counted with multiplicity, to be constant. Take
$A=q^3,B=p^2r$ with $q=P(p),r=P(q)$. Both blocks contain three
primes with multiplicity. Both reduce by a single pair replacement
to $qr$. Apply the same proof.

### Keeping a finite past

If $a$ is an odd prime and $AB$ is coprime to $a$, choose
$L=(a-1)a^{r-1}$ for $r\ge1$. Restrict the carry number to $Li$.
The inputs now agree modulo $a^r$, since $A^L\equiv B^L\equiv1$
there. An incoming list of $r$ exact halving counts $f_1,\ldots,f_r$,
newest first, can be reconstructed successively by

$$
x_{-j}=(2^{f_j}x_{-j+1}-b)/a.
$$

If it works for one input, it works for the others as soon as they
are large enough for positivity. At each step the difference remains
divisible by the required remaining power of $a$, and the quotient
is odd. To prescribe any particular list, the integrality conditions
give one unit class for $x_0$ modulo $a^r$ by successive substitution.
Choose the common odd factor $m$ in that class after cancelling $A^N$.
It may be taken arbitrarily large.

The initial shared length is now $D(L)$, and
$v_2(x_{Li}-x_{Lj})=D(L)+v_2(i-j)$. Take $N\ge L(2^h-1)$.
All $h$-bit continuations still occur. This is about a common
sequence of past **operations**. The numerical predecessors differ.
When $a=3$, any depth costs no additional common bits beyond $D(2)$.

## 3. When can *all* low bits vary?

For a segment of an arbitrary odd prime-index chain
$p_0,p_1,\ldots,p_s$ use exponents $u_j\ge0$ and the weight
$W=\sum 2^j u_j$. Let $\Omega=\sum u_j$. For each fixed precision
$k\ge3$ ask if there exists a single choice of invariants among
whose representatives all odd residues modulo $2^k$ occur.

| Invariants fixed | Necessary and sufficient condition on the tail $p_1,\ldots,p_s$ modulo 8 |
|---|---|
| $W$ | It contains at least two distinct members of $\{3,5,7\}$ |
| $W$ and $\Omega$ | It contains at least three distinct residues |

**Proof.** The ratios preserving $W$ are generated by
$p_{j+1}/p_j^2$. Cancel the highest differing exponent first
and proceed downwards. With $\Omega$ also fixed, use instead
$p_{j-1}^2p_{j+1}/p_j^3$ for $1\le j<s$. After cancelling down
to two coordinates the two linear constraints force equality.
These ratios reduce modulo 8 to $p_{j+1}$ and $p_{j+1}/p_j$
respectively. Every unit modulo 8 is its own inverse. In the
first case two different nonidentity elements are required. In
the second the generated subgroup consists of products of pairwise
ratios of tail values, so it is the whole group exactly when there
are three or more values.

Full coverage modulo 8 suffices at every higher precision.
A product congruent to 5 modulo 8 has order $2^{k-2}$ modulo $2^k$
by successive squaring, and thus supplies all units congruent to 1
modulo 4. A product congruent to 3 or 7 supplies the other coset.
Choose one signed exponent vector per residue. Multiplying every
product by a common baseline with sufficiently large prime powers
makes all final exponents positive and permutes the residues.
This proves existence. Arbitrarily small prescribed weights need
not suffice.

**Size can also be fixed to any relative precision.** When the
condition holds, two independent generators $R,S$ are available.
Their logarithms have irrational ratio by uniqueness of prime
factorization and independence of the exponent vectors. For
$M=2^{k-1}$, shifting either generator exponent by a multiple of $M$
preserves the residue. The shifts $M(i\log R+j\log S)$ are dense
in the real line. Indeed pigeonholing fractional multiples of the
irrational ratio gives nonzero shifts as small as desired, whose
integer multiples approximate any real number. Use these shifts
to put each of the finitely many log sizes in $(0,\log(1+\epsilon))$
before applying the common baseline. All final numbers are in one
interval $[X,(1+\epsilon)X]$ with identical invariants, identical
prime support and arbitrarily large exponents. The baseline can
depend on the precision and window.

## 4. A guaranteed descent for high powers

For $3x+1$ let $U$ take an odd state to the next odd state. If
$x>1$ is odd, the exact length of the initial run of steps using
two halvings each is

$$
\left\lfloor\frac{v_2(x-1)-1}{2}\right\rfloor .
$$

Indeed two halvings occur exactly at $x\equiv1\pmod 8$.
Such a step sends $x-1$ to $3(x-1)/4$ after subtracting 1
from the new state. Each step strictly decreases the state.
For $x=u^{2^h}$, $u>1$ odd and $h\ge1$, §1 gives
$v_2(x-1)=v_2(u^2-1)+h-1\ge h+2$.
Thus **at least $\lfloor(h+1)/2\rfloor$ consecutive descents**
are forced whenever every prime exponent is divisible by $2^h$.
This applies to any number of prime factors. Many large odd
exponents by themselves give no such guarantee.

## 5. A test on the minimum of a hypothetical cycle

Take any positive odd $n$ and any $h\ge1$. Reduce every prime
exponent modulo $2^h$, giving
$A_h=\prod_p p^{v_p(n)\bmod 2^h}$. Then $n=A_h z^{2^h}$
and $n\equiv A_h\pmod{2^{h+2}}$. Thus the first $h+2$ shortened
decisions depend only on the lowest $h$ bits of **each prime
exponent**, regardless of the number or size of the primes.

For $3x+1$, suppose $A_h<n$ and $T^j(A_h)\le A_h$ for some
$1\le j\le h+2$. On that common word $T^j$ has positive additive
term and slope $3^s/2^j$, where $s$ counts the odd inputs. The
slope is therefore less than one. Consequently

$$
T^j(n)-n=T^j(A_h)-A_h+(3^s/2^j-1)(n-A_h)<0.
$$

A cycle minimum greater than one, or a least positive counterexample,
must pass all of these tests simultaneously. For example, taking
$A_h=1$ recovers an immediate obstruction for perfect squares.
The tests all come from the same initial binary word, so one cannot
treat them as independent restrictions.

The [companion note](Binary-prime-balance.md) goes from a single
starting factorization to a restriction throughout a possible
cycle. These finite constructions do not give one integer with
all desired infinite behavior, or settle convergence.
