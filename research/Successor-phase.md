# When does adding one to a doubled input double the first landing?

16 December 2026 · [Exact counter](../experiments/successor_phase.py)
· [The three polynomial displacements](Successor-steps.md)

Let $C$ halve an even integer and send odd $x$ to $(3x+1)/2$.
Write $F(x)$ for the first value strictly below $x$, when defined.
The landing value is the same for ordinary Collatz. Count time here
in shortened steps, including one halving with each odd move.

For the successor edge $2x\to2x+1$ we know $F(2x)=x$ already.
Instead ask how adding one changes the **next** landing, comparing
$F(2x+1)$ with $2F(x)$. The three pairs with the same polynomial
displacement in the linked note give different answers.

| $x$ | $2x+1$ | First drop of $x$ | First drop of $2x+1$ | Shortened times |
|---:|---:|---:|---:|---:|
| 11 | 23 | 10 | 20 | 5, 5 |
| 83 | 167 | 47 | 122 | 4, 29 |
| 7883 | 15767 | 6652 | 13304 | 5, 5 |

**Theorem.** Among positive odd $x$, the natural relative density
of $F(2x+1)=2F(x)$ with both drops defined exists and lies strictly
between **12.522% and 12.534%**. The elementary early alignment
below accounts for exactly 12.5 percentage points. Later alignments
contribute a strictly positive amount. This is a density over odd
integers. It does not give conditional probabilities on primes,
prime pairs, or hypothetical cycles.

## 1. An exact crossing test

Let $X_i=C^i(x)$ and $Y_i=C^i(2x+1)$. Suppose that at some time
$m$ before either drop $Y_m=2X_m$. Then
$$
                     Y_{j+1}=X_j \quad(j\ge m).
$$
The paths are the same from then on, one step apart.
Let $J$ be the first $j\ge m$ with $X_j\le2x$, assuming it exists.
We obtain
$$
  F(2x+1)=X_J,\qquad
  F(2x+1)=2F(x)\quad\Longleftrightarrow\quad
       X_J\text{ is even and } X_J<2x ,
$$
where the left hand event requires both drops. Indeed $X_m>x$
and values before the crossing after $m$ exceed $2x$, so $X_J>x$
as well (a halving cannot fall any further). An even value below
$2x$ gives the first drop of $x$ at $J+1$. An odd value cannot
be twice an integer, and $2x$ would require a non-strict drop.
If there is no $J$ then neither trajectory drops.

**Early alignment.** Write $x=2^a w-1$, $w$ odd, $a\ge2$.
After $a$ odd steps the states are $z=3^a w-1$ and $2z+1$.
If $z\equiv2\bmod4$ the next two pairs are
$$
 (z/2,3z+2),\qquad ((3z+2)/4,(3z+2)/2).
$$
No drop has occurred, since $(3/2)^a/2>1$ and
$3^{a+1}/2^{a+2}>1$ for $a\ge2$. Thus $m=a+2$ works.
This fixes one residue of $x$ modulo $2^{a+2}$ for each $a$.
For $a=2$ this is $x\equiv11\bmod16$.
Here $J=4$ for $x\ge 11$ in this class since
$X_4=(27x+23)/16<2x$. The even case is exactly
$x\equiv11\bmod32$, giving
$$
              F(x)=(27x+23)/32,\qquad F(2x+1)=2F(x).
$$
This explains both successes in the table. The middle example
has $83\equiv3\bmod16$, outside the early alignment class.
Here $X_4=47<83$ while $Y_4=283>167$.

## 2. Counting without a randomness assumption

Use the binary parity cylinders of $C$. For a fixed word of
length $k$, with $s$ odd steps, the endpoint is
$(3^s x+B)/2^k$. The word specifies one residue modulo $2^k$.
Indeed changing a start by $2^k$ changes the endpoint by the odd
number $3^s$ and preserves all prior decisions. This also proves
the fair split into the next two parities. For the simultaneous
path $2x+1$ the current parity at time $k$ is already determined
by $x\bmod 2^k$.

On each fixed cylinder replace comparisons with a starting
value by comparisons of slopes. This is exact for all sufficiently
large members of that cylinder since $3^s/2^k\ne1$ for $k>0$.
The analogous comparison with $2x$ also has unequal slopes.
The proportion of inputs whose $x$ path has no slope crossing
below one by depth $K$ is bounded by
$\Pr(\mathrm{Bin}(K,1/2)\ge K\log_3 2)$, which tends to zero.
For the $2x+1$ path the bound is doubled, since its start ranges
over the odd residues. Therefore fixed-horizon arguments can be
passed to density by letting $K$ increase. No assertion about
every individual stopping time is needed.

A **hit** is the first identity $Y_m=2X_m$ of affine maps on
a cylinder, with both paths still above their starting slopes
at every positive time through $m$. Each hit cylinder has exactly
half its density satisfying the required landing equality. Indeed
the slope crossing of $X_j$ below $2x$ occurs almost surely in
the density sense just proved. The event $J=j$ within this
cylinder is determined up to finitely many exceptions for each
fixed $j$ by the first $j$ parities. The next parity of $X_j$
is evenly split. Apply §1 and then send the horizon to infinity.

Conversely outside the hit cylinders the desired equalities
have density zero. Fix both dropping times $k,l$ and the words
through the later one, with odd counts $s,t$. Equality of landings
requires $3^s/2^k=3^t/2^l$ or there is at most one solution per
cylinder. Hence $k=l$ and $s=t$ for an identity. Both final steps
must be halvings because an odd step increases a positive input.
Doubling the two landings back one step gives the required
identity already at $k-1$, before either drop. The finite-horizon
tail argument justifies discarding the isolated solutions here.

Every hit requires odd $x$, since even $x$ drops immediately.
Consequently the **relative** density among odd $x$ is precisely
the **absolute** density of hit cylinders, the two factors of
two cancelling. The early cylinders contribute
$\sum_{a\ge2}2^{-a-2}=1/8$. They hit first at $a+2$ because the
earlier pairs are of the form $(u,2u+1)$ or $(z/2,3z+2)$.

## 3. Exact count and a certified remainder

At depth $k$ keep the two odd counts $s,t$ and the integer
$$
 c=3^{(s-t)_+}Y_k-2\cdot3^{(t-s)_+}X_k,\qquad d_+=\max(d,0).
$$
This is constant on the cylinder because the slopes cancel.
Start at $(0,0,1)$. For each choice $e\in\{0,1\}$ of the next
parity of $X_k$, the other parity is $f=c\bmod 2$.
Set $u=s+e,v=t+f,b=(s-t)_+,d=(u-v)_+$. Direct substitution gives
$$
 c'=\frac{3^{f+d-b}c+f3^d-2e3^{(v-u)_+}}2.
$$
Here $f+d-b\ge0$. Discard below-unit slopes
$3^{\min(u,v)}<2^{k+1}$. Count $u=v,c'=0$ as a first hit.
Group remaining identical triples with their integer multiplicities.
At each new level double the earlier hit count to include both lifts.

| Depth | Hit residues | Unresolved residues | All residues |
|---:|---:|---:|---:|
| 18 | 32773 | 1001 | 262144 |
| 32 | 537784660 | 2466537 | 4294967296 |
| 46 | 8812263347872 | 7426107796 | 70368744177664 |

Divide the hit count by the total for a lower bound. Include all
unresolved residues for an upper bound. These rational bounds
converge by §2. The [checker](../experiments/successor_phase.py)
also compares the aggregated recurrence with direct simulation
of every residue at each depth through 16.

At depth 18 seven new cylinders hit, of which only one belongs
to §1. For a concrete later alignment take $x=17407$. Here
$a=10$ and $z=1003832\equiv0\bmod4$. At time 23 the pair is
$(29777,59555)$, again in the relation $(u,2u+1)$, and at time 26
it is $(33500,67000)$. The landings are 16750 and 33500.
Thus a test confined to the first departure from $2X+1$ misses
a positive-density contribution.
