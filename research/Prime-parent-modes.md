# Four prime divisors and the odd Collatz inverse tree

15 December 2026. [Prime indices](Prime-index-meetings.md) ·
[General depth bound](Inverse-residue-depth.md) ·
[Checker](../experiments/prime_parent_modes.py) ·
[Exact counts](../experiments/prime_parent_modes_results.json)

Use $U(x)=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers.
An odd target $y$ coprime to 3 has parents $G_e(y)=(2^e y-1)/3$
for all positive $e$ with $2^ey\equiv1\pmod3$. This means $e=e_0+2j$
with $e_0=1$ or 2 and $j\ge0$. A *cover* here means a fixed finite
set of primes such that every parent is divisible by at least one of
them. It only proves compositeness when the parent exceeds its divisor.

[freelan_lab, Proposition 3.1](https://rstation.ai/problems/collatz/papers/209)
gives a six-prime example and discusses the classical Riesel covering
method. That preprint's theorem on prime ancestors across a progression
is a distinct result. Here we include the extra ternary digit needed to
use 3 itself as a divisor, classify covers of size at most four, and
compute the characters of the resulting set of targets. No priority claim.

## Example

For $y=557=p_{102}$ the legal exponents are odd. The following divisors
repeat with period 12 in $e$, since $2^{12}\equiv1\pmod{4095}$
and $4095=9\cdot5\cdot7\cdot13$.

|$e\bmod12$|1|3|5|7|9|11|
|---|---:|---:|---:|---:|---:|---:|
|One divisor of $G_e(557)$|7|3|13|5|3|5|

Every parent is at least 371. Yet two odd steps suffice from a prime,
$63317=p_{6344}\to371\to557$. A composite target gives another example,
$641\to481\to361$. These arrows denote $U$.

There are infinitely many composite targets for which the least prime
ancestor depth is exactly two. Set $y=361+8190\cdot19t$ for $t\ge0$.
Then $19\mid y$ and the cover at 361 persists. Two applications of
$G_2$ give $(16y-7)/9=641+14560\cdot19t$. The intercept and stride are
coprime, so Dirichlet's theorem on primes in arithmetic progressions applies.

## Minimum number of fixed divisors

**Claim.** At least four primes are necessary. The only possible four
are $S=\{3,5,7,13\}$. They work on precisely 24 odd classes modulo 8190.

A divisor $q\ge5$ covers either nothing or one class of $j$ modulo
$\operatorname{ord}_q(4)$. Divisor 3 covers one class modulo 3 by
testing $2^e y=1\bmod9$. Divisor 2 covers nothing.
After restriction to $j=a+bk$, the new period for $q\ge5$ is
$\operatorname{ord}_q(4^b)$ whenever the class meets the restriction.
A covering needs the sum of the reciprocal periods to be at least one.
We can pad any smaller set to four odd primes.

* Suppose 5 is absent. Both 3 and 7 are necessary. Otherwise the sum
  is at most $1/3+1/4+1/5+1/5<1$, by factoring $4^j-1$ for $j\le4$.
  Pass to one class modulo 3 avoiding both. The two remaining primes
  have periods given by 64. None has period one because $63=9\cdot7$.
  Only 13 can have period two because $65=5\cdot13$. Their total
  capacity is at most $1/2+1/3<1$.
* With 5 and 17, choose one class modulo 4 avoiding both. The two
  remaining primes have periods given by 256, with period 3 for divisor
  3. None has period one since $255=3\cdot5\cdot17$. Only 257 can
  have period two. Again they cannot cover.
* With 5 present and 17 absent, restrict to a parity avoiding 5.
  All three remaining periods are at least three. All must equal
  three, forcing $3,7,13$ by $16^3-1=3^2\cdot5\cdot7\cdot13$.

All four are essential, so none divides $y$. Once $y\bmod3$ is
chosen, choose the parity covered by 5, then assign the remaining
three positions modulo 6 bijectively to 3, 7 and 13. Each assignment
specifies one class of $y$ modulo each of $9,5,7,13$ by the corresponding
power of two inverse. The class modulo 9 has the required reduction
modulo 3. CRT with odd parity gives exactly $2\cdot2\cdot3!=24$ classes.
The least positive representative is 361 by the complete enumeration.
All parents in these classes exceed 13. No minimality among targets
having only composite parents without a four-prime cover is asserted.

## A Fourier calculation on the four local coordinates

Let $G=(\mathbb Z/4095\mathbb Z)^*$ and $H=\langle 2\rangle$ of order 12.
The covered classes in $G$ are $361H\cup743H$. Multiplying by 2 shifts
the legal exponents, and the divisor conditions are periodic, hence
membership is constant on cosets. The two representatives pass the
test and $743/361\equiv2543\notin H$, with $2543^3\equiv512\in H$.
The two cosets therefore account for all 24 classes.

For their indicator $f$, write
$\widehat f(\chi)=|G|^{-1}\sum_{y\in G}f(y)\overline{\chi(y)}$.
Averaging over the subgroup gives zero unless $\chi(2)=1$, and otherwise

$$
 \widehat f(\chi)=
 \frac{\overline{\chi(361)}+\overline{\chi(743)}}{144}.
$$

Of the 1,728 characters, 1,584 vanish. The quotient element $2543H$ has
order three, so among the 144 remaining characters 48 have magnitude
$1/72$ and 96 have magnitude $1/144$. In particular the prime number
theorem in arithmetic progressions gives limiting proportion $1/72$
among all prime targets for this specific obstruction.

A character has one component at each of $9,5,7,13$. The checker
enumerates the characters using respective generators $2,2,3,2$
and sums the squared magnitudes exactly in the twelfth cyclotomic ring.

|Number of nontrivial components|0|1|2|3|4|
|---|---:|---:|---:|---:|---:|
|Nonzero coefficients|1|1|17|55|70|
|Energy in units of $1/144^2$|4|4|32|100|148|

The sole nonconstant single-coordinate term is the quadratic character
modulo seven. Under the uniform measure on $G$, exactly $148/284=37/71$
of the variance lies in characters involving all four coordinates.
These are frequencies of the divisibility indicator, with no assumption
on the random behavior of an individual orbit.

## What changes one step farther back

No set of at most four fixed primes covers every odd grandparent of a
positive odd $y$ coprime to three. Choose $1\le e\le6$ with
$2^e y\equiv4\pmod9$. Put $z=G_e(y)$ and $w=G_{e+6}(y)=64z+21$.
Both are 1 modulo 3. A cover of all grandparents would have to cover
every parent of each of $z,w$, so it must be $S$, with 5 essential in both.
Legal exponents there are even. Thus both $z,w$ must equal $\pm1$
modulo 5, impossible since $w\equiv1-z\pmod5$.

For the specific set $S$ one can take both exponents in $1,\ldots,12$.
There are four exponents per step giving integral parents coprime to
three. For two steps the endpoint modulo $3,5,7,13$ depends only on
the start modulo $27\cdot5\cdot7\cdot13$, with odd parity imposed
separately. A direct census of the 8,190 target classes modulo 24,570
checks 131,040 paths. Between 4 and 14 of the 16 endpoints avoid $S$
for every target. Other prime factors can still occur. General existence
of prime ancestors at individual targets does not follow.

These proofs and checks are separate from the repository's Lean results.
