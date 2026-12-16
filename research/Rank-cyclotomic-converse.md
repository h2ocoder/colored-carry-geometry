# Which denominator factors must survive a primitive block pattern?

16 December 2026 · [Exact checks](../experiments/rank_cyclotomic_converse.py)
· [Examples cancelling intermediate levels](Rank-cyclotomic-mask.md)

Use $k\ge2$ blocks of the same counts $q,p$, with block maps
$(Yx+C_i)/X$, $X=2^p>Y=3^q$, $D=X^k-Y^k$ and
$$
 C=\sum_{i=0}^{k-1}C_i X^i Y^{k-1-i},\qquad
 D_*=D/\gcd(C,D).
$$
Assume the cyclic list of block constants has least period $k$.
This is necessary for a primitive exponent word. Indeed an
equal-count pair of identical block maps has identical exponents.
Their exact input classes modulo $2^{p+1}$ are identical by the
terminal oddness test. Running the deterministic odd steps
recovers each exponent.

For a representation $C_i=B+t b_i$ with integers $B,t,b_i$ and
$t\ne0$, set
$$
 F(z)=\sum_{i<k}b_i z^i,\qquad
 E=k\sum_i(b_i-\bar b)^2=k\sum_i b_i^2-(\sum_i b_i)^2.
$$
The estimates are useful when the integers $b_i$ have small
variation and $t$ is nearly coprime to $D$. Even an exponentially
large common factor of the variations can be discarded for free
if it has only primes two and three.

A level $d>1$ dividing $k$ is **active** if $F$ is nonzero at
a primitive complex $d$th root of unity. By cyclotomic
irreducibility it is then nonzero at all those roots.
Let $S$ be these levels and $M=\sum_{d\in S}\varphi(d)$.
Write $U(z)=\prod_{1<d\mid k,\ d\notin S}\Phi_d(z)$ using
the ordinary one-variable cyclotomic polynomials. Define
$$
 B_0=\frac{X-Y}{\gcd\big(X-Y,\ (\sum_i C_i)/U(1)\big)} .
$$
The quotient in the gcd is integral, as shown below.

**Theorem.** For every such primitive pattern,
$$
 \begin{aligned}
 \operatorname{lcm}_{d\in S} d&=k,\\
 M&\ge m(k):=\sum_{P^a\parallel k}\varphi(P^a)
                   -\mathbf1_{\{k>2,\ k\equiv2\pmod4\}},\\
 \frac{(Y\sqrt{M/E})^M}{\gcd(t,D)}
       &\le \frac{D_*}{B_0}
       \le \prod_{d\in S}\Phi_d(X,Y)\le(X+Y)^M.                  \tag{1}
 \end{aligned}
$$
Here $P$ ranges over primes, and $\Phi_d(X,Y)$ denotes the
homogeneous version. In particular, if $t$ is a unit modulo
$D$, integer closure would require
$$
            E\ge m(k)Y^2.
$$
For $|b_i|\le L$ this implies $kL\ge\sqrt{m(k)}\,3^q$.
The converse estimates allow a direct audit of which *actual*
prime powers of $D$ must be missing from $C$.

## 1. Least possible active dimension

By Fourier inversion a cyclic list has period $h$ precisely
when each root with nonzero Fourier coefficient has order
dividing $h$. The root 1 does not affect the least period.
This proves the lcm assertion.

Assign every maximal prime power $P^a\parallel k$ to some
active divisor containing it. Disregard the singleton power
$2^1$ if $k>2$ is exactly twice an odd integer. All remaining
assigned totients are at least two (except when $k=2$, immediate).
At each divisor the product of its assigned totients bounds
their sum from above for a nonempty assignment, since $uv\ge u+v$
for $u,v\ge2$. Multiplicativity bounds this product by the
totient of that divisor. Summing proves the bound.
Equality is attained arithmetically by the list of maximal
prime powers, except that a discarded two is multiplied into
any one odd member of the list. Section 3 realizes this list
by genuine exponent words.

## 2. Why the active factors survive

The polynomial $H(z)=\sum_i C_i z^i$ is divisible by $U$ in
$\mathbb Z[z]$, since the constant list contributes zero at all
nontrivial roots and division is monic. Write $G=H/U$.
Homogenize to degrees $k-1$, $\deg U$, $M$ respectively,
padding $G$ to degree $M$ if necessary. Then
$$
     D_*=\frac{D'}{\gcd(D',G_h(X,Y))},\qquad
     D'=(X-Y)\prod_{d\in S}\Phi_d(X,Y).
$$
This cancels the full product of inactive levels, including
any overlaps with primes in $D'$. Reduction modulo $X-Y$
gives $G_h(X,Y)\equiv Y^M G(1)$, so the base factor alone
requires denominator $B_0$. This proves the upper bound in (1).

For **any** nonempty subset $A$ of the active levels put
$$
 V(z)=\prod_{d\in A}\Phi_d(z),\quad L=V_h(X,Y),\quad
 N=\left|\prod_{\zeta:V(\zeta)=0} F(\zeta)\right|.
$$
The last is a positive integer. It is the absolute determinant
of multiplication by $F$ on $\mathbb Z[z]/(V)$ in its monomial
basis, by evaluation at the distinct roots over $\mathbb C$.
The adjugate gives an integer polynomial $J$ with
$JF\equiv N\bmod V$. Evaluate at $X/Y$ modulo $L$, legal
since $Y$ is a unit. Here $H(X/Y)\equiv tF(X/Y)$ because
$V$ divides $1+z+\cdots+z^{k-1}$. Thus
$$
 \gcd(G_h(X,Y),L)\mid\gcd(C,L)
      \mid\gcd(t,L)\gcd(N,L).
$$
In the last step use $\gcd(F(X/Y),L)\mid N$ and take
prime valuations. Applying this to the full active product
pays $\gcd(t,D)$ only once, even if levels share primes.

Parseval gives $\sum_{\zeta^k=1,\ \zeta\ne1}|F(\zeta)|^2=E$.
The inactive terms vanish, so for the full active product
$N\le(E/M)^{M/2}$ by arithmetic-geometric means.
Also $L\ge Y^M$ by $|X/Y-\zeta|\ge|1-\zeta|$ and
$|V(1)|\ge1$. Since $\gcd(G_h,(X-Y)L)$ divides
$\gcd(G_h,X-Y)\gcd(G_h,L)$, this proves the lower bound
in (1) including the base term.

**Actual primes.** For an individual active $d$, take $A=\{d\}$.
The part of $L$ supported on primes $P$ with
$\operatorname{ord}_P(X/Y)<d$ is at most $d$, by
[the elementary valuation calculation](Rank-cyclotomic-mask.md#2-from-polynomial-factors-to-actual-primes).
Thus $L>d\,\gcd(t,L)N$ forces some prime of order exactly
$d$ into the reduced denominator. A simpler sufficient test
when $t$ is a unit and $|b_i|\le L_0$ is
$Y^{\varphi(d)}>d(kL_0)^{\varphi(d)}$. This asserts a surviving
prime factor. It does not specify the full exponent of that prime.

## 3. Matching the lower bound with primitive words

Choose the minimizing set of levels from §1 and write them
as $d_0,\ldots,d_{r-1}$. For each $d$ take a pattern with
coefficients $c_{d,i}$ specified by
$$
   \sum_{i<k}c_{d,i}z^i\equiv
     \left(\sum_{a<k/d}z^{da}\right)
     \prod_{P\mid d,\ P\text{ prime}}(1-z^{d/P})
     \pmod{z^k-1}.
$$
The coefficients are in $\{-1,0,1\}$ by the distinct subset
sums modulo $d$, proved in the [construction](Rank-cyclotomic-mask.md).
On $k$th roots of unity each pattern is nonzero exactly
at roots of order $d$. Thus any linear combination with
nonzero weights has exactly the desired active levels.

For each block $i$ assign $r$ slots of eight steps. In slot $j$
use the four-step word 2113, 1321 or 3121 according as
$c_{d_j,i}$ is $-1,0,1$. Its exponent sum is seven and the
three constants are $157+54c_{d_j,i}$. Require the halving
sum through the first $j$ slots to be
$A_j=\lfloor8jp/q\rfloor$. The remaining four entries of
slot $j$ are a fixed list of ones and twos of sum
$A_{j+1}-A_j-7$, which is five or six for $p/q$ near
$\log_2 3$. Append 13331111 and a common floor-rule tail of
ones and twos completing the counts. This is possible for
$q$ sufficiently large relative to $r$. The 333 is a
unique marker in each block. Every cyclic period is therefore
a multiple of $q$, and the lcm proves full period $kq$.

Let $B$ be the constant with central choices in every slot.
Composition gives
$$
 C_i=B+t b_i,\quad t=54\cdot3^{q-8(r-1)-4},\quad
 b_i=\sum_{j=0}^{r-1}2^{A_j}3^{8(r-1-j)}c_{d_j,i}.
$$
Here $t$ is a unit modulo $D$, and $|b_i|\le r2^{13(r-1)}$.
The displayed active dimension is precisely $m(k)$.
As before one can take $0<p\log 2-q\log3<1/k^2$
arbitrarily small with the indicated padding. The balanced
slot counts keep partial log slopes bounded, so these are
positive rational cycles with arbitrarily large minima.

For fixed $k$ and $q\to\infty$ along these counts, (1) gives
$$
       \log(D_*/B_0)=m(k)q\log3+O_k(1).
$$
No family with $|b_i|$ bounded for fixed $k$, $t$ a unit
and the same primitivity can have a smaller leading coefficient
for the contribution beyond the base. For varying $k$ this
matching estimate holds with relative error tending to zero
if $q/\log(2k)\to\infty$ along the construction, since
$r=O(\log k)$ and $E\le k^2r^2 2^{26(r-1)}$. The base
term is at most $X$ and affects the leading coefficient
of $\log D_*$ by at most one.

**Binary alternative.** For a prime-power level $d=P^a$ the
binary pattern repeating $d/P$ ones followed by $d-d/P$ zeros
has active set $\{d\}$. This follows from its geometric sum
at $d$th roots. Use 12 and 21 for a binary choice, filling
each slot to the same count as before and using an isolated
run of eight twos for the marker. The same bounds hold with
$t=2\cdot3^{q-8(r-1)-2}$. This attains $m(k)$ using only
exponents one and two whenever all minimizing levels are
prime powers. Otherwise keeping the level two separate costs
just one extra dimension. For the original list of one
isolated spike per prime-power period $d$ the active orders
are all its nontrivial divisors, costing $d-1$ instead of
$\varphi(d)$. These agree for prime $d$.

**Limitation.** A general integer cycle need not split into
$k$ equal-count blocks. Even if it does, the normalized
coefficients may have large variation or the variation
factor may share large divisors with $D$. Those possibilities
are not excluded by this theorem.

## 4. A stronger elementary integer test, uniform in the number of blocks

The active-product estimate bounds much of the unreduced
denominator. For the yes-or-no integer question there is also
a test with no factor $k$ in the denominator of the bound.
Put $g=\gcd(t,D)$ and $W=\max b_i-\min b_i$. Then
$$
              gD_* W\ge X+Y .                                      \tag{2}
$$
For $k\ge3$ the right side improves to $2X+Y$. We also have
$$
  g^2D_*^2\sum_i (b_i-\bar b)^2\ \ge      XY(4k-6)+(X-Y)^2\frac{k(k^2-1)}{12}.                         \tag{3}
$$
In particular, for integer closure set $D_*=1$.
For any two distinct block maps as the whole alphabet, choose
$t$ to be their difference in constants and $b_i$ binary.
Then $\gcd(t,D)\ge X+Y$ is necessary, even for arbitrarily
many blocks. A single 12 versus 21 swap anywhere inside
an otherwise fixed block has a difference supported on primes
two and three, so it cannot be the only source of variation
in an integer cycle.

**Proof.** Write $n_i=D_*x_i$ at the block boundaries, where
$x_i$ are the actual rational states. These are integers and
all $x_i$ are distinct. Indeed repeated states force repeated
future exponents and a shorter block period. Every rotated
raw numerator is congruent modulo $t$ to the same constant
$B D/(X-Y)$, by summing the geometric progression. Hence
$(D/D_*)(n_i-n_j)$ is a multiple of $t$, and $t/g$ divides
$n_i-n_j$. In fact one may use $\gcd(t,D/D_*)$ in place of
$g$ in this argument.

The distinct integers $z_i=(n_i-n_0)/(t/g)$ now satisfy
$$
             gD_* b_i=X z_{i+1}-Y z_i+\text{constant}
$$
by subtracting block equations. Pick an edge of largest
absolute jump $J$. If necessary negate the $z_i$ and the
$b_i$ so that this edge goes up from $a$ to $a+J$.
Some downward edge must go from at least $a+1$ to at most
$a$. Subtraction gives $gD_*W\ge XJ+Y$. For three or more
vertices the minimum has two distinct neighbors, so $J\ge2$.

Center and square the displayed identity, summing around the
cycle, to obtain the exact expression
$$
 g^2D_*^2\sum_i (b_i-\bar b)^2
    =XY\sum_i(z_{i+1}-z_i)^2+(X-Y)^2\sum_i(z_i-\bar z)^2.
$$
The total absolute jump is at least twice the range,
hence at least $2(k-1)$. Each integer jump magnitude $h$
has $h^2\ge3h-2$. This gives the first term in (3).
In increasing order the distance between the $i$th and
$j$th integer is at least $j-i$ when $i<j$. Using
$\sum(z_i-\bar z)^2=k^{-1}\sum_{i<j}(z_i-z_j)^2$
therefore bounds the variance sum below by its value on
consecutive integers. Both estimates are sharp on abstract
integer lists by cycling through ascending even numbers then
descending odd numbers in $[0,k-1]$. No realizability as a
Collatz cycle is asserted for this extremizer.

Run python3 experiments/rank_cyclotomic_converse.py to check
the support optimization through $k=500$, the exact active
levels and denominator inequalities on 18 primitive examples,
and the centered energy identity on the actual boundary states.

## 5. Each block determines both integer boundaries

There is a separate obstruction that uses no assumptions on
the block alphabet. In a primitive positive integer cycle
tiled by equal-count blocks as above, **each block determines
its actual input and output**. Write $x_i$ for its input.
We have
$$
 0<x_i<Y=3^q<X=2^p,\qquad
 x_i\equiv Y^{-1}(X-C_i)\pmod{2X},\qquad
 x_{i+1}\equiv X^{-1}C_i\pmod Y.                                 \tag{4}
$$
Both residues give the integer itself as the least positive
representative. In particular all blocks are distinct. Thus
$k$ cannot exceed the block alphabet size, even if the
constants have enormous common factors with the denominator.
The sequence of blocks can be tested by requiring agreement
of their endpoint pairs. The two-symbol case of §4 is already
excluded by distinctness if $k>2$.

**Proof.** The cyclic block recurrence shows that every
boundary lies between $\min_i C_i/(X-Y)$ and
$\max_i C_i/(X-Y)$ by taking an extremal output.
All halving counts are positive, so $A_j\le p-q+j$ gives
$$
       C_i\le 2^{p-q}(3^q-2^q)<2^{-q}XY.
$$
For $q=1$ the constants equal one, giving the size bound
directly. For $q\ge2$ we use the effective inequality
$$
                   2^q(X-Y)>X.                                    \tag{5}
$$
For $2\le q<1024$ the checker verifies this at the smallest
$p$ with $X>Y$, which is the worst case. For $q\ge1024$
it suffices to treat $q<p<2q$, as $p\ge2q$ gives (5)
directly. The [elementary estimate, §1](Drop-reset-height.md#1-a-sharper-elementary-height-estimate)
with $j=q,l=p$ gives
$$
 \Lambda=\log(X/Y)>\frac{1}{16C_0^2(14q)^{11}},\qquad
 C_0=6\cdot10^{85}.
$$
In detail its auxiliary integral obeys $LS<1/2$ and
$L|c_{d-e}|<8C_0^a$, where $a$ denotes the auxiliary odd
power there. The positive integer bound yields
$\Lambda>1/(16C_0^a)$, and
$a\le2+\log(14q)/\log(1/E_0)$ with
$E_0=146/10^{10}$ and $C_0 E_0^{11}<1$.
Now $2^q-1>16 C_0^2(14q)^{11}$ at 1024 and thereafter by
monotonicity of $(2^q-1)/q^{11}$. Therefore
$(X-Y)/Y>\Lambda>1/(2^q-1)$, giving (5).

The size bound now follows. The two congruences are just the
block equation and oddness at the output. A repeated block
would repeat the input and contradict the primitive period.

More generally any two distinct boundaries sharing a forward
prefix of halving sum $b$ and a backward history of $a$ odd
steps have separation at least $2^{b+1}3^a$, by subtracting
the corresponding equations. Hence necessarily
$$
       2^{b+1}3^a\le
          (\max C_i-\min C_i)/(X-Y)<Y.
$$
This bound concerns the designated boundaries of an equal-count
tiling. It gives no such tiling for an arbitrary proposed cycle.

## 6. Variable counts and a local test for the cuts

There is a useful extension with no common block slope.
Mark a nonempty set of odd positions on a primitive integer
cycle. Suppose each marked position has **some** incoming arc
of $1\le j\le Q$ odd steps from another marked position
(possibly itself after a full turn) with halving count $a$
satisfying $2^a>3^j$. The arcs may overlap. In particular
any partition into contracting blocks of at most $Q$ steps
works. With $Z_j=2^{\lceil j\log_2 3\rceil}$ put
$$
 R_Q=\max_{1\le j\le Q}
     \frac{Z_j(3^j-2^j)}{2^j(Z_j-3^j)} .
$$
Then **every marked value is at most $R_Q<3^Q$**. Indeed,
take a largest marked value and its incoming arc. Its input
is no larger than the output, so the latter is at most the
fixed point of this arc. Use the offset upper bound of §5
and the fact that $X/(X-3^j)$ decreases for $X>3^j$. The
result is bounded by the displayed expression, which is
strictly below $3^j$ for each $j$ by §5 (at $j=1$ it is one).

Thus any two distinct marked values agreeing for $v$ past
odd steps and a future of halving sum $u$ require
$2^{u+1}3^v<R_Q$. Any contracting arc between marks with
$3^j>R_Q$ determines both integer endpoints separately by (4)
with its own counts. Even when $3^j\le R_Q$, the input alone
is determined if $2^{a+1}>R_Q$.

The explicit estimate in §5 gives
$R_Q\ll (3/2)^Q Q^{11}$. In particular any repeated incoming
history at two marks has length at most
$(1-1/\log_2 3)Q+O(\log(2Q))$. This can replace the whole
period by a local length in the [overlap bound](Cycle-self-overlap.md)
when contracting arcs are available at that scale. Taking all
positions and $Q=s$ always works. A short incoming arc at
every required position does not follow from positive total
drift alone.
