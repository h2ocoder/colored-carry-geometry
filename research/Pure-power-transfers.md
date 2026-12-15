# Prime-index transfers from a single high power

[Integer certificates](../experiments/pure_power_transfers.py) · [Computed witnesses](../experiments/pure_power_transfers_results.json) · [Binary agreement](Prime-power-bits.md) · [Frequencies and descent](Power-orbit-frequencies.md) · [Cycle constraint](Binary-prime-balance.md)

Write $P(j)$ for the $j$th prime and $U(x)=(ax+b)/2^{v_2(ax+b)}$
for the next odd state, with $a\ge3$ odd and $b=\pm1$. A transfer
means divisibility of the next state. Additional factors are allowed.
The notation $q^k\parallel x$ means $v_q(x)=k$.

There are three separate results.

1. For every odd base prime $p$, a single exponent in $p^m$ can
   produce any finite ordered list of distinct target primes
   coprime to $2a$, with independently prescribed exact powers in
   consecutive odd states, after some initial steps.
2. For $3x+1$, when $p\equiv3\pmod4$, we can require the entire
   finite trajectory after its start to stay strictly above $p^m$.
3. We give certificates for **immediate** transfers, without the
   preliminary steps. In particular, $11^m$ can send arbitrary
   prescribed powers of the next nine members of its prime-index
   chain into the first nine consecutive odd states.

The first result includes chains beginning at any odd prime $p$ under
$3x+1$, because $P(p)>3$. For all multipliers, any prime
dividing $a$ is forbidden after the first step. The proofs also
explain which statements hold for general target primes.

## 1. How far can an immediate transfer go?

Start with $3x+1$. If $q$ is an odd prime not dividing $3p$,
the condition for $q\mid U(p^m)$ is

$$
p^m\equiv-3^{-1}\pmod q.
$$

In general the right side is $-b/a$. If $d$ is the order of $p$
modulo $q$, the target must be in the subgroup of powers of $p$.
Equivalently its $d$th power must be 1, since a degree-$d$ polynomial
over a field has at most $d$ roots and all $d$ powers work. When
solvable, exactly one exponent class modulo $d$ works.
The first transfer is impossible from $5^m$ to 11 under $3x+1$
since the residue 7 is absent from $1,5,3,4,9$ modulo 11.

### The smallest two-link example from 11

The order of 11 modulo 31 is 30 and $11^{28}\equiv10\pmod{31}$.
Hence the exponent must be $28\bmod30$. In particular $m$ is even,
so $11^m\equiv1\pmod 8$ and the first step uses exactly two halvings.
The second numerator is $(9\cdot11^m+7)/4$. Divisibility by 127
requires $11^m\equiv98\pmod{127}$, which is $m\equiv10\pmod{63}$.
Combining the two gives exactly

$$
\boxed{31\mid U(11^m),\quad127\mid U^2(11^m)
\quad\Longleftrightarrow\quad m\equiv388\pmod{630}.}
$$

For $m=388$ the first two halving counts are 2 and 4, and both
designated primes occur to the first power.

### A finite certificate giving infinitely many transfers

Fix $s$ distinct odd primes $q_i$ coprime to $ap$, and positive
halving counts $e_0,\ldots,e_{s-2}$ for the first $s-1$ steps.
Let $E_i=\sum_{j<i}e_j$, $E=E_{s-1}$ and $C_0=0$,
$C_{i+1}=a C_i+2^{E_i}$. Thus

$$
2^{E_i}x_i=a^i p^m+b C_i.
$$

For the last step use the numerator $a x_{s-1}+b$ before halving.
Its odd prime valuations are unchanged by dividing by two.

Suppose positive integers $m_0,L$ satisfy the following tests.

* The first $s-1$ halving counts at $p^{m_0}$ are as specified,
  and $q_i$ divides the state in slot $i$ for each $1\le i\le s$.
* $v_{q_i}(p^L-1)=1$ for each $i$.
* $v_2(p^L-1)=E+1\ge 2$.

Then **for any positive integers $k_1,\ldots,k_s$** there is an
infinite arithmetic progression of $m=m_0+Lt$ with
$q_i^{k_i}\parallel x_i$ in every slot. The exact halving counts
from slot $s-1$ onward may be prescribed for any finite number of
additional steps, independently of the $k_i$.

**Proof.** The binary test keeps the first $s-1$ steps fixed.
For each odd $q=q_i$, write $p^L=1+q u$ with $q\nmid u$.
The binomial theorem gives

$$
v_q((p^L)^{q^j}-1)=j+1.
$$

Indeed raising $1+q^r v$ to $q$ increases the depth by exactly one
when $r\ge1$, $q$ is odd and $q\nmid v$. Thus as $t$ runs modulo
$q^k$, $(p^L)^t$ runs through every unit congruent to 1 modulo $q$
exactly once modulo $q^{k+1}$. The numerator in slot $i$ is
an affine function of this unit, with invertible leading coefficient.
It therefore runs through all multiples of $q$ modulo $q^{k+1}$.
Choose a class of $t$ giving valuation exactly $k$. Constraints
at distinct primes combine by the Chinese remainder theorem.

At 2, successive squaring similarly increases the depth by one
since the starting depth is at least 2. Consequently $p^{m_0+Lt}$
fills every extension of its first $E+1$ low bits as $t$ runs
modulo powers of two. These bits encode the first $s-1$ steps
and the odd input in slot $s-1$. Any further finite list of
positive halving counts is a binary extension, by the parity
correspondence below. Its condition on $t$ combines independently
with the odd conditions. This proves the assertion.

### The nine-link certificate

Take $p=11$, $a=3$, $b=1$, and
$(e_0,\ldots,e_7)=(2,14,17,6,59,35,20,3)$, so $E=156$.

```text
m0 = 23258719757273216790227908985719042329707956292901611778247428131861821242797428
L  = 89065540513603019341416223367329540479309282052078779346960872156812356563763200
```

| Slot | $q_i=P^i(11)$ | $(11^L-1)/q_i\bmod q_i$ |
|---:|---:|---:|
| 1 | 31 | 24 |
| 2 | 127 | 97 |
| 3 | 709 | 382 |
| 4 | 5,381 | 4,968 |
| 5 | 52,711 | 6,540 |
| 6 | 648,391 | 559,233 |
| 7 | 9,737,333 | 6,092,365 |
| 8 | 174,440,041 | 104,447,318 |
| 9 | 3,657,500,101 | 352,872,849 |

The checker verifies $11^L\equiv1+2^{157}\pmod{2^{158}}$.
It checks the halving word modulo $2^{157}$ and all nine slots
modulo each $q_i^2$. At $m_0$ each designated prime occurs exactly
once in its slot and is absent from the other eight. These
absences persist for the entire family because only residues
modulo $q_i$ matter. The checker constructs a specific exponent
for the powers $2,3,\ldots,10$, with six additional halving counts,
and verifies the resulting congruences independently.

Primality is checked by trial division. To verify the prime indices,
the checker counts primes up to $n$ on the distinct floor quotients
of $n$. Start each count at $v-1$ for integers from 2 through $v$.
For each surviving prime $r\le\sqrt n$, subtract the count through
$\lfloor v/r\rfloor$ minus the count through $r-1$ for $v\ge r^2$,
in descending order of $v$. These are precisely the composites
with least prime factor $r$. Floor division preserves the quotient
set. No numerical approximation or large orbit expansion is used.

An independent certificate starts at $631^m$. The next three
prime-index members are $4663,44879,543967$. Use $m_0=145639946189984$,
$L=18968206476996$ and the first two halving counts $(2,2)$.
The same proof applies. Individual immediate examples alone do not
give arbitrary-length immediate transfer for a fixed base.

## 2. Any finite chain from any odd prime power, after a prefix

**Theorem.** Fix any odd prime $p$, odd $a\ge3$, $b=\pm1$, and
odd modulus $M$ coprime to $a$. Choose any residue $r\bmod M$
and any finite list of positive halving counts. For an infinite
arithmetic progression of exponents $m$, the orbit from $p^m$
reaches an odd state $r\bmod M$ and then executes precisely that
list. The arrival time may be chosen the same throughout the
progression. The base $p$ may even divide $M$.

**Binary correspondence.** Write $T$ for the one-division map,
$T(x)=x/2$ at even inputs and $(ax+b)/2$ at odd inputs. Two starts
make the same first $K$ parity decisions exactly when congruent
modulo $2^K$. Until decisions differ their difference loses one
factor of two per step. Counting the $2^K$ classes shows that every
binary word occurs. One odd step with $e$ halvings is encoded by
a 1 followed by $e-1$ zeros, with the next input odd.

**Fix the odd information first.** Choose $L$ to be an even multiple
of the order of $p$ modulo the part of $M$ coprime to $p$ (use 1
for the trivial modulus). Choose $m_0\ge\max(1,v_p(M))$.
All $p^{m_0+Lt}$ agree modulo $M$ for $t\ge0$.
Put $D=v_2(p^L-1)\ge3$. As in §1, every binary continuation after
the first $D$ decisions is possible, by a choice of $t$ modulo
a power of two. The residue of $T^D(p^{m_0+Lt})$ modulo $M$ is
already determined since division by two is invertible there.
Choose that state odd using the next free bit.

**Move to the target.** On residues modulo $M$ the maps
$f(x)=(ax+b)/2$ and $g(x)=(ax+b)/4$ are permutations. The group
they generate contains doubling $d=f\circ g^{-1}$. The two maps
$d\circ f$ and $f\circ d$ have the same slope and differ by
$b/2$. Composing one with the inverse of the other therefore gives
a translation generating all residues. Since the permutations act
on a finite set, their inverses are positive powers. We can get
from any residue to any other using only forward steps with one
or two halvings. A shortest route takes at most $M-1$ odd steps.
Append the prescribed halving counts and the final odd bit, then
choose the exponent as above. This constructs actual positive
integer paths.

**Consecutive prime powers.** Choose any distinct odd primes
$q_1,\ldots,q_s$ coprime to $a$, positive powers $k_i$ and a list
of $s$ halving counts. Use $M=\prod q_i^{k_i+1}$. For each $i$ the
residue in slot $i$ is an invertible affine function of the arrival
residue modulo $q_i^{k_i+1}$. Set it to $q_i^{k_i}$ modulo that
modulus. The Chinese remainder theorem gives the required arrival
residue $r$. This proves the stated result for arbitrary finite
segments of a prime-index chain, and equally for unrelated primes.
Other visits outside the specified slots are allowed.

## 3. A version staying above the starting point

For $3x+1$ this strengthening works exactly for odd prime bases
$p\equiv3\pmod4$. For $p\equiv1\pmod4$, every $p^m$ uses at least
two halvings on its first odd step and drops immediately.

Suppose $p\equiv3\pmod4$ and put $d=v_2(p+1)\ge2$.
All odd exponents agree on the lowest $d+1$ bits of $p^m$.
Those bits force the shortened word of $d$ ones followed by a zero.
Indeed $T^j(x)+1=(3/2)^j(x+1)$ through the consecutive odd inputs.
At time $d$ the output is even. At time $d+1$ it remains above the
start since $(3/2)^d/2\ge9/8$ and the additive terms are positive.

Here $D=d+v_2(L)\ge d+1$. Since $v_2(p^2-1)=d+1$, varying the
odd starting exponent lets us extend this word with ones to length
$D$. Fix one such exponent $m_0$ large enough for the odd-modulus
condition. Now vary it by $Lt$ as in §2. We can append as many
consecutive one-halving steps as desired. They multiply the value
by more than $3/2$ each. In the modular steering argument replace
the available blocks by $(1)$ and $(1,2)$. They generate the same
permutation group because $g=(g\circ f)\circ f^{-1}$. Both blocks
increase the current value, with slope $3/2$ or $9/8$, and their
intermediate values exceed the value at the beginning of the block.
Choose the initial growth long enough to offset the smallest prefix
multiplier in the requested finite tail. The whole path then stays
strictly above the start at positive times through the tail.

These conclusions hold even with arbitrarily large exponents.
The exponent progression depends on the request. They imply
neither a single escaping orbit nor a nontrivial cycle.
