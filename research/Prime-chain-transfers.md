# Prime-index chains under odd affine maps

[Previous carry rule](Prime-index-carries.md) · [Checker](../experiments/prime_chain_transfer.py) · [Results](../experiments/prime_chain_transfer_results.json)

For odd $a\ge3$ and $b=\pm1$, write

$$
U(n)=(an+b)/2^e,\qquad e=v_2(an+b)
$$

on positive odd integers. A step always goes to the next odd integer
on the orbit. Take $P(i)$ to be the $i$th prime. Split the primes into
chains by iterating $P$ from primes with nonprime index, including index
one. In each chain $C=(p_0,p_1,\ldots)$ set
$V_C(n)=\sum_j 2^j v_{p_j}(n)$. The tuple $V$ records the squarefree
result of carrying pairs $p^2\mapsto P(p)$.

Multiplication adds $V(a)$ to $V(n)$. Removing $2^e$ subtracts $e$
from the coordinate rooted at 2. For odd outputs that coordinate
must be even. The intervening addition of $b$ is the hard part.
There are exact restrictions on it, although $V(n)$ alone cannot
predict the result.

## 1. When a factor returns after two odd steps

For any odd $m>1$ dividing $n$ there is an equivalence

$$
\boxed{m\mid U^2(n)\quad\Longleftrightarrow\quad 2^e\equiv-a\pmod m.}
$$

Indeed with $f=v_2(aU(n)+b)$ one has
$2^{e+f}U^2(n)=a^2 n+b(a+2^e)$. This even gives
$\gcd(n,U^2(n))=\gcd(n,a+2^e)$. If $m$ shares a prime with $a$
the return is impossible. Otherwise the solutions are empty or a
single class modulo the multiplicative order of 2 modulo $m$.
Every allowed positive $e$ occurs for infinitely many odd multiples
of $m$. Choose $n=mt$ and solve $amt+b\equiv2^e\pmod{2^{e+1}}$.

The table gives the required first exponent. A dash means impossible.
The checker computes the entire period in each case.

|Factor $m$ in the input|$3x+1$ or $3x-1$|$5x+1$|$7x+1$|
|---|---|---|---|
|3|—|even|odd|
|5|1 mod 4|—|3 mod 4|
|7|2 mod 3|1 mod 3|—|
|9|—|2 mod 6|1 mod 6|
|11|3 mod 10|9 mod 10|2 mod 10|
|17|—|—|—|
|25|17 mod 20|—|15 mod 20|
|31|—|—|—|
|45|—|—|7 mod 12|
|55|13 mod 20|—|—|
|275|—|—|—|

For $3x\pm1$, both 5 and its next chain member 11 can return
together. The first clock $e=13$ gives the odd paths
$800085\to293\to55$ and $101035\to37\to55$, respectively.
Increasing the power of 5 to two makes this impossible.
Returning 25 needs $e\equiv17\pmod{20}$, incompatible with
$e\equiv3\pmod{10}$ for 11. For $7x+1$ the two primes 5 and 11
already demand opposite parities. In contrast the original pattern
$45=3^2\cdot5$ can return under $7x+1$ via
$6345\to347\to1215$. These examples are divisibility returns,
not cycles.

For a general lag $k$, set $E_i=e_0+\cdots+e_{i-1}$, $E_0=0$.
The same induction gives

$$
\gcd(n,U^k(n))=\gcd\left(n,\sum_{i=0}^{k-1}a^{k-1-i}2^{E_i}\right).
$$

The sign disappears for fixed exponents. The exponents themselves
can change with the sign. For example $45\to17\to13$ under $3x+1$
and $45\to67\to25$ under $3x-1$.

## 2. The two parts of a carry difference

Compare $x=p^2t$ and $y=qt$ for odd prime $p$, $q=P(p)$,
and odd positive $t$. They have equal $V$. Write
$|p^2-q|=2^d h$ with $h$ odd. Let $H$ be the part of $h$ coprime
to $a$, removing every power of each prime dividing $a$.

**Binary part.** The shortened maps (one halving per step) have
identical input parities for exactly $d$ steps, then different ones.
Their difference starts at valuation $d$. Each shared parity applies
the same affine map, dividing the difference by 2 and multiplying by
an odd unit. In particular the two first division counts either
agree below $d$, or differ with minimum $d$. The latter event
has frequency $2^{1-d}$ among odd $t$, because it requires one
odd class modulo $2^d$. Here $v_2(0)$ is never needed.

**Odd part.** There is an exact formula

$$
\gcd(U(x),U(y))=\gcd(ap^2t+b,H).
$$

Any common odd divisor divides $a(p^2-q)t$ and is coprime to $at$.
Conversely a divisor of $H$ dividing the first numerator divides
the second. For each $r\mid H$, the frequency of $r$ dividing both
outputs is $1/r$ by a single linear congruence. This condition and
the binary split event are independent over odd cofactors by CRT.

|Carry|Difference|First counts differ|$H$ for $3x\pm1$|$H$ for $5x+1$|$H$ for $7x+1$|
|---|---:|---:|---:|---:|---:|
|$3^2\to5$|4|1/2|1|1|1|
|$5^2\to11$|14|1|7|7|1|
|$7^2\to17$|32|1/16|1|1|1|
|$11^2\to31$|90|1|5|9|45|

For example 45 and 25 have coprime odd successors in all four
maps. So do $49t$ and $17t$ even though they share five initial
parity decisions. The formula actually works for any distinct odd
coefficients replacing $p^2,q$. The prime-index rule is what makes
the two starting carry tuples coincide.

## 3. Does a factor move to the next index?

For an odd prime $p$ let $q=P(p)$. Condition on $p^r\mid n$ and
on any first division count $e\ge1$. If $q\nmid a$, then

$$
\Pr\big(v_q(U(n))\ge j\ \big|\ v_p(n)\ge r,\ v_2(an+b)=e\big)=q^{-j}
$$

in natural density over odd inputs. Indeed $n$ must occupy one
class modulo $q^j$ independent of the other two by CRT. If $q\mid a$
the probability is zero. Thus the designated next prime has exactly
the baseline rate. In contrast the original prime cannot persist
because $\gcd(n,U(n))=1$. This describes sampling starts, without
assuming any orbit is random.

For a finite segment $S$ of odd primes on one chain consider the
event that some member divides the input and some member divides
the output. Its exact frequency is

$$
1-\prod_{p\in S}(1-1/p)-\prod_{p\in S,\ p\nmid a}(1-1/p)
+\prod_{p\in S}\left(1-\frac{1+\mathbf1_{p\nmid a}}p\right).
$$

For each prime the forbidden input and output classes are disjoint.
Apply inclusion-exclusion and CRT, even conditional on a fixed $e$.
For $S=(3,5,11,31,127,709,5381)$ the predicted frequencies are
13.845%, 13.845%, 15.452% and 22.065% in the four maps in order.
The first 200,000 odd inputs give 27,683, 27,690, 30,906 and 44,126
overlaps. The differences between multipliers here come from which
member is forbidden at the output.

**Sign symmetry.** Any fixed finite odd-step clock and finite list
of prime divisibility observations along it have identical densities
for the two signs. Negation exchanges the maps on signed odd integers
and preserves valuations. To transfer to positive integers observe
that the tests for a fixed clock are periodic, using modulus
$2^{E_k+1}$ times the product of the tested odd prime powers.
Negation permutes those residue classes. Thus a sign distinction
requires more than these local frequencies, for instance retaining
the same starting value or a positive size constraint.

## 4. Why identical carry tuples typically separate

For every fixed pair $p^2,q$ in §2 the proportion of odd $t\le X$
with $V(U(p^2t))=V(U(qt))$ tends to zero. The proof even works for
any two distinct fixed positive odd coefficients.

Call primes other than the first member of their chain nonroots.
These are $P(p)$ for prime $p$. Their reciprocal sum converges,
since the classical prime estimates $p_j\asymp j\log j$ imply
$P(p_j)\gg j(\log j)^2$. For either output the expected number
of distinct nonroot prime divisors is bounded uniformly in $X$.
Indeed a prime $r$ dividing the affine coefficient cannot divide
the numerator, and otherwise hits at most one class of $t$ modulo
$r$. Summing $O(1/r+1/X)$ over nonroots up to a fixed multiple
of $X$ gives the bound. Thus the number across both outputs exceeds
$K$ with probability $O(1/K)$.

By contrast the number of distinct root primes of the first output
outside the primes dividing $2apqH$ tends to infinity in probability.
For any finite
set of the remaining roots the divisibility indicators converge to
independent Bernoulli variables of means $1/r$ by CRT. Their mean
sum can be made arbitrarily large by divergence of the reciprocal
sum over all primes and convergence over nonroots. Variance is at
most the mean, so Chebyshev's inequality gives the assertion for
each fixed threshold.

None of those root primes can occur in the second output by §2.
If the tuples were equal, each such root would therefore require
a distinct nonroot divisor of the second output on its chain.
First let $X$ grow, then let $K$ grow to obtain density zero.
For arbitrary coefficients $u,v$ replace the excluded primes by
those dividing $2auv(u-v)$.

## Checks and scope

Run `python3 experiments/prime_chain_transfer.py`. It checks
65,536 carry comparisons (4,096 odd cofactors for each of four
carries on each map). None retained equal output tuples. It also
checks 156,928 residue cases at fixed exponents, the return table,
and the finite chain frequencies. The density argument does not
assert that equality is impossible at every start. These results
give necessary restrictions and frequency laws, without an exclusion
of all nontrivial cycles or a convergence proof.
