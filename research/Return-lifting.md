# What prime powers can force before the first drop

[Prime chains](Prime-chain-transfers.md) · [Exact checker](../experiments/return_lifting.py) · [Certificates](../experiments/return_lifting_results.json)

Use $2^{e_i}x_{i+1}=a x_i+b$ on positive odd integers with $a\ge3$
odd, $b=\pm1$ and $e_i\ge1$. A return to $m$ means two states
divisible by the same odd $m>1$. They need not be equal.

**Result.** For every $r\ge1$, the shortest return to $341^r$
takes exactly four odd steps for all four maps below. Here
$341=11\cdot31$ joins two successive primes in the index chain
$2,3,5,11,31,\ldots$. For $3x+1$, if every subsequent state through
the return must exceed the starting value, the minimum for 341 is
ten steps. Under the same restriction the minimum for $341^r$ grows
at least linearly with $r$.

This illustrates a general difference. With freely chosen division
counts, the set of possible return lengths stabilizes at finite
prime exponents. With a lower bound on the states, the cost of the
same prime powers keeps increasing.

## 1. The finite modulus governing unrestricted returns

Write $E_i=e_0+\cdots+e_{i-1}$, $E_0=0$, and
$C_0=0$, $C_{i+1}=aC_i+2^{E_i}$. Then

$$
2^{E_k}x_k=a^k x_0+b C_k.
$$

For fixed exponents the two endpoints can both be multiples of
$m$ exactly when $m\mid C_k$. Necessity is immediate. For sufficiency
take $x_0=mt$ and solve
$a^k mt+b C_k\equiv2^{E_k}\pmod{2^{E_k+1}}$ for $t$. This fixes
one odd class. The last odd quotient implies all intermediate
quotients are odd integers, by solving backwards in rationals with
odd denominator and intersecting with the forward dyadic formulas.
Taking large representatives gives positive trajectories.
An intervening multiple occurs precisely at $i$ with $m\mid C_i$.

If $\gcd(a,m)>1$ no return is possible. Otherwise let $S$ be a
fixed finite nonempty set of odd primes outside $a$, and put

$$
h=\operatorname{lcm}_{p\in S}\operatorname{ord}_p(2),\quad
d_p=v_p(2^h-1),\quad
m_* =\prod_{p\in S}p^{d_p}.
$$

**Lifting theorem.** For $m=\prod p^{r_p}$ with all $r_p\ge d_p$,
the set of positive lengths $k$ admitting a return to $m$ equals
the set for $m_*$. This concerns feasibility at a length, allowing
earlier returns. In particular the minimum length is identical.

One inclusion follows from divisibility. For the other, $k=1$ is
impossible and, for $k\ge2$, change only $e_{k-2}$ by adding
$ht$ with $t\ge0$. Only the last summand $2^{E_{k-1}}$ of $C_k$
changes. We need

$$
(2^h)^t\equiv 1-C_k 2^{-E_{k-1}}\pmod m .
$$

The right side is 1 modulo $m_*$. The powers of $2^h$ exhaust
precisely that subgroup of units. Indeed, if $p$ is odd and
$v_p(u-1)=d\ge1$, binomial expansion gives $v_p(u^p-1)=d+1$.
Thus the order modulo $p^{r_p}$ is $p^{r_p-d_p}$. These orders
are pairwise coprime, so the joint order equals the number of
residues congruent to 1 modulo $m_*$. This proves the theorem.

For 5 and 11, $h=20$ and $m_*=275$, explaining why 55 can return
in two steps under $3x+1$ while 275 cannot. For 11 and 31, $h=10$
and $2^{10}-1=3\cdot11\cdot31$. Thus **all** $11^u31^v$ for
$u,v\ge1$ have the same possible unrestricted return lengths.

## 2. A four-step witness and a cycle check

Compute the reachable residues of $C_j2^{-E_{j-1}}$ modulo 341.
Start at $R_1=\{1\}$ and take

$$
R_{j+1}=\{1+a2^{-e}z\bmod341: z\in R_j,\ 1\le e\le10\}.
$$

For each multiplier the first three sets have sizes 1, 10, 85
and none contains zero. Zero first occurs at step four.

|Multiplier|Four exponents giving a return|Size of $R_4$|
|---:|---|---:|
|3|5, 8, 8, 2|320|
|5|6, 2, 8, 1|310|
|7|5, 5, 7, 2|340|

The last exponent is free for divisibility. These choices also
make $D=2^{E_4}-a^4$ coprime to 341. Lifting the third exponent
by multiples of ten preserves this property. For $3x+1$ and $341^2$,
one lift is $(5,8,2708,2)$. The checker constructs lifts through
power five with modular arithmetic.

For the plus maps these same lifted words define positive rational
cycles starting at $C_4/D$. Their reduced numerator is divisible
by $341^r$ and denominator coprime to 341. No earlier multiple is
possible. This does not give a positive rational cycle for the
minus map with these clocks, since the fixed point would be negative.

**Why full-period return tests can be circular.** For a fixed
length-$s$ word, exact closure means $D x_0=b C_s$ with
$D=2^{E_s}-a^s$. Once that equation holds with integral $x_0$,
every prime power in $x_0$ automatically divides $C_s$. Testing those
same factors at the full period gives no additional exclusion.
The relevant constraints come from proper subarcs, size, and the
denominator itself.

## 3. Adding the minimum condition

Suppose $m\mid x_0$ and $x_i\ge x_0$ through the return at $k$.
Every partial product satisfies
$2^{E_i}\le(a+1/m)^i$, by multiplying the step ratios and using
$x_0/x_i\le1$. Therefore

$$
m\le C_k=\sum_{i=0}^{k-1}a^{k-1-i}2^{E_i}
\le k(a+1/m)^{k-1}.
$$

For $m=341^r$ this forces $k\gg_a r$. Indeed
$\log k\le k-1$ gives $k\ge1+r\log(341)/(1+\log(a+1/341))$.
The estimate also holds from the minimum of a positive cycle,
including equality at closure.

For sharp small cases use the strict condition $x_i>x_0$ for
$1\le i\le k$. It is necessary before completing a least period
starting at its minimum. At every prefix $j$ retain only exponents
satisfying

$$
(2^{E_j}-a^j)m < \begin{cases} C_j & b=1,\\0 & b=-1.\end{cases}
$$

These conditions follow from the affine equation and $x_0\ge m$.
They are only necessary. To certify each sharp bound the checker
exhausts the surviving prefixes before the first possible hit and
supplies an actual integer trajectory attaining the bound. At each
node $C_j$ is known before choosing the last exponent. Once the
inequality fails all larger choices fail too.

|Required divisor|Map|Unrestricted minimum|Minimum while strictly above start|
|---:|---|---:|---:|
|55|$3x\pm1$|2|8|
|275|$3x\pm1$|3|10|
|341|$3x\pm1$|4|10|
|8,525|$3x\pm1$|4|12|
|341|$5x+1$|4|6|
|341|$7x+1$|4|6|

The signs in the grouped rows were checked separately. For example,
under $3x+1$ the four-step path
$759246389\to71179349\to834133\to9775\to14663$
immediately drops. For the strict test the counts of surviving prefixes
at depths one through nine are 1, 2, 3, 7, 12, 30, 85, 173, 476.
No hit occurs. The ten-step path starting at 11,155,815 with exponents
$(1,1,2,1,1,1,1,3,2,1)$ ends at 40,206,287, strictly above the start
at every positive time. Both endpoints are multiples of 341.

## 4. What this excludes

At most $\lfloor s/4\rfloor$ odd slots in a length-$s$ cycle can
be multiples of 341, by adding the cyclic gaps. If the minimum itself
is divisible by 341 and there are at least two such slots, the
outgoing gap at that minimum is at least ten for $3x\pm1$.
Consequently the count is then at most $\lfloor(s-6)/4\rfloor$.
The ten-step condition cannot be applied at every slot.

Run `python3 experiments/return_lifting.py` to reproduce the JSON.
Controls include the $3x-1$ cycles through 5 and 17, the $5x+1$
cycles through 1 and 13, and the fixed odd states 1 for $3x+1$
and $7x+1$. These are paper arguments and small exact calculations.
There is no proof that an arbitrary hypothetical cycle must contain
a multiple of 341, much less repeat it at a forbidden spacing.

## 5. Even overlapping prime conditions lift around a circle

Here is a stronger version for simultaneous conditions at different
slots. It explains why combining many small-prime tests can still leave
a gap. Keep $S,h,d_p,m_*$ from §1. Start with any cyclic solution

$$
2^{e_i}x_{i+1}\equiv a x_i+b\pmod{m_*},\qquad i\bmod s.
$$

For every $p\in S$ and every slot where $x_i=0\bmod p^{d_p}$,
prescribe **independently** any finite exact valuation $r_{ip}\ge d_p$.
At the other slots keep the valuation already determined by the
residue. There are positive exponents $e'_i\equiv e_i\pmod h$
such that the exact rational periodic solution has the given
residues modulo $m_*$ and all the prescribed valuations simultaneously.
Its reduced denominator is coprime to $m_*$. The word need not have
least period $s$. The solution can be made positive for $b=1$.
For $b=-1$ the construction gives signed rational states and does
not ensure positivity. The total exponent is allowed to change.

**Proof.** Work separately at each $p$. Write $d=d_p$ and choose
$L>d+\max_i r_{ip}$, including the fixed valuations in the maximum.
Call a slot marked if $p\mid x_i$. No two consecutive slots are
marked by the recurrence. Lift the residues to $X_i\bmod p^L$ with
the required valuations. For each marked slot $i$, initially keep
its incoming exponent unchanged and set

$$
X_{i-1}=a^{-1}(2^{e_{i-1}} X_i-b)\pmod{p^L}.
$$

This only overwrites a unit, preserves its base residue, and the
overwritten slots are distinct. For every edge ending at a unit,
choose $t_j$ modulo $p^{L-d}$ by solving

$$
(2^h)^{t_j}=(aX_j+b)/(2^{e_j}X_{j+1})\pmod{p^L}.
$$

This is possible and unique by the subgroup calculation in §1.
Set $t_j=0$ on edges entering marks. We now have a cyclic solution
modulo $p^L$ with exponents $e_j+ht_j$.

We also need $D'=2^{\sum_j(e_j+ht_j)}-a^s$ nonzero modulo
$p^{d+1}$, to control precision lost on division. If necessary
make one of the following changes.

* If a mark exists, increase the incoming exponent at one mark by
  $h$ and recompute its predecessor and the unit-ending exponents.
  The predecessor changes by a multiple of $p^{d+1}$ since the
  marked value is divisible by $p$. Thus all the unit-ending
  multipliers stay fixed modulo $p^{d+1}$ while the incoming one
  changes by a factor $2^h$ different from 1 at this precision.
* If all states are units, increase $X_0$ by $p^d$ and recompute
  the exponents. Their powers of two multiply modulo $p^L$ to
  $\prod_i(a+b/X_i)$. All factors are units, and the changed factor
  differs by a quantity of valuation exactly $d$.

Either change removes the unwanted zero modulo $p^{d+1}$.
Combine the local $t_j$ by CRT for each edge, using moduli
$p^{L-d}$ with the respective local precisions. Increase representatives
as needed to make exponents positive and $D'>0$. At every rotation
the actual affine constant $C'_i$ satisfies
$D'X_i\equiv bC'_i\pmod{p^L}$. The rational solution $bC'_i/D'$
therefore agrees with $X_i$ to at least $L-d$ digits, enough for every
valuation and base residue. Its denominator is odd and all numerators
are odd after reduction by the affine formula. This proves the claim.

**Check.** The [second checker](../experiments/cyclic_prime_patterns.py)
exhausts all three-slot words modulo $h=4$ and all starting residues
modulo 15 for $7x+1$. It finds 55 cyclic solutions, prescribes depths
2, 3 and 4 according to slot at marked primes, and verifies all lifted
numerators and denominators by modular arithmetic. Twelve solutions
use the precision adjustment above. In one example the base exponents
$(1,4,2)$ and residues $(2,0,1)$ lift to $(1,9900,52138)$, with both
3 and 5 having valuation three in the middle slot.
[Exact results](../experiments/cyclic_prime_patterns_results.json).

The large exponents illustrate the cost. An integer cycle with
$b=1$ has $2^{\sum e_i}=\prod_i(a+1/x_i)\le(a+1)^s$.
The lifts need not come close to this budget. A successful exclusion
would need additional information, for example a lower bound on the
**least** total exponent compatible with all the actual constraints.

## 6. Charging the divisions around the cycle

For returns in exactly four odd steps we can minimize
$E=e_0+e_1+e_2+e_3$ exactly. Choose $e_3=1$ and scan triples by
increasing sum, testing
$m\mid a^3+a^2 2^{e_0}+a2^{e_0+e_1}+2^{E-1}$.
The witness construction in §1 makes each minimum attainable
on positive integer paths of either sign.

|Multiplier|Minimum $E$ for 341|Minimum $E$ for $341^2$|Minimizing word for $341^2$|
|---|---:|---:|---|
|3|16|144|58, 56, 29, 1|
|5|17|70|20, 12, 37, 1|
|7|7|56|29, 15, 11, 1|

These are costs at fixed lag. Allow more odd steps and the minimum
can fall. For $a=3$ keep the least division count for each residue in
the recurrence of §2. Discard costs above 20 including a final step of
one division. Higher costs reaching the same residue cannot improve a
future minimum. The checker gives the following table, with a dash
meaning greater than 20 or impossible.

|Divisor / odd steps|4|5|6|7|8|9|10|
|---|---:|---:|---:|---:|---:|---:|---:|
|341|16|6|11|13|13|11|12|
|$341^2$|—|—|—|15|20|—|—|

Thus on **every** return of length $k$ with $E$ divisions,

$$
E+10k\ge56\quad (341),\qquad E+k\ge22\quad (341^2).
$$

For $k\ge11$ both follow from $E\ge k$. Shorter lengths are covered
by the tables. If a cycle of either sign with multiplier 3 has $s$
odd states and $N$ divisions, write $h_m$ for the number of odd states
divisible by $m$. Sum over successive visits, including the wraparound
gap, separately at each modulus. The gaps partition the cycle. Hence

$$
56 h_{341}\le N+10s,\qquad 22 h_{341^2}\le N+s.
$$

Since $2^N=\prod_i(3+b/x_i)\le4^s$, the corresponding fractions are
at most $3/14$ and $3/22$. The bounds concern different sets of visits
and cannot simply be added as independent costs. The missing step is
a complementary lower bound requiring enough visits to some expensive
moduli. Factor-count growth by itself does not force repeated visits.
