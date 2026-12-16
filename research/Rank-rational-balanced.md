# Bounded rational excursions without the prime powers needed for large rank losses

16 December 2026 · [Fixed-window bound](Successor-rank-loss.md) · [Exact example](../experiments/rank_rational_bridges.py)

Write $T_a(x)=(3x+1)/2^a$. A rational odd cycle here consists
of positive rational numbers of odd numerator and denominator,
with $v_2(3x+1)=a$ at each step. They obey the same real return
equation as integers. No rank map on rationals is assumed.

**Theorem.** For every finite set $S$ of primes at least five,
given any finite lower bound for a prime outside $S$,
there is a fixed $K$ and a sequence of nonintegral rational
cycles with all of the following properties.

* Every exponent belongs to $\{1,2\}$.
* The minimum tends to infinity and the ratio of maximum to
  minimum stays bounded. Even the lengths of runs of equal
  exponents stay bounded, with constants allowed to depend on $S$.
* The total log drift tends to zero, and a fixed prime outside
  $S$ divides every reduced denominator. It can be chosen above
  any prescribed bound.
* All states are units at 2 and 3. At every $p\in S$, every
  state $z$ satisfies $0\le v_p(z)<K$.

For any fixed $\delta>0$, let $S$ include every prime $p\ge5$
with $\log(p/\pi(p))/\log p>\delta/2$. This is finite by
[the prime-index estimate](Successor-rank-loss.md).
An integer $z$ prime to six with the displayed valuation bounds
would satisfy
$$
 \log(z/R(z))\le(\delta/2)\log z+K\sum_{p\in S}\log p,
$$
so a sufficiently large such integer cannot have
$R(z)\le z^{1-\delta}$. The theorem rules out forcing even one
necessary large prime power from rational closure, the cap and
local integrality at any preassigned finite set alone. It does
not answer the integer question. In particular, the rational
states do not have integer factorizations of positive exponents.

## 1. Two bridges

Assume $S$ nonempty, enlarging it if needed. Take a prime $h$
larger than all primes in $S$ and any prescribed bound.
Choose a prime $q$ dividing $3^h-2^h$. The order of $3/2$
modulo $q$ is exactly $h$ since it cannot be one. Thus $q>h$.
Let $H=\operatorname{lcm}_{p\in S}(p-1)$, $Q=\operatorname{lcm}(H,q-1)$.

Take $K$ large, $M=q\prod_{p\in S}p^K$,
$B=\lceil\log_2(2M)\rceil$,
$N$ the least multiple of $Q$ at least $400B(B+1)+2$,
$L=\lfloor K/4\rfloor$. Construct two words $U,V$ of $N$
consecutive pairs, each pair 12 or 21. Modulo $M/q$, the first
sends $-1$ to $1$ and the second sends $1$ to $-1$. No
intermediate state is zero modulo any $p^K$ for $p\in S$.
Modulo $q$, require $U(-1)=-1$ and $V(-1)=0$ separately.
CRT specifies a start and endpoint for each word modulo $M$.

**Mixing.** Take the pairs independently and uniformly. Their
two affine maps are $(9x+5)/8$ and $(9x+7)/8$. The absolute
value of the Fourier coefficient of a length-$n$ output at
any nonzero frequency $k$ modulo $M$ is
$$
       \prod_{j=0}^{n-1}|\cos(\pi r_j/M)|,
       \qquad r_j\equiv(k/4)(9/8)^j\pmod M,
$$
using centered representatives. This follows by multiplying
the independent two-point characteristic functions. Each run
of $B+1$ consecutive residues contains one of magnitude at
least $M/20$. Otherwise $8r_{j+1}=9r_j$ holds over the
integers throughout that run, since the difference is divisible
by $M$ and smaller in magnitude. Thus $8^B$ divides its initial
nonzero representative, impossible. The inverse maps have
slope $8/9$ and offset difference of magnitude $2/9$, giving
the same proof with 8 and 9 exchanged.

For $n\ge200B(B+1)$ each nonzero coefficient is therefore at
most $\cos(\pi/20)^{200B}<2^{-B}\le1/(2M)$. Here
$\cos t\le e^{-t^2/2}$ for $0\le t<\pi/2$ by integrating
$\tan t\ge t$. Fourier inversion gives probability between
$1/(2M)$ and $2/M$ at any specified endpoint from any start.
Both estimates hold for inverse words too.

**Staying away from zero.** In either direction, a sequence of
at most $2L+1$ single steps from $\pm1$ has nonzero numerator
of magnitude at most $5^{2L+1}<p^K$ for $K$ sufficiently large.
Indeed the maximum of numerator and denominator magnitudes grows
by a factor at most five per step. Forward values have denominator
a power of two and cannot equal $-1/3$. Backwards they have
denominator a power of three and cannot equal $1/2^a$.
Consequently neither direction can first reach zero as a rational.

For at least $L$ complete pairs from any starting residue, the
probability of reaching any one residue modulo $p^K$ is at
most $2^{-L}$. Condition on all but the last $L$ pairs.
Two different remaining words have the same slope and
their offsets differ, after clearing $8^L$, by
$$
        2\sum_{j=0}^{L-1}\epsilon_j 9^j8^{L-1-j},
        \qquad \epsilon_j\in\{-1,0,1\}.
$$
This is nonzero by the largest differing $j$, after removing
the corresponding power of 8 and reducing modulo 8. Its
magnitude is below $2\cdot9^L<p^K$. In the inverse direction
the same set of offsets is negated after clearing $9^L$.
This proves the point bound. A prescribed extra half-pair
before or after the complete pairs preserves it.

Fix the start and required endpoint. Cut at a single intermediate
time. If it splits a pair, condition on that pair, so both
remaining sides are independent and the two partial steps are
fixed permutations. One side contains at least $200B(B+1)$
complete pairs. Run this side from its endpoint and the other
side from the other endpoint. A valid bridge requires agreement
at the cut. For any $p\in S$, if the shorter side has fewer
than $L$ pairs, zero at the cut is impossible by the size bound.
Otherwise the shorter side gives zero modulo $p^K$ with
probability at most $2^{-L}$, and the longer side matches its
value modulo $M$ with probability at most $2/M$.
Thus the probability of hitting the required endpoint and
having some forbidden zero is at most
$$
                 2N |S|\,2^{-L}\,2/M<1/(2M)
$$
for sufficiently large $K$, since $N=O_{S,q}(K^2)$. The endpoint
alone has probability at least $1/(2M)$. This proves existence
in both directions.

## 2. Balanced closure

Use one expanding block $E=1^h$ and one contracting block
$D=U 2^v V$, choosing a sufficiently large fixed positive
multiple $v$ of $Q$. Their slopes are
$$
          g=(3/2)^h>1,\qquad d=(9/8)^{2N}(3/4)^v<1 .
$$
Here $1^h$ denotes $h$ copies of exponent 1, and likewise
for $2^v$. Both blocks fix $-1$ modulo $M/q$ because
$T_1(-1)=-1$ and $T_2(1)=1$. No intermediate state is
zero modulo any $p^K$ for $p\in S$.

Modulo $q$, the expansion acts as the identity since it fixes
$-1$ and has slope one. The contraction has slope one and
sends $-1$ to zero, so it acts as translation by one.
Indeed $T_2^v$ is the identity modulo $q$ by its slope
and fixed point. Modulo each $p\in S$ the contraction has
slope one but the expansion has slope different from one,
since the order of $3/2$ is greater than one and divides
$p-1<h$.

Choose counts $a$ of contractions and $b$ of expansions with
$a\equiv1\bmod q$, $b\equiv1\bmod H$ and
$$
    0<\epsilon=-a\log d-b\log g\to0,\qquad a,b\to\infty.
$$
This is possible by irrational rotation. The ratio
$-\log d/\log g$ is irrational because the exponent vectors
of 3 and 2 in $d,g$ are linearly independent by $2N+v>0$.
Vary $a$ in its progression modulo $H\log g$ after multiplying
by $-\log d$, choosing the small positive remainder after
subtracting $\log g$. This gives the matching $b$.

For $n=a+b$, order the blocks so there are $\lfloor ib/n\rfloor$
expansions in every prefix of length $i$. The log slope of
that prefix is
$$
   -i\epsilon/n+
     (\lfloor ib/n\rfloor-ib/n)(\log g-\log d).
$$
Thus all prefix log slopes are bounded in absolute value by
a fixed constant along the sequence. The same holds within
blocks since both blocks are fixed. Subtracting two prefix
logs, allowing the total log $-\epsilon$ if wrapping around,
bounds the log slope of every cyclic subword through one turn.
In particular a run entirely of ones or entirely of twos has
bounded length.

Let $s$ be the full number of odd steps, $A$ the sum of the
exponents, and $\rho=e^{-\epsilon}$ in exponential notation,
so $\rho=3^s/2^A$. At any rotation the constant term of
the full affine map is a sum of $s$ terms, each a step offset
$1/2$ or $1/4$ multiplied by the slope of the remaining suffix.
The bounds above show it is between two positive constant
multiples of $s$. Dividing by $1-\rho$ gives the unique
positive fixed point there. Thus every state is comparable
to $s/\epsilon$ with uniform constants.

Modulo each $p\in S$ the full slope is different from one.
Hence the fixed point at the initial boundary has denominator
prime to $M/q$ and equals $-1$ modulo $M/q$. Every step
therefore has the desired bounded valuations. Modulo $q$,
the entire composition translates by one. No $q$-integral
fixed point can exist, so $q$ divides the reduced denominator.
Because the slopes of individual steps are $q$-units and the
offsets are $q$-integral, that denominator factor persists
at every step.

For any cyclic rotation the rational fixed point has denominator
dividing $2^A-3^s$ and numerator before reduction
$\sum_{i=0}^{s-1}3^{s-1-i}2^{A_i}$ with $A_i$ the prefix sums.
The first term shows oddness and the last gives a unit at 3.
This proves exact valuations at 2 throughout.

The [finite checker](../experiments/rank_rational_bridges.py)
uses $S=\{5,7\}$, $K=2$, $h=3$, $q=19$, $N=v=36$.
The large lower bounds on $h,N,K$ are only sufficient for
existence. Here the needed orders and shorter bridges are
verified directly. The construction controls local valuations
and real excursion size, while deliberately failing integer
closure at a prime outside the chosen tests.

## 3. Making the minimum arbitrarily close to a compatible integer

A stronger obstruction concerns the integer test at an exposed
minimum. Fix any depth $l$, any tolerance $\xi>0$ and any size
threshold. With the same finite $S,K$ and the same external
denominator prime $q$, we can require the minimum $z$ to be
within $\xi$ of an integer $m$ above that threshold. The
integer realizes the same $l$ odd steps forward and backward,
is a strict minimum of this finite integer arc and has the same
residues modulo every $p^K$ for $p\in S$ throughout the arc.
In particular, after choosing $S$ as above and taking the size
large enough, **no state in the integer arc has a large rank
loss**. The depth is prescribed before the total period is chosen.

Use the same blocks $D,E$ with slopes $d,g$. Call an arrangement
of given block counts balanced if it uses the floor rule of §2.
If the log slope of the whole arrangement stays bounded then
all its prefix log slopes stay bounded by the same formula.
In what follows, bounds on cyclic subword slopes are positive
constants independent of the small parameters, once the fixed
padding has been chosen.

**Switches.** In chronological order, the words $DE$ and $ED$
have equal slope $dg$ but different affine offsets. Their
difference is
$$
 C=(g-1)D(0)+(1-d)E(0)>0 .
$$
By irrational rotation choose a balanced word $W$ with
$r=dg\,s(W)<1$ arbitrarily close to one, where $s(W)$ is its
slope. All prefix log slopes of $W$ stay bounded. Form the
two interchangeable words
$$
                  DE\,W\,ED\,W,\qquad ED\,W\,DE\,W.
$$
They have the same counts, slope $r^2$ and offset difference
$C s(W)(r-1)$. This follows by propagating the two opposite
changes through their suffixes. Put $J=\lfloor1/(1-r)\rfloor$
and concatenate $J$ such words into $P$. Its prefix log slopes
stay bounded, since $r^{2J}\to e^{-2}$. Switching from the
smaller to the larger offset in all copies increases $P(0)$ by
$$
 C s(W)(1-r)\sum_{i=0}^{J-1}r^{2i}
             \longrightarrow \frac{C(1-e^{-2})}{2dg}>0.
$$
A single change increases it by at most $C s(W)(1-r)$.

**Padding and counts.** Use the cyclic word
$$
                        E^u P F D^k .
$$
Choose fixed $k,u$ large with $1\le g^u d^k\le g$.
Use a balanced filler $F$ to bring the total counts into the
same two residue classes as §2 and the total log slope into
$(-2\eta,-\eta)$ for a small $\eta>0$. This is possible by
the same irrational rotation because the remaining counts may
be arbitrarily large within the prescribed classes.
The required log slope of $F$ stays bounded independently
of $k,u$ and small $\eta,1-r$. Consequently prefix slopes inside
$P F$, relative to the entrance, have a fixed positive lower
bound independent of $k,u$. Choose the padding large enough
that every such prefix measured from the very start has
slope above two. Also take $k,u$ long enough that $l$ steps
on either side of the end of the last $D$, or any point in it,
remain within the fixed padding around the cyclic junction.

**Locating the minimum.** The smallest nonempty prefix slope in
one copy of $D$ occurs at a unique position, because no nonempty
subword has slope one. This minimum is at most $d$. The corresponding
position in the final $D$ minimizes prefix slopes of the entire
word among positions 1 through the full length (the last is
the initial cyclic position). Indeed, preceding copies of $D$
have all their minima larger by at least the factor $1/d$,
and every nonempty prefix in $E^u$ has slope at least $3/2$.
The minimum slope is at most the total slope $\rho<1$, with
a uniform positive gap in slope to all competing positions.

As in §2 every cyclic subword slope stays between two positive
constants, and the fixed point $x$ at the start of $E^u$ is
comparable to the total number of odd steps divided by $\eta$.
Hence every state divided by $x$ differs from its prefix slope
by $O(\eta)$, uniformly, by summing the bounded contributions
of the step offsets. For small $\eta$ the actual minimum $z$
is at the indicated position independently of the switches.
All other states exceed it by a fixed positive fraction of $x$.

**Tuning the integer.** Rotate to this minimum. There is a fixed
positive slope multiplier from the end of $P$ to the cut for each
choice of counts and filler, independent of the switches and
bounded above and below as above. The changes in $z$ equal
the changes in $P(0)$ times this multiplier divided by $1-\rho$.
Thus switching the copies in succession gives a monotone list
spanning at least a positive constant times $1/\eta$, with
gaps at most a constant times $(1-r)/\eta$.

All minima in this list have the same residue modulo
$$
                T=2^{2l+1}3^{l+1}\prod_{p\in S}p^K .
$$
For the binary assertion take at least $2l$ fixed future
steps in the padding, increasing its length in advance.
Subtract the two forward equations over those steps and use
the odd endpoints. For the ternary assertion use at least
$l+1$ fixed past steps and subtract the corresponding equations.
At $p\in S$ the boundary of each block has residue $-1$
modulo $p^K$ and the cut occurs in a fixed block.

Choose $\eta$ small enough for the span to exceed $2T$ and
all states to be sufficiently large. Then choose $r$ sufficiently
near one for the gaps to be smaller than $\xi$ and construct
the filler. Some list entry lies within $\xi$ of an integer $m$
in the required residue class. Forward iteration from $m$ gives
odd integers for $l$ steps by its binary residue since the
total exponent is at most $2l$. The inverse formula
$(2^a y-1)/3$ gives odd integers backwards by the ternary
residue, retaining at least one factor of 3 in the congruences
at the last step. The differences from the rational states
are multiplied by bounded subword slopes or their reciprocals,
so all states remain positive, coprime to six and strictly above
the minimum except at the cut itself. At the primes of $S$ both
maps preserve the congruences. This proves the finite-arc claim.

The period, the drift and the size are free to change after the
depth has been prescribed. Neither exact integer closure nor
survival for a growing fraction of a predetermined period follows.

A separate consequence of §2 applies to the ordinary integers
obtained by taking reduced numerators. If the primes in $S$
are chosen for a fixed loss threshold $\delta$ as above, every
such numerator $n$ satisfies $R(n)>n^{1-\delta}$ for sufficiently
large examples. Indeed $n$ is at least the rational state,
has the same bounded valuations at $S$, and is prime to six.
With common denominator $D$ the numerators satisfy
$2^a n_{\rm next}=3n+D$. Their high ranks do not give an
integer cycle for the original map.
