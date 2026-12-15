# Counting every halving once

[Local costs](Return-lifting.md) · [Two powers of 341](Mixed-341.md) · [Checker](../experiments/global_return_cost.py) · [Exact results](../experiments/global_return_cost_results.json)

An odd path starting at 3,575 has six steps and nine halvings. Six
halvings are compulsory. The prime returns considered separately
ask for twelve more. The path takes **only three more**. Several
returns rely on the same divisions. This note gives three ways to
account for them and states what each one proves.

## 1. Which divisions can pay for a return?

Fix an odd $a\ge3$ and $b=\pm1$. Take positive odd states satisfying
$2^{e_i}x_{i+1}=a x_i+b$, where $e_i=1+d_i$ and $d_i\ge0$.
Write $s$ for the number of steps and $N=\sum_i e_i$. There are
$N-s$ extra halvings. Mark slot $i$ with any required odd divisor
$m_i\mid x_i$ coprime to $a$, using 1 for no requirement. Multiple
requirements at a slot combine by least common multiple. For the
strongest pair tests on an observed path one may use the whole
state, removing prime factors of $a$ at the initial slot. They cannot
recur, since $\gcd(a,x_{i+1})=1$.

For $j=i+k$ define $E_t=\sum_{r=i}^{i+t-1}e_r$ and $E_0=0$.
Iteration gives

$$
2^{E_k}x_j=a^k x_i+bC_{ij},\qquad
C_{ij}=\sum_{t=0}^{k-1}a^{k-1-t}2^{E_t}.
$$

Hence $g_{ij}=\gcd(m_i,m_j)$ divides $C_{ij}$. The last exponent
$e_{j-1}$ does not enter the sum. For $k\ge2$ let $c_a(g,k)$ be the
minimum of $\sum_{r=i}^{j-2}d_r$ over nonnegative integer choices on
these $k-1$ slots with $g\mid C_{ij}$. A missing minimum means an
impossible pair. Consecutive marks with a shared factor greater than
one are impossible because $C_{i,i+1}=1$. A gcd of one costs zero.

Each possible pair thus gives an interval inequality

$$
\sum_{r\in[i,j-1)}d_r\ge c_a(g_{ij},j-i). \tag{1}
$$

For example the $3x+1$ pair with $g=31,k=3$ needs two extras.
With no extras $C=19$. With one it is 23 or 29. Exponents
$(1,3)$ give $C=9+6+16=31$. The next exponent has no effect.

## 2. Exact price of the interval inequalities

**Path theorem.** For any finite selection of (1), let $L$ be the
maximum sum of costs of pairwise disjoint intervals. Then

$$
N-s\ge L.
$$

In fact $L$ is the minimum total of nonnegative integer extras
satisfying just these interval inequalities.

Use vertices $0,\ldots,s$. Give each forward unit edge weight zero and
add the edge $i\to j-1$ of weight $c_a(g_{ij},j-i)$ for each pair.
A directed path from 0 to $s$ picks disjoint intervals, and any such
selection becomes a path by filling gaps with unit edges. Let $F_t$
be the largest weight reaching $t$ from 0. Every feasible prefix sum
dominates $F_t$ by induction. Conversely $d_t=F_{t+1}-F_t$ is
nonnegative and integral and satisfies (1) by the edge inequalities.
Its sum is exactly $F_s=L$. The construction gives a certificate in
both directions.

**Cycle theorem.** Repeat the marks and intervals every $s$ steps.
For a cycle one can take every pair starting in one period with
$2\le k\le s$, including the full-period return, or any chosen
periodic family with finitely many edges per period. Keep the same weighted edges
modulo $s$, retaining each edge's positive forward length $\ell$.
A closed walk $W$ has winding $w(W)=\sum_{W}\ell/s$, a positive
integer. Its weight is $c(W)$. The exact minimum for the periodic
integer interval inequalities is

$$
\boxed{\quad N-s\ \ge\
L_{\rm circ}=\left\lceil\max_W\frac{c(W)}{w(W)}\right\rceil .\quad} \tag{2}
$$

Here the minimum equals the right side. The actual orbit may spend
more. It suffices to maximize over simple directed cycles since
splitting a walk gives a winding-weighted average.

For proof, let $D$ be a proposed integral total per period. Prefix
values on the infinite line must have $F_{i+s}=F_i+D$. An edge
out of representative $i\in[0,s)$ goes to representative $v$
with $i+\ell=v+qs$. It imposes $F_v\ge F_i+c-qD$.
Summing around a walk shows $c(W)\le w(W)D$. Conversely, if these
bounds hold, no closed walk has positive adjusted weight. Add a
source with zero edges to all vertices. Maximum adjusted path weights
from the source are finite integers because repeating a vertex
cannot improve a path. They satisfy every adjusted inequality.
Extend them periodically with drift $D$ and subtract $F_0$.
The unit edges force the differences to be nonnegative, and their
sum in one period is $D$. This proves (2), including the rounding.

## 3. Retaining the actual modular constraints

**Prescribed divisors on a path.** For fixed exponents, a positive
odd trajectory meeting all the marks exists exactly when
$g_{ij}\mid C_{ij}$ for every pair. The marks specify divisibility,
without requiring exact valuations or absence of any other factors.

In fact the initial value must satisfy
$a^i x_0\equiv-bC_{0i}\pmod{m_i}$, with $C_{00}=0$.
These are single residue classes. Their pairwise compatibility is
exactly the gcd condition by
$C_{0j}=a^{j-i}C_{0i}+2^{E} C_{ij}$, where
$E=\sum_{r<i}e_r$. By the generalized Chinese remainder theorem
there is a common class modulo $M=\operatorname{lcm}_i m_i$.
Independently impose
$a^s x_0+b C_{0s}\equiv 2^N\pmod{2^{N+1}}$.
This makes the final quotient odd. Solving backwards shows every
earlier quotient is an odd rational with odd denominator. The forward
formulas have power-of-two denominators, so every quotient is an odd
integer. Large representatives give positivity. This proves sufficiency.

**Periodic marks.** The analogous gcd tests at gaps 1 through $s$
at every rotation are equivalent to a closed residue walk modulo $M$
with those marks and periodic exponents. First solve for the initial
class as on the path. Extend the modular recurrence for two periods.
The full-period condition at $i$ makes both $x_i$ and $x_{i+s}$
zero modulo $m_i$. Since the map from slot 0 to slot $i$ has
invertible linear part modulo $m_i$, we get $x_s=x_0$ modulo
every $m_i$ and hence modulo $M$. Necessity follows by iteration.

Thus minimizing extras jointly over the gcd tests gives the exact
cost for a path with prescribed divisibility, or for a closed
**modular** walk in the periodic case. It always dominates the
interval price. On a path the last extra may be set to zero since
it appears in no test. On a cycle every slot can matter. A closed
residue walk need not lift to an integer cycle.

## 4. Worked examples

All indices are zero-based. The checker uses the actual odd states
as marks, ignoring any factor of $a$ that cannot recur.

**Start with 45.** In $45=3^2\cdot5$ the 3 cannot recur under
$3x+1$. The 5 returns at slot 3 in $45,17,13,5,1$. The first two
exponents are $3,2$ and $C_{03}=9+24+32=65$. With fewer than three
extras the possibilities are $19,23,29,31,37,49$. None is divisible
by 5. The first two slots therefore pay exactly the minimum.

The [pair rule](Prime-index-carries.md) sends $45$ to $25$ and then
$11$. Here $45=4\cdot11+1$, so $3(4x+1)+1=4(3x+1)$ explains why
45 and 11 reach the very same odd successor 17. The intermediate
25 instead reaches 19. This distinguishes the effect of the binary
residue from a general invariance under carrying.

**Three extras, twelve in the separate sum.** For $3x+1$ take
$3575,5363,8045,3017,2263,3395,5093$. The extras are $(0,0,2,1,0,0)$.
The positive-cost pairs are

|Slots|Shared divisor|Extra slots available|Minimum|
|---|---:|---|---:|
|0 to 5|5|0 through 3|3|
|0 to 6|11|0 through 4|3|
|1 to 4|31|1 and 2|2|
|2 to 5|5|2 and 3|3|
|3 to 5|7|3|1|

Adding the last column gives 12. The 31 and 7 rows use disjoint
slots and force $2+1=3$. The observed path attains three, so both
the interval and joint bounds are sharp. The primes 5, 11 and 31
are consecutive members of the [prime-index chain](Prime-index-carries.md)
containing 2. The same accounting works across separate chains.

**Where the interval bound loses information.** Take
$2107,3161,2371,3557,667,1001,751,1127$. The extras are
$(0,1,0,3,0,1,0)$.

|Slots|Shared divisor|Minimum|
|---|---:|---:|
|0 to 5|7|1|
|0 to 7|49|3|
|1 to 4|29|1|
|4 to 7|23|1|
|5 to 7|7|1|

The separate prices sum to seven. The disjoint optimum is three.
The 49 row alone forces three and intersects every other row.
Without it the last two rows overlap, so at most three unit prices
can be used. Testing all $\binom{11}{6}=462$ allocations of at most
five extras to the first six slots leaves 138 meeting every interval
price. Only the observed allocation passes every modular test.
Thus the true minimum is five. The 49 condition specifies more than the number of extras. Their positions
change the powers of two in the sum.

**A periodic example.** Prescribe marks $(5,7,31)$ at three slots.
Each full-period return charges two successive slots, with minima
$3,2,2$. The three edges of length two give price $7/2$ per winding.
The extras $(1,2,1)$ meet the interval bounds at total four.
The joint search through total seven instead gives a unique solution
$(2,5,0)$. Exponents $(3,6,1)$ take residues $450,847,1023$ back
to 450 modulo 1,085. This demonstrates a modular walk only.

## 5. One inequality for any finite family of chains

Pick any finite set of odd moduli $m$ with nonnegative rewards
$\lambda_m$. A modulus may represent a prime power or a product
of primes from one or several chains. Put $M=\operatorname{lcm}_m m$.
Write $h_m$ for the number of odd starts divisible by $m$. Normalize
the residue as $r=bx\bmod M$ so both signs have the same update.
For parameters $A\ge0$ and $B$ give each residue two outgoing edges,
using division by two modulo $M$.

|Operation|Target|Cost|
|---|---|---|
|Extra halving|$r/2$|$A$|
|Odd operation with first halving|$(ar+1)/2$|$A+B-\sum_{m\mid r}\lambda_m$|

The sum uses only moduli in the chosen family. For every closed walk,
the inequality

$$
\boxed{\sum_m\lambda_m h_m\le AN+Bs}
$$

holds if and only if some function $P$ on the residues satisfies
$c(u,v)+P(v)-P(u)\ge0$ on every edge. Indeed each actual division
incurs $A$ once, with $B$ added once per odd input. Summing the edge
conditions cancels the potential around a cycle. Conversely the
inequality says there is no negative closed walk. Add a sink accessible
at cost zero from every residue and take shortest distances to it.
They are finite and satisfy the edge conditions. A walk with only
halvings has nonnegative cost automatically. On a finite open path
the corresponding right side gains $P(r_{\rm end})-P(r_{\rm start})$.

For example the checker verifies all 110 edges modulo 55 for
$a=3$ and $3(h_5+h_{11})\le N+s$. The modular word $(1,3)$
with odd residues $40,33$ attains equality. For nested powers,
[the 341 calculation](Mixed-341.md) gives
$163(h_{341}+h_{341^2})\le 11N+23s$.
A finite potential certificate accounts for every overlap, including
visits that score simultaneously. Such certificates are necessary
conditions for integer cycles. They give no proof that a hypothetical
cycle must visit enough of the selected moduli to violate one.

Run `python3 experiments/global_return_cost.py` to reproduce the
[examples and certificate](../experiments/global_return_cost_results.json).
The general arguments are paper proofs, without a claim of priority
or formal verification.
