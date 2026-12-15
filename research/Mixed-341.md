# What two powers of 341 cost together

[Return lengths](Return-lifting.md) · [Exact checker](../experiments/mixed_341.py) · [Certificates and examples](../experiments/mixed_341_results.json)

Take a cycle of positive odd integers satisfying
$2^{e_i}x_{i+1}=3x_i+b$ with $b=1$ or $-1$ fixed and $e_i\ge1$.
Let $s$ count its odd states and $N=\sum e_i$ count its halvings.
The primes 11 and 31 are successive members of the prime-index chain
$2,3,5,11,31,\ldots$. Write

$$
m=11\cdot31=341,\qquad M=m^2=116281,\qquad
u=\#\{i:m\mid x_i\},\qquad v=\#\{i:M\mid x_i\}.
$$

Every visit to $M$ scores twice in $u+v$. Even with that extra point,

$$
\boxed{163(u+v)\le 11N+23s},\qquad
\boxed{u+v<s/4}.
$$

The first line is sharp in the modular model near the Collatz ratio
$N/s=\log_2 3$. Sharpness for integer cycles is unknown. The theorem
also gives no reason that a hypothetical cycle must meet either modulus.

The distinction matters when using separate bounds. For example
$(s,N,u,v)=(1000,1585,180,80)$ passes both $56u\le N+10s$ and
$22v\le N+s$. The joint test rules it out because $42380>40435$.

## One shared count of the halvings

If $u=0$ the claim holds. Otherwise cut the cycle into the $u$ gaps
between consecutive visits to $m$. Each step belongs to one gap.
In a gap of $k$ odd steps write $E_j=\sum_{i<j}e_i$ relative to its
start, $E=E_k$, and

$$
C=\sum_{j=0}^{k-1}3^{k-1-j}2^{E_j},\qquad
2^E x'=3^k x+bC .
$$

The endpoints are multiples of $m$, so $m\mid C$. At a cut remember
just the residue $y=b(x/m)\bmod m$. It vanishes precisely at a visit
to $M$. Dividing the last equation by $m$ gives

$$
y'=(3^k y+C/m)2^{-E}\pmod m .
$$

Charge each gap $q=11E+23k-163$, already paying for one visit to $m$.
The finite certificate supplies integers $0\le d(y)\le163$, with
$d(0)=0$, for which

$$
q+d(y)-d(y')\ \ge\ 163\,\mathbf 1_{y'=0}.
$$

Sum around the cycle. The $d$ terms cancel and the right side is
$163v$. This gives $11N+23s-163u\ge163v$.

### How to verify the certificate

For $q>163$ the inequality follows from the range of $d$ and $d(0)=0$.
Since $E\ge k$, the only remaining possibilities have $1\le k\le9$
and $k\le E\le\lfloor(326-23k)/11\rfloor$. Enumerate all ways to
choose the $k-1$ internal prefix sums among $1,\ldots,E-1$, retaining
$m\mid C$. Even words with intermediate visits can be retained.

| Gap length $k$ | 4 | 5 | 6 | 7 | Other |
|---|---:|---:|---:|---:|---:|
| Retained words | 6 | 51 | 54 | 18 | 0 |

The smallest charge is 18. Initialize $d(0)=0$ and all other entries
to 163. In nine passes over the edges replace $d(y')$ by
$\min(d(y'),d(y)+q)$. A path costing less than 163 uses at most nine
edges. The function **short_proof** then checks the displayed inequality
directly on all $341\cdot129=43989$ edges, including edges into zero.
The JSON contains the resulting 341 entries in residue order.

## Where ordinary size enters

Multiplication around an integer cycle gives $2^N=\prod_i(3+b/x_i)$.
For $b=-1$ this implies $N/s<\log_2 3<8/5$. For $b=1$ the cycle
through 1 scores zero. Any other cycle has minimum at least 33.
The checker iterates each odd start from 3 to 31 until it falls below
itself, which rules out each as a minimum. Consequently

$$
2^{N/s}\le 3+1/33=100/33,\qquad 100^5<2^8\,33^5.
$$

In either nontrivial case $(u+v)/s<203/815<1/4$. The quarter is a
convenient strict bound. The sharper statement keeps the actual $N/s$.

## The bound also controls an orbit that never closes

For any $s$ consecutive odd steps count visits among the starting
states $x_0,\ldots,x_{s-1}$ and put $N=\sum_{i=0}^{s-1}e_i$. Then

$$
163(u+v)\le 11N+23s+292 .
$$

Indeed if there are any visits to $m$, sum only over complete gaps
from the first visit through the last. Let their endpoint residues be
$y_f,y_l$ and let $N_c,s_c$ count the steps in these gaps. The sum gives

$$
163(u+v)\le 11N_c+23s_c+
163(1+\mathbf 1_{y_f=0})+d(y_f)-d(y_l).
$$

The last three terms total at most 326 because $d(0)=0$. The step
out of the last visit lies outside the gaps, contributing at least
34 to $11N+23s$. The difference $326-34=292$ is optimal even for one
step. Take $x_0=7M$ for the plus sign or $x_0=M$ for the minus sign.
Both have $u=v=N=s=1$.

An integer orbit that never repeats escapes every finite set. Along
such an orbit,

$$
\frac Ns=\frac1s\sum_{i=0}^{s-1}\log_2(3+b/x_i)
         +\frac{\log_2(x_0/x_s)}s
\le\log_2 3+o(1).
$$

Thus $\limsup (u+v)/s\le (11\log_2 3+23)/163$. An eventually periodic
orbit has the limiting score of its cycle. In particular **every**
positive integer orbit of either map has upper limiting score below
one quarter, whether or not it ever repeats.

## Why the inclined line is sharp

Forget size and retain $r=b x\bmod M$. Permit every positive
exponent $e$, updating $r\mapsto(3r+1)2^{-e}$ modulo $M$.
Two words that close from $r=0$ give equality.

| Word | $s$ | $N$ | $u$ | $v$ |
|---|---:|---:|---:|---:|
| $W_1=B_2 B_2 B_3 B_2 B_1 B_1$ where $B_j=(2,1,1,1,j)$ | 30 | 41 | 6 | 1 |
| $W_2=(5,3,2,1,2,1,1)$ | 7 | 15 | 1 | 1 |

Concatenate copies of these words at residue zero. In coordinates
$X=N/s$ and $Y=(u+v)/s$, this realizes every rational point of

$$
Y=(11X+23)/163,\qquad 41/30\le X\le15/7 .
$$

There are even positive rational cycles attaining this line arbitrarily
close to $\log_2 3$ on either side. For a closed word set
$D=2^N-3^s$ and $x_0=bC/D$, using $C$ for the full word.
Cyclic rotations give the other states with the same odd denominator
before reduction and odd positive numerators after choosing $b$ to
match the sign of $D$. The exponents are therefore exact.
When $\gcd(D,m)=1$, reduction modulo $M$ is defined and agrees with
the walk starting at zero since $M\mid C$.

For $W_2$ the plus-sign cycle has common denominator 30581 and numerators

$$
116281,\ 11857,\ 8269,\ 13847,\ 36061,\ 34691,\ 67327.
$$

The checker also verifies $W_1$ with the minus sign. For density, use
a multiple of $\varphi(M)$ copies of $W_1$ and one more than a multiple
of $\varphi(M)$ copies of $W_2$. Euler's theorem keeps $D$ congruent
to the value for $W_2$ modulo $M$, hence coprime to $m$. Ratios of
these copy counts are dense in the positive reals. This shows why the
missing requirement that the states be integers matters.

## The whole modular envelope

The JSON gives 16 vertices ordered by $X$, with exact exponent words
recorded by zero-based positions where $e_i\ne1$. Join neighboring
vertices by straight lines, then continue horizontally from $(36,1/2)$.
This is the exact upper boundary of the closure of modular closed-walk
points for $X\ge1$. Every vertex starts at zero, so concatenation proves
attainability at rational intermediate $X$.

For the upper bound split each exponent into one odd step including
a halving and $e-1$ further halvings. Use two edges out of every
$r\bmod M$, with division by 2 taken modulo $M$.

| Edge target | Cost |
|---|---:|
| $r/2$ | $A$ |
| $(3r+1)/2$ | $A+B-L\mathbf 1_{m\mid r}-H\mathbf 1_{r=0}$ |

If a potential $P$ satisfies
$\mathrm{cost}+P(\mathrm{target})-P(\mathrm{source})\ge0$ on every
edge then $Lu+Hv\le AN+Bs$ by summation. Conversely if all closed
walks have nonnegative cost, take $P$ to be shortest distances to an
added sink accessible from every vertex at zero cost. This argument
works for any finite family of odd moduli by using their least common
multiple and charging all the relevant visits on the same odd edge.

For each adjacent pair the checker solves for the line with $H=L$.
It constructs a potential first modulo $m$, then modulo $M$ using
the remaining nonnegative costs. At each stage it uses shortest
distances through the next odd edge leaving zero, before imposing
the new toll. The decisive check is independent of that construction.
The checker verifies the potential inequality directly on all $2M$
edges for each of the 15 lines.

Finally, no gap between $m$ visits can have fewer than four odd steps,
even at unlimited cost. Starting with $R_1=\{1\}$, form
$R_{j+1}=\{1+3\cdot2^{-e}z\bmod m:z\in R_j,\ 1\le e\le10\}$.
These are the possible residues just before the last division, since
$2^{10}\equiv1\pmod m$. The first three sets have sizes $1,10,85$
and omit zero. Hence $v\le u\le s/4$ and $Y\le1/2$. The length-four
word at the last vertex attains this, and adding halvings at zero
gives the horizontal ray by repetition and concatenation.

### Keeping the earlier price fixed

The same edge check also gives the sharp bound at fixed price
$F=N+10s$ on nonnegative combinations of modular closed walks,

$$
F\ge\max\left\{56u,\ \frac{111u+7v}{2},\ \frac{85(u+v)}2\right\}.
$$

The four witnesses $(u,v,F)=(1,0,56),(7,1,392),(3,1,170),(1,1,85)$
meet successive linear pieces at their endpoints. Their nonnegative
combinations fill the intervening ratios $v/u$. All four words and
the three checks are included under **fixed_price**.

## Changing the multiplier

Replace the odd edge by $r\mapsto(ar+1)/2$. Keep the same two
divisors and the same definition of the score. The last section of
the checker, **other_multipliers**, verifies each new line on all
$232562$ edges. As before, its endpoint words both close at zero.

| Map | Bound on closed walks | Endpoints $(s,N,u,v)$ | Sharp interval of $N/s$ |
|---|---|---|---|
| $5x+1$ | $128(u+v)\le 9N+12s$ | $(14,24,2,1)$ and $(11,28,2,1)$ | $[12/7,28/11]$ |
| $7x+1$ | $128(u+v)\le 4N+31s$ | $(16,36,4,1)$ and $(8,34,2,1)$ | $[9/4,17/4]$ |

Each interval contains $\log_2 a$. As with 3, concatenating the two
words fills the modular line at every rational intermediate slope.

For an open stretch of $s$ steps, add **235** on the right for 5
and **221** for 7. Indeed the minimum cost $AN+Bs$ of a single
complete gap between visits to $m$ is 162 for 5 and 152 for 7, as
certified by the first distance calculation modulo $m$. Each gap
therefore pays at least 128. Between consecutive visits to $M$,
the whole block closes modulo $M$, so the displayed line pays for
its base gaps and another 128. These blocks are disjoint. The
complete gaps thus cover at least $128(u+v-2)$, and if $u>0$ the
last visit has one more step costing at least $A+B$. This gives
$256-(A+B)$ as the correction. One step from $M$ for 5 or $3M$
for 7 attains it.

For a nonrepeating orbit the limiting upper scores are consequently
at most $(9\log_2 5+12)/128$ and $(4\log_2 7+31)/128$, respectively.
The following bounds also include every eventually periodic orbit.

| Map | Universal upper bound |
|---|---:|
| $3x\pm1$ | $\limsup (u+v)/s<1/4$ |
| $5x+1$ | $\limsup (u+v)/s<33/128$ |
| $7x+1$ | $\limsup (u+v)/s<1/3$ |

For 7, the fixed point 1 scores zero. Otherwise on a cycle
$2^{N/s}\le7+1/3=22/3<2^{35/12}$, which suffices.

For 5, it suffices to have $N/s<7/3$ on cycles scoring positively.
Use the least odd period so the states are distinct. If all are at
least 27, use $5+1/27<2^{7/3}$. If the period is at least 77, order
the states increasingly. The $j$th is at least $2j-1$. Therefore the
geometric mean of $5+1/x_i$ is bounded by that of the first 77
terms of the decreasing sequence $5+1/(2j-1)$. The checker verifies

$$
\left(\prod_{j=1}^{77}\left(5+\frac1{2j-1}\right)\right)^3<2^{7\cdot77}.
$$

For the remaining case, iterate each odd start from 1 to 25 for up
to 76 steps. Every return to its start has zero score. This proves
the bound without any assumption about whether other orbits repeat.

## A single check for all three slopes and both endpoints

Here is a second proof of the three central bounds and their optimal
finite-path corrections. It gives the balances used in the interactive
diagram. Normalize $r=b x$ modulo $M=116281$, and let
$g(r)=\mathbf 1_{341\mid r}+\mathbf 1_{r=0}$.

| $a$ | $A$ | $B$ | $L$ | $K$ | Edges with equality |
|---|---:|---:|---:|---:|---:|
| 3 | 11 | 23 | 163 | 292 | 78,295 |
| 5 | 9 | 12 | 128 | 235 | 110,102 |
| 7 | 4 | 31 | 128 | 221 | 74,287 |

For each row assign balances $0\le H(r)\le K$ to residues such that

$$
H(r/2)\le H(r)+A,\qquad
H((ar+1)/2)\le H(r)+A+B-Lg(r).
$$

Here division uses the inverse of 2 modulo $M$. To reproduce the finite
certificate initialize all balances to zero. Scan the residues in
increasing order, raising each current balance only enough to satisfy
the two inequalities at that residue. Repeat until a scan makes no
changes. The checker **direct_balances** verifies both final inequalities
at every residue as well as the range. This needs 34, 29 and 29 scans
respectively, including the last unchanged scan. There is no reliance
on convergence of this procedure for other parameters.

The first division of each odd step uses the second inequality.
Every further division uses the first. Add them over a path to get

$$
L(u+v)\le AN+Bs+H(r_0)-H(r_s).
$$

The endpoint term vanishes for a modular loop and is at most $K$
otherwise. Each example attaining the finite correction has just
one step, two points and one halving. In particular $K=2L-A-B$
cannot decrease. For a concrete example of cancellation, along the
seven-step word $W_2$ at $a=3$ the starting balances are

$$
292,\ 44,\ 100,\ 145,\ 179,\ 224,\ 258,\ 292.
$$

The first step spends $326$ units of balance on two points and earns
$11\cdot5+23=78$. Its change is $-248$. The remaining six steps
restore exactly 248. This explains how the same collection of
halvings can account for two nested divisibility conditions.
