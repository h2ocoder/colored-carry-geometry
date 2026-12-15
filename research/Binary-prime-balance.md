# A prime-exponent constraint on every hypothetical cycle

[Exact checker](../experiments/binary_prime_balance.py) · [Output](../experiments/binary_prime_balance_results.json) · [Transfers from high powers](Pure-power-transfers.md)

Use odd $3x+1$ steps $2^{e_i}x_{i+1}=3x_i+1$. For a cycle let
$s$ be its number of odd states, $N=\sum e_i$ and $H$ the number
of its states congruent to **17 or 23 modulo 24**. Then

$$
\boxed{N+2H\ge2s.}
$$

In particular, **over one fifth** of the slots of a nontrivial
positive integer cycle must be in these two classes. At every
such slot an odd number of prime factors, counted with multiplicity,
belong to

$$
\mathcal P=\{q\text{ prime}:q\bmod24\in\{13,17,19,23\}\}.
$$

This is a constraint on all primes. A fixed high prime power
cannot account for all these slots. We quantify this in §3.

## 1. The two neighboring operations reveal prime-exponent parity

Every odd state with a predecessor is coprime to 6. For an odd
unit $x$ put $\chi(x)=+1$ for $x\equiv1,7\pmod8$ and $-1$ for
$x\equiv3,5\pmod8$. Both $\chi$ and the sign $x\bmod3\in\{1,-1\}$
are multiplicative. Their product is negative precisely on the
four residue classes defining $\mathcal P$. Thus

$$
(-1)^{\sum_{q\in\mathcal P} v_q(x_i)}
=(-1)^{e_{i-1}}\chi(x_i).
$$

In particular when all these special prime exponents are even,
the last three bits of $x_i$ give the parity of the preceding
halving count. The chain $5,11,31,127$ satisfies this condition
on all its products. The next member 709 flips the rule whenever
it has odd exponent. For instance $3\cdot15125+1=2^6\cdot709$
with $15125=5^3\cdot11^2$.

For a marked slot, the two signs have the particular values
$-1,+1$. The first requires an odd previous digit. The second
requires $e_i=2$ (input 1 modulo 8) or $e_i=e_{i+1}=1$ (input
7 modulo 8). This proves the local indicator formula

$$
D(p,e,f)=[p\text{ odd}]\,[e=2\text{ or } e=f=1],
\qquad(p,e,f)=(e_{i-1},e_i,e_{i+1}).
$$

## 2. An elementary telescoping inequality

Set $h(p,e)=2$ when $p$ is even. For odd $p$ set $h(p,e)=[e=1]$.
Then

$$
c_i=e-2+2D(p,e,f)+h(p,e)-h(e,f)\ge0.
$$

For $e=1$ the four cases by parity of $p$ and whether $f=1$
give either 0 or 1. For $e=2$ we have $h(e,f)=2$ and the
preceding two terms $2D+h(p,e)$ sum to 2. For $e=3$ the
subtracted potential is at most 1. For $e\ge4$ it is at most 2.
Summing around the cycle proves the inequality. The periodic
symbolic word $1,1,2$ attains equality. That fact alone does
not give a positive integer cycle.

For a nontrivial integer cycle the minimum is at least 33. The
checker follows each odd start from 3 through 31 to a smaller
value. Multiply the step ratios around the cycle to obtain

$$
2^{N/s}\le 3+1/33<2^{8/5}.
$$

Hence $H/s>1/5$. For an infinite nonrepeating path, summing over
a prefix costs only a bounded endpoint term. The states tend to
infinity since each bounded set is finite. From
$N\log2=\sum\log(3+1/x_i)+\log(x_0/x_s)$, the upper limit of
$N/s$ is at most $\log_2 3$. Therefore the lower limiting fraction
of marked states is at least $1-\tfrac12\log_2 3$.

## 3. How many marks can a single prime power cover?

Fix a divisor $m>1$ odd. Write $J$ for the number of marked slots
divisible by $m$ and $U=H-J$. The following are simultaneous
bounds, **one fixed divisor at a time**.

| Fixed divisor $m$ | Lower bound on $U/s$ in a nontrivial cycle |
|---|---:|
| $q^2$ for any $q\in\mathcal P$ | $>1/20$ |
| $q^3$ for any $q\in\mathcal P$, or $q^4$ for any odd prime | $>1/10$ |
| $q^5$ for any $q\in\mathcal P$, or $q^6$ for any odd prime | $>1/8$ |
| 709 itself | $>1/8$ |

**Proof.** For $\lambda=2,3,4$ give a step the nonnegative
integer cost $e_i-1+\lambda c_i$. For a subpath beginning and
ending at multiples of $m$ the affine constant $C$ must be
divisible by $m$. Update it from $C=E=0$ by
$(C,E)\gets(3C+2^E,E+e_i)$ at each step.

Enumerate all nonempty paths beginning at a marked state and
costing strictly less than $2\lambda$. The checker imposes no
end restriction. It computes all distinct constants and factors
them by trial division.

| $\lambda$ | Constants | Largest constant | Largest prime exponent | Largest exponent for $q\in\mathcal P$ |
|---:|---:|---:|---:|---:|
| 2 | 23 | 41,093 | 3 | 1 |
| 3 | 126 | 35,064,509 | 3 | 2 |
| 4 | 700 | 26,869,601,333 | 5 | 4 |

None is divisible by 709. To see that the enumeration is complete,
the preceding digit at the beginning only matters by parity and
must be odd. The first digit is 1 or 2. Any included digit
$e\ge5$ has $c_i\ge2$ and is too costly. The digit just beyond
the end matters only by whether it equals 1. Every included
digit of at least 2 costs at least one. Among three consecutive
ones the middle digit also costs at least one. Thus the recursion
terminates and includes every cheap return.

For any divisor absent from those constants each of the $J$
successive return gaps around the cycle costs at least $2\lambda$.
The bound also holds for $J=0$. Therefore

$$
2\lambda J\le N-s+\lambda(N-2s+2H),\qquad
2\lambda U\ge(2\lambda+1)s-(\lambda+1)N.
$$

Substitution of $N/s<8/5$ gives the table. In particular, more
than one eighth of all slots require a prime from $\mathcal P$
other than 709. One cannot add the inequalities for different
divisors without accounting for overlap.

The same symbolic inequality for $3x-1$ marks residues 1 and 7
modulo 24 by negating the orbit. The stated prime-exponent
interpretation and the numerical bounds in the table are for
positive $3x+1$ cycles. They are necessary conditions and do not
contradict all possible cycles.
